; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.custom_provider_video_contracts
; NOT original source code.

0000000100a3b6a4 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__>:
100a3b6a4:     	sub	sp, sp, #0x80
100a3b6a8:     	stp	x26, x25, [sp, #0x30]
100a3b6ac:     	stp	x24, x23, [sp, #0x40]
100a3b6b0:     	stp	x22, x21, [sp, #0x50]
100a3b6b4:     	stp	x20, x19, [sp, #0x60]
100a3b6b8:     	stp	x29, x30, [sp, #0x70]
100a3b6bc:     	add	x29, sp, #0x70
100a3b6c0:     	mov	x21, x1
100a3b6c4:     	mov	x20, x0
100a3b6c8:     	ldr	x19, [x2]
100a3b6cc:     	stp	xzr, xzr, [sp, #0x10]
100a3b6d0:     	str	xzr, [sp, #0x20]
100a3b6d4:     	adrp	x25, 0x10260f000 <__MergedGlobals.122+0x600>
100a3b6d8:     	ldr	x22, [x25, #0x618]
100a3b6dc:     	cbz	x22, 0x100a3b71c <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x78>
100a3b6e0:     	ldr	x8, [x22]
100a3b6e4:     	cmp	x8, #0x2
100a3b6e8:     	b.lt	0x100a3b6f8 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x54>
100a3b6ec:     	sub	x8, x8, #0x1
100a3b6f0:     	str	x8, [x22]
100a3b6f4:     	b	0x100a3b71c <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x78>
100a3b6f8:     	ldr	x9, [x22, #0x10]
100a3b6fc:     	cbz	x9, 0x100a3b744 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0xa0>
100a3b700:     	subs	x8, x8, #0x1
100a3b704:     	str	x8, [x22]
100a3b708:     	b.ne	0x100a3b71c <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x78>
100a3b70c:     	ldr	x8, [x22, #0x8]
100a3b710:     	ldr	x8, [x8, #0x30]
100a3b714:     	mov	x0, x22
100a3b718:     	blr	x8
100a3b71c:     	adrp	x23, 0x10260f000 <__MergedGlobals.122+0x600>
100a3b720:     	add	x23, x23, #0x5d0
100a3b724:     	ldr	x1, [x23]
100a3b728:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a3b72c:     	ldr	x2, [x8, #0xc00]
100a3b730:     	mov	x0, x20
100a3b734:     	mov	w3, #0x10               ; =16
100a3b738:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a3b73c:     	mov	x22, x0
100a3b740:     	str	x0, [x23, #0x48]
100a3b744:     	ldr	x9, [x20, #0x38]
100a3b748:     	add	x10, x22, #0x58
100a3b74c:     	ldr	x8, [x9, #0x8]
100a3b750:     	str	x8, [x22, #0x88]
100a3b754:     	str	x10, [x9, #0x8]
100a3b758:     	cbz	x8, 0x100a3b7a4 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x100>
100a3b75c:     	ldrb	w9, [x8, #0x45]
100a3b760:     	cmp	w9, #0x1
100a3b764:     	b.eq	0x100a3b784 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0xe0>
100a3b768:     	ldr	x9, [x8, #0x38]
100a3b76c:     	ldr	x10, [x8, #0x20]
100a3b770:     	ldrsw	x11, [x10, #0xa8]
100a3b774:     	add	x10, x10, x11, lsl #1
100a3b778:     	add	x10, x10, #0xb8
100a3b77c:     	cmp	x9, x10
100a3b780:     	b.lo	0x100a3b7a4 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x100>
100a3b784:     	ldr	x9, [x22, #0x80]
100a3b788:     	cbz	x9, 0x100a3b7a4 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x100>
100a3b78c:     	ldr	x8, [x8, #0x28]
100a3b790:     	str	x8, [x9, #0x10]
100a3b794:     	cbz	x8, 0x100a3b7a4 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x100>
100a3b798:     	ldr	x9, [x8]
100a3b79c:     	add	x9, x9, #0x1
100a3b7a0:     	str	x9, [x8]
100a3b7a4:     	str	wzr, [x22, #0x40]
100a3b7a8:     	ldr	x8, [x22]
100a3b7ac:     	add	x8, x8, #0x1
100a3b7b0:     	str	x8, [x22]
100a3b7b4:     	ldr	x8, [x21, #0xd8]
100a3b7b8:     	ldr	x2, [x8, #0x10]
100a3b7bc:     	cbz	x2, 0x100a3b810 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x16c>
100a3b7c0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a3b7c4:     	ldr	x1, [x8, #0xc08]
100a3b7c8:     	mov	x0, x20
100a3b7cc:     	mov	x3, x19
100a3b7d0:     	bl	0x10240d5c0 <_BUILTIN_SUPER0>
100a3b7d4:     	cbz	x0, 0x100a3bae0 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x43c>
100a3b7d8:     	mov	x24, x0
100a3b7dc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a3b7e0:     	add	x8, x8, #0xf78
100a3b7e4:     	ldr	x2, [x8, #0xd0]
100a3b7e8:     	mov	x0, x20
100a3b7ec:     	mov	x1, x24
100a3b7f0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3b7f4:     	mov	x23, x0
100a3b7f8:     	ldr	x8, [x24]
100a3b7fc:     	subs	x8, x8, #0x1
100a3b800:     	str	x8, [x24]
100a3b804:     	b.eq	0x100a3b8e8 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x244>
100a3b808:     	cbnz	x23, 0x100a3b8fc <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x258>
100a3b80c:     	b	0x100a3bae0 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x43c>
100a3b810:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a3b814:     	add	x8, x8, #0xf78
100a3b818:     	ldr	x2, [x8, #0x60]
100a3b81c:     	add	x1, sp, #0x10
100a3b820:     	mov	x0, x20
100a3b824:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100a3b828:     	ldr	x8, [sp, #0x10]
100a3b82c:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3b830:     	ldr	x26, [x26, #0x388]
100a3b834:     	cmp	x8, x26
100a3b838:     	b.eq	0x100a3b858 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x1b4>
100a3b83c:     	cbz	x8, 0x100a3b858 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x1b4>
100a3b840:     	add	x8, sp, #0x10
100a3b844:     	add	x1, sp, #0x10
100a3b848:     	orr	x2, x8, #0x8
100a3b84c:     	add	x3, x8, #0x10
100a3b850:     	mov	x0, x20
100a3b854:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a3b858:     	ldr	x23, [sp, #0x18]
100a3b85c:     	ldr	x24, [x20, #0x140]
100a3b860:     	mov	w1, #0xa                ; =10
100a3b864:     	cmp	x24, x23
100a3b868:     	b.eq	0x100a3bafc <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x458>
100a3b86c:     	cbz	x24, 0x100a3bafc <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x458>
100a3b870:     	cmp	x24, x26
100a3b874:     	b.eq	0x100a3bafc <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x458>
100a3b878:     	mov	x0, x24
100a3b87c:     	mov	x8, x0
100a3b880:     	ldr	x0, [x0, #0x30]
100a3b884:     	cbz	x0, 0x100a3b8b0 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x20c>
100a3b888:     	cmp	x0, x23
100a3b88c:     	b.ne	0x100a3b87c <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x1d8>
100a3b890:     	str	xzr, [x8, #0x30]
100a3b894:     	ldr	x8, [x0]
100a3b898:     	subs	x8, x8, #0x1
100a3b89c:     	str	x8, [x0]
100a3b8a0:     	b.ne	0x100a3b8b0 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x20c>
100a3b8a4:     	ldr	x8, [x0, #0x8]
100a3b8a8:     	ldr	x8, [x8, #0x30]
100a3b8ac:     	blr	x8
100a3b8b0:     	ldr	x8, [x24]
100a3b8b4:     	add	x8, x8, #0x1
100a3b8b8:     	str	x8, [x24]
100a3b8bc:     	ldr	x0, [x23, #0x30]
100a3b8c0:     	str	x24, [x23, #0x30]
100a3b8c4:     	cbz	x0, 0x100a3baf8 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x454>
100a3b8c8:     	ldr	x8, [x0]
100a3b8cc:     	subs	x8, x8, #0x1
100a3b8d0:     	str	x8, [x0]
100a3b8d4:     	b.ne	0x100a3baf8 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x454>
100a3b8d8:     	ldr	x8, [x0, #0x8]
100a3b8dc:     	ldr	x8, [x8, #0x30]
100a3b8e0:     	blr	x8
100a3b8e4:     	b	0x100a3baf8 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x454>
100a3b8e8:     	ldr	x8, [x24, #0x8]
100a3b8ec:     	ldr	x8, [x8, #0x30]
100a3b8f0:     	mov	x0, x24
100a3b8f4:     	blr	x8
100a3b8f8:     	cbz	x23, 0x100a3bae0 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x43c>
100a3b8fc:     	mov	w8, #0xa                ; =10
100a3b900:     	str	w8, [x22, #0x28]
100a3b904:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3b908:     	add	x8, x8, #0x6d0
100a3b90c:     	ldp	x9, x3, [x8]
100a3b910:     	add	x2, x9, #0x18
100a3b914:     	mov	x0, x20
100a3b918:     	mov	x1, x23
100a3b91c:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100a3b920:     	ldr	x8, [x23]
100a3b924:     	subs	x8, x8, #0x1
100a3b928:     	str	x8, [x23]
100a3b92c:     	b.eq	0x100a3bac4 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x420>
100a3b930:     	cbz	x0, 0x100a3bae0 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x43c>
100a3b934:     	ldr	x8, [x0]
100a3b938:     	subs	x8, x8, #0x1
100a3b93c:     	str	x8, [x0]
100a3b940:     	b.ne	0x100a3b950 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x2ac>
100a3b944:     	ldr	x8, [x0, #0x8]
100a3b948:     	ldr	x8, [x8, #0x30]
100a3b94c:     	blr	x8
100a3b950:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3b954:     	ldr	x2, [x8, #0x6e0]
100a3b958:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3b95c:     	ldr	x3, [x3, #0x380]
100a3b960:     	mov	x0, x20
100a3b964:     	mov	x1, x19
100a3b968:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a3b96c:     	tbz	w0, #0x0, 0x100a3bd00 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x65c>
100a3b970:     	mov	x0, x20
100a3b974:     	mov	x1, #0x0                ; =0
100a3b978:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100a3b97c:     	mov	x23, x0
100a3b980:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3b984:     	ldr	x2, [x8, #0x6e8]
100a3b988:     	mov	x0, x20
100a3b98c:     	mov	x1, x19
100a3b990:     	mov	x3, x23
100a3b994:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a3b998:     	ldr	x9, [x23]
100a3b99c:     	subs	x9, x9, #0x1
100a3b9a0:     	str	x9, [x23]
100a3b9a4:     	b.ne	0x100a3b9c4 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x320>
100a3b9a8:     	mov	x8, x23
100a3b9ac:     	ldr	x9, [x23, #0x8]
100a3b9b0:     	ldr	x9, [x9, #0x30]
100a3b9b4:     	mov	x23, x0
100a3b9b8:     	mov	x0, x8
100a3b9bc:     	blr	x9
100a3b9c0:     	mov	x0, x23
100a3b9c4:     	tbz	w0, #0x0, 0x100a3bd20 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x67c>
100a3b9c8:     	mov	x0, x20
100a3b9cc:     	mov	x1, #0x0                ; =0
100a3b9d0:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100a3b9d4:     	mov	x23, x0
100a3b9d8:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3b9dc:     	ldr	x2, [x8, #0x6f0]
100a3b9e0:     	mov	x0, x20
100a3b9e4:     	mov	x1, x19
100a3b9e8:     	mov	x3, x23
100a3b9ec:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a3b9f0:     	ldr	x9, [x23]
100a3b9f4:     	subs	x9, x9, #0x1
100a3b9f8:     	str	x9, [x23]
100a3b9fc:     	b.ne	0x100a3ba1c <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x378>
100a3ba00:     	mov	x8, x23
100a3ba04:     	ldr	x9, [x23, #0x8]
100a3ba08:     	ldr	x9, [x9, #0x30]
100a3ba0c:     	mov	x23, x0
100a3ba10:     	mov	x0, x8
100a3ba14:     	blr	x9
100a3ba18:     	mov	x0, x23
100a3ba1c:     	tbz	w0, #0x0, 0x100a3bd40 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x69c>
100a3ba20:     	ldr	x8, [x20, #0x38]
100a3ba24:     	ldr	x9, [x8, #0x8]
100a3ba28:     	ldp	x20, x9, [x9, #0x28]
100a3ba2c:     	str	x9, [x8, #0x8]
100a3ba30:     	mov	w8, #-0x1               ; =-1
100a3ba34:     	str	w8, [x20, #0x40]
100a3ba38:     	ldr	x0, [x20, #0x10]
100a3ba3c:     	cbz	x0, 0x100a3ba60 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x3bc>
100a3ba40:     	str	xzr, [x20, #0x10]
100a3ba44:     	ldr	x8, [x0]
100a3ba48:     	subs	x8, x8, #0x1
100a3ba4c:     	str	x8, [x0]
100a3ba50:     	b.ne	0x100a3ba60 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x3bc>
100a3ba54:     	ldr	x8, [x0, #0x8]
100a3ba58:     	ldr	x8, [x8, #0x30]
100a3ba5c:     	blr	x8
100a3ba60:     	ldr	x8, [x20]
100a3ba64:     	subs	x8, x8, #0x1
100a3ba68:     	str	x8, [x20]
100a3ba6c:     	b.ne	0x100a3ba80 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x3dc>
100a3ba70:     	ldr	x8, [x20, #0x8]
100a3ba74:     	ldr	x8, [x8, #0x30]
100a3ba78:     	mov	x0, x20
100a3ba7c:     	blr	x8
100a3ba80:     	str	xzr, [x20, #0x88]
100a3ba84:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3ba88:     	ldr	x0, [x0, #0x388]
100a3ba8c:     	ldr	x8, [x0]
100a3ba90:     	add	x8, x8, #0x1
100a3ba94:     	str	x8, [x0]
100a3ba98:     	ldr	x8, [x19]
100a3ba9c:     	subs	x8, x8, #0x1
100a3baa0:     	str	x8, [x19]
100a3baa4:     	b.ne	0x100a3bc90 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x5ec>
100a3baa8:     	ldr	x8, [x19, #0x8]
100a3baac:     	ldr	x8, [x8, #0x30]
100a3bab0:     	mov	x0, x19
100a3bab4:     	blr	x8
100a3bab8:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3babc:     	ldr	x0, [x0, #0x388]
100a3bac0:     	b	0x100a3bc90 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x5ec>
100a3bac4:     	ldr	x8, [x23, #0x8]
100a3bac8:     	ldr	x8, [x8, #0x30]
100a3bacc:     	mov	x24, x0
100a3bad0:     	mov	x0, x23
100a3bad4:     	blr	x8
100a3bad8:     	mov	x0, x24
100a3badc:     	cbnz	x24, 0x100a3b934 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x290>
100a3bae0:     	ldr	q0, [x20, #0x60]
100a3bae4:     	str	q0, [sp, #0x10]
100a3bae8:     	ldr	x8, [x20, #0x70]
100a3baec:     	str	x8, [sp, #0x20]
100a3baf0:     	stp	xzr, xzr, [x20, #0x68]
100a3baf4:     	str	xzr, [x20, #0x60]
100a3baf8:     	mov	w1, #0xa                ; =10
100a3bafc:     	ldr	x23, [sp, #0x20]
100a3bb00:     	cbz	x23, 0x100a3bb34 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x490>
100a3bb04:     	ldr	x8, [x23, #0x18]
100a3bb08:     	cmp	x8, x22
100a3bb0c:     	b.eq	0x100a3bb70 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x4cc>
100a3bb10:     	mov	x0, x22
100a3bb14:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a3bb18:     	str	x23, [x0, #0x10]
100a3bb1c:     	ldr	x8, [x23]
100a3bb20:     	add	x8, x8, #0x1
100a3bb24:     	str	x8, [x23]
100a3bb28:     	ldr	x8, [sp, #0x20]
100a3bb2c:     	cbnz	x8, 0x100a3bb44 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x4a0>
100a3bb30:     	b	0x100a3bb6c <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x4c8>
100a3bb34:     	mov	x0, x22
100a3bb38:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a3bb3c:     	ldr	x8, [sp, #0x20]
100a3bb40:     	cbz	x8, 0x100a3bb6c <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x4c8>
100a3bb44:     	ldr	x9, [x8]
100a3bb48:     	subs	x9, x9, #0x1
100a3bb4c:     	str	x9, [x8]
100a3bb50:     	b.ne	0x100a3bb6c <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x4c8>
100a3bb54:     	ldr	x9, [x8, #0x8]
100a3bb58:     	ldr	x9, [x9, #0x30]
100a3bb5c:     	mov	x23, x0
100a3bb60:     	mov	x0, x8
100a3bb64:     	blr	x9
100a3bb68:     	mov	x0, x23
100a3bb6c:     	str	x0, [sp, #0x20]
100a3bb70:     	ldr	x8, [x21, #0xd8]
100a3bb74:     	stp	x19, x8, [sp]
100a3bb78:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a3bb7c:     	add	x1, x1, #0xc28
100a3bb80:     	mov	x0, x22
100a3bb84:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a3bb88:     	ldr	x0, [x25, #0x618]
100a3bb8c:     	cmp	x22, x0
100a3bb90:     	b.ne	0x100a3bbb4 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x510>
100a3bb94:     	ldr	x8, [x0]
100a3bb98:     	subs	x8, x8, #0x1
100a3bb9c:     	str	x8, [x0]
100a3bba0:     	b.ne	0x100a3bbb0 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x50c>
100a3bba4:     	ldr	x8, [x0, #0x8]
100a3bba8:     	ldr	x8, [x8, #0x30]
100a3bbac:     	blr	x8
100a3bbb0:     	str	xzr, [x25, #0x618]
100a3bbb4:     	ldr	x8, [x20, #0x38]
100a3bbb8:     	ldr	x9, [x8, #0x8]
100a3bbbc:     	ldp	x21, x9, [x9, #0x28]
100a3bbc0:     	str	x9, [x8, #0x8]
100a3bbc4:     	mov	w8, #-0x1               ; =-1
100a3bbc8:     	str	w8, [x21, #0x40]
100a3bbcc:     	ldr	x0, [x21, #0x10]
100a3bbd0:     	cbz	x0, 0x100a3bbe8 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x544>
100a3bbd4:     	str	xzr, [x21, #0x10]
100a3bbd8:     	ldr	x8, [x0]
100a3bbdc:     	subs	x8, x8, #0x1
100a3bbe0:     	str	x8, [x0]
100a3bbe4:     	b.eq	0x100a3bcac <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x608>
100a3bbe8:     	ldr	x8, [x21]
100a3bbec:     	subs	x8, x8, #0x1
100a3bbf0:     	str	x8, [x21]
100a3bbf4:     	b.eq	0x100a3bcc8 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x624>
100a3bbf8:     	str	xzr, [x21, #0x88]
100a3bbfc:     	ldr	x8, [x19]
100a3bc00:     	subs	x8, x8, #0x1
100a3bc04:     	str	x8, [x19]
100a3bc08:     	b.eq	0x100a3bcec <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x648>
100a3bc0c:     	ldr	x8, [sp, #0x20]
100a3bc10:     	ldp	x0, x21, [x20, #0x60]
100a3bc14:     	ldr	x19, [x20, #0x70]
100a3bc18:     	ldr	q0, [sp, #0x10]
100a3bc1c:     	str	q0, [x20, #0x60]
100a3bc20:     	str	x8, [x20, #0x70]
100a3bc24:     	cbz	x0, 0x100a3bc44 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x5a0>
100a3bc28:     	ldr	x8, [x0]
100a3bc2c:     	subs	x8, x8, #0x1
100a3bc30:     	str	x8, [x0]
100a3bc34:     	b.ne	0x100a3bc44 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x5a0>
100a3bc38:     	ldr	x8, [x0, #0x8]
100a3bc3c:     	ldr	x8, [x8, #0x30]
100a3bc40:     	blr	x8
100a3bc44:     	cbz	x21, 0x100a3bc68 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x5c4>
100a3bc48:     	ldr	x8, [x21]
100a3bc4c:     	subs	x8, x8, #0x1
100a3bc50:     	str	x8, [x21]
100a3bc54:     	b.ne	0x100a3bc68 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x5c4>
100a3bc58:     	ldr	x8, [x21, #0x8]
100a3bc5c:     	ldr	x8, [x8, #0x30]
100a3bc60:     	mov	x0, x21
100a3bc64:     	blr	x8
100a3bc68:     	cbz	x19, 0x100a3bc8c <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x5e8>
100a3bc6c:     	ldr	x8, [x19]
100a3bc70:     	subs	x8, x8, #0x1
100a3bc74:     	str	x8, [x19]
100a3bc78:     	b.ne	0x100a3bc8c <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x5e8>
100a3bc7c:     	ldr	x8, [x19, #0x8]
100a3bc80:     	ldr	x8, [x8, #0x30]
100a3bc84:     	mov	x0, x19
100a3bc88:     	blr	x8
100a3bc8c:     	mov	x0, #0x0                ; =0
100a3bc90:     	ldp	x29, x30, [sp, #0x70]
100a3bc94:     	ldp	x20, x19, [sp, #0x60]
100a3bc98:     	ldp	x22, x21, [sp, #0x50]
100a3bc9c:     	ldp	x24, x23, [sp, #0x40]
100a3bca0:     	ldp	x26, x25, [sp, #0x30]
100a3bca4:     	add	sp, sp, #0x80
100a3bca8:     	ret
100a3bcac:     	ldr	x8, [x0, #0x8]
100a3bcb0:     	ldr	x8, [x8, #0x30]
100a3bcb4:     	blr	x8
100a3bcb8:     	ldr	x8, [x21]
100a3bcbc:     	subs	x8, x8, #0x1
100a3bcc0:     	str	x8, [x21]
100a3bcc4:     	b.ne	0x100a3bbf8 <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x554>
100a3bcc8:     	ldr	x8, [x21, #0x8]
100a3bccc:     	ldr	x8, [x8, #0x30]
100a3bcd0:     	mov	x0, x21
100a3bcd4:     	blr	x8
100a3bcd8:     	str	xzr, [x21, #0x88]
100a3bcdc:     	ldr	x8, [x19]
100a3bce0:     	subs	x8, x8, #0x1
100a3bce4:     	str	x8, [x19]
100a3bce8:     	b.ne	0x100a3bc0c <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x568>
100a3bcec:     	ldr	x8, [x19, #0x8]
100a3bcf0:     	ldr	x8, [x8, #0x30]
100a3bcf4:     	mov	x0, x19
100a3bcf8:     	blr	x8
100a3bcfc:     	b	0x100a3bc0c <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x568>
100a3bd00:     	ldr	q0, [x20, #0x60]
100a3bd04:     	str	q0, [sp, #0x10]
100a3bd08:     	ldr	x8, [x20, #0x70]
100a3bd0c:     	str	x8, [sp, #0x20]
100a3bd10:     	stp	xzr, xzr, [x20, #0x68]
100a3bd14:     	str	xzr, [x20, #0x60]
100a3bd18:     	mov	w1, #0xb                ; =11
100a3bd1c:     	b	0x100a3bafc <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x458>
100a3bd20:     	ldr	q0, [x20, #0x60]
100a3bd24:     	str	q0, [sp, #0x10]
100a3bd28:     	ldr	x8, [x20, #0x70]
100a3bd2c:     	str	x8, [sp, #0x20]
100a3bd30:     	stp	xzr, xzr, [x20, #0x68]
100a3bd34:     	str	xzr, [x20, #0x60]
100a3bd38:     	mov	w1, #0xc                ; =12
100a3bd3c:     	b	0x100a3bafc <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x458>
100a3bd40:     	ldr	q0, [x20, #0x60]
100a3bd44:     	str	q0, [sp, #0x10]
100a3bd48:     	ldr	x8, [x20, #0x70]
100a3bd4c:     	str	x8, [sp, #0x20]
100a3bd50:     	stp	xzr, xzr, [x20, #0x68]
100a3bd54:     	str	xzr, [x20, #0x60]
100a3bd58:     	mov	w1, #0xd                ; =13
100a3bd5c:     	b	0x100a3bafc <_impl_backend$services$custom_provider_video_contracts$$$function__1___init__+0x458>

0000000100a3be30 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag>:
100a3be30:     	sub	sp, sp, #0x90
100a3be34:     	stp	x28, x27, [sp, #0x30]
100a3be38:     	stp	x26, x25, [sp, #0x40]
100a3be3c:     	stp	x24, x23, [sp, #0x50]
100a3be40:     	stp	x22, x21, [sp, #0x60]
100a3be44:     	stp	x20, x19, [sp, #0x70]
100a3be48:     	stp	x29, x30, [sp, #0x80]
100a3be4c:     	add	x29, sp, #0x80
100a3be50:     	mov	x22, x0
100a3be54:     	ldp	x21, x20, [x2]
100a3be58:     	ldr	x19, [x2, #0x10]
100a3be5c:     	adrp	x27, 0x10260f000 <__MergedGlobals.122+0x600>
100a3be60:     	ldr	x23, [x27, #0x620]
100a3be64:     	cbz	x23, 0x100a3bea4 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x74>
100a3be68:     	ldr	x8, [x23]
100a3be6c:     	cmp	x8, #0x2
100a3be70:     	b.lt	0x100a3be80 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x50>
100a3be74:     	sub	x8, x8, #0x1
100a3be78:     	str	x8, [x23]
100a3be7c:     	b	0x100a3bea4 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x74>
100a3be80:     	ldr	x9, [x23, #0x10]
100a3be84:     	cbz	x9, 0x100a3becc <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x9c>
100a3be88:     	subs	x8, x8, #0x1
100a3be8c:     	str	x8, [x23]
100a3be90:     	b.ne	0x100a3bea4 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x74>
100a3be94:     	ldr	x8, [x23, #0x8]
100a3be98:     	ldr	x8, [x8, #0x30]
100a3be9c:     	mov	x0, x23
100a3bea0:     	blr	x8
100a3bea4:     	adrp	x24, 0x10260f000 <__MergedGlobals.122+0x600>
100a3bea8:     	add	x24, x24, #0x600
100a3beac:     	ldr	x1, [x24]
100a3beb0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a3beb4:     	ldr	x2, [x8, #0xc00]
100a3beb8:     	mov	x0, x22
100a3bebc:     	mov	w3, #0x18               ; =24
100a3bec0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a3bec4:     	mov	x23, x0
100a3bec8:     	str	x0, [x24, #0x20]
100a3becc:     	ldr	x9, [x22, #0x38]
100a3bed0:     	add	x10, x23, #0x58
100a3bed4:     	ldr	x8, [x9, #0x8]
100a3bed8:     	str	x8, [x23, #0x88]
100a3bedc:     	str	x10, [x9, #0x8]
100a3bee0:     	cbz	x8, 0x100a3bf2c <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0xfc>
100a3bee4:     	ldrb	w9, [x8, #0x45]
100a3bee8:     	cmp	w9, #0x1
100a3beec:     	b.eq	0x100a3bf0c <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0xdc>
100a3bef0:     	ldr	x9, [x8, #0x38]
100a3bef4:     	ldr	x10, [x8, #0x20]
100a3bef8:     	ldrsw	x11, [x10, #0xa8]
100a3befc:     	add	x10, x10, x11, lsl #1
100a3bf00:     	add	x10, x10, #0xb8
100a3bf04:     	cmp	x9, x10
100a3bf08:     	b.lo	0x100a3bf2c <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0xfc>
100a3bf0c:     	ldr	x9, [x23, #0x80]
100a3bf10:     	cbz	x9, 0x100a3bf2c <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0xfc>
100a3bf14:     	ldr	x8, [x8, #0x28]
100a3bf18:     	str	x8, [x9, #0x10]
100a3bf1c:     	cbz	x8, 0x100a3bf2c <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0xfc>
100a3bf20:     	ldr	x9, [x8]
100a3bf24:     	add	x9, x9, #0x1
100a3bf28:     	str	x9, [x8]
100a3bf2c:     	str	wzr, [x23, #0x40]
100a3bf30:     	ldr	x8, [x23]
100a3bf34:     	add	x8, x8, #0x1
100a3bf38:     	str	x8, [x23]
100a3bf3c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3bf40:     	ldr	x1, [x8, #0x6f8]
100a3bf44:     	mov	x0, x20
100a3bf48:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100a3bf4c:     	cmn	w0, #0x1
100a3bf50:     	b.eq	0x100a3c024 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x1f4>
100a3bf54:     	cmp	w0, #0x1
100a3bf58:     	b.ne	0x100a3c3b8 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x588>
100a3bf5c:     	mov	x0, x22
100a3bf60:     	mov	x1, x19
100a3bf64:     	mov	x2, #0x0                ; =0
100a3bf68:     	bl	0x10240eedc <_TO_DICT>
100a3bf6c:     	cbz	x0, 0x100a3c460 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x630>
100a3bf70:     	mov	x25, x0
100a3bf74:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a3bf78:     	add	x26, x26, #0xf78
100a3bf7c:     	ldr	x2, [x26, #0x298]
100a3bf80:     	ldr	x28, [x26, #0x48]
100a3bf84:     	mov	x0, x22
100a3bf88:     	mov	x1, x25
100a3bf8c:     	bl	0x10256bf18 <_DICT_GET_ITEM1>
100a3bf90:     	mov	x24, x0
100a3bf94:     	cbz	x0, 0x100a3c264 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x434>
100a3bf98:     	ldr	x8, [x25]
100a3bf9c:     	subs	x8, x8, #0x1
100a3bfa0:     	str	x8, [x25]
100a3bfa4:     	b.eq	0x100a3c284 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x454>
100a3bfa8:     	ldr	x2, [x26, #0x1b8]
100a3bfac:     	mov	x0, x22
100a3bfb0:     	mov	x1, x24
100a3bfb4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3bfb8:     	mov	x25, x0
100a3bfbc:     	ldr	x8, [x24]
100a3bfc0:     	subs	x8, x8, #0x1
100a3bfc4:     	str	x8, [x24]
100a3bfc8:     	b.eq	0x100a3c298 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x468>
100a3bfcc:     	mov	w1, #0x11               ; =17
100a3bfd0:     	cbnz	x25, 0x100a3c2b0 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x480>
100a3bfd4:     	ldr	q0, [x22, #0x60]
100a3bfd8:     	str	q0, [sp, #0x20]
100a3bfdc:     	ldr	x25, [x22, #0x70]
100a3bfe0:     	stp	xzr, xzr, [x22, #0x68]
100a3bfe4:     	str	xzr, [x22, #0x60]
100a3bfe8:     	cbz	x25, 0x100a3c040 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x210>
100a3bfec:     	ldr	x8, [x25, #0x18]
100a3bff0:     	cmp	x8, x23
100a3bff4:     	b.eq	0x100a3c050 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x220>
100a3bff8:     	mov	x0, x23
100a3bffc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a3c000:     	mov	x24, x0
100a3c004:     	str	x25, [x0, #0x10]
100a3c008:     	ldr	x8, [x25]
100a3c00c:     	cbnz	x8, 0x100a3c054 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x224>
100a3c010:     	ldr	x8, [x25, #0x8]
100a3c014:     	ldr	x8, [x8, #0x30]
100a3c018:     	mov	x0, x25
100a3c01c:     	blr	x8
100a3c020:     	b	0x100a3c054 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x224>
100a3c024:     	mov	w1, #0x10               ; =16
100a3c028:     	ldr	q0, [x22, #0x60]
100a3c02c:     	str	q0, [sp, #0x20]
100a3c030:     	ldr	x25, [x22, #0x70]
100a3c034:     	stp	xzr, xzr, [x22, #0x68]
100a3c038:     	str	xzr, [x22, #0x60]
100a3c03c:     	cbnz	x25, 0x100a3bfec <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x1bc>
100a3c040:     	mov	x0, x23
100a3c044:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a3c048:     	mov	x24, x0
100a3c04c:     	b	0x100a3c054 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x224>
100a3c050:     	mov	x24, x25
100a3c054:     	stp	x20, x19, [sp, #0x8]
100a3c058:     	str	x21, [sp]
100a3c05c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a3c060:     	add	x1, x1, #0x97d
100a3c064:     	mov	x0, x23
100a3c068:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a3c06c:     	ldr	x0, [x27, #0x620]
100a3c070:     	cmp	x23, x0
100a3c074:     	b.ne	0x100a3c098 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x268>
100a3c078:     	ldr	x8, [x0]
100a3c07c:     	subs	x8, x8, #0x1
100a3c080:     	str	x8, [x0]
100a3c084:     	b.ne	0x100a3c094 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x264>
100a3c088:     	ldr	x8, [x0, #0x8]
100a3c08c:     	ldr	x8, [x8, #0x30]
100a3c090:     	blr	x8
100a3c094:     	str	xzr, [x27, #0x620]
100a3c098:     	ldr	x8, [x22, #0x38]
100a3c09c:     	ldr	x9, [x8, #0x8]
100a3c0a0:     	ldp	x23, x9, [x9, #0x28]
100a3c0a4:     	str	x9, [x8, #0x8]
100a3c0a8:     	mov	w8, #-0x1               ; =-1
100a3c0ac:     	str	w8, [x23, #0x40]
100a3c0b0:     	ldr	x0, [x23, #0x10]
100a3c0b4:     	cbz	x0, 0x100a3c0cc <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x29c>
100a3c0b8:     	str	xzr, [x23, #0x10]
100a3c0bc:     	ldr	x8, [x0]
100a3c0c0:     	subs	x8, x8, #0x1
100a3c0c4:     	str	x8, [x0]
100a3c0c8:     	b.eq	0x100a3c12c <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x2fc>
100a3c0cc:     	ldr	x8, [x23]
100a3c0d0:     	subs	x8, x8, #0x1
100a3c0d4:     	str	x8, [x23]
100a3c0d8:     	b.eq	0x100a3c148 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x318>
100a3c0dc:     	str	xzr, [x23, #0x88]
100a3c0e0:     	ldr	x8, [x21]
100a3c0e4:     	subs	x8, x8, #0x1
100a3c0e8:     	str	x8, [x21]
100a3c0ec:     	b.eq	0x100a3c16c <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x33c>
100a3c0f0:     	ldr	x8, [x20]
100a3c0f4:     	subs	x8, x8, #0x1
100a3c0f8:     	str	x8, [x20]
100a3c0fc:     	b.eq	0x100a3c18c <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x35c>
100a3c100:     	ldr	x8, [x19]
100a3c104:     	subs	x8, x8, #0x1
100a3c108:     	str	x8, [x19]
100a3c10c:     	b.eq	0x100a3c1ac <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x37c>
100a3c110:     	ldp	x0, x20, [x22, #0x60]
100a3c114:     	ldr	x19, [x22, #0x70]
100a3c118:     	ldr	q0, [sp, #0x20]
100a3c11c:     	str	q0, [x22, #0x60]
100a3c120:     	str	x24, [x22, #0x70]
100a3c124:     	cbnz	x0, 0x100a3c1d4 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x3a4>
100a3c128:     	b	0x100a3c1f0 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x3c0>
100a3c12c:     	ldr	x8, [x0, #0x8]
100a3c130:     	ldr	x8, [x8, #0x30]
100a3c134:     	blr	x8
100a3c138:     	ldr	x8, [x23]
100a3c13c:     	subs	x8, x8, #0x1
100a3c140:     	str	x8, [x23]
100a3c144:     	b.ne	0x100a3c0dc <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x2ac>
100a3c148:     	ldr	x8, [x23, #0x8]
100a3c14c:     	ldr	x8, [x8, #0x30]
100a3c150:     	mov	x0, x23
100a3c154:     	blr	x8
100a3c158:     	str	xzr, [x23, #0x88]
100a3c15c:     	ldr	x8, [x21]
100a3c160:     	subs	x8, x8, #0x1
100a3c164:     	str	x8, [x21]
100a3c168:     	b.ne	0x100a3c0f0 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x2c0>
100a3c16c:     	ldr	x8, [x21, #0x8]
100a3c170:     	ldr	x8, [x8, #0x30]
100a3c174:     	mov	x0, x21
100a3c178:     	blr	x8
100a3c17c:     	ldr	x8, [x20]
100a3c180:     	subs	x8, x8, #0x1
100a3c184:     	str	x8, [x20]
100a3c188:     	b.ne	0x100a3c100 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x2d0>
100a3c18c:     	ldr	x8, [x20, #0x8]
100a3c190:     	ldr	x8, [x8, #0x30]
100a3c194:     	mov	x0, x20
100a3c198:     	blr	x8
100a3c19c:     	ldr	x8, [x19]
100a3c1a0:     	subs	x8, x8, #0x1
100a3c1a4:     	str	x8, [x19]
100a3c1a8:     	b.ne	0x100a3c110 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x2e0>
100a3c1ac:     	ldr	x8, [x19, #0x8]
100a3c1b0:     	ldr	x8, [x8, #0x30]
100a3c1b4:     	mov	x0, x19
100a3c1b8:     	blr	x8
100a3c1bc:     	ldp	x0, x20, [x22, #0x60]
100a3c1c0:     	ldr	x19, [x22, #0x70]
100a3c1c4:     	ldr	q0, [sp, #0x20]
100a3c1c8:     	str	q0, [x22, #0x60]
100a3c1cc:     	str	x24, [x22, #0x70]
100a3c1d0:     	cbz	x0, 0x100a3c1f0 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x3c0>
100a3c1d4:     	ldr	x8, [x0]
100a3c1d8:     	subs	x8, x8, #0x1
100a3c1dc:     	str	x8, [x0]
100a3c1e0:     	b.ne	0x100a3c1f0 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x3c0>
100a3c1e4:     	ldr	x8, [x0, #0x8]
100a3c1e8:     	ldr	x8, [x8, #0x30]
100a3c1ec:     	blr	x8
100a3c1f0:     	cbz	x20, 0x100a3c214 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x3e4>
100a3c1f4:     	ldr	x8, [x20]
100a3c1f8:     	subs	x8, x8, #0x1
100a3c1fc:     	str	x8, [x20]
100a3c200:     	b.ne	0x100a3c214 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x3e4>
100a3c204:     	ldr	x8, [x20, #0x8]
100a3c208:     	ldr	x8, [x8, #0x30]
100a3c20c:     	mov	x0, x20
100a3c210:     	blr	x8
100a3c214:     	mov	x0, #0x0                ; =0
100a3c218:     	cbz	x19, 0x100a3c244 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x414>
100a3c21c:     	ldr	x8, [x19]
100a3c220:     	subs	x8, x8, #0x1
100a3c224:     	str	x8, [x19]
100a3c228:     	b.ne	0x100a3c244 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x414>
100a3c22c:     	ldr	x8, [x19, #0x8]
100a3c230:     	ldr	x8, [x8, #0x30]
100a3c234:     	mov	x20, x0
100a3c238:     	mov	x0, x19
100a3c23c:     	blr	x8
100a3c240:     	mov	x0, x20
100a3c244:     	ldp	x29, x30, [sp, #0x80]
100a3c248:     	ldp	x20, x19, [sp, #0x70]
100a3c24c:     	ldp	x22, x21, [sp, #0x60]
100a3c250:     	ldp	x24, x23, [sp, #0x50]
100a3c254:     	ldp	x26, x25, [sp, #0x40]
100a3c258:     	ldp	x28, x27, [sp, #0x30]
100a3c25c:     	add	sp, sp, #0x90
100a3c260:     	ret
100a3c264:     	ldr	x8, [x28]
100a3c268:     	add	x8, x8, #0x1
100a3c26c:     	str	x8, [x28]
100a3c270:     	mov	x24, x28
100a3c274:     	ldr	x8, [x25]
100a3c278:     	subs	x8, x8, #0x1
100a3c27c:     	str	x8, [x25]
100a3c280:     	b.ne	0x100a3bfa8 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x178>
100a3c284:     	ldr	x8, [x25, #0x8]
100a3c288:     	ldr	x8, [x8, #0x30]
100a3c28c:     	mov	x0, x25
100a3c290:     	blr	x8
100a3c294:     	b	0x100a3bfa8 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x178>
100a3c298:     	ldr	x8, [x24, #0x8]
100a3c29c:     	ldr	x8, [x8, #0x30]
100a3c2a0:     	mov	x0, x24
100a3c2a4:     	blr	x8
100a3c2a8:     	mov	w1, #0x11               ; =17
100a3c2ac:     	cbz	x25, 0x100a3bfd4 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x1a4>
100a3c2b0:     	str	w1, [x23, #0x28]
100a3c2b4:     	mov	x0, x22
100a3c2b8:     	mov	x1, x25
100a3c2bc:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a3c2c0:     	mov	x26, x0
100a3c2c4:     	ldr	x8, [x25]
100a3c2c8:     	subs	x8, x8, #0x1
100a3c2cc:     	str	x8, [x25]
100a3c2d0:     	b.eq	0x100a3c2dc <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x4ac>
100a3c2d4:     	cbnz	x26, 0x100a3c2f0 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x4c0>
100a3c2d8:     	b	0x100a3c460 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x630>
100a3c2dc:     	ldr	x8, [x25, #0x8]
100a3c2e0:     	ldr	x8, [x8, #0x30]
100a3c2e4:     	mov	x0, x25
100a3c2e8:     	blr	x8
100a3c2ec:     	cbz	x26, 0x100a3c460 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x630>
100a3c2f0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3c2f4:     	ldr	x1, [x8, #0x700]
100a3c2f8:     	mov	x0, x26
100a3c2fc:     	bl	0x102430d3c <_RICH_COMPARE_EQ_OBJECT_OBJECT_UNICODE>
100a3c300:     	mov	x24, x0
100a3c304:     	ldr	x8, [x26]
100a3c308:     	subs	x8, x8, #0x1
100a3c30c:     	str	x8, [x26]
100a3c310:     	b.ne	0x100a3c324 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x4f4>
100a3c314:     	ldr	x8, [x26, #0x8]
100a3c318:     	ldr	x8, [x8, #0x30]
100a3c31c:     	mov	x0, x26
100a3c320:     	blr	x8
100a3c324:     	cbz	x24, 0x100a3c460 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x630>
100a3c328:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3c32c:     	ldr	x2, [x8, #0x6e0]
100a3c330:     	mov	x0, x22
100a3c334:     	mov	x1, x21
100a3c338:     	mov	x3, x24
100a3c33c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a3c340:     	mov	x25, x0
100a3c344:     	ldr	x8, [x24]
100a3c348:     	subs	x8, x8, #0x1
100a3c34c:     	str	x8, [x24]
100a3c350:     	b.ne	0x100a3c364 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x534>
100a3c354:     	ldr	x8, [x24, #0x8]
100a3c358:     	ldr	x8, [x8, #0x30]
100a3c35c:     	mov	x0, x24
100a3c360:     	blr	x8
100a3c364:     	cbz	w25, 0x100a3c4d4 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x6a4>
100a3c368:     	mov	x0, x22
100a3c36c:     	mov	x1, #0x0                ; =0
100a3c370:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100a3c374:     	mov	x25, x0
100a3c378:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3c37c:     	ldr	x2, [x8, #0x6e8]
100a3c380:     	mov	x0, x22
100a3c384:     	mov	x1, x21
100a3c388:     	mov	x3, x25
100a3c38c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a3c390:     	mov	x24, x0
100a3c394:     	ldr	x8, [x25]
100a3c398:     	subs	x8, x8, #0x1
100a3c39c:     	str	x8, [x25]
100a3c3a0:     	b.ne	0x100a3c3b4 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x584>
100a3c3a4:     	ldr	x8, [x25, #0x8]
100a3c3a8:     	ldr	x8, [x8, #0x30]
100a3c3ac:     	mov	x0, x25
100a3c3b0:     	blr	x8
100a3c3b4:     	cbz	w24, 0x100a3c4f4 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x6c4>
100a3c3b8:     	ldr	x8, [x22, #0x38]
100a3c3bc:     	ldr	x9, [x8, #0x8]
100a3c3c0:     	ldp	x22, x9, [x9, #0x28]
100a3c3c4:     	str	x9, [x8, #0x8]
100a3c3c8:     	mov	w8, #-0x1               ; =-1
100a3c3cc:     	str	w8, [x22, #0x40]
100a3c3d0:     	ldr	x0, [x22, #0x10]
100a3c3d4:     	cbz	x0, 0x100a3c3ec <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x5bc>
100a3c3d8:     	str	xzr, [x22, #0x10]
100a3c3dc:     	ldr	x8, [x0]
100a3c3e0:     	subs	x8, x8, #0x1
100a3c3e4:     	str	x8, [x0]
100a3c3e8:     	b.eq	0x100a3c4b4 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x684>
100a3c3ec:     	ldr	x8, [x22]
100a3c3f0:     	subs	x8, x8, #0x1
100a3c3f4:     	str	x8, [x22]
100a3c3f8:     	b.ne	0x100a3c40c <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x5dc>
100a3c3fc:     	ldr	x8, [x22, #0x8]
100a3c400:     	ldr	x8, [x8, #0x30]
100a3c404:     	mov	x0, x22
100a3c408:     	blr	x8
100a3c40c:     	str	xzr, [x22, #0x88]
100a3c410:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3c414:     	ldr	x8, [x8, #0x388]
100a3c418:     	ldr	x9, [x8]
100a3c41c:     	add	x9, x9, #0x1
100a3c420:     	str	x9, [x8]
100a3c424:     	ldr	x8, [x21]
100a3c428:     	subs	x8, x8, #0x1
100a3c42c:     	str	x8, [x21]
100a3c430:     	b.eq	0x100a3c480 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x650>
100a3c434:     	ldr	x8, [x20]
100a3c438:     	subs	x8, x8, #0x1
100a3c43c:     	str	x8, [x20]
100a3c440:     	b.eq	0x100a3c4a0 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x670>
100a3c444:     	ldr	x8, [x19]
100a3c448:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3c44c:     	ldr	x0, [x0, #0x388]
100a3c450:     	subs	x8, x8, #0x1
100a3c454:     	str	x8, [x19]
100a3c458:     	b.ne	0x100a3c244 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x414>
100a3c45c:     	b	0x100a3c22c <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x3fc>
100a3c460:     	mov	w1, #0x11               ; =17
100a3c464:     	ldr	q0, [x22, #0x60]
100a3c468:     	str	q0, [sp, #0x20]
100a3c46c:     	ldr	x25, [x22, #0x70]
100a3c470:     	stp	xzr, xzr, [x22, #0x68]
100a3c474:     	str	xzr, [x22, #0x60]
100a3c478:     	cbnz	x25, 0x100a3bfec <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x1bc>
100a3c47c:     	b	0x100a3c040 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x210>
100a3c480:     	ldr	x8, [x21, #0x8]
100a3c484:     	ldr	x8, [x8, #0x30]
100a3c488:     	mov	x0, x21
100a3c48c:     	blr	x8
100a3c490:     	ldr	x8, [x20]
100a3c494:     	subs	x8, x8, #0x1
100a3c498:     	str	x8, [x20]
100a3c49c:     	b.ne	0x100a3c444 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x614>
100a3c4a0:     	ldr	x8, [x20, #0x8]
100a3c4a4:     	ldr	x8, [x8, #0x30]
100a3c4a8:     	mov	x0, x20
100a3c4ac:     	blr	x8
100a3c4b0:     	b	0x100a3c444 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x614>
100a3c4b4:     	ldr	x8, [x0, #0x8]
100a3c4b8:     	ldr	x8, [x8, #0x30]
100a3c4bc:     	blr	x8
100a3c4c0:     	ldr	x8, [x22]
100a3c4c4:     	subs	x8, x8, #0x1
100a3c4c8:     	str	x8, [x22]
100a3c4cc:     	b.ne	0x100a3c40c <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x5dc>
100a3c4d0:     	b	0x100a3c3fc <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x5cc>
100a3c4d4:     	mov	w1, #0x11               ; =17
100a3c4d8:     	ldr	q0, [x22, #0x60]
100a3c4dc:     	str	q0, [sp, #0x20]
100a3c4e0:     	ldr	x25, [x22, #0x70]
100a3c4e4:     	stp	xzr, xzr, [x22, #0x68]
100a3c4e8:     	str	xzr, [x22, #0x60]
100a3c4ec:     	cbnz	x25, 0x100a3bfec <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x1bc>
100a3c4f0:     	b	0x100a3c040 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x210>
100a3c4f4:     	mov	w1, #0x12               ; =18
100a3c4f8:     	ldr	q0, [x22, #0x60]
100a3c4fc:     	str	q0, [sp, #0x20]
100a3c500:     	ldr	x25, [x22, #0x70]
100a3c504:     	stp	xzr, xzr, [x22, #0x68]
100a3c508:     	str	xzr, [x22, #0x60]
100a3c50c:     	cbnz	x25, 0x100a3bfec <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x1bc>
100a3c510:     	b	0x100a3c040 <_impl_backend$services$custom_provider_video_contracts$$$function__2_handle_starttag+0x210>

0000000100a3c514 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data>:
100a3c514:     	sub	sp, sp, #0x70
100a3c518:     	stp	x26, x25, [sp, #0x20]
100a3c51c:     	stp	x24, x23, [sp, #0x30]
100a3c520:     	stp	x22, x21, [sp, #0x40]
100a3c524:     	stp	x20, x19, [sp, #0x50]
100a3c528:     	stp	x29, x30, [sp, #0x60]
100a3c52c:     	add	x29, sp, #0x60
100a3c530:     	mov	x21, x0
100a3c534:     	ldp	x20, x19, [x2]
100a3c538:     	adrp	x25, 0x10260f000 <__MergedGlobals.122+0x600>
100a3c53c:     	ldr	x22, [x25, #0x628]
100a3c540:     	cbz	x22, 0x100a3c580 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x6c>
100a3c544:     	ldr	x8, [x22]
100a3c548:     	cmp	x8, #0x2
100a3c54c:     	b.lt	0x100a3c55c <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x48>
100a3c550:     	sub	x8, x8, #0x1
100a3c554:     	str	x8, [x22]
100a3c558:     	b	0x100a3c580 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x6c>
100a3c55c:     	ldr	x9, [x22, #0x10]
100a3c560:     	cbz	x9, 0x100a3c5a8 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x94>
100a3c564:     	subs	x8, x8, #0x1
100a3c568:     	str	x8, [x22]
100a3c56c:     	b.ne	0x100a3c580 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x6c>
100a3c570:     	ldr	x8, [x22, #0x8]
100a3c574:     	ldr	x8, [x8, #0x30]
100a3c578:     	mov	x0, x22
100a3c57c:     	blr	x8
100a3c580:     	adrp	x23, 0x10260f000 <__MergedGlobals.122+0x600>
100a3c584:     	add	x23, x23, #0x5f0
100a3c588:     	ldr	x1, [x23]
100a3c58c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a3c590:     	ldr	x2, [x8, #0xc00]
100a3c594:     	mov	x0, x21
100a3c598:     	mov	w3, #0x10               ; =16
100a3c59c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a3c5a0:     	mov	x22, x0
100a3c5a4:     	str	x0, [x23, #0x38]
100a3c5a8:     	ldr	x9, [x21, #0x38]
100a3c5ac:     	add	x10, x22, #0x58
100a3c5b0:     	ldr	x8, [x9, #0x8]
100a3c5b4:     	str	x8, [x22, #0x88]
100a3c5b8:     	str	x10, [x9, #0x8]
100a3c5bc:     	cbz	x8, 0x100a3c608 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0xf4>
100a3c5c0:     	ldrb	w9, [x8, #0x45]
100a3c5c4:     	cmp	w9, #0x1
100a3c5c8:     	b.eq	0x100a3c5e8 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0xd4>
100a3c5cc:     	ldr	x9, [x8, #0x38]
100a3c5d0:     	ldr	x10, [x8, #0x20]
100a3c5d4:     	ldrsw	x11, [x10, #0xa8]
100a3c5d8:     	add	x10, x10, x11, lsl #1
100a3c5dc:     	add	x10, x10, #0xb8
100a3c5e0:     	cmp	x9, x10
100a3c5e4:     	b.lo	0x100a3c608 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0xf4>
100a3c5e8:     	ldr	x9, [x22, #0x80]
100a3c5ec:     	cbz	x9, 0x100a3c608 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0xf4>
100a3c5f0:     	ldr	x8, [x8, #0x28]
100a3c5f4:     	str	x8, [x9, #0x10]
100a3c5f8:     	cbz	x8, 0x100a3c608 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0xf4>
100a3c5fc:     	ldr	x9, [x8]
100a3c600:     	add	x9, x9, #0x1
100a3c604:     	str	x9, [x8]
100a3c608:     	str	wzr, [x22, #0x40]
100a3c60c:     	ldr	x8, [x22]
100a3c610:     	add	x8, x8, #0x1
100a3c614:     	str	x8, [x22]
100a3c618:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3c61c:     	ldr	x2, [x8, #0x6e0]
100a3c620:     	mov	x0, x21
100a3c624:     	mov	x1, x20
100a3c628:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3c62c:     	cbz	x0, 0x100a3c698 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x184>
100a3c630:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3c634:     	ldr	x8, [x8, #0x3a0]
100a3c638:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3c63c:     	ldr	x26, [x26, #0x388]
100a3c640:     	cmp	x0, x8
100a3c644:     	b.eq	0x100a3c74c <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x238>
100a3c648:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3c64c:     	ldr	x8, [x8, #0x380]
100a3c650:     	mov	w23, #0x1               ; =1
100a3c654:     	cmp	x0, x8
100a3c658:     	b.eq	0x100a3c750 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x23c>
100a3c65c:     	cmp	x0, x26
100a3c660:     	b.eq	0x100a3c750 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x23c>
100a3c664:     	ldr	x8, [x0, #0x8]
100a3c668:     	ldr	x9, [x8, #0x60]
100a3c66c:     	cbz	x9, 0x100a3c6b0 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x19c>
100a3c670:     	ldr	x9, [x9, #0x48]
100a3c674:     	cbz	x9, 0x100a3c6b0 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x19c>
100a3c678:     	mov	x24, x0
100a3c67c:     	blr	x9
100a3c680:     	sxtw	x8, w0
100a3c684:     	cmp	x8, #0x0
100a3c688:     	b.le	0x100a3c6fc <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x1e8>
100a3c68c:     	mov	w23, #0x0               ; =0
100a3c690:     	mov	x0, x24
100a3c694:     	b	0x100a3c750 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x23c>
100a3c698:     	ldr	q0, [x21, #0x60]
100a3c69c:     	str	q0, [sp, #0x10]
100a3c6a0:     	ldr	x24, [x21, #0x70]
100a3c6a4:     	str	xzr, [x21, #0x70]
100a3c6a8:     	mov	w1, #0x15               ; =21
100a3c6ac:     	b	0x100a3c8ec <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x3d8>
100a3c6b0:     	ldr	x9, [x8, #0x70]
100a3c6b4:     	cbz	x9, 0x100a3c6d8 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x1c4>
100a3c6b8:     	ldr	x9, [x9]
100a3c6bc:     	cbz	x9, 0x100a3c6d8 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x1c4>
100a3c6c0:     	mov	x24, x0
100a3c6c4:     	blr	x9
100a3c6c8:     	mov	x8, x0
100a3c6cc:     	cmp	x0, #0x0
100a3c6d0:     	b.gt	0x100a3c68c <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x178>
100a3c6d4:     	b	0x100a3c6fc <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x1e8>
100a3c6d8:     	ldr	x8, [x8, #0x68]
100a3c6dc:     	cbz	x8, 0x100a3c74c <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x238>
100a3c6e0:     	ldr	x8, [x8]
100a3c6e4:     	cbz	x8, 0x100a3c74c <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x238>
100a3c6e8:     	mov	x24, x0
100a3c6ec:     	blr	x8
100a3c6f0:     	mov	x8, x0
100a3c6f4:     	cmp	x0, #0x0
100a3c6f8:     	b.gt	0x100a3c68c <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x178>
100a3c6fc:     	mov	x0, x24
100a3c700:     	cbz	x8, 0x100a3c750 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x23c>
100a3c704:     	ldr	q0, [x21, #0x60]
100a3c708:     	str	q0, [sp, #0x10]
100a3c70c:     	ldr	x24, [x21, #0x70]
100a3c710:     	stp	xzr, xzr, [x21, #0x68]
100a3c714:     	str	xzr, [x21, #0x60]
100a3c718:     	ldr	x8, [x0]
100a3c71c:     	subs	x8, x8, #0x1
100a3c720:     	str	x8, [x0]
100a3c724:     	b.ne	0x100a3c734 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x220>
100a3c728:     	ldr	x8, [x0, #0x8]
100a3c72c:     	ldr	x8, [x8, #0x30]
100a3c730:     	blr	x8
100a3c734:     	mov	w1, #0x15               ; =21
100a3c738:     	cbnz	x24, 0x100a3c8f4 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x3e0>
100a3c73c:     	mov	x0, x22
100a3c740:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a3c744:     	mov	x23, x0
100a3c748:     	b	0x100a3c930 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x41c>
100a3c74c:     	mov	w23, #0x0               ; =0
100a3c750:     	ldr	x8, [x0]
100a3c754:     	subs	x8, x8, #0x1
100a3c758:     	str	x8, [x0]
100a3c75c:     	b.eq	0x100a3c768 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x254>
100a3c760:     	tbz	w23, #0x0, 0x100a3c778 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x264>
100a3c764:     	b	0x100a3c838 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x324>
100a3c768:     	ldr	x8, [x0, #0x8]
100a3c76c:     	ldr	x8, [x8, #0x30]
100a3c770:     	blr	x8
100a3c774:     	tbnz	w23, #0x0, 0x100a3c838 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x324>
100a3c778:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3c77c:     	ldr	x2, [x8, #0x6e8]
100a3c780:     	mov	x0, x21
100a3c784:     	mov	x1, x20
100a3c788:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3c78c:     	cbz	x0, 0x100a3c8d8 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x3c4>
100a3c790:     	mov	x24, x0
100a3c794:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3c798:     	ldr	x2, [x8, #0x708]
100a3c79c:     	mov	x0, x21
100a3c7a0:     	mov	x1, x24
100a3c7a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3c7a8:     	mov	x23, x0
100a3c7ac:     	ldr	x8, [x24]
100a3c7b0:     	subs	x8, x8, #0x1
100a3c7b4:     	str	x8, [x24]
100a3c7b8:     	b.eq	0x100a3c7c4 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x2b0>
100a3c7bc:     	cbnz	x23, 0x100a3c7d8 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x2c4>
100a3c7c0:     	b	0x100a3c8d8 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x3c4>
100a3c7c4:     	ldr	x8, [x24, #0x8]
100a3c7c8:     	ldr	x8, [x8, #0x30]
100a3c7cc:     	mov	x0, x24
100a3c7d0:     	blr	x8
100a3c7d4:     	cbz	x23, 0x100a3c8d8 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x3c4>
100a3c7d8:     	mov	w8, #0x16               ; =22
100a3c7dc:     	str	w8, [x22, #0x28]
100a3c7e0:     	mov	x0, x21
100a3c7e4:     	mov	x1, x23
100a3c7e8:     	mov	x2, x19
100a3c7ec:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a3c7f0:     	ldr	x8, [x23]
100a3c7f4:     	subs	x8, x8, #0x1
100a3c7f8:     	str	x8, [x23]
100a3c7fc:     	b.ne	0x100a3c818 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x304>
100a3c800:     	ldr	x8, [x23, #0x8]
100a3c804:     	ldr	x8, [x8, #0x30]
100a3c808:     	mov	x24, x0
100a3c80c:     	mov	x0, x23
100a3c810:     	blr	x8
100a3c814:     	mov	x0, x24
100a3c818:     	cbz	x0, 0x100a3c8d8 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x3c4>
100a3c81c:     	ldr	x8, [x0]
100a3c820:     	subs	x8, x8, #0x1
100a3c824:     	str	x8, [x0]
100a3c828:     	b.ne	0x100a3c838 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x324>
100a3c82c:     	ldr	x8, [x0, #0x8]
100a3c830:     	ldr	x8, [x8, #0x30]
100a3c834:     	blr	x8
100a3c838:     	ldr	x8, [x21, #0x38]
100a3c83c:     	ldr	x9, [x8, #0x8]
100a3c840:     	ldp	x21, x9, [x9, #0x28]
100a3c844:     	str	x9, [x8, #0x8]
100a3c848:     	mov	w8, #-0x1               ; =-1
100a3c84c:     	str	w8, [x21, #0x40]
100a3c850:     	ldr	x0, [x21, #0x10]
100a3c854:     	cbz	x0, 0x100a3c86c <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x358>
100a3c858:     	str	xzr, [x21, #0x10]
100a3c85c:     	ldr	x8, [x0]
100a3c860:     	subs	x8, x8, #0x1
100a3c864:     	str	x8, [x0]
100a3c868:     	b.eq	0x100a3cb08 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x5f4>
100a3c86c:     	ldr	x8, [x21]
100a3c870:     	subs	x8, x8, #0x1
100a3c874:     	str	x8, [x21]
100a3c878:     	b.ne	0x100a3c88c <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x378>
100a3c87c:     	ldr	x8, [x21, #0x8]
100a3c880:     	ldr	x8, [x8, #0x30]
100a3c884:     	mov	x0, x21
100a3c888:     	blr	x8
100a3c88c:     	str	xzr, [x21, #0x88]
100a3c890:     	ldr	x8, [x26]
100a3c894:     	add	x8, x8, #0x1
100a3c898:     	str	x8, [x26]
100a3c89c:     	ldr	x8, [x20]
100a3c8a0:     	subs	x8, x8, #0x1
100a3c8a4:     	str	x8, [x20]
100a3c8a8:     	b.ne	0x100a3c8bc <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x3a8>
100a3c8ac:     	ldr	x8, [x20, #0x8]
100a3c8b0:     	ldr	x8, [x8, #0x30]
100a3c8b4:     	mov	x0, x20
100a3c8b8:     	blr	x8
100a3c8bc:     	ldr	x8, [x19]
100a3c8c0:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3c8c4:     	ldr	x0, [x0, #0x388]
100a3c8c8:     	subs	x8, x8, #0x1
100a3c8cc:     	str	x8, [x19]
100a3c8d0:     	b.ne	0x100a3caec <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x5d8>
100a3c8d4:     	b	0x100a3cad4 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x5c0>
100a3c8d8:     	ldr	q0, [x21, #0x60]
100a3c8dc:     	str	q0, [sp, #0x10]
100a3c8e0:     	ldr	x24, [x21, #0x70]
100a3c8e4:     	str	xzr, [x21, #0x70]
100a3c8e8:     	mov	w1, #0x16               ; =22
100a3c8ec:     	stp	xzr, xzr, [x21, #0x60]
100a3c8f0:     	cbz	x24, 0x100a3c73c <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x228>
100a3c8f4:     	ldr	x8, [x24, #0x18]
100a3c8f8:     	cmp	x8, x22
100a3c8fc:     	b.eq	0x100a3c92c <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x418>
100a3c900:     	mov	x0, x22
100a3c904:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a3c908:     	mov	x23, x0
100a3c90c:     	str	x24, [x0, #0x10]
100a3c910:     	ldr	x8, [x24]
100a3c914:     	cbnz	x8, 0x100a3c930 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x41c>
100a3c918:     	ldr	x8, [x24, #0x8]
100a3c91c:     	ldr	x8, [x8, #0x30]
100a3c920:     	mov	x0, x24
100a3c924:     	blr	x8
100a3c928:     	b	0x100a3c930 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x41c>
100a3c92c:     	mov	x23, x24
100a3c930:     	stp	x20, x19, [sp]
100a3c934:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a3c938:     	add	x1, x1, #0x9e6
100a3c93c:     	mov	x0, x22
100a3c940:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a3c944:     	ldr	x0, [x25, #0x628]
100a3c948:     	cmp	x22, x0
100a3c94c:     	b.ne	0x100a3c970 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x45c>
100a3c950:     	ldr	x8, [x0]
100a3c954:     	subs	x8, x8, #0x1
100a3c958:     	str	x8, [x0]
100a3c95c:     	b.ne	0x100a3c96c <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x458>
100a3c960:     	ldr	x8, [x0, #0x8]
100a3c964:     	ldr	x8, [x8, #0x30]
100a3c968:     	blr	x8
100a3c96c:     	str	xzr, [x25, #0x628]
100a3c970:     	ldr	x8, [x21, #0x38]
100a3c974:     	ldr	x9, [x8, #0x8]
100a3c978:     	ldp	x22, x9, [x9, #0x28]
100a3c97c:     	str	x9, [x8, #0x8]
100a3c980:     	mov	w8, #-0x1               ; =-1
100a3c984:     	str	w8, [x22, #0x40]
100a3c988:     	ldr	x0, [x22, #0x10]
100a3c98c:     	cbz	x0, 0x100a3c9a4 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x490>
100a3c990:     	str	xzr, [x22, #0x10]
100a3c994:     	ldr	x8, [x0]
100a3c998:     	subs	x8, x8, #0x1
100a3c99c:     	str	x8, [x0]
100a3c9a0:     	b.eq	0x100a3c9f4 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x4e0>
100a3c9a4:     	ldr	x8, [x22]
100a3c9a8:     	subs	x8, x8, #0x1
100a3c9ac:     	str	x8, [x22]
100a3c9b0:     	b.eq	0x100a3ca10 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x4fc>
100a3c9b4:     	str	xzr, [x22, #0x88]
100a3c9b8:     	ldr	x8, [x20]
100a3c9bc:     	subs	x8, x8, #0x1
100a3c9c0:     	str	x8, [x20]
100a3c9c4:     	b.eq	0x100a3ca34 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x520>
100a3c9c8:     	ldr	x8, [x19]
100a3c9cc:     	subs	x8, x8, #0x1
100a3c9d0:     	str	x8, [x19]
100a3c9d4:     	b.eq	0x100a3ca54 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x540>
100a3c9d8:     	ldp	x0, x20, [x21, #0x60]
100a3c9dc:     	ldr	x19, [x21, #0x70]
100a3c9e0:     	ldr	q0, [sp, #0x10]
100a3c9e4:     	str	q0, [x21, #0x60]
100a3c9e8:     	str	x23, [x21, #0x70]
100a3c9ec:     	cbnz	x0, 0x100a3ca7c <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x568>
100a3c9f0:     	b	0x100a3ca98 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x584>
100a3c9f4:     	ldr	x8, [x0, #0x8]
100a3c9f8:     	ldr	x8, [x8, #0x30]
100a3c9fc:     	blr	x8
100a3ca00:     	ldr	x8, [x22]
100a3ca04:     	subs	x8, x8, #0x1
100a3ca08:     	str	x8, [x22]
100a3ca0c:     	b.ne	0x100a3c9b4 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x4a0>
100a3ca10:     	ldr	x8, [x22, #0x8]
100a3ca14:     	ldr	x8, [x8, #0x30]
100a3ca18:     	mov	x0, x22
100a3ca1c:     	blr	x8
100a3ca20:     	str	xzr, [x22, #0x88]
100a3ca24:     	ldr	x8, [x20]
100a3ca28:     	subs	x8, x8, #0x1
100a3ca2c:     	str	x8, [x20]
100a3ca30:     	b.ne	0x100a3c9c8 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x4b4>
100a3ca34:     	ldr	x8, [x20, #0x8]
100a3ca38:     	ldr	x8, [x8, #0x30]
100a3ca3c:     	mov	x0, x20
100a3ca40:     	blr	x8
100a3ca44:     	ldr	x8, [x19]
100a3ca48:     	subs	x8, x8, #0x1
100a3ca4c:     	str	x8, [x19]
100a3ca50:     	b.ne	0x100a3c9d8 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x4c4>
100a3ca54:     	ldr	x8, [x19, #0x8]
100a3ca58:     	ldr	x8, [x8, #0x30]
100a3ca5c:     	mov	x0, x19
100a3ca60:     	blr	x8
100a3ca64:     	ldp	x0, x20, [x21, #0x60]
100a3ca68:     	ldr	x19, [x21, #0x70]
100a3ca6c:     	ldr	q0, [sp, #0x10]
100a3ca70:     	str	q0, [x21, #0x60]
100a3ca74:     	str	x23, [x21, #0x70]
100a3ca78:     	cbz	x0, 0x100a3ca98 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x584>
100a3ca7c:     	ldr	x8, [x0]
100a3ca80:     	subs	x8, x8, #0x1
100a3ca84:     	str	x8, [x0]
100a3ca88:     	b.ne	0x100a3ca98 <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x584>
100a3ca8c:     	ldr	x8, [x0, #0x8]
100a3ca90:     	ldr	x8, [x8, #0x30]
100a3ca94:     	blr	x8
100a3ca98:     	cbz	x20, 0x100a3cabc <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x5a8>
100a3ca9c:     	ldr	x8, [x20]
100a3caa0:     	subs	x8, x8, #0x1
100a3caa4:     	str	x8, [x20]
100a3caa8:     	b.ne	0x100a3cabc <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x5a8>
100a3caac:     	ldr	x8, [x20, #0x8]
100a3cab0:     	ldr	x8, [x8, #0x30]
100a3cab4:     	mov	x0, x20
100a3cab8:     	blr	x8
100a3cabc:     	mov	x0, #0x0                ; =0
100a3cac0:     	cbz	x19, 0x100a3caec <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x5d8>
100a3cac4:     	ldr	x8, [x19]
100a3cac8:     	subs	x8, x8, #0x1
100a3cacc:     	str	x8, [x19]
100a3cad0:     	b.ne	0x100a3caec <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x5d8>
100a3cad4:     	ldr	x8, [x19, #0x8]
100a3cad8:     	ldr	x8, [x8, #0x30]
100a3cadc:     	mov	x20, x0
100a3cae0:     	mov	x0, x19
100a3cae4:     	blr	x8
100a3cae8:     	mov	x0, x20
100a3caec:     	ldp	x29, x30, [sp, #0x60]
100a3caf0:     	ldp	x20, x19, [sp, #0x50]
100a3caf4:     	ldp	x22, x21, [sp, #0x40]
100a3caf8:     	ldp	x24, x23, [sp, #0x30]
100a3cafc:     	ldp	x26, x25, [sp, #0x20]
100a3cb00:     	add	sp, sp, #0x70
100a3cb04:     	ret
100a3cb08:     	ldr	x8, [x0, #0x8]
100a3cb0c:     	ldr	x8, [x8, #0x30]
100a3cb10:     	blr	x8
100a3cb14:     	ldr	x8, [x21]
100a3cb18:     	subs	x8, x8, #0x1
100a3cb1c:     	str	x8, [x21]
100a3cb20:     	b.ne	0x100a3c88c <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x378>
100a3cb24:     	b	0x100a3c87c <_impl_backend$services$custom_provider_video_contracts$$$function__3_handle_data+0x368>

0000000100a3cb28 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag>:
100a3cb28:     	sub	sp, sp, #0xd0
100a3cb2c:     	stp	x28, x27, [sp, #0x70]
100a3cb30:     	stp	x26, x25, [sp, #0x80]
100a3cb34:     	stp	x24, x23, [sp, #0x90]
100a3cb38:     	stp	x22, x21, [sp, #0xa0]
100a3cb3c:     	stp	x20, x19, [sp, #0xb0]
100a3cb40:     	stp	x29, x30, [sp, #0xc0]
100a3cb44:     	add	x29, sp, #0xc0
100a3cb48:     	mov	x21, x0
100a3cb4c:     	ldp	x20, x19, [x2]
100a3cb50:     	stp	xzr, xzr, [sp, #0x50]
100a3cb54:     	str	xzr, [sp, #0x60]
100a3cb58:     	adrp	x27, 0x10260f000 <__MergedGlobals.122+0x600>
100a3cb5c:     	ldr	x22, [x27, #0x630]
100a3cb60:     	cbz	x22, 0x100a3cba0 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x78>
100a3cb64:     	ldr	x8, [x22]
100a3cb68:     	cmp	x8, #0x2
100a3cb6c:     	b.lt	0x100a3cb7c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x54>
100a3cb70:     	sub	x8, x8, #0x1
100a3cb74:     	str	x8, [x22]
100a3cb78:     	b	0x100a3cba0 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x78>
100a3cb7c:     	ldr	x9, [x22, #0x10]
100a3cb80:     	cbz	x9, 0x100a3cbc8 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0xa0>
100a3cb84:     	subs	x8, x8, #0x1
100a3cb88:     	str	x8, [x22]
100a3cb8c:     	b.ne	0x100a3cba0 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x78>
100a3cb90:     	ldr	x8, [x22, #0x8]
100a3cb94:     	ldr	x8, [x8, #0x30]
100a3cb98:     	mov	x0, x22
100a3cb9c:     	blr	x8
100a3cba0:     	adrp	x23, 0x10260f000 <__MergedGlobals.122+0x600>
100a3cba4:     	add	x23, x23, #0x5f8
100a3cba8:     	ldr	x1, [x23]
100a3cbac:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a3cbb0:     	ldr	x2, [x8, #0xc00]
100a3cbb4:     	mov	x0, x21
100a3cbb8:     	mov	w3, #0x10               ; =16
100a3cbbc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a3cbc0:     	mov	x22, x0
100a3cbc4:     	str	x0, [x23, #0x38]
100a3cbc8:     	ldr	x9, [x21, #0x38]
100a3cbcc:     	add	x10, x22, #0x58
100a3cbd0:     	ldr	x8, [x9, #0x8]
100a3cbd4:     	str	x8, [x22, #0x88]
100a3cbd8:     	str	x10, [x9, #0x8]
100a3cbdc:     	cbz	x8, 0x100a3cc28 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x100>
100a3cbe0:     	ldrb	w9, [x8, #0x45]
100a3cbe4:     	cmp	w9, #0x1
100a3cbe8:     	b.eq	0x100a3cc08 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0xe0>
100a3cbec:     	ldr	x9, [x8, #0x38]
100a3cbf0:     	ldr	x10, [x8, #0x20]
100a3cbf4:     	ldrsw	x11, [x10, #0xa8]
100a3cbf8:     	add	x10, x10, x11, lsl #1
100a3cbfc:     	add	x10, x10, #0xb8
100a3cc00:     	cmp	x9, x10
100a3cc04:     	b.lo	0x100a3cc28 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x100>
100a3cc08:     	ldr	x9, [x22, #0x80]
100a3cc0c:     	cbz	x9, 0x100a3cc28 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x100>
100a3cc10:     	ldr	x8, [x8, #0x28]
100a3cc14:     	str	x8, [x9, #0x10]
100a3cc18:     	cbz	x8, 0x100a3cc28 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x100>
100a3cc1c:     	ldr	x9, [x8]
100a3cc20:     	add	x9, x9, #0x1
100a3cc24:     	str	x9, [x8]
100a3cc28:     	str	wzr, [x22, #0x40]
100a3cc2c:     	ldr	x8, [x22]
100a3cc30:     	add	x8, x8, #0x1
100a3cc34:     	str	x8, [x22]
100a3cc38:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3cc3c:     	ldr	x1, [x8, #0x6f8]
100a3cc40:     	mov	x0, x19
100a3cc44:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100a3cc48:     	cmp	w0, #0x1
100a3cc4c:     	b.eq	0x100a3cd00 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x1d8>
100a3cc50:     	cmn	w0, #0x1
100a3cc54:     	b.eq	0x100a3cd70 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x248>
100a3cc58:     	ldr	x8, [x21, #0x38]
100a3cc5c:     	ldr	x9, [x8, #0x8]
100a3cc60:     	ldp	x21, x9, [x9, #0x28]
100a3cc64:     	str	x9, [x8, #0x8]
100a3cc68:     	mov	w8, #-0x1               ; =-1
100a3cc6c:     	str	w8, [x21, #0x40]
100a3cc70:     	ldr	x0, [x21, #0x10]
100a3cc74:     	cbz	x0, 0x100a3cc8c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x164>
100a3cc78:     	str	xzr, [x21, #0x10]
100a3cc7c:     	ldr	x8, [x0]
100a3cc80:     	subs	x8, x8, #0x1
100a3cc84:     	str	x8, [x0]
100a3cc88:     	b.eq	0x100a3cfc4 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x49c>
100a3cc8c:     	ldr	x8, [x21]
100a3cc90:     	subs	x8, x8, #0x1
100a3cc94:     	str	x8, [x21]
100a3cc98:     	b.ne	0x100a3ccac <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x184>
100a3cc9c:     	ldr	x8, [x21, #0x8]
100a3cca0:     	ldr	x8, [x8, #0x30]
100a3cca4:     	mov	x0, x21
100a3cca8:     	blr	x8
100a3ccac:     	str	xzr, [x21, #0x88]
100a3ccb0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3ccb4:     	ldr	x8, [x8, #0x388]
100a3ccb8:     	ldr	x9, [x8]
100a3ccbc:     	add	x9, x9, #0x1
100a3ccc0:     	str	x9, [x8]
100a3ccc4:     	ldr	x8, [x20]
100a3ccc8:     	subs	x8, x8, #0x1
100a3cccc:     	str	x8, [x20]
100a3ccd0:     	b.ne	0x100a3cce4 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x1bc>
100a3ccd4:     	ldr	x8, [x20, #0x8]
100a3ccd8:     	ldr	x8, [x8, #0x30]
100a3ccdc:     	mov	x0, x20
100a3cce0:     	blr	x8
100a3cce4:     	ldr	x8, [x19]
100a3cce8:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3ccec:     	ldr	x0, [x0, #0x388]
100a3ccf0:     	subs	x8, x8, #0x1
100a3ccf4:     	str	x8, [x19]
100a3ccf8:     	b.ne	0x100a3cf30 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x408>
100a3ccfc:     	b	0x100a3cf18 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x3f0>
100a3cd00:     	adrp	x23, 0x10260f000 <__MergedGlobals.122+0x600>
100a3cd04:     	ldr	x2, [x23, #0x6e0]
100a3cd08:     	mov	x0, x21
100a3cd0c:     	mov	x1, x20
100a3cd10:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3cd14:     	cbz	x0, 0x100a3cd70 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x248>
100a3cd18:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3cd1c:     	ldr	x8, [x8, #0x3a0]
100a3cd20:     	cmp	x0, x8
100a3cd24:     	b.eq	0x100a3d050 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x528>
100a3cd28:     	mov	w24, #0x0               ; =0
100a3cd2c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3cd30:     	ldr	x8, [x8, #0x380]
100a3cd34:     	cmp	x0, x8
100a3cd38:     	b.eq	0x100a3d054 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x52c>
100a3cd3c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3cd40:     	ldr	x8, [x8, #0x388]
100a3cd44:     	cmp	x0, x8
100a3cd48:     	b.eq	0x100a3d054 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x52c>
100a3cd4c:     	ldr	x8, [x0, #0x8]
100a3cd50:     	ldr	x9, [x8, #0x60]
100a3cd54:     	cbz	x9, 0x100a3cfe4 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x4bc>
100a3cd58:     	ldr	x9, [x9, #0x48]
100a3cd5c:     	cbz	x9, 0x100a3cfe4 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x4bc>
100a3cd60:     	mov	x25, x0
100a3cd64:     	blr	x9
100a3cd68:     	sxtw	x8, w0
100a3cd6c:     	b	0x100a3d01c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x4f4>
100a3cd70:     	ldr	q0, [x21, #0x60]
100a3cd74:     	str	q0, [sp, #0x50]
100a3cd78:     	ldr	x23, [x21, #0x70]
100a3cd7c:     	str	x23, [sp, #0x60]
100a3cd80:     	stp	xzr, xzr, [x21, #0x68]
100a3cd84:     	str	xzr, [x21, #0x60]
100a3cd88:     	mov	w1, #0x19               ; =25
100a3cd8c:     	cbz	x23, 0x100a3cdc0 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x298>
100a3cd90:     	ldr	x8, [x23, #0x18]
100a3cd94:     	cmp	x8, x22
100a3cd98:     	b.eq	0x100a3cdfc <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x2d4>
100a3cd9c:     	mov	x0, x22
100a3cda0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a3cda4:     	str	x23, [x0, #0x10]
100a3cda8:     	ldr	x8, [x23]
100a3cdac:     	add	x8, x8, #0x1
100a3cdb0:     	str	x8, [x23]
100a3cdb4:     	ldr	x8, [sp, #0x60]
100a3cdb8:     	cbnz	x8, 0x100a3cdd0 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x2a8>
100a3cdbc:     	b	0x100a3cdf8 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x2d0>
100a3cdc0:     	mov	x0, x22
100a3cdc4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a3cdc8:     	ldr	x8, [sp, #0x60]
100a3cdcc:     	cbz	x8, 0x100a3cdf8 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x2d0>
100a3cdd0:     	ldr	x9, [x8]
100a3cdd4:     	subs	x9, x9, #0x1
100a3cdd8:     	str	x9, [x8]
100a3cddc:     	b.ne	0x100a3cdf8 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x2d0>
100a3cde0:     	ldr	x9, [x8, #0x8]
100a3cde4:     	ldr	x9, [x9, #0x30]
100a3cde8:     	mov	x23, x0
100a3cdec:     	mov	x0, x8
100a3cdf0:     	blr	x9
100a3cdf4:     	mov	x0, x23
100a3cdf8:     	str	x0, [sp, #0x60]
100a3cdfc:     	stp	x20, x19, [sp]
100a3ce00:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a3ce04:     	add	x1, x1, #0x9e6
100a3ce08:     	mov	x0, x22
100a3ce0c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a3ce10:     	ldr	x0, [x27, #0x630]
100a3ce14:     	cmp	x22, x0
100a3ce18:     	b.ne	0x100a3ce3c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x314>
100a3ce1c:     	ldr	x8, [x0]
100a3ce20:     	subs	x8, x8, #0x1
100a3ce24:     	str	x8, [x0]
100a3ce28:     	b.ne	0x100a3ce38 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x310>
100a3ce2c:     	ldr	x8, [x0, #0x8]
100a3ce30:     	ldr	x8, [x8, #0x30]
100a3ce34:     	blr	x8
100a3ce38:     	str	xzr, [x27, #0x630]
100a3ce3c:     	ldr	x8, [x21, #0x38]
100a3ce40:     	ldr	x9, [x8, #0x8]
100a3ce44:     	ldp	x22, x9, [x9, #0x28]
100a3ce48:     	str	x9, [x8, #0x8]
100a3ce4c:     	mov	w8, #-0x1               ; =-1
100a3ce50:     	str	w8, [x22, #0x40]
100a3ce54:     	ldr	x0, [x22, #0x10]
100a3ce58:     	cbz	x0, 0x100a3ce70 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x348>
100a3ce5c:     	str	xzr, [x22, #0x10]
100a3ce60:     	ldr	x8, [x0]
100a3ce64:     	subs	x8, x8, #0x1
100a3ce68:     	str	x8, [x0]
100a3ce6c:     	b.eq	0x100a3cf50 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x428>
100a3ce70:     	ldr	x8, [x22]
100a3ce74:     	subs	x8, x8, #0x1
100a3ce78:     	str	x8, [x22]
100a3ce7c:     	b.eq	0x100a3cf6c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x444>
100a3ce80:     	str	xzr, [x22, #0x88]
100a3ce84:     	ldr	x8, [x20]
100a3ce88:     	subs	x8, x8, #0x1
100a3ce8c:     	str	x8, [x20]
100a3ce90:     	b.eq	0x100a3cf90 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x468>
100a3ce94:     	ldr	x8, [x19]
100a3ce98:     	subs	x8, x8, #0x1
100a3ce9c:     	str	x8, [x19]
100a3cea0:     	b.eq	0x100a3cfb0 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x488>
100a3cea4:     	ldr	x8, [sp, #0x60]
100a3cea8:     	ldp	x0, x20, [x21, #0x60]
100a3ceac:     	ldr	x19, [x21, #0x70]
100a3ceb0:     	ldr	q0, [sp, #0x50]
100a3ceb4:     	str	q0, [x21, #0x60]
100a3ceb8:     	str	x8, [x21, #0x70]
100a3cebc:     	cbz	x0, 0x100a3cedc <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x3b4>
100a3cec0:     	ldr	x8, [x0]
100a3cec4:     	subs	x8, x8, #0x1
100a3cec8:     	str	x8, [x0]
100a3cecc:     	b.ne	0x100a3cedc <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x3b4>
100a3ced0:     	ldr	x8, [x0, #0x8]
100a3ced4:     	ldr	x8, [x8, #0x30]
100a3ced8:     	blr	x8
100a3cedc:     	cbz	x20, 0x100a3cf00 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x3d8>
100a3cee0:     	ldr	x8, [x20]
100a3cee4:     	subs	x8, x8, #0x1
100a3cee8:     	str	x8, [x20]
100a3ceec:     	b.ne	0x100a3cf00 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x3d8>
100a3cef0:     	ldr	x8, [x20, #0x8]
100a3cef4:     	ldr	x8, [x8, #0x30]
100a3cef8:     	mov	x0, x20
100a3cefc:     	blr	x8
100a3cf00:     	mov	x0, #0x0                ; =0
100a3cf04:     	cbz	x19, 0x100a3cf30 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x408>
100a3cf08:     	ldr	x8, [x19]
100a3cf0c:     	subs	x8, x8, #0x1
100a3cf10:     	str	x8, [x19]
100a3cf14:     	b.ne	0x100a3cf30 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x408>
100a3cf18:     	ldr	x8, [x19, #0x8]
100a3cf1c:     	ldr	x8, [x8, #0x30]
100a3cf20:     	mov	x20, x0
100a3cf24:     	mov	x0, x19
100a3cf28:     	blr	x8
100a3cf2c:     	mov	x0, x20
100a3cf30:     	ldp	x29, x30, [sp, #0xc0]
100a3cf34:     	ldp	x20, x19, [sp, #0xb0]
100a3cf38:     	ldp	x22, x21, [sp, #0xa0]
100a3cf3c:     	ldp	x24, x23, [sp, #0x90]
100a3cf40:     	ldp	x26, x25, [sp, #0x80]
100a3cf44:     	ldp	x28, x27, [sp, #0x70]
100a3cf48:     	add	sp, sp, #0xd0
100a3cf4c:     	ret
100a3cf50:     	ldr	x8, [x0, #0x8]
100a3cf54:     	ldr	x8, [x8, #0x30]
100a3cf58:     	blr	x8
100a3cf5c:     	ldr	x8, [x22]
100a3cf60:     	subs	x8, x8, #0x1
100a3cf64:     	str	x8, [x22]
100a3cf68:     	b.ne	0x100a3ce80 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x358>
100a3cf6c:     	ldr	x8, [x22, #0x8]
100a3cf70:     	ldr	x8, [x8, #0x30]
100a3cf74:     	mov	x0, x22
100a3cf78:     	blr	x8
100a3cf7c:     	str	xzr, [x22, #0x88]
100a3cf80:     	ldr	x8, [x20]
100a3cf84:     	subs	x8, x8, #0x1
100a3cf88:     	str	x8, [x20]
100a3cf8c:     	b.ne	0x100a3ce94 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x36c>
100a3cf90:     	ldr	x8, [x20, #0x8]
100a3cf94:     	ldr	x8, [x8, #0x30]
100a3cf98:     	mov	x0, x20
100a3cf9c:     	blr	x8
100a3cfa0:     	ldr	x8, [x19]
100a3cfa4:     	subs	x8, x8, #0x1
100a3cfa8:     	str	x8, [x19]
100a3cfac:     	b.ne	0x100a3cea4 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x37c>
100a3cfb0:     	ldr	x8, [x19, #0x8]
100a3cfb4:     	ldr	x8, [x8, #0x30]
100a3cfb8:     	mov	x0, x19
100a3cfbc:     	blr	x8
100a3cfc0:     	b	0x100a3cea4 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x37c>
100a3cfc4:     	ldr	x8, [x0, #0x8]
100a3cfc8:     	ldr	x8, [x8, #0x30]
100a3cfcc:     	blr	x8
100a3cfd0:     	ldr	x8, [x21]
100a3cfd4:     	subs	x8, x8, #0x1
100a3cfd8:     	str	x8, [x21]
100a3cfdc:     	b.ne	0x100a3ccac <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x184>
100a3cfe0:     	b	0x100a3cc9c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x174>
100a3cfe4:     	ldr	x9, [x8, #0x70]
100a3cfe8:     	cbz	x9, 0x100a3d000 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x4d8>
100a3cfec:     	ldr	x9, [x9]
100a3cff0:     	cbz	x9, 0x100a3d000 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x4d8>
100a3cff4:     	mov	x25, x0
100a3cff8:     	blr	x9
100a3cffc:     	b	0x100a3d018 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x4f0>
100a3d000:     	ldr	x8, [x8, #0x68]
100a3d004:     	cbz	x8, 0x100a3d050 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x528>
100a3d008:     	ldr	x8, [x8]
100a3d00c:     	cbz	x8, 0x100a3d050 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x528>
100a3d010:     	mov	x25, x0
100a3d014:     	blr	x8
100a3d018:     	mov	x8, x0
100a3d01c:     	cmp	x8, #0x0
100a3d020:     	b.le	0x100a3d148 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x620>
100a3d024:     	mov	w24, #0x1               ; =1
100a3d028:     	mov	x0, x25
100a3d02c:     	ldr	x8, [x25]
100a3d030:     	subs	x8, x8, #0x1
100a3d034:     	str	x8, [x25]
100a3d038:     	b.ne	0x100a3d064 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x53c>
100a3d03c:     	ldr	x8, [x0, #0x8]
100a3d040:     	ldr	x8, [x8, #0x30]
100a3d044:     	blr	x8
100a3d048:     	tbz	w24, #0x0, 0x100a3cc58 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x130>
100a3d04c:     	b	0x100a3d068 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x540>
100a3d050:     	mov	w24, #0x1               ; =1
100a3d054:     	ldr	x8, [x0]
100a3d058:     	subs	x8, x8, #0x1
100a3d05c:     	str	x8, [x0]
100a3d060:     	b.eq	0x100a3d03c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x514>
100a3d064:     	cbz	w24, 0x100a3cc58 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x130>
100a3d068:     	ldr	x2, [x23, #0x6e0]
100a3d06c:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3d070:     	ldr	x3, [x3, #0x380]
100a3d074:     	mov	x0, x21
100a3d078:     	mov	x1, x20
100a3d07c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a3d080:     	tbz	w0, #0x0, 0x100a3d128 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x600>
100a3d084:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3d088:     	ldr	x2, [x8, #0x6f0]
100a3d08c:     	mov	x0, x21
100a3d090:     	mov	x1, x20
100a3d094:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3d098:     	cbz	x0, 0x100a3d3f8 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x8d0>
100a3d09c:     	mov	x24, x0
100a3d0a0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3d0a4:     	ldr	x2, [x8, #0x708]
100a3d0a8:     	mov	x0, x21
100a3d0ac:     	mov	x1, x24
100a3d0b0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3d0b4:     	mov	x23, x0
100a3d0b8:     	ldr	x8, [x24]
100a3d0bc:     	subs	x8, x8, #0x1
100a3d0c0:     	str	x8, [x24]
100a3d0c4:     	b.ne	0x100a3d0d8 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x5b0>
100a3d0c8:     	ldr	x8, [x24, #0x8]
100a3d0cc:     	ldr	x8, [x8, #0x30]
100a3d0d0:     	mov	x0, x24
100a3d0d4:     	blr	x8
100a3d0d8:     	cbz	x23, 0x100a3d3f8 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x8d0>
100a3d0dc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a3d0e0:     	ldr	x0, [x8, #0xc08]
100a3d0e4:     	ldr	x24, [x0, #0x20]
100a3d0e8:     	ldrb	w8, [x24, #0xa]
100a3d0ec:     	cbz	w8, 0x100a3d578 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0xa50>
100a3d0f0:     	ldr	w8, [x24, #0xc]
100a3d0f4:     	cbnz	w8, 0x100a3d10c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x5e4>
100a3d0f8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a3d0fc:     	ldr	w8, [x9, #0xc78]
100a3d100:     	add	w10, w8, #0x1
100a3d104:     	str	w10, [x9, #0xc78]
100a3d108:     	str	w8, [x24, #0xc]
100a3d10c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a3d110:     	ldr	w10, [x9, #0xc74]
100a3d114:     	cmp	w8, w10
100a3d118:     	b.ne	0x100a3d188 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x660>
100a3d11c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3d120:     	ldr	x0, [x8, #0x638]
100a3d124:     	b	0x100a3d1a8 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x680>
100a3d128:     	ldr	q0, [x21, #0x60]
100a3d12c:     	str	q0, [sp, #0x50]
100a3d130:     	ldr	x23, [x21, #0x70]
100a3d134:     	str	x23, [sp, #0x60]
100a3d138:     	stp	xzr, xzr, [x21, #0x68]
100a3d13c:     	str	xzr, [x21, #0x60]
100a3d140:     	mov	w1, #0x1a               ; =26
100a3d144:     	b	0x100a3cd8c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x264>
100a3d148:     	mov	x0, x25
100a3d14c:     	cbz	x8, 0x100a3d33c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x814>
100a3d150:     	ldr	q0, [x21, #0x60]
100a3d154:     	str	q0, [sp, #0x50]
100a3d158:     	ldr	x23, [x21, #0x70]
100a3d15c:     	str	x23, [sp, #0x60]
100a3d160:     	stp	xzr, xzr, [x21, #0x68]
100a3d164:     	str	xzr, [x21, #0x60]
100a3d168:     	ldr	x8, [x0]
100a3d16c:     	subs	x8, x8, #0x1
100a3d170:     	str	x8, [x0]
100a3d174:     	b.ne	0x100a3cd88 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x260>
100a3d178:     	ldr	x8, [x0, #0x8]
100a3d17c:     	ldr	x8, [x8, #0x30]
100a3d180:     	blr	x8
100a3d184:     	b	0x100a3cd88 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x260>
100a3d188:     	str	w8, [x9, #0xc74]
100a3d18c:     	adrp	x25, 0x10260f000 <__MergedGlobals.122+0x600>
100a3d190:     	add	x25, x25, #0x638
100a3d194:     	ldr	x1, [x25, #0xd8]
100a3d198:     	ldr	x2, [x1, #0x18]
100a3d19c:     	mov	x0, x24
100a3d1a0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a3d1a4:     	str	x0, [x25]
100a3d1a8:     	tbnz	x0, #0x3f, 0x100a3d5b8 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0xa90>
100a3d1ac:     	ldrb	w8, [x24, #0x9]
100a3d1b0:     	mov	w9, #0x1                ; =1
100a3d1b4:     	lsl	x8, x9, x8
100a3d1b8:     	add	x8, x24, x8
100a3d1bc:     	add	x25, x8, #0x20
100a3d1c0:     	add	x8, x25, x0, lsl #4
100a3d1c4:     	ldr	x1, [x8, #0x8]
100a3d1c8:     	cbz	x1, 0x100a3d58c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0xa64>
100a3d1cc:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3d1d0:     	ldr	x2, [x8, #0x718]
100a3d1d4:     	mov	x0, x21
100a3d1d8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3d1dc:     	cbz	x0, 0x100a3d388 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x860>
100a3d1e0:     	mov	x24, x0
100a3d1e4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a3d1e8:     	add	x8, x8, #0xf78
100a3d1ec:     	ldr	x26, [x8, #0x48]
100a3d1f0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3d1f4:     	ldr	x2, [x8, #0x6e8]
100a3d1f8:     	mov	x0, x21
100a3d1fc:     	mov	x1, x20
100a3d200:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3d204:     	cbz	x0, 0x100a3d2e4 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x7bc>
100a3d208:     	mov	x25, x0
100a3d20c:     	mov	x0, x21
100a3d210:     	mov	x1, x26
100a3d214:     	mov	x2, x25
100a3d218:     	bl	0x10241624c <_UNICODE_JOIN>
100a3d21c:     	mov	x26, x0
100a3d220:     	ldr	x8, [x25]
100a3d224:     	subs	x8, x8, #0x1
100a3d228:     	str	x8, [x25]
100a3d22c:     	b.ne	0x100a3d240 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x718>
100a3d230:     	ldr	x8, [x25, #0x8]
100a3d234:     	ldr	x8, [x8, #0x30]
100a3d238:     	mov	x0, x25
100a3d23c:     	blr	x8
100a3d240:     	cbz	x26, 0x100a3d2e4 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x7bc>
100a3d244:     	mov	w8, #0x1c               ; =28
100a3d248:     	str	w8, [x22, #0x28]
100a3d24c:     	mov	x0, x21
100a3d250:     	mov	x1, x24
100a3d254:     	mov	x2, x26
100a3d258:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a3d25c:     	mov	x25, x0
100a3d260:     	ldr	x8, [x24]
100a3d264:     	subs	x8, x8, #0x1
100a3d268:     	str	x8, [x24]
100a3d26c:     	b.eq	0x100a3d354 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x82c>
100a3d270:     	ldr	x8, [x26]
100a3d274:     	subs	x8, x8, #0x1
100a3d278:     	str	x8, [x26]
100a3d27c:     	b.eq	0x100a3d374 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x84c>
100a3d280:     	cbz	x25, 0x100a3d388 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x860>
100a3d284:     	mov	w8, #0x1c               ; =28
100a3d288:     	str	w8, [x22, #0x28]
100a3d28c:     	mov	x0, x21
100a3d290:     	mov	x1, x23
100a3d294:     	mov	x2, x25
100a3d298:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a3d29c:     	mov	x24, x0
100a3d2a0:     	ldr	x8, [x23]
100a3d2a4:     	subs	x8, x8, #0x1
100a3d2a8:     	str	x8, [x23]
100a3d2ac:     	b.eq	0x100a3d3c4 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x89c>
100a3d2b0:     	ldr	x8, [x25]
100a3d2b4:     	subs	x8, x8, #0x1
100a3d2b8:     	str	x8, [x25]
100a3d2bc:     	b.eq	0x100a3d3e4 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x8bc>
100a3d2c0:     	cbz	x24, 0x100a3d3f8 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x8d0>
100a3d2c4:     	ldr	x8, [x24]
100a3d2c8:     	subs	x8, x8, #0x1
100a3d2cc:     	str	x8, [x24]
100a3d2d0:     	b.ne	0x100a3cc58 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x130>
100a3d2d4:     	ldr	x8, [x24, #0x8]
100a3d2d8:     	ldr	x8, [x8, #0x30]
100a3d2dc:     	mov	x0, x24
100a3d2e0:     	b	0x100a3d4e4 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x9bc>
100a3d2e4:     	ldr	q0, [x21, #0x60]
100a3d2e8:     	str	q0, [sp, #0x50]
100a3d2ec:     	ldr	x8, [x21, #0x70]
100a3d2f0:     	str	x8, [sp, #0x60]
100a3d2f4:     	stp	xzr, xzr, [x21, #0x68]
100a3d2f8:     	str	xzr, [x21, #0x60]
100a3d2fc:     	ldr	x8, [x23]
100a3d300:     	subs	x8, x8, #0x1
100a3d304:     	str	x8, [x23]
100a3d308:     	b.ne	0x100a3d31c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x7f4>
100a3d30c:     	ldr	x8, [x23, #0x8]
100a3d310:     	ldr	x8, [x8, #0x30]
100a3d314:     	mov	x0, x23
100a3d318:     	blr	x8
100a3d31c:     	ldr	x8, [x24]
100a3d320:     	subs	x8, x8, #0x1
100a3d324:     	str	x8, [x24]
100a3d328:     	b.ne	0x100a3d410 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x8e8>
100a3d32c:     	ldr	x8, [x24, #0x8]
100a3d330:     	ldr	x8, [x8, #0x30]
100a3d334:     	mov	x0, x24
100a3d338:     	b	0x100a3d3bc <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x894>
100a3d33c:     	mov	w24, #0x0               ; =0
100a3d340:     	ldr	x8, [x0]
100a3d344:     	subs	x8, x8, #0x1
100a3d348:     	str	x8, [x0]
100a3d34c:     	b.ne	0x100a3d064 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x53c>
100a3d350:     	b	0x100a3d03c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x514>
100a3d354:     	ldr	x8, [x24, #0x8]
100a3d358:     	ldr	x8, [x8, #0x30]
100a3d35c:     	mov	x0, x24
100a3d360:     	blr	x8
100a3d364:     	ldr	x8, [x26]
100a3d368:     	subs	x8, x8, #0x1
100a3d36c:     	str	x8, [x26]
100a3d370:     	b.ne	0x100a3d280 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x758>
100a3d374:     	ldr	x8, [x26, #0x8]
100a3d378:     	ldr	x8, [x8, #0x30]
100a3d37c:     	mov	x0, x26
100a3d380:     	blr	x8
100a3d384:     	cbnz	x25, 0x100a3d284 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x75c>
100a3d388:     	ldr	q0, [x21, #0x60]
100a3d38c:     	str	q0, [sp, #0x50]
100a3d390:     	ldr	x8, [x21, #0x70]
100a3d394:     	str	x8, [sp, #0x60]
100a3d398:     	stp	xzr, xzr, [x21, #0x68]
100a3d39c:     	str	xzr, [x21, #0x60]
100a3d3a0:     	ldr	x8, [x23]
100a3d3a4:     	subs	x8, x8, #0x1
100a3d3a8:     	str	x8, [x23]
100a3d3ac:     	b.ne	0x100a3d410 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x8e8>
100a3d3b0:     	ldr	x8, [x23, #0x8]
100a3d3b4:     	ldr	x8, [x8, #0x30]
100a3d3b8:     	mov	x0, x23
100a3d3bc:     	blr	x8
100a3d3c0:     	b	0x100a3d410 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x8e8>
100a3d3c4:     	ldr	x8, [x23, #0x8]
100a3d3c8:     	ldr	x8, [x8, #0x30]
100a3d3cc:     	mov	x0, x23
100a3d3d0:     	blr	x8
100a3d3d4:     	ldr	x8, [x25]
100a3d3d8:     	subs	x8, x8, #0x1
100a3d3dc:     	str	x8, [x25]
100a3d3e0:     	b.ne	0x100a3d2c0 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x798>
100a3d3e4:     	ldr	x8, [x25, #0x8]
100a3d3e8:     	ldr	x8, [x8, #0x30]
100a3d3ec:     	mov	x0, x25
100a3d3f0:     	blr	x8
100a3d3f4:     	cbnz	x24, 0x100a3d2c4 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x79c>
100a3d3f8:     	ldr	q0, [x21, #0x60]
100a3d3fc:     	str	q0, [sp, #0x50]
100a3d400:     	ldr	x8, [x21, #0x70]
100a3d404:     	str	x8, [sp, #0x60]
100a3d408:     	stp	xzr, xzr, [x21, #0x68]
100a3d40c:     	str	xzr, [x21, #0x60]
100a3d410:     	ldr	q0, [sp, #0x50]
100a3d414:     	str	q0, [sp, #0x30]
100a3d418:     	ldr	x8, [sp, #0x60]
100a3d41c:     	str	x8, [sp, #0x40]
100a3d420:     	stp	xzr, xzr, [sp, #0x58]
100a3d424:     	str	xzr, [sp, #0x50]
100a3d428:     	ldr	x23, [x21, #0x140]
100a3d42c:     	cbz	x23, 0x100a3d43c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x914>
100a3d430:     	ldr	x8, [x23]
100a3d434:     	add	x8, x8, #0x1
100a3d438:     	str	x8, [x23]
100a3d43c:     	ldr	x24, [sp, #0x40]
100a3d440:     	mov	x0, x22
100a3d444:     	mov	w1, #0x1c               ; =28
100a3d448:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a3d44c:     	cbz	x24, 0x100a3d460 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x938>
100a3d450:     	str	x24, [x0, #0x10]
100a3d454:     	ldr	x8, [x24]
100a3d458:     	add	x8, x8, #0x1
100a3d45c:     	str	x8, [x24]
100a3d460:     	ldr	x8, [sp, #0x40]
100a3d464:     	cbz	x8, 0x100a3d490 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x968>
100a3d468:     	ldr	x9, [x8]
100a3d46c:     	subs	x9, x9, #0x1
100a3d470:     	str	x9, [x8]
100a3d474:     	b.ne	0x100a3d490 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x968>
100a3d478:     	ldr	x9, [x8, #0x8]
100a3d47c:     	ldr	x9, [x9, #0x30]
100a3d480:     	mov	x24, x0
100a3d484:     	mov	x0, x8
100a3d488:     	blr	x9
100a3d48c:     	mov	x0, x24
100a3d490:     	str	x0, [sp, #0x40]
100a3d494:     	add	x1, sp, #0x30
100a3d498:     	mov	x0, x21
100a3d49c:     	bl	0x100a3d5e8 <_PUBLISH_CURRENT_EXCEPTION>
100a3d4a0:     	ldr	x8, [x21, #0x140]
100a3d4a4:     	ldr	x1, [x8, #0x8]
100a3d4a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3d4ac:     	ldr	x8, [x8, #0x1e8]
100a3d4b0:     	ldr	x2, [x8]
100a3d4b4:     	mov	x0, x21
100a3d4b8:     	bl	0x100a3d728 <_EXCEPTION_MATCH_BOOL>
100a3d4bc:     	cbz	w0, 0x100a3d4ec <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x9c4>
100a3d4c0:     	ldr	x0, [x21, #0x140]
100a3d4c4:     	str	x23, [x21, #0x140]
100a3d4c8:     	cbz	x0, 0x100a3cc58 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x130>
100a3d4cc:     	ldr	x8, [x0]
100a3d4d0:     	subs	x8, x8, #0x1
100a3d4d4:     	str	x8, [x0]
100a3d4d8:     	b.ne	0x100a3cc58 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x130>
100a3d4dc:     	ldr	x8, [x0, #0x8]
100a3d4e0:     	ldr	x8, [x8, #0x30]
100a3d4e4:     	blr	x8
100a3d4e8:     	b	0x100a3cc58 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x130>
100a3d4ec:     	add	x1, sp, #0x50
100a3d4f0:     	mov	x0, x21
100a3d4f4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a3d4f8:     	tbz	w0, #0x0, 0x100a3d5d8 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0xab0>
100a3d4fc:     	mov	w1, #0x0                ; =0
100a3d500:     	ldr	x8, [sp, #0x60]
100a3d504:     	cbz	x8, 0x100a3d51c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x9f4>
100a3d508:     	ldr	x9, [x8, #0x18]
100a3d50c:     	cmp	x9, x22
100a3d510:     	b.ne	0x100a3d51c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x9f4>
100a3d514:     	ldr	w8, [x8, #0x24]
100a3d518:     	str	w8, [x22, #0x28]
100a3d51c:     	ldr	q0, [sp, #0x50]
100a3d520:     	str	q0, [sp, #0x10]
100a3d524:     	ldr	x8, [sp, #0x60]
100a3d528:     	str	x8, [sp, #0x20]
100a3d52c:     	stp	xzr, xzr, [sp, #0x58]
100a3d530:     	str	xzr, [sp, #0x50]
100a3d534:     	ldr	x0, [x21, #0x140]
100a3d538:     	str	x23, [x21, #0x140]
100a3d53c:     	cbz	x0, 0x100a3d564 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0xa3c>
100a3d540:     	ldr	x8, [x0]
100a3d544:     	subs	x8, x8, #0x1
100a3d548:     	str	x8, [x0]
100a3d54c:     	b.ne	0x100a3d564 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0xa3c>
100a3d550:     	ldr	x8, [x0, #0x8]
100a3d554:     	ldr	x8, [x8, #0x30]
100a3d558:     	mov	x23, x1
100a3d55c:     	blr	x8
100a3d560:     	mov	x1, x23
100a3d564:     	ldr	q0, [sp, #0x10]
100a3d568:     	str	q0, [sp, #0x50]
100a3d56c:     	ldr	x23, [sp, #0x20]
100a3d570:     	str	x23, [sp, #0x60]
100a3d574:     	b	0x100a3cd8c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x264>
100a3d578:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3d57c:     	ldr	x1, [x8, #0x710]
100a3d580:     	bl	0x100a3aac0 <_GET_STRING_DICT_VALUE>
100a3d584:     	mov	x1, x0
100a3d588:     	b	0x100a3d5b4 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0xa8c>
100a3d58c:     	adrp	x26, 0x10260f000 <__MergedGlobals.122+0x600>
100a3d590:     	add	x26, x26, #0x638
100a3d594:     	ldr	x1, [x26, #0xd8]
100a3d598:     	ldr	x2, [x1, #0x18]
100a3d59c:     	mov	x0, x24
100a3d5a0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a3d5a4:     	str	x0, [x26]
100a3d5a8:     	tbnz	x0, #0x3f, 0x100a3d5b8 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0xa90>
100a3d5ac:     	add	x8, x25, x0, lsl #4
100a3d5b0:     	ldr	x1, [x8, #0x8]
100a3d5b4:     	cbnz	x1, 0x100a3d1cc <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x6a4>
100a3d5b8:     	add	x1, sp, #0x50
100a3d5bc:     	add	x3, sp, #0x30
100a3d5c0:     	mov	x0, x21
100a3d5c4:     	mov	x2, x23
100a3d5c8:     	bl	0x1024b0a58 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag.cold.1>
100a3d5cc:     	tbz	w0, #0x0, 0x100a3d410 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x8e8>
100a3d5d0:     	ldr	x1, [sp, #0x30]
100a3d5d4:     	b	0x100a3d1cc <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x6a4>
100a3d5d8:     	mov	w1, #0x1b               ; =27
100a3d5dc:     	ldr	x8, [sp, #0x60]
100a3d5e0:     	cbnz	x8, 0x100a3d508 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x9e0>
100a3d5e4:     	b	0x100a3d51c <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag+0x9f4>

0000000100a3d85c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries>:
100a3d85c:     	sub	sp, sp, #0x1c0
100a3d860:     	stp	x28, x27, [sp, #0x160]
100a3d864:     	stp	x26, x25, [sp, #0x170]
100a3d868:     	stp	x24, x23, [sp, #0x180]
100a3d86c:     	stp	x22, x21, [sp, #0x190]
100a3d870:     	stp	x20, x19, [sp, #0x1a0]
100a3d874:     	stp	x29, x30, [sp, #0x1b0]
100a3d878:     	add	x29, sp, #0x1b0
100a3d87c:     	mov	x20, x0
100a3d880:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3d884:     	ldr	x8, [x8, #0x10]
100a3d888:     	ldr	x8, [x8]
100a3d88c:     	stur	x8, [x29, #-0x60]
100a3d890:     	ldr	x21, [x2]
100a3d894:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
100a3d898:     	mov	x25, x0
100a3d89c:     	stp	xzr, xzr, [x29, #-0xa0]
100a3d8a0:     	stur	xzr, [x29, #-0x90]
100a3d8a4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3d8a8:     	ldr	x22, [x8, #0x640]
100a3d8ac:     	cbz	x22, 0x100a3d8ec <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x90>
100a3d8b0:     	ldr	x8, [x22]
100a3d8b4:     	cmp	x8, #0x2
100a3d8b8:     	b.lt	0x100a3d8c8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x6c>
100a3d8bc:     	sub	x8, x8, #0x1
100a3d8c0:     	str	x8, [x22]
100a3d8c4:     	b	0x100a3d8ec <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x90>
100a3d8c8:     	ldr	x9, [x22, #0x10]
100a3d8cc:     	cbz	x9, 0x100a3d914 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xb8>
100a3d8d0:     	subs	x8, x8, #0x1
100a3d8d4:     	str	x8, [x22]
100a3d8d8:     	b.ne	0x100a3d8ec <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x90>
100a3d8dc:     	ldr	x8, [x22, #0x8]
100a3d8e0:     	ldr	x8, [x8, #0x30]
100a3d8e4:     	mov	x0, x22
100a3d8e8:     	blr	x8
100a3d8ec:     	adrp	x19, 0x10260f000 <__MergedGlobals.122+0x600>
100a3d8f0:     	add	x19, x19, #0x5e0
100a3d8f4:     	ldr	x1, [x19]
100a3d8f8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a3d8fc:     	ldr	x2, [x8, #0xc00]
100a3d900:     	mov	x0, x20
100a3d904:     	mov	w3, #0x48               ; =72
100a3d908:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a3d90c:     	mov	x22, x0
100a3d910:     	str	x0, [x19, #0x60]
100a3d914:     	ldr	x9, [x20, #0x38]
100a3d918:     	add	x10, x22, #0x58
100a3d91c:     	ldr	x8, [x9, #0x8]
100a3d920:     	str	x8, [x22, #0x88]
100a3d924:     	str	x10, [x9, #0x8]
100a3d928:     	cbz	x8, 0x100a3d974 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x118>
100a3d92c:     	ldrb	w9, [x8, #0x45]
100a3d930:     	cmp	w9, #0x1
100a3d934:     	b.eq	0x100a3d954 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xf8>
100a3d938:     	ldr	x9, [x8, #0x38]
100a3d93c:     	ldr	x10, [x8, #0x20]
100a3d940:     	ldrsw	x11, [x10, #0xa8]
100a3d944:     	add	x10, x10, x11, lsl #1
100a3d948:     	add	x10, x10, #0xb8
100a3d94c:     	cmp	x9, x10
100a3d950:     	b.lo	0x100a3d974 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x118>
100a3d954:     	ldr	x9, [x22, #0x80]
100a3d958:     	cbz	x9, 0x100a3d974 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x118>
100a3d95c:     	ldr	x8, [x8, #0x28]
100a3d960:     	str	x8, [x9, #0x10]
100a3d964:     	cbz	x8, 0x100a3d974 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x118>
100a3d968:     	ldr	x9, [x8]
100a3d96c:     	add	x9, x9, #0x1
100a3d970:     	str	x9, [x8]
100a3d974:     	str	wzr, [x22, #0x40]
100a3d978:     	ldr	x8, [x22]
100a3d97c:     	add	x8, x8, #0x1
100a3d980:     	str	x8, [x22]
100a3d984:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3d988:     	ldr	x1, [x1, #0x98]
100a3d98c:     	mov	x0, x21
100a3d990:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a3d994:     	str	x25, [sp, #0x98]
100a3d998:     	cbz	w0, 0x100a3dae8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x28c>
100a3d99c:     	cmn	w0, #0x1
100a3d9a0:     	b.ne	0x100a3d9e0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x184>
100a3d9a4:     	mov	x27, #0x0               ; =0
100a3d9a8:     	mov	x26, #0x0               ; =0
100a3d9ac:     	mov	x11, #0x0               ; =0
100a3d9b0:     	mov	x10, #0x0               ; =0
100a3d9b4:     	mov	x1, #0x0                ; =0
100a3d9b8:     	mov	x9, #0x0                ; =0
100a3d9bc:     	str	xzr, [sp, #0xa8]
100a3d9c0:     	ldr	q0, [x20, #0x60]
100a3d9c4:     	stur	q0, [x29, #-0xa0]
100a3d9c8:     	ldr	x8, [x20, #0x70]
100a3d9cc:     	stur	x8, [x29, #-0x90]
100a3d9d0:     	stp	xzr, xzr, [x20, #0x68]
100a3d9d4:     	str	xzr, [x20, #0x60]
100a3d9d8:     	mov	w19, #0x22              ; =34
100a3d9dc:     	b	0x100a3de5c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x600>
100a3d9e0:     	adrp	x23, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a3d9e4:     	add	x23, x23, #0xf78
100a3d9e8:     	ldr	x2, [x23, #0x160]
100a3d9ec:     	mov	x0, x20
100a3d9f0:     	mov	x1, x21
100a3d9f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3d9f8:     	cbz	x0, 0x100a3de24 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x5c8>
100a3d9fc:     	mov	x19, x0
100a3da00:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3da04:     	ldr	x26, [x8, #0x720]
100a3da08:     	ldr	x2, [x23, #0x160]
100a3da0c:     	mov	x0, x20
100a3da10:     	mov	x1, x21
100a3da14:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3da18:     	cbz	x0, 0x100a3dc64 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x408>
100a3da1c:     	mov	x25, x0
100a3da20:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3da24:     	ldr	x23, [x8, #0x728]
100a3da28:     	mov	x0, x20
100a3da2c:     	mov	x1, #0x0                ; =0
100a3da30:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100a3da34:     	mov	x24, x0
100a3da38:     	mov	w8, #0x23               ; =35
100a3da3c:     	str	w8, [x22, #0x28]
100a3da40:     	stp	x23, x0, [x29, #-0x80]
100a3da44:     	sub	x2, x29, #0x80
100a3da48:     	mov	x0, x20
100a3da4c:     	mov	x1, x25
100a3da50:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a3da54:     	mov	x23, x0
100a3da58:     	ldr	x8, [x25]
100a3da5c:     	subs	x8, x8, #0x1
100a3da60:     	str	x8, [x25]
100a3da64:     	b.eq	0x100a3dc30 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x3d4>
100a3da68:     	ldr	x8, [x24]
100a3da6c:     	subs	x8, x8, #0x1
100a3da70:     	str	x8, [x24]
100a3da74:     	b.eq	0x100a3dc50 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x3f4>
100a3da78:     	cbz	x23, 0x100a3dc64 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x408>
100a3da7c:     	mov	w8, #0x23               ; =35
100a3da80:     	str	w8, [x22, #0x28]
100a3da84:     	stp	x26, x23, [x29, #-0x80]
100a3da88:     	sub	x2, x29, #0x80
100a3da8c:     	mov	x0, x20
100a3da90:     	mov	x1, x19
100a3da94:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a3da98:     	mov	x24, x0
100a3da9c:     	ldr	x8, [x19]
100a3daa0:     	subs	x8, x8, #0x1
100a3daa4:     	str	x8, [x19]
100a3daa8:     	b.eq	0x100a3ddf0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x594>
100a3daac:     	ldr	x8, [x23]
100a3dab0:     	subs	x8, x8, #0x1
100a3dab4:     	str	x8, [x23]
100a3dab8:     	b.eq	0x100a3de10 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x5b4>
100a3dabc:     	cbz	x24, 0x100a3de24 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x5c8>
100a3dac0:     	ldr	x8, [x21]
100a3dac4:     	subs	x8, x8, #0x1
100a3dac8:     	str	x8, [x21]
100a3dacc:     	b.ne	0x100a3dae0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x284>
100a3dad0:     	ldr	x8, [x21, #0x8]
100a3dad4:     	ldr	x8, [x8, #0x30]
100a3dad8:     	mov	x0, x21
100a3dadc:     	blr	x8
100a3dae0:     	mov	x21, x24
100a3dae4:     	ldr	x25, [sp, #0x98]
100a3dae8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3daec:     	ldr	x1, [x1, #0x230]
100a3daf0:     	mov	x0, x21
100a3daf4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a3daf8:     	cbz	w0, 0x100a3db40 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2e4>
100a3dafc:     	cmn	w0, #0x1
100a3db00:     	b.ne	0x100a3dbd4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x378>
100a3db04:     	mov	x27, #0x0               ; =0
100a3db08:     	mov	x26, #0x0               ; =0
100a3db0c:     	mov	x11, #0x0               ; =0
100a3db10:     	mov	x10, #0x0               ; =0
100a3db14:     	mov	x1, #0x0                ; =0
100a3db18:     	mov	x9, #0x0                ; =0
100a3db1c:     	str	xzr, [sp, #0xa8]
100a3db20:     	ldr	q0, [x20, #0x60]
100a3db24:     	stur	q0, [x29, #-0xa0]
100a3db28:     	ldr	x8, [x20, #0x70]
100a3db2c:     	stur	x8, [x29, #-0x90]
100a3db30:     	stp	xzr, xzr, [x20, #0x68]
100a3db34:     	str	xzr, [x20, #0x60]
100a3db38:     	mov	w19, #0x24              ; =36
100a3db3c:     	b	0x100a3de5c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x600>
100a3db40:     	mov	x0, x20
100a3db44:     	mov	x1, #0x0                ; =0
100a3db48:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100a3db4c:     	mov	x19, x0
100a3db50:     	mov	x27, #0x0               ; =0
100a3db54:     	mov	x26, #0x0               ; =0
100a3db58:     	stp	xzr, xzr, [sp, #0x80]
100a3db5c:     	mov	x28, #0x0               ; =0
100a3db60:     	mov	x24, #0x0               ; =0
100a3db64:     	mov	x22, #0x0               ; =0
100a3db68:     	ldr	x8, [x20, #0x38]
100a3db6c:     	ldr	x9, [x8, #0x8]
100a3db70:     	ldp	x20, x9, [x9, #0x28]
100a3db74:     	str	x9, [x8, #0x8]
100a3db78:     	mov	w8, #-0x1               ; =-1
100a3db7c:     	str	w8, [x20, #0x40]
100a3db80:     	ldr	x0, [x20, #0x10]
100a3db84:     	cbz	x0, 0x100a3dba8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x34c>
100a3db88:     	str	xzr, [x20, #0x10]
100a3db8c:     	ldr	x8, [x0]
100a3db90:     	subs	x8, x8, #0x1
100a3db94:     	str	x8, [x0]
100a3db98:     	b.ne	0x100a3dba8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x34c>
100a3db9c:     	ldr	x8, [x0, #0x8]
100a3dba0:     	ldr	x8, [x8, #0x30]
100a3dba4:     	blr	x8
100a3dba8:     	ldr	x8, [x20]
100a3dbac:     	subs	x8, x8, #0x1
100a3dbb0:     	str	x8, [x20]
100a3dbb4:     	b.eq	0x100a3dcbc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x460>
100a3dbb8:     	str	xzr, [x20, #0x88]
100a3dbbc:     	ldr	x8, [x21]
100a3dbc0:     	subs	x8, x8, #0x1
100a3dbc4:     	str	x8, [x21]
100a3dbc8:     	b.eq	0x100a3dce0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x484>
100a3dbcc:     	cbnz	x22, 0x100a3dcf4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x498>
100a3dbd0:     	b	0x100a3dd14 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x4b8>
100a3dbd4:     	mov	x0, x20
100a3dbd8:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a3dbdc:     	str	x0, [sp, #0xa8]
100a3dbe0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3dbe4:     	ldr	x2, [x8, #0x730]
100a3dbe8:     	mov	x0, x20
100a3dbec:     	mov	x1, x21
100a3dbf0:     	bl	0x100a3fe54 <_LOOKUP_SUBSCRIPT>
100a3dbf4:     	cbnz	x0, 0x100a3e268 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xa0c>
100a3dbf8:     	mov	x27, #0x0               ; =0
100a3dbfc:     	mov	x26, #0x0               ; =0
100a3dc00:     	mov	x11, #0x0               ; =0
100a3dc04:     	mov	x10, #0x0               ; =0
100a3dc08:     	mov	x1, #0x0                ; =0
100a3dc0c:     	mov	x9, #0x0                ; =0
100a3dc10:     	ldr	q0, [x20, #0x60]
100a3dc14:     	stur	q0, [x29, #-0xa0]
100a3dc18:     	ldr	x8, [x20, #0x70]
100a3dc1c:     	stur	x8, [x29, #-0x90]
100a3dc20:     	stp	xzr, xzr, [x20, #0x68]
100a3dc24:     	str	xzr, [x20, #0x60]
100a3dc28:     	mov	w19, #0x27              ; =39
100a3dc2c:     	b	0x100a3de5c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x600>
100a3dc30:     	ldr	x8, [x25, #0x8]
100a3dc34:     	ldr	x8, [x8, #0x30]
100a3dc38:     	mov	x0, x25
100a3dc3c:     	blr	x8
100a3dc40:     	ldr	x8, [x24]
100a3dc44:     	subs	x8, x8, #0x1
100a3dc48:     	str	x8, [x24]
100a3dc4c:     	b.ne	0x100a3da78 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x21c>
100a3dc50:     	ldr	x8, [x24, #0x8]
100a3dc54:     	ldr	x8, [x8, #0x30]
100a3dc58:     	mov	x0, x24
100a3dc5c:     	blr	x8
100a3dc60:     	cbnz	x23, 0x100a3da7c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x220>
100a3dc64:     	ldr	q0, [x20, #0x60]
100a3dc68:     	stur	q0, [x29, #-0xa0]
100a3dc6c:     	ldr	x8, [x20, #0x70]
100a3dc70:     	stur	x8, [x29, #-0x90]
100a3dc74:     	stp	xzr, xzr, [x20, #0x68]
100a3dc78:     	str	xzr, [x20, #0x60]
100a3dc7c:     	ldr	x8, [x19]
100a3dc80:     	subs	x8, x8, #0x1
100a3dc84:     	str	x8, [x19]
100a3dc88:     	b.ne	0x100a3dc9c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x440>
100a3dc8c:     	ldr	x8, [x19, #0x8]
100a3dc90:     	ldr	x8, [x8, #0x30]
100a3dc94:     	mov	x0, x19
100a3dc98:     	blr	x8
100a3dc9c:     	mov	x27, #0x0               ; =0
100a3dca0:     	mov	x26, #0x0               ; =0
100a3dca4:     	mov	x11, #0x0               ; =0
100a3dca8:     	mov	x10, #0x0               ; =0
100a3dcac:     	mov	x1, #0x0                ; =0
100a3dcb0:     	mov	x9, #0x0                ; =0
100a3dcb4:     	str	xzr, [sp, #0xa8]
100a3dcb8:     	b	0x100a3de58 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x5fc>
100a3dcbc:     	ldr	x8, [x20, #0x8]
100a3dcc0:     	ldr	x8, [x8, #0x30]
100a3dcc4:     	mov	x0, x20
100a3dcc8:     	blr	x8
100a3dccc:     	str	xzr, [x20, #0x88]
100a3dcd0:     	ldr	x8, [x21]
100a3dcd4:     	subs	x8, x8, #0x1
100a3dcd8:     	str	x8, [x21]
100a3dcdc:     	b.ne	0x100a3dbcc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x370>
100a3dce0:     	ldr	x8, [x21, #0x8]
100a3dce4:     	ldr	x8, [x8, #0x30]
100a3dce8:     	mov	x0, x21
100a3dcec:     	blr	x8
100a3dcf0:     	cbz	x22, 0x100a3dd14 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x4b8>
100a3dcf4:     	ldr	x8, [x22]
100a3dcf8:     	subs	x8, x8, #0x1
100a3dcfc:     	str	x8, [x22]
100a3dd00:     	b.ne	0x100a3dd14 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x4b8>
100a3dd04:     	ldr	x8, [x22, #0x8]
100a3dd08:     	ldr	x8, [x8, #0x30]
100a3dd0c:     	mov	x0, x22
100a3dd10:     	blr	x8
100a3dd14:     	cbz	x24, 0x100a3dd38 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x4dc>
100a3dd18:     	mov	x0, x24
100a3dd1c:     	ldr	x8, [x24]
100a3dd20:     	subs	x8, x8, #0x1
100a3dd24:     	str	x8, [x24]
100a3dd28:     	b.ne	0x100a3dd38 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x4dc>
100a3dd2c:     	ldr	x8, [x0, #0x8]
100a3dd30:     	ldr	x8, [x8, #0x30]
100a3dd34:     	blr	x8
100a3dd38:     	cbz	x28, 0x100a3dd5c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x500>
100a3dd3c:     	ldr	x8, [x28]
100a3dd40:     	subs	x8, x8, #0x1
100a3dd44:     	str	x8, [x28]
100a3dd48:     	b.ne	0x100a3dd5c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x500>
100a3dd4c:     	ldr	x8, [x28, #0x8]
100a3dd50:     	ldr	x8, [x8, #0x30]
100a3dd54:     	mov	x0, x28
100a3dd58:     	blr	x8
100a3dd5c:     	ldr	x8, [x25]
100a3dd60:     	subs	x8, x8, #0x1
100a3dd64:     	str	x8, [x25]
100a3dd68:     	b.ne	0x100a3dd7c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x520>
100a3dd6c:     	ldr	x8, [x25, #0x8]
100a3dd70:     	ldr	x8, [x8, #0x30]
100a3dd74:     	mov	x0, x25
100a3dd78:     	blr	x8
100a3dd7c:     	ldr	x0, [sp, #0x80]
100a3dd80:     	cbz	x0, 0x100a3dda0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x544>
100a3dd84:     	ldr	x8, [x0]
100a3dd88:     	subs	x8, x8, #0x1
100a3dd8c:     	str	x8, [x0]
100a3dd90:     	b.ne	0x100a3dda0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x544>
100a3dd94:     	ldr	x8, [x0, #0x8]
100a3dd98:     	ldr	x8, [x8, #0x30]
100a3dd9c:     	blr	x8
100a3dda0:     	ldr	x0, [sp, #0x88]
100a3dda4:     	cbz	x0, 0x100a3ddc4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x568>
100a3dda8:     	ldr	x8, [x0]
100a3ddac:     	subs	x8, x8, #0x1
100a3ddb0:     	str	x8, [x0]
100a3ddb4:     	b.ne	0x100a3ddc4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x568>
100a3ddb8:     	ldr	x8, [x0, #0x8]
100a3ddbc:     	ldr	x8, [x8, #0x30]
100a3ddc0:     	blr	x8
100a3ddc4:     	cbz	x26, 0x100a3dde8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x58c>
100a3ddc8:     	ldr	x8, [x26]
100a3ddcc:     	subs	x8, x8, #0x1
100a3ddd0:     	str	x8, [x26]
100a3ddd4:     	b.ne	0x100a3dde8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x58c>
100a3ddd8:     	ldr	x8, [x26, #0x8]
100a3dddc:     	ldr	x8, [x8, #0x30]
100a3dde0:     	mov	x0, x26
100a3dde4:     	blr	x8
100a3dde8:     	cbnz	x27, 0x100a3e1ac <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x950>
100a3ddec:     	b	0x100a3e1cc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x970>
100a3ddf0:     	ldr	x8, [x19, #0x8]
100a3ddf4:     	ldr	x8, [x8, #0x30]
100a3ddf8:     	mov	x0, x19
100a3ddfc:     	blr	x8
100a3de00:     	ldr	x8, [x23]
100a3de04:     	subs	x8, x8, #0x1
100a3de08:     	str	x8, [x23]
100a3de0c:     	b.ne	0x100a3dabc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x260>
100a3de10:     	ldr	x8, [x23, #0x8]
100a3de14:     	ldr	x8, [x8, #0x30]
100a3de18:     	mov	x0, x23
100a3de1c:     	blr	x8
100a3de20:     	cbnz	x24, 0x100a3dac0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x264>
100a3de24:     	mov	x27, #0x0               ; =0
100a3de28:     	mov	x26, #0x0               ; =0
100a3de2c:     	mov	x11, #0x0               ; =0
100a3de30:     	mov	x10, #0x0               ; =0
100a3de34:     	mov	x1, #0x0                ; =0
100a3de38:     	mov	x9, #0x0                ; =0
100a3de3c:     	str	xzr, [sp, #0xa8]
100a3de40:     	ldr	q0, [x20, #0x60]
100a3de44:     	stur	q0, [x29, #-0xa0]
100a3de48:     	ldr	x8, [x20, #0x70]
100a3de4c:     	stur	x8, [x29, #-0x90]
100a3de50:     	stp	xzr, xzr, [x20, #0x68]
100a3de54:     	str	xzr, [x20, #0x60]
100a3de58:     	mov	w19, #0x23              ; =35
100a3de5c:     	str	x20, [sp, #0xa0]
100a3de60:     	mov	x23, x21
100a3de64:     	ldur	x25, [x29, #-0x90]
100a3de68:     	cbz	x25, 0x100a3deb8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x65c>
100a3de6c:     	ldr	x8, [x25, #0x18]
100a3de70:     	cmp	x8, x22
100a3de74:     	b.eq	0x100a3df28 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x6cc>
100a3de78:     	mov	x0, x22
100a3de7c:     	mov	x28, x9
100a3de80:     	mov	x24, x1
100a3de84:     	mov	x20, x27
100a3de88:     	mov	x21, x11
100a3de8c:     	mov	x27, x26
100a3de90:     	mov	x26, x10
100a3de94:     	mov	x1, x19
100a3de98:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a3de9c:     	str	x25, [x0, #0x10]
100a3dea0:     	ldr	x8, [x25]
100a3dea4:     	add	x8, x8, #0x1
100a3dea8:     	str	x8, [x25]
100a3deac:     	ldur	x8, [x29, #-0x90]
100a3deb0:     	cbnz	x8, 0x100a3dee4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x688>
100a3deb4:     	b	0x100a3df0c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x6b0>
100a3deb8:     	mov	x0, x22
100a3debc:     	mov	x28, x9
100a3dec0:     	mov	x24, x1
100a3dec4:     	mov	x20, x27
100a3dec8:     	mov	x21, x11
100a3decc:     	mov	x27, x26
100a3ded0:     	mov	x26, x10
100a3ded4:     	mov	x1, x19
100a3ded8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a3dedc:     	ldur	x8, [x29, #-0x90]
100a3dee0:     	cbz	x8, 0x100a3df0c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x6b0>
100a3dee4:     	ldr	x9, [x8]
100a3dee8:     	subs	x9, x9, #0x1
100a3deec:     	str	x9, [x8]
100a3def0:     	b.ne	0x100a3df0c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x6b0>
100a3def4:     	ldr	x9, [x8, #0x8]
100a3def8:     	ldr	x9, [x9, #0x30]
100a3defc:     	mov	x19, x0
100a3df00:     	mov	x0, x8
100a3df04:     	blr	x9
100a3df08:     	mov	x0, x19
100a3df0c:     	stur	x0, [x29, #-0x90]
100a3df10:     	mov	x10, x26
100a3df14:     	mov	x26, x27
100a3df18:     	mov	x11, x21
100a3df1c:     	mov	x27, x20
100a3df20:     	mov	x1, x24
100a3df24:     	mov	x9, x28
100a3df28:     	str	x27, [sp, #0x90]
100a3df2c:     	stp	x26, x27, [sp, #0x38]
100a3df30:     	mov	x27, x26
100a3df34:     	mov	x21, x11
100a3df38:     	stp	x10, x11, [sp, #0x28]
100a3df3c:     	mov	x26, x10
100a3df40:     	ldr	x25, [sp, #0x98]
100a3df44:     	stp	x1, x25, [sp, #0x18]
100a3df48:     	mov	x24, x1
100a3df4c:     	mov	x20, x9
100a3df50:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
100a3df54:     	add	x1, x1, #0x6cf
100a3df58:     	ldr	x8, [sp, #0xa8]
100a3df5c:     	stp	x8, x9, [sp, #0x8]
100a3df60:     	str	x23, [sp]
100a3df64:     	mov	x0, x22
100a3df68:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a3df6c:     	adrp	x19, 0x10260f000 <__MergedGlobals.122+0x600>
100a3df70:     	ldr	x0, [x19, #0x640]
100a3df74:     	cmp	x22, x0
100a3df78:     	b.ne	0x100a3df9c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x740>
100a3df7c:     	ldr	x8, [x0]
100a3df80:     	subs	x8, x8, #0x1
100a3df84:     	str	x8, [x0]
100a3df88:     	b.ne	0x100a3df98 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x73c>
100a3df8c:     	ldr	x8, [x0, #0x8]
100a3df90:     	ldr	x8, [x8, #0x30]
100a3df94:     	blr	x8
100a3df98:     	str	xzr, [x19, #0x640]
100a3df9c:     	ldr	x8, [sp, #0xa0]
100a3dfa0:     	ldr	x8, [x8, #0x38]
100a3dfa4:     	ldr	x9, [x8, #0x8]
100a3dfa8:     	ldp	x19, x9, [x9, #0x28]
100a3dfac:     	str	x9, [x8, #0x8]
100a3dfb0:     	mov	w8, #-0x1               ; =-1
100a3dfb4:     	str	w8, [x19, #0x40]
100a3dfb8:     	ldr	x0, [x19, #0x10]
100a3dfbc:     	cbz	x0, 0x100a3dfd4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x778>
100a3dfc0:     	str	xzr, [x19, #0x10]
100a3dfc4:     	ldr	x8, [x0]
100a3dfc8:     	subs	x8, x8, #0x1
100a3dfcc:     	str	x8, [x0]
100a3dfd0:     	b.eq	0x100a3e208 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x9ac>
100a3dfd4:     	ldr	x8, [x19]
100a3dfd8:     	subs	x8, x8, #0x1
100a3dfdc:     	str	x8, [x19]
100a3dfe0:     	ldr	x22, [sp, #0xa8]
100a3dfe4:     	b.ne	0x100a3dff8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x79c>
100a3dfe8:     	ldr	x8, [x19, #0x8]
100a3dfec:     	ldr	x8, [x8, #0x30]
100a3dff0:     	mov	x0, x19
100a3dff4:     	blr	x8
100a3dff8:     	str	xzr, [x19, #0x88]
100a3dffc:     	ldur	q0, [x29, #-0xa0]
100a3e000:     	str	q0, [sp, #0xb0]
100a3e004:     	ldur	x8, [x29, #-0x90]
100a3e008:     	str	x8, [sp, #0xc0]
100a3e00c:     	stp	xzr, xzr, [x29, #-0xa0]
100a3e010:     	stur	xzr, [x29, #-0x90]
100a3e014:     	cbz	x23, 0x100a3e038 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x7dc>
100a3e018:     	ldr	x8, [x23]
100a3e01c:     	subs	x8, x8, #0x1
100a3e020:     	str	x8, [x23]
100a3e024:     	b.ne	0x100a3e038 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x7dc>
100a3e028:     	ldr	x8, [x23, #0x8]
100a3e02c:     	ldr	x8, [x8, #0x30]
100a3e030:     	mov	x0, x23
100a3e034:     	blr	x8
100a3e038:     	cbz	x22, 0x100a3e05c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x800>
100a3e03c:     	ldr	x8, [x22]
100a3e040:     	subs	x8, x8, #0x1
100a3e044:     	str	x8, [x22]
100a3e048:     	b.ne	0x100a3e05c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x800>
100a3e04c:     	ldr	x8, [x22, #0x8]
100a3e050:     	ldr	x8, [x8, #0x30]
100a3e054:     	mov	x0, x22
100a3e058:     	blr	x8
100a3e05c:     	cbz	x20, 0x100a3e070 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x814>
100a3e060:     	ldr	x8, [x20]
100a3e064:     	subs	x8, x8, #0x1
100a3e068:     	str	x8, [x20]
100a3e06c:     	b.eq	0x100a3e22c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x9d0>
100a3e070:     	cbz	x24, 0x100a3e084 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x828>
100a3e074:     	ldr	x8, [x24]
100a3e078:     	subs	x8, x8, #0x1
100a3e07c:     	str	x8, [x24]
100a3e080:     	b.eq	0x100a3e244 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x9e8>
100a3e084:     	ldr	x8, [x25]
100a3e088:     	subs	x8, x8, #0x1
100a3e08c:     	str	x8, [x25]
100a3e090:     	b.ne	0x100a3e0a4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x848>
100a3e094:     	ldr	x8, [x25, #0x8]
100a3e098:     	ldr	x8, [x8, #0x30]
100a3e09c:     	mov	x0, x25
100a3e0a0:     	blr	x8
100a3e0a4:     	cbz	x26, 0x100a3e0c8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x86c>
100a3e0a8:     	ldr	x8, [x26]
100a3e0ac:     	subs	x8, x8, #0x1
100a3e0b0:     	str	x8, [x26]
100a3e0b4:     	b.ne	0x100a3e0c8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x86c>
100a3e0b8:     	ldr	x8, [x26, #0x8]
100a3e0bc:     	ldr	x8, [x8, #0x30]
100a3e0c0:     	mov	x0, x26
100a3e0c4:     	blr	x8
100a3e0c8:     	cbz	x21, 0x100a3e0ec <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x890>
100a3e0cc:     	ldr	x8, [x21]
100a3e0d0:     	subs	x8, x8, #0x1
100a3e0d4:     	str	x8, [x21]
100a3e0d8:     	b.ne	0x100a3e0ec <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x890>
100a3e0dc:     	ldr	x8, [x21, #0x8]
100a3e0e0:     	ldr	x8, [x8, #0x30]
100a3e0e4:     	mov	x0, x21
100a3e0e8:     	blr	x8
100a3e0ec:     	ldr	x21, [sp, #0x90]
100a3e0f0:     	cbz	x27, 0x100a3e114 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x8b8>
100a3e0f4:     	ldr	x8, [x27]
100a3e0f8:     	subs	x8, x8, #0x1
100a3e0fc:     	str	x8, [x27]
100a3e100:     	b.ne	0x100a3e114 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x8b8>
100a3e104:     	ldr	x8, [x27, #0x8]
100a3e108:     	ldr	x8, [x8, #0x30]
100a3e10c:     	mov	x0, x27
100a3e110:     	blr	x8
100a3e114:     	ldr	x28, [sp, #0xa0]
100a3e118:     	cbz	x21, 0x100a3e13c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x8e0>
100a3e11c:     	ldr	x8, [x21]
100a3e120:     	subs	x8, x8, #0x1
100a3e124:     	str	x8, [x21]
100a3e128:     	b.ne	0x100a3e13c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x8e0>
100a3e12c:     	ldr	x8, [x21, #0x8]
100a3e130:     	ldr	x8, [x8, #0x30]
100a3e134:     	mov	x0, x21
100a3e138:     	blr	x8
100a3e13c:     	ldr	q0, [sp, #0xb0]
100a3e140:     	stur	q0, [x29, #-0xa0]
100a3e144:     	ldr	x8, [sp, #0xc0]
100a3e148:     	stur	x8, [x29, #-0x90]
100a3e14c:     	ldp	x0, x19, [x28, #0x60]
100a3e150:     	ldr	x27, [x28, #0x70]
100a3e154:     	ldur	q0, [x29, #-0xa0]
100a3e158:     	str	q0, [x28, #0x60]
100a3e15c:     	str	x8, [x28, #0x70]
100a3e160:     	cbz	x0, 0x100a3e180 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x924>
100a3e164:     	ldr	x8, [x0]
100a3e168:     	subs	x8, x8, #0x1
100a3e16c:     	str	x8, [x0]
100a3e170:     	b.ne	0x100a3e180 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x924>
100a3e174:     	ldr	x8, [x0, #0x8]
100a3e178:     	ldr	x8, [x8, #0x30]
100a3e17c:     	blr	x8
100a3e180:     	cbz	x19, 0x100a3e1a4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x948>
100a3e184:     	ldr	x8, [x19]
100a3e188:     	subs	x8, x8, #0x1
100a3e18c:     	str	x8, [x19]
100a3e190:     	b.ne	0x100a3e1a4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x948>
100a3e194:     	ldr	x8, [x19, #0x8]
100a3e198:     	ldr	x8, [x8, #0x30]
100a3e19c:     	mov	x0, x19
100a3e1a0:     	blr	x8
100a3e1a4:     	mov	x19, #0x0               ; =0
100a3e1a8:     	cbz	x27, 0x100a3e1cc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x970>
100a3e1ac:     	ldr	x8, [x27]
100a3e1b0:     	subs	x8, x8, #0x1
100a3e1b4:     	str	x8, [x27]
100a3e1b8:     	b.ne	0x100a3e1cc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x970>
100a3e1bc:     	ldr	x8, [x27, #0x8]
100a3e1c0:     	ldr	x8, [x8, #0x30]
100a3e1c4:     	mov	x0, x27
100a3e1c8:     	blr	x8
100a3e1cc:     	ldur	x8, [x29, #-0x60]
100a3e1d0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3e1d4:     	ldr	x9, [x9, #0x10]
100a3e1d8:     	ldr	x9, [x9]
100a3e1dc:     	cmp	x9, x8
100a3e1e0:     	b.ne	0x100a3f654 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1df8>
100a3e1e4:     	mov	x0, x19
100a3e1e8:     	ldp	x29, x30, [sp, #0x1b0]
100a3e1ec:     	ldp	x20, x19, [sp, #0x1a0]
100a3e1f0:     	ldp	x22, x21, [sp, #0x190]
100a3e1f4:     	ldp	x24, x23, [sp, #0x180]
100a3e1f8:     	ldp	x26, x25, [sp, #0x170]
100a3e1fc:     	ldp	x28, x27, [sp, #0x160]
100a3e200:     	add	sp, sp, #0x1c0
100a3e204:     	ret
100a3e208:     	ldr	x8, [x0, #0x8]
100a3e20c:     	ldr	x8, [x8, #0x30]
100a3e210:     	blr	x8
100a3e214:     	ldr	x8, [x19]
100a3e218:     	subs	x8, x8, #0x1
100a3e21c:     	str	x8, [x19]
100a3e220:     	ldr	x22, [sp, #0xa8]
100a3e224:     	b.ne	0x100a3dff8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x79c>
100a3e228:     	b	0x100a3dfe8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x78c>
100a3e22c:     	ldr	x8, [x20, #0x8]
100a3e230:     	ldr	x8, [x8, #0x30]
100a3e234:     	mov	x0, x20
100a3e238:     	blr	x8
100a3e23c:     	cbnz	x24, 0x100a3e074 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x818>
100a3e240:     	b	0x100a3e084 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x828>
100a3e244:     	ldr	x8, [x24, #0x8]
100a3e248:     	ldr	x8, [x8, #0x30]
100a3e24c:     	mov	x0, x24
100a3e250:     	blr	x8
100a3e254:     	ldr	x8, [x25]
100a3e258:     	subs	x8, x8, #0x1
100a3e25c:     	str	x8, [x25]
100a3e260:     	b.ne	0x100a3e0a4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x848>
100a3e264:     	b	0x100a3e094 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x838>
100a3e268:     	mov	x19, x0
100a3e26c:     	bl	0x1024b0700 <_MAKE_ITERATOR>
100a3e270:     	mov	x27, x0
100a3e274:     	ldr	x8, [x19]
100a3e278:     	subs	x8, x8, #0x1
100a3e27c:     	str	x8, [x19]
100a3e280:     	b.ne	0x100a3e294 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xa38>
100a3e284:     	ldr	x8, [x19, #0x8]
100a3e288:     	ldr	x8, [x8, #0x30]
100a3e28c:     	mov	x0, x19
100a3e290:     	blr	x8
100a3e294:     	ldr	x25, [sp, #0x98]
100a3e298:     	cbz	x27, 0x100a3dbfc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x3a0>
100a3e29c:     	stp	xzr, xzr, [sp, #0x88]
100a3e2a0:     	mov	x26, #0x0               ; =0
100a3e2a4:     	stp	xzr, xzr, [sp, #0x78]
100a3e2a8:     	mov	x28, #0x0               ; =0
100a3e2ac:     	ldr	x19, [sp, #0x78]
100a3e2b0:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3e2b4:     	ldr	x23, [x23, #0x98]
100a3e2b8:     	mov	x24, x19
100a3e2bc:     	ldr	x8, [x27, #0x8]
100a3e2c0:     	ldr	x8, [x8, #0xe0]
100a3e2c4:     	cbnz	x8, 0x100a3e2f8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xa9c>
100a3e2c8:     	b	0x100a3f3b8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1b5c>
100a3e2cc:     	ldr	x8, [x19]
100a3e2d0:     	add	x8, x8, #0x1
100a3e2d4:     	str	x8, [x19]
100a3e2d8:     	mov	x0, x19
100a3e2dc:     	mov	x1, x23
100a3e2e0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a3e2e4:     	cbnz	w0, 0x100a3e360 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xb04>
100a3e2e8:     	mov	x24, x19
100a3e2ec:     	ldr	x8, [x27, #0x8]
100a3e2f0:     	ldr	x8, [x8, #0xe0]
100a3e2f4:     	cbz	x8, 0x100a3f3b8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1b5c>
100a3e2f8:     	mov	x0, x27
100a3e2fc:     	blr	x8
100a3e300:     	cbz	x0, 0x100a3f3c8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1b6c>
100a3e304:     	mov	x19, x0
100a3e308:     	cbz	x24, 0x100a3e2cc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xa70>
100a3e30c:     	mov	x0, x24
100a3e310:     	ldr	x8, [x24]
100a3e314:     	subs	x8, x8, #0x1
100a3e318:     	str	x8, [x24]
100a3e31c:     	b.ne	0x100a3e334 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xad8>
100a3e320:     	ldr	x8, [x0, #0x8]
100a3e324:     	ldr	x8, [x8, #0x30]
100a3e328:     	mov	x0, x24
100a3e32c:     	blr	x8
100a3e330:     	mov	x0, x24
100a3e334:     	ldr	x8, [x19]
100a3e338:     	add	x8, x8, #0x1
100a3e33c:     	str	x8, [x19]
100a3e340:     	ldr	x8, [x0]
100a3e344:     	subs	x8, x8, #0x1
100a3e348:     	str	x8, [x0]
100a3e34c:     	b.ne	0x100a3e2d8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xa7c>
100a3e350:     	ldr	x8, [x0, #0x8]
100a3e354:     	ldr	x8, [x8, #0x30]
100a3e358:     	blr	x8
100a3e35c:     	b	0x100a3e2d8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xa7c>
100a3e360:     	cmn	w0, #0x1
100a3e364:     	str	x19, [sp, #0x78]
100a3e368:     	b.eq	0x100a3f348 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1aec>
100a3e36c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a3e370:     	add	x8, x8, #0xf78
100a3e374:     	ldr	x2, [x8, #0x160]
100a3e378:     	mov	x0, x20
100a3e37c:     	mov	x1, x19
100a3e380:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3e384:     	cbz	x0, 0x100a3f380 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1b24>
100a3e388:     	mov	x19, x0
100a3e38c:     	mov	w8, #0x2a               ; =42
100a3e390:     	str	w8, [x22, #0x28]
100a3e394:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3e398:     	ldr	x2, [x8, #0x738]
100a3e39c:     	mov	x0, x20
100a3e3a0:     	mov	x1, x19
100a3e3a4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a3e3a8:     	mov	x23, x0
100a3e3ac:     	ldr	x8, [x19]
100a3e3b0:     	subs	x8, x8, #0x1
100a3e3b4:     	str	x8, [x19]
100a3e3b8:     	b.ne	0x100a3e3cc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xb70>
100a3e3bc:     	ldr	x8, [x19, #0x8]
100a3e3c0:     	ldr	x8, [x8, #0x30]
100a3e3c4:     	mov	x0, x19
100a3e3c8:     	blr	x8
100a3e3cc:     	cbz	x23, 0x100a3f380 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1b24>
100a3e3d0:     	cbz	x28, 0x100a3e3f4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xb98>
100a3e3d4:     	ldr	x8, [x28]
100a3e3d8:     	subs	x8, x8, #0x1
100a3e3dc:     	str	x8, [x28]
100a3e3e0:     	b.ne	0x100a3e3f4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xb98>
100a3e3e4:     	ldr	x8, [x28, #0x8]
100a3e3e8:     	ldr	x8, [x8, #0x30]
100a3e3ec:     	mov	x0, x28
100a3e3f0:     	blr	x8
100a3e3f4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a3e3f8:     	add	x8, x8, #0xf78
100a3e3fc:     	ldr	x2, [x8, #0x160]
100a3e400:     	mov	x0, x20
100a3e404:     	ldr	x1, [sp, #0x78]
100a3e408:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3e40c:     	cbz	x0, 0x100a3f390 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1b34>
100a3e410:     	mov	x19, x0
100a3e414:     	mov	w8, #0x2b               ; =43
100a3e418:     	str	w8, [x22, #0x28]
100a3e41c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3e420:     	ldr	x2, [x8, #0x740]
100a3e424:     	mov	x0, x20
100a3e428:     	mov	x1, x19
100a3e42c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a3e430:     	mov	x24, x0
100a3e434:     	ldr	x8, [x19]
100a3e438:     	subs	x8, x8, #0x1
100a3e43c:     	str	x8, [x19]
100a3e440:     	b.ne	0x100a3e454 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xbf8>
100a3e444:     	ldr	x8, [x19, #0x8]
100a3e448:     	ldr	x8, [x8, #0x30]
100a3e44c:     	mov	x0, x19
100a3e450:     	blr	x8
100a3e454:     	cbz	x24, 0x100a3f390 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1b34>
100a3e458:     	ldr	x0, [x25, #0x10]
100a3e45c:     	str	x24, [x25, #0x10]
100a3e460:     	ldr	x19, [sp, #0x78]
100a3e464:     	cbz	x0, 0x100a3e484 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xc28>
100a3e468:     	ldr	x8, [x0]
100a3e46c:     	subs	x8, x8, #0x1
100a3e470:     	str	x8, [x0]
100a3e474:     	b.ne	0x100a3e484 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xc28>
100a3e478:     	ldr	x8, [x0, #0x8]
100a3e47c:     	ldr	x8, [x8, #0x30]
100a3e480:     	blr	x8
100a3e484:     	mov	x0, x23
100a3e488:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3e48c:     	ldr	x1, [x1, #0x2c0]
100a3e490:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a3e494:     	mov	x28, x23
100a3e498:     	cbz	w0, 0x100a3e5b0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xd54>
100a3e49c:     	cmn	w0, #0x1
100a3e4a0:     	b.eq	0x100a3f3a0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1b44>
100a3e4a4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3e4a8:     	ldr	x2, [x8, #0x748]
100a3e4ac:     	mov	x0, x20
100a3e4b0:     	mov	x1, x23
100a3e4b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3e4b8:     	cbz	x0, 0x100a3f3a0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1b44>
100a3e4bc:     	mov	x24, x0
100a3e4c0:     	mov	w8, #0x2c               ; =44
100a3e4c4:     	str	w8, [x22, #0x28]
100a3e4c8:     	mov	x0, x20
100a3e4cc:     	mov	x1, x24
100a3e4d0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a3e4d4:     	mov	x19, x0
100a3e4d8:     	ldr	x8, [x24]
100a3e4dc:     	subs	x8, x8, #0x1
100a3e4e0:     	str	x8, [x24]
100a3e4e4:     	b.ne	0x100a3e4f8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xc9c>
100a3e4e8:     	ldr	x8, [x24, #0x8]
100a3e4ec:     	ldr	x8, [x8, #0x30]
100a3e4f0:     	mov	x0, x24
100a3e4f4:     	blr	x8
100a3e4f8:     	cbz	x19, 0x100a3f3a0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1b44>
100a3e4fc:     	mov	x0, x19
100a3e500:     	bl	0x100a3ace4 <_CHECK_IF_TRUE>
100a3e504:     	mov	x24, x0
100a3e508:     	ldr	x8, [x19]
100a3e50c:     	subs	x8, x8, #0x1
100a3e510:     	str	x8, [x19]
100a3e514:     	b.ne	0x100a3e528 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xccc>
100a3e518:     	ldr	x8, [x19, #0x8]
100a3e51c:     	ldr	x8, [x8, #0x30]
100a3e520:     	mov	x0, x19
100a3e524:     	blr	x8
100a3e528:     	mov	x28, x23
100a3e52c:     	ldr	x19, [sp, #0x78]
100a3e530:     	cbz	w24, 0x100a3e5b0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xd54>
100a3e534:     	cmn	w24, #0x1
100a3e538:     	b.eq	0x100a3f3a0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1b44>
100a3e53c:     	mov	x0, x20
100a3e540:     	mov	x1, x23
100a3e544:     	bl	0x10256fa2c <_BUILTIN_LEN>
100a3e548:     	cbz	x0, 0x100a3f3a0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1b44>
100a3e54c:     	mov	x19, x0
100a3e550:     	mov	w1, #0xc0               ; =192
100a3e554:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
100a3e558:     	ldr	x8, [x19]
100a3e55c:     	subs	x8, x8, #0x1
100a3e560:     	str	x8, [x19]
100a3e564:     	b.eq	0x100a3e578 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xd1c>
100a3e568:     	mov	x28, x23
100a3e56c:     	ldr	x19, [sp, #0x78]
100a3e570:     	tbz	w0, #0x0, 0x100a3e598 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xd3c>
100a3e574:     	b	0x100a3e5b0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xd54>
100a3e578:     	ldr	x8, [x19, #0x8]
100a3e57c:     	ldr	x8, [x8, #0x30]
100a3e580:     	mov	x24, x0
100a3e584:     	mov	x0, x19
100a3e588:     	blr	x8
100a3e58c:     	mov	x28, x23
100a3e590:     	ldr	x19, [sp, #0x78]
100a3e594:     	tbnz	w24, #0x0, 0x100a3e5b0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xd54>
100a3e598:     	ldr	x0, [x25, #0x10]
100a3e59c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3e5a0:     	ldr	x1, [x1, #0x98]
100a3e5a4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a3e5a8:     	mov	x28, x23
100a3e5ac:     	cbnz	w0, 0x100a3e5cc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xd70>
100a3e5b0:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3e5b4:     	ldr	x23, [x23, #0x98]
100a3e5b8:     	mov	x24, x19
100a3e5bc:     	ldr	x8, [x27, #0x8]
100a3e5c0:     	ldr	x8, [x8, #0xe0]
100a3e5c4:     	cbnz	x8, 0x100a3e2f8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xa9c>
100a3e5c8:     	b	0x100a3f3b8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1b5c>
100a3e5cc:     	stp	x23, x22, [sp, #0x60]
100a3e5d0:     	str	x20, [sp, #0xa0]
100a3e5d4:     	stp	x21, x27, [sp, #0x50]
100a3e5d8:     	str	x26, [sp, #0x70]
100a3e5dc:     	cmn	w0, #0x1
100a3e5e0:     	b.eq	0x100a3f60c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1db0>
100a3e5e4:     	ldr	x0, [sp, #0xa0]
100a3e5e8:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a3e5ec:     	mov	x19, x0
100a3e5f0:     	ldr	x8, [sp, #0x80]
100a3e5f4:     	cbz	x8, 0x100a3e61c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xdc0>
100a3e5f8:     	ldr	x9, [sp, #0x80]
100a3e5fc:     	ldr	x8, [x9]
100a3e600:     	subs	x8, x8, #0x1
100a3e604:     	str	x8, [x9]
100a3e608:     	b.ne	0x100a3e61c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xdc0>
100a3e60c:     	ldr	x0, [sp, #0x80]
100a3e610:     	ldr	x8, [x0, #0x8]
100a3e614:     	ldr	x8, [x8, #0x30]
100a3e618:     	blr	x8
100a3e61c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3e620:     	ldr	x24, [x8, #0x750]
100a3e624:     	ldr	x8, [x24, #0x8]
100a3e628:     	ldr	x8, [x8, #0xd8]
100a3e62c:     	cbz	x8, 0x100a3e640 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xde4>
100a3e630:     	mov	x0, x24
100a3e634:     	blr	x8
100a3e638:     	mov	x21, x0
100a3e63c:     	b	0x100a3e6f8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xe9c>
100a3e640:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3e644:     	ldr	x20, [x20, #0x288]
100a3e648:     	ldr	x8, [x20, #0xa8]
100a3e64c:     	lsr	x9, x8, #10
100a3e650:     	and	x9, x9, #0x10
100a3e654:     	and	x8, x8, #0x10
100a3e658:     	add	x25, x9, x8
100a3e65c:     	ldr	x8, [x20, #0x20]
100a3e660:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
100a3e664:     	add	x9, x9, #0x308
100a3e668:     	ldr	x9, [x9]
100a3e66c:     	add	x1, x25, x8
100a3e670:     	mov	x0, #0x0                ; =0
100a3e674:     	blr	x9
100a3e678:     	add	x21, x0, x25
100a3e67c:     	stp	xzr, xzr, [x0]
100a3e680:     	mov	x0, x21
100a3e684:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
100a3e688:     	str	x20, [x21, #0x8]
100a3e68c:     	ldrb	w8, [x20, #0xa9]
100a3e690:     	tbz	w8, #0x1, 0x100a3e6a8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xe4c>
100a3e694:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3e698:     	ldr	x9, [x9, #0x288]
100a3e69c:     	ldr	x8, [x9]
100a3e6a0:     	add	x8, x8, #0x1
100a3e6a4:     	str	x8, [x9]
100a3e6a8:     	mov	w8, #0x1                ; =1
100a3e6ac:     	str	x8, [x21]
100a3e6b0:     	str	xzr, [x21, #0x10]
100a3e6b4:     	ldr	x8, [x24]
100a3e6b8:     	add	x8, x8, #0x1
100a3e6bc:     	str	x8, [x24]
100a3e6c0:     	str	x24, [x21, #0x18]
100a3e6c4:     	sub	x8, x21, #0x10
100a3e6c8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3e6cc:     	ldr	x9, [x9, #0x358]
100a3e6d0:     	ldr	x9, [x9, #0x270]
100a3e6d4:     	ldr	x9, [x9, #0x10]
100a3e6d8:     	ldr	x9, [x9, #0x2e8]
100a3e6dc:     	ldr	x10, [x9, #0x8]
100a3e6e0:     	str	x8, [x10]
100a3e6e4:     	ldur	x11, [x21, #-0x8]
100a3e6e8:     	and	x11, x11, #0x3
100a3e6ec:     	orr	x10, x11, x10
100a3e6f0:     	stp	x9, x10, [x21, #-0x10]
100a3e6f4:     	str	x8, [x9, #0x8]
100a3e6f8:     	mov	x28, #0x0               ; =0
100a3e6fc:     	str	x19, [sp, #0x80]
100a3e700:     	ldr	x8, [x21, #0x8]
100a3e704:     	ldr	x8, [x8, #0xe0]
100a3e708:     	mov	x0, x21
100a3e70c:     	blr	x8
100a3e710:     	cbz	x0, 0x100a3ec24 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x13c8>
100a3e714:     	mov	x20, x0
100a3e718:     	cbz	x28, 0x100a3e73c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xee0>
100a3e71c:     	ldr	x8, [x28]
100a3e720:     	subs	x8, x8, #0x1
100a3e724:     	str	x8, [x28]
100a3e728:     	b.ne	0x100a3e73c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xee0>
100a3e72c:     	ldr	x8, [x28, #0x8]
100a3e730:     	ldr	x8, [x8, #0x30]
100a3e734:     	mov	x0, x28
100a3e738:     	blr	x8
100a3e73c:     	ldr	x8, [x20]
100a3e740:     	add	x8, x8, #0x1
100a3e744:     	str	x8, [x20]
100a3e748:     	ldr	x8, [sp, #0x88]
100a3e74c:     	cbz	x8, 0x100a3e774 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xf18>
100a3e750:     	ldr	x9, [sp, #0x88]
100a3e754:     	ldr	x8, [x9]
100a3e758:     	subs	x8, x8, #0x1
100a3e75c:     	str	x8, [x9]
100a3e760:     	b.ne	0x100a3e774 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xf18>
100a3e764:     	ldr	x0, [sp, #0x88]
100a3e768:     	ldr	x8, [x0, #0x8]
100a3e76c:     	ldr	x8, [x8, #0x30]
100a3e770:     	blr	x8
100a3e774:     	ldr	x8, [sp, #0x98]
100a3e778:     	ldr	x1, [x8, #0x10]
100a3e77c:     	cbz	x1, 0x100a3f6c0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1e64>
100a3e780:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a3e784:     	add	x8, x8, #0xf78
100a3e788:     	ldr	x2, [x8, #0x160]
100a3e78c:     	ldr	x0, [sp, #0xa0]
100a3e790:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3e794:     	cbz	x0, 0x100a3f658 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1dfc>
100a3e798:     	mov	x19, x0
100a3e79c:     	mov	w8, #0x32               ; =50
100a3e7a0:     	ldr	x9, [sp, #0x68]
100a3e7a4:     	str	w8, [x9, #0x28]
100a3e7a8:     	ldr	x0, [sp, #0xa0]
100a3e7ac:     	mov	x1, x19
100a3e7b0:     	mov	x2, x20
100a3e7b4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a3e7b8:     	mov	x25, x0
100a3e7bc:     	ldr	x8, [x19]
100a3e7c0:     	subs	x8, x8, #0x1
100a3e7c4:     	str	x8, [x19]
100a3e7c8:     	b.ne	0x100a3e7dc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xf80>
100a3e7cc:     	ldr	x8, [x19, #0x8]
100a3e7d0:     	ldr	x8, [x8, #0x30]
100a3e7d4:     	mov	x0, x19
100a3e7d8:     	blr	x8
100a3e7dc:     	cbz	x25, 0x100a3f658 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1dfc>
100a3e7e0:     	ldr	x8, [sp, #0x70]
100a3e7e4:     	cbz	x8, 0x100a3e80c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xfb0>
100a3e7e8:     	ldr	x9, [sp, #0x70]
100a3e7ec:     	ldr	x8, [x9]
100a3e7f0:     	subs	x8, x8, #0x1
100a3e7f4:     	str	x8, [x9]
100a3e7f8:     	b.ne	0x100a3e80c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xfb0>
100a3e7fc:     	ldr	x0, [sp, #0x70]
100a3e800:     	ldr	x8, [x0, #0x8]
100a3e804:     	ldr	x8, [x8, #0x30]
100a3e808:     	blr	x8
100a3e80c:     	mov	x0, x25
100a3e810:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3e814:     	ldr	x1, [x1, #0x230]
100a3e818:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a3e81c:     	cbz	w0, 0x100a3ec1c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x13c0>
100a3e820:     	cmn	w0, #0x1
100a3e824:     	b.eq	0x100a3f680 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1e24>
100a3e828:     	ldr	x0, [sp, #0xa0]
100a3e82c:     	mov	x1, x25
100a3e830:     	bl	0x10256fa2c <_BUILTIN_LEN>
100a3e834:     	cbz	x0, 0x100a3f7cc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1f70>
100a3e838:     	mov	x26, x0
100a3e83c:     	mov	x1, #0x0                ; =0
100a3e840:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
100a3e844:     	mov	x24, x0
100a3e848:     	cmp	w0, #0x0
100a3e84c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3e850:     	ldr	x8, [x8, #0x3a0]
100a3e854:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3e858:     	ldr	x9, [x9, #0x380]
100a3e85c:     	csel	x19, x8, x9, ne
100a3e860:     	ldr	x8, [x19]
100a3e864:     	add	x8, x8, #0x1
100a3e868:     	str	x8, [x19]
100a3e86c:     	mov	x0, x19
100a3e870:     	bl	0x100a3ace4 <_CHECK_IF_TRUE>
100a3e874:     	mov	x27, x19
100a3e878:     	cbz	w0, 0x100a3e8a8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x104c>
100a3e87c:     	cmn	w0, #0x1
100a3e880:     	b.eq	0x100a3f8c4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2068>
100a3e884:     	mov	x0, x26
100a3e888:     	mov	w1, #0x32               ; =50
100a3e88c:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
100a3e890:     	cmp	w0, #0x0
100a3e894:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3e898:     	ldr	x8, [x8, #0x3a0]
100a3e89c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3e8a0:     	ldr	x9, [x9, #0x380]
100a3e8a4:     	csel	x27, x8, x9, ne
100a3e8a8:     	ldr	x8, [x27]
100a3e8ac:     	add	x8, x8, #0x1
100a3e8b0:     	str	x8, [x27]
100a3e8b4:     	ldr	x8, [x26]
100a3e8b8:     	subs	x8, x8, #0x1
100a3e8bc:     	str	x8, [x26]
100a3e8c0:     	b.ne	0x100a3e8d4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1078>
100a3e8c4:     	ldr	x8, [x26, #0x8]
100a3e8c8:     	ldr	x8, [x8, #0x30]
100a3e8cc:     	mov	x0, x26
100a3e8d0:     	blr	x8
100a3e8d4:     	ldr	x8, [x19]
100a3e8d8:     	subs	x8, x8, #0x1
100a3e8dc:     	str	x8, [x19]
100a3e8e0:     	b.ne	0x100a3e90c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x10b0>
100a3e8e4:     	cmp	w24, #0x0
100a3e8e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3e8ec:     	ldr	x8, [x8, #0x3a0]
100a3e8f0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3e8f4:     	ldr	x9, [x9, #0x380]
100a3e8f8:     	csel	x8, x8, x9, ne
100a3e8fc:     	ldr	x8, [x8, #0x8]
100a3e900:     	ldr	x8, [x8, #0x30]
100a3e904:     	mov	x0, x19
100a3e908:     	blr	x8
100a3e90c:     	mov	x0, x27
100a3e910:     	bl	0x100a3ace4 <_CHECK_IF_TRUE>
100a3e914:     	mov	x19, x0
100a3e918:     	ldr	x8, [x27]
100a3e91c:     	subs	x8, x8, #0x1
100a3e920:     	str	x8, [x27]
100a3e924:     	b.ne	0x100a3e938 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x10dc>
100a3e928:     	ldr	x8, [x27, #0x8]
100a3e92c:     	ldr	x8, [x8, #0x30]
100a3e930:     	mov	x0, x27
100a3e934:     	blr	x8
100a3e938:     	cmn	w19, #0x1
100a3e93c:     	b.eq	0x100a3f680 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1e24>
100a3e940:     	cbz	w19, 0x100a3ec1c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x13c0>
100a3e944:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3e948:     	ldr	x1, [x8, #0x760]
100a3e94c:     	mov	x0, x20
100a3e950:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100a3e954:     	cmp	w0, #0x1
100a3e958:     	b.eq	0x100a3e9e0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1184>
100a3e95c:     	cmn	w0, #0x1
100a3e960:     	b.eq	0x100a3f630 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1dd4>
100a3e964:     	mov	x0, x25
100a3e968:     	bl	0x1024b0700 <_MAKE_ITERATOR>
100a3e96c:     	cbz	x0, 0x100a3f7f8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1f9c>
100a3e970:     	mov	x24, x0
100a3e974:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100a3e978:     	stur	x0, [x29, #-0x80]
100a3e97c:     	sub	x0, x29, #0x80
100a3e980:     	bl	0x100a402ec <_MAKE_GENERATOR_backend$services$custom_provider_video_contracts$$$function__5_contract_entries$$$genexpr__2_genexpr>
100a3e984:     	mov	x19, x0
100a3e988:     	ldr	x8, [x24]
100a3e98c:     	subs	x8, x8, #0x1
100a3e990:     	str	x8, [x24]
100a3e994:     	b.ne	0x100a3e9a8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x114c>
100a3e998:     	ldr	x8, [x24, #0x8]
100a3e99c:     	ldr	x8, [x8, #0x30]
100a3e9a0:     	mov	x0, x24
100a3e9a4:     	blr	x8
100a3e9a8:     	ldr	x0, [sp, #0xa0]
100a3e9ac:     	mov	x1, x19
100a3e9b0:     	bl	0x10256f960 <_BUILTIN_ALL>
100a3e9b4:     	mov	x24, x0
100a3e9b8:     	ldr	x8, [x19]
100a3e9bc:     	subs	x8, x8, #0x1
100a3e9c0:     	str	x8, [x19]
100a3e9c4:     	b.ne	0x100a3e9d8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x117c>
100a3e9c8:     	ldr	x8, [x19, #0x8]
100a3e9cc:     	ldr	x8, [x8, #0x30]
100a3e9d0:     	mov	x0, x19
100a3e9d4:     	blr	x8
100a3e9d8:     	cbnz	x24, 0x100a3ea58 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x11fc>
100a3e9dc:     	b	0x100a3f7f8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1f9c>
100a3e9e0:     	mov	x0, x25
100a3e9e4:     	bl	0x1024b0700 <_MAKE_ITERATOR>
100a3e9e8:     	cbz	x0, 0x100a3f81c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1fc0>
100a3e9ec:     	mov	x24, x0
100a3e9f0:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100a3e9f4:     	stur	x0, [x29, #-0x80]
100a3e9f8:     	sub	x0, x29, #0x80
100a3e9fc:     	bl	0x100a402b8 <_MAKE_GENERATOR_backend$services$custom_provider_video_contracts$$$function__5_contract_entries$$$genexpr__1_genexpr>
100a3ea00:     	mov	x19, x0
100a3ea04:     	ldr	x8, [x24]
100a3ea08:     	subs	x8, x8, #0x1
100a3ea0c:     	str	x8, [x24]
100a3ea10:     	b.ne	0x100a3ea24 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x11c8>
100a3ea14:     	ldr	x8, [x24, #0x8]
100a3ea18:     	ldr	x8, [x8, #0x30]
100a3ea1c:     	mov	x0, x24
100a3ea20:     	blr	x8
100a3ea24:     	ldr	x0, [sp, #0xa0]
100a3ea28:     	mov	x1, x19
100a3ea2c:     	bl	0x10256f960 <_BUILTIN_ALL>
100a3ea30:     	mov	x24, x0
100a3ea34:     	ldr	x8, [x19]
100a3ea38:     	subs	x8, x8, #0x1
100a3ea3c:     	str	x8, [x19]
100a3ea40:     	b.ne	0x100a3ea54 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x11f8>
100a3ea44:     	ldr	x8, [x19, #0x8]
100a3ea48:     	ldr	x8, [x8, #0x30]
100a3ea4c:     	mov	x0, x19
100a3ea50:     	blr	x8
100a3ea54:     	cbz	x24, 0x100a3f81c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1fc0>
100a3ea58:     	ldr	x8, [sp, #0x90]
100a3ea5c:     	cbz	x8, 0x100a3ea84 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1228>
100a3ea60:     	ldr	x9, [sp, #0x90]
100a3ea64:     	ldr	x8, [x9]
100a3ea68:     	subs	x8, x8, #0x1
100a3ea6c:     	str	x8, [x9]
100a3ea70:     	b.ne	0x100a3ea84 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1228>
100a3ea74:     	ldr	x0, [sp, #0x90]
100a3ea78:     	ldr	x8, [x0, #0x8]
100a3ea7c:     	ldr	x8, [x8, #0x30]
100a3ea80:     	blr	x8
100a3ea84:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3ea88:     	ldr	x8, [x8, #0x3a0]
100a3ea8c:     	cmp	x24, x8
100a3ea90:     	b.eq	0x100a3eb10 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x12b4>
100a3ea94:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3ea98:     	ldr	x8, [x8, #0x380]
100a3ea9c:     	cmp	x24, x8
100a3eaa0:     	b.eq	0x100a3ec38 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x13dc>
100a3eaa4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3eaa8:     	ldr	x8, [x8, #0x388]
100a3eaac:     	cmp	x24, x8
100a3eab0:     	b.eq	0x100a3ec38 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x13dc>
100a3eab4:     	ldr	x8, [x24, #0x8]
100a3eab8:     	ldr	x9, [x8, #0x60]
100a3eabc:     	cbz	x9, 0x100a3ead8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x127c>
100a3eac0:     	ldr	x9, [x9, #0x48]
100a3eac4:     	cbz	x9, 0x100a3ead8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x127c>
100a3eac8:     	mov	x0, x24
100a3eacc:     	blr	x9
100a3ead0:     	sxtw	x0, w0
100a3ead4:     	b	0x100a3eb0c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x12b0>
100a3ead8:     	ldr	x9, [x8, #0x70]
100a3eadc:     	cbz	x9, 0x100a3eaf4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1298>
100a3eae0:     	ldr	x9, [x9]
100a3eae4:     	cbz	x9, 0x100a3eaf4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1298>
100a3eae8:     	mov	x0, x24
100a3eaec:     	blr	x9
100a3eaf0:     	b	0x100a3eb0c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x12b0>
100a3eaf4:     	ldr	x8, [x8, #0x68]
100a3eaf8:     	cbz	x8, 0x100a3eb10 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x12b4>
100a3eafc:     	ldr	x8, [x8]
100a3eb00:     	cbz	x8, 0x100a3eb10 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x12b4>
100a3eb04:     	mov	x0, x24
100a3eb08:     	blr	x8
100a3eb0c:     	cbz	x0, 0x100a3ec38 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x13dc>
100a3eb10:     	mov	w8, #0x3b               ; =59
100a3eb14:     	ldr	x9, [sp, #0x68]
100a3eb18:     	str	w8, [x9, #0x28]
100a3eb1c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a3eb20:     	add	x8, x8, #0x300
100a3eb24:     	ldr	x1, [x8]
100a3eb28:     	ldr	x19, [sp, #0xa0]
100a3eb2c:     	mov	x0, x19
100a3eb30:     	mov	x2, x25
100a3eb34:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a3eb38:     	mov	x23, x0
100a3eb3c:     	mov	x0, x19
100a3eb40:     	mov	x1, x23
100a3eb44:     	bl	0x102412794 <_MAKE_LIST>
100a3eb48:     	mov	x19, x0
100a3eb4c:     	ldr	x8, [x23]
100a3eb50:     	subs	x8, x8, #0x1
100a3eb54:     	str	x8, [x23]
100a3eb58:     	b.ne	0x100a3eb6c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1310>
100a3eb5c:     	ldr	x8, [x23, #0x8]
100a3eb60:     	ldr	x8, [x8, #0x30]
100a3eb64:     	mov	x0, x23
100a3eb68:     	blr	x8
100a3eb6c:     	cbz	x19, 0x100a3f6a0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1e44>
100a3eb70:     	ldr	x8, [sp, #0x80]
100a3eb74:     	cbz	x8, 0x100a3f840 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1fe4>
100a3eb78:     	ldr	x0, [sp, #0x80]
100a3eb7c:     	mov	x1, x20
100a3eb80:     	mov	x2, x19
100a3eb84:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a3eb88:     	mov	x23, x0
100a3eb8c:     	ldr	x8, [x19]
100a3eb90:     	subs	x8, x8, #0x1
100a3eb94:     	str	x8, [x19]
100a3eb98:     	b.ne	0x100a3ebac <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1350>
100a3eb9c:     	ldr	x8, [x19, #0x8]
100a3eba0:     	ldr	x8, [x8, #0x30]
100a3eba4:     	mov	x0, x19
100a3eba8:     	blr	x8
100a3ebac:     	cbnz	w23, 0x100a3f6a0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1e44>
100a3ebb0:     	ldr	x8, [sp, #0xa0]
100a3ebb4:     	ldr	x19, [x8, #0x10]
100a3ebb8:     	ldr	x8, [x19, #0x28]
100a3ebbc:     	add	x8, x8, #0x160
100a3ebc0:     	ldar	w8, [x8]
100a3ebc4:     	cbnz	w8, 0x100a3ebd4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1378>
100a3ebc8:     	add	x8, x19, #0x78
100a3ebcc:     	ldar	w8, [x8]
100a3ebd0:     	cbz	w8, 0x100a3ebe8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x138c>
100a3ebd4:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100a3ebd8:     	tbz	w0, #0x1f, 0x100a3ebe8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x138c>
100a3ebdc:     	ldr	x8, [sp, #0xa0]
100a3ebe0:     	ldur	x8, [x8, #0x60]
100a3ebe4:     	cbnz	x8, 0x100a3fcc8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x246c>
100a3ebe8:     	add	x8, x19, #0x68
100a3ebec:     	ldar	w8, [x8]
100a3ebf0:     	cbz	w8, 0x100a3ec00 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x13a4>
100a3ebf4:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100a3ebf8:     	ldr	x0, [sp, #0xa0]
100a3ebfc:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100a3ec00:     	ldr	x8, [sp, #0xa0]
100a3ec04:     	ldr	x1, [x8, #0x90]
100a3ec08:     	mov	x28, x20
100a3ec0c:     	stp	x20, x24, [sp, #0x88]
100a3ec10:     	str	x25, [sp, #0x70]
100a3ec14:     	cbz	x1, 0x100a3e700 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xea4>
100a3ec18:     	b	0x100a3fcb4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2458>
100a3ec1c:     	str	x20, [sp, #0x88]
100a3ec20:     	b	0x100a3ec3c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x13e0>
100a3ec24:     	ldr	x0, [sp, #0xa0]
100a3ec28:     	bl	0x100a400bc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a3ec2c:     	tbz	w0, #0x0, 0x100a3fc5c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2400>
100a3ec30:     	cbnz	x28, 0x100a3ec44 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x13e8>
100a3ec34:     	b	0x100a3ec64 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1408>
100a3ec38:     	stp	x20, x24, [sp, #0x88]
100a3ec3c:     	str	x25, [sp, #0x70]
100a3ec40:     	mov	x28, x20
100a3ec44:     	ldr	x8, [x28]
100a3ec48:     	subs	x8, x8, #0x1
100a3ec4c:     	str	x8, [x28]
100a3ec50:     	b.ne	0x100a3ec64 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1408>
100a3ec54:     	ldr	x8, [x28, #0x8]
100a3ec58:     	ldr	x8, [x8, #0x30]
100a3ec5c:     	mov	x0, x28
100a3ec60:     	blr	x8
100a3ec64:     	ldr	x8, [x21]
100a3ec68:     	subs	x8, x8, #0x1
100a3ec6c:     	str	x8, [x21]
100a3ec70:     	b.ne	0x100a3ec84 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1428>
100a3ec74:     	ldr	x8, [x21, #0x8]
100a3ec78:     	ldr	x8, [x8, #0x30]
100a3ec7c:     	mov	x0, x21
100a3ec80:     	blr	x8
100a3ec84:     	ldr	x8, [sp, #0x80]
100a3ec88:     	cbz	x8, 0x100a3fb8c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2330>
100a3ec8c:     	ldr	x0, [sp, #0xa0]
100a3ec90:     	ldr	x1, [sp, #0x80]
100a3ec94:     	bl	0x10256fa2c <_BUILTIN_LEN>
100a3ec98:     	cbz	x0, 0x100a3fbe8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x238c>
100a3ec9c:     	mov	x24, x0
100a3eca0:     	mov	w1, #0x3                ; =3
100a3eca4:     	bl	0x10243e9b4 <_RICH_COMPARE_NE_CBOOL_LONG_DIGIT>
100a3eca8:     	mov	x19, x0
100a3ecac:     	ldr	x8, [x24]
100a3ecb0:     	subs	x8, x8, #0x1
100a3ecb4:     	str	x8, [x24]
100a3ecb8:     	b.ne	0x100a3eccc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1470>
100a3ecbc:     	ldr	x8, [x24, #0x8]
100a3ecc0:     	ldr	x8, [x8, #0x30]
100a3ecc4:     	mov	x0, x24
100a3ecc8:     	blr	x8
100a3eccc:     	ldp	x25, x20, [sp, #0x98]
100a3ecd0:     	ldp	x22, x26, [sp, #0x68]
100a3ecd4:     	ldp	x21, x27, [sp, #0x50]
100a3ecd8:     	ldr	x28, [sp, #0x60]
100a3ecdc:     	cbnz	w19, 0x100a3e2ac <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xa50>
100a3ece0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3ece4:     	ldr	x0, [x8, #0x770]
100a3ece8:     	bl	0x100a401d4 <_MAKE_ITERATOR_INFALLIBLE>
100a3ecec:     	mov	x19, x0
100a3ecf0:     	stur	x25, [x29, #-0x80]
100a3ecf4:     	ldr	x8, [x25]
100a3ecf8:     	add	x8, x8, #0x1
100a3ecfc:     	str	x8, [x25]
100a3ed00:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100a3ed04:     	stur	x0, [x29, #-0x78]
100a3ed08:     	sub	x0, x29, #0x80
100a3ed0c:     	bl	0x100a403bc <_MAKE_GENERATOR_backend$services$custom_provider_video_contracts$$$function__5_contract_entries$$$genexpr__3_genexpr>
100a3ed10:     	mov	x24, x0
100a3ed14:     	ldr	x8, [x19]
100a3ed18:     	subs	x8, x8, #0x1
100a3ed1c:     	str	x8, [x19]
100a3ed20:     	b.ne	0x100a3ed34 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x14d8>
100a3ed24:     	ldr	x8, [x19, #0x8]
100a3ed28:     	ldr	x8, [x8, #0x30]
100a3ed2c:     	mov	x0, x19
100a3ed30:     	blr	x8
100a3ed34:     	ldr	x0, [sp, #0xa0]
100a3ed38:     	mov	x1, x24
100a3ed3c:     	bl	0x10256facc <_BUILTIN_ANY>
100a3ed40:     	mov	x19, x0
100a3ed44:     	ldr	x8, [x24]
100a3ed48:     	subs	x8, x8, #0x1
100a3ed4c:     	str	x8, [x24]
100a3ed50:     	b.ne	0x100a3ed64 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1508>
100a3ed54:     	ldr	x8, [x24, #0x8]
100a3ed58:     	ldr	x8, [x8, #0x30]
100a3ed5c:     	mov	x0, x24
100a3ed60:     	blr	x8
100a3ed64:     	cbz	x19, 0x100a3fc14 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x23b8>
100a3ed68:     	mov	x0, x19
100a3ed6c:     	bl	0x100a3ace4 <_CHECK_IF_TRUE>
100a3ed70:     	mov	x24, x0
100a3ed74:     	ldr	x8, [x19]
100a3ed78:     	subs	x8, x8, #0x1
100a3ed7c:     	str	x8, [x19]
100a3ed80:     	b.ne	0x100a3ed94 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1538>
100a3ed84:     	ldr	x8, [x19, #0x8]
100a3ed88:     	ldr	x8, [x8, #0x30]
100a3ed8c:     	mov	x0, x19
100a3ed90:     	blr	x8
100a3ed94:     	cmp	w24, #0x1
100a3ed98:     	ldp	x25, x20, [sp, #0x98]
100a3ed9c:     	ldp	x22, x26, [sp, #0x68]
100a3eda0:     	ldp	x21, x27, [sp, #0x50]
100a3eda4:     	ldr	x28, [sp, #0x60]
100a3eda8:     	b.eq	0x100a3e2ac <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xa50>
100a3edac:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3edb0:     	add	x8, x8, #0x748
100a3edb4:     	ldr	x19, [x8, #0x30]
100a3edb8:     	ldr	x2, [x8]
100a3edbc:     	mov	x0, x20
100a3edc0:     	mov	x1, x28
100a3edc4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3edc8:     	cbz	x0, 0x100a3fc38 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x23dc>
100a3edcc:     	mov	x28, x0
100a3edd0:     	mov	w8, #0x42               ; =66
100a3edd4:     	ldr	x9, [sp, #0x68]
100a3edd8:     	str	w8, [x9, #0x28]
100a3eddc:     	ldr	x0, [sp, #0xa0]
100a3ede0:     	mov	x1, x28
100a3ede4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a3ede8:     	mov	x24, x0
100a3edec:     	ldr	x8, [x28]
100a3edf0:     	subs	x8, x8, #0x1
100a3edf4:     	str	x8, [x28]
100a3edf8:     	b.ne	0x100a3ee0c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x15b0>
100a3edfc:     	ldr	x8, [x28, #0x8]
100a3ee00:     	ldr	x8, [x8, #0x30]
100a3ee04:     	mov	x0, x28
100a3ee08:     	blr	x8
100a3ee0c:     	cbz	x24, 0x100a3fc38 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x23dc>
100a3ee10:     	mov	w0, #0x3                ; =3
100a3ee14:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a3ee18:     	mov	x21, x0
100a3ee1c:     	mov	x1, x19
100a3ee20:     	mov	x2, x24
100a3ee24:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a3ee28:     	ldr	x8, [x24]
100a3ee2c:     	subs	x8, x8, #0x1
100a3ee30:     	str	x8, [x24]
100a3ee34:     	b.ne	0x100a3ee48 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x15ec>
100a3ee38:     	ldr	x8, [x24, #0x8]
100a3ee3c:     	ldr	x8, [x8, #0x30]
100a3ee40:     	mov	x0, x24
100a3ee44:     	blr	x8
100a3ee48:     	adrp	x20, 0x10260f000 <__MergedGlobals.122+0x600>
100a3ee4c:     	add	x20, x20, #0x770
100a3ee50:     	ldr	x25, [x20, #0x10]
100a3ee54:     	ldr	x19, [sp, #0xa0]
100a3ee58:     	mov	x0, x19
100a3ee5c:     	mov	w1, #0x2                ; =2
100a3ee60:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a3ee64:     	mov	x22, x0
100a3ee68:     	ldr	x9, [sp, #0x80]
100a3ee6c:     	ldr	x8, [x9]
100a3ee70:     	add	x8, x8, #0x1
100a3ee74:     	str	x8, [x9]
100a3ee78:     	str	x9, [x0, #0x18]
100a3ee7c:     	ldr	x0, [x20]
100a3ee80:     	bl	0x100a401d4 <_MAKE_ITERATOR_INFALLIBLE>
100a3ee84:     	mov	x23, x0
100a3ee88:     	mov	x0, x19
100a3ee8c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a3ee90:     	mov	x20, x0
100a3ee94:     	mov	x28, #0x0               ; =0
100a3ee98:     	ldr	x8, [x23, #0x8]
100a3ee9c:     	ldr	x8, [x8, #0xe0]
100a3eea0:     	mov	x0, x23
100a3eea4:     	blr	x8
100a3eea8:     	cbz	x0, 0x100a3ef7c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1720>
100a3eeac:     	mov	x24, x0
100a3eeb0:     	cbz	x28, 0x100a3ef04 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x16a8>
100a3eeb4:     	ldr	x8, [x28]
100a3eeb8:     	subs	x8, x8, #0x1
100a3eebc:     	str	x8, [x28]
100a3eec0:     	b.ne	0x100a3eed4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1678>
100a3eec4:     	ldr	x8, [x28, #0x8]
100a3eec8:     	ldr	x8, [x8, #0x30]
100a3eecc:     	mov	x0, x28
100a3eed0:     	blr	x8
100a3eed4:     	ldr	x8, [x24]
100a3eed8:     	add	x8, x8, #0x1
100a3eedc:     	str	x8, [x24]
100a3eee0:     	ldr	x8, [x28]
100a3eee4:     	subs	x8, x8, #0x1
100a3eee8:     	str	x8, [x28]
100a3eeec:     	b.ne	0x100a3ef10 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x16b4>
100a3eef0:     	ldr	x8, [x28, #0x8]
100a3eef4:     	ldr	x8, [x8, #0x30]
100a3eef8:     	mov	x0, x28
100a3eefc:     	blr	x8
100a3ef00:     	b	0x100a3ef10 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x16b4>
100a3ef04:     	ldr	x8, [x24]
100a3ef08:     	add	x8, x8, #0x1
100a3ef0c:     	str	x8, [x24]
100a3ef10:     	ldr	x8, [sp, #0x98]
100a3ef14:     	ldr	x1, [x8, #0x10]
100a3ef18:     	cbz	x1, 0x100a3fa04 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x21a8>
100a3ef1c:     	ldr	x0, [sp, #0xa0]
100a3ef20:     	mov	x2, x24
100a3ef24:     	bl	0x100a3fe54 <_LOOKUP_SUBSCRIPT>
100a3ef28:     	cbz	x0, 0x100a3f9e4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2188>
100a3ef2c:     	mov	x28, x0
100a3ef30:     	mov	x0, x20
100a3ef34:     	mov	x1, x24
100a3ef38:     	mov	x2, x28
100a3ef3c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a3ef40:     	mov	x19, x0
100a3ef44:     	ldr	x8, [x28]
100a3ef48:     	subs	x8, x8, #0x1
100a3ef4c:     	str	x8, [x28]
100a3ef50:     	b.ne	0x100a3ef64 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1708>
100a3ef54:     	ldr	x8, [x28, #0x8]
100a3ef58:     	ldr	x8, [x8, #0x30]
100a3ef5c:     	mov	x0, x28
100a3ef60:     	blr	x8
100a3ef64:     	cbnz	w19, 0x100a3f9e4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2188>
100a3ef68:     	ldr	x0, [sp, #0xa0]
100a3ef6c:     	bl	0x100a40320 <_CONSIDER_THREADING>
100a3ef70:     	mov	x28, x24
100a3ef74:     	tbnz	w0, #0x0, 0x100a3ee98 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x163c>
100a3ef78:     	b	0x100a3f9e4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2188>
100a3ef7c:     	ldr	x0, [sp, #0xa0]
100a3ef80:     	bl	0x100a400bc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a3ef84:     	tbz	w0, #0x0, 0x100a3fd20 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x24c4>
100a3ef88:     	ldr	x8, [x20]
100a3ef8c:     	add	x8, x8, #0x1
100a3ef90:     	str	x8, [x20]
100a3ef94:     	ldr	x8, [x23]
100a3ef98:     	subs	x8, x8, #0x1
100a3ef9c:     	str	x8, [x23]
100a3efa0:     	b.eq	0x100a3efbc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1760>
100a3efa4:     	ldr	x8, [x20]
100a3efa8:     	subs	x8, x8, #0x1
100a3efac:     	str	x8, [x20]
100a3efb0:     	b.eq	0x100a3efdc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1780>
100a3efb4:     	cbnz	x28, 0x100a3eff0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1794>
100a3efb8:     	b	0x100a3f030 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x17d4>
100a3efbc:     	ldr	x8, [x23, #0x8]
100a3efc0:     	ldr	x8, [x8, #0x30]
100a3efc4:     	mov	x0, x23
100a3efc8:     	blr	x8
100a3efcc:     	ldr	x8, [x20]
100a3efd0:     	subs	x8, x8, #0x1
100a3efd4:     	str	x8, [x20]
100a3efd8:     	b.ne	0x100a3efb4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1758>
100a3efdc:     	ldr	x8, [x20, #0x8]
100a3efe0:     	ldr	x8, [x8, #0x30]
100a3efe4:     	mov	x0, x20
100a3efe8:     	blr	x8
100a3efec:     	cbz	x28, 0x100a3f030 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x17d4>
100a3eff0:     	ldr	x8, [x28]
100a3eff4:     	subs	x8, x8, #0x1
100a3eff8:     	str	x8, [x28]
100a3effc:     	b.ne	0x100a3f014 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x17b8>
100a3f000:     	ldr	x8, [x28, #0x8]
100a3f004:     	ldr	x8, [x8, #0x30]
100a3f008:     	mov	x0, x28
100a3f00c:     	blr	x8
100a3f010:     	ldr	x8, [x28]
100a3f014:     	subs	x8, x8, #0x1
100a3f018:     	str	x8, [x28]
100a3f01c:     	b.ne	0x100a3f030 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x17d4>
100a3f020:     	ldr	x8, [x28, #0x8]
100a3f024:     	ldr	x8, [x8, #0x30]
100a3f028:     	mov	x0, x28
100a3f02c:     	blr	x8
100a3f030:     	str	x20, [x22, #0x20]
100a3f034:     	stur	x22, [x29, #-0x80]
100a3f038:     	sub	x1, x29, #0x80
100a3f03c:     	ldr	x0, [sp, #0xa0]
100a3f040:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
100a3f044:     	cbz	x0, 0x100a3fd44 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x24e8>
100a3f048:     	mov	x19, x0
100a3f04c:     	mov	x0, x21
100a3f050:     	mov	x1, x25
100a3f054:     	mov	x2, x19
100a3f058:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a3f05c:     	ldr	x8, [x19]
100a3f060:     	subs	x8, x8, #0x1
100a3f064:     	str	x8, [x19]
100a3f068:     	b.ne	0x100a3f07c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1820>
100a3f06c:     	ldr	x8, [x19, #0x8]
100a3f070:     	ldr	x8, [x8, #0x30]
100a3f074:     	mov	x0, x19
100a3f078:     	blr	x8
100a3f07c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3f080:     	ldr	x19, [x8, #0x788]
100a3f084:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a3f088:     	add	x8, x8, #0xf78
100a3f08c:     	ldr	x2, [x8, #0x160]
100a3f090:     	ldr	x0, [sp, #0xa0]
100a3f094:     	ldr	x1, [sp, #0x78]
100a3f098:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3f09c:     	cbz	x0, 0x100a3fc80 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2424>
100a3f0a0:     	mov	x28, x0
100a3f0a4:     	mov	w8, #0x45               ; =69
100a3f0a8:     	ldr	x9, [sp, #0x68]
100a3f0ac:     	str	w8, [x9, #0x28]
100a3f0b0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3f0b4:     	ldr	x2, [x8, #0x790]
100a3f0b8:     	ldr	x0, [sp, #0xa0]
100a3f0bc:     	mov	x1, x28
100a3f0c0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a3f0c4:     	mov	x24, x0
100a3f0c8:     	ldr	x8, [x28]
100a3f0cc:     	subs	x8, x8, #0x1
100a3f0d0:     	str	x8, [x28]
100a3f0d4:     	b.ne	0x100a3f0e8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x188c>
100a3f0d8:     	ldr	x8, [x28, #0x8]
100a3f0dc:     	ldr	x8, [x8, #0x30]
100a3f0e0:     	mov	x0, x28
100a3f0e4:     	blr	x8
100a3f0e8:     	cbz	x24, 0x100a3fc80 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2424>
100a3f0ec:     	mov	x0, x24
100a3f0f0:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3f0f4:     	ldr	x1, [x1, #0x98]
100a3f0f8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a3f0fc:     	mov	x28, x0
100a3f100:     	ldr	x8, [x24]
100a3f104:     	subs	x8, x8, #0x1
100a3f108:     	str	x8, [x24]
100a3f10c:     	b.ne	0x100a3f120 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x18c4>
100a3f110:     	ldr	x8, [x24, #0x8]
100a3f114:     	ldr	x8, [x8, #0x30]
100a3f118:     	mov	x0, x24
100a3f11c:     	blr	x8
100a3f120:     	cbz	w28, 0x100a3f200 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x19a4>
100a3f124:     	cmn	w28, #0x1
100a3f128:     	b.eq	0x100a3fc80 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2424>
100a3f12c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3f130:     	ldr	x2, [x8, #0x788]
100a3f134:     	ldr	x0, [sp, #0xa0]
100a3f138:     	ldr	x1, [sp, #0x78]
100a3f13c:     	bl	0x100a3fe54 <_LOOKUP_SUBSCRIPT>
100a3f140:     	cbz	x0, 0x100a3fc80 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2424>
100a3f144:     	mov	x28, x0
100a3f148:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a3f14c:     	add	x8, x8, #0xf78
100a3f150:     	ldr	x2, [x8, #0x160]
100a3f154:     	ldr	x0, [sp, #0xa0]
100a3f158:     	mov	x1, x28
100a3f15c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3f160:     	mov	x24, x0
100a3f164:     	ldr	x8, [x28]
100a3f168:     	subs	x8, x8, #0x1
100a3f16c:     	str	x8, [x28]
100a3f170:     	b.ne	0x100a3f184 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1928>
100a3f174:     	ldr	x8, [x28, #0x8]
100a3f178:     	ldr	x8, [x8, #0x30]
100a3f17c:     	mov	x0, x28
100a3f180:     	blr	x8
100a3f184:     	cbz	x24, 0x100a3fc80 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2424>
100a3f188:     	mov	w8, #0x45               ; =69
100a3f18c:     	ldr	x9, [sp, #0x68]
100a3f190:     	str	w8, [x9, #0x28]
100a3f194:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3f198:     	ldr	x2, [x8, #0x798]
100a3f19c:     	ldr	x0, [sp, #0xa0]
100a3f1a0:     	mov	x1, x24
100a3f1a4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a3f1a8:     	mov	x28, x0
100a3f1ac:     	ldr	x8, [x24]
100a3f1b0:     	subs	x8, x8, #0x1
100a3f1b4:     	str	x8, [x24]
100a3f1b8:     	b.ne	0x100a3f1cc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1970>
100a3f1bc:     	ldr	x8, [x24, #0x8]
100a3f1c0:     	ldr	x8, [x8, #0x30]
100a3f1c4:     	mov	x0, x24
100a3f1c8:     	blr	x8
100a3f1cc:     	cbz	x28, 0x100a3fc80 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2424>
100a3f1d0:     	ldr	x8, [x28]
100a3f1d4:     	subs	x8, x8, #0x1
100a3f1d8:     	str	x8, [x28]
100a3f1dc:     	b.ne	0x100a3f1f0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1994>
100a3f1e0:     	ldr	x8, [x28, #0x8]
100a3f1e4:     	ldr	x8, [x8, #0x30]
100a3f1e8:     	mov	x0, x28
100a3f1ec:     	blr	x8
100a3f1f0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3f1f4:     	ldr	x8, [x8, #0x3a0]
100a3f1f8:     	cmp	x28, x8
100a3f1fc:     	b.eq	0x100a3f334 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1ad8>
100a3f200:     	ldr	x0, [sp, #0xa0]
100a3f204:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a3f208:     	mov	x24, x0
100a3f20c:     	mov	x0, x21
100a3f210:     	mov	x1, x19
100a3f214:     	mov	x2, x24
100a3f218:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a3f21c:     	ldr	x8, [x24]
100a3f220:     	subs	x8, x8, #0x1
100a3f224:     	str	x8, [x24]
100a3f228:     	b.ne	0x100a3f23c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x19e0>
100a3f22c:     	ldr	x8, [x24, #0x8]
100a3f230:     	ldr	x8, [x8, #0x30]
100a3f234:     	mov	x0, x24
100a3f238:     	blr	x8
100a3f23c:     	ldr	x8, [sp, #0xa8]
100a3f240:     	cbz	x8, 0x100a3fd78 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x251c>
100a3f244:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3f248:     	ldr	x2, [x8, #0x748]
100a3f24c:     	ldr	x0, [sp, #0xa0]
100a3f250:     	ldr	x1, [sp, #0x60]
100a3f254:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a3f258:     	cbz	x0, 0x100a3fcec <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2490>
100a3f25c:     	mov	x24, x0
100a3f260:     	mov	w8, #0x41               ; =65
100a3f264:     	ldr	x9, [sp, #0x68]
100a3f268:     	str	w8, [x9, #0x28]
100a3f26c:     	ldr	x0, [sp, #0xa0]
100a3f270:     	mov	x1, x24
100a3f274:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a3f278:     	mov	x19, x0
100a3f27c:     	ldr	x8, [x24]
100a3f280:     	subs	x8, x8, #0x1
100a3f284:     	str	x8, [x24]
100a3f288:     	b.ne	0x100a3f29c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1a40>
100a3f28c:     	ldr	x8, [x24, #0x8]
100a3f290:     	ldr	x8, [x8, #0x30]
100a3f294:     	mov	x0, x24
100a3f298:     	blr	x8
100a3f29c:     	cbz	x19, 0x100a3fcec <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2490>
100a3f2a0:     	ldr	x0, [sp, #0xa8]
100a3f2a4:     	mov	x1, x19
100a3f2a8:     	mov	x2, x21
100a3f2ac:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a3f2b0:     	mov	x24, x0
100a3f2b4:     	ldr	x8, [x21]
100a3f2b8:     	subs	x8, x8, #0x1
100a3f2bc:     	str	x8, [x21]
100a3f2c0:     	b.eq	0x100a3f2dc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1a80>
100a3f2c4:     	ldr	x8, [x19]
100a3f2c8:     	subs	x8, x8, #0x1
100a3f2cc:     	str	x8, [x19]
100a3f2d0:     	b.eq	0x100a3f2fc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1aa0>
100a3f2d4:     	cbz	w24, 0x100a3f310 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1ab4>
100a3f2d8:     	b	0x100a3fdf4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2598>
100a3f2dc:     	ldr	x8, [x21, #0x8]
100a3f2e0:     	ldr	x8, [x8, #0x30]
100a3f2e4:     	mov	x0, x21
100a3f2e8:     	blr	x8
100a3f2ec:     	ldr	x8, [x19]
100a3f2f0:     	subs	x8, x8, #0x1
100a3f2f4:     	str	x8, [x19]
100a3f2f8:     	b.ne	0x100a3f2d4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1a78>
100a3f2fc:     	ldr	x8, [x19, #0x8]
100a3f300:     	ldr	x8, [x8, #0x30]
100a3f304:     	mov	x0, x19
100a3f308:     	blr	x8
100a3f30c:     	cbnz	w24, 0x100a3fdf4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2598>
100a3f310:     	ldr	x20, [sp, #0xa0]
100a3f314:     	mov	x0, x20
100a3f318:     	bl	0x100a40320 <_CONSIDER_THREADING>
100a3f31c:     	ldr	x25, [sp, #0x98]
100a3f320:     	ldp	x22, x26, [sp, #0x68]
100a3f324:     	ldp	x21, x27, [sp, #0x50]
100a3f328:     	ldr	x28, [sp, #0x60]
100a3f32c:     	tbnz	w0, #0x0, 0x100a3e2ac <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0xa50>
100a3f330:     	b	0x100a3fe18 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x25bc>
100a3f334:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3f338:     	ldr	x1, [x8, #0x7a0]
100a3f33c:     	ldr	x0, [sp, #0xa0]
100a3f340:     	bl	0x10240e0dc <_DICT_COPY>
100a3f344:     	b	0x100a3f208 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x19ac>
100a3f348:     	ldur	x8, [x20, #0x60]
100a3f34c:     	stur	x8, [x29, #-0xa0]
100a3f350:     	mov	w19, #0x28              ; =40
100a3f354:     	ldp	x10, x11, [sp, #0x80]
100a3f358:     	mov	x1, x28
100a3f35c:     	ldp	x8, x9, [x20, #0x68]
100a3f360:     	stp	xzr, xzr, [x20, #0x68]
100a3f364:     	stur	xzr, [x20, #0x60]
100a3f368:     	str	x9, [sp, #0xe0]
100a3f36c:     	stp	x8, xzr, [x29, #-0x98]
100a3f370:     	ldur	q0, [x29, #-0xa0]
100a3f374:     	str	q0, [sp, #0xd0]
100a3f378:     	stp	xzr, xzr, [x29, #-0xa0]
100a3f37c:     	b	0x100a3f4b8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1c5c>
100a3f380:     	ldur	x8, [x20, #0x60]
100a3f384:     	stur	x8, [x29, #-0xa0]
100a3f388:     	mov	w19, #0x2a              ; =42
100a3f38c:     	b	0x100a3f354 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1af8>
100a3f390:     	ldur	x8, [x20, #0x60]
100a3f394:     	stur	x8, [x29, #-0xa0]
100a3f398:     	mov	w19, #0x2b              ; =43
100a3f39c:     	b	0x100a3f3ac <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1b50>
100a3f3a0:     	ldur	x8, [x20, #0x60]
100a3f3a4:     	stur	x8, [x29, #-0xa0]
100a3f3a8:     	mov	w19, #0x2c              ; =44
100a3f3ac:     	mov	x1, x23
100a3f3b0:     	ldp	x10, x11, [sp, #0x80]
100a3f3b4:     	b	0x100a3f35c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1b00>
100a3f3b8:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100a3f3bc:     	add	x0, x0, #0x9c7
100a3f3c0:     	mov	x1, x27
100a3f3c4:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100a3f3c8:     	mov	x0, x20
100a3f3cc:     	bl	0x100a400bc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a3f3d0:     	tbz	w0, #0x0, 0x100a3f474 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1c18>
100a3f3d4:     	cbz	x24, 0x100a3f3fc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1ba0>
100a3f3d8:     	mov	x9, x24
100a3f3dc:     	ldr	x8, [x24]
100a3f3e0:     	subs	x8, x8, #0x1
100a3f3e4:     	str	x8, [x24]
100a3f3e8:     	b.ne	0x100a3f3fc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1ba0>
100a3f3ec:     	ldr	x8, [x9, #0x8]
100a3f3f0:     	ldr	x8, [x8, #0x30]
100a3f3f4:     	mov	x0, x24
100a3f3f8:     	blr	x8
100a3f3fc:     	ldr	x8, [x27]
100a3f400:     	subs	x8, x8, #0x1
100a3f404:     	str	x8, [x27]
100a3f408:     	b.ne	0x100a3f41c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1bc0>
100a3f40c:     	ldr	x8, [x27, #0x8]
100a3f410:     	ldr	x8, [x8, #0x30]
100a3f414:     	mov	x0, x27
100a3f418:     	blr	x8
100a3f41c:     	ldr	x1, [sp, #0xa8]
100a3f420:     	cbz	x1, 0x100a3f584 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1d28>
100a3f424:     	mov	x0, x20
100a3f428:     	bl	0x10240df2c <_DICT_ITERVALUES>
100a3f42c:     	mov	x23, x0
100a3f430:     	mov	x0, x20
100a3f434:     	mov	x1, x23
100a3f438:     	bl	0x102412794 <_MAKE_LIST>
100a3f43c:     	mov	x19, x0
100a3f440:     	ldr	x8, [x23]
100a3f444:     	subs	x8, x8, #0x1
100a3f448:     	str	x8, [x23]
100a3f44c:     	ldr	x27, [sp, #0x90]
100a3f450:     	b.ne	0x100a3f464 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1c08>
100a3f454:     	ldr	x8, [x23, #0x8]
100a3f458:     	ldr	x8, [x8, #0x30]
100a3f45c:     	mov	x0, x23
100a3f460:     	blr	x8
100a3f464:     	cbz	x19, 0x100a3f5e0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1d84>
100a3f468:     	ldr	x25, [sp, #0x98]
100a3f46c:     	ldr	x22, [sp, #0xa8]
100a3f470:     	b	0x100a3db68 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x30c>
100a3f474:     	ldr	q0, [x20, #0x60]
100a3f478:     	stur	q0, [x29, #-0xa0]
100a3f47c:     	ldr	x8, [x20, #0x70]
100a3f480:     	stur	x8, [x29, #-0x90]
100a3f484:     	stp	xzr, xzr, [x20, #0x68]
100a3f488:     	stur	xzr, [x20, #0x60]
100a3f48c:     	mov	w19, #0x27              ; =39
100a3f490:     	ldur	q0, [x29, #-0xa0]
100a3f494:     	str	q0, [sp, #0xd0]
100a3f498:     	ldur	x8, [x29, #-0x90]
100a3f49c:     	str	x8, [sp, #0xe0]
100a3f4a0:     	stp	xzr, xzr, [x29, #-0x98]
100a3f4a4:     	stur	xzr, [x29, #-0xa0]
100a3f4a8:     	ldp	x10, x11, [sp, #0x80]
100a3f4ac:     	str	x24, [sp, #0x78]
100a3f4b0:     	cbz	x24, 0x100a3f568 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1d0c>
100a3f4b4:     	mov	x1, x28
100a3f4b8:     	ldr	x25, [sp, #0x78]
100a3f4bc:     	ldr	x8, [x25]
100a3f4c0:     	subs	x8, x8, #0x1
100a3f4c4:     	str	x8, [x25]
100a3f4c8:     	b.ne	0x100a3f4fc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1ca0>
100a3f4cc:     	ldr	x8, [x25, #0x8]
100a3f4d0:     	ldr	x8, [x8, #0x30]
100a3f4d4:     	mov	x24, x10
100a3f4d8:     	mov	x23, x21
100a3f4dc:     	mov	x21, x11
100a3f4e0:     	mov	x28, x1
100a3f4e4:     	mov	x0, x25
100a3f4e8:     	blr	x8
100a3f4ec:     	mov	x1, x28
100a3f4f0:     	mov	x11, x21
100a3f4f4:     	mov	x21, x23
100a3f4f8:     	mov	x10, x24
100a3f4fc:     	mov	x9, x25
100a3f500:     	ldr	x8, [x27]
100a3f504:     	subs	x8, x8, #0x1
100a3f508:     	str	x8, [x27]
100a3f50c:     	b.ne	0x100a3f550 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1cf4>
100a3f510:     	ldr	x8, [x27, #0x8]
100a3f514:     	ldr	x8, [x8, #0x30]
100a3f518:     	mov	x25, x10
100a3f51c:     	mov	x23, x21
100a3f520:     	mov	x21, x11
100a3f524:     	mov	x24, x1
100a3f528:     	mov	x28, x22
100a3f52c:     	mov	x22, x9
100a3f530:     	mov	x0, x27
100a3f534:     	blr	x8
100a3f538:     	mov	x9, x22
100a3f53c:     	mov	x22, x28
100a3f540:     	mov	x1, x24
100a3f544:     	mov	x11, x21
100a3f548:     	mov	x21, x23
100a3f54c:     	mov	x10, x25
100a3f550:     	ldr	q0, [sp, #0xd0]
100a3f554:     	stur	q0, [x29, #-0xa0]
100a3f558:     	ldr	x8, [sp, #0xe0]
100a3f55c:     	stur	x8, [x29, #-0x90]
100a3f560:     	ldr	x27, [sp, #0x90]
100a3f564:     	b	0x100a3de5c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x600>
100a3f568:     	mov	x9, #0x0                ; =0
100a3f56c:     	mov	x1, x28
100a3f570:     	ldr	x8, [x27]
100a3f574:     	subs	x8, x8, #0x1
100a3f578:     	str	x8, [x27]
100a3f57c:     	b.ne	0x100a3f550 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1cf4>
100a3f580:     	b	0x100a3f510 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1cb4>
100a3f584:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3f588:     	ldr	x2, [x8, #0x7a8]
100a3f58c:     	sub	x1, x29, #0xa0
100a3f590:     	mov	x0, x20
100a3f594:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a3f598:     	ldur	x8, [x29, #-0xa0]
100a3f59c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3f5a0:     	ldr	x9, [x9, #0x388]
100a3f5a4:     	cmp	x8, x9
100a3f5a8:     	ldr	x27, [sp, #0x90]
100a3f5ac:     	b.eq	0x100a3f5cc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1d70>
100a3f5b0:     	cbz	x8, 0x100a3f5cc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1d70>
100a3f5b4:     	sub	x8, x29, #0xa0
100a3f5b8:     	sub	x1, x29, #0xa0
100a3f5bc:     	orr	x2, x8, #0x8
100a3f5c0:     	add	x3, x8, #0x10
100a3f5c4:     	mov	x0, x20
100a3f5c8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a3f5cc:     	ldur	x1, [x29, #-0x98]
100a3f5d0:     	ldr	x0, [x20, #0x140]
100a3f5d4:     	bl	0x100a3bd60 <_CHAIN_EXCEPTION>
100a3f5d8:     	str	xzr, [sp, #0xa8]
100a3f5dc:     	b	0x100a3f5f8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1d9c>
100a3f5e0:     	ldr	q0, [x20, #0x60]
100a3f5e4:     	stur	q0, [x29, #-0xa0]
100a3f5e8:     	ldr	x8, [x20, #0x70]
100a3f5ec:     	stur	x8, [x29, #-0x90]
100a3f5f0:     	stp	xzr, xzr, [x20, #0x68]
100a3f5f4:     	stur	xzr, [x20, #0x60]
100a3f5f8:     	mov	w19, #0x47              ; =71
100a3f5fc:     	ldp	x10, x11, [sp, #0x80]
100a3f600:     	mov	x1, x28
100a3f604:     	mov	x9, x24
100a3f608:     	b	0x100a3de5c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x600>
100a3f60c:     	ldr	x20, [sp, #0xa0]
100a3f610:     	ldur	x8, [x20, #0x60]
100a3f614:     	stur	x8, [x29, #-0xa0]
100a3f618:     	mov	w19, #0x2e              ; =46
100a3f61c:     	ldp	x27, x1, [sp, #0x58]
100a3f620:     	ldp	x10, x11, [sp, #0x80]
100a3f624:     	ldp	x22, x26, [sp, #0x68]
100a3f628:     	ldr	x21, [sp, #0x50]
100a3f62c:     	b	0x100a3f35c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1b00>
100a3f630:     	ldr	x9, [sp, #0xa0]
100a3f634:     	ldr	q0, [x9, #0x60]
100a3f638:     	stur	q0, [x29, #-0xa0]
100a3f63c:     	ldr	x8, [x9, #0x70]
100a3f640:     	stur	x8, [x29, #-0x90]
100a3f644:     	stp	xzr, xzr, [x9, #0x68]
100a3f648:     	stur	xzr, [x9, #0x60]
100a3f64c:     	mov	w19, #0x35              ; =53
100a3f650:     	b	0x100a3f95c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2100>
100a3f654:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100a3f658:     	ldr	x9, [sp, #0xa0]
100a3f65c:     	ldr	q0, [x9, #0x60]
100a3f660:     	stur	q0, [x29, #-0xa0]
100a3f664:     	ldr	x8, [x9, #0x70]
100a3f668:     	stur	x8, [x29, #-0x90]
100a3f66c:     	stp	xzr, xzr, [x9, #0x68]
100a3f670:     	stur	xzr, [x9, #0x60]
100a3f674:     	mov	w19, #0x32              ; =50
100a3f678:     	ldr	x25, [sp, #0x70]
100a3f67c:     	b	0x100a3f95c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2100>
100a3f680:     	ldr	x9, [sp, #0xa0]
100a3f684:     	ldr	q0, [x9, #0x60]
100a3f688:     	stur	q0, [x29, #-0xa0]
100a3f68c:     	ldr	x8, [x9, #0x70]
100a3f690:     	stur	x8, [x29, #-0x90]
100a3f694:     	stp	xzr, xzr, [x9, #0x68]
100a3f698:     	stur	xzr, [x9, #0x60]
100a3f69c:     	b	0x100a3f958 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x20fc>
100a3f6a0:     	ldr	x9, [sp, #0xa0]
100a3f6a4:     	ldr	q0, [x9, #0x60]
100a3f6a8:     	stur	q0, [x29, #-0xa0]
100a3f6ac:     	ldr	x8, [x9, #0x70]
100a3f6b0:     	stur	x8, [x29, #-0x90]
100a3f6b4:     	stp	xzr, xzr, [x9, #0x68]
100a3f6b8:     	stur	xzr, [x9, #0x60]
100a3f6bc:     	b	0x100a3f8b8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x205c>
100a3f6c0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3f6c4:     	ldr	x2, [x8, #0x758]
100a3f6c8:     	sub	x1, x29, #0xa0
100a3f6cc:     	ldr	x0, [sp, #0xa0]
100a3f6d0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a3f6d4:     	ldur	x8, [x29, #-0xa0]
100a3f6d8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3f6dc:     	ldr	x9, [x9, #0x388]
100a3f6e0:     	cmp	x8, x9
100a3f6e4:     	b.eq	0x100a3f704 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1ea8>
100a3f6e8:     	cbz	x8, 0x100a3f704 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1ea8>
100a3f6ec:     	sub	x8, x29, #0xa0
100a3f6f0:     	sub	x1, x29, #0xa0
100a3f6f4:     	orr	x2, x8, #0x8
100a3f6f8:     	add	x3, x8, #0x10
100a3f6fc:     	ldr	x0, [sp, #0xa0]
100a3f700:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a3f704:     	ldur	x24, [x29, #-0x98]
100a3f708:     	ldr	x8, [sp, #0xa0]
100a3f70c:     	ldr	x27, [x8, #0x140]
100a3f710:     	mov	w19, #0x32              ; =50
100a3f714:     	cmp	x27, x24
100a3f718:     	b.eq	0x100a3f678 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1e1c>
100a3f71c:     	cbz	x27, 0x100a3f678 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1e1c>
100a3f720:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3f724:     	ldr	x8, [x8, #0x388]
100a3f728:     	cmp	x27, x8
100a3f72c:     	b.eq	0x100a3f678 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1e1c>
100a3f730:     	mov	x0, x27
100a3f734:     	mov	x8, x0
100a3f738:     	ldr	x0, [x0, #0x30]
100a3f73c:     	cbz	x0, 0x100a3f768 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1f0c>
100a3f740:     	cmp	x0, x24
100a3f744:     	b.ne	0x100a3f734 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1ed8>
100a3f748:     	str	xzr, [x8, #0x30]
100a3f74c:     	ldr	x8, [x0]
100a3f750:     	subs	x8, x8, #0x1
100a3f754:     	str	x8, [x0]
100a3f758:     	b.ne	0x100a3f768 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1f0c>
100a3f75c:     	ldr	x8, [x0, #0x8]
100a3f760:     	ldr	x8, [x8, #0x30]
100a3f764:     	blr	x8
100a3f768:     	ldr	x8, [x27]
100a3f76c:     	add	x8, x8, #0x1
100a3f770:     	str	x8, [x27]
100a3f774:     	ldr	x0, [x24, #0x30]
100a3f778:     	str	x27, [x24, #0x30]
100a3f77c:     	cbz	x0, 0x100a3f79c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1f40>
100a3f780:     	ldr	x8, [x0]
100a3f784:     	subs	x8, x8, #0x1
100a3f788:     	str	x8, [x0]
100a3f78c:     	b.ne	0x100a3f79c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1f40>
100a3f790:     	ldr	x8, [x0, #0x8]
100a3f794:     	ldr	x8, [x8, #0x30]
100a3f798:     	blr	x8
100a3f79c:     	mov	w19, #0x32              ; =50
100a3f7a0:     	mov	x28, x20
100a3f7a4:     	str	x20, [sp, #0x88]
100a3f7a8:     	ldur	q0, [x29, #-0xa0]
100a3f7ac:     	stur	q0, [x29, #-0xc0]
100a3f7b0:     	ldur	x8, [x29, #-0x90]
100a3f7b4:     	stur	x8, [x29, #-0xb0]
100a3f7b8:     	stp	xzr, xzr, [x29, #-0x98]
100a3f7bc:     	stur	xzr, [x29, #-0xa0]
100a3f7c0:     	ldr	x20, [sp, #0x88]
100a3f7c4:     	cbnz	x28, 0x100a3f97c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2120>
100a3f7c8:     	b	0x100a3f9a0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2144>
100a3f7cc:     	ldr	x9, [sp, #0xa0]
100a3f7d0:     	ldr	q0, [x9, #0x60]
100a3f7d4:     	stur	q0, [x29, #-0xa0]
100a3f7d8:     	ldr	x8, [x9, #0x70]
100a3f7dc:     	stur	x8, [x29, #-0x90]
100a3f7e0:     	stp	xzr, xzr, [x9, #0x68]
100a3f7e4:     	stur	xzr, [x9, #0x60]
100a3f7e8:     	stur	x8, [x29, #-0x70]
100a3f7ec:     	ldur	q0, [x29, #-0xa0]
100a3f7f0:     	stur	q0, [x29, #-0x80]
100a3f7f4:     	b	0x100a3f948 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x20ec>
100a3f7f8:     	ldr	x9, [sp, #0xa0]
100a3f7fc:     	ldr	q0, [x9, #0x60]
100a3f800:     	stur	q0, [x29, #-0xa0]
100a3f804:     	ldr	x8, [x9, #0x70]
100a3f808:     	stur	x8, [x29, #-0x90]
100a3f80c:     	stp	xzr, xzr, [x9, #0x68]
100a3f810:     	stur	xzr, [x9, #0x60]
100a3f814:     	mov	w19, #0x38              ; =56
100a3f818:     	b	0x100a3f95c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2100>
100a3f81c:     	ldr	x9, [sp, #0xa0]
100a3f820:     	ldr	q0, [x9, #0x60]
100a3f824:     	stur	q0, [x29, #-0xa0]
100a3f828:     	ldr	x8, [x9, #0x70]
100a3f82c:     	stur	x8, [x29, #-0x90]
100a3f830:     	stp	xzr, xzr, [x9, #0x68]
100a3f834:     	stur	xzr, [x9, #0x60]
100a3f838:     	mov	w19, #0x36              ; =54
100a3f83c:     	b	0x100a3f95c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2100>
100a3f840:     	ldr	x8, [x19]
100a3f844:     	subs	x8, x8, #0x1
100a3f848:     	str	x8, [x19]
100a3f84c:     	b.ne	0x100a3f860 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2004>
100a3f850:     	ldr	x8, [x19, #0x8]
100a3f854:     	ldr	x8, [x8, #0x30]
100a3f858:     	mov	x0, x19
100a3f85c:     	blr	x8
100a3f860:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3f864:     	ldr	x2, [x8, #0x768]
100a3f868:     	sub	x1, x29, #0xa0
100a3f86c:     	ldr	x0, [sp, #0xa0]
100a3f870:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a3f874:     	ldur	x8, [x29, #-0xa0]
100a3f878:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3f87c:     	ldr	x9, [x9, #0x388]
100a3f880:     	cmp	x8, x9
100a3f884:     	b.eq	0x100a3f8a4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2048>
100a3f888:     	cbz	x8, 0x100a3f8a4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2048>
100a3f88c:     	sub	x8, x29, #0xa0
100a3f890:     	sub	x1, x29, #0xa0
100a3f894:     	orr	x2, x8, #0x8
100a3f898:     	add	x3, x8, #0x10
100a3f89c:     	ldr	x0, [sp, #0xa0]
100a3f8a0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a3f8a4:     	ldur	x1, [x29, #-0x98]
100a3f8a8:     	ldr	x8, [sp, #0xa0]
100a3f8ac:     	ldr	x0, [x8, #0x140]
100a3f8b0:     	bl	0x100a3bd60 <_CHAIN_EXCEPTION>
100a3f8b4:     	str	xzr, [sp, #0x80]
100a3f8b8:     	mov	w19, #0x3b              ; =59
100a3f8bc:     	str	x24, [sp, #0x90]
100a3f8c0:     	b	0x100a3f95c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2100>
100a3f8c4:     	ldr	x9, [sp, #0xa0]
100a3f8c8:     	ldr	q0, [x9, #0x60]
100a3f8cc:     	stur	q0, [x29, #-0xa0]
100a3f8d0:     	ldr	x8, [x9, #0x70]
100a3f8d4:     	stp	xzr, xzr, [x9, #0x68]
100a3f8d8:     	stur	xzr, [x9, #0x60]
100a3f8dc:     	stur	x8, [x29, #-0x70]
100a3f8e0:     	ldur	q0, [x29, #-0xa0]
100a3f8e4:     	stur	q0, [x29, #-0x80]
100a3f8e8:     	stp	xzr, xzr, [x29, #-0x98]
100a3f8ec:     	stur	xzr, [x29, #-0xa0]
100a3f8f0:     	ldr	x8, [x26]
100a3f8f4:     	subs	x8, x8, #0x1
100a3f8f8:     	str	x8, [x26]
100a3f8fc:     	b.ne	0x100a3f910 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x20b4>
100a3f900:     	ldr	x8, [x26, #0x8]
100a3f904:     	ldr	x8, [x8, #0x30]
100a3f908:     	mov	x0, x26
100a3f90c:     	blr	x8
100a3f910:     	ldr	x8, [x19]
100a3f914:     	subs	x8, x8, #0x1
100a3f918:     	str	x8, [x19]
100a3f91c:     	b.ne	0x100a3f948 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x20ec>
100a3f920:     	cmp	w24, #0x0
100a3f924:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3f928:     	ldr	x8, [x8, #0x3a0]
100a3f92c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3f930:     	ldr	x9, [x9, #0x380]
100a3f934:     	csel	x8, x8, x9, ne
100a3f938:     	ldr	x8, [x8, #0x8]
100a3f93c:     	ldr	x8, [x8, #0x30]
100a3f940:     	mov	x0, x19
100a3f944:     	blr	x8
100a3f948:     	ldur	q0, [x29, #-0x80]
100a3f94c:     	stur	q0, [x29, #-0xa0]
100a3f950:     	ldur	x8, [x29, #-0x70]
100a3f954:     	stur	x8, [x29, #-0x90]
100a3f958:     	mov	w19, #0x33              ; =51
100a3f95c:     	ldur	q0, [x29, #-0xa0]
100a3f960:     	stur	q0, [x29, #-0xc0]
100a3f964:     	ldur	x8, [x29, #-0x90]
100a3f968:     	stur	x8, [x29, #-0xb0]
100a3f96c:     	stp	xzr, xzr, [x29, #-0x98]
100a3f970:     	stur	xzr, [x29, #-0xa0]
100a3f974:     	str	x25, [sp, #0x70]
100a3f978:     	mov	x28, x20
100a3f97c:     	ldr	x8, [x28]
100a3f980:     	subs	x8, x8, #0x1
100a3f984:     	str	x8, [x28]
100a3f988:     	b.ne	0x100a3f99c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2140>
100a3f98c:     	ldr	x8, [x28, #0x8]
100a3f990:     	ldr	x8, [x8, #0x30]
100a3f994:     	mov	x0, x28
100a3f998:     	blr	x8
100a3f99c:     	str	x20, [sp, #0x88]
100a3f9a0:     	ldr	x8, [x21]
100a3f9a4:     	subs	x8, x8, #0x1
100a3f9a8:     	str	x8, [x21]
100a3f9ac:     	b.ne	0x100a3f9c0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2164>
100a3f9b0:     	ldr	x8, [x21, #0x8]
100a3f9b4:     	ldr	x8, [x8, #0x30]
100a3f9b8:     	mov	x0, x21
100a3f9bc:     	blr	x8
100a3f9c0:     	ldur	q0, [x29, #-0xc0]
100a3f9c4:     	stur	q0, [x29, #-0xa0]
100a3f9c8:     	ldur	x8, [x29, #-0xb0]
100a3f9cc:     	stur	x8, [x29, #-0x90]
100a3f9d0:     	ldp	x26, x24, [sp, #0x70]
100a3f9d4:     	ldp	x21, x27, [sp, #0x50]
100a3f9d8:     	ldr	x20, [sp, #0xa0]
100a3f9dc:     	ldp	x28, x22, [sp, #0x60]
100a3f9e0:     	b	0x100a3f490 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1c34>
100a3f9e4:     	ldr	x9, [sp, #0xa0]
100a3f9e8:     	ldr	q0, [x9, #0x60]
100a3f9ec:     	stur	q0, [x29, #-0xa0]
100a3f9f0:     	ldr	x8, [x9, #0x70]
100a3f9f4:     	stur	x8, [x29, #-0x90]
100a3f9f8:     	stp	xzr, xzr, [x9, #0x68]
100a3f9fc:     	stur	xzr, [x9, #0x60]
100a3fa00:     	b	0x100a3fa58 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x21fc>
100a3fa04:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3fa08:     	ldr	x2, [x8, #0x758]
100a3fa0c:     	sub	x1, x29, #0xa0
100a3fa10:     	ldr	x0, [sp, #0xa0]
100a3fa14:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100a3fa18:     	ldur	x8, [x29, #-0xa0]
100a3fa1c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3fa20:     	ldr	x9, [x9, #0x388]
100a3fa24:     	cmp	x8, x9
100a3fa28:     	b.eq	0x100a3fa48 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x21ec>
100a3fa2c:     	cbz	x8, 0x100a3fa48 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x21ec>
100a3fa30:     	sub	x8, x29, #0xa0
100a3fa34:     	sub	x1, x29, #0xa0
100a3fa38:     	orr	x2, x8, #0x8
100a3fa3c:     	add	x3, x8, #0x10
100a3fa40:     	ldr	x0, [sp, #0xa0]
100a3fa44:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a3fa48:     	ldur	x1, [x29, #-0x98]
100a3fa4c:     	ldr	x8, [sp, #0xa0]
100a3fa50:     	ldr	x0, [x8, #0x140]
100a3fa54:     	bl	0x100a3bd60 <_CHAIN_EXCEPTION>
100a3fa58:     	ldur	q0, [x29, #-0xa0]
100a3fa5c:     	stur	q0, [x29, #-0x80]
100a3fa60:     	ldur	x8, [x29, #-0x90]
100a3fa64:     	stur	x8, [x29, #-0x70]
100a3fa68:     	stp	xzr, xzr, [x29, #-0x98]
100a3fa6c:     	stur	xzr, [x29, #-0xa0]
100a3fa70:     	ldr	x8, [x23]
100a3fa74:     	subs	x8, x8, #0x1
100a3fa78:     	str	x8, [x23]
100a3fa7c:     	b.eq	0x100a3faf0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2294>
100a3fa80:     	ldr	x8, [x20]
100a3fa84:     	subs	x8, x8, #0x1
100a3fa88:     	str	x8, [x20]
100a3fa8c:     	b.eq	0x100a3fb10 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x22b4>
100a3fa90:     	cbz	x24, 0x100a3fb24 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x22c8>
100a3fa94:     	ldr	x8, [x24]
100a3fa98:     	subs	x8, x8, #0x1
100a3fa9c:     	str	x8, [x24]
100a3faa0:     	b.ne	0x100a3fab4 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2258>
100a3faa4:     	ldr	x8, [x24, #0x8]
100a3faa8:     	ldr	x8, [x8, #0x30]
100a3faac:     	mov	x0, x24
100a3fab0:     	blr	x8
100a3fab4:     	ldur	q0, [x29, #-0x80]
100a3fab8:     	stur	q0, [x29, #-0xc0]
100a3fabc:     	ldur	x8, [x29, #-0x70]
100a3fac0:     	stur	x8, [x29, #-0xb0]
100a3fac4:     	stp	xzr, xzr, [x29, #-0x98]
100a3fac8:     	stur	xzr, [x29, #-0xa0]
100a3facc:     	ldr	x8, [x24]
100a3fad0:     	subs	x8, x8, #0x1
100a3fad4:     	str	x8, [x24]
100a3fad8:     	b.ne	0x100a3fb34 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x22d8>
100a3fadc:     	ldr	x8, [x24, #0x8]
100a3fae0:     	ldr	x8, [x8, #0x30]
100a3fae4:     	mov	x0, x24
100a3fae8:     	blr	x8
100a3faec:     	b	0x100a3fb34 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x22d8>
100a3faf0:     	ldr	x8, [x23, #0x8]
100a3faf4:     	ldr	x8, [x8, #0x30]
100a3faf8:     	mov	x0, x23
100a3fafc:     	blr	x8
100a3fb00:     	ldr	x8, [x20]
100a3fb04:     	subs	x8, x8, #0x1
100a3fb08:     	str	x8, [x20]
100a3fb0c:     	b.ne	0x100a3fa90 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2234>
100a3fb10:     	ldr	x8, [x20, #0x8]
100a3fb14:     	ldr	x8, [x8, #0x30]
100a3fb18:     	mov	x0, x20
100a3fb1c:     	blr	x8
100a3fb20:     	cbnz	x24, 0x100a3fa94 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2238>
100a3fb24:     	ldur	q0, [x29, #-0x80]
100a3fb28:     	stur	q0, [x29, #-0xc0]
100a3fb2c:     	ldur	x8, [x29, #-0x70]
100a3fb30:     	stur	x8, [x29, #-0xb0]
100a3fb34:     	ldur	q0, [x29, #-0xc0]
100a3fb38:     	stur	q0, [x29, #-0xa0]
100a3fb3c:     	ldur	x8, [x29, #-0xb0]
100a3fb40:     	stur	x8, [x29, #-0x90]
100a3fb44:     	ldr	x8, [x22]
100a3fb48:     	subs	x8, x8, #0x1
100a3fb4c:     	str	x8, [x22]
100a3fb50:     	b.ne	0x100a3fb64 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2308>
100a3fb54:     	ldr	x8, [x22, #0x8]
100a3fb58:     	ldr	x8, [x8, #0x30]
100a3fb5c:     	mov	x0, x22
100a3fb60:     	blr	x8
100a3fb64:     	mov	w19, #0x43              ; =67
100a3fb68:     	ldr	x8, [x21]
100a3fb6c:     	subs	x8, x8, #0x1
100a3fb70:     	str	x8, [x21]
100a3fb74:     	b.ne	0x100a3f9d0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2174>
100a3fb78:     	ldr	x8, [x21, #0x8]
100a3fb7c:     	ldr	x8, [x8, #0x30]
100a3fb80:     	mov	x0, x21
100a3fb84:     	blr	x8
100a3fb88:     	b	0x100a3f9d0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2174>
100a3fb8c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3fb90:     	ldr	x2, [x8, #0x768]
100a3fb94:     	sub	x1, x29, #0xa0
100a3fb98:     	ldr	x0, [sp, #0xa0]
100a3fb9c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a3fba0:     	ldur	x8, [x29, #-0xa0]
100a3fba4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3fba8:     	ldr	x9, [x9, #0x388]
100a3fbac:     	cmp	x8, x9
100a3fbb0:     	b.eq	0x100a3fbd0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2374>
100a3fbb4:     	cbz	x8, 0x100a3fbd0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2374>
100a3fbb8:     	sub	x8, x29, #0xa0
100a3fbbc:     	sub	x1, x29, #0xa0
100a3fbc0:     	orr	x2, x8, #0x8
100a3fbc4:     	add	x3, x8, #0x10
100a3fbc8:     	ldr	x0, [sp, #0xa0]
100a3fbcc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a3fbd0:     	ldur	x1, [x29, #-0x98]
100a3fbd4:     	ldr	x20, [sp, #0xa0]
100a3fbd8:     	ldr	x0, [x20, #0x140]
100a3fbdc:     	bl	0x100a3bd60 <_CHAIN_EXCEPTION>
100a3fbe0:     	str	xzr, [sp, #0x80]
100a3fbe4:     	b	0x100a3fc04 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x23a8>
100a3fbe8:     	ldr	x20, [sp, #0xa0]
100a3fbec:     	ldr	q0, [x20, #0x60]
100a3fbf0:     	stur	q0, [x29, #-0xa0]
100a3fbf4:     	ldr	x8, [x20, #0x70]
100a3fbf8:     	stur	x8, [x29, #-0x90]
100a3fbfc:     	stp	xzr, xzr, [x20, #0x68]
100a3fc00:     	stur	xzr, [x20, #0x60]
100a3fc04:     	mov	w19, #0x3c              ; =60
100a3fc08:     	ldp	x26, x24, [sp, #0x70]
100a3fc0c:     	ldp	x21, x27, [sp, #0x50]
100a3fc10:     	b	0x100a3f9dc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2180>
100a3fc14:     	ldr	x20, [sp, #0xa0]
100a3fc18:     	ldr	q0, [x20, #0x60]
100a3fc1c:     	stur	q0, [x29, #-0xa0]
100a3fc20:     	ldr	x8, [x20, #0x70]
100a3fc24:     	stur	x8, [x29, #-0x90]
100a3fc28:     	stp	xzr, xzr, [x20, #0x68]
100a3fc2c:     	stur	xzr, [x20, #0x60]
100a3fc30:     	mov	w19, #0x3e              ; =62
100a3fc34:     	b	0x100a3fc08 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x23ac>
100a3fc38:     	ldr	x20, [sp, #0xa0]
100a3fc3c:     	ldr	q0, [x20, #0x60]
100a3fc40:     	stur	q0, [x29, #-0xa0]
100a3fc44:     	ldr	x8, [x20, #0x70]
100a3fc48:     	stur	x8, [x29, #-0x90]
100a3fc4c:     	stp	xzr, xzr, [x20, #0x68]
100a3fc50:     	stur	xzr, [x20, #0x60]
100a3fc54:     	mov	w19, #0x42              ; =66
100a3fc58:     	b	0x100a3fc08 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x23ac>
100a3fc5c:     	ldr	x9, [sp, #0xa0]
100a3fc60:     	ldr	q0, [x9, #0x60]
100a3fc64:     	stur	q0, [x29, #-0xa0]
100a3fc68:     	ldr	x8, [x9, #0x70]
100a3fc6c:     	stur	x8, [x29, #-0x90]
100a3fc70:     	stp	xzr, xzr, [x9, #0x68]
100a3fc74:     	stur	xzr, [x9, #0x60]
100a3fc78:     	mov	w19, #0x31              ; =49
100a3fc7c:     	b	0x100a3f7a8 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1f4c>
100a3fc80:     	ldr	x9, [sp, #0xa0]
100a3fc84:     	ldr	q0, [x9, #0x60]
100a3fc88:     	stur	q0, [x29, #-0xa0]
100a3fc8c:     	ldr	x8, [x9, #0x70]
100a3fc90:     	stur	x8, [x29, #-0x90]
100a3fc94:     	stp	xzr, xzr, [x9, #0x68]
100a3fc98:     	stur	xzr, [x9, #0x60]
100a3fc9c:     	mov	w19, #0x45              ; =69
100a3fca0:     	ldr	x8, [x21]
100a3fca4:     	subs	x8, x8, #0x1
100a3fca8:     	str	x8, [x21]
100a3fcac:     	b.ne	0x100a3f9d0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2174>
100a3fcb0:     	b	0x100a3fb78 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x231c>
100a3fcb4:     	ldr	x19, [sp, #0xa0]
100a3fcb8:     	str	xzr, [x19, #0x90]
100a3fcbc:     	mov	x0, x19
100a3fcc0:     	bl	0x100a418b4 <_SET_CURRENT_EXCEPTION_TYPE0>
100a3fcc4:     	ldr	x8, [x19, #0x60]
100a3fcc8:     	stur	x8, [x29, #-0xa0]
100a3fccc:     	ldr	x8, [sp, #0xa0]
100a3fcd0:     	ldur	q0, [x8, #0x68]
100a3fcd4:     	stur	q0, [x29, #-0x98]
100a3fcd8:     	stp	xzr, xzr, [x8, #0x60]
100a3fcdc:     	stur	xzr, [x8, #0x70]
100a3fce0:     	mov	w19, #0x31              ; =49
100a3fce4:     	str	x24, [sp, #0x90]
100a3fce8:     	b	0x100a3f95c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2100>
100a3fcec:     	ldr	x9, [sp, #0xa0]
100a3fcf0:     	ldr	q0, [x9, #0x60]
100a3fcf4:     	stur	q0, [x29, #-0xa0]
100a3fcf8:     	ldr	x8, [x9, #0x70]
100a3fcfc:     	stur	x8, [x29, #-0x90]
100a3fd00:     	stp	xzr, xzr, [x9, #0x68]
100a3fd04:     	stur	xzr, [x9, #0x60]
100a3fd08:     	ldr	x8, [x21]
100a3fd0c:     	subs	x8, x8, #0x1
100a3fd10:     	str	x8, [x21]
100a3fd14:     	b.eq	0x100a3fe3c <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x25e0>
100a3fd18:     	mov	w19, #0x41              ; =65
100a3fd1c:     	b	0x100a3f9d0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2174>
100a3fd20:     	ldr	x9, [sp, #0xa0]
100a3fd24:     	ldr	q0, [x9, #0x60]
100a3fd28:     	stur	q0, [x29, #-0xa0]
100a3fd2c:     	ldr	x8, [x9, #0x70]
100a3fd30:     	stur	x8, [x29, #-0x90]
100a3fd34:     	stp	xzr, xzr, [x9, #0x68]
100a3fd38:     	stur	xzr, [x9, #0x60]
100a3fd3c:     	mov	x24, x28
100a3fd40:     	b	0x100a3fa58 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x21fc>
100a3fd44:     	ldr	x9, [sp, #0xa0]
100a3fd48:     	ldr	q0, [x9, #0x60]
100a3fd4c:     	stur	q0, [x29, #-0xa0]
100a3fd50:     	ldr	x8, [x9, #0x70]
100a3fd54:     	stur	x8, [x29, #-0x90]
100a3fd58:     	stp	xzr, xzr, [x9, #0x68]
100a3fd5c:     	stur	xzr, [x9, #0x60]
100a3fd60:     	mov	w19, #0x43              ; =67
100a3fd64:     	ldr	x8, [x21]
100a3fd68:     	subs	x8, x8, #0x1
100a3fd6c:     	str	x8, [x21]
100a3fd70:     	b.ne	0x100a3f9d0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2174>
100a3fd74:     	b	0x100a3fb78 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x231c>
100a3fd78:     	ldr	x8, [x21]
100a3fd7c:     	subs	x8, x8, #0x1
100a3fd80:     	str	x8, [x21]
100a3fd84:     	b.ne	0x100a3fd98 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x253c>
100a3fd88:     	ldr	x8, [x21, #0x8]
100a3fd8c:     	ldr	x8, [x8, #0x30]
100a3fd90:     	mov	x0, x21
100a3fd94:     	blr	x8
100a3fd98:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a3fd9c:     	ldr	x2, [x8, #0x7a8]
100a3fda0:     	sub	x1, x29, #0xa0
100a3fda4:     	ldr	x0, [sp, #0xa0]
100a3fda8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a3fdac:     	ldur	x8, [x29, #-0xa0]
100a3fdb0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a3fdb4:     	ldr	x9, [x9, #0x388]
100a3fdb8:     	cmp	x8, x9
100a3fdbc:     	b.eq	0x100a3fddc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2580>
100a3fdc0:     	cbz	x8, 0x100a3fddc <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2580>
100a3fdc4:     	sub	x8, x29, #0xa0
100a3fdc8:     	sub	x1, x29, #0xa0
100a3fdcc:     	orr	x2, x8, #0x8
100a3fdd0:     	add	x3, x8, #0x10
100a3fdd4:     	ldr	x0, [sp, #0xa0]
100a3fdd8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a3fddc:     	ldur	x1, [x29, #-0x98]
100a3fde0:     	ldr	x20, [sp, #0xa0]
100a3fde4:     	ldr	x0, [x20, #0x140]
100a3fde8:     	bl	0x100a3bd60 <_CHAIN_EXCEPTION>
100a3fdec:     	mov	w19, #0x41              ; =65
100a3fdf0:     	b	0x100a3fc08 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x23ac>
100a3fdf4:     	ldr	x20, [sp, #0xa0]
100a3fdf8:     	ldr	q0, [x20, #0x60]
100a3fdfc:     	stur	q0, [x29, #-0xa0]
100a3fe00:     	ldr	x8, [x20, #0x70]
100a3fe04:     	stur	x8, [x29, #-0x90]
100a3fe08:     	stp	xzr, xzr, [x20, #0x68]
100a3fe0c:     	stur	xzr, [x20, #0x60]
100a3fe10:     	mov	w19, #0x41              ; =65
100a3fe14:     	b	0x100a3fc08 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x23ac>
100a3fe18:     	ldr	q0, [x20, #0x60]
100a3fe1c:     	stur	q0, [x29, #-0xa0]
100a3fe20:     	ldr	x8, [x20, #0x70]
100a3fe24:     	stur	x8, [x29, #-0x90]
100a3fe28:     	stp	xzr, xzr, [x20, #0x68]
100a3fe2c:     	stur	xzr, [x20, #0x60]
100a3fe30:     	mov	w19, #0x27              ; =39
100a3fe34:     	ldr	x24, [sp, #0x78]
100a3fe38:     	b	0x100a3f490 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x1c34>
100a3fe3c:     	ldr	x8, [x21, #0x8]
100a3fe40:     	ldr	x8, [x8, #0x30]
100a3fe44:     	mov	x0, x21
100a3fe48:     	blr	x8
100a3fe4c:     	mov	w19, #0x41              ; =65
100a3fe50:     	b	0x100a3f9d0 <_impl_backend$services$custom_provider_video_contracts$$$function__5_contract_entries+0x2174>

0000000100a424c4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts>:
100a424c4:     	sub	sp, sp, #0xe0
100a424c8:     	stp	x28, x27, [sp, #0x80]
100a424cc:     	stp	x26, x25, [sp, #0x90]
100a424d0:     	stp	x24, x23, [sp, #0xa0]
100a424d4:     	stp	x22, x21, [sp, #0xb0]
100a424d8:     	stp	x20, x19, [sp, #0xc0]
100a424dc:     	stp	x29, x30, [sp, #0xd0]
100a424e0:     	add	x29, sp, #0xd0
100a424e4:     	mov	x20, x0
100a424e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a424ec:     	ldr	x8, [x8, #0x10]
100a424f0:     	ldr	x8, [x8]
100a424f4:     	stur	x8, [x29, #-0x58]
100a424f8:     	ldr	x19, [x2]
100a424fc:     	stp	xzr, xzr, [sp, #0x40]
100a42500:     	str	xzr, [sp, #0x50]
100a42504:     	adrp	x27, 0x10260f000 <__MergedGlobals.122+0x600>
100a42508:     	ldr	x21, [x27, #0x660]
100a4250c:     	cbz	x21, 0x100a4254c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x88>
100a42510:     	ldr	x8, [x21]
100a42514:     	cmp	x8, #0x2
100a42518:     	b.lt	0x100a42528 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x64>
100a4251c:     	sub	x8, x8, #0x1
100a42520:     	str	x8, [x21]
100a42524:     	b	0x100a4254c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x88>
100a42528:     	ldr	x9, [x21, #0x10]
100a4252c:     	cbz	x9, 0x100a42574 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xb0>
100a42530:     	subs	x8, x8, #0x1
100a42534:     	str	x8, [x21]
100a42538:     	b.ne	0x100a4254c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x88>
100a4253c:     	ldr	x8, [x21, #0x8]
100a42540:     	ldr	x8, [x8, #0x30]
100a42544:     	mov	x0, x21
100a42548:     	blr	x8
100a4254c:     	adrp	x22, 0x10260f000 <__MergedGlobals.122+0x600>
100a42550:     	add	x22, x22, #0x5e8
100a42554:     	ldr	x1, [x22]
100a42558:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a4255c:     	ldr	x2, [x8, #0xc00]
100a42560:     	mov	x0, x20
100a42564:     	mov	w3, #0x20               ; =32
100a42568:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a4256c:     	mov	x21, x0
100a42570:     	str	x0, [x22, #0x78]
100a42574:     	ldr	x9, [x20, #0x38]
100a42578:     	add	x10, x21, #0x58
100a4257c:     	ldr	x8, [x9, #0x8]
100a42580:     	str	x8, [x21, #0x88]
100a42584:     	str	x10, [x9, #0x8]
100a42588:     	cbz	x8, 0x100a425d4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x110>
100a4258c:     	ldrb	w9, [x8, #0x45]
100a42590:     	cmp	w9, #0x1
100a42594:     	b.eq	0x100a425b4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xf0>
100a42598:     	ldr	x9, [x8, #0x38]
100a4259c:     	ldr	x10, [x8, #0x20]
100a425a0:     	ldrsw	x11, [x10, #0xa8]
100a425a4:     	add	x10, x10, x11, lsl #1
100a425a8:     	add	x10, x10, #0xb8
100a425ac:     	cmp	x9, x10
100a425b0:     	b.lo	0x100a425d4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x110>
100a425b4:     	ldr	x9, [x21, #0x80]
100a425b8:     	cbz	x9, 0x100a425d4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x110>
100a425bc:     	ldr	x8, [x8, #0x28]
100a425c0:     	str	x8, [x9, #0x10]
100a425c4:     	cbz	x8, 0x100a425d4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x110>
100a425c8:     	ldr	x9, [x8]
100a425cc:     	add	x9, x9, #0x1
100a425d0:     	str	x9, [x8]
100a425d4:     	str	wzr, [x21, #0x40]
100a425d8:     	ldr	x8, [x21]
100a425dc:     	add	x8, x8, #0x1
100a425e0:     	str	x8, [x21]
100a425e4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a425e8:     	ldr	x1, [x8, #0x7d0]
100a425ec:     	mov	x0, x19
100a425f0:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100a425f4:     	cbz	w0, 0x100a4262c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x168>
100a425f8:     	cmn	w0, #0x1
100a425fc:     	b.ne	0x100a42710 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x24c>
100a42600:     	mov	x24, #0x0               ; =0
100a42604:     	mov	x23, #0x0               ; =0
100a42608:     	mov	x22, #0x0               ; =0
100a4260c:     	ldr	q0, [x20, #0x60]
100a42610:     	str	q0, [sp, #0x40]
100a42614:     	ldr	x8, [x20, #0x70]
100a42618:     	str	x8, [sp, #0x50]
100a4261c:     	stp	xzr, xzr, [x20, #0x68]
100a42620:     	str	xzr, [x20, #0x60]
100a42624:     	mov	w1, #0x4c               ; =76
100a42628:     	b	0x100a428bc <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x3f8>
100a4262c:     	mov	x0, x20
100a42630:     	mov	x1, #0x0                ; =0
100a42634:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100a42638:     	mov	x25, x0
100a4263c:     	mov	x24, #0x0               ; =0
100a42640:     	mov	x23, #0x0               ; =0
100a42644:     	mov	x22, #0x0               ; =0
100a42648:     	ldr	x8, [x20, #0x38]
100a4264c:     	ldr	x9, [x8, #0x8]
100a42650:     	ldp	x20, x9, [x9, #0x28]
100a42654:     	str	x9, [x8, #0x8]
100a42658:     	mov	w8, #-0x1               ; =-1
100a4265c:     	str	w8, [x20, #0x40]
100a42660:     	ldr	x0, [x20, #0x10]
100a42664:     	cbz	x0, 0x100a4267c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x1b8>
100a42668:     	str	xzr, [x20, #0x10]
100a4266c:     	ldr	x8, [x0]
100a42670:     	subs	x8, x8, #0x1
100a42674:     	str	x8, [x0]
100a42678:     	b.eq	0x100a42878 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x3b4>
100a4267c:     	ldr	x8, [x20]
100a42680:     	subs	x8, x8, #0x1
100a42684:     	str	x8, [x20]
100a42688:     	b.ne	0x100a4269c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x1d8>
100a4268c:     	ldr	x8, [x20, #0x8]
100a42690:     	ldr	x8, [x8, #0x30]
100a42694:     	mov	x0, x20
100a42698:     	blr	x8
100a4269c:     	str	xzr, [x20, #0x88]
100a426a0:     	cbz	x22, 0x100a426c4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x200>
100a426a4:     	ldr	x8, [x22]
100a426a8:     	subs	x8, x8, #0x1
100a426ac:     	str	x8, [x22]
100a426b0:     	b.ne	0x100a426c4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x200>
100a426b4:     	ldr	x8, [x22, #0x8]
100a426b8:     	ldr	x8, [x8, #0x30]
100a426bc:     	mov	x0, x22
100a426c0:     	blr	x8
100a426c4:     	cbz	x23, 0x100a426e8 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x224>
100a426c8:     	ldr	x8, [x23]
100a426cc:     	subs	x8, x8, #0x1
100a426d0:     	str	x8, [x23]
100a426d4:     	b.ne	0x100a426e8 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x224>
100a426d8:     	ldr	x8, [x23, #0x8]
100a426dc:     	ldr	x8, [x8, #0x30]
100a426e0:     	mov	x0, x23
100a426e4:     	blr	x8
100a426e8:     	cbz	x24, 0x100a42ae4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x620>
100a426ec:     	ldr	x8, [x24]
100a426f0:     	subs	x8, x8, #0x1
100a426f4:     	str	x8, [x24]
100a426f8:     	b.ne	0x100a42ae4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x620>
100a426fc:     	ldr	x8, [x24, #0x8]
100a42700:     	ldr	x8, [x8, #0x30]
100a42704:     	mov	x0, x24
100a42708:     	blr	x8
100a4270c:     	b	0x100a42ae4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x620>
100a42710:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a42714:     	ldr	x0, [x8, #0xc08]
100a42718:     	ldr	x22, [x0, #0x20]
100a4271c:     	ldrb	w8, [x22, #0xa]
100a42720:     	cbz	w8, 0x100a42fbc <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xaf8>
100a42724:     	ldr	w8, [x22, #0xc]
100a42728:     	cbz	w8, 0x100a42748 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x284>
100a4272c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a42730:     	ldr	w10, [x9, #0xc7c]
100a42734:     	cmp	w8, w10
100a42738:     	b.ne	0x100a4276c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x2a8>
100a4273c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a42740:     	ldr	x0, [x8, #0x668]
100a42744:     	b	0x100a4278c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x2c8>
100a42748:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a4274c:     	ldr	w8, [x9, #0xc78]
100a42750:     	add	w10, w8, #0x1
100a42754:     	str	w10, [x9, #0xc78]
100a42758:     	str	w8, [x22, #0xc]
100a4275c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a42760:     	ldr	w10, [x9, #0xc7c]
100a42764:     	cmp	w8, w10
100a42768:     	b.eq	0x100a4273c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x278>
100a4276c:     	str	w8, [x9, #0xc7c]
100a42770:     	adrp	x23, 0x10260f000 <__MergedGlobals.122+0x600>
100a42774:     	add	x23, x23, #0x668
100a42778:     	ldr	x1, [x23, #0x170]
100a4277c:     	ldr	x2, [x1, #0x18]
100a42780:     	mov	x0, x22
100a42784:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a42788:     	str	x0, [x23]
100a4278c:     	tbnz	x0, #0x3f, 0x100a43058 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xb94>
100a42790:     	ldrb	w8, [x22, #0x9]
100a42794:     	mov	w9, #0x1                ; =1
100a42798:     	lsl	x8, x9, x8
100a4279c:     	add	x8, x22, x8
100a427a0:     	add	x23, x8, #0x20
100a427a4:     	add	x8, x23, x0, lsl #4
100a427a8:     	ldr	x1, [x8, #0x8]
100a427ac:     	cbz	x1, 0x100a4302c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xb68>
100a427b0:     	mov	w8, #0x4e               ; =78
100a427b4:     	str	w8, [x21, #0x28]
100a427b8:     	mov	x0, x20
100a427bc:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a427c0:     	mov	x22, x0
100a427c4:     	cbz	x0, 0x100a42850 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x38c>
100a427c8:     	mov	w8, #0x4f               ; =79
100a427cc:     	str	w8, [x21, #0x28]
100a427d0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a427d4:     	ldr	x2, [x8, #0x7e0]
100a427d8:     	mov	x0, x20
100a427dc:     	mov	x1, x22
100a427e0:     	mov	x3, x19
100a427e4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a427e8:     	cbz	x0, 0x100a42898 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x3d4>
100a427ec:     	ldr	x8, [x0]
100a427f0:     	subs	x8, x8, #0x1
100a427f4:     	str	x8, [x0]
100a427f8:     	b.ne	0x100a42808 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x344>
100a427fc:     	ldr	x8, [x0, #0x8]
100a42800:     	ldr	x8, [x8, #0x30]
100a42804:     	blr	x8
100a42808:     	mov	x0, x20
100a4280c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a42810:     	mov	x23, x0
100a42814:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a42818:     	ldr	x2, [x8, #0x6f0]
100a4281c:     	mov	x0, x20
100a42820:     	mov	x1, x22
100a42824:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a42828:     	cbnz	x0, 0x100a42b60 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x69c>
100a4282c:     	mov	x24, #0x0               ; =0
100a42830:     	ldr	q0, [x20, #0x60]
100a42834:     	str	q0, [sp, #0x40]
100a42838:     	ldr	x8, [x20, #0x70]
100a4283c:     	str	x8, [sp, #0x50]
100a42840:     	stp	xzr, xzr, [x20, #0x68]
100a42844:     	str	xzr, [x20, #0x60]
100a42848:     	mov	w1, #0x51               ; =81
100a4284c:     	b	0x100a428bc <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x3f8>
100a42850:     	mov	x24, #0x0               ; =0
100a42854:     	mov	x23, #0x0               ; =0
100a42858:     	ldr	q0, [x20, #0x60]
100a4285c:     	str	q0, [sp, #0x40]
100a42860:     	ldr	x8, [x20, #0x70]
100a42864:     	str	x8, [sp, #0x50]
100a42868:     	stp	xzr, xzr, [x20, #0x68]
100a4286c:     	str	xzr, [x20, #0x60]
100a42870:     	mov	w1, #0x4e               ; =78
100a42874:     	b	0x100a428bc <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x3f8>
100a42878:     	ldr	x8, [x0, #0x8]
100a4287c:     	ldr	x8, [x8, #0x30]
100a42880:     	blr	x8
100a42884:     	ldr	x8, [x20]
100a42888:     	subs	x8, x8, #0x1
100a4288c:     	str	x8, [x20]
100a42890:     	b.ne	0x100a4269c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x1d8>
100a42894:     	b	0x100a4268c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x1c8>
100a42898:     	mov	x24, #0x0               ; =0
100a4289c:     	mov	x23, #0x0               ; =0
100a428a0:     	ldr	q0, [x20, #0x60]
100a428a4:     	str	q0, [sp, #0x40]
100a428a8:     	ldr	x8, [x20, #0x70]
100a428ac:     	str	x8, [sp, #0x50]
100a428b0:     	stp	xzr, xzr, [x20, #0x68]
100a428b4:     	str	xzr, [x20, #0x60]
100a428b8:     	mov	w1, #0x4f               ; =79
100a428bc:     	ldr	x25, [sp, #0x50]
100a428c0:     	cbz	x25, 0x100a428f4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x430>
100a428c4:     	ldr	x8, [x25, #0x18]
100a428c8:     	cmp	x8, x21
100a428cc:     	b.eq	0x100a42930 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x46c>
100a428d0:     	mov	x0, x21
100a428d4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a428d8:     	str	x25, [x0, #0x10]
100a428dc:     	ldr	x8, [x25]
100a428e0:     	add	x8, x8, #0x1
100a428e4:     	str	x8, [x25]
100a428e8:     	ldr	x8, [sp, #0x50]
100a428ec:     	cbnz	x8, 0x100a42904 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x440>
100a428f0:     	b	0x100a4292c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x468>
100a428f4:     	mov	x0, x21
100a428f8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a428fc:     	ldr	x8, [sp, #0x50]
100a42900:     	cbz	x8, 0x100a4292c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x468>
100a42904:     	ldr	x9, [x8]
100a42908:     	subs	x9, x9, #0x1
100a4290c:     	str	x9, [x8]
100a42910:     	b.ne	0x100a4292c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x468>
100a42914:     	ldr	x9, [x8, #0x8]
100a42918:     	ldr	x9, [x9, #0x30]
100a4291c:     	mov	x25, x0
100a42920:     	mov	x0, x8
100a42924:     	blr	x9
100a42928:     	mov	x0, x25
100a4292c:     	str	x0, [sp, #0x50]
100a42930:     	stp	x23, x24, [sp, #0x10]
100a42934:     	stp	x19, x22, [sp]
100a42938:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a4293c:     	add	x1, x1, #0xc2b
100a42940:     	mov	x0, x21
100a42944:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a42948:     	ldr	x0, [x27, #0x660]
100a4294c:     	cmp	x21, x0
100a42950:     	b.ne	0x100a42974 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x4b0>
100a42954:     	ldr	x8, [x0]
100a42958:     	subs	x8, x8, #0x1
100a4295c:     	str	x8, [x0]
100a42960:     	b.ne	0x100a42970 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x4ac>
100a42964:     	ldr	x8, [x0, #0x8]
100a42968:     	ldr	x8, [x8, #0x30]
100a4296c:     	blr	x8
100a42970:     	str	xzr, [x27, #0x660]
100a42974:     	ldr	x8, [x20, #0x38]
100a42978:     	ldr	x9, [x8, #0x8]
100a4297c:     	ldp	x21, x9, [x9, #0x28]
100a42980:     	str	x9, [x8, #0x8]
100a42984:     	mov	w8, #-0x1               ; =-1
100a42988:     	str	w8, [x21, #0x40]
100a4298c:     	ldr	x0, [x21, #0x10]
100a42990:     	cbz	x0, 0x100a429a8 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x4e4>
100a42994:     	str	xzr, [x21, #0x10]
100a42998:     	ldr	x8, [x0]
100a4299c:     	subs	x8, x8, #0x1
100a429a0:     	str	x8, [x0]
100a429a4:     	b.eq	0x100a42b40 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x67c>
100a429a8:     	ldr	x8, [x21]
100a429ac:     	subs	x8, x8, #0x1
100a429b0:     	str	x8, [x21]
100a429b4:     	b.ne	0x100a429c8 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x504>
100a429b8:     	ldr	x8, [x21, #0x8]
100a429bc:     	ldr	x8, [x8, #0x30]
100a429c0:     	mov	x0, x21
100a429c4:     	blr	x8
100a429c8:     	str	xzr, [x21, #0x88]
100a429cc:     	ldr	q0, [sp, #0x40]
100a429d0:     	str	q0, [sp, #0x20]
100a429d4:     	ldr	x8, [sp, #0x50]
100a429d8:     	str	x8, [sp, #0x30]
100a429dc:     	stp	xzr, xzr, [sp, #0x40]
100a429e0:     	str	xzr, [sp, #0x50]
100a429e4:     	cbz	x22, 0x100a42a08 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x544>
100a429e8:     	ldr	x8, [x22]
100a429ec:     	subs	x8, x8, #0x1
100a429f0:     	str	x8, [x22]
100a429f4:     	b.ne	0x100a42a08 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x544>
100a429f8:     	ldr	x8, [x22, #0x8]
100a429fc:     	ldr	x8, [x8, #0x30]
100a42a00:     	mov	x0, x22
100a42a04:     	blr	x8
100a42a08:     	cbz	x23, 0x100a42a2c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x568>
100a42a0c:     	ldr	x8, [x23]
100a42a10:     	subs	x8, x8, #0x1
100a42a14:     	str	x8, [x23]
100a42a18:     	b.ne	0x100a42a2c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x568>
100a42a1c:     	ldr	x8, [x23, #0x8]
100a42a20:     	ldr	x8, [x8, #0x30]
100a42a24:     	mov	x0, x23
100a42a28:     	blr	x8
100a42a2c:     	cbz	x24, 0x100a42a50 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x58c>
100a42a30:     	ldr	x8, [x24]
100a42a34:     	subs	x8, x8, #0x1
100a42a38:     	str	x8, [x24]
100a42a3c:     	b.ne	0x100a42a50 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x58c>
100a42a40:     	ldr	x8, [x24, #0x8]
100a42a44:     	ldr	x8, [x8, #0x30]
100a42a48:     	mov	x0, x24
100a42a4c:     	blr	x8
100a42a50:     	ldr	q0, [sp, #0x20]
100a42a54:     	str	q0, [sp, #0x40]
100a42a58:     	ldr	x8, [sp, #0x30]
100a42a5c:     	str	x8, [sp, #0x50]
100a42a60:     	ldr	x8, [x19]
100a42a64:     	subs	x8, x8, #0x1
100a42a68:     	str	x8, [x19]
100a42a6c:     	b.ne	0x100a42a80 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x5bc>
100a42a70:     	ldr	x8, [x19, #0x8]
100a42a74:     	ldr	x8, [x8, #0x30]
100a42a78:     	mov	x0, x19
100a42a7c:     	blr	x8
100a42a80:     	ldr	x8, [sp, #0x50]
100a42a84:     	ldp	x0, x21, [x20, #0x60]
100a42a88:     	ldr	x19, [x20, #0x70]
100a42a8c:     	ldr	q0, [sp, #0x40]
100a42a90:     	str	q0, [x20, #0x60]
100a42a94:     	str	x8, [x20, #0x70]
100a42a98:     	cbz	x0, 0x100a42ab8 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x5f4>
100a42a9c:     	ldr	x8, [x0]
100a42aa0:     	subs	x8, x8, #0x1
100a42aa4:     	str	x8, [x0]
100a42aa8:     	b.ne	0x100a42ab8 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x5f4>
100a42aac:     	ldr	x8, [x0, #0x8]
100a42ab0:     	ldr	x8, [x8, #0x30]
100a42ab4:     	blr	x8
100a42ab8:     	cbz	x21, 0x100a42adc <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x618>
100a42abc:     	ldr	x8, [x21]
100a42ac0:     	subs	x8, x8, #0x1
100a42ac4:     	str	x8, [x21]
100a42ac8:     	b.ne	0x100a42adc <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x618>
100a42acc:     	ldr	x8, [x21, #0x8]
100a42ad0:     	ldr	x8, [x8, #0x30]
100a42ad4:     	mov	x0, x21
100a42ad8:     	blr	x8
100a42adc:     	mov	x25, #0x0               ; =0
100a42ae0:     	cbz	x19, 0x100a42b04 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x640>
100a42ae4:     	ldr	x8, [x19]
100a42ae8:     	subs	x8, x8, #0x1
100a42aec:     	str	x8, [x19]
100a42af0:     	b.ne	0x100a42b04 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x640>
100a42af4:     	ldr	x8, [x19, #0x8]
100a42af8:     	ldr	x8, [x8, #0x30]
100a42afc:     	mov	x0, x19
100a42b00:     	blr	x8
100a42b04:     	ldur	x8, [x29, #-0x58]
100a42b08:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a42b0c:     	ldr	x9, [x9, #0x10]
100a42b10:     	ldr	x9, [x9]
100a42b14:     	cmp	x9, x8
100a42b18:     	b.ne	0x100a4309c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xbd8>
100a42b1c:     	mov	x0, x25
100a42b20:     	ldp	x29, x30, [sp, #0xd0]
100a42b24:     	ldp	x20, x19, [sp, #0xc0]
100a42b28:     	ldp	x22, x21, [sp, #0xb0]
100a42b2c:     	ldp	x24, x23, [sp, #0xa0]
100a42b30:     	ldp	x26, x25, [sp, #0x90]
100a42b34:     	ldp	x28, x27, [sp, #0x80]
100a42b38:     	add	sp, sp, #0xe0
100a42b3c:     	ret
100a42b40:     	ldr	x8, [x0, #0x8]
100a42b44:     	ldr	x8, [x8, #0x30]
100a42b48:     	blr	x8
100a42b4c:     	ldr	x8, [x21]
100a42b50:     	subs	x8, x8, #0x1
100a42b54:     	str	x8, [x21]
100a42b58:     	b.ne	0x100a429c8 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x504>
100a42b5c:     	b	0x100a429b8 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x4f4>
100a42b60:     	mov	x24, x0
100a42b64:     	bl	0x1024b0700 <_MAKE_ITERATOR>
100a42b68:     	mov	x25, x0
100a42b6c:     	ldr	x8, [x24]
100a42b70:     	subs	x8, x8, #0x1
100a42b74:     	str	x8, [x24]
100a42b78:     	b.ne	0x100a42b8c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x6c8>
100a42b7c:     	ldr	x8, [x24, #0x8]
100a42b80:     	ldr	x8, [x8, #0x30]
100a42b84:     	mov	x0, x24
100a42b88:     	blr	x8
100a42b8c:     	cbz	x25, 0x100a4282c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x368>
100a42b90:     	cbz	x23, 0x100a42e1c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x958>
100a42b94:     	mov	x24, #0x0               ; =0
100a42b98:     	ldr	x8, [x25, #0x8]
100a42b9c:     	ldr	x8, [x8, #0xe0]
100a42ba0:     	cbz	x8, 0x100a430a4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xbe0>
100a42ba4:     	mov	x0, x25
100a42ba8:     	blr	x8
100a42bac:     	cbz	x0, 0x100a430b4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xbf0>
100a42bb0:     	mov	x26, x0
100a42bb4:     	cbz	x24, 0x100a42c08 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x744>
100a42bb8:     	ldr	x8, [x24]
100a42bbc:     	subs	x8, x8, #0x1
100a42bc0:     	str	x8, [x24]
100a42bc4:     	b.ne	0x100a42bd8 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x714>
100a42bc8:     	ldr	x8, [x24, #0x8]
100a42bcc:     	ldr	x8, [x8, #0x30]
100a42bd0:     	mov	x0, x24
100a42bd4:     	blr	x8
100a42bd8:     	ldr	x8, [x26]
100a42bdc:     	add	x8, x8, #0x1
100a42be0:     	str	x8, [x26]
100a42be4:     	ldr	x8, [x24]
100a42be8:     	subs	x8, x8, #0x1
100a42bec:     	str	x8, [x24]
100a42bf0:     	b.ne	0x100a42c14 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x750>
100a42bf4:     	ldr	x8, [x24, #0x8]
100a42bf8:     	ldr	x8, [x8, #0x30]
100a42bfc:     	mov	x0, x24
100a42c00:     	blr	x8
100a42c04:     	b	0x100a42c14 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x750>
100a42c08:     	ldr	x8, [x26]
100a42c0c:     	add	x8, x8, #0x1
100a42c10:     	str	x8, [x26]
100a42c14:     	bl	0x100a43164 <_module_var_accessor_backend$services$custom_provider_video_contracts$contract_entries>
100a42c18:     	cbz	x0, 0x100a43084 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xbc0>
100a42c1c:     	mov	x1, x0
100a42c20:     	mov	w8, #0x52               ; =82
100a42c24:     	str	w8, [x21, #0x28]
100a42c28:     	mov	x0, x20
100a42c2c:     	mov	x2, x26
100a42c30:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a42c34:     	cbz	x0, 0x100a42db8 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x8f4>
100a42c38:     	mov	x24, x0
100a42c3c:     	bl	0x1024b0700 <_MAKE_ITERATOR>
100a42c40:     	mov	x28, x0
100a42c44:     	ldr	x8, [x24]
100a42c48:     	subs	x8, x8, #0x1
100a42c4c:     	str	x8, [x24]
100a42c50:     	b.ne	0x100a42c64 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x7a0>
100a42c54:     	ldr	x8, [x24, #0x8]
100a42c58:     	ldr	x8, [x8, #0x30]
100a42c5c:     	mov	x0, x24
100a42c60:     	blr	x8
100a42c64:     	cbz	x28, 0x100a42db8 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x8f4>
100a42c68:     	mov	x0, x28
100a42c6c:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100a42c70:     	str	x0, [sp, #0x60]
100a42c74:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a42c78:     	ldr	x1, [x8, #0xc00]
100a42c7c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a42c80:     	add	x8, x8, #0x5b0
100a42c84:     	ldr	x2, [x8, #0x208]
100a42c88:     	ldr	x3, [x8, #0x240]
100a42c8c:     	ldr	x4, [x8]
100a42c90:     	add	x5, sp, #0x60
100a42c94:     	adrp	x0, 0x100a43000 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xb3c>
100a42c98:     	add	x0, x0, #0x288
100a42c9c:     	mov	w6, #0x1                ; =1
100a42ca0:     	mov	w7, #0x478              ; =1144
100a42ca4:     	bl	0x102405f44 <_Nuitka_Generator_New>
100a42ca8:     	mov	x24, x0
100a42cac:     	ldr	x8, [x28]
100a42cb0:     	subs	x8, x8, #0x1
100a42cb4:     	str	x8, [x28]
100a42cb8:     	b.ne	0x100a42ccc <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x808>
100a42cbc:     	ldr	x8, [x28, #0x8]
100a42cc0:     	ldr	x8, [x8, #0x30]
100a42cc4:     	mov	x0, x28
100a42cc8:     	blr	x8
100a42ccc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a42cd0:     	add	x8, x8, #0xf78
100a42cd4:     	ldr	x2, [x8, #0x158]
100a42cd8:     	mov	x0, x20
100a42cdc:     	mov	x1, x24
100a42ce0:     	bl	0x10240d074 <_HAS_ATTR_BOOL>
100a42ce4:     	cbz	w0, 0x100a42cfc <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x838>
100a42ce8:     	mov	x0, x23
100a42cec:     	mov	x1, x24
100a42cf0:     	mov	w2, #0x1                ; =1
100a42cf4:     	bl	0x1025928e0 <dyld_stub_binder+0x1025928e0>
100a42cf8:     	b	0x100a42d0c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x848>
100a42cfc:     	mov	x0, x23
100a42d00:     	mov	x1, x24
100a42d04:     	mov	w2, #0x1                ; =1
100a42d08:     	bl	0x1025928ec <dyld_stub_binder+0x1025928ec>
100a42d0c:     	ldr	x8, [x24]
100a42d10:     	subs	x8, x8, #0x1
100a42d14:     	str	x8, [x24]
100a42d18:     	b.ne	0x100a42d34 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x870>
100a42d1c:     	ldr	x8, [x24, #0x8]
100a42d20:     	ldr	x8, [x8, #0x30]
100a42d24:     	mov	x28, x0
100a42d28:     	mov	x0, x24
100a42d2c:     	blr	x8
100a42d30:     	mov	x0, x28
100a42d34:     	cbnz	w0, 0x100a42db8 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x8f4>
100a42d38:     	ldr	x24, [x20, #0x10]
100a42d3c:     	ldr	x8, [x24, #0x28]
100a42d40:     	add	x8, x8, #0x160
100a42d44:     	ldar	w8, [x8]
100a42d48:     	cbnz	w8, 0x100a42d58 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x894>
100a42d4c:     	add	x8, x24, #0x78
100a42d50:     	ldar	w8, [x8]
100a42d54:     	cbz	w8, 0x100a42d68 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x8a4>
100a42d58:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100a42d5c:     	tbz	w0, #0x1f, 0x100a42d68 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x8a4>
100a42d60:     	ldur	x8, [x20, #0x60]
100a42d64:     	cbnz	x8, 0x100a42d9c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x8d8>
100a42d68:     	add	x8, x24, #0x68
100a42d6c:     	ldar	w8, [x8]
100a42d70:     	cbz	w8, 0x100a42d80 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x8bc>
100a42d74:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100a42d78:     	mov	x0, x20
100a42d7c:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100a42d80:     	ldr	x1, [x20, #0x90]
100a42d84:     	mov	x24, x26
100a42d88:     	cbz	x1, 0x100a42b98 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x6d4>
100a42d8c:     	str	xzr, [x20, #0x90]
100a42d90:     	mov	x0, x20
100a42d94:     	bl	0x100a418b4 <_SET_CURRENT_EXCEPTION_TYPE0>
100a42d98:     	ldr	x8, [x20, #0x60]
100a42d9c:     	str	x8, [sp, #0x40]
100a42da0:     	ldur	q0, [x20, #0x68]
100a42da4:     	stur	q0, [sp, #0x48]
100a42da8:     	stp	xzr, xzr, [x20, #0x60]
100a42dac:     	stur	xzr, [x20, #0x70]
100a42db0:     	mov	w1, #0x51               ; =81
100a42db4:     	b	0x100a42dd4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x910>
100a42db8:     	ldr	q0, [x20, #0x60]
100a42dbc:     	str	q0, [sp, #0x40]
100a42dc0:     	ldr	x8, [x20, #0x70]
100a42dc4:     	str	x8, [sp, #0x50]
100a42dc8:     	stp	xzr, xzr, [x20, #0x68]
100a42dcc:     	stur	xzr, [x20, #0x60]
100a42dd0:     	mov	w1, #0x52               ; =82
100a42dd4:     	ldr	q0, [sp, #0x40]
100a42dd8:     	str	q0, [sp, #0x60]
100a42ddc:     	ldr	x8, [sp, #0x50]
100a42de0:     	str	x8, [sp, #0x70]
100a42de4:     	stp	xzr, xzr, [sp, #0x48]
100a42de8:     	str	xzr, [sp, #0x40]
100a42dec:     	mov	x24, x26
100a42df0:     	ldr	x8, [x26]
100a42df4:     	subs	x8, x8, #0x1
100a42df8:     	str	x8, [x26]
100a42dfc:     	b.ne	0x100a43128 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xc64>
100a42e00:     	ldr	x8, [x24, #0x8]
100a42e04:     	ldr	x8, [x8, #0x30]
100a42e08:     	mov	x0, x24
100a42e0c:     	mov	x26, x1
100a42e10:     	blr	x8
100a42e14:     	mov	x1, x26
100a42e18:     	b	0x100a43128 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xc64>
100a42e1c:     	ldr	x8, [x25, #0x8]
100a42e20:     	ldr	x8, [x8, #0xe0]
100a42e24:     	cbz	x8, 0x100a430a0 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xbdc>
100a42e28:     	mov	x0, x25
100a42e2c:     	blr	x8
100a42e30:     	cbz	x0, 0x100a42f24 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xa60>
100a42e34:     	mov	x26, x0
100a42e38:     	ldr	x8, [x0]
100a42e3c:     	add	x8, x8, #0x1
100a42e40:     	str	x8, [x0]
100a42e44:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a42e48:     	ldr	x2, [x8, #0x7a8]
100a42e4c:     	add	x1, sp, #0x40
100a42e50:     	mov	x0, x20
100a42e54:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a42e58:     	ldr	x8, [sp, #0x40]
100a42e5c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a42e60:     	ldr	x9, [x9, #0x388]
100a42e64:     	cmp	x8, x9
100a42e68:     	b.eq	0x100a42e90 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x9cc>
100a42e6c:     	cbz	x8, 0x100a42e90 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x9cc>
100a42e70:     	add	x8, sp, #0x40
100a42e74:     	add	x1, sp, #0x40
100a42e78:     	orr	x2, x8, #0x8
100a42e7c:     	add	x3, x8, #0x10
100a42e80:     	mov	x0, x20
100a42e84:     	mov	x24, x9
100a42e88:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a42e8c:     	mov	x9, x24
100a42e90:     	ldr	x24, [sp, #0x48]
100a42e94:     	ldr	x28, [x20, #0x140]
100a42e98:     	mov	w1, #0x52               ; =82
100a42e9c:     	cmp	x28, x24
100a42ea0:     	b.eq	0x100a42dd4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x910>
100a42ea4:     	cbz	x28, 0x100a42dd4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x910>
100a42ea8:     	cmp	x28, x9
100a42eac:     	b.eq	0x100a42dd4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x910>
100a42eb0:     	mov	x0, x28
100a42eb4:     	mov	x8, x0
100a42eb8:     	ldr	x0, [x0, #0x30]
100a42ebc:     	cbz	x0, 0x100a42ee8 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xa24>
100a42ec0:     	cmp	x0, x24
100a42ec4:     	b.ne	0x100a42eb4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x9f0>
100a42ec8:     	str	xzr, [x8, #0x30]
100a42ecc:     	ldr	x8, [x0]
100a42ed0:     	subs	x8, x8, #0x1
100a42ed4:     	str	x8, [x0]
100a42ed8:     	b.ne	0x100a42ee8 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xa24>
100a42edc:     	ldr	x8, [x0, #0x8]
100a42ee0:     	ldr	x8, [x8, #0x30]
100a42ee4:     	blr	x8
100a42ee8:     	ldr	x8, [x28]
100a42eec:     	add	x8, x8, #0x1
100a42ef0:     	str	x8, [x28]
100a42ef4:     	ldr	x0, [x24, #0x30]
100a42ef8:     	str	x28, [x24, #0x30]
100a42efc:     	cbz	x0, 0x100a42f1c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xa58>
100a42f00:     	ldr	x8, [x0]
100a42f04:     	subs	x8, x8, #0x1
100a42f08:     	str	x8, [x0]
100a42f0c:     	b.ne	0x100a42f1c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xa58>
100a42f10:     	ldr	x8, [x0, #0x8]
100a42f14:     	ldr	x8, [x8, #0x30]
100a42f18:     	blr	x8
100a42f1c:     	mov	w1, #0x52               ; =82
100a42f20:     	b	0x100a43108 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xc44>
100a42f24:     	mov	x0, x20
100a42f28:     	bl	0x100a400bc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a42f2c:     	mov	x24, #0x0               ; =0
100a42f30:     	tbz	w0, #0x0, 0x100a430e8 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xc24>
100a42f34:     	ldr	x8, [x25]
100a42f38:     	subs	x8, x8, #0x1
100a42f3c:     	str	x8, [x25]
100a42f40:     	b.ne	0x100a42f54 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xa90>
100a42f44:     	ldr	x8, [x25, #0x8]
100a42f48:     	ldr	x8, [x8, #0x30]
100a42f4c:     	mov	x0, x25
100a42f50:     	blr	x8
100a42f54:     	cbz	x23, 0x100a42fd0 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xb0c>
100a42f58:     	mov	x0, x20
100a42f5c:     	mov	x1, x23
100a42f60:     	bl	0x10240df2c <_DICT_ITERVALUES>
100a42f64:     	mov	x26, x0
100a42f68:     	mov	x0, x20
100a42f6c:     	mov	x1, x26
100a42f70:     	bl	0x102412794 <_MAKE_LIST>
100a42f74:     	mov	x25, x0
100a42f78:     	ldr	x8, [x26]
100a42f7c:     	subs	x8, x8, #0x1
100a42f80:     	str	x8, [x26]
100a42f84:     	b.ne	0x100a42f98 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xad4>
100a42f88:     	ldr	x8, [x26, #0x8]
100a42f8c:     	ldr	x8, [x8, #0x30]
100a42f90:     	mov	x0, x26
100a42f94:     	blr	x8
100a42f98:     	cbnz	x25, 0x100a42648 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x184>
100a42f9c:     	ldr	q0, [x20, #0x60]
100a42fa0:     	str	q0, [sp, #0x40]
100a42fa4:     	ldr	x8, [x20, #0x70]
100a42fa8:     	str	x8, [sp, #0x50]
100a42fac:     	stp	xzr, xzr, [x20, #0x68]
100a42fb0:     	stur	xzr, [x20, #0x60]
100a42fb4:     	mov	w1, #0x53               ; =83
100a42fb8:     	b	0x100a428bc <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x3f8>
100a42fbc:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a42fc0:     	ldr	x1, [x8, #0x7d8]
100a42fc4:     	bl	0x100a3aac0 <_GET_STRING_DICT_VALUE>
100a42fc8:     	mov	x1, x0
100a42fcc:     	b	0x100a43054 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xb90>
100a42fd0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a42fd4:     	ldr	x2, [x8, #0x7a8]
100a42fd8:     	add	x1, sp, #0x40
100a42fdc:     	mov	x0, x20
100a42fe0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a42fe4:     	ldr	x8, [sp, #0x40]
100a42fe8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a42fec:     	ldr	x9, [x9, #0x388]
100a42ff0:     	cmp	x8, x9
100a42ff4:     	b.eq	0x100a43014 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xb50>
100a42ff8:     	cbz	x8, 0x100a43014 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xb50>
100a42ffc:     	add	x8, sp, #0x40
100a43000:     	add	x1, sp, #0x40
100a43004:     	orr	x2, x8, #0x8
100a43008:     	add	x3, x8, #0x10
100a4300c:     	mov	x0, x20
100a43010:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a43014:     	ldr	x1, [sp, #0x48]
100a43018:     	ldr	x0, [x20, #0x140]
100a4301c:     	bl	0x100a3bd60 <_CHAIN_EXCEPTION>
100a43020:     	mov	x23, #0x0               ; =0
100a43024:     	mov	w1, #0x53               ; =83
100a43028:     	b	0x100a428bc <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x3f8>
100a4302c:     	adrp	x24, 0x10260f000 <__MergedGlobals.122+0x600>
100a43030:     	add	x24, x24, #0x668
100a43034:     	ldr	x1, [x24, #0x170]
100a43038:     	ldr	x2, [x1, #0x18]
100a4303c:     	mov	x0, x22
100a43040:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a43044:     	str	x0, [x24]
100a43048:     	tbnz	x0, #0x3f, 0x100a43058 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xb94>
100a4304c:     	add	x8, x23, x0, lsl #4
100a43050:     	ldr	x1, [x8, #0x8]
100a43054:     	cbnz	x1, 0x100a427b0 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x2ec>
100a43058:     	add	x1, sp, #0x40
100a4305c:     	add	x2, sp, #0x60
100a43060:     	mov	x0, x20
100a43064:     	bl	0x1024b0b10 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts.cold.1>
100a43068:     	tbz	w0, #0x0, 0x100a4307c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xbb8>
100a4306c:     	mov	x24, #0x0               ; =0
100a43070:     	mov	x23, #0x0               ; =0
100a43074:     	mov	x22, #0x0               ; =0
100a43078:     	b	0x100a42870 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x3ac>
100a4307c:     	ldr	x1, [sp, #0x60]
100a43080:     	b	0x100a427b0 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x2ec>
100a43084:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a43088:     	ldr	x2, [x8, #0x7e8]
100a4308c:     	add	x1, sp, #0x40
100a43090:     	mov	x0, x20
100a43094:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a43098:     	b	0x100a42dd0 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x90c>
100a4309c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100a430a0:     	mov	x24, #0x0               ; =0
100a430a4:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100a430a8:     	add	x0, x0, #0x9c7
100a430ac:     	mov	x1, x25
100a430b0:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100a430b4:     	mov	x0, x20
100a430b8:     	bl	0x100a400bc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a430bc:     	tbz	w0, #0x0, 0x100a430e8 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xc24>
100a430c0:     	cbz	x24, 0x100a42f34 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xa70>
100a430c4:     	ldr	x8, [x24]
100a430c8:     	subs	x8, x8, #0x1
100a430cc:     	str	x8, [x24]
100a430d0:     	b.ne	0x100a42f34 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xa70>
100a430d4:     	ldr	x8, [x24, #0x8]
100a430d8:     	ldr	x8, [x8, #0x30]
100a430dc:     	mov	x0, x24
100a430e0:     	blr	x8
100a430e4:     	b	0x100a42f34 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xa70>
100a430e8:     	ldr	q0, [x20, #0x60]
100a430ec:     	str	q0, [sp, #0x40]
100a430f0:     	ldr	x8, [x20, #0x70]
100a430f4:     	str	x8, [sp, #0x50]
100a430f8:     	stp	xzr, xzr, [x20, #0x68]
100a430fc:     	stur	xzr, [x20, #0x60]
100a43100:     	mov	w1, #0x51               ; =81
100a43104:     	mov	x26, x24
100a43108:     	ldr	q0, [sp, #0x40]
100a4310c:     	str	q0, [sp, #0x60]
100a43110:     	ldr	x8, [sp, #0x50]
100a43114:     	str	x8, [sp, #0x70]
100a43118:     	stp	xzr, xzr, [sp, #0x48]
100a4311c:     	str	xzr, [sp, #0x40]
100a43120:     	cbnz	x26, 0x100a42dec <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x928>
100a43124:     	mov	x24, #0x0               ; =0
100a43128:     	ldr	x8, [x25]
100a4312c:     	subs	x8, x8, #0x1
100a43130:     	str	x8, [x25]
100a43134:     	b.ne	0x100a43150 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0xc8c>
100a43138:     	ldr	x8, [x25, #0x8]
100a4313c:     	ldr	x8, [x8, #0x30]
100a43140:     	mov	x0, x25
100a43144:     	mov	x25, x1
100a43148:     	blr	x8
100a4314c:     	mov	x1, x25
100a43150:     	ldr	q0, [sp, #0x60]
100a43154:     	str	q0, [sp, #0x40]
100a43158:     	ldr	x8, [sp, #0x70]
100a4315c:     	str	x8, [sp, #0x50]
100a43160:     	b	0x100a428bc <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts+0x3f8>

0000000100a43910 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog>:
100a43910:     	sub	sp, sp, #0x1f0
100a43914:     	stp	x28, x27, [sp, #0x190]
100a43918:     	stp	x26, x25, [sp, #0x1a0]
100a4391c:     	stp	x24, x23, [sp, #0x1b0]
100a43920:     	stp	x22, x21, [sp, #0x1c0]
100a43924:     	stp	x20, x19, [sp, #0x1d0]
100a43928:     	stp	x29, x30, [sp, #0x1e0]
100a4392c:     	add	x29, sp, #0x1e0
100a43930:     	mov	x26, x0
100a43934:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a43938:     	ldr	x8, [x8, #0x10]
100a4393c:     	ldr	x8, [x8]
100a43940:     	stur	x8, [x29, #-0x60]
100a43944:     	ldp	x21, x23, [x2]
100a43948:     	ldp	x9, x8, [x2, #0x10]
100a4394c:     	stp	x9, x8, [sp, #0xa0]
100a43950:     	ldp	x28, x20, [x2, #0x20]
100a43954:     	stp	xzr, xzr, [x29, #-0xa0]
100a43958:     	stur	xzr, [x29, #-0x90]
100a4395c:     	adrp	x19, 0x10260f000 <__MergedGlobals.122+0x600>
100a43960:     	add	x19, x19, #0x680
100a43964:     	ldr	x1, [x19, #0x178]
100a43968:     	bl	0x10240e5d4 <_DEEP_COPY_DICT>
100a4396c:     	mov	x25, x0
100a43970:     	ldr	x27, [x19]
100a43974:     	cbz	x27, 0x100a439b4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xa4>
100a43978:     	ldr	x8, [x27]
100a4397c:     	cmp	x8, #0x2
100a43980:     	b.lt	0x100a43990 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x80>
100a43984:     	sub	x8, x8, #0x1
100a43988:     	str	x8, [x27]
100a4398c:     	b	0x100a439b4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xa4>
100a43990:     	ldr	x9, [x27, #0x10]
100a43994:     	cbz	x9, 0x100a439dc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xcc>
100a43998:     	subs	x8, x8, #0x1
100a4399c:     	str	x8, [x27]
100a439a0:     	b.ne	0x100a439b4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xa4>
100a439a4:     	ldr	x8, [x27, #0x8]
100a439a8:     	ldr	x8, [x8, #0x30]
100a439ac:     	mov	x0, x27
100a439b0:     	blr	x8
100a439b4:     	adrp	x19, 0x10260f000 <__MergedGlobals.122+0x600>
100a439b8:     	add	x19, x19, #0x608
100a439bc:     	ldr	x1, [x19]
100a439c0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a439c4:     	ldr	x2, [x8, #0xc00]
100a439c8:     	mov	x0, x26
100a439cc:     	mov	w3, #0x68               ; =104
100a439d0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a439d4:     	mov	x27, x0
100a439d8:     	str	x0, [x19, #0x78]
100a439dc:     	ldr	x9, [x26, #0x38]
100a439e0:     	add	x10, x27, #0x58
100a439e4:     	ldr	x8, [x9, #0x8]
100a439e8:     	str	x8, [x27, #0x88]
100a439ec:     	str	x10, [x9, #0x8]
100a439f0:     	cbz	x8, 0x100a43a3c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x12c>
100a439f4:     	ldrb	w9, [x8, #0x45]
100a439f8:     	cmp	w9, #0x1
100a439fc:     	b.eq	0x100a43a1c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x10c>
100a43a00:     	ldr	x9, [x8, #0x38]
100a43a04:     	ldr	x10, [x8, #0x20]
100a43a08:     	ldrsw	x11, [x10, #0xa8]
100a43a0c:     	add	x10, x10, x11, lsl #1
100a43a10:     	add	x10, x10, #0xb8
100a43a14:     	cmp	x9, x10
100a43a18:     	b.lo	0x100a43a3c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x12c>
100a43a1c:     	ldr	x9, [x27, #0x80]
100a43a20:     	cbz	x9, 0x100a43a3c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x12c>
100a43a24:     	ldr	x8, [x8, #0x28]
100a43a28:     	str	x8, [x9, #0x10]
100a43a2c:     	cbz	x8, 0x100a43a3c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x12c>
100a43a30:     	ldr	x9, [x8]
100a43a34:     	add	x9, x9, #0x1
100a43a38:     	str	x9, [x8]
100a43a3c:     	str	wzr, [x27, #0x40]
100a43a40:     	ldr	x8, [x27]
100a43a44:     	add	x8, x8, #0x1
100a43a48:     	str	x8, [x27]
100a43a4c:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a43a50:     	ldr	x24, [x24, #0x3a0]
100a43a54:     	cmp	x23, x24
100a43a58:     	stp	x20, x28, [sp, #0x90]
100a43a5c:     	str	x21, [sp, #0xb8]
100a43a60:     	b.eq	0x100a43afc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1ec>
100a43a64:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a43a68:     	ldr	x8, [x8, #0x380]
100a43a6c:     	cmp	x23, x8
100a43a70:     	b.eq	0x100a4427c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x96c>
100a43a74:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a43a78:     	ldr	x8, [x8, #0x388]
100a43a7c:     	cmp	x23, x8
100a43a80:     	b.eq	0x100a4427c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x96c>
100a43a84:     	ldr	x8, [x23, #0x8]
100a43a88:     	ldr	x9, [x8, #0x60]
100a43a8c:     	cbz	x9, 0x100a43ab4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1a4>
100a43a90:     	ldr	x9, [x9, #0x48]
100a43a94:     	cbz	x9, 0x100a43ab4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1a4>
100a43a98:     	mov	x0, x23
100a43a9c:     	blr	x9
100a43aa0:     	sxtw	x0, w0
100a43aa4:     	ldr	x21, [sp, #0xb8]
100a43aa8:     	cmp	x0, #0x0
100a43aac:     	b.gt	0x100a43afc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1ec>
100a43ab0:     	b	0x100a43c2c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x31c>
100a43ab4:     	ldr	x9, [x8, #0x70]
100a43ab8:     	ldr	x21, [sp, #0xb8]
100a43abc:     	cbz	x9, 0x100a43adc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1cc>
100a43ac0:     	ldr	x9, [x9]
100a43ac4:     	cbz	x9, 0x100a43adc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1cc>
100a43ac8:     	mov	x0, x23
100a43acc:     	blr	x9
100a43ad0:     	cmp	x0, #0x0
100a43ad4:     	b.gt	0x100a43afc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1ec>
100a43ad8:     	b	0x100a43c2c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x31c>
100a43adc:     	ldr	x8, [x8, #0x68]
100a43ae0:     	cbz	x8, 0x100a43afc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1ec>
100a43ae4:     	ldr	x8, [x8]
100a43ae8:     	cbz	x8, 0x100a43afc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1ec>
100a43aec:     	mov	x0, x23
100a43af0:     	blr	x8
100a43af4:     	cmp	x0, #0x0
100a43af8:     	b.le	0x100a43c2c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x31c>
100a43afc:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a43b00:     	ldr	x19, [x8, #0x800]
100a43b04:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a43b08:     	add	x8, x8, #0x390
100a43b0c:     	ldr	x20, [x8]
100a43b10:     	ldr	x2, [x19, #0x18]
100a43b14:     	cmn	x2, #0x1
100a43b18:     	b.ne	0x100a43b34 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x224>
100a43b1c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a43b20:     	ldr	x8, [x8, #0x2c0]
100a43b24:     	ldr	x8, [x8, #0x78]
100a43b28:     	mov	x0, x19
100a43b2c:     	blr	x8
100a43b30:     	mov	x2, x0
100a43b34:     	ldr	x8, [x20, #0x20]
100a43b38:     	ldrb	w8, [x8, #0xa]
100a43b3c:     	cbz	w8, 0x100a44d2c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x141c>
100a43b40:     	sub	x3, x29, #0x80
100a43b44:     	mov	x0, x20
100a43b48:     	mov	x1, x19
100a43b4c:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100a43b50:     	ldur	x8, [x29, #-0x80]
100a43b54:     	cbz	x8, 0x100a44d44 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1434>
100a43b58:     	ldr	x19, [x8]
100a43b5c:     	cbz	x19, 0x100a44d44 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1434>
100a43b60:     	adrp	x22, 0x10260f000 <__MergedGlobals.122+0x600>
100a43b64:     	ldr	x2, [x22, #0x808]
100a43b68:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a43b6c:     	ldr	x20, [x20, #0x388]
100a43b70:     	mov	x0, x26
100a43b74:     	mov	x1, x21
100a43b78:     	mov	x3, x20
100a43b7c:     	bl	0x10240d60c <_BUILTIN_GETATTR>
100a43b80:     	mov	x21, x0
100a43b84:     	cbz	x0, 0x100a43bbc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2ac>
100a43b88:     	mov	w8, #0x59               ; =89
100a43b8c:     	str	w8, [x27, #0x28]
100a43b90:     	mov	x0, x26
100a43b94:     	mov	x1, x19
100a43b98:     	mov	x2, x21
100a43b9c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a43ba0:     	mov	x19, x0
100a43ba4:     	ldr	x8, [x21]
100a43ba8:     	subs	x8, x8, #0x1
100a43bac:     	str	x8, [x21]
100a43bb0:     	b.eq	0x100a43bd0 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2c0>
100a43bb4:     	cbnz	x19, 0x100a43be4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2d4>
100a43bb8:     	b	0x100a43c30 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x320>
100a43bbc:     	str	x23, [sp, #0x88]
100a43bc0:     	mov	x28, #0x0               ; =0
100a43bc4:     	mov	x24, #0x0               ; =0
100a43bc8:     	mov	x22, #0x0               ; =0
100a43bcc:     	b	0x100a43ca8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x398>
100a43bd0:     	ldr	x8, [x21, #0x8]
100a43bd4:     	ldr	x8, [x8, #0x30]
100a43bd8:     	mov	x0, x21
100a43bdc:     	blr	x8
100a43be0:     	cbz	x19, 0x100a43c30 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x320>
100a43be4:     	cmp	x19, x24
100a43be8:     	b.eq	0x100a43c74 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x364>
100a43bec:     	mov	w21, #0x0               ; =0
100a43bf0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a43bf4:     	ldr	x8, [x8, #0x380]
100a43bf8:     	cmp	x19, x8
100a43bfc:     	b.eq	0x100a43c78 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x368>
100a43c00:     	cmp	x19, x20
100a43c04:     	b.eq	0x100a43c78 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x368>
100a43c08:     	ldr	x8, [x19, #0x8]
100a43c0c:     	ldr	x9, [x8, #0x60]
100a43c10:     	cbz	x9, 0x100a43c38 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x328>
100a43c14:     	ldr	x9, [x9, #0x48]
100a43c18:     	cbz	x9, 0x100a43c38 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x328>
100a43c1c:     	mov	x0, x19
100a43c20:     	blr	x9
100a43c24:     	sxtw	x0, w0
100a43c28:     	b	0x100a43c6c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x35c>
100a43c2c:     	cbz	x0, 0x100a4427c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x96c>
100a43c30:     	str	x23, [sp, #0x88]
100a43c34:     	b	0x100a43c98 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x388>
100a43c38:     	ldr	x9, [x8, #0x70]
100a43c3c:     	cbz	x9, 0x100a43c54 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x344>
100a43c40:     	ldr	x9, [x9]
100a43c44:     	cbz	x9, 0x100a43c54 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x344>
100a43c48:     	mov	x0, x19
100a43c4c:     	blr	x9
100a43c50:     	b	0x100a43c6c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x35c>
100a43c54:     	ldr	x8, [x8, #0x68]
100a43c58:     	cbz	x8, 0x100a43c74 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x364>
100a43c5c:     	ldr	x8, [x8]
100a43c60:     	cbz	x8, 0x100a43c74 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x364>
100a43c64:     	mov	x0, x19
100a43c68:     	blr	x8
100a43c6c:     	cmp	x0, #0x0
100a43c70:     	b.le	0x100a44254 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x944>
100a43c74:     	mov	w21, #0x1               ; =1
100a43c78:     	ldr	x8, [x19]
100a43c7c:     	subs	x8, x8, #0x1
100a43c80:     	str	x8, [x19]
100a43c84:     	b.eq	0x100a44268 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x958>
100a43c88:     	cbz	w21, 0x100a4427c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x96c>
100a43c8c:     	cmn	w21, #0x1
100a43c90:     	str	x23, [sp, #0x88]
100a43c94:     	b.ne	0x100a4410c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x7fc>
100a43c98:     	mov	x28, #0x0               ; =0
100a43c9c:     	mov	x24, #0x0               ; =0
100a43ca0:     	mov	x22, #0x0               ; =0
100a43ca4:     	mov	x21, #0x0               ; =0
100a43ca8:     	mov	x9, #0x0                ; =0
100a43cac:     	str	xzr, [sp, #0xb0]
100a43cb0:     	ldr	q0, [x26, #0x60]
100a43cb4:     	stur	q0, [x29, #-0xa0]
100a43cb8:     	ldr	x8, [x26, #0x70]
100a43cbc:     	stur	x8, [x29, #-0x90]
100a43cc0:     	stp	xzr, xzr, [x26, #0x68]
100a43cc4:     	str	xzr, [x26, #0x60]
100a43cc8:     	mov	w19, #0x59              ; =89
100a43ccc:     	mov	x23, x25
100a43cd0:     	ldur	x20, [x29, #-0x90]
100a43cd4:     	cbz	x20, 0x100a43d14 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x404>
100a43cd8:     	ldr	x8, [x20, #0x18]
100a43cdc:     	cmp	x8, x27
100a43ce0:     	b.eq	0x100a43d64 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x454>
100a43ce4:     	mov	x25, x21
100a43ce8:     	mov	x21, x9
100a43cec:     	mov	x0, x27
100a43cf0:     	mov	x1, x19
100a43cf4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a43cf8:     	str	x20, [x0, #0x10]
100a43cfc:     	ldr	x8, [x20]
100a43d00:     	add	x8, x8, #0x1
100a43d04:     	str	x8, [x20]
100a43d08:     	ldur	x8, [x29, #-0x90]
100a43d0c:     	cbnz	x8, 0x100a43d30 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x420>
100a43d10:     	b	0x100a43d58 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x448>
100a43d14:     	mov	x25, x21
100a43d18:     	mov	x21, x9
100a43d1c:     	mov	x0, x27
100a43d20:     	mov	x1, x19
100a43d24:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a43d28:     	ldur	x8, [x29, #-0x90]
100a43d2c:     	cbz	x8, 0x100a43d58 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x448>
100a43d30:     	ldr	x9, [x8]
100a43d34:     	subs	x9, x9, #0x1
100a43d38:     	str	x9, [x8]
100a43d3c:     	b.ne	0x100a43d58 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x448>
100a43d40:     	ldr	x9, [x8, #0x8]
100a43d44:     	ldr	x9, [x9, #0x30]
100a43d48:     	mov	x19, x0
100a43d4c:     	mov	x0, x8
100a43d50:     	blr	x9
100a43d54:     	mov	x0, x19
100a43d58:     	stur	x0, [x29, #-0x90]
100a43d5c:     	mov	x9, x21
100a43d60:     	mov	x21, x25
100a43d64:     	stp	x24, x28, [sp, #0x58]
100a43d68:     	stp	x21, x22, [sp, #0x48]
100a43d6c:     	mov	x25, x21
100a43d70:     	mov	x21, x9
100a43d74:     	ldr	x8, [sp, #0xb0]
100a43d78:     	stp	x8, x9, [sp, #0x38]
100a43d7c:     	ldp	x20, x9, [sp, #0x90]
100a43d80:     	stp	x20, x23, [sp, #0x28]
100a43d84:     	ldp	x11, x10, [sp, #0xa0]
100a43d88:     	stp	x10, x9, [sp, #0x18]
100a43d8c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a43d90:     	add	x1, x1, #0xef2
100a43d94:     	ldr	x8, [sp, #0x88]
100a43d98:     	stp	x8, x11, [sp, #0x8]
100a43d9c:     	ldr	x8, [sp, #0xb8]
100a43da0:     	str	x8, [sp]
100a43da4:     	mov	x0, x27
100a43da8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a43dac:     	adrp	x19, 0x10260f000 <__MergedGlobals.122+0x600>
100a43db0:     	ldr	x0, [x19, #0x680]
100a43db4:     	cmp	x27, x0
100a43db8:     	b.ne	0x100a43ddc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x4cc>
100a43dbc:     	ldr	x8, [x0]
100a43dc0:     	subs	x8, x8, #0x1
100a43dc4:     	str	x8, [x0]
100a43dc8:     	b.ne	0x100a43dd8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x4c8>
100a43dcc:     	ldr	x8, [x0, #0x8]
100a43dd0:     	ldr	x8, [x8, #0x30]
100a43dd4:     	blr	x8
100a43dd8:     	str	xzr, [x19, #0x680]
100a43ddc:     	ldr	x8, [x26, #0x38]
100a43de0:     	ldr	x9, [x8, #0x8]
100a43de4:     	ldp	x19, x9, [x9, #0x28]
100a43de8:     	str	x9, [x8, #0x8]
100a43dec:     	mov	w8, #-0x1               ; =-1
100a43df0:     	str	w8, [x19, #0x40]
100a43df4:     	ldr	x0, [x19, #0x10]
100a43df8:     	cbz	x0, 0x100a43e10 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x500>
100a43dfc:     	str	xzr, [x19, #0x10]
100a43e00:     	ldr	x8, [x0]
100a43e04:     	subs	x8, x8, #0x1
100a43e08:     	str	x8, [x0]
100a43e0c:     	b.eq	0x100a440e8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x7d8>
100a43e10:     	ldr	x8, [x19]
100a43e14:     	subs	x8, x8, #0x1
100a43e18:     	str	x8, [x19]
100a43e1c:     	ldr	x27, [sp, #0xa8]
100a43e20:     	b.ne	0x100a43e34 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x524>
100a43e24:     	ldr	x8, [x19, #0x8]
100a43e28:     	ldr	x8, [x8, #0x30]
100a43e2c:     	mov	x0, x19
100a43e30:     	blr	x8
100a43e34:     	str	xzr, [x19, #0x88]
100a43e38:     	ldur	q0, [x29, #-0xa0]
100a43e3c:     	str	q0, [sp, #0xc0]
100a43e40:     	ldur	x8, [x29, #-0x90]
100a43e44:     	str	x8, [sp, #0xd0]
100a43e48:     	stp	xzr, xzr, [x29, #-0xa0]
100a43e4c:     	stur	xzr, [x29, #-0x90]
100a43e50:     	ldr	x8, [x23]
100a43e54:     	subs	x8, x8, #0x1
100a43e58:     	str	x8, [x23]
100a43e5c:     	b.ne	0x100a43e70 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x560>
100a43e60:     	ldr	x8, [x23, #0x8]
100a43e64:     	ldr	x8, [x8, #0x30]
100a43e68:     	mov	x0, x23
100a43e6c:     	blr	x8
100a43e70:     	ldr	x0, [sp, #0xb0]
100a43e74:     	ldr	x23, [sp, #0x88]
100a43e78:     	cbz	x0, 0x100a43e98 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x588>
100a43e7c:     	ldr	x8, [x0]
100a43e80:     	subs	x8, x8, #0x1
100a43e84:     	str	x8, [x0]
100a43e88:     	b.ne	0x100a43e98 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x588>
100a43e8c:     	ldr	x8, [x0, #0x8]
100a43e90:     	ldr	x8, [x8, #0x30]
100a43e94:     	blr	x8
100a43e98:     	cbz	x21, 0x100a43ebc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x5ac>
100a43e9c:     	ldr	x8, [x21]
100a43ea0:     	subs	x8, x8, #0x1
100a43ea4:     	str	x8, [x21]
100a43ea8:     	b.ne	0x100a43ebc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x5ac>
100a43eac:     	ldr	x8, [x21, #0x8]
100a43eb0:     	ldr	x8, [x8, #0x30]
100a43eb4:     	mov	x0, x21
100a43eb8:     	blr	x8
100a43ebc:     	cbz	x25, 0x100a43ee0 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x5d0>
100a43ec0:     	ldr	x8, [x25]
100a43ec4:     	subs	x8, x8, #0x1
100a43ec8:     	str	x8, [x25]
100a43ecc:     	b.ne	0x100a43ee0 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x5d0>
100a43ed0:     	ldr	x8, [x25, #0x8]
100a43ed4:     	ldr	x8, [x8, #0x30]
100a43ed8:     	mov	x0, x25
100a43edc:     	blr	x8
100a43ee0:     	cbz	x22, 0x100a43f04 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x5f4>
100a43ee4:     	ldr	x8, [x22]
100a43ee8:     	subs	x8, x8, #0x1
100a43eec:     	str	x8, [x22]
100a43ef0:     	b.ne	0x100a43f04 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x5f4>
100a43ef4:     	ldr	x8, [x22, #0x8]
100a43ef8:     	ldr	x8, [x8, #0x30]
100a43efc:     	mov	x0, x22
100a43f00:     	blr	x8
100a43f04:     	ldr	x19, [sp, #0xb8]
100a43f08:     	cbz	x24, 0x100a43f2c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x61c>
100a43f0c:     	ldr	x8, [x24]
100a43f10:     	subs	x8, x8, #0x1
100a43f14:     	str	x8, [x24]
100a43f18:     	b.ne	0x100a43f2c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x61c>
100a43f1c:     	ldr	x8, [x24, #0x8]
100a43f20:     	ldr	x8, [x8, #0x30]
100a43f24:     	mov	x0, x24
100a43f28:     	blr	x8
100a43f2c:     	cbz	x28, 0x100a43f50 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x640>
100a43f30:     	ldr	x8, [x28]
100a43f34:     	subs	x8, x8, #0x1
100a43f38:     	str	x8, [x28]
100a43f3c:     	b.ne	0x100a43f50 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x640>
100a43f40:     	ldr	x8, [x28, #0x8]
100a43f44:     	ldr	x8, [x8, #0x30]
100a43f48:     	mov	x0, x28
100a43f4c:     	blr	x8
100a43f50:     	ldr	q0, [sp, #0xc0]
100a43f54:     	stur	q0, [x29, #-0xa0]
100a43f58:     	ldr	x8, [sp, #0xd0]
100a43f5c:     	stur	x8, [x29, #-0x90]
100a43f60:     	ldr	x8, [x19]
100a43f64:     	subs	x8, x8, #0x1
100a43f68:     	str	x8, [x19]
100a43f6c:     	b.eq	0x100a44030 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x720>
100a43f70:     	ldr	x8, [x23]
100a43f74:     	subs	x8, x8, #0x1
100a43f78:     	str	x8, [x23]
100a43f7c:     	ldr	x19, [sp, #0x98]
100a43f80:     	b.eq	0x100a44054 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x744>
100a43f84:     	ldr	x0, [sp, #0xa0]
100a43f88:     	ldr	x8, [x0]
100a43f8c:     	subs	x8, x8, #0x1
100a43f90:     	str	x8, [x0]
100a43f94:     	b.eq	0x100a44078 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x768>
100a43f98:     	ldr	x8, [x27]
100a43f9c:     	subs	x8, x8, #0x1
100a43fa0:     	str	x8, [x27]
100a43fa4:     	b.eq	0x100a44094 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x784>
100a43fa8:     	ldr	x8, [x19]
100a43fac:     	subs	x8, x8, #0x1
100a43fb0:     	str	x8, [x19]
100a43fb4:     	b.eq	0x100a440b4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x7a4>
100a43fb8:     	ldr	x8, [x20]
100a43fbc:     	subs	x8, x8, #0x1
100a43fc0:     	str	x8, [x20]
100a43fc4:     	b.eq	0x100a440d4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x7c4>
100a43fc8:     	ldur	x8, [x29, #-0x90]
100a43fcc:     	ldp	x0, x19, [x26, #0x60]
100a43fd0:     	ldr	x20, [x26, #0x70]
100a43fd4:     	ldur	q0, [x29, #-0xa0]
100a43fd8:     	str	q0, [x26, #0x60]
100a43fdc:     	str	x8, [x26, #0x70]
100a43fe0:     	cbz	x0, 0x100a44000 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x6f0>
100a43fe4:     	ldr	x8, [x0]
100a43fe8:     	subs	x8, x8, #0x1
100a43fec:     	str	x8, [x0]
100a43ff0:     	b.ne	0x100a44000 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x6f0>
100a43ff4:     	ldr	x8, [x0, #0x8]
100a43ff8:     	ldr	x8, [x8, #0x30]
100a43ffc:     	blr	x8
100a44000:     	cbz	x19, 0x100a44024 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x714>
100a44004:     	ldr	x8, [x19]
100a44008:     	subs	x8, x8, #0x1
100a4400c:     	str	x8, [x19]
100a44010:     	b.ne	0x100a44024 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x714>
100a44014:     	ldr	x8, [x19, #0x8]
100a44018:     	ldr	x8, [x8, #0x30]
100a4401c:     	mov	x0, x19
100a44020:     	blr	x8
100a44024:     	mov	x25, #0x0               ; =0
100a44028:     	cbnz	x20, 0x100a4446c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xb5c>
100a4402c:     	b	0x100a4448c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xb7c>
100a44030:     	ldr	x8, [x19, #0x8]
100a44034:     	ldr	x8, [x8, #0x30]
100a44038:     	mov	x0, x19
100a4403c:     	blr	x8
100a44040:     	ldr	x8, [x23]
100a44044:     	subs	x8, x8, #0x1
100a44048:     	str	x8, [x23]
100a4404c:     	ldr	x19, [sp, #0x98]
100a44050:     	b.ne	0x100a43f84 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x674>
100a44054:     	ldr	x8, [x23, #0x8]
100a44058:     	ldr	x8, [x8, #0x30]
100a4405c:     	mov	x0, x23
100a44060:     	blr	x8
100a44064:     	ldr	x0, [sp, #0xa0]
100a44068:     	ldr	x8, [x0]
100a4406c:     	subs	x8, x8, #0x1
100a44070:     	str	x8, [x0]
100a44074:     	b.ne	0x100a43f98 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x688>
100a44078:     	ldr	x8, [x0, #0x8]
100a4407c:     	ldr	x8, [x8, #0x30]
100a44080:     	blr	x8
100a44084:     	ldr	x8, [x27]
100a44088:     	subs	x8, x8, #0x1
100a4408c:     	str	x8, [x27]
100a44090:     	b.ne	0x100a43fa8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x698>
100a44094:     	ldr	x8, [x27, #0x8]
100a44098:     	ldr	x8, [x8, #0x30]
100a4409c:     	mov	x0, x27
100a440a0:     	blr	x8
100a440a4:     	ldr	x8, [x19]
100a440a8:     	subs	x8, x8, #0x1
100a440ac:     	str	x8, [x19]
100a440b0:     	b.ne	0x100a43fb8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x6a8>
100a440b4:     	ldr	x8, [x19, #0x8]
100a440b8:     	ldr	x8, [x8, #0x30]
100a440bc:     	mov	x0, x19
100a440c0:     	blr	x8
100a440c4:     	ldr	x8, [x20]
100a440c8:     	subs	x8, x8, #0x1
100a440cc:     	str	x8, [x20]
100a440d0:     	b.ne	0x100a43fc8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x6b8>
100a440d4:     	ldr	x8, [x20, #0x8]
100a440d8:     	ldr	x8, [x8, #0x30]
100a440dc:     	mov	x0, x20
100a440e0:     	blr	x8
100a440e4:     	b	0x100a43fc8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x6b8>
100a440e8:     	ldr	x8, [x0, #0x8]
100a440ec:     	ldr	x8, [x8, #0x30]
100a440f0:     	blr	x8
100a440f4:     	ldr	x8, [x19]
100a440f8:     	subs	x8, x8, #0x1
100a440fc:     	str	x8, [x19]
100a44100:     	ldr	x27, [sp, #0xa8]
100a44104:     	b.ne	0x100a43e34 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x524>
100a44108:     	b	0x100a43e24 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x514>
100a4410c:     	ldr	x9, [sp, #0x90]
100a44110:     	cmp	x9, x20
100a44114:     	b.eq	0x100a441d4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x8c4>
100a44118:     	ldr	x8, [x9]
100a4411c:     	add	x8, x8, #0x1
100a44120:     	str	x8, [x9]
100a44124:     	mov	x22, x9
100a44128:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4412c:     	add	x8, x8, #0xf78
100a44130:     	ldr	x2, [x8, #0x160]
100a44134:     	mov	x0, x26
100a44138:     	mov	x1, x22
100a4413c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a44140:     	cbz	x0, 0x100a445c8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xcb8>
100a44144:     	mov	x21, x0
100a44148:     	str	x22, [sp, #0xb0]
100a4414c:     	mov	w8, #0x5d               ; =93
100a44150:     	str	w8, [x27, #0x28]
100a44154:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a44158:     	ldr	x2, [x8, #0x818]
100a4415c:     	mov	x0, x26
100a44160:     	mov	x1, x21
100a44164:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a44168:     	mov	x19, x0
100a4416c:     	ldr	x8, [x21]
100a44170:     	subs	x8, x8, #0x1
100a44174:     	str	x8, [x21]
100a44178:     	b.ne	0x100a4418c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x87c>
100a4417c:     	ldr	x8, [x21, #0x8]
100a44180:     	ldr	x8, [x8, #0x30]
100a44184:     	mov	x0, x21
100a44188:     	blr	x8
100a4418c:     	cbz	x19, 0x100a448e8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xfd8>
100a44190:     	cmp	x19, x24
100a44194:     	b.eq	0x100a4460c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xcfc>
100a44198:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4419c:     	ldr	x8, [x8, #0x380]
100a441a0:     	cmp	x19, x8
100a441a4:     	b.eq	0x100a4470c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xdfc>
100a441a8:     	cmp	x19, x20
100a441ac:     	b.eq	0x100a4470c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xdfc>
100a441b0:     	ldr	x8, [x19, #0x8]
100a441b4:     	ldr	x9, [x8, #0x60]
100a441b8:     	cbz	x9, 0x100a44690 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xd80>
100a441bc:     	ldr	x9, [x9, #0x48]
100a441c0:     	cbz	x9, 0x100a44690 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xd80>
100a441c4:     	mov	x0, x19
100a441c8:     	blr	x9
100a441cc:     	sxtw	x0, w0
100a441d0:     	b	0x100a446c4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xdb4>
100a441d4:     	ldr	x2, [x22, #0x808]
100a441d8:     	mov	x0, x26
100a441dc:     	ldr	x21, [sp, #0xb8]
100a441e0:     	mov	x1, x21
100a441e4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a441e8:     	cbz	x0, 0x100a445e8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xcd8>
100a441ec:     	mov	x19, x0
100a441f0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a441f4:     	ldr	x2, [x8, #0x810]
100a441f8:     	mov	x0, x26
100a441fc:     	mov	x1, x21
100a44200:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a44204:     	cbz	x0, 0x100a44614 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xd04>
100a44208:     	mov	x21, x0
100a4420c:     	mov	w8, #0x5c               ; =92
100a44210:     	str	w8, [x27, #0x28]
100a44214:     	stp	x23, x0, [x29, #-0x80]
100a44218:     	sub	x2, x29, #0x80
100a4421c:     	mov	x0, x26
100a44220:     	mov	x1, x19
100a44224:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a44228:     	mov	x22, x0
100a4422c:     	ldr	x8, [x19]
100a44230:     	subs	x8, x8, #0x1
100a44234:     	str	x8, [x19]
100a44238:     	b.eq	0x100a44658 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xd48>
100a4423c:     	ldr	x8, [x21]
100a44240:     	subs	x8, x8, #0x1
100a44244:     	str	x8, [x21]
100a44248:     	b.eq	0x100a44678 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xd68>
100a4424c:     	cbnz	x22, 0x100a44128 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x818>
100a44250:     	b	0x100a445ec <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xcdc>
100a44254:     	csetm	w21, ne
100a44258:     	ldr	x8, [x19]
100a4425c:     	subs	x8, x8, #0x1
100a44260:     	str	x8, [x19]
100a44264:     	b.ne	0x100a43c88 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x378>
100a44268:     	ldr	x8, [x19, #0x8]
100a4426c:     	ldr	x8, [x8, #0x30]
100a44270:     	mov	x0, x19
100a44274:     	blr	x8
100a44278:     	cbnz	w21, 0x100a43c8c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x37c>
100a4427c:     	str	xzr, [sp, #0xb0]
100a44280:     	ldr	x8, [x25]
100a44284:     	add	x8, x8, #0x1
100a44288:     	str	x8, [x25]
100a4428c:     	ldr	x27, [sp, #0xa8]
100a44290:     	ldr	x8, [x26, #0x38]
100a44294:     	ldr	x9, [x8, #0x8]
100a44298:     	ldp	x19, x9, [x9, #0x28]
100a4429c:     	str	x9, [x8, #0x8]
100a442a0:     	mov	w8, #-0x1               ; =-1
100a442a4:     	str	w8, [x19, #0x40]
100a442a8:     	ldr	x0, [x19, #0x10]
100a442ac:     	cbz	x0, 0x100a442c4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x9b4>
100a442b0:     	str	xzr, [x19, #0x10]
100a442b4:     	ldr	x8, [x0]
100a442b8:     	subs	x8, x8, #0x1
100a442bc:     	str	x8, [x0]
100a442c0:     	b.eq	0x100a445a8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xc98>
100a442c4:     	ldr	x8, [x19]
100a442c8:     	subs	x8, x8, #0x1
100a442cc:     	str	x8, [x19]
100a442d0:     	b.ne	0x100a442e4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x9d4>
100a442d4:     	ldr	x8, [x19, #0x8]
100a442d8:     	ldr	x8, [x8, #0x30]
100a442dc:     	mov	x0, x19
100a442e0:     	blr	x8
100a442e4:     	mov	x28, #0x0               ; =0
100a442e8:     	mov	x24, #0x0               ; =0
100a442ec:     	mov	x22, #0x0               ; =0
100a442f0:     	mov	x21, #0x0               ; =0
100a442f4:     	mov	x0, #0x0                ; =0
100a442f8:     	str	xzr, [x19, #0x88]
100a442fc:     	ldr	x8, [x25]
100a44300:     	ldr	x20, [sp, #0x90]
100a44304:     	subs	x8, x8, #0x1
100a44308:     	str	x8, [x25]
100a4430c:     	ldr	x19, [sp, #0xb0]
100a44310:     	b.ne	0x100a4433c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xa2c>
100a44314:     	ldr	x8, [x25, #0x8]
100a44318:     	ldr	x8, [x8, #0x30]
100a4431c:     	mov	x26, x25
100a44320:     	mov	x25, x21
100a44324:     	mov	x21, x0
100a44328:     	mov	x0, x26
100a4432c:     	blr	x8
100a44330:     	mov	x0, x21
100a44334:     	mov	x21, x25
100a44338:     	mov	x25, x26
100a4433c:     	cbz	x19, 0x100a44380 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xa70>
100a44340:     	ldr	x8, [x19]
100a44344:     	subs	x8, x8, #0x1
100a44348:     	str	x8, [x19]
100a4434c:     	b.ne	0x100a44380 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xa70>
100a44350:     	ldr	x8, [x19, #0x8]
100a44354:     	ldr	x8, [x8, #0x30]
100a44358:     	mov	x26, x23
100a4435c:     	mov	x23, x25
100a44360:     	mov	x25, x21
100a44364:     	mov	x21, x0
100a44368:     	mov	x0, x19
100a4436c:     	blr	x8
100a44370:     	mov	x0, x21
100a44374:     	mov	x21, x25
100a44378:     	mov	x25, x23
100a4437c:     	mov	x23, x26
100a44380:     	cbz	x0, 0x100a443a0 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xa90>
100a44384:     	ldr	x8, [x0]
100a44388:     	subs	x8, x8, #0x1
100a4438c:     	str	x8, [x0]
100a44390:     	b.ne	0x100a443a0 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xa90>
100a44394:     	ldr	x8, [x0, #0x8]
100a44398:     	ldr	x8, [x8, #0x30]
100a4439c:     	blr	x8
100a443a0:     	cbz	x21, 0x100a443c4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xab4>
100a443a4:     	ldr	x8, [x21]
100a443a8:     	subs	x8, x8, #0x1
100a443ac:     	str	x8, [x21]
100a443b0:     	b.ne	0x100a443c4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xab4>
100a443b4:     	ldr	x8, [x21, #0x8]
100a443b8:     	ldr	x8, [x8, #0x30]
100a443bc:     	mov	x0, x21
100a443c0:     	blr	x8
100a443c4:     	cbz	x22, 0x100a443e8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xad8>
100a443c8:     	ldr	x8, [x22]
100a443cc:     	subs	x8, x8, #0x1
100a443d0:     	str	x8, [x22]
100a443d4:     	b.ne	0x100a443e8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xad8>
100a443d8:     	ldr	x8, [x22, #0x8]
100a443dc:     	ldr	x8, [x8, #0x30]
100a443e0:     	mov	x0, x22
100a443e4:     	blr	x8
100a443e8:     	ldr	x19, [sp, #0xb8]
100a443ec:     	cbz	x24, 0x100a44400 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xaf0>
100a443f0:     	ldr	x8, [x24]
100a443f4:     	subs	x8, x8, #0x1
100a443f8:     	str	x8, [x24]
100a443fc:     	b.eq	0x100a444c8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xbb8>
100a44400:     	cbz	x28, 0x100a44414 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xb04>
100a44404:     	ldr	x8, [x28]
100a44408:     	subs	x8, x8, #0x1
100a4440c:     	str	x8, [x28]
100a44410:     	b.eq	0x100a444e0 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xbd0>
100a44414:     	ldr	x8, [x19]
100a44418:     	subs	x8, x8, #0x1
100a4441c:     	str	x8, [x19]
100a44420:     	b.eq	0x100a44500 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xbf0>
100a44424:     	ldr	x8, [x23]
100a44428:     	subs	x8, x8, #0x1
100a4442c:     	str	x8, [x23]
100a44430:     	ldr	x19, [sp, #0x98]
100a44434:     	b.eq	0x100a44524 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xc14>
100a44438:     	ldr	x0, [sp, #0xa0]
100a4443c:     	ldr	x8, [x0]
100a44440:     	subs	x8, x8, #0x1
100a44444:     	str	x8, [x0]
100a44448:     	b.eq	0x100a44548 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xc38>
100a4444c:     	ldr	x8, [x27]
100a44450:     	subs	x8, x8, #0x1
100a44454:     	str	x8, [x27]
100a44458:     	b.eq	0x100a44564 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xc54>
100a4445c:     	ldr	x8, [x19]
100a44460:     	subs	x8, x8, #0x1
100a44464:     	str	x8, [x19]
100a44468:     	b.eq	0x100a44584 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xc74>
100a4446c:     	ldr	x8, [x20]
100a44470:     	subs	x8, x8, #0x1
100a44474:     	str	x8, [x20]
100a44478:     	b.ne	0x100a4448c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xb7c>
100a4447c:     	ldr	x8, [x20, #0x8]
100a44480:     	ldr	x8, [x8, #0x30]
100a44484:     	mov	x0, x20
100a44488:     	blr	x8
100a4448c:     	ldur	x8, [x29, #-0x60]
100a44490:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a44494:     	ldr	x9, [x9, #0x10]
100a44498:     	ldr	x9, [x9]
100a4449c:     	cmp	x9, x8
100a444a0:     	b.ne	0x100a4525c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x194c>
100a444a4:     	mov	x0, x25
100a444a8:     	ldp	x29, x30, [sp, #0x1e0]
100a444ac:     	ldp	x20, x19, [sp, #0x1d0]
100a444b0:     	ldp	x22, x21, [sp, #0x1c0]
100a444b4:     	ldp	x24, x23, [sp, #0x1b0]
100a444b8:     	ldp	x26, x25, [sp, #0x1a0]
100a444bc:     	ldp	x28, x27, [sp, #0x190]
100a444c0:     	add	sp, sp, #0x1f0
100a444c4:     	ret
100a444c8:     	ldr	x8, [x24, #0x8]
100a444cc:     	ldr	x8, [x8, #0x30]
100a444d0:     	mov	x0, x24
100a444d4:     	blr	x8
100a444d8:     	cbnz	x28, 0x100a44404 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xaf4>
100a444dc:     	b	0x100a44414 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xb04>
100a444e0:     	ldr	x8, [x28, #0x8]
100a444e4:     	ldr	x8, [x8, #0x30]
100a444e8:     	mov	x0, x28
100a444ec:     	blr	x8
100a444f0:     	ldr	x8, [x19]
100a444f4:     	subs	x8, x8, #0x1
100a444f8:     	str	x8, [x19]
100a444fc:     	b.ne	0x100a44424 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xb14>
100a44500:     	ldr	x8, [x19, #0x8]
100a44504:     	ldr	x8, [x8, #0x30]
100a44508:     	mov	x0, x19
100a4450c:     	blr	x8
100a44510:     	ldr	x8, [x23]
100a44514:     	subs	x8, x8, #0x1
100a44518:     	str	x8, [x23]
100a4451c:     	ldr	x19, [sp, #0x98]
100a44520:     	b.ne	0x100a44438 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xb28>
100a44524:     	ldr	x8, [x23, #0x8]
100a44528:     	ldr	x8, [x8, #0x30]
100a4452c:     	mov	x0, x23
100a44530:     	blr	x8
100a44534:     	ldr	x0, [sp, #0xa0]
100a44538:     	ldr	x8, [x0]
100a4453c:     	subs	x8, x8, #0x1
100a44540:     	str	x8, [x0]
100a44544:     	b.ne	0x100a4444c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xb3c>
100a44548:     	ldr	x8, [x0, #0x8]
100a4454c:     	ldr	x8, [x8, #0x30]
100a44550:     	blr	x8
100a44554:     	ldr	x8, [x27]
100a44558:     	subs	x8, x8, #0x1
100a4455c:     	str	x8, [x27]
100a44560:     	b.ne	0x100a4445c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xb4c>
100a44564:     	ldr	x8, [x27, #0x8]
100a44568:     	ldr	x8, [x8, #0x30]
100a4456c:     	mov	x0, x27
100a44570:     	blr	x8
100a44574:     	ldr	x8, [x19]
100a44578:     	subs	x8, x8, #0x1
100a4457c:     	str	x8, [x19]
100a44580:     	b.ne	0x100a4446c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xb5c>
100a44584:     	ldr	x8, [x19, #0x8]
100a44588:     	ldr	x8, [x8, #0x30]
100a4458c:     	mov	x0, x19
100a44590:     	blr	x8
100a44594:     	ldr	x8, [x20]
100a44598:     	subs	x8, x8, #0x1
100a4459c:     	str	x8, [x20]
100a445a0:     	b.ne	0x100a4448c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xb7c>
100a445a4:     	b	0x100a4447c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xb6c>
100a445a8:     	ldr	x8, [x0, #0x8]
100a445ac:     	ldr	x8, [x8, #0x30]
100a445b0:     	blr	x8
100a445b4:     	ldr	x8, [x19]
100a445b8:     	subs	x8, x8, #0x1
100a445bc:     	str	x8, [x19]
100a445c0:     	b.ne	0x100a442e4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x9d4>
100a445c4:     	b	0x100a442d4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x9c4>
100a445c8:     	ldr	q0, [x26, #0x60]
100a445cc:     	stur	q0, [x29, #-0xa0]
100a445d0:     	ldr	x8, [x26, #0x70]
100a445d4:     	stur	x8, [x29, #-0x90]
100a445d8:     	stp	xzr, xzr, [x26, #0x68]
100a445dc:     	str	xzr, [x26, #0x60]
100a445e0:     	mov	w1, #0x5d               ; =93
100a445e4:     	b	0x100a44928 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1018>
100a445e8:     	mov	x22, #0x0               ; =0
100a445ec:     	ldr	q0, [x26, #0x60]
100a445f0:     	stur	q0, [x29, #-0xa0]
100a445f4:     	ldr	x8, [x26, #0x70]
100a445f8:     	stur	x8, [x29, #-0x90]
100a445fc:     	stp	xzr, xzr, [x26, #0x68]
100a44600:     	str	xzr, [x26, #0x60]
100a44604:     	mov	w1, #0x5c               ; =92
100a44608:     	b	0x100a44928 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1018>
100a4460c:     	mov	x19, x24
100a44610:     	b	0x100a44744 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xe34>
100a44614:     	ldr	q0, [x26, #0x60]
100a44618:     	stur	q0, [x29, #-0xa0]
100a4461c:     	ldr	x8, [x26, #0x70]
100a44620:     	stur	x8, [x29, #-0x90]
100a44624:     	stp	xzr, xzr, [x26, #0x68]
100a44628:     	str	xzr, [x26, #0x60]
100a4462c:     	ldr	x8, [x19]
100a44630:     	subs	x8, x8, #0x1
100a44634:     	str	x8, [x19]
100a44638:     	b.ne	0x100a4464c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xd3c>
100a4463c:     	ldr	x8, [x19, #0x8]
100a44640:     	ldr	x8, [x8, #0x30]
100a44644:     	mov	x0, x19
100a44648:     	blr	x8
100a4464c:     	mov	x22, #0x0               ; =0
100a44650:     	mov	w1, #0x5c               ; =92
100a44654:     	b	0x100a44928 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1018>
100a44658:     	ldr	x8, [x19, #0x8]
100a4465c:     	ldr	x8, [x8, #0x30]
100a44660:     	mov	x0, x19
100a44664:     	blr	x8
100a44668:     	ldr	x8, [x21]
100a4466c:     	subs	x8, x8, #0x1
100a44670:     	str	x8, [x21]
100a44674:     	b.ne	0x100a4424c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x93c>
100a44678:     	ldr	x8, [x21, #0x8]
100a4467c:     	ldr	x8, [x8, #0x30]
100a44680:     	mov	x0, x21
100a44684:     	blr	x8
100a44688:     	cbnz	x22, 0x100a44128 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x818>
100a4468c:     	b	0x100a445ec <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xcdc>
100a44690:     	ldr	x9, [x8, #0x70]
100a44694:     	cbz	x9, 0x100a446ac <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xd9c>
100a44698:     	ldr	x9, [x9]
100a4469c:     	cbz	x9, 0x100a446ac <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xd9c>
100a446a0:     	mov	x0, x19
100a446a4:     	blr	x9
100a446a8:     	b	0x100a446c4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xdb4>
100a446ac:     	ldr	x8, [x8, #0x68]
100a446b0:     	cbz	x8, 0x100a44744 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xe34>
100a446b4:     	ldr	x8, [x8]
100a446b8:     	cbz	x8, 0x100a44744 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xe34>
100a446bc:     	mov	x0, x19
100a446c0:     	blr	x8
100a446c4:     	cmp	x0, #0x0
100a446c8:     	b.gt	0x100a44744 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xe34>
100a446cc:     	cbz	x0, 0x100a4470c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xdfc>
100a446d0:     	ldr	q0, [x26, #0x60]
100a446d4:     	stur	q0, [x29, #-0xa0]
100a446d8:     	ldr	x8, [x26, #0x70]
100a446dc:     	stur	x8, [x29, #-0x90]
100a446e0:     	stp	xzr, xzr, [x26, #0x68]
100a446e4:     	str	xzr, [x26, #0x60]
100a446e8:     	ldr	x8, [x19]
100a446ec:     	subs	x8, x8, #0x1
100a446f0:     	str	x8, [x19]
100a446f4:     	b.ne	0x100a44900 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xff0>
100a446f8:     	ldr	x8, [x19, #0x8]
100a446fc:     	ldr	x8, [x8, #0x30]
100a44700:     	mov	x0, x19
100a44704:     	blr	x8
100a44708:     	b	0x100a44900 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xff0>
100a4470c:     	ldr	x8, [x19]
100a44710:     	subs	x8, x8, #0x1
100a44714:     	str	x8, [x19]
100a44718:     	b.ne	0x100a4472c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xe1c>
100a4471c:     	ldr	x8, [x19, #0x8]
100a44720:     	ldr	x8, [x8, #0x30]
100a44724:     	mov	x0, x19
100a44728:     	blr	x8
100a4472c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a44730:     	add	x8, x8, #0xf78
100a44734:     	ldr	x19, [x8, #0x48]
100a44738:     	ldr	x8, [x19]
100a4473c:     	add	x8, x8, #0x1
100a44740:     	str	x8, [x19]
100a44744:     	mov	x0, x19
100a44748:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a4474c:     	mov	x20, x0
100a44750:     	ldr	x8, [x19]
100a44754:     	subs	x8, x8, #0x1
100a44758:     	str	x8, [x19]
100a4475c:     	b.ne	0x100a44770 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xe60>
100a44760:     	ldr	x8, [x19, #0x8]
100a44764:     	ldr	x8, [x8, #0x30]
100a44768:     	mov	x0, x19
100a4476c:     	blr	x8
100a44770:     	cbz	x20, 0x100a448e8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xfd8>
100a44774:     	adrp	x21, 0x10260f000 <__MergedGlobals.122+0x600>
100a44778:     	ldr	x1, [x21, #0x820]
100a4477c:     	mov	x0, x25
100a44780:     	mov	x2, x20
100a44784:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a44788:     	ldr	x8, [x20]
100a4478c:     	subs	x8, x8, #0x1
100a44790:     	str	x8, [x20]
100a44794:     	b.ne	0x100a447a8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xe98>
100a44798:     	ldr	x8, [x20, #0x8]
100a4479c:     	ldr	x8, [x8, #0x30]
100a447a0:     	mov	x0, x20
100a447a4:     	blr	x8
100a447a8:     	bl	0x100a45fdc <_module_var_accessor_backend$services$custom_provider_video_contracts$document_contracts>
100a447ac:     	cbz	x0, 0x100a45238 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1928>
100a447b0:     	mov	x19, x0
100a447b4:     	ldr	x2, [x21, #0x820]
100a447b8:     	mov	x0, x26
100a447bc:     	mov	x1, x25
100a447c0:     	bl	0x10256bf8c <_DICT_GET_ITEM_WITH_ERROR>
100a447c4:     	cbz	x0, 0x100a44908 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xff8>
100a447c8:     	mov	x20, x0
100a447cc:     	mov	w8, #0x5e               ; =94
100a447d0:     	str	w8, [x27, #0x28]
100a447d4:     	mov	x0, x26
100a447d8:     	mov	x1, x19
100a447dc:     	mov	x2, x20
100a447e0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a447e4:     	mov	x19, x0
100a447e8:     	ldr	x8, [x20]
100a447ec:     	subs	x8, x8, #0x1
100a447f0:     	str	x8, [x20]
100a447f4:     	b.ne	0x100a44808 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xef8>
100a447f8:     	ldr	x8, [x20, #0x8]
100a447fc:     	ldr	x8, [x8, #0x30]
100a44800:     	mov	x0, x20
100a44804:     	blr	x8
100a44808:     	cbz	x19, 0x100a44908 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xff8>
100a4480c:     	adrp	x21, 0x10260f000 <__MergedGlobals.122+0x600>
100a44810:     	ldr	x1, [x21, #0x7a8]
100a44814:     	mov	x0, x25
100a44818:     	mov	x2, x19
100a4481c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a44820:     	ldr	x8, [x19]
100a44824:     	subs	x8, x8, #0x1
100a44828:     	str	x8, [x19]
100a4482c:     	b.ne	0x100a44840 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xf30>
100a44830:     	ldr	x8, [x19, #0x8]
100a44834:     	ldr	x8, [x8, #0x30]
100a44838:     	mov	x0, x19
100a4483c:     	blr	x8
100a44840:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a44844:     	add	x8, x8, #0x7d0
100a44848:     	ldr	x20, [x8]
100a4484c:     	ldr	x2, [x8, #0x50]
100a44850:     	mov	x0, x26
100a44854:     	mov	x1, x25
100a44858:     	bl	0x10256bf8c <_DICT_GET_ITEM_WITH_ERROR>
100a4485c:     	cbz	x0, 0x100a448b4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xfa4>
100a44860:     	mov	x19, x0
100a44864:     	mov	x1, x20
100a44868:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100a4486c:     	ldr	x8, [x19]
100a44870:     	subs	x8, x8, #0x1
100a44874:     	str	x8, [x19]
100a44878:     	b.ne	0x100a44894 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xf84>
100a4487c:     	ldr	x8, [x19, #0x8]
100a44880:     	ldr	x8, [x8, #0x30]
100a44884:     	mov	x20, x0
100a44888:     	mov	x0, x19
100a4488c:     	blr	x8
100a44890:     	mov	x0, x20
100a44894:     	cbz	w0, 0x100a44280 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x970>
100a44898:     	cmn	w0, #0x1
100a4489c:     	b.eq	0x100a448b4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xfa4>
100a448a0:     	ldr	x0, [sp, #0xa8]
100a448a4:     	bl	0x100a3ace4 <_CHECK_IF_TRUE>
100a448a8:     	cbz	w0, 0x100a44280 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x970>
100a448ac:     	cmn	w0, #0x1
100a448b0:     	b.ne	0x100a44bac <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x129c>
100a448b4:     	mov	x28, #0x0               ; =0
100a448b8:     	mov	x24, #0x0               ; =0
100a448bc:     	mov	x22, #0x0               ; =0
100a448c0:     	mov	x21, #0x0               ; =0
100a448c4:     	mov	x9, #0x0                ; =0
100a448c8:     	ldr	q0, [x26, #0x60]
100a448cc:     	stur	q0, [x29, #-0xa0]
100a448d0:     	ldr	x8, [x26, #0x70]
100a448d4:     	stur	x8, [x29, #-0x90]
100a448d8:     	stp	xzr, xzr, [x26, #0x68]
100a448dc:     	str	xzr, [x26, #0x60]
100a448e0:     	mov	w19, #0x62              ; =98
100a448e4:     	b	0x100a43ccc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x3bc>
100a448e8:     	ldr	q0, [x26, #0x60]
100a448ec:     	stur	q0, [x29, #-0xa0]
100a448f0:     	ldr	x8, [x26, #0x70]
100a448f4:     	stur	x8, [x29, #-0x90]
100a448f8:     	stp	xzr, xzr, [x26, #0x68]
100a448fc:     	str	xzr, [x26, #0x60]
100a44900:     	mov	w1, #0x5d               ; =93
100a44904:     	b	0x100a44924 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1014>
100a44908:     	ldr	q0, [x26, #0x60]
100a4490c:     	stur	q0, [x29, #-0xa0]
100a44910:     	ldr	x8, [x26, #0x70]
100a44914:     	stur	x8, [x29, #-0x90]
100a44918:     	stp	xzr, xzr, [x26, #0x68]
100a4491c:     	str	xzr, [x26, #0x60]
100a44920:     	mov	w1, #0x5e               ; =94
100a44924:     	ldr	x22, [sp, #0xb0]
100a44928:     	str	x22, [sp, #0xb0]
100a4492c:     	ldur	q0, [x29, #-0xa0]
100a44930:     	stur	q0, [x29, #-0x80]
100a44934:     	ldur	x8, [x29, #-0x90]
100a44938:     	stur	x8, [x29, #-0x70]
100a4493c:     	stp	xzr, xzr, [x29, #-0x98]
100a44940:     	stur	xzr, [x29, #-0xa0]
100a44944:     	ldr	x21, [x26, #0x140]
100a44948:     	cbz	x21, 0x100a44958 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1048>
100a4494c:     	ldr	x8, [x21]
100a44950:     	add	x8, x8, #0x1
100a44954:     	str	x8, [x21]
100a44958:     	ldur	x19, [x29, #-0x70]
100a4495c:     	mov	x0, x27
100a44960:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a44964:     	cbz	x19, 0x100a44978 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1068>
100a44968:     	str	x19, [x0, #0x10]
100a4496c:     	ldr	x8, [x19]
100a44970:     	add	x8, x8, #0x1
100a44974:     	str	x8, [x19]
100a44978:     	ldur	x8, [x29, #-0x70]
100a4497c:     	cbz	x8, 0x100a449a8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1098>
100a44980:     	ldr	x9, [x8]
100a44984:     	subs	x9, x9, #0x1
100a44988:     	str	x9, [x8]
100a4498c:     	b.ne	0x100a449a8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1098>
100a44990:     	ldr	x9, [x8, #0x8]
100a44994:     	ldr	x9, [x9, #0x30]
100a44998:     	mov	x19, x0
100a4499c:     	mov	x0, x8
100a449a0:     	blr	x9
100a449a4:     	mov	x0, x19
100a449a8:     	stur	x0, [x29, #-0x70]
100a449ac:     	sub	x1, x29, #0x80
100a449b0:     	mov	x0, x26
100a449b4:     	bl	0x100a3d5e8 <_PUBLISH_CURRENT_EXCEPTION>
100a449b8:     	ldr	x8, [x26, #0x140]
100a449bc:     	ldr	x1, [x8, #0x8]
100a449c0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a449c4:     	ldr	x2, [x8, #0x830]
100a449c8:     	mov	x0, x26
100a449cc:     	bl	0x100a3d728 <_EXCEPTION_MATCH_BOOL>
100a449d0:     	cbz	w0, 0x100a449fc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x10ec>
100a449d4:     	cmn	w0, #0x1
100a449d8:     	b.ne	0x100a44a30 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1120>
100a449dc:     	ldr	q0, [x26, #0x60]
100a449e0:     	stur	q0, [x29, #-0xa0]
100a449e4:     	ldr	x8, [x26, #0x70]
100a449e8:     	stur	x8, [x29, #-0x90]
100a449ec:     	stp	xzr, xzr, [x26, #0x68]
100a449f0:     	str	xzr, [x26, #0x60]
100a449f4:     	mov	w19, #0x5f              ; =95
100a449f8:     	b	0x100a44b44 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1234>
100a449fc:     	sub	x1, x29, #0xa0
100a44a00:     	mov	x0, x26
100a44a04:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a44a08:     	tbz	w0, #0x0, 0x100a45030 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1720>
100a44a0c:     	mov	w19, #0x0               ; =0
100a44a10:     	ldur	x8, [x29, #-0x90]
100a44a14:     	cbz	x8, 0x100a44b44 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1234>
100a44a18:     	ldr	x9, [x8, #0x18]
100a44a1c:     	cmp	x9, x27
100a44a20:     	b.ne	0x100a44b44 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1234>
100a44a24:     	ldr	w8, [x8, #0x24]
100a44a28:     	str	w8, [x27, #0x28]
100a44a2c:     	b	0x100a44b44 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1234>
100a44a30:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a44a34:     	ldr	x2, [x8, #0x838]
100a44a38:     	mov	x0, x26
100a44a3c:     	mov	x1, x25
100a44a40:     	bl	0x10256bf8c <_DICT_GET_ITEM_WITH_ERROR>
100a44a44:     	cbz	x0, 0x100a44b28 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1218>
100a44a48:     	mov	x20, x0
100a44a4c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a44a50:     	ldr	x2, [x8, #0x708]
100a44a54:     	mov	x0, x26
100a44a58:     	mov	x1, x20
100a44a5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a44a60:     	mov	x19, x0
100a44a64:     	ldr	x8, [x20]
100a44a68:     	subs	x8, x8, #0x1
100a44a6c:     	str	x8, [x20]
100a44a70:     	b.ne	0x100a44a84 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1174>
100a44a74:     	ldr	x8, [x20, #0x8]
100a44a78:     	ldr	x8, [x8, #0x30]
100a44a7c:     	mov	x0, x20
100a44a80:     	blr	x8
100a44a84:     	cbz	x19, 0x100a44b28 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1218>
100a44a88:     	mov	w8, #0x60               ; =96
100a44a8c:     	str	w8, [x27, #0x28]
100a44a90:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a44a94:     	ldr	x2, [x8, #0x840]
100a44a98:     	mov	x0, x26
100a44a9c:     	mov	x1, x19
100a44aa0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a44aa4:     	ldr	x8, [x19]
100a44aa8:     	subs	x8, x8, #0x1
100a44aac:     	str	x8, [x19]
100a44ab0:     	b.ne	0x100a44acc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x11bc>
100a44ab4:     	ldr	x8, [x19, #0x8]
100a44ab8:     	ldr	x8, [x8, #0x30]
100a44abc:     	mov	x20, x0
100a44ac0:     	mov	x0, x19
100a44ac4:     	blr	x8
100a44ac8:     	mov	x0, x20
100a44acc:     	cbz	x0, 0x100a44b28 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1218>
100a44ad0:     	ldr	x8, [x0]
100a44ad4:     	subs	x8, x8, #0x1
100a44ad8:     	str	x8, [x0]
100a44adc:     	b.ne	0x100a44aec <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x11dc>
100a44ae0:     	ldr	x8, [x0, #0x8]
100a44ae4:     	ldr	x8, [x8, #0x30]
100a44ae8:     	blr	x8
100a44aec:     	ldr	x8, [x25]
100a44af0:     	add	x8, x8, #0x1
100a44af4:     	str	x8, [x25]
100a44af8:     	ldr	x0, [x26, #0x140]
100a44afc:     	str	x21, [x26, #0x140]
100a44b00:     	ldr	x27, [sp, #0xa8]
100a44b04:     	cbz	x0, 0x100a44290 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x980>
100a44b08:     	ldr	x8, [x0]
100a44b0c:     	subs	x8, x8, #0x1
100a44b10:     	str	x8, [x0]
100a44b14:     	b.ne	0x100a44290 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x980>
100a44b18:     	ldr	x8, [x0, #0x8]
100a44b1c:     	ldr	x8, [x8, #0x30]
100a44b20:     	blr	x8
100a44b24:     	b	0x100a44290 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x980>
100a44b28:     	ldr	q0, [x26, #0x60]
100a44b2c:     	stur	q0, [x29, #-0xa0]
100a44b30:     	ldr	x8, [x26, #0x70]
100a44b34:     	stur	x8, [x29, #-0x90]
100a44b38:     	stp	xzr, xzr, [x26, #0x68]
100a44b3c:     	str	xzr, [x26, #0x60]
100a44b40:     	mov	w19, #0x60              ; =96
100a44b44:     	ldur	q0, [x29, #-0xa0]
100a44b48:     	stur	q0, [x29, #-0xc0]
100a44b4c:     	ldur	x8, [x29, #-0x90]
100a44b50:     	stur	x8, [x29, #-0xb0]
100a44b54:     	stp	xzr, xzr, [x29, #-0x98]
100a44b58:     	stur	xzr, [x29, #-0xa0]
100a44b5c:     	ldr	x0, [x26, #0x140]
100a44b60:     	str	x21, [x26, #0x140]
100a44b64:     	cbz	x0, 0x100a44b84 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1274>
100a44b68:     	ldr	x8, [x0]
100a44b6c:     	subs	x8, x8, #0x1
100a44b70:     	str	x8, [x0]
100a44b74:     	b.ne	0x100a44b84 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1274>
100a44b78:     	ldr	x8, [x0, #0x8]
100a44b7c:     	ldr	x8, [x8, #0x30]
100a44b80:     	blr	x8
100a44b84:     	mov	x28, #0x0               ; =0
100a44b88:     	mov	x24, #0x0               ; =0
100a44b8c:     	mov	x22, #0x0               ; =0
100a44b90:     	mov	x21, #0x0               ; =0
100a44b94:     	mov	x9, #0x0                ; =0
100a44b98:     	ldur	q0, [x29, #-0xc0]
100a44b9c:     	stur	q0, [x29, #-0xa0]
100a44ba0:     	ldur	x8, [x29, #-0xb0]
100a44ba4:     	stur	x8, [x29, #-0x90]
100a44ba8:     	b	0x100a43ccc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x3bc>
100a44bac:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a44bb0:     	ldr	x2, [x8, #0x848]
100a44bb4:     	mov	x0, x26
100a44bb8:     	ldr	x1, [sp, #0xa0]
100a44bbc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a44bc0:     	cbz	x0, 0x100a44d48 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1438>
100a44bc4:     	mov	x19, x0
100a44bc8:     	mov	w8, #0x65               ; =101
100a44bcc:     	str	w8, [x27, #0x28]
100a44bd0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a44bd4:     	ldr	x2, [x8, #0x850]
100a44bd8:     	mov	x0, x26
100a44bdc:     	mov	x1, x19
100a44be0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a44be4:     	mov	x20, x0
100a44be8:     	ldr	x8, [x19]
100a44bec:     	subs	x8, x8, #0x1
100a44bf0:     	str	x8, [x19]
100a44bf4:     	b.ne	0x100a44c08 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x12f8>
100a44bf8:     	ldr	x8, [x19, #0x8]
100a44bfc:     	ldr	x8, [x8, #0x30]
100a44c00:     	mov	x0, x19
100a44c04:     	blr	x8
100a44c08:     	cbz	x20, 0x100a44d48 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1438>
100a44c0c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a44c10:     	ldr	x1, [x8, #0x7d0]
100a44c14:     	mov	x0, x20
100a44c18:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
100a44c1c:     	mov	x19, x0
100a44c20:     	ldr	x8, [x20]
100a44c24:     	subs	x8, x8, #0x1
100a44c28:     	str	x8, [x20]
100a44c2c:     	b.ne	0x100a44c40 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1330>
100a44c30:     	ldr	x8, [x20, #0x8]
100a44c34:     	ldr	x8, [x8, #0x30]
100a44c38:     	mov	x0, x20
100a44c3c:     	blr	x8
100a44c40:     	cbz	x19, 0x100a44d48 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1438>
100a44c44:     	mov	x20, x21
100a44c48:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a44c4c:     	ldr	x8, [x8, #0x858]
100a44c50:     	mov	w9, #0x65               ; =101
100a44c54:     	str	w9, [x27, #0x28]
100a44c58:     	ldr	x9, [sp, #0xa8]
100a44c5c:     	stp	x19, x9, [x29, #-0x80]
100a44c60:     	stur	x8, [x29, #-0x70]
100a44c64:     	sub	x2, x29, #0x80
100a44c68:     	mov	x0, x26
100a44c6c:     	mov	x1, x28
100a44c70:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100a44c74:     	str	x0, [sp, #0x80]
100a44c78:     	ldr	x8, [x19]
100a44c7c:     	subs	x8, x8, #0x1
100a44c80:     	str	x8, [x19]
100a44c84:     	b.ne	0x100a44c98 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1388>
100a44c88:     	ldr	x8, [x19, #0x8]
100a44c8c:     	ldr	x8, [x8, #0x30]
100a44c90:     	mov	x0, x19
100a44c94:     	blr	x8
100a44c98:     	ldr	x8, [sp, #0x80]
100a44c9c:     	cbz	x8, 0x100a44d48 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1438>
100a44ca0:     	bl	0x100a43164 <_module_var_accessor_backend$services$custom_provider_video_contracts$contract_entries>
100a44ca4:     	cbz	x0, 0x100a45358 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1a48>
100a44ca8:     	mov	x1, x0
100a44cac:     	mov	w8, #0x66               ; =102
100a44cb0:     	str	w8, [x27, #0x28]
100a44cb4:     	mov	x0, x26
100a44cb8:     	ldr	x2, [sp, #0x80]
100a44cbc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a44cc0:     	mov	x21, x0
100a44cc4:     	cbz	x0, 0x100a45004 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x16f4>
100a44cc8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a44ccc:     	ldr	x1, [x1, #0x98]
100a44cd0:     	ldr	x0, [sp, #0x80]
100a44cd4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a44cd8:     	cmn	w0, #0x1
100a44cdc:     	b.eq	0x100a44d00 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x13f0>
100a44ce0:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a44ce4:     	ldr	x28, [x28, #0x380]
100a44ce8:     	cmp	w0, #0x0
100a44cec:     	csel	x0, x28, x24, eq
100a44cf0:     	bl	0x100a3ace4 <_CHECK_IF_TRUE>
100a44cf4:     	cbz	w0, 0x100a451ec <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x18dc>
100a44cf8:     	cmn	w0, #0x1
100a44cfc:     	b.ne	0x100a45040 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1730>
100a44d00:     	mov	x28, #0x0               ; =0
100a44d04:     	mov	x24, #0x0               ; =0
100a44d08:     	mov	x22, #0x0               ; =0
100a44d0c:     	ldr	q0, [x26, #0x60]
100a44d10:     	stur	q0, [x29, #-0xa0]
100a44d14:     	ldr	x8, [x26, #0x70]
100a44d18:     	stur	x8, [x29, #-0x90]
100a44d1c:     	stp	xzr, xzr, [x26, #0x68]
100a44d20:     	str	xzr, [x26, #0x60]
100a44d24:     	mov	w1, #0x67               ; =103
100a44d28:     	b	0x100a45230 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1920>
100a44d2c:     	sub	x3, x29, #0x80
100a44d30:     	mov	x0, x20
100a44d34:     	mov	x1, x19
100a44d38:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100a44d3c:     	ldur	x8, [x29, #-0x80]
100a44d40:     	cbnz	x8, 0x100a43b58 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x248>
100a44d44:     	bl	0x1024b0bb0 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog.cold.1>
100a44d48:     	mov	x9, #0x0                ; =0
100a44d4c:     	mov	x28, #0x0               ; =0
100a44d50:     	mov	x24, #0x0               ; =0
100a44d54:     	mov	x22, #0x0               ; =0
100a44d58:     	mov	x21, #0x0               ; =0
100a44d5c:     	ldr	q0, [x26, #0x60]
100a44d60:     	stur	q0, [x29, #-0xa0]
100a44d64:     	ldr	x8, [x26, #0x70]
100a44d68:     	stur	x8, [x29, #-0x90]
100a44d6c:     	stp	xzr, xzr, [x26, #0x68]
100a44d70:     	str	xzr, [x26, #0x60]
100a44d74:     	mov	w1, #0x65               ; =101
100a44d78:     	str	x9, [sp, #0x80]
100a44d7c:     	ldur	q0, [x29, #-0xa0]
100a44d80:     	stur	q0, [x29, #-0xe0]
100a44d84:     	ldur	x8, [x29, #-0x90]
100a44d88:     	stur	x8, [x29, #-0xd0]
100a44d8c:     	stp	xzr, xzr, [x29, #-0x98]
100a44d90:     	stur	xzr, [x29, #-0xa0]
100a44d94:     	ldr	x20, [x26, #0x140]
100a44d98:     	cbz	x20, 0x100a44da8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1498>
100a44d9c:     	ldr	x8, [x20]
100a44da0:     	add	x8, x8, #0x1
100a44da4:     	str	x8, [x20]
100a44da8:     	ldur	x19, [x29, #-0xd0]
100a44dac:     	mov	x0, x27
100a44db0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a44db4:     	cbz	x19, 0x100a44dc8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x14b8>
100a44db8:     	str	x19, [x0, #0x10]
100a44dbc:     	ldr	x8, [x19]
100a44dc0:     	add	x8, x8, #0x1
100a44dc4:     	str	x8, [x19]
100a44dc8:     	ldur	x8, [x29, #-0xd0]
100a44dcc:     	cbz	x8, 0x100a44df8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x14e8>
100a44dd0:     	ldr	x9, [x8]
100a44dd4:     	subs	x9, x9, #0x1
100a44dd8:     	str	x9, [x8]
100a44ddc:     	b.ne	0x100a44df8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x14e8>
100a44de0:     	ldr	x9, [x8, #0x8]
100a44de4:     	ldr	x9, [x9, #0x30]
100a44de8:     	mov	x19, x0
100a44dec:     	mov	x0, x8
100a44df0:     	blr	x9
100a44df4:     	mov	x0, x19
100a44df8:     	stur	x0, [x29, #-0xd0]
100a44dfc:     	sub	x1, x29, #0xe0
100a44e00:     	mov	x0, x26
100a44e04:     	bl	0x100a3d5e8 <_PUBLISH_CURRENT_EXCEPTION>
100a44e08:     	ldr	x8, [x26, #0x140]
100a44e0c:     	ldr	x1, [x8, #0x8]
100a44e10:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a44e14:     	ldr	x2, [x8, #0x830]
100a44e18:     	mov	x0, x26
100a44e1c:     	bl	0x100a3d728 <_EXCEPTION_MATCH_BOOL>
100a44e20:     	cbz	w0, 0x100a44e4c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x153c>
100a44e24:     	cmn	w0, #0x1
100a44e28:     	b.ne	0x100a44e80 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1570>
100a44e2c:     	ldr	q0, [x26, #0x60]
100a44e30:     	stur	q0, [x29, #-0xa0]
100a44e34:     	ldr	x8, [x26, #0x70]
100a44e38:     	stur	x8, [x29, #-0x90]
100a44e3c:     	stp	xzr, xzr, [x26, #0x68]
100a44e40:     	str	xzr, [x26, #0x60]
100a44e44:     	mov	w19, #0x72              ; =114
100a44e48:     	b	0x100a44fac <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x169c>
100a44e4c:     	sub	x1, x29, #0xa0
100a44e50:     	mov	x0, x26
100a44e54:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a44e58:     	tbz	w0, #0x0, 0x100a452d8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x19c8>
100a44e5c:     	mov	w19, #0x0               ; =0
100a44e60:     	ldur	x8, [x29, #-0x90]
100a44e64:     	cbz	x8, 0x100a44fac <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x169c>
100a44e68:     	ldr	x9, [x8, #0x18]
100a44e6c:     	cmp	x9, x27
100a44e70:     	b.ne	0x100a44fac <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x169c>
100a44e74:     	ldr	w8, [x8, #0x24]
100a44e78:     	str	w8, [x27, #0x28]
100a44e7c:     	b	0x100a44fac <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x169c>
100a44e80:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a44e84:     	ldr	x2, [x8, #0x838]
100a44e88:     	mov	x0, x26
100a44e8c:     	mov	x1, x25
100a44e90:     	bl	0x10256bf8c <_DICT_GET_ITEM_WITH_ERROR>
100a44e94:     	cbz	x0, 0x100a44f90 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1680>
100a44e98:     	mov	x19, x0
100a44e9c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a44ea0:     	ldr	x2, [x8, #0x708]
100a44ea4:     	mov	x0, x26
100a44ea8:     	mov	x1, x19
100a44eac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a44eb0:     	mov	x23, x0
100a44eb4:     	ldr	x8, [x19]
100a44eb8:     	subs	x8, x8, #0x1
100a44ebc:     	str	x8, [x19]
100a44ec0:     	b.ne	0x100a44ed4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x15c4>
100a44ec4:     	ldr	x8, [x19, #0x8]
100a44ec8:     	ldr	x8, [x8, #0x30]
100a44ecc:     	mov	x0, x19
100a44ed0:     	blr	x8
100a44ed4:     	cbz	x23, 0x100a44f90 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1680>
100a44ed8:     	mov	w8, #0x73               ; =115
100a44edc:     	str	w8, [x27, #0x28]
100a44ee0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a44ee4:     	ldr	x2, [x8, #0x898]
100a44ee8:     	mov	x0, x26
100a44eec:     	mov	x1, x23
100a44ef0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a44ef4:     	mov	x19, x0
100a44ef8:     	ldr	x8, [x23]
100a44efc:     	subs	x8, x8, #0x1
100a44f00:     	str	x8, [x23]
100a44f04:     	b.ne	0x100a44f18 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1608>
100a44f08:     	ldr	x8, [x23, #0x8]
100a44f0c:     	ldr	x8, [x8, #0x30]
100a44f10:     	mov	x0, x23
100a44f14:     	blr	x8
100a44f18:     	cbz	x19, 0x100a44f90 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1680>
100a44f1c:     	ldr	x8, [x19]
100a44f20:     	subs	x8, x8, #0x1
100a44f24:     	str	x8, [x19]
100a44f28:     	b.ne	0x100a44f3c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x162c>
100a44f2c:     	ldr	x8, [x19, #0x8]
100a44f30:     	ldr	x8, [x8, #0x30]
100a44f34:     	mov	x0, x19
100a44f38:     	blr	x8
100a44f3c:     	ldr	x0, [x26, #0x140]
100a44f40:     	str	x20, [x26, #0x140]
100a44f44:     	cbz	x0, 0x100a44f64 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1654>
100a44f48:     	ldr	x8, [x0]
100a44f4c:     	subs	x8, x8, #0x1
100a44f50:     	str	x8, [x0]
100a44f54:     	b.ne	0x100a44f64 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1654>
100a44f58:     	ldr	x8, [x0, #0x8]
100a44f5c:     	ldr	x8, [x8, #0x30]
100a44f60:     	blr	x8
100a44f64:     	ldr	x0, [x26, #0x38]
100a44f68:     	bl	0x100a3b338 <_popFrameStack>
100a44f6c:     	ldr	x8, [x25]
100a44f70:     	add	x8, x8, #0x1
100a44f74:     	ldp	x23, x20, [sp, #0x88]
100a44f78:     	ldp	x27, x19, [sp, #0xa8]
100a44f7c:     	ldr	x0, [sp, #0x80]
100a44f80:     	subs	x8, x8, #0x1
100a44f84:     	str	x8, [x25]
100a44f88:     	b.ne	0x100a4433c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xa2c>
100a44f8c:     	b	0x100a44314 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0xa04>
100a44f90:     	ldr	q0, [x26, #0x60]
100a44f94:     	stur	q0, [x29, #-0xa0]
100a44f98:     	ldr	x8, [x26, #0x70]
100a44f9c:     	stur	x8, [x29, #-0x90]
100a44fa0:     	stp	xzr, xzr, [x26, #0x68]
100a44fa4:     	str	xzr, [x26, #0x60]
100a44fa8:     	mov	w19, #0x73              ; =115
100a44fac:     	ldur	q0, [x29, #-0xa0]
100a44fb0:     	str	q0, [sp, #0xe0]
100a44fb4:     	ldur	x8, [x29, #-0x90]
100a44fb8:     	str	x8, [sp, #0xf0]
100a44fbc:     	stp	xzr, xzr, [x29, #-0x98]
100a44fc0:     	stur	xzr, [x29, #-0xa0]
100a44fc4:     	ldr	x0, [x26, #0x140]
100a44fc8:     	str	x20, [x26, #0x140]
100a44fcc:     	cbz	x0, 0x100a44fec <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x16dc>
100a44fd0:     	ldr	x8, [x0]
100a44fd4:     	subs	x8, x8, #0x1
100a44fd8:     	str	x8, [x0]
100a44fdc:     	b.ne	0x100a44fec <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x16dc>
100a44fe0:     	ldr	x8, [x0, #0x8]
100a44fe4:     	ldr	x8, [x8, #0x30]
100a44fe8:     	blr	x8
100a44fec:     	ldr	q0, [sp, #0xe0]
100a44ff0:     	stur	q0, [x29, #-0xa0]
100a44ff4:     	ldr	x8, [sp, #0xf0]
100a44ff8:     	stur	x8, [x29, #-0x90]
100a44ffc:     	ldr	x9, [sp, #0x80]
100a45000:     	b	0x100a43ccc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x3bc>
100a45004:     	mov	x28, #0x0               ; =0
100a45008:     	mov	x24, #0x0               ; =0
100a4500c:     	mov	x22, #0x0               ; =0
100a45010:     	ldr	q0, [x26, #0x60]
100a45014:     	stur	q0, [x29, #-0xa0]
100a45018:     	ldr	x8, [x26, #0x70]
100a4501c:     	stur	x8, [x29, #-0x90]
100a45020:     	stp	xzr, xzr, [x26, #0x68]
100a45024:     	str	xzr, [x26, #0x60]
100a45028:     	mov	w1, #0x66               ; =102
100a4502c:     	b	0x100a45230 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1920>
100a45030:     	mov	w19, #0x5b              ; =91
100a45034:     	ldur	x8, [x29, #-0x90]
100a45038:     	cbnz	x8, 0x100a44a18 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1108>
100a4503c:     	b	0x100a44b44 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1234>
100a45040:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a45044:     	add	x8, x8, #0xf78
100a45048:     	ldr	x2, [x8, #0x160]
100a4504c:     	mov	x0, x26
100a45050:     	ldr	x1, [sp, #0x80]
100a45054:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a45058:     	mov	x22, x0
100a4505c:     	cbz	x0, 0x100a45250 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1940>
100a45060:     	mov	w8, #0x67               ; =103
100a45064:     	str	w8, [x27, #0x28]
100a45068:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4506c:     	ldr	x2, [x8, #0x860]
100a45070:     	mov	x0, x26
100a45074:     	mov	x1, x22
100a45078:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a4507c:     	mov	x19, x0
100a45080:     	ldr	x8, [x22]
100a45084:     	subs	x8, x8, #0x1
100a45088:     	str	x8, [x22]
100a4508c:     	b.ne	0x100a450a0 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1790>
100a45090:     	ldr	x8, [x22, #0x8]
100a45094:     	ldr	x8, [x8, #0x30]
100a45098:     	mov	x0, x22
100a4509c:     	blr	x8
100a450a0:     	cbz	x19, 0x100a44d00 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x13f0>
100a450a4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a450a8:     	ldr	x1, [x1, #0x230]
100a450ac:     	mov	x0, x19
100a450b0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a450b4:     	mov	x22, x0
100a450b8:     	ldr	x8, [x19]
100a450bc:     	subs	x8, x8, #0x1
100a450c0:     	str	x8, [x19]
100a450c4:     	b.ne	0x100a450d8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x17c8>
100a450c8:     	ldr	x8, [x19, #0x8]
100a450cc:     	ldr	x8, [x8, #0x30]
100a450d0:     	mov	x0, x19
100a450d4:     	blr	x8
100a450d8:     	cmn	w22, #0x1
100a450dc:     	b.eq	0x100a44d00 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x13f0>
100a450e0:     	cmp	w22, #0x0
100a450e4:     	csel	x0, x28, x24, eq
100a450e8:     	bl	0x100a3ace4 <_CHECK_IF_TRUE>
100a450ec:     	cbz	w0, 0x100a451ec <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x18dc>
100a450f0:     	cmn	w0, #0x1
100a450f4:     	b.eq	0x100a44d00 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x13f0>
100a450f8:     	mov	x0, x26
100a450fc:     	mov	x1, x21
100a45100:     	bl	0x10256fa2c <_BUILTIN_LEN>
100a45104:     	cbz	x0, 0x100a452ac <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x199c>
100a45108:     	mov	x19, x0
100a4510c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a45110:     	ldr	x2, [x8, #0x720]
100a45114:     	mov	x0, x26
100a45118:     	ldr	x1, [sp, #0x80]
100a4511c:     	bl	0x100a3fe54 <_LOOKUP_SUBSCRIPT>
100a45120:     	cbz	x0, 0x100a45260 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1950>
100a45124:     	mov	x24, x0
100a45128:     	mov	x0, x26
100a4512c:     	mov	x1, x24
100a45130:     	bl	0x10256fa2c <_BUILTIN_LEN>
100a45134:     	mov	x22, x0
100a45138:     	ldr	x8, [x24]
100a4513c:     	subs	x8, x8, #0x1
100a45140:     	str	x8, [x24]
100a45144:     	b.ne	0x100a45158 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1848>
100a45148:     	ldr	x8, [x24, #0x8]
100a4514c:     	ldr	x8, [x8, #0x30]
100a45150:     	mov	x0, x24
100a45154:     	blr	x8
100a45158:     	cbz	x22, 0x100a45260 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1950>
100a4515c:     	mov	x0, x19
100a45160:     	mov	x1, x22
100a45164:     	bl	0x102431db8 <_RICH_COMPARE_EQ_CBOOL_LONG_LONG>
100a45168:     	mov	x24, x0
100a4516c:     	ldr	x8, [x19]
100a45170:     	subs	x8, x8, #0x1
100a45174:     	str	x8, [x19]
100a45178:     	b.eq	0x100a452e8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x19d8>
100a4517c:     	ldr	x8, [x22]
100a45180:     	subs	x8, x8, #0x1
100a45184:     	str	x8, [x22]
100a45188:     	b.eq	0x100a45308 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x19f8>
100a4518c:     	tbz	w24, #0x0, 0x100a4531c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1a0c>
100a45190:     	ldr	x2, [x20, #0x7a8]
100a45194:     	mov	x0, x26
100a45198:     	mov	x1, x25
100a4519c:     	bl	0x10256bf8c <_DICT_GET_ITEM_WITH_ERROR>
100a451a0:     	cbnz	x0, 0x100a45384 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1a74>
100a451a4:     	ldr	q0, [x26, #0x60]
100a451a8:     	stur	q0, [x29, #-0xa0]
100a451ac:     	ldr	x8, [x26, #0x70]
100a451b0:     	stur	x8, [x29, #-0x90]
100a451b4:     	stp	xzr, xzr, [x26, #0x68]
100a451b8:     	str	xzr, [x26, #0x60]
100a451bc:     	stur	x8, [x29, #-0xb0]
100a451c0:     	ldur	q0, [x29, #-0xa0]
100a451c4:     	stur	q0, [x29, #-0xc0]
100a451c8:     	mov	x28, #0x0               ; =0
100a451cc:     	mov	x24, #0x0               ; =0
100a451d0:     	mov	x22, #0x0               ; =0
100a451d4:     	ldur	q0, [x29, #-0xc0]
100a451d8:     	stur	q0, [x29, #-0xa0]
100a451dc:     	ldur	x8, [x29, #-0xb0]
100a451e0:     	stur	x8, [x29, #-0x90]
100a451e4:     	mov	w1, #0x6b               ; =107
100a451e8:     	b	0x100a45230 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1920>
100a451ec:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a451f0:     	ldr	x2, [x8, #0x868]
100a451f4:     	mov	w8, #0x68               ; =104
100a451f8:     	str	w8, [x27, #0x28]
100a451fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a45200:     	ldr	x8, [x8, #0x1e8]
100a45204:     	ldr	x1, [x8]
100a45208:     	mov	x0, x26
100a4520c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a45210:     	stur	x0, [x29, #-0xa0]
100a45214:     	sub	x1, x29, #0xa0
100a45218:     	mov	x0, x26
100a4521c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100a45220:     	mov	w1, #0x68               ; =104
100a45224:     	mov	x28, #0x0               ; =0
100a45228:     	mov	x24, #0x0               ; =0
100a4522c:     	mov	x22, #0x0               ; =0
100a45230:     	ldr	x9, [sp, #0x80]
100a45234:     	b	0x100a44d78 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1468>
100a45238:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4523c:     	ldr	x2, [x8, #0x828]
100a45240:     	sub	x1, x29, #0xa0
100a45244:     	mov	x0, x26
100a45248:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a4524c:     	b	0x100a44920 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1010>
100a45250:     	mov	x28, #0x0               ; =0
100a45254:     	mov	x24, #0x0               ; =0
100a45258:     	b	0x100a44d0c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x13fc>
100a4525c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100a45260:     	ldr	q0, [x26, #0x60]
100a45264:     	stur	q0, [x29, #-0xa0]
100a45268:     	ldr	x8, [x26, #0x70]
100a4526c:     	stur	x8, [x29, #-0x90]
100a45270:     	stp	xzr, xzr, [x26, #0x68]
100a45274:     	str	xzr, [x26, #0x60]
100a45278:     	ldr	x8, [x19]
100a4527c:     	subs	x8, x8, #0x1
100a45280:     	str	x8, [x19]
100a45284:     	b.ne	0x100a45298 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1988>
100a45288:     	ldr	x8, [x19, #0x8]
100a4528c:     	ldr	x8, [x8, #0x30]
100a45290:     	mov	x0, x19
100a45294:     	blr	x8
100a45298:     	mov	x28, #0x0               ; =0
100a4529c:     	mov	x24, #0x0               ; =0
100a452a0:     	mov	x22, #0x0               ; =0
100a452a4:     	mov	w1, #0x69               ; =105
100a452a8:     	b	0x100a45230 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1920>
100a452ac:     	mov	x28, #0x0               ; =0
100a452b0:     	mov	x24, #0x0               ; =0
100a452b4:     	mov	x22, #0x0               ; =0
100a452b8:     	ldr	q0, [x26, #0x60]
100a452bc:     	stur	q0, [x29, #-0xa0]
100a452c0:     	ldr	x8, [x26, #0x70]
100a452c4:     	stur	x8, [x29, #-0x90]
100a452c8:     	stp	xzr, xzr, [x26, #0x68]
100a452cc:     	str	xzr, [x26, #0x60]
100a452d0:     	mov	w1, #0x69               ; =105
100a452d4:     	b	0x100a45230 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1920>
100a452d8:     	mov	w19, #0x64              ; =100
100a452dc:     	ldur	x8, [x29, #-0x90]
100a452e0:     	cbnz	x8, 0x100a44e68 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1558>
100a452e4:     	b	0x100a44fac <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x169c>
100a452e8:     	ldr	x8, [x19, #0x8]
100a452ec:     	ldr	x8, [x8, #0x30]
100a452f0:     	mov	x0, x19
100a452f4:     	blr	x8
100a452f8:     	ldr	x8, [x22]
100a452fc:     	subs	x8, x8, #0x1
100a45300:     	str	x8, [x22]
100a45304:     	b.ne	0x100a4518c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x187c>
100a45308:     	ldr	x8, [x22, #0x8]
100a4530c:     	ldr	x8, [x8, #0x30]
100a45310:     	mov	x0, x22
100a45314:     	blr	x8
100a45318:     	tbnz	w24, #0x0, 0x100a45190 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1880>
100a4531c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a45320:     	ldr	x2, [x8, #0x870]
100a45324:     	mov	w8, #0x6a               ; =106
100a45328:     	str	w8, [x27, #0x28]
100a4532c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a45330:     	ldr	x8, [x8, #0x1e8]
100a45334:     	ldr	x1, [x8]
100a45338:     	mov	x0, x26
100a4533c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a45340:     	stur	x0, [x29, #-0xa0]
100a45344:     	sub	x1, x29, #0xa0
100a45348:     	mov	x0, x26
100a4534c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100a45350:     	mov	w1, #0x6a               ; =106
100a45354:     	b	0x100a45224 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1914>
100a45358:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4535c:     	ldr	x2, [x8, #0x7e8]
100a45360:     	sub	x1, x29, #0xa0
100a45364:     	mov	x0, x26
100a45368:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a4536c:     	mov	x28, #0x0               ; =0
100a45370:     	mov	x24, #0x0               ; =0
100a45374:     	mov	x22, #0x0               ; =0
100a45378:     	mov	x21, #0x0               ; =0
100a4537c:     	mov	w1, #0x66               ; =102
100a45380:     	b	0x100a45230 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1920>
100a45384:     	mov	x19, x0
100a45388:     	bl	0x1024b0700 <_MAKE_ITERATOR>
100a4538c:     	mov	x23, x0
100a45390:     	ldr	x8, [x19]
100a45394:     	subs	x8, x8, #0x1
100a45398:     	str	x8, [x19]
100a4539c:     	b.ne	0x100a453b0 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1aa0>
100a453a0:     	ldr	x8, [x19, #0x8]
100a453a4:     	ldr	x8, [x8, #0x30]
100a453a8:     	mov	x0, x19
100a453ac:     	blr	x8
100a453b0:     	cbz	x23, 0x100a451a4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1894>
100a453b4:     	mov	x0, x26
100a453b8:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a453bc:     	mov	x22, x0
100a453c0:     	mov	x19, #0x0               ; =0
100a453c4:     	ldr	x8, [x23, #0x8]
100a453c8:     	ldr	x8, [x8, #0xe0]
100a453cc:     	cbz	x8, 0x100a4559c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1c8c>
100a453d0:     	mov	x0, x23
100a453d4:     	blr	x8
100a453d8:     	cbz	x0, 0x100a455ac <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1c9c>
100a453dc:     	mov	x28, x0
100a453e0:     	cbz	x19, 0x100a45434 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1b24>
100a453e4:     	ldr	x8, [x19]
100a453e8:     	subs	x8, x8, #0x1
100a453ec:     	str	x8, [x19]
100a453f0:     	b.ne	0x100a45404 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1af4>
100a453f4:     	ldr	x8, [x19, #0x8]
100a453f8:     	ldr	x8, [x8, #0x30]
100a453fc:     	mov	x0, x19
100a45400:     	blr	x8
100a45404:     	ldr	x8, [x28]
100a45408:     	add	x8, x8, #0x1
100a4540c:     	str	x8, [x28]
100a45410:     	ldr	x8, [x19]
100a45414:     	subs	x8, x8, #0x1
100a45418:     	str	x8, [x19]
100a4541c:     	b.ne	0x100a45440 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1b30>
100a45420:     	ldr	x8, [x19, #0x8]
100a45424:     	ldr	x8, [x8, #0x30]
100a45428:     	mov	x0, x19
100a4542c:     	blr	x8
100a45430:     	b	0x100a45440 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1b30>
100a45434:     	ldr	x8, [x28]
100a45438:     	add	x8, x8, #0x1
100a4543c:     	str	x8, [x28]
100a45440:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a45444:     	ldr	x2, [x8, #0x778]
100a45448:     	mov	x0, x26
100a4544c:     	mov	x1, x28
100a45450:     	bl	0x100a3fe54 <_LOOKUP_SUBSCRIPT>
100a45454:     	cbz	x0, 0x100a454a4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1b94>
100a45458:     	mov	x19, x0
100a4545c:     	mov	x0, x22
100a45460:     	mov	x1, x19
100a45464:     	mov	x2, x28
100a45468:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a4546c:     	mov	x24, x0
100a45470:     	ldr	x8, [x19]
100a45474:     	subs	x8, x8, #0x1
100a45478:     	str	x8, [x19]
100a4547c:     	b.ne	0x100a45490 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1b80>
100a45480:     	ldr	x8, [x19, #0x8]
100a45484:     	ldr	x8, [x8, #0x30]
100a45488:     	mov	x0, x19
100a4548c:     	blr	x8
100a45490:     	cbnz	w24, 0x100a454a4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1b94>
100a45494:     	mov	x0, x26
100a45498:     	bl	0x100a40320 <_CONSIDER_THREADING>
100a4549c:     	mov	x19, x28
100a454a0:     	tbnz	w0, #0x0, 0x100a453c4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1ab4>
100a454a4:     	mov	x8, x26
100a454a8:     	ldr	x9, [x8, #0x60]!
100a454ac:     	stur	x9, [x29, #-0xa0]
100a454b0:     	mov	x19, x28
100a454b4:     	ldp	x9, x10, [x26, #0x68]
100a454b8:     	stp	xzr, xzr, [x8, #0x8]
100a454bc:     	str	xzr, [x8]
100a454c0:     	stur	x10, [x29, #-0x70]
100a454c4:     	stp	x9, xzr, [x29, #-0x98]
100a454c8:     	ldur	q0, [x29, #-0xa0]
100a454cc:     	stur	q0, [x29, #-0x80]
100a454d0:     	stp	xzr, xzr, [x29, #-0xa0]
100a454d4:     	ldr	x8, [x23]
100a454d8:     	subs	x8, x8, #0x1
100a454dc:     	str	x8, [x23]
100a454e0:     	b.eq	0x100a45554 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1c44>
100a454e4:     	ldr	x8, [x22]
100a454e8:     	subs	x8, x8, #0x1
100a454ec:     	str	x8, [x22]
100a454f0:     	b.eq	0x100a45574 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1c64>
100a454f4:     	cbz	x19, 0x100a45588 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1c78>
100a454f8:     	ldr	x8, [x19]
100a454fc:     	subs	x8, x8, #0x1
100a45500:     	str	x8, [x19]
100a45504:     	b.ne	0x100a45518 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1c08>
100a45508:     	ldr	x8, [x19, #0x8]
100a4550c:     	ldr	x8, [x8, #0x30]
100a45510:     	mov	x0, x19
100a45514:     	blr	x8
100a45518:     	ldur	q0, [x29, #-0x80]
100a4551c:     	stur	q0, [x29, #-0xc0]
100a45520:     	ldur	x8, [x29, #-0x70]
100a45524:     	stur	x8, [x29, #-0xb0]
100a45528:     	stp	xzr, xzr, [x29, #-0x98]
100a4552c:     	stur	xzr, [x29, #-0xa0]
100a45530:     	ldr	x8, [x19]
100a45534:     	subs	x8, x8, #0x1
100a45538:     	str	x8, [x19]
100a4553c:     	b.ne	0x100a451c8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x18b8>
100a45540:     	ldr	x8, [x19, #0x8]
100a45544:     	ldr	x8, [x8, #0x30]
100a45548:     	mov	x0, x19
100a4554c:     	blr	x8
100a45550:     	b	0x100a451c8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x18b8>
100a45554:     	ldr	x8, [x23, #0x8]
100a45558:     	ldr	x8, [x8, #0x30]
100a4555c:     	mov	x0, x23
100a45560:     	blr	x8
100a45564:     	ldr	x8, [x22]
100a45568:     	subs	x8, x8, #0x1
100a4556c:     	str	x8, [x22]
100a45570:     	b.ne	0x100a454f4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1be4>
100a45574:     	ldr	x8, [x22, #0x8]
100a45578:     	ldr	x8, [x8, #0x30]
100a4557c:     	mov	x0, x22
100a45580:     	blr	x8
100a45584:     	cbnz	x19, 0x100a454f8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1be8>
100a45588:     	ldur	q0, [x29, #-0x80]
100a4558c:     	stur	q0, [x29, #-0xc0]
100a45590:     	ldur	x8, [x29, #-0x70]
100a45594:     	stur	x8, [x29, #-0xb0]
100a45598:     	b	0x100a451c8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x18b8>
100a4559c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100a455a0:     	add	x0, x0, #0x9c7
100a455a4:     	mov	x1, x23
100a455a8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100a455ac:     	mov	x0, x26
100a455b0:     	bl	0x100a400bc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a455b4:     	tbz	w0, #0x0, 0x100a455ec <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1cdc>
100a455b8:     	ldr	x8, [x22]
100a455bc:     	add	x8, x8, #0x1
100a455c0:     	str	x8, [x22]
100a455c4:     	ldr	x8, [x23]
100a455c8:     	subs	x8, x8, #0x1
100a455cc:     	str	x8, [x23]
100a455d0:     	b.eq	0x100a455fc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1cec>
100a455d4:     	ldr	x8, [x22]
100a455d8:     	subs	x8, x8, #0x1
100a455dc:     	str	x8, [x22]
100a455e0:     	b.eq	0x100a4561c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1d0c>
100a455e4:     	cbnz	x19, 0x100a45630 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1d20>
100a455e8:     	b	0x100a45670 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1d60>
100a455ec:     	mov	x8, x26
100a455f0:     	ldr	x9, [x8, #0x60]!
100a455f4:     	stur	x9, [x29, #-0xa0]
100a455f8:     	b	0x100a454b4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1ba4>
100a455fc:     	ldr	x8, [x23, #0x8]
100a45600:     	ldr	x8, [x8, #0x30]
100a45604:     	mov	x0, x23
100a45608:     	blr	x8
100a4560c:     	ldr	x8, [x22]
100a45610:     	subs	x8, x8, #0x1
100a45614:     	str	x8, [x22]
100a45618:     	b.ne	0x100a455e4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1cd4>
100a4561c:     	ldr	x8, [x22, #0x8]
100a45620:     	ldr	x8, [x8, #0x30]
100a45624:     	mov	x0, x22
100a45628:     	blr	x8
100a4562c:     	cbz	x19, 0x100a45670 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1d60>
100a45630:     	ldr	x8, [x19]
100a45634:     	subs	x8, x8, #0x1
100a45638:     	str	x8, [x19]
100a4563c:     	b.ne	0x100a45654 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1d44>
100a45640:     	ldr	x8, [x19, #0x8]
100a45644:     	ldr	x8, [x8, #0x30]
100a45648:     	mov	x0, x19
100a4564c:     	blr	x8
100a45650:     	ldr	x8, [x19]
100a45654:     	subs	x8, x8, #0x1
100a45658:     	str	x8, [x19]
100a4565c:     	b.ne	0x100a45670 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1d60>
100a45660:     	ldr	x8, [x19, #0x8]
100a45664:     	ldr	x8, [x8, #0x30]
100a45668:     	mov	x0, x19
100a4566c:     	blr	x8
100a45670:     	mov	x0, x26
100a45674:     	mov	x1, x22
100a45678:     	mov	x2, #0x0                ; =0
100a4567c:     	bl	0x10240eedc <_TO_DICT>
100a45680:     	mov	x24, x0
100a45684:     	cbnz	x0, 0x100a456ac <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1d9c>
100a45688:     	mov	x28, #0x0               ; =0
100a4568c:     	ldr	q0, [x26, #0x60]
100a45690:     	stur	q0, [x29, #-0xa0]
100a45694:     	ldr	x8, [x26, #0x70]
100a45698:     	stur	x8, [x29, #-0x90]
100a4569c:     	stp	xzr, xzr, [x26, #0x68]
100a456a0:     	str	xzr, [x26, #0x60]
100a456a4:     	mov	w1, #0x6c               ; =108
100a456a8:     	b	0x100a45230 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1920>
100a456ac:     	mov	x0, x21
100a456b0:     	bl	0x1024b0700 <_MAKE_ITERATOR>
100a456b4:     	str	x0, [sp, #0x70]
100a456b8:     	mov	x28, #0x0               ; =0
100a456bc:     	cbz	x0, 0x100a459d8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x20c8>
100a456c0:     	ldr	x8, [sp, #0x70]
100a456c4:     	ldr	x8, [x8, #0x8]
100a456c8:     	ldr	x8, [x8, #0xe0]
100a456cc:     	cbz	x8, 0x100a45aa4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2194>
100a456d0:     	ldr	x0, [sp, #0x70]
100a456d4:     	blr	x8
100a456d8:     	str	x0, [sp, #0x78]
100a456dc:     	cbz	x0, 0x100a45ab4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x21a4>
100a456e0:     	cbz	x28, 0x100a45738 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1e28>
100a456e4:     	ldr	x8, [x28]
100a456e8:     	subs	x8, x8, #0x1
100a456ec:     	str	x8, [x28]
100a456f0:     	b.ne	0x100a45704 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1df4>
100a456f4:     	ldr	x8, [x28, #0x8]
100a456f8:     	ldr	x8, [x8, #0x30]
100a456fc:     	mov	x0, x28
100a45700:     	blr	x8
100a45704:     	ldr	x9, [sp, #0x78]
100a45708:     	ldr	x8, [x9]
100a4570c:     	add	x8, x8, #0x1
100a45710:     	str	x8, [x9]
100a45714:     	ldr	x8, [x28]
100a45718:     	subs	x8, x8, #0x1
100a4571c:     	str	x8, [x28]
100a45720:     	b.ne	0x100a45748 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1e38>
100a45724:     	ldr	x8, [x28, #0x8]
100a45728:     	ldr	x8, [x8, #0x30]
100a4572c:     	mov	x0, x28
100a45730:     	blr	x8
100a45734:     	b	0x100a45748 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1e38>
100a45738:     	ldr	x9, [sp, #0x78]
100a4573c:     	ldr	x8, [x9]
100a45740:     	add	x8, x8, #0x1
100a45744:     	str	x8, [x9]
100a45748:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4574c:     	add	x8, x8, #0xf78
100a45750:     	ldr	x2, [x8, #0x160]
100a45754:     	mov	x0, x26
100a45758:     	mov	x1, x22
100a4575c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a45760:     	cbz	x0, 0x100a459f8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x20e8>
100a45764:     	mov	x28, x0
100a45768:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4576c:     	ldr	x2, [x8, #0x778]
100a45770:     	mov	x0, x26
100a45774:     	ldr	x1, [sp, #0x78]
100a45778:     	bl	0x100a3fe54 <_LOOKUP_SUBSCRIPT>
100a4577c:     	cbz	x0, 0x100a45a68 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2158>
100a45780:     	mov	x19, x0
100a45784:     	mov	x0, x26
100a45788:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a4578c:     	mov	w8, #0x6e               ; =110
100a45790:     	str	w8, [x27, #0x28]
100a45794:     	stp	x19, x0, [x29, #-0x80]
100a45798:     	str	x0, [sp, #0x68]
100a4579c:     	sub	x2, x29, #0x80
100a457a0:     	mov	x0, x26
100a457a4:     	mov	x1, x28
100a457a8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a457ac:     	mov	x23, x0
100a457b0:     	ldr	x8, [x28]
100a457b4:     	subs	x8, x8, #0x1
100a457b8:     	str	x8, [x28]
100a457bc:     	b.eq	0x100a457ec <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1edc>
100a457c0:     	ldr	x8, [x19]
100a457c4:     	subs	x8, x8, #0x1
100a457c8:     	str	x8, [x19]
100a457cc:     	b.eq	0x100a4580c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1efc>
100a457d0:     	ldr	x9, [sp, #0x68]
100a457d4:     	ldr	x8, [x9]
100a457d8:     	subs	x8, x8, #0x1
100a457dc:     	str	x8, [x9]
100a457e0:     	b.eq	0x100a45830 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1f20>
100a457e4:     	cbnz	x23, 0x100a45844 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1f34>
100a457e8:     	b	0x100a459f8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x20e8>
100a457ec:     	ldr	x8, [x28, #0x8]
100a457f0:     	ldr	x8, [x8, #0x30]
100a457f4:     	mov	x0, x28
100a457f8:     	blr	x8
100a457fc:     	ldr	x8, [x19]
100a45800:     	subs	x8, x8, #0x1
100a45804:     	str	x8, [x19]
100a45808:     	b.ne	0x100a457d0 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1ec0>
100a4580c:     	ldr	x8, [x19, #0x8]
100a45810:     	ldr	x8, [x8, #0x30]
100a45814:     	mov	x0, x19
100a45818:     	blr	x8
100a4581c:     	ldr	x9, [sp, #0x68]
100a45820:     	ldr	x8, [x9]
100a45824:     	subs	x8, x8, #0x1
100a45828:     	str	x8, [x9]
100a4582c:     	b.ne	0x100a457e4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1ed4>
100a45830:     	ldr	x0, [sp, #0x68]
100a45834:     	ldr	x8, [x0, #0x8]
100a45838:     	ldr	x8, [x8, #0x30]
100a4583c:     	blr	x8
100a45840:     	cbz	x23, 0x100a459f8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x20e8>
100a45844:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a45848:     	add	x8, x8, #0xf78
100a4584c:     	ldr	x2, [x8, #0x160]
100a45850:     	mov	x0, x26
100a45854:     	mov	x1, x23
100a45858:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4585c:     	mov	x28, x0
100a45860:     	ldr	x8, [x23]
100a45864:     	subs	x8, x8, #0x1
100a45868:     	str	x8, [x23]
100a4586c:     	b.ne	0x100a45880 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1f70>
100a45870:     	ldr	x8, [x23, #0x8]
100a45874:     	ldr	x8, [x8, #0x30]
100a45878:     	mov	x0, x23
100a4587c:     	blr	x8
100a45880:     	cbz	x28, 0x100a459f8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x20e8>
100a45884:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a45888:     	ldr	x23, [x8, #0x788]
100a4588c:     	mov	x0, x26
100a45890:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a45894:     	mov	x19, x0
100a45898:     	mov	w8, #0x6e               ; =110
100a4589c:     	str	w8, [x27, #0x28]
100a458a0:     	stp	x23, x0, [x29, #-0x80]
100a458a4:     	sub	x2, x29, #0x80
100a458a8:     	mov	x0, x26
100a458ac:     	mov	x1, x28
100a458b0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a458b4:     	mov	x23, x0
100a458b8:     	ldr	x8, [x28]
100a458bc:     	subs	x8, x8, #0x1
100a458c0:     	str	x8, [x28]
100a458c4:     	b.eq	0x100a458e0 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1fd0>
100a458c8:     	ldr	x8, [x19]
100a458cc:     	subs	x8, x8, #0x1
100a458d0:     	str	x8, [x19]
100a458d4:     	b.eq	0x100a45900 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1ff0>
100a458d8:     	cbnz	x23, 0x100a45914 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2004>
100a458dc:     	b	0x100a459f8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x20e8>
100a458e0:     	ldr	x8, [x28, #0x8]
100a458e4:     	ldr	x8, [x8, #0x30]
100a458e8:     	mov	x0, x28
100a458ec:     	blr	x8
100a458f0:     	ldr	x8, [x19]
100a458f4:     	subs	x8, x8, #0x1
100a458f8:     	str	x8, [x19]
100a458fc:     	b.ne	0x100a458d8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1fc8>
100a45900:     	ldr	x8, [x19, #0x8]
100a45904:     	ldr	x8, [x8, #0x30]
100a45908:     	mov	x0, x19
100a4590c:     	blr	x8
100a45910:     	cbz	x23, 0x100a459f8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x20e8>
100a45914:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a45918:     	ldr	x2, [x8, #0x788]
100a4591c:     	mov	x0, x26
100a45920:     	ldr	x1, [sp, #0x78]
100a45924:     	mov	x3, x23
100a45928:     	bl	0x100a46100 <_SET_SUBSCRIPT>
100a4592c:     	mov	x19, x0
100a45930:     	ldr	x8, [x23]
100a45934:     	subs	x8, x8, #0x1
100a45938:     	str	x8, [x23]
100a4593c:     	b.ne	0x100a45950 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2040>
100a45940:     	ldr	x8, [x23, #0x8]
100a45944:     	ldr	x8, [x8, #0x30]
100a45948:     	mov	x0, x23
100a4594c:     	blr	x8
100a45950:     	tbz	w19, #0x0, 0x100a459f8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x20e8>
100a45954:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a45958:     	ldr	x2, [x8, #0x778]
100a4595c:     	mov	x0, x26
100a45960:     	ldr	x1, [sp, #0x78]
100a45964:     	bl	0x100a3fe54 <_LOOKUP_SUBSCRIPT>
100a45968:     	cbz	x0, 0x100a45a18 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2108>
100a4596c:     	mov	x19, x0
100a45970:     	mov	x0, x24
100a45974:     	mov	x1, x19
100a45978:     	ldr	x2, [sp, #0x78]
100a4597c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a45980:     	mov	x28, x0
100a45984:     	ldr	x8, [x19]
100a45988:     	subs	x8, x8, #0x1
100a4598c:     	str	x8, [x19]
100a45990:     	b.ne	0x100a459a4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2094>
100a45994:     	ldr	x8, [x19, #0x8]
100a45998:     	ldr	x8, [x8, #0x30]
100a4599c:     	mov	x0, x19
100a459a0:     	blr	x8
100a459a4:     	cbnz	w28, 0x100a45a18 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2108>
100a459a8:     	mov	x0, x26
100a459ac:     	bl	0x100a40320 <_CONSIDER_THREADING>
100a459b0:     	ldr	x28, [sp, #0x78]
100a459b4:     	tbnz	w0, #0x0, 0x100a456c0 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1db0>
100a459b8:     	ldr	q0, [x26, #0x60]
100a459bc:     	stur	q0, [x29, #-0xa0]
100a459c0:     	ldr	x8, [x26, #0x70]
100a459c4:     	stur	x8, [x29, #-0x90]
100a459c8:     	stp	xzr, xzr, [x26, #0x68]
100a459cc:     	str	xzr, [x26, #0x60]
100a459d0:     	mov	w19, #0x6d              ; =109
100a459d4:     	b	0x100a45a34 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2124>
100a459d8:     	ldr	q0, [x26, #0x60]
100a459dc:     	stur	q0, [x29, #-0xa0]
100a459e0:     	ldr	x8, [x26, #0x70]
100a459e4:     	stur	x8, [x29, #-0x90]
100a459e8:     	stp	xzr, xzr, [x26, #0x68]
100a459ec:     	str	xzr, [x26, #0x60]
100a459f0:     	mov	w1, #0x6d               ; =109
100a459f4:     	b	0x100a45230 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1920>
100a459f8:     	ldr	q0, [x26, #0x60]
100a459fc:     	stur	q0, [x29, #-0xa0]
100a45a00:     	ldr	x8, [x26, #0x70]
100a45a04:     	stur	x8, [x29, #-0x90]
100a45a08:     	stp	xzr, xzr, [x26, #0x68]
100a45a0c:     	str	xzr, [x26, #0x60]
100a45a10:     	mov	w19, #0x6e              ; =110
100a45a14:     	b	0x100a45a34 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2124>
100a45a18:     	ldr	q0, [x26, #0x60]
100a45a1c:     	stur	q0, [x29, #-0xa0]
100a45a20:     	ldr	x8, [x26, #0x70]
100a45a24:     	stur	x8, [x29, #-0x90]
100a45a28:     	stp	xzr, xzr, [x26, #0x68]
100a45a2c:     	str	xzr, [x26, #0x60]
100a45a30:     	mov	w19, #0x6f              ; =111
100a45a34:     	ldur	q0, [x29, #-0xa0]
100a45a38:     	stur	q0, [x29, #-0x80]
100a45a3c:     	ldur	x8, [x29, #-0x90]
100a45a40:     	stur	x8, [x29, #-0x70]
100a45a44:     	stp	xzr, xzr, [x29, #-0x98]
100a45a48:     	stur	xzr, [x29, #-0xa0]
100a45a4c:     	ldr	x9, [sp, #0x78]
100a45a50:     	ldr	x8, [x9]
100a45a54:     	subs	x8, x8, #0x1
100a45a58:     	str	x8, [x9]
100a45a5c:     	b.eq	0x100a45c08 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x22f8>
100a45a60:     	ldr	x28, [sp, #0x78]
100a45a64:     	b	0x100a45c1c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x230c>
100a45a68:     	ldr	q0, [x26, #0x60]
100a45a6c:     	stur	q0, [x29, #-0xa0]
100a45a70:     	ldr	x8, [x26, #0x70]
100a45a74:     	stur	x8, [x29, #-0x90]
100a45a78:     	stp	xzr, xzr, [x26, #0x68]
100a45a7c:     	str	xzr, [x26, #0x60]
100a45a80:     	ldr	x8, [x28]
100a45a84:     	subs	x8, x8, #0x1
100a45a88:     	str	x8, [x28]
100a45a8c:     	b.ne	0x100a45a10 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2100>
100a45a90:     	ldr	x8, [x28, #0x8]
100a45a94:     	ldr	x8, [x8, #0x30]
100a45a98:     	mov	x0, x28
100a45a9c:     	blr	x8
100a45aa0:     	b	0x100a45a10 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2100>
100a45aa4:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100a45aa8:     	add	x0, x0, #0x9c7
100a45aac:     	ldr	x1, [sp, #0x70]
100a45ab0:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100a45ab4:     	mov	x0, x26
100a45ab8:     	bl	0x100a400bc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a45abc:     	tbz	w0, #0x0, 0x100a45bc4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x22b4>
100a45ac0:     	cbz	x28, 0x100a45ae4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x21d4>
100a45ac4:     	ldr	x8, [x28]
100a45ac8:     	subs	x8, x8, #0x1
100a45acc:     	str	x8, [x28]
100a45ad0:     	b.ne	0x100a45ae4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x21d4>
100a45ad4:     	ldr	x8, [x28, #0x8]
100a45ad8:     	ldr	x8, [x8, #0x30]
100a45adc:     	mov	x0, x28
100a45ae0:     	blr	x8
100a45ae4:     	ldr	x9, [sp, #0x70]
100a45ae8:     	ldr	x8, [x9]
100a45aec:     	subs	x8, x8, #0x1
100a45af0:     	str	x8, [x9]
100a45af4:     	b.ne	0x100a45b08 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x21f8>
100a45af8:     	ldr	x0, [sp, #0x70]
100a45afc:     	ldr	x8, [x0, #0x8]
100a45b00:     	ldr	x8, [x8, #0x30]
100a45b04:     	blr	x8
100a45b08:     	ldr	x23, [x20, #0x7a8]
100a45b0c:     	mov	x0, x26
100a45b10:     	mov	x1, x24
100a45b14:     	bl	0x10240df2c <_DICT_ITERVALUES>
100a45b18:     	mov	x19, x0
100a45b1c:     	mov	x0, x26
100a45b20:     	mov	x1, x19
100a45b24:     	bl	0x102412794 <_MAKE_LIST>
100a45b28:     	mov	x20, x0
100a45b2c:     	ldr	x8, [x19]
100a45b30:     	subs	x8, x8, #0x1
100a45b34:     	str	x8, [x19]
100a45b38:     	b.ne	0x100a45b4c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x223c>
100a45b3c:     	ldr	x8, [x19, #0x8]
100a45b40:     	ldr	x8, [x8, #0x30]
100a45b44:     	mov	x0, x19
100a45b48:     	blr	x8
100a45b4c:     	cbz	x20, 0x100a45ba4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2294>
100a45b50:     	mov	x0, x25
100a45b54:     	mov	x1, x23
100a45b58:     	mov	x2, x20
100a45b5c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a45b60:     	mov	x19, x0
100a45b64:     	ldr	x8, [x20]
100a45b68:     	subs	x8, x8, #0x1
100a45b6c:     	str	x8, [x20]
100a45b70:     	b.ne	0x100a45b84 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2274>
100a45b74:     	ldr	x8, [x20, #0x8]
100a45b78:     	ldr	x8, [x8, #0x30]
100a45b7c:     	mov	x0, x20
100a45b80:     	blr	x8
100a45b84:     	cbnz	w19, 0x100a45ba4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2294>
100a45b88:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a45b8c:     	ldr	x1, [x8, #0x888]
100a45b90:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a45b94:     	ldr	x2, [x2, #0x3a0]
100a45b98:     	mov	x0, x25
100a45b9c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a45ba0:     	cbz	w0, 0x100a45c5c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x234c>
100a45ba4:     	ldr	q0, [x26, #0x60]
100a45ba8:     	stur	q0, [x29, #-0xa0]
100a45bac:     	ldr	x8, [x26, #0x70]
100a45bb0:     	stur	x8, [x29, #-0x90]
100a45bb4:     	stp	xzr, xzr, [x26, #0x68]
100a45bb8:     	str	xzr, [x26, #0x60]
100a45bbc:     	mov	w1, #0x70               ; =112
100a45bc0:     	b	0x100a45230 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1920>
100a45bc4:     	ldr	q0, [x26, #0x60]
100a45bc8:     	stur	q0, [x29, #-0xa0]
100a45bcc:     	ldr	x8, [x26, #0x70]
100a45bd0:     	stp	xzr, xzr, [x26, #0x68]
100a45bd4:     	str	xzr, [x26, #0x60]
100a45bd8:     	stur	x8, [x29, #-0x70]
100a45bdc:     	ldur	q0, [x29, #-0xa0]
100a45be0:     	stur	q0, [x29, #-0x80]
100a45be4:     	stp	xzr, xzr, [x29, #-0x98]
100a45be8:     	stur	xzr, [x29, #-0xa0]
100a45bec:     	mov	w19, #0x6d              ; =109
100a45bf0:     	cbz	x28, 0x100a45c1c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x230c>
100a45bf4:     	str	x28, [sp, #0x78]
100a45bf8:     	ldr	x8, [x28]
100a45bfc:     	subs	x8, x8, #0x1
100a45c00:     	str	x8, [x28]
100a45c04:     	b.ne	0x100a45a60 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2150>
100a45c08:     	ldr	x28, [sp, #0x78]
100a45c0c:     	ldr	x8, [x28, #0x8]
100a45c10:     	ldr	x8, [x8, #0x30]
100a45c14:     	mov	x0, x28
100a45c18:     	blr	x8
100a45c1c:     	ldr	x9, [sp, #0x70]
100a45c20:     	ldr	x8, [x9]
100a45c24:     	subs	x8, x8, #0x1
100a45c28:     	str	x8, [x9]
100a45c2c:     	b.ne	0x100a45c40 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2330>
100a45c30:     	ldr	x0, [sp, #0x70]
100a45c34:     	ldr	x8, [x0, #0x8]
100a45c38:     	ldr	x8, [x8, #0x30]
100a45c3c:     	blr	x8
100a45c40:     	ldur	q0, [x29, #-0x80]
100a45c44:     	stur	q0, [x29, #-0xa0]
100a45c48:     	ldur	x8, [x29, #-0x70]
100a45c4c:     	stur	x8, [x29, #-0x90]
100a45c50:     	ldr	x9, [sp, #0x80]
100a45c54:     	mov	x1, x19
100a45c58:     	b	0x100a44d78 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1468>
100a45c5c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a45c60:     	ldr	x8, [x8, #0x890]
100a45c64:     	str	x8, [sp, #0x68]
100a45c68:     	mov	x0, x21
100a45c6c:     	bl	0x1024b0700 <_MAKE_ITERATOR>
100a45c70:     	cbz	x0, 0x100a45e20 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2510>
100a45c74:     	mov	x23, x0
100a45c78:     	mov	x0, #0x0                ; =0
100a45c7c:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
100a45c80:     	str	x0, [sp, #0x70]
100a45c84:     	mov	x19, #0x0               ; =0
100a45c88:     	ldr	x8, [x23, #0x8]
100a45c8c:     	ldr	x8, [x8, #0xe0]
100a45c90:     	cbz	x8, 0x100a45ea8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2598>
100a45c94:     	mov	x0, x23
100a45c98:     	blr	x8
100a45c9c:     	cbz	x0, 0x100a45eb8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x25a8>
100a45ca0:     	mov	x20, x0
100a45ca4:     	cbz	x19, 0x100a45cf8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x23e8>
100a45ca8:     	ldr	x8, [x19]
100a45cac:     	subs	x8, x8, #0x1
100a45cb0:     	str	x8, [x19]
100a45cb4:     	b.ne	0x100a45cc8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x23b8>
100a45cb8:     	ldr	x8, [x19, #0x8]
100a45cbc:     	ldr	x8, [x8, #0x30]
100a45cc0:     	mov	x0, x19
100a45cc4:     	blr	x8
100a45cc8:     	ldr	x8, [x20]
100a45ccc:     	add	x8, x8, #0x1
100a45cd0:     	str	x8, [x20]
100a45cd4:     	ldr	x8, [x19]
100a45cd8:     	subs	x8, x8, #0x1
100a45cdc:     	str	x8, [x19]
100a45ce0:     	b.ne	0x100a45d04 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x23f4>
100a45ce4:     	ldr	x8, [x19, #0x8]
100a45ce8:     	ldr	x8, [x8, #0x30]
100a45cec:     	mov	x0, x19
100a45cf0:     	blr	x8
100a45cf4:     	b	0x100a45d04 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x23f4>
100a45cf8:     	ldr	x8, [x20]
100a45cfc:     	add	x8, x8, #0x1
100a45d00:     	str	x8, [x20]
100a45d04:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a45d08:     	ldr	x2, [x8, #0x778]
100a45d0c:     	mov	x0, x26
100a45d10:     	mov	x1, x20
100a45d14:     	bl	0x100a3fe54 <_LOOKUP_SUBSCRIPT>
100a45d18:     	cbz	x0, 0x100a45d6c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x245c>
100a45d1c:     	mov	x19, x0
100a45d20:     	ldr	x0, [sp, #0x70]
100a45d24:     	mov	x1, x19
100a45d28:     	bl	0x102592d90 <dyld_stub_binder+0x102592d90>
100a45d2c:     	str	w0, [sp, #0x78]
100a45d30:     	ldr	x8, [x19]
100a45d34:     	subs	x8, x8, #0x1
100a45d38:     	str	x8, [x19]
100a45d3c:     	b.ne	0x100a45d50 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2440>
100a45d40:     	ldr	x8, [x19, #0x8]
100a45d44:     	ldr	x8, [x8, #0x30]
100a45d48:     	mov	x0, x19
100a45d4c:     	blr	x8
100a45d50:     	ldr	w8, [sp, #0x78]
100a45d54:     	cmn	w8, #0x1
100a45d58:     	b.eq	0x100a45d6c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x245c>
100a45d5c:     	mov	x0, x26
100a45d60:     	bl	0x100a40320 <_CONSIDER_THREADING>
100a45d64:     	mov	x19, x20
100a45d68:     	tbnz	w0, #0x0, 0x100a45c88 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2378>
100a45d6c:     	mov	x8, x26
100a45d70:     	ldr	x9, [x8, #0x60]!
100a45d74:     	stur	x9, [x29, #-0xa0]
100a45d78:     	mov	x19, x20
100a45d7c:     	ldp	x9, x10, [x26, #0x68]
100a45d80:     	stp	xzr, xzr, [x8, #0x8]
100a45d84:     	str	xzr, [x8]
100a45d88:     	stur	x10, [x29, #-0x70]
100a45d8c:     	stp	x9, xzr, [x29, #-0x98]
100a45d90:     	ldur	q0, [x29, #-0xa0]
100a45d94:     	stur	q0, [x29, #-0x80]
100a45d98:     	stp	xzr, xzr, [x29, #-0xa0]
100a45d9c:     	ldr	x8, [x23]
100a45da0:     	subs	x8, x8, #0x1
100a45da4:     	str	x8, [x23]
100a45da8:     	b.eq	0x100a45e48 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2538>
100a45dac:     	ldr	x9, [sp, #0x70]
100a45db0:     	ldr	x8, [x9]
100a45db4:     	subs	x8, x8, #0x1
100a45db8:     	str	x8, [x9]
100a45dbc:     	b.eq	0x100a45e6c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x255c>
100a45dc0:     	cbz	x19, 0x100a45e80 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2570>
100a45dc4:     	ldr	x8, [x19]
100a45dc8:     	subs	x8, x8, #0x1
100a45dcc:     	str	x8, [x19]
100a45dd0:     	b.ne	0x100a45de4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x24d4>
100a45dd4:     	ldr	x8, [x19, #0x8]
100a45dd8:     	ldr	x8, [x8, #0x30]
100a45ddc:     	mov	x0, x19
100a45de0:     	blr	x8
100a45de4:     	ldur	q0, [x29, #-0x80]
100a45de8:     	stur	q0, [x29, #-0xc0]
100a45dec:     	ldur	x8, [x29, #-0x70]
100a45df0:     	stur	x8, [x29, #-0xb0]
100a45df4:     	stp	xzr, xzr, [x29, #-0x98]
100a45df8:     	stur	xzr, [x29, #-0xa0]
100a45dfc:     	ldr	x8, [x19]
100a45e00:     	subs	x8, x8, #0x1
100a45e04:     	str	x8, [x19]
100a45e08:     	b.ne	0x100a45e90 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2580>
100a45e0c:     	ldr	x8, [x19, #0x8]
100a45e10:     	ldr	x8, [x8, #0x30]
100a45e14:     	mov	x0, x19
100a45e18:     	blr	x8
100a45e1c:     	b	0x100a45e90 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2580>
100a45e20:     	ldr	q0, [x26, #0x60]
100a45e24:     	stur	q0, [x29, #-0xa0]
100a45e28:     	ldr	x8, [x26, #0x70]
100a45e2c:     	stur	x8, [x29, #-0x90]
100a45e30:     	stp	xzr, xzr, [x26, #0x68]
100a45e34:     	str	xzr, [x26, #0x60]
100a45e38:     	stur	x8, [x29, #-0xb0]
100a45e3c:     	ldur	q0, [x29, #-0xa0]
100a45e40:     	stur	q0, [x29, #-0xc0]
100a45e44:     	b	0x100a45e90 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2580>
100a45e48:     	ldr	x8, [x23, #0x8]
100a45e4c:     	ldr	x8, [x8, #0x30]
100a45e50:     	mov	x0, x23
100a45e54:     	blr	x8
100a45e58:     	ldr	x9, [sp, #0x70]
100a45e5c:     	ldr	x8, [x9]
100a45e60:     	subs	x8, x8, #0x1
100a45e64:     	str	x8, [x9]
100a45e68:     	b.ne	0x100a45dc0 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x24b0>
100a45e6c:     	ldr	x0, [sp, #0x70]
100a45e70:     	ldr	x8, [x0, #0x8]
100a45e74:     	ldr	x8, [x8, #0x30]
100a45e78:     	blr	x8
100a45e7c:     	cbnz	x19, 0x100a45dc4 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x24b4>
100a45e80:     	ldur	q0, [x29, #-0x80]
100a45e84:     	stur	q0, [x29, #-0xc0]
100a45e88:     	ldur	x8, [x29, #-0x70]
100a45e8c:     	stur	x8, [x29, #-0xb0]
100a45e90:     	ldur	q0, [x29, #-0xc0]
100a45e94:     	stur	q0, [x29, #-0xa0]
100a45e98:     	ldur	x8, [x29, #-0xb0]
100a45e9c:     	stur	x8, [x29, #-0x90]
100a45ea0:     	mov	w1, #0x71               ; =113
100a45ea4:     	b	0x100a45230 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1920>
100a45ea8:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100a45eac:     	add	x0, x0, #0x9c7
100a45eb0:     	mov	x1, x23
100a45eb4:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100a45eb8:     	mov	x0, x26
100a45ebc:     	bl	0x100a400bc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a45ec0:     	tbz	w0, #0x0, 0x100a45f00 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x25f0>
100a45ec4:     	ldr	x9, [sp, #0x70]
100a45ec8:     	ldr	x8, [x9]
100a45ecc:     	add	x8, x8, #0x1
100a45ed0:     	str	x8, [x9]
100a45ed4:     	ldr	x8, [x23]
100a45ed8:     	subs	x8, x8, #0x1
100a45edc:     	str	x8, [x23]
100a45ee0:     	b.eq	0x100a45f10 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2600>
100a45ee4:     	ldr	x9, [sp, #0x70]
100a45ee8:     	ldr	x8, [x9]
100a45eec:     	subs	x8, x8, #0x1
100a45ef0:     	str	x8, [x9]
100a45ef4:     	b.eq	0x100a45f34 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2624>
100a45ef8:     	cbnz	x19, 0x100a45f48 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2638>
100a45efc:     	b	0x100a45f88 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2678>
100a45f00:     	mov	x8, x26
100a45f04:     	ldr	x9, [x8, #0x60]!
100a45f08:     	stur	x9, [x29, #-0xa0]
100a45f0c:     	b	0x100a45d7c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x246c>
100a45f10:     	ldr	x8, [x23, #0x8]
100a45f14:     	ldr	x8, [x8, #0x30]
100a45f18:     	mov	x0, x23
100a45f1c:     	blr	x8
100a45f20:     	ldr	x9, [sp, #0x70]
100a45f24:     	ldr	x8, [x9]
100a45f28:     	subs	x8, x8, #0x1
100a45f2c:     	str	x8, [x9]
100a45f30:     	b.ne	0x100a45ef8 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x25e8>
100a45f34:     	ldr	x0, [sp, #0x70]
100a45f38:     	ldr	x8, [x0, #0x8]
100a45f3c:     	ldr	x8, [x8, #0x30]
100a45f40:     	blr	x8
100a45f44:     	cbz	x19, 0x100a45f88 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2678>
100a45f48:     	ldr	x8, [x19]
100a45f4c:     	subs	x8, x8, #0x1
100a45f50:     	str	x8, [x19]
100a45f54:     	b.ne	0x100a45f6c <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x265c>
100a45f58:     	ldr	x8, [x19, #0x8]
100a45f5c:     	ldr	x8, [x8, #0x30]
100a45f60:     	mov	x0, x19
100a45f64:     	blr	x8
100a45f68:     	ldr	x8, [x19]
100a45f6c:     	subs	x8, x8, #0x1
100a45f70:     	str	x8, [x19]
100a45f74:     	b.ne	0x100a45f88 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2678>
100a45f78:     	ldr	x8, [x19, #0x8]
100a45f7c:     	ldr	x8, [x8, #0x30]
100a45f80:     	mov	x0, x19
100a45f84:     	blr	x8
100a45f88:     	mov	x0, x25
100a45f8c:     	ldp	x1, x20, [sp, #0x68]
100a45f90:     	mov	x2, x20
100a45f94:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a45f98:     	mov	x19, x0
100a45f9c:     	ldr	x8, [x20]
100a45fa0:     	subs	x8, x8, #0x1
100a45fa4:     	str	x8, [x20]
100a45fa8:     	b.ne	0x100a45fbc <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x26ac>
100a45fac:     	ldr	x0, [sp, #0x70]
100a45fb0:     	ldr	x8, [x0, #0x8]
100a45fb4:     	ldr	x8, [x8, #0x30]
100a45fb8:     	blr	x8
100a45fbc:     	cbz	w19, 0x100a44f64 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x1654>
100a45fc0:     	ldr	q0, [x26, #0x60]
100a45fc4:     	stur	q0, [x29, #-0xa0]
100a45fc8:     	ldr	x8, [x26, #0x70]
100a45fcc:     	stur	x8, [x29, #-0x90]
100a45fd0:     	stp	xzr, xzr, [x26, #0x68]
100a45fd4:     	str	xzr, [x26, #0x60]
100a45fd8:     	b	0x100a45ea0 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog+0x2590>

0000000100a46224 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles>:
100a46224:     	sub	sp, sp, #0x1e0
100a46228:     	stp	x28, x27, [sp, #0x180]
100a4622c:     	stp	x26, x25, [sp, #0x190]
100a46230:     	stp	x24, x23, [sp, #0x1a0]
100a46234:     	stp	x22, x21, [sp, #0x1b0]
100a46238:     	stp	x20, x19, [sp, #0x1c0]
100a4623c:     	stp	x29, x30, [sp, #0x1d0]
100a46240:     	add	x29, sp, #0x1d0
100a46244:     	mov	x19, x2
100a46248:     	mov	x21, x0
100a4624c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a46250:     	ldr	x8, [x8, #0x10]
100a46254:     	ldr	x8, [x8]
100a46258:     	stur	x8, [x29, #-0x60]
100a4625c:     	ldp	x27, x0, [x2]
100a46260:     	bl	0x102408a88 <_Nuitka_Cell_New1>
100a46264:     	mov	x22, x0
100a46268:     	ldr	x19, [x19, #0x10]
100a4626c:     	stp	xzr, xzr, [x29, #-0xa0]
100a46270:     	stur	xzr, [x29, #-0x90]
100a46274:     	adrp	x26, 0x1025d1000 <_global_constants+0x88>
100a46278:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4627c:     	ldr	x23, [x8, #0x690]
100a46280:     	cbz	x23, 0x100a462c0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x9c>
100a46284:     	ldr	x8, [x23]
100a46288:     	cmp	x8, #0x2
100a4628c:     	b.lt	0x100a4629c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x78>
100a46290:     	sub	x8, x8, #0x1
100a46294:     	str	x8, [x23]
100a46298:     	b	0x100a462c0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x9c>
100a4629c:     	ldr	x9, [x23, #0x10]
100a462a0:     	cbz	x9, 0x100a462e4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xc0>
100a462a4:     	subs	x8, x8, #0x1
100a462a8:     	str	x8, [x23]
100a462ac:     	b.ne	0x100a462c0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x9c>
100a462b0:     	ldr	x8, [x23, #0x8]
100a462b4:     	ldr	x8, [x8, #0x30]
100a462b8:     	mov	x0, x23
100a462bc:     	blr	x8
100a462c0:     	adrp	x20, 0x10260f000 <__MergedGlobals.122+0x600>
100a462c4:     	add	x20, x20, #0x610
100a462c8:     	ldr	x1, [x20]
100a462cc:     	ldr	x2, [x26, #0xc00]
100a462d0:     	mov	x0, x21
100a462d4:     	mov	w3, #0x60               ; =96
100a462d8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a462dc:     	mov	x23, x0
100a462e0:     	str	x0, [x20, #0x80]
100a462e4:     	ldr	x9, [x21, #0x38]
100a462e8:     	add	x10, x23, #0x58
100a462ec:     	ldr	x8, [x9, #0x8]
100a462f0:     	str	x8, [x23, #0x88]
100a462f4:     	str	x10, [x9, #0x8]
100a462f8:     	cbz	x8, 0x100a46344 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x120>
100a462fc:     	ldrb	w9, [x8, #0x45]
100a46300:     	cmp	w9, #0x1
100a46304:     	b.eq	0x100a46324 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x100>
100a46308:     	ldr	x9, [x8, #0x38]
100a4630c:     	ldr	x10, [x8, #0x20]
100a46310:     	ldrsw	x11, [x10, #0xa8]
100a46314:     	add	x10, x10, x11, lsl #1
100a46318:     	add	x10, x10, #0xb8
100a4631c:     	cmp	x9, x10
100a46320:     	b.lo	0x100a46344 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x120>
100a46324:     	ldr	x9, [x23, #0x80]
100a46328:     	cbz	x9, 0x100a46344 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x120>
100a4632c:     	ldr	x8, [x8, #0x28]
100a46330:     	str	x8, [x9, #0x10]
100a46334:     	cbz	x8, 0x100a46344 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x120>
100a46338:     	ldr	x9, [x8]
100a4633c:     	add	x9, x9, #0x1
100a46340:     	str	x9, [x8]
100a46344:     	str	wzr, [x23, #0x40]
100a46348:     	ldr	x8, [x23]
100a4634c:     	add	x8, x8, #0x1
100a46350:     	str	x8, [x23]
100a46354:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a46358:     	ldr	x24, [x8, #0x8a8]
100a4635c:     	ldr	x8, [x24, #0x8]
100a46360:     	ldr	x8, [x8, #0xd8]
100a46364:     	cbz	x8, 0x100a46378 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x154>
100a46368:     	mov	x0, x24
100a4636c:     	blr	x8
100a46370:     	mov	x20, x0
100a46374:     	b	0x100a46428 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x204>
100a46378:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4637c:     	ldr	x25, [x25, #0x288]
100a46380:     	ldr	x8, [x25, #0xa8]
100a46384:     	lsr	x9, x8, #10
100a46388:     	and	x9, x9, #0x10
100a4638c:     	and	x8, x8, #0x10
100a46390:     	add	x20, x9, x8
100a46394:     	ldr	x8, [x25, #0x20]
100a46398:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
100a4639c:     	add	x9, x9, #0x308
100a463a0:     	ldr	x9, [x9]
100a463a4:     	add	x1, x20, x8
100a463a8:     	mov	x0, #0x0                ; =0
100a463ac:     	blr	x9
100a463b0:     	add	x20, x0, x20
100a463b4:     	stp	xzr, xzr, [x0]
100a463b8:     	mov	x0, x20
100a463bc:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
100a463c0:     	str	x25, [x20, #0x8]
100a463c4:     	ldrb	w8, [x25, #0xa9]
100a463c8:     	tbz	w8, #0x1, 0x100a463d8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1b4>
100a463cc:     	ldr	x8, [x25]
100a463d0:     	add	x8, x8, #0x1
100a463d4:     	str	x8, [x25]
100a463d8:     	mov	w8, #0x1                ; =1
100a463dc:     	str	x8, [x20]
100a463e0:     	str	xzr, [x20, #0x10]
100a463e4:     	ldr	x8, [x24]
100a463e8:     	add	x8, x8, #0x1
100a463ec:     	str	x8, [x24]
100a463f0:     	str	x24, [x20, #0x18]
100a463f4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a463f8:     	ldr	x8, [x8, #0x358]
100a463fc:     	sub	x9, x20, #0x10
100a46400:     	ldr	x8, [x8, #0x270]
100a46404:     	ldr	x8, [x8, #0x10]
100a46408:     	ldr	x8, [x8, #0x2e8]
100a4640c:     	ldr	x10, [x8, #0x8]
100a46410:     	str	x9, [x10]
100a46414:     	ldur	x11, [x20, #-0x8]
100a46418:     	and	x11, x11, #0x3
100a4641c:     	orr	x10, x11, x10
100a46420:     	stp	x8, x10, [x20, #-0x10]
100a46424:     	str	x9, [x8, #0x8]
100a46428:     	mov	x0, x20
100a4642c:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100a46430:     	stp	x0, x22, [x29, #-0x80]
100a46434:     	ldr	x8, [x22]
100a46438:     	add	x8, x8, #0x1
100a4643c:     	str	x8, [x22]
100a46440:     	ldr	x1, [x26, #0xc00]
100a46444:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a46448:     	add	x8, x8, #0x5b8
100a4644c:     	ldr	x2, [x8, #0x200]
100a46450:     	ldr	x3, [x8, #0x4c8]
100a46454:     	ldr	x4, [x8]
100a46458:     	adrp	x0, 0x100a48000 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1ddc>
100a4645c:     	add	x0, x0, #0xd84
100a46460:     	sub	x5, x29, #0x80
100a46464:     	mov	w6, #0x2                ; =2
100a46468:     	mov	w7, #0x478              ; =1144
100a4646c:     	bl	0x102405f44 <_Nuitka_Generator_New>
100a46470:     	mov	x24, x0
100a46474:     	ldr	x8, [x20]
100a46478:     	subs	x8, x8, #0x1
100a4647c:     	str	x8, [x20]
100a46480:     	b.ne	0x100a46494 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x270>
100a46484:     	ldr	x8, [x20, #0x8]
100a46488:     	ldr	x8, [x8, #0x30]
100a4648c:     	mov	x0, x20
100a46490:     	blr	x8
100a46494:     	mov	x0, x21
100a46498:     	mov	x1, x24
100a4649c:     	bl	0x10256f960 <_BUILTIN_ALL>
100a464a0:     	mov	x20, x0
100a464a4:     	ldr	x8, [x24]
100a464a8:     	subs	x8, x8, #0x1
100a464ac:     	str	x8, [x24]
100a464b0:     	b.eq	0x100a46518 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2f4>
100a464b4:     	cbz	x20, 0x100a4652c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x308>
100a464b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a464bc:     	ldr	x8, [x8, #0x3a0]
100a464c0:     	cmp	x20, x8
100a464c4:     	b.eq	0x100a465b4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x390>
100a464c8:     	mov	w24, #0x0               ; =0
100a464cc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a464d0:     	ldr	x8, [x8, #0x380]
100a464d4:     	cmp	x20, x8
100a464d8:     	b.eq	0x100a46848 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x624>
100a464dc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a464e0:     	ldr	x8, [x8, #0x388]
100a464e4:     	cmp	x20, x8
100a464e8:     	b.eq	0x100a46848 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x624>
100a464ec:     	ldr	x8, [x20, #0x8]
100a464f0:     	ldr	x9, [x8, #0x60]
100a464f4:     	cbz	x9, 0x100a46570 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x34c>
100a464f8:     	ldr	x9, [x9, #0x48]
100a464fc:     	cbz	x9, 0x100a46570 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x34c>
100a46500:     	mov	x0, x20
100a46504:     	blr	x9
100a46508:     	sxtw	x0, w0
100a4650c:     	cmp	x0, #0x0
100a46510:     	b.gt	0x100a465b4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x390>
100a46514:     	b	0x100a46670 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x44c>
100a46518:     	ldr	x8, [x24, #0x8]
100a4651c:     	ldr	x8, [x8, #0x30]
100a46520:     	mov	x0, x24
100a46524:     	blr	x8
100a46528:     	cbnz	x20, 0x100a464b8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x294>
100a4652c:     	str	x27, [sp, #0xa8]
100a46530:     	stp	xzr, xzr, [sp, #0xc0]
100a46534:     	mov	x28, #0x0               ; =0
100a46538:     	mov	x9, #0x0                ; =0
100a4653c:     	mov	x10, #0x0               ; =0
100a46540:     	mov	x12, #0x0               ; =0
100a46544:     	mov	x13, #0x0               ; =0
100a46548:     	mov	x11, #0x0               ; =0
100a4654c:     	ldr	q0, [x21, #0x60]
100a46550:     	stur	q0, [x29, #-0xa0]
100a46554:     	ldr	x8, [x21, #0x70]
100a46558:     	stur	x8, [x29, #-0x90]
100a4655c:     	stp	xzr, xzr, [x21, #0x68]
100a46560:     	str	x21, [sp, #0xb8]
100a46564:     	str	xzr, [x21, #0x60]
100a46568:     	mov	w1, #0x7a               ; =122
100a4656c:     	b	0x100a46a74 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x850>
100a46570:     	ldr	x9, [x8, #0x70]
100a46574:     	cbz	x9, 0x100a46594 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x370>
100a46578:     	ldr	x9, [x9]
100a4657c:     	cbz	x9, 0x100a46594 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x370>
100a46580:     	mov	x0, x20
100a46584:     	blr	x9
100a46588:     	cmp	x0, #0x0
100a4658c:     	b.gt	0x100a465b4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x390>
100a46590:     	b	0x100a46670 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x44c>
100a46594:     	ldr	x8, [x8, #0x68]
100a46598:     	cbz	x8, 0x100a46844 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x620>
100a4659c:     	ldr	x8, [x8]
100a465a0:     	cbz	x8, 0x100a465b4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x390>
100a465a4:     	mov	x0, x20
100a465a8:     	blr	x8
100a465ac:     	cmp	x0, #0x0
100a465b0:     	b.le	0x100a46670 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x44c>
100a465b4:     	mov	w24, #0x1               ; =1
100a465b8:     	ldr	x8, [x20]
100a465bc:     	subs	x8, x8, #0x1
100a465c0:     	str	x8, [x20]
100a465c4:     	b.ne	0x100a46858 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x634>
100a465c8:     	ldr	x8, [x20, #0x8]
100a465cc:     	ldr	x8, [x8, #0x30]
100a465d0:     	mov	x0, x20
100a465d4:     	blr	x8
100a465d8:     	cbnz	w24, 0x100a4685c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x638>
100a465dc:     	mov	x0, x21
100a465e0:     	mov	x1, #0x0                ; =0
100a465e4:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100a465e8:     	str	x0, [sp, #0xc8]
100a465ec:     	mov	x25, #0x0               ; =0
100a465f0:     	mov	x28, #0x0               ; =0
100a465f4:     	str	xzr, [sp, #0xb0]
100a465f8:     	mov	x24, #0x0               ; =0
100a465fc:     	mov	x26, #0x0               ; =0
100a46600:     	mov	x20, #0x0               ; =0
100a46604:     	mov	x23, #0x0               ; =0
100a46608:     	str	xzr, [sp, #0xa0]
100a4660c:     	ldr	x8, [x21, #0x38]
100a46610:     	ldr	x9, [x8, #0x8]
100a46614:     	ldp	x21, x9, [x9, #0x28]
100a46618:     	str	x9, [x8, #0x8]
100a4661c:     	mov	w8, #-0x1               ; =-1
100a46620:     	str	w8, [x21, #0x40]
100a46624:     	ldr	x0, [x21, #0x10]
100a46628:     	cbz	x0, 0x100a46640 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x41c>
100a4662c:     	str	xzr, [x21, #0x10]
100a46630:     	ldr	x8, [x0]
100a46634:     	subs	x8, x8, #0x1
100a46638:     	str	x8, [x0]
100a4663c:     	b.eq	0x100a46688 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x464>
100a46640:     	ldr	x8, [x21]
100a46644:     	subs	x8, x8, #0x1
100a46648:     	str	x8, [x21]
100a4664c:     	b.eq	0x100a466a4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x480>
100a46650:     	str	xzr, [x21, #0x88]
100a46654:     	ldr	x8, [x22]
100a46658:     	subs	x8, x8, #0x1
100a4665c:     	str	x8, [x22]
100a46660:     	b.eq	0x100a466c8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x4a4>
100a46664:     	ldr	x0, [sp, #0xa0]
100a46668:     	cbnz	x0, 0x100a466e0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x4bc>
100a4666c:     	b	0x100a466fc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x4d8>
100a46670:     	csetm	w24, ne
100a46674:     	ldr	x8, [x20]
100a46678:     	subs	x8, x8, #0x1
100a4667c:     	str	x8, [x20]
100a46680:     	b.ne	0x100a46858 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x634>
100a46684:     	b	0x100a465c8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x3a4>
100a46688:     	ldr	x8, [x0, #0x8]
100a4668c:     	ldr	x8, [x8, #0x30]
100a46690:     	blr	x8
100a46694:     	ldr	x8, [x21]
100a46698:     	subs	x8, x8, #0x1
100a4669c:     	str	x8, [x21]
100a466a0:     	b.ne	0x100a46650 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x42c>
100a466a4:     	ldr	x8, [x21, #0x8]
100a466a8:     	ldr	x8, [x8, #0x30]
100a466ac:     	mov	x0, x21
100a466b0:     	blr	x8
100a466b4:     	str	xzr, [x21, #0x88]
100a466b8:     	ldr	x8, [x22]
100a466bc:     	subs	x8, x8, #0x1
100a466c0:     	str	x8, [x22]
100a466c4:     	b.ne	0x100a46664 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x440>
100a466c8:     	ldr	x8, [x22, #0x8]
100a466cc:     	ldr	x8, [x8, #0x30]
100a466d0:     	mov	x0, x22
100a466d4:     	blr	x8
100a466d8:     	ldr	x0, [sp, #0xa0]
100a466dc:     	cbz	x0, 0x100a466fc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x4d8>
100a466e0:     	ldr	x8, [x0]
100a466e4:     	subs	x8, x8, #0x1
100a466e8:     	str	x8, [x0]
100a466ec:     	b.ne	0x100a466fc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x4d8>
100a466f0:     	ldr	x8, [x0, #0x8]
100a466f4:     	ldr	x8, [x8, #0x30]
100a466f8:     	blr	x8
100a466fc:     	cbz	x23, 0x100a46720 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x4fc>
100a46700:     	ldr	x8, [x23]
100a46704:     	subs	x8, x8, #0x1
100a46708:     	str	x8, [x23]
100a4670c:     	b.ne	0x100a46720 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x4fc>
100a46710:     	ldr	x8, [x23, #0x8]
100a46714:     	ldr	x8, [x8, #0x30]
100a46718:     	mov	x0, x23
100a4671c:     	blr	x8
100a46720:     	cbz	x20, 0x100a46744 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x520>
100a46724:     	ldr	x8, [x20]
100a46728:     	subs	x8, x8, #0x1
100a4672c:     	str	x8, [x20]
100a46730:     	b.ne	0x100a46744 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x520>
100a46734:     	ldr	x8, [x20, #0x8]
100a46738:     	ldr	x8, [x8, #0x30]
100a4673c:     	mov	x0, x20
100a46740:     	blr	x8
100a46744:     	ldr	x21, [sp, #0xc8]
100a46748:     	cbz	x26, 0x100a4676c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x548>
100a4674c:     	ldr	x8, [x26]
100a46750:     	subs	x8, x8, #0x1
100a46754:     	str	x8, [x26]
100a46758:     	b.ne	0x100a4676c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x548>
100a4675c:     	ldr	x8, [x26, #0x8]
100a46760:     	ldr	x8, [x8, #0x30]
100a46764:     	mov	x0, x26
100a46768:     	blr	x8
100a4676c:     	cbz	x24, 0x100a46790 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x56c>
100a46770:     	ldr	x8, [x24]
100a46774:     	subs	x8, x8, #0x1
100a46778:     	str	x8, [x24]
100a4677c:     	b.ne	0x100a46790 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x56c>
100a46780:     	ldr	x8, [x24, #0x8]
100a46784:     	ldr	x8, [x8, #0x30]
100a46788:     	mov	x0, x24
100a4678c:     	blr	x8
100a46790:     	ldr	x0, [sp, #0xb0]
100a46794:     	cbz	x0, 0x100a467b4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x590>
100a46798:     	ldr	x8, [x0]
100a4679c:     	subs	x8, x8, #0x1
100a467a0:     	str	x8, [x0]
100a467a4:     	b.ne	0x100a467b4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x590>
100a467a8:     	ldr	x8, [x0, #0x8]
100a467ac:     	ldr	x8, [x8, #0x30]
100a467b0:     	blr	x8
100a467b4:     	cbz	x28, 0x100a467d8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x5b4>
100a467b8:     	ldr	x8, [x28]
100a467bc:     	subs	x8, x8, #0x1
100a467c0:     	str	x8, [x28]
100a467c4:     	b.ne	0x100a467d8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x5b4>
100a467c8:     	ldr	x8, [x28, #0x8]
100a467cc:     	ldr	x8, [x8, #0x30]
100a467d0:     	mov	x0, x28
100a467d4:     	blr	x8
100a467d8:     	cbz	x25, 0x100a467ec <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x5c8>
100a467dc:     	ldr	x8, [x25]
100a467e0:     	subs	x8, x8, #0x1
100a467e4:     	str	x8, [x25]
100a467e8:     	b.eq	0x100a46820 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x5fc>
100a467ec:     	ldr	x8, [x27]
100a467f0:     	subs	x8, x8, #0x1
100a467f4:     	str	x8, [x27]
100a467f8:     	b.ne	0x100a46e18 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xbf4>
100a467fc:     	ldr	x8, [x27, #0x8]
100a46800:     	ldr	x8, [x8, #0x30]
100a46804:     	mov	x0, x27
100a46808:     	blr	x8
100a4680c:     	ldr	x8, [x19]
100a46810:     	subs	x8, x8, #0x1
100a46814:     	str	x8, [x19]
100a46818:     	b.ne	0x100a46e38 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xc14>
100a4681c:     	b	0x100a46e28 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xc04>
100a46820:     	ldr	x8, [x25, #0x8]
100a46824:     	ldr	x8, [x8, #0x30]
100a46828:     	mov	x0, x25
100a4682c:     	blr	x8
100a46830:     	ldr	x8, [x27]
100a46834:     	subs	x8, x8, #0x1
100a46838:     	str	x8, [x27]
100a4683c:     	b.ne	0x100a46e18 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xbf4>
100a46840:     	b	0x100a467fc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x5d8>
100a46844:     	mov	w24, #0x1               ; =1
100a46848:     	ldr	x8, [x20]
100a4684c:     	subs	x8, x8, #0x1
100a46850:     	str	x8, [x20]
100a46854:     	b.eq	0x100a465c8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x3a4>
100a46858:     	cbz	w24, 0x100a465dc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x3b8>
100a4685c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a46860:     	ldr	x0, [x8, #0xc08]
100a46864:     	ldr	x20, [x0, #0x20]
100a46868:     	ldrb	w8, [x20, #0xa]
100a4686c:     	str	x27, [sp, #0xa8]
100a46870:     	str	x21, [sp, #0xb8]
100a46874:     	cbz	w8, 0x100a4819c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1f78>
100a46878:     	ldr	w8, [x20, #0xc]
100a4687c:     	cbz	w8, 0x100a468a0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x67c>
100a46880:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a46884:     	ldr	w10, [x9, #0xc88]
100a46888:     	cmp	w8, w10
100a4688c:     	b.ne	0x100a468c4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x6a0>
100a46890:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a46894:     	ldr	x0, [x8, #0x6a0]
100a46898:     	tbz	x0, #0x3f, 0x100a468e8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x6c4>
100a4689c:     	b	0x100a481dc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1fb8>
100a468a0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a468a4:     	ldr	w8, [x9, #0xc78]
100a468a8:     	add	w10, w8, #0x1
100a468ac:     	str	w10, [x9, #0xc78]
100a468b0:     	str	w8, [x20, #0xc]
100a468b4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a468b8:     	ldr	w10, [x9, #0xc88]
100a468bc:     	cmp	w8, w10
100a468c0:     	b.eq	0x100a46890 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x66c>
100a468c4:     	str	w8, [x9, #0xc88]
100a468c8:     	adrp	x24, 0x10260f000 <__MergedGlobals.122+0x600>
100a468cc:     	add	x24, x24, #0x6a0
100a468d0:     	ldr	x1, [x24, #0x210]
100a468d4:     	ldr	x2, [x1, #0x18]
100a468d8:     	mov	x0, x20
100a468dc:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a468e0:     	str	x0, [x24]
100a468e4:     	tbnz	x0, #0x3f, 0x100a481dc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1fb8>
100a468e8:     	ldrb	w8, [x20, #0x9]
100a468ec:     	mov	w9, #0x1                ; =1
100a468f0:     	lsl	x8, x9, x8
100a468f4:     	add	x8, x20, x8
100a468f8:     	add	x24, x8, #0x20
100a468fc:     	add	x8, x24, x0, lsl #4
100a46900:     	ldr	x1, [x8, #0x8]
100a46904:     	cbz	x1, 0x100a481b0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1f8c>
100a46908:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4690c:     	ldr	x2, [x8, #0x8b8]
100a46910:     	mov	x0, x21
100a46914:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a46918:     	cbz	x0, 0x100a46a3c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x818>
100a4691c:     	mov	x24, x0
100a46920:     	mov	w8, #0x7c               ; =124
100a46924:     	str	w8, [x23, #0x28]
100a46928:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4692c:     	ldr	x2, [x8, #0x8c0]
100a46930:     	mov	x0, x21
100a46934:     	mov	x1, x24
100a46938:     	mov	x3, x19
100a4693c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a46940:     	mov	x20, x0
100a46944:     	ldr	x8, [x24]
100a46948:     	subs	x8, x8, #0x1
100a4694c:     	str	x8, [x24]
100a46950:     	b.eq	0x100a4695c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x738>
100a46954:     	cbnz	x20, 0x100a46970 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x74c>
100a46958:     	b	0x100a46a3c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x818>
100a4695c:     	ldr	x8, [x24, #0x8]
100a46960:     	ldr	x8, [x8, #0x30]
100a46964:     	mov	x0, x24
100a46968:     	blr	x8
100a4696c:     	cbz	x20, 0x100a46a3c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x818>
100a46970:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a46974:     	add	x8, x8, #0xf78
100a46978:     	ldr	x2, [x8, #0x1d0]
100a4697c:     	mov	x0, x21
100a46980:     	mov	x1, x20
100a46984:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a46988:     	mov	x24, x0
100a4698c:     	ldr	x8, [x20]
100a46990:     	subs	x8, x8, #0x1
100a46994:     	str	x8, [x20]
100a46998:     	b.eq	0x100a469a4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x780>
100a4699c:     	cbnz	x24, 0x100a469b8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x794>
100a469a0:     	b	0x100a46a3c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x818>
100a469a4:     	ldr	x8, [x20, #0x8]
100a469a8:     	ldr	x8, [x8, #0x30]
100a469ac:     	mov	x0, x20
100a469b0:     	blr	x8
100a469b4:     	cbz	x24, 0x100a46a3c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x818>
100a469b8:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a469bc:     	ldr	x2, [x8, #0x848]
100a469c0:     	mov	x0, x21
100a469c4:     	mov	x1, x24
100a469c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a469cc:     	mov	x20, x0
100a469d0:     	ldr	x8, [x24]
100a469d4:     	subs	x8, x8, #0x1
100a469d8:     	str	x8, [x24]
100a469dc:     	b.ne	0x100a469f0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x7cc>
100a469e0:     	ldr	x8, [x24, #0x8]
100a469e4:     	ldr	x8, [x8, #0x30]
100a469e8:     	mov	x0, x24
100a469ec:     	blr	x8
100a469f0:     	cbz	x20, 0x100a46a3c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x818>
100a469f4:     	mov	w8, #0x7c               ; =124
100a469f8:     	str	w8, [x23, #0x28]
100a469fc:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a46a00:     	ldr	x2, [x8, #0x850]
100a46a04:     	mov	x0, x21
100a46a08:     	mov	x1, x20
100a46a0c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a46a10:     	ldr	x8, [x20]
100a46a14:     	subs	x8, x8, #0x1
100a46a18:     	str	x8, [x20]
100a46a1c:     	b.ne	0x100a46a38 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x814>
100a46a20:     	ldr	x8, [x20, #0x8]
100a46a24:     	ldr	x8, [x8, #0x30]
100a46a28:     	mov	x24, x0
100a46a2c:     	mov	x0, x20
100a46a30:     	blr	x8
100a46a34:     	mov	x0, x24
100a46a38:     	cbnz	x0, 0x100a46ec8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xca4>
100a46a3c:     	stp	xzr, xzr, [sp, #0xc0]
100a46a40:     	mov	x28, #0x0               ; =0
100a46a44:     	mov	x9, #0x0                ; =0
100a46a48:     	mov	x10, #0x0               ; =0
100a46a4c:     	mov	x12, #0x0               ; =0
100a46a50:     	mov	x13, #0x0               ; =0
100a46a54:     	mov	x11, #0x0               ; =0
100a46a58:     	ldr	q0, [x21, #0x60]
100a46a5c:     	stur	q0, [x29, #-0xa0]
100a46a60:     	ldr	x8, [x21, #0x70]
100a46a64:     	stur	x8, [x29, #-0x90]
100a46a68:     	stp	xzr, xzr, [x21, #0x68]
100a46a6c:     	str	xzr, [x21, #0x60]
100a46a70:     	mov	w1, #0x7c               ; =124
100a46a74:     	mov	x21, x19
100a46a78:     	ldur	x24, [x29, #-0x90]
100a46a7c:     	cbz	x24, 0x100a46acc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x8a8>
100a46a80:     	ldr	x8, [x24, #0x18]
100a46a84:     	cmp	x8, x23
100a46a88:     	b.eq	0x100a46b40 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x91c>
100a46a8c:     	mov	x27, x22
100a46a90:     	mov	x22, x13
100a46a94:     	mov	x20, x12
100a46a98:     	mov	x26, x10
100a46a9c:     	mov	x25, x9
100a46aa0:     	mov	x19, x28
100a46aa4:     	mov	x28, x11
100a46aa8:     	mov	x0, x23
100a46aac:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a46ab0:     	str	x24, [x0, #0x10]
100a46ab4:     	ldr	x8, [x24]
100a46ab8:     	add	x8, x8, #0x1
100a46abc:     	str	x8, [x24]
100a46ac0:     	ldur	x8, [x29, #-0x90]
100a46ac4:     	cbnz	x8, 0x100a46af8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x8d4>
100a46ac8:     	b	0x100a46b20 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x8fc>
100a46acc:     	mov	x27, x22
100a46ad0:     	mov	x22, x13
100a46ad4:     	mov	x20, x12
100a46ad8:     	mov	x26, x10
100a46adc:     	mov	x25, x9
100a46ae0:     	mov	x19, x28
100a46ae4:     	mov	x28, x11
100a46ae8:     	mov	x0, x23
100a46aec:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a46af0:     	ldur	x8, [x29, #-0x90]
100a46af4:     	cbz	x8, 0x100a46b20 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x8fc>
100a46af8:     	ldr	x9, [x8]
100a46afc:     	subs	x9, x9, #0x1
100a46b00:     	str	x9, [x8]
100a46b04:     	b.ne	0x100a46b20 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x8fc>
100a46b08:     	ldr	x9, [x8, #0x8]
100a46b0c:     	ldr	x9, [x9, #0x30]
100a46b10:     	mov	x24, x0
100a46b14:     	mov	x0, x8
100a46b18:     	blr	x9
100a46b1c:     	mov	x0, x24
100a46b20:     	stur	x0, [x29, #-0x90]
100a46b24:     	mov	x11, x28
100a46b28:     	mov	x28, x19
100a46b2c:     	mov	x9, x25
100a46b30:     	mov	x10, x26
100a46b34:     	mov	x12, x20
100a46b38:     	mov	x13, x22
100a46b3c:     	mov	x22, x27
100a46b40:     	ldr	x8, [sp, #0xc0]
100a46b44:     	stp	x28, x8, [sp, #0x50]
100a46b48:     	mov	x19, x28
100a46b4c:     	str	x9, [sp, #0xb0]
100a46b50:     	stp	x10, x9, [sp, #0x40]
100a46b54:     	mov	x26, x10
100a46b58:     	mov	x20, x12
100a46b5c:     	stp	x13, x12, [sp, #0x30]
100a46b60:     	mov	x25, x13
100a46b64:     	ldr	x8, [sp, #0xc8]
100a46b68:     	stp	x11, x8, [sp, #0x20]
100a46b6c:     	mov	x28, x11
100a46b70:     	stp	x21, xzr, [sp, #0x10]
100a46b74:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
100a46b78:     	add	x1, x1, #0x6d9
100a46b7c:     	ldr	x24, [sp, #0xa8]
100a46b80:     	stp	x24, x22, [sp]
100a46b84:     	mov	x0, x23
100a46b88:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a46b8c:     	adrp	x27, 0x10260f000 <__MergedGlobals.122+0x600>
100a46b90:     	ldr	x0, [x27, #0x690]
100a46b94:     	cmp	x23, x0
100a46b98:     	b.ne	0x100a46bbc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x998>
100a46b9c:     	ldr	x8, [x0]
100a46ba0:     	subs	x8, x8, #0x1
100a46ba4:     	str	x8, [x0]
100a46ba8:     	b.ne	0x100a46bb8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x994>
100a46bac:     	ldr	x8, [x0, #0x8]
100a46bb0:     	ldr	x8, [x8, #0x30]
100a46bb4:     	blr	x8
100a46bb8:     	str	xzr, [x27, #0x690]
100a46bbc:     	ldr	x8, [sp, #0xb8]
100a46bc0:     	ldr	x8, [x8, #0x38]
100a46bc4:     	ldr	x9, [x8, #0x8]
100a46bc8:     	ldp	x23, x9, [x9, #0x28]
100a46bcc:     	str	x9, [x8, #0x8]
100a46bd0:     	mov	w8, #-0x1               ; =-1
100a46bd4:     	str	w8, [x23, #0x40]
100a46bd8:     	ldr	x0, [x23, #0x10]
100a46bdc:     	cbz	x0, 0x100a46bf4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x9d0>
100a46be0:     	str	xzr, [x23, #0x10]
100a46be4:     	ldr	x8, [x0]
100a46be8:     	subs	x8, x8, #0x1
100a46bec:     	str	x8, [x0]
100a46bf0:     	b.eq	0x100a46ea8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xc84>
100a46bf4:     	ldr	x8, [x23]
100a46bf8:     	subs	x8, x8, #0x1
100a46bfc:     	str	x8, [x23]
100a46c00:     	b.ne	0x100a46c14 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x9f0>
100a46c04:     	ldr	x8, [x23, #0x8]
100a46c08:     	ldr	x8, [x8, #0x30]
100a46c0c:     	mov	x0, x23
100a46c10:     	blr	x8
100a46c14:     	str	xzr, [x23, #0x88]
100a46c18:     	ldur	q0, [x29, #-0xa0]
100a46c1c:     	str	q0, [sp, #0xd0]
100a46c20:     	ldur	x8, [x29, #-0x90]
100a46c24:     	str	x8, [sp, #0xe0]
100a46c28:     	stp	xzr, xzr, [x29, #-0xa0]
100a46c2c:     	stur	xzr, [x29, #-0x90]
100a46c30:     	ldr	x8, [x22]
100a46c34:     	subs	x8, x8, #0x1
100a46c38:     	str	x8, [x22]
100a46c3c:     	b.ne	0x100a46c50 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xa2c>
100a46c40:     	ldr	x8, [x22, #0x8]
100a46c44:     	ldr	x8, [x8, #0x30]
100a46c48:     	mov	x0, x22
100a46c4c:     	blr	x8
100a46c50:     	ldr	x22, [sp, #0xc8]
100a46c54:     	cbz	x28, 0x100a46c78 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xa54>
100a46c58:     	ldr	x8, [x28]
100a46c5c:     	subs	x8, x8, #0x1
100a46c60:     	str	x8, [x28]
100a46c64:     	b.ne	0x100a46c78 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xa54>
100a46c68:     	ldr	x8, [x28, #0x8]
100a46c6c:     	ldr	x8, [x8, #0x30]
100a46c70:     	mov	x0, x28
100a46c74:     	blr	x8
100a46c78:     	mov	x23, x19
100a46c7c:     	cbz	x22, 0x100a46ca0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xa7c>
100a46c80:     	ldr	x8, [x22]
100a46c84:     	subs	x8, x8, #0x1
100a46c88:     	str	x8, [x22]
100a46c8c:     	b.ne	0x100a46ca0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xa7c>
100a46c90:     	ldr	x8, [x22, #0x8]
100a46c94:     	ldr	x8, [x8, #0x30]
100a46c98:     	mov	x0, x22
100a46c9c:     	blr	x8
100a46ca0:     	mov	x19, x21
100a46ca4:     	cbz	x25, 0x100a46cc8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xaa4>
100a46ca8:     	ldr	x8, [x25]
100a46cac:     	subs	x8, x8, #0x1
100a46cb0:     	str	x8, [x25]
100a46cb4:     	b.ne	0x100a46cc8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xaa4>
100a46cb8:     	ldr	x8, [x25, #0x8]
100a46cbc:     	ldr	x8, [x8, #0x30]
100a46cc0:     	mov	x0, x25
100a46cc4:     	blr	x8
100a46cc8:     	ldr	x21, [sp, #0xb8]
100a46ccc:     	cbz	x20, 0x100a46cf0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xacc>
100a46cd0:     	ldr	x8, [x20]
100a46cd4:     	subs	x8, x8, #0x1
100a46cd8:     	str	x8, [x20]
100a46cdc:     	b.ne	0x100a46cf0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xacc>
100a46ce0:     	ldr	x8, [x20, #0x8]
100a46ce4:     	ldr	x8, [x8, #0x30]
100a46ce8:     	mov	x0, x20
100a46cec:     	blr	x8
100a46cf0:     	ldr	x20, [sp, #0xc0]
100a46cf4:     	cbz	x26, 0x100a46d18 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xaf4>
100a46cf8:     	ldr	x8, [x26]
100a46cfc:     	subs	x8, x8, #0x1
100a46d00:     	str	x8, [x26]
100a46d04:     	b.ne	0x100a46d18 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xaf4>
100a46d08:     	ldr	x8, [x26, #0x8]
100a46d0c:     	ldr	x8, [x8, #0x30]
100a46d10:     	mov	x0, x26
100a46d14:     	blr	x8
100a46d18:     	ldr	x0, [sp, #0xb0]
100a46d1c:     	cbz	x0, 0x100a46d3c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xb18>
100a46d20:     	ldr	x8, [x0]
100a46d24:     	subs	x8, x8, #0x1
100a46d28:     	str	x8, [x0]
100a46d2c:     	b.ne	0x100a46d3c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xb18>
100a46d30:     	ldr	x8, [x0, #0x8]
100a46d34:     	ldr	x8, [x8, #0x30]
100a46d38:     	blr	x8
100a46d3c:     	cbz	x23, 0x100a46d60 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xb3c>
100a46d40:     	ldr	x8, [x23]
100a46d44:     	subs	x8, x8, #0x1
100a46d48:     	str	x8, [x23]
100a46d4c:     	b.ne	0x100a46d60 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xb3c>
100a46d50:     	ldr	x8, [x23, #0x8]
100a46d54:     	ldr	x8, [x8, #0x30]
100a46d58:     	mov	x0, x23
100a46d5c:     	blr	x8
100a46d60:     	cbz	x20, 0x100a46d84 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xb60>
100a46d64:     	ldr	x8, [x20]
100a46d68:     	subs	x8, x8, #0x1
100a46d6c:     	str	x8, [x20]
100a46d70:     	b.ne	0x100a46d84 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xb60>
100a46d74:     	ldr	x8, [x20, #0x8]
100a46d78:     	ldr	x8, [x8, #0x30]
100a46d7c:     	mov	x0, x20
100a46d80:     	blr	x8
100a46d84:     	ldr	q0, [sp, #0xd0]
100a46d88:     	stur	q0, [x29, #-0xa0]
100a46d8c:     	ldr	x8, [sp, #0xe0]
100a46d90:     	stur	x8, [x29, #-0x90]
100a46d94:     	ldr	x8, [x24]
100a46d98:     	subs	x8, x8, #0x1
100a46d9c:     	str	x8, [x24]
100a46da0:     	b.eq	0x100a46e74 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xc50>
100a46da4:     	ldr	x8, [x19]
100a46da8:     	subs	x8, x8, #0x1
100a46dac:     	str	x8, [x19]
100a46db0:     	b.eq	0x100a46e94 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xc70>
100a46db4:     	ldur	x8, [x29, #-0x90]
100a46db8:     	ldp	x0, x20, [x21, #0x60]
100a46dbc:     	ldr	x19, [x21, #0x70]
100a46dc0:     	ldur	q0, [x29, #-0xa0]
100a46dc4:     	str	q0, [x21, #0x60]
100a46dc8:     	str	x8, [x21, #0x70]
100a46dcc:     	cbz	x0, 0x100a46dec <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xbc8>
100a46dd0:     	ldr	x8, [x0]
100a46dd4:     	subs	x8, x8, #0x1
100a46dd8:     	str	x8, [x0]
100a46ddc:     	b.ne	0x100a46dec <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xbc8>
100a46de0:     	ldr	x8, [x0, #0x8]
100a46de4:     	ldr	x8, [x8, #0x30]
100a46de8:     	blr	x8
100a46dec:     	cbz	x20, 0x100a46e10 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xbec>
100a46df0:     	ldr	x8, [x20]
100a46df4:     	subs	x8, x8, #0x1
100a46df8:     	str	x8, [x20]
100a46dfc:     	b.ne	0x100a46e10 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xbec>
100a46e00:     	ldr	x8, [x20, #0x8]
100a46e04:     	ldr	x8, [x8, #0x30]
100a46e08:     	mov	x0, x20
100a46e0c:     	blr	x8
100a46e10:     	mov	x21, #0x0               ; =0
100a46e14:     	cbz	x19, 0x100a46e38 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xc14>
100a46e18:     	ldr	x8, [x19]
100a46e1c:     	subs	x8, x8, #0x1
100a46e20:     	str	x8, [x19]
100a46e24:     	b.ne	0x100a46e38 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xc14>
100a46e28:     	ldr	x8, [x19, #0x8]
100a46e2c:     	ldr	x8, [x8, #0x30]
100a46e30:     	mov	x0, x19
100a46e34:     	blr	x8
100a46e38:     	ldur	x8, [x29, #-0x60]
100a46e3c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a46e40:     	ldr	x9, [x9, #0x10]
100a46e44:     	ldr	x9, [x9]
100a46e48:     	cmp	x9, x8
100a46e4c:     	b.ne	0x100a48c60 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2a3c>
100a46e50:     	mov	x0, x21
100a46e54:     	ldp	x29, x30, [sp, #0x1d0]
100a46e58:     	ldp	x20, x19, [sp, #0x1c0]
100a46e5c:     	ldp	x22, x21, [sp, #0x1b0]
100a46e60:     	ldp	x24, x23, [sp, #0x1a0]
100a46e64:     	ldp	x26, x25, [sp, #0x190]
100a46e68:     	ldp	x28, x27, [sp, #0x180]
100a46e6c:     	add	sp, sp, #0x1e0
100a46e70:     	ret
100a46e74:     	ldr	x8, [x24, #0x8]
100a46e78:     	ldr	x8, [x8, #0x30]
100a46e7c:     	mov	x0, x24
100a46e80:     	blr	x8
100a46e84:     	ldr	x8, [x19]
100a46e88:     	subs	x8, x8, #0x1
100a46e8c:     	str	x8, [x19]
100a46e90:     	b.ne	0x100a46db4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xb90>
100a46e94:     	ldr	x8, [x19, #0x8]
100a46e98:     	ldr	x8, [x8, #0x30]
100a46e9c:     	mov	x0, x19
100a46ea0:     	blr	x8
100a46ea4:     	b	0x100a46db4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xb90>
100a46ea8:     	ldr	x8, [x0, #0x8]
100a46eac:     	ldr	x8, [x8, #0x30]
100a46eb0:     	blr	x8
100a46eb4:     	ldr	x8, [x23]
100a46eb8:     	subs	x8, x8, #0x1
100a46ebc:     	str	x8, [x23]
100a46ec0:     	b.ne	0x100a46c14 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x9f0>
100a46ec4:     	b	0x100a46c04 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x9e0>
100a46ec8:     	str	x0, [sp, #0xa0]
100a46ecc:     	mov	x0, x21
100a46ed0:     	mov	x1, #0x0                ; =0
100a46ed4:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100a46ed8:     	str	x0, [sp, #0xc8]
100a46edc:     	mov	x0, x27
100a46ee0:     	bl	0x1024b0700 <_MAKE_ITERATOR>
100a46ee4:     	cbz	x0, 0x100a48130 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1f0c>
100a46ee8:     	mov	x1, x0
100a46eec:     	mov	x25, #0x0               ; =0
100a46ef0:     	mov	x28, #0x0               ; =0
100a46ef4:     	str	xzr, [sp, #0xb0]
100a46ef8:     	mov	x24, #0x0               ; =0
100a46efc:     	mov	x26, #0x0               ; =0
100a46f00:     	mov	x20, #0x0               ; =0
100a46f04:     	str	x0, [sp, #0x68]
100a46f08:     	ldr	x8, [x1, #0x8]
100a46f0c:     	ldr	x8, [x8, #0xe0]
100a46f10:     	str	x25, [sp, #0xc0]
100a46f14:     	cbz	x8, 0x100a48b48 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2924>
100a46f18:     	mov	x0, x1
100a46f1c:     	blr	x8
100a46f20:     	cbz	x0, 0x100a48b54 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2930>
100a46f24:     	mov	x9, x0
100a46f28:     	str	x0, [sp, #0x78]
100a46f2c:     	cbz	x20, 0x100a46f8c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xd68>
100a46f30:     	mov	x0, x20
100a46f34:     	ldr	x8, [x20]
100a46f38:     	subs	x8, x8, #0x1
100a46f3c:     	str	x8, [x20]
100a46f40:     	b.ne	0x100a46f5c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xd38>
100a46f44:     	ldr	x8, [x0, #0x8]
100a46f48:     	ldr	x8, [x8, #0x30]
100a46f4c:     	mov	x0, x20
100a46f50:     	blr	x8
100a46f54:     	mov	x0, x20
100a46f58:     	ldr	x9, [sp, #0x78]
100a46f5c:     	ldr	x8, [x9]
100a46f60:     	add	x8, x8, #0x1
100a46f64:     	str	x8, [x9]
100a46f68:     	ldr	x8, [x0]
100a46f6c:     	subs	x8, x8, #0x1
100a46f70:     	str	x8, [x0]
100a46f74:     	b.ne	0x100a46f98 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xd74>
100a46f78:     	ldr	x8, [x0, #0x8]
100a46f7c:     	ldr	x8, [x8, #0x30]
100a46f80:     	blr	x8
100a46f84:     	ldr	x9, [sp, #0x78]
100a46f88:     	b	0x100a46f98 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xd74>
100a46f8c:     	ldr	x8, [x9]
100a46f90:     	add	x8, x8, #0x1
100a46f94:     	str	x8, [x9]
100a46f98:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a46f9c:     	ldr	x2, [x8, #0x780]
100a46fa0:     	mov	x0, x21
100a46fa4:     	mov	x1, x9
100a46fa8:     	bl	0x100a3fe54 <_LOOKUP_SUBSCRIPT>
100a46fac:     	str	x0, [sp, #0x88]
100a46fb0:     	cbz	x0, 0x100a4853c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2318>
100a46fb4:     	cbz	x26, 0x100a46fd8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xdb4>
100a46fb8:     	ldr	x8, [x26]
100a46fbc:     	subs	x8, x8, #0x1
100a46fc0:     	str	x8, [x26]
100a46fc4:     	b.ne	0x100a46fd8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xdb4>
100a46fc8:     	ldr	x8, [x26, #0x8]
100a46fcc:     	ldr	x8, [x8, #0x30]
100a46fd0:     	mov	x0, x26
100a46fd4:     	blr	x8
100a46fd8:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a46fdc:     	ldr	x1, [x8, #0x8c8]
100a46fe0:     	mov	x0, x21
100a46fe4:     	bl	0x10240e5d4 <_DEEP_COPY_DICT>
100a46fe8:     	str	x0, [sp, #0x80]
100a46fec:     	cbz	x24, 0x100a47010 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xdec>
100a46ff0:     	ldr	x8, [x24]
100a46ff4:     	subs	x8, x8, #0x1
100a46ff8:     	str	x8, [x24]
100a46ffc:     	b.ne	0x100a47010 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xdec>
100a47000:     	ldr	x8, [x24, #0x8]
100a47004:     	ldr	x8, [x8, #0x30]
100a47008:     	mov	x0, x24
100a4700c:     	blr	x8
100a47010:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a47014:     	ldr	x20, [x8, #0x750]
100a47018:     	ldr	x8, [x20, #0x8]
100a4701c:     	ldr	x8, [x8, #0xd8]
100a47020:     	cbz	x8, 0x100a47034 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xe10>
100a47024:     	mov	x0, x20
100a47028:     	blr	x8
100a4702c:     	mov	x26, x0
100a47030:     	b	0x100a470f4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xed0>
100a47034:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a47038:     	ldr	x26, [x26, #0x288]
100a4703c:     	ldr	x8, [x26, #0xa8]
100a47040:     	lsr	x9, x8, #10
100a47044:     	and	x9, x9, #0x10
100a47048:     	and	x8, x8, #0x10
100a4704c:     	add	x25, x9, x8
100a47050:     	ldr	x8, [x26, #0x20]
100a47054:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
100a47058:     	add	x9, x9, #0x308
100a4705c:     	ldr	x9, [x9]
100a47060:     	add	x1, x25, x8
100a47064:     	mov	x0, #0x0                ; =0
100a47068:     	blr	x9
100a4706c:     	add	x24, x0, x25
100a47070:     	stp	xzr, xzr, [x0]
100a47074:     	mov	x0, x24
100a47078:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
100a4707c:     	mov	x10, x24
100a47080:     	str	x26, [x24, #0x8]
100a47084:     	ldrb	w8, [x26, #0xa9]
100a47088:     	tbz	w8, #0x1, 0x100a470a0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xe7c>
100a4708c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a47090:     	ldr	x9, [x9, #0x288]
100a47094:     	ldr	x8, [x9]
100a47098:     	add	x8, x8, #0x1
100a4709c:     	str	x8, [x9]
100a470a0:     	mov	w8, #0x1                ; =1
100a470a4:     	mov	x26, x10
100a470a8:     	str	x8, [x10]
100a470ac:     	str	xzr, [x10, #0x10]
100a470b0:     	ldr	x8, [x20]
100a470b4:     	add	x8, x8, #0x1
100a470b8:     	str	x8, [x20]
100a470bc:     	str	x20, [x10, #0x18]
100a470c0:     	sub	x8, x10, #0x10
100a470c4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a470c8:     	ldr	x9, [x9, #0x358]
100a470cc:     	ldr	x9, [x9, #0x270]
100a470d0:     	ldr	x9, [x9, #0x10]
100a470d4:     	ldr	x9, [x9, #0x2e8]
100a470d8:     	ldr	x10, [x9, #0x8]
100a470dc:     	str	x8, [x10]
100a470e0:     	ldur	x11, [x26, #-0x8]
100a470e4:     	and	x11, x11, #0x3
100a470e8:     	orr	x10, x11, x10
100a470ec:     	stp	x9, x10, [x26, #-0x10]
100a470f0:     	str	x8, [x9, #0x8]
100a470f4:     	mov	x25, #0x0               ; =0
100a470f8:     	ldr	x20, [sp, #0xc0]
100a470fc:     	str	x26, [sp, #0x70]
100a47100:     	ldr	x8, [x26, #0x8]
100a47104:     	ldr	x8, [x8, #0xe0]
100a47108:     	mov	x0, x26
100a4710c:     	blr	x8
100a47110:     	cbz	x0, 0x100a4745c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1238>
100a47114:     	mov	x24, x0
100a47118:     	cbz	x25, 0x100a4713c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xf18>
100a4711c:     	ldr	x8, [x25]
100a47120:     	subs	x8, x8, #0x1
100a47124:     	str	x8, [x25]
100a47128:     	b.ne	0x100a4713c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xf18>
100a4712c:     	ldr	x8, [x25, #0x8]
100a47130:     	ldr	x8, [x8, #0x30]
100a47134:     	mov	x0, x25
100a47138:     	blr	x8
100a4713c:     	ldr	x8, [x24]
100a47140:     	add	x8, x8, #0x1
100a47144:     	str	x8, [x24]
100a47148:     	ldr	x0, [sp, #0xb0]
100a4714c:     	cbz	x0, 0x100a4716c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xf48>
100a47150:     	ldr	x8, [x0]
100a47154:     	subs	x8, x8, #0x1
100a47158:     	str	x8, [x0]
100a4715c:     	b.ne	0x100a4716c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xf48>
100a47160:     	ldr	x8, [x0, #0x8]
100a47164:     	ldr	x8, [x8, #0x30]
100a47168:     	blr	x8
100a4716c:     	mov	x0, x21
100a47170:     	ldr	x1, [sp, #0x88]
100a47174:     	str	x24, [sp, #0x90]
100a47178:     	mov	x2, x24
100a4717c:     	bl	0x100a3fe54 <_LOOKUP_SUBSCRIPT>
100a47180:     	adrp	x24, 0x10260f000 <__MergedGlobals.122+0x600>
100a47184:     	add	x24, x24, #0x760
100a47188:     	cbz	x0, 0x100a48218 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1ff4>
100a4718c:     	str	x0, [sp, #0x98]
100a47190:     	cbz	x28, 0x100a471b4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xf90>
100a47194:     	ldr	x8, [x28]
100a47198:     	subs	x8, x8, #0x1
100a4719c:     	str	x8, [x28]
100a471a0:     	b.ne	0x100a471b4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xf90>
100a471a4:     	ldr	x8, [x28, #0x8]
100a471a8:     	ldr	x8, [x8, #0x30]
100a471ac:     	mov	x0, x28
100a471b0:     	blr	x8
100a471b4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a471b8:     	add	x8, x8, #0xf78
100a471bc:     	ldr	x20, [x8, #0x298]
100a471c0:     	ldr	x1, [x24]
100a471c4:     	ldr	x0, [sp, #0x90]
100a471c8:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100a471cc:     	cmp	w0, #0x1
100a471d0:     	b.eq	0x100a471e8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xfc4>
100a471d4:     	cmn	w0, #0x1
100a471d8:     	b.eq	0x100a4816c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1f48>
100a471dc:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a471e0:     	add	x8, x8, #0x8d8
100a471e4:     	b	0x100a471ec <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xfc8>
100a471e8:     	add	x8, x24, #0x170
100a471ec:     	ldr	x24, [sp, #0x90]
100a471f0:     	ldr	x25, [x8]
100a471f4:     	mov	w0, #0x3                ; =3
100a471f8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a471fc:     	mov	x27, x0
100a47200:     	mov	x1, x20
100a47204:     	mov	x2, x25
100a47208:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a4720c:     	adrp	x20, 0x10260f000 <__MergedGlobals.122+0x600>
100a47210:     	add	x20, x20, #0x8e0
100a47214:     	ldr	x1, [x20]
100a47218:     	mov	x0, x27
100a4721c:     	ldr	x28, [sp, #0x98]
100a47220:     	mov	x2, x28
100a47224:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47228:     	ldr	x25, [x20, #0x8]
100a4722c:     	mov	x0, x28
100a47230:     	bl	0x1024b0700 <_MAKE_ITERATOR>
100a47234:     	cbz	x0, 0x100a48244 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2020>
100a47238:     	mov	x20, x0
100a4723c:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100a47240:     	stur	x0, [x29, #-0x80]
100a47244:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a47248:     	ldr	x1, [x8, #0xc00]
100a4724c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a47250:     	add	x8, x8, #0x5c8
100a47254:     	ldr	x2, [x8, #0x1f0]
100a47258:     	ldr	x3, [x8, #0x4b8]
100a4725c:     	ldr	x4, [x8]
100a47260:     	sub	x5, x29, #0x80
100a47264:     	adrp	x0, 0x100a49000 <_backend$services$custom_provider_video_contracts$$$function__8_video_profiles$$$genexpr__1_genexpr_context+0x27c>
100a47268:     	add	x0, x0, #0x4c0
100a4726c:     	mov	w6, #0x1                ; =1
100a47270:     	mov	w7, #0x78               ; =120
100a47274:     	bl	0x102405f44 <_Nuitka_Generator_New>
100a47278:     	mov	x28, x0
100a4727c:     	ldr	x8, [x20]
100a47280:     	subs	x8, x8, #0x1
100a47284:     	str	x8, [x20]
100a47288:     	b.ne	0x100a4729c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1078>
100a4728c:     	ldr	x8, [x20, #0x8]
100a47290:     	ldr	x8, [x8, #0x30]
100a47294:     	mov	x0, x20
100a47298:     	blr	x8
100a4729c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a472a0:     	add	x8, x8, #0xf78
100a472a4:     	ldr	x2, [x8, #0x10]
100a472a8:     	mov	x0, x21
100a472ac:     	ldr	x1, [sp, #0x98]
100a472b0:     	bl	0x100a3ada4 <_LOOKUP_SUBSCRIPT_CONST>
100a472b4:     	cbz	x0, 0x100a48260 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x203c>
100a472b8:     	mov	x26, x0
100a472bc:     	ldr	x8, [x28, #0x8]
100a472c0:     	ldr	x8, [x8, #0xe0]
100a472c4:     	mov	x0, x28
100a472c8:     	blr	x8
100a472cc:     	mov	x20, x0
100a472d0:     	cbz	x0, 0x100a472fc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x10d8>
100a472d4:     	ldr	x8, [x28]
100a472d8:     	subs	x8, x8, #0x1
100a472dc:     	str	x8, [x28]
100a472e0:     	b.eq	0x100a47330 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x110c>
100a472e4:     	ldr	x8, [x26]
100a472e8:     	subs	x8, x8, #0x1
100a472ec:     	str	x8, [x26]
100a472f0:     	b.eq	0x100a47350 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x112c>
100a472f4:     	cbnz	x20, 0x100a47364 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1140>
100a472f8:     	b	0x100a482a0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x207c>
100a472fc:     	mov	x0, x21
100a47300:     	bl	0x100a400bc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a47304:     	cbz	w0, 0x100a4743c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1218>
100a47308:     	ldr	x8, [x26]
100a4730c:     	add	x8, x8, #0x1
100a47310:     	str	x8, [x26]
100a47314:     	mov	x20, x26
100a47318:     	ldr	x21, [sp, #0xb8]
100a4731c:     	ldr	x24, [sp, #0x90]
100a47320:     	ldr	x8, [x28]
100a47324:     	subs	x8, x8, #0x1
100a47328:     	str	x8, [x28]
100a4732c:     	b.ne	0x100a472e4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x10c0>
100a47330:     	ldr	x8, [x28, #0x8]
100a47334:     	ldr	x8, [x8, #0x30]
100a47338:     	mov	x0, x28
100a4733c:     	blr	x8
100a47340:     	ldr	x8, [x26]
100a47344:     	subs	x8, x8, #0x1
100a47348:     	str	x8, [x26]
100a4734c:     	b.ne	0x100a472f4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x10d0>
100a47350:     	ldr	x8, [x26, #0x8]
100a47354:     	ldr	x8, [x8, #0x30]
100a47358:     	mov	x0, x26
100a4735c:     	blr	x8
100a47360:     	cbz	x20, 0x100a482a0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x207c>
100a47364:     	mov	x0, x27
100a47368:     	mov	x1, x25
100a4736c:     	mov	x2, x20
100a47370:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47374:     	ldr	x8, [x20]
100a47378:     	subs	x8, x8, #0x1
100a4737c:     	str	x8, [x20]
100a47380:     	ldr	x25, [sp, #0x80]
100a47384:     	ldr	x26, [sp, #0x70]
100a47388:     	b.ne	0x100a4739c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1178>
100a4738c:     	ldr	x8, [x20, #0x8]
100a47390:     	ldr	x8, [x8, #0x30]
100a47394:     	mov	x0, x20
100a47398:     	blr	x8
100a4739c:     	cbz	x25, 0x100a482ec <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x20c8>
100a473a0:     	mov	x0, x25
100a473a4:     	mov	x1, x24
100a473a8:     	mov	x2, x27
100a473ac:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a473b0:     	mov	x20, x0
100a473b4:     	ldr	x8, [x27]
100a473b8:     	subs	x8, x8, #0x1
100a473bc:     	str	x8, [x27]
100a473c0:     	b.ne	0x100a473d4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x11b0>
100a473c4:     	ldr	x8, [x27, #0x8]
100a473c8:     	ldr	x8, [x8, #0x30]
100a473cc:     	mov	x0, x27
100a473d0:     	blr	x8
100a473d4:     	cbnz	w20, 0x100a4842c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2208>
100a473d8:     	ldr	x20, [x21, #0x10]
100a473dc:     	ldr	x8, [x20, #0x28]
100a473e0:     	add	x8, x8, #0x160
100a473e4:     	ldar	w8, [x8]
100a473e8:     	cbnz	w8, 0x100a473f8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x11d4>
100a473ec:     	add	x8, x20, #0x78
100a473f0:     	ldar	w8, [x8]
100a473f4:     	cbz	w8, 0x100a47408 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x11e4>
100a473f8:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100a473fc:     	tbz	w0, #0x1f, 0x100a47408 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x11e4>
100a47400:     	ldur	x8, [x21, #0x60]
100a47404:     	cbnz	x8, 0x100a48624 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2400>
100a47408:     	add	x8, x20, #0x68
100a4740c:     	ldar	w8, [x8]
100a47410:     	cbz	w8, 0x100a47420 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x11fc>
100a47414:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100a47418:     	mov	x0, x21
100a4741c:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100a47420:     	ldr	x1, [x21, #0x90]
100a47424:     	mov	x25, x24
100a47428:     	ldr	x28, [sp, #0x98]
100a4742c:     	str	x24, [sp, #0xb0]
100a47430:     	ldr	x20, [sp, #0xc0]
100a47434:     	cbz	x1, 0x100a47100 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xedc>
100a47438:     	b	0x100a4896c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2748>
100a4743c:     	mov	x20, #0x0               ; =0
100a47440:     	ldr	x21, [sp, #0xb8]
100a47444:     	ldr	x24, [sp, #0x90]
100a47448:     	ldr	x8, [x28]
100a4744c:     	subs	x8, x8, #0x1
100a47450:     	str	x8, [x28]
100a47454:     	b.ne	0x100a472e4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x10c0>
100a47458:     	b	0x100a47330 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x110c>
100a4745c:     	mov	x0, x21
100a47460:     	bl	0x100a400bc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a47464:     	tbz	w0, #0x0, 0x100a48880 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x265c>
100a47468:     	cbz	x25, 0x100a4748c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1268>
100a4746c:     	ldr	x8, [x25]
100a47470:     	subs	x8, x8, #0x1
100a47474:     	str	x8, [x25]
100a47478:     	b.ne	0x100a4748c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1268>
100a4747c:     	ldr	x8, [x25, #0x8]
100a47480:     	ldr	x8, [x8, #0x30]
100a47484:     	mov	x0, x25
100a47488:     	blr	x8
100a4748c:     	ldr	x8, [x26]
100a47490:     	subs	x8, x8, #0x1
100a47494:     	str	x8, [x26]
100a47498:     	b.ne	0x100a474ac <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1288>
100a4749c:     	ldr	x8, [x26, #0x8]
100a474a0:     	ldr	x8, [x8, #0x30]
100a474a4:     	mov	x0, x26
100a474a8:     	blr	x8
100a474ac:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a474b0:     	ldr	x0, [x8, #0x770]
100a474b4:     	bl	0x100a401d4 <_MAKE_ITERATOR_INFALLIBLE>
100a474b8:     	mov	x20, x0
100a474bc:     	mov	x26, #0x0               ; =0
100a474c0:     	str	x28, [sp, #0x90]
100a474c4:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a474c8:     	ldr	x28, [x28, #0x3a0]
100a474cc:     	b	0x100a474e0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x12bc>
100a474d0:     	ldr	x1, [x21, #0x90]
100a474d4:     	mov	x26, x25
100a474d8:     	str	x25, [sp, #0xb0]
100a474dc:     	cbnz	x1, 0x100a48cc0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2a9c>
100a474e0:     	ldr	x8, [x20, #0x8]
100a474e4:     	ldr	x8, [x8, #0xe0]
100a474e8:     	mov	x0, x20
100a474ec:     	blr	x8
100a474f0:     	cbz	x0, 0x100a477b0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x158c>
100a474f4:     	mov	x25, x0
100a474f8:     	ldr	x0, [sp, #0xb0]
100a474fc:     	cbz	x26, 0x100a47524 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1300>
100a47500:     	ldr	x8, [x26]
100a47504:     	subs	x8, x8, #0x1
100a47508:     	str	x8, [x26]
100a4750c:     	b.ne	0x100a47524 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1300>
100a47510:     	ldr	x8, [x26, #0x8]
100a47514:     	ldr	x8, [x8, #0x30]
100a47518:     	mov	x0, x26
100a4751c:     	blr	x8
100a47520:     	ldr	x0, [sp, #0xb0]
100a47524:     	ldr	x8, [x25]
100a47528:     	add	x8, x8, #0x1
100a4752c:     	str	x8, [x25]
100a47530:     	cbz	x0, 0x100a47550 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x132c>
100a47534:     	ldr	x8, [x0]
100a47538:     	subs	x8, x8, #0x1
100a4753c:     	str	x8, [x0]
100a47540:     	b.ne	0x100a47550 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x132c>
100a47544:     	ldr	x8, [x0, #0x8]
100a47548:     	ldr	x8, [x8, #0x30]
100a4754c:     	blr	x8
100a47550:     	mov	x0, x21
100a47554:     	ldr	x1, [sp, #0x88]
100a47558:     	mov	x2, x25
100a4755c:     	bl	0x100a3fe54 <_LOOKUP_SUBSCRIPT>
100a47560:     	cbz	x0, 0x100a48604 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x23e0>
100a47564:     	cmp	x0, x28
100a47568:     	b.eq	0x100a4761c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x13f8>
100a4756c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a47570:     	ldr	x8, [x8, #0x380]
100a47574:     	cmp	x0, x8
100a47578:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4757c:     	ldr	x8, [x8, #0x388]
100a47580:     	ccmp	x0, x8, #0x4, ne
100a47584:     	b.ne	0x100a475a0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x137c>
100a47588:     	mov	w27, #0x1               ; =1
100a4758c:     	ldr	x8, [x0]
100a47590:     	subs	x8, x8, #0x1
100a47594:     	str	x8, [x0]
100a47598:     	b.ne	0x100a4763c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1418>
100a4759c:     	b	0x100a47630 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x140c>
100a475a0:     	ldr	x8, [x0, #0x8]
100a475a4:     	ldr	x9, [x8, #0x60]
100a475a8:     	cbz	x9, 0x100a475c4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x13a0>
100a475ac:     	ldr	x9, [x9, #0x48]
100a475b0:     	cbz	x9, 0x100a475c4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x13a0>
100a475b4:     	mov	x26, x0
100a475b8:     	blr	x9
100a475bc:     	sxtw	x0, w0
100a475c0:     	b	0x100a475f8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x13d4>
100a475c4:     	ldr	x9, [x8, #0x70]
100a475c8:     	cbz	x9, 0x100a475e0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x13bc>
100a475cc:     	ldr	x9, [x9]
100a475d0:     	cbz	x9, 0x100a475e0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x13bc>
100a475d4:     	mov	x26, x0
100a475d8:     	blr	x9
100a475dc:     	b	0x100a475f8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x13d4>
100a475e0:     	ldr	x8, [x8, #0x68]
100a475e4:     	cbz	x8, 0x100a4761c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x13f8>
100a475e8:     	ldr	x8, [x8]
100a475ec:     	cbz	x8, 0x100a4761c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x13f8>
100a475f0:     	mov	x26, x0
100a475f4:     	blr	x8
100a475f8:     	cmp	x0, #0x0
100a475fc:     	b.le	0x100a47790 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x156c>
100a47600:     	mov	w27, #0x0               ; =0
100a47604:     	mov	x0, x26
100a47608:     	ldr	x8, [x26]
100a4760c:     	subs	x8, x8, #0x1
100a47610:     	str	x8, [x26]
100a47614:     	b.ne	0x100a4763c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1418>
100a47618:     	b	0x100a47630 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x140c>
100a4761c:     	mov	w27, #0x0               ; =0
100a47620:     	ldr	x8, [x0]
100a47624:     	subs	x8, x8, #0x1
100a47628:     	str	x8, [x0]
100a4762c:     	b.ne	0x100a4763c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1418>
100a47630:     	ldr	x8, [x0, #0x8]
100a47634:     	ldr	x8, [x8, #0x30]
100a47638:     	blr	x8
100a4763c:     	tbnz	w27, #0x0, 0x100a47744 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1520>
100a47640:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a47644:     	add	x8, x8, #0xf78
100a47648:     	ldr	x27, [x8, #0x298]
100a4764c:     	adrp	x24, 0x10260f000 <__MergedGlobals.122+0x600>
100a47650:     	add	x24, x24, #0x8f8
100a47654:     	ldr	x28, [x24]
100a47658:     	mov	w0, #0x3                ; =3
100a4765c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a47660:     	mov	x26, x0
100a47664:     	mov	x1, x27
100a47668:     	mov	x2, x28
100a4766c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47670:     	ldp	x27, x1, [x24, #0x8]
100a47674:     	mov	x0, x21
100a47678:     	bl	0x10240e0dc <_DICT_COPY>
100a4767c:     	mov	x28, x0
100a47680:     	mov	x0, x26
100a47684:     	mov	x1, x27
100a47688:     	mov	x2, x28
100a4768c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47690:     	ldr	x8, [x28]
100a47694:     	subs	x8, x8, #0x1
100a47698:     	str	x8, [x28]
100a4769c:     	b.ne	0x100a476b0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x148c>
100a476a0:     	ldr	x8, [x28, #0x8]
100a476a4:     	ldr	x8, [x8, #0x30]
100a476a8:     	mov	x0, x28
100a476ac:     	blr	x8
100a476b0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a476b4:     	ldr	x28, [x8, #0x910]
100a476b8:     	mov	x0, x21
100a476bc:     	ldr	x1, [sp, #0x88]
100a476c0:     	mov	x2, x25
100a476c4:     	bl	0x100a3fe54 <_LOOKUP_SUBSCRIPT>
100a476c8:     	cbz	x0, 0x100a48640 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x241c>
100a476cc:     	mov	x27, x0
100a476d0:     	mov	x0, x26
100a476d4:     	mov	x1, x28
100a476d8:     	mov	x2, x27
100a476dc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a476e0:     	ldr	x8, [x27]
100a476e4:     	subs	x8, x8, #0x1
100a476e8:     	str	x8, [x27]
100a476ec:     	b.ne	0x100a47700 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x14dc>
100a476f0:     	ldr	x8, [x27, #0x8]
100a476f4:     	ldr	x8, [x8, #0x30]
100a476f8:     	mov	x0, x27
100a476fc:     	blr	x8
100a47700:     	ldr	x0, [sp, #0x80]
100a47704:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a47708:     	ldr	x28, [x28, #0x3a0]
100a4770c:     	cbz	x0, 0x100a48670 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x244c>
100a47710:     	mov	x1, x25
100a47714:     	mov	x2, x26
100a47718:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a4771c:     	mov	x27, x0
100a47720:     	ldr	x8, [x26]
100a47724:     	subs	x8, x8, #0x1
100a47728:     	str	x8, [x26]
100a4772c:     	b.ne	0x100a47740 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x151c>
100a47730:     	ldr	x8, [x26, #0x8]
100a47734:     	ldr	x8, [x8, #0x30]
100a47738:     	mov	x0, x26
100a4773c:     	blr	x8
100a47740:     	cbnz	w27, 0x100a486f0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x24cc>
100a47744:     	ldr	x26, [x21, #0x10]
100a47748:     	ldr	x8, [x26, #0x28]
100a4774c:     	add	x8, x8, #0x160
100a47750:     	ldar	w8, [x8]
100a47754:     	cbnz	w8, 0x100a47764 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1540>
100a47758:     	add	x8, x26, #0x78
100a4775c:     	ldar	w8, [x8]
100a47760:     	cbz	w8, 0x100a47774 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1550>
100a47764:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100a47768:     	tbz	w0, #0x1f, 0x100a47774 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1550>
100a4776c:     	ldur	x8, [x21, #0x60]
100a47770:     	cbnz	x8, 0x100a48710 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x24ec>
100a47774:     	add	x8, x26, #0x68
100a47778:     	ldar	w8, [x8]
100a4777c:     	cbz	w8, 0x100a474d0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x12ac>
100a47780:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100a47784:     	mov	x0, x21
100a47788:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100a4778c:     	b	0x100a474d0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x12ac>
100a47790:     	cbnz	x0, 0x100a48930 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x270c>
100a47794:     	mov	w27, #0x1               ; =1
100a47798:     	mov	x0, x26
100a4779c:     	ldr	x8, [x26]
100a477a0:     	subs	x8, x8, #0x1
100a477a4:     	str	x8, [x26]
100a477a8:     	b.ne	0x100a4763c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1418>
100a477ac:     	b	0x100a47630 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x140c>
100a477b0:     	mov	x0, x21
100a477b4:     	bl	0x100a400bc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a477b8:     	tbz	w0, #0x0, 0x100a48984 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2760>
100a477bc:     	cbz	x26, 0x100a477e0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x15bc>
100a477c0:     	ldr	x8, [x26]
100a477c4:     	subs	x8, x8, #0x1
100a477c8:     	str	x8, [x26]
100a477cc:     	b.ne	0x100a477e0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x15bc>
100a477d0:     	ldr	x8, [x26, #0x8]
100a477d4:     	ldr	x8, [x8, #0x30]
100a477d8:     	mov	x0, x26
100a477dc:     	blr	x8
100a477e0:     	ldr	x8, [x20]
100a477e4:     	subs	x8, x8, #0x1
100a477e8:     	str	x8, [x20]
100a477ec:     	b.ne	0x100a47800 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x15dc>
100a477f0:     	ldr	x8, [x20, #0x8]
100a477f4:     	ldr	x8, [x8, #0x30]
100a477f8:     	mov	x0, x20
100a477fc:     	blr	x8
100a47800:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a47804:     	add	x8, x8, #0x918
100a47808:     	ldp	x25, x1, [x8]
100a4780c:     	ldr	x0, [sp, #0xb8]
100a47810:     	bl	0x1024129d4 <_MAKE_LIST1>
100a47814:     	mov	x20, x0
100a47818:     	mov	w0, #0x8                ; =8
100a4781c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a47820:     	str	x0, [sp, #0x98]
100a47824:     	mov	x1, x25
100a47828:     	mov	x2, x20
100a4782c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47830:     	ldr	x8, [x20]
100a47834:     	subs	x8, x8, #0x1
100a47838:     	str	x8, [x20]
100a4783c:     	b.ne	0x100a47850 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x162c>
100a47840:     	ldr	x8, [x20, #0x8]
100a47844:     	ldr	x8, [x8, #0x30]
100a47848:     	mov	x0, x20
100a4784c:     	blr	x8
100a47850:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a47854:     	add	x8, x8, #0x778
100a47858:     	ldr	x20, [x8, #0x1b0]
100a4785c:     	ldr	x2, [x8]
100a47860:     	ldr	x0, [sp, #0xb8]
100a47864:     	ldr	x1, [sp, #0x78]
100a47868:     	bl	0x100a3fe54 <_LOOKUP_SUBSCRIPT>
100a4786c:     	cbz	x0, 0x100a489c4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x27a0>
100a47870:     	mov	x26, x0
100a47874:     	ldr	x0, [sp, #0xb8]
100a47878:     	mov	w1, #0x1                ; =1
100a4787c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100a47880:     	mov	x25, x0
100a47884:     	ldr	x8, [x0, #0x18]
100a47888:     	str	x26, [x8]
100a4788c:     	ldr	x0, [sp, #0x98]
100a47890:     	mov	x1, x20
100a47894:     	mov	x2, x25
100a47898:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a4789c:     	ldr	x8, [x25]
100a478a0:     	subs	x8, x8, #0x1
100a478a4:     	str	x8, [x25]
100a478a8:     	b.ne	0x100a478bc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1698>
100a478ac:     	ldr	x8, [x25, #0x8]
100a478b0:     	ldr	x8, [x8, #0x30]
100a478b4:     	mov	x0, x25
100a478b8:     	blr	x8
100a478bc:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a478c0:     	add	x8, x8, #0x930
100a478c4:     	ldr	x25, [x8]
100a478c8:     	ldr	x1, [x8, #0x10]
100a478cc:     	ldr	x0, [sp, #0xa0]
100a478d0:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
100a478d4:     	cbz	x0, 0x100a489e8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x27c4>
100a478d8:     	mov	x20, x0
100a478dc:     	ldr	x0, [sp, #0x98]
100a478e0:     	mov	x1, x25
100a478e4:     	mov	x2, x20
100a478e8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a478ec:     	ldr	x8, [x20]
100a478f0:     	subs	x8, x8, #0x1
100a478f4:     	str	x8, [x20]
100a478f8:     	b.ne	0x100a4790c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x16e8>
100a478fc:     	ldr	x8, [x20, #0x8]
100a47900:     	ldr	x8, [x8, #0x30]
100a47904:     	mov	x0, x20
100a47908:     	blr	x8
100a4790c:     	adrp	x21, 0x10260f000 <__MergedGlobals.122+0x600>
100a47910:     	add	x21, x21, #0x948
100a47914:     	ldp	x1, x2, [x21]
100a47918:     	ldr	x0, [sp, #0x98]
100a4791c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47920:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a47924:     	add	x8, x8, #0xf78
100a47928:     	ldr	x26, [x8, #0x298]
100a4792c:     	ldp	x25, x27, [x21, #0x10]
100a47930:     	mov	w0, #0x3                ; =3
100a47934:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a47938:     	mov	x20, x0
100a4793c:     	mov	x1, x26
100a47940:     	mov	x2, x27
100a47944:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47948:     	ldp	x27, x1, [x21, #0x20]
100a4794c:     	ldr	x0, [sp, #0xb8]
100a47950:     	bl	0x1024129d4 <_MAKE_LIST1>
100a47954:     	mov	x26, x0
100a47958:     	mov	x0, x20
100a4795c:     	mov	x1, x27
100a47960:     	mov	x2, x26
100a47964:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47968:     	ldr	x8, [x26]
100a4796c:     	subs	x8, x8, #0x1
100a47970:     	str	x8, [x26]
100a47974:     	b.ne	0x100a47988 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1764>
100a47978:     	ldr	x8, [x26, #0x8]
100a4797c:     	ldr	x8, [x8, #0x30]
100a47980:     	mov	x0, x26
100a47984:     	blr	x8
100a47988:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4798c:     	ldr	x2, [x8, #0x8f0]
100a47990:     	ldr	x8, [sp, #0x80]
100a47994:     	cbz	x8, 0x100a48a0c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x27e8>
100a47998:     	mov	x0, x20
100a4799c:     	mov	x1, x2
100a479a0:     	ldr	x2, [sp, #0x80]
100a479a4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a479a8:     	ldr	x0, [sp, #0x98]
100a479ac:     	mov	x1, x25
100a479b0:     	mov	x2, x20
100a479b4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a479b8:     	ldr	x8, [x20]
100a479bc:     	subs	x8, x8, #0x1
100a479c0:     	str	x8, [x20]
100a479c4:     	b.ne	0x100a479d8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x17b4>
100a479c8:     	ldr	x8, [x20, #0x8]
100a479cc:     	ldr	x8, [x8, #0x30]
100a479d0:     	mov	x0, x20
100a479d4:     	blr	x8
100a479d8:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a479dc:     	add	x8, x8, #0x788
100a479e0:     	ldr	x25, [x8, #0x1f0]
100a479e4:     	ldr	x2, [x8]
100a479e8:     	ldr	x0, [sp, #0xb8]
100a479ec:     	ldr	x1, [sp, #0x78]
100a479f0:     	bl	0x100a3fe54 <_LOOKUP_SUBSCRIPT>
100a479f4:     	cbz	x0, 0x100a48a84 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2860>
100a479f8:     	mov	x20, x0
100a479fc:     	ldr	x0, [sp, #0x98]
100a47a00:     	mov	x1, x25
100a47a04:     	mov	x2, x20
100a47a08:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47a0c:     	ldr	x8, [x20]
100a47a10:     	subs	x8, x8, #0x1
100a47a14:     	str	x8, [x20]
100a47a18:     	b.ne	0x100a47a2c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1808>
100a47a1c:     	ldr	x8, [x20, #0x8]
100a47a20:     	ldr	x8, [x8, #0x30]
100a47a24:     	mov	x0, x20
100a47a28:     	blr	x8
100a47a2c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a47a30:     	add	x8, x8, #0x980
100a47a34:     	ldp	x25, x1, [x8]
100a47a38:     	ldr	x2, [x8, #0x10]
100a47a3c:     	ldr	x0, [sp, #0xb8]
100a47a40:     	bl	0x102412ae0 <_MAKE_LIST2>
100a47a44:     	mov	x20, x0
100a47a48:     	ldr	x0, [sp, #0x98]
100a47a4c:     	mov	x1, x25
100a47a50:     	mov	x2, x20
100a47a54:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47a58:     	ldr	x8, [x20]
100a47a5c:     	subs	x8, x8, #0x1
100a47a60:     	str	x8, [x20]
100a47a64:     	b.ne	0x100a47a78 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1854>
100a47a68:     	ldr	x8, [x20, #0x8]
100a47a6c:     	ldr	x8, [x8, #0x30]
100a47a70:     	mov	x0, x20
100a47a74:     	blr	x8
100a47a78:     	adrp	x21, 0x10260f000 <__MergedGlobals.122+0x600>
100a47a7c:     	add	x21, x21, #0x998
100a47a80:     	ldp	x25, x26, [x21]
100a47a84:     	ldr	x27, [x21, #0x10]
100a47a88:     	mov	w0, #0x7                ; =7
100a47a8c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a47a90:     	mov	x20, x0
100a47a94:     	mov	x1, x26
100a47a98:     	mov	x2, x27
100a47a9c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47aa0:     	ldp	x27, x1, [x21, #0x18]
100a47aa4:     	ldr	x0, [sp, #0xa0]
100a47aa8:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
100a47aac:     	cbz	x0, 0x100a48aa8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2884>
100a47ab0:     	mov	x26, x0
100a47ab4:     	mov	x0, x20
100a47ab8:     	mov	x1, x27
100a47abc:     	mov	x2, x26
100a47ac0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47ac4:     	ldr	x8, [x26]
100a47ac8:     	subs	x8, x8, #0x1
100a47acc:     	str	x8, [x26]
100a47ad0:     	b.ne	0x100a47ae4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x18c0>
100a47ad4:     	ldr	x8, [x26, #0x8]
100a47ad8:     	ldr	x8, [x8, #0x30]
100a47adc:     	mov	x0, x26
100a47ae0:     	blr	x8
100a47ae4:     	adrp	x21, 0x10260f000 <__MergedGlobals.122+0x600>
100a47ae8:     	add	x21, x21, #0x988
100a47aec:     	ldp	x1, x2, [x21, #0x38]
100a47af0:     	mov	x0, x20
100a47af4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47af8:     	ldr	x27, [x21, #0x48]
100a47afc:     	ldp	x1, x2, [x21]
100a47b00:     	ldr	x0, [sp, #0xb8]
100a47b04:     	bl	0x102412ae0 <_MAKE_LIST2>
100a47b08:     	mov	x26, x0
100a47b0c:     	mov	x0, x20
100a47b10:     	mov	x1, x27
100a47b14:     	mov	x2, x26
100a47b18:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47b1c:     	ldr	x8, [x26]
100a47b20:     	subs	x8, x8, #0x1
100a47b24:     	str	x8, [x26]
100a47b28:     	b.ne	0x100a47b3c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1918>
100a47b2c:     	ldr	x8, [x26, #0x8]
100a47b30:     	ldr	x8, [x8, #0x30]
100a47b34:     	mov	x0, x26
100a47b38:     	blr	x8
100a47b3c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a47b40:     	add	x8, x8, #0x9d8
100a47b44:     	ldp	x27, x1, [x8]
100a47b48:     	ldr	x2, [x8, #0x10]
100a47b4c:     	ldr	x0, [sp, #0xb8]
100a47b50:     	bl	0x102412ae0 <_MAKE_LIST2>
100a47b54:     	mov	x26, x0
100a47b58:     	mov	x0, x20
100a47b5c:     	mov	x1, x27
100a47b60:     	mov	x2, x26
100a47b64:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47b68:     	ldr	x8, [x26]
100a47b6c:     	subs	x8, x8, #0x1
100a47b70:     	str	x8, [x26]
100a47b74:     	b.ne	0x100a47b88 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1964>
100a47b78:     	ldr	x8, [x26, #0x8]
100a47b7c:     	ldr	x8, [x8, #0x30]
100a47b80:     	mov	x0, x26
100a47b84:     	blr	x8
100a47b88:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a47b8c:     	add	x8, x8, #0x9f0
100a47b90:     	ldp	x27, x1, [x8]
100a47b94:     	ldr	x2, [x8, #0x10]
100a47b98:     	ldr	x0, [sp, #0xb8]
100a47b9c:     	bl	0x102412ae0 <_MAKE_LIST2>
100a47ba0:     	mov	x26, x0
100a47ba4:     	mov	x0, x20
100a47ba8:     	mov	x1, x27
100a47bac:     	mov	x2, x26
100a47bb0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47bb4:     	ldr	x8, [x26]
100a47bb8:     	subs	x8, x8, #0x1
100a47bbc:     	str	x8, [x26]
100a47bc0:     	b.ne	0x100a47bd4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x19b0>
100a47bc4:     	ldr	x8, [x26, #0x8]
100a47bc8:     	ldr	x8, [x8, #0x30]
100a47bcc:     	mov	x0, x26
100a47bd0:     	blr	x8
100a47bd4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a47bd8:     	add	x8, x8, #0xa08
100a47bdc:     	ldp	x27, x1, [x8]
100a47be0:     	ldr	x0, [sp, #0xb8]
100a47be4:     	bl	0x1024129d4 <_MAKE_LIST1>
100a47be8:     	mov	x26, x0
100a47bec:     	mov	x0, x20
100a47bf0:     	mov	x1, x27
100a47bf4:     	mov	x2, x26
100a47bf8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47bfc:     	ldr	x8, [x26]
100a47c00:     	subs	x8, x8, #0x1
100a47c04:     	str	x8, [x26]
100a47c08:     	b.ne	0x100a47c1c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x19f8>
100a47c0c:     	ldr	x8, [x26, #0x8]
100a47c10:     	ldr	x8, [x8, #0x30]
100a47c14:     	mov	x0, x26
100a47c18:     	blr	x8
100a47c1c:     	ldr	x0, [sp, #0x98]
100a47c20:     	mov	x1, x25
100a47c24:     	mov	x2, x20
100a47c28:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47c2c:     	ldr	x8, [x20]
100a47c30:     	subs	x8, x8, #0x1
100a47c34:     	str	x8, [x20]
100a47c38:     	b.ne	0x100a47c4c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1a28>
100a47c3c:     	ldr	x8, [x20, #0x8]
100a47c40:     	ldr	x8, [x8, #0x30]
100a47c44:     	mov	x0, x20
100a47c48:     	blr	x8
100a47c4c:     	ldr	x8, [sp, #0xc0]
100a47c50:     	cbz	x8, 0x100a47c78 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1a54>
100a47c54:     	ldr	x9, [sp, #0xc0]
100a47c58:     	ldr	x8, [x9]
100a47c5c:     	subs	x8, x8, #0x1
100a47c60:     	str	x8, [x9]
100a47c64:     	b.ne	0x100a47c78 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1a54>
100a47c68:     	ldr	x0, [sp, #0xc0]
100a47c6c:     	ldr	x8, [x0, #0x8]
100a47c70:     	ldr	x8, [x8, #0x30]
100a47c74:     	blr	x8
100a47c78:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a47c7c:     	ldr	x0, [x8, #0xa18]
100a47c80:     	bl	0x100a401d4 <_MAKE_ITERATOR_INFALLIBLE>
100a47c84:     	mov	x20, x0
100a47c88:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100a47c8c:     	stp	x0, x22, [x29, #-0x80]
100a47c90:     	ldr	x8, [x22]
100a47c94:     	add	x8, x8, #0x1
100a47c98:     	str	x8, [x22]
100a47c9c:     	sub	x0, x29, #0x80
100a47ca0:     	bl	0x100a48d50 <_MAKE_GENERATOR_backend$services$custom_provider_video_contracts$$$function__8_video_profiles$$$genexpr__3_genexpr>
100a47ca4:     	mov	x25, x0
100a47ca8:     	ldr	x8, [x20]
100a47cac:     	subs	x8, x8, #0x1
100a47cb0:     	str	x8, [x20]
100a47cb4:     	b.ne	0x100a47cc8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1aa4>
100a47cb8:     	ldr	x8, [x20, #0x8]
100a47cbc:     	ldr	x8, [x8, #0x30]
100a47cc0:     	mov	x0, x20
100a47cc4:     	blr	x8
100a47cc8:     	ldr	x0, [sp, #0xb8]
100a47ccc:     	mov	x1, x25
100a47cd0:     	bl	0x10256f960 <_BUILTIN_ALL>
100a47cd4:     	mov	x20, x0
100a47cd8:     	ldr	x8, [x25]
100a47cdc:     	subs	x8, x8, #0x1
100a47ce0:     	str	x8, [x25]
100a47ce4:     	b.ne	0x100a47cf8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1ad4>
100a47ce8:     	ldr	x8, [x25, #0x8]
100a47cec:     	ldr	x8, [x8, #0x30]
100a47cf0:     	mov	x0, x25
100a47cf4:     	blr	x8
100a47cf8:     	cbz	x20, 0x100a48b24 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2900>
100a47cfc:     	mov	x0, x20
100a47d00:     	bl	0x100a3ace4 <_CHECK_IF_TRUE>
100a47d04:     	mov	x25, x0
100a47d08:     	ldr	x8, [x20]
100a47d0c:     	subs	x8, x8, #0x1
100a47d10:     	str	x8, [x20]
100a47d14:     	b.ne	0x100a47d28 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1b04>
100a47d18:     	ldr	x8, [x20, #0x8]
100a47d1c:     	ldr	x8, [x8, #0x30]
100a47d20:     	mov	x0, x20
100a47d24:     	blr	x8
100a47d28:     	cmp	w25, #0x1
100a47d2c:     	b.ne	0x100a480d4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1eb0>
100a47d30:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a47d34:     	add	x8, x8, #0x930
100a47d38:     	ldr	x25, [x8]
100a47d3c:     	ldr	x1, [x8, #0xf0]
100a47d40:     	ldr	x0, [sp, #0xa0]
100a47d44:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
100a47d48:     	cbz	x0, 0x100a48cd8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2ab4>
100a47d4c:     	mov	x20, x0
100a47d50:     	mov	w0, #0x7                ; =7
100a47d54:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a47d58:     	str	x0, [sp, #0xc0]
100a47d5c:     	mov	x1, x25
100a47d60:     	mov	x2, x20
100a47d64:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47d68:     	ldr	x8, [x20]
100a47d6c:     	subs	x8, x8, #0x1
100a47d70:     	str	x8, [x20]
100a47d74:     	b.ne	0x100a47d88 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1b64>
100a47d78:     	ldr	x8, [x20, #0x8]
100a47d7c:     	ldr	x8, [x8, #0x30]
100a47d80:     	mov	x0, x20
100a47d84:     	blr	x8
100a47d88:     	adrp	x20, 0x10260f000 <__MergedGlobals.122+0x600>
100a47d8c:     	add	x20, x20, #0x920
100a47d90:     	ldp	x1, x2, [x20, #0x28]
100a47d94:     	ldr	x21, [sp, #0xc0]
100a47d98:     	mov	x0, x21
100a47d9c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47da0:     	ldr	x1, [x20, #0x108]
100a47da4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a47da8:     	add	x8, x8, #0xf78
100a47dac:     	ldr	x2, [x8, #0x258]
100a47db0:     	mov	x0, x21
100a47db4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47db8:     	ldr	x1, [x20, #0x110]
100a47dbc:     	ldr	x2, [x20, #0x70]
100a47dc0:     	mov	x0, x21
100a47dc4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47dc8:     	ldr	x1, [x20]
100a47dcc:     	ldp	x25, x2, [x20, #0x118]
100a47dd0:     	ldr	x0, [sp, #0xb8]
100a47dd4:     	bl	0x102412ae0 <_MAKE_LIST2>
100a47dd8:     	mov	x20, x0
100a47ddc:     	mov	x0, x21
100a47de0:     	mov	x1, x25
100a47de4:     	mov	x2, x20
100a47de8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47dec:     	ldr	x8, [x20]
100a47df0:     	subs	x8, x8, #0x1
100a47df4:     	str	x8, [x20]
100a47df8:     	b.ne	0x100a47e0c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1be8>
100a47dfc:     	ldr	x8, [x20, #0x8]
100a47e00:     	ldr	x8, [x8, #0x30]
100a47e04:     	mov	x0, x20
100a47e08:     	blr	x8
100a47e0c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a47e10:     	add	x8, x8, #0x778
100a47e14:     	ldr	x20, [x8, #0x2d0]
100a47e18:     	ldr	x27, [x8]
100a47e1c:     	ldr	x0, [sp, #0xb8]
100a47e20:     	ldr	x1, [sp, #0x78]
100a47e24:     	mov	x2, x27
100a47e28:     	bl	0x100a3fe54 <_LOOKUP_SUBSCRIPT>
100a47e2c:     	cbz	x0, 0x100a48d0c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2ae8>
100a47e30:     	mov	x26, x0
100a47e34:     	mov	w0, #0x2                ; =2
100a47e38:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a47e3c:     	mov	x25, x0
100a47e40:     	mov	x1, x27
100a47e44:     	mov	x2, x26
100a47e48:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47e4c:     	ldr	x8, [x26]
100a47e50:     	subs	x8, x8, #0x1
100a47e54:     	str	x8, [x26]
100a47e58:     	b.ne	0x100a47e6c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1c48>
100a47e5c:     	ldr	x8, [x26, #0x8]
100a47e60:     	ldr	x8, [x8, #0x30]
100a47e64:     	mov	x0, x26
100a47e68:     	blr	x8
100a47e6c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a47e70:     	add	x8, x8, #0x920
100a47e74:     	ldr	x1, [x8, #0x130]
100a47e78:     	ldr	x2, [x8]
100a47e7c:     	mov	x0, x25
100a47e80:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47e84:     	ldr	x0, [sp, #0xc0]
100a47e88:     	mov	x1, x20
100a47e8c:     	mov	x2, x25
100a47e90:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47e94:     	ldr	x8, [x25]
100a47e98:     	subs	x8, x8, #0x1
100a47e9c:     	str	x8, [x25]
100a47ea0:     	b.ne	0x100a47eb4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1c90>
100a47ea4:     	ldr	x8, [x25, #0x8]
100a47ea8:     	ldr	x8, [x8, #0x30]
100a47eac:     	mov	x0, x25
100a47eb0:     	blr	x8
100a47eb4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a47eb8:     	add	x8, x8, #0xa58
100a47ebc:     	ldp	x9, x0, [x8]
100a47ec0:     	str	x9, [sp, #0x70]
100a47ec4:     	bl	0x100a401d4 <_MAKE_ITERATOR_INFALLIBLE>
100a47ec8:     	mov	x27, x0
100a47ecc:     	ldr	x21, [sp, #0xb8]
100a47ed0:     	mov	x0, x21
100a47ed4:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a47ed8:     	mov	x24, x0
100a47edc:     	mov	x20, #0x0               ; =0
100a47ee0:     	adrp	x28, 0x10260f000 <__MergedGlobals.122+0x600>
100a47ee4:     	ldr	x8, [x27, #0x8]
100a47ee8:     	ldr	x8, [x8, #0xe0]
100a47eec:     	mov	x0, x27
100a47ef0:     	blr	x8
100a47ef4:     	cbz	x0, 0x100a47fb8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1d94>
100a47ef8:     	mov	x26, x0
100a47efc:     	cbz	x20, 0x100a47f50 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1d2c>
100a47f00:     	ldr	x8, [x20]
100a47f04:     	subs	x8, x8, #0x1
100a47f08:     	str	x8, [x20]
100a47f0c:     	b.ne	0x100a47f20 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1cfc>
100a47f10:     	ldr	x8, [x20, #0x8]
100a47f14:     	ldr	x8, [x8, #0x30]
100a47f18:     	mov	x0, x20
100a47f1c:     	blr	x8
100a47f20:     	ldr	x8, [x26]
100a47f24:     	add	x8, x8, #0x1
100a47f28:     	str	x8, [x26]
100a47f2c:     	ldr	x8, [x20]
100a47f30:     	subs	x8, x8, #0x1
100a47f34:     	str	x8, [x20]
100a47f38:     	b.ne	0x100a47f5c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1d38>
100a47f3c:     	ldr	x8, [x20, #0x8]
100a47f40:     	ldr	x8, [x8, #0x30]
100a47f44:     	mov	x0, x20
100a47f48:     	blr	x8
100a47f4c:     	b	0x100a47f5c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1d38>
100a47f50:     	ldr	x8, [x26]
100a47f54:     	add	x8, x8, #0x1
100a47f58:     	str	x8, [x26]
100a47f5c:     	ldr	x1, [x28, #0xa68]
100a47f60:     	mov	x0, x21
100a47f64:     	bl	0x10240e0dc <_DICT_COPY>
100a47f68:     	mov	x25, x0
100a47f6c:     	mov	x0, x24
100a47f70:     	mov	x1, x26
100a47f74:     	mov	x2, x25
100a47f78:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a47f7c:     	mov	x20, x0
100a47f80:     	ldr	x8, [x25]
100a47f84:     	subs	x8, x8, #0x1
100a47f88:     	str	x8, [x25]
100a47f8c:     	b.ne	0x100a47fa0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1d7c>
100a47f90:     	ldr	x8, [x25, #0x8]
100a47f94:     	ldr	x8, [x8, #0x30]
100a47f98:     	mov	x0, x25
100a47f9c:     	blr	x8
100a47fa0:     	cbnz	w20, 0x100a48730 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x250c>
100a47fa4:     	mov	x0, x21
100a47fa8:     	bl	0x100a40320 <_CONSIDER_THREADING>
100a47fac:     	mov	x20, x26
100a47fb0:     	tbnz	w0, #0x0, 0x100a47ee4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1cc0>
100a47fb4:     	b	0x100a48730 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x250c>
100a47fb8:     	mov	x0, x21
100a47fbc:     	bl	0x100a400bc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a47fc0:     	tbz	w0, #0x0, 0x100a48d40 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2b1c>
100a47fc4:     	ldr	x8, [x24]
100a47fc8:     	add	x8, x8, #0x1
100a47fcc:     	str	x8, [x24]
100a47fd0:     	ldr	x8, [x27]
100a47fd4:     	subs	x8, x8, #0x1
100a47fd8:     	str	x8, [x27]
100a47fdc:     	b.eq	0x100a47ff8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1dd4>
100a47fe0:     	ldr	x8, [x24]
100a47fe4:     	subs	x8, x8, #0x1
100a47fe8:     	str	x8, [x24]
100a47fec:     	b.eq	0x100a48018 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1df4>
100a47ff0:     	cbnz	x20, 0x100a4802c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1e08>
100a47ff4:     	b	0x100a4806c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1e48>
100a47ff8:     	ldr	x8, [x27, #0x8]
100a47ffc:     	ldr	x8, [x8, #0x30]
100a48000:     	mov	x0, x27
100a48004:     	blr	x8
100a48008:     	ldr	x8, [x24]
100a4800c:     	subs	x8, x8, #0x1
100a48010:     	str	x8, [x24]
100a48014:     	b.ne	0x100a47ff0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1dcc>
100a48018:     	mov	x0, x24
100a4801c:     	ldr	x8, [x24, #0x8]
100a48020:     	ldr	x8, [x8, #0x30]
100a48024:     	blr	x8
100a48028:     	cbz	x20, 0x100a4806c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1e48>
100a4802c:     	ldr	x8, [x20]
100a48030:     	subs	x8, x8, #0x1
100a48034:     	str	x8, [x20]
100a48038:     	b.ne	0x100a48050 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1e2c>
100a4803c:     	ldr	x8, [x20, #0x8]
100a48040:     	ldr	x8, [x8, #0x30]
100a48044:     	mov	x0, x20
100a48048:     	blr	x8
100a4804c:     	ldr	x8, [x20]
100a48050:     	subs	x8, x8, #0x1
100a48054:     	str	x8, [x20]
100a48058:     	b.ne	0x100a4806c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1e48>
100a4805c:     	ldr	x8, [x20, #0x8]
100a48060:     	ldr	x8, [x8, #0x30]
100a48064:     	mov	x0, x20
100a48068:     	blr	x8
100a4806c:     	ldr	x0, [sp, #0xc0]
100a48070:     	ldr	x1, [sp, #0x70]
100a48074:     	mov	x2, x24
100a48078:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a4807c:     	ldr	x8, [x24]
100a48080:     	subs	x8, x8, #0x1
100a48084:     	str	x8, [x24]
100a48088:     	b.ne	0x100a4809c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1e78>
100a4808c:     	ldr	x8, [x24, #0x8]
100a48090:     	ldr	x8, [x8, #0x30]
100a48094:     	mov	x0, x24
100a48098:     	blr	x8
100a4809c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a480a0:     	ldr	x1, [x8, #0xa70]
100a480a4:     	ldr	x0, [sp, #0x98]
100a480a8:     	ldr	x20, [sp, #0xc0]
100a480ac:     	mov	x2, x20
100a480b0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a480b4:     	ldr	x8, [x20]
100a480b8:     	subs	x8, x8, #0x1
100a480bc:     	str	x8, [x20]
100a480c0:     	b.ne	0x100a480d4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1eb0>
100a480c4:     	ldr	x0, [sp, #0xc0]
100a480c8:     	ldr	x8, [x0, #0x8]
100a480cc:     	ldr	x8, [x8, #0x30]
100a480d0:     	blr	x8
100a480d4:     	ldr	x8, [sp, #0xc8]
100a480d8:     	cbz	x8, 0x100a48c64 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2a40>
100a480dc:     	ldr	x0, [sp, #0xc8]
100a480e0:     	ldr	x25, [sp, #0x98]
100a480e4:     	mov	x1, x25
100a480e8:     	bl	0x102411a30 <_LIST_APPEND0>
100a480ec:     	ldr	x21, [sp, #0xb8]
100a480f0:     	mov	x0, x21
100a480f4:     	bl	0x100a40320 <_CONSIDER_THREADING>
100a480f8:     	ldp	x24, x26, [sp, #0x80]
100a480fc:     	ldr	x20, [sp, #0x78]
100a48100:     	ldr	x28, [sp, #0x90]
100a48104:     	ldr	x1, [sp, #0x68]
100a48108:     	tbnz	w0, #0x0, 0x100a46f08 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0xce4>
100a4810c:     	ldr	q0, [x21, #0x60]
100a48110:     	stur	q0, [x29, #-0xa0]
100a48114:     	ldr	x8, [x21, #0x70]
100a48118:     	stur	x8, [x29, #-0x90]
100a4811c:     	stp	xzr, xzr, [x21, #0x68]
100a48120:     	stur	xzr, [x21, #0x60]
100a48124:     	mov	w1, #0x7e               ; =126
100a48128:     	ldr	x11, [sp, #0xa0]
100a4812c:     	b	0x100a48d00 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2adc>
100a48130:     	str	xzr, [sp, #0xc0]
100a48134:     	mov	x28, #0x0               ; =0
100a48138:     	mov	x9, #0x0                ; =0
100a4813c:     	mov	x10, #0x0               ; =0
100a48140:     	mov	x12, #0x0               ; =0
100a48144:     	mov	x13, #0x0               ; =0
100a48148:     	ldr	q0, [x21, #0x60]
100a4814c:     	stur	q0, [x29, #-0xa0]
100a48150:     	ldr	x8, [x21, #0x70]
100a48154:     	stur	x8, [x29, #-0x90]
100a48158:     	stp	xzr, xzr, [x21, #0x68]
100a4815c:     	stur	xzr, [x21, #0x60]
100a48160:     	mov	w1, #0x7e               ; =126
100a48164:     	ldr	x11, [sp, #0xa0]
100a48168:     	b	0x100a46a74 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x850>
100a4816c:     	ldr	q0, [x21, #0x60]
100a48170:     	stur	q0, [x29, #-0xa0]
100a48174:     	ldr	x8, [x21, #0x70]
100a48178:     	stur	x8, [x29, #-0x90]
100a4817c:     	stp	xzr, xzr, [x21, #0x68]
100a48180:     	stur	xzr, [x21, #0x60]
100a48184:     	mov	w1, #0x83               ; =131
100a48188:     	ldr	x11, [sp, #0xa0]
100a4818c:     	ldr	x20, [sp, #0xc0]
100a48190:     	ldr	x0, [sp, #0x78]
100a48194:     	ldp	x24, x28, [sp, #0x90]
100a48198:     	b	0x100a48458 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2234>
100a4819c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a481a0:     	ldr	x1, [x8, #0x8b0]
100a481a4:     	bl	0x100a3aac0 <_GET_STRING_DICT_VALUE>
100a481a8:     	mov	x1, x0
100a481ac:     	b	0x100a481d8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1fb4>
100a481b0:     	adrp	x25, 0x10260f000 <__MergedGlobals.122+0x600>
100a481b4:     	add	x25, x25, #0x6a0
100a481b8:     	ldr	x1, [x25, #0x210]
100a481bc:     	ldr	x2, [x1, #0x18]
100a481c0:     	mov	x0, x20
100a481c4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a481c8:     	str	x0, [x25]
100a481cc:     	tbnz	x0, #0x3f, 0x100a481dc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1fb8>
100a481d0:     	add	x8, x24, x0, lsl #4
100a481d4:     	ldr	x1, [x8, #0x8]
100a481d8:     	cbnz	x1, 0x100a46908 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x6e4>
100a481dc:     	sub	x1, x29, #0xa0
100a481e0:     	sub	x2, x29, #0x80
100a481e4:     	mov	x0, x21
100a481e8:     	bl	0x1024b0bc8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles.cold.1>
100a481ec:     	tbz	w0, #0x0, 0x100a48210 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1fec>
100a481f0:     	stp	xzr, xzr, [sp, #0xc0]
100a481f4:     	mov	x28, #0x0               ; =0
100a481f8:     	mov	x9, #0x0                ; =0
100a481fc:     	mov	x10, #0x0               ; =0
100a48200:     	mov	x12, #0x0               ; =0
100a48204:     	mov	x13, #0x0               ; =0
100a48208:     	mov	x11, #0x0               ; =0
100a4820c:     	b	0x100a46a70 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x84c>
100a48210:     	ldur	x1, [x29, #-0x80]
100a48214:     	b	0x100a46908 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x6e4>
100a48218:     	ldur	x8, [x21, #0x60]
100a4821c:     	mov	w1, #0x82               ; =130
100a48220:     	ldr	x11, [sp, #0xa0]
100a48224:     	ldp	x9, x10, [x21, #0x68]
100a48228:     	stp	x8, x9, [x29, #-0xa0]
100a4822c:     	stur	x10, [x29, #-0x90]
100a48230:     	stp	xzr, xzr, [x21, #0x68]
100a48234:     	stur	xzr, [x21, #0x60]
100a48238:     	ldr	x0, [sp, #0x78]
100a4823c:     	ldr	x24, [sp, #0x90]
100a48240:     	b	0x100a48458 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2234>
100a48244:     	ldr	q0, [x21, #0x60]
100a48248:     	stur	q0, [x29, #-0xa0]
100a4824c:     	ldr	x8, [x21, #0x70]
100a48250:     	stur	x8, [x29, #-0x90]
100a48254:     	stp	xzr, xzr, [x21, #0x68]
100a48258:     	stur	xzr, [x21, #0x60]
100a4825c:     	b	0x100a482bc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2098>
100a48260:     	ldr	q0, [x21, #0x60]
100a48264:     	stur	q0, [x29, #-0xa0]
100a48268:     	ldr	x8, [x21, #0x70]
100a4826c:     	stur	x8, [x29, #-0x90]
100a48270:     	stp	xzr, xzr, [x21, #0x68]
100a48274:     	stur	xzr, [x21, #0x60]
100a48278:     	ldr	x8, [x28]
100a4827c:     	subs	x8, x8, #0x1
100a48280:     	str	x8, [x28]
100a48284:     	ldr	x26, [sp, #0x70]
100a48288:     	b.ne	0x100a482bc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2098>
100a4828c:     	ldr	x8, [x28, #0x8]
100a48290:     	ldr	x8, [x8, #0x30]
100a48294:     	mov	x0, x28
100a48298:     	blr	x8
100a4829c:     	b	0x100a482bc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2098>
100a482a0:     	ldr	q0, [x21, #0x60]
100a482a4:     	stur	q0, [x29, #-0xa0]
100a482a8:     	ldr	x8, [x21, #0x70]
100a482ac:     	stur	x8, [x29, #-0x90]
100a482b0:     	stp	xzr, xzr, [x21, #0x68]
100a482b4:     	stur	xzr, [x21, #0x60]
100a482b8:     	ldr	x26, [sp, #0x70]
100a482bc:     	ldr	x8, [x27]
100a482c0:     	subs	x8, x8, #0x1
100a482c4:     	str	x8, [x27]
100a482c8:     	ldr	x20, [sp, #0xc0]
100a482cc:     	b.ne	0x100a482e0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x20bc>
100a482d0:     	ldr	x8, [x27, #0x8]
100a482d4:     	ldr	x8, [x8, #0x30]
100a482d8:     	mov	x0, x27
100a482dc:     	blr	x8
100a482e0:     	mov	w1, #0x84               ; =132
100a482e4:     	ldr	x11, [sp, #0xa0]
100a482e8:     	b	0x100a48450 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x222c>
100a482ec:     	ldr	x8, [x27]
100a482f0:     	subs	x8, x8, #0x1
100a482f4:     	str	x8, [x27]
100a482f8:     	b.ne	0x100a4830c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x20e8>
100a482fc:     	ldr	x8, [x27, #0x8]
100a48300:     	ldr	x8, [x8, #0x30]
100a48304:     	mov	x0, x27
100a48308:     	blr	x8
100a4830c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a48310:     	ldr	x2, [x8, #0x8f0]
100a48314:     	sub	x1, x29, #0xa0
100a48318:     	mov	x0, x21
100a4831c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a48320:     	ldur	x8, [x29, #-0xa0]
100a48324:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a48328:     	ldr	x9, [x9, #0x388]
100a4832c:     	cmp	x8, x9
100a48330:     	b.eq	0x100a48350 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x212c>
100a48334:     	cbz	x8, 0x100a48350 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x212c>
100a48338:     	sub	x8, x29, #0xa0
100a4833c:     	sub	x1, x29, #0xa0
100a48340:     	orr	x2, x8, #0x8
100a48344:     	add	x3, x8, #0x10
100a48348:     	mov	x0, x21
100a4834c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a48350:     	mov	x8, #0x0                ; =0
100a48354:     	ldur	x20, [x29, #-0x98]
100a48358:     	ldr	x25, [x21, #0x140]
100a4835c:     	mov	w1, #0x83               ; =131
100a48360:     	cmp	x25, x20
100a48364:     	b.eq	0x100a485f0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x23cc>
100a48368:     	cbz	x25, 0x100a485f0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x23cc>
100a4836c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a48370:     	ldr	x9, [x9, #0x388]
100a48374:     	cmp	x25, x9
100a48378:     	b.eq	0x100a485f0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x23cc>
100a4837c:     	mov	x0, x25
100a48380:     	mov	x8, x0
100a48384:     	ldr	x0, [x0, #0x30]
100a48388:     	cbz	x0, 0x100a483b4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2190>
100a4838c:     	cmp	x0, x20
100a48390:     	b.ne	0x100a48380 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x215c>
100a48394:     	str	xzr, [x8, #0x30]
100a48398:     	ldr	x8, [x0]
100a4839c:     	subs	x8, x8, #0x1
100a483a0:     	str	x8, [x0]
100a483a4:     	b.ne	0x100a483b4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2190>
100a483a8:     	ldr	x8, [x0, #0x8]
100a483ac:     	ldr	x8, [x8, #0x30]
100a483b0:     	blr	x8
100a483b4:     	ldr	x8, [x25]
100a483b8:     	add	x8, x8, #0x1
100a483bc:     	str	x8, [x25]
100a483c0:     	ldr	x0, [x20, #0x30]
100a483c4:     	str	x25, [x20, #0x30]
100a483c8:     	cbz	x0, 0x100a483e8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x21c4>
100a483cc:     	ldr	x8, [x0]
100a483d0:     	subs	x8, x8, #0x1
100a483d4:     	str	x8, [x0]
100a483d8:     	b.ne	0x100a483e8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x21c4>
100a483dc:     	ldr	x8, [x0, #0x8]
100a483e0:     	ldr	x8, [x8, #0x30]
100a483e4:     	blr	x8
100a483e8:     	str	xzr, [sp, #0x80]
100a483ec:     	mov	w1, #0x83               ; =131
100a483f0:     	ldp	x8, x28, [sp, #0x90]
100a483f4:     	mov	x25, x8
100a483f8:     	str	x8, [sp, #0xb0]
100a483fc:     	ldur	q0, [x29, #-0xa0]
100a48400:     	stur	q0, [x29, #-0x80]
100a48404:     	ldur	x8, [x29, #-0x90]
100a48408:     	stur	x8, [x29, #-0x70]
100a4840c:     	stp	xzr, xzr, [x29, #-0x98]
100a48410:     	stur	xzr, [x29, #-0xa0]
100a48414:     	ldr	x24, [sp, #0xb0]
100a48418:     	ldr	x11, [sp, #0xa0]
100a4841c:     	ldr	x20, [sp, #0xc0]
100a48420:     	ldp	x26, x0, [sp, #0x70]
100a48424:     	cbnz	x25, 0x100a48474 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2250>
100a48428:     	b	0x100a484b4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2290>
100a4842c:     	ldr	q0, [x21, #0x60]
100a48430:     	stur	q0, [x29, #-0xa0]
100a48434:     	ldr	x8, [x21, #0x70]
100a48438:     	stur	x8, [x29, #-0x90]
100a4843c:     	stp	xzr, xzr, [x21, #0x68]
100a48440:     	stur	xzr, [x21, #0x60]
100a48444:     	mov	w1, #0x83               ; =131
100a48448:     	ldr	x11, [sp, #0xa0]
100a4844c:     	ldr	x20, [sp, #0xc0]
100a48450:     	ldr	x0, [sp, #0x78]
100a48454:     	ldr	x28, [sp, #0x98]
100a48458:     	ldur	q0, [x29, #-0xa0]
100a4845c:     	stur	q0, [x29, #-0x80]
100a48460:     	ldur	x8, [x29, #-0x90]
100a48464:     	stur	x8, [x29, #-0x70]
100a48468:     	stp	xzr, xzr, [x29, #-0x98]
100a4846c:     	stur	xzr, [x29, #-0xa0]
100a48470:     	mov	x25, x24
100a48474:     	ldr	x8, [x25]
100a48478:     	subs	x8, x8, #0x1
100a4847c:     	str	x8, [x25]
100a48480:     	b.eq	0x100a4848c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2268>
100a48484:     	str	x24, [sp, #0xb0]
100a48488:     	b	0x100a484b4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2290>
100a4848c:     	ldr	x8, [x25, #0x8]
100a48490:     	ldr	x8, [x8, #0x30]
100a48494:     	mov	x0, x25
100a48498:     	mov	x25, x24
100a4849c:     	mov	x24, x1
100a484a0:     	blr	x8
100a484a4:     	mov	x1, x24
100a484a8:     	ldr	x0, [sp, #0x78]
100a484ac:     	ldr	x11, [sp, #0xa0]
100a484b0:     	str	x25, [sp, #0xb0]
100a484b4:     	ldr	x8, [x26]
100a484b8:     	subs	x8, x8, #0x1
100a484bc:     	str	x8, [x26]
100a484c0:     	b.ne	0x100a484e4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x22c0>
100a484c4:     	ldr	x8, [x26, #0x8]
100a484c8:     	ldr	x8, [x8, #0x30]
100a484cc:     	mov	x0, x26
100a484d0:     	mov	x24, x1
100a484d4:     	blr	x8
100a484d8:     	mov	x1, x24
100a484dc:     	ldr	x0, [sp, #0x78]
100a484e0:     	ldr	x11, [sp, #0xa0]
100a484e4:     	ldur	q0, [x29, #-0x80]
100a484e8:     	stur	q0, [x29, #-0xa0]
100a484ec:     	ldur	x8, [x29, #-0x70]
100a484f0:     	stur	x8, [x29, #-0x90]
100a484f4:     	mov	x25, x20
100a484f8:     	ldur	q0, [x29, #-0xa0]
100a484fc:     	stur	q0, [x29, #-0xe0]
100a48500:     	ldur	x8, [x29, #-0x90]
100a48504:     	stur	x8, [x29, #-0xd0]
100a48508:     	stp	xzr, xzr, [x29, #-0x98]
100a4850c:     	stur	xzr, [x29, #-0xa0]
100a48510:     	cbz	x0, 0x100a48530 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x230c>
100a48514:     	ldp	x24, x26, [sp, #0x80]
100a48518:     	ldr	x8, [x0]
100a4851c:     	subs	x8, x8, #0x1
100a48520:     	str	x8, [x0]
100a48524:     	b.eq	0x100a48580 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x235c>
100a48528:     	mov	x20, x0
100a4852c:     	b	0x100a4859c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2378>
100a48530:     	mov	x20, #0x0               ; =0
100a48534:     	ldp	x24, x26, [sp, #0x80]
100a48538:     	b	0x100a4859c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2378>
100a4853c:     	ldr	q0, [x21, #0x60]
100a48540:     	stur	q0, [x29, #-0xa0]
100a48544:     	ldr	x8, [x21, #0x70]
100a48548:     	stp	xzr, xzr, [x21, #0x68]
100a4854c:     	stur	xzr, [x21, #0x60]
100a48550:     	stur	x8, [x29, #-0xd0]
100a48554:     	ldur	q0, [x29, #-0xa0]
100a48558:     	stur	q0, [x29, #-0xe0]
100a4855c:     	stp	xzr, xzr, [x29, #-0x98]
100a48560:     	stur	xzr, [x29, #-0xa0]
100a48564:     	mov	w1, #0x7f               ; =127
100a48568:     	ldr	x11, [sp, #0xa0]
100a4856c:     	ldr	x0, [sp, #0x78]
100a48570:     	ldr	x8, [x0]
100a48574:     	subs	x8, x8, #0x1
100a48578:     	str	x8, [x0]
100a4857c:     	b.ne	0x100a48528 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2304>
100a48580:     	ldr	x8, [x0, #0x8]
100a48584:     	ldr	x8, [x8, #0x30]
100a48588:     	mov	x20, x0
100a4858c:     	mov	x27, x1
100a48590:     	blr	x8
100a48594:     	mov	x1, x27
100a48598:     	ldr	x11, [sp, #0xa0]
100a4859c:     	str	x25, [sp, #0xc0]
100a485a0:     	ldr	x0, [sp, #0x68]
100a485a4:     	ldr	x8, [x0]
100a485a8:     	subs	x8, x8, #0x1
100a485ac:     	str	x8, [x0]
100a485b0:     	b.ne	0x100a485cc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x23a8>
100a485b4:     	ldr	x8, [x0, #0x8]
100a485b8:     	ldr	x8, [x8, #0x30]
100a485bc:     	mov	x25, x1
100a485c0:     	blr	x8
100a485c4:     	mov	x1, x25
100a485c8:     	ldr	x11, [sp, #0xa0]
100a485cc:     	ldur	q0, [x29, #-0xe0]
100a485d0:     	stur	q0, [x29, #-0xa0]
100a485d4:     	ldur	x8, [x29, #-0xd0]
100a485d8:     	stur	x8, [x29, #-0x90]
100a485dc:     	ldr	x9, [sp, #0xb0]
100a485e0:     	mov	x10, x24
100a485e4:     	mov	x12, x26
100a485e8:     	mov	x13, x20
100a485ec:     	b	0x100a46a74 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x850>
100a485f0:     	ldr	x11, [sp, #0xa0]
100a485f4:     	ldr	x20, [sp, #0xc0]
100a485f8:     	ldp	x26, x0, [sp, #0x70]
100a485fc:     	str	x8, [sp, #0x80]
100a48600:     	b	0x100a48194 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x1f70>
100a48604:     	ldr	q0, [x21, #0x60]
100a48608:     	stur	q0, [x29, #-0xa0]
100a4860c:     	ldr	x8, [x21, #0x70]
100a48610:     	stur	x8, [x29, #-0x90]
100a48614:     	stp	xzr, xzr, [x21, #0x68]
100a48618:     	stur	xzr, [x21, #0x60]
100a4861c:     	mov	w24, #0x86              ; =134
100a48620:     	b	0x100a487f4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x25d0>
100a48624:     	mov	x9, x21
100a48628:     	mov	w1, #0x81               ; =129
100a4862c:     	ldp	x28, x11, [sp, #0x98]
100a48630:     	mov	x21, x9
100a48634:     	ldr	x20, [sp, #0xc0]
100a48638:     	ldr	x26, [sp, #0x70]
100a4863c:     	b	0x100a48224 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2000>
100a48640:     	ldr	q0, [x21, #0x60]
100a48644:     	stur	q0, [x29, #-0xa0]
100a48648:     	ldr	x8, [x21, #0x70]
100a4864c:     	stur	x8, [x29, #-0x90]
100a48650:     	stp	xzr, xzr, [x21, #0x68]
100a48654:     	stur	xzr, [x21, #0x60]
100a48658:     	ldr	x8, [x26]
100a4865c:     	subs	x8, x8, #0x1
100a48660:     	str	x8, [x26]
100a48664:     	b.eq	0x100a487e0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x25bc>
100a48668:     	mov	w24, #0x87              ; =135
100a4866c:     	b	0x100a487f4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x25d0>
100a48670:     	ldr	x8, [x26]
100a48674:     	subs	x8, x8, #0x1
100a48678:     	str	x8, [x26]
100a4867c:     	b.ne	0x100a48690 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x246c>
100a48680:     	ldr	x8, [x26, #0x8]
100a48684:     	ldr	x8, [x8, #0x30]
100a48688:     	mov	x0, x26
100a4868c:     	blr	x8
100a48690:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a48694:     	ldr	x2, [x8, #0x8f0]
100a48698:     	sub	x1, x29, #0xa0
100a4869c:     	ldr	x0, [sp, #0xb8]
100a486a0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a486a4:     	ldur	x8, [x29, #-0xa0]
100a486a8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a486ac:     	ldr	x9, [x9, #0x388]
100a486b0:     	cmp	x8, x9
100a486b4:     	b.eq	0x100a486d4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x24b0>
100a486b8:     	cbz	x8, 0x100a486d4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x24b0>
100a486bc:     	sub	x8, x29, #0xa0
100a486c0:     	sub	x1, x29, #0xa0
100a486c4:     	orr	x2, x8, #0x8
100a486c8:     	add	x3, x8, #0x10
100a486cc:     	ldr	x0, [sp, #0xb8]
100a486d0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a486d4:     	ldur	x1, [x29, #-0x98]
100a486d8:     	ldr	x8, [sp, #0xb8]
100a486dc:     	ldr	x0, [x8, #0x140]
100a486e0:     	bl	0x100a3bd60 <_CHAIN_EXCEPTION>
100a486e4:     	str	xzr, [sp, #0x80]
100a486e8:     	mov	w24, #0x87              ; =135
100a486ec:     	b	0x100a487f4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x25d0>
100a486f0:     	ldr	q0, [x21, #0x60]
100a486f4:     	stur	q0, [x29, #-0xa0]
100a486f8:     	ldr	x8, [x21, #0x70]
100a486fc:     	stur	x8, [x29, #-0x90]
100a48700:     	stp	xzr, xzr, [x21, #0x68]
100a48704:     	stur	xzr, [x21, #0x60]
100a48708:     	mov	w24, #0x87              ; =135
100a4870c:     	b	0x100a487f4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x25d0>
100a48710:     	mov	x9, x21
100a48714:     	stur	x8, [x29, #-0xa0]
100a48718:     	ldur	q0, [x9, #0x68]
100a4871c:     	stur	q0, [x29, #-0x98]
100a48720:     	stp	xzr, xzr, [x9, #0x60]
100a48724:     	stur	xzr, [x9, #0x70]
100a48728:     	mov	w24, #0x85              ; =133
100a4872c:     	b	0x100a487f4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x25d0>
100a48730:     	ldur	x8, [x21, #0x60]
100a48734:     	stur	x8, [x29, #-0xa0]
100a48738:     	mov	x20, x26
100a4873c:     	ldr	x10, [sp, #0xb8]
100a48740:     	ldp	x8, x9, [x10, #0x68]
100a48744:     	stur	x9, [x29, #-0x70]
100a48748:     	stp	xzr, xzr, [x10, #0x68]
100a4874c:     	stur	xzr, [x10, #0x60]
100a48750:     	stp	x8, xzr, [x29, #-0x98]
100a48754:     	ldur	q0, [x29, #-0xa0]
100a48758:     	stur	q0, [x29, #-0x80]
100a4875c:     	stp	xzr, xzr, [x29, #-0xa0]
100a48760:     	ldr	x8, [x27]
100a48764:     	subs	x8, x8, #0x1
100a48768:     	str	x8, [x27]
100a4876c:     	b.eq	0x100a488a0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x267c>
100a48770:     	ldr	x8, [x24]
100a48774:     	subs	x8, x8, #0x1
100a48778:     	str	x8, [x24]
100a4877c:     	b.eq	0x100a488c0 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x269c>
100a48780:     	cbz	x20, 0x100a488d4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x26b0>
100a48784:     	ldr	x8, [x20]
100a48788:     	subs	x8, x8, #0x1
100a4878c:     	str	x8, [x20]
100a48790:     	b.ne	0x100a487a4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2580>
100a48794:     	ldr	x8, [x20, #0x8]
100a48798:     	ldr	x8, [x8, #0x30]
100a4879c:     	mov	x0, x20
100a487a0:     	blr	x8
100a487a4:     	ldur	q0, [x29, #-0x80]
100a487a8:     	stur	q0, [x29, #-0xc0]
100a487ac:     	ldur	x8, [x29, #-0x70]
100a487b0:     	stur	x8, [x29, #-0xb0]
100a487b4:     	stp	xzr, xzr, [x29, #-0x98]
100a487b8:     	stur	xzr, [x29, #-0xa0]
100a487bc:     	ldr	x8, [x20]
100a487c0:     	subs	x8, x8, #0x1
100a487c4:     	str	x8, [x20]
100a487c8:     	b.ne	0x100a488e4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x26c0>
100a487cc:     	ldr	x8, [x20, #0x8]
100a487d0:     	ldr	x8, [x8, #0x30]
100a487d4:     	mov	x0, x20
100a487d8:     	blr	x8
100a487dc:     	b	0x100a488e4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x26c0>
100a487e0:     	ldr	x8, [x26, #0x8]
100a487e4:     	ldr	x8, [x8, #0x30]
100a487e8:     	mov	x0, x26
100a487ec:     	blr	x8
100a487f0:     	mov	w24, #0x87              ; =135
100a487f4:     	ldur	q0, [x29, #-0xa0]
100a487f8:     	stur	q0, [x29, #-0x80]
100a487fc:     	ldur	x8, [x29, #-0x90]
100a48800:     	stur	x8, [x29, #-0x70]
100a48804:     	stp	xzr, xzr, [x29, #-0x98]
100a48808:     	stur	xzr, [x29, #-0xa0]
100a4880c:     	mov	x26, x25
100a48810:     	ldr	x8, [x26]
100a48814:     	subs	x8, x8, #0x1
100a48818:     	str	x8, [x26]
100a4881c:     	b.ne	0x100a48830 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x260c>
100a48820:     	ldr	x8, [x26, #0x8]
100a48824:     	ldr	x8, [x8, #0x30]
100a48828:     	mov	x0, x26
100a4882c:     	blr	x8
100a48830:     	mov	x8, x25
100a48834:     	str	x8, [sp, #0xb0]
100a48838:     	ldr	x8, [x20]
100a4883c:     	subs	x8, x8, #0x1
100a48840:     	str	x8, [x20]
100a48844:     	b.ne	0x100a48858 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2634>
100a48848:     	ldr	x8, [x20, #0x8]
100a4884c:     	ldr	x8, [x8, #0x30]
100a48850:     	mov	x0, x20
100a48854:     	blr	x8
100a48858:     	ldur	q0, [x29, #-0x80]
100a4885c:     	stur	q0, [x29, #-0xa0]
100a48860:     	ldur	x8, [x29, #-0x70]
100a48864:     	stur	x8, [x29, #-0x90]
100a48868:     	ldr	x25, [sp, #0xc0]
100a4886c:     	ldr	x11, [sp, #0xa0]
100a48870:     	ldr	x28, [sp, #0x90]
100a48874:     	ldr	x0, [sp, #0x78]
100a48878:     	mov	x1, x24
100a4887c:     	b	0x100a484f8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x22d4>
100a48880:     	ldr	q0, [x21, #0x60]
100a48884:     	stur	q0, [x29, #-0xa0]
100a48888:     	ldr	x8, [x21, #0x70]
100a4888c:     	stur	x8, [x29, #-0x90]
100a48890:     	stp	xzr, xzr, [x21, #0x68]
100a48894:     	stur	xzr, [x21, #0x60]
100a48898:     	mov	w1, #0x81               ; =129
100a4889c:     	b	0x100a483fc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x21d8>
100a488a0:     	ldr	x8, [x27, #0x8]
100a488a4:     	ldr	x8, [x8, #0x30]
100a488a8:     	mov	x0, x27
100a488ac:     	blr	x8
100a488b0:     	ldr	x8, [x24]
100a488b4:     	subs	x8, x8, #0x1
100a488b8:     	str	x8, [x24]
100a488bc:     	b.ne	0x100a48780 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x255c>
100a488c0:     	ldr	x8, [x24, #0x8]
100a488c4:     	ldr	x8, [x8, #0x30]
100a488c8:     	mov	x0, x24
100a488cc:     	blr	x8
100a488d0:     	cbnz	x20, 0x100a48784 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2560>
100a488d4:     	ldur	q0, [x29, #-0x80]
100a488d8:     	stur	q0, [x29, #-0xc0]
100a488dc:     	ldur	x8, [x29, #-0x70]
100a488e0:     	stur	x8, [x29, #-0xb0]
100a488e4:     	ldur	q0, [x29, #-0xc0]
100a488e8:     	stur	q0, [x29, #-0xa0]
100a488ec:     	ldur	x8, [x29, #-0xb0]
100a488f0:     	stur	x8, [x29, #-0x90]
100a488f4:     	mov	w20, #0x98              ; =152
100a488f8:     	ldr	x9, [sp, #0xc0]
100a488fc:     	ldr	x8, [x9]
100a48900:     	subs	x8, x8, #0x1
100a48904:     	str	x8, [x9]
100a48908:     	b.ne	0x100a4891c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x26f8>
100a4890c:     	ldr	x0, [sp, #0xc0]
100a48910:     	ldr	x8, [x0, #0x8]
100a48914:     	ldr	x8, [x8, #0x30]
100a48918:     	blr	x8
100a4891c:     	ldp	x25, x11, [sp, #0x98]
100a48920:     	ldr	x28, [sp, #0x90]
100a48924:     	ldr	x0, [sp, #0x78]
100a48928:     	mov	x1, x20
100a4892c:     	b	0x100a484f8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x22d4>
100a48930:     	ldr	q0, [x21, #0x60]
100a48934:     	stur	q0, [x29, #-0xa0]
100a48938:     	ldr	x8, [x21, #0x70]
100a4893c:     	stur	x8, [x29, #-0x90]
100a48940:     	stp	xzr, xzr, [x21, #0x68]
100a48944:     	stur	xzr, [x21, #0x60]
100a48948:     	ldr	x8, [x26]
100a4894c:     	subs	x8, x8, #0x1
100a48950:     	str	x8, [x26]
100a48954:     	b.ne	0x100a4861c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x23f8>
100a48958:     	mov	x0, x26
100a4895c:     	ldr	x8, [x26, #0x8]
100a48960:     	ldr	x8, [x8, #0x30]
100a48964:     	blr	x8
100a48968:     	b	0x100a4861c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x23f8>
100a4896c:     	str	xzr, [x21, #0x90]
100a48970:     	mov	x0, x21
100a48974:     	bl	0x100a418b4 <_SET_CURRENT_EXCEPTION_TYPE0>
100a48978:     	mov	x9, x21
100a4897c:     	ldr	x8, [x21, #0x60]
100a48980:     	b	0x100a48628 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2404>
100a48984:     	ldr	x9, [sp, #0xb8]
100a48988:     	ldr	q0, [x9, #0x60]
100a4898c:     	stur	q0, [x29, #-0xa0]
100a48990:     	ldr	x8, [x9, #0x70]
100a48994:     	stp	xzr, xzr, [x9, #0x68]
100a48998:     	stur	xzr, [x9, #0x60]
100a4899c:     	stur	x8, [x29, #-0x70]
100a489a0:     	ldur	q0, [x29, #-0xa0]
100a489a4:     	stur	q0, [x29, #-0x80]
100a489a8:     	stp	xzr, xzr, [x29, #-0x98]
100a489ac:     	stur	xzr, [x29, #-0xa0]
100a489b0:     	mov	w24, #0x85              ; =133
100a489b4:     	ldr	x8, [sp, #0xb0]
100a489b8:     	mov	x25, x8
100a489bc:     	cbnz	x26, 0x100a48810 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x25ec>
100a489c0:     	b	0x100a48834 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2610>
100a489c4:     	ldr	x9, [sp, #0xb8]
100a489c8:     	ldr	q0, [x9, #0x60]
100a489cc:     	stur	q0, [x29, #-0xa0]
100a489d0:     	ldr	x8, [x9, #0x70]
100a489d4:     	stur	x8, [x29, #-0x90]
100a489d8:     	stp	xzr, xzr, [x9, #0x68]
100a489dc:     	stur	xzr, [x9, #0x60]
100a489e0:     	mov	w20, #0x89              ; =137
100a489e4:     	b	0x100a48ae8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x28c4>
100a489e8:     	ldr	x9, [sp, #0xb8]
100a489ec:     	ldr	q0, [x9, #0x60]
100a489f0:     	stur	q0, [x29, #-0xa0]
100a489f4:     	ldr	x8, [x9, #0x70]
100a489f8:     	stur	x8, [x29, #-0x90]
100a489fc:     	stp	xzr, xzr, [x9, #0x68]
100a48a00:     	stur	xzr, [x9, #0x60]
100a48a04:     	mov	w20, #0x8a              ; =138
100a48a08:     	b	0x100a48ae8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x28c4>
100a48a0c:     	sub	x1, x29, #0xa0
100a48a10:     	ldr	x0, [sp, #0xb8]
100a48a14:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a48a18:     	ldur	x8, [x29, #-0xa0]
100a48a1c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a48a20:     	ldr	x9, [x9, #0x388]
100a48a24:     	cmp	x8, x9
100a48a28:     	b.eq	0x100a48a48 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2824>
100a48a2c:     	cbz	x8, 0x100a48a48 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2824>
100a48a30:     	sub	x8, x29, #0xa0
100a48a34:     	sub	x1, x29, #0xa0
100a48a38:     	orr	x2, x8, #0x8
100a48a3c:     	add	x3, x8, #0x10
100a48a40:     	ldr	x0, [sp, #0xb8]
100a48a44:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a48a48:     	ldur	x1, [x29, #-0x98]
100a48a4c:     	ldr	x8, [sp, #0xb8]
100a48a50:     	ldr	x0, [x8, #0x140]
100a48a54:     	bl	0x100a3bd60 <_CHAIN_EXCEPTION>
100a48a58:     	ldr	x8, [x20]
100a48a5c:     	subs	x8, x8, #0x1
100a48a60:     	str	x8, [x20]
100a48a64:     	b.ne	0x100a48a78 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2854>
100a48a68:     	ldr	x8, [x20, #0x8]
100a48a6c:     	ldr	x8, [x8, #0x30]
100a48a70:     	mov	x0, x20
100a48a74:     	blr	x8
100a48a78:     	str	xzr, [sp, #0x80]
100a48a7c:     	mov	w20, #0x8b              ; =139
100a48a80:     	b	0x100a48ae8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x28c4>
100a48a84:     	ldr	x9, [sp, #0xb8]
100a48a88:     	ldr	q0, [x9, #0x60]
100a48a8c:     	stur	q0, [x29, #-0xa0]
100a48a90:     	ldr	x8, [x9, #0x70]
100a48a94:     	stur	x8, [x29, #-0x90]
100a48a98:     	stp	xzr, xzr, [x9, #0x68]
100a48a9c:     	stur	xzr, [x9, #0x60]
100a48aa0:     	mov	w20, #0x8c              ; =140
100a48aa4:     	b	0x100a48ae8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x28c4>
100a48aa8:     	ldr	x9, [sp, #0xb8]
100a48aac:     	ldr	q0, [x9, #0x60]
100a48ab0:     	stur	q0, [x29, #-0xa0]
100a48ab4:     	ldr	x8, [x9, #0x70]
100a48ab8:     	stur	x8, [x29, #-0x90]
100a48abc:     	stp	xzr, xzr, [x9, #0x68]
100a48ac0:     	stur	xzr, [x9, #0x60]
100a48ac4:     	ldr	x8, [x20]
100a48ac8:     	subs	x8, x8, #0x1
100a48acc:     	str	x8, [x20]
100a48ad0:     	b.ne	0x100a48ae4 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x28c0>
100a48ad4:     	ldr	x8, [x20, #0x8]
100a48ad8:     	ldr	x8, [x8, #0x30]
100a48adc:     	mov	x0, x20
100a48ae0:     	blr	x8
100a48ae4:     	mov	w20, #0x8e              ; =142
100a48ae8:     	ldr	x9, [sp, #0x98]
100a48aec:     	ldr	x8, [x9]
100a48af0:     	subs	x8, x8, #0x1
100a48af4:     	str	x8, [x9]
100a48af8:     	b.ne	0x100a48b0c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x28e8>
100a48afc:     	ldr	x0, [sp, #0x98]
100a48b00:     	ldr	x8, [x0, #0x8]
100a48b04:     	ldr	x8, [x8, #0x30]
100a48b08:     	blr	x8
100a48b0c:     	ldr	x25, [sp, #0xc0]
100a48b10:     	ldr	x11, [sp, #0xa0]
100a48b14:     	ldr	x28, [sp, #0x90]
100a48b18:     	ldr	x0, [sp, #0x78]
100a48b1c:     	mov	x1, x20
100a48b20:     	b	0x100a484f8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x22d4>
100a48b24:     	ldr	x21, [sp, #0xb8]
100a48b28:     	ldr	q0, [x21, #0x60]
100a48b2c:     	stur	q0, [x29, #-0xa0]
100a48b30:     	ldr	x8, [x21, #0x70]
100a48b34:     	stur	x8, [x29, #-0x90]
100a48b38:     	stp	xzr, xzr, [x21, #0x68]
100a48b3c:     	stur	xzr, [x21, #0x60]
100a48b40:     	mov	w1, #0x93               ; =147
100a48b44:     	b	0x100a48cf8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2ad4>
100a48b48:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100a48b4c:     	add	x0, x0, #0x9c7
100a48b50:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100a48b54:     	mov	x0, x21
100a48b58:     	bl	0x100a400bc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a48b5c:     	tbz	w0, #0x0, 0x100a48bcc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x29a8>
100a48b60:     	cbz	x20, 0x100a48b84 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2960>
100a48b64:     	ldr	x8, [x20]
100a48b68:     	subs	x8, x8, #0x1
100a48b6c:     	str	x8, [x20]
100a48b70:     	b.ne	0x100a48b84 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2960>
100a48b74:     	mov	x0, x20
100a48b78:     	ldr	x8, [x20, #0x8]
100a48b7c:     	ldr	x8, [x8, #0x30]
100a48b80:     	blr	x8
100a48b84:     	ldr	x9, [sp, #0x68]
100a48b88:     	ldr	x8, [x9]
100a48b8c:     	subs	x8, x8, #0x1
100a48b90:     	str	x8, [x9]
100a48b94:     	b.ne	0x100a48ba8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2984>
100a48b98:     	ldr	x0, [sp, #0x68]
100a48b9c:     	ldr	x8, [x0, #0x8]
100a48ba0:     	ldr	x8, [x8, #0x30]
100a48ba4:     	blr	x8
100a48ba8:     	ldr	x8, [sp, #0xc8]
100a48bac:     	cbz	x8, 0x100a48bfc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x29d8>
100a48bb0:     	ldp	x25, x23, [sp, #0xc0]
100a48bb4:     	ldr	x8, [x23]
100a48bb8:     	add	x8, x8, #0x1
100a48bbc:     	str	x8, [x23]
100a48bc0:     	ldr	x27, [sp, #0xa8]
100a48bc4:     	ldr	x21, [sp, #0xb8]
100a48bc8:     	b	0x100a4660c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x3e8>
100a48bcc:     	ldp	x21, x25, [sp, #0xb8]
100a48bd0:     	ldr	q0, [x21, #0x60]
100a48bd4:     	stur	q0, [x29, #-0xa0]
100a48bd8:     	ldr	x8, [x21, #0x70]
100a48bdc:     	stur	x8, [x29, #-0x90]
100a48be0:     	stp	xzr, xzr, [x21, #0x68]
100a48be4:     	mov	w1, #0x7e               ; =126
100a48be8:     	stur	xzr, [x21, #0x60]
100a48bec:     	mov	x0, x20
100a48bf0:     	stp	x24, x26, [sp, #0x80]
100a48bf4:     	ldr	x11, [sp, #0xa0]
100a48bf8:     	b	0x100a484f8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x22d4>
100a48bfc:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a48c00:     	ldr	x2, [x8, #0xa78]
100a48c04:     	sub	x1, x29, #0xa0
100a48c08:     	ldr	x0, [sp, #0xb8]
100a48c0c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a48c10:     	ldur	x8, [x29, #-0xa0]
100a48c14:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a48c18:     	ldr	x9, [x9, #0x388]
100a48c1c:     	cmp	x8, x9
100a48c20:     	b.eq	0x100a48c40 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2a1c>
100a48c24:     	cbz	x8, 0x100a48c40 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2a1c>
100a48c28:     	sub	x8, x29, #0xa0
100a48c2c:     	sub	x1, x29, #0xa0
100a48c30:     	orr	x2, x8, #0x8
100a48c34:     	add	x3, x8, #0x10
100a48c38:     	ldr	x0, [sp, #0xb8]
100a48c3c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a48c40:     	ldur	x1, [x29, #-0x98]
100a48c44:     	ldr	x8, [sp, #0xb8]
100a48c48:     	ldr	x0, [x8, #0x140]
100a48c4c:     	bl	0x100a3bd60 <_CHAIN_EXCEPTION>
100a48c50:     	str	xzr, [sp, #0xc8]
100a48c54:     	mov	w1, #0x9b               ; =155
100a48c58:     	ldr	x11, [sp, #0xa0]
100a48c5c:     	b	0x100a485dc <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x23b8>
100a48c60:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100a48c64:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a48c68:     	ldr	x2, [x8, #0xa78]
100a48c6c:     	sub	x1, x29, #0xa0
100a48c70:     	ldr	x0, [sp, #0xb8]
100a48c74:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a48c78:     	ldur	x8, [x29, #-0xa0]
100a48c7c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a48c80:     	ldr	x9, [x9, #0x388]
100a48c84:     	cmp	x8, x9
100a48c88:     	b.eq	0x100a48ca8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2a84>
100a48c8c:     	cbz	x8, 0x100a48ca8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2a84>
100a48c90:     	sub	x8, x29, #0xa0
100a48c94:     	sub	x1, x29, #0xa0
100a48c98:     	orr	x2, x8, #0x8
100a48c9c:     	add	x3, x8, #0x10
100a48ca0:     	ldr	x0, [sp, #0xb8]
100a48ca4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a48ca8:     	ldur	x1, [x29, #-0x98]
100a48cac:     	ldr	x21, [sp, #0xb8]
100a48cb0:     	ldr	x0, [x21, #0x140]
100a48cb4:     	bl	0x100a3bd60 <_CHAIN_EXCEPTION>
100a48cb8:     	mov	w1, #0x9a               ; =154
100a48cbc:     	b	0x100a48cf8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2ad4>
100a48cc0:     	str	xzr, [x21, #0x90]
100a48cc4:     	mov	x0, x21
100a48cc8:     	bl	0x100a418b4 <_SET_CURRENT_EXCEPTION_TYPE0>
100a48ccc:     	mov	x9, x21
100a48cd0:     	ldr	x8, [x21, #0x60]
100a48cd4:     	b	0x100a48714 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x24f0>
100a48cd8:     	ldr	x21, [sp, #0xb8]
100a48cdc:     	ldr	q0, [x21, #0x60]
100a48ce0:     	stur	q0, [x29, #-0xa0]
100a48ce4:     	ldr	x8, [x21, #0x70]
100a48ce8:     	stur	x8, [x29, #-0x90]
100a48cec:     	stp	xzr, xzr, [x21, #0x68]
100a48cf0:     	stur	xzr, [x21, #0x60]
100a48cf4:     	mov	w1, #0x95               ; =149
100a48cf8:     	ldr	x11, [sp, #0xa0]
100a48cfc:     	ldr	x28, [sp, #0x90]
100a48d00:     	ldr	x0, [sp, #0x78]
100a48d04:     	ldr	x25, [sp, #0x98]
100a48d08:     	b	0x100a484f8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x22d4>
100a48d0c:     	ldp	x10, x9, [sp, #0xb8]
100a48d10:     	ldr	q0, [x10, #0x60]
100a48d14:     	stur	q0, [x29, #-0xa0]
100a48d18:     	ldr	x8, [x10, #0x70]
100a48d1c:     	stur	x8, [x29, #-0x90]
100a48d20:     	stp	xzr, xzr, [x10, #0x68]
100a48d24:     	stur	xzr, [x10, #0x60]
100a48d28:     	mov	w20, #0x97              ; =151
100a48d2c:     	ldr	x8, [x9]
100a48d30:     	subs	x8, x8, #0x1
100a48d34:     	str	x8, [x9]
100a48d38:     	b.ne	0x100a4891c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x26f8>
100a48d3c:     	b	0x100a4890c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x26e8>
100a48d40:     	ldr	x8, [sp, #0xb8]
100a48d44:     	ldur	x8, [x8, #0x60]
100a48d48:     	stur	x8, [x29, #-0xa0]
100a48d4c:     	b	0x100a4873c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles+0x2518>

0000000100a4a204 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog>:
100a4a204:     	stp	x28, x27, [sp, #-0x60]!
100a4a208:     	stp	x26, x25, [sp, #0x10]
100a4a20c:     	stp	x24, x23, [sp, #0x20]
100a4a210:     	stp	x22, x21, [sp, #0x30]
100a4a214:     	stp	x20, x19, [sp, #0x40]
100a4a218:     	stp	x29, x30, [sp, #0x50]
100a4a21c:     	add	x29, sp, #0x50
100a4a220:     	sub	sp, sp, #0x1c0
100a4a224:     	mov	x23, x0
100a4a228:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4a22c:     	ldr	x8, [x8, #0x10]
100a4a230:     	ldr	x8, [x8]
100a4a234:     	stur	x8, [x29, #-0x60]
100a4a238:     	ldp	x8, x28, [x2]
100a4a23c:     	str	x8, [sp, #0x108]
100a4a240:     	ldp	x21, x22, [x2, #0x10]
100a4a244:     	ldr	x19, [x2, #0x20]
100a4a248:     	stp	xzr, xzr, [x29, #-0xa0]
100a4a24c:     	stur	xzr, [x29, #-0x90]
100a4a250:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4a254:     	ldr	x24, [x8, #0x6b8]
100a4a258:     	cbz	x24, 0x100a4a298 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x94>
100a4a25c:     	ldr	x8, [x24]
100a4a260:     	cmp	x8, #0x2
100a4a264:     	b.lt	0x100a4a274 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x70>
100a4a268:     	sub	x8, x8, #0x1
100a4a26c:     	str	x8, [x24]
100a4a270:     	b	0x100a4a298 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x94>
100a4a274:     	ldr	x9, [x24, #0x10]
100a4a278:     	cbz	x9, 0x100a4a2c0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xbc>
100a4a27c:     	subs	x8, x8, #0x1
100a4a280:     	str	x8, [x24]
100a4a284:     	b.ne	0x100a4a298 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x94>
100a4a288:     	ldr	x8, [x24, #0x8]
100a4a28c:     	ldr	x8, [x8, #0x30]
100a4a290:     	mov	x0, x24
100a4a294:     	blr	x8
100a4a298:     	adrp	x20, 0x10260f000 <__MergedGlobals.122+0x600>
100a4a29c:     	add	x20, x20, #0x5d8
100a4a2a0:     	ldr	x1, [x20]
100a4a2a4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a4a2a8:     	ldr	x2, [x8, #0xc00]
100a4a2ac:     	mov	x0, x23
100a4a2b0:     	mov	w3, #0x80               ; =128
100a4a2b4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a4a2b8:     	mov	x24, x0
100a4a2bc:     	str	x0, [x20, #0xe0]
100a4a2c0:     	ldr	x9, [x23, #0x38]
100a4a2c4:     	add	x10, x24, #0x58
100a4a2c8:     	ldr	x8, [x9, #0x8]
100a4a2cc:     	str	x8, [x24, #0x88]
100a4a2d0:     	str	x10, [x9, #0x8]
100a4a2d4:     	cbz	x8, 0x100a4a320 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x11c>
100a4a2d8:     	ldrb	w9, [x8, #0x45]
100a4a2dc:     	cmp	w9, #0x1
100a4a2e0:     	b.eq	0x100a4a300 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xfc>
100a4a2e4:     	ldr	x9, [x8, #0x38]
100a4a2e8:     	ldr	x10, [x8, #0x20]
100a4a2ec:     	ldrsw	x11, [x10, #0xa8]
100a4a2f0:     	add	x10, x10, x11, lsl #1
100a4a2f4:     	add	x10, x10, #0xb8
100a4a2f8:     	cmp	x9, x10
100a4a2fc:     	b.lo	0x100a4a320 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x11c>
100a4a300:     	ldr	x9, [x24, #0x80]
100a4a304:     	cbz	x9, 0x100a4a320 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x11c>
100a4a308:     	ldr	x8, [x8, #0x28]
100a4a30c:     	str	x8, [x9, #0x10]
100a4a310:     	cbz	x8, 0x100a4a320 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x11c>
100a4a314:     	ldr	x9, [x8]
100a4a318:     	add	x9, x9, #0x1
100a4a31c:     	str	x9, [x8]
100a4a320:     	str	x22, [sp, #0xc8]
100a4a324:     	str	wzr, [x24, #0x40]
100a4a328:     	ldr	x8, [x24]
100a4a32c:     	add	x8, x8, #0x1
100a4a330:     	str	x8, [x24]
100a4a334:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4a338:     	add	x8, x8, #0xf78
100a4a33c:     	ldr	x2, [x8, #0x160]
100a4a340:     	mov	x0, x23
100a4a344:     	mov	x1, x28
100a4a348:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4a34c:     	mov	x25, x0
100a4a350:     	stp	x19, x28, [sp, #0xf8]
100a4a354:     	cbz	x0, 0x100a4a3b8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1b4>
100a4a358:     	adrp	x26, 0x10260f000 <__MergedGlobals.122+0x600>
100a4a35c:     	ldr	x22, [x26, #0x728]
100a4a360:     	mov	x0, x23
100a4a364:     	mov	x1, #0x0                ; =0
100a4a368:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100a4a36c:     	mov	x20, x0
100a4a370:     	mov	w8, #0x9f               ; =159
100a4a374:     	str	w8, [x24, #0x28]
100a4a378:     	stp	x22, x0, [x29, #-0x80]
100a4a37c:     	sub	x2, x29, #0x80
100a4a380:     	mov	x0, x23
100a4a384:     	mov	x1, x25
100a4a388:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a4a38c:     	mov	x22, x0
100a4a390:     	ldr	x8, [x25]
100a4a394:     	subs	x8, x8, #0x1
100a4a398:     	str	x8, [x25]
100a4a39c:     	b.eq	0x100a4a3e0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1dc>
100a4a3a0:     	ldr	x8, [x20]
100a4a3a4:     	subs	x8, x8, #0x1
100a4a3a8:     	str	x8, [x20]
100a4a3ac:     	b.eq	0x100a4a400 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1fc>
100a4a3b0:     	cbz	x22, 0x100a4a414 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x210>
100a4a3b4:     	b	0x100a4a9bc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x7b8>
100a4a3b8:     	mov	x26, #0x0               ; =0
100a4a3bc:     	mov	x15, #0x0               ; =0
100a4a3c0:     	mov	x16, #0x0               ; =0
100a4a3c4:     	mov	x17, #0x0               ; =0
100a4a3c8:     	mov	x14, #0x0               ; =0
100a4a3cc:     	mov	x12, #0x0               ; =0
100a4a3d0:     	mov	x13, #0x0               ; =0
100a4a3d4:     	mov	x11, #0x0               ; =0
100a4a3d8:     	mov	x10, #0x0               ; =0
100a4a3dc:     	b	0x100a4a440 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x23c>
100a4a3e0:     	ldr	x8, [x25, #0x8]
100a4a3e4:     	ldr	x8, [x8, #0x30]
100a4a3e8:     	mov	x0, x25
100a4a3ec:     	blr	x8
100a4a3f0:     	ldr	x8, [x20]
100a4a3f4:     	subs	x8, x8, #0x1
100a4a3f8:     	str	x8, [x20]
100a4a3fc:     	b.ne	0x100a4a3b0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1ac>
100a4a400:     	ldr	x8, [x20, #0x8]
100a4a404:     	ldr	x8, [x8, #0x30]
100a4a408:     	mov	x0, x20
100a4a40c:     	blr	x8
100a4a410:     	cbnz	x22, 0x100a4a9bc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x7b8>
100a4a414:     	mov	x0, #0x0                ; =0
100a4a418:     	mov	x26, #0x0               ; =0
100a4a41c:     	mov	x15, #0x0               ; =0
100a4a420:     	mov	x16, #0x0               ; =0
100a4a424:     	mov	x17, #0x0               ; =0
100a4a428:     	mov	x14, #0x0               ; =0
100a4a42c:     	mov	x12, #0x0               ; =0
100a4a430:     	mov	x13, #0x0               ; =0
100a4a434:     	mov	x11, #0x0               ; =0
100a4a438:     	mov	x10, #0x0               ; =0
100a4a43c:     	mov	x25, #0x0               ; =0
100a4a440:     	ldr	q0, [x23, #0x60]
100a4a444:     	stur	q0, [x29, #-0xa0]
100a4a448:     	ldr	x8, [x23, #0x70]
100a4a44c:     	stur	x8, [x29, #-0x90]
100a4a450:     	stp	xzr, xzr, [x23, #0x68]
100a4a454:     	str	xzr, [x23, #0x60]
100a4a458:     	mov	w1, #0x9f               ; =159
100a4a45c:     	mov	x9, x21
100a4a460:     	stp	x16, x23, [sp, #0xe8]
100a4a464:     	ldur	x21, [x29, #-0x90]
100a4a468:     	stp	x26, x17, [sp, #0xd8]
100a4a46c:     	str	x0, [sp, #0xd0]
100a4a470:     	cbz	x21, 0x100a4a4c4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2c0>
100a4a474:     	ldr	x8, [x21, #0x18]
100a4a478:     	cmp	x8, x24
100a4a47c:     	b.eq	0x100a4a548 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x344>
100a4a480:     	mov	x0, x24
100a4a484:     	mov	x22, x15
100a4a488:     	mov	x27, x14
100a4a48c:     	mov	x23, x13
100a4a490:     	mov	x20, x12
100a4a494:     	mov	x28, x11
100a4a498:     	mov	x19, x10
100a4a49c:     	mov	x26, x25
100a4a4a0:     	mov	x25, x9
100a4a4a4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a4a4a8:     	str	x21, [x0, #0x10]
100a4a4ac:     	ldr	x8, [x21]
100a4a4b0:     	add	x8, x8, #0x1
100a4a4b4:     	str	x8, [x21]
100a4a4b8:     	ldur	x8, [x29, #-0x90]
100a4a4bc:     	cbnz	x8, 0x100a4a4f4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2f0>
100a4a4c0:     	b	0x100a4a51c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x318>
100a4a4c4:     	mov	x0, x24
100a4a4c8:     	mov	x22, x15
100a4a4cc:     	mov	x27, x14
100a4a4d0:     	mov	x23, x13
100a4a4d4:     	mov	x20, x12
100a4a4d8:     	mov	x28, x11
100a4a4dc:     	mov	x19, x10
100a4a4e0:     	mov	x26, x25
100a4a4e4:     	mov	x25, x9
100a4a4e8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a4a4ec:     	ldur	x8, [x29, #-0x90]
100a4a4f0:     	cbz	x8, 0x100a4a51c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x318>
100a4a4f4:     	ldr	x9, [x8]
100a4a4f8:     	subs	x9, x9, #0x1
100a4a4fc:     	str	x9, [x8]
100a4a500:     	b.ne	0x100a4a51c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x318>
100a4a504:     	ldr	x9, [x8, #0x8]
100a4a508:     	ldr	x9, [x9, #0x30]
100a4a50c:     	mov	x21, x0
100a4a510:     	mov	x0, x8
100a4a514:     	blr	x9
100a4a518:     	mov	x0, x21
100a4a51c:     	stur	x0, [x29, #-0x90]
100a4a520:     	mov	x9, x25
100a4a524:     	mov	x25, x26
100a4a528:     	mov	x10, x19
100a4a52c:     	mov	x11, x28
100a4a530:     	mov	x12, x20
100a4a534:     	mov	x13, x23
100a4a538:     	mov	x14, x27
100a4a53c:     	mov	x15, x22
100a4a540:     	ldp	x17, x16, [sp, #0xe0]
100a4a544:     	ldp	x0, x26, [sp, #0xd0]
100a4a548:     	stp	x26, x0, [sp, #0x70]
100a4a54c:     	str	x15, [sp, #0xc0]
100a4a550:     	stp	x16, x15, [sp, #0x60]
100a4a554:     	stp	x14, x17, [sp, #0x50]
100a4a558:     	mov	x27, x14
100a4a55c:     	mov	x23, x12
100a4a560:     	stp	x13, x12, [sp, #0x40]
100a4a564:     	mov	x20, x13
100a4a568:     	mov	x28, x11
100a4a56c:     	stp	x10, x11, [sp, #0x30]
100a4a570:     	mov	x19, x10
100a4a574:     	mov	x26, x25
100a4a578:     	ldp	x11, x8, [sp, #0xf8]
100a4a57c:     	stp	x11, x25, [sp, #0x20]
100a4a580:     	ldr	x22, [sp, #0xc8]
100a4a584:     	stp	x9, x22, [sp, #0x10]
100a4a588:     	mov	x25, x9
100a4a58c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a4a590:     	add	x1, x1, #0xeab
100a4a594:     	str	x8, [sp, #0x8]
100a4a598:     	ldr	x8, [sp, #0x108]
100a4a59c:     	str	x8, [sp]
100a4a5a0:     	mov	x0, x24
100a4a5a4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a4a5a8:     	adrp	x21, 0x10260f000 <__MergedGlobals.122+0x600>
100a4a5ac:     	ldr	x0, [x21, #0x6b8]
100a4a5b0:     	cmp	x24, x0
100a4a5b4:     	b.ne	0x100a4a5d8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3d4>
100a4a5b8:     	ldr	x8, [x0]
100a4a5bc:     	subs	x8, x8, #0x1
100a4a5c0:     	str	x8, [x0]
100a4a5c4:     	b.ne	0x100a4a5d4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3d0>
100a4a5c8:     	ldr	x8, [x0, #0x8]
100a4a5cc:     	ldr	x8, [x8, #0x30]
100a4a5d0:     	blr	x8
100a4a5d4:     	str	xzr, [x21, #0x6b8]
100a4a5d8:     	ldr	x8, [sp, #0xf0]
100a4a5dc:     	ldr	x8, [x8, #0x38]
100a4a5e0:     	ldr	x9, [x8, #0x8]
100a4a5e4:     	ldp	x21, x9, [x9, #0x28]
100a4a5e8:     	str	x9, [x8, #0x8]
100a4a5ec:     	mov	w8, #-0x1               ; =-1
100a4a5f0:     	str	w8, [x21, #0x40]
100a4a5f4:     	ldr	x0, [x21, #0x10]
100a4a5f8:     	cbz	x0, 0x100a4a610 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x40c>
100a4a5fc:     	str	xzr, [x21, #0x10]
100a4a600:     	ldr	x8, [x0]
100a4a604:     	subs	x8, x8, #0x1
100a4a608:     	str	x8, [x0]
100a4a60c:     	b.eq	0x100a4a998 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x794>
100a4a610:     	ldr	x8, [x21]
100a4a614:     	subs	x8, x8, #0x1
100a4a618:     	str	x8, [x21]
100a4a61c:     	ldr	x24, [sp, #0x108]
100a4a620:     	b.ne	0x100a4a634 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x430>
100a4a624:     	ldr	x8, [x21, #0x8]
100a4a628:     	ldr	x8, [x8, #0x30]
100a4a62c:     	mov	x0, x21
100a4a630:     	blr	x8
100a4a634:     	str	xzr, [x21, #0x88]
100a4a638:     	ldur	q0, [x29, #-0xa0]
100a4a63c:     	stur	q0, [x29, #-0x100]
100a4a640:     	ldur	x8, [x29, #-0x90]
100a4a644:     	stur	x8, [x29, #-0xf0]
100a4a648:     	stp	xzr, xzr, [x29, #-0xa0]
100a4a64c:     	stur	xzr, [x29, #-0x90]
100a4a650:     	cbz	x25, 0x100a4a674 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x470>
100a4a654:     	ldr	x8, [x25]
100a4a658:     	subs	x8, x8, #0x1
100a4a65c:     	str	x8, [x25]
100a4a660:     	b.ne	0x100a4a674 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x470>
100a4a664:     	ldr	x8, [x25, #0x8]
100a4a668:     	ldr	x8, [x8, #0x30]
100a4a66c:     	mov	x0, x25
100a4a670:     	blr	x8
100a4a674:     	cbz	x26, 0x100a4a698 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x494>
100a4a678:     	ldr	x8, [x26]
100a4a67c:     	subs	x8, x8, #0x1
100a4a680:     	str	x8, [x26]
100a4a684:     	b.ne	0x100a4a698 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x494>
100a4a688:     	ldr	x8, [x26, #0x8]
100a4a68c:     	ldr	x8, [x8, #0x30]
100a4a690:     	mov	x0, x26
100a4a694:     	blr	x8
100a4a698:     	mov	x25, x23
100a4a69c:     	cbz	x19, 0x100a4a6c0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x4bc>
100a4a6a0:     	ldr	x8, [x19]
100a4a6a4:     	subs	x8, x8, #0x1
100a4a6a8:     	str	x8, [x19]
100a4a6ac:     	b.ne	0x100a4a6c0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x4bc>
100a4a6b0:     	ldr	x8, [x19, #0x8]
100a4a6b4:     	ldr	x8, [x8, #0x30]
100a4a6b8:     	mov	x0, x19
100a4a6bc:     	blr	x8
100a4a6c0:     	ldp	x23, x19, [sp, #0xf0]
100a4a6c4:     	cbz	x28, 0x100a4a6e8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x4e4>
100a4a6c8:     	ldr	x8, [x28]
100a4a6cc:     	subs	x8, x8, #0x1
100a4a6d0:     	str	x8, [x28]
100a4a6d4:     	b.ne	0x100a4a6e8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x4e4>
100a4a6d8:     	ldr	x8, [x28, #0x8]
100a4a6dc:     	ldr	x8, [x8, #0x30]
100a4a6e0:     	mov	x0, x28
100a4a6e4:     	blr	x8
100a4a6e8:     	cbz	x20, 0x100a4a70c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x508>
100a4a6ec:     	ldr	x8, [x20]
100a4a6f0:     	subs	x8, x8, #0x1
100a4a6f4:     	str	x8, [x20]
100a4a6f8:     	b.ne	0x100a4a70c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x508>
100a4a6fc:     	ldr	x8, [x20, #0x8]
100a4a700:     	ldr	x8, [x8, #0x30]
100a4a704:     	mov	x0, x20
100a4a708:     	blr	x8
100a4a70c:     	cbz	x25, 0x100a4a730 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x52c>
100a4a710:     	ldr	x8, [x25]
100a4a714:     	subs	x8, x8, #0x1
100a4a718:     	str	x8, [x25]
100a4a71c:     	b.ne	0x100a4a730 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x52c>
100a4a720:     	ldr	x8, [x25, #0x8]
100a4a724:     	ldr	x8, [x8, #0x30]
100a4a728:     	mov	x0, x25
100a4a72c:     	blr	x8
100a4a730:     	cbz	x27, 0x100a4a754 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x550>
100a4a734:     	ldr	x8, [x27]
100a4a738:     	subs	x8, x8, #0x1
100a4a73c:     	str	x8, [x27]
100a4a740:     	b.ne	0x100a4a754 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x550>
100a4a744:     	ldr	x8, [x27, #0x8]
100a4a748:     	ldr	x8, [x8, #0x30]
100a4a74c:     	mov	x0, x27
100a4a750:     	blr	x8
100a4a754:     	ldr	x0, [sp, #0xe0]
100a4a758:     	cbz	x0, 0x100a4a778 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x574>
100a4a75c:     	ldr	x8, [x0]
100a4a760:     	subs	x8, x8, #0x1
100a4a764:     	str	x8, [x0]
100a4a768:     	b.ne	0x100a4a778 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x574>
100a4a76c:     	ldr	x8, [x0, #0x8]
100a4a770:     	ldr	x8, [x8, #0x30]
100a4a774:     	blr	x8
100a4a778:     	ldr	x20, [sp, #0xc0]
100a4a77c:     	ldr	x0, [sp, #0xe8]
100a4a780:     	cbz	x0, 0x100a4a7a0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x59c>
100a4a784:     	ldr	x8, [x0]
100a4a788:     	subs	x8, x8, #0x1
100a4a78c:     	str	x8, [x0]
100a4a790:     	b.ne	0x100a4a7a0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x59c>
100a4a794:     	ldr	x8, [x0, #0x8]
100a4a798:     	ldr	x8, [x8, #0x30]
100a4a79c:     	blr	x8
100a4a7a0:     	cbz	x20, 0x100a4a7c4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x5c0>
100a4a7a4:     	ldr	x8, [x20]
100a4a7a8:     	subs	x8, x8, #0x1
100a4a7ac:     	str	x8, [x20]
100a4a7b0:     	b.ne	0x100a4a7c4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x5c0>
100a4a7b4:     	ldr	x8, [x20, #0x8]
100a4a7b8:     	ldr	x8, [x8, #0x30]
100a4a7bc:     	mov	x0, x20
100a4a7c0:     	blr	x8
100a4a7c4:     	ldr	x0, [sp, #0xd8]
100a4a7c8:     	cbz	x0, 0x100a4a7e8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x5e4>
100a4a7cc:     	ldr	x8, [x0]
100a4a7d0:     	subs	x8, x8, #0x1
100a4a7d4:     	str	x8, [x0]
100a4a7d8:     	b.ne	0x100a4a7e8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x5e4>
100a4a7dc:     	ldr	x8, [x0, #0x8]
100a4a7e0:     	ldr	x8, [x8, #0x30]
100a4a7e4:     	blr	x8
100a4a7e8:     	ldr	x0, [sp, #0xd0]
100a4a7ec:     	cbz	x0, 0x100a4a80c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x608>
100a4a7f0:     	ldr	x8, [x0]
100a4a7f4:     	subs	x8, x8, #0x1
100a4a7f8:     	str	x8, [x0]
100a4a7fc:     	b.ne	0x100a4a80c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x608>
100a4a800:     	ldr	x8, [x0, #0x8]
100a4a804:     	ldr	x8, [x8, #0x30]
100a4a808:     	blr	x8
100a4a80c:     	ldur	q0, [x29, #-0x100]
100a4a810:     	stur	q0, [x29, #-0xa0]
100a4a814:     	ldur	x8, [x29, #-0xf0]
100a4a818:     	stur	x8, [x29, #-0x90]
100a4a81c:     	ldr	x8, [x24]
100a4a820:     	subs	x8, x8, #0x1
100a4a824:     	str	x8, [x24]
100a4a828:     	ldr	x20, [sp, #0x100]
100a4a82c:     	b.eq	0x100a4a924 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x720>
100a4a830:     	ldr	x8, [x20]
100a4a834:     	subs	x8, x8, #0x1
100a4a838:     	str	x8, [x20]
100a4a83c:     	b.eq	0x100a4a944 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x740>
100a4a840:     	ldr	x8, [x22]
100a4a844:     	subs	x8, x8, #0x1
100a4a848:     	str	x8, [x22]
100a4a84c:     	b.eq	0x100a4a964 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x760>
100a4a850:     	ldr	x8, [x19]
100a4a854:     	subs	x8, x8, #0x1
100a4a858:     	str	x8, [x19]
100a4a85c:     	b.eq	0x100a4a984 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x780>
100a4a860:     	ldur	x8, [x29, #-0x90]
100a4a864:     	ldp	x0, x20, [x23, #0x60]
100a4a868:     	ldr	x19, [x23, #0x70]
100a4a86c:     	ldur	q0, [x29, #-0xa0]
100a4a870:     	str	q0, [x23, #0x60]
100a4a874:     	str	x8, [x23, #0x70]
100a4a878:     	cbz	x0, 0x100a4a898 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x694>
100a4a87c:     	ldr	x8, [x0]
100a4a880:     	subs	x8, x8, #0x1
100a4a884:     	str	x8, [x0]
100a4a888:     	b.ne	0x100a4a898 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x694>
100a4a88c:     	ldr	x8, [x0, #0x8]
100a4a890:     	ldr	x8, [x8, #0x30]
100a4a894:     	blr	x8
100a4a898:     	cbz	x20, 0x100a4a8bc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x6b8>
100a4a89c:     	ldr	x8, [x20]
100a4a8a0:     	subs	x8, x8, #0x1
100a4a8a4:     	str	x8, [x20]
100a4a8a8:     	b.ne	0x100a4a8bc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x6b8>
100a4a8ac:     	ldr	x8, [x20, #0x8]
100a4a8b0:     	ldr	x8, [x8, #0x30]
100a4a8b4:     	mov	x0, x20
100a4a8b8:     	blr	x8
100a4a8bc:     	mov	x0, #0x0                ; =0
100a4a8c0:     	cbz	x19, 0x100a4a8ec <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x6e8>
100a4a8c4:     	ldr	x8, [x19]
100a4a8c8:     	subs	x8, x8, #0x1
100a4a8cc:     	str	x8, [x19]
100a4a8d0:     	b.ne	0x100a4a8ec <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x6e8>
100a4a8d4:     	ldr	x8, [x19, #0x8]
100a4a8d8:     	ldr	x8, [x8, #0x30]
100a4a8dc:     	mov	x20, x0
100a4a8e0:     	mov	x0, x19
100a4a8e4:     	blr	x8
100a4a8e8:     	mov	x0, x20
100a4a8ec:     	ldur	x8, [x29, #-0x60]
100a4a8f0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4a8f4:     	ldr	x9, [x9, #0x10]
100a4a8f8:     	ldr	x9, [x9]
100a4a8fc:     	cmp	x9, x8
100a4a900:     	b.ne	0x100a4ba74 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1870>
100a4a904:     	add	sp, sp, #0x1c0
100a4a908:     	ldp	x29, x30, [sp, #0x50]
100a4a90c:     	ldp	x20, x19, [sp, #0x40]
100a4a910:     	ldp	x22, x21, [sp, #0x30]
100a4a914:     	ldp	x24, x23, [sp, #0x20]
100a4a918:     	ldp	x26, x25, [sp, #0x10]
100a4a91c:     	ldp	x28, x27, [sp], #0x60
100a4a920:     	ret
100a4a924:     	ldr	x8, [x24, #0x8]
100a4a928:     	ldr	x8, [x8, #0x30]
100a4a92c:     	mov	x0, x24
100a4a930:     	blr	x8
100a4a934:     	ldr	x8, [x20]
100a4a938:     	subs	x8, x8, #0x1
100a4a93c:     	str	x8, [x20]
100a4a940:     	b.ne	0x100a4a840 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x63c>
100a4a944:     	ldr	x8, [x20, #0x8]
100a4a948:     	ldr	x8, [x8, #0x30]
100a4a94c:     	mov	x0, x20
100a4a950:     	blr	x8
100a4a954:     	ldr	x8, [x22]
100a4a958:     	subs	x8, x8, #0x1
100a4a95c:     	str	x8, [x22]
100a4a960:     	b.ne	0x100a4a850 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x64c>
100a4a964:     	ldr	x8, [x22, #0x8]
100a4a968:     	ldr	x8, [x8, #0x30]
100a4a96c:     	mov	x0, x22
100a4a970:     	blr	x8
100a4a974:     	ldr	x8, [x19]
100a4a978:     	subs	x8, x8, #0x1
100a4a97c:     	str	x8, [x19]
100a4a980:     	b.ne	0x100a4a860 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x65c>
100a4a984:     	ldr	x8, [x19, #0x8]
100a4a988:     	ldr	x8, [x8, #0x30]
100a4a98c:     	mov	x0, x19
100a4a990:     	blr	x8
100a4a994:     	b	0x100a4a860 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x65c>
100a4a998:     	ldr	x8, [x0, #0x8]
100a4a99c:     	ldr	x8, [x8, #0x30]
100a4a9a0:     	blr	x8
100a4a9a4:     	ldr	x8, [x21]
100a4a9a8:     	subs	x8, x8, #0x1
100a4a9ac:     	str	x8, [x21]
100a4a9b0:     	ldr	x24, [sp, #0x108]
100a4a9b4:     	b.ne	0x100a4a634 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x430>
100a4a9b8:     	b	0x100a4a624 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x420>
100a4a9bc:     	mov	x0, x22
100a4a9c0:     	bl	0x1024b0700 <_MAKE_ITERATOR>
100a4a9c4:     	mov	x20, x0
100a4a9c8:     	ldr	x8, [x22]
100a4a9cc:     	subs	x8, x8, #0x1
100a4a9d0:     	str	x8, [x22]
100a4a9d4:     	b.ne	0x100a4a9e8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x7e4>
100a4a9d8:     	ldr	x8, [x22, #0x8]
100a4a9dc:     	ldr	x8, [x8, #0x30]
100a4a9e0:     	mov	x0, x22
100a4a9e4:     	blr	x8
100a4a9e8:     	cbz	x20, 0x100a4a414 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x210>
100a4a9ec:     	mov	x0, x20
100a4a9f0:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100a4a9f4:     	stur	x0, [x29, #-0x80]
100a4a9f8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a4a9fc:     	ldr	x1, [x8, #0xc00]
100a4aa00:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4aa04:     	add	x8, x8, #0x590
100a4aa08:     	ldr	x2, [x8, #0x228]
100a4aa0c:     	ldr	x3, [x8, #0x5d8]
100a4aa10:     	ldr	x4, [x8]
100a4aa14:     	adrp	x0, 0x100a4d000 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2dfc>
100a4aa18:     	add	x0, x0, #0x5b0
100a4aa1c:     	sub	x5, x29, #0x80
100a4aa20:     	mov	w6, #0x1                ; =1
100a4aa24:     	mov	w7, #0x478              ; =1144
100a4aa28:     	bl	0x102405f44 <_Nuitka_Generator_New>
100a4aa2c:     	mov	x22, x0
100a4aa30:     	ldr	x8, [x20]
100a4aa34:     	subs	x8, x8, #0x1
100a4aa38:     	str	x8, [x20]
100a4aa3c:     	b.ne	0x100a4aa50 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x84c>
100a4aa40:     	ldr	x8, [x20, #0x8]
100a4aa44:     	ldr	x8, [x8, #0x30]
100a4aa48:     	mov	x0, x20
100a4aa4c:     	blr	x8
100a4aa50:     	mov	x0, x23
100a4aa54:     	mov	x1, x22
100a4aa58:     	bl	0x10256facc <_BUILTIN_ANY>
100a4aa5c:     	mov	x20, x0
100a4aa60:     	ldr	x8, [x22]
100a4aa64:     	subs	x8, x8, #0x1
100a4aa68:     	str	x8, [x22]
100a4aa6c:     	b.ne	0x100a4aa80 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x87c>
100a4aa70:     	ldr	x8, [x22, #0x8]
100a4aa74:     	ldr	x8, [x8, #0x30]
100a4aa78:     	mov	x0, x22
100a4aa7c:     	blr	x8
100a4aa80:     	cbz	x20, 0x100a4a414 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x210>
100a4aa84:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4aa88:     	ldr	x27, [x27, #0x3a0]
100a4aa8c:     	cmp	x20, x27
100a4aa90:     	b.eq	0x100a4ab1c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x918>
100a4aa94:     	mov	w22, #0x0               ; =0
100a4aa98:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4aa9c:     	ldr	x8, [x8, #0x380]
100a4aaa0:     	cmp	x20, x8
100a4aaa4:     	b.eq	0x100a4ab20 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x91c>
100a4aaa8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4aaac:     	ldr	x8, [x8, #0x388]
100a4aab0:     	cmp	x20, x8
100a4aab4:     	b.eq	0x100a4ab20 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x91c>
100a4aab8:     	ldr	x8, [x20, #0x8]
100a4aabc:     	ldr	x9, [x8, #0x60]
100a4aac0:     	cbz	x9, 0x100a4aadc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x8d8>
100a4aac4:     	ldr	x9, [x9, #0x48]
100a4aac8:     	cbz	x9, 0x100a4aadc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x8d8>
100a4aacc:     	mov	x0, x20
100a4aad0:     	blr	x9
100a4aad4:     	sxtw	x0, w0
100a4aad8:     	b	0x100a4ab10 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x90c>
100a4aadc:     	ldr	x9, [x8, #0x70]
100a4aae0:     	cbz	x9, 0x100a4aaf8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x8f4>
100a4aae4:     	ldr	x9, [x9]
100a4aae8:     	cbz	x9, 0x100a4aaf8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x8f4>
100a4aaec:     	mov	x0, x20
100a4aaf0:     	blr	x9
100a4aaf4:     	b	0x100a4ab10 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x90c>
100a4aaf8:     	ldr	x8, [x8, #0x68]
100a4aafc:     	cbz	x8, 0x100a4ab1c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x918>
100a4ab00:     	ldr	x8, [x8]
100a4ab04:     	cbz	x8, 0x100a4ab1c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x918>
100a4ab08:     	mov	x0, x20
100a4ab0c:     	blr	x8
100a4ab10:     	cmp	x0, #0x0
100a4ab14:     	cset	w22, gt
100a4ab18:     	b	0x100a4ab20 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x91c>
100a4ab1c:     	mov	w22, #0x1               ; =1
100a4ab20:     	ldr	x8, [x20]
100a4ab24:     	subs	x8, x8, #0x1
100a4ab28:     	str	x8, [x20]
100a4ab2c:     	b.ne	0x100a4ab40 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x93c>
100a4ab30:     	ldr	x8, [x20, #0x8]
100a4ab34:     	ldr	x8, [x8, #0x30]
100a4ab38:     	mov	x0, x20
100a4ab3c:     	blr	x8
100a4ab40:     	cbz	w22, 0x100a4ae24 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xc20>
100a4ab44:     	stp	xzr, xzr, [sp, #0xa8]
100a4ab48:     	stp	xzr, xzr, [sp, #0xb8]
100a4ab4c:     	stp	xzr, xzr, [sp, #0xe0]
100a4ab50:     	stp	xzr, x21, [sp, #0xd0]
100a4ab54:     	mov	x27, #0x0               ; =0
100a4ab58:     	mov	x26, #0x0               ; =0
100a4ab5c:     	mov	x25, #0x0               ; =0
100a4ab60:     	mov	x24, #0x0               ; =0
100a4ab64:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4ab68:     	ldr	x0, [x0, #0x388]
100a4ab6c:     	ldr	x8, [x0]
100a4ab70:     	add	x8, x8, #0x1
100a4ab74:     	str	x8, [x0]
100a4ab78:     	ldr	x8, [x23, #0x38]
100a4ab7c:     	ldr	x9, [x8, #0x8]
100a4ab80:     	ldp	x20, x9, [x9, #0x28]
100a4ab84:     	str	x9, [x8, #0x8]
100a4ab88:     	mov	w8, #-0x1               ; =-1
100a4ab8c:     	str	w8, [x20, #0x40]
100a4ab90:     	ldr	x8, [x20, #0x10]
100a4ab94:     	mov	x21, x0
100a4ab98:     	ldr	x22, [sp, #0xc8]
100a4ab9c:     	ldr	x23, [sp, #0x108]
100a4aba0:     	cbz	x8, 0x100a4abcc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x9c8>
100a4aba4:     	str	xzr, [x20, #0x10]
100a4aba8:     	ldr	x9, [x8]
100a4abac:     	subs	x9, x9, #0x1
100a4abb0:     	str	x9, [x8]
100a4abb4:     	b.ne	0x100a4abcc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x9c8>
100a4abb8:     	ldr	x9, [x8, #0x8]
100a4abbc:     	ldr	x9, [x9, #0x30]
100a4abc0:     	mov	x0, x8
100a4abc4:     	blr	x9
100a4abc8:     	mov	x0, x21
100a4abcc:     	ldr	x8, [x20]
100a4abd0:     	subs	x8, x8, #0x1
100a4abd4:     	str	x8, [x20]
100a4abd8:     	ldr	x9, [sp, #0xd8]
100a4abdc:     	b.ne	0x100a4abf8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x9f4>
100a4abe0:     	ldr	x8, [x20, #0x8]
100a4abe4:     	ldr	x8, [x8, #0x30]
100a4abe8:     	mov	x0, x20
100a4abec:     	blr	x8
100a4abf0:     	ldr	x9, [sp, #0xd8]
100a4abf4:     	mov	x0, x21
100a4abf8:     	str	xzr, [x20, #0x88]
100a4abfc:     	cbz	x9, 0x100a4ac24 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xa20>
100a4ac00:     	ldr	x8, [x9]
100a4ac04:     	subs	x8, x8, #0x1
100a4ac08:     	str	x8, [x9]
100a4ac0c:     	b.ne	0x100a4ac24 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xa20>
100a4ac10:     	ldr	x8, [x9, #0x8]
100a4ac14:     	ldr	x8, [x8, #0x30]
100a4ac18:     	mov	x0, x9
100a4ac1c:     	blr	x8
100a4ac20:     	mov	x0, x21
100a4ac24:     	cbz	x24, 0x100a4ac4c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xa48>
100a4ac28:     	ldr	x8, [x24]
100a4ac2c:     	subs	x8, x8, #0x1
100a4ac30:     	str	x8, [x24]
100a4ac34:     	b.ne	0x100a4ac4c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xa48>
100a4ac38:     	ldr	x8, [x24, #0x8]
100a4ac3c:     	ldr	x8, [x8, #0x30]
100a4ac40:     	mov	x0, x24
100a4ac44:     	blr	x8
100a4ac48:     	mov	x0, x21
100a4ac4c:     	cbz	x25, 0x100a4ac74 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xa70>
100a4ac50:     	ldr	x8, [x25]
100a4ac54:     	subs	x8, x8, #0x1
100a4ac58:     	str	x8, [x25]
100a4ac5c:     	b.ne	0x100a4ac74 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xa70>
100a4ac60:     	ldr	x8, [x25, #0x8]
100a4ac64:     	ldr	x8, [x8, #0x30]
100a4ac68:     	mov	x0, x25
100a4ac6c:     	blr	x8
100a4ac70:     	mov	x0, x21
100a4ac74:     	cbz	x26, 0x100a4ac9c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xa98>
100a4ac78:     	ldr	x8, [x26]
100a4ac7c:     	subs	x8, x8, #0x1
100a4ac80:     	str	x8, [x26]
100a4ac84:     	b.ne	0x100a4ac9c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xa98>
100a4ac88:     	ldr	x8, [x26, #0x8]
100a4ac8c:     	ldr	x8, [x8, #0x30]
100a4ac90:     	mov	x0, x26
100a4ac94:     	blr	x8
100a4ac98:     	mov	x0, x21
100a4ac9c:     	cbz	x27, 0x100a4acc4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xac0>
100a4aca0:     	ldr	x8, [x27]
100a4aca4:     	subs	x8, x8, #0x1
100a4aca8:     	str	x8, [x27]
100a4acac:     	b.ne	0x100a4acc4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xac0>
100a4acb0:     	ldr	x8, [x27, #0x8]
100a4acb4:     	ldr	x8, [x8, #0x30]
100a4acb8:     	mov	x0, x27
100a4acbc:     	blr	x8
100a4acc0:     	mov	x0, x21
100a4acc4:     	ldr	x9, [sp, #0xd0]
100a4acc8:     	ldp	x20, x24, [sp, #0xb8]
100a4accc:     	ldp	x26, x25, [sp, #0xe0]
100a4acd0:     	cbz	x9, 0x100a4acf8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xaf4>
100a4acd4:     	ldr	x8, [x9]
100a4acd8:     	subs	x8, x8, #0x1
100a4acdc:     	str	x8, [x9]
100a4ace0:     	b.ne	0x100a4acf8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xaf4>
100a4ace4:     	ldr	x8, [x9, #0x8]
100a4ace8:     	ldr	x8, [x8, #0x30]
100a4acec:     	mov	x0, x9
100a4acf0:     	blr	x8
100a4acf4:     	mov	x0, x21
100a4acf8:     	cbz	x20, 0x100a4ad20 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xb1c>
100a4acfc:     	ldr	x8, [x20]
100a4ad00:     	subs	x8, x8, #0x1
100a4ad04:     	str	x8, [x20]
100a4ad08:     	b.ne	0x100a4ad20 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xb1c>
100a4ad0c:     	ldr	x8, [x20, #0x8]
100a4ad10:     	ldr	x8, [x8, #0x30]
100a4ad14:     	mov	x0, x20
100a4ad18:     	blr	x8
100a4ad1c:     	mov	x0, x21
100a4ad20:     	cbz	x26, 0x100a4ad48 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xb44>
100a4ad24:     	ldr	x8, [x26]
100a4ad28:     	subs	x8, x8, #0x1
100a4ad2c:     	str	x8, [x26]
100a4ad30:     	b.ne	0x100a4ad48 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xb44>
100a4ad34:     	ldr	x8, [x26, #0x8]
100a4ad38:     	ldr	x8, [x8, #0x30]
100a4ad3c:     	mov	x0, x26
100a4ad40:     	blr	x8
100a4ad44:     	mov	x0, x21
100a4ad48:     	cbz	x25, 0x100a4ad70 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xb6c>
100a4ad4c:     	ldr	x8, [x25]
100a4ad50:     	subs	x8, x8, #0x1
100a4ad54:     	str	x8, [x25]
100a4ad58:     	b.ne	0x100a4ad70 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xb6c>
100a4ad5c:     	ldr	x8, [x25, #0x8]
100a4ad60:     	ldr	x8, [x8, #0x30]
100a4ad64:     	mov	x0, x25
100a4ad68:     	blr	x8
100a4ad6c:     	mov	x0, x21
100a4ad70:     	cbz	x24, 0x100a4ad98 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xb94>
100a4ad74:     	ldr	x8, [x24]
100a4ad78:     	subs	x8, x8, #0x1
100a4ad7c:     	str	x8, [x24]
100a4ad80:     	b.ne	0x100a4ad98 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xb94>
100a4ad84:     	ldr	x8, [x24, #0x8]
100a4ad88:     	ldr	x8, [x8, #0x30]
100a4ad8c:     	mov	x0, x24
100a4ad90:     	blr	x8
100a4ad94:     	mov	x0, x21
100a4ad98:     	ldr	x9, [sp, #0xa8]
100a4ad9c:     	cbz	x9, 0x100a4adc4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xbc0>
100a4ada0:     	ldr	x8, [x9]
100a4ada4:     	subs	x8, x8, #0x1
100a4ada8:     	str	x8, [x9]
100a4adac:     	b.ne	0x100a4adc4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xbc0>
100a4adb0:     	ldr	x8, [x9, #0x8]
100a4adb4:     	ldr	x8, [x8, #0x30]
100a4adb8:     	mov	x0, x9
100a4adbc:     	blr	x8
100a4adc0:     	mov	x0, x21
100a4adc4:     	ldr	x9, [sp, #0xb0]
100a4adc8:     	cbz	x9, 0x100a4adf0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xbec>
100a4adcc:     	ldr	x8, [x9]
100a4add0:     	subs	x8, x8, #0x1
100a4add4:     	str	x8, [x9]
100a4add8:     	b.ne	0x100a4adf0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xbec>
100a4addc:     	ldr	x8, [x9, #0x8]
100a4ade0:     	ldr	x8, [x8, #0x30]
100a4ade4:     	mov	x0, x9
100a4ade8:     	blr	x8
100a4adec:     	mov	x0, x21
100a4adf0:     	ldr	x8, [x23]
100a4adf4:     	subs	x8, x8, #0x1
100a4adf8:     	str	x8, [x23]
100a4adfc:     	b.eq	0x100a4ae48 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xc44>
100a4ae00:     	ldr	x8, [x28]
100a4ae04:     	subs	x8, x8, #0x1
100a4ae08:     	str	x8, [x28]
100a4ae0c:     	b.eq	0x100a4ae6c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xc68>
100a4ae10:     	ldr	x8, [x22]
100a4ae14:     	subs	x8, x8, #0x1
100a4ae18:     	str	x8, [x22]
100a4ae1c:     	b.ne	0x100a4a8c4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x6c0>
100a4ae20:     	b	0x100a4ae90 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xc8c>
100a4ae24:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4ae28:     	ldr	x1, [x1, #0x98]
100a4ae2c:     	mov	x0, x19
100a4ae30:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a4ae34:     	cbz	w0, 0x100a4b090 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xe8c>
100a4ae38:     	cmn	w0, #0x1
100a4ae3c:     	b.ne	0x100a4aea8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xca4>
100a4ae40:     	mov	x0, #0x0                ; =0
100a4ae44:     	b	0x100a4af64 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xd60>
100a4ae48:     	ldr	x8, [x23, #0x8]
100a4ae4c:     	ldr	x8, [x8, #0x30]
100a4ae50:     	mov	x0, x23
100a4ae54:     	blr	x8
100a4ae58:     	mov	x0, x21
100a4ae5c:     	ldr	x8, [x28]
100a4ae60:     	subs	x8, x8, #0x1
100a4ae64:     	str	x8, [x28]
100a4ae68:     	b.ne	0x100a4ae10 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xc0c>
100a4ae6c:     	ldr	x8, [x28, #0x8]
100a4ae70:     	ldr	x8, [x8, #0x30]
100a4ae74:     	mov	x0, x28
100a4ae78:     	blr	x8
100a4ae7c:     	mov	x0, x21
100a4ae80:     	ldr	x8, [x22]
100a4ae84:     	subs	x8, x8, #0x1
100a4ae88:     	str	x8, [x22]
100a4ae8c:     	b.ne	0x100a4a8c4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x6c0>
100a4ae90:     	ldr	x8, [x22, #0x8]
100a4ae94:     	ldr	x8, [x8, #0x30]
100a4ae98:     	mov	x0, x22
100a4ae9c:     	blr	x8
100a4aea0:     	mov	x0, x21
100a4aea4:     	b	0x100a4a8c4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x6c0>
100a4aea8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4aeac:     	add	x8, x8, #0xf78
100a4aeb0:     	ldr	x2, [x8, #0x160]
100a4aeb4:     	mov	x0, x23
100a4aeb8:     	mov	x1, x19
100a4aebc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4aec0:     	cbz	x0, 0x100a4af64 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xd60>
100a4aec4:     	mov	x20, x0
100a4aec8:     	mov	w8, #0xa1               ; =161
100a4aecc:     	str	w8, [x24, #0x28]
100a4aed0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4aed4:     	ldr	x2, [x8, #0x818]
100a4aed8:     	mov	x0, x23
100a4aedc:     	mov	x1, x20
100a4aee0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a4aee4:     	mov	x9, x0
100a4aee8:     	ldr	x8, [x20]
100a4aeec:     	subs	x8, x8, #0x1
100a4aef0:     	str	x8, [x20]
100a4aef4:     	b.ne	0x100a4af10 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xd0c>
100a4aef8:     	ldr	x8, [x20, #0x8]
100a4aefc:     	ldr	x8, [x8, #0x30]
100a4af00:     	mov	x0, x20
100a4af04:     	mov	x20, x9
100a4af08:     	blr	x8
100a4af0c:     	mov	x9, x20
100a4af10:     	cbz	x9, 0x100a4ae40 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xc3c>
100a4af14:     	cmp	x9, x27
100a4af18:     	b.eq	0x100a4afac <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xda8>
100a4af1c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4af20:     	ldr	x8, [x8, #0x380]
100a4af24:     	cmp	x9, x8
100a4af28:     	b.eq	0x100a4b070 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xe6c>
100a4af2c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4af30:     	ldr	x8, [x8, #0x388]
100a4af34:     	cmp	x9, x8
100a4af38:     	b.eq	0x100a4b070 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xe6c>
100a4af3c:     	str	x9, [sp, #0xd8]
100a4af40:     	ldr	x8, [x9, #0x8]
100a4af44:     	ldr	x9, [x8, #0x60]
100a4af48:     	cbz	x9, 0x100a4afb4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xdb0>
100a4af4c:     	ldr	x9, [x9, #0x48]
100a4af50:     	cbz	x9, 0x100a4afb4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xdb0>
100a4af54:     	ldr	x0, [sp, #0xd8]
100a4af58:     	blr	x9
100a4af5c:     	sxtw	x0, w0
100a4af60:     	b	0x100a4afe8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xde4>
100a4af64:     	mov	x26, #0x0               ; =0
100a4af68:     	mov	x15, #0x0               ; =0
100a4af6c:     	mov	x16, #0x0               ; =0
100a4af70:     	mov	x17, #0x0               ; =0
100a4af74:     	mov	x14, #0x0               ; =0
100a4af78:     	mov	x12, #0x0               ; =0
100a4af7c:     	mov	x13, #0x0               ; =0
100a4af80:     	mov	x11, #0x0               ; =0
100a4af84:     	mov	x10, #0x0               ; =0
100a4af88:     	mov	x25, #0x0               ; =0
100a4af8c:     	ldr	q0, [x23, #0x60]
100a4af90:     	stur	q0, [x29, #-0xa0]
100a4af94:     	ldr	x8, [x23, #0x70]
100a4af98:     	stur	x8, [x29, #-0x90]
100a4af9c:     	stp	xzr, xzr, [x23, #0x68]
100a4afa0:     	str	xzr, [x23, #0x60]
100a4afa4:     	mov	w1, #0xa1               ; =161
100a4afa8:     	b	0x100a4a45c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x258>
100a4afac:     	str	x27, [sp, #0xd8]
100a4afb0:     	b	0x100a4b0a0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xe9c>
100a4afb4:     	ldr	x9, [x8, #0x70]
100a4afb8:     	cbz	x9, 0x100a4afd0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xdcc>
100a4afbc:     	ldr	x9, [x9]
100a4afc0:     	cbz	x9, 0x100a4afd0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xdcc>
100a4afc4:     	ldr	x0, [sp, #0xd8]
100a4afc8:     	blr	x9
100a4afcc:     	b	0x100a4afe8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xde4>
100a4afd0:     	ldr	x8, [x8, #0x68]
100a4afd4:     	cbz	x8, 0x100a4b0a0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xe9c>
100a4afd8:     	ldr	x8, [x8]
100a4afdc:     	cbz	x8, 0x100a4b0a0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xe9c>
100a4afe0:     	ldr	x0, [sp, #0xd8]
100a4afe4:     	blr	x8
100a4afe8:     	cmp	x0, #0x0
100a4afec:     	b.gt	0x100a4b0a0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xe9c>
100a4aff0:     	ldr	x9, [sp, #0xd8]
100a4aff4:     	cbz	x0, 0x100a4b070 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xe6c>
100a4aff8:     	ldr	q0, [x23, #0x60]
100a4affc:     	stur	q0, [x29, #-0xa0]
100a4b000:     	ldr	x8, [x23, #0x70]
100a4b004:     	stur	x8, [x29, #-0x90]
100a4b008:     	stp	xzr, xzr, [x23, #0x68]
100a4b00c:     	mov	x20, x23
100a4b010:     	str	xzr, [x23, #0x60]
100a4b014:     	ldr	x8, [x9]
100a4b018:     	subs	x8, x8, #0x1
100a4b01c:     	str	x8, [x9]
100a4b020:     	b.ne	0x100a4b034 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xe30>
100a4b024:     	ldr	x0, [sp, #0xd8]
100a4b028:     	ldr	x8, [x0, #0x8]
100a4b02c:     	ldr	x8, [x8, #0x30]
100a4b030:     	blr	x8
100a4b034:     	mov	x0, #0x0                ; =0
100a4b038:     	mov	x26, #0x0               ; =0
100a4b03c:     	mov	x15, #0x0               ; =0
100a4b040:     	mov	x16, #0x0               ; =0
100a4b044:     	mov	x17, #0x0               ; =0
100a4b048:     	mov	x14, #0x0               ; =0
100a4b04c:     	mov	x12, #0x0               ; =0
100a4b050:     	mov	x13, #0x0               ; =0
100a4b054:     	mov	x11, #0x0               ; =0
100a4b058:     	mov	x10, #0x0               ; =0
100a4b05c:     	mov	x25, #0x0               ; =0
100a4b060:     	mov	w1, #0xa1               ; =161
100a4b064:     	mov	x9, x21
100a4b068:     	mov	x23, x20
100a4b06c:     	b	0x100a4a460 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x25c>
100a4b070:     	ldr	x8, [x9]
100a4b074:     	subs	x8, x8, #0x1
100a4b078:     	str	x8, [x9]
100a4b07c:     	b.ne	0x100a4b090 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xe8c>
100a4b080:     	ldr	x8, [x9, #0x8]
100a4b084:     	ldr	x8, [x8, #0x30]
100a4b088:     	mov	x0, x9
100a4b08c:     	blr	x8
100a4b090:     	ldr	x8, [x21]
100a4b094:     	add	x8, x8, #0x1
100a4b098:     	str	x8, [x21]
100a4b09c:     	str	x21, [sp, #0xd8]
100a4b0a0:     	ldr	x8, [x21]
100a4b0a4:     	subs	x8, x8, #0x1
100a4b0a8:     	str	x8, [x21]
100a4b0ac:     	b.ne	0x100a4b0c0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xebc>
100a4b0b0:     	ldr	x8, [x21, #0x8]
100a4b0b4:     	ldr	x8, [x8, #0x30]
100a4b0b8:     	mov	x0, x21
100a4b0bc:     	blr	x8
100a4b0c0:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4b0c4:     	ldr	x1, [x1, #0x98]
100a4b0c8:     	mov	x0, x19
100a4b0cc:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a4b0d0:     	cbz	w0, 0x100a4b0e4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xee0>
100a4b0d4:     	cmn	w0, #0x1
100a4b0d8:     	b.ne	0x100a4b10c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xf08>
100a4b0dc:     	mov	x0, #0x0                ; =0
100a4b0e0:     	b	0x100a4b5a8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x13a4>
100a4b0e4:     	bl	0x100a45fdc <_module_var_accessor_backend$services$custom_provider_video_contracts$document_contracts>
100a4b0e8:     	cbz	x0, 0x100a4ba78 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1874>
100a4b0ec:     	mov	x1, x0
100a4b0f0:     	mov	w8, #0xa2               ; =162
100a4b0f4:     	str	w8, [x24, #0x28]
100a4b0f8:     	mov	x0, x23
100a4b0fc:     	ldr	x2, [sp, #0xd8]
100a4b100:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a4b104:     	cbnz	x0, 0x100a4b198 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xf94>
100a4b108:     	b	0x100a4b5a8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x13a4>
100a4b10c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4b110:     	add	x8, x8, #0xf78
100a4b114:     	ldr	x2, [x8, #0x160]
100a4b118:     	mov	x0, x23
100a4b11c:     	mov	x1, x19
100a4b120:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4b124:     	cbz	x0, 0x100a4b5a8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x13a4>
100a4b128:     	mov	x20, x0
100a4b12c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4b130:     	ldr	x22, [x8, #0x7a8]
100a4b134:     	bl	0x100a45fdc <_module_var_accessor_backend$services$custom_provider_video_contracts$document_contracts>
100a4b138:     	cbz	x0, 0x100a4bbf8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x19f4>
100a4b13c:     	mov	x1, x0
100a4b140:     	mov	w25, #0xa2              ; =162
100a4b144:     	str	w25, [x24, #0x28]
100a4b148:     	mov	x0, x23
100a4b14c:     	ldr	x2, [sp, #0xd8]
100a4b150:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a4b154:     	cbz	x0, 0x100a4b474 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1270>
100a4b158:     	mov	x21, x0
100a4b15c:     	str	w25, [x24, #0x28]
100a4b160:     	stp	x22, x0, [x29, #-0x80]
100a4b164:     	sub	x2, x29, #0x80
100a4b168:     	mov	x0, x23
100a4b16c:     	mov	x1, x20
100a4b170:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a4b174:     	ldr	x8, [x20]
100a4b178:     	subs	x8, x8, #0x1
100a4b17c:     	str	x8, [x20]
100a4b180:     	b.eq	0x100a4b564 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1360>
100a4b184:     	ldr	x8, [x21]
100a4b188:     	subs	x8, x8, #0x1
100a4b18c:     	str	x8, [x21]
100a4b190:     	b.eq	0x100a4b58c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1388>
100a4b194:     	cbz	x0, 0x100a4b5a8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x13a4>
100a4b198:     	str	x0, [sp, #0xa0]
100a4b19c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a4b1a0:     	ldr	x0, [x8, #0xc08]
100a4b1a4:     	ldr	x21, [x0, #0x20]
100a4b1a8:     	ldrb	w8, [x21, #0xa]
100a4b1ac:     	cbz	w8, 0x100a4bb54 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1950>
100a4b1b0:     	ldr	w8, [x21, #0xc]
100a4b1b4:     	cbnz	w8, 0x100a4b1cc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xfc8>
100a4b1b8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a4b1bc:     	ldr	w8, [x9, #0xc78]
100a4b1c0:     	add	w10, w8, #0x1
100a4b1c4:     	str	w10, [x9, #0xc78]
100a4b1c8:     	str	w8, [x21, #0xc]
100a4b1cc:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a4b1d0:     	ldr	w10, [x9, #0xc8c]
100a4b1d4:     	cmp	w8, w10
100a4b1d8:     	b.ne	0x100a4b1e8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xfe4>
100a4b1dc:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4b1e0:     	ldr	x0, [x8, #0x6c8]
100a4b1e4:     	b	0x100a4b208 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1004>
100a4b1e8:     	str	w8, [x9, #0xc8c]
100a4b1ec:     	adrp	x20, 0x10260f000 <__MergedGlobals.122+0x600>
100a4b1f0:     	add	x20, x20, #0x6c8
100a4b1f4:     	ldr	x1, [x20, #0x3c0]
100a4b1f8:     	ldr	x2, [x1, #0x18]
100a4b1fc:     	mov	x0, x21
100a4b200:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a4b204:     	str	x0, [x20]
100a4b208:     	tbnz	x0, #0x3f, 0x100a4bb94 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1990>
100a4b20c:     	ldrb	w8, [x21, #0x9]
100a4b210:     	mov	w9, #0x1                ; =1
100a4b214:     	lsl	x8, x9, x8
100a4b218:     	add	x8, x21, x8
100a4b21c:     	add	x22, x8, #0x20
100a4b220:     	add	x8, x22, x0, lsl #4
100a4b224:     	ldr	x20, [x8, #0x8]
100a4b228:     	cbz	x20, 0x100a4bb68 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1964>
100a4b22c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4b230:     	add	x8, x8, #0xf78
100a4b234:     	ldr	x2, [x8, #0x160]
100a4b238:     	mov	x0, x23
100a4b23c:     	mov	x1, x28
100a4b240:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4b244:     	cbz	x0, 0x100a4b3dc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x11d8>
100a4b248:     	mov	x25, x0
100a4b24c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4b250:     	ldr	x21, [x8, #0xa90]
100a4b254:     	mov	x0, x23
100a4b258:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a4b25c:     	mov	x22, x0
100a4b260:     	mov	w8, #0xa3               ; =163
100a4b264:     	str	w8, [x24, #0x28]
100a4b268:     	stp	x21, x0, [x29, #-0x80]
100a4b26c:     	sub	x2, x29, #0x80
100a4b270:     	mov	x0, x23
100a4b274:     	mov	x1, x25
100a4b278:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a4b27c:     	mov	x21, x0
100a4b280:     	ldr	x8, [x25]
100a4b284:     	subs	x8, x8, #0x1
100a4b288:     	str	x8, [x25]
100a4b28c:     	b.eq	0x100a4b4dc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x12d8>
100a4b290:     	ldr	x8, [x22]
100a4b294:     	subs	x8, x8, #0x1
100a4b298:     	str	x8, [x22]
100a4b29c:     	ldr	x9, [sp, #0xd8]
100a4b2a0:     	b.eq	0x100a4b500 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x12fc>
100a4b2a4:     	ldr	x25, [sp, #0xa0]
100a4b2a8:     	cbz	x21, 0x100a4b51c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1318>
100a4b2ac:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4b2b0:     	add	x8, x8, #0xf78
100a4b2b4:     	ldr	x2, [x8, #0x160]
100a4b2b8:     	mov	x0, x23
100a4b2bc:     	mov	x1, x21
100a4b2c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4b2c4:     	mov	x22, x0
100a4b2c8:     	ldr	x8, [x21]
100a4b2cc:     	subs	x8, x8, #0x1
100a4b2d0:     	str	x8, [x21]
100a4b2d4:     	b.ne	0x100a4b2e8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x10e4>
100a4b2d8:     	ldr	x8, [x21, #0x8]
100a4b2dc:     	ldr	x8, [x8, #0x30]
100a4b2e0:     	mov	x0, x21
100a4b2e4:     	blr	x8
100a4b2e8:     	cbz	x22, 0x100a4b428 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1224>
100a4b2ec:     	mov	w8, #0xa3               ; =163
100a4b2f0:     	str	w8, [x24, #0x28]
100a4b2f4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4b2f8:     	ldr	x2, [x8, #0xa98]
100a4b2fc:     	mov	x0, x23
100a4b300:     	mov	x1, x22
100a4b304:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100a4b308:     	mov	x21, x0
100a4b30c:     	ldr	x8, [x22]
100a4b310:     	subs	x8, x8, #0x1
100a4b314:     	str	x8, [x22]
100a4b318:     	b.ne	0x100a4b32c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1128>
100a4b31c:     	ldr	x8, [x22, #0x8]
100a4b320:     	ldr	x8, [x8, #0x30]
100a4b324:     	mov	x0, x22
100a4b328:     	blr	x8
100a4b32c:     	cbz	x21, 0x100a4b428 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1224>
100a4b330:     	mov	w8, #0xa3               ; =163
100a4b334:     	str	w8, [x24, #0x28]
100a4b338:     	ldr	x8, [sp, #0xd8]
100a4b33c:     	stp	x25, x8, [x29, #-0x80]
100a4b340:     	stur	x21, [x29, #-0x70]
100a4b344:     	sub	x2, x29, #0x80
100a4b348:     	mov	x0, x23
100a4b34c:     	mov	x1, x20
100a4b350:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100a4b354:     	str	x0, [sp, #0x98]
100a4b358:     	ldr	x8, [x21]
100a4b35c:     	subs	x8, x8, #0x1
100a4b360:     	str	x8, [x21]
100a4b364:     	b.ne	0x100a4b378 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1174>
100a4b368:     	ldr	x8, [x21, #0x8]
100a4b36c:     	ldr	x8, [x8, #0x30]
100a4b370:     	mov	x0, x21
100a4b374:     	blr	x8
100a4b378:     	ldr	x8, [sp, #0x98]
100a4b37c:     	cbz	x8, 0x100a4b428 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1224>
100a4b380:     	cmp	x8, x27
100a4b384:     	b.eq	0x100a4b638 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1434>
100a4b388:     	mov	x21, x19
100a4b38c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4b390:     	ldr	x8, [x8, #0x380]
100a4b394:     	ldr	x9, [sp, #0x98]
100a4b398:     	cmp	x9, x8
100a4b39c:     	b.eq	0x100a4b8b8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x16b4>
100a4b3a0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4b3a4:     	ldr	x8, [x8, #0x388]
100a4b3a8:     	ldr	x9, [sp, #0x98]
100a4b3ac:     	cmp	x9, x8
100a4b3b0:     	b.eq	0x100a4b8b8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x16b4>
100a4b3b4:     	ldr	x8, [sp, #0x98]
100a4b3b8:     	ldr	x8, [x8, #0x8]
100a4b3bc:     	ldr	x9, [x8, #0x60]
100a4b3c0:     	cbz	x9, 0x100a4b5f4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x13f0>
100a4b3c4:     	ldr	x9, [x9, #0x48]
100a4b3c8:     	cbz	x9, 0x100a4b5f4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x13f0>
100a4b3cc:     	ldr	x0, [sp, #0x98]
100a4b3d0:     	blr	x9
100a4b3d4:     	sxtw	x0, w0
100a4b3d8:     	b	0x100a4b62c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1428>
100a4b3dc:     	mov	x26, #0x0               ; =0
100a4b3e0:     	mov	x15, #0x0               ; =0
100a4b3e4:     	mov	x16, #0x0               ; =0
100a4b3e8:     	mov	x17, #0x0               ; =0
100a4b3ec:     	mov	x14, #0x0               ; =0
100a4b3f0:     	mov	x12, #0x0               ; =0
100a4b3f4:     	mov	x13, #0x0               ; =0
100a4b3f8:     	mov	x11, #0x0               ; =0
100a4b3fc:     	mov	x10, #0x0               ; =0
100a4b400:     	ldr	q0, [x23, #0x60]
100a4b404:     	stur	q0, [x29, #-0xa0]
100a4b408:     	ldr	x8, [x23, #0x70]
100a4b40c:     	stur	x8, [x29, #-0x90]
100a4b410:     	stp	xzr, xzr, [x23, #0x68]
100a4b414:     	str	xzr, [x23, #0x60]
100a4b418:     	mov	w1, #0xa3               ; =163
100a4b41c:     	ldr	x9, [sp, #0xd8]
100a4b420:     	ldr	x25, [sp, #0xa0]
100a4b424:     	b	0x100a4a460 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x25c>
100a4b428:     	mov	x0, #0x0                ; =0
100a4b42c:     	mov	x26, #0x0               ; =0
100a4b430:     	mov	x15, #0x0               ; =0
100a4b434:     	mov	x16, #0x0               ; =0
100a4b438:     	mov	x17, #0x0               ; =0
100a4b43c:     	mov	x14, #0x0               ; =0
100a4b440:     	mov	x12, #0x0               ; =0
100a4b444:     	mov	x13, #0x0               ; =0
100a4b448:     	mov	x11, #0x0               ; =0
100a4b44c:     	mov	x10, #0x0               ; =0
100a4b450:     	ldr	q0, [x23, #0x60]
100a4b454:     	stur	q0, [x29, #-0xa0]
100a4b458:     	ldr	x8, [x23, #0x70]
100a4b45c:     	stur	x8, [x29, #-0x90]
100a4b460:     	stp	xzr, xzr, [x23, #0x68]
100a4b464:     	str	xzr, [x23, #0x60]
100a4b468:     	mov	w1, #0xa3               ; =163
100a4b46c:     	ldr	x9, [sp, #0xd8]
100a4b470:     	b	0x100a4a460 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x25c>
100a4b474:     	ldr	q0, [x23, #0x60]
100a4b478:     	stur	q0, [x29, #-0xa0]
100a4b47c:     	ldr	x8, [x23, #0x70]
100a4b480:     	stur	x8, [x29, #-0x90]
100a4b484:     	stp	xzr, xzr, [x23, #0x68]
100a4b488:     	str	xzr, [x23, #0x60]
100a4b48c:     	ldr	x8, [x20]
100a4b490:     	subs	x8, x8, #0x1
100a4b494:     	str	x8, [x20]
100a4b498:     	b.ne	0x100a4b4ac <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x12a8>
100a4b49c:     	ldr	x8, [x20, #0x8]
100a4b4a0:     	ldr	x8, [x8, #0x30]
100a4b4a4:     	mov	x0, x20
100a4b4a8:     	blr	x8
100a4b4ac:     	mov	x0, #0x0                ; =0
100a4b4b0:     	mov	x26, #0x0               ; =0
100a4b4b4:     	mov	x15, #0x0               ; =0
100a4b4b8:     	mov	x16, #0x0               ; =0
100a4b4bc:     	mov	x17, #0x0               ; =0
100a4b4c0:     	mov	x14, #0x0               ; =0
100a4b4c4:     	mov	x12, #0x0               ; =0
100a4b4c8:     	mov	x13, #0x0               ; =0
100a4b4cc:     	mov	x11, #0x0               ; =0
100a4b4d0:     	mov	x10, #0x0               ; =0
100a4b4d4:     	mov	x25, #0x0               ; =0
100a4b4d8:     	b	0x100a4b5e8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x13e4>
100a4b4dc:     	ldr	x8, [x25, #0x8]
100a4b4e0:     	ldr	x8, [x8, #0x30]
100a4b4e4:     	mov	x0, x25
100a4b4e8:     	blr	x8
100a4b4ec:     	ldr	x8, [x22]
100a4b4f0:     	subs	x8, x8, #0x1
100a4b4f4:     	str	x8, [x22]
100a4b4f8:     	ldr	x9, [sp, #0xd8]
100a4b4fc:     	b.ne	0x100a4b2a4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x10a0>
100a4b500:     	ldr	x8, [x22, #0x8]
100a4b504:     	ldr	x8, [x8, #0x30]
100a4b508:     	mov	x0, x22
100a4b50c:     	blr	x8
100a4b510:     	ldr	x9, [sp, #0xd8]
100a4b514:     	ldr	x25, [sp, #0xa0]
100a4b518:     	cbnz	x21, 0x100a4b2ac <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x10a8>
100a4b51c:     	mov	x0, #0x0                ; =0
100a4b520:     	mov	x26, #0x0               ; =0
100a4b524:     	mov	x15, #0x0               ; =0
100a4b528:     	mov	x16, #0x0               ; =0
100a4b52c:     	mov	x17, #0x0               ; =0
100a4b530:     	mov	x14, #0x0               ; =0
100a4b534:     	mov	x12, #0x0               ; =0
100a4b538:     	mov	x13, #0x0               ; =0
100a4b53c:     	mov	x11, #0x0               ; =0
100a4b540:     	mov	x10, #0x0               ; =0
100a4b544:     	ldr	q0, [x23, #0x60]
100a4b548:     	stur	q0, [x29, #-0xa0]
100a4b54c:     	ldr	x8, [x23, #0x70]
100a4b550:     	stur	x8, [x29, #-0x90]
100a4b554:     	stp	xzr, xzr, [x23, #0x68]
100a4b558:     	str	xzr, [x23, #0x60]
100a4b55c:     	mov	w1, #0xa3               ; =163
100a4b560:     	b	0x100a4a460 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x25c>
100a4b564:     	ldr	x8, [x20, #0x8]
100a4b568:     	ldr	x8, [x8, #0x30]
100a4b56c:     	mov	x22, x0
100a4b570:     	mov	x0, x20
100a4b574:     	blr	x8
100a4b578:     	mov	x0, x22
100a4b57c:     	ldr	x8, [x21]
100a4b580:     	subs	x8, x8, #0x1
100a4b584:     	str	x8, [x21]
100a4b588:     	b.ne	0x100a4b194 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xf90>
100a4b58c:     	ldr	x8, [x21, #0x8]
100a4b590:     	ldr	x8, [x8, #0x30]
100a4b594:     	mov	x20, x0
100a4b598:     	mov	x0, x21
100a4b59c:     	blr	x8
100a4b5a0:     	mov	x0, x20
100a4b5a4:     	cbnz	x20, 0x100a4b198 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0xf94>
100a4b5a8:     	mov	x26, #0x0               ; =0
100a4b5ac:     	mov	x15, #0x0               ; =0
100a4b5b0:     	mov	x16, #0x0               ; =0
100a4b5b4:     	mov	x17, #0x0               ; =0
100a4b5b8:     	mov	x14, #0x0               ; =0
100a4b5bc:     	mov	x12, #0x0               ; =0
100a4b5c0:     	mov	x13, #0x0               ; =0
100a4b5c4:     	mov	x11, #0x0               ; =0
100a4b5c8:     	mov	x10, #0x0               ; =0
100a4b5cc:     	mov	x25, #0x0               ; =0
100a4b5d0:     	ldr	q0, [x23, #0x60]
100a4b5d4:     	stur	q0, [x29, #-0xa0]
100a4b5d8:     	ldr	x8, [x23, #0x70]
100a4b5dc:     	stur	x8, [x29, #-0x90]
100a4b5e0:     	stp	xzr, xzr, [x23, #0x68]
100a4b5e4:     	str	xzr, [x23, #0x60]
100a4b5e8:     	mov	w1, #0xa2               ; =162
100a4b5ec:     	ldr	x9, [sp, #0xd8]
100a4b5f0:     	b	0x100a4a460 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x25c>
100a4b5f4:     	ldr	x9, [x8, #0x70]
100a4b5f8:     	cbz	x9, 0x100a4b610 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x140c>
100a4b5fc:     	ldr	x9, [x9]
100a4b600:     	cbz	x9, 0x100a4b610 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x140c>
100a4b604:     	ldr	x0, [sp, #0x98]
100a4b608:     	blr	x9
100a4b60c:     	b	0x100a4b62c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1428>
100a4b610:     	ldr	x8, [x8, #0x68]
100a4b614:     	mov	x19, x21
100a4b618:     	cbz	x8, 0x100a4b638 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1434>
100a4b61c:     	ldr	x8, [x8]
100a4b620:     	cbz	x8, 0x100a4b638 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1434>
100a4b624:     	ldr	x0, [sp, #0x98]
100a4b628:     	blr	x8
100a4b62c:     	cmp	x0, #0x0
100a4b630:     	mov	x19, x21
100a4b634:     	b.le	0x100a4b870 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x166c>
100a4b638:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4b63c:     	ldr	x1, [x1, #0x98]
100a4b640:     	mov	x0, x19
100a4b644:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a4b648:     	adrp	x28, 0x10260f000 <__MergedGlobals.122+0x600>
100a4b64c:     	add	x28, x28, #0xab0
100a4b650:     	cbz	w0, 0x100a4b664 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1460>
100a4b654:     	cmn	w0, #0x1
100a4b658:     	b.ne	0x100a4b790 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x158c>
100a4b65c:     	mov	x0, #0x0                ; =0
100a4b660:     	b	0x100a4b828 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1624>
100a4b664:     	mov	x8, x28
100a4b668:     	ldr	x9, [x8]
100a4b66c:     	ldr	x8, [x9]
100a4b670:     	add	x8, x8, #0x1
100a4b674:     	str	x9, [sp, #0x90]
100a4b678:     	str	x8, [x9]
100a4b67c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4b680:     	ldr	x2, [x8, #0xab8]
100a4b684:     	mov	x0, x23
100a4b688:     	ldr	x1, [sp, #0x108]
100a4b68c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4b690:     	cbz	x0, 0x100a4b988 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1784>
100a4b694:     	mov	x21, x0
100a4b698:     	adrp	x27, 0x10260f000 <__MergedGlobals.122+0x600>
100a4b69c:     	add	x27, x27, #0xac0
100a4b6a0:     	ldr	x22, [x27]
100a4b6a4:     	mov	w0, #0x4                ; =4
100a4b6a8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a4b6ac:     	mov	x20, x0
100a4b6b0:     	mov	x1, x22
100a4b6b4:     	ldr	x2, [sp, #0x90]
100a4b6b8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a4b6bc:     	ldr	x1, [x27, #0x8]
100a4b6c0:     	mov	x0, x20
100a4b6c4:     	ldr	x2, [sp, #0xc8]
100a4b6c8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a4b6cc:     	ldr	x25, [x27, #0x10]
100a4b6d0:     	mov	w8, #0xa9               ; =169
100a4b6d4:     	str	w8, [x24, #0x28]
100a4b6d8:     	ldr	x2, [x27, #0x18]
100a4b6dc:     	mov	x0, x23
100a4b6e0:     	ldr	x1, [sp, #0x108]
100a4b6e4:     	ldr	x3, [sp, #0xd8]
100a4b6e8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a4b6ec:     	cbz	x0, 0x100a4b8f4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x16f0>
100a4b6f0:     	mov	x22, x0
100a4b6f4:     	mov	x0, x20
100a4b6f8:     	mov	x1, x25
100a4b6fc:     	mov	x2, x22
100a4b700:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a4b704:     	ldr	x8, [x22]
100a4b708:     	subs	x8, x8, #0x1
100a4b70c:     	str	x8, [x22]
100a4b710:     	b.ne	0x100a4b724 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1520>
100a4b714:     	ldr	x8, [x22, #0x8]
100a4b718:     	ldr	x8, [x8, #0x30]
100a4b71c:     	mov	x0, x22
100a4b720:     	blr	x8
100a4b724:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4b728:     	add	x8, x8, #0xaa8
100a4b72c:     	ldr	x1, [x8, #0x38]
100a4b730:     	ldr	x2, [x8]
100a4b734:     	mov	x0, x20
100a4b738:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a4b73c:     	mov	w8, #0xa7               ; =167
100a4b740:     	str	w8, [x24, #0x28]
100a4b744:     	ldr	x9, [sp, #0x100]
100a4b748:     	ldr	x8, [sp, #0x98]
100a4b74c:     	stp	x9, x8, [x29, #-0x80]
100a4b750:     	stur	x20, [x29, #-0x70]
100a4b754:     	sub	x2, x29, #0x80
100a4b758:     	mov	x0, x23
100a4b75c:     	mov	x1, x21
100a4b760:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100a4b764:     	mov	x22, x0
100a4b768:     	ldr	x8, [x21]
100a4b76c:     	subs	x8, x8, #0x1
100a4b770:     	str	x8, [x21]
100a4b774:     	b.eq	0x100a4b954 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1750>
100a4b778:     	ldr	x8, [x20]
100a4b77c:     	subs	x8, x8, #0x1
100a4b780:     	str	x8, [x20]
100a4b784:     	b.eq	0x100a4b974 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1770>
100a4b788:     	cbz	x22, 0x100a4b988 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1784>
100a4b78c:     	b	0x100a4ba90 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x188c>
100a4b790:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4b794:     	add	x8, x8, #0xf78
100a4b798:     	ldr	x2, [x8, #0x160]
100a4b79c:     	mov	x0, x23
100a4b7a0:     	ldr	x1, [sp, #0xf8]
100a4b7a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4b7a8:     	cbz	x0, 0x100a4b828 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1624>
100a4b7ac:     	mov	x21, x0
100a4b7b0:     	mov	w8, #0xa6               ; =166
100a4b7b4:     	str	w8, [x24, #0x28]
100a4b7b8:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4b7bc:     	ldr	x2, [x8, #0xaa0]
100a4b7c0:     	mov	x0, x23
100a4b7c4:     	mov	x1, x21
100a4b7c8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a4b7cc:     	mov	x20, x0
100a4b7d0:     	ldr	x8, [x21]
100a4b7d4:     	subs	x8, x8, #0x1
100a4b7d8:     	str	x8, [x21]
100a4b7dc:     	b.ne	0x100a4b7f0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x15ec>
100a4b7e0:     	ldr	x8, [x21, #0x8]
100a4b7e4:     	ldr	x8, [x8, #0x30]
100a4b7e8:     	mov	x0, x21
100a4b7ec:     	blr	x8
100a4b7f0:     	cbz	x20, 0x100a4b65c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1458>
100a4b7f4:     	mov	x0, x20
100a4b7f8:     	bl	0x100a3ace4 <_CHECK_IF_TRUE>
100a4b7fc:     	cmn	w0, #0x1
100a4b800:     	b.eq	0x100a4b9f4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x17f0>
100a4b804:     	mov	x21, x0
100a4b808:     	ldr	x8, [x20]
100a4b80c:     	subs	x8, x8, #0x1
100a4b810:     	str	x8, [x20]
100a4b814:     	b.eq	0x100a4ba54 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1850>
100a4b818:     	cbz	w21, 0x100a4ba68 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1864>
100a4b81c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4b820:     	add	x8, x8, #0xaa8
100a4b824:     	b	0x100a4b668 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1464>
100a4b828:     	mov	x26, #0x0               ; =0
100a4b82c:     	mov	x15, #0x0               ; =0
100a4b830:     	mov	x16, #0x0               ; =0
100a4b834:     	mov	x17, #0x0               ; =0
100a4b838:     	mov	x14, #0x0               ; =0
100a4b83c:     	mov	x12, #0x0               ; =0
100a4b840:     	mov	x13, #0x0               ; =0
100a4b844:     	mov	x11, #0x0               ; =0
100a4b848:     	ldr	q0, [x23, #0x60]
100a4b84c:     	stur	q0, [x29, #-0xa0]
100a4b850:     	ldr	x8, [x23, #0x70]
100a4b854:     	stur	x8, [x29, #-0x90]
100a4b858:     	stp	xzr, xzr, [x23, #0x68]
100a4b85c:     	str	xzr, [x23, #0x60]
100a4b860:     	mov	w1, #0xa6               ; =166
100a4b864:     	ldr	x9, [sp, #0xd8]
100a4b868:     	ldp	x10, x25, [sp, #0x98]
100a4b86c:     	b	0x100a4a460 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x25c>
100a4b870:     	cbz	x0, 0x100a4b8b8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x16b4>
100a4b874:     	mov	x0, #0x0                ; =0
100a4b878:     	mov	x26, #0x0               ; =0
100a4b87c:     	mov	x15, #0x0               ; =0
100a4b880:     	mov	x16, #0x0               ; =0
100a4b884:     	mov	x17, #0x0               ; =0
100a4b888:     	mov	x14, #0x0               ; =0
100a4b88c:     	mov	x12, #0x0               ; =0
100a4b890:     	mov	x13, #0x0               ; =0
100a4b894:     	mov	x11, #0x0               ; =0
100a4b898:     	ldr	q0, [x23, #0x60]
100a4b89c:     	stur	q0, [x29, #-0xa0]
100a4b8a0:     	ldr	x8, [x23, #0x70]
100a4b8a4:     	stur	x8, [x29, #-0x90]
100a4b8a8:     	stp	xzr, xzr, [x23, #0x68]
100a4b8ac:     	str	xzr, [x23, #0x60]
100a4b8b0:     	mov	w1, #0xa4               ; =164
100a4b8b4:     	b	0x100a4b864 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1660>
100a4b8b8:     	stp	xzr, xzr, [sp, #0xa8]
100a4b8bc:     	stp	xzr, xzr, [sp, #0xb8]
100a4b8c0:     	stp	xzr, xzr, [sp, #0xe0]
100a4b8c4:     	str	xzr, [sp, #0xd0]
100a4b8c8:     	mov	x27, #0x0               ; =0
100a4b8cc:     	mov	x26, #0x0               ; =0
100a4b8d0:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4b8d4:     	ldr	x0, [x0, #0x388]
100a4b8d8:     	ldr	x8, [x0]
100a4b8dc:     	add	x8, x8, #0x1
100a4b8e0:     	str	x8, [x0]
100a4b8e4:     	ldr	x28, [sp, #0x100]
100a4b8e8:     	ldp	x25, x24, [sp, #0x98]
100a4b8ec:     	mov	x19, x21
100a4b8f0:     	b	0x100a4ab78 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x974>
100a4b8f4:     	ldr	q0, [x23, #0x60]
100a4b8f8:     	stur	q0, [x29, #-0xa0]
100a4b8fc:     	ldr	x8, [x23, #0x70]
100a4b900:     	stur	x8, [x29, #-0x90]
100a4b904:     	stp	xzr, xzr, [x23, #0x68]
100a4b908:     	str	xzr, [x23, #0x60]
100a4b90c:     	ldr	x8, [x21]
100a4b910:     	subs	x8, x8, #0x1
100a4b914:     	str	x8, [x21]
100a4b918:     	b.ne	0x100a4b92c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1728>
100a4b91c:     	ldr	x8, [x21, #0x8]
100a4b920:     	ldr	x8, [x8, #0x30]
100a4b924:     	mov	x0, x21
100a4b928:     	blr	x8
100a4b92c:     	ldr	x8, [x20]
100a4b930:     	subs	x8, x8, #0x1
100a4b934:     	str	x8, [x20]
100a4b938:     	b.ne	0x100a4b94c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1748>
100a4b93c:     	ldr	x8, [x20, #0x8]
100a4b940:     	ldr	x8, [x8, #0x30]
100a4b944:     	mov	x0, x20
100a4b948:     	blr	x8
100a4b94c:     	mov	w1, #0xa9               ; =169
100a4b950:     	b	0x100a4b9a4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x17a0>
100a4b954:     	ldr	x8, [x21, #0x8]
100a4b958:     	ldr	x8, [x8, #0x30]
100a4b95c:     	mov	x0, x21
100a4b960:     	blr	x8
100a4b964:     	ldr	x8, [x20]
100a4b968:     	subs	x8, x8, #0x1
100a4b96c:     	str	x8, [x20]
100a4b970:     	b.ne	0x100a4b788 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1584>
100a4b974:     	ldr	x8, [x20, #0x8]
100a4b978:     	ldr	x8, [x8, #0x30]
100a4b97c:     	mov	x0, x20
100a4b980:     	blr	x8
100a4b984:     	cbnz	x22, 0x100a4ba90 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x188c>
100a4b988:     	ldr	q0, [x23, #0x60]
100a4b98c:     	stur	q0, [x29, #-0xa0]
100a4b990:     	ldr	x8, [x23, #0x70]
100a4b994:     	stur	x8, [x29, #-0x90]
100a4b998:     	stp	xzr, xzr, [x23, #0x68]
100a4b99c:     	str	xzr, [x23, #0x60]
100a4b9a0:     	mov	w1, #0xa7               ; =167
100a4b9a4:     	ldur	q0, [x29, #-0xa0]
100a4b9a8:     	stur	q0, [x29, #-0xc0]
100a4b9ac:     	ldur	x8, [x29, #-0x90]
100a4b9b0:     	stur	x8, [x29, #-0xb0]
100a4b9b4:     	mov	x0, #0x0                ; =0
100a4b9b8:     	mov	x26, #0x0               ; =0
100a4b9bc:     	mov	x15, #0x0               ; =0
100a4b9c0:     	mov	x16, #0x0               ; =0
100a4b9c4:     	mov	x17, #0x0               ; =0
100a4b9c8:     	mov	x14, #0x0               ; =0
100a4b9cc:     	mov	x12, #0x0               ; =0
100a4b9d0:     	mov	x13, #0x0               ; =0
100a4b9d4:     	ldur	q0, [x29, #-0xc0]
100a4b9d8:     	stur	q0, [x29, #-0xa0]
100a4b9dc:     	ldur	x8, [x29, #-0xb0]
100a4b9e0:     	stur	x8, [x29, #-0x90]
100a4b9e4:     	ldr	x9, [sp, #0xd8]
100a4b9e8:     	ldp	x10, x25, [sp, #0x98]
100a4b9ec:     	ldr	x11, [sp, #0x90]
100a4b9f0:     	b	0x100a4a460 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x25c>
100a4b9f4:     	ldr	q0, [x23, #0x60]
100a4b9f8:     	stur	q0, [x29, #-0xa0]
100a4b9fc:     	ldr	x8, [x23, #0x70]
100a4ba00:     	stur	x8, [x29, #-0x90]
100a4ba04:     	stp	xzr, xzr, [x23, #0x68]
100a4ba08:     	str	xzr, [x23, #0x60]
100a4ba0c:     	ldr	x8, [x20]
100a4ba10:     	subs	x8, x8, #0x1
100a4ba14:     	str	x8, [x20]
100a4ba18:     	b.ne	0x100a4ba2c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1828>
100a4ba1c:     	ldr	x8, [x20, #0x8]
100a4ba20:     	ldr	x8, [x8, #0x30]
100a4ba24:     	mov	x0, x20
100a4ba28:     	blr	x8
100a4ba2c:     	mov	x0, #0x0                ; =0
100a4ba30:     	mov	x26, #0x0               ; =0
100a4ba34:     	mov	x15, #0x0               ; =0
100a4ba38:     	mov	x16, #0x0               ; =0
100a4ba3c:     	mov	x17, #0x0               ; =0
100a4ba40:     	mov	x14, #0x0               ; =0
100a4ba44:     	mov	x12, #0x0               ; =0
100a4ba48:     	mov	x13, #0x0               ; =0
100a4ba4c:     	mov	x11, #0x0               ; =0
100a4ba50:     	b	0x100a4b860 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x165c>
100a4ba54:     	ldr	x8, [x20, #0x8]
100a4ba58:     	ldr	x8, [x8, #0x30]
100a4ba5c:     	mov	x0, x20
100a4ba60:     	blr	x8
100a4ba64:     	cbnz	w21, 0x100a4b81c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1618>
100a4ba68:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4ba6c:     	add	x8, x8, #0xab0
100a4ba70:     	b	0x100a4b668 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1464>
100a4ba74:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100a4ba78:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4ba7c:     	ldr	x2, [x8, #0x828]
100a4ba80:     	sub	x1, x29, #0xa0
100a4ba84:     	mov	x0, x23
100a4ba88:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a4ba8c:     	b	0x100a4b4ac <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x12a8>
100a4ba90:     	mov	x0, x22
100a4ba94:     	bl	0x1024b0800 <_MAKE_UNPACK_ITERATOR>
100a4ba98:     	mov	x20, x0
100a4ba9c:     	ldr	x8, [x22]
100a4baa0:     	subs	x8, x8, #0x1
100a4baa4:     	str	x8, [x22]
100a4baa8:     	b.ne	0x100a4babc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x18b8>
100a4baac:     	ldr	x8, [x22, #0x8]
100a4bab0:     	ldr	x8, [x8, #0x30]
100a4bab4:     	mov	x0, x22
100a4bab8:     	blr	x8
100a4babc:     	cbz	x20, 0x100a4b988 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1784>
100a4bac0:     	sub	x1, x29, #0xa0
100a4bac4:     	mov	x0, x23
100a4bac8:     	mov	x2, x20
100a4bacc:     	mov	w3, #0x0                ; =0
100a4bad0:     	bl	0x100a4d3bc <_UNPACK_NEXT>
100a4bad4:     	mov	x27, x0
100a4bad8:     	cbz	x0, 0x100a4bc68 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1a64>
100a4badc:     	sub	x1, x29, #0xa0
100a4bae0:     	mov	x0, x23
100a4bae4:     	mov	x2, x20
100a4bae8:     	mov	w3, #0x1                ; =1
100a4baec:     	bl	0x100a4d3bc <_UNPACK_NEXT>
100a4baf0:     	str	x0, [sp, #0xd0]
100a4baf4:     	cbz	x0, 0x100a4bc68 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1a64>
100a4baf8:     	sub	x1, x29, #0xa0
100a4bafc:     	mov	x0, x23
100a4bb00:     	mov	x2, x20
100a4bb04:     	bl	0x100a4d424 <_UNPACK_ITERATOR_CHECK>
100a4bb08:     	tbz	w0, #0x0, 0x100a4bc6c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1a68>
100a4bb0c:     	ldr	x8, [x20]
100a4bb10:     	subs	x8, x8, #0x1
100a4bb14:     	str	x8, [x20]
100a4bb18:     	b.eq	0x100a4bd14 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1b10>
100a4bb1c:     	ldr	x8, [x27]
100a4bb20:     	cbz	x8, 0x100a4bd2c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1b28>
100a4bb24:     	ldr	x8, [sp, #0xd0]
100a4bb28:     	ldr	x8, [x8]
100a4bb2c:     	cbz	x8, 0x100a4bd48 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1b44>
100a4bb30:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4bb34:     	ldr	x1, [x1, #0x98]
100a4bb38:     	ldr	x0, [sp, #0xf8]
100a4bb3c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a4bb40:     	cbz	w0, 0x100a4bd6c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1b68>
100a4bb44:     	cmn	w0, #0x1
100a4bb48:     	b.ne	0x100a4bd7c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1b78>
100a4bb4c:     	mov	x0, #0x0                ; =0
100a4bb50:     	b	0x100a4bdfc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1bf8>
100a4bb54:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4bb58:     	ldr	x1, [x8, #0xa88]
100a4bb5c:     	bl	0x100a3aac0 <_GET_STRING_DICT_VALUE>
100a4bb60:     	mov	x20, x0
100a4bb64:     	b	0x100a4bb90 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x198c>
100a4bb68:     	adrp	x20, 0x10260f000 <__MergedGlobals.122+0x600>
100a4bb6c:     	add	x20, x20, #0x6c8
100a4bb70:     	ldr	x1, [x20, #0x3c0]
100a4bb74:     	ldr	x2, [x1, #0x18]
100a4bb78:     	mov	x0, x21
100a4bb7c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a4bb80:     	str	x0, [x20]
100a4bb84:     	tbnz	x0, #0x3f, 0x100a4bb94 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1990>
100a4bb88:     	add	x8, x22, x0, lsl #4
100a4bb8c:     	ldr	x20, [x8, #0x8]
100a4bb90:     	cbnz	x20, 0x100a4b22c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1028>
100a4bb94:     	sub	x1, x29, #0xa0
100a4bb98:     	sub	x2, x29, #0x80
100a4bb9c:     	mov	x21, x23
100a4bba0:     	mov	x0, x23
100a4bba4:     	bl	0x1024b0c68 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog.cold.1>
100a4bba8:     	tbz	w0, #0x0, 0x100a4bbe8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x19e4>
100a4bbac:     	mov	x0, #0x0                ; =0
100a4bbb0:     	mov	x26, #0x0               ; =0
100a4bbb4:     	mov	x15, #0x0               ; =0
100a4bbb8:     	mov	x16, #0x0               ; =0
100a4bbbc:     	mov	x17, #0x0               ; =0
100a4bbc0:     	mov	x14, #0x0               ; =0
100a4bbc4:     	mov	x12, #0x0               ; =0
100a4bbc8:     	mov	x13, #0x0               ; =0
100a4bbcc:     	mov	x11, #0x0               ; =0
100a4bbd0:     	mov	x10, #0x0               ; =0
100a4bbd4:     	mov	w1, #0xa3               ; =163
100a4bbd8:     	ldr	x9, [sp, #0xd8]
100a4bbdc:     	ldr	x25, [sp, #0xa0]
100a4bbe0:     	mov	x23, x21
100a4bbe4:     	b	0x100a4a460 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x25c>
100a4bbe8:     	ldur	x20, [x29, #-0x80]
100a4bbec:     	ldr	x28, [sp, #0x100]
100a4bbf0:     	mov	x23, x21
100a4bbf4:     	b	0x100a4b22c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1028>
100a4bbf8:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4bbfc:     	ldr	x2, [x8, #0x828]
100a4bc00:     	sub	x1, x29, #0xa0
100a4bc04:     	mov	x21, x23
100a4bc08:     	mov	x0, x23
100a4bc0c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a4bc10:     	ldr	x8, [x20]
100a4bc14:     	subs	x8, x8, #0x1
100a4bc18:     	str	x8, [x20]
100a4bc1c:     	b.ne	0x100a4bc30 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1a2c>
100a4bc20:     	ldr	x8, [x20, #0x8]
100a4bc24:     	ldr	x8, [x8, #0x30]
100a4bc28:     	mov	x0, x20
100a4bc2c:     	blr	x8
100a4bc30:     	mov	x0, #0x0                ; =0
100a4bc34:     	mov	x26, #0x0               ; =0
100a4bc38:     	mov	x15, #0x0               ; =0
100a4bc3c:     	mov	x16, #0x0               ; =0
100a4bc40:     	mov	x17, #0x0               ; =0
100a4bc44:     	mov	x14, #0x0               ; =0
100a4bc48:     	mov	x12, #0x0               ; =0
100a4bc4c:     	mov	x13, #0x0               ; =0
100a4bc50:     	mov	x11, #0x0               ; =0
100a4bc54:     	mov	x10, #0x0               ; =0
100a4bc58:     	mov	x25, #0x0               ; =0
100a4bc5c:     	mov	w1, #0xa2               ; =162
100a4bc60:     	ldr	x9, [sp, #0xd8]
100a4bc64:     	b	0x100a4bbe0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x19dc>
100a4bc68:     	str	xzr, [sp, #0xd0]
100a4bc6c:     	ldur	q0, [x29, #-0xa0]
100a4bc70:     	stur	q0, [x29, #-0x80]
100a4bc74:     	ldur	x8, [x29, #-0x90]
100a4bc78:     	stur	x8, [x29, #-0x70]
100a4bc7c:     	stp	xzr, xzr, [x29, #-0x98]
100a4bc80:     	stur	xzr, [x29, #-0xa0]
100a4bc84:     	ldr	x8, [x20]
100a4bc88:     	subs	x8, x8, #0x1
100a4bc8c:     	str	x8, [x20]
100a4bc90:     	b.ne	0x100a4bca4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1aa0>
100a4bc94:     	ldr	x8, [x20, #0x8]
100a4bc98:     	ldr	x8, [x8, #0x30]
100a4bc9c:     	mov	x0, x20
100a4bca0:     	blr	x8
100a4bca4:     	ldur	q0, [x29, #-0x80]
100a4bca8:     	stur	q0, [x29, #-0xc0]
100a4bcac:     	ldur	x8, [x29, #-0x70]
100a4bcb0:     	stur	x8, [x29, #-0xb0]
100a4bcb4:     	stp	xzr, xzr, [x29, #-0x98]
100a4bcb8:     	stur	xzr, [x29, #-0xa0]
100a4bcbc:     	cbz	x27, 0x100a4bce0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1adc>
100a4bcc0:     	ldr	x8, [x27]
100a4bcc4:     	subs	x8, x8, #0x1
100a4bcc8:     	str	x8, [x27]
100a4bccc:     	b.ne	0x100a4bce0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1adc>
100a4bcd0:     	ldr	x8, [x27, #0x8]
100a4bcd4:     	ldr	x8, [x8, #0x30]
100a4bcd8:     	mov	x0, x27
100a4bcdc:     	blr	x8
100a4bce0:     	ldr	x8, [sp, #0xd0]
100a4bce4:     	cbz	x8, 0x100a4bd0c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1b08>
100a4bce8:     	ldr	x9, [sp, #0xd0]
100a4bcec:     	ldr	x8, [x9]
100a4bcf0:     	subs	x8, x8, #0x1
100a4bcf4:     	str	x8, [x9]
100a4bcf8:     	b.ne	0x100a4bd0c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1b08>
100a4bcfc:     	ldr	x0, [sp, #0xd0]
100a4bd00:     	ldr	x8, [x0, #0x8]
100a4bd04:     	ldr	x8, [x8, #0x30]
100a4bd08:     	blr	x8
100a4bd0c:     	mov	w1, #0xa7               ; =167
100a4bd10:     	b	0x100a4b9b4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x17b0>
100a4bd14:     	ldr	x8, [x20, #0x8]
100a4bd18:     	ldr	x8, [x8, #0x30]
100a4bd1c:     	mov	x0, x20
100a4bd20:     	blr	x8
100a4bd24:     	ldr	x8, [x27]
100a4bd28:     	cbnz	x8, 0x100a4bb24 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1920>
100a4bd2c:     	mov	x0, x27
100a4bd30:     	ldr	x8, [x27, #0x8]
100a4bd34:     	ldr	x8, [x8, #0x30]
100a4bd38:     	blr	x8
100a4bd3c:     	ldr	x8, [sp, #0xd0]
100a4bd40:     	ldr	x8, [x8]
100a4bd44:     	cbnz	x8, 0x100a4bb30 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x192c>
100a4bd48:     	ldr	x0, [sp, #0xd0]
100a4bd4c:     	ldr	x8, [x0, #0x8]
100a4bd50:     	ldr	x8, [x8, #0x30]
100a4bd54:     	blr	x8
100a4bd58:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4bd5c:     	ldr	x1, [x1, #0x98]
100a4bd60:     	ldr	x0, [sp, #0xf8]
100a4bd64:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a4bd68:     	cbnz	w0, 0x100a4bb44 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1940>
100a4bd6c:     	mov	x0, #0x0                ; =0
100a4bd70:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
100a4bd74:     	str	x0, [sp, #0xb8]
100a4bd78:     	b	0x100a4be78 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1c74>
100a4bd7c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4bd80:     	add	x8, x8, #0xf78
100a4bd84:     	ldr	x2, [x8, #0x160]
100a4bd88:     	mov	x0, x23
100a4bd8c:     	ldr	x1, [sp, #0xf8]
100a4bd90:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4bd94:     	cbz	x0, 0x100a4bdfc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1bf8>
100a4bd98:     	mov	x21, x0
100a4bd9c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4bda0:     	ldr	x22, [x8, #0x890]
100a4bda4:     	mov	x0, #0x0                ; =0
100a4bda8:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
100a4bdac:     	mov	x20, x0
100a4bdb0:     	mov	w8, #0xab               ; =171
100a4bdb4:     	str	w8, [x24, #0x28]
100a4bdb8:     	stp	x22, x0, [x29, #-0x80]
100a4bdbc:     	sub	x2, x29, #0x80
100a4bdc0:     	mov	x0, x23
100a4bdc4:     	mov	x1, x21
100a4bdc8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a4bdcc:     	str	x0, [sp, #0xb8]
100a4bdd0:     	ldr	x8, [x21]
100a4bdd4:     	subs	x8, x8, #0x1
100a4bdd8:     	str	x8, [x21]
100a4bddc:     	b.eq	0x100a4be40 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1c3c>
100a4bde0:     	ldr	x8, [x20]
100a4bde4:     	subs	x8, x8, #0x1
100a4bde8:     	str	x8, [x20]
100a4bdec:     	b.eq	0x100a4be60 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1c5c>
100a4bdf0:     	ldr	x8, [sp, #0xb8]
100a4bdf4:     	cbnz	x8, 0x100a4be78 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1c74>
100a4bdf8:     	b	0x100a4bb4c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1948>
100a4bdfc:     	mov	x26, #0x0               ; =0
100a4be00:     	mov	x15, #0x0               ; =0
100a4be04:     	mov	x16, #0x0               ; =0
100a4be08:     	mov	x17, #0x0               ; =0
100a4be0c:     	mov	x14, #0x0               ; =0
100a4be10:     	ldr	q0, [x23, #0x60]
100a4be14:     	stur	q0, [x29, #-0xa0]
100a4be18:     	ldr	x8, [x23, #0x70]
100a4be1c:     	stur	x8, [x29, #-0x90]
100a4be20:     	stp	xzr, xzr, [x23, #0x68]
100a4be24:     	str	xzr, [x23, #0x60]
100a4be28:     	mov	w1, #0xab               ; =171
100a4be2c:     	ldp	x12, x9, [sp, #0xd0]
100a4be30:     	ldp	x10, x25, [sp, #0x98]
100a4be34:     	ldr	x11, [sp, #0x90]
100a4be38:     	mov	x13, x27
100a4be3c:     	b	0x100a4a460 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x25c>
100a4be40:     	ldr	x8, [x21, #0x8]
100a4be44:     	ldr	x8, [x8, #0x30]
100a4be48:     	mov	x0, x21
100a4be4c:     	blr	x8
100a4be50:     	ldr	x8, [x20]
100a4be54:     	subs	x8, x8, #0x1
100a4be58:     	str	x8, [x20]
100a4be5c:     	b.ne	0x100a4bdf0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1bec>
100a4be60:     	ldr	x8, [x20, #0x8]
100a4be64:     	ldr	x8, [x8, #0x30]
100a4be68:     	mov	x0, x20
100a4be6c:     	blr	x8
100a4be70:     	ldr	x8, [sp, #0xb8]
100a4be74:     	cbz	x8, 0x100a4bb4c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1948>
100a4be78:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4be7c:     	add	x8, x8, #0xf78
100a4be80:     	ldr	x2, [x8, #0x160]
100a4be84:     	mov	x0, x23
100a4be88:     	mov	x1, x27
100a4be8c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4be90:     	cbz	x0, 0x100a4bf2c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1d28>
100a4be94:     	mov	x22, x0
100a4be98:     	ldr	x21, [x26, #0x728]
100a4be9c:     	mov	x0, x23
100a4bea0:     	mov	x1, #0x0                ; =0
100a4bea4:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100a4bea8:     	mov	x20, x0
100a4beac:     	mov	w8, #0xac               ; =172
100a4beb0:     	str	w8, [x24, #0x28]
100a4beb4:     	stp	x21, x0, [x29, #-0x80]
100a4beb8:     	sub	x2, x29, #0x80
100a4bebc:     	mov	x0, x23
100a4bec0:     	mov	x1, x22
100a4bec4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a4bec8:     	mov	x21, x0
100a4becc:     	ldr	x8, [x22]
100a4bed0:     	subs	x8, x8, #0x1
100a4bed4:     	str	x8, [x22]
100a4bed8:     	b.eq	0x100a4bef4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1cf0>
100a4bedc:     	ldr	x8, [x20]
100a4bee0:     	subs	x8, x8, #0x1
100a4bee4:     	str	x8, [x20]
100a4bee8:     	b.eq	0x100a4bf14 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1d10>
100a4beec:     	cbz	x21, 0x100a4bf28 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1d24>
100a4bef0:     	b	0x100a4bf70 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1d6c>
100a4bef4:     	ldr	x8, [x22, #0x8]
100a4bef8:     	ldr	x8, [x8, #0x30]
100a4befc:     	mov	x0, x22
100a4bf00:     	blr	x8
100a4bf04:     	ldr	x8, [x20]
100a4bf08:     	subs	x8, x8, #0x1
100a4bf0c:     	str	x8, [x20]
100a4bf10:     	b.ne	0x100a4beec <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1ce8>
100a4bf14:     	ldr	x8, [x20, #0x8]
100a4bf18:     	ldr	x8, [x8, #0x30]
100a4bf1c:     	mov	x0, x20
100a4bf20:     	blr	x8
100a4bf24:     	cbnz	x21, 0x100a4bf70 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1d6c>
100a4bf28:     	mov	x0, #0x0                ; =0
100a4bf2c:     	mov	x26, #0x0               ; =0
100a4bf30:     	mov	x15, #0x0               ; =0
100a4bf34:     	mov	x16, #0x0               ; =0
100a4bf38:     	mov	x17, #0x0               ; =0
100a4bf3c:     	ldr	q0, [x23, #0x60]
100a4bf40:     	stur	q0, [x29, #-0xa0]
100a4bf44:     	ldr	x8, [x23, #0x70]
100a4bf48:     	stur	x8, [x29, #-0x90]
100a4bf4c:     	stp	xzr, xzr, [x23, #0x68]
100a4bf50:     	str	xzr, [x23, #0x60]
100a4bf54:     	mov	w1, #0xac               ; =172
100a4bf58:     	ldp	x12, x9, [sp, #0xd0]
100a4bf5c:     	ldp	x10, x25, [sp, #0x98]
100a4bf60:     	ldr	x11, [sp, #0x90]
100a4bf64:     	mov	x13, x27
100a4bf68:     	ldr	x14, [sp, #0xb8]
100a4bf6c:     	b	0x100a4a460 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x25c>
100a4bf70:     	mov	x0, x21
100a4bf74:     	bl	0x1024b0700 <_MAKE_ITERATOR>
100a4bf78:     	str	x0, [sp, #0xb0]
100a4bf7c:     	ldr	x8, [x21]
100a4bf80:     	subs	x8, x8, #0x1
100a4bf84:     	str	x8, [x21]
100a4bf88:     	b.ne	0x100a4bf9c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1d98>
100a4bf8c:     	ldr	x8, [x21, #0x8]
100a4bf90:     	ldr	x8, [x8, #0x30]
100a4bf94:     	mov	x0, x21
100a4bf98:     	blr	x8
100a4bf9c:     	ldr	x8, [sp, #0xb0]
100a4bfa0:     	cbz	x8, 0x100a4bf28 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1d24>
100a4bfa4:     	str	xzr, [sp, #0xc0]
100a4bfa8:     	mov	x20, #0x0               ; =0
100a4bfac:     	mov	x21, #0x0               ; =0
100a4bfb0:     	stp	x21, x20, [sp, #0xe0]
100a4bfb4:     	ldr	x8, [sp, #0xb0]
100a4bfb8:     	ldr	x8, [x8, #0x8]
100a4bfbc:     	ldr	x8, [x8, #0xe0]
100a4bfc0:     	cbz	x8, 0x100a4c560 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x235c>
100a4bfc4:     	ldr	x0, [sp, #0xb0]
100a4bfc8:     	blr	x8
100a4bfcc:     	cbz	x0, 0x100a4c570 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x236c>
100a4bfd0:     	mov	x21, x0
100a4bfd4:     	ldr	x8, [sp, #0xe0]
100a4bfd8:     	cbz	x8, 0x100a4c034 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1e30>
100a4bfdc:     	ldr	x9, [sp, #0xe0]
100a4bfe0:     	ldr	x8, [x9]
100a4bfe4:     	subs	x8, x8, #0x1
100a4bfe8:     	str	x8, [x9]
100a4bfec:     	b.ne	0x100a4c000 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1dfc>
100a4bff0:     	ldr	x0, [sp, #0xe0]
100a4bff4:     	ldr	x8, [x0, #0x8]
100a4bff8:     	ldr	x8, [x8, #0x30]
100a4bffc:     	blr	x8
100a4c000:     	ldr	x8, [x21]
100a4c004:     	add	x8, x8, #0x1
100a4c008:     	str	x8, [x21]
100a4c00c:     	ldr	x9, [sp, #0xe0]
100a4c010:     	ldr	x8, [x9]
100a4c014:     	subs	x8, x8, #0x1
100a4c018:     	str	x8, [x9]
100a4c01c:     	b.ne	0x100a4c040 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1e3c>
100a4c020:     	ldr	x0, [sp, #0xe0]
100a4c024:     	ldr	x8, [x0, #0x8]
100a4c028:     	ldr	x8, [x8, #0x30]
100a4c02c:     	blr	x8
100a4c030:     	b	0x100a4c040 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1e3c>
100a4c034:     	ldr	x8, [x21]
100a4c038:     	add	x8, x8, #0x1
100a4c03c:     	str	x8, [x21]
100a4c040:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4c044:     	add	x8, x8, #0xf78
100a4c048:     	ldr	x2, [x8, #0x160]
100a4c04c:     	mov	x0, x23
100a4c050:     	mov	x1, x21
100a4c054:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4c058:     	cbz	x0, 0x100a4c454 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2250>
100a4c05c:     	mov	x20, x0
100a4c060:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4c064:     	ldr	x22, [x8, #0xae8]
100a4c068:     	mov	x0, x23
100a4c06c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a4c070:     	mov	x19, x0
100a4c074:     	mov	w8, #0xad               ; =173
100a4c078:     	str	w8, [x24, #0x28]
100a4c07c:     	stp	x22, x0, [x29, #-0x80]
100a4c080:     	sub	x2, x29, #0x80
100a4c084:     	mov	x0, x23
100a4c088:     	mov	x1, x20
100a4c08c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a4c090:     	mov	x22, x0
100a4c094:     	ldr	x8, [x20]
100a4c098:     	subs	x8, x8, #0x1
100a4c09c:     	str	x8, [x20]
100a4c0a0:     	b.eq	0x100a4c0bc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1eb8>
100a4c0a4:     	ldr	x8, [x19]
100a4c0a8:     	subs	x8, x8, #0x1
100a4c0ac:     	str	x8, [x19]
100a4c0b0:     	b.eq	0x100a4c0dc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1ed8>
100a4c0b4:     	cbnz	x22, 0x100a4c0f0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1eec>
100a4c0b8:     	b	0x100a4c454 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2250>
100a4c0bc:     	ldr	x8, [x20, #0x8]
100a4c0c0:     	ldr	x8, [x8, #0x30]
100a4c0c4:     	mov	x0, x20
100a4c0c8:     	blr	x8
100a4c0cc:     	ldr	x8, [x19]
100a4c0d0:     	subs	x8, x8, #0x1
100a4c0d4:     	str	x8, [x19]
100a4c0d8:     	b.ne	0x100a4c0b4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1eb0>
100a4c0dc:     	ldr	x8, [x19, #0x8]
100a4c0e0:     	ldr	x8, [x8, #0x30]
100a4c0e4:     	mov	x0, x19
100a4c0e8:     	blr	x8
100a4c0ec:     	cbz	x22, 0x100a4c454 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2250>
100a4c0f0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4c0f4:     	add	x8, x8, #0xf78
100a4c0f8:     	ldr	x2, [x8, #0x160]
100a4c0fc:     	mov	x0, x23
100a4c100:     	mov	x1, x22
100a4c104:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4c108:     	mov	x19, x0
100a4c10c:     	ldr	x8, [x22]
100a4c110:     	subs	x8, x8, #0x1
100a4c114:     	str	x8, [x22]
100a4c118:     	b.ne	0x100a4c12c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1f28>
100a4c11c:     	ldr	x8, [x22, #0x8]
100a4c120:     	ldr	x8, [x8, #0x30]
100a4c124:     	mov	x0, x22
100a4c128:     	blr	x8
100a4c12c:     	cbz	x19, 0x100a4c454 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2250>
100a4c130:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4c134:     	ldr	x20, [x8, #0xaf0]
100a4c138:     	mov	x0, x23
100a4c13c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a4c140:     	mov	x22, x0
100a4c144:     	mov	w8, #0xad               ; =173
100a4c148:     	str	w8, [x24, #0x28]
100a4c14c:     	stp	x20, x0, [x29, #-0x80]
100a4c150:     	sub	x2, x29, #0x80
100a4c154:     	mov	x0, x23
100a4c158:     	mov	x1, x19
100a4c15c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a4c160:     	mov	x20, x0
100a4c164:     	ldr	x8, [x19]
100a4c168:     	subs	x8, x8, #0x1
100a4c16c:     	str	x8, [x19]
100a4c170:     	b.eq	0x100a4c18c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1f88>
100a4c174:     	ldr	x8, [x22]
100a4c178:     	subs	x8, x8, #0x1
100a4c17c:     	str	x8, [x22]
100a4c180:     	b.eq	0x100a4c1ac <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1fa8>
100a4c184:     	cbnz	x20, 0x100a4c1c0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1fbc>
100a4c188:     	b	0x100a4c454 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2250>
100a4c18c:     	ldr	x8, [x19, #0x8]
100a4c190:     	ldr	x8, [x8, #0x30]
100a4c194:     	mov	x0, x19
100a4c198:     	blr	x8
100a4c19c:     	ldr	x8, [x22]
100a4c1a0:     	subs	x8, x8, #0x1
100a4c1a4:     	str	x8, [x22]
100a4c1a8:     	b.ne	0x100a4c184 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1f80>
100a4c1ac:     	ldr	x8, [x22, #0x8]
100a4c1b0:     	ldr	x8, [x8, #0x30]
100a4c1b4:     	mov	x0, x22
100a4c1b8:     	blr	x8
100a4c1bc:     	cbz	x20, 0x100a4c454 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2250>
100a4c1c0:     	ldr	x8, [sp, #0xe8]
100a4c1c4:     	cbz	x8, 0x100a4c1ec <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1fe8>
100a4c1c8:     	ldr	x9, [sp, #0xe8]
100a4c1cc:     	ldr	x8, [x9]
100a4c1d0:     	subs	x8, x8, #0x1
100a4c1d4:     	str	x8, [x9]
100a4c1d8:     	b.ne	0x100a4c1ec <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1fe8>
100a4c1dc:     	ldr	x0, [sp, #0xe8]
100a4c1e0:     	ldr	x8, [x0, #0x8]
100a4c1e4:     	ldr	x8, [x8, #0x30]
100a4c1e8:     	blr	x8
100a4c1ec:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4c1f0:     	add	x8, x8, #0xf78
100a4c1f4:     	ldr	x2, [x8, #0x160]
100a4c1f8:     	mov	x0, x23
100a4c1fc:     	mov	x1, x20
100a4c200:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4c204:     	cbz	x0, 0x100a4c468 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2264>
100a4c208:     	mov	x26, x0
100a4c20c:     	mov	w8, #0xae               ; =174
100a4c210:     	str	w8, [x24, #0x28]
100a4c214:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4c218:     	ldr	x2, [x8, #0xaf8]
100a4c21c:     	mov	x0, x23
100a4c220:     	mov	x1, x26
100a4c224:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a4c228:     	mov	x22, x0
100a4c22c:     	ldr	x8, [x26]
100a4c230:     	subs	x8, x8, #0x1
100a4c234:     	str	x8, [x26]
100a4c238:     	b.ne	0x100a4c24c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2048>
100a4c23c:     	ldr	x8, [x26, #0x8]
100a4c240:     	ldr	x8, [x8, #0x30]
100a4c244:     	mov	x0, x26
100a4c248:     	blr	x8
100a4c24c:     	cbz	x22, 0x100a4c468 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2264>
100a4c250:     	ldr	x0, [sp, #0xb8]
100a4c254:     	mov	x1, x22
100a4c258:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100a4c25c:     	mov	x26, x0
100a4c260:     	ldr	x8, [x22]
100a4c264:     	subs	x8, x8, #0x1
100a4c268:     	str	x8, [x22]
100a4c26c:     	b.ne	0x100a4c280 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x207c>
100a4c270:     	ldr	x8, [x22, #0x8]
100a4c274:     	ldr	x8, [x8, #0x30]
100a4c278:     	mov	x0, x22
100a4c27c:     	blr	x8
100a4c280:     	cbz	w26, 0x100a4c290 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x208c>
100a4c284:     	cmn	w26, #0x1
100a4c288:     	b.ne	0x100a4c434 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2230>
100a4c28c:     	b	0x100a4c468 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2264>
100a4c290:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4c294:     	add	x8, x8, #0xf78
100a4c298:     	ldr	x2, [x8, #0x160]
100a4c29c:     	mov	x0, x23
100a4c2a0:     	mov	x1, x20
100a4c2a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4c2a8:     	cbz	x0, 0x100a4c494 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2290>
100a4c2ac:     	mov	x19, x0
100a4c2b0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4c2b4:     	ldr	x26, [x8, #0xb00]
100a4c2b8:     	mov	x0, x23
100a4c2bc:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a4c2c0:     	mov	x22, x0
100a4c2c4:     	mov	w8, #0xaf               ; =175
100a4c2c8:     	str	w8, [x24, #0x28]
100a4c2cc:     	stp	x26, x0, [x29, #-0x80]
100a4c2d0:     	sub	x2, x29, #0x80
100a4c2d4:     	mov	x0, x23
100a4c2d8:     	mov	x1, x19
100a4c2dc:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a4c2e0:     	mov	x26, x0
100a4c2e4:     	ldr	x8, [x19]
100a4c2e8:     	subs	x8, x8, #0x1
100a4c2ec:     	str	x8, [x19]
100a4c2f0:     	b.eq	0x100a4c30c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2108>
100a4c2f4:     	ldr	x8, [x22]
100a4c2f8:     	subs	x8, x8, #0x1
100a4c2fc:     	str	x8, [x22]
100a4c300:     	b.eq	0x100a4c32c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2128>
100a4c304:     	cbnz	x26, 0x100a4c340 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x213c>
100a4c308:     	b	0x100a4c494 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2290>
100a4c30c:     	ldr	x8, [x19, #0x8]
100a4c310:     	ldr	x8, [x8, #0x30]
100a4c314:     	mov	x0, x19
100a4c318:     	blr	x8
100a4c31c:     	ldr	x8, [x22]
100a4c320:     	subs	x8, x8, #0x1
100a4c324:     	str	x8, [x22]
100a4c328:     	b.ne	0x100a4c304 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2100>
100a4c32c:     	ldr	x8, [x22, #0x8]
100a4c330:     	ldr	x8, [x8, #0x30]
100a4c334:     	mov	x0, x22
100a4c338:     	blr	x8
100a4c33c:     	cbz	x26, 0x100a4c494 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2290>
100a4c340:     	ldr	x8, [sp, #0xc0]
100a4c344:     	cbz	x8, 0x100a4c36c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2168>
100a4c348:     	ldr	x9, [sp, #0xc0]
100a4c34c:     	ldr	x8, [x9]
100a4c350:     	subs	x8, x8, #0x1
100a4c354:     	str	x8, [x9]
100a4c358:     	b.ne	0x100a4c36c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2168>
100a4c35c:     	ldr	x0, [sp, #0xc0]
100a4c360:     	ldr	x8, [x0, #0x8]
100a4c364:     	ldr	x8, [x8, #0x30]
100a4c368:     	blr	x8
100a4c36c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4c370:     	add	x8, x8, #0xf78
100a4c374:     	ldr	x2, [x8, #0x160]
100a4c378:     	mov	x0, x23
100a4c37c:     	mov	x1, x26
100a4c380:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4c384:     	cbz	x0, 0x100a4c47c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2278>
100a4c388:     	mov	x25, x0
100a4c38c:     	mov	w8, #0xb0               ; =176
100a4c390:     	str	w8, [x24, #0x28]
100a4c394:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4c398:     	ldr	x2, [x8, #0xb08]
100a4c39c:     	mov	x0, x23
100a4c3a0:     	mov	x1, x25
100a4c3a4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a4c3a8:     	mov	x22, x0
100a4c3ac:     	ldr	x8, [x25]
100a4c3b0:     	subs	x8, x8, #0x1
100a4c3b4:     	str	x8, [x25]
100a4c3b8:     	b.ne	0x100a4c3cc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x21c8>
100a4c3bc:     	ldr	x8, [x25, #0x8]
100a4c3c0:     	ldr	x8, [x8, #0x30]
100a4c3c4:     	mov	x0, x25
100a4c3c8:     	blr	x8
100a4c3cc:     	cbz	x22, 0x100a4c47c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2278>
100a4c3d0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4c3d4:     	ldr	x1, [x8, #0xaa8]
100a4c3d8:     	mov	x0, x22
100a4c3dc:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100a4c3e0:     	mov	x25, x0
100a4c3e4:     	ldr	x8, [x22]
100a4c3e8:     	subs	x8, x8, #0x1
100a4c3ec:     	str	x8, [x22]
100a4c3f0:     	b.ne	0x100a4c404 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2200>
100a4c3f4:     	ldr	x8, [x22, #0x8]
100a4c3f8:     	ldr	x8, [x8, #0x30]
100a4c3fc:     	mov	x0, x22
100a4c400:     	blr	x8
100a4c404:     	cmp	w25, #0x1
100a4c408:     	b.eq	0x100a4c418 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2214>
100a4c40c:     	cmn	w25, #0x1
100a4c410:     	b.ne	0x100a4c430 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x222c>
100a4c414:     	b	0x100a4c47c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2278>
100a4c418:     	ldr	x3, [x28]
100a4c41c:     	ldr	x2, [x28, #0x10]
100a4c420:     	mov	x0, x23
100a4c424:     	mov	x1, x26
100a4c428:     	bl	0x100a46100 <_SET_SUBSCRIPT>
100a4c42c:     	tbz	w0, #0x0, 0x100a4c548 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2344>
100a4c430:     	str	x26, [sp, #0xc0]
100a4c434:     	mov	x0, x23
100a4c438:     	bl	0x100a40320 <_CONSIDER_THREADING>
100a4c43c:     	tbnz	w0, #0x0, 0x100a4bfb0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x1dac>
100a4c440:     	mov	x8, x23
100a4c444:     	ldr	x9, [x8, #0x60]!
100a4c448:     	stur	x9, [x29, #-0xa0]
100a4c44c:     	mov	w22, #0xac              ; =172
100a4c450:     	b	0x100a4c4a4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x22a0>
100a4c454:     	mov	x8, x23
100a4c458:     	ldr	x9, [x8, #0x60]!
100a4c45c:     	stur	x9, [x29, #-0xa0]
100a4c460:     	mov	w22, #0xad              ; =173
100a4c464:     	b	0x100a4c4a8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x22a4>
100a4c468:     	mov	x8, x23
100a4c46c:     	ldr	x9, [x8, #0x60]!
100a4c470:     	stur	x9, [x29, #-0xa0]
100a4c474:     	mov	w22, #0xae              ; =174
100a4c478:     	b	0x100a4c4a4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x22a0>
100a4c47c:     	mov	x8, x23
100a4c480:     	ldr	x9, [x8, #0x60]!
100a4c484:     	stur	x9, [x29, #-0xa0]
100a4c488:     	mov	w22, #0xb0              ; =176
100a4c48c:     	str	x26, [sp, #0xc0]
100a4c490:     	b	0x100a4c4a4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x22a0>
100a4c494:     	mov	x8, x23
100a4c498:     	ldr	x9, [x8, #0x60]!
100a4c49c:     	stur	x9, [x29, #-0xa0]
100a4c4a0:     	mov	w22, #0xaf              ; =175
100a4c4a4:     	str	x20, [sp, #0xe8]
100a4c4a8:     	ldp	x9, x10, [x23, #0x68]
100a4c4ac:     	stp	xzr, xzr, [x8, #0x8]
100a4c4b0:     	str	xzr, [x8]
100a4c4b4:     	stur	x10, [x29, #-0x70]
100a4c4b8:     	stp	x9, xzr, [x29, #-0x98]
100a4c4bc:     	ldur	q0, [x29, #-0xa0]
100a4c4c0:     	stur	q0, [x29, #-0x80]
100a4c4c4:     	stp	xzr, xzr, [x29, #-0xa0]
100a4c4c8:     	ldr	x8, [x21]
100a4c4cc:     	subs	x8, x8, #0x1
100a4c4d0:     	str	x8, [x21]
100a4c4d4:     	b.ne	0x100a4c4e8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x22e4>
100a4c4d8:     	ldr	x8, [x21, #0x8]
100a4c4dc:     	ldr	x8, [x8, #0x30]
100a4c4e0:     	mov	x0, x21
100a4c4e4:     	blr	x8
100a4c4e8:     	ldr	x9, [sp, #0xb0]
100a4c4ec:     	ldr	x8, [x9]
100a4c4f0:     	subs	x8, x8, #0x1
100a4c4f4:     	str	x8, [x9]
100a4c4f8:     	b.ne	0x100a4c50c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2308>
100a4c4fc:     	ldr	x0, [sp, #0xb0]
100a4c500:     	ldr	x8, [x0, #0x8]
100a4c504:     	ldr	x8, [x8, #0x30]
100a4c508:     	blr	x8
100a4c50c:     	mov	x0, #0x0                ; =0
100a4c510:     	mov	x26, #0x0               ; =0
100a4c514:     	ldur	q0, [x29, #-0x80]
100a4c518:     	stur	q0, [x29, #-0xa0]
100a4c51c:     	ldur	x8, [x29, #-0x70]
100a4c520:     	stur	x8, [x29, #-0x90]
100a4c524:     	ldp	x12, x9, [sp, #0xd0]
100a4c528:     	ldp	x10, x25, [sp, #0x98]
100a4c52c:     	ldr	x11, [sp, #0x90]
100a4c530:     	mov	x13, x27
100a4c534:     	ldp	x14, x15, [sp, #0xb8]
100a4c538:     	ldr	x16, [sp, #0xe8]
100a4c53c:     	mov	x17, x21
100a4c540:     	mov	x1, x22
100a4c544:     	b	0x100a4a460 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x25c>
100a4c548:     	mov	x8, x23
100a4c54c:     	ldr	x9, [x8, #0x60]!
100a4c550:     	stur	x9, [x29, #-0xa0]
100a4c554:     	mov	w22, #0xb1              ; =177
100a4c558:     	str	x26, [sp, #0xc0]
100a4c55c:     	b	0x100a4c4a4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x22a0>
100a4c560:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100a4c564:     	add	x0, x0, #0x9c7
100a4c568:     	ldr	x1, [sp, #0xb0]
100a4c56c:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100a4c570:     	mov	x0, x23
100a4c574:     	bl	0x100a400bc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a4c578:     	tbz	w0, #0x0, 0x100a4c644 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2440>
100a4c57c:     	ldr	x8, [sp, #0xe0]
100a4c580:     	cbz	x8, 0x100a4c5a8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x23a4>
100a4c584:     	ldr	x9, [sp, #0xe0]
100a4c588:     	ldr	x8, [x9]
100a4c58c:     	subs	x8, x8, #0x1
100a4c590:     	str	x8, [x9]
100a4c594:     	b.ne	0x100a4c5a8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x23a4>
100a4c598:     	ldr	x0, [sp, #0xe0]
100a4c59c:     	ldr	x8, [x0, #0x8]
100a4c5a0:     	ldr	x8, [x8, #0x30]
100a4c5a4:     	blr	x8
100a4c5a8:     	ldr	x9, [sp, #0xb0]
100a4c5ac:     	ldr	x8, [x9]
100a4c5b0:     	subs	x8, x8, #0x1
100a4c5b4:     	str	x8, [x9]
100a4c5b8:     	b.ne	0x100a4c5cc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x23c8>
100a4c5bc:     	ldr	x0, [sp, #0xb0]
100a4c5c0:     	ldr	x8, [x0, #0x8]
100a4c5c4:     	ldr	x8, [x8, #0x30]
100a4c5c8:     	blr	x8
100a4c5cc:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4c5d0:     	ldr	x1, [x8, #0xb10]
100a4c5d4:     	ldr	x0, [sp, #0xd8]
100a4c5d8:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100a4c5dc:     	cmp	w0, #0x1
100a4c5e0:     	b.ne	0x100a4c5fc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x23f8>
100a4c5e4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4c5e8:     	ldr	x1, [x8, #0xb18]
100a4c5ec:     	ldr	x0, [sp, #0xd8]
100a4c5f0:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100a4c5f4:     	cmp	w0, #0x1
100a4c5f8:     	b.eq	0x100a4c7d4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x25d0>
100a4c5fc:     	cmn	w0, #0x1
100a4c600:     	b.ne	0x100a4c690 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x248c>
100a4c604:     	mov	x0, #0x0                ; =0
100a4c608:     	mov	x26, #0x0               ; =0
100a4c60c:     	ldr	q0, [x23, #0x60]
100a4c610:     	stur	q0, [x29, #-0xa0]
100a4c614:     	ldr	x8, [x23, #0x70]
100a4c618:     	stur	x8, [x29, #-0x90]
100a4c61c:     	stp	xzr, xzr, [x23, #0x68]
100a4c620:     	str	xzr, [x23, #0x60]
100a4c624:     	mov	w1, #0xb2               ; =178
100a4c628:     	ldp	x12, x9, [sp, #0xd0]
100a4c62c:     	ldp	x10, x25, [sp, #0x98]
100a4c630:     	ldr	x11, [sp, #0x90]
100a4c634:     	mov	x13, x27
100a4c638:     	ldp	x14, x15, [sp, #0xb8]
100a4c63c:     	ldp	x17, x16, [sp, #0xe0]
100a4c640:     	b	0x100a4a460 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x25c>
100a4c644:     	ldr	q0, [x23, #0x60]
100a4c648:     	stur	q0, [x29, #-0xa0]
100a4c64c:     	ldr	x8, [x23, #0x70]
100a4c650:     	stp	xzr, xzr, [x23, #0x68]
100a4c654:     	str	xzr, [x23, #0x60]
100a4c658:     	stur	x8, [x29, #-0x70]
100a4c65c:     	ldur	q0, [x29, #-0xa0]
100a4c660:     	stur	q0, [x29, #-0x80]
100a4c664:     	stp	xzr, xzr, [x29, #-0x98]
100a4c668:     	stur	xzr, [x29, #-0xa0]
100a4c66c:     	mov	w22, #0xac              ; =172
100a4c670:     	ldr	x8, [sp, #0xe0]
100a4c674:     	cbz	x8, 0x100a4c7cc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x25c8>
100a4c678:     	ldr	x21, [sp, #0xe0]
100a4c67c:     	ldr	x8, [x21]
100a4c680:     	subs	x8, x8, #0x1
100a4c684:     	str	x8, [x21]
100a4c688:     	b.ne	0x100a4c4e8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x22e4>
100a4c68c:     	b	0x100a4c4d8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x22d4>
100a4c690:     	stp	xzr, xzr, [sp, #0xa8]
100a4c694:     	adrp	x28, 0x10260f000 <__MergedGlobals.122+0x600>
100a4c698:     	add	x28, x28, #0x838
100a4c69c:     	ldr	x20, [x28, #0x300]
100a4c6a0:     	mov	w0, #0x4                ; =4
100a4c6a4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a4c6a8:     	mov	x21, x0
100a4c6ac:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4c6b0:     	ldr	x2, [x2, #0x3a0]
100a4c6b4:     	mov	x1, x20
100a4c6b8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a4c6bc:     	ldr	x1, [x28, #0x308]
100a4c6c0:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4c6c4:     	ldr	x2, [x2, #0x380]
100a4c6c8:     	mov	x0, x21
100a4c6cc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a4c6d0:     	ldr	x1, [x28, #0x310]
100a4c6d4:     	str	x21, [sp, #0x88]
100a4c6d8:     	mov	x0, x21
100a4c6dc:     	mov	x2, x27
100a4c6e0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a4c6e4:     	ldr	x25, [x28, #0x318]
100a4c6e8:     	ldr	x20, [x28, #0x320]
100a4c6ec:     	mov	w0, #0x1                ; =1
100a4c6f0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a4c6f4:     	mov	x22, x0
100a4c6f8:     	mov	x1, x20
100a4c6fc:     	ldr	x2, [sp, #0x90]
100a4c700:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a4c704:     	mov	x0, x23
100a4c708:     	mov	w1, #0x4                ; =4
100a4c70c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a4c710:     	mov	x21, x0
100a4c714:     	str	x22, [x0, #0x18]
100a4c718:     	ldr	x20, [x28, #0x290]
100a4c71c:     	mov	w0, #0x1                ; =1
100a4c720:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a4c724:     	mov	x22, x0
100a4c728:     	mov	x1, x20
100a4c72c:     	ldr	x2, [sp, #0xc8]
100a4c730:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a4c734:     	str	x22, [x21, #0x20]
100a4c738:     	ldr	x1, [sp, #0xd0]
100a4c73c:     	ldr	x8, [x1]
100a4c740:     	add	x8, x8, #0x1
100a4c744:     	str	x8, [x1]
100a4c748:     	str	x1, [x21, #0x28]
100a4c74c:     	ldr	x26, [x28]
100a4c750:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4c754:     	add	x8, x8, #0xf78
100a4c758:     	ldr	x2, [x8, #0x160]
100a4c75c:     	mov	x0, x23
100a4c760:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4c764:     	cbz	x0, 0x100a4c9fc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x27f8>
100a4c768:     	mov	x20, x0
100a4c76c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4c770:     	ldr	x28, [x8, #0x838]
100a4c774:     	mov	x0, x23
100a4c778:     	mov	x1, #0x0                ; =0
100a4c77c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100a4c780:     	mov	x22, x0
100a4c784:     	mov	w8, #0xb9               ; =185
100a4c788:     	str	w8, [x24, #0x28]
100a4c78c:     	stp	x28, x0, [x29, #-0x80]
100a4c790:     	sub	x2, x29, #0x80
100a4c794:     	mov	x0, x23
100a4c798:     	mov	x1, x20
100a4c79c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a4c7a0:     	mov	x28, x0
100a4c7a4:     	ldr	x8, [x20]
100a4c7a8:     	subs	x8, x8, #0x1
100a4c7ac:     	str	x8, [x20]
100a4c7b0:     	b.eq	0x100a4c854 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2650>
100a4c7b4:     	ldr	x8, [x22]
100a4c7b8:     	subs	x8, x8, #0x1
100a4c7bc:     	str	x8, [x22]
100a4c7c0:     	b.eq	0x100a4c874 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2670>
100a4c7c4:     	cbnz	x28, 0x100a4c888 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2684>
100a4c7c8:     	b	0x100a4c9fc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x27f8>
100a4c7cc:     	mov	x21, #0x0               ; =0
100a4c7d0:     	b	0x100a4c4e8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x22e4>
100a4c7d4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4c7d8:     	add	x8, x8, #0xf78
100a4c7dc:     	ldr	x2, [x8, #0x160]
100a4c7e0:     	mov	x0, x23
100a4c7e4:     	mov	x1, x27
100a4c7e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4c7ec:     	cbz	x0, 0x100a4cab8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x28b4>
100a4c7f0:     	mov	x22, x0
100a4c7f4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4c7f8:     	ldr	x20, [x8, #0xb20]
100a4c7fc:     	mov	x0, x23
100a4c800:     	mov	x1, #0x0                ; =0
100a4c804:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100a4c808:     	mov	x21, x0
100a4c80c:     	mov	w8, #0xb3               ; =179
100a4c810:     	str	w8, [x24, #0x28]
100a4c814:     	stp	x20, x0, [x29, #-0x80]
100a4c818:     	sub	x2, x29, #0x80
100a4c81c:     	mov	x0, x23
100a4c820:     	mov	x1, x22
100a4c824:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a4c828:     	mov	x20, x0
100a4c82c:     	ldr	x8, [x22]
100a4c830:     	subs	x8, x8, #0x1
100a4c834:     	str	x8, [x22]
100a4c838:     	b.eq	0x100a4ca80 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x287c>
100a4c83c:     	ldr	x8, [x21]
100a4c840:     	subs	x8, x8, #0x1
100a4c844:     	str	x8, [x21]
100a4c848:     	b.eq	0x100a4caa0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x289c>
100a4c84c:     	cbz	x20, 0x100a4cab4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x28b0>
100a4c850:     	b	0x100a4cb88 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2984>
100a4c854:     	ldr	x8, [x20, #0x8]
100a4c858:     	ldr	x8, [x8, #0x30]
100a4c85c:     	mov	x0, x20
100a4c860:     	blr	x8
100a4c864:     	ldr	x8, [x22]
100a4c868:     	subs	x8, x8, #0x1
100a4c86c:     	str	x8, [x22]
100a4c870:     	b.ne	0x100a4c7c4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x25c0>
100a4c874:     	ldr	x8, [x22, #0x8]
100a4c878:     	ldr	x8, [x8, #0x30]
100a4c87c:     	mov	x0, x22
100a4c880:     	blr	x8
100a4c884:     	cbz	x28, 0x100a4c9fc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x27f8>
100a4c888:     	mov	x0, x23
100a4c88c:     	mov	w1, #0x2                ; =2
100a4c890:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a4c894:     	mov	x22, x0
100a4c898:     	str	x28, [x0, #0x18]
100a4c89c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4c8a0:     	ldr	x1, [x1, #0x98]
100a4c8a4:     	ldr	x0, [sp, #0xf8]
100a4c8a8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a4c8ac:     	cbz	w0, 0x100a4c93c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2738>
100a4c8b0:     	cmn	w0, #0x1
100a4c8b4:     	b.eq	0x100a4cb48 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2944>
100a4c8b8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4c8bc:     	add	x8, x8, #0xf78
100a4c8c0:     	ldr	x2, [x8, #0x160]
100a4c8c4:     	mov	x0, x23
100a4c8c8:     	ldr	x1, [sp, #0xf8]
100a4c8cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4c8d0:     	cbz	x0, 0x100a4cb48 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2944>
100a4c8d4:     	mov	x20, x0
100a4c8d8:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4c8dc:     	ldr	x28, [x8, #0x838]
100a4c8e0:     	mov	x0, x23
100a4c8e4:     	mov	x1, #0x0                ; =0
100a4c8e8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100a4c8ec:     	mov	w8, #0xb9               ; =185
100a4c8f0:     	str	w8, [x24, #0x28]
100a4c8f4:     	stp	x28, x0, [x29, #-0x80]
100a4c8f8:     	str	x0, [sp, #0x80]
100a4c8fc:     	sub	x2, x29, #0x80
100a4c900:     	mov	x0, x23
100a4c904:     	mov	x1, x20
100a4c908:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a4c90c:     	mov	x28, x0
100a4c910:     	ldr	x8, [x20]
100a4c914:     	subs	x8, x8, #0x1
100a4c918:     	str	x8, [x20]
100a4c91c:     	b.eq	0x100a4cb10 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x290c>
100a4c920:     	ldr	x9, [sp, #0x80]
100a4c924:     	ldr	x8, [x9]
100a4c928:     	subs	x8, x8, #0x1
100a4c92c:     	str	x8, [x9]
100a4c930:     	b.eq	0x100a4cb34 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2930>
100a4c934:     	cbnz	x28, 0x100a4c94c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2748>
100a4c938:     	b	0x100a4cb48 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2944>
100a4c93c:     	mov	x0, x23
100a4c940:     	mov	x1, #0x0                ; =0
100a4c944:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100a4c948:     	mov	x28, x0
100a4c94c:     	str	x28, [x22, #0x20]
100a4c950:     	stur	x22, [x29, #-0x80]
100a4c954:     	sub	x1, x29, #0x80
100a4c958:     	mov	x0, x23
100a4c95c:     	bl	0x102489774 <_impl___main__$$$helper_function__unpack_list>
100a4c960:     	cbz	x0, 0x100a4c9fc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x27f8>
100a4c964:     	mov	x20, x0
100a4c968:     	mov	w0, #0x1                ; =1
100a4c96c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a4c970:     	mov	x22, x0
100a4c974:     	mov	x1, x26
100a4c978:     	mov	x2, x20
100a4c97c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a4c980:     	ldr	x8, [x20]
100a4c984:     	subs	x8, x8, #0x1
100a4c988:     	str	x8, [x20]
100a4c98c:     	b.ne	0x100a4c9a0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x279c>
100a4c990:     	ldr	x8, [x20, #0x8]
100a4c994:     	ldr	x8, [x8, #0x30]
100a4c998:     	mov	x0, x20
100a4c99c:     	blr	x8
100a4c9a0:     	str	x22, [x21, #0x30]
100a4c9a4:     	stur	x21, [x29, #-0x80]
100a4c9a8:     	sub	x1, x29, #0x80
100a4c9ac:     	mov	x0, x23
100a4c9b0:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
100a4c9b4:     	cbz	x0, 0x100a4cadc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x28d8>
100a4c9b8:     	mov	x20, x0
100a4c9bc:     	ldr	x0, [sp, #0x88]
100a4c9c0:     	mov	x1, x25
100a4c9c4:     	mov	x2, x20
100a4c9c8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a4c9cc:     	ldr	x8, [x20]
100a4c9d0:     	subs	x8, x8, #0x1
100a4c9d4:     	str	x8, [x20]
100a4c9d8:     	b.ne	0x100a4c9ec <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x27e8>
100a4c9dc:     	ldr	x8, [x20, #0x8]
100a4c9e0:     	ldr	x8, [x8, #0x30]
100a4c9e4:     	mov	x0, x20
100a4c9e8:     	blr	x8
100a4c9ec:     	ldp	x0, x26, [sp, #0x88]
100a4c9f0:     	ldp	x19, x28, [sp, #0xf8]
100a4c9f4:     	ldp	x25, x24, [sp, #0x98]
100a4c9f8:     	b	0x100a4ab78 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x974>
100a4c9fc:     	ldr	q0, [x23, #0x60]
100a4ca00:     	stur	q0, [x29, #-0xa0]
100a4ca04:     	ldr	x8, [x23, #0x70]
100a4ca08:     	stur	x8, [x29, #-0x90]
100a4ca0c:     	stp	xzr, xzr, [x23, #0x68]
100a4ca10:     	str	xzr, [x23, #0x60]
100a4ca14:     	ldr	x8, [x21]
100a4ca18:     	subs	x8, x8, #0x1
100a4ca1c:     	str	x8, [x21]
100a4ca20:     	b.ne	0x100a4ca34 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2830>
100a4ca24:     	ldr	x8, [x21, #0x8]
100a4ca28:     	ldr	x8, [x8, #0x30]
100a4ca2c:     	mov	x0, x21
100a4ca30:     	blr	x8
100a4ca34:     	mov	w20, #0xb9              ; =185
100a4ca38:     	ldr	x8, [sp, #0x88]
100a4ca3c:     	ldr	x9, [x8]
100a4ca40:     	subs	x9, x9, #0x1
100a4ca44:     	str	x9, [x8]
100a4ca48:     	b.ne	0x100a4ca5c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2858>
100a4ca4c:     	ldr	x0, [sp, #0x88]
100a4ca50:     	ldr	x8, [x0, #0x8]
100a4ca54:     	ldr	x8, [x8, #0x30]
100a4ca58:     	blr	x8
100a4ca5c:     	ldp	x26, x0, [sp, #0xa8]
100a4ca60:     	ldp	x12, x9, [sp, #0xd0]
100a4ca64:     	ldp	x10, x25, [sp, #0x98]
100a4ca68:     	ldr	x11, [sp, #0x90]
100a4ca6c:     	mov	x13, x27
100a4ca70:     	ldp	x14, x15, [sp, #0xb8]
100a4ca74:     	ldp	x17, x16, [sp, #0xe0]
100a4ca78:     	mov	x1, x20
100a4ca7c:     	b	0x100a4a460 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x25c>
100a4ca80:     	ldr	x8, [x22, #0x8]
100a4ca84:     	ldr	x8, [x8, #0x30]
100a4ca88:     	mov	x0, x22
100a4ca8c:     	blr	x8
100a4ca90:     	ldr	x8, [x21]
100a4ca94:     	subs	x8, x8, #0x1
100a4ca98:     	str	x8, [x21]
100a4ca9c:     	b.ne	0x100a4c84c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2648>
100a4caa0:     	ldr	x8, [x21, #0x8]
100a4caa4:     	ldr	x8, [x8, #0x30]
100a4caa8:     	mov	x0, x21
100a4caac:     	blr	x8
100a4cab0:     	cbnz	x20, 0x100a4cb88 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2984>
100a4cab4:     	mov	x0, #0x0                ; =0
100a4cab8:     	mov	x26, #0x0               ; =0
100a4cabc:     	ldr	q0, [x23, #0x60]
100a4cac0:     	stur	q0, [x29, #-0xa0]
100a4cac4:     	ldr	x8, [x23, #0x70]
100a4cac8:     	stur	x8, [x29, #-0x90]
100a4cacc:     	stp	xzr, xzr, [x23, #0x68]
100a4cad0:     	str	xzr, [x23, #0x60]
100a4cad4:     	mov	w1, #0xb3               ; =179
100a4cad8:     	b	0x100a4c628 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2424>
100a4cadc:     	ldr	q0, [x23, #0x60]
100a4cae0:     	stur	q0, [x29, #-0xa0]
100a4cae4:     	ldr	x8, [x23, #0x70]
100a4cae8:     	stur	x8, [x29, #-0x90]
100a4caec:     	stp	xzr, xzr, [x23, #0x68]
100a4caf0:     	str	xzr, [x23, #0x60]
100a4caf4:     	mov	w20, #0xb8              ; =184
100a4caf8:     	ldr	x8, [sp, #0x88]
100a4cafc:     	ldr	x9, [x8]
100a4cb00:     	subs	x9, x9, #0x1
100a4cb04:     	str	x9, [x8]
100a4cb08:     	b.ne	0x100a4ca5c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2858>
100a4cb0c:     	b	0x100a4ca4c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2848>
100a4cb10:     	ldr	x8, [x20, #0x8]
100a4cb14:     	ldr	x8, [x8, #0x30]
100a4cb18:     	mov	x0, x20
100a4cb1c:     	blr	x8
100a4cb20:     	ldr	x9, [sp, #0x80]
100a4cb24:     	ldr	x8, [x9]
100a4cb28:     	subs	x8, x8, #0x1
100a4cb2c:     	str	x8, [x9]
100a4cb30:     	b.ne	0x100a4c934 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2730>
100a4cb34:     	ldr	x0, [sp, #0x80]
100a4cb38:     	ldr	x8, [x0, #0x8]
100a4cb3c:     	ldr	x8, [x8, #0x30]
100a4cb40:     	blr	x8
100a4cb44:     	cbnz	x28, 0x100a4c94c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2748>
100a4cb48:     	mov	x8, x23
100a4cb4c:     	ldr	x11, [x8, #0x60]!
100a4cb50:     	ldp	x9, x10, [x23, #0x68]
100a4cb54:     	stp	x11, x9, [x29, #-0xa0]
100a4cb58:     	stur	x10, [x29, #-0x90]
100a4cb5c:     	stp	xzr, xzr, [x8, #0x8]
100a4cb60:     	str	xzr, [x8]
100a4cb64:     	ldr	x8, [x22]
100a4cb68:     	subs	x8, x8, #0x1
100a4cb6c:     	str	x8, [x22]
100a4cb70:     	b.ne	0x100a4ca14 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2810>
100a4cb74:     	ldr	x8, [x22, #0x8]
100a4cb78:     	ldr	x8, [x8, #0x30]
100a4cb7c:     	mov	x0, x22
100a4cb80:     	blr	x8
100a4cb84:     	b	0x100a4ca14 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2810>
100a4cb88:     	mov	x0, x20
100a4cb8c:     	bl	0x1024b0700 <_MAKE_ITERATOR>
100a4cb90:     	mov	x25, x0
100a4cb94:     	ldr	x8, [x20]
100a4cb98:     	subs	x8, x8, #0x1
100a4cb9c:     	str	x8, [x20]
100a4cba0:     	b.ne	0x100a4cbb4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x29b0>
100a4cba4:     	ldr	x8, [x20, #0x8]
100a4cba8:     	ldr	x8, [x8, #0x30]
100a4cbac:     	mov	x0, x20
100a4cbb0:     	blr	x8
100a4cbb4:     	cbz	x25, 0x100a4cab4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x28b0>
100a4cbb8:     	mov	x20, #0x0               ; =0
100a4cbbc:     	mov	x26, #0x0               ; =0
100a4cbc0:     	stp	x26, x20, [sp, #0xa8]
100a4cbc4:     	ldr	x8, [x25, #0x8]
100a4cbc8:     	ldr	x8, [x8, #0xe0]
100a4cbcc:     	cbz	x8, 0x100a4d32c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3128>
100a4cbd0:     	mov	x0, x25
100a4cbd4:     	blr	x8
100a4cbd8:     	cbz	x0, 0x100a4d33c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3138>
100a4cbdc:     	mov	x26, x0
100a4cbe0:     	ldr	x8, [sp, #0xa8]
100a4cbe4:     	cbz	x8, 0x100a4cc40 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2a3c>
100a4cbe8:     	ldr	x9, [sp, #0xa8]
100a4cbec:     	ldr	x8, [x9]
100a4cbf0:     	subs	x8, x8, #0x1
100a4cbf4:     	str	x8, [x9]
100a4cbf8:     	b.ne	0x100a4cc0c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2a08>
100a4cbfc:     	ldr	x0, [sp, #0xa8]
100a4cc00:     	ldr	x8, [x0, #0x8]
100a4cc04:     	ldr	x8, [x8, #0x30]
100a4cc08:     	blr	x8
100a4cc0c:     	ldr	x8, [x26]
100a4cc10:     	add	x8, x8, #0x1
100a4cc14:     	str	x8, [x26]
100a4cc18:     	ldr	x9, [sp, #0xa8]
100a4cc1c:     	ldr	x8, [x9]
100a4cc20:     	subs	x8, x8, #0x1
100a4cc24:     	str	x8, [x9]
100a4cc28:     	b.ne	0x100a4cc4c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2a48>
100a4cc2c:     	ldr	x0, [sp, #0xa8]
100a4cc30:     	ldr	x8, [x0, #0x8]
100a4cc34:     	ldr	x8, [x8, #0x30]
100a4cc38:     	blr	x8
100a4cc3c:     	b	0x100a4cc4c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2a48>
100a4cc40:     	ldr	x8, [x26]
100a4cc44:     	add	x8, x8, #0x1
100a4cc48:     	str	x8, [x26]
100a4cc4c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4cc50:     	add	x8, x8, #0xf78
100a4cc54:     	ldr	x2, [x8, #0x160]
100a4cc58:     	mov	x0, x23
100a4cc5c:     	mov	x1, x26
100a4cc60:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4cc64:     	cbz	x0, 0x100a4d190 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2f8c>
100a4cc68:     	mov	x22, x0
100a4cc6c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4cc70:     	ldr	x20, [x8, #0xae8]
100a4cc74:     	mov	x0, x23
100a4cc78:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a4cc7c:     	mov	x21, x0
100a4cc80:     	mov	w8, #0xb4               ; =180
100a4cc84:     	str	w8, [x24, #0x28]
100a4cc88:     	stp	x20, x0, [x29, #-0x80]
100a4cc8c:     	sub	x2, x29, #0x80
100a4cc90:     	mov	x0, x23
100a4cc94:     	mov	x1, x22
100a4cc98:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a4cc9c:     	mov	x20, x0
100a4cca0:     	ldr	x8, [x22]
100a4cca4:     	subs	x8, x8, #0x1
100a4cca8:     	str	x8, [x22]
100a4ccac:     	b.eq	0x100a4ccc8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2ac4>
100a4ccb0:     	ldr	x8, [x21]
100a4ccb4:     	subs	x8, x8, #0x1
100a4ccb8:     	str	x8, [x21]
100a4ccbc:     	b.eq	0x100a4cce8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2ae4>
100a4ccc0:     	cbnz	x20, 0x100a4ccfc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2af8>
100a4ccc4:     	b	0x100a4d190 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2f8c>
100a4ccc8:     	ldr	x8, [x22, #0x8]
100a4cccc:     	ldr	x8, [x8, #0x30]
100a4ccd0:     	mov	x0, x22
100a4ccd4:     	blr	x8
100a4ccd8:     	ldr	x8, [x21]
100a4ccdc:     	subs	x8, x8, #0x1
100a4cce0:     	str	x8, [x21]
100a4cce4:     	b.ne	0x100a4ccc0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2abc>
100a4cce8:     	ldr	x8, [x21, #0x8]
100a4ccec:     	ldr	x8, [x8, #0x30]
100a4ccf0:     	mov	x0, x21
100a4ccf4:     	blr	x8
100a4ccf8:     	cbz	x20, 0x100a4d190 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2f8c>
100a4ccfc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4cd00:     	add	x8, x8, #0xf78
100a4cd04:     	ldr	x2, [x8, #0x160]
100a4cd08:     	mov	x0, x23
100a4cd0c:     	mov	x1, x20
100a4cd10:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4cd14:     	mov	x21, x0
100a4cd18:     	ldr	x8, [x20]
100a4cd1c:     	subs	x8, x8, #0x1
100a4cd20:     	str	x8, [x20]
100a4cd24:     	b.ne	0x100a4cd38 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2b34>
100a4cd28:     	ldr	x8, [x20, #0x8]
100a4cd2c:     	ldr	x8, [x8, #0x30]
100a4cd30:     	mov	x0, x20
100a4cd34:     	blr	x8
100a4cd38:     	cbz	x21, 0x100a4d190 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2f8c>
100a4cd3c:     	mov	w8, #0xb4               ; =180
100a4cd40:     	str	w8, [x24, #0x28]
100a4cd44:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4cd48:     	ldr	x2, [x8, #0xb28]
100a4cd4c:     	mov	x0, x23
100a4cd50:     	mov	x1, x21
100a4cd54:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a4cd58:     	mov	x20, x0
100a4cd5c:     	ldr	x8, [x21]
100a4cd60:     	subs	x8, x8, #0x1
100a4cd64:     	str	x8, [x21]
100a4cd68:     	b.ne	0x100a4cd7c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2b78>
100a4cd6c:     	ldr	x8, [x21, #0x8]
100a4cd70:     	ldr	x8, [x8, #0x30]
100a4cd74:     	mov	x0, x21
100a4cd78:     	blr	x8
100a4cd7c:     	cbz	x20, 0x100a4d190 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2f8c>
100a4cd80:     	ldr	x8, [sp, #0xb0]
100a4cd84:     	cbz	x8, 0x100a4cdac <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2ba8>
100a4cd88:     	ldr	x9, [sp, #0xb0]
100a4cd8c:     	ldr	x8, [x9]
100a4cd90:     	subs	x8, x8, #0x1
100a4cd94:     	str	x8, [x9]
100a4cd98:     	b.ne	0x100a4cdac <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2ba8>
100a4cd9c:     	ldr	x0, [sp, #0xb0]
100a4cda0:     	ldr	x8, [x0, #0x8]
100a4cda4:     	ldr	x8, [x8, #0x30]
100a4cda8:     	blr	x8
100a4cdac:     	mov	x0, x20
100a4cdb0:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4cdb4:     	ldr	x1, [x1, #0x98]
100a4cdb8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a4cdbc:     	cbz	w0, 0x100a4d09c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2e98>
100a4cdc0:     	cmn	w0, #0x1
100a4cdc4:     	b.eq	0x100a4d178 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2f74>
100a4cdc8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a4cdcc:     	add	x8, x8, #0xf78
100a4cdd0:     	ldr	x2, [x8, #0x160]
100a4cdd4:     	mov	x0, x23
100a4cdd8:     	mov	x1, x26
100a4cddc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a4cde0:     	cbz	x0, 0x100a4d178 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2f74>
100a4cde4:     	mov	x21, x0
100a4cde8:     	mov	w8, #0xb5               ; =181
100a4cdec:     	str	w8, [x24, #0x28]
100a4cdf0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4cdf4:     	ldr	x2, [x8, #0x738]
100a4cdf8:     	mov	x0, x23
100a4cdfc:     	mov	x1, x21
100a4ce00:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a4ce04:     	str	x0, [sp, #0xa8]
100a4ce08:     	ldr	x8, [x21]
100a4ce0c:     	subs	x8, x8, #0x1
100a4ce10:     	str	x8, [x21]
100a4ce14:     	b.ne	0x100a4ce28 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2c24>
100a4ce18:     	ldr	x8, [x21, #0x8]
100a4ce1c:     	ldr	x8, [x8, #0x30]
100a4ce20:     	mov	x0, x21
100a4ce24:     	blr	x8
100a4ce28:     	ldr	x8, [sp, #0xa8]
100a4ce2c:     	cbz	x8, 0x100a4d178 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2f74>
100a4ce30:     	ldr	x0, [sp, #0xa0]
100a4ce34:     	bl	0x1024b0700 <_MAKE_ITERATOR>
100a4ce38:     	cbz	x0, 0x100a4d2b8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x30b4>
100a4ce3c:     	mov	x28, x0
100a4ce40:     	mov	x0, #0x0                ; =0
100a4ce44:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
100a4ce48:     	mov	x19, x0
100a4ce4c:     	mov	x22, #0x0               ; =0
100a4ce50:     	ldr	x8, [x28, #0x8]
100a4ce54:     	ldr	x8, [x8, #0xe0]
100a4ce58:     	cbz	x8, 0x100a4cf38 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2d34>
100a4ce5c:     	mov	x0, x28
100a4ce60:     	blr	x8
100a4ce64:     	cbz	x0, 0x100a4cf48 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2d44>
100a4ce68:     	mov	x21, x0
100a4ce6c:     	cbz	x22, 0x100a4cec0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2cbc>
100a4ce70:     	ldr	x8, [x22]
100a4ce74:     	subs	x8, x8, #0x1
100a4ce78:     	str	x8, [x22]
100a4ce7c:     	b.ne	0x100a4ce90 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2c8c>
100a4ce80:     	ldr	x8, [x22, #0x8]
100a4ce84:     	ldr	x8, [x8, #0x30]
100a4ce88:     	mov	x0, x22
100a4ce8c:     	blr	x8
100a4ce90:     	ldr	x8, [x21]
100a4ce94:     	add	x8, x8, #0x1
100a4ce98:     	str	x8, [x21]
100a4ce9c:     	ldr	x8, [x22]
100a4cea0:     	subs	x8, x8, #0x1
100a4cea4:     	str	x8, [x22]
100a4cea8:     	b.ne	0x100a4cecc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2cc8>
100a4ceac:     	ldr	x8, [x22, #0x8]
100a4ceb0:     	ldr	x8, [x8, #0x30]
100a4ceb4:     	mov	x0, x22
100a4ceb8:     	blr	x8
100a4cebc:     	b	0x100a4cecc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2cc8>
100a4cec0:     	ldr	x8, [x21]
100a4cec4:     	add	x8, x8, #0x1
100a4cec8:     	str	x8, [x21]
100a4cecc:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4ced0:     	ldr	x2, [x8, #0x778]
100a4ced4:     	mov	x0, x23
100a4ced8:     	mov	x1, x21
100a4cedc:     	bl	0x100a3fe54 <_LOOKUP_SUBSCRIPT>
100a4cee0:     	cbz	x0, 0x100a4d0c8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2ec4>
100a4cee4:     	mov	x22, x0
100a4cee8:     	mov	x0, x19
100a4ceec:     	mov	x1, x22
100a4cef0:     	bl	0x102592d90 <dyld_stub_binder+0x102592d90>
100a4cef4:     	str	w0, [sp, #0xb0]
100a4cef8:     	ldr	x8, [x22]
100a4cefc:     	subs	x8, x8, #0x1
100a4cf00:     	str	x8, [x22]
100a4cf04:     	b.ne	0x100a4cf18 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2d14>
100a4cf08:     	ldr	x8, [x22, #0x8]
100a4cf0c:     	ldr	x8, [x8, #0x30]
100a4cf10:     	mov	x0, x22
100a4cf14:     	blr	x8
100a4cf18:     	ldr	w8, [sp, #0xb0]
100a4cf1c:     	cmn	w8, #0x1
100a4cf20:     	b.eq	0x100a4d0c8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2ec4>
100a4cf24:     	mov	x0, x23
100a4cf28:     	bl	0x100a40320 <_CONSIDER_THREADING>
100a4cf2c:     	mov	x22, x21
100a4cf30:     	tbnz	w0, #0x0, 0x100a4ce50 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2c4c>
100a4cf34:     	b	0x100a4d0c8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2ec4>
100a4cf38:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100a4cf3c:     	add	x0, x0, #0x9c7
100a4cf40:     	mov	x1, x28
100a4cf44:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100a4cf48:     	mov	x0, x23
100a4cf4c:     	bl	0x100a400bc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a4cf50:     	tbz	w0, #0x0, 0x100a4d2e0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x30dc>
100a4cf54:     	ldr	x8, [x19]
100a4cf58:     	add	x8, x8, #0x1
100a4cf5c:     	str	x8, [x19]
100a4cf60:     	ldr	x8, [x28]
100a4cf64:     	subs	x8, x8, #0x1
100a4cf68:     	str	x8, [x28]
100a4cf6c:     	b.eq	0x100a4cf88 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2d84>
100a4cf70:     	ldr	x8, [x19]
100a4cf74:     	subs	x8, x8, #0x1
100a4cf78:     	str	x8, [x19]
100a4cf7c:     	b.eq	0x100a4cfa8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2da4>
100a4cf80:     	cbnz	x22, 0x100a4cfbc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2db8>
100a4cf84:     	b	0x100a4cffc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2df8>
100a4cf88:     	ldr	x8, [x28, #0x8]
100a4cf8c:     	ldr	x8, [x8, #0x30]
100a4cf90:     	mov	x0, x28
100a4cf94:     	blr	x8
100a4cf98:     	ldr	x8, [x19]
100a4cf9c:     	subs	x8, x8, #0x1
100a4cfa0:     	str	x8, [x19]
100a4cfa4:     	b.ne	0x100a4cf80 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2d7c>
100a4cfa8:     	ldr	x8, [x19, #0x8]
100a4cfac:     	ldr	x8, [x8, #0x30]
100a4cfb0:     	mov	x0, x19
100a4cfb4:     	blr	x8
100a4cfb8:     	cbz	x22, 0x100a4cffc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2df8>
100a4cfbc:     	ldr	x8, [x22]
100a4cfc0:     	subs	x8, x8, #0x1
100a4cfc4:     	str	x8, [x22]
100a4cfc8:     	b.ne	0x100a4cfe0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2ddc>
100a4cfcc:     	ldr	x8, [x22, #0x8]
100a4cfd0:     	ldr	x8, [x8, #0x30]
100a4cfd4:     	mov	x0, x22
100a4cfd8:     	blr	x8
100a4cfdc:     	ldr	x8, [x22]
100a4cfe0:     	subs	x8, x8, #0x1
100a4cfe4:     	str	x8, [x22]
100a4cfe8:     	b.ne	0x100a4cffc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2df8>
100a4cfec:     	ldr	x8, [x22, #0x8]
100a4cff0:     	ldr	x8, [x8, #0x30]
100a4cff4:     	mov	x0, x22
100a4cff8:     	blr	x8
100a4cffc:     	mov	x0, x19
100a4d000:     	ldr	x22, [sp, #0xa8]
100a4d004:     	mov	x1, x22
100a4d008:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100a4d00c:     	mov	x21, x0
100a4d010:     	ldr	x8, [x22]
100a4d014:     	subs	x8, x8, #0x1
100a4d018:     	str	x8, [x22]
100a4d01c:     	b.eq	0x100a4d044 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2e40>
100a4d020:     	ldr	x8, [x19]
100a4d024:     	subs	x8, x8, #0x1
100a4d028:     	str	x8, [x19]
100a4d02c:     	b.eq	0x100a4d064 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2e60>
100a4d030:     	cmp	w21, #0x1
100a4d034:     	b.eq	0x100a4d07c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2e78>
100a4d038:     	cmn	w21, #0x1
100a4d03c:     	b.ne	0x100a4d09c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2e98>
100a4d040:     	b	0x100a4d2f0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x30ec>
100a4d044:     	ldr	x0, [sp, #0xa8]
100a4d048:     	ldr	x8, [x0, #0x8]
100a4d04c:     	ldr	x8, [x8, #0x30]
100a4d050:     	blr	x8
100a4d054:     	ldr	x8, [x19]
100a4d058:     	subs	x8, x8, #0x1
100a4d05c:     	str	x8, [x19]
100a4d060:     	b.ne	0x100a4d030 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2e2c>
100a4d064:     	ldr	x8, [x19, #0x8]
100a4d068:     	ldr	x8, [x8, #0x30]
100a4d06c:     	mov	x0, x19
100a4d070:     	blr	x8
100a4d074:     	cmp	w21, #0x1
100a4d078:     	b.ne	0x100a4d038 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2e34>
100a4d07c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a4d080:     	ldr	x2, [x8, #0xb30]
100a4d084:     	mov	x0, x23
100a4d088:     	mov	x1, x20
100a4d08c:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a4d090:     	ldr	x3, [x3, #0x3a0]
100a4d094:     	bl	0x100a46100 <_SET_SUBSCRIPT>
100a4d098:     	tbz	w0, #0x0, 0x100a4d30c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3108>
100a4d09c:     	mov	x0, x23
100a4d0a0:     	bl	0x100a40320 <_CONSIDER_THREADING>
100a4d0a4:     	tbnz	w0, #0x0, 0x100a4cbc0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x29bc>
100a4d0a8:     	ldr	q0, [x23, #0x60]
100a4d0ac:     	stur	q0, [x29, #-0xa0]
100a4d0b0:     	ldr	x8, [x23, #0x70]
100a4d0b4:     	stur	x8, [x29, #-0x90]
100a4d0b8:     	stp	xzr, xzr, [x23, #0x68]
100a4d0bc:     	str	xzr, [x23, #0x60]
100a4d0c0:     	mov	w21, #0xb3              ; =179
100a4d0c4:     	b	0x100a4d228 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3024>
100a4d0c8:     	mov	x8, x23
100a4d0cc:     	ldr	x9, [x8, #0x60]!
100a4d0d0:     	stur	x9, [x29, #-0xa0]
100a4d0d4:     	mov	x22, x21
100a4d0d8:     	ldp	x9, x10, [x23, #0x68]
100a4d0dc:     	stp	xzr, xzr, [x8, #0x8]
100a4d0e0:     	str	xzr, [x8]
100a4d0e4:     	stur	x10, [x29, #-0x70]
100a4d0e8:     	stp	x9, xzr, [x29, #-0x98]
100a4d0ec:     	ldur	q0, [x29, #-0xa0]
100a4d0f0:     	stur	q0, [x29, #-0x80]
100a4d0f4:     	stp	xzr, xzr, [x29, #-0xa0]
100a4d0f8:     	ldr	x8, [x28]
100a4d0fc:     	subs	x8, x8, #0x1
100a4d100:     	str	x8, [x28]
100a4d104:     	b.eq	0x100a4d1c8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2fc4>
100a4d108:     	ldr	x8, [x19]
100a4d10c:     	subs	x8, x8, #0x1
100a4d110:     	str	x8, [x19]
100a4d114:     	b.eq	0x100a4d1e8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2fe4>
100a4d118:     	cbz	x22, 0x100a4d1fc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2ff8>
100a4d11c:     	ldr	x8, [x22]
100a4d120:     	subs	x8, x8, #0x1
100a4d124:     	str	x8, [x22]
100a4d128:     	b.ne	0x100a4d13c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2f38>
100a4d12c:     	ldr	x8, [x22, #0x8]
100a4d130:     	ldr	x8, [x8, #0x30]
100a4d134:     	mov	x0, x22
100a4d138:     	blr	x8
100a4d13c:     	ldur	q0, [x29, #-0x80]
100a4d140:     	stur	q0, [x29, #-0xc0]
100a4d144:     	ldur	x8, [x29, #-0x70]
100a4d148:     	stur	x8, [x29, #-0xb0]
100a4d14c:     	stp	xzr, xzr, [x29, #-0x98]
100a4d150:     	stur	xzr, [x29, #-0xa0]
100a4d154:     	ldr	x8, [x22]
100a4d158:     	subs	x8, x8, #0x1
100a4d15c:     	str	x8, [x22]
100a4d160:     	b.ne	0x100a4d214 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3010>
100a4d164:     	ldr	x8, [x22, #0x8]
100a4d168:     	ldr	x8, [x8, #0x30]
100a4d16c:     	mov	x0, x22
100a4d170:     	blr	x8
100a4d174:     	b	0x100a4d214 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3010>
100a4d178:     	mov	x8, x23
100a4d17c:     	ldr	x9, [x8, #0x60]!
100a4d180:     	stur	x9, [x29, #-0xa0]
100a4d184:     	mov	w21, #0xb5              ; =181
100a4d188:     	str	x20, [sp, #0xb0]
100a4d18c:     	b	0x100a4d1a0 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2f9c>
100a4d190:     	mov	x8, x23
100a4d194:     	ldr	x9, [x8, #0x60]!
100a4d198:     	stur	x9, [x29, #-0xa0]
100a4d19c:     	mov	w21, #0xb4              ; =180
100a4d1a0:     	ldp	x9, x10, [x23, #0x68]
100a4d1a4:     	stp	xzr, xzr, [x8, #0x8]
100a4d1a8:     	str	xzr, [x8]
100a4d1ac:     	stur	x10, [x29, #-0xd0]
100a4d1b0:     	stp	x9, xzr, [x29, #-0x98]
100a4d1b4:     	ldur	q0, [x29, #-0xa0]
100a4d1b8:     	stur	q0, [x29, #-0xe0]
100a4d1bc:     	stp	xzr, xzr, [x29, #-0xa0]
100a4d1c0:     	ldr	x20, [sp, #0xb0]
100a4d1c4:     	b	0x100a4d244 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3040>
100a4d1c8:     	ldr	x8, [x28, #0x8]
100a4d1cc:     	ldr	x8, [x8, #0x30]
100a4d1d0:     	mov	x0, x28
100a4d1d4:     	blr	x8
100a4d1d8:     	ldr	x8, [x19]
100a4d1dc:     	subs	x8, x8, #0x1
100a4d1e0:     	str	x8, [x19]
100a4d1e4:     	b.ne	0x100a4d118 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2f14>
100a4d1e8:     	ldr	x8, [x19, #0x8]
100a4d1ec:     	ldr	x8, [x8, #0x30]
100a4d1f0:     	mov	x0, x19
100a4d1f4:     	blr	x8
100a4d1f8:     	cbnz	x22, 0x100a4d11c <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2f18>
100a4d1fc:     	ldur	q0, [x29, #-0x80]
100a4d200:     	stur	q0, [x29, #-0xc0]
100a4d204:     	ldur	x8, [x29, #-0x70]
100a4d208:     	stur	x8, [x29, #-0xb0]
100a4d20c:     	stp	xzr, xzr, [x29, #-0x98]
100a4d210:     	stur	xzr, [x29, #-0xa0]
100a4d214:     	ldur	q0, [x29, #-0xc0]
100a4d218:     	stur	q0, [x29, #-0xa0]
100a4d21c:     	ldur	x8, [x29, #-0xb0]
100a4d220:     	stur	x8, [x29, #-0x90]
100a4d224:     	mov	w21, #0xb5              ; =181
100a4d228:     	ldur	q0, [x29, #-0xa0]
100a4d22c:     	stur	q0, [x29, #-0xe0]
100a4d230:     	ldur	x8, [x29, #-0x90]
100a4d234:     	stur	x8, [x29, #-0xd0]
100a4d238:     	stp	xzr, xzr, [x29, #-0x98]
100a4d23c:     	stur	xzr, [x29, #-0xa0]
100a4d240:     	cbz	x26, 0x100a4d264 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3060>
100a4d244:     	ldr	x8, [x26]
100a4d248:     	subs	x8, x8, #0x1
100a4d24c:     	str	x8, [x26]
100a4d250:     	b.ne	0x100a4d264 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3060>
100a4d254:     	mov	x0, x26
100a4d258:     	ldr	x8, [x26, #0x8]
100a4d25c:     	ldr	x8, [x8, #0x30]
100a4d260:     	blr	x8
100a4d264:     	ldr	x8, [x25]
100a4d268:     	subs	x8, x8, #0x1
100a4d26c:     	str	x8, [x25]
100a4d270:     	b.ne	0x100a4d284 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3080>
100a4d274:     	ldr	x8, [x25, #0x8]
100a4d278:     	ldr	x8, [x8, #0x30]
100a4d27c:     	mov	x0, x25
100a4d280:     	blr	x8
100a4d284:     	ldur	q0, [x29, #-0xe0]
100a4d288:     	stur	q0, [x29, #-0xa0]
100a4d28c:     	ldur	x8, [x29, #-0xd0]
100a4d290:     	stur	x8, [x29, #-0x90]
100a4d294:     	ldp	x12, x9, [sp, #0xd0]
100a4d298:     	ldp	x10, x25, [sp, #0x98]
100a4d29c:     	ldr	x11, [sp, #0x90]
100a4d2a0:     	mov	x13, x27
100a4d2a4:     	ldp	x14, x15, [sp, #0xb8]
100a4d2a8:     	ldp	x17, x16, [sp, #0xe0]
100a4d2ac:     	mov	x0, x20
100a4d2b0:     	mov	x1, x21
100a4d2b4:     	b	0x100a4a460 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x25c>
100a4d2b8:     	ldr	q0, [x23, #0x60]
100a4d2bc:     	stur	q0, [x29, #-0xa0]
100a4d2c0:     	ldr	x8, [x23, #0x70]
100a4d2c4:     	stur	x8, [x29, #-0x90]
100a4d2c8:     	stp	xzr, xzr, [x23, #0x68]
100a4d2cc:     	str	xzr, [x23, #0x60]
100a4d2d0:     	stur	x8, [x29, #-0xb0]
100a4d2d4:     	ldur	q0, [x29, #-0xa0]
100a4d2d8:     	stur	q0, [x29, #-0xc0]
100a4d2dc:     	b	0x100a4d214 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3010>
100a4d2e0:     	mov	x8, x23
100a4d2e4:     	ldr	x9, [x8, #0x60]!
100a4d2e8:     	stur	x9, [x29, #-0xa0]
100a4d2ec:     	b	0x100a4d0d8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2ed4>
100a4d2f0:     	ldr	q0, [x23, #0x60]
100a4d2f4:     	stur	q0, [x29, #-0xa0]
100a4d2f8:     	ldr	x8, [x23, #0x70]
100a4d2fc:     	stur	x8, [x29, #-0x90]
100a4d300:     	stp	xzr, xzr, [x23, #0x68]
100a4d304:     	str	xzr, [x23, #0x60]
100a4d308:     	b	0x100a4d224 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3020>
100a4d30c:     	ldr	q0, [x23, #0x60]
100a4d310:     	stur	q0, [x29, #-0xa0]
100a4d314:     	ldr	x8, [x23, #0x70]
100a4d318:     	stur	x8, [x29, #-0x90]
100a4d31c:     	stp	xzr, xzr, [x23, #0x68]
100a4d320:     	str	xzr, [x23, #0x60]
100a4d324:     	mov	w21, #0xb6              ; =182
100a4d328:     	b	0x100a4d228 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3024>
100a4d32c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100a4d330:     	add	x0, x0, #0x9c7
100a4d334:     	mov	x1, x25
100a4d338:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100a4d33c:     	mov	x0, x23
100a4d340:     	bl	0x100a400bc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a4d344:     	tbz	w0, #0x0, 0x100a4d398 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3194>
100a4d348:     	ldr	x8, [sp, #0xa8]
100a4d34c:     	cbz	x8, 0x100a4d374 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3170>
100a4d350:     	ldr	x9, [sp, #0xa8]
100a4d354:     	ldr	x8, [x9]
100a4d358:     	subs	x8, x8, #0x1
100a4d35c:     	str	x8, [x9]
100a4d360:     	b.ne	0x100a4d374 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3170>
100a4d364:     	ldr	x0, [sp, #0xa8]
100a4d368:     	ldr	x8, [x0, #0x8]
100a4d36c:     	ldr	x8, [x8, #0x30]
100a4d370:     	blr	x8
100a4d374:     	ldr	x8, [x25]
100a4d378:     	subs	x8, x8, #0x1
100a4d37c:     	str	x8, [x25]
100a4d380:     	b.ne	0x100a4c694 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2490>
100a4d384:     	ldr	x8, [x25, #0x8]
100a4d388:     	ldr	x8, [x8, #0x30]
100a4d38c:     	mov	x0, x25
100a4d390:     	blr	x8
100a4d394:     	b	0x100a4c694 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x2490>
100a4d398:     	ldr	q0, [x23, #0x60]
100a4d39c:     	stur	q0, [x29, #-0xa0]
100a4d3a0:     	ldr	x8, [x23, #0x70]
100a4d3a4:     	stur	x8, [x29, #-0x90]
100a4d3a8:     	stp	xzr, xzr, [x23, #0x68]
100a4d3ac:     	str	xzr, [x23, #0x60]
100a4d3b0:     	mov	w21, #0xb3              ; =179
100a4d3b4:     	ldp	x26, x20, [sp, #0xa8]
100a4d3b8:     	b	0x100a4d228 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog+0x3024>

00000001024b0a58 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag.cold.1>:
1024b0a58:     	stp	x24, x23, [sp, #-0x40]!
1024b0a5c:     	stp	x22, x21, [sp, #0x10]
1024b0a60:     	stp	x20, x19, [sp, #0x20]
1024b0a64:     	stp	x29, x30, [sp, #0x30]
1024b0a68:     	add	x29, sp, #0x30
1024b0a6c:     	mov	x22, x3
1024b0a70:     	mov	x19, x2
1024b0a74:     	mov	x20, x1
1024b0a78:     	mov	x21, x0
1024b0a7c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024b0a80:     	add	x8, x8, #0x390
1024b0a84:     	ldr	x0, [x8]
1024b0a88:     	adrp	x23, 0x10260f000 <__MergedGlobals.122+0x600>
1024b0a8c:     	ldr	x1, [x23, #0x710]
1024b0a90:     	bl	0x100a3aac0 <_GET_STRING_DICT_VALUE>
1024b0a94:     	str	x0, [x22]
1024b0a98:     	cbz	x0, 0x1024b0ab4 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag.cold.1+0x5c>
1024b0a9c:     	mov	w0, #0x1                ; =1
1024b0aa0:     	ldp	x29, x30, [sp, #0x30]
1024b0aa4:     	ldp	x20, x19, [sp, #0x20]
1024b0aa8:     	ldp	x22, x21, [sp, #0x10]
1024b0aac:     	ldp	x24, x23, [sp], #0x40
1024b0ab0:     	ret
1024b0ab4:     	ldr	x2, [x23, #0x710]
1024b0ab8:     	mov	x0, x21
1024b0abc:     	mov	x1, x20
1024b0ac0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1024b0ac4:     	ldr	x8, [x19]
1024b0ac8:     	subs	x8, x8, #0x1
1024b0acc:     	str	x8, [x19]
1024b0ad0:     	b.ne	0x1024b0ad8 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag.cold.1+0x80>
1024b0ad4:     	bl	0x100a4dd94 <_OUTLINED_FUNCTION_3>
1024b0ad8:     	mov	w0, #0x0                ; =0
1024b0adc:     	b	0x1024b0aa0 <_impl_backend$services$custom_provider_video_contracts$$$function__4_handle_endtag.cold.1+0x48>

00000001024b0b10 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts.cold.1>:
1024b0b10:     	sub	sp, sp, #0x50
1024b0b14:     	stp	x24, x23, [sp, #0x10]
1024b0b18:     	stp	x22, x21, [sp, #0x20]
1024b0b1c:     	stp	x20, x19, [sp, #0x30]
1024b0b20:     	stp	x29, x30, [sp, #0x40]
1024b0b24:     	add	x29, sp, #0x40
1024b0b28:     	bl	0x100a4de30 <_OUTLINED_FUNCTION_10>
1024b0b2c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024b0b30:     	add	x8, x8, #0x390
1024b0b34:     	ldr	x22, [x8]
1024b0b38:     	adrp	x24, 0x10260f000 <__MergedGlobals.122+0x600>
1024b0b3c:     	ldr	x23, [x24, #0x7d8]
1024b0b40:     	ldr	x2, [x23, #0x18]
1024b0b44:     	cmn	x2, #0x1
1024b0b48:     	b.ne	0x1024b0b60 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts.cold.1+0x50>
1024b0b4c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b0b50:     	ldr	x8, [x8, #0x2c0]
1024b0b54:     	ldr	x8, [x8, #0x78]
1024b0b58:     	bl	0x100a4de58 <_OUTLINED_FUNCTION_12>
1024b0b5c:     	mov	x2, x0
1024b0b60:     	ldr	x8, [x22, #0x20]
1024b0b64:     	ldrb	w8, [x8, #0xa]
1024b0b68:     	cbz	w8, 0x1024b0ba4 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts.cold.1+0x94>
1024b0b6c:     	bl	0x100a4dd74 <_OUTLINED_FUNCTION_1>
1024b0b70:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024b0b74:     	ldr	x8, [sp, #0x8]
1024b0b78:     	cbz	x8, 0x1024b0b90 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts.cold.1+0x80>
1024b0b7c:     	ldr	x8, [x8]
1024b0b80:     	str	x8, [x21]
1024b0b84:     	cbz	x8, 0x1024b0b90 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts.cold.1+0x80>
1024b0b88:     	mov	w0, #0x0                ; =0
1024b0b8c:     	b	0x1024b0b9c <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts.cold.1+0x8c>
1024b0b90:     	ldr	x2, [x24, #0x7d8]
1024b0b94:     	bl	0x100a4dda4 <_OUTLINED_FUNCTION_4>
1024b0b98:     	mov	w0, #0x1                ; =1
1024b0b9c:     	ldp	x29, x30, [sp, #0x40]
1024b0ba0:     	b	0x100a4dd60 <_OUTLINED_FUNCTION_0>
1024b0ba4:     	bl	0x100a4dd74 <_OUTLINED_FUNCTION_1>
1024b0ba8:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024b0bac:     	b	0x1024b0b74 <_impl_backend$services$custom_provider_video_contracts$$$function__6_document_contracts.cold.1+0x64>

00000001024b0bb0 <_impl_backend$services$custom_provider_video_contracts$$$function__7_load_video_catalog.cold.1>:
1024b0bb0:     	stp	x29, x30, [sp, #-0x10]!
1024b0bb4:     	mov	x29, sp
1024b0bb8:     	mov	w0, #0x0                ; =0
1024b0bbc:     	bl	0x102592964 <dyld_stub_binder+0x102592964>
1024b0bc0:     	mov	w0, #0x1                ; =1
1024b0bc4:     	bl	0x102592f4c <dyld_stub_binder+0x102592f4c>

00000001024b0bc8 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles.cold.1>:
1024b0bc8:     	sub	sp, sp, #0x50
1024b0bcc:     	stp	x24, x23, [sp, #0x10]
1024b0bd0:     	stp	x22, x21, [sp, #0x20]
1024b0bd4:     	stp	x20, x19, [sp, #0x30]
1024b0bd8:     	stp	x29, x30, [sp, #0x40]
1024b0bdc:     	add	x29, sp, #0x40
1024b0be0:     	bl	0x100a4de30 <_OUTLINED_FUNCTION_10>
1024b0be4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024b0be8:     	add	x8, x8, #0x390
1024b0bec:     	ldr	x22, [x8]
1024b0bf0:     	adrp	x24, 0x10260f000 <__MergedGlobals.122+0x600>
1024b0bf4:     	ldr	x23, [x24, #0x8b0]
1024b0bf8:     	ldr	x2, [x23, #0x18]
1024b0bfc:     	cmn	x2, #0x1
1024b0c00:     	b.ne	0x1024b0c18 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles.cold.1+0x50>
1024b0c04:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b0c08:     	ldr	x8, [x8, #0x2c0]
1024b0c0c:     	ldr	x8, [x8, #0x78]
1024b0c10:     	bl	0x100a4de58 <_OUTLINED_FUNCTION_12>
1024b0c14:     	mov	x2, x0
1024b0c18:     	ldr	x8, [x22, #0x20]
1024b0c1c:     	ldrb	w8, [x8, #0xa]
1024b0c20:     	cbz	w8, 0x1024b0c5c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles.cold.1+0x94>
1024b0c24:     	bl	0x100a4dd74 <_OUTLINED_FUNCTION_1>
1024b0c28:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024b0c2c:     	ldr	x8, [sp, #0x8]
1024b0c30:     	cbz	x8, 0x1024b0c48 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles.cold.1+0x80>
1024b0c34:     	ldr	x8, [x8]
1024b0c38:     	str	x8, [x21]
1024b0c3c:     	cbz	x8, 0x1024b0c48 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles.cold.1+0x80>
1024b0c40:     	mov	w0, #0x0                ; =0
1024b0c44:     	b	0x1024b0c54 <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles.cold.1+0x8c>
1024b0c48:     	ldr	x2, [x24, #0x8b0]
1024b0c4c:     	bl	0x100a4dda4 <_OUTLINED_FUNCTION_4>
1024b0c50:     	mov	w0, #0x1                ; =1
1024b0c54:     	ldp	x29, x30, [sp, #0x40]
1024b0c58:     	b	0x100a4dd60 <_OUTLINED_FUNCTION_0>
1024b0c5c:     	bl	0x100a4dd74 <_OUTLINED_FUNCTION_1>
1024b0c60:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024b0c64:     	b	0x1024b0c2c <_impl_backend$services$custom_provider_video_contracts$$$function__8_video_profiles.cold.1+0x64>

00000001024b0c68 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog.cold.1>:
1024b0c68:     	sub	sp, sp, #0x50
1024b0c6c:     	stp	x24, x23, [sp, #0x10]
1024b0c70:     	stp	x22, x21, [sp, #0x20]
1024b0c74:     	stp	x20, x19, [sp, #0x30]
1024b0c78:     	stp	x29, x30, [sp, #0x40]
1024b0c7c:     	add	x29, sp, #0x40
1024b0c80:     	bl	0x100a4de30 <_OUTLINED_FUNCTION_10>
1024b0c84:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024b0c88:     	add	x8, x8, #0x390
1024b0c8c:     	ldr	x22, [x8]
1024b0c90:     	adrp	x24, 0x10260f000 <__MergedGlobals.122+0x600>
1024b0c94:     	ldr	x23, [x24, #0xa88]
1024b0c98:     	ldr	x2, [x23, #0x18]
1024b0c9c:     	cmn	x2, #0x1
1024b0ca0:     	b.ne	0x1024b0cb8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog.cold.1+0x50>
1024b0ca4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b0ca8:     	ldr	x8, [x8, #0x2c0]
1024b0cac:     	ldr	x8, [x8, #0x78]
1024b0cb0:     	bl	0x100a4de58 <_OUTLINED_FUNCTION_12>
1024b0cb4:     	mov	x2, x0
1024b0cb8:     	ldr	x8, [x22, #0x20]
1024b0cbc:     	ldrb	w8, [x8, #0xa]
1024b0cc0:     	cbz	w8, 0x1024b0cfc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog.cold.1+0x94>
1024b0cc4:     	bl	0x100a4dd74 <_OUTLINED_FUNCTION_1>
1024b0cc8:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024b0ccc:     	ldr	x8, [sp, #0x8]
1024b0cd0:     	cbz	x8, 0x1024b0ce8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog.cold.1+0x80>
1024b0cd4:     	ldr	x8, [x8]
1024b0cd8:     	str	x8, [x21]
1024b0cdc:     	cbz	x8, 0x1024b0ce8 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog.cold.1+0x80>
1024b0ce0:     	mov	w0, #0x0                ; =0
1024b0ce4:     	b	0x1024b0cf4 <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog.cold.1+0x8c>
1024b0ce8:     	ldr	x2, [x24, #0xa88]
1024b0cec:     	bl	0x100a4dda4 <_OUTLINED_FUNCTION_4>
1024b0cf0:     	mov	w0, #0x1                ; =1
1024b0cf4:     	ldp	x29, x30, [sp, #0x40]
1024b0cf8:     	b	0x100a4dd60 <_OUTLINED_FUNCTION_0>
1024b0cfc:     	bl	0x100a4dd74 <_OUTLINED_FUNCTION_1>
1024b0d00:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024b0d04:     	b	0x1024b0ccc <_impl_backend$services$custom_provider_video_contracts$$$function__9_compile_video_catalog.cold.1+0x64>

