; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_shortcuts_route_service
; NOT original source code.

00000001007997ac <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__>:
1007997ac:     	sub	sp, sp, #0xa0
1007997b0:     	stp	x28, x27, [sp, #0x40]
1007997b4:     	stp	x26, x25, [sp, #0x50]
1007997b8:     	stp	x24, x23, [sp, #0x60]
1007997bc:     	stp	x22, x21, [sp, #0x70]
1007997c0:     	stp	x20, x19, [sp, #0x80]
1007997c4:     	stp	x29, x30, [sp, #0x90]
1007997c8:     	add	x29, sp, #0x90
1007997cc:     	mov	x22, x0
1007997d0:     	ldp	x21, x20, [x2]
1007997d4:     	ldr	x19, [x2, #0x10]
1007997d8:     	stp	xzr, xzr, [sp, #0x20]
1007997dc:     	str	xzr, [sp, #0x30]
1007997e0:     	adrp	x26, 0x102602000 <__MergedGlobals.79>
1007997e4:     	ldr	x23, [x26, #0x388]
1007997e8:     	cbz	x23, 0x100799828 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x7c>
1007997ec:     	ldr	x8, [x23]
1007997f0:     	cmp	x8, #0x2
1007997f4:     	b.lt	0x100799804 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x58>
1007997f8:     	sub	x8, x8, #0x1
1007997fc:     	str	x8, [x23]
100799800:     	b	0x100799828 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x7c>
100799804:     	ldr	x9, [x23, #0x10]
100799808:     	cbz	x9, 0x100799850 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0xa4>
10079980c:     	subs	x8, x8, #0x1
100799810:     	str	x8, [x23]
100799814:     	b.ne	0x100799828 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x7c>
100799818:     	ldr	x8, [x23, #0x8]
10079981c:     	ldr	x8, [x8, #0x30]
100799820:     	mov	x0, x23
100799824:     	blr	x8
100799828:     	adrp	x24, 0x102602000 <__MergedGlobals.79>
10079982c:     	add	x24, x24, #0x358
100799830:     	ldr	x1, [x24]
100799834:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100799838:     	ldr	x2, [x8, #0xa70]
10079983c:     	mov	x0, x22
100799840:     	mov	w3, #0x18               ; =24
100799844:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100799848:     	mov	x23, x0
10079984c:     	str	x0, [x24, #0x30]
100799850:     	ldr	x9, [x22, #0x38]
100799854:     	add	x10, x23, #0x58
100799858:     	ldr	x8, [x9, #0x8]
10079985c:     	str	x8, [x23, #0x88]
100799860:     	str	x10, [x9, #0x8]
100799864:     	cbz	x8, 0x1007998b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x104>
100799868:     	ldrb	w9, [x8, #0x45]
10079986c:     	cmp	w9, #0x1
100799870:     	b.eq	0x100799890 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0xe4>
100799874:     	ldr	x9, [x8, #0x38]
100799878:     	ldr	x10, [x8, #0x20]
10079987c:     	ldrsw	x11, [x10, #0xa8]
100799880:     	add	x10, x10, x11, lsl #1
100799884:     	add	x10, x10, #0xb8
100799888:     	cmp	x9, x10
10079988c:     	b.lo	0x1007998b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x104>
100799890:     	ldr	x9, [x23, #0x80]
100799894:     	cbz	x9, 0x1007998b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x104>
100799898:     	ldr	x8, [x8, #0x28]
10079989c:     	str	x8, [x9, #0x10]
1007998a0:     	cbz	x8, 0x1007998b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x104>
1007998a4:     	ldr	x9, [x8]
1007998a8:     	add	x9, x9, #0x1
1007998ac:     	str	x9, [x8]
1007998b0:     	str	wzr, [x23, #0x40]
1007998b4:     	ldr	x8, [x23]
1007998b8:     	add	x8, x8, #0x1
1007998bc:     	str	x8, [x23]
1007998c0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007998c4:     	ldr	x2, [x8, #0x3d0]
1007998c8:     	mov	x0, x22
1007998cc:     	mov	x1, x21
1007998d0:     	mov	x3, x20
1007998d4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1007998d8:     	tbz	w0, #0x0, 0x100799934 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x188>
1007998dc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007998e0:     	ldr	x2, [x8, #0x3d8]
1007998e4:     	mov	x0, x22
1007998e8:     	mov	x1, x21
1007998ec:     	mov	x3, x19
1007998f0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1007998f4:     	tbz	w0, #0x0, 0x100799958 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x1ac>
1007998f8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007998fc:     	ldr	x0, [x8, #0xa78]
100799900:     	ldr	x24, [x0, #0x20]
100799904:     	ldrb	w8, [x24, #0xa]
100799908:     	cbz	w8, 0x100799a10 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x264>
10079990c:     	ldr	w8, [x24, #0xc]
100799910:     	cbz	w8, 0x10079997c <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x1d0>
100799914:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100799918:     	ldr	w10, [x9, #0xa18]
10079991c:     	cmp	w8, w10
100799920:     	b.ne	0x1007999a0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x1f4>
100799924:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100799928:     	ldr	x0, [x8, #0x390]
10079992c:     	tbz	x0, #0x3f, 0x1007999c4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x218>
100799930:     	b	0x100799a24 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x278>
100799934:     	ldr	q0, [x22, #0x60]
100799938:     	str	q0, [sp, #0x20]
10079993c:     	ldr	x24, [x22, #0x70]
100799940:     	str	x24, [sp, #0x30]
100799944:     	stp	xzr, xzr, [x22, #0x68]
100799948:     	str	xzr, [x22, #0x60]
10079994c:     	mov	w1, #0xf                ; =15
100799950:     	cbnz	x24, 0x100799be4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x438>
100799954:     	b	0x100799c48 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x49c>
100799958:     	ldr	q0, [x22, #0x60]
10079995c:     	str	q0, [sp, #0x20]
100799960:     	ldr	x24, [x22, #0x70]
100799964:     	str	x24, [sp, #0x30]
100799968:     	stp	xzr, xzr, [x22, #0x68]
10079996c:     	str	xzr, [x22, #0x60]
100799970:     	mov	w1, #0x10               ; =16
100799974:     	cbnz	x24, 0x100799be4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x438>
100799978:     	b	0x100799c48 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x49c>
10079997c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100799980:     	ldr	w8, [x9, #0xa1c]
100799984:     	add	w10, w8, #0x1
100799988:     	str	w10, [x9, #0xa1c]
10079998c:     	str	w8, [x24, #0xc]
100799990:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100799994:     	ldr	w10, [x9, #0xa18]
100799998:     	cmp	w8, w10
10079999c:     	b.eq	0x100799924 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x178>
1007999a0:     	str	w8, [x9, #0xa18]
1007999a4:     	adrp	x25, 0x102602000 <__MergedGlobals.79>
1007999a8:     	add	x25, x25, #0x390
1007999ac:     	ldr	x1, [x25, #0x50]
1007999b0:     	ldr	x2, [x1, #0x18]
1007999b4:     	mov	x0, x24
1007999b8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007999bc:     	str	x0, [x25]
1007999c0:     	tbnz	x0, #0x3f, 0x100799a24 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x278>
1007999c4:     	ldrb	w8, [x24, #0x9]
1007999c8:     	mov	w9, #0x1                ; =1
1007999cc:     	lsl	x8, x9, x8
1007999d0:     	add	x8, x24, x8
1007999d4:     	add	x25, x8, #0x20
1007999d8:     	add	x8, x25, x0, lsl #4
1007999dc:     	ldr	x1, [x8, #0x8]
1007999e0:     	cbnz	x1, 0x100799a88 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x2dc>
1007999e4:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
1007999e8:     	add	x27, x27, #0x390
1007999ec:     	ldr	x1, [x27, #0x50]
1007999f0:     	ldr	x2, [x1, #0x18]
1007999f4:     	mov	x0, x24
1007999f8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007999fc:     	str	x0, [x27]
100799a00:     	tbnz	x0, #0x3f, 0x100799a24 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x278>
100799a04:     	add	x8, x25, x0, lsl #4
100799a08:     	ldr	x1, [x8, #0x8]
100799a0c:     	b	0x100799a20 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x274>
100799a10:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100799a14:     	ldr	x1, [x8, #0x3e0]
100799a18:     	bl	0x100799248 <_GET_STRING_DICT_VALUE>
100799a1c:     	mov	x1, x0
100799a20:     	cbnz	x1, 0x100799a88 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x2dc>
100799a24:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100799a28:     	add	x8, x8, #0x390
100799a2c:     	ldr	x24, [x8]
100799a30:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
100799a34:     	ldr	x25, [x27, #0x3e0]
100799a38:     	ldr	x2, [x25, #0x18]
100799a3c:     	cmn	x2, #0x1
100799a40:     	b.ne	0x100799a5c <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x2b0>
100799a44:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100799a48:     	ldr	x8, [x8, #0x2c0]
100799a4c:     	ldr	x8, [x8, #0x78]
100799a50:     	mov	x0, x25
100799a54:     	blr	x8
100799a58:     	mov	x2, x0
100799a5c:     	ldr	x8, [x24, #0x20]
100799a60:     	ldrb	w8, [x8, #0xa]
100799a64:     	cbz	w8, 0x100799c14 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x468>
100799a68:     	add	x3, sp, #0x38
100799a6c:     	mov	x0, x24
100799a70:     	mov	x1, x25
100799a74:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100799a78:     	ldr	x8, [sp, #0x38]
100799a7c:     	cbz	x8, 0x100799c2c <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x480>
100799a80:     	ldr	x1, [x8]
100799a84:     	cbz	x1, 0x100799c2c <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x480>
100799a88:     	mov	w8, #0x11               ; =17
100799a8c:     	str	w8, [x23, #0x28]
100799a90:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100799a94:     	ldr	x2, [x8, #0x3e8]
100799a98:     	mov	x0, x22
100799a9c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100799aa0:     	cbz	x0, 0x100799bc4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x418>
100799aa4:     	mov	x24, x0
100799aa8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100799aac:     	ldr	x2, [x8, #0x3f0]
100799ab0:     	mov	x0, x22
100799ab4:     	mov	x1, x21
100799ab8:     	mov	x3, x24
100799abc:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100799ac0:     	ldr	x8, [x24]
100799ac4:     	subs	x8, x8, #0x1
100799ac8:     	str	x8, [x24]
100799acc:     	b.eq	0x100799ba8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x3fc>
100799ad0:     	tbz	w0, #0x0, 0x100799bc4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x418>
100799ad4:     	ldr	x8, [x22, #0x38]
100799ad8:     	ldr	x9, [x8, #0x8]
100799adc:     	ldp	x22, x9, [x9, #0x28]
100799ae0:     	str	x9, [x8, #0x8]
100799ae4:     	mov	w8, #-0x1               ; =-1
100799ae8:     	str	w8, [x22, #0x40]
100799aec:     	ldr	x0, [x22, #0x10]
100799af0:     	cbz	x0, 0x100799b14 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x368>
100799af4:     	str	xzr, [x22, #0x10]
100799af8:     	ldr	x8, [x0]
100799afc:     	subs	x8, x8, #0x1
100799b00:     	str	x8, [x0]
100799b04:     	b.ne	0x100799b14 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x368>
100799b08:     	ldr	x8, [x0, #0x8]
100799b0c:     	ldr	x8, [x8, #0x30]
100799b10:     	blr	x8
100799b14:     	ldr	x8, [x22]
100799b18:     	subs	x8, x8, #0x1
100799b1c:     	str	x8, [x22]
100799b20:     	b.ne	0x100799b34 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x388>
100799b24:     	ldr	x8, [x22, #0x8]
100799b28:     	ldr	x8, [x8, #0x30]
100799b2c:     	mov	x0, x22
100799b30:     	blr	x8
100799b34:     	str	xzr, [x22, #0x88]
100799b38:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100799b3c:     	ldr	x8, [x8, #0x388]
100799b40:     	ldr	x9, [x8]
100799b44:     	add	x9, x9, #0x1
100799b48:     	str	x9, [x8]
100799b4c:     	ldr	x8, [x21]
100799b50:     	subs	x8, x8, #0x1
100799b54:     	str	x8, [x21]
100799b58:     	b.ne	0x100799b6c <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x3c0>
100799b5c:     	ldr	x8, [x21, #0x8]
100799b60:     	ldr	x8, [x8, #0x30]
100799b64:     	mov	x0, x21
100799b68:     	blr	x8
100799b6c:     	ldr	x8, [x20]
100799b70:     	subs	x8, x8, #0x1
100799b74:     	str	x8, [x20]
100799b78:     	b.ne	0x100799b8c <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x3e0>
100799b7c:     	ldr	x8, [x20, #0x8]
100799b80:     	ldr	x8, [x8, #0x30]
100799b84:     	mov	x0, x20
100799b88:     	blr	x8
100799b8c:     	ldr	x8, [x19]
100799b90:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100799b94:     	ldr	x0, [x0, #0x388]
100799b98:     	subs	x8, x8, #0x1
100799b9c:     	str	x8, [x19]
100799ba0:     	b.ne	0x100799dcc <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x620>
100799ba4:     	b	0x100799db4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x608>
100799ba8:     	ldr	x8, [x24, #0x8]
100799bac:     	ldr	x8, [x8, #0x30]
100799bb0:     	mov	x25, x0
100799bb4:     	mov	x0, x24
100799bb8:     	blr	x8
100799bbc:     	mov	x0, x25
100799bc0:     	tbnz	w0, #0x0, 0x100799ad4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x328>
100799bc4:     	ldr	q0, [x22, #0x60]
100799bc8:     	str	q0, [sp, #0x20]
100799bcc:     	ldr	x24, [x22, #0x70]
100799bd0:     	str	x24, [sp, #0x30]
100799bd4:     	stp	xzr, xzr, [x22, #0x68]
100799bd8:     	str	xzr, [x22, #0x60]
100799bdc:     	mov	w1, #0x11               ; =17
100799be0:     	cbz	x24, 0x100799c48 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x49c>
100799be4:     	ldr	x8, [x24, #0x18]
100799be8:     	cmp	x8, x23
100799bec:     	b.eq	0x100799c84 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x4d8>
100799bf0:     	mov	x0, x23
100799bf4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100799bf8:     	str	x24, [x0, #0x10]
100799bfc:     	ldr	x8, [x24]
100799c00:     	add	x8, x8, #0x1
100799c04:     	str	x8, [x24]
100799c08:     	ldr	x8, [sp, #0x30]
100799c0c:     	cbnz	x8, 0x100799c58 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x4ac>
100799c10:     	b	0x100799c80 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x4d4>
100799c14:     	add	x3, sp, #0x38
100799c18:     	mov	x0, x24
100799c1c:     	mov	x1, x25
100799c20:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100799c24:     	ldr	x8, [sp, #0x38]
100799c28:     	cbnz	x8, 0x100799a80 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x2d4>
100799c2c:     	ldr	x2, [x27, #0x3e0]
100799c30:     	add	x1, sp, #0x20
100799c34:     	mov	x0, x22
100799c38:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100799c3c:     	mov	w1, #0x11               ; =17
100799c40:     	ldr	x24, [sp, #0x30]
100799c44:     	cbnz	x24, 0x100799be4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x438>
100799c48:     	mov	x0, x23
100799c4c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100799c50:     	ldr	x8, [sp, #0x30]
100799c54:     	cbz	x8, 0x100799c80 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x4d4>
100799c58:     	ldr	x9, [x8]
100799c5c:     	subs	x9, x9, #0x1
100799c60:     	str	x9, [x8]
100799c64:     	b.ne	0x100799c80 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x4d4>
100799c68:     	ldr	x9, [x8, #0x8]
100799c6c:     	ldr	x9, [x9, #0x30]
100799c70:     	mov	x24, x0
100799c74:     	mov	x0, x8
100799c78:     	blr	x9
100799c7c:     	mov	x0, x24
100799c80:     	str	x0, [sp, #0x30]
100799c84:     	stp	x20, x19, [sp, #0x8]
100799c88:     	str	x21, [sp]
100799c8c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100799c90:     	add	x1, x1, #0x97d
100799c94:     	mov	x0, x23
100799c98:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100799c9c:     	ldr	x0, [x26, #0x388]
100799ca0:     	cmp	x23, x0
100799ca4:     	b.ne	0x100799cc8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x51c>
100799ca8:     	ldr	x8, [x0]
100799cac:     	subs	x8, x8, #0x1
100799cb0:     	str	x8, [x0]
100799cb4:     	b.ne	0x100799cc4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x518>
100799cb8:     	ldr	x8, [x0, #0x8]
100799cbc:     	ldr	x8, [x8, #0x30]
100799cc0:     	blr	x8
100799cc4:     	str	xzr, [x26, #0x388]
100799cc8:     	ldr	x8, [x22, #0x38]
100799ccc:     	ldr	x9, [x8, #0x8]
100799cd0:     	ldp	x23, x9, [x9, #0x28]
100799cd4:     	str	x9, [x8, #0x8]
100799cd8:     	mov	w8, #-0x1               ; =-1
100799cdc:     	str	w8, [x23, #0x40]
100799ce0:     	ldr	x0, [x23, #0x10]
100799ce4:     	cbz	x0, 0x100799cfc <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x550>
100799ce8:     	str	xzr, [x23, #0x10]
100799cec:     	ldr	x8, [x0]
100799cf0:     	subs	x8, x8, #0x1
100799cf4:     	str	x8, [x0]
100799cf8:     	b.eq	0x100799dec <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x640>
100799cfc:     	ldr	x8, [x23]
100799d00:     	subs	x8, x8, #0x1
100799d04:     	str	x8, [x23]
100799d08:     	b.eq	0x100799e08 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x65c>
100799d0c:     	str	xzr, [x23, #0x88]
100799d10:     	ldr	x8, [x21]
100799d14:     	subs	x8, x8, #0x1
100799d18:     	str	x8, [x21]
100799d1c:     	b.eq	0x100799e2c <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x680>
100799d20:     	ldr	x8, [x20]
100799d24:     	subs	x8, x8, #0x1
100799d28:     	str	x8, [x20]
100799d2c:     	b.eq	0x100799e4c <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x6a0>
100799d30:     	ldr	x8, [x19]
100799d34:     	subs	x8, x8, #0x1
100799d38:     	str	x8, [x19]
100799d3c:     	b.eq	0x100799e6c <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x6c0>
100799d40:     	ldr	x8, [sp, #0x30]
100799d44:     	ldp	x0, x20, [x22, #0x60]
100799d48:     	ldr	x19, [x22, #0x70]
100799d4c:     	ldr	q0, [sp, #0x20]
100799d50:     	str	q0, [x22, #0x60]
100799d54:     	str	x8, [x22, #0x70]
100799d58:     	cbz	x0, 0x100799d78 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x5cc>
100799d5c:     	ldr	x8, [x0]
100799d60:     	subs	x8, x8, #0x1
100799d64:     	str	x8, [x0]
100799d68:     	b.ne	0x100799d78 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x5cc>
100799d6c:     	ldr	x8, [x0, #0x8]
100799d70:     	ldr	x8, [x8, #0x30]
100799d74:     	blr	x8
100799d78:     	cbz	x20, 0x100799d9c <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x5f0>
100799d7c:     	ldr	x8, [x20]
100799d80:     	subs	x8, x8, #0x1
100799d84:     	str	x8, [x20]
100799d88:     	b.ne	0x100799d9c <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x5f0>
100799d8c:     	ldr	x8, [x20, #0x8]
100799d90:     	ldr	x8, [x8, #0x30]
100799d94:     	mov	x0, x20
100799d98:     	blr	x8
100799d9c:     	mov	x0, #0x0                ; =0
100799da0:     	cbz	x19, 0x100799dcc <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x620>
100799da4:     	ldr	x8, [x19]
100799da8:     	subs	x8, x8, #0x1
100799dac:     	str	x8, [x19]
100799db0:     	b.ne	0x100799dcc <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x620>
100799db4:     	ldr	x8, [x19, #0x8]
100799db8:     	ldr	x8, [x8, #0x30]
100799dbc:     	mov	x20, x0
100799dc0:     	mov	x0, x19
100799dc4:     	blr	x8
100799dc8:     	mov	x0, x20
100799dcc:     	ldp	x29, x30, [sp, #0x90]
100799dd0:     	ldp	x20, x19, [sp, #0x80]
100799dd4:     	ldp	x22, x21, [sp, #0x70]
100799dd8:     	ldp	x24, x23, [sp, #0x60]
100799ddc:     	ldp	x26, x25, [sp, #0x50]
100799de0:     	ldp	x28, x27, [sp, #0x40]
100799de4:     	add	sp, sp, #0xa0
100799de8:     	ret
100799dec:     	ldr	x8, [x0, #0x8]
100799df0:     	ldr	x8, [x8, #0x30]
100799df4:     	blr	x8
100799df8:     	ldr	x8, [x23]
100799dfc:     	subs	x8, x8, #0x1
100799e00:     	str	x8, [x23]
100799e04:     	b.ne	0x100799d0c <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x560>
100799e08:     	ldr	x8, [x23, #0x8]
100799e0c:     	ldr	x8, [x8, #0x30]
100799e10:     	mov	x0, x23
100799e14:     	blr	x8
100799e18:     	str	xzr, [x23, #0x88]
100799e1c:     	ldr	x8, [x21]
100799e20:     	subs	x8, x8, #0x1
100799e24:     	str	x8, [x21]
100799e28:     	b.ne	0x100799d20 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x574>
100799e2c:     	ldr	x8, [x21, #0x8]
100799e30:     	ldr	x8, [x8, #0x30]
100799e34:     	mov	x0, x21
100799e38:     	blr	x8
100799e3c:     	ldr	x8, [x20]
100799e40:     	subs	x8, x8, #0x1
100799e44:     	str	x8, [x20]
100799e48:     	b.ne	0x100799d30 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x584>
100799e4c:     	ldr	x8, [x20, #0x8]
100799e50:     	ldr	x8, [x8, #0x30]
100799e54:     	mov	x0, x20
100799e58:     	blr	x8
100799e5c:     	ldr	x8, [x19]
100799e60:     	subs	x8, x8, #0x1
100799e64:     	str	x8, [x19]
100799e68:     	b.ne	0x100799d40 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x594>
100799e6c:     	ldr	x8, [x19, #0x8]
100799e70:     	ldr	x8, [x8, #0x30]
100799e74:     	mov	x0, x19
100799e78:     	blr	x8
100799e7c:     	b	0x100799d40 <_impl_backend$services$canvas_shortcuts_route_service$$$function__1___init__+0x594>

0000000100799e80 <_impl_backend$services$canvas_shortcuts_route_service$$$function__2__error>:
100799e80:     	stp	x24, x23, [sp, #-0x40]!
100799e84:     	stp	x22, x21, [sp, #0x10]
100799e88:     	stp	x20, x19, [sp, #0x20]
100799e8c:     	stp	x29, x30, [sp, #0x30]
100799e90:     	add	x29, sp, #0x30
100799e94:     	ldp	x21, x19, [x2]
100799e98:     	adrp	x24, 0x102602000 <__MergedGlobals.79>
100799e9c:     	add	x24, x24, #0x3f8
100799ea0:     	ldp	x22, x23, [x24]
100799ea4:     	mov	w0, #0x3                ; =3
100799ea8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100799eac:     	mov	x20, x0
100799eb0:     	mov	x1, x22
100799eb4:     	mov	x2, x23
100799eb8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100799ebc:     	ldr	x1, [x24, #0x10]
100799ec0:     	mov	x0, x20
100799ec4:     	mov	x2, x21
100799ec8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100799ecc:     	ldr	x1, [x24, #0x18]
100799ed0:     	mov	x0, x20
100799ed4:     	mov	x2, x19
100799ed8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100799edc:     	ldr	x8, [x21]
100799ee0:     	subs	x8, x8, #0x1
100799ee4:     	str	x8, [x21]
100799ee8:     	b.eq	0x100799f14 <_impl_backend$services$canvas_shortcuts_route_service$$$function__2__error+0x94>
100799eec:     	ldr	x8, [x19]
100799ef0:     	subs	x8, x8, #0x1
100799ef4:     	str	x8, [x19]
100799ef8:     	b.eq	0x100799f34 <_impl_backend$services$canvas_shortcuts_route_service$$$function__2__error+0xb4>
100799efc:     	mov	x0, x20
100799f00:     	ldp	x29, x30, [sp, #0x30]
100799f04:     	ldp	x20, x19, [sp, #0x20]
100799f08:     	ldp	x22, x21, [sp, #0x10]
100799f0c:     	ldp	x24, x23, [sp], #0x40
100799f10:     	ret
100799f14:     	ldr	x8, [x21, #0x8]
100799f18:     	ldr	x8, [x8, #0x30]
100799f1c:     	mov	x0, x21
100799f20:     	blr	x8
100799f24:     	ldr	x8, [x19]
100799f28:     	subs	x8, x8, #0x1
100799f2c:     	str	x8, [x19]
100799f30:     	b.ne	0x100799efc <_impl_backend$services$canvas_shortcuts_route_service$$$function__2__error+0x7c>
100799f34:     	ldr	x8, [x19, #0x8]
100799f38:     	ldr	x8, [x8, #0x30]
100799f3c:     	mov	x0, x19
100799f40:     	blr	x8
100799f44:     	mov	x0, x20
100799f48:     	ldp	x29, x30, [sp, #0x30]
100799f4c:     	ldp	x20, x19, [sp, #0x20]
100799f50:     	ldp	x22, x21, [sp, #0x10]
100799f54:     	ldp	x24, x23, [sp], #0x40
100799f58:     	ret

0000000100799f5c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read>:
100799f5c:     	sub	sp, sp, #0x170
100799f60:     	stp	x28, x27, [sp, #0x110]
100799f64:     	stp	x26, x25, [sp, #0x120]
100799f68:     	stp	x24, x23, [sp, #0x130]
100799f6c:     	stp	x22, x21, [sp, #0x140]
100799f70:     	stp	x20, x19, [sp, #0x150]
100799f74:     	stp	x29, x30, [sp, #0x160]
100799f78:     	add	x29, sp, #0x160
100799f7c:     	mov	x20, x0
100799f80:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100799f84:     	ldr	x8, [x8, #0x10]
100799f88:     	ldr	x8, [x8]
100799f8c:     	stur	x8, [x29, #-0x60]
100799f90:     	ldr	x19, [x2]
100799f94:     	stp	xzr, xzr, [x29, #-0xa0]
100799f98:     	stur	xzr, [x29, #-0x90]
100799f9c:     	adrp	x28, 0x102602000 <__MergedGlobals.79>
100799fa0:     	ldr	x22, [x28, #0x398]
100799fa4:     	cbz	x22, 0x100799fe4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x88>
100799fa8:     	ldr	x8, [x22]
100799fac:     	cmp	x8, #0x2
100799fb0:     	b.lt	0x100799fc0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x64>
100799fb4:     	sub	x8, x8, #0x1
100799fb8:     	str	x8, [x22]
100799fbc:     	b	0x100799fe4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x88>
100799fc0:     	ldr	x9, [x22, #0x10]
100799fc4:     	cbz	x9, 0x10079a00c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xb0>
100799fc8:     	subs	x8, x8, #0x1
100799fcc:     	str	x8, [x22]
100799fd0:     	b.ne	0x100799fe4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x88>
100799fd4:     	ldr	x8, [x22, #0x8]
100799fd8:     	ldr	x8, [x8, #0x30]
100799fdc:     	mov	x0, x22
100799fe0:     	blr	x8
100799fe4:     	adrp	x21, 0x102602000 <__MergedGlobals.79>
100799fe8:     	add	x21, x21, #0x368
100799fec:     	ldr	x1, [x21]
100799ff0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100799ff4:     	ldr	x2, [x8, #0xa70]
100799ff8:     	mov	x0, x20
100799ffc:     	mov	w3, #0x28               ; =40
10079a000:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10079a004:     	mov	x22, x0
10079a008:     	str	x0, [x21, #0x30]
10079a00c:     	ldr	x9, [x20, #0x38]
10079a010:     	add	x10, x22, #0x58
10079a014:     	ldr	x8, [x9, #0x8]
10079a018:     	str	x8, [x22, #0x88]
10079a01c:     	str	x10, [x9, #0x8]
10079a020:     	cbz	x8, 0x10079a06c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x110>
10079a024:     	ldrb	w9, [x8, #0x45]
10079a028:     	cmp	w9, #0x1
10079a02c:     	b.eq	0x10079a04c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xf0>
10079a030:     	ldr	x9, [x8, #0x38]
10079a034:     	ldr	x10, [x8, #0x20]
10079a038:     	ldrsw	x11, [x10, #0xa8]
10079a03c:     	add	x10, x10, x11, lsl #1
10079a040:     	add	x10, x10, #0xb8
10079a044:     	cmp	x9, x10
10079a048:     	b.lo	0x10079a06c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x110>
10079a04c:     	ldr	x9, [x22, #0x80]
10079a050:     	cbz	x9, 0x10079a06c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x110>
10079a054:     	ldr	x8, [x8, #0x28]
10079a058:     	str	x8, [x9, #0x10]
10079a05c:     	cbz	x8, 0x10079a06c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x110>
10079a060:     	ldr	x9, [x8]
10079a064:     	add	x9, x9, #0x1
10079a068:     	str	x9, [x8]
10079a06c:     	str	wzr, [x22, #0x40]
10079a070:     	ldr	x8, [x22]
10079a074:     	add	x8, x8, #0x1
10079a078:     	str	x8, [x22]
10079a07c:     	mov	w8, #0x18               ; =24
10079a080:     	str	w8, [x22, #0x28]
10079a084:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079a088:     	ldr	x2, [x8, #0x3d0]
10079a08c:     	mov	x0, x20
10079a090:     	mov	x1, x19
10079a094:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10079a098:     	mov	x21, x0
10079a09c:     	cbz	x0, 0x10079a108 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1ac>
10079a0a0:     	mov	x0, x20
10079a0a4:     	mov	x1, x21
10079a0a8:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
10079a0ac:     	cbz	x0, 0x10079a198 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x23c>
10079a0b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079a0b4:     	ldr	x8, [x8, #0x3a0]
10079a0b8:     	cmp	x0, x8
10079a0bc:     	b.eq	0x10079a1c4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x268>
10079a0c0:     	mov	w23, #0x0               ; =0
10079a0c4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079a0c8:     	ldr	x8, [x8, #0x380]
10079a0cc:     	cmp	x0, x8
10079a0d0:     	b.eq	0x10079a17c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x220>
10079a0d4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079a0d8:     	ldr	x8, [x8, #0x388]
10079a0dc:     	cmp	x0, x8
10079a0e0:     	b.eq	0x10079a17c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x220>
10079a0e4:     	ldr	x8, [x0, #0x8]
10079a0e8:     	ldr	x9, [x8, #0x60]
10079a0ec:     	cbz	x9, 0x10079a134 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1d8>
10079a0f0:     	ldr	x9, [x9, #0x48]
10079a0f4:     	cbz	x9, 0x10079a134 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1d8>
10079a0f8:     	mov	x24, x0
10079a0fc:     	blr	x9
10079a100:     	sxtw	x0, w0
10079a104:     	b	0x10079a168 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x20c>
10079a108:     	mov	x25, #0x0               ; =0
10079a10c:     	mov	x24, #0x0               ; =0
10079a110:     	mov	x23, #0x0               ; =0
10079a114:     	ldr	q0, [x20, #0x60]
10079a118:     	stur	q0, [x29, #-0xa0]
10079a11c:     	ldr	x8, [x20, #0x70]
10079a120:     	stur	x8, [x29, #-0x90]
10079a124:     	stp	xzr, xzr, [x20, #0x68]
10079a128:     	str	xzr, [x20, #0x60]
10079a12c:     	mov	w1, #0x18               ; =24
10079a130:     	b	0x10079ab38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xbdc>
10079a134:     	ldr	x9, [x8, #0x70]
10079a138:     	cbz	x9, 0x10079a150 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1f4>
10079a13c:     	ldr	x9, [x9]
10079a140:     	cbz	x9, 0x10079a150 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1f4>
10079a144:     	mov	x24, x0
10079a148:     	blr	x9
10079a14c:     	b	0x10079a168 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x20c>
10079a150:     	ldr	x8, [x8, #0x68]
10079a154:     	cbz	x8, 0x10079a1c4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x268>
10079a158:     	ldr	x8, [x8]
10079a15c:     	cbz	x8, 0x10079a1c4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x268>
10079a160:     	mov	x24, x0
10079a164:     	blr	x8
10079a168:     	mov	w8, #0x1                ; =1
10079a16c:     	cmp	x0, #0x0
10079a170:     	csetm	w9, ne
10079a174:     	csel	w23, w8, w9, gt
10079a178:     	mov	x0, x24
10079a17c:     	ldr	x8, [x0]
10079a180:     	subs	x8, x8, #0x1
10079a184:     	str	x8, [x0]
10079a188:     	b.eq	0x10079a1d8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x27c>
10079a18c:     	cbz	w23, 0x10079a1e8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x28c>
10079a190:     	cmn	w23, #0x1
10079a194:     	b.ne	0x10079a274 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x318>
10079a198:     	mov	x25, #0x0               ; =0
10079a19c:     	mov	x24, #0x0               ; =0
10079a1a0:     	mov	x23, #0x0               ; =0
10079a1a4:     	ldr	q0, [x20, #0x60]
10079a1a8:     	stur	q0, [x29, #-0xa0]
10079a1ac:     	ldr	x8, [x20, #0x70]
10079a1b0:     	stur	x8, [x29, #-0x90]
10079a1b4:     	stp	xzr, xzr, [x20, #0x68]
10079a1b8:     	str	xzr, [x20, #0x60]
10079a1bc:     	mov	w1, #0x19               ; =25
10079a1c0:     	b	0x10079ab38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xbdc>
10079a1c4:     	mov	w23, #0x1               ; =1
10079a1c8:     	ldr	x8, [x0]
10079a1cc:     	subs	x8, x8, #0x1
10079a1d0:     	str	x8, [x0]
10079a1d4:     	b.ne	0x10079a18c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x230>
10079a1d8:     	ldr	x8, [x0, #0x8]
10079a1dc:     	ldr	x8, [x8, #0x30]
10079a1e0:     	blr	x8
10079a1e4:     	cbnz	w23, 0x10079a190 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x234>
10079a1e8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079a1ec:     	ldr	x1, [x8, #0x418]
10079a1f0:     	mov	x0, x20
10079a1f4:     	bl	0x10240e0dc <_DICT_COPY>
10079a1f8:     	mov	x26, x0
10079a1fc:     	mov	x25, #0x0               ; =0
10079a200:     	mov	x24, #0x0               ; =0
10079a204:     	mov	x23, #0x0               ; =0
10079a208:     	ldr	x8, [x20, #0x38]
10079a20c:     	ldr	x9, [x8, #0x8]
10079a210:     	ldp	x20, x9, [x9, #0x28]
10079a214:     	str	x9, [x8, #0x8]
10079a218:     	mov	w8, #-0x1               ; =-1
10079a21c:     	str	w8, [x20, #0x40]
10079a220:     	ldr	x0, [x20, #0x10]
10079a224:     	cbz	x0, 0x10079a248 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x2ec>
10079a228:     	str	xzr, [x20, #0x10]
10079a22c:     	ldr	x8, [x0]
10079a230:     	subs	x8, x8, #0x1
10079a234:     	str	x8, [x0]
10079a238:     	b.ne	0x10079a248 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x2ec>
10079a23c:     	ldr	x8, [x0, #0x8]
10079a240:     	ldr	x8, [x8, #0x30]
10079a244:     	blr	x8
10079a248:     	ldr	x8, [x20]
10079a24c:     	subs	x8, x8, #0x1
10079a250:     	str	x8, [x20]
10079a254:     	b.eq	0x10079a4d4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x578>
10079a258:     	str	xzr, [x20, #0x88]
10079a25c:     	ldr	x8, [x21]
10079a260:     	subs	x8, x8, #0x1
10079a264:     	str	x8, [x21]
10079a268:     	b.eq	0x10079a4f8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x59c>
10079a26c:     	cbnz	x23, 0x10079a50c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x5b0>
10079a270:     	b	0x10079a52c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x5d0>
10079a274:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079a278:     	add	x25, x25, #0xf78
10079a27c:     	ldr	x2, [x25, #0x198]
10079a280:     	str	xzr, [sp]
10079a284:     	mov	x0, x20
10079a288:     	mov	x1, x21
10079a28c:     	mov	x3, #0x0                ; =0
10079a290:     	mov	x4, #0x0                ; =0
10079a294:     	mov	x5, #0x0                ; =0
10079a298:     	mov	x6, #0x0                ; =0
10079a29c:     	mov	x7, #0x0                ; =0
10079a2a0:     	bl	0x10240c868 <_BUILTIN_OPEN>
10079a2a4:     	cbz	x0, 0x10079a578 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x61c>
10079a2a8:     	mov	x26, x0
10079a2ac:     	ldr	x2, [x25, #0xb0]
10079a2b0:     	mov	x0, x20
10079a2b4:     	mov	x1, x26
10079a2b8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10079a2bc:     	mov	x24, x0
10079a2c0:     	cbz	x0, 0x10079a5b8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x65c>
10079a2c4:     	mov	w8, #0x1b               ; =27
10079a2c8:     	str	w8, [x22, #0x28]
10079a2cc:     	mov	x0, x20
10079a2d0:     	mov	x1, x24
10079a2d4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10079a2d8:     	mov	x23, x0
10079a2dc:     	ldr	x8, [x24]
10079a2e0:     	subs	x8, x8, #0x1
10079a2e4:     	str	x8, [x24]
10079a2e8:     	b.ne	0x10079a2fc <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x3a0>
10079a2ec:     	ldr	x8, [x24, #0x8]
10079a2f0:     	ldr	x8, [x8, #0x30]
10079a2f4:     	mov	x0, x24
10079a2f8:     	blr	x8
10079a2fc:     	cbz	x23, 0x10079a5ac <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x650>
10079a300:     	ldr	x2, [x25, #0xb8]
10079a304:     	mov	x0, x20
10079a308:     	mov	x1, x26
10079a30c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10079a310:     	str	x0, [sp, #0x38]
10079a314:     	cbz	x0, 0x10079a5ac <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x650>
10079a318:     	ldr	x8, [x23]
10079a31c:     	add	x8, x8, #0x1
10079a320:     	str	x8, [x23]
10079a324:     	ldr	x2, [x25, #0x190]
10079a328:     	mov	x0, x20
10079a32c:     	mov	x1, x23
10079a330:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079a334:     	cbz	x0, 0x10079a5e4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x688>
10079a338:     	mov	x27, x0
10079a33c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079a340:     	ldr	x2, [x8, #0x420]
10079a344:     	mov	x0, x20
10079a348:     	mov	x1, x19
10079a34c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079a350:     	cbz	x0, 0x10079a604 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x6a8>
10079a354:     	mov	x24, x0
10079a358:     	ldr	x1, [x25, #0x18]
10079a35c:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
10079a360:     	mov	x9, x0
10079a364:     	ldr	x8, [x24]
10079a368:     	subs	x8, x8, #0x1
10079a36c:     	str	x8, [x24]
10079a370:     	b.ne	0x10079a38c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x430>
10079a374:     	ldr	x8, [x24, #0x8]
10079a378:     	ldr	x8, [x8, #0x30]
10079a37c:     	mov	x0, x24
10079a380:     	mov	x24, x9
10079a384:     	blr	x8
10079a388:     	mov	x9, x24
10079a38c:     	ldr	x25, [sp, #0x38]
10079a390:     	cbz	x9, 0x10079a634 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x6d8>
10079a394:     	mov	w8, #0x1c               ; =28
10079a398:     	str	w8, [x22, #0x28]
10079a39c:     	mov	x0, x20
10079a3a0:     	mov	x1, x27
10079a3a4:     	str	x9, [sp, #0x30]
10079a3a8:     	mov	x2, x9
10079a3ac:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079a3b0:     	mov	x24, x0
10079a3b4:     	ldr	x8, [x27]
10079a3b8:     	subs	x8, x8, #0x1
10079a3bc:     	str	x8, [x27]
10079a3c0:     	b.eq	0x10079a670 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x714>
10079a3c4:     	ldr	x0, [sp, #0x30]
10079a3c8:     	ldr	x8, [x0]
10079a3cc:     	subs	x8, x8, #0x1
10079a3d0:     	str	x8, [x0]
10079a3d4:     	b.eq	0x10079a694 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x738>
10079a3d8:     	cbz	x24, 0x10079a6a4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x748>
10079a3dc:     	mov	w8, #0x1b               ; =27
10079a3e0:     	str	w8, [x22, #0x28]
10079a3e4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079a3e8:     	ldr	x2, [x8, #0x428]
10079a3ec:     	mov	x0, x20
10079a3f0:     	mov	x1, x25
10079a3f4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10079a3f8:     	cbz	x0, 0x10079aa60 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xb04>
10079a3fc:     	ldr	x8, [x0]
10079a400:     	subs	x8, x8, #0x1
10079a404:     	str	x8, [x0]
10079a408:     	b.eq	0x10079ae04 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xea8>
10079a40c:     	ldr	x8, [x26]
10079a410:     	subs	x8, x8, #0x1
10079a414:     	str	x8, [x26]
10079a418:     	b.eq	0x10079a984 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xa28>
10079a41c:     	ldr	x8, [x23]
10079a420:     	subs	x8, x8, #0x1
10079a424:     	str	x8, [x23]
10079a428:     	b.eq	0x10079a9a4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xa48>
10079a42c:     	ldr	x8, [x25]
10079a430:     	subs	x8, x8, #0x1
10079a434:     	str	x8, [x25]
10079a438:     	b.eq	0x10079a9c4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xa68>
10079a43c:     	cbz	x24, 0x10079a9d8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xa7c>
10079a440:     	mov	x0, x20
10079a444:     	mov	x1, x24
10079a448:     	bl	0x10256fa2c <_BUILTIN_LEN>
10079a44c:     	mov	x25, x0
10079a450:     	cbz	x0, 0x10079a4b4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x558>
10079a454:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079a458:     	ldr	x2, [x8, #0x420]
10079a45c:     	mov	x0, x20
10079a460:     	mov	x1, x19
10079a464:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079a468:     	cbz	x0, 0x10079ae24 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xec8>
10079a46c:     	mov	x26, x0
10079a470:     	mov	x0, x25
10079a474:     	mov	x1, x26
10079a478:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
10079a47c:     	mov	x27, x0
10079a480:     	ldr	x8, [x25]
10079a484:     	subs	x8, x8, #0x1
10079a488:     	str	x8, [x25]
10079a48c:     	b.eq	0x10079ae68 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xf0c>
10079a490:     	ldr	x8, [x26]
10079a494:     	subs	x8, x8, #0x1
10079a498:     	str	x8, [x26]
10079a49c:     	b.eq	0x10079ae88 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xf2c>
10079a4a0:     	cmp	w27, #0x1
10079a4a4:     	b.eq	0x10079aea0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xf44>
10079a4a8:     	cmn	w27, #0x1
10079a4ac:     	b.ne	0x10079aee0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xf84>
10079a4b0:     	mov	x25, #0x0               ; =0
10079a4b4:     	ldr	q0, [x20, #0x60]
10079a4b8:     	stur	q0, [x29, #-0xa0]
10079a4bc:     	ldr	x8, [x20, #0x70]
10079a4c0:     	stur	x8, [x29, #-0x90]
10079a4c4:     	stp	xzr, xzr, [x20, #0x68]
10079a4c8:     	str	xzr, [x20, #0x60]
10079a4cc:     	mov	w1, #0x1d               ; =29
10079a4d0:     	b	0x10079ab38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xbdc>
10079a4d4:     	ldr	x8, [x20, #0x8]
10079a4d8:     	ldr	x8, [x8, #0x30]
10079a4dc:     	mov	x0, x20
10079a4e0:     	blr	x8
10079a4e4:     	str	xzr, [x20, #0x88]
10079a4e8:     	ldr	x8, [x21]
10079a4ec:     	subs	x8, x8, #0x1
10079a4f0:     	str	x8, [x21]
10079a4f4:     	b.ne	0x10079a26c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x310>
10079a4f8:     	ldr	x8, [x21, #0x8]
10079a4fc:     	ldr	x8, [x8, #0x30]
10079a500:     	mov	x0, x21
10079a504:     	blr	x8
10079a508:     	cbz	x23, 0x10079a52c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x5d0>
10079a50c:     	ldr	x8, [x23]
10079a510:     	subs	x8, x8, #0x1
10079a514:     	str	x8, [x23]
10079a518:     	b.ne	0x10079a52c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x5d0>
10079a51c:     	ldr	x8, [x23, #0x8]
10079a520:     	ldr	x8, [x8, #0x30]
10079a524:     	mov	x0, x23
10079a528:     	blr	x8
10079a52c:     	cbz	x24, 0x10079a550 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x5f4>
10079a530:     	ldr	x8, [x24]
10079a534:     	subs	x8, x8, #0x1
10079a538:     	str	x8, [x24]
10079a53c:     	b.ne	0x10079a550 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x5f4>
10079a540:     	ldr	x8, [x24, #0x8]
10079a544:     	ldr	x8, [x8, #0x30]
10079a548:     	mov	x0, x24
10079a54c:     	blr	x8
10079a550:     	cbz	x25, 0x10079ad88 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xe2c>
10079a554:     	ldr	x8, [x25]
10079a558:     	subs	x8, x8, #0x1
10079a55c:     	str	x8, [x25]
10079a560:     	b.ne	0x10079ad88 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xe2c>
10079a564:     	ldr	x8, [x25, #0x8]
10079a568:     	ldr	x8, [x8, #0x30]
10079a56c:     	mov	x0, x25
10079a570:     	blr	x8
10079a574:     	b	0x10079ad88 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xe2c>
10079a578:     	mov	x27, #0x0               ; =0
10079a57c:     	mov	x24, #0x0               ; =0
10079a580:     	ldr	q0, [x20, #0x60]
10079a584:     	stur	q0, [x29, #-0xa0]
10079a588:     	ldr	x8, [x20, #0x70]
10079a58c:     	stur	x8, [x29, #-0x90]
10079a590:     	stp	xzr, xzr, [x20, #0x68]
10079a594:     	str	xzr, [x20, #0x60]
10079a598:     	str	x8, [sp, #0x70]
10079a59c:     	ldur	q0, [x29, #-0xa0]
10079a5a0:     	str	q0, [sp, #0x60]
10079a5a4:     	mov	w1, #0x1b               ; =27
10079a5a8:     	b	0x10079ab20 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xbc4>
10079a5ac:     	mov	x25, #0x0               ; =0
10079a5b0:     	mov	x24, #0x0               ; =0
10079a5b4:     	b	0x10079a5c0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x664>
10079a5b8:     	mov	x25, #0x0               ; =0
10079a5bc:     	mov	x23, #0x0               ; =0
10079a5c0:     	mov	x27, #0x0               ; =0
10079a5c4:     	ldr	q0, [x20, #0x60]
10079a5c8:     	stur	q0, [x29, #-0xa0]
10079a5cc:     	ldr	x8, [x20, #0x70]
10079a5d0:     	stur	x8, [x29, #-0x90]
10079a5d4:     	stp	xzr, xzr, [x20, #0x68]
10079a5d8:     	str	xzr, [x20, #0x60]
10079a5dc:     	mov	w1, #0x1b               ; =27
10079a5e0:     	b	0x10079aa80 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xb24>
10079a5e4:     	ldr	q0, [x20, #0x60]
10079a5e8:     	stur	q0, [x29, #-0xa0]
10079a5ec:     	ldr	x8, [x20, #0x70]
10079a5f0:     	stur	x8, [x29, #-0x90]
10079a5f4:     	stp	xzr, xzr, [x20, #0x68]
10079a5f8:     	str	xzr, [x20, #0x60]
10079a5fc:     	ldr	x25, [sp, #0x38]
10079a600:     	b	0x10079a6bc <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x760>
10079a604:     	ldr	q0, [x20, #0x60]
10079a608:     	stur	q0, [x29, #-0xa0]
10079a60c:     	ldr	x8, [x20, #0x70]
10079a610:     	stur	x8, [x29, #-0x90]
10079a614:     	stp	xzr, xzr, [x20, #0x68]
10079a618:     	str	xzr, [x20, #0x60]
10079a61c:     	ldr	x8, [x27]
10079a620:     	subs	x8, x8, #0x1
10079a624:     	str	x8, [x27]
10079a628:     	ldr	x25, [sp, #0x38]
10079a62c:     	b.ne	0x10079a6bc <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x760>
10079a630:     	b	0x10079a65c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x700>
10079a634:     	ldr	q0, [x20, #0x60]
10079a638:     	stur	q0, [x29, #-0xa0]
10079a63c:     	ldr	x8, [x20, #0x70]
10079a640:     	stur	x8, [x29, #-0x90]
10079a644:     	stp	xzr, xzr, [x20, #0x68]
10079a648:     	str	xzr, [x20, #0x60]
10079a64c:     	ldr	x8, [x27]
10079a650:     	subs	x8, x8, #0x1
10079a654:     	str	x8, [x27]
10079a658:     	b.ne	0x10079a6bc <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x760>
10079a65c:     	ldr	x8, [x27, #0x8]
10079a660:     	ldr	x8, [x8, #0x30]
10079a664:     	mov	x0, x27
10079a668:     	blr	x8
10079a66c:     	b	0x10079a6bc <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x760>
10079a670:     	ldr	x8, [x27, #0x8]
10079a674:     	ldr	x8, [x8, #0x30]
10079a678:     	mov	x0, x27
10079a67c:     	blr	x8
10079a680:     	ldr	x0, [sp, #0x30]
10079a684:     	ldr	x8, [x0]
10079a688:     	subs	x8, x8, #0x1
10079a68c:     	str	x8, [x0]
10079a690:     	b.ne	0x10079a3d8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x47c>
10079a694:     	ldr	x8, [x0, #0x8]
10079a698:     	ldr	x8, [x8, #0x30]
10079a69c:     	blr	x8
10079a6a0:     	cbnz	x24, 0x10079a3dc <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x480>
10079a6a4:     	ldr	q0, [x20, #0x60]
10079a6a8:     	stur	q0, [x29, #-0xa0]
10079a6ac:     	ldr	x8, [x20, #0x70]
10079a6b0:     	stur	x8, [x29, #-0x90]
10079a6b4:     	stp	xzr, xzr, [x20, #0x68]
10079a6b8:     	str	xzr, [x20, #0x60]
10079a6bc:     	ldur	q0, [x29, #-0xa0]
10079a6c0:     	str	q0, [sp, #0xa0]
10079a6c4:     	ldur	x8, [x29, #-0x90]
10079a6c8:     	str	x8, [sp, #0xb0]
10079a6cc:     	stp	xzr, xzr, [x29, #-0x98]
10079a6d0:     	stur	xzr, [x29, #-0xa0]
10079a6d4:     	ldr	x27, [x20, #0x140]
10079a6d8:     	cbz	x27, 0x10079a6e8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x78c>
10079a6dc:     	ldr	x8, [x27]
10079a6e0:     	add	x8, x8, #0x1
10079a6e4:     	str	x8, [x27]
10079a6e8:     	ldr	x24, [sp, #0xb0]
10079a6ec:     	mov	x0, x22
10079a6f0:     	mov	w1, #0x1c               ; =28
10079a6f4:     	bl	0x102443930 <_MAKE_TRACEBACK>
10079a6f8:     	cbz	x24, 0x10079a724 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x7c8>
10079a6fc:     	str	x24, [x0, #0x10]
10079a700:     	ldr	x8, [x24]
10079a704:     	cbnz	x8, 0x10079a724 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x7c8>
10079a708:     	ldr	x8, [x24, #0x8]
10079a70c:     	ldr	x8, [x8, #0x30]
10079a710:     	mov	x25, x0
10079a714:     	mov	x0, x24
10079a718:     	blr	x8
10079a71c:     	mov	x0, x25
10079a720:     	ldr	x25, [sp, #0x38]
10079a724:     	str	x0, [sp, #0xb0]
10079a728:     	add	x1, sp, #0xa0
10079a72c:     	mov	x0, x20
10079a730:     	bl	0x10079b32c <_PUBLISH_CURRENT_EXCEPTION>
10079a734:     	ldr	x8, [x20, #0x140]
10079a738:     	ldr	x1, [x8, #0x8]
10079a73c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079a740:     	ldr	x8, [x8, #0xc0]
10079a744:     	ldr	x2, [x8]
10079a748:     	mov	x0, x20
10079a74c:     	bl	0x10079b46c <_EXCEPTION_MATCH_BOOL>
10079a750:     	mov	x24, x0
10079a754:     	cbz	w0, 0x10079a800 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x8a4>
10079a758:     	str	x27, [sp, #0x38]
10079a75c:     	ldr	x8, [x20, #0x140]
10079a760:     	ldr	x9, [x8, #0x8]
10079a764:     	ldr	x10, [x8, #0x28]
10079a768:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079a76c:     	ldr	x11, [x11, #0x388]
10079a770:     	cmp	x10, #0x0
10079a774:     	csel	x10, x11, x10, eq
10079a778:     	mov	w11, #0x1b              ; =27
10079a77c:     	str	w11, [x22, #0x28]
10079a780:     	stp	x9, x8, [x29, #-0x80]
10079a784:     	stur	x10, [x29, #-0x70]
10079a788:     	sub	x2, x29, #0x80
10079a78c:     	mov	x0, x20
10079a790:     	mov	x1, x25
10079a794:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10079a798:     	cbz	x0, 0x10079a820 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x8c4>
10079a79c:     	mov	x27, x0
10079a7a0:     	str	w24, [sp, #0x30]
10079a7a4:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079a7a8:     	mov	x24, x0
10079a7ac:     	ldr	x8, [x27]
10079a7b0:     	subs	x8, x8, #0x1
10079a7b4:     	str	x8, [x27]
10079a7b8:     	b.ne	0x10079a7cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x870>
10079a7bc:     	ldr	x8, [x27, #0x8]
10079a7c0:     	ldr	x8, [x8, #0x30]
10079a7c4:     	mov	x0, x27
10079a7c8:     	blr	x8
10079a7cc:     	ldr	x27, [sp, #0x38]
10079a7d0:     	cbz	w24, 0x10079a844 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x8e8>
10079a7d4:     	cmn	w24, #0x1
10079a7d8:     	b.ne	0x10079a948 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x9ec>
10079a7dc:     	ldr	q0, [x20, #0x60]
10079a7e0:     	stur	q0, [x29, #-0xa0]
10079a7e4:     	ldr	x8, [x20, #0x70]
10079a7e8:     	stur	x8, [x29, #-0x90]
10079a7ec:     	stp	xzr, xzr, [x20, #0x68]
10079a7f0:     	str	xzr, [x20, #0x60]
10079a7f4:     	mov	w1, #0x1b               ; =27
10079a7f8:     	ldr	w24, [sp, #0x30]
10079a7fc:     	b	0x10079a878 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x91c>
10079a800:     	sub	x1, x29, #0xa0
10079a804:     	mov	x0, x20
10079a808:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10079a80c:     	tbz	w0, #0x0, 0x10079b1f0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1294>
10079a810:     	mov	w1, #0x0                ; =0
10079a814:     	ldur	x8, [x29, #-0x90]
10079a818:     	cbnz	x8, 0x10079a864 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x908>
10079a81c:     	b	0x10079a878 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x91c>
10079a820:     	ldr	q0, [x20, #0x60]
10079a824:     	stur	q0, [x29, #-0xa0]
10079a828:     	ldr	x8, [x20, #0x70]
10079a82c:     	stur	x8, [x29, #-0x90]
10079a830:     	stp	xzr, xzr, [x20, #0x68]
10079a834:     	str	xzr, [x20, #0x60]
10079a838:     	mov	w1, #0x1b               ; =27
10079a83c:     	ldr	x27, [sp, #0x38]
10079a840:     	b	0x10079a878 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x91c>
10079a844:     	sub	x1, x29, #0xa0
10079a848:     	mov	x0, x20
10079a84c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10079a850:     	tbz	w0, #0x0, 0x10079b200 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x12a4>
10079a854:     	mov	w1, #0x0                ; =0
10079a858:     	ldr	w24, [sp, #0x30]
10079a85c:     	ldur	x8, [x29, #-0x90]
10079a860:     	cbz	x8, 0x10079a878 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x91c>
10079a864:     	ldr	x9, [x8, #0x18]
10079a868:     	cmp	x9, x22
10079a86c:     	b.ne	0x10079a878 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x91c>
10079a870:     	ldr	w8, [x8, #0x24]
10079a874:     	str	w8, [x22, #0x28]
10079a878:     	ldur	q0, [x29, #-0xa0]
10079a87c:     	stur	q0, [x29, #-0x80]
10079a880:     	ldur	x8, [x29, #-0x90]
10079a884:     	stur	x8, [x29, #-0x70]
10079a888:     	stp	xzr, xzr, [x29, #-0x98]
10079a88c:     	stur	xzr, [x29, #-0xa0]
10079a890:     	ldr	x0, [x20, #0x140]
10079a894:     	str	x27, [x20, #0x140]
10079a898:     	cbz	x0, 0x10079a8c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x96c>
10079a89c:     	ldr	x8, [x0]
10079a8a0:     	subs	x8, x8, #0x1
10079a8a4:     	str	x8, [x0]
10079a8a8:     	b.ne	0x10079a8c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x96c>
10079a8ac:     	ldr	x8, [x0, #0x8]
10079a8b0:     	ldr	x8, [x8, #0x30]
10079a8b4:     	mov	x27, x24
10079a8b8:     	mov	x24, x1
10079a8bc:     	blr	x8
10079a8c0:     	mov	x1, x24
10079a8c4:     	mov	x24, x27
10079a8c8:     	ldur	q0, [x29, #-0x80]
10079a8cc:     	str	q0, [sp, #0x80]
10079a8d0:     	ldur	x8, [x29, #-0x70]
10079a8d4:     	str	x8, [sp, #0x90]
10079a8d8:     	stp	xzr, xzr, [x29, #-0x98]
10079a8dc:     	stur	xzr, [x29, #-0xa0]
10079a8e0:     	cbz	w24, 0x10079a8fc <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x9a0>
10079a8e4:     	mov	x24, #0x0               ; =0
10079a8e8:     	ldur	q0, [x29, #-0x80]
10079a8ec:     	stur	q0, [x29, #-0xa0]
10079a8f0:     	ldur	x8, [x29, #-0x70]
10079a8f4:     	stur	x8, [x29, #-0x90]
10079a8f8:     	b	0x10079aa7c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xb20>
10079a8fc:     	mov	x24, x1
10079a900:     	mov	w8, #0x1b               ; =27
10079a904:     	str	w8, [x22, #0x28]
10079a908:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079a90c:     	ldr	x2, [x8, #0x428]
10079a910:     	mov	x0, x20
10079a914:     	mov	x1, x25
10079a918:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10079a91c:     	cbz	x0, 0x10079aa38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xadc>
10079a920:     	ldr	x8, [x0]
10079a924:     	subs	x8, x8, #0x1
10079a928:     	str	x8, [x0]
10079a92c:     	mov	x1, x24
10079a930:     	b.ne	0x10079a8e4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x988>
10079a934:     	ldr	x8, [x0, #0x8]
10079a938:     	ldr	x8, [x8, #0x30]
10079a93c:     	blr	x8
10079a940:     	mov	x1, x24
10079a944:     	b	0x10079a8e4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x988>
10079a948:     	ldr	x0, [x20, #0x140]
10079a94c:     	str	x27, [x20, #0x140]
10079a950:     	cbz	x0, 0x10079a970 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xa14>
10079a954:     	ldr	x8, [x0]
10079a958:     	subs	x8, x8, #0x1
10079a95c:     	str	x8, [x0]
10079a960:     	b.ne	0x10079a970 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xa14>
10079a964:     	ldr	x8, [x0, #0x8]
10079a968:     	ldr	x8, [x8, #0x30]
10079a96c:     	blr	x8
10079a970:     	mov	x24, #0x0               ; =0
10079a974:     	ldr	x8, [x26]
10079a978:     	subs	x8, x8, #0x1
10079a97c:     	str	x8, [x26]
10079a980:     	b.ne	0x10079a41c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x4c0>
10079a984:     	ldr	x8, [x26, #0x8]
10079a988:     	ldr	x8, [x8, #0x30]
10079a98c:     	mov	x0, x26
10079a990:     	blr	x8
10079a994:     	ldr	x8, [x23]
10079a998:     	subs	x8, x8, #0x1
10079a99c:     	str	x8, [x23]
10079a9a0:     	b.ne	0x10079a42c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x4d0>
10079a9a4:     	ldr	x8, [x23, #0x8]
10079a9a8:     	ldr	x8, [x8, #0x30]
10079a9ac:     	mov	x0, x23
10079a9b0:     	blr	x8
10079a9b4:     	ldr	x8, [x25]
10079a9b8:     	subs	x8, x8, #0x1
10079a9bc:     	str	x8, [x25]
10079a9c0:     	b.ne	0x10079a43c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x4e0>
10079a9c4:     	ldr	x8, [x25, #0x8]
10079a9c8:     	ldr	x8, [x8, #0x30]
10079a9cc:     	mov	x0, x25
10079a9d0:     	blr	x8
10079a9d4:     	cbnz	x24, 0x10079a440 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x4e4>
10079a9d8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079a9dc:     	ldr	x2, [x8, #0x430]
10079a9e0:     	sub	x1, x29, #0xa0
10079a9e4:     	mov	x0, x20
10079a9e8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10079a9ec:     	ldur	x8, [x29, #-0xa0]
10079a9f0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079a9f4:     	ldr	x9, [x9, #0x388]
10079a9f8:     	cmp	x8, x9
10079a9fc:     	b.eq	0x10079aa1c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xac0>
10079aa00:     	cbz	x8, 0x10079aa1c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xac0>
10079aa04:     	sub	x8, x29, #0xa0
10079aa08:     	sub	x1, x29, #0xa0
10079aa0c:     	orr	x2, x8, #0x8
10079aa10:     	add	x3, x8, #0x10
10079aa14:     	mov	x0, x20
10079aa18:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10079aa1c:     	ldur	x1, [x29, #-0x98]
10079aa20:     	ldr	x0, [x20, #0x140]
10079aa24:     	bl	0x10079b628 <_CHAIN_EXCEPTION>
10079aa28:     	mov	x25, #0x0               ; =0
10079aa2c:     	mov	x24, #0x0               ; =0
10079aa30:     	mov	w1, #0x1d               ; =29
10079aa34:     	b	0x10079ab38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xbdc>
10079aa38:     	ldr	q0, [x20, #0x60]
10079aa3c:     	stur	q0, [x29, #-0xa0]
10079aa40:     	ldr	x8, [x20, #0x70]
10079aa44:     	stur	x8, [x29, #-0x90]
10079aa48:     	stp	xzr, xzr, [x20, #0x68]
10079aa4c:     	str	xzr, [x20, #0x60]
10079aa50:     	add	x0, sp, #0x80
10079aa54:     	bl	0x10079b590 <_RELEASE_ERROR_OCCURRED_STATE>
10079aa58:     	mov	x24, #0x0               ; =0
10079aa5c:     	b	0x10079aa78 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xb1c>
10079aa60:     	ldr	q0, [x20, #0x60]
10079aa64:     	stur	q0, [x29, #-0xa0]
10079aa68:     	ldr	x8, [x20, #0x70]
10079aa6c:     	stur	x8, [x29, #-0x90]
10079aa70:     	stp	xzr, xzr, [x20, #0x68]
10079aa74:     	str	xzr, [x20, #0x60]
10079aa78:     	mov	w1, #0x1b               ; =27
10079aa7c:     	mov	x27, x23
10079aa80:     	ldur	q0, [x29, #-0xa0]
10079aa84:     	str	q0, [sp, #0x60]
10079aa88:     	ldur	x8, [x29, #-0x90]
10079aa8c:     	str	x8, [sp, #0x70]
10079aa90:     	stp	xzr, xzr, [x29, #-0x98]
10079aa94:     	stur	xzr, [x29, #-0xa0]
10079aa98:     	ldr	x8, [x26]
10079aa9c:     	subs	x8, x8, #0x1
10079aaa0:     	str	x8, [x26]
10079aaa4:     	b.ne	0x10079aac8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xb6c>
10079aaa8:     	ldr	x8, [x26, #0x8]
10079aaac:     	ldr	x8, [x8, #0x30]
10079aab0:     	mov	x0, x26
10079aab4:     	mov	x26, x25
10079aab8:     	mov	x25, x1
10079aabc:     	blr	x8
10079aac0:     	mov	x1, x25
10079aac4:     	mov	x25, x26
10079aac8:     	cbz	x23, 0x10079aaf4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xb98>
10079aacc:     	ldr	x8, [x23]
10079aad0:     	subs	x8, x8, #0x1
10079aad4:     	str	x8, [x23]
10079aad8:     	b.ne	0x10079aaf4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xb98>
10079aadc:     	ldr	x8, [x23, #0x8]
10079aae0:     	ldr	x8, [x8, #0x30]
10079aae4:     	mov	x0, x23
10079aae8:     	mov	x23, x1
10079aaec:     	blr	x8
10079aaf0:     	mov	x1, x23
10079aaf4:     	cbz	x25, 0x10079ab20 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xbc4>
10079aaf8:     	ldr	x8, [x25]
10079aafc:     	subs	x8, x8, #0x1
10079ab00:     	str	x8, [x25]
10079ab04:     	b.ne	0x10079ab20 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xbc4>
10079ab08:     	ldr	x8, [x25, #0x8]
10079ab0c:     	ldr	x8, [x8, #0x30]
10079ab10:     	mov	x0, x25
10079ab14:     	mov	x23, x1
10079ab18:     	blr	x8
10079ab1c:     	mov	x1, x23
10079ab20:     	mov	x25, #0x0               ; =0
10079ab24:     	ldr	q0, [sp, #0x60]
10079ab28:     	stur	q0, [x29, #-0xa0]
10079ab2c:     	ldr	x8, [sp, #0x70]
10079ab30:     	stur	x8, [x29, #-0x90]
10079ab34:     	mov	x23, x27
10079ab38:     	ldur	x26, [x29, #-0x90]
10079ab3c:     	cbz	x26, 0x10079ab70 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xc14>
10079ab40:     	ldr	x8, [x26, #0x18]
10079ab44:     	cmp	x8, x22
10079ab48:     	b.eq	0x10079abac <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xc50>
10079ab4c:     	mov	x0, x22
10079ab50:     	bl	0x102443930 <_MAKE_TRACEBACK>
10079ab54:     	str	x26, [x0, #0x10]
10079ab58:     	ldr	x8, [x26]
10079ab5c:     	add	x8, x8, #0x1
10079ab60:     	str	x8, [x26]
10079ab64:     	ldur	x8, [x29, #-0x90]
10079ab68:     	cbnz	x8, 0x10079ab80 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xc24>
10079ab6c:     	b	0x10079aba8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xc4c>
10079ab70:     	mov	x0, x22
10079ab74:     	bl	0x102443930 <_MAKE_TRACEBACK>
10079ab78:     	ldur	x8, [x29, #-0x90]
10079ab7c:     	cbz	x8, 0x10079aba8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xc4c>
10079ab80:     	ldr	x9, [x8]
10079ab84:     	subs	x9, x9, #0x1
10079ab88:     	str	x9, [x8]
10079ab8c:     	b.ne	0x10079aba8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xc4c>
10079ab90:     	ldr	x9, [x8, #0x8]
10079ab94:     	ldr	x9, [x9, #0x30]
10079ab98:     	mov	x26, x0
10079ab9c:     	mov	x0, x8
10079aba0:     	blr	x9
10079aba4:     	mov	x0, x26
10079aba8:     	stur	x0, [x29, #-0x90]
10079abac:     	stp	x24, x25, [sp, #0x18]
10079abb0:     	stp	x21, x23, [sp, #0x8]
10079abb4:     	str	x19, [sp]
10079abb8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10079abbc:     	add	x1, x1, #0xbcc
10079abc0:     	mov	x0, x22
10079abc4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10079abc8:     	ldr	x0, [x28, #0x398]
10079abcc:     	cmp	x22, x0
10079abd0:     	b.ne	0x10079abf4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xc98>
10079abd4:     	ldr	x8, [x0]
10079abd8:     	subs	x8, x8, #0x1
10079abdc:     	str	x8, [x0]
10079abe0:     	b.ne	0x10079abf0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xc94>
10079abe4:     	ldr	x8, [x0, #0x8]
10079abe8:     	ldr	x8, [x8, #0x30]
10079abec:     	blr	x8
10079abf0:     	str	xzr, [x28, #0x398]
10079abf4:     	ldr	x8, [x20, #0x38]
10079abf8:     	ldr	x9, [x8, #0x8]
10079abfc:     	ldp	x22, x9, [x9, #0x28]
10079ac00:     	str	x9, [x8, #0x8]
10079ac04:     	mov	w8, #-0x1               ; =-1
10079ac08:     	str	w8, [x22, #0x40]
10079ac0c:     	ldr	x0, [x22, #0x10]
10079ac10:     	cbz	x0, 0x10079ac28 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xccc>
10079ac14:     	str	xzr, [x22, #0x10]
10079ac18:     	ldr	x8, [x0]
10079ac1c:     	subs	x8, x8, #0x1
10079ac20:     	str	x8, [x0]
10079ac24:     	b.eq	0x10079ade4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xe88>
10079ac28:     	ldr	x8, [x22]
10079ac2c:     	subs	x8, x8, #0x1
10079ac30:     	str	x8, [x22]
10079ac34:     	b.ne	0x10079ac48 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xcec>
10079ac38:     	ldr	x8, [x22, #0x8]
10079ac3c:     	ldr	x8, [x8, #0x30]
10079ac40:     	mov	x0, x22
10079ac44:     	blr	x8
10079ac48:     	str	xzr, [x22, #0x88]
10079ac4c:     	ldur	q0, [x29, #-0xa0]
10079ac50:     	str	q0, [sp, #0x40]
10079ac54:     	ldur	x8, [x29, #-0x90]
10079ac58:     	str	x8, [sp, #0x50]
10079ac5c:     	stp	xzr, xzr, [x29, #-0xa0]
10079ac60:     	stur	xzr, [x29, #-0x90]
10079ac64:     	cbz	x21, 0x10079ac88 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xd2c>
10079ac68:     	ldr	x8, [x21]
10079ac6c:     	subs	x8, x8, #0x1
10079ac70:     	str	x8, [x21]
10079ac74:     	b.ne	0x10079ac88 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xd2c>
10079ac78:     	ldr	x8, [x21, #0x8]
10079ac7c:     	ldr	x8, [x8, #0x30]
10079ac80:     	mov	x0, x21
10079ac84:     	blr	x8
10079ac88:     	cbz	x23, 0x10079acac <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xd50>
10079ac8c:     	ldr	x8, [x23]
10079ac90:     	subs	x8, x8, #0x1
10079ac94:     	str	x8, [x23]
10079ac98:     	b.ne	0x10079acac <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xd50>
10079ac9c:     	ldr	x8, [x23, #0x8]
10079aca0:     	ldr	x8, [x8, #0x30]
10079aca4:     	mov	x0, x23
10079aca8:     	blr	x8
10079acac:     	cbz	x24, 0x10079acd0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xd74>
10079acb0:     	ldr	x8, [x24]
10079acb4:     	subs	x8, x8, #0x1
10079acb8:     	str	x8, [x24]
10079acbc:     	b.ne	0x10079acd0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xd74>
10079acc0:     	ldr	x8, [x24, #0x8]
10079acc4:     	ldr	x8, [x8, #0x30]
10079acc8:     	mov	x0, x24
10079accc:     	blr	x8
10079acd0:     	cbz	x25, 0x10079acf4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xd98>
10079acd4:     	ldr	x8, [x25]
10079acd8:     	subs	x8, x8, #0x1
10079acdc:     	str	x8, [x25]
10079ace0:     	b.ne	0x10079acf4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xd98>
10079ace4:     	ldr	x8, [x25, #0x8]
10079ace8:     	ldr	x8, [x8, #0x30]
10079acec:     	mov	x0, x25
10079acf0:     	blr	x8
10079acf4:     	ldr	q0, [sp, #0x40]
10079acf8:     	stur	q0, [x29, #-0xa0]
10079acfc:     	ldr	x8, [sp, #0x50]
10079ad00:     	stur	x8, [x29, #-0x90]
10079ad04:     	ldr	x8, [x19]
10079ad08:     	subs	x8, x8, #0x1
10079ad0c:     	str	x8, [x19]
10079ad10:     	b.ne	0x10079ad24 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xdc8>
10079ad14:     	ldr	x8, [x19, #0x8]
10079ad18:     	ldr	x8, [x8, #0x30]
10079ad1c:     	mov	x0, x19
10079ad20:     	blr	x8
10079ad24:     	ldur	x8, [x29, #-0x90]
10079ad28:     	ldp	x0, x21, [x20, #0x60]
10079ad2c:     	ldr	x19, [x20, #0x70]
10079ad30:     	ldur	q0, [x29, #-0xa0]
10079ad34:     	str	q0, [x20, #0x60]
10079ad38:     	str	x8, [x20, #0x70]
10079ad3c:     	cbz	x0, 0x10079ad5c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xe00>
10079ad40:     	ldr	x8, [x0]
10079ad44:     	subs	x8, x8, #0x1
10079ad48:     	str	x8, [x0]
10079ad4c:     	b.ne	0x10079ad5c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xe00>
10079ad50:     	ldr	x8, [x0, #0x8]
10079ad54:     	ldr	x8, [x8, #0x30]
10079ad58:     	blr	x8
10079ad5c:     	cbz	x21, 0x10079ad80 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xe24>
10079ad60:     	ldr	x8, [x21]
10079ad64:     	subs	x8, x8, #0x1
10079ad68:     	str	x8, [x21]
10079ad6c:     	b.ne	0x10079ad80 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xe24>
10079ad70:     	ldr	x8, [x21, #0x8]
10079ad74:     	ldr	x8, [x8, #0x30]
10079ad78:     	mov	x0, x21
10079ad7c:     	blr	x8
10079ad80:     	mov	x26, #0x0               ; =0
10079ad84:     	cbz	x19, 0x10079ada8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xe4c>
10079ad88:     	ldr	x8, [x19]
10079ad8c:     	subs	x8, x8, #0x1
10079ad90:     	str	x8, [x19]
10079ad94:     	b.ne	0x10079ada8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xe4c>
10079ad98:     	ldr	x8, [x19, #0x8]
10079ad9c:     	ldr	x8, [x8, #0x30]
10079ada0:     	mov	x0, x19
10079ada4:     	blr	x8
10079ada8:     	ldur	x8, [x29, #-0x60]
10079adac:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079adb0:     	ldr	x9, [x9, #0x10]
10079adb4:     	ldr	x9, [x9]
10079adb8:     	cmp	x9, x8
10079adbc:     	b.ne	0x10079b214 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x12b8>
10079adc0:     	mov	x0, x26
10079adc4:     	ldp	x29, x30, [sp, #0x160]
10079adc8:     	ldp	x20, x19, [sp, #0x150]
10079adcc:     	ldp	x22, x21, [sp, #0x140]
10079add0:     	ldp	x24, x23, [sp, #0x130]
10079add4:     	ldp	x26, x25, [sp, #0x120]
10079add8:     	ldp	x28, x27, [sp, #0x110]
10079addc:     	add	sp, sp, #0x170
10079ade0:     	ret
10079ade4:     	ldr	x8, [x0, #0x8]
10079ade8:     	ldr	x8, [x8, #0x30]
10079adec:     	blr	x8
10079adf0:     	ldr	x8, [x22]
10079adf4:     	subs	x8, x8, #0x1
10079adf8:     	str	x8, [x22]
10079adfc:     	b.ne	0x10079ac48 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xcec>
10079ae00:     	b	0x10079ac38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xcdc>
10079ae04:     	ldr	x8, [x0, #0x8]
10079ae08:     	ldr	x8, [x8, #0x30]
10079ae0c:     	blr	x8
10079ae10:     	ldr	x8, [x26]
10079ae14:     	subs	x8, x8, #0x1
10079ae18:     	str	x8, [x26]
10079ae1c:     	b.ne	0x10079a41c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x4c0>
10079ae20:     	b	0x10079a984 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xa28>
10079ae24:     	ldr	q0, [x20, #0x60]
10079ae28:     	stur	q0, [x29, #-0xa0]
10079ae2c:     	ldr	x8, [x20, #0x70]
10079ae30:     	stur	x8, [x29, #-0x90]
10079ae34:     	stp	xzr, xzr, [x20, #0x68]
10079ae38:     	str	xzr, [x20, #0x60]
10079ae3c:     	ldr	x8, [x25]
10079ae40:     	subs	x8, x8, #0x1
10079ae44:     	str	x8, [x25]
10079ae48:     	b.ne	0x10079ae5c <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xf00>
10079ae4c:     	ldr	x8, [x25, #0x8]
10079ae50:     	ldr	x8, [x8, #0x30]
10079ae54:     	mov	x0, x25
10079ae58:     	blr	x8
10079ae5c:     	mov	x25, #0x0               ; =0
10079ae60:     	mov	w1, #0x1d               ; =29
10079ae64:     	b	0x10079ab38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xbdc>
10079ae68:     	ldr	x8, [x25, #0x8]
10079ae6c:     	ldr	x8, [x8, #0x30]
10079ae70:     	mov	x0, x25
10079ae74:     	blr	x8
10079ae78:     	ldr	x8, [x26]
10079ae7c:     	subs	x8, x8, #0x1
10079ae80:     	str	x8, [x26]
10079ae84:     	b.ne	0x10079a4a0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x544>
10079ae88:     	ldr	x8, [x26, #0x8]
10079ae8c:     	ldr	x8, [x8, #0x30]
10079ae90:     	mov	x0, x26
10079ae94:     	blr	x8
10079ae98:     	cmp	w27, #0x1
10079ae9c:     	b.ne	0x10079a4a8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x54c>
10079aea0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079aea4:     	ldr	x2, [x8, #0x438]
10079aea8:     	mov	w8, #0x1e               ; =30
10079aeac:     	str	w8, [x22, #0x28]
10079aeb0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079aeb4:     	ldr	x8, [x8, #0x1e8]
10079aeb8:     	ldr	x1, [x8]
10079aebc:     	mov	x0, x20
10079aec0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079aec4:     	stur	x0, [x29, #-0xa0]
10079aec8:     	sub	x1, x29, #0xa0
10079aecc:     	mov	x0, x20
10079aed0:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10079aed4:     	mov	w1, #0x1e               ; =30
10079aed8:     	mov	x25, #0x0               ; =0
10079aedc:     	b	0x10079ab38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xbdc>
10079aee0:     	bl	0x10079b6f8 <_module_var_accessor_backend$services$canvas_shortcuts_route_service$json>
10079aee4:     	cbz	x0, 0x10079b218 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x12bc>
10079aee8:     	mov	x1, x0
10079aeec:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079aef0:     	ldr	x2, [x8, #0x448]
10079aef4:     	mov	x0, x20
10079aef8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079aefc:     	cbz	x0, 0x10079afec <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1090>
10079af00:     	mov	x26, x0
10079af04:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079af08:     	ldr	x2, [x8, #0x450]
10079af0c:     	mov	x0, x20
10079af10:     	mov	x1, x24
10079af14:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079af18:     	cbz	x0, 0x10079afa8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x104c>
10079af1c:     	mov	x25, x0
10079af20:     	mov	w8, #0x1f               ; =31
10079af24:     	str	w8, [x22, #0x28]
10079af28:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079af2c:     	ldr	x2, [x8, #0x458]
10079af30:     	mov	x0, x20
10079af34:     	mov	x1, x25
10079af38:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079af3c:     	mov	x27, x0
10079af40:     	ldr	x8, [x25]
10079af44:     	subs	x8, x8, #0x1
10079af48:     	str	x8, [x25]
10079af4c:     	b.ne	0x10079af60 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1004>
10079af50:     	ldr	x8, [x25, #0x8]
10079af54:     	ldr	x8, [x8, #0x30]
10079af58:     	mov	x0, x25
10079af5c:     	blr	x8
10079af60:     	cbz	x27, 0x10079afa8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x104c>
10079af64:     	mov	w8, #0x1f               ; =31
10079af68:     	str	w8, [x22, #0x28]
10079af6c:     	mov	x0, x20
10079af70:     	mov	x1, x26
10079af74:     	mov	x2, x27
10079af78:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079af7c:     	mov	x25, x0
10079af80:     	ldr	x8, [x26]
10079af84:     	subs	x8, x8, #0x1
10079af88:     	str	x8, [x26]
10079af8c:     	b.eq	0x10079b010 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x10b4>
10079af90:     	ldr	x8, [x27]
10079af94:     	subs	x8, x8, #0x1
10079af98:     	str	x8, [x27]
10079af9c:     	b.eq	0x10079b030 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x10d4>
10079afa0:     	cbnz	x25, 0x10079b044 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x10e8>
10079afa4:     	b	0x10079aff0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1094>
10079afa8:     	ldr	q0, [x20, #0x60]
10079afac:     	stur	q0, [x29, #-0xa0]
10079afb0:     	ldr	x8, [x20, #0x70]
10079afb4:     	stur	x8, [x29, #-0x90]
10079afb8:     	stp	xzr, xzr, [x20, #0x68]
10079afbc:     	str	xzr, [x20, #0x60]
10079afc0:     	ldr	x8, [x26]
10079afc4:     	subs	x8, x8, #0x1
10079afc8:     	str	x8, [x26]
10079afcc:     	b.ne	0x10079afe0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1084>
10079afd0:     	ldr	x8, [x26, #0x8]
10079afd4:     	ldr	x8, [x8, #0x30]
10079afd8:     	mov	x0, x26
10079afdc:     	blr	x8
10079afe0:     	mov	x25, #0x0               ; =0
10079afe4:     	mov	w1, #0x1f               ; =31
10079afe8:     	b	0x10079ab38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xbdc>
10079afec:     	mov	x25, #0x0               ; =0
10079aff0:     	ldr	q0, [x20, #0x60]
10079aff4:     	stur	q0, [x29, #-0xa0]
10079aff8:     	ldr	x8, [x20, #0x70]
10079affc:     	stur	x8, [x29, #-0x90]
10079b000:     	stp	xzr, xzr, [x20, #0x68]
10079b004:     	str	xzr, [x20, #0x60]
10079b008:     	mov	w1, #0x1f               ; =31
10079b00c:     	b	0x10079ab38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xbdc>
10079b010:     	ldr	x8, [x26, #0x8]
10079b014:     	ldr	x8, [x8, #0x30]
10079b018:     	mov	x0, x26
10079b01c:     	blr	x8
10079b020:     	ldr	x8, [x27]
10079b024:     	subs	x8, x8, #0x1
10079b028:     	str	x8, [x27]
10079b02c:     	b.ne	0x10079afa0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1044>
10079b030:     	ldr	x8, [x27, #0x8]
10079b034:     	ldr	x8, [x8, #0x30]
10079b038:     	mov	x0, x27
10079b03c:     	blr	x8
10079b040:     	cbz	x25, 0x10079aff0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1094>
10079b044:     	mov	w8, #0x20               ; =32
10079b048:     	str	w8, [x22, #0x28]
10079b04c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079b050:     	ldr	x2, [x8, #0x460]
10079b054:     	mov	x0, x20
10079b058:     	mov	x1, x19
10079b05c:     	mov	x3, x25
10079b060:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10079b064:     	cbz	x0, 0x10079b1d0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1274>
10079b068:     	ldr	x8, [x0]
10079b06c:     	subs	x8, x8, #0x1
10079b070:     	str	x8, [x0]
10079b074:     	b.ne	0x10079b084 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1128>
10079b078:     	ldr	x8, [x0, #0x8]
10079b07c:     	ldr	x8, [x8, #0x30]
10079b080:     	blr	x8
10079b084:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079b088:     	add	x8, x8, #0x468
10079b08c:     	ldr	x27, [x8]
10079b090:     	mov	w0, #0x2                ; =2
10079b094:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10079b098:     	mov	x26, x0
10079b09c:     	mov	x1, x27
10079b0a0:     	mov	x2, x25
10079b0a4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10079b0a8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079b0ac:     	add	x8, x8, #0x468
10079b0b0:     	ldr	x8, [x8, #0x8]
10079b0b4:     	str	x8, [sp, #0x30]
10079b0b8:     	bl	0x10079b81c <_module_var_accessor_backend$services$canvas_shortcuts_route_service$hashlib>
10079b0bc:     	cbz	x0, 0x10079b230 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x12d4>
10079b0c0:     	mov	x1, x0
10079b0c4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079b0c8:     	ldr	x2, [x8, #0x480]
10079b0cc:     	mov	x0, x20
10079b0d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079b0d4:     	cbz	x0, 0x10079b1a0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1244>
10079b0d8:     	mov	x27, x0
10079b0dc:     	mov	w8, #0x21               ; =33
10079b0e0:     	str	w8, [x22, #0x28]
10079b0e4:     	mov	x0, x20
10079b0e8:     	mov	x1, x27
10079b0ec:     	mov	x2, x24
10079b0f0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079b0f4:     	str	x0, [sp, #0x38]
10079b0f8:     	ldr	x8, [x27]
10079b0fc:     	subs	x8, x8, #0x1
10079b100:     	str	x8, [x27]
10079b104:     	b.ne	0x10079b118 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x11bc>
10079b108:     	ldr	x8, [x27, #0x8]
10079b10c:     	ldr	x8, [x8, #0x30]
10079b110:     	mov	x0, x27
10079b114:     	blr	x8
10079b118:     	ldr	x8, [sp, #0x38]
10079b11c:     	cbz	x8, 0x10079b1a0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1244>
10079b120:     	mov	w8, #0x21               ; =33
10079b124:     	str	w8, [x22, #0x28]
10079b128:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079b12c:     	ldr	x2, [x8, #0x488]
10079b130:     	mov	x0, x20
10079b134:     	ldr	x27, [sp, #0x38]
10079b138:     	mov	x1, x27
10079b13c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10079b140:     	str	x0, [sp, #0x28]
10079b144:     	ldr	x8, [x27]
10079b148:     	subs	x8, x8, #0x1
10079b14c:     	str	x8, [x27]
10079b150:     	b.ne	0x10079b164 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1208>
10079b154:     	ldr	x0, [sp, #0x38]
10079b158:     	ldr	x8, [x0, #0x8]
10079b15c:     	ldr	x8, [x8, #0x30]
10079b160:     	blr	x8
10079b164:     	ldr	x8, [sp, #0x28]
10079b168:     	cbz	x8, 0x10079b1a0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1244>
10079b16c:     	mov	x0, x26
10079b170:     	ldp	x22, x1, [sp, #0x28]
10079b174:     	mov	x2, x22
10079b178:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10079b17c:     	ldr	x8, [x22]
10079b180:     	subs	x8, x8, #0x1
10079b184:     	str	x8, [x22]
10079b188:     	b.ne	0x10079a208 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x2ac>
10079b18c:     	ldr	x0, [sp, #0x28]
10079b190:     	ldr	x8, [x0, #0x8]
10079b194:     	ldr	x8, [x8, #0x30]
10079b198:     	blr	x8
10079b19c:     	b	0x10079a208 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x2ac>
10079b1a0:     	ldr	q0, [x20, #0x60]
10079b1a4:     	stur	q0, [x29, #-0xa0]
10079b1a8:     	ldr	x8, [x20, #0x70]
10079b1ac:     	stur	x8, [x29, #-0x90]
10079b1b0:     	stp	xzr, xzr, [x20, #0x68]
10079b1b4:     	str	xzr, [x20, #0x60]
10079b1b8:     	ldr	x8, [x26]
10079b1bc:     	subs	x8, x8, #0x1
10079b1c0:     	str	x8, [x26]
10079b1c4:     	b.eq	0x10079b254 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x12f8>
10079b1c8:     	mov	w1, #0x21               ; =33
10079b1cc:     	b	0x10079ab38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xbdc>
10079b1d0:     	ldr	q0, [x20, #0x60]
10079b1d4:     	stur	q0, [x29, #-0xa0]
10079b1d8:     	ldr	x8, [x20, #0x70]
10079b1dc:     	stur	x8, [x29, #-0x90]
10079b1e0:     	stp	xzr, xzr, [x20, #0x68]
10079b1e4:     	str	xzr, [x20, #0x60]
10079b1e8:     	mov	w1, #0x20               ; =32
10079b1ec:     	b	0x10079ab38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xbdc>
10079b1f0:     	mov	w1, #0x1b               ; =27
10079b1f4:     	ldur	x8, [x29, #-0x90]
10079b1f8:     	cbnz	x8, 0x10079a864 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x908>
10079b1fc:     	b	0x10079a878 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x91c>
10079b200:     	mov	w1, #0x1b               ; =27
10079b204:     	ldr	w24, [sp, #0x30]
10079b208:     	ldur	x8, [x29, #-0x90]
10079b20c:     	cbnz	x8, 0x10079a864 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x908>
10079b210:     	b	0x10079a878 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x91c>
10079b214:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10079b218:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079b21c:     	ldr	x2, [x8, #0x440]
10079b220:     	sub	x1, x29, #0xa0
10079b224:     	mov	x0, x20
10079b228:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10079b22c:     	b	0x10079afe0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x1084>
10079b230:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079b234:     	ldr	x2, [x8, #0x478]
10079b238:     	sub	x1, x29, #0xa0
10079b23c:     	mov	x0, x20
10079b240:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10079b244:     	ldr	x8, [x26]
10079b248:     	subs	x8, x8, #0x1
10079b24c:     	str	x8, [x26]
10079b250:     	b.ne	0x10079b1c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0x126c>
10079b254:     	ldr	x8, [x26, #0x8]
10079b258:     	ldr	x8, [x8, #0x30]
10079b25c:     	mov	x0, x26
10079b260:     	blr	x8
10079b264:     	mov	w1, #0x21               ; =33
10079b268:     	b	0x10079ab38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__3__read+0xbdc>

000000010079ba10 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate>:
10079ba10:     	stp	x28, x27, [sp, #-0x60]!
10079ba14:     	stp	x26, x25, [sp, #0x10]
10079ba18:     	stp	x24, x23, [sp, #0x20]
10079ba1c:     	stp	x22, x21, [sp, #0x30]
10079ba20:     	stp	x20, x19, [sp, #0x40]
10079ba24:     	stp	x29, x30, [sp, #0x50]
10079ba28:     	add	x29, sp, #0x50
10079ba2c:     	sub	sp, sp, #0x1f0
10079ba30:     	mov	x20, x0
10079ba34:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079ba38:     	ldr	x8, [x8, #0x10]
10079ba3c:     	ldr	x8, [x8]
10079ba40:     	stur	x8, [x29, #-0x60]
10079ba44:     	ldr	x19, [x2]
10079ba48:     	stp	xzr, xzr, [x29, #-0xa0]
10079ba4c:     	stur	xzr, [x29, #-0x90]
10079ba50:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079ba54:     	ldr	x21, [x8, #0x3b0]
10079ba58:     	cbz	x21, 0x10079ba98 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x88>
10079ba5c:     	ldr	x8, [x21]
10079ba60:     	cmp	x8, #0x2
10079ba64:     	b.lt	0x10079ba74 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x64>
10079ba68:     	sub	x8, x8, #0x1
10079ba6c:     	str	x8, [x21]
10079ba70:     	b	0x10079ba98 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x88>
10079ba74:     	ldr	x9, [x21, #0x10]
10079ba78:     	cbz	x9, 0x10079bac0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xb0>
10079ba7c:     	subs	x8, x8, #0x1
10079ba80:     	str	x8, [x21]
10079ba84:     	b.ne	0x10079ba98 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x88>
10079ba88:     	ldr	x8, [x21, #0x8]
10079ba8c:     	ldr	x8, [x8, #0x30]
10079ba90:     	mov	x0, x21
10079ba94:     	blr	x8
10079ba98:     	adrp	x22, 0x102602000 <__MergedGlobals.79>
10079ba9c:     	add	x22, x22, #0x380
10079baa0:     	ldr	x1, [x22]
10079baa4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10079baa8:     	ldr	x2, [x8, #0xa70]
10079baac:     	mov	x0, x20
10079bab0:     	mov	w3, #0x80               ; =128
10079bab4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10079bab8:     	mov	x21, x0
10079babc:     	str	x0, [x22, #0x30]
10079bac0:     	ldr	x9, [x20, #0x38]
10079bac4:     	add	x10, x21, #0x58
10079bac8:     	ldr	x8, [x9, #0x8]
10079bacc:     	str	x8, [x21, #0x88]
10079bad0:     	str	x10, [x9, #0x8]
10079bad4:     	cbz	x8, 0x10079bb20 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x110>
10079bad8:     	ldrb	w9, [x8, #0x45]
10079badc:     	cmp	w9, #0x1
10079bae0:     	b.eq	0x10079bb00 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xf0>
10079bae4:     	ldr	x9, [x8, #0x38]
10079bae8:     	ldr	x10, [x8, #0x20]
10079baec:     	ldrsw	x11, [x10, #0xa8]
10079baf0:     	add	x10, x10, x11, lsl #1
10079baf4:     	add	x10, x10, #0xb8
10079baf8:     	cmp	x9, x10
10079bafc:     	b.lo	0x10079bb20 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x110>
10079bb00:     	ldr	x9, [x21, #0x80]
10079bb04:     	cbz	x9, 0x10079bb20 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x110>
10079bb08:     	ldr	x8, [x8, #0x28]
10079bb0c:     	str	x8, [x9, #0x10]
10079bb10:     	cbz	x8, 0x10079bb20 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x110>
10079bb14:     	ldr	x9, [x8]
10079bb18:     	add	x9, x9, #0x1
10079bb1c:     	str	x9, [x8]
10079bb20:     	str	wzr, [x21, #0x40]
10079bb24:     	ldr	x8, [x21]
10079bb28:     	add	x8, x8, #0x1
10079bb2c:     	str	x8, [x21]
10079bb30:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079bb34:     	ldr	x1, [x1, #0x98]
10079bb38:     	mov	x0, x19
10079bb3c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10079bb40:     	stp	x19, x20, [sp, #0x110]
10079bb44:     	cbz	w0, 0x10079bc94 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x284>
10079bb48:     	cmn	w0, #0x1
10079bb4c:     	b.ne	0x10079bb5c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x14c>
10079bb50:     	mov	x9, #0x0                ; =0
10079bb54:     	mov	x23, #0x0               ; =0
10079bb58:     	b	0x10079bd10 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x300>
10079bb5c:     	adrp	x24, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079bb60:     	add	x24, x24, #0xf78
10079bb64:     	ldr	x2, [x24, #0x160]
10079bb68:     	mov	x0, x20
10079bb6c:     	mov	x1, x19
10079bb70:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079bb74:     	mov	x23, x0
10079bb78:     	cbz	x0, 0x10079bd0c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2fc>
10079bb7c:     	mov	w8, #0x25               ; =37
10079bb80:     	str	w8, [x21, #0x28]
10079bb84:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079bb88:     	ldr	x2, [x8, #0x490]
10079bb8c:     	mov	x0, x20
10079bb90:     	mov	x1, x23
10079bb94:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079bb98:     	mov	x22, x0
10079bb9c:     	ldr	x8, [x23]
10079bba0:     	subs	x8, x8, #0x1
10079bba4:     	str	x8, [x23]
10079bba8:     	b.eq	0x10079c298 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x888>
10079bbac:     	cbz	x22, 0x10079c2ac <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x89c>
10079bbb0:     	ldr	x1, [x24, #0x18]
10079bbb4:     	mov	x0, x22
10079bbb8:     	bl	0x10258a248 <_RICH_COMPARE_NE_NBOOL_OBJECT_LONG>
10079bbbc:     	mov	x23, x0
10079bbc0:     	ldr	x8, [x22]
10079bbc4:     	subs	x8, x8, #0x1
10079bbc8:     	str	x8, [x22]
10079bbcc:     	b.ne	0x10079bbe0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1d0>
10079bbd0:     	ldr	x8, [x22, #0x8]
10079bbd4:     	ldr	x8, [x8, #0x30]
10079bbd8:     	mov	x0, x22
10079bbdc:     	blr	x8
10079bbe0:     	cmp	w23, #0x1
10079bbe4:     	b.eq	0x10079bc94 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x284>
10079bbe8:     	cmn	w23, #0x1
10079bbec:     	b.eq	0x10079bb50 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x140>
10079bbf0:     	ldr	x2, [x24, #0x160]
10079bbf4:     	mov	x0, x20
10079bbf8:     	mov	x1, x19
10079bbfc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079bc00:     	mov	x22, x0
10079bc04:     	cbz	x0, 0x10079c2d0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x8c0>
10079bc08:     	mov	w8, #0x27               ; =39
10079bc0c:     	str	w8, [x21, #0x28]
10079bc10:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079bc14:     	ldr	x2, [x8, #0x4a0]
10079bc18:     	mov	x0, x20
10079bc1c:     	mov	x1, x22
10079bc20:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079bc24:     	mov	x24, x0
10079bc28:     	ldr	x8, [x22]
10079bc2c:     	subs	x8, x8, #0x1
10079bc30:     	str	x8, [x22]
10079bc34:     	b.ne	0x10079bc48 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x238>
10079bc38:     	ldr	x8, [x22, #0x8]
10079bc3c:     	ldr	x8, [x8, #0x30]
10079bc40:     	mov	x0, x22
10079bc44:     	blr	x8
10079bc48:     	cbz	x24, 0x10079c2f4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x8e4>
10079bc4c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079bc50:     	ldr	x1, [x1, #0x230]
10079bc54:     	mov	x0, x24
10079bc58:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10079bc5c:     	str	x24, [sp, #0xd0]
10079bc60:     	cbz	w0, 0x10079c384 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x974>
10079bc64:     	cmn	w0, #0x1
10079bc68:     	b.ne	0x10079c350 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x940>
10079bc6c:     	mov	x9, #0x0                ; =0
10079bc70:     	mov	x23, #0x0               ; =0
10079bc74:     	mov	x14, #0x0               ; =0
10079bc78:     	mov	x15, #0x0               ; =0
10079bc7c:     	mov	x16, #0x0               ; =0
10079bc80:     	mov	x25, #0x0               ; =0
10079bc84:     	mov	x28, #0x0               ; =0
10079bc88:     	mov	x27, #0x0               ; =0
10079bc8c:     	mov	x22, #0x0               ; =0
10079bc90:     	b	0x10079c418 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xa08>
10079bc94:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079bc98:     	ldr	x2, [x8, #0x498]
10079bc9c:     	mov	w8, #0x26               ; =38
10079bca0:     	str	w8, [x21, #0x28]
10079bca4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079bca8:     	ldr	x8, [x8, #0x1e8]
10079bcac:     	ldr	x1, [x8]
10079bcb0:     	mov	x0, x20
10079bcb4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079bcb8:     	stur	x0, [x29, #-0xa0]
10079bcbc:     	sub	x1, x29, #0xa0
10079bcc0:     	mov	x0, x20
10079bcc4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10079bcc8:     	mov	w1, #0x26               ; =38
10079bccc:     	mov	x9, #0x0                ; =0
10079bcd0:     	mov	x23, #0x0               ; =0
10079bcd4:     	mov	x14, #0x0               ; =0
10079bcd8:     	mov	x15, #0x0               ; =0
10079bcdc:     	mov	x16, #0x0               ; =0
10079bce0:     	mov	x25, #0x0               ; =0
10079bce4:     	mov	x28, #0x0               ; =0
10079bce8:     	mov	x27, #0x0               ; =0
10079bcec:     	mov	x22, #0x0               ; =0
10079bcf0:     	mov	x11, #0x0               ; =0
10079bcf4:     	mov	x12, #0x0               ; =0
10079bcf8:     	mov	x13, #0x0               ; =0
10079bcfc:     	mov	x26, #0x0               ; =0
10079bd00:     	mov	x10, #0x0               ; =0
10079bd04:     	str	xzr, [sp, #0xd0]
10079bd08:     	b	0x10079bd60 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x350>
10079bd0c:     	mov	x9, #0x0                ; =0
10079bd10:     	mov	x14, #0x0               ; =0
10079bd14:     	mov	x15, #0x0               ; =0
10079bd18:     	mov	x16, #0x0               ; =0
10079bd1c:     	mov	x25, #0x0               ; =0
10079bd20:     	mov	x28, #0x0               ; =0
10079bd24:     	mov	x27, #0x0               ; =0
10079bd28:     	mov	x22, #0x0               ; =0
10079bd2c:     	mov	x11, #0x0               ; =0
10079bd30:     	mov	x12, #0x0               ; =0
10079bd34:     	mov	x13, #0x0               ; =0
10079bd38:     	mov	x26, #0x0               ; =0
10079bd3c:     	mov	x10, #0x0               ; =0
10079bd40:     	str	xzr, [sp, #0xd0]
10079bd44:     	ldr	q0, [x20, #0x60]
10079bd48:     	stur	q0, [x29, #-0xa0]
10079bd4c:     	ldr	x8, [x20, #0x70]
10079bd50:     	stur	x8, [x29, #-0x90]
10079bd54:     	stp	xzr, xzr, [x20, #0x68]
10079bd58:     	str	xzr, [x20, #0x60]
10079bd5c:     	mov	w1, #0x25               ; =37
10079bd60:     	ldur	x24, [x29, #-0x90]
10079bd64:     	stp	x16, x15, [sp, #0x100]
10079bd68:     	stp	x28, x27, [sp, #0xf0]
10079bd6c:     	str	x25, [sp, #0xe8]
10079bd70:     	cbz	x24, 0x10079bdc8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3b8>
10079bd74:     	ldr	x8, [x24, #0x18]
10079bd78:     	cmp	x8, x21
10079bd7c:     	b.eq	0x10079be58 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x448>
10079bd80:     	str	x22, [sp, #0xc8]
10079bd84:     	mov	x0, x21
10079bd88:     	mov	x22, x14
10079bd8c:     	mov	x20, x13
10079bd90:     	mov	x19, x23
10079bd94:     	mov	x23, x12
10079bd98:     	mov	x28, x11
10079bd9c:     	mov	x27, x26
10079bda0:     	mov	x26, x10
10079bda4:     	mov	x25, x9
10079bda8:     	bl	0x102443930 <_MAKE_TRACEBACK>
10079bdac:     	str	x24, [x0, #0x10]
10079bdb0:     	ldr	x8, [x24]
10079bdb4:     	add	x8, x8, #0x1
10079bdb8:     	str	x8, [x24]
10079bdbc:     	ldur	x8, [x29, #-0x90]
10079bdc0:     	cbnz	x8, 0x10079bdfc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3ec>
10079bdc4:     	b	0x10079be24 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x414>
10079bdc8:     	str	x22, [sp, #0xc8]
10079bdcc:     	mov	x0, x21
10079bdd0:     	mov	x22, x14
10079bdd4:     	mov	x20, x13
10079bdd8:     	mov	x19, x23
10079bddc:     	mov	x23, x12
10079bde0:     	mov	x28, x11
10079bde4:     	mov	x27, x26
10079bde8:     	mov	x26, x10
10079bdec:     	mov	x25, x9
10079bdf0:     	bl	0x102443930 <_MAKE_TRACEBACK>
10079bdf4:     	ldur	x8, [x29, #-0x90]
10079bdf8:     	cbz	x8, 0x10079be24 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x414>
10079bdfc:     	ldr	x9, [x8]
10079be00:     	subs	x9, x9, #0x1
10079be04:     	str	x9, [x8]
10079be08:     	b.ne	0x10079be24 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x414>
10079be0c:     	ldr	x9, [x8, #0x8]
10079be10:     	ldr	x9, [x9, #0x30]
10079be14:     	mov	x24, x0
10079be18:     	mov	x0, x8
10079be1c:     	blr	x9
10079be20:     	mov	x0, x24
10079be24:     	stur	x0, [x29, #-0x90]
10079be28:     	mov	x9, x25
10079be2c:     	mov	x10, x26
10079be30:     	mov	x26, x27
10079be34:     	mov	x11, x28
10079be38:     	mov	x12, x23
10079be3c:     	mov	x23, x19
10079be40:     	mov	x13, x20
10079be44:     	mov	x14, x22
10079be48:     	ldr	x22, [sp, #0xc8]
10079be4c:     	ldp	x16, x15, [sp, #0x100]
10079be50:     	ldp	x28, x27, [sp, #0xf0]
10079be54:     	ldr	x25, [sp, #0xe8]
10079be58:     	stp	x9, x14, [sp, #0xd8]
10079be5c:     	stp	x23, x9, [sp, #0x70]
10079be60:     	mov	x19, x23
10079be64:     	stp	x15, x14, [sp, #0x60]
10079be68:     	stp	x25, x16, [sp, #0x50]
10079be6c:     	stp	x27, x28, [sp, #0x40]
10079be70:     	mov	x28, x22
10079be74:     	stp	x11, x22, [sp, #0x30]
10079be78:     	mov	x25, x11
10079be7c:     	mov	x23, x12
10079be80:     	stp	x13, x12, [sp, #0x20]
10079be84:     	mov	x20, x13
10079be88:     	mov	x27, x26
10079be8c:     	stp	x10, x26, [sp, #0x10]
10079be90:     	mov	x26, x10
10079be94:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10079be98:     	add	x1, x1, #0xeab
10079be9c:     	ldr	x24, [sp, #0xd0]
10079bea0:     	ldr	x8, [sp, #0x110]
10079bea4:     	stp	x8, x24, [sp]
10079bea8:     	mov	x0, x21
10079beac:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10079beb0:     	adrp	x22, 0x102602000 <__MergedGlobals.79>
10079beb4:     	ldr	x0, [x22, #0x3b0]
10079beb8:     	cmp	x21, x0
10079bebc:     	b.ne	0x10079bee0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x4d0>
10079bec0:     	ldr	x8, [x0]
10079bec4:     	subs	x8, x8, #0x1
10079bec8:     	str	x8, [x0]
10079becc:     	b.ne	0x10079bedc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x4cc>
10079bed0:     	ldr	x8, [x0, #0x8]
10079bed4:     	ldr	x8, [x8, #0x30]
10079bed8:     	blr	x8
10079bedc:     	str	xzr, [x22, #0x3b0]
10079bee0:     	ldr	x8, [sp, #0x118]
10079bee4:     	ldr	x8, [x8, #0x38]
10079bee8:     	ldr	x9, [x8, #0x8]
10079beec:     	ldp	x21, x9, [x9, #0x28]
10079bef0:     	str	x9, [x8, #0x8]
10079bef4:     	mov	w8, #-0x1               ; =-1
10079bef8:     	str	w8, [x21, #0x40]
10079befc:     	ldr	x0, [x21, #0x10]
10079bf00:     	cbz	x0, 0x10079bf18 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x508>
10079bf04:     	str	xzr, [x21, #0x10]
10079bf08:     	ldr	x8, [x0]
10079bf0c:     	subs	x8, x8, #0x1
10079bf10:     	str	x8, [x0]
10079bf14:     	b.eq	0x10079c278 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x868>
10079bf18:     	ldr	x8, [x21]
10079bf1c:     	subs	x8, x8, #0x1
10079bf20:     	str	x8, [x21]
10079bf24:     	b.ne	0x10079bf38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x528>
10079bf28:     	ldr	x8, [x21, #0x8]
10079bf2c:     	ldr	x8, [x8, #0x30]
10079bf30:     	mov	x0, x21
10079bf34:     	blr	x8
10079bf38:     	str	xzr, [x21, #0x88]
10079bf3c:     	ldur	q0, [x29, #-0xa0]
10079bf40:     	str	q0, [sp, #0x120]
10079bf44:     	ldur	x8, [x29, #-0x90]
10079bf48:     	str	x8, [sp, #0x130]
10079bf4c:     	stp	xzr, xzr, [x29, #-0xa0]
10079bf50:     	stur	xzr, [x29, #-0x90]
10079bf54:     	cbz	x24, 0x10079bf78 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x568>
10079bf58:     	ldr	x8, [x24]
10079bf5c:     	subs	x8, x8, #0x1
10079bf60:     	str	x8, [x24]
10079bf64:     	b.ne	0x10079bf78 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x568>
10079bf68:     	ldr	x8, [x24, #0x8]
10079bf6c:     	ldr	x8, [x8, #0x30]
10079bf70:     	mov	x0, x24
10079bf74:     	blr	x8
10079bf78:     	cbz	x26, 0x10079bf9c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x58c>
10079bf7c:     	ldr	x8, [x26]
10079bf80:     	subs	x8, x8, #0x1
10079bf84:     	str	x8, [x26]
10079bf88:     	b.ne	0x10079bf9c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x58c>
10079bf8c:     	ldr	x8, [x26, #0x8]
10079bf90:     	ldr	x8, [x8, #0x30]
10079bf94:     	mov	x0, x26
10079bf98:     	blr	x8
10079bf9c:     	ldr	x22, [sp, #0x110]
10079bfa0:     	cbz	x27, 0x10079bfc4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x5b4>
10079bfa4:     	ldr	x8, [x27]
10079bfa8:     	subs	x8, x8, #0x1
10079bfac:     	str	x8, [x27]
10079bfb0:     	b.ne	0x10079bfc4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x5b4>
10079bfb4:     	ldr	x8, [x27, #0x8]
10079bfb8:     	ldr	x8, [x8, #0x30]
10079bfbc:     	mov	x0, x27
10079bfc0:     	blr	x8
10079bfc4:     	cbz	x20, 0x10079bfe8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x5d8>
10079bfc8:     	ldr	x8, [x20]
10079bfcc:     	subs	x8, x8, #0x1
10079bfd0:     	str	x8, [x20]
10079bfd4:     	b.ne	0x10079bfe8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x5d8>
10079bfd8:     	ldr	x8, [x20, #0x8]
10079bfdc:     	ldr	x8, [x8, #0x30]
10079bfe0:     	mov	x0, x20
10079bfe4:     	blr	x8
10079bfe8:     	ldr	x20, [sp, #0x118]
10079bfec:     	cbz	x23, 0x10079c010 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x600>
10079bff0:     	ldr	x8, [x23]
10079bff4:     	subs	x8, x8, #0x1
10079bff8:     	str	x8, [x23]
10079bffc:     	b.ne	0x10079c010 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x600>
10079c000:     	ldr	x8, [x23, #0x8]
10079c004:     	ldr	x8, [x8, #0x30]
10079c008:     	mov	x0, x23
10079c00c:     	blr	x8
10079c010:     	mov	x21, x19
10079c014:     	cbz	x25, 0x10079c038 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x628>
10079c018:     	ldr	x8, [x25]
10079c01c:     	subs	x8, x8, #0x1
10079c020:     	str	x8, [x25]
10079c024:     	b.ne	0x10079c038 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x628>
10079c028:     	ldr	x8, [x25, #0x8]
10079c02c:     	ldr	x8, [x8, #0x30]
10079c030:     	mov	x0, x25
10079c034:     	blr	x8
10079c038:     	ldp	x23, x19, [sp, #0xf0]
10079c03c:     	ldr	x25, [sp, #0xe8]
10079c040:     	cbz	x28, 0x10079c064 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x654>
10079c044:     	ldr	x8, [x28]
10079c048:     	subs	x8, x8, #0x1
10079c04c:     	str	x8, [x28]
10079c050:     	b.ne	0x10079c064 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x654>
10079c054:     	ldr	x8, [x28, #0x8]
10079c058:     	ldr	x8, [x8, #0x30]
10079c05c:     	mov	x0, x28
10079c060:     	blr	x8
10079c064:     	cbz	x19, 0x10079c088 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x678>
10079c068:     	ldr	x8, [x19]
10079c06c:     	subs	x8, x8, #0x1
10079c070:     	str	x8, [x19]
10079c074:     	b.ne	0x10079c088 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x678>
10079c078:     	ldr	x8, [x19, #0x8]
10079c07c:     	ldr	x8, [x8, #0x30]
10079c080:     	mov	x0, x19
10079c084:     	blr	x8
10079c088:     	cbz	x23, 0x10079c0ac <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x69c>
10079c08c:     	ldr	x8, [x23]
10079c090:     	subs	x8, x8, #0x1
10079c094:     	str	x8, [x23]
10079c098:     	b.ne	0x10079c0ac <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x69c>
10079c09c:     	ldr	x8, [x23, #0x8]
10079c0a0:     	ldr	x8, [x8, #0x30]
10079c0a4:     	mov	x0, x23
10079c0a8:     	blr	x8
10079c0ac:     	cbz	x25, 0x10079c0d0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x6c0>
10079c0b0:     	ldr	x8, [x25]
10079c0b4:     	subs	x8, x8, #0x1
10079c0b8:     	str	x8, [x25]
10079c0bc:     	b.ne	0x10079c0d0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x6c0>
10079c0c0:     	ldr	x8, [x25, #0x8]
10079c0c4:     	ldr	x8, [x8, #0x30]
10079c0c8:     	mov	x0, x25
10079c0cc:     	blr	x8
10079c0d0:     	ldr	x0, [sp, #0x100]
10079c0d4:     	cbz	x0, 0x10079c0f4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x6e4>
10079c0d8:     	ldr	x8, [x0]
10079c0dc:     	subs	x8, x8, #0x1
10079c0e0:     	str	x8, [x0]
10079c0e4:     	b.ne	0x10079c0f4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x6e4>
10079c0e8:     	ldr	x8, [x0, #0x8]
10079c0ec:     	ldr	x8, [x8, #0x30]
10079c0f0:     	blr	x8
10079c0f4:     	ldr	x0, [sp, #0x108]
10079c0f8:     	cbz	x0, 0x10079c118 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x708>
10079c0fc:     	ldr	x8, [x0]
10079c100:     	subs	x8, x8, #0x1
10079c104:     	str	x8, [x0]
10079c108:     	b.ne	0x10079c118 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x708>
10079c10c:     	ldr	x8, [x0, #0x8]
10079c110:     	ldr	x8, [x8, #0x30]
10079c114:     	blr	x8
10079c118:     	ldr	x0, [sp, #0xe0]
10079c11c:     	cbz	x0, 0x10079c13c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x72c>
10079c120:     	ldr	x8, [x0]
10079c124:     	subs	x8, x8, #0x1
10079c128:     	str	x8, [x0]
10079c12c:     	b.ne	0x10079c13c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x72c>
10079c130:     	ldr	x8, [x0, #0x8]
10079c134:     	ldr	x8, [x8, #0x30]
10079c138:     	blr	x8
10079c13c:     	cbz	x21, 0x10079c160 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x750>
10079c140:     	ldr	x8, [x21]
10079c144:     	subs	x8, x8, #0x1
10079c148:     	str	x8, [x21]
10079c14c:     	b.ne	0x10079c160 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x750>
10079c150:     	ldr	x8, [x21, #0x8]
10079c154:     	ldr	x8, [x8, #0x30]
10079c158:     	mov	x0, x21
10079c15c:     	blr	x8
10079c160:     	ldr	x0, [sp, #0xd8]
10079c164:     	cbz	x0, 0x10079c184 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x774>
10079c168:     	ldr	x8, [x0]
10079c16c:     	subs	x8, x8, #0x1
10079c170:     	str	x8, [x0]
10079c174:     	b.ne	0x10079c184 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x774>
10079c178:     	ldr	x8, [x0, #0x8]
10079c17c:     	ldr	x8, [x8, #0x30]
10079c180:     	blr	x8
10079c184:     	ldr	q0, [sp, #0x120]
10079c188:     	stur	q0, [x29, #-0xa0]
10079c18c:     	ldr	x8, [sp, #0x130]
10079c190:     	stur	x8, [x29, #-0x90]
10079c194:     	ldr	x8, [x22]
10079c198:     	subs	x8, x8, #0x1
10079c19c:     	str	x8, [x22]
10079c1a0:     	b.ne	0x10079c1b4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x7a4>
10079c1a4:     	ldr	x8, [x22, #0x8]
10079c1a8:     	ldr	x8, [x8, #0x30]
10079c1ac:     	mov	x0, x22
10079c1b0:     	blr	x8
10079c1b4:     	ldur	x8, [x29, #-0x90]
10079c1b8:     	ldp	x0, x21, [x20, #0x60]
10079c1bc:     	ldr	x19, [x20, #0x70]
10079c1c0:     	ldur	q0, [x29, #-0xa0]
10079c1c4:     	str	q0, [x20, #0x60]
10079c1c8:     	str	x8, [x20, #0x70]
10079c1cc:     	cbz	x0, 0x10079c1ec <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x7dc>
10079c1d0:     	ldr	x8, [x0]
10079c1d4:     	subs	x8, x8, #0x1
10079c1d8:     	str	x8, [x0]
10079c1dc:     	b.ne	0x10079c1ec <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x7dc>
10079c1e0:     	ldr	x8, [x0, #0x8]
10079c1e4:     	ldr	x8, [x8, #0x30]
10079c1e8:     	blr	x8
10079c1ec:     	cbz	x21, 0x10079c210 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x800>
10079c1f0:     	ldr	x8, [x21]
10079c1f4:     	subs	x8, x8, #0x1
10079c1f8:     	str	x8, [x21]
10079c1fc:     	b.ne	0x10079c210 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x800>
10079c200:     	ldr	x8, [x21, #0x8]
10079c204:     	ldr	x8, [x8, #0x30]
10079c208:     	mov	x0, x21
10079c20c:     	blr	x8
10079c210:     	mov	x0, #0x0                ; =0
10079c214:     	cbz	x19, 0x10079c240 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x830>
10079c218:     	ldr	x8, [x19]
10079c21c:     	subs	x8, x8, #0x1
10079c220:     	str	x8, [x19]
10079c224:     	b.ne	0x10079c240 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x830>
10079c228:     	ldr	x8, [x19, #0x8]
10079c22c:     	ldr	x8, [x8, #0x30]
10079c230:     	mov	x20, x0
10079c234:     	mov	x0, x19
10079c238:     	blr	x8
10079c23c:     	mov	x0, x20
10079c240:     	ldur	x8, [x29, #-0x60]
10079c244:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079c248:     	ldr	x9, [x9, #0x10]
10079c24c:     	ldr	x9, [x9]
10079c250:     	cmp	x9, x8
10079c254:     	b.ne	0x10079e344 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2934>
10079c258:     	add	sp, sp, #0x1f0
10079c25c:     	ldp	x29, x30, [sp, #0x50]
10079c260:     	ldp	x20, x19, [sp, #0x40]
10079c264:     	ldp	x22, x21, [sp, #0x30]
10079c268:     	ldp	x24, x23, [sp, #0x20]
10079c26c:     	ldp	x26, x25, [sp, #0x10]
10079c270:     	ldp	x28, x27, [sp], #0x60
10079c274:     	ret
10079c278:     	ldr	x8, [x0, #0x8]
10079c27c:     	ldr	x8, [x8, #0x30]
10079c280:     	blr	x8
10079c284:     	ldr	x8, [x21]
10079c288:     	subs	x8, x8, #0x1
10079c28c:     	str	x8, [x21]
10079c290:     	b.ne	0x10079bf38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x528>
10079c294:     	b	0x10079bf28 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x518>
10079c298:     	ldr	x8, [x23, #0x8]
10079c29c:     	ldr	x8, [x8, #0x30]
10079c2a0:     	mov	x0, x23
10079c2a4:     	blr	x8
10079c2a8:     	cbnz	x22, 0x10079bbb0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1a0>
10079c2ac:     	mov	x9, #0x0                ; =0
10079c2b0:     	mov	x23, #0x0               ; =0
10079c2b4:     	mov	x14, #0x0               ; =0
10079c2b8:     	mov	x15, #0x0               ; =0
10079c2bc:     	mov	x16, #0x0               ; =0
10079c2c0:     	mov	x25, #0x0               ; =0
10079c2c4:     	mov	x28, #0x0               ; =0
10079c2c8:     	mov	x27, #0x0               ; =0
10079c2cc:     	b	0x10079bd2c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x31c>
10079c2d0:     	mov	x9, #0x0                ; =0
10079c2d4:     	mov	x23, #0x0               ; =0
10079c2d8:     	mov	x14, #0x0               ; =0
10079c2dc:     	mov	x15, #0x0               ; =0
10079c2e0:     	mov	x16, #0x0               ; =0
10079c2e4:     	mov	x25, #0x0               ; =0
10079c2e8:     	mov	x28, #0x0               ; =0
10079c2ec:     	mov	x27, #0x0               ; =0
10079c2f0:     	b	0x10079c318 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x908>
10079c2f4:     	mov	x9, #0x0                ; =0
10079c2f8:     	mov	x23, #0x0               ; =0
10079c2fc:     	mov	x14, #0x0               ; =0
10079c300:     	mov	x15, #0x0               ; =0
10079c304:     	mov	x16, #0x0               ; =0
10079c308:     	mov	x25, #0x0               ; =0
10079c30c:     	mov	x28, #0x0               ; =0
10079c310:     	mov	x27, #0x0               ; =0
10079c314:     	mov	x22, #0x0               ; =0
10079c318:     	mov	x11, #0x0               ; =0
10079c31c:     	mov	x12, #0x0               ; =0
10079c320:     	mov	x13, #0x0               ; =0
10079c324:     	mov	x26, #0x0               ; =0
10079c328:     	mov	x10, #0x0               ; =0
10079c32c:     	str	xzr, [sp, #0xd0]
10079c330:     	ldr	q0, [x20, #0x60]
10079c334:     	stur	q0, [x29, #-0xa0]
10079c338:     	ldr	x8, [x20, #0x70]
10079c33c:     	stur	x8, [x29, #-0x90]
10079c340:     	stp	xzr, xzr, [x20, #0x68]
10079c344:     	str	xzr, [x20, #0x60]
10079c348:     	mov	w1, #0x27               ; =39
10079c34c:     	b	0x10079bd60 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x350>
10079c350:     	mov	x0, x20
10079c354:     	mov	x1, x24
10079c358:     	bl	0x10256fa2c <_BUILTIN_LEN>
10079c35c:     	mov	x22, x0
10079c360:     	cbz	x0, 0x10079c3f8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x9e8>
10079c364:     	mov	x0, x22
10079c368:     	mov	w1, #0x40               ; =64
10079c36c:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
10079c370:     	ldr	x8, [x22]
10079c374:     	subs	x8, x8, #0x1
10079c378:     	str	x8, [x22]
10079c37c:     	b.eq	0x10079c44c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xa3c>
10079c380:     	tbz	w0, #0x0, 0x10079c464 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xa54>
10079c384:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079c388:     	ldr	x2, [x8, #0x4a8]
10079c38c:     	mov	w8, #0x29               ; =41
10079c390:     	str	w8, [x21, #0x28]
10079c394:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079c398:     	ldr	x8, [x8, #0x1e8]
10079c39c:     	ldr	x1, [x8]
10079c3a0:     	mov	x0, x20
10079c3a4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079c3a8:     	stur	x0, [x29, #-0xa0]
10079c3ac:     	sub	x1, x29, #0xa0
10079c3b0:     	mov	x0, x20
10079c3b4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10079c3b8:     	mov	w1, #0x29               ; =41
10079c3bc:     	mov	x9, #0x0                ; =0
10079c3c0:     	mov	x23, #0x0               ; =0
10079c3c4:     	mov	x14, #0x0               ; =0
10079c3c8:     	mov	x15, #0x0               ; =0
10079c3cc:     	mov	x16, #0x0               ; =0
10079c3d0:     	mov	x25, #0x0               ; =0
10079c3d4:     	mov	x28, #0x0               ; =0
10079c3d8:     	mov	x27, #0x0               ; =0
10079c3dc:     	mov	x22, #0x0               ; =0
10079c3e0:     	mov	x11, #0x0               ; =0
10079c3e4:     	mov	x12, #0x0               ; =0
10079c3e8:     	mov	x13, #0x0               ; =0
10079c3ec:     	mov	x26, #0x0               ; =0
10079c3f0:     	mov	x10, #0x0               ; =0
10079c3f4:     	b	0x10079bd60 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x350>
10079c3f8:     	mov	x9, #0x0                ; =0
10079c3fc:     	mov	x23, #0x0               ; =0
10079c400:     	mov	x14, #0x0               ; =0
10079c404:     	mov	x15, #0x0               ; =0
10079c408:     	mov	x16, #0x0               ; =0
10079c40c:     	mov	x25, #0x0               ; =0
10079c410:     	mov	x28, #0x0               ; =0
10079c414:     	mov	x27, #0x0               ; =0
10079c418:     	mov	x11, #0x0               ; =0
10079c41c:     	mov	x12, #0x0               ; =0
10079c420:     	mov	x13, #0x0               ; =0
10079c424:     	mov	x26, #0x0               ; =0
10079c428:     	mov	x10, #0x0               ; =0
10079c42c:     	ldr	q0, [x20, #0x60]
10079c430:     	stur	q0, [x29, #-0xa0]
10079c434:     	ldr	x8, [x20, #0x70]
10079c438:     	stur	x8, [x29, #-0x90]
10079c43c:     	stp	xzr, xzr, [x20, #0x68]
10079c440:     	str	xzr, [x20, #0x60]
10079c444:     	mov	w1, #0x28               ; =40
10079c448:     	b	0x10079bd60 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x350>
10079c44c:     	ldr	x8, [x22, #0x8]
10079c450:     	ldr	x8, [x8, #0x30]
10079c454:     	mov	x23, x0
10079c458:     	mov	x0, x22
10079c45c:     	blr	x8
10079c460:     	tbnz	w23, #0x0, 0x10079c384 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x974>
10079c464:     	mov	x0, #0x0                ; =0
10079c468:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
10079c46c:     	str	x0, [sp, #0xb8]
10079c470:     	mov	x0, x24
10079c474:     	bl	0x10249c9bc <_MAKE_ITERATOR>
10079c478:     	cbz	x0, 0x10079e070 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2660>
10079c47c:     	mov	x1, x0
10079c480:     	stp	xzr, xzr, [sp, #0xd8]
10079c484:     	stp	xzr, xzr, [sp, #0x90]
10079c488:     	stp	xzr, xzr, [sp, #0x100]
10079c48c:     	mov	x10, #0x0               ; =0
10079c490:     	mov	x9, #0x0                ; =0
10079c494:     	mov	x8, #0x0                ; =0
10079c498:     	stp	xzr, xzr, [sp, #0xf0]
10079c49c:     	mov	x19, #0x0               ; =0
10079c4a0:     	mov	x23, #0x0               ; =0
10079c4a4:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079c4a8:     	ldr	x22, [x22, #0x98]
10079c4ac:     	str	x0, [sp, #0x88]
10079c4b0:     	str	x21, [sp, #0xc0]
10079c4b4:     	stp	x9, x8, [sp, #0xa8]
10079c4b8:     	str	x10, [sp, #0xa0]
10079c4bc:     	ldr	x8, [x1, #0x8]
10079c4c0:     	ldr	x8, [x8, #0xe0]
10079c4c4:     	cbz	x8, 0x10079eac0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x30b0>
10079c4c8:     	mov	x0, x1
10079c4cc:     	blr	x8
10079c4d0:     	cbz	x0, 0x10079eacc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x30bc>
10079c4d4:     	mov	x25, x0
10079c4d8:     	cbz	x23, 0x10079c52c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xb1c>
10079c4dc:     	ldr	x8, [x23]
10079c4e0:     	subs	x8, x8, #0x1
10079c4e4:     	str	x8, [x23]
10079c4e8:     	b.ne	0x10079c4fc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xaec>
10079c4ec:     	ldr	x8, [x23, #0x8]
10079c4f0:     	ldr	x8, [x8, #0x30]
10079c4f4:     	mov	x0, x23
10079c4f8:     	blr	x8
10079c4fc:     	ldr	x8, [x25]
10079c500:     	add	x8, x8, #0x1
10079c504:     	str	x8, [x25]
10079c508:     	ldr	x8, [x23]
10079c50c:     	subs	x8, x8, #0x1
10079c510:     	str	x8, [x23]
10079c514:     	b.ne	0x10079c538 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xb28>
10079c518:     	ldr	x8, [x23, #0x8]
10079c51c:     	ldr	x8, [x8, #0x30]
10079c520:     	mov	x0, x23
10079c524:     	blr	x8
10079c528:     	b	0x10079c538 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xb28>
10079c52c:     	ldr	x8, [x25]
10079c530:     	add	x8, x8, #0x1
10079c534:     	str	x8, [x25]
10079c538:     	mov	x0, x25
10079c53c:     	mov	x1, x22
10079c540:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10079c544:     	cmn	w0, #0x1
10079c548:     	str	x25, [sp, #0xe8]
10079c54c:     	b.eq	0x10079e288 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2878>
10079c550:     	cmp	w0, #0x0
10079c554:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079c558:     	ldr	x8, [x8, #0x3a0]
10079c55c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079c560:     	ldr	x9, [x9, #0x380]
10079c564:     	csel	x0, x9, x8, eq
10079c568:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079c56c:     	cbz	w0, 0x10079e2d0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x28c0>
10079c570:     	cmn	w0, #0x1
10079c574:     	b.eq	0x10079e288 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2878>
10079c578:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079c57c:     	ldr	x0, [x8, #0x4b8]
10079c580:     	bl	0x10079f590 <_MAKE_ITERATOR_INFALLIBLE>
10079c584:     	mov	x24, #0x0               ; =0
10079c588:     	ldr	x20, [sp, #0x118]
10079c58c:     	ldr	x21, [sp, #0xc0]
10079c590:     	str	x0, [sp, #0xc8]
10079c594:     	ldr	x8, [x0, #0x8]
10079c598:     	ldr	x8, [x8, #0xe0]
10079c59c:     	blr	x8
10079c5a0:     	cbz	x0, 0x10079ca20 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1010>
10079c5a4:     	cbz	x24, 0x10079c5d0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xbc0>
10079c5a8:     	ldr	x8, [x24]
10079c5ac:     	subs	x8, x8, #0x1
10079c5b0:     	str	x8, [x24]
10079c5b4:     	b.ne	0x10079c5d0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xbc0>
10079c5b8:     	ldr	x8, [x24, #0x8]
10079c5bc:     	ldr	x8, [x8, #0x30]
10079c5c0:     	mov	x22, x0
10079c5c4:     	mov	x0, x24
10079c5c8:     	blr	x8
10079c5cc:     	mov	x0, x22
10079c5d0:     	ldr	x8, [x0, #0x8]
10079c5d4:     	ldr	x8, [x8, #0xd8]
10079c5d8:     	cbz	x8, 0x10079c610 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xc00>
10079c5dc:     	mov	x26, x0
10079c5e0:     	blr	x8
10079c5e4:     	cbz	x0, 0x10079e8cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2ebc>
10079c5e8:     	mov	x22, x0
10079c5ec:     	ldr	x1, [x0, #0x8]
10079c5f0:     	ldr	x8, [x1, #0xe0]
10079c5f4:     	adrp	x9, 0x1025d3000 <_module_requests$packages>
10079c5f8:     	add	x9, x9, #0x498
10079c5fc:     	ldr	x9, [x9]
10079c600:     	cmp	x8, #0x0
10079c604:     	ccmp	x9, x8, #0x4, ne
10079c608:     	b.ne	0x10079c6d8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xcc8>
10079c60c:     	b	0x10079e8c4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2eb4>
10079c610:     	mov	x26, x0
10079c614:     	bl	0x102592d54 <dyld_stub_binder+0x102592d54>
10079c618:     	cbz	w0, 0x10079e5e4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2bd4>
10079c61c:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079c620:     	ldr	x20, [x20, #0x288]
10079c624:     	ldr	x8, [x20, #0xa8]
10079c628:     	lsr	x9, x8, #10
10079c62c:     	and	x9, x9, #0x10
10079c630:     	and	x8, x8, #0x10
10079c634:     	add	x22, x9, x8
10079c638:     	ldr	x8, [x20, #0x20]
10079c63c:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
10079c640:     	add	x9, x9, #0x308
10079c644:     	ldr	x9, [x9]
10079c648:     	add	x1, x22, x8
10079c64c:     	mov	x0, #0x0                ; =0
10079c650:     	blr	x9
10079c654:     	add	x22, x0, x22
10079c658:     	stp	xzr, xzr, [x0]
10079c65c:     	mov	x0, x22
10079c660:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
10079c664:     	str	x20, [x22, #0x8]
10079c668:     	ldrb	w8, [x20, #0xa9]
10079c66c:     	tbz	w8, #0x1, 0x10079c67c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xc6c>
10079c670:     	ldr	x8, [x20]
10079c674:     	add	x8, x8, #0x1
10079c678:     	str	x8, [x20]
10079c67c:     	mov	w8, #0x1                ; =1
10079c680:     	str	x8, [x22]
10079c684:     	str	xzr, [x22, #0x10]
10079c688:     	ldr	x8, [x26]
10079c68c:     	add	x8, x8, #0x1
10079c690:     	str	x8, [x26]
10079c694:     	str	x26, [x22, #0x18]
10079c698:     	sub	x8, x22, #0x10
10079c69c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079c6a0:     	ldr	x9, [x9, #0x358]
10079c6a4:     	ldr	x9, [x9, #0x270]
10079c6a8:     	ldr	x9, [x9, #0x10]
10079c6ac:     	ldr	x9, [x9, #0x2e8]
10079c6b0:     	ldr	x10, [x9, #0x8]
10079c6b4:     	str	x8, [x10]
10079c6b8:     	ldur	x11, [x22, #-0x8]
10079c6bc:     	and	x11, x11, #0x3
10079c6c0:     	orr	x10, x11, x10
10079c6c4:     	stp	x9, x10, [x22, #-0x10]
10079c6c8:     	str	x8, [x9, #0x8]
10079c6cc:     	ldr	x8, [x20, #0xe0]
10079c6d0:     	ldr	x25, [sp, #0xe8]
10079c6d4:     	ldr	x20, [sp, #0x118]
10079c6d8:     	mov	x0, x22
10079c6dc:     	blr	x8
10079c6e0:     	mov	x27, x0
10079c6e4:     	cbz	x0, 0x10079e75c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2d4c>
10079c6e8:     	ldr	x8, [x22, #0x8]
10079c6ec:     	ldr	x8, [x8, #0xe0]
10079c6f0:     	mov	x0, x22
10079c6f4:     	blr	x8
10079c6f8:     	cbz	x0, 0x10079e774 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2d64>
10079c6fc:     	mov	x28, x0
10079c700:     	sub	x1, x29, #0xa0
10079c704:     	mov	x0, x20
10079c708:     	mov	x2, x22
10079c70c:     	bl	0x10079f6dc <_UNPACK_ITERATOR_CHECK>
10079c710:     	tbz	w0, #0x0, 0x10079e78c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2d7c>
10079c714:     	ldr	x8, [x22]
10079c718:     	subs	x8, x8, #0x1
10079c71c:     	str	x8, [x22]
10079c720:     	b.ne	0x10079c734 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xd24>
10079c724:     	ldr	x8, [x22, #0x8]
10079c728:     	ldr	x8, [x8, #0x30]
10079c72c:     	mov	x0, x22
10079c730:     	blr	x8
10079c734:     	ldr	x8, [x27]
10079c738:     	add	x8, x8, #0x1
10079c73c:     	str	x8, [x27]
10079c740:     	cbz	x19, 0x10079c764 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xd54>
10079c744:     	mov	x0, x19
10079c748:     	ldr	x8, [x19]
10079c74c:     	subs	x8, x8, #0x1
10079c750:     	str	x8, [x19]
10079c754:     	b.ne	0x10079c764 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xd54>
10079c758:     	ldr	x8, [x0, #0x8]
10079c75c:     	ldr	x8, [x8, #0x30]
10079c760:     	blr	x8
10079c764:     	ldr	x8, [x27]
10079c768:     	subs	x8, x8, #0x1
10079c76c:     	str	x8, [x27]
10079c770:     	b.ne	0x10079c784 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xd74>
10079c774:     	ldr	x8, [x27, #0x8]
10079c778:     	ldr	x8, [x8, #0x30]
10079c77c:     	mov	x0, x27
10079c780:     	blr	x8
10079c784:     	ldr	x8, [x28]
10079c788:     	add	x8, x8, #0x1
10079c78c:     	str	x8, [x28]
10079c790:     	ldr	x0, [sp, #0xf8]
10079c794:     	cbz	x0, 0x10079c7b4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xda4>
10079c798:     	ldr	x8, [x0]
10079c79c:     	subs	x8, x8, #0x1
10079c7a0:     	str	x8, [x0]
10079c7a4:     	b.ne	0x10079c7b4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xda4>
10079c7a8:     	ldr	x8, [x0, #0x8]
10079c7ac:     	ldr	x8, [x8, #0x30]
10079c7b0:     	blr	x8
10079c7b4:     	ldr	x8, [x28]
10079c7b8:     	subs	x8, x8, #0x1
10079c7bc:     	str	x8, [x28]
10079c7c0:     	b.ne	0x10079c7d4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xdc4>
10079c7c4:     	ldr	x8, [x28, #0x8]
10079c7c8:     	ldr	x8, [x8, #0x30]
10079c7cc:     	mov	x0, x28
10079c7d0:     	blr	x8
10079c7d4:     	adrp	x19, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079c7d8:     	add	x19, x19, #0xf78
10079c7dc:     	ldr	x2, [x19, #0x160]
10079c7e0:     	mov	x0, x20
10079c7e4:     	mov	x1, x25
10079c7e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079c7ec:     	cbz	x0, 0x10079e130 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2720>
10079c7f0:     	mov	x22, x0
10079c7f4:     	ldr	x8, [x19, #0x48]
10079c7f8:     	mov	w9, #0x2f               ; =47
10079c7fc:     	str	w9, [x21, #0x28]
10079c800:     	stp	x27, x8, [x29, #-0x80]
10079c804:     	sub	x2, x29, #0x80
10079c808:     	mov	x0, x20
10079c80c:     	mov	x1, x22
10079c810:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10079c814:     	mov	x23, x0
10079c818:     	ldr	x8, [x22]
10079c81c:     	subs	x8, x8, #0x1
10079c820:     	str	x8, [x22]
10079c824:     	b.ne	0x10079c838 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xe28>
10079c828:     	ldr	x8, [x22, #0x8]
10079c82c:     	ldr	x8, [x8, #0x30]
10079c830:     	mov	x0, x22
10079c834:     	blr	x8
10079c838:     	cbz	x23, 0x10079e130 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2720>
10079c83c:     	ldr	x0, [sp, #0xf0]
10079c840:     	cbz	x0, 0x10079c860 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xe50>
10079c844:     	ldr	x8, [x0]
10079c848:     	subs	x8, x8, #0x1
10079c84c:     	str	x8, [x0]
10079c850:     	b.ne	0x10079c860 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xe50>
10079c854:     	ldr	x8, [x0, #0x8]
10079c858:     	ldr	x8, [x8, #0x30]
10079c85c:     	blr	x8
10079c860:     	mov	x0, x23
10079c864:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079c868:     	ldr	x1, [x1, #0x2c0]
10079c86c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10079c870:     	cmn	w0, #0x1
10079c874:     	b.eq	0x10079e0c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x26b8>
10079c878:     	cmp	w0, #0x0
10079c87c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079c880:     	ldr	x8, [x8, #0x3a0]
10079c884:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079c888:     	ldr	x9, [x9, #0x380]
10079c88c:     	csel	x0, x9, x8, eq
10079c890:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079c894:     	cbz	w0, 0x10079e0ec <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x26dc>
10079c898:     	cmn	w0, #0x1
10079c89c:     	b.eq	0x10079e0c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x26b8>
10079c8a0:     	mov	x0, x20
10079c8a4:     	mov	x1, x23
10079c8a8:     	bl	0x10256fa2c <_BUILTIN_LEN>
10079c8ac:     	cbz	x0, 0x10079e0c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x26b8>
10079c8b0:     	mov	x22, x0
10079c8b4:     	mov	x1, x28
10079c8b8:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
10079c8bc:     	mov	x24, x0
10079c8c0:     	ldr	x8, [x22]
10079c8c4:     	subs	x8, x8, #0x1
10079c8c8:     	str	x8, [x22]
10079c8cc:     	b.ne	0x10079c8e0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xed0>
10079c8d0:     	ldr	x8, [x22, #0x8]
10079c8d4:     	ldr	x8, [x8, #0x30]
10079c8d8:     	mov	x0, x22
10079c8dc:     	blr	x8
10079c8e0:     	cmp	w24, #0x1
10079c8e4:     	b.eq	0x10079e0ec <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x26dc>
10079c8e8:     	cmn	w24, #0x1
10079c8ec:     	b.eq	0x10079e0c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x26b8>
10079c8f0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079c8f4:     	ldr	x1, [x8, #0x4c8]
10079c8f8:     	mov	x0, x27
10079c8fc:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
10079c900:     	cmp	w0, #0x1
10079c904:     	b.eq	0x10079c914 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xf04>
10079c908:     	cmn	w0, #0x1
10079c90c:     	b.ne	0x10079c9b4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xfa4>
10079c910:     	b	0x10079e0c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x26b8>
10079c914:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079c918:     	ldr	x2, [x8, #0x4d0]
10079c91c:     	mov	x0, x20
10079c920:     	mov	x1, x23
10079c924:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079c928:     	cbz	x0, 0x10079e0c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x26b8>
10079c92c:     	mov	x24, x0
10079c930:     	mov	w8, #0x30               ; =48
10079c934:     	str	w8, [x21, #0x28]
10079c938:     	mov	x0, x20
10079c93c:     	mov	x1, x24
10079c940:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10079c944:     	mov	x22, x0
10079c948:     	ldr	x8, [x24]
10079c94c:     	subs	x8, x8, #0x1
10079c950:     	str	x8, [x24]
10079c954:     	b.ne	0x10079c968 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xf58>
10079c958:     	ldr	x8, [x24, #0x8]
10079c95c:     	ldr	x8, [x8, #0x30]
10079c960:     	mov	x0, x24
10079c964:     	blr	x8
10079c968:     	cbz	x22, 0x10079e2b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x28a0>
10079c96c:     	mov	x0, x22
10079c970:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079c974:     	mov	x24, x0
10079c978:     	ldr	x8, [x22]
10079c97c:     	subs	x8, x8, #0x1
10079c980:     	str	x8, [x22]
10079c984:     	b.ne	0x10079c998 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xf88>
10079c988:     	ldr	x8, [x22, #0x8]
10079c98c:     	ldr	x8, [x8, #0x30]
10079c990:     	mov	x0, x22
10079c994:     	blr	x8
10079c998:     	cmn	w24, #0x1
10079c99c:     	b.eq	0x10079e2b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x28a0>
10079c9a0:     	cmp	w24, #0x0
10079c9a4:     	cset	w0, eq
10079c9a8:     	ldr	x25, [sp, #0xe8]
10079c9ac:     	ldr	x20, [sp, #0x118]
10079c9b0:     	ldr	x21, [sp, #0xc0]
10079c9b4:     	cmp	w0, #0x1
10079c9b8:     	b.eq	0x10079e0ec <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x26dc>
10079c9bc:     	ldr	x22, [x20, #0x10]
10079c9c0:     	ldr	x8, [x22, #0x28]
10079c9c4:     	add	x8, x8, #0x160
10079c9c8:     	ldar	w8, [x8]
10079c9cc:     	cbnz	w8, 0x10079c9dc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xfcc>
10079c9d0:     	add	x8, x22, #0x78
10079c9d4:     	ldar	w8, [x8]
10079c9d8:     	cbz	w8, 0x10079c9ec <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xfdc>
10079c9dc:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
10079c9e0:     	tbz	w0, #0x1f, 0x10079c9ec <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xfdc>
10079c9e4:     	ldur	x8, [x20, #0x60]
10079c9e8:     	cbnz	x8, 0x10079e88c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2e7c>
10079c9ec:     	add	x8, x22, #0x68
10079c9f0:     	ldar	w8, [x8]
10079c9f4:     	cbz	w8, 0x10079ca04 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xff4>
10079c9f8:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
10079c9fc:     	mov	x0, x20
10079ca00:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
10079ca04:     	ldr	x1, [x20, #0x90]
10079ca08:     	mov	x24, x26
10079ca0c:     	stp	x23, x28, [sp, #0xf0]
10079ca10:     	mov	x19, x27
10079ca14:     	ldr	x0, [sp, #0xc8]
10079ca18:     	cbz	x1, 0x10079c594 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xb84>
10079ca1c:     	b	0x10079e87c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2e6c>
10079ca20:     	mov	x0, x20
10079ca24:     	bl	0x10079f478 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10079ca28:     	tbz	w0, #0x0, 0x10079e454 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2a44>
10079ca2c:     	cbz	x24, 0x10079ca50 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1040>
10079ca30:     	ldr	x8, [x24]
10079ca34:     	subs	x8, x8, #0x1
10079ca38:     	str	x8, [x24]
10079ca3c:     	b.ne	0x10079ca50 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1040>
10079ca40:     	ldr	x8, [x24, #0x8]
10079ca44:     	ldr	x8, [x8, #0x30]
10079ca48:     	mov	x0, x24
10079ca4c:     	blr	x8
10079ca50:     	ldr	x9, [sp, #0xc8]
10079ca54:     	ldr	x8, [x9]
10079ca58:     	subs	x8, x8, #0x1
10079ca5c:     	str	x8, [x9]
10079ca60:     	b.ne	0x10079ca74 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1064>
10079ca64:     	ldr	x0, [sp, #0xc8]
10079ca68:     	ldr	x8, [x0, #0x8]
10079ca6c:     	ldr	x8, [x8, #0x30]
10079ca70:     	blr	x8
10079ca74:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079ca78:     	ldr	x2, [x8, #0x4e0]
10079ca7c:     	ldr	x0, [sp, #0x118]
10079ca80:     	ldr	x1, [sp, #0xe8]
10079ca84:     	bl	0x10079f904 <_LOOKUP_SUBSCRIPT>
10079ca88:     	cbz	x0, 0x10079e36c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x295c>
10079ca8c:     	mov	x22, x0
10079ca90:     	ldr	x8, [sp, #0xb8]
10079ca94:     	cbz	x8, 0x10079e494 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2a84>
10079ca98:     	ldr	x0, [sp, #0xb8]
10079ca9c:     	mov	x1, x22
10079caa0:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
10079caa4:     	mov	x23, x0
10079caa8:     	ldr	x8, [x22]
10079caac:     	subs	x8, x8, #0x1
10079cab0:     	str	x8, [x22]
10079cab4:     	b.ne	0x10079cac8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x10b8>
10079cab8:     	ldr	x8, [x22, #0x8]
10079cabc:     	ldr	x8, [x8, #0x30]
10079cac0:     	mov	x0, x22
10079cac4:     	blr	x8
10079cac8:     	cmp	w23, #0x1
10079cacc:     	b.eq	0x10079e578 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2b68>
10079cad0:     	cmn	w23, #0x1
10079cad4:     	b.eq	0x10079e36c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x295c>
10079cad8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079cadc:     	add	x8, x8, #0xf78
10079cae0:     	ldr	x2, [x8, #0x160]
10079cae4:     	ldr	x0, [sp, #0x118]
10079cae8:     	ldr	x1, [sp, #0xe8]
10079caec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079caf0:     	cbz	x0, 0x10079e3b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x29a0>
10079caf4:     	mov	x22, x0
10079caf8:     	ldr	x8, [sp, #0xc0]
10079cafc:     	mov	w9, #0x34               ; =52
10079cb00:     	str	w9, [x8, #0x28]
10079cb04:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079cb08:     	ldr	x2, [x8, #0x4f8]
10079cb0c:     	ldr	x0, [sp, #0x118]
10079cb10:     	mov	x1, x22
10079cb14:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10079cb18:     	str	x0, [sp, #0xc8]
10079cb1c:     	ldr	x8, [x22]
10079cb20:     	subs	x8, x8, #0x1
10079cb24:     	str	x8, [x22]
10079cb28:     	b.ne	0x10079cb3c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x112c>
10079cb2c:     	ldr	x8, [x22, #0x8]
10079cb30:     	ldr	x8, [x8, #0x30]
10079cb34:     	mov	x0, x22
10079cb38:     	blr	x8
10079cb3c:     	ldr	x8, [sp, #0xc8]
10079cb40:     	cbz	x8, 0x10079e3b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x29a0>
10079cb44:     	ldr	x8, [sp, #0xb0]
10079cb48:     	cbz	x8, 0x10079cb70 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1160>
10079cb4c:     	ldr	x9, [sp, #0xb0]
10079cb50:     	ldr	x8, [x9]
10079cb54:     	subs	x8, x8, #0x1
10079cb58:     	str	x8, [x9]
10079cb5c:     	b.ne	0x10079cb70 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1160>
10079cb60:     	ldr	x0, [sp, #0xb0]
10079cb64:     	ldr	x8, [x0, #0x8]
10079cb68:     	ldr	x8, [x8, #0x30]
10079cb6c:     	blr	x8
10079cb70:     	ldr	x0, [sp, #0xc8]
10079cb74:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079cb78:     	ldr	x1, [x1, #0x2c0]
10079cb7c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10079cb80:     	cmn	w0, #0x1
10079cb84:     	b.eq	0x10079e348 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2938>
10079cb88:     	cmp	w0, #0x0
10079cb8c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079cb90:     	ldr	x8, [x8, #0x3a0]
10079cb94:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079cb98:     	ldr	x9, [x9, #0x380]
10079cb9c:     	csel	x0, x9, x8, eq
10079cba0:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079cba4:     	cbz	w0, 0x10079e41c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2a0c>
10079cba8:     	cmn	w0, #0x1
10079cbac:     	b.eq	0x10079e348 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2938>
10079cbb0:     	ldr	x0, [sp, #0x118]
10079cbb4:     	ldr	x1, [sp, #0xc8]
10079cbb8:     	bl	0x10256fa2c <_BUILTIN_LEN>
10079cbbc:     	cbz	x0, 0x10079e348 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2938>
10079cbc0:     	mov	x22, x0
10079cbc4:     	mov	w1, #0x50               ; =80
10079cbc8:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
10079cbcc:     	mov	x23, x0
10079cbd0:     	ldr	x8, [x22]
10079cbd4:     	subs	x8, x8, #0x1
10079cbd8:     	str	x8, [x22]
10079cbdc:     	b.eq	0x10079cbe8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x11d8>
10079cbe0:     	cbz	w23, 0x10079cbfc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x11ec>
10079cbe4:     	b	0x10079e41c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2a0c>
10079cbe8:     	ldr	x8, [x22, #0x8]
10079cbec:     	ldr	x8, [x8, #0x30]
10079cbf0:     	mov	x0, x22
10079cbf4:     	blr	x8
10079cbf8:     	tbnz	w23, #0x0, 0x10079e41c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2a0c>
10079cbfc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079cc00:     	ldr	x2, [x8, #0x508]
10079cc04:     	ldr	x0, [sp, #0x118]
10079cc08:     	ldr	x1, [sp, #0xb8]
10079cc0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079cc10:     	cbz	x0, 0x10079e434 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2a24>
10079cc14:     	mov	x22, x0
10079cc18:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079cc1c:     	ldr	x2, [x8, #0x4e0]
10079cc20:     	ldr	x0, [sp, #0x118]
10079cc24:     	ldr	x1, [sp, #0xe8]
10079cc28:     	bl	0x10079f904 <_LOOKUP_SUBSCRIPT>
10079cc2c:     	cbz	x0, 0x10079e68c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c7c>
10079cc30:     	mov	x27, x0
10079cc34:     	ldr	x8, [sp, #0xc0]
10079cc38:     	mov	w9, #0x37               ; =55
10079cc3c:     	str	w9, [x8, #0x28]
10079cc40:     	ldr	x0, [sp, #0x118]
10079cc44:     	mov	x1, x22
10079cc48:     	mov	x2, x27
10079cc4c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079cc50:     	mov	x23, x0
10079cc54:     	ldr	x8, [x22]
10079cc58:     	subs	x8, x8, #0x1
10079cc5c:     	str	x8, [x22]
10079cc60:     	b.eq	0x10079cc7c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x126c>
10079cc64:     	ldr	x8, [x27]
10079cc68:     	subs	x8, x8, #0x1
10079cc6c:     	str	x8, [x27]
10079cc70:     	b.eq	0x10079cc9c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x128c>
10079cc74:     	cbnz	x23, 0x10079ccb0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x12a0>
10079cc78:     	b	0x10079e434 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2a24>
10079cc7c:     	ldr	x8, [x22, #0x8]
10079cc80:     	ldr	x8, [x8, #0x30]
10079cc84:     	mov	x0, x22
10079cc88:     	blr	x8
10079cc8c:     	ldr	x8, [x27]
10079cc90:     	subs	x8, x8, #0x1
10079cc94:     	str	x8, [x27]
10079cc98:     	b.ne	0x10079cc74 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1264>
10079cc9c:     	ldr	x8, [x27, #0x8]
10079cca0:     	ldr	x8, [x8, #0x30]
10079cca4:     	mov	x0, x27
10079cca8:     	blr	x8
10079ccac:     	cbz	x23, 0x10079e434 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2a24>
10079ccb0:     	ldr	x8, [x23]
10079ccb4:     	subs	x8, x8, #0x1
10079ccb8:     	str	x8, [x23]
10079ccbc:     	b.ne	0x10079ccd0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x12c0>
10079ccc0:     	ldr	x8, [x23, #0x8]
10079ccc4:     	ldr	x8, [x8, #0x30]
10079ccc8:     	mov	x0, x23
10079cccc:     	blr	x8
10079ccd0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079ccd4:     	ldr	x1, [x8, #0x510]
10079ccd8:     	ldr	x0, [sp, #0xe8]
10079ccdc:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10079cce0:     	cmp	w0, #0x1
10079cce4:     	b.eq	0x10079ccf4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x12e4>
10079cce8:     	cmn	w0, #0x1
10079ccec:     	b.ne	0x10079cd50 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1340>
10079ccf0:     	b	0x10079e530 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2b20>
10079ccf4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079ccf8:     	ldr	x2, [x8, #0x510]
10079ccfc:     	ldr	x0, [sp, #0x118]
10079cd00:     	ldr	x1, [sp, #0xe8]
10079cd04:     	bl	0x10079f904 <_LOOKUP_SUBSCRIPT>
10079cd08:     	cbz	x0, 0x10079e530 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2b20>
10079cd0c:     	mov	x22, x0
10079cd10:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079cd14:     	ldr	x0, [x8, #0x518]
10079cd18:     	mov	x1, x22
10079cd1c:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10079cd20:     	mov	x23, x0
10079cd24:     	ldr	x8, [x22]
10079cd28:     	subs	x8, x8, #0x1
10079cd2c:     	str	x8, [x22]
10079cd30:     	b.ne	0x10079cd44 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1334>
10079cd34:     	ldr	x8, [x22, #0x8]
10079cd38:     	ldr	x8, [x8, #0x30]
10079cd3c:     	mov	x0, x22
10079cd40:     	blr	x8
10079cd44:     	cbz	w23, 0x10079e8f4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2ee4>
10079cd48:     	cmn	w23, #0x1
10079cd4c:     	b.eq	0x10079e530 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2b20>
10079cd50:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079cd54:     	add	x8, x8, #0xf78
10079cd58:     	ldr	x2, [x8, #0x160]
10079cd5c:     	ldr	x0, [sp, #0x118]
10079cd60:     	ldr	x1, [sp, #0xe8]
10079cd64:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079cd68:     	cbz	x0, 0x10079e38c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x297c>
10079cd6c:     	mov	x23, x0
10079cd70:     	ldr	x8, [sp, #0xc0]
10079cd74:     	mov	w9, #0x3a               ; =58
10079cd78:     	str	w9, [x8, #0x28]
10079cd7c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079cd80:     	ldr	x2, [x8, #0x528]
10079cd84:     	ldr	x0, [sp, #0x118]
10079cd88:     	mov	x1, x23
10079cd8c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079cd90:     	mov	x22, x0
10079cd94:     	ldr	x8, [x23]
10079cd98:     	subs	x8, x8, #0x1
10079cd9c:     	str	x8, [x23]
10079cda0:     	b.ne	0x10079cdb4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x13a4>
10079cda4:     	ldr	x8, [x23, #0x8]
10079cda8:     	ldr	x8, [x8, #0x30]
10079cdac:     	mov	x0, x23
10079cdb0:     	blr	x8
10079cdb4:     	cbz	x22, 0x10079e38c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x297c>
10079cdb8:     	mov	x0, x22
10079cdbc:     	bl	0x10240cddc <_BUILTIN_TYPE1>
10079cdc0:     	mov	x23, x0
10079cdc4:     	ldr	x8, [x22]
10079cdc8:     	subs	x8, x8, #0x1
10079cdcc:     	str	x8, [x22]
10079cdd0:     	b.ne	0x10079cde4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x13d4>
10079cdd4:     	ldr	x8, [x22, #0x8]
10079cdd8:     	ldr	x8, [x8, #0x30]
10079cddc:     	mov	x0, x22
10079cde0:     	blr	x8
10079cde4:     	cbz	x23, 0x10079e38c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x297c>
10079cde8:     	ldr	x8, [x23]
10079cdec:     	subs	x8, x8, #0x1
10079cdf0:     	str	x8, [x23]
10079cdf4:     	b.ne	0x10079ce08 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x13f8>
10079cdf8:     	ldr	x8, [x23, #0x8]
10079cdfc:     	ldr	x8, [x8, #0x30]
10079ce00:     	mov	x0, x23
10079ce04:     	blr	x8
10079ce08:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079ce0c:     	ldr	x8, [x8, #0x38]
10079ce10:     	cmp	x23, x8
10079ce14:     	b.ne	0x10079e744 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2d34>
10079ce18:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079ce1c:     	add	x8, x8, #0xf78
10079ce20:     	ldr	x2, [x8, #0x160]
10079ce24:     	ldr	x0, [sp, #0x118]
10079ce28:     	ldr	x1, [sp, #0xe8]
10079ce2c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079ce30:     	cbz	x0, 0x10079e3f8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x29e8>
10079ce34:     	mov	x23, x0
10079ce38:     	ldr	x8, [sp, #0xc0]
10079ce3c:     	mov	w9, #0x3c               ; =60
10079ce40:     	str	w9, [x8, #0x28]
10079ce44:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079ce48:     	ldr	x2, [x8, #0x538]
10079ce4c:     	ldr	x0, [sp, #0x118]
10079ce50:     	mov	x1, x23
10079ce54:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079ce58:     	mov	x22, x0
10079ce5c:     	ldr	x8, [x23]
10079ce60:     	subs	x8, x8, #0x1
10079ce64:     	str	x8, [x23]
10079ce68:     	b.ne	0x10079ce7c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x146c>
10079ce6c:     	ldr	x8, [x23, #0x8]
10079ce70:     	ldr	x8, [x8, #0x30]
10079ce74:     	mov	x0, x23
10079ce78:     	blr	x8
10079ce7c:     	cbz	x22, 0x10079e3f8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x29e8>
10079ce80:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079ce84:     	ldr	x0, [x8, #0x540]
10079ce88:     	mov	x1, x22
10079ce8c:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10079ce90:     	mov	x23, x0
10079ce94:     	ldr	x8, [x22]
10079ce98:     	subs	x8, x8, #0x1
10079ce9c:     	str	x8, [x22]
10079cea0:     	b.ne	0x10079ceb4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x14a4>
10079cea4:     	ldr	x8, [x22, #0x8]
10079cea8:     	ldr	x8, [x8, #0x30]
10079ceac:     	mov	x0, x22
10079ceb0:     	blr	x8
10079ceb4:     	cbz	w23, 0x10079e840 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2e30>
10079ceb8:     	cmn	w23, #0x1
10079cebc:     	b.eq	0x10079e3f8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x29e8>
10079cec0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079cec4:     	add	x8, x8, #0xf78
10079cec8:     	ldr	x2, [x8, #0x160]
10079cecc:     	ldr	x0, [sp, #0x118]
10079ced0:     	ldr	x1, [sp, #0xe8]
10079ced4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079ced8:     	cbz	x0, 0x10079e554 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2b44>
10079cedc:     	mov	x22, x0
10079cee0:     	ldr	x8, [sp, #0xc0]
10079cee4:     	mov	w9, #0x3e               ; =62
10079cee8:     	str	w9, [x8, #0x28]
10079ceec:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079cef0:     	ldr	x2, [x8, #0x550]
10079cef4:     	ldr	x0, [sp, #0x118]
10079cef8:     	mov	x1, x22
10079cefc:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10079cf00:     	mov	x27, x0
10079cf04:     	ldr	x8, [x22]
10079cf08:     	subs	x8, x8, #0x1
10079cf0c:     	str	x8, [x22]
10079cf10:     	b.ne	0x10079cf24 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1514>
10079cf14:     	ldr	x8, [x22, #0x8]
10079cf18:     	ldr	x8, [x8, #0x30]
10079cf1c:     	mov	x0, x22
10079cf20:     	blr	x8
10079cf24:     	cbz	x27, 0x10079e554 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2b44>
10079cf28:     	ldr	x8, [sp, #0xa8]
10079cf2c:     	cbz	x8, 0x10079cf54 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1544>
10079cf30:     	ldr	x9, [sp, #0xa8]
10079cf34:     	ldr	x8, [x9]
10079cf38:     	subs	x8, x8, #0x1
10079cf3c:     	str	x8, [x9]
10079cf40:     	b.ne	0x10079cf54 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1544>
10079cf44:     	ldr	x0, [sp, #0xa8]
10079cf48:     	ldr	x8, [x0, #0x8]
10079cf4c:     	ldr	x8, [x8, #0x30]
10079cf50:     	blr	x8
10079cf54:     	mov	x0, x27
10079cf58:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079cf5c:     	ldr	x1, [x1, #0x2c0]
10079cf60:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10079cf64:     	cmn	w0, #0x1
10079cf68:     	b.eq	0x10079e3d4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x29c4>
10079cf6c:     	cmp	w0, #0x0
10079cf70:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079cf74:     	ldr	x8, [x8, #0x3a0]
10079cf78:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079cf7c:     	ldr	x9, [x9, #0x380]
10079cf80:     	csel	x0, x9, x8, eq
10079cf84:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079cf88:     	cbz	w0, 0x10079e6f8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2ce8>
10079cf8c:     	cmn	w0, #0x1
10079cf90:     	b.eq	0x10079e3d4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x29c4>
10079cf94:     	mov	x0, x27
10079cf98:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079cf9c:     	cbz	w0, 0x10079d044 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1634>
10079cfa0:     	cmn	w0, #0x1
10079cfa4:     	b.eq	0x10079e3d4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x29c4>
10079cfa8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079cfac:     	ldr	x2, [x8, #0x558]
10079cfb0:     	ldr	x0, [sp, #0x118]
10079cfb4:     	mov	x1, x27
10079cfb8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079cfbc:     	cbz	x0, 0x10079e3d4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x29c4>
10079cfc0:     	mov	x23, x0
10079cfc4:     	ldr	x8, [sp, #0xc0]
10079cfc8:     	mov	w9, #0x3f               ; =63
10079cfcc:     	str	w9, [x8, #0x28]
10079cfd0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079cfd4:     	ldr	x2, [x8, #0x560]
10079cfd8:     	ldr	x0, [sp, #0x118]
10079cfdc:     	mov	x1, x23
10079cfe0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079cfe4:     	mov	x22, x0
10079cfe8:     	ldr	x8, [x23]
10079cfec:     	subs	x8, x8, #0x1
10079cff0:     	str	x8, [x23]
10079cff4:     	b.ne	0x10079d008 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x15f8>
10079cff8:     	ldr	x8, [x23, #0x8]
10079cffc:     	ldr	x8, [x8, #0x30]
10079d000:     	mov	x0, x23
10079d004:     	blr	x8
10079d008:     	cbz	x22, 0x10079e3d4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x29c4>
10079d00c:     	mov	x0, x22
10079d010:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079d014:     	mov	x23, x0
10079d018:     	ldr	x8, [x22]
10079d01c:     	subs	x8, x8, #0x1
10079d020:     	str	x8, [x22]
10079d024:     	b.ne	0x10079d038 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1628>
10079d028:     	ldr	x8, [x22, #0x8]
10079d02c:     	ldr	x8, [x8, #0x30]
10079d030:     	mov	x0, x22
10079d034:     	blr	x8
10079d038:     	cbz	w23, 0x10079e6f8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2ce8>
10079d03c:     	cmn	w23, #0x1
10079d040:     	b.eq	0x10079e3d4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x29c4>
10079d044:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079d048:     	add	x8, x8, #0xf78
10079d04c:     	ldr	x2, [x8, #0x160]
10079d050:     	ldr	x0, [sp, #0x118]
10079d054:     	ldr	x1, [sp, #0xe8]
10079d058:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079d05c:     	cbz	x0, 0x10079e63c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c2c>
10079d060:     	mov	x23, x0
10079d064:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079d068:     	ldr	x24, [x8, #0x570]
10079d06c:     	ldr	x20, [sp, #0x118]
10079d070:     	mov	x0, x20
10079d074:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10079d078:     	mov	x22, x0
10079d07c:     	ldr	x8, [sp, #0xc0]
10079d080:     	mov	w9, #0x41               ; =65
10079d084:     	str	w9, [x8, #0x28]
10079d088:     	stp	x24, x0, [x29, #-0x80]
10079d08c:     	sub	x2, x29, #0x80
10079d090:     	mov	x0, x20
10079d094:     	mov	x1, x23
10079d098:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10079d09c:     	mov	x28, x0
10079d0a0:     	ldr	x8, [x23]
10079d0a4:     	subs	x8, x8, #0x1
10079d0a8:     	str	x8, [x23]
10079d0ac:     	b.eq	0x10079d0c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x16b8>
10079d0b0:     	ldr	x8, [x22]
10079d0b4:     	subs	x8, x8, #0x1
10079d0b8:     	str	x8, [x22]
10079d0bc:     	b.eq	0x10079d0e8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x16d8>
10079d0c0:     	cbnz	x28, 0x10079d0fc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x16ec>
10079d0c4:     	b	0x10079e63c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c2c>
10079d0c8:     	ldr	x8, [x23, #0x8]
10079d0cc:     	ldr	x8, [x8, #0x30]
10079d0d0:     	mov	x0, x23
10079d0d4:     	blr	x8
10079d0d8:     	ldr	x8, [x22]
10079d0dc:     	subs	x8, x8, #0x1
10079d0e0:     	str	x8, [x22]
10079d0e4:     	b.ne	0x10079d0c0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x16b0>
10079d0e8:     	ldr	x8, [x22, #0x8]
10079d0ec:     	ldr	x8, [x8, #0x30]
10079d0f0:     	mov	x0, x22
10079d0f4:     	blr	x8
10079d0f8:     	cbz	x28, 0x10079e63c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c2c>
10079d0fc:     	ldr	x8, [sp, #0xa0]
10079d100:     	cbz	x8, 0x10079d128 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1718>
10079d104:     	ldr	x9, [sp, #0xa0]
10079d108:     	ldr	x8, [x9]
10079d10c:     	subs	x8, x8, #0x1
10079d110:     	str	x8, [x9]
10079d114:     	b.ne	0x10079d128 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1718>
10079d118:     	ldr	x0, [sp, #0xa0]
10079d11c:     	ldr	x8, [x0, #0x8]
10079d120:     	ldr	x8, [x8, #0x30]
10079d124:     	blr	x8
10079d128:     	mov	x0, x28
10079d12c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d130:     	ldr	x1, [x1, #0x98]
10079d134:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10079d138:     	cmn	w0, #0x1
10079d13c:     	b.eq	0x10079e6d4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2cc4>
10079d140:     	cmp	w0, #0x0
10079d144:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d148:     	ldr	x8, [x8, #0x3a0]
10079d14c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d150:     	ldr	x9, [x9, #0x380]
10079d154:     	csel	x0, x9, x8, eq
10079d158:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079d15c:     	cbz	w0, 0x10079e8ac <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2e9c>
10079d160:     	cmn	w0, #0x1
10079d164:     	b.eq	0x10079e6d4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2cc4>
10079d168:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079d16c:     	add	x8, x8, #0xf78
10079d170:     	ldr	x2, [x8, #0x160]
10079d174:     	ldr	x0, [sp, #0x118]
10079d178:     	mov	x1, x28
10079d17c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079d180:     	cbz	x0, 0x10079e5c0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2bb0>
10079d184:     	mov	x23, x0
10079d188:     	ldr	x8, [sp, #0xc0]
10079d18c:     	mov	w9, #0x44               ; =68
10079d190:     	str	w9, [x8, #0x28]
10079d194:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079d198:     	ldr	x2, [x8, #0x580]
10079d19c:     	ldr	x0, [sp, #0x118]
10079d1a0:     	mov	x1, x23
10079d1a4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079d1a8:     	mov	x22, x0
10079d1ac:     	ldr	x8, [x23]
10079d1b0:     	subs	x8, x8, #0x1
10079d1b4:     	str	x8, [x23]
10079d1b8:     	b.ne	0x10079d1cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x17bc>
10079d1bc:     	ldr	x8, [x23, #0x8]
10079d1c0:     	ldr	x8, [x8, #0x30]
10079d1c4:     	mov	x0, x23
10079d1c8:     	blr	x8
10079d1cc:     	cbz	x22, 0x10079e5c0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2bb0>
10079d1d0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079d1d4:     	ldr	x1, [x8, #0x588]
10079d1d8:     	mov	x0, x22
10079d1dc:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10079d1e0:     	mov	x23, x0
10079d1e4:     	ldr	x8, [x22]
10079d1e8:     	subs	x8, x8, #0x1
10079d1ec:     	str	x8, [x22]
10079d1f0:     	b.ne	0x10079d204 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x17f4>
10079d1f4:     	ldr	x8, [x22, #0x8]
10079d1f8:     	ldr	x8, [x8, #0x30]
10079d1fc:     	mov	x0, x22
10079d200:     	blr	x8
10079d204:     	cmp	w23, #0x1
10079d208:     	b.eq	0x10079d33c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x192c>
10079d20c:     	cmn	w23, #0x1
10079d210:     	b.eq	0x10079e5c0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2bb0>
10079d214:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079d218:     	add	x8, x8, #0xf78
10079d21c:     	ldr	x2, [x8, #0x160]
10079d220:     	ldr	x0, [sp, #0x118]
10079d224:     	mov	x1, x28
10079d228:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079d22c:     	cbz	x0, 0x10079e94c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2f3c>
10079d230:     	mov	x23, x0
10079d234:     	ldr	x8, [sp, #0xc0]
10079d238:     	mov	w9, #0x47               ; =71
10079d23c:     	str	w9, [x8, #0x28]
10079d240:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079d244:     	ldr	x2, [x8, #0x580]
10079d248:     	ldr	x0, [sp, #0x118]
10079d24c:     	mov	x1, x23
10079d250:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079d254:     	mov	x22, x0
10079d258:     	ldr	x8, [x23]
10079d25c:     	subs	x8, x8, #0x1
10079d260:     	str	x8, [x23]
10079d264:     	b.ne	0x10079d278 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1868>
10079d268:     	ldr	x8, [x23, #0x8]
10079d26c:     	ldr	x8, [x8, #0x30]
10079d270:     	mov	x0, x23
10079d274:     	blr	x8
10079d278:     	cbz	x22, 0x10079e94c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2f3c>
10079d27c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079d280:     	ldr	x1, [x8, #0x5a8]
10079d284:     	mov	x0, x22
10079d288:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10079d28c:     	mov	x23, x0
10079d290:     	ldr	x8, [x22]
10079d294:     	subs	x8, x8, #0x1
10079d298:     	str	x8, [x22]
10079d29c:     	b.ne	0x10079d2b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x18a0>
10079d2a0:     	ldr	x8, [x22, #0x8]
10079d2a4:     	ldr	x8, [x8, #0x30]
10079d2a8:     	mov	x0, x22
10079d2ac:     	blr	x8
10079d2b0:     	cmp	w23, #0x1
10079d2b4:     	b.ne	0x10079e944 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2f34>
10079d2b8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079d2bc:     	add	x8, x8, #0xf78
10079d2c0:     	ldr	x2, [x8, #0x160]
10079d2c4:     	ldr	x0, [sp, #0x118]
10079d2c8:     	mov	x1, x28
10079d2cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079d2d0:     	cbz	x0, 0x10079e970 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2f60>
10079d2d4:     	mov	x22, x0
10079d2d8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079d2dc:     	ldr	x23, [x8, #0x5a8]
10079d2e0:     	ldr	x20, [sp, #0x118]
10079d2e4:     	mov	x0, x20
10079d2e8:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10079d2ec:     	mov	x21, x0
10079d2f0:     	ldr	x8, [sp, #0xc0]
10079d2f4:     	mov	w9, #0x48               ; =72
10079d2f8:     	str	w9, [x8, #0x28]
10079d2fc:     	stp	x23, x0, [x29, #-0x80]
10079d300:     	sub	x2, x29, #0x80
10079d304:     	mov	x0, x20
10079d308:     	mov	x1, x22
10079d30c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10079d310:     	mov	x24, x0
10079d314:     	ldr	x8, [x22]
10079d318:     	subs	x8, x8, #0x1
10079d31c:     	str	x8, [x22]
10079d320:     	b.eq	0x10079d414 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1a04>
10079d324:     	ldr	x8, [x21]
10079d328:     	subs	x8, x8, #0x1
10079d32c:     	str	x8, [x21]
10079d330:     	b.eq	0x10079d434 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1a24>
10079d334:     	cbnz	x24, 0x10079d448 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1a38>
10079d338:     	b	0x10079e970 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2f60>
10079d33c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079d340:     	add	x8, x8, #0xf78
10079d344:     	ldr	x2, [x8, #0x160]
10079d348:     	ldr	x0, [sp, #0x118]
10079d34c:     	mov	x1, x28
10079d350:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079d354:     	cbz	x0, 0x10079e858 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2e48>
10079d358:     	mov	x23, x0
10079d35c:     	ldr	x8, [sp, #0xc0]
10079d360:     	mov	w9, #0x45               ; =69
10079d364:     	str	w9, [x8, #0x28]
10079d368:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079d36c:     	ldr	x2, [x8, #0x590]
10079d370:     	ldr	x0, [sp, #0x118]
10079d374:     	mov	x1, x23
10079d378:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079d37c:     	mov	x22, x0
10079d380:     	ldr	x8, [x23]
10079d384:     	subs	x8, x8, #0x1
10079d388:     	str	x8, [x23]
10079d38c:     	b.ne	0x10079d3a0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1990>
10079d390:     	ldr	x8, [x23, #0x8]
10079d394:     	ldr	x8, [x8, #0x30]
10079d398:     	mov	x0, x23
10079d39c:     	blr	x8
10079d3a0:     	cbz	x22, 0x10079e858 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2e48>
10079d3a4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079d3a8:     	ldr	x0, [x8, #0x598]
10079d3ac:     	mov	x1, x22
10079d3b0:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10079d3b4:     	mov	x23, x0
10079d3b8:     	ldr	x8, [x22]
10079d3bc:     	subs	x8, x8, #0x1
10079d3c0:     	str	x8, [x22]
10079d3c4:     	b.ne	0x10079d3d8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x19c8>
10079d3c8:     	ldr	x8, [x22, #0x8]
10079d3cc:     	ldr	x8, [x8, #0x30]
10079d3d0:     	mov	x0, x22
10079d3d4:     	blr	x8
10079d3d8:     	cbz	w23, 0x10079eeac <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x349c>
10079d3dc:     	cmn	w23, #0x1
10079d3e0:     	b.eq	0x10079e858 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2e48>
10079d3e4:     	ldr	x20, [sp, #0x118]
10079d3e8:     	mov	x0, x20
10079d3ec:     	bl	0x10079f868 <_CONSIDER_THREADING>
10079d3f0:     	ldr	x23, [sp, #0xe8]
10079d3f4:     	ldr	x1, [sp, #0x88]
10079d3f8:     	ldr	x8, [sp, #0xc8]
10079d3fc:     	mov	x9, x27
10079d400:     	mov	x10, x28
10079d404:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d408:     	ldr	x22, [x22, #0x98]
10079d40c:     	tbnz	w0, #0x0, 0x10079c4b4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0xaa4>
10079d410:     	b	0x10079eef8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x34e8>
10079d414:     	ldr	x8, [x22, #0x8]
10079d418:     	ldr	x8, [x8, #0x30]
10079d41c:     	mov	x0, x22
10079d420:     	blr	x8
10079d424:     	ldr	x8, [x21]
10079d428:     	subs	x8, x8, #0x1
10079d42c:     	str	x8, [x21]
10079d430:     	b.ne	0x10079d334 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1924>
10079d434:     	ldr	x8, [x21, #0x8]
10079d438:     	ldr	x8, [x8, #0x30]
10079d43c:     	mov	x0, x21
10079d440:     	blr	x8
10079d444:     	cbz	x24, 0x10079e970 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2f60>
10079d448:     	ldr	x8, [sp, #0x98]
10079d44c:     	cbz	x8, 0x10079d474 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1a64>
10079d450:     	ldr	x9, [sp, #0x98]
10079d454:     	ldr	x8, [x9]
10079d458:     	subs	x8, x8, #0x1
10079d45c:     	str	x8, [x9]
10079d460:     	b.ne	0x10079d474 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1a64>
10079d464:     	ldr	x0, [sp, #0x98]
10079d468:     	ldr	x8, [x0, #0x8]
10079d46c:     	ldr	x8, [x8, #0x30]
10079d470:     	blr	x8
10079d474:     	mov	x0, x24
10079d478:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d47c:     	ldr	x1, [x1, #0x98]
10079d480:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10079d484:     	cmn	w0, #0x1
10079d488:     	b.eq	0x10079ea78 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3068>
10079d48c:     	cmp	w0, #0x0
10079d490:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d494:     	ldr	x8, [x8, #0x3a0]
10079d498:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d49c:     	ldr	x9, [x9, #0x380]
10079d4a0:     	csel	x0, x9, x8, eq
10079d4a4:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079d4a8:     	cbz	w0, 0x10079ef20 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3510>
10079d4ac:     	cmn	w0, #0x1
10079d4b0:     	b.eq	0x10079ea78 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3068>
10079d4b4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079d4b8:     	add	x8, x8, #0xf78
10079d4bc:     	ldr	x2, [x8, #0x160]
10079d4c0:     	ldr	x0, [sp, #0x118]
10079d4c4:     	mov	x1, x24
10079d4c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079d4cc:     	cbz	x0, 0x10079eaa0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3090>
10079d4d0:     	mov	x22, x0
10079d4d4:     	ldr	x8, [sp, #0xc0]
10079d4d8:     	mov	w9, #0x4b               ; =75
10079d4dc:     	str	w9, [x8, #0x28]
10079d4e0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079d4e4:     	ldr	x2, [x8, #0x5b8]
10079d4e8:     	ldr	x0, [sp, #0x118]
10079d4ec:     	mov	x1, x22
10079d4f0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079d4f4:     	mov	x23, x0
10079d4f8:     	ldr	x8, [x22]
10079d4fc:     	subs	x8, x8, #0x1
10079d500:     	str	x8, [x22]
10079d504:     	b.ne	0x10079d518 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1b08>
10079d508:     	ldr	x8, [x22, #0x8]
10079d50c:     	ldr	x8, [x8, #0x30]
10079d510:     	mov	x0, x22
10079d514:     	blr	x8
10079d518:     	cbz	x23, 0x10079eaa0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3090>
10079d51c:     	ldr	x20, [sp, #0x118]
10079d520:     	mov	x0, x20
10079d524:     	mov	w1, #0x2                ; =2
10079d528:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10079d52c:     	mov	x21, x0
10079d530:     	str	x23, [x0, #0x18]
10079d534:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079d538:     	add	x8, x8, #0xf78
10079d53c:     	ldr	x2, [x8, #0x160]
10079d540:     	mov	x0, x20
10079d544:     	mov	x1, x24
10079d548:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079d54c:     	cbz	x0, 0x10079ee2c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x341c>
10079d550:     	mov	x22, x0
10079d554:     	ldr	x8, [sp, #0xc0]
10079d558:     	mov	w9, #0x4b               ; =75
10079d55c:     	str	w9, [x8, #0x28]
10079d560:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079d564:     	ldr	x2, [x8, #0x5c0]
10079d568:     	ldr	x0, [sp, #0x118]
10079d56c:     	mov	x1, x22
10079d570:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079d574:     	mov	x20, x0
10079d578:     	ldr	x8, [x22]
10079d57c:     	subs	x8, x8, #0x1
10079d580:     	str	x8, [x22]
10079d584:     	b.ne	0x10079d598 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1b88>
10079d588:     	ldr	x8, [x22, #0x8]
10079d58c:     	ldr	x8, [x8, #0x30]
10079d590:     	mov	x0, x22
10079d594:     	blr	x8
10079d598:     	cbz	x20, 0x10079ee2c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x341c>
10079d59c:     	str	x20, [x21, #0x20]
10079d5a0:     	mov	x0, x21
10079d5a4:     	bl	0x10079f590 <_MAKE_ITERATOR_INFALLIBLE>
10079d5a8:     	mov	x20, x0
10079d5ac:     	ldr	x8, [x21]
10079d5b0:     	subs	x8, x8, #0x1
10079d5b4:     	str	x8, [x21]
10079d5b8:     	b.ne	0x10079d5cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1bbc>
10079d5bc:     	ldr	x8, [x21, #0x8]
10079d5c0:     	ldr	x8, [x8, #0x30]
10079d5c4:     	mov	x0, x21
10079d5c8:     	blr	x8
10079d5cc:     	sub	x1, x29, #0xa0
10079d5d0:     	ldr	x0, [sp, #0x118]
10079d5d4:     	mov	x2, x20
10079d5d8:     	mov	w3, #0x0                ; =0
10079d5dc:     	bl	0x10079f674 <_UNPACK_NEXT>
10079d5e0:     	mov	x21, x0
10079d5e4:     	cbz	x0, 0x10079ef68 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3558>
10079d5e8:     	sub	x1, x29, #0xa0
10079d5ec:     	ldr	x0, [sp, #0x118]
10079d5f0:     	mov	x2, x20
10079d5f4:     	mov	w3, #0x1                ; =1
10079d5f8:     	bl	0x10079f674 <_UNPACK_NEXT>
10079d5fc:     	mov	x23, x0
10079d600:     	cbz	x0, 0x10079ef6c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x355c>
10079d604:     	sub	x1, x29, #0xa0
10079d608:     	ldr	x0, [sp, #0x118]
10079d60c:     	mov	x2, x20
10079d610:     	bl	0x10079f6dc <_UNPACK_ITERATOR_CHECK>
10079d614:     	tbz	w0, #0x0, 0x10079ef6c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x355c>
10079d618:     	ldr	x8, [x20]
10079d61c:     	subs	x8, x8, #0x1
10079d620:     	str	x8, [x20]
10079d624:     	b.ne	0x10079d638 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1c28>
10079d628:     	ldr	x8, [x20, #0x8]
10079d62c:     	ldr	x8, [x8, #0x30]
10079d630:     	mov	x0, x20
10079d634:     	blr	x8
10079d638:     	ldr	x8, [x21]
10079d63c:     	add	x8, x8, #0x1
10079d640:     	str	x8, [x21]
10079d644:     	ldr	x8, [sp, #0x100]
10079d648:     	cbz	x8, 0x10079d670 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1c60>
10079d64c:     	ldr	x9, [sp, #0x100]
10079d650:     	ldr	x8, [x9]
10079d654:     	subs	x8, x8, #0x1
10079d658:     	str	x8, [x9]
10079d65c:     	b.ne	0x10079d670 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1c60>
10079d660:     	ldr	x0, [sp, #0x100]
10079d664:     	ldr	x8, [x0, #0x8]
10079d668:     	ldr	x8, [x8, #0x30]
10079d66c:     	blr	x8
10079d670:     	ldr	x8, [x21]
10079d674:     	subs	x8, x8, #0x1
10079d678:     	str	x8, [x21]
10079d67c:     	b.ne	0x10079d690 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1c80>
10079d680:     	ldr	x8, [x21, #0x8]
10079d684:     	ldr	x8, [x8, #0x30]
10079d688:     	mov	x0, x21
10079d68c:     	blr	x8
10079d690:     	ldr	x8, [x23]
10079d694:     	add	x8, x8, #0x1
10079d698:     	str	x8, [x23]
10079d69c:     	ldr	x8, [sp, #0x108]
10079d6a0:     	cbz	x8, 0x10079d6c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1cb8>
10079d6a4:     	ldr	x9, [sp, #0x108]
10079d6a8:     	ldr	x8, [x9]
10079d6ac:     	subs	x8, x8, #0x1
10079d6b0:     	str	x8, [x9]
10079d6b4:     	b.ne	0x10079d6c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1cb8>
10079d6b8:     	ldr	x0, [sp, #0x108]
10079d6bc:     	ldr	x8, [x0, #0x8]
10079d6c0:     	ldr	x8, [x8, #0x30]
10079d6c4:     	blr	x8
10079d6c8:     	ldr	x8, [x23]
10079d6cc:     	subs	x8, x8, #0x1
10079d6d0:     	str	x8, [x23]
10079d6d4:     	b.ne	0x10079d6e8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1cd8>
10079d6d8:     	ldr	x8, [x23, #0x8]
10079d6dc:     	ldr	x8, [x8, #0x30]
10079d6e0:     	mov	x0, x23
10079d6e4:     	blr	x8
10079d6e8:     	mov	x0, x21
10079d6ec:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d6f0:     	ldr	x1, [x1, #0x230]
10079d6f4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10079d6f8:     	cmn	w0, #0x1
10079d6fc:     	b.eq	0x10079e994 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2f84>
10079d700:     	cmp	w0, #0x0
10079d704:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d708:     	ldr	x8, [x8, #0x3a0]
10079d70c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d710:     	ldr	x9, [x9, #0x380]
10079d714:     	csel	x0, x9, x8, eq
10079d718:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079d71c:     	cbz	w0, 0x10079ee7c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x346c>
10079d720:     	cmn	w0, #0x1
10079d724:     	b.eq	0x10079e994 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2f84>
10079d728:     	ldr	x0, [sp, #0x118]
10079d72c:     	mov	x1, x21
10079d730:     	bl	0x10256fa2c <_BUILTIN_LEN>
10079d734:     	cbz	x0, 0x10079f020 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3610>
10079d738:     	mov	x20, x0
10079d73c:     	mov	w1, #0x1                ; =1
10079d740:     	bl	0x10243a238 <_RICH_COMPARE_GE_CBOOL_LONG_DIGIT>
10079d744:     	mov	x26, x0
10079d748:     	cmp	w0, #0x0
10079d74c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d750:     	ldr	x8, [x8, #0x3a0]
10079d754:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d758:     	ldr	x9, [x9, #0x380]
10079d75c:     	csel	x25, x8, x9, ne
10079d760:     	ldr	x8, [x25]
10079d764:     	add	x8, x8, #0x1
10079d768:     	str	x8, [x25]
10079d76c:     	mov	x0, x25
10079d770:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079d774:     	mov	x22, x25
10079d778:     	cbz	w0, 0x10079d7a8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1d98>
10079d77c:     	cmn	w0, #0x1
10079d780:     	b.eq	0x10079f0bc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x36ac>
10079d784:     	mov	x0, x20
10079d788:     	mov	w1, #0x100              ; =256
10079d78c:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
10079d790:     	cmp	w0, #0x0
10079d794:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d798:     	ldr	x8, [x8, #0x3a0]
10079d79c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d7a0:     	ldr	x9, [x9, #0x380]
10079d7a4:     	csel	x22, x8, x9, ne
10079d7a8:     	ldr	x8, [x22]
10079d7ac:     	add	x8, x8, #0x1
10079d7b0:     	str	x8, [x22]
10079d7b4:     	ldr	x8, [x20]
10079d7b8:     	subs	x8, x8, #0x1
10079d7bc:     	str	x8, [x20]
10079d7c0:     	b.ne	0x10079d7d4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1dc4>
10079d7c4:     	ldr	x8, [x20, #0x8]
10079d7c8:     	ldr	x8, [x8, #0x30]
10079d7cc:     	mov	x0, x20
10079d7d0:     	blr	x8
10079d7d4:     	ldr	x8, [x25]
10079d7d8:     	subs	x8, x8, #0x1
10079d7dc:     	str	x8, [x25]
10079d7e0:     	b.ne	0x10079d80c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1dfc>
10079d7e4:     	cmp	w26, #0x0
10079d7e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d7ec:     	ldr	x8, [x8, #0x3a0]
10079d7f0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d7f4:     	ldr	x9, [x9, #0x380]
10079d7f8:     	csel	x8, x8, x9, ne
10079d7fc:     	ldr	x8, [x8, #0x8]
10079d800:     	ldr	x8, [x8, #0x30]
10079d804:     	mov	x0, x25
10079d808:     	blr	x8
10079d80c:     	mov	x0, x22
10079d810:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079d814:     	mov	x25, x0
10079d818:     	ldr	x8, [x22]
10079d81c:     	subs	x8, x8, #0x1
10079d820:     	str	x8, [x22]
10079d824:     	b.ne	0x10079d838 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1e28>
10079d828:     	ldr	x8, [x22, #0x8]
10079d82c:     	ldr	x8, [x8, #0x30]
10079d830:     	mov	x0, x22
10079d834:     	blr	x8
10079d838:     	cmn	w25, #0x1
10079d83c:     	b.eq	0x10079e994 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2f84>
10079d840:     	cbz	w25, 0x10079ee7c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x346c>
10079d844:     	mov	x0, x23
10079d848:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d84c:     	ldr	x1, [x1, #0x230]
10079d850:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10079d854:     	cmn	w0, #0x1
10079d858:     	b.eq	0x10079ee08 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x33f8>
10079d85c:     	cmp	w0, #0x0
10079d860:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d864:     	ldr	x8, [x8, #0x3a0]
10079d868:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d86c:     	ldr	x9, [x9, #0x380]
10079d870:     	csel	x0, x9, x8, eq
10079d874:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079d878:     	cbz	w0, 0x10079e5f4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2be4>
10079d87c:     	cmn	w0, #0x1
10079d880:     	b.eq	0x10079ee08 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x33f8>
10079d884:     	ldr	x0, [sp, #0x118]
10079d888:     	mov	x1, x23
10079d88c:     	bl	0x10256fa2c <_BUILTIN_LEN>
10079d890:     	cbz	x0, 0x10079ee08 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x33f8>
10079d894:     	mov	x22, x0
10079d898:     	mov	w1, #0x800              ; =2048
10079d89c:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
10079d8a0:     	mov	x25, x0
10079d8a4:     	ldr	x8, [x22]
10079d8a8:     	subs	x8, x8, #0x1
10079d8ac:     	str	x8, [x22]
10079d8b0:     	b.eq	0x10079d8bc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1eac>
10079d8b4:     	cbz	w25, 0x10079d8d0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1ec0>
10079d8b8:     	b	0x10079e5f4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2be4>
10079d8bc:     	ldr	x8, [x22, #0x8]
10079d8c0:     	ldr	x8, [x8, #0x30]
10079d8c4:     	mov	x0, x22
10079d8c8:     	blr	x8
10079d8cc:     	tbnz	w25, #0x0, 0x10079e5f4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2be4>
10079d8d0:     	mov	x0, #0x0                ; =0
10079d8d4:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
10079d8d8:     	str	x0, [sp, #0x100]
10079d8dc:     	ldr	x8, [sp, #0xe0]
10079d8e0:     	cbz	x8, 0x10079d908 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1ef8>
10079d8e4:     	ldr	x9, [sp, #0xe0]
10079d8e8:     	ldr	x8, [x9]
10079d8ec:     	subs	x8, x8, #0x1
10079d8f0:     	str	x8, [x9]
10079d8f4:     	b.ne	0x10079d908 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1ef8>
10079d8f8:     	ldr	x0, [sp, #0xe0]
10079d8fc:     	ldr	x8, [x0, #0x8]
10079d900:     	ldr	x8, [x8, #0x30]
10079d904:     	blr	x8
10079d908:     	mov	x0, x21
10079d90c:     	bl	0x10249c9bc <_MAKE_ITERATOR>
10079d910:     	str	x0, [sp, #0x108]
10079d914:     	cbz	x0, 0x10079f094 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3684>
10079d918:     	mov	x25, #0x0               ; =0
10079d91c:     	ldr	x8, [sp, #0x108]
10079d920:     	ldr	x8, [x8, #0x8]
10079d924:     	ldr	x8, [x8, #0xe0]
10079d928:     	cbz	x8, 0x10079dd64 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2354>
10079d92c:     	ldr	x0, [sp, #0x108]
10079d930:     	blr	x8
10079d934:     	cbz	x0, 0x10079dd74 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2364>
10079d938:     	mov	x26, x0
10079d93c:     	cbz	x25, 0x10079d960 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1f50>
10079d940:     	ldr	x8, [x25]
10079d944:     	subs	x8, x8, #0x1
10079d948:     	str	x8, [x25]
10079d94c:     	b.ne	0x10079d960 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1f50>
10079d950:     	ldr	x8, [x25, #0x8]
10079d954:     	ldr	x8, [x8, #0x30]
10079d958:     	mov	x0, x25
10079d95c:     	blr	x8
10079d960:     	ldr	x8, [x26]
10079d964:     	add	x8, x8, #0x1
10079d968:     	str	x8, [x26]
10079d96c:     	ldr	x8, [sp, #0x90]
10079d970:     	cbz	x8, 0x10079d998 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1f88>
10079d974:     	ldr	x9, [sp, #0x90]
10079d978:     	ldr	x8, [x9]
10079d97c:     	subs	x8, x8, #0x1
10079d980:     	str	x8, [x9]
10079d984:     	b.ne	0x10079d998 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1f88>
10079d988:     	ldr	x0, [sp, #0x90]
10079d98c:     	ldr	x8, [x0, #0x8]
10079d990:     	ldr	x8, [x8, #0x30]
10079d994:     	blr	x8
10079d998:     	mov	x0, x26
10079d99c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d9a0:     	ldr	x1, [x1, #0x98]
10079d9a4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10079d9a8:     	cmn	w0, #0x1
10079d9ac:     	b.eq	0x10079e664 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c54>
10079d9b0:     	cmp	w0, #0x0
10079d9b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d9b8:     	ldr	x8, [x8, #0x3a0]
10079d9bc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079d9c0:     	ldr	x9, [x9, #0x380]
10079d9c4:     	csel	x0, x9, x8, eq
10079d9c8:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079d9cc:     	cbz	w0, 0x10079e9b4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2fa4>
10079d9d0:     	cmn	w0, #0x1
10079d9d4:     	b.eq	0x10079e664 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c54>
10079d9d8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079d9dc:     	add	x8, x8, #0xf78
10079d9e0:     	ldr	x2, [x8, #0x160]
10079d9e4:     	ldr	x0, [sp, #0x118]
10079d9e8:     	mov	x1, x26
10079d9ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079d9f0:     	cbz	x0, 0x10079e664 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c54>
10079d9f4:     	mov	x25, x0
10079d9f8:     	ldr	x8, [sp, #0xc0]
10079d9fc:     	mov	w9, #0x52               ; =82
10079da00:     	str	w9, [x8, #0x28]
10079da04:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079da08:     	ldr	x2, [x8, #0x5d8]
10079da0c:     	ldr	x0, [sp, #0x118]
10079da10:     	mov	x1, x25
10079da14:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079da18:     	mov	x22, x0
10079da1c:     	ldr	x8, [x25]
10079da20:     	subs	x8, x8, #0x1
10079da24:     	str	x8, [x25]
10079da28:     	b.ne	0x10079da3c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x202c>
10079da2c:     	ldr	x8, [x25, #0x8]
10079da30:     	ldr	x8, [x8, #0x30]
10079da34:     	mov	x0, x25
10079da38:     	blr	x8
10079da3c:     	cbz	x22, 0x10079e664 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c54>
10079da40:     	mov	x0, x22
10079da44:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079da48:     	ldr	x1, [x1, #0x2c0]
10079da4c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10079da50:     	mov	x25, x0
10079da54:     	ldr	x8, [x22]
10079da58:     	subs	x8, x8, #0x1
10079da5c:     	str	x8, [x22]
10079da60:     	b.ne	0x10079da74 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2064>
10079da64:     	ldr	x8, [x22, #0x8]
10079da68:     	ldr	x8, [x8, #0x30]
10079da6c:     	mov	x0, x22
10079da70:     	blr	x8
10079da74:     	cmn	w25, #0x1
10079da78:     	b.eq	0x10079e664 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c54>
10079da7c:     	cmp	w25, #0x0
10079da80:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079da84:     	ldr	x8, [x8, #0x3a0]
10079da88:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079da8c:     	ldr	x9, [x9, #0x380]
10079da90:     	csel	x0, x9, x8, eq
10079da94:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079da98:     	cbz	w0, 0x10079e9b4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2fa4>
10079da9c:     	cmn	w0, #0x1
10079daa0:     	b.eq	0x10079e664 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c54>
10079daa4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079daa8:     	ldr	x2, [x8, #0x4e0]
10079daac:     	ldr	x0, [sp, #0x118]
10079dab0:     	mov	x1, x26
10079dab4:     	bl	0x10079f904 <_LOOKUP_SUBSCRIPT>
10079dab8:     	cbz	x0, 0x10079e664 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c54>
10079dabc:     	mov	x22, x0
10079dac0:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079dac4:     	mov	x25, x0
10079dac8:     	ldr	x8, [x22]
10079dacc:     	subs	x8, x8, #0x1
10079dad0:     	str	x8, [x22]
10079dad4:     	b.ne	0x10079dae8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x20d8>
10079dad8:     	ldr	x8, [x22, #0x8]
10079dadc:     	ldr	x8, [x8, #0x30]
10079dae0:     	mov	x0, x22
10079dae4:     	blr	x8
10079dae8:     	cbz	w25, 0x10079e9b4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2fa4>
10079daec:     	cmn	w25, #0x1
10079daf0:     	b.eq	0x10079e664 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c54>
10079daf4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079daf8:     	add	x8, x8, #0xf78
10079dafc:     	ldr	x2, [x8, #0x160]
10079db00:     	ldr	x0, [sp, #0x118]
10079db04:     	mov	x1, x26
10079db08:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079db0c:     	cbz	x0, 0x10079e664 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c54>
10079db10:     	mov	x25, x0
10079db14:     	ldr	x8, [sp, #0xc0]
10079db18:     	mov	w9, #0x52               ; =82
10079db1c:     	str	w9, [x8, #0x28]
10079db20:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079db24:     	ldr	x2, [x8, #0x5e0]
10079db28:     	ldr	x0, [sp, #0x118]
10079db2c:     	mov	x1, x25
10079db30:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079db34:     	mov	x22, x0
10079db38:     	ldr	x8, [x25]
10079db3c:     	subs	x8, x8, #0x1
10079db40:     	str	x8, [x25]
10079db44:     	b.ne	0x10079db58 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2148>
10079db48:     	ldr	x8, [x25, #0x8]
10079db4c:     	ldr	x8, [x8, #0x30]
10079db50:     	mov	x0, x25
10079db54:     	blr	x8
10079db58:     	cbz	x22, 0x10079e664 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c54>
10079db5c:     	mov	x0, x22
10079db60:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079db64:     	ldr	x1, [x1, #0x2c0]
10079db68:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10079db6c:     	mov	x25, x0
10079db70:     	ldr	x8, [x22]
10079db74:     	subs	x8, x8, #0x1
10079db78:     	str	x8, [x22]
10079db7c:     	b.ne	0x10079db90 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2180>
10079db80:     	ldr	x8, [x22, #0x8]
10079db84:     	ldr	x8, [x8, #0x30]
10079db88:     	mov	x0, x22
10079db8c:     	blr	x8
10079db90:     	cmn	w25, #0x1
10079db94:     	b.eq	0x10079e664 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c54>
10079db98:     	cmp	w25, #0x0
10079db9c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079dba0:     	ldr	x8, [x8, #0x3a0]
10079dba4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079dba8:     	ldr	x9, [x9, #0x380]
10079dbac:     	csel	x0, x9, x8, eq
10079dbb0:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079dbb4:     	cbz	w0, 0x10079e9b4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2fa4>
10079dbb8:     	cmn	w0, #0x1
10079dbbc:     	b.eq	0x10079e664 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c54>
10079dbc0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079dbc4:     	add	x8, x8, #0xf78
10079dbc8:     	ldr	x2, [x8, #0x298]
10079dbcc:     	ldr	x0, [sp, #0x118]
10079dbd0:     	mov	x1, x26
10079dbd4:     	bl	0x10079f904 <_LOOKUP_SUBSCRIPT>
10079dbd8:     	cbz	x0, 0x10079e664 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c54>
10079dbdc:     	mov	x22, x0
10079dbe0:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079dbe4:     	mov	x25, x0
10079dbe8:     	ldr	x8, [x22]
10079dbec:     	subs	x8, x8, #0x1
10079dbf0:     	str	x8, [x22]
10079dbf4:     	b.ne	0x10079dc08 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x21f8>
10079dbf8:     	ldr	x8, [x22, #0x8]
10079dbfc:     	ldr	x8, [x8, #0x30]
10079dc00:     	mov	x0, x22
10079dc04:     	blr	x8
10079dc08:     	cbz	w25, 0x10079e9b4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2fa4>
10079dc0c:     	cmn	w25, #0x1
10079dc10:     	b.eq	0x10079e664 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c54>
10079dc14:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079dc18:     	ldr	x2, [x8, #0x4e0]
10079dc1c:     	ldr	x0, [sp, #0x118]
10079dc20:     	mov	x1, x26
10079dc24:     	bl	0x10079f904 <_LOOKUP_SUBSCRIPT>
10079dc28:     	cbz	x0, 0x10079f04c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x363c>
10079dc2c:     	mov	x22, x0
10079dc30:     	ldr	x8, [sp, #0x100]
10079dc34:     	cbz	x8, 0x10079f160 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3750>
10079dc38:     	ldr	x0, [sp, #0x100]
10079dc3c:     	mov	x1, x22
10079dc40:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
10079dc44:     	mov	x25, x0
10079dc48:     	ldr	x8, [x22]
10079dc4c:     	subs	x8, x8, #0x1
10079dc50:     	str	x8, [x22]
10079dc54:     	b.ne	0x10079dc68 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2258>
10079dc58:     	ldr	x8, [x22, #0x8]
10079dc5c:     	ldr	x8, [x8, #0x30]
10079dc60:     	mov	x0, x22
10079dc64:     	blr	x8
10079dc68:     	cmp	w25, #0x1
10079dc6c:     	b.eq	0x10079f1e0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x37d0>
10079dc70:     	cmn	w25, #0x1
10079dc74:     	b.eq	0x10079f04c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x363c>
10079dc78:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079dc7c:     	ldr	x2, [x8, #0x508]
10079dc80:     	ldr	x0, [sp, #0x118]
10079dc84:     	ldr	x1, [sp, #0x100]
10079dc88:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079dc8c:     	cbz	x0, 0x10079f070 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3660>
10079dc90:     	mov	x22, x0
10079dc94:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079dc98:     	ldr	x2, [x8, #0x4e0]
10079dc9c:     	ldr	x0, [sp, #0x118]
10079dca0:     	mov	x1, x26
10079dca4:     	bl	0x10079f904 <_LOOKUP_SUBSCRIPT>
10079dca8:     	cbz	x0, 0x10079f1f8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x37e8>
10079dcac:     	mov	x20, x0
10079dcb0:     	ldr	x8, [sp, #0xc0]
10079dcb4:     	mov	w9, #0x56               ; =86
10079dcb8:     	str	w9, [x8, #0x28]
10079dcbc:     	ldr	x0, [sp, #0x118]
10079dcc0:     	mov	x1, x22
10079dcc4:     	mov	x2, x20
10079dcc8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079dccc:     	mov	x25, x0
10079dcd0:     	ldr	x8, [x22]
10079dcd4:     	subs	x8, x8, #0x1
10079dcd8:     	str	x8, [x22]
10079dcdc:     	b.eq	0x10079dcf8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x22e8>
10079dce0:     	ldr	x8, [x20]
10079dce4:     	subs	x8, x8, #0x1
10079dce8:     	str	x8, [x20]
10079dcec:     	b.eq	0x10079dd18 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2308>
10079dcf0:     	cbnz	x25, 0x10079dd2c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x231c>
10079dcf4:     	b	0x10079f070 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3660>
10079dcf8:     	ldr	x8, [x22, #0x8]
10079dcfc:     	ldr	x8, [x8, #0x30]
10079dd00:     	mov	x0, x22
10079dd04:     	blr	x8
10079dd08:     	ldr	x8, [x20]
10079dd0c:     	subs	x8, x8, #0x1
10079dd10:     	str	x8, [x20]
10079dd14:     	b.ne	0x10079dcf0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x22e0>
10079dd18:     	ldr	x8, [x20, #0x8]
10079dd1c:     	ldr	x8, [x8, #0x30]
10079dd20:     	mov	x0, x20
10079dd24:     	blr	x8
10079dd28:     	cbz	x25, 0x10079f070 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3660>
10079dd2c:     	ldr	x8, [x25]
10079dd30:     	subs	x8, x8, #0x1
10079dd34:     	str	x8, [x25]
10079dd38:     	b.ne	0x10079dd4c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x233c>
10079dd3c:     	ldr	x8, [x25, #0x8]
10079dd40:     	ldr	x8, [x8, #0x30]
10079dd44:     	mov	x0, x25
10079dd48:     	blr	x8
10079dd4c:     	ldr	x0, [sp, #0x118]
10079dd50:     	bl	0x10079f868 <_CONSIDER_THREADING>
10079dd54:     	mov	x25, x26
10079dd58:     	str	x26, [sp, #0x90]
10079dd5c:     	tbnz	w0, #0x0, 0x10079d91c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x1f0c>
10079dd60:     	b	0x10079f22c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x381c>
10079dd64:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10079dd68:     	add	x0, x0, #0x9c7
10079dd6c:     	ldr	x1, [sp, #0x108]
10079dd70:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10079dd74:     	ldr	x0, [sp, #0x118]
10079dd78:     	bl	0x10079f478 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10079dd7c:     	tbz	w0, #0x0, 0x10079f278 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3868>
10079dd80:     	cbz	x25, 0x10079dda4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2394>
10079dd84:     	ldr	x8, [x25]
10079dd88:     	subs	x8, x8, #0x1
10079dd8c:     	str	x8, [x25]
10079dd90:     	b.ne	0x10079dda4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2394>
10079dd94:     	ldr	x8, [x25, #0x8]
10079dd98:     	ldr	x8, [x8, #0x30]
10079dd9c:     	mov	x0, x25
10079dda0:     	blr	x8
10079dda4:     	ldr	x9, [sp, #0x108]
10079dda8:     	ldr	x8, [x9]
10079ddac:     	subs	x8, x8, #0x1
10079ddb0:     	str	x8, [x9]
10079ddb4:     	b.ne	0x10079ddc8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x23b8>
10079ddb8:     	ldr	x0, [sp, #0x108]
10079ddbc:     	ldr	x8, [x0, #0x8]
10079ddc0:     	ldr	x8, [x8, #0x30]
10079ddc4:     	blr	x8
10079ddc8:     	mov	x0, x23
10079ddcc:     	bl	0x10249c9bc <_MAKE_ITERATOR>
10079ddd0:     	cbz	x0, 0x10079f414 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3a04>
10079ddd4:     	mov	x26, x0
10079ddd8:     	mov	x20, #0x0               ; =0
10079dddc:     	ldr	x8, [x26, #0x8]
10079dde0:     	ldr	x8, [x8, #0xe0]
10079dde4:     	cbz	x8, 0x10079dffc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x25ec>
10079dde8:     	mov	x0, x26
10079ddec:     	blr	x8
10079ddf0:     	cbz	x0, 0x10079e00c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x25fc>
10079ddf4:     	mov	x25, x0
10079ddf8:     	cbz	x20, 0x10079de1c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x240c>
10079ddfc:     	ldr	x8, [x20]
10079de00:     	subs	x8, x8, #0x1
10079de04:     	str	x8, [x20]
10079de08:     	b.ne	0x10079de1c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x240c>
10079de0c:     	ldr	x8, [x20, #0x8]
10079de10:     	ldr	x8, [x8, #0x30]
10079de14:     	mov	x0, x20
10079de18:     	blr	x8
10079de1c:     	ldr	x8, [x25]
10079de20:     	add	x8, x8, #0x1
10079de24:     	str	x8, [x25]
10079de28:     	ldr	x8, [sp, #0xd8]
10079de2c:     	cbz	x8, 0x10079de54 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2444>
10079de30:     	ldr	x9, [sp, #0xd8]
10079de34:     	ldr	x8, [x9]
10079de38:     	subs	x8, x8, #0x1
10079de3c:     	str	x8, [x9]
10079de40:     	b.ne	0x10079de54 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2444>
10079de44:     	ldr	x0, [sp, #0xd8]
10079de48:     	ldr	x8, [x0, #0x8]
10079de4c:     	ldr	x8, [x8, #0x30]
10079de50:     	blr	x8
10079de54:     	mov	x0, x25
10079de58:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079de5c:     	ldr	x1, [x1, #0x98]
10079de60:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10079de64:     	cmn	w0, #0x1
10079de68:     	b.eq	0x10079f250 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3840>
10079de6c:     	cmp	w0, #0x0
10079de70:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079de74:     	ldr	x8, [x8, #0x3a0]
10079de78:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079de7c:     	ldr	x9, [x9, #0x380]
10079de80:     	csel	x0, x9, x8, eq
10079de84:     	bl	0x10079b26c <_CHECK_IF_TRUE>
10079de88:     	cbz	w0, 0x10079f2d0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x38c0>
10079de8c:     	cmn	w0, #0x1
10079de90:     	b.eq	0x10079f250 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3840>
10079de94:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079de98:     	add	x8, x8, #0xf78
10079de9c:     	ldr	x2, [x8, #0x160]
10079dea0:     	ldr	x0, [sp, #0x118]
10079dea4:     	mov	x1, x25
10079dea8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079deac:     	cbz	x0, 0x10079f250 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3840>
10079deb0:     	mov	x20, x0
10079deb4:     	ldr	x8, [sp, #0xc0]
10079deb8:     	mov	w9, #0x58               ; =88
10079debc:     	str	w9, [x8, #0x28]
10079dec0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079dec4:     	ldr	x2, [x8, #0x600]
10079dec8:     	ldr	x0, [sp, #0x118]
10079decc:     	mov	x1, x20
10079ded0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079ded4:     	mov	x22, x0
10079ded8:     	ldr	x8, [x20]
10079dedc:     	subs	x8, x8, #0x1
10079dee0:     	str	x8, [x20]
10079dee4:     	b.ne	0x10079def8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x24e8>
10079dee8:     	ldr	x8, [x20, #0x8]
10079deec:     	ldr	x8, [x8, #0x30]
10079def0:     	mov	x0, x20
10079def4:     	blr	x8
10079def8:     	cbz	x22, 0x10079f250 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3840>
10079defc:     	ldr	x8, [sp, #0x100]
10079df00:     	cbz	x8, 0x10079f374 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3964>
10079df04:     	ldr	x0, [sp, #0x100]
10079df08:     	mov	x1, x22
10079df0c:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
10079df10:     	mov	x20, x0
10079df14:     	ldr	x8, [x22]
10079df18:     	subs	x8, x8, #0x1
10079df1c:     	str	x8, [x22]
10079df20:     	b.ne	0x10079df34 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2524>
10079df24:     	ldr	x8, [x22, #0x8]
10079df28:     	ldr	x8, [x8, #0x30]
10079df2c:     	mov	x0, x22
10079df30:     	blr	x8
10079df34:     	cbz	w20, 0x10079f2d0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x38c0>
10079df38:     	cmn	w20, #0x1
10079df3c:     	b.eq	0x10079f250 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3840>
10079df40:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079df44:     	add	x8, x8, #0xf78
10079df48:     	ldr	x2, [x8, #0x160]
10079df4c:     	ldr	x0, [sp, #0x118]
10079df50:     	mov	x1, x25
10079df54:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079df58:     	cbz	x0, 0x10079f250 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3840>
10079df5c:     	mov	x20, x0
10079df60:     	ldr	x8, [sp, #0xc0]
10079df64:     	mov	w9, #0x58               ; =88
10079df68:     	str	w9, [x8, #0x28]
10079df6c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079df70:     	ldr	x2, [x8, #0x608]
10079df74:     	ldr	x0, [sp, #0x118]
10079df78:     	mov	x1, x20
10079df7c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079df80:     	mov	x22, x0
10079df84:     	ldr	x8, [x20]
10079df88:     	subs	x8, x8, #0x1
10079df8c:     	str	x8, [x20]
10079df90:     	b.ne	0x10079dfa4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2594>
10079df94:     	ldr	x8, [x20, #0x8]
10079df98:     	ldr	x8, [x8, #0x30]
10079df9c:     	mov	x0, x20
10079dfa0:     	blr	x8
10079dfa4:     	cbz	x22, 0x10079f250 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3840>
10079dfa8:     	ldr	x0, [sp, #0x100]
10079dfac:     	mov	x1, x22
10079dfb0:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
10079dfb4:     	mov	x20, x0
10079dfb8:     	ldr	x8, [x22]
10079dfbc:     	subs	x8, x8, #0x1
10079dfc0:     	str	x8, [x22]
10079dfc4:     	b.ne	0x10079dfd8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x25c8>
10079dfc8:     	ldr	x8, [x22, #0x8]
10079dfcc:     	ldr	x8, [x8, #0x30]
10079dfd0:     	mov	x0, x22
10079dfd4:     	blr	x8
10079dfd8:     	cbz	w20, 0x10079f2d0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x38c0>
10079dfdc:     	cmn	w20, #0x1
10079dfe0:     	b.eq	0x10079f250 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3840>
10079dfe4:     	ldr	x0, [sp, #0x118]
10079dfe8:     	bl	0x10079f868 <_CONSIDER_THREADING>
10079dfec:     	mov	x20, x25
10079dff0:     	str	x25, [sp, #0xd8]
10079dff4:     	tbnz	w0, #0x0, 0x10079dddc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x23cc>
10079dff8:     	b	0x10079f3f0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x39e0>
10079dffc:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10079e000:     	add	x0, x0, #0x9c7
10079e004:     	mov	x1, x26
10079e008:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10079e00c:     	ldr	x0, [sp, #0x118]
10079e010:     	bl	0x10079f478 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10079e014:     	tbz	w0, #0x0, 0x10079f438 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3a28>
10079e018:     	cbz	x20, 0x10079e03c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x262c>
10079e01c:     	ldr	x8, [x20]
10079e020:     	subs	x8, x8, #0x1
10079e024:     	str	x8, [x20]
10079e028:     	b.ne	0x10079e03c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x262c>
10079e02c:     	ldr	x8, [x20, #0x8]
10079e030:     	ldr	x8, [x8, #0x30]
10079e034:     	mov	x0, x20
10079e038:     	blr	x8
10079e03c:     	ldr	x8, [x26]
10079e040:     	subs	x8, x8, #0x1
10079e044:     	str	x8, [x26]
10079e048:     	b.ne	0x10079e05c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x264c>
10079e04c:     	ldr	x8, [x26, #0x8]
10079e050:     	ldr	x8, [x8, #0x30]
10079e054:     	mov	x0, x26
10079e058:     	blr	x8
10079e05c:     	ldr	x8, [sp, #0x100]
10079e060:     	str	x8, [sp, #0xe0]
10079e064:     	stp	x21, x23, [sp, #0x100]
10079e068:     	str	x24, [sp, #0x98]
10079e06c:     	b	0x10079d3e4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x19d4>
10079e070:     	mov	x9, #0x0                ; =0
10079e074:     	mov	x23, #0x0               ; =0
10079e078:     	mov	x14, #0x0               ; =0
10079e07c:     	mov	x15, #0x0               ; =0
10079e080:     	mov	x16, #0x0               ; =0
10079e084:     	mov	x25, #0x0               ; =0
10079e088:     	mov	x28, #0x0               ; =0
10079e08c:     	mov	x27, #0x0               ; =0
10079e090:     	mov	x22, #0x0               ; =0
10079e094:     	mov	x11, #0x0               ; =0
10079e098:     	mov	x12, #0x0               ; =0
10079e09c:     	mov	x13, #0x0               ; =0
10079e0a0:     	mov	x26, #0x0               ; =0
10079e0a4:     	ldr	q0, [x20, #0x60]
10079e0a8:     	stur	q0, [x29, #-0xa0]
10079e0ac:     	ldr	x8, [x20, #0x70]
10079e0b0:     	stur	x8, [x29, #-0x90]
10079e0b4:     	stp	xzr, xzr, [x20, #0x68]
10079e0b8:     	str	xzr, [x20, #0x60]
10079e0bc:     	mov	w1, #0x2b               ; =43
10079e0c0:     	ldr	x10, [sp, #0xb8]
10079e0c4:     	b	0x10079bd60 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x350>
10079e0c8:     	ldr	q0, [x20, #0x60]
10079e0cc:     	stur	q0, [x29, #-0xa0]
10079e0d0:     	ldr	x8, [x20, #0x70]
10079e0d4:     	stur	x8, [x29, #-0x90]
10079e0d8:     	stp	xzr, xzr, [x20, #0x68]
10079e0dc:     	stur	xzr, [x20, #0x60]
10079e0e0:     	mov	w8, #0x30               ; =48
10079e0e4:     	str	w8, [sp, #0x84]
10079e0e8:     	b	0x10079e128 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2718>
10079e0ec:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079e0f0:     	ldr	x2, [x8, #0x4d8]
10079e0f4:     	mov	w9, #0x31               ; =49
10079e0f8:     	mov	w8, #0x31               ; =49
10079e0fc:     	str	w8, [sp, #0x84]
10079e100:     	str	w9, [x21, #0x28]
10079e104:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079e108:     	ldr	x8, [x8, #0x1e8]
10079e10c:     	ldr	x1, [x8]
10079e110:     	mov	x0, x20
10079e114:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079e118:     	stur	x0, [x29, #-0xa0]
10079e11c:     	sub	x1, x29, #0xa0
10079e120:     	mov	x0, x20
10079e124:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10079e128:     	str	x23, [sp, #0xf0]
10079e12c:     	b	0x10079e150 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2740>
10079e130:     	ldr	q0, [x20, #0x60]
10079e134:     	stur	q0, [x29, #-0xa0]
10079e138:     	ldr	x8, [x20, #0x70]
10079e13c:     	stur	x8, [x29, #-0x90]
10079e140:     	stp	xzr, xzr, [x20, #0x68]
10079e144:     	stur	xzr, [x20, #0x60]
10079e148:     	mov	w8, #0x2f               ; =47
10079e14c:     	str	w8, [sp, #0x84]
10079e150:     	str	x28, [sp, #0xf8]
10079e154:     	mov	x19, x27
10079e158:     	ldur	q0, [x29, #-0xa0]
10079e15c:     	stur	q0, [x29, #-0xe0]
10079e160:     	ldur	x8, [x29, #-0x90]
10079e164:     	stur	x8, [x29, #-0xd0]
10079e168:     	stp	xzr, xzr, [x29, #-0x98]
10079e16c:     	stur	xzr, [x29, #-0xa0]
10079e170:     	ldr	x8, [x26]
10079e174:     	subs	x8, x8, #0x1
10079e178:     	str	x8, [x26]
10079e17c:     	b.ne	0x10079e190 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2780>
10079e180:     	ldr	x8, [x26, #0x8]
10079e184:     	ldr	x8, [x8, #0x30]
10079e188:     	mov	x0, x26
10079e18c:     	blr	x8
10079e190:     	ldr	x0, [sp, #0xc8]
10079e194:     	ldr	x8, [x0]
10079e198:     	subs	x8, x8, #0x1
10079e19c:     	str	x8, [x0]
10079e1a0:     	b.ne	0x10079e1b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x27a0>
10079e1a4:     	ldr	x8, [x0, #0x8]
10079e1a8:     	ldr	x8, [x8, #0x30]
10079e1ac:     	blr	x8
10079e1b0:     	ldur	q0, [x29, #-0xe0]
10079e1b4:     	stur	q0, [x29, #-0xa0]
10079e1b8:     	ldur	x8, [x29, #-0xd0]
10079e1bc:     	stur	x8, [x29, #-0x90]
10079e1c0:     	ldp	x24, x28, [sp, #0x98]
10079e1c4:     	ldp	x27, x8, [sp, #0xa8]
10079e1c8:     	str	x8, [sp, #0xc8]
10079e1cc:     	ldur	q0, [x29, #-0xa0]
10079e1d0:     	stur	q0, [x29, #-0x100]
10079e1d4:     	ldur	x8, [x29, #-0x90]
10079e1d8:     	stur	x8, [x29, #-0xf0]
10079e1dc:     	stp	xzr, xzr, [x29, #-0x98]
10079e1e0:     	stur	xzr, [x29, #-0xa0]
10079e1e4:     	ldr	x8, [sp, #0xe8]
10079e1e8:     	cbz	x8, 0x10079e230 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2820>
10079e1ec:     	ldr	x8, [sp, #0xc8]
10079e1f0:     	stp	x27, x8, [sp, #0xa8]
10079e1f4:     	stp	x24, x28, [sp, #0x98]
10079e1f8:     	ldr	x26, [sp, #0xe8]
10079e1fc:     	ldr	x8, [x26]
10079e200:     	subs	x8, x8, #0x1
10079e204:     	str	x8, [x26]
10079e208:     	b.ne	0x10079e21c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x280c>
10079e20c:     	ldr	x8, [x26, #0x8]
10079e210:     	ldr	x8, [x8, #0x30]
10079e214:     	mov	x0, x26
10079e218:     	blr	x8
10079e21c:     	ldp	x27, x22, [sp, #0xa8]
10079e220:     	ldp	x25, x28, [sp, #0x98]
10079e224:     	ldp	x0, x23, [sp, #0x88]
10079e228:     	ldr	x21, [sp, #0xc0]
10079e22c:     	b	0x10079e240 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2830>
10079e230:     	mov	x26, #0x0               ; =0
10079e234:     	ldp	x0, x23, [sp, #0x88]
10079e238:     	ldp	x21, x22, [sp, #0xc0]
10079e23c:     	mov	x25, x24
10079e240:     	ldr	x8, [x0]
10079e244:     	subs	x8, x8, #0x1
10079e248:     	str	x8, [x0]
10079e24c:     	b.ne	0x10079e25c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x284c>
10079e250:     	ldr	x8, [x0, #0x8]
10079e254:     	ldr	x8, [x8, #0x30]
10079e258:     	blr	x8
10079e25c:     	ldur	q0, [x29, #-0x100]
10079e260:     	stur	q0, [x29, #-0xa0]
10079e264:     	ldur	x8, [x29, #-0xf0]
10079e268:     	stur	x8, [x29, #-0x90]
10079e26c:     	ldp	x9, x14, [sp, #0xd8]
10079e270:     	ldr	x10, [sp, #0xb8]
10079e274:     	ldp	x11, x12, [sp, #0xf0]
10079e278:     	mov	x13, x19
10079e27c:     	ldp	x16, x15, [sp, #0x100]
10079e280:     	ldr	w1, [sp, #0x84]
10079e284:     	b	0x10079bd60 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x350>
10079e288:     	ldr	x9, [sp, #0x118]
10079e28c:     	ldr	q0, [x9, #0x60]
10079e290:     	stur	q0, [x29, #-0xa0]
10079e294:     	ldr	x8, [x9, #0x70]
10079e298:     	stur	x8, [x29, #-0x90]
10079e29c:     	stp	xzr, xzr, [x9, #0x68]
10079e2a0:     	stur	xzr, [x9, #0x60]
10079e2a4:     	mov	w8, #0x2c               ; =44
10079e2a8:     	str	w8, [sp, #0x84]
10079e2ac:     	b	0x10079e314 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2904>
10079e2b0:     	ldr	x9, [sp, #0x118]
10079e2b4:     	ldr	q0, [x9, #0x60]
10079e2b8:     	stur	q0, [x29, #-0xa0]
10079e2bc:     	ldr	x8, [x9, #0x70]
10079e2c0:     	stur	x8, [x29, #-0x90]
10079e2c4:     	stp	xzr, xzr, [x9, #0x68]
10079e2c8:     	stur	xzr, [x9, #0x60]
10079e2cc:     	b	0x10079e0e0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x26d0>
10079e2d0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079e2d4:     	ldr	x2, [x8, #0x4b0]
10079e2d8:     	mov	w10, #0x2d              ; =45
10079e2dc:     	ldr	x8, [sp, #0xc0]
10079e2e0:     	mov	w9, #0x2d               ; =45
10079e2e4:     	str	w9, [sp, #0x84]
10079e2e8:     	str	w10, [x8, #0x28]
10079e2ec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079e2f0:     	ldr	x8, [x8, #0x1e8]
10079e2f4:     	ldr	x1, [x8]
10079e2f8:     	ldr	x20, [sp, #0x118]
10079e2fc:     	mov	x0, x20
10079e300:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079e304:     	stur	x0, [x29, #-0xa0]
10079e308:     	sub	x1, x29, #0xa0
10079e30c:     	mov	x0, x20
10079e310:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10079e314:     	ldur	q0, [x29, #-0xa0]
10079e318:     	stur	q0, [x29, #-0x100]
10079e31c:     	ldur	x8, [x29, #-0x90]
10079e320:     	stur	x8, [x29, #-0xf0]
10079e324:     	stp	xzr, xzr, [x29, #-0x98]
10079e328:     	stur	xzr, [x29, #-0xa0]
10079e32c:     	ldr	x26, [sp, #0xe8]
10079e330:     	ldr	x8, [x26]
10079e334:     	subs	x8, x8, #0x1
10079e338:     	str	x8, [x26]
10079e33c:     	b.ne	0x10079e21c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x280c>
10079e340:     	b	0x10079e20c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x27fc>
10079e344:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10079e348:     	ldr	x9, [sp, #0x118]
10079e34c:     	ldr	q0, [x9, #0x60]
10079e350:     	stur	q0, [x29, #-0xa0]
10079e354:     	ldr	x8, [x9, #0x70]
10079e358:     	stur	x8, [x29, #-0x90]
10079e35c:     	stp	xzr, xzr, [x9, #0x68]
10079e360:     	stur	xzr, [x9, #0x60]
10079e364:     	mov	w8, #0x35               ; =53
10079e368:     	b	0x10079e6cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2cbc>
10079e36c:     	ldr	x9, [sp, #0x118]
10079e370:     	ldr	q0, [x9, #0x60]
10079e374:     	stur	q0, [x29, #-0xa0]
10079e378:     	ldr	x8, [x9, #0x70]
10079e37c:     	stur	x8, [x29, #-0x90]
10079e380:     	stur	xzr, [x9, #0x70]
10079e384:     	mov	w8, #0x32               ; =50
10079e388:     	b	0x10079e3cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x29bc>
10079e38c:     	ldr	x9, [sp, #0x118]
10079e390:     	ldr	q0, [x9, #0x60]
10079e394:     	stur	q0, [x29, #-0xa0]
10079e398:     	ldr	x8, [x9, #0x70]
10079e39c:     	stur	x8, [x29, #-0x90]
10079e3a0:     	stp	xzr, xzr, [x9, #0x68]
10079e3a4:     	stur	xzr, [x9, #0x60]
10079e3a8:     	mov	w8, #0x3a               ; =58
10079e3ac:     	b	0x10079e6cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2cbc>
10079e3b0:     	ldr	x9, [sp, #0x118]
10079e3b4:     	ldr	q0, [x9, #0x60]
10079e3b8:     	stur	q0, [x29, #-0xa0]
10079e3bc:     	ldr	x8, [x9, #0x70]
10079e3c0:     	stur	x8, [x29, #-0x90]
10079e3c4:     	stur	xzr, [x9, #0x70]
10079e3c8:     	mov	w8, #0x34               ; =52
10079e3cc:     	str	w8, [sp, #0x84]
10079e3d0:     	b	0x10079ee00 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x33f0>
10079e3d4:     	ldr	x9, [sp, #0x118]
10079e3d8:     	ldr	q0, [x9, #0x60]
10079e3dc:     	stur	q0, [x29, #-0xa0]
10079e3e0:     	ldr	x8, [x9, #0x70]
10079e3e4:     	stur	x8, [x29, #-0x90]
10079e3e8:     	stp	xzr, xzr, [x9, #0x68]
10079e3ec:     	stur	xzr, [x9, #0x60]
10079e3f0:     	mov	w8, #0x3f               ; =63
10079e3f4:     	b	0x10079e65c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c4c>
10079e3f8:     	ldr	x9, [sp, #0x118]
10079e3fc:     	ldr	q0, [x9, #0x60]
10079e400:     	stur	q0, [x29, #-0xa0]
10079e404:     	ldr	x8, [x9, #0x70]
10079e408:     	stur	x8, [x29, #-0x90]
10079e40c:     	stp	xzr, xzr, [x9, #0x68]
10079e410:     	stur	xzr, [x9, #0x60]
10079e414:     	mov	w8, #0x3c               ; =60
10079e418:     	b	0x10079e6cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2cbc>
10079e41c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079e420:     	ldr	x2, [x8, #0x500]
10079e424:     	mov	w10, #0x36              ; =54
10079e428:     	ldr	x8, [sp, #0xc0]
10079e42c:     	mov	w9, #0x36               ; =54
10079e430:     	b	0x10079e908 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2ef8>
10079e434:     	ldr	x9, [sp, #0x118]
10079e438:     	ldr	q0, [x9, #0x60]
10079e43c:     	stur	q0, [x29, #-0xa0]
10079e440:     	ldr	x8, [x9, #0x70]
10079e444:     	stur	x8, [x29, #-0x90]
10079e448:     	stp	xzr, xzr, [x9, #0x68]
10079e44c:     	stur	xzr, [x9, #0x60]
10079e450:     	b	0x10079e6c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2cb8>
10079e454:     	ldr	x9, [sp, #0x118]
10079e458:     	ldr	q0, [x9, #0x60]
10079e45c:     	stur	q0, [x29, #-0xa0]
10079e460:     	ldr	x8, [x9, #0x70]
10079e464:     	stp	xzr, xzr, [x9, #0x68]
10079e468:     	stur	xzr, [x9, #0x60]
10079e46c:     	stur	x8, [x29, #-0xd0]
10079e470:     	ldur	q0, [x29, #-0xa0]
10079e474:     	stur	q0, [x29, #-0xe0]
10079e478:     	stp	xzr, xzr, [x29, #-0x98]
10079e47c:     	stur	xzr, [x29, #-0xa0]
10079e480:     	mov	w8, #0x2e               ; =46
10079e484:     	str	w8, [sp, #0x84]
10079e488:     	mov	x26, x24
10079e48c:     	cbnz	x24, 0x10079e170 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2760>
10079e490:     	b	0x10079e190 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2780>
10079e494:     	ldr	x8, [x22]
10079e498:     	subs	x8, x8, #0x1
10079e49c:     	str	x8, [x22]
10079e4a0:     	b.ne	0x10079e4b4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2aa4>
10079e4a4:     	ldr	x8, [x22, #0x8]
10079e4a8:     	ldr	x8, [x8, #0x30]
10079e4ac:     	mov	x0, x22
10079e4b0:     	blr	x8
10079e4b4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079e4b8:     	ldr	x2, [x8, #0x4e8]
10079e4bc:     	sub	x1, x29, #0xa0
10079e4c0:     	ldr	x0, [sp, #0x118]
10079e4c4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10079e4c8:     	ldur	x8, [x29, #-0xa0]
10079e4cc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079e4d0:     	ldr	x9, [x9, #0x388]
10079e4d4:     	cmp	x8, x9
10079e4d8:     	b.eq	0x10079e4f8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2ae8>
10079e4dc:     	cbz	x8, 0x10079e4f8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2ae8>
10079e4e0:     	sub	x8, x29, #0xa0
10079e4e4:     	sub	x1, x29, #0xa0
10079e4e8:     	orr	x2, x8, #0x8
10079e4ec:     	add	x3, x8, #0x10
10079e4f0:     	ldr	x0, [sp, #0x118]
10079e4f4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10079e4f8:     	ldur	x1, [x29, #-0x98]
10079e4fc:     	ldr	x8, [sp, #0x118]
10079e500:     	ldr	x0, [x8, #0x140]
10079e504:     	bl	0x10079b628 <_CHAIN_EXCEPTION>
10079e508:     	stp	xzr, xzr, [sp, #0xd8]
10079e50c:     	str	xzr, [sp, #0x90]
10079e510:     	stp	xzr, xzr, [sp, #0x100]
10079e514:     	mov	x24, #0x0               ; =0
10079e518:     	mov	x28, #0x0               ; =0
10079e51c:     	mov	x27, #0x0               ; =0
10079e520:     	str	xzr, [sp, #0xc8]
10079e524:     	mov	w8, #0x32               ; =50
10079e528:     	str	w8, [sp, #0x84]
10079e52c:     	b	0x10079e1cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x27bc>
10079e530:     	ldr	x9, [sp, #0x118]
10079e534:     	ldr	q0, [x9, #0x60]
10079e538:     	stur	q0, [x29, #-0xa0]
10079e53c:     	ldr	x8, [x9, #0x70]
10079e540:     	stur	x8, [x29, #-0x90]
10079e544:     	stp	xzr, xzr, [x9, #0x68]
10079e548:     	stur	xzr, [x9, #0x60]
10079e54c:     	mov	w8, #0x38               ; =56
10079e550:     	b	0x10079e6cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2cbc>
10079e554:     	ldr	x9, [sp, #0x118]
10079e558:     	ldr	q0, [x9, #0x60]
10079e55c:     	stur	q0, [x29, #-0xa0]
10079e560:     	ldr	x8, [x9, #0x70]
10079e564:     	stur	x8, [x29, #-0x90]
10079e568:     	stp	xzr, xzr, [x9, #0x68]
10079e56c:     	stur	xzr, [x9, #0x60]
10079e570:     	mov	w8, #0x3e               ; =62
10079e574:     	b	0x10079e6cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2cbc>
10079e578:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079e57c:     	ldr	x2, [x8, #0x4f0]
10079e580:     	mov	w10, #0x33              ; =51
10079e584:     	ldr	x8, [sp, #0xc0]
10079e588:     	mov	w9, #0x33               ; =51
10079e58c:     	str	w9, [sp, #0x84]
10079e590:     	str	w10, [x8, #0x28]
10079e594:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079e598:     	ldr	x8, [x8, #0x1e8]
10079e59c:     	ldr	x1, [x8]
10079e5a0:     	ldr	x20, [sp, #0x118]
10079e5a4:     	mov	x0, x20
10079e5a8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079e5ac:     	stur	x0, [x29, #-0xa0]
10079e5b0:     	sub	x1, x29, #0xa0
10079e5b4:     	mov	x0, x20
10079e5b8:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10079e5bc:     	b	0x10079e1c0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x27b0>
10079e5c0:     	ldr	x9, [sp, #0x118]
10079e5c4:     	ldr	q0, [x9, #0x60]
10079e5c8:     	stur	q0, [x29, #-0xa0]
10079e5cc:     	ldr	x8, [x9, #0x70]
10079e5d0:     	stur	x8, [x29, #-0x90]
10079e5d4:     	stp	xzr, xzr, [x9, #0x68]
10079e5d8:     	stur	xzr, [x9, #0x60]
10079e5dc:     	mov	w8, #0x44               ; =68
10079e5e0:     	b	0x10079ef14 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3504>
10079e5e4:     	mov	x0, x26
10079e5e8:     	bl	0x10249ceb4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate.cold.4>
10079e5ec:     	ldr	x20, [sp, #0x118]
10079e5f0:     	b	0x10079e8cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2ebc>
10079e5f4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079e5f8:     	ldr	x2, [x8, #0x5d0]
10079e5fc:     	mov	w10, #0x4f              ; =79
10079e600:     	ldr	x8, [sp, #0xc0]
10079e604:     	mov	w9, #0x4f               ; =79
10079e608:     	str	w9, [sp, #0x84]
10079e60c:     	str	w10, [x8, #0x28]
10079e610:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079e614:     	ldr	x8, [x8, #0x1e8]
10079e618:     	ldr	x1, [x8]
10079e61c:     	ldr	x20, [sp, #0x118]
10079e620:     	mov	x0, x20
10079e624:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079e628:     	stur	x0, [x29, #-0xa0]
10079e62c:     	sub	x1, x29, #0xa0
10079e630:     	mov	x0, x20
10079e634:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10079e638:     	b	0x10079f158 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3748>
10079e63c:     	ldr	x9, [sp, #0x118]
10079e640:     	ldr	q0, [x9, #0x60]
10079e644:     	stur	q0, [x29, #-0xa0]
10079e648:     	ldr	x8, [x9, #0x70]
10079e64c:     	stur	x8, [x29, #-0x90]
10079e650:     	stp	xzr, xzr, [x9, #0x68]
10079e654:     	stur	xzr, [x9, #0x60]
10079e658:     	mov	w8, #0x41               ; =65
10079e65c:     	str	w8, [sp, #0x84]
10079e660:     	b	0x10079e73c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2d2c>
10079e664:     	ldr	x9, [sp, #0x118]
10079e668:     	ldr	q0, [x9, #0x60]
10079e66c:     	stur	q0, [x29, #-0xa0]
10079e670:     	ldr	x8, [x9, #0x70]
10079e674:     	stur	x8, [x29, #-0x90]
10079e678:     	stp	xzr, xzr, [x9, #0x68]
10079e67c:     	stur	xzr, [x9, #0x60]
10079e680:     	mov	w8, #0x52               ; =82
10079e684:     	str	w8, [sp, #0x84]
10079e688:     	b	0x10079e9f8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2fe8>
10079e68c:     	ldr	x9, [sp, #0x118]
10079e690:     	ldr	q0, [x9, #0x60]
10079e694:     	stur	q0, [x29, #-0xa0]
10079e698:     	ldr	x8, [x9, #0x70]
10079e69c:     	stur	x8, [x29, #-0x90]
10079e6a0:     	stp	xzr, xzr, [x9, #0x68]
10079e6a4:     	stur	xzr, [x9, #0x60]
10079e6a8:     	ldr	x8, [x22]
10079e6ac:     	subs	x8, x8, #0x1
10079e6b0:     	str	x8, [x22]
10079e6b4:     	b.ne	0x10079e6c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2cb8>
10079e6b8:     	ldr	x8, [x22, #0x8]
10079e6bc:     	ldr	x8, [x8, #0x30]
10079e6c0:     	mov	x0, x22
10079e6c4:     	blr	x8
10079e6c8:     	mov	w8, #0x37               ; =55
10079e6cc:     	str	w8, [sp, #0x84]
10079e6d0:     	b	0x10079e938 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2f28>
10079e6d4:     	ldr	x9, [sp, #0x118]
10079e6d8:     	ldr	q0, [x9, #0x60]
10079e6dc:     	stur	q0, [x29, #-0xa0]
10079e6e0:     	ldr	x8, [x9, #0x70]
10079e6e4:     	stur	x8, [x29, #-0x90]
10079e6e8:     	stp	xzr, xzr, [x9, #0x68]
10079e6ec:     	stur	xzr, [x9, #0x60]
10079e6f0:     	mov	w8, #0x42               ; =66
10079e6f4:     	b	0x10079ef14 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3504>
10079e6f8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079e6fc:     	ldr	x2, [x8, #0x568]
10079e700:     	mov	w10, #0x40              ; =64
10079e704:     	ldr	x8, [sp, #0xc0]
10079e708:     	mov	w9, #0x40               ; =64
10079e70c:     	str	w9, [sp, #0x84]
10079e710:     	str	w10, [x8, #0x28]
10079e714:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079e718:     	ldr	x8, [x8, #0x1e8]
10079e71c:     	ldr	x1, [x8]
10079e720:     	ldr	x20, [sp, #0x118]
10079e724:     	mov	x0, x20
10079e728:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079e72c:     	stur	x0, [x29, #-0xa0]
10079e730:     	sub	x1, x29, #0xa0
10079e734:     	mov	x0, x20
10079e738:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10079e73c:     	ldp	x24, x28, [sp, #0x98]
10079e740:     	b	0x10079e1cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x27bc>
10079e744:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079e748:     	ldr	x2, [x8, #0x530]
10079e74c:     	mov	w10, #0x3b              ; =59
10079e750:     	ldr	x8, [sp, #0xc0]
10079e754:     	mov	w9, #0x3b               ; =59
10079e758:     	b	0x10079e908 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2ef8>
10079e75c:     	add	x0, x20, #0x60
10079e760:     	sub	x1, x29, #0xa0
10079e764:     	sub	x3, x29, #0x80
10079e768:     	mov	x2, x20
10079e76c:     	bl	0x10249ce38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate.cold.3>
10079e770:     	b	0x10079e788 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2d78>
10079e774:     	add	x0, x20, #0x60
10079e778:     	sub	x1, x29, #0xa0
10079e77c:     	sub	x3, x29, #0x80
10079e780:     	mov	x2, x20
10079e784:     	bl	0x10249cdb8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate.cold.2>
10079e788:     	ldur	x28, [x29, #-0x80]
10079e78c:     	ldur	q0, [x29, #-0xa0]
10079e790:     	stur	q0, [x29, #-0x80]
10079e794:     	ldur	x8, [x29, #-0x90]
10079e798:     	stur	x8, [x29, #-0x70]
10079e79c:     	stp	xzr, xzr, [x29, #-0x98]
10079e7a0:     	stur	xzr, [x29, #-0xa0]
10079e7a4:     	ldr	x8, [x22]
10079e7a8:     	subs	x8, x8, #0x1
10079e7ac:     	str	x8, [x22]
10079e7b0:     	b.ne	0x10079e7c4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2db4>
10079e7b4:     	ldr	x8, [x22, #0x8]
10079e7b8:     	ldr	x8, [x8, #0x30]
10079e7bc:     	mov	x0, x22
10079e7c0:     	blr	x8
10079e7c4:     	ldur	q0, [x29, #-0x80]
10079e7c8:     	stur	q0, [x29, #-0xc0]
10079e7cc:     	ldur	x8, [x29, #-0x70]
10079e7d0:     	stur	x8, [x29, #-0xb0]
10079e7d4:     	stp	xzr, xzr, [x29, #-0x98]
10079e7d8:     	stur	xzr, [x29, #-0xa0]
10079e7dc:     	cbz	x27, 0x10079e800 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2df0>
10079e7e0:     	ldr	x8, [x27]
10079e7e4:     	subs	x8, x8, #0x1
10079e7e8:     	str	x8, [x27]
10079e7ec:     	b.ne	0x10079e800 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2df0>
10079e7f0:     	ldr	x8, [x27, #0x8]
10079e7f4:     	ldr	x8, [x8, #0x30]
10079e7f8:     	mov	x0, x27
10079e7fc:     	blr	x8
10079e800:     	cbz	x28, 0x10079e824 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2e14>
10079e804:     	ldr	x8, [x28]
10079e808:     	subs	x8, x8, #0x1
10079e80c:     	str	x8, [x28]
10079e810:     	b.ne	0x10079e824 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2e14>
10079e814:     	ldr	x8, [x28, #0x8]
10079e818:     	ldr	x8, [x8, #0x30]
10079e81c:     	mov	x0, x28
10079e820:     	blr	x8
10079e824:     	ldur	q0, [x29, #-0xc0]
10079e828:     	stur	q0, [x29, #-0xa0]
10079e82c:     	ldur	x8, [x29, #-0xb0]
10079e830:     	stur	x8, [x29, #-0x90]
10079e834:     	mov	w8, #0x2e               ; =46
10079e838:     	str	w8, [sp, #0x84]
10079e83c:     	b	0x10079e158 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2748>
10079e840:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079e844:     	ldr	x2, [x8, #0x548]
10079e848:     	mov	w10, #0x3d              ; =61
10079e84c:     	ldr	x8, [sp, #0xc0]
10079e850:     	mov	w9, #0x3d               ; =61
10079e854:     	b	0x10079e908 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2ef8>
10079e858:     	ldr	x9, [sp, #0x118]
10079e85c:     	ldr	q0, [x9, #0x60]
10079e860:     	stur	q0, [x29, #-0xa0]
10079e864:     	ldr	x8, [x9, #0x70]
10079e868:     	stur	x8, [x29, #-0x90]
10079e86c:     	stp	xzr, xzr, [x9, #0x68]
10079e870:     	stur	xzr, [x9, #0x60]
10079e874:     	mov	w8, #0x45               ; =69
10079e878:     	b	0x10079ef14 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3504>
10079e87c:     	str	xzr, [x20, #0x90]
10079e880:     	mov	x0, x20
10079e884:     	bl	0x10079fc50 <_SET_CURRENT_EXCEPTION_TYPE0>
10079e888:     	ldr	x8, [x20, #0x60]
10079e88c:     	stur	x8, [x29, #-0xa0]
10079e890:     	ldr	x8, [sp, #0x118]
10079e894:     	ldur	q0, [x8, #0x68]
10079e898:     	stur	q0, [x29, #-0x98]
10079e89c:     	stp	xzr, xzr, [x8, #0x60]
10079e8a0:     	stur	xzr, [x8, #0x70]
10079e8a4:     	mov	w8, #0x2e               ; =46
10079e8a8:     	b	0x10079e0e4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x26d4>
10079e8ac:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079e8b0:     	ldr	x2, [x8, #0x578]
10079e8b4:     	mov	w10, #0x43              ; =67
10079e8b8:     	ldr	x8, [sp, #0xc0]
10079e8bc:     	mov	w9, #0x43               ; =67
10079e8c0:     	b	0x10079eec0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x34b0>
10079e8c4:     	mov	x0, x22
10079e8c8:     	bl	0x10249cd68 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate.cold.1>
10079e8cc:     	ldr	q0, [x20, #0x60]
10079e8d0:     	stur	q0, [x29, #-0xa0]
10079e8d4:     	ldr	x8, [x20, #0x70]
10079e8d8:     	stur	x8, [x29, #-0x90]
10079e8dc:     	stp	xzr, xzr, [x20, #0x68]
10079e8e0:     	stur	xzr, [x20, #0x60]
10079e8e4:     	stur	x8, [x29, #-0xb0]
10079e8e8:     	ldur	q0, [x29, #-0xa0]
10079e8ec:     	stur	q0, [x29, #-0xc0]
10079e8f0:     	b	0x10079e824 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2e14>
10079e8f4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079e8f8:     	ldr	x2, [x8, #0x520]
10079e8fc:     	mov	w10, #0x39              ; =57
10079e900:     	ldr	x8, [sp, #0xc0]
10079e904:     	mov	w9, #0x39               ; =57
10079e908:     	str	w9, [sp, #0x84]
10079e90c:     	str	w10, [x8, #0x28]
10079e910:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079e914:     	ldr	x8, [x8, #0x1e8]
10079e918:     	ldr	x1, [x8]
10079e91c:     	ldr	x20, [sp, #0x118]
10079e920:     	mov	x0, x20
10079e924:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079e928:     	stur	x0, [x29, #-0xa0]
10079e92c:     	sub	x1, x29, #0xa0
10079e930:     	mov	x0, x20
10079e934:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10079e938:     	ldp	x24, x28, [sp, #0x98]
10079e93c:     	ldr	x27, [sp, #0xa8]
10079e940:     	b	0x10079e1cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x27bc>
10079e944:     	cmn	w23, #0x1
10079e948:     	b.ne	0x10079ee94 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3484>
10079e94c:     	ldr	x9, [sp, #0x118]
10079e950:     	ldr	q0, [x9, #0x60]
10079e954:     	stur	q0, [x29, #-0xa0]
10079e958:     	ldr	x8, [x9, #0x70]
10079e95c:     	stur	x8, [x29, #-0x90]
10079e960:     	stp	xzr, xzr, [x9, #0x68]
10079e964:     	stur	xzr, [x9, #0x60]
10079e968:     	mov	w8, #0x47               ; =71
10079e96c:     	b	0x10079ef14 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3504>
10079e970:     	ldr	x9, [sp, #0x118]
10079e974:     	ldr	q0, [x9, #0x60]
10079e978:     	stur	q0, [x29, #-0xa0]
10079e97c:     	ldr	x8, [x9, #0x70]
10079e980:     	stur	x8, [x29, #-0x90]
10079e984:     	stp	xzr, xzr, [x9, #0x68]
10079e988:     	stur	xzr, [x9, #0x60]
10079e98c:     	mov	w8, #0x48               ; =72
10079e990:     	b	0x10079ef14 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3504>
10079e994:     	ldr	x9, [sp, #0x118]
10079e998:     	ldr	q0, [x9, #0x60]
10079e99c:     	stur	q0, [x29, #-0xa0]
10079e9a0:     	ldr	x8, [x9, #0x70]
10079e9a4:     	stur	x8, [x29, #-0x90]
10079e9a8:     	stp	xzr, xzr, [x9, #0x68]
10079e9ac:     	stur	xzr, [x9, #0x60]
10079e9b0:     	b	0x10079f150 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3740>
10079e9b4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079e9b8:     	ldr	x2, [x8, #0x5e8]
10079e9bc:     	mov	w10, #0x53              ; =83
10079e9c0:     	ldr	x8, [sp, #0xc0]
10079e9c4:     	mov	w9, #0x53               ; =83
10079e9c8:     	str	w9, [sp, #0x84]
10079e9cc:     	str	w10, [x8, #0x28]
10079e9d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079e9d4:     	ldr	x8, [x8, #0x1e8]
10079e9d8:     	ldr	x1, [x8]
10079e9dc:     	ldr	x20, [sp, #0x118]
10079e9e0:     	mov	x0, x20
10079e9e4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079e9e8:     	stur	x0, [x29, #-0xa0]
10079e9ec:     	sub	x1, x29, #0xa0
10079e9f0:     	mov	x0, x20
10079e9f4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10079e9f8:     	ldur	q0, [x29, #-0xa0]
10079e9fc:     	stur	q0, [x29, #-0x80]
10079ea00:     	ldur	x8, [x29, #-0x90]
10079ea04:     	stur	x8, [x29, #-0x70]
10079ea08:     	stp	xzr, xzr, [x29, #-0x98]
10079ea0c:     	stur	xzr, [x29, #-0xa0]
10079ea10:     	mov	x25, x26
10079ea14:     	ldr	x8, [x25]
10079ea18:     	subs	x8, x8, #0x1
10079ea1c:     	str	x8, [x25]
10079ea20:     	b.ne	0x10079ea34 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3024>
10079ea24:     	ldr	x8, [x25, #0x8]
10079ea28:     	ldr	x8, [x8, #0x30]
10079ea2c:     	mov	x0, x25
10079ea30:     	blr	x8
10079ea34:     	str	x26, [sp, #0x90]
10079ea38:     	ldr	x9, [sp, #0x108]
10079ea3c:     	ldr	x8, [x9]
10079ea40:     	subs	x8, x8, #0x1
10079ea44:     	str	x8, [x9]
10079ea48:     	b.ne	0x10079ea5c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x304c>
10079ea4c:     	ldr	x0, [sp, #0x108]
10079ea50:     	ldr	x8, [x0, #0x8]
10079ea54:     	ldr	x8, [x8, #0x30]
10079ea58:     	blr	x8
10079ea5c:     	ldur	q0, [x29, #-0x80]
10079ea60:     	stur	q0, [x29, #-0xa0]
10079ea64:     	ldur	x8, [x29, #-0x70]
10079ea68:     	stur	x8, [x29, #-0x90]
10079ea6c:     	ldr	x8, [sp, #0x100]
10079ea70:     	str	x8, [sp, #0xe0]
10079ea74:     	b	0x10079f158 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3748>
10079ea78:     	ldr	x9, [sp, #0x118]
10079ea7c:     	ldr	q0, [x9, #0x60]
10079ea80:     	stur	q0, [x29, #-0xa0]
10079ea84:     	ldr	x8, [x9, #0x70]
10079ea88:     	stur	x8, [x29, #-0x90]
10079ea8c:     	stp	xzr, xzr, [x9, #0x68]
10079ea90:     	stur	xzr, [x9, #0x60]
10079ea94:     	mov	w8, #0x49               ; =73
10079ea98:     	str	w8, [sp, #0x84]
10079ea9c:     	b	0x10079e1cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x27bc>
10079eaa0:     	ldr	x9, [sp, #0x118]
10079eaa4:     	ldr	q0, [x9, #0x60]
10079eaa8:     	stur	q0, [x29, #-0xa0]
10079eaac:     	ldr	x8, [x9, #0x70]
10079eab0:     	stur	x8, [x29, #-0x90]
10079eab4:     	stp	xzr, xzr, [x9, #0x68]
10079eab8:     	stur	xzr, [x9, #0x60]
10079eabc:     	b	0x10079ee68 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3458>
10079eac0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10079eac4:     	add	x0, x0, #0x9c7
10079eac8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10079eacc:     	mov	x0, x20
10079ead0:     	bl	0x10079f478 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10079ead4:     	tbz	w0, #0x0, 0x10079eddc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x33cc>
10079ead8:     	ldr	x8, [sp, #0x118]
10079eadc:     	ldr	x0, [x8, #0x38]
10079eae0:     	bl	0x100799714 <_popFrameStack>
10079eae4:     	cbz	x23, 0x10079eb08 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x30f8>
10079eae8:     	ldr	x8, [x23]
10079eaec:     	subs	x8, x8, #0x1
10079eaf0:     	str	x8, [x23]
10079eaf4:     	b.ne	0x10079eb08 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x30f8>
10079eaf8:     	ldr	x8, [x23, #0x8]
10079eafc:     	ldr	x8, [x8, #0x30]
10079eb00:     	mov	x0, x23
10079eb04:     	blr	x8
10079eb08:     	ldr	x9, [sp, #0x88]
10079eb0c:     	ldr	x8, [x9]
10079eb10:     	subs	x8, x8, #0x1
10079eb14:     	str	x8, [x9]
10079eb18:     	b.ne	0x10079eb2c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x311c>
10079eb1c:     	ldr	x0, [sp, #0x88]
10079eb20:     	ldr	x8, [x0, #0x8]
10079eb24:     	ldr	x8, [x8, #0x30]
10079eb28:     	blr	x8
10079eb2c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079eb30:     	ldr	x8, [x8, #0x388]
10079eb34:     	ldr	x9, [x8]
10079eb38:     	add	x9, x9, #0x1
10079eb3c:     	str	x9, [x8]
10079eb40:     	ldr	x9, [sp, #0xd0]
10079eb44:     	ldr	x8, [x9]
10079eb48:     	subs	x8, x8, #0x1
10079eb4c:     	str	x8, [x9]
10079eb50:     	b.ne	0x10079eb64 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3154>
10079eb54:     	ldr	x0, [sp, #0xd0]
10079eb58:     	ldr	x8, [x0, #0x8]
10079eb5c:     	ldr	x8, [x8, #0x30]
10079eb60:     	blr	x8
10079eb64:     	ldr	x8, [sp, #0xb8]
10079eb68:     	cbz	x8, 0x10079eb90 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3180>
10079eb6c:     	ldr	x9, [sp, #0xb8]
10079eb70:     	ldr	x8, [x9]
10079eb74:     	subs	x8, x8, #0x1
10079eb78:     	str	x8, [x9]
10079eb7c:     	b.ne	0x10079eb90 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3180>
10079eb80:     	ldr	x0, [sp, #0xb8]
10079eb84:     	ldr	x8, [x0, #0x8]
10079eb88:     	ldr	x8, [x8, #0x30]
10079eb8c:     	blr	x8
10079eb90:     	cbz	x23, 0x10079ebb4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x31a4>
10079eb94:     	ldr	x8, [x23]
10079eb98:     	subs	x8, x8, #0x1
10079eb9c:     	str	x8, [x23]
10079eba0:     	b.ne	0x10079ebb4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x31a4>
10079eba4:     	ldr	x8, [x23, #0x8]
10079eba8:     	ldr	x8, [x8, #0x30]
10079ebac:     	mov	x0, x23
10079ebb0:     	blr	x8
10079ebb4:     	cbz	x19, 0x10079ebd8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x31c8>
10079ebb8:     	ldr	x8, [x19]
10079ebbc:     	subs	x8, x8, #0x1
10079ebc0:     	str	x8, [x19]
10079ebc4:     	b.ne	0x10079ebd8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x31c8>
10079ebc8:     	mov	x0, x19
10079ebcc:     	ldr	x8, [x19, #0x8]
10079ebd0:     	ldr	x8, [x8, #0x30]
10079ebd4:     	blr	x8
10079ebd8:     	ldr	x8, [sp, #0xf8]
10079ebdc:     	cbz	x8, 0x10079ec04 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x31f4>
10079ebe0:     	ldr	x9, [sp, #0xf8]
10079ebe4:     	ldr	x8, [x9]
10079ebe8:     	subs	x8, x8, #0x1
10079ebec:     	str	x8, [x9]
10079ebf0:     	b.ne	0x10079ec04 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x31f4>
10079ebf4:     	ldr	x0, [sp, #0xf8]
10079ebf8:     	ldr	x8, [x0, #0x8]
10079ebfc:     	ldr	x8, [x8, #0x30]
10079ec00:     	blr	x8
10079ec04:     	ldr	x8, [sp, #0xf0]
10079ec08:     	cbz	x8, 0x10079ec30 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3220>
10079ec0c:     	ldr	x9, [sp, #0xf0]
10079ec10:     	ldr	x8, [x9]
10079ec14:     	subs	x8, x8, #0x1
10079ec18:     	str	x8, [x9]
10079ec1c:     	b.ne	0x10079ec30 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3220>
10079ec20:     	ldr	x0, [sp, #0xf0]
10079ec24:     	ldr	x8, [x0, #0x8]
10079ec28:     	ldr	x8, [x8, #0x30]
10079ec2c:     	blr	x8
10079ec30:     	ldr	x8, [sp, #0xb0]
10079ec34:     	cbz	x8, 0x10079ec5c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x324c>
10079ec38:     	ldr	x9, [sp, #0xb0]
10079ec3c:     	ldr	x8, [x9]
10079ec40:     	subs	x8, x8, #0x1
10079ec44:     	str	x8, [x9]
10079ec48:     	b.ne	0x10079ec5c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x324c>
10079ec4c:     	ldr	x0, [sp, #0xb0]
10079ec50:     	ldr	x8, [x0, #0x8]
10079ec54:     	ldr	x8, [x8, #0x30]
10079ec58:     	blr	x8
10079ec5c:     	ldr	x8, [sp, #0xa8]
10079ec60:     	cbz	x8, 0x10079ec88 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3278>
10079ec64:     	ldr	x9, [sp, #0xa8]
10079ec68:     	ldr	x8, [x9]
10079ec6c:     	subs	x8, x8, #0x1
10079ec70:     	str	x8, [x9]
10079ec74:     	b.ne	0x10079ec88 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3278>
10079ec78:     	ldr	x0, [sp, #0xa8]
10079ec7c:     	ldr	x8, [x0, #0x8]
10079ec80:     	ldr	x8, [x8, #0x30]
10079ec84:     	blr	x8
10079ec88:     	ldr	x8, [sp, #0xa0]
10079ec8c:     	cbz	x8, 0x10079ecb4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x32a4>
10079ec90:     	ldr	x9, [sp, #0xa0]
10079ec94:     	ldr	x8, [x9]
10079ec98:     	subs	x8, x8, #0x1
10079ec9c:     	str	x8, [x9]
10079eca0:     	b.ne	0x10079ecb4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x32a4>
10079eca4:     	ldr	x0, [sp, #0xa0]
10079eca8:     	ldr	x8, [x0, #0x8]
10079ecac:     	ldr	x8, [x8, #0x30]
10079ecb0:     	blr	x8
10079ecb4:     	ldr	x8, [sp, #0x98]
10079ecb8:     	cbz	x8, 0x10079ece0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x32d0>
10079ecbc:     	ldr	x9, [sp, #0x98]
10079ecc0:     	ldr	x8, [x9]
10079ecc4:     	subs	x8, x8, #0x1
10079ecc8:     	str	x8, [x9]
10079eccc:     	b.ne	0x10079ece0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x32d0>
10079ecd0:     	ldr	x0, [sp, #0x98]
10079ecd4:     	ldr	x8, [x0, #0x8]
10079ecd8:     	ldr	x8, [x8, #0x30]
10079ecdc:     	blr	x8
10079ece0:     	ldr	x8, [sp, #0x100]
10079ece4:     	cbz	x8, 0x10079ed0c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x32fc>
10079ece8:     	ldr	x9, [sp, #0x100]
10079ecec:     	ldr	x8, [x9]
10079ecf0:     	subs	x8, x8, #0x1
10079ecf4:     	str	x8, [x9]
10079ecf8:     	b.ne	0x10079ed0c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x32fc>
10079ecfc:     	ldr	x0, [sp, #0x100]
10079ed00:     	ldr	x8, [x0, #0x8]
10079ed04:     	ldr	x8, [x8, #0x30]
10079ed08:     	blr	x8
10079ed0c:     	ldr	x8, [sp, #0x108]
10079ed10:     	cbz	x8, 0x10079ed38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3328>
10079ed14:     	ldr	x9, [sp, #0x108]
10079ed18:     	ldr	x8, [x9]
10079ed1c:     	subs	x8, x8, #0x1
10079ed20:     	str	x8, [x9]
10079ed24:     	b.ne	0x10079ed38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3328>
10079ed28:     	ldr	x0, [sp, #0x108]
10079ed2c:     	ldr	x8, [x0, #0x8]
10079ed30:     	ldr	x8, [x8, #0x30]
10079ed34:     	blr	x8
10079ed38:     	ldr	x8, [sp, #0xe0]
10079ed3c:     	cbz	x8, 0x10079ed64 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3354>
10079ed40:     	ldr	x9, [sp, #0xe0]
10079ed44:     	ldr	x8, [x9]
10079ed48:     	subs	x8, x8, #0x1
10079ed4c:     	str	x8, [x9]
10079ed50:     	b.ne	0x10079ed64 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3354>
10079ed54:     	ldr	x0, [sp, #0xe0]
10079ed58:     	ldr	x8, [x0, #0x8]
10079ed5c:     	ldr	x8, [x8, #0x30]
10079ed60:     	blr	x8
10079ed64:     	ldr	x8, [sp, #0x90]
10079ed68:     	cbz	x8, 0x10079ed90 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3380>
10079ed6c:     	ldr	x9, [sp, #0x90]
10079ed70:     	ldr	x8, [x9]
10079ed74:     	subs	x8, x8, #0x1
10079ed78:     	str	x8, [x9]
10079ed7c:     	b.ne	0x10079ed90 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3380>
10079ed80:     	ldr	x0, [sp, #0x90]
10079ed84:     	ldr	x8, [x0, #0x8]
10079ed88:     	ldr	x8, [x8, #0x30]
10079ed8c:     	blr	x8
10079ed90:     	ldr	x8, [sp, #0xd8]
10079ed94:     	cbz	x8, 0x10079edbc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x33ac>
10079ed98:     	ldr	x9, [sp, #0xd8]
10079ed9c:     	ldr	x8, [x9]
10079eda0:     	subs	x8, x8, #0x1
10079eda4:     	str	x8, [x9]
10079eda8:     	b.ne	0x10079edbc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x33ac>
10079edac:     	ldr	x0, [sp, #0xd8]
10079edb0:     	ldr	x8, [x0, #0x8]
10079edb4:     	ldr	x8, [x8, #0x30]
10079edb8:     	blr	x8
10079edbc:     	ldr	x19, [sp, #0x110]
10079edc0:     	ldr	x8, [x19]
10079edc4:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079edc8:     	ldr	x0, [x0, #0x388]
10079edcc:     	subs	x8, x8, #0x1
10079edd0:     	str	x8, [x19]
10079edd4:     	b.ne	0x10079c240 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x830>
10079edd8:     	b	0x10079c228 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x818>
10079eddc:     	ldr	x9, [sp, #0x118]
10079ede0:     	ldr	q0, [x9, #0x60]
10079ede4:     	stur	q0, [x29, #-0xa0]
10079ede8:     	ldr	x8, [x9, #0x70]
10079edec:     	stur	x8, [x29, #-0x90]
10079edf0:     	stur	xzr, [x9, #0x70]
10079edf4:     	mov	w8, #0x2b               ; =43
10079edf8:     	str	w8, [sp, #0x84]
10079edfc:     	str	x23, [sp, #0xe8]
10079ee00:     	stp	xzr, xzr, [x9, #0x60]
10079ee04:     	b	0x10079e1c0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x27b0>
10079ee08:     	ldr	x9, [sp, #0x118]
10079ee0c:     	ldr	q0, [x9, #0x60]
10079ee10:     	stur	q0, [x29, #-0xa0]
10079ee14:     	ldr	x8, [x9, #0x70]
10079ee18:     	stur	x8, [x29, #-0x90]
10079ee1c:     	stp	xzr, xzr, [x9, #0x68]
10079ee20:     	stur	xzr, [x9, #0x60]
10079ee24:     	mov	w8, #0x4e               ; =78
10079ee28:     	b	0x10079f154 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3744>
10079ee2c:     	ldr	x9, [sp, #0x118]
10079ee30:     	ldr	q0, [x9, #0x60]
10079ee34:     	stur	q0, [x29, #-0xa0]
10079ee38:     	ldr	x8, [x9, #0x70]
10079ee3c:     	stur	x8, [x29, #-0x90]
10079ee40:     	stp	xzr, xzr, [x9, #0x68]
10079ee44:     	stur	xzr, [x9, #0x60]
10079ee48:     	ldr	x8, [x21]
10079ee4c:     	subs	x8, x8, #0x1
10079ee50:     	str	x8, [x21]
10079ee54:     	b.ne	0x10079ee68 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3458>
10079ee58:     	ldr	x8, [x21, #0x8]
10079ee5c:     	ldr	x8, [x8, #0x30]
10079ee60:     	mov	x0, x21
10079ee64:     	blr	x8
10079ee68:     	ldur	q0, [x29, #-0xa0]
10079ee6c:     	stur	q0, [x29, #-0xc0]
10079ee70:     	ldur	x8, [x29, #-0x90]
10079ee74:     	stur	x8, [x29, #-0xb0]
10079ee78:     	b	0x10079f004 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x35f4>
10079ee7c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079ee80:     	ldr	x2, [x8, #0x5c8]
10079ee84:     	mov	w10, #0x4d              ; =77
10079ee88:     	ldr	x8, [sp, #0xc0]
10079ee8c:     	mov	w9, #0x4d               ; =77
10079ee90:     	b	0x10079e608 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2bf8>
10079ee94:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079ee98:     	ldr	x2, [x8, #0x618]
10079ee9c:     	mov	w10, #0x5b              ; =91
10079eea0:     	ldr	x8, [sp, #0xc0]
10079eea4:     	mov	w9, #0x5b               ; =91
10079eea8:     	b	0x10079eec0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x34b0>
10079eeac:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079eeb0:     	ldr	x2, [x8, #0x5a0]
10079eeb4:     	mov	w10, #0x46              ; =70
10079eeb8:     	ldr	x8, [sp, #0xc0]
10079eebc:     	mov	w9, #0x46               ; =70
10079eec0:     	str	w9, [sp, #0x84]
10079eec4:     	str	w10, [x8, #0x28]
10079eec8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079eecc:     	ldr	x8, [x8, #0x1e8]
10079eed0:     	ldr	x1, [x8]
10079eed4:     	ldr	x20, [sp, #0x118]
10079eed8:     	mov	x0, x20
10079eedc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079eee0:     	stur	x0, [x29, #-0xa0]
10079eee4:     	sub	x1, x29, #0xa0
10079eee8:     	mov	x0, x20
10079eeec:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10079eef0:     	ldr	x24, [sp, #0x98]
10079eef4:     	b	0x10079e1cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x27bc>
10079eef8:     	ldr	q0, [x20, #0x60]
10079eefc:     	stur	q0, [x29, #-0xa0]
10079ef00:     	ldr	x8, [x20, #0x70]
10079ef04:     	stur	x8, [x29, #-0x90]
10079ef08:     	stp	xzr, xzr, [x20, #0x68]
10079ef0c:     	stur	xzr, [x20, #0x60]
10079ef10:     	mov	w8, #0x2b               ; =43
10079ef14:     	str	w8, [sp, #0x84]
10079ef18:     	ldr	x24, [sp, #0x98]
10079ef1c:     	b	0x10079e1cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x27bc>
10079ef20:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079ef24:     	ldr	x2, [x8, #0x5b0]
10079ef28:     	mov	w10, #0x4a              ; =74
10079ef2c:     	ldr	x8, [sp, #0xc0]
10079ef30:     	mov	w9, #0x4a               ; =74
10079ef34:     	str	w9, [sp, #0x84]
10079ef38:     	str	w10, [x8, #0x28]
10079ef3c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079ef40:     	ldr	x8, [x8, #0x1e8]
10079ef44:     	ldr	x1, [x8]
10079ef48:     	ldr	x20, [sp, #0x118]
10079ef4c:     	mov	x0, x20
10079ef50:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079ef54:     	stur	x0, [x29, #-0xa0]
10079ef58:     	sub	x1, x29, #0xa0
10079ef5c:     	mov	x0, x20
10079ef60:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10079ef64:     	b	0x10079e1cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x27bc>
10079ef68:     	mov	x23, #0x0               ; =0
10079ef6c:     	ldur	q0, [x29, #-0xa0]
10079ef70:     	stur	q0, [x29, #-0x80]
10079ef74:     	ldur	x8, [x29, #-0x90]
10079ef78:     	stur	x8, [x29, #-0x70]
10079ef7c:     	stp	xzr, xzr, [x29, #-0x98]
10079ef80:     	stur	xzr, [x29, #-0xa0]
10079ef84:     	ldr	x8, [x20]
10079ef88:     	subs	x8, x8, #0x1
10079ef8c:     	str	x8, [x20]
10079ef90:     	b.ne	0x10079efa4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3594>
10079ef94:     	ldr	x8, [x20, #0x8]
10079ef98:     	ldr	x8, [x8, #0x30]
10079ef9c:     	mov	x0, x20
10079efa0:     	blr	x8
10079efa4:     	ldur	q0, [x29, #-0x80]
10079efa8:     	stur	q0, [x29, #-0xc0]
10079efac:     	ldur	x8, [x29, #-0x70]
10079efb0:     	stur	x8, [x29, #-0xb0]
10079efb4:     	stp	xzr, xzr, [x29, #-0x98]
10079efb8:     	stur	xzr, [x29, #-0xa0]
10079efbc:     	cbz	x21, 0x10079efe0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x35d0>
10079efc0:     	ldr	x8, [x21]
10079efc4:     	subs	x8, x8, #0x1
10079efc8:     	str	x8, [x21]
10079efcc:     	b.ne	0x10079efe0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x35d0>
10079efd0:     	ldr	x8, [x21, #0x8]
10079efd4:     	ldr	x8, [x8, #0x30]
10079efd8:     	mov	x0, x21
10079efdc:     	blr	x8
10079efe0:     	cbz	x23, 0x10079f004 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x35f4>
10079efe4:     	ldr	x8, [x23]
10079efe8:     	subs	x8, x8, #0x1
10079efec:     	str	x8, [x23]
10079eff0:     	b.ne	0x10079f004 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x35f4>
10079eff4:     	ldr	x8, [x23, #0x8]
10079eff8:     	ldr	x8, [x8, #0x30]
10079effc:     	mov	x0, x23
10079f000:     	blr	x8
10079f004:     	ldur	q0, [x29, #-0xc0]
10079f008:     	stur	q0, [x29, #-0xa0]
10079f00c:     	ldur	x8, [x29, #-0xb0]
10079f010:     	stur	x8, [x29, #-0x90]
10079f014:     	mov	w8, #0x4b               ; =75
10079f018:     	str	w8, [sp, #0x84]
10079f01c:     	b	0x10079e1cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x27bc>
10079f020:     	ldr	x9, [sp, #0x118]
10079f024:     	ldr	q0, [x9, #0x60]
10079f028:     	stur	q0, [x29, #-0xa0]
10079f02c:     	ldr	x8, [x9, #0x70]
10079f030:     	stur	x8, [x29, #-0x90]
10079f034:     	stp	xzr, xzr, [x9, #0x68]
10079f038:     	stur	xzr, [x9, #0x60]
10079f03c:     	stur	x8, [x29, #-0x70]
10079f040:     	ldur	q0, [x29, #-0xa0]
10079f044:     	stur	q0, [x29, #-0x80]
10079f048:     	b	0x10079f140 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3730>
10079f04c:     	ldr	x9, [sp, #0x118]
10079f050:     	ldr	q0, [x9, #0x60]
10079f054:     	stur	q0, [x29, #-0xa0]
10079f058:     	ldr	x8, [x9, #0x70]
10079f05c:     	stur	x8, [x29, #-0x90]
10079f060:     	stp	xzr, xzr, [x9, #0x68]
10079f064:     	stur	xzr, [x9, #0x60]
10079f068:     	mov	w8, #0x54               ; =84
10079f06c:     	b	0x10079e684 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c74>
10079f070:     	ldr	x9, [sp, #0x118]
10079f074:     	ldr	q0, [x9, #0x60]
10079f078:     	stur	q0, [x29, #-0xa0]
10079f07c:     	ldr	x8, [x9, #0x70]
10079f080:     	stur	x8, [x29, #-0x90]
10079f084:     	stp	xzr, xzr, [x9, #0x68]
10079f088:     	stur	xzr, [x9, #0x60]
10079f08c:     	mov	w8, #0x56               ; =86
10079f090:     	b	0x10079e684 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c74>
10079f094:     	ldr	x9, [sp, #0x118]
10079f098:     	ldr	q0, [x9, #0x60]
10079f09c:     	stur	q0, [x29, #-0xa0]
10079f0a0:     	ldr	x8, [x9, #0x70]
10079f0a4:     	stur	x8, [x29, #-0x90]
10079f0a8:     	stp	xzr, xzr, [x9, #0x68]
10079f0ac:     	stur	xzr, [x9, #0x60]
10079f0b0:     	mov	w8, #0x51               ; =81
10079f0b4:     	str	w8, [sp, #0x84]
10079f0b8:     	b	0x10079ea6c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x305c>
10079f0bc:     	ldr	x9, [sp, #0x118]
10079f0c0:     	ldr	q0, [x9, #0x60]
10079f0c4:     	stur	q0, [x29, #-0xa0]
10079f0c8:     	ldr	x8, [x9, #0x70]
10079f0cc:     	stp	xzr, xzr, [x9, #0x68]
10079f0d0:     	stur	xzr, [x9, #0x60]
10079f0d4:     	stur	x8, [x29, #-0x70]
10079f0d8:     	ldur	q0, [x29, #-0xa0]
10079f0dc:     	stur	q0, [x29, #-0x80]
10079f0e0:     	stp	xzr, xzr, [x29, #-0x98]
10079f0e4:     	stur	xzr, [x29, #-0xa0]
10079f0e8:     	ldr	x8, [x20]
10079f0ec:     	subs	x8, x8, #0x1
10079f0f0:     	str	x8, [x20]
10079f0f4:     	b.ne	0x10079f108 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x36f8>
10079f0f8:     	ldr	x8, [x20, #0x8]
10079f0fc:     	ldr	x8, [x8, #0x30]
10079f100:     	mov	x0, x20
10079f104:     	blr	x8
10079f108:     	ldr	x8, [x25]
10079f10c:     	subs	x8, x8, #0x1
10079f110:     	str	x8, [x25]
10079f114:     	b.ne	0x10079f140 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3730>
10079f118:     	cmp	w26, #0x0
10079f11c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079f120:     	ldr	x8, [x8, #0x3a0]
10079f124:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079f128:     	ldr	x9, [x9, #0x380]
10079f12c:     	csel	x8, x8, x9, ne
10079f130:     	ldr	x8, [x8, #0x8]
10079f134:     	ldr	x8, [x8, #0x30]
10079f138:     	mov	x0, x25
10079f13c:     	blr	x8
10079f140:     	ldur	q0, [x29, #-0x80]
10079f144:     	stur	q0, [x29, #-0xa0]
10079f148:     	ldur	x8, [x29, #-0x70]
10079f14c:     	stur	x8, [x29, #-0x90]
10079f150:     	mov	w8, #0x4c               ; =76
10079f154:     	str	w8, [sp, #0x84]
10079f158:     	stp	x21, x23, [sp, #0x100]
10079f15c:     	b	0x10079e1cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x27bc>
10079f160:     	ldr	x8, [x22]
10079f164:     	subs	x8, x8, #0x1
10079f168:     	str	x8, [x22]
10079f16c:     	b.ne	0x10079f180 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3770>
10079f170:     	ldr	x8, [x22, #0x8]
10079f174:     	ldr	x8, [x8, #0x30]
10079f178:     	mov	x0, x22
10079f17c:     	blr	x8
10079f180:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079f184:     	ldr	x2, [x8, #0x5f0]
10079f188:     	sub	x1, x29, #0xa0
10079f18c:     	ldr	x0, [sp, #0x118]
10079f190:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10079f194:     	ldur	x8, [x29, #-0xa0]
10079f198:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079f19c:     	ldr	x9, [x9, #0x388]
10079f1a0:     	cmp	x8, x9
10079f1a4:     	b.eq	0x10079f1c4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x37b4>
10079f1a8:     	cbz	x8, 0x10079f1c4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x37b4>
10079f1ac:     	sub	x8, x29, #0xa0
10079f1b0:     	sub	x1, x29, #0xa0
10079f1b4:     	orr	x2, x8, #0x8
10079f1b8:     	add	x3, x8, #0x10
10079f1bc:     	ldr	x0, [sp, #0x118]
10079f1c0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10079f1c4:     	ldur	x1, [x29, #-0x98]
10079f1c8:     	ldr	x8, [sp, #0x118]
10079f1cc:     	ldr	x0, [x8, #0x140]
10079f1d0:     	bl	0x10079b628 <_CHAIN_EXCEPTION>
10079f1d4:     	str	xzr, [sp, #0x100]
10079f1d8:     	mov	w8, #0x54               ; =84
10079f1dc:     	b	0x10079e684 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c74>
10079f1e0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079f1e4:     	ldr	x2, [x8, #0x5f8]
10079f1e8:     	mov	w10, #0x55              ; =85
10079f1ec:     	ldr	x8, [sp, #0xc0]
10079f1f0:     	mov	w9, #0x55               ; =85
10079f1f4:     	b	0x10079e9c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2fb8>
10079f1f8:     	ldr	x9, [sp, #0x118]
10079f1fc:     	ldr	q0, [x9, #0x60]
10079f200:     	stur	q0, [x29, #-0xa0]
10079f204:     	ldr	x8, [x9, #0x70]
10079f208:     	stur	x8, [x29, #-0x90]
10079f20c:     	stp	xzr, xzr, [x9, #0x68]
10079f210:     	stur	xzr, [x9, #0x60]
10079f214:     	ldr	x8, [x22]
10079f218:     	subs	x8, x8, #0x1
10079f21c:     	str	x8, [x22]
10079f220:     	b.eq	0x10079f2b8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x38a8>
10079f224:     	mov	w8, #0x56               ; =86
10079f228:     	b	0x10079e684 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c74>
10079f22c:     	ldr	x9, [sp, #0x118]
10079f230:     	ldr	q0, [x9, #0x60]
10079f234:     	stur	q0, [x29, #-0xa0]
10079f238:     	ldr	x8, [x9, #0x70]
10079f23c:     	stur	x8, [x29, #-0x90]
10079f240:     	stp	xzr, xzr, [x9, #0x68]
10079f244:     	stur	xzr, [x9, #0x60]
10079f248:     	mov	w8, #0x51               ; =81
10079f24c:     	b	0x10079e684 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c74>
10079f250:     	ldr	x9, [sp, #0x118]
10079f254:     	ldr	q0, [x9, #0x60]
10079f258:     	stur	q0, [x29, #-0xa0]
10079f25c:     	ldr	x8, [x9, #0x70]
10079f260:     	stur	x8, [x29, #-0x90]
10079f264:     	stp	xzr, xzr, [x9, #0x68]
10079f268:     	stur	xzr, [x9, #0x60]
10079f26c:     	mov	w8, #0x58               ; =88
10079f270:     	str	w8, [sp, #0x84]
10079f274:     	b	0x10079f314 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3904>
10079f278:     	ldr	x9, [sp, #0x118]
10079f27c:     	ldr	q0, [x9, #0x60]
10079f280:     	stur	q0, [x29, #-0xa0]
10079f284:     	ldr	x8, [x9, #0x70]
10079f288:     	stp	xzr, xzr, [x9, #0x68]
10079f28c:     	stur	xzr, [x9, #0x60]
10079f290:     	stur	x8, [x29, #-0x70]
10079f294:     	ldur	q0, [x29, #-0xa0]
10079f298:     	stur	q0, [x29, #-0x80]
10079f29c:     	stp	xzr, xzr, [x29, #-0x98]
10079f2a0:     	stur	xzr, [x29, #-0xa0]
10079f2a4:     	mov	w8, #0x51               ; =81
10079f2a8:     	str	w8, [sp, #0x84]
10079f2ac:     	ldr	x26, [sp, #0x90]
10079f2b0:     	cbnz	x25, 0x10079ea14 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3004>
10079f2b4:     	b	0x10079ea38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3028>
10079f2b8:     	ldr	x8, [x22, #0x8]
10079f2bc:     	ldr	x8, [x8, #0x30]
10079f2c0:     	mov	x0, x22
10079f2c4:     	blr	x8
10079f2c8:     	mov	w8, #0x56               ; =86
10079f2cc:     	b	0x10079e684 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x2c74>
10079f2d0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079f2d4:     	ldr	x2, [x8, #0x610]
10079f2d8:     	mov	w10, #0x59              ; =89
10079f2dc:     	ldr	x8, [sp, #0xc0]
10079f2e0:     	mov	w9, #0x59               ; =89
10079f2e4:     	str	w9, [sp, #0x84]
10079f2e8:     	str	w10, [x8, #0x28]
10079f2ec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079f2f0:     	ldr	x8, [x8, #0x1e8]
10079f2f4:     	ldr	x1, [x8]
10079f2f8:     	ldr	x20, [sp, #0x118]
10079f2fc:     	mov	x0, x20
10079f300:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10079f304:     	stur	x0, [x29, #-0xa0]
10079f308:     	sub	x1, x29, #0xa0
10079f30c:     	mov	x0, x20
10079f310:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10079f314:     	ldur	q0, [x29, #-0xa0]
10079f318:     	stur	q0, [x29, #-0x80]
10079f31c:     	ldur	x8, [x29, #-0x90]
10079f320:     	stur	x8, [x29, #-0x70]
10079f324:     	stp	xzr, xzr, [x29, #-0x98]
10079f328:     	stur	xzr, [x29, #-0xa0]
10079f32c:     	mov	x20, x25
10079f330:     	ldr	x8, [x20]
10079f334:     	subs	x8, x8, #0x1
10079f338:     	str	x8, [x20]
10079f33c:     	b.ne	0x10079f350 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3940>
10079f340:     	ldr	x8, [x20, #0x8]
10079f344:     	ldr	x8, [x8, #0x30]
10079f348:     	mov	x0, x20
10079f34c:     	blr	x8
10079f350:     	str	x25, [sp, #0xd8]
10079f354:     	ldr	x8, [x26]
10079f358:     	subs	x8, x8, #0x1
10079f35c:     	str	x8, [x26]
10079f360:     	b.ne	0x10079ea5c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x304c>
10079f364:     	ldr	x8, [x26, #0x8]
10079f368:     	ldr	x8, [x8, #0x30]
10079f36c:     	mov	x0, x26
10079f370:     	b	0x10079ea58 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3048>
10079f374:     	ldr	x8, [x22]
10079f378:     	subs	x8, x8, #0x1
10079f37c:     	str	x8, [x22]
10079f380:     	b.ne	0x10079f394 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3984>
10079f384:     	ldr	x8, [x22, #0x8]
10079f388:     	ldr	x8, [x8, #0x30]
10079f38c:     	mov	x0, x22
10079f390:     	blr	x8
10079f394:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079f398:     	ldr	x2, [x8, #0x5f0]
10079f39c:     	sub	x1, x29, #0xa0
10079f3a0:     	ldr	x0, [sp, #0x118]
10079f3a4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10079f3a8:     	ldur	x8, [x29, #-0xa0]
10079f3ac:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079f3b0:     	ldr	x9, [x9, #0x388]
10079f3b4:     	cmp	x8, x9
10079f3b8:     	b.eq	0x10079f3d8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x39c8>
10079f3bc:     	cbz	x8, 0x10079f3d8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x39c8>
10079f3c0:     	sub	x8, x29, #0xa0
10079f3c4:     	sub	x1, x29, #0xa0
10079f3c8:     	orr	x2, x8, #0x8
10079f3cc:     	add	x3, x8, #0x10
10079f3d0:     	ldr	x0, [sp, #0x118]
10079f3d4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10079f3d8:     	ldur	x1, [x29, #-0x98]
10079f3dc:     	ldr	x8, [sp, #0x118]
10079f3e0:     	ldr	x0, [x8, #0x140]
10079f3e4:     	bl	0x10079b628 <_CHAIN_EXCEPTION>
10079f3e8:     	str	xzr, [sp, #0x100]
10079f3ec:     	b	0x10079f26c <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x385c>
10079f3f0:     	ldr	x9, [sp, #0x118]
10079f3f4:     	ldr	q0, [x9, #0x60]
10079f3f8:     	stur	q0, [x29, #-0xa0]
10079f3fc:     	ldr	x8, [x9, #0x70]
10079f400:     	stur	x8, [x29, #-0x90]
10079f404:     	stp	xzr, xzr, [x9, #0x68]
10079f408:     	stur	xzr, [x9, #0x60]
10079f40c:     	mov	w8, #0x57               ; =87
10079f410:     	b	0x10079f270 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3860>
10079f414:     	ldr	x9, [sp, #0x118]
10079f418:     	ldr	q0, [x9, #0x60]
10079f41c:     	stur	q0, [x29, #-0xa0]
10079f420:     	ldr	x8, [x9, #0x70]
10079f424:     	stur	x8, [x29, #-0x90]
10079f428:     	stp	xzr, xzr, [x9, #0x68]
10079f42c:     	stur	xzr, [x9, #0x60]
10079f430:     	mov	w8, #0x57               ; =87
10079f434:     	b	0x10079f0b4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x36a4>
10079f438:     	ldr	x9, [sp, #0x118]
10079f43c:     	ldr	q0, [x9, #0x60]
10079f440:     	stur	q0, [x29, #-0xa0]
10079f444:     	ldr	x8, [x9, #0x70]
10079f448:     	stp	xzr, xzr, [x9, #0x68]
10079f44c:     	stur	xzr, [x9, #0x60]
10079f450:     	stur	x8, [x29, #-0x70]
10079f454:     	ldur	q0, [x29, #-0xa0]
10079f458:     	stur	q0, [x29, #-0x80]
10079f45c:     	stp	xzr, xzr, [x29, #-0x98]
10079f460:     	stur	xzr, [x29, #-0xa0]
10079f464:     	mov	w8, #0x57               ; =87
10079f468:     	str	w8, [sp, #0x84]
10079f46c:     	ldr	x25, [sp, #0xd8]
10079f470:     	cbnz	x20, 0x10079f330 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3920>
10079f474:     	b	0x10079f354 <_impl_backend$services$canvas_shortcuts_route_service$$$function__4_validate+0x3944>

000000010079fd00 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get>:
10079fd00:     	sub	sp, sp, #0x1e0
10079fd04:     	stp	x28, x27, [sp, #0x180]
10079fd08:     	stp	x26, x25, [sp, #0x190]
10079fd0c:     	stp	x24, x23, [sp, #0x1a0]
10079fd10:     	stp	x22, x21, [sp, #0x1b0]
10079fd14:     	stp	x20, x19, [sp, #0x1c0]
10079fd18:     	stp	x29, x30, [sp, #0x1d0]
10079fd1c:     	add	x29, sp, #0x1d0
10079fd20:     	mov	x22, x0
10079fd24:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079fd28:     	ldr	x8, [x8, #0x10]
10079fd2c:     	ldr	x8, [x8]
10079fd30:     	stur	x8, [x29, #-0x60]
10079fd34:     	ldp	x21, x20, [x2]
10079fd38:     	ldr	x19, [x2, #0x10]
10079fd3c:     	stp	xzr, xzr, [x29, #-0xc0]
10079fd40:     	stur	xzr, [x29, #-0xb0]
10079fd44:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
10079fd48:     	ldr	x23, [x27, #0x3b8]
10079fd4c:     	cbz	x23, 0x10079fd8c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x8c>
10079fd50:     	ldr	x8, [x23]
10079fd54:     	cmp	x8, #0x2
10079fd58:     	b.lt	0x10079fd68 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x68>
10079fd5c:     	sub	x8, x8, #0x1
10079fd60:     	str	x8, [x23]
10079fd64:     	b	0x10079fd8c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x8c>
10079fd68:     	ldr	x9, [x23, #0x10]
10079fd6c:     	cbz	x9, 0x10079fdb4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xb4>
10079fd70:     	subs	x8, x8, #0x1
10079fd74:     	str	x8, [x23]
10079fd78:     	b.ne	0x10079fd8c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x8c>
10079fd7c:     	ldr	x8, [x23, #0x8]
10079fd80:     	ldr	x8, [x8, #0x30]
10079fd84:     	mov	x0, x23
10079fd88:     	blr	x8
10079fd8c:     	adrp	x24, 0x102602000 <__MergedGlobals.79>
10079fd90:     	add	x24, x24, #0x370
10079fd94:     	ldr	x1, [x24]
10079fd98:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10079fd9c:     	ldr	x2, [x8, #0xa70]
10079fda0:     	mov	x0, x22
10079fda4:     	mov	w3, #0x28               ; =40
10079fda8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10079fdac:     	mov	x23, x0
10079fdb0:     	str	x0, [x24, #0x48]
10079fdb4:     	ldr	x9, [x22, #0x38]
10079fdb8:     	add	x10, x23, #0x58
10079fdbc:     	ldr	x8, [x9, #0x8]
10079fdc0:     	str	x8, [x23, #0x88]
10079fdc4:     	str	x10, [x9, #0x8]
10079fdc8:     	cbz	x8, 0x10079fe14 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x114>
10079fdcc:     	ldrb	w9, [x8, #0x45]
10079fdd0:     	cmp	w9, #0x1
10079fdd4:     	b.eq	0x10079fdf4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xf4>
10079fdd8:     	ldr	x9, [x8, #0x38]
10079fddc:     	ldr	x10, [x8, #0x20]
10079fde0:     	ldrsw	x11, [x10, #0xa8]
10079fde4:     	add	x10, x10, x11, lsl #1
10079fde8:     	add	x10, x10, #0xb8
10079fdec:     	cmp	x9, x10
10079fdf0:     	b.lo	0x10079fe14 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x114>
10079fdf4:     	ldr	x9, [x23, #0x80]
10079fdf8:     	cbz	x9, 0x10079fe14 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x114>
10079fdfc:     	ldr	x8, [x8, #0x28]
10079fe00:     	str	x8, [x9, #0x10]
10079fe04:     	cbz	x8, 0x10079fe14 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x114>
10079fe08:     	ldr	x9, [x8]
10079fe0c:     	add	x9, x9, #0x1
10079fe10:     	str	x9, [x8]
10079fe14:     	str	wzr, [x23, #0x40]
10079fe18:     	ldr	x8, [x23]
10079fe1c:     	add	x8, x8, #0x1
10079fe20:     	str	x8, [x23]
10079fe24:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079fe28:     	ldr	x2, [x8, #0x620]
10079fe2c:     	mov	x0, x22
10079fe30:     	mov	x1, x21
10079fe34:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079fe38:     	mov	x24, x0
10079fe3c:     	cbz	x0, 0x10079fe74 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x174>
10079fe40:     	mov	x0, x19
10079fe44:     	mov	x1, x24
10079fe48:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
10079fe4c:     	mov	x25, x0
10079fe50:     	ldr	x8, [x24]
10079fe54:     	subs	x8, x8, #0x1
10079fe58:     	str	x8, [x24]
10079fe5c:     	b.eq	0x10079fec4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x1c4>
10079fe60:     	cmp	w25, #0x1
10079fe64:     	b.eq	0x10079fedc <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x1dc>
10079fe68:     	cmn	w25, #0x1
10079fe6c:     	b.ne	0x10079ff90 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x290>
10079fe70:     	mov	x24, #0x0               ; =0
10079fe74:     	ldr	q0, [x22, #0x60]
10079fe78:     	stur	q0, [x29, #-0xc0]
10079fe7c:     	ldr	x25, [x22, #0x70]
10079fe80:     	stur	x25, [x29, #-0xb0]
10079fe84:     	stp	xzr, xzr, [x22, #0x68]
10079fe88:     	str	xzr, [x22, #0x60]
10079fe8c:     	mov	w1, #0x5e               ; =94
10079fe90:     	cbz	x25, 0x1007a06d4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x9d4>
10079fe94:     	ldr	x8, [x25, #0x18]
10079fe98:     	cmp	x8, x23
10079fe9c:     	b.eq	0x1007a0710 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xa10>
10079fea0:     	mov	x0, x23
10079fea4:     	bl	0x102443930 <_MAKE_TRACEBACK>
10079fea8:     	str	x25, [x0, #0x10]
10079feac:     	ldr	x8, [x25]
10079feb0:     	add	x8, x8, #0x1
10079feb4:     	str	x8, [x25]
10079feb8:     	ldur	x8, [x29, #-0xb0]
10079febc:     	cbnz	x8, 0x1007a06e4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x9e4>
10079fec0:     	b	0x1007a070c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xa0c>
10079fec4:     	ldr	x8, [x24, #0x8]
10079fec8:     	ldr	x8, [x8, #0x30]
10079fecc:     	mov	x0, x24
10079fed0:     	blr	x8
10079fed4:     	cmp	w25, #0x1
10079fed8:     	b.ne	0x10079fe68 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x168>
10079fedc:     	mov	x24, #0x0               ; =0
10079fee0:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079fee4:     	ldr	x25, [x25, #0x388]
10079fee8:     	ldr	x8, [x25]
10079feec:     	add	x8, x8, #0x1
10079fef0:     	str	x8, [x25]
10079fef4:     	ldr	x8, [x22, #0x38]
10079fef8:     	ldr	x9, [x8, #0x8]
10079fefc:     	ldp	x22, x9, [x9, #0x28]
10079ff00:     	str	x9, [x8, #0x8]
10079ff04:     	mov	w8, #-0x1               ; =-1
10079ff08:     	str	w8, [x22, #0x40]
10079ff0c:     	ldr	x0, [x22, #0x10]
10079ff10:     	cbz	x0, 0x10079ff34 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x234>
10079ff14:     	str	xzr, [x22, #0x10]
10079ff18:     	ldr	x8, [x0]
10079ff1c:     	subs	x8, x8, #0x1
10079ff20:     	str	x8, [x0]
10079ff24:     	b.ne	0x10079ff34 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x234>
10079ff28:     	ldr	x8, [x0, #0x8]
10079ff2c:     	ldr	x8, [x8, #0x30]
10079ff30:     	blr	x8
10079ff34:     	ldr	x8, [x22]
10079ff38:     	subs	x8, x8, #0x1
10079ff3c:     	str	x8, [x22]
10079ff40:     	b.ne	0x10079ff54 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x254>
10079ff44:     	ldr	x8, [x22, #0x8]
10079ff48:     	ldr	x8, [x8, #0x30]
10079ff4c:     	mov	x0, x22
10079ff50:     	blr	x8
10079ff54:     	str	xzr, [x22, #0x88]
10079ff58:     	cbz	x24, 0x10079ff6c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x26c>
10079ff5c:     	ldr	x8, [x24]
10079ff60:     	subs	x8, x8, #0x1
10079ff64:     	str	x8, [x24]
10079ff68:     	b.eq	0x1007a0124 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x424>
10079ff6c:     	ldr	x8, [x21]
10079ff70:     	subs	x8, x8, #0x1
10079ff74:     	str	x8, [x21]
10079ff78:     	b.eq	0x1007a0144 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x444>
10079ff7c:     	ldr	x8, [x20]
10079ff80:     	subs	x8, x8, #0x1
10079ff84:     	str	x8, [x20]
10079ff88:     	b.ne	0x1007a0890 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xb90>
10079ff8c:     	b	0x1007a0164 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x464>
10079ff90:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079ff94:     	ldr	x2, [x8, #0x3f0]
10079ff98:     	mov	x0, x22
10079ff9c:     	mov	x1, x21
10079ffa0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079ffa4:     	cbz	x0, 0x1007a00f4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x3f4>
10079ffa8:     	mov	x26, x0
10079ffac:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079ffb0:     	add	x25, x25, #0xf78
10079ffb4:     	ldr	x2, [x25, #0xb0]
10079ffb8:     	mov	x0, x22
10079ffbc:     	mov	x1, x26
10079ffc0:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10079ffc4:     	mov	x24, x0
10079ffc8:     	cbz	x0, 0x1007a0178 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x478>
10079ffcc:     	mov	w8, #0x61               ; =97
10079ffd0:     	str	w8, [x23, #0x28]
10079ffd4:     	mov	x0, x22
10079ffd8:     	mov	x1, x24
10079ffdc:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10079ffe0:     	mov	x27, x0
10079ffe4:     	ldr	x8, [x24]
10079ffe8:     	subs	x8, x8, #0x1
10079ffec:     	str	x8, [x24]
10079fff0:     	b.ne	0x1007a0004 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x304>
10079fff4:     	ldr	x8, [x24, #0x8]
10079fff8:     	ldr	x8, [x8, #0x30]
10079fffc:     	mov	x0, x24
1007a0000:     	blr	x8
1007a0004:     	cbz	x27, 0x1007a0184 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x484>
1007a0008:     	ldr	x2, [x25, #0xb8]
1007a000c:     	mov	x0, x22
1007a0010:     	mov	x1, x26
1007a0014:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1007a0018:     	mov	x25, x0
1007a001c:     	cbz	x0, 0x1007a0188 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x488>
1007a0020:     	mov	w8, #0x62               ; =98
1007a0024:     	str	w8, [x23, #0x28]
1007a0028:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a002c:     	ldr	x2, [x8, #0x628]
1007a0030:     	mov	x0, x22
1007a0034:     	mov	x1, x21
1007a0038:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007a003c:     	mov	x24, x0
1007a0040:     	cbz	x0, 0x1007a0480 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x780>
1007a0044:     	mov	w8, #0x61               ; =97
1007a0048:     	str	w8, [x23, #0x28]
1007a004c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a0050:     	ldr	x2, [x8, #0x428]
1007a0054:     	mov	x0, x22
1007a0058:     	mov	x1, x25
1007a005c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1007a0060:     	cbz	x0, 0x1007a018c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x48c>
1007a0064:     	ldr	x8, [x0]
1007a0068:     	subs	x8, x8, #0x1
1007a006c:     	str	x8, [x0]
1007a0070:     	b.ne	0x1007a0080 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x380>
1007a0074:     	ldr	x8, [x0, #0x8]
1007a0078:     	ldr	x8, [x8, #0x30]
1007a007c:     	blr	x8
1007a0080:     	ldr	x8, [x26]
1007a0084:     	subs	x8, x8, #0x1
1007a0088:     	str	x8, [x26]
1007a008c:     	b.eq	0x1007a0a0c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xd0c>
1007a0090:     	ldr	x8, [x27]
1007a0094:     	subs	x8, x8, #0x1
1007a0098:     	str	x8, [x27]
1007a009c:     	b.eq	0x1007a0a2c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xd2c>
1007a00a0:     	ldr	x8, [x25]
1007a00a4:     	subs	x8, x8, #0x1
1007a00a8:     	str	x8, [x25]
1007a00ac:     	b.eq	0x1007a0a4c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xd4c>
1007a00b0:     	adrp	x28, 0x102602000 <__MergedGlobals.79>
1007a00b4:     	add	x28, x28, #0x3f8
1007a00b8:     	ldr	x26, [x28]
1007a00bc:     	ldr	x27, [x28, #0x238]
1007a00c0:     	mov	w0, #0x2                ; =2
1007a00c4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1007a00c8:     	mov	x25, x0
1007a00cc:     	mov	x1, x26
1007a00d0:     	mov	x2, x27
1007a00d4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007a00d8:     	ldr	x2, [x28, #0x240]
1007a00dc:     	cbz	x24, 0x1007a0a60 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xd60>
1007a00e0:     	mov	x0, x25
1007a00e4:     	mov	x1, x2
1007a00e8:     	mov	x2, x24
1007a00ec:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007a00f0:     	b	0x10079fef4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x1f4>
1007a00f4:     	mov	x24, #0x0               ; =0
1007a00f8:     	ldr	q0, [x22, #0x60]
1007a00fc:     	stur	q0, [x29, #-0xc0]
1007a0100:     	ldr	x8, [x22, #0x70]
1007a0104:     	stur	x8, [x29, #-0xb0]
1007a0108:     	stp	xzr, xzr, [x22, #0x68]
1007a010c:     	str	xzr, [x22, #0x60]
1007a0110:     	str	x8, [sp, #0xc0]
1007a0114:     	ldur	q0, [x29, #-0xc0]
1007a0118:     	str	q0, [sp, #0xb0]
1007a011c:     	mov	w28, #0x61              ; =97
1007a0120:     	b	0x1007a0234 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x534>
1007a0124:     	ldr	x8, [x24, #0x8]
1007a0128:     	ldr	x8, [x8, #0x30]
1007a012c:     	mov	x0, x24
1007a0130:     	blr	x8
1007a0134:     	ldr	x8, [x21]
1007a0138:     	subs	x8, x8, #0x1
1007a013c:     	str	x8, [x21]
1007a0140:     	b.ne	0x10079ff7c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x27c>
1007a0144:     	ldr	x8, [x21, #0x8]
1007a0148:     	ldr	x8, [x8, #0x30]
1007a014c:     	mov	x0, x21
1007a0150:     	blr	x8
1007a0154:     	ldr	x8, [x20]
1007a0158:     	subs	x8, x8, #0x1
1007a015c:     	str	x8, [x20]
1007a0160:     	b.ne	0x1007a0890 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xb90>
1007a0164:     	ldr	x8, [x20, #0x8]
1007a0168:     	ldr	x8, [x8, #0x30]
1007a016c:     	mov	x0, x20
1007a0170:     	blr	x8
1007a0174:     	b	0x1007a0890 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xb90>
1007a0178:     	mov	x25, #0x0               ; =0
1007a017c:     	mov	x27, #0x0               ; =0
1007a0180:     	b	0x1007a018c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x48c>
1007a0184:     	mov	x25, #0x0               ; =0
1007a0188:     	mov	x24, #0x0               ; =0
1007a018c:     	ldr	q0, [x22, #0x60]
1007a0190:     	stur	q0, [x29, #-0xc0]
1007a0194:     	ldr	x8, [x22, #0x70]
1007a0198:     	stur	x8, [x29, #-0xb0]
1007a019c:     	stp	xzr, xzr, [x22, #0x68]
1007a01a0:     	str	xzr, [x22, #0x60]
1007a01a4:     	mov	w28, #0x61              ; =97
1007a01a8:     	ldur	q0, [x29, #-0xc0]
1007a01ac:     	str	q0, [sp, #0xb0]
1007a01b0:     	ldur	x8, [x29, #-0xb0]
1007a01b4:     	str	x8, [sp, #0xc0]
1007a01b8:     	stp	xzr, xzr, [x29, #-0xb8]
1007a01bc:     	stur	xzr, [x29, #-0xc0]
1007a01c0:     	ldr	x8, [x26]
1007a01c4:     	subs	x8, x8, #0x1
1007a01c8:     	str	x8, [x26]
1007a01cc:     	b.ne	0x1007a01e0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x4e0>
1007a01d0:     	ldr	x8, [x26, #0x8]
1007a01d4:     	ldr	x8, [x8, #0x30]
1007a01d8:     	mov	x0, x26
1007a01dc:     	blr	x8
1007a01e0:     	cbz	x27, 0x1007a0204 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x504>
1007a01e4:     	ldr	x8, [x27]
1007a01e8:     	subs	x8, x8, #0x1
1007a01ec:     	str	x8, [x27]
1007a01f0:     	b.ne	0x1007a0204 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x504>
1007a01f4:     	ldr	x8, [x27, #0x8]
1007a01f8:     	ldr	x8, [x8, #0x30]
1007a01fc:     	mov	x0, x27
1007a0200:     	blr	x8
1007a0204:     	cbz	x25, 0x1007a0230 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x530>
1007a0208:     	ldr	x8, [x25]
1007a020c:     	subs	x8, x8, #0x1
1007a0210:     	str	x8, [x25]
1007a0214:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
1007a0218:     	b.ne	0x1007a0234 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x534>
1007a021c:     	ldr	x8, [x25, #0x8]
1007a0220:     	ldr	x8, [x8, #0x30]
1007a0224:     	mov	x0, x25
1007a0228:     	blr	x8
1007a022c:     	b	0x1007a0234 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x534>
1007a0230:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
1007a0234:     	ldr	q0, [sp, #0xb0]
1007a0238:     	stur	q0, [x29, #-0xc0]
1007a023c:     	ldr	x8, [sp, #0xc0]
1007a0240:     	stur	x8, [x29, #-0xb0]
1007a0244:     	ldur	q0, [x29, #-0xc0]
1007a0248:     	str	q0, [sp, #0x90]
1007a024c:     	ldur	x8, [x29, #-0xb0]
1007a0250:     	str	x8, [sp, #0xa0]
1007a0254:     	stp	xzr, xzr, [x29, #-0xb8]
1007a0258:     	stur	xzr, [x29, #-0xc0]
1007a025c:     	ldr	x26, [x22, #0x140]
1007a0260:     	cbz	x26, 0x1007a0270 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x570>
1007a0264:     	ldr	x8, [x26]
1007a0268:     	add	x8, x8, #0x1
1007a026c:     	str	x8, [x26]
1007a0270:     	ldr	x25, [sp, #0xa0]
1007a0274:     	cbz	x25, 0x1007a02a4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x5a4>
1007a0278:     	cbz	w28, 0x1007a02e4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x5e4>
1007a027c:     	mov	x0, x23
1007a0280:     	mov	x1, x28
1007a0284:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a0288:     	str	x25, [x0, #0x10]
1007a028c:     	ldr	x8, [x25]
1007a0290:     	add	x8, x8, #0x1
1007a0294:     	str	x8, [x25]
1007a0298:     	ldr	x8, [sp, #0xa0]
1007a029c:     	cbnz	x8, 0x1007a02b8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x5b8>
1007a02a0:     	b	0x1007a02e0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x5e0>
1007a02a4:     	mov	x0, x23
1007a02a8:     	mov	x1, x28
1007a02ac:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a02b0:     	ldr	x8, [sp, #0xa0]
1007a02b4:     	cbz	x8, 0x1007a02e0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x5e0>
1007a02b8:     	ldr	x9, [x8]
1007a02bc:     	subs	x9, x9, #0x1
1007a02c0:     	str	x9, [x8]
1007a02c4:     	b.ne	0x1007a02e0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x5e0>
1007a02c8:     	ldr	x9, [x8, #0x8]
1007a02cc:     	ldr	x9, [x9, #0x30]
1007a02d0:     	mov	x25, x0
1007a02d4:     	mov	x0, x8
1007a02d8:     	blr	x9
1007a02dc:     	mov	x0, x25
1007a02e0:     	str	x0, [sp, #0xa0]
1007a02e4:     	add	x1, sp, #0x90
1007a02e8:     	mov	x0, x22
1007a02ec:     	bl	0x10079b32c <_PUBLISH_CURRENT_EXCEPTION>
1007a02f0:     	ldr	x8, [x22, #0x140]
1007a02f4:     	ldr	x1, [x8, #0x8]
1007a02f8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a02fc:     	ldr	x2, [x8, #0x640]
1007a0300:     	mov	x0, x22
1007a0304:     	bl	0x10079b46c <_EXCEPTION_MATCH_BOOL>
1007a0308:     	cbz	w0, 0x1007a0334 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x634>
1007a030c:     	cmn	w0, #0x1
1007a0310:     	b.ne	0x1007a0368 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x668>
1007a0314:     	ldr	q0, [x22, #0x60]
1007a0318:     	stur	q0, [x29, #-0xc0]
1007a031c:     	ldr	x8, [x22, #0x70]
1007a0320:     	stur	x8, [x29, #-0xb0]
1007a0324:     	stp	xzr, xzr, [x22, #0x68]
1007a0328:     	str	xzr, [x22, #0x60]
1007a032c:     	mov	w1, #0x64               ; =100
1007a0330:     	b	0x1007a0678 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x978>
1007a0334:     	sub	x1, x29, #0xc0
1007a0338:     	mov	x0, x22
1007a033c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007a0340:     	tbz	w0, #0x0, 0x1007a0b58 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xe58>
1007a0344:     	mov	w1, #0x0                ; =0
1007a0348:     	ldur	x8, [x29, #-0xb0]
1007a034c:     	cbz	x8, 0x1007a0678 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x978>
1007a0350:     	ldr	x9, [x8, #0x18]
1007a0354:     	cmp	x9, x23
1007a0358:     	b.ne	0x1007a0678 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x978>
1007a035c:     	ldr	w8, [x8, #0x24]
1007a0360:     	str	w8, [x23, #0x28]
1007a0364:     	b	0x1007a0678 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x978>
1007a0368:     	str	x26, [sp, #0x48]
1007a036c:     	ldr	x26, [x22, #0x140]
1007a0370:     	ldr	x8, [x26]
1007a0374:     	add	x8, x8, #0x1
1007a0378:     	str	x8, [x26]
1007a037c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a0380:     	ldr	x2, [x8, #0x648]
1007a0384:     	mov	x0, x22
1007a0388:     	mov	x1, x21
1007a038c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a0390:     	cbz	x0, 0x1007a060c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x90c>
1007a0394:     	mov	x27, x0
1007a0398:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a039c:     	ldr	x25, [x8, #0x650]
1007a03a0:     	mov	x0, x26
1007a03a4:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007a03a8:     	cbz	x0, 0x1007a0444 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x744>
1007a03ac:     	mov	x28, x0
1007a03b0:     	mov	w8, #0x65               ; =101
1007a03b4:     	str	w8, [x23, #0x28]
1007a03b8:     	stp	x25, x0, [x29, #-0xa0]
1007a03bc:     	sub	x2, x29, #0xa0
1007a03c0:     	mov	x0, x22
1007a03c4:     	mov	x1, x27
1007a03c8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007a03cc:     	mov	x25, x0
1007a03d0:     	ldr	x8, [x27]
1007a03d4:     	subs	x8, x8, #0x1
1007a03d8:     	str	x8, [x27]
1007a03dc:     	b.eq	0x1007a05d8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x8d8>
1007a03e0:     	ldr	x8, [x28]
1007a03e4:     	subs	x8, x8, #0x1
1007a03e8:     	str	x8, [x28]
1007a03ec:     	b.eq	0x1007a05f8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x8f8>
1007a03f0:     	cbz	x25, 0x1007a060c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x90c>
1007a03f4:     	ldr	x8, [x26]
1007a03f8:     	subs	x8, x8, #0x1
1007a03fc:     	str	x8, [x26]
1007a0400:     	b.ne	0x1007a0414 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x714>
1007a0404:     	ldr	x8, [x26, #0x8]
1007a0408:     	ldr	x8, [x8, #0x30]
1007a040c:     	mov	x0, x26
1007a0410:     	blr	x8
1007a0414:     	ldr	x0, [x22, #0x140]
1007a0418:     	ldr	x8, [sp, #0x48]
1007a041c:     	str	x8, [x22, #0x140]
1007a0420:     	cbz	x0, 0x10079fef4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x1f4>
1007a0424:     	ldr	x8, [x0]
1007a0428:     	subs	x8, x8, #0x1
1007a042c:     	str	x8, [x0]
1007a0430:     	b.ne	0x10079fef4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x1f4>
1007a0434:     	ldr	x8, [x0, #0x8]
1007a0438:     	ldr	x8, [x8, #0x30]
1007a043c:     	blr	x8
1007a0440:     	b	0x10079fef4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x1f4>
1007a0444:     	ldr	q0, [x22, #0x60]
1007a0448:     	stur	q0, [x29, #-0xc0]
1007a044c:     	ldr	x8, [x22, #0x70]
1007a0450:     	stur	x8, [x29, #-0xb0]
1007a0454:     	stp	xzr, xzr, [x22, #0x68]
1007a0458:     	str	xzr, [x22, #0x60]
1007a045c:     	ldr	x8, [x27]
1007a0460:     	subs	x8, x8, #0x1
1007a0464:     	str	x8, [x27]
1007a0468:     	b.ne	0x1007a0624 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x924>
1007a046c:     	ldr	x8, [x27, #0x8]
1007a0470:     	ldr	x8, [x8, #0x30]
1007a0474:     	mov	x0, x27
1007a0478:     	blr	x8
1007a047c:     	b	0x1007a0624 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x924>
1007a0480:     	mov	x9, x22
1007a0484:     	ldr	q0, [x9, #0x60]!
1007a0488:     	stur	q0, [x29, #-0xc0]
1007a048c:     	ldr	x8, [x9, #0x10]
1007a0490:     	stp	xzr, xzr, [x9]
1007a0494:     	str	xzr, [x9, #0x10]
1007a0498:     	stur	x8, [x29, #-0xd0]
1007a049c:     	ldur	q0, [x29, #-0xc0]
1007a04a0:     	stur	q0, [x29, #-0xe0]
1007a04a4:     	stp	xzr, xzr, [x29, #-0xb8]
1007a04a8:     	stur	xzr, [x29, #-0xc0]
1007a04ac:     	str	x9, [sp, #0x38]
1007a04b0:     	ldr	x9, [x9, #0xe0]
1007a04b4:     	cbz	x9, 0x1007a04c4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x7c4>
1007a04b8:     	ldr	x8, [x9]
1007a04bc:     	add	x8, x8, #0x1
1007a04c0:     	str	x8, [x9]
1007a04c4:     	str	x9, [sp, #0x48]
1007a04c8:     	ldur	x28, [x29, #-0xd0]
1007a04cc:     	mov	x0, x23
1007a04d0:     	mov	w1, #0x62               ; =98
1007a04d4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a04d8:     	cbz	x28, 0x1007a0500 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x800>
1007a04dc:     	str	x28, [x0, #0x10]
1007a04e0:     	ldr	x8, [x28]
1007a04e4:     	cbnz	x8, 0x1007a0500 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x800>
1007a04e8:     	ldr	x8, [x28, #0x8]
1007a04ec:     	ldr	x8, [x8, #0x30]
1007a04f0:     	str	x0, [sp, #0x40]
1007a04f4:     	mov	x0, x28
1007a04f8:     	blr	x8
1007a04fc:     	ldr	x0, [sp, #0x40]
1007a0500:     	stur	x0, [x29, #-0xd0]
1007a0504:     	sub	x1, x29, #0xe0
1007a0508:     	mov	x0, x22
1007a050c:     	bl	0x10079b32c <_PUBLISH_CURRENT_EXCEPTION>
1007a0510:     	ldr	x8, [x22, #0x140]
1007a0514:     	ldr	x1, [x8, #0x8]
1007a0518:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a051c:     	ldr	x8, [x8, #0xc0]
1007a0520:     	ldr	x2, [x8]
1007a0524:     	mov	x0, x22
1007a0528:     	bl	0x10079b46c <_EXCEPTION_MATCH_BOOL>
1007a052c:     	str	w0, [sp, #0x40]
1007a0530:     	cbz	w0, 0x1007a0960 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xc60>
1007a0534:     	ldr	x8, [x22, #0x140]
1007a0538:     	ldr	x9, [x8, #0x8]
1007a053c:     	ldr	x10, [x8, #0x28]
1007a0540:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a0544:     	ldr	x11, [x11, #0x388]
1007a0548:     	cmp	x10, #0x0
1007a054c:     	csel	x10, x11, x10, eq
1007a0550:     	mov	w11, #0x61              ; =97
1007a0554:     	str	w11, [x23, #0x28]
1007a0558:     	stp	x9, x8, [x29, #-0x80]
1007a055c:     	stur	x10, [x29, #-0x70]
1007a0560:     	sub	x2, x29, #0x80
1007a0564:     	mov	x0, x22
1007a0568:     	mov	x1, x25
1007a056c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1007a0570:     	cbz	x0, 0x1007a05b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x8b0>
1007a0574:     	mov	x28, x0
1007a0578:     	bl	0x10079b26c <_CHECK_IF_TRUE>
1007a057c:     	ldr	x8, [x28]
1007a0580:     	subs	x8, x8, #0x1
1007a0584:     	str	x8, [x28]
1007a0588:     	b.ne	0x1007a05a4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x8a4>
1007a058c:     	ldr	x8, [x28, #0x8]
1007a0590:     	ldr	x8, [x8, #0x30]
1007a0594:     	str	w0, [sp, #0x34]
1007a0598:     	mov	x0, x28
1007a059c:     	blr	x8
1007a05a0:     	ldr	w0, [sp, #0x34]
1007a05a4:     	cbz	w0, 0x1007a0960 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xc60>
1007a05a8:     	cmn	w0, #0x1
1007a05ac:     	b.ne	0x1007a0b18 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xe18>
1007a05b0:     	ldr	q0, [x22, #0x60]
1007a05b4:     	stur	q0, [x29, #-0xc0]
1007a05b8:     	ldr	x8, [x22, #0x70]
1007a05bc:     	stur	x8, [x29, #-0xb0]
1007a05c0:     	ldr	x8, [sp, #0x38]
1007a05c4:     	stp	xzr, xzr, [x8, #0x8]
1007a05c8:     	str	xzr, [x8]
1007a05cc:     	mov	w28, #0x61              ; =97
1007a05d0:     	ldr	w24, [sp, #0x40]
1007a05d4:     	b	0x1007a0994 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xc94>
1007a05d8:     	ldr	x8, [x27, #0x8]
1007a05dc:     	ldr	x8, [x8, #0x30]
1007a05e0:     	mov	x0, x27
1007a05e4:     	blr	x8
1007a05e8:     	ldr	x8, [x28]
1007a05ec:     	subs	x8, x8, #0x1
1007a05f0:     	str	x8, [x28]
1007a05f4:     	b.ne	0x1007a03f0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x6f0>
1007a05f8:     	ldr	x8, [x28, #0x8]
1007a05fc:     	ldr	x8, [x8, #0x30]
1007a0600:     	mov	x0, x28
1007a0604:     	blr	x8
1007a0608:     	cbnz	x25, 0x1007a03f4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x6f4>
1007a060c:     	ldr	q0, [x22, #0x60]
1007a0610:     	stur	q0, [x29, #-0xc0]
1007a0614:     	ldr	x8, [x22, #0x70]
1007a0618:     	stur	x8, [x29, #-0xb0]
1007a061c:     	stp	xzr, xzr, [x22, #0x68]
1007a0620:     	str	xzr, [x22, #0x60]
1007a0624:     	ldur	q0, [x29, #-0xc0]
1007a0628:     	stur	q0, [x29, #-0xa0]
1007a062c:     	ldur	x8, [x29, #-0xb0]
1007a0630:     	stur	x8, [x29, #-0x90]
1007a0634:     	stp	xzr, xzr, [x29, #-0xb8]
1007a0638:     	stur	xzr, [x29, #-0xc0]
1007a063c:     	ldr	x8, [x26]
1007a0640:     	subs	x8, x8, #0x1
1007a0644:     	str	x8, [x26]
1007a0648:     	b.ne	0x1007a065c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x95c>
1007a064c:     	ldr	x8, [x26, #0x8]
1007a0650:     	ldr	x8, [x8, #0x30]
1007a0654:     	mov	x0, x26
1007a0658:     	blr	x8
1007a065c:     	ldur	q0, [x29, #-0xa0]
1007a0660:     	stur	q0, [x29, #-0xc0]
1007a0664:     	ldur	x8, [x29, #-0x90]
1007a0668:     	stur	x8, [x29, #-0xb0]
1007a066c:     	mov	w1, #0x65               ; =101
1007a0670:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
1007a0674:     	ldr	x26, [sp, #0x48]
1007a0678:     	ldur	q0, [x29, #-0xc0]
1007a067c:     	str	q0, [sp, #0x70]
1007a0680:     	ldur	x8, [x29, #-0xb0]
1007a0684:     	str	x8, [sp, #0x80]
1007a0688:     	stp	xzr, xzr, [x29, #-0xb8]
1007a068c:     	stur	xzr, [x29, #-0xc0]
1007a0690:     	ldr	x0, [x22, #0x140]
1007a0694:     	str	x26, [x22, #0x140]
1007a0698:     	cbz	x0, 0x1007a06c0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x9c0>
1007a069c:     	ldr	x8, [x0]
1007a06a0:     	subs	x8, x8, #0x1
1007a06a4:     	str	x8, [x0]
1007a06a8:     	b.ne	0x1007a06c0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x9c0>
1007a06ac:     	ldr	x8, [x0, #0x8]
1007a06b0:     	ldr	x8, [x8, #0x30]
1007a06b4:     	mov	x25, x1
1007a06b8:     	blr	x8
1007a06bc:     	mov	x1, x25
1007a06c0:     	ldr	q0, [sp, #0x70]
1007a06c4:     	stur	q0, [x29, #-0xc0]
1007a06c8:     	ldr	x25, [sp, #0x80]
1007a06cc:     	stur	x25, [x29, #-0xb0]
1007a06d0:     	cbnz	x25, 0x10079fe94 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x194>
1007a06d4:     	mov	x0, x23
1007a06d8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a06dc:     	ldur	x8, [x29, #-0xb0]
1007a06e0:     	cbz	x8, 0x1007a070c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xa0c>
1007a06e4:     	ldr	x9, [x8]
1007a06e8:     	subs	x9, x9, #0x1
1007a06ec:     	str	x9, [x8]
1007a06f0:     	b.ne	0x1007a070c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xa0c>
1007a06f4:     	ldr	x9, [x8, #0x8]
1007a06f8:     	ldr	x9, [x9, #0x30]
1007a06fc:     	mov	x25, x0
1007a0700:     	mov	x0, x8
1007a0704:     	blr	x9
1007a0708:     	mov	x0, x25
1007a070c:     	stur	x0, [x29, #-0xb0]
1007a0710:     	stp	x24, xzr, [sp, #0x18]
1007a0714:     	stp	x20, x19, [sp, #0x8]
1007a0718:     	str	x21, [sp]
1007a071c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007a0720:     	add	x1, x1, #0xbcc
1007a0724:     	mov	x0, x23
1007a0728:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007a072c:     	ldr	x0, [x27, #0x3b8]
1007a0730:     	cmp	x23, x0
1007a0734:     	b.ne	0x1007a0758 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xa58>
1007a0738:     	ldr	x8, [x0]
1007a073c:     	subs	x8, x8, #0x1
1007a0740:     	str	x8, [x0]
1007a0744:     	b.ne	0x1007a0754 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xa54>
1007a0748:     	ldr	x8, [x0, #0x8]
1007a074c:     	ldr	x8, [x8, #0x30]
1007a0750:     	blr	x8
1007a0754:     	str	xzr, [x27, #0x3b8]
1007a0758:     	ldr	x8, [x22, #0x38]
1007a075c:     	ldr	x9, [x8, #0x8]
1007a0760:     	ldp	x23, x9, [x9, #0x28]
1007a0764:     	str	x9, [x8, #0x8]
1007a0768:     	mov	w8, #-0x1               ; =-1
1007a076c:     	str	w8, [x23, #0x40]
1007a0770:     	ldr	x0, [x23, #0x10]
1007a0774:     	cbz	x0, 0x1007a078c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xa8c>
1007a0778:     	str	xzr, [x23, #0x10]
1007a077c:     	ldr	x8, [x0]
1007a0780:     	subs	x8, x8, #0x1
1007a0784:     	str	x8, [x0]
1007a0788:     	b.eq	0x1007a0940 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xc40>
1007a078c:     	ldr	x8, [x23]
1007a0790:     	subs	x8, x8, #0x1
1007a0794:     	str	x8, [x23]
1007a0798:     	b.ne	0x1007a07ac <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xaac>
1007a079c:     	ldr	x8, [x23, #0x8]
1007a07a0:     	ldr	x8, [x8, #0x30]
1007a07a4:     	mov	x0, x23
1007a07a8:     	blr	x8
1007a07ac:     	str	xzr, [x23, #0x88]
1007a07b0:     	ldur	q0, [x29, #-0xc0]
1007a07b4:     	str	q0, [sp, #0x50]
1007a07b8:     	ldur	x8, [x29, #-0xb0]
1007a07bc:     	str	x8, [sp, #0x60]
1007a07c0:     	stp	xzr, xzr, [x29, #-0xc0]
1007a07c4:     	stur	xzr, [x29, #-0xb0]
1007a07c8:     	cbz	x24, 0x1007a07ec <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xaec>
1007a07cc:     	ldr	x8, [x24]
1007a07d0:     	subs	x8, x8, #0x1
1007a07d4:     	str	x8, [x24]
1007a07d8:     	b.ne	0x1007a07ec <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xaec>
1007a07dc:     	ldr	x8, [x24, #0x8]
1007a07e0:     	ldr	x8, [x8, #0x30]
1007a07e4:     	mov	x0, x24
1007a07e8:     	blr	x8
1007a07ec:     	ldr	q0, [sp, #0x50]
1007a07f0:     	stur	q0, [x29, #-0xc0]
1007a07f4:     	ldr	x8, [sp, #0x60]
1007a07f8:     	stur	x8, [x29, #-0xb0]
1007a07fc:     	ldr	x8, [x21]
1007a0800:     	subs	x8, x8, #0x1
1007a0804:     	str	x8, [x21]
1007a0808:     	b.eq	0x1007a08ec <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xbec>
1007a080c:     	ldr	x8, [x20]
1007a0810:     	subs	x8, x8, #0x1
1007a0814:     	str	x8, [x20]
1007a0818:     	b.eq	0x1007a090c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xc0c>
1007a081c:     	ldr	x8, [x19]
1007a0820:     	subs	x8, x8, #0x1
1007a0824:     	str	x8, [x19]
1007a0828:     	b.eq	0x1007a092c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xc2c>
1007a082c:     	ldur	x8, [x29, #-0xb0]
1007a0830:     	ldp	x0, x20, [x22, #0x60]
1007a0834:     	ldr	x19, [x22, #0x70]
1007a0838:     	ldur	q0, [x29, #-0xc0]
1007a083c:     	str	q0, [x22, #0x60]
1007a0840:     	str	x8, [x22, #0x70]
1007a0844:     	cbz	x0, 0x1007a0864 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xb64>
1007a0848:     	ldr	x8, [x0]
1007a084c:     	subs	x8, x8, #0x1
1007a0850:     	str	x8, [x0]
1007a0854:     	b.ne	0x1007a0864 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xb64>
1007a0858:     	ldr	x8, [x0, #0x8]
1007a085c:     	ldr	x8, [x8, #0x30]
1007a0860:     	blr	x8
1007a0864:     	cbz	x20, 0x1007a0888 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xb88>
1007a0868:     	ldr	x8, [x20]
1007a086c:     	subs	x8, x8, #0x1
1007a0870:     	str	x8, [x20]
1007a0874:     	b.ne	0x1007a0888 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xb88>
1007a0878:     	ldr	x8, [x20, #0x8]
1007a087c:     	ldr	x8, [x8, #0x30]
1007a0880:     	mov	x0, x20
1007a0884:     	blr	x8
1007a0888:     	mov	x25, #0x0               ; =0
1007a088c:     	cbz	x19, 0x1007a08b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xbb0>
1007a0890:     	ldr	x8, [x19]
1007a0894:     	subs	x8, x8, #0x1
1007a0898:     	str	x8, [x19]
1007a089c:     	b.ne	0x1007a08b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xbb0>
1007a08a0:     	ldr	x8, [x19, #0x8]
1007a08a4:     	ldr	x8, [x8, #0x30]
1007a08a8:     	mov	x0, x19
1007a08ac:     	blr	x8
1007a08b0:     	ldur	x8, [x29, #-0x60]
1007a08b4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a08b8:     	ldr	x9, [x9, #0x10]
1007a08bc:     	ldr	x9, [x9]
1007a08c0:     	cmp	x9, x8
1007a08c4:     	b.ne	0x1007a0b7c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xe7c>
1007a08c8:     	mov	x0, x25
1007a08cc:     	ldp	x29, x30, [sp, #0x1d0]
1007a08d0:     	ldp	x20, x19, [sp, #0x1c0]
1007a08d4:     	ldp	x22, x21, [sp, #0x1b0]
1007a08d8:     	ldp	x24, x23, [sp, #0x1a0]
1007a08dc:     	ldp	x26, x25, [sp, #0x190]
1007a08e0:     	ldp	x28, x27, [sp, #0x180]
1007a08e4:     	add	sp, sp, #0x1e0
1007a08e8:     	ret
1007a08ec:     	ldr	x8, [x21, #0x8]
1007a08f0:     	ldr	x8, [x8, #0x30]
1007a08f4:     	mov	x0, x21
1007a08f8:     	blr	x8
1007a08fc:     	ldr	x8, [x20]
1007a0900:     	subs	x8, x8, #0x1
1007a0904:     	str	x8, [x20]
1007a0908:     	b.ne	0x1007a081c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xb1c>
1007a090c:     	ldr	x8, [x20, #0x8]
1007a0910:     	ldr	x8, [x8, #0x30]
1007a0914:     	mov	x0, x20
1007a0918:     	blr	x8
1007a091c:     	ldr	x8, [x19]
1007a0920:     	subs	x8, x8, #0x1
1007a0924:     	str	x8, [x19]
1007a0928:     	b.ne	0x1007a082c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xb2c>
1007a092c:     	ldr	x8, [x19, #0x8]
1007a0930:     	ldr	x8, [x8, #0x30]
1007a0934:     	mov	x0, x19
1007a0938:     	blr	x8
1007a093c:     	b	0x1007a082c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xb2c>
1007a0940:     	ldr	x8, [x0, #0x8]
1007a0944:     	ldr	x8, [x8, #0x30]
1007a0948:     	blr	x8
1007a094c:     	ldr	x8, [x23]
1007a0950:     	subs	x8, x8, #0x1
1007a0954:     	str	x8, [x23]
1007a0958:     	b.ne	0x1007a07ac <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xaac>
1007a095c:     	b	0x1007a079c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xa9c>
1007a0960:     	sub	x1, x29, #0xc0
1007a0964:     	mov	x0, x22
1007a0968:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007a096c:     	tbz	w0, #0x0, 0x1007a0b68 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xe68>
1007a0970:     	mov	w28, #0x0               ; =0
1007a0974:     	ldr	w24, [sp, #0x40]
1007a0978:     	ldur	x8, [x29, #-0xb0]
1007a097c:     	cbz	x8, 0x1007a0994 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xc94>
1007a0980:     	ldr	x9, [x8, #0x18]
1007a0984:     	cmp	x9, x23
1007a0988:     	b.ne	0x1007a0994 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xc94>
1007a098c:     	ldr	w8, [x8, #0x24]
1007a0990:     	str	w8, [x23, #0x28]
1007a0994:     	ldur	q0, [x29, #-0xc0]
1007a0998:     	stur	q0, [x29, #-0x80]
1007a099c:     	ldur	x8, [x29, #-0xb0]
1007a09a0:     	stur	x8, [x29, #-0x70]
1007a09a4:     	stp	xzr, xzr, [x29, #-0xb8]
1007a09a8:     	stur	xzr, [x29, #-0xc0]
1007a09ac:     	ldr	x0, [x22, #0x140]
1007a09b0:     	ldr	x8, [sp, #0x48]
1007a09b4:     	str	x8, [x22, #0x140]
1007a09b8:     	cbz	x0, 0x1007a09d8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xcd8>
1007a09bc:     	ldr	x8, [x0]
1007a09c0:     	subs	x8, x8, #0x1
1007a09c4:     	str	x8, [x0]
1007a09c8:     	b.ne	0x1007a09d8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xcd8>
1007a09cc:     	ldr	x8, [x0, #0x8]
1007a09d0:     	ldr	x8, [x8, #0x30]
1007a09d4:     	blr	x8
1007a09d8:     	ldur	q0, [x29, #-0x80]
1007a09dc:     	str	q0, [sp, #0xd0]
1007a09e0:     	ldur	x8, [x29, #-0x70]
1007a09e4:     	str	x8, [sp, #0xe0]
1007a09e8:     	stp	xzr, xzr, [x29, #-0xb8]
1007a09ec:     	stur	xzr, [x29, #-0xc0]
1007a09f0:     	cbz	w24, 0x1007a0ad8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xdd8>
1007a09f4:     	mov	x24, #0x0               ; =0
1007a09f8:     	ldur	q0, [x29, #-0x80]
1007a09fc:     	stur	q0, [x29, #-0xc0]
1007a0a00:     	ldur	x8, [x29, #-0x70]
1007a0a04:     	stur	x8, [x29, #-0xb0]
1007a0a08:     	b	0x1007a01a8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x4a8>
1007a0a0c:     	ldr	x8, [x26, #0x8]
1007a0a10:     	ldr	x8, [x8, #0x30]
1007a0a14:     	mov	x0, x26
1007a0a18:     	blr	x8
1007a0a1c:     	ldr	x8, [x27]
1007a0a20:     	subs	x8, x8, #0x1
1007a0a24:     	str	x8, [x27]
1007a0a28:     	b.ne	0x1007a00a0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x3a0>
1007a0a2c:     	ldr	x8, [x27, #0x8]
1007a0a30:     	ldr	x8, [x8, #0x30]
1007a0a34:     	mov	x0, x27
1007a0a38:     	blr	x8
1007a0a3c:     	ldr	x8, [x25]
1007a0a40:     	subs	x8, x8, #0x1
1007a0a44:     	str	x8, [x25]
1007a0a48:     	b.ne	0x1007a00b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x3b0>
1007a0a4c:     	ldr	x8, [x25, #0x8]
1007a0a50:     	ldr	x8, [x8, #0x30]
1007a0a54:     	mov	x0, x25
1007a0a58:     	blr	x8
1007a0a5c:     	b	0x1007a00b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x3b0>
1007a0a60:     	sub	x1, x29, #0xc0
1007a0a64:     	mov	x0, x22
1007a0a68:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007a0a6c:     	ldur	x8, [x29, #-0xc0]
1007a0a70:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a0a74:     	ldr	x9, [x9, #0x388]
1007a0a78:     	cmp	x8, x9
1007a0a7c:     	b.eq	0x1007a0a9c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xd9c>
1007a0a80:     	cbz	x8, 0x1007a0a9c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xd9c>
1007a0a84:     	sub	x8, x29, #0xc0
1007a0a88:     	sub	x1, x29, #0xc0
1007a0a8c:     	orr	x2, x8, #0x8
1007a0a90:     	add	x3, x8, #0x10
1007a0a94:     	mov	x0, x22
1007a0a98:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007a0a9c:     	ldur	x1, [x29, #-0xb8]
1007a0aa0:     	ldr	x0, [x22, #0x140]
1007a0aa4:     	bl	0x10079b628 <_CHAIN_EXCEPTION>
1007a0aa8:     	ldr	x8, [x25]
1007a0aac:     	subs	x8, x8, #0x1
1007a0ab0:     	str	x8, [x25]
1007a0ab4:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
1007a0ab8:     	b.ne	0x1007a0acc <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xdcc>
1007a0abc:     	ldr	x8, [x25, #0x8]
1007a0ac0:     	ldr	x8, [x8, #0x30]
1007a0ac4:     	mov	x0, x25
1007a0ac8:     	blr	x8
1007a0acc:     	mov	x24, #0x0               ; =0
1007a0ad0:     	mov	w28, #0x63              ; =99
1007a0ad4:     	b	0x1007a0244 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x544>
1007a0ad8:     	mov	w8, #0x61               ; =97
1007a0adc:     	str	w8, [x23, #0x28]
1007a0ae0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a0ae4:     	ldr	x2, [x8, #0x428]
1007a0ae8:     	mov	x0, x22
1007a0aec:     	mov	x1, x25
1007a0af0:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1007a0af4:     	cbz	x0, 0x1007a0b2c <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xe2c>
1007a0af8:     	ldr	x8, [x0]
1007a0afc:     	subs	x8, x8, #0x1
1007a0b00:     	str	x8, [x0]
1007a0b04:     	b.ne	0x1007a09f4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xcf4>
1007a0b08:     	ldr	x8, [x0, #0x8]
1007a0b0c:     	ldr	x8, [x8, #0x30]
1007a0b10:     	blr	x8
1007a0b14:     	b	0x1007a09f4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xcf4>
1007a0b18:     	ldr	x0, [x22, #0x140]
1007a0b1c:     	ldr	x8, [sp, #0x48]
1007a0b20:     	str	x8, [x22, #0x140]
1007a0b24:     	cbnz	x0, 0x1007a0064 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x364>
1007a0b28:     	b	0x1007a0080 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x380>
1007a0b2c:     	ldr	q0, [x22, #0x60]
1007a0b30:     	stur	q0, [x29, #-0xc0]
1007a0b34:     	ldr	x8, [x22, #0x70]
1007a0b38:     	stur	x8, [x29, #-0xb0]
1007a0b3c:     	ldr	x8, [sp, #0x38]
1007a0b40:     	stp	xzr, xzr, [x8, #0x8]
1007a0b44:     	str	xzr, [x8]
1007a0b48:     	add	x0, sp, #0xd0
1007a0b4c:     	bl	0x10079b590 <_RELEASE_ERROR_OCCURRED_STATE>
1007a0b50:     	mov	x24, #0x0               ; =0
1007a0b54:     	b	0x1007a01a4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x4a4>
1007a0b58:     	mov	w1, #0x60               ; =96
1007a0b5c:     	ldur	x8, [x29, #-0xb0]
1007a0b60:     	cbnz	x8, 0x1007a0350 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x650>
1007a0b64:     	b	0x1007a0678 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0x978>
1007a0b68:     	mov	w28, #0x61              ; =97
1007a0b6c:     	ldr	w24, [sp, #0x40]
1007a0b70:     	ldur	x8, [x29, #-0xb0]
1007a0b74:     	cbnz	x8, 0x1007a0980 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xc80>
1007a0b78:     	b	0x1007a0994 <_impl_backend$services$canvas_shortcuts_route_service$$$function__5_handle_get+0xc94>
1007a0b7c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001007a0b80 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post>:
1007a0b80:     	stp	x28, x27, [sp, #-0x60]!
1007a0b84:     	stp	x26, x25, [sp, #0x10]
1007a0b88:     	stp	x24, x23, [sp, #0x20]
1007a0b8c:     	stp	x22, x21, [sp, #0x30]
1007a0b90:     	stp	x20, x19, [sp, #0x40]
1007a0b94:     	stp	x29, x30, [sp, #0x50]
1007a0b98:     	add	x29, sp, #0x50
1007a0b9c:     	sub	sp, sp, #0x2a0
1007a0ba0:     	mov	x22, x0
1007a0ba4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a0ba8:     	ldr	x8, [x8, #0x10]
1007a0bac:     	ldr	x8, [x8]
1007a0bb0:     	stur	x8, [x29, #-0x60]
1007a0bb4:     	ldp	x21, x26, [x2]
1007a0bb8:     	ldp	x24, x19, [x2, #0x10]
1007a0bbc:     	stp	xzr, xzr, [x29, #-0x100]
1007a0bc0:     	stur	xzr, [x29, #-0xf0]
1007a0bc4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a0bc8:     	ldr	x23, [x8, #0x3c0]
1007a0bcc:     	cbz	x23, 0x1007a0c0c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x8c>
1007a0bd0:     	ldr	x8, [x23]
1007a0bd4:     	cmp	x8, #0x2
1007a0bd8:     	b.lt	0x1007a0be8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x68>
1007a0bdc:     	sub	x8, x8, #0x1
1007a0be0:     	str	x8, [x23]
1007a0be4:     	b	0x1007a0c0c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x8c>
1007a0be8:     	ldr	x9, [x23, #0x10]
1007a0bec:     	cbz	x9, 0x1007a0c34 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xb4>
1007a0bf0:     	subs	x8, x8, #0x1
1007a0bf4:     	str	x8, [x23]
1007a0bf8:     	b.ne	0x1007a0c0c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x8c>
1007a0bfc:     	ldr	x8, [x23, #0x8]
1007a0c00:     	ldr	x8, [x8, #0x30]
1007a0c04:     	mov	x0, x23
1007a0c08:     	blr	x8
1007a0c0c:     	adrp	x20, 0x102602000 <__MergedGlobals.79>
1007a0c10:     	add	x20, x20, #0x378
1007a0c14:     	ldr	x1, [x20]
1007a0c18:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007a0c1c:     	ldr	x2, [x8, #0xa70]
1007a0c20:     	mov	x0, x22
1007a0c24:     	mov	w3, #0x58               ; =88
1007a0c28:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007a0c2c:     	mov	x23, x0
1007a0c30:     	str	x0, [x20, #0x48]
1007a0c34:     	ldr	x9, [x22, #0x38]
1007a0c38:     	add	x10, x23, #0x58
1007a0c3c:     	ldr	x8, [x9, #0x8]
1007a0c40:     	str	x8, [x23, #0x88]
1007a0c44:     	str	x10, [x9, #0x8]
1007a0c48:     	cbz	x8, 0x1007a0c94 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x114>
1007a0c4c:     	ldrb	w9, [x8, #0x45]
1007a0c50:     	cmp	w9, #0x1
1007a0c54:     	b.eq	0x1007a0c74 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xf4>
1007a0c58:     	ldr	x9, [x8, #0x38]
1007a0c5c:     	ldr	x10, [x8, #0x20]
1007a0c60:     	ldrsw	x11, [x10, #0xa8]
1007a0c64:     	add	x10, x10, x11, lsl #1
1007a0c68:     	add	x10, x10, #0xb8
1007a0c6c:     	cmp	x9, x10
1007a0c70:     	b.lo	0x1007a0c94 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x114>
1007a0c74:     	ldr	x9, [x23, #0x80]
1007a0c78:     	cbz	x9, 0x1007a0c94 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x114>
1007a0c7c:     	ldr	x8, [x8, #0x28]
1007a0c80:     	str	x8, [x9, #0x10]
1007a0c84:     	cbz	x8, 0x1007a0c94 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x114>
1007a0c88:     	ldr	x9, [x8]
1007a0c8c:     	add	x9, x9, #0x1
1007a0c90:     	str	x9, [x8]
1007a0c94:     	str	wzr, [x23, #0x40]
1007a0c98:     	ldr	x8, [x23]
1007a0c9c:     	add	x8, x8, #0x1
1007a0ca0:     	str	x8, [x23]
1007a0ca4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a0ca8:     	ldr	x2, [x8, #0x620]
1007a0cac:     	mov	x0, x22
1007a0cb0:     	mov	x1, x21
1007a0cb4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a0cb8:     	cbz	x0, 0x1007a0d20 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1a0>
1007a0cbc:     	mov	x20, x0
1007a0cc0:     	mov	x0, x24
1007a0cc4:     	mov	x1, x20
1007a0cc8:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
1007a0ccc:     	mov	x25, x0
1007a0cd0:     	ldr	x8, [x20]
1007a0cd4:     	subs	x8, x8, #0x1
1007a0cd8:     	str	x8, [x20]
1007a0cdc:     	b.eq	0x1007a10fc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x57c>
1007a0ce0:     	cmp	w25, #0x1
1007a0ce4:     	b.eq	0x1007a1114 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x594>
1007a0ce8:     	cmn	w25, #0x1
1007a0cec:     	str	x22, [sp, #0xa8]
1007a0cf0:     	b.ne	0x1007a1310 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x790>
1007a0cf4:     	mov	x10, #0x0               ; =0
1007a0cf8:     	mov	x27, #0x0               ; =0
1007a0cfc:     	mov	x9, #0x0                ; =0
1007a0d00:     	stp	xzr, xzr, [sp, #0x98]
1007a0d04:     	mov	x28, #0x0               ; =0
1007a0d08:     	ldr	q0, [x22, #0x60]
1007a0d0c:     	stur	q0, [x29, #-0x100]
1007a0d10:     	ldr	x8, [x22, #0x70]
1007a0d14:     	stur	x8, [x29, #-0xf0]
1007a0d18:     	stp	xzr, xzr, [x22, #0x68]
1007a0d1c:     	b	0x1007a0d4c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1cc>
1007a0d20:     	mov	x10, #0x0               ; =0
1007a0d24:     	mov	x27, #0x0               ; =0
1007a0d28:     	mov	x9, #0x0                ; =0
1007a0d2c:     	stp	xzr, xzr, [sp, #0x98]
1007a0d30:     	mov	x28, #0x0               ; =0
1007a0d34:     	ldr	q0, [x22, #0x60]
1007a0d38:     	stur	q0, [x29, #-0x100]
1007a0d3c:     	ldr	x8, [x22, #0x70]
1007a0d40:     	stur	x8, [x29, #-0xf0]
1007a0d44:     	stp	xzr, xzr, [x22, #0x68]
1007a0d48:     	str	x22, [sp, #0xa8]
1007a0d4c:     	str	xzr, [x22, #0x60]
1007a0d50:     	mov	w1, #0x68               ; =104
1007a0d54:     	mov	x11, x24
1007a0d58:     	mov	x22, x19
1007a0d5c:     	mov	x20, x21
1007a0d60:     	ldur	x24, [x29, #-0xf0]
1007a0d64:     	cbz	x24, 0x1007a0dac <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x22c>
1007a0d68:     	ldr	x8, [x24, #0x18]
1007a0d6c:     	cmp	x8, x23
1007a0d70:     	b.eq	0x1007a0e10 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x290>
1007a0d74:     	mov	x19, x28
1007a0d78:     	mov	x28, x11
1007a0d7c:     	mov	x25, x10
1007a0d80:     	mov	x21, x27
1007a0d84:     	mov	x27, x9
1007a0d88:     	mov	x0, x23
1007a0d8c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a0d90:     	str	x24, [x0, #0x10]
1007a0d94:     	ldr	x8, [x24]
1007a0d98:     	add	x8, x8, #0x1
1007a0d9c:     	str	x8, [x24]
1007a0da0:     	ldur	x8, [x29, #-0xf0]
1007a0da4:     	cbnz	x8, 0x1007a0dd0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x250>
1007a0da8:     	b	0x1007a0df8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x278>
1007a0dac:     	mov	x19, x28
1007a0db0:     	mov	x28, x11
1007a0db4:     	mov	x25, x10
1007a0db8:     	mov	x21, x27
1007a0dbc:     	mov	x27, x9
1007a0dc0:     	mov	x0, x23
1007a0dc4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a0dc8:     	ldur	x8, [x29, #-0xf0]
1007a0dcc:     	cbz	x8, 0x1007a0df8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x278>
1007a0dd0:     	ldr	x9, [x8]
1007a0dd4:     	subs	x9, x9, #0x1
1007a0dd8:     	str	x9, [x8]
1007a0ddc:     	b.ne	0x1007a0df8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x278>
1007a0de0:     	ldr	x9, [x8, #0x8]
1007a0de4:     	ldr	x9, [x9, #0x30]
1007a0de8:     	mov	x24, x0
1007a0dec:     	mov	x0, x8
1007a0df0:     	blr	x9
1007a0df4:     	mov	x0, x24
1007a0df8:     	stur	x0, [x29, #-0xf0]
1007a0dfc:     	mov	x9, x27
1007a0e00:     	mov	x27, x21
1007a0e04:     	mov	x10, x25
1007a0e08:     	mov	x11, x28
1007a0e0c:     	mov	x28, x19
1007a0e10:     	stp	x10, xzr, [sp, #0x48]
1007a0e14:     	mov	x25, x10
1007a0e18:     	mov	x21, x27
1007a0e1c:     	stp	x9, x27, [sp, #0x38]
1007a0e20:     	mov	x27, x9
1007a0e24:     	ldr	x8, [sp, #0x98]
1007a0e28:     	str	x8, [sp, #0x30]
1007a0e2c:     	ldr	x8, [sp, #0xa0]
1007a0e30:     	stp	x28, x8, [sp, #0x20]
1007a0e34:     	mov	x19, x28
1007a0e38:     	stp	x11, x22, [sp, #0x10]
1007a0e3c:     	mov	x28, x11
1007a0e40:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007a0e44:     	add	x1, x1, #0xbc0
1007a0e48:     	stp	x20, x26, [sp]
1007a0e4c:     	mov	x0, x23
1007a0e50:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007a0e54:     	adrp	x24, 0x102602000 <__MergedGlobals.79>
1007a0e58:     	ldr	x0, [x24, #0x3c0]
1007a0e5c:     	cmp	x23, x0
1007a0e60:     	b.ne	0x1007a0e84 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x304>
1007a0e64:     	ldr	x8, [x0]
1007a0e68:     	subs	x8, x8, #0x1
1007a0e6c:     	str	x8, [x0]
1007a0e70:     	b.ne	0x1007a0e80 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x300>
1007a0e74:     	ldr	x8, [x0, #0x8]
1007a0e78:     	ldr	x8, [x8, #0x30]
1007a0e7c:     	blr	x8
1007a0e80:     	str	xzr, [x24, #0x3c0]
1007a0e84:     	ldr	x8, [sp, #0xa8]
1007a0e88:     	ldr	x8, [x8, #0x38]
1007a0e8c:     	ldr	x9, [x8, #0x8]
1007a0e90:     	ldp	x23, x9, [x9, #0x28]
1007a0e94:     	str	x9, [x8, #0x8]
1007a0e98:     	mov	w8, #-0x1               ; =-1
1007a0e9c:     	str	w8, [x23, #0x40]
1007a0ea0:     	ldr	x0, [x23, #0x10]
1007a0ea4:     	cbz	x0, 0x1007a0ebc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x33c>
1007a0ea8:     	str	xzr, [x23, #0x10]
1007a0eac:     	ldr	x8, [x0]
1007a0eb0:     	subs	x8, x8, #0x1
1007a0eb4:     	str	x8, [x0]
1007a0eb8:     	b.eq	0x1007a1388 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x808>
1007a0ebc:     	ldr	x8, [x23]
1007a0ec0:     	subs	x8, x8, #0x1
1007a0ec4:     	str	x8, [x23]
1007a0ec8:     	b.ne	0x1007a0edc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x35c>
1007a0ecc:     	ldr	x8, [x23, #0x8]
1007a0ed0:     	ldr	x8, [x8, #0x30]
1007a0ed4:     	mov	x0, x23
1007a0ed8:     	blr	x8
1007a0edc:     	str	xzr, [x23, #0x88]
1007a0ee0:     	ldur	q0, [x29, #-0x100]
1007a0ee4:     	str	q0, [sp, #0xb0]
1007a0ee8:     	ldur	x8, [x29, #-0xf0]
1007a0eec:     	str	x8, [sp, #0xc0]
1007a0ef0:     	stp	xzr, xzr, [x29, #-0x100]
1007a0ef4:     	stur	xzr, [x29, #-0xf0]
1007a0ef8:     	cbz	x28, 0x1007a0f1c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x39c>
1007a0efc:     	ldr	x8, [x28]
1007a0f00:     	subs	x8, x8, #0x1
1007a0f04:     	str	x8, [x28]
1007a0f08:     	b.ne	0x1007a0f1c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x39c>
1007a0f0c:     	ldr	x8, [x28, #0x8]
1007a0f10:     	ldr	x8, [x8, #0x30]
1007a0f14:     	mov	x0, x28
1007a0f18:     	blr	x8
1007a0f1c:     	ldr	x23, [sp, #0x98]
1007a0f20:     	cbz	x19, 0x1007a0f44 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3c4>
1007a0f24:     	ldr	x8, [x19]
1007a0f28:     	subs	x8, x8, #0x1
1007a0f2c:     	str	x8, [x19]
1007a0f30:     	b.ne	0x1007a0f44 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3c4>
1007a0f34:     	ldr	x8, [x19, #0x8]
1007a0f38:     	ldr	x8, [x8, #0x30]
1007a0f3c:     	mov	x0, x19
1007a0f40:     	blr	x8
1007a0f44:     	ldr	x0, [sp, #0xa0]
1007a0f48:     	mov	x19, x22
1007a0f4c:     	cbz	x0, 0x1007a0f6c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3ec>
1007a0f50:     	ldr	x8, [x0]
1007a0f54:     	subs	x8, x8, #0x1
1007a0f58:     	str	x8, [x0]
1007a0f5c:     	b.ne	0x1007a0f6c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3ec>
1007a0f60:     	ldr	x8, [x0, #0x8]
1007a0f64:     	ldr	x8, [x8, #0x30]
1007a0f68:     	blr	x8
1007a0f6c:     	ldr	x22, [sp, #0xa8]
1007a0f70:     	cbz	x23, 0x1007a0f94 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x414>
1007a0f74:     	ldr	x8, [x23]
1007a0f78:     	subs	x8, x8, #0x1
1007a0f7c:     	str	x8, [x23]
1007a0f80:     	b.ne	0x1007a0f94 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x414>
1007a0f84:     	ldr	x8, [x23, #0x8]
1007a0f88:     	ldr	x8, [x8, #0x30]
1007a0f8c:     	mov	x0, x23
1007a0f90:     	blr	x8
1007a0f94:     	cbz	x27, 0x1007a0fb8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x438>
1007a0f98:     	ldr	x8, [x27]
1007a0f9c:     	subs	x8, x8, #0x1
1007a0fa0:     	str	x8, [x27]
1007a0fa4:     	b.ne	0x1007a0fb8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x438>
1007a0fa8:     	ldr	x8, [x27, #0x8]
1007a0fac:     	ldr	x8, [x8, #0x30]
1007a0fb0:     	mov	x0, x27
1007a0fb4:     	blr	x8
1007a0fb8:     	cbz	x21, 0x1007a0fdc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x45c>
1007a0fbc:     	ldr	x8, [x21]
1007a0fc0:     	subs	x8, x8, #0x1
1007a0fc4:     	str	x8, [x21]
1007a0fc8:     	b.ne	0x1007a0fdc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x45c>
1007a0fcc:     	ldr	x8, [x21, #0x8]
1007a0fd0:     	ldr	x8, [x8, #0x30]
1007a0fd4:     	mov	x0, x21
1007a0fd8:     	blr	x8
1007a0fdc:     	cbz	x25, 0x1007a1000 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x480>
1007a0fe0:     	ldr	x8, [x25]
1007a0fe4:     	subs	x8, x8, #0x1
1007a0fe8:     	str	x8, [x25]
1007a0fec:     	b.ne	0x1007a1000 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x480>
1007a0ff0:     	ldr	x8, [x25, #0x8]
1007a0ff4:     	ldr	x8, [x8, #0x30]
1007a0ff8:     	mov	x0, x25
1007a0ffc:     	blr	x8
1007a1000:     	ldr	q0, [sp, #0xb0]
1007a1004:     	stur	q0, [x29, #-0x100]
1007a1008:     	ldr	x8, [sp, #0xc0]
1007a100c:     	stur	x8, [x29, #-0xf0]
1007a1010:     	ldr	x8, [x20]
1007a1014:     	subs	x8, x8, #0x1
1007a1018:     	str	x8, [x20]
1007a101c:     	b.eq	0x1007a10a8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x528>
1007a1020:     	ldr	x8, [x26]
1007a1024:     	subs	x8, x8, #0x1
1007a1028:     	str	x8, [x26]
1007a102c:     	b.eq	0x1007a10c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x548>
1007a1030:     	ldr	x8, [x19]
1007a1034:     	subs	x8, x8, #0x1
1007a1038:     	str	x8, [x19]
1007a103c:     	b.eq	0x1007a10e8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x568>
1007a1040:     	ldur	x8, [x29, #-0xf0]
1007a1044:     	ldp	x0, x20, [x22, #0x60]
1007a1048:     	ldr	x19, [x22, #0x70]
1007a104c:     	ldur	q0, [x29, #-0x100]
1007a1050:     	str	q0, [x22, #0x60]
1007a1054:     	str	x8, [x22, #0x70]
1007a1058:     	cbz	x0, 0x1007a1078 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x4f8>
1007a105c:     	ldr	x8, [x0]
1007a1060:     	subs	x8, x8, #0x1
1007a1064:     	str	x8, [x0]
1007a1068:     	b.ne	0x1007a1078 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x4f8>
1007a106c:     	ldr	x8, [x0, #0x8]
1007a1070:     	ldr	x8, [x8, #0x30]
1007a1074:     	blr	x8
1007a1078:     	cbz	x20, 0x1007a109c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x51c>
1007a107c:     	ldr	x8, [x20]
1007a1080:     	subs	x8, x8, #0x1
1007a1084:     	str	x8, [x20]
1007a1088:     	b.ne	0x1007a109c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x51c>
1007a108c:     	ldr	x8, [x20, #0x8]
1007a1090:     	ldr	x8, [x8, #0x30]
1007a1094:     	mov	x0, x20
1007a1098:     	blr	x8
1007a109c:     	mov	x26, #0x0               ; =0
1007a10a0:     	cbnz	x19, 0x1007a12b4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x734>
1007a10a4:     	b	0x1007a12d4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x754>
1007a10a8:     	ldr	x8, [x20, #0x8]
1007a10ac:     	ldr	x8, [x8, #0x30]
1007a10b0:     	mov	x0, x20
1007a10b4:     	blr	x8
1007a10b8:     	ldr	x8, [x26]
1007a10bc:     	subs	x8, x8, #0x1
1007a10c0:     	str	x8, [x26]
1007a10c4:     	b.ne	0x1007a1030 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x4b0>
1007a10c8:     	ldr	x8, [x26, #0x8]
1007a10cc:     	ldr	x8, [x8, #0x30]
1007a10d0:     	mov	x0, x26
1007a10d4:     	blr	x8
1007a10d8:     	ldr	x8, [x19]
1007a10dc:     	subs	x8, x8, #0x1
1007a10e0:     	str	x8, [x19]
1007a10e4:     	b.ne	0x1007a1040 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x4c0>
1007a10e8:     	ldr	x8, [x19, #0x8]
1007a10ec:     	ldr	x8, [x8, #0x30]
1007a10f0:     	mov	x0, x19
1007a10f4:     	blr	x8
1007a10f8:     	b	0x1007a1040 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x4c0>
1007a10fc:     	ldr	x8, [x20, #0x8]
1007a1100:     	ldr	x8, [x8, #0x30]
1007a1104:     	mov	x0, x20
1007a1108:     	blr	x8
1007a110c:     	cmp	w25, #0x1
1007a1110:     	b.ne	0x1007a0ce8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x168>
1007a1114:     	stp	xzr, x26, [sp, #0x88]
1007a1118:     	mov	x20, #0x0               ; =0
1007a111c:     	mov	x27, #0x0               ; =0
1007a1120:     	mov	x23, #0x0               ; =0
1007a1124:     	mov	x25, #0x0               ; =0
1007a1128:     	mov	x28, #0x0               ; =0
1007a112c:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1130:     	ldr	x26, [x26, #0x388]
1007a1134:     	ldr	x8, [x26]
1007a1138:     	add	x8, x8, #0x1
1007a113c:     	str	x8, [x26]
1007a1140:     	ldr	x8, [x22, #0x38]
1007a1144:     	ldr	x9, [x8, #0x8]
1007a1148:     	ldp	x22, x9, [x9, #0x28]
1007a114c:     	str	x9, [x8, #0x8]
1007a1150:     	mov	w8, #-0x1               ; =-1
1007a1154:     	str	w8, [x22, #0x40]
1007a1158:     	ldr	x0, [x22, #0x10]
1007a115c:     	cbz	x0, 0x1007a1180 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x600>
1007a1160:     	str	xzr, [x22, #0x10]
1007a1164:     	ldr	x8, [x0]
1007a1168:     	subs	x8, x8, #0x1
1007a116c:     	str	x8, [x0]
1007a1170:     	b.ne	0x1007a1180 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x600>
1007a1174:     	ldr	x8, [x0, #0x8]
1007a1178:     	ldr	x8, [x8, #0x30]
1007a117c:     	blr	x8
1007a1180:     	ldr	x8, [x22]
1007a1184:     	subs	x8, x8, #0x1
1007a1188:     	str	x8, [x22]
1007a118c:     	b.ne	0x1007a11a0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x620>
1007a1190:     	ldr	x8, [x22, #0x8]
1007a1194:     	ldr	x8, [x8, #0x30]
1007a1198:     	mov	x0, x22
1007a119c:     	blr	x8
1007a11a0:     	str	xzr, [x22, #0x88]
1007a11a4:     	cbz	x24, 0x1007a11c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x648>
1007a11a8:     	ldr	x8, [x24]
1007a11ac:     	subs	x8, x8, #0x1
1007a11b0:     	str	x8, [x24]
1007a11b4:     	b.ne	0x1007a11c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x648>
1007a11b8:     	ldr	x8, [x24, #0x8]
1007a11bc:     	ldr	x8, [x8, #0x30]
1007a11c0:     	mov	x0, x24
1007a11c4:     	blr	x8
1007a11c8:     	cbz	x28, 0x1007a11ec <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x66c>
1007a11cc:     	ldr	x8, [x28]
1007a11d0:     	subs	x8, x8, #0x1
1007a11d4:     	str	x8, [x28]
1007a11d8:     	b.ne	0x1007a11ec <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x66c>
1007a11dc:     	ldr	x8, [x28, #0x8]
1007a11e0:     	ldr	x8, [x8, #0x30]
1007a11e4:     	mov	x0, x28
1007a11e8:     	blr	x8
1007a11ec:     	cbz	x25, 0x1007a1210 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x690>
1007a11f0:     	ldr	x8, [x25]
1007a11f4:     	subs	x8, x8, #0x1
1007a11f8:     	str	x8, [x25]
1007a11fc:     	b.ne	0x1007a1210 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x690>
1007a1200:     	ldr	x8, [x25, #0x8]
1007a1204:     	ldr	x8, [x8, #0x30]
1007a1208:     	mov	x0, x25
1007a120c:     	blr	x8
1007a1210:     	cbz	x23, 0x1007a1234 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x6b4>
1007a1214:     	ldr	x8, [x23]
1007a1218:     	subs	x8, x8, #0x1
1007a121c:     	str	x8, [x23]
1007a1220:     	b.ne	0x1007a1234 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x6b4>
1007a1224:     	ldr	x8, [x23, #0x8]
1007a1228:     	ldr	x8, [x8, #0x30]
1007a122c:     	mov	x0, x23
1007a1230:     	blr	x8
1007a1234:     	ldr	x0, [sp, #0x88]
1007a1238:     	cbz	x0, 0x1007a1258 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x6d8>
1007a123c:     	ldr	x8, [x0]
1007a1240:     	subs	x8, x8, #0x1
1007a1244:     	str	x8, [x0]
1007a1248:     	b.ne	0x1007a1258 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x6d8>
1007a124c:     	ldr	x8, [x0, #0x8]
1007a1250:     	ldr	x8, [x8, #0x30]
1007a1254:     	blr	x8
1007a1258:     	cbz	x27, 0x1007a127c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x6fc>
1007a125c:     	ldr	x8, [x27]
1007a1260:     	subs	x8, x8, #0x1
1007a1264:     	str	x8, [x27]
1007a1268:     	b.ne	0x1007a127c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x6fc>
1007a126c:     	ldr	x8, [x27, #0x8]
1007a1270:     	ldr	x8, [x8, #0x30]
1007a1274:     	mov	x0, x27
1007a1278:     	blr	x8
1007a127c:     	cbz	x20, 0x1007a1290 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x710>
1007a1280:     	ldr	x8, [x20]
1007a1284:     	subs	x8, x8, #0x1
1007a1288:     	str	x8, [x20]
1007a128c:     	b.eq	0x1007a13a8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x828>
1007a1290:     	ldr	x8, [x21]
1007a1294:     	subs	x8, x8, #0x1
1007a1298:     	str	x8, [x21]
1007a129c:     	b.eq	0x1007a13c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x848>
1007a12a0:     	ldr	x0, [sp, #0x90]
1007a12a4:     	ldr	x8, [x0]
1007a12a8:     	subs	x8, x8, #0x1
1007a12ac:     	str	x8, [x0]
1007a12b0:     	b.eq	0x1007a13ec <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x86c>
1007a12b4:     	ldr	x8, [x19]
1007a12b8:     	subs	x8, x8, #0x1
1007a12bc:     	str	x8, [x19]
1007a12c0:     	b.ne	0x1007a12d4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x754>
1007a12c4:     	ldr	x8, [x19, #0x8]
1007a12c8:     	ldr	x8, [x8, #0x30]
1007a12cc:     	mov	x0, x19
1007a12d0:     	blr	x8
1007a12d4:     	ldur	x8, [x29, #-0x60]
1007a12d8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a12dc:     	ldr	x9, [x9, #0x10]
1007a12e0:     	ldr	x9, [x9]
1007a12e4:     	cmp	x9, x8
1007a12e8:     	b.ne	0x1007a2780 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1c00>
1007a12ec:     	mov	x0, x26
1007a12f0:     	add	sp, sp, #0x2a0
1007a12f4:     	ldp	x29, x30, [sp, #0x50]
1007a12f8:     	ldp	x20, x19, [sp, #0x40]
1007a12fc:     	ldp	x22, x21, [sp, #0x30]
1007a1300:     	ldp	x24, x23, [sp, #0x20]
1007a1304:     	ldp	x26, x25, [sp, #0x10]
1007a1308:     	ldp	x28, x27, [sp], #0x60
1007a130c:     	ret
1007a1310:     	mov	w8, #0x6a               ; =106
1007a1314:     	str	w8, [x23, #0x28]
1007a1318:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a131c:     	ldr	x2, [x8, #0x3d8]
1007a1320:     	mov	x0, x22
1007a1324:     	mov	x1, x21
1007a1328:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007a132c:     	cbz	x0, 0x1007a147c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x8fc>
1007a1330:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1334:     	ldr	x28, [x28, #0x3a0]
1007a1338:     	cmp	x0, x28
1007a133c:     	b.eq	0x1007a1450 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x8d0>
1007a1340:     	mov	w20, #0x0               ; =0
1007a1344:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1348:     	ldr	x8, [x8, #0x380]
1007a134c:     	cmp	x0, x8
1007a1350:     	b.eq	0x1007a1454 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x8d4>
1007a1354:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1358:     	ldr	x8, [x8, #0x388]
1007a135c:     	cmp	x0, x8
1007a1360:     	b.eq	0x1007a1454 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x8d4>
1007a1364:     	ldr	x8, [x0, #0x8]
1007a1368:     	ldr	x9, [x8, #0x60]
1007a136c:     	cbz	x9, 0x1007a140c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x88c>
1007a1370:     	ldr	x9, [x9, #0x48]
1007a1374:     	cbz	x9, 0x1007a140c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x88c>
1007a1378:     	mov	x25, x0
1007a137c:     	blr	x9
1007a1380:     	sxtw	x0, w0
1007a1384:     	b	0x1007a1440 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x8c0>
1007a1388:     	ldr	x8, [x0, #0x8]
1007a138c:     	ldr	x8, [x8, #0x30]
1007a1390:     	blr	x8
1007a1394:     	ldr	x8, [x23]
1007a1398:     	subs	x8, x8, #0x1
1007a139c:     	str	x8, [x23]
1007a13a0:     	b.ne	0x1007a0edc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x35c>
1007a13a4:     	b	0x1007a0ecc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x34c>
1007a13a8:     	ldr	x8, [x20, #0x8]
1007a13ac:     	ldr	x8, [x8, #0x30]
1007a13b0:     	mov	x0, x20
1007a13b4:     	blr	x8
1007a13b8:     	ldr	x8, [x21]
1007a13bc:     	subs	x8, x8, #0x1
1007a13c0:     	str	x8, [x21]
1007a13c4:     	b.ne	0x1007a12a0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x720>
1007a13c8:     	ldr	x8, [x21, #0x8]
1007a13cc:     	ldr	x8, [x8, #0x30]
1007a13d0:     	mov	x0, x21
1007a13d4:     	blr	x8
1007a13d8:     	ldr	x0, [sp, #0x90]
1007a13dc:     	ldr	x8, [x0]
1007a13e0:     	subs	x8, x8, #0x1
1007a13e4:     	str	x8, [x0]
1007a13e8:     	b.ne	0x1007a12b4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x734>
1007a13ec:     	ldr	x8, [x0, #0x8]
1007a13f0:     	ldr	x8, [x8, #0x30]
1007a13f4:     	blr	x8
1007a13f8:     	ldr	x8, [x19]
1007a13fc:     	subs	x8, x8, #0x1
1007a1400:     	str	x8, [x19]
1007a1404:     	b.ne	0x1007a12d4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x754>
1007a1408:     	b	0x1007a12c4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x744>
1007a140c:     	ldr	x9, [x8, #0x70]
1007a1410:     	cbz	x9, 0x1007a1428 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x8a8>
1007a1414:     	ldr	x9, [x9]
1007a1418:     	cbz	x9, 0x1007a1428 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x8a8>
1007a141c:     	mov	x25, x0
1007a1420:     	blr	x9
1007a1424:     	b	0x1007a1440 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x8c0>
1007a1428:     	ldr	x8, [x8, #0x68]
1007a142c:     	cbz	x8, 0x1007a1450 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x8d0>
1007a1430:     	ldr	x8, [x8]
1007a1434:     	cbz	x8, 0x1007a1450 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x8d0>
1007a1438:     	mov	x25, x0
1007a143c:     	blr	x8
1007a1440:     	cmp	x0, #0x0
1007a1444:     	b.le	0x1007a1614 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xa94>
1007a1448:     	mov	w20, #0x1               ; =1
1007a144c:     	b	0x1007a1618 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xa98>
1007a1450:     	mov	w20, #0x1               ; =1
1007a1454:     	ldr	x8, [x0]
1007a1458:     	subs	x8, x8, #0x1
1007a145c:     	str	x8, [x0]
1007a1460:     	b.ne	0x1007a1470 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x8f0>
1007a1464:     	ldr	x8, [x0, #0x8]
1007a1468:     	ldr	x8, [x8, #0x30]
1007a146c:     	blr	x8
1007a1470:     	cbz	w20, 0x1007a14b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x930>
1007a1474:     	cmn	w20, #0x1
1007a1478:     	b.ne	0x1007a1500 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x980>
1007a147c:     	mov	x10, #0x0               ; =0
1007a1480:     	mov	x27, #0x0               ; =0
1007a1484:     	mov	x9, #0x0                ; =0
1007a1488:     	stp	xzr, xzr, [sp, #0x98]
1007a148c:     	mov	x28, #0x0               ; =0
1007a1490:     	ldr	q0, [x22, #0x60]
1007a1494:     	stur	q0, [x29, #-0x100]
1007a1498:     	ldr	x8, [x22, #0x70]
1007a149c:     	stur	x8, [x29, #-0xf0]
1007a14a0:     	stp	xzr, xzr, [x22, #0x68]
1007a14a4:     	str	xzr, [x22, #0x60]
1007a14a8:     	mov	w1, #0x6a               ; =106
1007a14ac:     	b	0x1007a0d54 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1d4>
1007a14b0:     	str	x26, [sp, #0x90]
1007a14b4:     	mov	w8, #0x6b               ; =107
1007a14b8:     	str	w8, [x23, #0x28]
1007a14bc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a14c0:     	add	x8, x8, #0x648
1007a14c4:     	ldr	x2, [x8]
1007a14c8:     	ldr	x8, [x8, #0x10]
1007a14cc:     	add	x3, x8, #0x18
1007a14d0:     	mov	x0, x22
1007a14d4:     	mov	x1, x21
1007a14d8:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1007a14dc:     	cbz	x0, 0x1007a15a8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xa28>
1007a14e0:     	mov	x26, x0
1007a14e4:     	mov	x20, #0x0               ; =0
1007a14e8:     	mov	x27, #0x0               ; =0
1007a14ec:     	str	xzr, [sp, #0x88]
1007a14f0:     	mov	x23, #0x0               ; =0
1007a14f4:     	mov	x25, #0x0               ; =0
1007a14f8:     	mov	x28, #0x0               ; =0
1007a14fc:     	b	0x1007a1140 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x5c0>
1007a1500:     	mov	x0, x22
1007a1504:     	mov	x1, x19
1007a1508:     	bl	0x10256fa2c <_BUILTIN_LEN>
1007a150c:     	cbz	x0, 0x1007a15e4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xa64>
1007a1510:     	mov	x20, x0
1007a1514:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
1007a1518:     	ldr	x2, [x27, #0x420]
1007a151c:     	mov	x0, x22
1007a1520:     	mov	x1, x21
1007a1524:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a1528:     	cbz	x0, 0x1007a1630 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xab0>
1007a152c:     	mov	x25, x0
1007a1530:     	str	x26, [sp, #0x90]
1007a1534:     	mov	x0, x20
1007a1538:     	mov	x1, x25
1007a153c:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
1007a1540:     	mov	x26, x0
1007a1544:     	ldr	x8, [x20]
1007a1548:     	subs	x8, x8, #0x1
1007a154c:     	str	x8, [x20]
1007a1550:     	b.eq	0x1007a1684 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xb04>
1007a1554:     	ldr	x8, [x25]
1007a1558:     	subs	x8, x8, #0x1
1007a155c:     	str	x8, [x25]
1007a1560:     	b.eq	0x1007a16a4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xb24>
1007a1564:     	cmp	w26, #0x1
1007a1568:     	b.eq	0x1007a16bc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xb3c>
1007a156c:     	cmn	w26, #0x1
1007a1570:     	b.ne	0x1007a171c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xb9c>
1007a1574:     	mov	x10, #0x0               ; =0
1007a1578:     	mov	x27, #0x0               ; =0
1007a157c:     	mov	x9, #0x0                ; =0
1007a1580:     	stp	xzr, xzr, [sp, #0x98]
1007a1584:     	mov	x28, #0x0               ; =0
1007a1588:     	ldr	q0, [x22, #0x60]
1007a158c:     	stur	q0, [x29, #-0x100]
1007a1590:     	ldr	x8, [x22, #0x70]
1007a1594:     	stur	x8, [x29, #-0xf0]
1007a1598:     	stp	xzr, xzr, [x22, #0x68]
1007a159c:     	str	xzr, [x22, #0x60]
1007a15a0:     	mov	w1, #0x6c               ; =108
1007a15a4:     	b	0x1007a15d8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xa58>
1007a15a8:     	mov	x10, #0x0               ; =0
1007a15ac:     	mov	x27, #0x0               ; =0
1007a15b0:     	mov	x9, #0x0                ; =0
1007a15b4:     	stp	xzr, xzr, [sp, #0x98]
1007a15b8:     	mov	x28, #0x0               ; =0
1007a15bc:     	ldr	q0, [x22, #0x60]
1007a15c0:     	stur	q0, [x29, #-0x100]
1007a15c4:     	ldr	x8, [x22, #0x70]
1007a15c8:     	stur	x8, [x29, #-0xf0]
1007a15cc:     	stp	xzr, xzr, [x22, #0x68]
1007a15d0:     	str	xzr, [x22, #0x60]
1007a15d4:     	mov	w1, #0x6b               ; =107
1007a15d8:     	mov	x11, x24
1007a15dc:     	ldr	x26, [sp, #0x90]
1007a15e0:     	b	0x1007a0d58 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1d8>
1007a15e4:     	mov	x10, #0x0               ; =0
1007a15e8:     	mov	x27, #0x0               ; =0
1007a15ec:     	mov	x9, #0x0                ; =0
1007a15f0:     	stp	xzr, xzr, [sp, #0x98]
1007a15f4:     	mov	x28, #0x0               ; =0
1007a15f8:     	ldr	q0, [x22, #0x60]
1007a15fc:     	stur	q0, [x29, #-0x100]
1007a1600:     	ldr	x8, [x22, #0x70]
1007a1604:     	stur	x8, [x29, #-0xf0]
1007a1608:     	stp	xzr, xzr, [x22, #0x68]
1007a160c:     	str	xzr, [x22, #0x60]
1007a1610:     	b	0x1007a167c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xafc>
1007a1614:     	csetm	w20, ne
1007a1618:     	mov	x0, x25
1007a161c:     	ldr	x8, [x25]
1007a1620:     	subs	x8, x8, #0x1
1007a1624:     	str	x8, [x25]
1007a1628:     	b.ne	0x1007a1470 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x8f0>
1007a162c:     	b	0x1007a1464 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x8e4>
1007a1630:     	ldr	q0, [x22, #0x60]
1007a1634:     	stur	q0, [x29, #-0x100]
1007a1638:     	ldr	x8, [x22, #0x70]
1007a163c:     	stur	x8, [x29, #-0xf0]
1007a1640:     	stp	xzr, xzr, [x22, #0x68]
1007a1644:     	str	xzr, [x22, #0x60]
1007a1648:     	ldr	x8, [x20]
1007a164c:     	subs	x8, x8, #0x1
1007a1650:     	str	x8, [x20]
1007a1654:     	b.ne	0x1007a1668 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xae8>
1007a1658:     	ldr	x8, [x20, #0x8]
1007a165c:     	ldr	x8, [x8, #0x30]
1007a1660:     	mov	x0, x20
1007a1664:     	blr	x8
1007a1668:     	mov	x10, #0x0               ; =0
1007a166c:     	mov	x27, #0x0               ; =0
1007a1670:     	mov	x9, #0x0                ; =0
1007a1674:     	stp	xzr, xzr, [sp, #0x98]
1007a1678:     	mov	x28, #0x0               ; =0
1007a167c:     	mov	w1, #0x6c               ; =108
1007a1680:     	b	0x1007a0d54 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1d4>
1007a1684:     	ldr	x8, [x20, #0x8]
1007a1688:     	ldr	x8, [x8, #0x30]
1007a168c:     	mov	x0, x20
1007a1690:     	blr	x8
1007a1694:     	ldr	x8, [x25]
1007a1698:     	subs	x8, x8, #0x1
1007a169c:     	str	x8, [x25]
1007a16a0:     	b.ne	0x1007a1564 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x9e4>
1007a16a4:     	ldr	x8, [x25, #0x8]
1007a16a8:     	ldr	x8, [x8, #0x30]
1007a16ac:     	mov	x0, x25
1007a16b0:     	blr	x8
1007a16b4:     	cmp	w26, #0x1
1007a16b8:     	b.ne	0x1007a156c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x9ec>
1007a16bc:     	mov	w8, #0x6d               ; =109
1007a16c0:     	str	w8, [x23, #0x28]
1007a16c4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a16c8:     	add	x8, x8, #0x648
1007a16cc:     	ldr	x2, [x8]
1007a16d0:     	ldr	x8, [x8, #0x18]
1007a16d4:     	add	x3, x8, #0x18
1007a16d8:     	mov	x0, x22
1007a16dc:     	mov	x1, x21
1007a16e0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1007a16e4:     	cbnz	x0, 0x1007a14e0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x960>
1007a16e8:     	mov	x10, #0x0               ; =0
1007a16ec:     	mov	x27, #0x0               ; =0
1007a16f0:     	mov	x9, #0x0                ; =0
1007a16f4:     	stp	xzr, xzr, [sp, #0x98]
1007a16f8:     	mov	x28, #0x0               ; =0
1007a16fc:     	ldr	q0, [x22, #0x60]
1007a1700:     	stur	q0, [x29, #-0x100]
1007a1704:     	ldr	x8, [x22, #0x70]
1007a1708:     	stur	x8, [x29, #-0xf0]
1007a170c:     	stp	xzr, xzr, [x22, #0x68]
1007a1710:     	str	xzr, [x22, #0x60]
1007a1714:     	mov	w1, #0x6d               ; =109
1007a1718:     	b	0x1007a15d8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xa58>
1007a171c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1720:     	ldr	x25, [x25, #0x388]
1007a1724:     	ldr	x8, [x25]
1007a1728:     	add	x8, x8, #0x1
1007a172c:     	str	x8, [x25]
1007a1730:     	bl	0x10079b6f8 <_module_var_accessor_backend$services$canvas_shortcuts_route_service$json>
1007a1734:     	cbz	x0, 0x1007a2754 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1bd4>
1007a1738:     	mov	x1, x0
1007a173c:     	mov	w8, #0x70               ; =112
1007a1740:     	str	w8, [x23, #0x28]
1007a1744:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a1748:     	ldr	x2, [x8, #0x448]
1007a174c:     	mov	x0, x22
1007a1750:     	mov	x3, x19
1007a1754:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007a1758:     	mov	x20, x0
1007a175c:     	cbz	x0, 0x1007a17d4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xc54>
1007a1760:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1764:     	ldr	x1, [x1, #0x98]
1007a1768:     	mov	x0, x20
1007a176c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007a1770:     	cmn	w0, #0x1
1007a1774:     	str	x20, [sp, #0xa0]
1007a1778:     	b.eq	0x1007a179c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xc1c>
1007a177c:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1780:     	ldr	x26, [x26, #0x380]
1007a1784:     	cmp	w0, #0x0
1007a1788:     	csel	x0, x26, x28, eq
1007a178c:     	bl	0x10079b26c <_CHECK_IF_TRUE>
1007a1790:     	cbz	w0, 0x1007a1808 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xc88>
1007a1794:     	cmn	w0, #0x1
1007a1798:     	b.ne	0x1007a185c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xcdc>
1007a179c:     	mov	x20, #0x0               ; =0
1007a17a0:     	mov	x27, #0x0               ; =0
1007a17a4:     	mov	x9, #0x0                ; =0
1007a17a8:     	str	xzr, [sp, #0x98]
1007a17ac:     	ldr	q0, [x22, #0x60]
1007a17b0:     	stur	q0, [x29, #-0x100]
1007a17b4:     	ldr	x8, [x22, #0x70]
1007a17b8:     	stur	x8, [x29, #-0xf0]
1007a17bc:     	stp	xzr, xzr, [x22, #0x68]
1007a17c0:     	str	xzr, [x22, #0x60]
1007a17c4:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a17c8:     	ldr	x28, [x28, #0x388]
1007a17cc:     	mov	w1, #0x71               ; =113
1007a17d0:     	b	0x1007a1970 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xdf0>
1007a17d4:     	stp	xzr, xzr, [sp, #0x98]
1007a17d8:     	mov	x27, #0x0               ; =0
1007a17dc:     	mov	x9, #0x0                ; =0
1007a17e0:     	ldr	q0, [x22, #0x60]
1007a17e4:     	stur	q0, [x29, #-0x100]
1007a17e8:     	ldr	x8, [x22, #0x70]
1007a17ec:     	stur	x8, [x29, #-0xf0]
1007a17f0:     	stp	xzr, xzr, [x22, #0x68]
1007a17f4:     	str	xzr, [x22, #0x60]
1007a17f8:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a17fc:     	ldr	x28, [x28, #0x388]
1007a1800:     	mov	w1, #0x70               ; =112
1007a1804:     	b	0x1007a1970 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xdf0>
1007a1808:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a180c:     	ldr	x2, [x8, #0x668]
1007a1810:     	mov	w8, #0x72               ; =114
1007a1814:     	str	w8, [x23, #0x28]
1007a1818:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a181c:     	ldr	x8, [x8, #0x1e8]
1007a1820:     	ldr	x1, [x8]
1007a1824:     	mov	x0, x22
1007a1828:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007a182c:     	stur	x0, [x29, #-0x100]
1007a1830:     	sub	x1, x29, #0x100
1007a1834:     	mov	x0, x22
1007a1838:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007a183c:     	mov	w1, #0x72               ; =114
1007a1840:     	mov	x20, #0x0               ; =0
1007a1844:     	mov	x27, #0x0               ; =0
1007a1848:     	mov	x9, #0x0                ; =0
1007a184c:     	str	xzr, [sp, #0x98]
1007a1850:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1854:     	ldr	x28, [x28, #0x388]
1007a1858:     	b	0x1007a1970 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xdf0>
1007a185c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007a1860:     	add	x8, x8, #0xf78
1007a1864:     	ldr	x2, [x8, #0x160]
1007a1868:     	mov	x0, x22
1007a186c:     	mov	x1, x20
1007a1870:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a1874:     	cbz	x0, 0x1007a193c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xdbc>
1007a1878:     	mov	x25, x0
1007a187c:     	mov	w8, #0x73               ; =115
1007a1880:     	str	w8, [x23, #0x28]
1007a1884:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a1888:     	ldr	x2, [x8, #0x670]
1007a188c:     	mov	x0, x22
1007a1890:     	mov	x1, x25
1007a1894:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007a1898:     	mov	x20, x0
1007a189c:     	ldr	x8, [x25]
1007a18a0:     	subs	x8, x8, #0x1
1007a18a4:     	str	x8, [x25]
1007a18a8:     	b.ne	0x1007a18bc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xd3c>
1007a18ac:     	ldr	x8, [x25, #0x8]
1007a18b0:     	ldr	x8, [x8, #0x30]
1007a18b4:     	mov	x0, x25
1007a18b8:     	blr	x8
1007a18bc:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a18c0:     	ldr	x25, [x25, #0x388]
1007a18c4:     	cbz	x20, 0x1007a1940 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xdc0>
1007a18c8:     	ldr	x8, [x20]
1007a18cc:     	subs	x8, x8, #0x1
1007a18d0:     	str	x8, [x20]
1007a18d4:     	b.ne	0x1007a18e8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xd68>
1007a18d8:     	ldr	x8, [x20, #0x8]
1007a18dc:     	ldr	x8, [x8, #0x30]
1007a18e0:     	mov	x0, x20
1007a18e4:     	blr	x8
1007a18e8:     	cmp	x20, x28
1007a18ec:     	b.eq	0x1007a2298 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1718>
1007a18f0:     	mov	w8, #0x74               ; =116
1007a18f4:     	str	w8, [x23, #0x28]
1007a18f8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a18fc:     	add	x8, x8, #0x648
1007a1900:     	ldr	x2, [x8]
1007a1904:     	ldr	x8, [x8, #0x30]
1007a1908:     	add	x3, x8, #0x18
1007a190c:     	mov	x0, x22
1007a1910:     	mov	x1, x21
1007a1914:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1007a1918:     	cbz	x0, 0x1007a2504 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1984>
1007a191c:     	mov	x26, x0
1007a1920:     	str	xzr, [sp, #0x98]
1007a1924:     	str	xzr, [sp, #0x88]
1007a1928:     	mov	x27, #0x0               ; =0
1007a192c:     	mov	x20, #0x0               ; =0
1007a1930:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1934:     	ldr	x28, [x28, #0x388]
1007a1938:     	b	0x1007a1dec <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x126c>
1007a193c:     	mov	x20, #0x0               ; =0
1007a1940:     	mov	x27, #0x0               ; =0
1007a1944:     	mov	x9, #0x0                ; =0
1007a1948:     	str	xzr, [sp, #0x98]
1007a194c:     	ldr	q0, [x22, #0x60]
1007a1950:     	stur	q0, [x29, #-0x100]
1007a1954:     	ldr	x8, [x22, #0x70]
1007a1958:     	stur	x8, [x29, #-0xf0]
1007a195c:     	stp	xzr, xzr, [x22, #0x68]
1007a1960:     	str	xzr, [x22, #0x60]
1007a1964:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1968:     	ldr	x28, [x28, #0x388]
1007a196c:     	mov	w1, #0x73               ; =115
1007a1970:     	ldur	q0, [x29, #-0x100]
1007a1974:     	str	q0, [sp, #0x130]
1007a1978:     	ldur	x8, [x29, #-0xf0]
1007a197c:     	str	x8, [sp, #0x140]
1007a1980:     	stp	xzr, xzr, [x29, #-0xf8]
1007a1984:     	stur	xzr, [x29, #-0x100]
1007a1988:     	ldr	x26, [x22, #0x140]
1007a198c:     	cbz	x26, 0x1007a199c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xe1c>
1007a1990:     	ldr	x8, [x26]
1007a1994:     	add	x8, x8, #0x1
1007a1998:     	str	x8, [x26]
1007a199c:     	stp	x24, x9, [sp, #0x80]
1007a19a0:     	ldr	x24, [sp, #0x140]
1007a19a4:     	cbz	x24, 0x1007a19c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xe48>
1007a19a8:     	cbz	w1, 0x1007a1a04 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xe84>
1007a19ac:     	mov	x0, x23
1007a19b0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a19b4:     	str	x24, [x0, #0x10]
1007a19b8:     	ldr	x8, [x24]
1007a19bc:     	add	x8, x8, #0x1
1007a19c0:     	str	x8, [x24]
1007a19c4:     	b	0x1007a19d0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xe50>
1007a19c8:     	mov	x0, x23
1007a19cc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a19d0:     	ldr	x8, [sp, #0x140]
1007a19d4:     	cbz	x8, 0x1007a1a00 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xe80>
1007a19d8:     	ldr	x9, [x8]
1007a19dc:     	subs	x9, x9, #0x1
1007a19e0:     	str	x9, [x8]
1007a19e4:     	b.ne	0x1007a1a00 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xe80>
1007a19e8:     	ldr	x9, [x8, #0x8]
1007a19ec:     	ldr	x9, [x9, #0x30]
1007a19f0:     	mov	x24, x0
1007a19f4:     	mov	x0, x8
1007a19f8:     	blr	x9
1007a19fc:     	mov	x0, x24
1007a1a00:     	str	x0, [sp, #0x140]
1007a1a04:     	add	x1, sp, #0x130
1007a1a08:     	mov	x0, x22
1007a1a0c:     	bl	0x10079b32c <_PUBLISH_CURRENT_EXCEPTION>
1007a1a10:     	ldr	x8, [x22, #0x140]
1007a1a14:     	ldr	x1, [x8, #0x8]
1007a1a18:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a1a1c:     	ldr	x2, [x8, #0x718]
1007a1a20:     	mov	x0, x22
1007a1a24:     	bl	0x10079b46c <_EXCEPTION_MATCH_BOOL>
1007a1a28:     	cbz	w0, 0x1007a1a54 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xed4>
1007a1a2c:     	cmn	w0, #0x1
1007a1a30:     	b.ne	0x1007a1b04 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xf84>
1007a1a34:     	ldr	q0, [x22, #0x60]
1007a1a38:     	stur	q0, [x29, #-0x100]
1007a1a3c:     	ldr	x8, [x22, #0x70]
1007a1a40:     	stur	x8, [x29, #-0xf0]
1007a1a44:     	stp	xzr, xzr, [x22, #0x68]
1007a1a48:     	str	xzr, [x22, #0x60]
1007a1a4c:     	mov	w1, #0x88               ; =136
1007a1a50:     	b	0x1007a1f44 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x13c4>
1007a1a54:     	ldr	x8, [x22, #0x140]
1007a1a58:     	ldr	x1, [x8, #0x8]
1007a1a5c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1a60:     	ldr	x8, [x8, #0x160]
1007a1a64:     	ldr	x2, [x8]
1007a1a68:     	mov	x0, x22
1007a1a6c:     	bl	0x10079b46c <_EXCEPTION_MATCH_BOOL>
1007a1a70:     	cbz	w0, 0x1007a1b94 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1014>
1007a1a74:     	ldr	x25, [x22, #0x140]
1007a1a78:     	ldr	x8, [x25]
1007a1a7c:     	add	x8, x8, #0x1
1007a1a80:     	str	x8, [x25]
1007a1a84:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a1a88:     	ldr	x2, [x8, #0x648]
1007a1a8c:     	mov	x0, x22
1007a1a90:     	mov	x1, x21
1007a1a94:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a1a98:     	cbz	x0, 0x1007a1bf0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1070>
1007a1a9c:     	mov	x24, x0
1007a1aa0:     	stp	x26, x25, [sp, #0x70]
1007a1aa4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a1aa8:     	ldr	x26, [x8, #0x650]
1007a1aac:     	mov	x0, x25
1007a1ab0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007a1ab4:     	cbz	x0, 0x1007a1c60 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x10e0>
1007a1ab8:     	mov	x25, x0
1007a1abc:     	mov	w8, #0x8b               ; =139
1007a1ac0:     	str	w8, [x23, #0x28]
1007a1ac4:     	stp	x26, x0, [x29, #-0xe0]
1007a1ac8:     	sub	x2, x29, #0xe0
1007a1acc:     	mov	x0, x22
1007a1ad0:     	mov	x1, x24
1007a1ad4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007a1ad8:     	mov	x26, x0
1007a1adc:     	ldr	x8, [x24]
1007a1ae0:     	subs	x8, x8, #0x1
1007a1ae4:     	str	x8, [x24]
1007a1ae8:     	b.eq	0x1007a1d50 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x11d0>
1007a1aec:     	ldr	x8, [x25]
1007a1af0:     	subs	x8, x8, #0x1
1007a1af4:     	str	x8, [x25]
1007a1af8:     	b.eq	0x1007a1d70 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x11f0>
1007a1afc:     	cbnz	x26, 0x1007a1d84 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1204>
1007a1b00:     	b	0x1007a1ed4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1354>
1007a1b04:     	ldr	x25, [x22, #0x140]
1007a1b08:     	ldr	x8, [x25]
1007a1b0c:     	add	x8, x8, #0x1
1007a1b10:     	str	x8, [x25]
1007a1b14:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a1b18:     	ldr	x2, [x8, #0x648]
1007a1b1c:     	mov	x0, x22
1007a1b20:     	mov	x1, x21
1007a1b24:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a1b28:     	cbz	x0, 0x1007a1bc8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1048>
1007a1b2c:     	mov	x24, x0
1007a1b30:     	stp	x26, x25, [sp, #0x70]
1007a1b34:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a1b38:     	ldr	x26, [x8, #0x720]
1007a1b3c:     	mov	x0, x25
1007a1b40:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007a1b44:     	cbz	x0, 0x1007a1c18 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1098>
1007a1b48:     	mov	x25, x0
1007a1b4c:     	mov	w8, #0x89               ; =137
1007a1b50:     	str	w8, [x23, #0x28]
1007a1b54:     	stp	x26, x0, [x29, #-0xe0]
1007a1b58:     	sub	x2, x29, #0xe0
1007a1b5c:     	mov	x0, x22
1007a1b60:     	mov	x1, x24
1007a1b64:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007a1b68:     	mov	x26, x0
1007a1b6c:     	ldr	x8, [x24]
1007a1b70:     	subs	x8, x8, #0x1
1007a1b74:     	str	x8, [x24]
1007a1b78:     	b.eq	0x1007a1ca8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1128>
1007a1b7c:     	ldr	x8, [x25]
1007a1b80:     	subs	x8, x8, #0x1
1007a1b84:     	str	x8, [x25]
1007a1b88:     	b.eq	0x1007a1cc8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1148>
1007a1b8c:     	cbnz	x26, 0x1007a1d84 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1204>
1007a1b90:     	b	0x1007a1cdc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x115c>
1007a1b94:     	sub	x1, x29, #0x100
1007a1b98:     	mov	x0, x22
1007a1b9c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007a1ba0:     	tbz	w0, #0x0, 0x1007a2a28 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1ea8>
1007a1ba4:     	mov	w1, #0x0                ; =0
1007a1ba8:     	ldur	x8, [x29, #-0xf0]
1007a1bac:     	cbz	x8, 0x1007a1f44 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x13c4>
1007a1bb0:     	ldr	x9, [x8, #0x18]
1007a1bb4:     	cmp	x9, x23
1007a1bb8:     	b.ne	0x1007a1f44 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x13c4>
1007a1bbc:     	ldr	w8, [x8, #0x24]
1007a1bc0:     	str	w8, [x23, #0x28]
1007a1bc4:     	b	0x1007a1f44 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x13c4>
1007a1bc8:     	ldr	q0, [x22, #0x60]
1007a1bcc:     	stur	q0, [x29, #-0x100]
1007a1bd0:     	ldr	x8, [x22, #0x70]
1007a1bd4:     	stur	x8, [x29, #-0xf0]
1007a1bd8:     	stp	xzr, xzr, [x22, #0x68]
1007a1bdc:     	str	xzr, [x22, #0x60]
1007a1be0:     	mov	x0, x25
1007a1be4:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1be8:     	ldr	x25, [x25, #0x388]
1007a1bec:     	b	0x1007a1d04 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1184>
1007a1bf0:     	ldr	q0, [x22, #0x60]
1007a1bf4:     	stur	q0, [x29, #-0x100]
1007a1bf8:     	ldr	x8, [x22, #0x70]
1007a1bfc:     	stur	x8, [x29, #-0xf0]
1007a1c00:     	stp	xzr, xzr, [x22, #0x68]
1007a1c04:     	str	xzr, [x22, #0x60]
1007a1c08:     	mov	x0, x25
1007a1c0c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1c10:     	ldr	x25, [x25, #0x388]
1007a1c14:     	b	0x1007a1efc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x137c>
1007a1c18:     	ldr	q0, [x22, #0x60]
1007a1c1c:     	stur	q0, [x29, #-0x100]
1007a1c20:     	ldr	x8, [x22, #0x70]
1007a1c24:     	stur	x8, [x29, #-0xf0]
1007a1c28:     	stp	xzr, xzr, [x22, #0x68]
1007a1c2c:     	str	xzr, [x22, #0x60]
1007a1c30:     	ldr	x8, [x24]
1007a1c34:     	subs	x8, x8, #0x1
1007a1c38:     	str	x8, [x24]
1007a1c3c:     	ldp	x26, x0, [sp, #0x70]
1007a1c40:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1c44:     	ldr	x25, [x25, #0x388]
1007a1c48:     	b.ne	0x1007a1d04 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1184>
1007a1c4c:     	ldr	x8, [x24, #0x8]
1007a1c50:     	ldr	x8, [x8, #0x30]
1007a1c54:     	mov	x0, x24
1007a1c58:     	blr	x8
1007a1c5c:     	b	0x1007a1d00 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1180>
1007a1c60:     	ldr	q0, [x22, #0x60]
1007a1c64:     	stur	q0, [x29, #-0x100]
1007a1c68:     	ldr	x8, [x22, #0x70]
1007a1c6c:     	stur	x8, [x29, #-0xf0]
1007a1c70:     	stp	xzr, xzr, [x22, #0x68]
1007a1c74:     	str	xzr, [x22, #0x60]
1007a1c78:     	ldr	x8, [x24]
1007a1c7c:     	subs	x8, x8, #0x1
1007a1c80:     	str	x8, [x24]
1007a1c84:     	ldp	x26, x0, [sp, #0x70]
1007a1c88:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1c8c:     	ldr	x25, [x25, #0x388]
1007a1c90:     	b.ne	0x1007a1efc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x137c>
1007a1c94:     	ldr	x8, [x24, #0x8]
1007a1c98:     	ldr	x8, [x8, #0x30]
1007a1c9c:     	mov	x0, x24
1007a1ca0:     	blr	x8
1007a1ca4:     	b	0x1007a1ef8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1378>
1007a1ca8:     	ldr	x8, [x24, #0x8]
1007a1cac:     	ldr	x8, [x8, #0x30]
1007a1cb0:     	mov	x0, x24
1007a1cb4:     	blr	x8
1007a1cb8:     	ldr	x8, [x25]
1007a1cbc:     	subs	x8, x8, #0x1
1007a1cc0:     	str	x8, [x25]
1007a1cc4:     	b.ne	0x1007a1b8c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x100c>
1007a1cc8:     	ldr	x8, [x25, #0x8]
1007a1ccc:     	ldr	x8, [x8, #0x30]
1007a1cd0:     	mov	x0, x25
1007a1cd4:     	blr	x8
1007a1cd8:     	cbnz	x26, 0x1007a1d84 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1204>
1007a1cdc:     	ldr	q0, [x22, #0x60]
1007a1ce0:     	stur	q0, [x29, #-0x100]
1007a1ce4:     	ldr	x8, [x22, #0x70]
1007a1ce8:     	stur	x8, [x29, #-0xf0]
1007a1cec:     	stp	xzr, xzr, [x22, #0x68]
1007a1cf0:     	str	xzr, [x22, #0x60]
1007a1cf4:     	ldr	x26, [sp, #0x70]
1007a1cf8:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1cfc:     	ldr	x25, [x25, #0x388]
1007a1d00:     	ldr	x0, [sp, #0x78]
1007a1d04:     	ldur	q0, [x29, #-0x100]
1007a1d08:     	stur	q0, [x29, #-0xe0]
1007a1d0c:     	ldur	x8, [x29, #-0xf0]
1007a1d10:     	stur	x8, [x29, #-0xd0]
1007a1d14:     	stp	xzr, xzr, [x29, #-0xf8]
1007a1d18:     	stur	xzr, [x29, #-0x100]
1007a1d1c:     	ldr	x8, [x0]
1007a1d20:     	subs	x8, x8, #0x1
1007a1d24:     	str	x8, [x0]
1007a1d28:     	b.ne	0x1007a1d38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x11b8>
1007a1d2c:     	ldr	x8, [x0, #0x8]
1007a1d30:     	ldr	x8, [x8, #0x30]
1007a1d34:     	blr	x8
1007a1d38:     	ldur	q0, [x29, #-0xe0]
1007a1d3c:     	stur	q0, [x29, #-0x100]
1007a1d40:     	ldur	x8, [x29, #-0xd0]
1007a1d44:     	stur	x8, [x29, #-0xf0]
1007a1d48:     	mov	w1, #0x89               ; =137
1007a1d4c:     	b	0x1007a1f44 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x13c4>
1007a1d50:     	ldr	x8, [x24, #0x8]
1007a1d54:     	ldr	x8, [x8, #0x30]
1007a1d58:     	mov	x0, x24
1007a1d5c:     	blr	x8
1007a1d60:     	ldr	x8, [x25]
1007a1d64:     	subs	x8, x8, #0x1
1007a1d68:     	str	x8, [x25]
1007a1d6c:     	b.ne	0x1007a1afc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xf7c>
1007a1d70:     	ldr	x8, [x25, #0x8]
1007a1d74:     	ldr	x8, [x8, #0x30]
1007a1d78:     	mov	x0, x25
1007a1d7c:     	blr	x8
1007a1d80:     	cbz	x26, 0x1007a1ed4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1354>
1007a1d84:     	ldr	x0, [sp, #0x78]
1007a1d88:     	ldr	x8, [x0]
1007a1d8c:     	subs	x8, x8, #0x1
1007a1d90:     	str	x8, [x0]
1007a1d94:     	b.ne	0x1007a1da4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1224>
1007a1d98:     	ldr	x8, [x0, #0x8]
1007a1d9c:     	ldr	x8, [x8, #0x30]
1007a1da0:     	blr	x8
1007a1da4:     	ldr	x0, [x22, #0x140]
1007a1da8:     	ldr	x8, [sp, #0x70]
1007a1dac:     	str	x8, [x22, #0x140]
1007a1db0:     	cbz	x0, 0x1007a1ddc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x125c>
1007a1db4:     	ldr	x8, [x0]
1007a1db8:     	subs	x8, x8, #0x1
1007a1dbc:     	str	x8, [x0]
1007a1dc0:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1dc4:     	ldr	x25, [x25, #0x388]
1007a1dc8:     	b.ne	0x1007a1de4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1264>
1007a1dcc:     	ldr	x8, [x0, #0x8]
1007a1dd0:     	ldr	x8, [x8, #0x30]
1007a1dd4:     	blr	x8
1007a1dd8:     	b	0x1007a1de4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1264>
1007a1ddc:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1de0:     	ldr	x25, [x25, #0x388]
1007a1de4:     	cbz	x28, 0x1007a1e48 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x12c8>
1007a1de8:     	ldr	x24, [sp, #0x80]
1007a1dec:     	mov	x0, x28
1007a1df0:     	bl	0x10079b26c <_CHECK_IF_TRUE>
1007a1df4:     	ldr	x25, [sp, #0xa0]
1007a1df8:     	cbz	w0, 0x1007a1ecc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x134c>
1007a1dfc:     	cmn	w0, #0x1
1007a1e00:     	b.eq	0x1007a1ea0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1320>
1007a1e04:     	mov	x0, x22
1007a1e08:     	mov	x1, x28
1007a1e0c:     	bl	0x10256c80c <_OS_PATH_FILE_EXISTS>
1007a1e10:     	cbz	x0, 0x1007a1ea0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1320>
1007a1e14:     	mov	x25, x0
1007a1e18:     	str	x19, [sp, #0x80]
1007a1e1c:     	mov	x19, x28
1007a1e20:     	bl	0x10079b26c <_CHECK_IF_TRUE>
1007a1e24:     	cmn	w0, #0x1
1007a1e28:     	b.eq	0x1007a253c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x19bc>
1007a1e2c:     	mov	x28, x0
1007a1e30:     	ldr	x8, [x25]
1007a1e34:     	subs	x8, x8, #0x1
1007a1e38:     	str	x8, [x25]
1007a1e3c:     	b.eq	0x1007a258c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1a0c>
1007a1e40:     	cbnz	w28, 0x1007a25a0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1a20>
1007a1e44:     	b	0x1007a2620 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1aa0>
1007a1e48:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a1e4c:     	ldr	x2, [x8, #0x728]
1007a1e50:     	sub	x1, x29, #0x100
1007a1e54:     	mov	x0, x22
1007a1e58:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007a1e5c:     	ldur	x8, [x29, #-0x100]
1007a1e60:     	cmp	x8, x25
1007a1e64:     	b.eq	0x1007a1e84 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1304>
1007a1e68:     	cbz	x8, 0x1007a1e84 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1304>
1007a1e6c:     	sub	x8, x29, #0x100
1007a1e70:     	sub	x1, x29, #0x100
1007a1e74:     	orr	x2, x8, #0x8
1007a1e78:     	add	x3, x8, #0x10
1007a1e7c:     	mov	x0, x22
1007a1e80:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007a1e84:     	ldur	x1, [x29, #-0xf8]
1007a1e88:     	ldr	x0, [x22, #0x140]
1007a1e8c:     	bl	0x10079b628 <_CHAIN_EXCEPTION>
1007a1e90:     	mov	x28, #0x0               ; =0
1007a1e94:     	mov	w1, #0x8d               ; =141
1007a1e98:     	ldr	x26, [sp, #0x90]
1007a1e9c:     	b	0x1007a2110 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1590>
1007a1ea0:     	ldr	q0, [x22, #0x60]
1007a1ea4:     	stur	q0, [x29, #-0x100]
1007a1ea8:     	ldr	x8, [x22, #0x70]
1007a1eac:     	stur	x8, [x29, #-0xf0]
1007a1eb0:     	stp	xzr, xzr, [x22, #0x68]
1007a1eb4:     	str	xzr, [x22, #0x60]
1007a1eb8:     	mov	w1, #0x8d               ; =141
1007a1ebc:     	mov	x11, x24
1007a1ec0:     	ldp	x9, x26, [sp, #0x88]
1007a1ec4:     	mov	x10, x20
1007a1ec8:     	b	0x1007a0d58 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1d8>
1007a1ecc:     	ldr	x23, [sp, #0x98]
1007a1ed0:     	b	0x1007a1140 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x5c0>
1007a1ed4:     	ldr	q0, [x22, #0x60]
1007a1ed8:     	stur	q0, [x29, #-0x100]
1007a1edc:     	ldr	x8, [x22, #0x70]
1007a1ee0:     	stur	x8, [x29, #-0xf0]
1007a1ee4:     	stp	xzr, xzr, [x22, #0x68]
1007a1ee8:     	str	xzr, [x22, #0x60]
1007a1eec:     	ldr	x26, [sp, #0x70]
1007a1ef0:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a1ef4:     	ldr	x25, [x25, #0x388]
1007a1ef8:     	ldr	x0, [sp, #0x78]
1007a1efc:     	ldur	q0, [x29, #-0x100]
1007a1f00:     	stur	q0, [x29, #-0xe0]
1007a1f04:     	ldur	x8, [x29, #-0xf0]
1007a1f08:     	stur	x8, [x29, #-0xd0]
1007a1f0c:     	stp	xzr, xzr, [x29, #-0xf8]
1007a1f10:     	stur	xzr, [x29, #-0x100]
1007a1f14:     	ldr	x8, [x0]
1007a1f18:     	subs	x8, x8, #0x1
1007a1f1c:     	str	x8, [x0]
1007a1f20:     	b.ne	0x1007a1f30 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x13b0>
1007a1f24:     	ldr	x8, [x0, #0x8]
1007a1f28:     	ldr	x8, [x8, #0x30]
1007a1f2c:     	blr	x8
1007a1f30:     	ldur	q0, [x29, #-0xe0]
1007a1f34:     	stur	q0, [x29, #-0x100]
1007a1f38:     	ldur	x8, [x29, #-0xd0]
1007a1f3c:     	stur	x8, [x29, #-0xf0]
1007a1f40:     	mov	w1, #0x8b               ; =139
1007a1f44:     	ldur	q0, [x29, #-0x100]
1007a1f48:     	str	q0, [sp, #0x110]
1007a1f4c:     	ldur	x8, [x29, #-0xf0]
1007a1f50:     	str	x8, [sp, #0x120]
1007a1f54:     	stp	xzr, xzr, [x29, #-0xf8]
1007a1f58:     	stur	xzr, [x29, #-0x100]
1007a1f5c:     	ldr	x0, [x22, #0x140]
1007a1f60:     	str	x26, [x22, #0x140]
1007a1f64:     	cbz	x0, 0x1007a1f90 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1410>
1007a1f68:     	ldr	x8, [x0]
1007a1f6c:     	subs	x8, x8, #0x1
1007a1f70:     	str	x8, [x0]
1007a1f74:     	b.ne	0x1007a1f90 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1410>
1007a1f78:     	ldr	x8, [x0, #0x8]
1007a1f7c:     	ldr	x8, [x8, #0x30]
1007a1f80:     	mov	x24, x1
1007a1f84:     	blr	x8
1007a1f88:     	mov	x1, x24
1007a1f8c:     	ldr	x26, [x22, #0x140]
1007a1f90:     	ldr	q0, [sp, #0x110]
1007a1f94:     	str	q0, [sp, #0xf0]
1007a1f98:     	ldr	x8, [sp, #0x120]
1007a1f9c:     	str	x8, [sp, #0x100]
1007a1fa0:     	stp	xzr, xzr, [x29, #-0xf8]
1007a1fa4:     	stur	xzr, [x29, #-0x100]
1007a1fa8:     	cbz	x26, 0x1007a1fb8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1438>
1007a1fac:     	ldr	x8, [x26]
1007a1fb0:     	add	x8, x8, #0x1
1007a1fb4:     	str	x8, [x26]
1007a1fb8:     	ldr	x24, [sp, #0x100]
1007a1fbc:     	cbz	x24, 0x1007a1fe0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1460>
1007a1fc0:     	cbz	w1, 0x1007a201c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x149c>
1007a1fc4:     	mov	x0, x23
1007a1fc8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a1fcc:     	str	x24, [x0, #0x10]
1007a1fd0:     	ldr	x8, [x24]
1007a1fd4:     	add	x8, x8, #0x1
1007a1fd8:     	str	x8, [x24]
1007a1fdc:     	b	0x1007a1fe8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1468>
1007a1fe0:     	mov	x0, x23
1007a1fe4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a1fe8:     	ldr	x8, [sp, #0x100]
1007a1fec:     	cbz	x8, 0x1007a2018 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1498>
1007a1ff0:     	ldr	x9, [x8]
1007a1ff4:     	subs	x9, x9, #0x1
1007a1ff8:     	str	x9, [x8]
1007a1ffc:     	b.ne	0x1007a2018 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1498>
1007a2000:     	ldr	x9, [x8, #0x8]
1007a2004:     	ldr	x9, [x9, #0x30]
1007a2008:     	mov	x24, x0
1007a200c:     	mov	x0, x8
1007a2010:     	blr	x9
1007a2014:     	mov	x0, x24
1007a2018:     	str	x0, [sp, #0x100]
1007a201c:     	add	x1, sp, #0xf0
1007a2020:     	mov	x0, x22
1007a2024:     	bl	0x10079b32c <_PUBLISH_CURRENT_EXCEPTION>
1007a2028:     	cbz	x28, 0x1007a2060 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x14e0>
1007a202c:     	mov	x25, x26
1007a2030:     	mov	x0, x28
1007a2034:     	bl	0x10079b26c <_CHECK_IF_TRUE>
1007a2038:     	cbz	w0, 0x1007a2240 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x16c0>
1007a203c:     	cmn	w0, #0x1
1007a2040:     	b.ne	0x1007a211c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x159c>
1007a2044:     	ldr	q0, [x22, #0x60]
1007a2048:     	stur	q0, [x29, #-0x100]
1007a204c:     	ldr	x8, [x22, #0x70]
1007a2050:     	stur	x8, [x29, #-0xf0]
1007a2054:     	stp	xzr, xzr, [x22, #0x68]
1007a2058:     	str	xzr, [x22, #0x60]
1007a205c:     	b	0x1007a20b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1530>
1007a2060:     	mov	x24, x25
1007a2064:     	mov	x25, x26
1007a2068:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a206c:     	ldr	x2, [x8, #0x728]
1007a2070:     	sub	x1, x29, #0x100
1007a2074:     	mov	x0, x22
1007a2078:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007a207c:     	ldur	x8, [x29, #-0x100]
1007a2080:     	cmp	x8, x24
1007a2084:     	b.eq	0x1007a20a4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1524>
1007a2088:     	cbz	x8, 0x1007a20a4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1524>
1007a208c:     	sub	x8, x29, #0x100
1007a2090:     	sub	x1, x29, #0x100
1007a2094:     	orr	x2, x8, #0x8
1007a2098:     	add	x3, x8, #0x10
1007a209c:     	mov	x0, x22
1007a20a0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007a20a4:     	ldur	x1, [x29, #-0xf8]
1007a20a8:     	ldr	x0, [x22, #0x140]
1007a20ac:     	bl	0x10079b628 <_CHAIN_EXCEPTION>
1007a20b0:     	mov	w1, #0x8d               ; =141
1007a20b4:     	ldr	x26, [sp, #0x90]
1007a20b8:     	ldur	q0, [x29, #-0x100]
1007a20bc:     	str	q0, [sp, #0xd0]
1007a20c0:     	ldur	x8, [x29, #-0xf0]
1007a20c4:     	str	x8, [sp, #0xe0]
1007a20c8:     	stp	xzr, xzr, [x29, #-0xf8]
1007a20cc:     	stur	xzr, [x29, #-0x100]
1007a20d0:     	ldr	x0, [x22, #0x140]
1007a20d4:     	str	x25, [x22, #0x140]
1007a20d8:     	cbz	x0, 0x1007a2100 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1580>
1007a20dc:     	ldr	x8, [x0]
1007a20e0:     	subs	x8, x8, #0x1
1007a20e4:     	str	x8, [x0]
1007a20e8:     	b.ne	0x1007a2100 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1580>
1007a20ec:     	ldr	x8, [x0, #0x8]
1007a20f0:     	ldr	x8, [x8, #0x30]
1007a20f4:     	mov	x24, x1
1007a20f8:     	blr	x8
1007a20fc:     	mov	x1, x24
1007a2100:     	ldr	q0, [sp, #0xd0]
1007a2104:     	stur	q0, [x29, #-0x100]
1007a2108:     	ldr	x8, [sp, #0xe0]
1007a210c:     	stur	x8, [x29, #-0xf0]
1007a2110:     	ldp	x11, x9, [sp, #0x80]
1007a2114:     	mov	x10, x20
1007a2118:     	b	0x1007a0d58 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1d8>
1007a211c:     	mov	x0, x22
1007a2120:     	mov	x1, x28
1007a2124:     	bl	0x10256c80c <_OS_PATH_FILE_EXISTS>
1007a2128:     	ldr	x26, [sp, #0x90]
1007a212c:     	cbz	x0, 0x1007a2158 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x15d8>
1007a2130:     	mov	x24, x0
1007a2134:     	bl	0x10079b26c <_CHECK_IF_TRUE>
1007a2138:     	cmn	w0, #0x1
1007a213c:     	b.eq	0x1007a2178 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x15f8>
1007a2140:     	ldr	x8, [x24]
1007a2144:     	subs	x8, x8, #0x1
1007a2148:     	str	x8, [x24]
1007a214c:     	b.eq	0x1007a21a8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1628>
1007a2150:     	cbnz	w0, 0x1007a21c0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1640>
1007a2154:     	b	0x1007a2240 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x16c0>
1007a2158:     	ldr	q0, [x22, #0x60]
1007a215c:     	stur	q0, [x29, #-0x100]
1007a2160:     	ldr	x8, [x22, #0x70]
1007a2164:     	stur	x8, [x29, #-0xf0]
1007a2168:     	stp	xzr, xzr, [x22, #0x68]
1007a216c:     	str	xzr, [x22, #0x60]
1007a2170:     	mov	w1, #0x8d               ; =141
1007a2174:     	b	0x1007a20b8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1538>
1007a2178:     	ldr	q0, [x22, #0x60]
1007a217c:     	stur	q0, [x29, #-0x100]
1007a2180:     	ldr	x8, [x22, #0x70]
1007a2184:     	stur	x8, [x29, #-0xf0]
1007a2188:     	stp	xzr, xzr, [x22, #0x68]
1007a218c:     	str	xzr, [x22, #0x60]
1007a2190:     	ldr	x8, [x24]
1007a2194:     	subs	x8, x8, #0x1
1007a2198:     	str	x8, [x24]
1007a219c:     	b.eq	0x1007a24ec <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x196c>
1007a21a0:     	mov	w1, #0x8d               ; =141
1007a21a4:     	b	0x1007a20b8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1538>
1007a21a8:     	ldr	x8, [x24, #0x8]
1007a21ac:     	ldr	x8, [x8, #0x30]
1007a21b0:     	mov	x26, x0
1007a21b4:     	mov	x0, x24
1007a21b8:     	blr	x8
1007a21bc:     	cbz	w26, 0x1007a2240 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x16c0>
1007a21c0:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1007a21c4:     	mov	x1, x0
1007a21c8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a21cc:     	ldr	x2, [x8, #0x730]
1007a21d0:     	mov	x0, x22
1007a21d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a21d8:     	cbz	x0, 0x1007a2278 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x16f8>
1007a21dc:     	mov	x24, x0
1007a21e0:     	mov	w8, #0x8e               ; =142
1007a21e4:     	str	w8, [x23, #0x28]
1007a21e8:     	mov	x0, x22
1007a21ec:     	mov	x1, x24
1007a21f0:     	mov	x2, x28
1007a21f4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007a21f8:     	ldr	x8, [x24]
1007a21fc:     	subs	x8, x8, #0x1
1007a2200:     	str	x8, [x24]
1007a2204:     	b.ne	0x1007a2220 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x16a0>
1007a2208:     	ldr	x8, [x24, #0x8]
1007a220c:     	ldr	x8, [x8, #0x30]
1007a2210:     	mov	x26, x0
1007a2214:     	mov	x0, x24
1007a2218:     	blr	x8
1007a221c:     	mov	x0, x26
1007a2220:     	cbz	x0, 0x1007a2278 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x16f8>
1007a2224:     	ldr	x8, [x0]
1007a2228:     	subs	x8, x8, #0x1
1007a222c:     	str	x8, [x0]
1007a2230:     	b.ne	0x1007a2240 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x16c0>
1007a2234:     	ldr	x8, [x0, #0x8]
1007a2238:     	ldr	x8, [x8, #0x30]
1007a223c:     	blr	x8
1007a2240:     	sub	x1, x29, #0x100
1007a2244:     	mov	x0, x22
1007a2248:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007a224c:     	tbz	w0, #0x0, 0x1007a27e8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1c68>
1007a2250:     	mov	w1, #0x0                ; =0
1007a2254:     	ldr	x26, [sp, #0x90]
1007a2258:     	ldur	x8, [x29, #-0xf0]
1007a225c:     	cbz	x8, 0x1007a20b8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1538>
1007a2260:     	ldr	x9, [x8, #0x18]
1007a2264:     	cmp	x9, x23
1007a2268:     	b.ne	0x1007a20b8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1538>
1007a226c:     	ldr	w8, [x8, #0x24]
1007a2270:     	str	w8, [x23, #0x28]
1007a2274:     	b	0x1007a20b8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1538>
1007a2278:     	ldr	q0, [x22, #0x60]
1007a227c:     	stur	q0, [x29, #-0x100]
1007a2280:     	ldr	x8, [x22, #0x70]
1007a2284:     	stur	x8, [x29, #-0xf0]
1007a2288:     	stp	xzr, xzr, [x22, #0x68]
1007a228c:     	str	xzr, [x22, #0x60]
1007a2290:     	mov	w1, #0x8e               ; =142
1007a2294:     	b	0x1007a20b4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1534>
1007a2298:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007a229c:     	add	x8, x8, #0xf78
1007a22a0:     	ldr	x2, [x8, #0x160]
1007a22a4:     	mov	x0, x22
1007a22a8:     	ldr	x1, [sp, #0xa0]
1007a22ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a22b0:     	mov	x20, x0
1007a22b4:     	cbz	x0, 0x1007a257c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x19fc>
1007a22b8:     	mov	w8, #0x75               ; =117
1007a22bc:     	str	w8, [x23, #0x28]
1007a22c0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a22c4:     	ldr	x2, [x8, #0x680]
1007a22c8:     	mov	x0, x22
1007a22cc:     	mov	x1, x20
1007a22d0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007a22d4:     	str	x0, [sp, #0x98]
1007a22d8:     	ldr	x8, [x20]
1007a22dc:     	subs	x8, x8, #0x1
1007a22e0:     	str	x8, [x20]
1007a22e4:     	b.ne	0x1007a22f8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1778>
1007a22e8:     	ldr	x8, [x20, #0x8]
1007a22ec:     	ldr	x8, [x8, #0x30]
1007a22f0:     	mov	x0, x20
1007a22f4:     	blr	x8
1007a22f8:     	ldr	x8, [sp, #0x98]
1007a22fc:     	cbz	x8, 0x1007a266c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1aec>
1007a2300:     	mov	w8, #0x76               ; =118
1007a2304:     	str	w8, [x23, #0x28]
1007a2308:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a230c:     	ldr	x2, [x8, #0x460]
1007a2310:     	ldr	x0, [sp, #0xa8]
1007a2314:     	mov	x1, x21
1007a2318:     	ldr	x3, [sp, #0x98]
1007a231c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007a2320:     	cbz	x0, 0x1007a26a8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1b28>
1007a2324:     	ldr	x8, [x0]
1007a2328:     	subs	x8, x8, #0x1
1007a232c:     	str	x8, [x0]
1007a2330:     	b.ne	0x1007a2340 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x17c0>
1007a2334:     	ldr	x8, [x0, #0x8]
1007a2338:     	ldr	x8, [x8, #0x30]
1007a233c:     	blr	x8
1007a2340:     	bl	0x10079b6f8 <_module_var_accessor_backend$services$canvas_shortcuts_route_service$json>
1007a2344:     	cbz	x0, 0x1007a2e38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x22b8>
1007a2348:     	mov	x1, x0
1007a234c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a2350:     	ldr	x2, [x8, #0x688]
1007a2354:     	ldr	x0, [sp, #0xa8]
1007a2358:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a235c:     	mov	x20, x0
1007a2360:     	cbz	x0, 0x1007a26e0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1b60>
1007a2364:     	mov	w8, #0x77               ; =119
1007a2368:     	str	w8, [x23, #0x28]
1007a236c:     	ldr	x8, [sp, #0x98]
1007a2370:     	stur	x8, [x29, #-0x80]
1007a2374:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a2378:     	add	x8, x8, #0x690
1007a237c:     	ldp	x9, x4, [x8]
1007a2380:     	sub	x2, x29, #0x80
1007a2384:     	add	x3, x9, #0x18
1007a2388:     	ldr	x0, [sp, #0xa8]
1007a238c:     	mov	x1, x20
1007a2390:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
1007a2394:     	mov	x25, x0
1007a2398:     	ldr	x8, [x20]
1007a239c:     	subs	x8, x8, #0x1
1007a23a0:     	str	x8, [x20]
1007a23a4:     	b.ne	0x1007a23b8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1838>
1007a23a8:     	ldr	x8, [x20, #0x8]
1007a23ac:     	ldr	x8, [x8, #0x30]
1007a23b0:     	mov	x0, x20
1007a23b4:     	blr	x8
1007a23b8:     	cbz	x25, 0x1007a2714 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1b94>
1007a23bc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a23c0:     	ldr	x2, [x8, #0x6a0]
1007a23c4:     	ldr	x0, [sp, #0xa8]
1007a23c8:     	mov	x1, x25
1007a23cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a23d0:     	mov	x20, x0
1007a23d4:     	ldr	x8, [x25]
1007a23d8:     	subs	x8, x8, #0x1
1007a23dc:     	str	x8, [x25]
1007a23e0:     	b.ne	0x1007a23f4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1874>
1007a23e4:     	ldr	x8, [x25, #0x8]
1007a23e8:     	ldr	x8, [x8, #0x30]
1007a23ec:     	mov	x0, x25
1007a23f0:     	blr	x8
1007a23f4:     	cbz	x20, 0x1007a2718 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1b98>
1007a23f8:     	mov	w8, #0x77               ; =119
1007a23fc:     	str	w8, [x23, #0x28]
1007a2400:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a2404:     	ldr	x2, [x8, #0x6a8]
1007a2408:     	ldr	x0, [sp, #0xa8]
1007a240c:     	mov	x1, x20
1007a2410:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007a2414:     	str	x0, [sp, #0x88]
1007a2418:     	ldr	x8, [x20]
1007a241c:     	subs	x8, x8, #0x1
1007a2420:     	str	x8, [x20]
1007a2424:     	b.ne	0x1007a2438 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x18b8>
1007a2428:     	ldr	x8, [x20, #0x8]
1007a242c:     	ldr	x8, [x8, #0x30]
1007a2430:     	mov	x0, x20
1007a2434:     	blr	x8
1007a2438:     	ldr	x8, [sp, #0x88]
1007a243c:     	cbz	x8, 0x1007a2714 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1b94>
1007a2440:     	ldr	x0, [sp, #0xa8]
1007a2444:     	ldr	x1, [sp, #0x88]
1007a2448:     	bl	0x10256fa2c <_BUILTIN_LEN>
1007a244c:     	mov	x20, x0
1007a2450:     	cbz	x0, 0x1007a24b0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1930>
1007a2454:     	ldr	x2, [x27, #0x420]
1007a2458:     	ldr	x0, [sp, #0xa8]
1007a245c:     	mov	x1, x21
1007a2460:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a2464:     	cbz	x0, 0x1007a2784 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1c04>
1007a2468:     	mov	x25, x0
1007a246c:     	mov	x0, x20
1007a2470:     	mov	x1, x25
1007a2474:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
1007a2478:     	mov	x27, x0
1007a247c:     	ldr	x8, [x20]
1007a2480:     	subs	x8, x8, #0x1
1007a2484:     	str	x8, [x20]
1007a2488:     	b.eq	0x1007a27fc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1c7c>
1007a248c:     	ldr	x8, [x25]
1007a2490:     	subs	x8, x8, #0x1
1007a2494:     	str	x8, [x25]
1007a2498:     	b.eq	0x1007a281c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1c9c>
1007a249c:     	cmp	w27, #0x1
1007a24a0:     	b.eq	0x1007a2834 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1cb4>
1007a24a4:     	cmn	w27, #0x1
1007a24a8:     	b.ne	0x1007a287c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1cfc>
1007a24ac:     	mov	x20, #0x0               ; =0
1007a24b0:     	mov	x27, #0x0               ; =0
1007a24b4:     	ldr	x22, [sp, #0xa8]
1007a24b8:     	ldr	q0, [x22, #0x60]
1007a24bc:     	stur	q0, [x29, #-0x100]
1007a24c0:     	ldr	x8, [x22, #0x70]
1007a24c4:     	stur	x8, [x29, #-0xf0]
1007a24c8:     	stp	xzr, xzr, [x22, #0x68]
1007a24cc:     	str	xzr, [x22, #0x60]
1007a24d0:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a24d4:     	ldr	x28, [x28, #0x388]
1007a24d8:     	mov	w1, #0x78               ; =120
1007a24dc:     	ldr	x9, [sp, #0x88]
1007a24e0:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a24e4:     	ldr	x25, [x25, #0x388]
1007a24e8:     	b	0x1007a1970 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xdf0>
1007a24ec:     	ldr	x8, [x24, #0x8]
1007a24f0:     	ldr	x8, [x8, #0x30]
1007a24f4:     	mov	x0, x24
1007a24f8:     	blr	x8
1007a24fc:     	mov	w1, #0x8d               ; =141
1007a2500:     	b	0x1007a20b8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1538>
1007a2504:     	mov	x20, #0x0               ; =0
1007a2508:     	mov	x27, #0x0               ; =0
1007a250c:     	mov	x9, #0x0                ; =0
1007a2510:     	str	xzr, [sp, #0x98]
1007a2514:     	ldr	q0, [x22, #0x60]
1007a2518:     	stur	q0, [x29, #-0x100]
1007a251c:     	ldr	x8, [x22, #0x70]
1007a2520:     	stur	x8, [x29, #-0xf0]
1007a2524:     	stp	xzr, xzr, [x22, #0x68]
1007a2528:     	str	xzr, [x22, #0x60]
1007a252c:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a2530:     	ldr	x28, [x28, #0x388]
1007a2534:     	mov	w1, #0x74               ; =116
1007a2538:     	b	0x1007a1970 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xdf0>
1007a253c:     	ldr	q0, [x22, #0x60]
1007a2540:     	stur	q0, [x29, #-0x100]
1007a2544:     	ldr	x8, [x22, #0x70]
1007a2548:     	stur	x8, [x29, #-0xf0]
1007a254c:     	stp	xzr, xzr, [x22, #0x68]
1007a2550:     	str	xzr, [x22, #0x60]
1007a2554:     	ldr	x8, [x25]
1007a2558:     	subs	x8, x8, #0x1
1007a255c:     	str	x8, [x25]
1007a2560:     	b.ne	0x1007a2574 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x19f4>
1007a2564:     	ldr	x8, [x25, #0x8]
1007a2568:     	ldr	x8, [x8, #0x30]
1007a256c:     	mov	x0, x25
1007a2570:     	blr	x8
1007a2574:     	mov	w1, #0x8d               ; =141
1007a2578:     	b	0x1007a2654 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1ad4>
1007a257c:     	mov	x27, #0x0               ; =0
1007a2580:     	mov	x9, #0x0                ; =0
1007a2584:     	str	xzr, [sp, #0x98]
1007a2588:     	b	0x1007a2680 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1b00>
1007a258c:     	ldr	x8, [x25, #0x8]
1007a2590:     	ldr	x8, [x8, #0x30]
1007a2594:     	mov	x0, x25
1007a2598:     	blr	x8
1007a259c:     	cbz	w28, 0x1007a2620 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1aa0>
1007a25a0:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1007a25a4:     	mov	x1, x0
1007a25a8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a25ac:     	ldr	x2, [x8, #0x730]
1007a25b0:     	ldr	x0, [sp, #0xa8]
1007a25b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a25b8:     	cbz	x0, 0x1007a2634 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1ab4>
1007a25bc:     	mov	x25, x0
1007a25c0:     	mov	w8, #0x8e               ; =142
1007a25c4:     	str	w8, [x23, #0x28]
1007a25c8:     	ldr	x0, [sp, #0xa8]
1007a25cc:     	mov	x1, x25
1007a25d0:     	mov	x2, x19
1007a25d4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007a25d8:     	mov	x22, x0
1007a25dc:     	ldr	x8, [x25]
1007a25e0:     	subs	x8, x8, #0x1
1007a25e4:     	str	x8, [x25]
1007a25e8:     	b.ne	0x1007a25fc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1a7c>
1007a25ec:     	ldr	x8, [x25, #0x8]
1007a25f0:     	ldr	x8, [x8, #0x30]
1007a25f4:     	mov	x0, x25
1007a25f8:     	blr	x8
1007a25fc:     	cbz	x22, 0x1007a2634 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1ab4>
1007a2600:     	ldr	x8, [x22]
1007a2604:     	subs	x8, x8, #0x1
1007a2608:     	str	x8, [x22]
1007a260c:     	b.ne	0x1007a2620 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1aa0>
1007a2610:     	ldr	x8, [x22, #0x8]
1007a2614:     	ldr	x8, [x8, #0x30]
1007a2618:     	mov	x0, x22
1007a261c:     	blr	x8
1007a2620:     	ldp	x23, x25, [sp, #0x98]
1007a2624:     	mov	x28, x19
1007a2628:     	ldr	x19, [sp, #0x80]
1007a262c:     	ldr	x22, [sp, #0xa8]
1007a2630:     	b	0x1007a1140 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x5c0>
1007a2634:     	ldr	x9, [sp, #0xa8]
1007a2638:     	ldr	q0, [x9, #0x60]
1007a263c:     	stur	q0, [x29, #-0x100]
1007a2640:     	ldr	x8, [x9, #0x70]
1007a2644:     	stur	x8, [x29, #-0xf0]
1007a2648:     	stp	xzr, xzr, [x9, #0x68]
1007a264c:     	str	xzr, [x9, #0x60]
1007a2650:     	mov	w1, #0x8e               ; =142
1007a2654:     	mov	x11, x24
1007a2658:     	ldp	x9, x26, [sp, #0x88]
1007a265c:     	mov	x10, x20
1007a2660:     	mov	x28, x19
1007a2664:     	ldr	x19, [sp, #0x80]
1007a2668:     	b	0x1007a0d58 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1d8>
1007a266c:     	mov	x20, #0x0               ; =0
1007a2670:     	mov	x27, #0x0               ; =0
1007a2674:     	mov	x9, #0x0                ; =0
1007a2678:     	str	xzr, [sp, #0x98]
1007a267c:     	ldr	x22, [sp, #0xa8]
1007a2680:     	ldr	q0, [x22, #0x60]
1007a2684:     	stur	q0, [x29, #-0x100]
1007a2688:     	ldr	x8, [x22, #0x70]
1007a268c:     	stur	x8, [x29, #-0xf0]
1007a2690:     	stp	xzr, xzr, [x22, #0x68]
1007a2694:     	str	xzr, [x22, #0x60]
1007a2698:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a269c:     	ldr	x28, [x28, #0x388]
1007a26a0:     	mov	w1, #0x75               ; =117
1007a26a4:     	b	0x1007a1970 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xdf0>
1007a26a8:     	mov	x20, #0x0               ; =0
1007a26ac:     	mov	x27, #0x0               ; =0
1007a26b0:     	mov	x9, #0x0                ; =0
1007a26b4:     	ldr	x22, [sp, #0xa8]
1007a26b8:     	ldr	q0, [x22, #0x60]
1007a26bc:     	stur	q0, [x29, #-0x100]
1007a26c0:     	ldr	x8, [x22, #0x70]
1007a26c4:     	stur	x8, [x29, #-0xf0]
1007a26c8:     	stp	xzr, xzr, [x22, #0x68]
1007a26cc:     	str	xzr, [x22, #0x60]
1007a26d0:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a26d4:     	ldr	x28, [x28, #0x388]
1007a26d8:     	mov	w1, #0x76               ; =118
1007a26dc:     	b	0x1007a1970 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xdf0>
1007a26e0:     	mov	x27, #0x0               ; =0
1007a26e4:     	mov	x9, #0x0                ; =0
1007a26e8:     	ldr	x22, [sp, #0xa8]
1007a26ec:     	ldr	q0, [x22, #0x60]
1007a26f0:     	stur	q0, [x29, #-0x100]
1007a26f4:     	ldr	x8, [x22, #0x70]
1007a26f8:     	stur	x8, [x29, #-0xf0]
1007a26fc:     	stp	xzr, xzr, [x22, #0x68]
1007a2700:     	str	xzr, [x22, #0x60]
1007a2704:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a2708:     	ldr	x28, [x28, #0x388]
1007a270c:     	mov	w1, #0x77               ; =119
1007a2710:     	b	0x1007a1970 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xdf0>
1007a2714:     	mov	x20, #0x0               ; =0
1007a2718:     	mov	x27, #0x0               ; =0
1007a271c:     	mov	x9, #0x0                ; =0
1007a2720:     	ldr	x22, [sp, #0xa8]
1007a2724:     	ldr	q0, [x22, #0x60]
1007a2728:     	stur	q0, [x29, #-0x100]
1007a272c:     	ldr	x8, [x22, #0x70]
1007a2730:     	stur	x8, [x29, #-0xf0]
1007a2734:     	stp	xzr, xzr, [x22, #0x68]
1007a2738:     	str	xzr, [x22, #0x60]
1007a273c:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a2740:     	ldr	x28, [x28, #0x388]
1007a2744:     	mov	w1, #0x77               ; =119
1007a2748:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a274c:     	ldr	x25, [x25, #0x388]
1007a2750:     	b	0x1007a1970 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xdf0>
1007a2754:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a2758:     	ldr	x2, [x8, #0x440]
1007a275c:     	sub	x1, x29, #0x100
1007a2760:     	mov	x0, x22
1007a2764:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007a2768:     	stp	xzr, xzr, [sp, #0x98]
1007a276c:     	mov	x20, #0x0               ; =0
1007a2770:     	mov	x27, #0x0               ; =0
1007a2774:     	mov	x9, #0x0                ; =0
1007a2778:     	mov	w1, #0x70               ; =112
1007a277c:     	b	0x1007a1850 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xcd0>
1007a2780:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1007a2784:     	ldr	x9, [sp, #0xa8]
1007a2788:     	ldr	q0, [x9, #0x60]
1007a278c:     	stur	q0, [x29, #-0x100]
1007a2790:     	ldr	x8, [x9, #0x70]
1007a2794:     	stur	x8, [x29, #-0xf0]
1007a2798:     	stp	xzr, xzr, [x9, #0x68]
1007a279c:     	str	xzr, [x9, #0x60]
1007a27a0:     	ldr	x8, [x20]
1007a27a4:     	subs	x8, x8, #0x1
1007a27a8:     	str	x8, [x20]
1007a27ac:     	b.ne	0x1007a27c0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1c40>
1007a27b0:     	ldr	x8, [x20, #0x8]
1007a27b4:     	ldr	x8, [x8, #0x30]
1007a27b8:     	mov	x0, x20
1007a27bc:     	blr	x8
1007a27c0:     	mov	x20, #0x0               ; =0
1007a27c4:     	mov	x27, #0x0               ; =0
1007a27c8:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a27cc:     	ldr	x28, [x28, #0x388]
1007a27d0:     	mov	w1, #0x78               ; =120
1007a27d4:     	ldr	x9, [sp, #0x88]
1007a27d8:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a27dc:     	ldr	x25, [x25, #0x388]
1007a27e0:     	ldr	x22, [sp, #0xa8]
1007a27e4:     	b	0x1007a1970 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xdf0>
1007a27e8:     	mov	w1, #0x6f               ; =111
1007a27ec:     	ldr	x26, [sp, #0x90]
1007a27f0:     	ldur	x8, [x29, #-0xf0]
1007a27f4:     	cbnz	x8, 0x1007a2260 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x16e0>
1007a27f8:     	b	0x1007a20b8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1538>
1007a27fc:     	ldr	x8, [x20, #0x8]
1007a2800:     	ldr	x8, [x8, #0x30]
1007a2804:     	mov	x0, x20
1007a2808:     	blr	x8
1007a280c:     	ldr	x8, [x25]
1007a2810:     	subs	x8, x8, #0x1
1007a2814:     	str	x8, [x25]
1007a2818:     	b.ne	0x1007a249c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x191c>
1007a281c:     	ldr	x8, [x25, #0x8]
1007a2820:     	ldr	x8, [x8, #0x30]
1007a2824:     	mov	x0, x25
1007a2828:     	blr	x8
1007a282c:     	cmp	w27, #0x1
1007a2830:     	b.ne	0x1007a24a4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1924>
1007a2834:     	mov	w8, #0x79               ; =121
1007a2838:     	str	w8, [x23, #0x28]
1007a283c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a2840:     	add	x8, x8, #0x648
1007a2844:     	ldr	x2, [x8]
1007a2848:     	ldr	x8, [x8, #0x18]
1007a284c:     	add	x3, x8, #0x18
1007a2850:     	ldr	x0, [sp, #0xa8]
1007a2854:     	mov	x1, x21
1007a2858:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1007a285c:     	cbz	x0, 0x1007a2a38 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1eb8>
1007a2860:     	mov	x26, x0
1007a2864:     	mov	x27, #0x0               ; =0
1007a2868:     	mov	x20, #0x0               ; =0
1007a286c:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a2870:     	ldr	x28, [x28, #0x388]
1007a2874:     	ldr	x22, [sp, #0xa8]
1007a2878:     	b	0x1007a1dec <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x126c>
1007a287c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a2880:     	ldr	x2, [x8, #0x3f0]
1007a2884:     	ldr	x0, [sp, #0xa8]
1007a2888:     	mov	x1, x21
1007a288c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a2890:     	cbz	x0, 0x1007a2a6c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1eec>
1007a2894:     	mov	x27, x0
1007a2898:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007a289c:     	add	x8, x8, #0xf78
1007a28a0:     	ldr	x2, [x8, #0xb0]
1007a28a4:     	ldr	x0, [sp, #0xa8]
1007a28a8:     	mov	x1, x27
1007a28ac:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1007a28b0:     	mov	x20, x0
1007a28b4:     	cbz	x0, 0x1007a2aac <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1f2c>
1007a28b8:     	mov	w8, #0x7a               ; =122
1007a28bc:     	str	w8, [x23, #0x28]
1007a28c0:     	ldr	x0, [sp, #0xa8]
1007a28c4:     	mov	x1, x20
1007a28c8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007a28cc:     	str	x0, [sp, #0x78]
1007a28d0:     	ldr	x8, [x20]
1007a28d4:     	subs	x8, x8, #0x1
1007a28d8:     	str	x8, [x20]
1007a28dc:     	b.ne	0x1007a28f0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1d70>
1007a28e0:     	ldr	x8, [x20, #0x8]
1007a28e4:     	ldr	x8, [x8, #0x30]
1007a28e8:     	mov	x0, x20
1007a28ec:     	blr	x8
1007a28f0:     	ldr	x8, [sp, #0x78]
1007a28f4:     	cbz	x8, 0x1007a2ab8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1f38>
1007a28f8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007a28fc:     	add	x8, x8, #0xf78
1007a2900:     	ldr	x2, [x8, #0xb8]
1007a2904:     	ldr	x0, [sp, #0xa8]
1007a2908:     	mov	x1, x27
1007a290c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1007a2910:     	str	x0, [sp, #0x68]
1007a2914:     	cbz	x0, 0x1007a2ac4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1f44>
1007a2918:     	mov	w8, #0x7b               ; =123
1007a291c:     	str	w8, [x23, #0x28]
1007a2920:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a2924:     	ldr	x2, [x8, #0x628]
1007a2928:     	ldr	x0, [sp, #0xa8]
1007a292c:     	mov	x1, x21
1007a2930:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007a2934:     	str	x0, [sp, #0x70]
1007a2938:     	cbz	x0, 0x1007a2bbc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x203c>
1007a293c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007a2940:     	add	x8, x8, #0xf78
1007a2944:     	ldr	x2, [x8, #0x160]
1007a2948:     	ldp	x1, x0, [sp, #0xa0]
1007a294c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a2950:     	cbz	x0, 0x1007a29f8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1e78>
1007a2954:     	mov	x25, x0
1007a2958:     	mov	w8, #0x7c               ; =124
1007a295c:     	str	w8, [x23, #0x28]
1007a2960:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a2964:     	ldr	x2, [x8, #0x6b0]
1007a2968:     	ldr	x0, [sp, #0xa8]
1007a296c:     	mov	x1, x25
1007a2970:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007a2974:     	mov	x20, x0
1007a2978:     	ldr	x8, [x25]
1007a297c:     	subs	x8, x8, #0x1
1007a2980:     	str	x8, [x25]
1007a2984:     	b.ne	0x1007a2998 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1e18>
1007a2988:     	ldr	x8, [x25, #0x8]
1007a298c:     	ldr	x8, [x8, #0x30]
1007a2990:     	mov	x0, x25
1007a2994:     	blr	x8
1007a2998:     	cbz	x20, 0x1007a29fc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1e7c>
1007a299c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a29a0:     	ldr	x2, [x8, #0x470]
1007a29a4:     	ldr	x0, [sp, #0xa8]
1007a29a8:     	ldr	x1, [sp, #0x70]
1007a29ac:     	bl	0x10079f904 <_LOOKUP_SUBSCRIPT>
1007a29b0:     	cbz	x0, 0x1007a3018 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2498>
1007a29b4:     	mov	x25, x0
1007a29b8:     	mov	x0, x20
1007a29bc:     	mov	x1, x25
1007a29c0:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
1007a29c4:     	mov	x22, x0
1007a29c8:     	ldr	x8, [x20]
1007a29cc:     	subs	x8, x8, #0x1
1007a29d0:     	str	x8, [x20]
1007a29d4:     	b.eq	0x1007a30d8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2558>
1007a29d8:     	ldr	x8, [x25]
1007a29dc:     	subs	x8, x8, #0x1
1007a29e0:     	str	x8, [x25]
1007a29e4:     	b.eq	0x1007a30f8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2578>
1007a29e8:     	cmp	w22, #0x1
1007a29ec:     	b.eq	0x1007a3110 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2590>
1007a29f0:     	cmn	w22, #0x1
1007a29f4:     	b.ne	0x1007a31c0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2640>
1007a29f8:     	mov	x20, #0x0               ; =0
1007a29fc:     	ldr	x9, [sp, #0xa8]
1007a2a00:     	ldr	q0, [x9, #0x60]
1007a2a04:     	stur	q0, [x29, #-0x100]
1007a2a08:     	ldr	x8, [x9, #0x70]
1007a2a0c:     	stur	x8, [x29, #-0xf0]
1007a2a10:     	stp	xzr, xzr, [x9, #0x68]
1007a2a14:     	str	xzr, [x9, #0x60]
1007a2a18:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a2a1c:     	ldr	x28, [x28, #0x388]
1007a2a20:     	mov	w22, #0x7c              ; =124
1007a2a24:     	b	0x1007a2be8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2068>
1007a2a28:     	mov	w1, #0x6f               ; =111
1007a2a2c:     	ldur	x8, [x29, #-0xf0]
1007a2a30:     	cbnz	x8, 0x1007a1bb0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1030>
1007a2a34:     	b	0x1007a1f44 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x13c4>
1007a2a38:     	mov	x20, #0x0               ; =0
1007a2a3c:     	mov	x27, #0x0               ; =0
1007a2a40:     	ldr	x22, [sp, #0xa8]
1007a2a44:     	ldr	q0, [x22, #0x60]
1007a2a48:     	stur	q0, [x29, #-0x100]
1007a2a4c:     	ldr	x8, [x22, #0x70]
1007a2a50:     	stur	x8, [x29, #-0xf0]
1007a2a54:     	stp	xzr, xzr, [x22, #0x68]
1007a2a58:     	str	xzr, [x22, #0x60]
1007a2a5c:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a2a60:     	ldr	x28, [x28, #0x388]
1007a2a64:     	mov	w1, #0x79               ; =121
1007a2a68:     	b	0x1007a24dc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x195c>
1007a2a6c:     	str	xzr, [sp, #0x70]
1007a2a70:     	mov	x20, #0x0               ; =0
1007a2a74:     	ldr	x9, [sp, #0xa8]
1007a2a78:     	ldr	q0, [x9, #0x60]
1007a2a7c:     	stur	q0, [x29, #-0x100]
1007a2a80:     	ldr	x8, [x9, #0x70]
1007a2a84:     	stur	x8, [x29, #-0xf0]
1007a2a88:     	stp	xzr, xzr, [x9, #0x68]
1007a2a8c:     	str	xzr, [x9, #0x60]
1007a2a90:     	str	x8, [sp, #0x160]
1007a2a94:     	ldur	q0, [x29, #-0x100]
1007a2a98:     	str	q0, [sp, #0x150]
1007a2a9c:     	mov	w26, #0x7a              ; =122
1007a2aa0:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a2aa4:     	ldr	x28, [x28, #0x388]
1007a2aa8:     	b	0x1007a2b90 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2010>
1007a2aac:     	stp	xzr, xzr, [sp, #0x68]
1007a2ab0:     	str	xzr, [sp, #0x78]
1007a2ab4:     	b	0x1007a2ad0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1f50>
1007a2ab8:     	str	xzr, [sp, #0x68]
1007a2abc:     	str	xzr, [sp, #0x78]
1007a2ac0:     	b	0x1007a2ac8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1f48>
1007a2ac4:     	str	xzr, [sp, #0x68]
1007a2ac8:     	mov	x20, #0x0               ; =0
1007a2acc:     	str	xzr, [sp, #0x70]
1007a2ad0:     	ldr	x9, [sp, #0xa8]
1007a2ad4:     	ldr	q0, [x9, #0x60]
1007a2ad8:     	stur	q0, [x29, #-0x100]
1007a2adc:     	ldr	x8, [x9, #0x70]
1007a2ae0:     	stur	x8, [x29, #-0xf0]
1007a2ae4:     	stp	xzr, xzr, [x9, #0x68]
1007a2ae8:     	str	xzr, [x9, #0x60]
1007a2aec:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a2af0:     	ldr	x28, [x28, #0x388]
1007a2af4:     	mov	w26, #0x7a              ; =122
1007a2af8:     	str	x24, [sp, #0x80]
1007a2afc:     	ldur	q0, [x29, #-0x100]
1007a2b00:     	str	q0, [sp, #0x150]
1007a2b04:     	ldur	x8, [x29, #-0xf0]
1007a2b08:     	str	x8, [sp, #0x160]
1007a2b0c:     	stp	xzr, xzr, [x29, #-0xf8]
1007a2b10:     	stur	xzr, [x29, #-0x100]
1007a2b14:     	ldr	x8, [x27]
1007a2b18:     	subs	x8, x8, #0x1
1007a2b1c:     	str	x8, [x27]
1007a2b20:     	b.ne	0x1007a2b34 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1fb4>
1007a2b24:     	ldr	x8, [x27, #0x8]
1007a2b28:     	ldr	x8, [x8, #0x30]
1007a2b2c:     	mov	x0, x27
1007a2b30:     	blr	x8
1007a2b34:     	ldr	x8, [sp, #0x78]
1007a2b38:     	cbz	x8, 0x1007a2b60 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1fe0>
1007a2b3c:     	ldr	x9, [sp, #0x78]
1007a2b40:     	ldr	x8, [x9]
1007a2b44:     	subs	x8, x8, #0x1
1007a2b48:     	str	x8, [x9]
1007a2b4c:     	b.ne	0x1007a2b60 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1fe0>
1007a2b50:     	ldr	x0, [sp, #0x78]
1007a2b54:     	ldr	x8, [x0, #0x8]
1007a2b58:     	ldr	x8, [x8, #0x30]
1007a2b5c:     	blr	x8
1007a2b60:     	ldr	x8, [sp, #0x68]
1007a2b64:     	cbz	x8, 0x1007a2b8c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x200c>
1007a2b68:     	ldr	x9, [sp, #0x68]
1007a2b6c:     	ldr	x8, [x9]
1007a2b70:     	subs	x8, x8, #0x1
1007a2b74:     	str	x8, [x9]
1007a2b78:     	b.ne	0x1007a2b8c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x200c>
1007a2b7c:     	ldr	x0, [sp, #0x68]
1007a2b80:     	ldr	x8, [x0, #0x8]
1007a2b84:     	ldr	x8, [x8, #0x30]
1007a2b88:     	blr	x8
1007a2b8c:     	ldr	x24, [sp, #0x80]
1007a2b90:     	ldr	q0, [sp, #0x150]
1007a2b94:     	stur	q0, [x29, #-0x100]
1007a2b98:     	ldr	x8, [sp, #0x160]
1007a2b9c:     	stur	x8, [x29, #-0xf0]
1007a2ba0:     	mov	x1, x26
1007a2ba4:     	ldr	x9, [sp, #0x88]
1007a2ba8:     	ldr	x27, [sp, #0x70]
1007a2bac:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a2bb0:     	ldr	x25, [x25, #0x388]
1007a2bb4:     	ldr	x22, [sp, #0xa8]
1007a2bb8:     	b	0x1007a1970 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xdf0>
1007a2bbc:     	mov	x20, #0x0               ; =0
1007a2bc0:     	ldr	x9, [sp, #0xa8]
1007a2bc4:     	ldr	q0, [x9, #0x60]
1007a2bc8:     	stur	q0, [x29, #-0x100]
1007a2bcc:     	ldr	x8, [x9, #0x70]
1007a2bd0:     	stur	x8, [x29, #-0xf0]
1007a2bd4:     	stp	xzr, xzr, [x9, #0x68]
1007a2bd8:     	str	xzr, [x9, #0x60]
1007a2bdc:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a2be0:     	ldr	x28, [x28, #0x388]
1007a2be4:     	mov	w22, #0x7b              ; =123
1007a2be8:     	str	x24, [sp, #0x80]
1007a2bec:     	ldur	q0, [x29, #-0x100]
1007a2bf0:     	str	q0, [sp, #0x190]
1007a2bf4:     	ldur	x8, [x29, #-0xf0]
1007a2bf8:     	str	x8, [sp, #0x1a0]
1007a2bfc:     	stp	xzr, xzr, [x29, #-0xf8]
1007a2c00:     	stur	xzr, [x29, #-0x100]
1007a2c04:     	ldr	x8, [sp, #0xa8]
1007a2c08:     	ldr	x25, [x8, #0x140]
1007a2c0c:     	cbz	x25, 0x1007a2c1c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x209c>
1007a2c10:     	ldr	x8, [x25]
1007a2c14:     	add	x8, x8, #0x1
1007a2c18:     	str	x8, [x25]
1007a2c1c:     	ldr	x26, [sp, #0x1a0]
1007a2c20:     	cbz	x26, 0x1007a2c4c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x20cc>
1007a2c24:     	cbz	w22, 0x1007a2c84 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2104>
1007a2c28:     	mov	x0, x23
1007a2c2c:     	mov	x1, x22
1007a2c30:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a2c34:     	mov	x24, x0
1007a2c38:     	str	x26, [x0, #0x10]
1007a2c3c:     	ldr	x8, [x26]
1007a2c40:     	add	x8, x8, #0x1
1007a2c44:     	str	x8, [x26]
1007a2c48:     	b	0x1007a2c5c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x20dc>
1007a2c4c:     	mov	x0, x23
1007a2c50:     	mov	x1, x22
1007a2c54:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a2c58:     	mov	x24, x0
1007a2c5c:     	ldr	x0, [sp, #0x1a0]
1007a2c60:     	cbz	x0, 0x1007a2c80 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2100>
1007a2c64:     	ldr	x8, [x0]
1007a2c68:     	subs	x8, x8, #0x1
1007a2c6c:     	str	x8, [x0]
1007a2c70:     	b.ne	0x1007a2c80 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2100>
1007a2c74:     	ldr	x8, [x0, #0x8]
1007a2c78:     	ldr	x8, [x8, #0x30]
1007a2c7c:     	blr	x8
1007a2c80:     	str	x24, [sp, #0x1a0]
1007a2c84:     	add	x1, sp, #0x190
1007a2c88:     	ldr	x22, [sp, #0xa8]
1007a2c8c:     	mov	x0, x22
1007a2c90:     	bl	0x10079b32c <_PUBLISH_CURRENT_EXCEPTION>
1007a2c94:     	ldr	x8, [x22, #0x140]
1007a2c98:     	ldr	x1, [x8, #0x8]
1007a2c9c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a2ca0:     	ldr	x8, [x8, #0xc0]
1007a2ca4:     	ldr	x2, [x8]
1007a2ca8:     	mov	x0, x22
1007a2cac:     	bl	0x10079b46c <_EXCEPTION_MATCH_BOOL>
1007a2cb0:     	mov	x22, x0
1007a2cb4:     	cbz	w0, 0x1007a2d54 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x21d4>
1007a2cb8:     	ldr	x0, [sp, #0xa8]
1007a2cbc:     	ldr	x8, [x0, #0x140]
1007a2cc0:     	ldr	x9, [x8, #0x8]
1007a2cc4:     	ldr	x10, [x8, #0x28]
1007a2cc8:     	cmp	x10, #0x0
1007a2ccc:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a2cd0:     	ldr	x11, [x11, #0x388]
1007a2cd4:     	csel	x10, x11, x10, eq
1007a2cd8:     	mov	w11, #0x7a              ; =122
1007a2cdc:     	str	w11, [x23, #0x28]
1007a2ce0:     	stp	x9, x8, [x29, #-0xc0]
1007a2ce4:     	stur	x10, [x29, #-0xb0]
1007a2ce8:     	sub	x2, x29, #0xc0
1007a2cec:     	ldr	x1, [sp, #0x68]
1007a2cf0:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1007a2cf4:     	cbz	x0, 0x1007a2d30 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x21b0>
1007a2cf8:     	mov	x26, x0
1007a2cfc:     	bl	0x10079b26c <_CHECK_IF_TRUE>
1007a2d00:     	mov	x24, x0
1007a2d04:     	ldr	x8, [x26]
1007a2d08:     	subs	x8, x8, #0x1
1007a2d0c:     	str	x8, [x26]
1007a2d10:     	b.ne	0x1007a2d24 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x21a4>
1007a2d14:     	ldr	x8, [x26, #0x8]
1007a2d18:     	ldr	x8, [x8, #0x30]
1007a2d1c:     	mov	x0, x26
1007a2d20:     	blr	x8
1007a2d24:     	cbz	w24, 0x1007a2d54 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x21d4>
1007a2d28:     	cmn	w24, #0x1
1007a2d2c:     	b.ne	0x1007a2e60 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x22e0>
1007a2d30:     	ldr	x9, [sp, #0xa8]
1007a2d34:     	ldr	q0, [x9, #0x60]
1007a2d38:     	stur	q0, [x29, #-0x100]
1007a2d3c:     	ldr	x8, [x9, #0x70]
1007a2d40:     	stur	x8, [x29, #-0xf0]
1007a2d44:     	stp	xzr, xzr, [x9, #0x68]
1007a2d48:     	str	xzr, [x9, #0x60]
1007a2d4c:     	mov	w26, #0x7a              ; =122
1007a2d50:     	b	0x1007a2d84 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2204>
1007a2d54:     	sub	x1, x29, #0x100
1007a2d58:     	ldr	x0, [sp, #0xa8]
1007a2d5c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007a2d60:     	tbz	w0, #0x0, 0x1007a3888 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2d08>
1007a2d64:     	mov	w26, #0x0               ; =0
1007a2d68:     	ldur	x8, [x29, #-0xf0]
1007a2d6c:     	cbz	x8, 0x1007a2d84 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2204>
1007a2d70:     	ldr	x9, [x8, #0x18]
1007a2d74:     	cmp	x9, x23
1007a2d78:     	b.ne	0x1007a2d84 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2204>
1007a2d7c:     	ldr	w8, [x8, #0x24]
1007a2d80:     	str	w8, [x23, #0x28]
1007a2d84:     	ldur	q0, [x29, #-0x100]
1007a2d88:     	stur	q0, [x29, #-0xc0]
1007a2d8c:     	ldur	x8, [x29, #-0xf0]
1007a2d90:     	stur	x8, [x29, #-0xb0]
1007a2d94:     	stp	xzr, xzr, [x29, #-0xf8]
1007a2d98:     	stur	xzr, [x29, #-0x100]
1007a2d9c:     	ldr	x8, [sp, #0xa8]
1007a2da0:     	ldr	x0, [x8, #0x140]
1007a2da4:     	str	x25, [x8, #0x140]
1007a2da8:     	cbz	x0, 0x1007a2dc8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2248>
1007a2dac:     	ldr	x8, [x0]
1007a2db0:     	subs	x8, x8, #0x1
1007a2db4:     	str	x8, [x0]
1007a2db8:     	b.ne	0x1007a2dc8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2248>
1007a2dbc:     	ldr	x8, [x0, #0x8]
1007a2dc0:     	ldr	x8, [x8, #0x30]
1007a2dc4:     	blr	x8
1007a2dc8:     	ldur	q0, [x29, #-0xc0]
1007a2dcc:     	str	q0, [sp, #0x170]
1007a2dd0:     	ldur	x8, [x29, #-0xb0]
1007a2dd4:     	str	x8, [sp, #0x180]
1007a2dd8:     	stp	xzr, xzr, [x29, #-0xf8]
1007a2ddc:     	stur	xzr, [x29, #-0x100]
1007a2de0:     	cbz	w22, 0x1007a2df8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2278>
1007a2de4:     	ldur	q0, [x29, #-0xc0]
1007a2de8:     	stur	q0, [x29, #-0x100]
1007a2dec:     	ldur	x8, [x29, #-0xb0]
1007a2df0:     	stur	x8, [x29, #-0xf0]
1007a2df4:     	b	0x1007a2afc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1f7c>
1007a2df8:     	mov	w8, #0x7a               ; =122
1007a2dfc:     	str	w8, [x23, #0x28]
1007a2e00:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a2e04:     	ldr	x2, [x8, #0x428]
1007a2e08:     	ldr	x0, [sp, #0xa8]
1007a2e0c:     	ldr	x1, [sp, #0x68]
1007a2e10:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1007a2e14:     	cbz	x0, 0x1007a2fec <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x246c>
1007a2e18:     	ldr	x8, [x0]
1007a2e1c:     	subs	x8, x8, #0x1
1007a2e20:     	str	x8, [x0]
1007a2e24:     	b.ne	0x1007a2de4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2264>
1007a2e28:     	ldr	x8, [x0, #0x8]
1007a2e2c:     	ldr	x8, [x8, #0x30]
1007a2e30:     	blr	x8
1007a2e34:     	b	0x1007a2de4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2264>
1007a2e38:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a2e3c:     	ldr	x2, [x8, #0x440]
1007a2e40:     	sub	x1, x29, #0x100
1007a2e44:     	ldr	x22, [sp, #0xa8]
1007a2e48:     	mov	x0, x22
1007a2e4c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007a2e50:     	mov	x20, #0x0               ; =0
1007a2e54:     	mov	x27, #0x0               ; =0
1007a2e58:     	mov	x9, #0x0                ; =0
1007a2e5c:     	b	0x1007a2704 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1b84>
1007a2e60:     	ldr	x8, [sp, #0xa8]
1007a2e64:     	ldr	x0, [x8, #0x140]
1007a2e68:     	str	x25, [x8, #0x140]
1007a2e6c:     	cbz	x0, 0x1007a2e8c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x230c>
1007a2e70:     	ldr	x8, [x0]
1007a2e74:     	subs	x8, x8, #0x1
1007a2e78:     	str	x8, [x0]
1007a2e7c:     	b.ne	0x1007a2e8c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x230c>
1007a2e80:     	ldr	x8, [x0, #0x8]
1007a2e84:     	ldr	x8, [x8, #0x30]
1007a2e88:     	blr	x8
1007a2e8c:     	ldr	x8, [x27]
1007a2e90:     	subs	x8, x8, #0x1
1007a2e94:     	str	x8, [x27]
1007a2e98:     	b.eq	0x1007a359c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2a1c>
1007a2e9c:     	ldr	x9, [sp, #0x78]
1007a2ea0:     	ldr	x8, [x9]
1007a2ea4:     	subs	x8, x8, #0x1
1007a2ea8:     	str	x8, [x9]
1007a2eac:     	b.eq	0x1007a35c0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2a40>
1007a2eb0:     	ldr	x9, [sp, #0x68]
1007a2eb4:     	ldr	x8, [x9]
1007a2eb8:     	subs	x8, x8, #0x1
1007a2ebc:     	str	x8, [x9]
1007a2ec0:     	b.eq	0x1007a35e4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2a64>
1007a2ec4:     	adrp	x25, 0x102602000 <__MergedGlobals.79>
1007a2ec8:     	add	x25, x25, #0x3f8
1007a2ecc:     	ldr	x24, [x25]
1007a2ed0:     	ldr	x22, [x25, #0x238]
1007a2ed4:     	mov	w0, #0x2                ; =2
1007a2ed8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1007a2edc:     	mov	x26, x0
1007a2ee0:     	mov	x1, x24
1007a2ee4:     	mov	x2, x22
1007a2ee8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007a2eec:     	ldr	x22, [x25, #0x240]
1007a2ef0:     	ldr	x24, [x25, #0x70]
1007a2ef4:     	mov	w0, #0x2                ; =2
1007a2ef8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1007a2efc:     	str	x0, [sp, #0x78]
1007a2f00:     	mov	x1, x24
1007a2f04:     	ldr	x2, [sp, #0x98]
1007a2f08:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007a2f0c:     	ldr	x25, [x25, #0x78]
1007a2f10:     	bl	0x10079b81c <_module_var_accessor_backend$services$canvas_shortcuts_route_service$hashlib>
1007a2f14:     	cbz	x0, 0x1007a38e8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2d68>
1007a2f18:     	mov	x1, x0
1007a2f1c:     	mov	w27, #0x87              ; =135
1007a2f20:     	str	w27, [x23, #0x28]
1007a2f24:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a2f28:     	ldr	x2, [x8, #0x480]
1007a2f2c:     	ldr	x0, [sp, #0xa8]
1007a2f30:     	ldr	x3, [sp, #0x88]
1007a2f34:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007a2f38:     	cbz	x0, 0x1007a305c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x24dc>
1007a2f3c:     	mov	x24, x0
1007a2f40:     	str	w27, [x23, #0x28]
1007a2f44:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a2f48:     	ldr	x2, [x8, #0x488]
1007a2f4c:     	ldr	x0, [sp, #0xa8]
1007a2f50:     	mov	x1, x24
1007a2f54:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007a2f58:     	mov	x27, x0
1007a2f5c:     	ldr	x8, [x24]
1007a2f60:     	subs	x8, x8, #0x1
1007a2f64:     	str	x8, [x24]
1007a2f68:     	b.ne	0x1007a2f7c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x23fc>
1007a2f6c:     	ldr	x8, [x24, #0x8]
1007a2f70:     	ldr	x8, [x8, #0x30]
1007a2f74:     	mov	x0, x24
1007a2f78:     	blr	x8
1007a2f7c:     	cbz	x27, 0x1007a305c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x24dc>
1007a2f80:     	ldr	x0, [sp, #0x78]
1007a2f84:     	mov	x1, x25
1007a2f88:     	mov	x2, x27
1007a2f8c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007a2f90:     	ldr	x8, [x27]
1007a2f94:     	subs	x8, x8, #0x1
1007a2f98:     	str	x8, [x27]
1007a2f9c:     	b.ne	0x1007a2fb0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2430>
1007a2fa0:     	ldr	x8, [x27, #0x8]
1007a2fa4:     	ldr	x8, [x8, #0x30]
1007a2fa8:     	mov	x0, x27
1007a2fac:     	blr	x8
1007a2fb0:     	mov	x0, x26
1007a2fb4:     	mov	x1, x22
1007a2fb8:     	ldr	x24, [sp, #0x78]
1007a2fbc:     	mov	x2, x24
1007a2fc0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007a2fc4:     	mov	x0, x24
1007a2fc8:     	ldr	x8, [x24]
1007a2fcc:     	subs	x8, x8, #0x1
1007a2fd0:     	str	x8, [x24]
1007a2fd4:     	ldr	x27, [sp, #0x70]
1007a2fd8:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a2fdc:     	ldr	x25, [x25, #0x388]
1007a2fe0:     	ldr	x22, [sp, #0xa8]
1007a2fe4:     	b.ne	0x1007a1de4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1264>
1007a2fe8:     	b	0x1007a1dcc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x124c>
1007a2fec:     	ldr	x9, [sp, #0xa8]
1007a2ff0:     	ldr	q0, [x9, #0x60]
1007a2ff4:     	stur	q0, [x29, #-0x100]
1007a2ff8:     	ldr	x8, [x9, #0x70]
1007a2ffc:     	stur	x8, [x29, #-0xf0]
1007a3000:     	stp	xzr, xzr, [x9, #0x68]
1007a3004:     	str	xzr, [x9, #0x60]
1007a3008:     	add	x0, sp, #0x170
1007a300c:     	bl	0x10079b590 <_RELEASE_ERROR_OCCURRED_STATE>
1007a3010:     	mov	w26, #0x7a              ; =122
1007a3014:     	b	0x1007a2afc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1f7c>
1007a3018:     	ldr	x9, [sp, #0xa8]
1007a301c:     	ldr	q0, [x9, #0x60]
1007a3020:     	stur	q0, [x29, #-0x100]
1007a3024:     	ldr	x8, [x9, #0x70]
1007a3028:     	stur	x8, [x29, #-0xf0]
1007a302c:     	stp	xzr, xzr, [x9, #0x68]
1007a3030:     	str	xzr, [x9, #0x60]
1007a3034:     	ldr	x8, [x20]
1007a3038:     	subs	x8, x8, #0x1
1007a303c:     	str	x8, [x20]
1007a3040:     	b.ne	0x1007a3054 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x24d4>
1007a3044:     	ldr	x8, [x20, #0x8]
1007a3048:     	ldr	x8, [x8, #0x30]
1007a304c:     	mov	x0, x20
1007a3050:     	blr	x8
1007a3054:     	mov	x20, #0x0               ; =0
1007a3058:     	b	0x1007a2a18 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1e98>
1007a305c:     	ldr	x9, [sp, #0xa8]
1007a3060:     	ldr	q0, [x9, #0x60]
1007a3064:     	stur	q0, [x29, #-0x100]
1007a3068:     	ldr	x8, [x9, #0x70]
1007a306c:     	stur	x8, [x29, #-0xf0]
1007a3070:     	stp	xzr, xzr, [x9, #0x68]
1007a3074:     	str	xzr, [x9, #0x60]
1007a3078:     	ldr	x8, [sp, #0x78]
1007a307c:     	ldr	x9, [x8]
1007a3080:     	subs	x9, x9, #0x1
1007a3084:     	str	x9, [x8]
1007a3088:     	b.ne	0x1007a309c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x251c>
1007a308c:     	ldr	x0, [sp, #0x78]
1007a3090:     	ldr	x8, [x0, #0x8]
1007a3094:     	ldr	x8, [x8, #0x30]
1007a3098:     	blr	x8
1007a309c:     	ldr	x8, [x26]
1007a30a0:     	subs	x8, x8, #0x1
1007a30a4:     	str	x8, [x26]
1007a30a8:     	b.ne	0x1007a30bc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x253c>
1007a30ac:     	ldr	x8, [x26, #0x8]
1007a30b0:     	ldr	x8, [x8, #0x30]
1007a30b4:     	mov	x0, x26
1007a30b8:     	blr	x8
1007a30bc:     	mov	w1, #0x87               ; =135
1007a30c0:     	ldp	x24, x9, [sp, #0x80]
1007a30c4:     	ldr	x27, [sp, #0x70]
1007a30c8:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a30cc:     	ldr	x25, [x25, #0x388]
1007a30d0:     	ldr	x22, [sp, #0xa8]
1007a30d4:     	b	0x1007a1970 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0xdf0>
1007a30d8:     	ldr	x8, [x20, #0x8]
1007a30dc:     	ldr	x8, [x8, #0x30]
1007a30e0:     	mov	x0, x20
1007a30e4:     	blr	x8
1007a30e8:     	ldr	x8, [x25]
1007a30ec:     	subs	x8, x8, #0x1
1007a30f0:     	str	x8, [x25]
1007a30f4:     	b.ne	0x1007a29e8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1e68>
1007a30f8:     	ldr	x8, [x25, #0x8]
1007a30fc:     	ldr	x8, [x8, #0x30]
1007a3100:     	mov	x0, x25
1007a3104:     	blr	x8
1007a3108:     	cmp	w22, #0x1
1007a310c:     	b.ne	0x1007a29f0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1e70>
1007a3110:     	mov	w8, #0x7d               ; =125
1007a3114:     	str	w8, [x23, #0x28]
1007a3118:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a311c:     	add	x8, x8, #0x648
1007a3120:     	ldr	x2, [x8]
1007a3124:     	ldr	x8, [x8, #0x70]
1007a3128:     	add	x3, x8, #0x18
1007a312c:     	ldr	x0, [sp, #0xa8]
1007a3130:     	mov	x1, x21
1007a3134:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1007a3138:     	cbz	x0, 0x1007a35f8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2a78>
1007a313c:     	mov	x26, x0
1007a3140:     	mov	w8, #0x7a               ; =122
1007a3144:     	str	w8, [x23, #0x28]
1007a3148:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a314c:     	ldr	x2, [x8, #0x428]
1007a3150:     	ldr	x0, [sp, #0xa8]
1007a3154:     	ldr	x1, [sp, #0x68]
1007a3158:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1007a315c:     	cbz	x0, 0x1007a3628 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2aa8>
1007a3160:     	ldr	x8, [x0]
1007a3164:     	subs	x8, x8, #0x1
1007a3168:     	str	x8, [x0]
1007a316c:     	b.eq	0x1007a3660 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2ae0>
1007a3170:     	ldr	x8, [x27]
1007a3174:     	subs	x8, x8, #0x1
1007a3178:     	str	x8, [x27]
1007a317c:     	b.eq	0x1007a367c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2afc>
1007a3180:     	ldr	x9, [sp, #0x78]
1007a3184:     	ldr	x8, [x9]
1007a3188:     	subs	x8, x8, #0x1
1007a318c:     	str	x8, [x9]
1007a3190:     	b.eq	0x1007a36a0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2b20>
1007a3194:     	ldr	x9, [sp, #0x68]
1007a3198:     	ldr	x8, [x9]
1007a319c:     	subs	x8, x8, #0x1
1007a31a0:     	str	x8, [x9]
1007a31a4:     	b.eq	0x1007a36c4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2b44>
1007a31a8:     	mov	x20, #0x0               ; =0
1007a31ac:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a31b0:     	ldr	x28, [x28, #0x388]
1007a31b4:     	ldr	x27, [sp, #0x70]
1007a31b8:     	ldr	x22, [sp, #0xa8]
1007a31bc:     	b	0x1007a1dec <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x126c>
1007a31c0:     	mov	w8, #0x7e               ; =126
1007a31c4:     	str	w8, [x23, #0x28]
1007a31c8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a31cc:     	ldr	x2, [x8, #0x3d0]
1007a31d0:     	ldr	x0, [sp, #0xa8]
1007a31d4:     	mov	x1, x21
1007a31d8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007a31dc:     	mov	x20, x0
1007a31e0:     	cbz	x0, 0x1007a3634 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2ab4>
1007a31e4:     	ldr	x0, [sp, #0xa8]
1007a31e8:     	mov	x1, x20
1007a31ec:     	bl	0x10256cb54 <_OS_PATH_ABSPATH>
1007a31f0:     	str	x0, [sp, #0x80]
1007a31f4:     	ldr	x8, [x20]
1007a31f8:     	subs	x8, x8, #0x1
1007a31fc:     	str	x8, [x20]
1007a3200:     	b.ne	0x1007a3214 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2694>
1007a3204:     	ldr	x8, [x20, #0x8]
1007a3208:     	ldr	x8, [x8, #0x30]
1007a320c:     	mov	x0, x20
1007a3210:     	blr	x8
1007a3214:     	ldr	x8, [sp, #0x80]
1007a3218:     	cbz	x8, 0x1007a3630 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2ab0>
1007a321c:     	ldr	x8, [x24]
1007a3220:     	subs	x8, x8, #0x1
1007a3224:     	str	x8, [x24]
1007a3228:     	b.ne	0x1007a323c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x26bc>
1007a322c:     	ldr	x8, [x24, #0x8]
1007a3230:     	ldr	x8, [x8, #0x30]
1007a3234:     	mov	x0, x24
1007a3238:     	blr	x8
1007a323c:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1007a3240:     	mov	x1, x0
1007a3244:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a3248:     	ldr	x2, [x8, #0x6c0]
1007a324c:     	ldr	x0, [sp, #0xa8]
1007a3250:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a3254:     	mov	x20, x0
1007a3258:     	cbz	x0, 0x1007a3754 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2bd4>
1007a325c:     	ldr	x0, [sp, #0xa8]
1007a3260:     	ldr	x1, [sp, #0x80]
1007a3264:     	bl	0x10256caac <_OS_PATH_DIRNAME>
1007a3268:     	cbz	x0, 0x1007a36d8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2b58>
1007a326c:     	mov	x24, x0
1007a3270:     	mov	w8, #0x7f               ; =127
1007a3274:     	str	w8, [x23, #0x28]
1007a3278:     	stur	x0, [x29, #-0x80]
1007a327c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a3280:     	add	x8, x8, #0x6c8
1007a3284:     	ldp	x9, x4, [x8]
1007a3288:     	sub	x2, x29, #0x80
1007a328c:     	add	x3, x9, #0x18
1007a3290:     	ldr	x0, [sp, #0xa8]
1007a3294:     	mov	x1, x20
1007a3298:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
1007a329c:     	mov	x22, x0
1007a32a0:     	ldr	x8, [x20]
1007a32a4:     	subs	x8, x8, #0x1
1007a32a8:     	str	x8, [x20]
1007a32ac:     	b.eq	0x1007a371c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2b9c>
1007a32b0:     	ldr	x8, [x24]
1007a32b4:     	subs	x8, x8, #0x1
1007a32b8:     	str	x8, [x24]
1007a32bc:     	b.eq	0x1007a373c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2bbc>
1007a32c0:     	cbz	x22, 0x1007a3750 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2bd0>
1007a32c4:     	ldr	x8, [x22]
1007a32c8:     	subs	x8, x8, #0x1
1007a32cc:     	str	x8, [x22]
1007a32d0:     	b.ne	0x1007a32e4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2764>
1007a32d4:     	ldr	x8, [x22, #0x8]
1007a32d8:     	ldr	x8, [x8, #0x30]
1007a32dc:     	mov	x0, x22
1007a32e0:     	blr	x8
1007a32e4:     	bl	0x1007a3ee8 <_module_var_accessor_backend$services$canvas_shortcuts_route_service$tempfile>
1007a32e8:     	cbz	x0, 0x1007a3ec0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3340>
1007a32ec:     	mov	x1, x0
1007a32f0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a32f4:     	ldr	x2, [x8, #0x6e0]
1007a32f8:     	ldr	x0, [sp, #0xa8]
1007a32fc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a3300:     	cbz	x0, 0x1007a37f4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2c74>
1007a3304:     	mov	x20, x0
1007a3308:     	ldr	x0, [sp, #0xa8]
1007a330c:     	ldr	x1, [sp, #0x80]
1007a3310:     	bl	0x10256caac <_OS_PATH_DIRNAME>
1007a3314:     	cbz	x0, 0x1007a3780 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2c00>
1007a3318:     	mov	x24, x0
1007a331c:     	mov	w8, #0x80               ; =128
1007a3320:     	str	w8, [x23, #0x28]
1007a3324:     	stp	x0, x26, [x29, #-0x80]
1007a3328:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a332c:     	ldr	x3, [x8, #0x6e8]
1007a3330:     	sub	x2, x29, #0x80
1007a3334:     	ldr	x0, [sp, #0xa8]
1007a3338:     	mov	x1, x20
1007a333c:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
1007a3340:     	mov	x25, x0
1007a3344:     	ldr	x8, [x20]
1007a3348:     	subs	x8, x8, #0x1
1007a334c:     	str	x8, [x20]
1007a3350:     	b.eq	0x1007a37c0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2c40>
1007a3354:     	ldr	x8, [x24]
1007a3358:     	subs	x8, x8, #0x1
1007a335c:     	str	x8, [x24]
1007a3360:     	b.eq	0x1007a37e0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2c60>
1007a3364:     	cbz	x25, 0x1007a37f4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2c74>
1007a3368:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007a336c:     	add	x8, x8, #0xf78
1007a3370:     	ldr	x2, [x8, #0xb0]
1007a3374:     	ldr	x0, [sp, #0xa8]
1007a3378:     	mov	x1, x25
1007a337c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1007a3380:     	mov	x24, x0
1007a3384:     	cbz	x0, 0x1007a3854 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2cd4>
1007a3388:     	mov	w8, #0x80               ; =128
1007a338c:     	str	w8, [x23, #0x28]
1007a3390:     	ldr	x0, [sp, #0xa8]
1007a3394:     	mov	x1, x24
1007a3398:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007a339c:     	mov	x20, x0
1007a33a0:     	ldr	x8, [x24]
1007a33a4:     	subs	x8, x8, #0x1
1007a33a8:     	str	x8, [x24]
1007a33ac:     	b.ne	0x1007a33c0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2840>
1007a33b0:     	ldr	x8, [x24, #0x8]
1007a33b4:     	ldr	x8, [x8, #0x30]
1007a33b8:     	mov	x0, x24
1007a33bc:     	blr	x8
1007a33c0:     	cbz	x20, 0x1007a3848 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2cc8>
1007a33c4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007a33c8:     	add	x8, x8, #0xf78
1007a33cc:     	ldr	x2, [x8, #0xb8]
1007a33d0:     	ldr	x0, [sp, #0xa8]
1007a33d4:     	mov	x1, x25
1007a33d8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1007a33dc:     	str	x0, [sp, #0x60]
1007a33e0:     	cbz	x0, 0x1007a3848 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2cc8>
1007a33e4:     	mov	x1, x20
1007a33e8:     	ldr	x8, [x20]
1007a33ec:     	add	x8, x8, #0x1
1007a33f0:     	str	x8, [x20]
1007a33f4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007a33f8:     	add	x8, x8, #0xf78
1007a33fc:     	ldr	x2, [x8, #0x168]
1007a3400:     	ldr	x0, [sp, #0xa8]
1007a3404:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a3408:     	cbz	x0, 0x1007a3898 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2d18>
1007a340c:     	mov	x28, x0
1007a3410:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a3414:     	ldr	x9, [x9, #0x388]
1007a3418:     	ldr	x8, [x9]
1007a341c:     	subs	x8, x8, #0x1
1007a3420:     	str	x8, [x9]
1007a3424:     	b.ne	0x1007a343c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x28bc>
1007a3428:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a342c:     	ldr	x0, [x0, #0x388]
1007a3430:     	ldr	x8, [x0, #0x8]
1007a3434:     	ldr	x8, [x8, #0x30]
1007a3438:     	blr	x8
1007a343c:     	mov	w8, #0x82               ; =130
1007a3440:     	str	w8, [x23, #0x28]
1007a3444:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a3448:     	ldr	x2, [x8, #0x6f0]
1007a344c:     	ldr	x0, [sp, #0xa8]
1007a3450:     	mov	x1, x20
1007a3454:     	ldr	x3, [sp, #0x88]
1007a3458:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007a345c:     	cbz	x0, 0x1007a38c4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2d44>
1007a3460:     	ldr	x8, [x0]
1007a3464:     	subs	x8, x8, #0x1
1007a3468:     	str	x8, [x0]
1007a346c:     	b.ne	0x1007a347c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x28fc>
1007a3470:     	ldr	x8, [x0, #0x8]
1007a3474:     	ldr	x8, [x8, #0x30]
1007a3478:     	blr	x8
1007a347c:     	mov	w8, #0x83               ; =131
1007a3480:     	str	w8, [x23, #0x28]
1007a3484:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a3488:     	ldr	x2, [x8, #0x6f8]
1007a348c:     	ldr	x0, [sp, #0xa8]
1007a3490:     	mov	x1, x20
1007a3494:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007a3498:     	cbz	x0, 0x1007a3914 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2d94>
1007a349c:     	ldr	x8, [x0]
1007a34a0:     	subs	x8, x8, #0x1
1007a34a4:     	str	x8, [x0]
1007a34a8:     	b.ne	0x1007a34b8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2938>
1007a34ac:     	ldr	x8, [x0, #0x8]
1007a34b0:     	ldr	x8, [x8, #0x30]
1007a34b4:     	blr	x8
1007a34b8:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1007a34bc:     	mov	x1, x0
1007a34c0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a34c4:     	ldr	x2, [x8, #0x700]
1007a34c8:     	ldr	x0, [sp, #0xa8]
1007a34cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a34d0:     	cbz	x0, 0x1007a39ac <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2e2c>
1007a34d4:     	mov	x26, x0
1007a34d8:     	mov	w22, #0x84              ; =132
1007a34dc:     	str	w22, [x23, #0x28]
1007a34e0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a34e4:     	ldr	x2, [x8, #0x708]
1007a34e8:     	ldr	x0, [sp, #0xa8]
1007a34ec:     	mov	x1, x20
1007a34f0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007a34f4:     	cbz	x0, 0x1007a3938 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2db8>
1007a34f8:     	mov	x24, x0
1007a34fc:     	str	w22, [x23, #0x28]
1007a3500:     	ldr	x0, [sp, #0xa8]
1007a3504:     	mov	x1, x26
1007a3508:     	mov	x2, x24
1007a350c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007a3510:     	mov	x22, x0
1007a3514:     	ldr	x8, [x26]
1007a3518:     	subs	x8, x8, #0x1
1007a351c:     	str	x8, [x26]
1007a3520:     	b.eq	0x1007a3978 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2df8>
1007a3524:     	ldr	x8, [x24]
1007a3528:     	subs	x8, x8, #0x1
1007a352c:     	str	x8, [x24]
1007a3530:     	b.eq	0x1007a3998 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2e18>
1007a3534:     	cbz	x22, 0x1007a39ac <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2e2c>
1007a3538:     	ldr	x8, [x22]
1007a353c:     	subs	x8, x8, #0x1
1007a3540:     	str	x8, [x22]
1007a3544:     	b.ne	0x1007a3558 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x29d8>
1007a3548:     	ldr	x8, [x22, #0x8]
1007a354c:     	ldr	x8, [x8, #0x30]
1007a3550:     	mov	x0, x22
1007a3554:     	blr	x8
1007a3558:     	mov	w8, #0x80               ; =128
1007a355c:     	str	w8, [x23, #0x28]
1007a3560:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a3564:     	ldr	x2, [x8, #0x428]
1007a3568:     	ldr	x0, [sp, #0xa8]
1007a356c:     	ldr	x1, [sp, #0x60]
1007a3570:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1007a3574:     	cbnz	x0, 0x1007a3ca8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3128>
1007a3578:     	ldr	x9, [sp, #0xa8]
1007a357c:     	ldr	q0, [x9, #0x60]
1007a3580:     	stur	q0, [x29, #-0x100]
1007a3584:     	ldr	x8, [x9, #0x70]
1007a3588:     	stur	x8, [x29, #-0xf0]
1007a358c:     	stp	xzr, xzr, [x9, #0x68]
1007a3590:     	str	xzr, [x9, #0x60]
1007a3594:     	mov	w22, #0x80              ; =128
1007a3598:     	b	0x1007a3bc4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3044>
1007a359c:     	ldr	x8, [x27, #0x8]
1007a35a0:     	ldr	x8, [x8, #0x30]
1007a35a4:     	mov	x0, x27
1007a35a8:     	blr	x8
1007a35ac:     	ldr	x9, [sp, #0x78]
1007a35b0:     	ldr	x8, [x9]
1007a35b4:     	subs	x8, x8, #0x1
1007a35b8:     	str	x8, [x9]
1007a35bc:     	b.ne	0x1007a2eb0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2330>
1007a35c0:     	ldr	x0, [sp, #0x78]
1007a35c4:     	ldr	x8, [x0, #0x8]
1007a35c8:     	ldr	x8, [x8, #0x30]
1007a35cc:     	blr	x8
1007a35d0:     	ldr	x9, [sp, #0x68]
1007a35d4:     	ldr	x8, [x9]
1007a35d8:     	subs	x8, x8, #0x1
1007a35dc:     	str	x8, [x9]
1007a35e0:     	b.ne	0x1007a2ec4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2344>
1007a35e4:     	ldr	x0, [sp, #0x68]
1007a35e8:     	ldr	x8, [x0, #0x8]
1007a35ec:     	ldr	x8, [x8, #0x30]
1007a35f0:     	blr	x8
1007a35f4:     	b	0x1007a2ec4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2344>
1007a35f8:     	mov	x20, #0x0               ; =0
1007a35fc:     	ldr	x9, [sp, #0xa8]
1007a3600:     	ldr	q0, [x9, #0x60]
1007a3604:     	stur	q0, [x29, #-0x100]
1007a3608:     	ldr	x8, [x9, #0x70]
1007a360c:     	stur	x8, [x29, #-0xf0]
1007a3610:     	stp	xzr, xzr, [x9, #0x68]
1007a3614:     	str	xzr, [x9, #0x60]
1007a3618:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a361c:     	ldr	x28, [x28, #0x388]
1007a3620:     	mov	w22, #0x7d              ; =125
1007a3624:     	b	0x1007a2be8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2068>
1007a3628:     	mov	x20, #0x0               ; =0
1007a362c:     	b	0x1007a2ad0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x1f50>
1007a3630:     	mov	x20, #0x0               ; =0
1007a3634:     	ldr	x9, [sp, #0xa8]
1007a3638:     	ldr	q0, [x9, #0x60]
1007a363c:     	stur	q0, [x29, #-0x100]
1007a3640:     	ldr	x8, [x9, #0x70]
1007a3644:     	stur	x8, [x29, #-0xf0]
1007a3648:     	stp	xzr, xzr, [x9, #0x68]
1007a364c:     	str	xzr, [x9, #0x60]
1007a3650:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a3654:     	ldr	x28, [x28, #0x388]
1007a3658:     	mov	w22, #0x7e              ; =126
1007a365c:     	b	0x1007a2be8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2068>
1007a3660:     	ldr	x8, [x0, #0x8]
1007a3664:     	ldr	x8, [x8, #0x30]
1007a3668:     	blr	x8
1007a366c:     	ldr	x8, [x27]
1007a3670:     	subs	x8, x8, #0x1
1007a3674:     	str	x8, [x27]
1007a3678:     	b.ne	0x1007a3180 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2600>
1007a367c:     	ldr	x8, [x27, #0x8]
1007a3680:     	ldr	x8, [x8, #0x30]
1007a3684:     	mov	x0, x27
1007a3688:     	blr	x8
1007a368c:     	ldr	x9, [sp, #0x78]
1007a3690:     	ldr	x8, [x9]
1007a3694:     	subs	x8, x8, #0x1
1007a3698:     	str	x8, [x9]
1007a369c:     	b.ne	0x1007a3194 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2614>
1007a36a0:     	ldr	x0, [sp, #0x78]
1007a36a4:     	ldr	x8, [x0, #0x8]
1007a36a8:     	ldr	x8, [x8, #0x30]
1007a36ac:     	blr	x8
1007a36b0:     	ldr	x9, [sp, #0x68]
1007a36b4:     	ldr	x8, [x9]
1007a36b8:     	subs	x8, x8, #0x1
1007a36bc:     	str	x8, [x9]
1007a36c0:     	b.ne	0x1007a31a8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2628>
1007a36c4:     	ldr	x0, [sp, #0x68]
1007a36c8:     	ldr	x8, [x0, #0x8]
1007a36cc:     	ldr	x8, [x8, #0x30]
1007a36d0:     	blr	x8
1007a36d4:     	b	0x1007a31a8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2628>
1007a36d8:     	ldr	x9, [sp, #0xa8]
1007a36dc:     	ldr	q0, [x9, #0x60]
1007a36e0:     	stur	q0, [x29, #-0x100]
1007a36e4:     	ldr	x8, [x9, #0x70]
1007a36e8:     	stur	x8, [x29, #-0xf0]
1007a36ec:     	stp	xzr, xzr, [x9, #0x68]
1007a36f0:     	str	xzr, [x9, #0x60]
1007a36f4:     	ldr	x8, [x20]
1007a36f8:     	subs	x8, x8, #0x1
1007a36fc:     	str	x8, [x20]
1007a3700:     	b.ne	0x1007a3714 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2b94>
1007a3704:     	ldr	x8, [x20, #0x8]
1007a3708:     	ldr	x8, [x8, #0x30]
1007a370c:     	mov	x0, x20
1007a3710:     	blr	x8
1007a3714:     	mov	x20, #0x0               ; =0
1007a3718:     	b	0x1007a3770 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2bf0>
1007a371c:     	ldr	x8, [x20, #0x8]
1007a3720:     	ldr	x8, [x8, #0x30]
1007a3724:     	mov	x0, x20
1007a3728:     	blr	x8
1007a372c:     	ldr	x8, [x24]
1007a3730:     	subs	x8, x8, #0x1
1007a3734:     	str	x8, [x24]
1007a3738:     	b.ne	0x1007a32c0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2740>
1007a373c:     	ldr	x8, [x24, #0x8]
1007a3740:     	ldr	x8, [x8, #0x30]
1007a3744:     	mov	x0, x24
1007a3748:     	blr	x8
1007a374c:     	cbnz	x22, 0x1007a32c4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2744>
1007a3750:     	mov	x20, #0x0               ; =0
1007a3754:     	ldr	x9, [sp, #0xa8]
1007a3758:     	ldr	q0, [x9, #0x60]
1007a375c:     	stur	q0, [x29, #-0x100]
1007a3760:     	ldr	x8, [x9, #0x70]
1007a3764:     	stur	x8, [x29, #-0xf0]
1007a3768:     	stp	xzr, xzr, [x9, #0x68]
1007a376c:     	str	xzr, [x9, #0x60]
1007a3770:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a3774:     	ldr	x28, [x28, #0x388]
1007a3778:     	mov	w22, #0x7f              ; =127
1007a377c:     	b	0x1007a2bec <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x206c>
1007a3780:     	ldr	x9, [sp, #0xa8]
1007a3784:     	ldr	q0, [x9, #0x60]
1007a3788:     	stur	q0, [x29, #-0x100]
1007a378c:     	ldr	x8, [x9, #0x70]
1007a3790:     	stur	x8, [x29, #-0xf0]
1007a3794:     	stp	xzr, xzr, [x9, #0x68]
1007a3798:     	str	xzr, [x9, #0x60]
1007a379c:     	ldr	x8, [x20]
1007a37a0:     	subs	x8, x8, #0x1
1007a37a4:     	str	x8, [x20]
1007a37a8:     	b.ne	0x1007a3810 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2c90>
1007a37ac:     	ldr	x8, [x20, #0x8]
1007a37b0:     	ldr	x8, [x8, #0x30]
1007a37b4:     	mov	x0, x20
1007a37b8:     	blr	x8
1007a37bc:     	b	0x1007a3810 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2c90>
1007a37c0:     	ldr	x8, [x20, #0x8]
1007a37c4:     	ldr	x8, [x8, #0x30]
1007a37c8:     	mov	x0, x20
1007a37cc:     	blr	x8
1007a37d0:     	ldr	x8, [x24]
1007a37d4:     	subs	x8, x8, #0x1
1007a37d8:     	str	x8, [x24]
1007a37dc:     	b.ne	0x1007a3364 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x27e4>
1007a37e0:     	ldr	x8, [x24, #0x8]
1007a37e4:     	ldr	x8, [x8, #0x30]
1007a37e8:     	mov	x0, x24
1007a37ec:     	blr	x8
1007a37f0:     	cbnz	x25, 0x1007a3368 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x27e8>
1007a37f4:     	ldr	x9, [sp, #0xa8]
1007a37f8:     	ldr	q0, [x9, #0x60]
1007a37fc:     	stur	q0, [x29, #-0x100]
1007a3800:     	ldr	x8, [x9, #0x70]
1007a3804:     	stur	x8, [x29, #-0xf0]
1007a3808:     	stp	xzr, xzr, [x9, #0x68]
1007a380c:     	str	xzr, [x9, #0x60]
1007a3810:     	mov	x24, #0x0               ; =0
1007a3814:     	ldur	q0, [x29, #-0x100]
1007a3818:     	str	q0, [sp, #0x1b0]
1007a381c:     	ldur	x8, [x29, #-0xf0]
1007a3820:     	str	x8, [sp, #0x1c0]
1007a3824:     	mov	w22, #0x80              ; =128
1007a3828:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a382c:     	ldr	x28, [x28, #0x388]
1007a3830:     	ldr	q0, [sp, #0x1b0]
1007a3834:     	stur	q0, [x29, #-0x100]
1007a3838:     	ldr	x8, [sp, #0x1c0]
1007a383c:     	stur	x8, [x29, #-0xf0]
1007a3840:     	mov	x20, x24
1007a3844:     	b	0x1007a2bec <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x206c>
1007a3848:     	str	xzr, [sp, #0x60]
1007a384c:     	mov	x24, #0x0               ; =0
1007a3850:     	b	0x1007a385c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2cdc>
1007a3854:     	str	xzr, [sp, #0x60]
1007a3858:     	mov	x20, #0x0               ; =0
1007a385c:     	ldr	x9, [sp, #0xa8]
1007a3860:     	ldr	q0, [x9, #0x60]
1007a3864:     	stur	q0, [x29, #-0x100]
1007a3868:     	ldr	x8, [x9, #0x70]
1007a386c:     	stur	x8, [x29, #-0xf0]
1007a3870:     	stp	xzr, xzr, [x9, #0x68]
1007a3874:     	str	xzr, [x9, #0x60]
1007a3878:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a387c:     	ldr	x28, [x28, #0x388]
1007a3880:     	mov	w22, #0x80              ; =128
1007a3884:     	b	0x1007a3bc8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3048>
1007a3888:     	mov	w26, #0x7a              ; =122
1007a388c:     	ldur	x8, [x29, #-0xf0]
1007a3890:     	cbnz	x8, 0x1007a2d70 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x21f0>
1007a3894:     	b	0x1007a2d84 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2204>
1007a3898:     	ldr	x9, [sp, #0xa8]
1007a389c:     	ldr	q0, [x9, #0x60]
1007a38a0:     	stur	q0, [x29, #-0x100]
1007a38a4:     	ldr	x8, [x9, #0x70]
1007a38a8:     	stur	x8, [x29, #-0xf0]
1007a38ac:     	stp	xzr, xzr, [x9, #0x68]
1007a38b0:     	str	xzr, [x9, #0x60]
1007a38b4:     	mov	w1, #0x81               ; =129
1007a38b8:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a38bc:     	ldr	x28, [x28, #0x388]
1007a38c0:     	b	0x1007a39cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2e4c>
1007a38c4:     	ldr	x9, [sp, #0xa8]
1007a38c8:     	ldr	q0, [x9, #0x60]
1007a38cc:     	stur	q0, [x29, #-0x100]
1007a38d0:     	ldr	x8, [x9, #0x70]
1007a38d4:     	stur	x8, [x29, #-0xf0]
1007a38d8:     	stp	xzr, xzr, [x9, #0x68]
1007a38dc:     	str	xzr, [x9, #0x60]
1007a38e0:     	mov	w1, #0x82               ; =130
1007a38e4:     	b	0x1007a39cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2e4c>
1007a38e8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a38ec:     	ldr	x2, [x8, #0x478]
1007a38f0:     	sub	x1, x29, #0x100
1007a38f4:     	ldr	x0, [sp, #0xa8]
1007a38f8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007a38fc:     	ldr	x8, [sp, #0x78]
1007a3900:     	ldr	x9, [x8]
1007a3904:     	subs	x9, x9, #0x1
1007a3908:     	str	x9, [x8]
1007a390c:     	b.ne	0x1007a309c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x251c>
1007a3910:     	b	0x1007a308c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x250c>
1007a3914:     	ldr	x9, [sp, #0xa8]
1007a3918:     	ldr	q0, [x9, #0x60]
1007a391c:     	stur	q0, [x29, #-0x100]
1007a3920:     	ldr	x8, [x9, #0x70]
1007a3924:     	stur	x8, [x29, #-0xf0]
1007a3928:     	stp	xzr, xzr, [x9, #0x68]
1007a392c:     	str	xzr, [x9, #0x60]
1007a3930:     	mov	w1, #0x83               ; =131
1007a3934:     	b	0x1007a39cc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2e4c>
1007a3938:     	ldr	x9, [sp, #0xa8]
1007a393c:     	ldr	q0, [x9, #0x60]
1007a3940:     	stur	q0, [x29, #-0x100]
1007a3944:     	ldr	x8, [x9, #0x70]
1007a3948:     	stur	x8, [x29, #-0xf0]
1007a394c:     	stp	xzr, xzr, [x9, #0x68]
1007a3950:     	str	xzr, [x9, #0x60]
1007a3954:     	ldr	x8, [x26]
1007a3958:     	subs	x8, x8, #0x1
1007a395c:     	str	x8, [x26]
1007a3960:     	b.ne	0x1007a39c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2e48>
1007a3964:     	ldr	x8, [x26, #0x8]
1007a3968:     	ldr	x8, [x8, #0x30]
1007a396c:     	mov	x0, x26
1007a3970:     	blr	x8
1007a3974:     	b	0x1007a39c8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2e48>
1007a3978:     	ldr	x8, [x26, #0x8]
1007a397c:     	ldr	x8, [x8, #0x30]
1007a3980:     	mov	x0, x26
1007a3984:     	blr	x8
1007a3988:     	ldr	x8, [x24]
1007a398c:     	subs	x8, x8, #0x1
1007a3990:     	str	x8, [x24]
1007a3994:     	b.ne	0x1007a3534 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x29b4>
1007a3998:     	ldr	x8, [x24, #0x8]
1007a399c:     	ldr	x8, [x8, #0x30]
1007a39a0:     	mov	x0, x24
1007a39a4:     	blr	x8
1007a39a8:     	cbnz	x22, 0x1007a3538 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x29b8>
1007a39ac:     	ldr	x9, [sp, #0xa8]
1007a39b0:     	ldr	q0, [x9, #0x60]
1007a39b4:     	stur	q0, [x29, #-0x100]
1007a39b8:     	ldr	x8, [x9, #0x70]
1007a39bc:     	stur	x8, [x29, #-0xf0]
1007a39c0:     	stp	xzr, xzr, [x9, #0x68]
1007a39c4:     	str	xzr, [x9, #0x60]
1007a39c8:     	mov	w1, #0x84               ; =132
1007a39cc:     	ldur	q0, [x29, #-0x100]
1007a39d0:     	stur	q0, [x29, #-0x80]
1007a39d4:     	ldur	x8, [x29, #-0xf0]
1007a39d8:     	stur	x8, [x29, #-0x70]
1007a39dc:     	stp	xzr, xzr, [x29, #-0xf8]
1007a39e0:     	stur	xzr, [x29, #-0x100]
1007a39e4:     	ldr	x8, [sp, #0xa8]
1007a39e8:     	ldr	x8, [x8, #0x140]
1007a39ec:     	str	x8, [sp, #0x58]
1007a39f0:     	cbz	x8, 0x1007a3a04 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2e84>
1007a39f4:     	ldr	x9, [sp, #0x58]
1007a39f8:     	ldr	x8, [x9]
1007a39fc:     	add	x8, x8, #0x1
1007a3a00:     	str	x8, [x9]
1007a3a04:     	ldur	x24, [x29, #-0x70]
1007a3a08:     	mov	x0, x23
1007a3a0c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a3a10:     	mov	x26, x0
1007a3a14:     	cbz	x24, 0x1007a3a28 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2ea8>
1007a3a18:     	str	x24, [x26, #0x10]
1007a3a1c:     	ldr	x8, [x24]
1007a3a20:     	add	x8, x8, #0x1
1007a3a24:     	str	x8, [x24]
1007a3a28:     	ldur	x0, [x29, #-0x70]
1007a3a2c:     	cbz	x0, 0x1007a3a4c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2ecc>
1007a3a30:     	ldr	x8, [x0]
1007a3a34:     	subs	x8, x8, #0x1
1007a3a38:     	str	x8, [x0]
1007a3a3c:     	b.ne	0x1007a3a4c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2ecc>
1007a3a40:     	ldr	x8, [x0, #0x8]
1007a3a44:     	ldr	x8, [x8, #0x30]
1007a3a48:     	blr	x8
1007a3a4c:     	stur	x26, [x29, #-0x70]
1007a3a50:     	sub	x1, x29, #0x80
1007a3a54:     	ldr	x22, [sp, #0xa8]
1007a3a58:     	mov	x0, x22
1007a3a5c:     	bl	0x10079b32c <_PUBLISH_CURRENT_EXCEPTION>
1007a3a60:     	ldr	x8, [x22, #0x140]
1007a3a64:     	ldr	x1, [x8, #0x8]
1007a3a68:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a3a6c:     	ldr	x8, [x8, #0xc0]
1007a3a70:     	ldr	x2, [x8]
1007a3a74:     	mov	x0, x22
1007a3a78:     	bl	0x10079b46c <_EXCEPTION_MATCH_BOOL>
1007a3a7c:     	mov	x24, x0
1007a3a80:     	cbz	w0, 0x1007a3b20 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2fa0>
1007a3a84:     	ldr	x0, [sp, #0xa8]
1007a3a88:     	ldr	x8, [x0, #0x140]
1007a3a8c:     	ldr	x9, [x8, #0x8]
1007a3a90:     	ldr	x10, [x8, #0x28]
1007a3a94:     	cmp	x10, #0x0
1007a3a98:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a3a9c:     	ldr	x11, [x11, #0x388]
1007a3aa0:     	csel	x10, x11, x10, eq
1007a3aa4:     	mov	w11, #0x80              ; =128
1007a3aa8:     	str	w11, [x23, #0x28]
1007a3aac:     	stp	x9, x8, [x29, #-0xa0]
1007a3ab0:     	stur	x10, [x29, #-0x90]
1007a3ab4:     	sub	x2, x29, #0xa0
1007a3ab8:     	ldr	x1, [sp, #0x60]
1007a3abc:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1007a3ac0:     	cbz	x0, 0x1007a3afc <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2f7c>
1007a3ac4:     	mov	x26, x0
1007a3ac8:     	bl	0x10079b26c <_CHECK_IF_TRUE>
1007a3acc:     	mov	x22, x0
1007a3ad0:     	ldr	x8, [x26]
1007a3ad4:     	subs	x8, x8, #0x1
1007a3ad8:     	str	x8, [x26]
1007a3adc:     	b.ne	0x1007a3af0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2f70>
1007a3ae0:     	ldr	x8, [x26, #0x8]
1007a3ae4:     	ldr	x8, [x8, #0x30]
1007a3ae8:     	mov	x0, x26
1007a3aec:     	blr	x8
1007a3af0:     	cbz	w22, 0x1007a3b20 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2fa0>
1007a3af4:     	cmn	w22, #0x1
1007a3af8:     	b.ne	0x1007a3c94 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3114>
1007a3afc:     	ldr	x9, [sp, #0xa8]
1007a3b00:     	ldr	q0, [x9, #0x60]
1007a3b04:     	stur	q0, [x29, #-0x100]
1007a3b08:     	ldr	x8, [x9, #0x70]
1007a3b0c:     	stur	x8, [x29, #-0xf0]
1007a3b10:     	stp	xzr, xzr, [x9, #0x68]
1007a3b14:     	str	xzr, [x9, #0x60]
1007a3b18:     	mov	w22, #0x80              ; =128
1007a3b1c:     	b	0x1007a3b50 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2fd0>
1007a3b20:     	sub	x1, x29, #0x100
1007a3b24:     	ldr	x0, [sp, #0xa8]
1007a3b28:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007a3b2c:     	tbz	w0, #0x0, 0x1007a3ed8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3358>
1007a3b30:     	mov	w22, #0x0               ; =0
1007a3b34:     	ldur	x8, [x29, #-0xf0]
1007a3b38:     	cbz	x8, 0x1007a3b50 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2fd0>
1007a3b3c:     	ldr	x9, [x8, #0x18]
1007a3b40:     	cmp	x9, x23
1007a3b44:     	b.ne	0x1007a3b50 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2fd0>
1007a3b48:     	ldr	w8, [x8, #0x24]
1007a3b4c:     	str	w8, [x23, #0x28]
1007a3b50:     	ldur	q0, [x29, #-0x100]
1007a3b54:     	stur	q0, [x29, #-0xa0]
1007a3b58:     	ldur	x8, [x29, #-0xf0]
1007a3b5c:     	stur	x8, [x29, #-0x90]
1007a3b60:     	stp	xzr, xzr, [x29, #-0xf8]
1007a3b64:     	stur	xzr, [x29, #-0x100]
1007a3b68:     	ldr	x8, [sp, #0xa8]
1007a3b6c:     	ldr	x0, [x8, #0x140]
1007a3b70:     	ldr	x9, [sp, #0x58]
1007a3b74:     	str	x9, [x8, #0x140]
1007a3b78:     	cbz	x0, 0x1007a3b98 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3018>
1007a3b7c:     	ldr	x8, [x0]
1007a3b80:     	subs	x8, x8, #0x1
1007a3b84:     	str	x8, [x0]
1007a3b88:     	b.ne	0x1007a3b98 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3018>
1007a3b8c:     	ldr	x8, [x0, #0x8]
1007a3b90:     	ldr	x8, [x8, #0x30]
1007a3b94:     	blr	x8
1007a3b98:     	ldur	q0, [x29, #-0xa0]
1007a3b9c:     	str	q0, [sp, #0x1d0]
1007a3ba0:     	ldur	x8, [x29, #-0x90]
1007a3ba4:     	str	x8, [sp, #0x1e0]
1007a3ba8:     	stp	xzr, xzr, [x29, #-0xf8]
1007a3bac:     	stur	xzr, [x29, #-0x100]
1007a3bb0:     	cbz	w24, 0x1007a3c54 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x30d4>
1007a3bb4:     	ldur	q0, [x29, #-0xa0]
1007a3bb8:     	stur	q0, [x29, #-0x100]
1007a3bbc:     	ldur	x8, [x29, #-0x90]
1007a3bc0:     	stur	x8, [x29, #-0xf0]
1007a3bc4:     	mov	x24, x20
1007a3bc8:     	ldur	q0, [x29, #-0x100]
1007a3bcc:     	str	q0, [sp, #0x1b0]
1007a3bd0:     	ldur	x8, [x29, #-0xf0]
1007a3bd4:     	str	x8, [sp, #0x1c0]
1007a3bd8:     	stp	xzr, xzr, [x29, #-0xf8]
1007a3bdc:     	stur	xzr, [x29, #-0x100]
1007a3be0:     	ldr	x8, [x25]
1007a3be4:     	subs	x8, x8, #0x1
1007a3be8:     	str	x8, [x25]
1007a3bec:     	b.ne	0x1007a3c00 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3080>
1007a3bf0:     	ldr	x8, [x25, #0x8]
1007a3bf4:     	ldr	x8, [x8, #0x30]
1007a3bf8:     	mov	x0, x25
1007a3bfc:     	blr	x8
1007a3c00:     	cbz	x20, 0x1007a3c24 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x30a4>
1007a3c04:     	ldr	x8, [x20]
1007a3c08:     	subs	x8, x8, #0x1
1007a3c0c:     	str	x8, [x20]
1007a3c10:     	b.ne	0x1007a3c24 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x30a4>
1007a3c14:     	ldr	x8, [x20, #0x8]
1007a3c18:     	ldr	x8, [x8, #0x30]
1007a3c1c:     	mov	x0, x20
1007a3c20:     	blr	x8
1007a3c24:     	ldr	x8, [sp, #0x60]
1007a3c28:     	cbz	x8, 0x1007a3830 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2cb0>
1007a3c2c:     	ldr	x9, [sp, #0x60]
1007a3c30:     	ldr	x8, [x9]
1007a3c34:     	subs	x8, x8, #0x1
1007a3c38:     	str	x8, [x9]
1007a3c3c:     	b.ne	0x1007a3830 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2cb0>
1007a3c40:     	ldr	x0, [sp, #0x60]
1007a3c44:     	ldr	x8, [x0, #0x8]
1007a3c48:     	ldr	x8, [x8, #0x30]
1007a3c4c:     	blr	x8
1007a3c50:     	b	0x1007a3830 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2cb0>
1007a3c54:     	mov	w8, #0x80               ; =128
1007a3c58:     	str	w8, [x23, #0x28]
1007a3c5c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a3c60:     	ldr	x2, [x8, #0x428]
1007a3c64:     	ldr	x0, [sp, #0xa8]
1007a3c68:     	ldr	x1, [sp, #0x60]
1007a3c6c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1007a3c70:     	cbz	x0, 0x1007a3df0 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3270>
1007a3c74:     	ldr	x8, [x0]
1007a3c78:     	subs	x8, x8, #0x1
1007a3c7c:     	str	x8, [x0]
1007a3c80:     	b.ne	0x1007a3bb4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3034>
1007a3c84:     	ldr	x8, [x0, #0x8]
1007a3c88:     	ldr	x8, [x8, #0x30]
1007a3c8c:     	blr	x8
1007a3c90:     	b	0x1007a3bb4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3034>
1007a3c94:     	ldr	x8, [sp, #0xa8]
1007a3c98:     	ldr	x0, [x8, #0x140]
1007a3c9c:     	ldr	x9, [sp, #0x58]
1007a3ca0:     	str	x9, [x8, #0x140]
1007a3ca4:     	cbz	x0, 0x1007a3cc4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3144>
1007a3ca8:     	ldr	x8, [x0]
1007a3cac:     	subs	x8, x8, #0x1
1007a3cb0:     	str	x8, [x0]
1007a3cb4:     	b.ne	0x1007a3cc4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3144>
1007a3cb8:     	ldr	x8, [x0, #0x8]
1007a3cbc:     	ldr	x8, [x8, #0x30]
1007a3cc0:     	blr	x8
1007a3cc4:     	ldr	x8, [x25]
1007a3cc8:     	subs	x8, x8, #0x1
1007a3ccc:     	str	x8, [x25]
1007a3cd0:     	b.eq	0x1007a3e40 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x32c0>
1007a3cd4:     	ldr	x8, [x20]
1007a3cd8:     	subs	x8, x8, #0x1
1007a3cdc:     	str	x8, [x20]
1007a3ce0:     	b.eq	0x1007a3e60 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x32e0>
1007a3ce4:     	ldr	x9, [sp, #0x60]
1007a3ce8:     	ldr	x8, [x9]
1007a3cec:     	subs	x8, x8, #0x1
1007a3cf0:     	str	x8, [x9]
1007a3cf4:     	b.eq	0x1007a3e84 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3304>
1007a3cf8:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1007a3cfc:     	mov	x1, x0
1007a3d00:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a3d04:     	ldr	x2, [x8, #0x710]
1007a3d08:     	ldr	x0, [sp, #0xa8]
1007a3d0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a3d10:     	cbz	x0, 0x1007a3e1c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x329c>
1007a3d14:     	mov	x24, x0
1007a3d18:     	mov	w8, #0x85               ; =133
1007a3d1c:     	str	w8, [x23, #0x28]
1007a3d20:     	ldr	x8, [sp, #0x80]
1007a3d24:     	stp	x28, x8, [x29, #-0xa0]
1007a3d28:     	sub	x2, x29, #0xa0
1007a3d2c:     	ldr	x0, [sp, #0xa8]
1007a3d30:     	mov	x1, x24
1007a3d34:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007a3d38:     	mov	x26, x0
1007a3d3c:     	ldr	x8, [x24]
1007a3d40:     	subs	x8, x8, #0x1
1007a3d44:     	str	x8, [x24]
1007a3d48:     	b.ne	0x1007a3d5c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x31dc>
1007a3d4c:     	ldr	x8, [x24, #0x8]
1007a3d50:     	ldr	x8, [x8, #0x30]
1007a3d54:     	mov	x0, x24
1007a3d58:     	blr	x8
1007a3d5c:     	cbz	x26, 0x1007a3e1c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x329c>
1007a3d60:     	ldr	x8, [x26]
1007a3d64:     	subs	x8, x8, #0x1
1007a3d68:     	str	x8, [x26]
1007a3d6c:     	b.ne	0x1007a3d80 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3200>
1007a3d70:     	ldr	x8, [x26, #0x8]
1007a3d74:     	ldr	x8, [x8, #0x30]
1007a3d78:     	mov	x0, x26
1007a3d7c:     	blr	x8
1007a3d80:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a3d84:     	ldr	x9, [x9, #0x388]
1007a3d88:     	ldr	x8, [x9]
1007a3d8c:     	add	x8, x8, #0x1
1007a3d90:     	str	x8, [x9]
1007a3d94:     	ldr	x8, [x28]
1007a3d98:     	subs	x8, x8, #0x1
1007a3d9c:     	str	x8, [x28]
1007a3da0:     	b.ne	0x1007a3db4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3234>
1007a3da4:     	ldr	x8, [x28, #0x8]
1007a3da8:     	ldr	x8, [x8, #0x30]
1007a3dac:     	mov	x0, x28
1007a3db0:     	blr	x8
1007a3db4:     	mov	w8, #0x7a               ; =122
1007a3db8:     	str	w8, [x23, #0x28]
1007a3dbc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a3dc0:     	ldr	x2, [x8, #0x428]
1007a3dc4:     	ldr	x0, [sp, #0xa8]
1007a3dc8:     	ldr	x1, [sp, #0x68]
1007a3dcc:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1007a3dd0:     	cbz	x0, 0x1007a3e98 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3318>
1007a3dd4:     	ldr	x8, [x0]
1007a3dd8:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a3ddc:     	ldr	x28, [x28, #0x388]
1007a3de0:     	subs	x8, x8, #0x1
1007a3de4:     	str	x8, [x0]
1007a3de8:     	b.ne	0x1007a2e8c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x230c>
1007a3dec:     	b	0x1007a2e80 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2300>
1007a3df0:     	ldr	x9, [sp, #0xa8]
1007a3df4:     	ldr	q0, [x9, #0x60]
1007a3df8:     	stur	q0, [x29, #-0x100]
1007a3dfc:     	ldr	x8, [x9, #0x70]
1007a3e00:     	stur	x8, [x29, #-0xf0]
1007a3e04:     	stp	xzr, xzr, [x9, #0x68]
1007a3e08:     	str	xzr, [x9, #0x60]
1007a3e0c:     	add	x0, sp, #0x1d0
1007a3e10:     	bl	0x10079b590 <_RELEASE_ERROR_OCCURRED_STATE>
1007a3e14:     	mov	w22, #0x80              ; =128
1007a3e18:     	b	0x1007a3bc4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3044>
1007a3e1c:     	ldr	x9, [sp, #0xa8]
1007a3e20:     	ldr	q0, [x9, #0x60]
1007a3e24:     	stur	q0, [x29, #-0x100]
1007a3e28:     	ldr	x8, [x9, #0x70]
1007a3e2c:     	stur	x8, [x29, #-0xf0]
1007a3e30:     	stp	xzr, xzr, [x9, #0x68]
1007a3e34:     	str	xzr, [x9, #0x60]
1007a3e38:     	mov	w22, #0x85              ; =133
1007a3e3c:     	b	0x1007a2bec <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x206c>
1007a3e40:     	ldr	x8, [x25, #0x8]
1007a3e44:     	ldr	x8, [x8, #0x30]
1007a3e48:     	mov	x0, x25
1007a3e4c:     	blr	x8
1007a3e50:     	ldr	x8, [x20]
1007a3e54:     	subs	x8, x8, #0x1
1007a3e58:     	str	x8, [x20]
1007a3e5c:     	b.ne	0x1007a3ce4 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3164>
1007a3e60:     	mov	x0, x20
1007a3e64:     	ldr	x8, [x20, #0x8]
1007a3e68:     	ldr	x8, [x8, #0x30]
1007a3e6c:     	blr	x8
1007a3e70:     	ldr	x9, [sp, #0x60]
1007a3e74:     	ldr	x8, [x9]
1007a3e78:     	subs	x8, x8, #0x1
1007a3e7c:     	str	x8, [x9]
1007a3e80:     	b.ne	0x1007a3cf8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3178>
1007a3e84:     	ldr	x0, [sp, #0x60]
1007a3e88:     	ldr	x8, [x0, #0x8]
1007a3e8c:     	ldr	x8, [x8, #0x30]
1007a3e90:     	blr	x8
1007a3e94:     	b	0x1007a3cf8 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x3178>
1007a3e98:     	ldr	x9, [sp, #0xa8]
1007a3e9c:     	ldr	q0, [x9, #0x60]
1007a3ea0:     	stur	q0, [x29, #-0x100]
1007a3ea4:     	ldr	x8, [x9, #0x70]
1007a3ea8:     	stur	x8, [x29, #-0xf0]
1007a3eac:     	stp	xzr, xzr, [x9, #0x68]
1007a3eb0:     	str	xzr, [x9, #0x60]
1007a3eb4:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a3eb8:     	ldr	x28, [x28, #0x388]
1007a3ebc:     	b	0x1007a3010 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2490>
1007a3ec0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a3ec4:     	ldr	x2, [x8, #0x6d8]
1007a3ec8:     	sub	x1, x29, #0x100
1007a3ecc:     	ldr	x0, [sp, #0xa8]
1007a3ed0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007a3ed4:     	b	0x1007a3810 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2c90>
1007a3ed8:     	mov	w22, #0x80              ; =128
1007a3edc:     	ldur	x8, [x29, #-0xf0]
1007a3ee0:     	cbnz	x8, 0x1007a3b3c <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2fbc>
1007a3ee4:     	b	0x1007a3b50 <_impl_backend$services$canvas_shortcuts_route_service$$$function__6_handle_post+0x2fd0>

