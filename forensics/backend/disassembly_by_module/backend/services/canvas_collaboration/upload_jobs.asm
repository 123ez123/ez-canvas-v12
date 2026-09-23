; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_collaboration.upload_jobs
; NOT original source code.

0000000100758724 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__>:
100758724:     	sub	sp, sp, #0xe0
100758728:     	stp	x28, x27, [sp, #0x80]
10075872c:     	stp	x26, x25, [sp, #0x90]
100758730:     	stp	x24, x23, [sp, #0xa0]
100758734:     	stp	x22, x21, [sp, #0xb0]
100758738:     	stp	x20, x19, [sp, #0xc0]
10075873c:     	stp	x29, x30, [sp, #0xd0]
100758740:     	add	x29, sp, #0xd0
100758744:     	mov	x22, x0
100758748:     	ldp	x23, x21, [x2]
10075874c:     	ldp	x20, x19, [x2, #0x10]
100758750:     	stp	xzr, xzr, [sp, #0x60]
100758754:     	str	xzr, [sp, #0x70]
100758758:     	mov	w1, #0x3                ; =3
10075875c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100758760:     	mov	x24, x0
100758764:     	ldr	x8, [x21]
100758768:     	add	x8, x8, #0x1
10075876c:     	str	x8, [x21]
100758770:     	str	x21, [x0, #0x18]
100758774:     	ldr	x8, [x20]
100758778:     	add	x8, x8, #0x1
10075877c:     	str	x8, [x20]
100758780:     	str	x20, [x0, #0x20]
100758784:     	ldr	x8, [x19]
100758788:     	add	x8, x8, #0x1
10075878c:     	str	x8, [x19]
100758790:     	str	x19, [x0, #0x28]
100758794:     	ldr	x8, [x0, #0x8]
100758798:     	ldr	x8, [x8, #0xd8]
10075879c:     	cbz	x8, 0x1007587cc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0xa8>
1007587a0:     	mov	x0, x24
1007587a4:     	blr	x8
1007587a8:     	mov	x25, x0
1007587ac:     	ldr	x8, [x24]
1007587b0:     	subs	x8, x8, #0x1
1007587b4:     	str	x8, [x24]
1007587b8:     	b.eq	0x100758888 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x164>
1007587bc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007587c0:     	ldr	x24, [x8, #0x960]
1007587c4:     	cbnz	x24, 0x1007588a4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x180>
1007587c8:     	b	0x1007588e0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x1bc>
1007587cc:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007587d0:     	ldr	x26, [x26, #0x288]
1007587d4:     	ldr	x8, [x26, #0xa8]
1007587d8:     	lsr	x9, x8, #10
1007587dc:     	and	x9, x9, #0x10
1007587e0:     	and	x8, x8, #0x10
1007587e4:     	add	x25, x9, x8
1007587e8:     	ldr	x8, [x26, #0x20]
1007587ec:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
1007587f0:     	add	x9, x9, #0x308
1007587f4:     	ldr	x9, [x9]
1007587f8:     	add	x1, x25, x8
1007587fc:     	mov	x0, #0x0                ; =0
100758800:     	blr	x9
100758804:     	add	x25, x0, x25
100758808:     	stp	xzr, xzr, [x0]
10075880c:     	mov	x0, x25
100758810:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
100758814:     	str	x26, [x25, #0x8]
100758818:     	ldrb	w8, [x26, #0xa9]
10075881c:     	tbz	w8, #0x1, 0x10075882c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x108>
100758820:     	ldr	x8, [x26]
100758824:     	add	x8, x8, #0x1
100758828:     	str	x8, [x26]
10075882c:     	mov	w8, #0x1                ; =1
100758830:     	str	x8, [x25]
100758834:     	str	xzr, [x25, #0x10]
100758838:     	ldr	x8, [x24]
10075883c:     	add	x8, x8, #0x1
100758840:     	str	x8, [x24]
100758844:     	str	x24, [x25, #0x18]
100758848:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075884c:     	ldr	x9, [x9, #0x358]
100758850:     	sub	x10, x25, #0x10
100758854:     	ldr	x9, [x9, #0x270]
100758858:     	ldr	x9, [x9, #0x10]
10075885c:     	ldr	x9, [x9, #0x2e8]
100758860:     	ldr	x11, [x9, #0x8]
100758864:     	str	x10, [x11]
100758868:     	ldur	x12, [x25, #-0x8]
10075886c:     	and	x12, x12, #0x3
100758870:     	orr	x11, x12, x11
100758874:     	stp	x9, x11, [x25, #-0x10]
100758878:     	str	x10, [x9, #0x8]
10075887c:     	subs	x8, x8, #0x1
100758880:     	str	x8, [x24]
100758884:     	b.ne	0x1007587bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x98>
100758888:     	ldr	x8, [x24, #0x8]
10075888c:     	ldr	x8, [x8, #0x30]
100758890:     	mov	x0, x24
100758894:     	blr	x8
100758898:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075889c:     	ldr	x24, [x8, #0x960]
1007588a0:     	cbz	x24, 0x1007588e0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x1bc>
1007588a4:     	ldr	x8, [x24]
1007588a8:     	cmp	x8, #0x2
1007588ac:     	b.lt	0x1007588bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x198>
1007588b0:     	sub	x8, x8, #0x1
1007588b4:     	str	x8, [x24]
1007588b8:     	b	0x1007588e0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x1bc>
1007588bc:     	ldr	x9, [x24, #0x10]
1007588c0:     	cbz	x9, 0x100758908 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x1e4>
1007588c4:     	subs	x8, x8, #0x1
1007588c8:     	str	x8, [x24]
1007588cc:     	b.ne	0x1007588e0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x1bc>
1007588d0:     	ldr	x8, [x24, #0x8]
1007588d4:     	ldr	x8, [x8, #0x30]
1007588d8:     	mov	x0, x24
1007588dc:     	blr	x8
1007588e0:     	adrp	x26, 0x102600000 <__MergedGlobals.136+0xa38>
1007588e4:     	add	x26, x26, #0x938
1007588e8:     	ldr	x1, [x26]
1007588ec:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007588f0:     	ldr	x2, [x8, #0xa20]
1007588f4:     	mov	x0, x22
1007588f8:     	mov	w3, #0x20               ; =32
1007588fc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100758900:     	mov	x24, x0
100758904:     	str	x0, [x26, #0x28]
100758908:     	ldr	x9, [x22, #0x38]
10075890c:     	add	x10, x24, #0x58
100758910:     	ldr	x8, [x9, #0x8]
100758914:     	str	x8, [x24, #0x88]
100758918:     	str	x10, [x9, #0x8]
10075891c:     	cbz	x8, 0x100758968 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x244>
100758920:     	ldrb	w9, [x8, #0x45]
100758924:     	cmp	w9, #0x1
100758928:     	b.eq	0x100758948 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x224>
10075892c:     	ldr	x9, [x8, #0x38]
100758930:     	ldr	x10, [x8, #0x20]
100758934:     	ldrsw	x11, [x10, #0xa8]
100758938:     	add	x10, x10, x11, lsl #1
10075893c:     	add	x10, x10, #0xb8
100758940:     	cmp	x9, x10
100758944:     	b.lo	0x100758968 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x244>
100758948:     	ldr	x9, [x24, #0x80]
10075894c:     	cbz	x9, 0x100758968 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x244>
100758950:     	ldr	x8, [x8, #0x28]
100758954:     	str	x8, [x9, #0x10]
100758958:     	cbz	x8, 0x100758968 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x244>
10075895c:     	ldr	x9, [x8]
100758960:     	add	x9, x9, #0x1
100758964:     	str	x9, [x8]
100758968:     	str	wzr, [x24, #0x40]
10075896c:     	ldr	x8, [x24]
100758970:     	add	x8, x8, #0x1
100758974:     	str	x8, [x24]
100758978:     	ldr	x8, [x25, #0x8]
10075897c:     	ldr	x8, [x8, #0xe0]
100758980:     	mov	x0, x25
100758984:     	blr	x8
100758988:     	mov	x28, x0
10075898c:     	cbz	x0, 0x100758e9c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x778>
100758990:     	ldr	x8, [x25, #0x8]
100758994:     	ldr	x8, [x8, #0xe0]
100758998:     	mov	x0, x25
10075899c:     	blr	x8
1007589a0:     	cbz	x0, 0x100758eb4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x790>
1007589a4:     	mov	x27, x0
1007589a8:     	ldr	x8, [x25, #0x8]
1007589ac:     	ldr	x8, [x8, #0xe0]
1007589b0:     	mov	x0, x25
1007589b4:     	blr	x8
1007589b8:     	cbz	x0, 0x100758ecc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x7a8>
1007589bc:     	mov	x26, x0
1007589c0:     	add	x1, sp, #0x60
1007589c4:     	mov	x0, x22
1007589c8:     	mov	x2, x25
1007589cc:     	mov	w3, #0x3                ; =3
1007589d0:     	bl	0x1007593c0 <_UNPACK_ITERATOR_CHECK>
1007589d4:     	tbz	w0, #0x0, 0x100758eec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x7c8>
1007589d8:     	ldr	x8, [x25]
1007589dc:     	subs	x8, x8, #0x1
1007589e0:     	str	x8, [x25]
1007589e4:     	b.ne	0x1007589f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x2d4>
1007589e8:     	ldr	x8, [x25, #0x8]
1007589ec:     	ldr	x8, [x8, #0x30]
1007589f0:     	mov	x0, x25
1007589f4:     	blr	x8
1007589f8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007589fc:     	ldr	x2, [x8, #0x9d0]
100758a00:     	mov	x0, x22
100758a04:     	mov	x1, x23
100758a08:     	mov	x3, x28
100758a0c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100758a10:     	tbz	w0, #0x0, 0x100758c7c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x558>
100758a14:     	ldr	x8, [x28]
100758a18:     	subs	x8, x8, #0x1
100758a1c:     	str	x8, [x28]
100758a20:     	b.ne	0x100758a34 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x310>
100758a24:     	ldr	x8, [x28, #0x8]
100758a28:     	ldr	x8, [x8, #0x30]
100758a2c:     	mov	x0, x28
100758a30:     	blr	x8
100758a34:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100758a38:     	ldr	x2, [x8, #0x9d8]
100758a3c:     	mov	x0, x22
100758a40:     	mov	x1, x23
100758a44:     	mov	x3, x27
100758a48:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100758a4c:     	cbz	w0, 0x100758cac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x588>
100758a50:     	ldr	x8, [x27]
100758a54:     	subs	x8, x8, #0x1
100758a58:     	str	x8, [x27]
100758a5c:     	b.ne	0x100758a70 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x34c>
100758a60:     	ldr	x8, [x27, #0x8]
100758a64:     	ldr	x8, [x8, #0x30]
100758a68:     	mov	x0, x27
100758a6c:     	blr	x8
100758a70:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100758a74:     	ldr	x2, [x8, #0x9e0]
100758a78:     	mov	x0, x22
100758a7c:     	mov	x1, x23
100758a80:     	mov	x3, x26
100758a84:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100758a88:     	tbz	w0, #0x0, 0x100758ca8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x584>
100758a8c:     	ldr	x8, [x26]
100758a90:     	subs	x8, x8, #0x1
100758a94:     	str	x8, [x26]
100758a98:     	b.ne	0x100758aac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x388>
100758a9c:     	ldr	x8, [x26, #0x8]
100758aa0:     	ldr	x8, [x8, #0x30]
100758aa4:     	mov	x0, x26
100758aa8:     	blr	x8
100758aac:     	bl	0x100759554 <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$threading>
100758ab0:     	cbz	x0, 0x100759244 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0xb20>
100758ab4:     	mov	x1, x0
100758ab8:     	mov	w8, #0xd                ; =13
100758abc:     	str	w8, [x24, #0x28]
100758ac0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100758ac4:     	ldr	x2, [x8, #0x9f0]
100758ac8:     	mov	x0, x22
100758acc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100758ad0:     	mov	x25, x0
100758ad4:     	cbz	x0, 0x100758cd8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x5b4>
100758ad8:     	mov	x0, x22
100758adc:     	mov	w1, #0x2                ; =2
100758ae0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100758ae4:     	mov	x26, x0
100758ae8:     	str	x25, [x0, #0x18]
100758aec:     	mov	x0, x22
100758af0:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100758af4:     	str	x0, [x26, #0x20]
100758af8:     	mov	x0, x26
100758afc:     	bl	0x100759260 <_MAKE_ITERATOR_INFALLIBLE>
100758b00:     	mov	x27, x0
100758b04:     	ldr	x8, [x26]
100758b08:     	subs	x8, x8, #0x1
100758b0c:     	str	x8, [x26]
100758b10:     	b.ne	0x100758b24 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x400>
100758b14:     	ldr	x8, [x26, #0x8]
100758b18:     	ldr	x8, [x8, #0x30]
100758b1c:     	mov	x0, x26
100758b20:     	blr	x8
100758b24:     	add	x1, sp, #0x60
100758b28:     	mov	x0, x22
100758b2c:     	mov	x2, x27
100758b30:     	mov	w3, #0x0                ; =0
100758b34:     	mov	w4, #0x2                ; =2
100758b38:     	bl	0x100759344 <_UNPACK_NEXT>
100758b3c:     	mov	x26, x0
100758b40:     	cbz	x0, 0x100758d0c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x5e8>
100758b44:     	add	x1, sp, #0x60
100758b48:     	mov	x0, x22
100758b4c:     	mov	x2, x27
100758b50:     	mov	w3, #0x1                ; =1
100758b54:     	mov	w4, #0x2                ; =2
100758b58:     	bl	0x100759344 <_UNPACK_NEXT>
100758b5c:     	mov	x25, x0
100758b60:     	cbz	x0, 0x100758d10 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x5ec>
100758b64:     	add	x1, sp, #0x60
100758b68:     	mov	x0, x22
100758b6c:     	mov	x2, x27
100758b70:     	mov	w3, #0x2                ; =2
100758b74:     	bl	0x1007593c0 <_UNPACK_ITERATOR_CHECK>
100758b78:     	tbz	w0, #0x0, 0x100758d10 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x5ec>
100758b7c:     	ldr	x8, [x27]
100758b80:     	subs	x8, x8, #0x1
100758b84:     	str	x8, [x27]
100758b88:     	b.ne	0x100758b9c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x478>
100758b8c:     	ldr	x8, [x27, #0x8]
100758b90:     	ldr	x8, [x8, #0x30]
100758b94:     	mov	x0, x27
100758b98:     	blr	x8
100758b9c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100758ba0:     	ldr	x2, [x8, #0x9f8]
100758ba4:     	mov	x0, x22
100758ba8:     	mov	x1, x23
100758bac:     	mov	x3, x26
100758bb0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100758bb4:     	tbz	w0, #0x0, 0x100758de4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x6c0>
100758bb8:     	ldr	x8, [x26]
100758bbc:     	subs	x8, x8, #0x1
100758bc0:     	str	x8, [x26]
100758bc4:     	b.ne	0x100758bd8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x4b4>
100758bc8:     	ldr	x8, [x26, #0x8]
100758bcc:     	ldr	x8, [x8, #0x30]
100758bd0:     	mov	x0, x26
100758bd4:     	blr	x8
100758bd8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100758bdc:     	ldr	x2, [x8, #0xa00]
100758be0:     	mov	x0, x22
100758be4:     	mov	x1, x23
100758be8:     	mov	x3, x25
100758bec:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100758bf0:     	tbz	w0, #0x0, 0x100758cd8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x5b4>
100758bf4:     	ldr	x0, [x22, #0x38]
100758bf8:     	bl	0x10075868c <_popFrameStack>
100758bfc:     	ldr	x8, [x25]
100758c00:     	subs	x8, x8, #0x1
100758c04:     	str	x8, [x25]
100758c08:     	b.ne	0x100758c1c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x4f8>
100758c0c:     	ldr	x8, [x25, #0x8]
100758c10:     	ldr	x8, [x8, #0x30]
100758c14:     	mov	x0, x25
100758c18:     	blr	x8
100758c1c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100758c20:     	ldr	x8, [x8, #0x388]
100758c24:     	ldr	x9, [x8]
100758c28:     	add	x9, x9, #0x1
100758c2c:     	str	x9, [x8]
100758c30:     	ldr	x8, [x23]
100758c34:     	subs	x8, x8, #0x1
100758c38:     	str	x8, [x23]
100758c3c:     	b.eq	0x100758e20 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x6fc>
100758c40:     	ldr	x8, [x21]
100758c44:     	subs	x8, x8, #0x1
100758c48:     	str	x8, [x21]
100758c4c:     	b.eq	0x100758e40 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x71c>
100758c50:     	ldr	x8, [x20]
100758c54:     	subs	x8, x8, #0x1
100758c58:     	str	x8, [x20]
100758c5c:     	b.eq	0x100758e60 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x73c>
100758c60:     	ldr	x8, [x19]
100758c64:     	subs	x8, x8, #0x1
100758c68:     	str	x8, [x19]
100758c6c:     	b.eq	0x100758e80 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x75c>
100758c70:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100758c74:     	ldr	x0, [x0, #0x388]
100758c78:     	b	0x100759170 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0xa4c>
100758c7c:     	ldr	q0, [x22, #0x60]
100758c80:     	str	q0, [sp, #0x60]
100758c84:     	ldr	x8, [x22, #0x70]
100758c88:     	stp	xzr, xzr, [x22, #0x68]
100758c8c:     	str	xzr, [x22, #0x60]
100758c90:     	str	x8, [sp, #0x30]
100758c94:     	ldr	q0, [sp, #0x60]
100758c98:     	str	q0, [sp, #0x20]
100758c9c:     	stp	xzr, xzr, [sp, #0x68]
100758ca0:     	str	xzr, [sp, #0x60]
100758ca4:     	b	0x100758f40 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x81c>
100758ca8:     	mov	x27, #0x0               ; =0
100758cac:     	ldr	q0, [x22, #0x60]
100758cb0:     	str	q0, [sp, #0x60]
100758cb4:     	ldr	x8, [x22, #0x70]
100758cb8:     	stp	xzr, xzr, [x22, #0x68]
100758cbc:     	str	xzr, [x22, #0x60]
100758cc0:     	str	x8, [sp, #0x30]
100758cc4:     	ldr	q0, [sp, #0x60]
100758cc8:     	str	q0, [sp, #0x20]
100758ccc:     	stp	xzr, xzr, [sp, #0x68]
100758cd0:     	str	xzr, [sp, #0x60]
100758cd4:     	b	0x100758f60 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x83c>
100758cd8:     	ldr	q0, [x22, #0x60]
100758cdc:     	str	q0, [sp, #0x60]
100758ce0:     	ldr	x8, [x22, #0x70]
100758ce4:     	str	x8, [sp, #0x70]
100758ce8:     	stp	xzr, xzr, [x22, #0x68]
100758cec:     	str	xzr, [x22, #0x60]
100758cf0:     	ldr	q0, [sp, #0x60]
100758cf4:     	str	q0, [sp, #0x20]
100758cf8:     	ldr	x8, [sp, #0x70]
100758cfc:     	str	x8, [sp, #0x30]
100758d00:     	stp	xzr, xzr, [sp, #0x68]
100758d04:     	str	xzr, [sp, #0x60]
100758d08:     	b	0x100758d84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x660>
100758d0c:     	mov	x25, #0x0               ; =0
100758d10:     	ldr	q0, [sp, #0x60]
100758d14:     	str	q0, [sp, #0x40]
100758d18:     	ldr	x8, [sp, #0x70]
100758d1c:     	str	x8, [sp, #0x50]
100758d20:     	stp	xzr, xzr, [sp, #0x68]
100758d24:     	str	xzr, [sp, #0x60]
100758d28:     	ldr	x8, [x27]
100758d2c:     	subs	x8, x8, #0x1
100758d30:     	str	x8, [x27]
100758d34:     	b.ne	0x100758d48 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x624>
100758d38:     	ldr	x8, [x27, #0x8]
100758d3c:     	ldr	x8, [x8, #0x30]
100758d40:     	mov	x0, x27
100758d44:     	blr	x8
100758d48:     	ldr	q0, [sp, #0x40]
100758d4c:     	str	q0, [sp, #0x20]
100758d50:     	ldr	x8, [sp, #0x50]
100758d54:     	str	x8, [sp, #0x30]
100758d58:     	stp	xzr, xzr, [sp, #0x68]
100758d5c:     	str	xzr, [sp, #0x60]
100758d60:     	cbz	x26, 0x100758d84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x660>
100758d64:     	ldr	x8, [x26]
100758d68:     	subs	x8, x8, #0x1
100758d6c:     	str	x8, [x26]
100758d70:     	b.ne	0x100758d84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x660>
100758d74:     	ldr	x8, [x26, #0x8]
100758d78:     	ldr	x8, [x8, #0x30]
100758d7c:     	mov	x0, x26
100758d80:     	blr	x8
100758d84:     	cbz	x25, 0x100758ddc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x6b8>
100758d88:     	ldr	x8, [x25]
100758d8c:     	subs	x8, x8, #0x1
100758d90:     	str	x8, [x25]
100758d94:     	adrp	x26, 0x102600000 <__MergedGlobals.136+0xa38>
100758d98:     	b.ne	0x100758dac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x688>
100758d9c:     	ldr	x8, [x25, #0x8]
100758da0:     	ldr	x8, [x8, #0x30]
100758da4:     	mov	x0, x25
100758da8:     	blr	x8
100758dac:     	mov	w1, #0xd                ; =13
100758db0:     	add	x8, sp, #0x20
100758db4:     	ldr	q0, [x8]
100758db8:     	str	q0, [sp, #0x60]
100758dbc:     	ldr	x25, [x8, #0x10]
100758dc0:     	str	x25, [sp, #0x70]
100758dc4:     	cbnz	x25, 0x100758fc8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x8a4>
100758dc8:     	mov	x0, x24
100758dcc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100758dd0:     	ldr	x8, [sp, #0x70]
100758dd4:     	cbnz	x8, 0x100758ff4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x8d0>
100758dd8:     	b	0x10075901c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x8f8>
100758ddc:     	mov	w1, #0xd                ; =13
100758de0:     	b	0x100758fac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x888>
100758de4:     	ldr	q0, [x22, #0x60]
100758de8:     	str	q0, [sp, #0x60]
100758dec:     	ldr	x8, [x22, #0x70]
100758df0:     	stp	xzr, xzr, [x22, #0x68]
100758df4:     	str	xzr, [x22, #0x60]
100758df8:     	str	x8, [sp, #0x30]
100758dfc:     	ldr	q0, [sp, #0x60]
100758e00:     	str	q0, [sp, #0x20]
100758e04:     	stp	xzr, xzr, [sp, #0x68]
100758e08:     	str	xzr, [sp, #0x60]
100758e0c:     	ldr	x8, [x26]
100758e10:     	subs	x8, x8, #0x1
100758e14:     	str	x8, [x26]
100758e18:     	b.ne	0x100758d84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x660>
100758e1c:     	b	0x100758d74 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x650>
100758e20:     	ldr	x8, [x23, #0x8]
100758e24:     	ldr	x8, [x8, #0x30]
100758e28:     	mov	x0, x23
100758e2c:     	blr	x8
100758e30:     	ldr	x8, [x21]
100758e34:     	subs	x8, x8, #0x1
100758e38:     	str	x8, [x21]
100758e3c:     	b.ne	0x100758c50 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x52c>
100758e40:     	ldr	x8, [x21, #0x8]
100758e44:     	ldr	x8, [x8, #0x30]
100758e48:     	mov	x0, x21
100758e4c:     	blr	x8
100758e50:     	ldr	x8, [x20]
100758e54:     	subs	x8, x8, #0x1
100758e58:     	str	x8, [x20]
100758e5c:     	b.ne	0x100758c60 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x53c>
100758e60:     	ldr	x8, [x20, #0x8]
100758e64:     	ldr	x8, [x8, #0x30]
100758e68:     	mov	x0, x20
100758e6c:     	blr	x8
100758e70:     	ldr	x8, [x19]
100758e74:     	subs	x8, x8, #0x1
100758e78:     	str	x8, [x19]
100758e7c:     	b.ne	0x100758c70 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x54c>
100758e80:     	ldr	x8, [x19, #0x8]
100758e84:     	ldr	x8, [x8, #0x30]
100758e88:     	mov	x0, x19
100758e8c:     	blr	x8
100758e90:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100758e94:     	ldr	x0, [x0, #0x388]
100758e98:     	b	0x100759170 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0xa4c>
100758e9c:     	add	x1, sp, #0x60
100758ea0:     	add	x2, sp, #0x20
100758ea4:     	add	x3, sp, #0x40
100758ea8:     	mov	x0, x22
100758eac:     	bl	0x10249acc0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__.cold.3>
100758eb0:     	b	0x100758ee4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x7c0>
100758eb4:     	add	x1, sp, #0x60
100758eb8:     	add	x2, sp, #0x20
100758ebc:     	add	x3, sp, #0x40
100758ec0:     	mov	x0, x22
100758ec4:     	bl	0x10249ac50 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__.cold.2>
100758ec8:     	b	0x100758ee4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x7c0>
100758ecc:     	add	x1, sp, #0x60
100758ed0:     	add	x3, sp, #0x20
100758ed4:     	add	x4, sp, #0x40
100758ed8:     	mov	x0, x22
100758edc:     	mov	x2, x27
100758ee0:     	bl	0x10249abd4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__.cold.1>
100758ee4:     	ldr	x26, [sp, #0x20]
100758ee8:     	ldr	x27, [sp, #0x40]
100758eec:     	ldr	q0, [sp, #0x60]
100758ef0:     	str	q0, [sp, #0x40]
100758ef4:     	ldr	x8, [sp, #0x70]
100758ef8:     	str	x8, [sp, #0x50]
100758efc:     	stp	xzr, xzr, [sp, #0x68]
100758f00:     	str	xzr, [sp, #0x60]
100758f04:     	ldr	x8, [x25]
100758f08:     	subs	x8, x8, #0x1
100758f0c:     	str	x8, [x25]
100758f10:     	b.ne	0x100758f24 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x800>
100758f14:     	ldr	x8, [x25, #0x8]
100758f18:     	ldr	x8, [x8, #0x30]
100758f1c:     	mov	x0, x25
100758f20:     	blr	x8
100758f24:     	ldr	q0, [sp, #0x40]
100758f28:     	str	q0, [sp, #0x20]
100758f2c:     	ldr	x8, [sp, #0x50]
100758f30:     	str	x8, [sp, #0x30]
100758f34:     	stp	xzr, xzr, [sp, #0x68]
100758f38:     	str	xzr, [sp, #0x60]
100758f3c:     	cbz	x28, 0x100758f60 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x83c>
100758f40:     	ldr	x8, [x28]
100758f44:     	subs	x8, x8, #0x1
100758f48:     	str	x8, [x28]
100758f4c:     	b.ne	0x100758f60 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x83c>
100758f50:     	ldr	x8, [x28, #0x8]
100758f54:     	ldr	x8, [x8, #0x30]
100758f58:     	mov	x0, x28
100758f5c:     	blr	x8
100758f60:     	cbz	x27, 0x100758f84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x860>
100758f64:     	ldr	x8, [x27]
100758f68:     	subs	x8, x8, #0x1
100758f6c:     	str	x8, [x27]
100758f70:     	b.ne	0x100758f84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x860>
100758f74:     	ldr	x8, [x27, #0x8]
100758f78:     	ldr	x8, [x8, #0x30]
100758f7c:     	mov	x0, x27
100758f80:     	blr	x8
100758f84:     	cbz	x26, 0x100758fa8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x884>
100758f88:     	ldr	x8, [x26]
100758f8c:     	subs	x8, x8, #0x1
100758f90:     	str	x8, [x26]
100758f94:     	b.ne	0x100758fa8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x884>
100758f98:     	ldr	x8, [x26, #0x8]
100758f9c:     	ldr	x8, [x8, #0x30]
100758fa0:     	mov	x0, x26
100758fa4:     	blr	x8
100758fa8:     	mov	w1, #0xc                ; =12
100758fac:     	add	x8, sp, #0x20
100758fb0:     	adrp	x26, 0x102600000 <__MergedGlobals.136+0xa38>
100758fb4:     	ldr	q0, [x8]
100758fb8:     	str	q0, [sp, #0x60]
100758fbc:     	ldr	x25, [x8, #0x10]
100758fc0:     	str	x25, [sp, #0x70]
100758fc4:     	cbz	x25, 0x100758dc8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x6a4>
100758fc8:     	ldr	x8, [x25, #0x18]
100758fcc:     	cmp	x8, x24
100758fd0:     	b.eq	0x100759020 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x8fc>
100758fd4:     	mov	x0, x24
100758fd8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100758fdc:     	str	x25, [x0, #0x10]
100758fe0:     	ldr	x8, [x25]
100758fe4:     	add	x8, x8, #0x1
100758fe8:     	str	x8, [x25]
100758fec:     	ldr	x8, [sp, #0x70]
100758ff0:     	cbz	x8, 0x10075901c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x8f8>
100758ff4:     	ldr	x9, [x8]
100758ff8:     	subs	x9, x9, #0x1
100758ffc:     	str	x9, [x8]
100759000:     	b.ne	0x10075901c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x8f8>
100759004:     	ldr	x9, [x8, #0x8]
100759008:     	ldr	x9, [x9, #0x30]
10075900c:     	mov	x25, x0
100759010:     	mov	x0, x8
100759014:     	blr	x9
100759018:     	mov	x0, x25
10075901c:     	str	x0, [sp, #0x70]
100759020:     	stp	x20, x19, [sp, #0x10]
100759024:     	stp	x23, x21, [sp]
100759028:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10075902c:     	add	x1, x1, #0xc2b
100759030:     	mov	x0, x24
100759034:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100759038:     	ldr	x0, [x26, #0x960]
10075903c:     	cmp	x24, x0
100759040:     	b.ne	0x100759064 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x940>
100759044:     	ldr	x8, [x0]
100759048:     	subs	x8, x8, #0x1
10075904c:     	str	x8, [x0]
100759050:     	b.ne	0x100759060 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x93c>
100759054:     	ldr	x8, [x0, #0x8]
100759058:     	ldr	x8, [x8, #0x30]
10075905c:     	blr	x8
100759060:     	str	xzr, [x26, #0x960]
100759064:     	ldr	x8, [x22, #0x38]
100759068:     	ldr	x9, [x8, #0x8]
10075906c:     	ldp	x24, x9, [x9, #0x28]
100759070:     	str	x9, [x8, #0x8]
100759074:     	mov	w8, #-0x1               ; =-1
100759078:     	str	w8, [x24, #0x40]
10075907c:     	ldr	x0, [x24, #0x10]
100759080:     	cbz	x0, 0x100759098 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x974>
100759084:     	str	xzr, [x24, #0x10]
100759088:     	ldr	x8, [x0]
10075908c:     	subs	x8, x8, #0x1
100759090:     	str	x8, [x0]
100759094:     	b.eq	0x100759190 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0xa6c>
100759098:     	ldr	x8, [x24]
10075909c:     	subs	x8, x8, #0x1
1007590a0:     	str	x8, [x24]
1007590a4:     	b.eq	0x1007591ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0xa88>
1007590a8:     	str	xzr, [x24, #0x88]
1007590ac:     	ldr	x8, [x23]
1007590b0:     	subs	x8, x8, #0x1
1007590b4:     	str	x8, [x23]
1007590b8:     	b.eq	0x1007591d0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0xaac>
1007590bc:     	ldr	x8, [x21]
1007590c0:     	subs	x8, x8, #0x1
1007590c4:     	str	x8, [x21]
1007590c8:     	b.eq	0x1007591f0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0xacc>
1007590cc:     	ldr	x8, [x20]
1007590d0:     	subs	x8, x8, #0x1
1007590d4:     	str	x8, [x20]
1007590d8:     	b.eq	0x100759210 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0xaec>
1007590dc:     	ldr	x8, [x19]
1007590e0:     	subs	x8, x8, #0x1
1007590e4:     	str	x8, [x19]
1007590e8:     	b.eq	0x100759230 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0xb0c>
1007590ec:     	ldr	x8, [sp, #0x70]
1007590f0:     	ldp	x0, x20, [x22, #0x60]
1007590f4:     	ldr	x19, [x22, #0x70]
1007590f8:     	ldr	q0, [sp, #0x60]
1007590fc:     	str	q0, [x22, #0x60]
100759100:     	str	x8, [x22, #0x70]
100759104:     	cbz	x0, 0x100759124 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0xa00>
100759108:     	ldr	x8, [x0]
10075910c:     	subs	x8, x8, #0x1
100759110:     	str	x8, [x0]
100759114:     	b.ne	0x100759124 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0xa00>
100759118:     	ldr	x8, [x0, #0x8]
10075911c:     	ldr	x8, [x8, #0x30]
100759120:     	blr	x8
100759124:     	cbz	x20, 0x100759148 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0xa24>
100759128:     	ldr	x8, [x20]
10075912c:     	subs	x8, x8, #0x1
100759130:     	str	x8, [x20]
100759134:     	b.ne	0x100759148 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0xa24>
100759138:     	ldr	x8, [x20, #0x8]
10075913c:     	ldr	x8, [x8, #0x30]
100759140:     	mov	x0, x20
100759144:     	blr	x8
100759148:     	cbz	x19, 0x10075916c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0xa48>
10075914c:     	ldr	x8, [x19]
100759150:     	subs	x8, x8, #0x1
100759154:     	str	x8, [x19]
100759158:     	b.ne	0x10075916c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0xa48>
10075915c:     	ldr	x8, [x19, #0x8]
100759160:     	ldr	x8, [x8, #0x30]
100759164:     	mov	x0, x19
100759168:     	blr	x8
10075916c:     	mov	x0, #0x0                ; =0
100759170:     	ldp	x29, x30, [sp, #0xd0]
100759174:     	ldp	x20, x19, [sp, #0xc0]
100759178:     	ldp	x22, x21, [sp, #0xb0]
10075917c:     	ldp	x24, x23, [sp, #0xa0]
100759180:     	ldp	x26, x25, [sp, #0x90]
100759184:     	ldp	x28, x27, [sp, #0x80]
100759188:     	add	sp, sp, #0xe0
10075918c:     	ret
100759190:     	ldr	x8, [x0, #0x8]
100759194:     	ldr	x8, [x8, #0x30]
100759198:     	blr	x8
10075919c:     	ldr	x8, [x24]
1007591a0:     	subs	x8, x8, #0x1
1007591a4:     	str	x8, [x24]
1007591a8:     	b.ne	0x1007590a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x984>
1007591ac:     	ldr	x8, [x24, #0x8]
1007591b0:     	ldr	x8, [x8, #0x30]
1007591b4:     	mov	x0, x24
1007591b8:     	blr	x8
1007591bc:     	str	xzr, [x24, #0x88]
1007591c0:     	ldr	x8, [x23]
1007591c4:     	subs	x8, x8, #0x1
1007591c8:     	str	x8, [x23]
1007591cc:     	b.ne	0x1007590bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x998>
1007591d0:     	ldr	x8, [x23, #0x8]
1007591d4:     	ldr	x8, [x8, #0x30]
1007591d8:     	mov	x0, x23
1007591dc:     	blr	x8
1007591e0:     	ldr	x8, [x21]
1007591e4:     	subs	x8, x8, #0x1
1007591e8:     	str	x8, [x21]
1007591ec:     	b.ne	0x1007590cc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x9a8>
1007591f0:     	ldr	x8, [x21, #0x8]
1007591f4:     	ldr	x8, [x8, #0x30]
1007591f8:     	mov	x0, x21
1007591fc:     	blr	x8
100759200:     	ldr	x8, [x20]
100759204:     	subs	x8, x8, #0x1
100759208:     	str	x8, [x20]
10075920c:     	b.ne	0x1007590dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x9b8>
100759210:     	ldr	x8, [x20, #0x8]
100759214:     	ldr	x8, [x8, #0x30]
100759218:     	mov	x0, x20
10075921c:     	blr	x8
100759220:     	ldr	x8, [x19]
100759224:     	subs	x8, x8, #0x1
100759228:     	str	x8, [x19]
10075922c:     	b.ne	0x1007590ec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x9c8>
100759230:     	ldr	x8, [x19, #0x8]
100759234:     	ldr	x8, [x8, #0x30]
100759238:     	mov	x0, x19
10075923c:     	blr	x8
100759240:     	b	0x1007590ec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x9c8>
100759244:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100759248:     	ldr	x2, [x8, #0x9e8]
10075924c:     	add	x1, sp, #0x60
100759250:     	mov	x0, x22
100759254:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100759258:     	mov	x25, #0x0               ; =0
10075925c:     	b	0x100758cf0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__1___init__+0x5cc>

000000010075975c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start>:
10075975c:     	stp	x28, x27, [sp, #-0x60]!
100759760:     	stp	x26, x25, [sp, #0x10]
100759764:     	stp	x24, x23, [sp, #0x20]
100759768:     	stp	x22, x21, [sp, #0x30]
10075976c:     	stp	x20, x19, [sp, #0x40]
100759770:     	stp	x29, x30, [sp, #0x50]
100759774:     	add	x29, sp, #0x50
100759778:     	sub	sp, sp, #0x200
10075977c:     	mov	x19, x2
100759780:     	mov	x21, x0
100759784:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100759788:     	ldr	x8, [x8, #0x10]
10075978c:     	ldr	x8, [x8]
100759790:     	stur	x8, [x29, #-0x68]
100759794:     	ldp	x20, x0, [x2]
100759798:     	bl	0x102408a88 <_Nuitka_Cell_New1>
10075979c:     	mov	x24, x0
1007597a0:     	ldr	x19, [x19, #0x10]
1007597a4:     	stp	xzr, xzr, [x29, #-0xb0]
1007597a8:     	stur	xzr, [x29, #-0xa0]
1007597ac:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007597b0:     	ldr	x23, [x8, #0x970]
1007597b4:     	cbz	x23, 0x1007597f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x98>
1007597b8:     	ldr	x8, [x23]
1007597bc:     	cmp	x8, #0x2
1007597c0:     	b.lt	0x1007597d0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x74>
1007597c4:     	sub	x8, x8, #0x1
1007597c8:     	str	x8, [x23]
1007597cc:     	b	0x1007597f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x98>
1007597d0:     	ldr	x9, [x23, #0x10]
1007597d4:     	cbz	x9, 0x10075981c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xc0>
1007597d8:     	subs	x8, x8, #0x1
1007597dc:     	str	x8, [x23]
1007597e0:     	b.ne	0x1007597f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x98>
1007597e4:     	ldr	x8, [x23, #0x8]
1007597e8:     	ldr	x8, [x8, #0x30]
1007597ec:     	mov	x0, x23
1007597f0:     	blr	x8
1007597f4:     	adrp	x22, 0x102600000 <__MergedGlobals.136+0xa38>
1007597f8:     	add	x22, x22, #0x950
1007597fc:     	ldr	x1, [x22]
100759800:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100759804:     	ldr	x2, [x8, #0xa20]
100759808:     	mov	x0, x21
10075980c:     	mov	w3, #0x50               ; =80
100759810:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100759814:     	mov	x23, x0
100759818:     	str	x0, [x22, #0x20]
10075981c:     	ldr	x9, [x21, #0x38]
100759820:     	add	x10, x23, #0x58
100759824:     	ldr	x8, [x9, #0x8]
100759828:     	str	x8, [x23, #0x88]
10075982c:     	str	x10, [x9, #0x8]
100759830:     	cbz	x8, 0x10075987c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x120>
100759834:     	ldrb	w9, [x8, #0x45]
100759838:     	cmp	w9, #0x1
10075983c:     	b.eq	0x10075985c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x100>
100759840:     	ldr	x9, [x8, #0x38]
100759844:     	ldr	x10, [x8, #0x20]
100759848:     	ldrsw	x11, [x10, #0xa8]
10075984c:     	add	x10, x10, x11, lsl #1
100759850:     	add	x10, x10, #0xb8
100759854:     	cmp	x9, x10
100759858:     	b.lo	0x10075987c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x120>
10075985c:     	ldr	x9, [x23, #0x80]
100759860:     	cbz	x9, 0x10075987c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x120>
100759864:     	ldr	x8, [x8, #0x28]
100759868:     	str	x8, [x9, #0x10]
10075986c:     	cbz	x8, 0x10075987c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x120>
100759870:     	ldr	x9, [x8]
100759874:     	add	x9, x9, #0x1
100759878:     	str	x9, [x8]
10075987c:     	str	x24, [sp, #0xa0]
100759880:     	str	wzr, [x23, #0x40]
100759884:     	ldr	x8, [x23]
100759888:     	add	x8, x8, #0x1
10075988c:     	str	x8, [x23]
100759890:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100759894:     	ldr	x2, [x8, #0x9d0]
100759898:     	mov	x0, x21
10075989c:     	mov	x1, x20
1007598a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007598a4:     	mov	x22, x0
1007598a8:     	str	x21, [sp, #0xb8]
1007598ac:     	str	x19, [sp, #0xa8]
1007598b0:     	cbz	x0, 0x10075990c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1b0>
1007598b4:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007598b8:     	add	x26, x26, #0xf78
1007598bc:     	ldr	x2, [x26, #0x160]
1007598c0:     	mov	x0, x21
1007598c4:     	mov	x1, x19
1007598c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007598cc:     	cbz	x0, 0x100759a2c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2d0>
1007598d0:     	mov	x25, x0
1007598d4:     	mov	w8, #0x10               ; =16
1007598d8:     	str	w8, [x23, #0x28]
1007598dc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007598e0:     	ldr	x2, [x8, #0xa08]
1007598e4:     	mov	x0, x21
1007598e8:     	mov	x1, x25
1007598ec:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
1007598f0:     	mov	x24, x0
1007598f4:     	ldr	x8, [x25]
1007598f8:     	subs	x8, x8, #0x1
1007598fc:     	str	x8, [x25]
100759900:     	b.eq	0x100759940 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1e4>
100759904:     	cbnz	x24, 0x100759954 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1f8>
100759908:     	b	0x100759a2c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2d0>
10075990c:     	str	xzr, [sp, #0xb0]
100759910:     	mov	x12, #0x0               ; =0
100759914:     	mov	x28, #0x0               ; =0
100759918:     	mov	x11, #0x0               ; =0
10075991c:     	mov	x10, #0x0               ; =0
100759920:     	mov	x9, #0x0                ; =0
100759924:     	ldr	q0, [x21, #0x60]
100759928:     	stur	q0, [x29, #-0xb0]
10075992c:     	ldr	x8, [x21, #0x70]
100759930:     	stur	x8, [x29, #-0xa0]
100759934:     	stp	xzr, xzr, [x21, #0x68]
100759938:     	str	xzr, [x21, #0x60]
10075993c:     	b	0x100759a80 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x324>
100759940:     	ldr	x8, [x25, #0x8]
100759944:     	ldr	x8, [x8, #0x30]
100759948:     	mov	x0, x25
10075994c:     	blr	x8
100759950:     	cbz	x24, 0x100759a2c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2d0>
100759954:     	mov	x0, x24
100759958:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10075995c:     	mov	x25, x0
100759960:     	ldr	x8, [x24]
100759964:     	subs	x8, x8, #0x1
100759968:     	str	x8, [x24]
10075996c:     	b.eq	0x100759a18 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2bc>
100759970:     	cbz	x25, 0x100759a2c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2d0>
100759974:     	mov	w8, #0x10               ; =16
100759978:     	str	w8, [x23, #0x28]
10075997c:     	mov	x0, x21
100759980:     	mov	x1, x22
100759984:     	mov	x2, x25
100759988:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10075998c:     	mov	x24, x0
100759990:     	ldr	x8, [x22]
100759994:     	subs	x8, x8, #0x1
100759998:     	str	x8, [x22]
10075999c:     	b.eq	0x100759eac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x750>
1007599a0:     	ldr	x8, [x25]
1007599a4:     	subs	x8, x8, #0x1
1007599a8:     	str	x8, [x25]
1007599ac:     	b.eq	0x100759ecc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x770>
1007599b0:     	cbz	x24, 0x100759ee0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x784>
1007599b4:     	bl	0x10075c77c <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$require>
1007599b8:     	mov	x22, x0
1007599bc:     	str	x24, [sp, #0xb0]
1007599c0:     	cbz	x0, 0x10075a9ec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1290>
1007599c4:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007599c8:     	ldr	x28, [x28, #0x3a0]
1007599cc:     	cmp	x24, x28
1007599d0:     	b.eq	0x100759f2c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x7d0>
1007599d4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007599d8:     	ldr	x8, [x8, #0x380]
1007599dc:     	cmp	x24, x8
1007599e0:     	b.eq	0x100759f48 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x7ec>
1007599e4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007599e8:     	ldr	x8, [x8, #0x388]
1007599ec:     	cmp	x24, x8
1007599f0:     	b.eq	0x100759f48 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x7ec>
1007599f4:     	ldr	x8, [x24, #0x8]
1007599f8:     	ldr	x9, [x8, #0x60]
1007599fc:     	cbz	x9, 0x100759ef0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x794>
100759a00:     	ldr	x9, [x9, #0x48]
100759a04:     	cbz	x9, 0x100759ef0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x794>
100759a08:     	mov	x0, x24
100759a0c:     	blr	x9
100759a10:     	sxtw	x0, w0
100759a14:     	b	0x100759f24 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x7c8>
100759a18:     	ldr	x8, [x24, #0x8]
100759a1c:     	ldr	x8, [x8, #0x30]
100759a20:     	mov	x0, x24
100759a24:     	blr	x8
100759a28:     	cbnz	x25, 0x100759974 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x218>
100759a2c:     	ldr	q0, [x21, #0x60]
100759a30:     	stur	q0, [x29, #-0xb0]
100759a34:     	ldr	x8, [x21, #0x70]
100759a38:     	stur	x8, [x29, #-0xa0]
100759a3c:     	stp	xzr, xzr, [x21, #0x68]
100759a40:     	str	xzr, [x21, #0x60]
100759a44:     	ldr	x8, [x22]
100759a48:     	subs	x8, x8, #0x1
100759a4c:     	str	x8, [x22]
100759a50:     	b.ne	0x100759a64 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x308>
100759a54:     	ldr	x8, [x22, #0x8]
100759a58:     	ldr	x8, [x8, #0x30]
100759a5c:     	mov	x0, x22
100759a60:     	blr	x8
100759a64:     	str	xzr, [sp, #0xb0]
100759a68:     	mov	x12, #0x0               ; =0
100759a6c:     	mov	x22, #0x0               ; =0
100759a70:     	mov	x28, #0x0               ; =0
100759a74:     	mov	x11, #0x0               ; =0
100759a78:     	mov	x10, #0x0               ; =0
100759a7c:     	mov	x9, #0x0                ; =0
100759a80:     	mov	w25, #0x10              ; =16
100759a84:     	mov	x24, x20
100759a88:     	ldur	x27, [x29, #-0xa0]
100759a8c:     	cbz	x27, 0x100759adc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x380>
100759a90:     	ldr	x8, [x27, #0x18]
100759a94:     	cmp	x8, x23
100759a98:     	b.eq	0x100759b4c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x3f0>
100759a9c:     	mov	x0, x23
100759aa0:     	mov	x26, x12
100759aa4:     	mov	x21, x22
100759aa8:     	mov	x19, x28
100759aac:     	mov	x22, x11
100759ab0:     	mov	x28, x10
100759ab4:     	mov	x20, x9
100759ab8:     	mov	x1, x25
100759abc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100759ac0:     	str	x27, [x0, #0x10]
100759ac4:     	ldr	x8, [x27]
100759ac8:     	add	x8, x8, #0x1
100759acc:     	str	x8, [x27]
100759ad0:     	ldur	x8, [x29, #-0xa0]
100759ad4:     	cbnz	x8, 0x100759b08 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x3ac>
100759ad8:     	b	0x100759b30 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x3d4>
100759adc:     	mov	x0, x23
100759ae0:     	mov	x26, x12
100759ae4:     	mov	x21, x22
100759ae8:     	mov	x19, x28
100759aec:     	mov	x22, x11
100759af0:     	mov	x28, x10
100759af4:     	mov	x20, x9
100759af8:     	mov	x1, x25
100759afc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100759b00:     	ldur	x8, [x29, #-0xa0]
100759b04:     	cbz	x8, 0x100759b30 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x3d4>
100759b08:     	ldr	x9, [x8]
100759b0c:     	subs	x9, x9, #0x1
100759b10:     	str	x9, [x8]
100759b14:     	b.ne	0x100759b30 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x3d4>
100759b18:     	ldr	x9, [x8, #0x8]
100759b1c:     	ldr	x9, [x9, #0x30]
100759b20:     	mov	x25, x0
100759b24:     	mov	x0, x8
100759b28:     	blr	x9
100759b2c:     	mov	x0, x25
100759b30:     	stur	x0, [x29, #-0xa0]
100759b34:     	mov	x9, x20
100759b38:     	mov	x10, x28
100759b3c:     	mov	x11, x22
100759b40:     	mov	x28, x19
100759b44:     	mov	x22, x21
100759b48:     	mov	x12, x26
100759b4c:     	str	x12, [sp, #0x98]
100759b50:     	stp	x22, x12, [sp, #0x40]
100759b54:     	mov	x21, x22
100759b58:     	mov	x19, x28
100759b5c:     	stp	x11, x28, [sp, #0x30]
100759b60:     	mov	x22, x11
100759b64:     	mov	x28, x10
100759b68:     	stp	x9, x10, [sp, #0x20]
100759b6c:     	mov	x20, x9
100759b70:     	ldp	x8, x10, [sp, #0xa8]
100759b74:     	stp	x8, x10, [sp, #0x10]
100759b78:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
100759b7c:     	add	x1, x1, #0x36c
100759b80:     	ldr	x25, [sp, #0xa0]
100759b84:     	stp	x24, x25, [sp]
100759b88:     	mov	x0, x23
100759b8c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100759b90:     	adrp	x27, 0x102600000 <__MergedGlobals.136+0xa38>
100759b94:     	ldr	x0, [x27, #0x970]
100759b98:     	cmp	x23, x0
100759b9c:     	b.ne	0x100759bc0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x464>
100759ba0:     	ldr	x8, [x0]
100759ba4:     	subs	x8, x8, #0x1
100759ba8:     	str	x8, [x0]
100759bac:     	b.ne	0x100759bbc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x460>
100759bb0:     	ldr	x8, [x0, #0x8]
100759bb4:     	ldr	x8, [x8, #0x30]
100759bb8:     	blr	x8
100759bbc:     	str	xzr, [x27, #0x970]
100759bc0:     	ldr	x8, [sp, #0xb8]
100759bc4:     	ldr	x8, [x8, #0x38]
100759bc8:     	ldr	x9, [x8, #0x8]
100759bcc:     	ldp	x23, x9, [x9, #0x28]
100759bd0:     	str	x9, [x8, #0x8]
100759bd4:     	mov	w8, #-0x1               ; =-1
100759bd8:     	str	w8, [x23, #0x40]
100759bdc:     	ldr	x0, [x23, #0x10]
100759be0:     	cbz	x0, 0x100759bf8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x49c>
100759be4:     	str	xzr, [x23, #0x10]
100759be8:     	ldr	x8, [x0]
100759bec:     	subs	x8, x8, #0x1
100759bf0:     	str	x8, [x0]
100759bf4:     	b.eq	0x100759e88 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x72c>
100759bf8:     	ldr	x8, [x23]
100759bfc:     	subs	x8, x8, #0x1
100759c00:     	str	x8, [x23]
100759c04:     	ldr	x27, [sp, #0xb0]
100759c08:     	b.ne	0x100759c1c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x4c0>
100759c0c:     	ldr	x8, [x23, #0x8]
100759c10:     	ldr	x8, [x8, #0x30]
100759c14:     	mov	x0, x23
100759c18:     	blr	x8
100759c1c:     	str	xzr, [x23, #0x88]
100759c20:     	ldur	q0, [x29, #-0xb0]
100759c24:     	str	q0, [sp, #0xc0]
100759c28:     	ldur	x8, [x29, #-0xa0]
100759c2c:     	str	x8, [sp, #0xd0]
100759c30:     	stp	xzr, xzr, [x29, #-0xb0]
100759c34:     	stur	xzr, [x29, #-0xa0]
100759c38:     	ldr	x8, [x25]
100759c3c:     	subs	x8, x8, #0x1
100759c40:     	str	x8, [x25]
100759c44:     	b.ne	0x100759c58 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x4fc>
100759c48:     	ldr	x8, [x25, #0x8]
100759c4c:     	ldr	x8, [x8, #0x30]
100759c50:     	mov	x0, x25
100759c54:     	blr	x8
100759c58:     	cbz	x27, 0x100759c7c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x520>
100759c5c:     	ldr	x8, [x27]
100759c60:     	subs	x8, x8, #0x1
100759c64:     	str	x8, [x27]
100759c68:     	b.ne	0x100759c7c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x520>
100759c6c:     	ldr	x8, [x27, #0x8]
100759c70:     	ldr	x8, [x8, #0x30]
100759c74:     	mov	x0, x27
100759c78:     	blr	x8
100759c7c:     	cbz	x20, 0x100759ca0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x544>
100759c80:     	ldr	x8, [x20]
100759c84:     	subs	x8, x8, #0x1
100759c88:     	str	x8, [x20]
100759c8c:     	b.ne	0x100759ca0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x544>
100759c90:     	ldr	x8, [x20, #0x8]
100759c94:     	ldr	x8, [x8, #0x30]
100759c98:     	mov	x0, x20
100759c9c:     	blr	x8
100759ca0:     	cbz	x28, 0x100759cc4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x568>
100759ca4:     	ldr	x8, [x28]
100759ca8:     	subs	x8, x8, #0x1
100759cac:     	str	x8, [x28]
100759cb0:     	b.ne	0x100759cc4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x568>
100759cb4:     	ldr	x8, [x28, #0x8]
100759cb8:     	ldr	x8, [x8, #0x30]
100759cbc:     	mov	x0, x28
100759cc0:     	blr	x8
100759cc4:     	cbz	x22, 0x100759ce8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x58c>
100759cc8:     	ldr	x8, [x22]
100759ccc:     	subs	x8, x8, #0x1
100759cd0:     	str	x8, [x22]
100759cd4:     	b.ne	0x100759ce8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x58c>
100759cd8:     	ldr	x8, [x22, #0x8]
100759cdc:     	ldr	x8, [x8, #0x30]
100759ce0:     	mov	x0, x22
100759ce4:     	blr	x8
100759ce8:     	mov	x22, x21
100759cec:     	cbz	x19, 0x100759d10 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x5b4>
100759cf0:     	ldr	x8, [x19]
100759cf4:     	subs	x8, x8, #0x1
100759cf8:     	str	x8, [x19]
100759cfc:     	b.ne	0x100759d10 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x5b4>
100759d00:     	ldr	x8, [x19, #0x8]
100759d04:     	ldr	x8, [x8, #0x30]
100759d08:     	mov	x0, x19
100759d0c:     	blr	x8
100759d10:     	ldr	x19, [sp, #0xa8]
100759d14:     	ldr	x21, [sp, #0xb8]
100759d18:     	cbz	x22, 0x100759d3c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x5e0>
100759d1c:     	ldr	x8, [x22]
100759d20:     	subs	x8, x8, #0x1
100759d24:     	str	x8, [x22]
100759d28:     	b.ne	0x100759d3c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x5e0>
100759d2c:     	ldr	x8, [x22, #0x8]
100759d30:     	ldr	x8, [x8, #0x30]
100759d34:     	mov	x0, x22
100759d38:     	blr	x8
100759d3c:     	ldr	x0, [sp, #0x98]
100759d40:     	cbz	x0, 0x100759d60 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x604>
100759d44:     	ldr	x8, [x0]
100759d48:     	subs	x8, x8, #0x1
100759d4c:     	str	x8, [x0]
100759d50:     	b.ne	0x100759d60 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x604>
100759d54:     	ldr	x8, [x0, #0x8]
100759d58:     	ldr	x8, [x8, #0x30]
100759d5c:     	blr	x8
100759d60:     	ldr	q0, [sp, #0xc0]
100759d64:     	stur	q0, [x29, #-0xb0]
100759d68:     	ldr	x8, [sp, #0xd0]
100759d6c:     	stur	x8, [x29, #-0xa0]
100759d70:     	ldr	x8, [x24]
100759d74:     	subs	x8, x8, #0x1
100759d78:     	str	x8, [x24]
100759d7c:     	b.eq	0x100759e54 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x6f8>
100759d80:     	ldr	x8, [x19]
100759d84:     	subs	x8, x8, #0x1
100759d88:     	str	x8, [x19]
100759d8c:     	b.eq	0x100759e74 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x718>
100759d90:     	ldur	x8, [x29, #-0xa0]
100759d94:     	ldp	x0, x20, [x21, #0x60]
100759d98:     	ldr	x19, [x21, #0x70]
100759d9c:     	ldur	q0, [x29, #-0xb0]
100759da0:     	str	q0, [x21, #0x60]
100759da4:     	str	x8, [x21, #0x70]
100759da8:     	cbz	x0, 0x100759dc8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x66c>
100759dac:     	ldr	x8, [x0]
100759db0:     	subs	x8, x8, #0x1
100759db4:     	str	x8, [x0]
100759db8:     	b.ne	0x100759dc8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x66c>
100759dbc:     	ldr	x8, [x0, #0x8]
100759dc0:     	ldr	x8, [x8, #0x30]
100759dc4:     	blr	x8
100759dc8:     	cbz	x20, 0x100759dec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x690>
100759dcc:     	ldr	x8, [x20]
100759dd0:     	subs	x8, x8, #0x1
100759dd4:     	str	x8, [x20]
100759dd8:     	b.ne	0x100759dec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x690>
100759ddc:     	ldr	x8, [x20, #0x8]
100759de0:     	ldr	x8, [x8, #0x30]
100759de4:     	mov	x0, x20
100759de8:     	blr	x8
100759dec:     	mov	x0, #0x0                ; =0
100759df0:     	cbz	x19, 0x100759e1c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x6c0>
100759df4:     	ldr	x8, [x19]
100759df8:     	subs	x8, x8, #0x1
100759dfc:     	str	x8, [x19]
100759e00:     	b.ne	0x100759e1c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x6c0>
100759e04:     	ldr	x8, [x19, #0x8]
100759e08:     	ldr	x8, [x8, #0x30]
100759e0c:     	mov	x20, x0
100759e10:     	mov	x0, x19
100759e14:     	blr	x8
100759e18:     	mov	x0, x20
100759e1c:     	ldur	x8, [x29, #-0x68]
100759e20:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100759e24:     	ldr	x9, [x9, #0x10]
100759e28:     	ldr	x9, [x9]
100759e2c:     	cmp	x9, x8
100759e30:     	b.ne	0x10075b4a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1d4c>
100759e34:     	add	sp, sp, #0x200
100759e38:     	ldp	x29, x30, [sp, #0x50]
100759e3c:     	ldp	x20, x19, [sp, #0x40]
100759e40:     	ldp	x22, x21, [sp, #0x30]
100759e44:     	ldp	x24, x23, [sp, #0x20]
100759e48:     	ldp	x26, x25, [sp, #0x10]
100759e4c:     	ldp	x28, x27, [sp], #0x60
100759e50:     	ret
100759e54:     	ldr	x8, [x24, #0x8]
100759e58:     	ldr	x8, [x8, #0x30]
100759e5c:     	mov	x0, x24
100759e60:     	blr	x8
100759e64:     	ldr	x8, [x19]
100759e68:     	subs	x8, x8, #0x1
100759e6c:     	str	x8, [x19]
100759e70:     	b.ne	0x100759d90 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x634>
100759e74:     	ldr	x8, [x19, #0x8]
100759e78:     	ldr	x8, [x8, #0x30]
100759e7c:     	mov	x0, x19
100759e80:     	blr	x8
100759e84:     	b	0x100759d90 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x634>
100759e88:     	ldr	x8, [x0, #0x8]
100759e8c:     	ldr	x8, [x8, #0x30]
100759e90:     	blr	x8
100759e94:     	ldr	x8, [x23]
100759e98:     	subs	x8, x8, #0x1
100759e9c:     	str	x8, [x23]
100759ea0:     	ldr	x27, [sp, #0xb0]
100759ea4:     	b.ne	0x100759c1c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x4c0>
100759ea8:     	b	0x100759c0c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x4b0>
100759eac:     	ldr	x8, [x22, #0x8]
100759eb0:     	ldr	x8, [x8, #0x30]
100759eb4:     	mov	x0, x22
100759eb8:     	blr	x8
100759ebc:     	ldr	x8, [x25]
100759ec0:     	subs	x8, x8, #0x1
100759ec4:     	str	x8, [x25]
100759ec8:     	b.ne	0x1007599b0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x254>
100759ecc:     	ldr	x8, [x25, #0x8]
100759ed0:     	ldr	x8, [x8, #0x30]
100759ed4:     	mov	x0, x25
100759ed8:     	blr	x8
100759edc:     	cbnz	x24, 0x1007599b4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x258>
100759ee0:     	str	xzr, [sp, #0xb0]
100759ee4:     	mov	x12, #0x0               ; =0
100759ee8:     	mov	x22, #0x0               ; =0
100759eec:     	b	0x100759914 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1b8>
100759ef0:     	ldr	x9, [x8, #0x70]
100759ef4:     	cbz	x9, 0x100759f0c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x7b0>
100759ef8:     	ldr	x9, [x9]
100759efc:     	cbz	x9, 0x100759f0c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x7b0>
100759f00:     	mov	x0, x24
100759f04:     	blr	x9
100759f08:     	b	0x100759f24 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x7c8>
100759f0c:     	ldr	x8, [x8, #0x68]
100759f10:     	cbz	x8, 0x100759f2c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x7d0>
100759f14:     	ldr	x8, [x8]
100759f18:     	cbz	x8, 0x100759f2c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x7d0>
100759f1c:     	mov	x0, x24
100759f20:     	blr	x8
100759f24:     	cmp	x0, #0x0
100759f28:     	b.le	0x100759f44 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x7e8>
100759f2c:     	mov	x0, x21
100759f30:     	mov	x1, x24
100759f34:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100759f38:     	mov	x25, x0
100759f3c:     	cbnz	x0, 0x100759f58 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x7fc>
100759f40:     	b	0x10075a070 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x914>
100759f44:     	cbnz	x0, 0x10075a070 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x914>
100759f48:     	ldr	x8, [x24]
100759f4c:     	add	x8, x8, #0x1
100759f50:     	str	x8, [x24]
100759f54:     	mov	x25, x24
100759f58:     	sub	x11, x29, #0xb0
100759f5c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100759f60:     	add	x8, x8, #0xa18
100759f64:     	ldr	x9, [x8, #0x10]
100759f68:     	mov	w10, #0x11              ; =17
100759f6c:     	str	w10, [x23, #0x28]
100759f70:     	ldr	q0, [x8]
100759f74:     	stur	q0, [x11, #0x28]
100759f78:     	stur	x25, [x29, #-0x90]
100759f7c:     	stur	x9, [x29, #-0x78]
100759f80:     	sub	x2, x29, #0x90
100759f84:     	mov	x0, x21
100759f88:     	mov	x1, x22
100759f8c:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
100759f90:     	ldr	x8, [x25]
100759f94:     	subs	x8, x8, #0x1
100759f98:     	str	x8, [x25]
100759f9c:     	b.ne	0x100759fb8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x85c>
100759fa0:     	ldr	x8, [x25, #0x8]
100759fa4:     	ldr	x8, [x8, #0x30]
100759fa8:     	mov	x22, x0
100759fac:     	mov	x0, x25
100759fb0:     	blr	x8
100759fb4:     	mov	x0, x22
100759fb8:     	cbz	x0, 0x10075a070 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x914>
100759fbc:     	ldr	x8, [x0]
100759fc0:     	subs	x8, x8, #0x1
100759fc4:     	str	x8, [x0]
100759fc8:     	b.ne	0x100759fd8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x87c>
100759fcc:     	ldr	x8, [x0, #0x8]
100759fd0:     	ldr	x8, [x8, #0x30]
100759fd4:     	blr	x8
100759fd8:     	mov	x0, x21
100759fdc:     	mov	x1, x24
100759fe0:     	mov	x2, #0x0                ; =0
100759fe4:     	mov	x3, #0x0                ; =0
100759fe8:     	bl	0x102410218 <_OS_STAT>
100759fec:     	cbz	x0, 0x10075a0a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x94c>
100759ff0:     	mov	x27, x0
100759ff4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100759ff8:     	ldr	x2, [x8, #0xa30]
100759ffc:     	mov	x0, x21
10075a000:     	mov	x1, x27
10075a004:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075a008:     	mov	x22, x0
10075a00c:     	cbz	x0, 0x10075a0e0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x984>
10075a010:     	mov	x0, x21
10075a014:     	mov	w1, #0x2                ; =2
10075a018:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10075a01c:     	mov	x25, x0
10075a020:     	str	x22, [x0, #0x18]
10075a024:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075a028:     	ldr	x2, [x8, #0xa38]
10075a02c:     	mov	x0, x21
10075a030:     	str	x27, [sp, #0x90]
10075a034:     	mov	x1, x27
10075a038:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075a03c:     	cbz	x0, 0x10075a114 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x9b8>
10075a040:     	str	x25, [sp, #0x88]
10075a044:     	str	x0, [x25, #0x20]
10075a048:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075a04c:     	ldr	x22, [x8, #0xa40]
10075a050:     	ldr	x8, [x22, #0x8]
10075a054:     	ldr	x8, [x8, #0xd8]
10075a058:     	mov	x24, x26
10075a05c:     	cbz	x8, 0x10075a16c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xa10>
10075a060:     	mov	x0, x22
10075a064:     	blr	x8
10075a068:     	mov	x25, x0
10075a06c:     	b	0x10075a21c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xac0>
10075a070:     	mov	x12, #0x0               ; =0
10075a074:     	mov	x22, #0x0               ; =0
10075a078:     	mov	x28, #0x0               ; =0
10075a07c:     	mov	x11, #0x0               ; =0
10075a080:     	mov	x10, #0x0               ; =0
10075a084:     	mov	x9, #0x0                ; =0
10075a088:     	ldr	q0, [x21, #0x60]
10075a08c:     	stur	q0, [x29, #-0xb0]
10075a090:     	ldr	x8, [x21, #0x70]
10075a094:     	stur	x8, [x29, #-0xa0]
10075a098:     	stp	xzr, xzr, [x21, #0x68]
10075a09c:     	str	xzr, [x21, #0x60]
10075a0a0:     	mov	w25, #0x11              ; =17
10075a0a4:     	b	0x100759a84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x328>
10075a0a8:     	mov	x12, #0x0               ; =0
10075a0ac:     	mov	x22, #0x0               ; =0
10075a0b0:     	mov	x28, #0x0               ; =0
10075a0b4:     	mov	x11, #0x0               ; =0
10075a0b8:     	mov	x10, #0x0               ; =0
10075a0bc:     	mov	x9, #0x0                ; =0
10075a0c0:     	ldr	q0, [x21, #0x60]
10075a0c4:     	stur	q0, [x29, #-0xb0]
10075a0c8:     	ldr	x8, [x21, #0x70]
10075a0cc:     	stur	x8, [x29, #-0xa0]
10075a0d0:     	stp	xzr, xzr, [x21, #0x68]
10075a0d4:     	str	xzr, [x21, #0x60]
10075a0d8:     	mov	w25, #0x12              ; =18
10075a0dc:     	b	0x100759a84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x328>
10075a0e0:     	mov	x12, #0x0               ; =0
10075a0e4:     	mov	x28, #0x0               ; =0
10075a0e8:     	mov	x11, #0x0               ; =0
10075a0ec:     	mov	x10, #0x0               ; =0
10075a0f0:     	ldr	q0, [x21, #0x60]
10075a0f4:     	stur	q0, [x29, #-0xb0]
10075a0f8:     	ldr	x8, [x21, #0x70]
10075a0fc:     	stur	x8, [x29, #-0xa0]
10075a100:     	stp	xzr, xzr, [x21, #0x68]
10075a104:     	str	xzr, [x21, #0x60]
10075a108:     	mov	w25, #0x13              ; =19
10075a10c:     	mov	x9, x27
10075a110:     	b	0x100759a84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x328>
10075a114:     	ldr	q0, [x21, #0x60]
10075a118:     	stur	q0, [x29, #-0xb0]
10075a11c:     	ldr	x8, [x21, #0x70]
10075a120:     	stur	x8, [x29, #-0xa0]
10075a124:     	stp	xzr, xzr, [x21, #0x68]
10075a128:     	str	xzr, [x21, #0x60]
10075a12c:     	ldr	x8, [x25]
10075a130:     	subs	x8, x8, #0x1
10075a134:     	str	x8, [x25]
10075a138:     	b.ne	0x10075a14c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x9f0>
10075a13c:     	ldr	x8, [x25, #0x8]
10075a140:     	ldr	x8, [x8, #0x30]
10075a144:     	mov	x0, x25
10075a148:     	blr	x8
10075a14c:     	mov	x12, #0x0               ; =0
10075a150:     	mov	x22, #0x0               ; =0
10075a154:     	mov	x28, #0x0               ; =0
10075a158:     	mov	x11, #0x0               ; =0
10075a15c:     	mov	x10, #0x0               ; =0
10075a160:     	mov	w25, #0x13              ; =19
10075a164:     	ldr	x9, [sp, #0x90]
10075a168:     	b	0x100759a84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x328>
10075a16c:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075a170:     	ldr	x26, [x26, #0x288]
10075a174:     	ldr	x8, [x26, #0xa8]
10075a178:     	lsr	x9, x8, #10
10075a17c:     	and	x9, x9, #0x10
10075a180:     	and	x8, x8, #0x10
10075a184:     	add	x25, x9, x8
10075a188:     	ldr	x8, [x26, #0x20]
10075a18c:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
10075a190:     	add	x9, x9, #0x308
10075a194:     	ldr	x9, [x9]
10075a198:     	add	x1, x25, x8
10075a19c:     	mov	x0, #0x0                ; =0
10075a1a0:     	blr	x9
10075a1a4:     	add	x25, x0, x25
10075a1a8:     	stp	xzr, xzr, [x0]
10075a1ac:     	mov	x0, x25
10075a1b0:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
10075a1b4:     	str	x26, [x25, #0x8]
10075a1b8:     	ldrb	w8, [x26, #0xa9]
10075a1bc:     	tbz	w8, #0x1, 0x10075a1cc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xa70>
10075a1c0:     	ldr	x8, [x26]
10075a1c4:     	add	x8, x8, #0x1
10075a1c8:     	str	x8, [x26]
10075a1cc:     	mov	w8, #0x1                ; =1
10075a1d0:     	str	x8, [x25]
10075a1d4:     	str	xzr, [x25, #0x10]
10075a1d8:     	ldr	x8, [x22]
10075a1dc:     	add	x8, x8, #0x1
10075a1e0:     	str	x8, [x22]
10075a1e4:     	str	x22, [x25, #0x18]
10075a1e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075a1ec:     	ldr	x8, [x8, #0x358]
10075a1f0:     	sub	x9, x25, #0x10
10075a1f4:     	ldr	x8, [x8, #0x270]
10075a1f8:     	ldr	x8, [x8, #0x10]
10075a1fc:     	ldr	x8, [x8, #0x2e8]
10075a200:     	ldr	x10, [x8, #0x8]
10075a204:     	str	x9, [x10]
10075a208:     	ldur	x11, [x25, #-0x8]
10075a20c:     	and	x11, x11, #0x3
10075a210:     	orr	x10, x11, x10
10075a214:     	stp	x8, x10, [x25, #-0x10]
10075a218:     	str	x9, [x8, #0x8]
10075a21c:     	mov	x0, x21
10075a220:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10075a224:     	str	x0, [sp, #0x98]
10075a228:     	cbz	x19, 0x10075a398 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xc3c>
10075a22c:     	mov	x27, x28
10075a230:     	mov	x26, #0x0               ; =0
10075a234:     	b	0x10075a244 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xae8>
10075a238:     	ldr	x1, [x21, #0x90]
10075a23c:     	mov	x26, x22
10075a240:     	cbnz	x1, 0x10075aa18 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x12bc>
10075a244:     	ldr	x8, [x25, #0x8]
10075a248:     	ldr	x8, [x8, #0xe0]
10075a24c:     	mov	x0, x25
10075a250:     	blr	x8
10075a254:     	cbz	x0, 0x10075a498 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xd3c>
10075a258:     	mov	x22, x0
10075a25c:     	cbz	x26, 0x10075a2b0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xb54>
10075a260:     	ldr	x8, [x26]
10075a264:     	subs	x8, x8, #0x1
10075a268:     	str	x8, [x26]
10075a26c:     	b.ne	0x10075a280 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xb24>
10075a270:     	ldr	x8, [x26, #0x8]
10075a274:     	ldr	x8, [x8, #0x30]
10075a278:     	mov	x0, x26
10075a27c:     	blr	x8
10075a280:     	ldr	x8, [x22]
10075a284:     	add	x8, x8, #0x1
10075a288:     	str	x8, [x22]
10075a28c:     	ldr	x8, [x26]
10075a290:     	subs	x8, x8, #0x1
10075a294:     	str	x8, [x26]
10075a298:     	b.ne	0x10075a2bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xb60>
10075a29c:     	ldr	x8, [x26, #0x8]
10075a2a0:     	ldr	x8, [x8, #0x30]
10075a2a4:     	mov	x0, x26
10075a2a8:     	blr	x8
10075a2ac:     	b	0x10075a2bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xb60>
10075a2b0:     	ldr	x8, [x22]
10075a2b4:     	add	x8, x8, #0x1
10075a2b8:     	str	x8, [x22]
10075a2bc:     	ldr	x2, [x24, #0x160]
10075a2c0:     	mov	x0, x21
10075a2c4:     	mov	x1, x19
10075a2c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075a2cc:     	cbz	x0, 0x10075a4e8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xd8c>
10075a2d0:     	mov	x28, x0
10075a2d4:     	mov	w8, #0x14               ; =20
10075a2d8:     	str	w8, [x23, #0x28]
10075a2dc:     	mov	x0, x21
10075a2e0:     	mov	x1, x28
10075a2e4:     	mov	x2, x22
10075a2e8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10075a2ec:     	mov	x26, x0
10075a2f0:     	ldr	x8, [x28]
10075a2f4:     	subs	x8, x8, #0x1
10075a2f8:     	str	x8, [x28]
10075a2fc:     	b.ne	0x10075a310 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xbb4>
10075a300:     	ldr	x8, [x28, #0x8]
10075a304:     	ldr	x8, [x8, #0x30]
10075a308:     	mov	x0, x28
10075a30c:     	blr	x8
10075a310:     	cbz	x26, 0x10075a4e8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xd8c>
10075a314:     	ldr	x0, [sp, #0x98]
10075a318:     	mov	x1, x22
10075a31c:     	mov	x2, x26
10075a320:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10075a324:     	mov	x28, x0
10075a328:     	ldr	x8, [x26]
10075a32c:     	subs	x8, x8, #0x1
10075a330:     	str	x8, [x26]
10075a334:     	b.ne	0x10075a348 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xbec>
10075a338:     	ldr	x8, [x26, #0x8]
10075a33c:     	ldr	x8, [x8, #0x30]
10075a340:     	mov	x0, x26
10075a344:     	blr	x8
10075a348:     	cbnz	w28, 0x10075a4e8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xd8c>
10075a34c:     	ldr	x26, [x21, #0x10]
10075a350:     	ldr	x8, [x26, #0x28]
10075a354:     	add	x8, x8, #0x160
10075a358:     	ldar	w8, [x8]
10075a35c:     	cbnz	w8, 0x10075a36c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xc10>
10075a360:     	add	x8, x26, #0x78
10075a364:     	ldar	w8, [x8]
10075a368:     	cbz	w8, 0x10075a37c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xc20>
10075a36c:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
10075a370:     	tbz	w0, #0x1f, 0x10075a37c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xc20>
10075a374:     	ldur	x8, [x21, #0x60]
10075a378:     	cbnz	x8, 0x10075aa28 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x12cc>
10075a37c:     	add	x8, x26, #0x68
10075a380:     	ldar	w8, [x8]
10075a384:     	cbz	w8, 0x10075a238 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xadc>
10075a388:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
10075a38c:     	mov	x0, x21
10075a390:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
10075a394:     	b	0x10075a238 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xadc>
10075a398:     	ldr	x8, [x25, #0x8]
10075a39c:     	ldr	x8, [x8, #0xe0]
10075a3a0:     	mov	x0, x25
10075a3a4:     	blr	x8
10075a3a8:     	mov	x22, x0
10075a3ac:     	cbz	x0, 0x10075a4a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xd44>
10075a3b0:     	ldr	x8, [x22]
10075a3b4:     	add	x8, x8, #0x1
10075a3b8:     	str	x8, [x22]
10075a3bc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075a3c0:     	ldr	x2, [x8, #0xa48]
10075a3c4:     	sub	x1, x29, #0xb0
10075a3c8:     	mov	x0, x21
10075a3cc:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
10075a3d0:     	ldur	x8, [x29, #-0xb0]
10075a3d4:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075a3d8:     	ldr	x24, [x24, #0x388]
10075a3dc:     	cmp	x8, x24
10075a3e0:     	b.eq	0x10075a400 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xca4>
10075a3e4:     	cbz	x8, 0x10075a400 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xca4>
10075a3e8:     	sub	x8, x29, #0xb0
10075a3ec:     	sub	x1, x29, #0xb0
10075a3f0:     	orr	x2, x8, #0x8
10075a3f4:     	add	x3, x8, #0x10
10075a3f8:     	mov	x0, x21
10075a3fc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10075a400:     	ldur	x26, [x29, #-0xa8]
10075a404:     	ldr	x28, [x21, #0x140]
10075a408:     	cmp	x28, x26
10075a40c:     	b.eq	0x10075a500 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xda4>
10075a410:     	ldp	x10, x9, [sp, #0x88]
10075a414:     	ldr	x0, [sp, #0x98]
10075a418:     	cbz	x28, 0x10075a50c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xdb0>
10075a41c:     	cmp	x28, x24
10075a420:     	b.eq	0x10075a50c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xdb0>
10075a424:     	mov	x0, x28
10075a428:     	mov	x8, x0
10075a42c:     	ldr	x0, [x0, #0x30]
10075a430:     	cbz	x0, 0x10075a460 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xd04>
10075a434:     	cmp	x0, x26
10075a438:     	b.ne	0x10075a428 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xccc>
10075a43c:     	str	xzr, [x8, #0x30]
10075a440:     	ldr	x8, [x0]
10075a444:     	subs	x8, x8, #0x1
10075a448:     	str	x8, [x0]
10075a44c:     	b.ne	0x10075a460 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xd04>
10075a450:     	ldr	x8, [x0, #0x8]
10075a454:     	ldr	x8, [x8, #0x30]
10075a458:     	blr	x8
10075a45c:     	ldr	x9, [sp, #0x90]
10075a460:     	ldr	x8, [x28]
10075a464:     	add	x8, x8, #0x1
10075a468:     	str	x8, [x28]
10075a46c:     	ldr	x0, [x26, #0x30]
10075a470:     	str	x28, [x26, #0x30]
10075a474:     	cbz	x0, 0x10075a504 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xda8>
10075a478:     	ldr	x8, [x0]
10075a47c:     	subs	x8, x8, #0x1
10075a480:     	str	x8, [x0]
10075a484:     	b.ne	0x10075a504 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xda8>
10075a488:     	ldr	x8, [x0, #0x8]
10075a48c:     	ldr	x8, [x8, #0x30]
10075a490:     	blr	x8
10075a494:     	b	0x10075a500 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xda4>
10075a498:     	mov	x22, x26
10075a49c:     	mov	x28, x27
10075a4a0:     	mov	x0, x21
10075a4a4:     	bl	0x10075c960 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10075a4a8:     	tbz	w0, #0x0, 0x10075a4e8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xd8c>
10075a4ac:     	ldr	x9, [sp, #0x98]
10075a4b0:     	ldr	x8, [x9]
10075a4b4:     	add	x8, x8, #0x1
10075a4b8:     	str	x8, [x9]
10075a4bc:     	ldr	x8, [x25]
10075a4c0:     	subs	x8, x8, #0x1
10075a4c4:     	str	x8, [x25]
10075a4c8:     	b.eq	0x10075a620 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xec4>
10075a4cc:     	ldr	x8, [x9]
10075a4d0:     	subs	x8, x8, #0x1
10075a4d4:     	str	x8, [x9]
10075a4d8:     	b.eq	0x10075a644 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xee8>
10075a4dc:     	ldr	x25, [sp, #0xa0]
10075a4e0:     	cbnz	x22, 0x10075a65c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xf00>
10075a4e4:     	b	0x10075a69c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xf40>
10075a4e8:     	ldr	q0, [x21, #0x60]
10075a4ec:     	stur	q0, [x29, #-0xb0]
10075a4f0:     	ldr	x8, [x21, #0x70]
10075a4f4:     	stur	x8, [x29, #-0xa0]
10075a4f8:     	stp	xzr, xzr, [x21, #0x68]
10075a4fc:     	stur	xzr, [x21, #0x60]
10075a500:     	ldr	x9, [sp, #0x90]
10075a504:     	ldr	x10, [sp, #0x88]
10075a508:     	ldr	x0, [sp, #0x98]
10075a50c:     	ldur	q0, [x29, #-0xb0]
10075a510:     	stur	q0, [x29, #-0x90]
10075a514:     	ldur	x8, [x29, #-0xa0]
10075a518:     	stur	x8, [x29, #-0x80]
10075a51c:     	stp	xzr, xzr, [x29, #-0xa8]
10075a520:     	stur	xzr, [x29, #-0xb0]
10075a524:     	ldr	x8, [x25]
10075a528:     	subs	x8, x8, #0x1
10075a52c:     	str	x8, [x25]
10075a530:     	b.eq	0x10075a5ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xe50>
10075a534:     	ldr	x8, [x0]
10075a538:     	subs	x8, x8, #0x1
10075a53c:     	str	x8, [x0]
10075a540:     	b.eq	0x10075a5d4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xe78>
10075a544:     	cbz	x22, 0x10075a5e8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xe8c>
10075a548:     	ldr	x8, [x22]
10075a54c:     	subs	x8, x8, #0x1
10075a550:     	str	x8, [x22]
10075a554:     	b.ne	0x10075a56c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xe10>
10075a558:     	ldr	x8, [x22, #0x8]
10075a55c:     	ldr	x8, [x8, #0x30]
10075a560:     	mov	x0, x22
10075a564:     	blr	x8
10075a568:     	ldp	x10, x9, [sp, #0x88]
10075a56c:     	ldur	q0, [x29, #-0x90]
10075a570:     	stur	q0, [x29, #-0xd0]
10075a574:     	ldur	x8, [x29, #-0x80]
10075a578:     	stur	x8, [x29, #-0xc0]
10075a57c:     	stp	xzr, xzr, [x29, #-0xa8]
10075a580:     	stur	xzr, [x29, #-0xb0]
10075a584:     	ldr	x8, [x22]
10075a588:     	subs	x8, x8, #0x1
10075a58c:     	str	x8, [x22]
10075a590:     	b.ne	0x10075a5f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xe9c>
10075a594:     	ldr	x8, [x22, #0x8]
10075a598:     	ldr	x8, [x8, #0x30]
10075a59c:     	mov	x0, x22
10075a5a0:     	blr	x8
10075a5a4:     	ldp	x10, x9, [sp, #0x88]
10075a5a8:     	b	0x10075a5f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xe9c>
10075a5ac:     	ldr	x8, [x25, #0x8]
10075a5b0:     	ldr	x8, [x8, #0x30]
10075a5b4:     	mov	x0, x25
10075a5b8:     	blr	x8
10075a5bc:     	ldp	x9, x0, [sp, #0x90]
10075a5c0:     	ldr	x10, [sp, #0x88]
10075a5c4:     	ldr	x8, [x0]
10075a5c8:     	subs	x8, x8, #0x1
10075a5cc:     	str	x8, [x0]
10075a5d0:     	b.ne	0x10075a544 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xde8>
10075a5d4:     	ldr	x8, [x0, #0x8]
10075a5d8:     	ldr	x8, [x8, #0x30]
10075a5dc:     	blr	x8
10075a5e0:     	ldp	x10, x9, [sp, #0x88]
10075a5e4:     	cbnz	x22, 0x10075a548 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xdec>
10075a5e8:     	ldur	q0, [x29, #-0x90]
10075a5ec:     	stur	q0, [x29, #-0xd0]
10075a5f0:     	ldur	x8, [x29, #-0x80]
10075a5f4:     	stur	x8, [x29, #-0xc0]
10075a5f8:     	mov	x12, #0x0               ; =0
10075a5fc:     	mov	x22, #0x0               ; =0
10075a600:     	mov	x28, #0x0               ; =0
10075a604:     	mov	x11, #0x0               ; =0
10075a608:     	ldur	q0, [x29, #-0xd0]
10075a60c:     	stur	q0, [x29, #-0xb0]
10075a610:     	ldur	x8, [x29, #-0xc0]
10075a614:     	stur	x8, [x29, #-0xa0]
10075a618:     	mov	w25, #0x14              ; =20
10075a61c:     	b	0x100759a84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x328>
10075a620:     	ldr	x8, [x25, #0x8]
10075a624:     	ldr	x8, [x8, #0x30]
10075a628:     	mov	x0, x25
10075a62c:     	blr	x8
10075a630:     	ldr	x9, [sp, #0x98]
10075a634:     	ldr	x8, [x9]
10075a638:     	subs	x8, x8, #0x1
10075a63c:     	str	x8, [x9]
10075a640:     	b.ne	0x10075a4dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xd80>
10075a644:     	ldr	x8, [x9, #0x8]
10075a648:     	ldr	x8, [x8, #0x30]
10075a64c:     	ldr	x0, [sp, #0x98]
10075a650:     	blr	x8
10075a654:     	ldr	x25, [sp, #0xa0]
10075a658:     	cbz	x22, 0x10075a69c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xf40>
10075a65c:     	ldr	x8, [x22]
10075a660:     	subs	x8, x8, #0x1
10075a664:     	str	x8, [x22]
10075a668:     	b.ne	0x10075a680 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xf24>
10075a66c:     	ldr	x8, [x22, #0x8]
10075a670:     	ldr	x8, [x8, #0x30]
10075a674:     	mov	x0, x22
10075a678:     	blr	x8
10075a67c:     	ldr	x8, [x22]
10075a680:     	subs	x8, x8, #0x1
10075a684:     	str	x8, [x22]
10075a688:     	b.ne	0x10075a69c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xf40>
10075a68c:     	ldr	x8, [x22, #0x8]
10075a690:     	ldr	x8, [x8, #0x30]
10075a694:     	mov	x0, x22
10075a698:     	blr	x8
10075a69c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075a6a0:     	ldr	x2, [x8, #0x9d8]
10075a6a4:     	mov	x0, x21
10075a6a8:     	mov	x1, x20
10075a6ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075a6b0:     	mov	x22, x0
10075a6b4:     	cbz	x0, 0x10075a8b8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x115c>
10075a6b8:     	ldr	x26, [x25, #0x10]
10075a6bc:     	mov	x0, x21
10075a6c0:     	mov	w1, #0x3                ; =3
10075a6c4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10075a6c8:     	mov	x25, x0
10075a6cc:     	ldr	x9, [sp, #0x98]
10075a6d0:     	ldr	x8, [x9]
10075a6d4:     	add	x8, x8, #0x1
10075a6d8:     	str	x8, [x9]
10075a6dc:     	str	x9, [x0, #0x18]
10075a6e0:     	adrp	x27, 0x102600000 <__MergedGlobals.136+0xa38>
10075a6e4:     	add	x27, x27, #0xa50
10075a6e8:     	ldr	x1, [x27]
10075a6ec:     	mov	x0, x21
10075a6f0:     	bl	0x10240e0dc <_DICT_COPY>
10075a6f4:     	str	x0, [x25, #0x20]
10075a6f8:     	ldr	x1, [x27, #0x8]
10075a6fc:     	mov	x0, x21
10075a700:     	bl	0x10240e5d4 <_DEEP_COPY_DICT>
10075a704:     	str	x0, [x25, #0x28]
10075a708:     	stur	x25, [x29, #-0x90]
10075a70c:     	sub	x1, x29, #0x90
10075a710:     	mov	x0, x21
10075a714:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
10075a718:     	cbz	x0, 0x10075a8c0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1164>
10075a71c:     	mov	x25, x0
10075a720:     	mov	w8, #0x15               ; =21
10075a724:     	str	w8, [x23, #0x28]
10075a728:     	stp	x26, x0, [x29, #-0x90]
10075a72c:     	sub	x2, x29, #0x90
10075a730:     	mov	x0, x21
10075a734:     	mov	x1, x22
10075a738:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10075a73c:     	mov	x26, x0
10075a740:     	ldr	x8, [x22]
10075a744:     	subs	x8, x8, #0x1
10075a748:     	str	x8, [x22]
10075a74c:     	b.eq	0x10075a908 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x11ac>
10075a750:     	ldr	x8, [x25]
10075a754:     	subs	x8, x8, #0x1
10075a758:     	str	x8, [x25]
10075a75c:     	b.eq	0x10075a928 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x11cc>
10075a760:     	cbz	x26, 0x10075a93c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x11e0>
10075a764:     	ldr	x8, [x26]
10075a768:     	subs	x8, x8, #0x1
10075a76c:     	str	x8, [x26]
10075a770:     	b.ne	0x10075a784 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1028>
10075a774:     	ldr	x8, [x26, #0x8]
10075a778:     	ldr	x8, [x8, #0x30]
10075a77c:     	mov	x0, x26
10075a780:     	blr	x8
10075a784:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075a788:     	ldr	x2, [x8, #0x9f8]
10075a78c:     	mov	x0, x21
10075a790:     	mov	x1, x20
10075a794:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075a798:     	cbz	x0, 0x10075a970 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1214>
10075a79c:     	mov	x8, x0
10075a7a0:     	ldr	x2, [x24, #0xb0]
10075a7a4:     	mov	x0, x21
10075a7a8:     	str	x8, [sp, #0x80]
10075a7ac:     	mov	x1, x8
10075a7b0:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10075a7b4:     	cbz	x0, 0x10075a9a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x124c>
10075a7b8:     	mov	x22, x0
10075a7bc:     	mov	w8, #0x16               ; =22
10075a7c0:     	str	w8, [x23, #0x28]
10075a7c4:     	mov	x0, x21
10075a7c8:     	mov	x1, x22
10075a7cc:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10075a7d0:     	mov	x26, x0
10075a7d4:     	ldr	x8, [x22]
10075a7d8:     	subs	x8, x8, #0x1
10075a7dc:     	str	x8, [x22]
10075a7e0:     	b.ne	0x10075a7f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1098>
10075a7e4:     	ldr	x8, [x22, #0x8]
10075a7e8:     	ldr	x8, [x8, #0x30]
10075a7ec:     	mov	x0, x22
10075a7f0:     	blr	x8
10075a7f4:     	ldr	x10, [sp, #0x80]
10075a7f8:     	cbz	x26, 0x10075a9bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1260>
10075a7fc:     	ldr	x2, [x24, #0xb8]
10075a800:     	mov	x0, x21
10075a804:     	mov	x1, x10
10075a808:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10075a80c:     	str	x0, [sp, #0x78]
10075a810:     	cbz	x0, 0x10075a9ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1250>
10075a814:     	stp	x26, x20, [sp, #0x68]
10075a818:     	adrp	x27, 0x102600000 <__MergedGlobals.136+0xa38>
10075a81c:     	ldr	x2, [x27, #0xa00]
10075a820:     	mov	x0, x21
10075a824:     	mov	x1, x20
10075a828:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075a82c:     	cbz	x0, 0x10075a8ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1150>
10075a830:     	mov	x25, x0
10075a834:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075a838:     	ldr	x2, [x8, #0xa60]
10075a83c:     	ldr	x0, [sp, #0xb8]
10075a840:     	mov	x1, x25
10075a844:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075a848:     	mov	x22, x0
10075a84c:     	ldr	x8, [x25]
10075a850:     	subs	x8, x8, #0x1
10075a854:     	str	x8, [x25]
10075a858:     	b.ne	0x10075a86c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1110>
10075a85c:     	ldr	x8, [x25, #0x8]
10075a860:     	ldr	x8, [x8, #0x30]
10075a864:     	mov	x0, x25
10075a868:     	blr	x8
10075a86c:     	cbz	x22, 0x10075aa4c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x12f0>
10075a870:     	mov	w8, #0x17               ; =23
10075a874:     	str	w8, [x23, #0x28]
10075a878:     	ldr	x0, [sp, #0xb8]
10075a87c:     	mov	x1, x22
10075a880:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10075a884:     	mov	x25, x0
10075a888:     	ldr	x8, [x22]
10075a88c:     	subs	x8, x8, #0x1
10075a890:     	str	x8, [x22]
10075a894:     	b.ne	0x10075a8a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x114c>
10075a898:     	ldr	x8, [x22, #0x8]
10075a89c:     	ldr	x8, [x8, #0x30]
10075a8a0:     	mov	x0, x22
10075a8a4:     	blr	x8
10075a8a8:     	cbnz	x25, 0x10075afc8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x186c>
10075a8ac:     	mov	x21, #0x0               ; =0
10075a8b0:     	mov	x22, #0x0               ; =0
10075a8b4:     	b	0x10075aa50 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x12f4>
10075a8b8:     	mov	x12, #0x0               ; =0
10075a8bc:     	b	0x10075a944 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x11e8>
10075a8c0:     	ldr	q0, [x21, #0x60]
10075a8c4:     	stur	q0, [x29, #-0xb0]
10075a8c8:     	ldr	x8, [x21, #0x70]
10075a8cc:     	stur	x8, [x29, #-0xa0]
10075a8d0:     	stp	xzr, xzr, [x21, #0x68]
10075a8d4:     	stur	xzr, [x21, #0x60]
10075a8d8:     	ldr	x8, [x22]
10075a8dc:     	subs	x8, x8, #0x1
10075a8e0:     	str	x8, [x22]
10075a8e4:     	b.ne	0x10075a8f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x119c>
10075a8e8:     	ldr	x8, [x22, #0x8]
10075a8ec:     	ldr	x8, [x8, #0x30]
10075a8f0:     	mov	x0, x22
10075a8f4:     	blr	x8
10075a8f8:     	mov	x12, #0x0               ; =0
10075a8fc:     	mov	x22, #0x0               ; =0
10075a900:     	mov	x28, #0x0               ; =0
10075a904:     	b	0x10075a960 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1204>
10075a908:     	ldr	x8, [x22, #0x8]
10075a90c:     	ldr	x8, [x8, #0x30]
10075a910:     	mov	x0, x22
10075a914:     	blr	x8
10075a918:     	ldr	x8, [x25]
10075a91c:     	subs	x8, x8, #0x1
10075a920:     	str	x8, [x25]
10075a924:     	b.ne	0x10075a760 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1004>
10075a928:     	ldr	x8, [x25, #0x8]
10075a92c:     	ldr	x8, [x8, #0x30]
10075a930:     	mov	x0, x25
10075a934:     	blr	x8
10075a938:     	cbnz	x26, 0x10075a764 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1008>
10075a93c:     	mov	x12, #0x0               ; =0
10075a940:     	mov	x22, #0x0               ; =0
10075a944:     	mov	x28, #0x0               ; =0
10075a948:     	ldr	q0, [x21, #0x60]
10075a94c:     	stur	q0, [x29, #-0xb0]
10075a950:     	ldr	x8, [x21, #0x70]
10075a954:     	stur	x8, [x29, #-0xa0]
10075a958:     	stp	xzr, xzr, [x21, #0x68]
10075a95c:     	stur	xzr, [x21, #0x60]
10075a960:     	mov	w25, #0x15              ; =21
10075a964:     	ldp	x10, x9, [sp, #0x88]
10075a968:     	ldr	x11, [sp, #0x98]
10075a96c:     	b	0x100759a84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x328>
10075a970:     	mov	x28, #0x0               ; =0
10075a974:     	mov	x22, #0x0               ; =0
10075a978:     	mov	x12, #0x0               ; =0
10075a97c:     	ldr	q0, [x21, #0x60]
10075a980:     	stur	q0, [x29, #-0xb0]
10075a984:     	ldr	x8, [x21, #0x70]
10075a988:     	stur	x8, [x29, #-0xa0]
10075a98c:     	stp	xzr, xzr, [x21, #0x68]
10075a990:     	stur	xzr, [x21, #0x60]
10075a994:     	str	x8, [sp, #0xf0]
10075a998:     	ldur	q0, [x29, #-0xb0]
10075a99c:     	str	q0, [sp, #0xe0]
10075a9a0:     	mov	w25, #0x16              ; =22
10075a9a4:     	b	0x10075ad0c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x15b0>
10075a9a8:     	mov	x26, #0x0               ; =0
10075a9ac:     	ldur	x8, [x21, #0x60]
10075a9b0:     	stur	x8, [x29, #-0xb0]
10075a9b4:     	ldr	x10, [sp, #0x80]
10075a9b8:     	b	0x10075a9c4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1268>
10075a9bc:     	ldur	x8, [x21, #0x60]
10075a9c0:     	stur	x8, [x29, #-0xb0]
10075a9c4:     	mov	x28, #0x0               ; =0
10075a9c8:     	mov	x22, #0x0               ; =0
10075a9cc:     	mov	x12, #0x0               ; =0
10075a9d0:     	mov	x27, #0x0               ; =0
10075a9d4:     	ldp	x8, x9, [x21, #0x68]
10075a9d8:     	stp	x8, x9, [x29, #-0xa8]
10075a9dc:     	stp	xzr, xzr, [x21, #0x68]
10075a9e0:     	stur	xzr, [x21, #0x60]
10075a9e4:     	mov	w25, #0x16              ; =22
10075a9e8:     	b	0x10075ac74 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1518>
10075a9ec:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075a9f0:     	ldr	x2, [x8, #0xa10]
10075a9f4:     	sub	x1, x29, #0xb0
10075a9f8:     	mov	x0, x21
10075a9fc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10075aa00:     	mov	x12, #0x0               ; =0
10075aa04:     	mov	x28, #0x0               ; =0
10075aa08:     	mov	x11, #0x0               ; =0
10075aa0c:     	mov	x10, #0x0               ; =0
10075aa10:     	mov	x9, #0x0                ; =0
10075aa14:     	b	0x10075a0a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x944>
10075aa18:     	str	xzr, [x21, #0x90]
10075aa1c:     	mov	x0, x21
10075aa20:     	bl	0x10075d3c4 <_SET_CURRENT_EXCEPTION_TYPE0>
10075aa24:     	ldr	x8, [x21, #0x60]
10075aa28:     	ldp	x9, x0, [sp, #0x90]
10075aa2c:     	stur	x8, [x29, #-0xb0]
10075aa30:     	ldur	q0, [x21, #0x68]
10075aa34:     	sub	x8, x29, #0xb0
10075aa38:     	stur	q0, [x8, #0x8]
10075aa3c:     	stp	xzr, xzr, [x21, #0x60]
10075aa40:     	stur	xzr, [x21, #0x70]
10075aa44:     	ldr	x10, [sp, #0x88]
10075aa48:     	b	0x10075a50c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0xdb0>
10075aa4c:     	mov	x21, #0x0               ; =0
10075aa50:     	mov	x19, #0x0               ; =0
10075aa54:     	ldr	x9, [sp, #0xb8]
10075aa58:     	ldr	q0, [x9, #0x60]
10075aa5c:     	stur	q0, [x29, #-0xb0]
10075aa60:     	ldr	x8, [x9, #0x70]
10075aa64:     	stur	x8, [x29, #-0xa0]
10075aa68:     	stp	xzr, xzr, [x9, #0x68]
10075aa6c:     	stur	xzr, [x9, #0x60]
10075aa70:     	mov	w25, #0x17              ; =23
10075aa74:     	ldur	q0, [x29, #-0xb0]
10075aa78:     	str	q0, [sp, #0x120]
10075aa7c:     	ldur	x8, [x29, #-0xa0]
10075aa80:     	str	x8, [sp, #0x130]
10075aa84:     	stp	xzr, xzr, [x29, #-0xa8]
10075aa88:     	stur	xzr, [x29, #-0xb0]
10075aa8c:     	ldr	x8, [sp, #0xb8]
10075aa90:     	ldr	x24, [x8, #0x140]
10075aa94:     	cbz	x24, 0x10075aaa4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1348>
10075aa98:     	ldr	x8, [x24]
10075aa9c:     	add	x8, x8, #0x1
10075aaa0:     	str	x8, [x24]
10075aaa4:     	ldr	x27, [sp, #0x130]
10075aaa8:     	mov	x0, x23
10075aaac:     	mov	x1, x25
10075aab0:     	bl	0x102443930 <_MAKE_TRACEBACK>
10075aab4:     	mov	x25, x0
10075aab8:     	cbz	x27, 0x10075aacc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1370>
10075aabc:     	str	x27, [x25, #0x10]
10075aac0:     	ldr	x8, [x27]
10075aac4:     	add	x8, x8, #0x1
10075aac8:     	str	x8, [x27]
10075aacc:     	ldr	x0, [sp, #0x130]
10075aad0:     	cbz	x0, 0x10075aaf0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1394>
10075aad4:     	ldr	x8, [x0]
10075aad8:     	subs	x8, x8, #0x1
10075aadc:     	str	x8, [x0]
10075aae0:     	b.ne	0x10075aaf0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1394>
10075aae4:     	ldr	x8, [x0, #0x8]
10075aae8:     	ldr	x8, [x8, #0x30]
10075aaec:     	blr	x8
10075aaf0:     	str	x25, [sp, #0x130]
10075aaf4:     	add	x1, sp, #0x120
10075aaf8:     	ldr	x20, [sp, #0xb8]
10075aafc:     	mov	x0, x20
10075ab00:     	bl	0x10075d0c8 <_PUBLISH_CURRENT_EXCEPTION>
10075ab04:     	ldr	x8, [x20, #0x140]
10075ab08:     	ldr	x1, [x8, #0x8]
10075ab0c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075ab10:     	ldr	x8, [x8, #0xc0]
10075ab14:     	ldr	x2, [x8]
10075ab18:     	mov	x0, x20
10075ab1c:     	bl	0x10075d208 <_EXCEPTION_MATCH_BOOL>
10075ab20:     	mov	x20, x0
10075ab24:     	cbz	w0, 0x10075abc4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1468>
10075ab28:     	ldr	x0, [sp, #0xb8]
10075ab2c:     	ldr	x8, [x0, #0x140]
10075ab30:     	ldr	x9, [x8, #0x8]
10075ab34:     	ldr	x10, [x8, #0x28]
10075ab38:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075ab3c:     	ldr	x11, [x11, #0x388]
10075ab40:     	cmp	x10, #0x0
10075ab44:     	csel	x10, x11, x10, eq
10075ab48:     	mov	w11, #0x16              ; =22
10075ab4c:     	str	w11, [x23, #0x28]
10075ab50:     	stp	x9, x8, [x29, #-0x90]
10075ab54:     	stur	x10, [x29, #-0x80]
10075ab58:     	sub	x2, x29, #0x90
10075ab5c:     	ldr	x1, [sp, #0x78]
10075ab60:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10075ab64:     	cbz	x0, 0x10075aba0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1444>
10075ab68:     	mov	x25, x0
10075ab6c:     	bl	0x10075c8a0 <_CHECK_IF_TRUE>
10075ab70:     	mov	x26, x0
10075ab74:     	ldr	x8, [x25]
10075ab78:     	subs	x8, x8, #0x1
10075ab7c:     	str	x8, [x25]
10075ab80:     	b.ne	0x10075ab94 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1438>
10075ab84:     	ldr	x8, [x25, #0x8]
10075ab88:     	ldr	x8, [x8, #0x30]
10075ab8c:     	mov	x0, x25
10075ab90:     	blr	x8
10075ab94:     	cbz	w26, 0x10075abc4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1468>
10075ab98:     	cmn	w26, #0x1
10075ab9c:     	b.ne	0x10075ad68 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x160c>
10075aba0:     	ldr	x9, [sp, #0xb8]
10075aba4:     	ldr	q0, [x9, #0x60]
10075aba8:     	stur	q0, [x29, #-0xb0]
10075abac:     	ldr	x8, [x9, #0x70]
10075abb0:     	stur	x8, [x29, #-0xa0]
10075abb4:     	stp	xzr, xzr, [x9, #0x68]
10075abb8:     	stur	xzr, [x9, #0x60]
10075abbc:     	mov	w25, #0x16              ; =22
10075abc0:     	b	0x10075abf4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1498>
10075abc4:     	sub	x1, x29, #0xb0
10075abc8:     	ldr	x0, [sp, #0xb8]
10075abcc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10075abd0:     	tbz	w0, #0x0, 0x10075ba68 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x230c>
10075abd4:     	mov	w25, #0x0               ; =0
10075abd8:     	ldur	x8, [x29, #-0xa0]
10075abdc:     	cbz	x8, 0x10075abf4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1498>
10075abe0:     	ldr	x9, [x8, #0x18]
10075abe4:     	cmp	x9, x23
10075abe8:     	b.ne	0x10075abf4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1498>
10075abec:     	ldr	w8, [x8, #0x24]
10075abf0:     	str	w8, [x23, #0x28]
10075abf4:     	ldur	q0, [x29, #-0xb0]
10075abf8:     	stur	q0, [x29, #-0x90]
10075abfc:     	ldur	x8, [x29, #-0xa0]
10075ac00:     	stur	x8, [x29, #-0x80]
10075ac04:     	stp	xzr, xzr, [x29, #-0xa8]
10075ac08:     	stur	xzr, [x29, #-0xb0]
10075ac0c:     	ldr	x8, [sp, #0xb8]
10075ac10:     	ldr	x0, [x8, #0x140]
10075ac14:     	str	x24, [x8, #0x140]
10075ac18:     	cbz	x0, 0x10075ac38 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x14dc>
10075ac1c:     	ldr	x8, [x0]
10075ac20:     	subs	x8, x8, #0x1
10075ac24:     	str	x8, [x0]
10075ac28:     	b.ne	0x10075ac38 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x14dc>
10075ac2c:     	ldr	x8, [x0, #0x8]
10075ac30:     	ldr	x8, [x8, #0x30]
10075ac34:     	blr	x8
10075ac38:     	ldur	q0, [x29, #-0x90]
10075ac3c:     	str	q0, [sp, #0x100]
10075ac40:     	ldur	x8, [x29, #-0x80]
10075ac44:     	str	x8, [sp, #0x110]
10075ac48:     	stp	xzr, xzr, [x29, #-0xa8]
10075ac4c:     	stur	xzr, [x29, #-0xb0]
10075ac50:     	cbz	w20, 0x10075ad28 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x15cc>
10075ac54:     	ldur	q0, [x29, #-0x90]
10075ac58:     	stur	q0, [x29, #-0xb0]
10075ac5c:     	ldur	x8, [x29, #-0x80]
10075ac60:     	stur	x8, [x29, #-0xa0]
10075ac64:     	ldp	x26, x20, [sp, #0x68]
10075ac68:     	mov	x28, x19
10075ac6c:     	ldp	x27, x10, [sp, #0x78]
10075ac70:     	mov	x12, x21
10075ac74:     	ldur	q0, [x29, #-0xb0]
10075ac78:     	str	q0, [sp, #0xe0]
10075ac7c:     	ldur	x8, [x29, #-0xa0]
10075ac80:     	str	x8, [sp, #0xf0]
10075ac84:     	stp	xzr, xzr, [x29, #-0xa8]
10075ac88:     	stur	xzr, [x29, #-0xb0]
10075ac8c:     	ldr	x8, [x10]
10075ac90:     	subs	x8, x8, #0x1
10075ac94:     	str	x8, [x10]
10075ac98:     	b.ne	0x10075acb4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1558>
10075ac9c:     	ldr	x8, [x10, #0x8]
10075aca0:     	ldr	x8, [x8, #0x30]
10075aca4:     	mov	x21, x12
10075aca8:     	mov	x0, x10
10075acac:     	blr	x8
10075acb0:     	mov	x12, x21
10075acb4:     	cbz	x26, 0x10075ace0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1584>
10075acb8:     	ldr	x8, [x26]
10075acbc:     	subs	x8, x8, #0x1
10075acc0:     	str	x8, [x26]
10075acc4:     	b.ne	0x10075ace0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1584>
10075acc8:     	ldr	x8, [x26, #0x8]
10075accc:     	ldr	x8, [x8, #0x30]
10075acd0:     	mov	x21, x12
10075acd4:     	mov	x0, x26
10075acd8:     	blr	x8
10075acdc:     	mov	x12, x21
10075ace0:     	cbz	x27, 0x10075ad0c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x15b0>
10075ace4:     	ldr	x8, [x27]
10075ace8:     	subs	x8, x8, #0x1
10075acec:     	str	x8, [x27]
10075acf0:     	b.ne	0x10075ad0c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x15b0>
10075acf4:     	ldr	x8, [x27, #0x8]
10075acf8:     	ldr	x8, [x8, #0x30]
10075acfc:     	mov	x21, x12
10075ad00:     	mov	x0, x27
10075ad04:     	blr	x8
10075ad08:     	mov	x12, x21
10075ad0c:     	ldp	x10, x9, [sp, #0x88]
10075ad10:     	ldr	x11, [sp, #0x98]
10075ad14:     	ldr	q0, [sp, #0xe0]
10075ad18:     	stur	q0, [x29, #-0xb0]
10075ad1c:     	ldr	x8, [sp, #0xf0]
10075ad20:     	stur	x8, [x29, #-0xa0]
10075ad24:     	b	0x100759a84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x328>
10075ad28:     	mov	w8, #0x16               ; =22
10075ad2c:     	str	w8, [x23, #0x28]
10075ad30:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075ad34:     	ldr	x2, [x8, #0xb10]
10075ad38:     	ldr	x0, [sp, #0xb8]
10075ad3c:     	ldr	x1, [sp, #0x78]
10075ad40:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10075ad44:     	cbz	x0, 0x10075aeac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1750>
10075ad48:     	ldr	x8, [x0]
10075ad4c:     	subs	x8, x8, #0x1
10075ad50:     	str	x8, [x0]
10075ad54:     	b.ne	0x10075ac54 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x14f8>
10075ad58:     	ldr	x8, [x0, #0x8]
10075ad5c:     	ldr	x8, [x8, #0x30]
10075ad60:     	blr	x8
10075ad64:     	b	0x10075ac54 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x14f8>
10075ad68:     	ldr	x8, [sp, #0xb8]
10075ad6c:     	ldr	x0, [x8, #0x140]
10075ad70:     	str	x24, [x8, #0x140]
10075ad74:     	cbz	x0, 0x10075ad94 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1638>
10075ad78:     	ldr	x8, [x0]
10075ad7c:     	subs	x8, x8, #0x1
10075ad80:     	str	x8, [x0]
10075ad84:     	b.ne	0x10075ad94 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1638>
10075ad88:     	ldr	x8, [x0, #0x8]
10075ad8c:     	ldr	x8, [x8, #0x30]
10075ad90:     	blr	x8
10075ad94:     	ldr	x9, [sp, #0x80]
10075ad98:     	ldr	x8, [x9]
10075ad9c:     	subs	x8, x8, #0x1
10075ada0:     	str	x8, [x9]
10075ada4:     	b.eq	0x10075aed8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x177c>
10075ada8:     	ldr	x9, [sp, #0x68]
10075adac:     	ldr	x8, [x9]
10075adb0:     	subs	x8, x8, #0x1
10075adb4:     	str	x8, [x9]
10075adb8:     	b.eq	0x10075aefc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x17a0>
10075adbc:     	ldr	x9, [sp, #0x78]
10075adc0:     	ldr	x8, [x9]
10075adc4:     	subs	x8, x8, #0x1
10075adc8:     	str	x8, [x9]
10075adcc:     	b.eq	0x10075af20 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x17c4>
10075add0:     	bl	0x100759554 <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$threading>
10075add4:     	cbz	x0, 0x10075af38 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x17dc>
10075add8:     	mov	x1, x0
10075addc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075ade0:     	ldr	x2, [x8, #0xb18]
10075ade4:     	ldr	x0, [sp, #0xb8]
10075ade8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075adec:     	cbz	x0, 0x10075b6a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1f4c>
10075adf0:     	mov	x25, x0
10075adf4:     	ldr	x8, [sp, #0x70]
10075adf8:     	cbz	x8, 0x10075af50 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x17f4>
10075adfc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075ae00:     	ldr	x2, [x8, #0xb20]
10075ae04:     	ldr	x0, [sp, #0xb8]
10075ae08:     	ldr	x1, [sp, #0x70]
10075ae0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075ae10:     	cbz	x0, 0x10075b468 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1d0c>
10075ae14:     	mov	x24, x0
10075ae18:     	cbz	x22, 0x10075b4ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1d50>
10075ae1c:     	ldr	x20, [sp, #0xb8]
10075ae20:     	mov	x0, x20
10075ae24:     	mov	w1, #0x1                ; =1
10075ae28:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10075ae2c:     	mov	x26, x0
10075ae30:     	ldr	x8, [x22]
10075ae34:     	add	x8, x8, #0x1
10075ae38:     	str	x8, [x22]
10075ae3c:     	str	x22, [x0, #0x18]
10075ae40:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075ae44:     	add	x8, x8, #0xb30
10075ae48:     	ldr	x9, [x8]
10075ae4c:     	mov	w10, #0x24              ; =36
10075ae50:     	str	w10, [x23, #0x28]
10075ae54:     	stp	x24, x0, [x29, #-0x90]
10075ae58:     	stp	x28, x9, [x29, #-0x80]
10075ae5c:     	ldr	x3, [x8, #0x8]
10075ae60:     	sub	x2, x29, #0x90
10075ae64:     	mov	x0, x20
10075ae68:     	mov	x1, x25
10075ae6c:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
10075ae70:     	mov	x20, x0
10075ae74:     	ldr	x8, [x25]
10075ae78:     	subs	x8, x8, #0x1
10075ae7c:     	str	x8, [x25]
10075ae80:     	b.eq	0x10075b548 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1dec>
10075ae84:     	ldr	x8, [x24]
10075ae88:     	subs	x8, x8, #0x1
10075ae8c:     	str	x8, [x24]
10075ae90:     	b.eq	0x10075b568 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1e0c>
10075ae94:     	ldr	x8, [x26]
10075ae98:     	subs	x8, x8, #0x1
10075ae9c:     	str	x8, [x26]
10075aea0:     	b.eq	0x10075b588 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1e2c>
10075aea4:     	cbnz	x20, 0x10075b59c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1e40>
10075aea8:     	b	0x10075b6a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1f4c>
10075aeac:     	ldr	x9, [sp, #0xb8]
10075aeb0:     	ldr	q0, [x9, #0x60]
10075aeb4:     	stur	q0, [x29, #-0xb0]
10075aeb8:     	ldr	x8, [x9, #0x70]
10075aebc:     	stur	x8, [x29, #-0xa0]
10075aec0:     	stp	xzr, xzr, [x9, #0x68]
10075aec4:     	stur	xzr, [x9, #0x60]
10075aec8:     	add	x0, sp, #0x100
10075aecc:     	bl	0x10075d32c <_RELEASE_ERROR_OCCURRED_STATE>
10075aed0:     	mov	w25, #0x16              ; =22
10075aed4:     	b	0x10075ac64 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1508>
10075aed8:     	ldr	x0, [sp, #0x80]
10075aedc:     	ldr	x8, [x0, #0x8]
10075aee0:     	ldr	x8, [x8, #0x30]
10075aee4:     	blr	x8
10075aee8:     	ldr	x9, [sp, #0x68]
10075aeec:     	ldr	x8, [x9]
10075aef0:     	subs	x8, x8, #0x1
10075aef4:     	str	x8, [x9]
10075aef8:     	b.ne	0x10075adbc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1660>
10075aefc:     	ldr	x0, [sp, #0x68]
10075af00:     	ldr	x8, [x0, #0x8]
10075af04:     	ldr	x8, [x8, #0x30]
10075af08:     	blr	x8
10075af0c:     	ldr	x9, [sp, #0x78]
10075af10:     	ldr	x8, [x9]
10075af14:     	subs	x8, x8, #0x1
10075af18:     	str	x8, [x9]
10075af1c:     	b.ne	0x10075add0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1674>
10075af20:     	ldr	x0, [sp, #0x78]
10075af24:     	ldr	x8, [x0, #0x8]
10075af28:     	ldr	x8, [x8, #0x30]
10075af2c:     	blr	x8
10075af30:     	bl	0x100759554 <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$threading>
10075af34:     	cbnz	x0, 0x10075add8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x167c>
10075af38:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075af3c:     	ldr	x2, [x8, #0x9e8]
10075af40:     	sub	x1, x29, #0xb0
10075af44:     	ldr	x0, [sp, #0xb8]
10075af48:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10075af4c:     	b	0x10075b6c4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1f68>
10075af50:     	ldr	x8, [x25]
10075af54:     	subs	x8, x8, #0x1
10075af58:     	str	x8, [x25]
10075af5c:     	b.ne	0x10075af70 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1814>
10075af60:     	ldr	x8, [x25, #0x8]
10075af64:     	ldr	x8, [x8, #0x30]
10075af68:     	mov	x0, x25
10075af6c:     	blr	x8
10075af70:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075af74:     	ldr	x2, [x8, #0xab8]
10075af78:     	sub	x1, x29, #0xb0
10075af7c:     	ldr	x0, [sp, #0xb8]
10075af80:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10075af84:     	ldur	x8, [x29, #-0xb0]
10075af88:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075af8c:     	ldr	x9, [x9, #0x388]
10075af90:     	cmp	x8, x9
10075af94:     	b.eq	0x10075afb4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1858>
10075af98:     	cbz	x8, 0x10075afb4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1858>
10075af9c:     	sub	x8, x29, #0xb0
10075afa0:     	sub	x1, x29, #0xb0
10075afa4:     	orr	x2, x8, #0x8
10075afa8:     	add	x3, x8, #0x10
10075afac:     	ldr	x0, [sp, #0xb8]
10075afb0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10075afb4:     	ldur	x1, [x29, #-0xa8]
10075afb8:     	ldr	x8, [sp, #0xb8]
10075afbc:     	ldr	x0, [x8, #0x140]
10075afc0:     	bl	0x10075ca78 <_CHAIN_EXCEPTION>
10075afc4:     	b	0x10075b6c4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1f68>
10075afc8:     	mov	x0, x25
10075afcc:     	bl	0x10249a758 <_MAKE_ITERATOR>
10075afd0:     	str	x0, [sp, #0x60]
10075afd4:     	ldr	x8, [x25]
10075afd8:     	subs	x8, x8, #0x1
10075afdc:     	str	x8, [x25]
10075afe0:     	b.ne	0x10075aff4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1898>
10075afe4:     	ldr	x8, [x25, #0x8]
10075afe8:     	ldr	x8, [x8, #0x30]
10075afec:     	mov	x0, x25
10075aff0:     	blr	x8
10075aff4:     	ldr	x8, [sp, #0x60]
10075aff8:     	cbz	x8, 0x10075a8ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1150>
10075affc:     	mov	x26, #0x0               ; =0
10075b000:     	mov	x22, #0x0               ; =0
10075b004:     	mov	x19, #0x0               ; =0
10075b008:     	ldr	x8, [sp, #0x60]
10075b00c:     	ldr	x8, [x8, #0x8]
10075b010:     	ldr	x8, [x8, #0xe0]
10075b014:     	cbz	x8, 0x10075bb2c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x23d0>
10075b018:     	ldr	x0, [sp, #0x60]
10075b01c:     	blr	x8
10075b020:     	cbz	x0, 0x10075bb3c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x23e0>
10075b024:     	mov	x21, x0
10075b028:     	cbz	x26, 0x10075b04c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x18f0>
10075b02c:     	ldr	x8, [x26]
10075b030:     	subs	x8, x8, #0x1
10075b034:     	str	x8, [x26]
10075b038:     	b.ne	0x10075b04c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x18f0>
10075b03c:     	ldr	x8, [x26, #0x8]
10075b040:     	ldr	x8, [x8, #0x30]
10075b044:     	mov	x0, x26
10075b048:     	blr	x8
10075b04c:     	mov	x0, x21
10075b050:     	bl	0x10249a858 <_MAKE_UNPACK_ITERATOR>
10075b054:     	cbz	x0, 0x10075b8c0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2164>
10075b058:     	mov	x25, x0
10075b05c:     	sub	x1, x29, #0xb0
10075b060:     	ldr	x0, [sp, #0xb8]
10075b064:     	mov	x2, x25
10075b068:     	mov	w3, #0x0                ; =0
10075b06c:     	mov	w4, #0x2                ; =2
10075b070:     	bl	0x100759344 <_UNPACK_NEXT>
10075b074:     	str	x0, [sp, #0x58]
10075b078:     	cbz	x0, 0x10075b8ec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2190>
10075b07c:     	sub	x1, x29, #0xb0
10075b080:     	ldr	x0, [sp, #0xb8]
10075b084:     	mov	x2, x25
10075b088:     	mov	w3, #0x1                ; =1
10075b08c:     	mov	w4, #0x2                ; =2
10075b090:     	bl	0x100759344 <_UNPACK_NEXT>
10075b094:     	mov	x20, x0
10075b098:     	cbz	x0, 0x10075b8f0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2194>
10075b09c:     	sub	x1, x29, #0xb0
10075b0a0:     	ldr	x0, [sp, #0xb8]
10075b0a4:     	mov	x2, x25
10075b0a8:     	mov	w3, #0x2                ; =2
10075b0ac:     	bl	0x1007593c0 <_UNPACK_ITERATOR_CHECK>
10075b0b0:     	tbz	w0, #0x0, 0x10075b8f0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2194>
10075b0b4:     	ldr	x8, [x25]
10075b0b8:     	subs	x8, x8, #0x1
10075b0bc:     	str	x8, [x25]
10075b0c0:     	b.ne	0x10075b0d4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1978>
10075b0c4:     	ldr	x8, [x25, #0x8]
10075b0c8:     	ldr	x8, [x8, #0x30]
10075b0cc:     	mov	x0, x25
10075b0d0:     	blr	x8
10075b0d4:     	ldr	x9, [sp, #0x58]
10075b0d8:     	ldr	x8, [x9]
10075b0dc:     	add	x8, x8, #0x1
10075b0e0:     	str	x8, [x9]
10075b0e4:     	cbz	x19, 0x10075b108 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x19ac>
10075b0e8:     	ldr	x8, [x19]
10075b0ec:     	subs	x8, x8, #0x1
10075b0f0:     	str	x8, [x19]
10075b0f4:     	b.ne	0x10075b108 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x19ac>
10075b0f8:     	ldr	x8, [x19, #0x8]
10075b0fc:     	ldr	x8, [x8, #0x30]
10075b100:     	mov	x0, x19
10075b104:     	blr	x8
10075b108:     	ldr	x9, [sp, #0x58]
10075b10c:     	ldr	x8, [x9]
10075b110:     	subs	x8, x8, #0x1
10075b114:     	str	x8, [x9]
10075b118:     	b.ne	0x10075b12c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x19d0>
10075b11c:     	ldr	x0, [sp, #0x58]
10075b120:     	ldr	x8, [x0, #0x8]
10075b124:     	ldr	x8, [x8, #0x30]
10075b128:     	blr	x8
10075b12c:     	ldr	x8, [x20]
10075b130:     	add	x8, x8, #0x1
10075b134:     	str	x8, [x20]
10075b138:     	cbz	x22, 0x10075b15c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1a00>
10075b13c:     	ldr	x8, [x22]
10075b140:     	subs	x8, x8, #0x1
10075b144:     	str	x8, [x22]
10075b148:     	b.ne	0x10075b15c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1a00>
10075b14c:     	mov	x0, x22
10075b150:     	ldr	x8, [x22, #0x8]
10075b154:     	ldr	x8, [x8, #0x30]
10075b158:     	blr	x8
10075b15c:     	ldr	x8, [x20]
10075b160:     	subs	x8, x8, #0x1
10075b164:     	str	x8, [x20]
10075b168:     	b.ne	0x10075b17c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1a20>
10075b16c:     	mov	x0, x20
10075b170:     	ldr	x8, [x20, #0x8]
10075b174:     	ldr	x8, [x8, #0x30]
10075b178:     	blr	x8
10075b17c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075b180:     	ldr	x2, [x8, #0xa68]
10075b184:     	ldr	x0, [sp, #0xb8]
10075b188:     	mov	x1, x20
10075b18c:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
10075b190:     	cbz	x0, 0x10075b8a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2144>
10075b194:     	mov	x25, x0
10075b198:     	ldr	x8, [sp, #0xa0]
10075b19c:     	ldr	x1, [x8, #0x10]
10075b1a0:     	cbz	x1, 0x10075b9a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x224c>
10075b1a4:     	mov	x0, x25
10075b1a8:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
10075b1ac:     	mov	x22, x0
10075b1b0:     	ldr	x8, [x25]
10075b1b4:     	subs	x8, x8, #0x1
10075b1b8:     	str	x8, [x25]
10075b1bc:     	b.ne	0x10075b1d0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1a74>
10075b1c0:     	ldr	x8, [x25, #0x8]
10075b1c4:     	ldr	x8, [x8, #0x30]
10075b1c8:     	mov	x0, x25
10075b1cc:     	blr	x8
10075b1d0:     	cmp	w22, #0x1
10075b1d4:     	b.ne	0x10075b2c4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1b68>
10075b1d8:     	ldr	x2, [x24, #0x1d0]
10075b1dc:     	ldr	x0, [sp, #0xb8]
10075b1e0:     	mov	x1, x20
10075b1e4:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
10075b1e8:     	cbz	x0, 0x10075b8a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2144>
10075b1ec:     	mov	x25, x0
10075b1f0:     	ldr	x1, [sp, #0xb0]
10075b1f4:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
10075b1f8:     	mov	x22, x0
10075b1fc:     	ldr	x8, [x25]
10075b200:     	subs	x8, x8, #0x1
10075b204:     	str	x8, [x25]
10075b208:     	b.ne	0x10075b21c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1ac0>
10075b20c:     	ldr	x8, [x25, #0x8]
10075b210:     	ldr	x8, [x8, #0x30]
10075b214:     	mov	x0, x25
10075b218:     	blr	x8
10075b21c:     	cmp	w22, #0x1
10075b220:     	b.ne	0x10075b2c4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1b68>
10075b224:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075b228:     	ldr	x2, [x8, #0xa70]
10075b22c:     	ldr	x0, [sp, #0xb8]
10075b230:     	mov	x1, x20
10075b234:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
10075b238:     	cbz	x0, 0x10075b8a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2144>
10075b23c:     	mov	x25, x0
10075b240:     	ldr	x1, [sp, #0x98]
10075b244:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
10075b248:     	mov	x22, x0
10075b24c:     	ldr	x8, [x25]
10075b250:     	subs	x8, x8, #0x1
10075b254:     	str	x8, [x25]
10075b258:     	b.ne	0x10075b26c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1b10>
10075b25c:     	ldr	x8, [x25, #0x8]
10075b260:     	ldr	x8, [x8, #0x30]
10075b264:     	mov	x0, x25
10075b268:     	blr	x8
10075b26c:     	cmp	w22, #0x1
10075b270:     	b.ne	0x10075b2c4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1b68>
10075b274:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075b278:     	ldr	x2, [x8, #0xa78]
10075b27c:     	ldr	x0, [sp, #0xb8]
10075b280:     	mov	x1, x20
10075b284:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
10075b288:     	cbz	x0, 0x10075b8a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2144>
10075b28c:     	mov	x25, x0
10075b290:     	ldr	x1, [sp, #0x88]
10075b294:     	bl	0x1025801dc <_RICH_COMPARE_EQ_NBOOL_OBJECT_TUPLE>
10075b298:     	mov	x22, x0
10075b29c:     	ldr	x8, [x25]
10075b2a0:     	subs	x8, x8, #0x1
10075b2a4:     	str	x8, [x25]
10075b2a8:     	b.ne	0x10075b2bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1b60>
10075b2ac:     	ldr	x8, [x25, #0x8]
10075b2b0:     	ldr	x8, [x8, #0x30]
10075b2b4:     	mov	x0, x25
10075b2b8:     	blr	x8
10075b2bc:     	cmp	w22, #0x1
10075b2c0:     	b.eq	0x10075b2f0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1b94>
10075b2c4:     	cmn	w22, #0x1
10075b2c8:     	b.eq	0x10075b8a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2144>
10075b2cc:     	cmp	w22, #0x1
10075b2d0:     	b.eq	0x10075b390 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1c34>
10075b2d4:     	ldr	x0, [sp, #0xb8]
10075b2d8:     	bl	0x10075cb48 <_CONSIDER_THREADING>
10075b2dc:     	mov	x26, x21
10075b2e0:     	mov	x22, x20
10075b2e4:     	ldr	x19, [sp, #0x58]
10075b2e8:     	tbnz	w0, #0x0, 0x10075b008 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x18ac>
10075b2ec:     	b	0x10075ba44 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x22e8>
10075b2f0:     	ldr	x2, [x24, #0x160]
10075b2f4:     	ldr	x0, [sp, #0xb8]
10075b2f8:     	mov	x1, x20
10075b2fc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075b300:     	cbz	x0, 0x10075b8a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2144>
10075b304:     	mov	x25, x0
10075b308:     	mov	w8, #0x18               ; =24
10075b30c:     	str	w8, [x23, #0x28]
10075b310:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075b314:     	ldr	x2, [x8, #0xa80]
10075b318:     	ldr	x0, [sp, #0xb8]
10075b31c:     	mov	x1, x25
10075b320:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10075b324:     	mov	x22, x0
10075b328:     	ldr	x8, [x25]
10075b32c:     	subs	x8, x8, #0x1
10075b330:     	str	x8, [x25]
10075b334:     	b.ne	0x10075b348 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1bec>
10075b338:     	ldr	x8, [x25, #0x8]
10075b33c:     	ldr	x8, [x8, #0x30]
10075b340:     	mov	x0, x25
10075b344:     	blr	x8
10075b348:     	cbz	x22, 0x10075b8a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2144>
10075b34c:     	mov	x0, x22
10075b350:     	bl	0x10075c8a0 <_CHECK_IF_TRUE>
10075b354:     	mov	x25, x0
10075b358:     	ldr	x8, [x22]
10075b35c:     	subs	x8, x8, #0x1
10075b360:     	str	x8, [x22]
10075b364:     	b.ne	0x10075b378 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1c1c>
10075b368:     	ldr	x8, [x22, #0x8]
10075b36c:     	ldr	x8, [x8, #0x30]
10075b370:     	mov	x0, x22
10075b374:     	blr	x8
10075b378:     	cmn	w25, #0x1
10075b37c:     	b.eq	0x10075b8a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2144>
10075b380:     	cmp	w25, #0x0
10075b384:     	cset	w22, eq
10075b388:     	cmp	w22, #0x1
10075b38c:     	b.ne	0x10075b2d4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1b78>
10075b390:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075b394:     	ldr	x22, [x8, #0xa88]
10075b398:     	mov	w0, #0x1                ; =1
10075b39c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10075b3a0:     	mov	x25, x0
10075b3a4:     	mov	x1, x22
10075b3a8:     	ldr	x2, [sp, #0x58]
10075b3ac:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10075b3b0:     	ldr	x8, [x21]
10075b3b4:     	subs	x8, x8, #0x1
10075b3b8:     	str	x8, [x21]
10075b3bc:     	b.ne	0x10075b3d0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1c74>
10075b3c0:     	ldr	x8, [x21, #0x8]
10075b3c4:     	ldr	x8, [x8, #0x30]
10075b3c8:     	mov	x0, x21
10075b3cc:     	blr	x8
10075b3d0:     	ldr	x9, [sp, #0x60]
10075b3d4:     	ldr	x8, [x9]
10075b3d8:     	subs	x8, x8, #0x1
10075b3dc:     	str	x8, [x9]
10075b3e0:     	b.ne	0x10075b3f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1c98>
10075b3e4:     	ldr	x0, [sp, #0x60]
10075b3e8:     	ldr	x8, [x0, #0x8]
10075b3ec:     	ldr	x8, [x8, #0x30]
10075b3f0:     	blr	x8
10075b3f4:     	mov	w8, #0x16               ; =22
10075b3f8:     	str	w8, [x23, #0x28]
10075b3fc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075b400:     	ldr	x2, [x8, #0xb10]
10075b404:     	ldr	x0, [sp, #0xb8]
10075b408:     	ldr	x1, [sp, #0x78]
10075b40c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10075b410:     	cbz	x0, 0x10075ba78 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x231c>
10075b414:     	ldr	x8, [x0]
10075b418:     	subs	x8, x8, #0x1
10075b41c:     	str	x8, [x0]
10075b420:     	b.eq	0x10075bab0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2354>
10075b424:     	ldr	x9, [sp, #0x80]
10075b428:     	ldr	x8, [x9]
10075b42c:     	subs	x8, x8, #0x1
10075b430:     	str	x8, [x9]
10075b434:     	b.eq	0x10075bad0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2374>
10075b438:     	ldr	x9, [sp, #0x68]
10075b43c:     	ldr	x8, [x9]
10075b440:     	subs	x8, x8, #0x1
10075b444:     	str	x8, [x9]
10075b448:     	b.eq	0x10075baf4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2398>
10075b44c:     	ldr	x9, [sp, #0x78]
10075b450:     	ldr	x8, [x9]
10075b454:     	subs	x8, x8, #0x1
10075b458:     	str	x8, [x9]
10075b45c:     	b.eq	0x10075bb18 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x23bc>
10075b460:     	mov	x21, #0x0               ; =0
10075b464:     	b	0x10075b62c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1ed0>
10075b468:     	ldr	x9, [sp, #0xb8]
10075b46c:     	ldr	q0, [x9, #0x60]
10075b470:     	stur	q0, [x29, #-0xb0]
10075b474:     	ldr	x8, [x9, #0x70]
10075b478:     	stur	x8, [x29, #-0xa0]
10075b47c:     	stp	xzr, xzr, [x9, #0x68]
10075b480:     	stur	xzr, [x9, #0x60]
10075b484:     	ldr	x8, [x25]
10075b488:     	subs	x8, x8, #0x1
10075b48c:     	str	x8, [x25]
10075b490:     	b.ne	0x10075b6c4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1f68>
10075b494:     	ldr	x8, [x25, #0x8]
10075b498:     	ldr	x8, [x8, #0x30]
10075b49c:     	mov	x0, x25
10075b4a0:     	blr	x8
10075b4a4:     	b	0x10075b6c4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1f68>
10075b4a8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10075b4ac:     	ldr	x8, [x25]
10075b4b0:     	subs	x8, x8, #0x1
10075b4b4:     	str	x8, [x25]
10075b4b8:     	b.ne	0x10075b4cc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1d70>
10075b4bc:     	ldr	x8, [x25, #0x8]
10075b4c0:     	ldr	x8, [x8, #0x30]
10075b4c4:     	mov	x0, x25
10075b4c8:     	blr	x8
10075b4cc:     	ldr	x8, [x24]
10075b4d0:     	subs	x8, x8, #0x1
10075b4d4:     	str	x8, [x24]
10075b4d8:     	b.ne	0x10075b4ec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1d90>
10075b4dc:     	ldr	x8, [x24, #0x8]
10075b4e0:     	ldr	x8, [x8, #0x30]
10075b4e4:     	mov	x0, x24
10075b4e8:     	blr	x8
10075b4ec:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075b4f0:     	ldr	x2, [x8, #0xb28]
10075b4f4:     	sub	x1, x29, #0xb0
10075b4f8:     	ldr	x0, [sp, #0xb8]
10075b4fc:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10075b500:     	ldur	x8, [x29, #-0xb0]
10075b504:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075b508:     	ldr	x9, [x9, #0x388]
10075b50c:     	cmp	x8, x9
10075b510:     	b.eq	0x10075b530 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1dd4>
10075b514:     	cbz	x8, 0x10075b530 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1dd4>
10075b518:     	sub	x8, x29, #0xb0
10075b51c:     	sub	x1, x29, #0xb0
10075b520:     	orr	x2, x8, #0x8
10075b524:     	add	x3, x8, #0x10
10075b528:     	ldr	x0, [sp, #0xb8]
10075b52c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10075b530:     	ldur	x1, [x29, #-0xa8]
10075b534:     	ldr	x8, [sp, #0xb8]
10075b538:     	ldr	x0, [x8, #0x140]
10075b53c:     	bl	0x10075ca78 <_CHAIN_EXCEPTION>
10075b540:     	mov	x22, #0x0               ; =0
10075b544:     	b	0x10075b6c4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1f68>
10075b548:     	ldr	x8, [x25, #0x8]
10075b54c:     	ldr	x8, [x8, #0x30]
10075b550:     	mov	x0, x25
10075b554:     	blr	x8
10075b558:     	ldr	x8, [x24]
10075b55c:     	subs	x8, x8, #0x1
10075b560:     	str	x8, [x24]
10075b564:     	b.ne	0x10075ae94 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1738>
10075b568:     	ldr	x8, [x24, #0x8]
10075b56c:     	ldr	x8, [x8, #0x30]
10075b570:     	mov	x0, x24
10075b574:     	blr	x8
10075b578:     	ldr	x8, [x26]
10075b57c:     	subs	x8, x8, #0x1
10075b580:     	str	x8, [x26]
10075b584:     	b.ne	0x10075aea4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1748>
10075b588:     	ldr	x8, [x26, #0x8]
10075b58c:     	ldr	x8, [x8, #0x30]
10075b590:     	mov	x0, x26
10075b594:     	blr	x8
10075b598:     	cbz	x20, 0x10075b6a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1f4c>
10075b59c:     	mov	w8, #0x24               ; =36
10075b5a0:     	str	w8, [x23, #0x28]
10075b5a4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075b5a8:     	ldr	x2, [x8, #0xb40]
10075b5ac:     	ldr	x0, [sp, #0xb8]
10075b5b0:     	mov	x1, x20
10075b5b4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10075b5b8:     	mov	x25, x0
10075b5bc:     	ldr	x8, [x20]
10075b5c0:     	subs	x8, x8, #0x1
10075b5c4:     	str	x8, [x20]
10075b5c8:     	b.ne	0x10075b5dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1e80>
10075b5cc:     	ldr	x8, [x20, #0x8]
10075b5d0:     	ldr	x8, [x8, #0x30]
10075b5d4:     	mov	x0, x20
10075b5d8:     	blr	x8
10075b5dc:     	cbz	x25, 0x10075b6a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1f4c>
10075b5e0:     	ldr	x8, [x25]
10075b5e4:     	subs	x8, x8, #0x1
10075b5e8:     	str	x8, [x25]
10075b5ec:     	b.ne	0x10075b600 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1ea4>
10075b5f0:     	ldr	x8, [x25, #0x8]
10075b5f4:     	ldr	x8, [x8, #0x30]
10075b5f8:     	mov	x0, x25
10075b5fc:     	blr	x8
10075b600:     	cbz	x21, 0x10075b6e0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1f84>
10075b604:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075b608:     	ldr	x23, [x8, #0xa88]
10075b60c:     	mov	w0, #0x1                ; =1
10075b610:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10075b614:     	mov	x25, x0
10075b618:     	mov	x1, x23
10075b61c:     	mov	x2, x21
10075b620:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10075b624:     	mov	x20, x22
10075b628:     	str	x19, [sp, #0x58]
10075b62c:     	ldr	x8, [sp, #0xb8]
10075b630:     	ldr	x0, [x8, #0x38]
10075b634:     	bl	0x10075868c <_popFrameStack>
10075b638:     	ldr	x9, [sp, #0xa0]
10075b63c:     	ldr	x8, [x9]
10075b640:     	subs	x8, x8, #0x1
10075b644:     	str	x8, [x9]
10075b648:     	b.eq	0x10075b750 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1ff4>
10075b64c:     	ldr	x9, [sp, #0xb0]
10075b650:     	ldr	x8, [x9]
10075b654:     	subs	x8, x8, #0x1
10075b658:     	str	x8, [x9]
10075b65c:     	b.eq	0x10075b774 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2018>
10075b660:     	ldr	x9, [sp, #0x90]
10075b664:     	ldr	x8, [x9]
10075b668:     	subs	x8, x8, #0x1
10075b66c:     	str	x8, [x9]
10075b670:     	b.eq	0x10075b798 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x203c>
10075b674:     	ldr	x9, [sp, #0x88]
10075b678:     	ldr	x8, [x9]
10075b67c:     	subs	x8, x8, #0x1
10075b680:     	str	x8, [x9]
10075b684:     	b.eq	0x10075b7bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2060>
10075b688:     	ldr	x9, [sp, #0x98]
10075b68c:     	ldr	x8, [x9]
10075b690:     	subs	x8, x8, #0x1
10075b694:     	str	x8, [x9]
10075b698:     	b.eq	0x10075b7e0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2084>
10075b69c:     	ldr	x8, [sp, #0x58]
10075b6a0:     	cbnz	x8, 0x10075b7f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x209c>
10075b6a4:     	b	0x10075b81c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x20c0>
10075b6a8:     	ldr	x9, [sp, #0xb8]
10075b6ac:     	ldr	q0, [x9, #0x60]
10075b6b0:     	stur	q0, [x29, #-0xb0]
10075b6b4:     	ldr	x8, [x9, #0x70]
10075b6b8:     	stur	x8, [x29, #-0xa0]
10075b6bc:     	stp	xzr, xzr, [x9, #0x68]
10075b6c0:     	stur	xzr, [x9, #0x60]
10075b6c4:     	mov	w25, #0x24              ; =36
10075b6c8:     	ldp	x10, x9, [sp, #0x88]
10075b6cc:     	ldr	x20, [sp, #0x70]
10075b6d0:     	ldr	x11, [sp, #0x98]
10075b6d4:     	mov	x28, x19
10075b6d8:     	mov	x12, x21
10075b6dc:     	b	0x100759a84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x328>
10075b6e0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075b6e4:     	ldr	x2, [x8, #0xb48]
10075b6e8:     	sub	x1, x29, #0xb0
10075b6ec:     	ldr	x0, [sp, #0xb8]
10075b6f0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10075b6f4:     	ldur	x8, [x29, #-0xb0]
10075b6f8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075b6fc:     	ldr	x9, [x9, #0x388]
10075b700:     	cmp	x8, x9
10075b704:     	b.eq	0x10075b724 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1fc8>
10075b708:     	cbz	x8, 0x10075b724 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1fc8>
10075b70c:     	sub	x8, x29, #0xb0
10075b710:     	sub	x1, x29, #0xb0
10075b714:     	orr	x2, x8, #0x8
10075b718:     	add	x3, x8, #0x10
10075b71c:     	ldr	x0, [sp, #0xb8]
10075b720:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10075b724:     	ldur	x1, [x29, #-0xa8]
10075b728:     	ldr	x8, [sp, #0xb8]
10075b72c:     	ldr	x0, [x8, #0x140]
10075b730:     	bl	0x10075ca78 <_CHAIN_EXCEPTION>
10075b734:     	mov	x12, #0x0               ; =0
10075b738:     	mov	w25, #0x25              ; =37
10075b73c:     	ldp	x10, x9, [sp, #0x88]
10075b740:     	ldr	x20, [sp, #0x70]
10075b744:     	ldr	x11, [sp, #0x98]
10075b748:     	mov	x28, x19
10075b74c:     	b	0x100759a84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x328>
10075b750:     	ldr	x0, [sp, #0xa0]
10075b754:     	ldr	x8, [x0, #0x8]
10075b758:     	ldr	x8, [x8, #0x30]
10075b75c:     	blr	x8
10075b760:     	ldr	x9, [sp, #0xb0]
10075b764:     	ldr	x8, [x9]
10075b768:     	subs	x8, x8, #0x1
10075b76c:     	str	x8, [x9]
10075b770:     	b.ne	0x10075b660 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1f04>
10075b774:     	ldr	x0, [sp, #0xb0]
10075b778:     	ldr	x8, [x0, #0x8]
10075b77c:     	ldr	x8, [x8, #0x30]
10075b780:     	blr	x8
10075b784:     	ldr	x9, [sp, #0x90]
10075b788:     	ldr	x8, [x9]
10075b78c:     	subs	x8, x8, #0x1
10075b790:     	str	x8, [x9]
10075b794:     	b.ne	0x10075b674 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1f18>
10075b798:     	ldr	x0, [sp, #0x90]
10075b79c:     	ldr	x8, [x0, #0x8]
10075b7a0:     	ldr	x8, [x8, #0x30]
10075b7a4:     	blr	x8
10075b7a8:     	ldr	x9, [sp, #0x88]
10075b7ac:     	ldr	x8, [x9]
10075b7b0:     	subs	x8, x8, #0x1
10075b7b4:     	str	x8, [x9]
10075b7b8:     	b.ne	0x10075b688 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1f2c>
10075b7bc:     	ldr	x0, [sp, #0x88]
10075b7c0:     	ldr	x8, [x0, #0x8]
10075b7c4:     	ldr	x8, [x8, #0x30]
10075b7c8:     	blr	x8
10075b7cc:     	ldr	x9, [sp, #0x98]
10075b7d0:     	ldr	x8, [x9]
10075b7d4:     	subs	x8, x8, #0x1
10075b7d8:     	str	x8, [x9]
10075b7dc:     	b.ne	0x10075b69c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1f40>
10075b7e0:     	ldr	x0, [sp, #0x98]
10075b7e4:     	ldr	x8, [x0, #0x8]
10075b7e8:     	ldr	x8, [x8, #0x30]
10075b7ec:     	blr	x8
10075b7f0:     	ldr	x8, [sp, #0x58]
10075b7f4:     	cbz	x8, 0x10075b81c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x20c0>
10075b7f8:     	ldr	x9, [sp, #0x58]
10075b7fc:     	ldr	x8, [x9]
10075b800:     	subs	x8, x8, #0x1
10075b804:     	str	x8, [x9]
10075b808:     	b.ne	0x10075b81c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x20c0>
10075b80c:     	ldr	x0, [sp, #0x58]
10075b810:     	ldr	x8, [x0, #0x8]
10075b814:     	ldr	x8, [x8, #0x30]
10075b818:     	blr	x8
10075b81c:     	ldr	x8, [x20]
10075b820:     	subs	x8, x8, #0x1
10075b824:     	str	x8, [x20]
10075b828:     	b.ne	0x10075b83c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x20e0>
10075b82c:     	ldr	x8, [x20, #0x8]
10075b830:     	ldr	x8, [x8, #0x30]
10075b834:     	mov	x0, x20
10075b838:     	blr	x8
10075b83c:     	cbz	x21, 0x10075b860 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2104>
10075b840:     	ldr	x8, [x21]
10075b844:     	subs	x8, x8, #0x1
10075b848:     	str	x8, [x21]
10075b84c:     	b.ne	0x10075b860 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2104>
10075b850:     	ldr	x8, [x21, #0x8]
10075b854:     	ldr	x8, [x8, #0x30]
10075b858:     	mov	x0, x21
10075b85c:     	blr	x8
10075b860:     	ldr	x9, [sp, #0x70]
10075b864:     	ldr	x8, [x9]
10075b868:     	subs	x8, x8, #0x1
10075b86c:     	str	x8, [x9]
10075b870:     	b.ne	0x10075b884 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2128>
10075b874:     	ldr	x0, [sp, #0x70]
10075b878:     	ldr	x8, [x0, #0x8]
10075b87c:     	ldr	x8, [x8, #0x30]
10075b880:     	blr	x8
10075b884:     	ldr	x19, [sp, #0xa8]
10075b888:     	ldr	x8, [x19]
10075b88c:     	subs	x8, x8, #0x1
10075b890:     	str	x8, [x19]
10075b894:     	mov	x0, x25
10075b898:     	b.ne	0x100759e1c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x6c0>
10075b89c:     	b	0x100759e04 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x6a8>
10075b8a0:     	ldr	x9, [sp, #0xb8]
10075b8a4:     	ldr	q0, [x9, #0x60]
10075b8a8:     	stur	q0, [x29, #-0xb0]
10075b8ac:     	ldr	x8, [x9, #0x70]
10075b8b0:     	stur	x8, [x29, #-0xa0]
10075b8b4:     	stp	xzr, xzr, [x9, #0x68]
10075b8b8:     	stur	xzr, [x9, #0x60]
10075b8bc:     	b	0x10075ba1c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x22c0>
10075b8c0:     	ldr	x9, [sp, #0xb8]
10075b8c4:     	ldr	q0, [x9, #0x60]
10075b8c8:     	stur	q0, [x29, #-0xb0]
10075b8cc:     	ldr	x8, [x9, #0x70]
10075b8d0:     	stur	x8, [x29, #-0xa0]
10075b8d4:     	stp	xzr, xzr, [x9, #0x68]
10075b8d8:     	stur	xzr, [x9, #0x60]
10075b8dc:     	stur	x8, [x29, #-0xe0]
10075b8e0:     	ldur	q0, [x29, #-0xb0]
10075b8e4:     	stur	q0, [x29, #-0xf0]
10075b8e8:     	b	0x10075b990 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2234>
10075b8ec:     	mov	x20, #0x0               ; =0
10075b8f0:     	ldur	q0, [x29, #-0xb0]
10075b8f4:     	stur	q0, [x29, #-0xd0]
10075b8f8:     	ldur	x8, [x29, #-0xa0]
10075b8fc:     	stur	x8, [x29, #-0xc0]
10075b900:     	stp	xzr, xzr, [x29, #-0xa8]
10075b904:     	stur	xzr, [x29, #-0xb0]
10075b908:     	ldr	x8, [x25]
10075b90c:     	subs	x8, x8, #0x1
10075b910:     	str	x8, [x25]
10075b914:     	b.ne	0x10075b928 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x21cc>
10075b918:     	ldr	x8, [x25, #0x8]
10075b91c:     	ldr	x8, [x8, #0x30]
10075b920:     	mov	x0, x25
10075b924:     	blr	x8
10075b928:     	ldur	q0, [x29, #-0xd0]
10075b92c:     	stur	q0, [x29, #-0xf0]
10075b930:     	ldur	x8, [x29, #-0xc0]
10075b934:     	stur	x8, [x29, #-0xe0]
10075b938:     	stp	xzr, xzr, [x29, #-0xa8]
10075b93c:     	stur	xzr, [x29, #-0xb0]
10075b940:     	ldr	x8, [sp, #0x58]
10075b944:     	cbz	x8, 0x10075b96c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2210>
10075b948:     	ldr	x9, [sp, #0x58]
10075b94c:     	ldr	x8, [x9]
10075b950:     	subs	x8, x8, #0x1
10075b954:     	str	x8, [x9]
10075b958:     	b.ne	0x10075b96c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2210>
10075b95c:     	ldr	x0, [sp, #0x58]
10075b960:     	ldr	x8, [x0, #0x8]
10075b964:     	ldr	x8, [x8, #0x30]
10075b968:     	blr	x8
10075b96c:     	cbz	x20, 0x10075b990 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2234>
10075b970:     	ldr	x8, [x20]
10075b974:     	subs	x8, x8, #0x1
10075b978:     	str	x8, [x20]
10075b97c:     	b.ne	0x10075b990 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2234>
10075b980:     	ldr	x8, [x20, #0x8]
10075b984:     	ldr	x8, [x8, #0x30]
10075b988:     	mov	x0, x20
10075b98c:     	blr	x8
10075b990:     	ldur	q0, [x29, #-0xf0]
10075b994:     	stur	q0, [x29, #-0xb0]
10075b998:     	ldur	x8, [x29, #-0xe0]
10075b99c:     	stur	x8, [x29, #-0xa0]
10075b9a0:     	mov	w25, #0x17              ; =23
10075b9a4:     	b	0x10075ba28 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x22cc>
10075b9a8:     	ldr	x8, [x25]
10075b9ac:     	subs	x8, x8, #0x1
10075b9b0:     	str	x8, [x25]
10075b9b4:     	b.ne	0x10075b9c8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x226c>
10075b9b8:     	ldr	x8, [x25, #0x8]
10075b9bc:     	ldr	x8, [x8, #0x30]
10075b9c0:     	mov	x0, x25
10075b9c4:     	blr	x8
10075b9c8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075b9cc:     	ldr	x2, [x8, #0xa68]
10075b9d0:     	sub	x1, x29, #0xb0
10075b9d4:     	ldr	x0, [sp, #0xb8]
10075b9d8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10075b9dc:     	ldur	x8, [x29, #-0xb0]
10075b9e0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075b9e4:     	ldr	x9, [x9, #0x388]
10075b9e8:     	cmp	x8, x9
10075b9ec:     	b.eq	0x10075ba0c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x22b0>
10075b9f0:     	cbz	x8, 0x10075ba0c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x22b0>
10075b9f4:     	sub	x8, x29, #0xb0
10075b9f8:     	sub	x1, x29, #0xb0
10075b9fc:     	orr	x2, x8, #0x8
10075ba00:     	add	x3, x8, #0x10
10075ba04:     	ldr	x0, [sp, #0xb8]
10075ba08:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10075ba0c:     	ldur	x1, [x29, #-0xa8]
10075ba10:     	ldr	x8, [sp, #0xb8]
10075ba14:     	ldr	x0, [x8, #0x140]
10075ba18:     	bl	0x10075ca78 <_CHAIN_EXCEPTION>
10075ba1c:     	mov	w25, #0x18              ; =24
10075ba20:     	mov	x22, x20
10075ba24:     	ldr	x19, [sp, #0x58]
10075ba28:     	ldur	q0, [x29, #-0xb0]
10075ba2c:     	str	q0, [sp, #0x140]
10075ba30:     	ldur	x8, [x29, #-0xa0]
10075ba34:     	str	x8, [sp, #0x150]
10075ba38:     	stp	xzr, xzr, [x29, #-0xa8]
10075ba3c:     	stur	xzr, [x29, #-0xb0]
10075ba40:     	b	0x10075bc8c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2530>
10075ba44:     	ldr	x9, [sp, #0xb8]
10075ba48:     	ldr	q0, [x9, #0x60]
10075ba4c:     	stur	q0, [x29, #-0xb0]
10075ba50:     	ldr	x8, [x9, #0x70]
10075ba54:     	stur	x8, [x29, #-0xa0]
10075ba58:     	stp	xzr, xzr, [x9, #0x68]
10075ba5c:     	stur	xzr, [x9, #0x60]
10075ba60:     	mov	w25, #0x17              ; =23
10075ba64:     	b	0x10075ba20 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x22c4>
10075ba68:     	mov	w25, #0x16              ; =22
10075ba6c:     	ldur	x8, [x29, #-0xa0]
10075ba70:     	cbnz	x8, 0x10075abe0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1484>
10075ba74:     	b	0x10075abf4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1498>
10075ba78:     	mov	x12, #0x0               ; =0
10075ba7c:     	ldr	x9, [sp, #0xb8]
10075ba80:     	ldr	q0, [x9, #0x60]
10075ba84:     	stur	q0, [x29, #-0xb0]
10075ba88:     	ldr	x8, [x9, #0x70]
10075ba8c:     	stur	x8, [x29, #-0xa0]
10075ba90:     	stp	xzr, xzr, [x9, #0x68]
10075ba94:     	stur	xzr, [x9, #0x60]
10075ba98:     	mov	w25, #0x16              ; =22
10075ba9c:     	ldr	x28, [sp, #0x58]
10075baa0:     	mov	x22, x20
10075baa4:     	ldp	x26, x20, [sp, #0x68]
10075baa8:     	ldp	x27, x10, [sp, #0x78]
10075baac:     	b	0x10075ac74 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1518>
10075bab0:     	ldr	x8, [x0, #0x8]
10075bab4:     	ldr	x8, [x8, #0x30]
10075bab8:     	blr	x8
10075babc:     	ldr	x9, [sp, #0x80]
10075bac0:     	ldr	x8, [x9]
10075bac4:     	subs	x8, x8, #0x1
10075bac8:     	str	x8, [x9]
10075bacc:     	b.ne	0x10075b438 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1cdc>
10075bad0:     	ldr	x0, [sp, #0x80]
10075bad4:     	ldr	x8, [x0, #0x8]
10075bad8:     	ldr	x8, [x8, #0x30]
10075badc:     	blr	x8
10075bae0:     	ldr	x9, [sp, #0x68]
10075bae4:     	ldr	x8, [x9]
10075bae8:     	subs	x8, x8, #0x1
10075baec:     	str	x8, [x9]
10075baf0:     	b.ne	0x10075b44c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1cf0>
10075baf4:     	ldr	x0, [sp, #0x68]
10075baf8:     	ldr	x8, [x0, #0x8]
10075bafc:     	ldr	x8, [x8, #0x30]
10075bb00:     	blr	x8
10075bb04:     	ldr	x9, [sp, #0x78]
10075bb08:     	ldr	x8, [x9]
10075bb0c:     	subs	x8, x8, #0x1
10075bb10:     	str	x8, [x9]
10075bb14:     	b.ne	0x10075b460 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1d04>
10075bb18:     	ldr	x0, [sp, #0x78]
10075bb1c:     	ldr	x8, [x0, #0x8]
10075bb20:     	ldr	x8, [x8, #0x30]
10075bb24:     	blr	x8
10075bb28:     	b	0x10075b460 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1d04>
10075bb2c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10075bb30:     	add	x0, x0, #0x9c7
10075bb34:     	ldr	x1, [sp, #0x60]
10075bb38:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10075bb3c:     	ldr	x0, [sp, #0xb8]
10075bb40:     	bl	0x10075c960 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10075bb44:     	tbz	w0, #0x0, 0x10075bc54 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x24f8>
10075bb48:     	cbz	x26, 0x10075bb6c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2410>
10075bb4c:     	ldr	x8, [x26]
10075bb50:     	subs	x8, x8, #0x1
10075bb54:     	str	x8, [x26]
10075bb58:     	b.ne	0x10075bb6c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2410>
10075bb5c:     	ldr	x8, [x26, #0x8]
10075bb60:     	ldr	x8, [x8, #0x30]
10075bb64:     	mov	x0, x26
10075bb68:     	blr	x8
10075bb6c:     	ldr	x9, [sp, #0x60]
10075bb70:     	ldr	x8, [x9]
10075bb74:     	subs	x8, x8, #0x1
10075bb78:     	str	x8, [x9]
10075bb7c:     	b.ne	0x10075bb90 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2434>
10075bb80:     	ldr	x0, [sp, #0x60]
10075bb84:     	ldr	x8, [x0, #0x8]
10075bb88:     	ldr	x8, [x8, #0x30]
10075bb8c:     	blr	x8
10075bb90:     	bl	0x10075c77c <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$require>
10075bb94:     	cbz	x0, 0x10075c1b8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2a5c>
10075bb98:     	mov	x20, x0
10075bb9c:     	ldr	x2, [x27, #0xa00]
10075bba0:     	ldr	x0, [sp, #0xb8]
10075bba4:     	ldr	x1, [sp, #0x70]
10075bba8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075bbac:     	cbz	x0, 0x10075bc2c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x24d0>
10075bbb0:     	mov	x25, x0
10075bbb4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075bbb8:     	ldr	x2, [x8, #0xa90]
10075bbbc:     	ldr	x0, [sp, #0xb8]
10075bbc0:     	mov	x1, x25
10075bbc4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075bbc8:     	mov	x26, x0
10075bbcc:     	ldr	x8, [x25]
10075bbd0:     	subs	x8, x8, #0x1
10075bbd4:     	str	x8, [x25]
10075bbd8:     	b.ne	0x10075bbec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2490>
10075bbdc:     	ldr	x8, [x25, #0x8]
10075bbe0:     	ldr	x8, [x8, #0x30]
10075bbe4:     	mov	x0, x25
10075bbe8:     	blr	x8
10075bbec:     	cbz	x26, 0x10075bc2c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x24d0>
10075bbf0:     	mov	w8, #0x1a               ; =26
10075bbf4:     	str	w8, [x23, #0x28]
10075bbf8:     	ldr	x0, [sp, #0xb8]
10075bbfc:     	mov	x1, x26
10075bc00:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10075bc04:     	mov	x25, x0
10075bc08:     	ldr	x8, [x26]
10075bc0c:     	subs	x8, x8, #0x1
10075bc10:     	str	x8, [x26]
10075bc14:     	b.ne	0x10075bc28 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x24cc>
10075bc18:     	ldr	x8, [x26, #0x8]
10075bc1c:     	ldr	x8, [x8, #0x30]
10075bc20:     	mov	x0, x26
10075bc24:     	blr	x8
10075bc28:     	cbnz	x25, 0x10075bce8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x258c>
10075bc2c:     	mov	x21, #0x0               ; =0
10075bc30:     	ldr	x9, [sp, #0xb8]
10075bc34:     	ldr	q0, [x9, #0x60]
10075bc38:     	stur	q0, [x29, #-0xb0]
10075bc3c:     	ldr	x8, [x9, #0x70]
10075bc40:     	stur	x8, [x29, #-0xa0]
10075bc44:     	stp	xzr, xzr, [x9, #0x68]
10075bc48:     	stur	xzr, [x9, #0x60]
10075bc4c:     	mov	w25, #0x1a              ; =26
10075bc50:     	b	0x10075aa74 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1318>
10075bc54:     	ldr	x9, [sp, #0xb8]
10075bc58:     	ldr	q0, [x9, #0x60]
10075bc5c:     	stur	q0, [x29, #-0xb0]
10075bc60:     	ldr	x8, [x9, #0x70]
10075bc64:     	stp	xzr, xzr, [x9, #0x68]
10075bc68:     	stur	xzr, [x9, #0x60]
10075bc6c:     	str	x8, [sp, #0x150]
10075bc70:     	ldur	q0, [x29, #-0xb0]
10075bc74:     	str	q0, [sp, #0x140]
10075bc78:     	stp	xzr, xzr, [x29, #-0xa8]
10075bc7c:     	stur	xzr, [x29, #-0xb0]
10075bc80:     	mov	w25, #0x17              ; =23
10075bc84:     	mov	x21, x26
10075bc88:     	cbz	x26, 0x10075bcac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2550>
10075bc8c:     	ldr	x8, [x21]
10075bc90:     	subs	x8, x8, #0x1
10075bc94:     	str	x8, [x21]
10075bc98:     	b.ne	0x10075bcac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2550>
10075bc9c:     	ldr	x8, [x21, #0x8]
10075bca0:     	ldr	x8, [x8, #0x30]
10075bca4:     	mov	x0, x21
10075bca8:     	blr	x8
10075bcac:     	ldr	x9, [sp, #0x60]
10075bcb0:     	ldr	x8, [x9]
10075bcb4:     	subs	x8, x8, #0x1
10075bcb8:     	str	x8, [x9]
10075bcbc:     	b.ne	0x10075bcd0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2574>
10075bcc0:     	ldr	x0, [sp, #0x60]
10075bcc4:     	ldr	x8, [x0, #0x8]
10075bcc8:     	ldr	x8, [x8, #0x30]
10075bccc:     	blr	x8
10075bcd0:     	mov	x21, #0x0               ; =0
10075bcd4:     	ldr	q0, [sp, #0x140]
10075bcd8:     	stur	q0, [x29, #-0xb0]
10075bcdc:     	ldr	x8, [sp, #0x150]
10075bce0:     	stur	x8, [x29, #-0xa0]
10075bce4:     	b	0x10075aa74 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1318>
10075bce8:     	mov	x0, x25
10075bcec:     	bl	0x10249a758 <_MAKE_ITERATOR>
10075bcf0:     	mov	x26, x0
10075bcf4:     	ldr	x8, [x25]
10075bcf8:     	subs	x8, x8, #0x1
10075bcfc:     	str	x8, [x25]
10075bd00:     	b.ne	0x10075bd14 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x25b8>
10075bd04:     	ldr	x8, [x25, #0x8]
10075bd08:     	ldr	x8, [x8, #0x30]
10075bd0c:     	mov	x0, x25
10075bd10:     	blr	x8
10075bd14:     	cbz	x26, 0x10075bc2c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x24d0>
10075bd18:     	ldr	x9, [sp, #0xa0]
10075bd1c:     	stur	x9, [x29, #-0x90]
10075bd20:     	ldr	x8, [x9]
10075bd24:     	add	x8, x8, #0x1
10075bd28:     	str	x8, [x9]
10075bd2c:     	mov	x0, x26
10075bd30:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
10075bd34:     	stur	x0, [x29, #-0x88]
10075bd38:     	sub	x0, x29, #0x90
10075bd3c:     	bl	0x10075ce4c <_MAKE_GENERATOR_backend$services$canvas_collaboration$upload_jobs$$$function__2_start$$$genexpr__1_genexpr>
10075bd40:     	mov	x25, x0
10075bd44:     	ldr	x8, [x26]
10075bd48:     	subs	x8, x8, #0x1
10075bd4c:     	str	x8, [x26]
10075bd50:     	b.ne	0x10075bd64 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2608>
10075bd54:     	ldr	x8, [x26, #0x8]
10075bd58:     	ldr	x8, [x8, #0x30]
10075bd5c:     	mov	x0, x26
10075bd60:     	blr	x8
10075bd64:     	ldr	x0, [sp, #0xb8]
10075bd68:     	mov	x1, x25
10075bd6c:     	bl	0x10256fca0 <_BUILTIN_SUM1>
10075bd70:     	mov	x26, x0
10075bd74:     	ldr	x8, [x25]
10075bd78:     	subs	x8, x8, #0x1
10075bd7c:     	str	x8, [x25]
10075bd80:     	b.ne	0x10075bd94 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2638>
10075bd84:     	ldr	x8, [x25, #0x8]
10075bd88:     	ldr	x8, [x8, #0x30]
10075bd8c:     	mov	x0, x25
10075bd90:     	blr	x8
10075bd94:     	cbz	x26, 0x10075bc2c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x24d0>
10075bd98:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075bd9c:     	ldr	x1, [x8, #0xa98]
10075bda0:     	mov	x0, x26
10075bda4:     	bl	0x102436590 <_RICH_COMPARE_LT_OBJECT_OBJECT_LONG>
10075bda8:     	mov	x21, x0
10075bdac:     	ldr	x8, [x26]
10075bdb0:     	subs	x8, x8, #0x1
10075bdb4:     	str	x8, [x26]
10075bdb8:     	b.ne	0x10075bdcc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2670>
10075bdbc:     	ldr	x8, [x26, #0x8]
10075bdc0:     	ldr	x8, [x8, #0x30]
10075bdc4:     	mov	x0, x26
10075bdc8:     	blr	x8
10075bdcc:     	cbz	x21, 0x10075bc30 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x24d4>
10075bdd0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075bdd4:     	add	x8, x8, #0xaa0
10075bdd8:     	ldr	x9, [x8, #0x10]
10075bddc:     	mov	w10, #0x1a              ; =26
10075bde0:     	str	w10, [x23, #0x28]
10075bde4:     	ldr	q0, [x8]
10075bde8:     	sub	x8, x29, #0xb0
10075bdec:     	stur	q0, [x8, #0x28]
10075bdf0:     	stur	x21, [x29, #-0x90]
10075bdf4:     	stur	x9, [x29, #-0x78]
10075bdf8:     	sub	x2, x29, #0x90
10075bdfc:     	ldr	x0, [sp, #0xb8]
10075be00:     	mov	x1, x20
10075be04:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10075be08:     	mov	x25, x0
10075be0c:     	ldr	x8, [x21]
10075be10:     	subs	x8, x8, #0x1
10075be14:     	str	x8, [x21]
10075be18:     	b.ne	0x10075be2c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x26d0>
10075be1c:     	ldr	x8, [x21, #0x8]
10075be20:     	ldr	x8, [x8, #0x30]
10075be24:     	mov	x0, x21
10075be28:     	blr	x8
10075be2c:     	cbz	x25, 0x10075bc2c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x24d0>
10075be30:     	ldr	x8, [x25]
10075be34:     	subs	x8, x8, #0x1
10075be38:     	str	x8, [x25]
10075be3c:     	b.ne	0x10075be50 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x26f4>
10075be40:     	ldr	x8, [x25, #0x8]
10075be44:     	ldr	x8, [x8, #0x30]
10075be48:     	mov	x0, x25
10075be4c:     	blr	x8
10075be50:     	ldr	x2, [x27, #0xa00]
10075be54:     	ldr	x0, [sp, #0xb8]
10075be58:     	ldr	x1, [sp, #0x70]
10075be5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075be60:     	cbz	x0, 0x10075c110 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x29b4>
10075be64:     	mov	x26, x0
10075be68:     	ldr	x0, [sp, #0xb8]
10075be6c:     	mov	x1, x26
10075be70:     	bl	0x102412794 <_MAKE_LIST>
10075be74:     	mov	x25, x0
10075be78:     	ldr	x8, [x26]
10075be7c:     	subs	x8, x8, #0x1
10075be80:     	str	x8, [x26]
10075be84:     	b.ne	0x10075be98 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x273c>
10075be88:     	ldr	x8, [x26, #0x8]
10075be8c:     	ldr	x8, [x8, #0x30]
10075be90:     	mov	x0, x26
10075be94:     	blr	x8
10075be98:     	cbz	x25, 0x10075c110 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x29b4>
10075be9c:     	mov	x0, x25
10075bea0:     	bl	0x100759260 <_MAKE_ITERATOR_INFALLIBLE>
10075bea4:     	str	x0, [sp, #0x60]
10075bea8:     	ldr	x8, [x25]
10075beac:     	subs	x8, x8, #0x1
10075beb0:     	str	x8, [x25]
10075beb4:     	b.ne	0x10075bec8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x276c>
10075beb8:     	ldr	x8, [x25, #0x8]
10075bebc:     	ldr	x8, [x8, #0x30]
10075bec0:     	mov	x0, x25
10075bec4:     	blr	x8
10075bec8:     	ldr	x8, [sp, #0x70]
10075becc:     	cbz	x8, 0x10075c138 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x29dc>
10075bed0:     	mov	x26, #0x0               ; =0
10075bed4:     	ldr	x0, [sp, #0x60]
10075bed8:     	ldr	x8, [x0, #0x8]
10075bedc:     	ldr	x8, [x8, #0xe0]
10075bee0:     	blr	x8
10075bee4:     	cbz	x0, 0x10075c234 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2ad8>
10075bee8:     	mov	x21, x0
10075beec:     	cbz	x26, 0x10075bf40 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x27e4>
10075bef0:     	ldr	x8, [x26]
10075bef4:     	subs	x8, x8, #0x1
10075bef8:     	str	x8, [x26]
10075befc:     	b.ne	0x10075bf10 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x27b4>
10075bf00:     	mov	x0, x26
10075bf04:     	ldr	x8, [x26, #0x8]
10075bf08:     	ldr	x8, [x8, #0x30]
10075bf0c:     	blr	x8
10075bf10:     	ldr	x8, [x21]
10075bf14:     	add	x8, x8, #0x1
10075bf18:     	str	x8, [x21]
10075bf1c:     	ldr	x8, [x26]
10075bf20:     	subs	x8, x8, #0x1
10075bf24:     	str	x8, [x26]
10075bf28:     	b.ne	0x10075bf4c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x27f0>
10075bf2c:     	ldr	x8, [x26, #0x8]
10075bf30:     	ldr	x8, [x8, #0x30]
10075bf34:     	mov	x0, x26
10075bf38:     	blr	x8
10075bf3c:     	b	0x10075bf4c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x27f0>
10075bf40:     	ldr	x8, [x21]
10075bf44:     	add	x8, x8, #0x1
10075bf48:     	str	x8, [x21]
10075bf4c:     	ldr	x2, [x27, #0xa00]
10075bf50:     	ldr	x0, [sp, #0xb8]
10075bf54:     	ldr	x1, [sp, #0x70]
10075bf58:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075bf5c:     	cbz	x0, 0x10075c210 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2ab4>
10075bf60:     	mov	x25, x0
10075bf64:     	ldr	x0, [sp, #0xb8]
10075bf68:     	mov	x1, x25
10075bf6c:     	bl	0x10256fa2c <_BUILTIN_LEN>
10075bf70:     	mov	x20, x0
10075bf74:     	ldr	x8, [x25]
10075bf78:     	subs	x8, x8, #0x1
10075bf7c:     	str	x8, [x25]
10075bf80:     	b.ne	0x10075bf94 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2838>
10075bf84:     	ldr	x8, [x25, #0x8]
10075bf88:     	ldr	x8, [x8, #0x30]
10075bf8c:     	mov	x0, x25
10075bf90:     	blr	x8
10075bf94:     	cbz	x20, 0x10075c210 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2ab4>
10075bf98:     	mov	x0, x20
10075bf9c:     	mov	w1, #0x80               ; =128
10075bfa0:     	bl	0x102437e6c <_RICH_COMPARE_LT_CBOOL_LONG_DIGIT>
10075bfa4:     	mov	x25, x0
10075bfa8:     	ldr	x8, [x20]
10075bfac:     	subs	x8, x8, #0x1
10075bfb0:     	str	x8, [x20]
10075bfb4:     	b.ne	0x10075bfc8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x286c>
10075bfb8:     	ldr	x8, [x20, #0x8]
10075bfbc:     	ldr	x8, [x8, #0x30]
10075bfc0:     	mov	x0, x20
10075bfc4:     	blr	x8
10075bfc8:     	tbnz	w25, #0x0, 0x10075c314 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2bb8>
10075bfcc:     	ldr	x2, [x27, #0xa00]
10075bfd0:     	ldr	x0, [sp, #0xb8]
10075bfd4:     	ldr	x1, [sp, #0x70]
10075bfd8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075bfdc:     	cbz	x0, 0x10075c1d8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2a7c>
10075bfe0:     	mov	x25, x0
10075bfe4:     	ldr	x0, [sp, #0xb8]
10075bfe8:     	mov	x1, x25
10075bfec:     	mov	x2, x21
10075bff0:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
10075bff4:     	mov	x20, x0
10075bff8:     	ldr	x8, [x25]
10075bffc:     	subs	x8, x8, #0x1
10075c000:     	str	x8, [x25]
10075c004:     	b.ne	0x10075c018 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x28bc>
10075c008:     	ldr	x8, [x25, #0x8]
10075c00c:     	ldr	x8, [x8, #0x30]
10075c010:     	mov	x0, x25
10075c014:     	blr	x8
10075c018:     	cbz	x20, 0x10075c1d8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2a7c>
10075c01c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075c020:     	ldr	x2, [x8, #0xac0]
10075c024:     	ldr	x0, [sp, #0xb8]
10075c028:     	mov	x1, x20
10075c02c:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
10075c030:     	mov	x26, x0
10075c034:     	ldr	x8, [x20]
10075c038:     	subs	x8, x8, #0x1
10075c03c:     	str	x8, [x20]
10075c040:     	b.ne	0x10075c054 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x28f8>
10075c044:     	ldr	x8, [x20, #0x8]
10075c048:     	ldr	x8, [x8, #0x30]
10075c04c:     	mov	x0, x20
10075c050:     	blr	x8
10075c054:     	cbz	x26, 0x10075c1d8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2a7c>
10075c058:     	mov	x0, x26
10075c05c:     	bl	0x10075c8a0 <_CHECK_IF_TRUE>
10075c060:     	cmn	w0, #0x1
10075c064:     	b.eq	0x10075c598 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2e3c>
10075c068:     	mov	x25, x0
10075c06c:     	ldr	x8, [x26]
10075c070:     	subs	x8, x8, #0x1
10075c074:     	str	x8, [x26]
10075c078:     	b.ne	0x10075c08c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2930>
10075c07c:     	ldr	x8, [x26, #0x8]
10075c080:     	ldr	x8, [x8, #0x30]
10075c084:     	mov	x0, x26
10075c088:     	blr	x8
10075c08c:     	cbz	w25, 0x10075c0dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2980>
10075c090:     	ldr	x2, [x27, #0xa00]
10075c094:     	ldr	x0, [sp, #0xb8]
10075c098:     	ldr	x1, [sp, #0x70]
10075c09c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075c0a0:     	cbz	x0, 0x10075c284 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2b28>
10075c0a4:     	mov	x25, x0
10075c0a8:     	mov	x1, x21
10075c0ac:     	bl	0x102592c40 <dyld_stub_binder+0x102592c40>
10075c0b0:     	mov	x20, x0
10075c0b4:     	ldr	x8, [x25]
10075c0b8:     	subs	x8, x8, #0x1
10075c0bc:     	str	x8, [x25]
10075c0c0:     	b.ne	0x10075c0d4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2978>
10075c0c4:     	ldr	x8, [x25, #0x8]
10075c0c8:     	ldr	x8, [x8, #0x30]
10075c0cc:     	mov	x0, x25
10075c0d0:     	blr	x8
10075c0d4:     	cmn	w20, #0x1
10075c0d8:     	b.eq	0x10075c284 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2b28>
10075c0dc:     	ldr	x0, [sp, #0xb8]
10075c0e0:     	bl	0x10075cb48 <_CONSIDER_THREADING>
10075c0e4:     	mov	x26, x21
10075c0e8:     	tbnz	w0, #0x0, 0x10075bed4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2778>
10075c0ec:     	ldr	x9, [sp, #0xb8]
10075c0f0:     	ldr	q0, [x9, #0x60]
10075c0f4:     	stur	q0, [x29, #-0xb0]
10075c0f8:     	ldr	x8, [x9, #0x70]
10075c0fc:     	stur	x8, [x29, #-0xa0]
10075c100:     	stp	xzr, xzr, [x9, #0x68]
10075c104:     	stur	xzr, [x9, #0x60]
10075c108:     	mov	w25, #0x1c              ; =28
10075c10c:     	b	0x10075c2a4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2b48>
10075c110:     	mov	x21, #0x0               ; =0
10075c114:     	ldr	x9, [sp, #0xb8]
10075c118:     	ldr	q0, [x9, #0x60]
10075c11c:     	stur	q0, [x29, #-0xb0]
10075c120:     	ldr	x8, [x9, #0x70]
10075c124:     	stur	x8, [x29, #-0xa0]
10075c128:     	stp	xzr, xzr, [x9, #0x68]
10075c12c:     	stur	xzr, [x9, #0x60]
10075c130:     	mov	w25, #0x1c              ; =28
10075c134:     	b	0x10075aa74 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1318>
10075c138:     	ldr	x0, [sp, #0x60]
10075c13c:     	ldr	x8, [x0, #0x8]
10075c140:     	ldr	x8, [x8, #0xe0]
10075c144:     	blr	x8
10075c148:     	cbz	x0, 0x10075c1fc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2aa0>
10075c14c:     	mov	x21, x0
10075c150:     	ldr	x8, [x21]
10075c154:     	add	x8, x8, #0x1
10075c158:     	str	x8, [x21]
10075c15c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075c160:     	ldr	x2, [x8, #0xab8]
10075c164:     	sub	x1, x29, #0xb0
10075c168:     	ldr	x0, [sp, #0xb8]
10075c16c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10075c170:     	ldur	x8, [x29, #-0xb0]
10075c174:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075c178:     	ldr	x9, [x9, #0x388]
10075c17c:     	cmp	x8, x9
10075c180:     	b.eq	0x10075c1a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2a44>
10075c184:     	cbz	x8, 0x10075c1a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2a44>
10075c188:     	sub	x8, x29, #0xb0
10075c18c:     	sub	x1, x29, #0xb0
10075c190:     	orr	x2, x8, #0x8
10075c194:     	add	x3, x8, #0x10
10075c198:     	ldr	x0, [sp, #0xb8]
10075c19c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10075c1a0:     	ldur	x1, [x29, #-0xa8]
10075c1a4:     	ldr	x8, [sp, #0xb8]
10075c1a8:     	ldr	x0, [x8, #0x140]
10075c1ac:     	bl	0x10075ca78 <_CHAIN_EXCEPTION>
10075c1b0:     	mov	w25, #0x1d              ; =29
10075c1b4:     	b	0x10075c2a4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2b48>
10075c1b8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075c1bc:     	ldr	x2, [x8, #0xa10]
10075c1c0:     	sub	x1, x29, #0xb0
10075c1c4:     	ldr	x0, [sp, #0xb8]
10075c1c8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10075c1cc:     	mov	x21, #0x0               ; =0
10075c1d0:     	mov	w25, #0x1a              ; =26
10075c1d4:     	b	0x10075aa74 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1318>
10075c1d8:     	ldr	x9, [sp, #0xb8]
10075c1dc:     	ldr	q0, [x9, #0x60]
10075c1e0:     	stur	q0, [x29, #-0xb0]
10075c1e4:     	ldr	x8, [x9, #0x70]
10075c1e8:     	stur	x8, [x29, #-0xa0]
10075c1ec:     	stp	xzr, xzr, [x9, #0x68]
10075c1f0:     	stur	xzr, [x9, #0x60]
10075c1f4:     	mov	w25, #0x1f              ; =31
10075c1f8:     	b	0x10075c2a4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2b48>
10075c1fc:     	ldr	x0, [sp, #0xb8]
10075c200:     	bl	0x10075c960 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10075c204:     	mov	x26, #0x0               ; =0
10075c208:     	tbnz	w0, #0x0, 0x10075c338 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2bdc>
10075c20c:     	b	0x10075c248 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2aec>
10075c210:     	ldr	x9, [sp, #0xb8]
10075c214:     	ldr	q0, [x9, #0x60]
10075c218:     	stur	q0, [x29, #-0xb0]
10075c21c:     	ldr	x8, [x9, #0x70]
10075c220:     	stur	x8, [x29, #-0xa0]
10075c224:     	stp	xzr, xzr, [x9, #0x68]
10075c228:     	stur	xzr, [x9, #0x60]
10075c22c:     	mov	w25, #0x1d              ; =29
10075c230:     	b	0x10075c2a4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2b48>
10075c234:     	ldr	x0, [sp, #0xb8]
10075c238:     	bl	0x10075c960 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10075c23c:     	tbz	w0, #0x0, 0x10075c248 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2aec>
10075c240:     	cbnz	x26, 0x10075c318 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2bbc>
10075c244:     	b	0x10075c338 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2bdc>
10075c248:     	ldr	x9, [sp, #0xb8]
10075c24c:     	ldr	q0, [x9, #0x60]
10075c250:     	stur	q0, [x29, #-0xb0]
10075c254:     	ldr	x8, [x9, #0x70]
10075c258:     	stp	xzr, xzr, [x9, #0x68]
10075c25c:     	stur	xzr, [x9, #0x60]
10075c260:     	stur	x8, [x29, #-0xc0]
10075c264:     	ldur	q0, [x29, #-0xb0]
10075c268:     	stur	q0, [x29, #-0xd0]
10075c26c:     	stp	xzr, xzr, [x29, #-0xa8]
10075c270:     	stur	xzr, [x29, #-0xb0]
10075c274:     	mov	w25, #0x1c              ; =28
10075c278:     	cbz	x26, 0x10075c630 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2ed4>
10075c27c:     	mov	x21, x26
10075c280:     	b	0x10075c2bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2b60>
10075c284:     	ldr	x9, [sp, #0xb8]
10075c288:     	ldr	q0, [x9, #0x60]
10075c28c:     	stur	q0, [x29, #-0xb0]
10075c290:     	ldr	x8, [x9, #0x70]
10075c294:     	stur	x8, [x29, #-0xa0]
10075c298:     	stp	xzr, xzr, [x9, #0x68]
10075c29c:     	stur	xzr, [x9, #0x60]
10075c2a0:     	mov	w25, #0x20              ; =32
10075c2a4:     	ldur	q0, [x29, #-0xb0]
10075c2a8:     	stur	q0, [x29, #-0xd0]
10075c2ac:     	ldur	x8, [x29, #-0xa0]
10075c2b0:     	stur	x8, [x29, #-0xc0]
10075c2b4:     	stp	xzr, xzr, [x29, #-0xa8]
10075c2b8:     	stur	xzr, [x29, #-0xb0]
10075c2bc:     	ldr	x8, [x21]
10075c2c0:     	subs	x8, x8, #0x1
10075c2c4:     	str	x8, [x21]
10075c2c8:     	b.ne	0x10075c2dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2b80>
10075c2cc:     	mov	x0, x21
10075c2d0:     	ldr	x8, [x21, #0x8]
10075c2d4:     	ldr	x8, [x8, #0x30]
10075c2d8:     	blr	x8
10075c2dc:     	ldr	x9, [sp, #0x60]
10075c2e0:     	ldr	x8, [x9]
10075c2e4:     	subs	x8, x8, #0x1
10075c2e8:     	str	x8, [x9]
10075c2ec:     	b.ne	0x10075c300 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2ba4>
10075c2f0:     	ldr	x0, [sp, #0x60]
10075c2f4:     	ldr	x8, [x0, #0x8]
10075c2f8:     	ldr	x8, [x8, #0x30]
10075c2fc:     	blr	x8
10075c300:     	ldur	q0, [x29, #-0xd0]
10075c304:     	stur	q0, [x29, #-0xb0]
10075c308:     	ldur	x8, [x29, #-0xc0]
10075c30c:     	stur	x8, [x29, #-0xa0]
10075c310:     	b	0x10075aa74 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1318>
10075c314:     	mov	x26, x21
10075c318:     	ldr	x8, [x26]
10075c31c:     	subs	x8, x8, #0x1
10075c320:     	str	x8, [x26]
10075c324:     	b.ne	0x10075c338 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2bdc>
10075c328:     	mov	x0, x26
10075c32c:     	ldr	x8, [x26, #0x8]
10075c330:     	ldr	x8, [x8, #0x30]
10075c334:     	blr	x8
10075c338:     	ldr	x9, [sp, #0x60]
10075c33c:     	ldr	x8, [x9]
10075c340:     	subs	x8, x8, #0x1
10075c344:     	str	x8, [x9]
10075c348:     	b.ne	0x10075c35c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2c00>
10075c34c:     	ldr	x0, [sp, #0x60]
10075c350:     	ldr	x8, [x0, #0x8]
10075c354:     	ldr	x8, [x8, #0x30]
10075c358:     	blr	x8
10075c35c:     	bl	0x10075ce80 <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$secrets>
10075c360:     	cbz	x0, 0x10075c728 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2fcc>
10075c364:     	mov	x1, x0
10075c368:     	mov	w8, #0x21               ; =33
10075c36c:     	str	w8, [x23, #0x28]
10075c370:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075c374:     	add	x8, x8, #0xad0
10075c378:     	ldp	x2, x8, [x8]
10075c37c:     	ldr	x3, [x8, #0x18]
10075c380:     	ldr	x0, [sp, #0xb8]
10075c384:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10075c388:     	cbz	x0, 0x10075c570 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2e14>
10075c38c:     	mov	x21, x0
10075c390:     	cbz	x26, 0x10075c3b4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2c58>
10075c394:     	ldr	x8, [x26]
10075c398:     	subs	x8, x8, #0x1
10075c39c:     	str	x8, [x26]
10075c3a0:     	b.ne	0x10075c3b4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2c58>
10075c3a4:     	ldr	x8, [x26, #0x8]
10075c3a8:     	ldr	x8, [x8, #0x30]
10075c3ac:     	mov	x0, x26
10075c3b0:     	blr	x8
10075c3b4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075c3b8:     	ldr	x26, [x8, #0xa68]
10075c3bc:     	ldr	x8, [sp, #0xa0]
10075c3c0:     	ldr	x25, [x8, #0x10]
10075c3c4:     	cbz	x25, 0x10075c5d8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2e7c>
10075c3c8:     	mov	w0, #0x9                ; =9
10075c3cc:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10075c3d0:     	mov	x20, x0
10075c3d4:     	mov	x1, x26
10075c3d8:     	mov	x2, x25
10075c3dc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10075c3e0:     	ldr	x1, [x24, #0x1d0]
10075c3e4:     	mov	x0, x20
10075c3e8:     	ldr	x2, [sp, #0xb0]
10075c3ec:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10075c3f0:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
10075c3f4:     	add	x25, x25, #0xa70
10075c3f8:     	ldr	x1, [x25]
10075c3fc:     	mov	x0, x20
10075c400:     	ldr	x2, [sp, #0x98]
10075c404:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10075c408:     	ldr	x1, [x25, #0x8]
10075c40c:     	mov	x0, x20
10075c410:     	ldr	x2, [sp, #0x88]
10075c414:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10075c418:     	ldr	x1, [x25, #0x50]
10075c41c:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075c420:     	ldr	x2, [x2, #0x380]
10075c424:     	mov	x0, x20
10075c428:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10075c42c:     	ldr	x1, [x25, #0x70]
10075c430:     	ldr	x2, [x24, #0x10]
10075c434:     	mov	x0, x20
10075c438:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10075c43c:     	ldr	x1, [x25, #0x78]
10075c440:     	ldr	x2, [x24, #0x10]
10075c444:     	mov	x0, x20
10075c448:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10075c44c:     	ldp	x1, x2, [x25, #0x80]
10075c450:     	mov	x0, x20
10075c454:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10075c458:     	ldr	x24, [x25, #0x90]
10075c45c:     	bl	0x100759554 <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$threading>
10075c460:     	cbz	x0, 0x10075c740 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2fe4>
10075c464:     	mov	x1, x0
10075c468:     	mov	w8, #0x22               ; =34
10075c46c:     	str	w8, [x23, #0x28]
10075c470:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075c474:     	ldr	x2, [x8, #0xb08]
10075c478:     	ldr	x0, [sp, #0xb8]
10075c47c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10075c480:     	cbz	x0, 0x10075c64c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2ef0>
10075c484:     	mov	x25, x0
10075c488:     	mov	x0, x20
10075c48c:     	mov	x1, x24
10075c490:     	mov	x2, x25
10075c494:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10075c498:     	ldr	x8, [x25]
10075c49c:     	subs	x8, x8, #0x1
10075c4a0:     	str	x8, [x25]
10075c4a4:     	b.ne	0x10075c4b8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2d5c>
10075c4a8:     	ldr	x8, [x25, #0x8]
10075c4ac:     	ldr	x8, [x8, #0x30]
10075c4b0:     	mov	x0, x25
10075c4b4:     	blr	x8
10075c4b8:     	cbz	x22, 0x10075c4dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2d80>
10075c4bc:     	ldr	x8, [x22]
10075c4c0:     	subs	x8, x8, #0x1
10075c4c4:     	str	x8, [x22]
10075c4c8:     	b.ne	0x10075c4dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2d80>
10075c4cc:     	mov	x0, x22
10075c4d0:     	ldr	x8, [x22, #0x8]
10075c4d4:     	ldr	x8, [x8, #0x30]
10075c4d8:     	blr	x8
10075c4dc:     	ldr	x8, [sp, #0x70]
10075c4e0:     	cbz	x8, 0x10075c6a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2f44>
10075c4e4:     	ldr	x2, [x27, #0xa00]
10075c4e8:     	ldr	x0, [sp, #0xb8]
10075c4ec:     	ldr	x1, [sp, #0x70]
10075c4f0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075c4f4:     	cbz	x0, 0x10075c680 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2f24>
10075c4f8:     	mov	x22, x0
10075c4fc:     	ldr	x0, [sp, #0xb8]
10075c500:     	mov	x1, x22
10075c504:     	mov	x2, x21
10075c508:     	mov	x3, x20
10075c50c:     	bl	0x10075cfa4 <_SET_SUBSCRIPT>
10075c510:     	mov	x25, x0
10075c514:     	ldr	x8, [x22]
10075c518:     	subs	x8, x8, #0x1
10075c51c:     	str	x8, [x22]
10075c520:     	b.ne	0x10075c534 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2dd8>
10075c524:     	ldr	x8, [x22, #0x8]
10075c528:     	ldr	x8, [x8, #0x30]
10075c52c:     	mov	x0, x22
10075c530:     	blr	x8
10075c534:     	tbz	w25, #0x0, 0x10075c680 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2f24>
10075c538:     	mov	w8, #0x16               ; =22
10075c53c:     	str	w8, [x23, #0x28]
10075c540:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075c544:     	ldr	x2, [x8, #0xb10]
10075c548:     	ldr	x0, [sp, #0xb8]
10075c54c:     	ldr	x1, [sp, #0x78]
10075c550:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10075c554:     	cbz	x0, 0x10075c700 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2fa4>
10075c558:     	ldr	x8, [x0]
10075c55c:     	mov	x22, x20
10075c560:     	subs	x8, x8, #0x1
10075c564:     	str	x8, [x0]
10075c568:     	b.ne	0x10075ad94 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1638>
10075c56c:     	b	0x10075ad88 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x162c>
10075c570:     	ldr	x9, [sp, #0xb8]
10075c574:     	ldr	q0, [x9, #0x60]
10075c578:     	stur	q0, [x29, #-0xb0]
10075c57c:     	ldr	x8, [x9, #0x70]
10075c580:     	stur	x8, [x29, #-0xa0]
10075c584:     	stp	xzr, xzr, [x9, #0x68]
10075c588:     	stur	xzr, [x9, #0x60]
10075c58c:     	mov	w25, #0x21              ; =33
10075c590:     	mov	x21, x26
10075c594:     	b	0x10075aa74 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1318>
10075c598:     	ldr	x9, [sp, #0xb8]
10075c59c:     	ldr	q0, [x9, #0x60]
10075c5a0:     	stur	q0, [x29, #-0xb0]
10075c5a4:     	ldr	x8, [x9, #0x70]
10075c5a8:     	stur	x8, [x29, #-0xa0]
10075c5ac:     	stp	xzr, xzr, [x9, #0x68]
10075c5b0:     	stur	xzr, [x9, #0x60]
10075c5b4:     	ldr	x8, [x26]
10075c5b8:     	subs	x8, x8, #0x1
10075c5bc:     	str	x8, [x26]
10075c5c0:     	b.ne	0x10075c1f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2a98>
10075c5c4:     	ldr	x8, [x26, #0x8]
10075c5c8:     	ldr	x8, [x8, #0x30]
10075c5cc:     	mov	x0, x26
10075c5d0:     	blr	x8
10075c5d4:     	b	0x10075c1f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2a98>
10075c5d8:     	sub	x1, x29, #0xb0
10075c5dc:     	ldr	x0, [sp, #0xb8]
10075c5e0:     	mov	x2, x26
10075c5e4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10075c5e8:     	ldur	x8, [x29, #-0xb0]
10075c5ec:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075c5f0:     	ldr	x9, [x9, #0x388]
10075c5f4:     	cmp	x8, x9
10075c5f8:     	b.eq	0x10075c618 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2ebc>
10075c5fc:     	cbz	x8, 0x10075c618 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2ebc>
10075c600:     	sub	x8, x29, #0xb0
10075c604:     	sub	x1, x29, #0xb0
10075c608:     	orr	x2, x8, #0x8
10075c60c:     	add	x3, x8, #0x10
10075c610:     	ldr	x0, [sp, #0xb8]
10075c614:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10075c618:     	ldur	x1, [x29, #-0xa8]
10075c61c:     	ldr	x8, [sp, #0xb8]
10075c620:     	ldr	x0, [x8, #0x140]
10075c624:     	bl	0x10075ca78 <_CHAIN_EXCEPTION>
10075c628:     	mov	w25, #0x22              ; =34
10075c62c:     	b	0x10075aa74 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1318>
10075c630:     	mov	x21, #0x0               ; =0
10075c634:     	ldr	x9, [sp, #0x60]
10075c638:     	ldr	x8, [x9]
10075c63c:     	subs	x8, x8, #0x1
10075c640:     	str	x8, [x9]
10075c644:     	b.ne	0x10075c300 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2ba4>
10075c648:     	b	0x10075c2f0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2b94>
10075c64c:     	ldr	x9, [sp, #0xb8]
10075c650:     	ldr	q0, [x9, #0x60]
10075c654:     	stur	q0, [x29, #-0xb0]
10075c658:     	ldr	x8, [x9, #0x70]
10075c65c:     	stur	x8, [x29, #-0xa0]
10075c660:     	stp	xzr, xzr, [x9, #0x68]
10075c664:     	stur	xzr, [x9, #0x60]
10075c668:     	ldr	x8, [x20]
10075c66c:     	subs	x8, x8, #0x1
10075c670:     	str	x8, [x20]
10075c674:     	b.eq	0x10075c764 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x3008>
10075c678:     	mov	w25, #0x22              ; =34
10075c67c:     	b	0x10075aa74 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1318>
10075c680:     	ldr	x9, [sp, #0xb8]
10075c684:     	ldr	q0, [x9, #0x60]
10075c688:     	stur	q0, [x29, #-0xb0]
10075c68c:     	ldr	x8, [x9, #0x70]
10075c690:     	stur	x8, [x29, #-0xa0]
10075c694:     	stp	xzr, xzr, [x9, #0x68]
10075c698:     	stur	xzr, [x9, #0x60]
10075c69c:     	b	0x10075c6f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2f98>
10075c6a0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075c6a4:     	ldr	x2, [x8, #0xab8]
10075c6a8:     	sub	x1, x29, #0xb0
10075c6ac:     	ldr	x0, [sp, #0xb8]
10075c6b0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10075c6b4:     	ldur	x8, [x29, #-0xb0]
10075c6b8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075c6bc:     	ldr	x9, [x9, #0x388]
10075c6c0:     	cmp	x8, x9
10075c6c4:     	b.eq	0x10075c6e4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2f88>
10075c6c8:     	cbz	x8, 0x10075c6e4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2f88>
10075c6cc:     	sub	x8, x29, #0xb0
10075c6d0:     	sub	x1, x29, #0xb0
10075c6d4:     	orr	x2, x8, #0x8
10075c6d8:     	add	x3, x8, #0x10
10075c6dc:     	ldr	x0, [sp, #0xb8]
10075c6e0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10075c6e4:     	ldur	x1, [x29, #-0xa8]
10075c6e8:     	ldr	x8, [sp, #0xb8]
10075c6ec:     	ldr	x0, [x8, #0x140]
10075c6f0:     	bl	0x10075ca78 <_CHAIN_EXCEPTION>
10075c6f4:     	mov	w25, #0x23              ; =35
10075c6f8:     	mov	x22, x20
10075c6fc:     	b	0x10075aa74 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1318>
10075c700:     	ldr	x9, [sp, #0xb8]
10075c704:     	ldr	q0, [x9, #0x60]
10075c708:     	stur	q0, [x29, #-0xb0]
10075c70c:     	ldr	x8, [x9, #0x70]
10075c710:     	stur	x8, [x29, #-0xa0]
10075c714:     	stp	xzr, xzr, [x9, #0x68]
10075c718:     	stur	xzr, [x9, #0x60]
10075c71c:     	mov	w25, #0x16              ; =22
10075c720:     	mov	x22, x20
10075c724:     	b	0x10075ac64 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1508>
10075c728:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075c72c:     	ldr	x2, [x8, #0xac8]
10075c730:     	sub	x1, x29, #0xb0
10075c734:     	ldr	x0, [sp, #0xb8]
10075c738:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10075c73c:     	b	0x10075c58c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2e30>
10075c740:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075c744:     	ldr	x2, [x8, #0x9e8]
10075c748:     	sub	x1, x29, #0xb0
10075c74c:     	ldr	x0, [sp, #0xb8]
10075c750:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10075c754:     	ldr	x8, [x20]
10075c758:     	subs	x8, x8, #0x1
10075c75c:     	str	x8, [x20]
10075c760:     	b.ne	0x10075c678 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x2f1c>
10075c764:     	ldr	x8, [x20, #0x8]
10075c768:     	ldr	x8, [x8, #0x30]
10075c76c:     	mov	x0, x20
10075c770:     	blr	x8
10075c774:     	mov	w25, #0x22              ; =34
10075c778:     	b	0x10075aa74 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__2_start+0x1318>

000000010075dfe4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run>:
10075dfe4:     	stp	x28, x27, [sp, #-0x60]!
10075dfe8:     	stp	x26, x25, [sp, #0x10]
10075dfec:     	stp	x24, x23, [sp, #0x20]
10075dff0:     	stp	x22, x21, [sp, #0x30]
10075dff4:     	stp	x20, x19, [sp, #0x40]
10075dff8:     	stp	x29, x30, [sp, #0x50]
10075dffc:     	add	x29, sp, #0x50
10075e000:     	sub	sp, sp, #0x2a0
10075e004:     	mov	x21, x0
10075e008:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075e00c:     	ldr	x8, [x8, #0x10]
10075e010:     	ldr	x8, [x8]
10075e014:     	stur	x8, [x29, #-0x68]
10075e018:     	ldp	x25, x19, [x2]
10075e01c:     	stp	xzr, xzr, [x29, #-0xc0]
10075e020:     	stur	xzr, [x29, #-0xb0]
10075e024:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075e028:     	ldr	x22, [x8, #0x990]
10075e02c:     	cbz	x22, 0x10075e06c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x88>
10075e030:     	ldr	x8, [x22]
10075e034:     	cmp	x8, #0x2
10075e038:     	b.lt	0x10075e048 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x64>
10075e03c:     	sub	x8, x8, #0x1
10075e040:     	str	x8, [x22]
10075e044:     	b	0x10075e06c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x88>
10075e048:     	ldr	x9, [x22, #0x10]
10075e04c:     	cbz	x9, 0x10075e094 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xb0>
10075e050:     	subs	x8, x8, #0x1
10075e054:     	str	x8, [x22]
10075e058:     	b.ne	0x10075e06c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x88>
10075e05c:     	ldr	x8, [x22, #0x8]
10075e060:     	ldr	x8, [x8, #0x30]
10075e064:     	mov	x0, x22
10075e068:     	blr	x8
10075e06c:     	adrp	x20, 0x102600000 <__MergedGlobals.136+0xa38>
10075e070:     	add	x20, x20, #0x948
10075e074:     	ldr	x1, [x20]
10075e078:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10075e07c:     	ldr	x2, [x8, #0xa20]
10075e080:     	mov	x0, x21
10075e084:     	mov	w3, #0x78               ; =120
10075e088:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10075e08c:     	mov	x22, x0
10075e090:     	str	x0, [x20, #0x48]
10075e094:     	ldr	x9, [x21, #0x38]
10075e098:     	add	x10, x22, #0x58
10075e09c:     	ldr	x8, [x9, #0x8]
10075e0a0:     	str	x8, [x22, #0x88]
10075e0a4:     	str	x10, [x9, #0x8]
10075e0a8:     	cbz	x8, 0x10075e0f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x110>
10075e0ac:     	ldrb	w9, [x8, #0x45]
10075e0b0:     	cmp	w9, #0x1
10075e0b4:     	b.eq	0x10075e0d4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xf0>
10075e0b8:     	ldr	x9, [x8, #0x38]
10075e0bc:     	ldr	x10, [x8, #0x20]
10075e0c0:     	ldrsw	x11, [x10, #0xa8]
10075e0c4:     	add	x10, x10, x11, lsl #1
10075e0c8:     	add	x10, x10, #0xb8
10075e0cc:     	cmp	x9, x10
10075e0d0:     	b.lo	0x10075e0f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x110>
10075e0d4:     	ldr	x9, [x22, #0x80]
10075e0d8:     	cbz	x9, 0x10075e0f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x110>
10075e0dc:     	ldr	x8, [x8, #0x28]
10075e0e0:     	str	x8, [x9, #0x10]
10075e0e4:     	cbz	x8, 0x10075e0f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x110>
10075e0e8:     	ldr	x9, [x8]
10075e0ec:     	add	x9, x9, #0x1
10075e0f0:     	str	x9, [x8]
10075e0f4:     	str	wzr, [x22, #0x40]
10075e0f8:     	ldr	x8, [x22]
10075e0fc:     	add	x8, x8, #0x1
10075e100:     	str	x8, [x22]
10075e104:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10075e108:     	add	x28, x28, #0xf78
10075e10c:     	ldr	x2, [x28, #0x1d0]
10075e110:     	mov	x0, x21
10075e114:     	mov	x1, x19
10075e118:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
10075e11c:     	cbz	x0, 0x10075e7bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x7d8>
10075e120:     	mov	x20, x0
10075e124:     	mov	x0, x21
10075e128:     	mov	w1, #0x3                ; =3
10075e12c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10075e130:     	mov	x23, x0
10075e134:     	str	x20, [x0, #0x18]
10075e138:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075e13c:     	ldr	x2, [x8, #0xa68]
10075e140:     	mov	x0, x21
10075e144:     	mov	x1, x19
10075e148:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
10075e14c:     	cbz	x0, 0x10075e780 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x79c>
10075e150:     	str	x0, [x23, #0x20]
10075e154:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075e158:     	ldr	x2, [x8, #0xa70]
10075e15c:     	mov	x0, x21
10075e160:     	mov	x1, x19
10075e164:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
10075e168:     	cbz	x0, 0x10075e780 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x79c>
10075e16c:     	str	x0, [x23, #0x28]
10075e170:     	ldr	x8, [x23, #0x8]
10075e174:     	ldr	x8, [x8, #0xd8]
10075e178:     	cbz	x8, 0x10075eb74 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xb90>
10075e17c:     	mov	x0, x23
10075e180:     	blr	x8
10075e184:     	mov	x20, x0
10075e188:     	ldr	x8, [x23]
10075e18c:     	subs	x8, x8, #0x1
10075e190:     	str	x8, [x23]
10075e194:     	b.ne	0x10075e1a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1c4>
10075e198:     	ldr	x8, [x23, #0x8]
10075e19c:     	ldr	x8, [x8, #0x30]
10075e1a0:     	mov	x0, x23
10075e1a4:     	blr	x8
10075e1a8:     	ldr	x8, [x20, #0x8]
10075e1ac:     	ldr	x8, [x8, #0xe0]
10075e1b0:     	mov	x0, x20
10075e1b4:     	blr	x8
10075e1b8:     	mov	x24, x0
10075e1bc:     	cbz	x0, 0x10075f788 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x17a4>
10075e1c0:     	ldr	x8, [x20, #0x8]
10075e1c4:     	ldr	x8, [x8, #0xe0]
10075e1c8:     	mov	x0, x20
10075e1cc:     	blr	x8
10075e1d0:     	cbz	x0, 0x10075f7a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x17bc>
10075e1d4:     	mov	x23, x0
10075e1d8:     	ldr	x8, [x20, #0x8]
10075e1dc:     	ldr	x8, [x8, #0xe0]
10075e1e0:     	mov	x0, x20
10075e1e4:     	blr	x8
10075e1e8:     	cbz	x0, 0x10075f7b8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x17d4>
10075e1ec:     	mov	x27, x0
10075e1f0:     	sub	x1, x29, #0xc0
10075e1f4:     	mov	x0, x21
10075e1f8:     	mov	x2, x20
10075e1fc:     	mov	w3, #0x3                ; =3
10075e200:     	bl	0x1007593c0 <_UNPACK_ITERATOR_CHECK>
10075e204:     	tbz	w0, #0x0, 0x10075f7d8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x17f4>
10075e208:     	ldr	x8, [x20]
10075e20c:     	subs	x8, x8, #0x1
10075e210:     	str	x8, [x20]
10075e214:     	b.eq	0x10075f4d0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x14ec>
10075e218:     	ldr	x8, [x24]
10075e21c:     	cbz	x8, 0x10075f4e8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1504>
10075e220:     	ldr	x8, [x23]
10075e224:     	cbz	x8, 0x10075f500 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x151c>
10075e228:     	ldr	x8, [x27]
10075e22c:     	cbz	x8, 0x10075f518 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1534>
10075e230:     	str	x23, [sp, #0xc0]
10075e234:     	mov	x0, x21
10075e238:     	mov	x1, x24
10075e23c:     	mov	x2, #0x0                ; =0
10075e240:     	mov	x3, #0x0                ; =0
10075e244:     	bl	0x102410218 <_OS_STAT>
10075e248:     	str	x0, [sp, #0xb8]
10075e24c:     	str	x24, [sp, #0xc8]
10075e250:     	cbz	x0, 0x10075f52c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1548>
10075e254:     	bl	0x100761ad0 <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$source_mime>
10075e258:     	cbz	x0, 0x10075f914 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1930>
10075e25c:     	mov	x1, x0
10075e260:     	mov	w8, #0x2b               ; =43
10075e264:     	str	w8, [x22, #0x28]
10075e268:     	mov	x0, x21
10075e26c:     	mov	x2, x24
10075e270:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10075e274:     	cbz	x0, 0x10075f59c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x15b8>
10075e278:     	str	x0, [sp, #0xd0]
10075e27c:     	str	x27, [sp, #0xb0]
10075e280:     	bl	0x100761bf4 <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$validate_media>
10075e284:     	cbz	x0, 0x10075f9a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x19c4>
10075e288:     	mov	x23, x0
10075e28c:     	adrp	x27, 0x102600000 <__MergedGlobals.136+0xa38>
10075e290:     	ldr	x2, [x27, #0xa30]
10075e294:     	mov	x0, x21
10075e298:     	ldr	x1, [sp, #0xb8]
10075e29c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075e2a0:     	cbz	x0, 0x10075f568 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1584>
10075e2a4:     	mov	x20, x0
10075e2a8:     	mov	w8, #0x2c               ; =44
10075e2ac:     	str	w8, [x22, #0x28]
10075e2b0:     	ldr	x8, [sp, #0xd0]
10075e2b4:     	stp	x0, x8, [x29, #-0xa0]
10075e2b8:     	sub	x2, x29, #0xa0
10075e2bc:     	mov	x0, x21
10075e2c0:     	mov	x1, x23
10075e2c4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10075e2c8:     	ldr	x8, [x20]
10075e2cc:     	subs	x8, x8, #0x1
10075e2d0:     	str	x8, [x20]
10075e2d4:     	b.ne	0x10075e2f0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x30c>
10075e2d8:     	ldr	x8, [x20, #0x8]
10075e2dc:     	ldr	x8, [x8, #0x30]
10075e2e0:     	mov	x23, x0
10075e2e4:     	mov	x0, x20
10075e2e8:     	blr	x8
10075e2ec:     	mov	x0, x23
10075e2f0:     	cbz	x0, 0x10075f568 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1584>
10075e2f4:     	ldr	x8, [x0]
10075e2f8:     	subs	x8, x8, #0x1
10075e2fc:     	str	x8, [x0]
10075e300:     	b.ne	0x10075e310 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x32c>
10075e304:     	ldr	x8, [x0, #0x8]
10075e308:     	ldr	x8, [x8, #0x30]
10075e30c:     	blr	x8
10075e310:     	ldr	x2, [x27, #0xa30]
10075e314:     	mov	x0, x21
10075e318:     	ldr	x1, [sp, #0xb8]
10075e31c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075e320:     	cbz	x0, 0x10075f5d8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x15f4>
10075e324:     	mov	x20, x0
10075e328:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075e32c:     	ldr	x2, [x8, #0xae8]
10075e330:     	mov	x0, x21
10075e334:     	mov	x1, x19
10075e338:     	mov	x3, x20
10075e33c:     	bl	0x10075cfa4 <_SET_SUBSCRIPT>
10075e340:     	mov	x23, x0
10075e344:     	ldr	x8, [x20]
10075e348:     	subs	x8, x8, #0x1
10075e34c:     	str	x8, [x20]
10075e350:     	b.ne	0x10075e364 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x380>
10075e354:     	ldr	x8, [x20, #0x8]
10075e358:     	ldr	x8, [x8, #0x30]
10075e35c:     	mov	x0, x20
10075e360:     	blr	x8
10075e364:     	tbz	w23, #0x0, 0x10075f5d8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x15f4>
10075e368:     	bl	0x100761d18 <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$file_hash>
10075e36c:     	cbz	x0, 0x1007603b8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x23d4>
10075e370:     	mov	x1, x0
10075e374:     	mov	w8, #0x2e               ; =46
10075e378:     	str	w8, [x22, #0x28]
10075e37c:     	mov	x0, x21
10075e380:     	ldr	x2, [sp, #0xc8]
10075e384:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10075e388:     	str	x0, [sp, #0x108]
10075e38c:     	cbz	x0, 0x10075f610 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x162c>
10075e390:     	bl	0x10075c77c <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$require>
10075e394:     	cbz	x0, 0x1007603e8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2404>
10075e398:     	mov	x20, x0
10075e39c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075e3a0:     	ldr	x2, [x8, #0xb00]
10075e3a4:     	mov	x0, x21
10075e3a8:     	mov	x1, x19
10075e3ac:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
10075e3b0:     	mov	x24, x0
10075e3b4:     	cbz	x0, 0x10075f658 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1674>
10075e3b8:     	mov	w8, #0x2f               ; =47
10075e3bc:     	str	w8, [x22, #0x28]
10075e3c0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075e3c4:     	ldr	x2, [x8, #0xb78]
10075e3c8:     	mov	x0, x21
10075e3cc:     	mov	x1, x24
10075e3d0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10075e3d4:     	mov	x23, x0
10075e3d8:     	ldr	x8, [x24]
10075e3dc:     	subs	x8, x8, #0x1
10075e3e0:     	str	x8, [x24]
10075e3e4:     	b.ne	0x10075e3f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x414>
10075e3e8:     	ldr	x8, [x24, #0x8]
10075e3ec:     	ldr	x8, [x8, #0x30]
10075e3f0:     	mov	x0, x24
10075e3f4:     	blr	x8
10075e3f8:     	cbz	x23, 0x10075f644 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1660>
10075e3fc:     	mov	x0, x23
10075e400:     	bl	0x10075c8a0 <_CHECK_IF_TRUE>
10075e404:     	ldr	x8, [x23]
10075e408:     	subs	x8, x8, #0x1
10075e40c:     	str	x8, [x23]
10075e410:     	b.ne	0x10075e42c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x448>
10075e414:     	ldr	x8, [x23, #0x8]
10075e418:     	ldr	x8, [x8, #0x30]
10075e41c:     	mov	x24, x0
10075e420:     	mov	x0, x23
10075e424:     	blr	x8
10075e428:     	mov	x0, x24
10075e42c:     	cmn	w0, #0x1
10075e430:     	b.eq	0x10075f644 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1660>
10075e434:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075e438:     	ldr	x8, [x8, #0x380]
10075e43c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075e440:     	ldr	x9, [x9, #0x3a0]
10075e444:     	sub	x11, x29, #0xa0
10075e448:     	cmp	w0, #0x0
10075e44c:     	csel	x8, x9, x8, eq
10075e450:     	adrp	x12, 0x102600000 <__MergedGlobals.136+0xa38>
10075e454:     	add	x12, x12, #0xb80
10075e458:     	ldr	x9, [x12, #0x10]
10075e45c:     	mov	w10, #0x2f              ; =47
10075e460:     	str	w10, [x22, #0x28]
10075e464:     	ldr	q0, [x12]
10075e468:     	stur	q0, [x11, #0x8]
10075e46c:     	stur	x8, [x29, #-0xa0]
10075e470:     	stur	x9, [x29, #-0x88]
10075e474:     	sub	x2, x29, #0xa0
10075e478:     	mov	x0, x21
10075e47c:     	mov	x1, x20
10075e480:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10075e484:     	cbz	x0, 0x10075f644 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1660>
10075e488:     	ldr	x8, [x0]
10075e48c:     	subs	x8, x8, #0x1
10075e490:     	str	x8, [x0]
10075e494:     	b.ne	0x10075e4a4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x4c0>
10075e498:     	ldr	x8, [x0, #0x8]
10075e49c:     	ldr	x8, [x8, #0x30]
10075e4a0:     	blr	x8
10075e4a4:     	mov	x0, x21
10075e4a8:     	mov	w1, #0x4                ; =4
10075e4ac:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10075e4b0:     	mov	x20, x0
10075e4b4:     	ldr	x9, [sp, #0xb0]
10075e4b8:     	ldr	x8, [x9]
10075e4bc:     	add	x8, x8, #0x1
10075e4c0:     	str	x8, [x9]
10075e4c4:     	str	x9, [x0, #0x18]
10075e4c8:     	adrp	x26, 0x102600000 <__MergedGlobals.136+0xa38>
10075e4cc:     	add	x26, x26, #0xa30
10075e4d0:     	ldr	x23, [x26, #0x168]
10075e4d4:     	mov	w0, #0x1                ; =1
10075e4d8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10075e4dc:     	mov	x24, x0
10075e4e0:     	mov	x1, x23
10075e4e4:     	ldr	x2, [sp, #0x108]
10075e4e8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10075e4ec:     	str	x24, [x20, #0x20]
10075e4f0:     	ldr	x24, [x26, #0xb8]
10075e4f4:     	ldr	x2, [x26]
10075e4f8:     	mov	x0, x21
10075e4fc:     	ldr	x1, [sp, #0xb8]
10075e500:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075e504:     	cbz	x0, 0x10075f684 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x16a0>
10075e508:     	mov	x23, x0
10075e50c:     	str	x25, [sp, #0xa8]
10075e510:     	mov	w0, #0x1                ; =1
10075e514:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10075e518:     	mov	x25, x0
10075e51c:     	mov	x1, x24
10075e520:     	mov	x2, x23
10075e524:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10075e528:     	ldr	x8, [x23]
10075e52c:     	subs	x8, x8, #0x1
10075e530:     	str	x8, [x23]
10075e534:     	b.ne	0x10075e548 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x564>
10075e538:     	ldr	x8, [x23, #0x8]
10075e53c:     	ldr	x8, [x8, #0x30]
10075e540:     	mov	x0, x23
10075e544:     	blr	x8
10075e548:     	str	x25, [x20, #0x28]
10075e54c:     	adrp	x26, 0x102600000 <__MergedGlobals.136+0xa38>
10075e550:     	ldr	x23, [x26, #0xba0]
10075e554:     	mov	w0, #0x1                ; =1
10075e558:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10075e55c:     	mov	x24, x0
10075e560:     	mov	x1, x23
10075e564:     	ldr	x2, [sp, #0xd0]
10075e568:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10075e56c:     	str	x24, [x20, #0x30]
10075e570:     	stur	x20, [x29, #-0xa0]
10075e574:     	sub	x1, x29, #0xa0
10075e578:     	mov	x0, x21
10075e57c:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
10075e580:     	mov	x24, x0
10075e584:     	cbz	x0, 0x10075f758 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1774>
10075e588:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075e58c:     	ldr	x2, [x8, #0x9d8]
10075e590:     	mov	x0, x21
10075e594:     	ldr	x25, [sp, #0xa8]
10075e598:     	mov	x1, x25
10075e59c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075e5a0:     	cbz	x0, 0x10075f898 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x18b4>
10075e5a4:     	mov	x23, x0
10075e5a8:     	mov	x0, x21
10075e5ac:     	mov	w1, #0x2                ; =2
10075e5b0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10075e5b4:     	mov	x20, x0
10075e5b8:     	ldr	x8, [x24]
10075e5bc:     	add	x8, x8, #0x1
10075e5c0:     	str	x8, [x24]
10075e5c4:     	str	x24, [sp, #0x100]
10075e5c8:     	str	x24, [x0, #0x18]
10075e5cc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075e5d0:     	ldr	x1, [x8, #0xba8]
10075e5d4:     	mov	x0, x21
10075e5d8:     	bl	0x10240e0dc <_DICT_COPY>
10075e5dc:     	str	x0, [x20, #0x20]
10075e5e0:     	stur	x20, [x29, #-0xa0]
10075e5e4:     	sub	x1, x29, #0xa0
10075e5e8:     	mov	x0, x21
10075e5ec:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
10075e5f0:     	cbz	x0, 0x10075f8c4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x18e0>
10075e5f4:     	mov	x24, x0
10075e5f8:     	mov	w8, #0x31               ; =49
10075e5fc:     	mov	x20, x22
10075e600:     	str	w8, [x22, #0x28]
10075e604:     	ldr	x8, [sp, #0xc0]
10075e608:     	stp	x8, x0, [x29, #-0xa0]
10075e60c:     	sub	x2, x29, #0xa0
10075e610:     	mov	x0, x21
10075e614:     	mov	x1, x23
10075e618:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10075e61c:     	str	x0, [sp, #0xf8]
10075e620:     	ldr	x8, [x23]
10075e624:     	subs	x8, x8, #0x1
10075e628:     	str	x8, [x23]
10075e62c:     	b.eq	0x10075f944 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1960>
10075e630:     	ldr	x8, [x24]
10075e634:     	subs	x8, x8, #0x1
10075e638:     	str	x8, [x24]
10075e63c:     	b.eq	0x10075f964 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1980>
10075e640:     	ldr	x1, [sp, #0xf8]
10075e644:     	cbz	x1, 0x10075f97c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1998>
10075e648:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075e64c:     	ldr	x2, [x8, #0xae0]
10075e650:     	mov	x0, x21
10075e654:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
10075e658:     	str	x0, [sp, #0xf0]
10075e65c:     	cbz	x0, 0x10075f9d4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x19f0>
10075e660:     	bl	0x10075c77c <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$require>
10075e664:     	cbz	x0, 0x1007605bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x25d8>
10075e668:     	mov	x24, x0
10075e66c:     	ldr	x1, [sp, #0xf0]
10075e670:     	ldr	x8, [x1]
10075e674:     	add	x8, x8, #0x1
10075e678:     	str	x8, [x1]
10075e67c:     	ldr	x0, [x28, #0x10]
10075e680:     	bl	0x10243412c <_RICH_COMPARE_LE_OBJECT_LONG_OBJECT>
10075e684:     	mov	x23, x0
10075e688:     	cbz	x0, 0x10075e6ec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x708>
10075e68c:     	mov	x0, x23
10075e690:     	bl	0x10075c8a0 <_CHECK_IF_TRUE>
10075e694:     	cbz	w0, 0x10075fa0c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a28>
10075e698:     	cmn	w0, #0x1
10075e69c:     	b.eq	0x10075e6ec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x708>
10075e6a0:     	ldr	x2, [x27, #0xa30]
10075e6a4:     	mov	x0, x21
10075e6a8:     	ldr	x1, [sp, #0xb8]
10075e6ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075e6b0:     	cbz	x0, 0x10075e6ec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x708>
10075e6b4:     	mov	x25, x0
10075e6b8:     	ldr	x0, [sp, #0xf0]
10075e6bc:     	mov	x1, x25
10075e6c0:     	bl	0x1024330e4 <_RICH_COMPARE_LE_OBJECT_OBJECT_OBJECT>
10075e6c4:     	mov	x22, x0
10075e6c8:     	ldr	x8, [x25]
10075e6cc:     	subs	x8, x8, #0x1
10075e6d0:     	str	x8, [x25]
10075e6d4:     	b.ne	0x10075e6e8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x704>
10075e6d8:     	ldr	x8, [x25, #0x8]
10075e6dc:     	ldr	x8, [x8, #0x30]
10075e6e0:     	mov	x0, x25
10075e6e4:     	blr	x8
10075e6e8:     	cbnz	x22, 0x10075fa1c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a38>
10075e6ec:     	mov	x8, x21
10075e6f0:     	ldr	x11, [x8, #0x60]!
10075e6f4:     	ldp	x9, x10, [x21, #0x68]
10075e6f8:     	stp	xzr, xzr, [x8, #0x8]
10075e6fc:     	str	xzr, [x8]
10075e700:     	stur	x10, [x29, #-0x90]
10075e704:     	stp	x11, x9, [x29, #-0xc0]
10075e708:     	ldur	q0, [x29, #-0xc0]
10075e70c:     	stur	q0, [x29, #-0xa0]
10075e710:     	stp	xzr, xzr, [x29, #-0xb8]
10075e714:     	stur	xzr, [x29, #-0xc0]
10075e718:     	ldr	x9, [sp, #0xf0]
10075e71c:     	ldr	x8, [x9]
10075e720:     	subs	x8, x8, #0x1
10075e724:     	str	x8, [x9]
10075e728:     	b.ne	0x10075e73c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x758>
10075e72c:     	ldr	x0, [sp, #0xf0]
10075e730:     	ldr	x8, [x0, #0x8]
10075e734:     	ldr	x8, [x8, #0x30]
10075e738:     	blr	x8
10075e73c:     	cbz	x23, 0x10075e760 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x77c>
10075e740:     	ldr	x8, [x23]
10075e744:     	subs	x8, x8, #0x1
10075e748:     	str	x8, [x23]
10075e74c:     	b.ne	0x10075e760 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x77c>
10075e750:     	ldr	x8, [x23, #0x8]
10075e754:     	ldr	x8, [x8, #0x30]
10075e758:     	mov	x0, x23
10075e75c:     	blr	x8
10075e760:     	stp	xzr, xzr, [sp, #0xd8]
10075e764:     	str	xzr, [sp, #0xe8]
10075e768:     	ldur	q0, [x29, #-0xa0]
10075e76c:     	stur	q0, [x29, #-0xc0]
10075e770:     	ldur	x8, [x29, #-0x90]
10075e774:     	stur	x8, [x29, #-0xb0]
10075e778:     	mov	w23, #0x33              ; =51
10075e77c:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
10075e780:     	ldr	q0, [x21, #0x60]
10075e784:     	stur	q0, [x29, #-0xc0]
10075e788:     	ldr	x8, [x21, #0x70]
10075e78c:     	stur	x8, [x29, #-0xb0]
10075e790:     	stp	xzr, xzr, [x21, #0x68]
10075e794:     	str	xzr, [x21, #0x60]
10075e798:     	ldr	x8, [x23]
10075e79c:     	subs	x8, x8, #0x1
10075e7a0:     	str	x8, [x23]
10075e7a4:     	b.ne	0x10075e7d4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x7f0>
10075e7a8:     	ldr	x8, [x23, #0x8]
10075e7ac:     	ldr	x8, [x8, #0x30]
10075e7b0:     	mov	x0, x23
10075e7b4:     	blr	x8
10075e7b8:     	b	0x10075e7d4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x7f0>
10075e7bc:     	ldr	q0, [x21, #0x60]
10075e7c0:     	stur	q0, [x29, #-0xc0]
10075e7c4:     	ldr	x8, [x21, #0x70]
10075e7c8:     	stur	x8, [x29, #-0xb0]
10075e7cc:     	stp	xzr, xzr, [x21, #0x68]
10075e7d0:     	str	xzr, [x21, #0x60]
10075e7d4:     	ldur	q0, [x29, #-0xc0]
10075e7d8:     	stur	q0, [x29, #-0xe0]
10075e7dc:     	ldur	x8, [x29, #-0xb0]
10075e7e0:     	stur	x8, [x29, #-0xd0]
10075e7e4:     	stp	xzr, xzr, [sp, #0xd8]
10075e7e8:     	stp	xzr, xzr, [sp, #0xe8]
10075e7ec:     	str	xzr, [sp, #0xf8]
10075e7f0:     	mov	x24, #0x0               ; =0
10075e7f4:     	str	xzr, [sp, #0x108]
10075e7f8:     	stp	xzr, xzr, [sp, #0xc8]
10075e7fc:     	mov	x28, #0x0               ; =0
10075e800:     	mov	x27, #0x0               ; =0
10075e804:     	str	xzr, [sp, #0xc0]
10075e808:     	ldur	q0, [x29, #-0xe0]
10075e80c:     	stur	q0, [x29, #-0xc0]
10075e810:     	ldur	x8, [x29, #-0xd0]
10075e814:     	stur	x8, [x29, #-0xb0]
10075e818:     	mov	w23, #0x29              ; =41
10075e81c:     	ldur	q0, [x29, #-0xc0]
10075e820:     	str	q0, [sp, #0x1b0]
10075e824:     	ldur	x8, [x29, #-0xb0]
10075e828:     	str	x8, [sp, #0x1c0]
10075e82c:     	stp	xzr, xzr, [x29, #-0xb8]
10075e830:     	stur	xzr, [x29, #-0xc0]
10075e834:     	ldr	x26, [x21, #0x140]
10075e838:     	cbz	x26, 0x10075e848 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x864>
10075e83c:     	ldr	x8, [x26]
10075e840:     	add	x8, x8, #0x1
10075e844:     	str	x8, [x26]
10075e848:     	ldr	x20, [sp, #0x1c0]
10075e84c:     	cbz	x20, 0x10075e87c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x898>
10075e850:     	cbz	w23, 0x10075e8bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x8d8>
10075e854:     	mov	x0, x22
10075e858:     	mov	x1, x23
10075e85c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10075e860:     	str	x20, [x0, #0x10]
10075e864:     	ldr	x8, [x20]
10075e868:     	add	x8, x8, #0x1
10075e86c:     	str	x8, [x20]
10075e870:     	ldr	x8, [sp, #0x1c0]
10075e874:     	cbnz	x8, 0x10075e890 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x8ac>
10075e878:     	b	0x10075e8b8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x8d4>
10075e87c:     	mov	x0, x22
10075e880:     	mov	x1, x23
10075e884:     	bl	0x102443930 <_MAKE_TRACEBACK>
10075e888:     	ldr	x8, [sp, #0x1c0]
10075e88c:     	cbz	x8, 0x10075e8b8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x8d4>
10075e890:     	ldr	x9, [x8]
10075e894:     	subs	x9, x9, #0x1
10075e898:     	str	x9, [x8]
10075e89c:     	b.ne	0x10075e8b8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x8d4>
10075e8a0:     	ldr	x9, [x8, #0x8]
10075e8a4:     	ldr	x9, [x9, #0x30]
10075e8a8:     	mov	x20, x0
10075e8ac:     	mov	x0, x8
10075e8b0:     	blr	x9
10075e8b4:     	mov	x0, x20
10075e8b8:     	str	x0, [sp, #0x1c0]
10075e8bc:     	add	x1, sp, #0x1b0
10075e8c0:     	mov	x0, x21
10075e8c4:     	bl	0x10075d0c8 <_PUBLISH_CURRENT_EXCEPTION>
10075e8c8:     	ldr	x8, [x21, #0x140]
10075e8cc:     	ldr	x1, [x8, #0x8]
10075e8d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075e8d4:     	ldr	x8, [x8, #0xe0]
10075e8d8:     	ldr	x2, [x8]
10075e8dc:     	mov	x0, x21
10075e8e0:     	bl	0x10075d208 <_EXCEPTION_MATCH_BOOL>
10075e8e4:     	str	x24, [sp, #0x100]
10075e8e8:     	cbz	w0, 0x10075e9a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x9c4>
10075e8ec:     	stp	x22, x28, [sp, #0xb0]
10075e8f0:     	mov	x22, x27
10075e8f4:     	mov	x28, x25
10075e8f8:     	ldr	x23, [x21, #0x140]
10075e8fc:     	ldr	x8, [x23]
10075e900:     	add	x8, x8, #0x1
10075e904:     	str	x8, [x23]
10075e908:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075e90c:     	add	x8, x8, #0xc58
10075e910:     	ldp	x27, x3, [x8]
10075e914:     	mov	x0, x21
10075e918:     	mov	x1, x23
10075e91c:     	mov	x2, x27
10075e920:     	bl	0x10240d60c <_BUILTIN_GETATTR>
10075e924:     	cbz	x0, 0x10075ed4c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xd68>
10075e928:     	mov	x25, x0
10075e92c:     	mov	w0, #0x2                ; =2
10075e930:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10075e934:     	mov	x24, x0
10075e938:     	mov	x1, x27
10075e93c:     	mov	x2, x25
10075e940:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10075e944:     	ldr	x8, [x25]
10075e948:     	subs	x8, x8, #0x1
10075e94c:     	str	x8, [x25]
10075e950:     	b.ne	0x10075e964 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x980>
10075e954:     	ldr	x8, [x25, #0x8]
10075e958:     	ldr	x8, [x8, #0x30]
10075e95c:     	mov	x0, x25
10075e960:     	blr	x8
10075e964:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075e968:     	ldr	x25, [x8, #0xc68]
10075e96c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10075e970:     	ldr	x0, [x8, #0xa28]
10075e974:     	ldr	x27, [x0, #0x20]
10075e978:     	ldrb	w8, [x27, #0xa]
10075e97c:     	cbz	w8, 0x10075f6d4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x16f0>
10075e980:     	ldr	w8, [x27, #0xc]
10075e984:     	cbz	w8, 0x10075e9dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x9f8>
10075e988:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10075e98c:     	ldr	w10, [x9, #0x964]
10075e990:     	cmp	w8, w10
10075e994:     	b.ne	0x10075ea00 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xa1c>
10075e998:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075e99c:     	ldr	x0, [x8, #0x9b8]
10075e9a0:     	tbz	x0, #0x3f, 0x10075ea24 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xa40>
10075e9a4:     	b	0x10075f72c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1748>
10075e9a8:     	sub	x1, x29, #0xc0
10075e9ac:     	mov	x0, x21
10075e9b0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10075e9b4:     	tbz	w0, #0x0, 0x10075f6e8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1704>
10075e9b8:     	mov	w1, #0x0                ; =0
10075e9bc:     	ldur	x8, [x29, #-0xb0]
10075e9c0:     	cbz	x8, 0x10075edbc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xdd8>
10075e9c4:     	ldr	x9, [x8, #0x18]
10075e9c8:     	cmp	x9, x22
10075e9cc:     	b.ne	0x10075edbc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xdd8>
10075e9d0:     	ldr	w8, [x8, #0x24]
10075e9d4:     	str	w8, [x22, #0x28]
10075e9d8:     	b	0x10075edbc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xdd8>
10075e9dc:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10075e9e0:     	ldr	w8, [x9, #0x948]
10075e9e4:     	add	w10, w8, #0x1
10075e9e8:     	str	w10, [x9, #0x948]
10075e9ec:     	str	w8, [x27, #0xc]
10075e9f0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10075e9f4:     	ldr	w10, [x9, #0x964]
10075e9f8:     	cmp	w8, w10
10075e9fc:     	b.eq	0x10075e998 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x9b4>
10075ea00:     	str	w8, [x9, #0x964]
10075ea04:     	adrp	x20, 0x102600000 <__MergedGlobals.136+0xa38>
10075ea08:     	add	x20, x20, #0x9b8
10075ea0c:     	ldr	x1, [x20, #0x2b8]
10075ea10:     	ldr	x2, [x1, #0x18]
10075ea14:     	mov	x0, x27
10075ea18:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10075ea1c:     	str	x0, [x20]
10075ea20:     	tbnz	x0, #0x3f, 0x10075f72c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1748>
10075ea24:     	ldrb	w8, [x27, #0x9]
10075ea28:     	mov	w9, #0x1                ; =1
10075ea2c:     	lsl	x8, x9, x8
10075ea30:     	add	x8, x27, x8
10075ea34:     	add	x20, x8, #0x20
10075ea38:     	add	x8, x20, x0, lsl #4
10075ea3c:     	ldr	x1, [x8, #0x8]
10075ea40:     	cbz	x1, 0x10075f6f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1714>
10075ea44:     	mov	x0, x23
10075ea48:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10075ea4c:     	cbz	w0, 0x10075eaa8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xac4>
10075ea50:     	cmn	w0, #0x1
10075ea54:     	b.eq	0x10075ea68 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xa84>
10075ea58:     	mov	x0, x23
10075ea5c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10075ea60:     	mov	x27, x0
10075ea64:     	cbnz	x0, 0x10075eabc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xad8>
10075ea68:     	mov	x8, x21
10075ea6c:     	ldr	q0, [x8, #0x60]!
10075ea70:     	stur	q0, [x29, #-0xc0]
10075ea74:     	ldr	x9, [x21, #0x70]
10075ea78:     	stur	x9, [x29, #-0xb0]
10075ea7c:     	stp	xzr, xzr, [x8]
10075ea80:     	str	xzr, [x8, #0x10]
10075ea84:     	ldr	x8, [x24]
10075ea88:     	subs	x8, x8, #0x1
10075ea8c:     	str	x8, [x24]
10075ea90:     	b.ne	0x10075ed64 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xd80>
10075ea94:     	ldr	x8, [x24, #0x8]
10075ea98:     	ldr	x8, [x8, #0x30]
10075ea9c:     	mov	x0, x24
10075eaa0:     	blr	x8
10075eaa4:     	b	0x10075ed64 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xd80>
10075eaa8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075eaac:     	ldr	x27, [x8, #0xc78]
10075eab0:     	ldr	x8, [x27]
10075eab4:     	add	x8, x8, #0x1
10075eab8:     	str	x8, [x27]
10075eabc:     	mov	x0, x24
10075eac0:     	mov	x1, x25
10075eac4:     	mov	x2, x27
10075eac8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10075eacc:     	ldr	x8, [x27]
10075ead0:     	subs	x8, x8, #0x1
10075ead4:     	str	x8, [x27]
10075ead8:     	b.eq	0x10075ec34 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xc50>
10075eadc:     	cbz	x19, 0x10075ec48 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xc64>
10075eae0:     	mov	x1, x19
10075eae4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075eae8:     	ldr	x2, [x8, #0xc80]
10075eaec:     	mov	x0, x21
10075eaf0:     	mov	x3, x24
10075eaf4:     	bl	0x10075cfa4 <_SET_SUBSCRIPT>
10075eaf8:     	mov	x25, x0
10075eafc:     	ldr	x8, [x24]
10075eb00:     	subs	x8, x8, #0x1
10075eb04:     	str	x8, [x24]
10075eb08:     	mov	x27, x22
10075eb0c:     	b.eq	0x10075ed38 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xd54>
10075eb10:     	tbz	w25, #0x0, 0x10075ed4c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xd68>
10075eb14:     	ldr	x8, [x23]
10075eb18:     	subs	x8, x8, #0x1
10075eb1c:     	str	x8, [x23]
10075eb20:     	b.ne	0x10075eb34 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xb50>
10075eb24:     	ldr	x8, [x23, #0x8]
10075eb28:     	ldr	x8, [x8, #0x30]
10075eb2c:     	mov	x0, x23
10075eb30:     	blr	x8
10075eb34:     	ldr	x0, [x21, #0x140]
10075eb38:     	str	x26, [x21, #0x140]
10075eb3c:     	mov	x25, x28
10075eb40:     	ldr	x22, [sp, #0xb0]
10075eb44:     	cbz	x0, 0x1007616e4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3700>
10075eb48:     	ldr	x8, [x0]
10075eb4c:     	subs	x8, x8, #0x1
10075eb50:     	str	x8, [x0]
10075eb54:     	ldp	x24, x26, [sp, #0xc0]
10075eb58:     	ldr	x28, [sp, #0xb8]
10075eb5c:     	ldr	x20, [sp, #0xd0]
10075eb60:     	b.ne	0x1007616f0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x370c>
10075eb64:     	ldr	x8, [x0, #0x8]
10075eb68:     	ldr	x8, [x8, #0x30]
10075eb6c:     	blr	x8
10075eb70:     	b	0x1007616f0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x370c>
10075eb74:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075eb78:     	ldr	x24, [x24, #0x288]
10075eb7c:     	ldr	x8, [x24, #0xa8]
10075eb80:     	lsr	x9, x8, #10
10075eb84:     	and	x9, x9, #0x10
10075eb88:     	and	x8, x8, #0x10
10075eb8c:     	add	x20, x9, x8
10075eb90:     	ldr	x8, [x24, #0x20]
10075eb94:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
10075eb98:     	add	x9, x9, #0x308
10075eb9c:     	ldr	x9, [x9]
10075eba0:     	add	x1, x20, x8
10075eba4:     	mov	x0, #0x0                ; =0
10075eba8:     	blr	x9
10075ebac:     	add	x20, x0, x20
10075ebb0:     	stp	xzr, xzr, [x0]
10075ebb4:     	mov	x0, x20
10075ebb8:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
10075ebbc:     	str	x24, [x20, #0x8]
10075ebc0:     	ldrb	w8, [x24, #0xa9]
10075ebc4:     	tbz	w8, #0x1, 0x10075ebd4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xbf0>
10075ebc8:     	ldr	x8, [x24]
10075ebcc:     	add	x8, x8, #0x1
10075ebd0:     	str	x8, [x24]
10075ebd4:     	mov	w8, #0x1                ; =1
10075ebd8:     	str	x8, [x20]
10075ebdc:     	str	xzr, [x20, #0x10]
10075ebe0:     	ldr	x8, [x23]
10075ebe4:     	add	x8, x8, #0x1
10075ebe8:     	str	x8, [x23]
10075ebec:     	str	x23, [x20, #0x18]
10075ebf0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075ebf4:     	ldr	x9, [x9, #0x358]
10075ebf8:     	sub	x10, x20, #0x10
10075ebfc:     	ldr	x9, [x9, #0x270]
10075ec00:     	ldr	x9, [x9, #0x10]
10075ec04:     	ldr	x9, [x9, #0x2e8]
10075ec08:     	ldr	x11, [x9, #0x8]
10075ec0c:     	str	x10, [x11]
10075ec10:     	ldur	x12, [x20, #-0x8]
10075ec14:     	and	x12, x12, #0x3
10075ec18:     	orr	x11, x12, x11
10075ec1c:     	stp	x9, x11, [x20, #-0x10]
10075ec20:     	str	x10, [x9, #0x8]
10075ec24:     	subs	x8, x8, #0x1
10075ec28:     	str	x8, [x23]
10075ec2c:     	b.ne	0x10075e1a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1c4>
10075ec30:     	b	0x10075e198 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1b4>
10075ec34:     	ldr	x8, [x27, #0x8]
10075ec38:     	ldr	x8, [x8, #0x30]
10075ec3c:     	mov	x0, x27
10075ec40:     	blr	x8
10075ec44:     	cbnz	x19, 0x10075eae0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xafc>
10075ec48:     	ldr	x8, [x24]
10075ec4c:     	subs	x8, x8, #0x1
10075ec50:     	str	x8, [x24]
10075ec54:     	b.ne	0x10075ec68 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xc84>
10075ec58:     	ldr	x8, [x24, #0x8]
10075ec5c:     	ldr	x8, [x8, #0x30]
10075ec60:     	mov	x0, x24
10075ec64:     	blr	x8
10075ec68:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075ec6c:     	ldr	x2, [x8, #0xb28]
10075ec70:     	sub	x1, x29, #0xc0
10075ec74:     	mov	x0, x21
10075ec78:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10075ec7c:     	ldur	x8, [x29, #-0xc0]
10075ec80:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075ec84:     	ldr	x27, [x27, #0x388]
10075ec88:     	cmp	x8, x27
10075ec8c:     	b.eq	0x10075ecac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xcc8>
10075ec90:     	cbz	x8, 0x10075ecac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xcc8>
10075ec94:     	sub	x8, x29, #0xc0
10075ec98:     	sub	x1, x29, #0xc0
10075ec9c:     	orr	x2, x8, #0x8
10075eca0:     	add	x3, x8, #0x10
10075eca4:     	mov	x0, x21
10075eca8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10075ecac:     	ldur	x24, [x29, #-0xb8]
10075ecb0:     	ldr	x25, [x21, #0x140]
10075ecb4:     	cmp	x25, x24
10075ecb8:     	b.eq	0x10075ed64 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xd80>
10075ecbc:     	cbz	x25, 0x10075ed64 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xd80>
10075ecc0:     	cmp	x25, x27
10075ecc4:     	b.eq	0x10075ed64 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xd80>
10075ecc8:     	mov	x0, x25
10075eccc:     	mov	x8, x0
10075ecd0:     	ldr	x0, [x0, #0x30]
10075ecd4:     	cbz	x0, 0x10075ed00 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xd1c>
10075ecd8:     	cmp	x0, x24
10075ecdc:     	b.ne	0x10075eccc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xce8>
10075ece0:     	str	xzr, [x8, #0x30]
10075ece4:     	ldr	x8, [x0]
10075ece8:     	subs	x8, x8, #0x1
10075ecec:     	str	x8, [x0]
10075ecf0:     	b.ne	0x10075ed00 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xd1c>
10075ecf4:     	ldr	x8, [x0, #0x8]
10075ecf8:     	ldr	x8, [x8, #0x30]
10075ecfc:     	blr	x8
10075ed00:     	ldr	x8, [x25]
10075ed04:     	add	x8, x8, #0x1
10075ed08:     	str	x8, [x25]
10075ed0c:     	ldr	x0, [x24, #0x30]
10075ed10:     	str	x25, [x24, #0x30]
10075ed14:     	cbz	x0, 0x10075ed64 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xd80>
10075ed18:     	ldr	x8, [x0]
10075ed1c:     	subs	x8, x8, #0x1
10075ed20:     	str	x8, [x0]
10075ed24:     	b.ne	0x10075ed64 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xd80>
10075ed28:     	ldr	x8, [x0, #0x8]
10075ed2c:     	ldr	x8, [x8, #0x30]
10075ed30:     	blr	x8
10075ed34:     	b	0x10075ed64 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xd80>
10075ed38:     	ldr	x8, [x24, #0x8]
10075ed3c:     	ldr	x8, [x8, #0x30]
10075ed40:     	mov	x0, x24
10075ed44:     	blr	x8
10075ed48:     	tbnz	w25, #0x0, 0x10075eb14 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xb30>
10075ed4c:     	ldr	q0, [x21, #0x60]
10075ed50:     	stur	q0, [x29, #-0xc0]
10075ed54:     	ldr	x8, [x21, #0x70]
10075ed58:     	stur	x8, [x29, #-0xb0]
10075ed5c:     	stp	xzr, xzr, [x21, #0x68]
10075ed60:     	str	xzr, [x21, #0x60]
10075ed64:     	ldur	q0, [x29, #-0xc0]
10075ed68:     	str	q0, [sp, #0x190]
10075ed6c:     	ldur	x8, [x29, #-0xb0]
10075ed70:     	str	x8, [sp, #0x1a0]
10075ed74:     	stp	xzr, xzr, [x29, #-0xb8]
10075ed78:     	stur	xzr, [x29, #-0xc0]
10075ed7c:     	ldr	x8, [x23]
10075ed80:     	subs	x8, x8, #0x1
10075ed84:     	str	x8, [x23]
10075ed88:     	b.ne	0x10075ed9c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xdb8>
10075ed8c:     	ldr	x8, [x23, #0x8]
10075ed90:     	ldr	x8, [x8, #0x30]
10075ed94:     	mov	x0, x23
10075ed98:     	blr	x8
10075ed9c:     	ldr	q0, [sp, #0x190]
10075eda0:     	stur	q0, [x29, #-0xc0]
10075eda4:     	ldr	x8, [sp, #0x1a0]
10075eda8:     	stur	x8, [x29, #-0xb0]
10075edac:     	mov	w1, #0x46               ; =70
10075edb0:     	mov	x25, x28
10075edb4:     	mov	x27, x22
10075edb8:     	ldp	x22, x28, [sp, #0xb0]
10075edbc:     	ldur	q0, [x29, #-0xc0]
10075edc0:     	str	q0, [sp, #0x170]
10075edc4:     	ldur	x8, [x29, #-0xb0]
10075edc8:     	str	x8, [sp, #0x180]
10075edcc:     	stp	xzr, xzr, [x29, #-0xb8]
10075edd0:     	stur	xzr, [x29, #-0xc0]
10075edd4:     	ldr	x0, [x21, #0x140]
10075edd8:     	str	x26, [x21, #0x140]
10075eddc:     	cbz	x0, 0x10075ee08 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xe24>
10075ede0:     	ldr	x8, [x0]
10075ede4:     	subs	x8, x8, #0x1
10075ede8:     	str	x8, [x0]
10075edec:     	b.ne	0x10075ee08 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xe24>
10075edf0:     	ldr	x8, [x0, #0x8]
10075edf4:     	ldr	x8, [x8, #0x30]
10075edf8:     	mov	x20, x1
10075edfc:     	blr	x8
10075ee00:     	mov	x1, x20
10075ee04:     	ldr	x26, [x21, #0x140]
10075ee08:     	ldr	q0, [sp, #0x170]
10075ee0c:     	str	q0, [sp, #0x150]
10075ee10:     	ldr	x8, [sp, #0x180]
10075ee14:     	str	x8, [sp, #0x160]
10075ee18:     	stp	xzr, xzr, [x29, #-0xb8]
10075ee1c:     	stur	xzr, [x29, #-0xc0]
10075ee20:     	cbz	x26, 0x10075ee30 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xe4c>
10075ee24:     	ldr	x8, [x26]
10075ee28:     	add	x8, x8, #0x1
10075ee2c:     	str	x8, [x26]
10075ee30:     	ldr	x20, [sp, #0x160]
10075ee34:     	cbz	x20, 0x10075ee60 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xe7c>
10075ee38:     	cbz	w1, 0x10075ee9c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xeb8>
10075ee3c:     	mov	x0, x22
10075ee40:     	bl	0x102443930 <_MAKE_TRACEBACK>
10075ee44:     	str	x20, [x0, #0x10]
10075ee48:     	ldr	x8, [x20]
10075ee4c:     	add	x8, x8, #0x1
10075ee50:     	str	x8, [x20]
10075ee54:     	ldr	x8, [sp, #0x160]
10075ee58:     	cbnz	x8, 0x10075ee70 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xe8c>
10075ee5c:     	b	0x10075ee98 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xeb4>
10075ee60:     	mov	x0, x22
10075ee64:     	bl	0x102443930 <_MAKE_TRACEBACK>
10075ee68:     	ldr	x8, [sp, #0x160]
10075ee6c:     	cbz	x8, 0x10075ee98 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xeb4>
10075ee70:     	ldr	x9, [x8]
10075ee74:     	subs	x9, x9, #0x1
10075ee78:     	str	x9, [x8]
10075ee7c:     	b.ne	0x10075ee98 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xeb4>
10075ee80:     	ldr	x9, [x8, #0x8]
10075ee84:     	ldr	x9, [x9, #0x30]
10075ee88:     	mov	x20, x0
10075ee8c:     	mov	x0, x8
10075ee90:     	blr	x9
10075ee94:     	mov	x0, x20
10075ee98:     	str	x0, [sp, #0x160]
10075ee9c:     	add	x1, sp, #0x150
10075eea0:     	mov	x0, x21
10075eea4:     	bl	0x10075d0c8 <_PUBLISH_CURRENT_EXCEPTION>
10075eea8:     	cbz	x19, 0x10075ef00 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xf1c>
10075eeac:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075eeb0:     	ldr	x2, [x8, #0xac0]
10075eeb4:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075eeb8:     	ldr	x3, [x3, #0x3a0]
10075eebc:     	mov	x0, x21
10075eec0:     	mov	x1, x19
10075eec4:     	bl	0x10075cfa4 <_SET_SUBSCRIPT>
10075eec8:     	tbz	w0, #0x0, 0x10075efdc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xff8>
10075eecc:     	sub	x1, x29, #0xc0
10075eed0:     	mov	x0, x21
10075eed4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10075eed8:     	tbz	w0, #0x0, 0x10075f748 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1764>
10075eedc:     	mov	w1, #0x0                ; =0
10075eee0:     	ldur	x8, [x29, #-0xb0]
10075eee4:     	cbz	x8, 0x10075f000 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x101c>
10075eee8:     	ldr	x9, [x8, #0x18]
10075eeec:     	cmp	x9, x22
10075eef0:     	b.ne	0x10075f000 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x101c>
10075eef4:     	ldr	w8, [x8, #0x24]
10075eef8:     	str	w8, [x22, #0x28]
10075eefc:     	b	0x10075f000 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x101c>
10075ef00:     	mov	x20, x25
10075ef04:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075ef08:     	ldr	x2, [x8, #0xb28]
10075ef0c:     	sub	x1, x29, #0xc0
10075ef10:     	mov	x0, x21
10075ef14:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10075ef18:     	ldur	x8, [x29, #-0xc0]
10075ef1c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075ef20:     	ldr	x25, [x25, #0x388]
10075ef24:     	cmp	x8, x25
10075ef28:     	b.eq	0x10075ef48 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xf64>
10075ef2c:     	cbz	x8, 0x10075ef48 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xf64>
10075ef30:     	sub	x8, x29, #0xc0
10075ef34:     	sub	x1, x29, #0xc0
10075ef38:     	orr	x2, x8, #0x8
10075ef3c:     	add	x3, x8, #0x10
10075ef40:     	mov	x0, x21
10075ef44:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10075ef48:     	ldur	x23, [x29, #-0xb8]
10075ef4c:     	ldr	x24, [x21, #0x140]
10075ef50:     	mov	w1, #0x48               ; =72
10075ef54:     	cmp	x24, x23
10075ef58:     	b.eq	0x10075effc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1018>
10075ef5c:     	cbz	x24, 0x10075effc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1018>
10075ef60:     	cmp	x24, x25
10075ef64:     	mov	x25, x20
10075ef68:     	b.eq	0x10075f000 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x101c>
10075ef6c:     	mov	x0, x24
10075ef70:     	mov	x8, x0
10075ef74:     	ldr	x0, [x0, #0x30]
10075ef78:     	cbz	x0, 0x10075efa4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xfc0>
10075ef7c:     	cmp	x0, x23
10075ef80:     	b.ne	0x10075ef70 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xf8c>
10075ef84:     	str	xzr, [x8, #0x30]
10075ef88:     	ldr	x8, [x0]
10075ef8c:     	subs	x8, x8, #0x1
10075ef90:     	str	x8, [x0]
10075ef94:     	b.ne	0x10075efa4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xfc0>
10075ef98:     	ldr	x8, [x0, #0x8]
10075ef9c:     	ldr	x8, [x8, #0x30]
10075efa0:     	blr	x8
10075efa4:     	ldr	x8, [x24]
10075efa8:     	add	x8, x8, #0x1
10075efac:     	str	x8, [x24]
10075efb0:     	ldr	x0, [x23, #0x30]
10075efb4:     	str	x24, [x23, #0x30]
10075efb8:     	cbz	x0, 0x10075eff4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1010>
10075efbc:     	ldr	x8, [x0]
10075efc0:     	subs	x8, x8, #0x1
10075efc4:     	str	x8, [x0]
10075efc8:     	b.ne	0x10075eff4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1010>
10075efcc:     	ldr	x8, [x0, #0x8]
10075efd0:     	ldr	x8, [x8, #0x30]
10075efd4:     	blr	x8
10075efd8:     	b	0x10075eff4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1010>
10075efdc:     	ldr	q0, [x21, #0x60]
10075efe0:     	stur	q0, [x29, #-0xc0]
10075efe4:     	ldr	x8, [x21, #0x70]
10075efe8:     	stur	x8, [x29, #-0xb0]
10075efec:     	stp	xzr, xzr, [x21, #0x68]
10075eff0:     	str	xzr, [x21, #0x60]
10075eff4:     	mov	w1, #0x48               ; =72
10075eff8:     	b	0x10075f000 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x101c>
10075effc:     	mov	x25, x20
10075f000:     	ldur	q0, [x29, #-0xc0]
10075f004:     	str	q0, [sp, #0x130]
10075f008:     	ldur	x8, [x29, #-0xb0]
10075f00c:     	str	x8, [sp, #0x140]
10075f010:     	stp	xzr, xzr, [x29, #-0xb8]
10075f014:     	stur	xzr, [x29, #-0xc0]
10075f018:     	ldr	x0, [x21, #0x140]
10075f01c:     	str	x26, [x21, #0x140]
10075f020:     	cbz	x0, 0x10075f034 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1050>
10075f024:     	ldr	x8, [x0]
10075f028:     	subs	x8, x8, #0x1
10075f02c:     	str	x8, [x0]
10075f030:     	b.eq	0x10075f07c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1098>
10075f034:     	ldr	q0, [sp, #0x130]
10075f038:     	stur	q0, [x29, #-0xc0]
10075f03c:     	ldr	x23, [sp, #0x140]
10075f040:     	stur	x23, [x29, #-0xb0]
10075f044:     	ldp	x24, x26, [sp, #0xc0]
10075f048:     	cbz	x23, 0x10075f0a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x10c4>
10075f04c:     	ldr	x8, [x23, #0x18]
10075f050:     	cmp	x8, x22
10075f054:     	b.eq	0x10075f0e4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1100>
10075f058:     	mov	x0, x22
10075f05c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10075f060:     	str	x23, [x0, #0x10]
10075f064:     	ldr	x8, [x23]
10075f068:     	add	x8, x8, #0x1
10075f06c:     	str	x8, [x23]
10075f070:     	ldur	x8, [x29, #-0xb0]
10075f074:     	cbnz	x8, 0x10075f0b8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x10d4>
10075f078:     	b	0x10075f0e0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x10fc>
10075f07c:     	ldr	x8, [x0, #0x8]
10075f080:     	ldr	x8, [x8, #0x30]
10075f084:     	mov	x20, x1
10075f088:     	blr	x8
10075f08c:     	mov	x1, x20
10075f090:     	ldr	q0, [sp, #0x130]
10075f094:     	stur	q0, [x29, #-0xc0]
10075f098:     	ldr	x23, [sp, #0x140]
10075f09c:     	stur	x23, [x29, #-0xb0]
10075f0a0:     	ldp	x24, x26, [sp, #0xc0]
10075f0a4:     	cbnz	x23, 0x10075f04c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1068>
10075f0a8:     	mov	x0, x22
10075f0ac:     	bl	0x102443930 <_MAKE_TRACEBACK>
10075f0b0:     	ldur	x8, [x29, #-0xb0]
10075f0b4:     	cbz	x8, 0x10075f0e0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x10fc>
10075f0b8:     	ldr	x9, [x8]
10075f0bc:     	subs	x9, x9, #0x1
10075f0c0:     	str	x9, [x8]
10075f0c4:     	b.ne	0x10075f0e0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x10fc>
10075f0c8:     	ldr	x9, [x8, #0x8]
10075f0cc:     	ldr	x9, [x9, #0x30]
10075f0d0:     	mov	x20, x0
10075f0d4:     	mov	x0, x8
10075f0d8:     	blr	x9
10075f0dc:     	mov	x0, x20
10075f0e0:     	stur	x0, [x29, #-0xb0]
10075f0e4:     	ldp	x9, x10, [sp, #0xd8]
10075f0e8:     	stp	x9, xzr, [sp, #0x68]
10075f0ec:     	ldp	x9, x11, [sp, #0xe8]
10075f0f0:     	stp	x9, x10, [sp, #0x58]
10075f0f4:     	ldp	x9, x10, [sp, #0xf8]
10075f0f8:     	stp	x9, x11, [sp, #0x48]
10075f0fc:     	ldr	x8, [sp, #0x108]
10075f100:     	stp	x8, x10, [sp, #0x38]
10075f104:     	ldr	x23, [sp, #0xd0]
10075f108:     	stp	x28, x23, [sp, #0x28]
10075f10c:     	stp	x24, x27, [sp, #0x18]
10075f110:     	stp	x19, x26, [sp, #0x8]
10075f114:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10075f118:     	add	x1, x1, #0xc4c
10075f11c:     	str	x25, [sp]
10075f120:     	mov	x0, x22
10075f124:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10075f128:     	adrp	x20, 0x102600000 <__MergedGlobals.136+0xa38>
10075f12c:     	ldr	x0, [x20, #0x990]
10075f130:     	cmp	x22, x0
10075f134:     	b.ne	0x10075f158 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1174>
10075f138:     	ldr	x8, [x0]
10075f13c:     	subs	x8, x8, #0x1
10075f140:     	str	x8, [x0]
10075f144:     	b.ne	0x10075f154 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1170>
10075f148:     	ldr	x8, [x0, #0x8]
10075f14c:     	ldr	x8, [x8, #0x30]
10075f150:     	blr	x8
10075f154:     	str	xzr, [x20, #0x990]
10075f158:     	ldr	x8, [x21, #0x38]
10075f15c:     	ldr	x9, [x8, #0x8]
10075f160:     	ldp	x22, x9, [x9, #0x28]
10075f164:     	str	x9, [x8, #0x8]
10075f168:     	mov	w8, #-0x1               ; =-1
10075f16c:     	str	w8, [x22, #0x40]
10075f170:     	ldr	x0, [x22, #0x10]
10075f174:     	cbz	x0, 0x10075f18c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x11a8>
10075f178:     	str	xzr, [x22, #0x10]
10075f17c:     	ldr	x8, [x0]
10075f180:     	subs	x8, x8, #0x1
10075f184:     	str	x8, [x0]
10075f188:     	b.eq	0x10075f4b0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x14cc>
10075f18c:     	ldr	x8, [x22]
10075f190:     	subs	x8, x8, #0x1
10075f194:     	str	x8, [x22]
10075f198:     	b.ne	0x10075f1ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x11c8>
10075f19c:     	ldr	x8, [x22, #0x8]
10075f1a0:     	ldr	x8, [x8, #0x30]
10075f1a4:     	mov	x0, x22
10075f1a8:     	blr	x8
10075f1ac:     	str	xzr, [x22, #0x88]
10075f1b0:     	ldur	q0, [x29, #-0xc0]
10075f1b4:     	str	q0, [sp, #0x110]
10075f1b8:     	ldur	x8, [x29, #-0xb0]
10075f1bc:     	str	x8, [sp, #0x120]
10075f1c0:     	stp	xzr, xzr, [x29, #-0xc0]
10075f1c4:     	stur	xzr, [x29, #-0xb0]
10075f1c8:     	cbz	x26, 0x10075f1ec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1208>
10075f1cc:     	ldr	x8, [x26]
10075f1d0:     	subs	x8, x8, #0x1
10075f1d4:     	str	x8, [x26]
10075f1d8:     	b.ne	0x10075f1ec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1208>
10075f1dc:     	ldr	x8, [x26, #0x8]
10075f1e0:     	ldr	x8, [x8, #0x30]
10075f1e4:     	mov	x0, x26
10075f1e8:     	blr	x8
10075f1ec:     	ldr	x20, [sp, #0x108]
10075f1f0:     	cbz	x24, 0x10075f214 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1230>
10075f1f4:     	ldr	x8, [x24]
10075f1f8:     	subs	x8, x8, #0x1
10075f1fc:     	str	x8, [x24]
10075f200:     	b.ne	0x10075f214 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1230>
10075f204:     	ldr	x8, [x24, #0x8]
10075f208:     	ldr	x8, [x8, #0x30]
10075f20c:     	mov	x0, x24
10075f210:     	blr	x8
10075f214:     	cbz	x27, 0x10075f238 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1254>
10075f218:     	ldr	x8, [x27]
10075f21c:     	subs	x8, x8, #0x1
10075f220:     	str	x8, [x27]
10075f224:     	b.ne	0x10075f238 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1254>
10075f228:     	ldr	x8, [x27, #0x8]
10075f22c:     	ldr	x8, [x8, #0x30]
10075f230:     	mov	x0, x27
10075f234:     	blr	x8
10075f238:     	ldr	x22, [sp, #0x100]
10075f23c:     	ldr	x24, [sp, #0xe8]
10075f240:     	cbz	x28, 0x10075f264 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1280>
10075f244:     	ldr	x8, [x28]
10075f248:     	subs	x8, x8, #0x1
10075f24c:     	str	x8, [x28]
10075f250:     	b.ne	0x10075f264 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1280>
10075f254:     	ldr	x8, [x28, #0x8]
10075f258:     	ldr	x8, [x8, #0x30]
10075f25c:     	mov	x0, x28
10075f260:     	blr	x8
10075f264:     	cbz	x23, 0x10075f288 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x12a4>
10075f268:     	ldr	x8, [x23]
10075f26c:     	subs	x8, x8, #0x1
10075f270:     	str	x8, [x23]
10075f274:     	b.ne	0x10075f288 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x12a4>
10075f278:     	ldr	x8, [x23, #0x8]
10075f27c:     	ldr	x8, [x8, #0x30]
10075f280:     	mov	x0, x23
10075f284:     	blr	x8
10075f288:     	cbz	x20, 0x10075f2ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x12c8>
10075f28c:     	ldr	x8, [x20]
10075f290:     	subs	x8, x8, #0x1
10075f294:     	str	x8, [x20]
10075f298:     	b.ne	0x10075f2ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x12c8>
10075f29c:     	ldr	x8, [x20, #0x8]
10075f2a0:     	ldr	x8, [x8, #0x30]
10075f2a4:     	mov	x0, x20
10075f2a8:     	blr	x8
10075f2ac:     	cbz	x22, 0x10075f2d0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x12ec>
10075f2b0:     	ldr	x8, [x22]
10075f2b4:     	subs	x8, x8, #0x1
10075f2b8:     	str	x8, [x22]
10075f2bc:     	b.ne	0x10075f2d0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x12ec>
10075f2c0:     	ldr	x8, [x22, #0x8]
10075f2c4:     	ldr	x8, [x8, #0x30]
10075f2c8:     	mov	x0, x22
10075f2cc:     	blr	x8
10075f2d0:     	ldr	x0, [sp, #0xf8]
10075f2d4:     	cbz	x0, 0x10075f2f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1310>
10075f2d8:     	ldr	x8, [x0]
10075f2dc:     	subs	x8, x8, #0x1
10075f2e0:     	str	x8, [x0]
10075f2e4:     	b.ne	0x10075f2f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1310>
10075f2e8:     	ldr	x8, [x0, #0x8]
10075f2ec:     	ldr	x8, [x8, #0x30]
10075f2f0:     	blr	x8
10075f2f4:     	ldp	x22, x20, [sp, #0xd8]
10075f2f8:     	ldr	x0, [sp, #0xf0]
10075f2fc:     	cbz	x0, 0x10075f31c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1338>
10075f300:     	ldr	x8, [x0]
10075f304:     	subs	x8, x8, #0x1
10075f308:     	str	x8, [x0]
10075f30c:     	b.ne	0x10075f31c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1338>
10075f310:     	ldr	x8, [x0, #0x8]
10075f314:     	ldr	x8, [x8, #0x30]
10075f318:     	blr	x8
10075f31c:     	cbz	x24, 0x10075f340 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x135c>
10075f320:     	ldr	x8, [x24]
10075f324:     	subs	x8, x8, #0x1
10075f328:     	str	x8, [x24]
10075f32c:     	b.ne	0x10075f340 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x135c>
10075f330:     	ldr	x8, [x24, #0x8]
10075f334:     	ldr	x8, [x8, #0x30]
10075f338:     	mov	x0, x24
10075f33c:     	blr	x8
10075f340:     	cbz	x20, 0x10075f364 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1380>
10075f344:     	ldr	x8, [x20]
10075f348:     	subs	x8, x8, #0x1
10075f34c:     	str	x8, [x20]
10075f350:     	b.ne	0x10075f364 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1380>
10075f354:     	ldr	x8, [x20, #0x8]
10075f358:     	ldr	x8, [x8, #0x30]
10075f35c:     	mov	x0, x20
10075f360:     	blr	x8
10075f364:     	cbz	x22, 0x10075f388 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x13a4>
10075f368:     	ldr	x8, [x22]
10075f36c:     	subs	x8, x8, #0x1
10075f370:     	str	x8, [x22]
10075f374:     	b.ne	0x10075f388 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x13a4>
10075f378:     	ldr	x8, [x22, #0x8]
10075f37c:     	ldr	x8, [x8, #0x30]
10075f380:     	mov	x0, x22
10075f384:     	blr	x8
10075f388:     	ldr	q0, [sp, #0x110]
10075f38c:     	stur	q0, [x29, #-0xc0]
10075f390:     	ldr	x8, [sp, #0x120]
10075f394:     	stur	x8, [x29, #-0xb0]
10075f398:     	ldr	x8, [x25]
10075f39c:     	subs	x8, x8, #0x1
10075f3a0:     	str	x8, [x25]
10075f3a4:     	b.eq	0x10075f47c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1498>
10075f3a8:     	ldr	x8, [x19]
10075f3ac:     	subs	x8, x8, #0x1
10075f3b0:     	str	x8, [x19]
10075f3b4:     	b.eq	0x10075f49c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x14b8>
10075f3b8:     	ldur	x8, [x29, #-0xb0]
10075f3bc:     	ldp	x0, x20, [x21, #0x60]
10075f3c0:     	ldr	x19, [x21, #0x70]
10075f3c4:     	ldur	q0, [x29, #-0xc0]
10075f3c8:     	str	q0, [x21, #0x60]
10075f3cc:     	str	x8, [x21, #0x70]
10075f3d0:     	cbz	x0, 0x10075f3f0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x140c>
10075f3d4:     	ldr	x8, [x0]
10075f3d8:     	subs	x8, x8, #0x1
10075f3dc:     	str	x8, [x0]
10075f3e0:     	b.ne	0x10075f3f0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x140c>
10075f3e4:     	ldr	x8, [x0, #0x8]
10075f3e8:     	ldr	x8, [x8, #0x30]
10075f3ec:     	blr	x8
10075f3f0:     	cbz	x20, 0x10075f414 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1430>
10075f3f4:     	ldr	x8, [x20]
10075f3f8:     	subs	x8, x8, #0x1
10075f3fc:     	str	x8, [x20]
10075f400:     	b.ne	0x10075f414 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1430>
10075f404:     	ldr	x8, [x20, #0x8]
10075f408:     	ldr	x8, [x8, #0x30]
10075f40c:     	mov	x0, x20
10075f410:     	blr	x8
10075f414:     	mov	x0, #0x0                ; =0
10075f418:     	cbz	x19, 0x10075f444 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1460>
10075f41c:     	ldr	x8, [x19]
10075f420:     	subs	x8, x8, #0x1
10075f424:     	str	x8, [x19]
10075f428:     	b.ne	0x10075f444 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1460>
10075f42c:     	ldr	x8, [x19, #0x8]
10075f430:     	ldr	x8, [x8, #0x30]
10075f434:     	mov	x20, x0
10075f438:     	mov	x0, x19
10075f43c:     	blr	x8
10075f440:     	mov	x0, x20
10075f444:     	ldur	x8, [x29, #-0x68]
10075f448:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075f44c:     	ldr	x9, [x9, #0x10]
10075f450:     	ldr	x9, [x9]
10075f454:     	cmp	x9, x8
10075f458:     	b.ne	0x100760414 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2430>
10075f45c:     	add	sp, sp, #0x2a0
10075f460:     	ldp	x29, x30, [sp, #0x50]
10075f464:     	ldp	x20, x19, [sp, #0x40]
10075f468:     	ldp	x22, x21, [sp, #0x30]
10075f46c:     	ldp	x24, x23, [sp, #0x20]
10075f470:     	ldp	x26, x25, [sp, #0x10]
10075f474:     	ldp	x28, x27, [sp], #0x60
10075f478:     	ret
10075f47c:     	ldr	x8, [x25, #0x8]
10075f480:     	ldr	x8, [x8, #0x30]
10075f484:     	mov	x0, x25
10075f488:     	blr	x8
10075f48c:     	ldr	x8, [x19]
10075f490:     	subs	x8, x8, #0x1
10075f494:     	str	x8, [x19]
10075f498:     	b.ne	0x10075f3b8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x13d4>
10075f49c:     	ldr	x8, [x19, #0x8]
10075f4a0:     	ldr	x8, [x8, #0x30]
10075f4a4:     	mov	x0, x19
10075f4a8:     	blr	x8
10075f4ac:     	b	0x10075f3b8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x13d4>
10075f4b0:     	ldr	x8, [x0, #0x8]
10075f4b4:     	ldr	x8, [x8, #0x30]
10075f4b8:     	blr	x8
10075f4bc:     	ldr	x8, [x22]
10075f4c0:     	subs	x8, x8, #0x1
10075f4c4:     	str	x8, [x22]
10075f4c8:     	b.ne	0x10075f1ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x11c8>
10075f4cc:     	b	0x10075f19c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x11b8>
10075f4d0:     	ldr	x8, [x20, #0x8]
10075f4d4:     	ldr	x8, [x8, #0x30]
10075f4d8:     	mov	x0, x20
10075f4dc:     	blr	x8
10075f4e0:     	ldr	x8, [x24]
10075f4e4:     	cbnz	x8, 0x10075e220 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x23c>
10075f4e8:     	ldr	x8, [x24, #0x8]
10075f4ec:     	ldr	x8, [x8, #0x30]
10075f4f0:     	mov	x0, x24
10075f4f4:     	blr	x8
10075f4f8:     	ldr	x8, [x23]
10075f4fc:     	cbnz	x8, 0x10075e228 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x244>
10075f500:     	ldr	x8, [x23, #0x8]
10075f504:     	ldr	x8, [x8, #0x30]
10075f508:     	mov	x0, x23
10075f50c:     	blr	x8
10075f510:     	ldr	x8, [x27]
10075f514:     	cbnz	x8, 0x10075e230 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x24c>
10075f518:     	ldr	x8, [x27, #0x8]
10075f51c:     	ldr	x8, [x8, #0x30]
10075f520:     	mov	x0, x27
10075f524:     	blr	x8
10075f528:     	b	0x10075e230 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x24c>
10075f52c:     	stp	xzr, xzr, [sp, #0xd8]
10075f530:     	stp	xzr, xzr, [sp, #0xe8]
10075f534:     	str	xzr, [sp, #0xf8]
10075f538:     	mov	x24, #0x0               ; =0
10075f53c:     	str	xzr, [sp, #0x108]
10075f540:     	str	xzr, [sp, #0xd0]
10075f544:     	mov	x28, #0x0               ; =0
10075f548:     	ldr	q0, [x21, #0x60]
10075f54c:     	stur	q0, [x29, #-0xc0]
10075f550:     	ldr	x8, [x21, #0x70]
10075f554:     	stur	x8, [x29, #-0xb0]
10075f558:     	stp	xzr, xzr, [x21, #0x68]
10075f55c:     	str	xzr, [x21, #0x60]
10075f560:     	mov	w23, #0x2a              ; =42
10075f564:     	b	0x10075e81c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x838>
10075f568:     	stp	xzr, xzr, [sp, #0xd8]
10075f56c:     	stp	xzr, xzr, [sp, #0xe8]
10075f570:     	str	xzr, [sp, #0xf8]
10075f574:     	mov	x24, #0x0               ; =0
10075f578:     	str	xzr, [sp, #0x108]
10075f57c:     	ldr	q0, [x21, #0x60]
10075f580:     	stur	q0, [x29, #-0xc0]
10075f584:     	ldr	x8, [x21, #0x70]
10075f588:     	stur	x8, [x29, #-0xb0]
10075f58c:     	stp	xzr, xzr, [x21, #0x68]
10075f590:     	str	xzr, [x21, #0x60]
10075f594:     	mov	w23, #0x2c              ; =44
10075f598:     	b	0x10075f608 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1624>
10075f59c:     	stp	xzr, xzr, [sp, #0xd8]
10075f5a0:     	stp	xzr, xzr, [sp, #0xe8]
10075f5a4:     	str	xzr, [sp, #0xf8]
10075f5a8:     	mov	x24, #0x0               ; =0
10075f5ac:     	str	xzr, [sp, #0x108]
10075f5b0:     	str	xzr, [sp, #0xd0]
10075f5b4:     	ldr	q0, [x21, #0x60]
10075f5b8:     	stur	q0, [x29, #-0xc0]
10075f5bc:     	ldr	x8, [x21, #0x70]
10075f5c0:     	stur	x8, [x29, #-0xb0]
10075f5c4:     	stp	xzr, xzr, [x21, #0x68]
10075f5c8:     	str	xzr, [x21, #0x60]
10075f5cc:     	mov	w23, #0x2b              ; =43
10075f5d0:     	ldr	x28, [sp, #0xb8]
10075f5d4:     	b	0x10075e81c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x838>
10075f5d8:     	stp	xzr, xzr, [sp, #0xd8]
10075f5dc:     	stp	xzr, xzr, [sp, #0xe8]
10075f5e0:     	str	xzr, [sp, #0xf8]
10075f5e4:     	mov	x24, #0x0               ; =0
10075f5e8:     	str	xzr, [sp, #0x108]
10075f5ec:     	ldr	q0, [x21, #0x60]
10075f5f0:     	stur	q0, [x29, #-0xc0]
10075f5f4:     	ldr	x8, [x21, #0x70]
10075f5f8:     	stur	x8, [x29, #-0xb0]
10075f5fc:     	stp	xzr, xzr, [x21, #0x68]
10075f600:     	str	xzr, [x21, #0x60]
10075f604:     	mov	w23, #0x2d              ; =45
10075f608:     	ldp	x27, x28, [sp, #0xb0]
10075f60c:     	b	0x10075e81c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x838>
10075f610:     	stp	xzr, xzr, [sp, #0xd8]
10075f614:     	stp	xzr, xzr, [sp, #0xe8]
10075f618:     	str	xzr, [sp, #0xf8]
10075f61c:     	mov	x24, #0x0               ; =0
10075f620:     	str	xzr, [sp, #0x108]
10075f624:     	ldr	q0, [x21, #0x60]
10075f628:     	stur	q0, [x29, #-0xc0]
10075f62c:     	ldr	x8, [x21, #0x70]
10075f630:     	stur	x8, [x29, #-0xb0]
10075f634:     	stp	xzr, xzr, [x21, #0x68]
10075f638:     	str	xzr, [x21, #0x60]
10075f63c:     	mov	w23, #0x2e              ; =46
10075f640:     	b	0x10075f608 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1624>
10075f644:     	stp	xzr, xzr, [sp, #0xd8]
10075f648:     	stp	xzr, xzr, [sp, #0xe8]
10075f64c:     	str	xzr, [sp, #0xf8]
10075f650:     	mov	x24, #0x0               ; =0
10075f654:     	b	0x10075f664 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1680>
10075f658:     	stp	xzr, xzr, [sp, #0xd8]
10075f65c:     	stp	xzr, xzr, [sp, #0xe8]
10075f660:     	str	xzr, [sp, #0xf8]
10075f664:     	ldr	q0, [x21, #0x60]
10075f668:     	stur	q0, [x29, #-0xc0]
10075f66c:     	ldr	x8, [x21, #0x70]
10075f670:     	stur	x8, [x29, #-0xb0]
10075f674:     	stp	xzr, xzr, [x21, #0x68]
10075f678:     	str	xzr, [x21, #0x60]
10075f67c:     	mov	w23, #0x2f              ; =47
10075f680:     	b	0x10075f608 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1624>
10075f684:     	ldr	q0, [x21, #0x60]
10075f688:     	stur	q0, [x29, #-0xc0]
10075f68c:     	ldr	x8, [x21, #0x70]
10075f690:     	stur	x8, [x29, #-0xb0]
10075f694:     	stp	xzr, xzr, [x21, #0x68]
10075f698:     	str	xzr, [x21, #0x60]
10075f69c:     	ldr	x8, [x20]
10075f6a0:     	subs	x8, x8, #0x1
10075f6a4:     	str	x8, [x20]
10075f6a8:     	b.ne	0x10075f6bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x16d8>
10075f6ac:     	ldr	x8, [x20, #0x8]
10075f6b0:     	ldr	x8, [x8, #0x30]
10075f6b4:     	mov	x0, x20
10075f6b8:     	blr	x8
10075f6bc:     	stp	xzr, xzr, [sp, #0xd8]
10075f6c0:     	stp	xzr, xzr, [sp, #0xe8]
10075f6c4:     	str	xzr, [sp, #0xf8]
10075f6c8:     	mov	x24, #0x0               ; =0
10075f6cc:     	mov	w23, #0x30              ; =48
10075f6d0:     	b	0x10075f608 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1624>
10075f6d4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075f6d8:     	ldr	x1, [x8, #0xc70]
10075f6dc:     	bl	0x100758214 <_GET_STRING_DICT_VALUE>
10075f6e0:     	mov	x1, x0
10075f6e4:     	b	0x10075f728 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1744>
10075f6e8:     	mov	w1, #0x28               ; =40
10075f6ec:     	ldur	x8, [x29, #-0xb0]
10075f6f0:     	cbnz	x8, 0x10075e9c4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x9e0>
10075f6f4:     	b	0x10075edbc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xdd8>
10075f6f8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075f6fc:     	add	x8, x8, #0x9b8
10075f700:     	ldr	x1, [x8, #0x2b8]
10075f704:     	ldr	x2, [x1, #0x18]
10075f708:     	mov	x0, x27
10075f70c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10075f710:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075f714:     	add	x8, x8, #0x9b8
10075f718:     	str	x0, [x8]
10075f71c:     	tbnz	x0, #0x3f, 0x10075f72c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1748>
10075f720:     	add	x8, x20, x0, lsl #4
10075f724:     	ldr	x1, [x8, #0x8]
10075f728:     	cbnz	x1, 0x10075ea44 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xa60>
10075f72c:     	sub	x1, x29, #0xc0
10075f730:     	add	x2, sp, #0x190
10075f734:     	mov	x0, x21
10075f738:     	bl	0x10249af94 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run.cold.4>
10075f73c:     	tbnz	w0, #0x0, 0x10075ea84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xaa0>
10075f740:     	ldr	x1, [sp, #0x190]
10075f744:     	b	0x10075ea44 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xa60>
10075f748:     	mov	w1, #0x28               ; =40
10075f74c:     	ldur	x8, [x29, #-0xb0]
10075f750:     	cbnz	x8, 0x10075eee8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0xf04>
10075f754:     	b	0x10075f000 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x101c>
10075f758:     	stp	xzr, xzr, [sp, #0xd8]
10075f75c:     	stp	xzr, xzr, [sp, #0xe8]
10075f760:     	str	xzr, [sp, #0xf8]
10075f764:     	ldr	q0, [x21, #0x60]
10075f768:     	stur	q0, [x29, #-0xc0]
10075f76c:     	ldr	x8, [x21, #0x70]
10075f770:     	stur	x8, [x29, #-0xb0]
10075f774:     	stp	xzr, xzr, [x21, #0x68]
10075f778:     	str	xzr, [x21, #0x60]
10075f77c:     	mov	w23, #0x30              ; =48
10075f780:     	ldr	x25, [sp, #0xa8]
10075f784:     	b	0x10075f608 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1624>
10075f788:     	sub	x1, x29, #0xc0
10075f78c:     	sub	x2, x29, #0xe0
10075f790:     	sub	x3, x29, #0xa0
10075f794:     	mov	x0, x21
10075f798:     	bl	0x10249af24 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run.cold.3>
10075f79c:     	b	0x10075f7d0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x17ec>
10075f7a0:     	sub	x1, x29, #0xc0
10075f7a4:     	sub	x2, x29, #0xe0
10075f7a8:     	sub	x3, x29, #0xa0
10075f7ac:     	mov	x0, x21
10075f7b0:     	bl	0x10249aeb4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run.cold.2>
10075f7b4:     	b	0x10075f7d0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x17ec>
10075f7b8:     	sub	x1, x29, #0xc0
10075f7bc:     	sub	x3, x29, #0xe0
10075f7c0:     	sub	x4, x29, #0xa0
10075f7c4:     	mov	x0, x21
10075f7c8:     	mov	x2, x23
10075f7cc:     	bl	0x10249ae38 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run.cold.1>
10075f7d0:     	ldur	x27, [x29, #-0xe0]
10075f7d4:     	ldur	x23, [x29, #-0xa0]
10075f7d8:     	ldur	q0, [x29, #-0xc0]
10075f7dc:     	stur	q0, [x29, #-0xa0]
10075f7e0:     	ldur	x8, [x29, #-0xb0]
10075f7e4:     	stur	x8, [x29, #-0x90]
10075f7e8:     	stp	xzr, xzr, [x29, #-0xb8]
10075f7ec:     	stur	xzr, [x29, #-0xc0]
10075f7f0:     	ldr	x8, [x20]
10075f7f4:     	subs	x8, x8, #0x1
10075f7f8:     	str	x8, [x20]
10075f7fc:     	b.ne	0x10075f810 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x182c>
10075f800:     	ldr	x8, [x20, #0x8]
10075f804:     	ldr	x8, [x8, #0x30]
10075f808:     	mov	x0, x20
10075f80c:     	blr	x8
10075f810:     	ldur	q0, [x29, #-0xa0]
10075f814:     	stur	q0, [x29, #-0xe0]
10075f818:     	ldur	x8, [x29, #-0x90]
10075f81c:     	stur	x8, [x29, #-0xd0]
10075f820:     	stp	xzr, xzr, [x29, #-0xb8]
10075f824:     	stur	xzr, [x29, #-0xc0]
10075f828:     	cbz	x24, 0x10075f84c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1868>
10075f82c:     	ldr	x8, [x24]
10075f830:     	subs	x8, x8, #0x1
10075f834:     	str	x8, [x24]
10075f838:     	b.ne	0x10075f84c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1868>
10075f83c:     	ldr	x8, [x24, #0x8]
10075f840:     	ldr	x8, [x8, #0x30]
10075f844:     	mov	x0, x24
10075f848:     	blr	x8
10075f84c:     	cbz	x23, 0x10075f870 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x188c>
10075f850:     	ldr	x8, [x23]
10075f854:     	subs	x8, x8, #0x1
10075f858:     	str	x8, [x23]
10075f85c:     	b.ne	0x10075f870 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x188c>
10075f860:     	ldr	x8, [x23, #0x8]
10075f864:     	ldr	x8, [x8, #0x30]
10075f868:     	mov	x0, x23
10075f86c:     	blr	x8
10075f870:     	cbz	x27, 0x10075e7e4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x800>
10075f874:     	ldr	x8, [x27]
10075f878:     	subs	x8, x8, #0x1
10075f87c:     	str	x8, [x27]
10075f880:     	b.ne	0x10075e7e4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x800>
10075f884:     	ldr	x8, [x27, #0x8]
10075f888:     	ldr	x8, [x8, #0x30]
10075f88c:     	mov	x0, x27
10075f890:     	blr	x8
10075f894:     	b	0x10075e7e4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x800>
10075f898:     	stp	xzr, xzr, [sp, #0xd8]
10075f89c:     	stp	xzr, xzr, [sp, #0xe8]
10075f8a0:     	str	xzr, [sp, #0xf8]
10075f8a4:     	ldr	q0, [x21, #0x60]
10075f8a8:     	stur	q0, [x29, #-0xc0]
10075f8ac:     	ldr	x8, [x21, #0x70]
10075f8b0:     	stur	x8, [x29, #-0xb0]
10075f8b4:     	stp	xzr, xzr, [x21, #0x68]
10075f8b8:     	str	xzr, [x21, #0x60]
10075f8bc:     	mov	w23, #0x31              ; =49
10075f8c0:     	b	0x10075f608 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1624>
10075f8c4:     	ldr	q0, [x21, #0x60]
10075f8c8:     	stur	q0, [x29, #-0xc0]
10075f8cc:     	ldr	x8, [x21, #0x70]
10075f8d0:     	stur	x8, [x29, #-0xb0]
10075f8d4:     	stp	xzr, xzr, [x21, #0x68]
10075f8d8:     	str	xzr, [x21, #0x60]
10075f8dc:     	ldr	x8, [x23]
10075f8e0:     	subs	x8, x8, #0x1
10075f8e4:     	str	x8, [x23]
10075f8e8:     	b.ne	0x10075f8fc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1918>
10075f8ec:     	ldr	x8, [x23, #0x8]
10075f8f0:     	ldr	x8, [x8, #0x30]
10075f8f4:     	mov	x0, x23
10075f8f8:     	blr	x8
10075f8fc:     	stp	xzr, xzr, [sp, #0xd8]
10075f900:     	stp	xzr, xzr, [sp, #0xe8]
10075f904:     	str	xzr, [sp, #0xf8]
10075f908:     	mov	w23, #0x31              ; =49
10075f90c:     	ldp	x25, x27, [sp, #0xa8]
10075f910:     	b	0x10075fa00 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a1c>
10075f914:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075f918:     	ldr	x2, [x8, #0xb60]
10075f91c:     	sub	x1, x29, #0xc0
10075f920:     	mov	x0, x21
10075f924:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10075f928:     	stp	xzr, xzr, [sp, #0xd8]
10075f92c:     	stp	xzr, xzr, [sp, #0xe8]
10075f930:     	str	xzr, [sp, #0xf8]
10075f934:     	mov	x24, #0x0               ; =0
10075f938:     	str	xzr, [sp, #0x108]
10075f93c:     	str	xzr, [sp, #0xd0]
10075f940:     	b	0x10075f5cc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x15e8>
10075f944:     	ldr	x8, [x23, #0x8]
10075f948:     	ldr	x8, [x8, #0x30]
10075f94c:     	mov	x0, x23
10075f950:     	blr	x8
10075f954:     	ldr	x8, [x24]
10075f958:     	subs	x8, x8, #0x1
10075f95c:     	str	x8, [x24]
10075f960:     	b.ne	0x10075e640 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x65c>
10075f964:     	ldr	x8, [x24, #0x8]
10075f968:     	ldr	x8, [x8, #0x30]
10075f96c:     	mov	x0, x24
10075f970:     	blr	x8
10075f974:     	ldr	x1, [sp, #0xf8]
10075f978:     	cbnz	x1, 0x10075e648 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x664>
10075f97c:     	stp	xzr, xzr, [sp, #0xd8]
10075f980:     	stp	xzr, xzr, [sp, #0xe8]
10075f984:     	str	xzr, [sp, #0xf8]
10075f988:     	ldr	q0, [x21, #0x60]
10075f98c:     	stur	q0, [x29, #-0xc0]
10075f990:     	ldr	x8, [x21, #0x70]
10075f994:     	stur	x8, [x29, #-0xb0]
10075f998:     	stp	xzr, xzr, [x21, #0x68]
10075f99c:     	str	xzr, [x21, #0x60]
10075f9a0:     	mov	w23, #0x31              ; =49
10075f9a4:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
10075f9a8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075f9ac:     	ldr	x2, [x8, #0xb68]
10075f9b0:     	sub	x1, x29, #0xc0
10075f9b4:     	mov	x0, x21
10075f9b8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10075f9bc:     	stp	xzr, xzr, [sp, #0xd8]
10075f9c0:     	stp	xzr, xzr, [sp, #0xe8]
10075f9c4:     	str	xzr, [sp, #0xf8]
10075f9c8:     	mov	x24, #0x0               ; =0
10075f9cc:     	str	xzr, [sp, #0x108]
10075f9d0:     	b	0x10075f594 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x15b0>
10075f9d4:     	stp	xzr, xzr, [sp, #0xd8]
10075f9d8:     	stp	xzr, xzr, [sp, #0xe8]
10075f9dc:     	ldr	q0, [x21, #0x60]
10075f9e0:     	stur	q0, [x29, #-0xc0]
10075f9e4:     	ldr	x8, [x21, #0x70]
10075f9e8:     	stur	x8, [x29, #-0xb0]
10075f9ec:     	stp	xzr, xzr, [x21, #0x68]
10075f9f0:     	str	xzr, [x21, #0x60]
10075f9f4:     	mov	w23, #0x32              ; =50
10075f9f8:     	ldp	x25, x27, [sp, #0xa8]
10075f9fc:     	mov	x22, x20
10075fa00:     	ldr	x28, [sp, #0xb8]
10075fa04:     	ldr	x24, [sp, #0x100]
10075fa08:     	b	0x10075e81c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x838>
10075fa0c:     	ldr	x8, [x23]
10075fa10:     	add	x8, x8, #0x1
10075fa14:     	str	x8, [x23]
10075fa18:     	mov	x22, x23
10075fa1c:     	ldr	x9, [sp, #0xf0]
10075fa20:     	ldr	x8, [x9]
10075fa24:     	subs	x8, x8, #0x1
10075fa28:     	str	x8, [x9]
10075fa2c:     	b.ne	0x10075fa40 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a5c>
10075fa30:     	ldr	x0, [sp, #0xf0]
10075fa34:     	ldr	x8, [x0, #0x8]
10075fa38:     	ldr	x8, [x8, #0x30]
10075fa3c:     	blr	x8
10075fa40:     	ldr	x8, [x23]
10075fa44:     	subs	x8, x8, #0x1
10075fa48:     	str	x8, [x23]
10075fa4c:     	b.ne	0x10075fa60 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a7c>
10075fa50:     	ldr	x8, [x23, #0x8]
10075fa54:     	ldr	x8, [x8, #0x30]
10075fa58:     	mov	x0, x23
10075fa5c:     	blr	x8
10075fa60:     	mov	w8, #0x33               ; =51
10075fa64:     	str	w8, [x20, #0x28]
10075fa68:     	stur	x22, [x29, #-0xa0]
10075fa6c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075fa70:     	add	x8, x8, #0xbb0
10075fa74:     	ldr	q0, [x8]
10075fa78:     	sub	x8, x29, #0xa0
10075fa7c:     	stur	q0, [x8, #0x8]
10075fa80:     	sub	x2, x29, #0xa0
10075fa84:     	mov	x0, x21
10075fa88:     	mov	x1, x24
10075fa8c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10075fa90:     	mov	x23, x0
10075fa94:     	ldr	x8, [x22]
10075fa98:     	subs	x8, x8, #0x1
10075fa9c:     	str	x8, [x22]
10075faa0:     	b.ne	0x10075fab4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1ad0>
10075faa4:     	ldr	x8, [x22, #0x8]
10075faa8:     	ldr	x8, [x8, #0x30]
10075faac:     	mov	x0, x22
10075fab0:     	blr	x8
10075fab4:     	cbz	x23, 0x100760390 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x23ac>
10075fab8:     	ldr	x8, [x23]
10075fabc:     	subs	x8, x8, #0x1
10075fac0:     	str	x8, [x23]
10075fac4:     	b.ne	0x10075fad8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1af4>
10075fac8:     	ldr	x8, [x23, #0x8]
10075facc:     	ldr	x8, [x8, #0x30]
10075fad0:     	mov	x0, x23
10075fad4:     	blr	x8
10075fad8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075fadc:     	ldr	x2, [x8, #0xbc0]
10075fae0:     	mov	x0, x21
10075fae4:     	mov	x1, x19
10075fae8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075faec:     	cbz	x0, 0x100760368 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2384>
10075faf0:     	mov	x23, x0
10075faf4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075faf8:     	add	x8, x8, #0xbc8
10075fafc:     	ldr	x9, [x8]
10075fb00:     	mov	w10, #0x34              ; =52
10075fb04:     	str	w10, [x20, #0x28]
10075fb08:     	ldr	x10, [sp, #0xf0]
10075fb0c:     	stp	x10, x9, [x29, #-0xa0]
10075fb10:     	ldr	x3, [x8, #0x8]
10075fb14:     	sub	x2, x29, #0xa0
10075fb18:     	mov	x0, x21
10075fb1c:     	mov	x1, x23
10075fb20:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
10075fb24:     	mov	x24, x0
10075fb28:     	ldr	x8, [x23]
10075fb2c:     	subs	x8, x8, #0x1
10075fb30:     	str	x8, [x23]
10075fb34:     	b.ne	0x10075fb48 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1b64>
10075fb38:     	ldr	x8, [x23, #0x8]
10075fb3c:     	ldr	x8, [x8, #0x30]
10075fb40:     	mov	x0, x23
10075fb44:     	blr	x8
10075fb48:     	cbz	x24, 0x100760368 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2384>
10075fb4c:     	ldr	x8, [x24]
10075fb50:     	subs	x8, x8, #0x1
10075fb54:     	str	x8, [x24]
10075fb58:     	b.ne	0x10075fb6c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1b88>
10075fb5c:     	ldr	x8, [x24, #0x8]
10075fb60:     	ldr	x8, [x8, #0x30]
10075fb64:     	mov	x0, x24
10075fb68:     	blr	x8
10075fb6c:     	ldr	x2, [x28, #0x198]
10075fb70:     	str	xzr, [sp]
10075fb74:     	mov	x0, x21
10075fb78:     	ldr	x1, [sp, #0xc8]
10075fb7c:     	mov	x3, #0x0                ; =0
10075fb80:     	mov	x4, #0x0                ; =0
10075fb84:     	mov	x5, #0x0                ; =0
10075fb88:     	mov	x6, #0x0                ; =0
10075fb8c:     	mov	x7, #0x0                ; =0
10075fb90:     	bl	0x10240c868 <_BUILTIN_OPEN>
10075fb94:     	str	x0, [sp, #0xd8]
10075fb98:     	cbz	x0, 0x100760454 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2470>
10075fb9c:     	ldr	x2, [x28, #0xb0]
10075fba0:     	mov	x0, x21
10075fba4:     	ldr	x1, [sp, #0xd8]
10075fba8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10075fbac:     	cbz	x0, 0x100760418 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2434>
10075fbb0:     	mov	x23, x0
10075fbb4:     	mov	w8, #0x35               ; =53
10075fbb8:     	str	w8, [x20, #0x28]
10075fbbc:     	mov	x0, x21
10075fbc0:     	mov	x1, x23
10075fbc4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10075fbc8:     	str	x0, [sp, #0xe8]
10075fbcc:     	ldr	x8, [x23]
10075fbd0:     	subs	x8, x8, #0x1
10075fbd4:     	str	x8, [x23]
10075fbd8:     	b.ne	0x10075fbec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1c08>
10075fbdc:     	ldr	x8, [x23, #0x8]
10075fbe0:     	ldr	x8, [x8, #0x30]
10075fbe4:     	mov	x0, x23
10075fbe8:     	blr	x8
10075fbec:     	ldr	x8, [sp, #0xe8]
10075fbf0:     	cbz	x8, 0x100760418 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2434>
10075fbf4:     	ldr	x2, [x28, #0xb8]
10075fbf8:     	mov	x0, x21
10075fbfc:     	ldr	x1, [sp, #0xd8]
10075fc00:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10075fc04:     	str	x0, [sp, #0xa0]
10075fc08:     	cbz	x0, 0x10076041c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2438>
10075fc0c:     	ldp	x1, x3, [sp, #0xe8]
10075fc10:     	ldr	x8, [x1]
10075fc14:     	add	x8, x8, #0x1
10075fc18:     	str	x8, [x1]
10075fc1c:     	mov	w8, #0x36               ; =54
10075fc20:     	str	w8, [x20, #0x28]
10075fc24:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075fc28:     	ldr	x2, [x8, #0xbd8]
10075fc2c:     	mov	x0, x21
10075fc30:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10075fc34:     	cbz	x0, 0x100760484 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x24a0>
10075fc38:     	ldr	x8, [x0]
10075fc3c:     	subs	x8, x8, #0x1
10075fc40:     	str	x8, [x0]
10075fc44:     	b.ne	0x10075fc54 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1c70>
10075fc48:     	ldr	x8, [x0, #0x8]
10075fc4c:     	ldr	x8, [x8, #0x30]
10075fc50:     	blr	x8
10075fc54:     	cbz	x19, 0x1007604b0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x24cc>
10075fc58:     	ldp	x9, x8, [sp, #0xf0]
10075fc5c:     	str	x9, [sp, #0x98]
10075fc60:     	stp	x8, xzr, [sp, #0x80]
10075fc64:     	ldr	x2, [x27, #0xa30]
10075fc68:     	mov	x0, x21
10075fc6c:     	ldr	x1, [sp, #0xb8]
10075fc70:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075fc74:     	cbz	x0, 0x1007605e0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x25fc>
10075fc78:     	mov	x24, x0
10075fc7c:     	ldr	x0, [sp, #0x98]
10075fc80:     	mov	x1, x24
10075fc84:     	bl	0x10243582c <_RICH_COMPARE_LT_OBJECT_OBJECT_OBJECT>
10075fc88:     	mov	x23, x0
10075fc8c:     	ldr	x8, [x24]
10075fc90:     	subs	x8, x8, #0x1
10075fc94:     	str	x8, [x24]
10075fc98:     	b.ne	0x10075fcac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1cc8>
10075fc9c:     	ldr	x8, [x24, #0x8]
10075fca0:     	ldr	x8, [x8, #0x30]
10075fca4:     	mov	x0, x24
10075fca8:     	blr	x8
10075fcac:     	cbz	x23, 0x1007605e0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x25fc>
10075fcb0:     	mov	x0, x23
10075fcb4:     	bl	0x10075c8a0 <_CHECK_IF_TRUE>
10075fcb8:     	mov	x24, x0
10075fcbc:     	ldr	x8, [x23]
10075fcc0:     	subs	x8, x8, #0x1
10075fcc4:     	str	x8, [x23]
10075fcc8:     	b.ne	0x10075fcdc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1cf8>
10075fccc:     	ldr	x8, [x23, #0x8]
10075fcd0:     	ldr	x8, [x8, #0x30]
10075fcd4:     	mov	x0, x23
10075fcd8:     	blr	x8
10075fcdc:     	cbz	w24, 0x100760a88 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2aa4>
10075fce0:     	cmn	w24, #0x1
10075fce4:     	b.eq	0x100760640 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x265c>
10075fce8:     	bl	0x10075c77c <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$require>
10075fcec:     	cbz	x0, 0x100761134 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3150>
10075fcf0:     	mov	x24, x0
10075fcf4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075fcf8:     	ldr	x2, [x8, #0xb00]
10075fcfc:     	mov	x0, x21
10075fd00:     	mov	x1, x19
10075fd04:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
10075fd08:     	cbz	x0, 0x10076055c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2578>
10075fd0c:     	mov	x25, x0
10075fd10:     	mov	w8, #0x38               ; =56
10075fd14:     	str	w8, [x20, #0x28]
10075fd18:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075fd1c:     	ldr	x2, [x8, #0xb78]
10075fd20:     	mov	x0, x21
10075fd24:     	mov	x1, x25
10075fd28:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10075fd2c:     	mov	x23, x0
10075fd30:     	ldr	x8, [x25]
10075fd34:     	subs	x8, x8, #0x1
10075fd38:     	str	x8, [x25]
10075fd3c:     	b.ne	0x10075fd50 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1d6c>
10075fd40:     	ldr	x8, [x25, #0x8]
10075fd44:     	ldr	x8, [x8, #0x30]
10075fd48:     	mov	x0, x25
10075fd4c:     	blr	x8
10075fd50:     	cbz	x23, 0x10076055c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2578>
10075fd54:     	mov	x0, x23
10075fd58:     	bl	0x10075c8a0 <_CHECK_IF_TRUE>
10075fd5c:     	mov	x25, x0
10075fd60:     	ldr	x8, [x23]
10075fd64:     	subs	x8, x8, #0x1
10075fd68:     	str	x8, [x23]
10075fd6c:     	b.ne	0x10075fd80 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1d9c>
10075fd70:     	ldr	x8, [x23, #0x8]
10075fd74:     	ldr	x8, [x8, #0x30]
10075fd78:     	mov	x0, x23
10075fd7c:     	blr	x8
10075fd80:     	cmn	w25, #0x1
10075fd84:     	b.eq	0x10076055c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2578>
10075fd88:     	cmp	w25, #0x0
10075fd8c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075fd90:     	ldr	x8, [x8, #0x380]
10075fd94:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075fd98:     	ldr	x9, [x9, #0x3a0]
10075fd9c:     	csel	x8, x9, x8, eq
10075fda0:     	adrp	x10, 0x102600000 <__MergedGlobals.136+0xa38>
10075fda4:     	add	x10, x10, #0xb80
10075fda8:     	ldr	x9, [x10, #0x10]
10075fdac:     	mov	w11, #0x38              ; =56
10075fdb0:     	str	w11, [x20, #0x28]
10075fdb4:     	ldr	q0, [x10]
10075fdb8:     	sub	x10, x29, #0xa0
10075fdbc:     	stur	q0, [x10, #0x8]
10075fdc0:     	stur	x8, [x29, #-0xa0]
10075fdc4:     	stur	x9, [x29, #-0x88]
10075fdc8:     	sub	x2, x29, #0xa0
10075fdcc:     	mov	x0, x21
10075fdd0:     	mov	x1, x24
10075fdd4:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10075fdd8:     	cbz	x0, 0x10076055c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2578>
10075fddc:     	ldr	x8, [x0]
10075fde0:     	subs	x8, x8, #0x1
10075fde4:     	str	x8, [x0]
10075fde8:     	b.ne	0x10075fdf8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1e14>
10075fdec:     	ldr	x8, [x0, #0x8]
10075fdf0:     	ldr	x8, [x8, #0x30]
10075fdf4:     	blr	x8
10075fdf8:     	ldr	x2, [x28, #0x190]
10075fdfc:     	mov	x0, x21
10075fe00:     	ldr	x1, [sp, #0xe8]
10075fe04:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075fe08:     	str	x0, [sp, #0x90]
10075fe0c:     	cbz	x0, 0x100760614 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2630>
10075fe10:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075fe14:     	ldr	x0, [x8, #0xbe8]
10075fe18:     	bl	0x100761e3c <_LOOKUP_BUILTIN>
10075fe1c:     	mov	x22, x0
10075fe20:     	bl	0x100761ed8 <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$CHUNK_BYTES>
10075fe24:     	cbz	x0, 0x100761158 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3174>
10075fe28:     	mov	x25, x0
10075fe2c:     	ldr	x2, [x27, #0xa30]
10075fe30:     	mov	x0, x21
10075fe34:     	ldr	x1, [sp, #0xb8]
10075fe38:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075fe3c:     	cbz	x0, 0x10076057c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2598>
10075fe40:     	mov	x24, x0
10075fe44:     	ldr	x1, [sp, #0x98]
10075fe48:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
10075fe4c:     	mov	x23, x0
10075fe50:     	ldr	x8, [x24]
10075fe54:     	subs	x8, x8, #0x1
10075fe58:     	str	x8, [x24]
10075fe5c:     	b.ne	0x10075fe70 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1e8c>
10075fe60:     	ldr	x8, [x24, #0x8]
10075fe64:     	ldr	x8, [x8, #0x30]
10075fe68:     	mov	x0, x24
10075fe6c:     	blr	x8
10075fe70:     	cbz	x23, 0x10076057c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2598>
10075fe74:     	mov	w8, #0x39               ; =57
10075fe78:     	str	w8, [x20, #0x28]
10075fe7c:     	stp	x25, x23, [x29, #-0xa0]
10075fe80:     	sub	x2, x29, #0xa0
10075fe84:     	mov	x0, x21
10075fe88:     	mov	x1, x22
10075fe8c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10075fe90:     	mov	x25, x0
10075fe94:     	ldr	x8, [x23]
10075fe98:     	subs	x8, x8, #0x1
10075fe9c:     	str	x8, [x23]
10075fea0:     	b.ne	0x10075feb4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1ed0>
10075fea4:     	ldr	x8, [x23, #0x8]
10075fea8:     	ldr	x8, [x8, #0x30]
10075feac:     	mov	x0, x23
10075feb0:     	blr	x8
10075feb4:     	cbz	x25, 0x10076057c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2598>
10075feb8:     	mov	w8, #0x39               ; =57
10075febc:     	str	w8, [x20, #0x28]
10075fec0:     	mov	x0, x21
10075fec4:     	ldr	x23, [sp, #0x90]
10075fec8:     	mov	x1, x23
10075fecc:     	mov	x2, x25
10075fed0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10075fed4:     	str	x0, [sp, #0xe0]
10075fed8:     	ldr	x8, [x23]
10075fedc:     	subs	x8, x8, #0x1
10075fee0:     	str	x8, [x23]
10075fee4:     	b.eq	0x10075ff04 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1f20>
10075fee8:     	ldr	x8, [x25]
10075feec:     	subs	x8, x8, #0x1
10075fef0:     	str	x8, [x25]
10075fef4:     	b.eq	0x10075ff24 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1f40>
10075fef8:     	ldr	x8, [sp, #0xe0]
10075fefc:     	cbnz	x8, 0x10075ff3c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1f58>
10075ff00:     	b	0x100760614 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2630>
10075ff04:     	ldr	x0, [sp, #0x90]
10075ff08:     	ldr	x8, [x0, #0x8]
10075ff0c:     	ldr	x8, [x8, #0x30]
10075ff10:     	blr	x8
10075ff14:     	ldr	x8, [x25]
10075ff18:     	subs	x8, x8, #0x1
10075ff1c:     	str	x8, [x25]
10075ff20:     	b.ne	0x10075fef8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1f14>
10075ff24:     	ldr	x8, [x25, #0x8]
10075ff28:     	ldr	x8, [x8, #0x30]
10075ff2c:     	mov	x0, x25
10075ff30:     	blr	x8
10075ff34:     	ldr	x8, [sp, #0xe0]
10075ff38:     	cbz	x8, 0x100760614 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2630>
10075ff3c:     	ldr	x8, [sp, #0x88]
10075ff40:     	cbz	x8, 0x10075ff68 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1f84>
10075ff44:     	ldr	x9, [sp, #0x88]
10075ff48:     	ldr	x8, [x9]
10075ff4c:     	subs	x8, x8, #0x1
10075ff50:     	str	x8, [x9]
10075ff54:     	b.ne	0x10075ff68 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1f84>
10075ff58:     	ldr	x0, [sp, #0x88]
10075ff5c:     	ldr	x8, [x0, #0x8]
10075ff60:     	ldr	x8, [x8, #0x30]
10075ff64:     	blr	x8
10075ff68:     	bl	0x10075c77c <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$require>
10075ff6c:     	cbz	x0, 0x100761194 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x31b0>
10075ff70:     	mov	x23, x0
10075ff74:     	ldr	x0, [sp, #0xe0]
10075ff78:     	bl	0x10075c8a0 <_CHECK_IF_TRUE>
10075ff7c:     	cmn	w0, #0x1
10075ff80:     	b.eq	0x1007609d4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x29f0>
10075ff84:     	cmp	w0, #0x0
10075ff88:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075ff8c:     	ldr	x8, [x8, #0x380]
10075ff90:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075ff94:     	ldr	x9, [x9, #0x3a0]
10075ff98:     	csel	x8, x8, x9, eq
10075ff9c:     	mov	w9, #0x3a               ; =58
10075ffa0:     	str	w9, [x20, #0x28]
10075ffa4:     	stur	x8, [x29, #-0xa0]
10075ffa8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075ffac:     	add	x8, x8, #0xbf8
10075ffb0:     	ldr	q0, [x8]
10075ffb4:     	sub	x8, x29, #0xa0
10075ffb8:     	stur	q0, [x8, #0x8]
10075ffbc:     	sub	x2, x29, #0xa0
10075ffc0:     	mov	x0, x21
10075ffc4:     	mov	x1, x23
10075ffc8:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10075ffcc:     	cbz	x0, 0x1007609d4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x29f0>
10075ffd0:     	ldr	x8, [x0]
10075ffd4:     	subs	x8, x8, #0x1
10075ffd8:     	str	x8, [x0]
10075ffdc:     	b.ne	0x10075ffec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2008>
10075ffe0:     	ldr	x8, [x0, #0x8]
10075ffe4:     	ldr	x8, [x8, #0x30]
10075ffe8:     	blr	x8
10075ffec:     	ldr	x8, [sp, #0xa8]
10075fff0:     	cbz	x8, 0x100760e38 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2e54>
10075fff4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075fff8:     	ldr	x2, [x8, #0x9e0]
10075fffc:     	mov	x0, x21
100760000:     	ldr	x1, [sp, #0xa8]
100760004:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100760008:     	cbz	x0, 0x100760a68 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2a84>
10076000c:     	mov	x23, x0
100760010:     	mov	x0, x21
100760014:     	mov	w1, #0x3                ; =3
100760018:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10076001c:     	mov	x24, x0
100760020:     	ldr	x9, [sp, #0x100]
100760024:     	ldr	x8, [x9]
100760028:     	add	x8, x8, #0x1
10076002c:     	str	x8, [x9]
100760030:     	str	x9, [x0, #0x18]
100760034:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
100760038:     	add	x25, x25, #0xae0
10076003c:     	ldr	x1, [x25, #0x130]
100760040:     	mov	x0, x21
100760044:     	bl	0x10240e0dc <_DICT_COPY>
100760048:     	str	x0, [x24, #0x20]
10076004c:     	ldr	x22, [x25]
100760050:     	mov	w0, #0x1                ; =1
100760054:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100760058:     	mov	x25, x0
10076005c:     	mov	x1, x22
100760060:     	ldr	x2, [sp, #0x98]
100760064:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100760068:     	str	x25, [x24, #0x28]
10076006c:     	stur	x24, [x29, #-0xa0]
100760070:     	sub	x1, x29, #0xa0
100760074:     	mov	x0, x21
100760078:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
10076007c:     	cbz	x0, 0x100760e90 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2eac>
100760080:     	mov	x24, x0
100760084:     	mov	w8, #0x3b               ; =59
100760088:     	str	w8, [x20, #0x28]
10076008c:     	ldr	x8, [sp, #0xc0]
100760090:     	stp	x8, x0, [x29, #-0xa0]
100760094:     	ldr	x8, [sp, #0xe0]
100760098:     	stur	x8, [x29, #-0x90]
10076009c:     	sub	x2, x29, #0xa0
1007600a0:     	mov	x0, x21
1007600a4:     	mov	x1, x23
1007600a8:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1007600ac:     	str	x0, [sp, #0x90]
1007600b0:     	ldr	x8, [x23]
1007600b4:     	subs	x8, x8, #0x1
1007600b8:     	str	x8, [x23]
1007600bc:     	b.eq	0x1007600dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x20f8>
1007600c0:     	ldr	x8, [x24]
1007600c4:     	subs	x8, x8, #0x1
1007600c8:     	str	x8, [x24]
1007600cc:     	b.eq	0x1007600fc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2118>
1007600d0:     	ldr	x8, [sp, #0x90]
1007600d4:     	cbnz	x8, 0x100760114 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2130>
1007600d8:     	b	0x100760a68 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2a84>
1007600dc:     	ldr	x8, [x23, #0x8]
1007600e0:     	ldr	x8, [x8, #0x30]
1007600e4:     	mov	x0, x23
1007600e8:     	blr	x8
1007600ec:     	ldr	x8, [x24]
1007600f0:     	subs	x8, x8, #0x1
1007600f4:     	str	x8, [x24]
1007600f8:     	b.ne	0x1007600d0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x20ec>
1007600fc:     	ldr	x8, [x24, #0x8]
100760100:     	ldr	x8, [x8, #0x30]
100760104:     	mov	x0, x24
100760108:     	blr	x8
10076010c:     	ldr	x8, [sp, #0x90]
100760110:     	cbz	x8, 0x100760a68 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2a84>
100760114:     	ldr	x9, [sp, #0x80]
100760118:     	ldr	x8, [x9]
10076011c:     	subs	x8, x8, #0x1
100760120:     	str	x8, [x9]
100760124:     	b.ne	0x100760138 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2154>
100760128:     	ldr	x0, [sp, #0x80]
10076012c:     	ldr	x8, [x0, #0x8]
100760130:     	ldr	x8, [x8, #0x30]
100760134:     	blr	x8
100760138:     	bl	0x10075c77c <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$require>
10076013c:     	str	x0, [sp, #0x88]
100760140:     	cbz	x0, 0x1007611ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x31c8>
100760144:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100760148:     	ldr	x2, [x8, #0xae0]
10076014c:     	mov	x0, x21
100760150:     	ldr	x1, [sp, #0x90]
100760154:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
100760158:     	cbz	x0, 0x100760ec0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2edc>
10076015c:     	mov	x24, x0
100760160:     	ldr	x0, [sp, #0x98]
100760164:     	mov	x1, x24
100760168:     	bl	0x10243582c <_RICH_COMPARE_LT_OBJECT_OBJECT_OBJECT>
10076016c:     	mov	x23, x0
100760170:     	cbz	x0, 0x1007609f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2a10>
100760174:     	mov	x0, x23
100760178:     	bl	0x10075c8a0 <_CHECK_IF_TRUE>
10076017c:     	cbz	w0, 0x1007601d8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x21f4>
100760180:     	cmn	w0, #0x1
100760184:     	b.eq	0x1007609f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2a10>
100760188:     	ldr	x2, [x27, #0xa30]
10076018c:     	mov	x0, x21
100760190:     	ldr	x1, [sp, #0xb8]
100760194:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100760198:     	cbz	x0, 0x1007609f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2a10>
10076019c:     	mov	x25, x0
1007601a0:     	mov	x0, x24
1007601a4:     	mov	x1, x25
1007601a8:     	bl	0x1024330e4 <_RICH_COMPARE_LE_OBJECT_OBJECT_OBJECT>
1007601ac:     	mov	x22, x0
1007601b0:     	ldr	x8, [x25]
1007601b4:     	subs	x8, x8, #0x1
1007601b8:     	str	x8, [x25]
1007601bc:     	b.ne	0x1007601d0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x21ec>
1007601c0:     	ldr	x8, [x25, #0x8]
1007601c4:     	ldr	x8, [x8, #0x30]
1007601c8:     	mov	x0, x25
1007601cc:     	blr	x8
1007601d0:     	cbnz	x22, 0x1007601e8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2204>
1007601d4:     	b	0x1007609f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2a10>
1007601d8:     	ldr	x8, [x23]
1007601dc:     	add	x8, x8, #0x1
1007601e0:     	str	x8, [x23]
1007601e4:     	mov	x22, x23
1007601e8:     	ldr	x8, [x24]
1007601ec:     	subs	x8, x8, #0x1
1007601f0:     	str	x8, [x24]
1007601f4:     	b.ne	0x100760208 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2224>
1007601f8:     	ldr	x8, [x24, #0x8]
1007601fc:     	ldr	x8, [x8, #0x30]
100760200:     	mov	x0, x24
100760204:     	blr	x8
100760208:     	ldr	x8, [x23]
10076020c:     	subs	x8, x8, #0x1
100760210:     	str	x8, [x23]
100760214:     	b.ne	0x100760228 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2244>
100760218:     	ldr	x8, [x23, #0x8]
10076021c:     	ldr	x8, [x8, #0x30]
100760220:     	mov	x0, x23
100760224:     	blr	x8
100760228:     	adrp	x9, 0x102600000 <__MergedGlobals.136+0xa38>
10076022c:     	add	x9, x9, #0xbb0
100760230:     	ldr	x8, [x9]
100760234:     	ldr	x9, [x9, #0x68]
100760238:     	mov	w10, #0x3c              ; =60
10076023c:     	str	w10, [x20, #0x28]
100760240:     	stp	x22, x8, [x29, #-0xa0]
100760244:     	stur	x9, [x29, #-0x90]
100760248:     	sub	x2, x29, #0xa0
10076024c:     	mov	x0, x21
100760250:     	ldr	x1, [sp, #0x88]
100760254:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100760258:     	mov	x23, x0
10076025c:     	ldr	x8, [x22]
100760260:     	subs	x8, x8, #0x1
100760264:     	str	x8, [x22]
100760268:     	b.ne	0x10076027c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2298>
10076026c:     	ldr	x8, [x22, #0x8]
100760270:     	ldr	x8, [x8, #0x30]
100760274:     	mov	x0, x22
100760278:     	blr	x8
10076027c:     	cbz	x23, 0x100760efc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2f18>
100760280:     	ldr	x8, [x23]
100760284:     	subs	x8, x8, #0x1
100760288:     	str	x8, [x23]
10076028c:     	b.ne	0x1007602a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x22bc>
100760290:     	ldr	x8, [x23, #0x8]
100760294:     	ldr	x8, [x8, #0x30]
100760298:     	mov	x0, x23
10076029c:     	blr	x8
1007602a0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007602a4:     	ldr	x2, [x8, #0xae0]
1007602a8:     	mov	x0, x21
1007602ac:     	ldr	x1, [sp, #0x90]
1007602b0:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
1007602b4:     	cbz	x0, 0x100760f1c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2f38>
1007602b8:     	mov	x24, x0
1007602bc:     	ldr	x8, [x0]
1007602c0:     	add	x8, x8, #0x1
1007602c4:     	str	x8, [x0]
1007602c8:     	ldr	x9, [sp, #0x98]
1007602cc:     	ldr	x8, [x9]
1007602d0:     	subs	x8, x8, #0x1
1007602d4:     	str	x8, [x9]
1007602d8:     	b.ne	0x1007602ec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2308>
1007602dc:     	ldr	x0, [sp, #0x98]
1007602e0:     	ldr	x8, [x0, #0x8]
1007602e4:     	ldr	x8, [x8, #0x30]
1007602e8:     	blr	x8
1007602ec:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007602f0:     	ldr	x2, [x8, #0xae0]
1007602f4:     	mov	x0, x21
1007602f8:     	mov	x1, x19
1007602fc:     	mov	x3, x24
100760300:     	bl	0x10075cfa4 <_SET_SUBSCRIPT>
100760304:     	tbz	w0, #0x0, 0x100760f44 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2f60>
100760308:     	ldr	x8, [x24]
10076030c:     	subs	x8, x8, #0x1
100760310:     	str	x8, [x24]
100760314:     	b.ne	0x100760328 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2344>
100760318:     	ldr	x8, [x24, #0x8]
10076031c:     	ldr	x8, [x8, #0x30]
100760320:     	mov	x0, x24
100760324:     	blr	x8
100760328:     	mov	x0, x21
10076032c:     	bl	0x10075cb48 <_CONSIDER_THREADING>
100760330:     	ldr	x9, [sp, #0xe0]
100760334:     	str	x24, [sp, #0x98]
100760338:     	ldr	x8, [sp, #0x90]
10076033c:     	stp	x8, x9, [sp, #0x80]
100760340:     	tbnz	w0, #0x0, 0x10075fc64 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1c80>
100760344:     	ldr	q0, [x21, #0x60]
100760348:     	stur	q0, [x29, #-0xc0]
10076034c:     	ldr	x8, [x21, #0x70]
100760350:     	stur	x8, [x29, #-0xb0]
100760354:     	stp	xzr, xzr, [x21, #0x68]
100760358:     	str	xzr, [x21, #0x60]
10076035c:     	mov	w1, #0x37               ; =55
100760360:     	str	x24, [sp, #0x98]
100760364:     	b	0x10076066c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2688>
100760368:     	stp	xzr, xzr, [sp, #0xd8]
10076036c:     	str	xzr, [sp, #0xe8]
100760370:     	ldr	q0, [x21, #0x60]
100760374:     	stur	q0, [x29, #-0xc0]
100760378:     	ldr	x8, [x21, #0x70]
10076037c:     	stur	x8, [x29, #-0xb0]
100760380:     	stp	xzr, xzr, [x21, #0x68]
100760384:     	str	xzr, [x21, #0x60]
100760388:     	mov	w23, #0x34              ; =52
10076038c:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
100760390:     	stp	xzr, xzr, [sp, #0xd8]
100760394:     	str	xzr, [sp, #0xe8]
100760398:     	ldr	q0, [x21, #0x60]
10076039c:     	stur	q0, [x29, #-0xc0]
1007603a0:     	ldr	x8, [x21, #0x70]
1007603a4:     	stur	x8, [x29, #-0xb0]
1007603a8:     	stp	xzr, xzr, [x21, #0x68]
1007603ac:     	str	xzr, [x21, #0x60]
1007603b0:     	mov	w23, #0x33              ; =51
1007603b4:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
1007603b8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007603bc:     	ldr	x2, [x8, #0xb70]
1007603c0:     	sub	x1, x29, #0xc0
1007603c4:     	mov	x0, x21
1007603c8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007603cc:     	stp	xzr, xzr, [sp, #0xd8]
1007603d0:     	stp	xzr, xzr, [sp, #0xe8]
1007603d4:     	str	xzr, [sp, #0xf8]
1007603d8:     	mov	x24, #0x0               ; =0
1007603dc:     	str	xzr, [sp, #0x108]
1007603e0:     	mov	w23, #0x2e              ; =46
1007603e4:     	b	0x10075f608 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1624>
1007603e8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007603ec:     	ldr	x2, [x8, #0xa10]
1007603f0:     	sub	x1, x29, #0xc0
1007603f4:     	mov	x0, x21
1007603f8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007603fc:     	stp	xzr, xzr, [sp, #0xd8]
100760400:     	stp	xzr, xzr, [sp, #0xe8]
100760404:     	str	xzr, [sp, #0xf8]
100760408:     	mov	x24, #0x0               ; =0
10076040c:     	mov	w23, #0x2f              ; =47
100760410:     	b	0x10075f608 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1624>
100760414:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100760418:     	str	xzr, [sp, #0xe8]
10076041c:     	mov	x8, x21
100760420:     	ldr	x11, [x8, #0x60]!
100760424:     	ldp	x9, x10, [x21, #0x68]
100760428:     	stp	x11, x9, [x29, #-0xc0]
10076042c:     	stur	x10, [x29, #-0xb0]
100760430:     	stp	xzr, xzr, [x8, #0x8]
100760434:     	str	xzr, [x8]
100760438:     	mov	w23, #0x35              ; =53
10076043c:     	ldr	x8, [sp, #0xf8]
100760440:     	str	x8, [sp, #0x90]
100760444:     	ldp	x24, x8, [sp, #0xe8]
100760448:     	stp	x8, xzr, [sp, #0x98]
10076044c:     	stp	xzr, xzr, [sp, #0xe0]
100760450:     	b	0x10076084c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2868>
100760454:     	stp	xzr, xzr, [sp, #0xe0]
100760458:     	ldr	q0, [x21, #0x60]
10076045c:     	stur	q0, [x29, #-0xc0]
100760460:     	ldr	x8, [x21, #0x70]
100760464:     	stur	x8, [x29, #-0xb0]
100760468:     	stp	xzr, xzr, [x21, #0x68]
10076046c:     	str	xzr, [x21, #0x60]
100760470:     	str	x8, [sp, #0x1e0]
100760474:     	ldur	q0, [x29, #-0xc0]
100760478:     	str	q0, [sp, #0x1d0]
10076047c:     	mov	w23, #0x35              ; =53
100760480:     	b	0x1007608e0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x28fc>
100760484:     	str	xzr, [sp, #0xe0]
100760488:     	ldr	q0, [x21, #0x60]
10076048c:     	stur	q0, [x29, #-0xc0]
100760490:     	ldr	x8, [x21, #0x70]
100760494:     	stur	x8, [x29, #-0xb0]
100760498:     	stp	xzr, xzr, [x21, #0x68]
10076049c:     	str	xzr, [x21, #0x60]
1007604a0:     	mov	w1, #0x36               ; =54
1007604a4:     	ldr	x8, [sp, #0xf0]
1007604a8:     	str	x8, [sp, #0x98]
1007604ac:     	b	0x10076060c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2628>
1007604b0:     	ldr	x2, [x27, #0xa30]
1007604b4:     	mov	x0, x21
1007604b8:     	ldr	x1, [sp, #0xb8]
1007604bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007604c0:     	cbz	x0, 0x10076054c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2568>
1007604c4:     	mov	x24, x0
1007604c8:     	ldr	x0, [sp, #0xf0]
1007604cc:     	mov	x1, x24
1007604d0:     	bl	0x10243582c <_RICH_COMPARE_LT_OBJECT_OBJECT_OBJECT>
1007604d4:     	mov	x23, x0
1007604d8:     	ldr	x8, [x24]
1007604dc:     	subs	x8, x8, #0x1
1007604e0:     	str	x8, [x24]
1007604e4:     	b.ne	0x1007604f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2514>
1007604e8:     	ldr	x8, [x24, #0x8]
1007604ec:     	ldr	x8, [x8, #0x30]
1007604f0:     	mov	x0, x24
1007604f4:     	blr	x8
1007604f8:     	cbz	x23, 0x10076054c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2568>
1007604fc:     	mov	x0, x23
100760500:     	bl	0x10075c8a0 <_CHECK_IF_TRUE>
100760504:     	mov	x24, x0
100760508:     	ldr	x8, [x23]
10076050c:     	subs	x8, x8, #0x1
100760510:     	str	x8, [x23]
100760514:     	b.ne	0x100760528 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2544>
100760518:     	ldr	x8, [x23, #0x8]
10076051c:     	ldr	x8, [x8, #0x30]
100760520:     	mov	x0, x23
100760524:     	blr	x8
100760528:     	str	xzr, [sp, #0x88]
10076052c:     	cmn	w24, #0x1
100760530:     	b.eq	0x100760634 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2650>
100760534:     	cbnz	w24, 0x100760970 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x298c>
100760538:     	ldr	x8, [sp, #0x88]
10076053c:     	str	x8, [sp, #0xe0]
100760540:     	ldp	x9, x8, [sp, #0xf0]
100760544:     	str	x9, [sp, #0x98]
100760548:     	b	0x100760a90 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2aac>
10076054c:     	str	xzr, [sp, #0x88]
100760550:     	ldr	x8, [sp, #0xf0]
100760554:     	str	x8, [sp, #0x98]
100760558:     	b	0x1007605e8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2604>
10076055c:     	ldr	q0, [x21, #0x60]
100760560:     	stur	q0, [x29, #-0xc0]
100760564:     	ldr	x8, [x21, #0x70]
100760568:     	stur	x8, [x29, #-0xb0]
10076056c:     	stp	xzr, xzr, [x21, #0x68]
100760570:     	str	xzr, [x21, #0x60]
100760574:     	mov	w1, #0x38               ; =56
100760578:     	b	0x10076065c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2678>
10076057c:     	ldr	q0, [x21, #0x60]
100760580:     	stur	q0, [x29, #-0xc0]
100760584:     	ldr	x8, [x21, #0x70]
100760588:     	stur	x8, [x29, #-0xb0]
10076058c:     	stp	xzr, xzr, [x21, #0x68]
100760590:     	str	xzr, [x21, #0x60]
100760594:     	ldr	x9, [sp, #0x90]
100760598:     	ldr	x8, [x9]
10076059c:     	subs	x8, x8, #0x1
1007605a0:     	str	x8, [x9]
1007605a4:     	b.ne	0x10076062c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2648>
1007605a8:     	ldr	x0, [sp, #0x90]
1007605ac:     	ldr	x8, [x0, #0x8]
1007605b0:     	ldr	x8, [x8, #0x30]
1007605b4:     	blr	x8
1007605b8:     	b	0x10076062c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2648>
1007605bc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007605c0:     	ldr	x2, [x8, #0xa10]
1007605c4:     	sub	x1, x29, #0xc0
1007605c8:     	mov	x0, x21
1007605cc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007605d0:     	stp	xzr, xzr, [sp, #0xd8]
1007605d4:     	str	xzr, [sp, #0xe8]
1007605d8:     	mov	w23, #0x33              ; =51
1007605dc:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
1007605e0:     	ldr	x8, [sp, #0x80]
1007605e4:     	str	x8, [sp, #0xf8]
1007605e8:     	ldr	q0, [x21, #0x60]
1007605ec:     	stur	q0, [x29, #-0xc0]
1007605f0:     	ldr	x8, [x21, #0x70]
1007605f4:     	stur	x8, [x29, #-0xb0]
1007605f8:     	stp	xzr, xzr, [x21, #0x68]
1007605fc:     	str	xzr, [x21, #0x60]
100760600:     	mov	w1, #0x37               ; =55
100760604:     	ldr	x8, [sp, #0x88]
100760608:     	str	x8, [sp, #0xe0]
10076060c:     	ldr	x8, [sp, #0xf8]
100760610:     	b	0x100760668 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2684>
100760614:     	ldr	q0, [x21, #0x60]
100760618:     	stur	q0, [x29, #-0xc0]
10076061c:     	ldr	x8, [x21, #0x70]
100760620:     	stur	x8, [x29, #-0xb0]
100760624:     	stp	xzr, xzr, [x21, #0x68]
100760628:     	str	xzr, [x21, #0x60]
10076062c:     	mov	w1, #0x39               ; =57
100760630:     	b	0x10076065c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2678>
100760634:     	ldp	x9, x8, [sp, #0xf0]
100760638:     	str	x9, [sp, #0x98]
10076063c:     	str	x8, [sp, #0x80]
100760640:     	ldr	q0, [x21, #0x60]
100760644:     	stur	q0, [x29, #-0xc0]
100760648:     	ldr	x8, [x21, #0x70]
10076064c:     	stur	x8, [x29, #-0xb0]
100760650:     	stp	xzr, xzr, [x21, #0x68]
100760654:     	str	xzr, [x21, #0x60]
100760658:     	mov	w1, #0x37               ; =55
10076065c:     	ldr	x8, [sp, #0x88]
100760660:     	str	x8, [sp, #0xe0]
100760664:     	ldr	x8, [sp, #0x80]
100760668:     	str	x8, [sp, #0x90]
10076066c:     	ldur	q0, [x29, #-0xc0]
100760670:     	stur	q0, [x29, #-0xe0]
100760674:     	ldur	x8, [x29, #-0xb0]
100760678:     	stur	x8, [x29, #-0xd0]
10076067c:     	stp	xzr, xzr, [x29, #-0xb8]
100760680:     	stur	xzr, [x29, #-0xc0]
100760684:     	ldr	x25, [x21, #0x140]
100760688:     	cbz	x25, 0x100760698 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x26b4>
10076068c:     	ldr	x8, [x25]
100760690:     	add	x8, x8, #0x1
100760694:     	str	x8, [x25]
100760698:     	ldur	x23, [x29, #-0xd0]
10076069c:     	mov	x0, x20
1007606a0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007606a4:     	mov	x22, x0
1007606a8:     	cbz	x23, 0x1007606bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x26d8>
1007606ac:     	str	x23, [x22, #0x10]
1007606b0:     	ldr	x8, [x23]
1007606b4:     	add	x8, x8, #0x1
1007606b8:     	str	x8, [x23]
1007606bc:     	ldur	x0, [x29, #-0xd0]
1007606c0:     	cbz	x0, 0x1007606e0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x26fc>
1007606c4:     	ldr	x8, [x0]
1007606c8:     	subs	x8, x8, #0x1
1007606cc:     	str	x8, [x0]
1007606d0:     	b.ne	0x1007606e0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x26fc>
1007606d4:     	ldr	x8, [x0, #0x8]
1007606d8:     	ldr	x8, [x8, #0x30]
1007606dc:     	blr	x8
1007606e0:     	stur	x22, [x29, #-0xd0]
1007606e4:     	sub	x1, x29, #0xe0
1007606e8:     	mov	x0, x21
1007606ec:     	bl	0x10075d0c8 <_PUBLISH_CURRENT_EXCEPTION>
1007606f0:     	ldr	x8, [x21, #0x140]
1007606f4:     	ldr	x1, [x8, #0x8]
1007606f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007606fc:     	ldr	x8, [x8, #0xc0]
100760700:     	ldr	x2, [x8]
100760704:     	mov	x0, x21
100760708:     	bl	0x10075d208 <_EXCEPTION_MATCH_BOOL>
10076070c:     	mov	x22, x0
100760710:     	cbz	w0, 0x1007607ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x27c8>
100760714:     	ldr	x8, [x21, #0x140]
100760718:     	ldr	x9, [x8, #0x8]
10076071c:     	ldr	x10, [x8, #0x28]
100760720:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100760724:     	ldr	x11, [x11, #0x388]
100760728:     	cmp	x10, #0x0
10076072c:     	csel	x10, x11, x10, eq
100760730:     	mov	w11, #0x35              ; =53
100760734:     	str	w11, [x20, #0x28]
100760738:     	stp	x9, x8, [x29, #-0x80]
10076073c:     	stur	x10, [x29, #-0x70]
100760740:     	sub	x2, x29, #0x80
100760744:     	mov	x0, x21
100760748:     	ldr	x1, [sp, #0xa0]
10076074c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100760750:     	cbz	x0, 0x10076078c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x27a8>
100760754:     	mov	x23, x0
100760758:     	bl	0x10075c8a0 <_CHECK_IF_TRUE>
10076075c:     	mov	x24, x0
100760760:     	ldr	x8, [x23]
100760764:     	subs	x8, x8, #0x1
100760768:     	str	x8, [x23]
10076076c:     	b.ne	0x100760780 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x279c>
100760770:     	ldr	x8, [x23, #0x8]
100760774:     	ldr	x8, [x8, #0x30]
100760778:     	mov	x0, x23
10076077c:     	blr	x8
100760780:     	cbz	w24, 0x1007607ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x27c8>
100760784:     	cmn	w24, #0x1
100760788:     	b.ne	0x100760938 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2954>
10076078c:     	ldr	q0, [x21, #0x60]
100760790:     	stur	q0, [x29, #-0xc0]
100760794:     	ldr	x8, [x21, #0x70]
100760798:     	stur	x8, [x29, #-0xb0]
10076079c:     	stp	xzr, xzr, [x21, #0x68]
1007607a0:     	str	xzr, [x21, #0x60]
1007607a4:     	mov	w23, #0x35              ; =53
1007607a8:     	b	0x1007607dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x27f8>
1007607ac:     	sub	x1, x29, #0xc0
1007607b0:     	mov	x0, x21
1007607b4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007607b8:     	tbz	w0, #0x0, 0x100761184 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x31a0>
1007607bc:     	mov	w23, #0x0               ; =0
1007607c0:     	ldur	x8, [x29, #-0xb0]
1007607c4:     	cbz	x8, 0x1007607dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x27f8>
1007607c8:     	ldr	x9, [x8, #0x18]
1007607cc:     	cmp	x9, x20
1007607d0:     	b.ne	0x1007607dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x27f8>
1007607d4:     	ldr	w8, [x8, #0x24]
1007607d8:     	str	w8, [x20, #0x28]
1007607dc:     	ldur	q0, [x29, #-0xc0]
1007607e0:     	stur	q0, [x29, #-0x80]
1007607e4:     	ldur	x8, [x29, #-0xb0]
1007607e8:     	stur	x8, [x29, #-0x70]
1007607ec:     	stp	xzr, xzr, [x29, #-0xb8]
1007607f0:     	stur	xzr, [x29, #-0xc0]
1007607f4:     	ldr	x0, [x21, #0x140]
1007607f8:     	str	x25, [x21, #0x140]
1007607fc:     	cbz	x0, 0x10076081c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2838>
100760800:     	ldr	x8, [x0]
100760804:     	subs	x8, x8, #0x1
100760808:     	str	x8, [x0]
10076080c:     	b.ne	0x10076081c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2838>
100760810:     	ldr	x8, [x0, #0x8]
100760814:     	ldr	x8, [x8, #0x30]
100760818:     	blr	x8
10076081c:     	ldur	q0, [x29, #-0x80]
100760820:     	stur	q0, [x29, #-0x100]
100760824:     	ldur	x8, [x29, #-0x70]
100760828:     	stur	x8, [x29, #-0xf0]
10076082c:     	stp	xzr, xzr, [x29, #-0xb8]
100760830:     	stur	xzr, [x29, #-0xc0]
100760834:     	cbz	w22, 0x1007608f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2914>
100760838:     	ldur	q0, [x29, #-0x80]
10076083c:     	stur	q0, [x29, #-0xc0]
100760840:     	ldur	x8, [x29, #-0x70]
100760844:     	stur	x8, [x29, #-0xb0]
100760848:     	ldr	x24, [sp, #0xe8]
10076084c:     	ldur	q0, [x29, #-0xc0]
100760850:     	str	q0, [sp, #0x1d0]
100760854:     	ldur	x8, [x29, #-0xb0]
100760858:     	str	x8, [sp, #0x1e0]
10076085c:     	stp	xzr, xzr, [x29, #-0xb8]
100760860:     	stur	xzr, [x29, #-0xc0]
100760864:     	ldr	x9, [sp, #0xd8]
100760868:     	ldr	x8, [x9]
10076086c:     	subs	x8, x8, #0x1
100760870:     	str	x8, [x9]
100760874:     	b.ne	0x100760888 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x28a4>
100760878:     	ldr	x0, [sp, #0xd8]
10076087c:     	ldr	x8, [x0, #0x8]
100760880:     	ldr	x8, [x8, #0x30]
100760884:     	blr	x8
100760888:     	cbz	x24, 0x1007608ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x28c8>
10076088c:     	ldr	x8, [x24]
100760890:     	subs	x8, x8, #0x1
100760894:     	str	x8, [x24]
100760898:     	b.ne	0x1007608ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x28c8>
10076089c:     	ldr	x8, [x24, #0x8]
1007608a0:     	ldr	x8, [x8, #0x30]
1007608a4:     	mov	x0, x24
1007608a8:     	blr	x8
1007608ac:     	ldr	x8, [sp, #0xa0]
1007608b0:     	cbz	x8, 0x1007608d8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x28f4>
1007608b4:     	ldr	x9, [sp, #0xa0]
1007608b8:     	ldr	x8, [x9]
1007608bc:     	subs	x8, x8, #0x1
1007608c0:     	str	x8, [x9]
1007608c4:     	b.ne	0x1007608d8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x28f4>
1007608c8:     	ldr	x0, [sp, #0xa0]
1007608cc:     	ldr	x8, [x0, #0x8]
1007608d0:     	ldr	x8, [x8, #0x30]
1007608d4:     	blr	x8
1007608d8:     	ldp	x9, x8, [sp, #0x90]
1007608dc:     	stp	x8, x9, [sp, #0xf0]
1007608e0:     	str	xzr, [sp, #0xd8]
1007608e4:     	ldr	q0, [sp, #0x1d0]
1007608e8:     	stur	q0, [x29, #-0xc0]
1007608ec:     	ldr	x8, [sp, #0x1e0]
1007608f0:     	stur	x8, [x29, #-0xb0]
1007608f4:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
1007608f8:     	mov	w8, #0x35               ; =53
1007608fc:     	str	w8, [x20, #0x28]
100760900:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100760904:     	ldr	x2, [x8, #0xb10]
100760908:     	mov	x0, x21
10076090c:     	ldr	x1, [sp, #0xa0]
100760910:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100760914:     	cbz	x0, 0x100760948 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2964>
100760918:     	ldr	x8, [x0]
10076091c:     	subs	x8, x8, #0x1
100760920:     	str	x8, [x0]
100760924:     	b.ne	0x100760838 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2854>
100760928:     	ldr	x8, [x0, #0x8]
10076092c:     	ldr	x8, [x8, #0x30]
100760930:     	blr	x8
100760934:     	b	0x100760838 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2854>
100760938:     	ldr	x0, [x21, #0x140]
10076093c:     	str	x25, [x21, #0x140]
100760940:     	cbnz	x0, 0x100760ab4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2ad0>
100760944:     	b	0x100760b2c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2b48>
100760948:     	ldr	q0, [x21, #0x60]
10076094c:     	stur	q0, [x29, #-0xc0]
100760950:     	ldr	x8, [x21, #0x70]
100760954:     	stur	x8, [x29, #-0xb0]
100760958:     	stp	xzr, xzr, [x21, #0x68]
10076095c:     	str	xzr, [x21, #0x60]
100760960:     	sub	x0, x29, #0x100
100760964:     	bl	0x10075d32c <_RELEASE_ERROR_OCCURRED_STATE>
100760968:     	mov	w23, #0x35              ; =53
10076096c:     	b	0x100760848 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2864>
100760970:     	bl	0x10075c77c <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$require>
100760974:     	cbz	x0, 0x1007612cc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x32e8>
100760978:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076097c:     	ldr	x2, [x8, #0xb28]
100760980:     	sub	x1, x29, #0xc0
100760984:     	mov	x0, x21
100760988:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10076098c:     	ldur	x8, [x29, #-0xc0]
100760990:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100760994:     	ldr	x9, [x9, #0x388]
100760998:     	cmp	x8, x9
10076099c:     	b.eq	0x1007609bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x29d8>
1007609a0:     	cbz	x8, 0x1007609bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x29d8>
1007609a4:     	sub	x8, x29, #0xc0
1007609a8:     	sub	x1, x29, #0xc0
1007609ac:     	orr	x2, x8, #0x8
1007609b0:     	add	x3, x8, #0x10
1007609b4:     	mov	x0, x21
1007609b8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007609bc:     	ldur	x1, [x29, #-0xb8]
1007609c0:     	ldr	x0, [x21, #0x140]
1007609c4:     	bl	0x10075ca78 <_CHAIN_EXCEPTION>
1007609c8:     	str	xzr, [sp, #0xe0]
1007609cc:     	mov	w1, #0x38               ; =56
1007609d0:     	b	0x1007604a4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x24c0>
1007609d4:     	ldr	q0, [x21, #0x60]
1007609d8:     	stur	q0, [x29, #-0xc0]
1007609dc:     	ldr	x8, [x21, #0x70]
1007609e0:     	stur	x8, [x29, #-0xb0]
1007609e4:     	stp	xzr, xzr, [x21, #0x68]
1007609e8:     	str	xzr, [x21, #0x60]
1007609ec:     	mov	w1, #0x3a               ; =58
1007609f0:     	b	0x100760664 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2680>
1007609f4:     	mov	x8, x21
1007609f8:     	ldr	x11, [x8, #0x60]!
1007609fc:     	ldp	x9, x10, [x21, #0x68]
100760a00:     	stp	xzr, xzr, [x8, #0x8]
100760a04:     	str	xzr, [x8]
100760a08:     	stur	x10, [x29, #-0x90]
100760a0c:     	stp	x11, x9, [x29, #-0xc0]
100760a10:     	ldur	q0, [x29, #-0xc0]
100760a14:     	stur	q0, [x29, #-0xa0]
100760a18:     	stp	xzr, xzr, [x29, #-0xb8]
100760a1c:     	stur	xzr, [x29, #-0xc0]
100760a20:     	ldr	x8, [x24]
100760a24:     	subs	x8, x8, #0x1
100760a28:     	str	x8, [x24]
100760a2c:     	b.ne	0x100760a40 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2a5c>
100760a30:     	ldr	x8, [x24, #0x8]
100760a34:     	ldr	x8, [x8, #0x30]
100760a38:     	mov	x0, x24
100760a3c:     	blr	x8
100760a40:     	cbz	x23, 0x100760ee4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2f00>
100760a44:     	ldr	x8, [x23]
100760a48:     	subs	x8, x8, #0x1
100760a4c:     	str	x8, [x23]
100760a50:     	b.ne	0x100760ee4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2f00>
100760a54:     	ldr	x8, [x23, #0x8]
100760a58:     	ldr	x8, [x8, #0x30]
100760a5c:     	mov	x0, x23
100760a60:     	blr	x8
100760a64:     	b	0x100760ee4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2f00>
100760a68:     	ldr	q0, [x21, #0x60]
100760a6c:     	stur	q0, [x29, #-0xc0]
100760a70:     	ldr	x8, [x21, #0x70]
100760a74:     	stur	x8, [x29, #-0xb0]
100760a78:     	stp	xzr, xzr, [x21, #0x68]
100760a7c:     	str	xzr, [x21, #0x60]
100760a80:     	mov	w1, #0x3b               ; =59
100760a84:     	b	0x100760664 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2680>
100760a88:     	ldp	x8, x9, [sp, #0x80]
100760a8c:     	str	x9, [sp, #0xe0]
100760a90:     	str	x8, [sp, #0x90]
100760a94:     	mov	w8, #0x35               ; =53
100760a98:     	str	w8, [x20, #0x28]
100760a9c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100760aa0:     	ldr	x2, [x8, #0xb10]
100760aa4:     	mov	x0, x21
100760aa8:     	ldr	x1, [sp, #0xa0]
100760aac:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100760ab0:     	cbz	x0, 0x100760e1c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2e38>
100760ab4:     	ldr	x8, [x0]
100760ab8:     	ldp	x10, x9, [sp, #0x90]
100760abc:     	stp	x9, x10, [sp, #0xf0]
100760ac0:     	subs	x8, x8, #0x1
100760ac4:     	str	x8, [x0]
100760ac8:     	b.eq	0x100760b20 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2b3c>
100760acc:     	ldr	x9, [sp, #0xd8]
100760ad0:     	ldr	x8, [x9]
100760ad4:     	subs	x8, x8, #0x1
100760ad8:     	str	x8, [x9]
100760adc:     	b.eq	0x100760b48 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2b64>
100760ae0:     	ldr	x9, [sp, #0xe8]
100760ae4:     	ldr	x8, [x9]
100760ae8:     	subs	x8, x8, #0x1
100760aec:     	str	x8, [x9]
100760af0:     	b.eq	0x100760b6c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2b88>
100760af4:     	ldr	x9, [sp, #0xa0]
100760af8:     	ldr	x8, [x9]
100760afc:     	subs	x8, x8, #0x1
100760b00:     	str	x8, [x9]
100760b04:     	b.eq	0x100760b90 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2bac>
100760b08:     	ldr	x2, [x28, #0x160]
100760b0c:     	mov	x0, x21
100760b10:     	ldr	x1, [sp, #0xf8]
100760b14:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100760b18:     	cbnz	x0, 0x100760bb4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2bd0>
100760b1c:     	b	0x100760c34 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2c50>
100760b20:     	ldr	x8, [x0, #0x8]
100760b24:     	ldr	x8, [x8, #0x30]
100760b28:     	blr	x8
100760b2c:     	ldp	x9, x8, [sp, #0x90]
100760b30:     	stp	x8, x9, [sp, #0xf0]
100760b34:     	ldr	x9, [sp, #0xd8]
100760b38:     	ldr	x8, [x9]
100760b3c:     	subs	x8, x8, #0x1
100760b40:     	str	x8, [x9]
100760b44:     	b.ne	0x100760ae0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2afc>
100760b48:     	ldr	x0, [sp, #0xd8]
100760b4c:     	ldr	x8, [x0, #0x8]
100760b50:     	ldr	x8, [x8, #0x30]
100760b54:     	blr	x8
100760b58:     	ldr	x9, [sp, #0xe8]
100760b5c:     	ldr	x8, [x9]
100760b60:     	subs	x8, x8, #0x1
100760b64:     	str	x8, [x9]
100760b68:     	b.ne	0x100760af4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2b10>
100760b6c:     	ldr	x0, [sp, #0xe8]
100760b70:     	ldr	x8, [x0, #0x8]
100760b74:     	ldr	x8, [x8, #0x30]
100760b78:     	blr	x8
100760b7c:     	ldr	x9, [sp, #0xa0]
100760b80:     	ldr	x8, [x9]
100760b84:     	subs	x8, x8, #0x1
100760b88:     	str	x8, [x9]
100760b8c:     	b.ne	0x100760b08 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2b24>
100760b90:     	ldr	x0, [sp, #0xa0]
100760b94:     	ldr	x8, [x0, #0x8]
100760b98:     	ldr	x8, [x8, #0x30]
100760b9c:     	blr	x8
100760ba0:     	ldr	x2, [x28, #0x160]
100760ba4:     	mov	x0, x21
100760ba8:     	ldr	x1, [sp, #0xf8]
100760bac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100760bb0:     	cbz	x0, 0x100760c34 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2c50>
100760bb4:     	mov	x24, x0
100760bb8:     	mov	w8, #0x3e               ; =62
100760bbc:     	str	w8, [x20, #0x28]
100760bc0:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
100760bc4:     	ldr	x2, [x25, #0xc28]
100760bc8:     	mov	x0, x21
100760bcc:     	mov	x1, x24
100760bd0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100760bd4:     	mov	x23, x0
100760bd8:     	ldr	x8, [x24]
100760bdc:     	subs	x8, x8, #0x1
100760be0:     	str	x8, [x24]
100760be4:     	b.ne	0x100760bf8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2c14>
100760be8:     	ldr	x8, [x24, #0x8]
100760bec:     	ldr	x8, [x8, #0x30]
100760bf0:     	mov	x0, x24
100760bf4:     	blr	x8
100760bf8:     	cbz	x23, 0x100760c34 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2c50>
100760bfc:     	mov	x0, x23
100760c00:     	bl	0x10075c8a0 <_CHECK_IF_TRUE>
100760c04:     	mov	x24, x0
100760c08:     	ldr	x8, [x23]
100760c0c:     	subs	x8, x8, #0x1
100760c10:     	str	x8, [x23]
100760c14:     	b.ne	0x100760c28 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2c44>
100760c18:     	ldr	x8, [x23, #0x8]
100760c1c:     	ldr	x8, [x8, #0x30]
100760c20:     	mov	x0, x23
100760c24:     	blr	x8
100760c28:     	cbz	w24, 0x100760c58 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2c74>
100760c2c:     	cmn	w24, #0x1
100760c30:     	b.ne	0x100761390 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x33ac>
100760c34:     	str	xzr, [sp, #0xd8]
100760c38:     	ldr	q0, [x21, #0x60]
100760c3c:     	stur	q0, [x29, #-0xc0]
100760c40:     	ldr	x8, [x21, #0x70]
100760c44:     	stur	x8, [x29, #-0xb0]
100760c48:     	stp	xzr, xzr, [x21, #0x68]
100760c4c:     	str	xzr, [x21, #0x60]
100760c50:     	mov	w23, #0x3e              ; =62
100760c54:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
100760c58:     	cbz	x19, 0x100760fa8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2fc4>
100760c5c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100760c60:     	add	x8, x8, #0xaf0
100760c64:     	ldr	x3, [x8, #0x140]
100760c68:     	ldr	x2, [x8]
100760c6c:     	mov	x0, x21
100760c70:     	mov	x1, x19
100760c74:     	bl	0x10075cfa4 <_SET_SUBSCRIPT>
100760c78:     	tbz	w0, #0x0, 0x100761004 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3020>
100760c7c:     	ldr	x8, [sp, #0xa8]
100760c80:     	cbz	x8, 0x100761040 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x305c>
100760c84:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100760c88:     	ldr	x2, [x8, #0x9d8]
100760c8c:     	mov	x0, x21
100760c90:     	ldr	x1, [sp, #0xa8]
100760c94:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100760c98:     	cbz	x0, 0x100761110 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x312c>
100760c9c:     	mov	x23, x0
100760ca0:     	mov	x0, x21
100760ca4:     	mov	w1, #0x2                ; =2
100760ca8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100760cac:     	mov	x24, x0
100760cb0:     	ldr	x9, [sp, #0x100]
100760cb4:     	ldr	x8, [x9]
100760cb8:     	add	x8, x8, #0x1
100760cbc:     	str	x8, [x9]
100760cc0:     	str	x9, [x0, #0x18]
100760cc4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100760cc8:     	ldr	x1, [x8, #0xc38]
100760ccc:     	mov	x0, x21
100760cd0:     	bl	0x10240e0dc <_DICT_COPY>
100760cd4:     	str	x0, [x24, #0x20]
100760cd8:     	stur	x24, [x29, #-0x80]
100760cdc:     	sub	x1, x29, #0x80
100760ce0:     	mov	x0, x21
100760ce4:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
100760ce8:     	cbz	x0, 0x10076109c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x30b8>
100760cec:     	mov	x24, x0
100760cf0:     	mov	w8, #0x40               ; =64
100760cf4:     	str	w8, [x20, #0x28]
100760cf8:     	ldr	x8, [sp, #0xc0]
100760cfc:     	stp	x8, x0, [x29, #-0x80]
100760d00:     	sub	x2, x29, #0x80
100760d04:     	mov	x0, x21
100760d08:     	mov	x1, x23
100760d0c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100760d10:     	str	x0, [sp, #0xa0]
100760d14:     	ldr	x8, [x23]
100760d18:     	subs	x8, x8, #0x1
100760d1c:     	str	x8, [x23]
100760d20:     	b.eq	0x1007610d8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x30f4>
100760d24:     	ldr	x8, [x24]
100760d28:     	subs	x8, x8, #0x1
100760d2c:     	str	x8, [x24]
100760d30:     	b.eq	0x1007610f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3114>
100760d34:     	ldr	x8, [sp, #0xa0]
100760d38:     	cbz	x8, 0x100761110 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x312c>
100760d3c:     	ldr	x9, [sp, #0xf8]
100760d40:     	ldr	x8, [x9]
100760d44:     	subs	x8, x8, #0x1
100760d48:     	str	x8, [x9]
100760d4c:     	b.ne	0x100760d60 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2d7c>
100760d50:     	ldr	x0, [sp, #0xf8]
100760d54:     	ldr	x8, [x0, #0x8]
100760d58:     	ldr	x8, [x8, #0x30]
100760d5c:     	blr	x8
100760d60:     	bl	0x10075c77c <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$require>
100760d64:     	cbz	x0, 0x100761ab8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3ad4>
100760d68:     	mov	x22, x0
100760d6c:     	ldr	x2, [x28, #0x160]
100760d70:     	mov	x0, x21
100760d74:     	ldr	x1, [sp, #0xa0]
100760d78:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100760d7c:     	cbz	x0, 0x100761540 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x355c>
100760d80:     	mov	x24, x0
100760d84:     	mov	w8, #0x41               ; =65
100760d88:     	str	w8, [x20, #0x28]
100760d8c:     	ldr	x2, [x25, #0xc28]
100760d90:     	mov	x0, x21
100760d94:     	mov	x1, x24
100760d98:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100760d9c:     	mov	x23, x0
100760da0:     	ldr	x8, [x24]
100760da4:     	subs	x8, x8, #0x1
100760da8:     	str	x8, [x24]
100760dac:     	b.ne	0x100760dc0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2ddc>
100760db0:     	ldr	x8, [x24, #0x8]
100760db4:     	ldr	x8, [x8, #0x30]
100760db8:     	mov	x0, x24
100760dbc:     	blr	x8
100760dc0:     	cbz	x23, 0x100761540 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x355c>
100760dc4:     	mov	x0, x23
100760dc8:     	bl	0x10075c8a0 <_CHECK_IF_TRUE>
100760dcc:     	cmp	w0, #0x1
100760dd0:     	b.eq	0x1007611c8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x31e4>
100760dd4:     	cmn	w0, #0x1
100760dd8:     	b.ne	0x100761310 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x332c>
100760ddc:     	ldr	q0, [x21, #0x60]
100760de0:     	stur	q0, [x29, #-0xc0]
100760de4:     	ldr	x8, [x21, #0x70]
100760de8:     	stur	x8, [x29, #-0xb0]
100760dec:     	stp	xzr, xzr, [x21, #0x68]
100760df0:     	str	xzr, [x21, #0x60]
100760df4:     	ldr	x8, [x23]
100760df8:     	subs	x8, x8, #0x1
100760dfc:     	str	x8, [x23]
100760e00:     	b.ne	0x100760e14 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2e30>
100760e04:     	ldr	x8, [x23, #0x8]
100760e08:     	ldr	x8, [x8, #0x30]
100760e0c:     	mov	x0, x23
100760e10:     	blr	x8
100760e14:     	str	xzr, [sp, #0xd8]
100760e18:     	b	0x10076155c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3578>
100760e1c:     	ldr	q0, [x21, #0x60]
100760e20:     	stur	q0, [x29, #-0xc0]
100760e24:     	ldr	x8, [x21, #0x70]
100760e28:     	stur	x8, [x29, #-0xb0]
100760e2c:     	stp	xzr, xzr, [x21, #0x68]
100760e30:     	str	xzr, [x21, #0x60]
100760e34:     	b	0x100760968 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2984>
100760e38:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100760e3c:     	ldr	x2, [x8, #0xab8]
100760e40:     	sub	x1, x29, #0xc0
100760e44:     	mov	x0, x21
100760e48:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100760e4c:     	ldur	x8, [x29, #-0xc0]
100760e50:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100760e54:     	ldr	x9, [x9, #0x388]
100760e58:     	cmp	x8, x9
100760e5c:     	b.eq	0x100760e7c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2e98>
100760e60:     	cbz	x8, 0x100760e7c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2e98>
100760e64:     	sub	x8, x29, #0xc0
100760e68:     	sub	x1, x29, #0xc0
100760e6c:     	orr	x2, x8, #0x8
100760e70:     	add	x3, x8, #0x10
100760e74:     	mov	x0, x21
100760e78:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100760e7c:     	ldur	x1, [x29, #-0xb8]
100760e80:     	ldr	x0, [x21, #0x140]
100760e84:     	bl	0x10075ca78 <_CHAIN_EXCEPTION>
100760e88:     	mov	w1, #0x3b               ; =59
100760e8c:     	b	0x1007604a4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x24c0>
100760e90:     	ldr	q0, [x21, #0x60]
100760e94:     	stur	q0, [x29, #-0xc0]
100760e98:     	ldr	x8, [x21, #0x70]
100760e9c:     	stur	x8, [x29, #-0xb0]
100760ea0:     	stp	xzr, xzr, [x21, #0x68]
100760ea4:     	str	xzr, [x21, #0x60]
100760ea8:     	ldr	x8, [x23]
100760eac:     	subs	x8, x8, #0x1
100760eb0:     	str	x8, [x23]
100760eb4:     	b.eq	0x100761028 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3044>
100760eb8:     	mov	w1, #0x3b               ; =59
100760ebc:     	b	0x100760664 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2680>
100760ec0:     	ldr	q0, [x21, #0x60]
100760ec4:     	stur	q0, [x29, #-0xc0]
100760ec8:     	ldr	x8, [x21, #0x70]
100760ecc:     	stur	x8, [x29, #-0xb0]
100760ed0:     	stp	xzr, xzr, [x21, #0x68]
100760ed4:     	str	xzr, [x21, #0x60]
100760ed8:     	stur	x8, [x29, #-0x90]
100760edc:     	ldur	q0, [x29, #-0xc0]
100760ee0:     	stur	q0, [x29, #-0xa0]
100760ee4:     	ldur	q0, [x29, #-0xa0]
100760ee8:     	stur	q0, [x29, #-0xc0]
100760eec:     	ldur	x8, [x29, #-0x90]
100760ef0:     	stur	x8, [x29, #-0xb0]
100760ef4:     	mov	w1, #0x3c               ; =60
100760ef8:     	b	0x10076066c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2688>
100760efc:     	ldr	q0, [x21, #0x60]
100760f00:     	stur	q0, [x29, #-0xc0]
100760f04:     	ldr	x8, [x21, #0x70]
100760f08:     	stur	x8, [x29, #-0xb0]
100760f0c:     	stp	xzr, xzr, [x21, #0x68]
100760f10:     	str	xzr, [x21, #0x60]
100760f14:     	mov	w1, #0x3c               ; =60
100760f18:     	b	0x10076066c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2688>
100760f1c:     	ldr	q0, [x21, #0x60]
100760f20:     	stur	q0, [x29, #-0xc0]
100760f24:     	ldr	x8, [x21, #0x70]
100760f28:     	stur	x8, [x29, #-0xb0]
100760f2c:     	stp	xzr, xzr, [x21, #0x68]
100760f30:     	str	xzr, [x21, #0x60]
100760f34:     	stur	x8, [x29, #-0x90]
100760f38:     	ldur	q0, [x29, #-0xc0]
100760f3c:     	stur	q0, [x29, #-0xa0]
100760f40:     	b	0x100760f90 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2fac>
100760f44:     	ldr	q0, [x21, #0x60]
100760f48:     	stur	q0, [x29, #-0xc0]
100760f4c:     	ldr	x8, [x21, #0x70]
100760f50:     	stp	xzr, xzr, [x21, #0x68]
100760f54:     	str	xzr, [x21, #0x60]
100760f58:     	stur	x8, [x29, #-0x90]
100760f5c:     	ldur	q0, [x29, #-0xc0]
100760f60:     	stur	q0, [x29, #-0xa0]
100760f64:     	stp	xzr, xzr, [x29, #-0xb8]
100760f68:     	stur	xzr, [x29, #-0xc0]
100760f6c:     	ldr	x8, [x24]
100760f70:     	subs	x8, x8, #0x1
100760f74:     	str	x8, [x24]
100760f78:     	b.ne	0x100760f8c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2fa8>
100760f7c:     	ldr	x8, [x24, #0x8]
100760f80:     	ldr	x8, [x8, #0x30]
100760f84:     	mov	x0, x24
100760f88:     	blr	x8
100760f8c:     	str	x24, [sp, #0x98]
100760f90:     	ldur	q0, [x29, #-0xa0]
100760f94:     	stur	q0, [x29, #-0xc0]
100760f98:     	ldur	x8, [x29, #-0x90]
100760f9c:     	stur	x8, [x29, #-0xb0]
100760fa0:     	mov	w1, #0x3d               ; =61
100760fa4:     	b	0x10076066c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2688>
100760fa8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100760fac:     	ldr	x2, [x8, #0xb28]
100760fb0:     	sub	x1, x29, #0xc0
100760fb4:     	mov	x0, x21
100760fb8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100760fbc:     	ldur	x8, [x29, #-0xc0]
100760fc0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100760fc4:     	ldr	x9, [x9, #0x388]
100760fc8:     	cmp	x8, x9
100760fcc:     	b.eq	0x100760fec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3008>
100760fd0:     	cbz	x8, 0x100760fec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3008>
100760fd4:     	sub	x8, x29, #0xc0
100760fd8:     	sub	x1, x29, #0xc0
100760fdc:     	orr	x2, x8, #0x8
100760fe0:     	add	x3, x8, #0x10
100760fe4:     	mov	x0, x21
100760fe8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100760fec:     	ldur	x1, [x29, #-0xb8]
100760ff0:     	ldr	x0, [x21, #0x140]
100760ff4:     	bl	0x10075ca78 <_CHAIN_EXCEPTION>
100760ff8:     	str	xzr, [sp, #0xd8]
100760ffc:     	mov	w23, #0x3f              ; =63
100761000:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
100761004:     	str	xzr, [sp, #0xd8]
100761008:     	ldr	q0, [x21, #0x60]
10076100c:     	stur	q0, [x29, #-0xc0]
100761010:     	ldr	x8, [x21, #0x70]
100761014:     	stur	x8, [x29, #-0xb0]
100761018:     	stp	xzr, xzr, [x21, #0x68]
10076101c:     	str	xzr, [x21, #0x60]
100761020:     	mov	w23, #0x3f              ; =63
100761024:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
100761028:     	ldr	x8, [x23, #0x8]
10076102c:     	ldr	x8, [x8, #0x30]
100761030:     	mov	x0, x23
100761034:     	blr	x8
100761038:     	mov	w1, #0x3b               ; =59
10076103c:     	b	0x100760664 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2680>
100761040:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100761044:     	ldr	x2, [x8, #0xab8]
100761048:     	sub	x1, x29, #0xc0
10076104c:     	mov	x0, x21
100761050:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100761054:     	ldur	x8, [x29, #-0xc0]
100761058:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076105c:     	ldr	x9, [x9, #0x388]
100761060:     	cmp	x8, x9
100761064:     	b.eq	0x100761084 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x30a0>
100761068:     	cbz	x8, 0x100761084 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x30a0>
10076106c:     	sub	x8, x29, #0xc0
100761070:     	sub	x1, x29, #0xc0
100761074:     	orr	x2, x8, #0x8
100761078:     	add	x3, x8, #0x10
10076107c:     	mov	x0, x21
100761080:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100761084:     	ldur	x1, [x29, #-0xb8]
100761088:     	ldr	x0, [x21, #0x140]
10076108c:     	bl	0x10075ca78 <_CHAIN_EXCEPTION>
100761090:     	str	xzr, [sp, #0xd8]
100761094:     	mov	w23, #0x40              ; =64
100761098:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
10076109c:     	ldr	q0, [x21, #0x60]
1007610a0:     	stur	q0, [x29, #-0xc0]
1007610a4:     	ldr	x8, [x21, #0x70]
1007610a8:     	stur	x8, [x29, #-0xb0]
1007610ac:     	stp	xzr, xzr, [x21, #0x68]
1007610b0:     	str	xzr, [x21, #0x60]
1007610b4:     	ldr	x8, [x23]
1007610b8:     	subs	x8, x8, #0x1
1007610bc:     	str	x8, [x23]
1007610c0:     	b.ne	0x100761090 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x30ac>
1007610c4:     	ldr	x8, [x23, #0x8]
1007610c8:     	ldr	x8, [x8, #0x30]
1007610cc:     	mov	x0, x23
1007610d0:     	blr	x8
1007610d4:     	b	0x100761090 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x30ac>
1007610d8:     	ldr	x8, [x23, #0x8]
1007610dc:     	ldr	x8, [x8, #0x30]
1007610e0:     	mov	x0, x23
1007610e4:     	blr	x8
1007610e8:     	ldr	x8, [x24]
1007610ec:     	subs	x8, x8, #0x1
1007610f0:     	str	x8, [x24]
1007610f4:     	b.ne	0x100760d34 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2d50>
1007610f8:     	ldr	x8, [x24, #0x8]
1007610fc:     	ldr	x8, [x8, #0x30]
100761100:     	mov	x0, x24
100761104:     	blr	x8
100761108:     	ldr	x8, [sp, #0xa0]
10076110c:     	cbnz	x8, 0x100760d3c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2d58>
100761110:     	str	xzr, [sp, #0xd8]
100761114:     	ldr	q0, [x21, #0x60]
100761118:     	stur	q0, [x29, #-0xc0]
10076111c:     	ldr	x8, [x21, #0x70]
100761120:     	stur	x8, [x29, #-0xb0]
100761124:     	stp	xzr, xzr, [x21, #0x68]
100761128:     	str	xzr, [x21, #0x60]
10076112c:     	mov	w23, #0x40              ; =64
100761130:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
100761134:     	ldr	x8, [sp, #0x80]
100761138:     	str	x8, [sp, #0xf8]
10076113c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100761140:     	ldr	x2, [x8, #0xa10]
100761144:     	sub	x1, x29, #0xc0
100761148:     	mov	x0, x21
10076114c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100761150:     	mov	w1, #0x38               ; =56
100761154:     	b	0x100760604 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2620>
100761158:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076115c:     	ldr	x2, [x8, #0xbf0]
100761160:     	sub	x1, x29, #0xc0
100761164:     	mov	x0, x21
100761168:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10076116c:     	ldr	x9, [sp, #0x90]
100761170:     	ldr	x8, [x9]
100761174:     	subs	x8, x8, #0x1
100761178:     	str	x8, [x9]
10076117c:     	b.ne	0x10076062c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2648>
100761180:     	b	0x1007605a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x25c4>
100761184:     	mov	w23, #0x35              ; =53
100761188:     	ldur	x8, [x29, #-0xb0]
10076118c:     	cbnz	x8, 0x1007607c8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x27e4>
100761190:     	b	0x1007607dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x27f8>
100761194:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100761198:     	ldr	x2, [x8, #0xa10]
10076119c:     	sub	x1, x29, #0xc0
1007611a0:     	mov	x0, x21
1007611a4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007611a8:     	b	0x1007609ec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2a08>
1007611ac:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007611b0:     	ldr	x2, [x8, #0xa10]
1007611b4:     	sub	x1, x29, #0xc0
1007611b8:     	mov	x0, x21
1007611bc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007611c0:     	mov	w1, #0x3c               ; =60
1007611c4:     	b	0x10076066c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2688>
1007611c8:     	ldr	x8, [x23]
1007611cc:     	subs	x8, x8, #0x1
1007611d0:     	str	x8, [x23]
1007611d4:     	b.ne	0x1007611e8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3204>
1007611d8:     	ldr	x8, [x23, #0x8]
1007611dc:     	ldr	x8, [x8, #0x30]
1007611e0:     	mov	x0, x23
1007611e4:     	blr	x8
1007611e8:     	ldr	x2, [x28, #0x160]
1007611ec:     	mov	x0, x21
1007611f0:     	ldr	x1, [sp, #0xa0]
1007611f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007611f8:     	cbz	x0, 0x100761540 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x355c>
1007611fc:     	mov	x23, x0
100761200:     	mov	w8, #0x41               ; =65
100761204:     	str	w8, [x20, #0x28]
100761208:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076120c:     	ldr	x2, [x8, #0xc40]
100761210:     	mov	x0, x21
100761214:     	mov	x1, x23
100761218:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10076121c:     	mov	x24, x0
100761220:     	ldr	x8, [x23]
100761224:     	subs	x8, x8, #0x1
100761228:     	str	x8, [x23]
10076122c:     	b.ne	0x100761240 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x325c>
100761230:     	ldr	x8, [x23, #0x8]
100761234:     	ldr	x8, [x8, #0x30]
100761238:     	mov	x0, x23
10076123c:     	blr	x8
100761240:     	cbz	x24, 0x100761540 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x355c>
100761244:     	ldr	x2, [x27, #0xa30]
100761248:     	mov	x0, x21
10076124c:     	ldr	x1, [sp, #0xb8]
100761250:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100761254:     	cbz	x0, 0x100761294 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x32b0>
100761258:     	mov	x25, x0
10076125c:     	mov	x0, x24
100761260:     	mov	x1, x25
100761264:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
100761268:     	mov	x23, x0
10076126c:     	ldr	x8, [x24]
100761270:     	subs	x8, x8, #0x1
100761274:     	str	x8, [x24]
100761278:     	b.eq	0x1007612dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x32f8>
10076127c:     	ldr	x8, [x25]
100761280:     	subs	x8, x8, #0x1
100761284:     	str	x8, [x25]
100761288:     	b.eq	0x1007612fc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3318>
10076128c:     	cbnz	x23, 0x100761310 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x332c>
100761290:     	b	0x100761540 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x355c>
100761294:     	ldr	q0, [x21, #0x60]
100761298:     	stur	q0, [x29, #-0xc0]
10076129c:     	ldr	x8, [x21, #0x70]
1007612a0:     	stur	x8, [x29, #-0xb0]
1007612a4:     	stp	xzr, xzr, [x21, #0x68]
1007612a8:     	str	xzr, [x21, #0x60]
1007612ac:     	ldr	x8, [x24]
1007612b0:     	subs	x8, x8, #0x1
1007612b4:     	str	x8, [x24]
1007612b8:     	b.ne	0x100760e14 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2e30>
1007612bc:     	ldr	x8, [x24, #0x8]
1007612c0:     	ldr	x8, [x8, #0x30]
1007612c4:     	mov	x0, x24
1007612c8:     	b	0x100760e10 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2e2c>
1007612cc:     	str	xzr, [sp, #0x88]
1007612d0:     	ldr	x8, [sp, #0xf0]
1007612d4:     	str	x8, [sp, #0x98]
1007612d8:     	b	0x10076113c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3158>
1007612dc:     	ldr	x8, [x24, #0x8]
1007612e0:     	ldr	x8, [x8, #0x30]
1007612e4:     	mov	x0, x24
1007612e8:     	blr	x8
1007612ec:     	ldr	x8, [x25]
1007612f0:     	subs	x8, x8, #0x1
1007612f4:     	str	x8, [x25]
1007612f8:     	b.ne	0x10076128c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x32a8>
1007612fc:     	ldr	x8, [x25, #0x8]
100761300:     	ldr	x8, [x8, #0x30]
100761304:     	mov	x0, x25
100761308:     	blr	x8
10076130c:     	cbz	x23, 0x100761540 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x355c>
100761310:     	mov	w8, #0x41               ; =65
100761314:     	str	w8, [x20, #0x28]
100761318:     	stur	x23, [x29, #-0x80]
10076131c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100761320:     	add	x8, x8, #0xc48
100761324:     	ldr	q0, [x8]
100761328:     	sub	x8, x29, #0xa0
10076132c:     	stur	q0, [x8, #0x28]
100761330:     	sub	x2, x29, #0x80
100761334:     	mov	x0, x21
100761338:     	mov	x1, x22
10076133c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100761340:     	mov	x22, x0
100761344:     	ldr	x8, [x23]
100761348:     	subs	x8, x8, #0x1
10076134c:     	str	x8, [x23]
100761350:     	b.ne	0x100761364 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3380>
100761354:     	ldr	x8, [x23, #0x8]
100761358:     	ldr	x8, [x8, #0x30]
10076135c:     	mov	x0, x23
100761360:     	blr	x8
100761364:     	cbz	x22, 0x100761540 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x355c>
100761368:     	ldr	x8, [x22]
10076136c:     	subs	x8, x8, #0x1
100761370:     	str	x8, [x22]
100761374:     	b.ne	0x100761388 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x33a4>
100761378:     	ldr	x8, [x22, #0x8]
10076137c:     	ldr	x8, [x8, #0x30]
100761380:     	mov	x0, x22
100761384:     	blr	x8
100761388:     	ldr	x8, [sp, #0xa0]
10076138c:     	str	x8, [sp, #0xf8]
100761390:     	mov	x0, x21
100761394:     	ldr	x1, [sp, #0xc8]
100761398:     	mov	x2, #0x0                ; =0
10076139c:     	mov	x3, #0x0                ; =0
1007613a0:     	bl	0x102410218 <_OS_STAT>
1007613a4:     	str	x0, [sp, #0xd8]
1007613a8:     	cbz	x0, 0x10076147c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3498>
1007613ac:     	bl	0x10075c77c <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$require>
1007613b0:     	cbz	x0, 0x100761a9c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3ab8>
1007613b4:     	mov	x23, x0
1007613b8:     	ldr	x2, [x27, #0xa30]
1007613bc:     	mov	x0, x21
1007613c0:     	ldr	x1, [sp, #0xb8]
1007613c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007613c8:     	cbz	x0, 0x1007619ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x39c8>
1007613cc:     	mov	x25, x0
1007613d0:     	mov	x0, x21
1007613d4:     	mov	w1, #0x2                ; =2
1007613d8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007613dc:     	mov	x24, x0
1007613e0:     	str	x25, [x0, #0x18]
1007613e4:     	adrp	x22, 0x102600000 <__MergedGlobals.136+0xa38>
1007613e8:     	ldr	x2, [x22, #0xa38]
1007613ec:     	mov	x0, x21
1007613f0:     	ldr	x1, [sp, #0xb8]
1007613f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007613f8:     	cbz	x0, 0x1007614a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x34bc>
1007613fc:     	str	x0, [x24, #0x20]
100761400:     	ldr	x2, [x27, #0xa30]
100761404:     	mov	x0, x21
100761408:     	ldr	x1, [sp, #0xd8]
10076140c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100761410:     	cbz	x0, 0x1007614a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x34bc>
100761414:     	mov	x27, x0
100761418:     	mov	x0, x21
10076141c:     	mov	w1, #0x2                ; =2
100761420:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100761424:     	mov	x25, x0
100761428:     	str	x27, [x0, #0x18]
10076142c:     	ldr	x2, [x22, #0xa38]
100761430:     	mov	x0, x21
100761434:     	ldr	x1, [sp, #0xd8]
100761438:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076143c:     	cbz	x0, 0x1007614e8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3504>
100761440:     	str	x0, [x25, #0x20]
100761444:     	mov	x0, x24
100761448:     	mov	x1, x25
10076144c:     	bl	0x102432724 <_RICH_COMPARE_EQ_OBJECT_TUPLE_TUPLE>
100761450:     	mov	x27, x0
100761454:     	ldr	x8, [x24]
100761458:     	subs	x8, x8, #0x1
10076145c:     	str	x8, [x24]
100761460:     	b.eq	0x10076156c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3588>
100761464:     	ldr	x8, [x25]
100761468:     	subs	x8, x8, #0x1
10076146c:     	str	x8, [x25]
100761470:     	b.eq	0x10076158c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x35a8>
100761474:     	cbnz	x27, 0x1007615a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x35bc>
100761478:     	b	0x1007619ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x39c8>
10076147c:     	str	xzr, [sp, #0xd8]
100761480:     	ldr	q0, [x21, #0x60]
100761484:     	stur	q0, [x29, #-0xc0]
100761488:     	ldr	x8, [x21, #0x70]
10076148c:     	stur	x8, [x29, #-0xb0]
100761490:     	stp	xzr, xzr, [x21, #0x68]
100761494:     	str	xzr, [x21, #0x60]
100761498:     	mov	w23, #0x42              ; =66
10076149c:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
1007614a0:     	ldr	q0, [x21, #0x60]
1007614a4:     	stur	q0, [x29, #-0xc0]
1007614a8:     	ldr	x8, [x21, #0x70]
1007614ac:     	stur	x8, [x29, #-0xb0]
1007614b0:     	stp	xzr, xzr, [x21, #0x68]
1007614b4:     	str	xzr, [x21, #0x60]
1007614b8:     	ldr	x8, [x24]
1007614bc:     	subs	x8, x8, #0x1
1007614c0:     	str	x8, [x24]
1007614c4:     	b.eq	0x1007614d0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x34ec>
1007614c8:     	mov	w23, #0x43              ; =67
1007614cc:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
1007614d0:     	ldr	x8, [x24, #0x8]
1007614d4:     	ldr	x8, [x8, #0x30]
1007614d8:     	mov	x0, x24
1007614dc:     	blr	x8
1007614e0:     	mov	w23, #0x43              ; =67
1007614e4:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
1007614e8:     	ldr	q0, [x21, #0x60]
1007614ec:     	stur	q0, [x29, #-0xc0]
1007614f0:     	ldr	x8, [x21, #0x70]
1007614f4:     	stur	x8, [x29, #-0xb0]
1007614f8:     	stp	xzr, xzr, [x21, #0x68]
1007614fc:     	str	xzr, [x21, #0x60]
100761500:     	ldr	x8, [x24]
100761504:     	subs	x8, x8, #0x1
100761508:     	str	x8, [x24]
10076150c:     	b.ne	0x100761520 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x353c>
100761510:     	ldr	x8, [x24, #0x8]
100761514:     	ldr	x8, [x8, #0x30]
100761518:     	mov	x0, x24
10076151c:     	blr	x8
100761520:     	ldr	x8, [x25]
100761524:     	subs	x8, x8, #0x1
100761528:     	str	x8, [x25]
10076152c:     	b.ne	0x1007614c8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x34e4>
100761530:     	ldr	x8, [x25, #0x8]
100761534:     	ldr	x8, [x8, #0x30]
100761538:     	mov	x0, x25
10076153c:     	b	0x1007614dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x34f8>
100761540:     	str	xzr, [sp, #0xd8]
100761544:     	ldr	q0, [x21, #0x60]
100761548:     	stur	q0, [x29, #-0xc0]
10076154c:     	ldr	x8, [x21, #0x70]
100761550:     	stur	x8, [x29, #-0xb0]
100761554:     	stp	xzr, xzr, [x21, #0x68]
100761558:     	str	xzr, [x21, #0x60]
10076155c:     	mov	w23, #0x41              ; =65
100761560:     	ldr	x8, [sp, #0xa0]
100761564:     	str	x8, [sp, #0xf8]
100761568:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
10076156c:     	ldr	x8, [x24, #0x8]
100761570:     	ldr	x8, [x8, #0x30]
100761574:     	mov	x0, x24
100761578:     	blr	x8
10076157c:     	ldr	x8, [x25]
100761580:     	subs	x8, x8, #0x1
100761584:     	str	x8, [x25]
100761588:     	b.ne	0x100761474 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3490>
10076158c:     	ldr	x8, [x25, #0x8]
100761590:     	ldr	x8, [x8, #0x30]
100761594:     	mov	x0, x25
100761598:     	blr	x8
10076159c:     	cbz	x27, 0x1007619ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x39c8>
1007615a0:     	mov	w8, #0x43               ; =67
1007615a4:     	str	w8, [x20, #0x28]
1007615a8:     	stur	x27, [x29, #-0x80]
1007615ac:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007615b0:     	add	x8, x8, #0xbf8
1007615b4:     	ldr	q0, [x8]
1007615b8:     	sub	x8, x29, #0xa0
1007615bc:     	stur	q0, [x8, #0x28]
1007615c0:     	sub	x2, x29, #0x80
1007615c4:     	mov	x0, x21
1007615c8:     	mov	x1, x23
1007615cc:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1007615d0:     	mov	x23, x0
1007615d4:     	ldr	x8, [x27]
1007615d8:     	subs	x8, x8, #0x1
1007615dc:     	str	x8, [x27]
1007615e0:     	b.ne	0x1007615f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3610>
1007615e4:     	ldr	x8, [x27, #0x8]
1007615e8:     	ldr	x8, [x8, #0x30]
1007615ec:     	mov	x0, x27
1007615f0:     	blr	x8
1007615f4:     	cbz	x23, 0x1007619ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x39c8>
1007615f8:     	ldr	x8, [x23]
1007615fc:     	subs	x8, x8, #0x1
100761600:     	str	x8, [x23]
100761604:     	b.ne	0x100761618 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3634>
100761608:     	ldr	x8, [x23, #0x8]
10076160c:     	ldr	x8, [x8, #0x30]
100761610:     	mov	x0, x23
100761614:     	blr	x8
100761618:     	adrp	x22, 0x102600000 <__MergedGlobals.136+0xa38>
10076161c:     	add	x22, x22, #0xa30
100761620:     	ldr	x24, [x22, #0x168]
100761624:     	mov	w0, #0x3                ; =3
100761628:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10076162c:     	mov	x23, x0
100761630:     	mov	x1, x24
100761634:     	ldr	x2, [sp, #0x108]
100761638:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10076163c:     	ldr	x25, [x22, #0xb8]
100761640:     	ldr	x2, [x22]
100761644:     	mov	x0, x21
100761648:     	ldr	x1, [sp, #0xb8]
10076164c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100761650:     	cbz	x0, 0x1007619cc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x39e8>
100761654:     	mov	x24, x0
100761658:     	mov	x0, x23
10076165c:     	mov	x1, x25
100761660:     	mov	x2, x24
100761664:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100761668:     	ldr	x8, [x24]
10076166c:     	subs	x8, x8, #0x1
100761670:     	str	x8, [x24]
100761674:     	b.ne	0x100761688 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x36a4>
100761678:     	ldr	x8, [x24, #0x8]
10076167c:     	ldr	x8, [x8, #0x30]
100761680:     	mov	x0, x24
100761684:     	blr	x8
100761688:     	ldr	x1, [x26, #0xba0]
10076168c:     	mov	x0, x23
100761690:     	ldr	x2, [sp, #0xd0]
100761694:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100761698:     	cbz	x19, 0x100761a08 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3a24>
10076169c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007616a0:     	ldr	x2, [x8, #0xc20]
1007616a4:     	mov	x0, x21
1007616a8:     	mov	x1, x19
1007616ac:     	mov	x3, x23
1007616b0:     	bl	0x10075cfa4 <_SET_SUBSCRIPT>
1007616b4:     	mov	x24, x0
1007616b8:     	ldr	x8, [x23]
1007616bc:     	subs	x8, x8, #0x1
1007616c0:     	str	x8, [x23]
1007616c4:     	b.ne	0x1007616d8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x36f4>
1007616c8:     	ldr	x8, [x23, #0x8]
1007616cc:     	ldr	x8, [x8, #0x30]
1007616d0:     	mov	x0, x23
1007616d4:     	blr	x8
1007616d8:     	tbz	w24, #0x0, 0x100761a7c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3a98>
1007616dc:     	ldp	x25, x27, [sp, #0xa8]
1007616e0:     	mov	x22, x20
1007616e4:     	ldp	x24, x26, [sp, #0xc0]
1007616e8:     	ldr	x28, [sp, #0xb8]
1007616ec:     	ldr	x20, [sp, #0xd0]
1007616f0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007616f4:     	ldr	x2, [x8, #0xac0]
1007616f8:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007616fc:     	ldr	x3, [x3, #0x3a0]
100761700:     	mov	x0, x21
100761704:     	mov	x1, x19
100761708:     	bl	0x10075cfa4 <_SET_SUBSCRIPT>
10076170c:     	tbz	w0, #0x0, 0x100761984 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x39a0>
100761710:     	ldr	x8, [x21, #0x38]
100761714:     	ldr	x9, [x8, #0x8]
100761718:     	ldp	x21, x9, [x9, #0x28]
10076171c:     	str	x9, [x8, #0x8]
100761720:     	mov	w8, #-0x1               ; =-1
100761724:     	str	w8, [x21, #0x40]
100761728:     	ldr	x0, [x21, #0x10]
10076172c:     	cbz	x0, 0x100761750 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x376c>
100761730:     	str	xzr, [x21, #0x10]
100761734:     	ldr	x8, [x0]
100761738:     	subs	x8, x8, #0x1
10076173c:     	str	x8, [x0]
100761740:     	b.ne	0x100761750 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x376c>
100761744:     	ldr	x8, [x0, #0x8]
100761748:     	ldr	x8, [x8, #0x30]
10076174c:     	blr	x8
100761750:     	ldr	x8, [x21]
100761754:     	subs	x8, x8, #0x1
100761758:     	str	x8, [x21]
10076175c:     	ldr	x22, [sp, #0x108]
100761760:     	b.ne	0x100761774 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3790>
100761764:     	ldr	x8, [x21, #0x8]
100761768:     	ldr	x8, [x8, #0x30]
10076176c:     	mov	x0, x21
100761770:     	blr	x8
100761774:     	str	xzr, [x21, #0x88]
100761778:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076177c:     	ldr	x8, [x8, #0x388]
100761780:     	ldr	x9, [x8]
100761784:     	add	x9, x9, #0x1
100761788:     	str	x9, [x8]
10076178c:     	cbz	x26, 0x1007617b0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x37cc>
100761790:     	ldr	x8, [x26]
100761794:     	subs	x8, x8, #0x1
100761798:     	str	x8, [x26]
10076179c:     	b.ne	0x1007617b0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x37cc>
1007617a0:     	ldr	x8, [x26, #0x8]
1007617a4:     	ldr	x8, [x8, #0x30]
1007617a8:     	mov	x0, x26
1007617ac:     	blr	x8
1007617b0:     	cbz	x24, 0x1007617d4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x37f0>
1007617b4:     	ldr	x8, [x24]
1007617b8:     	subs	x8, x8, #0x1
1007617bc:     	str	x8, [x24]
1007617c0:     	b.ne	0x1007617d4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x37f0>
1007617c4:     	ldr	x8, [x24, #0x8]
1007617c8:     	ldr	x8, [x8, #0x30]
1007617cc:     	mov	x0, x24
1007617d0:     	blr	x8
1007617d4:     	cbz	x27, 0x1007617f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3814>
1007617d8:     	ldr	x8, [x27]
1007617dc:     	subs	x8, x8, #0x1
1007617e0:     	str	x8, [x27]
1007617e4:     	b.ne	0x1007617f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3814>
1007617e8:     	ldr	x8, [x27, #0x8]
1007617ec:     	ldr	x8, [x8, #0x30]
1007617f0:     	mov	x0, x27
1007617f4:     	blr	x8
1007617f8:     	ldr	x21, [sp, #0x100]
1007617fc:     	ldr	x23, [sp, #0xe8]
100761800:     	cbz	x28, 0x100761824 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3840>
100761804:     	ldr	x8, [x28]
100761808:     	subs	x8, x8, #0x1
10076180c:     	str	x8, [x28]
100761810:     	b.ne	0x100761824 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3840>
100761814:     	ldr	x8, [x28, #0x8]
100761818:     	ldr	x8, [x8, #0x30]
10076181c:     	mov	x0, x28
100761820:     	blr	x8
100761824:     	cbz	x20, 0x100761848 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3864>
100761828:     	ldr	x8, [x20]
10076182c:     	subs	x8, x8, #0x1
100761830:     	str	x8, [x20]
100761834:     	b.ne	0x100761848 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3864>
100761838:     	ldr	x8, [x20, #0x8]
10076183c:     	ldr	x8, [x8, #0x30]
100761840:     	mov	x0, x20
100761844:     	blr	x8
100761848:     	cbz	x22, 0x10076186c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3888>
10076184c:     	ldr	x8, [x22]
100761850:     	subs	x8, x8, #0x1
100761854:     	str	x8, [x22]
100761858:     	b.ne	0x10076186c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3888>
10076185c:     	ldr	x8, [x22, #0x8]
100761860:     	ldr	x8, [x8, #0x30]
100761864:     	mov	x0, x22
100761868:     	blr	x8
10076186c:     	cbz	x21, 0x100761890 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x38ac>
100761870:     	ldr	x8, [x21]
100761874:     	subs	x8, x8, #0x1
100761878:     	str	x8, [x21]
10076187c:     	b.ne	0x100761890 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x38ac>
100761880:     	ldr	x8, [x21, #0x8]
100761884:     	ldr	x8, [x8, #0x30]
100761888:     	mov	x0, x21
10076188c:     	blr	x8
100761890:     	ldp	x22, x20, [sp, #0xd8]
100761894:     	ldp	x21, x0, [sp, #0xf0]
100761898:     	cbz	x0, 0x1007618b8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x38d4>
10076189c:     	ldr	x8, [x0]
1007618a0:     	subs	x8, x8, #0x1
1007618a4:     	str	x8, [x0]
1007618a8:     	b.ne	0x1007618b8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x38d4>
1007618ac:     	ldr	x8, [x0, #0x8]
1007618b0:     	ldr	x8, [x8, #0x30]
1007618b4:     	blr	x8
1007618b8:     	cbz	x21, 0x1007618dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x38f8>
1007618bc:     	ldr	x8, [x21]
1007618c0:     	subs	x8, x8, #0x1
1007618c4:     	str	x8, [x21]
1007618c8:     	b.ne	0x1007618dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x38f8>
1007618cc:     	ldr	x8, [x21, #0x8]
1007618d0:     	ldr	x8, [x8, #0x30]
1007618d4:     	mov	x0, x21
1007618d8:     	blr	x8
1007618dc:     	cbz	x23, 0x100761900 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x391c>
1007618e0:     	ldr	x8, [x23]
1007618e4:     	subs	x8, x8, #0x1
1007618e8:     	str	x8, [x23]
1007618ec:     	b.ne	0x100761900 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x391c>
1007618f0:     	ldr	x8, [x23, #0x8]
1007618f4:     	ldr	x8, [x8, #0x30]
1007618f8:     	mov	x0, x23
1007618fc:     	blr	x8
100761900:     	cbz	x20, 0x100761924 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3940>
100761904:     	ldr	x8, [x20]
100761908:     	subs	x8, x8, #0x1
10076190c:     	str	x8, [x20]
100761910:     	b.ne	0x100761924 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3940>
100761914:     	ldr	x8, [x20, #0x8]
100761918:     	ldr	x8, [x8, #0x30]
10076191c:     	mov	x0, x20
100761920:     	blr	x8
100761924:     	cbz	x22, 0x100761948 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3964>
100761928:     	ldr	x8, [x22]
10076192c:     	subs	x8, x8, #0x1
100761930:     	str	x8, [x22]
100761934:     	b.ne	0x100761948 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3964>
100761938:     	ldr	x8, [x22, #0x8]
10076193c:     	ldr	x8, [x8, #0x30]
100761940:     	mov	x0, x22
100761944:     	blr	x8
100761948:     	ldr	x8, [x25]
10076194c:     	subs	x8, x8, #0x1
100761950:     	str	x8, [x25]
100761954:     	b.ne	0x100761968 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3984>
100761958:     	ldr	x8, [x25, #0x8]
10076195c:     	ldr	x8, [x8, #0x30]
100761960:     	mov	x0, x25
100761964:     	blr	x8
100761968:     	ldr	x8, [x19]
10076196c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100761970:     	ldr	x0, [x0, #0x388]
100761974:     	subs	x8, x8, #0x1
100761978:     	str	x8, [x19]
10076197c:     	b.ne	0x10075f444 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1460>
100761980:     	b	0x10075f42c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1448>
100761984:     	str	x20, [sp, #0xd0]
100761988:     	ldr	q0, [x21, #0x60]
10076198c:     	stur	q0, [x29, #-0xc0]
100761990:     	ldr	x23, [x21, #0x70]
100761994:     	stur	x23, [x29, #-0xb0]
100761998:     	stp	xzr, xzr, [x21, #0x68]
10076199c:     	str	xzr, [x21, #0x60]
1007619a0:     	mov	w1, #0x48               ; =72
1007619a4:     	cbnz	x23, 0x10075f04c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1068>
1007619a8:     	b	0x10075f0a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x10c4>
1007619ac:     	ldr	q0, [x21, #0x60]
1007619b0:     	stur	q0, [x29, #-0xc0]
1007619b4:     	ldr	x8, [x21, #0x70]
1007619b8:     	stur	x8, [x29, #-0xb0]
1007619bc:     	stp	xzr, xzr, [x21, #0x68]
1007619c0:     	str	xzr, [x21, #0x60]
1007619c4:     	mov	w23, #0x43              ; =67
1007619c8:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
1007619cc:     	ldr	q0, [x21, #0x60]
1007619d0:     	stur	q0, [x29, #-0xc0]
1007619d4:     	ldr	x8, [x21, #0x70]
1007619d8:     	stur	x8, [x29, #-0xb0]
1007619dc:     	stp	xzr, xzr, [x21, #0x68]
1007619e0:     	str	xzr, [x21, #0x60]
1007619e4:     	ldr	x8, [x23]
1007619e8:     	subs	x8, x8, #0x1
1007619ec:     	str	x8, [x23]
1007619f0:     	b.ne	0x100761a94 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3ab0>
1007619f4:     	ldr	x8, [x23, #0x8]
1007619f8:     	ldr	x8, [x8, #0x30]
1007619fc:     	mov	x0, x23
100761a00:     	blr	x8
100761a04:     	b	0x100761a94 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3ab0>
100761a08:     	ldr	x8, [x23]
100761a0c:     	subs	x8, x8, #0x1
100761a10:     	str	x8, [x23]
100761a14:     	b.ne	0x100761a28 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3a44>
100761a18:     	ldr	x8, [x23, #0x8]
100761a1c:     	ldr	x8, [x8, #0x30]
100761a20:     	mov	x0, x23
100761a24:     	blr	x8
100761a28:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100761a2c:     	ldr	x2, [x8, #0xb28]
100761a30:     	sub	x1, x29, #0xc0
100761a34:     	mov	x0, x21
100761a38:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100761a3c:     	ldur	x8, [x29, #-0xc0]
100761a40:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100761a44:     	ldr	x9, [x9, #0x388]
100761a48:     	cmp	x8, x9
100761a4c:     	b.eq	0x100761a6c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3a88>
100761a50:     	cbz	x8, 0x100761a6c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3a88>
100761a54:     	sub	x8, x29, #0xc0
100761a58:     	sub	x1, x29, #0xc0
100761a5c:     	orr	x2, x8, #0x8
100761a60:     	add	x3, x8, #0x10
100761a64:     	mov	x0, x21
100761a68:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100761a6c:     	ldur	x1, [x29, #-0xb8]
100761a70:     	ldr	x0, [x21, #0x140]
100761a74:     	bl	0x10075ca78 <_CHAIN_EXCEPTION>
100761a78:     	b	0x100761a94 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x3ab0>
100761a7c:     	ldr	q0, [x21, #0x60]
100761a80:     	stur	q0, [x29, #-0xc0]
100761a84:     	ldr	x8, [x21, #0x70]
100761a88:     	stur	x8, [x29, #-0xb0]
100761a8c:     	stp	xzr, xzr, [x21, #0x68]
100761a90:     	str	xzr, [x21, #0x60]
100761a94:     	mov	w23, #0x44              ; =68
100761a98:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
100761a9c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100761aa0:     	ldr	x2, [x8, #0xa10]
100761aa4:     	sub	x1, x29, #0xc0
100761aa8:     	mov	x0, x21
100761aac:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100761ab0:     	mov	w23, #0x43              ; =67
100761ab4:     	b	0x10075f9f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x1a14>
100761ab8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100761abc:     	ldr	x2, [x8, #0xa10]
100761ac0:     	sub	x1, x29, #0xc0
100761ac4:     	mov	x0, x21
100761ac8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100761acc:     	b	0x100760e14 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__3_run+0x2e30>

0000000100761ffc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status>:
100761ffc:     	sub	sp, sp, #0x1b0
100762000:     	stp	x28, x27, [sp, #0x150]
100762004:     	stp	x26, x25, [sp, #0x160]
100762008:     	stp	x24, x23, [sp, #0x170]
10076200c:     	stp	x22, x21, [sp, #0x180]
100762010:     	stp	x20, x19, [sp, #0x190]
100762014:     	stp	x29, x30, [sp, #0x1a0]
100762018:     	add	x29, sp, #0x1a0
10076201c:     	mov	x22, x0
100762020:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100762024:     	ldr	x8, [x8, #0x10]
100762028:     	ldr	x8, [x8]
10076202c:     	stur	x8, [x29, #-0x60]
100762030:     	ldp	x21, x27, [x2]
100762034:     	ldr	x19, [x2, #0x10]
100762038:     	stp	xzr, xzr, [x29, #-0xc0]
10076203c:     	stur	xzr, [x29, #-0xb0]
100762040:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
100762044:     	ldr	x24, [x25, #0x9c0]
100762048:     	cbz	x24, 0x100762088 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x8c>
10076204c:     	ldr	x8, [x24]
100762050:     	cmp	x8, #0x2
100762054:     	b.lt	0x100762064 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x68>
100762058:     	sub	x8, x8, #0x1
10076205c:     	str	x8, [x24]
100762060:     	b	0x100762088 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x8c>
100762064:     	ldr	x9, [x24, #0x10]
100762068:     	cbz	x9, 0x1007620b0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xb4>
10076206c:     	subs	x8, x8, #0x1
100762070:     	str	x8, [x24]
100762074:     	b.ne	0x100762088 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x8c>
100762078:     	ldr	x8, [x24, #0x8]
10076207c:     	ldr	x8, [x8, #0x30]
100762080:     	mov	x0, x24
100762084:     	blr	x8
100762088:     	adrp	x20, 0x102600000 <__MergedGlobals.136+0xa38>
10076208c:     	add	x20, x20, #0x958
100762090:     	ldr	x1, [x20]
100762094:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100762098:     	ldr	x2, [x8, #0xa20]
10076209c:     	mov	x0, x22
1007620a0:     	mov	w3, #0x20               ; =32
1007620a4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007620a8:     	mov	x24, x0
1007620ac:     	str	x0, [x20, #0x68]
1007620b0:     	ldr	x9, [x22, #0x38]
1007620b4:     	add	x10, x24, #0x58
1007620b8:     	ldr	x8, [x9, #0x8]
1007620bc:     	str	x8, [x24, #0x88]
1007620c0:     	str	x10, [x9, #0x8]
1007620c4:     	cbz	x8, 0x100762110 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x114>
1007620c8:     	ldrb	w9, [x8, #0x45]
1007620cc:     	cmp	w9, #0x1
1007620d0:     	b.eq	0x1007620f0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xf4>
1007620d4:     	ldr	x9, [x8, #0x38]
1007620d8:     	ldr	x10, [x8, #0x20]
1007620dc:     	ldrsw	x11, [x10, #0xa8]
1007620e0:     	add	x10, x10, x11, lsl #1
1007620e4:     	add	x10, x10, #0xb8
1007620e8:     	cmp	x9, x10
1007620ec:     	b.lo	0x100762110 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x114>
1007620f0:     	ldr	x9, [x24, #0x80]
1007620f4:     	cbz	x9, 0x100762110 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x114>
1007620f8:     	ldr	x8, [x8, #0x28]
1007620fc:     	str	x8, [x9, #0x10]
100762100:     	cbz	x8, 0x100762110 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x114>
100762104:     	ldr	x9, [x8]
100762108:     	add	x9, x9, #0x1
10076210c:     	str	x9, [x8]
100762110:     	str	wzr, [x24, #0x40]
100762114:     	ldr	x8, [x24]
100762118:     	add	x8, x8, #0x1
10076211c:     	str	x8, [x24]
100762120:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100762124:     	ldr	x2, [x8, #0x9f8]
100762128:     	mov	x0, x22
10076212c:     	mov	x1, x21
100762130:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100762134:     	cbz	x0, 0x10076229c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x2a0>
100762138:     	mov	x26, x0
10076213c:     	adrp	x20, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100762140:     	add	x20, x20, #0xf78
100762144:     	ldr	x2, [x20, #0xb0]
100762148:     	mov	x0, x22
10076214c:     	mov	x1, x26
100762150:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100762154:     	cbz	x0, 0x100762310 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x314>
100762158:     	mov	x23, x0
10076215c:     	mov	w8, #0x4b               ; =75
100762160:     	str	w8, [x24, #0x28]
100762164:     	mov	x0, x22
100762168:     	mov	x1, x23
10076216c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100762170:     	ldr	x8, [x23]
100762174:     	subs	x8, x8, #0x1
100762178:     	str	x8, [x23]
10076217c:     	b.eq	0x1007622f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x2f8>
100762180:     	cbz	x0, 0x100762310 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x314>
100762184:     	str	x0, [sp, #0x30]
100762188:     	ldr	x2, [x20, #0xb8]
10076218c:     	mov	x0, x22
100762190:     	mov	x1, x26
100762194:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100762198:     	str	x0, [sp, #0x38]
10076219c:     	cbz	x0, 0x10076233c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x340>
1007621a0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007621a4:     	ldr	x2, [x8, #0xa00]
1007621a8:     	mov	x0, x22
1007621ac:     	mov	x1, x21
1007621b0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007621b4:     	mov	x23, x0
1007621b8:     	str	x27, [sp, #0x28]
1007621bc:     	cbz	x0, 0x100762354 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x358>
1007621c0:     	ldr	x2, [x20, #0x160]
1007621c4:     	mov	x0, x22
1007621c8:     	mov	x1, x23
1007621cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007621d0:     	mov	x25, x0
1007621d4:     	ldr	x8, [x23]
1007621d8:     	subs	x8, x8, #0x1
1007621dc:     	str	x8, [x23]
1007621e0:     	b.ne	0x1007621f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x1f8>
1007621e4:     	ldr	x8, [x23, #0x8]
1007621e8:     	ldr	x8, [x8, #0x30]
1007621ec:     	mov	x0, x23
1007621f0:     	blr	x8
1007621f4:     	cbz	x25, 0x100762350 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x354>
1007621f8:     	mov	w8, #0x4c               ; =76
1007621fc:     	str	w8, [x24, #0x28]
100762200:     	mov	x0, x22
100762204:     	mov	x1, x25
100762208:     	mov	x2, x19
10076220c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100762210:     	mov	x23, x0
100762214:     	ldr	x8, [x25]
100762218:     	subs	x8, x8, #0x1
10076221c:     	str	x8, [x25]
100762220:     	ldr	x20, [sp, #0x38]
100762224:     	b.ne	0x100762238 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x23c>
100762228:     	ldr	x8, [x25, #0x8]
10076222c:     	ldr	x8, [x8, #0x30]
100762230:     	mov	x0, x25
100762234:     	blr	x8
100762238:     	cbz	x23, 0x100762354 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x358>
10076223c:     	bl	0x10075c77c <_module_var_accessor_backend$services$canvas_collaboration$upload_jobs$require>
100762240:     	cbz	x0, 0x100763180 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x1184>
100762244:     	mov	x27, x0
100762248:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076224c:     	ldr	x8, [x8, #0x3a0]
100762250:     	cmp	x23, x8
100762254:     	b.eq	0x100762b58 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xb5c>
100762258:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076225c:     	ldr	x8, [x8, #0x380]
100762260:     	cmp	x23, x8
100762264:     	b.eq	0x100762bd0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xbd4>
100762268:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076226c:     	ldr	x8, [x8, #0x388]
100762270:     	cmp	x23, x8
100762274:     	b.eq	0x100762bd0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xbd4>
100762278:     	ldr	x8, [x23, #0x8]
10076227c:     	ldr	x9, [x8, #0x60]
100762280:     	cbz	x9, 0x100762514 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x518>
100762284:     	ldr	x9, [x9, #0x48]
100762288:     	cbz	x9, 0x100762514 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x518>
10076228c:     	mov	x0, x23
100762290:     	blr	x9
100762294:     	sxtw	x0, w0
100762298:     	b	0x100762b50 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xb54>
10076229c:     	mov	x23, #0x0               ; =0
1007622a0:     	ldr	q0, [x22, #0x60]
1007622a4:     	stur	q0, [x29, #-0xc0]
1007622a8:     	ldr	x8, [x22, #0x70]
1007622ac:     	stur	x8, [x29, #-0xb0]
1007622b0:     	stp	xzr, xzr, [x22, #0x68]
1007622b4:     	str	xzr, [x22, #0x60]
1007622b8:     	str	x8, [sp, #0x70]
1007622bc:     	ldur	q0, [x29, #-0xc0]
1007622c0:     	str	q0, [sp, #0x60]
1007622c4:     	mov	w28, #0x4b              ; =75
1007622c8:     	ldr	q0, [sp, #0x60]
1007622cc:     	stur	q0, [x29, #-0xc0]
1007622d0:     	mov	x20, x8
1007622d4:     	stur	x8, [x29, #-0xb0]
1007622d8:     	cbnz	x8, 0x1007626ec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x6f0>
1007622dc:     	mov	x0, x24
1007622e0:     	mov	x1, x28
1007622e4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007622e8:     	ldur	x8, [x29, #-0xb0]
1007622ec:     	cbnz	x8, 0x10076271c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x720>
1007622f0:     	b	0x100762744 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x748>
1007622f4:     	ldr	x8, [x23, #0x8]
1007622f8:     	ldr	x8, [x8, #0x30]
1007622fc:     	mov	x28, x0
100762300:     	mov	x0, x23
100762304:     	blr	x8
100762308:     	mov	x0, x28
10076230c:     	cbnz	x28, 0x100762184 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x188>
100762310:     	mov	x8, x22
100762314:     	ldr	x9, [x8, #0x60]!
100762318:     	stur	x9, [x29, #-0xc0]
10076231c:     	mov	x23, #0x0               ; =0
100762320:     	mov	x20, #0x0               ; =0
100762324:     	ldp	x9, x10, [x22, #0x68]
100762328:     	stp	x9, x10, [x29, #-0xb8]
10076232c:     	stp	xzr, xzr, [x8, #0x8]
100762330:     	str	xzr, [x8]
100762334:     	mov	w28, #0x4b              ; =75
100762338:     	b	0x100762654 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x658>
10076233c:     	mov	x8, x22
100762340:     	ldr	x9, [x8, #0x60]!
100762344:     	stur	x9, [x29, #-0xc0]
100762348:     	ldr	x0, [sp, #0x30]
10076234c:     	b	0x10076231c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x320>
100762350:     	mov	x23, #0x0               ; =0
100762354:     	ldr	q0, [x22, #0x60]
100762358:     	stur	q0, [x29, #-0xc0]
10076235c:     	ldr	x8, [x22, #0x70]
100762360:     	stur	x8, [x29, #-0xb0]
100762364:     	stp	xzr, xzr, [x22, #0x68]
100762368:     	str	xzr, [x22, #0x60]
10076236c:     	mov	w1, #0x4c               ; =76
100762370:     	ldur	q0, [x29, #-0xc0]
100762374:     	str	q0, [sp, #0xa0]
100762378:     	ldur	x8, [x29, #-0xb0]
10076237c:     	str	x8, [sp, #0xb0]
100762380:     	stp	xzr, xzr, [x29, #-0xb8]
100762384:     	stur	xzr, [x29, #-0xc0]
100762388:     	ldr	x20, [x22, #0x140]
10076238c:     	cbz	x20, 0x10076239c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x3a0>
100762390:     	ldr	x8, [x20]
100762394:     	add	x8, x8, #0x1
100762398:     	str	x8, [x20]
10076239c:     	ldr	x25, [sp, #0xb0]
1007623a0:     	mov	x0, x24
1007623a4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007623a8:     	cbz	x25, 0x1007623bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x3c0>
1007623ac:     	str	x25, [x0, #0x10]
1007623b0:     	ldr	x8, [x25]
1007623b4:     	add	x8, x8, #0x1
1007623b8:     	str	x8, [x25]
1007623bc:     	ldr	x8, [sp, #0xb0]
1007623c0:     	cbz	x8, 0x1007623ec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x3f0>
1007623c4:     	ldr	x9, [x8]
1007623c8:     	subs	x9, x9, #0x1
1007623cc:     	str	x9, [x8]
1007623d0:     	b.ne	0x1007623ec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x3f0>
1007623d4:     	ldr	x9, [x8, #0x8]
1007623d8:     	ldr	x9, [x9, #0x30]
1007623dc:     	mov	x25, x0
1007623e0:     	mov	x0, x8
1007623e4:     	blr	x9
1007623e8:     	mov	x0, x25
1007623ec:     	str	x0, [sp, #0xb0]
1007623f0:     	add	x1, sp, #0xa0
1007623f4:     	mov	x0, x22
1007623f8:     	bl	0x10075d0c8 <_PUBLISH_CURRENT_EXCEPTION>
1007623fc:     	ldr	x8, [x22, #0x140]
100762400:     	ldr	x1, [x8, #0x8]
100762404:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100762408:     	ldr	x8, [x8, #0xc0]
10076240c:     	ldr	x2, [x8]
100762410:     	mov	x0, x22
100762414:     	bl	0x10075d208 <_EXCEPTION_MATCH_BOOL>
100762418:     	str	w0, [sp, #0x20]
10076241c:     	cbz	w0, 0x1007624b4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x4b8>
100762420:     	ldr	x8, [x22, #0x140]
100762424:     	ldr	x9, [x8, #0x8]
100762428:     	ldr	x10, [x8, #0x28]
10076242c:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100762430:     	ldr	x28, [x28, #0x388]
100762434:     	cmp	x10, #0x0
100762438:     	csel	x10, x28, x10, eq
10076243c:     	mov	w11, #0x4b              ; =75
100762440:     	str	w11, [x24, #0x28]
100762444:     	stp	x9, x8, [x29, #-0x80]
100762448:     	stur	x10, [x29, #-0x70]
10076244c:     	sub	x2, x29, #0x80
100762450:     	mov	x0, x22
100762454:     	ldr	x1, [sp, #0x38]
100762458:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10076245c:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
100762460:     	cbz	x0, 0x1007624d8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x4dc>
100762464:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100762468:     	ldr	x8, [x8, #0x3a0]
10076246c:     	cmp	x0, x8
100762470:     	b.eq	0x100762558 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x55c>
100762474:     	mov	w25, #0x0               ; =0
100762478:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076247c:     	ldr	x8, [x8, #0x380]
100762480:     	cmp	x0, x8
100762484:     	b.eq	0x10076255c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x560>
100762488:     	cmp	x0, x28
10076248c:     	b.eq	0x10076255c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x560>
100762490:     	ldr	x8, [x0, #0x8]
100762494:     	ldr	x9, [x8, #0x60]
100762498:     	cbz	x9, 0x1007624f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x4fc>
10076249c:     	ldr	x9, [x9, #0x48]
1007624a0:     	cbz	x9, 0x1007624f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x4fc>
1007624a4:     	mov	x27, x0
1007624a8:     	blr	x9
1007624ac:     	sxtw	x0, w0
1007624b0:     	b	0x100762548 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x54c>
1007624b4:     	sub	x1, x29, #0xc0
1007624b8:     	mov	x0, x22
1007624bc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007624c0:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
1007624c4:     	tbz	w0, #0x0, 0x100763170 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x1174>
1007624c8:     	mov	w28, #0x0               ; =0
1007624cc:     	ldur	x8, [x29, #-0xb0]
1007624d0:     	cbnz	x8, 0x1007625c8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x5cc>
1007624d4:     	b	0x1007625dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x5e0>
1007624d8:     	ldr	q0, [x22, #0x60]
1007624dc:     	stur	q0, [x29, #-0xc0]
1007624e0:     	ldr	x8, [x22, #0x70]
1007624e4:     	stur	x8, [x29, #-0xb0]
1007624e8:     	stp	xzr, xzr, [x22, #0x68]
1007624ec:     	str	xzr, [x22, #0x60]
1007624f0:     	mov	w28, #0x4b              ; =75
1007624f4:     	b	0x1007625dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x5e0>
1007624f8:     	ldr	x9, [x8, #0x70]
1007624fc:     	cbz	x9, 0x100762530 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x534>
100762500:     	ldr	x9, [x9]
100762504:     	cbz	x9, 0x100762530 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x534>
100762508:     	mov	x27, x0
10076250c:     	blr	x9
100762510:     	b	0x100762548 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x54c>
100762514:     	ldr	x9, [x8, #0x70]
100762518:     	cbz	x9, 0x100762b38 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xb3c>
10076251c:     	ldr	x9, [x9]
100762520:     	cbz	x9, 0x100762b38 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xb3c>
100762524:     	mov	x0, x23
100762528:     	blr	x9
10076252c:     	b	0x100762b50 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xb54>
100762530:     	ldr	x8, [x8, #0x68]
100762534:     	cbz	x8, 0x100762558 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x55c>
100762538:     	ldr	x8, [x8]
10076253c:     	cbz	x8, 0x100762558 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x55c>
100762540:     	mov	x27, x0
100762544:     	blr	x8
100762548:     	cmp	x0, #0x0
10076254c:     	b.le	0x100762b18 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xb1c>
100762550:     	mov	w25, #0x1               ; =1
100762554:     	b	0x100762b1c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xb20>
100762558:     	mov	w25, #0x1               ; =1
10076255c:     	ldr	x8, [x0]
100762560:     	subs	x8, x8, #0x1
100762564:     	str	x8, [x0]
100762568:     	b.ne	0x100762578 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x57c>
10076256c:     	ldr	x8, [x0, #0x8]
100762570:     	ldr	x8, [x8, #0x30]
100762574:     	blr	x8
100762578:     	cbz	w25, 0x1007625a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x5ac>
10076257c:     	cmn	w25, #0x1
100762580:     	b.ne	0x100762a10 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xa14>
100762584:     	ldr	q0, [x22, #0x60]
100762588:     	stur	q0, [x29, #-0xc0]
10076258c:     	ldr	x8, [x22, #0x70]
100762590:     	stur	x8, [x29, #-0xb0]
100762594:     	stp	xzr, xzr, [x22, #0x68]
100762598:     	str	xzr, [x22, #0x60]
10076259c:     	mov	w28, #0x4b              ; =75
1007625a0:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
1007625a4:     	b	0x1007625dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x5e0>
1007625a8:     	sub	x1, x29, #0xc0
1007625ac:     	mov	x0, x22
1007625b0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007625b4:     	tbz	w0, #0x0, 0x100763198 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x119c>
1007625b8:     	mov	w28, #0x0               ; =0
1007625bc:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
1007625c0:     	ldur	x8, [x29, #-0xb0]
1007625c4:     	cbz	x8, 0x1007625dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x5e0>
1007625c8:     	ldr	x9, [x8, #0x18]
1007625cc:     	cmp	x9, x24
1007625d0:     	b.ne	0x1007625dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x5e0>
1007625d4:     	ldr	w8, [x8, #0x24]
1007625d8:     	str	w8, [x24, #0x28]
1007625dc:     	ldur	q0, [x29, #-0xc0]
1007625e0:     	stur	q0, [x29, #-0x80]
1007625e4:     	ldur	x8, [x29, #-0xb0]
1007625e8:     	stur	x8, [x29, #-0x70]
1007625ec:     	stp	xzr, xzr, [x29, #-0xb8]
1007625f0:     	stur	xzr, [x29, #-0xc0]
1007625f4:     	ldr	x0, [x22, #0x140]
1007625f8:     	str	x20, [x22, #0x140]
1007625fc:     	cbz	x0, 0x10076261c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x620>
100762600:     	ldr	x8, [x0]
100762604:     	subs	x8, x8, #0x1
100762608:     	str	x8, [x0]
10076260c:     	b.ne	0x10076261c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x620>
100762610:     	ldr	x8, [x0, #0x8]
100762614:     	ldr	x8, [x8, #0x30]
100762618:     	blr	x8
10076261c:     	ldur	q0, [x29, #-0x80]
100762620:     	str	q0, [sp, #0x80]
100762624:     	ldur	x8, [x29, #-0x70]
100762628:     	str	x8, [sp, #0x90]
10076262c:     	stp	xzr, xzr, [x29, #-0xb8]
100762630:     	stur	xzr, [x29, #-0xc0]
100762634:     	ldr	x20, [sp, #0x38]
100762638:     	ldr	w8, [sp, #0x20]
10076263c:     	cbz	w8, 0x1007629d0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x9d4>
100762640:     	ldur	q0, [x29, #-0x80]
100762644:     	stur	q0, [x29, #-0xc0]
100762648:     	ldur	x8, [x29, #-0x70]
10076264c:     	stur	x8, [x29, #-0xb0]
100762650:     	ldr	x0, [sp, #0x30]
100762654:     	ldur	q0, [x29, #-0xc0]
100762658:     	str	q0, [sp, #0x60]
10076265c:     	ldur	x8, [x29, #-0xb0]
100762660:     	str	x8, [sp, #0x70]
100762664:     	stp	xzr, xzr, [x29, #-0xb8]
100762668:     	stur	xzr, [x29, #-0xc0]
10076266c:     	ldr	x8, [x26]
100762670:     	subs	x8, x8, #0x1
100762674:     	str	x8, [x26]
100762678:     	b.ne	0x1007626b0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x6b4>
10076267c:     	ldr	x8, [x26, #0x8]
100762680:     	ldr	x8, [x8, #0x30]
100762684:     	mov	x9, x26
100762688:     	mov	x26, x23
10076268c:     	mov	x23, x21
100762690:     	mov	x21, x20
100762694:     	mov	x20, x0
100762698:     	mov	x0, x9
10076269c:     	blr	x8
1007626a0:     	mov	x0, x20
1007626a4:     	mov	x20, x21
1007626a8:     	mov	x21, x23
1007626ac:     	mov	x23, x26
1007626b0:     	cbz	x0, 0x1007626c4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x6c8>
1007626b4:     	ldr	x8, [x0]
1007626b8:     	subs	x8, x8, #0x1
1007626bc:     	str	x8, [x0]
1007626c0:     	b.eq	0x100762994 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x998>
1007626c4:     	cbz	x20, 0x1007626d8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x6dc>
1007626c8:     	ldr	x8, [x20]
1007626cc:     	subs	x8, x8, #0x1
1007626d0:     	str	x8, [x20]
1007626d4:     	b.eq	0x1007629a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x9ac>
1007626d8:     	ldr	q0, [sp, #0x60]
1007626dc:     	stur	q0, [x29, #-0xc0]
1007626e0:     	ldr	x20, [sp, #0x70]
1007626e4:     	stur	x20, [x29, #-0xb0]
1007626e8:     	cbz	x20, 0x1007622dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x2e0>
1007626ec:     	ldr	x8, [x20, #0x18]
1007626f0:     	cmp	x8, x24
1007626f4:     	b.eq	0x100762748 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x74c>
1007626f8:     	mov	x0, x24
1007626fc:     	mov	x1, x28
100762700:     	bl	0x102443930 <_MAKE_TRACEBACK>
100762704:     	str	x20, [x0, #0x10]
100762708:     	ldr	x8, [x20]
10076270c:     	add	x8, x8, #0x1
100762710:     	str	x8, [x20]
100762714:     	ldur	x8, [x29, #-0xb0]
100762718:     	cbz	x8, 0x100762744 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x748>
10076271c:     	ldr	x9, [x8]
100762720:     	subs	x9, x9, #0x1
100762724:     	str	x9, [x8]
100762728:     	b.ne	0x100762744 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x748>
10076272c:     	ldr	x9, [x8, #0x8]
100762730:     	ldr	x9, [x9, #0x30]
100762734:     	mov	x20, x0
100762738:     	mov	x0, x8
10076273c:     	blr	x9
100762740:     	mov	x0, x20
100762744:     	stur	x0, [x29, #-0xb0]
100762748:     	stp	x19, x23, [sp, #0x10]
10076274c:     	stp	x21, x27, [sp]
100762750:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100762754:     	add	x1, x1, #0xc2b
100762758:     	mov	x0, x24
10076275c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100762760:     	ldr	x0, [x25, #0x9c0]
100762764:     	cmp	x24, x0
100762768:     	b.ne	0x10076278c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x790>
10076276c:     	ldr	x8, [x0]
100762770:     	subs	x8, x8, #0x1
100762774:     	str	x8, [x0]
100762778:     	b.ne	0x100762788 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x78c>
10076277c:     	ldr	x8, [x0, #0x8]
100762780:     	ldr	x8, [x8, #0x30]
100762784:     	blr	x8
100762788:     	str	xzr, [x25, #0x9c0]
10076278c:     	ldr	x8, [x22, #0x38]
100762790:     	ldr	x9, [x8, #0x8]
100762794:     	ldp	x24, x9, [x9, #0x28]
100762798:     	str	x9, [x8, #0x8]
10076279c:     	mov	w8, #-0x1               ; =-1
1007627a0:     	str	w8, [x24, #0x40]
1007627a4:     	ldr	x0, [x24, #0x10]
1007627a8:     	cbz	x0, 0x1007627c0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x7c4>
1007627ac:     	str	xzr, [x24, #0x10]
1007627b0:     	ldr	x8, [x0]
1007627b4:     	subs	x8, x8, #0x1
1007627b8:     	str	x8, [x0]
1007627bc:     	b.eq	0x100762974 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x978>
1007627c0:     	ldr	x8, [x24]
1007627c4:     	subs	x8, x8, #0x1
1007627c8:     	str	x8, [x24]
1007627cc:     	b.ne	0x1007627e0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x7e4>
1007627d0:     	ldr	x8, [x24, #0x8]
1007627d4:     	ldr	x8, [x8, #0x30]
1007627d8:     	mov	x0, x24
1007627dc:     	blr	x8
1007627e0:     	str	xzr, [x24, #0x88]
1007627e4:     	ldur	q0, [x29, #-0xc0]
1007627e8:     	str	q0, [sp, #0x40]
1007627ec:     	ldur	x8, [x29, #-0xb0]
1007627f0:     	str	x8, [sp, #0x50]
1007627f4:     	stp	xzr, xzr, [x29, #-0xc0]
1007627f8:     	stur	xzr, [x29, #-0xb0]
1007627fc:     	cbz	x23, 0x100762820 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x824>
100762800:     	ldr	x8, [x23]
100762804:     	subs	x8, x8, #0x1
100762808:     	str	x8, [x23]
10076280c:     	b.ne	0x100762820 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x824>
100762810:     	ldr	x8, [x23, #0x8]
100762814:     	ldr	x8, [x8, #0x30]
100762818:     	mov	x0, x23
10076281c:     	blr	x8
100762820:     	ldr	q0, [sp, #0x40]
100762824:     	stur	q0, [x29, #-0xc0]
100762828:     	ldr	x8, [sp, #0x50]
10076282c:     	stur	x8, [x29, #-0xb0]
100762830:     	ldr	x8, [x21]
100762834:     	subs	x8, x8, #0x1
100762838:     	str	x8, [x21]
10076283c:     	b.eq	0x100762920 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x924>
100762840:     	ldr	x8, [x27]
100762844:     	subs	x8, x8, #0x1
100762848:     	str	x8, [x27]
10076284c:     	b.eq	0x100762940 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x944>
100762850:     	ldr	x8, [x19]
100762854:     	subs	x8, x8, #0x1
100762858:     	str	x8, [x19]
10076285c:     	b.eq	0x100762960 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x964>
100762860:     	ldur	x8, [x29, #-0xb0]
100762864:     	ldp	x0, x20, [x22, #0x60]
100762868:     	ldr	x19, [x22, #0x70]
10076286c:     	ldur	q0, [x29, #-0xc0]
100762870:     	str	q0, [x22, #0x60]
100762874:     	str	x8, [x22, #0x70]
100762878:     	cbz	x0, 0x100762898 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x89c>
10076287c:     	ldr	x8, [x0]
100762880:     	subs	x8, x8, #0x1
100762884:     	str	x8, [x0]
100762888:     	b.ne	0x100762898 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x89c>
10076288c:     	ldr	x8, [x0, #0x8]
100762890:     	ldr	x8, [x8, #0x30]
100762894:     	blr	x8
100762898:     	cbz	x20, 0x1007628bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x8c0>
10076289c:     	ldr	x8, [x20]
1007628a0:     	subs	x8, x8, #0x1
1007628a4:     	str	x8, [x20]
1007628a8:     	b.ne	0x1007628bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x8c0>
1007628ac:     	ldr	x8, [x20, #0x8]
1007628b0:     	ldr	x8, [x8, #0x30]
1007628b4:     	mov	x0, x20
1007628b8:     	blr	x8
1007628bc:     	mov	x28, #0x0               ; =0
1007628c0:     	cbz	x19, 0x1007628e4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x8e8>
1007628c4:     	ldr	x8, [x19]
1007628c8:     	subs	x8, x8, #0x1
1007628cc:     	str	x8, [x19]
1007628d0:     	b.ne	0x1007628e4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x8e8>
1007628d4:     	ldr	x8, [x19, #0x8]
1007628d8:     	ldr	x8, [x8, #0x30]
1007628dc:     	mov	x0, x19
1007628e0:     	blr	x8
1007628e4:     	ldur	x8, [x29, #-0x60]
1007628e8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007628ec:     	ldr	x9, [x9, #0x10]
1007628f0:     	ldr	x9, [x9]
1007628f4:     	cmp	x9, x8
1007628f8:     	b.ne	0x1007631ac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x11b0>
1007628fc:     	mov	x0, x28
100762900:     	ldp	x29, x30, [sp, #0x1a0]
100762904:     	ldp	x20, x19, [sp, #0x190]
100762908:     	ldp	x22, x21, [sp, #0x180]
10076290c:     	ldp	x24, x23, [sp, #0x170]
100762910:     	ldp	x26, x25, [sp, #0x160]
100762914:     	ldp	x28, x27, [sp, #0x150]
100762918:     	add	sp, sp, #0x1b0
10076291c:     	ret
100762920:     	ldr	x8, [x21, #0x8]
100762924:     	ldr	x8, [x8, #0x30]
100762928:     	mov	x0, x21
10076292c:     	blr	x8
100762930:     	ldr	x8, [x27]
100762934:     	subs	x8, x8, #0x1
100762938:     	str	x8, [x27]
10076293c:     	b.ne	0x100762850 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x854>
100762940:     	ldr	x8, [x27, #0x8]
100762944:     	ldr	x8, [x8, #0x30]
100762948:     	mov	x0, x27
10076294c:     	blr	x8
100762950:     	ldr	x8, [x19]
100762954:     	subs	x8, x8, #0x1
100762958:     	str	x8, [x19]
10076295c:     	b.ne	0x100762860 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x864>
100762960:     	ldr	x8, [x19, #0x8]
100762964:     	ldr	x8, [x8, #0x30]
100762968:     	mov	x0, x19
10076296c:     	blr	x8
100762970:     	b	0x100762860 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x864>
100762974:     	ldr	x8, [x0, #0x8]
100762978:     	ldr	x8, [x8, #0x30]
10076297c:     	blr	x8
100762980:     	ldr	x8, [x24]
100762984:     	subs	x8, x8, #0x1
100762988:     	str	x8, [x24]
10076298c:     	b.ne	0x1007627e0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x7e4>
100762990:     	b	0x1007627d0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x7d4>
100762994:     	ldr	x8, [x0, #0x8]
100762998:     	ldr	x8, [x8, #0x30]
10076299c:     	blr	x8
1007629a0:     	cbnz	x20, 0x1007626c8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x6cc>
1007629a4:     	b	0x1007626d8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x6dc>
1007629a8:     	ldr	x8, [x20, #0x8]
1007629ac:     	ldr	x8, [x8, #0x30]
1007629b0:     	mov	x0, x20
1007629b4:     	blr	x8
1007629b8:     	ldr	q0, [sp, #0x60]
1007629bc:     	stur	q0, [x29, #-0xc0]
1007629c0:     	ldr	x20, [sp, #0x70]
1007629c4:     	stur	x20, [x29, #-0xb0]
1007629c8:     	cbnz	x20, 0x1007626ec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x6f0>
1007629cc:     	b	0x1007622dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x2e0>
1007629d0:     	mov	w8, #0x4b               ; =75
1007629d4:     	str	w8, [x24, #0x28]
1007629d8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007629dc:     	ldr	x2, [x8, #0xb10]
1007629e0:     	mov	x0, x22
1007629e4:     	mov	x1, x20
1007629e8:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1007629ec:     	cbz	x0, 0x100762a8c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xa90>
1007629f0:     	ldr	x8, [x0]
1007629f4:     	subs	x8, x8, #0x1
1007629f8:     	str	x8, [x0]
1007629fc:     	b.ne	0x100762640 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x644>
100762a00:     	ldr	x8, [x0, #0x8]
100762a04:     	ldr	x8, [x8, #0x30]
100762a08:     	blr	x8
100762a0c:     	b	0x100762640 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x644>
100762a10:     	ldr	x0, [x22, #0x140]
100762a14:     	str	x20, [x22, #0x140]
100762a18:     	cbz	x0, 0x100762a38 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xa3c>
100762a1c:     	ldr	x8, [x0]
100762a20:     	subs	x8, x8, #0x1
100762a24:     	str	x8, [x0]
100762a28:     	b.ne	0x100762a38 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xa3c>
100762a2c:     	ldr	x8, [x0, #0x8]
100762a30:     	ldr	x8, [x8, #0x30]
100762a34:     	blr	x8
100762a38:     	ldr	x0, [x22, #0x38]
100762a3c:     	bl	0x10075868c <_popFrameStack>
100762a40:     	ldr	x8, [x26]
100762a44:     	subs	x8, x8, #0x1
100762a48:     	str	x8, [x26]
100762a4c:     	ldr	x20, [sp, #0x38]
100762a50:     	b.eq	0x100762ab4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xab8>
100762a54:     	ldr	x0, [sp, #0x30]
100762a58:     	ldr	x8, [x0]
100762a5c:     	subs	x8, x8, #0x1
100762a60:     	str	x8, [x0]
100762a64:     	b.eq	0x100762ad8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xadc>
100762a68:     	ldr	x8, [x20]
100762a6c:     	subs	x8, x8, #0x1
100762a70:     	str	x8, [x20]
100762a74:     	b.eq	0x100762af4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xaf8>
100762a78:     	ldr	x8, [x28]
100762a7c:     	add	x8, x8, #0x1
100762a80:     	str	x8, [x28]
100762a84:     	cbnz	x23, 0x100762f64 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xf68>
100762a88:     	b	0x100762f84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xf88>
100762a8c:     	ldr	q0, [x22, #0x60]
100762a90:     	stur	q0, [x29, #-0xc0]
100762a94:     	ldr	x8, [x22, #0x70]
100762a98:     	stur	x8, [x29, #-0xb0]
100762a9c:     	stp	xzr, xzr, [x22, #0x68]
100762aa0:     	str	xzr, [x22, #0x60]
100762aa4:     	add	x0, sp, #0x80
100762aa8:     	bl	0x10075d32c <_RELEASE_ERROR_OCCURRED_STATE>
100762aac:     	mov	w28, #0x4b              ; =75
100762ab0:     	b	0x100762650 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x654>
100762ab4:     	ldr	x8, [x26, #0x8]
100762ab8:     	ldr	x8, [x8, #0x30]
100762abc:     	mov	x0, x26
100762ac0:     	blr	x8
100762ac4:     	ldr	x0, [sp, #0x30]
100762ac8:     	ldr	x8, [x0]
100762acc:     	subs	x8, x8, #0x1
100762ad0:     	str	x8, [x0]
100762ad4:     	b.ne	0x100762a68 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xa6c>
100762ad8:     	ldr	x8, [x0, #0x8]
100762adc:     	ldr	x8, [x8, #0x30]
100762ae0:     	blr	x8
100762ae4:     	ldr	x8, [x20]
100762ae8:     	subs	x8, x8, #0x1
100762aec:     	str	x8, [x20]
100762af0:     	b.ne	0x100762a78 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xa7c>
100762af4:     	ldr	x8, [x20, #0x8]
100762af8:     	ldr	x8, [x8, #0x30]
100762afc:     	mov	x0, x20
100762b00:     	blr	x8
100762b04:     	ldr	x8, [x28]
100762b08:     	add	x8, x8, #0x1
100762b0c:     	str	x8, [x28]
100762b10:     	cbnz	x23, 0x100762f64 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xf68>
100762b14:     	b	0x100762f84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xf88>
100762b18:     	csetm	w25, ne
100762b1c:     	mov	x0, x27
100762b20:     	ldr	x27, [sp, #0x28]
100762b24:     	ldr	x8, [x0]
100762b28:     	subs	x8, x8, #0x1
100762b2c:     	str	x8, [x0]
100762b30:     	b.ne	0x100762578 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x57c>
100762b34:     	b	0x10076256c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x570>
100762b38:     	ldr	x8, [x8, #0x68]
100762b3c:     	cbz	x8, 0x100762b58 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xb5c>
100762b40:     	ldr	x8, [x8]
100762b44:     	cbz	x8, 0x100762b58 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xb5c>
100762b48:     	mov	x0, x23
100762b4c:     	blr	x8
100762b50:     	cmp	x0, #0x0
100762b54:     	b.le	0x100762ba8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xbac>
100762b58:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100762b5c:     	ldr	x2, [x8, #0xa68]
100762b60:     	mov	x0, x22
100762b64:     	mov	x1, x23
100762b68:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
100762b6c:     	cbz	x0, 0x100762bac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xbb0>
100762b70:     	mov	x28, x0
100762b74:     	ldr	x1, [sp, #0x28]
100762b78:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
100762b7c:     	mov	x25, x0
100762b80:     	ldr	x8, [x28]
100762b84:     	subs	x8, x8, #0x1
100762b88:     	str	x8, [x28]
100762b8c:     	b.ne	0x100762ba0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xba4>
100762b90:     	ldr	x8, [x28, #0x8]
100762b94:     	ldr	x8, [x8, #0x30]
100762b98:     	mov	x0, x28
100762b9c:     	blr	x8
100762ba0:     	cbnz	x25, 0x100762be0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xbe4>
100762ba4:     	b	0x100762bac <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xbb0>
100762ba8:     	cbz	x0, 0x100762bd0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xbd4>
100762bac:     	ldr	q0, [x22, #0x60]
100762bb0:     	stur	q0, [x29, #-0xc0]
100762bb4:     	ldr	x8, [x22, #0x70]
100762bb8:     	stur	x8, [x29, #-0xb0]
100762bbc:     	stp	xzr, xzr, [x22, #0x68]
100762bc0:     	str	xzr, [x22, #0x60]
100762bc4:     	mov	w1, #0x4d               ; =77
100762bc8:     	ldr	x27, [sp, #0x28]
100762bcc:     	b	0x100762370 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x374>
100762bd0:     	ldr	x8, [x23]
100762bd4:     	add	x8, x8, #0x1
100762bd8:     	str	x8, [x23]
100762bdc:     	mov	x25, x23
100762be0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100762be4:     	add	x8, x8, #0xa28
100762be8:     	ldr	x9, [x8]
100762bec:     	mov	w10, #0x4d              ; =77
100762bf0:     	str	w10, [x24, #0x28]
100762bf4:     	stur	x25, [x29, #-0xa0]
100762bf8:     	ldr	q0, [x8, #0x260]
100762bfc:     	stur	q0, [x29, #-0x98]
100762c00:     	stur	x9, [x29, #-0x88]
100762c04:     	sub	x2, x29, #0xa0
100762c08:     	mov	x0, x22
100762c0c:     	mov	x1, x27
100762c10:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
100762c14:     	ldr	x8, [x25]
100762c18:     	subs	x8, x8, #0x1
100762c1c:     	str	x8, [x25]
100762c20:     	b.ne	0x100762c40 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xc44>
100762c24:     	ldr	x8, [x25, #0x8]
100762c28:     	ldr	x8, [x8, #0x30]
100762c2c:     	mov	x20, x0
100762c30:     	mov	x0, x25
100762c34:     	blr	x8
100762c38:     	mov	x0, x20
100762c3c:     	ldr	x20, [sp, #0x38]
100762c40:     	ldr	x27, [sp, #0x28]
100762c44:     	cbz	x0, 0x100762df8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xdfc>
100762c48:     	ldr	x8, [x0]
100762c4c:     	subs	x8, x8, #0x1
100762c50:     	str	x8, [x0]
100762c54:     	b.ne	0x100762c64 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xc68>
100762c58:     	ldr	x8, [x0, #0x8]
100762c5c:     	ldr	x8, [x8, #0x30]
100762c60:     	blr	x8
100762c64:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100762c68:     	ldr	x0, [x8, #0xc98]
100762c6c:     	bl	0x100759260 <_MAKE_ITERATOR_INFALLIBLE>
100762c70:     	str	x0, [sp, #0x20]
100762c74:     	mov	x0, x22
100762c78:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100762c7c:     	mov	x28, x0
100762c80:     	mov	x27, #0x0               ; =0
100762c84:     	b	0x100762c98 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xc9c>
100762c88:     	ldr	x1, [x22, #0x90]
100762c8c:     	mov	x27, x25
100762c90:     	ldr	x20, [sp, #0x38]
100762c94:     	cbnz	x1, 0x10076305c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x1060>
100762c98:     	ldr	x0, [sp, #0x20]
100762c9c:     	ldr	x8, [x0, #0x8]
100762ca0:     	ldr	x8, [x8, #0xe0]
100762ca4:     	blr	x8
100762ca8:     	cbz	x0, 0x100762e28 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xe2c>
100762cac:     	mov	x25, x0
100762cb0:     	cbz	x27, 0x100762d10 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xd14>
100762cb4:     	ldr	x8, [x27]
100762cb8:     	subs	x8, x8, #0x1
100762cbc:     	str	x8, [x27]
100762cc0:     	b.ne	0x100762cd4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xcd8>
100762cc4:     	ldr	x8, [x27, #0x8]
100762cc8:     	ldr	x8, [x8, #0x30]
100762ccc:     	mov	x0, x27
100762cd0:     	blr	x8
100762cd4:     	ldr	x8, [x25]
100762cd8:     	add	x8, x8, #0x1
100762cdc:     	str	x8, [x25]
100762ce0:     	ldr	x8, [x27]
100762ce4:     	subs	x8, x8, #0x1
100762ce8:     	str	x8, [x27]
100762cec:     	b.eq	0x100762dd0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xdd4>
100762cf0:     	mov	x0, x23
100762cf4:     	mov	x1, x25
100762cf8:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100762cfc:     	cmp	w0, #0x1
100762d00:     	b.eq	0x100762d30 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xd34>
100762d04:     	cmn	w0, #0x1
100762d08:     	b.ne	0x100762d80 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xd84>
100762d0c:     	b	0x100762e18 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xe1c>
100762d10:     	ldr	x8, [x25]
100762d14:     	add	x8, x8, #0x1
100762d18:     	str	x8, [x25]
100762d1c:     	mov	x0, x23
100762d20:     	mov	x1, x25
100762d24:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100762d28:     	cmp	w0, #0x1
100762d2c:     	b.ne	0x100762d04 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xd08>
100762d30:     	mov	x0, x22
100762d34:     	mov	x1, x23
100762d38:     	mov	x2, x25
100762d3c:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
100762d40:     	cbz	x0, 0x100762e18 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xe1c>
100762d44:     	mov	x27, x0
100762d48:     	mov	x0, x28
100762d4c:     	mov	x1, x25
100762d50:     	mov	x2, x27
100762d54:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100762d58:     	mov	x20, x0
100762d5c:     	ldr	x8, [x27]
100762d60:     	subs	x8, x8, #0x1
100762d64:     	str	x8, [x27]
100762d68:     	b.ne	0x100762d7c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xd80>
100762d6c:     	ldr	x8, [x27, #0x8]
100762d70:     	ldr	x8, [x8, #0x30]
100762d74:     	mov	x0, x27
100762d78:     	blr	x8
100762d7c:     	cbnz	w20, 0x100762e18 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xe1c>
100762d80:     	ldr	x20, [x22, #0x10]
100762d84:     	ldr	x8, [x20, #0x28]
100762d88:     	add	x8, x8, #0x160
100762d8c:     	ldar	w8, [x8]
100762d90:     	ldr	x27, [sp, #0x28]
100762d94:     	cbnz	w8, 0x100762da4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xda8>
100762d98:     	add	x8, x20, #0x78
100762d9c:     	ldar	w8, [x8]
100762da0:     	cbz	w8, 0x100762db4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xdb8>
100762da4:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100762da8:     	tbz	w0, #0x1f, 0x100762db4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xdb8>
100762dac:     	ldur	x8, [x22, #0x60]
100762db0:     	cbnz	x8, 0x100763070 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x1074>
100762db4:     	add	x8, x20, #0x68
100762db8:     	ldar	w8, [x8]
100762dbc:     	cbz	w8, 0x100762c88 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xc8c>
100762dc0:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100762dc4:     	mov	x0, x22
100762dc8:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100762dcc:     	b	0x100762c88 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xc8c>
100762dd0:     	ldr	x8, [x27, #0x8]
100762dd4:     	ldr	x8, [x8, #0x30]
100762dd8:     	mov	x0, x27
100762ddc:     	blr	x8
100762de0:     	mov	x0, x23
100762de4:     	mov	x1, x25
100762de8:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100762dec:     	cmp	w0, #0x1
100762df0:     	b.ne	0x100762d04 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xd08>
100762df4:     	b	0x100762d30 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xd34>
100762df8:     	ldr	q0, [x22, #0x60]
100762dfc:     	stur	q0, [x29, #-0xc0]
100762e00:     	ldr	x8, [x22, #0x70]
100762e04:     	stur	x8, [x29, #-0xb0]
100762e08:     	stp	xzr, xzr, [x22, #0x68]
100762e0c:     	str	xzr, [x22, #0x60]
100762e10:     	mov	w1, #0x4d               ; =77
100762e14:     	b	0x100762370 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x374>
100762e18:     	ldur	x8, [x22, #0x60]
100762e1c:     	stur	x8, [x29, #-0xc0]
100762e20:     	ldr	x27, [sp, #0x28]
100762e24:     	b	0x100763074 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x1078>
100762e28:     	mov	x0, x22
100762e2c:     	bl	0x10075c960 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100762e30:     	tbz	w0, #0x0, 0x100762e70 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xe74>
100762e34:     	ldr	x8, [x28]
100762e38:     	add	x8, x8, #0x1
100762e3c:     	str	x8, [x28]
100762e40:     	ldr	x0, [sp, #0x20]
100762e44:     	ldr	x8, [x0]
100762e48:     	subs	x8, x8, #0x1
100762e4c:     	str	x8, [x0]
100762e50:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
100762e54:     	b.eq	0x100762e84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xe88>
100762e58:     	ldr	x8, [x28]
100762e5c:     	subs	x8, x8, #0x1
100762e60:     	str	x8, [x28]
100762e64:     	b.eq	0x100762ea0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xea4>
100762e68:     	cbnz	x27, 0x100762eb4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xeb8>
100762e6c:     	b	0x100762ef4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xef8>
100762e70:     	ldur	x8, [x22, #0x60]
100762e74:     	stur	x8, [x29, #-0xc0]
100762e78:     	mov	x25, x27
100762e7c:     	ldr	x27, [sp, #0x28]
100762e80:     	b	0x100763074 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x1078>
100762e84:     	ldr	x8, [x0, #0x8]
100762e88:     	ldr	x8, [x8, #0x30]
100762e8c:     	blr	x8
100762e90:     	ldr	x8, [x28]
100762e94:     	subs	x8, x8, #0x1
100762e98:     	str	x8, [x28]
100762e9c:     	b.ne	0x100762e68 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xe6c>
100762ea0:     	ldr	x8, [x28, #0x8]
100762ea4:     	ldr	x8, [x8, #0x30]
100762ea8:     	mov	x0, x28
100762eac:     	blr	x8
100762eb0:     	cbz	x27, 0x100762ef4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xef8>
100762eb4:     	ldr	x8, [x27]
100762eb8:     	subs	x8, x8, #0x1
100762ebc:     	str	x8, [x27]
100762ec0:     	b.ne	0x100762ed8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xedc>
100762ec4:     	ldr	x8, [x27, #0x8]
100762ec8:     	ldr	x8, [x8, #0x30]
100762ecc:     	mov	x0, x27
100762ed0:     	blr	x8
100762ed4:     	ldr	x8, [x27]
100762ed8:     	subs	x8, x8, #0x1
100762edc:     	str	x8, [x27]
100762ee0:     	b.ne	0x100762ef4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xef8>
100762ee4:     	ldr	x8, [x27, #0x8]
100762ee8:     	ldr	x8, [x8, #0x30]
100762eec:     	mov	x0, x27
100762ef0:     	blr	x8
100762ef4:     	mov	w8, #0x4b               ; =75
100762ef8:     	str	w8, [x24, #0x28]
100762efc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100762f00:     	ldr	x2, [x8, #0xb10]
100762f04:     	mov	x0, x22
100762f08:     	mov	x1, x20
100762f0c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100762f10:     	cbz	x0, 0x100762fc8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xfcc>
100762f14:     	ldr	x8, [x0]
100762f18:     	subs	x8, x8, #0x1
100762f1c:     	str	x8, [x0]
100762f20:     	ldr	x27, [sp, #0x28]
100762f24:     	b.eq	0x100762fec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xff0>
100762f28:     	ldr	x8, [x26]
100762f2c:     	subs	x8, x8, #0x1
100762f30:     	str	x8, [x26]
100762f34:     	b.eq	0x100763008 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x100c>
100762f38:     	ldr	x0, [sp, #0x30]
100762f3c:     	ldr	x8, [x0]
100762f40:     	subs	x8, x8, #0x1
100762f44:     	str	x8, [x0]
100762f48:     	b.eq	0x10076302c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x1030>
100762f4c:     	ldr	x8, [x20]
100762f50:     	subs	x8, x8, #0x1
100762f54:     	str	x8, [x20]
100762f58:     	b.eq	0x100763048 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x104c>
100762f5c:     	ldr	x0, [x22, #0x38]
100762f60:     	bl	0x10075868c <_popFrameStack>
100762f64:     	ldr	x8, [x23]
100762f68:     	subs	x8, x8, #0x1
100762f6c:     	str	x8, [x23]
100762f70:     	b.ne	0x100762f84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xf88>
100762f74:     	ldr	x8, [x23, #0x8]
100762f78:     	ldr	x8, [x8, #0x30]
100762f7c:     	mov	x0, x23
100762f80:     	blr	x8
100762f84:     	ldr	x8, [x21]
100762f88:     	subs	x8, x8, #0x1
100762f8c:     	str	x8, [x21]
100762f90:     	b.ne	0x100762fa4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xfa8>
100762f94:     	ldr	x8, [x21, #0x8]
100762f98:     	ldr	x8, [x8, #0x30]
100762f9c:     	mov	x0, x21
100762fa0:     	blr	x8
100762fa4:     	ldr	x8, [x27]
100762fa8:     	subs	x8, x8, #0x1
100762fac:     	str	x8, [x27]
100762fb0:     	b.ne	0x1007628c4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x8c8>
100762fb4:     	ldr	x8, [x27, #0x8]
100762fb8:     	ldr	x8, [x8, #0x30]
100762fbc:     	mov	x0, x27
100762fc0:     	blr	x8
100762fc4:     	b	0x1007628c4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x8c8>
100762fc8:     	ldr	q0, [x22, #0x60]
100762fcc:     	stur	q0, [x29, #-0xc0]
100762fd0:     	ldr	x8, [x22, #0x70]
100762fd4:     	stur	x8, [x29, #-0xb0]
100762fd8:     	stp	xzr, xzr, [x22, #0x68]
100762fdc:     	stur	xzr, [x22, #0x60]
100762fe0:     	mov	w28, #0x4b              ; =75
100762fe4:     	ldr	x27, [sp, #0x28]
100762fe8:     	b	0x100762650 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x654>
100762fec:     	ldr	x8, [x0, #0x8]
100762ff0:     	ldr	x8, [x8, #0x30]
100762ff4:     	blr	x8
100762ff8:     	ldr	x8, [x26]
100762ffc:     	subs	x8, x8, #0x1
100763000:     	str	x8, [x26]
100763004:     	b.ne	0x100762f38 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xf3c>
100763008:     	ldr	x8, [x26, #0x8]
10076300c:     	ldr	x8, [x8, #0x30]
100763010:     	mov	x0, x26
100763014:     	blr	x8
100763018:     	ldr	x0, [sp, #0x30]
10076301c:     	ldr	x8, [x0]
100763020:     	subs	x8, x8, #0x1
100763024:     	str	x8, [x0]
100763028:     	b.ne	0x100762f4c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xf50>
10076302c:     	ldr	x8, [x0, #0x8]
100763030:     	ldr	x8, [x8, #0x30]
100763034:     	blr	x8
100763038:     	ldr	x8, [x20]
10076303c:     	subs	x8, x8, #0x1
100763040:     	str	x8, [x20]
100763044:     	b.ne	0x100762f5c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xf60>
100763048:     	ldr	x8, [x20, #0x8]
10076304c:     	ldr	x8, [x8, #0x30]
100763050:     	mov	x0, x20
100763054:     	blr	x8
100763058:     	b	0x100762f5c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xf60>
10076305c:     	str	xzr, [x22, #0x90]
100763060:     	mov	x0, x22
100763064:     	bl	0x10075d3c4 <_SET_CURRENT_EXCEPTION_TYPE0>
100763068:     	ldr	x8, [x22, #0x60]
10076306c:     	ldr	x27, [sp, #0x28]
100763070:     	stur	x8, [x29, #-0xc0]
100763074:     	ldr	x0, [sp, #0x20]
100763078:     	ldp	x8, x9, [x22, #0x68]
10076307c:     	stur	x9, [x29, #-0x90]
100763080:     	stp	xzr, xzr, [x22, #0x68]
100763084:     	stur	xzr, [x22, #0x60]
100763088:     	stp	x8, xzr, [x29, #-0xb8]
10076308c:     	ldur	q0, [x29, #-0xc0]
100763090:     	stur	q0, [x29, #-0xa0]
100763094:     	stp	xzr, xzr, [x29, #-0xc0]
100763098:     	ldr	x8, [x0]
10076309c:     	subs	x8, x8, #0x1
1007630a0:     	str	x8, [x0]
1007630a4:     	b.eq	0x100763118 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x111c>
1007630a8:     	ldr	x8, [x28]
1007630ac:     	subs	x8, x8, #0x1
1007630b0:     	str	x8, [x28]
1007630b4:     	b.eq	0x100763134 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x1138>
1007630b8:     	cbz	x25, 0x100763148 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x114c>
1007630bc:     	ldr	x8, [x25]
1007630c0:     	subs	x8, x8, #0x1
1007630c4:     	str	x8, [x25]
1007630c8:     	b.ne	0x1007630dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x10e0>
1007630cc:     	ldr	x8, [x25, #0x8]
1007630d0:     	ldr	x8, [x8, #0x30]
1007630d4:     	mov	x0, x25
1007630d8:     	blr	x8
1007630dc:     	ldur	q0, [x29, #-0xa0]
1007630e0:     	str	q0, [sp, #0xc0]
1007630e4:     	ldur	x8, [x29, #-0x90]
1007630e8:     	str	x8, [sp, #0xd0]
1007630ec:     	stp	xzr, xzr, [x29, #-0xb8]
1007630f0:     	stur	xzr, [x29, #-0xc0]
1007630f4:     	ldr	x8, [x25]
1007630f8:     	subs	x8, x8, #0x1
1007630fc:     	str	x8, [x25]
100763100:     	b.ne	0x100763158 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x115c>
100763104:     	ldr	x8, [x25, #0x8]
100763108:     	ldr	x8, [x8, #0x30]
10076310c:     	mov	x0, x25
100763110:     	blr	x8
100763114:     	b	0x100763158 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x115c>
100763118:     	ldr	x8, [x0, #0x8]
10076311c:     	ldr	x8, [x8, #0x30]
100763120:     	blr	x8
100763124:     	ldr	x8, [x28]
100763128:     	subs	x8, x8, #0x1
10076312c:     	str	x8, [x28]
100763130:     	b.ne	0x1007630b8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x10bc>
100763134:     	ldr	x8, [x28, #0x8]
100763138:     	ldr	x8, [x8, #0x30]
10076313c:     	mov	x0, x28
100763140:     	blr	x8
100763144:     	cbnz	x25, 0x1007630bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x10c0>
100763148:     	ldur	q0, [x29, #-0xa0]
10076314c:     	str	q0, [sp, #0xc0]
100763150:     	ldur	x8, [x29, #-0x90]
100763154:     	str	x8, [sp, #0xd0]
100763158:     	ldr	q0, [sp, #0xc0]
10076315c:     	stur	q0, [x29, #-0xc0]
100763160:     	ldr	x8, [sp, #0xd0]
100763164:     	stur	x8, [x29, #-0xb0]
100763168:     	mov	w1, #0x4e               ; =78
10076316c:     	b	0x100762370 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x374>
100763170:     	mov	w28, #0x4b              ; =75
100763174:     	ldur	x8, [x29, #-0xb0]
100763178:     	cbnz	x8, 0x1007625c8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x5cc>
10076317c:     	b	0x1007625dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x5e0>
100763180:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100763184:     	ldr	x2, [x8, #0xa10]
100763188:     	sub	x1, x29, #0xc0
10076318c:     	mov	x0, x22
100763190:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100763194:     	b	0x100762bc4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0xbc8>
100763198:     	mov	w28, #0x4b              ; =75
10076319c:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
1007631a0:     	ldur	x8, [x29, #-0xb0]
1007631a4:     	cbnz	x8, 0x1007625c8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x5cc>
1007631a8:     	b	0x1007625dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__4_status+0x5e0>
1007631ac:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001007631b0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard>:
1007631b0:     	sub	sp, sp, #0x1e0
1007631b4:     	stp	x28, x27, [sp, #0x180]
1007631b8:     	stp	x26, x25, [sp, #0x190]
1007631bc:     	stp	x24, x23, [sp, #0x1a0]
1007631c0:     	stp	x22, x21, [sp, #0x1b0]
1007631c4:     	stp	x20, x19, [sp, #0x1c0]
1007631c8:     	stp	x29, x30, [sp, #0x1d0]
1007631cc:     	add	x29, sp, #0x1d0
1007631d0:     	mov	x21, x0
1007631d4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007631d8:     	ldr	x8, [x8, #0x10]
1007631dc:     	ldr	x8, [x8]
1007631e0:     	stur	x8, [x29, #-0x60]
1007631e4:     	ldp	x20, x19, [x2]
1007631e8:     	stp	xzr, xzr, [x29, #-0xa0]
1007631ec:     	stur	xzr, [x29, #-0x90]
1007631f0:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
1007631f4:     	ldr	x22, [x25, #0x9c8]
1007631f8:     	cbz	x22, 0x100763238 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x88>
1007631fc:     	ldr	x8, [x22]
100763200:     	cmp	x8, #0x2
100763204:     	b.lt	0x100763214 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x64>
100763208:     	sub	x8, x8, #0x1
10076320c:     	str	x8, [x22]
100763210:     	b	0x100763238 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x88>
100763214:     	ldr	x9, [x22, #0x10]
100763218:     	cbz	x9, 0x100763260 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xb0>
10076321c:     	subs	x8, x8, #0x1
100763220:     	str	x8, [x22]
100763224:     	b.ne	0x100763238 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x88>
100763228:     	ldr	x8, [x22, #0x8]
10076322c:     	ldr	x8, [x8, #0x30]
100763230:     	mov	x0, x22
100763234:     	blr	x8
100763238:     	adrp	x23, 0x102600000 <__MergedGlobals.136+0xa38>
10076323c:     	add	x23, x23, #0x940
100763240:     	ldr	x1, [x23]
100763244:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100763248:     	ldr	x2, [x8, #0xa20]
10076324c:     	mov	x0, x21
100763250:     	mov	w3, #0x20               ; =32
100763254:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100763258:     	mov	x22, x0
10076325c:     	str	x0, [x23, #0x88]
100763260:     	ldr	x9, [x21, #0x38]
100763264:     	add	x10, x22, #0x58
100763268:     	ldr	x8, [x9, #0x8]
10076326c:     	str	x8, [x22, #0x88]
100763270:     	str	x10, [x9, #0x8]
100763274:     	cbz	x8, 0x1007632c0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x110>
100763278:     	ldrb	w9, [x8, #0x45]
10076327c:     	cmp	w9, #0x1
100763280:     	b.eq	0x1007632a0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xf0>
100763284:     	ldr	x9, [x8, #0x38]
100763288:     	ldr	x10, [x8, #0x20]
10076328c:     	ldrsw	x11, [x10, #0xa8]
100763290:     	add	x10, x10, x11, lsl #1
100763294:     	add	x10, x10, #0xb8
100763298:     	cmp	x9, x10
10076329c:     	b.lo	0x1007632c0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x110>
1007632a0:     	ldr	x9, [x22, #0x80]
1007632a4:     	cbz	x9, 0x1007632c0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x110>
1007632a8:     	ldr	x8, [x8, #0x28]
1007632ac:     	str	x8, [x9, #0x10]
1007632b0:     	cbz	x8, 0x1007632c0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x110>
1007632b4:     	ldr	x9, [x8]
1007632b8:     	add	x9, x9, #0x1
1007632bc:     	str	x9, [x8]
1007632c0:     	str	wzr, [x22, #0x40]
1007632c4:     	ldr	x8, [x22]
1007632c8:     	add	x8, x8, #0x1
1007632cc:     	str	x8, [x22]
1007632d0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007632d4:     	ldr	x2, [x8, #0x9f8]
1007632d8:     	mov	x0, x21
1007632dc:     	mov	x1, x20
1007632e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007632e4:     	cbz	x0, 0x100763798 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x5e8>
1007632e8:     	mov	x24, x0
1007632ec:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007632f0:     	add	x26, x26, #0xf78
1007632f4:     	ldr	x2, [x26, #0xb0]
1007632f8:     	mov	x0, x21
1007632fc:     	mov	x1, x24
100763300:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100763304:     	cbz	x0, 0x1007637f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x644>
100763308:     	mov	x25, x0
10076330c:     	mov	w8, #0x51               ; =81
100763310:     	str	w8, [x22, #0x28]
100763314:     	mov	x0, x21
100763318:     	mov	x1, x25
10076331c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100763320:     	mov	x23, x0
100763324:     	ldr	x8, [x25]
100763328:     	subs	x8, x8, #0x1
10076332c:     	str	x8, [x25]
100763330:     	b.eq	0x100763808 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x658>
100763334:     	cbz	x23, 0x10076381c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x66c>
100763338:     	ldr	x2, [x26, #0xb8]
10076333c:     	mov	x0, x21
100763340:     	mov	x1, x24
100763344:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100763348:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
10076334c:     	cbz	x0, 0x1007637f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x648>
100763350:     	str	x0, [sp, #0x48]
100763354:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100763358:     	ldr	x2, [x8, #0xa00]
10076335c:     	mov	x0, x21
100763360:     	mov	x1, x20
100763364:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100763368:     	mov	x27, x0
10076336c:     	cbz	x0, 0x100763850 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x6a0>
100763370:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100763374:     	ldr	x2, [x8, #0xa60]
100763378:     	mov	x0, x21
10076337c:     	mov	x1, x27
100763380:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100763384:     	mov	x26, x0
100763388:     	ldr	x8, [x27]
10076338c:     	subs	x8, x8, #0x1
100763390:     	str	x8, [x27]
100763394:     	b.ne	0x1007633a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x1f8>
100763398:     	ldr	x8, [x27, #0x8]
10076339c:     	ldr	x8, [x8, #0x30]
1007633a0:     	mov	x0, x27
1007633a4:     	blr	x8
1007633a8:     	cbz	x26, 0x100763858 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x6a8>
1007633ac:     	mov	w8, #0x52               ; =82
1007633b0:     	str	w8, [x22, #0x28]
1007633b4:     	mov	x0, x21
1007633b8:     	mov	x1, x26
1007633bc:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007633c0:     	mov	x27, x0
1007633c4:     	ldr	x8, [x26]
1007633c8:     	subs	x8, x8, #0x1
1007633cc:     	str	x8, [x26]
1007633d0:     	b.ne	0x1007633e4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x234>
1007633d4:     	ldr	x8, [x26, #0x8]
1007633d8:     	ldr	x8, [x8, #0x30]
1007633dc:     	mov	x0, x26
1007633e0:     	blr	x8
1007633e4:     	cbz	x27, 0x100763850 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x6a0>
1007633e8:     	mov	x0, x21
1007633ec:     	mov	x1, x27
1007633f0:     	bl	0x102412794 <_MAKE_LIST>
1007633f4:     	mov	x26, x0
1007633f8:     	ldr	x8, [x27]
1007633fc:     	subs	x8, x8, #0x1
100763400:     	str	x8, [x27]
100763404:     	b.ne	0x100763418 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x268>
100763408:     	ldr	x8, [x27, #0x8]
10076340c:     	ldr	x8, [x8, #0x30]
100763410:     	mov	x0, x27
100763414:     	blr	x8
100763418:     	cbz	x26, 0x100763858 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x6a8>
10076341c:     	mov	x0, x26
100763420:     	bl	0x100759260 <_MAKE_ITERATOR_INFALLIBLE>
100763424:     	ldr	x8, [x26]
100763428:     	subs	x8, x8, #0x1
10076342c:     	str	x8, [x26]
100763430:     	b.ne	0x10076344c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x29c>
100763434:     	ldr	x8, [x26, #0x8]
100763438:     	ldr	x8, [x8, #0x30]
10076343c:     	mov	x27, x0
100763440:     	mov	x0, x26
100763444:     	blr	x8
100763448:     	mov	x0, x27
10076344c:     	str	xzr, [sp, #0x40]
100763450:     	mov	x26, #0x0               ; =0
100763454:     	mov	x27, #0x0               ; =0
100763458:     	str	x0, [sp, #0x28]
10076345c:     	ldr	x8, [x0, #0x8]
100763460:     	ldr	x8, [x8, #0xe0]
100763464:     	blr	x8
100763468:     	cbz	x0, 0x100763a14 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x864>
10076346c:     	ldr	x9, [sp, #0x40]
100763470:     	cbz	x9, 0x10076349c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x2ec>
100763474:     	ldr	x8, [x9]
100763478:     	subs	x8, x8, #0x1
10076347c:     	str	x8, [x9]
100763480:     	b.ne	0x10076349c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x2ec>
100763484:     	ldr	x8, [x9, #0x8]
100763488:     	ldr	x8, [x8, #0x30]
10076348c:     	mov	x25, x0
100763490:     	mov	x0, x9
100763494:     	blr	x8
100763498:     	mov	x0, x25
10076349c:     	str	x0, [sp, #0x30]
1007634a0:     	bl	0x10249a858 <_MAKE_UNPACK_ITERATOR>
1007634a4:     	cbz	x0, 0x100764190 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xfe0>
1007634a8:     	mov	x28, x0
1007634ac:     	ldr	x8, [x0, #0x8]
1007634b0:     	ldr	x8, [x8, #0xe0]
1007634b4:     	blr	x8
1007634b8:     	mov	x25, x0
1007634bc:     	cbz	x0, 0x10076429c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x10ec>
1007634c0:     	ldr	x8, [x28, #0x8]
1007634c4:     	ldr	x8, [x8, #0xe0]
1007634c8:     	mov	x0, x28
1007634cc:     	blr	x8
1007634d0:     	str	x0, [sp, #0x38]
1007634d4:     	cbz	x0, 0x1007642b4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x1104>
1007634d8:     	sub	x1, x29, #0xa0
1007634dc:     	mov	x0, x21
1007634e0:     	mov	x2, x28
1007634e4:     	mov	w3, #0x2                ; =2
1007634e8:     	bl	0x1007593c0 <_UNPACK_ITERATOR_CHECK>
1007634ec:     	tbz	w0, #0x0, 0x1007642d0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x1120>
1007634f0:     	ldr	x8, [x28]
1007634f4:     	subs	x8, x8, #0x1
1007634f8:     	str	x8, [x28]
1007634fc:     	b.ne	0x100763510 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x360>
100763500:     	ldr	x8, [x28, #0x8]
100763504:     	ldr	x8, [x8, #0x30]
100763508:     	mov	x0, x28
10076350c:     	blr	x8
100763510:     	ldr	x8, [x25]
100763514:     	add	x8, x8, #0x1
100763518:     	str	x8, [x25]
10076351c:     	cbz	x27, 0x100763540 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x390>
100763520:     	ldr	x8, [x27]
100763524:     	subs	x8, x8, #0x1
100763528:     	str	x8, [x27]
10076352c:     	b.ne	0x100763540 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x390>
100763530:     	ldr	x8, [x27, #0x8]
100763534:     	ldr	x8, [x8, #0x30]
100763538:     	mov	x0, x27
10076353c:     	blr	x8
100763540:     	ldr	x8, [x25]
100763544:     	subs	x8, x8, #0x1
100763548:     	str	x8, [x25]
10076354c:     	ldr	x28, [sp, #0x38]
100763550:     	b.ne	0x100763564 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x3b4>
100763554:     	ldr	x8, [x25, #0x8]
100763558:     	ldr	x8, [x8, #0x30]
10076355c:     	mov	x0, x25
100763560:     	blr	x8
100763564:     	ldr	x8, [x28]
100763568:     	add	x8, x8, #0x1
10076356c:     	str	x8, [x28]
100763570:     	cbz	x26, 0x100763594 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x3e4>
100763574:     	ldr	x8, [x26]
100763578:     	subs	x8, x8, #0x1
10076357c:     	str	x8, [x26]
100763580:     	b.ne	0x100763594 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x3e4>
100763584:     	ldr	x8, [x26, #0x8]
100763588:     	ldr	x8, [x8, #0x30]
10076358c:     	mov	x0, x26
100763590:     	blr	x8
100763594:     	ldr	x8, [x28]
100763598:     	subs	x8, x8, #0x1
10076359c:     	str	x8, [x28]
1007635a0:     	b.ne	0x1007635b4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x404>
1007635a4:     	ldr	x8, [x28, #0x8]
1007635a8:     	ldr	x8, [x8, #0x30]
1007635ac:     	mov	x0, x28
1007635b0:     	blr	x8
1007635b4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007635b8:     	ldr	x2, [x8, #0xa68]
1007635bc:     	mov	x0, x21
1007635c0:     	mov	x1, x28
1007635c4:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
1007635c8:     	cbz	x0, 0x100764170 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xfc0>
1007635cc:     	mov	x26, x0
1007635d0:     	mov	x1, x19
1007635d4:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
1007635d8:     	ldr	x8, [x26]
1007635dc:     	subs	x8, x8, #0x1
1007635e0:     	str	x8, [x26]
1007635e4:     	b.ne	0x100763608 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x458>
1007635e8:     	ldr	x8, [x26, #0x8]
1007635ec:     	ldr	x8, [x8, #0x30]
1007635f0:     	mov	x27, x25
1007635f4:     	mov	x25, x0
1007635f8:     	mov	x0, x26
1007635fc:     	blr	x8
100763600:     	mov	x0, x25
100763604:     	mov	x25, x27
100763608:     	cmp	w0, #0x1
10076360c:     	b.eq	0x10076361c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x46c>
100763610:     	cmn	w0, #0x1
100763614:     	b.ne	0x1007636fc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x54c>
100763618:     	b	0x100764170 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xfc0>
10076361c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100763620:     	ldr	x2, [x8, #0xb00]
100763624:     	mov	x0, x21
100763628:     	mov	x1, x28
10076362c:     	bl	0x10075cbe4 <_LOOKUP_SUBSCRIPT>
100763630:     	cbz	x0, 0x1007641d8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x1028>
100763634:     	mov	x26, x0
100763638:     	mov	w8, #0x54               ; =84
10076363c:     	str	w8, [x22, #0x28]
100763640:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100763644:     	ldr	x2, [x8, #0xca0]
100763648:     	mov	x0, x21
10076364c:     	mov	x1, x26
100763650:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100763654:     	ldr	x8, [x26]
100763658:     	subs	x8, x8, #0x1
10076365c:     	str	x8, [x26]
100763660:     	b.ne	0x100763684 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x4d4>
100763664:     	ldr	x8, [x26, #0x8]
100763668:     	ldr	x8, [x8, #0x30]
10076366c:     	mov	x27, x25
100763670:     	mov	x25, x0
100763674:     	mov	x0, x26
100763678:     	blr	x8
10076367c:     	mov	x0, x25
100763680:     	mov	x25, x27
100763684:     	ldr	x9, [sp, #0x30]
100763688:     	cbz	x0, 0x1007641f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x1048>
10076368c:     	ldr	x8, [x0]
100763690:     	subs	x8, x8, #0x1
100763694:     	str	x8, [x0]
100763698:     	b.ne	0x1007636a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x4f8>
10076369c:     	ldr	x8, [x0, #0x8]
1007636a0:     	ldr	x8, [x8, #0x30]
1007636a4:     	blr	x8
1007636a8:     	cbz	x20, 0x100764224 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x1074>
1007636ac:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007636b0:     	ldr	x2, [x8, #0xa00]
1007636b4:     	mov	x0, x21
1007636b8:     	mov	x1, x20
1007636bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007636c0:     	cbz	x0, 0x1007641bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x100c>
1007636c4:     	mov	x26, x0
1007636c8:     	mov	x1, x25
1007636cc:     	bl	0x102592c40 <dyld_stub_binder+0x102592c40>
1007636d0:     	mov	x27, x0
1007636d4:     	ldr	x8, [x26]
1007636d8:     	subs	x8, x8, #0x1
1007636dc:     	str	x8, [x26]
1007636e0:     	b.ne	0x1007636f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x544>
1007636e4:     	ldr	x8, [x26, #0x8]
1007636e8:     	ldr	x8, [x8, #0x30]
1007636ec:     	mov	x0, x26
1007636f0:     	blr	x8
1007636f4:     	cmn	w27, #0x1
1007636f8:     	b.eq	0x1007641bc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x100c>
1007636fc:     	str	x25, [sp, #0x20]
100763700:     	ldr	x25, [x21, #0x10]
100763704:     	ldr	x8, [x25, #0x28]
100763708:     	add	x8, x8, #0x160
10076370c:     	ldar	w8, [x8]
100763710:     	cbnz	w8, 0x100763720 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x570>
100763714:     	add	x8, x25, #0x78
100763718:     	ldar	w8, [x8]
10076371c:     	cbz	w8, 0x100763730 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x580>
100763720:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100763724:     	tbz	w0, #0x1f, 0x100763730 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x580>
100763728:     	ldur	x8, [x21, #0x60]
10076372c:     	cbnz	x8, 0x100763774 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x5c4>
100763730:     	add	x8, x25, #0x68
100763734:     	ldar	w8, [x8]
100763738:     	cbz	w8, 0x100763748 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x598>
10076373c:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100763740:     	mov	x0, x21
100763744:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100763748:     	ldr	x1, [x21, #0x90]
10076374c:     	ldp	x8, x28, [sp, #0x30]
100763750:     	str	x8, [sp, #0x40]
100763754:     	mov	x26, x28
100763758:     	ldp	x27, x0, [sp, #0x20]
10076375c:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
100763760:     	cbz	x1, 0x10076345c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x2ac>
100763764:     	str	xzr, [x21, #0x90]
100763768:     	mov	x0, x21
10076376c:     	bl	0x10075d3c4 <_SET_CURRENT_EXCEPTION_TYPE0>
100763770:     	ldr	x8, [x21, #0x60]
100763774:     	stur	x8, [x29, #-0xa0]
100763778:     	ldur	q0, [x21, #0x68]
10076377c:     	stur	q0, [x29, #-0x98]
100763780:     	stp	xzr, xzr, [x21, #0x60]
100763784:     	stur	xzr, [x21, #0x70]
100763788:     	mov	w1, #0x52               ; =82
10076378c:     	mov	x26, x28
100763790:     	ldr	x27, [sp, #0x20]
100763794:     	b	0x100764280 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x10d0>
100763798:     	mov	x27, #0x0               ; =0
10076379c:     	mov	x26, #0x0               ; =0
1007637a0:     	ldr	q0, [x21, #0x60]
1007637a4:     	stur	q0, [x29, #-0xa0]
1007637a8:     	ldr	x8, [x21, #0x70]
1007637ac:     	stur	x8, [x29, #-0x90]
1007637b0:     	stp	xzr, xzr, [x21, #0x68]
1007637b4:     	str	xzr, [x21, #0x60]
1007637b8:     	str	x8, [sp, #0x80]
1007637bc:     	ldur	q0, [x29, #-0xa0]
1007637c0:     	str	q0, [sp, #0x70]
1007637c4:     	mov	w28, #0x51              ; =81
1007637c8:     	ldr	q0, [sp, #0x70]
1007637cc:     	stur	q0, [x29, #-0xa0]
1007637d0:     	mov	x23, x8
1007637d4:     	stur	x8, [x29, #-0x90]
1007637d8:     	cbnz	x8, 0x100763cb4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xb04>
1007637dc:     	mov	x0, x22
1007637e0:     	mov	x1, x28
1007637e4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007637e8:     	ldur	x8, [x29, #-0x90]
1007637ec:     	cbnz	x8, 0x100763ce4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xb34>
1007637f0:     	b	0x100763d0c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xb5c>
1007637f4:     	mov	x23, #0x0               ; =0
1007637f8:     	mov	x8, x21
1007637fc:     	ldr	x9, [x8, #0x60]!
100763800:     	stur	x9, [x29, #-0xa0]
100763804:     	b	0x10076382c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x67c>
100763808:     	ldr	x8, [x25, #0x8]
10076380c:     	ldr	x8, [x8, #0x30]
100763810:     	mov	x0, x25
100763814:     	blr	x8
100763818:     	cbnz	x23, 0x100763338 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x188>
10076381c:     	mov	x8, x21
100763820:     	ldr	x9, [x8, #0x60]!
100763824:     	stur	x9, [x29, #-0xa0]
100763828:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
10076382c:     	mov	x27, #0x0               ; =0
100763830:     	mov	x26, #0x0               ; =0
100763834:     	mov	x0, #0x0                ; =0
100763838:     	ldp	x9, x10, [x21, #0x68]
10076383c:     	stp	x9, x10, [x29, #-0x98]
100763840:     	stp	xzr, xzr, [x8, #0x8]
100763844:     	str	xzr, [x8]
100763848:     	mov	w28, #0x51              ; =81
10076384c:     	b	0x100763c2c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xa7c>
100763850:     	mov	x26, #0x0               ; =0
100763854:     	b	0x10076385c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x6ac>
100763858:     	mov	x27, #0x0               ; =0
10076385c:     	ldr	q0, [x21, #0x60]
100763860:     	stur	q0, [x29, #-0xa0]
100763864:     	ldr	x8, [x21, #0x70]
100763868:     	stur	x8, [x29, #-0x90]
10076386c:     	stp	xzr, xzr, [x21, #0x68]
100763870:     	str	xzr, [x21, #0x60]
100763874:     	mov	w1, #0x52               ; =82
100763878:     	ldur	q0, [x29, #-0xa0]
10076387c:     	str	q0, [sp, #0xb0]
100763880:     	ldur	x8, [x29, #-0x90]
100763884:     	str	x8, [sp, #0xc0]
100763888:     	stp	xzr, xzr, [x29, #-0x98]
10076388c:     	stur	xzr, [x29, #-0xa0]
100763890:     	ldr	x28, [x21, #0x140]
100763894:     	cbz	x28, 0x1007638a4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x6f4>
100763898:     	ldr	x8, [x28]
10076389c:     	add	x8, x8, #0x1
1007638a0:     	str	x8, [x28]
1007638a4:     	ldr	x25, [sp, #0xc0]
1007638a8:     	mov	x0, x22
1007638ac:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007638b0:     	cbz	x25, 0x1007638c4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x714>
1007638b4:     	str	x25, [x0, #0x10]
1007638b8:     	ldr	x8, [x25]
1007638bc:     	add	x8, x8, #0x1
1007638c0:     	str	x8, [x25]
1007638c4:     	ldr	x8, [sp, #0xc0]
1007638c8:     	cbz	x8, 0x1007638f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x744>
1007638cc:     	ldr	x9, [x8]
1007638d0:     	subs	x9, x9, #0x1
1007638d4:     	str	x9, [x8]
1007638d8:     	b.ne	0x1007638f4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x744>
1007638dc:     	ldr	x9, [x8, #0x8]
1007638e0:     	ldr	x9, [x9, #0x30]
1007638e4:     	mov	x25, x0
1007638e8:     	mov	x0, x8
1007638ec:     	blr	x9
1007638f0:     	mov	x0, x25
1007638f4:     	str	x0, [sp, #0xc0]
1007638f8:     	add	x1, sp, #0xb0
1007638fc:     	mov	x0, x21
100763900:     	bl	0x10075d0c8 <_PUBLISH_CURRENT_EXCEPTION>
100763904:     	ldr	x8, [x21, #0x140]
100763908:     	ldr	x1, [x8, #0x8]
10076390c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100763910:     	ldr	x8, [x8, #0xc0]
100763914:     	ldr	x2, [x8]
100763918:     	mov	x0, x21
10076391c:     	bl	0x10075d208 <_EXCEPTION_MATCH_BOOL>
100763920:     	str	w0, [sp, #0x38]
100763924:     	str	x28, [sp, #0x40]
100763928:     	cbz	w0, 0x1007639c0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x810>
10076392c:     	ldr	x8, [x21, #0x140]
100763930:     	ldr	x9, [x8, #0x8]
100763934:     	ldr	x10, [x8, #0x28]
100763938:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076393c:     	ldr	x25, [x25, #0x388]
100763940:     	cmp	x10, #0x0
100763944:     	csel	x10, x25, x10, eq
100763948:     	mov	w11, #0x51              ; =81
10076394c:     	str	w11, [x22, #0x28]
100763950:     	stp	x9, x8, [x29, #-0x80]
100763954:     	stur	x10, [x29, #-0x70]
100763958:     	sub	x2, x29, #0x80
10076395c:     	mov	x0, x21
100763960:     	ldr	x1, [sp, #0x48]
100763964:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100763968:     	cbz	x0, 0x1007639e4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x834>
10076396c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100763970:     	ldr	x8, [x8, #0x3a0]
100763974:     	cmp	x0, x8
100763978:     	b.eq	0x100763a08 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x858>
10076397c:     	mov	w28, #0x0               ; =0
100763980:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100763984:     	ldr	x8, [x8, #0x380]
100763988:     	cmp	x0, x8
10076398c:     	b.eq	0x100763abc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x90c>
100763990:     	cmp	x0, x25
100763994:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
100763998:     	b.eq	0x100763b3c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x98c>
10076399c:     	ldr	x8, [x0, #0x8]
1007639a0:     	ldr	x9, [x8, #0x60]
1007639a4:     	cbz	x9, 0x100763aa0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x8f0>
1007639a8:     	ldr	x9, [x9, #0x48]
1007639ac:     	cbz	x9, 0x100763aa0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x8f0>
1007639b0:     	str	x0, [sp, #0x30]
1007639b4:     	blr	x9
1007639b8:     	sxtw	x0, w0
1007639bc:     	b	0x100763b1c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x96c>
1007639c0:     	sub	x1, x29, #0xa0
1007639c4:     	mov	x0, x21
1007639c8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007639cc:     	tbz	w0, #0x0, 0x100764288 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x10d8>
1007639d0:     	mov	w28, #0x0               ; =0
1007639d4:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
1007639d8:     	ldur	x8, [x29, #-0x90]
1007639dc:     	cbnz	x8, 0x100763ba0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x9f0>
1007639e0:     	b	0x100763bb4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xa04>
1007639e4:     	ldr	q0, [x21, #0x60]
1007639e8:     	stur	q0, [x29, #-0xa0]
1007639ec:     	ldr	x8, [x21, #0x70]
1007639f0:     	stur	x8, [x29, #-0x90]
1007639f4:     	stp	xzr, xzr, [x21, #0x68]
1007639f8:     	str	xzr, [x21, #0x60]
1007639fc:     	mov	w28, #0x51              ; =81
100763a00:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
100763a04:     	b	0x100763bb4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xa04>
100763a08:     	mov	w28, #0x1               ; =1
100763a0c:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
100763a10:     	b	0x100763b3c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x98c>
100763a14:     	mov	x0, x21
100763a18:     	bl	0x10075c960 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100763a1c:     	tbz	w0, #0x0, 0x100763ac4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x914>
100763a20:     	ldr	x0, [sp, #0x40]
100763a24:     	cbz	x0, 0x100763a44 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x894>
100763a28:     	ldr	x8, [x0]
100763a2c:     	subs	x8, x8, #0x1
100763a30:     	str	x8, [x0]
100763a34:     	b.ne	0x100763a44 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x894>
100763a38:     	ldr	x8, [x0, #0x8]
100763a3c:     	ldr	x8, [x8, #0x30]
100763a40:     	blr	x8
100763a44:     	ldr	x0, [sp, #0x28]
100763a48:     	ldr	x8, [x0]
100763a4c:     	subs	x8, x8, #0x1
100763a50:     	str	x8, [x0]
100763a54:     	b.ne	0x100763a64 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x8b4>
100763a58:     	ldr	x8, [x0, #0x8]
100763a5c:     	ldr	x8, [x8, #0x30]
100763a60:     	blr	x8
100763a64:     	mov	w8, #0x51               ; =81
100763a68:     	str	w8, [x22, #0x28]
100763a6c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100763a70:     	ldr	x2, [x8, #0xb10]
100763a74:     	mov	x0, x21
100763a78:     	ldr	x1, [sp, #0x48]
100763a7c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100763a80:     	cbnz	x0, 0x100763fec <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xe3c>
100763a84:     	ldr	q0, [x21, #0x60]
100763a88:     	stur	q0, [x29, #-0xa0]
100763a8c:     	ldr	x8, [x21, #0x70]
100763a90:     	stur	x8, [x29, #-0x90]
100763a94:     	stp	xzr, xzr, [x21, #0x68]
100763a98:     	stur	xzr, [x21, #0x60]
100763a9c:     	b	0x100764080 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xed0>
100763aa0:     	ldr	x9, [x8, #0x70]
100763aa4:     	cbz	x9, 0x100763b04 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x954>
100763aa8:     	ldr	x9, [x9]
100763aac:     	cbz	x9, 0x100763b04 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x954>
100763ab0:     	str	x0, [sp, #0x30]
100763ab4:     	blr	x9
100763ab8:     	b	0x100763b1c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x96c>
100763abc:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
100763ac0:     	b	0x100763b3c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x98c>
100763ac4:     	ldr	q0, [x21, #0x60]
100763ac8:     	stur	q0, [x29, #-0xa0]
100763acc:     	ldr	x8, [x21, #0x70]
100763ad0:     	stp	xzr, xzr, [x21, #0x68]
100763ad4:     	stur	xzr, [x21, #0x60]
100763ad8:     	str	x8, [sp, #0xe0]
100763adc:     	ldur	q0, [x29, #-0xa0]
100763ae0:     	str	q0, [sp, #0xd0]
100763ae4:     	stp	xzr, xzr, [x29, #-0x98]
100763ae8:     	stur	xzr, [x29, #-0xa0]
100763aec:     	mov	w1, #0x52               ; =82
100763af0:     	ldr	x8, [sp, #0x40]
100763af4:     	mov	x9, x8
100763af8:     	ldr	x0, [sp, #0x28]
100763afc:     	cbnz	x8, 0x100764394 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x11e4>
100763b00:     	b	0x1007643c0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x1210>
100763b04:     	ldr	x8, [x8, #0x68]
100763b08:     	cbz	x8, 0x100763b38 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x988>
100763b0c:     	ldr	x8, [x8]
100763b10:     	cbz	x8, 0x100763b38 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x988>
100763b14:     	str	x0, [sp, #0x30]
100763b18:     	blr	x8
100763b1c:     	cmp	x0, #0x0
100763b20:     	b.le	0x100763b2c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x97c>
100763b24:     	mov	w28, #0x1               ; =1
100763b28:     	b	0x100763b30 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x980>
100763b2c:     	csetm	w28, ne
100763b30:     	ldr	x0, [sp, #0x30]
100763b34:     	b	0x100763b3c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x98c>
100763b38:     	mov	w28, #0x1               ; =1
100763b3c:     	ldr	x8, [x0]
100763b40:     	subs	x8, x8, #0x1
100763b44:     	str	x8, [x0]
100763b48:     	b.ne	0x100763b58 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x9a8>
100763b4c:     	ldr	x8, [x0, #0x8]
100763b50:     	ldr	x8, [x8, #0x30]
100763b54:     	blr	x8
100763b58:     	cbz	w28, 0x100763b84 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x9d4>
100763b5c:     	cmn	w28, #0x1
100763b60:     	b.ne	0x100763fdc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xe2c>
100763b64:     	ldr	q0, [x21, #0x60]
100763b68:     	stur	q0, [x29, #-0xa0]
100763b6c:     	ldr	x8, [x21, #0x70]
100763b70:     	stur	x8, [x29, #-0x90]
100763b74:     	stp	xzr, xzr, [x21, #0x68]
100763b78:     	str	xzr, [x21, #0x60]
100763b7c:     	mov	w28, #0x51              ; =81
100763b80:     	b	0x100763bb4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xa04>
100763b84:     	sub	x1, x29, #0xa0
100763b88:     	mov	x0, x21
100763b8c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100763b90:     	tbz	w0, #0x0, 0x10076440c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x125c>
100763b94:     	mov	w28, #0x0               ; =0
100763b98:     	ldur	x8, [x29, #-0x90]
100763b9c:     	cbz	x8, 0x100763bb4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xa04>
100763ba0:     	ldr	x9, [x8, #0x18]
100763ba4:     	cmp	x9, x22
100763ba8:     	b.ne	0x100763bb4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xa04>
100763bac:     	ldr	w8, [x8, #0x24]
100763bb0:     	str	w8, [x22, #0x28]
100763bb4:     	ldur	q0, [x29, #-0xa0]
100763bb8:     	stur	q0, [x29, #-0x80]
100763bbc:     	ldur	x8, [x29, #-0x90]
100763bc0:     	stur	x8, [x29, #-0x70]
100763bc4:     	stp	xzr, xzr, [x29, #-0x98]
100763bc8:     	stur	xzr, [x29, #-0xa0]
100763bcc:     	ldr	x0, [x21, #0x140]
100763bd0:     	ldr	x8, [sp, #0x40]
100763bd4:     	str	x8, [x21, #0x140]
100763bd8:     	cbz	x0, 0x100763bf8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xa48>
100763bdc:     	ldr	x8, [x0]
100763be0:     	subs	x8, x8, #0x1
100763be4:     	str	x8, [x0]
100763be8:     	b.ne	0x100763bf8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xa48>
100763bec:     	ldr	x8, [x0, #0x8]
100763bf0:     	ldr	x8, [x8, #0x30]
100763bf4:     	blr	x8
100763bf8:     	ldur	q0, [x29, #-0x80]
100763bfc:     	str	q0, [sp, #0x90]
100763c00:     	ldur	x8, [x29, #-0x70]
100763c04:     	str	x8, [sp, #0xa0]
100763c08:     	stp	xzr, xzr, [x29, #-0x98]
100763c0c:     	stur	xzr, [x29, #-0xa0]
100763c10:     	ldr	w8, [sp, #0x38]
100763c14:     	cbz	w8, 0x100763f9c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xdec>
100763c18:     	ldur	q0, [x29, #-0x80]
100763c1c:     	stur	q0, [x29, #-0xa0]
100763c20:     	ldur	x8, [x29, #-0x70]
100763c24:     	stur	x8, [x29, #-0x90]
100763c28:     	ldr	x0, [sp, #0x48]
100763c2c:     	ldur	q0, [x29, #-0xa0]
100763c30:     	str	q0, [sp, #0x70]
100763c34:     	ldur	x8, [x29, #-0x90]
100763c38:     	str	x8, [sp, #0x80]
100763c3c:     	stp	xzr, xzr, [x29, #-0x98]
100763c40:     	stur	xzr, [x29, #-0xa0]
100763c44:     	ldr	x8, [x24]
100763c48:     	subs	x8, x8, #0x1
100763c4c:     	str	x8, [x24]
100763c50:     	b.ne	0x100763c78 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xac8>
100763c54:     	ldr	x8, [x24, #0x8]
100763c58:     	ldr	x8, [x8, #0x30]
100763c5c:     	mov	x9, x24
100763c60:     	mov	x24, x23
100763c64:     	mov	x23, x0
100763c68:     	mov	x0, x9
100763c6c:     	blr	x8
100763c70:     	mov	x0, x23
100763c74:     	mov	x23, x24
100763c78:     	cbz	x23, 0x100763c8c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xadc>
100763c7c:     	ldr	x8, [x23]
100763c80:     	subs	x8, x8, #0x1
100763c84:     	str	x8, [x23]
100763c88:     	b.eq	0x100763f54 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xda4>
100763c8c:     	cbz	x0, 0x100763ca0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xaf0>
100763c90:     	ldr	x8, [x0]
100763c94:     	subs	x8, x8, #0x1
100763c98:     	str	x8, [x0]
100763c9c:     	b.eq	0x100763f78 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xdc8>
100763ca0:     	ldr	q0, [sp, #0x70]
100763ca4:     	stur	q0, [x29, #-0xa0]
100763ca8:     	ldr	x23, [sp, #0x80]
100763cac:     	stur	x23, [x29, #-0x90]
100763cb0:     	cbz	x23, 0x1007637dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x62c>
100763cb4:     	ldr	x8, [x23, #0x18]
100763cb8:     	cmp	x8, x22
100763cbc:     	b.eq	0x100763d10 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xb60>
100763cc0:     	mov	x0, x22
100763cc4:     	mov	x1, x28
100763cc8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100763ccc:     	str	x23, [x0, #0x10]
100763cd0:     	ldr	x8, [x23]
100763cd4:     	add	x8, x8, #0x1
100763cd8:     	str	x8, [x23]
100763cdc:     	ldur	x8, [x29, #-0x90]
100763ce0:     	cbz	x8, 0x100763d0c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xb5c>
100763ce4:     	ldr	x9, [x8]
100763ce8:     	subs	x9, x9, #0x1
100763cec:     	str	x9, [x8]
100763cf0:     	b.ne	0x100763d0c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xb5c>
100763cf4:     	ldr	x9, [x8, #0x8]
100763cf8:     	ldr	x9, [x9, #0x30]
100763cfc:     	mov	x23, x0
100763d00:     	mov	x0, x8
100763d04:     	blr	x9
100763d08:     	mov	x0, x23
100763d0c:     	stur	x0, [x29, #-0x90]
100763d10:     	stp	x27, x26, [sp, #0x10]
100763d14:     	stp	x20, x19, [sp]
100763d18:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100763d1c:     	add	x1, x1, #0xc2b
100763d20:     	mov	x0, x22
100763d24:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100763d28:     	ldr	x0, [x25, #0x9c8]
100763d2c:     	cmp	x22, x0
100763d30:     	b.ne	0x100763d54 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xba4>
100763d34:     	ldr	x8, [x0]
100763d38:     	subs	x8, x8, #0x1
100763d3c:     	str	x8, [x0]
100763d40:     	b.ne	0x100763d50 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xba0>
100763d44:     	ldr	x8, [x0, #0x8]
100763d48:     	ldr	x8, [x8, #0x30]
100763d4c:     	blr	x8
100763d50:     	str	xzr, [x25, #0x9c8]
100763d54:     	ldr	x8, [x21, #0x38]
100763d58:     	ldr	x9, [x8, #0x8]
100763d5c:     	ldp	x22, x9, [x9, #0x28]
100763d60:     	str	x9, [x8, #0x8]
100763d64:     	mov	w8, #-0x1               ; =-1
100763d68:     	str	w8, [x22, #0x40]
100763d6c:     	ldr	x0, [x22, #0x10]
100763d70:     	cbz	x0, 0x100763d88 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xbd8>
100763d74:     	str	xzr, [x22, #0x10]
100763d78:     	ldr	x8, [x0]
100763d7c:     	subs	x8, x8, #0x1
100763d80:     	str	x8, [x0]
100763d84:     	b.eq	0x100763f34 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xd84>
100763d88:     	ldr	x8, [x22]
100763d8c:     	subs	x8, x8, #0x1
100763d90:     	str	x8, [x22]
100763d94:     	b.ne	0x100763da8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xbf8>
100763d98:     	ldr	x8, [x22, #0x8]
100763d9c:     	ldr	x8, [x8, #0x30]
100763da0:     	mov	x0, x22
100763da4:     	blr	x8
100763da8:     	str	xzr, [x22, #0x88]
100763dac:     	ldur	q0, [x29, #-0xa0]
100763db0:     	str	q0, [sp, #0x50]
100763db4:     	ldur	x8, [x29, #-0x90]
100763db8:     	str	x8, [sp, #0x60]
100763dbc:     	stp	xzr, xzr, [x29, #-0xa0]
100763dc0:     	stur	xzr, [x29, #-0x90]
100763dc4:     	cbz	x27, 0x100763de8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xc38>
100763dc8:     	ldr	x8, [x27]
100763dcc:     	subs	x8, x8, #0x1
100763dd0:     	str	x8, [x27]
100763dd4:     	b.ne	0x100763de8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xc38>
100763dd8:     	ldr	x8, [x27, #0x8]
100763ddc:     	ldr	x8, [x8, #0x30]
100763de0:     	mov	x0, x27
100763de4:     	blr	x8
100763de8:     	cbz	x26, 0x100763e0c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xc5c>
100763dec:     	ldr	x8, [x26]
100763df0:     	subs	x8, x8, #0x1
100763df4:     	str	x8, [x26]
100763df8:     	b.ne	0x100763e0c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xc5c>
100763dfc:     	ldr	x8, [x26, #0x8]
100763e00:     	ldr	x8, [x8, #0x30]
100763e04:     	mov	x0, x26
100763e08:     	blr	x8
100763e0c:     	ldr	q0, [sp, #0x50]
100763e10:     	stur	q0, [x29, #-0xa0]
100763e14:     	ldr	x8, [sp, #0x60]
100763e18:     	stur	x8, [x29, #-0x90]
100763e1c:     	ldr	x8, [x20]
100763e20:     	subs	x8, x8, #0x1
100763e24:     	str	x8, [x20]
100763e28:     	b.eq	0x100763f00 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xd50>
100763e2c:     	ldr	x8, [x19]
100763e30:     	subs	x8, x8, #0x1
100763e34:     	str	x8, [x19]
100763e38:     	b.eq	0x100763f20 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xd70>
100763e3c:     	ldur	x8, [x29, #-0x90]
100763e40:     	ldp	x0, x20, [x21, #0x60]
100763e44:     	ldr	x19, [x21, #0x70]
100763e48:     	ldur	q0, [x29, #-0xa0]
100763e4c:     	str	q0, [x21, #0x60]
100763e50:     	str	x8, [x21, #0x70]
100763e54:     	cbz	x0, 0x100763e74 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xcc4>
100763e58:     	ldr	x8, [x0]
100763e5c:     	subs	x8, x8, #0x1
100763e60:     	str	x8, [x0]
100763e64:     	b.ne	0x100763e74 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xcc4>
100763e68:     	ldr	x8, [x0, #0x8]
100763e6c:     	ldr	x8, [x8, #0x30]
100763e70:     	blr	x8
100763e74:     	cbz	x20, 0x100763e98 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xce8>
100763e78:     	ldr	x8, [x20]
100763e7c:     	subs	x8, x8, #0x1
100763e80:     	str	x8, [x20]
100763e84:     	b.ne	0x100763e98 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xce8>
100763e88:     	ldr	x8, [x20, #0x8]
100763e8c:     	ldr	x8, [x8, #0x30]
100763e90:     	mov	x0, x20
100763e94:     	blr	x8
100763e98:     	mov	x0, #0x0                ; =0
100763e9c:     	cbz	x19, 0x100763ec8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xd18>
100763ea0:     	ldr	x8, [x19]
100763ea4:     	subs	x8, x8, #0x1
100763ea8:     	str	x8, [x19]
100763eac:     	b.ne	0x100763ec8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xd18>
100763eb0:     	ldr	x8, [x19, #0x8]
100763eb4:     	ldr	x8, [x8, #0x30]
100763eb8:     	mov	x20, x0
100763ebc:     	mov	x0, x19
100763ec0:     	blr	x8
100763ec4:     	mov	x0, x20
100763ec8:     	ldur	x8, [x29, #-0x60]
100763ecc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100763ed0:     	ldr	x9, [x9, #0x10]
100763ed4:     	ldr	x9, [x9]
100763ed8:     	cmp	x9, x8
100763edc:     	b.ne	0x10076441c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x126c>
100763ee0:     	ldp	x29, x30, [sp, #0x1d0]
100763ee4:     	ldp	x20, x19, [sp, #0x1c0]
100763ee8:     	ldp	x22, x21, [sp, #0x1b0]
100763eec:     	ldp	x24, x23, [sp, #0x1a0]
100763ef0:     	ldp	x26, x25, [sp, #0x190]
100763ef4:     	ldp	x28, x27, [sp, #0x180]
100763ef8:     	add	sp, sp, #0x1e0
100763efc:     	ret
100763f00:     	ldr	x8, [x20, #0x8]
100763f04:     	ldr	x8, [x8, #0x30]
100763f08:     	mov	x0, x20
100763f0c:     	blr	x8
100763f10:     	ldr	x8, [x19]
100763f14:     	subs	x8, x8, #0x1
100763f18:     	str	x8, [x19]
100763f1c:     	b.ne	0x100763e3c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xc8c>
100763f20:     	ldr	x8, [x19, #0x8]
100763f24:     	ldr	x8, [x8, #0x30]
100763f28:     	mov	x0, x19
100763f2c:     	blr	x8
100763f30:     	b	0x100763e3c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xc8c>
100763f34:     	ldr	x8, [x0, #0x8]
100763f38:     	ldr	x8, [x8, #0x30]
100763f3c:     	blr	x8
100763f40:     	ldr	x8, [x22]
100763f44:     	subs	x8, x8, #0x1
100763f48:     	str	x8, [x22]
100763f4c:     	b.ne	0x100763da8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xbf8>
100763f50:     	b	0x100763d98 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xbe8>
100763f54:     	ldr	x8, [x23, #0x8]
100763f58:     	ldr	x8, [x8, #0x30]
100763f5c:     	mov	x9, x23
100763f60:     	mov	x23, x0
100763f64:     	mov	x0, x9
100763f68:     	blr	x8
100763f6c:     	mov	x0, x23
100763f70:     	cbnz	x23, 0x100763c90 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xae0>
100763f74:     	b	0x100763ca0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xaf0>
100763f78:     	ldr	x8, [x0, #0x8]
100763f7c:     	ldr	x8, [x8, #0x30]
100763f80:     	blr	x8
100763f84:     	ldr	q0, [sp, #0x70]
100763f88:     	stur	q0, [x29, #-0xa0]
100763f8c:     	ldr	x23, [sp, #0x80]
100763f90:     	stur	x23, [x29, #-0x90]
100763f94:     	cbnz	x23, 0x100763cb4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xb04>
100763f98:     	b	0x1007637dc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x62c>
100763f9c:     	mov	w8, #0x51               ; =81
100763fa0:     	str	w8, [x22, #0x28]
100763fa4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100763fa8:     	ldr	x2, [x8, #0xb10]
100763fac:     	mov	x0, x21
100763fb0:     	ldr	x1, [sp, #0x48]
100763fb4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100763fb8:     	cbz	x0, 0x100764060 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xeb0>
100763fbc:     	ldr	x8, [x0]
100763fc0:     	subs	x8, x8, #0x1
100763fc4:     	str	x8, [x0]
100763fc8:     	b.ne	0x100763c18 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xa68>
100763fcc:     	ldr	x8, [x0, #0x8]
100763fd0:     	ldr	x8, [x8, #0x30]
100763fd4:     	blr	x8
100763fd8:     	b	0x100763c18 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xa68>
100763fdc:     	ldr	x0, [x21, #0x140]
100763fe0:     	ldr	x8, [sp, #0x40]
100763fe4:     	str	x8, [x21, #0x140]
100763fe8:     	cbz	x0, 0x100764008 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xe58>
100763fec:     	ldr	x8, [x0]
100763ff0:     	subs	x8, x8, #0x1
100763ff4:     	str	x8, [x0]
100763ff8:     	b.ne	0x100764008 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xe58>
100763ffc:     	ldr	x8, [x0, #0x8]
100764000:     	ldr	x8, [x8, #0x30]
100764004:     	blr	x8
100764008:     	ldr	x0, [x21, #0x38]
10076400c:     	bl	0x10075868c <_popFrameStack>
100764010:     	ldr	x8, [x24]
100764014:     	subs	x8, x8, #0x1
100764018:     	str	x8, [x24]
10076401c:     	b.eq	0x100764088 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xed8>
100764020:     	ldr	x8, [x23]
100764024:     	subs	x8, x8, #0x1
100764028:     	str	x8, [x23]
10076402c:     	b.eq	0x1007640a8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xef8>
100764030:     	ldr	x0, [sp, #0x48]
100764034:     	ldr	x8, [x0]
100764038:     	subs	x8, x8, #0x1
10076403c:     	str	x8, [x0]
100764040:     	b.eq	0x1007640cc <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xf1c>
100764044:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100764048:     	ldr	x8, [x8, #0x388]
10076404c:     	ldr	x9, [x8]
100764050:     	add	x9, x9, #0x1
100764054:     	str	x9, [x8]
100764058:     	cbnz	x27, 0x1007640f0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xf40>
10076405c:     	b	0x100764110 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xf60>
100764060:     	ldr	q0, [x21, #0x60]
100764064:     	stur	q0, [x29, #-0xa0]
100764068:     	ldr	x8, [x21, #0x70]
10076406c:     	stur	x8, [x29, #-0x90]
100764070:     	stp	xzr, xzr, [x21, #0x68]
100764074:     	str	xzr, [x21, #0x60]
100764078:     	add	x0, sp, #0x90
10076407c:     	bl	0x10075d32c <_RELEASE_ERROR_OCCURRED_STATE>
100764080:     	mov	w28, #0x51              ; =81
100764084:     	b	0x100763c28 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xa78>
100764088:     	ldr	x8, [x24, #0x8]
10076408c:     	ldr	x8, [x8, #0x30]
100764090:     	mov	x0, x24
100764094:     	blr	x8
100764098:     	ldr	x8, [x23]
10076409c:     	subs	x8, x8, #0x1
1007640a0:     	str	x8, [x23]
1007640a4:     	b.ne	0x100764030 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xe80>
1007640a8:     	ldr	x8, [x23, #0x8]
1007640ac:     	ldr	x8, [x8, #0x30]
1007640b0:     	mov	x0, x23
1007640b4:     	blr	x8
1007640b8:     	ldr	x0, [sp, #0x48]
1007640bc:     	ldr	x8, [x0]
1007640c0:     	subs	x8, x8, #0x1
1007640c4:     	str	x8, [x0]
1007640c8:     	b.ne	0x100764044 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xe94>
1007640cc:     	ldr	x8, [x0, #0x8]
1007640d0:     	ldr	x8, [x8, #0x30]
1007640d4:     	blr	x8
1007640d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007640dc:     	ldr	x8, [x8, #0x388]
1007640e0:     	ldr	x9, [x8]
1007640e4:     	add	x9, x9, #0x1
1007640e8:     	str	x9, [x8]
1007640ec:     	cbz	x27, 0x100764110 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xf60>
1007640f0:     	ldr	x8, [x27]
1007640f4:     	subs	x8, x8, #0x1
1007640f8:     	str	x8, [x27]
1007640fc:     	b.ne	0x100764110 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xf60>
100764100:     	ldr	x8, [x27, #0x8]
100764104:     	ldr	x8, [x8, #0x30]
100764108:     	mov	x0, x27
10076410c:     	blr	x8
100764110:     	cbz	x26, 0x100764134 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xf84>
100764114:     	ldr	x8, [x26]
100764118:     	subs	x8, x8, #0x1
10076411c:     	str	x8, [x26]
100764120:     	b.ne	0x100764134 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xf84>
100764124:     	ldr	x8, [x26, #0x8]
100764128:     	ldr	x8, [x8, #0x30]
10076412c:     	mov	x0, x26
100764130:     	blr	x8
100764134:     	ldr	x8, [x20]
100764138:     	subs	x8, x8, #0x1
10076413c:     	str	x8, [x20]
100764140:     	b.ne	0x100764154 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xfa4>
100764144:     	ldr	x8, [x20, #0x8]
100764148:     	ldr	x8, [x8, #0x30]
10076414c:     	mov	x0, x20
100764150:     	blr	x8
100764154:     	ldr	x8, [x19]
100764158:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076415c:     	ldr	x0, [x0, #0x388]
100764160:     	subs	x8, x8, #0x1
100764164:     	str	x8, [x19]
100764168:     	b.ne	0x100763ec8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xd18>
10076416c:     	b	0x100763eb0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xd00>
100764170:     	ldr	q0, [x21, #0x60]
100764174:     	stur	q0, [x29, #-0xa0]
100764178:     	ldr	x8, [x21, #0x70]
10076417c:     	stur	x8, [x29, #-0x90]
100764180:     	stp	xzr, xzr, [x21, #0x68]
100764184:     	stur	xzr, [x21, #0x60]
100764188:     	mov	w1, #0x53               ; =83
10076418c:     	b	0x100764278 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x10c8>
100764190:     	ldr	q0, [x21, #0x60]
100764194:     	stur	q0, [x29, #-0xa0]
100764198:     	ldr	x8, [x21, #0x70]
10076419c:     	stur	x8, [x29, #-0x90]
1007641a0:     	stp	xzr, xzr, [x21, #0x68]
1007641a4:     	stur	xzr, [x21, #0x60]
1007641a8:     	stur	x8, [x29, #-0xd0]
1007641ac:     	ldur	q0, [x29, #-0xa0]
1007641b0:     	stur	q0, [x29, #-0xe0]
1007641b4:     	ldp	x0, x9, [sp, #0x28]
1007641b8:     	b	0x100764368 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x11b8>
1007641bc:     	ldr	q0, [x21, #0x60]
1007641c0:     	stur	q0, [x29, #-0xa0]
1007641c4:     	ldr	x8, [x21, #0x70]
1007641c8:     	stur	x8, [x29, #-0x90]
1007641cc:     	stp	xzr, xzr, [x21, #0x68]
1007641d0:     	stur	xzr, [x21, #0x60]
1007641d4:     	b	0x100764274 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x10c4>
1007641d8:     	ldr	q0, [x21, #0x60]
1007641dc:     	stur	q0, [x29, #-0xa0]
1007641e0:     	ldr	x8, [x21, #0x70]
1007641e4:     	stur	x8, [x29, #-0x90]
1007641e8:     	stp	xzr, xzr, [x21, #0x68]
1007641ec:     	stur	xzr, [x21, #0x60]
1007641f0:     	mov	w1, #0x54               ; =84
1007641f4:     	b	0x100764278 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x10c8>
1007641f8:     	ldr	q0, [x21, #0x60]
1007641fc:     	stur	q0, [x29, #-0xa0]
100764200:     	ldr	x8, [x21, #0x70]
100764204:     	stur	x8, [x29, #-0x90]
100764208:     	stp	xzr, xzr, [x21, #0x68]
10076420c:     	stur	xzr, [x21, #0x60]
100764210:     	mov	w1, #0x54               ; =84
100764214:     	mov	x26, x28
100764218:     	mov	x27, x25
10076421c:     	ldr	x0, [sp, #0x28]
100764220:     	b	0x10076437c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x11cc>
100764224:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100764228:     	ldr	x2, [x8, #0xab8]
10076422c:     	sub	x1, x29, #0xa0
100764230:     	mov	x0, x21
100764234:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100764238:     	ldur	x8, [x29, #-0xa0]
10076423c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100764240:     	ldr	x9, [x9, #0x388]
100764244:     	cmp	x8, x9
100764248:     	b.eq	0x100764268 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x10b8>
10076424c:     	cbz	x8, 0x100764268 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x10b8>
100764250:     	sub	x8, x29, #0xa0
100764254:     	sub	x1, x29, #0xa0
100764258:     	orr	x2, x8, #0x8
10076425c:     	add	x3, x8, #0x10
100764260:     	mov	x0, x21
100764264:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100764268:     	ldur	x1, [x29, #-0x98]
10076426c:     	ldr	x0, [x21, #0x140]
100764270:     	bl	0x10075ca78 <_CHAIN_EXCEPTION>
100764274:     	mov	w1, #0x55               ; =85
100764278:     	mov	x26, x28
10076427c:     	mov	x27, x25
100764280:     	ldp	x0, x9, [sp, #0x28]
100764284:     	b	0x10076437c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x11cc>
100764288:     	mov	w28, #0x51              ; =81
10076428c:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
100764290:     	ldur	x8, [x29, #-0x90]
100764294:     	cbnz	x8, 0x100763ba0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x9f0>
100764298:     	b	0x100763bb4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xa04>
10076429c:     	add	x0, x21, #0x60
1007642a0:     	sub	x1, x29, #0xa0
1007642a4:     	sub	x3, x29, #0xc0
1007642a8:     	mov	x2, x21
1007642ac:     	bl	0x10249b0f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard.cold.2>
1007642b0:     	b	0x1007642c8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x1118>
1007642b4:     	add	x0, x21, #0x60
1007642b8:     	sub	x1, x29, #0xa0
1007642bc:     	sub	x3, x29, #0xc0
1007642c0:     	mov	x2, x21
1007642c4:     	bl	0x10249b07c <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard.cold.1>
1007642c8:     	ldur	x8, [x29, #-0xc0]
1007642cc:     	str	x8, [sp, #0x38]
1007642d0:     	ldp	x0, x9, [sp, #0x28]
1007642d4:     	ldur	q0, [x29, #-0xa0]
1007642d8:     	stur	q0, [x29, #-0xc0]
1007642dc:     	ldur	x8, [x29, #-0x90]
1007642e0:     	stur	x8, [x29, #-0xb0]
1007642e4:     	stp	xzr, xzr, [x29, #-0x98]
1007642e8:     	stur	xzr, [x29, #-0xa0]
1007642ec:     	ldr	x8, [x28]
1007642f0:     	subs	x8, x8, #0x1
1007642f4:     	str	x8, [x28]
1007642f8:     	b.ne	0x100764310 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x1160>
1007642fc:     	ldr	x8, [x28, #0x8]
100764300:     	ldr	x8, [x8, #0x30]
100764304:     	mov	x0, x28
100764308:     	blr	x8
10076430c:     	ldp	x0, x9, [sp, #0x28]
100764310:     	ldur	q0, [x29, #-0xc0]
100764314:     	stur	q0, [x29, #-0xe0]
100764318:     	ldur	x8, [x29, #-0xb0]
10076431c:     	stur	x8, [x29, #-0xd0]
100764320:     	stp	xzr, xzr, [x29, #-0x98]
100764324:     	stur	xzr, [x29, #-0xa0]
100764328:     	cbz	x25, 0x100764350 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x11a0>
10076432c:     	ldr	x8, [x25]
100764330:     	subs	x8, x8, #0x1
100764334:     	str	x8, [x25]
100764338:     	b.ne	0x100764350 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x11a0>
10076433c:     	ldr	x8, [x25, #0x8]
100764340:     	ldr	x8, [x8, #0x30]
100764344:     	mov	x0, x25
100764348:     	blr	x8
10076434c:     	ldp	x0, x9, [sp, #0x28]
100764350:     	ldr	x10, [sp, #0x38]
100764354:     	cbz	x10, 0x100764368 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x11b8>
100764358:     	ldr	x8, [x10]
10076435c:     	subs	x8, x8, #0x1
100764360:     	str	x8, [x10]
100764364:     	b.eq	0x1007643f8 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x1248>
100764368:     	ldur	q0, [x29, #-0xe0]
10076436c:     	stur	q0, [x29, #-0xa0]
100764370:     	ldur	x8, [x29, #-0xd0]
100764374:     	stur	x8, [x29, #-0x90]
100764378:     	mov	w1, #0x52               ; =82
10076437c:     	ldur	q0, [x29, #-0xa0]
100764380:     	str	q0, [sp, #0xd0]
100764384:     	ldur	x8, [x29, #-0x90]
100764388:     	str	x8, [sp, #0xe0]
10076438c:     	stp	xzr, xzr, [x29, #-0x98]
100764390:     	stur	xzr, [x29, #-0xa0]
100764394:     	ldr	x8, [x9]
100764398:     	subs	x8, x8, #0x1
10076439c:     	str	x8, [x9]
1007643a0:     	b.ne	0x1007643c0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x1210>
1007643a4:     	ldr	x8, [x9, #0x8]
1007643a8:     	ldr	x8, [x8, #0x30]
1007643ac:     	mov	x0, x9
1007643b0:     	mov	x25, x1
1007643b4:     	blr	x8
1007643b8:     	mov	x1, x25
1007643bc:     	ldr	x0, [sp, #0x28]
1007643c0:     	ldr	x8, [x0]
1007643c4:     	subs	x8, x8, #0x1
1007643c8:     	str	x8, [x0]
1007643cc:     	b.ne	0x1007643e4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x1234>
1007643d0:     	ldr	x8, [x0, #0x8]
1007643d4:     	ldr	x8, [x8, #0x30]
1007643d8:     	mov	x25, x1
1007643dc:     	blr	x8
1007643e0:     	mov	x1, x25
1007643e4:     	ldr	q0, [sp, #0xd0]
1007643e8:     	stur	q0, [x29, #-0xa0]
1007643ec:     	ldr	x8, [sp, #0xe0]
1007643f0:     	stur	x8, [x29, #-0x90]
1007643f4:     	b	0x100763878 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x6c8>
1007643f8:     	ldr	x8, [x10, #0x8]
1007643fc:     	ldr	x8, [x8, #0x30]
100764400:     	mov	x0, x10
100764404:     	blr	x8
100764408:     	b	0x1007641b4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x1004>
10076440c:     	mov	w28, #0x51              ; =81
100764410:     	ldur	x8, [x29, #-0x90]
100764414:     	cbnz	x8, 0x100763ba0 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0x9f0>
100764418:     	b	0x100763bb4 <_impl_backend$services$canvas_collaboration$upload_jobs$$$function__5_discard+0xa04>
10076441c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

