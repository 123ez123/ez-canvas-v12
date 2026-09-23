; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.local_api_access_policy
; NOT original source code.

0000000100c0b768 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path>:
100c0b768:     	sub	sp, sp, #0xb0
100c0b76c:     	stp	x28, x27, [sp, #0x50]
100c0b770:     	stp	x26, x25, [sp, #0x60]
100c0b774:     	stp	x24, x23, [sp, #0x70]
100c0b778:     	stp	x22, x21, [sp, #0x80]
100c0b77c:     	stp	x20, x19, [sp, #0x90]
100c0b780:     	stp	x29, x30, [sp, #0xa0]
100c0b784:     	add	x29, sp, #0xa0
100c0b788:     	mov	x21, x0
100c0b78c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100c0b790:     	ldr	x8, [x8, #0x10]
100c0b794:     	ldr	x8, [x8]
100c0b798:     	str	x8, [sp, #0x48]
100c0b79c:     	ldr	x19, [x2]
100c0b7a0:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
100c0b7a4:     	mov	x20, x0
100c0b7a8:     	stp	xzr, xzr, [sp, #0x10]
100c0b7ac:     	str	xzr, [sp, #0x20]
100c0b7b0:     	adrp	x26, 0x102618000 <__MergedGlobals.106+0x6d0>
100c0b7b4:     	ldr	x22, [x26, #0x258]
100c0b7b8:     	cbz	x22, 0x100c0b7f8 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x90>
100c0b7bc:     	ldr	x8, [x22]
100c0b7c0:     	cmp	x8, #0x2
100c0b7c4:     	b.lt	0x100c0b7d4 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x6c>
100c0b7c8:     	sub	x8, x8, #0x1
100c0b7cc:     	str	x8, [x22]
100c0b7d0:     	b	0x100c0b7f8 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x90>
100c0b7d4:     	ldr	x9, [x22, #0x10]
100c0b7d8:     	cbz	x9, 0x100c0b820 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xb8>
100c0b7dc:     	subs	x8, x8, #0x1
100c0b7e0:     	str	x8, [x22]
100c0b7e4:     	b.ne	0x100c0b7f8 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x90>
100c0b7e8:     	ldr	x8, [x22, #0x8]
100c0b7ec:     	ldr	x8, [x8, #0x30]
100c0b7f0:     	mov	x0, x22
100c0b7f4:     	blr	x8
100c0b7f8:     	adrp	x23, 0x102618000 <__MergedGlobals.106+0x6d0>
100c0b7fc:     	add	x23, x23, #0x250
100c0b800:     	ldr	x1, [x23]
100c0b804:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100c0b808:     	ldr	x2, [x8, #0xcc0]
100c0b80c:     	mov	x0, x21
100c0b810:     	mov	w3, #0x10               ; =16
100c0b814:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100c0b818:     	mov	x22, x0
100c0b81c:     	str	x0, [x23, #0x8]
100c0b820:     	ldr	x9, [x21, #0x38]
100c0b824:     	add	x10, x22, #0x58
100c0b828:     	ldr	x8, [x9, #0x8]
100c0b82c:     	str	x8, [x22, #0x88]
100c0b830:     	str	x10, [x9, #0x8]
100c0b834:     	cbz	x8, 0x100c0b880 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x118>
100c0b838:     	ldrb	w9, [x8, #0x45]
100c0b83c:     	cmp	w9, #0x1
100c0b840:     	b.eq	0x100c0b860 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xf8>
100c0b844:     	ldr	x9, [x8, #0x38]
100c0b848:     	ldr	x10, [x8, #0x20]
100c0b84c:     	ldrsw	x11, [x10, #0xa8]
100c0b850:     	add	x10, x10, x11, lsl #1
100c0b854:     	add	x10, x10, #0xb8
100c0b858:     	cmp	x9, x10
100c0b85c:     	b.lo	0x100c0b880 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x118>
100c0b860:     	ldr	x9, [x22, #0x80]
100c0b864:     	cbz	x9, 0x100c0b880 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x118>
100c0b868:     	ldr	x8, [x8, #0x28]
100c0b86c:     	str	x8, [x9, #0x10]
100c0b870:     	cbz	x8, 0x100c0b880 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x118>
100c0b874:     	ldr	x9, [x8]
100c0b878:     	add	x9, x9, #0x1
100c0b87c:     	str	x9, [x8]
100c0b880:     	str	wzr, [x22, #0x40]
100c0b884:     	ldr	x8, [x22]
100c0b888:     	add	x8, x8, #0x1
100c0b88c:     	str	x8, [x22]
100c0b890:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100c0b894:     	ldr	x28, [x28, #0x3a0]
100c0b898:     	cmp	x19, x28
100c0b89c:     	b.eq	0x100c0b8f0 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x188>
100c0b8a0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100c0b8a4:     	ldr	x8, [x8, #0x380]
100c0b8a8:     	cmp	x19, x8
100c0b8ac:     	b.eq	0x100c0b938 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x1d0>
100c0b8b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100c0b8b4:     	ldr	x8, [x8, #0x388]
100c0b8b8:     	cmp	x19, x8
100c0b8bc:     	b.eq	0x100c0b938 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x1d0>
100c0b8c0:     	ldr	x8, [x19, #0x8]
100c0b8c4:     	ldr	x9, [x8, #0x60]
100c0b8c8:     	cbz	x9, 0x100c0b8f8 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x190>
100c0b8cc:     	ldr	x9, [x9, #0x48]
100c0b8d0:     	cbz	x9, 0x100c0b8f8 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x190>
100c0b8d4:     	mov	x0, x19
100c0b8d8:     	blr	x9
100c0b8dc:     	sxtw	x0, w0
100c0b8e0:     	mov	x8, x19
100c0b8e4:     	cmp	x0, #0x0
100c0b8e8:     	b.gt	0x100c0b944 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x1dc>
100c0b8ec:     	b	0x100c0b934 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x1cc>
100c0b8f0:     	mov	x8, x28
100c0b8f4:     	b	0x100c0b944 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x1dc>
100c0b8f8:     	ldr	x9, [x8, #0x70]
100c0b8fc:     	cbz	x9, 0x100c0b908 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x1a0>
100c0b900:     	ldr	x9, [x9]
100c0b904:     	cbnz	x9, 0x100c0b920 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x1b8>
100c0b908:     	ldr	x9, [x8, #0x68]
100c0b90c:     	mov	x8, x19
100c0b910:     	cbz	x9, 0x100c0b944 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x1dc>
100c0b914:     	ldr	x9, [x9]
100c0b918:     	mov	x8, x19
100c0b91c:     	cbz	x9, 0x100c0b944 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x1dc>
100c0b920:     	mov	x0, x19
100c0b924:     	blr	x9
100c0b928:     	mov	x8, x19
100c0b92c:     	cmp	x0, #0x0
100c0b930:     	b.gt	0x100c0b944 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x1dc>
100c0b934:     	cbnz	x0, 0x100c0bd20 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x5b8>
100c0b938:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100c0b93c:     	add	x8, x8, #0xf78
100c0b940:     	ldr	x8, [x8, #0x48]
100c0b944:     	mov	x0, x8
100c0b948:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100c0b94c:     	cbz	x0, 0x100c0bd20 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x5b8>
100c0b950:     	mov	x23, x0
100c0b954:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100c0b958:     	add	x27, x27, #0xf78
100c0b95c:     	ldr	x2, [x27, #0x348]
100c0b960:     	mov	x0, x21
100c0b964:     	mov	x1, x23
100c0b968:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100c0b96c:     	mov	x24, x0
100c0b970:     	ldr	x8, [x23]
100c0b974:     	subs	x8, x8, #0x1
100c0b978:     	str	x8, [x23]
100c0b97c:     	b.eq	0x100c0b988 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x220>
100c0b980:     	cbnz	x24, 0x100c0b99c <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x234>
100c0b984:     	b	0x100c0bd20 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x5b8>
100c0b988:     	ldr	x8, [x23, #0x8]
100c0b98c:     	ldr	x8, [x8, #0x30]
100c0b990:     	mov	x0, x23
100c0b994:     	blr	x8
100c0b998:     	cbz	x24, 0x100c0bd20 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x5b8>
100c0b99c:     	mov	w8, #0x24               ; =36
100c0b9a0:     	str	w8, [x22, #0x28]
100c0b9a4:     	adrp	x8, 0x102618000 <__MergedGlobals.106+0x6d0>
100c0b9a8:     	ldr	x2, [x8, #0x270]
100c0b9ac:     	mov	x0, x21
100c0b9b0:     	mov	x1, x24
100c0b9b4:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100c0b9b8:     	mov	x23, x0
100c0b9bc:     	ldr	x8, [x24]
100c0b9c0:     	subs	x8, x8, #0x1
100c0b9c4:     	str	x8, [x24]
100c0b9c8:     	b.eq	0x100c0b9d4 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x26c>
100c0b9cc:     	cbnz	x23, 0x100c0b9e8 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x280>
100c0b9d0:     	b	0x100c0bd20 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x5b8>
100c0b9d4:     	ldr	x8, [x24, #0x8]
100c0b9d8:     	ldr	x8, [x8, #0x30]
100c0b9dc:     	mov	x0, x24
100c0b9e0:     	blr	x8
100c0b9e4:     	cbz	x23, 0x100c0bd20 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x5b8>
100c0b9e8:     	ldr	x8, [x23, #0x8]
100c0b9ec:     	ldr	x9, [x8, #0x70]
100c0b9f0:     	cbz	x9, 0x100c0ba28 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x2c0>
100c0b9f4:     	ldr	x9, [x9, #0x8]
100c0b9f8:     	cbz	x9, 0x100c0ba28 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x2c0>
100c0b9fc:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100c0ba00:     	ldr	x10, [x10, #0x230]
100c0ba04:     	cmp	x8, x10
100c0ba08:     	b.eq	0x100c0baec <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x384>
100c0ba0c:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100c0ba10:     	ldr	x10, [x10, #0x2c0]
100c0ba14:     	cmp	x8, x10
100c0ba18:     	b.eq	0x100c0bb10 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x3a8>
100c0ba1c:     	ldr	x1, [x27, #0x10]
100c0ba20:     	mov	x0, x23
100c0ba24:     	b	0x100c0ba40 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x2d8>
100c0ba28:     	ldr	x9, [x8, #0x68]
100c0ba2c:     	cbz	x9, 0x100c0ba4c <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x2e4>
100c0ba30:     	ldr	x9, [x9, #0x18]
100c0ba34:     	cbz	x9, 0x100c0ba4c <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x2e4>
100c0ba38:     	mov	x0, x23
100c0ba3c:     	mov	x1, #0x0                ; =0
100c0ba40:     	blr	x9
100c0ba44:     	mov	x24, x0
100c0ba48:     	b	0x100c0bc14 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x4ac>
100c0ba4c:     	ldrb	w8, [x8, #0xab]
100c0ba50:     	tbnz	w8, #0x7, 0x100c0ba6c <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x304>
100c0ba54:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100c0ba58:     	add	x0, x0, #0xa31
100c0ba5c:     	mov	x1, x23
100c0ba60:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100c0ba64:     	mov	x24, #0x0               ; =0
100c0ba68:     	b	0x100c0bc14 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x4ac>
100c0ba6c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100c0ba70:     	ldr	x8, [x8, #0x2b8]
100c0ba74:     	cmp	x23, x8
100c0ba78:     	b.eq	0x100c0bb28 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x3c0>
100c0ba7c:     	ldr	x2, [x27, #0x310]
100c0ba80:     	mov	x0, x21
100c0ba84:     	mov	x1, x23
100c0ba88:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100c0ba8c:     	cbz	x0, 0x100c0bfd8 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x870>
100c0ba90:     	mov	x26, x0
100c0ba94:     	mov	x0, #0x0                ; =0
100c0ba98:     	bl	0x102592a90 <dyld_stub_binder+0x102592a90>
100c0ba9c:     	mov	x25, x0
100c0baa0:     	mov	x0, x21
100c0baa4:     	mov	x1, x26
100c0baa8:     	mov	x2, x25
100c0baac:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100c0bab0:     	mov	x24, x0
100c0bab4:     	ldr	x8, [x26]
100c0bab8:     	subs	x8, x8, #0x1
100c0babc:     	str	x8, [x26]
100c0bac0:     	b.ne	0x100c0bad4 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x36c>
100c0bac4:     	ldr	x8, [x26, #0x8]
100c0bac8:     	ldr	x8, [x8, #0x30]
100c0bacc:     	mov	x0, x26
100c0bad0:     	blr	x8
100c0bad4:     	ldr	x8, [x25]
100c0bad8:     	subs	x8, x8, #0x1
100c0badc:     	str	x8, [x25]
100c0bae0:     	adrp	x26, 0x102618000 <__MergedGlobals.106+0x6d0>
100c0bae4:     	b.ne	0x100c0bc14 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x4ac>
100c0bae8:     	b	0x100c0bb58 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x3f0>
100c0baec:     	ldr	x8, [x23, #0x10]
100c0baf0:     	cmp	x8, #0x0
100c0baf4:     	b.le	0x100c0bb6c <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x404>
100c0baf8:     	ldr	x8, [x23, #0x18]
100c0bafc:     	ldr	x24, [x8]
100c0bb00:     	ldr	x8, [x24]
100c0bb04:     	add	x8, x8, #0x1
100c0bb08:     	str	x8, [x24]
100c0bb0c:     	b	0x100c0bc14 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x4ac>
100c0bb10:     	ldr	x8, [x10, #0x68]
100c0bb14:     	ldr	x8, [x8, #0x18]
100c0bb18:     	mov	x0, x23
100c0bb1c:     	mov	x1, #0x0                ; =0
100c0bb20:     	blr	x8
100c0bb24:     	b	0x100c0ba44 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x2dc>
100c0bb28:     	mov	x0, #0x0                ; =0
100c0bb2c:     	bl	0x102592a90 <dyld_stub_binder+0x102592a90>
100c0bb30:     	mov	x25, x0
100c0bb34:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100c0bb38:     	ldr	x0, [x0, #0x2b8]
100c0bb3c:     	mov	x1, x25
100c0bb40:     	bl	0x102592f64 <dyld_stub_binder+0x102592f64>
100c0bb44:     	mov	x24, x0
100c0bb48:     	ldr	x8, [x25]
100c0bb4c:     	subs	x8, x8, #0x1
100c0bb50:     	str	x8, [x25]
100c0bb54:     	b.ne	0x100c0bc14 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x4ac>
100c0bb58:     	ldr	x8, [x25, #0x8]
100c0bb5c:     	ldr	x8, [x8, #0x30]
100c0bb60:     	mov	x0, x25
100c0bb64:     	blr	x8
100c0bb68:     	b	0x100c0bc14 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x4ac>
100c0bb6c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100c0bb70:     	ldr	x8, [x8, #0x120]
100c0bb74:     	ldr	x26, [x8]
100c0bb78:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100c0bb7c:     	add	x0, x0, #0xa52
100c0bb80:     	bl	0x102592ea4 <dyld_stub_binder+0x102592ea4>
100c0bb84:     	mov	x8, x0
100c0bb88:     	ldp	x0, x25, [x21, #0x60]
100c0bb8c:     	ldr	x24, [x21, #0x70]
100c0bb90:     	str	x26, [x21, #0x60]
100c0bb94:     	ldr	x9, [x26]
100c0bb98:     	add	x9, x9, #0x1
100c0bb9c:     	str	x9, [x26]
100c0bba0:     	stp	x8, xzr, [x21, #0x68]
100c0bba4:     	cbz	x0, 0x100c0bbc4 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x45c>
100c0bba8:     	ldr	x8, [x0]
100c0bbac:     	subs	x8, x8, #0x1
100c0bbb0:     	str	x8, [x0]
100c0bbb4:     	b.ne	0x100c0bbc4 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x45c>
100c0bbb8:     	ldr	x8, [x0, #0x8]
100c0bbbc:     	ldr	x8, [x8, #0x30]
100c0bbc0:     	blr	x8
100c0bbc4:     	cbz	x25, 0x100c0bbe8 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x480>
100c0bbc8:     	ldr	x8, [x25]
100c0bbcc:     	subs	x8, x8, #0x1
100c0bbd0:     	str	x8, [x25]
100c0bbd4:     	b.ne	0x100c0bbe8 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x480>
100c0bbd8:     	ldr	x8, [x25, #0x8]
100c0bbdc:     	ldr	x8, [x8, #0x30]
100c0bbe0:     	mov	x0, x25
100c0bbe4:     	blr	x8
100c0bbe8:     	adrp	x26, 0x102618000 <__MergedGlobals.106+0x6d0>
100c0bbec:     	cbz	x24, 0x100c0bc14 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x4ac>
100c0bbf0:     	ldr	x8, [x24]
100c0bbf4:     	subs	x8, x8, #0x1
100c0bbf8:     	str	x8, [x24]
100c0bbfc:     	b.ne	0x100c0ba64 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x2fc>
100c0bc00:     	ldr	x8, [x24, #0x8]
100c0bc04:     	ldr	x8, [x8, #0x30]
100c0bc08:     	mov	x0, x24
100c0bc0c:     	blr	x8
100c0bc10:     	b	0x100c0ba64 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x2fc>
100c0bc14:     	ldr	x8, [x23]
100c0bc18:     	subs	x8, x8, #0x1
100c0bc1c:     	str	x8, [x23]
100c0bc20:     	b.eq	0x100c0bc2c <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x4c4>
100c0bc24:     	cbnz	x24, 0x100c0bc40 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x4d8>
100c0bc28:     	b	0x100c0bd20 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x5b8>
100c0bc2c:     	ldr	x8, [x23, #0x8]
100c0bc30:     	ldr	x8, [x8, #0x30]
100c0bc34:     	mov	x0, x23
100c0bc38:     	blr	x8
100c0bc3c:     	cbz	x24, 0x100c0bd20 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x5b8>
100c0bc40:     	adrp	x8, 0x102618000 <__MergedGlobals.106+0x6d0>
100c0bc44:     	ldr	x2, [x8, #0x278]
100c0bc48:     	mov	x0, x21
100c0bc4c:     	mov	x1, x24
100c0bc50:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100c0bc54:     	mov	x25, x0
100c0bc58:     	ldr	x8, [x24]
100c0bc5c:     	subs	x8, x8, #0x1
100c0bc60:     	str	x8, [x24]
100c0bc64:     	b.eq	0x100c0bc70 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x508>
100c0bc68:     	cbnz	x25, 0x100c0bc84 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x51c>
100c0bc6c:     	b	0x100c0bd20 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x5b8>
100c0bc70:     	ldr	x8, [x24, #0x8]
100c0bc74:     	ldr	x8, [x8, #0x30]
100c0bc78:     	mov	x0, x24
100c0bc7c:     	blr	x8
100c0bc80:     	cbz	x25, 0x100c0bd20 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x5b8>
100c0bc84:     	mov	w8, #0x24               ; =36
100c0bc88:     	str	w8, [x22, #0x28]
100c0bc8c:     	adrp	x8, 0x102618000 <__MergedGlobals.106+0x6d0>
100c0bc90:     	ldr	x2, [x8, #0x280]
100c0bc94:     	mov	x0, x21
100c0bc98:     	mov	x1, x25
100c0bc9c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100c0bca0:     	mov	x23, x0
100c0bca4:     	ldr	x8, [x25]
100c0bca8:     	subs	x8, x8, #0x1
100c0bcac:     	str	x8, [x25]
100c0bcb0:     	b.ne	0x100c0bcc4 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x55c>
100c0bcb4:     	ldr	x8, [x25, #0x8]
100c0bcb8:     	ldr	x8, [x8, #0x30]
100c0bcbc:     	mov	x0, x25
100c0bcc0:     	blr	x8
100c0bcc4:     	cbz	x23, 0x100c0bd20 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x5b8>
100c0bcc8:     	cmp	x23, x28
100c0bccc:     	b.eq	0x100c0bf90 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x828>
100c0bcd0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100c0bcd4:     	ldr	x8, [x8, #0x380]
100c0bcd8:     	cmp	x23, x8
100c0bcdc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100c0bce0:     	ldr	x8, [x8, #0x388]
100c0bce4:     	ccmp	x23, x8, #0x4, ne
100c0bce8:     	b.ne	0x100c0bf98 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x830>
100c0bcec:     	ldr	x8, [x23]
100c0bcf0:     	subs	x8, x8, #0x1
100c0bcf4:     	str	x8, [x23]
100c0bcf8:     	b.ne	0x100c0bd0c <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x5a4>
100c0bcfc:     	ldr	x8, [x23, #0x8]
100c0bd00:     	ldr	x8, [x8, #0x30]
100c0bd04:     	mov	x0, x23
100c0bd08:     	blr	x8
100c0bd0c:     	ldr	x23, [x27, #0x1c0]
100c0bd10:     	ldr	x8, [x23]
100c0bd14:     	add	x8, x8, #0x1
100c0bd18:     	str	x8, [x23]
100c0bd1c:     	b	0x100c0c018 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x8b0>
100c0bd20:     	ldr	q0, [x21, #0x60]
100c0bd24:     	str	q0, [sp, #0x10]
100c0bd28:     	ldr	x24, [x21, #0x70]
100c0bd2c:     	str	x24, [sp, #0x20]
100c0bd30:     	stp	xzr, xzr, [x21, #0x68]
100c0bd34:     	str	xzr, [x21, #0x60]
100c0bd38:     	mov	w1, #0x24               ; =36
100c0bd3c:     	cbz	x24, 0x100c0bd70 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x608>
100c0bd40:     	ldr	x8, [x24, #0x18]
100c0bd44:     	cmp	x8, x22
100c0bd48:     	b.eq	0x100c0bdac <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x644>
100c0bd4c:     	mov	x0, x22
100c0bd50:     	bl	0x102443930 <_MAKE_TRACEBACK>
100c0bd54:     	str	x24, [x0, #0x10]
100c0bd58:     	ldr	x8, [x24]
100c0bd5c:     	add	x8, x8, #0x1
100c0bd60:     	str	x8, [x24]
100c0bd64:     	ldr	x8, [sp, #0x20]
100c0bd68:     	cbnz	x8, 0x100c0bd80 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x618>
100c0bd6c:     	b	0x100c0bda8 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x640>
100c0bd70:     	mov	x0, x22
100c0bd74:     	bl	0x102443930 <_MAKE_TRACEBACK>
100c0bd78:     	ldr	x8, [sp, #0x20]
100c0bd7c:     	cbz	x8, 0x100c0bda8 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x640>
100c0bd80:     	ldr	x9, [x8]
100c0bd84:     	subs	x9, x9, #0x1
100c0bd88:     	str	x9, [x8]
100c0bd8c:     	b.ne	0x100c0bda8 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x640>
100c0bd90:     	ldr	x9, [x8, #0x8]
100c0bd94:     	ldr	x9, [x9, #0x30]
100c0bd98:     	mov	x23, x0
100c0bd9c:     	mov	x0, x8
100c0bda0:     	blr	x9
100c0bda4:     	mov	x0, x23
100c0bda8:     	str	x0, [sp, #0x20]
100c0bdac:     	stp	x19, x20, [sp]
100c0bdb0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100c0bdb4:     	add	x1, x1, #0xc28
100c0bdb8:     	mov	x0, x22
100c0bdbc:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100c0bdc0:     	ldr	x0, [x26, #0x258]
100c0bdc4:     	cmp	x22, x0
100c0bdc8:     	b.ne	0x100c0bdec <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x684>
100c0bdcc:     	ldr	x8, [x0]
100c0bdd0:     	subs	x8, x8, #0x1
100c0bdd4:     	str	x8, [x0]
100c0bdd8:     	b.ne	0x100c0bde8 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x680>
100c0bddc:     	ldr	x8, [x0, #0x8]
100c0bde0:     	ldr	x8, [x8, #0x30]
100c0bde4:     	blr	x8
100c0bde8:     	str	xzr, [x26, #0x258]
100c0bdec:     	ldr	x8, [x21, #0x38]
100c0bdf0:     	ldr	x9, [x8, #0x8]
100c0bdf4:     	ldp	x22, x9, [x9, #0x28]
100c0bdf8:     	str	x9, [x8, #0x8]
100c0bdfc:     	mov	w8, #-0x1               ; =-1
100c0be00:     	str	w8, [x22, #0x40]
100c0be04:     	ldr	x0, [x22, #0x10]
100c0be08:     	cbz	x0, 0x100c0be20 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x6b8>
100c0be0c:     	str	xzr, [x22, #0x10]
100c0be10:     	ldr	x8, [x0]
100c0be14:     	subs	x8, x8, #0x1
100c0be18:     	str	x8, [x0]
100c0be1c:     	b.eq	0x100c0bf70 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x808>
100c0be20:     	ldr	x8, [x22]
100c0be24:     	subs	x8, x8, #0x1
100c0be28:     	str	x8, [x22]
100c0be2c:     	b.ne	0x100c0be40 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x6d8>
100c0be30:     	ldr	x8, [x22, #0x8]
100c0be34:     	ldr	x8, [x8, #0x30]
100c0be38:     	mov	x0, x22
100c0be3c:     	blr	x8
100c0be40:     	str	xzr, [x22, #0x88]
100c0be44:     	ldr	q0, [sp, #0x10]
100c0be48:     	str	q0, [sp, #0x30]
100c0be4c:     	ldr	x8, [sp, #0x20]
100c0be50:     	str	x8, [sp, #0x40]
100c0be54:     	stp	xzr, xzr, [sp, #0x10]
100c0be58:     	str	xzr, [sp, #0x20]
100c0be5c:     	ldr	x8, [x20]
100c0be60:     	subs	x8, x8, #0x1
100c0be64:     	str	x8, [x20]
100c0be68:     	b.ne	0x100c0be7c <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x714>
100c0be6c:     	ldr	x8, [x20, #0x8]
100c0be70:     	ldr	x8, [x8, #0x30]
100c0be74:     	mov	x0, x20
100c0be78:     	blr	x8
100c0be7c:     	ldr	q0, [sp, #0x30]
100c0be80:     	str	q0, [sp, #0x10]
100c0be84:     	ldr	x8, [sp, #0x40]
100c0be88:     	str	x8, [sp, #0x20]
100c0be8c:     	ldr	x8, [x19]
100c0be90:     	subs	x8, x8, #0x1
100c0be94:     	str	x8, [x19]
100c0be98:     	b.ne	0x100c0beac <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x744>
100c0be9c:     	ldr	x8, [x19, #0x8]
100c0bea0:     	ldr	x8, [x8, #0x30]
100c0bea4:     	mov	x0, x19
100c0bea8:     	blr	x8
100c0beac:     	ldr	x8, [sp, #0x20]
100c0beb0:     	ldp	x0, x20, [x21, #0x60]
100c0beb4:     	ldr	x19, [x21, #0x70]
100c0beb8:     	ldr	q0, [sp, #0x10]
100c0bebc:     	str	q0, [x21, #0x60]
100c0bec0:     	str	x8, [x21, #0x70]
100c0bec4:     	cbz	x0, 0x100c0bee4 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x77c>
100c0bec8:     	ldr	x8, [x0]
100c0becc:     	subs	x8, x8, #0x1
100c0bed0:     	str	x8, [x0]
100c0bed4:     	b.ne	0x100c0bee4 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x77c>
100c0bed8:     	ldr	x8, [x0, #0x8]
100c0bedc:     	ldr	x8, [x8, #0x30]
100c0bee0:     	blr	x8
100c0bee4:     	cbz	x20, 0x100c0bf08 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x7a0>
100c0bee8:     	ldr	x8, [x20]
100c0beec:     	subs	x8, x8, #0x1
100c0bef0:     	str	x8, [x20]
100c0bef4:     	b.ne	0x100c0bf08 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x7a0>
100c0bef8:     	ldr	x8, [x20, #0x8]
100c0befc:     	ldr	x8, [x8, #0x30]
100c0bf00:     	mov	x0, x20
100c0bf04:     	blr	x8
100c0bf08:     	mov	x0, #0x0                ; =0
100c0bf0c:     	cbz	x19, 0x100c0bf38 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x7d0>
100c0bf10:     	ldr	x8, [x19]
100c0bf14:     	subs	x8, x8, #0x1
100c0bf18:     	str	x8, [x19]
100c0bf1c:     	b.ne	0x100c0bf38 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x7d0>
100c0bf20:     	ldr	x8, [x19, #0x8]
100c0bf24:     	ldr	x8, [x8, #0x30]
100c0bf28:     	mov	x20, x0
100c0bf2c:     	mov	x0, x19
100c0bf30:     	blr	x8
100c0bf34:     	mov	x0, x20
100c0bf38:     	ldr	x8, [sp, #0x48]
100c0bf3c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100c0bf40:     	ldr	x9, [x9, #0x10]
100c0bf44:     	ldr	x9, [x9]
100c0bf48:     	cmp	x9, x8
100c0bf4c:     	b.ne	0x100c0c46c <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xd04>
100c0bf50:     	ldp	x29, x30, [sp, #0xa0]
100c0bf54:     	ldp	x20, x19, [sp, #0x90]
100c0bf58:     	ldp	x22, x21, [sp, #0x80]
100c0bf5c:     	ldp	x24, x23, [sp, #0x70]
100c0bf60:     	ldp	x26, x25, [sp, #0x60]
100c0bf64:     	ldp	x28, x27, [sp, #0x50]
100c0bf68:     	add	sp, sp, #0xb0
100c0bf6c:     	ret
100c0bf70:     	ldr	x8, [x0, #0x8]
100c0bf74:     	ldr	x8, [x8, #0x30]
100c0bf78:     	blr	x8
100c0bf7c:     	ldr	x8, [x22]
100c0bf80:     	subs	x8, x8, #0x1
100c0bf84:     	str	x8, [x22]
100c0bf88:     	b.ne	0x100c0be40 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x6d8>
100c0bf8c:     	b	0x100c0be30 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x6c8>
100c0bf90:     	mov	x23, x28
100c0bf94:     	b	0x100c0c018 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x8b0>
100c0bf98:     	ldr	x8, [x23, #0x8]
100c0bf9c:     	ldr	x9, [x8, #0x60]
100c0bfa0:     	cbz	x9, 0x100c0bfbc <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x854>
100c0bfa4:     	ldr	x9, [x9, #0x48]
100c0bfa8:     	cbz	x9, 0x100c0bfbc <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x854>
100c0bfac:     	mov	x0, x23
100c0bfb0:     	blr	x9
100c0bfb4:     	sxtw	x0, w0
100c0bfb8:     	b	0x100c0c010 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x8a8>
100c0bfbc:     	ldr	x9, [x8, #0x70]
100c0bfc0:     	cbz	x9, 0x100c0bff8 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x890>
100c0bfc4:     	ldr	x9, [x9]
100c0bfc8:     	cbz	x9, 0x100c0bff8 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x890>
100c0bfcc:     	mov	x0, x23
100c0bfd0:     	blr	x9
100c0bfd4:     	b	0x100c0c010 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x8a8>
100c0bfd8:     	ldr	x2, [x23, #0x18]
100c0bfdc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100c0bfe0:     	ldr	x8, [x8, #0x1c0]
100c0bfe4:     	ldr	x0, [x8]
100c0bfe8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100c0bfec:     	add	x1, x1, #0xa12
100c0bff0:     	bl	0x10240f270 <_SET_CURRENT_EXCEPTION_TYPE0_FORMAT1>
100c0bff4:     	b	0x100c0ba64 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x2fc>
100c0bff8:     	ldr	x8, [x8, #0x68]
100c0bffc:     	cbz	x8, 0x100c0c018 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x8b0>
100c0c000:     	ldr	x8, [x8]
100c0c004:     	cbz	x8, 0x100c0c018 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x8b0>
100c0c008:     	mov	x0, x23
100c0c00c:     	blr	x8
100c0c010:     	cmp	x0, #0x0
100c0c014:     	b.le	0x100c0c0fc <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x994>
100c0c018:     	ldr	x0, [x20, #0x10]
100c0c01c:     	str	x23, [x20, #0x10]
100c0c020:     	cbz	x0, 0x100c0c040 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x8d8>
100c0c024:     	ldr	x8, [x0]
100c0c028:     	subs	x8, x8, #0x1
100c0c02c:     	str	x8, [x0]
100c0c030:     	b.ne	0x100c0c040 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x8d8>
100c0c034:     	ldr	x8, [x0, #0x8]
100c0c038:     	ldr	x8, [x8, #0x30]
100c0c03c:     	blr	x8
100c0c040:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100c0c044:     	ldr	x0, [x8, #0xcc8]
100c0c048:     	ldr	x23, [x0, #0x20]
100c0c04c:     	ldrb	w8, [x23, #0xa]
100c0c050:     	cbz	w8, 0x100c0c13c <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x9d4>
100c0c054:     	ldr	w8, [x23, #0xc]
100c0c058:     	cbnz	w8, 0x100c0c070 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x908>
100c0c05c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100c0c060:     	ldr	w8, [x9, #0xe28]
100c0c064:     	add	w10, w8, #0x1
100c0c068:     	str	w10, [x9, #0xe28]
100c0c06c:     	str	w8, [x23, #0xc]
100c0c070:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100c0c074:     	ldr	w10, [x9, #0xe24]
100c0c078:     	cmp	w8, w10
100c0c07c:     	b.ne	0x100c0c08c <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x924>
100c0c080:     	adrp	x8, 0x102618000 <__MergedGlobals.106+0x6d0>
100c0c084:     	ldr	x0, [x8, #0x260]
100c0c088:     	b	0x100c0c0ac <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x944>
100c0c08c:     	str	w8, [x9, #0xe24]
100c0c090:     	adrp	x24, 0x102618000 <__MergedGlobals.106+0x6d0>
100c0c094:     	add	x24, x24, #0x260
100c0c098:     	ldr	x1, [x24, #0x28]
100c0c09c:     	ldr	x2, [x1, #0x18]
100c0c0a0:     	mov	x0, x23
100c0c0a4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100c0c0a8:     	str	x0, [x24]
100c0c0ac:     	tbnz	x0, #0x3f, 0x100c0c150 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x9e8>
100c0c0b0:     	ldrb	w8, [x23, #0x9]
100c0c0b4:     	mov	w9, #0x1                ; =1
100c0c0b8:     	lsl	x8, x9, x8
100c0c0bc:     	add	x8, x23, x8
100c0c0c0:     	add	x25, x8, #0x20
100c0c0c4:     	add	x8, x25, x0, lsl #4
100c0c0c8:     	ldr	x24, [x8, #0x8]
100c0c0cc:     	cbnz	x24, 0x100c0c1b4 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xa4c>
100c0c0d0:     	adrp	x24, 0x102618000 <__MergedGlobals.106+0x6d0>
100c0c0d4:     	add	x24, x24, #0x260
100c0c0d8:     	ldr	x1, [x24, #0x28]
100c0c0dc:     	ldr	x2, [x1, #0x18]
100c0c0e0:     	mov	x0, x23
100c0c0e4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100c0c0e8:     	str	x0, [x24]
100c0c0ec:     	tbnz	x0, #0x3f, 0x100c0c150 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x9e8>
100c0c0f0:     	add	x8, x25, x0, lsl #4
100c0c0f4:     	ldr	x24, [x8, #0x8]
100c0c0f8:     	b	0x100c0c14c <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x9e4>
100c0c0fc:     	cbz	x0, 0x100c0bcec <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x584>
100c0c100:     	ldr	q0, [x21, #0x60]
100c0c104:     	str	q0, [sp, #0x10]
100c0c108:     	ldr	x24, [x21, #0x70]
100c0c10c:     	str	x24, [sp, #0x20]
100c0c110:     	stp	xzr, xzr, [x21, #0x68]
100c0c114:     	str	xzr, [x21, #0x60]
100c0c118:     	ldr	x8, [x23]
100c0c11c:     	subs	x8, x8, #0x1
100c0c120:     	str	x8, [x23]
100c0c124:     	b.ne	0x100c0bd38 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x5d0>
100c0c128:     	ldr	x8, [x23, #0x8]
100c0c12c:     	ldr	x8, [x8, #0x30]
100c0c130:     	mov	x0, x23
100c0c134:     	blr	x8
100c0c138:     	b	0x100c0bd38 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x5d0>
100c0c13c:     	adrp	x8, 0x102618000 <__MergedGlobals.106+0x6d0>
100c0c140:     	ldr	x1, [x8, #0x288]
100c0c144:     	bl	0x100c0b5b4 <_GET_STRING_DICT_VALUE>
100c0c148:     	mov	x24, x0
100c0c14c:     	cbnz	x24, 0x100c0c1b4 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xa4c>
100c0c150:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100c0c154:     	add	x8, x8, #0x390
100c0c158:     	ldr	x23, [x8]
100c0c15c:     	adrp	x25, 0x102618000 <__MergedGlobals.106+0x6d0>
100c0c160:     	ldr	x24, [x25, #0x288]
100c0c164:     	ldr	x2, [x24, #0x18]
100c0c168:     	cmn	x2, #0x1
100c0c16c:     	b.ne	0x100c0c188 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xa20>
100c0c170:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100c0c174:     	ldr	x8, [x8, #0x2c0]
100c0c178:     	ldr	x8, [x8, #0x78]
100c0c17c:     	mov	x0, x24
100c0c180:     	blr	x8
100c0c184:     	mov	x2, x0
100c0c188:     	ldr	x8, [x23, #0x20]
100c0c18c:     	ldrb	w8, [x8, #0xa]
100c0c190:     	cbz	w8, 0x100c0c438 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xcd0>
100c0c194:     	add	x3, sp, #0x30
100c0c198:     	mov	x0, x23
100c0c19c:     	mov	x1, x24
100c0c1a0:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100c0c1a4:     	ldr	x8, [sp, #0x30]
100c0c1a8:     	cbz	x8, 0x100c0c450 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xce8>
100c0c1ac:     	ldr	x24, [x8]
100c0c1b0:     	cbz	x24, 0x100c0c450 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xce8>
100c0c1b4:     	ldr	x8, [x24, #0x8]
100c0c1b8:     	ldr	x8, [x8, #0xd8]
100c0c1bc:     	cbz	x8, 0x100c0c200 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xa98>
100c0c1c0:     	mov	x0, x24
100c0c1c4:     	blr	x8
100c0c1c8:     	cbz	x0, 0x100c0c418 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xcb0>
100c0c1cc:     	mov	x23, x0
100c0c1d0:     	ldr	x8, [x0, #0x8]
100c0c1d4:     	ldr	x8, [x8, #0xe0]
100c0c1d8:     	cbz	x8, 0x100c0c1f0 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xa88>
100c0c1dc:     	adrp	x9, 0x1025d3000 <_module_requests$packages>
100c0c1e0:     	add	x9, x9, #0x498
100c0c1e4:     	ldr	x9, [x9]
100c0c1e8:     	cmp	x9, x8
100c0c1ec:     	b.ne	0x100c0c2bc <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xb54>
100c0c1f0:     	add	x1, x23, #0x8
100c0c1f4:     	mov	x0, x23
100c0c1f8:     	bl	0x1024b8f88 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path.cold.1>
100c0c1fc:     	b	0x100c0c418 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xcb0>
100c0c200:     	mov	x0, x24
100c0c204:     	bl	0x102592d54 <dyld_stub_binder+0x102592d54>
100c0c208:     	cbz	w0, 0x100c0c408 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xca0>
100c0c20c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100c0c210:     	ldr	x25, [x25, #0x288]
100c0c214:     	ldr	x8, [x25, #0xa8]
100c0c218:     	lsr	x9, x8, #10
100c0c21c:     	and	x9, x9, #0x10
100c0c220:     	and	x8, x8, #0x10
100c0c224:     	add	x23, x9, x8
100c0c228:     	ldr	x8, [x25, #0x20]
100c0c22c:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
100c0c230:     	add	x9, x9, #0x308
100c0c234:     	ldr	x9, [x9]
100c0c238:     	add	x1, x23, x8
100c0c23c:     	mov	x0, #0x0                ; =0
100c0c240:     	blr	x9
100c0c244:     	add	x23, x0, x23
100c0c248:     	stp	xzr, xzr, [x0]
100c0c24c:     	mov	x0, x23
100c0c250:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
100c0c254:     	str	x25, [x23, #0x8]
100c0c258:     	ldrb	w8, [x25, #0xa9]
100c0c25c:     	tbz	w8, #0x1, 0x100c0c26c <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xb04>
100c0c260:     	ldr	x8, [x25]
100c0c264:     	add	x8, x8, #0x1
100c0c268:     	str	x8, [x25]
100c0c26c:     	mov	w8, #0x1                ; =1
100c0c270:     	str	x8, [x23]
100c0c274:     	str	xzr, [x23, #0x10]
100c0c278:     	ldr	x8, [x24]
100c0c27c:     	add	x8, x8, #0x1
100c0c280:     	str	x8, [x24]
100c0c284:     	str	x24, [x23, #0x18]
100c0c288:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100c0c28c:     	ldr	x8, [x8, #0x358]
100c0c290:     	sub	x9, x23, #0x10
100c0c294:     	ldr	x8, [x8, #0x270]
100c0c298:     	ldr	x8, [x8, #0x10]
100c0c29c:     	ldr	x8, [x8, #0x2e8]
100c0c2a0:     	ldr	x10, [x8, #0x8]
100c0c2a4:     	str	x9, [x10]
100c0c2a8:     	ldur	x11, [x23, #-0x8]
100c0c2ac:     	and	x11, x11, #0x3
100c0c2b0:     	orr	x10, x11, x10
100c0c2b4:     	stp	x8, x10, [x23, #-0x10]
100c0c2b8:     	str	x9, [x8, #0x8]
100c0c2bc:     	str	x20, [sp, #0x30]
100c0c2c0:     	ldr	x8, [x20]
100c0c2c4:     	add	x8, x8, #0x1
100c0c2c8:     	str	x8, [x20]
100c0c2cc:     	mov	x0, x23
100c0c2d0:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100c0c2d4:     	str	x0, [sp, #0x38]
100c0c2d8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100c0c2dc:     	ldr	x1, [x8, #0xcc0]
100c0c2e0:     	adrp	x8, 0x102618000 <__MergedGlobals.106+0x6d0>
100c0c2e4:     	add	x8, x8, #0x248
100c0c2e8:     	ldp	x2, x3, [x8, #0x58]
100c0c2ec:     	ldr	x4, [x8]
100c0c2f0:     	adrp	x0, 0x100c0c000 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x898>
100c0c2f4:     	add	x0, x0, #0x470
100c0c2f8:     	add	x5, sp, #0x30
100c0c2fc:     	mov	w6, #0x2                ; =2
100c0c300:     	mov	w7, #0x478              ; =1144
100c0c304:     	bl	0x102405f44 <_Nuitka_Generator_New>
100c0c308:     	mov	x24, x0
100c0c30c:     	ldr	x8, [x23]
100c0c310:     	subs	x8, x8, #0x1
100c0c314:     	str	x8, [x23]
100c0c318:     	b.ne	0x100c0c32c <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xbc4>
100c0c31c:     	ldr	x8, [x23, #0x8]
100c0c320:     	ldr	x8, [x8, #0x30]
100c0c324:     	mov	x0, x23
100c0c328:     	blr	x8
100c0c32c:     	mov	x0, x21
100c0c330:     	mov	x1, x24
100c0c334:     	bl	0x10256facc <_BUILTIN_ANY>
100c0c338:     	ldr	x8, [x24]
100c0c33c:     	subs	x8, x8, #0x1
100c0c340:     	str	x8, [x24]
100c0c344:     	b.ne	0x100c0c360 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xbf8>
100c0c348:     	ldr	x8, [x24, #0x8]
100c0c34c:     	ldr	x8, [x8, #0x30]
100c0c350:     	mov	x23, x0
100c0c354:     	mov	x0, x24
100c0c358:     	blr	x8
100c0c35c:     	mov	x0, x23
100c0c360:     	cbz	x0, 0x100c0c418 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xcb0>
100c0c364:     	ldr	x8, [x21, #0x38]
100c0c368:     	ldr	x9, [x8, #0x8]
100c0c36c:     	ldp	x21, x9, [x9, #0x28]
100c0c370:     	str	x9, [x8, #0x8]
100c0c374:     	mov	w8, #-0x1               ; =-1
100c0c378:     	str	w8, [x21, #0x40]
100c0c37c:     	ldr	x8, [x21, #0x10]
100c0c380:     	cbz	x8, 0x100c0c3b0 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xc48>
100c0c384:     	str	xzr, [x21, #0x10]
100c0c388:     	ldr	x9, [x8]
100c0c38c:     	subs	x9, x9, #0x1
100c0c390:     	str	x9, [x8]
100c0c394:     	b.ne	0x100c0c3b0 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xc48>
100c0c398:     	ldr	x9, [x8, #0x8]
100c0c39c:     	ldr	x9, [x9, #0x30]
100c0c3a0:     	mov	x22, x0
100c0c3a4:     	mov	x0, x8
100c0c3a8:     	blr	x9
100c0c3ac:     	mov	x0, x22
100c0c3b0:     	ldr	x8, [x21]
100c0c3b4:     	subs	x8, x8, #0x1
100c0c3b8:     	str	x8, [x21]
100c0c3bc:     	b.ne	0x100c0c3d8 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xc70>
100c0c3c0:     	ldr	x8, [x21, #0x8]
100c0c3c4:     	ldr	x8, [x8, #0x30]
100c0c3c8:     	mov	x22, x0
100c0c3cc:     	mov	x0, x21
100c0c3d0:     	blr	x8
100c0c3d4:     	mov	x0, x22
100c0c3d8:     	str	xzr, [x21, #0x88]
100c0c3dc:     	ldr	x8, [x20]
100c0c3e0:     	subs	x8, x8, #0x1
100c0c3e4:     	str	x8, [x20]
100c0c3e8:     	b.ne	0x100c0bf10 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x7a8>
100c0c3ec:     	ldr	x8, [x20, #0x8]
100c0c3f0:     	ldr	x8, [x8, #0x30]
100c0c3f4:     	mov	x21, x0
100c0c3f8:     	mov	x0, x20
100c0c3fc:     	blr	x8
100c0c400:     	mov	x0, x21
100c0c404:     	b	0x100c0bf10 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x7a8>
100c0c408:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100c0c40c:     	add	x0, x0, #0x9ab
100c0c410:     	mov	x1, x24
100c0c414:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100c0c418:     	ldr	q0, [x21, #0x60]
100c0c41c:     	str	q0, [sp, #0x10]
100c0c420:     	ldr	x24, [x21, #0x70]
100c0c424:     	str	x24, [sp, #0x20]
100c0c428:     	stp	xzr, xzr, [x21, #0x68]
100c0c42c:     	str	xzr, [x21, #0x60]
100c0c430:     	mov	w1, #0x25               ; =37
100c0c434:     	b	0x100c0bd3c <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x5d4>
100c0c438:     	add	x3, sp, #0x30
100c0c43c:     	mov	x0, x23
100c0c440:     	mov	x1, x24
100c0c444:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100c0c448:     	ldr	x8, [sp, #0x30]
100c0c44c:     	cbnz	x8, 0x100c0c1ac <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0xa44>
100c0c450:     	ldr	x2, [x25, #0x288]
100c0c454:     	add	x1, sp, #0x10
100c0c458:     	mov	x0, x21
100c0c45c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100c0c460:     	mov	w1, #0x27               ; =39
100c0c464:     	ldr	x24, [sp, #0x20]
100c0c468:     	b	0x100c0bd3c <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path+0x5d4>
100c0c46c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001024b8f88 <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path.cold.1>:
1024b8f88:     	stp	x20, x19, [sp, #-0x20]!
1024b8f8c:     	stp	x29, x30, [sp, #0x10]
1024b8f90:     	add	x29, sp, #0x10
1024b8f94:     	mov	x20, x1
1024b8f98:     	mov	x19, x0
1024b8f9c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024b8fa0:     	add	x0, x0, #0x981
1024b8fa4:     	mov	x1, x19
1024b8fa8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1024b8fac:     	ldr	x8, [x19]
1024b8fb0:     	subs	x8, x8, #0x1
1024b8fb4:     	str	x8, [x19]
1024b8fb8:     	b.ne	0x1024b8fcc <_impl_backend$services$local_api_access_policy$$$function__1_is_sensitive_api_path.cold.1+0x44>
1024b8fbc:     	ldr	x8, [x20]
1024b8fc0:     	ldr	x8, [x8, #0x30]
1024b8fc4:     	mov	x0, x19
1024b8fc8:     	blr	x8
1024b8fcc:     	ldp	x29, x30, [sp, #0x10]
1024b8fd0:     	ldp	x20, x19, [sp], #0x20
1024b8fd4:     	ret

