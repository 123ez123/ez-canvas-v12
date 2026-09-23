; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_collaboration.events
; NOT original source code.

00000001006b6770 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__>:
1006b6770:     	sub	sp, sp, #0x80
1006b6774:     	stp	x26, x25, [sp, #0x30]
1006b6778:     	stp	x24, x23, [sp, #0x40]
1006b677c:     	stp	x22, x21, [sp, #0x50]
1006b6780:     	stp	x20, x19, [sp, #0x60]
1006b6784:     	stp	x29, x30, [sp, #0x70]
1006b6788:     	add	x29, sp, #0x70
1006b678c:     	mov	x20, x0
1006b6790:     	ldr	x19, [x2]
1006b6794:     	stp	xzr, xzr, [sp, #0x10]
1006b6798:     	str	xzr, [sp, #0x20]
1006b679c:     	adrp	x24, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b67a0:     	ldr	x21, [x24, #0x250]
1006b67a4:     	cbz	x21, 0x1006b67e4 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x74>
1006b67a8:     	ldr	x8, [x21]
1006b67ac:     	cmp	x8, #0x2
1006b67b0:     	b.lt	0x1006b67c0 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x50>
1006b67b4:     	sub	x8, x8, #0x1
1006b67b8:     	str	x8, [x21]
1006b67bc:     	b	0x1006b67e4 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x74>
1006b67c0:     	ldr	x9, [x21, #0x10]
1006b67c4:     	cbz	x9, 0x1006b680c <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x9c>
1006b67c8:     	subs	x8, x8, #0x1
1006b67cc:     	str	x8, [x21]
1006b67d0:     	b.ne	0x1006b67e4 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x74>
1006b67d4:     	ldr	x8, [x21, #0x8]
1006b67d8:     	ldr	x8, [x8, #0x30]
1006b67dc:     	mov	x0, x21
1006b67e0:     	blr	x8
1006b67e4:     	adrp	x22, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b67e8:     	add	x22, x22, #0x228
1006b67ec:     	ldr	x1, [x22]
1006b67f0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006b67f4:     	ldr	x2, [x8, #0x960]
1006b67f8:     	mov	x0, x20
1006b67fc:     	mov	w3, #0x8                ; =8
1006b6800:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006b6804:     	mov	x21, x0
1006b6808:     	str	x0, [x22, #0x28]
1006b680c:     	ldr	x9, [x20, #0x38]
1006b6810:     	add	x10, x21, #0x58
1006b6814:     	ldr	x8, [x9, #0x8]
1006b6818:     	str	x8, [x21, #0x88]
1006b681c:     	str	x10, [x9, #0x8]
1006b6820:     	cbz	x8, 0x1006b686c <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0xfc>
1006b6824:     	ldrb	w9, [x8, #0x45]
1006b6828:     	cmp	w9, #0x1
1006b682c:     	b.eq	0x1006b684c <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0xdc>
1006b6830:     	ldr	x9, [x8, #0x38]
1006b6834:     	ldr	x10, [x8, #0x20]
1006b6838:     	ldrsw	x11, [x10, #0xa8]
1006b683c:     	add	x10, x10, x11, lsl #1
1006b6840:     	add	x10, x10, #0xb8
1006b6844:     	cmp	x9, x10
1006b6848:     	b.lo	0x1006b686c <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0xfc>
1006b684c:     	ldr	x9, [x21, #0x80]
1006b6850:     	cbz	x9, 0x1006b686c <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0xfc>
1006b6854:     	ldr	x8, [x8, #0x28]
1006b6858:     	str	x8, [x9, #0x10]
1006b685c:     	cbz	x8, 0x1006b686c <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0xfc>
1006b6860:     	ldr	x9, [x8]
1006b6864:     	add	x9, x9, #0x1
1006b6868:     	str	x9, [x8]
1006b686c:     	str	wzr, [x21, #0x40]
1006b6870:     	ldr	x8, [x21]
1006b6874:     	add	x8, x8, #0x1
1006b6878:     	str	x8, [x21]
1006b687c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006b6880:     	ldr	x0, [x8, #0x968]
1006b6884:     	ldr	x22, [x0, #0x20]
1006b6888:     	ldrb	w8, [x22, #0xa]
1006b688c:     	cbz	w8, 0x1006b694c <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x1dc>
1006b6890:     	ldr	w8, [x22, #0xc]
1006b6894:     	cbz	w8, 0x1006b68b8 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x148>
1006b6898:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006b689c:     	ldr	w10, [x9, #0x76c]
1006b68a0:     	cmp	w8, w10
1006b68a4:     	b.ne	0x1006b68dc <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x16c>
1006b68a8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b68ac:     	ldr	x0, [x8, #0x258]
1006b68b0:     	tbz	x0, #0x3f, 0x1006b6900 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x190>
1006b68b4:     	b	0x1006b6960 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x1f0>
1006b68b8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006b68bc:     	ldr	w8, [x9, #0x770]
1006b68c0:     	add	w10, w8, #0x1
1006b68c4:     	str	w10, [x9, #0x770]
1006b68c8:     	str	w8, [x22, #0xc]
1006b68cc:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006b68d0:     	ldr	w10, [x9, #0x76c]
1006b68d4:     	cmp	w8, w10
1006b68d8:     	b.eq	0x1006b68a8 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x138>
1006b68dc:     	str	w8, [x9, #0x76c]
1006b68e0:     	adrp	x23, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b68e4:     	add	x23, x23, #0x258
1006b68e8:     	ldr	x1, [x23, #0x38]
1006b68ec:     	ldr	x2, [x1, #0x18]
1006b68f0:     	mov	x0, x22
1006b68f4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006b68f8:     	str	x0, [x23]
1006b68fc:     	tbnz	x0, #0x3f, 0x1006b6960 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x1f0>
1006b6900:     	ldrb	w8, [x22, #0x9]
1006b6904:     	mov	w9, #0x1                ; =1
1006b6908:     	lsl	x8, x9, x8
1006b690c:     	add	x8, x22, x8
1006b6910:     	add	x23, x8, #0x20
1006b6914:     	add	x8, x23, x0, lsl #4
1006b6918:     	ldr	x1, [x8, #0x8]
1006b691c:     	cbnz	x1, 0x1006b69c4 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x254>
1006b6920:     	adrp	x25, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b6924:     	add	x25, x25, #0x258
1006b6928:     	ldr	x1, [x25, #0x38]
1006b692c:     	ldr	x2, [x1, #0x18]
1006b6930:     	mov	x0, x22
1006b6934:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006b6938:     	str	x0, [x25]
1006b693c:     	tbnz	x0, #0x3f, 0x1006b6960 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x1f0>
1006b6940:     	add	x8, x23, x0, lsl #4
1006b6944:     	ldr	x1, [x8, #0x8]
1006b6948:     	b	0x1006b695c <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x1ec>
1006b694c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b6950:     	ldr	x1, [x8, #0x290]
1006b6954:     	bl	0x1006b6524 <_GET_STRING_DICT_VALUE>
1006b6958:     	mov	x1, x0
1006b695c:     	cbnz	x1, 0x1006b69c4 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x254>
1006b6960:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006b6964:     	add	x8, x8, #0x390
1006b6968:     	ldr	x22, [x8]
1006b696c:     	adrp	x25, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b6970:     	ldr	x23, [x25, #0x290]
1006b6974:     	ldr	x2, [x23, #0x18]
1006b6978:     	cmn	x2, #0x1
1006b697c:     	b.ne	0x1006b6998 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x228>
1006b6980:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b6984:     	ldr	x8, [x8, #0x2c0]
1006b6988:     	ldr	x8, [x8, #0x78]
1006b698c:     	mov	x0, x23
1006b6990:     	blr	x8
1006b6994:     	mov	x2, x0
1006b6998:     	ldr	x8, [x22, #0x20]
1006b699c:     	ldrb	w8, [x8, #0xa]
1006b69a0:     	cbz	w8, 0x1006b6bd8 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x468>
1006b69a4:     	add	x3, sp, #0x28
1006b69a8:     	mov	x0, x22
1006b69ac:     	mov	x1, x23
1006b69b0:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1006b69b4:     	ldr	x8, [sp, #0x28]
1006b69b8:     	cbz	x8, 0x1006b6bf0 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x480>
1006b69bc:     	ldr	x1, [x8]
1006b69c0:     	cbz	x1, 0x1006b6bf0 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x480>
1006b69c4:     	mov	w8, #0x7                ; =7
1006b69c8:     	str	w8, [x21, #0x28]
1006b69cc:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b69d0:     	ldr	x2, [x8, #0x298]
1006b69d4:     	mov	x0, x20
1006b69d8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006b69dc:     	cbz	x0, 0x1006b6b58 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x3e8>
1006b69e0:     	mov	x22, x0
1006b69e4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b69e8:     	ldr	x2, [x8, #0x2a0]
1006b69ec:     	mov	x0, x20
1006b69f0:     	mov	x1, x19
1006b69f4:     	mov	x3, x22
1006b69f8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006b69fc:     	mov	x23, x0
1006b6a00:     	ldr	x8, [x22]
1006b6a04:     	subs	x8, x8, #0x1
1006b6a08:     	str	x8, [x22]
1006b6a0c:     	b.eq	0x1006b6b44 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x3d4>
1006b6a10:     	tbz	w23, #0x0, 0x1006b6b58 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x3e8>
1006b6a14:     	adrp	x22, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006b6a18:     	add	x22, x22, #0xf78
1006b6a1c:     	ldr	x3, [x22, #0x10]
1006b6a20:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b6a24:     	ldr	x2, [x8, #0x2a8]
1006b6a28:     	mov	x0, x20
1006b6a2c:     	mov	x1, x19
1006b6a30:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006b6a34:     	tbz	w0, #0x0, 0x1006b6b78 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x408>
1006b6a38:     	ldr	x3, [x22, #0x10]
1006b6a3c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b6a40:     	ldr	x2, [x8, #0x2b0]
1006b6a44:     	mov	x0, x20
1006b6a48:     	mov	x1, x19
1006b6a4c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006b6a50:     	tbz	w0, #0x0, 0x1006b6b78 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x408>
1006b6a54:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b6a58:     	ldr	x2, [x8, #0x2b8]
1006b6a5c:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b6a60:     	ldr	x3, [x3, #0x380]
1006b6a64:     	mov	x0, x20
1006b6a68:     	mov	x1, x19
1006b6a6c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006b6a70:     	tbz	w0, #0x0, 0x1006b6b98 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x428>
1006b6a74:     	mov	x0, x20
1006b6a78:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1006b6a7c:     	mov	x22, x0
1006b6a80:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b6a84:     	ldr	x2, [x8, #0x2c0]
1006b6a88:     	mov	x0, x20
1006b6a8c:     	mov	x1, x19
1006b6a90:     	mov	x3, x22
1006b6a94:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006b6a98:     	ldr	x9, [x22]
1006b6a9c:     	subs	x9, x9, #0x1
1006b6aa0:     	str	x9, [x22]
1006b6aa4:     	b.ne	0x1006b6ac4 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x354>
1006b6aa8:     	mov	x8, x22
1006b6aac:     	ldr	x9, [x22, #0x8]
1006b6ab0:     	ldr	x9, [x9, #0x30]
1006b6ab4:     	mov	x22, x0
1006b6ab8:     	mov	x0, x8
1006b6abc:     	blr	x9
1006b6ac0:     	mov	x0, x22
1006b6ac4:     	tbz	w0, #0x0, 0x1006b6bb8 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x448>
1006b6ac8:     	ldr	x8, [x20, #0x38]
1006b6acc:     	ldr	x9, [x8, #0x8]
1006b6ad0:     	ldp	x20, x9, [x9, #0x28]
1006b6ad4:     	str	x9, [x8, #0x8]
1006b6ad8:     	mov	w8, #-0x1               ; =-1
1006b6adc:     	str	w8, [x20, #0x40]
1006b6ae0:     	ldr	x0, [x20, #0x10]
1006b6ae4:     	cbz	x0, 0x1006b6b08 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x398>
1006b6ae8:     	str	xzr, [x20, #0x10]
1006b6aec:     	ldr	x8, [x0]
1006b6af0:     	subs	x8, x8, #0x1
1006b6af4:     	str	x8, [x0]
1006b6af8:     	b.ne	0x1006b6b08 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x398>
1006b6afc:     	ldr	x8, [x0, #0x8]
1006b6b00:     	ldr	x8, [x8, #0x30]
1006b6b04:     	blr	x8
1006b6b08:     	ldr	x8, [x20]
1006b6b0c:     	subs	x8, x8, #0x1
1006b6b10:     	str	x8, [x20]
1006b6b14:     	b.ne	0x1006b6b28 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x3b8>
1006b6b18:     	ldr	x8, [x20, #0x8]
1006b6b1c:     	ldr	x8, [x8, #0x30]
1006b6b20:     	mov	x0, x20
1006b6b24:     	blr	x8
1006b6b28:     	str	xzr, [x20, #0x88]
1006b6b2c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b6b30:     	ldr	x0, [x0, #0x388]
1006b6b34:     	ldr	x8, [x0]
1006b6b38:     	add	x8, x8, #0x1
1006b6b3c:     	str	x8, [x0]
1006b6b40:     	b	0x1006b6d74 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x604>
1006b6b44:     	ldr	x8, [x22, #0x8]
1006b6b48:     	ldr	x8, [x8, #0x30]
1006b6b4c:     	mov	x0, x22
1006b6b50:     	blr	x8
1006b6b54:     	tbnz	w23, #0x0, 0x1006b6a14 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x2a4>
1006b6b58:     	ldr	q0, [x20, #0x60]
1006b6b5c:     	str	q0, [sp, #0x10]
1006b6b60:     	ldr	x22, [x20, #0x70]
1006b6b64:     	str	x22, [sp, #0x20]
1006b6b68:     	stp	xzr, xzr, [x20, #0x68]
1006b6b6c:     	str	xzr, [x20, #0x60]
1006b6b70:     	mov	w1, #0x7                ; =7
1006b6b74:     	b	0x1006b6c08 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x498>
1006b6b78:     	ldr	q0, [x20, #0x60]
1006b6b7c:     	str	q0, [sp, #0x10]
1006b6b80:     	ldr	x22, [x20, #0x70]
1006b6b84:     	str	x22, [sp, #0x20]
1006b6b88:     	stp	xzr, xzr, [x20, #0x68]
1006b6b8c:     	str	xzr, [x20, #0x60]
1006b6b90:     	mov	w1, #0x8                ; =8
1006b6b94:     	b	0x1006b6c08 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x498>
1006b6b98:     	ldr	q0, [x20, #0x60]
1006b6b9c:     	str	q0, [sp, #0x10]
1006b6ba0:     	ldr	x22, [x20, #0x70]
1006b6ba4:     	str	x22, [sp, #0x20]
1006b6ba8:     	stp	xzr, xzr, [x20, #0x68]
1006b6bac:     	str	xzr, [x20, #0x60]
1006b6bb0:     	mov	w1, #0x9                ; =9
1006b6bb4:     	b	0x1006b6c08 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x498>
1006b6bb8:     	ldr	q0, [x20, #0x60]
1006b6bbc:     	str	q0, [sp, #0x10]
1006b6bc0:     	ldr	x22, [x20, #0x70]
1006b6bc4:     	str	x22, [sp, #0x20]
1006b6bc8:     	stp	xzr, xzr, [x20, #0x68]
1006b6bcc:     	str	xzr, [x20, #0x60]
1006b6bd0:     	mov	w1, #0xa                ; =10
1006b6bd4:     	b	0x1006b6c08 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x498>
1006b6bd8:     	add	x3, sp, #0x28
1006b6bdc:     	mov	x0, x22
1006b6be0:     	mov	x1, x23
1006b6be4:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1006b6be8:     	ldr	x8, [sp, #0x28]
1006b6bec:     	cbnz	x8, 0x1006b69bc <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x24c>
1006b6bf0:     	ldr	x2, [x25, #0x290]
1006b6bf4:     	add	x1, sp, #0x10
1006b6bf8:     	mov	x0, x20
1006b6bfc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006b6c00:     	mov	w1, #0x7                ; =7
1006b6c04:     	ldr	x22, [sp, #0x20]
1006b6c08:     	cbz	x22, 0x1006b6c3c <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x4cc>
1006b6c0c:     	ldr	x8, [x22, #0x18]
1006b6c10:     	cmp	x8, x21
1006b6c14:     	b.eq	0x1006b6c78 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x508>
1006b6c18:     	mov	x0, x21
1006b6c1c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006b6c20:     	str	x22, [x0, #0x10]
1006b6c24:     	ldr	x8, [x22]
1006b6c28:     	add	x8, x8, #0x1
1006b6c2c:     	str	x8, [x22]
1006b6c30:     	ldr	x8, [sp, #0x20]
1006b6c34:     	cbnz	x8, 0x1006b6c4c <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x4dc>
1006b6c38:     	b	0x1006b6c74 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x504>
1006b6c3c:     	mov	x0, x21
1006b6c40:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006b6c44:     	ldr	x8, [sp, #0x20]
1006b6c48:     	cbz	x8, 0x1006b6c74 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x504>
1006b6c4c:     	ldr	x9, [x8]
1006b6c50:     	subs	x9, x9, #0x1
1006b6c54:     	str	x9, [x8]
1006b6c58:     	b.ne	0x1006b6c74 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x504>
1006b6c5c:     	ldr	x9, [x8, #0x8]
1006b6c60:     	ldr	x9, [x9, #0x30]
1006b6c64:     	mov	x22, x0
1006b6c68:     	mov	x0, x8
1006b6c6c:     	blr	x9
1006b6c70:     	mov	x0, x22
1006b6c74:     	str	x0, [sp, #0x20]
1006b6c78:     	str	x19, [sp]
1006b6c7c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006b6c80:     	add	x1, x1, #0xb26
1006b6c84:     	mov	x0, x21
1006b6c88:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006b6c8c:     	ldr	x0, [x24, #0x250]
1006b6c90:     	cmp	x21, x0
1006b6c94:     	b.ne	0x1006b6cb8 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x548>
1006b6c98:     	ldr	x8, [x0]
1006b6c9c:     	subs	x8, x8, #0x1
1006b6ca0:     	str	x8, [x0]
1006b6ca4:     	b.ne	0x1006b6cb4 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x544>
1006b6ca8:     	ldr	x8, [x0, #0x8]
1006b6cac:     	ldr	x8, [x8, #0x30]
1006b6cb0:     	blr	x8
1006b6cb4:     	str	xzr, [x24, #0x250]
1006b6cb8:     	ldr	x8, [x20, #0x38]
1006b6cbc:     	ldr	x9, [x8, #0x8]
1006b6cc0:     	ldp	x21, x9, [x9, #0x28]
1006b6cc4:     	str	x9, [x8, #0x8]
1006b6cc8:     	mov	w8, #-0x1               ; =-1
1006b6ccc:     	str	w8, [x21, #0x40]
1006b6cd0:     	ldr	x0, [x21, #0x10]
1006b6cd4:     	cbz	x0, 0x1006b6cec <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x57c>
1006b6cd8:     	str	xzr, [x21, #0x10]
1006b6cdc:     	ldr	x8, [x0]
1006b6ce0:     	subs	x8, x8, #0x1
1006b6ce4:     	str	x8, [x0]
1006b6ce8:     	b.eq	0x1006b6db8 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x648>
1006b6cec:     	ldr	x8, [x21]
1006b6cf0:     	subs	x8, x8, #0x1
1006b6cf4:     	str	x8, [x21]
1006b6cf8:     	b.eq	0x1006b6dd4 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x664>
1006b6cfc:     	str	xzr, [x21, #0x88]
1006b6d00:     	ldr	x8, [x19]
1006b6d04:     	subs	x8, x8, #0x1
1006b6d08:     	str	x8, [x19]
1006b6d0c:     	b.eq	0x1006b6df8 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x688>
1006b6d10:     	ldr	x8, [sp, #0x20]
1006b6d14:     	ldp	x0, x21, [x20, #0x60]
1006b6d18:     	ldr	x19, [x20, #0x70]
1006b6d1c:     	ldr	q0, [sp, #0x10]
1006b6d20:     	str	q0, [x20, #0x60]
1006b6d24:     	str	x8, [x20, #0x70]
1006b6d28:     	cbz	x0, 0x1006b6d48 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x5d8>
1006b6d2c:     	ldr	x8, [x0]
1006b6d30:     	subs	x8, x8, #0x1
1006b6d34:     	str	x8, [x0]
1006b6d38:     	b.ne	0x1006b6d48 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x5d8>
1006b6d3c:     	ldr	x8, [x0, #0x8]
1006b6d40:     	ldr	x8, [x8, #0x30]
1006b6d44:     	blr	x8
1006b6d48:     	cbz	x21, 0x1006b6d6c <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x5fc>
1006b6d4c:     	ldr	x8, [x21]
1006b6d50:     	subs	x8, x8, #0x1
1006b6d54:     	str	x8, [x21]
1006b6d58:     	b.ne	0x1006b6d6c <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x5fc>
1006b6d5c:     	ldr	x8, [x21, #0x8]
1006b6d60:     	ldr	x8, [x8, #0x30]
1006b6d64:     	mov	x0, x21
1006b6d68:     	blr	x8
1006b6d6c:     	mov	x0, #0x0                ; =0
1006b6d70:     	cbz	x19, 0x1006b6d9c <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x62c>
1006b6d74:     	ldr	x8, [x19]
1006b6d78:     	subs	x8, x8, #0x1
1006b6d7c:     	str	x8, [x19]
1006b6d80:     	b.ne	0x1006b6d9c <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x62c>
1006b6d84:     	ldr	x8, [x19, #0x8]
1006b6d88:     	ldr	x8, [x8, #0x30]
1006b6d8c:     	mov	x20, x0
1006b6d90:     	mov	x0, x19
1006b6d94:     	blr	x8
1006b6d98:     	mov	x0, x20
1006b6d9c:     	ldp	x29, x30, [sp, #0x70]
1006b6da0:     	ldp	x20, x19, [sp, #0x60]
1006b6da4:     	ldp	x22, x21, [sp, #0x50]
1006b6da8:     	ldp	x24, x23, [sp, #0x40]
1006b6dac:     	ldp	x26, x25, [sp, #0x30]
1006b6db0:     	add	sp, sp, #0x80
1006b6db4:     	ret
1006b6db8:     	ldr	x8, [x0, #0x8]
1006b6dbc:     	ldr	x8, [x8, #0x30]
1006b6dc0:     	blr	x8
1006b6dc4:     	ldr	x8, [x21]
1006b6dc8:     	subs	x8, x8, #0x1
1006b6dcc:     	str	x8, [x21]
1006b6dd0:     	b.ne	0x1006b6cfc <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x58c>
1006b6dd4:     	ldr	x8, [x21, #0x8]
1006b6dd8:     	ldr	x8, [x8, #0x30]
1006b6ddc:     	mov	x0, x21
1006b6de0:     	blr	x8
1006b6de4:     	str	xzr, [x21, #0x88]
1006b6de8:     	ldr	x8, [x19]
1006b6dec:     	subs	x8, x8, #0x1
1006b6df0:     	str	x8, [x19]
1006b6df4:     	b.ne	0x1006b6d10 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x5a0>
1006b6df8:     	ldr	x8, [x19, #0x8]
1006b6dfc:     	ldr	x8, [x8, #0x30]
1006b6e00:     	mov	x0, x19
1006b6e04:     	blr	x8
1006b6e08:     	b	0x1006b6d10 <_impl_backend$services$canvas_collaboration$events$$$function__1___init__+0x5a0>

00000001006b6e0c <_impl_backend$services$canvas_collaboration$events$$$function__2_read>:
1006b6e0c:     	sub	sp, sp, #0x120
1006b6e10:     	stp	x28, x27, [sp, #0xc0]
1006b6e14:     	stp	x26, x25, [sp, #0xd0]
1006b6e18:     	stp	x24, x23, [sp, #0xe0]
1006b6e1c:     	stp	x22, x21, [sp, #0xf0]
1006b6e20:     	stp	x20, x19, [sp, #0x100]
1006b6e24:     	stp	x29, x30, [sp, #0x110]
1006b6e28:     	add	x29, sp, #0x110
1006b6e2c:     	mov	x20, x0
1006b6e30:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b6e34:     	ldr	x8, [x8, #0x10]
1006b6e38:     	ldr	x8, [x8]
1006b6e3c:     	stur	x8, [x29, #-0x60]
1006b6e40:     	ldr	x19, [x2]
1006b6e44:     	stp	xzr, xzr, [sp, #0x70]
1006b6e48:     	str	xzr, [sp, #0x80]
1006b6e4c:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b6e50:     	ldr	x21, [x28, #0x260]
1006b6e54:     	cbz	x21, 0x1006b6e94 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x88>
1006b6e58:     	ldr	x8, [x21]
1006b6e5c:     	cmp	x8, #0x2
1006b6e60:     	b.lt	0x1006b6e70 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x64>
1006b6e64:     	sub	x8, x8, #0x1
1006b6e68:     	str	x8, [x21]
1006b6e6c:     	b	0x1006b6e94 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x88>
1006b6e70:     	ldr	x9, [x21, #0x10]
1006b6e74:     	cbz	x9, 0x1006b6ebc <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0xb0>
1006b6e78:     	subs	x8, x8, #0x1
1006b6e7c:     	str	x8, [x21]
1006b6e80:     	b.ne	0x1006b6e94 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x88>
1006b6e84:     	ldr	x8, [x21, #0x8]
1006b6e88:     	ldr	x8, [x8, #0x30]
1006b6e8c:     	mov	x0, x21
1006b6e90:     	blr	x8
1006b6e94:     	adrp	x22, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b6e98:     	add	x22, x22, #0x240
1006b6e9c:     	ldr	x1, [x22]
1006b6ea0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006b6ea4:     	ldr	x2, [x8, #0x960]
1006b6ea8:     	mov	x0, x20
1006b6eac:     	mov	w3, #0x8                ; =8
1006b6eb0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006b6eb4:     	mov	x21, x0
1006b6eb8:     	str	x0, [x22, #0x20]
1006b6ebc:     	ldr	x9, [x20, #0x38]
1006b6ec0:     	add	x10, x21, #0x58
1006b6ec4:     	ldr	x8, [x9, #0x8]
1006b6ec8:     	str	x8, [x21, #0x88]
1006b6ecc:     	str	x10, [x9, #0x8]
1006b6ed0:     	cbz	x8, 0x1006b6f1c <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x110>
1006b6ed4:     	ldrb	w9, [x8, #0x45]
1006b6ed8:     	cmp	w9, #0x1
1006b6edc:     	b.eq	0x1006b6efc <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0xf0>
1006b6ee0:     	ldr	x9, [x8, #0x38]
1006b6ee4:     	ldr	x10, [x8, #0x20]
1006b6ee8:     	ldrsw	x11, [x10, #0xa8]
1006b6eec:     	add	x10, x10, x11, lsl #1
1006b6ef0:     	add	x10, x10, #0xb8
1006b6ef4:     	cmp	x9, x10
1006b6ef8:     	b.lo	0x1006b6f1c <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x110>
1006b6efc:     	ldr	x9, [x21, #0x80]
1006b6f00:     	cbz	x9, 0x1006b6f1c <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x110>
1006b6f04:     	ldr	x8, [x8, #0x28]
1006b6f08:     	str	x8, [x9, #0x10]
1006b6f0c:     	cbz	x8, 0x1006b6f1c <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x110>
1006b6f10:     	ldr	x9, [x8]
1006b6f14:     	add	x9, x9, #0x1
1006b6f18:     	str	x9, [x8]
1006b6f1c:     	str	wzr, [x21, #0x40]
1006b6f20:     	ldr	x8, [x21]
1006b6f24:     	add	x8, x8, #0x1
1006b6f28:     	str	x8, [x21]
1006b6f2c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b6f30:     	ldr	x2, [x8, #0x2a0]
1006b6f34:     	mov	x0, x20
1006b6f38:     	mov	x1, x19
1006b6f3c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b6f40:     	cbz	x0, 0x1006b717c <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x370>
1006b6f44:     	mov	x24, x0
1006b6f48:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006b6f4c:     	add	x25, x25, #0xf78
1006b6f50:     	ldr	x2, [x25, #0xb0]
1006b6f54:     	mov	x0, x20
1006b6f58:     	mov	x1, x24
1006b6f5c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006b6f60:     	mov	x22, x0
1006b6f64:     	cbz	x0, 0x1006b71d0 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x3c4>
1006b6f68:     	mov	w8, #0xd                ; =13
1006b6f6c:     	str	w8, [x21, #0x28]
1006b6f70:     	mov	x0, x20
1006b6f74:     	mov	x1, x22
1006b6f78:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006b6f7c:     	mov	x23, x0
1006b6f80:     	ldr	x8, [x22]
1006b6f84:     	subs	x8, x8, #0x1
1006b6f88:     	str	x8, [x22]
1006b6f8c:     	b.eq	0x1006b71d8 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x3cc>
1006b6f90:     	cbz	x23, 0x1006b71ec <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x3e0>
1006b6f94:     	ldr	x2, [x25, #0xb8]
1006b6f98:     	mov	x0, x20
1006b6f9c:     	mov	x1, x24
1006b6fa0:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006b6fa4:     	mov	x22, x0
1006b6fa8:     	cbz	x0, 0x1006b71f0 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x3e4>
1006b6fac:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b6fb0:     	ldr	x27, [x8, #0x2a8]
1006b6fb4:     	mov	x0, x20
1006b6fb8:     	mov	x1, x19
1006b6fbc:     	mov	x2, x27
1006b6fc0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b6fc4:     	cbz	x0, 0x1006b7504 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x6f8>
1006b6fc8:     	mov	x26, x0
1006b6fcc:     	mov	w0, #0x3                ; =3
1006b6fd0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1006b6fd4:     	mov	x25, x0
1006b6fd8:     	mov	x1, x27
1006b6fdc:     	mov	x2, x26
1006b6fe0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006b6fe4:     	ldr	x8, [x26]
1006b6fe8:     	subs	x8, x8, #0x1
1006b6fec:     	str	x8, [x26]
1006b6ff0:     	b.ne	0x1006b7004 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x1f8>
1006b6ff4:     	ldr	x8, [x26, #0x8]
1006b6ff8:     	ldr	x8, [x8, #0x30]
1006b6ffc:     	mov	x0, x26
1006b7000:     	blr	x8
1006b7004:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b7008:     	ldr	x27, [x8, #0x2b0]
1006b700c:     	mov	x0, x20
1006b7010:     	mov	x1, x19
1006b7014:     	mov	x2, x27
1006b7018:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b701c:     	cbz	x0, 0x1006b74c8 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x6bc>
1006b7020:     	mov	x26, x0
1006b7024:     	mov	x0, x25
1006b7028:     	mov	x1, x27
1006b702c:     	mov	x2, x26
1006b7030:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006b7034:     	ldr	x8, [x26]
1006b7038:     	subs	x8, x8, #0x1
1006b703c:     	str	x8, [x26]
1006b7040:     	b.ne	0x1006b7054 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x248>
1006b7044:     	ldr	x8, [x26, #0x8]
1006b7048:     	ldr	x8, [x8, #0x30]
1006b704c:     	mov	x0, x26
1006b7050:     	blr	x8
1006b7054:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b7058:     	ldr	x27, [x8, #0x2b8]
1006b705c:     	mov	x0, x20
1006b7060:     	mov	x1, x19
1006b7064:     	mov	x2, x27
1006b7068:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b706c:     	cbz	x0, 0x1006b74c8 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x6bc>
1006b7070:     	mov	x26, x0
1006b7074:     	mov	x0, x25
1006b7078:     	mov	x1, x27
1006b707c:     	mov	x2, x26
1006b7080:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006b7084:     	ldr	x8, [x26]
1006b7088:     	subs	x8, x8, #0x1
1006b708c:     	str	x8, [x26]
1006b7090:     	b.ne	0x1006b70a4 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x298>
1006b7094:     	ldr	x8, [x26, #0x8]
1006b7098:     	ldr	x8, [x8, #0x30]
1006b709c:     	mov	x0, x26
1006b70a0:     	blr	x8
1006b70a4:     	mov	w8, #0xd                ; =13
1006b70a8:     	str	w8, [x21, #0x28]
1006b70ac:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b70b0:     	ldr	x2, [x8, #0x2c8]
1006b70b4:     	mov	x0, x20
1006b70b8:     	mov	x1, x22
1006b70bc:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006b70c0:     	cbz	x0, 0x1006b71f0 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x3e4>
1006b70c4:     	ldr	x8, [x0]
1006b70c8:     	subs	x8, x8, #0x1
1006b70cc:     	str	x8, [x0]
1006b70d0:     	b.eq	0x1006b7828 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0xa1c>
1006b70d4:     	ldr	x8, [x24]
1006b70d8:     	subs	x8, x8, #0x1
1006b70dc:     	str	x8, [x24]
1006b70e0:     	b.eq	0x1006b7844 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0xa38>
1006b70e4:     	ldr	x8, [x23]
1006b70e8:     	subs	x8, x8, #0x1
1006b70ec:     	str	x8, [x23]
1006b70f0:     	b.eq	0x1006b7864 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0xa58>
1006b70f4:     	ldr	x8, [x22]
1006b70f8:     	subs	x8, x8, #0x1
1006b70fc:     	str	x8, [x22]
1006b7100:     	b.eq	0x1006b7884 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0xa78>
1006b7104:     	ldr	x8, [x20, #0x38]
1006b7108:     	ldr	x9, [x8, #0x8]
1006b710c:     	ldp	x20, x9, [x9, #0x28]
1006b7110:     	str	x9, [x8, #0x8]
1006b7114:     	mov	w8, #-0x1               ; =-1
1006b7118:     	str	w8, [x20, #0x40]
1006b711c:     	ldr	x0, [x20, #0x10]
1006b7120:     	cbz	x0, 0x1006b7144 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x338>
1006b7124:     	str	xzr, [x20, #0x10]
1006b7128:     	ldr	x8, [x0]
1006b712c:     	subs	x8, x8, #0x1
1006b7130:     	str	x8, [x0]
1006b7134:     	b.ne	0x1006b7144 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x338>
1006b7138:     	ldr	x8, [x0, #0x8]
1006b713c:     	ldr	x8, [x8, #0x30]
1006b7140:     	blr	x8
1006b7144:     	ldr	x8, [x20]
1006b7148:     	subs	x8, x8, #0x1
1006b714c:     	str	x8, [x20]
1006b7150:     	b.ne	0x1006b7164 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x358>
1006b7154:     	ldr	x8, [x20, #0x8]
1006b7158:     	ldr	x8, [x8, #0x30]
1006b715c:     	mov	x0, x20
1006b7160:     	blr	x8
1006b7164:     	str	xzr, [x20, #0x88]
1006b7168:     	ldr	x8, [x19]
1006b716c:     	subs	x8, x8, #0x1
1006b7170:     	str	x8, [x19]
1006b7174:     	b.ne	0x1006b73f8 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x5ec>
1006b7178:     	b	0x1006b73e8 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x5dc>
1006b717c:     	ldr	q0, [x20, #0x60]
1006b7180:     	str	q0, [sp, #0x70]
1006b7184:     	ldr	x8, [x20, #0x70]
1006b7188:     	str	x8, [sp, #0x80]
1006b718c:     	stp	xzr, xzr, [x20, #0x68]
1006b7190:     	str	xzr, [x20, #0x60]
1006b7194:     	str	x8, [sp, #0x20]
1006b7198:     	ldr	q0, [sp, #0x70]
1006b719c:     	str	q0, [sp, #0x10]
1006b71a0:     	mov	w25, #0xd               ; =13
1006b71a4:     	ldr	q0, [sp, #0x10]
1006b71a8:     	str	q0, [sp, #0x70]
1006b71ac:     	mov	x22, x8
1006b71b0:     	str	x8, [sp, #0x80]
1006b71b4:     	cbnz	x8, 0x1006b7280 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x474>
1006b71b8:     	mov	x0, x21
1006b71bc:     	mov	x1, x25
1006b71c0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006b71c4:     	ldr	x8, [sp, #0x80]
1006b71c8:     	cbnz	x8, 0x1006b72b0 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x4a4>
1006b71cc:     	b	0x1006b72d8 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x4cc>
1006b71d0:     	mov	x23, #0x0               ; =0
1006b71d4:     	b	0x1006b71f0 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x3e4>
1006b71d8:     	ldr	x8, [x22, #0x8]
1006b71dc:     	ldr	x8, [x8, #0x30]
1006b71e0:     	mov	x0, x22
1006b71e4:     	blr	x8
1006b71e8:     	cbnz	x23, 0x1006b6f94 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x188>
1006b71ec:     	mov	x22, #0x0               ; =0
1006b71f0:     	ldr	q0, [x20, #0x60]
1006b71f4:     	str	q0, [sp, #0x70]
1006b71f8:     	ldr	x8, [x20, #0x70]
1006b71fc:     	str	x8, [sp, #0x80]
1006b7200:     	stp	xzr, xzr, [x20, #0x68]
1006b7204:     	str	xzr, [x20, #0x60]
1006b7208:     	mov	w25, #0xd               ; =13
1006b720c:     	ldr	q0, [sp, #0x70]
1006b7210:     	str	q0, [sp, #0x10]
1006b7214:     	ldr	x8, [sp, #0x80]
1006b7218:     	str	x8, [sp, #0x20]
1006b721c:     	stp	xzr, xzr, [sp, #0x78]
1006b7220:     	str	xzr, [sp, #0x70]
1006b7224:     	ldr	x8, [x24]
1006b7228:     	subs	x8, x8, #0x1
1006b722c:     	str	x8, [x24]
1006b7230:     	b.ne	0x1006b7244 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x438>
1006b7234:     	ldr	x8, [x24, #0x8]
1006b7238:     	ldr	x8, [x8, #0x30]
1006b723c:     	mov	x0, x24
1006b7240:     	blr	x8
1006b7244:     	cbz	x23, 0x1006b7258 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x44c>
1006b7248:     	ldr	x8, [x23]
1006b724c:     	subs	x8, x8, #0x1
1006b7250:     	str	x8, [x23]
1006b7254:     	b.eq	0x1006b7488 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x67c>
1006b7258:     	cbz	x22, 0x1006b726c <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x460>
1006b725c:     	ldr	x8, [x22]
1006b7260:     	subs	x8, x8, #0x1
1006b7264:     	str	x8, [x22]
1006b7268:     	b.eq	0x1006b74a0 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x694>
1006b726c:     	ldr	q0, [sp, #0x10]
1006b7270:     	str	q0, [sp, #0x70]
1006b7274:     	ldr	x22, [sp, #0x20]
1006b7278:     	str	x22, [sp, #0x80]
1006b727c:     	cbz	x22, 0x1006b71b8 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x3ac>
1006b7280:     	ldr	x8, [x22, #0x18]
1006b7284:     	cmp	x8, x21
1006b7288:     	b.eq	0x1006b72dc <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x4d0>
1006b728c:     	mov	x0, x21
1006b7290:     	mov	x1, x25
1006b7294:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006b7298:     	str	x22, [x0, #0x10]
1006b729c:     	ldr	x8, [x22]
1006b72a0:     	add	x8, x8, #0x1
1006b72a4:     	str	x8, [x22]
1006b72a8:     	ldr	x8, [sp, #0x80]
1006b72ac:     	cbz	x8, 0x1006b72d8 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x4cc>
1006b72b0:     	ldr	x9, [x8]
1006b72b4:     	subs	x9, x9, #0x1
1006b72b8:     	str	x9, [x8]
1006b72bc:     	b.ne	0x1006b72d8 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x4cc>
1006b72c0:     	ldr	x9, [x8, #0x8]
1006b72c4:     	ldr	x9, [x9, #0x30]
1006b72c8:     	mov	x22, x0
1006b72cc:     	mov	x0, x8
1006b72d0:     	blr	x9
1006b72d4:     	mov	x0, x22
1006b72d8:     	str	x0, [sp, #0x80]
1006b72dc:     	str	x19, [sp]
1006b72e0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006b72e4:     	add	x1, x1, #0xb26
1006b72e8:     	mov	x0, x21
1006b72ec:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006b72f0:     	ldr	x0, [x28, #0x260]
1006b72f4:     	cmp	x21, x0
1006b72f8:     	b.ne	0x1006b731c <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x510>
1006b72fc:     	ldr	x8, [x0]
1006b7300:     	subs	x8, x8, #0x1
1006b7304:     	str	x8, [x0]
1006b7308:     	b.ne	0x1006b7318 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x50c>
1006b730c:     	ldr	x8, [x0, #0x8]
1006b7310:     	ldr	x8, [x8, #0x30]
1006b7314:     	blr	x8
1006b7318:     	str	xzr, [x28, #0x260]
1006b731c:     	ldr	x8, [x20, #0x38]
1006b7320:     	ldr	x9, [x8, #0x8]
1006b7324:     	ldp	x21, x9, [x9, #0x28]
1006b7328:     	str	x9, [x8, #0x8]
1006b732c:     	mov	w8, #-0x1               ; =-1
1006b7330:     	str	w8, [x21, #0x40]
1006b7334:     	ldr	x0, [x21, #0x10]
1006b7338:     	cbz	x0, 0x1006b7350 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x544>
1006b733c:     	str	xzr, [x21, #0x10]
1006b7340:     	ldr	x8, [x0]
1006b7344:     	subs	x8, x8, #0x1
1006b7348:     	str	x8, [x0]
1006b734c:     	b.eq	0x1006b7434 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x628>
1006b7350:     	ldr	x8, [x21]
1006b7354:     	subs	x8, x8, #0x1
1006b7358:     	str	x8, [x21]
1006b735c:     	b.eq	0x1006b7450 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x644>
1006b7360:     	str	xzr, [x21, #0x88]
1006b7364:     	ldr	x8, [x19]
1006b7368:     	subs	x8, x8, #0x1
1006b736c:     	str	x8, [x19]
1006b7370:     	b.eq	0x1006b7474 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x668>
1006b7374:     	ldr	x8, [sp, #0x80]
1006b7378:     	ldp	x0, x21, [x20, #0x60]
1006b737c:     	ldr	x19, [x20, #0x70]
1006b7380:     	ldr	q0, [sp, #0x70]
1006b7384:     	str	q0, [x20, #0x60]
1006b7388:     	str	x8, [x20, #0x70]
1006b738c:     	cbz	x0, 0x1006b73ac <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x5a0>
1006b7390:     	ldr	x8, [x0]
1006b7394:     	subs	x8, x8, #0x1
1006b7398:     	str	x8, [x0]
1006b739c:     	b.ne	0x1006b73ac <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x5a0>
1006b73a0:     	ldr	x8, [x0, #0x8]
1006b73a4:     	ldr	x8, [x8, #0x30]
1006b73a8:     	blr	x8
1006b73ac:     	cbz	x21, 0x1006b73d0 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x5c4>
1006b73b0:     	ldr	x8, [x21]
1006b73b4:     	subs	x8, x8, #0x1
1006b73b8:     	str	x8, [x21]
1006b73bc:     	b.ne	0x1006b73d0 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x5c4>
1006b73c0:     	ldr	x8, [x21, #0x8]
1006b73c4:     	ldr	x8, [x8, #0x30]
1006b73c8:     	mov	x0, x21
1006b73cc:     	blr	x8
1006b73d0:     	mov	x25, #0x0               ; =0
1006b73d4:     	cbz	x19, 0x1006b73f8 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x5ec>
1006b73d8:     	ldr	x8, [x19]
1006b73dc:     	subs	x8, x8, #0x1
1006b73e0:     	str	x8, [x19]
1006b73e4:     	b.ne	0x1006b73f8 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x5ec>
1006b73e8:     	ldr	x8, [x19, #0x8]
1006b73ec:     	ldr	x8, [x8, #0x30]
1006b73f0:     	mov	x0, x19
1006b73f4:     	blr	x8
1006b73f8:     	ldur	x8, [x29, #-0x60]
1006b73fc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b7400:     	ldr	x9, [x9, #0x10]
1006b7404:     	ldr	x9, [x9]
1006b7408:     	cmp	x9, x8
1006b740c:     	b.ne	0x1006b7910 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0xb04>
1006b7410:     	mov	x0, x25
1006b7414:     	ldp	x29, x30, [sp, #0x110]
1006b7418:     	ldp	x20, x19, [sp, #0x100]
1006b741c:     	ldp	x22, x21, [sp, #0xf0]
1006b7420:     	ldp	x24, x23, [sp, #0xe0]
1006b7424:     	ldp	x26, x25, [sp, #0xd0]
1006b7428:     	ldp	x28, x27, [sp, #0xc0]
1006b742c:     	add	sp, sp, #0x120
1006b7430:     	ret
1006b7434:     	ldr	x8, [x0, #0x8]
1006b7438:     	ldr	x8, [x8, #0x30]
1006b743c:     	blr	x8
1006b7440:     	ldr	x8, [x21]
1006b7444:     	subs	x8, x8, #0x1
1006b7448:     	str	x8, [x21]
1006b744c:     	b.ne	0x1006b7360 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x554>
1006b7450:     	ldr	x8, [x21, #0x8]
1006b7454:     	ldr	x8, [x8, #0x30]
1006b7458:     	mov	x0, x21
1006b745c:     	blr	x8
1006b7460:     	str	xzr, [x21, #0x88]
1006b7464:     	ldr	x8, [x19]
1006b7468:     	subs	x8, x8, #0x1
1006b746c:     	str	x8, [x19]
1006b7470:     	b.ne	0x1006b7374 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x568>
1006b7474:     	ldr	x8, [x19, #0x8]
1006b7478:     	ldr	x8, [x8, #0x30]
1006b747c:     	mov	x0, x19
1006b7480:     	blr	x8
1006b7484:     	b	0x1006b7374 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x568>
1006b7488:     	ldr	x8, [x23, #0x8]
1006b748c:     	ldr	x8, [x8, #0x30]
1006b7490:     	mov	x0, x23
1006b7494:     	blr	x8
1006b7498:     	cbnz	x22, 0x1006b725c <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x450>
1006b749c:     	b	0x1006b726c <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x460>
1006b74a0:     	ldr	x8, [x22, #0x8]
1006b74a4:     	ldr	x8, [x8, #0x30]
1006b74a8:     	mov	x0, x22
1006b74ac:     	blr	x8
1006b74b0:     	ldr	q0, [sp, #0x10]
1006b74b4:     	str	q0, [sp, #0x70]
1006b74b8:     	ldr	x22, [sp, #0x20]
1006b74bc:     	str	x22, [sp, #0x80]
1006b74c0:     	cbnz	x22, 0x1006b7280 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x474>
1006b74c4:     	b	0x1006b71b8 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x3ac>
1006b74c8:     	ldr	q0, [x20, #0x60]
1006b74cc:     	str	q0, [sp, #0x70]
1006b74d0:     	ldr	x8, [x20, #0x70]
1006b74d4:     	str	x8, [sp, #0x80]
1006b74d8:     	stp	xzr, xzr, [x20, #0x68]
1006b74dc:     	str	xzr, [x20, #0x60]
1006b74e0:     	ldr	x8, [x25]
1006b74e4:     	subs	x8, x8, #0x1
1006b74e8:     	str	x8, [x25]
1006b74ec:     	b.ne	0x1006b751c <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x710>
1006b74f0:     	ldr	x8, [x25, #0x8]
1006b74f4:     	ldr	x8, [x8, #0x30]
1006b74f8:     	mov	x0, x25
1006b74fc:     	blr	x8
1006b7500:     	b	0x1006b751c <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x710>
1006b7504:     	ldr	q0, [x20, #0x60]
1006b7508:     	str	q0, [sp, #0x70]
1006b750c:     	ldr	x8, [x20, #0x70]
1006b7510:     	str	x8, [sp, #0x80]
1006b7514:     	stp	xzr, xzr, [x20, #0x68]
1006b7518:     	str	xzr, [x20, #0x60]
1006b751c:     	ldr	q0, [sp, #0x70]
1006b7520:     	str	q0, [sp, #0x50]
1006b7524:     	ldr	x8, [sp, #0x80]
1006b7528:     	str	x8, [sp, #0x60]
1006b752c:     	stp	xzr, xzr, [sp, #0x78]
1006b7530:     	str	xzr, [sp, #0x70]
1006b7534:     	ldr	x26, [x20, #0x140]
1006b7538:     	cbz	x26, 0x1006b7548 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x73c>
1006b753c:     	ldr	x8, [x26]
1006b7540:     	add	x8, x8, #0x1
1006b7544:     	str	x8, [x26]
1006b7548:     	ldr	x25, [sp, #0x60]
1006b754c:     	mov	x0, x21
1006b7550:     	mov	w1, #0xe                ; =14
1006b7554:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006b7558:     	cbz	x25, 0x1006b7580 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x774>
1006b755c:     	str	x25, [x0, #0x10]
1006b7560:     	ldr	x8, [x25]
1006b7564:     	cbnz	x8, 0x1006b7580 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x774>
1006b7568:     	ldr	x8, [x25, #0x8]
1006b756c:     	ldr	x8, [x8, #0x30]
1006b7570:     	mov	x27, x0
1006b7574:     	mov	x0, x25
1006b7578:     	blr	x8
1006b757c:     	mov	x0, x27
1006b7580:     	str	x0, [sp, #0x60]
1006b7584:     	add	x1, sp, #0x50
1006b7588:     	mov	x0, x20
1006b758c:     	bl	0x1006b7914 <_PUBLISH_CURRENT_EXCEPTION>
1006b7590:     	ldr	x8, [x20, #0x140]
1006b7594:     	ldr	x1, [x8, #0x8]
1006b7598:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b759c:     	ldr	x8, [x8, #0xc0]
1006b75a0:     	ldr	x2, [x8]
1006b75a4:     	mov	x0, x20
1006b75a8:     	bl	0x1006b7a54 <_EXCEPTION_MATCH_BOOL>
1006b75ac:     	mov	x27, x0
1006b75b0:     	cbz	w0, 0x1006b7658 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x84c>
1006b75b4:     	str	w27, [sp, #0xc]
1006b75b8:     	ldr	x8, [x20, #0x140]
1006b75bc:     	ldr	x9, [x8, #0x8]
1006b75c0:     	ldr	x10, [x8, #0x28]
1006b75c4:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b75c8:     	ldr	x25, [x25, #0x388]
1006b75cc:     	cmp	x10, #0x0
1006b75d0:     	csel	x10, x25, x10, eq
1006b75d4:     	mov	w11, #0xd               ; =13
1006b75d8:     	str	w11, [x21, #0x28]
1006b75dc:     	stp	x9, x8, [x29, #-0x80]
1006b75e0:     	stur	x10, [x29, #-0x70]
1006b75e4:     	sub	x2, x29, #0x80
1006b75e8:     	mov	x0, x20
1006b75ec:     	mov	x1, x22
1006b75f0:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006b75f4:     	cbz	x0, 0x1006b7678 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x86c>
1006b75f8:     	mov	x27, x0
1006b75fc:     	bl	0x1006b7b78 <_CHECK_IF_TRUE>
1006b7600:     	mov	x28, x0
1006b7604:     	ldr	x8, [x27]
1006b7608:     	subs	x8, x8, #0x1
1006b760c:     	str	x8, [x27]
1006b7610:     	b.ne	0x1006b7624 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x818>
1006b7614:     	ldr	x8, [x27, #0x8]
1006b7618:     	ldr	x8, [x8, #0x30]
1006b761c:     	mov	x0, x27
1006b7620:     	blr	x8
1006b7624:     	cbz	w28, 0x1006b769c <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x890>
1006b7628:     	cmn	w28, #0x1
1006b762c:     	ldr	w27, [sp, #0xc]
1006b7630:     	b.ne	0x1006b7784 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x978>
1006b7634:     	ldr	q0, [x20, #0x60]
1006b7638:     	str	q0, [sp, #0x70]
1006b763c:     	ldr	x8, [x20, #0x70]
1006b7640:     	str	x8, [sp, #0x80]
1006b7644:     	stp	xzr, xzr, [x20, #0x68]
1006b7648:     	str	xzr, [x20, #0x60]
1006b764c:     	mov	w25, #0xd               ; =13
1006b7650:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b7654:     	b	0x1006b76d4 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x8c8>
1006b7658:     	add	x1, sp, #0x70
1006b765c:     	mov	x0, x20
1006b7660:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006b7664:     	tbz	w0, #0x0, 0x1006b78ec <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0xae0>
1006b7668:     	mov	w25, #0x0               ; =0
1006b766c:     	ldr	x8, [sp, #0x80]
1006b7670:     	cbnz	x8, 0x1006b76c0 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x8b4>
1006b7674:     	b	0x1006b76d4 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x8c8>
1006b7678:     	ldr	q0, [x20, #0x60]
1006b767c:     	str	q0, [sp, #0x70]
1006b7680:     	ldr	x8, [x20, #0x70]
1006b7684:     	str	x8, [sp, #0x80]
1006b7688:     	stp	xzr, xzr, [x20, #0x68]
1006b768c:     	str	xzr, [x20, #0x60]
1006b7690:     	mov	w25, #0xd               ; =13
1006b7694:     	ldr	w27, [sp, #0xc]
1006b7698:     	b	0x1006b76d4 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x8c8>
1006b769c:     	add	x1, sp, #0x70
1006b76a0:     	mov	x0, x20
1006b76a4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006b76a8:     	ldr	w27, [sp, #0xc]
1006b76ac:     	tbz	w0, #0x0, 0x1006b78fc <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0xaf0>
1006b76b0:     	mov	w25, #0x0               ; =0
1006b76b4:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b76b8:     	ldr	x8, [sp, #0x80]
1006b76bc:     	cbz	x8, 0x1006b76d4 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x8c8>
1006b76c0:     	ldr	x9, [x8, #0x18]
1006b76c4:     	cmp	x9, x21
1006b76c8:     	b.ne	0x1006b76d4 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x8c8>
1006b76cc:     	ldr	w8, [x8, #0x24]
1006b76d0:     	str	w8, [x21, #0x28]
1006b76d4:     	ldr	q0, [sp, #0x70]
1006b76d8:     	stur	q0, [x29, #-0x80]
1006b76dc:     	ldr	x8, [sp, #0x80]
1006b76e0:     	stur	x8, [x29, #-0x70]
1006b76e4:     	stp	xzr, xzr, [sp, #0x78]
1006b76e8:     	str	xzr, [sp, #0x70]
1006b76ec:     	ldr	x0, [x20, #0x140]
1006b76f0:     	str	x26, [x20, #0x140]
1006b76f4:     	cbz	x0, 0x1006b7714 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x908>
1006b76f8:     	ldr	x8, [x0]
1006b76fc:     	subs	x8, x8, #0x1
1006b7700:     	str	x8, [x0]
1006b7704:     	b.ne	0x1006b7714 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x908>
1006b7708:     	ldr	x8, [x0, #0x8]
1006b770c:     	ldr	x8, [x8, #0x30]
1006b7710:     	blr	x8
1006b7714:     	ldur	q0, [x29, #-0x80]
1006b7718:     	str	q0, [sp, #0x30]
1006b771c:     	ldur	x8, [x29, #-0x70]
1006b7720:     	str	x8, [sp, #0x40]
1006b7724:     	stp	xzr, xzr, [sp, #0x78]
1006b7728:     	str	xzr, [sp, #0x70]
1006b772c:     	cbz	w27, 0x1006b7744 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x938>
1006b7730:     	ldur	q0, [x29, #-0x80]
1006b7734:     	str	q0, [sp, #0x70]
1006b7738:     	ldur	x8, [x29, #-0x70]
1006b773c:     	str	x8, [sp, #0x80]
1006b7740:     	b	0x1006b720c <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x400>
1006b7744:     	mov	w8, #0xd                ; =13
1006b7748:     	str	w8, [x21, #0x28]
1006b774c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b7750:     	ldr	x2, [x8, #0x2c8]
1006b7754:     	mov	x0, x20
1006b7758:     	mov	x1, x22
1006b775c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006b7760:     	cbz	x0, 0x1006b7804 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x9f8>
1006b7764:     	ldr	x8, [x0]
1006b7768:     	subs	x8, x8, #0x1
1006b776c:     	str	x8, [x0]
1006b7770:     	b.ne	0x1006b7730 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x924>
1006b7774:     	ldr	x8, [x0, #0x8]
1006b7778:     	ldr	x8, [x8, #0x30]
1006b777c:     	blr	x8
1006b7780:     	b	0x1006b7730 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x924>
1006b7784:     	ldr	x0, [x20, #0x140]
1006b7788:     	str	x26, [x20, #0x140]
1006b778c:     	cbz	x0, 0x1006b77ac <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x9a0>
1006b7790:     	ldr	x8, [x0]
1006b7794:     	subs	x8, x8, #0x1
1006b7798:     	str	x8, [x0]
1006b779c:     	b.ne	0x1006b77ac <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x9a0>
1006b77a0:     	ldr	x8, [x0, #0x8]
1006b77a4:     	ldr	x8, [x8, #0x30]
1006b77a8:     	blr	x8
1006b77ac:     	ldr	x0, [x20, #0x38]
1006b77b0:     	bl	0x1006b66d8 <_popFrameStack>
1006b77b4:     	ldr	x8, [x24]
1006b77b8:     	subs	x8, x8, #0x1
1006b77bc:     	str	x8, [x24]
1006b77c0:     	b.eq	0x1006b7898 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0xa8c>
1006b77c4:     	ldr	x8, [x23]
1006b77c8:     	subs	x8, x8, #0x1
1006b77cc:     	str	x8, [x23]
1006b77d0:     	b.eq	0x1006b78b8 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0xaac>
1006b77d4:     	ldr	x8, [x22]
1006b77d8:     	subs	x8, x8, #0x1
1006b77dc:     	str	x8, [x22]
1006b77e0:     	b.eq	0x1006b78d8 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0xacc>
1006b77e4:     	ldr	x8, [x25]
1006b77e8:     	add	x8, x8, #0x1
1006b77ec:     	str	x8, [x25]
1006b77f0:     	ldr	x8, [x19]
1006b77f4:     	subs	x8, x8, #0x1
1006b77f8:     	str	x8, [x19]
1006b77fc:     	b.ne	0x1006b73f8 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x5ec>
1006b7800:     	b	0x1006b73e8 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x5dc>
1006b7804:     	ldr	q0, [x20, #0x60]
1006b7808:     	str	q0, [sp, #0x70]
1006b780c:     	ldr	x8, [x20, #0x70]
1006b7810:     	str	x8, [sp, #0x80]
1006b7814:     	stp	xzr, xzr, [x20, #0x68]
1006b7818:     	str	xzr, [x20, #0x60]
1006b781c:     	add	x0, sp, #0x30
1006b7820:     	bl	0x1006b7c38 <_RELEASE_ERROR_OCCURRED_STATE>
1006b7824:     	b	0x1006b7208 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x3fc>
1006b7828:     	ldr	x8, [x0, #0x8]
1006b782c:     	ldr	x8, [x8, #0x30]
1006b7830:     	blr	x8
1006b7834:     	ldr	x8, [x24]
1006b7838:     	subs	x8, x8, #0x1
1006b783c:     	str	x8, [x24]
1006b7840:     	b.ne	0x1006b70e4 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x2d8>
1006b7844:     	ldr	x8, [x24, #0x8]
1006b7848:     	ldr	x8, [x8, #0x30]
1006b784c:     	mov	x0, x24
1006b7850:     	blr	x8
1006b7854:     	ldr	x8, [x23]
1006b7858:     	subs	x8, x8, #0x1
1006b785c:     	str	x8, [x23]
1006b7860:     	b.ne	0x1006b70f4 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x2e8>
1006b7864:     	ldr	x8, [x23, #0x8]
1006b7868:     	ldr	x8, [x8, #0x30]
1006b786c:     	mov	x0, x23
1006b7870:     	blr	x8
1006b7874:     	ldr	x8, [x22]
1006b7878:     	subs	x8, x8, #0x1
1006b787c:     	str	x8, [x22]
1006b7880:     	b.ne	0x1006b7104 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x2f8>
1006b7884:     	ldr	x8, [x22, #0x8]
1006b7888:     	ldr	x8, [x8, #0x30]
1006b788c:     	mov	x0, x22
1006b7890:     	blr	x8
1006b7894:     	b	0x1006b7104 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x2f8>
1006b7898:     	ldr	x8, [x24, #0x8]
1006b789c:     	ldr	x8, [x8, #0x30]
1006b78a0:     	mov	x0, x24
1006b78a4:     	blr	x8
1006b78a8:     	ldr	x8, [x23]
1006b78ac:     	subs	x8, x8, #0x1
1006b78b0:     	str	x8, [x23]
1006b78b4:     	b.ne	0x1006b77d4 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x9c8>
1006b78b8:     	ldr	x8, [x23, #0x8]
1006b78bc:     	ldr	x8, [x8, #0x30]
1006b78c0:     	mov	x0, x23
1006b78c4:     	blr	x8
1006b78c8:     	ldr	x8, [x22]
1006b78cc:     	subs	x8, x8, #0x1
1006b78d0:     	str	x8, [x22]
1006b78d4:     	b.ne	0x1006b77e4 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x9d8>
1006b78d8:     	ldr	x8, [x22, #0x8]
1006b78dc:     	ldr	x8, [x8, #0x30]
1006b78e0:     	mov	x0, x22
1006b78e4:     	blr	x8
1006b78e8:     	b	0x1006b77e4 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x9d8>
1006b78ec:     	mov	w25, #0xd               ; =13
1006b78f0:     	ldr	x8, [sp, #0x80]
1006b78f4:     	cbnz	x8, 0x1006b76c0 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x8b4>
1006b78f8:     	b	0x1006b76d4 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x8c8>
1006b78fc:     	mov	w25, #0xd               ; =13
1006b7900:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b7904:     	ldr	x8, [sp, #0x80]
1006b7908:     	cbnz	x8, 0x1006b76c0 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x8b4>
1006b790c:     	b	0x1006b76d4 <_impl_backend$services$canvas_collaboration$events$$$function__2_read+0x8c8>
1006b7910:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001006b7da0 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish>:
1006b7da0:     	sub	sp, sp, #0x170
1006b7da4:     	stp	x28, x27, [sp, #0x110]
1006b7da8:     	stp	x26, x25, [sp, #0x120]
1006b7dac:     	stp	x24, x23, [sp, #0x130]
1006b7db0:     	stp	x22, x21, [sp, #0x140]
1006b7db4:     	stp	x20, x19, [sp, #0x150]
1006b7db8:     	stp	x29, x30, [sp, #0x160]
1006b7dbc:     	add	x29, sp, #0x160
1006b7dc0:     	mov	x23, x0
1006b7dc4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b7dc8:     	ldr	x8, [x8, #0x10]
1006b7dcc:     	ldr	x8, [x8]
1006b7dd0:     	stur	x8, [x29, #-0x60]
1006b7dd4:     	ldp	x22, x21, [x2]
1006b7dd8:     	ldp	x20, x19, [x2, #0x10]
1006b7ddc:     	stp	xzr, xzr, [x29, #-0xa0]
1006b7de0:     	stur	xzr, [x29, #-0x90]
1006b7de4:     	adrp	x26, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b7de8:     	ldr	x24, [x26, #0x268]
1006b7dec:     	cbz	x24, 0x1006b7e2c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x8c>
1006b7df0:     	ldr	x8, [x24]
1006b7df4:     	cmp	x8, #0x2
1006b7df8:     	b.lt	0x1006b7e08 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x68>
1006b7dfc:     	sub	x8, x8, #0x1
1006b7e00:     	str	x8, [x24]
1006b7e04:     	b	0x1006b7e2c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x8c>
1006b7e08:     	ldr	x9, [x24, #0x10]
1006b7e0c:     	cbz	x9, 0x1006b7e54 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xb4>
1006b7e10:     	subs	x8, x8, #0x1
1006b7e14:     	str	x8, [x24]
1006b7e18:     	b.ne	0x1006b7e2c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x8c>
1006b7e1c:     	ldr	x8, [x24, #0x8]
1006b7e20:     	ldr	x8, [x8, #0x30]
1006b7e24:     	mov	x0, x24
1006b7e28:     	blr	x8
1006b7e2c:     	adrp	x25, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b7e30:     	add	x25, x25, #0x238
1006b7e34:     	ldr	x1, [x25]
1006b7e38:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006b7e3c:     	ldr	x2, [x8, #0x960]
1006b7e40:     	mov	x0, x23
1006b7e44:     	mov	w3, #0x20               ; =32
1006b7e48:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006b7e4c:     	mov	x24, x0
1006b7e50:     	str	x0, [x25, #0x30]
1006b7e54:     	ldr	x9, [x23, #0x38]
1006b7e58:     	add	x10, x24, #0x58
1006b7e5c:     	ldr	x8, [x9, #0x8]
1006b7e60:     	str	x8, [x24, #0x88]
1006b7e64:     	str	x10, [x9, #0x8]
1006b7e68:     	cbz	x8, 0x1006b7eb4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x114>
1006b7e6c:     	ldrb	w9, [x8, #0x45]
1006b7e70:     	cmp	w9, #0x1
1006b7e74:     	b.eq	0x1006b7e94 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xf4>
1006b7e78:     	ldr	x9, [x8, #0x38]
1006b7e7c:     	ldr	x10, [x8, #0x20]
1006b7e80:     	ldrsw	x11, [x10, #0xa8]
1006b7e84:     	add	x10, x10, x11, lsl #1
1006b7e88:     	add	x10, x10, #0xb8
1006b7e8c:     	cmp	x9, x10
1006b7e90:     	b.lo	0x1006b7eb4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x114>
1006b7e94:     	ldr	x9, [x24, #0x80]
1006b7e98:     	cbz	x9, 0x1006b7eb4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x114>
1006b7e9c:     	ldr	x8, [x8, #0x28]
1006b7ea0:     	str	x8, [x9, #0x10]
1006b7ea4:     	cbz	x8, 0x1006b7eb4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x114>
1006b7ea8:     	ldr	x9, [x8]
1006b7eac:     	add	x9, x9, #0x1
1006b7eb0:     	str	x9, [x8]
1006b7eb4:     	str	wzr, [x24, #0x40]
1006b7eb8:     	ldr	x8, [x24]
1006b7ebc:     	add	x8, x8, #0x1
1006b7ec0:     	str	x8, [x24]
1006b7ec4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b7ec8:     	ldr	x2, [x8, #0x2a0]
1006b7ecc:     	mov	x0, x23
1006b7ed0:     	mov	x1, x22
1006b7ed4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b7ed8:     	cbz	x0, 0x1006b7f88 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1e8>
1006b7edc:     	mov	x27, x0
1006b7ee0:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006b7ee4:     	add	x28, x28, #0xf78
1006b7ee8:     	ldr	x2, [x28, #0xb0]
1006b7eec:     	mov	x0, x23
1006b7ef0:     	mov	x1, x27
1006b7ef4:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006b7ef8:     	mov	x25, x0
1006b7efc:     	cbz	x0, 0x1006b8008 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x268>
1006b7f00:     	mov	w8, #0x11               ; =17
1006b7f04:     	str	w8, [x24, #0x28]
1006b7f08:     	mov	x0, x23
1006b7f0c:     	mov	x1, x25
1006b7f10:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006b7f14:     	ldr	x8, [x25]
1006b7f18:     	subs	x8, x8, #0x1
1006b7f1c:     	str	x8, [x25]
1006b7f20:     	b.eq	0x1006b7fdc <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x23c>
1006b7f24:     	cbz	x0, 0x1006b8004 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x264>
1006b7f28:     	str	x0, [sp, #0x38]
1006b7f2c:     	ldr	x2, [x28, #0xb8]
1006b7f30:     	mov	x0, x23
1006b7f34:     	mov	x1, x27
1006b7f38:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006b7f3c:     	mov	x25, x0
1006b7f40:     	cbz	x0, 0x1006b857c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x7dc>
1006b7f44:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b7f48:     	ldr	x0, [x8, #0x2d0]
1006b7f4c:     	mov	x1, x21
1006b7f50:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
1006b7f54:     	cmp	w0, #0x1
1006b7f58:     	str	x25, [sp, #0x30]
1006b7f5c:     	b.eq	0x1006b8028 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x288>
1006b7f60:     	cmn	w0, #0x1
1006b7f64:     	b.ne	0x1006b813c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x39c>
1006b7f68:     	ldr	q0, [x23, #0x60]
1006b7f6c:     	stur	q0, [x29, #-0xa0]
1006b7f70:     	ldr	x8, [x23, #0x70]
1006b7f74:     	stur	x8, [x29, #-0x90]
1006b7f78:     	stp	xzr, xzr, [x23, #0x68]
1006b7f7c:     	str	xzr, [x23, #0x60]
1006b7f80:     	mov	w1, #0x12               ; =18
1006b7f84:     	b	0x1006b833c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x59c>
1006b7f88:     	ldr	q0, [x23, #0x60]
1006b7f8c:     	stur	q0, [x29, #-0xa0]
1006b7f90:     	ldr	x8, [x23, #0x70]
1006b7f94:     	stur	x8, [x29, #-0x90]
1006b7f98:     	stp	xzr, xzr, [x23, #0x68]
1006b7f9c:     	str	xzr, [x23, #0x60]
1006b7fa0:     	str	x8, [sp, #0x50]
1006b7fa4:     	ldur	q0, [x29, #-0xa0]
1006b7fa8:     	str	q0, [sp, #0x40]
1006b7fac:     	mov	w28, #0x11              ; =17
1006b7fb0:     	ldr	q0, [sp, #0x40]
1006b7fb4:     	stur	q0, [x29, #-0xa0]
1006b7fb8:     	mov	x25, x8
1006b7fbc:     	stur	x8, [x29, #-0x90]
1006b7fc0:     	cbnz	x8, 0x1006b8828 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xa88>
1006b7fc4:     	mov	x0, x24
1006b7fc8:     	mov	x1, x28
1006b7fcc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006b7fd0:     	ldur	x8, [x29, #-0x90]
1006b7fd4:     	cbnz	x8, 0x1006b8858 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xab8>
1006b7fd8:     	b	0x1006b8880 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xae0>
1006b7fdc:     	ldr	x8, [x25, #0x8]
1006b7fe0:     	ldr	x8, [x8, #0x30]
1006b7fe4:     	mov	x26, x28
1006b7fe8:     	mov	x28, x0
1006b7fec:     	mov	x0, x25
1006b7ff0:     	blr	x8
1006b7ff4:     	mov	x0, x28
1006b7ff8:     	mov	x28, x26
1006b7ffc:     	adrp	x26, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b8000:     	cbnz	x0, 0x1006b7f28 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x188>
1006b8004:     	mov	x25, #0x0               ; =0
1006b8008:     	ldr	q0, [x23, #0x60]
1006b800c:     	stur	q0, [x29, #-0xa0]
1006b8010:     	ldr	x8, [x23, #0x70]
1006b8014:     	stur	x8, [x29, #-0x90]
1006b8018:     	stp	xzr, xzr, [x23, #0x68]
1006b801c:     	str	xzr, [x23, #0x60]
1006b8020:     	mov	w28, #0x11              ; =17
1006b8024:     	b	0x1006b8798 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x9f8>
1006b8028:     	adrp	x25, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b802c:     	ldr	x2, [x25, #0x2b0]
1006b8030:     	mov	x0, x23
1006b8034:     	mov	x1, x22
1006b8038:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b803c:     	cbz	x0, 0x1006b817c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x3dc>
1006b8040:     	str	x0, [sp, #0x28]
1006b8044:     	str	x0, [sp, #0xa0]
1006b8048:     	ldr	x1, [x28, #0x18]
1006b804c:     	add	x0, sp, #0xa0
1006b8050:     	bl	0x102579a8c <_INPLACE_OPERATION_ADD_OBJECT_LONG>
1006b8054:     	tbz	w0, #0x0, 0x1006b82dc <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x53c>
1006b8058:     	ldr	x28, [sp, #0xa0]
1006b805c:     	ldr	x2, [x25, #0x2b0]
1006b8060:     	mov	x0, x23
1006b8064:     	mov	x1, x22
1006b8068:     	mov	x3, x28
1006b806c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006b8070:     	tbz	w0, #0x0, 0x1006b82d8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x538>
1006b8074:     	ldr	x8, [x28]
1006b8078:     	subs	x8, x8, #0x1
1006b807c:     	str	x8, [x28]
1006b8080:     	b.ne	0x1006b8094 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x2f4>
1006b8084:     	ldr	x8, [x28, #0x8]
1006b8088:     	ldr	x8, [x8, #0x30]
1006b808c:     	mov	x0, x28
1006b8090:     	blr	x8
1006b8094:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b8098:     	ldr	x2, [x8, #0x2a0]
1006b809c:     	mov	x0, x23
1006b80a0:     	mov	x1, x22
1006b80a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b80a8:     	cbz	x0, 0x1006b8678 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x8d8>
1006b80ac:     	mov	x28, x0
1006b80b0:     	mov	w8, #0x1f               ; =31
1006b80b4:     	str	w8, [x24, #0x28]
1006b80b8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b80bc:     	ldr	x2, [x8, #0x2f0]
1006b80c0:     	mov	x0, x23
1006b80c4:     	mov	x1, x28
1006b80c8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006b80cc:     	ldr	x8, [x28]
1006b80d0:     	subs	x8, x8, #0x1
1006b80d4:     	str	x8, [x28]
1006b80d8:     	b.ne	0x1006b80f4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x354>
1006b80dc:     	ldr	x8, [x28, #0x8]
1006b80e0:     	ldr	x8, [x8, #0x30]
1006b80e4:     	mov	x25, x0
1006b80e8:     	mov	x0, x28
1006b80ec:     	blr	x8
1006b80f0:     	mov	x0, x25
1006b80f4:     	cbz	x0, 0x1006b8678 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x8d8>
1006b80f8:     	ldr	x8, [x0]
1006b80fc:     	subs	x8, x8, #0x1
1006b8100:     	str	x8, [x0]
1006b8104:     	b.ne	0x1006b8114 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x374>
1006b8108:     	ldr	x8, [x0, #0x8]
1006b810c:     	ldr	x8, [x8, #0x30]
1006b8110:     	blr	x8
1006b8114:     	mov	w8, #0x11               ; =17
1006b8118:     	str	w8, [x24, #0x28]
1006b811c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b8120:     	ldr	x2, [x8, #0x2c8]
1006b8124:     	mov	x0, x23
1006b8128:     	ldr	x25, [sp, #0x30]
1006b812c:     	mov	x1, x25
1006b8130:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006b8134:     	cbnz	x0, 0x1006b8b54 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xdb4>
1006b8138:     	b	0x1006b857c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x7dc>
1006b813c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b8140:     	ldr	x1, [x8, #0x2b0]
1006b8144:     	mov	x0, x21
1006b8148:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
1006b814c:     	cmp	w0, #0x1
1006b8150:     	b.eq	0x1006b8198 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x3f8>
1006b8154:     	cmn	w0, #0x1
1006b8158:     	b.ne	0x1006b829c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x4fc>
1006b815c:     	ldr	q0, [x23, #0x60]
1006b8160:     	stur	q0, [x29, #-0xa0]
1006b8164:     	ldr	x8, [x23, #0x70]
1006b8168:     	stur	x8, [x29, #-0x90]
1006b816c:     	stp	xzr, xzr, [x23, #0x68]
1006b8170:     	str	xzr, [x23, #0x60]
1006b8174:     	mov	w1, #0x14               ; =20
1006b8178:     	b	0x1006b833c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x59c>
1006b817c:     	ldr	q0, [x23, #0x60]
1006b8180:     	stur	q0, [x29, #-0xa0]
1006b8184:     	ldr	x8, [x23, #0x70]
1006b8188:     	stur	x8, [x29, #-0x90]
1006b818c:     	stp	xzr, xzr, [x23, #0x68]
1006b8190:     	str	xzr, [x23, #0x60]
1006b8194:     	b	0x1006b8338 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x598>
1006b8198:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b819c:     	ldr	x2, [x8, #0x2c0]
1006b81a0:     	mov	x0, x23
1006b81a4:     	mov	x1, x22
1006b81a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b81ac:     	cbz	x0, 0x1006b827c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x4dc>
1006b81b0:     	mov	x28, x0
1006b81b4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006b81b8:     	add	x8, x8, #0xf78
1006b81bc:     	ldr	x2, [x8, #0x160]
1006b81c0:     	mov	x0, x23
1006b81c4:     	mov	x1, x28
1006b81c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b81cc:     	mov	x25, x0
1006b81d0:     	ldr	x8, [x28]
1006b81d4:     	subs	x8, x8, #0x1
1006b81d8:     	str	x8, [x28]
1006b81dc:     	b.ne	0x1006b81f0 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x450>
1006b81e0:     	ldr	x8, [x28, #0x8]
1006b81e4:     	ldr	x8, [x8, #0x30]
1006b81e8:     	mov	x0, x28
1006b81ec:     	blr	x8
1006b81f0:     	cbz	x25, 0x1006b827c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x4dc>
1006b81f4:     	mov	w8, #0x15               ; =21
1006b81f8:     	str	w8, [x24, #0x28]
1006b81fc:     	mov	x0, x23
1006b8200:     	mov	x1, x25
1006b8204:     	mov	x2, x20
1006b8208:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006b820c:     	mov	x28, x0
1006b8210:     	ldr	x8, [x25]
1006b8214:     	subs	x8, x8, #0x1
1006b8218:     	str	x8, [x25]
1006b821c:     	b.ne	0x1006b8230 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x490>
1006b8220:     	ldr	x8, [x25, #0x8]
1006b8224:     	ldr	x8, [x8, #0x30]
1006b8228:     	mov	x0, x25
1006b822c:     	blr	x8
1006b8230:     	ldr	x25, [sp, #0x30]
1006b8234:     	cbz	x28, 0x1006b827c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x4dc>
1006b8238:     	mov	x0, x28
1006b823c:     	mov	x1, x19
1006b8240:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
1006b8244:     	mov	x9, x28
1006b8248:     	mov	x28, x0
1006b824c:     	ldr	x8, [x9]
1006b8250:     	subs	x8, x8, #0x1
1006b8254:     	str	x8, [x9]
1006b8258:     	b.ne	0x1006b826c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x4cc>
1006b825c:     	ldr	x8, [x9, #0x8]
1006b8260:     	ldr	x8, [x8, #0x30]
1006b8264:     	mov	x0, x9
1006b8268:     	blr	x8
1006b826c:     	cmp	w28, #0x1
1006b8270:     	b.eq	0x1006b84f8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x758>
1006b8274:     	cmn	w28, #0x1
1006b8278:     	b.ne	0x1006b8d6c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xfcc>
1006b827c:     	ldr	q0, [x23, #0x60]
1006b8280:     	stur	q0, [x29, #-0xa0]
1006b8284:     	ldr	x8, [x23, #0x70]
1006b8288:     	stur	x8, [x29, #-0x90]
1006b828c:     	stp	xzr, xzr, [x23, #0x68]
1006b8290:     	str	xzr, [x23, #0x60]
1006b8294:     	mov	w1, #0x15               ; =21
1006b8298:     	b	0x1006b833c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x59c>
1006b829c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b82a0:     	ldr	x0, [x8, #0x2e8]
1006b82a4:     	mov	x1, x21
1006b82a8:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
1006b82ac:     	cbz	w0, 0x1006b85c4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x824>
1006b82b0:     	cmn	w0, #0x1
1006b82b4:     	b.ne	0x1006b84f8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x758>
1006b82b8:     	ldr	q0, [x23, #0x60]
1006b82bc:     	stur	q0, [x29, #-0xa0]
1006b82c0:     	ldr	x8, [x23, #0x70]
1006b82c4:     	stur	x8, [x29, #-0x90]
1006b82c8:     	stp	xzr, xzr, [x23, #0x68]
1006b82cc:     	str	xzr, [x23, #0x60]
1006b82d0:     	mov	w1, #0x1b               ; =27
1006b82d4:     	b	0x1006b833c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x59c>
1006b82d8:     	str	x28, [sp, #0x28]
1006b82dc:     	ldr	q0, [x23, #0x60]
1006b82e0:     	stur	q0, [x29, #-0xa0]
1006b82e4:     	ldr	x8, [x23, #0x70]
1006b82e8:     	stur	x8, [x29, #-0x90]
1006b82ec:     	stp	xzr, xzr, [x23, #0x68]
1006b82f0:     	str	xzr, [x23, #0x60]
1006b82f4:     	ldur	q0, [x29, #-0xa0]
1006b82f8:     	str	q0, [sp, #0xa0]
1006b82fc:     	str	x8, [sp, #0xb0]
1006b8300:     	stp	xzr, xzr, [x29, #-0x98]
1006b8304:     	stur	xzr, [x29, #-0xa0]
1006b8308:     	ldr	x0, [sp, #0x28]
1006b830c:     	ldr	x8, [x0]
1006b8310:     	subs	x8, x8, #0x1
1006b8314:     	str	x8, [x0]
1006b8318:     	b.ne	0x1006b8328 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x588>
1006b831c:     	ldr	x8, [x0, #0x8]
1006b8320:     	ldr	x8, [x8, #0x30]
1006b8324:     	blr	x8
1006b8328:     	ldr	q0, [sp, #0xa0]
1006b832c:     	stur	q0, [x29, #-0xa0]
1006b8330:     	ldr	x8, [sp, #0xb0]
1006b8334:     	stur	x8, [x29, #-0x90]
1006b8338:     	mov	w1, #0x13               ; =19
1006b833c:     	ldur	q0, [x29, #-0xa0]
1006b8340:     	str	q0, [sp, #0x80]
1006b8344:     	ldur	x8, [x29, #-0x90]
1006b8348:     	str	x8, [sp, #0x90]
1006b834c:     	stp	xzr, xzr, [x29, #-0x98]
1006b8350:     	stur	xzr, [x29, #-0xa0]
1006b8354:     	ldr	x25, [x23, #0x140]
1006b8358:     	cbz	x25, 0x1006b8368 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x5c8>
1006b835c:     	ldr	x8, [x25]
1006b8360:     	add	x8, x8, #0x1
1006b8364:     	str	x8, [x25]
1006b8368:     	ldr	x26, [sp, #0x90]
1006b836c:     	mov	x0, x24
1006b8370:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006b8374:     	cbz	x26, 0x1006b8388 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x5e8>
1006b8378:     	str	x26, [x0, #0x10]
1006b837c:     	ldr	x8, [x26]
1006b8380:     	add	x8, x8, #0x1
1006b8384:     	str	x8, [x26]
1006b8388:     	ldr	x8, [sp, #0x90]
1006b838c:     	cbz	x8, 0x1006b83b8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x618>
1006b8390:     	ldr	x9, [x8]
1006b8394:     	subs	x9, x9, #0x1
1006b8398:     	str	x9, [x8]
1006b839c:     	b.ne	0x1006b83b8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x618>
1006b83a0:     	ldr	x9, [x8, #0x8]
1006b83a4:     	ldr	x9, [x9, #0x30]
1006b83a8:     	mov	x26, x0
1006b83ac:     	mov	x0, x8
1006b83b0:     	blr	x9
1006b83b4:     	mov	x0, x26
1006b83b8:     	str	x0, [sp, #0x90]
1006b83bc:     	add	x1, sp, #0x80
1006b83c0:     	mov	x0, x23
1006b83c4:     	bl	0x1006b7914 <_PUBLISH_CURRENT_EXCEPTION>
1006b83c8:     	ldr	x8, [x23, #0x140]
1006b83cc:     	ldr	x1, [x8, #0x8]
1006b83d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b83d4:     	ldr	x8, [x8, #0xc0]
1006b83d8:     	ldr	x2, [x8]
1006b83dc:     	mov	x0, x23
1006b83e0:     	bl	0x1006b7a54 <_EXCEPTION_MATCH_BOOL>
1006b83e4:     	str	w0, [sp, #0x28]
1006b83e8:     	cbz	w0, 0x1006b8480 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x6e0>
1006b83ec:     	ldr	x8, [x23, #0x140]
1006b83f0:     	ldr	x9, [x8, #0x8]
1006b83f4:     	ldr	x10, [x8, #0x28]
1006b83f8:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b83fc:     	ldr	x26, [x26, #0x388]
1006b8400:     	cmp	x10, #0x0
1006b8404:     	csel	x10, x26, x10, eq
1006b8408:     	mov	w11, #0x11              ; =17
1006b840c:     	str	w11, [x24, #0x28]
1006b8410:     	stp	x9, x8, [x29, #-0x80]
1006b8414:     	stur	x10, [x29, #-0x70]
1006b8418:     	sub	x2, x29, #0x80
1006b841c:     	mov	x0, x23
1006b8420:     	ldr	x1, [sp, #0x30]
1006b8424:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006b8428:     	cbz	x0, 0x1006b84a4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x704>
1006b842c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b8430:     	ldr	x8, [x8, #0x3a0]
1006b8434:     	cmp	x0, x8
1006b8438:     	b.eq	0x1006b84c8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x728>
1006b843c:     	mov	w28, #0x0               ; =0
1006b8440:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b8444:     	ldr	x8, [x8, #0x380]
1006b8448:     	cmp	x0, x8
1006b844c:     	b.eq	0x1006b84f0 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x750>
1006b8450:     	cmp	x0, x26
1006b8454:     	adrp	x26, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b8458:     	b.eq	0x1006b86a8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x908>
1006b845c:     	ldr	x8, [x0, #0x8]
1006b8460:     	ldr	x9, [x8, #0x60]
1006b8464:     	cbz	x9, 0x1006b84d4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x734>
1006b8468:     	ldr	x9, [x9, #0x48]
1006b846c:     	cbz	x9, 0x1006b84d4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x734>
1006b8470:     	str	x0, [sp, #0x20]
1006b8474:     	blr	x9
1006b8478:     	sxtw	x0, w0
1006b847c:     	b	0x1006b85b4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x814>
1006b8480:     	sub	x1, x29, #0xa0
1006b8484:     	mov	x0, x23
1006b8488:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006b848c:     	tbz	w0, #0x0, 0x1006b8f14 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1174>
1006b8490:     	mov	w28, #0x0               ; =0
1006b8494:     	adrp	x26, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b8498:     	ldur	x8, [x29, #-0x90]
1006b849c:     	cbnz	x8, 0x1006b870c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x96c>
1006b84a0:     	b	0x1006b8720 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x980>
1006b84a4:     	ldr	q0, [x23, #0x60]
1006b84a8:     	stur	q0, [x29, #-0xa0]
1006b84ac:     	ldr	x8, [x23, #0x70]
1006b84b0:     	stur	x8, [x29, #-0x90]
1006b84b4:     	stp	xzr, xzr, [x23, #0x68]
1006b84b8:     	str	xzr, [x23, #0x60]
1006b84bc:     	mov	w28, #0x11              ; =17
1006b84c0:     	adrp	x26, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b84c4:     	b	0x1006b8720 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x980>
1006b84c8:     	mov	w28, #0x1               ; =1
1006b84cc:     	adrp	x26, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b84d0:     	b	0x1006b86a8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x908>
1006b84d4:     	ldr	x9, [x8, #0x70]
1006b84d8:     	cbz	x9, 0x1006b859c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x7fc>
1006b84dc:     	ldr	x9, [x9]
1006b84e0:     	cbz	x9, 0x1006b859c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x7fc>
1006b84e4:     	str	x0, [sp, #0x20]
1006b84e8:     	blr	x9
1006b84ec:     	b	0x1006b85b4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x814>
1006b84f0:     	adrp	x26, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b84f4:     	b	0x1006b86a8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x908>
1006b84f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b84fc:     	ldr	x8, [x8, #0x388]
1006b8500:     	ldr	x9, [x8]
1006b8504:     	add	x9, x9, #0x1
1006b8508:     	str	x9, [x8]
1006b850c:     	mov	w8, #0x11               ; =17
1006b8510:     	str	w8, [x24, #0x28]
1006b8514:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b8518:     	ldr	x2, [x8, #0x2c8]
1006b851c:     	mov	x0, x23
1006b8520:     	mov	x1, x25
1006b8524:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006b8528:     	cbz	x0, 0x1006b857c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x7dc>
1006b852c:     	ldr	x8, [x0]
1006b8530:     	subs	x8, x8, #0x1
1006b8534:     	str	x8, [x0]
1006b8538:     	b.eq	0x1006b8cfc <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xf5c>
1006b853c:     	ldr	x8, [x27]
1006b8540:     	subs	x8, x8, #0x1
1006b8544:     	str	x8, [x27]
1006b8548:     	b.eq	0x1006b8d18 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xf78>
1006b854c:     	ldr	x0, [sp, #0x38]
1006b8550:     	ldr	x8, [x0]
1006b8554:     	subs	x8, x8, #0x1
1006b8558:     	str	x8, [x0]
1006b855c:     	b.eq	0x1006b8d3c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xf9c>
1006b8560:     	ldr	x8, [x25]
1006b8564:     	subs	x8, x8, #0x1
1006b8568:     	str	x8, [x25]
1006b856c:     	b.eq	0x1006b8d58 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xfb8>
1006b8570:     	ldr	x0, [x23, #0x38]
1006b8574:     	bl	0x1006b66d8 <_popFrameStack>
1006b8578:     	b	0x1006b8bc0 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xe20>
1006b857c:     	ldr	q0, [x23, #0x60]
1006b8580:     	stur	q0, [x29, #-0xa0]
1006b8584:     	ldr	x8, [x23, #0x70]
1006b8588:     	stur	x8, [x29, #-0x90]
1006b858c:     	stp	xzr, xzr, [x23, #0x68]
1006b8590:     	str	xzr, [x23, #0x60]
1006b8594:     	mov	w28, #0x11              ; =17
1006b8598:     	b	0x1006b8794 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x9f4>
1006b859c:     	ldr	x8, [x8, #0x68]
1006b85a0:     	cbz	x8, 0x1006b86a4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x904>
1006b85a4:     	ldr	x8, [x8]
1006b85a8:     	cbz	x8, 0x1006b86a4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x904>
1006b85ac:     	str	x0, [sp, #0x20]
1006b85b0:     	blr	x8
1006b85b4:     	cmp	x0, #0x0
1006b85b8:     	b.le	0x1006b8698 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x8f8>
1006b85bc:     	mov	w28, #0x1               ; =1
1006b85c0:     	b	0x1006b869c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x8fc>
1006b85c4:     	adrp	x25, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b85c8:     	ldr	x2, [x25, #0x2a8]
1006b85cc:     	mov	x0, x23
1006b85d0:     	mov	x1, x22
1006b85d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b85d8:     	cbz	x0, 0x1006b8cdc <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xf3c>
1006b85dc:     	str	x0, [sp, #0x28]
1006b85e0:     	str	x0, [sp, #0xa0]
1006b85e4:     	ldr	x1, [x28, #0x18]
1006b85e8:     	add	x0, sp, #0xa0
1006b85ec:     	bl	0x102579a8c <_INPLACE_OPERATION_ADD_OBJECT_LONG>
1006b85f0:     	tbz	w0, #0x0, 0x1006b8614 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x874>
1006b85f4:     	ldr	x28, [sp, #0xa0]
1006b85f8:     	ldr	x2, [x25, #0x2a8]
1006b85fc:     	mov	x0, x23
1006b8600:     	mov	x1, x22
1006b8604:     	mov	x3, x28
1006b8608:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006b860c:     	tbnz	w0, #0x0, 0x1006b8074 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x2d4>
1006b8610:     	str	x28, [sp, #0x28]
1006b8614:     	ldr	q0, [x23, #0x60]
1006b8618:     	stur	q0, [x29, #-0xa0]
1006b861c:     	ldr	x8, [x23, #0x70]
1006b8620:     	stur	x8, [x29, #-0x90]
1006b8624:     	stp	xzr, xzr, [x23, #0x68]
1006b8628:     	str	xzr, [x23, #0x60]
1006b862c:     	ldur	q0, [x29, #-0xa0]
1006b8630:     	str	q0, [sp, #0xa0]
1006b8634:     	str	x8, [sp, #0xb0]
1006b8638:     	stp	xzr, xzr, [x29, #-0x98]
1006b863c:     	stur	xzr, [x29, #-0xa0]
1006b8640:     	ldr	x0, [sp, #0x28]
1006b8644:     	ldr	x8, [x0]
1006b8648:     	subs	x8, x8, #0x1
1006b864c:     	str	x8, [x0]
1006b8650:     	b.ne	0x1006b8660 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x8c0>
1006b8654:     	ldr	x8, [x0, #0x8]
1006b8658:     	ldr	x8, [x8, #0x30]
1006b865c:     	blr	x8
1006b8660:     	ldr	q0, [sp, #0xa0]
1006b8664:     	stur	q0, [x29, #-0xa0]
1006b8668:     	ldr	x8, [sp, #0xb0]
1006b866c:     	stur	x8, [x29, #-0x90]
1006b8670:     	mov	w1, #0x1c               ; =28
1006b8674:     	b	0x1006b833c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x59c>
1006b8678:     	ldr	q0, [x23, #0x60]
1006b867c:     	stur	q0, [x29, #-0xa0]
1006b8680:     	ldr	x8, [x23, #0x70]
1006b8684:     	stur	x8, [x29, #-0x90]
1006b8688:     	stp	xzr, xzr, [x23, #0x68]
1006b868c:     	str	xzr, [x23, #0x60]
1006b8690:     	mov	w1, #0x1f               ; =31
1006b8694:     	b	0x1006b833c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x59c>
1006b8698:     	csetm	w28, ne
1006b869c:     	ldr	x0, [sp, #0x20]
1006b86a0:     	b	0x1006b86a8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x908>
1006b86a4:     	mov	w28, #0x1               ; =1
1006b86a8:     	ldr	x8, [x0]
1006b86ac:     	subs	x8, x8, #0x1
1006b86b0:     	str	x8, [x0]
1006b86b4:     	b.ne	0x1006b86c4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x924>
1006b86b8:     	ldr	x8, [x0, #0x8]
1006b86bc:     	ldr	x8, [x8, #0x30]
1006b86c0:     	blr	x8
1006b86c4:     	cbz	w28, 0x1006b86f0 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x950>
1006b86c8:     	cmn	w28, #0x1
1006b86cc:     	b.ne	0x1006b8b44 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xda4>
1006b86d0:     	ldr	q0, [x23, #0x60]
1006b86d4:     	stur	q0, [x29, #-0xa0]
1006b86d8:     	ldr	x8, [x23, #0x70]
1006b86dc:     	stur	x8, [x29, #-0x90]
1006b86e0:     	stp	xzr, xzr, [x23, #0x68]
1006b86e4:     	str	xzr, [x23, #0x60]
1006b86e8:     	mov	w28, #0x11              ; =17
1006b86ec:     	b	0x1006b8720 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x980>
1006b86f0:     	sub	x1, x29, #0xa0
1006b86f4:     	mov	x0, x23
1006b86f8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006b86fc:     	tbz	w0, #0x0, 0x1006b8f28 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1188>
1006b8700:     	mov	w28, #0x0               ; =0
1006b8704:     	ldur	x8, [x29, #-0x90]
1006b8708:     	cbz	x8, 0x1006b8720 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x980>
1006b870c:     	ldr	x9, [x8, #0x18]
1006b8710:     	cmp	x9, x24
1006b8714:     	b.ne	0x1006b8720 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x980>
1006b8718:     	ldr	w8, [x8, #0x24]
1006b871c:     	str	w8, [x24, #0x28]
1006b8720:     	ldur	q0, [x29, #-0xa0]
1006b8724:     	stur	q0, [x29, #-0x80]
1006b8728:     	ldur	x8, [x29, #-0x90]
1006b872c:     	stur	x8, [x29, #-0x70]
1006b8730:     	stp	xzr, xzr, [x29, #-0x98]
1006b8734:     	stur	xzr, [x29, #-0xa0]
1006b8738:     	ldr	x0, [x23, #0x140]
1006b873c:     	str	x25, [x23, #0x140]
1006b8740:     	cbz	x0, 0x1006b8760 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x9c0>
1006b8744:     	ldr	x8, [x0]
1006b8748:     	subs	x8, x8, #0x1
1006b874c:     	str	x8, [x0]
1006b8750:     	b.ne	0x1006b8760 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x9c0>
1006b8754:     	ldr	x8, [x0, #0x8]
1006b8758:     	ldr	x8, [x8, #0x30]
1006b875c:     	blr	x8
1006b8760:     	ldur	q0, [x29, #-0x80]
1006b8764:     	str	q0, [sp, #0x60]
1006b8768:     	ldur	x8, [x29, #-0x70]
1006b876c:     	str	x8, [sp, #0x70]
1006b8770:     	stp	xzr, xzr, [x29, #-0x98]
1006b8774:     	stur	xzr, [x29, #-0xa0]
1006b8778:     	ldr	x25, [sp, #0x30]
1006b877c:     	ldr	w8, [sp, #0x28]
1006b8780:     	cbz	w8, 0x1006b8b04 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xd64>
1006b8784:     	ldur	q0, [x29, #-0x80]
1006b8788:     	stur	q0, [x29, #-0xa0]
1006b878c:     	ldur	x8, [x29, #-0x70]
1006b8790:     	stur	x8, [x29, #-0x90]
1006b8794:     	ldr	x0, [sp, #0x38]
1006b8798:     	ldur	q0, [x29, #-0xa0]
1006b879c:     	str	q0, [sp, #0x40]
1006b87a0:     	ldur	x8, [x29, #-0x90]
1006b87a4:     	str	x8, [sp, #0x50]
1006b87a8:     	stp	xzr, xzr, [x29, #-0x98]
1006b87ac:     	stur	xzr, [x29, #-0xa0]
1006b87b0:     	ldr	x8, [x27]
1006b87b4:     	subs	x8, x8, #0x1
1006b87b8:     	str	x8, [x27]
1006b87bc:     	b.ne	0x1006b87ec <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xa4c>
1006b87c0:     	ldr	x8, [x27, #0x8]
1006b87c4:     	ldr	x8, [x8, #0x30]
1006b87c8:     	mov	x9, x27
1006b87cc:     	mov	x27, x21
1006b87d0:     	mov	x21, x20
1006b87d4:     	mov	x20, x0
1006b87d8:     	mov	x0, x9
1006b87dc:     	blr	x8
1006b87e0:     	mov	x0, x20
1006b87e4:     	mov	x20, x21
1006b87e8:     	mov	x21, x27
1006b87ec:     	cbz	x0, 0x1006b8800 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xa60>
1006b87f0:     	ldr	x8, [x0]
1006b87f4:     	subs	x8, x8, #0x1
1006b87f8:     	str	x8, [x0]
1006b87fc:     	b.eq	0x1006b8ac8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xd28>
1006b8800:     	cbz	x25, 0x1006b8814 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xa74>
1006b8804:     	ldr	x8, [x25]
1006b8808:     	subs	x8, x8, #0x1
1006b880c:     	str	x8, [x25]
1006b8810:     	b.eq	0x1006b8adc <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xd3c>
1006b8814:     	ldr	q0, [sp, #0x40]
1006b8818:     	stur	q0, [x29, #-0xa0]
1006b881c:     	ldr	x25, [sp, #0x50]
1006b8820:     	stur	x25, [x29, #-0x90]
1006b8824:     	cbz	x25, 0x1006b7fc4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x224>
1006b8828:     	ldr	x8, [x25, #0x18]
1006b882c:     	cmp	x8, x24
1006b8830:     	b.eq	0x1006b8884 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xae4>
1006b8834:     	mov	x0, x24
1006b8838:     	mov	x1, x28
1006b883c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006b8840:     	str	x25, [x0, #0x10]
1006b8844:     	ldr	x8, [x25]
1006b8848:     	add	x8, x8, #0x1
1006b884c:     	str	x8, [x25]
1006b8850:     	ldur	x8, [x29, #-0x90]
1006b8854:     	cbz	x8, 0x1006b8880 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xae0>
1006b8858:     	ldr	x9, [x8]
1006b885c:     	subs	x9, x9, #0x1
1006b8860:     	str	x9, [x8]
1006b8864:     	b.ne	0x1006b8880 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xae0>
1006b8868:     	ldr	x9, [x8, #0x8]
1006b886c:     	ldr	x9, [x9, #0x30]
1006b8870:     	mov	x25, x0
1006b8874:     	mov	x0, x8
1006b8878:     	blr	x9
1006b887c:     	mov	x0, x25
1006b8880:     	stur	x0, [x29, #-0x90]
1006b8884:     	stp	x20, x19, [sp, #0x10]
1006b8888:     	stp	x22, x21, [sp]
1006b888c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006b8890:     	add	x1, x1, #0xc2b
1006b8894:     	mov	x0, x24
1006b8898:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006b889c:     	ldr	x0, [x26, #0x268]
1006b88a0:     	cmp	x24, x0
1006b88a4:     	b.ne	0x1006b88c8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xb28>
1006b88a8:     	ldr	x8, [x0]
1006b88ac:     	subs	x8, x8, #0x1
1006b88b0:     	str	x8, [x0]
1006b88b4:     	b.ne	0x1006b88c4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xb24>
1006b88b8:     	ldr	x8, [x0, #0x8]
1006b88bc:     	ldr	x8, [x8, #0x30]
1006b88c0:     	blr	x8
1006b88c4:     	str	xzr, [x26, #0x268]
1006b88c8:     	ldr	x8, [x23, #0x38]
1006b88cc:     	ldr	x9, [x8, #0x8]
1006b88d0:     	ldp	x24, x9, [x9, #0x28]
1006b88d4:     	str	x9, [x8, #0x8]
1006b88d8:     	mov	w8, #-0x1               ; =-1
1006b88dc:     	str	w8, [x24, #0x40]
1006b88e0:     	ldr	x0, [x24, #0x10]
1006b88e4:     	cbz	x0, 0x1006b88fc <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xb5c>
1006b88e8:     	str	xzr, [x24, #0x10]
1006b88ec:     	ldr	x8, [x0]
1006b88f0:     	subs	x8, x8, #0x1
1006b88f4:     	str	x8, [x0]
1006b88f8:     	b.eq	0x1006b8a14 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xc74>
1006b88fc:     	ldr	x8, [x24]
1006b8900:     	subs	x8, x8, #0x1
1006b8904:     	str	x8, [x24]
1006b8908:     	b.eq	0x1006b8a30 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xc90>
1006b890c:     	str	xzr, [x24, #0x88]
1006b8910:     	ldr	x8, [x22]
1006b8914:     	subs	x8, x8, #0x1
1006b8918:     	str	x8, [x22]
1006b891c:     	b.eq	0x1006b8a54 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xcb4>
1006b8920:     	ldr	x8, [x21]
1006b8924:     	subs	x8, x8, #0x1
1006b8928:     	str	x8, [x21]
1006b892c:     	b.eq	0x1006b8a74 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xcd4>
1006b8930:     	ldr	x8, [x20]
1006b8934:     	subs	x8, x8, #0x1
1006b8938:     	str	x8, [x20]
1006b893c:     	b.eq	0x1006b8a94 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xcf4>
1006b8940:     	ldr	x8, [x19]
1006b8944:     	subs	x8, x8, #0x1
1006b8948:     	str	x8, [x19]
1006b894c:     	b.eq	0x1006b8ab4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xd14>
1006b8950:     	ldur	x8, [x29, #-0x90]
1006b8954:     	ldp	x0, x20, [x23, #0x60]
1006b8958:     	ldr	x19, [x23, #0x70]
1006b895c:     	ldur	q0, [x29, #-0xa0]
1006b8960:     	str	q0, [x23, #0x60]
1006b8964:     	str	x8, [x23, #0x70]
1006b8968:     	cbz	x0, 0x1006b8988 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xbe8>
1006b896c:     	ldr	x8, [x0]
1006b8970:     	subs	x8, x8, #0x1
1006b8974:     	str	x8, [x0]
1006b8978:     	b.ne	0x1006b8988 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xbe8>
1006b897c:     	ldr	x8, [x0, #0x8]
1006b8980:     	ldr	x8, [x8, #0x30]
1006b8984:     	blr	x8
1006b8988:     	cbz	x20, 0x1006b89ac <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xc0c>
1006b898c:     	ldr	x8, [x20]
1006b8990:     	subs	x8, x8, #0x1
1006b8994:     	str	x8, [x20]
1006b8998:     	b.ne	0x1006b89ac <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xc0c>
1006b899c:     	ldr	x8, [x20, #0x8]
1006b89a0:     	ldr	x8, [x8, #0x30]
1006b89a4:     	mov	x0, x20
1006b89a8:     	blr	x8
1006b89ac:     	mov	x0, #0x0                ; =0
1006b89b0:     	cbz	x19, 0x1006b89dc <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xc3c>
1006b89b4:     	ldr	x8, [x19]
1006b89b8:     	subs	x8, x8, #0x1
1006b89bc:     	str	x8, [x19]
1006b89c0:     	b.ne	0x1006b89dc <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xc3c>
1006b89c4:     	ldr	x8, [x19, #0x8]
1006b89c8:     	ldr	x8, [x8, #0x30]
1006b89cc:     	mov	x20, x0
1006b89d0:     	mov	x0, x19
1006b89d4:     	blr	x8
1006b89d8:     	mov	x0, x20
1006b89dc:     	ldur	x8, [x29, #-0x60]
1006b89e0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b89e4:     	ldr	x9, [x9, #0x10]
1006b89e8:     	ldr	x9, [x9]
1006b89ec:     	cmp	x9, x8
1006b89f0:     	b.ne	0x1006b928c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x14ec>
1006b89f4:     	ldp	x29, x30, [sp, #0x160]
1006b89f8:     	ldp	x20, x19, [sp, #0x150]
1006b89fc:     	ldp	x22, x21, [sp, #0x140]
1006b8a00:     	ldp	x24, x23, [sp, #0x130]
1006b8a04:     	ldp	x26, x25, [sp, #0x120]
1006b8a08:     	ldp	x28, x27, [sp, #0x110]
1006b8a0c:     	add	sp, sp, #0x170
1006b8a10:     	ret
1006b8a14:     	ldr	x8, [x0, #0x8]
1006b8a18:     	ldr	x8, [x8, #0x30]
1006b8a1c:     	blr	x8
1006b8a20:     	ldr	x8, [x24]
1006b8a24:     	subs	x8, x8, #0x1
1006b8a28:     	str	x8, [x24]
1006b8a2c:     	b.ne	0x1006b890c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xb6c>
1006b8a30:     	ldr	x8, [x24, #0x8]
1006b8a34:     	ldr	x8, [x8, #0x30]
1006b8a38:     	mov	x0, x24
1006b8a3c:     	blr	x8
1006b8a40:     	str	xzr, [x24, #0x88]
1006b8a44:     	ldr	x8, [x22]
1006b8a48:     	subs	x8, x8, #0x1
1006b8a4c:     	str	x8, [x22]
1006b8a50:     	b.ne	0x1006b8920 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xb80>
1006b8a54:     	ldr	x8, [x22, #0x8]
1006b8a58:     	ldr	x8, [x8, #0x30]
1006b8a5c:     	mov	x0, x22
1006b8a60:     	blr	x8
1006b8a64:     	ldr	x8, [x21]
1006b8a68:     	subs	x8, x8, #0x1
1006b8a6c:     	str	x8, [x21]
1006b8a70:     	b.ne	0x1006b8930 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xb90>
1006b8a74:     	ldr	x8, [x21, #0x8]
1006b8a78:     	ldr	x8, [x8, #0x30]
1006b8a7c:     	mov	x0, x21
1006b8a80:     	blr	x8
1006b8a84:     	ldr	x8, [x20]
1006b8a88:     	subs	x8, x8, #0x1
1006b8a8c:     	str	x8, [x20]
1006b8a90:     	b.ne	0x1006b8940 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xba0>
1006b8a94:     	ldr	x8, [x20, #0x8]
1006b8a98:     	ldr	x8, [x8, #0x30]
1006b8a9c:     	mov	x0, x20
1006b8aa0:     	blr	x8
1006b8aa4:     	ldr	x8, [x19]
1006b8aa8:     	subs	x8, x8, #0x1
1006b8aac:     	str	x8, [x19]
1006b8ab0:     	b.ne	0x1006b8950 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xbb0>
1006b8ab4:     	ldr	x8, [x19, #0x8]
1006b8ab8:     	ldr	x8, [x8, #0x30]
1006b8abc:     	mov	x0, x19
1006b8ac0:     	blr	x8
1006b8ac4:     	b	0x1006b8950 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xbb0>
1006b8ac8:     	ldr	x8, [x0, #0x8]
1006b8acc:     	ldr	x8, [x8, #0x30]
1006b8ad0:     	blr	x8
1006b8ad4:     	cbnz	x25, 0x1006b8804 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xa64>
1006b8ad8:     	b	0x1006b8814 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xa74>
1006b8adc:     	ldr	x8, [x25, #0x8]
1006b8ae0:     	ldr	x8, [x8, #0x30]
1006b8ae4:     	mov	x0, x25
1006b8ae8:     	blr	x8
1006b8aec:     	ldr	q0, [sp, #0x40]
1006b8af0:     	stur	q0, [x29, #-0xa0]
1006b8af4:     	ldr	x25, [sp, #0x50]
1006b8af8:     	stur	x25, [x29, #-0x90]
1006b8afc:     	cbnz	x25, 0x1006b8828 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xa88>
1006b8b00:     	b	0x1006b7fc4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x224>
1006b8b04:     	mov	w8, #0x11               ; =17
1006b8b08:     	str	w8, [x24, #0x28]
1006b8b0c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b8b10:     	ldr	x2, [x8, #0x2c8]
1006b8b14:     	mov	x0, x23
1006b8b18:     	mov	x1, x25
1006b8b1c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006b8b20:     	cbz	x0, 0x1006b8c0c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xe6c>
1006b8b24:     	ldr	x8, [x0]
1006b8b28:     	subs	x8, x8, #0x1
1006b8b2c:     	str	x8, [x0]
1006b8b30:     	b.ne	0x1006b8784 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x9e4>
1006b8b34:     	ldr	x8, [x0, #0x8]
1006b8b38:     	ldr	x8, [x8, #0x30]
1006b8b3c:     	blr	x8
1006b8b40:     	b	0x1006b8784 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x9e4>
1006b8b44:     	ldr	x0, [x23, #0x140]
1006b8b48:     	str	x25, [x23, #0x140]
1006b8b4c:     	ldr	x25, [sp, #0x30]
1006b8b50:     	cbz	x0, 0x1006b8b70 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xdd0>
1006b8b54:     	ldr	x8, [x0]
1006b8b58:     	subs	x8, x8, #0x1
1006b8b5c:     	str	x8, [x0]
1006b8b60:     	b.ne	0x1006b8b70 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xdd0>
1006b8b64:     	ldr	x8, [x0, #0x8]
1006b8b68:     	ldr	x8, [x8, #0x30]
1006b8b6c:     	blr	x8
1006b8b70:     	ldr	x0, [x23, #0x38]
1006b8b74:     	bl	0x1006b66d8 <_popFrameStack>
1006b8b78:     	ldr	x8, [x27]
1006b8b7c:     	subs	x8, x8, #0x1
1006b8b80:     	str	x8, [x27]
1006b8b84:     	b.eq	0x1006b8c88 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xee8>
1006b8b88:     	ldr	x0, [sp, #0x38]
1006b8b8c:     	ldr	x8, [x0]
1006b8b90:     	subs	x8, x8, #0x1
1006b8b94:     	str	x8, [x0]
1006b8b98:     	b.eq	0x1006b8cac <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xf0c>
1006b8b9c:     	ldr	x8, [x25]
1006b8ba0:     	subs	x8, x8, #0x1
1006b8ba4:     	str	x8, [x25]
1006b8ba8:     	b.eq	0x1006b8cc8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xf28>
1006b8bac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b8bb0:     	ldr	x8, [x8, #0x388]
1006b8bb4:     	ldr	x9, [x8]
1006b8bb8:     	add	x9, x9, #0x1
1006b8bbc:     	str	x9, [x8]
1006b8bc0:     	ldr	x8, [x22]
1006b8bc4:     	subs	x8, x8, #0x1
1006b8bc8:     	str	x8, [x22]
1006b8bcc:     	b.eq	0x1006b8c34 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xe94>
1006b8bd0:     	ldr	x8, [x21]
1006b8bd4:     	subs	x8, x8, #0x1
1006b8bd8:     	str	x8, [x21]
1006b8bdc:     	b.eq	0x1006b8c54 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xeb4>
1006b8be0:     	ldr	x8, [x20]
1006b8be4:     	subs	x8, x8, #0x1
1006b8be8:     	str	x8, [x20]
1006b8bec:     	b.eq	0x1006b8c74 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xed4>
1006b8bf0:     	ldr	x8, [x19]
1006b8bf4:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b8bf8:     	ldr	x0, [x0, #0x388]
1006b8bfc:     	subs	x8, x8, #0x1
1006b8c00:     	str	x8, [x19]
1006b8c04:     	b.ne	0x1006b89dc <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xc3c>
1006b8c08:     	b	0x1006b89c4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xc24>
1006b8c0c:     	ldr	q0, [x23, #0x60]
1006b8c10:     	stur	q0, [x29, #-0xa0]
1006b8c14:     	ldr	x8, [x23, #0x70]
1006b8c18:     	stur	x8, [x29, #-0x90]
1006b8c1c:     	stp	xzr, xzr, [x23, #0x68]
1006b8c20:     	str	xzr, [x23, #0x60]
1006b8c24:     	add	x0, sp, #0x60
1006b8c28:     	bl	0x1006b7c38 <_RELEASE_ERROR_OCCURRED_STATE>
1006b8c2c:     	mov	w28, #0x11              ; =17
1006b8c30:     	b	0x1006b8794 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x9f4>
1006b8c34:     	ldr	x8, [x22, #0x8]
1006b8c38:     	ldr	x8, [x8, #0x30]
1006b8c3c:     	mov	x0, x22
1006b8c40:     	blr	x8
1006b8c44:     	ldr	x8, [x21]
1006b8c48:     	subs	x8, x8, #0x1
1006b8c4c:     	str	x8, [x21]
1006b8c50:     	b.ne	0x1006b8be0 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xe40>
1006b8c54:     	ldr	x8, [x21, #0x8]
1006b8c58:     	ldr	x8, [x8, #0x30]
1006b8c5c:     	mov	x0, x21
1006b8c60:     	blr	x8
1006b8c64:     	ldr	x8, [x20]
1006b8c68:     	subs	x8, x8, #0x1
1006b8c6c:     	str	x8, [x20]
1006b8c70:     	b.ne	0x1006b8bf0 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xe50>
1006b8c74:     	ldr	x8, [x20, #0x8]
1006b8c78:     	ldr	x8, [x8, #0x30]
1006b8c7c:     	mov	x0, x20
1006b8c80:     	blr	x8
1006b8c84:     	b	0x1006b8bf0 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xe50>
1006b8c88:     	ldr	x8, [x27, #0x8]
1006b8c8c:     	ldr	x8, [x8, #0x30]
1006b8c90:     	mov	x0, x27
1006b8c94:     	blr	x8
1006b8c98:     	ldr	x0, [sp, #0x38]
1006b8c9c:     	ldr	x8, [x0]
1006b8ca0:     	subs	x8, x8, #0x1
1006b8ca4:     	str	x8, [x0]
1006b8ca8:     	b.ne	0x1006b8b9c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xdfc>
1006b8cac:     	ldr	x8, [x0, #0x8]
1006b8cb0:     	ldr	x8, [x8, #0x30]
1006b8cb4:     	blr	x8
1006b8cb8:     	ldr	x8, [x25]
1006b8cbc:     	subs	x8, x8, #0x1
1006b8cc0:     	str	x8, [x25]
1006b8cc4:     	b.ne	0x1006b8bac <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xe0c>
1006b8cc8:     	ldr	x8, [x25, #0x8]
1006b8ccc:     	ldr	x8, [x8, #0x30]
1006b8cd0:     	mov	x0, x25
1006b8cd4:     	blr	x8
1006b8cd8:     	b	0x1006b8bac <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0xe0c>
1006b8cdc:     	ldr	q0, [x23, #0x60]
1006b8ce0:     	stur	q0, [x29, #-0xa0]
1006b8ce4:     	ldr	x8, [x23, #0x70]
1006b8ce8:     	stur	x8, [x29, #-0x90]
1006b8cec:     	stp	xzr, xzr, [x23, #0x68]
1006b8cf0:     	str	xzr, [x23, #0x60]
1006b8cf4:     	mov	w1, #0x1c               ; =28
1006b8cf8:     	b	0x1006b833c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x59c>
1006b8cfc:     	ldr	x8, [x0, #0x8]
1006b8d00:     	ldr	x8, [x8, #0x30]
1006b8d04:     	blr	x8
1006b8d08:     	ldr	x8, [x27]
1006b8d0c:     	subs	x8, x8, #0x1
1006b8d10:     	str	x8, [x27]
1006b8d14:     	b.ne	0x1006b854c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x7ac>
1006b8d18:     	ldr	x8, [x27, #0x8]
1006b8d1c:     	ldr	x8, [x8, #0x30]
1006b8d20:     	mov	x0, x27
1006b8d24:     	blr	x8
1006b8d28:     	ldr	x0, [sp, #0x38]
1006b8d2c:     	ldr	x8, [x0]
1006b8d30:     	subs	x8, x8, #0x1
1006b8d34:     	str	x8, [x0]
1006b8d38:     	b.ne	0x1006b8560 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x7c0>
1006b8d3c:     	ldr	x8, [x0, #0x8]
1006b8d40:     	ldr	x8, [x8, #0x30]
1006b8d44:     	blr	x8
1006b8d48:     	ldr	x8, [x25]
1006b8d4c:     	subs	x8, x8, #0x1
1006b8d50:     	str	x8, [x25]
1006b8d54:     	b.ne	0x1006b8570 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x7d0>
1006b8d58:     	ldr	x8, [x25, #0x8]
1006b8d5c:     	ldr	x8, [x8, #0x30]
1006b8d60:     	mov	x0, x25
1006b8d64:     	blr	x8
1006b8d68:     	b	0x1006b8570 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x7d0>
1006b8d6c:     	adrp	x25, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b8d70:     	ldr	x2, [x25, #0x2c0]
1006b8d74:     	mov	x0, x23
1006b8d78:     	mov	x1, x22
1006b8d7c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b8d80:     	cbz	x0, 0x1006b8e48 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x10a8>
1006b8d84:     	mov	x28, x0
1006b8d88:     	mov	x0, x23
1006b8d8c:     	mov	x1, x28
1006b8d90:     	bl	0x10256fa2c <_BUILTIN_LEN>
1006b8d94:     	mov	x25, x0
1006b8d98:     	ldr	x8, [x28]
1006b8d9c:     	subs	x8, x8, #0x1
1006b8da0:     	str	x8, [x28]
1006b8da4:     	b.ne	0x1006b8db8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1018>
1006b8da8:     	ldr	x8, [x28, #0x8]
1006b8dac:     	ldr	x8, [x8, #0x30]
1006b8db0:     	mov	x0, x28
1006b8db4:     	blr	x8
1006b8db8:     	cbz	x25, 0x1006b8e48 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x10a8>
1006b8dbc:     	mov	x0, x25
1006b8dc0:     	mov	w1, #0x64               ; =100
1006b8dc4:     	bl	0x10243a238 <_RICH_COMPARE_GE_CBOOL_LONG_DIGIT>
1006b8dc8:     	mov	x28, x0
1006b8dcc:     	ldr	x8, [x25]
1006b8dd0:     	subs	x8, x8, #0x1
1006b8dd4:     	str	x8, [x25]
1006b8dd8:     	b.ne	0x1006b8dec <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x104c>
1006b8ddc:     	ldr	x8, [x25, #0x8]
1006b8de0:     	ldr	x8, [x8, #0x30]
1006b8de4:     	mov	x0, x25
1006b8de8:     	blr	x8
1006b8dec:     	adrp	x25, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b8df0:     	cbz	w28, 0x1006b9020 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1280>
1006b8df4:     	ldr	x2, [x25, #0x2c0]
1006b8df8:     	mov	x0, x23
1006b8dfc:     	mov	x1, x22
1006b8e00:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b8e04:     	cbz	x0, 0x1006b8e48 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x10a8>
1006b8e08:     	mov	x28, x0
1006b8e0c:     	mov	x1, x20
1006b8e10:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1006b8e14:     	ldr	x8, [x28]
1006b8e18:     	subs	x8, x8, #0x1
1006b8e1c:     	str	x8, [x28]
1006b8e20:     	b.ne	0x1006b8e3c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x109c>
1006b8e24:     	ldr	x8, [x28, #0x8]
1006b8e28:     	ldr	x8, [x8, #0x30]
1006b8e2c:     	str	w0, [sp, #0x28]
1006b8e30:     	mov	x0, x28
1006b8e34:     	blr	x8
1006b8e38:     	ldr	w0, [sp, #0x28]
1006b8e3c:     	cbz	w0, 0x1006b8e68 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x10c8>
1006b8e40:     	cmn	w0, #0x1
1006b8e44:     	b.ne	0x1006b9020 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1280>
1006b8e48:     	ldr	q0, [x23, #0x60]
1006b8e4c:     	stur	q0, [x29, #-0xa0]
1006b8e50:     	ldr	x8, [x23, #0x70]
1006b8e54:     	stur	x8, [x29, #-0x90]
1006b8e58:     	stp	xzr, xzr, [x23, #0x68]
1006b8e5c:     	str	xzr, [x23, #0x60]
1006b8e60:     	mov	w1, #0x17               ; =23
1006b8e64:     	b	0x1006b833c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x59c>
1006b8e68:     	ldr	x2, [x25, #0x2c0]
1006b8e6c:     	mov	x0, x23
1006b8e70:     	mov	x25, x22
1006b8e74:     	mov	x1, x22
1006b8e78:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b8e7c:     	cbz	x0, 0x1006b92c8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1528>
1006b8e80:     	mov	x28, x0
1006b8e84:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b8e88:     	ldr	x2, [x8, #0x2d8]
1006b8e8c:     	mov	x0, x23
1006b8e90:     	mov	x1, x28
1006b8e94:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b8e98:     	mov	x22, x0
1006b8e9c:     	ldr	x8, [x28]
1006b8ea0:     	subs	x8, x8, #0x1
1006b8ea4:     	str	x8, [x28]
1006b8ea8:     	b.ne	0x1006b8ebc <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x111c>
1006b8eac:     	ldr	x8, [x28, #0x8]
1006b8eb0:     	ldr	x8, [x8, #0x30]
1006b8eb4:     	mov	x0, x28
1006b8eb8:     	blr	x8
1006b8ebc:     	cbz	x22, 0x1006b92c8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1528>
1006b8ec0:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b8ec4:     	ldr	x2, [x8, #0x2c0]
1006b8ec8:     	mov	x0, x23
1006b8ecc:     	mov	x1, x25
1006b8ed0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b8ed4:     	cbnz	x0, 0x1006b8f38 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1198>
1006b8ed8:     	ldr	q0, [x23, #0x60]
1006b8edc:     	stur	q0, [x29, #-0xa0]
1006b8ee0:     	ldr	x8, [x23, #0x70]
1006b8ee4:     	stur	x8, [x29, #-0x90]
1006b8ee8:     	stp	xzr, xzr, [x23, #0x68]
1006b8eec:     	str	xzr, [x23, #0x60]
1006b8ef0:     	ldr	x8, [x22]
1006b8ef4:     	subs	x8, x8, #0x1
1006b8ef8:     	str	x8, [x22]
1006b8efc:     	b.ne	0x1006b92e0 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1540>
1006b8f00:     	ldr	x8, [x22, #0x8]
1006b8f04:     	ldr	x8, [x8, #0x30]
1006b8f08:     	mov	x0, x22
1006b8f0c:     	blr	x8
1006b8f10:     	b	0x1006b92e0 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1540>
1006b8f14:     	mov	w28, #0x11              ; =17
1006b8f18:     	adrp	x26, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b8f1c:     	ldur	x8, [x29, #-0x90]
1006b8f20:     	cbnz	x8, 0x1006b870c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x96c>
1006b8f24:     	b	0x1006b8720 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x980>
1006b8f28:     	mov	w28, #0x11              ; =17
1006b8f2c:     	ldur	x8, [x29, #-0x90]
1006b8f30:     	cbnz	x8, 0x1006b870c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x96c>
1006b8f34:     	b	0x1006b8720 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x980>
1006b8f38:     	mov	x28, x0
1006b8f3c:     	bl	0x102495920 <_MAKE_ITERATOR>
1006b8f40:     	str	x0, [sp, #0x28]
1006b8f44:     	ldr	x8, [x28]
1006b8f48:     	subs	x8, x8, #0x1
1006b8f4c:     	str	x8, [x28]
1006b8f50:     	b.ne	0x1006b8f64 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x11c4>
1006b8f54:     	ldr	x8, [x28, #0x8]
1006b8f58:     	ldr	x8, [x8, #0x30]
1006b8f5c:     	mov	x0, x28
1006b8f60:     	blr	x8
1006b8f64:     	ldr	x8, [sp, #0x28]
1006b8f68:     	cbz	x8, 0x1006b8ed8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1138>
1006b8f6c:     	ldr	x8, [sp, #0x28]
1006b8f70:     	ldr	x8, [x8, #0x8]
1006b8f74:     	ldr	x8, [x8, #0xe0]
1006b8f78:     	cbz	x8, 0x1006b92ec <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x154c>
1006b8f7c:     	ldr	x0, [sp, #0x28]
1006b8f80:     	blr	x8
1006b8f84:     	cbz	x0, 0x1006b92fc <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x155c>
1006b8f88:     	mov	x28, x0
1006b8f8c:     	ldr	x9, [sp, #0x28]
1006b8f90:     	ldr	x8, [x9]
1006b8f94:     	subs	x8, x8, #0x1
1006b8f98:     	str	x8, [x9]
1006b8f9c:     	b.ne	0x1006b8fb0 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1210>
1006b8fa0:     	ldr	x0, [sp, #0x28]
1006b8fa4:     	ldr	x8, [x0, #0x8]
1006b8fa8:     	ldr	x8, [x8, #0x30]
1006b8fac:     	blr	x8
1006b8fb0:     	mov	w8, #0x18               ; =24
1006b8fb4:     	str	w8, [x24, #0x28]
1006b8fb8:     	mov	x0, x23
1006b8fbc:     	mov	x1, x22
1006b8fc0:     	mov	x2, x28
1006b8fc4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006b8fc8:     	str	x0, [sp, #0x28]
1006b8fcc:     	ldr	x8, [x22]
1006b8fd0:     	subs	x8, x8, #0x1
1006b8fd4:     	str	x8, [x22]
1006b8fd8:     	b.eq	0x1006b9290 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x14f0>
1006b8fdc:     	ldr	x8, [x28]
1006b8fe0:     	subs	x8, x8, #0x1
1006b8fe4:     	str	x8, [x28]
1006b8fe8:     	b.eq	0x1006b92b0 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1510>
1006b8fec:     	ldr	x8, [sp, #0x28]
1006b8ff0:     	cbz	x8, 0x1006b92c8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1528>
1006b8ff4:     	ldr	x9, [sp, #0x28]
1006b8ff8:     	ldr	x8, [x9]
1006b8ffc:     	subs	x8, x8, #0x1
1006b9000:     	str	x8, [x9]
1006b9004:     	mov	x22, x25
1006b9008:     	adrp	x25, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b900c:     	b.ne	0x1006b9020 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1280>
1006b9010:     	ldr	x0, [sp, #0x28]
1006b9014:     	ldr	x8, [x0, #0x8]
1006b9018:     	ldr	x8, [x8, #0x30]
1006b901c:     	blr	x8
1006b9020:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b9024:     	ldr	x2, [x8, #0x2e0]
1006b9028:     	mov	x0, x23
1006b902c:     	mov	x1, x19
1006b9030:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b9034:     	cbz	x0, 0x1006b9148 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x13a8>
1006b9038:     	mov	x28, x0
1006b903c:     	mov	w8, #0x19               ; =25
1006b9040:     	str	w8, [x24, #0x28]
1006b9044:     	mov	x0, x23
1006b9048:     	mov	x1, x28
1006b904c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006b9050:     	str	x0, [sp, #0x28]
1006b9054:     	ldr	x8, [x28]
1006b9058:     	subs	x8, x8, #0x1
1006b905c:     	str	x8, [x28]
1006b9060:     	b.ne	0x1006b9074 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x12d4>
1006b9064:     	ldr	x8, [x28, #0x8]
1006b9068:     	ldr	x8, [x8, #0x30]
1006b906c:     	mov	x0, x28
1006b9070:     	blr	x8
1006b9074:     	ldr	x8, [sp, #0x28]
1006b9078:     	cbz	x8, 0x1006b9148 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x13a8>
1006b907c:     	ldr	x2, [x25, #0x2c0]
1006b9080:     	mov	x0, x23
1006b9084:     	mov	x1, x22
1006b9088:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b908c:     	cbz	x0, 0x1006b9168 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x13c8>
1006b9090:     	mov	x28, x0
1006b9094:     	mov	x0, x23
1006b9098:     	mov	x1, x28
1006b909c:     	mov	x25, x20
1006b90a0:     	mov	x2, x20
1006b90a4:     	ldr	x3, [sp, #0x28]
1006b90a8:     	bl	0x1006b937c <_SET_SUBSCRIPT>
1006b90ac:     	mov	x20, x0
1006b90b0:     	ldr	x8, [x28]
1006b90b4:     	subs	x8, x8, #0x1
1006b90b8:     	str	x8, [x28]
1006b90bc:     	b.eq	0x1006b91ac <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x140c>
1006b90c0:     	ldr	x9, [sp, #0x28]
1006b90c4:     	ldr	x8, [x9]
1006b90c8:     	subs	x8, x8, #0x1
1006b90cc:     	str	x8, [x9]
1006b90d0:     	b.eq	0x1006b91d0 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1430>
1006b90d4:     	tbz	w20, #0x0, 0x1006b91e4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1444>
1006b90d8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b90dc:     	ldr	x2, [x8, #0x2b0]
1006b90e0:     	mov	x0, x23
1006b90e4:     	mov	x1, x22
1006b90e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b90ec:     	cbz	x0, 0x1006b9268 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x14c8>
1006b90f0:     	mov	x28, x0
1006b90f4:     	str	x0, [sp, #0xa0]
1006b90f8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006b90fc:     	add	x8, x8, #0xf78
1006b9100:     	ldr	x1, [x8, #0x18]
1006b9104:     	add	x0, sp, #0xa0
1006b9108:     	bl	0x102579a8c <_INPLACE_OPERATION_ADD_OBJECT_LONG>
1006b910c:     	tbz	w0, #0x0, 0x1006b9208 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1468>
1006b9110:     	ldr	x3, [sp, #0xa0]
1006b9114:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b9118:     	ldr	x2, [x8, #0x2b0]
1006b911c:     	mov	x0, x23
1006b9120:     	mov	x1, x22
1006b9124:     	mov	x28, x3
1006b9128:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006b912c:     	tbz	w0, #0x0, 0x1006b9208 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1468>
1006b9130:     	ldr	x8, [x28]
1006b9134:     	subs	x8, x8, #0x1
1006b9138:     	str	x8, [x28]
1006b913c:     	mov	x20, x25
1006b9140:     	b.ne	0x1006b8094 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x2f4>
1006b9144:     	b	0x1006b8084 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x2e4>
1006b9148:     	ldr	q0, [x23, #0x60]
1006b914c:     	stur	q0, [x29, #-0xa0]
1006b9150:     	ldr	x8, [x23, #0x70]
1006b9154:     	stur	x8, [x29, #-0x90]
1006b9158:     	stp	xzr, xzr, [x23, #0x68]
1006b915c:     	str	xzr, [x23, #0x60]
1006b9160:     	mov	w1, #0x19               ; =25
1006b9164:     	b	0x1006b833c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x59c>
1006b9168:     	ldr	q0, [x23, #0x60]
1006b916c:     	stur	q0, [x29, #-0xa0]
1006b9170:     	ldr	x8, [x23, #0x70]
1006b9174:     	stur	x8, [x29, #-0x90]
1006b9178:     	stp	xzr, xzr, [x23, #0x68]
1006b917c:     	str	xzr, [x23, #0x60]
1006b9180:     	ldr	x9, [sp, #0x28]
1006b9184:     	ldr	x8, [x9]
1006b9188:     	subs	x8, x8, #0x1
1006b918c:     	str	x8, [x9]
1006b9190:     	b.ne	0x1006b91a4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1404>
1006b9194:     	ldr	x0, [sp, #0x28]
1006b9198:     	ldr	x8, [x0, #0x8]
1006b919c:     	ldr	x8, [x8, #0x30]
1006b91a0:     	blr	x8
1006b91a4:     	mov	w1, #0x19               ; =25
1006b91a8:     	b	0x1006b833c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x59c>
1006b91ac:     	ldr	x8, [x28, #0x8]
1006b91b0:     	ldr	x8, [x8, #0x30]
1006b91b4:     	mov	x0, x28
1006b91b8:     	blr	x8
1006b91bc:     	ldr	x9, [sp, #0x28]
1006b91c0:     	ldr	x8, [x9]
1006b91c4:     	subs	x8, x8, #0x1
1006b91c8:     	str	x8, [x9]
1006b91cc:     	b.ne	0x1006b90d4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1334>
1006b91d0:     	ldr	x0, [sp, #0x28]
1006b91d4:     	ldr	x8, [x0, #0x8]
1006b91d8:     	ldr	x8, [x8, #0x30]
1006b91dc:     	blr	x8
1006b91e0:     	tbnz	w20, #0x0, 0x1006b90d8 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1338>
1006b91e4:     	ldr	q0, [x23, #0x60]
1006b91e8:     	stur	q0, [x29, #-0xa0]
1006b91ec:     	ldr	x8, [x23, #0x70]
1006b91f0:     	stur	x8, [x29, #-0x90]
1006b91f4:     	stp	xzr, xzr, [x23, #0x68]
1006b91f8:     	str	xzr, [x23, #0x60]
1006b91fc:     	mov	w1, #0x19               ; =25
1006b9200:     	mov	x20, x25
1006b9204:     	b	0x1006b833c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x59c>
1006b9208:     	ldr	q0, [x23, #0x60]
1006b920c:     	stur	q0, [x29, #-0xa0]
1006b9210:     	ldr	x8, [x23, #0x70]
1006b9214:     	stur	x8, [x29, #-0x90]
1006b9218:     	stp	xzr, xzr, [x23, #0x68]
1006b921c:     	str	xzr, [x23, #0x60]
1006b9220:     	ldur	q0, [x29, #-0xa0]
1006b9224:     	str	q0, [sp, #0xa0]
1006b9228:     	str	x8, [sp, #0xb0]
1006b922c:     	stp	xzr, xzr, [x29, #-0x98]
1006b9230:     	stur	xzr, [x29, #-0xa0]
1006b9234:     	ldr	x8, [x28]
1006b9238:     	subs	x8, x8, #0x1
1006b923c:     	str	x8, [x28]
1006b9240:     	b.ne	0x1006b9254 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x14b4>
1006b9244:     	ldr	x8, [x28, #0x8]
1006b9248:     	ldr	x8, [x8, #0x30]
1006b924c:     	mov	x0, x28
1006b9250:     	blr	x8
1006b9254:     	ldr	q0, [sp, #0xa0]
1006b9258:     	stur	q0, [x29, #-0xa0]
1006b925c:     	ldr	x8, [sp, #0xb0]
1006b9260:     	stur	x8, [x29, #-0x90]
1006b9264:     	b	0x1006b9280 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x14e0>
1006b9268:     	ldr	q0, [x23, #0x60]
1006b926c:     	stur	q0, [x29, #-0xa0]
1006b9270:     	ldr	x8, [x23, #0x70]
1006b9274:     	stur	x8, [x29, #-0x90]
1006b9278:     	stp	xzr, xzr, [x23, #0x68]
1006b927c:     	str	xzr, [x23, #0x60]
1006b9280:     	mov	w1, #0x1a               ; =26
1006b9284:     	mov	x20, x25
1006b9288:     	b	0x1006b833c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x59c>
1006b928c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1006b9290:     	ldr	x8, [x22, #0x8]
1006b9294:     	ldr	x8, [x8, #0x30]
1006b9298:     	mov	x0, x22
1006b929c:     	blr	x8
1006b92a0:     	ldr	x8, [x28]
1006b92a4:     	subs	x8, x8, #0x1
1006b92a8:     	str	x8, [x28]
1006b92ac:     	b.ne	0x1006b8fec <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x124c>
1006b92b0:     	ldr	x8, [x28, #0x8]
1006b92b4:     	ldr	x8, [x8, #0x30]
1006b92b8:     	mov	x0, x28
1006b92bc:     	blr	x8
1006b92c0:     	ldr	x8, [sp, #0x28]
1006b92c4:     	cbnz	x8, 0x1006b8ff4 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1254>
1006b92c8:     	ldr	q0, [x23, #0x60]
1006b92cc:     	stur	q0, [x29, #-0xa0]
1006b92d0:     	ldr	x8, [x23, #0x70]
1006b92d4:     	stur	x8, [x29, #-0x90]
1006b92d8:     	stp	xzr, xzr, [x23, #0x68]
1006b92dc:     	str	xzr, [x23, #0x60]
1006b92e0:     	mov	w1, #0x18               ; =24
1006b92e4:     	mov	x22, x25
1006b92e8:     	b	0x1006b833c <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x59c>
1006b92ec:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1006b92f0:     	add	x0, x0, #0x9c7
1006b92f4:     	ldr	x1, [sp, #0x28]
1006b92f8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1006b92fc:     	ldr	q0, [x23, #0x60]
1006b9300:     	stur	q0, [x29, #-0xa0]
1006b9304:     	ldr	x8, [x23, #0x70]
1006b9308:     	stur	x8, [x29, #-0x90]
1006b930c:     	stp	xzr, xzr, [x23, #0x68]
1006b9310:     	str	xzr, [x23, #0x60]
1006b9314:     	fmov	x8, d0
1006b9318:     	cbz	x8, 0x1006b9334 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1594>
1006b931c:     	ldr	x9, [sp, #0x28]
1006b9320:     	ldr	x8, [x9]
1006b9324:     	subs	x8, x8, #0x1
1006b9328:     	str	x8, [x9]
1006b932c:     	b.ne	0x1006b8ef0 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1150>
1006b9330:     	b	0x1006b9368 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x15c8>
1006b9334:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b9338:     	ldr	x8, [x8, #0x198]
1006b933c:     	ldr	x8, [x8]
1006b9340:     	ldr	x9, [x8]
1006b9344:     	add	x9, x9, #0x1
1006b9348:     	str	x9, [x8]
1006b934c:     	stp	xzr, xzr, [x29, #-0x98]
1006b9350:     	stur	x8, [x29, #-0xa0]
1006b9354:     	ldr	x9, [sp, #0x28]
1006b9358:     	ldr	x8, [x9]
1006b935c:     	subs	x8, x8, #0x1
1006b9360:     	str	x8, [x9]
1006b9364:     	b.ne	0x1006b8ef0 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1150>
1006b9368:     	ldr	x0, [sp, #0x28]
1006b936c:     	ldr	x8, [x0, #0x8]
1006b9370:     	ldr	x8, [x8, #0x30]
1006b9374:     	blr	x8
1006b9378:     	b	0x1006b8ef0 <_impl_backend$services$canvas_collaboration$events$$$function__3_publish+0x1150>

00000001006b94a0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait>:
1006b94a0:     	sub	sp, sp, #0x170
1006b94a4:     	stp	x28, x27, [sp, #0x110]
1006b94a8:     	stp	x26, x25, [sp, #0x120]
1006b94ac:     	stp	x24, x23, [sp, #0x130]
1006b94b0:     	stp	x22, x21, [sp, #0x140]
1006b94b4:     	stp	x20, x19, [sp, #0x150]
1006b94b8:     	stp	x29, x30, [sp, #0x160]
1006b94bc:     	add	x29, sp, #0x160
1006b94c0:     	mov	x19, x2
1006b94c4:     	mov	x22, x0
1006b94c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b94cc:     	ldr	x8, [x8, #0x10]
1006b94d0:     	ldr	x8, [x8]
1006b94d4:     	stur	x8, [x29, #-0x60]
1006b94d8:     	ldr	x0, [x2]
1006b94dc:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1006b94e0:     	mov	x21, x0
1006b94e4:     	ldr	x0, [x19, #0x8]
1006b94e8:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1006b94ec:     	mov	x20, x0
1006b94f0:     	ldr	x19, [x19, #0x10]
1006b94f4:     	stp	xzr, xzr, [sp, #0xa0]
1006b94f8:     	str	xzr, [sp, #0xb0]
1006b94fc:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b9500:     	ldr	x23, [x28, #0x270]
1006b9504:     	cbz	x23, 0x1006b9544 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xa4>
1006b9508:     	ldr	x8, [x23]
1006b950c:     	cmp	x8, #0x2
1006b9510:     	b.lt	0x1006b9520 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x80>
1006b9514:     	sub	x8, x8, #0x1
1006b9518:     	str	x8, [x23]
1006b951c:     	b	0x1006b9544 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xa4>
1006b9520:     	ldr	x9, [x23, #0x10]
1006b9524:     	cbz	x9, 0x1006b956c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xcc>
1006b9528:     	subs	x8, x8, #0x1
1006b952c:     	str	x8, [x23]
1006b9530:     	b.ne	0x1006b9544 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xa4>
1006b9534:     	ldr	x8, [x23, #0x8]
1006b9538:     	ldr	x8, [x8, #0x30]
1006b953c:     	mov	x0, x23
1006b9540:     	blr	x8
1006b9544:     	adrp	x24, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b9548:     	add	x24, x24, #0x248
1006b954c:     	ldr	x1, [x24]
1006b9550:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006b9554:     	ldr	x2, [x8, #0x960]
1006b9558:     	mov	x0, x22
1006b955c:     	mov	w3, #0x18               ; =24
1006b9560:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006b9564:     	mov	x23, x0
1006b9568:     	str	x0, [x24, #0x28]
1006b956c:     	ldr	x9, [x22, #0x38]
1006b9570:     	add	x10, x23, #0x58
1006b9574:     	ldr	x8, [x9, #0x8]
1006b9578:     	str	x8, [x23, #0x88]
1006b957c:     	str	x10, [x9, #0x8]
1006b9580:     	cbz	x8, 0x1006b95cc <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x12c>
1006b9584:     	ldrb	w9, [x8, #0x45]
1006b9588:     	cmp	w9, #0x1
1006b958c:     	b.eq	0x1006b95ac <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x10c>
1006b9590:     	ldr	x9, [x8, #0x38]
1006b9594:     	ldr	x10, [x8, #0x20]
1006b9598:     	ldrsw	x11, [x10, #0xa8]
1006b959c:     	add	x10, x10, x11, lsl #1
1006b95a0:     	add	x10, x10, #0xb8
1006b95a4:     	cmp	x9, x10
1006b95a8:     	b.lo	0x1006b95cc <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x12c>
1006b95ac:     	ldr	x9, [x23, #0x80]
1006b95b0:     	cbz	x9, 0x1006b95cc <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x12c>
1006b95b4:     	ldr	x8, [x8, #0x28]
1006b95b8:     	str	x8, [x9, #0x10]
1006b95bc:     	cbz	x8, 0x1006b95cc <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x12c>
1006b95c0:     	ldr	x9, [x8]
1006b95c4:     	add	x9, x9, #0x1
1006b95c8:     	str	x9, [x8]
1006b95cc:     	str	wzr, [x23, #0x40]
1006b95d0:     	ldr	x8, [x23]
1006b95d4:     	add	x8, x8, #0x1
1006b95d8:     	str	x8, [x23]
1006b95dc:     	ldr	x1, [x21, #0x10]
1006b95e0:     	adrp	x25, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b95e4:     	ldr	x2, [x25, #0x2a0]
1006b95e8:     	mov	x0, x22
1006b95ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b95f0:     	cbz	x0, 0x1006b97b8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x318>
1006b95f4:     	mov	x26, x0
1006b95f8:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006b95fc:     	add	x27, x27, #0xf78
1006b9600:     	ldr	x2, [x27, #0xb0]
1006b9604:     	mov	x0, x22
1006b9608:     	mov	x1, x26
1006b960c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006b9610:     	mov	x24, x0
1006b9614:     	cbz	x0, 0x1006b9840 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x3a0>
1006b9618:     	mov	w8, #0x22               ; =34
1006b961c:     	str	w8, [x23, #0x28]
1006b9620:     	mov	x0, x22
1006b9624:     	mov	x1, x24
1006b9628:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006b962c:     	ldr	x8, [x24]
1006b9630:     	subs	x8, x8, #0x1
1006b9634:     	str	x8, [x24]
1006b9638:     	b.eq	0x1006b980c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x36c>
1006b963c:     	cbz	x0, 0x1006b983c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x39c>
1006b9640:     	str	x0, [sp, #0x38]
1006b9644:     	ldr	x2, [x27, #0xb8]
1006b9648:     	mov	x0, x22
1006b964c:     	mov	x1, x26
1006b9650:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006b9654:     	mov	x24, x0
1006b9658:     	cbz	x0, 0x1006b99f0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x550>
1006b965c:     	ldr	x1, [x21, #0x10]
1006b9660:     	ldr	x2, [x25, #0x2a0]
1006b9664:     	mov	x0, x22
1006b9668:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b966c:     	str	x24, [sp, #0x30]
1006b9670:     	cbz	x0, 0x1006b9860 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x3c0>
1006b9674:     	mov	x27, x0
1006b9678:     	stur	x20, [x29, #-0x80]
1006b967c:     	ldr	x8, [x20]
1006b9680:     	add	x8, x8, #0x1
1006b9684:     	str	x8, [x20]
1006b9688:     	stur	x21, [x29, #-0x78]
1006b968c:     	ldr	x8, [x21]
1006b9690:     	add	x8, x8, #0x1
1006b9694:     	adrp	x24, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b9698:     	add	x24, x24, #0x220
1006b969c:     	str	x8, [x21]
1006b96a0:     	ldp	x1, x2, [x24, #0xe0]
1006b96a4:     	ldr	x3, [x24]
1006b96a8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006b96ac:     	ldr	x7, [x8, #0x960]
1006b96b0:     	mov	w8, #0x2                ; =2
1006b96b4:     	stp	x8, xzr, [sp, #0x10]
1006b96b8:     	sub	x8, x29, #0x80
1006b96bc:     	stp	xzr, x8, [sp]
1006b96c0:     	adrp	x0, 0x1006ba000 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xb60>
1006b96c4:     	add	x0, x0, #0x42c
1006b96c8:     	mov	x4, #0x0                ; =0
1006b96cc:     	mov	x5, #0x0                ; =0
1006b96d0:     	mov	x6, #0x0                ; =0
1006b96d4:     	bl	0x102401f44 <_Nuitka_Function_New>
1006b96d8:     	mov	x28, x0
1006b96dc:     	mov	w8, #0x23               ; =35
1006b96e0:     	str	w8, [x23, #0x28]
1006b96e4:     	stp	x0, x19, [x29, #-0xa0]
1006b96e8:     	ldr	x2, [x24, #0xd8]
1006b96ec:     	sub	x3, x29, #0xa0
1006b96f0:     	mov	x0, x22
1006b96f4:     	mov	x1, x27
1006b96f8:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1006b96fc:     	mov	x24, x0
1006b9700:     	ldr	x8, [x27]
1006b9704:     	subs	x8, x8, #0x1
1006b9708:     	str	x8, [x27]
1006b970c:     	b.eq	0x1006b9880 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x3e0>
1006b9710:     	ldr	x8, [x28]
1006b9714:     	subs	x8, x8, #0x1
1006b9718:     	str	x8, [x28]
1006b971c:     	b.eq	0x1006b98a0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x400>
1006b9720:     	cbz	x24, 0x1006b98b4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x414>
1006b9724:     	ldr	x8, [x24]
1006b9728:     	subs	x8, x8, #0x1
1006b972c:     	str	x8, [x24]
1006b9730:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b9734:     	b.ne	0x1006b9748 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x2a8>
1006b9738:     	ldr	x8, [x24, #0x8]
1006b973c:     	ldr	x8, [x8, #0x30]
1006b9740:     	mov	x0, x24
1006b9744:     	blr	x8
1006b9748:     	ldr	x1, [x21, #0x10]
1006b974c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b9750:     	ldr	x2, [x8, #0x2b8]
1006b9754:     	mov	x0, x22
1006b9758:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b975c:     	cbz	x0, 0x1006b9a7c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x5dc>
1006b9760:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b9764:     	ldr	x8, [x8, #0x3a0]
1006b9768:     	cmp	x0, x8
1006b976c:     	b.eq	0x1006b991c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x47c>
1006b9770:     	mov	w24, #0x0               ; =0
1006b9774:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b9778:     	ldr	x8, [x8, #0x380]
1006b977c:     	cmp	x0, x8
1006b9780:     	b.eq	0x1006b992c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x48c>
1006b9784:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b9788:     	ldr	x8, [x8, #0x388]
1006b978c:     	cmp	x0, x8
1006b9790:     	b.eq	0x1006b992c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x48c>
1006b9794:     	ldr	x8, [x0, #0x8]
1006b9798:     	ldr	x9, [x8, #0x60]
1006b979c:     	cbz	x9, 0x1006b98d8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x438>
1006b97a0:     	ldr	x9, [x9, #0x48]
1006b97a4:     	cbz	x9, 0x1006b98d8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x438>
1006b97a8:     	mov	x27, x0
1006b97ac:     	blr	x9
1006b97b0:     	sxtw	x0, w0
1006b97b4:     	b	0x1006b990c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x46c>
1006b97b8:     	ldr	q0, [x22, #0x60]
1006b97bc:     	str	q0, [sp, #0xa0]
1006b97c0:     	ldr	x8, [x22, #0x70]
1006b97c4:     	str	x8, [sp, #0xb0]
1006b97c8:     	stp	xzr, xzr, [x22, #0x68]
1006b97cc:     	str	xzr, [x22, #0x60]
1006b97d0:     	str	x8, [sp, #0x70]
1006b97d4:     	ldr	q0, [sp, #0xa0]
1006b97d8:     	str	q0, [sp, #0x60]
1006b97dc:     	mov	w27, #0x22              ; =34
1006b97e0:     	ldr	q0, [sp, #0x60]
1006b97e4:     	str	q0, [sp, #0xa0]
1006b97e8:     	mov	x24, x8
1006b97ec:     	str	x8, [sp, #0xb0]
1006b97f0:     	cbnz	x8, 0x1006b9ddc <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x93c>
1006b97f4:     	mov	x0, x23
1006b97f8:     	mov	x1, x27
1006b97fc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006b9800:     	ldr	x8, [sp, #0xb0]
1006b9804:     	cbnz	x8, 0x1006b9e0c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x96c>
1006b9808:     	b	0x1006b9e34 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x994>
1006b980c:     	ldr	x8, [x24, #0x8]
1006b9810:     	ldr	x8, [x8, #0x30]
1006b9814:     	mov	x28, x25
1006b9818:     	mov	x25, x27
1006b981c:     	mov	x27, x0
1006b9820:     	mov	x0, x24
1006b9824:     	blr	x8
1006b9828:     	mov	x0, x27
1006b982c:     	mov	x27, x25
1006b9830:     	mov	x25, x28
1006b9834:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b9838:     	cbnz	x0, 0x1006b9640 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x1a0>
1006b983c:     	mov	x24, #0x0               ; =0
1006b9840:     	ldr	q0, [x22, #0x60]
1006b9844:     	str	q0, [sp, #0xa0]
1006b9848:     	ldr	x8, [x22, #0x70]
1006b984c:     	str	x8, [sp, #0xb0]
1006b9850:     	stp	xzr, xzr, [x22, #0x68]
1006b9854:     	str	xzr, [x22, #0x60]
1006b9858:     	mov	w27, #0x22              ; =34
1006b985c:     	b	0x1006b9d60 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x8c0>
1006b9860:     	ldr	q0, [x22, #0x60]
1006b9864:     	str	q0, [sp, #0xa0]
1006b9868:     	ldr	x8, [x22, #0x70]
1006b986c:     	str	x8, [sp, #0xb0]
1006b9870:     	stp	xzr, xzr, [x22, #0x68]
1006b9874:     	str	xzr, [x22, #0x60]
1006b9878:     	mov	w1, #0x23               ; =35
1006b987c:     	b	0x1006b9a98 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x5f8>
1006b9880:     	ldr	x8, [x27, #0x8]
1006b9884:     	ldr	x8, [x8, #0x30]
1006b9888:     	mov	x0, x27
1006b988c:     	blr	x8
1006b9890:     	ldr	x8, [x28]
1006b9894:     	subs	x8, x8, #0x1
1006b9898:     	str	x8, [x28]
1006b989c:     	b.ne	0x1006b9720 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x280>
1006b98a0:     	ldr	x8, [x28, #0x8]
1006b98a4:     	ldr	x8, [x8, #0x30]
1006b98a8:     	mov	x0, x28
1006b98ac:     	blr	x8
1006b98b0:     	cbnz	x24, 0x1006b9724 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x284>
1006b98b4:     	ldr	q0, [x22, #0x60]
1006b98b8:     	str	q0, [sp, #0xa0]
1006b98bc:     	ldr	x8, [x22, #0x70]
1006b98c0:     	str	x8, [sp, #0xb0]
1006b98c4:     	stp	xzr, xzr, [x22, #0x68]
1006b98c8:     	str	xzr, [x22, #0x60]
1006b98cc:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b98d0:     	mov	w1, #0x23               ; =35
1006b98d4:     	b	0x1006b9a98 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x5f8>
1006b98d8:     	ldr	x9, [x8, #0x70]
1006b98dc:     	cbz	x9, 0x1006b98f4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x454>
1006b98e0:     	ldr	x9, [x9]
1006b98e4:     	cbz	x9, 0x1006b98f4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x454>
1006b98e8:     	mov	x27, x0
1006b98ec:     	blr	x9
1006b98f0:     	b	0x1006b990c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x46c>
1006b98f4:     	ldr	x8, [x8, #0x68]
1006b98f8:     	cbz	x8, 0x1006b991c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x47c>
1006b98fc:     	ldr	x8, [x8]
1006b9900:     	cbz	x8, 0x1006b991c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x47c>
1006b9904:     	mov	x27, x0
1006b9908:     	blr	x8
1006b990c:     	cmp	x0, #0x0
1006b9910:     	b.le	0x1006b9924 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x484>
1006b9914:     	mov	w24, #0x1               ; =1
1006b9918:     	b	0x1006b9928 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x488>
1006b991c:     	mov	w24, #0x1               ; =1
1006b9920:     	b	0x1006b992c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x48c>
1006b9924:     	csetm	w24, ne
1006b9928:     	mov	x0, x27
1006b992c:     	ldr	x8, [x0]
1006b9930:     	subs	x8, x8, #0x1
1006b9934:     	str	x8, [x0]
1006b9938:     	b.ne	0x1006b9948 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x4a8>
1006b993c:     	ldr	x8, [x0, #0x8]
1006b9940:     	ldr	x8, [x8, #0x30]
1006b9944:     	blr	x8
1006b9948:     	cbz	w24, 0x1006b9a10 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x570>
1006b994c:     	cmn	w24, #0x1
1006b9950:     	b.eq	0x1006b9a7c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x5dc>
1006b9954:     	ldr	x1, [x21, #0x10]
1006b9958:     	mov	w8, #0x26               ; =38
1006b995c:     	str	w8, [x23, #0x28]
1006b9960:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006b9964:     	add	x8, x8, #0xf78
1006b9968:     	ldr	x2, [x8, #0x190]
1006b996c:     	mov	x0, x22
1006b9970:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006b9974:     	cbz	x0, 0x1006ba200 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xd60>
1006b9978:     	mov	x27, x0
1006b997c:     	mov	w8, #0x22               ; =34
1006b9980:     	str	w8, [x23, #0x28]
1006b9984:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b9988:     	ldr	x2, [x8, #0x2c8]
1006b998c:     	mov	x0, x22
1006b9990:     	ldr	x24, [sp, #0x30]
1006b9994:     	mov	x1, x24
1006b9998:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006b999c:     	cbz	x0, 0x1006b99f0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x550>
1006b99a0:     	ldr	x8, [x0]
1006b99a4:     	subs	x8, x8, #0x1
1006b99a8:     	str	x8, [x0]
1006b99ac:     	b.eq	0x1006ba2e8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xe48>
1006b99b0:     	ldr	x8, [x26]
1006b99b4:     	subs	x8, x8, #0x1
1006b99b8:     	str	x8, [x26]
1006b99bc:     	b.eq	0x1006ba304 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xe64>
1006b99c0:     	ldr	x0, [sp, #0x38]
1006b99c4:     	ldr	x8, [x0]
1006b99c8:     	subs	x8, x8, #0x1
1006b99cc:     	str	x8, [x0]
1006b99d0:     	b.eq	0x1006ba328 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xe88>
1006b99d4:     	ldr	x8, [x24]
1006b99d8:     	subs	x8, x8, #0x1
1006b99dc:     	str	x8, [x24]
1006b99e0:     	b.eq	0x1006ba344 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xea4>
1006b99e4:     	ldr	x0, [x22, #0x38]
1006b99e8:     	bl	0x1006b66d8 <_popFrameStack>
1006b99ec:     	b	0x1006ba140 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xca0>
1006b99f0:     	ldr	q0, [x22, #0x60]
1006b99f4:     	str	q0, [sp, #0xa0]
1006b99f8:     	ldr	x8, [x22, #0x70]
1006b99fc:     	str	x8, [sp, #0xb0]
1006b9a00:     	stp	xzr, xzr, [x22, #0x68]
1006b9a04:     	str	xzr, [x22, #0x60]
1006b9a08:     	mov	w27, #0x22              ; =34
1006b9a0c:     	b	0x1006b9d5c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x8bc>
1006b9a10:     	ldr	x27, [x20, #0x10]
1006b9a14:     	ldr	x1, [x21, #0x10]
1006b9a18:     	mov	w8, #0x24               ; =36
1006b9a1c:     	str	w8, [x23, #0x28]
1006b9a20:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006b9a24:     	add	x8, x8, #0xf78
1006b9a28:     	ldr	x2, [x8, #0x190]
1006b9a2c:     	mov	x0, x22
1006b9a30:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006b9a34:     	cbz	x0, 0x1006b9a7c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x5dc>
1006b9a38:     	mov	x24, x0
1006b9a3c:     	mov	x0, x27
1006b9a40:     	mov	x1, x24
1006b9a44:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
1006b9a48:     	mov	x27, x0
1006b9a4c:     	ldr	x8, [x24]
1006b9a50:     	subs	x8, x8, #0x1
1006b9a54:     	str	x8, [x24]
1006b9a58:     	b.ne	0x1006b9a6c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x5cc>
1006b9a5c:     	ldr	x8, [x24, #0x8]
1006b9a60:     	ldr	x8, [x8, #0x30]
1006b9a64:     	mov	x0, x24
1006b9a68:     	blr	x8
1006b9a6c:     	cmp	w27, #0x1
1006b9a70:     	b.eq	0x1006ba238 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xd98>
1006b9a74:     	cmn	w27, #0x1
1006b9a78:     	b.ne	0x1006b9954 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x4b4>
1006b9a7c:     	ldr	q0, [x22, #0x60]
1006b9a80:     	str	q0, [sp, #0xa0]
1006b9a84:     	ldr	x8, [x22, #0x70]
1006b9a88:     	str	x8, [sp, #0xb0]
1006b9a8c:     	stp	xzr, xzr, [x22, #0x68]
1006b9a90:     	str	xzr, [x22, #0x60]
1006b9a94:     	mov	w1, #0x24               ; =36
1006b9a98:     	ldr	q0, [sp, #0xa0]
1006b9a9c:     	stur	q0, [x29, #-0x80]
1006b9aa0:     	ldr	x8, [sp, #0xb0]
1006b9aa4:     	stur	x8, [x29, #-0x70]
1006b9aa8:     	stp	xzr, xzr, [sp, #0xa8]
1006b9aac:     	str	xzr, [sp, #0xa0]
1006b9ab0:     	ldr	x24, [x22, #0x140]
1006b9ab4:     	cbz	x24, 0x1006b9ac4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x624>
1006b9ab8:     	ldr	x8, [x24]
1006b9abc:     	add	x8, x8, #0x1
1006b9ac0:     	str	x8, [x24]
1006b9ac4:     	ldur	x25, [x29, #-0x70]
1006b9ac8:     	mov	x0, x23
1006b9acc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006b9ad0:     	cbz	x25, 0x1006b9ae4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x644>
1006b9ad4:     	str	x25, [x0, #0x10]
1006b9ad8:     	ldr	x8, [x25]
1006b9adc:     	add	x8, x8, #0x1
1006b9ae0:     	str	x8, [x25]
1006b9ae4:     	ldur	x8, [x29, #-0x70]
1006b9ae8:     	cbz	x8, 0x1006b9b14 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x674>
1006b9aec:     	ldr	x9, [x8]
1006b9af0:     	subs	x9, x9, #0x1
1006b9af4:     	str	x9, [x8]
1006b9af8:     	b.ne	0x1006b9b14 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x674>
1006b9afc:     	ldr	x9, [x8, #0x8]
1006b9b00:     	ldr	x9, [x9, #0x30]
1006b9b04:     	mov	x25, x0
1006b9b08:     	mov	x0, x8
1006b9b0c:     	blr	x9
1006b9b10:     	mov	x0, x25
1006b9b14:     	stur	x0, [x29, #-0x70]
1006b9b18:     	sub	x1, x29, #0x80
1006b9b1c:     	mov	x0, x22
1006b9b20:     	bl	0x1006b7914 <_PUBLISH_CURRENT_EXCEPTION>
1006b9b24:     	ldr	x8, [x22, #0x140]
1006b9b28:     	ldr	x1, [x8, #0x8]
1006b9b2c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b9b30:     	ldr	x8, [x8, #0xc0]
1006b9b34:     	ldr	x2, [x8]
1006b9b38:     	mov	x0, x22
1006b9b3c:     	bl	0x1006b7a54 <_EXCEPTION_MATCH_BOOL>
1006b9b40:     	mov	x25, x0
1006b9b44:     	cbz	w0, 0x1006b9be0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x740>
1006b9b48:     	ldr	x8, [x22, #0x140]
1006b9b4c:     	ldr	x9, [x8, #0x8]
1006b9b50:     	ldr	x10, [x8, #0x28]
1006b9b54:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b9b58:     	ldr	x27, [x27, #0x388]
1006b9b5c:     	cmp	x10, #0x0
1006b9b60:     	csel	x10, x27, x10, eq
1006b9b64:     	mov	w11, #0x22              ; =34
1006b9b68:     	str	w11, [x23, #0x28]
1006b9b6c:     	stp	x9, x8, [x29, #-0xa0]
1006b9b70:     	stur	x10, [x29, #-0x90]
1006b9b74:     	sub	x2, x29, #0xa0
1006b9b78:     	mov	x0, x22
1006b9b7c:     	ldr	x1, [sp, #0x30]
1006b9b80:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006b9b84:     	cbz	x0, 0x1006b9c00 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x760>
1006b9b88:     	mov	x28, x0
1006b9b8c:     	str	w25, [sp, #0x2c]
1006b9b90:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b9b94:     	ldr	x8, [x8, #0x3a0]
1006b9b98:     	cmp	x0, x8
1006b9b9c:     	b.eq	0x1006b9c5c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x7bc>
1006b9ba0:     	mov	w25, #0x0               ; =0
1006b9ba4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b9ba8:     	ldr	x8, [x8, #0x380]
1006b9bac:     	cmp	x28, x8
1006b9bb0:     	b.eq	0x1006b9c60 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x7c0>
1006b9bb4:     	cmp	x28, x27
1006b9bb8:     	b.eq	0x1006b9c60 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x7c0>
1006b9bbc:     	ldr	x8, [x28, #0x8]
1006b9bc0:     	ldr	x9, [x8, #0x60]
1006b9bc4:     	cbz	x9, 0x1006b9c20 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x780>
1006b9bc8:     	ldr	x9, [x9, #0x48]
1006b9bcc:     	cbz	x9, 0x1006b9c20 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x780>
1006b9bd0:     	mov	x0, x28
1006b9bd4:     	blr	x9
1006b9bd8:     	sxtw	x0, w0
1006b9bdc:     	b	0x1006b9c54 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x7b4>
1006b9be0:     	add	x1, sp, #0xa0
1006b9be4:     	mov	x0, x22
1006b9be8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006b9bec:     	tbz	w0, #0x0, 0x1006ba3b0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xf10>
1006b9bf0:     	mov	w27, #0x0               ; =0
1006b9bf4:     	ldr	x8, [sp, #0xb0]
1006b9bf8:     	cbnz	x8, 0x1006b9cd8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x838>
1006b9bfc:     	b	0x1006b9cec <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x84c>
1006b9c00:     	ldr	q0, [x22, #0x60]
1006b9c04:     	str	q0, [sp, #0xa0]
1006b9c08:     	ldr	x8, [x22, #0x70]
1006b9c0c:     	str	x8, [sp, #0xb0]
1006b9c10:     	stp	xzr, xzr, [x22, #0x68]
1006b9c14:     	str	xzr, [x22, #0x60]
1006b9c18:     	mov	w27, #0x22              ; =34
1006b9c1c:     	b	0x1006b9cec <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x84c>
1006b9c20:     	ldr	x9, [x8, #0x70]
1006b9c24:     	cbz	x9, 0x1006b9c3c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x79c>
1006b9c28:     	ldr	x9, [x9]
1006b9c2c:     	cbz	x9, 0x1006b9c3c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x79c>
1006b9c30:     	mov	x0, x28
1006b9c34:     	blr	x9
1006b9c38:     	b	0x1006b9c54 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x7b4>
1006b9c3c:     	ldr	x8, [x8, #0x68]
1006b9c40:     	cbz	x8, 0x1006b9c5c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x7bc>
1006b9c44:     	ldr	x8, [x8]
1006b9c48:     	cbz	x8, 0x1006b9c5c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x7bc>
1006b9c4c:     	mov	x0, x28
1006b9c50:     	blr	x8
1006b9c54:     	cmp	x0, #0x0
1006b9c58:     	b.le	0x1006ba220 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xd80>
1006b9c5c:     	mov	w25, #0x1               ; =1
1006b9c60:     	ldr	x8, [x28]
1006b9c64:     	subs	x8, x8, #0x1
1006b9c68:     	str	x8, [x28]
1006b9c6c:     	b.ne	0x1006b9c80 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x7e0>
1006b9c70:     	ldr	x8, [x28, #0x8]
1006b9c74:     	ldr	x8, [x8, #0x30]
1006b9c78:     	mov	x0, x28
1006b9c7c:     	blr	x8
1006b9c80:     	cbz	w25, 0x1006b9cb4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x814>
1006b9c84:     	cmn	w25, #0x1
1006b9c88:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b9c8c:     	b.ne	0x1006ba0cc <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xc2c>
1006b9c90:     	ldr	q0, [x22, #0x60]
1006b9c94:     	str	q0, [sp, #0xa0]
1006b9c98:     	ldr	x8, [x22, #0x70]
1006b9c9c:     	str	x8, [sp, #0xb0]
1006b9ca0:     	stp	xzr, xzr, [x22, #0x68]
1006b9ca4:     	str	xzr, [x22, #0x60]
1006b9ca8:     	mov	w27, #0x22              ; =34
1006b9cac:     	ldr	w25, [sp, #0x2c]
1006b9cb0:     	b	0x1006b9cec <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x84c>
1006b9cb4:     	add	x1, sp, #0xa0
1006b9cb8:     	mov	x0, x22
1006b9cbc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006b9cc0:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b9cc4:     	tbz	w0, #0x0, 0x1006ba3c0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xf20>
1006b9cc8:     	mov	w27, #0x0               ; =0
1006b9ccc:     	ldr	w25, [sp, #0x2c]
1006b9cd0:     	ldr	x8, [sp, #0xb0]
1006b9cd4:     	cbz	x8, 0x1006b9cec <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x84c>
1006b9cd8:     	ldr	x9, [x8, #0x18]
1006b9cdc:     	cmp	x9, x23
1006b9ce0:     	b.ne	0x1006b9cec <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x84c>
1006b9ce4:     	ldr	w8, [x8, #0x24]
1006b9ce8:     	str	w8, [x23, #0x28]
1006b9cec:     	ldr	q0, [sp, #0xa0]
1006b9cf0:     	stur	q0, [x29, #-0xa0]
1006b9cf4:     	ldr	x8, [sp, #0xb0]
1006b9cf8:     	stur	x8, [x29, #-0x90]
1006b9cfc:     	stp	xzr, xzr, [sp, #0xa8]
1006b9d00:     	str	xzr, [sp, #0xa0]
1006b9d04:     	ldr	x0, [x22, #0x140]
1006b9d08:     	str	x24, [x22, #0x140]
1006b9d0c:     	cbz	x0, 0x1006b9d2c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x88c>
1006b9d10:     	ldr	x8, [x0]
1006b9d14:     	subs	x8, x8, #0x1
1006b9d18:     	str	x8, [x0]
1006b9d1c:     	b.ne	0x1006b9d2c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x88c>
1006b9d20:     	ldr	x8, [x0, #0x8]
1006b9d24:     	ldr	x8, [x8, #0x30]
1006b9d28:     	blr	x8
1006b9d2c:     	ldur	q0, [x29, #-0xa0]
1006b9d30:     	str	q0, [sp, #0x80]
1006b9d34:     	ldur	x8, [x29, #-0x90]
1006b9d38:     	str	x8, [sp, #0x90]
1006b9d3c:     	stp	xzr, xzr, [sp, #0xa8]
1006b9d40:     	str	xzr, [sp, #0xa0]
1006b9d44:     	ldr	x24, [sp, #0x30]
1006b9d48:     	cbz	w25, 0x1006ba08c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xbec>
1006b9d4c:     	ldur	q0, [x29, #-0xa0]
1006b9d50:     	str	q0, [sp, #0xa0]
1006b9d54:     	ldur	x8, [x29, #-0x90]
1006b9d58:     	str	x8, [sp, #0xb0]
1006b9d5c:     	ldr	x0, [sp, #0x38]
1006b9d60:     	ldr	q0, [sp, #0xa0]
1006b9d64:     	str	q0, [sp, #0x60]
1006b9d68:     	ldr	x8, [sp, #0xb0]
1006b9d6c:     	str	x8, [sp, #0x70]
1006b9d70:     	stp	xzr, xzr, [sp, #0xa8]
1006b9d74:     	str	xzr, [sp, #0xa0]
1006b9d78:     	ldr	x8, [x26]
1006b9d7c:     	subs	x8, x8, #0x1
1006b9d80:     	str	x8, [x26]
1006b9d84:     	b.ne	0x1006b9da0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x900>
1006b9d88:     	ldr	x8, [x26, #0x8]
1006b9d8c:     	ldr	x8, [x8, #0x30]
1006b9d90:     	mov	x25, x0
1006b9d94:     	mov	x0, x26
1006b9d98:     	blr	x8
1006b9d9c:     	mov	x0, x25
1006b9da0:     	cbz	x0, 0x1006b9db4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x914>
1006b9da4:     	ldr	x8, [x0]
1006b9da8:     	subs	x8, x8, #0x1
1006b9dac:     	str	x8, [x0]
1006b9db0:     	b.eq	0x1006ba050 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xbb0>
1006b9db4:     	cbz	x24, 0x1006b9dc8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x928>
1006b9db8:     	ldr	x8, [x24]
1006b9dbc:     	subs	x8, x8, #0x1
1006b9dc0:     	str	x8, [x24]
1006b9dc4:     	b.eq	0x1006ba064 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xbc4>
1006b9dc8:     	ldr	q0, [sp, #0x60]
1006b9dcc:     	str	q0, [sp, #0xa0]
1006b9dd0:     	ldr	x24, [sp, #0x70]
1006b9dd4:     	str	x24, [sp, #0xb0]
1006b9dd8:     	cbz	x24, 0x1006b97f4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x354>
1006b9ddc:     	ldr	x8, [x24, #0x18]
1006b9de0:     	cmp	x8, x23
1006b9de4:     	b.eq	0x1006b9e38 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x998>
1006b9de8:     	mov	x0, x23
1006b9dec:     	mov	x1, x27
1006b9df0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006b9df4:     	str	x24, [x0, #0x10]
1006b9df8:     	ldr	x8, [x24]
1006b9dfc:     	add	x8, x8, #0x1
1006b9e00:     	str	x8, [x24]
1006b9e04:     	ldr	x8, [sp, #0xb0]
1006b9e08:     	cbz	x8, 0x1006b9e34 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x994>
1006b9e0c:     	ldr	x9, [x8]
1006b9e10:     	subs	x9, x9, #0x1
1006b9e14:     	str	x9, [x8]
1006b9e18:     	b.ne	0x1006b9e34 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x994>
1006b9e1c:     	ldr	x9, [x8, #0x8]
1006b9e20:     	ldr	x9, [x9, #0x30]
1006b9e24:     	mov	x24, x0
1006b9e28:     	mov	x0, x8
1006b9e2c:     	blr	x9
1006b9e30:     	mov	x0, x24
1006b9e34:     	str	x0, [sp, #0xb0]
1006b9e38:     	stp	x20, x19, [sp, #0x8]
1006b9e3c:     	str	x21, [sp]
1006b9e40:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
1006b9e44:     	add	x1, x1, #0x2b7
1006b9e48:     	mov	x0, x23
1006b9e4c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006b9e50:     	ldr	x0, [x28, #0x270]
1006b9e54:     	cmp	x23, x0
1006b9e58:     	b.ne	0x1006b9e7c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x9dc>
1006b9e5c:     	ldr	x8, [x0]
1006b9e60:     	subs	x8, x8, #0x1
1006b9e64:     	str	x8, [x0]
1006b9e68:     	b.ne	0x1006b9e78 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x9d8>
1006b9e6c:     	ldr	x8, [x0, #0x8]
1006b9e70:     	ldr	x8, [x8, #0x30]
1006b9e74:     	blr	x8
1006b9e78:     	str	xzr, [x28, #0x270]
1006b9e7c:     	ldr	x8, [x22, #0x38]
1006b9e80:     	ldr	x9, [x8, #0x8]
1006b9e84:     	ldp	x23, x9, [x9, #0x28]
1006b9e88:     	str	x9, [x8, #0x8]
1006b9e8c:     	mov	w8, #-0x1               ; =-1
1006b9e90:     	str	w8, [x23, #0x40]
1006b9e94:     	ldr	x0, [x23, #0x10]
1006b9e98:     	cbz	x0, 0x1006b9eb0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xa10>
1006b9e9c:     	str	xzr, [x23, #0x10]
1006b9ea0:     	ldr	x8, [x0]
1006b9ea4:     	subs	x8, x8, #0x1
1006b9ea8:     	str	x8, [x0]
1006b9eac:     	b.eq	0x1006ba030 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xb90>
1006b9eb0:     	ldr	x8, [x23]
1006b9eb4:     	subs	x8, x8, #0x1
1006b9eb8:     	str	x8, [x23]
1006b9ebc:     	b.ne	0x1006b9ed0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xa30>
1006b9ec0:     	ldr	x8, [x23, #0x8]
1006b9ec4:     	ldr	x8, [x8, #0x30]
1006b9ec8:     	mov	x0, x23
1006b9ecc:     	blr	x8
1006b9ed0:     	str	xzr, [x23, #0x88]
1006b9ed4:     	ldr	q0, [sp, #0xa0]
1006b9ed8:     	str	q0, [sp, #0x40]
1006b9edc:     	ldr	x8, [sp, #0xb0]
1006b9ee0:     	str	x8, [sp, #0x50]
1006b9ee4:     	stp	xzr, xzr, [sp, #0xa0]
1006b9ee8:     	str	xzr, [sp, #0xb0]
1006b9eec:     	ldr	x8, [x21]
1006b9ef0:     	subs	x8, x8, #0x1
1006b9ef4:     	str	x8, [x21]
1006b9ef8:     	b.eq	0x1006b9ffc <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xb5c>
1006b9efc:     	ldr	x8, [x20]
1006b9f00:     	subs	x8, x8, #0x1
1006b9f04:     	str	x8, [x20]
1006b9f08:     	b.eq	0x1006ba01c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xb7c>
1006b9f0c:     	ldr	q0, [sp, #0x40]
1006b9f10:     	str	q0, [sp, #0xa0]
1006b9f14:     	ldr	x8, [sp, #0x50]
1006b9f18:     	str	x8, [sp, #0xb0]
1006b9f1c:     	ldr	x8, [x19]
1006b9f20:     	subs	x8, x8, #0x1
1006b9f24:     	str	x8, [x19]
1006b9f28:     	b.ne	0x1006b9f3c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xa9c>
1006b9f2c:     	ldr	x8, [x19, #0x8]
1006b9f30:     	ldr	x8, [x8, #0x30]
1006b9f34:     	mov	x0, x19
1006b9f38:     	blr	x8
1006b9f3c:     	ldr	x8, [sp, #0xb0]
1006b9f40:     	ldp	x0, x20, [x22, #0x60]
1006b9f44:     	ldr	x19, [x22, #0x70]
1006b9f48:     	ldr	q0, [sp, #0xa0]
1006b9f4c:     	str	q0, [x22, #0x60]
1006b9f50:     	str	x8, [x22, #0x70]
1006b9f54:     	cbz	x0, 0x1006b9f74 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xad4>
1006b9f58:     	ldr	x8, [x0]
1006b9f5c:     	subs	x8, x8, #0x1
1006b9f60:     	str	x8, [x0]
1006b9f64:     	b.ne	0x1006b9f74 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xad4>
1006b9f68:     	ldr	x8, [x0, #0x8]
1006b9f6c:     	ldr	x8, [x8, #0x30]
1006b9f70:     	blr	x8
1006b9f74:     	cbz	x20, 0x1006b9f98 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xaf8>
1006b9f78:     	ldr	x8, [x20]
1006b9f7c:     	subs	x8, x8, #0x1
1006b9f80:     	str	x8, [x20]
1006b9f84:     	b.ne	0x1006b9f98 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xaf8>
1006b9f88:     	ldr	x8, [x20, #0x8]
1006b9f8c:     	ldr	x8, [x8, #0x30]
1006b9f90:     	mov	x0, x20
1006b9f94:     	blr	x8
1006b9f98:     	mov	x27, #0x0               ; =0
1006b9f9c:     	cbz	x19, 0x1006b9fc0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xb20>
1006b9fa0:     	ldr	x8, [x19]
1006b9fa4:     	subs	x8, x8, #0x1
1006b9fa8:     	str	x8, [x19]
1006b9fac:     	b.ne	0x1006b9fc0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xb20>
1006b9fb0:     	ldr	x8, [x19, #0x8]
1006b9fb4:     	ldr	x8, [x8, #0x30]
1006b9fb8:     	mov	x0, x19
1006b9fbc:     	blr	x8
1006b9fc0:     	ldur	x8, [x29, #-0x60]
1006b9fc4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b9fc8:     	ldr	x9, [x9, #0x10]
1006b9fcc:     	ldr	x9, [x9]
1006b9fd0:     	cmp	x9, x8
1006b9fd4:     	b.ne	0x1006ba3d4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xf34>
1006b9fd8:     	mov	x0, x27
1006b9fdc:     	ldp	x29, x30, [sp, #0x160]
1006b9fe0:     	ldp	x20, x19, [sp, #0x150]
1006b9fe4:     	ldp	x22, x21, [sp, #0x140]
1006b9fe8:     	ldp	x24, x23, [sp, #0x130]
1006b9fec:     	ldp	x26, x25, [sp, #0x120]
1006b9ff0:     	ldp	x28, x27, [sp, #0x110]
1006b9ff4:     	add	sp, sp, #0x170
1006b9ff8:     	ret
1006b9ffc:     	ldr	x8, [x21, #0x8]
1006ba000:     	ldr	x8, [x8, #0x30]
1006ba004:     	mov	x0, x21
1006ba008:     	blr	x8
1006ba00c:     	ldr	x8, [x20]
1006ba010:     	subs	x8, x8, #0x1
1006ba014:     	str	x8, [x20]
1006ba018:     	b.ne	0x1006b9f0c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xa6c>
1006ba01c:     	ldr	x8, [x20, #0x8]
1006ba020:     	ldr	x8, [x8, #0x30]
1006ba024:     	mov	x0, x20
1006ba028:     	blr	x8
1006ba02c:     	b	0x1006b9f0c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xa6c>
1006ba030:     	ldr	x8, [x0, #0x8]
1006ba034:     	ldr	x8, [x8, #0x30]
1006ba038:     	blr	x8
1006ba03c:     	ldr	x8, [x23]
1006ba040:     	subs	x8, x8, #0x1
1006ba044:     	str	x8, [x23]
1006ba048:     	b.ne	0x1006b9ed0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xa30>
1006ba04c:     	b	0x1006b9ec0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xa20>
1006ba050:     	ldr	x8, [x0, #0x8]
1006ba054:     	ldr	x8, [x8, #0x30]
1006ba058:     	blr	x8
1006ba05c:     	cbnz	x24, 0x1006b9db8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x918>
1006ba060:     	b	0x1006b9dc8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x928>
1006ba064:     	ldr	x8, [x24, #0x8]
1006ba068:     	ldr	x8, [x8, #0x30]
1006ba06c:     	mov	x0, x24
1006ba070:     	blr	x8
1006ba074:     	ldr	q0, [sp, #0x60]
1006ba078:     	str	q0, [sp, #0xa0]
1006ba07c:     	ldr	x24, [sp, #0x70]
1006ba080:     	str	x24, [sp, #0xb0]
1006ba084:     	cbnz	x24, 0x1006b9ddc <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x93c>
1006ba088:     	b	0x1006b97f4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x354>
1006ba08c:     	mov	w8, #0x22               ; =34
1006ba090:     	str	w8, [x23, #0x28]
1006ba094:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ba098:     	ldr	x2, [x8, #0x2c8]
1006ba09c:     	mov	x0, x22
1006ba0a0:     	mov	x1, x24
1006ba0a4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006ba0a8:     	cbz	x0, 0x1006ba184 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xce4>
1006ba0ac:     	ldr	x8, [x0]
1006ba0b0:     	subs	x8, x8, #0x1
1006ba0b4:     	str	x8, [x0]
1006ba0b8:     	b.ne	0x1006b9d4c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x8ac>
1006ba0bc:     	ldr	x8, [x0, #0x8]
1006ba0c0:     	ldr	x8, [x8, #0x30]
1006ba0c4:     	blr	x8
1006ba0c8:     	b	0x1006b9d4c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x8ac>
1006ba0cc:     	ldr	x0, [x22, #0x140]
1006ba0d0:     	str	x24, [x22, #0x140]
1006ba0d4:     	cbz	x0, 0x1006ba0f4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xc54>
1006ba0d8:     	ldr	x8, [x0]
1006ba0dc:     	subs	x8, x8, #0x1
1006ba0e0:     	str	x8, [x0]
1006ba0e4:     	b.ne	0x1006ba0f4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xc54>
1006ba0e8:     	ldr	x8, [x0, #0x8]
1006ba0ec:     	ldr	x8, [x8, #0x30]
1006ba0f0:     	blr	x8
1006ba0f4:     	ldr	x0, [x22, #0x38]
1006ba0f8:     	bl	0x1006b66d8 <_popFrameStack>
1006ba0fc:     	ldr	x8, [x26]
1006ba100:     	subs	x8, x8, #0x1
1006ba104:     	str	x8, [x26]
1006ba108:     	ldr	x22, [sp, #0x30]
1006ba10c:     	b.eq	0x1006ba1ac <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xd0c>
1006ba110:     	ldr	x0, [sp, #0x38]
1006ba114:     	ldr	x8, [x0]
1006ba118:     	subs	x8, x8, #0x1
1006ba11c:     	str	x8, [x0]
1006ba120:     	b.eq	0x1006ba1d0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xd30>
1006ba124:     	ldr	x8, [x22]
1006ba128:     	subs	x8, x8, #0x1
1006ba12c:     	str	x8, [x22]
1006ba130:     	b.eq	0x1006ba1ec <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xd4c>
1006ba134:     	ldr	x8, [x27]
1006ba138:     	add	x8, x8, #0x1
1006ba13c:     	str	x8, [x27]
1006ba140:     	ldr	x8, [x21]
1006ba144:     	subs	x8, x8, #0x1
1006ba148:     	str	x8, [x21]
1006ba14c:     	b.ne	0x1006ba160 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xcc0>
1006ba150:     	ldr	x8, [x21, #0x8]
1006ba154:     	ldr	x8, [x8, #0x30]
1006ba158:     	mov	x0, x21
1006ba15c:     	blr	x8
1006ba160:     	ldr	x8, [x20]
1006ba164:     	subs	x8, x8, #0x1
1006ba168:     	str	x8, [x20]
1006ba16c:     	b.ne	0x1006b9fa0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xb00>
1006ba170:     	ldr	x8, [x20, #0x8]
1006ba174:     	ldr	x8, [x8, #0x30]
1006ba178:     	mov	x0, x20
1006ba17c:     	blr	x8
1006ba180:     	b	0x1006b9fa0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xb00>
1006ba184:     	ldr	q0, [x22, #0x60]
1006ba188:     	str	q0, [sp, #0xa0]
1006ba18c:     	ldr	x8, [x22, #0x70]
1006ba190:     	str	x8, [sp, #0xb0]
1006ba194:     	stp	xzr, xzr, [x22, #0x68]
1006ba198:     	str	xzr, [x22, #0x60]
1006ba19c:     	add	x0, sp, #0x80
1006ba1a0:     	bl	0x1006b7c38 <_RELEASE_ERROR_OCCURRED_STATE>
1006ba1a4:     	mov	w27, #0x22              ; =34
1006ba1a8:     	b	0x1006b9d5c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x8bc>
1006ba1ac:     	ldr	x8, [x26, #0x8]
1006ba1b0:     	ldr	x8, [x8, #0x30]
1006ba1b4:     	mov	x0, x26
1006ba1b8:     	blr	x8
1006ba1bc:     	ldr	x0, [sp, #0x38]
1006ba1c0:     	ldr	x8, [x0]
1006ba1c4:     	subs	x8, x8, #0x1
1006ba1c8:     	str	x8, [x0]
1006ba1cc:     	b.ne	0x1006ba124 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xc84>
1006ba1d0:     	ldr	x8, [x0, #0x8]
1006ba1d4:     	ldr	x8, [x8, #0x30]
1006ba1d8:     	blr	x8
1006ba1dc:     	ldr	x8, [x22]
1006ba1e0:     	subs	x8, x8, #0x1
1006ba1e4:     	str	x8, [x22]
1006ba1e8:     	b.ne	0x1006ba134 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xc94>
1006ba1ec:     	ldr	x8, [x22, #0x8]
1006ba1f0:     	ldr	x8, [x8, #0x30]
1006ba1f4:     	mov	x0, x22
1006ba1f8:     	blr	x8
1006ba1fc:     	b	0x1006ba134 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xc94>
1006ba200:     	ldr	q0, [x22, #0x60]
1006ba204:     	str	q0, [sp, #0xa0]
1006ba208:     	ldr	x8, [x22, #0x70]
1006ba20c:     	str	x8, [sp, #0xb0]
1006ba210:     	stp	xzr, xzr, [x22, #0x68]
1006ba214:     	str	xzr, [x22, #0x60]
1006ba218:     	mov	w1, #0x26               ; =38
1006ba21c:     	b	0x1006b9a98 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x5f8>
1006ba220:     	csetm	w25, ne
1006ba224:     	ldr	x8, [x28]
1006ba228:     	subs	x8, x8, #0x1
1006ba22c:     	str	x8, [x28]
1006ba230:     	b.ne	0x1006b9c80 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x7e0>
1006ba234:     	b	0x1006b9c70 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x7d0>
1006ba238:     	ldr	x1, [x21, #0x10]
1006ba23c:     	ldr	x2, [x25, #0x2a0]
1006ba240:     	mov	x0, x22
1006ba244:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ba248:     	cbz	x0, 0x1006ba390 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xef0>
1006ba24c:     	mov	x27, x0
1006ba250:     	stur	x21, [x29, #-0xa0]
1006ba254:     	ldr	x8, [x21]
1006ba258:     	add	x8, x8, #0x1
1006ba25c:     	str	x8, [x21]
1006ba260:     	sub	x0, x29, #0xa0
1006ba264:     	bl	0x1006ba3d8 <_MAKE_FUNCTION_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda>
1006ba268:     	mov	x28, x0
1006ba26c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ba270:     	add	x8, x8, #0x2f8
1006ba274:     	ldr	x9, [x8, #0x18]
1006ba278:     	mov	w10, #0x25              ; =37
1006ba27c:     	str	w10, [x23, #0x28]
1006ba280:     	stp	x0, x9, [x29, #-0x80]
1006ba284:     	ldr	x2, [x8]
1006ba288:     	sub	x3, x29, #0x80
1006ba28c:     	mov	x0, x22
1006ba290:     	mov	x1, x27
1006ba294:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1006ba298:     	mov	x24, x0
1006ba29c:     	ldr	x8, [x27]
1006ba2a0:     	subs	x8, x8, #0x1
1006ba2a4:     	str	x8, [x27]
1006ba2a8:     	b.eq	0x1006ba358 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xeb8>
1006ba2ac:     	ldr	x8, [x28]
1006ba2b0:     	subs	x8, x8, #0x1
1006ba2b4:     	str	x8, [x28]
1006ba2b8:     	b.eq	0x1006ba378 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xed8>
1006ba2bc:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ba2c0:     	cbz	x24, 0x1006ba390 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xef0>
1006ba2c4:     	ldr	x8, [x24]
1006ba2c8:     	subs	x8, x8, #0x1
1006ba2cc:     	str	x8, [x24]
1006ba2d0:     	b.ne	0x1006b9954 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x4b4>
1006ba2d4:     	ldr	x8, [x24, #0x8]
1006ba2d8:     	ldr	x8, [x8, #0x30]
1006ba2dc:     	mov	x0, x24
1006ba2e0:     	blr	x8
1006ba2e4:     	b	0x1006b9954 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x4b4>
1006ba2e8:     	ldr	x8, [x0, #0x8]
1006ba2ec:     	ldr	x8, [x8, #0x30]
1006ba2f0:     	blr	x8
1006ba2f4:     	ldr	x8, [x26]
1006ba2f8:     	subs	x8, x8, #0x1
1006ba2fc:     	str	x8, [x26]
1006ba300:     	b.ne	0x1006b99c0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x520>
1006ba304:     	ldr	x8, [x26, #0x8]
1006ba308:     	ldr	x8, [x8, #0x30]
1006ba30c:     	mov	x0, x26
1006ba310:     	blr	x8
1006ba314:     	ldr	x0, [sp, #0x38]
1006ba318:     	ldr	x8, [x0]
1006ba31c:     	subs	x8, x8, #0x1
1006ba320:     	str	x8, [x0]
1006ba324:     	b.ne	0x1006b99d4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x534>
1006ba328:     	ldr	x8, [x0, #0x8]
1006ba32c:     	ldr	x8, [x8, #0x30]
1006ba330:     	blr	x8
1006ba334:     	ldr	x8, [x24]
1006ba338:     	subs	x8, x8, #0x1
1006ba33c:     	str	x8, [x24]
1006ba340:     	b.ne	0x1006b99e4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x544>
1006ba344:     	ldr	x8, [x24, #0x8]
1006ba348:     	ldr	x8, [x8, #0x30]
1006ba34c:     	mov	x0, x24
1006ba350:     	blr	x8
1006ba354:     	b	0x1006b99e4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x544>
1006ba358:     	ldr	x8, [x27, #0x8]
1006ba35c:     	ldr	x8, [x8, #0x30]
1006ba360:     	mov	x0, x27
1006ba364:     	blr	x8
1006ba368:     	ldr	x8, [x28]
1006ba36c:     	subs	x8, x8, #0x1
1006ba370:     	str	x8, [x28]
1006ba374:     	b.ne	0x1006ba2bc <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xe1c>
1006ba378:     	ldr	x8, [x28, #0x8]
1006ba37c:     	ldr	x8, [x8, #0x30]
1006ba380:     	mov	x0, x28
1006ba384:     	blr	x8
1006ba388:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ba38c:     	cbnz	x24, 0x1006ba2c4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0xe24>
1006ba390:     	ldr	q0, [x22, #0x60]
1006ba394:     	str	q0, [sp, #0xa0]
1006ba398:     	ldr	x8, [x22, #0x70]
1006ba39c:     	str	x8, [sp, #0xb0]
1006ba3a0:     	stp	xzr, xzr, [x22, #0x68]
1006ba3a4:     	str	xzr, [x22, #0x60]
1006ba3a8:     	mov	w1, #0x25               ; =37
1006ba3ac:     	b	0x1006b9a98 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x5f8>
1006ba3b0:     	mov	w27, #0x22              ; =34
1006ba3b4:     	ldr	x8, [sp, #0xb0]
1006ba3b8:     	cbnz	x8, 0x1006b9cd8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x838>
1006ba3bc:     	b	0x1006b9cec <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x84c>
1006ba3c0:     	mov	w27, #0x22              ; =34
1006ba3c4:     	ldr	w25, [sp, #0x2c]
1006ba3c8:     	ldr	x8, [sp, #0xb0]
1006ba3cc:     	cbnz	x8, 0x1006b9cd8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x838>
1006ba3d0:     	b	0x1006b9cec <_impl_backend$services$canvas_collaboration$events$$$function__4_wait+0x84c>
1006ba3d4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001006ba42c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda>:
1006ba42c:     	sub	sp, sp, #0x80
1006ba430:     	stp	x26, x25, [sp, #0x30]
1006ba434:     	stp	x24, x23, [sp, #0x40]
1006ba438:     	stp	x22, x21, [sp, #0x50]
1006ba43c:     	stp	x20, x19, [sp, #0x60]
1006ba440:     	stp	x29, x30, [sp, #0x70]
1006ba444:     	add	x29, sp, #0x70
1006ba448:     	mov	x20, x1
1006ba44c:     	mov	x19, x0
1006ba450:     	stp	xzr, xzr, [sp, #0x10]
1006ba454:     	str	xzr, [sp, #0x20]
1006ba458:     	adrp	x24, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ba45c:     	ldr	x21, [x24, #0x278]
1006ba460:     	cbz	x21, 0x1006ba4a0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x74>
1006ba464:     	ldr	x8, [x21]
1006ba468:     	cmp	x8, #0x2
1006ba46c:     	b.lt	0x1006ba47c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x50>
1006ba470:     	sub	x8, x8, #0x1
1006ba474:     	str	x8, [x21]
1006ba478:     	b	0x1006ba4a0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x74>
1006ba47c:     	ldr	x9, [x21, #0x10]
1006ba480:     	cbz	x9, 0x1006ba4c8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x9c>
1006ba484:     	subs	x8, x8, #0x1
1006ba488:     	str	x8, [x21]
1006ba48c:     	b.ne	0x1006ba4a0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x74>
1006ba490:     	ldr	x8, [x21, #0x8]
1006ba494:     	ldr	x8, [x8, #0x30]
1006ba498:     	mov	x0, x21
1006ba49c:     	blr	x8
1006ba4a0:     	adrp	x22, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ba4a4:     	add	x22, x22, #0x220
1006ba4a8:     	ldr	x1, [x22]
1006ba4ac:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006ba4b0:     	ldr	x2, [x8, #0x960]
1006ba4b4:     	mov	x0, x19
1006ba4b8:     	mov	w3, #0x10               ; =16
1006ba4bc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006ba4c0:     	mov	x21, x0
1006ba4c4:     	str	x0, [x22, #0x58]
1006ba4c8:     	ldr	x9, [x19, #0x38]
1006ba4cc:     	add	x10, x21, #0x58
1006ba4d0:     	ldr	x8, [x9, #0x8]
1006ba4d4:     	str	x8, [x21, #0x88]
1006ba4d8:     	str	x10, [x9, #0x8]
1006ba4dc:     	cbz	x8, 0x1006ba528 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0xfc>
1006ba4e0:     	ldrb	w9, [x8, #0x45]
1006ba4e4:     	cmp	w9, #0x1
1006ba4e8:     	b.eq	0x1006ba508 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0xdc>
1006ba4ec:     	ldr	x9, [x8, #0x38]
1006ba4f0:     	ldr	x10, [x8, #0x20]
1006ba4f4:     	ldrsw	x11, [x10, #0xa8]
1006ba4f8:     	add	x10, x10, x11, lsl #1
1006ba4fc:     	add	x10, x10, #0xb8
1006ba500:     	cmp	x9, x10
1006ba504:     	b.lo	0x1006ba528 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0xfc>
1006ba508:     	ldr	x9, [x21, #0x80]
1006ba50c:     	cbz	x9, 0x1006ba528 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0xfc>
1006ba510:     	ldr	x8, [x8, #0x28]
1006ba514:     	str	x8, [x9, #0x10]
1006ba518:     	cbz	x8, 0x1006ba528 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0xfc>
1006ba51c:     	ldr	x9, [x8]
1006ba520:     	add	x9, x9, #0x1
1006ba524:     	str	x9, [x8]
1006ba528:     	str	wzr, [x21, #0x40]
1006ba52c:     	ldr	x8, [x21]
1006ba530:     	add	x8, x8, #0x1
1006ba534:     	str	x8, [x21]
1006ba538:     	ldr	x8, [x20, #0xe0]
1006ba53c:     	ldr	x1, [x8, #0x10]
1006ba540:     	cbz	x1, 0x1006ba624 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x1f8>
1006ba544:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ba548:     	ldr	x2, [x8, #0x2b8]
1006ba54c:     	mov	x0, x19
1006ba550:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ba554:     	cbz	x0, 0x1006ba608 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x1dc>
1006ba558:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ba55c:     	ldr	x8, [x8, #0x3a0]
1006ba560:     	cmp	x0, x8
1006ba564:     	b.eq	0x1006ba8b0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x484>
1006ba568:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ba56c:     	ldr	x8, [x8, #0x380]
1006ba570:     	cmp	x0, x8
1006ba574:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ba578:     	ldr	x23, [x23, #0x388]
1006ba57c:     	ccmp	x0, x23, #0x4, ne
1006ba580:     	b.ne	0x1006ba8b8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x48c>
1006ba584:     	ldr	x8, [x0]
1006ba588:     	subs	x8, x8, #0x1
1006ba58c:     	str	x8, [x0]
1006ba590:     	b.eq	0x1006ba914 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x4e8>
1006ba594:     	ldr	x8, [x20, #0xd8]
1006ba598:     	ldr	x22, [x8, #0x10]
1006ba59c:     	cbz	x22, 0x1006ba92c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x500>
1006ba5a0:     	ldr	x8, [x20, #0xe0]
1006ba5a4:     	ldr	x1, [x8, #0x10]
1006ba5a8:     	cbz	x1, 0x1006baa8c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x660>
1006ba5ac:     	mov	w8, #0x23               ; =35
1006ba5b0:     	str	w8, [x21, #0x28]
1006ba5b4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006ba5b8:     	add	x8, x8, #0xf78
1006ba5bc:     	ldr	x2, [x8, #0x190]
1006ba5c0:     	mov	x0, x19
1006ba5c4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006ba5c8:     	cbz	x0, 0x1006ba608 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x1dc>
1006ba5cc:     	mov	x23, x0
1006ba5d0:     	mov	x0, x22
1006ba5d4:     	mov	x1, x23
1006ba5d8:     	bl	0x10243c6a4 <_RICH_COMPARE_NE_OBJECT_OBJECT_OBJECT>
1006ba5dc:     	ldr	x8, [x23]
1006ba5e0:     	subs	x8, x8, #0x1
1006ba5e4:     	str	x8, [x23]
1006ba5e8:     	b.ne	0x1006ba604 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x1d8>
1006ba5ec:     	ldr	x8, [x23, #0x8]
1006ba5f0:     	ldr	x8, [x8, #0x30]
1006ba5f4:     	mov	x22, x0
1006ba5f8:     	mov	x0, x23
1006ba5fc:     	blr	x8
1006ba600:     	mov	x0, x22
1006ba604:     	cbnz	x0, 0x1006ba9c8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x59c>
1006ba608:     	ldr	q0, [x19, #0x60]
1006ba60c:     	str	q0, [sp, #0x10]
1006ba610:     	ldr	x8, [x19, #0x70]
1006ba614:     	str	x8, [sp, #0x20]
1006ba618:     	stp	xzr, xzr, [x19, #0x68]
1006ba61c:     	str	xzr, [x19, #0x60]
1006ba620:     	b	0x1006ba6f0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x2c4>
1006ba624:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ba628:     	ldr	x2, [x8, #0x318]
1006ba62c:     	add	x1, sp, #0x10
1006ba630:     	mov	x0, x19
1006ba634:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1006ba638:     	ldr	x8, [sp, #0x10]
1006ba63c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ba640:     	ldr	x25, [x25, #0x388]
1006ba644:     	cmp	x8, x25
1006ba648:     	b.eq	0x1006ba668 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x23c>
1006ba64c:     	cbz	x8, 0x1006ba668 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x23c>
1006ba650:     	add	x8, sp, #0x10
1006ba654:     	add	x1, sp, #0x10
1006ba658:     	orr	x2, x8, #0x8
1006ba65c:     	add	x3, x8, #0x10
1006ba660:     	mov	x0, x19
1006ba664:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006ba668:     	ldr	x22, [sp, #0x18]
1006ba66c:     	ldr	x23, [x19, #0x140]
1006ba670:     	cmp	x23, x22
1006ba674:     	b.eq	0x1006ba6f0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x2c4>
1006ba678:     	cbz	x23, 0x1006ba6f0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x2c4>
1006ba67c:     	cmp	x23, x25
1006ba680:     	b.eq	0x1006ba6f0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x2c4>
1006ba684:     	mov	x0, x23
1006ba688:     	mov	x8, x0
1006ba68c:     	ldr	x0, [x0, #0x30]
1006ba690:     	cbz	x0, 0x1006ba6bc <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x290>
1006ba694:     	cmp	x0, x22
1006ba698:     	b.ne	0x1006ba688 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x25c>
1006ba69c:     	str	xzr, [x8, #0x30]
1006ba6a0:     	ldr	x8, [x0]
1006ba6a4:     	subs	x8, x8, #0x1
1006ba6a8:     	str	x8, [x0]
1006ba6ac:     	b.ne	0x1006ba6bc <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x290>
1006ba6b0:     	ldr	x8, [x0, #0x8]
1006ba6b4:     	ldr	x8, [x8, #0x30]
1006ba6b8:     	blr	x8
1006ba6bc:     	ldr	x8, [x23]
1006ba6c0:     	add	x8, x8, #0x1
1006ba6c4:     	str	x8, [x23]
1006ba6c8:     	ldr	x0, [x22, #0x30]
1006ba6cc:     	str	x23, [x22, #0x30]
1006ba6d0:     	cbz	x0, 0x1006ba6f0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x2c4>
1006ba6d4:     	ldr	x8, [x0]
1006ba6d8:     	subs	x8, x8, #0x1
1006ba6dc:     	str	x8, [x0]
1006ba6e0:     	b.ne	0x1006ba6f0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x2c4>
1006ba6e4:     	ldr	x8, [x0, #0x8]
1006ba6e8:     	ldr	x8, [x8, #0x30]
1006ba6ec:     	blr	x8
1006ba6f0:     	ldr	x22, [sp, #0x20]
1006ba6f4:     	cbz	x22, 0x1006ba72c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x300>
1006ba6f8:     	ldr	x8, [x22, #0x18]
1006ba6fc:     	cmp	x8, x21
1006ba700:     	b.eq	0x1006ba76c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x340>
1006ba704:     	mov	x0, x21
1006ba708:     	mov	w1, #0x23               ; =35
1006ba70c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ba710:     	str	x22, [x0, #0x10]
1006ba714:     	ldr	x8, [x22]
1006ba718:     	add	x8, x8, #0x1
1006ba71c:     	str	x8, [x22]
1006ba720:     	ldr	x8, [sp, #0x20]
1006ba724:     	cbnz	x8, 0x1006ba740 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x314>
1006ba728:     	b	0x1006ba768 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x33c>
1006ba72c:     	mov	x0, x21
1006ba730:     	mov	w1, #0x23               ; =35
1006ba734:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ba738:     	ldr	x8, [sp, #0x20]
1006ba73c:     	cbz	x8, 0x1006ba768 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x33c>
1006ba740:     	ldr	x9, [x8]
1006ba744:     	subs	x9, x9, #0x1
1006ba748:     	str	x9, [x8]
1006ba74c:     	b.ne	0x1006ba768 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x33c>
1006ba750:     	ldr	x9, [x8, #0x8]
1006ba754:     	ldr	x9, [x9, #0x30]
1006ba758:     	mov	x22, x0
1006ba75c:     	mov	x0, x8
1006ba760:     	blr	x9
1006ba764:     	mov	x0, x22
1006ba768:     	str	x0, [sp, #0x20]
1006ba76c:     	ldp	x9, x8, [x20, #0xd8]
1006ba770:     	stp	x8, x9, [sp]
1006ba774:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
1006ba778:     	add	x1, x1, #0x2bb
1006ba77c:     	mov	x0, x21
1006ba780:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006ba784:     	ldr	x0, [x24, #0x278]
1006ba788:     	cmp	x21, x0
1006ba78c:     	b.ne	0x1006ba7b0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x384>
1006ba790:     	ldr	x8, [x0]
1006ba794:     	subs	x8, x8, #0x1
1006ba798:     	str	x8, [x0]
1006ba79c:     	b.ne	0x1006ba7ac <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x380>
1006ba7a0:     	ldr	x8, [x0, #0x8]
1006ba7a4:     	ldr	x8, [x8, #0x30]
1006ba7a8:     	blr	x8
1006ba7ac:     	str	xzr, [x24, #0x278]
1006ba7b0:     	ldr	x8, [x19, #0x38]
1006ba7b4:     	ldr	x9, [x8, #0x8]
1006ba7b8:     	ldp	x20, x9, [x9, #0x28]
1006ba7bc:     	str	x9, [x8, #0x8]
1006ba7c0:     	mov	w8, #-0x1               ; =-1
1006ba7c4:     	str	w8, [x20, #0x40]
1006ba7c8:     	ldr	x0, [x20, #0x10]
1006ba7cc:     	cbz	x0, 0x1006ba7e4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x3b8>
1006ba7d0:     	str	xzr, [x20, #0x10]
1006ba7d4:     	ldr	x8, [x0]
1006ba7d8:     	subs	x8, x8, #0x1
1006ba7dc:     	str	x8, [x0]
1006ba7e0:     	b.eq	0x1006ba890 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x464>
1006ba7e4:     	ldr	x8, [x20]
1006ba7e8:     	subs	x8, x8, #0x1
1006ba7ec:     	str	x8, [x20]
1006ba7f0:     	b.ne	0x1006ba804 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x3d8>
1006ba7f4:     	ldr	x8, [x20, #0x8]
1006ba7f8:     	ldr	x8, [x8, #0x30]
1006ba7fc:     	mov	x0, x20
1006ba800:     	blr	x8
1006ba804:     	str	xzr, [x20, #0x88]
1006ba808:     	ldr	x8, [sp, #0x20]
1006ba80c:     	ldp	x0, x21, [x19, #0x60]
1006ba810:     	ldr	x20, [x19, #0x70]
1006ba814:     	ldr	q0, [sp, #0x10]
1006ba818:     	str	q0, [x19, #0x60]
1006ba81c:     	str	x8, [x19, #0x70]
1006ba820:     	cbz	x0, 0x1006ba840 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x414>
1006ba824:     	ldr	x8, [x0]
1006ba828:     	subs	x8, x8, #0x1
1006ba82c:     	str	x8, [x0]
1006ba830:     	b.ne	0x1006ba840 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x414>
1006ba834:     	ldr	x8, [x0, #0x8]
1006ba838:     	ldr	x8, [x8, #0x30]
1006ba83c:     	blr	x8
1006ba840:     	cbz	x21, 0x1006ba864 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x438>
1006ba844:     	ldr	x8, [x21]
1006ba848:     	subs	x8, x8, #0x1
1006ba84c:     	str	x8, [x21]
1006ba850:     	b.ne	0x1006ba864 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x438>
1006ba854:     	ldr	x8, [x21, #0x8]
1006ba858:     	ldr	x8, [x8, #0x30]
1006ba85c:     	mov	x0, x21
1006ba860:     	blr	x8
1006ba864:     	cbz	x20, 0x1006ba888 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x45c>
1006ba868:     	ldr	x8, [x20]
1006ba86c:     	subs	x8, x8, #0x1
1006ba870:     	str	x8, [x20]
1006ba874:     	b.ne	0x1006ba888 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x45c>
1006ba878:     	ldr	x8, [x20, #0x8]
1006ba87c:     	ldr	x8, [x8, #0x30]
1006ba880:     	mov	x0, x20
1006ba884:     	blr	x8
1006ba888:     	mov	x0, #0x0                ; =0
1006ba88c:     	b	0x1006baa40 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x614>
1006ba890:     	ldr	x8, [x0, #0x8]
1006ba894:     	ldr	x8, [x8, #0x30]
1006ba898:     	blr	x8
1006ba89c:     	ldr	x8, [x20]
1006ba8a0:     	subs	x8, x8, #0x1
1006ba8a4:     	str	x8, [x20]
1006ba8a8:     	b.ne	0x1006ba804 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x3d8>
1006ba8ac:     	b	0x1006ba7f4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x3c8>
1006ba8b0:     	mov	x0, x8
1006ba8b4:     	b	0x1006ba9c8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x59c>
1006ba8b8:     	ldr	x8, [x0, #0x8]
1006ba8bc:     	ldr	x9, [x8, #0x60]
1006ba8c0:     	cbz	x9, 0x1006ba8e8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x4bc>
1006ba8c4:     	ldr	x9, [x9, #0x48]
1006ba8c8:     	cbz	x9, 0x1006ba8e8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x4bc>
1006ba8cc:     	mov	x22, x0
1006ba8d0:     	blr	x9
1006ba8d4:     	sxtw	x8, w0
1006ba8d8:     	mov	x0, x22
1006ba8dc:     	cmp	x8, #0x0
1006ba8e0:     	b.gt	0x1006ba9c8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x59c>
1006ba8e4:     	b	0x1006baa5c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x630>
1006ba8e8:     	ldr	x9, [x8, #0x70]
1006ba8ec:     	cbz	x9, 0x1006ba9a0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x574>
1006ba8f0:     	ldr	x9, [x9]
1006ba8f4:     	cbz	x9, 0x1006ba9a0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x574>
1006ba8f8:     	mov	x22, x0
1006ba8fc:     	blr	x9
1006ba900:     	mov	x8, x0
1006ba904:     	mov	x0, x22
1006ba908:     	cmp	x8, #0x0
1006ba90c:     	b.gt	0x1006ba9c8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x59c>
1006ba910:     	b	0x1006baa5c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x630>
1006ba914:     	ldr	x8, [x0, #0x8]
1006ba918:     	ldr	x8, [x8, #0x30]
1006ba91c:     	blr	x8
1006ba920:     	ldr	x8, [x20, #0xd8]
1006ba924:     	ldr	x22, [x8, #0x10]
1006ba928:     	cbnz	x22, 0x1006ba5a0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x174>
1006ba92c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ba930:     	ldr	x2, [x8, #0x320]
1006ba934:     	add	x1, sp, #0x10
1006ba938:     	mov	x0, x19
1006ba93c:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1006ba940:     	ldr	x8, [sp, #0x10]
1006ba944:     	cmp	x8, x23
1006ba948:     	b.eq	0x1006ba968 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x53c>
1006ba94c:     	cbz	x8, 0x1006ba968 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x53c>
1006ba950:     	add	x8, sp, #0x10
1006ba954:     	add	x1, sp, #0x10
1006ba958:     	orr	x2, x8, #0x8
1006ba95c:     	add	x3, x8, #0x10
1006ba960:     	mov	x0, x19
1006ba964:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006ba968:     	ldr	x22, [sp, #0x18]
1006ba96c:     	ldr	x25, [x19, #0x140]
1006ba970:     	cmp	x25, x22
1006ba974:     	b.eq	0x1006ba6f0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x2c4>
1006ba978:     	cbz	x25, 0x1006ba6f0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x2c4>
1006ba97c:     	cmp	x25, x23
1006ba980:     	b.eq	0x1006ba6f0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x2c4>
1006ba984:     	mov	x0, x25
1006ba988:     	mov	x8, x0
1006ba98c:     	ldr	x0, [x0, #0x30]
1006ba990:     	cbz	x0, 0x1006bab1c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x6f0>
1006ba994:     	cmp	x0, x22
1006ba998:     	b.ne	0x1006ba988 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x55c>
1006ba99c:     	b	0x1006baafc <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x6d0>
1006ba9a0:     	ldr	x8, [x8, #0x68]
1006ba9a4:     	cbz	x8, 0x1006ba9c8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x59c>
1006ba9a8:     	ldr	x8, [x8]
1006ba9ac:     	cbz	x8, 0x1006ba9c8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x59c>
1006ba9b0:     	mov	x22, x0
1006ba9b4:     	blr	x8
1006ba9b8:     	mov	x8, x0
1006ba9bc:     	mov	x0, x22
1006ba9c0:     	cmp	x8, #0x0
1006ba9c4:     	b.le	0x1006baa5c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x630>
1006ba9c8:     	ldr	x8, [x19, #0x38]
1006ba9cc:     	ldr	x9, [x8, #0x8]
1006ba9d0:     	ldp	x19, x9, [x9, #0x28]
1006ba9d4:     	str	x9, [x8, #0x8]
1006ba9d8:     	mov	w8, #-0x1               ; =-1
1006ba9dc:     	str	w8, [x19, #0x40]
1006ba9e0:     	ldr	x8, [x19, #0x10]
1006ba9e4:     	cbz	x8, 0x1006baa14 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x5e8>
1006ba9e8:     	str	xzr, [x19, #0x10]
1006ba9ec:     	ldr	x9, [x8]
1006ba9f0:     	subs	x9, x9, #0x1
1006ba9f4:     	str	x9, [x8]
1006ba9f8:     	b.ne	0x1006baa14 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x5e8>
1006ba9fc:     	ldr	x9, [x8, #0x8]
1006baa00:     	ldr	x9, [x9, #0x30]
1006baa04:     	mov	x20, x0
1006baa08:     	mov	x0, x8
1006baa0c:     	blr	x9
1006baa10:     	mov	x0, x20
1006baa14:     	ldr	x8, [x19]
1006baa18:     	subs	x8, x8, #0x1
1006baa1c:     	str	x8, [x19]
1006baa20:     	b.ne	0x1006baa3c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x610>
1006baa24:     	ldr	x8, [x19, #0x8]
1006baa28:     	ldr	x8, [x8, #0x30]
1006baa2c:     	mov	x20, x0
1006baa30:     	mov	x0, x19
1006baa34:     	blr	x8
1006baa38:     	mov	x0, x20
1006baa3c:     	str	xzr, [x19, #0x88]
1006baa40:     	ldp	x29, x30, [sp, #0x70]
1006baa44:     	ldp	x20, x19, [sp, #0x60]
1006baa48:     	ldp	x22, x21, [sp, #0x50]
1006baa4c:     	ldp	x24, x23, [sp, #0x40]
1006baa50:     	ldp	x26, x25, [sp, #0x30]
1006baa54:     	add	sp, sp, #0x80
1006baa58:     	ret
1006baa5c:     	cbz	x8, 0x1006ba584 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x158>
1006baa60:     	ldr	q0, [x19, #0x60]
1006baa64:     	str	q0, [sp, #0x10]
1006baa68:     	ldr	x8, [x19, #0x70]
1006baa6c:     	str	x8, [sp, #0x20]
1006baa70:     	stp	xzr, xzr, [x19, #0x68]
1006baa74:     	str	xzr, [x19, #0x60]
1006baa78:     	ldr	x8, [x0]
1006baa7c:     	subs	x8, x8, #0x1
1006baa80:     	str	x8, [x0]
1006baa84:     	b.ne	0x1006ba6f0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x2c4>
1006baa88:     	b	0x1006ba6e4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x2b8>
1006baa8c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006baa90:     	ldr	x2, [x8, #0x318]
1006baa94:     	add	x1, sp, #0x10
1006baa98:     	mov	x0, x19
1006baa9c:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1006baaa0:     	ldr	x8, [sp, #0x10]
1006baaa4:     	cmp	x8, x23
1006baaa8:     	b.eq	0x1006baac8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x69c>
1006baaac:     	cbz	x8, 0x1006baac8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x69c>
1006baab0:     	add	x8, sp, #0x10
1006baab4:     	add	x1, sp, #0x10
1006baab8:     	orr	x2, x8, #0x8
1006baabc:     	add	x3, x8, #0x10
1006baac0:     	mov	x0, x19
1006baac4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006baac8:     	ldr	x22, [sp, #0x18]
1006baacc:     	ldr	x25, [x19, #0x140]
1006baad0:     	cmp	x25, x22
1006baad4:     	b.eq	0x1006ba6f0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x2c4>
1006baad8:     	cbz	x25, 0x1006ba6f0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x2c4>
1006baadc:     	cmp	x25, x23
1006baae0:     	b.eq	0x1006ba6f0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x2c4>
1006baae4:     	mov	x0, x25
1006baae8:     	mov	x8, x0
1006baaec:     	ldr	x0, [x0, #0x30]
1006baaf0:     	cbz	x0, 0x1006bab1c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x6f0>
1006baaf4:     	cmp	x0, x22
1006baaf8:     	b.ne	0x1006baae8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x6bc>
1006baafc:     	str	xzr, [x8, #0x30]
1006bab00:     	ldr	x8, [x0]
1006bab04:     	subs	x8, x8, #0x1
1006bab08:     	str	x8, [x0]
1006bab0c:     	b.ne	0x1006bab1c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x6f0>
1006bab10:     	ldr	x8, [x0, #0x8]
1006bab14:     	ldr	x8, [x8, #0x30]
1006bab18:     	blr	x8
1006bab1c:     	ldr	x8, [x25]
1006bab20:     	add	x8, x8, #0x1
1006bab24:     	str	x8, [x25]
1006bab28:     	ldr	x0, [x22, #0x30]
1006bab2c:     	str	x25, [x22, #0x30]
1006bab30:     	cbnz	x0, 0x1006ba6d4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x2a8>
1006bab34:     	b	0x1006ba6f0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__1_lambda+0x2c4>

00000001006bab38 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda>:
1006bab38:     	sub	sp, sp, #0x80
1006bab3c:     	stp	x26, x25, [sp, #0x30]
1006bab40:     	stp	x24, x23, [sp, #0x40]
1006bab44:     	stp	x22, x21, [sp, #0x50]
1006bab48:     	stp	x20, x19, [sp, #0x60]
1006bab4c:     	stp	x29, x30, [sp, #0x70]
1006bab50:     	add	x29, sp, #0x70
1006bab54:     	mov	x20, x1
1006bab58:     	mov	x19, x0
1006bab5c:     	stp	xzr, xzr, [sp, #0x10]
1006bab60:     	str	xzr, [sp, #0x20]
1006bab64:     	adrp	x22, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bab68:     	ldr	x21, [x22, #0x280]
1006bab6c:     	cbz	x21, 0x1006babac <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x74>
1006bab70:     	ldr	x8, [x21]
1006bab74:     	cmp	x8, #0x2
1006bab78:     	b.lt	0x1006bab88 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x50>
1006bab7c:     	sub	x8, x8, #0x1
1006bab80:     	str	x8, [x21]
1006bab84:     	b	0x1006babac <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x74>
1006bab88:     	ldr	x9, [x21, #0x10]
1006bab8c:     	cbz	x9, 0x1006babd4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x9c>
1006bab90:     	subs	x8, x8, #0x1
1006bab94:     	str	x8, [x21]
1006bab98:     	b.ne	0x1006babac <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x74>
1006bab9c:     	ldr	x8, [x21, #0x8]
1006baba0:     	ldr	x8, [x8, #0x30]
1006baba4:     	mov	x0, x21
1006baba8:     	blr	x8
1006babac:     	adrp	x23, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006babb0:     	add	x23, x23, #0x218
1006babb4:     	ldr	x1, [x23]
1006babb8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006babbc:     	ldr	x2, [x8, #0x960]
1006babc0:     	mov	x0, x19
1006babc4:     	mov	w3, #0x8                ; =8
1006babc8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006babcc:     	mov	x21, x0
1006babd0:     	str	x0, [x23, #0x68]
1006babd4:     	ldr	x9, [x19, #0x38]
1006babd8:     	add	x10, x21, #0x58
1006babdc:     	ldr	x8, [x9, #0x8]
1006babe0:     	str	x8, [x21, #0x88]
1006babe4:     	str	x10, [x9, #0x8]
1006babe8:     	cbz	x8, 0x1006bac34 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0xfc>
1006babec:     	ldrb	w9, [x8, #0x45]
1006babf0:     	cmp	w9, #0x1
1006babf4:     	b.eq	0x1006bac14 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0xdc>
1006babf8:     	ldr	x9, [x8, #0x38]
1006babfc:     	ldr	x10, [x8, #0x20]
1006bac00:     	ldrsw	x11, [x10, #0xa8]
1006bac04:     	add	x10, x10, x11, lsl #1
1006bac08:     	add	x10, x10, #0xb8
1006bac0c:     	cmp	x9, x10
1006bac10:     	b.lo	0x1006bac34 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0xfc>
1006bac14:     	ldr	x9, [x21, #0x80]
1006bac18:     	cbz	x9, 0x1006bac34 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0xfc>
1006bac1c:     	ldr	x8, [x8, #0x28]
1006bac20:     	str	x8, [x9, #0x10]
1006bac24:     	cbz	x8, 0x1006bac34 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0xfc>
1006bac28:     	ldr	x9, [x8]
1006bac2c:     	add	x9, x9, #0x1
1006bac30:     	str	x9, [x8]
1006bac34:     	str	wzr, [x21, #0x40]
1006bac38:     	ldr	x8, [x21]
1006bac3c:     	add	x8, x8, #0x1
1006bac40:     	str	x8, [x21]
1006bac44:     	ldr	x8, [x20, #0xd8]
1006bac48:     	ldr	x1, [x8, #0x10]
1006bac4c:     	cbz	x1, 0x1006bacc8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x190>
1006bac50:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bac54:     	ldr	x2, [x8, #0x2b8]
1006bac58:     	mov	x0, x19
1006bac5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006bac60:     	cbz	x0, 0x1006bad98 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x260>
1006bac64:     	ldr	x8, [x19, #0x38]
1006bac68:     	ldr	x9, [x8, #0x8]
1006bac6c:     	ldp	x19, x9, [x9, #0x28]
1006bac70:     	str	x9, [x8, #0x8]
1006bac74:     	mov	w8, #-0x1               ; =-1
1006bac78:     	str	w8, [x19, #0x40]
1006bac7c:     	ldr	x8, [x19, #0x10]
1006bac80:     	cbz	x8, 0x1006bac98 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x160>
1006bac84:     	str	xzr, [x19, #0x10]
1006bac88:     	ldr	x9, [x8]
1006bac8c:     	subs	x9, x9, #0x1
1006bac90:     	str	x9, [x8]
1006bac94:     	b.eq	0x1006baf88 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x450>
1006bac98:     	ldr	x8, [x19]
1006bac9c:     	subs	x8, x8, #0x1
1006baca0:     	str	x8, [x19]
1006baca4:     	b.ne	0x1006bacc0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x188>
1006baca8:     	ldr	x8, [x19, #0x8]
1006bacac:     	ldr	x8, [x8, #0x30]
1006bacb0:     	mov	x20, x0
1006bacb4:     	mov	x0, x19
1006bacb8:     	blr	x8
1006bacbc:     	mov	x0, x20
1006bacc0:     	str	xzr, [x19, #0x88]
1006bacc4:     	b	0x1006baf4c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x414>
1006bacc8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006baccc:     	ldr	x2, [x8, #0x318]
1006bacd0:     	add	x1, sp, #0x10
1006bacd4:     	mov	x0, x19
1006bacd8:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1006bacdc:     	ldr	x8, [sp, #0x10]
1006bace0:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bace4:     	ldr	x25, [x25, #0x388]
1006bace8:     	cmp	x8, x25
1006bacec:     	b.eq	0x1006bad0c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x1d4>
1006bacf0:     	cbz	x8, 0x1006bad0c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x1d4>
1006bacf4:     	add	x8, sp, #0x10
1006bacf8:     	add	x1, sp, #0x10
1006bacfc:     	orr	x2, x8, #0x8
1006bad00:     	add	x3, x8, #0x10
1006bad04:     	mov	x0, x19
1006bad08:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006bad0c:     	ldr	x23, [sp, #0x18]
1006bad10:     	ldr	x24, [x19, #0x140]
1006bad14:     	cmp	x24, x23
1006bad18:     	b.eq	0x1006badb0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x278>
1006bad1c:     	cbz	x24, 0x1006badb0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x278>
1006bad20:     	cmp	x24, x25
1006bad24:     	b.eq	0x1006badb0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x278>
1006bad28:     	mov	x0, x24
1006bad2c:     	mov	x8, x0
1006bad30:     	ldr	x0, [x0, #0x30]
1006bad34:     	cbz	x0, 0x1006bad60 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x228>
1006bad38:     	cmp	x0, x23
1006bad3c:     	b.ne	0x1006bad2c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x1f4>
1006bad40:     	str	xzr, [x8, #0x30]
1006bad44:     	ldr	x8, [x0]
1006bad48:     	subs	x8, x8, #0x1
1006bad4c:     	str	x8, [x0]
1006bad50:     	b.ne	0x1006bad60 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x228>
1006bad54:     	ldr	x8, [x0, #0x8]
1006bad58:     	ldr	x8, [x8, #0x30]
1006bad5c:     	blr	x8
1006bad60:     	ldr	x8, [x24]
1006bad64:     	add	x8, x8, #0x1
1006bad68:     	str	x8, [x24]
1006bad6c:     	ldr	x0, [x23, #0x30]
1006bad70:     	str	x24, [x23, #0x30]
1006bad74:     	cbz	x0, 0x1006badb0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x278>
1006bad78:     	ldr	x8, [x0]
1006bad7c:     	subs	x8, x8, #0x1
1006bad80:     	str	x8, [x0]
1006bad84:     	b.ne	0x1006badb0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x278>
1006bad88:     	ldr	x8, [x0, #0x8]
1006bad8c:     	ldr	x8, [x8, #0x30]
1006bad90:     	blr	x8
1006bad94:     	b	0x1006badb0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x278>
1006bad98:     	ldr	q0, [x19, #0x60]
1006bad9c:     	str	q0, [sp, #0x10]
1006bada0:     	ldr	x8, [x19, #0x70]
1006bada4:     	str	x8, [sp, #0x20]
1006bada8:     	stp	xzr, xzr, [x19, #0x68]
1006badac:     	str	xzr, [x19, #0x60]
1006badb0:     	ldr	x23, [sp, #0x20]
1006badb4:     	cbz	x23, 0x1006badec <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x2b4>
1006badb8:     	ldr	x8, [x23, #0x18]
1006badbc:     	cmp	x8, x21
1006badc0:     	b.eq	0x1006bae2c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x2f4>
1006badc4:     	mov	x0, x21
1006badc8:     	mov	w1, #0x25               ; =37
1006badcc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006badd0:     	str	x23, [x0, #0x10]
1006badd4:     	ldr	x8, [x23]
1006badd8:     	add	x8, x8, #0x1
1006baddc:     	str	x8, [x23]
1006bade0:     	ldr	x8, [sp, #0x20]
1006bade4:     	cbnz	x8, 0x1006bae00 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x2c8>
1006bade8:     	b	0x1006bae28 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x2f0>
1006badec:     	mov	x0, x21
1006badf0:     	mov	w1, #0x25               ; =37
1006badf4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006badf8:     	ldr	x8, [sp, #0x20]
1006badfc:     	cbz	x8, 0x1006bae28 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x2f0>
1006bae00:     	ldr	x9, [x8]
1006bae04:     	subs	x9, x9, #0x1
1006bae08:     	str	x9, [x8]
1006bae0c:     	b.ne	0x1006bae28 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x2f0>
1006bae10:     	ldr	x9, [x8, #0x8]
1006bae14:     	ldr	x9, [x9, #0x30]
1006bae18:     	mov	x23, x0
1006bae1c:     	mov	x0, x8
1006bae20:     	blr	x9
1006bae24:     	mov	x0, x23
1006bae28:     	str	x0, [sp, #0x20]
1006bae2c:     	ldr	x8, [x20, #0xd8]
1006bae30:     	str	x8, [sp]
1006bae34:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006bae38:     	add	x1, x1, #0x934
1006bae3c:     	mov	x0, x21
1006bae40:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006bae44:     	ldr	x0, [x22, #0x280]
1006bae48:     	cmp	x21, x0
1006bae4c:     	b.ne	0x1006bae70 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x338>
1006bae50:     	ldr	x8, [x0]
1006bae54:     	subs	x8, x8, #0x1
1006bae58:     	str	x8, [x0]
1006bae5c:     	b.ne	0x1006bae6c <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x334>
1006bae60:     	ldr	x8, [x0, #0x8]
1006bae64:     	ldr	x8, [x8, #0x30]
1006bae68:     	blr	x8
1006bae6c:     	str	xzr, [x22, #0x280]
1006bae70:     	ldr	x8, [x19, #0x38]
1006bae74:     	ldr	x9, [x8, #0x8]
1006bae78:     	ldp	x20, x9, [x9, #0x28]
1006bae7c:     	str	x9, [x8, #0x8]
1006bae80:     	mov	w8, #-0x1               ; =-1
1006bae84:     	str	w8, [x20, #0x40]
1006bae88:     	ldr	x0, [x20, #0x10]
1006bae8c:     	cbz	x0, 0x1006baea4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x36c>
1006bae90:     	str	xzr, [x20, #0x10]
1006bae94:     	ldr	x8, [x0]
1006bae98:     	subs	x8, x8, #0x1
1006bae9c:     	str	x8, [x0]
1006baea0:     	b.eq	0x1006baf68 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x430>
1006baea4:     	ldr	x8, [x20]
1006baea8:     	subs	x8, x8, #0x1
1006baeac:     	str	x8, [x20]
1006baeb0:     	b.ne	0x1006baec4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x38c>
1006baeb4:     	ldr	x8, [x20, #0x8]
1006baeb8:     	ldr	x8, [x8, #0x30]
1006baebc:     	mov	x0, x20
1006baec0:     	blr	x8
1006baec4:     	str	xzr, [x20, #0x88]
1006baec8:     	ldr	x8, [sp, #0x20]
1006baecc:     	ldp	x0, x21, [x19, #0x60]
1006baed0:     	ldr	x20, [x19, #0x70]
1006baed4:     	ldr	q0, [sp, #0x10]
1006baed8:     	str	q0, [x19, #0x60]
1006baedc:     	str	x8, [x19, #0x70]
1006baee0:     	cbz	x0, 0x1006baf00 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x3c8>
1006baee4:     	ldr	x8, [x0]
1006baee8:     	subs	x8, x8, #0x1
1006baeec:     	str	x8, [x0]
1006baef0:     	b.ne	0x1006baf00 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x3c8>
1006baef4:     	ldr	x8, [x0, #0x8]
1006baef8:     	ldr	x8, [x8, #0x30]
1006baefc:     	blr	x8
1006baf00:     	cbz	x21, 0x1006baf24 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x3ec>
1006baf04:     	ldr	x8, [x21]
1006baf08:     	subs	x8, x8, #0x1
1006baf0c:     	str	x8, [x21]
1006baf10:     	b.ne	0x1006baf24 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x3ec>
1006baf14:     	ldr	x8, [x21, #0x8]
1006baf18:     	ldr	x8, [x8, #0x30]
1006baf1c:     	mov	x0, x21
1006baf20:     	blr	x8
1006baf24:     	cbz	x20, 0x1006baf48 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x410>
1006baf28:     	ldr	x8, [x20]
1006baf2c:     	subs	x8, x8, #0x1
1006baf30:     	str	x8, [x20]
1006baf34:     	b.ne	0x1006baf48 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x410>
1006baf38:     	ldr	x8, [x20, #0x8]
1006baf3c:     	ldr	x8, [x8, #0x30]
1006baf40:     	mov	x0, x20
1006baf44:     	blr	x8
1006baf48:     	mov	x0, #0x0                ; =0
1006baf4c:     	ldp	x29, x30, [sp, #0x70]
1006baf50:     	ldp	x20, x19, [sp, #0x60]
1006baf54:     	ldp	x22, x21, [sp, #0x50]
1006baf58:     	ldp	x24, x23, [sp, #0x40]
1006baf5c:     	ldp	x26, x25, [sp, #0x30]
1006baf60:     	add	sp, sp, #0x80
1006baf64:     	ret
1006baf68:     	ldr	x8, [x0, #0x8]
1006baf6c:     	ldr	x8, [x8, #0x30]
1006baf70:     	blr	x8
1006baf74:     	ldr	x8, [x20]
1006baf78:     	subs	x8, x8, #0x1
1006baf7c:     	str	x8, [x20]
1006baf80:     	b.ne	0x1006baec4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x38c>
1006baf84:     	b	0x1006baeb4 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x37c>
1006baf88:     	ldr	x9, [x8, #0x8]
1006baf8c:     	ldr	x9, [x9, #0x30]
1006baf90:     	mov	x20, x0
1006baf94:     	mov	x0, x8
1006baf98:     	blr	x9
1006baf9c:     	mov	x0, x20
1006bafa0:     	ldr	x8, [x19]
1006bafa4:     	subs	x8, x8, #0x1
1006bafa8:     	str	x8, [x19]
1006bafac:     	b.ne	0x1006bacc0 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x188>
1006bafb0:     	b	0x1006baca8 <_impl_backend$services$canvas_collaboration$events$$$function__4_wait$$$function__2_lambda+0x170>

00000001006bafb4 <_impl_backend$services$canvas_collaboration$events$$$function__5_close>:
1006bafb4:     	sub	sp, sp, #0x120
1006bafb8:     	stp	x28, x27, [sp, #0xc0]
1006bafbc:     	stp	x26, x25, [sp, #0xd0]
1006bafc0:     	stp	x24, x23, [sp, #0xe0]
1006bafc4:     	stp	x22, x21, [sp, #0xf0]
1006bafc8:     	stp	x20, x19, [sp, #0x100]
1006bafcc:     	stp	x29, x30, [sp, #0x110]
1006bafd0:     	add	x29, sp, #0x110
1006bafd4:     	mov	x20, x0
1006bafd8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bafdc:     	ldr	x8, [x8, #0x10]
1006bafe0:     	ldr	x8, [x8]
1006bafe4:     	stur	x8, [x29, #-0x60]
1006bafe8:     	ldr	x19, [x2]
1006bafec:     	stp	xzr, xzr, [sp, #0x70]
1006baff0:     	str	xzr, [sp, #0x80]
1006baff4:     	adrp	x27, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006baff8:     	ldr	x21, [x27, #0x288]
1006baffc:     	cbz	x21, 0x1006bb03c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x88>
1006bb000:     	ldr	x8, [x21]
1006bb004:     	cmp	x8, #0x2
1006bb008:     	b.lt	0x1006bb018 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x64>
1006bb00c:     	sub	x8, x8, #0x1
1006bb010:     	str	x8, [x21]
1006bb014:     	b	0x1006bb03c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x88>
1006bb018:     	ldr	x9, [x21, #0x10]
1006bb01c:     	cbz	x9, 0x1006bb064 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0xb0>
1006bb020:     	subs	x8, x8, #0x1
1006bb024:     	str	x8, [x21]
1006bb028:     	b.ne	0x1006bb03c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x88>
1006bb02c:     	ldr	x8, [x21, #0x8]
1006bb030:     	ldr	x8, [x8, #0x30]
1006bb034:     	mov	x0, x21
1006bb038:     	blr	x8
1006bb03c:     	adrp	x22, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bb040:     	add	x22, x22, #0x230
1006bb044:     	ldr	x1, [x22]
1006bb048:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006bb04c:     	ldr	x2, [x8, #0x960]
1006bb050:     	mov	x0, x20
1006bb054:     	mov	w3, #0x8                ; =8
1006bb058:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006bb05c:     	mov	x21, x0
1006bb060:     	str	x0, [x22, #0x58]
1006bb064:     	ldr	x9, [x20, #0x38]
1006bb068:     	add	x10, x21, #0x58
1006bb06c:     	ldr	x8, [x9, #0x8]
1006bb070:     	str	x8, [x21, #0x88]
1006bb074:     	str	x10, [x9, #0x8]
1006bb078:     	cbz	x8, 0x1006bb0c4 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x110>
1006bb07c:     	ldrb	w9, [x8, #0x45]
1006bb080:     	cmp	w9, #0x1
1006bb084:     	b.eq	0x1006bb0a4 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0xf0>
1006bb088:     	ldr	x9, [x8, #0x38]
1006bb08c:     	ldr	x10, [x8, #0x20]
1006bb090:     	ldrsw	x11, [x10, #0xa8]
1006bb094:     	add	x10, x10, x11, lsl #1
1006bb098:     	add	x10, x10, #0xb8
1006bb09c:     	cmp	x9, x10
1006bb0a0:     	b.lo	0x1006bb0c4 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x110>
1006bb0a4:     	ldr	x9, [x21, #0x80]
1006bb0a8:     	cbz	x9, 0x1006bb0c4 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x110>
1006bb0ac:     	ldr	x8, [x8, #0x28]
1006bb0b0:     	str	x8, [x9, #0x10]
1006bb0b4:     	cbz	x8, 0x1006bb0c4 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x110>
1006bb0b8:     	ldr	x9, [x8]
1006bb0bc:     	add	x9, x9, #0x1
1006bb0c0:     	str	x9, [x8]
1006bb0c4:     	str	wzr, [x21, #0x40]
1006bb0c8:     	ldr	x8, [x21]
1006bb0cc:     	add	x8, x8, #0x1
1006bb0d0:     	str	x8, [x21]
1006bb0d4:     	adrp	x25, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bb0d8:     	ldr	x2, [x25, #0x2a0]
1006bb0dc:     	mov	x0, x20
1006bb0e0:     	mov	x1, x19
1006bb0e4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006bb0e8:     	cbz	x0, 0x1006bb218 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x264>
1006bb0ec:     	mov	x23, x0
1006bb0f0:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006bb0f4:     	add	x26, x26, #0xf78
1006bb0f8:     	ldr	x2, [x26, #0xb0]
1006bb0fc:     	mov	x0, x20
1006bb100:     	mov	x1, x23
1006bb104:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006bb108:     	mov	x22, x0
1006bb10c:     	cbz	x0, 0x1006bb26c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x2b8>
1006bb110:     	mov	w8, #0x29               ; =41
1006bb114:     	str	w8, [x21, #0x28]
1006bb118:     	mov	x0, x20
1006bb11c:     	mov	x1, x22
1006bb120:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006bb124:     	mov	x24, x0
1006bb128:     	ldr	x8, [x22]
1006bb12c:     	subs	x8, x8, #0x1
1006bb130:     	str	x8, [x22]
1006bb134:     	b.eq	0x1006bb274 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x2c0>
1006bb138:     	cbz	x24, 0x1006bb288 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x2d4>
1006bb13c:     	ldr	x2, [x26, #0xb8]
1006bb140:     	mov	x0, x20
1006bb144:     	mov	x1, x23
1006bb148:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006bb14c:     	mov	x22, x0
1006bb150:     	cbz	x0, 0x1006bb28c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x2d8>
1006bb154:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bb158:     	ldr	x2, [x8, #0x2b8]
1006bb15c:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bb160:     	ldr	x26, [x26, #0x3a0]
1006bb164:     	mov	x0, x20
1006bb168:     	mov	x1, x19
1006bb16c:     	mov	x3, x26
1006bb170:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006bb174:     	tbz	w0, #0x0, 0x1006bb568 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x5b4>
1006bb178:     	ldr	x2, [x25, #0x2a0]
1006bb17c:     	mov	x0, x20
1006bb180:     	mov	x1, x19
1006bb184:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006bb188:     	cbz	x0, 0x1006bb57c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x5c8>
1006bb18c:     	mov	x25, x0
1006bb190:     	mov	w8, #0x2b               ; =43
1006bb194:     	str	w8, [x21, #0x28]
1006bb198:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bb19c:     	ldr	x2, [x8, #0x2f0]
1006bb1a0:     	mov	x0, x20
1006bb1a4:     	mov	x1, x25
1006bb1a8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006bb1ac:     	ldr	x8, [x25]
1006bb1b0:     	subs	x8, x8, #0x1
1006bb1b4:     	str	x8, [x25]
1006bb1b8:     	b.ne	0x1006bb1d4 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x220>
1006bb1bc:     	ldr	x8, [x25, #0x8]
1006bb1c0:     	ldr	x8, [x8, #0x30]
1006bb1c4:     	mov	x28, x0
1006bb1c8:     	mov	x0, x25
1006bb1cc:     	blr	x8
1006bb1d0:     	mov	x0, x28
1006bb1d4:     	cbz	x0, 0x1006bb57c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x5c8>
1006bb1d8:     	ldr	x8, [x0]
1006bb1dc:     	subs	x8, x8, #0x1
1006bb1e0:     	str	x8, [x0]
1006bb1e4:     	b.ne	0x1006bb1f4 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x240>
1006bb1e8:     	ldr	x8, [x0, #0x8]
1006bb1ec:     	ldr	x8, [x8, #0x30]
1006bb1f0:     	blr	x8
1006bb1f4:     	mov	w8, #0x29               ; =41
1006bb1f8:     	str	w8, [x21, #0x28]
1006bb1fc:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bb200:     	ldr	x2, [x8, #0x2c8]
1006bb204:     	mov	x0, x20
1006bb208:     	mov	x1, x22
1006bb20c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006bb210:     	cbnz	x0, 0x1006bb848 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x894>
1006bb214:     	b	0x1006bb28c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x2d8>
1006bb218:     	ldr	q0, [x20, #0x60]
1006bb21c:     	str	q0, [sp, #0x70]
1006bb220:     	ldr	x8, [x20, #0x70]
1006bb224:     	str	x8, [sp, #0x80]
1006bb228:     	stp	xzr, xzr, [x20, #0x68]
1006bb22c:     	str	xzr, [x20, #0x60]
1006bb230:     	str	x8, [sp, #0x20]
1006bb234:     	ldr	q0, [sp, #0x70]
1006bb238:     	str	q0, [sp, #0x10]
1006bb23c:     	mov	w26, #0x29              ; =41
1006bb240:     	ldr	q0, [sp, #0x10]
1006bb244:     	str	q0, [sp, #0x70]
1006bb248:     	mov	x22, x8
1006bb24c:     	str	x8, [sp, #0x80]
1006bb250:     	cbnz	x8, 0x1006bb31c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x368>
1006bb254:     	mov	x0, x21
1006bb258:     	mov	x1, x26
1006bb25c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006bb260:     	ldr	x8, [sp, #0x80]
1006bb264:     	cbnz	x8, 0x1006bb34c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x398>
1006bb268:     	b	0x1006bb374 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x3c0>
1006bb26c:     	mov	x24, #0x0               ; =0
1006bb270:     	b	0x1006bb28c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x2d8>
1006bb274:     	ldr	x8, [x22, #0x8]
1006bb278:     	ldr	x8, [x8, #0x30]
1006bb27c:     	mov	x0, x22
1006bb280:     	blr	x8
1006bb284:     	cbnz	x24, 0x1006bb13c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x188>
1006bb288:     	mov	x22, #0x0               ; =0
1006bb28c:     	ldr	q0, [x20, #0x60]
1006bb290:     	str	q0, [sp, #0x70]
1006bb294:     	ldr	x8, [x20, #0x70]
1006bb298:     	str	x8, [sp, #0x80]
1006bb29c:     	stp	xzr, xzr, [x20, #0x68]
1006bb2a0:     	str	xzr, [x20, #0x60]
1006bb2a4:     	mov	w26, #0x29              ; =41
1006bb2a8:     	ldr	q0, [sp, #0x70]
1006bb2ac:     	str	q0, [sp, #0x10]
1006bb2b0:     	ldr	x8, [sp, #0x80]
1006bb2b4:     	str	x8, [sp, #0x20]
1006bb2b8:     	stp	xzr, xzr, [sp, #0x78]
1006bb2bc:     	str	xzr, [sp, #0x70]
1006bb2c0:     	ldr	x8, [x23]
1006bb2c4:     	subs	x8, x8, #0x1
1006bb2c8:     	str	x8, [x23]
1006bb2cc:     	b.ne	0x1006bb2e0 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x32c>
1006bb2d0:     	ldr	x8, [x23, #0x8]
1006bb2d4:     	ldr	x8, [x8, #0x30]
1006bb2d8:     	mov	x0, x23
1006bb2dc:     	blr	x8
1006bb2e0:     	cbz	x24, 0x1006bb2f4 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x340>
1006bb2e4:     	ldr	x8, [x24]
1006bb2e8:     	subs	x8, x8, #0x1
1006bb2ec:     	str	x8, [x24]
1006bb2f0:     	b.eq	0x1006bb528 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x574>
1006bb2f4:     	cbz	x22, 0x1006bb308 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x354>
1006bb2f8:     	ldr	x8, [x22]
1006bb2fc:     	subs	x8, x8, #0x1
1006bb300:     	str	x8, [x22]
1006bb304:     	b.eq	0x1006bb540 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x58c>
1006bb308:     	ldr	q0, [sp, #0x10]
1006bb30c:     	str	q0, [sp, #0x70]
1006bb310:     	ldr	x22, [sp, #0x20]
1006bb314:     	str	x22, [sp, #0x80]
1006bb318:     	cbz	x22, 0x1006bb254 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x2a0>
1006bb31c:     	ldr	x8, [x22, #0x18]
1006bb320:     	cmp	x8, x21
1006bb324:     	b.eq	0x1006bb378 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x3c4>
1006bb328:     	mov	x0, x21
1006bb32c:     	mov	x1, x26
1006bb330:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006bb334:     	str	x22, [x0, #0x10]
1006bb338:     	ldr	x8, [x22]
1006bb33c:     	add	x8, x8, #0x1
1006bb340:     	str	x8, [x22]
1006bb344:     	ldr	x8, [sp, #0x80]
1006bb348:     	cbz	x8, 0x1006bb374 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x3c0>
1006bb34c:     	ldr	x9, [x8]
1006bb350:     	subs	x9, x9, #0x1
1006bb354:     	str	x9, [x8]
1006bb358:     	b.ne	0x1006bb374 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x3c0>
1006bb35c:     	ldr	x9, [x8, #0x8]
1006bb360:     	ldr	x9, [x9, #0x30]
1006bb364:     	mov	x22, x0
1006bb368:     	mov	x0, x8
1006bb36c:     	blr	x9
1006bb370:     	mov	x0, x22
1006bb374:     	str	x0, [sp, #0x80]
1006bb378:     	str	x19, [sp]
1006bb37c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006bb380:     	add	x1, x1, #0xb26
1006bb384:     	mov	x0, x21
1006bb388:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006bb38c:     	ldr	x0, [x27, #0x288]
1006bb390:     	cmp	x21, x0
1006bb394:     	b.ne	0x1006bb3b8 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x404>
1006bb398:     	ldr	x8, [x0]
1006bb39c:     	subs	x8, x8, #0x1
1006bb3a0:     	str	x8, [x0]
1006bb3a4:     	b.ne	0x1006bb3b4 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x400>
1006bb3a8:     	ldr	x8, [x0, #0x8]
1006bb3ac:     	ldr	x8, [x8, #0x30]
1006bb3b0:     	blr	x8
1006bb3b4:     	str	xzr, [x27, #0x288]
1006bb3b8:     	ldr	x8, [x20, #0x38]
1006bb3bc:     	ldr	x9, [x8, #0x8]
1006bb3c0:     	ldp	x21, x9, [x9, #0x28]
1006bb3c4:     	str	x9, [x8, #0x8]
1006bb3c8:     	mov	w8, #-0x1               ; =-1
1006bb3cc:     	str	w8, [x21, #0x40]
1006bb3d0:     	ldr	x0, [x21, #0x10]
1006bb3d4:     	cbz	x0, 0x1006bb3ec <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x438>
1006bb3d8:     	str	xzr, [x21, #0x10]
1006bb3dc:     	ldr	x8, [x0]
1006bb3e0:     	subs	x8, x8, #0x1
1006bb3e4:     	str	x8, [x0]
1006bb3e8:     	b.eq	0x1006bb4d4 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x520>
1006bb3ec:     	ldr	x8, [x21]
1006bb3f0:     	subs	x8, x8, #0x1
1006bb3f4:     	str	x8, [x21]
1006bb3f8:     	b.eq	0x1006bb4f0 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x53c>
1006bb3fc:     	str	xzr, [x21, #0x88]
1006bb400:     	ldr	x8, [x19]
1006bb404:     	subs	x8, x8, #0x1
1006bb408:     	str	x8, [x19]
1006bb40c:     	b.eq	0x1006bb514 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x560>
1006bb410:     	ldr	x8, [sp, #0x80]
1006bb414:     	ldp	x0, x21, [x20, #0x60]
1006bb418:     	ldr	x19, [x20, #0x70]
1006bb41c:     	ldr	q0, [sp, #0x70]
1006bb420:     	str	q0, [x20, #0x60]
1006bb424:     	str	x8, [x20, #0x70]
1006bb428:     	cbz	x0, 0x1006bb448 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x494>
1006bb42c:     	ldr	x8, [x0]
1006bb430:     	subs	x8, x8, #0x1
1006bb434:     	str	x8, [x0]
1006bb438:     	b.ne	0x1006bb448 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x494>
1006bb43c:     	ldr	x8, [x0, #0x8]
1006bb440:     	ldr	x8, [x8, #0x30]
1006bb444:     	blr	x8
1006bb448:     	cbz	x21, 0x1006bb46c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x4b8>
1006bb44c:     	ldr	x8, [x21]
1006bb450:     	subs	x8, x8, #0x1
1006bb454:     	str	x8, [x21]
1006bb458:     	b.ne	0x1006bb46c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x4b8>
1006bb45c:     	ldr	x8, [x21, #0x8]
1006bb460:     	ldr	x8, [x8, #0x30]
1006bb464:     	mov	x0, x21
1006bb468:     	blr	x8
1006bb46c:     	mov	x0, #0x0                ; =0
1006bb470:     	cbz	x19, 0x1006bb49c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x4e8>
1006bb474:     	ldr	x8, [x19]
1006bb478:     	subs	x8, x8, #0x1
1006bb47c:     	str	x8, [x19]
1006bb480:     	b.ne	0x1006bb49c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x4e8>
1006bb484:     	ldr	x8, [x19, #0x8]
1006bb488:     	ldr	x8, [x8, #0x30]
1006bb48c:     	mov	x20, x0
1006bb490:     	mov	x0, x19
1006bb494:     	blr	x8
1006bb498:     	mov	x0, x20
1006bb49c:     	ldur	x8, [x29, #-0x60]
1006bb4a0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bb4a4:     	ldr	x9, [x9, #0x10]
1006bb4a8:     	ldr	x9, [x9]
1006bb4ac:     	cmp	x9, x8
1006bb4b0:     	b.ne	0x1006bb94c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x998>
1006bb4b4:     	ldp	x29, x30, [sp, #0x110]
1006bb4b8:     	ldp	x20, x19, [sp, #0x100]
1006bb4bc:     	ldp	x22, x21, [sp, #0xf0]
1006bb4c0:     	ldp	x24, x23, [sp, #0xe0]
1006bb4c4:     	ldp	x26, x25, [sp, #0xd0]
1006bb4c8:     	ldp	x28, x27, [sp, #0xc0]
1006bb4cc:     	add	sp, sp, #0x120
1006bb4d0:     	ret
1006bb4d4:     	ldr	x8, [x0, #0x8]
1006bb4d8:     	ldr	x8, [x8, #0x30]
1006bb4dc:     	blr	x8
1006bb4e0:     	ldr	x8, [x21]
1006bb4e4:     	subs	x8, x8, #0x1
1006bb4e8:     	str	x8, [x21]
1006bb4ec:     	b.ne	0x1006bb3fc <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x448>
1006bb4f0:     	ldr	x8, [x21, #0x8]
1006bb4f4:     	ldr	x8, [x8, #0x30]
1006bb4f8:     	mov	x0, x21
1006bb4fc:     	blr	x8
1006bb500:     	str	xzr, [x21, #0x88]
1006bb504:     	ldr	x8, [x19]
1006bb508:     	subs	x8, x8, #0x1
1006bb50c:     	str	x8, [x19]
1006bb510:     	b.ne	0x1006bb410 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x45c>
1006bb514:     	ldr	x8, [x19, #0x8]
1006bb518:     	ldr	x8, [x8, #0x30]
1006bb51c:     	mov	x0, x19
1006bb520:     	blr	x8
1006bb524:     	b	0x1006bb410 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x45c>
1006bb528:     	ldr	x8, [x24, #0x8]
1006bb52c:     	ldr	x8, [x8, #0x30]
1006bb530:     	mov	x0, x24
1006bb534:     	blr	x8
1006bb538:     	cbnz	x22, 0x1006bb2f8 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x344>
1006bb53c:     	b	0x1006bb308 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x354>
1006bb540:     	ldr	x8, [x22, #0x8]
1006bb544:     	ldr	x8, [x8, #0x30]
1006bb548:     	mov	x0, x22
1006bb54c:     	blr	x8
1006bb550:     	ldr	q0, [sp, #0x10]
1006bb554:     	str	q0, [sp, #0x70]
1006bb558:     	ldr	x22, [sp, #0x20]
1006bb55c:     	str	x22, [sp, #0x80]
1006bb560:     	cbnz	x22, 0x1006bb31c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x368>
1006bb564:     	b	0x1006bb254 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x2a0>
1006bb568:     	mov	x8, x20
1006bb56c:     	ldr	x9, [x8, #0x60]!
1006bb570:     	str	x9, [sp, #0x70]
1006bb574:     	mov	w1, #0x2a               ; =42
1006bb578:     	b	0x1006bb58c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x5d8>
1006bb57c:     	mov	x8, x20
1006bb580:     	ldr	x9, [x8, #0x60]!
1006bb584:     	str	x9, [sp, #0x70]
1006bb588:     	mov	w1, #0x2b               ; =43
1006bb58c:     	ldp	x9, x10, [x20, #0x68]
1006bb590:     	stp	xzr, xzr, [x8, #0x8]
1006bb594:     	str	xzr, [x8]
1006bb598:     	str	x10, [sp, #0x60]
1006bb59c:     	stp	x9, xzr, [sp, #0x78]
1006bb5a0:     	ldr	q0, [sp, #0x70]
1006bb5a4:     	str	q0, [sp, #0x50]
1006bb5a8:     	stp	xzr, xzr, [sp, #0x70]
1006bb5ac:     	ldr	x28, [x20, #0x140]
1006bb5b0:     	cbz	x28, 0x1006bb5c0 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x60c>
1006bb5b4:     	ldr	x8, [x28]
1006bb5b8:     	add	x8, x8, #0x1
1006bb5bc:     	str	x8, [x28]
1006bb5c0:     	ldr	x25, [sp, #0x60]
1006bb5c4:     	mov	x0, x21
1006bb5c8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006bb5cc:     	cbz	x25, 0x1006bb5fc <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x648>
1006bb5d0:     	str	x25, [x0, #0x10]
1006bb5d4:     	ldr	x8, [x25]
1006bb5d8:     	cbnz	x8, 0x1006bb5fc <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x648>
1006bb5dc:     	ldr	x8, [x25, #0x8]
1006bb5e0:     	ldr	x8, [x8, #0x30]
1006bb5e4:     	mov	x26, x0
1006bb5e8:     	mov	x0, x25
1006bb5ec:     	blr	x8
1006bb5f0:     	mov	x0, x26
1006bb5f4:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bb5f8:     	ldr	x26, [x26, #0x3a0]
1006bb5fc:     	str	x0, [sp, #0x60]
1006bb600:     	add	x1, sp, #0x50
1006bb604:     	mov	x0, x20
1006bb608:     	bl	0x1006b7914 <_PUBLISH_CURRENT_EXCEPTION>
1006bb60c:     	ldr	x8, [x20, #0x140]
1006bb610:     	ldr	x1, [x8, #0x8]
1006bb614:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bb618:     	ldr	x8, [x8, #0xc0]
1006bb61c:     	ldr	x2, [x8]
1006bb620:     	mov	x0, x20
1006bb624:     	bl	0x1006b7a54 <_EXCEPTION_MATCH_BOOL>
1006bb628:     	mov	x25, x0
1006bb62c:     	cbz	w0, 0x1006bb75c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x7a8>
1006bb630:     	ldr	x8, [x20, #0x140]
1006bb634:     	ldr	x9, [x8, #0x8]
1006bb638:     	ldr	x10, [x8, #0x28]
1006bb63c:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bb640:     	ldr	x11, [x11, #0x388]
1006bb644:     	cmp	x10, #0x0
1006bb648:     	csel	x10, x11, x10, eq
1006bb64c:     	mov	w11, #0x29              ; =41
1006bb650:     	str	w11, [x21, #0x28]
1006bb654:     	stp	x9, x8, [x29, #-0x80]
1006bb658:     	stur	x10, [x29, #-0x70]
1006bb65c:     	sub	x2, x29, #0x80
1006bb660:     	mov	x0, x20
1006bb664:     	mov	x1, x22
1006bb668:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006bb66c:     	cbz	x0, 0x1006bb73c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x788>
1006bb670:     	cmp	x0, x26
1006bb674:     	b.eq	0x1006bb704 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x750>
1006bb678:     	mov	w26, #0x0               ; =0
1006bb67c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bb680:     	ldr	x8, [x8, #0x380]
1006bb684:     	cmp	x0, x8
1006bb688:     	b.eq	0x1006bb714 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x760>
1006bb68c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bb690:     	ldr	x8, [x8, #0x388]
1006bb694:     	cmp	x0, x8
1006bb698:     	b.eq	0x1006bb714 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x760>
1006bb69c:     	ldr	x8, [x0, #0x8]
1006bb6a0:     	ldr	x9, [x8, #0x60]
1006bb6a4:     	cbz	x9, 0x1006bb6c0 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x70c>
1006bb6a8:     	ldr	x9, [x9, #0x48]
1006bb6ac:     	cbz	x9, 0x1006bb6c0 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x70c>
1006bb6b0:     	str	x0, [sp, #0x8]
1006bb6b4:     	blr	x9
1006bb6b8:     	sxtw	x0, w0
1006bb6bc:     	b	0x1006bb6f4 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x740>
1006bb6c0:     	ldr	x9, [x8, #0x70]
1006bb6c4:     	cbz	x9, 0x1006bb6dc <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x728>
1006bb6c8:     	ldr	x9, [x9]
1006bb6cc:     	cbz	x9, 0x1006bb6dc <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x728>
1006bb6d0:     	str	x0, [sp, #0x8]
1006bb6d4:     	blr	x9
1006bb6d8:     	b	0x1006bb6f4 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x740>
1006bb6dc:     	ldr	x8, [x8, #0x68]
1006bb6e0:     	cbz	x8, 0x1006bb704 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x750>
1006bb6e4:     	ldr	x8, [x8]
1006bb6e8:     	cbz	x8, 0x1006bb704 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x750>
1006bb6ec:     	str	x0, [sp, #0x8]
1006bb6f0:     	blr	x8
1006bb6f4:     	cmp	x0, #0x0
1006bb6f8:     	b.le	0x1006bb70c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x758>
1006bb6fc:     	mov	w26, #0x1               ; =1
1006bb700:     	b	0x1006bb710 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x75c>
1006bb704:     	mov	w26, #0x1               ; =1
1006bb708:     	b	0x1006bb714 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x760>
1006bb70c:     	csetm	w26, ne
1006bb710:     	ldr	x0, [sp, #0x8]
1006bb714:     	ldr	x8, [x0]
1006bb718:     	subs	x8, x8, #0x1
1006bb71c:     	str	x8, [x0]
1006bb720:     	b.ne	0x1006bb730 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x77c>
1006bb724:     	ldr	x8, [x0, #0x8]
1006bb728:     	ldr	x8, [x8, #0x30]
1006bb72c:     	blr	x8
1006bb730:     	cbz	w26, 0x1006bb75c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x7a8>
1006bb734:     	cmn	w26, #0x1
1006bb738:     	b.ne	0x1006bb83c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x888>
1006bb73c:     	ldr	q0, [x20, #0x60]
1006bb740:     	str	q0, [sp, #0x70]
1006bb744:     	ldr	x8, [x20, #0x70]
1006bb748:     	str	x8, [sp, #0x80]
1006bb74c:     	stp	xzr, xzr, [x20, #0x68]
1006bb750:     	str	xzr, [x20, #0x60]
1006bb754:     	mov	w26, #0x29              ; =41
1006bb758:     	b	0x1006bb78c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x7d8>
1006bb75c:     	add	x1, sp, #0x70
1006bb760:     	mov	x0, x20
1006bb764:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006bb768:     	tbz	w0, #0x0, 0x1006bb93c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x988>
1006bb76c:     	mov	w26, #0x0               ; =0
1006bb770:     	ldr	x8, [sp, #0x80]
1006bb774:     	cbz	x8, 0x1006bb78c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x7d8>
1006bb778:     	ldr	x9, [x8, #0x18]
1006bb77c:     	cmp	x9, x21
1006bb780:     	b.ne	0x1006bb78c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x7d8>
1006bb784:     	ldr	w8, [x8, #0x24]
1006bb788:     	str	w8, [x21, #0x28]
1006bb78c:     	ldr	q0, [sp, #0x70]
1006bb790:     	stur	q0, [x29, #-0x80]
1006bb794:     	ldr	x8, [sp, #0x80]
1006bb798:     	stur	x8, [x29, #-0x70]
1006bb79c:     	stp	xzr, xzr, [sp, #0x78]
1006bb7a0:     	str	xzr, [sp, #0x70]
1006bb7a4:     	ldr	x0, [x20, #0x140]
1006bb7a8:     	str	x28, [x20, #0x140]
1006bb7ac:     	cbz	x0, 0x1006bb7cc <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x818>
1006bb7b0:     	ldr	x8, [x0]
1006bb7b4:     	subs	x8, x8, #0x1
1006bb7b8:     	str	x8, [x0]
1006bb7bc:     	b.ne	0x1006bb7cc <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x818>
1006bb7c0:     	ldr	x8, [x0, #0x8]
1006bb7c4:     	ldr	x8, [x8, #0x30]
1006bb7c8:     	blr	x8
1006bb7cc:     	ldur	q0, [x29, #-0x80]
1006bb7d0:     	str	q0, [sp, #0x30]
1006bb7d4:     	ldur	x8, [x29, #-0x70]
1006bb7d8:     	str	x8, [sp, #0x40]
1006bb7dc:     	stp	xzr, xzr, [sp, #0x78]
1006bb7e0:     	str	xzr, [sp, #0x70]
1006bb7e4:     	cbz	w25, 0x1006bb7fc <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x848>
1006bb7e8:     	ldur	q0, [x29, #-0x80]
1006bb7ec:     	str	q0, [sp, #0x70]
1006bb7f0:     	ldur	x8, [x29, #-0x70]
1006bb7f4:     	str	x8, [sp, #0x80]
1006bb7f8:     	b	0x1006bb2a8 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x2f4>
1006bb7fc:     	mov	w8, #0x29               ; =41
1006bb800:     	str	w8, [x21, #0x28]
1006bb804:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bb808:     	ldr	x2, [x8, #0x2c8]
1006bb80c:     	mov	x0, x20
1006bb810:     	mov	x1, x22
1006bb814:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006bb818:     	cbz	x0, 0x1006bb8c4 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x910>
1006bb81c:     	ldr	x8, [x0]
1006bb820:     	subs	x8, x8, #0x1
1006bb824:     	str	x8, [x0]
1006bb828:     	b.ne	0x1006bb7e8 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x834>
1006bb82c:     	ldr	x8, [x0, #0x8]
1006bb830:     	ldr	x8, [x8, #0x30]
1006bb834:     	blr	x8
1006bb838:     	b	0x1006bb7e8 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x834>
1006bb83c:     	ldr	x0, [x20, #0x140]
1006bb840:     	str	x28, [x20, #0x140]
1006bb844:     	cbz	x0, 0x1006bb864 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x8b0>
1006bb848:     	ldr	x8, [x0]
1006bb84c:     	subs	x8, x8, #0x1
1006bb850:     	str	x8, [x0]
1006bb854:     	b.ne	0x1006bb864 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x8b0>
1006bb858:     	ldr	x8, [x0, #0x8]
1006bb85c:     	ldr	x8, [x8, #0x30]
1006bb860:     	blr	x8
1006bb864:     	ldr	x0, [x20, #0x38]
1006bb868:     	bl	0x1006b66d8 <_popFrameStack>
1006bb86c:     	ldr	x8, [x23]
1006bb870:     	subs	x8, x8, #0x1
1006bb874:     	str	x8, [x23]
1006bb878:     	b.eq	0x1006bb8e8 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x934>
1006bb87c:     	ldr	x8, [x24]
1006bb880:     	subs	x8, x8, #0x1
1006bb884:     	str	x8, [x24]
1006bb888:     	b.eq	0x1006bb908 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x954>
1006bb88c:     	ldr	x8, [x22]
1006bb890:     	subs	x8, x8, #0x1
1006bb894:     	str	x8, [x22]
1006bb898:     	b.eq	0x1006bb928 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x974>
1006bb89c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bb8a0:     	ldr	x0, [x0, #0x388]
1006bb8a4:     	ldr	x8, [x0]
1006bb8a8:     	add	x8, x8, #0x1
1006bb8ac:     	str	x8, [x0]
1006bb8b0:     	ldr	x8, [x19]
1006bb8b4:     	subs	x8, x8, #0x1
1006bb8b8:     	str	x8, [x19]
1006bb8bc:     	b.ne	0x1006bb49c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x4e8>
1006bb8c0:     	b	0x1006bb484 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x4d0>
1006bb8c4:     	ldr	q0, [x20, #0x60]
1006bb8c8:     	str	q0, [sp, #0x70]
1006bb8cc:     	ldr	x8, [x20, #0x70]
1006bb8d0:     	str	x8, [sp, #0x80]
1006bb8d4:     	stp	xzr, xzr, [x20, #0x68]
1006bb8d8:     	str	xzr, [x20, #0x60]
1006bb8dc:     	add	x0, sp, #0x30
1006bb8e0:     	bl	0x1006b7c38 <_RELEASE_ERROR_OCCURRED_STATE>
1006bb8e4:     	b	0x1006bb2a4 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x2f0>
1006bb8e8:     	ldr	x8, [x23, #0x8]
1006bb8ec:     	ldr	x8, [x8, #0x30]
1006bb8f0:     	mov	x0, x23
1006bb8f4:     	blr	x8
1006bb8f8:     	ldr	x8, [x24]
1006bb8fc:     	subs	x8, x8, #0x1
1006bb900:     	str	x8, [x24]
1006bb904:     	b.ne	0x1006bb88c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x8d8>
1006bb908:     	ldr	x8, [x24, #0x8]
1006bb90c:     	ldr	x8, [x8, #0x30]
1006bb910:     	mov	x0, x24
1006bb914:     	blr	x8
1006bb918:     	ldr	x8, [x22]
1006bb91c:     	subs	x8, x8, #0x1
1006bb920:     	str	x8, [x22]
1006bb924:     	b.ne	0x1006bb89c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x8e8>
1006bb928:     	ldr	x8, [x22, #0x8]
1006bb92c:     	ldr	x8, [x8, #0x30]
1006bb930:     	mov	x0, x22
1006bb934:     	blr	x8
1006bb938:     	b	0x1006bb89c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x8e8>
1006bb93c:     	mov	w26, #0x29              ; =41
1006bb940:     	ldr	x8, [sp, #0x80]
1006bb944:     	cbnz	x8, 0x1006bb778 <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x7c4>
1006bb948:     	b	0x1006bb78c <_impl_backend$services$canvas_collaboration$events$$$function__5_close+0x7d8>
1006bb94c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

