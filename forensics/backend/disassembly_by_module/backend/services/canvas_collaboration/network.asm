; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_collaboration.network
; NOT original source code.

0000000100705920 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint>:
100705920:     	sub	sp, sp, #0x130
100705924:     	stp	x28, x27, [sp, #0xd0]
100705928:     	stp	x26, x25, [sp, #0xe0]
10070592c:     	stp	x24, x23, [sp, #0xf0]
100705930:     	stp	x22, x21, [sp, #0x100]
100705934:     	stp	x20, x19, [sp, #0x110]
100705938:     	stp	x29, x30, [sp, #0x120]
10070593c:     	add	x29, sp, #0x120
100705940:     	mov	x20, x0
100705944:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100705948:     	ldr	x8, [x8, #0x10]
10070594c:     	ldr	x8, [x8]
100705950:     	stur	x8, [x29, #-0x60]
100705954:     	ldr	x19, [x2]
100705958:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
10070595c:     	mov	x21, x0
100705960:     	stp	xzr, xzr, [sp, #0x80]
100705964:     	str	xzr, [sp, #0x90]
100705968:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
10070596c:     	ldr	x22, [x28, #0xf80]
100705970:     	cbz	x22, 0x1007059b0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x90>
100705974:     	ldr	x8, [x22]
100705978:     	cmp	x8, #0x2
10070597c:     	b.lt	0x10070598c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x6c>
100705980:     	sub	x8, x8, #0x1
100705984:     	str	x8, [x22]
100705988:     	b	0x1007059b0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x90>
10070598c:     	ldr	x9, [x22, #0x10]
100705990:     	cbz	x9, 0x1007059d8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xb8>
100705994:     	subs	x8, x8, #0x1
100705998:     	str	x8, [x22]
10070599c:     	b.ne	0x1007059b0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x90>
1007059a0:     	ldr	x8, [x22, #0x8]
1007059a4:     	ldr	x8, [x8, #0x30]
1007059a8:     	mov	x0, x22
1007059ac:     	blr	x8
1007059b0:     	adrp	x23, 0x1025fe000 <__MergedGlobals.106+0x340>
1007059b4:     	add	x23, x23, #0xf78
1007059b8:     	ldr	x1, [x23]
1007059bc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007059c0:     	ldr	x2, [x8, #0x9e0]
1007059c4:     	mov	x0, x20
1007059c8:     	mov	w3, #0x38               ; =56
1007059cc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007059d0:     	mov	x22, x0
1007059d4:     	str	x0, [x23, #0x8]
1007059d8:     	ldr	x9, [x20, #0x38]
1007059dc:     	add	x10, x22, #0x58
1007059e0:     	ldr	x8, [x9, #0x8]
1007059e4:     	str	x8, [x22, #0x88]
1007059e8:     	str	x10, [x9, #0x8]
1007059ec:     	cbz	x8, 0x100705a38 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x118>
1007059f0:     	ldrb	w9, [x8, #0x45]
1007059f4:     	cmp	w9, #0x1
1007059f8:     	b.eq	0x100705a18 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xf8>
1007059fc:     	ldr	x9, [x8, #0x38]
100705a00:     	ldr	x10, [x8, #0x20]
100705a04:     	ldrsw	x11, [x10, #0xa8]
100705a08:     	add	x10, x10, x11, lsl #1
100705a0c:     	add	x10, x10, #0xb8
100705a10:     	cmp	x9, x10
100705a14:     	b.lo	0x100705a38 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x118>
100705a18:     	ldr	x9, [x22, #0x80]
100705a1c:     	cbz	x9, 0x100705a38 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x118>
100705a20:     	ldr	x8, [x8, #0x28]
100705a24:     	str	x8, [x9, #0x10]
100705a28:     	cbz	x8, 0x100705a38 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x118>
100705a2c:     	ldr	x9, [x8]
100705a30:     	add	x9, x9, #0x1
100705a34:     	str	x9, [x8]
100705a38:     	str	wzr, [x22, #0x40]
100705a3c:     	ldr	x8, [x22]
100705a40:     	add	x8, x8, #0x1
100705a44:     	str	x8, [x22]
100705a48:     	bl	0x1007073e0 <_module_var_accessor_backend$services$canvas_collaboration$network$require>
100705a4c:     	mov	x23, x0
100705a50:     	cbz	x0, 0x100706260 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x940>
100705a54:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100705a58:     	ldr	x1, [x1, #0x98]
100705a5c:     	mov	x0, x19
100705a60:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100705a64:     	cmn	w0, #0x1
100705a68:     	b.eq	0x100705b0c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1ec>
100705a6c:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100705a70:     	ldr	x26, [x26, #0x3a0]
100705a74:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100705a78:     	ldr	x27, [x27, #0x380]
100705a7c:     	cmp	w0, #0x0
100705a80:     	csel	x8, x27, x26, eq
100705a84:     	mov	w9, #0x14               ; =20
100705a88:     	str	w9, [x22, #0x28]
100705a8c:     	stur	x8, [x29, #-0x80]
100705a90:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100705a94:     	add	x8, x8, #0x30
100705a98:     	ldr	q0, [x8]
100705a9c:     	stur	q0, [x29, #-0x78]
100705aa0:     	sub	x2, x29, #0x80
100705aa4:     	mov	x0, x20
100705aa8:     	mov	x1, x23
100705aac:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100705ab0:     	cbz	x0, 0x100705b0c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1ec>
100705ab4:     	ldr	x8, [x0]
100705ab8:     	subs	x8, x8, #0x1
100705abc:     	str	x8, [x0]
100705ac0:     	b.ne	0x100705ad0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1b0>
100705ac4:     	ldr	x8, [x0, #0x8]
100705ac8:     	ldr	x8, [x8, #0x30]
100705acc:     	blr	x8
100705ad0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100705ad4:     	ldr	x0, [x8, #0x9e8]
100705ad8:     	ldr	x23, [x0, #0x20]
100705adc:     	ldrb	w8, [x23, #0xa]
100705ae0:     	cbz	w8, 0x100706490 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xb70>
100705ae4:     	ldr	w8, [x23, #0xc]
100705ae8:     	cbz	w8, 0x100705b3c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x21c>
100705aec:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100705af0:     	ldr	w10, [x9, #0x86c]
100705af4:     	cmp	w8, w10
100705af8:     	b.ne	0x100705b60 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x240>
100705afc:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100705b00:     	ldr	x0, [x8, #0xf90]
100705b04:     	tbz	x0, #0x3f, 0x100705b84 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x264>
100705b08:     	b	0x1007064d0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbb0>
100705b0c:     	mov	x25, #0x0               ; =0
100705b10:     	mov	x26, #0x0               ; =0
100705b14:     	mov	x24, #0x0               ; =0
100705b18:     	mov	x23, #0x0               ; =0
100705b1c:     	ldr	q0, [x20, #0x60]
100705b20:     	str	q0, [sp, #0x80]
100705b24:     	ldr	x8, [x20, #0x70]
100705b28:     	str	x8, [sp, #0x90]
100705b2c:     	stp	xzr, xzr, [x20, #0x68]
100705b30:     	str	xzr, [x20, #0x60]
100705b34:     	mov	w1, #0x14               ; =20
100705b38:     	b	0x1007064f8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbd8>
100705b3c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100705b40:     	ldr	w8, [x9, #0x868]
100705b44:     	add	w10, w8, #0x1
100705b48:     	str	w10, [x9, #0x868]
100705b4c:     	str	w8, [x23, #0xc]
100705b50:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100705b54:     	ldr	w10, [x9, #0x86c]
100705b58:     	cmp	w8, w10
100705b5c:     	b.eq	0x100705afc <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1dc>
100705b60:     	str	w8, [x9, #0x86c]
100705b64:     	adrp	x24, 0x1025fe000 <__MergedGlobals.106+0x340>
100705b68:     	add	x24, x24, #0xf90
100705b6c:     	ldr	x1, [x24, #0xb0]
100705b70:     	ldr	x2, [x1, #0x18]
100705b74:     	mov	x0, x23
100705b78:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100705b7c:     	str	x0, [x24]
100705b80:     	tbnz	x0, #0x3f, 0x1007064d0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbb0>
100705b84:     	ldrb	w8, [x23, #0x9]
100705b88:     	mov	w9, #0x1                ; =1
100705b8c:     	lsl	x8, x9, x8
100705b90:     	add	x8, x23, x8
100705b94:     	add	x24, x8, #0x20
100705b98:     	add	x8, x24, x0, lsl #4
100705b9c:     	ldr	x1, [x8, #0x8]
100705ba0:     	cbz	x1, 0x1007064a4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xb84>
100705ba4:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100705ba8:     	ldr	x2, [x8, #0x48]
100705bac:     	mov	x0, x20
100705bb0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100705bb4:     	mov	x23, x0
100705bb8:     	cbz	x0, 0x100705dd4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x4b4>
100705bbc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100705bc0:     	ldr	x2, [x8, #0x50]
100705bc4:     	mov	x0, x20
100705bc8:     	mov	x1, x23
100705bcc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100705bd0:     	mov	x24, x0
100705bd4:     	ldr	x8, [x23]
100705bd8:     	subs	x8, x8, #0x1
100705bdc:     	str	x8, [x23]
100705be0:     	b.eq	0x100705d7c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x45c>
100705be4:     	cbz	x24, 0x100705d90 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x470>
100705be8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100705bec:     	add	x8, x8, #0xf78
100705bf0:     	ldr	x2, [x8, #0x160]
100705bf4:     	mov	x0, x20
100705bf8:     	mov	x1, x19
100705bfc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100705c00:     	cbz	x0, 0x100705d40 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x420>
100705c04:     	mov	x25, x0
100705c08:     	mov	w8, #0x15               ; =21
100705c0c:     	str	w8, [x22, #0x28]
100705c10:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100705c14:     	ldr	x2, [x8, #0x58]
100705c18:     	mov	x0, x20
100705c1c:     	mov	x1, x25
100705c20:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100705c24:     	mov	x23, x0
100705c28:     	ldr	x8, [x25]
100705c2c:     	subs	x8, x8, #0x1
100705c30:     	str	x8, [x25]
100705c34:     	b.ne	0x100705c48 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x328>
100705c38:     	ldr	x8, [x25, #0x8]
100705c3c:     	ldr	x8, [x8, #0x30]
100705c40:     	mov	x0, x25
100705c44:     	blr	x8
100705c48:     	cbz	x23, 0x100705d40 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x420>
100705c4c:     	mov	x0, x23
100705c50:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100705c54:     	mov	x25, x0
100705c58:     	ldr	x8, [x23]
100705c5c:     	subs	x8, x8, #0x1
100705c60:     	str	x8, [x23]
100705c64:     	b.ne	0x100705c78 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x358>
100705c68:     	ldr	x8, [x23, #0x8]
100705c6c:     	ldr	x8, [x8, #0x30]
100705c70:     	mov	x0, x23
100705c74:     	blr	x8
100705c78:     	cbz	x25, 0x100705d40 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x420>
100705c7c:     	mov	w8, #0x15               ; =21
100705c80:     	str	w8, [x22, #0x28]
100705c84:     	mov	x0, x20
100705c88:     	mov	x1, x24
100705c8c:     	mov	x2, x25
100705c90:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100705c94:     	mov	x23, x0
100705c98:     	ldr	x8, [x24]
100705c9c:     	subs	x8, x8, #0x1
100705ca0:     	str	x8, [x24]
100705ca4:     	b.eq	0x100705da0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x480>
100705ca8:     	ldr	x8, [x25]
100705cac:     	subs	x8, x8, #0x1
100705cb0:     	str	x8, [x25]
100705cb4:     	b.eq	0x100705dc0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x4a0>
100705cb8:     	cbz	x23, 0x100705dd4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x4b4>
100705cbc:     	bl	0x100707504 <_module_var_accessor_backend$services$canvas_collaboration$network$ipaddress>
100705cc0:     	cbz	x0, 0x100706ec0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x15a0>
100705cc4:     	mov	x1, x0
100705cc8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100705ccc:     	ldr	x2, [x8, #0x68]
100705cd0:     	mov	x0, x20
100705cd4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100705cd8:     	cbz	x0, 0x100706084 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x764>
100705cdc:     	mov	x24, x0
100705ce0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100705ce4:     	ldr	x2, [x8, #0x70]
100705ce8:     	mov	x0, x20
100705cec:     	mov	x1, x23
100705cf0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100705cf4:     	cbz	x0, 0x100705dfc <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x4dc>
100705cf8:     	mov	x25, x0
100705cfc:     	cmp	x0, x26
100705d00:     	b.eq	0x100705e38 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x518>
100705d04:     	cmp	x25, x27
100705d08:     	b.eq	0x100705ed8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x5b8>
100705d0c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100705d10:     	ldr	x8, [x8, #0x388]
100705d14:     	cmp	x25, x8
100705d18:     	b.eq	0x100705ed8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x5b8>
100705d1c:     	ldr	x8, [x25, #0x8]
100705d20:     	ldr	x9, [x8, #0x60]
100705d24:     	cbz	x9, 0x100705e40 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x520>
100705d28:     	ldr	x9, [x9, #0x48]
100705d2c:     	cbz	x9, 0x100705e40 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x520>
100705d30:     	mov	x0, x25
100705d34:     	blr	x9
100705d38:     	sxtw	x0, w0
100705d3c:     	b	0x100705e74 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x554>
100705d40:     	ldr	q0, [x20, #0x60]
100705d44:     	str	q0, [sp, #0x80]
100705d48:     	ldr	x8, [x20, #0x70]
100705d4c:     	str	x8, [sp, #0x90]
100705d50:     	stp	xzr, xzr, [x20, #0x68]
100705d54:     	str	xzr, [x20, #0x60]
100705d58:     	ldr	x8, [x24]
100705d5c:     	subs	x8, x8, #0x1
100705d60:     	str	x8, [x24]
100705d64:     	b.ne	0x1007064e4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbc4>
100705d68:     	ldr	x8, [x24, #0x8]
100705d6c:     	ldr	x8, [x8, #0x30]
100705d70:     	mov	x0, x24
100705d74:     	blr	x8
100705d78:     	b	0x1007064e4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbc4>
100705d7c:     	ldr	x8, [x23, #0x8]
100705d80:     	ldr	x8, [x8, #0x30]
100705d84:     	mov	x0, x23
100705d88:     	blr	x8
100705d8c:     	cbnz	x24, 0x100705be8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x2c8>
100705d90:     	mov	x25, #0x0               ; =0
100705d94:     	mov	x26, #0x0               ; =0
100705d98:     	mov	x23, #0x0               ; =0
100705d9c:     	b	0x100705de0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x4c0>
100705da0:     	ldr	x8, [x24, #0x8]
100705da4:     	ldr	x8, [x8, #0x30]
100705da8:     	mov	x0, x24
100705dac:     	blr	x8
100705db0:     	ldr	x8, [x25]
100705db4:     	subs	x8, x8, #0x1
100705db8:     	str	x8, [x25]
100705dbc:     	b.ne	0x100705cb8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x398>
100705dc0:     	ldr	x8, [x25, #0x8]
100705dc4:     	ldr	x8, [x8, #0x30]
100705dc8:     	mov	x0, x25
100705dcc:     	blr	x8
100705dd0:     	cbnz	x23, 0x100705cbc <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x39c>
100705dd4:     	mov	x25, #0x0               ; =0
100705dd8:     	mov	x26, #0x0               ; =0
100705ddc:     	mov	x24, #0x0               ; =0
100705de0:     	ldr	q0, [x20, #0x60]
100705de4:     	str	q0, [sp, #0x80]
100705de8:     	ldr	x8, [x20, #0x70]
100705dec:     	str	x8, [sp, #0x90]
100705df0:     	stp	xzr, xzr, [x20, #0x68]
100705df4:     	str	xzr, [x20, #0x60]
100705df8:     	b	0x1007064f4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbd4>
100705dfc:     	ldr	q0, [x20, #0x60]
100705e00:     	str	q0, [sp, #0x80]
100705e04:     	ldr	x8, [x20, #0x70]
100705e08:     	str	x8, [sp, #0x90]
100705e0c:     	stp	xzr, xzr, [x20, #0x68]
100705e10:     	str	xzr, [x20, #0x60]
100705e14:     	ldr	x8, [x24]
100705e18:     	subs	x8, x8, #0x1
100705e1c:     	str	x8, [x24]
100705e20:     	b.ne	0x10070609c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x77c>
100705e24:     	ldr	x8, [x24, #0x8]
100705e28:     	ldr	x8, [x8, #0x30]
100705e2c:     	mov	x0, x24
100705e30:     	blr	x8
100705e34:     	b	0x10070609c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x77c>
100705e38:     	mov	x25, x26
100705e3c:     	b	0x100705f10 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x5f0>
100705e40:     	ldr	x9, [x8, #0x70]
100705e44:     	cbz	x9, 0x100705e5c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x53c>
100705e48:     	ldr	x9, [x9]
100705e4c:     	cbz	x9, 0x100705e5c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x53c>
100705e50:     	mov	x0, x25
100705e54:     	blr	x9
100705e58:     	b	0x100705e74 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x554>
100705e5c:     	ldr	x8, [x8, #0x68]
100705e60:     	cbz	x8, 0x100705f10 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x5f0>
100705e64:     	ldr	x8, [x8]
100705e68:     	cbz	x8, 0x100705f10 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x5f0>
100705e6c:     	mov	x0, x25
100705e70:     	blr	x8
100705e74:     	cmp	x0, #0x0
100705e78:     	b.gt	0x100705f10 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x5f0>
100705e7c:     	cbz	x0, 0x100705ed8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x5b8>
100705e80:     	ldr	q0, [x20, #0x60]
100705e84:     	str	q0, [sp, #0x80]
100705e88:     	ldr	x8, [x20, #0x70]
100705e8c:     	str	x8, [sp, #0x90]
100705e90:     	stp	xzr, xzr, [x20, #0x68]
100705e94:     	str	xzr, [x20, #0x60]
100705e98:     	ldr	x8, [x24]
100705e9c:     	subs	x8, x8, #0x1
100705ea0:     	str	x8, [x24]
100705ea4:     	b.ne	0x100705eb8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x598>
100705ea8:     	ldr	x8, [x24, #0x8]
100705eac:     	ldr	x8, [x8, #0x30]
100705eb0:     	mov	x0, x24
100705eb4:     	blr	x8
100705eb8:     	ldr	x8, [x25]
100705ebc:     	subs	x8, x8, #0x1
100705ec0:     	str	x8, [x25]
100705ec4:     	b.ne	0x10070609c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x77c>
100705ec8:     	ldr	x8, [x25, #0x8]
100705ecc:     	ldr	x8, [x8, #0x30]
100705ed0:     	mov	x0, x25
100705ed4:     	b	0x100705e30 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x510>
100705ed8:     	ldr	x8, [x25]
100705edc:     	subs	x8, x8, #0x1
100705ee0:     	str	x8, [x25]
100705ee4:     	b.ne	0x100705ef8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x5d8>
100705ee8:     	ldr	x8, [x25, #0x8]
100705eec:     	ldr	x8, [x8, #0x30]
100705ef0:     	mov	x0, x25
100705ef4:     	blr	x8
100705ef8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100705efc:     	add	x8, x8, #0xf78
100705f00:     	ldr	x25, [x8, #0x48]
100705f04:     	ldr	x8, [x25]
100705f08:     	add	x8, x8, #0x1
100705f0c:     	str	x8, [x25]
100705f10:     	mov	w8, #0x17               ; =23
100705f14:     	str	w8, [x22, #0x28]
100705f18:     	mov	x0, x20
100705f1c:     	mov	x1, x24
100705f20:     	mov	x2, x25
100705f24:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100705f28:     	mov	x26, x0
100705f2c:     	ldr	x8, [x24]
100705f30:     	subs	x8, x8, #0x1
100705f34:     	str	x8, [x24]
100705f38:     	b.eq	0x100706050 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x730>
100705f3c:     	ldr	x8, [x25]
100705f40:     	subs	x8, x8, #0x1
100705f44:     	str	x8, [x25]
100705f48:     	b.eq	0x100706070 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x750>
100705f4c:     	cbz	x26, 0x100706084 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x764>
100705f50:     	ldr	x0, [x21, #0x10]
100705f54:     	str	x26, [x21, #0x10]
100705f58:     	cbz	x0, 0x100705f78 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x658>
100705f5c:     	ldr	x8, [x0]
100705f60:     	subs	x8, x8, #0x1
100705f64:     	str	x8, [x0]
100705f68:     	b.ne	0x100705f78 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x658>
100705f6c:     	ldr	x8, [x0, #0x8]
100705f70:     	ldr	x8, [x8, #0x30]
100705f74:     	blr	x8
100705f78:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100705f7c:     	ldr	x2, [x8, #0x78]
100705f80:     	mov	x0, x20
100705f84:     	mov	x1, x23
100705f88:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100705f8c:     	cbz	x0, 0x100706240 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x920>
100705f90:     	mov	x24, x0
100705f94:     	bl	0x1007073e0 <_module_var_accessor_backend$services$canvas_collaboration$network$require>
100705f98:     	mov	x25, x0
100705f9c:     	cbz	x0, 0x100706fdc <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x16bc>
100705fa0:     	ldr	x1, [x21, #0x10]
100705fa4:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100705fa8:     	ldr	x2, [x8, #0x90]
100705fac:     	mov	x0, x20
100705fb0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100705fb4:     	cbz	x0, 0x100706460 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xb40>
100705fb8:     	mov	x27, x0
100705fbc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100705fc0:     	ldr	x1, [x8, #0x98]
100705fc4:     	bl	0x1024318a0 <_RICH_COMPARE_EQ_OBJECT_OBJECT_LONG>
100705fc8:     	mov	x26, x0
100705fcc:     	ldr	x8, [x27]
100705fd0:     	subs	x8, x8, #0x1
100705fd4:     	str	x8, [x27]
100705fd8:     	b.ne	0x100705fec <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x6cc>
100705fdc:     	ldr	x8, [x27, #0x8]
100705fe0:     	ldr	x8, [x8, #0x30]
100705fe4:     	mov	x0, x27
100705fe8:     	blr	x8
100705fec:     	cbz	x26, 0x10070646c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xb4c>
100705ff0:     	mov	x0, x26
100705ff4:     	bl	0x100707628 <_CHECK_IF_TRUE>
100705ff8:     	cmp	w0, #0x1
100705ffc:     	b.eq	0x100706288 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x968>
100706000:     	cmn	w0, #0x1
100706004:     	b.ne	0x100706330 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xa10>
100706008:     	ldr	q0, [x20, #0x60]
10070600c:     	str	q0, [sp, #0x80]
100706010:     	ldr	x8, [x20, #0x70]
100706014:     	str	x8, [sp, #0x90]
100706018:     	stp	xzr, xzr, [x20, #0x68]
10070601c:     	str	xzr, [x20, #0x60]
100706020:     	ldr	x8, [x26]
100706024:     	subs	x8, x8, #0x1
100706028:     	str	x8, [x26]
10070602c:     	b.ne	0x100706040 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x720>
100706030:     	ldr	x8, [x26, #0x8]
100706034:     	ldr	x8, [x8, #0x30]
100706038:     	mov	x0, x26
10070603c:     	blr	x8
100706040:     	mov	x25, #0x0               ; =0
100706044:     	mov	x26, #0x0               ; =0
100706048:     	mov	w1, #0x1c               ; =28
10070604c:     	b	0x1007064f8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbd8>
100706050:     	ldr	x8, [x24, #0x8]
100706054:     	ldr	x8, [x8, #0x30]
100706058:     	mov	x0, x24
10070605c:     	blr	x8
100706060:     	ldr	x8, [x25]
100706064:     	subs	x8, x8, #0x1
100706068:     	str	x8, [x25]
10070606c:     	b.ne	0x100705f4c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x62c>
100706070:     	ldr	x8, [x25, #0x8]
100706074:     	ldr	x8, [x8, #0x30]
100706078:     	mov	x0, x25
10070607c:     	blr	x8
100706080:     	cbnz	x26, 0x100705f50 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x630>
100706084:     	ldr	q0, [x20, #0x60]
100706088:     	str	q0, [sp, #0x80]
10070608c:     	ldr	x8, [x20, #0x70]
100706090:     	str	x8, [sp, #0x90]
100706094:     	stp	xzr, xzr, [x20, #0x68]
100706098:     	str	xzr, [x20, #0x60]
10070609c:     	mov	w1, #0x17               ; =23
1007060a0:     	ldr	q0, [sp, #0x80]
1007060a4:     	stur	q0, [x29, #-0x80]
1007060a8:     	ldr	x8, [sp, #0x90]
1007060ac:     	stur	x8, [x29, #-0x70]
1007060b0:     	stp	xzr, xzr, [sp, #0x88]
1007060b4:     	str	xzr, [sp, #0x80]
1007060b8:     	ldr	x24, [x20, #0x140]
1007060bc:     	cbz	x24, 0x1007060cc <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x7ac>
1007060c0:     	ldr	x8, [x24]
1007060c4:     	add	x8, x8, #0x1
1007060c8:     	str	x8, [x24]
1007060cc:     	ldur	x25, [x29, #-0x70]
1007060d0:     	mov	x0, x22
1007060d4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007060d8:     	cbz	x25, 0x1007060ec <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x7cc>
1007060dc:     	str	x25, [x0, #0x10]
1007060e0:     	ldr	x8, [x25]
1007060e4:     	add	x8, x8, #0x1
1007060e8:     	str	x8, [x25]
1007060ec:     	ldur	x8, [x29, #-0x70]
1007060f0:     	cbz	x8, 0x10070611c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x7fc>
1007060f4:     	ldr	x9, [x8]
1007060f8:     	subs	x9, x9, #0x1
1007060fc:     	str	x9, [x8]
100706100:     	b.ne	0x10070611c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x7fc>
100706104:     	ldr	x9, [x8, #0x8]
100706108:     	ldr	x9, [x9, #0x30]
10070610c:     	mov	x25, x0
100706110:     	mov	x0, x8
100706114:     	blr	x9
100706118:     	mov	x0, x25
10070611c:     	stur	x0, [x29, #-0x70]
100706120:     	sub	x1, x29, #0x80
100706124:     	mov	x0, x20
100706128:     	bl	0x1007076e8 <_PUBLISH_CURRENT_EXCEPTION>
10070612c:     	ldr	x8, [x20, #0x140]
100706130:     	ldr	x1, [x8, #0x8]
100706134:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100706138:     	ldr	x8, [x8, #0x1e8]
10070613c:     	ldr	x2, [x8]
100706140:     	mov	x0, x20
100706144:     	bl	0x100707828 <_EXCEPTION_MATCH_BOOL>
100706148:     	cbz	w0, 0x100706188 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x868>
10070614c:     	bl	0x10070794c <_module_var_accessor_backend$services$canvas_collaboration$network$CollaborationError>
100706150:     	cbz	x0, 0x100706f14 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x15f4>
100706154:     	mov	x1, x0
100706158:     	mov	w8, #0x1a               ; =26
10070615c:     	str	w8, [x22, #0x28]
100706160:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100706164:     	ldr	x2, [x8, #0x88]
100706168:     	mov	x0, x20
10070616c:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100706170:     	cbz	x0, 0x1007061bc <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x89c>
100706174:     	str	x0, [sp, #0x80]
100706178:     	add	x1, sp, #0x80
10070617c:     	mov	x0, x20
100706180:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100706184:     	b	0x1007061d4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x8b4>
100706188:     	add	x1, sp, #0x80
10070618c:     	mov	x0, x20
100706190:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100706194:     	tbz	w0, #0x0, 0x100706f2c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x160c>
100706198:     	mov	w1, #0x0                ; =0
10070619c:     	ldr	x8, [sp, #0x90]
1007061a0:     	cbz	x8, 0x1007061d8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x8b8>
1007061a4:     	ldr	x9, [x8, #0x18]
1007061a8:     	cmp	x9, x22
1007061ac:     	b.ne	0x1007061d8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x8b8>
1007061b0:     	ldr	w8, [x8, #0x24]
1007061b4:     	str	w8, [x22, #0x28]
1007061b8:     	b	0x1007061d8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x8b8>
1007061bc:     	ldr	q0, [x20, #0x60]
1007061c0:     	str	q0, [sp, #0x80]
1007061c4:     	ldr	x8, [x20, #0x70]
1007061c8:     	str	x8, [sp, #0x90]
1007061cc:     	stp	xzr, xzr, [x20, #0x68]
1007061d0:     	str	xzr, [x20, #0x60]
1007061d4:     	mov	w1, #0x1a               ; =26
1007061d8:     	ldr	q0, [sp, #0x80]
1007061dc:     	str	q0, [sp, #0x60]
1007061e0:     	ldr	x8, [sp, #0x90]
1007061e4:     	str	x8, [sp, #0x70]
1007061e8:     	stp	xzr, xzr, [sp, #0x88]
1007061ec:     	str	xzr, [sp, #0x80]
1007061f0:     	ldr	x0, [x20, #0x140]
1007061f4:     	str	x24, [x20, #0x140]
1007061f8:     	cbz	x0, 0x100706220 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x900>
1007061fc:     	ldr	x8, [x0]
100706200:     	subs	x8, x8, #0x1
100706204:     	str	x8, [x0]
100706208:     	b.ne	0x100706220 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x900>
10070620c:     	ldr	x8, [x0, #0x8]
100706210:     	ldr	x8, [x8, #0x30]
100706214:     	mov	x24, x1
100706218:     	blr	x8
10070621c:     	mov	x1, x24
100706220:     	mov	x25, #0x0               ; =0
100706224:     	mov	x26, #0x0               ; =0
100706228:     	mov	x24, #0x0               ; =0
10070622c:     	ldr	q0, [sp, #0x60]
100706230:     	str	q0, [sp, #0x80]
100706234:     	ldr	x8, [sp, #0x70]
100706238:     	str	x8, [sp, #0x90]
10070623c:     	b	0x1007064f8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbd8>
100706240:     	ldr	q0, [x20, #0x60]
100706244:     	str	q0, [sp, #0x80]
100706248:     	ldr	x8, [x20, #0x70]
10070624c:     	str	x8, [sp, #0x90]
100706250:     	stp	xzr, xzr, [x20, #0x68]
100706254:     	str	xzr, [x20, #0x60]
100706258:     	mov	w1, #0x18               ; =24
10070625c:     	b	0x1007060a0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x780>
100706260:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100706264:     	ldr	x2, [x8, #0x28]
100706268:     	add	x1, sp, #0x80
10070626c:     	mov	x0, x20
100706270:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100706274:     	mov	x25, #0x0               ; =0
100706278:     	mov	x26, #0x0               ; =0
10070627c:     	mov	x24, #0x0               ; =0
100706280:     	mov	w1, #0x14               ; =20
100706284:     	b	0x1007064f8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbd8>
100706288:     	ldr	x8, [x26]
10070628c:     	subs	x8, x8, #0x1
100706290:     	str	x8, [x26]
100706294:     	b.ne	0x1007062a8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x988>
100706298:     	ldr	x8, [x26, #0x8]
10070629c:     	ldr	x8, [x8, #0x30]
1007062a0:     	mov	x0, x26
1007062a4:     	blr	x8
1007062a8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007062ac:     	ldr	x0, [x8, #0xa0]
1007062b0:     	bl	0x100707a70 <_MAKE_ITERATOR_INFALLIBLE>
1007062b4:     	mov	x26, x0
1007062b8:     	stur	x21, [x29, #-0x80]
1007062bc:     	ldr	x8, [x21]
1007062c0:     	add	x8, x8, #0x1
1007062c4:     	str	x8, [x21]
1007062c8:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
1007062cc:     	stur	x0, [x29, #-0x78]
1007062d0:     	sub	x0, x29, #0x80
1007062d4:     	bl	0x100707b54 <_MAKE_GENERATOR_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint$$$genexpr__1_genexpr>
1007062d8:     	mov	x27, x0
1007062dc:     	ldr	x8, [x26]
1007062e0:     	subs	x8, x8, #0x1
1007062e4:     	str	x8, [x26]
1007062e8:     	b.ne	0x1007062fc <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x9dc>
1007062ec:     	ldr	x8, [x26, #0x8]
1007062f0:     	ldr	x8, [x8, #0x30]
1007062f4:     	mov	x0, x26
1007062f8:     	blr	x8
1007062fc:     	mov	x0, x20
100706300:     	mov	x1, x27
100706304:     	bl	0x10256facc <_BUILTIN_ANY>
100706308:     	mov	x26, x0
10070630c:     	ldr	x8, [x27]
100706310:     	subs	x8, x8, #0x1
100706314:     	str	x8, [x27]
100706318:     	b.ne	0x10070632c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xa0c>
10070631c:     	ldr	x8, [x27, #0x8]
100706320:     	ldr	x8, [x8, #0x30]
100706324:     	mov	x0, x27
100706328:     	blr	x8
10070632c:     	cbz	x26, 0x10070646c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xb4c>
100706330:     	adrp	x9, 0x1025ff000 <__MergedGlobals.93+0xc8>
100706334:     	add	x9, x9, #0x30
100706338:     	ldr	x8, [x9]
10070633c:     	ldr	x9, [x9, #0x78]
100706340:     	mov	w10, #0x1c              ; =28
100706344:     	str	w10, [x22, #0x28]
100706348:     	stp	x26, x8, [x29, #-0x80]
10070634c:     	stur	x9, [x29, #-0x70]
100706350:     	sub	x2, x29, #0x80
100706354:     	mov	x0, x20
100706358:     	mov	x1, x25
10070635c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100706360:     	ldr	x8, [x26]
100706364:     	subs	x8, x8, #0x1
100706368:     	str	x8, [x26]
10070636c:     	b.ne	0x100706388 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xa68>
100706370:     	ldr	x8, [x26, #0x8]
100706374:     	ldr	x8, [x8, #0x30]
100706378:     	mov	x25, x0
10070637c:     	mov	x0, x26
100706380:     	blr	x8
100706384:     	mov	x0, x25
100706388:     	cbz	x0, 0x100706460 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xb40>
10070638c:     	ldr	x8, [x0]
100706390:     	subs	x8, x8, #0x1
100706394:     	str	x8, [x0]
100706398:     	b.ne	0x1007063a8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xa88>
10070639c:     	ldr	x8, [x0, #0x8]
1007063a0:     	ldr	x8, [x8, #0x30]
1007063a4:     	blr	x8
1007063a8:     	bl	0x1007073e0 <_module_var_accessor_backend$services$canvas_collaboration$network$require>
1007063ac:     	mov	x25, x0
1007063b0:     	cbz	x0, 0x1007070f0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x17d0>
1007063b4:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007063b8:     	ldr	x2, [x8, #0xb0]
1007063bc:     	mov	x0, x20
1007063c0:     	mov	x1, x23
1007063c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007063c8:     	cbz	x0, 0x100706aa4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1184>
1007063cc:     	mov	x27, x0
1007063d0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007063d4:     	ldr	x1, [x8, #0xb8]
1007063d8:     	bl	0x102430d3c <_RICH_COMPARE_EQ_OBJECT_OBJECT_UNICODE>
1007063dc:     	mov	x26, x0
1007063e0:     	ldr	x8, [x27]
1007063e4:     	subs	x8, x8, #0x1
1007063e8:     	str	x8, [x27]
1007063ec:     	b.ne	0x100706400 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xae0>
1007063f0:     	ldr	x8, [x27, #0x8]
1007063f4:     	ldr	x8, [x8, #0x30]
1007063f8:     	mov	x0, x27
1007063fc:     	blr	x8
100706400:     	cbz	x26, 0x100706ab0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1190>
100706404:     	mov	x0, x26
100706408:     	bl	0x100707628 <_CHECK_IF_TRUE>
10070640c:     	cmp	w0, #0x1
100706410:     	b.eq	0x100706808 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xee8>
100706414:     	cmn	w0, #0x1
100706418:     	b.ne	0x100706ae0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x11c0>
10070641c:     	ldr	q0, [x20, #0x60]
100706420:     	str	q0, [sp, #0x80]
100706424:     	ldr	x8, [x20, #0x70]
100706428:     	str	x8, [sp, #0x90]
10070642c:     	stp	xzr, xzr, [x20, #0x68]
100706430:     	str	xzr, [x20, #0x60]
100706434:     	ldr	x8, [x26]
100706438:     	subs	x8, x8, #0x1
10070643c:     	str	x8, [x26]
100706440:     	b.ne	0x100706454 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xb34>
100706444:     	ldr	x8, [x26, #0x8]
100706448:     	ldr	x8, [x8, #0x30]
10070644c:     	mov	x0, x26
100706450:     	blr	x8
100706454:     	mov	x25, #0x0               ; =0
100706458:     	mov	x26, #0x0               ; =0
10070645c:     	b	0x100706acc <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x11ac>
100706460:     	mov	x25, #0x0               ; =0
100706464:     	mov	x26, #0x0               ; =0
100706468:     	b	0x100706470 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xb50>
10070646c:     	mov	x25, #0x0               ; =0
100706470:     	ldr	q0, [x20, #0x60]
100706474:     	str	q0, [sp, #0x80]
100706478:     	ldr	x8, [x20, #0x70]
10070647c:     	str	x8, [sp, #0x90]
100706480:     	stp	xzr, xzr, [x20, #0x68]
100706484:     	str	xzr, [x20, #0x60]
100706488:     	mov	w1, #0x1c               ; =28
10070648c:     	b	0x1007064f8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbd8>
100706490:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100706494:     	ldr	x1, [x8, #0x40]
100706498:     	bl	0x100705408 <_GET_STRING_DICT_VALUE>
10070649c:     	mov	x1, x0
1007064a0:     	b	0x1007064cc <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbac>
1007064a4:     	adrp	x25, 0x1025fe000 <__MergedGlobals.106+0x340>
1007064a8:     	add	x25, x25, #0xf90
1007064ac:     	ldr	x1, [x25, #0xb0]
1007064b0:     	ldr	x2, [x1, #0x18]
1007064b4:     	mov	x0, x23
1007064b8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007064bc:     	str	x0, [x25]
1007064c0:     	tbnz	x0, #0x3f, 0x1007064d0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbb0>
1007064c4:     	add	x8, x24, x0, lsl #4
1007064c8:     	ldr	x1, [x8, #0x8]
1007064cc:     	cbnz	x1, 0x100705ba4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x284>
1007064d0:     	add	x1, sp, #0x80
1007064d4:     	sub	x2, x29, #0x80
1007064d8:     	mov	x0, x20
1007064dc:     	bl	0x102498928 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint.cold.1>
1007064e0:     	tbz	w0, #0x0, 0x100706800 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xee0>
1007064e4:     	mov	x25, #0x0               ; =0
1007064e8:     	mov	x26, #0x0               ; =0
1007064ec:     	mov	x24, #0x0               ; =0
1007064f0:     	mov	x23, #0x0               ; =0
1007064f4:     	mov	w1, #0x15               ; =21
1007064f8:     	ldr	x27, [sp, #0x90]
1007064fc:     	cbz	x27, 0x100706530 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xc10>
100706500:     	ldr	x8, [x27, #0x18]
100706504:     	cmp	x8, x22
100706508:     	b.eq	0x10070656c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xc4c>
10070650c:     	mov	x0, x22
100706510:     	bl	0x102443930 <_MAKE_TRACEBACK>
100706514:     	str	x27, [x0, #0x10]
100706518:     	ldr	x8, [x27]
10070651c:     	add	x8, x8, #0x1
100706520:     	str	x8, [x27]
100706524:     	ldr	x8, [sp, #0x90]
100706528:     	cbnz	x8, 0x100706540 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xc20>
10070652c:     	b	0x100706568 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xc48>
100706530:     	mov	x0, x22
100706534:     	bl	0x102443930 <_MAKE_TRACEBACK>
100706538:     	ldr	x8, [sp, #0x90]
10070653c:     	cbz	x8, 0x100706568 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xc48>
100706540:     	ldr	x9, [x8]
100706544:     	subs	x9, x9, #0x1
100706548:     	str	x9, [x8]
10070654c:     	b.ne	0x100706568 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xc48>
100706550:     	ldr	x9, [x8, #0x8]
100706554:     	ldr	x9, [x9, #0x30]
100706558:     	mov	x27, x0
10070655c:     	mov	x0, x8
100706560:     	blr	x9
100706564:     	mov	x0, x27
100706568:     	str	x0, [sp, #0x90]
10070656c:     	stp	x26, x25, [sp, #0x28]
100706570:     	stp	x24, xzr, [sp, #0x18]
100706574:     	stp	x23, x21, [sp, #0x8]
100706578:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
10070657c:     	add	x1, x1, #0x30c
100706580:     	str	x19, [sp]
100706584:     	mov	x0, x22
100706588:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10070658c:     	ldr	x0, [x28, #0xf80]
100706590:     	cmp	x22, x0
100706594:     	b.ne	0x1007065b8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xc98>
100706598:     	ldr	x8, [x0]
10070659c:     	subs	x8, x8, #0x1
1007065a0:     	str	x8, [x0]
1007065a4:     	b.ne	0x1007065b4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xc94>
1007065a8:     	ldr	x8, [x0, #0x8]
1007065ac:     	ldr	x8, [x8, #0x30]
1007065b0:     	blr	x8
1007065b4:     	str	xzr, [x28, #0xf80]
1007065b8:     	ldr	x8, [x20, #0x38]
1007065bc:     	ldr	x9, [x8, #0x8]
1007065c0:     	ldp	x22, x9, [x9, #0x28]
1007065c4:     	str	x9, [x8, #0x8]
1007065c8:     	mov	w8, #-0x1               ; =-1
1007065cc:     	str	w8, [x22, #0x40]
1007065d0:     	ldr	x0, [x22, #0x10]
1007065d4:     	cbz	x0, 0x1007065ec <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xccc>
1007065d8:     	str	xzr, [x22, #0x10]
1007065dc:     	ldr	x8, [x0]
1007065e0:     	subs	x8, x8, #0x1
1007065e4:     	str	x8, [x0]
1007065e8:     	b.eq	0x1007067bc <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xe9c>
1007065ec:     	ldr	x8, [x22]
1007065f0:     	subs	x8, x8, #0x1
1007065f4:     	str	x8, [x22]
1007065f8:     	b.ne	0x10070660c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xcec>
1007065fc:     	ldr	x8, [x22, #0x8]
100706600:     	ldr	x8, [x8, #0x30]
100706604:     	mov	x0, x22
100706608:     	blr	x8
10070660c:     	str	xzr, [x22, #0x88]
100706610:     	ldr	q0, [sp, #0x80]
100706614:     	str	q0, [sp, #0x40]
100706618:     	ldr	x8, [sp, #0x90]
10070661c:     	str	x8, [sp, #0x50]
100706620:     	stp	xzr, xzr, [sp, #0x80]
100706624:     	str	xzr, [sp, #0x90]
100706628:     	cbz	x23, 0x10070663c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xd1c>
10070662c:     	ldr	x8, [x23]
100706630:     	subs	x8, x8, #0x1
100706634:     	str	x8, [x23]
100706638:     	b.eq	0x1007067dc <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xebc>
10070663c:     	ldr	x8, [x21]
100706640:     	subs	x8, x8, #0x1
100706644:     	str	x8, [x21]
100706648:     	b.ne	0x10070665c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xd3c>
10070664c:     	ldr	x8, [x21, #0x8]
100706650:     	ldr	x8, [x8, #0x30]
100706654:     	mov	x0, x21
100706658:     	blr	x8
10070665c:     	cbz	x24, 0x100706680 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xd60>
100706660:     	ldr	x8, [x24]
100706664:     	subs	x8, x8, #0x1
100706668:     	str	x8, [x24]
10070666c:     	b.ne	0x100706680 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xd60>
100706670:     	ldr	x8, [x24, #0x8]
100706674:     	ldr	x8, [x8, #0x30]
100706678:     	mov	x0, x24
10070667c:     	blr	x8
100706680:     	cbz	x26, 0x1007066a4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xd84>
100706684:     	ldr	x8, [x26]
100706688:     	subs	x8, x8, #0x1
10070668c:     	str	x8, [x26]
100706690:     	b.ne	0x1007066a4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xd84>
100706694:     	ldr	x8, [x26, #0x8]
100706698:     	ldr	x8, [x8, #0x30]
10070669c:     	mov	x0, x26
1007066a0:     	blr	x8
1007066a4:     	cbz	x25, 0x1007066c8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xda8>
1007066a8:     	ldr	x8, [x25]
1007066ac:     	subs	x8, x8, #0x1
1007066b0:     	str	x8, [x25]
1007066b4:     	b.ne	0x1007066c8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xda8>
1007066b8:     	ldr	x8, [x25, #0x8]
1007066bc:     	ldr	x8, [x8, #0x30]
1007066c0:     	mov	x0, x25
1007066c4:     	blr	x8
1007066c8:     	ldr	q0, [sp, #0x40]
1007066cc:     	str	q0, [sp, #0x80]
1007066d0:     	ldr	x8, [sp, #0x50]
1007066d4:     	str	x8, [sp, #0x90]
1007066d8:     	ldr	x8, [x19]
1007066dc:     	subs	x8, x8, #0x1
1007066e0:     	str	x8, [x19]
1007066e4:     	b.ne	0x1007066f8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xdd8>
1007066e8:     	ldr	x8, [x19, #0x8]
1007066ec:     	ldr	x8, [x8, #0x30]
1007066f0:     	mov	x0, x19
1007066f4:     	blr	x8
1007066f8:     	ldr	x8, [sp, #0x90]
1007066fc:     	ldp	x0, x21, [x20, #0x60]
100706700:     	ldr	x19, [x20, #0x70]
100706704:     	ldr	q0, [sp, #0x80]
100706708:     	str	q0, [x20, #0x60]
10070670c:     	str	x8, [x20, #0x70]
100706710:     	cbz	x0, 0x100706730 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xe10>
100706714:     	ldr	x8, [x0]
100706718:     	subs	x8, x8, #0x1
10070671c:     	str	x8, [x0]
100706720:     	b.ne	0x100706730 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xe10>
100706724:     	ldr	x8, [x0, #0x8]
100706728:     	ldr	x8, [x8, #0x30]
10070672c:     	blr	x8
100706730:     	cbz	x21, 0x100706754 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xe34>
100706734:     	ldr	x8, [x21]
100706738:     	subs	x8, x8, #0x1
10070673c:     	str	x8, [x21]
100706740:     	b.ne	0x100706754 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xe34>
100706744:     	ldr	x8, [x21, #0x8]
100706748:     	ldr	x8, [x8, #0x30]
10070674c:     	mov	x0, x21
100706750:     	blr	x8
100706754:     	mov	x0, #0x0                ; =0
100706758:     	cbz	x19, 0x100706784 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xe64>
10070675c:     	ldr	x8, [x19]
100706760:     	subs	x8, x8, #0x1
100706764:     	str	x8, [x19]
100706768:     	b.ne	0x100706784 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xe64>
10070676c:     	ldr	x8, [x19, #0x8]
100706770:     	ldr	x8, [x8, #0x30]
100706774:     	mov	x20, x0
100706778:     	mov	x0, x19
10070677c:     	blr	x8
100706780:     	mov	x0, x20
100706784:     	ldur	x8, [x29, #-0x60]
100706788:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070678c:     	ldr	x9, [x9, #0x10]
100706790:     	ldr	x9, [x9]
100706794:     	cmp	x9, x8
100706798:     	b.ne	0x100706ff4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x16d4>
10070679c:     	ldp	x29, x30, [sp, #0x120]
1007067a0:     	ldp	x20, x19, [sp, #0x110]
1007067a4:     	ldp	x22, x21, [sp, #0x100]
1007067a8:     	ldp	x24, x23, [sp, #0xf0]
1007067ac:     	ldp	x26, x25, [sp, #0xe0]
1007067b0:     	ldp	x28, x27, [sp, #0xd0]
1007067b4:     	add	sp, sp, #0x130
1007067b8:     	ret
1007067bc:     	ldr	x8, [x0, #0x8]
1007067c0:     	ldr	x8, [x8, #0x30]
1007067c4:     	blr	x8
1007067c8:     	ldr	x8, [x22]
1007067cc:     	subs	x8, x8, #0x1
1007067d0:     	str	x8, [x22]
1007067d4:     	b.ne	0x10070660c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xcec>
1007067d8:     	b	0x1007065fc <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xcdc>
1007067dc:     	ldr	x8, [x23, #0x8]
1007067e0:     	ldr	x8, [x8, #0x30]
1007067e4:     	mov	x0, x23
1007067e8:     	blr	x8
1007067ec:     	ldr	x8, [x21]
1007067f0:     	subs	x8, x8, #0x1
1007067f4:     	str	x8, [x21]
1007067f8:     	b.ne	0x10070665c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xd3c>
1007067fc:     	b	0x10070664c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xd2c>
100706800:     	ldur	x1, [x29, #-0x80]
100706804:     	b	0x100705ba4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x284>
100706808:     	ldr	x8, [x26]
10070680c:     	subs	x8, x8, #0x1
100706810:     	str	x8, [x26]
100706814:     	b.ne	0x100706828 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xf08>
100706818:     	ldr	x8, [x26, #0x8]
10070681c:     	ldr	x8, [x8, #0x30]
100706820:     	mov	x0, x26
100706824:     	blr	x8
100706828:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10070682c:     	add	x8, x8, #0xf78
100706830:     	ldr	x2, [x8, #0x1d0]
100706834:     	mov	x0, x20
100706838:     	mov	x1, x23
10070683c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100706840:     	mov	x26, x0
100706844:     	cbz	x0, 0x100706ab0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1190>
100706848:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070684c:     	ldr	x0, [x8, #0xc0]
100706850:     	mov	x1, x26
100706854:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100706858:     	mov	x27, x0
10070685c:     	ldr	x8, [x26]
100706860:     	subs	x8, x8, #0x1
100706864:     	str	x8, [x26]
100706868:     	b.ne	0x10070687c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xf5c>
10070686c:     	ldr	x8, [x26, #0x8]
100706870:     	ldr	x8, [x8, #0x30]
100706874:     	mov	x0, x26
100706878:     	blr	x8
10070687c:     	cmn	w27, #0x1
100706880:     	b.eq	0x100706aa4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1184>
100706884:     	cmp	w27, #0x1
100706888:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070688c:     	ldr	x8, [x8, #0x3a0]
100706890:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100706894:     	ldr	x9, [x9, #0x380]
100706898:     	csel	x26, x8, x9, eq
10070689c:     	mov	x0, x26
1007068a0:     	bl	0x100707628 <_CHECK_IF_TRUE>
1007068a4:     	cmp	w0, #0x1
1007068a8:     	b.ne	0x100706ad4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x11b4>
1007068ac:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007068b0:     	ldr	x2, [x8, #0xc8]
1007068b4:     	mov	x0, x20
1007068b8:     	mov	x1, x23
1007068bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007068c0:     	mov	x26, x0
1007068c4:     	cbz	x0, 0x100706ab0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1190>
1007068c8:     	mov	x0, x26
1007068cc:     	bl	0x100707628 <_CHECK_IF_TRUE>
1007068d0:     	mov	x27, x0
1007068d4:     	ldr	x8, [x26]
1007068d8:     	subs	x8, x8, #0x1
1007068dc:     	str	x8, [x26]
1007068e0:     	b.ne	0x1007068f4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xfd4>
1007068e4:     	ldr	x8, [x26, #0x8]
1007068e8:     	ldr	x8, [x8, #0x30]
1007068ec:     	mov	x0, x26
1007068f0:     	blr	x8
1007068f4:     	cmn	w27, #0x1
1007068f8:     	b.eq	0x100706aa4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1184>
1007068fc:     	cmp	w27, #0x0
100706900:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100706904:     	ldr	x8, [x8, #0x3a0]
100706908:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070690c:     	ldr	x9, [x9, #0x380]
100706910:     	csel	x26, x8, x9, eq
100706914:     	mov	x0, x26
100706918:     	bl	0x100707628 <_CHECK_IF_TRUE>
10070691c:     	cmp	w0, #0x1
100706920:     	b.ne	0x100706ad4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x11b4>
100706924:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100706928:     	ldr	x2, [x8, #0xd0]
10070692c:     	mov	x0, x20
100706930:     	mov	x1, x23
100706934:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100706938:     	mov	x26, x0
10070693c:     	cbz	x0, 0x100706ab0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1190>
100706940:     	mov	x0, x26
100706944:     	bl	0x100707628 <_CHECK_IF_TRUE>
100706948:     	mov	x27, x0
10070694c:     	ldr	x8, [x26]
100706950:     	subs	x8, x8, #0x1
100706954:     	str	x8, [x26]
100706958:     	b.ne	0x10070696c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x104c>
10070695c:     	ldr	x8, [x26, #0x8]
100706960:     	ldr	x8, [x8, #0x30]
100706964:     	mov	x0, x26
100706968:     	blr	x8
10070696c:     	cmn	w27, #0x1
100706970:     	b.eq	0x100706aa4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1184>
100706974:     	cmp	w27, #0x0
100706978:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070697c:     	ldr	x8, [x8, #0x3a0]
100706980:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100706984:     	ldr	x9, [x9, #0x380]
100706988:     	csel	x26, x8, x9, eq
10070698c:     	mov	x0, x26
100706990:     	bl	0x100707628 <_CHECK_IF_TRUE>
100706994:     	cmp	w0, #0x1
100706998:     	b.ne	0x100706ad4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x11b4>
10070699c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007069a0:     	ldr	x2, [x8, #0xd8]
1007069a4:     	mov	x0, x20
1007069a8:     	mov	x1, x23
1007069ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007069b0:     	mov	x26, x0
1007069b4:     	cbz	x0, 0x100706ab0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1190>
1007069b8:     	mov	x0, x26
1007069bc:     	bl	0x100707628 <_CHECK_IF_TRUE>
1007069c0:     	mov	x27, x0
1007069c4:     	ldr	x8, [x26]
1007069c8:     	subs	x8, x8, #0x1
1007069cc:     	str	x8, [x26]
1007069d0:     	b.ne	0x1007069e4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x10c4>
1007069d4:     	ldr	x8, [x26, #0x8]
1007069d8:     	ldr	x8, [x8, #0x30]
1007069dc:     	mov	x0, x26
1007069e0:     	blr	x8
1007069e4:     	cmn	w27, #0x1
1007069e8:     	b.eq	0x100706aa4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1184>
1007069ec:     	cmp	w27, #0x0
1007069f0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007069f4:     	ldr	x8, [x8, #0x3a0]
1007069f8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007069fc:     	ldr	x9, [x9, #0x380]
100706a00:     	csel	x26, x8, x9, eq
100706a04:     	mov	x0, x26
100706a08:     	bl	0x100707628 <_CHECK_IF_TRUE>
100706a0c:     	cmp	w0, #0x1
100706a10:     	b.ne	0x100706ad4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x11b4>
100706a14:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100706a18:     	ldr	x2, [x8, #0xe0]
100706a1c:     	mov	x0, x20
100706a20:     	mov	x1, x23
100706a24:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100706a28:     	mov	x26, x0
100706a2c:     	cbz	x0, 0x100706ab0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1190>
100706a30:     	mov	x0, x26
100706a34:     	bl	0x100707628 <_CHECK_IF_TRUE>
100706a38:     	mov	x27, x0
100706a3c:     	ldr	x8, [x26]
100706a40:     	subs	x8, x8, #0x1
100706a44:     	str	x8, [x26]
100706a48:     	b.ne	0x100706a5c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x113c>
100706a4c:     	ldr	x8, [x26, #0x8]
100706a50:     	ldr	x8, [x8, #0x30]
100706a54:     	mov	x0, x26
100706a58:     	blr	x8
100706a5c:     	cmn	w27, #0x1
100706a60:     	b.eq	0x100706aa4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1184>
100706a64:     	cmp	w27, #0x0
100706a68:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100706a6c:     	ldr	x8, [x8, #0x3a0]
100706a70:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100706a74:     	ldr	x9, [x9, #0x380]
100706a78:     	csel	x26, x8, x9, eq
100706a7c:     	mov	x0, x26
100706a80:     	bl	0x100707628 <_CHECK_IF_TRUE>
100706a84:     	cmp	w0, #0x1
100706a88:     	b.ne	0x100706ad4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x11b4>
100706a8c:     	mov	x0, x24
100706a90:     	bl	0x100707628 <_CHECK_IF_TRUE>
100706a94:     	cmp	w0, #0x1
100706a98:     	b.eq	0x100707290 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1970>
100706a9c:     	cmn	w0, #0x1
100706aa0:     	b.ne	0x10070736c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1a4c>
100706aa4:     	mov	x25, #0x0               ; =0
100706aa8:     	mov	x26, #0x0               ; =0
100706aac:     	b	0x100706ab4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1194>
100706ab0:     	mov	x25, #0x0               ; =0
100706ab4:     	ldr	q0, [x20, #0x60]
100706ab8:     	str	q0, [sp, #0x80]
100706abc:     	ldr	x8, [x20, #0x70]
100706ac0:     	str	x8, [sp, #0x90]
100706ac4:     	stp	xzr, xzr, [x20, #0x68]
100706ac8:     	str	xzr, [x20, #0x60]
100706acc:     	mov	w1, #0x1d               ; =29
100706ad0:     	b	0x1007064f8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbd8>
100706ad4:     	ldr	x8, [x26]
100706ad8:     	add	x8, x8, #0x1
100706adc:     	str	x8, [x26]
100706ae0:     	adrp	x9, 0x1025ff000 <__MergedGlobals.93+0xc8>
100706ae4:     	add	x9, x9, #0x30
100706ae8:     	ldr	x8, [x9]
100706aec:     	ldr	x9, [x9, #0xc8]
100706af0:     	mov	w10, #0x1d              ; =29
100706af4:     	str	w10, [x22, #0x28]
100706af8:     	stp	x26, x8, [x29, #-0x80]
100706afc:     	stur	x9, [x29, #-0x70]
100706b00:     	sub	x2, x29, #0x80
100706b04:     	mov	x0, x20
100706b08:     	mov	x1, x25
100706b0c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100706b10:     	mov	x25, x0
100706b14:     	ldr	x8, [x26]
100706b18:     	subs	x8, x8, #0x1
100706b1c:     	str	x8, [x26]
100706b20:     	b.ne	0x100706b34 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1214>
100706b24:     	ldr	x8, [x26, #0x8]
100706b28:     	ldr	x8, [x8, #0x30]
100706b2c:     	mov	x0, x26
100706b30:     	blr	x8
100706b34:     	cbz	x25, 0x100706eb8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1598>
100706b38:     	ldr	x8, [x25]
100706b3c:     	subs	x8, x8, #0x1
100706b40:     	str	x8, [x25]
100706b44:     	b.ne	0x100706b58 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1238>
100706b48:     	ldr	x8, [x25, #0x8]
100706b4c:     	ldr	x8, [x8, #0x30]
100706b50:     	mov	x0, x25
100706b54:     	blr	x8
100706b58:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100706b5c:     	add	x8, x8, #0xf78
100706b60:     	ldr	x2, [x8, #0x160]
100706b64:     	mov	x0, x20
100706b68:     	mov	x1, x19
100706b6c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100706b70:     	cbz	x0, 0x100706e70 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1550>
100706b74:     	mov	x25, x0
100706b78:     	mov	w8, #0x1e               ; =30
100706b7c:     	str	w8, [x22, #0x28]
100706b80:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100706b84:     	ldr	x2, [x8, #0x100]
100706b88:     	mov	x0, x20
100706b8c:     	mov	x1, x25
100706b90:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100706b94:     	mov	x26, x0
100706b98:     	ldr	x8, [x25]
100706b9c:     	subs	x8, x8, #0x1
100706ba0:     	str	x8, [x25]
100706ba4:     	b.ne	0x100706bb8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1298>
100706ba8:     	ldr	x8, [x25, #0x8]
100706bac:     	ldr	x8, [x8, #0x30]
100706bb0:     	mov	x0, x25
100706bb4:     	blr	x8
100706bb8:     	cbz	x26, 0x100706e70 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1550>
100706bbc:     	mov	x0, x20
100706bc0:     	mov	w1, #0x2                ; =2
100706bc4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100706bc8:     	mov	x25, x0
100706bcc:     	str	x26, [x0, #0x18]
100706bd0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100706bd4:     	add	x8, x8, #0xf78
100706bd8:     	ldr	x2, [x8, #0x160]
100706bdc:     	mov	x0, x20
100706be0:     	mov	x1, x19
100706be4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100706be8:     	cbz	x0, 0x100706ed8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x15b8>
100706bec:     	mov	x26, x0
100706bf0:     	mov	w8, #0x1e               ; =30
100706bf4:     	str	w8, [x22, #0x28]
100706bf8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100706bfc:     	ldr	x2, [x8, #0x108]
100706c00:     	mov	x0, x20
100706c04:     	mov	x1, x26
100706c08:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100706c0c:     	mov	x27, x0
100706c10:     	ldr	x8, [x26]
100706c14:     	subs	x8, x8, #0x1
100706c18:     	str	x8, [x26]
100706c1c:     	b.ne	0x100706c30 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1310>
100706c20:     	ldr	x8, [x26, #0x8]
100706c24:     	ldr	x8, [x8, #0x30]
100706c28:     	mov	x0, x26
100706c2c:     	blr	x8
100706c30:     	cbz	x27, 0x100706ed8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x15b8>
100706c34:     	str	x27, [x25, #0x20]
100706c38:     	mov	x0, x25
100706c3c:     	bl	0x100707a70 <_MAKE_ITERATOR_INFALLIBLE>
100706c40:     	mov	x27, x0
100706c44:     	ldr	x8, [x25]
100706c48:     	subs	x8, x8, #0x1
100706c4c:     	str	x8, [x25]
100706c50:     	b.ne	0x100706c64 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1344>
100706c54:     	ldr	x8, [x25, #0x8]
100706c58:     	ldr	x8, [x8, #0x30]
100706c5c:     	mov	x0, x25
100706c60:     	blr	x8
100706c64:     	add	x1, sp, #0x80
100706c68:     	mov	x0, x20
100706c6c:     	mov	x2, x27
100706c70:     	mov	w3, #0x0                ; =0
100706c74:     	mov	w4, #0x2                ; =2
100706c78:     	bl	0x100707b84 <_UNPACK_NEXT>
100706c7c:     	mov	x26, x0
100706c80:     	cbz	x0, 0x100706f3c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x161c>
100706c84:     	add	x1, sp, #0x80
100706c88:     	mov	x0, x20
100706c8c:     	mov	x2, x27
100706c90:     	mov	w3, #0x1                ; =1
100706c94:     	mov	w4, #0x2                ; =2
100706c98:     	bl	0x100707b84 <_UNPACK_NEXT>
100706c9c:     	mov	x25, x0
100706ca0:     	cbz	x0, 0x100706f40 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1620>
100706ca4:     	add	x1, sp, #0x80
100706ca8:     	mov	x0, x20
100706cac:     	mov	x2, x27
100706cb0:     	mov	w3, #0x2                ; =2
100706cb4:     	bl	0x100707c00 <_UNPACK_ITERATOR_CHECK>
100706cb8:     	tbz	w0, #0x0, 0x100706f40 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1620>
100706cbc:     	ldr	x8, [x27]
100706cc0:     	subs	x8, x8, #0x1
100706cc4:     	str	x8, [x27]
100706cc8:     	b.eq	0x100706ff8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x16d8>
100706ccc:     	ldr	x8, [x26]
100706cd0:     	cbz	x8, 0x100707010 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x16f0>
100706cd4:     	ldr	x8, [x25]
100706cd8:     	cbz	x8, 0x100707028 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1708>
100706cdc:     	bl	0x1007073e0 <_module_var_accessor_backend$services$canvas_collaboration$network$require>
100706ce0:     	str	x0, [sp, #0x38]
100706ce4:     	cbz	x0, 0x100707044 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1724>
100706ce8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100706cec:     	ldr	x1, [x1, #0x2c0]
100706cf0:     	mov	x0, x26
100706cf4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100706cf8:     	cmn	w0, #0x1
100706cfc:     	b.eq	0x1007071c8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x18a8>
100706d00:     	cmp	w0, #0x0
100706d04:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100706d08:     	ldr	x8, [x8, #0x3a0]
100706d0c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100706d10:     	ldr	x9, [x9, #0x380]
100706d14:     	csel	x27, x9, x8, eq
100706d18:     	mov	x0, x27
100706d1c:     	bl	0x100707628 <_CHECK_IF_TRUE>
100706d20:     	cmp	w0, #0x1
100706d24:     	b.eq	0x100707060 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1740>
100706d28:     	cmn	w0, #0x1
100706d2c:     	b.eq	0x1007071c8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x18a8>
100706d30:     	ldr	x8, [x27]
100706d34:     	add	x8, x8, #0x1
100706d38:     	str	x8, [x27]
100706d3c:     	adrp	x9, 0x1025ff000 <__MergedGlobals.93+0xc8>
100706d40:     	add	x9, x9, #0x30
100706d44:     	ldr	x8, [x9]
100706d48:     	ldr	x9, [x9, #0x100]
100706d4c:     	mov	w10, #0x1f              ; =31
100706d50:     	str	w10, [x22, #0x28]
100706d54:     	stp	x27, x8, [x29, #-0x80]
100706d58:     	stur	x9, [x29, #-0x70]
100706d5c:     	sub	x2, x29, #0x80
100706d60:     	mov	x0, x20
100706d64:     	ldr	x1, [sp, #0x38]
100706d68:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100706d6c:     	str	x0, [sp, #0x38]
100706d70:     	ldr	x8, [x27]
100706d74:     	subs	x8, x8, #0x1
100706d78:     	str	x8, [x27]
100706d7c:     	b.ne	0x100706d90 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1470>
100706d80:     	ldr	x8, [x27, #0x8]
100706d84:     	ldr	x8, [x8, #0x30]
100706d88:     	mov	x0, x27
100706d8c:     	blr	x8
100706d90:     	ldr	x8, [sp, #0x38]
100706d94:     	cbz	x8, 0x1007071c8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x18a8>
100706d98:     	ldr	x9, [sp, #0x38]
100706d9c:     	ldr	x8, [x9]
100706da0:     	subs	x8, x8, #0x1
100706da4:     	str	x8, [x9]
100706da8:     	b.ne	0x100706dbc <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x149c>
100706dac:     	ldr	x0, [sp, #0x38]
100706db0:     	ldr	x8, [x0, #0x8]
100706db4:     	ldr	x8, [x8, #0x30]
100706db8:     	blr	x8
100706dbc:     	ldr	x0, [x21, #0x10]
100706dc0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100706dc4:     	cbz	x0, 0x10070710c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x17ec>
100706dc8:     	mov	x27, x0
100706dcc:     	mov	x0, x20
100706dd0:     	mov	w1, #0x3                ; =3
100706dd4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100706dd8:     	str	x27, [x0, #0x18]
100706ddc:     	ldr	x8, [x24]
100706de0:     	add	x8, x8, #0x1
100706de4:     	str	x8, [x24]
100706de8:     	str	x24, [x0, #0x20]
100706dec:     	ldr	x8, [x26]
100706df0:     	add	x8, x8, #0x1
100706df4:     	str	x8, [x26]
100706df8:     	mov	x22, x0
100706dfc:     	str	x26, [x0, #0x28]
100706e00:     	ldr	x0, [x20, #0x38]
100706e04:     	bl	0x100705834 <_popFrameStack>
100706e08:     	ldr	x8, [x23]
100706e0c:     	subs	x8, x8, #0x1
100706e10:     	str	x8, [x23]
100706e14:     	b.eq	0x1007071e8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x18c8>
100706e18:     	ldr	x8, [x21]
100706e1c:     	subs	x8, x8, #0x1
100706e20:     	str	x8, [x21]
100706e24:     	b.eq	0x100707208 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x18e8>
100706e28:     	ldr	x8, [x24]
100706e2c:     	subs	x8, x8, #0x1
100706e30:     	str	x8, [x24]
100706e34:     	b.eq	0x100707228 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1908>
100706e38:     	ldr	x8, [x26]
100706e3c:     	subs	x8, x8, #0x1
100706e40:     	str	x8, [x26]
100706e44:     	b.eq	0x100707248 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1928>
100706e48:     	ldr	x8, [x25]
100706e4c:     	subs	x8, x8, #0x1
100706e50:     	str	x8, [x25]
100706e54:     	b.eq	0x100707268 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1948>
100706e58:     	ldr	x8, [x19]
100706e5c:     	subs	x8, x8, #0x1
100706e60:     	str	x8, [x19]
100706e64:     	mov	x0, x22
100706e68:     	b.ne	0x100706784 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xe64>
100706e6c:     	b	0x10070676c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xe4c>
100706e70:     	ldr	q0, [x20, #0x60]
100706e74:     	str	q0, [sp, #0x80]
100706e78:     	ldr	x8, [x20, #0x70]
100706e7c:     	str	x8, [sp, #0x90]
100706e80:     	stp	xzr, xzr, [x20, #0x68]
100706e84:     	str	xzr, [x20, #0x60]
100706e88:     	ldr	q0, [sp, #0x80]
100706e8c:     	str	q0, [sp, #0x60]
100706e90:     	ldr	x8, [sp, #0x90]
100706e94:     	str	x8, [sp, #0x70]
100706e98:     	mov	x25, #0x0               ; =0
100706e9c:     	mov	x26, #0x0               ; =0
100706ea0:     	ldr	q0, [sp, #0x60]
100706ea4:     	str	q0, [sp, #0x80]
100706ea8:     	ldr	x8, [sp, #0x70]
100706eac:     	str	x8, [sp, #0x90]
100706eb0:     	mov	w1, #0x1e               ; =30
100706eb4:     	b	0x1007064f8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbd8>
100706eb8:     	mov	x26, #0x0               ; =0
100706ebc:     	b	0x100706ab4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1194>
100706ec0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100706ec4:     	ldr	x2, [x8, #0x60]
100706ec8:     	add	x1, sp, #0x80
100706ecc:     	mov	x0, x20
100706ed0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100706ed4:     	b	0x10070609c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x77c>
100706ed8:     	ldr	q0, [x20, #0x60]
100706edc:     	str	q0, [sp, #0x80]
100706ee0:     	ldr	x8, [x20, #0x70]
100706ee4:     	str	x8, [sp, #0x90]
100706ee8:     	stp	xzr, xzr, [x20, #0x68]
100706eec:     	str	xzr, [x20, #0x60]
100706ef0:     	ldr	x8, [x25]
100706ef4:     	subs	x8, x8, #0x1
100706ef8:     	str	x8, [x25]
100706efc:     	b.ne	0x100706e88 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1568>
100706f00:     	ldr	x8, [x25, #0x8]
100706f04:     	ldr	x8, [x8, #0x30]
100706f08:     	mov	x0, x25
100706f0c:     	blr	x8
100706f10:     	b	0x100706e88 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1568>
100706f14:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100706f18:     	ldr	x2, [x8, #0x80]
100706f1c:     	add	x1, sp, #0x80
100706f20:     	mov	x0, x20
100706f24:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100706f28:     	b	0x1007061d4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x8b4>
100706f2c:     	mov	w1, #0x16               ; =22
100706f30:     	ldr	x8, [sp, #0x90]
100706f34:     	cbnz	x8, 0x1007061a4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x884>
100706f38:     	b	0x1007061d8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x8b8>
100706f3c:     	mov	x25, #0x0               ; =0
100706f40:     	ldr	q0, [sp, #0x80]
100706f44:     	stur	q0, [x29, #-0x80]
100706f48:     	ldr	x8, [sp, #0x90]
100706f4c:     	stur	x8, [x29, #-0x70]
100706f50:     	stp	xzr, xzr, [sp, #0x88]
100706f54:     	str	xzr, [sp, #0x80]
100706f58:     	ldr	x8, [x27]
100706f5c:     	subs	x8, x8, #0x1
100706f60:     	str	x8, [x27]
100706f64:     	b.ne	0x100706f78 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1658>
100706f68:     	ldr	x8, [x27, #0x8]
100706f6c:     	ldr	x8, [x8, #0x30]
100706f70:     	mov	x0, x27
100706f74:     	blr	x8
100706f78:     	ldur	q0, [x29, #-0x80]
100706f7c:     	str	q0, [sp, #0x60]
100706f80:     	ldur	x8, [x29, #-0x70]
100706f84:     	str	x8, [sp, #0x70]
100706f88:     	stp	xzr, xzr, [sp, #0x88]
100706f8c:     	str	xzr, [sp, #0x80]
100706f90:     	cbz	x26, 0x100706fb4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1694>
100706f94:     	ldr	x8, [x26]
100706f98:     	subs	x8, x8, #0x1
100706f9c:     	str	x8, [x26]
100706fa0:     	b.ne	0x100706fb4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1694>
100706fa4:     	ldr	x8, [x26, #0x8]
100706fa8:     	ldr	x8, [x8, #0x30]
100706fac:     	mov	x0, x26
100706fb0:     	blr	x8
100706fb4:     	cbz	x25, 0x100706e98 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1578>
100706fb8:     	ldr	x8, [x25]
100706fbc:     	subs	x8, x8, #0x1
100706fc0:     	str	x8, [x25]
100706fc4:     	b.ne	0x100706e98 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1578>
100706fc8:     	ldr	x8, [x25, #0x8]
100706fcc:     	ldr	x8, [x8, #0x30]
100706fd0:     	mov	x0, x25
100706fd4:     	blr	x8
100706fd8:     	b	0x100706e98 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1578>
100706fdc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100706fe0:     	ldr	x2, [x8, #0x28]
100706fe4:     	add	x1, sp, #0x80
100706fe8:     	mov	x0, x20
100706fec:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100706ff0:     	b	0x100706044 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x724>
100706ff4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100706ff8:     	ldr	x8, [x27, #0x8]
100706ffc:     	ldr	x8, [x8, #0x30]
100707000:     	mov	x0, x27
100707004:     	blr	x8
100707008:     	ldr	x8, [x26]
10070700c:     	cbnz	x8, 0x100706cd4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x13b4>
100707010:     	ldr	x8, [x26, #0x8]
100707014:     	ldr	x8, [x8, #0x30]
100707018:     	mov	x0, x26
10070701c:     	blr	x8
100707020:     	ldr	x8, [x25]
100707024:     	cbnz	x8, 0x100706cdc <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x13bc>
100707028:     	ldr	x8, [x25, #0x8]
10070702c:     	ldr	x8, [x8, #0x30]
100707030:     	mov	x0, x25
100707034:     	blr	x8
100707038:     	bl	0x1007073e0 <_module_var_accessor_backend$services$canvas_collaboration$network$require>
10070703c:     	str	x0, [sp, #0x38]
100707040:     	cbnz	x0, 0x100706ce8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x13c8>
100707044:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100707048:     	ldr	x2, [x8, #0x28]
10070704c:     	add	x1, sp, #0x80
100707050:     	mov	x0, x20
100707054:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100707058:     	mov	w1, #0x1f               ; =31
10070705c:     	b	0x1007064f8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbd8>
100707060:     	bl	0x100707d94 <_module_var_accessor_backend$services$canvas_collaboration$network$re>
100707064:     	cbz	x0, 0x1007073d4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1ab4>
100707068:     	mov	x1, x0
10070706c:     	adrp	x10, 0x1025ff000 <__MergedGlobals.93+0xc8>
100707070:     	add	x10, x10, #0x118
100707074:     	ldr	x8, [x10, #0x8]
100707078:     	mov	w9, #0x1f               ; =31
10070707c:     	str	w9, [x22, #0x28]
100707080:     	stp	x8, x26, [x29, #-0x80]
100707084:     	ldr	x2, [x10]
100707088:     	sub	x3, x29, #0x80
10070708c:     	mov	x0, x20
100707090:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100707094:     	cbz	x0, 0x1007071c8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x18a8>
100707098:     	mov	x27, x0
10070709c:     	bl	0x100707628 <_CHECK_IF_TRUE>
1007070a0:     	cmp	w0, #0x1
1007070a4:     	b.eq	0x10070712c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x180c>
1007070a8:     	cmn	w0, #0x1
1007070ac:     	b.ne	0x100706d3c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x141c>
1007070b0:     	ldr	q0, [x20, #0x60]
1007070b4:     	str	q0, [sp, #0x80]
1007070b8:     	ldr	x8, [x20, #0x70]
1007070bc:     	str	x8, [sp, #0x90]
1007070c0:     	stp	xzr, xzr, [x20, #0x68]
1007070c4:     	str	xzr, [x20, #0x60]
1007070c8:     	ldr	x8, [x27]
1007070cc:     	subs	x8, x8, #0x1
1007070d0:     	str	x8, [x27]
1007070d4:     	b.ne	0x1007070e8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x17c8>
1007070d8:     	ldr	x8, [x27, #0x8]
1007070dc:     	ldr	x8, [x8, #0x30]
1007070e0:     	mov	x0, x27
1007070e4:     	blr	x8
1007070e8:     	mov	w1, #0x1f               ; =31
1007070ec:     	b	0x1007064f8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbd8>
1007070f0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007070f4:     	ldr	x2, [x8, #0x28]
1007070f8:     	add	x1, sp, #0x80
1007070fc:     	mov	x0, x20
100707100:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100707104:     	mov	x26, #0x0               ; =0
100707108:     	b	0x100706acc <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x11ac>
10070710c:     	ldr	q0, [x20, #0x60]
100707110:     	str	q0, [sp, #0x80]
100707114:     	ldr	x8, [x20, #0x70]
100707118:     	str	x8, [sp, #0x90]
10070711c:     	stp	xzr, xzr, [x20, #0x68]
100707120:     	str	xzr, [x20, #0x60]
100707124:     	mov	w1, #0x20               ; =32
100707128:     	b	0x1007064f8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbd8>
10070712c:     	ldr	x8, [x27]
100707130:     	subs	x8, x8, #0x1
100707134:     	str	x8, [x27]
100707138:     	b.ne	0x10070714c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x182c>
10070713c:     	ldr	x8, [x27, #0x8]
100707140:     	ldr	x8, [x8, #0x30]
100707144:     	mov	x0, x27
100707148:     	blr	x8
10070714c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100707150:     	ldr	x1, [x1, #0x2c0]
100707154:     	mov	x0, x25
100707158:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10070715c:     	cmn	w0, #0x1
100707160:     	b.eq	0x1007071c8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x18a8>
100707164:     	cmp	w0, #0x0
100707168:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070716c:     	ldr	x8, [x8, #0x3a0]
100707170:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100707174:     	ldr	x9, [x9, #0x380]
100707178:     	csel	x27, x9, x8, eq
10070717c:     	mov	x0, x27
100707180:     	bl	0x100707628 <_CHECK_IF_TRUE>
100707184:     	cmp	w0, #0x1
100707188:     	b.ne	0x100706d28 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1408>
10070718c:     	bl	0x100707d94 <_module_var_accessor_backend$services$canvas_collaboration$network$re>
100707190:     	cbz	x0, 0x1007073d4 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1ab4>
100707194:     	mov	x1, x0
100707198:     	adrp	x10, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070719c:     	add	x10, x10, #0x118
1007071a0:     	ldr	x8, [x10, #0x10]
1007071a4:     	mov	w9, #0x1f               ; =31
1007071a8:     	str	w9, [x22, #0x28]
1007071ac:     	stp	x8, x25, [x29, #-0x80]
1007071b0:     	ldr	x2, [x10]
1007071b4:     	sub	x3, x29, #0x80
1007071b8:     	mov	x0, x20
1007071bc:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1007071c0:     	mov	x27, x0
1007071c4:     	cbnz	x0, 0x100706d3c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x141c>
1007071c8:     	ldr	q0, [x20, #0x60]
1007071cc:     	str	q0, [sp, #0x80]
1007071d0:     	ldr	x8, [x20, #0x70]
1007071d4:     	str	x8, [sp, #0x90]
1007071d8:     	stp	xzr, xzr, [x20, #0x68]
1007071dc:     	str	xzr, [x20, #0x60]
1007071e0:     	mov	w1, #0x1f               ; =31
1007071e4:     	b	0x1007064f8 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xbd8>
1007071e8:     	ldr	x8, [x23, #0x8]
1007071ec:     	ldr	x8, [x8, #0x30]
1007071f0:     	mov	x0, x23
1007071f4:     	blr	x8
1007071f8:     	ldr	x8, [x21]
1007071fc:     	subs	x8, x8, #0x1
100707200:     	str	x8, [x21]
100707204:     	b.ne	0x100706e28 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1508>
100707208:     	ldr	x8, [x21, #0x8]
10070720c:     	ldr	x8, [x8, #0x30]
100707210:     	mov	x0, x21
100707214:     	blr	x8
100707218:     	ldr	x8, [x24]
10070721c:     	subs	x8, x8, #0x1
100707220:     	str	x8, [x24]
100707224:     	b.ne	0x100706e38 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1518>
100707228:     	ldr	x8, [x24, #0x8]
10070722c:     	ldr	x8, [x8, #0x30]
100707230:     	mov	x0, x24
100707234:     	blr	x8
100707238:     	ldr	x8, [x26]
10070723c:     	subs	x8, x8, #0x1
100707240:     	str	x8, [x26]
100707244:     	b.ne	0x100706e48 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1528>
100707248:     	ldr	x8, [x26, #0x8]
10070724c:     	ldr	x8, [x8, #0x30]
100707250:     	mov	x0, x26
100707254:     	blr	x8
100707258:     	ldr	x8, [x25]
10070725c:     	subs	x8, x8, #0x1
100707260:     	str	x8, [x25]
100707264:     	b.ne	0x100706e58 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1538>
100707268:     	ldr	x8, [x25, #0x8]
10070726c:     	ldr	x8, [x8, #0x30]
100707270:     	mov	x0, x25
100707274:     	blr	x8
100707278:     	ldr	x8, [x19]
10070727c:     	subs	x8, x8, #0x1
100707280:     	str	x8, [x19]
100707284:     	mov	x0, x22
100707288:     	b.ne	0x100706784 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xe64>
10070728c:     	b	0x10070676c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0xe4c>
100707290:     	ldr	x8, [x24]
100707294:     	add	x8, x8, #0x1
100707298:     	str	x8, [x24]
10070729c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007072a0:     	ldr	x0, [x8, #0xe8]
1007072a4:     	mov	x1, x24
1007072a8:     	bl	0x10243412c <_RICH_COMPARE_LE_OBJECT_LONG_OBJECT>
1007072ac:     	mov	x27, x0
1007072b0:     	cbz	x0, 0x1007072e0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x19c0>
1007072b4:     	mov	x0, x27
1007072b8:     	bl	0x100707628 <_CHECK_IF_TRUE>
1007072bc:     	cbz	w0, 0x100707380 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1a60>
1007072c0:     	cmn	w0, #0x1
1007072c4:     	b.eq	0x1007072e0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x19c0>
1007072c8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007072cc:     	ldr	x1, [x8, #0xf0]
1007072d0:     	mov	x0, x24
1007072d4:     	bl	0x102433eb0 <_RICH_COMPARE_LE_OBJECT_OBJECT_LONG>
1007072d8:     	mov	x26, x0
1007072dc:     	cbnz	x0, 0x100707390 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1a70>
1007072e0:     	mov	x8, x20
1007072e4:     	ldr	x11, [x8, #0x60]!
1007072e8:     	ldp	x9, x10, [x20, #0x68]
1007072ec:     	stp	xzr, xzr, [x8, #0x8]
1007072f0:     	str	xzr, [x8]
1007072f4:     	stur	x10, [x29, #-0x70]
1007072f8:     	stp	x11, x9, [sp, #0x80]
1007072fc:     	ldr	q0, [sp, #0x80]
100707300:     	stur	q0, [x29, #-0x80]
100707304:     	stp	xzr, xzr, [sp, #0x88]
100707308:     	str	xzr, [sp, #0x80]
10070730c:     	ldr	x8, [x24]
100707310:     	subs	x8, x8, #0x1
100707314:     	str	x8, [x24]
100707318:     	b.ne	0x10070732c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1a0c>
10070731c:     	ldr	x8, [x24, #0x8]
100707320:     	ldr	x8, [x8, #0x30]
100707324:     	mov	x0, x24
100707328:     	blr	x8
10070732c:     	cbz	x27, 0x100707350 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1a30>
100707330:     	ldr	x8, [x27]
100707334:     	subs	x8, x8, #0x1
100707338:     	str	x8, [x27]
10070733c:     	b.ne	0x100707350 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1a30>
100707340:     	ldr	x8, [x27, #0x8]
100707344:     	ldr	x8, [x8, #0x30]
100707348:     	mov	x0, x27
10070734c:     	blr	x8
100707350:     	mov	x25, #0x0               ; =0
100707354:     	mov	x26, #0x0               ; =0
100707358:     	ldur	q0, [x29, #-0x80]
10070735c:     	str	q0, [sp, #0x80]
100707360:     	ldur	x8, [x29, #-0x70]
100707364:     	str	x8, [sp, #0x90]
100707368:     	b	0x100706acc <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x11ac>
10070736c:     	ldr	x8, [x24]
100707370:     	add	x8, x8, #0x1
100707374:     	str	x8, [x24]
100707378:     	mov	x26, x24
10070737c:     	b	0x100706ae0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x11c0>
100707380:     	ldr	x8, [x27]
100707384:     	add	x8, x8, #0x1
100707388:     	str	x8, [x27]
10070738c:     	mov	x26, x27
100707390:     	ldr	x8, [x24]
100707394:     	subs	x8, x8, #0x1
100707398:     	str	x8, [x24]
10070739c:     	b.ne	0x1007073b0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x1a90>
1007073a0:     	ldr	x8, [x24, #0x8]
1007073a4:     	ldr	x8, [x8, #0x30]
1007073a8:     	mov	x0, x24
1007073ac:     	blr	x8
1007073b0:     	ldr	x8, [x27]
1007073b4:     	subs	x8, x8, #0x1
1007073b8:     	str	x8, [x27]
1007073bc:     	b.ne	0x100706ae0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x11c0>
1007073c0:     	ldr	x8, [x27, #0x8]
1007073c4:     	ldr	x8, [x8, #0x30]
1007073c8:     	mov	x0, x27
1007073cc:     	blr	x8
1007073d0:     	b	0x100706ae0 <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x11c0>
1007073d4:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007073d8:     	ldr	x2, [x8, #0x110]
1007073dc:     	b	0x10070704c <_impl_backend$services$canvas_collaboration$network$$$function__1_validate_endpoint+0x172c>

0000000100708b00 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request>:
100708b00:     	stp	x28, x27, [sp, #-0x60]!
100708b04:     	stp	x26, x25, [sp, #0x10]
100708b08:     	stp	x24, x23, [sp, #0x20]
100708b0c:     	stp	x22, x21, [sp, #0x30]
100708b10:     	stp	x20, x19, [sp, #0x40]
100708b14:     	stp	x29, x30, [sp, #0x50]
100708b18:     	add	x29, sp, #0x50
100708b1c:     	sub	sp, sp, #0x2c0
100708b20:     	mov	x26, x0
100708b24:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100708b28:     	ldr	x8, [x8, #0x10]
100708b2c:     	ldr	x8, [x8]
100708b30:     	stur	x8, [x29, #-0x68]
100708b34:     	ldp	x23, x28, [x2]
100708b38:     	ldp	x25, x24, [x2, #0x10]
100708b3c:     	ldp	x22, x20, [x2, #0x20]
100708b40:     	ldr	x8, [x2, #0x30]
100708b44:     	str	x8, [sp, #0x118]
100708b48:     	stp	xzr, xzr, [x29, #-0xc0]
100708b4c:     	stur	xzr, [x29, #-0xb0]
100708b50:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100708b54:     	ldr	x0, [x8, #0xfb8]
100708b58:     	cbz	x0, 0x100708b94 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x94>
100708b5c:     	ldr	x8, [x0]
100708b60:     	cmp	x8, #0x2
100708b64:     	b.lt	0x100708b74 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x74>
100708b68:     	sub	x8, x8, #0x1
100708b6c:     	str	x8, [x0]
100708b70:     	b	0x100708b94 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x94>
100708b74:     	ldr	x9, [x0, #0x10]
100708b78:     	cbz	x9, 0x100708bb8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xb8>
100708b7c:     	subs	x8, x8, #0x1
100708b80:     	str	x8, [x0]
100708b84:     	b.ne	0x100708b94 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x94>
100708b88:     	ldr	x8, [x0, #0x8]
100708b8c:     	ldr	x8, [x8, #0x30]
100708b90:     	blr	x8
100708b94:     	adrp	x21, 0x1025fe000 <__MergedGlobals.106+0x340>
100708b98:     	add	x21, x21, #0xf70
100708b9c:     	ldr	x1, [x21]
100708ba0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100708ba4:     	ldr	x2, [x8, #0x9e0]
100708ba8:     	mov	x0, x26
100708bac:     	mov	w3, #0xa8               ; =168
100708bb0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100708bb4:     	str	x0, [x21, #0x48]
100708bb8:     	ldr	x9, [x26, #0x38]
100708bbc:     	add	x10, x0, #0x58
100708bc0:     	ldr	x8, [x9, #0x8]
100708bc4:     	str	x8, [x0, #0x88]
100708bc8:     	str	x10, [x9, #0x8]
100708bcc:     	cbz	x8, 0x100708c18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x118>
100708bd0:     	ldrb	w9, [x8, #0x45]
100708bd4:     	cmp	w9, #0x1
100708bd8:     	b.eq	0x100708bf8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xf8>
100708bdc:     	ldr	x9, [x8, #0x38]
100708be0:     	ldr	x10, [x8, #0x20]
100708be4:     	ldrsw	x11, [x10, #0xa8]
100708be8:     	add	x10, x10, x11, lsl #1
100708bec:     	add	x10, x10, #0xb8
100708bf0:     	cmp	x9, x10
100708bf4:     	b.lo	0x100708c18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x118>
100708bf8:     	ldr	x9, [x0, #0x80]
100708bfc:     	cbz	x9, 0x100708c18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x118>
100708c00:     	ldr	x8, [x8, #0x28]
100708c04:     	str	x8, [x9, #0x10]
100708c08:     	cbz	x8, 0x100708c18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x118>
100708c0c:     	ldr	x9, [x8]
100708c10:     	add	x9, x9, #0x1
100708c14:     	str	x9, [x8]
100708c18:     	str	wzr, [x0, #0x40]
100708c1c:     	ldr	x8, [x0]
100708c20:     	add	x8, x8, #0x1
100708c24:     	mov	x27, x0
100708c28:     	str	x8, [x0]
100708c2c:     	bl	0x1007073e0 <_module_var_accessor_backend$services$canvas_collaboration$network$require>
100708c30:     	str	x22, [sp, #0xf0]
100708c34:     	stp	x28, x23, [sp, #0x140]
100708c38:     	stp	x20, x26, [sp, #0x130]
100708c3c:     	stp	x25, x24, [sp, #0x120]
100708c40:     	cbz	x0, 0x100709dbc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x12bc>
100708c44:     	mov	x21, x0
100708c48:     	adrp	x19, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100708c4c:     	ldr	x19, [x19, #0x3a0]
100708c50:     	cmp	x20, x19
100708c54:     	b.eq	0x100708cf4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1f4>
100708c58:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100708c5c:     	ldr	x9, [x9, #0x380]
100708c60:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100708c64:     	ldr	x8, [x8, #0x3a0]
100708c68:     	cmp	x20, x9
100708c6c:     	mov	x12, x27
100708c70:     	b.eq	0x100708e20 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x320>
100708c74:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100708c78:     	ldr	x9, [x9, #0x388]
100708c7c:     	cmp	x20, x9
100708c80:     	b.eq	0x100708e20 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x320>
100708c84:     	ldr	x8, [x20, #0x8]
100708c88:     	ldr	x9, [x8, #0x60]
100708c8c:     	cbz	x9, 0x100708cb0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1b0>
100708c90:     	ldr	x9, [x9, #0x48]
100708c94:     	cbz	x9, 0x100708cb0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1b0>
100708c98:     	mov	x0, x20
100708c9c:     	blr	x9
100708ca0:     	sxtw	x0, w0
100708ca4:     	cmp	x0, #0x0
100708ca8:     	b.gt	0x100708cf4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1f4>
100708cac:     	b	0x100708d68 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x268>
100708cb0:     	ldr	x9, [x8, #0x70]
100708cb4:     	cbz	x9, 0x100708cd4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1d4>
100708cb8:     	ldr	x9, [x9]
100708cbc:     	cbz	x9, 0x100708cd4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1d4>
100708cc0:     	mov	x0, x20
100708cc4:     	blr	x9
100708cc8:     	cmp	x0, #0x0
100708ccc:     	b.gt	0x100708cf4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1f4>
100708cd0:     	b	0x100708d68 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x268>
100708cd4:     	ldr	x8, [x8, #0x68]
100708cd8:     	cbz	x8, 0x100708cf4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1f4>
100708cdc:     	ldr	x8, [x8]
100708ce0:     	cbz	x8, 0x100708cf4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1f4>
100708ce4:     	mov	x0, x20
100708ce8:     	blr	x8
100708cec:     	cmp	x0, #0x0
100708cf0:     	b.le	0x100708d68 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x268>
100708cf4:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100708cf8:     	ldr	x2, [x8, #0x158]
100708cfc:     	mov	x0, x26
100708d00:     	mov	x1, x20
100708d04:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100708d08:     	cbz	x0, 0x100708eb4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3b4>
100708d0c:     	cmp	x0, x19
100708d10:     	b.eq	0x100708de4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2e4>
100708d14:     	mov	w22, #0x0               ; =0
100708d18:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100708d1c:     	ldr	x8, [x8, #0x380]
100708d20:     	cmp	x0, x8
100708d24:     	b.eq	0x100708da4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2a4>
100708d28:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100708d2c:     	ldr	x8, [x8, #0x388]
100708d30:     	cmp	x0, x8
100708d34:     	b.eq	0x100708da4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2a4>
100708d38:     	ldr	x8, [x0, #0x8]
100708d3c:     	ldr	x9, [x8, #0x60]
100708d40:     	cbz	x9, 0x100708d78 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x278>
100708d44:     	ldr	x9, [x9, #0x48]
100708d48:     	cbz	x9, 0x100708d78 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x278>
100708d4c:     	mov	x23, x0
100708d50:     	blr	x9
100708d54:     	sxtw	x0, w0
100708d58:     	cmp	x0, #0x0
100708d5c:     	b.le	0x100708d98 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x298>
100708d60:     	mov	w22, #0x1               ; =1
100708d64:     	b	0x100708d9c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x29c>
100708d68:     	cbnz	x0, 0x100708eb4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3b4>
100708d6c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100708d70:     	ldr	x8, [x8, #0x3a0]
100708d74:     	b	0x100708e1c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x31c>
100708d78:     	ldr	x9, [x8, #0x70]
100708d7c:     	cbz	x9, 0x100708dc0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2c0>
100708d80:     	ldr	x9, [x9]
100708d84:     	cbz	x9, 0x100708dc0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2c0>
100708d88:     	mov	x23, x0
100708d8c:     	blr	x9
100708d90:     	cmp	x0, #0x0
100708d94:     	b.gt	0x100708d60 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x260>
100708d98:     	csetm	w22, ne
100708d9c:     	mov	x0, x23
100708da0:     	ldr	x23, [sp, #0x148]
100708da4:     	ldr	x8, [x0]
100708da8:     	subs	x8, x8, #0x1
100708dac:     	str	x8, [x0]
100708db0:     	b.eq	0x100708df8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2f8>
100708db4:     	cmn	w22, #0x1
100708db8:     	b.ne	0x100708e0c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x30c>
100708dbc:     	b	0x100708eb4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3b4>
100708dc0:     	ldr	x8, [x8, #0x68]
100708dc4:     	cbz	x8, 0x100708de4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2e4>
100708dc8:     	ldr	x8, [x8]
100708dcc:     	cbz	x8, 0x100708de4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2e4>
100708dd0:     	mov	x23, x0
100708dd4:     	blr	x8
100708dd8:     	cmp	x0, #0x0
100708ddc:     	b.gt	0x100708d60 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x260>
100708de0:     	b	0x100708d98 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x298>
100708de4:     	mov	w22, #0x1               ; =1
100708de8:     	ldr	x8, [x0]
100708dec:     	subs	x8, x8, #0x1
100708df0:     	str	x8, [x0]
100708df4:     	b.ne	0x100708db4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2b4>
100708df8:     	ldr	x8, [x0, #0x8]
100708dfc:     	ldr	x8, [x8, #0x30]
100708e00:     	blr	x8
100708e04:     	cmn	w22, #0x1
100708e08:     	b.eq	0x100708eb4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3b4>
100708e0c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100708e10:     	ldr	x8, [x8, #0x380]
100708e14:     	cmp	w22, #0x0
100708e18:     	csel	x8, x19, x8, eq
100708e1c:     	mov	x12, x27
100708e20:     	sub	x13, x29, #0xa0
100708e24:     	adrp	x9, 0x1025ff000 <__MergedGlobals.93+0xc8>
100708e28:     	add	x9, x9, #0x160
100708e2c:     	ldr	x10, [x9, #0x10]
100708e30:     	mov	w11, #0x24              ; =36
100708e34:     	str	w11, [x12, #0x28]
100708e38:     	ldr	q0, [x9]
100708e3c:     	stur	q0, [x13, #0x8]
100708e40:     	stur	x8, [x29, #-0xa0]
100708e44:     	stur	x10, [x29, #-0x88]
100708e48:     	sub	x2, x29, #0xa0
100708e4c:     	mov	x0, x26
100708e50:     	mov	x1, x21
100708e54:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
100708e58:     	cbz	x0, 0x100708eb4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3b4>
100708e5c:     	ldr	x8, [x0]
100708e60:     	subs	x8, x8, #0x1
100708e64:     	str	x8, [x0]
100708e68:     	b.ne	0x100708e78 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x378>
100708e6c:     	ldr	x8, [x0, #0x8]
100708e70:     	ldr	x8, [x8, #0x30]
100708e74:     	blr	x8
100708e78:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100708e7c:     	ldr	x0, [x8, #0x9e8]
100708e80:     	ldr	x21, [x0, #0x20]
100708e84:     	ldrb	w8, [x21, #0xa]
100708e88:     	cbz	w8, 0x100709e08 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1308>
100708e8c:     	ldr	w8, [x21, #0xc]
100708e90:     	cbz	w8, 0x100708f08 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x408>
100708e94:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100708e98:     	ldr	w10, [x9, #0x87c]
100708e9c:     	cmp	w8, w10
100708ea0:     	b.ne	0x100708f2c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x42c>
100708ea4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100708ea8:     	ldr	x0, [x8, #0xfc0]
100708eac:     	tbz	x0, #0x3f, 0x100708f50 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x450>
100708eb0:     	b	0x100709e4c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x134c>
100708eb4:     	mov	x16, #0x0               ; =0
100708eb8:     	mov	x14, #0x0               ; =0
100708ebc:     	mov	x12, #0x0               ; =0
100708ec0:     	mov	x24, #0x0               ; =0
100708ec4:     	mov	x13, #0x0               ; =0
100708ec8:     	mov	x15, #0x0               ; =0
100708ecc:     	mov	x25, #0x0               ; =0
100708ed0:     	mov	x19, #0x0               ; =0
100708ed4:     	mov	x20, #0x0               ; =0
100708ed8:     	mov	x28, #0x0               ; =0
100708edc:     	mov	x9, #0x0                ; =0
100708ee0:     	mov	x10, #0x0               ; =0
100708ee4:     	mov	x11, #0x0               ; =0
100708ee8:     	ldr	q0, [x26, #0x60]
100708eec:     	stur	q0, [x29, #-0xc0]
100708ef0:     	ldr	x8, [x26, #0x70]
100708ef4:     	stur	x8, [x29, #-0xb0]
100708ef8:     	stp	xzr, xzr, [x26, #0x68]
100708efc:     	str	xzr, [x26, #0x60]
100708f00:     	mov	w1, #0x24               ; =36
100708f04:     	b	0x1007093c4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x8c4>
100708f08:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100708f0c:     	ldr	w8, [x9, #0x868]
100708f10:     	add	w10, w8, #0x1
100708f14:     	str	w10, [x9, #0x868]
100708f18:     	str	w8, [x21, #0xc]
100708f1c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100708f20:     	ldr	w10, [x9, #0x87c]
100708f24:     	cmp	w8, w10
100708f28:     	b.eq	0x100708ea4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3a4>
100708f2c:     	str	w8, [x9, #0x87c]
100708f30:     	adrp	x22, 0x1025fe000 <__MergedGlobals.106+0x340>
100708f34:     	add	x22, x22, #0xfc0
100708f38:     	ldr	x1, [x22, #0x1b8]
100708f3c:     	ldr	x2, [x1, #0x18]
100708f40:     	mov	x0, x21
100708f44:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100708f48:     	str	x0, [x22]
100708f4c:     	tbnz	x0, #0x3f, 0x100709e4c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x134c>
100708f50:     	ldrb	w8, [x21, #0x9]
100708f54:     	mov	w9, #0x1                ; =1
100708f58:     	lsl	x8, x9, x8
100708f5c:     	add	x8, x21, x8
100708f60:     	add	x22, x8, #0x20
100708f64:     	add	x8, x22, x0, lsl #4
100708f68:     	ldr	x1, [x8, #0x8]
100708f6c:     	cbz	x1, 0x100709e1c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x131c>
100708f70:     	mov	w8, #0x25               ; =37
100708f74:     	str	w8, [x27, #0x28]
100708f78:     	mov	x0, x26
100708f7c:     	mov	x2, x23
100708f80:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100708f84:     	cbz	x0, 0x100709350 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x850>
100708f88:     	mov	x22, x0
100708f8c:     	ldr	x8, [x0, #0x8]
100708f90:     	ldr	x8, [x8, #0xd8]
100708f94:     	cbz	x8, 0x100709bd4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x10d4>
100708f98:     	mov	x0, x22
100708f9c:     	blr	x8
100708fa0:     	mov	x21, x0
100708fa4:     	cbz	x0, 0x100708fc8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4c8>
100708fa8:     	ldr	x8, [x21, #0x8]
100708fac:     	ldr	x9, [x8, #0xe0]
100708fb0:     	adrp	x10, 0x1025d3000 <_module_requests$packages>
100708fb4:     	add	x10, x10, #0x498
100708fb8:     	ldr	x10, [x10]
100708fbc:     	cmp	x9, #0x0
100708fc0:     	ccmp	x10, x9, #0x4, ne
100708fc4:     	b.eq	0x100709e6c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x136c>
100708fc8:     	ldr	x8, [x22]
100708fcc:     	subs	x8, x8, #0x1
100708fd0:     	str	x8, [x22]
100708fd4:     	b.eq	0x10070933c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x83c>
100708fd8:     	cbz	x21, 0x100709350 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x850>
100708fdc:     	ldr	x8, [x21, #0x8]
100708fe0:     	ldr	x8, [x8, #0xe0]
100708fe4:     	mov	x0, x21
100708fe8:     	blr	x8
100708fec:     	str	x0, [sp, #0xe8]
100708ff0:     	cbz	x0, 0x100709ea4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x13a4>
100708ff4:     	ldr	x8, [x21, #0x8]
100708ff8:     	ldr	x8, [x8, #0xe0]
100708ffc:     	mov	x0, x21
100709000:     	blr	x8
100709004:     	str	x0, [sp, #0xf8]
100709008:     	sub	x22, x29, #0xa0
10070900c:     	sub	x1, x29, #0xc0
100709010:     	cbz	x0, 0x100709ebc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x13bc>
100709014:     	mov	x0, x26
100709018:     	mov	x2, x21
10070901c:     	mov	w3, #0x2                ; =2
100709020:     	mov	w4, #0x3                ; =3
100709024:     	bl	0x100707b84 <_UNPACK_NEXT>
100709028:     	cbz	x0, 0x1007099fc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xefc>
10070902c:     	str	x0, [sp, #0xe0]
100709030:     	sub	x1, x29, #0xc0
100709034:     	mov	x0, x26
100709038:     	mov	x2, x21
10070903c:     	mov	w3, #0x3                ; =3
100709040:     	bl	0x100707c00 <_UNPACK_ITERATOR_CHECK>
100709044:     	tbz	w0, #0x0, 0x1007099f8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xef8>
100709048:     	ldr	x8, [x21]
10070904c:     	subs	x8, x8, #0x1
100709050:     	str	x8, [x21]
100709054:     	b.eq	0x100709b28 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1028>
100709058:     	ldr	x8, [sp, #0xe8]
10070905c:     	ldr	x8, [x8]
100709060:     	cbz	x8, 0x100709b44 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1044>
100709064:     	ldr	x8, [sp, #0xf8]
100709068:     	ldr	x8, [x8]
10070906c:     	cbz	x8, 0x100709b60 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1060>
100709070:     	ldr	x8, [sp, #0xe0]
100709074:     	ldr	x8, [x8]
100709078:     	cbz	x8, 0x100709b7c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x107c>
10070907c:     	bl	0x1007073e0 <_module_var_accessor_backend$services$canvas_collaboration$network$require>
100709080:     	cbz	x0, 0x100709b94 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1094>
100709084:     	mov	x21, x0
100709088:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070908c:     	ldr	x0, [x8, #0x180]
100709090:     	mov	x1, x28
100709094:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
100709098:     	cmn	w0, #0x1
10070909c:     	b.eq	0x100709ad8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xfd8>
1007090a0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007090a4:     	ldr	x8, [x8, #0x380]
1007090a8:     	cmp	w0, #0x1
1007090ac:     	csel	x8, x19, x8, eq
1007090b0:     	mov	w9, #0x26               ; =38
1007090b4:     	str	w9, [x27, #0x28]
1007090b8:     	stur	x8, [x29, #-0xa0]
1007090bc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007090c0:     	add	x8, x8, #0x188
1007090c4:     	ldr	q0, [x8]
1007090c8:     	stur	q0, [x22, #0x8]
1007090cc:     	sub	x2, x29, #0xa0
1007090d0:     	mov	x0, x26
1007090d4:     	mov	x1, x21
1007090d8:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1007090dc:     	cbz	x0, 0x100709ad8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xfd8>
1007090e0:     	ldr	x8, [x0]
1007090e4:     	subs	x8, x8, #0x1
1007090e8:     	str	x8, [x0]
1007090ec:     	b.ne	0x1007090fc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x5fc>
1007090f0:     	ldr	x8, [x0, #0x8]
1007090f4:     	ldr	x8, [x8, #0x30]
1007090f8:     	blr	x8
1007090fc:     	bl	0x10070d3f8 <_module_var_accessor_backend$services$canvas_collaboration$network$ssl>
100709100:     	cbz	x0, 0x10070a008 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1508>
100709104:     	mov	x1, x0
100709108:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070910c:     	ldr	x2, [x8, #0x1a0]
100709110:     	mov	x0, x26
100709114:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100709118:     	cbz	x0, 0x100709bec <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x10ec>
10070911c:     	mov	x21, x0
100709120:     	bl	0x10070d3f8 <_module_var_accessor_backend$services$canvas_collaboration$network$ssl>
100709124:     	cbz	x0, 0x10070a080 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1580>
100709128:     	mov	x1, x0
10070912c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100709130:     	ldr	x2, [x8, #0x1a8]
100709134:     	mov	x0, x26
100709138:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070913c:     	cbz	x0, 0x100709c34 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1134>
100709140:     	mov	x22, x0
100709144:     	mov	w8, #0x29               ; =41
100709148:     	str	w8, [x27, #0x28]
10070914c:     	mov	x0, x26
100709150:     	mov	x1, x21
100709154:     	mov	x2, x22
100709158:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10070915c:     	mov	x28, x0
100709160:     	ldr	x8, [x21]
100709164:     	subs	x8, x8, #0x1
100709168:     	str	x8, [x21]
10070916c:     	b.ne	0x100709180 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x680>
100709170:     	ldr	x8, [x21, #0x8]
100709174:     	ldr	x8, [x8, #0x30]
100709178:     	mov	x0, x21
10070917c:     	blr	x8
100709180:     	ldr	x8, [x22]
100709184:     	subs	x8, x8, #0x1
100709188:     	str	x8, [x22]
10070918c:     	ldr	x10, [sp, #0xf8]
100709190:     	ldr	x11, [sp, #0xe8]
100709194:     	mov	x0, x27
100709198:     	b.ne	0x1007091b8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x6b8>
10070919c:     	ldr	x8, [x22, #0x8]
1007091a0:     	ldr	x8, [x8, #0x30]
1007091a4:     	mov	x0, x22
1007091a8:     	blr	x8
1007091ac:     	mov	x0, x27
1007091b0:     	ldr	x11, [sp, #0xe8]
1007091b4:     	ldr	x10, [sp, #0xf8]
1007091b8:     	cbz	x28, 0x100709ca8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x11a8>
1007091bc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007091c0:     	ldr	x2, [x8, #0x1b0]
1007091c4:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007091c8:     	ldr	x3, [x3, #0x380]
1007091cc:     	mov	x0, x26
1007091d0:     	mov	x1, x28
1007091d4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1007091d8:     	tbz	w0, #0x0, 0x100709cf0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x11f0>
1007091dc:     	bl	0x10070d3f8 <_module_var_accessor_backend$services$canvas_collaboration$network$ssl>
1007091e0:     	cbz	x0, 0x10070a994 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1e94>
1007091e4:     	mov	x1, x0
1007091e8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007091ec:     	ldr	x2, [x8, #0x1b8]
1007091f0:     	mov	x0, x26
1007091f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007091f8:     	cbz	x0, 0x100709d34 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1234>
1007091fc:     	mov	x21, x0
100709200:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100709204:     	ldr	x2, [x8, #0x1c0]
100709208:     	mov	x0, x26
10070920c:     	mov	x1, x28
100709210:     	mov	x3, x21
100709214:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100709218:     	mov	x22, x0
10070921c:     	ldr	x8, [x21]
100709220:     	subs	x8, x8, #0x1
100709224:     	str	x8, [x21]
100709228:     	b.ne	0x10070923c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x73c>
10070922c:     	ldr	x8, [x21, #0x8]
100709230:     	ldr	x8, [x8, #0x30]
100709234:     	mov	x0, x21
100709238:     	blr	x8
10070923c:     	tbz	w22, #0x0, 0x100709d34 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1234>
100709240:     	bl	0x10070d3f8 <_module_var_accessor_backend$services$canvas_collaboration$network$ssl>
100709244:     	cbz	x0, 0x10070ab38 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2038>
100709248:     	mov	x1, x0
10070924c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100709250:     	ldr	x2, [x8, #0x1c8]
100709254:     	mov	x0, x26
100709258:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070925c:     	cbz	x0, 0x100709d78 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1278>
100709260:     	mov	x22, x0
100709264:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100709268:     	ldr	x2, [x8, #0x1d0]
10070926c:     	mov	x0, x26
100709270:     	mov	x1, x22
100709274:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100709278:     	mov	x21, x0
10070927c:     	ldr	x8, [x22]
100709280:     	subs	x8, x8, #0x1
100709284:     	str	x8, [x22]
100709288:     	b.ne	0x10070929c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x79c>
10070928c:     	ldr	x8, [x22, #0x8]
100709290:     	ldr	x8, [x8, #0x30]
100709294:     	mov	x0, x22
100709298:     	blr	x8
10070929c:     	cbz	x21, 0x100709d78 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1278>
1007092a0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007092a4:     	ldr	x2, [x8, #0x1d8]
1007092a8:     	mov	x0, x26
1007092ac:     	mov	x1, x28
1007092b0:     	mov	x3, x21
1007092b4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1007092b8:     	ldr	x8, [x21]
1007092bc:     	subs	x8, x8, #0x1
1007092c0:     	str	x8, [x21]
1007092c4:     	b.ne	0x1007092e0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x7e0>
1007092c8:     	ldr	x8, [x21, #0x8]
1007092cc:     	ldr	x8, [x8, #0x30]
1007092d0:     	mov	x22, x0
1007092d4:     	mov	x0, x21
1007092d8:     	blr	x8
1007092dc:     	mov	x0, x22
1007092e0:     	tbz	w0, #0x0, 0x100709d78 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1278>
1007092e4:     	mov	x0, x20
1007092e8:     	bl	0x100707628 <_CHECK_IF_TRUE>
1007092ec:     	cbz	w0, 0x100709edc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x13dc>
1007092f0:     	cmn	w0, #0x1
1007092f4:     	b.ne	0x100709ef8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x13f8>
1007092f8:     	mov	x16, #0x0               ; =0
1007092fc:     	mov	x14, #0x0               ; =0
100709300:     	mov	x12, #0x0               ; =0
100709304:     	mov	x24, #0x0               ; =0
100709308:     	mov	x13, #0x0               ; =0
10070930c:     	mov	x15, #0x0               ; =0
100709310:     	mov	x25, #0x0               ; =0
100709314:     	mov	x19, #0x0               ; =0
100709318:     	mov	x20, #0x0               ; =0
10070931c:     	ldr	q0, [x26, #0x60]
100709320:     	stur	q0, [x29, #-0xc0]
100709324:     	ldr	x8, [x26, #0x70]
100709328:     	stur	x8, [x29, #-0xb0]
10070932c:     	stp	xzr, xzr, [x26, #0x68]
100709330:     	str	xzr, [x26, #0x60]
100709334:     	mov	w1, #0x2d               ; =45
100709338:     	b	0x100709b1c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x101c>
10070933c:     	ldr	x8, [x22, #0x8]
100709340:     	ldr	x8, [x8, #0x30]
100709344:     	mov	x0, x22
100709348:     	blr	x8
10070934c:     	cbnz	x21, 0x100708fdc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4dc>
100709350:     	mov	x8, x26
100709354:     	ldr	q0, [x8, #0x60]!
100709358:     	stur	q0, [x29, #-0xc0]
10070935c:     	ldr	x9, [x26, #0x70]
100709360:     	stur	x9, [x29, #-0xb0]
100709364:     	stp	xzr, xzr, [x8]
100709368:     	str	xzr, [x8, #0x10]
10070936c:     	ldur	q0, [x29, #-0xc0]
100709370:     	stur	q0, [x29, #-0x80]
100709374:     	ldur	x8, [x29, #-0xb0]
100709378:     	stur	x8, [x29, #-0x70]
10070937c:     	mov	x16, #0x0               ; =0
100709380:     	mov	x14, #0x0               ; =0
100709384:     	mov	x12, #0x0               ; =0
100709388:     	mov	x24, #0x0               ; =0
10070938c:     	mov	x13, #0x0               ; =0
100709390:     	mov	x15, #0x0               ; =0
100709394:     	mov	x25, #0x0               ; =0
100709398:     	mov	x19, #0x0               ; =0
10070939c:     	mov	x20, #0x0               ; =0
1007093a0:     	mov	x28, #0x0               ; =0
1007093a4:     	mov	x9, #0x0                ; =0
1007093a8:     	mov	x10, #0x0               ; =0
1007093ac:     	mov	x11, #0x0               ; =0
1007093b0:     	ldur	q0, [x29, #-0x80]
1007093b4:     	stur	q0, [x29, #-0xc0]
1007093b8:     	ldur	x8, [x29, #-0x70]
1007093bc:     	stur	x8, [x29, #-0xb0]
1007093c0:     	mov	w1, #0x25               ; =37
1007093c4:     	mov	x0, x27
1007093c8:     	ldur	x22, [x29, #-0xb0]
1007093cc:     	stp	x13, x24, [sp, #0x108]
1007093d0:     	stp	x16, x15, [sp, #0xf8]
1007093d4:     	cbz	x22, 0x10070942c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x92c>
1007093d8:     	ldr	x8, [x22, #0x18]
1007093dc:     	cmp	x8, x0
1007093e0:     	b.eq	0x1007094bc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x9bc>
1007093e4:     	str	x14, [sp, #0xe8]
1007093e8:     	mov	x21, x12
1007093ec:     	mov	x26, x25
1007093f0:     	mov	x23, x19
1007093f4:     	mov	x19, x20
1007093f8:     	mov	x20, x28
1007093fc:     	mov	x25, x11
100709400:     	mov	x24, x10
100709404:     	mov	x28, x9
100709408:     	mov	x27, x0
10070940c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100709410:     	str	x22, [x0, #0x10]
100709414:     	ldr	x8, [x22]
100709418:     	add	x8, x8, #0x1
10070941c:     	str	x8, [x22]
100709420:     	ldur	x8, [x29, #-0xb0]
100709424:     	cbnz	x8, 0x100709460 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x960>
100709428:     	b	0x100709488 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x988>
10070942c:     	str	x14, [sp, #0xe8]
100709430:     	mov	x21, x12
100709434:     	mov	x26, x25
100709438:     	mov	x23, x19
10070943c:     	mov	x19, x20
100709440:     	mov	x20, x28
100709444:     	mov	x25, x11
100709448:     	mov	x24, x10
10070944c:     	mov	x28, x9
100709450:     	mov	x27, x0
100709454:     	bl	0x102443930 <_MAKE_TRACEBACK>
100709458:     	ldur	x8, [x29, #-0xb0]
10070945c:     	cbz	x8, 0x100709488 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x988>
100709460:     	ldr	x9, [x8]
100709464:     	subs	x9, x9, #0x1
100709468:     	str	x9, [x8]
10070946c:     	b.ne	0x100709488 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x988>
100709470:     	ldr	x9, [x8, #0x8]
100709474:     	ldr	x9, [x9, #0x30]
100709478:     	mov	x22, x0
10070947c:     	mov	x0, x8
100709480:     	blr	x9
100709484:     	mov	x0, x22
100709488:     	stur	x0, [x29, #-0xb0]
10070948c:     	mov	x9, x28
100709490:     	mov	x10, x24
100709494:     	mov	x11, x25
100709498:     	mov	x28, x20
10070949c:     	mov	x20, x19
1007094a0:     	mov	x19, x23
1007094a4:     	mov	x25, x26
1007094a8:     	mov	x12, x21
1007094ac:     	mov	x0, x27
1007094b0:     	ldp	x13, x24, [sp, #0x108]
1007094b4:     	ldr	x14, [sp, #0xe8]
1007094b8:     	ldp	x16, x15, [sp, #0xf8]
1007094bc:     	stp	x16, xzr, [sp, #0x98]
1007094c0:     	mov	x23, x14
1007094c4:     	stp	x12, x14, [sp, #0x88]
1007094c8:     	stp	x25, x12, [sp, #0xe0]
1007094cc:     	stp	x13, x24, [sp, #0x78]
1007094d0:     	stp	x25, x15, [sp, #0x68]
1007094d4:     	mov	x27, x19
1007094d8:     	stp	x20, x19, [sp, #0x58]
1007094dc:     	mov	x19, x20
1007094e0:     	mov	x20, x28
1007094e4:     	stp	x9, x28, [sp, #0x48]
1007094e8:     	mov	x28, x9
1007094ec:     	mov	x24, x10
1007094f0:     	stp	x11, x10, [sp, #0x38]
1007094f4:     	mov	x25, x11
1007094f8:     	ldr	x10, [sp, #0x118]
1007094fc:     	ldr	x8, [sp, #0x130]
100709500:     	stp	x8, x10, [sp, #0x28]
100709504:     	ldr	x22, [sp, #0xf0]
100709508:     	ldp	x8, x10, [sp, #0x120]
10070950c:     	stp	x10, x22, [sp, #0x18]
100709510:     	str	x8, [sp, #0x10]
100709514:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
100709518:     	add	x1, x1, #0x314
10070951c:     	ldp	x10, x8, [sp, #0x140]
100709520:     	stp	x8, x10, [sp]
100709524:     	mov	x26, x0
100709528:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10070952c:     	adrp	x21, 0x1025fe000 <__MergedGlobals.106+0x340>
100709530:     	ldr	x0, [x21, #0xfb8]
100709534:     	cmp	x26, x0
100709538:     	b.ne	0x10070955c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xa5c>
10070953c:     	ldr	x8, [x0]
100709540:     	subs	x8, x8, #0x1
100709544:     	str	x8, [x0]
100709548:     	b.ne	0x100709558 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xa58>
10070954c:     	ldr	x8, [x0, #0x8]
100709550:     	ldr	x8, [x8, #0x30]
100709554:     	blr	x8
100709558:     	str	xzr, [x21, #0xfb8]
10070955c:     	ldr	x8, [sp, #0x138]
100709560:     	ldr	x8, [x8, #0x38]
100709564:     	ldr	x9, [x8, #0x8]
100709568:     	ldp	x21, x9, [x9, #0x28]
10070956c:     	str	x9, [x8, #0x8]
100709570:     	mov	w8, #-0x1               ; =-1
100709574:     	str	w8, [x21, #0x40]
100709578:     	ldr	x0, [x21, #0x10]
10070957c:     	cbz	x0, 0x100709594 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xa94>
100709580:     	str	xzr, [x21, #0x10]
100709584:     	ldr	x8, [x0]
100709588:     	subs	x8, x8, #0x1
10070958c:     	str	x8, [x0]
100709590:     	b.eq	0x1007099d8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xed8>
100709594:     	ldr	x8, [x21]
100709598:     	subs	x8, x8, #0x1
10070959c:     	str	x8, [x21]
1007095a0:     	b.ne	0x1007095b4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xab4>
1007095a4:     	ldr	x8, [x21, #0x8]
1007095a8:     	ldr	x8, [x8, #0x30]
1007095ac:     	mov	x0, x21
1007095b0:     	blr	x8
1007095b4:     	str	xzr, [x21, #0x88]
1007095b8:     	ldur	q0, [x29, #-0xc0]
1007095bc:     	str	q0, [sp, #0x150]
1007095c0:     	ldur	x8, [x29, #-0xb0]
1007095c4:     	str	x8, [sp, #0x160]
1007095c8:     	stp	xzr, xzr, [x29, #-0xc0]
1007095cc:     	stur	xzr, [x29, #-0xb0]
1007095d0:     	cbz	x25, 0x1007095f4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xaf4>
1007095d4:     	ldr	x8, [x25]
1007095d8:     	subs	x8, x8, #0x1
1007095dc:     	str	x8, [x25]
1007095e0:     	b.ne	0x1007095f4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xaf4>
1007095e4:     	ldr	x8, [x25, #0x8]
1007095e8:     	ldr	x8, [x8, #0x30]
1007095ec:     	mov	x0, x25
1007095f0:     	blr	x8
1007095f4:     	mov	x21, x23
1007095f8:     	cbz	x24, 0x10070961c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xb1c>
1007095fc:     	ldr	x8, [x24]
100709600:     	subs	x8, x8, #0x1
100709604:     	str	x8, [x24]
100709608:     	b.ne	0x10070961c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xb1c>
10070960c:     	ldr	x8, [x24, #0x8]
100709610:     	ldr	x8, [x8, #0x30]
100709614:     	mov	x0, x24
100709618:     	blr	x8
10070961c:     	cbz	x28, 0x100709640 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xb40>
100709620:     	ldr	x8, [x28]
100709624:     	subs	x8, x8, #0x1
100709628:     	str	x8, [x28]
10070962c:     	b.ne	0x100709640 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xb40>
100709630:     	ldr	x8, [x28, #0x8]
100709634:     	ldr	x8, [x8, #0x30]
100709638:     	mov	x0, x28
10070963c:     	blr	x8
100709640:     	cbz	x20, 0x100709664 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xb64>
100709644:     	ldr	x8, [x20]
100709648:     	subs	x8, x8, #0x1
10070964c:     	str	x8, [x20]
100709650:     	b.ne	0x100709664 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xb64>
100709654:     	ldr	x8, [x20, #0x8]
100709658:     	ldr	x8, [x8, #0x30]
10070965c:     	mov	x0, x20
100709660:     	blr	x8
100709664:     	ldr	x20, [sp, #0x130]
100709668:     	cbz	x19, 0x10070968c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xb8c>
10070966c:     	ldr	x8, [x19]
100709670:     	subs	x8, x8, #0x1
100709674:     	str	x8, [x19]
100709678:     	b.ne	0x10070968c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xb8c>
10070967c:     	ldr	x8, [x19, #0x8]
100709680:     	ldr	x8, [x8, #0x30]
100709684:     	mov	x0, x19
100709688:     	blr	x8
10070968c:     	cbz	x27, 0x1007096b0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xbb0>
100709690:     	ldr	x8, [x27]
100709694:     	subs	x8, x8, #0x1
100709698:     	str	x8, [x27]
10070969c:     	b.ne	0x1007096b0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xbb0>
1007096a0:     	ldr	x8, [x27, #0x8]
1007096a4:     	ldr	x8, [x8, #0x30]
1007096a8:     	mov	x0, x27
1007096ac:     	blr	x8
1007096b0:     	ldr	x0, [sp, #0xe0]
1007096b4:     	cbz	x0, 0x1007096d4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xbd4>
1007096b8:     	ldr	x8, [x0]
1007096bc:     	subs	x8, x8, #0x1
1007096c0:     	str	x8, [x0]
1007096c4:     	b.ne	0x1007096d4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xbd4>
1007096c8:     	ldr	x8, [x0, #0x8]
1007096cc:     	ldr	x8, [x8, #0x30]
1007096d0:     	blr	x8
1007096d4:     	ldr	x23, [sp, #0x138]
1007096d8:     	ldr	x0, [sp, #0x100]
1007096dc:     	cbz	x0, 0x1007096fc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xbfc>
1007096e0:     	ldr	x8, [x0]
1007096e4:     	subs	x8, x8, #0x1
1007096e8:     	str	x8, [x0]
1007096ec:     	b.ne	0x1007096fc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xbfc>
1007096f0:     	ldr	x8, [x0, #0x8]
1007096f4:     	ldr	x8, [x8, #0x30]
1007096f8:     	blr	x8
1007096fc:     	ldr	x0, [sp, #0x108]
100709700:     	cbz	x0, 0x100709720 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xc20>
100709704:     	ldr	x8, [x0]
100709708:     	subs	x8, x8, #0x1
10070970c:     	str	x8, [x0]
100709710:     	b.ne	0x100709720 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xc20>
100709714:     	ldr	x8, [x0, #0x8]
100709718:     	ldr	x8, [x8, #0x30]
10070971c:     	blr	x8
100709720:     	ldr	x25, [sp, #0x120]
100709724:     	ldr	x0, [sp, #0x110]
100709728:     	cbz	x0, 0x100709748 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xc48>
10070972c:     	ldr	x8, [x0]
100709730:     	subs	x8, x8, #0x1
100709734:     	str	x8, [x0]
100709738:     	b.ne	0x100709748 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xc48>
10070973c:     	ldr	x8, [x0, #0x8]
100709740:     	ldr	x8, [x8, #0x30]
100709744:     	blr	x8
100709748:     	ldr	x27, [sp, #0x140]
10070974c:     	ldr	x0, [sp, #0xe8]
100709750:     	cbz	x0, 0x100709770 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xc70>
100709754:     	ldr	x8, [x0]
100709758:     	subs	x8, x8, #0x1
10070975c:     	str	x8, [x0]
100709760:     	b.ne	0x100709770 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xc70>
100709764:     	ldr	x8, [x0, #0x8]
100709768:     	ldr	x8, [x8, #0x30]
10070976c:     	blr	x8
100709770:     	cbz	x21, 0x100709794 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xc94>
100709774:     	ldr	x8, [x21]
100709778:     	subs	x8, x8, #0x1
10070977c:     	str	x8, [x21]
100709780:     	b.ne	0x100709794 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xc94>
100709784:     	ldr	x8, [x21, #0x8]
100709788:     	ldr	x8, [x8, #0x30]
10070978c:     	mov	x0, x21
100709790:     	blr	x8
100709794:     	ldr	x0, [sp, #0xf8]
100709798:     	cbz	x0, 0x1007097b8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xcb8>
10070979c:     	ldr	x8, [x0]
1007097a0:     	subs	x8, x8, #0x1
1007097a4:     	str	x8, [x0]
1007097a8:     	b.ne	0x1007097b8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xcb8>
1007097ac:     	ldr	x8, [x0, #0x8]
1007097b0:     	ldr	x8, [x8, #0x30]
1007097b4:     	blr	x8
1007097b8:     	ldr	q0, [sp, #0x150]
1007097bc:     	stur	q0, [x29, #-0xc0]
1007097c0:     	ldr	x8, [sp, #0x160]
1007097c4:     	stur	x8, [x29, #-0xb0]
1007097c8:     	ldr	x0, [sp, #0x148]
1007097cc:     	ldr	x8, [x0]
1007097d0:     	subs	x8, x8, #0x1
1007097d4:     	str	x8, [x0]
1007097d8:     	ldr	x21, [sp, #0x128]
1007097dc:     	b.eq	0x100709904 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xe04>
1007097e0:     	ldr	x8, [x27]
1007097e4:     	subs	x8, x8, #0x1
1007097e8:     	str	x8, [x27]
1007097ec:     	b.eq	0x100709920 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xe20>
1007097f0:     	ldr	x8, [x25]
1007097f4:     	subs	x8, x8, #0x1
1007097f8:     	str	x8, [x25]
1007097fc:     	b.eq	0x100709940 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xe40>
100709800:     	ldr	x8, [x21]
100709804:     	subs	x8, x8, #0x1
100709808:     	str	x8, [x21]
10070980c:     	b.eq	0x100709960 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xe60>
100709810:     	ldr	x8, [x22]
100709814:     	subs	x8, x8, #0x1
100709818:     	str	x8, [x22]
10070981c:     	b.eq	0x100709980 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xe80>
100709820:     	ldr	x8, [x20]
100709824:     	subs	x8, x8, #0x1
100709828:     	str	x8, [x20]
10070982c:     	ldr	x19, [sp, #0x118]
100709830:     	b.eq	0x1007099a4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xea4>
100709834:     	ldr	x8, [x19]
100709838:     	subs	x8, x8, #0x1
10070983c:     	str	x8, [x19]
100709840:     	b.eq	0x1007099c4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xec4>
100709844:     	ldur	x8, [x29, #-0xb0]
100709848:     	ldp	x0, x20, [x23, #0x60]
10070984c:     	ldr	x19, [x23, #0x70]
100709850:     	ldur	q0, [x29, #-0xc0]
100709854:     	str	q0, [x23, #0x60]
100709858:     	str	x8, [x23, #0x70]
10070985c:     	cbz	x0, 0x10070987c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xd7c>
100709860:     	ldr	x8, [x0]
100709864:     	subs	x8, x8, #0x1
100709868:     	str	x8, [x0]
10070986c:     	b.ne	0x10070987c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xd7c>
100709870:     	ldr	x8, [x0, #0x8]
100709874:     	ldr	x8, [x8, #0x30]
100709878:     	blr	x8
10070987c:     	cbz	x20, 0x1007098a0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xda0>
100709880:     	ldr	x8, [x20]
100709884:     	subs	x8, x8, #0x1
100709888:     	str	x8, [x20]
10070988c:     	b.ne	0x1007098a0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xda0>
100709890:     	ldr	x8, [x20, #0x8]
100709894:     	ldr	x8, [x8, #0x30]
100709898:     	mov	x0, x20
10070989c:     	blr	x8
1007098a0:     	mov	x26, #0x0               ; =0
1007098a4:     	cbz	x19, 0x1007098c8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xdc8>
1007098a8:     	ldr	x8, [x19]
1007098ac:     	subs	x8, x8, #0x1
1007098b0:     	str	x8, [x19]
1007098b4:     	b.ne	0x1007098c8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xdc8>
1007098b8:     	ldr	x8, [x19, #0x8]
1007098bc:     	ldr	x8, [x8, #0x30]
1007098c0:     	mov	x0, x19
1007098c4:     	blr	x8
1007098c8:     	ldur	x8, [x29, #-0x68]
1007098cc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007098d0:     	ldr	x9, [x9, #0x10]
1007098d4:     	ldr	x9, [x9]
1007098d8:     	cmp	x9, x8
1007098dc:     	b.ne	0x10070aa10 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1f10>
1007098e0:     	mov	x0, x26
1007098e4:     	add	sp, sp, #0x2c0
1007098e8:     	ldp	x29, x30, [sp, #0x50]
1007098ec:     	ldp	x20, x19, [sp, #0x40]
1007098f0:     	ldp	x22, x21, [sp, #0x30]
1007098f4:     	ldp	x24, x23, [sp, #0x20]
1007098f8:     	ldp	x26, x25, [sp, #0x10]
1007098fc:     	ldp	x28, x27, [sp], #0x60
100709900:     	ret
100709904:     	ldr	x8, [x0, #0x8]
100709908:     	ldr	x8, [x8, #0x30]
10070990c:     	blr	x8
100709910:     	ldr	x8, [x27]
100709914:     	subs	x8, x8, #0x1
100709918:     	str	x8, [x27]
10070991c:     	b.ne	0x1007097f0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xcf0>
100709920:     	ldr	x8, [x27, #0x8]
100709924:     	ldr	x8, [x8, #0x30]
100709928:     	mov	x0, x27
10070992c:     	blr	x8
100709930:     	ldr	x8, [x25]
100709934:     	subs	x8, x8, #0x1
100709938:     	str	x8, [x25]
10070993c:     	b.ne	0x100709800 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xd00>
100709940:     	ldr	x8, [x25, #0x8]
100709944:     	ldr	x8, [x8, #0x30]
100709948:     	mov	x0, x25
10070994c:     	blr	x8
100709950:     	ldr	x8, [x21]
100709954:     	subs	x8, x8, #0x1
100709958:     	str	x8, [x21]
10070995c:     	b.ne	0x100709810 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xd10>
100709960:     	ldr	x8, [x21, #0x8]
100709964:     	ldr	x8, [x8, #0x30]
100709968:     	mov	x0, x21
10070996c:     	blr	x8
100709970:     	ldr	x8, [x22]
100709974:     	subs	x8, x8, #0x1
100709978:     	str	x8, [x22]
10070997c:     	b.ne	0x100709820 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xd20>
100709980:     	ldr	x8, [x22, #0x8]
100709984:     	ldr	x8, [x8, #0x30]
100709988:     	mov	x0, x22
10070998c:     	blr	x8
100709990:     	ldr	x8, [x20]
100709994:     	subs	x8, x8, #0x1
100709998:     	str	x8, [x20]
10070999c:     	ldr	x19, [sp, #0x118]
1007099a0:     	b.ne	0x100709834 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xd34>
1007099a4:     	ldr	x8, [x20, #0x8]
1007099a8:     	ldr	x8, [x8, #0x30]
1007099ac:     	mov	x0, x20
1007099b0:     	blr	x8
1007099b4:     	ldr	x8, [x19]
1007099b8:     	subs	x8, x8, #0x1
1007099bc:     	str	x8, [x19]
1007099c0:     	b.ne	0x100709844 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xd44>
1007099c4:     	ldr	x8, [x19, #0x8]
1007099c8:     	ldr	x8, [x8, #0x30]
1007099cc:     	mov	x0, x19
1007099d0:     	blr	x8
1007099d4:     	b	0x100709844 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xd44>
1007099d8:     	ldr	x8, [x0, #0x8]
1007099dc:     	ldr	x8, [x8, #0x30]
1007099e0:     	blr	x8
1007099e4:     	ldr	x8, [x21]
1007099e8:     	subs	x8, x8, #0x1
1007099ec:     	str	x8, [x21]
1007099f0:     	b.ne	0x1007095b4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xab4>
1007099f4:     	b	0x1007095a4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xaa4>
1007099f8:     	ldr	x0, [sp, #0xe0]
1007099fc:     	ldur	q0, [x29, #-0xc0]
100709a00:     	stur	q0, [x29, #-0xa0]
100709a04:     	ldur	x8, [x29, #-0xb0]
100709a08:     	stur	x8, [x29, #-0x90]
100709a0c:     	stp	xzr, xzr, [x29, #-0xb8]
100709a10:     	stur	xzr, [x29, #-0xc0]
100709a14:     	ldr	x8, [x21]
100709a18:     	subs	x8, x8, #0x1
100709a1c:     	str	x8, [x21]
100709a20:     	b.ne	0x100709a3c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xf3c>
100709a24:     	ldr	x8, [x21, #0x8]
100709a28:     	ldr	x8, [x8, #0x30]
100709a2c:     	mov	x22, x0
100709a30:     	mov	x0, x21
100709a34:     	blr	x8
100709a38:     	mov	x0, x22
100709a3c:     	ldur	q0, [x29, #-0xa0]
100709a40:     	stur	q0, [x29, #-0x80]
100709a44:     	ldur	x8, [x29, #-0x90]
100709a48:     	stur	x8, [x29, #-0x70]
100709a4c:     	stp	xzr, xzr, [x29, #-0xb8]
100709a50:     	stur	xzr, [x29, #-0xc0]
100709a54:     	ldr	x9, [sp, #0xe8]
100709a58:     	cbz	x9, 0x100709a84 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xf84>
100709a5c:     	ldr	x8, [x9]
100709a60:     	subs	x8, x8, #0x1
100709a64:     	str	x8, [x9]
100709a68:     	b.ne	0x100709a84 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xf84>
100709a6c:     	ldr	x8, [x9, #0x8]
100709a70:     	ldr	x8, [x8, #0x30]
100709a74:     	mov	x21, x0
100709a78:     	mov	x0, x9
100709a7c:     	blr	x8
100709a80:     	mov	x0, x21
100709a84:     	ldr	x9, [sp, #0xf8]
100709a88:     	cbz	x9, 0x100709ab4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xfb4>
100709a8c:     	ldr	x8, [x9]
100709a90:     	subs	x8, x8, #0x1
100709a94:     	str	x8, [x9]
100709a98:     	b.ne	0x100709ab4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xfb4>
100709a9c:     	ldr	x8, [x9, #0x8]
100709aa0:     	ldr	x8, [x8, #0x30]
100709aa4:     	mov	x21, x0
100709aa8:     	mov	x0, x9
100709aac:     	blr	x8
100709ab0:     	mov	x0, x21
100709ab4:     	cbz	x0, 0x10070937c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x87c>
100709ab8:     	ldr	x8, [x0]
100709abc:     	subs	x8, x8, #0x1
100709ac0:     	str	x8, [x0]
100709ac4:     	b.ne	0x10070937c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x87c>
100709ac8:     	ldr	x8, [x0, #0x8]
100709acc:     	ldr	x8, [x8, #0x30]
100709ad0:     	blr	x8
100709ad4:     	b	0x10070937c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x87c>
100709ad8:     	mov	x16, #0x0               ; =0
100709adc:     	mov	x14, #0x0               ; =0
100709ae0:     	mov	x12, #0x0               ; =0
100709ae4:     	mov	x24, #0x0               ; =0
100709ae8:     	mov	x13, #0x0               ; =0
100709aec:     	mov	x15, #0x0               ; =0
100709af0:     	mov	x25, #0x0               ; =0
100709af4:     	mov	x19, #0x0               ; =0
100709af8:     	mov	x20, #0x0               ; =0
100709afc:     	mov	x28, #0x0               ; =0
100709b00:     	ldr	q0, [x26, #0x60]
100709b04:     	stur	q0, [x29, #-0xc0]
100709b08:     	ldr	x8, [x26, #0x70]
100709b0c:     	stur	x8, [x29, #-0xb0]
100709b10:     	stp	xzr, xzr, [x26, #0x68]
100709b14:     	str	xzr, [x26, #0x60]
100709b18:     	mov	w1, #0x26               ; =38
100709b1c:     	ldp	x9, x11, [sp, #0xe0]
100709b20:     	ldr	x10, [sp, #0xf8]
100709b24:     	b	0x1007093c4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x8c4>
100709b28:     	ldr	x8, [x21, #0x8]
100709b2c:     	ldr	x8, [x8, #0x30]
100709b30:     	mov	x0, x21
100709b34:     	blr	x8
100709b38:     	ldr	x8, [sp, #0xe8]
100709b3c:     	ldr	x8, [x8]
100709b40:     	cbnz	x8, 0x100709064 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x564>
100709b44:     	ldr	x0, [sp, #0xe8]
100709b48:     	ldr	x8, [x0, #0x8]
100709b4c:     	ldr	x8, [x8, #0x30]
100709b50:     	blr	x8
100709b54:     	ldr	x8, [sp, #0xf8]
100709b58:     	ldr	x8, [x8]
100709b5c:     	cbnz	x8, 0x100709070 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x570>
100709b60:     	ldr	x0, [sp, #0xf8]
100709b64:     	ldr	x8, [x0, #0x8]
100709b68:     	ldr	x8, [x8, #0x30]
100709b6c:     	blr	x8
100709b70:     	ldr	x8, [sp, #0xe0]
100709b74:     	ldr	x8, [x8]
100709b78:     	cbnz	x8, 0x10070907c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x57c>
100709b7c:     	ldr	x0, [sp, #0xe0]
100709b80:     	ldr	x8, [x0, #0x8]
100709b84:     	ldr	x8, [x8, #0x30]
100709b88:     	blr	x8
100709b8c:     	bl	0x1007073e0 <_module_var_accessor_backend$services$canvas_collaboration$network$require>
100709b90:     	cbnz	x0, 0x100709084 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x584>
100709b94:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100709b98:     	ldr	x2, [x8, #0x28]
100709b9c:     	sub	x1, x29, #0xc0
100709ba0:     	mov	x0, x26
100709ba4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100709ba8:     	mov	x16, #0x0               ; =0
100709bac:     	mov	x14, #0x0               ; =0
100709bb0:     	mov	x12, #0x0               ; =0
100709bb4:     	mov	x24, #0x0               ; =0
100709bb8:     	mov	x13, #0x0               ; =0
100709bbc:     	mov	x15, #0x0               ; =0
100709bc0:     	mov	x25, #0x0               ; =0
100709bc4:     	mov	x19, #0x0               ; =0
100709bc8:     	mov	x20, #0x0               ; =0
100709bcc:     	mov	x28, #0x0               ; =0
100709bd0:     	b	0x100709b18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1018>
100709bd4:     	add	x1, x22, #0x8
100709bd8:     	sub	x2, x29, #0xa0
100709bdc:     	mov	x0, x22
100709be0:     	bl	0x102498b68 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request.cold.2>
100709be4:     	ldur	x21, [x29, #-0xa0]
100709be8:     	b	0x100708fc8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4c8>
100709bec:     	mov	x16, #0x0               ; =0
100709bf0:     	mov	x14, #0x0               ; =0
100709bf4:     	mov	x12, #0x0               ; =0
100709bf8:     	mov	x24, #0x0               ; =0
100709bfc:     	mov	x13, #0x0               ; =0
100709c00:     	mov	x15, #0x0               ; =0
100709c04:     	mov	x25, #0x0               ; =0
100709c08:     	mov	x19, #0x0               ; =0
100709c0c:     	mov	x20, #0x0               ; =0
100709c10:     	mov	x28, #0x0               ; =0
100709c14:     	ldr	q0, [x26, #0x60]
100709c18:     	stur	q0, [x29, #-0xc0]
100709c1c:     	ldr	x8, [x26, #0x70]
100709c20:     	stur	x8, [x29, #-0xb0]
100709c24:     	stp	xzr, xzr, [x26, #0x68]
100709c28:     	str	xzr, [x26, #0x60]
100709c2c:     	mov	w1, #0x29               ; =41
100709c30:     	b	0x100709b1c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x101c>
100709c34:     	ldr	q0, [x26, #0x60]
100709c38:     	stur	q0, [x29, #-0xc0]
100709c3c:     	ldr	x8, [x26, #0x70]
100709c40:     	stur	x8, [x29, #-0xb0]
100709c44:     	stp	xzr, xzr, [x26, #0x68]
100709c48:     	str	xzr, [x26, #0x60]
100709c4c:     	ldr	x8, [x21]
100709c50:     	subs	x8, x8, #0x1
100709c54:     	str	x8, [x21]
100709c58:     	b.ne	0x100709c6c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x116c>
100709c5c:     	ldr	x8, [x21, #0x8]
100709c60:     	ldr	x8, [x8, #0x30]
100709c64:     	mov	x0, x21
100709c68:     	blr	x8
100709c6c:     	mov	x0, x27
100709c70:     	mov	x16, #0x0               ; =0
100709c74:     	mov	x14, #0x0               ; =0
100709c78:     	mov	x12, #0x0               ; =0
100709c7c:     	mov	x24, #0x0               ; =0
100709c80:     	mov	x13, #0x0               ; =0
100709c84:     	mov	x15, #0x0               ; =0
100709c88:     	mov	x25, #0x0               ; =0
100709c8c:     	mov	x19, #0x0               ; =0
100709c90:     	mov	x20, #0x0               ; =0
100709c94:     	mov	x28, #0x0               ; =0
100709c98:     	mov	w1, #0x29               ; =41
100709c9c:     	ldp	x9, x11, [sp, #0xe0]
100709ca0:     	ldr	x10, [sp, #0xf8]
100709ca4:     	b	0x1007093c8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x8c8>
100709ca8:     	mov	x16, #0x0               ; =0
100709cac:     	mov	x14, #0x0               ; =0
100709cb0:     	mov	x12, #0x0               ; =0
100709cb4:     	mov	x24, #0x0               ; =0
100709cb8:     	mov	x13, #0x0               ; =0
100709cbc:     	mov	x15, #0x0               ; =0
100709cc0:     	mov	x25, #0x0               ; =0
100709cc4:     	mov	x19, #0x0               ; =0
100709cc8:     	mov	x20, #0x0               ; =0
100709ccc:     	ldr	q0, [x26, #0x60]
100709cd0:     	stur	q0, [x29, #-0xc0]
100709cd4:     	ldr	x8, [x26, #0x70]
100709cd8:     	stur	x8, [x29, #-0xb0]
100709cdc:     	stp	xzr, xzr, [x26, #0x68]
100709ce0:     	str	xzr, [x26, #0x60]
100709ce4:     	mov	w1, #0x29               ; =41
100709ce8:     	ldr	x9, [sp, #0xe0]
100709cec:     	b	0x1007093c8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x8c8>
100709cf0:     	mov	x16, #0x0               ; =0
100709cf4:     	mov	x14, #0x0               ; =0
100709cf8:     	mov	x12, #0x0               ; =0
100709cfc:     	mov	x24, #0x0               ; =0
100709d00:     	mov	x13, #0x0               ; =0
100709d04:     	mov	x15, #0x0               ; =0
100709d08:     	mov	x25, #0x0               ; =0
100709d0c:     	mov	x19, #0x0               ; =0
100709d10:     	mov	x20, #0x0               ; =0
100709d14:     	ldr	q0, [x26, #0x60]
100709d18:     	stur	q0, [x29, #-0xc0]
100709d1c:     	ldr	x8, [x26, #0x70]
100709d20:     	stur	x8, [x29, #-0xb0]
100709d24:     	stp	xzr, xzr, [x26, #0x68]
100709d28:     	str	xzr, [x26, #0x60]
100709d2c:     	mov	w1, #0x2a               ; =42
100709d30:     	b	0x100709b1c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x101c>
100709d34:     	mov	x16, #0x0               ; =0
100709d38:     	mov	x14, #0x0               ; =0
100709d3c:     	mov	x12, #0x0               ; =0
100709d40:     	mov	x24, #0x0               ; =0
100709d44:     	mov	x13, #0x0               ; =0
100709d48:     	mov	x15, #0x0               ; =0
100709d4c:     	mov	x25, #0x0               ; =0
100709d50:     	mov	x19, #0x0               ; =0
100709d54:     	mov	x20, #0x0               ; =0
100709d58:     	ldr	q0, [x26, #0x60]
100709d5c:     	stur	q0, [x29, #-0xc0]
100709d60:     	ldr	x8, [x26, #0x70]
100709d64:     	stur	x8, [x29, #-0xb0]
100709d68:     	stp	xzr, xzr, [x26, #0x68]
100709d6c:     	str	xzr, [x26, #0x60]
100709d70:     	mov	w1, #0x2b               ; =43
100709d74:     	b	0x100709b1c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x101c>
100709d78:     	mov	x16, #0x0               ; =0
100709d7c:     	mov	x14, #0x0               ; =0
100709d80:     	mov	x12, #0x0               ; =0
100709d84:     	mov	x24, #0x0               ; =0
100709d88:     	mov	x13, #0x0               ; =0
100709d8c:     	mov	x15, #0x0               ; =0
100709d90:     	mov	x25, #0x0               ; =0
100709d94:     	mov	x19, #0x0               ; =0
100709d98:     	mov	x20, #0x0               ; =0
100709d9c:     	ldr	q0, [x26, #0x60]
100709da0:     	stur	q0, [x29, #-0xc0]
100709da4:     	ldr	x8, [x26, #0x70]
100709da8:     	stur	x8, [x29, #-0xb0]
100709dac:     	stp	xzr, xzr, [x26, #0x68]
100709db0:     	str	xzr, [x26, #0x60]
100709db4:     	mov	w1, #0x2c               ; =44
100709db8:     	b	0x100709b1c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x101c>
100709dbc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100709dc0:     	ldr	x2, [x8, #0x28]
100709dc4:     	sub	x1, x29, #0xc0
100709dc8:     	mov	x0, x26
100709dcc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100709dd0:     	mov	x16, #0x0               ; =0
100709dd4:     	mov	x14, #0x0               ; =0
100709dd8:     	mov	x12, #0x0               ; =0
100709ddc:     	mov	x24, #0x0               ; =0
100709de0:     	mov	x13, #0x0               ; =0
100709de4:     	mov	x15, #0x0               ; =0
100709de8:     	mov	x25, #0x0               ; =0
100709dec:     	mov	x19, #0x0               ; =0
100709df0:     	mov	x20, #0x0               ; =0
100709df4:     	mov	x28, #0x0               ; =0
100709df8:     	mov	x9, #0x0                ; =0
100709dfc:     	mov	x10, #0x0               ; =0
100709e00:     	mov	x11, #0x0               ; =0
100709e04:     	b	0x100708f00 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x400>
100709e08:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100709e0c:     	ldr	x1, [x8, #0x178]
100709e10:     	bl	0x100705408 <_GET_STRING_DICT_VALUE>
100709e14:     	mov	x1, x0
100709e18:     	b	0x100709e48 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1348>
100709e1c:     	adrp	x23, 0x1025fe000 <__MergedGlobals.106+0x340>
100709e20:     	add	x23, x23, #0xfc0
100709e24:     	ldr	x1, [x23, #0x1b8]
100709e28:     	ldr	x2, [x1, #0x18]
100709e2c:     	mov	x0, x21
100709e30:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100709e34:     	str	x0, [x23]
100709e38:     	ldr	x23, [sp, #0x148]
100709e3c:     	tbnz	x0, #0x3f, 0x100709e4c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x134c>
100709e40:     	add	x8, x22, x0, lsl #4
100709e44:     	ldr	x1, [x8, #0x8]
100709e48:     	cbnz	x1, 0x100708f70 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x470>
100709e4c:     	sub	x1, x29, #0xc0
100709e50:     	sub	x2, x29, #0xa0
100709e54:     	mov	x0, x26
100709e58:     	bl	0x102498acc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request.cold.1>
100709e5c:     	tbnz	w0, #0x0, 0x10070936c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x86c>
100709e60:     	ldur	x1, [x29, #-0xa0]
100709e64:     	ldr	x28, [sp, #0x140]
100709e68:     	b	0x100708f70 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x470>
100709e6c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100709e70:     	ldr	x9, [x9, #0x1c0]
100709e74:     	ldr	x0, [x9]
100709e78:     	ldr	x8, [x8, #0x18]
100709e7c:     	str	x8, [sp]
100709e80:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100709e84:     	add	x1, x1, #0x981
100709e88:     	bl	0x102592940 <dyld_stub_binder+0x102592940>
100709e8c:     	ldr	x8, [x21]
100709e90:     	subs	x8, x8, #0x1
100709e94:     	str	x8, [x21]
100709e98:     	b.eq	0x100709fa8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x14a8>
100709e9c:     	mov	x21, #0x0               ; =0
100709ea0:     	b	0x100708fc8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4c8>
100709ea4:     	sub	x1, x29, #0xc0
100709ea8:     	sub	x2, x29, #0x80
100709eac:     	sub	x3, x29, #0xa0
100709eb0:     	mov	x0, x26
100709eb4:     	bl	0x102498cf0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request.cold.4>
100709eb8:     	b	0x100709ecc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x13cc>
100709ebc:     	sub	x2, x29, #0x80
100709ec0:     	sub	x3, x29, #0xa0
100709ec4:     	mov	x0, x26
100709ec8:     	bl	0x102498c74 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request.cold.3>
100709ecc:     	ldur	x0, [x29, #-0x80]
100709ed0:     	ldur	x8, [x29, #-0xa0]
100709ed4:     	str	x8, [sp, #0xf8]
100709ed8:     	b	0x1007099fc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xefc>
100709edc:     	str	x27, [sp, #0xd8]
100709ee0:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100709ee4:     	ldr	x0, [x0, #0x388]
100709ee8:     	ldr	x8, [x0]
100709eec:     	add	x8, x8, #0x1
100709ef0:     	str	x8, [x0]
100709ef4:     	b	0x100709f14 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1414>
100709ef8:     	str	x27, [sp, #0xd8]
100709efc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100709f00:     	ldr	x2, [x8, #0x1e0]
100709f04:     	mov	x0, x26
100709f08:     	mov	x1, x20
100709f0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100709f10:     	cbz	x0, 0x100709fc0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x14c0>
100709f14:     	mov	x20, x0
100709f18:     	bl	0x100707628 <_CHECK_IF_TRUE>
100709f1c:     	cbz	w0, 0x10070a1a0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x16a0>
100709f20:     	cmn	w0, #0x1
100709f24:     	b.eq	0x10070a15c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x165c>
100709f28:     	bl	0x10070d51c <_module_var_accessor_backend$services$canvas_collaboration$network$time>
100709f2c:     	cbz	x0, 0x10070b4ec <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x29ec>
100709f30:     	mov	x1, x0
100709f34:     	mov	w8, #0x2e               ; =46
100709f38:     	ldr	x9, [sp, #0xd8]
100709f3c:     	str	w8, [x9, #0x28]
100709f40:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100709f44:     	ldr	x2, [x8, #0x1f0]
100709f48:     	ldr	x0, [sp, #0x138]
100709f4c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100709f50:     	cbz	x0, 0x10070a15c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x165c>
100709f54:     	mov	x21, x0
100709f58:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100709f5c:     	ldr	x2, [x8, #0x1f8]
100709f60:     	ldp	x1, x0, [sp, #0x130]
100709f64:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100709f68:     	cbz	x0, 0x10070a020 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1520>
100709f6c:     	mov	x23, x0
100709f70:     	mov	x0, x21
100709f74:     	mov	x1, x23
100709f78:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
100709f7c:     	mov	x22, x0
100709f80:     	ldr	x8, [x21]
100709f84:     	subs	x8, x8, #0x1
100709f88:     	str	x8, [x21]
100709f8c:     	b.eq	0x10070a0e4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x15e4>
100709f90:     	ldr	x8, [x23]
100709f94:     	subs	x8, x8, #0x1
100709f98:     	str	x8, [x23]
100709f9c:     	b.eq	0x10070a104 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1604>
100709fa0:     	cbnz	x22, 0x10070a118 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1618>
100709fa4:     	b	0x10070a15c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x165c>
100709fa8:     	ldr	x8, [x21, #0x8]
100709fac:     	ldr	x8, [x8, #0x30]
100709fb0:     	mov	x0, x21
100709fb4:     	blr	x8
100709fb8:     	mov	x21, #0x0               ; =0
100709fbc:     	b	0x100708fc8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4c8>
100709fc0:     	mov	x16, #0x0               ; =0
100709fc4:     	mov	x14, #0x0               ; =0
100709fc8:     	mov	x12, #0x0               ; =0
100709fcc:     	mov	x24, #0x0               ; =0
100709fd0:     	mov	x13, #0x0               ; =0
100709fd4:     	mov	x15, #0x0               ; =0
100709fd8:     	mov	x25, #0x0               ; =0
100709fdc:     	mov	x19, #0x0               ; =0
100709fe0:     	mov	x20, #0x0               ; =0
100709fe4:     	ldr	x9, [sp, #0x138]
100709fe8:     	ldr	q0, [x9, #0x60]
100709fec:     	stur	q0, [x29, #-0xc0]
100709ff0:     	ldr	x8, [x9, #0x70]
100709ff4:     	stur	x8, [x29, #-0xb0]
100709ff8:     	stp	xzr, xzr, [x9, #0x68]
100709ffc:     	str	xzr, [x9, #0x60]
10070a000:     	mov	w1, #0x2d               ; =45
10070a004:     	b	0x10070a2c8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x17c8>
10070a008:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a00c:     	ldr	x2, [x8, #0x198]
10070a010:     	sub	x1, x29, #0xc0
10070a014:     	mov	x0, x26
10070a018:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070a01c:     	b	0x10070a0b4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x15b4>
10070a020:     	ldr	x9, [sp, #0x138]
10070a024:     	ldr	q0, [x9, #0x60]
10070a028:     	stur	q0, [x29, #-0xc0]
10070a02c:     	ldr	x8, [x9, #0x70]
10070a030:     	stur	x8, [x29, #-0xb0]
10070a034:     	stp	xzr, xzr, [x9, #0x68]
10070a038:     	str	xzr, [x9, #0x60]
10070a03c:     	ldr	x8, [x21]
10070a040:     	subs	x8, x8, #0x1
10070a044:     	str	x8, [x21]
10070a048:     	b.ne	0x10070a05c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x155c>
10070a04c:     	ldr	x8, [x21, #0x8]
10070a050:     	ldr	x8, [x8, #0x30]
10070a054:     	mov	x0, x21
10070a058:     	blr	x8
10070a05c:     	mov	x16, #0x0               ; =0
10070a060:     	mov	x14, #0x0               ; =0
10070a064:     	mov	x12, #0x0               ; =0
10070a068:     	mov	x24, #0x0               ; =0
10070a06c:     	mov	x13, #0x0               ; =0
10070a070:     	mov	x15, #0x0               ; =0
10070a074:     	mov	x25, #0x0               ; =0
10070a078:     	mov	x19, #0x0               ; =0
10070a07c:     	b	0x10070a198 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1698>
10070a080:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a084:     	ldr	x2, [x8, #0x198]
10070a088:     	sub	x1, x29, #0xc0
10070a08c:     	mov	x0, x26
10070a090:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070a094:     	ldr	x8, [x21]
10070a098:     	subs	x8, x8, #0x1
10070a09c:     	str	x8, [x21]
10070a0a0:     	b.ne	0x10070a0b4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x15b4>
10070a0a4:     	ldr	x8, [x21, #0x8]
10070a0a8:     	ldr	x8, [x8, #0x30]
10070a0ac:     	mov	x0, x21
10070a0b0:     	blr	x8
10070a0b4:     	mov	x16, #0x0               ; =0
10070a0b8:     	mov	x14, #0x0               ; =0
10070a0bc:     	mov	x12, #0x0               ; =0
10070a0c0:     	mov	x24, #0x0               ; =0
10070a0c4:     	mov	x13, #0x0               ; =0
10070a0c8:     	mov	x15, #0x0               ; =0
10070a0cc:     	mov	x25, #0x0               ; =0
10070a0d0:     	mov	x19, #0x0               ; =0
10070a0d4:     	mov	x20, #0x0               ; =0
10070a0d8:     	mov	x28, #0x0               ; =0
10070a0dc:     	mov	w1, #0x29               ; =41
10070a0e0:     	b	0x100709b1c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x101c>
10070a0e4:     	ldr	x8, [x21, #0x8]
10070a0e8:     	ldr	x8, [x8, #0x30]
10070a0ec:     	mov	x0, x21
10070a0f0:     	blr	x8
10070a0f4:     	ldr	x8, [x23]
10070a0f8:     	subs	x8, x8, #0x1
10070a0fc:     	str	x8, [x23]
10070a100:     	b.ne	0x100709fa0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x14a0>
10070a104:     	ldr	x8, [x23, #0x8]
10070a108:     	ldr	x8, [x8, #0x30]
10070a10c:     	mov	x0, x23
10070a110:     	blr	x8
10070a114:     	cbz	x22, 0x10070a15c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x165c>
10070a118:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a11c:     	ldr	x1, [x8, #0x200]
10070a120:     	mov	x0, x22
10070a124:     	bl	0x1025882c4 <_RICH_COMPARE_GT_NBOOL_OBJECT_LONG>
10070a128:     	mov	x21, x0
10070a12c:     	ldr	x8, [x22]
10070a130:     	subs	x8, x8, #0x1
10070a134:     	str	x8, [x22]
10070a138:     	b.ne	0x10070a14c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x164c>
10070a13c:     	ldr	x8, [x22, #0x8]
10070a140:     	ldr	x8, [x8, #0x30]
10070a144:     	mov	x0, x22
10070a148:     	blr	x8
10070a14c:     	cmp	w21, #0x1
10070a150:     	b.eq	0x10070a900 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1e00>
10070a154:     	cmn	w21, #0x1
10070a158:     	b.ne	0x10070a1a0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x16a0>
10070a15c:     	mov	x16, #0x0               ; =0
10070a160:     	mov	x14, #0x0               ; =0
10070a164:     	mov	x12, #0x0               ; =0
10070a168:     	mov	x24, #0x0               ; =0
10070a16c:     	mov	x13, #0x0               ; =0
10070a170:     	mov	x15, #0x0               ; =0
10070a174:     	mov	x25, #0x0               ; =0
10070a178:     	mov	x19, #0x0               ; =0
10070a17c:     	ldr	x9, [sp, #0x138]
10070a180:     	ldr	q0, [x9, #0x60]
10070a184:     	stur	q0, [x29, #-0xc0]
10070a188:     	ldr	x8, [x9, #0x70]
10070a18c:     	stur	x8, [x29, #-0xb0]
10070a190:     	stp	xzr, xzr, [x9, #0x68]
10070a194:     	str	xzr, [x9, #0x60]
10070a198:     	mov	w1, #0x2e               ; =46
10070a19c:     	b	0x10070a2c8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x17c8>
10070a1a0:     	mov	x23, x20
10070a1a4:     	mov	x0, x23
10070a1a8:     	bl	0x100707628 <_CHECK_IF_TRUE>
10070a1ac:     	cmp	w0, #0x1
10070a1b0:     	b.eq	0x10070a2d8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x17d8>
10070a1b4:     	cmn	w0, #0x1
10070a1b8:     	b.eq	0x10070a284 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1784>
10070a1bc:     	bl	0x10070d640 <_module_var_accessor_backend$services$canvas_collaboration$network$http>
10070a1c0:     	cbz	x0, 0x10070ba04 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2f04>
10070a1c4:     	mov	x1, x0
10070a1c8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a1cc:     	ldr	x2, [x8, #0x210]
10070a1d0:     	ldr	x0, [sp, #0x138]
10070a1d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070a1d8:     	cbz	x0, 0x10070a284 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1784>
10070a1dc:     	mov	x22, x0
10070a1e0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a1e4:     	ldr	x2, [x8, #0x218]
10070a1e8:     	ldr	x0, [sp, #0x138]
10070a1ec:     	mov	x1, x22
10070a1f0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070a1f4:     	mov	x21, x0
10070a1f8:     	ldr	x8, [x22]
10070a1fc:     	subs	x8, x8, #0x1
10070a200:     	str	x8, [x22]
10070a204:     	b.ne	0x10070a218 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1718>
10070a208:     	ldr	x8, [x22, #0x8]
10070a20c:     	ldr	x8, [x8, #0x30]
10070a210:     	mov	x0, x22
10070a214:     	blr	x8
10070a218:     	cbz	x21, 0x10070a284 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1784>
10070a21c:     	mov	w8, #0x31               ; =49
10070a220:     	ldr	x9, [sp, #0xd8]
10070a224:     	str	w8, [x9, #0x28]
10070a228:     	ldr	x9, [sp, #0xe8]
10070a22c:     	ldp	x8, x10, [sp, #0xf0]
10070a230:     	stp	x9, x10, [x29, #-0xa0]
10070a234:     	stp	x28, x8, [x29, #-0x80]
10070a238:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a23c:     	ldr	x4, [x8, #0x220]
10070a240:     	sub	x2, x29, #0xa0
10070a244:     	sub	x3, x29, #0x80
10070a248:     	ldr	x0, [sp, #0x138]
10070a24c:     	mov	x1, x21
10070a250:     	bl	0x10241bfa0 <_CALL_FUNCTION_WITH_ARGS2_KW_SPLIT>
10070a254:     	mov	x20, x0
10070a258:     	ldr	x8, [x21]
10070a25c:     	subs	x8, x8, #0x1
10070a260:     	str	x8, [x21]
10070a264:     	b.ne	0x10070a278 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1778>
10070a268:     	ldr	x8, [x21, #0x8]
10070a26c:     	ldr	x8, [x8, #0x30]
10070a270:     	mov	x0, x21
10070a274:     	blr	x8
10070a278:     	cbz	x20, 0x10070a284 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1784>
10070a27c:     	ldr	x8, [x23]
10070a280:     	b	0x10070a2e4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x17e4>
10070a284:     	mov	x16, #0x0               ; =0
10070a288:     	mov	x14, #0x0               ; =0
10070a28c:     	mov	x12, #0x0               ; =0
10070a290:     	mov	x24, #0x0               ; =0
10070a294:     	mov	x13, #0x0               ; =0
10070a298:     	mov	x15, #0x0               ; =0
10070a29c:     	mov	x25, #0x0               ; =0
10070a2a0:     	mov	x19, #0x0               ; =0
10070a2a4:     	ldr	x9, [sp, #0x138]
10070a2a8:     	ldr	q0, [x9, #0x60]
10070a2ac:     	stur	q0, [x29, #-0xc0]
10070a2b0:     	ldr	x8, [x9, #0x70]
10070a2b4:     	stur	x8, [x29, #-0xb0]
10070a2b8:     	stp	xzr, xzr, [x9, #0x68]
10070a2bc:     	str	xzr, [x9, #0x60]
10070a2c0:     	mov	w1, #0x31               ; =49
10070a2c4:     	mov	x20, x23
10070a2c8:     	ldp	x9, x11, [sp, #0xe0]
10070a2cc:     	ldr	x10, [sp, #0xf8]
10070a2d0:     	ldr	x0, [sp, #0xd8]
10070a2d4:     	b	0x1007093c8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x8c8>
10070a2d8:     	ldr	x8, [x23]
10070a2dc:     	add	x8, x8, #0x1
10070a2e0:     	mov	x20, x23
10070a2e4:     	subs	x8, x8, #0x1
10070a2e8:     	str	x8, [x23]
10070a2ec:     	b.ne	0x10070a300 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1800>
10070a2f0:     	ldr	x8, [x23, #0x8]
10070a2f4:     	ldr	x8, [x8, #0x30]
10070a2f8:     	mov	x0, x23
10070a2fc:     	blr	x8
10070a300:     	adrp	x24, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a304:     	ldr	x2, [x24, #0x228]
10070a308:     	ldr	x0, [sp, #0x138]
10070a30c:     	mov	x1, x20
10070a310:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070a314:     	cbz	x0, 0x10070a734 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1c34>
10070a318:     	mov	x21, x0
10070a31c:     	ldr	x8, [x0]
10070a320:     	subs	x8, x8, #0x1
10070a324:     	str	x8, [x0]
10070a328:     	b.ne	0x10070a33c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x183c>
10070a32c:     	ldr	x8, [x21, #0x8]
10070a330:     	ldr	x8, [x8, #0x30]
10070a334:     	mov	x0, x21
10070a338:     	blr	x8
10070a33c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070a340:     	ldr	x8, [x8, #0x388]
10070a344:     	str	x8, [sp, #0xc8]
10070a348:     	cmp	x21, x8
10070a34c:     	b.eq	0x10070a7b0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1cb0>
10070a350:     	str	xzr, [sp, #0xd0]
10070a354:     	ldr	x2, [x24, #0x228]
10070a358:     	ldr	x0, [sp, #0x138]
10070a35c:     	mov	x1, x20
10070a360:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070a364:     	cbz	x0, 0x10070a774 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1c74>
10070a368:     	mov	x22, x0
10070a36c:     	mov	w8, #0x37               ; =55
10070a370:     	ldr	x9, [sp, #0xd8]
10070a374:     	str	w8, [x9, #0x28]
10070a378:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a37c:     	ldr	x2, [x8, #0x290]
10070a380:     	ldr	x0, [sp, #0x138]
10070a384:     	mov	x1, x22
10070a388:     	ldr	x3, [sp, #0xf0]
10070a38c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10070a390:     	mov	x21, x0
10070a394:     	ldr	x8, [x22]
10070a398:     	subs	x8, x8, #0x1
10070a39c:     	str	x8, [x22]
10070a3a0:     	b.ne	0x10070a3b4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x18b4>
10070a3a4:     	ldr	x8, [x22, #0x8]
10070a3a8:     	ldr	x8, [x8, #0x30]
10070a3ac:     	mov	x0, x22
10070a3b0:     	blr	x8
10070a3b4:     	cbz	x21, 0x10070a774 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1c74>
10070a3b8:     	ldr	x8, [x21]
10070a3bc:     	subs	x8, x8, #0x1
10070a3c0:     	str	x8, [x21]
10070a3c4:     	b.ne	0x10070a3d8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x18d8>
10070a3c8:     	ldr	x8, [x21, #0x8]
10070a3cc:     	ldr	x8, [x8, #0x30]
10070a3d0:     	mov	x0, x21
10070a3d4:     	blr	x8
10070a3d8:     	ldr	x2, [x24, #0x228]
10070a3dc:     	ldr	x0, [sp, #0x138]
10070a3e0:     	mov	x1, x20
10070a3e4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070a3e8:     	cbz	x0, 0x10070a9d4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1ed4>
10070a3ec:     	mov	x22, x0
10070a3f0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a3f4:     	ldr	x2, [x8, #0x298]
10070a3f8:     	ldr	x0, [sp, #0x138]
10070a3fc:     	mov	x1, x22
10070a400:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070a404:     	mov	x21, x0
10070a408:     	ldr	x8, [x22]
10070a40c:     	subs	x8, x8, #0x1
10070a410:     	str	x8, [x22]
10070a414:     	b.ne	0x10070a428 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1928>
10070a418:     	ldr	x8, [x22, #0x8]
10070a41c:     	ldr	x8, [x8, #0x30]
10070a420:     	mov	x0, x22
10070a424:     	blr	x8
10070a428:     	cbz	x21, 0x10070a9d4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1ed4>
10070a42c:     	bl	0x10070d9ac <_module_var_accessor_backend$services$canvas_collaboration$network$socket>
10070a430:     	cbz	x0, 0x10070bbe0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x30e0>
10070a434:     	mov	x1, x0
10070a438:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a43c:     	ldr	x2, [x8, #0x2a8]
10070a440:     	ldr	x0, [sp, #0x138]
10070a444:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070a448:     	cbz	x0, 0x10070ab78 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2078>
10070a44c:     	mov	x22, x0
10070a450:     	bl	0x10070d9ac <_module_var_accessor_backend$services$canvas_collaboration$network$socket>
10070a454:     	cbz	x0, 0x10070bc08 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3108>
10070a458:     	mov	x1, x0
10070a45c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a460:     	ldr	x2, [x8, #0x2b0]
10070a464:     	ldr	x0, [sp, #0x138]
10070a468:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070a46c:     	cbz	x0, 0x10070abb4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x20b4>
10070a470:     	mov	x23, x0
10070a474:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10070a478:     	add	x27, x27, #0xf78
10070a47c:     	ldr	x8, [x27, #0x18]
10070a480:     	mov	w9, #0x38               ; =56
10070a484:     	ldr	x10, [sp, #0xd8]
10070a488:     	str	w9, [x10, #0x28]
10070a48c:     	stp	x22, x0, [x29, #-0xa0]
10070a490:     	stur	x8, [x29, #-0x90]
10070a494:     	sub	x2, x29, #0xa0
10070a498:     	ldr	x0, [sp, #0x138]
10070a49c:     	mov	x1, x21
10070a4a0:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10070a4a4:     	mov	x24, x0
10070a4a8:     	ldr	x8, [x21]
10070a4ac:     	subs	x8, x8, #0x1
10070a4b0:     	str	x8, [x21]
10070a4b4:     	b.eq	0x10070ac30 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2130>
10070a4b8:     	ldr	x8, [x22]
10070a4bc:     	subs	x8, x8, #0x1
10070a4c0:     	str	x8, [x22]
10070a4c4:     	b.eq	0x10070ac50 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2150>
10070a4c8:     	ldr	x8, [x23]
10070a4cc:     	subs	x8, x8, #0x1
10070a4d0:     	str	x8, [x23]
10070a4d4:     	b.eq	0x10070ac70 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2170>
10070a4d8:     	cbz	x24, 0x10070ac84 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2184>
10070a4dc:     	ldr	x8, [x24]
10070a4e0:     	subs	x8, x8, #0x1
10070a4e4:     	str	x8, [x24]
10070a4e8:     	b.ne	0x10070a4fc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x19fc>
10070a4ec:     	ldr	x8, [x24, #0x8]
10070a4f0:     	ldr	x8, [x8, #0x30]
10070a4f4:     	mov	x0, x24
10070a4f8:     	blr	x8
10070a4fc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a500:     	ldr	x1, [x8, #0x2b8]
10070a504:     	ldr	x0, [sp, #0x138]
10070a508:     	bl	0x10240e0dc <_DICT_COPY>
10070a50c:     	mov	x25, x0
10070a510:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070a514:     	ldr	x9, [x9, #0x388]
10070a518:     	ldr	x8, [x9]
10070a51c:     	add	x8, x8, #0x1
10070a520:     	str	x8, [x9]
10070a524:     	ldr	x8, [sp, #0x120]
10070a528:     	cmp	x8, x9
10070a52c:     	b.eq	0x10070b3f8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x28f8>
10070a530:     	bl	0x10070dad0 <_module_var_accessor_backend$services$canvas_collaboration$network$json>
10070a534:     	cbz	x0, 0x10070c204 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3704>
10070a538:     	mov	x1, x0
10070a53c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a540:     	ldr	x2, [x8, #0x2c8]
10070a544:     	ldr	x0, [sp, #0x138]
10070a548:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070a54c:     	cbz	x0, 0x10070b3b8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x28b8>
10070a550:     	mov	x22, x0
10070a554:     	mov	w8, #0x3c               ; =60
10070a558:     	ldr	x9, [sp, #0xd8]
10070a55c:     	str	w8, [x9, #0x28]
10070a560:     	ldr	x8, [sp, #0x120]
10070a564:     	stur	x8, [x29, #-0xa0]
10070a568:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a56c:     	add	x8, x8, #0x2d0
10070a570:     	ldp	x9, x4, [x8]
10070a574:     	sub	x2, x29, #0xa0
10070a578:     	add	x3, x9, #0x18
10070a57c:     	ldr	x0, [sp, #0x138]
10070a580:     	mov	x1, x22
10070a584:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
10070a588:     	mov	x21, x0
10070a58c:     	ldr	x8, [x22]
10070a590:     	subs	x8, x8, #0x1
10070a594:     	str	x8, [x22]
10070a598:     	b.ne	0x10070a5ac <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1aac>
10070a59c:     	ldr	x8, [x22, #0x8]
10070a5a0:     	ldr	x8, [x8, #0x30]
10070a5a4:     	mov	x0, x22
10070a5a8:     	blr	x8
10070a5ac:     	cbz	x21, 0x10070b3b8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x28b8>
10070a5b0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a5b4:     	ldr	x2, [x8, #0x2e0]
10070a5b8:     	ldr	x0, [sp, #0x138]
10070a5bc:     	mov	x1, x21
10070a5c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070a5c4:     	mov	x22, x0
10070a5c8:     	ldr	x8, [x21]
10070a5cc:     	subs	x8, x8, #0x1
10070a5d0:     	str	x8, [x21]
10070a5d4:     	b.ne	0x10070a5e8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1ae8>
10070a5d8:     	ldr	x8, [x21, #0x8]
10070a5dc:     	ldr	x8, [x8, #0x30]
10070a5e0:     	mov	x0, x21
10070a5e4:     	blr	x8
10070a5e8:     	cbz	x22, 0x10070b3b8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x28b8>
10070a5ec:     	mov	w8, #0x3c               ; =60
10070a5f0:     	ldr	x9, [sp, #0xd8]
10070a5f4:     	str	w8, [x9, #0x28]
10070a5f8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a5fc:     	ldr	x2, [x8, #0x2e8]
10070a600:     	ldr	x0, [sp, #0x138]
10070a604:     	mov	x1, x22
10070a608:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10070a60c:     	mov	x21, x0
10070a610:     	ldr	x8, [x22]
10070a614:     	subs	x8, x8, #0x1
10070a618:     	str	x8, [x22]
10070a61c:     	b.ne	0x10070a630 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1b30>
10070a620:     	ldr	x8, [x22, #0x8]
10070a624:     	ldr	x8, [x8, #0x30]
10070a628:     	mov	x0, x22
10070a62c:     	blr	x8
10070a630:     	cbz	x21, 0x10070b3b8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x28b8>
10070a634:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070a638:     	ldr	x9, [x9, #0x388]
10070a63c:     	ldr	x8, [x9]
10070a640:     	subs	x8, x8, #0x1
10070a644:     	str	x8, [x9]
10070a648:     	b.ne	0x10070a660 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1b60>
10070a64c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070a650:     	ldr	x0, [x0, #0x388]
10070a654:     	ldr	x8, [x0, #0x8]
10070a658:     	ldr	x8, [x8, #0x30]
10070a65c:     	blr	x8
10070a660:     	bl	0x1007073e0 <_module_var_accessor_backend$services$canvas_collaboration$network$require>
10070a664:     	cbz	x0, 0x10070c5c8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3ac8>
10070a668:     	mov	x22, x0
10070a66c:     	ldr	x0, [sp, #0x138]
10070a670:     	mov	x1, x21
10070a674:     	bl	0x10256fa2c <_BUILTIN_LEN>
10070a678:     	mov	x23, x0
10070a67c:     	cbz	x0, 0x10070b9d4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2ed4>
10070a680:     	mov	x0, x23
10070a684:     	mov	w1, #0x1200000          ; =18874368
10070a688:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
10070a68c:     	mov	x24, x0
10070a690:     	ldr	x8, [x23]
10070a694:     	subs	x8, x8, #0x1
10070a698:     	str	x8, [x23]
10070a69c:     	b.ne	0x10070a6b0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1bb0>
10070a6a0:     	ldr	x8, [x23, #0x8]
10070a6a4:     	ldr	x8, [x8, #0x30]
10070a6a8:     	mov	x0, x23
10070a6ac:     	blr	x8
10070a6b0:     	cmp	w24, #0x0
10070a6b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070a6b8:     	ldr	x8, [x8, #0x380]
10070a6bc:     	csel	x8, x19, x8, ne
10070a6c0:     	adrp	x9, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a6c4:     	add	x9, x9, #0x2f0
10070a6c8:     	ldr	x10, [x9, #0x10]
10070a6cc:     	mov	w11, #0x3d              ; =61
10070a6d0:     	ldr	x12, [sp, #0xd8]
10070a6d4:     	str	w11, [x12, #0x28]
10070a6d8:     	ldr	q0, [x9]
10070a6dc:     	sub	x9, x29, #0xa0
10070a6e0:     	stur	q0, [x9, #0x8]
10070a6e4:     	stur	x8, [x29, #-0xa0]
10070a6e8:     	stur	x10, [x29, #-0x88]
10070a6ec:     	sub	x2, x29, #0xa0
10070a6f0:     	ldr	x0, [sp, #0x138]
10070a6f4:     	mov	x1, x22
10070a6f8:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10070a6fc:     	cbz	x0, 0x10070ba3c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2f3c>
10070a700:     	ldr	x8, [x0]
10070a704:     	subs	x8, x8, #0x1
10070a708:     	str	x8, [x0]
10070a70c:     	b.ne	0x10070a71c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1c1c>
10070a710:     	ldr	x8, [x0, #0x8]
10070a714:     	ldr	x8, [x8, #0x30]
10070a718:     	blr	x8
10070a71c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a720:     	add	x8, x8, #0x308
10070a724:     	ldp	x2, x1, [x8]
10070a728:     	mov	x0, x25
10070a72c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10070a730:     	b	0x10070b400 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2900>
10070a734:     	mov	x26, #0x0               ; =0
10070a738:     	mov	x23, #0x0               ; =0
10070a73c:     	mov	x24, #0x0               ; =0
10070a740:     	stp	xzr, xzr, [sp, #0x108]
10070a744:     	str	xzr, [sp, #0x100]
10070a748:     	mov	x25, #0x0               ; =0
10070a74c:     	str	xzr, [sp, #0xd0]
10070a750:     	ldr	x9, [sp, #0x138]
10070a754:     	ldr	q0, [x9, #0x60]
10070a758:     	stur	q0, [x29, #-0xc0]
10070a75c:     	ldr	x8, [x9, #0x70]
10070a760:     	stur	x8, [x29, #-0xb0]
10070a764:     	stp	xzr, xzr, [x9, #0x68]
10070a768:     	str	xzr, [x9, #0x60]
10070a76c:     	mov	w19, #0x33              ; =51
10070a770:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070a774:     	mov	x26, #0x0               ; =0
10070a778:     	mov	x23, #0x0               ; =0
10070a77c:     	mov	x24, #0x0               ; =0
10070a780:     	stp	xzr, xzr, [sp, #0x108]
10070a784:     	str	xzr, [sp, #0x100]
10070a788:     	mov	x25, #0x0               ; =0
10070a78c:     	ldr	x9, [sp, #0x138]
10070a790:     	ldr	q0, [x9, #0x60]
10070a794:     	stur	q0, [x29, #-0xc0]
10070a798:     	ldr	x8, [x9, #0x70]
10070a79c:     	stur	x8, [x29, #-0xb0]
10070a7a0:     	stp	xzr, xzr, [x9, #0x68]
10070a7a4:     	str	xzr, [x9, #0x60]
10070a7a8:     	mov	w19, #0x37              ; =55
10070a7ac:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070a7b0:     	mov	w8, #0x34               ; =52
10070a7b4:     	ldr	x9, [sp, #0xd8]
10070a7b8:     	str	w8, [x9, #0x28]
10070a7bc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a7c0:     	ldr	x2, [x8, #0x230]
10070a7c4:     	ldr	x0, [sp, #0x138]
10070a7c8:     	mov	x1, x20
10070a7cc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10070a7d0:     	cbz	x0, 0x10070aa14 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1f14>
10070a7d4:     	ldr	x8, [x0]
10070a7d8:     	subs	x8, x8, #0x1
10070a7dc:     	str	x8, [x0]
10070a7e0:     	b.ne	0x10070a7f0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1cf0>
10070a7e4:     	ldr	x8, [x0, #0x8]
10070a7e8:     	ldr	x8, [x8, #0x30]
10070a7ec:     	blr	x8
10070a7f0:     	bl	0x10070d764 <_module_var_accessor_backend$services$canvas_collaboration$network$hashlib>
10070a7f4:     	cbz	x0, 0x10070bb70 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3070>
10070a7f8:     	mov	x1, x0
10070a7fc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a800:     	ldr	x2, [x8, #0x240]
10070a804:     	ldr	x0, [sp, #0x138]
10070a808:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070a80c:     	cbz	x0, 0x10070addc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x22dc>
10070a810:     	mov	x21, x0
10070a814:     	ldr	x2, [x24, #0x228]
10070a818:     	ldr	x0, [sp, #0x138]
10070a81c:     	mov	x1, x20
10070a820:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070a824:     	cbz	x0, 0x10070aa54 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1f54>
10070a828:     	mov	x23, x0
10070a82c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a830:     	ldr	x2, [x8, #0x248]
10070a834:     	ldr	x0, [sp, #0x138]
10070a838:     	mov	x1, x23
10070a83c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070a840:     	mov	x22, x0
10070a844:     	ldr	x8, [x23]
10070a848:     	subs	x8, x8, #0x1
10070a84c:     	str	x8, [x23]
10070a850:     	b.ne	0x10070a864 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1d64>
10070a854:     	ldr	x8, [x23, #0x8]
10070a858:     	ldr	x8, [x8, #0x30]
10070a85c:     	mov	x0, x23
10070a860:     	blr	x8
10070a864:     	cbz	x22, 0x10070aa54 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1f54>
10070a868:     	mov	w8, #0x35               ; =53
10070a86c:     	ldr	x9, [sp, #0xd8]
10070a870:     	str	w8, [x9, #0x28]
10070a874:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a878:     	add	x8, x8, #0x250
10070a87c:     	ldp	x9, x3, [x8]
10070a880:     	add	x2, x9, #0x18
10070a884:     	ldr	x0, [sp, #0x138]
10070a888:     	mov	x1, x22
10070a88c:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
10070a890:     	mov	x23, x0
10070a894:     	ldr	x8, [x22]
10070a898:     	subs	x8, x8, #0x1
10070a89c:     	str	x8, [x22]
10070a8a0:     	b.ne	0x10070a8b4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1db4>
10070a8a4:     	ldr	x8, [x22, #0x8]
10070a8a8:     	ldr	x8, [x8, #0x30]
10070a8ac:     	mov	x0, x22
10070a8b0:     	blr	x8
10070a8b4:     	cbz	x23, 0x10070aa54 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1f54>
10070a8b8:     	mov	w8, #0x35               ; =53
10070a8bc:     	ldr	x9, [sp, #0xd8]
10070a8c0:     	str	w8, [x9, #0x28]
10070a8c4:     	ldr	x0, [sp, #0x138]
10070a8c8:     	mov	x1, x21
10070a8cc:     	mov	x2, x23
10070a8d0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10070a8d4:     	mov	x22, x0
10070a8d8:     	ldr	x8, [x21]
10070a8dc:     	subs	x8, x8, #0x1
10070a8e0:     	str	x8, [x21]
10070a8e4:     	b.eq	0x10070ac90 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2190>
10070a8e8:     	ldr	x8, [x23]
10070a8ec:     	subs	x8, x8, #0x1
10070a8f0:     	str	x8, [x23]
10070a8f4:     	b.eq	0x10070acb0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x21b0>
10070a8f8:     	cbnz	x22, 0x10070acc4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x21c4>
10070a8fc:     	b	0x10070addc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x22dc>
10070a900:     	mov	w8, #0x2f               ; =47
10070a904:     	ldr	x9, [sp, #0xd8]
10070a908:     	str	w8, [x9, #0x28]
10070a90c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10070a910:     	add	x8, x8, #0xf78
10070a914:     	ldr	x2, [x8, #0x230]
10070a918:     	ldr	x0, [sp, #0x138]
10070a91c:     	mov	x1, x20
10070a920:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10070a924:     	cbz	x0, 0x10070aab0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1fb0>
10070a928:     	ldr	x8, [x0]
10070a92c:     	subs	x8, x8, #0x1
10070a930:     	str	x8, [x0]
10070a934:     	b.ne	0x10070a944 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1e44>
10070a938:     	ldr	x8, [x0, #0x8]
10070a93c:     	ldr	x8, [x8, #0x30]
10070a940:     	blr	x8
10070a944:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a948:     	ldr	x2, [x8, #0x1e0]
10070a94c:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070a950:     	ldr	x23, [x23, #0x388]
10070a954:     	ldp	x1, x0, [sp, #0x130]
10070a958:     	mov	x3, x23
10070a95c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10070a960:     	tbz	w0, #0x0, 0x10070aaf4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1ff4>
10070a964:     	ldr	x8, [x23]
10070a968:     	add	x8, x8, #0x1
10070a96c:     	str	x8, [x23]
10070a970:     	ldr	x8, [x20]
10070a974:     	subs	x8, x8, #0x1
10070a978:     	str	x8, [x20]
10070a97c:     	b.ne	0x10070a1a4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x16a4>
10070a980:     	ldr	x8, [x20, #0x8]
10070a984:     	ldr	x8, [x8, #0x30]
10070a988:     	mov	x0, x20
10070a98c:     	blr	x8
10070a990:     	b	0x10070a1a4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x16a4>
10070a994:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070a998:     	ldr	x2, [x8, #0x198]
10070a99c:     	sub	x1, x29, #0xc0
10070a9a0:     	mov	x0, x26
10070a9a4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070a9a8:     	mov	x16, #0x0               ; =0
10070a9ac:     	mov	x14, #0x0               ; =0
10070a9b0:     	mov	x12, #0x0               ; =0
10070a9b4:     	mov	x24, #0x0               ; =0
10070a9b8:     	mov	x13, #0x0               ; =0
10070a9bc:     	mov	x15, #0x0               ; =0
10070a9c0:     	mov	x25, #0x0               ; =0
10070a9c4:     	mov	x19, #0x0               ; =0
10070a9c8:     	mov	x20, #0x0               ; =0
10070a9cc:     	mov	w1, #0x2b               ; =43
10070a9d0:     	b	0x100709b1c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x101c>
10070a9d4:     	mov	x26, #0x0               ; =0
10070a9d8:     	mov	x23, #0x0               ; =0
10070a9dc:     	mov	x24, #0x0               ; =0
10070a9e0:     	stp	xzr, xzr, [sp, #0x108]
10070a9e4:     	str	xzr, [sp, #0x100]
10070a9e8:     	mov	x25, #0x0               ; =0
10070a9ec:     	ldr	x9, [sp, #0x138]
10070a9f0:     	ldr	q0, [x9, #0x60]
10070a9f4:     	stur	q0, [x29, #-0xc0]
10070a9f8:     	ldr	x8, [x9, #0x70]
10070a9fc:     	stur	x8, [x29, #-0xb0]
10070aa00:     	stp	xzr, xzr, [x9, #0x68]
10070aa04:     	str	xzr, [x9, #0x60]
10070aa08:     	mov	w19, #0x38              ; =56
10070aa0c:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070aa10:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10070aa14:     	mov	x26, #0x0               ; =0
10070aa18:     	mov	x23, #0x0               ; =0
10070aa1c:     	mov	x24, #0x0               ; =0
10070aa20:     	stp	xzr, xzr, [sp, #0x108]
10070aa24:     	str	xzr, [sp, #0x100]
10070aa28:     	mov	x25, #0x0               ; =0
10070aa2c:     	str	xzr, [sp, #0xd0]
10070aa30:     	ldr	x9, [sp, #0x138]
10070aa34:     	ldr	q0, [x9, #0x60]
10070aa38:     	stur	q0, [x29, #-0xc0]
10070aa3c:     	ldr	x8, [x9, #0x70]
10070aa40:     	stur	x8, [x29, #-0xb0]
10070aa44:     	stp	xzr, xzr, [x9, #0x68]
10070aa48:     	str	xzr, [x9, #0x60]
10070aa4c:     	mov	w19, #0x34              ; =52
10070aa50:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070aa54:     	ldr	x9, [sp, #0x138]
10070aa58:     	ldr	q0, [x9, #0x60]
10070aa5c:     	stur	q0, [x29, #-0xc0]
10070aa60:     	ldr	x8, [x9, #0x70]
10070aa64:     	stur	x8, [x29, #-0xb0]
10070aa68:     	stp	xzr, xzr, [x9, #0x68]
10070aa6c:     	str	xzr, [x9, #0x60]
10070aa70:     	ldr	x8, [x21]
10070aa74:     	subs	x8, x8, #0x1
10070aa78:     	str	x8, [x21]
10070aa7c:     	b.ne	0x10070aa90 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1f90>
10070aa80:     	ldr	x8, [x21, #0x8]
10070aa84:     	ldr	x8, [x8, #0x30]
10070aa88:     	mov	x0, x21
10070aa8c:     	blr	x8
10070aa90:     	mov	x26, #0x0               ; =0
10070aa94:     	mov	x23, #0x0               ; =0
10070aa98:     	mov	x24, #0x0               ; =0
10070aa9c:     	stp	xzr, xzr, [sp, #0x108]
10070aaa0:     	str	xzr, [sp, #0x100]
10070aaa4:     	mov	x25, #0x0               ; =0
10070aaa8:     	str	xzr, [sp, #0xd0]
10070aaac:     	b	0x10070ae14 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2314>
10070aab0:     	mov	x16, #0x0               ; =0
10070aab4:     	mov	x14, #0x0               ; =0
10070aab8:     	mov	x12, #0x0               ; =0
10070aabc:     	mov	x24, #0x0               ; =0
10070aac0:     	mov	x13, #0x0               ; =0
10070aac4:     	mov	x15, #0x0               ; =0
10070aac8:     	mov	x25, #0x0               ; =0
10070aacc:     	mov	x19, #0x0               ; =0
10070aad0:     	ldr	x9, [sp, #0x138]
10070aad4:     	ldr	q0, [x9, #0x60]
10070aad8:     	stur	q0, [x29, #-0xc0]
10070aadc:     	ldr	x8, [x9, #0x70]
10070aae0:     	stur	x8, [x29, #-0xb0]
10070aae4:     	stp	xzr, xzr, [x9, #0x68]
10070aae8:     	str	xzr, [x9, #0x60]
10070aaec:     	mov	w1, #0x2f               ; =47
10070aaf0:     	b	0x10070a2c8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x17c8>
10070aaf4:     	mov	x16, #0x0               ; =0
10070aaf8:     	mov	x14, #0x0               ; =0
10070aafc:     	mov	x12, #0x0               ; =0
10070ab00:     	mov	x24, #0x0               ; =0
10070ab04:     	mov	x13, #0x0               ; =0
10070ab08:     	mov	x15, #0x0               ; =0
10070ab0c:     	mov	x25, #0x0               ; =0
10070ab10:     	mov	x19, #0x0               ; =0
10070ab14:     	ldr	x9, [sp, #0x138]
10070ab18:     	ldr	q0, [x9, #0x60]
10070ab1c:     	stur	q0, [x29, #-0xc0]
10070ab20:     	ldr	x8, [x9, #0x70]
10070ab24:     	stur	x8, [x29, #-0xb0]
10070ab28:     	stp	xzr, xzr, [x9, #0x68]
10070ab2c:     	str	xzr, [x9, #0x60]
10070ab30:     	mov	w1, #0x30               ; =48
10070ab34:     	b	0x10070a2c8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x17c8>
10070ab38:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070ab3c:     	ldr	x2, [x8, #0x198]
10070ab40:     	sub	x1, x29, #0xc0
10070ab44:     	mov	x0, x26
10070ab48:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070ab4c:     	mov	x16, #0x0               ; =0
10070ab50:     	mov	x14, #0x0               ; =0
10070ab54:     	mov	x12, #0x0               ; =0
10070ab58:     	mov	x24, #0x0               ; =0
10070ab5c:     	mov	x13, #0x0               ; =0
10070ab60:     	mov	x15, #0x0               ; =0
10070ab64:     	mov	x25, #0x0               ; =0
10070ab68:     	mov	x19, #0x0               ; =0
10070ab6c:     	mov	x20, #0x0               ; =0
10070ab70:     	mov	w1, #0x2c               ; =44
10070ab74:     	b	0x100709b1c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x101c>
10070ab78:     	ldr	x9, [sp, #0x138]
10070ab7c:     	ldr	q0, [x9, #0x60]
10070ab80:     	stur	q0, [x29, #-0xc0]
10070ab84:     	ldr	x8, [x9, #0x70]
10070ab88:     	stur	x8, [x29, #-0xb0]
10070ab8c:     	stp	xzr, xzr, [x9, #0x68]
10070ab90:     	str	xzr, [x9, #0x60]
10070ab94:     	ldr	x8, [x21]
10070ab98:     	subs	x8, x8, #0x1
10070ab9c:     	str	x8, [x21]
10070aba0:     	b.ne	0x10070ac10 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2110>
10070aba4:     	ldr	x8, [x21, #0x8]
10070aba8:     	ldr	x8, [x8, #0x30]
10070abac:     	mov	x0, x21
10070abb0:     	b	0x10070ac0c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x210c>
10070abb4:     	ldr	x9, [sp, #0x138]
10070abb8:     	ldr	q0, [x9, #0x60]
10070abbc:     	stur	q0, [x29, #-0xc0]
10070abc0:     	ldr	x8, [x9, #0x70]
10070abc4:     	stur	x8, [x29, #-0xb0]
10070abc8:     	stp	xzr, xzr, [x9, #0x68]
10070abcc:     	str	xzr, [x9, #0x60]
10070abd0:     	ldr	x8, [x21]
10070abd4:     	subs	x8, x8, #0x1
10070abd8:     	str	x8, [x21]
10070abdc:     	b.ne	0x10070abf0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x20f0>
10070abe0:     	ldr	x8, [x21, #0x8]
10070abe4:     	ldr	x8, [x8, #0x30]
10070abe8:     	mov	x0, x21
10070abec:     	blr	x8
10070abf0:     	ldr	x8, [x22]
10070abf4:     	subs	x8, x8, #0x1
10070abf8:     	str	x8, [x22]
10070abfc:     	b.ne	0x10070ac10 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2110>
10070ac00:     	ldr	x8, [x22, #0x8]
10070ac04:     	ldr	x8, [x8, #0x30]
10070ac08:     	mov	x0, x22
10070ac0c:     	blr	x8
10070ac10:     	mov	x26, #0x0               ; =0
10070ac14:     	mov	x23, #0x0               ; =0
10070ac18:     	mov	x24, #0x0               ; =0
10070ac1c:     	stp	xzr, xzr, [sp, #0x108]
10070ac20:     	str	xzr, [sp, #0x100]
10070ac24:     	mov	x25, #0x0               ; =0
10070ac28:     	mov	w19, #0x38              ; =56
10070ac2c:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070ac30:     	ldr	x8, [x21, #0x8]
10070ac34:     	ldr	x8, [x8, #0x30]
10070ac38:     	mov	x0, x21
10070ac3c:     	blr	x8
10070ac40:     	ldr	x8, [x22]
10070ac44:     	subs	x8, x8, #0x1
10070ac48:     	str	x8, [x22]
10070ac4c:     	b.ne	0x10070a4c8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x19c8>
10070ac50:     	ldr	x8, [x22, #0x8]
10070ac54:     	ldr	x8, [x8, #0x30]
10070ac58:     	mov	x0, x22
10070ac5c:     	blr	x8
10070ac60:     	ldr	x8, [x23]
10070ac64:     	subs	x8, x8, #0x1
10070ac68:     	str	x8, [x23]
10070ac6c:     	b.ne	0x10070a4d8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x19d8>
10070ac70:     	ldr	x8, [x23, #0x8]
10070ac74:     	ldr	x8, [x8, #0x30]
10070ac78:     	mov	x0, x23
10070ac7c:     	blr	x8
10070ac80:     	cbnz	x24, 0x10070a4dc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x19dc>
10070ac84:     	mov	x26, #0x0               ; =0
10070ac88:     	mov	x23, #0x0               ; =0
10070ac8c:     	b	0x10070a9e0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1ee0>
10070ac90:     	ldr	x8, [x21, #0x8]
10070ac94:     	ldr	x8, [x8, #0x30]
10070ac98:     	mov	x0, x21
10070ac9c:     	blr	x8
10070aca0:     	ldr	x8, [x23]
10070aca4:     	subs	x8, x8, #0x1
10070aca8:     	str	x8, [x23]
10070acac:     	b.ne	0x10070a8f8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1df8>
10070acb0:     	ldr	x8, [x23, #0x8]
10070acb4:     	ldr	x8, [x8, #0x30]
10070acb8:     	mov	x0, x23
10070acbc:     	blr	x8
10070acc0:     	cbz	x22, 0x10070addc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x22dc>
10070acc4:     	mov	w8, #0x35               ; =53
10070acc8:     	ldr	x9, [sp, #0xd8]
10070accc:     	str	w8, [x9, #0x28]
10070acd0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070acd4:     	ldr	x2, [x8, #0x260]
10070acd8:     	ldr	x0, [sp, #0x138]
10070acdc:     	mov	x1, x22
10070ace0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10070ace4:     	str	x0, [sp, #0xd0]
10070ace8:     	ldr	x8, [x22]
10070acec:     	subs	x8, x8, #0x1
10070acf0:     	str	x8, [x22]
10070acf4:     	b.ne	0x10070ad08 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2208>
10070acf8:     	ldr	x8, [x22, #0x8]
10070acfc:     	ldr	x8, [x8, #0x30]
10070ad00:     	mov	x0, x22
10070ad04:     	blr	x8
10070ad08:     	ldr	x8, [sp, #0xd0]
10070ad0c:     	cbz	x8, 0x10070addc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x22dc>
10070ad10:     	bl	0x1007073e0 <_module_var_accessor_backend$services$canvas_collaboration$network$require>
10070ad14:     	cbz	x0, 0x10070c23c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x373c>
10070ad18:     	mov	x21, x0
10070ad1c:     	bl	0x10070d888 <_module_var_accessor_backend$services$canvas_collaboration$network$hmac>
10070ad20:     	cbz	x0, 0x10070c248 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3748>
10070ad24:     	mov	x1, x0
10070ad28:     	mov	w23, #0x36              ; =54
10070ad2c:     	ldp	x10, x9, [sp, #0xd0]
10070ad30:     	str	w23, [x9, #0x28]
10070ad34:     	ldr	x8, [sp, #0xe0]
10070ad38:     	stp	x10, x8, [x29, #-0xa0]
10070ad3c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070ad40:     	ldr	x2, [x8, #0x270]
10070ad44:     	sub	x3, x29, #0xa0
10070ad48:     	ldr	x0, [sp, #0x138]
10070ad4c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10070ad50:     	cbz	x0, 0x10070b464 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2964>
10070ad54:     	mov	x22, x0
10070ad58:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070ad5c:     	add	x8, x8, #0x278
10070ad60:     	ldr	x9, [x8, #0x10]
10070ad64:     	ldr	x10, [sp, #0xd8]
10070ad68:     	str	w23, [x10, #0x28]
10070ad6c:     	ldr	q0, [x8]
10070ad70:     	sub	x8, x29, #0xa0
10070ad74:     	stur	q0, [x8, #0x8]
10070ad78:     	stur	x0, [x29, #-0xa0]
10070ad7c:     	stur	x9, [x29, #-0x88]
10070ad80:     	sub	x2, x29, #0xa0
10070ad84:     	ldr	x0, [sp, #0x138]
10070ad88:     	mov	x1, x21
10070ad8c:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10070ad90:     	mov	x21, x0
10070ad94:     	ldr	x8, [x22]
10070ad98:     	subs	x8, x8, #0x1
10070ad9c:     	str	x8, [x22]
10070ada0:     	b.ne	0x10070adb4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x22b4>
10070ada4:     	ldr	x8, [x22, #0x8]
10070ada8:     	ldr	x8, [x8, #0x30]
10070adac:     	mov	x0, x22
10070adb0:     	blr	x8
10070adb4:     	cbz	x21, 0x10070b464 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2964>
10070adb8:     	ldr	x8, [x21]
10070adbc:     	subs	x8, x8, #0x1
10070adc0:     	str	x8, [x21]
10070adc4:     	b.ne	0x10070a354 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1854>
10070adc8:     	ldr	x8, [x21, #0x8]
10070adcc:     	ldr	x8, [x8, #0x30]
10070add0:     	mov	x0, x21
10070add4:     	blr	x8
10070add8:     	b	0x10070a354 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1854>
10070addc:     	mov	x26, #0x0               ; =0
10070ade0:     	mov	x23, #0x0               ; =0
10070ade4:     	mov	x24, #0x0               ; =0
10070ade8:     	stp	xzr, xzr, [sp, #0x108]
10070adec:     	str	xzr, [sp, #0x100]
10070adf0:     	mov	x25, #0x0               ; =0
10070adf4:     	str	xzr, [sp, #0xd0]
10070adf8:     	ldr	x9, [sp, #0x138]
10070adfc:     	ldr	q0, [x9, #0x60]
10070ae00:     	stur	q0, [x29, #-0xc0]
10070ae04:     	ldr	x8, [x9, #0x70]
10070ae08:     	stur	x8, [x29, #-0xb0]
10070ae0c:     	stp	xzr, xzr, [x9, #0x68]
10070ae10:     	str	xzr, [x9, #0x60]
10070ae14:     	mov	w19, #0x35              ; =53
10070ae18:     	ldur	q0, [x29, #-0xc0]
10070ae1c:     	str	q0, [sp, #0x1f0]
10070ae20:     	ldur	x8, [x29, #-0xb0]
10070ae24:     	str	x8, [sp, #0x200]
10070ae28:     	stp	xzr, xzr, [x29, #-0xb8]
10070ae2c:     	stur	xzr, [x29, #-0xc0]
10070ae30:     	ldr	x8, [sp, #0x138]
10070ae34:     	ldr	x27, [x8, #0x140]
10070ae38:     	cbz	x27, 0x10070ae48 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2348>
10070ae3c:     	ldr	x8, [x27]
10070ae40:     	add	x8, x8, #0x1
10070ae44:     	str	x8, [x27]
10070ae48:     	ldr	x22, [sp, #0x200]
10070ae4c:     	cbz	x22, 0x10070ae78 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2378>
10070ae50:     	cbz	w19, 0x10070aeb0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x23b0>
10070ae54:     	ldr	x0, [sp, #0xd8]
10070ae58:     	mov	x1, x19
10070ae5c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10070ae60:     	mov	x21, x0
10070ae64:     	str	x22, [x0, #0x10]
10070ae68:     	ldr	x8, [x22]
10070ae6c:     	add	x8, x8, #0x1
10070ae70:     	str	x8, [x22]
10070ae74:     	b	0x10070ae88 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2388>
10070ae78:     	ldr	x0, [sp, #0xd8]
10070ae7c:     	mov	x1, x19
10070ae80:     	bl	0x102443930 <_MAKE_TRACEBACK>
10070ae84:     	mov	x21, x0
10070ae88:     	ldr	x0, [sp, #0x200]
10070ae8c:     	cbz	x0, 0x10070aeac <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x23ac>
10070ae90:     	ldr	x8, [x0]
10070ae94:     	subs	x8, x8, #0x1
10070ae98:     	str	x8, [x0]
10070ae9c:     	b.ne	0x10070aeac <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x23ac>
10070aea0:     	ldr	x8, [x0, #0x8]
10070aea4:     	ldr	x8, [x8, #0x30]
10070aea8:     	blr	x8
10070aeac:     	str	x21, [sp, #0x200]
10070aeb0:     	add	x1, sp, #0x1f0
10070aeb4:     	ldr	x22, [sp, #0x138]
10070aeb8:     	mov	x0, x22
10070aebc:     	bl	0x1007076e8 <_PUBLISH_CURRENT_EXCEPTION>
10070aec0:     	ldr	x8, [x22, #0x140]
10070aec4:     	ldr	x8, [x8, #0x8]
10070aec8:     	str	x8, [sp, #0xc8]
10070aecc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070aed0:     	ldr	x8, [x8, #0x160]
10070aed4:     	ldr	x21, [x8]
10070aed8:     	mov	x0, x22
10070aedc:     	mov	w1, #0x2                ; =2
10070aee0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10070aee4:     	mov	x19, x0
10070aee8:     	ldr	x8, [x21]
10070aeec:     	add	x8, x8, #0x1
10070aef0:     	str	x8, [x21]
10070aef4:     	str	x21, [x0, #0x18]
10070aef8:     	bl	0x10070d640 <_module_var_accessor_backend$services$canvas_collaboration$network$http>
10070aefc:     	cbz	x0, 0x10070b9dc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2edc>
10070af00:     	mov	x1, x0
10070af04:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070af08:     	ldr	x2, [x8, #0x210]
10070af0c:     	ldr	x0, [sp, #0x138]
10070af10:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070af14:     	cbz	x0, 0x10070afbc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x24bc>
10070af18:     	mov	x21, x0
10070af1c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070af20:     	ldr	x2, [x8, #0x428]
10070af24:     	ldr	x0, [sp, #0x138]
10070af28:     	mov	x1, x21
10070af2c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070af30:     	mov	x22, x0
10070af34:     	ldr	x8, [x21]
10070af38:     	subs	x8, x8, #0x1
10070af3c:     	str	x8, [x21]
10070af40:     	b.ne	0x10070af54 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2454>
10070af44:     	ldr	x8, [x21, #0x8]
10070af48:     	ldr	x8, [x8, #0x30]
10070af4c:     	mov	x0, x21
10070af50:     	blr	x8
10070af54:     	cbz	x22, 0x10070afbc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x24bc>
10070af58:     	str	x22, [x19, #0x20]
10070af5c:     	ldr	x0, [sp, #0x138]
10070af60:     	ldr	x1, [sp, #0xc8]
10070af64:     	mov	x2, x19
10070af68:     	bl	0x100707828 <_EXCEPTION_MATCH_BOOL>
10070af6c:     	mov	x21, x0
10070af70:     	ldr	x8, [x19]
10070af74:     	subs	x8, x8, #0x1
10070af78:     	str	x8, [x19]
10070af7c:     	b.ne	0x10070af90 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2490>
10070af80:     	ldr	x8, [x19, #0x8]
10070af84:     	ldr	x8, [x8, #0x30]
10070af88:     	mov	x0, x19
10070af8c:     	blr	x8
10070af90:     	cbz	w21, 0x10070b198 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2698>
10070af94:     	cmn	w21, #0x1
10070af98:     	b.ne	0x10070b1d4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x26d4>
10070af9c:     	ldr	x9, [sp, #0x138]
10070afa0:     	ldr	q0, [x9, #0x60]
10070afa4:     	stur	q0, [x29, #-0xc0]
10070afa8:     	ldr	x8, [x9, #0x70]
10070afac:     	stur	x8, [x29, #-0xb0]
10070afb0:     	stp	xzr, xzr, [x9, #0x68]
10070afb4:     	str	xzr, [x9, #0x60]
10070afb8:     	b	0x10070aff8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x24f8>
10070afbc:     	ldr	x9, [sp, #0x138]
10070afc0:     	ldr	q0, [x9, #0x60]
10070afc4:     	stur	q0, [x29, #-0xc0]
10070afc8:     	ldr	x8, [x9, #0x70]
10070afcc:     	stur	x8, [x29, #-0xb0]
10070afd0:     	stp	xzr, xzr, [x9, #0x68]
10070afd4:     	str	xzr, [x9, #0x60]
10070afd8:     	ldr	x8, [x19]
10070afdc:     	subs	x8, x8, #0x1
10070afe0:     	str	x8, [x19]
10070afe4:     	b.ne	0x10070aff8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x24f8>
10070afe8:     	ldr	x8, [x19, #0x8]
10070afec:     	ldr	x8, [x8, #0x30]
10070aff0:     	mov	x0, x19
10070aff4:     	blr	x8
10070aff8:     	mov	w21, #0x58              ; =88
10070affc:     	ldur	q0, [x29, #-0xc0]
10070b000:     	str	q0, [sp, #0x1b0]
10070b004:     	ldur	x8, [x29, #-0xb0]
10070b008:     	str	x8, [sp, #0x1c0]
10070b00c:     	stp	xzr, xzr, [x29, #-0xb8]
10070b010:     	stur	xzr, [x29, #-0xc0]
10070b014:     	ldr	x8, [sp, #0x138]
10070b018:     	ldr	x0, [x8, #0x140]
10070b01c:     	str	x27, [x8, #0x140]
10070b020:     	cbz	x0, 0x10070b048 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2548>
10070b024:     	ldr	x8, [x0]
10070b028:     	subs	x8, x8, #0x1
10070b02c:     	str	x8, [x0]
10070b030:     	b.ne	0x10070b048 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2548>
10070b034:     	ldr	x8, [x0, #0x8]
10070b038:     	ldr	x8, [x8, #0x30]
10070b03c:     	blr	x8
10070b040:     	ldr	x8, [sp, #0x138]
10070b044:     	ldr	x27, [x8, #0x140]
10070b048:     	ldr	q0, [sp, #0x1b0]
10070b04c:     	str	q0, [sp, #0x190]
10070b050:     	ldr	x8, [sp, #0x1c0]
10070b054:     	str	x8, [sp, #0x1a0]
10070b058:     	stp	xzr, xzr, [x29, #-0xb8]
10070b05c:     	stur	xzr, [x29, #-0xc0]
10070b060:     	cbz	x27, 0x10070b070 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2570>
10070b064:     	ldr	x8, [x27]
10070b068:     	add	x8, x8, #0x1
10070b06c:     	str	x8, [x27]
10070b070:     	ldr	x22, [sp, #0x1a0]
10070b074:     	cbz	x22, 0x10070b0a0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x25a0>
10070b078:     	cbz	w21, 0x10070b0d8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x25d8>
10070b07c:     	ldr	x0, [sp, #0xd8]
10070b080:     	mov	x1, x21
10070b084:     	bl	0x102443930 <_MAKE_TRACEBACK>
10070b088:     	mov	x21, x0
10070b08c:     	str	x22, [x0, #0x10]
10070b090:     	ldr	x8, [x22]
10070b094:     	add	x8, x8, #0x1
10070b098:     	str	x8, [x22]
10070b09c:     	b	0x10070b0b0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x25b0>
10070b0a0:     	ldr	x0, [sp, #0xd8]
10070b0a4:     	mov	x1, x21
10070b0a8:     	bl	0x102443930 <_MAKE_TRACEBACK>
10070b0ac:     	mov	x21, x0
10070b0b0:     	ldr	x0, [sp, #0x1a0]
10070b0b4:     	cbz	x0, 0x10070b0d4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x25d4>
10070b0b8:     	ldr	x8, [x0]
10070b0bc:     	subs	x8, x8, #0x1
10070b0c0:     	str	x8, [x0]
10070b0c4:     	b.ne	0x10070b0d4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x25d4>
10070b0c8:     	ldr	x8, [x0, #0x8]
10070b0cc:     	ldr	x8, [x8, #0x30]
10070b0d0:     	blr	x8
10070b0d4:     	str	x21, [sp, #0x1a0]
10070b0d8:     	add	x1, sp, #0x190
10070b0dc:     	ldr	x0, [sp, #0x138]
10070b0e0:     	bl	0x1007076e8 <_PUBLISH_CURRENT_EXCEPTION>
10070b0e4:     	mov	x0, x20
10070b0e8:     	bl	0x100707628 <_CHECK_IF_TRUE>
10070b0ec:     	cbz	w0, 0x10070b278 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2778>
10070b0f0:     	cmn	w0, #0x1
10070b0f4:     	b.ne	0x10070b11c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x261c>
10070b0f8:     	ldr	x9, [sp, #0x138]
10070b0fc:     	ldr	q0, [x9, #0x60]
10070b100:     	stur	q0, [x29, #-0xc0]
10070b104:     	ldr	x8, [x9, #0x70]
10070b108:     	stur	x8, [x29, #-0xb0]
10070b10c:     	stp	xzr, xzr, [x9, #0x68]
10070b110:     	str	xzr, [x9, #0x60]
10070b114:     	mov	w21, #0x5b              ; =91
10070b118:     	b	0x10070b340 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2840>
10070b11c:     	mov	w8, #0x5c               ; =92
10070b120:     	ldr	x9, [sp, #0xd8]
10070b124:     	str	w8, [x9, #0x28]
10070b128:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10070b12c:     	add	x8, x8, #0xf78
10070b130:     	ldr	x2, [x8, #0x230]
10070b134:     	ldr	x0, [sp, #0x138]
10070b138:     	mov	x1, x20
10070b13c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10070b140:     	cbz	x0, 0x10070b238 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2738>
10070b144:     	ldr	x8, [x0]
10070b148:     	subs	x8, x8, #0x1
10070b14c:     	str	x8, [x0]
10070b150:     	b.ne	0x10070b160 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2660>
10070b154:     	ldr	x8, [x0, #0x8]
10070b158:     	ldr	x8, [x8, #0x30]
10070b15c:     	blr	x8
10070b160:     	ldr	x0, [sp, #0x130]
10070b164:     	bl	0x100707628 <_CHECK_IF_TRUE>
10070b168:     	cbz	w0, 0x10070b278 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2778>
10070b16c:     	cmn	w0, #0x1
10070b170:     	b.ne	0x10070b25c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x275c>
10070b174:     	ldr	x9, [sp, #0x138]
10070b178:     	ldr	q0, [x9, #0x60]
10070b17c:     	stur	q0, [x29, #-0xc0]
10070b180:     	ldr	x8, [x9, #0x70]
10070b184:     	stur	x8, [x29, #-0xb0]
10070b188:     	stp	xzr, xzr, [x9, #0x68]
10070b18c:     	str	xzr, [x9, #0x60]
10070b190:     	mov	w21, #0x5d              ; =93
10070b194:     	b	0x10070b340 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2840>
10070b198:     	sub	x1, x29, #0xc0
10070b19c:     	ldr	x0, [sp, #0x138]
10070b1a0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10070b1a4:     	tbz	w0, #0x0, 0x10070bb88 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3088>
10070b1a8:     	mov	w21, #0x0               ; =0
10070b1ac:     	ldur	x8, [x29, #-0xb0]
10070b1b0:     	cbz	x8, 0x10070affc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x24fc>
10070b1b4:     	ldr	x9, [x8, #0x18]
10070b1b8:     	ldr	x10, [sp, #0xd8]
10070b1bc:     	cmp	x9, x10
10070b1c0:     	b.ne	0x10070affc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x24fc>
10070b1c4:     	ldr	w8, [x8, #0x24]
10070b1c8:     	ldr	x9, [sp, #0xd8]
10070b1cc:     	str	w8, [x9, #0x28]
10070b1d0:     	b	0x10070affc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x24fc>
10070b1d4:     	ldr	x8, [sp, #0x138]
10070b1d8:     	ldr	x21, [x8, #0x140]
10070b1dc:     	ldr	x8, [x21]
10070b1e0:     	add	x8, x8, #0x1
10070b1e4:     	str	x8, [x21]
10070b1e8:     	bl	0x10070794c <_module_var_accessor_backend$services$canvas_collaboration$network$CollaborationError>
10070b1ec:     	cbz	x0, 0x10070bb98 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3098>
10070b1f0:     	mov	x1, x0
10070b1f4:     	mov	w8, #0x59               ; =89
10070b1f8:     	ldr	x9, [sp, #0xd8]
10070b1fc:     	str	w8, [x9, #0x28]
10070b200:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b204:     	ldr	x2, [x8, #0x430]
10070b208:     	ldr	x0, [sp, #0x138]
10070b20c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10070b210:     	cbz	x0, 0x10070b2b4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x27b4>
10070b214:     	stur	x0, [x29, #-0xc0]
10070b218:     	ldr	x8, [x21]
10070b21c:     	add	x8, x8, #0x1
10070b220:     	str	x8, [x21]
10070b224:     	sub	x1, x29, #0xc0
10070b228:     	ldr	x0, [sp, #0x138]
10070b22c:     	mov	x2, x21
10070b230:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
10070b234:     	b	0x10070b2d0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x27d0>
10070b238:     	ldr	x9, [sp, #0x138]
10070b23c:     	ldr	q0, [x9, #0x60]
10070b240:     	stur	q0, [x29, #-0xc0]
10070b244:     	ldr	x8, [x9, #0x70]
10070b248:     	stur	x8, [x29, #-0xb0]
10070b24c:     	stp	xzr, xzr, [x9, #0x68]
10070b250:     	str	xzr, [x9, #0x60]
10070b254:     	mov	w21, #0x5c              ; =92
10070b258:     	b	0x10070b340 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2840>
10070b25c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b260:     	ldr	x2, [x8, #0x1e0]
10070b264:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070b268:     	ldr	x3, [x3, #0x388]
10070b26c:     	ldp	x1, x0, [sp, #0x130]
10070b270:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10070b274:     	tbz	w0, #0x0, 0x10070b320 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2820>
10070b278:     	sub	x1, x29, #0xc0
10070b27c:     	ldr	x0, [sp, #0x138]
10070b280:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10070b284:     	tbz	w0, #0x0, 0x10070bab8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2fb8>
10070b288:     	mov	w21, #0x0               ; =0
10070b28c:     	ldur	x8, [x29, #-0xb0]
10070b290:     	cbz	x8, 0x10070b340 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2840>
10070b294:     	ldr	x9, [x8, #0x18]
10070b298:     	ldr	x10, [sp, #0xd8]
10070b29c:     	cmp	x9, x10
10070b2a0:     	b.ne	0x10070b340 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2840>
10070b2a4:     	ldr	w8, [x8, #0x24]
10070b2a8:     	ldr	x9, [sp, #0xd8]
10070b2ac:     	str	w8, [x9, #0x28]
10070b2b0:     	b	0x10070b340 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2840>
10070b2b4:     	ldr	x9, [sp, #0x138]
10070b2b8:     	ldr	q0, [x9, #0x60]
10070b2bc:     	stur	q0, [x29, #-0xc0]
10070b2c0:     	ldr	x8, [x9, #0x70]
10070b2c4:     	stur	x8, [x29, #-0xb0]
10070b2c8:     	stp	xzr, xzr, [x9, #0x68]
10070b2cc:     	str	xzr, [x9, #0x60]
10070b2d0:     	ldur	q0, [x29, #-0xc0]
10070b2d4:     	str	q0, [sp, #0x1d0]
10070b2d8:     	ldur	x8, [x29, #-0xb0]
10070b2dc:     	str	x8, [sp, #0x1e0]
10070b2e0:     	stp	xzr, xzr, [x29, #-0xb8]
10070b2e4:     	stur	xzr, [x29, #-0xc0]
10070b2e8:     	ldr	x8, [x21]
10070b2ec:     	subs	x8, x8, #0x1
10070b2f0:     	str	x8, [x21]
10070b2f4:     	b.ne	0x10070b308 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2808>
10070b2f8:     	ldr	x8, [x21, #0x8]
10070b2fc:     	ldr	x8, [x8, #0x30]
10070b300:     	mov	x0, x21
10070b304:     	blr	x8
10070b308:     	ldr	q0, [sp, #0x1d0]
10070b30c:     	stur	q0, [x29, #-0xc0]
10070b310:     	ldr	x8, [sp, #0x1e0]
10070b314:     	stur	x8, [x29, #-0xb0]
10070b318:     	mov	w21, #0x59              ; =89
10070b31c:     	b	0x10070affc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x24fc>
10070b320:     	ldr	x9, [sp, #0x138]
10070b324:     	ldr	q0, [x9, #0x60]
10070b328:     	stur	q0, [x29, #-0xc0]
10070b32c:     	ldr	x8, [x9, #0x70]
10070b330:     	stur	x8, [x29, #-0xb0]
10070b334:     	stp	xzr, xzr, [x9, #0x68]
10070b338:     	str	xzr, [x9, #0x60]
10070b33c:     	mov	w21, #0x5e              ; =94
10070b340:     	ldur	q0, [x29, #-0xc0]
10070b344:     	str	q0, [sp, #0x170]
10070b348:     	ldur	x8, [x29, #-0xb0]
10070b34c:     	str	x8, [sp, #0x180]
10070b350:     	stp	xzr, xzr, [x29, #-0xb8]
10070b354:     	stur	xzr, [x29, #-0xc0]
10070b358:     	ldr	x8, [sp, #0x138]
10070b35c:     	ldr	x0, [x8, #0x140]
10070b360:     	str	x27, [x8, #0x140]
10070b364:     	cbz	x0, 0x10070b384 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2884>
10070b368:     	ldr	x8, [x0]
10070b36c:     	subs	x8, x8, #0x1
10070b370:     	str	x8, [x0]
10070b374:     	b.ne	0x10070b384 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2884>
10070b378:     	ldr	x8, [x0, #0x8]
10070b37c:     	ldr	x8, [x8, #0x30]
10070b380:     	blr	x8
10070b384:     	ldr	q0, [sp, #0x170]
10070b388:     	stur	q0, [x29, #-0xc0]
10070b38c:     	ldr	x8, [sp, #0x180]
10070b390:     	stur	x8, [x29, #-0xb0]
10070b394:     	ldp	x9, x11, [sp, #0xe0]
10070b398:     	ldp	x10, x15, [sp, #0xf8]
10070b39c:     	ldp	x19, x0, [sp, #0xd0]
10070b3a0:     	mov	x12, x24
10070b3a4:     	ldp	x13, x24, [sp, #0x108]
10070b3a8:     	mov	x14, x23
10070b3ac:     	mov	x16, x26
10070b3b0:     	mov	x1, x21
10070b3b4:     	b	0x1007093c8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x8c8>
10070b3b8:     	mov	x26, #0x0               ; =0
10070b3bc:     	mov	x23, #0x0               ; =0
10070b3c0:     	mov	x24, #0x0               ; =0
10070b3c4:     	stp	xzr, xzr, [sp, #0x108]
10070b3c8:     	ldr	x9, [sp, #0x138]
10070b3cc:     	ldr	q0, [x9, #0x60]
10070b3d0:     	stur	q0, [x29, #-0xc0]
10070b3d4:     	ldr	x8, [x9, #0x70]
10070b3d8:     	stur	x8, [x29, #-0xb0]
10070b3dc:     	stp	xzr, xzr, [x9, #0x68]
10070b3e0:     	str	xzr, [x9, #0x60]
10070b3e4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070b3e8:     	ldr	x8, [x8, #0x388]
10070b3ec:     	str	x8, [sp, #0x100]
10070b3f0:     	mov	w19, #0x3c              ; =60
10070b3f4:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070b3f8:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070b3fc:     	ldr	x21, [x21, #0x388]
10070b400:     	ldr	x8, [sp, #0x118]
10070b404:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070b408:     	ldr	x9, [x9, #0x388]
10070b40c:     	cmp	x8, x9
10070b410:     	b.eq	0x10070b4a0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x29a0>
10070b414:     	bl	0x1007073e0 <_module_var_accessor_backend$services$canvas_collaboration$network$require>
10070b418:     	cbz	x0, 0x10070c470 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3970>
10070b41c:     	mov	x22, x0
10070b420:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070b424:     	ldr	x1, [x1, #0x48]
10070b428:     	ldr	x0, [sp, #0x118]
10070b42c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10070b430:     	cmn	w0, #0x1
10070b434:     	b.eq	0x10070b99c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2e9c>
10070b438:     	cmp	w0, #0x0
10070b43c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070b440:     	ldr	x8, [x8, #0x380]
10070b444:     	csel	x23, x8, x19, eq
10070b448:     	mov	x0, x23
10070b44c:     	bl	0x100707628 <_CHECK_IF_TRUE>
10070b450:     	cmp	w0, #0x1
10070b454:     	b.eq	0x10070b7e4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2ce4>
10070b458:     	cmn	w0, #0x1
10070b45c:     	b.eq	0x10070b99c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2e9c>
10070b460:     	b	0x10070b838 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2d38>
10070b464:     	mov	x26, #0x0               ; =0
10070b468:     	mov	x23, #0x0               ; =0
10070b46c:     	mov	x24, #0x0               ; =0
10070b470:     	stp	xzr, xzr, [sp, #0x108]
10070b474:     	str	xzr, [sp, #0x100]
10070b478:     	mov	x25, #0x0               ; =0
10070b47c:     	ldr	x9, [sp, #0x138]
10070b480:     	ldr	q0, [x9, #0x60]
10070b484:     	stur	q0, [x29, #-0xc0]
10070b488:     	ldr	x8, [x9, #0x70]
10070b48c:     	stur	x8, [x29, #-0xb0]
10070b490:     	stp	xzr, xzr, [x9, #0x68]
10070b494:     	str	xzr, [x9, #0x60]
10070b498:     	mov	w19, #0x36              ; =54
10070b49c:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070b4a0:     	str	x21, [sp, #0x100]
10070b4a4:     	ldr	x0, [sp, #0x128]
10070b4a8:     	bl	0x100707628 <_CHECK_IF_TRUE>
10070b4ac:     	cbz	w0, 0x10070b550 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2a50>
10070b4b0:     	cmn	w0, #0x1
10070b4b4:     	b.ne	0x10070b504 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2a04>
10070b4b8:     	mov	x26, #0x0               ; =0
10070b4bc:     	mov	x23, #0x0               ; =0
10070b4c0:     	mov	x24, #0x0               ; =0
10070b4c4:     	stp	xzr, xzr, [sp, #0x108]
10070b4c8:     	ldr	x9, [sp, #0x138]
10070b4cc:     	ldr	q0, [x9, #0x60]
10070b4d0:     	stur	q0, [x29, #-0xc0]
10070b4d4:     	ldr	x8, [x9, #0x70]
10070b4d8:     	stur	x8, [x29, #-0xb0]
10070b4dc:     	stp	xzr, xzr, [x9, #0x68]
10070b4e0:     	str	xzr, [x9, #0x60]
10070b4e4:     	mov	w19, #0x44              ; =68
10070b4e8:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070b4ec:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b4f0:     	ldr	x2, [x8, #0x1e8]
10070b4f4:     	sub	x1, x29, #0xc0
10070b4f8:     	ldr	x0, [sp, #0x138]
10070b4fc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070b500:     	b	0x10070a05c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x155c>
10070b504:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b508:     	ldr	x0, [x8, #0x340]
10070b50c:     	ldr	x1, [sp, #0x128]
10070b510:     	bl	0x102423708 <_BINARY_OPERATION_ADD_OBJECT_UNICODE_OBJECT>
10070b514:     	cbz	x0, 0x10070ba74 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2f74>
10070b518:     	mov	x21, x0
10070b51c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b520:     	ldr	x1, [x8, #0x348]
10070b524:     	mov	x0, x25
10070b528:     	mov	x2, x21
10070b52c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10070b530:     	ldr	x8, [x21]
10070b534:     	subs	x8, x8, #0x1
10070b538:     	str	x8, [x21]
10070b53c:     	b.ne	0x10070b550 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2a50>
10070b540:     	ldr	x8, [x21, #0x8]
10070b544:     	ldr	x8, [x8, #0x30]
10070b548:     	mov	x0, x21
10070b54c:     	blr	x8
10070b550:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b554:     	ldr	x2, [x8, #0x350]
10070b558:     	ldr	x0, [sp, #0x138]
10070b55c:     	mov	x1, x20
10070b560:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070b564:     	cbz	x0, 0x10070b7b0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2cb0>
10070b568:     	mov	x21, x0
10070b56c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b570:     	add	x8, x8, #0x358
10070b574:     	add	x9, x8, #0x8
10070b578:     	ldr	x10, [sp, #0x120]
10070b57c:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070b580:     	ldr	x11, [x11, #0x388]
10070b584:     	cmp	x10, x11
10070b588:     	csel	x8, x9, x8, eq
10070b58c:     	ldr	x11, [x8]
10070b590:     	mov	w9, #0x46               ; =70
10070b594:     	ldr	x10, [sp, #0xd8]
10070b598:     	str	w9, [x10, #0x28]
10070b59c:     	ldp	x0, x8, [sp, #0x138]
10070b5a0:     	stp	x11, x8, [x29, #-0xa0]
10070b5a4:     	ldr	x8, [sp, #0x100]
10070b5a8:     	stp	x8, x25, [x29, #-0x90]
10070b5ac:     	sub	x2, x29, #0xa0
10070b5b0:     	mov	x1, x21
10070b5b4:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10070b5b8:     	mov	x22, x0
10070b5bc:     	ldr	x8, [x21]
10070b5c0:     	subs	x8, x8, #0x1
10070b5c4:     	str	x8, [x21]
10070b5c8:     	b.ne	0x10070b5dc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2adc>
10070b5cc:     	ldr	x8, [x21, #0x8]
10070b5d0:     	ldr	x8, [x8, #0x30]
10070b5d4:     	mov	x0, x21
10070b5d8:     	blr	x8
10070b5dc:     	cbz	x22, 0x10070b7b0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2cb0>
10070b5e0:     	ldr	x8, [x22]
10070b5e4:     	subs	x8, x8, #0x1
10070b5e8:     	str	x8, [x22]
10070b5ec:     	b.ne	0x10070b600 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2b00>
10070b5f0:     	ldr	x8, [x22, #0x8]
10070b5f4:     	ldr	x8, [x8, #0x30]
10070b5f8:     	mov	x0, x22
10070b5fc:     	blr	x8
10070b600:     	mov	w8, #0x47               ; =71
10070b604:     	ldr	x9, [sp, #0xd8]
10070b608:     	str	w8, [x9, #0x28]
10070b60c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b610:     	ldr	x2, [x8, #0x370]
10070b614:     	ldr	x0, [sp, #0x138]
10070b618:     	mov	x1, x20
10070b61c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10070b620:     	str	x0, [sp, #0x108]
10070b624:     	cbz	x0, 0x10070bac8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2fc8>
10070b628:     	mov	w8, #0x48               ; =72
10070b62c:     	ldr	x9, [sp, #0xd8]
10070b630:     	str	w8, [x9, #0x28]
10070b634:     	ldr	x2, [x27, #0x190]
10070b638:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b63c:     	mov	x26, x8
10070b640:     	ldr	x8, [x8, #0x378]
10070b644:     	ldr	x3, [x8, #0x18]
10070b648:     	ldr	x0, [sp, #0x138]
10070b64c:     	ldr	x1, [sp, #0x108]
10070b650:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10070b654:     	str	x0, [sp, #0x110]
10070b658:     	cbz	x0, 0x10070bb34 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3034>
10070b65c:     	bl	0x1007073e0 <_module_var_accessor_backend$services$canvas_collaboration$network$require>
10070b660:     	cbz	x0, 0x10070cb58 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4058>
10070b664:     	mov	x21, x0
10070b668:     	ldr	x0, [sp, #0x138]
10070b66c:     	ldr	x1, [sp, #0x110]
10070b670:     	bl	0x10256fa2c <_BUILTIN_LEN>
10070b674:     	mov	x23, x0
10070b678:     	cbz	x0, 0x10070bb68 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3068>
10070b67c:     	mov	x0, x23
10070b680:     	mov	w1, #0x1400000          ; =20971520
10070b684:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
10070b688:     	mov	x22, x0
10070b68c:     	ldr	x8, [x23]
10070b690:     	subs	x8, x8, #0x1
10070b694:     	str	x8, [x23]
10070b698:     	b.ne	0x10070b6ac <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2bac>
10070b69c:     	ldr	x8, [x23, #0x8]
10070b6a0:     	ldr	x8, [x8, #0x30]
10070b6a4:     	mov	x0, x23
10070b6a8:     	blr	x8
10070b6ac:     	cmp	w22, #0x0
10070b6b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070b6b4:     	ldr	x8, [x8, #0x380]
10070b6b8:     	csel	x8, x19, x8, ne
10070b6bc:     	mov	w9, #0x49               ; =73
10070b6c0:     	ldr	x10, [sp, #0xd8]
10070b6c4:     	str	w9, [x10, #0x28]
10070b6c8:     	stur	x8, [x29, #-0xa0]
10070b6cc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b6d0:     	add	x8, x8, #0x380
10070b6d4:     	ldr	q0, [x8]
10070b6d8:     	sub	x8, x29, #0xa0
10070b6dc:     	stur	q0, [x8, #0x8]
10070b6e0:     	sub	x2, x29, #0xa0
10070b6e4:     	ldr	x0, [sp, #0x138]
10070b6e8:     	mov	x1, x21
10070b6ec:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10070b6f0:     	cbz	x0, 0x10070bbb0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x30b0>
10070b6f4:     	ldr	x8, [x0]
10070b6f8:     	subs	x8, x8, #0x1
10070b6fc:     	str	x8, [x0]
10070b700:     	b.ne	0x10070b710 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2c10>
10070b704:     	ldr	x8, [x0, #0x8]
10070b708:     	ldr	x8, [x8, #0x30]
10070b70c:     	blr	x8
10070b710:     	mov	w8, #0x4a               ; =74
10070b714:     	ldr	x9, [sp, #0xd8]
10070b718:     	str	w8, [x9, #0x28]
10070b71c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b720:     	add	x8, x8, #0x390
10070b724:     	ldp	x2, x8, [x8]
10070b728:     	ldr	x3, [x8, #0x18]
10070b72c:     	ldr	x0, [sp, #0x138]
10070b730:     	ldr	x1, [sp, #0x108]
10070b734:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10070b738:     	cbz	x0, 0x10070b780 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2c80>
10070b73c:     	mov	x21, x0
10070b740:     	adrp	x22, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b744:     	ldr	x1, [x22, #0x3a0]
10070b748:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10070b74c:     	mov	x23, x0
10070b750:     	ldr	x8, [x21]
10070b754:     	subs	x8, x8, #0x1
10070b758:     	str	x8, [x21]
10070b75c:     	b.ne	0x10070b770 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2c70>
10070b760:     	ldr	x8, [x21, #0x8]
10070b764:     	ldr	x8, [x8, #0x30]
10070b768:     	mov	x0, x21
10070b76c:     	blr	x8
10070b770:     	cmp	w23, #0x1
10070b774:     	b.eq	0x10070bc30 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3130>
10070b778:     	cmn	w23, #0x1
10070b77c:     	b.ne	0x10070bf1c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x341c>
10070b780:     	mov	x26, #0x0               ; =0
10070b784:     	mov	x23, #0x0               ; =0
10070b788:     	mov	x24, #0x0               ; =0
10070b78c:     	ldr	x9, [sp, #0x138]
10070b790:     	ldr	q0, [x9, #0x60]
10070b794:     	stur	q0, [x29, #-0xc0]
10070b798:     	ldr	x8, [x9, #0x70]
10070b79c:     	stur	x8, [x29, #-0xb0]
10070b7a0:     	stp	xzr, xzr, [x9, #0x68]
10070b7a4:     	str	xzr, [x9, #0x60]
10070b7a8:     	mov	w19, #0x4a              ; =74
10070b7ac:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070b7b0:     	mov	x26, #0x0               ; =0
10070b7b4:     	mov	x23, #0x0               ; =0
10070b7b8:     	mov	x24, #0x0               ; =0
10070b7bc:     	stp	xzr, xzr, [sp, #0x108]
10070b7c0:     	ldr	x9, [sp, #0x138]
10070b7c4:     	ldr	q0, [x9, #0x60]
10070b7c8:     	stur	q0, [x29, #-0xc0]
10070b7cc:     	ldr	x8, [x9, #0x70]
10070b7d0:     	stur	x8, [x29, #-0xb0]
10070b7d4:     	stp	xzr, xzr, [x9, #0x68]
10070b7d8:     	str	xzr, [x9, #0x60]
10070b7dc:     	mov	w19, #0x46              ; =70
10070b7e0:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070b7e4:     	ldr	x0, [sp, #0x138]
10070b7e8:     	ldr	x1, [sp, #0x118]
10070b7ec:     	bl	0x10256fa2c <_BUILTIN_LEN>
10070b7f0:     	mov	x23, x0
10070b7f4:     	cbz	x0, 0x10070bab0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2fb0>
10070b7f8:     	mov	x0, x23
10070b7fc:     	mov	w1, #0x100000           ; =1048576
10070b800:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
10070b804:     	mov	x24, x0
10070b808:     	ldr	x8, [x23]
10070b80c:     	subs	x8, x8, #0x1
10070b810:     	str	x8, [x23]
10070b814:     	b.ne	0x10070b828 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2d28>
10070b818:     	ldr	x8, [x23, #0x8]
10070b81c:     	ldr	x8, [x8, #0x30]
10070b820:     	mov	x0, x23
10070b824:     	blr	x8
10070b828:     	cmp	w24, #0x0
10070b82c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070b830:     	ldr	x8, [x8, #0x380]
10070b834:     	csel	x23, x19, x8, ne
10070b838:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b83c:     	add	x8, x8, #0x2f0
10070b840:     	ldr	x9, [x8]
10070b844:     	ldr	x10, [x8, #0x28]
10070b848:     	ldr	x8, [x8, #0x10]
10070b84c:     	mov	w11, #0x40              ; =64
10070b850:     	ldr	x12, [sp, #0xd8]
10070b854:     	str	w11, [x12, #0x28]
10070b858:     	stp	x23, x9, [x29, #-0xa0]
10070b85c:     	stp	x10, x8, [x29, #-0x90]
10070b860:     	sub	x2, x29, #0xa0
10070b864:     	ldr	x0, [sp, #0x138]
10070b868:     	mov	x1, x22
10070b86c:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10070b870:     	cbz	x0, 0x10070b99c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2e9c>
10070b874:     	ldr	x8, [x0]
10070b878:     	subs	x8, x8, #0x1
10070b87c:     	str	x8, [x0]
10070b880:     	b.ne	0x10070b890 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2d90>
10070b884:     	ldr	x8, [x0, #0x8]
10070b888:     	ldr	x8, [x8, #0x30]
10070b88c:     	blr	x8
10070b890:     	bl	0x10070dad0 <_module_var_accessor_backend$services$canvas_collaboration$network$json>
10070b894:     	cbz	x0, 0x10070c614 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3b14>
10070b898:     	mov	x1, x0
10070b89c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b8a0:     	ldr	x2, [x8, #0x2c8]
10070b8a4:     	ldr	x0, [sp, #0x138]
10070b8a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070b8ac:     	mov	x23, x0
10070b8b0:     	cbz	x0, 0x10070baa8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2fa8>
10070b8b4:     	mov	w8, #0x41               ; =65
10070b8b8:     	ldr	x9, [sp, #0xd8]
10070b8bc:     	str	w8, [x9, #0x28]
10070b8c0:     	ldr	x8, [sp, #0x120]
10070b8c4:     	stur	x8, [x29, #-0xa0]
10070b8c8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b8cc:     	add	x8, x8, #0x320
10070b8d0:     	ldp	x9, x4, [x8]
10070b8d4:     	sub	x2, x29, #0xa0
10070b8d8:     	add	x3, x9, #0x18
10070b8dc:     	ldr	x0, [sp, #0x138]
10070b8e0:     	mov	x1, x23
10070b8e4:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
10070b8e8:     	mov	x22, x0
10070b8ec:     	ldr	x8, [x23]
10070b8f0:     	subs	x8, x8, #0x1
10070b8f4:     	str	x8, [x23]
10070b8f8:     	b.ne	0x10070b90c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2e0c>
10070b8fc:     	ldr	x8, [x23, #0x8]
10070b900:     	ldr	x8, [x8, #0x30]
10070b904:     	mov	x0, x23
10070b908:     	blr	x8
10070b90c:     	cbz	x22, 0x10070bafc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2ffc>
10070b910:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b914:     	ldr	x1, [x8, #0x330]
10070b918:     	mov	x0, x25
10070b91c:     	mov	x2, x22
10070b920:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10070b924:     	ldr	x8, [x22]
10070b928:     	subs	x8, x8, #0x1
10070b92c:     	str	x8, [x22]
10070b930:     	b.ne	0x10070b944 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2e44>
10070b934:     	ldr	x8, [x22, #0x8]
10070b938:     	ldr	x8, [x8, #0x30]
10070b93c:     	mov	x0, x22
10070b940:     	blr	x8
10070b944:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b948:     	add	x8, x8, #0x310
10070b94c:     	ldr	x2, [x8, #0x28]
10070b950:     	ldr	x1, [x8]
10070b954:     	mov	x0, x25
10070b958:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10070b95c:     	ldr	x9, [sp, #0x118]
10070b960:     	ldr	x8, [x9]
10070b964:     	add	x8, x8, #0x1
10070b968:     	str	x8, [x9]
10070b96c:     	ldr	x8, [x21]
10070b970:     	str	x9, [sp, #0x100]
10070b974:     	subs	x8, x8, #0x1
10070b978:     	str	x8, [x21]
10070b97c:     	b.ne	0x10070b4a4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x29a4>
10070b980:     	ldr	x8, [x21, #0x8]
10070b984:     	ldr	x8, [x8, #0x30]
10070b988:     	mov	x0, x21
10070b98c:     	blr	x8
10070b990:     	ldr	x8, [sp, #0x118]
10070b994:     	str	x8, [sp, #0x100]
10070b998:     	b	0x10070b4a4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x29a4>
10070b99c:     	mov	x26, #0x0               ; =0
10070b9a0:     	mov	x23, #0x0               ; =0
10070b9a4:     	mov	x24, #0x0               ; =0
10070b9a8:     	stp	xzr, xzr, [sp, #0x108]
10070b9ac:     	ldr	x9, [sp, #0x138]
10070b9b0:     	ldr	q0, [x9, #0x60]
10070b9b4:     	stur	q0, [x29, #-0xc0]
10070b9b8:     	ldr	x8, [x9, #0x70]
10070b9bc:     	stur	x8, [x29, #-0xb0]
10070b9c0:     	stp	xzr, xzr, [x9, #0x68]
10070b9c4:     	str	xzr, [x9, #0x60]
10070b9c8:     	mov	w19, #0x40              ; =64
10070b9cc:     	str	x21, [sp, #0x100]
10070b9d0:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070b9d4:     	mov	x26, #0x0               ; =0
10070b9d8:     	b	0x10070ba44 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2f44>
10070b9dc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070b9e0:     	ldr	x2, [x8, #0x208]
10070b9e4:     	sub	x1, x29, #0xc0
10070b9e8:     	ldr	x0, [sp, #0x138]
10070b9ec:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070b9f0:     	ldr	x8, [x19]
10070b9f4:     	subs	x8, x8, #0x1
10070b9f8:     	str	x8, [x19]
10070b9fc:     	b.ne	0x10070aff8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x24f8>
10070ba00:     	b	0x10070afe8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x24e8>
10070ba04:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070ba08:     	ldr	x2, [x8, #0x208]
10070ba0c:     	sub	x1, x29, #0xc0
10070ba10:     	ldr	x0, [sp, #0x138]
10070ba14:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070ba18:     	mov	x16, #0x0               ; =0
10070ba1c:     	mov	x14, #0x0               ; =0
10070ba20:     	mov	x12, #0x0               ; =0
10070ba24:     	mov	x24, #0x0               ; =0
10070ba28:     	mov	x13, #0x0               ; =0
10070ba2c:     	mov	x15, #0x0               ; =0
10070ba30:     	mov	x25, #0x0               ; =0
10070ba34:     	mov	x19, #0x0               ; =0
10070ba38:     	b	0x10070a2c0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x17c0>
10070ba3c:     	mov	x26, #0x0               ; =0
10070ba40:     	mov	x23, #0x0               ; =0
10070ba44:     	mov	x24, #0x0               ; =0
10070ba48:     	stp	xzr, xzr, [sp, #0x108]
10070ba4c:     	ldr	x9, [sp, #0x138]
10070ba50:     	ldr	q0, [x9, #0x60]
10070ba54:     	stur	q0, [x29, #-0xc0]
10070ba58:     	ldr	x8, [x9, #0x70]
10070ba5c:     	stur	x8, [x29, #-0xb0]
10070ba60:     	stp	xzr, xzr, [x9, #0x68]
10070ba64:     	str	xzr, [x9, #0x60]
10070ba68:     	mov	w19, #0x3d              ; =61
10070ba6c:     	str	x21, [sp, #0x100]
10070ba70:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070ba74:     	mov	x26, #0x0               ; =0
10070ba78:     	mov	x23, #0x0               ; =0
10070ba7c:     	mov	x24, #0x0               ; =0
10070ba80:     	stp	xzr, xzr, [sp, #0x108]
10070ba84:     	ldr	x9, [sp, #0x138]
10070ba88:     	ldr	q0, [x9, #0x60]
10070ba8c:     	stur	q0, [x29, #-0xc0]
10070ba90:     	ldr	x8, [x9, #0x70]
10070ba94:     	stur	x8, [x29, #-0xb0]
10070ba98:     	stp	xzr, xzr, [x9, #0x68]
10070ba9c:     	str	xzr, [x9, #0x60]
10070baa0:     	mov	w19, #0x45              ; =69
10070baa4:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070baa8:     	mov	x26, #0x0               ; =0
10070baac:     	b	0x10070bb04 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3004>
10070bab0:     	mov	x26, #0x0               ; =0
10070bab4:     	b	0x10070b9a4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2ea4>
10070bab8:     	mov	w21, #0x32              ; =50
10070babc:     	ldur	x8, [x29, #-0xb0]
10070bac0:     	cbnz	x8, 0x10070b294 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2794>
10070bac4:     	b	0x10070b340 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2840>
10070bac8:     	mov	x26, #0x0               ; =0
10070bacc:     	mov	x23, #0x0               ; =0
10070bad0:     	mov	x24, #0x0               ; =0
10070bad4:     	stp	xzr, xzr, [sp, #0x108]
10070bad8:     	ldr	x9, [sp, #0x138]
10070badc:     	ldr	q0, [x9, #0x60]
10070bae0:     	stur	q0, [x29, #-0xc0]
10070bae4:     	ldr	x8, [x9, #0x70]
10070bae8:     	stur	x8, [x29, #-0xb0]
10070baec:     	stp	xzr, xzr, [x9, #0x68]
10070baf0:     	str	xzr, [x9, #0x60]
10070baf4:     	mov	w19, #0x47              ; =71
10070baf8:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070bafc:     	mov	x26, #0x0               ; =0
10070bb00:     	mov	x23, #0x0               ; =0
10070bb04:     	mov	x24, #0x0               ; =0
10070bb08:     	stp	xzr, xzr, [sp, #0x108]
10070bb0c:     	ldr	x9, [sp, #0x138]
10070bb10:     	ldr	q0, [x9, #0x60]
10070bb14:     	stur	q0, [x29, #-0xc0]
10070bb18:     	ldr	x8, [x9, #0x70]
10070bb1c:     	stur	x8, [x29, #-0xb0]
10070bb20:     	stp	xzr, xzr, [x9, #0x68]
10070bb24:     	str	xzr, [x9, #0x60]
10070bb28:     	mov	w19, #0x41              ; =65
10070bb2c:     	str	x21, [sp, #0x100]
10070bb30:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070bb34:     	mov	x26, #0x0               ; =0
10070bb38:     	mov	x23, #0x0               ; =0
10070bb3c:     	mov	x24, #0x0               ; =0
10070bb40:     	str	xzr, [sp, #0x110]
10070bb44:     	ldr	x9, [sp, #0x138]
10070bb48:     	ldr	q0, [x9, #0x60]
10070bb4c:     	stur	q0, [x29, #-0xc0]
10070bb50:     	ldr	x8, [x9, #0x70]
10070bb54:     	stur	x8, [x29, #-0xb0]
10070bb58:     	stp	xzr, xzr, [x9, #0x68]
10070bb5c:     	str	xzr, [x9, #0x60]
10070bb60:     	mov	w19, #0x48              ; =72
10070bb64:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070bb68:     	mov	x26, #0x0               ; =0
10070bb6c:     	b	0x10070bbb8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x30b8>
10070bb70:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070bb74:     	ldr	x2, [x8, #0x238]
10070bb78:     	sub	x1, x29, #0xc0
10070bb7c:     	ldr	x0, [sp, #0x138]
10070bb80:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070bb84:     	b	0x10070aa90 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x1f90>
10070bb88:     	mov	w21, #0x32              ; =50
10070bb8c:     	ldur	x8, [x29, #-0xb0]
10070bb90:     	cbnz	x8, 0x10070b1b4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x26b4>
10070bb94:     	b	0x10070affc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x24fc>
10070bb98:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070bb9c:     	ldr	x2, [x8, #0x80]
10070bba0:     	sub	x1, x29, #0xc0
10070bba4:     	ldr	x0, [sp, #0x138]
10070bba8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070bbac:     	b	0x10070b2d0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x27d0>
10070bbb0:     	mov	x26, #0x0               ; =0
10070bbb4:     	mov	x23, #0x0               ; =0
10070bbb8:     	mov	x24, #0x0               ; =0
10070bbbc:     	ldr	x9, [sp, #0x138]
10070bbc0:     	ldr	q0, [x9, #0x60]
10070bbc4:     	stur	q0, [x29, #-0xc0]
10070bbc8:     	ldr	x8, [x9, #0x70]
10070bbcc:     	stur	x8, [x29, #-0xb0]
10070bbd0:     	stp	xzr, xzr, [x9, #0x68]
10070bbd4:     	str	xzr, [x9, #0x60]
10070bbd8:     	mov	w19, #0x49              ; =73
10070bbdc:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070bbe0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070bbe4:     	ldr	x2, [x8, #0x2a0]
10070bbe8:     	sub	x1, x29, #0xc0
10070bbec:     	ldr	x0, [sp, #0x138]
10070bbf0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070bbf4:     	ldr	x8, [x21]
10070bbf8:     	subs	x8, x8, #0x1
10070bbfc:     	str	x8, [x21]
10070bc00:     	b.ne	0x10070ac10 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2110>
10070bc04:     	b	0x10070aba4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x20a4>
10070bc08:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070bc0c:     	ldr	x2, [x8, #0x2a0]
10070bc10:     	sub	x1, x29, #0xc0
10070bc14:     	ldr	x0, [sp, #0x138]
10070bc18:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070bc1c:     	ldr	x8, [x21]
10070bc20:     	subs	x8, x8, #0x1
10070bc24:     	str	x8, [x21]
10070bc28:     	b.ne	0x10070abf0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x20f0>
10070bc2c:     	b	0x10070abe0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x20e0>
10070bc30:     	bl	0x1024111e0 <_IMPORT_HARD_IO>
10070bc34:     	ldr	x8, [x0]
10070bc38:     	add	x8, x8, #0x1
10070bc3c:     	mov	x24, x0
10070bc40:     	str	x8, [x0]
10070bc44:     	bl	0x10070dbf4 <_module_var_accessor_backend$services$canvas_collaboration$network$gzip>
10070bc48:     	cbz	x0, 0x10070cc7c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x417c>
10070bc4c:     	mov	x1, x0
10070bc50:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070bc54:     	ldr	x2, [x8, #0x3a8]
10070bc58:     	ldr	x0, [sp, #0x138]
10070bc5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070bc60:     	cbz	x0, 0x10070c420 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3920>
10070bc64:     	mov	x23, x0
10070bc68:     	bl	0x1024111e0 <_IMPORT_HARD_IO>
10070bc6c:     	mov	x1, x0
10070bc70:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070bc74:     	ldr	x2, [x8, #0x3b0]
10070bc78:     	ldr	x22, [sp, #0x138]
10070bc7c:     	mov	x0, x22
10070bc80:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070bc84:     	mov	x21, x0
10070bc88:     	mov	w8, #0x4c               ; =76
10070bc8c:     	ldr	x9, [sp, #0xd8]
10070bc90:     	str	w8, [x9, #0x28]
10070bc94:     	mov	x0, x22
10070bc98:     	mov	x1, x21
10070bc9c:     	ldr	x2, [sp, #0x110]
10070bca0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10070bca4:     	mov	x22, x0
10070bca8:     	ldr	x8, [x21]
10070bcac:     	subs	x8, x8, #0x1
10070bcb0:     	str	x8, [x21]
10070bcb4:     	b.ne	0x10070bcc8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x31c8>
10070bcb8:     	ldr	x8, [x21, #0x8]
10070bcbc:     	ldr	x8, [x8, #0x30]
10070bcc0:     	mov	x0, x21
10070bcc4:     	blr	x8
10070bcc8:     	cbz	x22, 0x10070c27c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x377c>
10070bccc:     	mov	w8, #0x4c               ; =76
10070bcd0:     	ldr	x9, [sp, #0xd8]
10070bcd4:     	str	w8, [x9, #0x28]
10070bcd8:     	stur	x22, [x29, #-0xa0]
10070bcdc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070bce0:     	ldr	x3, [x8, #0x3b8]
10070bce4:     	sub	x2, x29, #0xa0
10070bce8:     	ldr	x0, [sp, #0x138]
10070bcec:     	mov	x1, x23
10070bcf0:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
10070bcf4:     	str	x0, [sp, #0xc0]
10070bcf8:     	ldr	x8, [x23]
10070bcfc:     	subs	x8, x8, #0x1
10070bd00:     	str	x8, [x23]
10070bd04:     	b.eq	0x10070c3e8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x38e8>
10070bd08:     	ldr	x8, [x22]
10070bd0c:     	subs	x8, x8, #0x1
10070bd10:     	str	x8, [x22]
10070bd14:     	b.eq	0x10070c408 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3908>
10070bd18:     	ldr	x8, [sp, #0xc0]
10070bd1c:     	cbz	x8, 0x10070c420 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3920>
10070bd20:     	ldr	x2, [x27, #0xb0]
10070bd24:     	ldr	x0, [sp, #0x138]
10070bd28:     	ldr	x1, [sp, #0xc0]
10070bd2c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10070bd30:     	mov	x21, x0
10070bd34:     	cbz	x0, 0x10070c4a4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x39a4>
10070bd38:     	mov	w8, #0x4c               ; =76
10070bd3c:     	ldr	x9, [sp, #0xd8]
10070bd40:     	str	w8, [x9, #0x28]
10070bd44:     	ldr	x0, [sp, #0x138]
10070bd48:     	mov	x1, x21
10070bd4c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10070bd50:     	mov	x23, x0
10070bd54:     	ldr	x8, [x21]
10070bd58:     	subs	x8, x8, #0x1
10070bd5c:     	str	x8, [x21]
10070bd60:     	b.ne	0x10070bd74 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3274>
10070bd64:     	ldr	x8, [x21, #0x8]
10070bd68:     	ldr	x8, [x8, #0x30]
10070bd6c:     	mov	x0, x21
10070bd70:     	blr	x8
10070bd74:     	cbz	x23, 0x10070c498 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3998>
10070bd78:     	ldr	x2, [x27, #0xb8]
10070bd7c:     	ldr	x0, [sp, #0x138]
10070bd80:     	ldr	x1, [sp, #0xc0]
10070bd84:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10070bd88:     	str	x0, [sp, #0xb8]
10070bd8c:     	cbz	x0, 0x10070c498 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3998>
10070bd90:     	mov	x1, x23
10070bd94:     	ldr	x8, [x23]
10070bd98:     	add	x8, x8, #0x1
10070bd9c:     	str	x8, [x23]
10070bda0:     	mov	w8, #0x4d               ; =77
10070bda4:     	ldr	x9, [sp, #0xd8]
10070bda8:     	str	w8, [x9, #0x28]
10070bdac:     	ldr	x2, [x27, #0x190]
10070bdb0:     	ldr	x8, [x26, #0x378]
10070bdb4:     	ldr	x3, [x8, #0x18]
10070bdb8:     	ldr	x0, [sp, #0x138]
10070bdbc:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10070bdc0:     	cbz	x0, 0x10070c63c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3b3c>
10070bdc4:     	mov	x22, x0
10070bdc8:     	ldr	x9, [sp, #0x110]
10070bdcc:     	ldr	x8, [x9]
10070bdd0:     	subs	x8, x8, #0x1
10070bdd4:     	str	x8, [x9]
10070bdd8:     	b.ne	0x10070bdec <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x32ec>
10070bddc:     	ldr	x0, [sp, #0x110]
10070bde0:     	ldr	x8, [x0, #0x8]
10070bde4:     	ldr	x8, [x8, #0x30]
10070bde8:     	blr	x8
10070bdec:     	mov	w8, #0x4c               ; =76
10070bdf0:     	ldr	x9, [sp, #0xd8]
10070bdf4:     	str	w8, [x9, #0x28]
10070bdf8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070bdfc:     	ldr	x2, [x8, #0x3c0]
10070be00:     	ldr	x0, [sp, #0x138]
10070be04:     	ldr	x1, [sp, #0xb8]
10070be08:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10070be0c:     	cbz	x0, 0x10070c7d8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3cd8>
10070be10:     	ldr	x8, [x0]
10070be14:     	str	x22, [sp, #0x110]
10070be18:     	subs	x8, x8, #0x1
10070be1c:     	str	x8, [x0]
10070be20:     	b.ne	0x10070be30 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3330>
10070be24:     	ldr	x8, [x0, #0x8]
10070be28:     	ldr	x8, [x8, #0x30]
10070be2c:     	blr	x8
10070be30:     	ldr	x9, [sp, #0xc0]
10070be34:     	ldr	x8, [x9]
10070be38:     	subs	x8, x8, #0x1
10070be3c:     	str	x8, [x9]
10070be40:     	b.eq	0x10070c8b4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3db4>
10070be44:     	ldr	x8, [x23]
10070be48:     	subs	x8, x8, #0x1
10070be4c:     	str	x8, [x23]
10070be50:     	b.eq	0x10070c8d4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3dd4>
10070be54:     	ldr	x9, [sp, #0xb8]
10070be58:     	ldr	x8, [x9]
10070be5c:     	subs	x8, x8, #0x1
10070be60:     	str	x8, [x9]
10070be64:     	b.eq	0x10070c8f8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3df8>
10070be68:     	bl	0x1007073e0 <_module_var_accessor_backend$services$canvas_collaboration$network$require>
10070be6c:     	cbz	x0, 0x10070c910 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3e10>
10070be70:     	mov	x21, x0
10070be74:     	ldr	x0, [sp, #0x138]
10070be78:     	ldr	x1, [sp, #0x110]
10070be7c:     	bl	0x10256fa2c <_BUILTIN_LEN>
10070be80:     	cbz	x0, 0x10070c7b0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3cb0>
10070be84:     	mov	x22, x0
10070be88:     	mov	w1, #0x1400000          ; =20971520
10070be8c:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
10070be90:     	mov	x26, x0
10070be94:     	ldr	x8, [x22]
10070be98:     	subs	x8, x8, #0x1
10070be9c:     	str	x8, [x22]
10070bea0:     	b.ne	0x10070beb4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x33b4>
10070bea4:     	ldr	x8, [x22, #0x8]
10070bea8:     	ldr	x8, [x8, #0x30]
10070beac:     	mov	x0, x22
10070beb0:     	blr	x8
10070beb4:     	cmp	w26, #0x0
10070beb8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070bebc:     	ldr	x8, [x8, #0x380]
10070bec0:     	csel	x8, x19, x8, ne
10070bec4:     	mov	w9, #0x4e               ; =78
10070bec8:     	ldr	x10, [sp, #0xd8]
10070becc:     	str	w9, [x10, #0x28]
10070bed0:     	stur	x8, [x29, #-0x80]
10070bed4:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070bed8:     	add	x8, x8, #0x380
10070bedc:     	ldr	q0, [x8]
10070bee0:     	sub	x8, x29, #0xa0
10070bee4:     	stur	q0, [x8, #0x28]
10070bee8:     	sub	x2, x29, #0x80
10070beec:     	ldr	x0, [sp, #0x138]
10070bef0:     	mov	x1, x21
10070bef4:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10070bef8:     	cbz	x0, 0x10070c7b0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3cb0>
10070befc:     	ldr	x8, [x0]
10070bf00:     	subs	x8, x8, #0x1
10070bf04:     	str	x8, [x0]
10070bf08:     	b.ne	0x10070bf24 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3424>
10070bf0c:     	ldr	x8, [x0, #0x8]
10070bf10:     	ldr	x8, [x8, #0x30]
10070bf14:     	blr	x8
10070bf18:     	b	0x10070bf24 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3424>
10070bf1c:     	mov	x23, #0x0               ; =0
10070bf20:     	mov	x24, #0x0               ; =0
10070bf24:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070bf28:     	ldr	x2, [x8, #0x3d0]
10070bf2c:     	ldr	x0, [sp, #0x138]
10070bf30:     	ldr	x1, [sp, #0x108]
10070bf34:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070bf38:     	cbz	x0, 0x10070c3c0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x38c0>
10070bf3c:     	mov	x21, x0
10070bf40:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070bf44:     	ldr	x1, [x8, #0x3d8]
10070bf48:     	bl	0x10257fa44 <_RICH_COMPARE_EQ_NBOOL_OBJECT_LONG>
10070bf4c:     	mov	x22, x0
10070bf50:     	ldr	x8, [x21]
10070bf54:     	subs	x8, x8, #0x1
10070bf58:     	str	x8, [x21]
10070bf5c:     	b.ne	0x10070bf70 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3470>
10070bf60:     	ldr	x8, [x21, #0x8]
10070bf64:     	ldr	x8, [x8, #0x30]
10070bf68:     	mov	x0, x21
10070bf6c:     	blr	x8
10070bf70:     	cmp	w22, #0x1
10070bf74:     	b.eq	0x10070c2bc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x37bc>
10070bf78:     	cmn	w22, #0x1
10070bf7c:     	b.eq	0x10070c3c0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x38c0>
10070bf80:     	bl	0x10070dad0 <_module_var_accessor_backend$services$canvas_collaboration$network$json>
10070bf84:     	cbz	x0, 0x10070cd7c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x427c>
10070bf88:     	mov	x1, x0
10070bf8c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070bf90:     	ldr	x2, [x8, #0x3e8]
10070bf94:     	ldr	x0, [sp, #0x138]
10070bf98:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070bf9c:     	cbz	x0, 0x10070c3c0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x38c0>
10070bfa0:     	mov	x21, x0
10070bfa4:     	mov	w8, #0x4f               ; =79
10070bfa8:     	ldr	x9, [sp, #0xd8]
10070bfac:     	str	w8, [x9, #0x28]
10070bfb0:     	ldr	x0, [sp, #0x138]
10070bfb4:     	mov	x1, x21
10070bfb8:     	ldr	x2, [sp, #0x110]
10070bfbc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10070bfc0:     	mov	x26, x0
10070bfc4:     	ldr	x8, [x21]
10070bfc8:     	subs	x8, x8, #0x1
10070bfcc:     	str	x8, [x21]
10070bfd0:     	b.ne	0x10070bfe4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x34e4>
10070bfd4:     	ldr	x8, [x21, #0x8]
10070bfd8:     	ldr	x8, [x8, #0x30]
10070bfdc:     	mov	x0, x21
10070bfe0:     	blr	x8
10070bfe4:     	cbz	x26, 0x10070c3c4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x38c4>
10070bfe8:     	bl	0x1007073e0 <_module_var_accessor_backend$services$canvas_collaboration$network$require>
10070bfec:     	cbz	x0, 0x10070d240 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4740>
10070bff0:     	mov	x21, x0
10070bff4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070bff8:     	ldr	x1, [x1, #0x98]
10070bffc:     	mov	x0, x26
10070c000:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10070c004:     	cmn	w0, #0x1
10070c008:     	b.eq	0x10070c55c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3a5c>
10070c00c:     	cmp	w0, #0x0
10070c010:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070c014:     	ldr	x8, [x8, #0x380]
10070c018:     	csel	x8, x8, x19, eq
10070c01c:     	mov	w9, #0x50               ; =80
10070c020:     	ldr	x10, [sp, #0xd8]
10070c024:     	str	w9, [x10, #0x28]
10070c028:     	stur	x8, [x29, #-0x80]
10070c02c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070c030:     	add	x8, x8, #0x3f8
10070c034:     	ldr	q0, [x8]
10070c038:     	sub	x8, x29, #0xa0
10070c03c:     	stur	q0, [x8, #0x28]
10070c040:     	sub	x2, x29, #0x80
10070c044:     	ldr	x0, [sp, #0x138]
10070c048:     	mov	x1, x21
10070c04c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10070c050:     	cbz	x0, 0x10070c55c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3a5c>
10070c054:     	ldr	x8, [x0]
10070c058:     	subs	x8, x8, #0x1
10070c05c:     	str	x8, [x0]
10070c060:     	b.ne	0x10070c070 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3570>
10070c064:     	ldr	x8, [x0, #0x8]
10070c068:     	ldr	x8, [x8, #0x30]
10070c06c:     	blr	x8
10070c070:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070c074:     	ldr	x2, [x8, #0x3d0]
10070c078:     	ldr	x0, [sp, #0x138]
10070c07c:     	ldr	x1, [sp, #0x108]
10070c080:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070c084:     	cbz	x0, 0x10070c5f0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3af0>
10070c088:     	mov	x21, x0
10070c08c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070c090:     	ldr	x1, [x8, #0x3d8]
10070c094:     	bl	0x10258a248 <_RICH_COMPARE_NE_NBOOL_OBJECT_LONG>
10070c098:     	mov	x19, x0
10070c09c:     	ldr	x8, [x21]
10070c0a0:     	subs	x8, x8, #0x1
10070c0a4:     	str	x8, [x21]
10070c0a8:     	b.ne	0x10070c0bc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x35bc>
10070c0ac:     	ldr	x8, [x21, #0x8]
10070c0b0:     	ldr	x8, [x8, #0x30]
10070c0b4:     	mov	x0, x21
10070c0b8:     	blr	x8
10070c0bc:     	cmp	w19, #0x1
10070c0c0:     	b.eq	0x10070c930 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3e30>
10070c0c4:     	cmn	w19, #0x1
10070c0c8:     	b.eq	0x10070c5f0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3af0>
10070c0cc:     	ldr	x2, [x27, #0x160]
10070c0d0:     	ldr	x0, [sp, #0x138]
10070c0d4:     	mov	x1, x26
10070c0d8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070c0dc:     	cbz	x0, 0x10070c5f0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3af0>
10070c0e0:     	mov	x21, x0
10070c0e4:     	mov	w8, #0x51               ; =81
10070c0e8:     	ldr	x9, [sp, #0xd8]
10070c0ec:     	str	w8, [x9, #0x28]
10070c0f0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070c0f4:     	ldr	x2, [x8, #0x408]
10070c0f8:     	ldr	x0, [sp, #0x138]
10070c0fc:     	mov	x1, x21
10070c100:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10070c104:     	mov	x19, x0
10070c108:     	ldr	x8, [x21]
10070c10c:     	subs	x8, x8, #0x1
10070c110:     	str	x8, [x21]
10070c114:     	b.ne	0x10070c128 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3628>
10070c118:     	ldr	x8, [x21, #0x8]
10070c11c:     	ldr	x8, [x8, #0x30]
10070c120:     	mov	x0, x21
10070c124:     	blr	x8
10070c128:     	cbz	x19, 0x10070c5f0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3af0>
10070c12c:     	ldr	x8, [x19]
10070c130:     	subs	x8, x8, #0x1
10070c134:     	str	x8, [x19]
10070c138:     	b.ne	0x10070c14c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x364c>
10070c13c:     	ldr	x8, [x19, #0x8]
10070c140:     	ldr	x8, [x8, #0x30]
10070c144:     	mov	x0, x19
10070c148:     	blr	x8
10070c14c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070c150:     	ldr	x8, [x8, #0x380]
10070c154:     	cmp	x19, x8
10070c158:     	b.eq	0x10070c930 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3e30>
10070c15c:     	ldr	x0, [sp, #0x130]
10070c160:     	bl	0x100707628 <_CHECK_IF_TRUE>
10070c164:     	cbz	w0, 0x10070c1bc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x36bc>
10070c168:     	cmn	w0, #0x1
10070c16c:     	b.eq	0x10070cde4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x42e4>
10070c170:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070c174:     	ldr	x2, [x8, #0x158]
10070c178:     	ldp	x1, x0, [sp, #0x130]
10070c17c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070c180:     	cbz	x0, 0x10070cde4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x42e4>
10070c184:     	mov	x21, x0
10070c188:     	bl	0x100707628 <_CHECK_IF_TRUE>
10070c18c:     	mov	x19, x0
10070c190:     	ldr	x8, [x21]
10070c194:     	subs	x8, x8, #0x1
10070c198:     	str	x8, [x21]
10070c19c:     	b.ne	0x10070c1b0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x36b0>
10070c1a0:     	ldr	x8, [x21, #0x8]
10070c1a4:     	ldr	x8, [x8, #0x30]
10070c1a8:     	mov	x0, x21
10070c1ac:     	blr	x8
10070c1b0:     	cbz	w19, 0x10070cd94 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4294>
10070c1b4:     	cmn	w19, #0x1
10070c1b8:     	b.eq	0x10070cde4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x42e4>
10070c1bc:     	str	x20, [sp, #0xc8]
10070c1c0:     	ldr	x8, [x26]
10070c1c4:     	add	x8, x8, #0x1
10070c1c8:     	str	x8, [x26]
10070c1cc:     	ldr	x0, [sp, #0xc8]
10070c1d0:     	bl	0x100707628 <_CHECK_IF_TRUE>
10070c1d4:     	cbz	w0, 0x10070ce48 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4348>
10070c1d8:     	cmn	w0, #0x1
10070c1dc:     	b.ne	0x10070cd08 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4208>
10070c1e0:     	ldr	x9, [sp, #0x138]
10070c1e4:     	ldr	q0, [x9, #0x60]
10070c1e8:     	stur	q0, [x29, #-0xc0]
10070c1ec:     	ldr	x8, [x9, #0x70]
10070c1f0:     	stur	x8, [x29, #-0xb0]
10070c1f4:     	stp	xzr, xzr, [x9, #0x68]
10070c1f8:     	str	xzr, [x9, #0x60]
10070c1fc:     	mov	w1, #0x5b               ; =91
10070c200:     	b	0x10070d27c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x477c>
10070c204:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070c208:     	ldr	x2, [x8, #0x2c0]
10070c20c:     	sub	x1, x29, #0xc0
10070c210:     	ldr	x0, [sp, #0x138]
10070c214:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070c218:     	mov	x26, #0x0               ; =0
10070c21c:     	mov	x23, #0x0               ; =0
10070c220:     	mov	x24, #0x0               ; =0
10070c224:     	stp	xzr, xzr, [sp, #0x108]
10070c228:     	mov	w19, #0x3c              ; =60
10070c22c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070c230:     	ldr	x8, [x8, #0x388]
10070c234:     	str	x8, [sp, #0x100]
10070c238:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070c23c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070c240:     	ldr	x2, [x8, #0x28]
10070c244:     	b	0x10070c250 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3750>
10070c248:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070c24c:     	ldr	x2, [x8, #0x268]
10070c250:     	sub	x1, x29, #0xc0
10070c254:     	ldr	x0, [sp, #0x138]
10070c258:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070c25c:     	mov	x26, #0x0               ; =0
10070c260:     	mov	x23, #0x0               ; =0
10070c264:     	mov	x24, #0x0               ; =0
10070c268:     	stp	xzr, xzr, [sp, #0x108]
10070c26c:     	str	xzr, [sp, #0x100]
10070c270:     	mov	x25, #0x0               ; =0
10070c274:     	mov	w19, #0x36              ; =54
10070c278:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070c27c:     	ldr	x9, [sp, #0x138]
10070c280:     	ldr	q0, [x9, #0x60]
10070c284:     	stur	q0, [x29, #-0xc0]
10070c288:     	ldr	x8, [x9, #0x70]
10070c28c:     	stur	x8, [x29, #-0xb0]
10070c290:     	stp	xzr, xzr, [x9, #0x68]
10070c294:     	str	xzr, [x9, #0x60]
10070c298:     	ldr	x8, [x23]
10070c29c:     	subs	x8, x8, #0x1
10070c2a0:     	str	x8, [x23]
10070c2a4:     	b.ne	0x10070c43c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x393c>
10070c2a8:     	ldr	x8, [x23, #0x8]
10070c2ac:     	ldr	x8, [x8, #0x30]
10070c2b0:     	mov	x0, x23
10070c2b4:     	blr	x8
10070c2b8:     	b	0x10070c43c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x393c>
10070c2bc:     	mov	w8, #0x4f               ; =79
10070c2c0:     	ldr	x9, [sp, #0xd8]
10070c2c4:     	str	w8, [x9, #0x28]
10070c2c8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070c2cc:     	add	x8, x8, #0x390
10070c2d0:     	ldr	x2, [x8]
10070c2d4:     	ldr	x8, [x8, #0x50]
10070c2d8:     	ldr	x3, [x8, #0x18]
10070c2dc:     	ldr	x0, [sp, #0x138]
10070c2e0:     	ldr	x1, [sp, #0x108]
10070c2e4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10070c2e8:     	cbz	x0, 0x10070c3c0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x38c0>
10070c2ec:     	mov	x21, x0
10070c2f0:     	bl	0x100707628 <_CHECK_IF_TRUE>
10070c2f4:     	cmn	w0, #0x1
10070c2f8:     	b.eq	0x10070c580 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3a80>
10070c2fc:     	mov	x22, x0
10070c300:     	ldr	x8, [x21]
10070c304:     	subs	x8, x8, #0x1
10070c308:     	str	x8, [x21]
10070c30c:     	b.ne	0x10070c320 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3820>
10070c310:     	ldr	x8, [x21, #0x8]
10070c314:     	ldr	x8, [x8, #0x30]
10070c318:     	mov	x0, x21
10070c31c:     	blr	x8
10070c320:     	cbz	w22, 0x10070bf80 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3480>
10070c324:     	bl	0x10070dad0 <_module_var_accessor_backend$services$canvas_collaboration$network$json>
10070c328:     	cbz	x0, 0x10070cd7c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x427c>
10070c32c:     	mov	x1, x0
10070c330:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070c334:     	ldr	x2, [x8, #0x3e8]
10070c338:     	ldr	x0, [sp, #0x138]
10070c33c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070c340:     	cbz	x0, 0x10070c3c0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x38c0>
10070c344:     	mov	x21, x0
10070c348:     	mov	w26, #0x4f              ; =79
10070c34c:     	ldr	x8, [sp, #0xd8]
10070c350:     	str	w26, [x8, #0x28]
10070c354:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070c358:     	add	x8, x8, #0x390
10070c35c:     	ldr	x2, [x8]
10070c360:     	ldr	x8, [x8, #0x50]
10070c364:     	ldr	x3, [x8, #0x18]
10070c368:     	ldr	x0, [sp, #0x138]
10070c36c:     	ldr	x1, [sp, #0x108]
10070c370:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10070c374:     	cbz	x0, 0x10070c580 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3a80>
10070c378:     	mov	x22, x0
10070c37c:     	ldr	x8, [sp, #0xd8]
10070c380:     	str	w26, [x8, #0x28]
10070c384:     	ldr	x0, [sp, #0x138]
10070c388:     	mov	x1, x21
10070c38c:     	mov	x2, x22
10070c390:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10070c394:     	mov	x26, x0
10070c398:     	ldr	x8, [x21]
10070c39c:     	subs	x8, x8, #0x1
10070c3a0:     	str	x8, [x21]
10070c3a4:     	b.eq	0x10070ca8c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3f8c>
10070c3a8:     	ldr	x8, [x22]
10070c3ac:     	subs	x8, x8, #0x1
10070c3b0:     	str	x8, [x22]
10070c3b4:     	b.eq	0x10070caac <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3fac>
10070c3b8:     	cbnz	x26, 0x10070cac0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3fc0>
10070c3bc:     	b	0x10070c3c4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x38c4>
10070c3c0:     	mov	x26, #0x0               ; =0
10070c3c4:     	ldr	x9, [sp, #0x138]
10070c3c8:     	ldr	q0, [x9, #0x60]
10070c3cc:     	stur	q0, [x29, #-0xc0]
10070c3d0:     	ldr	x8, [x9, #0x70]
10070c3d4:     	stur	x8, [x29, #-0xb0]
10070c3d8:     	stp	xzr, xzr, [x9, #0x68]
10070c3dc:     	str	xzr, [x9, #0x60]
10070c3e0:     	mov	w19, #0x4f              ; =79
10070c3e4:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070c3e8:     	ldr	x8, [x23, #0x8]
10070c3ec:     	ldr	x8, [x8, #0x30]
10070c3f0:     	mov	x0, x23
10070c3f4:     	blr	x8
10070c3f8:     	ldr	x8, [x22]
10070c3fc:     	subs	x8, x8, #0x1
10070c400:     	str	x8, [x22]
10070c404:     	b.ne	0x10070bd18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3218>
10070c408:     	ldr	x8, [x22, #0x8]
10070c40c:     	ldr	x8, [x8, #0x30]
10070c410:     	mov	x0, x22
10070c414:     	blr	x8
10070c418:     	ldr	x8, [sp, #0xc0]
10070c41c:     	cbnz	x8, 0x10070bd20 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3220>
10070c420:     	ldr	x9, [sp, #0x138]
10070c424:     	ldr	q0, [x9, #0x60]
10070c428:     	stur	q0, [x29, #-0xc0]
10070c42c:     	ldr	x8, [x9, #0x70]
10070c430:     	stur	x8, [x29, #-0xb0]
10070c434:     	stp	xzr, xzr, [x9, #0x68]
10070c438:     	str	xzr, [x9, #0x60]
10070c43c:     	mov	x21, #0x0               ; =0
10070c440:     	ldur	q0, [x29, #-0xc0]
10070c444:     	stur	q0, [x29, #-0x100]
10070c448:     	ldur	x8, [x29, #-0xb0]
10070c44c:     	stur	x8, [x29, #-0xf0]
10070c450:     	mov	w19, #0x4c              ; =76
10070c454:     	mov	x26, #0x0               ; =0
10070c458:     	ldur	q0, [x29, #-0x100]
10070c45c:     	stur	q0, [x29, #-0xc0]
10070c460:     	ldur	x8, [x29, #-0xf0]
10070c464:     	stur	x8, [x29, #-0xb0]
10070c468:     	mov	x23, x21
10070c46c:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070c470:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070c474:     	ldr	x2, [x8, #0x28]
10070c478:     	sub	x1, x29, #0xc0
10070c47c:     	ldr	x0, [sp, #0x138]
10070c480:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070c484:     	mov	x26, #0x0               ; =0
10070c488:     	mov	x23, #0x0               ; =0
10070c48c:     	mov	x24, #0x0               ; =0
10070c490:     	stp	xzr, xzr, [sp, #0x108]
10070c494:     	b	0x10070b9c8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2ec8>
10070c498:     	str	xzr, [sp, #0xb8]
10070c49c:     	mov	x21, #0x0               ; =0
10070c4a0:     	b	0x10070c4ac <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x39ac>
10070c4a4:     	str	xzr, [sp, #0xb8]
10070c4a8:     	mov	x23, #0x0               ; =0
10070c4ac:     	ldr	x9, [sp, #0x138]
10070c4b0:     	ldr	q0, [x9, #0x60]
10070c4b4:     	stur	q0, [x29, #-0xc0]
10070c4b8:     	ldr	x8, [x9, #0x70]
10070c4bc:     	stur	x8, [x29, #-0xb0]
10070c4c0:     	stp	xzr, xzr, [x9, #0x68]
10070c4c4:     	str	xzr, [x9, #0x60]
10070c4c8:     	mov	w19, #0x4c              ; =76
10070c4cc:     	ldur	q0, [x29, #-0xc0]
10070c4d0:     	stur	q0, [x29, #-0x100]
10070c4d4:     	ldur	x8, [x29, #-0xb0]
10070c4d8:     	stur	x8, [x29, #-0xf0]
10070c4dc:     	stp	xzr, xzr, [x29, #-0xb8]
10070c4e0:     	stur	xzr, [x29, #-0xc0]
10070c4e4:     	ldr	x9, [sp, #0xc0]
10070c4e8:     	ldr	x8, [x9]
10070c4ec:     	subs	x8, x8, #0x1
10070c4f0:     	str	x8, [x9]
10070c4f4:     	b.ne	0x10070c508 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3a08>
10070c4f8:     	ldr	x0, [sp, #0xc0]
10070c4fc:     	ldr	x8, [x0, #0x8]
10070c500:     	ldr	x8, [x8, #0x30]
10070c504:     	blr	x8
10070c508:     	cbz	x23, 0x10070c52c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3a2c>
10070c50c:     	ldr	x8, [x23]
10070c510:     	subs	x8, x8, #0x1
10070c514:     	str	x8, [x23]
10070c518:     	b.ne	0x10070c52c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3a2c>
10070c51c:     	ldr	x8, [x23, #0x8]
10070c520:     	ldr	x8, [x8, #0x30]
10070c524:     	mov	x0, x23
10070c528:     	blr	x8
10070c52c:     	ldr	x8, [sp, #0xb8]
10070c530:     	cbz	x8, 0x10070c454 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3954>
10070c534:     	ldr	x9, [sp, #0xb8]
10070c538:     	ldr	x8, [x9]
10070c53c:     	subs	x8, x8, #0x1
10070c540:     	str	x8, [x9]
10070c544:     	b.ne	0x10070c454 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3954>
10070c548:     	ldr	x0, [sp, #0xb8]
10070c54c:     	ldr	x8, [x0, #0x8]
10070c550:     	ldr	x8, [x8, #0x30]
10070c554:     	blr	x8
10070c558:     	b	0x10070c454 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3954>
10070c55c:     	ldr	x9, [sp, #0x138]
10070c560:     	ldr	q0, [x9, #0x60]
10070c564:     	stur	q0, [x29, #-0xc0]
10070c568:     	ldr	x8, [x9, #0x70]
10070c56c:     	stur	x8, [x29, #-0xb0]
10070c570:     	stp	xzr, xzr, [x9, #0x68]
10070c574:     	str	xzr, [x9, #0x60]
10070c578:     	mov	w19, #0x50              ; =80
10070c57c:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070c580:     	ldr	x9, [sp, #0x138]
10070c584:     	ldr	q0, [x9, #0x60]
10070c588:     	stur	q0, [x29, #-0xc0]
10070c58c:     	ldr	x8, [x9, #0x70]
10070c590:     	stur	x8, [x29, #-0xb0]
10070c594:     	stp	xzr, xzr, [x9, #0x68]
10070c598:     	str	xzr, [x9, #0x60]
10070c59c:     	ldr	x8, [x21]
10070c5a0:     	subs	x8, x8, #0x1
10070c5a4:     	str	x8, [x21]
10070c5a8:     	b.ne	0x10070c5bc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3abc>
10070c5ac:     	ldr	x8, [x21, #0x8]
10070c5b0:     	ldr	x8, [x8, #0x30]
10070c5b4:     	mov	x0, x21
10070c5b8:     	blr	x8
10070c5bc:     	mov	x26, #0x0               ; =0
10070c5c0:     	mov	w19, #0x4f              ; =79
10070c5c4:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070c5c8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070c5cc:     	ldr	x2, [x8, #0x28]
10070c5d0:     	sub	x1, x29, #0xc0
10070c5d4:     	ldr	x0, [sp, #0x138]
10070c5d8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070c5dc:     	mov	x26, #0x0               ; =0
10070c5e0:     	mov	x23, #0x0               ; =0
10070c5e4:     	mov	x24, #0x0               ; =0
10070c5e8:     	stp	xzr, xzr, [sp, #0x108]
10070c5ec:     	b	0x10070ba68 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2f68>
10070c5f0:     	ldr	x9, [sp, #0x138]
10070c5f4:     	ldr	q0, [x9, #0x60]
10070c5f8:     	stur	q0, [x29, #-0xc0]
10070c5fc:     	ldr	x8, [x9, #0x70]
10070c600:     	stur	x8, [x29, #-0xb0]
10070c604:     	stp	xzr, xzr, [x9, #0x68]
10070c608:     	str	xzr, [x9, #0x60]
10070c60c:     	mov	w19, #0x51              ; =81
10070c610:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070c614:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070c618:     	ldr	x2, [x8, #0x2c0]
10070c61c:     	sub	x1, x29, #0xc0
10070c620:     	ldr	x0, [sp, #0x138]
10070c624:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070c628:     	mov	x26, #0x0               ; =0
10070c62c:     	mov	x23, #0x0               ; =0
10070c630:     	mov	x24, #0x0               ; =0
10070c634:     	stp	xzr, xzr, [sp, #0x108]
10070c638:     	b	0x10070bb28 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3028>
10070c63c:     	ldr	x9, [sp, #0x138]
10070c640:     	ldr	q0, [x9, #0x60]!
10070c644:     	stur	q0, [x29, #-0xc0]
10070c648:     	ldr	x8, [x9, #0x10]
10070c64c:     	stp	xzr, xzr, [x9]
10070c650:     	str	xzr, [x9, #0x10]
10070c654:     	stur	x8, [x29, #-0x90]
10070c658:     	ldur	q0, [x29, #-0xc0]
10070c65c:     	stur	q0, [x29, #-0xa0]
10070c660:     	stp	xzr, xzr, [x29, #-0xb8]
10070c664:     	stur	xzr, [x29, #-0xc0]
10070c668:     	str	x9, [sp, #0xb0]
10070c66c:     	ldr	x26, [x9, #0xe0]
10070c670:     	cbz	x26, 0x10070c680 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3b80>
10070c674:     	ldr	x8, [x26]
10070c678:     	add	x8, x8, #0x1
10070c67c:     	str	x8, [x26]
10070c680:     	ldur	x21, [x29, #-0x90]
10070c684:     	ldr	x0, [sp, #0xd8]
10070c688:     	mov	w1, #0x4d               ; =77
10070c68c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10070c690:     	mov	x22, x0
10070c694:     	cbz	x21, 0x10070c6a8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3ba8>
10070c698:     	str	x21, [x22, #0x10]
10070c69c:     	ldr	x8, [x21]
10070c6a0:     	add	x8, x8, #0x1
10070c6a4:     	str	x8, [x21]
10070c6a8:     	ldur	x0, [x29, #-0x90]
10070c6ac:     	cbz	x0, 0x10070c6cc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3bcc>
10070c6b0:     	ldr	x8, [x0]
10070c6b4:     	subs	x8, x8, #0x1
10070c6b8:     	str	x8, [x0]
10070c6bc:     	b.ne	0x10070c6cc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3bcc>
10070c6c0:     	ldr	x8, [x0, #0x8]
10070c6c4:     	ldr	x8, [x8, #0x30]
10070c6c8:     	blr	x8
10070c6cc:     	stur	x22, [x29, #-0x90]
10070c6d0:     	sub	x1, x29, #0xa0
10070c6d4:     	ldr	x21, [sp, #0x138]
10070c6d8:     	mov	x0, x21
10070c6dc:     	bl	0x1007076e8 <_PUBLISH_CURRENT_EXCEPTION>
10070c6e0:     	ldr	x8, [x21, #0x140]
10070c6e4:     	ldr	x1, [x8, #0x8]
10070c6e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070c6ec:     	ldr	x8, [x8, #0xc0]
10070c6f0:     	ldr	x2, [x8]
10070c6f4:     	mov	x0, x21
10070c6f8:     	bl	0x100707828 <_EXCEPTION_MATCH_BOOL>
10070c6fc:     	mov	x22, x0
10070c700:     	cbz	w0, 0x10070c804 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3d04>
10070c704:     	ldr	x0, [sp, #0x138]
10070c708:     	ldr	x8, [x0, #0x140]
10070c70c:     	ldr	x9, [x8, #0x8]
10070c710:     	ldr	x10, [x8, #0x28]
10070c714:     	cmp	x10, #0x0
10070c718:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070c71c:     	ldr	x11, [x11, #0x388]
10070c720:     	csel	x10, x11, x10, eq
10070c724:     	mov	w11, #0x4c              ; =76
10070c728:     	ldr	x12, [sp, #0xd8]
10070c72c:     	str	w11, [x12, #0x28]
10070c730:     	stp	x9, x8, [x29, #-0x80]
10070c734:     	stur	x10, [x29, #-0x70]
10070c738:     	sub	x2, x29, #0x80
10070c73c:     	ldr	x1, [sp, #0xb8]
10070c740:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10070c744:     	cbz	x0, 0x10070c788 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3c88>
10070c748:     	mov	x21, x0
10070c74c:     	bl	0x100707628 <_CHECK_IF_TRUE>
10070c750:     	str	w0, [sp, #0xac]
10070c754:     	ldr	x8, [x21]
10070c758:     	subs	x8, x8, #0x1
10070c75c:     	str	x8, [x21]
10070c760:     	b.ne	0x10070c774 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3c74>
10070c764:     	ldr	x8, [x21, #0x8]
10070c768:     	ldr	x8, [x8, #0x30]
10070c76c:     	mov	x0, x21
10070c770:     	blr	x8
10070c774:     	ldr	w8, [sp, #0xac]
10070c778:     	cbz	w8, 0x10070c804 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3d04>
10070c77c:     	ldr	w8, [sp, #0xac]
10070c780:     	cmn	w8, #0x1
10070c784:     	b.ne	0x10070cb80 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4080>
10070c788:     	ldr	x8, [sp, #0x138]
10070c78c:     	ldr	q0, [x8, #0x60]
10070c790:     	stur	q0, [x29, #-0xc0]
10070c794:     	ldr	x8, [x8, #0x70]
10070c798:     	stur	x8, [x29, #-0xb0]
10070c79c:     	ldr	x8, [sp, #0xb0]
10070c7a0:     	stp	xzr, xzr, [x8, #0x8]
10070c7a4:     	str	xzr, [x8]
10070c7a8:     	mov	w19, #0x4c              ; =76
10070c7ac:     	b	0x10070c83c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3d3c>
10070c7b0:     	mov	x26, #0x0               ; =0
10070c7b4:     	ldr	x9, [sp, #0x138]
10070c7b8:     	ldr	q0, [x9, #0x60]
10070c7bc:     	stur	q0, [x29, #-0xc0]
10070c7c0:     	ldr	x8, [x9, #0x70]
10070c7c4:     	stur	x8, [x29, #-0xb0]
10070c7c8:     	stp	xzr, xzr, [x9, #0x68]
10070c7cc:     	str	xzr, [x9, #0x60]
10070c7d0:     	mov	w19, #0x4e              ; =78
10070c7d4:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070c7d8:     	ldr	x9, [sp, #0x138]
10070c7dc:     	ldr	q0, [x9, #0x60]
10070c7e0:     	stur	q0, [x29, #-0xc0]
10070c7e4:     	ldr	x8, [x9, #0x70]
10070c7e8:     	stur	x8, [x29, #-0xb0]
10070c7ec:     	stp	xzr, xzr, [x9, #0x68]
10070c7f0:     	str	xzr, [x9, #0x60]
10070c7f4:     	mov	w19, #0x4c              ; =76
10070c7f8:     	mov	x21, x23
10070c7fc:     	str	x22, [sp, #0x110]
10070c800:     	b	0x10070c4cc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x39cc>
10070c804:     	sub	x1, x29, #0xc0
10070c808:     	ldr	x0, [sp, #0x138]
10070c80c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10070c810:     	tbz	w0, #0x0, 0x10070d3b0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x48b0>
10070c814:     	mov	w19, #0x0               ; =0
10070c818:     	ldur	x8, [x29, #-0xb0]
10070c81c:     	cbz	x8, 0x10070c83c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3d3c>
10070c820:     	ldr	x9, [x8, #0x18]
10070c824:     	ldr	x10, [sp, #0xd8]
10070c828:     	cmp	x9, x10
10070c82c:     	b.ne	0x10070c83c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3d3c>
10070c830:     	ldr	w8, [x8, #0x24]
10070c834:     	ldr	x9, [sp, #0xd8]
10070c838:     	str	w8, [x9, #0x28]
10070c83c:     	ldur	q0, [x29, #-0xc0]
10070c840:     	stur	q0, [x29, #-0x80]
10070c844:     	ldur	x8, [x29, #-0xb0]
10070c848:     	stur	x8, [x29, #-0x70]
10070c84c:     	stp	xzr, xzr, [x29, #-0xb8]
10070c850:     	stur	xzr, [x29, #-0xc0]
10070c854:     	ldr	x8, [sp, #0x138]
10070c858:     	ldr	x0, [x8, #0x140]
10070c85c:     	str	x26, [x8, #0x140]
10070c860:     	cbz	x0, 0x10070c880 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3d80>
10070c864:     	ldr	x8, [x0]
10070c868:     	subs	x8, x8, #0x1
10070c86c:     	str	x8, [x0]
10070c870:     	b.ne	0x10070c880 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3d80>
10070c874:     	ldr	x8, [x0, #0x8]
10070c878:     	ldr	x8, [x8, #0x30]
10070c87c:     	blr	x8
10070c880:     	ldur	q0, [x29, #-0x80]
10070c884:     	stur	q0, [x29, #-0xe0]
10070c888:     	ldur	x8, [x29, #-0x70]
10070c88c:     	stur	x8, [x29, #-0xd0]
10070c890:     	stp	xzr, xzr, [x29, #-0xb8]
10070c894:     	stur	xzr, [x29, #-0xc0]
10070c898:     	cbz	w22, 0x10070cb14 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4014>
10070c89c:     	ldur	q0, [x29, #-0x80]
10070c8a0:     	stur	q0, [x29, #-0xc0]
10070c8a4:     	ldur	x8, [x29, #-0x70]
10070c8a8:     	stur	x8, [x29, #-0xb0]
10070c8ac:     	mov	x21, x23
10070c8b0:     	b	0x10070c4cc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x39cc>
10070c8b4:     	ldr	x0, [sp, #0xc0]
10070c8b8:     	ldr	x8, [x0, #0x8]
10070c8bc:     	ldr	x8, [x8, #0x30]
10070c8c0:     	blr	x8
10070c8c4:     	ldr	x8, [x23]
10070c8c8:     	subs	x8, x8, #0x1
10070c8cc:     	str	x8, [x23]
10070c8d0:     	b.ne	0x10070be54 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3354>
10070c8d4:     	mov	x0, x23
10070c8d8:     	ldr	x8, [x23, #0x8]
10070c8dc:     	ldr	x8, [x8, #0x30]
10070c8e0:     	blr	x8
10070c8e4:     	ldr	x9, [sp, #0xb8]
10070c8e8:     	ldr	x8, [x9]
10070c8ec:     	subs	x8, x8, #0x1
10070c8f0:     	str	x8, [x9]
10070c8f4:     	b.ne	0x10070be68 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3368>
10070c8f8:     	ldr	x0, [sp, #0xb8]
10070c8fc:     	ldr	x8, [x0, #0x8]
10070c900:     	ldr	x8, [x8, #0x30]
10070c904:     	blr	x8
10070c908:     	bl	0x1007073e0 <_module_var_accessor_backend$services$canvas_collaboration$network$require>
10070c90c:     	cbnz	x0, 0x10070be70 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3370>
10070c910:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070c914:     	ldr	x2, [x8, #0x28]
10070c918:     	sub	x1, x29, #0xc0
10070c91c:     	ldr	x0, [sp, #0x138]
10070c920:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070c924:     	mov	x26, #0x0               ; =0
10070c928:     	mov	w19, #0x4e              ; =78
10070c92c:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070c930:     	bl	0x10070794c <_module_var_accessor_backend$services$canvas_collaboration$network$CollaborationError>
10070c934:     	cbz	x0, 0x10070d3c0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x48c0>
10070c938:     	mov	x22, x0
10070c93c:     	ldr	x2, [x27, #0x160]
10070c940:     	ldr	x0, [sp, #0x138]
10070c944:     	mov	x1, x26
10070c948:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070c94c:     	cbz	x0, 0x10070cce4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x41e4>
10070c950:     	mov	x21, x0
10070c954:     	mov	w8, #0x52               ; =82
10070c958:     	ldr	x9, [sp, #0xd8]
10070c95c:     	str	w8, [x9, #0x28]
10070c960:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070c964:     	ldr	x2, [x8, #0x410]
10070c968:     	ldr	x0, [sp, #0x138]
10070c96c:     	mov	x1, x21
10070c970:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10070c974:     	mov	x19, x0
10070c978:     	ldr	x8, [x21]
10070c97c:     	subs	x8, x8, #0x1
10070c980:     	str	x8, [x21]
10070c984:     	b.ne	0x10070c998 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3e98>
10070c988:     	ldr	x8, [x21, #0x8]
10070c98c:     	ldr	x8, [x8, #0x30]
10070c990:     	mov	x0, x21
10070c994:     	blr	x8
10070c998:     	cbz	x19, 0x10070cce4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x41e4>
10070c99c:     	ldr	x2, [x27, #0x160]
10070c9a0:     	ldr	x0, [sp, #0x138]
10070c9a4:     	mov	x1, x26
10070c9a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070c9ac:     	cbz	x0, 0x10070cbd4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x40d4>
10070c9b0:     	mov	x21, x0
10070c9b4:     	mov	w8, #0x52               ; =82
10070c9b8:     	ldr	x9, [sp, #0xd8]
10070c9bc:     	str	w8, [x9, #0x28]
10070c9c0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070c9c4:     	ldr	x2, [x8, #0x418]
10070c9c8:     	ldr	x0, [sp, #0x138]
10070c9cc:     	mov	x1, x21
10070c9d0:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10070c9d4:     	mov	x27, x0
10070c9d8:     	ldr	x8, [x21]
10070c9dc:     	subs	x8, x8, #0x1
10070c9e0:     	str	x8, [x21]
10070c9e4:     	b.ne	0x10070c9f8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3ef8>
10070c9e8:     	ldr	x8, [x21, #0x8]
10070c9ec:     	ldr	x8, [x8, #0x30]
10070c9f0:     	mov	x0, x21
10070c9f4:     	blr	x8
10070c9f8:     	cbz	x27, 0x10070cbd4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x40d4>
10070c9fc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070ca00:     	ldr	x2, [x8, #0x3d0]
10070ca04:     	ldr	x0, [sp, #0x138]
10070ca08:     	ldr	x1, [sp, #0x108]
10070ca0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070ca10:     	cbz	x0, 0x10070cc20 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4120>
10070ca14:     	mov	x21, x0
10070ca18:     	mov	w8, #0x52               ; =82
10070ca1c:     	ldr	x9, [sp, #0xd8]
10070ca20:     	str	w8, [x9, #0x28]
10070ca24:     	stp	x19, x27, [x29, #-0x80]
10070ca28:     	stur	x0, [x29, #-0x70]
10070ca2c:     	sub	x2, x29, #0x80
10070ca30:     	ldr	x0, [sp, #0x138]
10070ca34:     	mov	x1, x22
10070ca38:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10070ca3c:     	mov	x22, x0
10070ca40:     	ldr	x8, [x19]
10070ca44:     	subs	x8, x8, #0x1
10070ca48:     	str	x8, [x19]
10070ca4c:     	b.eq	0x10070cc90 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4190>
10070ca50:     	ldr	x8, [x27]
10070ca54:     	subs	x8, x8, #0x1
10070ca58:     	str	x8, [x27]
10070ca5c:     	b.eq	0x10070ccb0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x41b0>
10070ca60:     	ldr	x8, [x21]
10070ca64:     	subs	x8, x8, #0x1
10070ca68:     	str	x8, [x21]
10070ca6c:     	b.eq	0x10070ccd0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x41d0>
10070ca70:     	cbz	x22, 0x10070cce4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x41e4>
10070ca74:     	stur	x22, [x29, #-0xc0]
10070ca78:     	sub	x1, x29, #0xc0
10070ca7c:     	ldr	x0, [sp, #0x138]
10070ca80:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10070ca84:     	mov	w19, #0x52              ; =82
10070ca88:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070ca8c:     	ldr	x8, [x21, #0x8]
10070ca90:     	ldr	x8, [x8, #0x30]
10070ca94:     	mov	x0, x21
10070ca98:     	blr	x8
10070ca9c:     	ldr	x8, [x22]
10070caa0:     	subs	x8, x8, #0x1
10070caa4:     	str	x8, [x22]
10070caa8:     	b.ne	0x10070c3b8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x38b8>
10070caac:     	ldr	x8, [x22, #0x8]
10070cab0:     	ldr	x8, [x8, #0x30]
10070cab4:     	mov	x0, x22
10070cab8:     	blr	x8
10070cabc:     	cbz	x26, 0x10070c3c4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x38c4>
10070cac0:     	ldr	x0, [sp, #0x138]
10070cac4:     	mov	w1, #0x2                ; =2
10070cac8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10070cacc:     	mov	x21, x0
10070cad0:     	str	x26, [x0, #0x18]
10070cad4:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070cad8:     	ldr	x26, [x8, #0x3f0]
10070cadc:     	mov	w0, #0x1                ; =1
10070cae0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10070cae4:     	mov	x22, x0
10070cae8:     	mov	x1, x26
10070caec:     	ldr	x2, [sp, #0x110]
10070caf0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10070caf4:     	str	x22, [x21, #0x20]
10070caf8:     	stur	x21, [x29, #-0x80]
10070cafc:     	sub	x1, x29, #0x80
10070cb00:     	ldr	x0, [sp, #0x138]
10070cb04:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
10070cb08:     	mov	x26, x0
10070cb0c:     	cbnz	x0, 0x10070bfe8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x34e8>
10070cb10:     	b	0x10070c3c4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x38c4>
10070cb14:     	mov	w8, #0x4c               ; =76
10070cb18:     	ldr	x9, [sp, #0xd8]
10070cb1c:     	str	w8, [x9, #0x28]
10070cb20:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070cb24:     	ldr	x2, [x8, #0x3c0]
10070cb28:     	ldr	x0, [sp, #0x138]
10070cb2c:     	ldr	x1, [sp, #0xb8]
10070cb30:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10070cb34:     	cbz	x0, 0x10070cba4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x40a4>
10070cb38:     	ldr	x8, [x0]
10070cb3c:     	subs	x8, x8, #0x1
10070cb40:     	str	x8, [x0]
10070cb44:     	b.ne	0x10070c89c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3d9c>
10070cb48:     	ldr	x8, [x0, #0x8]
10070cb4c:     	ldr	x8, [x8, #0x30]
10070cb50:     	blr	x8
10070cb54:     	b	0x10070c89c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3d9c>
10070cb58:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070cb5c:     	ldr	x2, [x8, #0x28]
10070cb60:     	sub	x1, x29, #0xc0
10070cb64:     	ldr	x0, [sp, #0x138]
10070cb68:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070cb6c:     	mov	x26, #0x0               ; =0
10070cb70:     	mov	x23, #0x0               ; =0
10070cb74:     	mov	x24, #0x0               ; =0
10070cb78:     	mov	w19, #0x49              ; =73
10070cb7c:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070cb80:     	ldr	x8, [sp, #0x138]
10070cb84:     	ldr	x0, [x8, #0x140]
10070cb88:     	str	x26, [x8, #0x140]
10070cb8c:     	cbz	x0, 0x10070be30 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3330>
10070cb90:     	ldr	x8, [x0]
10070cb94:     	subs	x8, x8, #0x1
10070cb98:     	str	x8, [x0]
10070cb9c:     	b.ne	0x10070be30 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3330>
10070cba0:     	b	0x10070be24 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3324>
10070cba4:     	ldr	x8, [sp, #0x138]
10070cba8:     	ldr	q0, [x8, #0x60]
10070cbac:     	stur	q0, [x29, #-0xc0]
10070cbb0:     	ldr	x8, [x8, #0x70]
10070cbb4:     	stur	x8, [x29, #-0xb0]
10070cbb8:     	ldr	x8, [sp, #0xb0]
10070cbbc:     	stp	xzr, xzr, [x8, #0x8]
10070cbc0:     	str	xzr, [x8]
10070cbc4:     	sub	x0, x29, #0xe0
10070cbc8:     	bl	0x10070dd18 <_RELEASE_ERROR_OCCURRED_STATE>
10070cbcc:     	mov	w19, #0x4c              ; =76
10070cbd0:     	b	0x10070c8ac <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3dac>
10070cbd4:     	ldr	x9, [sp, #0x138]
10070cbd8:     	ldr	q0, [x9, #0x60]
10070cbdc:     	stur	q0, [x29, #-0xc0]
10070cbe0:     	ldr	x8, [x9, #0x70]
10070cbe4:     	stur	x8, [x29, #-0xb0]
10070cbe8:     	stp	xzr, xzr, [x9, #0x68]
10070cbec:     	str	xzr, [x9, #0x60]
10070cbf0:     	ldr	x8, [x19]
10070cbf4:     	subs	x8, x8, #0x1
10070cbf8:     	str	x8, [x19]
10070cbfc:     	b.eq	0x10070cc08 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4108>
10070cc00:     	mov	w19, #0x52              ; =82
10070cc04:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070cc08:     	ldr	x8, [x19, #0x8]
10070cc0c:     	ldr	x8, [x8, #0x30]
10070cc10:     	mov	x0, x19
10070cc14:     	blr	x8
10070cc18:     	mov	w19, #0x52              ; =82
10070cc1c:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070cc20:     	ldr	x9, [sp, #0x138]
10070cc24:     	ldr	q0, [x9, #0x60]
10070cc28:     	stur	q0, [x29, #-0xc0]
10070cc2c:     	ldr	x8, [x9, #0x70]
10070cc30:     	stur	x8, [x29, #-0xb0]
10070cc34:     	stp	xzr, xzr, [x9, #0x68]
10070cc38:     	str	xzr, [x9, #0x60]
10070cc3c:     	ldr	x8, [x19]
10070cc40:     	subs	x8, x8, #0x1
10070cc44:     	str	x8, [x19]
10070cc48:     	b.ne	0x10070cc5c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x415c>
10070cc4c:     	ldr	x8, [x19, #0x8]
10070cc50:     	ldr	x8, [x8, #0x30]
10070cc54:     	mov	x0, x19
10070cc58:     	blr	x8
10070cc5c:     	ldr	x8, [x27]
10070cc60:     	subs	x8, x8, #0x1
10070cc64:     	str	x8, [x27]
10070cc68:     	b.ne	0x10070cc00 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4100>
10070cc6c:     	ldr	x8, [x27, #0x8]
10070cc70:     	ldr	x8, [x8, #0x30]
10070cc74:     	mov	x0, x27
10070cc78:     	b	0x10070cc14 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4114>
10070cc7c:     	ldr	x2, [x22, #0x3a0]
10070cc80:     	sub	x1, x29, #0xc0
10070cc84:     	ldr	x0, [sp, #0x138]
10070cc88:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070cc8c:     	b	0x10070c43c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x393c>
10070cc90:     	ldr	x8, [x19, #0x8]
10070cc94:     	ldr	x8, [x8, #0x30]
10070cc98:     	mov	x0, x19
10070cc9c:     	blr	x8
10070cca0:     	ldr	x8, [x27]
10070cca4:     	subs	x8, x8, #0x1
10070cca8:     	str	x8, [x27]
10070ccac:     	b.ne	0x10070ca60 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3f60>
10070ccb0:     	ldr	x8, [x27, #0x8]
10070ccb4:     	ldr	x8, [x8, #0x30]
10070ccb8:     	mov	x0, x27
10070ccbc:     	blr	x8
10070ccc0:     	ldr	x8, [x21]
10070ccc4:     	subs	x8, x8, #0x1
10070ccc8:     	str	x8, [x21]
10070cccc:     	b.ne	0x10070ca70 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3f70>
10070ccd0:     	ldr	x8, [x21, #0x8]
10070ccd4:     	ldr	x8, [x8, #0x30]
10070ccd8:     	mov	x0, x21
10070ccdc:     	blr	x8
10070cce0:     	cbnz	x22, 0x10070ca74 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3f74>
10070cce4:     	ldr	x9, [sp, #0x138]
10070cce8:     	ldr	q0, [x9, #0x60]
10070ccec:     	stur	q0, [x29, #-0xc0]
10070ccf0:     	ldr	x8, [x9, #0x70]
10070ccf4:     	stur	x8, [x29, #-0xb0]
10070ccf8:     	stp	xzr, xzr, [x9, #0x68]
10070ccfc:     	str	xzr, [x9, #0x60]
10070cd00:     	mov	w19, #0x52              ; =82
10070cd04:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070cd08:     	mov	w8, #0x5c               ; =92
10070cd0c:     	ldr	x9, [sp, #0xd8]
10070cd10:     	str	w8, [x9, #0x28]
10070cd14:     	ldr	x2, [x27, #0x230]
10070cd18:     	ldr	x0, [sp, #0x138]
10070cd1c:     	ldr	x1, [sp, #0xc8]
10070cd20:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10070cd24:     	cbz	x0, 0x10070ce08 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4308>
10070cd28:     	ldr	x8, [x0]
10070cd2c:     	subs	x8, x8, #0x1
10070cd30:     	str	x8, [x0]
10070cd34:     	b.ne	0x10070cd44 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4244>
10070cd38:     	ldr	x8, [x0, #0x8]
10070cd3c:     	ldr	x8, [x8, #0x30]
10070cd40:     	blr	x8
10070cd44:     	ldr	x0, [sp, #0x130]
10070cd48:     	bl	0x100707628 <_CHECK_IF_TRUE>
10070cd4c:     	cbz	w0, 0x10070ce48 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4348>
10070cd50:     	cmn	w0, #0x1
10070cd54:     	b.ne	0x10070ce2c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x432c>
10070cd58:     	ldr	x9, [sp, #0x138]
10070cd5c:     	ldr	q0, [x9, #0x60]
10070cd60:     	stur	q0, [x29, #-0xc0]
10070cd64:     	ldr	x8, [x9, #0x70]
10070cd68:     	stur	x8, [x29, #-0xb0]
10070cd6c:     	stp	xzr, xzr, [x9, #0x68]
10070cd70:     	str	xzr, [x9, #0x60]
10070cd74:     	mov	w1, #0x5d               ; =93
10070cd78:     	b	0x10070d27c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x477c>
10070cd7c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070cd80:     	ldr	x2, [x8, #0x2c0]
10070cd84:     	sub	x1, x29, #0xc0
10070cd88:     	ldr	x0, [sp, #0x138]
10070cd8c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070cd90:     	b	0x10070c5bc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3abc>
10070cd94:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070cd98:     	ldr	x2, [x8, #0x420]
10070cd9c:     	ldr	x0, [sp, #0x138]
10070cda0:     	ldr	x1, [sp, #0x108]
10070cda4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070cda8:     	cbz	x0, 0x10070cde4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x42e4>
10070cdac:     	mov	x21, x0
10070cdb0:     	bl	0x100707628 <_CHECK_IF_TRUE>
10070cdb4:     	mov	x19, x0
10070cdb8:     	ldr	x8, [x21]
10070cdbc:     	subs	x8, x8, #0x1
10070cdc0:     	str	x8, [x21]
10070cdc4:     	b.ne	0x10070cdd8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x42d8>
10070cdc8:     	ldr	x8, [x21, #0x8]
10070cdcc:     	ldr	x8, [x8, #0x30]
10070cdd0:     	mov	x0, x21
10070cdd4:     	blr	x8
10070cdd8:     	cbz	w19, 0x10070d2a0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x47a0>
10070cddc:     	cmn	w19, #0x1
10070cde0:     	b.ne	0x10070c1bc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x36bc>
10070cde4:     	ldr	x9, [sp, #0x138]
10070cde8:     	ldr	q0, [x9, #0x60]
10070cdec:     	stur	q0, [x29, #-0xc0]
10070cdf0:     	ldr	x8, [x9, #0x70]
10070cdf4:     	stur	x8, [x29, #-0xb0]
10070cdf8:     	stp	xzr, xzr, [x9, #0x68]
10070cdfc:     	str	xzr, [x9, #0x60]
10070ce00:     	mov	w19, #0x53              ; =83
10070ce04:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070ce08:     	ldr	x9, [sp, #0x138]
10070ce0c:     	ldr	q0, [x9, #0x60]
10070ce10:     	stur	q0, [x29, #-0xc0]
10070ce14:     	ldr	x8, [x9, #0x70]
10070ce18:     	stur	x8, [x29, #-0xb0]
10070ce1c:     	stp	xzr, xzr, [x9, #0x68]
10070ce20:     	str	xzr, [x9, #0x60]
10070ce24:     	mov	w1, #0x5c               ; =92
10070ce28:     	b	0x10070d27c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x477c>
10070ce2c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070ce30:     	ldr	x2, [x8, #0x1e0]
10070ce34:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070ce38:     	ldr	x3, [x3, #0x388]
10070ce3c:     	ldp	x1, x0, [sp, #0x130]
10070ce40:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10070ce44:     	tbz	w0, #0x0, 0x10070d25c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x475c>
10070ce48:     	ldr	x8, [sp, #0x138]
10070ce4c:     	ldr	x0, [x8, #0x38]
10070ce50:     	bl	0x100705834 <_popFrameStack>
10070ce54:     	ldr	x9, [sp, #0xe8]
10070ce58:     	ldr	x8, [x9]
10070ce5c:     	subs	x8, x8, #0x1
10070ce60:     	str	x8, [x9]
10070ce64:     	b.eq	0x10070cec0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x43c0>
10070ce68:     	ldr	x9, [sp, #0xf8]
10070ce6c:     	ldr	x8, [x9]
10070ce70:     	subs	x8, x8, #0x1
10070ce74:     	str	x8, [x9]
10070ce78:     	b.eq	0x10070cee4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x43e4>
10070ce7c:     	ldr	x9, [sp, #0xe0]
10070ce80:     	ldr	x8, [x9]
10070ce84:     	subs	x8, x8, #0x1
10070ce88:     	str	x8, [x9]
10070ce8c:     	b.eq	0x10070cf08 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4408>
10070ce90:     	ldr	x8, [x28]
10070ce94:     	subs	x8, x8, #0x1
10070ce98:     	str	x8, [x28]
10070ce9c:     	b.eq	0x10070cf28 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4428>
10070cea0:     	ldr	x9, [sp, #0xc8]
10070cea4:     	ldr	x8, [x9]
10070cea8:     	subs	x8, x8, #0x1
10070ceac:     	str	x8, [x9]
10070ceb0:     	b.eq	0x10070cf4c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x444c>
10070ceb4:     	ldr	x8, [sp, #0xd0]
10070ceb8:     	cbnz	x8, 0x10070cf64 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4464>
10070cebc:     	b	0x10070cf88 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4488>
10070cec0:     	ldr	x0, [sp, #0xe8]
10070cec4:     	ldr	x8, [x0, #0x8]
10070cec8:     	ldr	x8, [x8, #0x30]
10070cecc:     	blr	x8
10070ced0:     	ldr	x9, [sp, #0xf8]
10070ced4:     	ldr	x8, [x9]
10070ced8:     	subs	x8, x8, #0x1
10070cedc:     	str	x8, [x9]
10070cee0:     	b.ne	0x10070ce7c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x437c>
10070cee4:     	ldr	x0, [sp, #0xf8]
10070cee8:     	ldr	x8, [x0, #0x8]
10070ceec:     	ldr	x8, [x8, #0x30]
10070cef0:     	blr	x8
10070cef4:     	ldr	x9, [sp, #0xe0]
10070cef8:     	ldr	x8, [x9]
10070cefc:     	subs	x8, x8, #0x1
10070cf00:     	str	x8, [x9]
10070cf04:     	b.ne	0x10070ce90 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4390>
10070cf08:     	ldr	x0, [sp, #0xe0]
10070cf0c:     	ldr	x8, [x0, #0x8]
10070cf10:     	ldr	x8, [x8, #0x30]
10070cf14:     	blr	x8
10070cf18:     	ldr	x8, [x28]
10070cf1c:     	subs	x8, x8, #0x1
10070cf20:     	str	x8, [x28]
10070cf24:     	b.ne	0x10070cea0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x43a0>
10070cf28:     	mov	x0, x28
10070cf2c:     	ldr	x8, [x28, #0x8]
10070cf30:     	ldr	x8, [x8, #0x30]
10070cf34:     	blr	x8
10070cf38:     	ldr	x9, [sp, #0xc8]
10070cf3c:     	ldr	x8, [x9]
10070cf40:     	subs	x8, x8, #0x1
10070cf44:     	str	x8, [x9]
10070cf48:     	b.ne	0x10070ceb4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x43b4>
10070cf4c:     	ldr	x0, [sp, #0xc8]
10070cf50:     	ldr	x8, [x0, #0x8]
10070cf54:     	ldr	x8, [x8, #0x30]
10070cf58:     	blr	x8
10070cf5c:     	ldr	x8, [sp, #0xd0]
10070cf60:     	cbz	x8, 0x10070cf88 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4488>
10070cf64:     	ldr	x9, [sp, #0xd0]
10070cf68:     	ldr	x8, [x9]
10070cf6c:     	subs	x8, x8, #0x1
10070cf70:     	str	x8, [x9]
10070cf74:     	b.ne	0x10070cf88 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4488>
10070cf78:     	ldr	x0, [sp, #0xd0]
10070cf7c:     	ldr	x8, [x0, #0x8]
10070cf80:     	ldr	x8, [x8, #0x30]
10070cf84:     	blr	x8
10070cf88:     	ldr	x8, [x25]
10070cf8c:     	subs	x8, x8, #0x1
10070cf90:     	str	x8, [x25]
10070cf94:     	b.eq	0x10070cfdc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x44dc>
10070cf98:     	ldr	x9, [sp, #0x100]
10070cf9c:     	ldr	x8, [x9]
10070cfa0:     	subs	x8, x8, #0x1
10070cfa4:     	str	x8, [x9]
10070cfa8:     	b.eq	0x10070d000 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4500>
10070cfac:     	ldr	x9, [sp, #0x108]
10070cfb0:     	ldr	x8, [x9]
10070cfb4:     	subs	x8, x8, #0x1
10070cfb8:     	str	x8, [x9]
10070cfbc:     	b.eq	0x10070d024 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4524>
10070cfc0:     	ldr	x9, [sp, #0x110]
10070cfc4:     	ldr	x8, [x9]
10070cfc8:     	subs	x8, x8, #0x1
10070cfcc:     	str	x8, [x9]
10070cfd0:     	b.eq	0x10070d048 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4548>
10070cfd4:     	cbnz	x24, 0x10070d05c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x455c>
10070cfd8:     	b	0x10070d07c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x457c>
10070cfdc:     	ldr	x8, [x25, #0x8]
10070cfe0:     	ldr	x8, [x8, #0x30]
10070cfe4:     	mov	x0, x25
10070cfe8:     	blr	x8
10070cfec:     	ldr	x9, [sp, #0x100]
10070cff0:     	ldr	x8, [x9]
10070cff4:     	subs	x8, x8, #0x1
10070cff8:     	str	x8, [x9]
10070cffc:     	b.ne	0x10070cfac <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x44ac>
10070d000:     	ldr	x0, [sp, #0x100]
10070d004:     	ldr	x8, [x0, #0x8]
10070d008:     	ldr	x8, [x8, #0x30]
10070d00c:     	blr	x8
10070d010:     	ldr	x9, [sp, #0x108]
10070d014:     	ldr	x8, [x9]
10070d018:     	subs	x8, x8, #0x1
10070d01c:     	str	x8, [x9]
10070d020:     	b.ne	0x10070cfc0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x44c0>
10070d024:     	ldr	x0, [sp, #0x108]
10070d028:     	ldr	x8, [x0, #0x8]
10070d02c:     	ldr	x8, [x8, #0x30]
10070d030:     	blr	x8
10070d034:     	ldr	x9, [sp, #0x110]
10070d038:     	ldr	x8, [x9]
10070d03c:     	subs	x8, x8, #0x1
10070d040:     	str	x8, [x9]
10070d044:     	b.ne	0x10070cfd4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x44d4>
10070d048:     	ldr	x0, [sp, #0x110]
10070d04c:     	ldr	x8, [x0, #0x8]
10070d050:     	ldr	x8, [x8, #0x30]
10070d054:     	blr	x8
10070d058:     	cbz	x24, 0x10070d07c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x457c>
10070d05c:     	ldr	x8, [x24]
10070d060:     	subs	x8, x8, #0x1
10070d064:     	str	x8, [x24]
10070d068:     	b.ne	0x10070d07c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x457c>
10070d06c:     	ldr	x8, [x24, #0x8]
10070d070:     	ldr	x8, [x8, #0x30]
10070d074:     	mov	x0, x24
10070d078:     	blr	x8
10070d07c:     	cbz	x23, 0x10070d0a0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x45a0>
10070d080:     	ldr	x8, [x23]
10070d084:     	subs	x8, x8, #0x1
10070d088:     	str	x8, [x23]
10070d08c:     	b.ne	0x10070d0a0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x45a0>
10070d090:     	ldr	x8, [x23, #0x8]
10070d094:     	ldr	x8, [x8, #0x30]
10070d098:     	mov	x0, x23
10070d09c:     	blr	x8
10070d0a0:     	ldr	x8, [x26]
10070d0a4:     	subs	x8, x8, #0x1
10070d0a8:     	str	x8, [x26]
10070d0ac:     	b.eq	0x10070d140 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4640>
10070d0b0:     	ldr	x9, [sp, #0x148]
10070d0b4:     	ldr	x8, [x9]
10070d0b8:     	subs	x8, x8, #0x1
10070d0bc:     	str	x8, [x9]
10070d0c0:     	b.eq	0x10070d164 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4664>
10070d0c4:     	ldr	x9, [sp, #0x140]
10070d0c8:     	ldr	x8, [x9]
10070d0cc:     	subs	x8, x8, #0x1
10070d0d0:     	str	x8, [x9]
10070d0d4:     	b.eq	0x10070d188 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4688>
10070d0d8:     	ldr	x9, [sp, #0x120]
10070d0dc:     	ldr	x8, [x9]
10070d0e0:     	subs	x8, x8, #0x1
10070d0e4:     	str	x8, [x9]
10070d0e8:     	b.eq	0x10070d1ac <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x46ac>
10070d0ec:     	ldr	x9, [sp, #0x128]
10070d0f0:     	ldr	x8, [x9]
10070d0f4:     	subs	x8, x8, #0x1
10070d0f8:     	str	x8, [x9]
10070d0fc:     	b.eq	0x10070d1d0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x46d0>
10070d100:     	ldr	x9, [sp, #0xf0]
10070d104:     	ldr	x8, [x9]
10070d108:     	subs	x8, x8, #0x1
10070d10c:     	str	x8, [x9]
10070d110:     	b.eq	0x10070d1f4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x46f4>
10070d114:     	ldr	x9, [sp, #0x130]
10070d118:     	ldr	x8, [x9]
10070d11c:     	subs	x8, x8, #0x1
10070d120:     	str	x8, [x9]
10070d124:     	b.eq	0x10070d218 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4718>
10070d128:     	ldr	x19, [sp, #0x118]
10070d12c:     	ldr	x8, [x19]
10070d130:     	subs	x8, x8, #0x1
10070d134:     	str	x8, [x19]
10070d138:     	b.ne	0x1007098c8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xdc8>
10070d13c:     	b	0x1007098b8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xdb8>
10070d140:     	mov	x0, x26
10070d144:     	ldr	x8, [x26, #0x8]
10070d148:     	ldr	x8, [x8, #0x30]
10070d14c:     	blr	x8
10070d150:     	ldr	x9, [sp, #0x148]
10070d154:     	ldr	x8, [x9]
10070d158:     	subs	x8, x8, #0x1
10070d15c:     	str	x8, [x9]
10070d160:     	b.ne	0x10070d0c4 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x45c4>
10070d164:     	ldr	x0, [sp, #0x148]
10070d168:     	ldr	x8, [x0, #0x8]
10070d16c:     	ldr	x8, [x8, #0x30]
10070d170:     	blr	x8
10070d174:     	ldr	x9, [sp, #0x140]
10070d178:     	ldr	x8, [x9]
10070d17c:     	subs	x8, x8, #0x1
10070d180:     	str	x8, [x9]
10070d184:     	b.ne	0x10070d0d8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x45d8>
10070d188:     	ldr	x0, [sp, #0x140]
10070d18c:     	ldr	x8, [x0, #0x8]
10070d190:     	ldr	x8, [x8, #0x30]
10070d194:     	blr	x8
10070d198:     	ldr	x9, [sp, #0x120]
10070d19c:     	ldr	x8, [x9]
10070d1a0:     	subs	x8, x8, #0x1
10070d1a4:     	str	x8, [x9]
10070d1a8:     	b.ne	0x10070d0ec <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x45ec>
10070d1ac:     	mov	x0, x9
10070d1b0:     	ldr	x8, [x9, #0x8]
10070d1b4:     	ldr	x8, [x8, #0x30]
10070d1b8:     	blr	x8
10070d1bc:     	ldr	x9, [sp, #0x128]
10070d1c0:     	ldr	x8, [x9]
10070d1c4:     	subs	x8, x8, #0x1
10070d1c8:     	str	x8, [x9]
10070d1cc:     	b.ne	0x10070d100 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4600>
10070d1d0:     	mov	x0, x9
10070d1d4:     	ldr	x8, [x9, #0x8]
10070d1d8:     	ldr	x8, [x8, #0x30]
10070d1dc:     	blr	x8
10070d1e0:     	ldr	x9, [sp, #0xf0]
10070d1e4:     	ldr	x8, [x9]
10070d1e8:     	subs	x8, x8, #0x1
10070d1ec:     	str	x8, [x9]
10070d1f0:     	b.ne	0x10070d114 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4614>
10070d1f4:     	ldr	x0, [sp, #0xf0]
10070d1f8:     	ldr	x8, [x0, #0x8]
10070d1fc:     	ldr	x8, [x8, #0x30]
10070d200:     	blr	x8
10070d204:     	ldr	x9, [sp, #0x130]
10070d208:     	ldr	x8, [x9]
10070d20c:     	subs	x8, x8, #0x1
10070d210:     	str	x8, [x9]
10070d214:     	b.ne	0x10070d128 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4628>
10070d218:     	ldr	x0, [sp, #0x130]
10070d21c:     	ldr	x8, [x0, #0x8]
10070d220:     	ldr	x8, [x8, #0x30]
10070d224:     	blr	x8
10070d228:     	ldr	x19, [sp, #0x118]
10070d22c:     	ldr	x8, [x19]
10070d230:     	subs	x8, x8, #0x1
10070d234:     	str	x8, [x19]
10070d238:     	b.ne	0x1007098c8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xdc8>
10070d23c:     	b	0x1007098b8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0xdb8>
10070d240:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070d244:     	ldr	x2, [x8, #0x28]
10070d248:     	sub	x1, x29, #0xc0
10070d24c:     	ldr	x0, [sp, #0x138]
10070d250:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070d254:     	mov	w19, #0x50              ; =80
10070d258:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070d25c:     	ldr	x9, [sp, #0x138]
10070d260:     	ldr	q0, [x9, #0x60]
10070d264:     	stur	q0, [x29, #-0xc0]
10070d268:     	ldr	x8, [x9, #0x70]
10070d26c:     	stur	x8, [x29, #-0xb0]
10070d270:     	stp	xzr, xzr, [x9, #0x68]
10070d274:     	str	xzr, [x9, #0x60]
10070d278:     	mov	w1, #0x5e               ; =94
10070d27c:     	ldp	x20, x19, [sp, #0xc8]
10070d280:     	ldp	x9, x11, [sp, #0xe0]
10070d284:     	ldp	x10, x15, [sp, #0xf8]
10070d288:     	mov	x12, x24
10070d28c:     	ldr	x0, [sp, #0xd8]
10070d290:     	ldp	x13, x24, [sp, #0x108]
10070d294:     	mov	x14, x23
10070d298:     	mov	x16, x26
10070d29c:     	b	0x1007093c8 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x8c8>
10070d2a0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070d2a4:     	ldr	x2, [x8, #0x1e0]
10070d2a8:     	ldp	x1, x0, [sp, #0x130]
10070d2ac:     	mov	x3, x20
10070d2b0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10070d2b4:     	tbz	w0, #0x0, 0x10070d368 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4868>
10070d2b8:     	bl	0x10070d51c <_module_var_accessor_backend$services$canvas_collaboration$network$time>
10070d2bc:     	cbz	x0, 0x10070d3dc <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x48dc>
10070d2c0:     	mov	x1, x0
10070d2c4:     	mov	w8, #0x55               ; =85
10070d2c8:     	ldr	x9, [sp, #0xd8]
10070d2cc:     	str	w8, [x9, #0x28]
10070d2d0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070d2d4:     	ldr	x2, [x8, #0x1f0]
10070d2d8:     	ldr	x0, [sp, #0x138]
10070d2dc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10070d2e0:     	cbz	x0, 0x10070d38c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x488c>
10070d2e4:     	mov	x21, x0
10070d2e8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070d2ec:     	ldr	x2, [x8, #0x1f8]
10070d2f0:     	ldp	x1, x0, [sp, #0x130]
10070d2f4:     	mov	x3, x21
10070d2f8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10070d2fc:     	mov	x19, x0
10070d300:     	ldr	x8, [x21]
10070d304:     	subs	x8, x8, #0x1
10070d308:     	str	x8, [x21]
10070d30c:     	b.ne	0x10070d320 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x4820>
10070d310:     	ldr	x8, [x21, #0x8]
10070d314:     	ldr	x8, [x8, #0x30]
10070d318:     	mov	x0, x21
10070d31c:     	blr	x8
10070d320:     	tbz	w19, #0x0, 0x10070d38c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x488c>
10070d324:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070d328:     	ldr	x9, [x9, #0x388]
10070d32c:     	ldr	x8, [x9]
10070d330:     	add	x8, x8, #0x1
10070d334:     	str	x8, [x9]
10070d338:     	ldr	x8, [x20]
10070d33c:     	subs	x8, x8, #0x1
10070d340:     	str	x8, [x20]
10070d344:     	b.ne	0x10070c1c0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x36c0>
10070d348:     	ldr	x8, [x20, #0x8]
10070d34c:     	ldr	x8, [x8, #0x30]
10070d350:     	mov	x0, x20
10070d354:     	blr	x8
10070d358:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070d35c:     	ldr	x8, [x8, #0x388]
10070d360:     	str	x8, [sp, #0xc8]
10070d364:     	b	0x10070c1c0 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x36c0>
10070d368:     	ldr	x9, [sp, #0x138]
10070d36c:     	ldr	q0, [x9, #0x60]
10070d370:     	stur	q0, [x29, #-0xc0]
10070d374:     	ldr	x8, [x9, #0x70]
10070d378:     	stur	x8, [x29, #-0xb0]
10070d37c:     	stp	xzr, xzr, [x9, #0x68]
10070d380:     	str	xzr, [x9, #0x60]
10070d384:     	mov	w19, #0x54              ; =84
10070d388:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070d38c:     	ldr	x9, [sp, #0x138]
10070d390:     	ldr	q0, [x9, #0x60]
10070d394:     	stur	q0, [x29, #-0xc0]
10070d398:     	ldr	x8, [x9, #0x70]
10070d39c:     	stur	x8, [x29, #-0xb0]
10070d3a0:     	stp	xzr, xzr, [x9, #0x68]
10070d3a4:     	str	xzr, [x9, #0x60]
10070d3a8:     	mov	w19, #0x55              ; =85
10070d3ac:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070d3b0:     	mov	w19, #0x4c              ; =76
10070d3b4:     	ldur	x8, [x29, #-0xb0]
10070d3b8:     	cbnz	x8, 0x10070c820 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3d20>
10070d3bc:     	b	0x10070c83c <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x3d3c>
10070d3c0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070d3c4:     	ldr	x2, [x8, #0x80]
10070d3c8:     	sub	x1, x29, #0xc0
10070d3cc:     	ldr	x0, [sp, #0x138]
10070d3d0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070d3d4:     	mov	w19, #0x52              ; =82
10070d3d8:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>
10070d3dc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070d3e0:     	ldr	x2, [x8, #0x1e8]
10070d3e4:     	sub	x1, x29, #0xc0
10070d3e8:     	ldr	x0, [sp, #0x138]
10070d3ec:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070d3f0:     	mov	w19, #0x55              ; =85
10070d3f4:     	b	0x10070ae18 <_impl_backend$services$canvas_collaboration$network$$$function__2_pinned_request+0x2318>

000000010070ddb0 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__>:
10070ddb0:     	sub	sp, sp, #0x60
10070ddb4:     	stp	x24, x23, [sp, #0x20]
10070ddb8:     	stp	x22, x21, [sp, #0x30]
10070ddbc:     	stp	x20, x19, [sp, #0x40]
10070ddc0:     	stp	x29, x30, [sp, #0x50]
10070ddc4:     	add	x29, sp, #0x50
10070ddc8:     	mov	x20, x0
10070ddcc:     	ldr	x19, [x2]
10070ddd0:     	adrp	x24, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070ddd4:     	ldr	x21, [x24, #0x8]
10070ddd8:     	cbz	x21, 0x10070de18 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x68>
10070dddc:     	ldr	x8, [x21]
10070dde0:     	cmp	x8, #0x2
10070dde4:     	b.lt	0x10070ddf4 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x44>
10070dde8:     	sub	x8, x8, #0x1
10070ddec:     	str	x8, [x21]
10070ddf0:     	b	0x10070de18 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x68>
10070ddf4:     	ldr	x9, [x21, #0x10]
10070ddf8:     	cbz	x9, 0x10070de40 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x90>
10070ddfc:     	subs	x8, x8, #0x1
10070de00:     	str	x8, [x21]
10070de04:     	b.ne	0x10070de18 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x68>
10070de08:     	ldr	x8, [x21, #0x8]
10070de0c:     	ldr	x8, [x8, #0x30]
10070de10:     	mov	x0, x21
10070de14:     	blr	x8
10070de18:     	adrp	x22, 0x1025fe000 <__MergedGlobals.106+0x340>
10070de1c:     	add	x22, x22, #0xf58
10070de20:     	ldr	x1, [x22]
10070de24:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10070de28:     	ldr	x2, [x8, #0x9e0]
10070de2c:     	mov	x0, x20
10070de30:     	mov	w3, #0x8                ; =8
10070de34:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10070de38:     	mov	x21, x0
10070de3c:     	str	x0, [x22, #0xb0]
10070de40:     	ldr	x9, [x20, #0x38]
10070de44:     	add	x10, x21, #0x58
10070de48:     	ldr	x8, [x9, #0x8]
10070de4c:     	str	x8, [x21, #0x88]
10070de50:     	str	x10, [x9, #0x8]
10070de54:     	cbz	x8, 0x10070dea0 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0xf0>
10070de58:     	ldrb	w9, [x8, #0x45]
10070de5c:     	cmp	w9, #0x1
10070de60:     	b.eq	0x10070de80 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0xd0>
10070de64:     	ldr	x9, [x8, #0x38]
10070de68:     	ldr	x10, [x8, #0x20]
10070de6c:     	ldrsw	x11, [x10, #0xa8]
10070de70:     	add	x10, x10, x11, lsl #1
10070de74:     	add	x10, x10, #0xb8
10070de78:     	cmp	x9, x10
10070de7c:     	b.lo	0x10070dea0 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0xf0>
10070de80:     	ldr	x9, [x21, #0x80]
10070de84:     	cbz	x9, 0x10070dea0 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0xf0>
10070de88:     	ldr	x8, [x8, #0x28]
10070de8c:     	str	x8, [x9, #0x10]
10070de90:     	cbz	x8, 0x10070dea0 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0xf0>
10070de94:     	ldr	x9, [x8]
10070de98:     	add	x9, x9, #0x1
10070de9c:     	str	x9, [x8]
10070dea0:     	str	wzr, [x21, #0x40]
10070dea4:     	ldr	x8, [x21]
10070dea8:     	add	x8, x8, #0x1
10070deac:     	str	x8, [x21]
10070deb0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070deb4:     	ldr	x2, [x8, #0x1e0]
10070deb8:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070debc:     	ldr	x22, [x22, #0x388]
10070dec0:     	mov	x0, x20
10070dec4:     	mov	x1, x19
10070dec8:     	mov	x3, x22
10070decc:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10070ded0:     	cbz	w0, 0x10070df8c <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x1dc>
10070ded4:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070ded8:     	ldr	x2, [x8, #0x158]
10070dedc:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070dee0:     	ldr	x3, [x3, #0x380]
10070dee4:     	mov	x0, x20
10070dee8:     	mov	x1, x19
10070deec:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10070def0:     	cbz	w0, 0x10070dfac <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x1fc>
10070def4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10070def8:     	add	x8, x8, #0xf78
10070defc:     	ldr	x3, [x8, #0x10]
10070df00:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070df04:     	ldr	x2, [x8, #0x1f8]
10070df08:     	mov	x0, x20
10070df0c:     	mov	x1, x19
10070df10:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10070df14:     	cbz	w0, 0x10070e008 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x258>
10070df18:     	ldr	x8, [x20, #0x38]
10070df1c:     	ldr	x9, [x8, #0x8]
10070df20:     	ldp	x20, x9, [x9, #0x28]
10070df24:     	str	x9, [x8, #0x8]
10070df28:     	mov	w8, #-0x1               ; =-1
10070df2c:     	str	w8, [x20, #0x40]
10070df30:     	ldr	x0, [x20, #0x10]
10070df34:     	cbz	x0, 0x10070df58 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x1a8>
10070df38:     	str	xzr, [x20, #0x10]
10070df3c:     	ldr	x8, [x0]
10070df40:     	subs	x8, x8, #0x1
10070df44:     	str	x8, [x0]
10070df48:     	b.ne	0x10070df58 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x1a8>
10070df4c:     	ldr	x8, [x0, #0x8]
10070df50:     	ldr	x8, [x8, #0x30]
10070df54:     	blr	x8
10070df58:     	ldr	x8, [x20]
10070df5c:     	subs	x8, x8, #0x1
10070df60:     	str	x8, [x20]
10070df64:     	b.ne	0x10070df78 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x1c8>
10070df68:     	ldr	x8, [x20, #0x8]
10070df6c:     	ldr	x8, [x8, #0x30]
10070df70:     	mov	x0, x20
10070df74:     	blr	x8
10070df78:     	str	xzr, [x20, #0x88]
10070df7c:     	ldr	x8, [x22]
10070df80:     	add	x8, x8, #0x1
10070df84:     	str	x8, [x22]
10070df88:     	b	0x10070e194 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x3e4>
10070df8c:     	mov	w1, #0x64               ; =100
10070df90:     	ldr	q0, [x20, #0x60]
10070df94:     	str	q0, [sp, #0x10]
10070df98:     	ldr	x23, [x20, #0x70]
10070df9c:     	stp	xzr, xzr, [x20, #0x68]
10070dfa0:     	str	xzr, [x20, #0x60]
10070dfa4:     	cbnz	x23, 0x10070dfc8 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x218>
10070dfa8:     	b	0x10070e024 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x274>
10070dfac:     	mov	w1, #0x65               ; =101
10070dfb0:     	ldr	q0, [x20, #0x60]
10070dfb4:     	str	q0, [sp, #0x10]
10070dfb8:     	ldr	x23, [x20, #0x70]
10070dfbc:     	stp	xzr, xzr, [x20, #0x68]
10070dfc0:     	str	xzr, [x20, #0x60]
10070dfc4:     	cbz	x23, 0x10070e024 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x274>
10070dfc8:     	ldr	x8, [x23, #0x18]
10070dfcc:     	cmp	x8, x21
10070dfd0:     	b.eq	0x10070e000 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x250>
10070dfd4:     	mov	x0, x21
10070dfd8:     	bl	0x102443930 <_MAKE_TRACEBACK>
10070dfdc:     	mov	x22, x0
10070dfe0:     	str	x23, [x0, #0x10]
10070dfe4:     	ldr	x8, [x23]
10070dfe8:     	cbnz	x8, 0x10070e030 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x280>
10070dfec:     	ldr	x8, [x23, #0x8]
10070dff0:     	ldr	x8, [x8, #0x30]
10070dff4:     	mov	x0, x23
10070dff8:     	blr	x8
10070dffc:     	b	0x10070e030 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x280>
10070e000:     	mov	x22, x23
10070e004:     	b	0x10070e030 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x280>
10070e008:     	mov	w1, #0x66               ; =102
10070e00c:     	ldr	q0, [x20, #0x60]
10070e010:     	str	q0, [sp, #0x10]
10070e014:     	ldr	x23, [x20, #0x70]
10070e018:     	stp	xzr, xzr, [x20, #0x68]
10070e01c:     	str	xzr, [x20, #0x60]
10070e020:     	cbnz	x23, 0x10070dfc8 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x218>
10070e024:     	mov	x0, x21
10070e028:     	bl	0x102443930 <_MAKE_TRACEBACK>
10070e02c:     	mov	x22, x0
10070e030:     	str	x19, [sp]
10070e034:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10070e038:     	add	x1, x1, #0xb26
10070e03c:     	mov	x0, x21
10070e040:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10070e044:     	ldr	x0, [x24, #0x8]
10070e048:     	cmp	x21, x0
10070e04c:     	b.ne	0x10070e070 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x2c0>
10070e050:     	ldr	x8, [x0]
10070e054:     	subs	x8, x8, #0x1
10070e058:     	str	x8, [x0]
10070e05c:     	b.ne	0x10070e06c <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x2bc>
10070e060:     	ldr	x8, [x0, #0x8]
10070e064:     	ldr	x8, [x8, #0x30]
10070e068:     	blr	x8
10070e06c:     	str	xzr, [x24, #0x8]
10070e070:     	ldr	x8, [x20, #0x38]
10070e074:     	ldr	x9, [x8, #0x8]
10070e078:     	ldp	x21, x9, [x9, #0x28]
10070e07c:     	str	x9, [x8, #0x8]
10070e080:     	mov	w8, #-0x1               ; =-1
10070e084:     	str	w8, [x21, #0x40]
10070e088:     	ldr	x0, [x21, #0x10]
10070e08c:     	cbz	x0, 0x10070e0a4 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x2f4>
10070e090:     	str	xzr, [x21, #0x10]
10070e094:     	ldr	x8, [x0]
10070e098:     	subs	x8, x8, #0x1
10070e09c:     	str	x8, [x0]
10070e0a0:     	b.eq	0x10070e0e4 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x334>
10070e0a4:     	ldr	x8, [x21]
10070e0a8:     	subs	x8, x8, #0x1
10070e0ac:     	str	x8, [x21]
10070e0b0:     	b.eq	0x10070e100 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x350>
10070e0b4:     	str	xzr, [x21, #0x88]
10070e0b8:     	ldr	x8, [x19]
10070e0bc:     	subs	x8, x8, #0x1
10070e0c0:     	str	x8, [x19]
10070e0c4:     	b.eq	0x10070e124 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x374>
10070e0c8:     	ldp	x0, x21, [x20, #0x60]
10070e0cc:     	ldr	x19, [x20, #0x70]
10070e0d0:     	ldr	q0, [sp, #0x10]
10070e0d4:     	str	q0, [x20, #0x60]
10070e0d8:     	str	x22, [x20, #0x70]
10070e0dc:     	cbnz	x0, 0x10070e14c <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x39c>
10070e0e0:     	b	0x10070e168 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x3b8>
10070e0e4:     	ldr	x8, [x0, #0x8]
10070e0e8:     	ldr	x8, [x8, #0x30]
10070e0ec:     	blr	x8
10070e0f0:     	ldr	x8, [x21]
10070e0f4:     	subs	x8, x8, #0x1
10070e0f8:     	str	x8, [x21]
10070e0fc:     	b.ne	0x10070e0b4 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x304>
10070e100:     	ldr	x8, [x21, #0x8]
10070e104:     	ldr	x8, [x8, #0x30]
10070e108:     	mov	x0, x21
10070e10c:     	blr	x8
10070e110:     	str	xzr, [x21, #0x88]
10070e114:     	ldr	x8, [x19]
10070e118:     	subs	x8, x8, #0x1
10070e11c:     	str	x8, [x19]
10070e120:     	b.ne	0x10070e0c8 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x318>
10070e124:     	ldr	x8, [x19, #0x8]
10070e128:     	ldr	x8, [x8, #0x30]
10070e12c:     	mov	x0, x19
10070e130:     	blr	x8
10070e134:     	ldp	x0, x21, [x20, #0x60]
10070e138:     	ldr	x19, [x20, #0x70]
10070e13c:     	ldr	q0, [sp, #0x10]
10070e140:     	str	q0, [x20, #0x60]
10070e144:     	str	x22, [x20, #0x70]
10070e148:     	cbz	x0, 0x10070e168 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x3b8>
10070e14c:     	ldr	x8, [x0]
10070e150:     	subs	x8, x8, #0x1
10070e154:     	str	x8, [x0]
10070e158:     	b.ne	0x10070e168 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x3b8>
10070e15c:     	ldr	x8, [x0, #0x8]
10070e160:     	ldr	x8, [x8, #0x30]
10070e164:     	blr	x8
10070e168:     	cbz	x21, 0x10070e18c <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x3dc>
10070e16c:     	ldr	x8, [x21]
10070e170:     	subs	x8, x8, #0x1
10070e174:     	str	x8, [x21]
10070e178:     	b.ne	0x10070e18c <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x3dc>
10070e17c:     	ldr	x8, [x21, #0x8]
10070e180:     	ldr	x8, [x8, #0x30]
10070e184:     	mov	x0, x21
10070e188:     	blr	x8
10070e18c:     	mov	x22, #0x0               ; =0
10070e190:     	cbz	x19, 0x10070e1b4 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x404>
10070e194:     	ldr	x8, [x19]
10070e198:     	subs	x8, x8, #0x1
10070e19c:     	str	x8, [x19]
10070e1a0:     	b.ne	0x10070e1b4 <_impl_backend$services$canvas_collaboration$network$$$function__3___init__+0x404>
10070e1a4:     	ldr	x8, [x19, #0x8]
10070e1a8:     	ldr	x8, [x8, #0x30]
10070e1ac:     	mov	x0, x19
10070e1b0:     	blr	x8
10070e1b4:     	mov	x0, x22
10070e1b8:     	ldp	x29, x30, [sp, #0x50]
10070e1bc:     	ldp	x20, x19, [sp, #0x40]
10070e1c0:     	ldp	x22, x21, [sp, #0x30]
10070e1c4:     	ldp	x24, x23, [sp, #0x20]
10070e1c8:     	add	sp, sp, #0x60
10070e1cc:     	ret

000000010070e1d0 <_impl_backend$services$canvas_collaboration$network$$$function__4_close>:
10070e1d0:     	sub	sp, sp, #0xc0
10070e1d4:     	stp	x26, x25, [sp, #0x70]
10070e1d8:     	stp	x24, x23, [sp, #0x80]
10070e1dc:     	stp	x22, x21, [sp, #0x90]
10070e1e0:     	stp	x20, x19, [sp, #0xa0]
10070e1e4:     	stp	x29, x30, [sp, #0xb0]
10070e1e8:     	add	x29, sp, #0xb0
10070e1ec:     	mov	x20, x0
10070e1f0:     	ldr	x19, [x2]
10070e1f4:     	stp	xzr, xzr, [sp, #0x50]
10070e1f8:     	str	xzr, [sp, #0x60]
10070e1fc:     	adrp	x24, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070e200:     	ldr	x21, [x24, #0x10]
10070e204:     	cbz	x21, 0x10070e244 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x74>
10070e208:     	ldr	x8, [x21]
10070e20c:     	cmp	x8, #0x2
10070e210:     	b.lt	0x10070e220 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x50>
10070e214:     	sub	x8, x8, #0x1
10070e218:     	str	x8, [x21]
10070e21c:     	b	0x10070e244 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x74>
10070e220:     	ldr	x9, [x21, #0x10]
10070e224:     	cbz	x9, 0x10070e26c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x9c>
10070e228:     	subs	x8, x8, #0x1
10070e22c:     	str	x8, [x21]
10070e230:     	b.ne	0x10070e244 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x74>
10070e234:     	ldr	x8, [x21, #0x8]
10070e238:     	ldr	x8, [x8, #0x30]
10070e23c:     	mov	x0, x21
10070e240:     	blr	x8
10070e244:     	adrp	x22, 0x1025fe000 <__MergedGlobals.106+0x340>
10070e248:     	add	x22, x22, #0xf60
10070e24c:     	ldr	x1, [x22]
10070e250:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10070e254:     	ldr	x2, [x8, #0x9e0]
10070e258:     	mov	x0, x20
10070e25c:     	mov	w3, #0x8                ; =8
10070e260:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10070e264:     	mov	x21, x0
10070e268:     	str	x0, [x22, #0xb0]
10070e26c:     	ldr	x9, [x20, #0x38]
10070e270:     	add	x10, x21, #0x58
10070e274:     	ldr	x8, [x9, #0x8]
10070e278:     	str	x8, [x21, #0x88]
10070e27c:     	str	x10, [x9, #0x8]
10070e280:     	cbz	x8, 0x10070e2cc <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0xfc>
10070e284:     	ldrb	w9, [x8, #0x45]
10070e288:     	cmp	w9, #0x1
10070e28c:     	b.eq	0x10070e2ac <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0xdc>
10070e290:     	ldr	x9, [x8, #0x38]
10070e294:     	ldr	x10, [x8, #0x20]
10070e298:     	ldrsw	x11, [x10, #0xa8]
10070e29c:     	add	x10, x10, x11, lsl #1
10070e2a0:     	add	x10, x10, #0xb8
10070e2a4:     	cmp	x9, x10
10070e2a8:     	b.lo	0x10070e2cc <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0xfc>
10070e2ac:     	ldr	x9, [x21, #0x80]
10070e2b0:     	cbz	x9, 0x10070e2cc <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0xfc>
10070e2b4:     	ldr	x8, [x8, #0x28]
10070e2b8:     	str	x8, [x9, #0x10]
10070e2bc:     	cbz	x8, 0x10070e2cc <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0xfc>
10070e2c0:     	ldr	x9, [x8]
10070e2c4:     	add	x9, x9, #0x1
10070e2c8:     	str	x9, [x8]
10070e2cc:     	str	wzr, [x21, #0x40]
10070e2d0:     	ldr	x8, [x21]
10070e2d4:     	add	x8, x8, #0x1
10070e2d8:     	str	x8, [x21]
10070e2dc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070e2e0:     	ldr	x2, [x8, #0x158]
10070e2e4:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070e2e8:     	ldr	x22, [x22, #0x3a0]
10070e2ec:     	mov	x0, x20
10070e2f0:     	mov	x1, x19
10070e2f4:     	mov	x3, x22
10070e2f8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10070e2fc:     	tbz	w0, #0x0, 0x10070e378 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x1a8>
10070e300:     	adrp	x25, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070e304:     	ldr	x2, [x25, #0x1e0]
10070e308:     	mov	x0, x20
10070e30c:     	mov	x1, x19
10070e310:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070e314:     	cbz	x0, 0x10070e39c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x1cc>
10070e318:     	cmp	x0, x22
10070e31c:     	b.eq	0x10070e448 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x278>
10070e320:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070e324:     	ldr	x8, [x8, #0x380]
10070e328:     	mov	w22, #0x1               ; =1
10070e32c:     	cmp	x0, x8
10070e330:     	b.eq	0x10070e44c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x27c>
10070e334:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070e338:     	ldr	x8, [x8, #0x388]
10070e33c:     	cmp	x0, x8
10070e340:     	b.eq	0x10070e44c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x27c>
10070e344:     	ldr	x8, [x0, #0x8]
10070e348:     	ldr	x9, [x8, #0x60]
10070e34c:     	cbz	x9, 0x10070e3c0 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x1f0>
10070e350:     	ldr	x9, [x9, #0x48]
10070e354:     	cbz	x9, 0x10070e3c0 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x1f0>
10070e358:     	mov	x23, x0
10070e35c:     	blr	x9
10070e360:     	sxtw	x8, w0
10070e364:     	cmp	x8, #0x0
10070e368:     	b.le	0x10070e400 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x230>
10070e36c:     	mov	w22, #0x0               ; =0
10070e370:     	mov	x0, x23
10070e374:     	b	0x10070e44c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x27c>
10070e378:     	ldr	q0, [x20, #0x60]
10070e37c:     	str	q0, [sp, #0x50]
10070e380:     	ldr	x22, [x20, #0x70]
10070e384:     	str	x22, [sp, #0x60]
10070e388:     	stp	xzr, xzr, [x20, #0x68]
10070e38c:     	str	xzr, [x20, #0x60]
10070e390:     	mov	w1, #0x69               ; =105
10070e394:     	cbnz	x22, 0x10070e7d4 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x604>
10070e398:     	b	0x10070e824 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x654>
10070e39c:     	ldr	q0, [x20, #0x60]
10070e3a0:     	str	q0, [sp, #0x50]
10070e3a4:     	ldr	x22, [x20, #0x70]
10070e3a8:     	str	x22, [sp, #0x60]
10070e3ac:     	stp	xzr, xzr, [x20, #0x68]
10070e3b0:     	str	xzr, [x20, #0x60]
10070e3b4:     	mov	w1, #0x6a               ; =106
10070e3b8:     	cbnz	x22, 0x10070e7d4 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x604>
10070e3bc:     	b	0x10070e824 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x654>
10070e3c0:     	ldr	x9, [x8, #0x70]
10070e3c4:     	cbz	x9, 0x10070e3dc <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x20c>
10070e3c8:     	ldr	x9, [x9]
10070e3cc:     	cbz	x9, 0x10070e3dc <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x20c>
10070e3d0:     	mov	x23, x0
10070e3d4:     	blr	x9
10070e3d8:     	b	0x10070e3f4 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x224>
10070e3dc:     	ldr	x8, [x8, #0x68]
10070e3e0:     	cbz	x8, 0x10070e448 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x278>
10070e3e4:     	ldr	x8, [x8]
10070e3e8:     	cbz	x8, 0x10070e448 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x278>
10070e3ec:     	mov	x23, x0
10070e3f0:     	blr	x8
10070e3f4:     	mov	x8, x0
10070e3f8:     	cmp	x0, #0x0
10070e3fc:     	b.gt	0x10070e36c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x19c>
10070e400:     	mov	x0, x23
10070e404:     	cbz	x8, 0x10070e44c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x27c>
10070e408:     	ldr	q0, [x20, #0x60]
10070e40c:     	str	q0, [sp, #0x50]
10070e410:     	ldr	x22, [x20, #0x70]
10070e414:     	str	x22, [sp, #0x60]
10070e418:     	stp	xzr, xzr, [x20, #0x68]
10070e41c:     	str	xzr, [x20, #0x60]
10070e420:     	ldr	x8, [x0]
10070e424:     	subs	x8, x8, #0x1
10070e428:     	str	x8, [x0]
10070e42c:     	b.ne	0x10070e43c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x26c>
10070e430:     	ldr	x8, [x0, #0x8]
10070e434:     	ldr	x8, [x8, #0x30]
10070e438:     	blr	x8
10070e43c:     	mov	w1, #0x6a               ; =106
10070e440:     	cbnz	x22, 0x10070e7d4 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x604>
10070e444:     	b	0x10070e824 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x654>
10070e448:     	mov	w22, #0x0               ; =0
10070e44c:     	ldr	x8, [x0]
10070e450:     	subs	x8, x8, #0x1
10070e454:     	str	x8, [x0]
10070e458:     	b.eq	0x10070e464 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x294>
10070e45c:     	tbz	w22, #0x0, 0x10070e474 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x2a4>
10070e460:     	b	0x10070e738 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x568>
10070e464:     	ldr	x8, [x0, #0x8]
10070e468:     	ldr	x8, [x8, #0x30]
10070e46c:     	blr	x8
10070e470:     	tbnz	w22, #0x0, 0x10070e738 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x568>
10070e474:     	ldr	x2, [x25, #0x1e0]
10070e478:     	mov	x0, x20
10070e47c:     	mov	x1, x19
10070e480:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070e484:     	cbz	x0, 0x10070e518 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x348>
10070e488:     	mov	x23, x0
10070e48c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070e490:     	ldr	x2, [x8, #0x228]
10070e494:     	mov	x0, x20
10070e498:     	mov	x1, x23
10070e49c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070e4a0:     	mov	x22, x0
10070e4a4:     	ldr	x8, [x23]
10070e4a8:     	subs	x8, x8, #0x1
10070e4ac:     	str	x8, [x23]
10070e4b0:     	b.ne	0x10070e4c4 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x2f4>
10070e4b4:     	ldr	x8, [x23, #0x8]
10070e4b8:     	ldr	x8, [x8, #0x30]
10070e4bc:     	mov	x0, x23
10070e4c0:     	blr	x8
10070e4c4:     	cbz	x22, 0x10070e518 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x348>
10070e4c8:     	mov	w8, #0x6c               ; =108
10070e4cc:     	str	w8, [x21, #0x28]
10070e4d0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070e4d4:     	add	x8, x8, #0x438
10070e4d8:     	ldp	x2, x8, [x8]
10070e4dc:     	ldr	x3, [x8, #0x18]
10070e4e0:     	mov	x0, x20
10070e4e4:     	mov	x1, x22
10070e4e8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10070e4ec:     	ldr	x8, [x22]
10070e4f0:     	subs	x8, x8, #0x1
10070e4f4:     	str	x8, [x22]
10070e4f8:     	b.ne	0x10070e514 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x344>
10070e4fc:     	ldr	x8, [x22, #0x8]
10070e500:     	ldr	x8, [x8, #0x30]
10070e504:     	mov	x23, x0
10070e508:     	mov	x0, x22
10070e50c:     	blr	x8
10070e510:     	mov	x0, x23
10070e514:     	cbnz	x0, 0x10070e680 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x4b0>
10070e518:     	mov	x8, x20
10070e51c:     	ldr	x11, [x8, #0x60]!
10070e520:     	ldp	x9, x10, [x20, #0x68]
10070e524:     	stp	xzr, xzr, [x8, #0x8]
10070e528:     	str	xzr, [x8]
10070e52c:     	str	x10, [sp, #0x40]
10070e530:     	stp	x11, x9, [sp, #0x50]
10070e534:     	ldr	q0, [sp, #0x50]
10070e538:     	str	q0, [sp, #0x30]
10070e53c:     	stp	xzr, xzr, [sp, #0x58]
10070e540:     	str	xzr, [sp, #0x50]
10070e544:     	ldr	x23, [x20, #0x140]
10070e548:     	cbz	x23, 0x10070e558 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x388>
10070e54c:     	ldr	x8, [x23]
10070e550:     	add	x8, x8, #0x1
10070e554:     	str	x8, [x23]
10070e558:     	ldr	x22, [sp, #0x40]
10070e55c:     	mov	x0, x21
10070e560:     	mov	w1, #0x6c               ; =108
10070e564:     	bl	0x102443930 <_MAKE_TRACEBACK>
10070e568:     	cbz	x22, 0x10070e590 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x3c0>
10070e56c:     	str	x22, [x0, #0x10]
10070e570:     	ldr	x8, [x22]
10070e574:     	cbnz	x8, 0x10070e590 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x3c0>
10070e578:     	ldr	x8, [x22, #0x8]
10070e57c:     	ldr	x8, [x8, #0x30]
10070e580:     	mov	x26, x0
10070e584:     	mov	x0, x22
10070e588:     	blr	x8
10070e58c:     	mov	x0, x26
10070e590:     	str	x0, [sp, #0x40]
10070e594:     	add	x1, sp, #0x30
10070e598:     	mov	x0, x20
10070e59c:     	bl	0x1007076e8 <_PUBLISH_CURRENT_EXCEPTION>
10070e5a0:     	ldr	x8, [x20, #0x140]
10070e5a4:     	ldr	x1, [x8, #0x8]
10070e5a8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070e5ac:     	ldr	x2, [x8, #0x448]
10070e5b0:     	mov	x0, x20
10070e5b4:     	bl	0x100707828 <_EXCEPTION_MATCH_BOOL>
10070e5b8:     	cbz	w0, 0x10070e5e4 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x414>
10070e5bc:     	cmn	w0, #0x1
10070e5c0:     	b.ne	0x10070e674 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x4a4>
10070e5c4:     	ldr	q0, [x20, #0x60]
10070e5c8:     	str	q0, [sp, #0x50]
10070e5cc:     	ldr	x8, [x20, #0x70]
10070e5d0:     	str	x8, [sp, #0x60]
10070e5d4:     	stp	xzr, xzr, [x20, #0x68]
10070e5d8:     	str	xzr, [x20, #0x60]
10070e5dc:     	mov	w1, #0x6d               ; =109
10070e5e0:     	b	0x10070e614 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x444>
10070e5e4:     	add	x1, sp, #0x50
10070e5e8:     	mov	x0, x20
10070e5ec:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10070e5f0:     	tbz	w0, #0x0, 0x10070e9f4 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x824>
10070e5f4:     	mov	w1, #0x0                ; =0
10070e5f8:     	ldr	x8, [sp, #0x60]
10070e5fc:     	cbz	x8, 0x10070e614 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x444>
10070e600:     	ldr	x9, [x8, #0x18]
10070e604:     	cmp	x9, x21
10070e608:     	b.ne	0x10070e614 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x444>
10070e60c:     	ldr	w8, [x8, #0x24]
10070e610:     	str	w8, [x21, #0x28]
10070e614:     	ldr	q0, [sp, #0x50]
10070e618:     	str	q0, [sp, #0x10]
10070e61c:     	ldr	x8, [sp, #0x60]
10070e620:     	str	x8, [sp, #0x20]
10070e624:     	stp	xzr, xzr, [sp, #0x58]
10070e628:     	str	xzr, [sp, #0x50]
10070e62c:     	ldr	x0, [x20, #0x140]
10070e630:     	str	x23, [x20, #0x140]
10070e634:     	cbz	x0, 0x10070e65c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x48c>
10070e638:     	ldr	x8, [x0]
10070e63c:     	subs	x8, x8, #0x1
10070e640:     	str	x8, [x0]
10070e644:     	b.ne	0x10070e65c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x48c>
10070e648:     	ldr	x8, [x0, #0x8]
10070e64c:     	ldr	x8, [x8, #0x30]
10070e650:     	mov	x22, x1
10070e654:     	blr	x8
10070e658:     	mov	x1, x22
10070e65c:     	ldr	q0, [sp, #0x10]
10070e660:     	str	q0, [sp, #0x50]
10070e664:     	ldr	x22, [sp, #0x20]
10070e668:     	str	x22, [sp, #0x60]
10070e66c:     	cbnz	x22, 0x10070e7d4 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x604>
10070e670:     	b	0x10070e824 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x654>
10070e674:     	ldr	x0, [x20, #0x140]
10070e678:     	str	x23, [x20, #0x140]
10070e67c:     	cbz	x0, 0x10070e69c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x4cc>
10070e680:     	ldr	x8, [x0]
10070e684:     	subs	x8, x8, #0x1
10070e688:     	str	x8, [x0]
10070e68c:     	b.ne	0x10070e69c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x4cc>
10070e690:     	ldr	x8, [x0, #0x8]
10070e694:     	ldr	x8, [x8, #0x30]
10070e698:     	blr	x8
10070e69c:     	ldr	x2, [x25, #0x1e0]
10070e6a0:     	mov	x0, x20
10070e6a4:     	mov	x1, x19
10070e6a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070e6ac:     	cbz	x0, 0x10070e7b4 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x5e4>
10070e6b0:     	mov	x22, x0
10070e6b4:     	mov	w8, #0x6f               ; =111
10070e6b8:     	str	w8, [x21, #0x28]
10070e6bc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10070e6c0:     	add	x8, x8, #0xf78
10070e6c4:     	ldr	x2, [x8, #0x230]
10070e6c8:     	mov	x0, x20
10070e6cc:     	mov	x1, x22
10070e6d0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10070e6d4:     	ldr	x8, [x22]
10070e6d8:     	subs	x8, x8, #0x1
10070e6dc:     	str	x8, [x22]
10070e6e0:     	b.ne	0x10070e6fc <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x52c>
10070e6e4:     	ldr	x8, [x22, #0x8]
10070e6e8:     	ldr	x8, [x8, #0x30]
10070e6ec:     	mov	x23, x0
10070e6f0:     	mov	x0, x22
10070e6f4:     	blr	x8
10070e6f8:     	mov	x0, x23
10070e6fc:     	cbz	x0, 0x10070e7b4 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x5e4>
10070e700:     	ldr	x8, [x0]
10070e704:     	subs	x8, x8, #0x1
10070e708:     	str	x8, [x0]
10070e70c:     	b.ne	0x10070e71c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x54c>
10070e710:     	ldr	x8, [x0, #0x8]
10070e714:     	ldr	x8, [x8, #0x30]
10070e718:     	blr	x8
10070e71c:     	ldr	x2, [x25, #0x1e0]
10070e720:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070e724:     	ldr	x3, [x3, #0x388]
10070e728:     	mov	x0, x20
10070e72c:     	mov	x1, x19
10070e730:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10070e734:     	tbz	w0, #0x0, 0x10070e804 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x634>
10070e738:     	ldr	x8, [x20, #0x38]
10070e73c:     	ldr	x9, [x8, #0x8]
10070e740:     	ldp	x20, x9, [x9, #0x28]
10070e744:     	str	x9, [x8, #0x8]
10070e748:     	mov	w8, #-0x1               ; =-1
10070e74c:     	str	w8, [x20, #0x40]
10070e750:     	ldr	x0, [x20, #0x10]
10070e754:     	cbz	x0, 0x10070e778 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x5a8>
10070e758:     	str	xzr, [x20, #0x10]
10070e75c:     	ldr	x8, [x0]
10070e760:     	subs	x8, x8, #0x1
10070e764:     	str	x8, [x0]
10070e768:     	b.ne	0x10070e778 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x5a8>
10070e76c:     	ldr	x8, [x0, #0x8]
10070e770:     	ldr	x8, [x8, #0x30]
10070e774:     	blr	x8
10070e778:     	ldr	x8, [x20]
10070e77c:     	subs	x8, x8, #0x1
10070e780:     	str	x8, [x20]
10070e784:     	b.ne	0x10070e798 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x5c8>
10070e788:     	ldr	x8, [x20, #0x8]
10070e78c:     	ldr	x8, [x8, #0x30]
10070e790:     	mov	x0, x20
10070e794:     	blr	x8
10070e798:     	str	xzr, [x20, #0x88]
10070e79c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070e7a0:     	ldr	x0, [x0, #0x388]
10070e7a4:     	ldr	x8, [x0]
10070e7a8:     	add	x8, x8, #0x1
10070e7ac:     	str	x8, [x0]
10070e7b0:     	b	0x10070e95c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x78c>
10070e7b4:     	ldr	q0, [x20, #0x60]
10070e7b8:     	str	q0, [sp, #0x50]
10070e7bc:     	ldr	x22, [x20, #0x70]
10070e7c0:     	str	x22, [sp, #0x60]
10070e7c4:     	stp	xzr, xzr, [x20, #0x68]
10070e7c8:     	str	xzr, [x20, #0x60]
10070e7cc:     	mov	w1, #0x6f               ; =111
10070e7d0:     	cbz	x22, 0x10070e824 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x654>
10070e7d4:     	ldr	x8, [x22, #0x18]
10070e7d8:     	cmp	x8, x21
10070e7dc:     	b.eq	0x10070e860 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x690>
10070e7e0:     	mov	x0, x21
10070e7e4:     	bl	0x102443930 <_MAKE_TRACEBACK>
10070e7e8:     	str	x22, [x0, #0x10]
10070e7ec:     	ldr	x8, [x22]
10070e7f0:     	add	x8, x8, #0x1
10070e7f4:     	str	x8, [x22]
10070e7f8:     	ldr	x8, [sp, #0x60]
10070e7fc:     	cbnz	x8, 0x10070e834 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x664>
10070e800:     	b	0x10070e85c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x68c>
10070e804:     	ldr	q0, [x20, #0x60]
10070e808:     	str	q0, [sp, #0x50]
10070e80c:     	ldr	x22, [x20, #0x70]
10070e810:     	str	x22, [sp, #0x60]
10070e814:     	stp	xzr, xzr, [x20, #0x68]
10070e818:     	str	xzr, [x20, #0x60]
10070e81c:     	mov	w1, #0x70               ; =112
10070e820:     	cbnz	x22, 0x10070e7d4 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x604>
10070e824:     	mov	x0, x21
10070e828:     	bl	0x102443930 <_MAKE_TRACEBACK>
10070e82c:     	ldr	x8, [sp, #0x60]
10070e830:     	cbz	x8, 0x10070e85c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x68c>
10070e834:     	ldr	x9, [x8]
10070e838:     	subs	x9, x9, #0x1
10070e83c:     	str	x9, [x8]
10070e840:     	b.ne	0x10070e85c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x68c>
10070e844:     	ldr	x9, [x8, #0x8]
10070e848:     	ldr	x9, [x9, #0x30]
10070e84c:     	mov	x22, x0
10070e850:     	mov	x0, x8
10070e854:     	blr	x9
10070e858:     	mov	x0, x22
10070e85c:     	str	x0, [sp, #0x60]
10070e860:     	str	x19, [sp]
10070e864:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10070e868:     	add	x1, x1, #0xb26
10070e86c:     	mov	x0, x21
10070e870:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10070e874:     	ldr	x0, [x24, #0x10]
10070e878:     	cmp	x21, x0
10070e87c:     	b.ne	0x10070e8a0 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x6d0>
10070e880:     	ldr	x8, [x0]
10070e884:     	subs	x8, x8, #0x1
10070e888:     	str	x8, [x0]
10070e88c:     	b.ne	0x10070e89c <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x6cc>
10070e890:     	ldr	x8, [x0, #0x8]
10070e894:     	ldr	x8, [x8, #0x30]
10070e898:     	blr	x8
10070e89c:     	str	xzr, [x24, #0x10]
10070e8a0:     	ldr	x8, [x20, #0x38]
10070e8a4:     	ldr	x9, [x8, #0x8]
10070e8a8:     	ldp	x21, x9, [x9, #0x28]
10070e8ac:     	str	x9, [x8, #0x8]
10070e8b0:     	mov	w8, #-0x1               ; =-1
10070e8b4:     	str	w8, [x21, #0x40]
10070e8b8:     	ldr	x0, [x21, #0x10]
10070e8bc:     	cbz	x0, 0x10070e8d4 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x704>
10070e8c0:     	str	xzr, [x21, #0x10]
10070e8c4:     	ldr	x8, [x0]
10070e8c8:     	subs	x8, x8, #0x1
10070e8cc:     	str	x8, [x0]
10070e8d0:     	b.eq	0x10070e9a0 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x7d0>
10070e8d4:     	ldr	x8, [x21]
10070e8d8:     	subs	x8, x8, #0x1
10070e8dc:     	str	x8, [x21]
10070e8e0:     	b.eq	0x10070e9bc <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x7ec>
10070e8e4:     	str	xzr, [x21, #0x88]
10070e8e8:     	ldr	x8, [x19]
10070e8ec:     	subs	x8, x8, #0x1
10070e8f0:     	str	x8, [x19]
10070e8f4:     	b.eq	0x10070e9e0 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x810>
10070e8f8:     	ldr	x8, [sp, #0x60]
10070e8fc:     	ldp	x0, x21, [x20, #0x60]
10070e900:     	ldr	x19, [x20, #0x70]
10070e904:     	ldr	q0, [sp, #0x50]
10070e908:     	str	q0, [x20, #0x60]
10070e90c:     	str	x8, [x20, #0x70]
10070e910:     	cbz	x0, 0x10070e930 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x760>
10070e914:     	ldr	x8, [x0]
10070e918:     	subs	x8, x8, #0x1
10070e91c:     	str	x8, [x0]
10070e920:     	b.ne	0x10070e930 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x760>
10070e924:     	ldr	x8, [x0, #0x8]
10070e928:     	ldr	x8, [x8, #0x30]
10070e92c:     	blr	x8
10070e930:     	cbz	x21, 0x10070e954 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x784>
10070e934:     	ldr	x8, [x21]
10070e938:     	subs	x8, x8, #0x1
10070e93c:     	str	x8, [x21]
10070e940:     	b.ne	0x10070e954 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x784>
10070e944:     	ldr	x8, [x21, #0x8]
10070e948:     	ldr	x8, [x8, #0x30]
10070e94c:     	mov	x0, x21
10070e950:     	blr	x8
10070e954:     	mov	x0, #0x0                ; =0
10070e958:     	cbz	x19, 0x10070e984 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x7b4>
10070e95c:     	ldr	x8, [x19]
10070e960:     	subs	x8, x8, #0x1
10070e964:     	str	x8, [x19]
10070e968:     	b.ne	0x10070e984 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x7b4>
10070e96c:     	ldr	x8, [x19, #0x8]
10070e970:     	ldr	x8, [x8, #0x30]
10070e974:     	mov	x20, x0
10070e978:     	mov	x0, x19
10070e97c:     	blr	x8
10070e980:     	mov	x0, x20
10070e984:     	ldp	x29, x30, [sp, #0xb0]
10070e988:     	ldp	x20, x19, [sp, #0xa0]
10070e98c:     	ldp	x22, x21, [sp, #0x90]
10070e990:     	ldp	x24, x23, [sp, #0x80]
10070e994:     	ldp	x26, x25, [sp, #0x70]
10070e998:     	add	sp, sp, #0xc0
10070e99c:     	ret
10070e9a0:     	ldr	x8, [x0, #0x8]
10070e9a4:     	ldr	x8, [x8, #0x30]
10070e9a8:     	blr	x8
10070e9ac:     	ldr	x8, [x21]
10070e9b0:     	subs	x8, x8, #0x1
10070e9b4:     	str	x8, [x21]
10070e9b8:     	b.ne	0x10070e8e4 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x714>
10070e9bc:     	ldr	x8, [x21, #0x8]
10070e9c0:     	ldr	x8, [x8, #0x30]
10070e9c4:     	mov	x0, x21
10070e9c8:     	blr	x8
10070e9cc:     	str	xzr, [x21, #0x88]
10070e9d0:     	ldr	x8, [x19]
10070e9d4:     	subs	x8, x8, #0x1
10070e9d8:     	str	x8, [x19]
10070e9dc:     	b.ne	0x10070e8f8 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x728>
10070e9e0:     	ldr	x8, [x19, #0x8]
10070e9e4:     	ldr	x8, [x8, #0x30]
10070e9e8:     	mov	x0, x19
10070e9ec:     	blr	x8
10070e9f0:     	b	0x10070e8f8 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x728>
10070e9f4:     	mov	w1, #0x6b               ; =107
10070e9f8:     	ldr	x8, [sp, #0x60]
10070e9fc:     	cbnz	x8, 0x10070e600 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x430>
10070ea00:     	b	0x10070e614 <_impl_backend$services$canvas_collaboration$network$$$function__4_close+0x444>

000000010070ea04 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls>:
10070ea04:     	stp	x28, x27, [sp, #-0x60]!
10070ea08:     	stp	x26, x25, [sp, #0x10]
10070ea0c:     	stp	x24, x23, [sp, #0x20]
10070ea10:     	stp	x22, x21, [sp, #0x30]
10070ea14:     	stp	x20, x19, [sp, #0x40]
10070ea18:     	stp	x29, x30, [sp, #0x50]
10070ea1c:     	add	x29, sp, #0x50
10070ea20:     	sub	sp, sp, #0x200
10070ea24:     	mov	x21, x0
10070ea28:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070ea2c:     	ldr	x8, [x8, #0x10]
10070ea30:     	ldr	x8, [x8]
10070ea34:     	stur	x8, [x29, #-0x60]
10070ea38:     	ldp	x23, x8, [x2]
10070ea3c:     	str	x8, [sp, #0x88]
10070ea40:     	stp	xzr, xzr, [x29, #-0x100]
10070ea44:     	stur	xzr, [x29, #-0xf0]
10070ea48:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070ea4c:     	ldr	x19, [x8, #0x18]
10070ea50:     	cbz	x19, 0x10070ea90 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x8c>
10070ea54:     	ldr	x8, [x19]
10070ea58:     	cmp	x8, #0x2
10070ea5c:     	b.lt	0x10070ea6c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x68>
10070ea60:     	sub	x8, x8, #0x1
10070ea64:     	str	x8, [x19]
10070ea68:     	b	0x10070ea90 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x8c>
10070ea6c:     	ldr	x9, [x19, #0x10]
10070ea70:     	cbz	x9, 0x10070eab8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xb4>
10070ea74:     	subs	x8, x8, #0x1
10070ea78:     	str	x8, [x19]
10070ea7c:     	b.ne	0x10070ea90 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x8c>
10070ea80:     	ldr	x8, [x19, #0x8]
10070ea84:     	ldr	x8, [x8, #0x30]
10070ea88:     	mov	x0, x19
10070ea8c:     	blr	x8
10070ea90:     	adrp	x20, 0x1025fe000 <__MergedGlobals.106+0x340>
10070ea94:     	add	x20, x20, #0xf68
10070ea98:     	ldr	x1, [x20]
10070ea9c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10070eaa0:     	ldr	x2, [x8, #0x9e0]
10070eaa4:     	mov	x0, x21
10070eaa8:     	mov	w3, #0x40               ; =64
10070eaac:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10070eab0:     	mov	x19, x0
10070eab4:     	str	x0, [x20, #0xb0]
10070eab8:     	ldr	x9, [x21, #0x38]
10070eabc:     	add	x10, x19, #0x58
10070eac0:     	ldr	x8, [x9, #0x8]
10070eac4:     	str	x8, [x19, #0x88]
10070eac8:     	str	x10, [x9, #0x8]
10070eacc:     	cbz	x8, 0x10070eb18 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x114>
10070ead0:     	ldrb	w9, [x8, #0x45]
10070ead4:     	cmp	w9, #0x1
10070ead8:     	b.eq	0x10070eaf8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xf4>
10070eadc:     	ldr	x9, [x8, #0x38]
10070eae0:     	ldr	x10, [x8, #0x20]
10070eae4:     	ldrsw	x11, [x10, #0xa8]
10070eae8:     	add	x10, x10, x11, lsl #1
10070eaec:     	add	x10, x10, #0xb8
10070eaf0:     	cmp	x9, x10
10070eaf4:     	b.lo	0x10070eb18 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x114>
10070eaf8:     	ldr	x9, [x19, #0x80]
10070eafc:     	cbz	x9, 0x10070eb18 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x114>
10070eb00:     	ldr	x8, [x8, #0x28]
10070eb04:     	str	x8, [x9, #0x10]
10070eb08:     	cbz	x8, 0x10070eb18 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x114>
10070eb0c:     	ldr	x9, [x8]
10070eb10:     	add	x9, x9, #0x1
10070eb14:     	str	x9, [x8]
10070eb18:     	str	wzr, [x19, #0x40]
10070eb1c:     	ldr	x8, [x19]
10070eb20:     	add	x8, x8, #0x1
10070eb24:     	str	x8, [x19]
10070eb28:     	bl	0x1024101dc <_IMPORT_HARD_OS>
10070eb2c:     	mov	x1, x0
10070eb30:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070eb34:     	ldr	x2, [x8, #0x450]
10070eb38:     	mov	x0, x21
10070eb3c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070eb40:     	str	x23, [sp, #0x80]
10070eb44:     	cbz	x0, 0x10070ed3c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x338>
10070eb48:     	mov	x20, x0
10070eb4c:     	mov	w8, #0x74               ; =116
10070eb50:     	str	w8, [x19, #0x28]
10070eb54:     	stur	x23, [x29, #-0x80]
10070eb58:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070eb5c:     	add	x8, x8, #0x250
10070eb60:     	ldr	x9, [x8]
10070eb64:     	ldr	x4, [x8, #0x208]
10070eb68:     	sub	x2, x29, #0x80
10070eb6c:     	add	x3, x9, #0x18
10070eb70:     	mov	x0, x21
10070eb74:     	mov	x1, x20
10070eb78:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
10070eb7c:     	ldr	x8, [x20]
10070eb80:     	subs	x8, x8, #0x1
10070eb84:     	str	x8, [x20]
10070eb88:     	b.eq	0x10070ed20 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x31c>
10070eb8c:     	cbz	x0, 0x10070ed3c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x338>
10070eb90:     	ldr	x8, [x0]
10070eb94:     	subs	x8, x8, #0x1
10070eb98:     	str	x8, [x0]
10070eb9c:     	b.ne	0x10070ebac <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1a8>
10070eba0:     	ldr	x8, [x0, #0x8]
10070eba4:     	ldr	x8, [x8, #0x30]
10070eba8:     	blr	x8
10070ebac:     	bl	0x10070d3f8 <_module_var_accessor_backend$services$canvas_collaboration$network$ssl>
10070ebb0:     	cbz	x0, 0x10070fcd0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x12cc>
10070ebb4:     	mov	x1, x0
10070ebb8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070ebbc:     	ldr	x2, [x8, #0x1a0]
10070ebc0:     	mov	x0, x21
10070ebc4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070ebc8:     	cbz	x0, 0x10070ee08 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x404>
10070ebcc:     	mov	x20, x0
10070ebd0:     	bl	0x10070d3f8 <_module_var_accessor_backend$services$canvas_collaboration$network$ssl>
10070ebd4:     	cbz	x0, 0x10070fce8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x12e4>
10070ebd8:     	mov	x1, x0
10070ebdc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070ebe0:     	ldr	x2, [x8, #0x460]
10070ebe4:     	mov	x0, x21
10070ebe8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070ebec:     	cbz	x0, 0x10070ed74 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x370>
10070ebf0:     	mov	x24, x0
10070ebf4:     	mov	w8, #0x75               ; =117
10070ebf8:     	str	w8, [x19, #0x28]
10070ebfc:     	mov	x0, x21
10070ec00:     	mov	x1, x20
10070ec04:     	mov	x2, x24
10070ec08:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10070ec0c:     	ldr	x8, [x20]
10070ec10:     	subs	x8, x8, #0x1
10070ec14:     	str	x8, [x20]
10070ec18:     	str	x0, [sp, #0x78]
10070ec1c:     	b.eq	0x10070edcc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x3c8>
10070ec20:     	ldr	x8, [x24]
10070ec24:     	subs	x8, x8, #0x1
10070ec28:     	str	x8, [x24]
10070ec2c:     	b.eq	0x10070edf0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x3ec>
10070ec30:     	cbz	x0, 0x10070ee08 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x404>
10070ec34:     	bl	0x10070d3f8 <_module_var_accessor_backend$services$canvas_collaboration$network$ssl>
10070ec38:     	cbz	x0, 0x10070fe10 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x140c>
10070ec3c:     	mov	x1, x0
10070ec40:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070ec44:     	ldr	x2, [x8, #0x1c8]
10070ec48:     	mov	x0, x21
10070ec4c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070ec50:     	mov	x24, x0
10070ec54:     	cbz	x0, 0x10070ee58 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x454>
10070ec58:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070ec5c:     	ldr	x2, [x8, #0x1d0]
10070ec60:     	mov	x0, x21
10070ec64:     	mov	x1, x24
10070ec68:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070ec6c:     	mov	x20, x0
10070ec70:     	ldr	x8, [x24]
10070ec74:     	subs	x8, x8, #0x1
10070ec78:     	str	x8, [x24]
10070ec7c:     	b.ne	0x10070ec90 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x28c>
10070ec80:     	ldr	x8, [x24, #0x8]
10070ec84:     	ldr	x8, [x8, #0x30]
10070ec88:     	mov	x0, x24
10070ec8c:     	blr	x8
10070ec90:     	cbz	x20, 0x10070ee40 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x43c>
10070ec94:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070ec98:     	ldr	x2, [x8, #0x1d8]
10070ec9c:     	mov	x0, x21
10070eca0:     	ldr	x1, [sp, #0x78]
10070eca4:     	mov	x3, x20
10070eca8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10070ecac:     	mov	x24, x0
10070ecb0:     	ldr	x8, [x20]
10070ecb4:     	subs	x8, x8, #0x1
10070ecb8:     	str	x8, [x20]
10070ecbc:     	b.ne	0x10070ecd0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2cc>
10070ecc0:     	ldr	x8, [x20, #0x8]
10070ecc4:     	ldr	x8, [x8, #0x30]
10070ecc8:     	mov	x0, x20
10070eccc:     	blr	x8
10070ecd0:     	tbz	w24, #0x0, 0x10070ee40 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x43c>
10070ecd4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10070ecd8:     	ldr	x0, [x8, #0x9e8]
10070ecdc:     	ldr	x20, [x0, #0x20]
10070ece0:     	ldrb	w8, [x20, #0xa]
10070ece4:     	cbz	w8, 0x1007100b8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x16b4>
10070ece8:     	ldr	w8, [x20, #0xc]
10070ecec:     	cbnz	w8, 0x10070ed04 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x300>
10070ecf0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10070ecf4:     	ldr	w8, [x9, #0x868]
10070ecf8:     	add	w10, w8, #0x1
10070ecfc:     	str	w10, [x9, #0x868]
10070ed00:     	str	w8, [x20, #0xc]
10070ed04:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10070ed08:     	ldr	w10, [x9, #0x8a0]
10070ed0c:     	cmp	w8, w10
10070ed10:     	b.ne	0x10070f240 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x83c>
10070ed14:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070ed18:     	ldr	x0, [x8, #0x20]
10070ed1c:     	b	0x10070f260 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x85c>
10070ed20:     	ldr	x8, [x20, #0x8]
10070ed24:     	ldr	x8, [x8, #0x30]
10070ed28:     	mov	x23, x0
10070ed2c:     	mov	x0, x20
10070ed30:     	blr	x8
10070ed34:     	mov	x0, x23
10070ed38:     	cbnz	x23, 0x10070eb90 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x18c>
10070ed3c:     	mov	x28, #0x0               ; =0
10070ed40:     	mov	x27, #0x0               ; =0
10070ed44:     	mov	x25, #0x0               ; =0
10070ed48:     	mov	x10, #0x0               ; =0
10070ed4c:     	mov	x24, #0x0               ; =0
10070ed50:     	mov	x9, #0x0                ; =0
10070ed54:     	ldr	q0, [x21, #0x60]
10070ed58:     	stur	q0, [x29, #-0x100]
10070ed5c:     	ldr	x8, [x21, #0x70]
10070ed60:     	stur	x8, [x29, #-0xf0]
10070ed64:     	stp	xzr, xzr, [x21, #0x68]
10070ed68:     	str	xzr, [x21, #0x60]
10070ed6c:     	mov	w20, #0x74              ; =116
10070ed70:     	b	0x10070ee88 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x484>
10070ed74:     	ldr	q0, [x21, #0x60]
10070ed78:     	stur	q0, [x29, #-0x100]
10070ed7c:     	ldr	x8, [x21, #0x70]
10070ed80:     	stur	x8, [x29, #-0xf0]
10070ed84:     	stp	xzr, xzr, [x21, #0x68]
10070ed88:     	str	xzr, [x21, #0x60]
10070ed8c:     	ldr	x8, [x20]
10070ed90:     	subs	x8, x8, #0x1
10070ed94:     	str	x8, [x20]
10070ed98:     	b.ne	0x10070edac <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x3a8>
10070ed9c:     	ldr	x8, [x20, #0x8]
10070eda0:     	ldr	x8, [x8, #0x30]
10070eda4:     	mov	x0, x20
10070eda8:     	blr	x8
10070edac:     	mov	x28, #0x0               ; =0
10070edb0:     	mov	x27, #0x0               ; =0
10070edb4:     	mov	x25, #0x0               ; =0
10070edb8:     	mov	x10, #0x0               ; =0
10070edbc:     	mov	x24, #0x0               ; =0
10070edc0:     	mov	x9, #0x0                ; =0
10070edc4:     	mov	w20, #0x75              ; =117
10070edc8:     	b	0x10070ee88 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x484>
10070edcc:     	ldr	x8, [x20, #0x8]
10070edd0:     	ldr	x8, [x8, #0x30]
10070edd4:     	mov	x0, x20
10070edd8:     	blr	x8
10070eddc:     	ldr	x0, [sp, #0x78]
10070ede0:     	ldr	x8, [x24]
10070ede4:     	subs	x8, x8, #0x1
10070ede8:     	str	x8, [x24]
10070edec:     	b.ne	0x10070ec30 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x22c>
10070edf0:     	ldr	x8, [x24, #0x8]
10070edf4:     	ldr	x8, [x8, #0x30]
10070edf8:     	mov	x0, x24
10070edfc:     	blr	x8
10070ee00:     	ldr	x0, [sp, #0x78]
10070ee04:     	cbnz	x0, 0x10070ec34 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x230>
10070ee08:     	mov	x28, #0x0               ; =0
10070ee0c:     	mov	x27, #0x0               ; =0
10070ee10:     	mov	x25, #0x0               ; =0
10070ee14:     	mov	x10, #0x0               ; =0
10070ee18:     	mov	x24, #0x0               ; =0
10070ee1c:     	mov	x9, #0x0                ; =0
10070ee20:     	ldr	q0, [x21, #0x60]
10070ee24:     	stur	q0, [x29, #-0x100]
10070ee28:     	ldr	x8, [x21, #0x70]
10070ee2c:     	stur	x8, [x29, #-0xf0]
10070ee30:     	stp	xzr, xzr, [x21, #0x68]
10070ee34:     	str	xzr, [x21, #0x60]
10070ee38:     	mov	w20, #0x75              ; =117
10070ee3c:     	b	0x10070ee88 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x484>
10070ee40:     	mov	x28, #0x0               ; =0
10070ee44:     	mov	x27, #0x0               ; =0
10070ee48:     	mov	x25, #0x0               ; =0
10070ee4c:     	mov	x10, #0x0               ; =0
10070ee50:     	mov	x24, #0x0               ; =0
10070ee54:     	b	0x10070ee68 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x464>
10070ee58:     	mov	x28, #0x0               ; =0
10070ee5c:     	mov	x27, #0x0               ; =0
10070ee60:     	mov	x25, #0x0               ; =0
10070ee64:     	mov	x10, #0x0               ; =0
10070ee68:     	ldr	q0, [x21, #0x60]
10070ee6c:     	stur	q0, [x29, #-0x100]
10070ee70:     	ldr	x8, [x21, #0x70]
10070ee74:     	stur	x8, [x29, #-0xf0]
10070ee78:     	stp	xzr, xzr, [x21, #0x68]
10070ee7c:     	str	xzr, [x21, #0x60]
10070ee80:     	mov	w20, #0x76              ; =118
10070ee84:     	ldr	x9, [sp, #0x78]
10070ee88:     	ldur	x23, [x29, #-0xf0]
10070ee8c:     	cbz	x23, 0x10070eed8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x4d4>
10070ee90:     	ldr	x8, [x23, #0x18]
10070ee94:     	cmp	x8, x19
10070ee98:     	b.eq	0x10070ef40 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x53c>
10070ee9c:     	mov	x22, x28
10070eea0:     	mov	x28, x10
10070eea4:     	mov	x26, x25
10070eea8:     	mov	x25, x24
10070eeac:     	mov	x24, x9
10070eeb0:     	mov	x0, x19
10070eeb4:     	mov	x1, x20
10070eeb8:     	bl	0x102443930 <_MAKE_TRACEBACK>
10070eebc:     	str	x23, [x0, #0x10]
10070eec0:     	ldr	x8, [x23]
10070eec4:     	add	x8, x8, #0x1
10070eec8:     	str	x8, [x23]
10070eecc:     	ldur	x8, [x29, #-0xf0]
10070eed0:     	cbnz	x8, 0x10070ef00 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x4fc>
10070eed4:     	b	0x10070ef28 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x524>
10070eed8:     	mov	x22, x28
10070eedc:     	mov	x28, x10
10070eee0:     	mov	x26, x25
10070eee4:     	mov	x25, x24
10070eee8:     	mov	x24, x9
10070eeec:     	mov	x0, x19
10070eef0:     	mov	x1, x20
10070eef4:     	bl	0x102443930 <_MAKE_TRACEBACK>
10070eef8:     	ldur	x8, [x29, #-0xf0]
10070eefc:     	cbz	x8, 0x10070ef28 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x524>
10070ef00:     	ldr	x9, [x8]
10070ef04:     	subs	x9, x9, #0x1
10070ef08:     	str	x9, [x8]
10070ef0c:     	b.ne	0x10070ef28 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x524>
10070ef10:     	ldr	x9, [x8, #0x8]
10070ef14:     	ldr	x9, [x9, #0x30]
10070ef18:     	mov	x20, x0
10070ef1c:     	mov	x0, x8
10070ef20:     	blr	x9
10070ef24:     	mov	x0, x20
10070ef28:     	stur	x0, [x29, #-0xf0]
10070ef2c:     	mov	x9, x24
10070ef30:     	mov	x24, x25
10070ef34:     	mov	x25, x26
10070ef38:     	mov	x10, x28
10070ef3c:     	mov	x28, x22
10070ef40:     	mov	x22, x28
10070ef44:     	stp	x27, x28, [sp, #0x30]
10070ef48:     	mov	x26, x25
10070ef4c:     	stp	x10, x25, [sp, #0x20]
10070ef50:     	mov	x28, x10
10070ef54:     	mov	x25, x24
10070ef58:     	stp	x9, x24, [sp, #0x10]
10070ef5c:     	mov	x24, x9
10070ef60:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10070ef64:     	add	x1, x1, #0xbd2
10070ef68:     	ldp	x23, x8, [sp, #0x80]
10070ef6c:     	stp	x23, x8, [sp]
10070ef70:     	mov	x0, x19
10070ef74:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10070ef78:     	adrp	x20, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070ef7c:     	ldr	x0, [x20, #0x18]
10070ef80:     	cmp	x19, x0
10070ef84:     	b.ne	0x10070efa8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x5a4>
10070ef88:     	ldr	x8, [x0]
10070ef8c:     	subs	x8, x8, #0x1
10070ef90:     	str	x8, [x0]
10070ef94:     	b.ne	0x10070efa4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x5a0>
10070ef98:     	ldr	x8, [x0, #0x8]
10070ef9c:     	ldr	x8, [x8, #0x30]
10070efa0:     	blr	x8
10070efa4:     	str	xzr, [x20, #0x18]
10070efa8:     	ldr	x8, [x21, #0x38]
10070efac:     	ldr	x9, [x8, #0x8]
10070efb0:     	ldp	x20, x9, [x9, #0x28]
10070efb4:     	str	x9, [x8, #0x8]
10070efb8:     	mov	w8, #-0x1               ; =-1
10070efbc:     	str	w8, [x20, #0x40]
10070efc0:     	ldr	x0, [x20, #0x10]
10070efc4:     	cbz	x0, 0x10070efdc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x5d8>
10070efc8:     	str	xzr, [x20, #0x10]
10070efcc:     	ldr	x8, [x0]
10070efd0:     	subs	x8, x8, #0x1
10070efd4:     	str	x8, [x0]
10070efd8:     	b.eq	0x10070f21c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x818>
10070efdc:     	ldr	x8, [x20]
10070efe0:     	subs	x8, x8, #0x1
10070efe4:     	str	x8, [x20]
10070efe8:     	ldr	x19, [sp, #0x88]
10070efec:     	b.ne	0x10070f000 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x5fc>
10070eff0:     	ldr	x8, [x20, #0x8]
10070eff4:     	ldr	x8, [x8, #0x30]
10070eff8:     	mov	x0, x20
10070effc:     	blr	x8
10070f000:     	str	xzr, [x20, #0x88]
10070f004:     	ldur	q0, [x29, #-0x100]
10070f008:     	str	q0, [sp, #0x90]
10070f00c:     	ldur	x8, [x29, #-0xf0]
10070f010:     	str	x8, [sp, #0xa0]
10070f014:     	stp	xzr, xzr, [x29, #-0x100]
10070f018:     	stur	xzr, [x29, #-0xf0]
10070f01c:     	cbz	x24, 0x10070f040 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x63c>
10070f020:     	ldr	x8, [x24]
10070f024:     	subs	x8, x8, #0x1
10070f028:     	str	x8, [x24]
10070f02c:     	b.ne	0x10070f040 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x63c>
10070f030:     	ldr	x8, [x24, #0x8]
10070f034:     	ldr	x8, [x8, #0x30]
10070f038:     	mov	x0, x24
10070f03c:     	blr	x8
10070f040:     	cbz	x25, 0x10070f064 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x660>
10070f044:     	ldr	x8, [x25]
10070f048:     	subs	x8, x8, #0x1
10070f04c:     	str	x8, [x25]
10070f050:     	b.ne	0x10070f064 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x660>
10070f054:     	ldr	x8, [x25, #0x8]
10070f058:     	ldr	x8, [x8, #0x30]
10070f05c:     	mov	x0, x25
10070f060:     	blr	x8
10070f064:     	cbz	x28, 0x10070f088 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x684>
10070f068:     	ldr	x8, [x28]
10070f06c:     	subs	x8, x8, #0x1
10070f070:     	str	x8, [x28]
10070f074:     	b.ne	0x10070f088 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x684>
10070f078:     	ldr	x8, [x28, #0x8]
10070f07c:     	ldr	x8, [x8, #0x30]
10070f080:     	mov	x0, x28
10070f084:     	blr	x8
10070f088:     	cbz	x26, 0x10070f0ac <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x6a8>
10070f08c:     	ldr	x8, [x26]
10070f090:     	subs	x8, x8, #0x1
10070f094:     	str	x8, [x26]
10070f098:     	b.ne	0x10070f0ac <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x6a8>
10070f09c:     	ldr	x8, [x26, #0x8]
10070f0a0:     	ldr	x8, [x8, #0x30]
10070f0a4:     	mov	x0, x26
10070f0a8:     	blr	x8
10070f0ac:     	cbz	x27, 0x10070f0d0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x6cc>
10070f0b0:     	ldr	x8, [x27]
10070f0b4:     	subs	x8, x8, #0x1
10070f0b8:     	str	x8, [x27]
10070f0bc:     	b.ne	0x10070f0d0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x6cc>
10070f0c0:     	ldr	x8, [x27, #0x8]
10070f0c4:     	ldr	x8, [x8, #0x30]
10070f0c8:     	mov	x0, x27
10070f0cc:     	blr	x8
10070f0d0:     	cbz	x22, 0x10070f0f4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x6f0>
10070f0d4:     	ldr	x8, [x22]
10070f0d8:     	subs	x8, x8, #0x1
10070f0dc:     	str	x8, [x22]
10070f0e0:     	b.ne	0x10070f0f4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x6f0>
10070f0e4:     	ldr	x8, [x22, #0x8]
10070f0e8:     	ldr	x8, [x8, #0x30]
10070f0ec:     	mov	x0, x22
10070f0f0:     	blr	x8
10070f0f4:     	ldr	q0, [sp, #0x90]
10070f0f8:     	stur	q0, [x29, #-0x100]
10070f0fc:     	ldr	x8, [sp, #0xa0]
10070f100:     	stur	x8, [x29, #-0xf0]
10070f104:     	ldr	x8, [x23]
10070f108:     	subs	x8, x8, #0x1
10070f10c:     	str	x8, [x23]
10070f110:     	b.eq	0x10070f1e8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x7e4>
10070f114:     	ldr	x8, [x19]
10070f118:     	subs	x8, x8, #0x1
10070f11c:     	str	x8, [x19]
10070f120:     	b.eq	0x10070f208 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x804>
10070f124:     	ldur	x8, [x29, #-0xf0]
10070f128:     	ldp	x0, x20, [x21, #0x60]
10070f12c:     	ldr	x19, [x21, #0x70]
10070f130:     	ldur	q0, [x29, #-0x100]
10070f134:     	str	q0, [x21, #0x60]
10070f138:     	str	x8, [x21, #0x70]
10070f13c:     	cbz	x0, 0x10070f15c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x758>
10070f140:     	ldr	x8, [x0]
10070f144:     	subs	x8, x8, #0x1
10070f148:     	str	x8, [x0]
10070f14c:     	b.ne	0x10070f15c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x758>
10070f150:     	ldr	x8, [x0, #0x8]
10070f154:     	ldr	x8, [x8, #0x30]
10070f158:     	blr	x8
10070f15c:     	cbz	x20, 0x10070f180 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x77c>
10070f160:     	ldr	x8, [x20]
10070f164:     	subs	x8, x8, #0x1
10070f168:     	str	x8, [x20]
10070f16c:     	b.ne	0x10070f180 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x77c>
10070f170:     	ldr	x8, [x20, #0x8]
10070f174:     	ldr	x8, [x8, #0x30]
10070f178:     	mov	x0, x20
10070f17c:     	blr	x8
10070f180:     	mov	x0, #0x0                ; =0
10070f184:     	cbz	x19, 0x10070f1b0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x7ac>
10070f188:     	ldr	x8, [x19]
10070f18c:     	subs	x8, x8, #0x1
10070f190:     	str	x8, [x19]
10070f194:     	b.ne	0x10070f1b0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x7ac>
10070f198:     	ldr	x8, [x19, #0x8]
10070f19c:     	ldr	x8, [x8, #0x30]
10070f1a0:     	mov	x20, x0
10070f1a4:     	mov	x0, x19
10070f1a8:     	blr	x8
10070f1ac:     	mov	x0, x20
10070f1b0:     	ldur	x8, [x29, #-0x60]
10070f1b4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070f1b8:     	ldr	x9, [x9, #0x10]
10070f1bc:     	ldr	x9, [x9]
10070f1c0:     	cmp	x9, x8
10070f1c4:     	b.ne	0x100710268 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1864>
10070f1c8:     	add	sp, sp, #0x200
10070f1cc:     	ldp	x29, x30, [sp, #0x50]
10070f1d0:     	ldp	x20, x19, [sp, #0x40]
10070f1d4:     	ldp	x22, x21, [sp, #0x30]
10070f1d8:     	ldp	x24, x23, [sp, #0x20]
10070f1dc:     	ldp	x26, x25, [sp, #0x10]
10070f1e0:     	ldp	x28, x27, [sp], #0x60
10070f1e4:     	ret
10070f1e8:     	ldr	x8, [x23, #0x8]
10070f1ec:     	ldr	x8, [x8, #0x30]
10070f1f0:     	mov	x0, x23
10070f1f4:     	blr	x8
10070f1f8:     	ldr	x8, [x19]
10070f1fc:     	subs	x8, x8, #0x1
10070f200:     	str	x8, [x19]
10070f204:     	b.ne	0x10070f124 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x720>
10070f208:     	ldr	x8, [x19, #0x8]
10070f20c:     	ldr	x8, [x8, #0x30]
10070f210:     	mov	x0, x19
10070f214:     	blr	x8
10070f218:     	b	0x10070f124 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x720>
10070f21c:     	ldr	x8, [x0, #0x8]
10070f220:     	ldr	x8, [x8, #0x30]
10070f224:     	blr	x8
10070f228:     	ldr	x8, [x20]
10070f22c:     	subs	x8, x8, #0x1
10070f230:     	str	x8, [x20]
10070f234:     	ldr	x19, [sp, #0x88]
10070f238:     	b.ne	0x10070f000 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x5fc>
10070f23c:     	b	0x10070eff0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x5ec>
10070f240:     	str	w8, [x9, #0x8a0]
10070f244:     	adrp	x23, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070f248:     	add	x23, x23, #0x20
10070f24c:     	ldr	x1, [x23, #0x448]
10070f250:     	ldr	x2, [x1, #0x18]
10070f254:     	mov	x0, x20
10070f258:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10070f25c:     	str	x0, [x23]
10070f260:     	ldr	x23, [sp, #0x80]
10070f264:     	tbnz	x0, #0x3f, 0x100710100 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x16fc>
10070f268:     	ldrb	w8, [x20, #0x9]
10070f26c:     	mov	w9, #0x1                ; =1
10070f270:     	lsl	x8, x9, x8
10070f274:     	add	x8, x20, x8
10070f278:     	add	x24, x8, #0x20
10070f27c:     	add	x8, x24, x0, lsl #4
10070f280:     	ldr	x1, [x8, #0x8]
10070f284:     	cbz	x1, 0x1007100cc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x16c8>
10070f288:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070f28c:     	ldr	x2, [x8, #0x470]
10070f290:     	mov	x0, x21
10070f294:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070f298:     	cbz	x0, 0x10070f728 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xd24>
10070f29c:     	mov	x20, x0
10070f2a0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070f2a4:     	add	x8, x8, #0x478
10070f2a8:     	ldr	x9, [x8]
10070f2ac:     	mov	w10, #0x77              ; =119
10070f2b0:     	str	w10, [x19, #0x28]
10070f2b4:     	stp	x9, x23, [x29, #-0x80]
10070f2b8:     	ldr	x3, [x8, #0x8]
10070f2bc:     	sub	x2, x29, #0x80
10070f2c0:     	mov	x0, x21
10070f2c4:     	mov	x1, x20
10070f2c8:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
10070f2cc:     	mov	x28, x0
10070f2d0:     	ldr	x8, [x20]
10070f2d4:     	subs	x8, x8, #0x1
10070f2d8:     	str	x8, [x20]
10070f2dc:     	b.ne	0x10070f2f0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x8ec>
10070f2e0:     	ldr	x8, [x20, #0x8]
10070f2e4:     	ldr	x8, [x8, #0x30]
10070f2e8:     	mov	x0, x20
10070f2ec:     	blr	x8
10070f2f0:     	cbz	x28, 0x10070f728 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xd24>
10070f2f4:     	adrp	x23, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10070f2f8:     	add	x23, x23, #0xf78
10070f2fc:     	ldr	x2, [x23, #0xb0]
10070f300:     	mov	x0, x21
10070f304:     	mov	x1, x28
10070f308:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10070f30c:     	cbz	x0, 0x10070f790 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xd8c>
10070f310:     	mov	x20, x0
10070f314:     	mov	w8, #0x77               ; =119
10070f318:     	str	w8, [x19, #0x28]
10070f31c:     	mov	x0, x21
10070f320:     	mov	x1, x20
10070f324:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10070f328:     	mov	x24, x0
10070f32c:     	ldr	x8, [x20]
10070f330:     	subs	x8, x8, #0x1
10070f334:     	str	x8, [x20]
10070f338:     	b.ne	0x10070f34c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x948>
10070f33c:     	ldr	x8, [x20, #0x8]
10070f340:     	ldr	x8, [x8, #0x30]
10070f344:     	mov	x0, x20
10070f348:     	blr	x8
10070f34c:     	cbz	x24, 0x10070f788 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xd84>
10070f350:     	ldr	x2, [x23, #0xb8]
10070f354:     	mov	x0, x21
10070f358:     	mov	x1, x28
10070f35c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10070f360:     	cbz	x0, 0x10070f788 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xd84>
10070f364:     	str	x0, [sp, #0x68]
10070f368:     	ldr	x8, [x24]
10070f36c:     	add	x8, x8, #0x1
10070f370:     	str	x8, [x24]
10070f374:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
10070f378:     	mov	x1, x0
10070f37c:     	adrp	x27, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070f380:     	ldr	x2, [x27, #0x488]
10070f384:     	mov	x0, x21
10070f388:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070f38c:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070f390:     	ldr	x22, [x22, #0xc0]
10070f394:     	cbz	x0, 0x10070f7cc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xdc8>
10070f398:     	mov	x20, x0
10070f39c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070f3a0:     	ldr	x8, [x8, #0x490]
10070f3a4:     	mov	w9, #0x78               ; =120
10070f3a8:     	str	w9, [x19, #0x28]
10070f3ac:     	stp	x24, x8, [x29, #-0x80]
10070f3b0:     	sub	x2, x29, #0x80
10070f3b4:     	mov	x0, x21
10070f3b8:     	mov	x1, x20
10070f3bc:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10070f3c0:     	mov	x26, x0
10070f3c4:     	ldr	x8, [x20]
10070f3c8:     	subs	x8, x8, #0x1
10070f3cc:     	str	x8, [x20]
10070f3d0:     	b.ne	0x10070f3e4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x9e0>
10070f3d4:     	ldr	x8, [x20, #0x8]
10070f3d8:     	ldr	x8, [x8, #0x30]
10070f3dc:     	mov	x0, x20
10070f3e0:     	blr	x8
10070f3e4:     	cbz	x26, 0x10070f7cc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xdc8>
10070f3e8:     	mov	x0, x21
10070f3ec:     	mov	w1, #0x2                ; =2
10070f3f0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10070f3f4:     	mov	x25, x0
10070f3f8:     	str	x26, [x0, #0x18]
10070f3fc:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
10070f400:     	mov	x1, x0
10070f404:     	ldr	x2, [x27, #0x488]
10070f408:     	mov	x0, x21
10070f40c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070f410:     	cbz	x0, 0x10070fb04 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1100>
10070f414:     	mov	x20, x0
10070f418:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070f41c:     	ldr	x8, [x8, #0x498]
10070f420:     	mov	w9, #0x78               ; =120
10070f424:     	str	w9, [x19, #0x28]
10070f428:     	stp	x24, x8, [x29, #-0x80]
10070f42c:     	sub	x2, x29, #0x80
10070f430:     	mov	x0, x21
10070f434:     	mov	x1, x20
10070f438:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10070f43c:     	mov	x26, x0
10070f440:     	ldr	x8, [x20]
10070f444:     	subs	x8, x8, #0x1
10070f448:     	str	x8, [x20]
10070f44c:     	b.ne	0x10070f460 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xa5c>
10070f450:     	ldr	x8, [x20, #0x8]
10070f454:     	ldr	x8, [x8, #0x30]
10070f458:     	mov	x0, x20
10070f45c:     	blr	x8
10070f460:     	cbz	x26, 0x10070fb04 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1100>
10070f464:     	str	x26, [x25, #0x20]
10070f468:     	mov	x0, x25
10070f46c:     	bl	0x100707a70 <_MAKE_ITERATOR_INFALLIBLE>
10070f470:     	mov	x20, x0
10070f474:     	ldr	x8, [x25]
10070f478:     	subs	x8, x8, #0x1
10070f47c:     	str	x8, [x25]
10070f480:     	b.ne	0x10070f494 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xa90>
10070f484:     	ldr	x8, [x25, #0x8]
10070f488:     	ldr	x8, [x8, #0x30]
10070f48c:     	mov	x0, x25
10070f490:     	blr	x8
10070f494:     	mov	x25, x23
10070f498:     	sub	x1, x29, #0x100
10070f49c:     	mov	x0, x21
10070f4a0:     	mov	x2, x20
10070f4a4:     	mov	w3, #0x0                ; =0
10070f4a8:     	mov	w4, #0x2                ; =2
10070f4ac:     	bl	0x100707b84 <_UNPACK_NEXT>
10070f4b0:     	cbz	x0, 0x10070fd18 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1314>
10070f4b4:     	str	x0, [sp, #0x60]
10070f4b8:     	sub	x1, x29, #0x100
10070f4bc:     	mov	x0, x21
10070f4c0:     	mov	x2, x20
10070f4c4:     	mov	w3, #0x1                ; =1
10070f4c8:     	mov	w4, #0x2                ; =2
10070f4cc:     	bl	0x100707b84 <_UNPACK_NEXT>
10070f4d0:     	mov	x23, x0
10070f4d4:     	cbz	x0, 0x10070fd10 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x130c>
10070f4d8:     	sub	x1, x29, #0x100
10070f4dc:     	mov	x0, x21
10070f4e0:     	mov	x2, x20
10070f4e4:     	mov	w3, #0x2                ; =2
10070f4e8:     	bl	0x100707c00 <_UNPACK_ITERATOR_CHECK>
10070f4ec:     	tbz	w0, #0x0, 0x10070fd10 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x130c>
10070f4f0:     	stp	x24, x28, [sp, #0x40]
10070f4f4:     	str	x23, [sp, #0x58]
10070f4f8:     	ldr	x8, [x20]
10070f4fc:     	subs	x8, x8, #0x1
10070f500:     	str	x8, [x20]
10070f504:     	b.eq	0x10070ff3c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1538>
10070f508:     	ldr	x8, [sp, #0x60]
10070f50c:     	ldr	x8, [x8]
10070f510:     	cbz	x8, 0x10070ff58 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1554>
10070f514:     	ldr	x8, [sp, #0x58]
10070f518:     	ldr	x8, [x8]
10070f51c:     	cbz	x8, 0x10070ff74 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1570>
10070f520:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070f524:     	ldr	x2, [x8, #0x4a0]
10070f528:     	str	xzr, [sp]
10070f52c:     	mov	x0, x21
10070f530:     	ldr	x1, [sp, #0x60]
10070f534:     	mov	x3, #0x0                ; =0
10070f538:     	mov	x4, #0x0                ; =0
10070f53c:     	mov	x5, #0x0                ; =0
10070f540:     	mov	x6, #0x0                ; =0
10070f544:     	mov	x7, #0x0                ; =0
10070f548:     	bl	0x10240c868 <_BUILTIN_OPEN>
10070f54c:     	cbz	x0, 0x10070ff88 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1584>
10070f550:     	mov	x28, x0
10070f554:     	ldr	x2, [x25, #0xb0]
10070f558:     	mov	x0, x21
10070f55c:     	mov	x1, x28
10070f560:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10070f564:     	cbz	x0, 0x10070ff10 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x150c>
10070f568:     	mov	x20, x0
10070f56c:     	mov	w8, #0x79               ; =121
10070f570:     	str	w8, [x19, #0x28]
10070f574:     	mov	x0, x21
10070f578:     	mov	x1, x20
10070f57c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10070f580:     	str	x0, [sp, #0x50]
10070f584:     	ldr	x8, [x20]
10070f588:     	subs	x8, x8, #0x1
10070f58c:     	str	x8, [x20]
10070f590:     	b.ne	0x10070f5a4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xba0>
10070f594:     	ldr	x8, [x20, #0x8]
10070f598:     	ldr	x8, [x8, #0x30]
10070f59c:     	mov	x0, x20
10070f5a0:     	blr	x8
10070f5a4:     	ldr	x8, [sp, #0x50]
10070f5a8:     	cbz	x8, 0x10070ff10 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x150c>
10070f5ac:     	ldr	x2, [x25, #0xb8]
10070f5b0:     	mov	x0, x21
10070f5b4:     	mov	x1, x28
10070f5b8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10070f5bc:     	mov	x24, x0
10070f5c0:     	cbz	x0, 0x10070ff18 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1514>
10070f5c4:     	ldr	x1, [sp, #0x50]
10070f5c8:     	ldr	x8, [x1]
10070f5cc:     	add	x8, x8, #0x1
10070f5d0:     	str	x8, [x1]
10070f5d4:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070f5d8:     	ldr	x2, [x8, #0x4a8]
10070f5dc:     	mov	x0, x21
10070f5e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070f5e4:     	cbz	x0, 0x1007102a0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x189c>
10070f5e8:     	mov	x23, x0
10070f5ec:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070f5f0:     	ldr	x2, [x8, #0x4b0]
10070f5f4:     	mov	x0, x21
10070f5f8:     	ldr	x1, [sp, #0x88]
10070f5fc:     	bl	0x100711154 <_LOOKUP_SUBSCRIPT>
10070f600:     	cbz	x0, 0x10071022c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1828>
10070f604:     	mov	x20, x0
10070f608:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070f60c:     	ldr	x2, [x8, #0x2e0]
10070f610:     	mov	x0, x21
10070f614:     	mov	x1, x20
10070f618:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070f61c:     	mov	x27, x0
10070f620:     	ldr	x8, [x20]
10070f624:     	subs	x8, x8, #0x1
10070f628:     	str	x8, [x20]
10070f62c:     	b.ne	0x10070f640 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xc3c>
10070f630:     	ldr	x8, [x20, #0x8]
10070f634:     	ldr	x8, [x8, #0x30]
10070f638:     	mov	x0, x20
10070f63c:     	blr	x8
10070f640:     	cbz	x27, 0x10071022c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1828>
10070f644:     	mov	w8, #0x7a               ; =122
10070f648:     	str	w8, [x19, #0x28]
10070f64c:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070f650:     	ldr	x2, [x8, #0x4b8]
10070f654:     	mov	x0, x21
10070f658:     	mov	x1, x27
10070f65c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10070f660:     	mov	x20, x0
10070f664:     	ldr	x8, [x27]
10070f668:     	subs	x8, x8, #0x1
10070f66c:     	str	x8, [x27]
10070f670:     	b.ne	0x10070f684 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xc80>
10070f674:     	ldr	x8, [x27, #0x8]
10070f678:     	ldr	x8, [x8, #0x30]
10070f67c:     	mov	x0, x27
10070f680:     	blr	x8
10070f684:     	cbz	x20, 0x10071022c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1828>
10070f688:     	mov	w8, #0x7a               ; =122
10070f68c:     	str	w8, [x19, #0x28]
10070f690:     	mov	x0, x21
10070f694:     	mov	x1, x23
10070f698:     	mov	x2, x20
10070f69c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10070f6a0:     	mov	x27, x0
10070f6a4:     	ldr	x8, [x23]
10070f6a8:     	subs	x8, x8, #0x1
10070f6ac:     	str	x8, [x23]
10070f6b0:     	b.eq	0x10071026c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1868>
10070f6b4:     	ldr	x8, [x20]
10070f6b8:     	subs	x8, x8, #0x1
10070f6bc:     	str	x8, [x20]
10070f6c0:     	b.eq	0x10071028c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1888>
10070f6c4:     	cbz	x27, 0x1007102a0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x189c>
10070f6c8:     	ldr	x8, [x27]
10070f6cc:     	subs	x8, x8, #0x1
10070f6d0:     	str	x8, [x27]
10070f6d4:     	b.ne	0x10070f6e8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xce4>
10070f6d8:     	ldr	x8, [x27, #0x8]
10070f6dc:     	ldr	x8, [x8, #0x30]
10070f6e0:     	mov	x0, x27
10070f6e4:     	blr	x8
10070f6e8:     	mov	w8, #0x79               ; =121
10070f6ec:     	str	w8, [x19, #0x28]
10070f6f0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070f6f4:     	ldr	x2, [x8, #0x3c0]
10070f6f8:     	mov	x0, x21
10070f6fc:     	mov	x1, x24
10070f700:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10070f704:     	cbnz	x0, 0x10071059c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1b98>
10070f708:     	ldr	q0, [x21, #0x60]
10070f70c:     	stur	q0, [x29, #-0x100]
10070f710:     	ldr	x8, [x21, #0x70]
10070f714:     	stur	x8, [x29, #-0xf0]
10070f718:     	stp	xzr, xzr, [x21, #0x68]
10070f71c:     	str	xzr, [x21, #0x60]
10070f720:     	mov	w20, #0x79              ; =121
10070f724:     	b	0x10071049c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1a98>
10070f728:     	mov	x8, x21
10070f72c:     	ldr	q0, [x8, #0x60]!
10070f730:     	stur	q0, [x29, #-0x100]
10070f734:     	ldr	x9, [x21, #0x70]
10070f738:     	stur	x9, [x29, #-0xf0]
10070f73c:     	stp	xzr, xzr, [x8]
10070f740:     	str	xzr, [x8, #0x10]
10070f744:     	mov	x22, #0x0               ; =0
10070f748:     	mov	x10, #0x0               ; =0
10070f74c:     	mov	x25, #0x0               ; =0
10070f750:     	mov	x27, #0x0               ; =0
10070f754:     	mov	x28, #0x0               ; =0
10070f758:     	ldur	q0, [x29, #-0x100]
10070f75c:     	str	q0, [sp, #0xb0]
10070f760:     	ldur	x8, [x29, #-0xf0]
10070f764:     	str	x8, [sp, #0xc0]
10070f768:     	mov	w20, #0x77              ; =119
10070f76c:     	ldr	x9, [sp, #0x78]
10070f770:     	ldr	q0, [sp, #0xb0]
10070f774:     	stur	q0, [x29, #-0x100]
10070f778:     	ldr	x8, [sp, #0xc0]
10070f77c:     	stur	x8, [x29, #-0xf0]
10070f780:     	mov	x24, x22
10070f784:     	b	0x10070ee88 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x484>
10070f788:     	mov	x26, #0x0               ; =0
10070f78c:     	b	0x10070f798 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xd94>
10070f790:     	mov	x26, #0x0               ; =0
10070f794:     	mov	x24, #0x0               ; =0
10070f798:     	str	xzr, [sp, #0x70]
10070f79c:     	mov	x27, #0x0               ; =0
10070f7a0:     	mov	x25, #0x0               ; =0
10070f7a4:     	mov	x10, #0x0               ; =0
10070f7a8:     	mov	x22, #0x0               ; =0
10070f7ac:     	ldr	q0, [x21, #0x60]
10070f7b0:     	stur	q0, [x29, #-0x100]
10070f7b4:     	ldr	x8, [x21, #0x70]
10070f7b8:     	stur	x8, [x29, #-0xf0]
10070f7bc:     	stp	xzr, xzr, [x21, #0x68]
10070f7c0:     	str	xzr, [x21, #0x60]
10070f7c4:     	mov	w20, #0x77              ; =119
10070f7c8:     	b	0x10070fa18 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1014>
10070f7cc:     	ldr	q0, [x21, #0x60]
10070f7d0:     	stur	q0, [x29, #-0x100]
10070f7d4:     	ldr	x8, [x21, #0x70]
10070f7d8:     	stur	x8, [x29, #-0xf0]
10070f7dc:     	stp	xzr, xzr, [x21, #0x68]
10070f7e0:     	str	xzr, [x21, #0x60]
10070f7e4:     	ldur	q0, [x29, #-0x100]
10070f7e8:     	stur	q0, [x29, #-0xa0]
10070f7ec:     	ldur	x8, [x29, #-0xf0]
10070f7f0:     	stur	x8, [x29, #-0x90]
10070f7f4:     	str	xzr, [sp, #0x70]
10070f7f8:     	mov	x27, #0x0               ; =0
10070f7fc:     	mov	x25, #0x0               ; =0
10070f800:     	mov	x26, #0x0               ; =0
10070f804:     	ldur	q0, [x29, #-0xa0]
10070f808:     	stur	q0, [x29, #-0x100]
10070f80c:     	ldur	x8, [x29, #-0x90]
10070f810:     	stur	x8, [x29, #-0xf0]
10070f814:     	mov	w1, #0x78               ; =120
10070f818:     	ldur	q0, [x29, #-0x100]
10070f81c:     	str	q0, [sp, #0xf0]
10070f820:     	ldur	x8, [x29, #-0xf0]
10070f824:     	str	x8, [sp, #0x100]
10070f828:     	stp	xzr, xzr, [x29, #-0xf8]
10070f82c:     	stur	xzr, [x29, #-0x100]
10070f830:     	ldr	x23, [x21, #0x140]
10070f834:     	cbz	x23, 0x10070f844 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xe40>
10070f838:     	ldr	x8, [x23]
10070f83c:     	add	x8, x8, #0x1
10070f840:     	str	x8, [x23]
10070f844:     	str	x26, [sp, #0x60]
10070f848:     	ldr	x20, [sp, #0x100]
10070f84c:     	cbz	x20, 0x10070f870 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xe6c>
10070f850:     	cbz	w1, 0x10070f8ac <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xea8>
10070f854:     	mov	x0, x19
10070f858:     	bl	0x102443930 <_MAKE_TRACEBACK>
10070f85c:     	str	x20, [x0, #0x10]
10070f860:     	ldr	x8, [x20]
10070f864:     	add	x8, x8, #0x1
10070f868:     	str	x8, [x20]
10070f86c:     	b	0x10070f878 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xe74>
10070f870:     	mov	x0, x19
10070f874:     	bl	0x102443930 <_MAKE_TRACEBACK>
10070f878:     	ldr	x8, [sp, #0x100]
10070f87c:     	cbz	x8, 0x10070f8a8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xea4>
10070f880:     	ldr	x9, [x8]
10070f884:     	subs	x9, x9, #0x1
10070f888:     	str	x9, [x8]
10070f88c:     	b.ne	0x10070f8a8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xea4>
10070f890:     	ldr	x9, [x8, #0x8]
10070f894:     	ldr	x9, [x9, #0x30]
10070f898:     	mov	x20, x0
10070f89c:     	mov	x0, x8
10070f8a0:     	blr	x9
10070f8a4:     	mov	x0, x20
10070f8a8:     	str	x0, [sp, #0x100]
10070f8ac:     	add	x1, sp, #0xf0
10070f8b0:     	mov	x0, x21
10070f8b4:     	bl	0x1007076e8 <_PUBLISH_CURRENT_EXCEPTION>
10070f8b8:     	ldr	x8, [x21, #0x140]
10070f8bc:     	ldr	x1, [x8, #0x8]
10070f8c0:     	ldr	x2, [x22]
10070f8c4:     	mov	x0, x21
10070f8c8:     	bl	0x100707828 <_EXCEPTION_MATCH_BOOL>
10070f8cc:     	mov	x22, x0
10070f8d0:     	cbz	w0, 0x10070f970 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xf6c>
10070f8d4:     	ldr	x8, [x21, #0x140]
10070f8d8:     	ldr	x9, [x8, #0x8]
10070f8dc:     	ldr	x10, [x8, #0x28]
10070f8e0:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070f8e4:     	ldr	x11, [x11, #0x388]
10070f8e8:     	cmp	x10, #0x0
10070f8ec:     	csel	x10, x11, x10, eq
10070f8f0:     	mov	w11, #0x77              ; =119
10070f8f4:     	str	w11, [x19, #0x28]
10070f8f8:     	stp	x9, x8, [x29, #-0xe0]
10070f8fc:     	stur	x10, [x29, #-0xd0]
10070f900:     	sub	x2, x29, #0xe0
10070f904:     	mov	x0, x21
10070f908:     	ldr	x1, [sp, #0x68]
10070f90c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10070f910:     	cbz	x0, 0x10070f950 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xf4c>
10070f914:     	mov	x20, x0
10070f918:     	bl	0x100707628 <_CHECK_IF_TRUE>
10070f91c:     	ldr	x8, [x20]
10070f920:     	subs	x8, x8, #0x1
10070f924:     	str	x8, [x20]
10070f928:     	b.ne	0x10070f944 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xf40>
10070f92c:     	ldr	x8, [x20, #0x8]
10070f930:     	ldr	x8, [x8, #0x30]
10070f934:     	mov	x26, x0
10070f938:     	mov	x0, x20
10070f93c:     	blr	x8
10070f940:     	mov	x0, x26
10070f944:     	cbz	w0, 0x10070f970 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xf6c>
10070f948:     	cmn	w0, #0x1
10070f94c:     	b.ne	0x10070fb40 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x113c>
10070f950:     	ldr	q0, [x21, #0x60]
10070f954:     	stur	q0, [x29, #-0x100]
10070f958:     	ldr	x8, [x21, #0x70]
10070f95c:     	stur	x8, [x29, #-0xf0]
10070f960:     	stp	xzr, xzr, [x21, #0x68]
10070f964:     	str	xzr, [x21, #0x60]
10070f968:     	mov	w20, #0x77              ; =119
10070f96c:     	b	0x10070f9a0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xf9c>
10070f970:     	sub	x1, x29, #0x100
10070f974:     	mov	x0, x21
10070f978:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10070f97c:     	tbz	w0, #0x0, 0x100710718 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1d14>
10070f980:     	mov	w20, #0x0               ; =0
10070f984:     	ldur	x8, [x29, #-0xf0]
10070f988:     	cbz	x8, 0x10070f9a0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xf9c>
10070f98c:     	ldr	x9, [x8, #0x18]
10070f990:     	cmp	x9, x19
10070f994:     	b.ne	0x10070f9a0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xf9c>
10070f998:     	ldr	w8, [x8, #0x24]
10070f99c:     	str	w8, [x19, #0x28]
10070f9a0:     	ldur	q0, [x29, #-0x100]
10070f9a4:     	stur	q0, [x29, #-0xe0]
10070f9a8:     	ldur	x8, [x29, #-0xf0]
10070f9ac:     	stur	x8, [x29, #-0xd0]
10070f9b0:     	stp	xzr, xzr, [x29, #-0xf8]
10070f9b4:     	stur	xzr, [x29, #-0x100]
10070f9b8:     	ldr	x0, [x21, #0x140]
10070f9bc:     	str	x23, [x21, #0x140]
10070f9c0:     	cbz	x0, 0x10070f9e0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xfdc>
10070f9c4:     	ldr	x8, [x0]
10070f9c8:     	subs	x8, x8, #0x1
10070f9cc:     	str	x8, [x0]
10070f9d0:     	b.ne	0x10070f9e0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xfdc>
10070f9d4:     	ldr	x8, [x0, #0x8]
10070f9d8:     	ldr	x8, [x8, #0x30]
10070f9dc:     	blr	x8
10070f9e0:     	ldur	q0, [x29, #-0xe0]
10070f9e4:     	str	q0, [sp, #0xd0]
10070f9e8:     	ldur	x8, [x29, #-0xd0]
10070f9ec:     	str	x8, [sp, #0xe0]
10070f9f0:     	stp	xzr, xzr, [x29, #-0xf8]
10070f9f4:     	stur	xzr, [x29, #-0x100]
10070f9f8:     	cbz	w22, 0x10070fac4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x10c0>
10070f9fc:     	ldur	q0, [x29, #-0xe0]
10070fa00:     	stur	q0, [x29, #-0x100]
10070fa04:     	ldur	x8, [x29, #-0xd0]
10070fa08:     	stur	x8, [x29, #-0xf0]
10070fa0c:     	mov	x22, x24
10070fa10:     	ldr	x10, [sp, #0x60]
10070fa14:     	ldr	x26, [sp, #0x68]
10070fa18:     	ldur	q0, [x29, #-0x100]
10070fa1c:     	str	q0, [sp, #0xb0]
10070fa20:     	ldur	x8, [x29, #-0xf0]
10070fa24:     	str	x8, [sp, #0xc0]
10070fa28:     	stp	xzr, xzr, [x29, #-0xf8]
10070fa2c:     	stur	xzr, [x29, #-0x100]
10070fa30:     	ldr	x8, [x28]
10070fa34:     	subs	x8, x8, #0x1
10070fa38:     	str	x8, [x28]
10070fa3c:     	ldr	x9, [sp, #0x78]
10070fa40:     	b.ne	0x10070fa60 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x105c>
10070fa44:     	ldr	x8, [x28, #0x8]
10070fa48:     	ldr	x8, [x8, #0x30]
10070fa4c:     	mov	x23, x10
10070fa50:     	mov	x0, x28
10070fa54:     	blr	x8
10070fa58:     	mov	x10, x23
10070fa5c:     	ldr	x9, [sp, #0x78]
10070fa60:     	cbz	x24, 0x10070fa90 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x108c>
10070fa64:     	ldr	x8, [x24]
10070fa68:     	subs	x8, x8, #0x1
10070fa6c:     	str	x8, [x24]
10070fa70:     	b.ne	0x10070fa90 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x108c>
10070fa74:     	ldr	x8, [x24, #0x8]
10070fa78:     	ldr	x8, [x8, #0x30]
10070fa7c:     	mov	x23, x10
10070fa80:     	mov	x0, x24
10070fa84:     	blr	x8
10070fa88:     	mov	x10, x23
10070fa8c:     	ldr	x9, [sp, #0x78]
10070fa90:     	ldr	x28, [sp, #0x70]
10070fa94:     	cbz	x26, 0x10070f770 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xd6c>
10070fa98:     	ldr	x8, [x26]
10070fa9c:     	subs	x8, x8, #0x1
10070faa0:     	str	x8, [x26]
10070faa4:     	b.ne	0x10070f770 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xd6c>
10070faa8:     	ldr	x8, [x26, #0x8]
10070faac:     	ldr	x8, [x8, #0x30]
10070fab0:     	mov	x23, x10
10070fab4:     	mov	x0, x26
10070fab8:     	blr	x8
10070fabc:     	mov	x10, x23
10070fac0:     	b	0x10070f76c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xd68>
10070fac4:     	mov	w8, #0x77               ; =119
10070fac8:     	str	w8, [x19, #0x28]
10070facc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070fad0:     	ldr	x2, [x8, #0x3c0]
10070fad4:     	mov	x0, x21
10070fad8:     	ldr	x1, [sp, #0x68]
10070fadc:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10070fae0:     	cbz	x0, 0x10070fca8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x12a4>
10070fae4:     	ldr	x8, [x0]
10070fae8:     	subs	x8, x8, #0x1
10070faec:     	str	x8, [x0]
10070faf0:     	b.ne	0x10070f9fc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xff8>
10070faf4:     	ldr	x8, [x0, #0x8]
10070faf8:     	ldr	x8, [x8, #0x30]
10070fafc:     	blr	x8
10070fb00:     	b	0x10070f9fc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xff8>
10070fb04:     	ldr	q0, [x21, #0x60]
10070fb08:     	stur	q0, [x29, #-0x100]
10070fb0c:     	ldr	x8, [x21, #0x70]
10070fb10:     	stur	x8, [x29, #-0xf0]
10070fb14:     	stp	xzr, xzr, [x21, #0x68]
10070fb18:     	str	xzr, [x21, #0x60]
10070fb1c:     	ldr	x8, [x25]
10070fb20:     	subs	x8, x8, #0x1
10070fb24:     	str	x8, [x25]
10070fb28:     	b.ne	0x10070f7e4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xde0>
10070fb2c:     	ldr	x8, [x25, #0x8]
10070fb30:     	ldr	x8, [x8, #0x30]
10070fb34:     	mov	x0, x25
10070fb38:     	blr	x8
10070fb3c:     	b	0x10070f7e4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xde0>
10070fb40:     	ldr	x0, [x21, #0x140]
10070fb44:     	str	x23, [x21, #0x140]
10070fb48:     	cbz	x0, 0x10070fb68 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1164>
10070fb4c:     	ldr	x8, [x0]
10070fb50:     	subs	x8, x8, #0x1
10070fb54:     	str	x8, [x0]
10070fb58:     	b.ne	0x10070fb68 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1164>
10070fb5c:     	ldr	x8, [x0, #0x8]
10070fb60:     	ldr	x8, [x8, #0x30]
10070fb64:     	blr	x8
10070fb68:     	ldr	x8, [x28]
10070fb6c:     	subs	x8, x8, #0x1
10070fb70:     	str	x8, [x28]
10070fb74:     	b.eq	0x10070fdbc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x13b8>
10070fb78:     	ldr	x8, [x24]
10070fb7c:     	subs	x8, x8, #0x1
10070fb80:     	str	x8, [x24]
10070fb84:     	b.eq	0x10070fddc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x13d8>
10070fb88:     	ldr	x0, [sp, #0x68]
10070fb8c:     	ldr	x8, [x0]
10070fb90:     	subs	x8, x8, #0x1
10070fb94:     	str	x8, [x0]
10070fb98:     	b.eq	0x10070fe00 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x13fc>
10070fb9c:     	mov	x0, x21
10070fba0:     	mov	w1, #0x2                ; =2
10070fba4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10070fba8:     	ldr	x9, [sp, #0x78]
10070fbac:     	ldr	x8, [x9]
10070fbb0:     	add	x8, x8, #0x1
10070fbb4:     	str	x8, [x9]
10070fbb8:     	str	x0, [sp, #0x68]
10070fbbc:     	str	x9, [x0, #0x18]
10070fbc0:     	bl	0x10070d764 <_module_var_accessor_backend$services$canvas_collaboration$network$hashlib>
10070fbc4:     	cbz	x0, 0x100710a90 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x208c>
10070fbc8:     	mov	x1, x0
10070fbcc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070fbd0:     	ldr	x2, [x8, #0x240]
10070fbd4:     	mov	x0, x21
10070fbd8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070fbdc:     	cbz	x0, 0x100710070 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x166c>
10070fbe0:     	mov	x22, x0
10070fbe4:     	bl	0x10070d3f8 <_module_var_accessor_backend$services$canvas_collaboration$network$ssl>
10070fbe8:     	cbz	x0, 0x100710b00 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x20fc>
10070fbec:     	mov	x1, x0
10070fbf0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070fbf4:     	ldr	x2, [x8, #0x4f8]
10070fbf8:     	mov	x0, x21
10070fbfc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070fc00:     	cbz	x0, 0x10070fecc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x14c8>
10070fc04:     	mov	x20, x0
10070fc08:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070fc0c:     	ldr	x2, [x8, #0x4b0]
10070fc10:     	mov	x0, x21
10070fc14:     	ldr	x1, [sp, #0x88]
10070fc18:     	bl	0x100711154 <_LOOKUP_SUBSCRIPT>
10070fc1c:     	cbz	x0, 0x10070fe3c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1438>
10070fc20:     	mov	x28, x0
10070fc24:     	mov	w8, #0x7f               ; =127
10070fc28:     	str	w8, [x19, #0x28]
10070fc2c:     	mov	x0, x21
10070fc30:     	mov	x1, x20
10070fc34:     	mov	x2, x28
10070fc38:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10070fc3c:     	mov	x23, x0
10070fc40:     	ldr	x8, [x20]
10070fc44:     	subs	x8, x8, #0x1
10070fc48:     	str	x8, [x20]
10070fc4c:     	b.eq	0x10070fe98 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1494>
10070fc50:     	ldr	x8, [x28]
10070fc54:     	subs	x8, x8, #0x1
10070fc58:     	str	x8, [x28]
10070fc5c:     	b.eq	0x10070feb8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x14b4>
10070fc60:     	cbz	x23, 0x10070fecc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x14c8>
10070fc64:     	mov	w8, #0x7f               ; =127
10070fc68:     	str	w8, [x19, #0x28]
10070fc6c:     	mov	x0, x21
10070fc70:     	mov	x1, x22
10070fc74:     	mov	x2, x23
10070fc78:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10070fc7c:     	mov	x20, x0
10070fc80:     	ldr	x8, [x22]
10070fc84:     	subs	x8, x8, #0x1
10070fc88:     	str	x8, [x22]
10070fc8c:     	b.eq	0x10070ffb8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x15b4>
10070fc90:     	ldr	x8, [x23]
10070fc94:     	subs	x8, x8, #0x1
10070fc98:     	str	x8, [x23]
10070fc9c:     	b.eq	0x10070ffd8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x15d4>
10070fca0:     	cbnz	x20, 0x10070ffec <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x15e8>
10070fca4:     	b	0x100710070 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x166c>
10070fca8:     	ldr	q0, [x21, #0x60]
10070fcac:     	stur	q0, [x29, #-0x100]
10070fcb0:     	ldr	x8, [x21, #0x70]
10070fcb4:     	stur	x8, [x29, #-0xf0]
10070fcb8:     	stp	xzr, xzr, [x21, #0x68]
10070fcbc:     	str	xzr, [x21, #0x60]
10070fcc0:     	add	x0, sp, #0xd0
10070fcc4:     	bl	0x10070dd18 <_RELEASE_ERROR_OCCURRED_STATE>
10070fcc8:     	mov	w20, #0x77              ; =119
10070fccc:     	b	0x10070fa0c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1008>
10070fcd0:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070fcd4:     	ldr	x2, [x8, #0x198]
10070fcd8:     	sub	x1, x29, #0x100
10070fcdc:     	mov	x0, x21
10070fce0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070fce4:     	b	0x10070edac <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x3a8>
10070fce8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070fcec:     	ldr	x2, [x8, #0x198]
10070fcf0:     	sub	x1, x29, #0x100
10070fcf4:     	mov	x0, x21
10070fcf8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070fcfc:     	ldr	x8, [x20]
10070fd00:     	subs	x8, x8, #0x1
10070fd04:     	str	x8, [x20]
10070fd08:     	b.ne	0x10070edac <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x3a8>
10070fd0c:     	b	0x10070ed9c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x398>
10070fd10:     	ldr	x0, [sp, #0x60]
10070fd14:     	b	0x10070fd1c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1318>
10070fd18:     	mov	x23, #0x0               ; =0
10070fd1c:     	ldur	q0, [x29, #-0x100]
10070fd20:     	stur	q0, [x29, #-0x80]
10070fd24:     	ldur	x8, [x29, #-0xf0]
10070fd28:     	stur	x8, [x29, #-0x70]
10070fd2c:     	stp	xzr, xzr, [x29, #-0xf8]
10070fd30:     	stur	xzr, [x29, #-0x100]
10070fd34:     	ldr	x8, [x20]
10070fd38:     	subs	x8, x8, #0x1
10070fd3c:     	str	x8, [x20]
10070fd40:     	b.ne	0x10070fd5c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1358>
10070fd44:     	ldr	x8, [x20, #0x8]
10070fd48:     	ldr	x8, [x8, #0x30]
10070fd4c:     	mov	x25, x0
10070fd50:     	mov	x0, x20
10070fd54:     	blr	x8
10070fd58:     	mov	x0, x25
10070fd5c:     	ldur	q0, [x29, #-0x80]
10070fd60:     	stur	q0, [x29, #-0xa0]
10070fd64:     	ldur	x8, [x29, #-0x70]
10070fd68:     	stur	x8, [x29, #-0x90]
10070fd6c:     	stp	xzr, xzr, [x29, #-0xf8]
10070fd70:     	stur	xzr, [x29, #-0x100]
10070fd74:     	cbz	x0, 0x10070fd94 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1390>
10070fd78:     	ldr	x8, [x0]
10070fd7c:     	subs	x8, x8, #0x1
10070fd80:     	str	x8, [x0]
10070fd84:     	b.ne	0x10070fd94 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1390>
10070fd88:     	ldr	x8, [x0, #0x8]
10070fd8c:     	ldr	x8, [x8, #0x30]
10070fd90:     	blr	x8
10070fd94:     	cbz	x23, 0x10070f7f4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xdf0>
10070fd98:     	ldr	x8, [x23]
10070fd9c:     	subs	x8, x8, #0x1
10070fda0:     	str	x8, [x23]
10070fda4:     	b.ne	0x10070f7f4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xdf0>
10070fda8:     	ldr	x8, [x23, #0x8]
10070fdac:     	ldr	x8, [x8, #0x30]
10070fdb0:     	mov	x0, x23
10070fdb4:     	blr	x8
10070fdb8:     	b	0x10070f7f4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xdf0>
10070fdbc:     	ldr	x8, [x28, #0x8]
10070fdc0:     	ldr	x8, [x8, #0x30]
10070fdc4:     	mov	x0, x28
10070fdc8:     	blr	x8
10070fdcc:     	ldr	x8, [x24]
10070fdd0:     	subs	x8, x8, #0x1
10070fdd4:     	str	x8, [x24]
10070fdd8:     	b.ne	0x10070fb88 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1184>
10070fddc:     	ldr	x8, [x24, #0x8]
10070fde0:     	ldr	x8, [x8, #0x30]
10070fde4:     	mov	x0, x24
10070fde8:     	blr	x8
10070fdec:     	ldr	x0, [sp, #0x68]
10070fdf0:     	ldr	x8, [x0]
10070fdf4:     	subs	x8, x8, #0x1
10070fdf8:     	str	x8, [x0]
10070fdfc:     	b.ne	0x10070fb9c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1198>
10070fe00:     	ldr	x8, [x0, #0x8]
10070fe04:     	ldr	x8, [x8, #0x30]
10070fe08:     	blr	x8
10070fe0c:     	b	0x10070fb9c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1198>
10070fe10:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070fe14:     	ldr	x2, [x8, #0x198]
10070fe18:     	sub	x1, x29, #0x100
10070fe1c:     	mov	x0, x21
10070fe20:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070fe24:     	mov	x28, #0x0               ; =0
10070fe28:     	mov	x27, #0x0               ; =0
10070fe2c:     	mov	x25, #0x0               ; =0
10070fe30:     	mov	x10, #0x0               ; =0
10070fe34:     	mov	x24, #0x0               ; =0
10070fe38:     	b	0x10070ee80 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x47c>
10070fe3c:     	ldr	q0, [x21, #0x60]
10070fe40:     	stur	q0, [x29, #-0x100]
10070fe44:     	ldr	x8, [x21, #0x70]
10070fe48:     	stur	x8, [x29, #-0xf0]
10070fe4c:     	stp	xzr, xzr, [x21, #0x68]
10070fe50:     	str	xzr, [x21, #0x60]
10070fe54:     	ldr	x8, [x22]
10070fe58:     	subs	x8, x8, #0x1
10070fe5c:     	str	x8, [x22]
10070fe60:     	b.ne	0x10070fe74 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1470>
10070fe64:     	ldr	x8, [x22, #0x8]
10070fe68:     	ldr	x8, [x8, #0x30]
10070fe6c:     	mov	x0, x22
10070fe70:     	blr	x8
10070fe74:     	ldr	x8, [x20]
10070fe78:     	subs	x8, x8, #0x1
10070fe7c:     	str	x8, [x20]
10070fe80:     	ldp	x0, x28, [sp, #0x68]
10070fe84:     	b.ne	0x10071008c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1688>
10070fe88:     	ldr	x8, [x20, #0x8]
10070fe8c:     	ldr	x8, [x8, #0x30]
10070fe90:     	mov	x0, x20
10070fe94:     	b	0x10070ff04 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1500>
10070fe98:     	ldr	x8, [x20, #0x8]
10070fe9c:     	ldr	x8, [x8, #0x30]
10070fea0:     	mov	x0, x20
10070fea4:     	blr	x8
10070fea8:     	ldr	x8, [x28]
10070feac:     	subs	x8, x8, #0x1
10070feb0:     	str	x8, [x28]
10070feb4:     	b.ne	0x10070fc60 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x125c>
10070feb8:     	ldr	x8, [x28, #0x8]
10070febc:     	ldr	x8, [x8, #0x30]
10070fec0:     	mov	x0, x28
10070fec4:     	blr	x8
10070fec8:     	cbnz	x23, 0x10070fc64 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1260>
10070fecc:     	ldr	q0, [x21, #0x60]
10070fed0:     	stur	q0, [x29, #-0x100]
10070fed4:     	ldr	x8, [x21, #0x70]
10070fed8:     	stur	x8, [x29, #-0xf0]
10070fedc:     	stp	xzr, xzr, [x21, #0x68]
10070fee0:     	str	xzr, [x21, #0x60]
10070fee4:     	ldr	x8, [x22]
10070fee8:     	subs	x8, x8, #0x1
10070feec:     	str	x8, [x22]
10070fef0:     	ldp	x0, x28, [sp, #0x68]
10070fef4:     	b.ne	0x10071008c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1688>
10070fef8:     	ldr	x8, [x22, #0x8]
10070fefc:     	ldr	x8, [x8, #0x30]
10070ff00:     	mov	x0, x22
10070ff04:     	blr	x8
10070ff08:     	ldr	x0, [sp, #0x68]
10070ff0c:     	b	0x10071008c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1688>
10070ff10:     	mov	x24, #0x0               ; =0
10070ff14:     	str	xzr, [sp, #0x50]
10070ff18:     	mov	x27, #0x0               ; =0
10070ff1c:     	ldr	q0, [x21, #0x60]
10070ff20:     	stur	q0, [x29, #-0x100]
10070ff24:     	ldr	x8, [x21, #0x70]
10070ff28:     	stur	x8, [x29, #-0xf0]
10070ff2c:     	stp	xzr, xzr, [x21, #0x68]
10070ff30:     	str	xzr, [x21, #0x60]
10070ff34:     	mov	w20, #0x79              ; =121
10070ff38:     	b	0x1007104a0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1a9c>
10070ff3c:     	ldr	x8, [x20, #0x8]
10070ff40:     	ldr	x8, [x8, #0x30]
10070ff44:     	mov	x0, x20
10070ff48:     	blr	x8
10070ff4c:     	ldr	x8, [sp, #0x60]
10070ff50:     	ldr	x8, [x8]
10070ff54:     	cbnz	x8, 0x10070f514 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xb10>
10070ff58:     	ldr	x0, [sp, #0x60]
10070ff5c:     	ldr	x8, [x0, #0x8]
10070ff60:     	ldr	x8, [x8, #0x30]
10070ff64:     	blr	x8
10070ff68:     	ldr	x8, [sp, #0x58]
10070ff6c:     	ldr	x8, [x8]
10070ff70:     	cbnz	x8, 0x10070f520 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xb1c>
10070ff74:     	ldr	x0, [sp, #0x58]
10070ff78:     	ldr	x8, [x0, #0x8]
10070ff7c:     	ldr	x8, [x8, #0x30]
10070ff80:     	blr	x8
10070ff84:     	b	0x10070f520 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xb1c>
10070ff88:     	mov	x27, #0x0               ; =0
10070ff8c:     	ldr	q0, [x21, #0x60]
10070ff90:     	stur	q0, [x29, #-0x100]
10070ff94:     	ldr	x8, [x21, #0x70]
10070ff98:     	stur	x8, [x29, #-0xf0]
10070ff9c:     	stp	xzr, xzr, [x21, #0x68]
10070ffa0:     	str	xzr, [x21, #0x60]
10070ffa4:     	str	x8, [sp, #0x140]
10070ffa8:     	ldur	q0, [x29, #-0x100]
10070ffac:     	str	q0, [sp, #0x130]
10070ffb0:     	mov	w20, #0x79              ; =121
10070ffb4:     	b	0x100710528 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1b24>
10070ffb8:     	ldr	x8, [x22, #0x8]
10070ffbc:     	ldr	x8, [x8, #0x30]
10070ffc0:     	mov	x0, x22
10070ffc4:     	blr	x8
10070ffc8:     	ldr	x8, [x23]
10070ffcc:     	subs	x8, x8, #0x1
10070ffd0:     	str	x8, [x23]
10070ffd4:     	b.ne	0x10070fca0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x129c>
10070ffd8:     	ldr	x8, [x23, #0x8]
10070ffdc:     	ldr	x8, [x8, #0x30]
10070ffe0:     	mov	x0, x23
10070ffe4:     	blr	x8
10070ffe8:     	cbz	x20, 0x100710070 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x166c>
10070ffec:     	mov	w8, #0x7f               ; =127
10070fff0:     	str	w8, [x19, #0x28]
10070fff4:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10070fff8:     	ldr	x2, [x8, #0x260]
10070fffc:     	mov	x0, x21
100710000:     	mov	x1, x20
100710004:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100710008:     	mov	x22, x0
10071000c:     	ldr	x8, [x20]
100710010:     	subs	x8, x8, #0x1
100710014:     	str	x8, [x20]
100710018:     	b.ne	0x10071002c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1628>
10071001c:     	ldr	x8, [x20, #0x8]
100710020:     	ldr	x8, [x8, #0x30]
100710024:     	mov	x0, x20
100710028:     	blr	x8
10071002c:     	cbz	x22, 0x100710070 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x166c>
100710030:     	ldr	x8, [sp, #0x68]
100710034:     	str	x22, [x8, #0x20]
100710038:     	ldr	x0, [x21, #0x38]
10071003c:     	bl	0x100705834 <_popFrameStack>
100710040:     	ldr	x9, [sp, #0x78]
100710044:     	ldr	x8, [x9]
100710048:     	subs	x8, x8, #0x1
10071004c:     	str	x8, [x9]
100710050:     	b.eq	0x10071011c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1718>
100710054:     	ldr	x8, [x24]
100710058:     	subs	x8, x8, #0x1
10071005c:     	str	x8, [x24]
100710060:     	b.eq	0x10071013c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1738>
100710064:     	ldr	x8, [sp, #0x60]
100710068:     	cbnz	x8, 0x100710154 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1750>
10071006c:     	b	0x100710178 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1774>
100710070:     	ldr	q0, [x21, #0x60]
100710074:     	stur	q0, [x29, #-0x100]
100710078:     	ldr	x8, [x21, #0x70]
10071007c:     	stur	x8, [x29, #-0xf0]
100710080:     	stp	xzr, xzr, [x21, #0x68]
100710084:     	str	xzr, [x21, #0x60]
100710088:     	ldp	x0, x28, [sp, #0x68]
10071008c:     	ldr	x8, [x0]
100710090:     	subs	x8, x8, #0x1
100710094:     	str	x8, [x0]
100710098:     	b.ne	0x1007100a8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x16a4>
10071009c:     	ldr	x8, [x0, #0x8]
1007100a0:     	ldr	x8, [x8, #0x30]
1007100a4:     	blr	x8
1007100a8:     	mov	w20, #0x7f              ; =127
1007100ac:     	ldr	x9, [sp, #0x78]
1007100b0:     	ldr	x10, [sp, #0x60]
1007100b4:     	b	0x10070ee88 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x484>
1007100b8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007100bc:     	ldr	x1, [x8, #0x468]
1007100c0:     	bl	0x100705408 <_GET_STRING_DICT_VALUE>
1007100c4:     	mov	x1, x0
1007100c8:     	b	0x1007100f8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x16f4>
1007100cc:     	adrp	x23, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007100d0:     	add	x23, x23, #0x20
1007100d4:     	ldr	x1, [x23, #0x448]
1007100d8:     	ldr	x2, [x1, #0x18]
1007100dc:     	mov	x0, x20
1007100e0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007100e4:     	str	x0, [x23]
1007100e8:     	ldr	x23, [sp, #0x80]
1007100ec:     	tbnz	x0, #0x3f, 0x100710100 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x16fc>
1007100f0:     	add	x8, x24, x0, lsl #4
1007100f4:     	ldr	x1, [x8, #0x8]
1007100f8:     	ldr	x23, [sp, #0x80]
1007100fc:     	cbnz	x1, 0x10070f288 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x884>
100710100:     	sub	x1, x29, #0x100
100710104:     	sub	x2, x29, #0x80
100710108:     	mov	x0, x21
10071010c:     	bl	0x102498d68 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls.cold.1>
100710110:     	tbnz	w0, #0x0, 0x10070f744 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xd40>
100710114:     	ldur	x1, [x29, #-0x80]
100710118:     	b	0x10070f288 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x884>
10071011c:     	ldr	x0, [sp, #0x78]
100710120:     	ldr	x8, [x0, #0x8]
100710124:     	ldr	x8, [x8, #0x30]
100710128:     	blr	x8
10071012c:     	ldr	x8, [x24]
100710130:     	subs	x8, x8, #0x1
100710134:     	str	x8, [x24]
100710138:     	b.ne	0x100710064 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1660>
10071013c:     	ldr	x8, [x24, #0x8]
100710140:     	ldr	x8, [x8, #0x30]
100710144:     	mov	x0, x24
100710148:     	blr	x8
10071014c:     	ldr	x8, [sp, #0x60]
100710150:     	cbz	x8, 0x100710178 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1774>
100710154:     	ldr	x9, [sp, #0x60]
100710158:     	ldr	x8, [x9]
10071015c:     	subs	x8, x8, #0x1
100710160:     	str	x8, [x9]
100710164:     	b.ne	0x100710178 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1774>
100710168:     	ldr	x0, [sp, #0x60]
10071016c:     	ldr	x8, [x0, #0x8]
100710170:     	ldr	x8, [x8, #0x30]
100710174:     	blr	x8
100710178:     	cbz	x25, 0x10071019c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1798>
10071017c:     	ldr	x8, [x25]
100710180:     	subs	x8, x8, #0x1
100710184:     	str	x8, [x25]
100710188:     	b.ne	0x10071019c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1798>
10071018c:     	mov	x0, x25
100710190:     	ldr	x8, [x25, #0x8]
100710194:     	ldr	x8, [x8, #0x30]
100710198:     	blr	x8
10071019c:     	cbz	x27, 0x1007101c0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x17bc>
1007101a0:     	ldr	x8, [x27]
1007101a4:     	subs	x8, x8, #0x1
1007101a8:     	str	x8, [x27]
1007101ac:     	b.ne	0x1007101c0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x17bc>
1007101b0:     	ldr	x8, [x27, #0x8]
1007101b4:     	ldr	x8, [x8, #0x30]
1007101b8:     	mov	x0, x27
1007101bc:     	blr	x8
1007101c0:     	ldr	x8, [sp, #0x70]
1007101c4:     	cbz	x8, 0x1007101ec <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x17e8>
1007101c8:     	ldr	x9, [sp, #0x70]
1007101cc:     	ldr	x8, [x9]
1007101d0:     	subs	x8, x8, #0x1
1007101d4:     	str	x8, [x9]
1007101d8:     	b.ne	0x1007101ec <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x17e8>
1007101dc:     	ldr	x0, [sp, #0x70]
1007101e0:     	ldr	x8, [x0, #0x8]
1007101e4:     	ldr	x8, [x8, #0x30]
1007101e8:     	blr	x8
1007101ec:     	ldr	x9, [sp, #0x80]
1007101f0:     	ldr	x8, [x9]
1007101f4:     	subs	x8, x8, #0x1
1007101f8:     	str	x8, [x9]
1007101fc:     	b.ne	0x100710210 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x180c>
100710200:     	ldr	x0, [sp, #0x80]
100710204:     	ldr	x8, [x0, #0x8]
100710208:     	ldr	x8, [x8, #0x30]
10071020c:     	blr	x8
100710210:     	ldr	x19, [sp, #0x88]
100710214:     	ldr	x8, [x19]
100710218:     	subs	x8, x8, #0x1
10071021c:     	str	x8, [x19]
100710220:     	ldr	x0, [sp, #0x68]
100710224:     	b.ne	0x10070f1b0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x7ac>
100710228:     	b	0x10070f198 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x794>
10071022c:     	ldr	q0, [x21, #0x60]
100710230:     	stur	q0, [x29, #-0x100]
100710234:     	ldr	x8, [x21, #0x70]
100710238:     	stur	x8, [x29, #-0xf0]
10071023c:     	stp	xzr, xzr, [x21, #0x68]
100710240:     	str	xzr, [x21, #0x60]
100710244:     	ldr	x8, [x23]
100710248:     	subs	x8, x8, #0x1
10071024c:     	str	x8, [x23]
100710250:     	b.ne	0x1007102b8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x18b4>
100710254:     	ldr	x8, [x23, #0x8]
100710258:     	ldr	x8, [x8, #0x30]
10071025c:     	mov	x0, x23
100710260:     	blr	x8
100710264:     	b	0x1007102b8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x18b4>
100710268:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10071026c:     	ldr	x8, [x23, #0x8]
100710270:     	ldr	x8, [x8, #0x30]
100710274:     	mov	x0, x23
100710278:     	blr	x8
10071027c:     	ldr	x8, [x20]
100710280:     	subs	x8, x8, #0x1
100710284:     	str	x8, [x20]
100710288:     	b.ne	0x10070f6c4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xcc0>
10071028c:     	ldr	x8, [x20, #0x8]
100710290:     	ldr	x8, [x8, #0x30]
100710294:     	mov	x0, x20
100710298:     	blr	x8
10071029c:     	cbnz	x27, 0x10070f6c8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xcc4>
1007102a0:     	ldr	q0, [x21, #0x60]
1007102a4:     	stur	q0, [x29, #-0x100]
1007102a8:     	ldr	x8, [x21, #0x70]
1007102ac:     	stur	x8, [x29, #-0xf0]
1007102b0:     	stp	xzr, xzr, [x21, #0x68]
1007102b4:     	str	xzr, [x21, #0x60]
1007102b8:     	ldur	q0, [x29, #-0x100]
1007102bc:     	stur	q0, [x29, #-0x80]
1007102c0:     	ldur	x8, [x29, #-0xf0]
1007102c4:     	stur	x8, [x29, #-0x70]
1007102c8:     	stp	xzr, xzr, [x29, #-0xf8]
1007102cc:     	stur	xzr, [x29, #-0x100]
1007102d0:     	ldr	x8, [x21, #0x140]
1007102d4:     	str	x8, [sp, #0x70]
1007102d8:     	cbz	x8, 0x1007102ec <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x18e8>
1007102dc:     	ldr	x9, [sp, #0x70]
1007102e0:     	ldr	x8, [x9]
1007102e4:     	add	x8, x8, #0x1
1007102e8:     	str	x8, [x9]
1007102ec:     	ldur	x23, [x29, #-0x70]
1007102f0:     	mov	x0, x19
1007102f4:     	mov	w1, #0x7a               ; =122
1007102f8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007102fc:     	mov	x20, x0
100710300:     	cbz	x23, 0x100710314 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1910>
100710304:     	str	x23, [x20, #0x10]
100710308:     	ldr	x8, [x23]
10071030c:     	add	x8, x8, #0x1
100710310:     	str	x8, [x23]
100710314:     	ldur	x0, [x29, #-0x70]
100710318:     	cbz	x0, 0x100710338 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1934>
10071031c:     	ldr	x8, [x0]
100710320:     	subs	x8, x8, #0x1
100710324:     	str	x8, [x0]
100710328:     	b.ne	0x100710338 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1934>
10071032c:     	ldr	x8, [x0, #0x8]
100710330:     	ldr	x8, [x8, #0x30]
100710334:     	blr	x8
100710338:     	stur	x20, [x29, #-0x70]
10071033c:     	sub	x1, x29, #0x80
100710340:     	mov	x0, x21
100710344:     	bl	0x1007076e8 <_PUBLISH_CURRENT_EXCEPTION>
100710348:     	ldr	x8, [x21, #0x140]
10071034c:     	ldr	x1, [x8, #0x8]
100710350:     	ldr	x2, [x22]
100710354:     	mov	x0, x21
100710358:     	bl	0x100707828 <_EXCEPTION_MATCH_BOOL>
10071035c:     	mov	x23, x0
100710360:     	cbz	w0, 0x1007103fc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x19f8>
100710364:     	ldr	x8, [x21, #0x140]
100710368:     	ldr	x9, [x8, #0x8]
10071036c:     	ldr	x10, [x8, #0x28]
100710370:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100710374:     	ldr	x11, [x11, #0x388]
100710378:     	cmp	x10, #0x0
10071037c:     	csel	x10, x11, x10, eq
100710380:     	mov	w11, #0x79              ; =121
100710384:     	str	w11, [x19, #0x28]
100710388:     	stp	x9, x8, [x29, #-0xa0]
10071038c:     	stur	x10, [x29, #-0x90]
100710390:     	sub	x2, x29, #0xa0
100710394:     	mov	x0, x21
100710398:     	mov	x1, x24
10071039c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1007103a0:     	cbz	x0, 0x1007103dc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x19d8>
1007103a4:     	mov	x27, x0
1007103a8:     	bl	0x100707628 <_CHECK_IF_TRUE>
1007103ac:     	mov	x20, x0
1007103b0:     	ldr	x8, [x27]
1007103b4:     	subs	x8, x8, #0x1
1007103b8:     	str	x8, [x27]
1007103bc:     	b.ne	0x1007103d0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x19cc>
1007103c0:     	ldr	x8, [x27, #0x8]
1007103c4:     	ldr	x8, [x8, #0x30]
1007103c8:     	mov	x0, x27
1007103cc:     	blr	x8
1007103d0:     	cbz	w20, 0x1007103fc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x19f8>
1007103d4:     	cmn	w20, #0x1
1007103d8:     	b.ne	0x10071058c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1b88>
1007103dc:     	ldr	q0, [x21, #0x60]
1007103e0:     	stur	q0, [x29, #-0x100]
1007103e4:     	ldr	x8, [x21, #0x70]
1007103e8:     	stur	x8, [x29, #-0xf0]
1007103ec:     	stp	xzr, xzr, [x21, #0x68]
1007103f0:     	str	xzr, [x21, #0x60]
1007103f4:     	mov	w20, #0x79              ; =121
1007103f8:     	b	0x10071042c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1a28>
1007103fc:     	sub	x1, x29, #0x100
100710400:     	mov	x0, x21
100710404:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100710408:     	tbz	w0, #0x0, 0x100710c88 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2284>
10071040c:     	mov	w20, #0x0               ; =0
100710410:     	ldur	x8, [x29, #-0xf0]
100710414:     	cbz	x8, 0x10071042c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1a28>
100710418:     	ldr	x9, [x8, #0x18]
10071041c:     	cmp	x9, x19
100710420:     	b.ne	0x10071042c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1a28>
100710424:     	ldr	w8, [x8, #0x24]
100710428:     	str	w8, [x19, #0x28]
10071042c:     	ldur	q0, [x29, #-0x100]
100710430:     	stur	q0, [x29, #-0xa0]
100710434:     	ldur	x8, [x29, #-0xf0]
100710438:     	stur	x8, [x29, #-0x90]
10071043c:     	stp	xzr, xzr, [x29, #-0xf8]
100710440:     	stur	xzr, [x29, #-0x100]
100710444:     	ldr	x0, [x21, #0x140]
100710448:     	ldr	x8, [sp, #0x70]
10071044c:     	str	x8, [x21, #0x140]
100710450:     	cbz	x0, 0x100710470 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1a6c>
100710454:     	ldr	x8, [x0]
100710458:     	subs	x8, x8, #0x1
10071045c:     	str	x8, [x0]
100710460:     	b.ne	0x100710470 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1a6c>
100710464:     	ldr	x8, [x0, #0x8]
100710468:     	ldr	x8, [x8, #0x30]
10071046c:     	blr	x8
100710470:     	ldur	q0, [x29, #-0xa0]
100710474:     	stur	q0, [x29, #-0xc0]
100710478:     	ldur	x8, [x29, #-0x90]
10071047c:     	stur	x8, [x29, #-0xb0]
100710480:     	stp	xzr, xzr, [x29, #-0xf8]
100710484:     	stur	xzr, [x29, #-0x100]
100710488:     	cbz	w23, 0x10071054c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1b48>
10071048c:     	ldur	q0, [x29, #-0xa0]
100710490:     	stur	q0, [x29, #-0x100]
100710494:     	ldur	x8, [x29, #-0x90]
100710498:     	stur	x8, [x29, #-0xf0]
10071049c:     	ldr	x27, [sp, #0x50]
1007104a0:     	ldur	q0, [x29, #-0x100]
1007104a4:     	str	q0, [sp, #0x130]
1007104a8:     	ldur	x8, [x29, #-0xf0]
1007104ac:     	str	x8, [sp, #0x140]
1007104b0:     	stp	xzr, xzr, [x29, #-0xf8]
1007104b4:     	stur	xzr, [x29, #-0x100]
1007104b8:     	ldr	x8, [x28]
1007104bc:     	subs	x8, x8, #0x1
1007104c0:     	str	x8, [x28]
1007104c4:     	b.ne	0x1007104d8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1ad4>
1007104c8:     	ldr	x8, [x28, #0x8]
1007104cc:     	ldr	x8, [x8, #0x30]
1007104d0:     	mov	x0, x28
1007104d4:     	blr	x8
1007104d8:     	ldr	x8, [sp, #0x50]
1007104dc:     	cbz	x8, 0x100710504 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1b00>
1007104e0:     	ldr	x9, [sp, #0x50]
1007104e4:     	ldr	x8, [x9]
1007104e8:     	subs	x8, x8, #0x1
1007104ec:     	str	x8, [x9]
1007104f0:     	b.ne	0x100710504 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1b00>
1007104f4:     	ldr	x0, [sp, #0x50]
1007104f8:     	ldr	x8, [x0, #0x8]
1007104fc:     	ldr	x8, [x8, #0x30]
100710500:     	blr	x8
100710504:     	cbz	x24, 0x100710528 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1b24>
100710508:     	ldr	x8, [x24]
10071050c:     	subs	x8, x8, #0x1
100710510:     	str	x8, [x24]
100710514:     	b.ne	0x100710528 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1b24>
100710518:     	ldr	x8, [x24, #0x8]
10071051c:     	ldr	x8, [x8, #0x30]
100710520:     	mov	x0, x24
100710524:     	blr	x8
100710528:     	str	xzr, [sp, #0x70]
10071052c:     	ldr	q0, [sp, #0x130]
100710530:     	stur	q0, [x29, #-0x100]
100710534:     	ldr	x8, [sp, #0x140]
100710538:     	stur	x8, [x29, #-0xf0]
10071053c:     	ldp	x24, x28, [sp, #0x40]
100710540:     	ldp	x25, x26, [sp, #0x58]
100710544:     	mov	x1, x20
100710548:     	b	0x10070f818 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xe14>
10071054c:     	mov	w8, #0x79               ; =121
100710550:     	str	w8, [x19, #0x28]
100710554:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100710558:     	ldr	x2, [x8, #0x3c0]
10071055c:     	mov	x0, x21
100710560:     	mov	x1, x24
100710564:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100710568:     	cbz	x0, 0x100710608 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1c04>
10071056c:     	ldr	x8, [x0]
100710570:     	subs	x8, x8, #0x1
100710574:     	str	x8, [x0]
100710578:     	b.ne	0x10071048c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1a88>
10071057c:     	ldr	x8, [x0, #0x8]
100710580:     	ldr	x8, [x8, #0x30]
100710584:     	blr	x8
100710588:     	b	0x10071048c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1a88>
10071058c:     	ldr	x0, [x21, #0x140]
100710590:     	ldr	x8, [sp, #0x70]
100710594:     	str	x8, [x21, #0x140]
100710598:     	cbz	x0, 0x1007105b8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1bb4>
10071059c:     	ldr	x8, [x0]
1007105a0:     	subs	x8, x8, #0x1
1007105a4:     	str	x8, [x0]
1007105a8:     	b.ne	0x1007105b8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1bb4>
1007105ac:     	ldr	x8, [x0, #0x8]
1007105b0:     	ldr	x8, [x8, #0x30]
1007105b4:     	blr	x8
1007105b8:     	ldr	x8, [x28]
1007105bc:     	subs	x8, x8, #0x1
1007105c0:     	str	x8, [x28]
1007105c4:     	b.eq	0x100710630 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1c2c>
1007105c8:     	ldr	x9, [sp, #0x50]
1007105cc:     	ldr	x8, [x9]
1007105d0:     	subs	x8, x8, #0x1
1007105d4:     	str	x8, [x9]
1007105d8:     	b.eq	0x100710654 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1c50>
1007105dc:     	ldr	x8, [x24]
1007105e0:     	subs	x8, x8, #0x1
1007105e4:     	str	x8, [x24]
1007105e8:     	b.eq	0x100710674 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1c70>
1007105ec:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1007105f0:     	mov	x1, x0
1007105f4:     	ldr	x2, [x25, #0x118]
1007105f8:     	mov	x0, x21
1007105fc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100710600:     	cbnz	x0, 0x10071069c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1c98>
100710604:     	b	0x100710bc0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x21bc>
100710608:     	ldr	q0, [x21, #0x60]
10071060c:     	stur	q0, [x29, #-0x100]
100710610:     	ldr	x8, [x21, #0x70]
100710614:     	stur	x8, [x29, #-0xf0]
100710618:     	stp	xzr, xzr, [x21, #0x68]
10071061c:     	str	xzr, [x21, #0x60]
100710620:     	sub	x0, x29, #0xc0
100710624:     	bl	0x10070dd18 <_RELEASE_ERROR_OCCURRED_STATE>
100710628:     	mov	w20, #0x79              ; =121
10071062c:     	b	0x10071049c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1a98>
100710630:     	ldr	x8, [x28, #0x8]
100710634:     	ldr	x8, [x8, #0x30]
100710638:     	mov	x0, x28
10071063c:     	blr	x8
100710640:     	ldr	x9, [sp, #0x50]
100710644:     	ldr	x8, [x9]
100710648:     	subs	x8, x8, #0x1
10071064c:     	str	x8, [x9]
100710650:     	b.ne	0x1007105dc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1bd8>
100710654:     	ldr	x0, [sp, #0x50]
100710658:     	ldr	x8, [x0, #0x8]
10071065c:     	ldr	x8, [x8, #0x30]
100710660:     	blr	x8
100710664:     	ldr	x8, [x24]
100710668:     	subs	x8, x8, #0x1
10071066c:     	str	x8, [x24]
100710670:     	b.ne	0x1007105ec <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1be8>
100710674:     	ldr	x8, [x24, #0x8]
100710678:     	ldr	x8, [x8, #0x30]
10071067c:     	mov	x0, x24
100710680:     	blr	x8
100710684:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100710688:     	mov	x1, x0
10071068c:     	ldr	x2, [x25, #0x118]
100710690:     	mov	x0, x21
100710694:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100710698:     	cbz	x0, 0x100710bc0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x21bc>
10071069c:     	mov	x20, x0
1007106a0:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1007106a4:     	mov	x1, x0
1007106a8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007106ac:     	ldr	x2, [x8, #0x4c0]
1007106b0:     	mov	x0, x21
1007106b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007106b8:     	cbz	x0, 0x100710b48 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2144>
1007106bc:     	mov	x28, x0
1007106c0:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1007106c4:     	mov	x1, x0
1007106c8:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007106cc:     	ldr	x2, [x8, #0x4c8]
1007106d0:     	mov	x0, x21
1007106d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007106d8:     	cbz	x0, 0x100710728 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1d24>
1007106dc:     	mov	x27, x0
1007106e0:     	mov	x0, x28
1007106e4:     	mov	x1, x27
1007106e8:     	bl	0x102423e5c <_BINARY_OPERATION_BITOR_OBJECT_OBJECT_OBJECT>
1007106ec:     	mov	x23, x0
1007106f0:     	ldr	x8, [x28]
1007106f4:     	subs	x8, x8, #0x1
1007106f8:     	str	x8, [x28]
1007106fc:     	b.eq	0x100710780 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1d7c>
100710700:     	ldr	x8, [x27]
100710704:     	subs	x8, x8, #0x1
100710708:     	str	x8, [x27]
10071070c:     	b.eq	0x1007107a0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1d9c>
100710710:     	cbnz	x23, 0x1007107b4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1db0>
100710714:     	b	0x100710b48 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2144>
100710718:     	mov	w20, #0x77              ; =119
10071071c:     	ldur	x8, [x29, #-0xf0]
100710720:     	cbnz	x8, 0x10070f98c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xf88>
100710724:     	b	0x10070f9a0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xf9c>
100710728:     	ldr	q0, [x21, #0x60]
10071072c:     	stur	q0, [x29, #-0x100]
100710730:     	ldr	x8, [x21, #0x70]
100710734:     	stur	x8, [x29, #-0xf0]
100710738:     	stp	xzr, xzr, [x21, #0x68]
10071073c:     	str	xzr, [x21, #0x60]
100710740:     	ldr	x8, [x20]
100710744:     	subs	x8, x8, #0x1
100710748:     	str	x8, [x20]
10071074c:     	b.ne	0x100710760 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1d5c>
100710750:     	ldr	x8, [x20, #0x8]
100710754:     	ldr	x8, [x8, #0x30]
100710758:     	mov	x0, x20
10071075c:     	blr	x8
100710760:     	ldr	x8, [x28]
100710764:     	subs	x8, x8, #0x1
100710768:     	str	x8, [x28]
10071076c:     	b.ne	0x100710b80 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x217c>
100710770:     	ldr	x8, [x28, #0x8]
100710774:     	ldr	x8, [x8, #0x30]
100710778:     	mov	x0, x28
10071077c:     	b	0x100710b7c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2178>
100710780:     	ldr	x8, [x28, #0x8]
100710784:     	ldr	x8, [x8, #0x30]
100710788:     	mov	x0, x28
10071078c:     	blr	x8
100710790:     	ldr	x8, [x27]
100710794:     	subs	x8, x8, #0x1
100710798:     	str	x8, [x27]
10071079c:     	b.ne	0x100710710 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1d0c>
1007107a0:     	ldr	x8, [x27, #0x8]
1007107a4:     	ldr	x8, [x8, #0x30]
1007107a8:     	mov	x0, x27
1007107ac:     	blr	x8
1007107b0:     	cbz	x23, 0x100710b48 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2144>
1007107b4:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1007107b8:     	mov	x1, x0
1007107bc:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007107c0:     	ldr	x2, [x8, #0x4d0]
1007107c4:     	mov	x0, x21
1007107c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007107cc:     	cbz	x0, 0x100710aa8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x20a4>
1007107d0:     	mov	x27, x0
1007107d4:     	mov	x0, x23
1007107d8:     	mov	x1, x27
1007107dc:     	bl	0x102423e5c <_BINARY_OPERATION_BITOR_OBJECT_OBJECT_OBJECT>
1007107e0:     	mov	x24, x0
1007107e4:     	ldr	x8, [x23]
1007107e8:     	subs	x8, x8, #0x1
1007107ec:     	str	x8, [x23]
1007107f0:     	b.eq	0x100710b14 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2110>
1007107f4:     	ldr	x8, [x27]
1007107f8:     	subs	x8, x8, #0x1
1007107fc:     	str	x8, [x27]
100710800:     	b.eq	0x100710b34 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2130>
100710804:     	cbz	x24, 0x100710b48 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2144>
100710808:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10071080c:     	ldr	x8, [x8, #0x4d8]
100710810:     	mov	w9, #0x7b               ; =123
100710814:     	str	w9, [x19, #0x28]
100710818:     	ldr	x9, [sp, #0x58]
10071081c:     	stp	x9, x24, [x29, #-0xa0]
100710820:     	stur	x8, [x29, #-0x90]
100710824:     	sub	x2, x29, #0xa0
100710828:     	mov	x0, x21
10071082c:     	mov	x1, x20
100710830:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100710834:     	str	x0, [sp, #0x70]
100710838:     	ldr	x8, [x20]
10071083c:     	subs	x8, x8, #0x1
100710840:     	str	x8, [x20]
100710844:     	b.eq	0x100710b88 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2184>
100710848:     	ldr	x8, [x24]
10071084c:     	subs	x8, x8, #0x1
100710850:     	str	x8, [x24]
100710854:     	b.eq	0x100710ba8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x21a4>
100710858:     	ldr	x8, [sp, #0x70]
10071085c:     	cbz	x8, 0x100710bc0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x21bc>
100710860:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100710864:     	mov	x1, x0
100710868:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10071086c:     	add	x8, x8, #0x4a0
100710870:     	ldr	x9, [x8]
100710874:     	mov	w10, #0x7c              ; =124
100710878:     	str	w10, [x19, #0x28]
10071087c:     	ldr	x10, [sp, #0x70]
100710880:     	stp	x10, x9, [x29, #-0xa0]
100710884:     	ldr	x2, [x8, #0x40]
100710888:     	sub	x3, x29, #0xa0
10071088c:     	mov	x0, x21
100710890:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100710894:     	cbz	x0, 0x100710bf0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x21ec>
100710898:     	mov	x28, x0
10071089c:     	ldr	x2, [x25, #0xb0]
1007108a0:     	mov	x0, x21
1007108a4:     	mov	x1, x28
1007108a8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1007108ac:     	cbz	x0, 0x100710c1c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2218>
1007108b0:     	mov	x20, x0
1007108b4:     	mov	w8, #0x7c               ; =124
1007108b8:     	str	w8, [x19, #0x28]
1007108bc:     	mov	x0, x21
1007108c0:     	mov	x1, x20
1007108c4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007108c8:     	mov	x27, x0
1007108cc:     	ldr	x8, [x20]
1007108d0:     	subs	x8, x8, #0x1
1007108d4:     	str	x8, [x20]
1007108d8:     	b.ne	0x1007108ec <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1ee8>
1007108dc:     	ldr	x8, [x20, #0x8]
1007108e0:     	ldr	x8, [x8, #0x30]
1007108e4:     	mov	x0, x20
1007108e8:     	blr	x8
1007108ec:     	cbz	x27, 0x100710c28 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2224>
1007108f0:     	ldr	x2, [x25, #0xb8]
1007108f4:     	mov	x0, x21
1007108f8:     	mov	x1, x28
1007108fc:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100710900:     	mov	x25, x0
100710904:     	cbz	x0, 0x100710c2c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2228>
100710908:     	ldr	x8, [x27]
10071090c:     	add	x8, x8, #0x1
100710910:     	str	x8, [x27]
100710914:     	ldr	x9, [sp, #0x50]
100710918:     	ldr	x8, [x9]
10071091c:     	subs	x8, x8, #0x1
100710920:     	str	x8, [x9]
100710924:     	b.ne	0x100710938 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1f34>
100710928:     	ldr	x0, [sp, #0x50]
10071092c:     	ldr	x8, [x0, #0x8]
100710930:     	ldr	x8, [x8, #0x30]
100710934:     	blr	x8
100710938:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10071093c:     	ldr	x2, [x8, #0x4a8]
100710940:     	mov	x0, x21
100710944:     	mov	x1, x27
100710948:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10071094c:     	cbz	x0, 0x100710ccc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x22c8>
100710950:     	mov	x23, x0
100710954:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100710958:     	ldr	x2, [x8, #0x4e8]
10071095c:     	mov	x0, x21
100710960:     	ldr	x1, [sp, #0x88]
100710964:     	bl	0x100711154 <_LOOKUP_SUBSCRIPT>
100710968:     	cbz	x0, 0x100710c4c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2248>
10071096c:     	mov	x20, x0
100710970:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100710974:     	ldr	x2, [x8, #0x2e0]
100710978:     	mov	x0, x21
10071097c:     	mov	x1, x20
100710980:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100710984:     	mov	x24, x0
100710988:     	ldr	x8, [x20]
10071098c:     	subs	x8, x8, #0x1
100710990:     	str	x8, [x20]
100710994:     	b.ne	0x1007109a8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1fa4>
100710998:     	ldr	x8, [x20, #0x8]
10071099c:     	ldr	x8, [x8, #0x30]
1007109a0:     	mov	x0, x20
1007109a4:     	blr	x8
1007109a8:     	cbz	x24, 0x100710c4c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2248>
1007109ac:     	mov	w8, #0x7d               ; =125
1007109b0:     	str	w8, [x19, #0x28]
1007109b4:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
1007109b8:     	ldr	x2, [x8, #0x4b8]
1007109bc:     	mov	x0, x21
1007109c0:     	mov	x1, x24
1007109c4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007109c8:     	mov	x20, x0
1007109cc:     	ldr	x8, [x24]
1007109d0:     	subs	x8, x8, #0x1
1007109d4:     	str	x8, [x24]
1007109d8:     	b.ne	0x1007109ec <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1fe8>
1007109dc:     	ldr	x8, [x24, #0x8]
1007109e0:     	ldr	x8, [x8, #0x30]
1007109e4:     	mov	x0, x24
1007109e8:     	blr	x8
1007109ec:     	cbz	x20, 0x100710c4c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2248>
1007109f0:     	mov	w8, #0x7d               ; =125
1007109f4:     	str	w8, [x19, #0x28]
1007109f8:     	mov	x0, x21
1007109fc:     	mov	x1, x23
100710a00:     	mov	x2, x20
100710a04:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100710a08:     	mov	x24, x0
100710a0c:     	ldr	x8, [x23]
100710a10:     	subs	x8, x8, #0x1
100710a14:     	str	x8, [x23]
100710a18:     	b.eq	0x100710c98 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2294>
100710a1c:     	ldr	x8, [x20]
100710a20:     	subs	x8, x8, #0x1
100710a24:     	str	x8, [x20]
100710a28:     	b.eq	0x100710cb8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x22b4>
100710a2c:     	cbz	x24, 0x100710ccc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x22c8>
100710a30:     	ldr	x8, [x24]
100710a34:     	subs	x8, x8, #0x1
100710a38:     	str	x8, [x24]
100710a3c:     	b.ne	0x100710a50 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x204c>
100710a40:     	ldr	x8, [x24, #0x8]
100710a44:     	ldr	x8, [x8, #0x30]
100710a48:     	mov	x0, x24
100710a4c:     	blr	x8
100710a50:     	mov	w8, #0x7c               ; =124
100710a54:     	str	w8, [x19, #0x28]
100710a58:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100710a5c:     	ldr	x2, [x8, #0x3c0]
100710a60:     	mov	x0, x21
100710a64:     	mov	x1, x25
100710a68:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100710a6c:     	cbnz	x0, 0x100710fac <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x25a8>
100710a70:     	ldr	q0, [x21, #0x60]
100710a74:     	stur	q0, [x29, #-0x100]
100710a78:     	ldr	x8, [x21, #0x70]
100710a7c:     	stur	x8, [x29, #-0xf0]
100710a80:     	stp	xzr, xzr, [x21, #0x68]
100710a84:     	str	xzr, [x21, #0x60]
100710a88:     	mov	w20, #0x7c              ; =124
100710a8c:     	b	0x100710ec4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x24c0>
100710a90:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100710a94:     	ldr	x2, [x8, #0x238]
100710a98:     	sub	x1, x29, #0x100
100710a9c:     	mov	x0, x21
100710aa0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100710aa4:     	b	0x100710088 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1684>
100710aa8:     	ldr	q0, [x21, #0x60]
100710aac:     	stur	q0, [x29, #-0x100]
100710ab0:     	ldr	x8, [x21, #0x70]
100710ab4:     	stur	x8, [x29, #-0xf0]
100710ab8:     	stp	xzr, xzr, [x21, #0x68]
100710abc:     	str	xzr, [x21, #0x60]
100710ac0:     	ldr	x8, [x20]
100710ac4:     	subs	x8, x8, #0x1
100710ac8:     	str	x8, [x20]
100710acc:     	b.ne	0x100710ae0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x20dc>
100710ad0:     	ldr	x8, [x20, #0x8]
100710ad4:     	ldr	x8, [x8, #0x30]
100710ad8:     	mov	x0, x20
100710adc:     	blr	x8
100710ae0:     	ldr	x8, [x23]
100710ae4:     	subs	x8, x8, #0x1
100710ae8:     	str	x8, [x23]
100710aec:     	b.ne	0x100710b80 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x217c>
100710af0:     	ldr	x8, [x23, #0x8]
100710af4:     	ldr	x8, [x8, #0x30]
100710af8:     	mov	x0, x23
100710afc:     	b	0x100710b7c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2178>
100710b00:     	sub	x1, x29, #0x100
100710b04:     	mov	x0, x21
100710b08:     	mov	x2, x22
100710b0c:     	bl	0x102498e04 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls.cold.2>
100710b10:     	b	0x100710088 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1684>
100710b14:     	ldr	x8, [x23, #0x8]
100710b18:     	ldr	x8, [x8, #0x30]
100710b1c:     	mov	x0, x23
100710b20:     	blr	x8
100710b24:     	ldr	x8, [x27]
100710b28:     	subs	x8, x8, #0x1
100710b2c:     	str	x8, [x27]
100710b30:     	b.ne	0x100710804 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1e00>
100710b34:     	ldr	x8, [x27, #0x8]
100710b38:     	ldr	x8, [x8, #0x30]
100710b3c:     	mov	x0, x27
100710b40:     	blr	x8
100710b44:     	cbnz	x24, 0x100710808 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1e04>
100710b48:     	ldr	q0, [x21, #0x60]
100710b4c:     	stur	q0, [x29, #-0x100]
100710b50:     	ldr	x8, [x21, #0x70]
100710b54:     	stur	x8, [x29, #-0xf0]
100710b58:     	stp	xzr, xzr, [x21, #0x68]
100710b5c:     	str	xzr, [x21, #0x60]
100710b60:     	ldr	x8, [x20]
100710b64:     	subs	x8, x8, #0x1
100710b68:     	str	x8, [x20]
100710b6c:     	b.ne	0x100710b80 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x217c>
100710b70:     	ldr	x8, [x20, #0x8]
100710b74:     	ldr	x8, [x8, #0x30]
100710b78:     	mov	x0, x20
100710b7c:     	blr	x8
100710b80:     	str	xzr, [sp, #0x70]
100710b84:     	b	0x100710bdc <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x21d8>
100710b88:     	ldr	x8, [x20, #0x8]
100710b8c:     	ldr	x8, [x8, #0x30]
100710b90:     	mov	x0, x20
100710b94:     	blr	x8
100710b98:     	ldr	x8, [x24]
100710b9c:     	subs	x8, x8, #0x1
100710ba0:     	str	x8, [x24]
100710ba4:     	b.ne	0x100710858 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1e54>
100710ba8:     	ldr	x8, [x24, #0x8]
100710bac:     	ldr	x8, [x8, #0x30]
100710bb0:     	mov	x0, x24
100710bb4:     	blr	x8
100710bb8:     	ldr	x8, [sp, #0x70]
100710bbc:     	cbnz	x8, 0x100710860 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1e5c>
100710bc0:     	str	xzr, [sp, #0x70]
100710bc4:     	ldr	q0, [x21, #0x60]
100710bc8:     	stur	q0, [x29, #-0x100]
100710bcc:     	ldr	x8, [x21, #0x70]
100710bd0:     	stur	x8, [x29, #-0xf0]
100710bd4:     	stp	xzr, xzr, [x21, #0x68]
100710bd8:     	str	xzr, [x21, #0x60]
100710bdc:     	mov	w1, #0x7b               ; =123
100710be0:     	ldr	x27, [sp, #0x50]
100710be4:     	ldp	x24, x28, [sp, #0x40]
100710be8:     	ldp	x25, x26, [sp, #0x58]
100710bec:     	b	0x10070f818 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0xe14>
100710bf0:     	ldr	q0, [x21, #0x60]
100710bf4:     	stur	q0, [x29, #-0x100]
100710bf8:     	ldr	x8, [x21, #0x70]
100710bfc:     	stur	x8, [x29, #-0xf0]
100710c00:     	stp	xzr, xzr, [x21, #0x68]
100710c04:     	str	xzr, [x21, #0x60]
100710c08:     	str	x8, [sp, #0x120]
100710c0c:     	ldur	q0, [x29, #-0x100]
100710c10:     	str	q0, [sp, #0x110]
100710c14:     	mov	w20, #0x7c              ; =124
100710c18:     	b	0x100710f48 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2544>
100710c1c:     	mov	x25, #0x0               ; =0
100710c20:     	mov	x27, #0x0               ; =0
100710c24:     	b	0x100710c2c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2228>
100710c28:     	mov	x25, #0x0               ; =0
100710c2c:     	ldr	q0, [x21, #0x60]
100710c30:     	stur	q0, [x29, #-0x100]
100710c34:     	ldr	x8, [x21, #0x70]
100710c38:     	stur	x8, [x29, #-0xf0]
100710c3c:     	stp	xzr, xzr, [x21, #0x68]
100710c40:     	str	xzr, [x21, #0x60]
100710c44:     	mov	w20, #0x7c              ; =124
100710c48:     	b	0x100710ec8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x24c4>
100710c4c:     	ldr	q0, [x21, #0x60]
100710c50:     	stur	q0, [x29, #-0x100]
100710c54:     	ldr	x8, [x21, #0x70]
100710c58:     	stur	x8, [x29, #-0xf0]
100710c5c:     	stp	xzr, xzr, [x21, #0x68]
100710c60:     	str	xzr, [x21, #0x60]
100710c64:     	ldr	x8, [x23]
100710c68:     	subs	x8, x8, #0x1
100710c6c:     	str	x8, [x23]
100710c70:     	b.ne	0x100710ce4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x22e0>
100710c74:     	ldr	x8, [x23, #0x8]
100710c78:     	ldr	x8, [x8, #0x30]
100710c7c:     	mov	x0, x23
100710c80:     	blr	x8
100710c84:     	b	0x100710ce4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x22e0>
100710c88:     	mov	w20, #0x79              ; =121
100710c8c:     	ldur	x8, [x29, #-0xf0]
100710c90:     	cbnz	x8, 0x100710418 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1a14>
100710c94:     	b	0x10071042c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1a28>
100710c98:     	ldr	x8, [x23, #0x8]
100710c9c:     	ldr	x8, [x8, #0x30]
100710ca0:     	mov	x0, x23
100710ca4:     	blr	x8
100710ca8:     	ldr	x8, [x20]
100710cac:     	subs	x8, x8, #0x1
100710cb0:     	str	x8, [x20]
100710cb4:     	b.ne	0x100710a2c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2028>
100710cb8:     	ldr	x8, [x20, #0x8]
100710cbc:     	ldr	x8, [x8, #0x30]
100710cc0:     	mov	x0, x20
100710cc4:     	blr	x8
100710cc8:     	cbnz	x24, 0x100710a30 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x202c>
100710ccc:     	ldr	q0, [x21, #0x60]
100710cd0:     	stur	q0, [x29, #-0x100]
100710cd4:     	ldr	x8, [x21, #0x70]
100710cd8:     	stur	x8, [x29, #-0xf0]
100710cdc:     	stp	xzr, xzr, [x21, #0x68]
100710ce0:     	str	xzr, [x21, #0x60]
100710ce4:     	ldur	q0, [x29, #-0x100]
100710ce8:     	stur	q0, [x29, #-0xa0]
100710cec:     	ldur	x8, [x29, #-0xf0]
100710cf0:     	stur	x8, [x29, #-0x90]
100710cf4:     	stp	xzr, xzr, [x29, #-0xf8]
100710cf8:     	stur	xzr, [x29, #-0x100]
100710cfc:     	ldr	x24, [x21, #0x140]
100710d00:     	cbz	x24, 0x100710d10 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x230c>
100710d04:     	ldr	x8, [x24]
100710d08:     	add	x8, x8, #0x1
100710d0c:     	str	x8, [x24]
100710d10:     	ldur	x23, [x29, #-0x90]
100710d14:     	mov	x0, x19
100710d18:     	mov	w1, #0x7d               ; =125
100710d1c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100710d20:     	mov	x20, x0
100710d24:     	cbz	x23, 0x100710d38 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2334>
100710d28:     	str	x23, [x20, #0x10]
100710d2c:     	ldr	x8, [x23]
100710d30:     	add	x8, x8, #0x1
100710d34:     	str	x8, [x23]
100710d38:     	ldur	x0, [x29, #-0x90]
100710d3c:     	cbz	x0, 0x100710d5c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2358>
100710d40:     	ldr	x8, [x0]
100710d44:     	subs	x8, x8, #0x1
100710d48:     	str	x8, [x0]
100710d4c:     	b.ne	0x100710d5c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2358>
100710d50:     	ldr	x8, [x0, #0x8]
100710d54:     	ldr	x8, [x8, #0x30]
100710d58:     	blr	x8
100710d5c:     	stur	x20, [x29, #-0x90]
100710d60:     	sub	x1, x29, #0xa0
100710d64:     	mov	x0, x21
100710d68:     	bl	0x1007076e8 <_PUBLISH_CURRENT_EXCEPTION>
100710d6c:     	ldr	x8, [x21, #0x140]
100710d70:     	ldr	x1, [x8, #0x8]
100710d74:     	ldr	x2, [x22]
100710d78:     	mov	x0, x21
100710d7c:     	bl	0x100707828 <_EXCEPTION_MATCH_BOOL>
100710d80:     	mov	x23, x0
100710d84:     	cbz	w0, 0x100710e28 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2424>
100710d88:     	ldr	x8, [x21, #0x140]
100710d8c:     	ldr	x9, [x8, #0x8]
100710d90:     	ldr	x10, [x8, #0x28]
100710d94:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100710d98:     	ldr	x11, [x11, #0x388]
100710d9c:     	cmp	x10, #0x0
100710da0:     	csel	x10, x11, x10, eq
100710da4:     	mov	w11, #0x7c              ; =124
100710da8:     	str	w11, [x19, #0x28]
100710dac:     	stp	x9, x8, [x29, #-0xc0]
100710db0:     	stur	x10, [x29, #-0xb0]
100710db4:     	sub	x2, x29, #0xc0
100710db8:     	mov	x0, x21
100710dbc:     	mov	x1, x25
100710dc0:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100710dc4:     	cbz	x0, 0x100710e08 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2404>
100710dc8:     	mov	x20, x0
100710dcc:     	bl	0x100707628 <_CHECK_IF_TRUE>
100710dd0:     	str	w0, [sp, #0x50]
100710dd4:     	ldr	x8, [x20]
100710dd8:     	subs	x8, x8, #0x1
100710ddc:     	str	x8, [x20]
100710de0:     	b.ne	0x100710df4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x23f0>
100710de4:     	ldr	x8, [x20, #0x8]
100710de8:     	ldr	x8, [x8, #0x30]
100710dec:     	mov	x0, x20
100710df0:     	blr	x8
100710df4:     	ldr	w8, [sp, #0x50]
100710df8:     	cbz	w8, 0x100710e28 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2424>
100710dfc:     	ldr	w8, [sp, #0x50]
100710e00:     	cmn	w8, #0x1
100710e04:     	b.ne	0x100710fa0 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x259c>
100710e08:     	ldr	q0, [x21, #0x60]
100710e0c:     	stur	q0, [x29, #-0x100]
100710e10:     	ldr	x8, [x21, #0x70]
100710e14:     	stur	x8, [x29, #-0xf0]
100710e18:     	stp	xzr, xzr, [x21, #0x68]
100710e1c:     	str	xzr, [x21, #0x60]
100710e20:     	mov	w20, #0x7c              ; =124
100710e24:     	b	0x100710e58 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2454>
100710e28:     	sub	x1, x29, #0x100
100710e2c:     	mov	x0, x21
100710e30:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100710e34:     	tbz	w0, #0x0, 0x100711144 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2740>
100710e38:     	mov	w20, #0x0               ; =0
100710e3c:     	ldur	x8, [x29, #-0xf0]
100710e40:     	cbz	x8, 0x100710e58 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2454>
100710e44:     	ldr	x9, [x8, #0x18]
100710e48:     	cmp	x9, x19
100710e4c:     	b.ne	0x100710e58 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2454>
100710e50:     	ldr	w8, [x8, #0x24]
100710e54:     	str	w8, [x19, #0x28]
100710e58:     	ldur	q0, [x29, #-0x100]
100710e5c:     	stur	q0, [x29, #-0xc0]
100710e60:     	ldur	x8, [x29, #-0xf0]
100710e64:     	stur	x8, [x29, #-0xb0]
100710e68:     	stp	xzr, xzr, [x29, #-0xf8]
100710e6c:     	stur	xzr, [x29, #-0x100]
100710e70:     	ldr	x0, [x21, #0x140]
100710e74:     	str	x24, [x21, #0x140]
100710e78:     	cbz	x0, 0x100710e98 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2494>
100710e7c:     	ldr	x8, [x0]
100710e80:     	subs	x8, x8, #0x1
100710e84:     	str	x8, [x0]
100710e88:     	b.ne	0x100710e98 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2494>
100710e8c:     	ldr	x8, [x0, #0x8]
100710e90:     	ldr	x8, [x8, #0x30]
100710e94:     	blr	x8
100710e98:     	ldur	q0, [x29, #-0xc0]
100710e9c:     	str	q0, [sp, #0x130]
100710ea0:     	ldur	x8, [x29, #-0xb0]
100710ea4:     	str	x8, [sp, #0x140]
100710ea8:     	stp	xzr, xzr, [x29, #-0xf8]
100710eac:     	stur	xzr, [x29, #-0x100]
100710eb0:     	cbz	w23, 0x100710f60 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x255c>
100710eb4:     	ldur	q0, [x29, #-0xc0]
100710eb8:     	stur	q0, [x29, #-0x100]
100710ebc:     	ldur	x8, [x29, #-0xb0]
100710ec0:     	stur	x8, [x29, #-0xf0]
100710ec4:     	str	x27, [sp, #0x50]
100710ec8:     	ldur	q0, [x29, #-0x100]
100710ecc:     	str	q0, [sp, #0x110]
100710ed0:     	ldur	x8, [x29, #-0xf0]
100710ed4:     	str	x8, [sp, #0x120]
100710ed8:     	stp	xzr, xzr, [x29, #-0xf8]
100710edc:     	stur	xzr, [x29, #-0x100]
100710ee0:     	ldr	x8, [x28]
100710ee4:     	subs	x8, x8, #0x1
100710ee8:     	str	x8, [x28]
100710eec:     	b.ne	0x100710f00 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x24fc>
100710ef0:     	ldr	x8, [x28, #0x8]
100710ef4:     	ldr	x8, [x8, #0x30]
100710ef8:     	mov	x0, x28
100710efc:     	blr	x8
100710f00:     	cbz	x27, 0x100710f24 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2520>
100710f04:     	ldr	x8, [x27]
100710f08:     	subs	x8, x8, #0x1
100710f0c:     	str	x8, [x27]
100710f10:     	b.ne	0x100710f24 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2520>
100710f14:     	ldr	x8, [x27, #0x8]
100710f18:     	ldr	x8, [x8, #0x30]
100710f1c:     	mov	x0, x27
100710f20:     	blr	x8
100710f24:     	cbz	x25, 0x100710f48 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2544>
100710f28:     	ldr	x8, [x25]
100710f2c:     	subs	x8, x8, #0x1
100710f30:     	str	x8, [x25]
100710f34:     	b.ne	0x100710f48 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2544>
100710f38:     	ldr	x8, [x25, #0x8]
100710f3c:     	ldr	x8, [x8, #0x30]
100710f40:     	mov	x0, x25
100710f44:     	blr	x8
100710f48:     	ldr	q0, [sp, #0x110]
100710f4c:     	stur	q0, [x29, #-0x100]
100710f50:     	ldr	x8, [sp, #0x120]
100710f54:     	stur	x8, [x29, #-0xf0]
100710f58:     	ldr	x27, [sp, #0x50]
100710f5c:     	b	0x10071053c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1b38>
100710f60:     	mov	w8, #0x7c               ; =124
100710f64:     	str	w8, [x19, #0x28]
100710f68:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
100710f6c:     	ldr	x2, [x8, #0x3c0]
100710f70:     	mov	x0, x21
100710f74:     	mov	x1, x25
100710f78:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100710f7c:     	cbz	x0, 0x10071107c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2678>
100710f80:     	ldr	x8, [x0]
100710f84:     	subs	x8, x8, #0x1
100710f88:     	str	x8, [x0]
100710f8c:     	b.ne	0x100710eb4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x24b0>
100710f90:     	ldr	x8, [x0, #0x8]
100710f94:     	ldr	x8, [x8, #0x30]
100710f98:     	blr	x8
100710f9c:     	b	0x100710eb4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x24b0>
100710fa0:     	ldr	x0, [x21, #0x140]
100710fa4:     	str	x24, [x21, #0x140]
100710fa8:     	cbz	x0, 0x100710fc8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x25c4>
100710fac:     	ldr	x8, [x0]
100710fb0:     	subs	x8, x8, #0x1
100710fb4:     	str	x8, [x0]
100710fb8:     	b.ne	0x100710fc8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x25c4>
100710fbc:     	ldr	x8, [x0, #0x8]
100710fc0:     	ldr	x8, [x8, #0x30]
100710fc4:     	blr	x8
100710fc8:     	ldr	x8, [x28]
100710fcc:     	subs	x8, x8, #0x1
100710fd0:     	str	x8, [x28]
100710fd4:     	b.eq	0x1007110a4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x26a0>
100710fd8:     	ldr	x8, [x27]
100710fdc:     	subs	x8, x8, #0x1
100710fe0:     	str	x8, [x27]
100710fe4:     	b.eq	0x1007110c4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x26c0>
100710fe8:     	ldr	x8, [x25]
100710fec:     	subs	x8, x8, #0x1
100710ff0:     	str	x8, [x25]
100710ff4:     	b.eq	0x1007110e4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x26e0>
100710ff8:     	mov	w8, #0x7e               ; =126
100710ffc:     	str	w8, [x19, #0x28]
100711000:     	ldp	x8, x9, [sp, #0x58]
100711004:     	stp	x9, x8, [x29, #-0xc0]
100711008:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10071100c:     	ldr	x2, [x8, #0x4f0]
100711010:     	sub	x3, x29, #0xc0
100711014:     	mov	x0, x21
100711018:     	ldr	x1, [sp, #0x78]
10071101c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100711020:     	cbz	x0, 0x1007110f8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x26f4>
100711024:     	ldr	x8, [x0]
100711028:     	subs	x8, x8, #0x1
10071102c:     	str	x8, [x0]
100711030:     	b.ne	0x100711040 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x263c>
100711034:     	ldr	x8, [x0, #0x8]
100711038:     	ldr	x8, [x8, #0x30]
10071103c:     	blr	x8
100711040:     	mov	w8, #0x77               ; =119
100711044:     	str	w8, [x19, #0x28]
100711048:     	adrp	x8, 0x1025ff000 <__MergedGlobals.93+0xc8>
10071104c:     	ldr	x2, [x8, #0x3c0]
100711050:     	mov	x0, x21
100711054:     	ldr	x1, [sp, #0x68]
100711058:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10071105c:     	cbz	x0, 0x100711118 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2714>
100711060:     	ldr	x8, [x0]
100711064:     	subs	x8, x8, #0x1
100711068:     	str	x8, [x0]
10071106c:     	ldp	x24, x28, [sp, #0x40]
100711070:     	ldr	x25, [sp, #0x58]
100711074:     	b.ne	0x10070fb68 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1164>
100711078:     	b	0x10070fb5c <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1158>
10071107c:     	ldr	q0, [x21, #0x60]
100711080:     	stur	q0, [x29, #-0x100]
100711084:     	ldr	x8, [x21, #0x70]
100711088:     	stur	x8, [x29, #-0xf0]
10071108c:     	stp	xzr, xzr, [x21, #0x68]
100711090:     	str	xzr, [x21, #0x60]
100711094:     	add	x0, sp, #0x130
100711098:     	bl	0x10070dd18 <_RELEASE_ERROR_OCCURRED_STATE>
10071109c:     	mov	w20, #0x7c              ; =124
1007110a0:     	b	0x100710ec4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x24c0>
1007110a4:     	ldr	x8, [x28, #0x8]
1007110a8:     	ldr	x8, [x8, #0x30]
1007110ac:     	mov	x0, x28
1007110b0:     	blr	x8
1007110b4:     	ldr	x8, [x27]
1007110b8:     	subs	x8, x8, #0x1
1007110bc:     	str	x8, [x27]
1007110c0:     	b.ne	0x100710fe8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x25e4>
1007110c4:     	ldr	x8, [x27, #0x8]
1007110c8:     	ldr	x8, [x8, #0x30]
1007110cc:     	mov	x0, x27
1007110d0:     	blr	x8
1007110d4:     	ldr	x8, [x25]
1007110d8:     	subs	x8, x8, #0x1
1007110dc:     	str	x8, [x25]
1007110e0:     	b.ne	0x100710ff8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x25f4>
1007110e4:     	ldr	x8, [x25, #0x8]
1007110e8:     	ldr	x8, [x8, #0x30]
1007110ec:     	mov	x0, x25
1007110f0:     	blr	x8
1007110f4:     	b	0x100710ff8 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x25f4>
1007110f8:     	ldr	q0, [x21, #0x60]
1007110fc:     	stur	q0, [x29, #-0x100]
100711100:     	ldr	x8, [x21, #0x70]
100711104:     	stur	x8, [x29, #-0xf0]
100711108:     	stp	xzr, xzr, [x21, #0x68]
10071110c:     	str	xzr, [x21, #0x60]
100711110:     	mov	w1, #0x7e               ; =126
100711114:     	b	0x100710be4 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x21e0>
100711118:     	ldr	q0, [x21, #0x60]
10071111c:     	stur	q0, [x29, #-0x100]
100711120:     	ldr	x8, [x21, #0x70]
100711124:     	stur	x8, [x29, #-0xf0]
100711128:     	stp	xzr, xzr, [x21, #0x68]
10071112c:     	str	xzr, [x21, #0x60]
100711130:     	mov	w20, #0x77              ; =119
100711134:     	ldp	x24, x28, [sp, #0x40]
100711138:     	mov	x22, x24
10071113c:     	ldp	x25, x10, [sp, #0x58]
100711140:     	b	0x10070fa14 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x1010>
100711144:     	mov	w20, #0x7c              ; =124
100711148:     	ldur	x8, [x29, #-0xf0]
10071114c:     	cbnz	x8, 0x100710e44 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2440>
100711150:     	b	0x100710e58 <_impl_backend$services$canvas_collaboration$network$$$function__5_create_host_tls+0x2454>

