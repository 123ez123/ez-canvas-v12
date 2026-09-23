; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_collaboration.authority_client
; NOT original source code.

000000010066b570 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__>:
10066b570:     	sub	sp, sp, #0x110
10066b574:     	stp	x28, x27, [sp, #0xb0]
10066b578:     	stp	x26, x25, [sp, #0xc0]
10066b57c:     	stp	x24, x23, [sp, #0xd0]
10066b580:     	stp	x22, x21, [sp, #0xe0]
10066b584:     	stp	x20, x19, [sp, #0xf0]
10066b588:     	stp	x29, x30, [sp, #0x100]
10066b58c:     	add	x29, sp, #0x100
10066b590:     	mov	x22, x0
10066b594:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066b598:     	ldr	x8, [x8, #0x10]
10066b59c:     	ldr	x8, [x8]
10066b5a0:     	stur	x8, [x29, #-0x60]
10066b5a4:     	ldp	x21, x20, [x2]
10066b5a8:     	ldr	x19, [x2, #0x10]
10066b5ac:     	stp	xzr, xzr, [sp, #0x60]
10066b5b0:     	str	xzr, [sp, #0x70]
10066b5b4:     	adrp	x26, 0x1025fb000 <__MergedGlobals.98+0x20>
10066b5b8:     	ldr	x23, [x26, #0x5b0]
10066b5bc:     	cbz	x23, 0x10066b5fc <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x8c>
10066b5c0:     	ldr	x8, [x23]
10066b5c4:     	cmp	x8, #0x2
10066b5c8:     	b.lt	0x10066b5d8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x68>
10066b5cc:     	sub	x8, x8, #0x1
10066b5d0:     	str	x8, [x23]
10066b5d4:     	b	0x10066b5fc <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x8c>
10066b5d8:     	ldr	x9, [x23, #0x10]
10066b5dc:     	cbz	x9, 0x10066b624 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xb4>
10066b5e0:     	subs	x8, x8, #0x1
10066b5e4:     	str	x8, [x23]
10066b5e8:     	b.ne	0x10066b5fc <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x8c>
10066b5ec:     	ldr	x8, [x23, #0x8]
10066b5f0:     	ldr	x8, [x8, #0x30]
10066b5f4:     	mov	x0, x23
10066b5f8:     	blr	x8
10066b5fc:     	adrp	x24, 0x1025fb000 <__MergedGlobals.98+0x20>
10066b600:     	add	x24, x24, #0x588
10066b604:     	ldr	x1, [x24]
10066b608:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10066b60c:     	ldr	x2, [x8, #0x8e0]
10066b610:     	mov	x0, x22
10066b614:     	mov	w3, #0x20               ; =32
10066b618:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10066b61c:     	mov	x23, x0
10066b620:     	str	x0, [x24, #0x28]
10066b624:     	ldr	x9, [x22, #0x38]
10066b628:     	add	x10, x23, #0x58
10066b62c:     	ldr	x8, [x9, #0x8]
10066b630:     	str	x8, [x23, #0x88]
10066b634:     	str	x10, [x9, #0x8]
10066b638:     	cbz	x8, 0x10066b684 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x114>
10066b63c:     	ldrb	w9, [x8, #0x45]
10066b640:     	cmp	w9, #0x1
10066b644:     	b.eq	0x10066b664 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xf4>
10066b648:     	ldr	x9, [x8, #0x38]
10066b64c:     	ldr	x10, [x8, #0x20]
10066b650:     	ldrsw	x11, [x10, #0xa8]
10066b654:     	add	x10, x10, x11, lsl #1
10066b658:     	add	x10, x10, #0xb8
10066b65c:     	cmp	x9, x10
10066b660:     	b.lo	0x10066b684 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x114>
10066b664:     	ldr	x9, [x23, #0x80]
10066b668:     	cbz	x9, 0x10066b684 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x114>
10066b66c:     	ldr	x8, [x8, #0x28]
10066b670:     	str	x8, [x9, #0x10]
10066b674:     	cbz	x8, 0x10066b684 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x114>
10066b678:     	ldr	x9, [x8]
10066b67c:     	add	x9, x9, #0x1
10066b680:     	str	x9, [x8]
10066b684:     	str	wzr, [x23, #0x40]
10066b688:     	ldr	x8, [x23]
10066b68c:     	add	x8, x8, #0x1
10066b690:     	str	x8, [x23]
10066b694:     	bl	0x10066c504 <_module_var_accessor_backend$services$canvas_collaboration$authority_client$urllib>
10066b698:     	cbz	x0, 0x10066c34c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xddc>
10066b69c:     	mov	x1, x0
10066b6a0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066b6a4:     	ldr	x2, [x8, #0x620]
10066b6a8:     	mov	x0, x22
10066b6ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066b6b0:     	cbz	x0, 0x10066b6f4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x184>
10066b6b4:     	mov	x25, x0
10066b6b8:     	mov	w8, #0x11               ; =17
10066b6bc:     	str	w8, [x23, #0x28]
10066b6c0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066b6c4:     	ldr	x2, [x8, #0x628]
10066b6c8:     	mov	x0, x22
10066b6cc:     	mov	x1, x25
10066b6d0:     	mov	x3, x20
10066b6d4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10066b6d8:     	mov	x24, x0
10066b6dc:     	ldr	x8, [x25]
10066b6e0:     	subs	x8, x8, #0x1
10066b6e4:     	str	x8, [x25]
10066b6e8:     	b.eq	0x10066b718 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x1a8>
10066b6ec:     	cbnz	x24, 0x10066b72c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x1bc>
10066b6f0:     	b	0x10066b6f8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x188>
10066b6f4:     	mov	x24, #0x0               ; =0
10066b6f8:     	ldr	q0, [x22, #0x60]
10066b6fc:     	str	q0, [sp, #0x60]
10066b700:     	ldr	x8, [x22, #0x70]
10066b704:     	str	x8, [sp, #0x70]
10066b708:     	stp	xzr, xzr, [x22, #0x68]
10066b70c:     	str	xzr, [x22, #0x60]
10066b710:     	mov	w1, #0x11               ; =17
10066b714:     	b	0x10066bf74 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xa04>
10066b718:     	ldr	x8, [x25, #0x8]
10066b71c:     	ldr	x8, [x8, #0x30]
10066b720:     	mov	x0, x25
10066b724:     	blr	x8
10066b728:     	cbz	x24, 0x10066b6f8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x188>
10066b72c:     	bl	0x10066c628 <_module_var_accessor_backend$services$canvas_collaboration$authority_client$require>
10066b730:     	cbz	x0, 0x10066c36c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xdfc>
10066b734:     	mov	x25, x0
10066b738:     	adrp	x28, 0x1025fb000 <__MergedGlobals.98+0x20>
10066b73c:     	ldr	x2, [x28, #0x638]
10066b740:     	mov	x0, x22
10066b744:     	mov	x1, x24
10066b748:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066b74c:     	cbz	x0, 0x10066b77c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x20c>
10066b750:     	mov	x27, x0
10066b754:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066b758:     	ldr	x1, [x8, #0x640]
10066b75c:     	bl	0x102430d3c <_RICH_COMPARE_EQ_OBJECT_OBJECT_UNICODE>
10066b760:     	mov	x26, x0
10066b764:     	ldr	x8, [x27]
10066b768:     	subs	x8, x8, #0x1
10066b76c:     	str	x8, [x27]
10066b770:     	b.eq	0x10066b79c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x22c>
10066b774:     	cbnz	x26, 0x10066b7b0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x240>
10066b778:     	b	0x10066bf54 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x9e4>
10066b77c:     	ldr	q0, [x22, #0x60]
10066b780:     	str	q0, [sp, #0x60]
10066b784:     	ldr	x8, [x22, #0x70]
10066b788:     	str	x8, [sp, #0x70]
10066b78c:     	stp	xzr, xzr, [x22, #0x68]
10066b790:     	str	xzr, [x22, #0x60]
10066b794:     	mov	w1, #0x12               ; =18
10066b798:     	b	0x10066bf74 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xa04>
10066b79c:     	ldr	x8, [x27, #0x8]
10066b7a0:     	ldr	x8, [x8, #0x30]
10066b7a4:     	mov	x0, x27
10066b7a8:     	blr	x8
10066b7ac:     	cbz	x26, 0x10066bf54 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x9e4>
10066b7b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066b7b4:     	ldr	x8, [x8, #0x3a0]
10066b7b8:     	cmp	x26, x8
10066b7bc:     	b.eq	0x10066b804 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x294>
10066b7c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066b7c4:     	ldr	x8, [x8, #0x380]
10066b7c8:     	cmp	x26, x8
10066b7cc:     	b.eq	0x10066b9bc <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x44c>
10066b7d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066b7d4:     	ldr	x8, [x8, #0x388]
10066b7d8:     	cmp	x26, x8
10066b7dc:     	b.eq	0x10066b9bc <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x44c>
10066b7e0:     	ldr	x8, [x26, #0x8]
10066b7e4:     	ldr	x9, [x8, #0x60]
10066b7e8:     	cbz	x9, 0x10066b80c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x29c>
10066b7ec:     	ldr	x9, [x9, #0x48]
10066b7f0:     	cbz	x9, 0x10066b80c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x29c>
10066b7f4:     	mov	x0, x26
10066b7f8:     	blr	x9
10066b7fc:     	sxtw	x0, w0
10066b800:     	b	0x10066b840 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x2d0>
10066b804:     	mov	x26, x8
10066b808:     	b	0x10066b848 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x2d8>
10066b80c:     	ldr	x9, [x8, #0x70]
10066b810:     	cbz	x9, 0x10066b828 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x2b8>
10066b814:     	ldr	x9, [x9]
10066b818:     	cbz	x9, 0x10066b828 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x2b8>
10066b81c:     	mov	x0, x26
10066b820:     	blr	x9
10066b824:     	b	0x10066b840 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x2d0>
10066b828:     	ldr	x8, [x8, #0x68]
10066b82c:     	cbz	x8, 0x10066b848 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x2d8>
10066b830:     	ldr	x8, [x8]
10066b834:     	cbz	x8, 0x10066b848 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x2d8>
10066b838:     	mov	x0, x26
10066b83c:     	blr	x8
10066b840:     	cmp	x0, #0x0
10066b844:     	b.le	0x10066b97c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x40c>
10066b848:     	mov	w8, #0x12               ; =18
10066b84c:     	str	w8, [x23, #0x28]
10066b850:     	str	x26, [sp, #0x80]
10066b854:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066b858:     	add	x8, x8, #0x660
10066b85c:     	ldr	q0, [x8]
10066b860:     	stur	q0, [sp, #0x88]
10066b864:     	add	x2, sp, #0x80
10066b868:     	mov	x0, x22
10066b86c:     	mov	x1, x25
10066b870:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10066b874:     	ldr	x8, [x26]
10066b878:     	subs	x8, x8, #0x1
10066b87c:     	str	x8, [x26]
10066b880:     	b.ne	0x10066b89c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x32c>
10066b884:     	ldr	x8, [x26, #0x8]
10066b888:     	ldr	x8, [x8, #0x30]
10066b88c:     	mov	x25, x0
10066b890:     	mov	x0, x26
10066b894:     	blr	x8
10066b898:     	mov	x0, x25
10066b89c:     	cbz	x0, 0x10066bf54 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x9e4>
10066b8a0:     	ldr	x8, [x0]
10066b8a4:     	subs	x8, x8, #0x1
10066b8a8:     	str	x8, [x0]
10066b8ac:     	adrp	x26, 0x1025fb000 <__MergedGlobals.98+0x20>
10066b8b0:     	b.ne	0x10066b8c0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x350>
10066b8b4:     	ldr	x8, [x0, #0x8]
10066b8b8:     	ldr	x8, [x8, #0x30]
10066b8bc:     	blr	x8
10066b8c0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066b8c4:     	ldr	x2, [x8, #0x670]
10066b8c8:     	mov	x0, x22
10066b8cc:     	mov	x1, x20
10066b8d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066b8d4:     	mov	x25, x0
10066b8d8:     	cbz	x0, 0x10066bde0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x870>
10066b8dc:     	mov	w8, #0x13               ; =19
10066b8e0:     	str	w8, [x23, #0x28]
10066b8e4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066b8e8:     	ldr	x2, [x8, #0x678]
10066b8ec:     	mov	x0, x22
10066b8f0:     	mov	x1, x25
10066b8f4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10066b8f8:     	mov	x26, x0
10066b8fc:     	ldr	x8, [x25]
10066b900:     	subs	x8, x8, #0x1
10066b904:     	str	x8, [x25]
10066b908:     	b.ne	0x10066b91c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x3ac>
10066b90c:     	ldr	x8, [x25, #0x8]
10066b910:     	ldr	x8, [x8, #0x30]
10066b914:     	mov	x0, x25
10066b918:     	blr	x8
10066b91c:     	cbz	x26, 0x10066b964 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x3f4>
10066b920:     	mov	x0, x22
10066b924:     	mov	w1, #0x2                ; =2
10066b928:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10066b92c:     	mov	x25, x0
10066b930:     	str	x26, [x0, #0x18]
10066b934:     	ldr	x8, [x19]
10066b938:     	add	x8, x8, #0x1
10066b93c:     	str	x8, [x19]
10066b940:     	str	x19, [x0, #0x20]
10066b944:     	ldr	x8, [x0, #0x8]
10066b948:     	ldr	x8, [x8, #0xd8]
10066b94c:     	cbz	x8, 0x10066ba7c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x50c>
10066b950:     	mov	x0, x25
10066b954:     	blr	x8
10066b958:     	mov	x26, x0
10066b95c:     	ldr	x8, [x25]
10066b960:     	b	0x10066bb2c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x5bc>
10066b964:     	mov	x25, #0x0               ; =0
10066b968:     	mov	x8, x22
10066b96c:     	ldr	x9, [x8, #0x60]!
10066b970:     	str	x9, [sp, #0x60]
10066b974:     	adrp	x26, 0x1025fb000 <__MergedGlobals.98+0x20>
10066b978:     	b	0x10066bdec <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x87c>
10066b97c:     	cbz	x0, 0x10066b9bc <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x44c>
10066b980:     	ldr	q0, [x22, #0x60]
10066b984:     	str	q0, [sp, #0x60]
10066b988:     	ldr	x8, [x22, #0x70]
10066b98c:     	str	x8, [sp, #0x70]
10066b990:     	stp	xzr, xzr, [x22, #0x68]
10066b994:     	str	xzr, [x22, #0x60]
10066b998:     	ldr	x8, [x26]
10066b99c:     	subs	x8, x8, #0x1
10066b9a0:     	str	x8, [x26]
10066b9a4:     	b.ne	0x10066bf6c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x9fc>
10066b9a8:     	ldr	x8, [x26, #0x8]
10066b9ac:     	ldr	x8, [x8, #0x30]
10066b9b0:     	mov	x0, x26
10066b9b4:     	blr	x8
10066b9b8:     	b	0x10066bf6c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x9fc>
10066b9bc:     	ldr	x8, [x26]
10066b9c0:     	subs	x8, x8, #0x1
10066b9c4:     	str	x8, [x26]
10066b9c8:     	b.ne	0x10066b9dc <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x46c>
10066b9cc:     	ldr	x8, [x26, #0x8]
10066b9d0:     	ldr	x8, [x8, #0x30]
10066b9d4:     	mov	x0, x26
10066b9d8:     	blr	x8
10066b9dc:     	ldr	x2, [x28, #0x638]
10066b9e0:     	mov	x0, x22
10066b9e4:     	mov	x1, x24
10066b9e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066b9ec:     	cbz	x0, 0x10066bf54 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x9e4>
10066b9f0:     	mov	x27, x0
10066b9f4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066b9f8:     	ldr	x1, [x8, #0x648]
10066b9fc:     	bl	0x102430d3c <_RICH_COMPARE_EQ_OBJECT_OBJECT_UNICODE>
10066ba00:     	mov	x26, x0
10066ba04:     	ldr	x8, [x27]
10066ba08:     	subs	x8, x8, #0x1
10066ba0c:     	str	x8, [x27]
10066ba10:     	b.ne	0x10066ba24 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x4b4>
10066ba14:     	ldr	x8, [x27, #0x8]
10066ba18:     	ldr	x8, [x8, #0x30]
10066ba1c:     	mov	x0, x27
10066ba20:     	blr	x8
10066ba24:     	cbz	x26, 0x10066bf54 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x9e4>
10066ba28:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066ba2c:     	ldr	x8, [x8, #0x3a0]
10066ba30:     	cmp	x26, x8
10066ba34:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066ba38:     	ldr	x8, [x8, #0x380]
10066ba3c:     	b.eq	0x10066beb4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x944>
10066ba40:     	cmp	x26, x8
10066ba44:     	b.eq	0x10066b848 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x2d8>
10066ba48:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066ba4c:     	ldr	x8, [x8, #0x388]
10066ba50:     	cmp	x26, x8
10066ba54:     	b.eq	0x10066b848 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x2d8>
10066ba58:     	ldr	x8, [x26, #0x8]
10066ba5c:     	ldr	x9, [x8, #0x60]
10066ba60:     	cbz	x9, 0x10066be78 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x908>
10066ba64:     	ldr	x9, [x9, #0x48]
10066ba68:     	cbz	x9, 0x10066be78 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x908>
10066ba6c:     	mov	x0, x26
10066ba70:     	blr	x9
10066ba74:     	sxtw	x0, w0
10066ba78:     	b	0x10066beac <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x93c>
10066ba7c:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066ba80:     	ldr	x27, [x27, #0x288]
10066ba84:     	ldr	x8, [x27, #0xa8]
10066ba88:     	lsr	x9, x8, #10
10066ba8c:     	and	x9, x9, #0x10
10066ba90:     	and	x8, x8, #0x10
10066ba94:     	add	x26, x9, x8
10066ba98:     	ldr	x8, [x27, #0x20]
10066ba9c:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
10066baa0:     	add	x9, x9, #0x308
10066baa4:     	ldr	x9, [x9]
10066baa8:     	add	x1, x26, x8
10066baac:     	mov	x0, #0x0                ; =0
10066bab0:     	blr	x9
10066bab4:     	add	x26, x0, x26
10066bab8:     	stp	xzr, xzr, [x0]
10066babc:     	mov	x0, x26
10066bac0:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
10066bac4:     	str	x27, [x26, #0x8]
10066bac8:     	ldrb	w8, [x27, #0xa9]
10066bacc:     	tbz	w8, #0x1, 0x10066badc <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x56c>
10066bad0:     	ldr	x8, [x27]
10066bad4:     	add	x8, x8, #0x1
10066bad8:     	str	x8, [x27]
10066badc:     	mov	w8, #0x1                ; =1
10066bae0:     	str	x8, [x26]
10066bae4:     	str	xzr, [x26, #0x10]
10066bae8:     	ldr	x8, [x25]
10066baec:     	add	x8, x8, #0x1
10066baf0:     	str	x8, [x25]
10066baf4:     	str	x25, [x26, #0x18]
10066baf8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066bafc:     	ldr	x9, [x9, #0x358]
10066bb00:     	sub	x10, x26, #0x10
10066bb04:     	ldr	x9, [x9, #0x270]
10066bb08:     	ldr	x9, [x9, #0x10]
10066bb0c:     	ldr	x9, [x9, #0x2e8]
10066bb10:     	ldr	x11, [x9, #0x8]
10066bb14:     	str	x10, [x11]
10066bb18:     	ldur	x12, [x26, #-0x8]
10066bb1c:     	and	x12, x12, #0x3
10066bb20:     	orr	x11, x12, x11
10066bb24:     	stp	x9, x11, [x26, #-0x10]
10066bb28:     	str	x10, [x9, #0x8]
10066bb2c:     	subs	x8, x8, #0x1
10066bb30:     	str	x8, [x25]
10066bb34:     	b.ne	0x10066bb48 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x5d8>
10066bb38:     	ldr	x8, [x25, #0x8]
10066bb3c:     	ldr	x8, [x8, #0x30]
10066bb40:     	mov	x0, x25
10066bb44:     	blr	x8
10066bb48:     	ldr	x8, [x26, #0x8]
10066bb4c:     	ldr	x8, [x8, #0xe0]
10066bb50:     	mov	x0, x26
10066bb54:     	blr	x8
10066bb58:     	mov	x27, x0
10066bb5c:     	cbz	x0, 0x10066c434 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xec4>
10066bb60:     	ldr	x8, [x26, #0x8]
10066bb64:     	ldr	x8, [x8, #0xe0]
10066bb68:     	mov	x0, x26
10066bb6c:     	blr	x8
10066bb70:     	cbz	x0, 0x10066c448 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xed8>
10066bb74:     	mov	x25, x0
10066bb78:     	add	x1, sp, #0x60
10066bb7c:     	mov	x0, x22
10066bb80:     	mov	x2, x26
10066bb84:     	bl	0x10066c958 <_UNPACK_ITERATOR_CHECK>
10066bb88:     	tbz	w0, #0x0, 0x10066c45c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xeec>
10066bb8c:     	ldr	x8, [x26]
10066bb90:     	subs	x8, x8, #0x1
10066bb94:     	str	x8, [x26]
10066bb98:     	b.ne	0x10066bbac <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x63c>
10066bb9c:     	ldr	x8, [x26, #0x8]
10066bba0:     	ldr	x8, [x8, #0x30]
10066bba4:     	mov	x0, x26
10066bba8:     	blr	x8
10066bbac:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066bbb0:     	ldr	x2, [x8, #0x680]
10066bbb4:     	mov	x0, x22
10066bbb8:     	mov	x1, x21
10066bbbc:     	mov	x3, x27
10066bbc0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10066bbc4:     	tbz	w0, #0x0, 0x10066be48 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x8d8>
10066bbc8:     	ldr	x8, [x27]
10066bbcc:     	subs	x8, x8, #0x1
10066bbd0:     	str	x8, [x27]
10066bbd4:     	adrp	x26, 0x1025fb000 <__MergedGlobals.98+0x20>
10066bbd8:     	b.ne	0x10066bbec <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x67c>
10066bbdc:     	ldr	x8, [x27, #0x8]
10066bbe0:     	ldr	x8, [x8, #0x30]
10066bbe4:     	mov	x0, x27
10066bbe8:     	blr	x8
10066bbec:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066bbf0:     	ldr	x2, [x8, #0x688]
10066bbf4:     	mov	x0, x22
10066bbf8:     	mov	x1, x21
10066bbfc:     	mov	x3, x25
10066bc00:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10066bc04:     	tbz	w0, #0x0, 0x10066bde0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x870>
10066bc08:     	ldr	x8, [x25]
10066bc0c:     	subs	x8, x8, #0x1
10066bc10:     	str	x8, [x25]
10066bc14:     	b.ne	0x10066bc28 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x6b8>
10066bc18:     	ldr	x8, [x25, #0x8]
10066bc1c:     	ldr	x8, [x8, #0x30]
10066bc20:     	mov	x0, x25
10066bc24:     	blr	x8
10066bc28:     	mov	x0, x22
10066bc2c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10066bc30:     	mov	x26, x0
10066bc34:     	mov	x0, x22
10066bc38:     	mov	w1, #0x2                ; =2
10066bc3c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10066bc40:     	mov	x25, x0
10066bc44:     	str	x26, [x0, #0x18]
10066bc48:     	bl	0x10066cae4 <_module_var_accessor_backend$services$canvas_collaboration$authority_client$threading>
10066bc4c:     	cbz	x0, 0x10066c4d8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xf68>
10066bc50:     	mov	x1, x0
10066bc54:     	mov	w8, #0x14               ; =20
10066bc58:     	str	w8, [x23, #0x28]
10066bc5c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066bc60:     	ldr	x2, [x8, #0x698]
10066bc64:     	mov	x0, x22
10066bc68:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10066bc6c:     	cbz	x0, 0x10066c240 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xcd0>
10066bc70:     	str	x0, [x25, #0x20]
10066bc74:     	mov	x0, x25
10066bc78:     	bl	0x10066c80c <_MAKE_ITERATOR_INFALLIBLE>
10066bc7c:     	mov	x27, x0
10066bc80:     	ldr	x8, [x25]
10066bc84:     	subs	x8, x8, #0x1
10066bc88:     	str	x8, [x25]
10066bc8c:     	b.ne	0x10066bca0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x730>
10066bc90:     	ldr	x8, [x25, #0x8]
10066bc94:     	ldr	x8, [x8, #0x30]
10066bc98:     	mov	x0, x25
10066bc9c:     	blr	x8
10066bca0:     	add	x1, sp, #0x60
10066bca4:     	mov	x0, x22
10066bca8:     	mov	x2, x27
10066bcac:     	mov	w3, #0x0                ; =0
10066bcb0:     	bl	0x10066c8f0 <_UNPACK_NEXT>
10066bcb4:     	mov	x26, x0
10066bcb8:     	cbz	x0, 0x10066c298 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xd28>
10066bcbc:     	add	x1, sp, #0x60
10066bcc0:     	mov	x0, x22
10066bcc4:     	mov	x2, x27
10066bcc8:     	mov	w3, #0x1                ; =1
10066bccc:     	bl	0x10066c8f0 <_UNPACK_NEXT>
10066bcd0:     	mov	x25, x0
10066bcd4:     	cbz	x0, 0x10066c29c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xd2c>
10066bcd8:     	add	x1, sp, #0x60
10066bcdc:     	mov	x0, x22
10066bce0:     	mov	x2, x27
10066bce4:     	bl	0x10066c958 <_UNPACK_ITERATOR_CHECK>
10066bce8:     	tbz	w0, #0x0, 0x10066c29c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xd2c>
10066bcec:     	ldr	x8, [x27]
10066bcf0:     	subs	x8, x8, #0x1
10066bcf4:     	str	x8, [x27]
10066bcf8:     	b.ne	0x10066bd0c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x79c>
10066bcfc:     	ldr	x8, [x27, #0x8]
10066bd00:     	ldr	x8, [x8, #0x30]
10066bd04:     	mov	x0, x27
10066bd08:     	blr	x8
10066bd0c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066bd10:     	ldr	x2, [x8, #0x6a0]
10066bd14:     	mov	x0, x22
10066bd18:     	mov	x1, x21
10066bd1c:     	mov	x3, x26
10066bd20:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10066bd24:     	tbz	w0, #0x0, 0x10066c388 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xe18>
10066bd28:     	ldr	x8, [x26]
10066bd2c:     	subs	x8, x8, #0x1
10066bd30:     	str	x8, [x26]
10066bd34:     	b.ne	0x10066bd48 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x7d8>
10066bd38:     	ldr	x8, [x26, #0x8]
10066bd3c:     	ldr	x8, [x8, #0x30]
10066bd40:     	mov	x0, x26
10066bd44:     	blr	x8
10066bd48:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066bd4c:     	ldr	x2, [x8, #0x6a8]
10066bd50:     	mov	x0, x22
10066bd54:     	mov	x1, x21
10066bd58:     	mov	x3, x25
10066bd5c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10066bd60:     	tbz	w0, #0x0, 0x10066c3c4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xe54>
10066bd64:     	ldr	x0, [x22, #0x38]
10066bd68:     	bl	0x10066b2c4 <_popFrameStack>
10066bd6c:     	ldr	x8, [x25]
10066bd70:     	subs	x8, x8, #0x1
10066bd74:     	str	x8, [x25]
10066bd78:     	b.ne	0x10066bd8c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x81c>
10066bd7c:     	ldr	x8, [x25, #0x8]
10066bd80:     	ldr	x8, [x8, #0x30]
10066bd84:     	mov	x0, x25
10066bd88:     	blr	x8
10066bd8c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066bd90:     	ldr	x8, [x8, #0x388]
10066bd94:     	ldr	x9, [x8]
10066bd98:     	add	x9, x9, #0x1
10066bd9c:     	str	x9, [x8]
10066bda0:     	ldr	x8, [x24]
10066bda4:     	subs	x8, x8, #0x1
10066bda8:     	str	x8, [x24]
10066bdac:     	b.eq	0x10066c3e0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xe70>
10066bdb0:     	ldr	x8, [x21]
10066bdb4:     	subs	x8, x8, #0x1
10066bdb8:     	str	x8, [x21]
10066bdbc:     	b.eq	0x10066c400 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xe90>
10066bdc0:     	ldr	x8, [x20]
10066bdc4:     	subs	x8, x8, #0x1
10066bdc8:     	str	x8, [x20]
10066bdcc:     	b.eq	0x10066c420 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xeb0>
10066bdd0:     	ldr	x8, [x19]
10066bdd4:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066bdd8:     	ldr	x0, [x0, #0x388]
10066bddc:     	b	0x10066c168 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xbf8>
10066bde0:     	mov	x8, x22
10066bde4:     	ldr	x9, [x8, #0x60]!
10066bde8:     	str	x9, [sp, #0x60]
10066bdec:     	ldp	x9, x10, [x22, #0x68]
10066bdf0:     	stp	xzr, xzr, [x8, #0x8]
10066bdf4:     	str	xzr, [x8]
10066bdf8:     	str	x10, [sp, #0x50]
10066bdfc:     	stp	x9, xzr, [sp, #0x68]
10066be00:     	ldr	q0, [sp, #0x60]
10066be04:     	str	q0, [sp, #0x40]
10066be08:     	stp	xzr, xzr, [sp, #0x60]
10066be0c:     	cbz	x25, 0x10066be30 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x8c0>
10066be10:     	ldr	x8, [x25]
10066be14:     	subs	x8, x8, #0x1
10066be18:     	str	x8, [x25]
10066be1c:     	b.ne	0x10066be30 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x8c0>
10066be20:     	ldr	x8, [x25, #0x8]
10066be24:     	ldr	x8, [x8, #0x30]
10066be28:     	mov	x0, x25
10066be2c:     	blr	x8
10066be30:     	ldr	q0, [sp, #0x40]
10066be34:     	str	q0, [sp, #0x60]
10066be38:     	ldr	x8, [sp, #0x50]
10066be3c:     	str	x8, [sp, #0x70]
10066be40:     	mov	w1, #0x13               ; =19
10066be44:     	b	0x10066bf74 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xa04>
10066be48:     	ldr	q0, [x22, #0x60]
10066be4c:     	str	q0, [sp, #0x60]
10066be50:     	ldr	x8, [x22, #0x70]
10066be54:     	stp	xzr, xzr, [x22, #0x68]
10066be58:     	str	xzr, [x22, #0x60]
10066be5c:     	str	x8, [sp, #0x50]
10066be60:     	ldr	q0, [sp, #0x60]
10066be64:     	str	q0, [sp, #0x40]
10066be68:     	stp	xzr, xzr, [sp, #0x68]
10066be6c:     	str	xzr, [sp, #0x60]
10066be70:     	adrp	x26, 0x1025fb000 <__MergedGlobals.98+0x20>
10066be74:     	b	0x10066c4b4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xf44>
10066be78:     	ldr	x9, [x8, #0x70]
10066be7c:     	cbz	x9, 0x10066be94 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x924>
10066be80:     	ldr	x9, [x9]
10066be84:     	cbz	x9, 0x10066be94 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x924>
10066be88:     	mov	x0, x26
10066be8c:     	blr	x9
10066be90:     	b	0x10066beac <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x93c>
10066be94:     	ldr	x8, [x8, #0x68]
10066be98:     	cbz	x8, 0x10066beb4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x944>
10066be9c:     	ldr	x8, [x8]
10066bea0:     	cbz	x8, 0x10066beb4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x944>
10066bea4:     	mov	x0, x26
10066bea8:     	blr	x8
10066beac:     	cmp	x0, #0x0
10066beb0:     	b.le	0x10066c238 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xcc8>
10066beb4:     	ldr	x8, [x26]
10066beb8:     	subs	x8, x8, #0x1
10066bebc:     	str	x8, [x26]
10066bec0:     	b.ne	0x10066bed4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x964>
10066bec4:     	ldr	x8, [x26, #0x8]
10066bec8:     	ldr	x8, [x8, #0x30]
10066becc:     	mov	x0, x26
10066bed0:     	blr	x8
10066bed4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066bed8:     	ldr	x2, [x8, #0x650]
10066bedc:     	mov	x0, x22
10066bee0:     	mov	x1, x24
10066bee4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066bee8:     	cbz	x0, 0x10066bf54 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x9e4>
10066beec:     	mov	x26, x0
10066bef0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066bef4:     	ldr	x0, [x8, #0x658]
10066bef8:     	mov	x1, x26
10066befc:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
10066bf00:     	mov	x27, x0
10066bf04:     	ldr	x8, [x26]
10066bf08:     	subs	x8, x8, #0x1
10066bf0c:     	str	x8, [x26]
10066bf10:     	b.ne	0x10066bf24 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x9b4>
10066bf14:     	ldr	x8, [x26, #0x8]
10066bf18:     	ldr	x8, [x8, #0x30]
10066bf1c:     	mov	x0, x26
10066bf20:     	blr	x8
10066bf24:     	cmn	w27, #0x1
10066bf28:     	b.eq	0x10066bf54 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x9e4>
10066bf2c:     	cmp	w27, #0x1
10066bf30:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066bf34:     	ldr	x8, [x8, #0x3a0]
10066bf38:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066bf3c:     	ldr	x9, [x9, #0x380]
10066bf40:     	csel	x26, x8, x9, eq
10066bf44:     	ldr	x8, [x26]
10066bf48:     	add	x8, x8, #0x1
10066bf4c:     	str	x8, [x26]
10066bf50:     	b	0x10066b848 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x2d8>
10066bf54:     	ldr	q0, [x22, #0x60]
10066bf58:     	str	q0, [sp, #0x60]
10066bf5c:     	ldr	x8, [x22, #0x70]
10066bf60:     	str	x8, [sp, #0x70]
10066bf64:     	stp	xzr, xzr, [x22, #0x68]
10066bf68:     	str	xzr, [x22, #0x60]
10066bf6c:     	mov	w1, #0x12               ; =18
10066bf70:     	adrp	x26, 0x1025fb000 <__MergedGlobals.98+0x20>
10066bf74:     	ldr	x25, [sp, #0x70]
10066bf78:     	cbz	x25, 0x10066bfac <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xa3c>
10066bf7c:     	ldr	x8, [x25, #0x18]
10066bf80:     	cmp	x8, x23
10066bf84:     	b.eq	0x10066bfe8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xa78>
10066bf88:     	mov	x0, x23
10066bf8c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10066bf90:     	str	x25, [x0, #0x10]
10066bf94:     	ldr	x8, [x25]
10066bf98:     	add	x8, x8, #0x1
10066bf9c:     	str	x8, [x25]
10066bfa0:     	ldr	x8, [sp, #0x70]
10066bfa4:     	cbnz	x8, 0x10066bfbc <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xa4c>
10066bfa8:     	b	0x10066bfe4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xa74>
10066bfac:     	mov	x0, x23
10066bfb0:     	bl	0x102443930 <_MAKE_TRACEBACK>
10066bfb4:     	ldr	x8, [sp, #0x70]
10066bfb8:     	cbz	x8, 0x10066bfe4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xa74>
10066bfbc:     	ldr	x9, [x8]
10066bfc0:     	subs	x9, x9, #0x1
10066bfc4:     	str	x9, [x8]
10066bfc8:     	b.ne	0x10066bfe4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xa74>
10066bfcc:     	ldr	x9, [x8, #0x8]
10066bfd0:     	ldr	x9, [x9, #0x30]
10066bfd4:     	mov	x25, x0
10066bfd8:     	mov	x0, x8
10066bfdc:     	blr	x9
10066bfe0:     	mov	x0, x25
10066bfe4:     	str	x0, [sp, #0x70]
10066bfe8:     	stp	x19, x24, [sp, #0x10]
10066bfec:     	stp	x21, x20, [sp]
10066bff0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10066bff4:     	add	x1, x1, #0xc2b
10066bff8:     	mov	x0, x23
10066bffc:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10066c000:     	ldr	x0, [x26, #0x5b0]
10066c004:     	cmp	x23, x0
10066c008:     	b.ne	0x10066c02c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xabc>
10066c00c:     	ldr	x8, [x0]
10066c010:     	subs	x8, x8, #0x1
10066c014:     	str	x8, [x0]
10066c018:     	b.ne	0x10066c028 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xab8>
10066c01c:     	ldr	x8, [x0, #0x8]
10066c020:     	ldr	x8, [x8, #0x30]
10066c024:     	blr	x8
10066c028:     	str	xzr, [x26, #0x5b0]
10066c02c:     	ldr	x8, [x22, #0x38]
10066c030:     	ldr	x9, [x8, #0x8]
10066c034:     	ldp	x23, x9, [x9, #0x28]
10066c038:     	str	x9, [x8, #0x8]
10066c03c:     	mov	w8, #-0x1               ; =-1
10066c040:     	str	w8, [x23, #0x40]
10066c044:     	ldr	x0, [x23, #0x10]
10066c048:     	cbz	x0, 0x10066c060 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xaf0>
10066c04c:     	str	xzr, [x23, #0x10]
10066c050:     	ldr	x8, [x0]
10066c054:     	subs	x8, x8, #0x1
10066c058:     	str	x8, [x0]
10066c05c:     	b.eq	0x10066c218 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xca8>
10066c060:     	ldr	x8, [x23]
10066c064:     	subs	x8, x8, #0x1
10066c068:     	str	x8, [x23]
10066c06c:     	b.ne	0x10066c080 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xb10>
10066c070:     	ldr	x8, [x23, #0x8]
10066c074:     	ldr	x8, [x8, #0x30]
10066c078:     	mov	x0, x23
10066c07c:     	blr	x8
10066c080:     	str	xzr, [x23, #0x88]
10066c084:     	ldr	q0, [sp, #0x60]
10066c088:     	str	q0, [sp, #0x20]
10066c08c:     	ldr	x8, [sp, #0x70]
10066c090:     	str	x8, [sp, #0x30]
10066c094:     	stp	xzr, xzr, [sp, #0x60]
10066c098:     	str	xzr, [sp, #0x70]
10066c09c:     	cbz	x24, 0x10066c0c0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xb50>
10066c0a0:     	ldr	x8, [x24]
10066c0a4:     	subs	x8, x8, #0x1
10066c0a8:     	str	x8, [x24]
10066c0ac:     	b.ne	0x10066c0c0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xb50>
10066c0b0:     	ldr	x8, [x24, #0x8]
10066c0b4:     	ldr	x8, [x8, #0x30]
10066c0b8:     	mov	x0, x24
10066c0bc:     	blr	x8
10066c0c0:     	ldr	q0, [sp, #0x20]
10066c0c4:     	str	q0, [sp, #0x60]
10066c0c8:     	ldr	x8, [sp, #0x30]
10066c0cc:     	str	x8, [sp, #0x70]
10066c0d0:     	ldr	x8, [x21]
10066c0d4:     	subs	x8, x8, #0x1
10066c0d8:     	str	x8, [x21]
10066c0dc:     	b.eq	0x10066c1c4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xc54>
10066c0e0:     	ldr	x8, [x20]
10066c0e4:     	subs	x8, x8, #0x1
10066c0e8:     	str	x8, [x20]
10066c0ec:     	b.eq	0x10066c1e4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xc74>
10066c0f0:     	ldr	x8, [x19]
10066c0f4:     	subs	x8, x8, #0x1
10066c0f8:     	str	x8, [x19]
10066c0fc:     	b.eq	0x10066c204 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xc94>
10066c100:     	ldr	x8, [sp, #0x70]
10066c104:     	ldp	x0, x20, [x22, #0x60]
10066c108:     	ldr	x19, [x22, #0x70]
10066c10c:     	ldr	q0, [sp, #0x60]
10066c110:     	str	q0, [x22, #0x60]
10066c114:     	str	x8, [x22, #0x70]
10066c118:     	cbz	x0, 0x10066c138 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xbc8>
10066c11c:     	ldr	x8, [x0]
10066c120:     	subs	x8, x8, #0x1
10066c124:     	str	x8, [x0]
10066c128:     	b.ne	0x10066c138 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xbc8>
10066c12c:     	ldr	x8, [x0, #0x8]
10066c130:     	ldr	x8, [x8, #0x30]
10066c134:     	blr	x8
10066c138:     	cbz	x20, 0x10066c15c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xbec>
10066c13c:     	ldr	x8, [x20]
10066c140:     	subs	x8, x8, #0x1
10066c144:     	str	x8, [x20]
10066c148:     	b.ne	0x10066c15c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xbec>
10066c14c:     	ldr	x8, [x20, #0x8]
10066c150:     	ldr	x8, [x8, #0x30]
10066c154:     	mov	x0, x20
10066c158:     	blr	x8
10066c15c:     	mov	x0, #0x0                ; =0
10066c160:     	cbz	x19, 0x10066c18c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xc1c>
10066c164:     	ldr	x8, [x19]
10066c168:     	subs	x8, x8, #0x1
10066c16c:     	str	x8, [x19]
10066c170:     	b.ne	0x10066c18c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xc1c>
10066c174:     	ldr	x8, [x19, #0x8]
10066c178:     	ldr	x8, [x8, #0x30]
10066c17c:     	mov	x20, x0
10066c180:     	mov	x0, x19
10066c184:     	blr	x8
10066c188:     	mov	x0, x20
10066c18c:     	ldur	x8, [x29, #-0x60]
10066c190:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066c194:     	ldr	x9, [x9, #0x10]
10066c198:     	ldr	x9, [x9]
10066c19c:     	cmp	x9, x8
10066c1a0:     	b.ne	0x10066c500 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xf90>
10066c1a4:     	ldp	x29, x30, [sp, #0x100]
10066c1a8:     	ldp	x20, x19, [sp, #0xf0]
10066c1ac:     	ldp	x22, x21, [sp, #0xe0]
10066c1b0:     	ldp	x24, x23, [sp, #0xd0]
10066c1b4:     	ldp	x26, x25, [sp, #0xc0]
10066c1b8:     	ldp	x28, x27, [sp, #0xb0]
10066c1bc:     	add	sp, sp, #0x110
10066c1c0:     	ret
10066c1c4:     	ldr	x8, [x21, #0x8]
10066c1c8:     	ldr	x8, [x8, #0x30]
10066c1cc:     	mov	x0, x21
10066c1d0:     	blr	x8
10066c1d4:     	ldr	x8, [x20]
10066c1d8:     	subs	x8, x8, #0x1
10066c1dc:     	str	x8, [x20]
10066c1e0:     	b.ne	0x10066c0f0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xb80>
10066c1e4:     	ldr	x8, [x20, #0x8]
10066c1e8:     	ldr	x8, [x8, #0x30]
10066c1ec:     	mov	x0, x20
10066c1f0:     	blr	x8
10066c1f4:     	ldr	x8, [x19]
10066c1f8:     	subs	x8, x8, #0x1
10066c1fc:     	str	x8, [x19]
10066c200:     	b.ne	0x10066c100 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xb90>
10066c204:     	ldr	x8, [x19, #0x8]
10066c208:     	ldr	x8, [x8, #0x30]
10066c20c:     	mov	x0, x19
10066c210:     	blr	x8
10066c214:     	b	0x10066c100 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xb90>
10066c218:     	ldr	x8, [x0, #0x8]
10066c21c:     	ldr	x8, [x8, #0x30]
10066c220:     	blr	x8
10066c224:     	ldr	x8, [x23]
10066c228:     	subs	x8, x8, #0x1
10066c22c:     	str	x8, [x23]
10066c230:     	b.ne	0x10066c080 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xb10>
10066c234:     	b	0x10066c070 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xb00>
10066c238:     	cbnz	x0, 0x10066b980 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x410>
10066c23c:     	b	0x10066b848 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x2d8>
10066c240:     	ldr	q0, [x22, #0x60]
10066c244:     	str	q0, [sp, #0x60]
10066c248:     	ldr	x8, [x22, #0x70]
10066c24c:     	str	x8, [sp, #0x70]
10066c250:     	stp	xzr, xzr, [x22, #0x68]
10066c254:     	str	xzr, [x22, #0x60]
10066c258:     	ldr	x8, [x25]
10066c25c:     	subs	x8, x8, #0x1
10066c260:     	str	x8, [x25]
10066c264:     	b.ne	0x10066c278 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xd08>
10066c268:     	ldr	x8, [x25, #0x8]
10066c26c:     	ldr	x8, [x8, #0x30]
10066c270:     	mov	x0, x25
10066c274:     	blr	x8
10066c278:     	mov	x25, #0x0               ; =0
10066c27c:     	ldr	q0, [sp, #0x60]
10066c280:     	str	q0, [sp, #0x40]
10066c284:     	ldr	x8, [sp, #0x70]
10066c288:     	str	x8, [sp, #0x50]
10066c28c:     	stp	xzr, xzr, [sp, #0x68]
10066c290:     	str	xzr, [sp, #0x60]
10066c294:     	b	0x10066c310 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xda0>
10066c298:     	mov	x25, #0x0               ; =0
10066c29c:     	ldr	q0, [sp, #0x60]
10066c2a0:     	str	q0, [sp, #0x80]
10066c2a4:     	ldr	x8, [sp, #0x70]
10066c2a8:     	str	x8, [sp, #0x90]
10066c2ac:     	stp	xzr, xzr, [sp, #0x68]
10066c2b0:     	str	xzr, [sp, #0x60]
10066c2b4:     	ldr	x8, [x27]
10066c2b8:     	subs	x8, x8, #0x1
10066c2bc:     	str	x8, [x27]
10066c2c0:     	b.ne	0x10066c2d4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xd64>
10066c2c4:     	ldr	x8, [x27, #0x8]
10066c2c8:     	ldr	x8, [x8, #0x30]
10066c2cc:     	mov	x0, x27
10066c2d0:     	blr	x8
10066c2d4:     	ldr	q0, [sp, #0x80]
10066c2d8:     	str	q0, [sp, #0x40]
10066c2dc:     	ldr	x8, [sp, #0x90]
10066c2e0:     	str	x8, [sp, #0x50]
10066c2e4:     	stp	xzr, xzr, [sp, #0x68]
10066c2e8:     	str	xzr, [sp, #0x60]
10066c2ec:     	cbz	x26, 0x10066c310 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xda0>
10066c2f0:     	ldr	x8, [x26]
10066c2f4:     	subs	x8, x8, #0x1
10066c2f8:     	str	x8, [x26]
10066c2fc:     	b.ne	0x10066c310 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xda0>
10066c300:     	ldr	x8, [x26, #0x8]
10066c304:     	ldr	x8, [x8, #0x30]
10066c308:     	mov	x0, x26
10066c30c:     	blr	x8
10066c310:     	cbz	x25, 0x10066c334 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xdc4>
10066c314:     	ldr	x8, [x25]
10066c318:     	subs	x8, x8, #0x1
10066c31c:     	str	x8, [x25]
10066c320:     	b.ne	0x10066c334 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xdc4>
10066c324:     	ldr	x8, [x25, #0x8]
10066c328:     	ldr	x8, [x8, #0x30]
10066c32c:     	mov	x0, x25
10066c330:     	blr	x8
10066c334:     	ldr	q0, [sp, #0x40]
10066c338:     	str	q0, [sp, #0x60]
10066c33c:     	ldr	x8, [sp, #0x50]
10066c340:     	str	x8, [sp, #0x70]
10066c344:     	mov	w1, #0x14               ; =20
10066c348:     	b	0x10066bf70 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xa00>
10066c34c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066c350:     	ldr	x2, [x8, #0x618]
10066c354:     	add	x1, sp, #0x60
10066c358:     	mov	x0, x22
10066c35c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10066c360:     	mov	x24, #0x0               ; =0
10066c364:     	mov	w1, #0x11               ; =17
10066c368:     	b	0x10066bf74 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xa04>
10066c36c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066c370:     	ldr	x2, [x8, #0x630]
10066c374:     	add	x1, sp, #0x60
10066c378:     	mov	x0, x22
10066c37c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10066c380:     	mov	w1, #0x12               ; =18
10066c384:     	b	0x10066bf74 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xa04>
10066c388:     	ldr	q0, [x22, #0x60]
10066c38c:     	str	q0, [sp, #0x60]
10066c390:     	ldr	x8, [x22, #0x70]
10066c394:     	stp	xzr, xzr, [x22, #0x68]
10066c398:     	str	xzr, [x22, #0x60]
10066c39c:     	str	x8, [sp, #0x50]
10066c3a0:     	ldr	q0, [sp, #0x60]
10066c3a4:     	str	q0, [sp, #0x40]
10066c3a8:     	stp	xzr, xzr, [sp, #0x68]
10066c3ac:     	str	xzr, [sp, #0x60]
10066c3b0:     	ldr	x8, [x26]
10066c3b4:     	subs	x8, x8, #0x1
10066c3b8:     	str	x8, [x26]
10066c3bc:     	b.ne	0x10066c310 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xda0>
10066c3c0:     	b	0x10066c300 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xd90>
10066c3c4:     	ldr	q0, [x22, #0x60]
10066c3c8:     	str	q0, [sp, #0x60]
10066c3cc:     	ldr	x8, [x22, #0x70]
10066c3d0:     	str	x8, [sp, #0x70]
10066c3d4:     	stp	xzr, xzr, [x22, #0x68]
10066c3d8:     	str	xzr, [x22, #0x60]
10066c3dc:     	b	0x10066c27c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xd0c>
10066c3e0:     	ldr	x8, [x24, #0x8]
10066c3e4:     	ldr	x8, [x8, #0x30]
10066c3e8:     	mov	x0, x24
10066c3ec:     	blr	x8
10066c3f0:     	ldr	x8, [x21]
10066c3f4:     	subs	x8, x8, #0x1
10066c3f8:     	str	x8, [x21]
10066c3fc:     	b.ne	0x10066bdc0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x850>
10066c400:     	ldr	x8, [x21, #0x8]
10066c404:     	ldr	x8, [x8, #0x30]
10066c408:     	mov	x0, x21
10066c40c:     	blr	x8
10066c410:     	ldr	x8, [x20]
10066c414:     	subs	x8, x8, #0x1
10066c418:     	str	x8, [x20]
10066c41c:     	b.ne	0x10066bdd0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x860>
10066c420:     	ldr	x8, [x20, #0x8]
10066c424:     	ldr	x8, [x8, #0x30]
10066c428:     	mov	x0, x20
10066c42c:     	blr	x8
10066c430:     	b	0x10066bdd0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x860>
10066c434:     	add	x1, sp, #0x60
10066c438:     	add	x2, sp, #0x80
10066c43c:     	mov	x0, x22
10066c440:     	bl	0x102492e84 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__.cold.2>
10066c444:     	b	0x10066c458 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xee8>
10066c448:     	add	x1, sp, #0x60
10066c44c:     	add	x2, sp, #0x80
10066c450:     	mov	x0, x22
10066c454:     	bl	0x102492e04 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__.cold.1>
10066c458:     	ldr	x25, [sp, #0x80]
10066c45c:     	ldr	q0, [sp, #0x60]
10066c460:     	str	q0, [sp, #0x80]
10066c464:     	ldr	x8, [sp, #0x70]
10066c468:     	str	x8, [sp, #0x90]
10066c46c:     	stp	xzr, xzr, [sp, #0x68]
10066c470:     	str	xzr, [sp, #0x60]
10066c474:     	ldr	x8, [x26]
10066c478:     	subs	x8, x8, #0x1
10066c47c:     	str	x8, [x26]
10066c480:     	b.ne	0x10066c494 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xf24>
10066c484:     	ldr	x8, [x26, #0x8]
10066c488:     	ldr	x8, [x8, #0x30]
10066c48c:     	mov	x0, x26
10066c490:     	blr	x8
10066c494:     	ldr	q0, [sp, #0x80]
10066c498:     	str	q0, [sp, #0x40]
10066c49c:     	ldr	x8, [sp, #0x90]
10066c4a0:     	str	x8, [sp, #0x50]
10066c4a4:     	stp	xzr, xzr, [sp, #0x68]
10066c4a8:     	str	xzr, [sp, #0x60]
10066c4ac:     	adrp	x26, 0x1025fb000 <__MergedGlobals.98+0x20>
10066c4b0:     	cbz	x27, 0x10066be0c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x89c>
10066c4b4:     	ldr	x8, [x27]
10066c4b8:     	subs	x8, x8, #0x1
10066c4bc:     	str	x8, [x27]
10066c4c0:     	b.ne	0x10066be0c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x89c>
10066c4c4:     	ldr	x8, [x27, #0x8]
10066c4c8:     	ldr	x8, [x8, #0x30]
10066c4cc:     	mov	x0, x27
10066c4d0:     	blr	x8
10066c4d4:     	b	0x10066be0c <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0x89c>
10066c4d8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066c4dc:     	ldr	x2, [x8, #0x690]
10066c4e0:     	add	x1, sp, #0x60
10066c4e4:     	mov	x0, x22
10066c4e8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10066c4ec:     	ldr	x8, [x25]
10066c4f0:     	subs	x8, x8, #0x1
10066c4f4:     	str	x8, [x25]
10066c4f8:     	b.ne	0x10066c278 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xd08>
10066c4fc:     	b	0x10066c268 <_impl_backend$services$canvas_collaboration$authority_client$$$function__1___init__+0xcf8>
10066c500:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

000000010066ccec <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request>:
10066ccec:     	stp	x28, x27, [sp, #-0x60]!
10066ccf0:     	stp	x26, x25, [sp, #0x10]
10066ccf4:     	stp	x24, x23, [sp, #0x20]
10066ccf8:     	stp	x22, x21, [sp, #0x30]
10066ccfc:     	stp	x20, x19, [sp, #0x40]
10066cd00:     	stp	x29, x30, [sp, #0x50]
10066cd04:     	add	x29, sp, #0x50
10066cd08:     	sub	sp, sp, #0x200
10066cd0c:     	mov	x23, x0
10066cd10:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066cd14:     	ldr	x8, [x8, #0x10]
10066cd18:     	ldr	x8, [x8]
10066cd1c:     	stur	x8, [x29, #-0x60]
10066cd20:     	ldp	x27, x21, [x2]
10066cd24:     	ldp	x25, x19, [x2, #0x10]
10066cd28:     	stp	xzr, xzr, [x29, #-0xc0]
10066cd2c:     	stur	xzr, [x29, #-0xb0]
10066cd30:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066cd34:     	ldr	x24, [x8, #0x5d0]
10066cd38:     	cbz	x24, 0x10066cd78 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x8c>
10066cd3c:     	ldr	x8, [x24]
10066cd40:     	cmp	x8, #0x2
10066cd44:     	b.lt	0x10066cd54 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x68>
10066cd48:     	sub	x8, x8, #0x1
10066cd4c:     	str	x8, [x24]
10066cd50:     	b	0x10066cd78 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x8c>
10066cd54:     	ldr	x9, [x24, #0x10]
10066cd58:     	cbz	x9, 0x10066cda0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xb4>
10066cd5c:     	subs	x8, x8, #0x1
10066cd60:     	str	x8, [x24]
10066cd64:     	b.ne	0x10066cd78 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x8c>
10066cd68:     	ldr	x8, [x24, #0x8]
10066cd6c:     	ldr	x8, [x8, #0x30]
10066cd70:     	mov	x0, x24
10066cd74:     	blr	x8
10066cd78:     	adrp	x20, 0x1025fb000 <__MergedGlobals.98+0x20>
10066cd7c:     	add	x20, x20, #0x590
10066cd80:     	ldr	x1, [x20]
10066cd84:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10066cd88:     	ldr	x2, [x8, #0x8e0]
10066cd8c:     	mov	x0, x23
10066cd90:     	mov	w3, #0x50               ; =80
10066cd94:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10066cd98:     	mov	x24, x0
10066cd9c:     	str	x0, [x20, #0x40]
10066cda0:     	ldr	x9, [x23, #0x38]
10066cda4:     	add	x10, x24, #0x58
10066cda8:     	ldr	x8, [x9, #0x8]
10066cdac:     	str	x8, [x24, #0x88]
10066cdb0:     	str	x10, [x9, #0x8]
10066cdb4:     	cbz	x8, 0x10066ce00 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x114>
10066cdb8:     	ldrb	w9, [x8, #0x45]
10066cdbc:     	cmp	w9, #0x1
10066cdc0:     	b.eq	0x10066cde0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xf4>
10066cdc4:     	ldr	x9, [x8, #0x38]
10066cdc8:     	ldr	x10, [x8, #0x20]
10066cdcc:     	ldrsw	x11, [x10, #0xa8]
10066cdd0:     	add	x10, x10, x11, lsl #1
10066cdd4:     	add	x10, x10, #0xb8
10066cdd8:     	cmp	x9, x10
10066cddc:     	b.lo	0x10066ce00 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x114>
10066cde0:     	ldr	x9, [x24, #0x80]
10066cde4:     	cbz	x9, 0x10066ce00 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x114>
10066cde8:     	ldr	x8, [x8, #0x28]
10066cdec:     	str	x8, [x9, #0x10]
10066cdf0:     	cbz	x8, 0x10066ce00 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x114>
10066cdf4:     	ldr	x9, [x8]
10066cdf8:     	add	x9, x9, #0x1
10066cdfc:     	str	x9, [x8]
10066ce00:     	str	wzr, [x24, #0x40]
10066ce04:     	ldr	x8, [x24]
10066ce08:     	add	x8, x8, #0x1
10066ce0c:     	str	x8, [x24]
10066ce10:     	bl	0x10066c628 <_module_var_accessor_backend$services$canvas_collaboration$authority_client$require>
10066ce14:     	stp	x25, x21, [sp, #0x78]
10066ce18:     	str	x27, [sp, #0x88]
10066ce1c:     	cbz	x0, 0x10066deac <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x11c0>
10066ce20:     	mov	x20, x0
10066ce24:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066ce28:     	ldr	x0, [x8, #0x6b0]
10066ce2c:     	mov	x1, x21
10066ce30:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
10066ce34:     	cmp	w0, #0x1
10066ce38:     	b.eq	0x10066ce5c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x170>
10066ce3c:     	cmn	w0, #0x1
10066ce40:     	b.eq	0x10066cfd8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x2ec>
10066ce44:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066ce48:     	ldr	x22, [x22, #0x380]
10066ce4c:     	ldr	x8, [x22]
10066ce50:     	add	x8, x8, #0x1
10066ce54:     	str	x8, [x22]
10066ce58:     	b	0x10066cf00 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x214>
10066ce5c:     	mov	x0, x25
10066ce60:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
10066ce64:     	mov	x26, x0
10066ce68:     	cbz	x0, 0x10066ceb8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1cc>
10066ce6c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066ce70:     	ldr	x0, [x8, #0x6b8]
10066ce74:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
10066ce78:     	mov	x25, x0
10066ce7c:     	mov	x0, x26
10066ce80:     	mov	x1, x25
10066ce84:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
10066ce88:     	mov	x22, x0
10066ce8c:     	ldr	x8, [x26]
10066ce90:     	subs	x8, x8, #0x1
10066ce94:     	str	x8, [x26]
10066ce98:     	b.eq	0x10066cec8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1dc>
10066ce9c:     	ldr	x8, [x25]
10066cea0:     	subs	x8, x8, #0x1
10066cea4:     	str	x8, [x25]
10066cea8:     	b.eq	0x10066cee8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1fc>
10066ceac:     	ldr	x25, [sp, #0x78]
10066ceb0:     	cbnz	x22, 0x10066cf00 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x214>
10066ceb4:     	b	0x10066cfdc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x2f0>
10066ceb8:     	mov	x22, #0x0               ; =0
10066cebc:     	mov	x28, #0x0               ; =0
10066cec0:     	mov	x27, #0x0               ; =0
10066cec4:     	b	0x10066cfe8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x2fc>
10066cec8:     	ldr	x8, [x26, #0x8]
10066cecc:     	ldr	x8, [x8, #0x30]
10066ced0:     	mov	x0, x26
10066ced4:     	blr	x8
10066ced8:     	ldr	x8, [x25]
10066cedc:     	subs	x8, x8, #0x1
10066cee0:     	str	x8, [x25]
10066cee4:     	b.ne	0x10066ceac <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1c0>
10066cee8:     	ldr	x8, [x25, #0x8]
10066ceec:     	ldr	x8, [x8, #0x30]
10066cef0:     	mov	x0, x25
10066cef4:     	blr	x8
10066cef8:     	ldr	x25, [sp, #0x78]
10066cefc:     	cbz	x22, 0x10066cfdc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x2f0>
10066cf00:     	mov	w8, #0x17               ; =23
10066cf04:     	str	w8, [x24, #0x28]
10066cf08:     	stur	x22, [x29, #-0xa0]
10066cf0c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066cf10:     	add	x8, x8, #0x6c0
10066cf14:     	ldr	q0, [x8]
10066cf18:     	stur	q0, [x29, #-0x98]
10066cf1c:     	sub	x2, x29, #0xa0
10066cf20:     	mov	x0, x23
10066cf24:     	mov	x1, x20
10066cf28:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10066cf2c:     	ldr	x8, [x22]
10066cf30:     	subs	x8, x8, #0x1
10066cf34:     	str	x8, [x22]
10066cf38:     	b.eq	0x10066cfbc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x2d0>
10066cf3c:     	cbz	x0, 0x10066cfd8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x2ec>
10066cf40:     	ldr	x8, [x0]
10066cf44:     	subs	x8, x8, #0x1
10066cf48:     	str	x8, [x0]
10066cf4c:     	b.ne	0x10066cf5c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x270>
10066cf50:     	ldr	x8, [x0, #0x8]
10066cf54:     	ldr	x8, [x8, #0x30]
10066cf58:     	blr	x8
10066cf5c:     	bl	0x10066edec <_module_var_accessor_backend$services$canvas_collaboration$authority_client$json>
10066cf60:     	cbz	x0, 0x10066e094 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x13a8>
10066cf64:     	mov	x1, x0
10066cf68:     	mov	w8, #0x18               ; =24
10066cf6c:     	str	w8, [x24, #0x28]
10066cf70:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066cf74:     	ldr	x2, [x8, #0x6d8]
10066cf78:     	mov	x0, x23
10066cf7c:     	mov	x3, x25
10066cf80:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10066cf84:     	mov	x22, x0
10066cf88:     	cbz	x0, 0x10066d274 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x588>
10066cf8c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066cf90:     	ldr	x2, [x8, #0x6e0]
10066cf94:     	mov	x0, x23
10066cf98:     	mov	x1, x22
10066cf9c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066cfa0:     	mov	x20, x0
10066cfa4:     	ldr	x8, [x22]
10066cfa8:     	subs	x8, x8, #0x1
10066cfac:     	str	x8, [x22]
10066cfb0:     	b.eq	0x10066d00c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x320>
10066cfb4:     	cbnz	x20, 0x10066d020 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x334>
10066cfb8:     	b	0x10066d270 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x584>
10066cfbc:     	ldr	x8, [x22, #0x8]
10066cfc0:     	ldr	x8, [x8, #0x30]
10066cfc4:     	mov	x20, x0
10066cfc8:     	mov	x0, x22
10066cfcc:     	blr	x8
10066cfd0:     	mov	x0, x20
10066cfd4:     	cbnz	x20, 0x10066cf40 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x254>
10066cfd8:     	mov	x22, #0x0               ; =0
10066cfdc:     	mov	x28, #0x0               ; =0
10066cfe0:     	mov	x27, #0x0               ; =0
10066cfe4:     	mov	x26, #0x0               ; =0
10066cfe8:     	mov	x9, #0x0                ; =0
10066cfec:     	ldr	q0, [x23, #0x60]
10066cff0:     	stur	q0, [x29, #-0xc0]
10066cff4:     	ldr	x8, [x23, #0x70]
10066cff8:     	stur	x8, [x29, #-0xb0]
10066cffc:     	stp	xzr, xzr, [x23, #0x68]
10066d000:     	str	xzr, [x23, #0x60]
10066d004:     	mov	w20, #0x17              ; =23
10066d008:     	b	0x10066dae4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xdf8>
10066d00c:     	ldr	x8, [x22, #0x8]
10066d010:     	ldr	x8, [x8, #0x30]
10066d014:     	mov	x0, x22
10066d018:     	blr	x8
10066d01c:     	cbz	x20, 0x10066d270 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x584>
10066d020:     	mov	w8, #0x18               ; =24
10066d024:     	str	w8, [x24, #0x28]
10066d028:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066d02c:     	ldr	x2, [x8, #0x6e8]
10066d030:     	mov	x0, x23
10066d034:     	mov	x1, x20
10066d038:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10066d03c:     	ldr	x8, [x20]
10066d040:     	subs	x8, x8, #0x1
10066d044:     	str	x8, [x20]
10066d048:     	str	x0, [sp, #0x70]
10066d04c:     	b.ne	0x10066d064 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x378>
10066d050:     	ldr	x8, [x20, #0x8]
10066d054:     	ldr	x8, [x8, #0x30]
10066d058:     	mov	x0, x20
10066d05c:     	blr	x8
10066d060:     	ldr	x0, [sp, #0x70]
10066d064:     	cbz	x0, 0x10066d270 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x584>
10066d068:     	bl	0x10066c504 <_module_var_accessor_backend$services$canvas_collaboration$authority_client$urllib>
10066d06c:     	cbz	x0, 0x10066e90c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1c20>
10066d070:     	mov	x1, x0
10066d074:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066d078:     	ldr	x2, [x8, #0x6f0]
10066d07c:     	mov	x0, x23
10066d080:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066d084:     	mov	x22, x0
10066d088:     	cbz	x0, 0x10066d2a8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x5bc>
10066d08c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066d090:     	ldr	x2, [x8, #0x6f8]
10066d094:     	mov	x0, x23
10066d098:     	mov	x1, x22
10066d09c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066d0a0:     	mov	x20, x0
10066d0a4:     	ldr	x8, [x22]
10066d0a8:     	subs	x8, x8, #0x1
10066d0ac:     	str	x8, [x22]
10066d0b0:     	b.ne	0x10066d0c4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x3d8>
10066d0b4:     	ldr	x8, [x22, #0x8]
10066d0b8:     	ldr	x8, [x8, #0x30]
10066d0bc:     	mov	x0, x22
10066d0c0:     	blr	x8
10066d0c4:     	cbz	x20, 0x10066d2a4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x5b8>
10066d0c8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066d0cc:     	ldr	x2, [x8, #0x680]
10066d0d0:     	mov	x0, x23
10066d0d4:     	mov	x1, x27
10066d0d8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066d0dc:     	cbz	x0, 0x10066d30c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x620>
10066d0e0:     	mov	x22, x0
10066d0e4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066d0e8:     	ldr	x1, [x8, #0x700]
10066d0ec:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
10066d0f0:     	mov	x26, x0
10066d0f4:     	ldr	x8, [x22]
10066d0f8:     	subs	x8, x8, #0x1
10066d0fc:     	str	x8, [x22]
10066d100:     	b.ne	0x10066d114 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x428>
10066d104:     	ldr	x8, [x22, #0x8]
10066d108:     	ldr	x8, [x8, #0x30]
10066d10c:     	mov	x0, x22
10066d110:     	blr	x8
10066d114:     	cbz	x26, 0x10066d2d0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x5e4>
10066d118:     	mov	x0, x26
10066d11c:     	mov	x1, x21
10066d120:     	bl	0x1024238a0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_OBJECT>
10066d124:     	mov	x22, x0
10066d128:     	ldr	x8, [x26]
10066d12c:     	subs	x8, x8, #0x1
10066d130:     	str	x8, [x26]
10066d134:     	b.ne	0x10066d148 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x45c>
10066d138:     	ldr	x8, [x26, #0x8]
10066d13c:     	ldr	x8, [x8, #0x30]
10066d140:     	mov	x0, x26
10066d144:     	blr	x8
10066d148:     	cbz	x22, 0x10066d2d0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x5e4>
10066d14c:     	adrp	x25, 0x1025fb000 <__MergedGlobals.98+0x20>
10066d150:     	add	x25, x25, #0x708
10066d154:     	ldp	x26, x28, [x25]
10066d158:     	mov	w0, #0x2                ; =2
10066d15c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10066d160:     	mov	x27, x0
10066d164:     	mov	x1, x26
10066d168:     	mov	x2, x28
10066d16c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10066d170:     	ldp	x28, x0, [x25, #0x10]
10066d174:     	mov	x1, x19
10066d178:     	bl	0x102423708 <_BINARY_OPERATION_ADD_OBJECT_UNICODE_OBJECT>
10066d17c:     	cbz	x0, 0x10066d364 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x678>
10066d180:     	mov	x26, x0
10066d184:     	mov	x0, x27
10066d188:     	mov	x1, x28
10066d18c:     	mov	x2, x26
10066d190:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10066d194:     	ldr	x8, [x26]
10066d198:     	subs	x8, x8, #0x1
10066d19c:     	str	x8, [x26]
10066d1a0:     	b.ne	0x10066d1b4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x4c8>
10066d1a4:     	ldr	x8, [x26, #0x8]
10066d1a8:     	ldr	x8, [x8, #0x30]
10066d1ac:     	mov	x0, x26
10066d1b0:     	blr	x8
10066d1b4:     	mov	w8, #0x19               ; =25
10066d1b8:     	str	w8, [x24, #0x28]
10066d1bc:     	ldr	x8, [sp, #0x70]
10066d1c0:     	stp	x22, x8, [x29, #-0xa0]
10066d1c4:     	stur	x27, [x29, #-0x90]
10066d1c8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066d1cc:     	add	x8, x8, #0x728
10066d1d0:     	ldp	x9, x4, [x8]
10066d1d4:     	sub	x2, x29, #0xa0
10066d1d8:     	add	x3, x9, #0x18
10066d1dc:     	mov	x0, x23
10066d1e0:     	mov	x1, x20
10066d1e4:     	bl	0x10241c73c <_CALL_FUNCTION_WITH_ARGS3_KW_SPLIT>
10066d1e8:     	mov	x26, x0
10066d1ec:     	ldr	x8, [x20]
10066d1f0:     	subs	x8, x8, #0x1
10066d1f4:     	str	x8, [x20]
10066d1f8:     	b.eq	0x10066d3b0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x6c4>
10066d1fc:     	ldr	x8, [x22]
10066d200:     	subs	x8, x8, #0x1
10066d204:     	str	x8, [x22]
10066d208:     	ldr	x9, [sp, #0x70]
10066d20c:     	b.eq	0x10066d3d4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x6e8>
10066d210:     	ldr	x8, [x27]
10066d214:     	subs	x8, x8, #0x1
10066d218:     	str	x8, [x27]
10066d21c:     	b.eq	0x10066d3f8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x70c>
10066d220:     	cbz	x26, 0x10066d410 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x724>
10066d224:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10066d228:     	ldr	x0, [x8, #0x8e8]
10066d22c:     	ldr	x20, [x0, #0x20]
10066d230:     	ldrb	w8, [x20, #0xa]
10066d234:     	cbz	w8, 0x10066ebc4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1ed8>
10066d238:     	ldr	w8, [x20, #0xc]
10066d23c:     	cbnz	w8, 0x10066d254 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x568>
10066d240:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10066d244:     	ldr	w8, [x9, #0x684]
10066d248:     	add	w10, w8, #0x1
10066d24c:     	str	w10, [x9, #0x684]
10066d250:     	str	w8, [x20, #0xc]
10066d254:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10066d258:     	ldr	w10, [x9, #0x698]
10066d25c:     	cmp	w8, w10
10066d260:     	b.ne	0x10066d43c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x750>
10066d264:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066d268:     	ldr	x0, [x8, #0x5e0]
10066d26c:     	b	0x10066d45c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x770>
10066d270:     	mov	x22, #0x0               ; =0
10066d274:     	mov	x28, #0x0               ; =0
10066d278:     	mov	x27, #0x0               ; =0
10066d27c:     	mov	x26, #0x0               ; =0
10066d280:     	mov	x9, #0x0                ; =0
10066d284:     	ldr	q0, [x23, #0x60]
10066d288:     	stur	q0, [x29, #-0xc0]
10066d28c:     	ldr	x8, [x23, #0x70]
10066d290:     	stur	x8, [x29, #-0xb0]
10066d294:     	stp	xzr, xzr, [x23, #0x68]
10066d298:     	str	xzr, [x23, #0x60]
10066d29c:     	mov	w20, #0x18              ; =24
10066d2a0:     	b	0x10066dae4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xdf8>
10066d2a4:     	mov	x22, #0x0               ; =0
10066d2a8:     	mov	x28, #0x0               ; =0
10066d2ac:     	mov	x27, #0x0               ; =0
10066d2b0:     	mov	x26, #0x0               ; =0
10066d2b4:     	ldr	q0, [x23, #0x60]
10066d2b8:     	stur	q0, [x29, #-0xc0]
10066d2bc:     	ldr	x8, [x23, #0x70]
10066d2c0:     	stur	x8, [x29, #-0xb0]
10066d2c4:     	stp	xzr, xzr, [x23, #0x68]
10066d2c8:     	str	xzr, [x23, #0x60]
10066d2cc:     	b	0x10066dadc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xdf0>
10066d2d0:     	ldr	q0, [x23, #0x60]
10066d2d4:     	stur	q0, [x29, #-0xc0]
10066d2d8:     	ldr	x8, [x23, #0x70]
10066d2dc:     	stur	x8, [x29, #-0xb0]
10066d2e0:     	stp	xzr, xzr, [x23, #0x68]
10066d2e4:     	str	xzr, [x23, #0x60]
10066d2e8:     	ldr	x8, [x20]
10066d2ec:     	subs	x8, x8, #0x1
10066d2f0:     	str	x8, [x20]
10066d2f4:     	b.ne	0x10066dacc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xde0>
10066d2f8:     	ldr	x8, [x20, #0x8]
10066d2fc:     	ldr	x8, [x8, #0x30]
10066d300:     	mov	x0, x20
10066d304:     	blr	x8
10066d308:     	b	0x10066dacc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xde0>
10066d30c:     	ldr	q0, [x23, #0x60]
10066d310:     	stur	q0, [x29, #-0xc0]
10066d314:     	ldr	x8, [x23, #0x70]
10066d318:     	stur	x8, [x29, #-0xb0]
10066d31c:     	stp	xzr, xzr, [x23, #0x68]
10066d320:     	str	xzr, [x23, #0x60]
10066d324:     	ldr	x8, [x20]
10066d328:     	subs	x8, x8, #0x1
10066d32c:     	str	x8, [x20]
10066d330:     	ldr	x9, [sp, #0x70]
10066d334:     	b.ne	0x10066d34c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x660>
10066d338:     	ldr	x8, [x20, #0x8]
10066d33c:     	ldr	x8, [x8, #0x30]
10066d340:     	mov	x0, x20
10066d344:     	blr	x8
10066d348:     	ldr	x9, [sp, #0x70]
10066d34c:     	mov	x22, #0x0               ; =0
10066d350:     	mov	x28, #0x0               ; =0
10066d354:     	mov	x27, #0x0               ; =0
10066d358:     	mov	x26, #0x0               ; =0
10066d35c:     	mov	w20, #0x19              ; =25
10066d360:     	b	0x10066dae4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xdf8>
10066d364:     	ldr	q0, [x23, #0x60]
10066d368:     	stur	q0, [x29, #-0xc0]
10066d36c:     	ldr	x8, [x23, #0x70]
10066d370:     	stur	x8, [x29, #-0xb0]
10066d374:     	stp	xzr, xzr, [x23, #0x68]
10066d378:     	str	xzr, [x23, #0x60]
10066d37c:     	ldr	x8, [x20]
10066d380:     	subs	x8, x8, #0x1
10066d384:     	str	x8, [x20]
10066d388:     	b.eq	0x10066da8c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xda0>
10066d38c:     	ldr	x8, [x22]
10066d390:     	subs	x8, x8, #0x1
10066d394:     	str	x8, [x22]
10066d398:     	b.eq	0x10066daac <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xdc0>
10066d39c:     	ldr	x8, [x27]
10066d3a0:     	subs	x8, x8, #0x1
10066d3a4:     	str	x8, [x27]
10066d3a8:     	b.ne	0x10066dacc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xde0>
10066d3ac:     	b	0x10066de9c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x11b0>
10066d3b0:     	ldr	x8, [x20, #0x8]
10066d3b4:     	ldr	x8, [x8, #0x30]
10066d3b8:     	mov	x0, x20
10066d3bc:     	blr	x8
10066d3c0:     	ldr	x8, [x22]
10066d3c4:     	subs	x8, x8, #0x1
10066d3c8:     	str	x8, [x22]
10066d3cc:     	ldr	x9, [sp, #0x70]
10066d3d0:     	b.ne	0x10066d210 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x524>
10066d3d4:     	ldr	x8, [x22, #0x8]
10066d3d8:     	ldr	x8, [x8, #0x30]
10066d3dc:     	mov	x0, x22
10066d3e0:     	blr	x8
10066d3e4:     	ldr	x9, [sp, #0x70]
10066d3e8:     	ldr	x8, [x27]
10066d3ec:     	subs	x8, x8, #0x1
10066d3f0:     	str	x8, [x27]
10066d3f4:     	b.ne	0x10066d220 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x534>
10066d3f8:     	ldr	x8, [x27, #0x8]
10066d3fc:     	ldr	x8, [x8, #0x30]
10066d400:     	mov	x0, x27
10066d404:     	blr	x8
10066d408:     	ldr	x9, [sp, #0x70]
10066d40c:     	cbnz	x26, 0x10066d224 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x538>
10066d410:     	mov	x22, #0x0               ; =0
10066d414:     	mov	x28, #0x0               ; =0
10066d418:     	mov	x27, #0x0               ; =0
10066d41c:     	ldr	q0, [x23, #0x60]
10066d420:     	stur	q0, [x29, #-0xc0]
10066d424:     	ldr	x8, [x23, #0x70]
10066d428:     	stur	x8, [x29, #-0xb0]
10066d42c:     	stp	xzr, xzr, [x23, #0x68]
10066d430:     	str	xzr, [x23, #0x60]
10066d434:     	mov	w20, #0x19              ; =25
10066d438:     	b	0x10066dae4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xdf8>
10066d43c:     	str	w8, [x9, #0x698]
10066d440:     	adrp	x22, 0x1025fb000 <__MergedGlobals.98+0x20>
10066d444:     	add	x22, x22, #0x5e0
10066d448:     	ldr	x1, [x22, #0x158]
10066d44c:     	ldr	x2, [x1, #0x18]
10066d450:     	mov	x0, x20
10066d454:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10066d458:     	str	x0, [x22]
10066d45c:     	tbnz	x0, #0x3f, 0x10066ec1c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1f30>
10066d460:     	ldrb	w8, [x20, #0x9]
10066d464:     	mov	w9, #0x1                ; =1
10066d468:     	lsl	x8, x9, x8
10066d46c:     	add	x8, x20, x8
10066d470:     	add	x22, x8, #0x20
10066d474:     	add	x8, x22, x0, lsl #4
10066d478:     	ldr	x1, [x8, #0x8]
10066d47c:     	cbz	x1, 0x10066ebf0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1f04>
10066d480:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066d484:     	ldr	x2, [x8, #0x740]
10066d488:     	mov	x0, x23
10066d48c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066d490:     	cbz	x0, 0x10066d86c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xb80>
10066d494:     	mov	x20, x0
10066d498:     	mov	w8, #0x1b               ; =27
10066d49c:     	str	w8, [x24, #0x28]
10066d4a0:     	stur	x26, [x29, #-0xa0]
10066d4a4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066d4a8:     	add	x8, x8, #0x748
10066d4ac:     	ldp	x9, x4, [x8]
10066d4b0:     	sub	x2, x29, #0xa0
10066d4b4:     	add	x3, x9, #0x18
10066d4b8:     	mov	x0, x23
10066d4bc:     	mov	x1, x20
10066d4c0:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
10066d4c4:     	mov	x22, x0
10066d4c8:     	ldr	x8, [x20]
10066d4cc:     	subs	x8, x8, #0x1
10066d4d0:     	str	x8, [x20]
10066d4d4:     	b.ne	0x10066d4e8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x7fc>
10066d4d8:     	ldr	x8, [x20, #0x8]
10066d4dc:     	ldr	x8, [x8, #0x30]
10066d4e0:     	mov	x0, x20
10066d4e4:     	blr	x8
10066d4e8:     	cbz	x22, 0x10066d86c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xb80>
10066d4ec:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10066d4f0:     	add	x25, x25, #0xf78
10066d4f4:     	ldr	x2, [x25, #0xb0]
10066d4f8:     	mov	x0, x23
10066d4fc:     	mov	x1, x22
10066d500:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10066d504:     	mov	x20, x0
10066d508:     	cbz	x0, 0x10066dedc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x11f0>
10066d50c:     	mov	w8, #0x1b               ; =27
10066d510:     	str	w8, [x24, #0x28]
10066d514:     	mov	x0, x23
10066d518:     	mov	x1, x20
10066d51c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10066d520:     	mov	x27, x0
10066d524:     	ldr	x8, [x20]
10066d528:     	subs	x8, x8, #0x1
10066d52c:     	str	x8, [x20]
10066d530:     	b.ne	0x10066d544 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x858>
10066d534:     	ldr	x8, [x20, #0x8]
10066d538:     	ldr	x8, [x8, #0x30]
10066d53c:     	mov	x0, x20
10066d540:     	blr	x8
10066d544:     	cbz	x27, 0x10066dfe8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x12fc>
10066d548:     	ldr	x2, [x25, #0xb8]
10066d54c:     	mov	x0, x23
10066d550:     	mov	x1, x22
10066d554:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10066d558:     	mov	x21, x0
10066d55c:     	cbz	x0, 0x10066dfec <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1300>
10066d560:     	ldr	x8, [x27]
10066d564:     	add	x8, x8, #0x1
10066d568:     	str	x8, [x27]
10066d56c:     	mov	w8, #0x1c               ; =28
10066d570:     	str	w8, [x24, #0x28]
10066d574:     	ldr	x2, [x25, #0x190]
10066d578:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066d57c:     	ldr	x8, [x8, #0x758]
10066d580:     	ldr	x3, [x8, #0x18]
10066d584:     	mov	x0, x23
10066d588:     	mov	x1, x27
10066d58c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10066d590:     	mov	x28, x0
10066d594:     	cbz	x0, 0x10066e154 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1468>
10066d598:     	mov	w8, #0x1b               ; =27
10066d59c:     	str	w8, [x24, #0x28]
10066d5a0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066d5a4:     	ldr	x2, [x8, #0x760]
10066d5a8:     	mov	x0, x23
10066d5ac:     	mov	x1, x21
10066d5b0:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10066d5b4:     	cbz	x0, 0x10066e308 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x161c>
10066d5b8:     	ldr	x8, [x0]
10066d5bc:     	subs	x8, x8, #0x1
10066d5c0:     	str	x8, [x0]
10066d5c4:     	b.ne	0x10066d5d4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x8e8>
10066d5c8:     	ldr	x8, [x0, #0x8]
10066d5cc:     	ldr	x8, [x8, #0x30]
10066d5d0:     	blr	x8
10066d5d4:     	ldr	x8, [x22]
10066d5d8:     	subs	x8, x8, #0x1
10066d5dc:     	str	x8, [x22]
10066d5e0:     	b.eq	0x10066e834 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1b48>
10066d5e4:     	ldr	x8, [x27]
10066d5e8:     	subs	x8, x8, #0x1
10066d5ec:     	str	x8, [x27]
10066d5f0:     	b.eq	0x10066e854 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1b68>
10066d5f4:     	ldr	x8, [x21]
10066d5f8:     	subs	x8, x8, #0x1
10066d5fc:     	str	x8, [x21]
10066d600:     	b.eq	0x10066e874 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1b88>
10066d604:     	bl	0x10066c628 <_module_var_accessor_backend$services$canvas_collaboration$authority_client$require>
10066d608:     	cbz	x0, 0x10066e88c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1ba0>
10066d60c:     	cbz	x28, 0x10066e8ac <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1bc0>
10066d610:     	mov	x20, x0
10066d614:     	mov	x0, x23
10066d618:     	mov	x1, x28
10066d61c:     	bl	0x10256fa2c <_BUILTIN_LEN>
10066d620:     	mov	x22, x0
10066d624:     	cbz	x0, 0x10066e968 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1c7c>
10066d628:     	mov	x0, x22
10066d62c:     	mov	w1, #0x2000             ; =8192
10066d630:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
10066d634:     	mov	x21, x0
10066d638:     	ldr	x8, [x22]
10066d63c:     	subs	x8, x8, #0x1
10066d640:     	str	x8, [x22]
10066d644:     	b.ne	0x10066d658 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x96c>
10066d648:     	ldr	x8, [x22, #0x8]
10066d64c:     	ldr	x8, [x8, #0x30]
10066d650:     	mov	x0, x22
10066d654:     	blr	x8
10066d658:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066d65c:     	ldr	x8, [x8, #0x380]
10066d660:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066d664:     	ldr	x9, [x9, #0x3a0]
10066d668:     	cmp	w21, #0x0
10066d66c:     	csel	x8, x9, x8, ne
10066d670:     	adrp	x21, 0x1025fb000 <__MergedGlobals.98+0x20>
10066d674:     	add	x21, x21, #0x660
10066d678:     	ldr	x9, [x21]
10066d67c:     	mov	w10, #0x1d              ; =29
10066d680:     	str	w10, [x24, #0x28]
10066d684:     	stp	x8, x9, [x29, #-0xa0]
10066d688:     	ldr	q0, [x21, #0x110]
10066d68c:     	stur	q0, [x29, #-0x90]
10066d690:     	sub	x2, x29, #0xa0
10066d694:     	mov	x0, x23
10066d698:     	mov	x1, x20
10066d69c:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10066d6a0:     	cbz	x0, 0x10066e964 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1c78>
10066d6a4:     	ldr	x8, [x0]
10066d6a8:     	subs	x8, x8, #0x1
10066d6ac:     	str	x8, [x0]
10066d6b0:     	b.ne	0x10066d6c0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x9d4>
10066d6b4:     	ldr	x8, [x0, #0x8]
10066d6b8:     	ldr	x8, [x8, #0x30]
10066d6bc:     	blr	x8
10066d6c0:     	bl	0x10066edec <_module_var_accessor_backend$services$canvas_collaboration$authority_client$json>
10066d6c4:     	cbz	x0, 0x10066edb4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x20c8>
10066d6c8:     	mov	x1, x0
10066d6cc:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066d6d0:     	ldr	x2, [x8, #0x780]
10066d6d4:     	mov	x0, x23
10066d6d8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066d6dc:     	cbz	x0, 0x10066e9c8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1cdc>
10066d6e0:     	mov	x20, x0
10066d6e4:     	mov	w8, #0x1e               ; =30
10066d6e8:     	str	w8, [x24, #0x28]
10066d6ec:     	mov	x0, x23
10066d6f0:     	mov	x1, x20
10066d6f4:     	mov	x2, x28
10066d6f8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10066d6fc:     	mov	x22, x0
10066d700:     	ldr	x8, [x20]
10066d704:     	subs	x8, x8, #0x1
10066d708:     	str	x8, [x20]
10066d70c:     	b.ne	0x10066d720 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xa34>
10066d710:     	ldr	x8, [x20, #0x8]
10066d714:     	ldr	x8, [x8, #0x30]
10066d718:     	mov	x0, x20
10066d71c:     	blr	x8
10066d720:     	cbz	x22, 0x10066e9cc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1ce0>
10066d724:     	bl	0x10066c628 <_module_var_accessor_backend$services$canvas_collaboration$authority_client$require>
10066d728:     	str	x0, [sp, #0x68]
10066d72c:     	cbz	x0, 0x10066edd4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x20e8>
10066d730:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066d734:     	ldr	x1, [x1, #0x98]
10066d738:     	mov	x0, x22
10066d73c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10066d740:     	cmn	w0, #0x1
10066d744:     	b.eq	0x10066eba4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1eb8>
10066d748:     	cmp	w0, #0x0
10066d74c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066d750:     	ldr	x8, [x8, #0x380]
10066d754:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066d758:     	ldr	x9, [x9, #0x3a0]
10066d75c:     	csel	x20, x8, x9, eq
10066d760:     	mov	x0, x20
10066d764:     	bl	0x10066c74c <_CHECK_IF_TRUE>
10066d768:     	cmp	w0, #0x1
10066d76c:     	b.eq	0x10066eb0c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1e20>
10066d770:     	cmn	w0, #0x1
10066d774:     	b.eq	0x10066eba4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1eb8>
10066d778:     	ldr	x8, [x21]
10066d77c:     	ldr	x9, [x21, #0x130]
10066d780:     	ldr	x10, [x21, #0x118]
10066d784:     	mov	w11, #0x1f              ; =31
10066d788:     	str	w11, [x24, #0x28]
10066d78c:     	stp	x20, x8, [x29, #-0xa0]
10066d790:     	stp	x9, x10, [x29, #-0x90]
10066d794:     	sub	x2, x29, #0xa0
10066d798:     	mov	x0, x23
10066d79c:     	ldr	x1, [sp, #0x68]
10066d7a0:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10066d7a4:     	cbz	x0, 0x10066eba4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1eb8>
10066d7a8:     	ldr	x8, [x0]
10066d7ac:     	subs	x8, x8, #0x1
10066d7b0:     	str	x8, [x0]
10066d7b4:     	b.ne	0x10066d7c4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xad8>
10066d7b8:     	ldr	x8, [x0, #0x8]
10066d7bc:     	ldr	x8, [x8, #0x30]
10066d7c0:     	blr	x8
10066d7c4:     	ldr	x0, [x23, #0x38]
10066d7c8:     	bl	0x10066b2c4 <_popFrameStack>
10066d7cc:     	ldr	x8, [x22]
10066d7d0:     	add	x8, x8, #0x1
10066d7d4:     	str	x8, [x22]
10066d7d8:     	ldr	x9, [sp, #0x70]
10066d7dc:     	ldr	x8, [x9]
10066d7e0:     	subs	x8, x8, #0x1
10066d7e4:     	str	x8, [x9]
10066d7e8:     	b.eq	0x10066ec3c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1f50>
10066d7ec:     	ldr	x8, [x26]
10066d7f0:     	subs	x8, x8, #0x1
10066d7f4:     	str	x8, [x26]
10066d7f8:     	b.eq	0x10066ec5c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1f70>
10066d7fc:     	ldr	x8, [x27]
10066d800:     	subs	x8, x8, #0x1
10066d804:     	str	x8, [x27]
10066d808:     	b.eq	0x10066ec7c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1f90>
10066d80c:     	ldr	x8, [x28]
10066d810:     	subs	x8, x8, #0x1
10066d814:     	str	x8, [x28]
10066d818:     	b.eq	0x10066ec9c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1fb0>
10066d81c:     	ldr	x8, [x22]
10066d820:     	subs	x8, x8, #0x1
10066d824:     	str	x8, [x22]
10066d828:     	b.eq	0x10066ecbc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1fd0>
10066d82c:     	ldr	x9, [sp, #0x88]
10066d830:     	ldr	x8, [x9]
10066d834:     	subs	x8, x8, #0x1
10066d838:     	str	x8, [x9]
10066d83c:     	b.eq	0x10066ece0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1ff4>
10066d840:     	ldr	x9, [sp, #0x80]
10066d844:     	ldr	x8, [x9]
10066d848:     	subs	x8, x8, #0x1
10066d84c:     	str	x8, [x9]
10066d850:     	b.eq	0x10066ed04 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x2018>
10066d854:     	ldr	x9, [sp, #0x78]
10066d858:     	ldr	x8, [x9]
10066d85c:     	subs	x8, x8, #0x1
10066d860:     	str	x8, [x9]
10066d864:     	b.ne	0x10066ddac <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x10c0>
10066d868:     	b	0x10066ed28 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x203c>
10066d86c:     	mov	x8, x23
10066d870:     	ldr	q0, [x8, #0x60]!
10066d874:     	stur	q0, [x29, #-0xc0]
10066d878:     	ldr	x9, [x23, #0x70]
10066d87c:     	stur	x9, [x29, #-0xb0]
10066d880:     	stp	xzr, xzr, [x8]
10066d884:     	str	xzr, [x8, #0x10]
10066d888:     	mov	x20, #0x0               ; =0
10066d88c:     	mov	x28, #0x0               ; =0
10066d890:     	ldur	q0, [x29, #-0xc0]
10066d894:     	str	q0, [sp, #0x130]
10066d898:     	ldur	x8, [x29, #-0xb0]
10066d89c:     	str	x8, [sp, #0x140]
10066d8a0:     	mov	w25, #0x1b              ; =27
10066d8a4:     	mov	x22, #0x0               ; =0
10066d8a8:     	ldr	q0, [sp, #0x130]
10066d8ac:     	stur	q0, [x29, #-0xc0]
10066d8b0:     	ldr	x8, [sp, #0x140]
10066d8b4:     	stur	x8, [x29, #-0xb0]
10066d8b8:     	mov	x27, x20
10066d8bc:     	ldur	q0, [x29, #-0xc0]
10066d8c0:     	str	q0, [sp, #0x110]
10066d8c4:     	ldur	x8, [x29, #-0xb0]
10066d8c8:     	str	x8, [sp, #0x120]
10066d8cc:     	stp	xzr, xzr, [x29, #-0xb8]
10066d8d0:     	stur	xzr, [x29, #-0xc0]
10066d8d4:     	ldr	x21, [x23, #0x140]
10066d8d8:     	cbz	x21, 0x10066d8e8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xbfc>
10066d8dc:     	ldr	x8, [x21]
10066d8e0:     	add	x8, x8, #0x1
10066d8e4:     	str	x8, [x21]
10066d8e8:     	ldr	x20, [sp, #0x120]
10066d8ec:     	cbz	x20, 0x10066d914 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xc28>
10066d8f0:     	cbz	w25, 0x10066d954 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xc68>
10066d8f4:     	mov	x0, x24
10066d8f8:     	mov	x1, x25
10066d8fc:     	bl	0x102443930 <_MAKE_TRACEBACK>
10066d900:     	str	x20, [x0, #0x10]
10066d904:     	ldr	x8, [x20]
10066d908:     	add	x8, x8, #0x1
10066d90c:     	str	x8, [x20]
10066d910:     	b	0x10066d920 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xc34>
10066d914:     	mov	x0, x24
10066d918:     	mov	x1, x25
10066d91c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10066d920:     	ldr	x8, [sp, #0x120]
10066d924:     	cbz	x8, 0x10066d950 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xc64>
10066d928:     	ldr	x9, [x8]
10066d92c:     	subs	x9, x9, #0x1
10066d930:     	str	x9, [x8]
10066d934:     	b.ne	0x10066d950 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xc64>
10066d938:     	ldr	x9, [x8, #0x8]
10066d93c:     	ldr	x9, [x9, #0x30]
10066d940:     	mov	x20, x0
10066d944:     	mov	x0, x8
10066d948:     	blr	x9
10066d94c:     	mov	x0, x20
10066d950:     	str	x0, [sp, #0x120]
10066d954:     	add	x1, sp, #0x110
10066d958:     	mov	x0, x23
10066d95c:     	bl	0x10066ef10 <_PUBLISH_CURRENT_EXCEPTION>
10066d960:     	ldr	x8, [x23, #0x140]
10066d964:     	ldr	x25, [x8, #0x8]
10066d968:     	bl	0x10066c504 <_module_var_accessor_backend$services$canvas_collaboration$authority_client$urllib>
10066d96c:     	cbz	x0, 0x10066ebd8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1eec>
10066d970:     	mov	x1, x0
10066d974:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066d978:     	ldr	x2, [x8, #0x798]
10066d97c:     	mov	x0, x23
10066d980:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066d984:     	cbz	x0, 0x10066da1c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xd30>
10066d988:     	mov	x20, x0
10066d98c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066d990:     	ldr	x2, [x8, #0x7a0]
10066d994:     	mov	x0, x23
10066d998:     	mov	x1, x20
10066d99c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066d9a0:     	mov	x9, x0
10066d9a4:     	ldr	x8, [x20]
10066d9a8:     	subs	x8, x8, #0x1
10066d9ac:     	str	x8, [x20]
10066d9b0:     	b.ne	0x10066d9cc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xce0>
10066d9b4:     	ldr	x8, [x20, #0x8]
10066d9b8:     	ldr	x8, [x8, #0x30]
10066d9bc:     	mov	x0, x20
10066d9c0:     	mov	x20, x9
10066d9c4:     	blr	x8
10066d9c8:     	mov	x9, x20
10066d9cc:     	cbz	x9, 0x10066da1c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xd30>
10066d9d0:     	mov	x0, x23
10066d9d4:     	mov	x1, x25
10066d9d8:     	mov	x20, x9
10066d9dc:     	mov	x2, x9
10066d9e0:     	bl	0x10066f050 <_EXCEPTION_MATCH_BOOL>
10066d9e4:     	ldr	x8, [x20]
10066d9e8:     	subs	x8, x8, #0x1
10066d9ec:     	str	x8, [x20]
10066d9f0:     	b.ne	0x10066da10 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xd24>
10066d9f4:     	mov	x9, x20
10066d9f8:     	ldr	x8, [x20, #0x8]
10066d9fc:     	ldr	x8, [x8, #0x30]
10066da00:     	mov	x20, x0
10066da04:     	mov	x0, x9
10066da08:     	blr	x8
10066da0c:     	mov	x0, x20
10066da10:     	cbz	w0, 0x10066deec <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1200>
10066da14:     	cmn	w0, #0x1
10066da18:     	b.ne	0x10066df30 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1244>
10066da1c:     	ldr	q0, [x23, #0x60]
10066da20:     	stur	q0, [x29, #-0xc0]
10066da24:     	ldr	x8, [x23, #0x70]
10066da28:     	stur	x8, [x29, #-0xb0]
10066da2c:     	stp	xzr, xzr, [x23, #0x68]
10066da30:     	str	xzr, [x23, #0x60]
10066da34:     	mov	w20, #0x21              ; =33
10066da38:     	ldur	q0, [x29, #-0xc0]
10066da3c:     	str	q0, [sp, #0xb0]
10066da40:     	ldur	x8, [x29, #-0xb0]
10066da44:     	str	x8, [sp, #0xc0]
10066da48:     	stp	xzr, xzr, [x29, #-0xb8]
10066da4c:     	stur	xzr, [x29, #-0xc0]
10066da50:     	ldr	x0, [x23, #0x140]
10066da54:     	str	x21, [x23, #0x140]
10066da58:     	cbz	x0, 0x10066da78 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xd8c>
10066da5c:     	ldr	x8, [x0]
10066da60:     	subs	x8, x8, #0x1
10066da64:     	str	x8, [x0]
10066da68:     	b.ne	0x10066da78 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xd8c>
10066da6c:     	ldr	x8, [x0, #0x8]
10066da70:     	ldr	x8, [x8, #0x30]
10066da74:     	blr	x8
10066da78:     	ldr	q0, [sp, #0xb0]
10066da7c:     	stur	q0, [x29, #-0xc0]
10066da80:     	ldr	x8, [sp, #0xc0]
10066da84:     	stur	x8, [x29, #-0xb0]
10066da88:     	b	0x10066dae0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xdf4>
10066da8c:     	ldr	x8, [x20, #0x8]
10066da90:     	ldr	x8, [x8, #0x30]
10066da94:     	mov	x0, x20
10066da98:     	blr	x8
10066da9c:     	ldr	x8, [x22]
10066daa0:     	subs	x8, x8, #0x1
10066daa4:     	str	x8, [x22]
10066daa8:     	b.ne	0x10066d39c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x6b0>
10066daac:     	ldr	x8, [x22, #0x8]
10066dab0:     	ldr	x8, [x8, #0x30]
10066dab4:     	mov	x0, x22
10066dab8:     	blr	x8
10066dabc:     	ldr	x8, [x27]
10066dac0:     	subs	x8, x8, #0x1
10066dac4:     	str	x8, [x27]
10066dac8:     	b.eq	0x10066de9c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x11b0>
10066dacc:     	mov	x22, #0x0               ; =0
10066dad0:     	mov	x28, #0x0               ; =0
10066dad4:     	mov	x27, #0x0               ; =0
10066dad8:     	mov	x26, #0x0               ; =0
10066dadc:     	mov	w20, #0x19              ; =25
10066dae0:     	ldr	x9, [sp, #0x70]
10066dae4:     	ldur	x25, [x29, #-0xb0]
10066dae8:     	cbz	x25, 0x10066db24 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xe38>
10066daec:     	ldr	x8, [x25, #0x18]
10066daf0:     	cmp	x8, x24
10066daf4:     	b.eq	0x10066db6c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xe80>
10066daf8:     	mov	x21, x9
10066dafc:     	mov	x0, x24
10066db00:     	mov	x1, x20
10066db04:     	bl	0x102443930 <_MAKE_TRACEBACK>
10066db08:     	str	x25, [x0, #0x10]
10066db0c:     	ldr	x8, [x25]
10066db10:     	add	x8, x8, #0x1
10066db14:     	str	x8, [x25]
10066db18:     	ldur	x8, [x29, #-0xb0]
10066db1c:     	cbnz	x8, 0x10066db3c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xe50>
10066db20:     	b	0x10066db64 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xe78>
10066db24:     	mov	x21, x9
10066db28:     	mov	x0, x24
10066db2c:     	mov	x1, x20
10066db30:     	bl	0x102443930 <_MAKE_TRACEBACK>
10066db34:     	ldur	x8, [x29, #-0xb0]
10066db38:     	cbz	x8, 0x10066db64 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xe78>
10066db3c:     	ldr	x9, [x8]
10066db40:     	subs	x9, x9, #0x1
10066db44:     	str	x9, [x8]
10066db48:     	b.ne	0x10066db64 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xe78>
10066db4c:     	ldr	x9, [x8, #0x8]
10066db50:     	ldr	x9, [x9, #0x30]
10066db54:     	mov	x20, x0
10066db58:     	mov	x0, x8
10066db5c:     	blr	x9
10066db60:     	mov	x0, x20
10066db64:     	stur	x0, [x29, #-0xb0]
10066db68:     	mov	x9, x21
10066db6c:     	stp	x22, xzr, [sp, #0x40]
10066db70:     	stp	x27, x28, [sp, #0x30]
10066db74:     	stp	x9, x26, [sp, #0x20]
10066db78:     	mov	x21, x9
10066db7c:     	ldp	x25, x10, [sp, #0x78]
10066db80:     	stp	x25, x19, [sp, #0x10]
10066db84:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10066db88:     	add	x1, x1, #0xcc9
10066db8c:     	ldr	x8, [sp, #0x88]
10066db90:     	stp	x8, x10, [sp]
10066db94:     	mov	x0, x24
10066db98:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10066db9c:     	adrp	x20, 0x1025fb000 <__MergedGlobals.98+0x20>
10066dba0:     	ldr	x0, [x20, #0x5d0]
10066dba4:     	cmp	x24, x0
10066dba8:     	b.ne	0x10066dbcc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xee0>
10066dbac:     	ldr	x8, [x0]
10066dbb0:     	subs	x8, x8, #0x1
10066dbb4:     	str	x8, [x0]
10066dbb8:     	b.ne	0x10066dbc8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xedc>
10066dbbc:     	ldr	x8, [x0, #0x8]
10066dbc0:     	ldr	x8, [x8, #0x30]
10066dbc4:     	blr	x8
10066dbc8:     	str	xzr, [x20, #0x5d0]
10066dbcc:     	ldr	x8, [x23, #0x38]
10066dbd0:     	ldr	x9, [x8, #0x8]
10066dbd4:     	ldp	x20, x9, [x9, #0x28]
10066dbd8:     	str	x9, [x8, #0x8]
10066dbdc:     	mov	w8, #-0x1               ; =-1
10066dbe0:     	str	w8, [x20, #0x40]
10066dbe4:     	ldr	x0, [x20, #0x10]
10066dbe8:     	cbz	x0, 0x10066dc00 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xf14>
10066dbec:     	str	xzr, [x20, #0x10]
10066dbf0:     	ldr	x8, [x0]
10066dbf4:     	subs	x8, x8, #0x1
10066dbf8:     	str	x8, [x0]
10066dbfc:     	b.eq	0x10066de7c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1190>
10066dc00:     	ldr	x8, [x20]
10066dc04:     	subs	x8, x8, #0x1
10066dc08:     	str	x8, [x20]
10066dc0c:     	b.ne	0x10066dc20 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xf34>
10066dc10:     	ldr	x8, [x20, #0x8]
10066dc14:     	ldr	x8, [x8, #0x30]
10066dc18:     	mov	x0, x20
10066dc1c:     	blr	x8
10066dc20:     	str	xzr, [x20, #0x88]
10066dc24:     	ldur	q0, [x29, #-0xc0]
10066dc28:     	str	q0, [sp, #0x90]
10066dc2c:     	ldur	x8, [x29, #-0xb0]
10066dc30:     	str	x8, [sp, #0xa0]
10066dc34:     	stp	xzr, xzr, [x29, #-0xc0]
10066dc38:     	stur	xzr, [x29, #-0xb0]
10066dc3c:     	cbz	x21, 0x10066dc60 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xf74>
10066dc40:     	ldr	x8, [x21]
10066dc44:     	subs	x8, x8, #0x1
10066dc48:     	str	x8, [x21]
10066dc4c:     	b.ne	0x10066dc60 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xf74>
10066dc50:     	ldr	x8, [x21, #0x8]
10066dc54:     	ldr	x8, [x8, #0x30]
10066dc58:     	mov	x0, x21
10066dc5c:     	blr	x8
10066dc60:     	cbz	x26, 0x10066dc84 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xf98>
10066dc64:     	ldr	x8, [x26]
10066dc68:     	subs	x8, x8, #0x1
10066dc6c:     	str	x8, [x26]
10066dc70:     	b.ne	0x10066dc84 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xf98>
10066dc74:     	ldr	x8, [x26, #0x8]
10066dc78:     	ldr	x8, [x8, #0x30]
10066dc7c:     	mov	x0, x26
10066dc80:     	blr	x8
10066dc84:     	cbz	x27, 0x10066dca8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xfbc>
10066dc88:     	ldr	x8, [x27]
10066dc8c:     	subs	x8, x8, #0x1
10066dc90:     	str	x8, [x27]
10066dc94:     	b.ne	0x10066dca8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xfbc>
10066dc98:     	ldr	x8, [x27, #0x8]
10066dc9c:     	ldr	x8, [x8, #0x30]
10066dca0:     	mov	x0, x27
10066dca4:     	blr	x8
10066dca8:     	cbz	x28, 0x10066dccc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xfe0>
10066dcac:     	ldr	x8, [x28]
10066dcb0:     	subs	x8, x8, #0x1
10066dcb4:     	str	x8, [x28]
10066dcb8:     	b.ne	0x10066dccc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xfe0>
10066dcbc:     	ldr	x8, [x28, #0x8]
10066dcc0:     	ldr	x8, [x8, #0x30]
10066dcc4:     	mov	x0, x28
10066dcc8:     	blr	x8
10066dccc:     	ldr	x20, [sp, #0x88]
10066dcd0:     	cbz	x22, 0x10066dcf4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1008>
10066dcd4:     	ldr	x8, [x22]
10066dcd8:     	subs	x8, x8, #0x1
10066dcdc:     	str	x8, [x22]
10066dce0:     	b.ne	0x10066dcf4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1008>
10066dce4:     	ldr	x8, [x22, #0x8]
10066dce8:     	ldr	x8, [x8, #0x30]
10066dcec:     	mov	x0, x22
10066dcf0:     	blr	x8
10066dcf4:     	ldr	q0, [sp, #0x90]
10066dcf8:     	stur	q0, [x29, #-0xc0]
10066dcfc:     	ldr	x8, [sp, #0xa0]
10066dd00:     	stur	x8, [x29, #-0xb0]
10066dd04:     	ldr	x8, [x20]
10066dd08:     	subs	x8, x8, #0x1
10066dd0c:     	str	x8, [x20]
10066dd10:     	ldr	x21, [sp, #0x80]
10066dd14:     	b.eq	0x10066de08 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x111c>
10066dd18:     	ldr	x8, [x21]
10066dd1c:     	subs	x8, x8, #0x1
10066dd20:     	str	x8, [x21]
10066dd24:     	b.eq	0x10066de28 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x113c>
10066dd28:     	ldr	x8, [x25]
10066dd2c:     	subs	x8, x8, #0x1
10066dd30:     	str	x8, [x25]
10066dd34:     	b.eq	0x10066de48 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x115c>
10066dd38:     	ldr	x8, [x19]
10066dd3c:     	subs	x8, x8, #0x1
10066dd40:     	str	x8, [x19]
10066dd44:     	b.eq	0x10066de68 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x117c>
10066dd48:     	ldur	x8, [x29, #-0xb0]
10066dd4c:     	ldp	x0, x20, [x23, #0x60]
10066dd50:     	ldr	x19, [x23, #0x70]
10066dd54:     	ldur	q0, [x29, #-0xc0]
10066dd58:     	str	q0, [x23, #0x60]
10066dd5c:     	str	x8, [x23, #0x70]
10066dd60:     	cbz	x0, 0x10066dd80 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1094>
10066dd64:     	ldr	x8, [x0]
10066dd68:     	subs	x8, x8, #0x1
10066dd6c:     	str	x8, [x0]
10066dd70:     	b.ne	0x10066dd80 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1094>
10066dd74:     	ldr	x8, [x0, #0x8]
10066dd78:     	ldr	x8, [x8, #0x30]
10066dd7c:     	blr	x8
10066dd80:     	cbz	x20, 0x10066dda4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x10b8>
10066dd84:     	ldr	x8, [x20]
10066dd88:     	subs	x8, x8, #0x1
10066dd8c:     	str	x8, [x20]
10066dd90:     	b.ne	0x10066dda4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x10b8>
10066dd94:     	ldr	x8, [x20, #0x8]
10066dd98:     	ldr	x8, [x8, #0x30]
10066dd9c:     	mov	x0, x20
10066dda0:     	blr	x8
10066dda4:     	mov	x22, #0x0               ; =0
10066dda8:     	cbz	x19, 0x10066ddcc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x10e0>
10066ddac:     	ldr	x8, [x19]
10066ddb0:     	subs	x8, x8, #0x1
10066ddb4:     	str	x8, [x19]
10066ddb8:     	b.ne	0x10066ddcc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x10e0>
10066ddbc:     	ldr	x8, [x19, #0x8]
10066ddc0:     	ldr	x8, [x8, #0x30]
10066ddc4:     	mov	x0, x19
10066ddc8:     	blr	x8
10066ddcc:     	ldur	x8, [x29, #-0x60]
10066ddd0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066ddd4:     	ldr	x9, [x9, #0x10]
10066ddd8:     	ldr	x9, [x9]
10066dddc:     	cmp	x9, x8
10066dde0:     	b.ne	0x10066ec38 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1f4c>
10066dde4:     	mov	x0, x22
10066dde8:     	add	sp, sp, #0x200
10066ddec:     	ldp	x29, x30, [sp, #0x50]
10066ddf0:     	ldp	x20, x19, [sp, #0x40]
10066ddf4:     	ldp	x22, x21, [sp, #0x30]
10066ddf8:     	ldp	x24, x23, [sp, #0x20]
10066ddfc:     	ldp	x26, x25, [sp, #0x10]
10066de00:     	ldp	x28, x27, [sp], #0x60
10066de04:     	ret
10066de08:     	ldr	x8, [x20, #0x8]
10066de0c:     	ldr	x8, [x8, #0x30]
10066de10:     	mov	x0, x20
10066de14:     	blr	x8
10066de18:     	ldr	x8, [x21]
10066de1c:     	subs	x8, x8, #0x1
10066de20:     	str	x8, [x21]
10066de24:     	b.ne	0x10066dd28 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x103c>
10066de28:     	ldr	x8, [x21, #0x8]
10066de2c:     	ldr	x8, [x8, #0x30]
10066de30:     	mov	x0, x21
10066de34:     	blr	x8
10066de38:     	ldr	x8, [x25]
10066de3c:     	subs	x8, x8, #0x1
10066de40:     	str	x8, [x25]
10066de44:     	b.ne	0x10066dd38 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x104c>
10066de48:     	ldr	x8, [x25, #0x8]
10066de4c:     	ldr	x8, [x8, #0x30]
10066de50:     	mov	x0, x25
10066de54:     	blr	x8
10066de58:     	ldr	x8, [x19]
10066de5c:     	subs	x8, x8, #0x1
10066de60:     	str	x8, [x19]
10066de64:     	b.ne	0x10066dd48 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x105c>
10066de68:     	ldr	x8, [x19, #0x8]
10066de6c:     	ldr	x8, [x8, #0x30]
10066de70:     	mov	x0, x19
10066de74:     	blr	x8
10066de78:     	b	0x10066dd48 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x105c>
10066de7c:     	ldr	x8, [x0, #0x8]
10066de80:     	ldr	x8, [x8, #0x30]
10066de84:     	blr	x8
10066de88:     	ldr	x8, [x20]
10066de8c:     	subs	x8, x8, #0x1
10066de90:     	str	x8, [x20]
10066de94:     	b.ne	0x10066dc20 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xf34>
10066de98:     	b	0x10066dc10 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xf24>
10066de9c:     	ldr	x8, [x27, #0x8]
10066dea0:     	ldr	x8, [x8, #0x30]
10066dea4:     	mov	x0, x27
10066dea8:     	b	0x10066d304 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x618>
10066deac:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066deb0:     	ldr	x2, [x8, #0x630]
10066deb4:     	sub	x1, x29, #0xc0
10066deb8:     	mov	x0, x23
10066debc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10066dec0:     	mov	x22, #0x0               ; =0
10066dec4:     	mov	x28, #0x0               ; =0
10066dec8:     	mov	x27, #0x0               ; =0
10066decc:     	mov	x26, #0x0               ; =0
10066ded0:     	mov	x9, #0x0                ; =0
10066ded4:     	mov	w20, #0x17              ; =23
10066ded8:     	b	0x10066dae4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xdf8>
10066dedc:     	mov	x21, #0x0               ; =0
10066dee0:     	mov	x27, #0x0               ; =0
10066dee4:     	mov	x28, #0x0               ; =0
10066dee8:     	b	0x10066dff4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1308>
10066deec:     	ldr	x8, [x23, #0x140]
10066def0:     	ldr	x1, [x8, #0x8]
10066def4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066def8:     	ldr	x2, [x8, #0x7d8]
10066defc:     	mov	x0, x23
10066df00:     	bl	0x10066f050 <_EXCEPTION_MATCH_BOOL>
10066df04:     	cbz	w0, 0x10066e0c4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x13d8>
10066df08:     	cmn	w0, #0x1
10066df0c:     	b.ne	0x10066e0f8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x140c>
10066df10:     	ldr	q0, [x23, #0x60]
10066df14:     	stur	q0, [x29, #-0xc0]
10066df18:     	ldr	x8, [x23, #0x70]
10066df1c:     	stur	x8, [x29, #-0xb0]
10066df20:     	stp	xzr, xzr, [x23, #0x68]
10066df24:     	str	xzr, [x23, #0x60]
10066df28:     	mov	w20, #0x27              ; =39
10066df2c:     	b	0x10066da38 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xd4c>
10066df30:     	ldr	x9, [x23, #0x140]
10066df34:     	ldr	x8, [x9]
10066df38:     	add	x8, x8, #0x1
10066df3c:     	str	x9, [sp, #0x68]
10066df40:     	str	x8, [x9]
10066df44:     	bl	0x10066edec <_module_var_accessor_backend$services$canvas_collaboration$authority_client$json>
10066df48:     	cbz	x0, 0x10066ed3c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x2050>
10066df4c:     	mov	x1, x0
10066df50:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066df54:     	ldr	x2, [x8, #0x780]
10066df58:     	mov	x0, x23
10066df5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066df60:     	cbz	x0, 0x10066e360 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1674>
10066df64:     	mov	x20, x0
10066df68:     	mov	w25, #0x23              ; =35
10066df6c:     	str	w25, [x24, #0x28]
10066df70:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10066df74:     	add	x8, x8, #0xf78
10066df78:     	ldr	x2, [x8, #0x190]
10066df7c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066df80:     	ldr	x8, [x8, #0x7a8]
10066df84:     	ldr	x3, [x8, #0x18]
10066df88:     	mov	x0, x23
10066df8c:     	ldr	x1, [sp, #0x68]
10066df90:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10066df94:     	cbz	x0, 0x10066e2cc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x15e0>
10066df98:     	mov	x8, x0
10066df9c:     	str	w25, [x24, #0x28]
10066dfa0:     	mov	x0, x23
10066dfa4:     	mov	x1, x20
10066dfa8:     	mov	x25, x8
10066dfac:     	mov	x2, x8
10066dfb0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10066dfb4:     	str	x0, [sp, #0x60]
10066dfb8:     	ldr	x8, [x20]
10066dfbc:     	subs	x8, x8, #0x1
10066dfc0:     	str	x8, [x20]
10066dfc4:     	b.eq	0x10066e328 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x163c>
10066dfc8:     	ldr	x8, [x25]
10066dfcc:     	subs	x8, x8, #0x1
10066dfd0:     	str	x8, [x25]
10066dfd4:     	b.eq	0x10066e348 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x165c>
10066dfd8:     	ldr	x25, [sp, #0x60]
10066dfdc:     	cbz	x25, 0x10066e360 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1674>
10066dfe0:     	cbnz	x22, 0x10066e514 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1828>
10066dfe4:     	b	0x10066e534 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1848>
10066dfe8:     	mov	x21, #0x0               ; =0
10066dfec:     	mov	x28, #0x0               ; =0
10066dff0:     	mov	x20, #0x0               ; =0
10066dff4:     	ldr	q0, [x23, #0x60]
10066dff8:     	stur	q0, [x29, #-0xc0]
10066dffc:     	ldr	x8, [x23, #0x70]
10066e000:     	stur	x8, [x29, #-0xb0]
10066e004:     	stp	xzr, xzr, [x23, #0x68]
10066e008:     	str	xzr, [x23, #0x60]
10066e00c:     	mov	w25, #0x1b              ; =27
10066e010:     	ldur	q0, [x29, #-0xc0]
10066e014:     	str	q0, [sp, #0x130]
10066e018:     	ldur	x8, [x29, #-0xb0]
10066e01c:     	str	x8, [sp, #0x140]
10066e020:     	stp	xzr, xzr, [x29, #-0xb8]
10066e024:     	stur	xzr, [x29, #-0xc0]
10066e028:     	ldr	x8, [x22]
10066e02c:     	subs	x8, x8, #0x1
10066e030:     	str	x8, [x22]
10066e034:     	b.ne	0x10066e048 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x135c>
10066e038:     	ldr	x8, [x22, #0x8]
10066e03c:     	ldr	x8, [x8, #0x30]
10066e040:     	mov	x0, x22
10066e044:     	blr	x8
10066e048:     	cbz	x27, 0x10066e06c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1380>
10066e04c:     	ldr	x8, [x27]
10066e050:     	subs	x8, x8, #0x1
10066e054:     	str	x8, [x27]
10066e058:     	b.ne	0x10066e06c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1380>
10066e05c:     	ldr	x8, [x27, #0x8]
10066e060:     	ldr	x8, [x8, #0x30]
10066e064:     	mov	x0, x27
10066e068:     	blr	x8
10066e06c:     	cbz	x21, 0x10066d8a4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xbb8>
10066e070:     	ldr	x8, [x21]
10066e074:     	subs	x8, x8, #0x1
10066e078:     	str	x8, [x21]
10066e07c:     	b.ne	0x10066d8a4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xbb8>
10066e080:     	ldr	x8, [x21, #0x8]
10066e084:     	ldr	x8, [x8, #0x30]
10066e088:     	mov	x0, x21
10066e08c:     	blr	x8
10066e090:     	b	0x10066d8a4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xbb8>
10066e094:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066e098:     	ldr	x2, [x8, #0x6d0]
10066e09c:     	sub	x1, x29, #0xc0
10066e0a0:     	mov	x0, x23
10066e0a4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10066e0a8:     	mov	x22, #0x0               ; =0
10066e0ac:     	mov	x28, #0x0               ; =0
10066e0b0:     	mov	x27, #0x0               ; =0
10066e0b4:     	mov	x26, #0x0               ; =0
10066e0b8:     	mov	x9, #0x0                ; =0
10066e0bc:     	mov	w20, #0x18              ; =24
10066e0c0:     	b	0x10066dae4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xdf8>
10066e0c4:     	sub	x1, x29, #0xc0
10066e0c8:     	mov	x0, x23
10066e0cc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10066e0d0:     	tbz	w0, #0x0, 0x10066ed6c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x2080>
10066e0d4:     	mov	w20, #0x0               ; =0
10066e0d8:     	ldur	x8, [x29, #-0xb0]
10066e0dc:     	cbz	x8, 0x10066da38 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xd4c>
10066e0e0:     	ldr	x9, [x8, #0x18]
10066e0e4:     	cmp	x9, x24
10066e0e8:     	b.ne	0x10066da38 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xd4c>
10066e0ec:     	ldr	w8, [x8, #0x24]
10066e0f0:     	str	w8, [x24, #0x28]
10066e0f4:     	b	0x10066da38 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xd4c>
10066e0f8:     	ldr	x20, [x23, #0x140]
10066e0fc:     	ldr	x8, [x20]
10066e100:     	add	x8, x8, #0x1
10066e104:     	str	x8, [x20]
10066e108:     	bl	0x10066f2ec <_module_var_accessor_backend$services$canvas_collaboration$authority_client$CollaborationError>
10066e10c:     	cbz	x0, 0x10066ed7c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x2090>
10066e110:     	mov	x1, x0
10066e114:     	mov	w8, #0x28               ; =40
10066e118:     	str	w8, [x24, #0x28]
10066e11c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066e120:     	ldr	x2, [x8, #0x7e0]
10066e124:     	mov	x0, x23
10066e128:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10066e12c:     	cbz	x0, 0x10066e790 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1aa4>
10066e130:     	stur	x0, [x29, #-0xc0]
10066e134:     	ldr	x8, [x20]
10066e138:     	add	x8, x8, #0x1
10066e13c:     	str	x8, [x20]
10066e140:     	sub	x1, x29, #0xc0
10066e144:     	mov	x0, x23
10066e148:     	mov	x2, x20
10066e14c:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
10066e150:     	b	0x10066e7a8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1abc>
10066e154:     	mov	x9, x23
10066e158:     	ldr	q0, [x9, #0x60]!
10066e15c:     	stur	q0, [x29, #-0xc0]
10066e160:     	ldr	x8, [x9, #0x10]
10066e164:     	stp	xzr, xzr, [x9]
10066e168:     	str	xzr, [x9, #0x10]
10066e16c:     	stur	x8, [x29, #-0xd0]
10066e170:     	ldur	q0, [x29, #-0xc0]
10066e174:     	stur	q0, [x29, #-0xe0]
10066e178:     	stp	xzr, xzr, [x29, #-0xb8]
10066e17c:     	stur	xzr, [x29, #-0xc0]
10066e180:     	str	x9, [sp, #0x58]
10066e184:     	ldr	x8, [x9, #0xe0]
10066e188:     	str	x8, [sp, #0x68]
10066e18c:     	cbz	x8, 0x10066e1a0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x14b4>
10066e190:     	ldr	x9, [sp, #0x68]
10066e194:     	ldr	x8, [x9]
10066e198:     	add	x8, x8, #0x1
10066e19c:     	str	x8, [x9]
10066e1a0:     	ldur	x20, [x29, #-0xd0]
10066e1a4:     	mov	x0, x24
10066e1a8:     	mov	w1, #0x1c               ; =28
10066e1ac:     	bl	0x102443930 <_MAKE_TRACEBACK>
10066e1b0:     	cbz	x20, 0x10066e1c4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x14d8>
10066e1b4:     	str	x20, [x0, #0x10]
10066e1b8:     	ldr	x8, [x20]
10066e1bc:     	add	x8, x8, #0x1
10066e1c0:     	str	x8, [x20]
10066e1c4:     	ldur	x8, [x29, #-0xd0]
10066e1c8:     	cbz	x8, 0x10066e1f4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1508>
10066e1cc:     	ldr	x9, [x8]
10066e1d0:     	subs	x9, x9, #0x1
10066e1d4:     	str	x9, [x8]
10066e1d8:     	b.ne	0x10066e1f4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1508>
10066e1dc:     	ldr	x9, [x8, #0x8]
10066e1e0:     	ldr	x9, [x9, #0x30]
10066e1e4:     	mov	x20, x0
10066e1e8:     	mov	x0, x8
10066e1ec:     	blr	x9
10066e1f0:     	mov	x0, x20
10066e1f4:     	stur	x0, [x29, #-0xd0]
10066e1f8:     	sub	x1, x29, #0xe0
10066e1fc:     	mov	x0, x23
10066e200:     	bl	0x10066ef10 <_PUBLISH_CURRENT_EXCEPTION>
10066e204:     	ldr	x8, [x23, #0x140]
10066e208:     	ldr	x1, [x8, #0x8]
10066e20c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066e210:     	ldr	x8, [x8, #0xc0]
10066e214:     	ldr	x2, [x8]
10066e218:     	mov	x0, x23
10066e21c:     	bl	0x10066f050 <_EXCEPTION_MATCH_BOOL>
10066e220:     	str	w0, [sp, #0x60]
10066e224:     	cbz	w0, 0x10066e6e0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x19f4>
10066e228:     	ldr	x8, [x23, #0x140]
10066e22c:     	ldr	x9, [x8, #0x8]
10066e230:     	ldr	x10, [x8, #0x28]
10066e234:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066e238:     	ldr	x11, [x11, #0x388]
10066e23c:     	cmp	x10, #0x0
10066e240:     	csel	x10, x11, x10, eq
10066e244:     	mov	w11, #0x1b              ; =27
10066e248:     	str	w11, [x24, #0x28]
10066e24c:     	stp	x9, x8, [x29, #-0xa0]
10066e250:     	stur	x10, [x29, #-0x90]
10066e254:     	sub	x2, x29, #0xa0
10066e258:     	mov	x0, x23
10066e25c:     	mov	x1, x21
10066e260:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10066e264:     	cbz	x0, 0x10066e2a8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x15bc>
10066e268:     	mov	x20, x0
10066e26c:     	bl	0x10066c74c <_CHECK_IF_TRUE>
10066e270:     	str	w0, [sp, #0x50]
10066e274:     	ldr	x8, [x20]
10066e278:     	subs	x8, x8, #0x1
10066e27c:     	str	x8, [x20]
10066e280:     	b.ne	0x10066e294 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x15a8>
10066e284:     	ldr	x8, [x20, #0x8]
10066e288:     	ldr	x8, [x8, #0x30]
10066e28c:     	mov	x0, x20
10066e290:     	blr	x8
10066e294:     	ldr	w8, [sp, #0x50]
10066e298:     	cbz	w8, 0x10066e6e0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x19f4>
10066e29c:     	ldr	w8, [sp, #0x50]
10066e2a0:     	cmn	w8, #0x1
10066e2a4:     	b.ne	0x10066e988 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1c9c>
10066e2a8:     	ldr	q0, [x23, #0x60]
10066e2ac:     	stur	q0, [x29, #-0xc0]
10066e2b0:     	ldr	x8, [x23, #0x70]
10066e2b4:     	stur	x8, [x29, #-0xb0]
10066e2b8:     	ldr	x8, [sp, #0x58]
10066e2bc:     	stp	xzr, xzr, [x8, #0x8]
10066e2c0:     	str	xzr, [x8]
10066e2c4:     	mov	w25, #0x1b              ; =27
10066e2c8:     	b	0x10066e710 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1a24>
10066e2cc:     	ldr	q0, [x23, #0x60]
10066e2d0:     	stur	q0, [x29, #-0xc0]
10066e2d4:     	ldr	x8, [x23, #0x70]
10066e2d8:     	stur	x8, [x29, #-0xb0]
10066e2dc:     	stp	xzr, xzr, [x23, #0x68]
10066e2e0:     	str	xzr, [x23, #0x60]
10066e2e4:     	ldr	x8, [x20]
10066e2e8:     	subs	x8, x8, #0x1
10066e2ec:     	str	x8, [x20]
10066e2f0:     	b.ne	0x10066e378 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x168c>
10066e2f4:     	ldr	x8, [x20, #0x8]
10066e2f8:     	ldr	x8, [x8, #0x30]
10066e2fc:     	mov	x0, x20
10066e300:     	blr	x8
10066e304:     	b	0x10066e378 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x168c>
10066e308:     	ldr	q0, [x23, #0x60]
10066e30c:     	stur	q0, [x29, #-0xc0]
10066e310:     	ldr	x8, [x23, #0x70]
10066e314:     	stur	x8, [x29, #-0xb0]
10066e318:     	stp	xzr, xzr, [x23, #0x68]
10066e31c:     	str	xzr, [x23, #0x60]
10066e320:     	mov	w25, #0x1b              ; =27
10066e324:     	b	0x10066e788 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1a9c>
10066e328:     	ldr	x8, [x20, #0x8]
10066e32c:     	ldr	x8, [x8, #0x30]
10066e330:     	mov	x0, x20
10066e334:     	blr	x8
10066e338:     	ldr	x8, [x25]
10066e33c:     	subs	x8, x8, #0x1
10066e340:     	str	x8, [x25]
10066e344:     	b.ne	0x10066dfd8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x12ec>
10066e348:     	ldr	x8, [x25, #0x8]
10066e34c:     	ldr	x8, [x8, #0x30]
10066e350:     	mov	x0, x25
10066e354:     	blr	x8
10066e358:     	ldr	x25, [sp, #0x60]
10066e35c:     	cbnz	x25, 0x10066dfe0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x12f4>
10066e360:     	ldr	q0, [x23, #0x60]
10066e364:     	stur	q0, [x29, #-0xc0]
10066e368:     	ldr	x8, [x23, #0x70]
10066e36c:     	stur	x8, [x29, #-0xb0]
10066e370:     	stp	xzr, xzr, [x23, #0x68]
10066e374:     	str	xzr, [x23, #0x60]
10066e378:     	ldur	q0, [x29, #-0xc0]
10066e37c:     	str	q0, [sp, #0xf0]
10066e380:     	ldur	x8, [x29, #-0xb0]
10066e384:     	str	x8, [sp, #0x100]
10066e388:     	stp	xzr, xzr, [x29, #-0xb8]
10066e38c:     	stur	xzr, [x29, #-0xc0]
10066e390:     	ldr	x25, [x23, #0x140]
10066e394:     	cbz	x25, 0x10066e3a4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x16b8>
10066e398:     	ldr	x8, [x25]
10066e39c:     	add	x8, x8, #0x1
10066e3a0:     	str	x8, [x25]
10066e3a4:     	ldr	x20, [sp, #0x100]
10066e3a8:     	mov	x0, x24
10066e3ac:     	mov	w1, #0x23               ; =35
10066e3b0:     	bl	0x102443930 <_MAKE_TRACEBACK>
10066e3b4:     	cbz	x20, 0x10066e3c8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x16dc>
10066e3b8:     	str	x20, [x0, #0x10]
10066e3bc:     	ldr	x8, [x20]
10066e3c0:     	add	x8, x8, #0x1
10066e3c4:     	str	x8, [x20]
10066e3c8:     	ldr	x8, [sp, #0x100]
10066e3cc:     	cbz	x8, 0x10066e3f8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x170c>
10066e3d0:     	ldr	x9, [x8]
10066e3d4:     	subs	x9, x9, #0x1
10066e3d8:     	str	x9, [x8]
10066e3dc:     	b.ne	0x10066e3f8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x170c>
10066e3e0:     	ldr	x9, [x8, #0x8]
10066e3e4:     	ldr	x9, [x9, #0x30]
10066e3e8:     	mov	x20, x0
10066e3ec:     	mov	x0, x8
10066e3f0:     	blr	x9
10066e3f4:     	mov	x0, x20
10066e3f8:     	str	x0, [sp, #0x100]
10066e3fc:     	add	x1, sp, #0xf0
10066e400:     	mov	x0, x23
10066e404:     	bl	0x10066ef10 <_PUBLISH_CURRENT_EXCEPTION>
10066e408:     	ldr	x8, [x23, #0x140]
10066e40c:     	ldr	x1, [x8, #0x8]
10066e410:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066e414:     	ldr	x2, [x8, #0x7b0]
10066e418:     	mov	x0, x23
10066e41c:     	bl	0x10066f050 <_EXCEPTION_MATCH_BOOL>
10066e420:     	cbz	w0, 0x10066e44c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1760>
10066e424:     	cmn	w0, #0x1
10066e428:     	b.ne	0x10066e4d4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x17e8>
10066e42c:     	ldr	q0, [x23, #0x60]
10066e430:     	stur	q0, [x29, #-0xc0]
10066e434:     	ldr	x8, [x23, #0x70]
10066e438:     	stur	x8, [x29, #-0xb0]
10066e43c:     	stp	xzr, xzr, [x23, #0x68]
10066e440:     	str	xzr, [x23, #0x60]
10066e444:     	mov	w20, #0x24              ; =36
10066e448:     	b	0x10066e47c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1790>
10066e44c:     	sub	x1, x29, #0xc0
10066e450:     	mov	x0, x23
10066e454:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10066e458:     	tbz	w0, #0x0, 0x10066ed94 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x20a8>
10066e45c:     	mov	w20, #0x0               ; =0
10066e460:     	ldur	x8, [x29, #-0xb0]
10066e464:     	cbz	x8, 0x10066e47c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1790>
10066e468:     	ldr	x9, [x8, #0x18]
10066e46c:     	cmp	x9, x24
10066e470:     	b.ne	0x10066e47c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1790>
10066e474:     	ldr	w8, [x8, #0x24]
10066e478:     	str	w8, [x24, #0x28]
10066e47c:     	ldur	q0, [x29, #-0xc0]
10066e480:     	stur	q0, [x29, #-0x80]
10066e484:     	ldur	x8, [x29, #-0xb0]
10066e488:     	stur	x8, [x29, #-0x70]
10066e48c:     	stp	xzr, xzr, [x29, #-0xb8]
10066e490:     	stur	xzr, [x29, #-0xc0]
10066e494:     	ldr	x0, [x23, #0x140]
10066e498:     	str	x25, [x23, #0x140]
10066e49c:     	cbz	x0, 0x10066e4bc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x17d0>
10066e4a0:     	ldr	x8, [x0]
10066e4a4:     	subs	x8, x8, #0x1
10066e4a8:     	str	x8, [x0]
10066e4ac:     	b.ne	0x10066e4bc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x17d0>
10066e4b0:     	ldr	x8, [x0, #0x8]
10066e4b4:     	ldr	x8, [x8, #0x30]
10066e4b8:     	blr	x8
10066e4bc:     	ldur	q0, [x29, #-0x80]
10066e4c0:     	stur	q0, [x29, #-0xc0]
10066e4c4:     	ldur	x8, [x29, #-0x70]
10066e4c8:     	stur	x8, [x29, #-0xb0]
10066e4cc:     	ldr	x0, [sp, #0x68]
10066e4d0:     	b	0x10066eac4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1dd8>
10066e4d4:     	mov	x20, x25
10066e4d8:     	mov	x0, x23
10066e4dc:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10066e4e0:     	mov	x25, x0
10066e4e4:     	cbz	x22, 0x10066e508 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x181c>
10066e4e8:     	ldr	x8, [x22]
10066e4ec:     	subs	x8, x8, #0x1
10066e4f0:     	str	x8, [x22]
10066e4f4:     	b.ne	0x10066e508 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x181c>
10066e4f8:     	ldr	x8, [x22, #0x8]
10066e4fc:     	ldr	x8, [x8, #0x30]
10066e500:     	mov	x0, x22
10066e504:     	blr	x8
10066e508:     	ldr	x22, [x23, #0x140]
10066e50c:     	str	x20, [x23, #0x140]
10066e510:     	cbz	x22, 0x10066e534 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1848>
10066e514:     	ldr	x8, [x22]
10066e518:     	subs	x8, x8, #0x1
10066e51c:     	str	x8, [x22]
10066e520:     	b.ne	0x10066e534 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1848>
10066e524:     	ldr	x8, [x22, #0x8]
10066e528:     	ldr	x8, [x8, #0x30]
10066e52c:     	mov	x0, x22
10066e530:     	blr	x8
10066e534:     	bl	0x10066f2ec <_module_var_accessor_backend$services$canvas_collaboration$authority_client$CollaborationError>
10066e538:     	str	x0, [sp, #0x58]
10066e53c:     	cbz	x0, 0x10066ed54 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x2068>
10066e540:     	adrp	x22, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10066e544:     	add	x22, x22, #0xf78
10066e548:     	ldr	x2, [x22, #0x160]
10066e54c:     	mov	x0, x23
10066e550:     	mov	x1, x25
10066e554:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066e558:     	cbz	x0, 0x10066e6b8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x19cc>
10066e55c:     	mov	x20, x0
10066e560:     	str	x25, [sp, #0x60]
10066e564:     	mov	w8, #0x26               ; =38
10066e568:     	str	w8, [x24, #0x28]
10066e56c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066e570:     	ldr	x2, [x8, #0x7c0]
10066e574:     	mov	x0, x23
10066e578:     	mov	x1, x20
10066e57c:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10066e580:     	mov	x25, x0
10066e584:     	ldr	x8, [x20]
10066e588:     	subs	x8, x8, #0x1
10066e58c:     	str	x8, [x20]
10066e590:     	b.ne	0x10066e5a4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x18b8>
10066e594:     	ldr	x8, [x20, #0x8]
10066e598:     	ldr	x8, [x8, #0x30]
10066e59c:     	mov	x0, x20
10066e5a0:     	blr	x8
10066e5a4:     	cbz	x25, 0x10066eaa4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1db8>
10066e5a8:     	ldr	x2, [x22, #0x160]
10066e5ac:     	mov	x0, x23
10066e5b0:     	ldr	x1, [sp, #0x60]
10066e5b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066e5b8:     	cbz	x0, 0x10066e7f8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1b0c>
10066e5bc:     	mov	x20, x0
10066e5c0:     	mov	w8, #0x26               ; =38
10066e5c4:     	str	w8, [x24, #0x28]
10066e5c8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066e5cc:     	ldr	x2, [x8, #0x7c8]
10066e5d0:     	mov	x0, x23
10066e5d4:     	mov	x1, x20
10066e5d8:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10066e5dc:     	mov	x22, x0
10066e5e0:     	ldr	x8, [x20]
10066e5e4:     	subs	x8, x8, #0x1
10066e5e8:     	str	x8, [x20]
10066e5ec:     	b.ne	0x10066e600 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1914>
10066e5f0:     	ldr	x8, [x20, #0x8]
10066e5f4:     	ldr	x8, [x8, #0x30]
10066e5f8:     	mov	x0, x20
10066e5fc:     	blr	x8
10066e600:     	cbz	x22, 0x10066e7f8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1b0c>
10066e604:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066e608:     	ldr	x2, [x8, #0x7d0]
10066e60c:     	mov	x0, x23
10066e610:     	ldr	x1, [sp, #0x68]
10066e614:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066e618:     	str	x0, [sp, #0x50]
10066e61c:     	cbz	x0, 0x10066e9ec <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1d00>
10066e620:     	mov	w8, #0x26               ; =38
10066e624:     	str	w8, [x24, #0x28]
10066e628:     	stp	x25, x22, [x29, #-0x80]
10066e62c:     	ldp	x8, x1, [sp, #0x50]
10066e630:     	stur	x8, [x29, #-0x70]
10066e634:     	sub	x2, x29, #0x80
10066e638:     	mov	x0, x23
10066e63c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10066e640:     	str	x0, [sp, #0x58]
10066e644:     	ldr	x8, [x25]
10066e648:     	subs	x8, x8, #0x1
10066e64c:     	str	x8, [x25]
10066e650:     	b.eq	0x10066ea48 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1d5c>
10066e654:     	ldr	x8, [x22]
10066e658:     	subs	x8, x8, #0x1
10066e65c:     	str	x8, [x22]
10066e660:     	b.eq	0x10066ea68 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1d7c>
10066e664:     	ldr	x9, [sp, #0x50]
10066e668:     	ldr	x8, [x9]
10066e66c:     	subs	x8, x8, #0x1
10066e670:     	str	x8, [x9]
10066e674:     	b.eq	0x10066ea8c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1da0>
10066e678:     	ldr	x8, [sp, #0x58]
10066e67c:     	cbz	x8, 0x10066eaa4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1db8>
10066e680:     	ldr	x8, [sp, #0x58]
10066e684:     	stur	x8, [x29, #-0xc0]
10066e688:     	ldr	x20, [sp, #0x68]
10066e68c:     	ldr	x8, [x20]
10066e690:     	add	x8, x8, #0x1
10066e694:     	str	x8, [x20]
10066e698:     	sub	x1, x29, #0xc0
10066e69c:     	mov	x0, x23
10066e6a0:     	mov	x2, x20
10066e6a4:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
10066e6a8:     	mov	x0, x20
10066e6ac:     	mov	w20, #0x26              ; =38
10066e6b0:     	ldr	x22, [sp, #0x60]
10066e6b4:     	b	0x10066eac4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1dd8>
10066e6b8:     	ldr	q0, [x23, #0x60]
10066e6bc:     	stur	q0, [x29, #-0xc0]
10066e6c0:     	ldr	x8, [x23, #0x70]
10066e6c4:     	stur	x8, [x29, #-0xb0]
10066e6c8:     	stp	xzr, xzr, [x23, #0x68]
10066e6cc:     	str	xzr, [x23, #0x60]
10066e6d0:     	mov	w20, #0x26              ; =38
10066e6d4:     	mov	x22, x25
10066e6d8:     	ldr	x0, [sp, #0x68]
10066e6dc:     	b	0x10066eac4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1dd8>
10066e6e0:     	sub	x1, x29, #0xc0
10066e6e4:     	mov	x0, x23
10066e6e8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10066e6ec:     	tbz	w0, #0x0, 0x10066eda4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x20b8>
10066e6f0:     	mov	w25, #0x0               ; =0
10066e6f4:     	ldur	x8, [x29, #-0xb0]
10066e6f8:     	cbz	x8, 0x10066e710 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1a24>
10066e6fc:     	ldr	x9, [x8, #0x18]
10066e700:     	cmp	x9, x24
10066e704:     	b.ne	0x10066e710 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1a24>
10066e708:     	ldr	w8, [x8, #0x24]
10066e70c:     	str	w8, [x24, #0x28]
10066e710:     	ldur	q0, [x29, #-0xc0]
10066e714:     	stur	q0, [x29, #-0xa0]
10066e718:     	ldur	x8, [x29, #-0xb0]
10066e71c:     	stur	x8, [x29, #-0x90]
10066e720:     	stp	xzr, xzr, [x29, #-0xb8]
10066e724:     	stur	xzr, [x29, #-0xc0]
10066e728:     	ldr	x0, [x23, #0x140]
10066e72c:     	ldr	x8, [sp, #0x68]
10066e730:     	str	x8, [x23, #0x140]
10066e734:     	cbz	x0, 0x10066e754 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1a68>
10066e738:     	ldr	x8, [x0]
10066e73c:     	subs	x8, x8, #0x1
10066e740:     	str	x8, [x0]
10066e744:     	b.ne	0x10066e754 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1a68>
10066e748:     	ldr	x8, [x0, #0x8]
10066e74c:     	ldr	x8, [x8, #0x30]
10066e750:     	blr	x8
10066e754:     	ldur	q0, [x29, #-0xa0]
10066e758:     	stur	q0, [x29, #-0x100]
10066e75c:     	ldur	x8, [x29, #-0x90]
10066e760:     	stur	x8, [x29, #-0xf0]
10066e764:     	stp	xzr, xzr, [x29, #-0xb8]
10066e768:     	stur	xzr, [x29, #-0xc0]
10066e76c:     	ldr	w8, [sp, #0x60]
10066e770:     	cbz	w8, 0x10066e924 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1c38>
10066e774:     	mov	x28, #0x0               ; =0
10066e778:     	ldur	q0, [x29, #-0xa0]
10066e77c:     	stur	q0, [x29, #-0xc0]
10066e780:     	ldur	x8, [x29, #-0x90]
10066e784:     	stur	x8, [x29, #-0xb0]
10066e788:     	mov	x20, x27
10066e78c:     	b	0x10066e010 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1324>
10066e790:     	ldr	q0, [x23, #0x60]
10066e794:     	stur	q0, [x29, #-0xc0]
10066e798:     	ldr	x8, [x23, #0x70]
10066e79c:     	stur	x8, [x29, #-0xb0]
10066e7a0:     	stp	xzr, xzr, [x23, #0x68]
10066e7a4:     	str	xzr, [x23, #0x60]
10066e7a8:     	ldur	q0, [x29, #-0xc0]
10066e7ac:     	str	q0, [sp, #0xf0]
10066e7b0:     	ldur	x8, [x29, #-0xb0]
10066e7b4:     	str	x8, [sp, #0x100]
10066e7b8:     	stp	xzr, xzr, [x29, #-0xb8]
10066e7bc:     	stur	xzr, [x29, #-0xc0]
10066e7c0:     	ldr	x8, [x20]
10066e7c4:     	subs	x8, x8, #0x1
10066e7c8:     	str	x8, [x20]
10066e7cc:     	b.ne	0x10066e7e0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1af4>
10066e7d0:     	ldr	x8, [x20, #0x8]
10066e7d4:     	ldr	x8, [x8, #0x30]
10066e7d8:     	mov	x0, x20
10066e7dc:     	blr	x8
10066e7e0:     	ldr	q0, [sp, #0xf0]
10066e7e4:     	stur	q0, [x29, #-0xc0]
10066e7e8:     	ldr	x8, [sp, #0x100]
10066e7ec:     	stur	x8, [x29, #-0xb0]
10066e7f0:     	mov	w20, #0x28              ; =40
10066e7f4:     	b	0x10066da38 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xd4c>
10066e7f8:     	ldr	q0, [x23, #0x60]
10066e7fc:     	stur	q0, [x29, #-0xc0]
10066e800:     	ldr	x8, [x23, #0x70]
10066e804:     	stur	x8, [x29, #-0xb0]
10066e808:     	stp	xzr, xzr, [x23, #0x68]
10066e80c:     	str	xzr, [x23, #0x60]
10066e810:     	ldr	x8, [x25]
10066e814:     	subs	x8, x8, #0x1
10066e818:     	str	x8, [x25]
10066e81c:     	b.ne	0x10066eabc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1dd0>
10066e820:     	ldr	x8, [x25, #0x8]
10066e824:     	ldr	x8, [x8, #0x30]
10066e828:     	mov	x0, x25
10066e82c:     	blr	x8
10066e830:     	b	0x10066eabc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1dd0>
10066e834:     	ldr	x8, [x22, #0x8]
10066e838:     	ldr	x8, [x8, #0x30]
10066e83c:     	mov	x0, x22
10066e840:     	blr	x8
10066e844:     	ldr	x8, [x27]
10066e848:     	subs	x8, x8, #0x1
10066e84c:     	str	x8, [x27]
10066e850:     	b.ne	0x10066d5f4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x908>
10066e854:     	ldr	x8, [x27, #0x8]
10066e858:     	ldr	x8, [x8, #0x30]
10066e85c:     	mov	x0, x27
10066e860:     	blr	x8
10066e864:     	ldr	x8, [x21]
10066e868:     	subs	x8, x8, #0x1
10066e86c:     	str	x8, [x21]
10066e870:     	b.ne	0x10066d604 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x918>
10066e874:     	ldr	x8, [x21, #0x8]
10066e878:     	ldr	x8, [x8, #0x30]
10066e87c:     	mov	x0, x21
10066e880:     	blr	x8
10066e884:     	bl	0x10066c628 <_module_var_accessor_backend$services$canvas_collaboration$authority_client$require>
10066e888:     	cbnz	x0, 0x10066d60c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x920>
10066e88c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066e890:     	ldr	x2, [x8, #0x630]
10066e894:     	sub	x1, x29, #0xc0
10066e898:     	mov	x0, x23
10066e89c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10066e8a0:     	mov	x22, #0x0               ; =0
10066e8a4:     	mov	w25, #0x1d              ; =29
10066e8a8:     	b	0x10066d8bc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xbd0>
10066e8ac:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066e8b0:     	ldr	x2, [x8, #0x768]
10066e8b4:     	sub	x1, x29, #0xc0
10066e8b8:     	mov	x0, x23
10066e8bc:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10066e8c0:     	ldur	x8, [x29, #-0xc0]
10066e8c4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066e8c8:     	ldr	x9, [x9, #0x388]
10066e8cc:     	cmp	x8, x9
10066e8d0:     	b.eq	0x10066e8f0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1c04>
10066e8d4:     	cbz	x8, 0x10066e8f0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1c04>
10066e8d8:     	sub	x8, x29, #0xc0
10066e8dc:     	sub	x1, x29, #0xc0
10066e8e0:     	orr	x2, x8, #0x8
10066e8e4:     	add	x3, x8, #0x10
10066e8e8:     	mov	x0, x23
10066e8ec:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10066e8f0:     	ldur	x1, [x29, #-0xb8]
10066e8f4:     	ldr	x0, [x23, #0x140]
10066e8f8:     	bl	0x10066f21c <_CHAIN_EXCEPTION>
10066e8fc:     	mov	x22, #0x0               ; =0
10066e900:     	mov	x28, #0x0               ; =0
10066e904:     	mov	w25, #0x1d              ; =29
10066e908:     	b	0x10066d8bc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xbd0>
10066e90c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066e910:     	ldr	x2, [x8, #0x618]
10066e914:     	sub	x1, x29, #0xc0
10066e918:     	mov	x0, x23
10066e91c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10066e920:     	b	0x10066dacc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xde0>
10066e924:     	mov	w8, #0x1b               ; =27
10066e928:     	str	w8, [x24, #0x28]
10066e92c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066e930:     	ldr	x2, [x8, #0x760]
10066e934:     	mov	x0, x23
10066e938:     	mov	x1, x21
10066e93c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10066e940:     	cbz	x0, 0x10066e99c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1cb0>
10066e944:     	ldr	x8, [x0]
10066e948:     	subs	x8, x8, #0x1
10066e94c:     	str	x8, [x0]
10066e950:     	b.ne	0x10066e774 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1a88>
10066e954:     	ldr	x8, [x0, #0x8]
10066e958:     	ldr	x8, [x8, #0x30]
10066e95c:     	blr	x8
10066e960:     	b	0x10066e774 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1a88>
10066e964:     	mov	x22, #0x0               ; =0
10066e968:     	ldr	q0, [x23, #0x60]
10066e96c:     	stur	q0, [x29, #-0xc0]
10066e970:     	ldr	x8, [x23, #0x70]
10066e974:     	stur	x8, [x29, #-0xb0]
10066e978:     	stp	xzr, xzr, [x23, #0x68]
10066e97c:     	str	xzr, [x23, #0x60]
10066e980:     	mov	w25, #0x1d              ; =29
10066e984:     	b	0x10066d8bc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xbd0>
10066e988:     	ldr	x0, [x23, #0x140]
10066e98c:     	ldr	x8, [sp, #0x68]
10066e990:     	str	x8, [x23, #0x140]
10066e994:     	cbnz	x0, 0x10066d5b8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x8cc>
10066e998:     	b	0x10066d5d4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x8e8>
10066e99c:     	ldr	q0, [x23, #0x60]
10066e9a0:     	stur	q0, [x29, #-0xc0]
10066e9a4:     	ldr	x8, [x23, #0x70]
10066e9a8:     	stur	x8, [x29, #-0xb0]
10066e9ac:     	ldr	x8, [sp, #0x58]
10066e9b0:     	stp	xzr, xzr, [x8, #0x8]
10066e9b4:     	str	xzr, [x8]
10066e9b8:     	sub	x0, x29, #0x100
10066e9bc:     	bl	0x10066f184 <_RELEASE_ERROR_OCCURRED_STATE>
10066e9c0:     	mov	x28, #0x0               ; =0
10066e9c4:     	b	0x10066e320 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1634>
10066e9c8:     	mov	x22, #0x0               ; =0
10066e9cc:     	ldr	q0, [x23, #0x60]
10066e9d0:     	stur	q0, [x29, #-0xc0]
10066e9d4:     	ldr	x8, [x23, #0x70]
10066e9d8:     	stur	x8, [x29, #-0xb0]
10066e9dc:     	stp	xzr, xzr, [x23, #0x68]
10066e9e0:     	str	xzr, [x23, #0x60]
10066e9e4:     	mov	w25, #0x1e              ; =30
10066e9e8:     	b	0x10066d8bc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xbd0>
10066e9ec:     	ldr	q0, [x23, #0x60]
10066e9f0:     	stur	q0, [x29, #-0xc0]
10066e9f4:     	ldr	x8, [x23, #0x70]
10066e9f8:     	stur	x8, [x29, #-0xb0]
10066e9fc:     	stp	xzr, xzr, [x23, #0x68]
10066ea00:     	str	xzr, [x23, #0x60]
10066ea04:     	ldr	x8, [x25]
10066ea08:     	subs	x8, x8, #0x1
10066ea0c:     	str	x8, [x25]
10066ea10:     	b.ne	0x10066ea24 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1d38>
10066ea14:     	ldr	x8, [x25, #0x8]
10066ea18:     	ldr	x8, [x8, #0x30]
10066ea1c:     	mov	x0, x25
10066ea20:     	blr	x8
10066ea24:     	ldr	x8, [x22]
10066ea28:     	subs	x8, x8, #0x1
10066ea2c:     	str	x8, [x22]
10066ea30:     	b.ne	0x10066eabc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1dd0>
10066ea34:     	ldr	x8, [x22, #0x8]
10066ea38:     	ldr	x8, [x8, #0x30]
10066ea3c:     	mov	x0, x22
10066ea40:     	blr	x8
10066ea44:     	b	0x10066eabc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1dd0>
10066ea48:     	ldr	x8, [x25, #0x8]
10066ea4c:     	ldr	x8, [x8, #0x30]
10066ea50:     	mov	x0, x25
10066ea54:     	blr	x8
10066ea58:     	ldr	x8, [x22]
10066ea5c:     	subs	x8, x8, #0x1
10066ea60:     	str	x8, [x22]
10066ea64:     	b.ne	0x10066e664 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1978>
10066ea68:     	ldr	x8, [x22, #0x8]
10066ea6c:     	ldr	x8, [x8, #0x30]
10066ea70:     	mov	x0, x22
10066ea74:     	blr	x8
10066ea78:     	ldr	x9, [sp, #0x50]
10066ea7c:     	ldr	x8, [x9]
10066ea80:     	subs	x8, x8, #0x1
10066ea84:     	str	x8, [x9]
10066ea88:     	b.ne	0x10066e678 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x198c>
10066ea8c:     	ldr	x0, [sp, #0x50]
10066ea90:     	ldr	x8, [x0, #0x8]
10066ea94:     	ldr	x8, [x8, #0x30]
10066ea98:     	blr	x8
10066ea9c:     	ldr	x8, [sp, #0x58]
10066eaa0:     	cbnz	x8, 0x10066e680 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1994>
10066eaa4:     	ldr	q0, [x23, #0x60]
10066eaa8:     	stur	q0, [x29, #-0xc0]
10066eaac:     	ldr	x8, [x23, #0x70]
10066eab0:     	stur	x8, [x29, #-0xb0]
10066eab4:     	stp	xzr, xzr, [x23, #0x68]
10066eab8:     	str	xzr, [x23, #0x60]
10066eabc:     	mov	w20, #0x26              ; =38
10066eac0:     	ldp	x22, x0, [sp, #0x60]
10066eac4:     	ldur	q0, [x29, #-0xc0]
10066eac8:     	str	q0, [sp, #0xd0]
10066eacc:     	ldur	x8, [x29, #-0xb0]
10066ead0:     	str	x8, [sp, #0xe0]
10066ead4:     	stp	xzr, xzr, [x29, #-0xb8]
10066ead8:     	stur	xzr, [x29, #-0xc0]
10066eadc:     	ldr	x8, [x0]
10066eae0:     	subs	x8, x8, #0x1
10066eae4:     	str	x8, [x0]
10066eae8:     	b.ne	0x10066eaf8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1e0c>
10066eaec:     	ldr	x8, [x0, #0x8]
10066eaf0:     	ldr	x8, [x8, #0x30]
10066eaf4:     	blr	x8
10066eaf8:     	ldr	q0, [sp, #0xd0]
10066eafc:     	stur	q0, [x29, #-0xc0]
10066eb00:     	ldr	x8, [sp, #0xe0]
10066eb04:     	stur	x8, [x29, #-0xb0]
10066eb08:     	b	0x10066da38 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xd4c>
10066eb0c:     	ldr	x2, [x25, #0x160]
10066eb10:     	mov	x0, x23
10066eb14:     	mov	x1, x22
10066eb18:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066eb1c:     	cbz	x0, 0x10066eba4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1eb8>
10066eb20:     	mov	x20, x0
10066eb24:     	mov	w8, #0x1f               ; =31
10066eb28:     	str	w8, [x24, #0x28]
10066eb2c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066eb30:     	ldr	x2, [x8, #0x788]
10066eb34:     	mov	x0, x23
10066eb38:     	mov	x1, x20
10066eb3c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10066eb40:     	mov	x25, x0
10066eb44:     	ldr	x8, [x20]
10066eb48:     	subs	x8, x8, #0x1
10066eb4c:     	str	x8, [x20]
10066eb50:     	b.ne	0x10066eb64 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1e78>
10066eb54:     	ldr	x8, [x20, #0x8]
10066eb58:     	ldr	x8, [x8, #0x30]
10066eb5c:     	mov	x0, x20
10066eb60:     	blr	x8
10066eb64:     	cbz	x25, 0x10066eba4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1eb8>
10066eb68:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066eb6c:     	ldr	x9, [x9, #0x3a0]
10066eb70:     	cmp	x25, x9
10066eb74:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066eb78:     	ldr	x8, [x8, #0x380]
10066eb7c:     	csel	x20, x9, x8, eq
10066eb80:     	ldr	x8, [x25]
10066eb84:     	subs	x8, x8, #0x1
10066eb88:     	str	x8, [x25]
10066eb8c:     	b.ne	0x10066d778 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xa8c>
10066eb90:     	ldr	x8, [x25, #0x8]
10066eb94:     	ldr	x8, [x8, #0x30]
10066eb98:     	mov	x0, x25
10066eb9c:     	blr	x8
10066eba0:     	b	0x10066d778 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xa8c>
10066eba4:     	ldr	q0, [x23, #0x60]
10066eba8:     	stur	q0, [x29, #-0xc0]
10066ebac:     	ldr	x8, [x23, #0x70]
10066ebb0:     	stur	x8, [x29, #-0xb0]
10066ebb4:     	stp	xzr, xzr, [x23, #0x68]
10066ebb8:     	str	xzr, [x23, #0x60]
10066ebbc:     	mov	w25, #0x1f              ; =31
10066ebc0:     	b	0x10066d8bc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xbd0>
10066ebc4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066ebc8:     	ldr	x1, [x8, #0x738]
10066ebcc:     	bl	0x10066af20 <_GET_STRING_DICT_VALUE>
10066ebd0:     	mov	x1, x0
10066ebd4:     	b	0x10066ec18 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1f2c>
10066ebd8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066ebdc:     	ldr	x2, [x8, #0x618]
10066ebe0:     	sub	x1, x29, #0xc0
10066ebe4:     	mov	x0, x23
10066ebe8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10066ebec:     	b	0x10066da34 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xd48>
10066ebf0:     	adrp	x25, 0x1025fb000 <__MergedGlobals.98+0x20>
10066ebf4:     	add	x25, x25, #0x5e0
10066ebf8:     	ldr	x1, [x25, #0x158]
10066ebfc:     	ldr	x2, [x1, #0x18]
10066ec00:     	mov	x0, x20
10066ec04:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10066ec08:     	str	x0, [x25]
10066ec0c:     	tbnz	x0, #0x3f, 0x10066ec1c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1f30>
10066ec10:     	add	x8, x22, x0, lsl #4
10066ec14:     	ldr	x1, [x8, #0x8]
10066ec18:     	cbnz	x1, 0x10066d480 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x794>
10066ec1c:     	sub	x1, x29, #0xc0
10066ec20:     	sub	x2, x29, #0xa0
10066ec24:     	mov	x0, x23
10066ec28:     	bl	0x102493000 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request.cold.1>
10066ec2c:     	tbnz	w0, #0x0, 0x10066d888 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xb9c>
10066ec30:     	ldur	x1, [x29, #-0xa0]
10066ec34:     	b	0x10066d480 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x794>
10066ec38:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10066ec3c:     	ldr	x0, [sp, #0x70]
10066ec40:     	ldr	x8, [x0, #0x8]
10066ec44:     	ldr	x8, [x8, #0x30]
10066ec48:     	blr	x8
10066ec4c:     	ldr	x8, [x26]
10066ec50:     	subs	x8, x8, #0x1
10066ec54:     	str	x8, [x26]
10066ec58:     	b.ne	0x10066d7fc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xb10>
10066ec5c:     	ldr	x8, [x26, #0x8]
10066ec60:     	ldr	x8, [x8, #0x30]
10066ec64:     	mov	x0, x26
10066ec68:     	blr	x8
10066ec6c:     	ldr	x8, [x27]
10066ec70:     	subs	x8, x8, #0x1
10066ec74:     	str	x8, [x27]
10066ec78:     	b.ne	0x10066d80c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xb20>
10066ec7c:     	ldr	x8, [x27, #0x8]
10066ec80:     	ldr	x8, [x8, #0x30]
10066ec84:     	mov	x0, x27
10066ec88:     	blr	x8
10066ec8c:     	ldr	x8, [x28]
10066ec90:     	subs	x8, x8, #0x1
10066ec94:     	str	x8, [x28]
10066ec98:     	b.ne	0x10066d81c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xb30>
10066ec9c:     	ldr	x8, [x28, #0x8]
10066eca0:     	ldr	x8, [x8, #0x30]
10066eca4:     	mov	x0, x28
10066eca8:     	blr	x8
10066ecac:     	ldr	x8, [x22]
10066ecb0:     	subs	x8, x8, #0x1
10066ecb4:     	str	x8, [x22]
10066ecb8:     	b.ne	0x10066d82c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xb40>
10066ecbc:     	ldr	x8, [x22, #0x8]
10066ecc0:     	ldr	x8, [x8, #0x30]
10066ecc4:     	mov	x0, x22
10066ecc8:     	blr	x8
10066eccc:     	ldr	x9, [sp, #0x88]
10066ecd0:     	ldr	x8, [x9]
10066ecd4:     	subs	x8, x8, #0x1
10066ecd8:     	str	x8, [x9]
10066ecdc:     	b.ne	0x10066d840 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xb54>
10066ece0:     	ldr	x0, [sp, #0x88]
10066ece4:     	ldr	x8, [x0, #0x8]
10066ece8:     	ldr	x8, [x8, #0x30]
10066ecec:     	blr	x8
10066ecf0:     	ldr	x9, [sp, #0x80]
10066ecf4:     	ldr	x8, [x9]
10066ecf8:     	subs	x8, x8, #0x1
10066ecfc:     	str	x8, [x9]
10066ed00:     	b.ne	0x10066d854 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xb68>
10066ed04:     	ldr	x0, [sp, #0x80]
10066ed08:     	ldr	x8, [x0, #0x8]
10066ed0c:     	ldr	x8, [x8, #0x30]
10066ed10:     	blr	x8
10066ed14:     	ldr	x9, [sp, #0x78]
10066ed18:     	ldr	x8, [x9]
10066ed1c:     	subs	x8, x8, #0x1
10066ed20:     	str	x8, [x9]
10066ed24:     	b.ne	0x10066ddac <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x10c0>
10066ed28:     	ldr	x0, [sp, #0x78]
10066ed2c:     	ldr	x8, [x0, #0x8]
10066ed30:     	ldr	x8, [x8, #0x30]
10066ed34:     	blr	x8
10066ed38:     	b	0x10066ddac <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x10c0>
10066ed3c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066ed40:     	ldr	x2, [x8, #0x6d0]
10066ed44:     	sub	x1, x29, #0xc0
10066ed48:     	mov	x0, x23
10066ed4c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10066ed50:     	b	0x10066e378 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x168c>
10066ed54:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066ed58:     	ldr	x2, [x8, #0x7b8]
10066ed5c:     	sub	x1, x29, #0xc0
10066ed60:     	mov	x0, x23
10066ed64:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10066ed68:     	b	0x10066e6d0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x19e4>
10066ed6c:     	mov	w20, #0x1a              ; =26
10066ed70:     	ldur	x8, [x29, #-0xb0]
10066ed74:     	cbnz	x8, 0x10066e0e0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x13f4>
10066ed78:     	b	0x10066da38 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xd4c>
10066ed7c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066ed80:     	ldr	x2, [x8, #0x7b8]
10066ed84:     	sub	x1, x29, #0xc0
10066ed88:     	mov	x0, x23
10066ed8c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10066ed90:     	b	0x10066e7a8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1abc>
10066ed94:     	mov	w20, #0x22              ; =34
10066ed98:     	ldur	x8, [x29, #-0xb0]
10066ed9c:     	cbnz	x8, 0x10066e468 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x177c>
10066eda0:     	b	0x10066e47c <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1790>
10066eda4:     	mov	w25, #0x1b              ; =27
10066eda8:     	ldur	x8, [x29, #-0xb0]
10066edac:     	cbnz	x8, 0x10066e6fc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1a10>
10066edb0:     	b	0x10066e710 <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1a24>
10066edb4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066edb8:     	ldr	x2, [x8, #0x6d0]
10066edbc:     	sub	x1, x29, #0xc0
10066edc0:     	mov	x0, x23
10066edc4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10066edc8:     	mov	x22, #0x0               ; =0
10066edcc:     	mov	w25, #0x1e              ; =30
10066edd0:     	b	0x10066d8bc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0xbd0>
10066edd4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066edd8:     	ldr	x2, [x8, #0x630]
10066eddc:     	sub	x1, x29, #0xc0
10066ede0:     	mov	x0, x23
10066ede4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10066ede8:     	b	0x10066ebbc <_impl_backend$services$canvas_collaboration$authority_client$$$function__2_request+0x1ed0>

000000010066f4dc <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket>:
10066f4dc:     	sub	sp, sp, #0xd0
10066f4e0:     	stp	x28, x27, [sp, #0x70]
10066f4e4:     	stp	x26, x25, [sp, #0x80]
10066f4e8:     	stp	x24, x23, [sp, #0x90]
10066f4ec:     	stp	x22, x21, [sp, #0xa0]
10066f4f0:     	stp	x20, x19, [sp, #0xb0]
10066f4f4:     	stp	x29, x30, [sp, #0xc0]
10066f4f8:     	add	x29, sp, #0xc0
10066f4fc:     	mov	x22, x0
10066f500:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066f504:     	ldr	x8, [x8, #0x10]
10066f508:     	ldr	x8, [x8]
10066f50c:     	stur	x8, [x29, #-0x58]
10066f510:     	ldp	x21, x20, [x2]
10066f514:     	ldr	x19, [x2, #0x10]
10066f518:     	stp	xzr, xzr, [sp, #0x20]
10066f51c:     	str	xzr, [sp, #0x30]
10066f520:     	adrp	x28, 0x1025fb000 <__MergedGlobals.98+0x20>
10066f524:     	ldr	x24, [x28, #0x5f0]
10066f528:     	cbz	x24, 0x10066f568 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x8c>
10066f52c:     	ldr	x8, [x24]
10066f530:     	cmp	x8, #0x2
10066f534:     	b.lt	0x10066f544 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x68>
10066f538:     	sub	x8, x8, #0x1
10066f53c:     	str	x8, [x24]
10066f540:     	b	0x10066f568 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x8c>
10066f544:     	ldr	x9, [x24, #0x10]
10066f548:     	cbz	x9, 0x10066f590 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0xb4>
10066f54c:     	subs	x8, x8, #0x1
10066f550:     	str	x8, [x24]
10066f554:     	b.ne	0x10066f568 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x8c>
10066f558:     	ldr	x8, [x24, #0x8]
10066f55c:     	ldr	x8, [x8, #0x30]
10066f560:     	mov	x0, x24
10066f564:     	blr	x8
10066f568:     	adrp	x23, 0x1025fb000 <__MergedGlobals.98+0x20>
10066f56c:     	add	x23, x23, #0x598
10066f570:     	ldr	x1, [x23]
10066f574:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10066f578:     	ldr	x2, [x8, #0x8e0]
10066f57c:     	mov	x0, x22
10066f580:     	mov	w3, #0x20               ; =32
10066f584:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10066f588:     	mov	x24, x0
10066f58c:     	str	x0, [x23, #0x58]
10066f590:     	ldr	x9, [x22, #0x38]
10066f594:     	add	x10, x24, #0x58
10066f598:     	ldr	x8, [x9, #0x8]
10066f59c:     	str	x8, [x24, #0x88]
10066f5a0:     	str	x10, [x9, #0x8]
10066f5a4:     	cbz	x8, 0x10066f5f0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x114>
10066f5a8:     	ldrb	w9, [x8, #0x45]
10066f5ac:     	cmp	w9, #0x1
10066f5b0:     	b.eq	0x10066f5d0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0xf4>
10066f5b4:     	ldr	x9, [x8, #0x38]
10066f5b8:     	ldr	x10, [x8, #0x20]
10066f5bc:     	ldrsw	x11, [x10, #0xa8]
10066f5c0:     	add	x10, x10, x11, lsl #1
10066f5c4:     	add	x10, x10, #0xb8
10066f5c8:     	cmp	x9, x10
10066f5cc:     	b.lo	0x10066f5f0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x114>
10066f5d0:     	ldr	x9, [x24, #0x80]
10066f5d4:     	cbz	x9, 0x10066f5f0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x114>
10066f5d8:     	ldr	x8, [x8, #0x28]
10066f5dc:     	str	x8, [x9, #0x10]
10066f5e0:     	cbz	x8, 0x10066f5f0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x114>
10066f5e4:     	ldr	x9, [x8]
10066f5e8:     	add	x9, x9, #0x1
10066f5ec:     	str	x9, [x8]
10066f5f0:     	str	wzr, [x24, #0x40]
10066f5f4:     	ldr	x8, [x24]
10066f5f8:     	add	x8, x8, #0x1
10066f5fc:     	str	x8, [x24]
10066f600:     	adrp	x26, 0x1025fb000 <__MergedGlobals.98+0x20>
10066f604:     	add	x26, x26, #0x6f0
10066f608:     	ldp	x27, x23, [x26, #0xf8]
10066f60c:     	mov	w0, #0x1                ; =1
10066f610:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10066f614:     	mov	x25, x0
10066f618:     	mov	x1, x23
10066f61c:     	mov	x2, x19
10066f620:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10066f624:     	mov	w8, #0x2b               ; =43
10066f628:     	str	w8, [x24, #0x28]
10066f62c:     	stp	x27, x25, [sp, #0x40]
10066f630:     	str	x20, [sp, #0x50]
10066f634:     	ldr	x2, [x26]
10066f638:     	add	x3, sp, #0x40
10066f63c:     	mov	x0, x22
10066f640:     	mov	x1, x21
10066f644:     	bl	0x1025756f8 <_CALL_METHOD_WITH_ARGS3>
10066f648:     	mov	x23, x0
10066f64c:     	ldr	x8, [x25]
10066f650:     	subs	x8, x8, #0x1
10066f654:     	str	x8, [x25]
10066f658:     	b.eq	0x10066f6c4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x1e8>
10066f65c:     	cbz	x23, 0x10066f6d8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x1fc>
10066f660:     	bl	0x10066c628 <_module_var_accessor_backend$services$canvas_collaboration$authority_client$require>
10066f664:     	cbz	x0, 0x10066fe14 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x938>
10066f668:     	mov	x25, x0
10066f66c:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10066f670:     	add	x28, x28, #0xf78
10066f674:     	ldr	x2, [x28, #0x160]
10066f678:     	mov	x0, x22
10066f67c:     	mov	x1, x23
10066f680:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066f684:     	cbz	x0, 0x10066fb34 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x658>
10066f688:     	mov	x27, x0
10066f68c:     	mov	w8, #0x2c               ; =44
10066f690:     	str	w8, [x24, #0x28]
10066f694:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066f698:     	ldr	x2, [x8, #0x7f8]
10066f69c:     	mov	x0, x22
10066f6a0:     	mov	x1, x27
10066f6a4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10066f6a8:     	mov	x26, x0
10066f6ac:     	ldr	x8, [x27]
10066f6b0:     	subs	x8, x8, #0x1
10066f6b4:     	str	x8, [x27]
10066f6b8:     	b.eq	0x10066f6f8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x21c>
10066f6bc:     	cbnz	x26, 0x10066f70c <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x230>
10066f6c0:     	b	0x10066fb34 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x658>
10066f6c4:     	ldr	x8, [x25, #0x8]
10066f6c8:     	ldr	x8, [x8, #0x30]
10066f6cc:     	mov	x0, x25
10066f6d0:     	blr	x8
10066f6d4:     	cbnz	x23, 0x10066f660 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x184>
10066f6d8:     	ldr	q0, [x22, #0x60]
10066f6dc:     	str	q0, [sp, #0x20]
10066f6e0:     	ldr	x8, [x22, #0x70]
10066f6e4:     	str	x8, [sp, #0x30]
10066f6e8:     	stp	xzr, xzr, [x22, #0x68]
10066f6ec:     	str	xzr, [x22, #0x60]
10066f6f0:     	mov	w1, #0x2b               ; =43
10066f6f4:     	b	0x10066fb54 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x678>
10066f6f8:     	ldr	x8, [x27, #0x8]
10066f6fc:     	ldr	x8, [x8, #0x30]
10066f700:     	mov	x0, x27
10066f704:     	blr	x8
10066f708:     	cbz	x26, 0x10066fb34 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x658>
10066f70c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066f710:     	ldr	x1, [x1, #0x2c0]
10066f714:     	mov	x0, x26
10066f718:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10066f71c:     	mov	x27, x0
10066f720:     	ldr	x8, [x26]
10066f724:     	subs	x8, x8, #0x1
10066f728:     	str	x8, [x26]
10066f72c:     	b.eq	0x10066f824 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x348>
10066f730:     	cbz	w27, 0x10066f838 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x35c>
10066f734:     	cmn	w27, #0x1
10066f738:     	b.eq	0x10066fb34 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x658>
10066f73c:     	ldr	x2, [x28, #0x160]
10066f740:     	mov	x0, x22
10066f744:     	mov	x1, x23
10066f748:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066f74c:     	cbz	x0, 0x10066fb34 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x658>
10066f750:     	mov	x26, x0
10066f754:     	mov	w8, #0x2c               ; =44
10066f758:     	str	w8, [x24, #0x28]
10066f75c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066f760:     	ldr	x2, [x8, #0x800]
10066f764:     	mov	x0, x22
10066f768:     	mov	x1, x26
10066f76c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10066f770:     	mov	x27, x0
10066f774:     	ldr	x8, [x26]
10066f778:     	subs	x8, x8, #0x1
10066f77c:     	str	x8, [x26]
10066f780:     	b.ne	0x10066f794 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x2b8>
10066f784:     	ldr	x8, [x26, #0x8]
10066f788:     	ldr	x8, [x8, #0x30]
10066f78c:     	mov	x0, x26
10066f790:     	blr	x8
10066f794:     	cbz	x27, 0x10066fb34 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x658>
10066f798:     	mov	x0, x27
10066f79c:     	mov	x1, x19
10066f7a0:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
10066f7a4:     	mov	x26, x0
10066f7a8:     	ldr	x8, [x27]
10066f7ac:     	subs	x8, x8, #0x1
10066f7b0:     	str	x8, [x27]
10066f7b4:     	b.ne	0x10066f7c8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x2ec>
10066f7b8:     	ldr	x8, [x27, #0x8]
10066f7bc:     	ldr	x8, [x8, #0x30]
10066f7c0:     	mov	x0, x27
10066f7c4:     	blr	x8
10066f7c8:     	cbz	x26, 0x10066fb34 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x658>
10066f7cc:     	mov	x0, x26
10066f7d0:     	bl	0x10066c74c <_CHECK_IF_TRUE>
10066f7d4:     	cmp	w0, #0x1
10066f7d8:     	b.eq	0x10066f9bc <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x4e0>
10066f7dc:     	cmn	w0, #0x1
10066f7e0:     	b.ne	0x10066f84c <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x370>
10066f7e4:     	ldr	q0, [x22, #0x60]
10066f7e8:     	str	q0, [sp, #0x20]
10066f7ec:     	ldr	x8, [x22, #0x70]
10066f7f0:     	str	x8, [sp, #0x30]
10066f7f4:     	stp	xzr, xzr, [x22, #0x68]
10066f7f8:     	str	xzr, [x22, #0x60]
10066f7fc:     	ldr	x8, [x26]
10066f800:     	subs	x8, x8, #0x1
10066f804:     	str	x8, [x26]
10066f808:     	adrp	x28, 0x1025fb000 <__MergedGlobals.98+0x20>
10066f80c:     	b.ne	0x10066fabc <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x5e0>
10066f810:     	ldr	x8, [x26, #0x8]
10066f814:     	ldr	x8, [x8, #0x30]
10066f818:     	mov	x0, x26
10066f81c:     	blr	x8
10066f820:     	b	0x10066fabc <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x5e0>
10066f824:     	ldr	x8, [x26, #0x8]
10066f828:     	ldr	x8, [x8, #0x30]
10066f82c:     	mov	x0, x26
10066f830:     	blr	x8
10066f834:     	cbnz	w27, 0x10066f734 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x258>
10066f838:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066f83c:     	ldr	x26, [x26, #0x380]
10066f840:     	ldr	x8, [x26]
10066f844:     	add	x8, x8, #0x1
10066f848:     	str	x8, [x26]
10066f84c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066f850:     	add	x8, x8, #0x660
10066f854:     	ldr	x9, [x8]
10066f858:     	ldr	x10, [x8, #0x1b0]
10066f85c:     	ldr	x8, [x8, #0x118]
10066f860:     	mov	w11, #0x2c              ; =44
10066f864:     	str	w11, [x24, #0x28]
10066f868:     	stp	x26, x9, [sp, #0x40]
10066f86c:     	stp	x10, x8, [sp, #0x50]
10066f870:     	add	x2, sp, #0x40
10066f874:     	mov	x0, x22
10066f878:     	mov	x1, x25
10066f87c:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10066f880:     	ldr	x8, [x26]
10066f884:     	subs	x8, x8, #0x1
10066f888:     	str	x8, [x26]
10066f88c:     	b.ne	0x10066f8a8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x3cc>
10066f890:     	ldr	x8, [x26, #0x8]
10066f894:     	ldr	x8, [x8, #0x30]
10066f898:     	mov	x25, x0
10066f89c:     	mov	x0, x26
10066f8a0:     	blr	x8
10066f8a4:     	mov	x0, x25
10066f8a8:     	adrp	x28, 0x1025fb000 <__MergedGlobals.98+0x20>
10066f8ac:     	cbz	x0, 0x10066faa4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x5c8>
10066f8b0:     	ldr	x8, [x0]
10066f8b4:     	subs	x8, x8, #0x1
10066f8b8:     	str	x8, [x0]
10066f8bc:     	b.ne	0x10066f8cc <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x3f0>
10066f8c0:     	ldr	x8, [x0, #0x8]
10066f8c4:     	ldr	x8, [x8, #0x30]
10066f8c8:     	blr	x8
10066f8cc:     	ldr	x8, [x22, #0x38]
10066f8d0:     	ldr	x9, [x8, #0x8]
10066f8d4:     	ldp	x22, x9, [x9, #0x28]
10066f8d8:     	str	x9, [x8, #0x8]
10066f8dc:     	mov	w8, #-0x1               ; =-1
10066f8e0:     	str	w8, [x22, #0x40]
10066f8e4:     	ldr	x0, [x22, #0x10]
10066f8e8:     	cbz	x0, 0x10066f90c <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x430>
10066f8ec:     	str	xzr, [x22, #0x10]
10066f8f0:     	ldr	x8, [x0]
10066f8f4:     	subs	x8, x8, #0x1
10066f8f8:     	str	x8, [x0]
10066f8fc:     	b.ne	0x10066f90c <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x430>
10066f900:     	ldr	x8, [x0, #0x8]
10066f904:     	ldr	x8, [x8, #0x30]
10066f908:     	blr	x8
10066f90c:     	ldr	x8, [x22]
10066f910:     	subs	x8, x8, #0x1
10066f914:     	str	x8, [x22]
10066f918:     	b.eq	0x10066f94c <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x470>
10066f91c:     	str	xzr, [x22, #0x88]
10066f920:     	ldr	x8, [x23]
10066f924:     	cbz	x8, 0x10066f968 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x48c>
10066f928:     	ldr	x8, [x21]
10066f92c:     	subs	x8, x8, #0x1
10066f930:     	str	x8, [x21]
10066f934:     	b.eq	0x10066f988 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x4ac>
10066f938:     	ldr	x8, [x20]
10066f93c:     	subs	x8, x8, #0x1
10066f940:     	str	x8, [x20]
10066f944:     	b.ne	0x10066fd44 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x868>
10066f948:     	b	0x10066f9a8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x4cc>
10066f94c:     	ldr	x8, [x22, #0x8]
10066f950:     	ldr	x8, [x8, #0x30]
10066f954:     	mov	x0, x22
10066f958:     	blr	x8
10066f95c:     	str	xzr, [x22, #0x88]
10066f960:     	ldr	x8, [x23]
10066f964:     	cbnz	x8, 0x10066f928 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x44c>
10066f968:     	ldr	x8, [x23, #0x8]
10066f96c:     	ldr	x8, [x8, #0x30]
10066f970:     	mov	x0, x23
10066f974:     	blr	x8
10066f978:     	ldr	x8, [x21]
10066f97c:     	subs	x8, x8, #0x1
10066f980:     	str	x8, [x21]
10066f984:     	b.ne	0x10066f938 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x45c>
10066f988:     	ldr	x8, [x21, #0x8]
10066f98c:     	ldr	x8, [x8, #0x30]
10066f990:     	mov	x0, x21
10066f994:     	blr	x8
10066f998:     	ldr	x8, [x20]
10066f99c:     	subs	x8, x8, #0x1
10066f9a0:     	str	x8, [x20]
10066f9a4:     	b.ne	0x10066fd44 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x868>
10066f9a8:     	ldr	x8, [x20, #0x8]
10066f9ac:     	ldr	x8, [x8, #0x30]
10066f9b0:     	mov	x0, x20
10066f9b4:     	blr	x8
10066f9b8:     	b	0x10066fd44 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x868>
10066f9bc:     	ldr	x8, [x26]
10066f9c0:     	subs	x8, x8, #0x1
10066f9c4:     	str	x8, [x26]
10066f9c8:     	b.ne	0x10066f9dc <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x500>
10066f9cc:     	ldr	x8, [x26, #0x8]
10066f9d0:     	ldr	x8, [x8, #0x30]
10066f9d4:     	mov	x0, x26
10066f9d8:     	blr	x8
10066f9dc:     	ldr	x2, [x28, #0x160]
10066f9e0:     	mov	x0, x22
10066f9e4:     	mov	x1, x23
10066f9e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10066f9ec:     	cbz	x0, 0x10066fb34 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x658>
10066f9f0:     	mov	x26, x0
10066f9f4:     	mov	w8, #0x2c               ; =44
10066f9f8:     	str	w8, [x24, #0x28]
10066f9fc:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066fa00:     	ldr	x2, [x8, #0x808]
10066fa04:     	mov	x0, x22
10066fa08:     	mov	x1, x26
10066fa0c:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10066fa10:     	ldr	x8, [x26]
10066fa14:     	subs	x8, x8, #0x1
10066fa18:     	str	x8, [x26]
10066fa1c:     	b.ne	0x10066fa38 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x55c>
10066fa20:     	ldr	x8, [x26, #0x8]
10066fa24:     	ldr	x8, [x8, #0x30]
10066fa28:     	mov	x27, x0
10066fa2c:     	mov	x0, x26
10066fa30:     	blr	x8
10066fa34:     	mov	x0, x27
10066fa38:     	adrp	x28, 0x1025fb000 <__MergedGlobals.98+0x20>
10066fa3c:     	cbz	x0, 0x10066faa4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x5c8>
10066fa40:     	mov	x26, x0
10066fa44:     	mov	w8, #0x2c               ; =44
10066fa48:     	str	w8, [x24, #0x28]
10066fa4c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066fa50:     	ldr	x2, [x8, #0x688]
10066fa54:     	mov	x0, x22
10066fa58:     	mov	x1, x21
10066fa5c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10066fa60:     	cbz	x0, 0x10066fac4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x5e8>
10066fa64:     	mov	x27, x0
10066fa68:     	mov	x28, x26
10066fa6c:     	mov	x0, x26
10066fa70:     	mov	x1, x27
10066fa74:     	bl	0x10243a300 <_RICH_COMPARE_GT_OBJECT_OBJECT_OBJECT>
10066fa78:     	mov	x26, x0
10066fa7c:     	ldr	x8, [x28]
10066fa80:     	subs	x8, x8, #0x1
10066fa84:     	str	x8, [x28]
10066fa88:     	b.eq	0x10066fb00 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x624>
10066fa8c:     	ldr	x8, [x27]
10066fa90:     	subs	x8, x8, #0x1
10066fa94:     	str	x8, [x27]
10066fa98:     	b.eq	0x10066fb20 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x644>
10066fa9c:     	cbnz	x26, 0x10066f84c <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x370>
10066faa0:     	b	0x10066fb34 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x658>
10066faa4:     	ldr	q0, [x22, #0x60]
10066faa8:     	str	q0, [sp, #0x20]
10066faac:     	ldr	x8, [x22, #0x70]
10066fab0:     	str	x8, [sp, #0x30]
10066fab4:     	stp	xzr, xzr, [x22, #0x68]
10066fab8:     	str	xzr, [x22, #0x60]
10066fabc:     	mov	w1, #0x2c               ; =44
10066fac0:     	b	0x10066fb54 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x678>
10066fac4:     	ldr	q0, [x22, #0x60]
10066fac8:     	str	q0, [sp, #0x20]
10066facc:     	ldr	x8, [x22, #0x70]
10066fad0:     	str	x8, [sp, #0x30]
10066fad4:     	stp	xzr, xzr, [x22, #0x68]
10066fad8:     	str	xzr, [x22, #0x60]
10066fadc:     	ldr	x8, [x26]
10066fae0:     	subs	x8, x8, #0x1
10066fae4:     	str	x8, [x26]
10066fae8:     	b.ne	0x10066fabc <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x5e0>
10066faec:     	mov	x0, x26
10066faf0:     	ldr	x8, [x26, #0x8]
10066faf4:     	ldr	x8, [x8, #0x30]
10066faf8:     	blr	x8
10066fafc:     	b	0x10066fabc <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x5e0>
10066fb00:     	ldr	x8, [x28, #0x8]
10066fb04:     	ldr	x8, [x8, #0x30]
10066fb08:     	mov	x0, x28
10066fb0c:     	blr	x8
10066fb10:     	ldr	x8, [x27]
10066fb14:     	subs	x8, x8, #0x1
10066fb18:     	str	x8, [x27]
10066fb1c:     	b.ne	0x10066fa9c <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x5c0>
10066fb20:     	ldr	x8, [x27, #0x8]
10066fb24:     	ldr	x8, [x8, #0x30]
10066fb28:     	mov	x0, x27
10066fb2c:     	blr	x8
10066fb30:     	cbnz	x26, 0x10066f84c <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x370>
10066fb34:     	ldr	q0, [x22, #0x60]
10066fb38:     	str	q0, [sp, #0x20]
10066fb3c:     	ldr	x8, [x22, #0x70]
10066fb40:     	str	x8, [sp, #0x30]
10066fb44:     	stp	xzr, xzr, [x22, #0x68]
10066fb48:     	str	xzr, [x22, #0x60]
10066fb4c:     	mov	w1, #0x2c               ; =44
10066fb50:     	adrp	x28, 0x1025fb000 <__MergedGlobals.98+0x20>
10066fb54:     	ldr	x25, [sp, #0x30]
10066fb58:     	cbz	x25, 0x10066fb8c <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x6b0>
10066fb5c:     	ldr	x8, [x25, #0x18]
10066fb60:     	cmp	x8, x24
10066fb64:     	b.eq	0x10066fbc8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x6ec>
10066fb68:     	mov	x0, x24
10066fb6c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10066fb70:     	str	x25, [x0, #0x10]
10066fb74:     	ldr	x8, [x25]
10066fb78:     	add	x8, x8, #0x1
10066fb7c:     	str	x8, [x25]
10066fb80:     	ldr	x8, [sp, #0x30]
10066fb84:     	cbnz	x8, 0x10066fb9c <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x6c0>
10066fb88:     	b	0x10066fbc4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x6e8>
10066fb8c:     	mov	x0, x24
10066fb90:     	bl	0x102443930 <_MAKE_TRACEBACK>
10066fb94:     	ldr	x8, [sp, #0x30]
10066fb98:     	cbz	x8, 0x10066fbc4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x6e8>
10066fb9c:     	ldr	x9, [x8]
10066fba0:     	subs	x9, x9, #0x1
10066fba4:     	str	x9, [x8]
10066fba8:     	b.ne	0x10066fbc4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x6e8>
10066fbac:     	ldr	x9, [x8, #0x8]
10066fbb0:     	ldr	x9, [x9, #0x30]
10066fbb4:     	mov	x25, x0
10066fbb8:     	mov	x0, x8
10066fbbc:     	blr	x9
10066fbc0:     	mov	x0, x25
10066fbc4:     	str	x0, [sp, #0x30]
10066fbc8:     	stp	x19, x23, [sp, #0x10]
10066fbcc:     	stp	x21, x20, [sp]
10066fbd0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10066fbd4:     	add	x1, x1, #0xc2b
10066fbd8:     	mov	x0, x24
10066fbdc:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10066fbe0:     	ldr	x0, [x28, #0x5f0]
10066fbe4:     	cmp	x24, x0
10066fbe8:     	b.ne	0x10066fc0c <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x730>
10066fbec:     	ldr	x8, [x0]
10066fbf0:     	subs	x8, x8, #0x1
10066fbf4:     	str	x8, [x0]
10066fbf8:     	b.ne	0x10066fc08 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x72c>
10066fbfc:     	ldr	x8, [x0, #0x8]
10066fc00:     	ldr	x8, [x8, #0x30]
10066fc04:     	blr	x8
10066fc08:     	str	xzr, [x28, #0x5f0]
10066fc0c:     	ldr	x8, [x22, #0x38]
10066fc10:     	ldr	x9, [x8, #0x8]
10066fc14:     	ldp	x24, x9, [x9, #0x28]
10066fc18:     	str	x9, [x8, #0x8]
10066fc1c:     	mov	w8, #-0x1               ; =-1
10066fc20:     	str	w8, [x24, #0x40]
10066fc24:     	ldr	x0, [x24, #0x10]
10066fc28:     	cbz	x0, 0x10066fc40 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x764>
10066fc2c:     	str	xzr, [x24, #0x10]
10066fc30:     	ldr	x8, [x0]
10066fc34:     	subs	x8, x8, #0x1
10066fc38:     	str	x8, [x0]
10066fc3c:     	b.eq	0x10066fdf4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x918>
10066fc40:     	ldr	x8, [x24]
10066fc44:     	subs	x8, x8, #0x1
10066fc48:     	str	x8, [x24]
10066fc4c:     	b.ne	0x10066fc60 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x784>
10066fc50:     	ldr	x8, [x24, #0x8]
10066fc54:     	ldr	x8, [x8, #0x30]
10066fc58:     	mov	x0, x24
10066fc5c:     	blr	x8
10066fc60:     	str	xzr, [x24, #0x88]
10066fc64:     	ldr	q0, [sp, #0x20]
10066fc68:     	str	q0, [sp, #0x40]
10066fc6c:     	ldr	x8, [sp, #0x30]
10066fc70:     	str	x8, [sp, #0x50]
10066fc74:     	stp	xzr, xzr, [sp, #0x20]
10066fc78:     	str	xzr, [sp, #0x30]
10066fc7c:     	cbz	x23, 0x10066fca0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x7c4>
10066fc80:     	ldr	x8, [x23]
10066fc84:     	subs	x8, x8, #0x1
10066fc88:     	str	x8, [x23]
10066fc8c:     	b.ne	0x10066fca0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x7c4>
10066fc90:     	ldr	x8, [x23, #0x8]
10066fc94:     	ldr	x8, [x8, #0x30]
10066fc98:     	mov	x0, x23
10066fc9c:     	blr	x8
10066fca0:     	ldr	q0, [sp, #0x40]
10066fca4:     	str	q0, [sp, #0x20]
10066fca8:     	ldr	x8, [sp, #0x50]
10066fcac:     	str	x8, [sp, #0x30]
10066fcb0:     	ldr	x8, [x21]
10066fcb4:     	subs	x8, x8, #0x1
10066fcb8:     	str	x8, [x21]
10066fcbc:     	b.eq	0x10066fda0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x8c4>
10066fcc0:     	ldr	x8, [x20]
10066fcc4:     	subs	x8, x8, #0x1
10066fcc8:     	str	x8, [x20]
10066fccc:     	b.eq	0x10066fdc0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x8e4>
10066fcd0:     	ldr	x8, [x19]
10066fcd4:     	subs	x8, x8, #0x1
10066fcd8:     	str	x8, [x19]
10066fcdc:     	b.eq	0x10066fde0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x904>
10066fce0:     	ldr	x8, [sp, #0x30]
10066fce4:     	ldp	x0, x20, [x22, #0x60]
10066fce8:     	ldr	x19, [x22, #0x70]
10066fcec:     	ldr	q0, [sp, #0x20]
10066fcf0:     	str	q0, [x22, #0x60]
10066fcf4:     	str	x8, [x22, #0x70]
10066fcf8:     	cbz	x0, 0x10066fd18 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x83c>
10066fcfc:     	ldr	x8, [x0]
10066fd00:     	subs	x8, x8, #0x1
10066fd04:     	str	x8, [x0]
10066fd08:     	b.ne	0x10066fd18 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x83c>
10066fd0c:     	ldr	x8, [x0, #0x8]
10066fd10:     	ldr	x8, [x8, #0x30]
10066fd14:     	blr	x8
10066fd18:     	cbz	x20, 0x10066fd3c <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x860>
10066fd1c:     	ldr	x8, [x20]
10066fd20:     	subs	x8, x8, #0x1
10066fd24:     	str	x8, [x20]
10066fd28:     	b.ne	0x10066fd3c <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x860>
10066fd2c:     	ldr	x8, [x20, #0x8]
10066fd30:     	ldr	x8, [x8, #0x30]
10066fd34:     	mov	x0, x20
10066fd38:     	blr	x8
10066fd3c:     	mov	x23, #0x0               ; =0
10066fd40:     	cbz	x19, 0x10066fd64 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x888>
10066fd44:     	ldr	x8, [x19]
10066fd48:     	subs	x8, x8, #0x1
10066fd4c:     	str	x8, [x19]
10066fd50:     	b.ne	0x10066fd64 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x888>
10066fd54:     	ldr	x8, [x19, #0x8]
10066fd58:     	ldr	x8, [x8, #0x30]
10066fd5c:     	mov	x0, x19
10066fd60:     	blr	x8
10066fd64:     	ldur	x8, [x29, #-0x58]
10066fd68:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066fd6c:     	ldr	x9, [x9, #0x10]
10066fd70:     	ldr	x9, [x9]
10066fd74:     	cmp	x9, x8
10066fd78:     	b.ne	0x10066fe2c <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x950>
10066fd7c:     	mov	x0, x23
10066fd80:     	ldp	x29, x30, [sp, #0xc0]
10066fd84:     	ldp	x20, x19, [sp, #0xb0]
10066fd88:     	ldp	x22, x21, [sp, #0xa0]
10066fd8c:     	ldp	x24, x23, [sp, #0x90]
10066fd90:     	ldp	x26, x25, [sp, #0x80]
10066fd94:     	ldp	x28, x27, [sp, #0x70]
10066fd98:     	add	sp, sp, #0xd0
10066fd9c:     	ret
10066fda0:     	ldr	x8, [x21, #0x8]
10066fda4:     	ldr	x8, [x8, #0x30]
10066fda8:     	mov	x0, x21
10066fdac:     	blr	x8
10066fdb0:     	ldr	x8, [x20]
10066fdb4:     	subs	x8, x8, #0x1
10066fdb8:     	str	x8, [x20]
10066fdbc:     	b.ne	0x10066fcd0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x7f4>
10066fdc0:     	ldr	x8, [x20, #0x8]
10066fdc4:     	ldr	x8, [x8, #0x30]
10066fdc8:     	mov	x0, x20
10066fdcc:     	blr	x8
10066fdd0:     	ldr	x8, [x19]
10066fdd4:     	subs	x8, x8, #0x1
10066fdd8:     	str	x8, [x19]
10066fddc:     	b.ne	0x10066fce0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x804>
10066fde0:     	ldr	x8, [x19, #0x8]
10066fde4:     	ldr	x8, [x8, #0x30]
10066fde8:     	mov	x0, x19
10066fdec:     	blr	x8
10066fdf0:     	b	0x10066fce0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x804>
10066fdf4:     	ldr	x8, [x0, #0x8]
10066fdf8:     	ldr	x8, [x8, #0x30]
10066fdfc:     	blr	x8
10066fe00:     	ldr	x8, [x24]
10066fe04:     	subs	x8, x8, #0x1
10066fe08:     	str	x8, [x24]
10066fe0c:     	b.ne	0x10066fc60 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x784>
10066fe10:     	b	0x10066fc50 <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x774>
10066fe14:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066fe18:     	ldr	x2, [x8, #0x630]
10066fe1c:     	add	x1, sp, #0x20
10066fe20:     	mov	x0, x22
10066fe24:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10066fe28:     	b	0x10066fabc <_impl_backend$services$canvas_collaboration$authority_client$$$function__3_ticket+0x5e0>
10066fe2c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

000000010066fe30 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify>:
10066fe30:     	stp	x28, x27, [sp, #-0x60]!
10066fe34:     	stp	x26, x25, [sp, #0x10]
10066fe38:     	stp	x24, x23, [sp, #0x20]
10066fe3c:     	stp	x22, x21, [sp, #0x30]
10066fe40:     	stp	x20, x19, [sp, #0x40]
10066fe44:     	stp	x29, x30, [sp, #0x50]
10066fe48:     	add	x29, sp, #0x50
10066fe4c:     	sub	sp, sp, #0x1d0
10066fe50:     	mov	x22, x0
10066fe54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066fe58:     	ldr	x8, [x8, #0x10]
10066fe5c:     	ldr	x8, [x8]
10066fe60:     	stur	x8, [x29, #-0x60]
10066fe64:     	ldp	x21, x20, [x2]
10066fe68:     	ldr	x19, [x2, #0x10]
10066fe6c:     	stp	xzr, xzr, [x29, #-0xc0]
10066fe70:     	stur	xzr, [x29, #-0xb0]
10066fe74:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066fe78:     	ldr	x23, [x8, #0x5f8]
10066fe7c:     	cbz	x23, 0x10066febc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x8c>
10066fe80:     	ldr	x8, [x23]
10066fe84:     	cmp	x8, #0x2
10066fe88:     	b.lt	0x10066fe98 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x68>
10066fe8c:     	sub	x8, x8, #0x1
10066fe90:     	str	x8, [x23]
10066fe94:     	b	0x10066febc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x8c>
10066fe98:     	ldr	x9, [x23, #0x10]
10066fe9c:     	cbz	x9, 0x10066fee4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xb4>
10066fea0:     	subs	x8, x8, #0x1
10066fea4:     	str	x8, [x23]
10066fea8:     	b.ne	0x10066febc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x8c>
10066feac:     	ldr	x8, [x23, #0x8]
10066feb0:     	ldr	x8, [x8, #0x30]
10066feb4:     	mov	x0, x23
10066feb8:     	blr	x8
10066febc:     	adrp	x24, 0x1025fb000 <__MergedGlobals.98+0x20>
10066fec0:     	add	x24, x24, #0x5a0
10066fec4:     	ldr	x1, [x24]
10066fec8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10066fecc:     	ldr	x2, [x8, #0x8e0]
10066fed0:     	mov	x0, x22
10066fed4:     	mov	w3, #0x30               ; =48
10066fed8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10066fedc:     	mov	x23, x0
10066fee0:     	str	x0, [x24, #0x58]
10066fee4:     	ldr	x9, [x22, #0x38]
10066fee8:     	add	x10, x23, #0x58
10066feec:     	ldr	x8, [x9, #0x8]
10066fef0:     	str	x8, [x23, #0x88]
10066fef4:     	str	x10, [x9, #0x8]
10066fef8:     	cbz	x8, 0x10066ff44 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x114>
10066fefc:     	ldrb	w9, [x8, #0x45]
10066ff00:     	cmp	w9, #0x1
10066ff04:     	b.eq	0x10066ff24 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xf4>
10066ff08:     	ldr	x9, [x8, #0x38]
10066ff0c:     	ldr	x10, [x8, #0x20]
10066ff10:     	ldrsw	x11, [x10, #0xa8]
10066ff14:     	add	x10, x10, x11, lsl #1
10066ff18:     	add	x10, x10, #0xb8
10066ff1c:     	cmp	x9, x10
10066ff20:     	b.lo	0x10066ff44 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x114>
10066ff24:     	ldr	x9, [x23, #0x80]
10066ff28:     	cbz	x9, 0x10066ff44 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x114>
10066ff2c:     	ldr	x8, [x8, #0x28]
10066ff30:     	str	x8, [x9, #0x10]
10066ff34:     	cbz	x8, 0x10066ff44 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x114>
10066ff38:     	ldr	x9, [x8]
10066ff3c:     	add	x9, x9, #0x1
10066ff40:     	str	x9, [x8]
10066ff44:     	str	wzr, [x23, #0x40]
10066ff48:     	ldr	x8, [x23]
10066ff4c:     	add	x8, x8, #0x1
10066ff50:     	str	x8, [x23]
10066ff54:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10066ff58:     	ldr	x0, [x8, #0x8e8]
10066ff5c:     	ldr	x24, [x0, #0x20]
10066ff60:     	ldrb	w8, [x24, #0xa]
10066ff64:     	cbz	w8, 0x100670e2c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xffc>
10066ff68:     	ldr	w8, [x24, #0xc]
10066ff6c:     	cbz	w8, 0x10066ff90 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x160>
10066ff70:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10066ff74:     	ldr	w10, [x9, #0x6a0]
10066ff78:     	cmp	w8, w10
10066ff7c:     	b.ne	0x10066ffb4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x184>
10066ff80:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066ff84:     	ldr	x0, [x8, #0x600]
10066ff88:     	tbz	x0, #0x3f, 0x10066ffd8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1a8>
10066ff8c:     	b	0x100670e8c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x105c>
10066ff90:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10066ff94:     	ldr	w8, [x9, #0x684]
10066ff98:     	add	w10, w8, #0x1
10066ff9c:     	str	w10, [x9, #0x684]
10066ffa0:     	str	w8, [x24, #0xc]
10066ffa4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10066ffa8:     	ldr	w10, [x9, #0x6a0]
10066ffac:     	cmp	w8, w10
10066ffb0:     	b.eq	0x10066ff80 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x150>
10066ffb4:     	str	w8, [x9, #0x6a0]
10066ffb8:     	adrp	x25, 0x1025fb000 <__MergedGlobals.98+0x20>
10066ffbc:     	add	x25, x25, #0x600
10066ffc0:     	ldr	x1, [x25, #0x218]
10066ffc4:     	ldr	x2, [x1, #0x18]
10066ffc8:     	mov	x0, x24
10066ffcc:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10066ffd0:     	str	x0, [x25]
10066ffd4:     	tbnz	x0, #0x3f, 0x100670e8c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x105c>
10066ffd8:     	ldrb	w8, [x24, #0x9]
10066ffdc:     	mov	w9, #0x1                ; =1
10066ffe0:     	lsl	x8, x9, x8
10066ffe4:     	add	x8, x24, x8
10066ffe8:     	add	x25, x8, #0x20
10066ffec:     	add	x8, x25, x0, lsl #4
10066fff0:     	ldr	x1, [x8, #0x8]
10066fff4:     	cbz	x1, 0x100670e60 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1030>
10066fff8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066fffc:     	ldr	x2, [x8, #0x820]
100670000:     	mov	x0, x22
100670004:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100670008:     	mov	x24, x0
10067000c:     	cbz	x0, 0x100670234 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x404>
100670010:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100670014:     	ldr	x2, [x8, #0x6e0]
100670018:     	mov	x0, x22
10067001c:     	mov	x1, x20
100670020:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100670024:     	cbz	x0, 0x1006702a8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x478>
100670028:     	mov	x25, x0
10067002c:     	mov	w8, #0x30               ; =48
100670030:     	str	w8, [x23, #0x28]
100670034:     	mov	x0, x22
100670038:     	mov	x1, x25
10067003c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100670040:     	mov	x26, x0
100670044:     	ldr	x8, [x25]
100670048:     	subs	x8, x8, #0x1
10067004c:     	str	x8, [x25]
100670050:     	b.eq	0x100670294 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x464>
100670054:     	cbz	x26, 0x1006702a8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x478>
100670058:     	mov	w8, #0x30               ; =48
10067005c:     	str	w8, [x23, #0x28]
100670060:     	mov	x0, x22
100670064:     	mov	x1, x24
100670068:     	mov	x2, x26
10067006c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100670070:     	mov	x25, x0
100670074:     	ldr	x8, [x24]
100670078:     	subs	x8, x8, #0x1
10067007c:     	str	x8, [x24]
100670080:     	b.eq	0x1006705d8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x7a8>
100670084:     	ldr	x8, [x26]
100670088:     	subs	x8, x8, #0x1
10067008c:     	str	x8, [x26]
100670090:     	b.eq	0x1006705f8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x7c8>
100670094:     	cbz	x25, 0x10067060c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x7dc>
100670098:     	mov	w8, #0x30               ; =48
10067009c:     	str	w8, [x23, #0x28]
1006700a0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006700a4:     	ldr	x2, [x8, #0x828]
1006700a8:     	mov	x0, x22
1006700ac:     	mov	x1, x25
1006700b0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006700b4:     	mov	x26, x0
1006700b8:     	ldr	x8, [x25]
1006700bc:     	subs	x8, x8, #0x1
1006700c0:     	str	x8, [x25]
1006700c4:     	b.eq	0x100670618 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x7e8>
1006700c8:     	cbz	x26, 0x10067062c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x7fc>
1006700cc:     	mov	x0, x22
1006700d0:     	mov	w1, #0x2                ; =2
1006700d4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006700d8:     	mov	x24, x0
1006700dc:     	str	x26, [x0, #0x18]
1006700e0:     	ldr	x8, [x19]
1006700e4:     	add	x8, x8, #0x1
1006700e8:     	str	x8, [x19]
1006700ec:     	str	x19, [x0, #0x20]
1006700f0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006700f4:     	ldr	x2, [x8, #0x6a8]
1006700f8:     	mov	x0, x22
1006700fc:     	mov	x1, x21
100670100:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100670104:     	cbz	x0, 0x100670634 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x804>
100670108:     	mov	x8, x0
10067010c:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100670110:     	add	x27, x27, #0xf78
100670114:     	ldr	x2, [x27, #0xb0]
100670118:     	mov	x0, x22
10067011c:     	str	x8, [sp, #0x78]
100670120:     	mov	x1, x8
100670124:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100670128:     	cbz	x0, 0x100670668 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x838>
10067012c:     	mov	x25, x0
100670130:     	mov	w8, #0x31               ; =49
100670134:     	str	w8, [x23, #0x28]
100670138:     	mov	x0, x22
10067013c:     	mov	x1, x25
100670140:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100670144:     	mov	x28, x0
100670148:     	ldr	x8, [x25]
10067014c:     	subs	x8, x8, #0x1
100670150:     	str	x8, [x25]
100670154:     	b.ne	0x100670168 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x338>
100670158:     	ldr	x8, [x25, #0x8]
10067015c:     	ldr	x8, [x8, #0x30]
100670160:     	mov	x0, x25
100670164:     	blr	x8
100670168:     	cbz	x28, 0x10067066c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x83c>
10067016c:     	ldr	x2, [x27, #0xb8]
100670170:     	mov	x0, x22
100670174:     	ldr	x1, [sp, #0x78]
100670178:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10067017c:     	cbz	x0, 0x10067066c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x83c>
100670180:     	str	x0, [sp, #0x70]
100670184:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100670188:     	ldr	x2, [x8, #0x6a0]
10067018c:     	mov	x0, x22
100670190:     	mov	x1, x21
100670194:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100670198:     	mov	x25, x0
10067019c:     	cbz	x0, 0x1006706a0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x870>
1006701a0:     	ldr	x2, [x27, #0x160]
1006701a4:     	mov	x0, x22
1006701a8:     	mov	x1, x25
1006701ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006701b0:     	mov	x26, x0
1006701b4:     	ldr	x8, [x25]
1006701b8:     	subs	x8, x8, #0x1
1006701bc:     	str	x8, [x25]
1006701c0:     	b.ne	0x1006701d4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x3a4>
1006701c4:     	ldr	x8, [x25, #0x8]
1006701c8:     	ldr	x8, [x8, #0x30]
1006701cc:     	mov	x0, x25
1006701d0:     	blr	x8
1006701d4:     	cbz	x26, 0x1006706a8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x878>
1006701d8:     	mov	w8, #0x32               ; =50
1006701dc:     	str	w8, [x23, #0x28]
1006701e0:     	mov	x0, x22
1006701e4:     	mov	x1, x26
1006701e8:     	mov	x2, x24
1006701ec:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006701f0:     	mov	x25, x0
1006701f4:     	ldr	x8, [x26]
1006701f8:     	subs	x8, x8, #0x1
1006701fc:     	str	x8, [x26]
100670200:     	b.ne	0x100670214 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x3e4>
100670204:     	ldr	x8, [x26, #0x8]
100670208:     	ldr	x8, [x8, #0x30]
10067020c:     	mov	x0, x26
100670210:     	blr	x8
100670214:     	cbz	x25, 0x1006706a0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x870>
100670218:     	mov	x0, x25
10067021c:     	bl	0x10066c74c <_CHECK_IF_TRUE>
100670220:     	cbz	w0, 0x100670c34 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xe04>
100670224:     	cmn	w0, #0x1
100670228:     	b.ne	0x100670bac <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xd7c>
10067022c:     	mov	x26, #0x0               ; =0
100670230:     	b	0x100670dbc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xf8c>
100670234:     	mov	x26, #0x0               ; =0
100670238:     	mov	x25, #0x0               ; =0
10067023c:     	ldr	q0, [x22, #0x60]
100670240:     	stur	q0, [x29, #-0xc0]
100670244:     	ldr	x8, [x22, #0x70]
100670248:     	stur	x8, [x29, #-0xb0]
10067024c:     	stp	xzr, xzr, [x22, #0x68]
100670250:     	str	xzr, [x22, #0x60]
100670254:     	mov	w27, #0x30              ; =48
100670258:     	mov	x28, x8
10067025c:     	cbz	x8, 0x1006702f8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x4c8>
100670260:     	ldr	x8, [x28, #0x18]
100670264:     	cmp	x8, x23
100670268:     	b.eq	0x100670338 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x508>
10067026c:     	mov	x0, x23
100670270:     	mov	x1, x27
100670274:     	bl	0x102443930 <_MAKE_TRACEBACK>
100670278:     	str	x28, [x0, #0x10]
10067027c:     	ldr	x8, [x28]
100670280:     	add	x8, x8, #0x1
100670284:     	str	x8, [x28]
100670288:     	ldur	x8, [x29, #-0xb0]
10067028c:     	cbnz	x8, 0x10067030c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x4dc>
100670290:     	b	0x100670334 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x504>
100670294:     	ldr	x8, [x25, #0x8]
100670298:     	ldr	x8, [x8, #0x30]
10067029c:     	mov	x0, x25
1006702a0:     	blr	x8
1006702a4:     	cbnz	x26, 0x100670058 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x228>
1006702a8:     	ldr	q0, [x22, #0x60]
1006702ac:     	stur	q0, [x29, #-0xc0]
1006702b0:     	ldr	x8, [x22, #0x70]
1006702b4:     	stur	x8, [x29, #-0xb0]
1006702b8:     	stp	xzr, xzr, [x22, #0x68]
1006702bc:     	str	xzr, [x22, #0x60]
1006702c0:     	ldr	x8, [x24]
1006702c4:     	subs	x8, x8, #0x1
1006702c8:     	str	x8, [x24]
1006702cc:     	b.ne	0x1006702e0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x4b0>
1006702d0:     	ldr	x8, [x24, #0x8]
1006702d4:     	ldr	x8, [x8, #0x30]
1006702d8:     	mov	x0, x24
1006702dc:     	blr	x8
1006702e0:     	mov	x24, #0x0               ; =0
1006702e4:     	mov	x26, #0x0               ; =0
1006702e8:     	mov	x25, #0x0               ; =0
1006702ec:     	mov	w27, #0x30              ; =48
1006702f0:     	ldur	x28, [x29, #-0xb0]
1006702f4:     	cbnz	x28, 0x100670260 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x430>
1006702f8:     	mov	x0, x23
1006702fc:     	mov	x1, x27
100670300:     	bl	0x102443930 <_MAKE_TRACEBACK>
100670304:     	ldur	x8, [x29, #-0xb0]
100670308:     	cbz	x8, 0x100670334 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x504>
10067030c:     	ldr	x9, [x8]
100670310:     	subs	x9, x9, #0x1
100670314:     	str	x9, [x8]
100670318:     	b.ne	0x100670334 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x504>
10067031c:     	ldr	x9, [x8, #0x8]
100670320:     	ldr	x9, [x9, #0x30]
100670324:     	mov	x27, x0
100670328:     	mov	x0, x8
10067032c:     	blr	x9
100670330:     	mov	x0, x27
100670334:     	stur	x0, [x29, #-0xb0]
100670338:     	stp	x25, x26, [sp, #0x20]
10067033c:     	stp	x19, x24, [sp, #0x10]
100670340:     	stp	x21, x20, [sp]
100670344:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100670348:     	add	x1, x1, #0xd69
10067034c:     	mov	x0, x23
100670350:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100670354:     	adrp	x27, 0x1025fb000 <__MergedGlobals.98+0x20>
100670358:     	ldr	x0, [x27, #0x5f8]
10067035c:     	cmp	x23, x0
100670360:     	b.ne	0x100670384 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x554>
100670364:     	ldr	x8, [x0]
100670368:     	subs	x8, x8, #0x1
10067036c:     	str	x8, [x0]
100670370:     	b.ne	0x100670380 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x550>
100670374:     	ldr	x8, [x0, #0x8]
100670378:     	ldr	x8, [x8, #0x30]
10067037c:     	blr	x8
100670380:     	str	xzr, [x27, #0x5f8]
100670384:     	ldr	x8, [x22, #0x38]
100670388:     	ldr	x9, [x8, #0x8]
10067038c:     	ldp	x23, x9, [x9, #0x28]
100670390:     	str	x9, [x8, #0x8]
100670394:     	mov	w8, #-0x1               ; =-1
100670398:     	str	w8, [x23, #0x40]
10067039c:     	ldr	x0, [x23, #0x10]
1006703a0:     	cbz	x0, 0x1006703b8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x588>
1006703a4:     	str	xzr, [x23, #0x10]
1006703a8:     	ldr	x8, [x0]
1006703ac:     	subs	x8, x8, #0x1
1006703b0:     	str	x8, [x0]
1006703b4:     	b.eq	0x1006705b8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x788>
1006703b8:     	ldr	x8, [x23]
1006703bc:     	subs	x8, x8, #0x1
1006703c0:     	str	x8, [x23]
1006703c4:     	b.ne	0x1006703d8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x5a8>
1006703c8:     	ldr	x8, [x23, #0x8]
1006703cc:     	ldr	x8, [x8, #0x30]
1006703d0:     	mov	x0, x23
1006703d4:     	blr	x8
1006703d8:     	str	xzr, [x23, #0x88]
1006703dc:     	ldur	q0, [x29, #-0xc0]
1006703e0:     	str	q0, [sp, #0x80]
1006703e4:     	ldur	x8, [x29, #-0xb0]
1006703e8:     	str	x8, [sp, #0x90]
1006703ec:     	stp	xzr, xzr, [x29, #-0xc0]
1006703f0:     	stur	xzr, [x29, #-0xb0]
1006703f4:     	cbz	x24, 0x100670418 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x5e8>
1006703f8:     	ldr	x8, [x24]
1006703fc:     	subs	x8, x8, #0x1
100670400:     	str	x8, [x24]
100670404:     	b.ne	0x100670418 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x5e8>
100670408:     	ldr	x8, [x24, #0x8]
10067040c:     	ldr	x8, [x8, #0x30]
100670410:     	mov	x0, x24
100670414:     	blr	x8
100670418:     	cbz	x25, 0x10067043c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x60c>
10067041c:     	ldr	x8, [x25]
100670420:     	subs	x8, x8, #0x1
100670424:     	str	x8, [x25]
100670428:     	b.ne	0x10067043c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x60c>
10067042c:     	ldr	x8, [x25, #0x8]
100670430:     	ldr	x8, [x8, #0x30]
100670434:     	mov	x0, x25
100670438:     	blr	x8
10067043c:     	cbz	x26, 0x100670460 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x630>
100670440:     	ldr	x8, [x26]
100670444:     	subs	x8, x8, #0x1
100670448:     	str	x8, [x26]
10067044c:     	b.ne	0x100670460 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x630>
100670450:     	ldr	x8, [x26, #0x8]
100670454:     	ldr	x8, [x8, #0x30]
100670458:     	mov	x0, x26
10067045c:     	blr	x8
100670460:     	ldr	q0, [sp, #0x80]
100670464:     	stur	q0, [x29, #-0xc0]
100670468:     	ldr	x8, [sp, #0x90]
10067046c:     	stur	x8, [x29, #-0xb0]
100670470:     	ldr	x8, [x21]
100670474:     	subs	x8, x8, #0x1
100670478:     	str	x8, [x21]
10067047c:     	b.eq	0x100670564 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x734>
100670480:     	ldr	x8, [x20]
100670484:     	subs	x8, x8, #0x1
100670488:     	str	x8, [x20]
10067048c:     	b.eq	0x100670584 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x754>
100670490:     	ldr	x8, [x19]
100670494:     	subs	x8, x8, #0x1
100670498:     	str	x8, [x19]
10067049c:     	b.eq	0x1006705a4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x774>
1006704a0:     	ldur	x8, [x29, #-0xb0]
1006704a4:     	ldp	x0, x20, [x22, #0x60]
1006704a8:     	ldr	x19, [x22, #0x70]
1006704ac:     	ldur	q0, [x29, #-0xc0]
1006704b0:     	str	q0, [x22, #0x60]
1006704b4:     	str	x8, [x22, #0x70]
1006704b8:     	cbz	x0, 0x1006704d8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x6a8>
1006704bc:     	ldr	x8, [x0]
1006704c0:     	subs	x8, x8, #0x1
1006704c4:     	str	x8, [x0]
1006704c8:     	b.ne	0x1006704d8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x6a8>
1006704cc:     	ldr	x8, [x0, #0x8]
1006704d0:     	ldr	x8, [x8, #0x30]
1006704d4:     	blr	x8
1006704d8:     	cbz	x20, 0x1006704fc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x6cc>
1006704dc:     	ldr	x8, [x20]
1006704e0:     	subs	x8, x8, #0x1
1006704e4:     	str	x8, [x20]
1006704e8:     	b.ne	0x1006704fc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x6cc>
1006704ec:     	ldr	x8, [x20, #0x8]
1006704f0:     	ldr	x8, [x8, #0x30]
1006704f4:     	mov	x0, x20
1006704f8:     	blr	x8
1006704fc:     	mov	x0, #0x0                ; =0
100670500:     	cbz	x19, 0x10067052c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x6fc>
100670504:     	ldr	x8, [x19]
100670508:     	subs	x8, x8, #0x1
10067050c:     	str	x8, [x19]
100670510:     	b.ne	0x10067052c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x6fc>
100670514:     	ldr	x8, [x19, #0x8]
100670518:     	ldr	x8, [x8, #0x30]
10067051c:     	mov	x20, x0
100670520:     	mov	x0, x19
100670524:     	blr	x8
100670528:     	mov	x0, x20
10067052c:     	ldur	x8, [x29, #-0x60]
100670530:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100670534:     	ldr	x9, [x9, #0x10]
100670538:     	ldr	x9, [x9]
10067053c:     	cmp	x9, x8
100670540:     	b.ne	0x1006713d0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x15a0>
100670544:     	add	sp, sp, #0x1d0
100670548:     	ldp	x29, x30, [sp, #0x50]
10067054c:     	ldp	x20, x19, [sp, #0x40]
100670550:     	ldp	x22, x21, [sp, #0x30]
100670554:     	ldp	x24, x23, [sp, #0x20]
100670558:     	ldp	x26, x25, [sp, #0x10]
10067055c:     	ldp	x28, x27, [sp], #0x60
100670560:     	ret
100670564:     	ldr	x8, [x21, #0x8]
100670568:     	ldr	x8, [x8, #0x30]
10067056c:     	mov	x0, x21
100670570:     	blr	x8
100670574:     	ldr	x8, [x20]
100670578:     	subs	x8, x8, #0x1
10067057c:     	str	x8, [x20]
100670580:     	b.ne	0x100670490 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x660>
100670584:     	ldr	x8, [x20, #0x8]
100670588:     	ldr	x8, [x8, #0x30]
10067058c:     	mov	x0, x20
100670590:     	blr	x8
100670594:     	ldr	x8, [x19]
100670598:     	subs	x8, x8, #0x1
10067059c:     	str	x8, [x19]
1006705a0:     	b.ne	0x1006704a0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x670>
1006705a4:     	ldr	x8, [x19, #0x8]
1006705a8:     	ldr	x8, [x8, #0x30]
1006705ac:     	mov	x0, x19
1006705b0:     	blr	x8
1006705b4:     	b	0x1006704a0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x670>
1006705b8:     	ldr	x8, [x0, #0x8]
1006705bc:     	ldr	x8, [x8, #0x30]
1006705c0:     	blr	x8
1006705c4:     	ldr	x8, [x23]
1006705c8:     	subs	x8, x8, #0x1
1006705cc:     	str	x8, [x23]
1006705d0:     	b.ne	0x1006703d8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x5a8>
1006705d4:     	b	0x1006703c8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x598>
1006705d8:     	ldr	x8, [x24, #0x8]
1006705dc:     	ldr	x8, [x8, #0x30]
1006705e0:     	mov	x0, x24
1006705e4:     	blr	x8
1006705e8:     	ldr	x8, [x26]
1006705ec:     	subs	x8, x8, #0x1
1006705f0:     	str	x8, [x26]
1006705f4:     	b.ne	0x100670094 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x264>
1006705f8:     	ldr	x8, [x26, #0x8]
1006705fc:     	ldr	x8, [x8, #0x30]
100670600:     	mov	x0, x26
100670604:     	blr	x8
100670608:     	cbnz	x25, 0x100670098 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x268>
10067060c:     	mov	x24, #0x0               ; =0
100670610:     	mov	x26, #0x0               ; =0
100670614:     	b	0x10067023c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x40c>
100670618:     	ldr	x8, [x25, #0x8]
10067061c:     	ldr	x8, [x8, #0x30]
100670620:     	mov	x0, x25
100670624:     	blr	x8
100670628:     	cbnz	x26, 0x1006700cc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x29c>
10067062c:     	mov	x24, #0x0               ; =0
100670630:     	b	0x100670238 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x408>
100670634:     	mov	x25, #0x0               ; =0
100670638:     	mov	x26, #0x0               ; =0
10067063c:     	ldr	q0, [x22, #0x60]
100670640:     	stur	q0, [x29, #-0xc0]
100670644:     	ldr	x8, [x22, #0x70]
100670648:     	stur	x8, [x29, #-0xb0]
10067064c:     	stp	xzr, xzr, [x22, #0x68]
100670650:     	str	xzr, [x22, #0x60]
100670654:     	str	x8, [sp, #0xb0]
100670658:     	ldur	q0, [x29, #-0xc0]
10067065c:     	str	q0, [sp, #0xa0]
100670660:     	mov	w27, #0x31              ; =49
100670664:     	b	0x1006709d4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xba4>
100670668:     	mov	x28, #0x0               ; =0
10067066c:     	mov	x8, x22
100670670:     	ldr	x9, [x8, #0x60]!
100670674:     	stur	x9, [x29, #-0xc0]
100670678:     	ldr	x11, [sp, #0x78]
10067067c:     	mov	x25, #0x0               ; =0
100670680:     	mov	x26, #0x0               ; =0
100670684:     	mov	x0, #0x0                ; =0
100670688:     	ldp	x9, x10, [x22, #0x68]
10067068c:     	stp	x9, x10, [x29, #-0xb8]
100670690:     	stp	xzr, xzr, [x8, #0x8]
100670694:     	str	xzr, [x8]
100670698:     	mov	w27, #0x31              ; =49
10067069c:     	b	0x10067091c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xaec>
1006706a0:     	mov	x26, #0x0               ; =0
1006706a4:     	b	0x1006706ac <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x87c>
1006706a8:     	mov	x25, #0x0               ; =0
1006706ac:     	ldr	q0, [x22, #0x60]
1006706b0:     	stur	q0, [x29, #-0xc0]
1006706b4:     	ldr	x8, [x22, #0x70]
1006706b8:     	stur	x8, [x29, #-0xb0]
1006706bc:     	stp	xzr, xzr, [x22, #0x68]
1006706c0:     	str	xzr, [x22, #0x60]
1006706c4:     	mov	w1, #0x32               ; =50
1006706c8:     	ldur	q0, [x29, #-0xc0]
1006706cc:     	str	q0, [sp, #0xe0]
1006706d0:     	ldur	x8, [x29, #-0xb0]
1006706d4:     	str	x8, [sp, #0xf0]
1006706d8:     	stp	xzr, xzr, [x29, #-0xb8]
1006706dc:     	stur	xzr, [x29, #-0xc0]
1006706e0:     	ldr	x9, [x22, #0x140]
1006706e4:     	cbz	x9, 0x1006706f4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x8c4>
1006706e8:     	ldr	x8, [x9]
1006706ec:     	add	x8, x8, #0x1
1006706f0:     	str	x8, [x9]
1006706f4:     	str	x9, [sp, #0x68]
1006706f8:     	ldr	x27, [sp, #0xf0]
1006706fc:     	mov	x0, x23
100670700:     	bl	0x102443930 <_MAKE_TRACEBACK>
100670704:     	cbz	x27, 0x100670718 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x8e8>
100670708:     	str	x27, [x0, #0x10]
10067070c:     	ldr	x8, [x27]
100670710:     	add	x8, x8, #0x1
100670714:     	str	x8, [x27]
100670718:     	ldr	x8, [sp, #0xf0]
10067071c:     	cbz	x8, 0x100670748 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x918>
100670720:     	ldr	x9, [x8]
100670724:     	subs	x9, x9, #0x1
100670728:     	str	x9, [x8]
10067072c:     	b.ne	0x100670748 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x918>
100670730:     	ldr	x9, [x8, #0x8]
100670734:     	ldr	x9, [x9, #0x30]
100670738:     	mov	x27, x0
10067073c:     	mov	x0, x8
100670740:     	blr	x9
100670744:     	mov	x0, x27
100670748:     	str	x0, [sp, #0xf0]
10067074c:     	add	x1, sp, #0xe0
100670750:     	mov	x0, x22
100670754:     	bl	0x10066ef10 <_PUBLISH_CURRENT_EXCEPTION>
100670758:     	ldr	x8, [x22, #0x140]
10067075c:     	ldr	x1, [x8, #0x8]
100670760:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100670764:     	ldr	x8, [x8, #0xc0]
100670768:     	ldr	x2, [x8]
10067076c:     	mov	x0, x22
100670770:     	bl	0x10066f050 <_EXCEPTION_MATCH_BOOL>
100670774:     	str	w0, [sp, #0x60]
100670778:     	cbz	w0, 0x100670820 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x9f0>
10067077c:     	ldr	x8, [x22, #0x140]
100670780:     	ldr	x9, [x8, #0x8]
100670784:     	ldr	x10, [x8, #0x28]
100670788:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10067078c:     	ldr	x11, [x11, #0x388]
100670790:     	cmp	x10, #0x0
100670794:     	csel	x10, x11, x10, eq
100670798:     	mov	w11, #0x31              ; =49
10067079c:     	str	w11, [x23, #0x28]
1006707a0:     	stp	x9, x8, [x29, #-0x80]
1006707a4:     	stur	x10, [x29, #-0x70]
1006707a8:     	sub	x2, x29, #0x80
1006707ac:     	mov	x0, x22
1006707b0:     	ldr	x1, [sp, #0x70]
1006707b4:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006707b8:     	cbz	x0, 0x100670844 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xa14>
1006707bc:     	mov	x27, x0
1006707c0:     	str	x28, [sp, #0x58]
1006707c4:     	bl	0x10066c74c <_CHECK_IF_TRUE>
1006707c8:     	mov	x28, x0
1006707cc:     	ldr	x8, [x27]
1006707d0:     	subs	x8, x8, #0x1
1006707d4:     	str	x8, [x27]
1006707d8:     	b.ne	0x1006707ec <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x9bc>
1006707dc:     	ldr	x8, [x27, #0x8]
1006707e0:     	ldr	x8, [x8, #0x30]
1006707e4:     	mov	x0, x27
1006707e8:     	blr	x8
1006707ec:     	ldr	x11, [sp, #0x78]
1006707f0:     	cbz	w28, 0x100670868 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xa38>
1006707f4:     	cmn	w28, #0x1
1006707f8:     	b.ne	0x100670a38 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xc08>
1006707fc:     	ldr	q0, [x22, #0x60]
100670800:     	stur	q0, [x29, #-0xc0]
100670804:     	ldr	x8, [x22, #0x70]
100670808:     	stur	x8, [x29, #-0xb0]
10067080c:     	stp	xzr, xzr, [x22, #0x68]
100670810:     	str	xzr, [x22, #0x60]
100670814:     	mov	w27, #0x31              ; =49
100670818:     	ldr	x28, [sp, #0x58]
10067081c:     	b	0x1006708a0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xa70>
100670820:     	sub	x1, x29, #0xc0
100670824:     	mov	x0, x22
100670828:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10067082c:     	tbz	w0, #0x0, 0x1006713bc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x158c>
100670830:     	mov	w27, #0x0               ; =0
100670834:     	ldr	x11, [sp, #0x78]
100670838:     	ldur	x8, [x29, #-0xb0]
10067083c:     	cbnz	x8, 0x10067088c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xa5c>
100670840:     	b	0x1006708a0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xa70>
100670844:     	ldr	q0, [x22, #0x60]
100670848:     	stur	q0, [x29, #-0xc0]
10067084c:     	ldr	x8, [x22, #0x70]
100670850:     	stur	x8, [x29, #-0xb0]
100670854:     	stp	xzr, xzr, [x22, #0x68]
100670858:     	str	xzr, [x22, #0x60]
10067085c:     	mov	w27, #0x31              ; =49
100670860:     	ldr	x11, [sp, #0x78]
100670864:     	b	0x1006708a0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xa70>
100670868:     	sub	x1, x29, #0xc0
10067086c:     	mov	x0, x22
100670870:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100670874:     	tbz	w0, #0x0, 0x1006713d4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x15a4>
100670878:     	mov	w27, #0x0               ; =0
10067087c:     	ldr	x28, [sp, #0x58]
100670880:     	ldr	x11, [sp, #0x78]
100670884:     	ldur	x8, [x29, #-0xb0]
100670888:     	cbz	x8, 0x1006708a0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xa70>
10067088c:     	ldr	x9, [x8, #0x18]
100670890:     	cmp	x9, x23
100670894:     	b.ne	0x1006708a0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xa70>
100670898:     	ldr	w8, [x8, #0x24]
10067089c:     	str	w8, [x23, #0x28]
1006708a0:     	ldur	q0, [x29, #-0xc0]
1006708a4:     	stur	q0, [x29, #-0x80]
1006708a8:     	ldur	x8, [x29, #-0xb0]
1006708ac:     	stur	x8, [x29, #-0x70]
1006708b0:     	stp	xzr, xzr, [x29, #-0xb8]
1006708b4:     	stur	xzr, [x29, #-0xc0]
1006708b8:     	ldr	x0, [x22, #0x140]
1006708bc:     	ldr	x8, [sp, #0x68]
1006708c0:     	str	x8, [x22, #0x140]
1006708c4:     	cbz	x0, 0x1006708e8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xab8>
1006708c8:     	ldr	x8, [x0]
1006708cc:     	subs	x8, x8, #0x1
1006708d0:     	str	x8, [x0]
1006708d4:     	b.ne	0x1006708e8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xab8>
1006708d8:     	ldr	x8, [x0, #0x8]
1006708dc:     	ldr	x8, [x8, #0x30]
1006708e0:     	blr	x8
1006708e4:     	ldr	x11, [sp, #0x78]
1006708e8:     	ldur	q0, [x29, #-0x80]
1006708ec:     	str	q0, [sp, #0xc0]
1006708f0:     	ldur	x8, [x29, #-0x70]
1006708f4:     	str	x8, [sp, #0xd0]
1006708f8:     	stp	xzr, xzr, [x29, #-0xb8]
1006708fc:     	stur	xzr, [x29, #-0xc0]
100670900:     	ldr	w8, [sp, #0x60]
100670904:     	cbz	w8, 0x1006709f0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xbc0>
100670908:     	ldur	q0, [x29, #-0x80]
10067090c:     	stur	q0, [x29, #-0xc0]
100670910:     	ldur	x8, [x29, #-0x70]
100670914:     	stur	x8, [x29, #-0xb0]
100670918:     	ldr	x0, [sp, #0x70]
10067091c:     	ldur	q0, [x29, #-0xc0]
100670920:     	str	q0, [sp, #0xa0]
100670924:     	ldur	x8, [x29, #-0xb0]
100670928:     	str	x8, [sp, #0xb0]
10067092c:     	stp	xzr, xzr, [x29, #-0xb8]
100670930:     	stur	xzr, [x29, #-0xc0]
100670934:     	ldr	x8, [x11]
100670938:     	subs	x8, x8, #0x1
10067093c:     	str	x8, [x11]
100670940:     	b.ne	0x100670984 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xb54>
100670944:     	ldr	x8, [x11, #0x8]
100670948:     	ldr	x8, [x8, #0x30]
10067094c:     	str	x25, [sp, #0x78]
100670950:     	mov	x25, x24
100670954:     	mov	x24, x20
100670958:     	mov	x20, x21
10067095c:     	mov	x21, x28
100670960:     	mov	x28, x0
100670964:     	mov	x0, x11
100670968:     	blr	x8
10067096c:     	mov	x0, x28
100670970:     	mov	x28, x21
100670974:     	mov	x21, x20
100670978:     	mov	x20, x24
10067097c:     	mov	x24, x25
100670980:     	ldr	x25, [sp, #0x78]
100670984:     	cbz	x28, 0x1006709b4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xb84>
100670988:     	ldr	x8, [x28]
10067098c:     	subs	x8, x8, #0x1
100670990:     	str	x8, [x28]
100670994:     	b.ne	0x1006709b4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xb84>
100670998:     	ldr	x8, [x28, #0x8]
10067099c:     	ldr	x8, [x8, #0x30]
1006709a0:     	mov	x9, x28
1006709a4:     	mov	x28, x0
1006709a8:     	mov	x0, x9
1006709ac:     	blr	x8
1006709b0:     	mov	x0, x28
1006709b4:     	cbz	x0, 0x1006709d4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xba4>
1006709b8:     	ldr	x8, [x0]
1006709bc:     	subs	x8, x8, #0x1
1006709c0:     	str	x8, [x0]
1006709c4:     	b.ne	0x1006709d4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xba4>
1006709c8:     	ldr	x8, [x0, #0x8]
1006709cc:     	ldr	x8, [x8, #0x30]
1006709d0:     	blr	x8
1006709d4:     	ldr	q0, [sp, #0xa0]
1006709d8:     	stur	q0, [x29, #-0xc0]
1006709dc:     	ldr	x8, [sp, #0xb0]
1006709e0:     	stur	x8, [x29, #-0xb0]
1006709e4:     	mov	x28, x8
1006709e8:     	cbnz	x8, 0x100670260 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x430>
1006709ec:     	b	0x1006702f8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x4c8>
1006709f0:     	mov	w8, #0x31               ; =49
1006709f4:     	str	w8, [x23, #0x28]
1006709f8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006709fc:     	ldr	x2, [x8, #0x760]
100670a00:     	mov	x0, x22
100670a04:     	ldr	x1, [sp, #0x70]
100670a08:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100670a0c:     	cbz	x0, 0x100670b80 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xd50>
100670a10:     	ldr	x8, [x0]
100670a14:     	subs	x8, x8, #0x1
100670a18:     	str	x8, [x0]
100670a1c:     	ldr	x11, [sp, #0x78]
100670a20:     	b.ne	0x100670908 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xad8>
100670a24:     	ldr	x8, [x0, #0x8]
100670a28:     	ldr	x8, [x8, #0x30]
100670a2c:     	blr	x8
100670a30:     	ldr	x11, [sp, #0x78]
100670a34:     	b	0x100670908 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xad8>
100670a38:     	ldr	x0, [x22, #0x140]
100670a3c:     	ldr	x8, [sp, #0x68]
100670a40:     	str	x8, [x22, #0x140]
100670a44:     	ldr	x23, [sp, #0x58]
100670a48:     	cbz	x0, 0x100670a68 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xc38>
100670a4c:     	ldr	x8, [x0]
100670a50:     	subs	x8, x8, #0x1
100670a54:     	str	x8, [x0]
100670a58:     	b.ne	0x100670a68 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xc38>
100670a5c:     	ldr	x8, [x0, #0x8]
100670a60:     	ldr	x8, [x8, #0x30]
100670a64:     	blr	x8
100670a68:     	ldr	x0, [x22, #0x38]
100670a6c:     	bl	0x10066b2c4 <_popFrameStack>
100670a70:     	ldr	x0, [sp, #0x78]
100670a74:     	ldr	x8, [x0]
100670a78:     	subs	x8, x8, #0x1
100670a7c:     	str	x8, [x0]
100670a80:     	b.eq	0x100670ddc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xfac>
100670a84:     	ldr	x8, [x23]
100670a88:     	subs	x8, x8, #0x1
100670a8c:     	str	x8, [x23]
100670a90:     	b.eq	0x100670df8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xfc8>
100670a94:     	ldr	x0, [sp, #0x70]
100670a98:     	ldr	x8, [x0]
100670a9c:     	subs	x8, x8, #0x1
100670aa0:     	str	x8, [x0]
100670aa4:     	b.eq	0x100670e1c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xfec>
100670aa8:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100670aac:     	ldr	x0, [x0, #0x388]
100670ab0:     	ldr	x8, [x0]
100670ab4:     	add	x8, x8, #0x1
100670ab8:     	str	x8, [x0]
100670abc:     	ldr	x8, [x24]
100670ac0:     	subs	x8, x8, #0x1
100670ac4:     	str	x8, [x24]
100670ac8:     	mov	x22, x0
100670acc:     	b.ne	0x100670ae4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xcb4>
100670ad0:     	ldr	x8, [x24, #0x8]
100670ad4:     	ldr	x8, [x8, #0x30]
100670ad8:     	mov	x0, x24
100670adc:     	blr	x8
100670ae0:     	mov	x0, x22
100670ae4:     	cbz	x25, 0x100670b0c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xcdc>
100670ae8:     	ldr	x8, [x25]
100670aec:     	subs	x8, x8, #0x1
100670af0:     	str	x8, [x25]
100670af4:     	b.ne	0x100670b0c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xcdc>
100670af8:     	ldr	x8, [x25, #0x8]
100670afc:     	ldr	x8, [x8, #0x30]
100670b00:     	mov	x0, x25
100670b04:     	blr	x8
100670b08:     	mov	x0, x22
100670b0c:     	cbz	x26, 0x100670b34 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xd04>
100670b10:     	ldr	x8, [x26]
100670b14:     	subs	x8, x8, #0x1
100670b18:     	str	x8, [x26]
100670b1c:     	b.ne	0x100670b34 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xd04>
100670b20:     	ldr	x8, [x26, #0x8]
100670b24:     	ldr	x8, [x8, #0x30]
100670b28:     	mov	x0, x26
100670b2c:     	blr	x8
100670b30:     	mov	x0, x22
100670b34:     	ldr	x8, [x21]
100670b38:     	subs	x8, x8, #0x1
100670b3c:     	str	x8, [x21]
100670b40:     	b.ne	0x100670b58 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xd28>
100670b44:     	ldr	x8, [x21, #0x8]
100670b48:     	ldr	x8, [x8, #0x30]
100670b4c:     	mov	x0, x21
100670b50:     	blr	x8
100670b54:     	mov	x0, x22
100670b58:     	ldr	x8, [x20]
100670b5c:     	subs	x8, x8, #0x1
100670b60:     	str	x8, [x20]
100670b64:     	b.ne	0x100670504 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x6d4>
100670b68:     	ldr	x8, [x20, #0x8]
100670b6c:     	ldr	x8, [x8, #0x30]
100670b70:     	mov	x0, x20
100670b74:     	blr	x8
100670b78:     	mov	x0, x22
100670b7c:     	b	0x100670504 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x6d4>
100670b80:     	ldr	q0, [x22, #0x60]
100670b84:     	stur	q0, [x29, #-0xc0]
100670b88:     	ldr	x8, [x22, #0x70]
100670b8c:     	stur	x8, [x29, #-0xb0]
100670b90:     	stp	xzr, xzr, [x22, #0x68]
100670b94:     	str	xzr, [x22, #0x60]
100670b98:     	add	x0, sp, #0xc0
100670b9c:     	bl	0x10066f184 <_RELEASE_ERROR_OCCURRED_STATE>
100670ba0:     	mov	w27, #0x31              ; =49
100670ba4:     	ldr	x11, [sp, #0x78]
100670ba8:     	b	0x100670918 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xae8>
100670bac:     	ldr	x2, [x27, #0x10]
100670bb0:     	mov	x0, x22
100670bb4:     	mov	x1, x25
100670bb8:     	mov	x3, #0x0                ; =0
100670bbc:     	bl	0x100672004 <_LOOKUP_SUBSCRIPT_CONST>
100670bc0:     	mov	x26, x0
100670bc4:     	cbz	x0, 0x100670dbc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xf8c>
100670bc8:     	mov	w8, #0x33               ; =51
100670bcc:     	str	w8, [x23, #0x28]
100670bd0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100670bd4:     	ldr	x2, [x8, #0x688]
100670bd8:     	mov	x0, x22
100670bdc:     	mov	x1, x21
100670be0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100670be4:     	cbz	x0, 0x100670ea8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1078>
100670be8:     	mov	x27, x0
100670bec:     	str	x28, [sp, #0x58]
100670bf0:     	mov	x0, x26
100670bf4:     	mov	x1, x27
100670bf8:     	bl	0x102587508 <_RICH_COMPARE_GT_NBOOL_OBJECT_OBJECT>
100670bfc:     	mov	x28, x0
100670c00:     	ldr	x8, [x26]
100670c04:     	subs	x8, x8, #0x1
100670c08:     	str	x8, [x26]
100670c0c:     	b.eq	0x100670eec <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x10bc>
100670c10:     	ldr	x8, [x27]
100670c14:     	subs	x8, x8, #0x1
100670c18:     	str	x8, [x27]
100670c1c:     	b.eq	0x100670f0c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x10dc>
100670c20:     	cmp	w28, #0x1
100670c24:     	b.eq	0x100670f24 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x10f4>
100670c28:     	cmn	w28, #0x1
100670c2c:     	ldr	x28, [sp, #0x58]
100670c30:     	b.eq	0x10067022c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x3fc>
100670c34:     	str	x28, [sp, #0x58]
100670c38:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100670c3c:     	add	x8, x8, #0x6f0
100670c40:     	ldr	x28, [x8, #0x140]
100670c44:     	ldr	x26, [x8, #0x100]
100670c48:     	mov	w0, #0x1                ; =1
100670c4c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100670c50:     	mov	x27, x0
100670c54:     	mov	x1, x26
100670c58:     	mov	x2, x19
100670c5c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100670c60:     	mov	w8, #0x35               ; =53
100670c64:     	str	w8, [x23, #0x28]
100670c68:     	stp	x28, x27, [x29, #-0xa0]
100670c6c:     	stur	x20, [x29, #-0x90]
100670c70:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100670c74:     	add	x8, x8, #0x6f0
100670c78:     	ldr	x2, [x8]
100670c7c:     	sub	x3, x29, #0xa0
100670c80:     	mov	x0, x22
100670c84:     	mov	x1, x21
100670c88:     	bl	0x1025756f8 <_CALL_METHOD_WITH_ARGS3>
100670c8c:     	mov	x26, x0
100670c90:     	ldr	x8, [x27]
100670c94:     	subs	x8, x8, #0x1
100670c98:     	str	x8, [x27]
100670c9c:     	b.ne	0x100670cb0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xe80>
100670ca0:     	ldr	x8, [x27, #0x8]
100670ca4:     	ldr	x8, [x8, #0x30]
100670ca8:     	mov	x0, x27
100670cac:     	blr	x8
100670cb0:     	ldr	x28, [sp, #0x58]
100670cb4:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100670cb8:     	add	x27, x27, #0xf78
100670cbc:     	cbz	x26, 0x100670e40 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1010>
100670cc0:     	bl	0x10066c628 <_module_var_accessor_backend$services$canvas_collaboration$authority_client$require>
100670cc4:     	cbz	x0, 0x1006713ec <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x15bc>
100670cc8:     	mov	x28, x0
100670ccc:     	ldr	x2, [x27, #0x160]
100670cd0:     	mov	x0, x22
100670cd4:     	mov	x1, x26
100670cd8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100670cdc:     	cbz	x0, 0x100671608 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d8>
100670ce0:     	mov	x27, x0
100670ce4:     	str	x28, [sp, #0x68]
100670ce8:     	mov	w8, #0x36               ; =54
100670cec:     	str	w8, [x23, #0x28]
100670cf0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100670cf4:     	ldr	x2, [x8, #0x838]
100670cf8:     	mov	x0, x22
100670cfc:     	mov	x1, x27
100670d00:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100670d04:     	mov	x28, x0
100670d08:     	ldr	x8, [x27]
100670d0c:     	subs	x8, x8, #0x1
100670d10:     	str	x8, [x27]
100670d14:     	b.ne	0x100670d28 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xef8>
100670d18:     	ldr	x8, [x27, #0x8]
100670d1c:     	ldr	x8, [x8, #0x30]
100670d20:     	mov	x0, x27
100670d24:     	blr	x8
100670d28:     	cbz	x28, 0x100671608 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d8>
100670d2c:     	bl	0x1006722e0 <_module_var_accessor_backend$services$canvas_collaboration$authority_client$PROTOCOL>
100670d30:     	cbz	x0, 0x100671404 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x15d4>
100670d34:     	mov	x1, x0
100670d38:     	mov	x0, x28
100670d3c:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
100670d40:     	mov	x27, x0
100670d44:     	ldr	x8, [x28]
100670d48:     	subs	x8, x8, #0x1
100670d4c:     	str	x8, [x28]
100670d50:     	b.ne	0x100670d64 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xf34>
100670d54:     	ldr	x8, [x28, #0x8]
100670d58:     	ldr	x8, [x8, #0x30]
100670d5c:     	mov	x0, x28
100670d60:     	blr	x8
100670d64:     	cbz	x27, 0x100671608 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d8>
100670d68:     	mov	x0, x27
100670d6c:     	bl	0x10066c74c <_CHECK_IF_TRUE>
100670d70:     	cmp	w0, #0x1
100670d74:     	b.eq	0x100670fdc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x11ac>
100670d78:     	cmn	w0, #0x1
100670d7c:     	b.ne	0x1006714b8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1688>
100670d80:     	ldr	q0, [x22, #0x60]
100670d84:     	stur	q0, [x29, #-0xc0]
100670d88:     	ldr	x8, [x22, #0x70]
100670d8c:     	stur	x8, [x29, #-0xb0]
100670d90:     	stp	xzr, xzr, [x22, #0x68]
100670d94:     	str	xzr, [x22, #0x60]
100670d98:     	ldr	x8, [x27]
100670d9c:     	subs	x8, x8, #0x1
100670da0:     	str	x8, [x27]
100670da4:     	b.ne	0x100671620 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17f0>
100670da8:     	ldr	x8, [x27, #0x8]
100670dac:     	ldr	x8, [x8, #0x30]
100670db0:     	mov	x0, x27
100670db4:     	blr	x8
100670db8:     	b	0x100671620 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17f0>
100670dbc:     	ldr	q0, [x22, #0x60]
100670dc0:     	stur	q0, [x29, #-0xc0]
100670dc4:     	ldr	x8, [x22, #0x70]
100670dc8:     	stur	x8, [x29, #-0xb0]
100670dcc:     	stp	xzr, xzr, [x22, #0x68]
100670dd0:     	str	xzr, [x22, #0x60]
100670dd4:     	mov	w1, #0x33               ; =51
100670dd8:     	b	0x1006706c8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x898>
100670ddc:     	ldr	x8, [x0, #0x8]
100670de0:     	ldr	x8, [x8, #0x30]
100670de4:     	blr	x8
100670de8:     	ldr	x8, [x23]
100670dec:     	subs	x8, x8, #0x1
100670df0:     	str	x8, [x23]
100670df4:     	b.ne	0x100670a94 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xc64>
100670df8:     	ldr	x8, [x23, #0x8]
100670dfc:     	ldr	x8, [x8, #0x30]
100670e00:     	mov	x0, x23
100670e04:     	blr	x8
100670e08:     	ldr	x0, [sp, #0x70]
100670e0c:     	ldr	x8, [x0]
100670e10:     	subs	x8, x8, #0x1
100670e14:     	str	x8, [x0]
100670e18:     	b.ne	0x100670aa8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xc78>
100670e1c:     	ldr	x8, [x0, #0x8]
100670e20:     	ldr	x8, [x8, #0x30]
100670e24:     	blr	x8
100670e28:     	b	0x100670aa8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xc78>
100670e2c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100670e30:     	ldr	x1, [x8, #0x818]
100670e34:     	bl	0x10066af20 <_GET_STRING_DICT_VALUE>
100670e38:     	mov	x1, x0
100670e3c:     	b	0x100670e88 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1058>
100670e40:     	ldr	q0, [x22, #0x60]
100670e44:     	stur	q0, [x29, #-0xc0]
100670e48:     	ldr	x8, [x22, #0x70]
100670e4c:     	stur	x8, [x29, #-0xb0]
100670e50:     	stp	xzr, xzr, [x22, #0x68]
100670e54:     	str	xzr, [x22, #0x60]
100670e58:     	mov	w1, #0x35               ; =53
100670e5c:     	b	0x1006706c8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x898>
100670e60:     	adrp	x26, 0x1025fb000 <__MergedGlobals.98+0x20>
100670e64:     	add	x26, x26, #0x600
100670e68:     	ldr	x1, [x26, #0x218]
100670e6c:     	ldr	x2, [x1, #0x18]
100670e70:     	mov	x0, x24
100670e74:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100670e78:     	str	x0, [x26]
100670e7c:     	tbnz	x0, #0x3f, 0x100670e8c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x105c>
100670e80:     	add	x8, x25, x0, lsl #4
100670e84:     	ldr	x1, [x8, #0x8]
100670e88:     	cbnz	x1, 0x10066fff8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1c8>
100670e8c:     	sub	x1, x29, #0xc0
100670e90:     	sub	x2, x29, #0xa0
100670e94:     	mov	x0, x22
100670e98:     	bl	0x1024930dc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify.cold.1>
100670e9c:     	tbnz	w0, #0x0, 0x1006702e0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x4b0>
100670ea0:     	ldur	x1, [x29, #-0xa0]
100670ea4:     	b	0x10066fff8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1c8>
100670ea8:     	ldr	q0, [x22, #0x60]
100670eac:     	stur	q0, [x29, #-0xc0]
100670eb0:     	ldr	x8, [x22, #0x70]
100670eb4:     	stur	x8, [x29, #-0xb0]
100670eb8:     	stp	xzr, xzr, [x22, #0x68]
100670ebc:     	str	xzr, [x22, #0x60]
100670ec0:     	ldr	x8, [x26]
100670ec4:     	subs	x8, x8, #0x1
100670ec8:     	str	x8, [x26]
100670ecc:     	b.ne	0x100670ee0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x10b0>
100670ed0:     	ldr	x8, [x26, #0x8]
100670ed4:     	ldr	x8, [x8, #0x30]
100670ed8:     	mov	x0, x26
100670edc:     	blr	x8
100670ee0:     	mov	x26, #0x0               ; =0
100670ee4:     	mov	w1, #0x33               ; =51
100670ee8:     	b	0x1006706c8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x898>
100670eec:     	ldr	x8, [x26, #0x8]
100670ef0:     	ldr	x8, [x8, #0x30]
100670ef4:     	mov	x0, x26
100670ef8:     	blr	x8
100670efc:     	ldr	x8, [x27]
100670f00:     	subs	x8, x8, #0x1
100670f04:     	str	x8, [x27]
100670f08:     	b.ne	0x100670c20 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xdf0>
100670f0c:     	ldr	x8, [x27, #0x8]
100670f10:     	ldr	x8, [x8, #0x30]
100670f14:     	mov	x0, x27
100670f18:     	blr	x8
100670f1c:     	cmp	w28, #0x1
100670f20:     	b.ne	0x100670c28 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xdf8>
100670f24:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100670f28:     	add	x8, x8, #0xf78
100670f2c:     	ldr	x2, [x8, #0x18]
100670f30:     	mov	x0, x22
100670f34:     	mov	x1, x25
100670f38:     	mov	w3, #0x1                ; =1
100670f3c:     	bl	0x100672004 <_LOOKUP_SUBSCRIPT_CONST>
100670f40:     	cbz	x0, 0x1006712f4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x14c4>
100670f44:     	mov	x27, x0
100670f48:     	mov	x26, #0x0               ; =0
100670f4c:     	mov	w8, #0x31               ; =49
100670f50:     	str	w8, [x23, #0x28]
100670f54:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100670f58:     	ldr	x2, [x8, #0x760]
100670f5c:     	mov	x0, x22
100670f60:     	ldr	x1, [sp, #0x70]
100670f64:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100670f68:     	cbz	x0, 0x100671318 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x14e8>
100670f6c:     	ldr	x8, [x0]
100670f70:     	subs	x8, x8, #0x1
100670f74:     	str	x8, [x0]
100670f78:     	b.eq	0x100671340 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1510>
100670f7c:     	ldr	x9, [sp, #0x78]
100670f80:     	ldr	x8, [x9]
100670f84:     	subs	x8, x8, #0x1
100670f88:     	str	x8, [x9]
100670f8c:     	b.eq	0x100671360 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1530>
100670f90:     	ldr	x9, [sp, #0x58]
100670f94:     	ldr	x8, [x9]
100670f98:     	subs	x8, x8, #0x1
100670f9c:     	str	x8, [x9]
100670fa0:     	b.eq	0x100671384 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1554>
100670fa4:     	ldr	x9, [sp, #0x70]
100670fa8:     	ldr	x8, [x9]
100670fac:     	subs	x8, x8, #0x1
100670fb0:     	str	x8, [x9]
100670fb4:     	b.eq	0x1006713a8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1578>
100670fb8:     	ldr	x0, [x22, #0x38]
100670fbc:     	bl	0x10066b2c4 <_popFrameStack>
100670fc0:     	mov	x0, x27
100670fc4:     	ldr	x8, [x24]
100670fc8:     	subs	x8, x8, #0x1
100670fcc:     	str	x8, [x24]
100670fd0:     	mov	x22, x0
100670fd4:     	b.ne	0x100670ae4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xcb4>
100670fd8:     	b	0x100670ad0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xca0>
100670fdc:     	ldr	x8, [x27]
100670fe0:     	subs	x8, x8, #0x1
100670fe4:     	str	x8, [x27]
100670fe8:     	b.ne	0x100670ffc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x11cc>
100670fec:     	ldr	x8, [x27, #0x8]
100670ff0:     	ldr	x8, [x8, #0x30]
100670ff4:     	mov	x0, x27
100670ff8:     	blr	x8
100670ffc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100671000:     	add	x8, x8, #0xf78
100671004:     	ldr	x2, [x8, #0x160]
100671008:     	mov	x0, x22
10067100c:     	mov	x1, x26
100671010:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100671014:     	cbz	x0, 0x100671608 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d8>
100671018:     	mov	x27, x0
10067101c:     	mov	w8, #0x36               ; =54
100671020:     	str	w8, [x23, #0x28]
100671024:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100671028:     	ldr	x2, [x8, #0x848]
10067102c:     	mov	x0, x22
100671030:     	mov	x1, x27
100671034:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100671038:     	mov	x28, x0
10067103c:     	ldr	x8, [x27]
100671040:     	subs	x8, x8, #0x1
100671044:     	str	x8, [x27]
100671048:     	b.ne	0x10067105c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x122c>
10067104c:     	ldr	x8, [x27, #0x8]
100671050:     	ldr	x8, [x8, #0x30]
100671054:     	mov	x0, x27
100671058:     	blr	x8
10067105c:     	cbz	x28, 0x100671608 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d8>
100671060:     	bl	0x100672404 <_module_var_accessor_backend$services$canvas_collaboration$authority_client$VERSION>
100671064:     	cbz	x0, 0x100671438 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1608>
100671068:     	mov	x1, x0
10067106c:     	mov	x0, x28
100671070:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
100671074:     	mov	x27, x0
100671078:     	ldr	x8, [x28]
10067107c:     	subs	x8, x8, #0x1
100671080:     	str	x8, [x28]
100671084:     	b.ne	0x100671098 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1268>
100671088:     	ldr	x8, [x28, #0x8]
10067108c:     	ldr	x8, [x8, #0x30]
100671090:     	mov	x0, x28
100671094:     	blr	x8
100671098:     	cbz	x27, 0x100671608 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d8>
10067109c:     	mov	x0, x27
1006710a0:     	bl	0x10066c74c <_CHECK_IF_TRUE>
1006710a4:     	cmp	w0, #0x1
1006710a8:     	b.ne	0x100670d78 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xf48>
1006710ac:     	ldr	x8, [x27]
1006710b0:     	subs	x8, x8, #0x1
1006710b4:     	str	x8, [x27]
1006710b8:     	b.ne	0x1006710cc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x129c>
1006710bc:     	ldr	x8, [x27, #0x8]
1006710c0:     	ldr	x8, [x8, #0x30]
1006710c4:     	mov	x0, x27
1006710c8:     	blr	x8
1006710cc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006710d0:     	add	x8, x8, #0xf78
1006710d4:     	ldr	x2, [x8, #0x160]
1006710d8:     	mov	x0, x22
1006710dc:     	mov	x1, x26
1006710e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006710e4:     	cbz	x0, 0x100671608 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d8>
1006710e8:     	mov	x27, x0
1006710ec:     	mov	w8, #0x36               ; =54
1006710f0:     	str	w8, [x23, #0x28]
1006710f4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006710f8:     	ldr	x2, [x8, #0x800]
1006710fc:     	mov	x0, x22
100671100:     	mov	x1, x27
100671104:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100671108:     	mov	x28, x0
10067110c:     	ldr	x8, [x27]
100671110:     	subs	x8, x8, #0x1
100671114:     	str	x8, [x27]
100671118:     	b.ne	0x10067112c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x12fc>
10067111c:     	ldr	x8, [x27, #0x8]
100671120:     	ldr	x8, [x8, #0x30]
100671124:     	mov	x0, x27
100671128:     	blr	x8
10067112c:     	cbz	x28, 0x100671608 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d8>
100671130:     	mov	x0, x28
100671134:     	mov	x1, x19
100671138:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
10067113c:     	mov	x27, x0
100671140:     	ldr	x8, [x28]
100671144:     	subs	x8, x8, #0x1
100671148:     	str	x8, [x28]
10067114c:     	b.ne	0x100671160 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1330>
100671150:     	ldr	x8, [x28, #0x8]
100671154:     	ldr	x8, [x8, #0x30]
100671158:     	mov	x0, x28
10067115c:     	blr	x8
100671160:     	cbz	x27, 0x100671608 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d8>
100671164:     	mov	x0, x27
100671168:     	bl	0x10066c74c <_CHECK_IF_TRUE>
10067116c:     	cmp	w0, #0x1
100671170:     	b.ne	0x100670d78 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xf48>
100671174:     	ldr	x8, [x27]
100671178:     	subs	x8, x8, #0x1
10067117c:     	str	x8, [x27]
100671180:     	b.ne	0x100671194 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1364>
100671184:     	ldr	x8, [x27, #0x8]
100671188:     	ldr	x8, [x8, #0x30]
10067118c:     	mov	x0, x27
100671190:     	blr	x8
100671194:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100671198:     	add	x8, x8, #0xf78
10067119c:     	ldr	x2, [x8, #0x160]
1006711a0:     	mov	x0, x22
1006711a4:     	mov	x1, x26
1006711a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006711ac:     	cbz	x0, 0x100671608 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d8>
1006711b0:     	mov	x28, x0
1006711b4:     	mov	w8, #0x36               ; =54
1006711b8:     	str	w8, [x23, #0x28]
1006711bc:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006711c0:     	ldr	x2, [x8, #0x858]
1006711c4:     	mov	x0, x22
1006711c8:     	mov	x1, x28
1006711cc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006711d0:     	mov	x27, x0
1006711d4:     	ldr	x8, [x28]
1006711d8:     	subs	x8, x8, #0x1
1006711dc:     	str	x8, [x28]
1006711e0:     	b.ne	0x1006711f4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x13c4>
1006711e4:     	ldr	x8, [x28, #0x8]
1006711e8:     	ldr	x8, [x8, #0x30]
1006711ec:     	mov	x0, x28
1006711f0:     	blr	x8
1006711f4:     	cbz	x27, 0x100671608 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d8>
1006711f8:     	mov	x0, x27
1006711fc:     	bl	0x10066c74c <_CHECK_IF_TRUE>
100671200:     	cmp	w0, #0x1
100671204:     	b.ne	0x100670d78 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xf48>
100671208:     	ldr	x8, [x27]
10067120c:     	subs	x8, x8, #0x1
100671210:     	str	x8, [x27]
100671214:     	b.ne	0x100671228 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x13f8>
100671218:     	ldr	x8, [x27, #0x8]
10067121c:     	ldr	x8, [x8, #0x30]
100671220:     	mov	x0, x27
100671224:     	blr	x8
100671228:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10067122c:     	add	x8, x8, #0xf78
100671230:     	ldr	x2, [x8, #0x160]
100671234:     	mov	x0, x22
100671238:     	mov	x1, x26
10067123c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100671240:     	cbz	x0, 0x100671608 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d8>
100671244:     	mov	x27, x0
100671248:     	mov	w8, #0x36               ; =54
10067124c:     	str	w8, [x23, #0x28]
100671250:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100671254:     	ldr	x2, [x8, #0x808]
100671258:     	mov	x0, x22
10067125c:     	mov	x1, x27
100671260:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100671264:     	str	x0, [sp, #0x60]
100671268:     	ldr	x8, [x27]
10067126c:     	subs	x8, x8, #0x1
100671270:     	str	x8, [x27]
100671274:     	b.ne	0x100671288 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1458>
100671278:     	ldr	x8, [x27, #0x8]
10067127c:     	ldr	x8, [x8, #0x30]
100671280:     	mov	x0, x27
100671284:     	blr	x8
100671288:     	ldr	x8, [sp, #0x60]
10067128c:     	cbz	x8, 0x100671608 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d8>
100671290:     	mov	w8, #0x36               ; =54
100671294:     	str	w8, [x23, #0x28]
100671298:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10067129c:     	ldr	x2, [x8, #0x688]
1006712a0:     	mov	x0, x22
1006712a4:     	mov	x1, x21
1006712a8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006712ac:     	str	x0, [sp, #0x50]
1006712b0:     	cbz	x0, 0x100671444 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1614>
1006712b4:     	ldr	x28, [sp, #0x60]
1006712b8:     	mov	x0, x28
1006712bc:     	ldr	x1, [sp, #0x50]
1006712c0:     	bl	0x10243a300 <_RICH_COMPARE_GT_OBJECT_OBJECT_OBJECT>
1006712c4:     	mov	x27, x0
1006712c8:     	ldr	x8, [x28]
1006712cc:     	subs	x8, x8, #0x1
1006712d0:     	str	x8, [x28]
1006712d4:     	b.eq	0x100671480 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1650>
1006712d8:     	ldr	x9, [sp, #0x50]
1006712dc:     	ldr	x8, [x9]
1006712e0:     	subs	x8, x8, #0x1
1006712e4:     	str	x8, [x9]
1006712e8:     	b.eq	0x1006714a4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1674>
1006712ec:     	cbnz	x27, 0x1006714b8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1688>
1006712f0:     	b	0x100671608 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d8>
1006712f4:     	mov	x26, #0x0               ; =0
1006712f8:     	ldr	q0, [x22, #0x60]
1006712fc:     	stur	q0, [x29, #-0xc0]
100671300:     	ldr	x8, [x22, #0x70]
100671304:     	stur	x8, [x29, #-0xb0]
100671308:     	stp	xzr, xzr, [x22, #0x68]
10067130c:     	str	xzr, [x22, #0x60]
100671310:     	mov	w1, #0x34               ; =52
100671314:     	b	0x100671624 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17f4>
100671318:     	ldr	q0, [x22, #0x60]
10067131c:     	stur	q0, [x29, #-0xc0]
100671320:     	ldr	x8, [x22, #0x70]
100671324:     	stur	x8, [x29, #-0xb0]
100671328:     	stp	xzr, xzr, [x22, #0x68]
10067132c:     	str	xzr, [x22, #0x60]
100671330:     	mov	w27, #0x31              ; =49
100671334:     	ldr	x28, [sp, #0x58]
100671338:     	ldr	x11, [sp, #0x78]
10067133c:     	b	0x100670918 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xae8>
100671340:     	ldr	x8, [x0, #0x8]
100671344:     	ldr	x8, [x8, #0x30]
100671348:     	blr	x8
10067134c:     	ldr	x9, [sp, #0x78]
100671350:     	ldr	x8, [x9]
100671354:     	subs	x8, x8, #0x1
100671358:     	str	x8, [x9]
10067135c:     	b.ne	0x100670f90 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1160>
100671360:     	ldr	x0, [sp, #0x78]
100671364:     	ldr	x8, [x0, #0x8]
100671368:     	ldr	x8, [x8, #0x30]
10067136c:     	blr	x8
100671370:     	ldr	x9, [sp, #0x58]
100671374:     	ldr	x8, [x9]
100671378:     	subs	x8, x8, #0x1
10067137c:     	str	x8, [x9]
100671380:     	b.ne	0x100670fa4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1174>
100671384:     	mov	x0, x9
100671388:     	ldr	x8, [x9, #0x8]
10067138c:     	ldr	x8, [x8, #0x30]
100671390:     	blr	x8
100671394:     	ldr	x9, [sp, #0x70]
100671398:     	ldr	x8, [x9]
10067139c:     	subs	x8, x8, #0x1
1006713a0:     	str	x8, [x9]
1006713a4:     	b.ne	0x100670fb8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1188>
1006713a8:     	ldr	x0, [sp, #0x70]
1006713ac:     	ldr	x8, [x0, #0x8]
1006713b0:     	ldr	x8, [x8, #0x30]
1006713b4:     	blr	x8
1006713b8:     	b	0x100670fb8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1188>
1006713bc:     	mov	w27, #0x31              ; =49
1006713c0:     	ldr	x11, [sp, #0x78]
1006713c4:     	ldur	x8, [x29, #-0xb0]
1006713c8:     	cbnz	x8, 0x10067088c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xa5c>
1006713cc:     	b	0x1006708a0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xa70>
1006713d0:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1006713d4:     	mov	w27, #0x31              ; =49
1006713d8:     	ldr	x28, [sp, #0x58]
1006713dc:     	ldr	x11, [sp, #0x78]
1006713e0:     	ldur	x8, [x29, #-0xb0]
1006713e4:     	cbnz	x8, 0x10067088c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xa5c>
1006713e8:     	b	0x1006708a0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xa70>
1006713ec:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006713f0:     	ldr	x2, [x8, #0x630]
1006713f4:     	sub	x1, x29, #0xc0
1006713f8:     	mov	x0, x22
1006713fc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100671400:     	b	0x100671620 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17f0>
100671404:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100671408:     	ldr	x2, [x8, #0x840]
10067140c:     	sub	x1, x29, #0xc0
100671410:     	mov	x0, x22
100671414:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100671418:     	ldr	x8, [x28]
10067141c:     	subs	x8, x8, #0x1
100671420:     	str	x8, [x28]
100671424:     	b.ne	0x100671620 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17f0>
100671428:     	ldr	x8, [x28, #0x8]
10067142c:     	ldr	x8, [x8, #0x30]
100671430:     	mov	x0, x28
100671434:     	b	0x100670db4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xf84>
100671438:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10067143c:     	ldr	x2, [x8, #0x850]
100671440:     	b	0x10067140c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x15dc>
100671444:     	ldr	q0, [x22, #0x60]
100671448:     	stur	q0, [x29, #-0xc0]
10067144c:     	ldr	x8, [x22, #0x70]
100671450:     	stur	x8, [x29, #-0xb0]
100671454:     	stp	xzr, xzr, [x22, #0x68]
100671458:     	str	xzr, [x22, #0x60]
10067145c:     	ldr	x9, [sp, #0x60]
100671460:     	ldr	x8, [x9]
100671464:     	subs	x8, x8, #0x1
100671468:     	str	x8, [x9]
10067146c:     	b.ne	0x100671620 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17f0>
100671470:     	ldr	x0, [sp, #0x60]
100671474:     	ldr	x8, [x0, #0x8]
100671478:     	ldr	x8, [x8, #0x30]
10067147c:     	b	0x100670db4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0xf84>
100671480:     	ldr	x0, [sp, #0x60]
100671484:     	ldr	x8, [x0, #0x8]
100671488:     	ldr	x8, [x8, #0x30]
10067148c:     	blr	x8
100671490:     	ldr	x9, [sp, #0x50]
100671494:     	ldr	x8, [x9]
100671498:     	subs	x8, x8, #0x1
10067149c:     	str	x8, [x9]
1006714a0:     	b.ne	0x1006712ec <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x14bc>
1006714a4:     	ldr	x0, [sp, #0x50]
1006714a8:     	ldr	x8, [x0, #0x8]
1006714ac:     	ldr	x8, [x8, #0x30]
1006714b0:     	blr	x8
1006714b4:     	cbz	x27, 0x100671608 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d8>
1006714b8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006714bc:     	add	x8, x8, #0x860
1006714c0:     	ldr	x9, [x8, #0x10]
1006714c4:     	mov	w10, #0x36              ; =54
1006714c8:     	str	w10, [x23, #0x28]
1006714cc:     	stur	x27, [x29, #-0xa0]
1006714d0:     	ldr	q0, [x8]
1006714d4:     	stur	q0, [x29, #-0x98]
1006714d8:     	stur	x9, [x29, #-0x88]
1006714dc:     	sub	x2, x29, #0xa0
1006714e0:     	mov	x0, x22
1006714e4:     	ldr	x1, [sp, #0x68]
1006714e8:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
1006714ec:     	mov	x28, x0
1006714f0:     	ldr	x8, [x27]
1006714f4:     	subs	x8, x8, #0x1
1006714f8:     	str	x8, [x27]
1006714fc:     	b.ne	0x100671510 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x16e0>
100671500:     	ldr	x8, [x27, #0x8]
100671504:     	ldr	x8, [x8, #0x30]
100671508:     	mov	x0, x27
10067150c:     	blr	x8
100671510:     	cbz	x28, 0x100671608 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d8>
100671514:     	ldr	x8, [x28]
100671518:     	subs	x8, x8, #0x1
10067151c:     	str	x8, [x28]
100671520:     	b.ne	0x100671534 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1704>
100671524:     	ldr	x8, [x28, #0x8]
100671528:     	ldr	x8, [x8, #0x30]
10067152c:     	mov	x0, x28
100671530:     	blr	x8
100671534:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100671538:     	ldr	x2, [x8, #0x6a0]
10067153c:     	mov	x0, x22
100671540:     	mov	x1, x21
100671544:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100671548:     	cbz	x0, 0x1006715c8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1798>
10067154c:     	mov	x28, x0
100671550:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100671554:     	ldr	x2, [x8, #0x878]
100671558:     	mov	x0, x22
10067155c:     	mov	x1, x28
100671560:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100671564:     	mov	x27, x0
100671568:     	ldr	x8, [x28]
10067156c:     	subs	x8, x8, #0x1
100671570:     	str	x8, [x28]
100671574:     	b.ne	0x100671588 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1758>
100671578:     	ldr	x8, [x28, #0x8]
10067157c:     	ldr	x8, [x8, #0x30]
100671580:     	mov	x0, x28
100671584:     	blr	x8
100671588:     	cbz	x27, 0x1006715c8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1798>
10067158c:     	mov	w8, #0x37               ; =55
100671590:     	str	w8, [x23, #0x28]
100671594:     	mov	x0, x22
100671598:     	mov	x1, x27
10067159c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006715a0:     	mov	x28, x0
1006715a4:     	ldr	x8, [x27]
1006715a8:     	subs	x8, x8, #0x1
1006715ac:     	str	x8, [x27]
1006715b0:     	b.ne	0x1006715c4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1794>
1006715b4:     	ldr	x8, [x27, #0x8]
1006715b8:     	ldr	x8, [x8, #0x30]
1006715bc:     	mov	x0, x27
1006715c0:     	blr	x8
1006715c4:     	cbnz	x28, 0x10067162c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17fc>
1006715c8:     	mov	x8, x22
1006715cc:     	ldr	x11, [x8, #0x60]!
1006715d0:     	ldp	x9, x10, [x22, #0x68]
1006715d4:     	stp	x11, x9, [x29, #-0xc0]
1006715d8:     	stur	x10, [x29, #-0xb0]
1006715dc:     	stp	xzr, xzr, [x8, #0x8]
1006715e0:     	str	xzr, [x8]
1006715e4:     	str	x10, [sp, #0x110]
1006715e8:     	ldur	q0, [x29, #-0xc0]
1006715ec:     	str	q0, [sp, #0x100]
1006715f0:     	ldr	q0, [sp, #0x100]
1006715f4:     	stur	q0, [x29, #-0xc0]
1006715f8:     	ldr	x8, [sp, #0x110]
1006715fc:     	stur	x8, [x29, #-0xb0]
100671600:     	mov	w1, #0x37               ; =55
100671604:     	b	0x100671624 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17f4>
100671608:     	ldr	q0, [x22, #0x60]
10067160c:     	stur	q0, [x29, #-0xc0]
100671610:     	ldr	x8, [x22, #0x70]
100671614:     	stur	x8, [x29, #-0xb0]
100671618:     	stp	xzr, xzr, [x22, #0x68]
10067161c:     	str	xzr, [x22, #0x60]
100671620:     	mov	w1, #0x36               ; =54
100671624:     	ldr	x28, [sp, #0x58]
100671628:     	b	0x1006706c8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x898>
10067162c:     	mov	x0, x28
100671630:     	bl	0x102492988 <_MAKE_ITERATOR>
100671634:     	str	x0, [sp, #0x68]
100671638:     	ldr	x8, [x28]
10067163c:     	subs	x8, x8, #0x1
100671640:     	str	x8, [x28]
100671644:     	b.ne	0x100671658 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1828>
100671648:     	ldr	x8, [x28, #0x8]
10067164c:     	ldr	x8, [x8, #0x30]
100671650:     	mov	x0, x28
100671654:     	blr	x8
100671658:     	ldr	x8, [sp, #0x68]
10067165c:     	cbz	x8, 0x1006715c8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1798>
100671660:     	mov	x0, x22
100671664:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100671668:     	str	x0, [sp, #0x38]
10067166c:     	mov	x27, #0x0               ; =0
100671670:     	mov	x28, #0x0               ; =0
100671674:     	str	xzr, [sp, #0x50]
100671678:     	ldr	x8, [sp, #0x68]
10067167c:     	ldr	x8, [x8, #0x8]
100671680:     	ldr	x8, [x8, #0xe0]
100671684:     	cbz	x8, 0x100671ab0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1c80>
100671688:     	ldr	x0, [sp, #0x68]
10067168c:     	blr	x8
100671690:     	str	x0, [sp, #0x40]
100671694:     	cbz	x0, 0x100671ac0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1c90>
100671698:     	cbz	x27, 0x1006716bc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x188c>
10067169c:     	ldr	x8, [x27]
1006716a0:     	subs	x8, x8, #0x1
1006716a4:     	str	x8, [x27]
1006716a8:     	b.ne	0x1006716bc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x188c>
1006716ac:     	ldr	x8, [x27, #0x8]
1006716b0:     	ldr	x8, [x8, #0x30]
1006716b4:     	mov	x0, x27
1006716b8:     	blr	x8
1006716bc:     	ldr	x0, [sp, #0x40]
1006716c0:     	bl	0x102492a88 <_MAKE_UNPACK_ITERATOR>
1006716c4:     	cbz	x0, 0x1006719bc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1b8c>
1006716c8:     	mov	x27, x0
1006716cc:     	sub	x1, x29, #0xc0
1006716d0:     	mov	x0, x22
1006716d4:     	mov	x2, x27
1006716d8:     	mov	w3, #0x0                ; =0
1006716dc:     	bl	0x10066c8f0 <_UNPACK_NEXT>
1006716e0:     	str	x0, [sp, #0x48]
1006716e4:     	cbz	x0, 0x10067190c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1adc>
1006716e8:     	sub	x1, x29, #0xc0
1006716ec:     	mov	x0, x22
1006716f0:     	mov	x2, x27
1006716f4:     	mov	w3, #0x1                ; =1
1006716f8:     	bl	0x10066c8f0 <_UNPACK_NEXT>
1006716fc:     	str	x0, [sp, #0x60]
100671700:     	cbz	x0, 0x10067190c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1adc>
100671704:     	sub	x1, x29, #0xc0
100671708:     	mov	x0, x22
10067170c:     	mov	x2, x27
100671710:     	bl	0x10066c958 <_UNPACK_ITERATOR_CHECK>
100671714:     	tbz	w0, #0x0, 0x100671910 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1ae0>
100671718:     	ldr	x8, [x27]
10067171c:     	subs	x8, x8, #0x1
100671720:     	str	x8, [x27]
100671724:     	b.ne	0x100671738 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1908>
100671728:     	ldr	x8, [x27, #0x8]
10067172c:     	ldr	x8, [x8, #0x30]
100671730:     	mov	x0, x27
100671734:     	blr	x8
100671738:     	ldr	x9, [sp, #0x48]
10067173c:     	ldr	x8, [x9]
100671740:     	add	x8, x8, #0x1
100671744:     	str	x8, [x9]
100671748:     	ldr	x8, [sp, #0x50]
10067174c:     	cbz	x8, 0x100671774 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1944>
100671750:     	ldr	x9, [sp, #0x50]
100671754:     	ldr	x8, [x9]
100671758:     	subs	x8, x8, #0x1
10067175c:     	str	x8, [x9]
100671760:     	b.ne	0x100671774 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1944>
100671764:     	ldr	x0, [sp, #0x50]
100671768:     	ldr	x8, [x0, #0x8]
10067176c:     	ldr	x8, [x8, #0x30]
100671770:     	blr	x8
100671774:     	ldr	x9, [sp, #0x48]
100671778:     	ldr	x8, [x9]
10067177c:     	subs	x8, x8, #0x1
100671780:     	str	x8, [x9]
100671784:     	b.ne	0x100671798 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1968>
100671788:     	ldr	x0, [sp, #0x48]
10067178c:     	ldr	x8, [x0, #0x8]
100671790:     	ldr	x8, [x8, #0x30]
100671794:     	blr	x8
100671798:     	ldr	x9, [sp, #0x60]
10067179c:     	ldr	x8, [x9]
1006717a0:     	add	x8, x8, #0x1
1006717a4:     	str	x8, [x9]
1006717a8:     	cbz	x28, 0x1006717cc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x199c>
1006717ac:     	ldr	x8, [x28]
1006717b0:     	subs	x8, x8, #0x1
1006717b4:     	str	x8, [x28]
1006717b8:     	b.ne	0x1006717cc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x199c>
1006717bc:     	ldr	x8, [x28, #0x8]
1006717c0:     	ldr	x8, [x8, #0x30]
1006717c4:     	mov	x0, x28
1006717c8:     	blr	x8
1006717cc:     	ldr	x9, [sp, #0x60]
1006717d0:     	ldr	x8, [x9]
1006717d4:     	subs	x8, x8, #0x1
1006717d8:     	str	x8, [x9]
1006717dc:     	b.ne	0x1006717f0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x19c0>
1006717e0:     	ldr	x0, [sp, #0x60]
1006717e4:     	ldr	x8, [x0, #0x8]
1006717e8:     	ldr	x8, [x8, #0x30]
1006717ec:     	blr	x8
1006717f0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006717f4:     	add	x8, x8, #0xf78
1006717f8:     	ldr	x2, [x8, #0x10]
1006717fc:     	mov	x0, x22
100671800:     	ldr	x1, [sp, #0x60]
100671804:     	mov	x3, #0x0                ; =0
100671808:     	bl	0x100672004 <_LOOKUP_SUBSCRIPT_CONST>
10067180c:     	cbz	x0, 0x1006718f0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1ac0>
100671810:     	mov	x27, x0
100671814:     	cbz	x21, 0x1006719f4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1bc4>
100671818:     	mov	w8, #0x37               ; =55
10067181c:     	str	w8, [x23, #0x28]
100671820:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100671824:     	ldr	x2, [x8, #0x688]
100671828:     	mov	x0, x22
10067182c:     	mov	x1, x21
100671830:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100671834:     	cbz	x0, 0x100671a68 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1c38>
100671838:     	mov	x28, x0
10067183c:     	mov	x0, x27
100671840:     	mov	x1, x28
100671844:     	bl	0x102587508 <_RICH_COMPARE_GT_NBOOL_OBJECT_OBJECT>
100671848:     	str	w0, [sp, #0x50]
10067184c:     	ldr	x8, [x27]
100671850:     	subs	x8, x8, #0x1
100671854:     	str	x8, [x27]
100671858:     	b.eq	0x100671888 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1a58>
10067185c:     	ldr	x8, [x28]
100671860:     	subs	x8, x8, #0x1
100671864:     	str	x8, [x28]
100671868:     	b.eq	0x1006718a8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1a78>
10067186c:     	ldr	w8, [sp, #0x50]
100671870:     	cmp	w8, #0x1
100671874:     	b.eq	0x1006718c4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1a94>
100671878:     	ldr	w8, [sp, #0x50]
10067187c:     	cmn	w8, #0x1
100671880:     	b.ne	0x1006718d8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1aa8>
100671884:     	b	0x1006718f0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1ac0>
100671888:     	ldr	x8, [x27, #0x8]
10067188c:     	ldr	x8, [x8, #0x30]
100671890:     	mov	x0, x27
100671894:     	blr	x8
100671898:     	ldr	x8, [x28]
10067189c:     	subs	x8, x8, #0x1
1006718a0:     	str	x8, [x28]
1006718a4:     	b.ne	0x10067186c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1a3c>
1006718a8:     	ldr	x8, [x28, #0x8]
1006718ac:     	ldr	x8, [x8, #0x30]
1006718b0:     	mov	x0, x28
1006718b4:     	blr	x8
1006718b8:     	ldr	w8, [sp, #0x50]
1006718bc:     	cmp	w8, #0x1
1006718c0:     	b.ne	0x100671878 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1a48>
1006718c4:     	ldr	x0, [sp, #0x38]
1006718c8:     	ldr	x1, [sp, #0x48]
1006718cc:     	ldr	x2, [sp, #0x60]
1006718d0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006718d4:     	cbnz	w0, 0x1006718f0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1ac0>
1006718d8:     	mov	x0, x22
1006718dc:     	bl	0x100672640 <_CONSIDER_THREADING>
1006718e0:     	ldp	x27, x8, [sp, #0x40]
1006718e4:     	ldr	x28, [sp, #0x60]
1006718e8:     	str	x8, [sp, #0x50]
1006718ec:     	tbnz	w0, #0x0, 0x100671678 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1848>
1006718f0:     	ldr	q0, [x22, #0x60]
1006718f4:     	stur	q0, [x29, #-0xc0]
1006718f8:     	ldr	x8, [x22, #0x70]
1006718fc:     	stur	x8, [x29, #-0xb0]
100671900:     	stp	xzr, xzr, [x22, #0x68]
100671904:     	str	xzr, [x22, #0x60]
100671908:     	b	0x100671aa0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1c70>
10067190c:     	str	xzr, [sp, #0x60]
100671910:     	ldur	q0, [x29, #-0xc0]
100671914:     	stur	q0, [x29, #-0xa0]
100671918:     	ldur	x8, [x29, #-0xb0]
10067191c:     	stur	x8, [x29, #-0x90]
100671920:     	stp	xzr, xzr, [x29, #-0xb8]
100671924:     	stur	xzr, [x29, #-0xc0]
100671928:     	ldr	x8, [x27]
10067192c:     	subs	x8, x8, #0x1
100671930:     	str	x8, [x27]
100671934:     	b.ne	0x100671948 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1b18>
100671938:     	ldr	x8, [x27, #0x8]
10067193c:     	ldr	x8, [x8, #0x30]
100671940:     	mov	x0, x27
100671944:     	blr	x8
100671948:     	ldur	q0, [x29, #-0xa0]
10067194c:     	stur	q0, [x29, #-0xe0]
100671950:     	ldur	x8, [x29, #-0x90]
100671954:     	stur	x8, [x29, #-0xd0]
100671958:     	stp	xzr, xzr, [x29, #-0xb8]
10067195c:     	stur	xzr, [x29, #-0xc0]
100671960:     	ldr	x8, [sp, #0x48]
100671964:     	cbz	x8, 0x10067198c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1b5c>
100671968:     	ldr	x9, [sp, #0x48]
10067196c:     	ldr	x8, [x9]
100671970:     	subs	x8, x8, #0x1
100671974:     	str	x8, [x9]
100671978:     	b.ne	0x10067198c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1b5c>
10067197c:     	ldr	x0, [sp, #0x48]
100671980:     	ldr	x8, [x0, #0x8]
100671984:     	ldr	x8, [x8, #0x30]
100671988:     	blr	x8
10067198c:     	ldr	x8, [sp, #0x60]
100671990:     	cbz	x8, 0x1006719e0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1bb0>
100671994:     	ldr	x9, [sp, #0x60]
100671998:     	ldr	x8, [x9]
10067199c:     	subs	x8, x8, #0x1
1006719a0:     	str	x8, [x9]
1006719a4:     	b.ne	0x1006719e0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1bb0>
1006719a8:     	ldr	x0, [sp, #0x60]
1006719ac:     	ldr	x8, [x0, #0x8]
1006719b0:     	ldr	x8, [x8, #0x30]
1006719b4:     	blr	x8
1006719b8:     	b	0x1006719e0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1bb0>
1006719bc:     	ldr	q0, [x22, #0x60]
1006719c0:     	stur	q0, [x29, #-0xc0]
1006719c4:     	ldr	x8, [x22, #0x70]
1006719c8:     	stur	x8, [x29, #-0xb0]
1006719cc:     	stp	xzr, xzr, [x22, #0x68]
1006719d0:     	str	xzr, [x22, #0x60]
1006719d4:     	stur	x8, [x29, #-0xd0]
1006719d8:     	ldur	q0, [x29, #-0xc0]
1006719dc:     	stur	q0, [x29, #-0xe0]
1006719e0:     	ldur	q0, [x29, #-0xe0]
1006719e4:     	stur	q0, [x29, #-0xc0]
1006719e8:     	ldur	x8, [x29, #-0xd0]
1006719ec:     	stur	x8, [x29, #-0xb0]
1006719f0:     	b	0x100671b28 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1cf8>
1006719f4:     	ldr	x8, [x27]
1006719f8:     	subs	x8, x8, #0x1
1006719fc:     	str	x8, [x27]
100671a00:     	b.ne	0x100671a14 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1be4>
100671a04:     	ldr	x8, [x27, #0x8]
100671a08:     	ldr	x8, [x8, #0x30]
100671a0c:     	mov	x0, x27
100671a10:     	blr	x8
100671a14:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100671a18:     	ldr	x2, [x8, #0x880]
100671a1c:     	sub	x1, x29, #0xc0
100671a20:     	mov	x0, x22
100671a24:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100671a28:     	ldur	x8, [x29, #-0xc0]
100671a2c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100671a30:     	ldr	x9, [x9, #0x388]
100671a34:     	cmp	x8, x9
100671a38:     	b.eq	0x100671a58 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1c28>
100671a3c:     	cbz	x8, 0x100671a58 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1c28>
100671a40:     	sub	x8, x29, #0xc0
100671a44:     	sub	x1, x29, #0xc0
100671a48:     	orr	x2, x8, #0x8
100671a4c:     	add	x3, x8, #0x10
100671a50:     	mov	x0, x22
100671a54:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100671a58:     	ldur	x1, [x29, #-0xb8]
100671a5c:     	ldr	x0, [x22, #0x140]
100671a60:     	bl	0x10066f21c <_CHAIN_EXCEPTION>
100671a64:     	b	0x100671aa0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1c70>
100671a68:     	ldr	q0, [x22, #0x60]
100671a6c:     	stur	q0, [x29, #-0xc0]
100671a70:     	ldr	x8, [x22, #0x70]
100671a74:     	stur	x8, [x29, #-0xb0]
100671a78:     	stp	xzr, xzr, [x22, #0x68]
100671a7c:     	str	xzr, [x22, #0x60]
100671a80:     	ldr	x8, [x27]
100671a84:     	subs	x8, x8, #0x1
100671a88:     	str	x8, [x27]
100671a8c:     	b.ne	0x100671aa0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1c70>
100671a90:     	ldr	x8, [x27, #0x8]
100671a94:     	ldr	x8, [x8, #0x30]
100671a98:     	mov	x0, x27
100671a9c:     	blr	x8
100671aa0:     	ldr	x28, [sp, #0x60]
100671aa4:     	ldr	x8, [sp, #0x48]
100671aa8:     	str	x8, [sp, #0x50]
100671aac:     	b	0x100671b28 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1cf8>
100671ab0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100671ab4:     	add	x0, x0, #0x9c7
100671ab8:     	ldr	x1, [sp, #0x68]
100671abc:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100671ac0:     	mov	x0, x22
100671ac4:     	bl	0x100672528 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100671ac8:     	tbz	w0, #0x0, 0x100671b0c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1cdc>
100671acc:     	ldr	x9, [sp, #0x38]
100671ad0:     	ldr	x8, [x9]
100671ad4:     	add	x8, x8, #0x1
100671ad8:     	str	x8, [x9]
100671adc:     	ldr	x9, [sp, #0x68]
100671ae0:     	ldr	x8, [x9]
100671ae4:     	subs	x8, x8, #0x1
100671ae8:     	str	x8, [x9]
100671aec:     	b.eq	0x100671c40 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1e10>
100671af0:     	ldr	x9, [sp, #0x38]
100671af4:     	ldr	x8, [x9]
100671af8:     	subs	x8, x8, #0x1
100671afc:     	str	x8, [x9]
100671b00:     	b.eq	0x100671c64 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1e34>
100671b04:     	cbnz	x27, 0x100671c78 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1e48>
100671b08:     	b	0x100671c98 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1e68>
100671b0c:     	ldr	q0, [x22, #0x60]
100671b10:     	stur	q0, [x29, #-0xc0]
100671b14:     	ldr	x8, [x22, #0x70]
100671b18:     	stur	x8, [x29, #-0xb0]
100671b1c:     	stp	xzr, xzr, [x22, #0x68]
100671b20:     	str	xzr, [x22, #0x60]
100671b24:     	str	x27, [sp, #0x40]
100671b28:     	ldur	q0, [x29, #-0xc0]
100671b2c:     	stur	q0, [x29, #-0x100]
100671b30:     	ldur	x8, [x29, #-0xb0]
100671b34:     	stur	x8, [x29, #-0xf0]
100671b38:     	stp	xzr, xzr, [x29, #-0xb8]
100671b3c:     	stur	xzr, [x29, #-0xc0]
100671b40:     	ldr	x9, [sp, #0x68]
100671b44:     	ldr	x8, [x9]
100671b48:     	subs	x8, x8, #0x1
100671b4c:     	str	x8, [x9]
100671b50:     	b.eq	0x100671b74 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1d44>
100671b54:     	ldr	x9, [sp, #0x38]
100671b58:     	ldr	x8, [x9]
100671b5c:     	subs	x8, x8, #0x1
100671b60:     	str	x8, [x9]
100671b64:     	b.eq	0x100671b98 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1d68>
100671b68:     	ldr	x8, [sp, #0x40]
100671b6c:     	cbnz	x8, 0x100671bb0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1d80>
100671b70:     	b	0x100671bd4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1da4>
100671b74:     	ldr	x0, [sp, #0x68]
100671b78:     	ldr	x8, [x0, #0x8]
100671b7c:     	ldr	x8, [x8, #0x30]
100671b80:     	blr	x8
100671b84:     	ldr	x9, [sp, #0x38]
100671b88:     	ldr	x8, [x9]
100671b8c:     	subs	x8, x8, #0x1
100671b90:     	str	x8, [x9]
100671b94:     	b.ne	0x100671b68 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1d38>
100671b98:     	ldr	x0, [sp, #0x38]
100671b9c:     	ldr	x8, [x0, #0x8]
100671ba0:     	ldr	x8, [x8, #0x30]
100671ba4:     	blr	x8
100671ba8:     	ldr	x8, [sp, #0x40]
100671bac:     	cbz	x8, 0x100671bd4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1da4>
100671bb0:     	ldr	x9, [sp, #0x40]
100671bb4:     	ldr	x8, [x9]
100671bb8:     	subs	x8, x8, #0x1
100671bbc:     	str	x8, [x9]
100671bc0:     	b.ne	0x100671bd4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1da4>
100671bc4:     	ldr	x0, [sp, #0x40]
100671bc8:     	ldr	x8, [x0, #0x8]
100671bcc:     	ldr	x8, [x8, #0x30]
100671bd0:     	blr	x8
100671bd4:     	ldur	q0, [x29, #-0x100]
100671bd8:     	str	q0, [sp, #0x100]
100671bdc:     	ldur	x8, [x29, #-0xf0]
100671be0:     	str	x8, [sp, #0x110]
100671be4:     	stp	xzr, xzr, [x29, #-0xb8]
100671be8:     	stur	xzr, [x29, #-0xc0]
100671bec:     	ldr	x8, [sp, #0x50]
100671bf0:     	cbz	x8, 0x100671c18 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1de8>
100671bf4:     	ldr	x9, [sp, #0x50]
100671bf8:     	ldr	x8, [x9]
100671bfc:     	subs	x8, x8, #0x1
100671c00:     	str	x8, [x9]
100671c04:     	b.ne	0x100671c18 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1de8>
100671c08:     	ldr	x0, [sp, #0x50]
100671c0c:     	ldr	x8, [x0, #0x8]
100671c10:     	ldr	x8, [x8, #0x30]
100671c14:     	blr	x8
100671c18:     	cbz	x28, 0x1006715f0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17c0>
100671c1c:     	ldr	x8, [x28]
100671c20:     	subs	x8, x8, #0x1
100671c24:     	str	x8, [x28]
100671c28:     	b.ne	0x1006715f0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17c0>
100671c2c:     	ldr	x8, [x28, #0x8]
100671c30:     	ldr	x8, [x8, #0x30]
100671c34:     	mov	x0, x28
100671c38:     	blr	x8
100671c3c:     	b	0x1006715f0 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17c0>
100671c40:     	ldr	x0, [sp, #0x68]
100671c44:     	ldr	x8, [x0, #0x8]
100671c48:     	ldr	x8, [x8, #0x30]
100671c4c:     	blr	x8
100671c50:     	ldr	x9, [sp, #0x38]
100671c54:     	ldr	x8, [x9]
100671c58:     	subs	x8, x8, #0x1
100671c5c:     	str	x8, [x9]
100671c60:     	b.ne	0x100671b04 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1cd4>
100671c64:     	ldr	x0, [sp, #0x38]
100671c68:     	ldr	x8, [x0, #0x8]
100671c6c:     	ldr	x8, [x8, #0x30]
100671c70:     	blr	x8
100671c74:     	cbz	x27, 0x100671c98 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1e68>
100671c78:     	ldr	x8, [x27]
100671c7c:     	subs	x8, x8, #0x1
100671c80:     	str	x8, [x27]
100671c84:     	b.ne	0x100671c98 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1e68>
100671c88:     	ldr	x8, [x27, #0x8]
100671c8c:     	ldr	x8, [x8, #0x30]
100671c90:     	mov	x0, x27
100671c94:     	blr	x8
100671c98:     	ldr	x8, [sp, #0x50]
100671c9c:     	cbz	x8, 0x100671cc4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1e94>
100671ca0:     	ldr	x9, [sp, #0x50]
100671ca4:     	ldr	x8, [x9]
100671ca8:     	subs	x8, x8, #0x1
100671cac:     	str	x8, [x9]
100671cb0:     	b.ne	0x100671cc4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1e94>
100671cb4:     	ldr	x0, [sp, #0x50]
100671cb8:     	ldr	x8, [x0, #0x8]
100671cbc:     	ldr	x8, [x8, #0x30]
100671cc0:     	blr	x8
100671cc4:     	cbz	x28, 0x100671ce8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1eb8>
100671cc8:     	ldr	x8, [x28]
100671ccc:     	subs	x8, x8, #0x1
100671cd0:     	str	x8, [x28]
100671cd4:     	b.ne	0x100671ce8 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1eb8>
100671cd8:     	ldr	x8, [x28, #0x8]
100671cdc:     	ldr	x8, [x8, #0x30]
100671ce0:     	mov	x0, x28
100671ce4:     	blr	x8
100671ce8:     	cbz	x21, 0x100671e00 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1fd0>
100671cec:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100671cf0:     	ldr	x2, [x8, #0x6a0]
100671cf4:     	mov	x0, x22
100671cf8:     	mov	x1, x21
100671cfc:     	ldr	x28, [sp, #0x38]
100671d00:     	mov	x3, x28
100671d04:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100671d08:     	mov	x27, x0
100671d0c:     	ldr	x8, [x28]
100671d10:     	subs	x8, x8, #0x1
100671d14:     	str	x8, [x28]
100671d18:     	b.ne	0x100671d2c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1efc>
100671d1c:     	ldr	x0, [sp, #0x38]
100671d20:     	ldr	x8, [x0, #0x8]
100671d24:     	ldr	x8, [x8, #0x30]
100671d28:     	blr	x8
100671d2c:     	tbz	w27, #0x0, 0x100671e78 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x2048>
100671d30:     	adrp	x27, 0x1025fb000 <__MergedGlobals.98+0x20>
100671d34:     	add	x27, x27, #0x688
100671d38:     	ldr	x0, [x27, #0x200]
100671d3c:     	bl	0x1006726dc <_LOOKUP_BUILTIN>
100671d40:     	str	x0, [sp, #0x68]
100671d44:     	mov	w8, #0x38               ; =56
100671d48:     	str	w8, [x23, #0x28]
100671d4c:     	ldr	x2, [x27]
100671d50:     	mov	x0, x22
100671d54:     	mov	x1, x21
100671d58:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100671d5c:     	cbz	x0, 0x100671fe4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x21b4>
100671d60:     	mov	x28, x0
100671d64:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100671d68:     	ldr	x1, [x8, #0x890]
100671d6c:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
100671d70:     	mov	x27, x0
100671d74:     	ldr	x8, [x28]
100671d78:     	subs	x8, x8, #0x1
100671d7c:     	str	x8, [x28]
100671d80:     	b.ne	0x100671d94 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1f64>
100671d84:     	ldr	x8, [x28, #0x8]
100671d88:     	ldr	x8, [x8, #0x30]
100671d8c:     	mov	x0, x28
100671d90:     	blr	x8
100671d94:     	cbz	x27, 0x100671fe4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x21b4>
100671d98:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100671d9c:     	ldr	x2, [x8, #0x898]
100671da0:     	mov	x0, x22
100671da4:     	mov	x1, x26
100671da8:     	bl	0x100672778 <_LOOKUP_SUBSCRIPT>
100671dac:     	cbz	x0, 0x100671f64 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x2134>
100671db0:     	mov	x28, x0
100671db4:     	mov	w8, #0x38               ; =56
100671db8:     	str	w8, [x23, #0x28]
100671dbc:     	stp	x27, x0, [x29, #-0xa0]
100671dc0:     	sub	x2, x29, #0xa0
100671dc4:     	mov	x0, x22
100671dc8:     	ldr	x1, [sp, #0x68]
100671dcc:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100671dd0:     	str	x0, [sp, #0x68]
100671dd4:     	ldr	x8, [x27]
100671dd8:     	subs	x8, x8, #0x1
100671ddc:     	str	x8, [x27]
100671de0:     	b.eq	0x100671e94 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x2064>
100671de4:     	ldr	x8, [x28]
100671de8:     	subs	x8, x8, #0x1
100671dec:     	str	x8, [x28]
100671df0:     	b.eq	0x100671eb4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x2084>
100671df4:     	ldr	x8, [sp, #0x68]
100671df8:     	cbnz	x8, 0x100671ecc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x209c>
100671dfc:     	b	0x100671fe4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x21b4>
100671e00:     	ldr	x9, [sp, #0x38]
100671e04:     	ldr	x8, [x9]
100671e08:     	subs	x8, x8, #0x1
100671e0c:     	str	x8, [x9]
100671e10:     	b.ne	0x100671e24 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1ff4>
100671e14:     	ldr	x0, [sp, #0x38]
100671e18:     	ldr	x8, [x0, #0x8]
100671e1c:     	ldr	x8, [x8, #0x30]
100671e20:     	blr	x8
100671e24:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100671e28:     	ldr	x2, [x8, #0x880]
100671e2c:     	sub	x1, x29, #0xc0
100671e30:     	mov	x0, x22
100671e34:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100671e38:     	ldur	x8, [x29, #-0xc0]
100671e3c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100671e40:     	ldr	x9, [x9, #0x388]
100671e44:     	cmp	x8, x9
100671e48:     	b.eq	0x100671e68 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x2038>
100671e4c:     	cbz	x8, 0x100671e68 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x2038>
100671e50:     	sub	x8, x29, #0xc0
100671e54:     	sub	x1, x29, #0xc0
100671e58:     	orr	x2, x8, #0x8
100671e5c:     	add	x3, x8, #0x10
100671e60:     	mov	x0, x22
100671e64:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100671e68:     	ldur	x1, [x29, #-0xb8]
100671e6c:     	ldr	x0, [x22, #0x140]
100671e70:     	bl	0x10066f21c <_CHAIN_EXCEPTION>
100671e74:     	b	0x100671600 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d0>
100671e78:     	ldr	q0, [x22, #0x60]
100671e7c:     	stur	q0, [x29, #-0xc0]
100671e80:     	ldr	x8, [x22, #0x70]
100671e84:     	stur	x8, [x29, #-0xb0]
100671e88:     	stp	xzr, xzr, [x22, #0x68]
100671e8c:     	str	xzr, [x22, #0x60]
100671e90:     	b	0x100671600 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17d0>
100671e94:     	ldr	x8, [x27, #0x8]
100671e98:     	ldr	x8, [x8, #0x30]
100671e9c:     	mov	x0, x27
100671ea0:     	blr	x8
100671ea4:     	ldr	x8, [x28]
100671ea8:     	subs	x8, x8, #0x1
100671eac:     	str	x8, [x28]
100671eb0:     	b.ne	0x100671df4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x1fc4>
100671eb4:     	ldr	x8, [x28, #0x8]
100671eb8:     	ldr	x8, [x8, #0x30]
100671ebc:     	mov	x0, x28
100671ec0:     	blr	x8
100671ec4:     	ldr	x8, [sp, #0x68]
100671ec8:     	cbz	x8, 0x100671fe4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x21b4>
100671ecc:     	mov	x0, x22
100671ed0:     	mov	w1, #0x2                ; =2
100671ed4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100671ed8:     	mov	x27, x0
100671edc:     	ldr	x8, [sp, #0x68]
100671ee0:     	str	x8, [x0, #0x18]
100671ee4:     	ldr	x8, [x26]
100671ee8:     	add	x8, x8, #0x1
100671eec:     	str	x8, [x26]
100671ef0:     	str	x26, [x0, #0x20]
100671ef4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100671ef8:     	ldr	x2, [x8, #0x6a0]
100671efc:     	mov	x0, x22
100671f00:     	mov	x1, x21
100671f04:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100671f08:     	cbz	x0, 0x100671f64 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x2134>
100671f0c:     	mov	x28, x0
100671f10:     	mov	x0, x22
100671f14:     	mov	x1, x28
100671f18:     	mov	x2, x24
100671f1c:     	mov	x3, x27
100671f20:     	bl	0x1006729e0 <_SET_SUBSCRIPT>
100671f24:     	str	w0, [sp, #0x68]
100671f28:     	ldr	x8, [x28]
100671f2c:     	subs	x8, x8, #0x1
100671f30:     	str	x8, [x28]
100671f34:     	b.eq	0x100671fac <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x217c>
100671f38:     	ldr	x8, [x27]
100671f3c:     	subs	x8, x8, #0x1
100671f40:     	str	x8, [x27]
100671f44:     	b.eq	0x100671fcc <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x219c>
100671f48:     	ldr	w8, [sp, #0x68]
100671f4c:     	tbz	w8, #0x0, 0x100671fe4 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x21b4>
100671f50:     	ldr	x8, [x26]
100671f54:     	add	x8, x8, #0x1
100671f58:     	str	x8, [x26]
100671f5c:     	mov	x27, x26
100671f60:     	b	0x100670f4c <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x111c>
100671f64:     	ldr	q0, [x22, #0x60]
100671f68:     	stur	q0, [x29, #-0xc0]
100671f6c:     	ldr	x8, [x22, #0x70]
100671f70:     	stur	x8, [x29, #-0xb0]
100671f74:     	stp	xzr, xzr, [x22, #0x68]
100671f78:     	str	xzr, [x22, #0x60]
100671f7c:     	ldr	x8, [x27]
100671f80:     	subs	x8, x8, #0x1
100671f84:     	str	x8, [x27]
100671f88:     	b.eq	0x100671f94 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x2164>
100671f8c:     	mov	w1, #0x38               ; =56
100671f90:     	b	0x100671624 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17f4>
100671f94:     	ldr	x8, [x27, #0x8]
100671f98:     	ldr	x8, [x8, #0x30]
100671f9c:     	mov	x0, x27
100671fa0:     	blr	x8
100671fa4:     	mov	w1, #0x38               ; =56
100671fa8:     	b	0x100671624 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17f4>
100671fac:     	ldr	x8, [x28, #0x8]
100671fb0:     	ldr	x8, [x8, #0x30]
100671fb4:     	mov	x0, x28
100671fb8:     	blr	x8
100671fbc:     	ldr	x8, [x27]
100671fc0:     	subs	x8, x8, #0x1
100671fc4:     	str	x8, [x27]
100671fc8:     	b.ne	0x100671f48 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x2118>
100671fcc:     	ldr	x8, [x27, #0x8]
100671fd0:     	ldr	x8, [x8, #0x30]
100671fd4:     	mov	x0, x27
100671fd8:     	blr	x8
100671fdc:     	ldr	w8, [sp, #0x68]
100671fe0:     	tbnz	w8, #0x0, 0x100671f50 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x2120>
100671fe4:     	ldr	q0, [x22, #0x60]
100671fe8:     	stur	q0, [x29, #-0xc0]
100671fec:     	ldr	x8, [x22, #0x70]
100671ff0:     	stur	x8, [x29, #-0xb0]
100671ff4:     	stp	xzr, xzr, [x22, #0x68]
100671ff8:     	str	xzr, [x22, #0x60]
100671ffc:     	mov	w1, #0x38               ; =56
100672000:     	b	0x100671624 <_impl_backend$services$canvas_collaboration$authority_client$$$function__4_verify+0x17f4>

