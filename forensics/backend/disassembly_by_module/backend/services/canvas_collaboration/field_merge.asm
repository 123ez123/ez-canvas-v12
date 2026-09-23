; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_collaboration.field_merge
; NOT original source code.

00000001006bc528 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields>:
1006bc528:     	sub	sp, sp, #0x130
1006bc52c:     	stp	x28, x27, [sp, #0xd0]
1006bc530:     	stp	x26, x25, [sp, #0xe0]
1006bc534:     	stp	x24, x23, [sp, #0xf0]
1006bc538:     	stp	x22, x21, [sp, #0x100]
1006bc53c:     	stp	x20, x19, [sp, #0x110]
1006bc540:     	stp	x29, x30, [sp, #0x120]
1006bc544:     	add	x29, sp, #0x120
1006bc548:     	mov	x22, x0
1006bc54c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bc550:     	ldr	x8, [x8, #0x10]
1006bc554:     	ldr	x8, [x8]
1006bc558:     	stur	x8, [x29, #-0x60]
1006bc55c:     	ldp	x21, x20, [x2]
1006bc560:     	ldr	x19, [x2, #0x10]
1006bc564:     	stp	xzr, xzr, [sp, #0x80]
1006bc568:     	str	xzr, [sp, #0x90]
1006bc56c:     	adrp	x27, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bc570:     	ldr	x23, [x27, #0x3f8]
1006bc574:     	cbz	x23, 0x1006bc5b4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x8c>
1006bc578:     	ldr	x8, [x23]
1006bc57c:     	cmp	x8, #0x2
1006bc580:     	b.lt	0x1006bc590 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x68>
1006bc584:     	sub	x8, x8, #0x1
1006bc588:     	str	x8, [x23]
1006bc58c:     	b	0x1006bc5b4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x8c>
1006bc590:     	ldr	x9, [x23, #0x10]
1006bc594:     	cbz	x9, 0x1006bc5dc <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xb4>
1006bc598:     	subs	x8, x8, #0x1
1006bc59c:     	str	x8, [x23]
1006bc5a0:     	b.ne	0x1006bc5b4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x8c>
1006bc5a4:     	ldr	x8, [x23, #0x8]
1006bc5a8:     	ldr	x8, [x8, #0x30]
1006bc5ac:     	mov	x0, x23
1006bc5b0:     	blr	x8
1006bc5b4:     	adrp	x24, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bc5b8:     	add	x24, x24, #0x3f0
1006bc5bc:     	ldr	x1, [x24]
1006bc5c0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006bc5c4:     	ldr	x2, [x8, #0x970]
1006bc5c8:     	mov	x0, x22
1006bc5cc:     	mov	w3, #0x30               ; =48
1006bc5d0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006bc5d4:     	mov	x23, x0
1006bc5d8:     	str	x0, [x24, #0x8]
1006bc5dc:     	ldr	x9, [x22, #0x38]
1006bc5e0:     	add	x10, x23, #0x58
1006bc5e4:     	ldr	x8, [x9, #0x8]
1006bc5e8:     	str	x8, [x23, #0x88]
1006bc5ec:     	str	x10, [x9, #0x8]
1006bc5f0:     	cbz	x8, 0x1006bc63c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x114>
1006bc5f4:     	ldrb	w9, [x8, #0x45]
1006bc5f8:     	cmp	w9, #0x1
1006bc5fc:     	b.eq	0x1006bc61c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xf4>
1006bc600:     	ldr	x9, [x8, #0x38]
1006bc604:     	ldr	x10, [x8, #0x20]
1006bc608:     	ldrsw	x11, [x10, #0xa8]
1006bc60c:     	add	x10, x10, x11, lsl #1
1006bc610:     	add	x10, x10, #0xb8
1006bc614:     	cmp	x9, x10
1006bc618:     	b.lo	0x1006bc63c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x114>
1006bc61c:     	ldr	x9, [x23, #0x80]
1006bc620:     	cbz	x9, 0x1006bc63c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x114>
1006bc624:     	ldr	x8, [x8, #0x28]
1006bc628:     	str	x8, [x9, #0x10]
1006bc62c:     	cbz	x8, 0x1006bc63c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x114>
1006bc630:     	ldr	x9, [x8]
1006bc634:     	add	x9, x9, #0x1
1006bc638:     	str	x9, [x8]
1006bc63c:     	str	wzr, [x23, #0x40]
1006bc640:     	ldr	x8, [x23]
1006bc644:     	add	x8, x8, #0x1
1006bc648:     	str	x8, [x23]
1006bc64c:     	mov	x0, x21
1006bc650:     	mov	x1, x20
1006bc654:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
1006bc658:     	cmp	w0, #0x1
1006bc65c:     	b.eq	0x1006bc6e4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1bc>
1006bc660:     	cmn	w0, #0x1
1006bc664:     	b.eq	0x1006bc684 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x15c>
1006bc668:     	mov	x0, x19
1006bc66c:     	mov	x1, x20
1006bc670:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
1006bc674:     	cmp	w0, #0x1
1006bc678:     	b.eq	0x1006bc6e4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1bc>
1006bc67c:     	cmn	w0, #0x1
1006bc680:     	b.ne	0x1006bca44 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x51c>
1006bc684:     	mov	x25, #0x0               ; =0
1006bc688:     	mov	x26, #0x0               ; =0
1006bc68c:     	mov	x24, #0x0               ; =0
1006bc690:     	ldr	q0, [x22, #0x60]
1006bc694:     	str	q0, [sp, #0x80]
1006bc698:     	ldr	x8, [x22, #0x70]
1006bc69c:     	str	x8, [sp, #0x90]
1006bc6a0:     	stp	xzr, xzr, [x22, #0x68]
1006bc6a4:     	str	xzr, [x22, #0x60]
1006bc6a8:     	mov	w1, #0x9                ; =9
1006bc6ac:     	ldr	x28, [sp, #0x90]
1006bc6b0:     	cbz	x28, 0x1006bc7c8 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x2a0>
1006bc6b4:     	ldr	x8, [x28, #0x18]
1006bc6b8:     	cmp	x8, x23
1006bc6bc:     	b.eq	0x1006bc804 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x2dc>
1006bc6c0:     	mov	x0, x23
1006bc6c4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006bc6c8:     	str	x28, [x0, #0x10]
1006bc6cc:     	ldr	x8, [x28]
1006bc6d0:     	add	x8, x8, #0x1
1006bc6d4:     	str	x8, [x28]
1006bc6d8:     	ldr	x8, [sp, #0x90]
1006bc6dc:     	cbnz	x8, 0x1006bc7d8 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x2b0>
1006bc6e0:     	b	0x1006bc800 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x2d8>
1006bc6e4:     	mov	x25, #0x0               ; =0
1006bc6e8:     	mov	x28, #0x0               ; =0
1006bc6ec:     	mov	x23, #0x0               ; =0
1006bc6f0:     	mov	x24, x19
1006bc6f4:     	ldr	x8, [x24]
1006bc6f8:     	add	x8, x8, #0x1
1006bc6fc:     	str	x8, [x24]
1006bc700:     	ldr	x8, [x22, #0x38]
1006bc704:     	ldr	x9, [x8, #0x8]
1006bc708:     	ldp	x22, x9, [x9, #0x28]
1006bc70c:     	str	x9, [x8, #0x8]
1006bc710:     	mov	w8, #-0x1               ; =-1
1006bc714:     	str	w8, [x22, #0x40]
1006bc718:     	ldr	x0, [x22, #0x10]
1006bc71c:     	cbz	x0, 0x1006bc734 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x20c>
1006bc720:     	str	xzr, [x22, #0x10]
1006bc724:     	ldr	x8, [x0]
1006bc728:     	subs	x8, x8, #0x1
1006bc72c:     	str	x8, [x0]
1006bc730:     	b.eq	0x1006bca8c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x564>
1006bc734:     	ldr	x8, [x22]
1006bc738:     	subs	x8, x8, #0x1
1006bc73c:     	str	x8, [x22]
1006bc740:     	b.ne	0x1006bc754 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x22c>
1006bc744:     	ldr	x8, [x22, #0x8]
1006bc748:     	ldr	x8, [x8, #0x30]
1006bc74c:     	mov	x0, x22
1006bc750:     	blr	x8
1006bc754:     	str	xzr, [x22, #0x88]
1006bc758:     	cbz	x23, 0x1006bc77c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x254>
1006bc75c:     	ldr	x8, [x23]
1006bc760:     	subs	x8, x8, #0x1
1006bc764:     	str	x8, [x23]
1006bc768:     	b.ne	0x1006bc77c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x254>
1006bc76c:     	ldr	x8, [x23, #0x8]
1006bc770:     	ldr	x8, [x8, #0x30]
1006bc774:     	mov	x0, x23
1006bc778:     	blr	x8
1006bc77c:     	cbz	x28, 0x1006bc790 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x268>
1006bc780:     	ldr	x8, [x28]
1006bc784:     	subs	x8, x8, #0x1
1006bc788:     	str	x8, [x28]
1006bc78c:     	b.eq	0x1006bcaac <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x584>
1006bc790:     	cbz	x25, 0x1006bc7a4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x27c>
1006bc794:     	ldr	x8, [x25]
1006bc798:     	subs	x8, x8, #0x1
1006bc79c:     	str	x8, [x25]
1006bc7a0:     	b.eq	0x1006bcac4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x59c>
1006bc7a4:     	ldr	x8, [x21]
1006bc7a8:     	subs	x8, x8, #0x1
1006bc7ac:     	str	x8, [x21]
1006bc7b0:     	b.eq	0x1006bcae4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x5bc>
1006bc7b4:     	ldr	x8, [x20]
1006bc7b8:     	subs	x8, x8, #0x1
1006bc7bc:     	str	x8, [x20]
1006bc7c0:     	b.ne	0x1006bcb14 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x5ec>
1006bc7c4:     	b	0x1006bcb04 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x5dc>
1006bc7c8:     	mov	x0, x23
1006bc7cc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006bc7d0:     	ldr	x8, [sp, #0x90]
1006bc7d4:     	cbz	x8, 0x1006bc800 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x2d8>
1006bc7d8:     	ldr	x9, [x8]
1006bc7dc:     	subs	x9, x9, #0x1
1006bc7e0:     	str	x9, [x8]
1006bc7e4:     	b.ne	0x1006bc800 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x2d8>
1006bc7e8:     	ldr	x9, [x8, #0x8]
1006bc7ec:     	ldr	x9, [x9, #0x30]
1006bc7f0:     	mov	x28, x0
1006bc7f4:     	mov	x0, x8
1006bc7f8:     	blr	x9
1006bc7fc:     	mov	x0, x28
1006bc800:     	str	x0, [sp, #0x90]
1006bc804:     	stp	x26, x25, [sp, #0x20]
1006bc808:     	stp	x19, x24, [sp, #0x10]
1006bc80c:     	stp	x21, x20, [sp]
1006bc810:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006bc814:     	add	x1, x1, #0xd69
1006bc818:     	mov	x0, x23
1006bc81c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006bc820:     	ldr	x0, [x27, #0x3f8]
1006bc824:     	cmp	x23, x0
1006bc828:     	b.ne	0x1006bc84c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x324>
1006bc82c:     	ldr	x8, [x0]
1006bc830:     	subs	x8, x8, #0x1
1006bc834:     	str	x8, [x0]
1006bc838:     	b.ne	0x1006bc848 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x320>
1006bc83c:     	ldr	x8, [x0, #0x8]
1006bc840:     	ldr	x8, [x8, #0x30]
1006bc844:     	blr	x8
1006bc848:     	str	xzr, [x27, #0x3f8]
1006bc84c:     	ldr	x8, [x22, #0x38]
1006bc850:     	ldr	x9, [x8, #0x8]
1006bc854:     	ldp	x23, x9, [x9, #0x28]
1006bc858:     	str	x9, [x8, #0x8]
1006bc85c:     	mov	w8, #-0x1               ; =-1
1006bc860:     	str	w8, [x23, #0x40]
1006bc864:     	ldr	x0, [x23, #0x10]
1006bc868:     	cbz	x0, 0x1006bc880 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x358>
1006bc86c:     	str	xzr, [x23, #0x10]
1006bc870:     	ldr	x8, [x0]
1006bc874:     	subs	x8, x8, #0x1
1006bc878:     	str	x8, [x0]
1006bc87c:     	b.eq	0x1006bca24 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x4fc>
1006bc880:     	ldr	x8, [x23]
1006bc884:     	subs	x8, x8, #0x1
1006bc888:     	str	x8, [x23]
1006bc88c:     	b.ne	0x1006bc8a0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x378>
1006bc890:     	ldr	x8, [x23, #0x8]
1006bc894:     	ldr	x8, [x8, #0x30]
1006bc898:     	mov	x0, x23
1006bc89c:     	blr	x8
1006bc8a0:     	str	xzr, [x23, #0x88]
1006bc8a4:     	ldr	q0, [sp, #0x80]
1006bc8a8:     	str	q0, [sp, #0x60]
1006bc8ac:     	ldr	x8, [sp, #0x90]
1006bc8b0:     	str	x8, [sp, #0x70]
1006bc8b4:     	stp	xzr, xzr, [sp, #0x80]
1006bc8b8:     	str	xzr, [sp, #0x90]
1006bc8bc:     	cbz	x24, 0x1006bc8e0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x3b8>
1006bc8c0:     	ldr	x8, [x24]
1006bc8c4:     	subs	x8, x8, #0x1
1006bc8c8:     	str	x8, [x24]
1006bc8cc:     	b.ne	0x1006bc8e0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x3b8>
1006bc8d0:     	ldr	x8, [x24, #0x8]
1006bc8d4:     	ldr	x8, [x8, #0x30]
1006bc8d8:     	mov	x0, x24
1006bc8dc:     	blr	x8
1006bc8e0:     	cbz	x26, 0x1006bc904 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x3dc>
1006bc8e4:     	ldr	x8, [x26]
1006bc8e8:     	subs	x8, x8, #0x1
1006bc8ec:     	str	x8, [x26]
1006bc8f0:     	b.ne	0x1006bc904 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x3dc>
1006bc8f4:     	ldr	x8, [x26, #0x8]
1006bc8f8:     	ldr	x8, [x8, #0x30]
1006bc8fc:     	mov	x0, x26
1006bc900:     	blr	x8
1006bc904:     	cbz	x25, 0x1006bc928 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x400>
1006bc908:     	ldr	x8, [x25]
1006bc90c:     	subs	x8, x8, #0x1
1006bc910:     	str	x8, [x25]
1006bc914:     	b.ne	0x1006bc928 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x400>
1006bc918:     	ldr	x8, [x25, #0x8]
1006bc91c:     	ldr	x8, [x8, #0x30]
1006bc920:     	mov	x0, x25
1006bc924:     	blr	x8
1006bc928:     	ldr	q0, [sp, #0x60]
1006bc92c:     	str	q0, [sp, #0x80]
1006bc930:     	ldr	x8, [sp, #0x70]
1006bc934:     	str	x8, [sp, #0x90]
1006bc938:     	ldr	x8, [x21]
1006bc93c:     	subs	x8, x8, #0x1
1006bc940:     	str	x8, [x21]
1006bc944:     	b.eq	0x1006bc9d0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x4a8>
1006bc948:     	ldr	x8, [x20]
1006bc94c:     	subs	x8, x8, #0x1
1006bc950:     	str	x8, [x20]
1006bc954:     	b.eq	0x1006bc9f0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x4c8>
1006bc958:     	ldr	x8, [x19]
1006bc95c:     	subs	x8, x8, #0x1
1006bc960:     	str	x8, [x19]
1006bc964:     	b.eq	0x1006bca10 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x4e8>
1006bc968:     	ldr	x8, [sp, #0x90]
1006bc96c:     	ldp	x0, x20, [x22, #0x60]
1006bc970:     	ldr	x19, [x22, #0x70]
1006bc974:     	ldr	q0, [sp, #0x80]
1006bc978:     	str	q0, [x22, #0x60]
1006bc97c:     	str	x8, [x22, #0x70]
1006bc980:     	cbz	x0, 0x1006bc9a0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x478>
1006bc984:     	ldr	x8, [x0]
1006bc988:     	subs	x8, x8, #0x1
1006bc98c:     	str	x8, [x0]
1006bc990:     	b.ne	0x1006bc9a0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x478>
1006bc994:     	ldr	x8, [x0, #0x8]
1006bc998:     	ldr	x8, [x8, #0x30]
1006bc99c:     	blr	x8
1006bc9a0:     	cbz	x20, 0x1006bc9c4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x49c>
1006bc9a4:     	ldr	x8, [x20]
1006bc9a8:     	subs	x8, x8, #0x1
1006bc9ac:     	str	x8, [x20]
1006bc9b0:     	b.ne	0x1006bc9c4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x49c>
1006bc9b4:     	ldr	x8, [x20, #0x8]
1006bc9b8:     	ldr	x8, [x8, #0x30]
1006bc9bc:     	mov	x0, x20
1006bc9c0:     	blr	x8
1006bc9c4:     	mov	x24, #0x0               ; =0
1006bc9c8:     	cbnz	x19, 0x1006bcb14 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x5ec>
1006bc9cc:     	b	0x1006bcb34 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x60c>
1006bc9d0:     	ldr	x8, [x21, #0x8]
1006bc9d4:     	ldr	x8, [x8, #0x30]
1006bc9d8:     	mov	x0, x21
1006bc9dc:     	blr	x8
1006bc9e0:     	ldr	x8, [x20]
1006bc9e4:     	subs	x8, x8, #0x1
1006bc9e8:     	str	x8, [x20]
1006bc9ec:     	b.ne	0x1006bc958 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x430>
1006bc9f0:     	ldr	x8, [x20, #0x8]
1006bc9f4:     	ldr	x8, [x8, #0x30]
1006bc9f8:     	mov	x0, x20
1006bc9fc:     	blr	x8
1006bca00:     	ldr	x8, [x19]
1006bca04:     	subs	x8, x8, #0x1
1006bca08:     	str	x8, [x19]
1006bca0c:     	b.ne	0x1006bc968 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x440>
1006bca10:     	ldr	x8, [x19, #0x8]
1006bca14:     	ldr	x8, [x8, #0x30]
1006bca18:     	mov	x0, x19
1006bca1c:     	blr	x8
1006bca20:     	b	0x1006bc968 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x440>
1006bca24:     	ldr	x8, [x0, #0x8]
1006bca28:     	ldr	x8, [x8, #0x30]
1006bca2c:     	blr	x8
1006bca30:     	ldr	x8, [x23]
1006bca34:     	subs	x8, x8, #0x1
1006bca38:     	str	x8, [x23]
1006bca3c:     	b.ne	0x1006bc8a0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x378>
1006bca40:     	b	0x1006bc890 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x368>
1006bca44:     	mov	x0, x19
1006bca48:     	mov	x1, x21
1006bca4c:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
1006bca50:     	cmp	w0, #0x1
1006bca54:     	b.eq	0x1006bcb70 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x648>
1006bca58:     	cmn	w0, #0x1
1006bca5c:     	b.ne	0x1006bcbc0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x698>
1006bca60:     	mov	x25, #0x0               ; =0
1006bca64:     	mov	x26, #0x0               ; =0
1006bca68:     	mov	x24, #0x0               ; =0
1006bca6c:     	ldr	q0, [x22, #0x60]
1006bca70:     	str	q0, [sp, #0x80]
1006bca74:     	ldr	x8, [x22, #0x70]
1006bca78:     	str	x8, [sp, #0x90]
1006bca7c:     	stp	xzr, xzr, [x22, #0x68]
1006bca80:     	str	xzr, [x22, #0x60]
1006bca84:     	mov	w1, #0xb                ; =11
1006bca88:     	b	0x1006bc6ac <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x184>
1006bca8c:     	ldr	x8, [x0, #0x8]
1006bca90:     	ldr	x8, [x8, #0x30]
1006bca94:     	blr	x8
1006bca98:     	ldr	x8, [x22]
1006bca9c:     	subs	x8, x8, #0x1
1006bcaa0:     	str	x8, [x22]
1006bcaa4:     	b.ne	0x1006bc754 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x22c>
1006bcaa8:     	b	0x1006bc744 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x21c>
1006bcaac:     	ldr	x8, [x28, #0x8]
1006bcab0:     	ldr	x8, [x8, #0x30]
1006bcab4:     	mov	x0, x28
1006bcab8:     	blr	x8
1006bcabc:     	cbnz	x25, 0x1006bc794 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x26c>
1006bcac0:     	b	0x1006bc7a4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x27c>
1006bcac4:     	ldr	x8, [x25, #0x8]
1006bcac8:     	ldr	x8, [x8, #0x30]
1006bcacc:     	mov	x0, x25
1006bcad0:     	blr	x8
1006bcad4:     	ldr	x8, [x21]
1006bcad8:     	subs	x8, x8, #0x1
1006bcadc:     	str	x8, [x21]
1006bcae0:     	b.ne	0x1006bc7b4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x28c>
1006bcae4:     	ldr	x8, [x21, #0x8]
1006bcae8:     	ldr	x8, [x8, #0x30]
1006bcaec:     	mov	x0, x21
1006bcaf0:     	blr	x8
1006bcaf4:     	ldr	x8, [x20]
1006bcaf8:     	subs	x8, x8, #0x1
1006bcafc:     	str	x8, [x20]
1006bcb00:     	b.ne	0x1006bcb14 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x5ec>
1006bcb04:     	ldr	x8, [x20, #0x8]
1006bcb08:     	ldr	x8, [x8, #0x30]
1006bcb0c:     	mov	x0, x20
1006bcb10:     	blr	x8
1006bcb14:     	ldr	x8, [x19]
1006bcb18:     	subs	x8, x8, #0x1
1006bcb1c:     	str	x8, [x19]
1006bcb20:     	b.ne	0x1006bcb34 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x60c>
1006bcb24:     	ldr	x8, [x19, #0x8]
1006bcb28:     	ldr	x8, [x8, #0x30]
1006bcb2c:     	mov	x0, x19
1006bcb30:     	blr	x8
1006bcb34:     	ldur	x8, [x29, #-0x60]
1006bcb38:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bcb3c:     	ldr	x9, [x9, #0x10]
1006bcb40:     	ldr	x9, [x9]
1006bcb44:     	cmp	x9, x8
1006bcb48:     	b.ne	0x1006bd730 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1208>
1006bcb4c:     	mov	x0, x24
1006bcb50:     	ldp	x29, x30, [sp, #0x120]
1006bcb54:     	ldp	x20, x19, [sp, #0x110]
1006bcb58:     	ldp	x22, x21, [sp, #0x100]
1006bcb5c:     	ldp	x24, x23, [sp, #0xf0]
1006bcb60:     	ldp	x26, x25, [sp, #0xe0]
1006bcb64:     	ldp	x28, x27, [sp, #0xd0]
1006bcb68:     	add	sp, sp, #0x130
1006bcb6c:     	ret
1006bcb70:     	bl	0x1006bd878 <_module_var_accessor_backend$services$canvas_collaboration$field_merge$MISSING>
1006bcb74:     	cbz	x0, 0x1006bd4f4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xfcc>
1006bcb78:     	cmp	x20, x0
1006bcb7c:     	b.eq	0x1006bce00 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x8d8>
1006bcb80:     	bl	0x1006bd99c <_module_var_accessor_backend$services$canvas_collaboration$field_merge$copy>
1006bcb84:     	cbz	x0, 0x1006bd55c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1034>
1006bcb88:     	mov	x1, x0
1006bcb8c:     	mov	w8, #0xc                ; =12
1006bcb90:     	str	w8, [x23, #0x28]
1006bcb94:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bcb98:     	ldr	x2, [x8, #0x438]
1006bcb9c:     	mov	x0, x22
1006bcba0:     	mov	x3, x20
1006bcba4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006bcba8:     	mov	x24, x0
1006bcbac:     	mov	x25, #0x0               ; =0
1006bcbb0:     	cbz	x0, 0x1006bce1c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x8f4>
1006bcbb4:     	mov	x28, #0x0               ; =0
1006bcbb8:     	mov	x23, #0x0               ; =0
1006bcbbc:     	b	0x1006bc700 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1d8>
1006bcbc0:     	mov	x0, x22
1006bcbc4:     	mov	w1, #0x3                ; =3
1006bcbc8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006bcbcc:     	mov	x25, x0
1006bcbd0:     	ldr	x8, [x21]
1006bcbd4:     	add	x8, x8, #0x1
1006bcbd8:     	str	x8, [x21]
1006bcbdc:     	str	x21, [x0, #0x18]
1006bcbe0:     	ldr	x8, [x20]
1006bcbe4:     	add	x8, x8, #0x1
1006bcbe8:     	str	x8, [x20]
1006bcbec:     	str	x20, [x0, #0x20]
1006bcbf0:     	ldr	x8, [x19]
1006bcbf4:     	add	x8, x8, #0x1
1006bcbf8:     	str	x8, [x19]
1006bcbfc:     	str	x19, [x0, #0x28]
1006bcc00:     	ldr	x8, [x0, #0x8]
1006bcc04:     	ldr	x8, [x8, #0xd8]
1006bcc08:     	cbz	x8, 0x1006bcc20 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x6f8>
1006bcc0c:     	mov	x0, x25
1006bcc10:     	blr	x8
1006bcc14:     	mov	x24, x0
1006bcc18:     	ldr	x8, [x25]
1006bcc1c:     	b	0x1006bccd0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x7a8>
1006bcc20:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bcc24:     	ldr	x26, [x26, #0x288]
1006bcc28:     	ldr	x8, [x26, #0xa8]
1006bcc2c:     	lsr	x9, x8, #10
1006bcc30:     	and	x9, x9, #0x10
1006bcc34:     	and	x8, x8, #0x10
1006bcc38:     	add	x24, x9, x8
1006bcc3c:     	ldr	x8, [x26, #0x20]
1006bcc40:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
1006bcc44:     	add	x9, x9, #0x308
1006bcc48:     	ldr	x9, [x9]
1006bcc4c:     	add	x1, x24, x8
1006bcc50:     	mov	x0, #0x0                ; =0
1006bcc54:     	blr	x9
1006bcc58:     	add	x24, x0, x24
1006bcc5c:     	stp	xzr, xzr, [x0]
1006bcc60:     	mov	x0, x24
1006bcc64:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
1006bcc68:     	str	x26, [x24, #0x8]
1006bcc6c:     	ldrb	w8, [x26, #0xa9]
1006bcc70:     	tbz	w8, #0x1, 0x1006bcc80 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x758>
1006bcc74:     	ldr	x8, [x26]
1006bcc78:     	add	x8, x8, #0x1
1006bcc7c:     	str	x8, [x26]
1006bcc80:     	mov	w8, #0x1                ; =1
1006bcc84:     	str	x8, [x24]
1006bcc88:     	str	xzr, [x24, #0x10]
1006bcc8c:     	ldr	x8, [x25]
1006bcc90:     	add	x8, x8, #0x1
1006bcc94:     	str	x8, [x25]
1006bcc98:     	str	x25, [x24, #0x18]
1006bcc9c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bcca0:     	ldr	x9, [x9, #0x358]
1006bcca4:     	sub	x10, x24, #0x10
1006bcca8:     	ldr	x9, [x9, #0x270]
1006bccac:     	ldr	x9, [x9, #0x10]
1006bccb0:     	ldr	x9, [x9, #0x2e8]
1006bccb4:     	ldr	x11, [x9, #0x8]
1006bccb8:     	str	x10, [x11]
1006bccbc:     	ldur	x12, [x24, #-0x8]
1006bccc0:     	and	x12, x12, #0x3
1006bccc4:     	orr	x11, x12, x11
1006bccc8:     	stp	x9, x11, [x24, #-0x10]
1006bcccc:     	str	x10, [x9, #0x8]
1006bccd0:     	subs	x8, x8, #0x1
1006bccd4:     	str	x8, [x25]
1006bccd8:     	b.ne	0x1006bccec <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x7c4>
1006bccdc:     	ldr	x8, [x25, #0x8]
1006bcce0:     	ldr	x8, [x8, #0x30]
1006bcce4:     	mov	x0, x25
1006bcce8:     	blr	x8
1006bccec:     	mov	x0, x24
1006bccf0:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
1006bccf4:     	stur	x0, [x29, #-0x80]
1006bccf8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006bccfc:     	ldr	x1, [x8, #0x970]
1006bcd00:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bcd04:     	add	x8, x8, #0x3e8
1006bcd08:     	ldp	x2, x3, [x8, #0x98]
1006bcd0c:     	ldr	x4, [x8]
1006bcd10:     	adrp	x0, 0x1006bd000 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xad8>
1006bcd14:     	add	x0, x0, #0xfe0
1006bcd18:     	sub	x5, x29, #0x80
1006bcd1c:     	mov	w6, #0x1                ; =1
1006bcd20:     	mov	w7, #0x478              ; =1144
1006bcd24:     	bl	0x102405f44 <_Nuitka_Generator_New>
1006bcd28:     	mov	x25, x0
1006bcd2c:     	ldr	x8, [x24]
1006bcd30:     	subs	x8, x8, #0x1
1006bcd34:     	str	x8, [x24]
1006bcd38:     	b.ne	0x1006bcd4c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x824>
1006bcd3c:     	ldr	x8, [x24, #0x8]
1006bcd40:     	ldr	x8, [x8, #0x30]
1006bcd44:     	mov	x0, x24
1006bcd48:     	blr	x8
1006bcd4c:     	mov	x0, x22
1006bcd50:     	mov	x1, x25
1006bcd54:     	bl	0x10256f960 <_BUILTIN_ALL>
1006bcd58:     	mov	x24, x0
1006bcd5c:     	ldr	x8, [x25]
1006bcd60:     	subs	x8, x8, #0x1
1006bcd64:     	str	x8, [x25]
1006bcd68:     	b.ne	0x1006bcd7c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x854>
1006bcd6c:     	ldr	x8, [x25, #0x8]
1006bcd70:     	ldr	x8, [x8, #0x30]
1006bcd74:     	mov	x0, x25
1006bcd78:     	blr	x8
1006bcd7c:     	cbz	x24, 0x1006bcdd8 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x8b0>
1006bcd80:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bcd84:     	ldr	x8, [x8, #0x3a0]
1006bcd88:     	cmp	x24, x8
1006bcd8c:     	b.eq	0x1006bce80 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x958>
1006bcd90:     	mov	w25, #0x0               ; =0
1006bcd94:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bcd98:     	ldr	x8, [x8, #0x380]
1006bcd9c:     	cmp	x24, x8
1006bcda0:     	b.eq	0x1006bce84 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x95c>
1006bcda4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bcda8:     	ldr	x8, [x8, #0x388]
1006bcdac:     	cmp	x24, x8
1006bcdb0:     	b.eq	0x1006bce84 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x95c>
1006bcdb4:     	ldr	x8, [x24, #0x8]
1006bcdb8:     	ldr	x9, [x8, #0x60]
1006bcdbc:     	cbz	x9, 0x1006bce40 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x918>
1006bcdc0:     	ldr	x9, [x9, #0x48]
1006bcdc4:     	cbz	x9, 0x1006bce40 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x918>
1006bcdc8:     	mov	x0, x24
1006bcdcc:     	blr	x9
1006bcdd0:     	sxtw	x0, w0
1006bcdd4:     	b	0x1006bce74 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x94c>
1006bcdd8:     	mov	x25, #0x0               ; =0
1006bcddc:     	mov	x26, #0x0               ; =0
1006bcde0:     	ldr	q0, [x22, #0x60]
1006bcde4:     	str	q0, [sp, #0x80]
1006bcde8:     	ldr	x8, [x22, #0x70]
1006bcdec:     	str	x8, [sp, #0x90]
1006bcdf0:     	stp	xzr, xzr, [x22, #0x68]
1006bcdf4:     	str	xzr, [x22, #0x60]
1006bcdf8:     	mov	w1, #0xd                ; =13
1006bcdfc:     	b	0x1006bc6ac <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x184>
1006bce00:     	bl	0x1006bd878 <_module_var_accessor_backend$services$canvas_collaboration$field_merge$MISSING>
1006bce04:     	mov	x24, x0
1006bce08:     	cbz	x0, 0x1006bd5f0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x10c8>
1006bce0c:     	mov	x25, #0x0               ; =0
1006bce10:     	mov	x28, #0x0               ; =0
1006bce14:     	mov	x23, #0x0               ; =0
1006bce18:     	b	0x1006bc6f4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1cc>
1006bce1c:     	mov	x26, #0x0               ; =0
1006bce20:     	ldr	q0, [x22, #0x60]
1006bce24:     	str	q0, [sp, #0x80]
1006bce28:     	ldr	x8, [x22, #0x70]
1006bce2c:     	str	x8, [sp, #0x90]
1006bce30:     	stp	xzr, xzr, [x22, #0x68]
1006bce34:     	str	xzr, [x22, #0x60]
1006bce38:     	mov	w1, #0xc                ; =12
1006bce3c:     	b	0x1006bc6ac <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x184>
1006bce40:     	ldr	x9, [x8, #0x70]
1006bce44:     	cbz	x9, 0x1006bce5c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x934>
1006bce48:     	ldr	x9, [x9]
1006bce4c:     	cbz	x9, 0x1006bce5c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x934>
1006bce50:     	mov	x0, x24
1006bce54:     	blr	x9
1006bce58:     	b	0x1006bce74 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x94c>
1006bce5c:     	ldr	x8, [x8, #0x68]
1006bce60:     	cbz	x8, 0x1006bce80 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x958>
1006bce64:     	ldr	x8, [x8]
1006bce68:     	cbz	x8, 0x1006bce80 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x958>
1006bce6c:     	mov	x0, x24
1006bce70:     	blr	x8
1006bce74:     	cmp	x0, #0x0
1006bce78:     	cset	w25, gt
1006bce7c:     	b	0x1006bce84 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x95c>
1006bce80:     	mov	w25, #0x1               ; =1
1006bce84:     	ldr	x8, [x24]
1006bce88:     	subs	x8, x8, #0x1
1006bce8c:     	str	x8, [x24]
1006bce90:     	b.ne	0x1006bcea4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x97c>
1006bce94:     	ldr	x8, [x24, #0x8]
1006bce98:     	ldr	x8, [x8, #0x30]
1006bce9c:     	mov	x0, x24
1006bcea0:     	blr	x8
1006bcea4:     	tbz	w25, #0x0, 0x1006bcf3c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xa14>
1006bcea8:     	bl	0x1006bd99c <_module_var_accessor_backend$services$canvas_collaboration$field_merge$copy>
1006bceac:     	cbz	x0, 0x1006bd610 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x10e8>
1006bceb0:     	mov	x1, x0
1006bceb4:     	mov	w8, #0xe                ; =14
1006bceb8:     	str	w8, [x23, #0x28]
1006bcebc:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bcec0:     	ldr	x2, [x8, #0x438]
1006bcec4:     	mov	x0, x22
1006bcec8:     	mov	x3, x19
1006bcecc:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006bced0:     	mov	x24, x0
1006bced4:     	cbz	x0, 0x1006bcf88 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xa60>
1006bced8:     	mov	x0, x21
1006bcedc:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
1006bcee0:     	mov	x25, x0
1006bcee4:     	cbz	x0, 0x1006bd424 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xefc>
1006bcee8:     	mov	x0, x20
1006bceec:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
1006bcef0:     	cbnz	x0, 0x1006bcfdc <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xab4>
1006bcef4:     	ldr	q0, [x22, #0x60]
1006bcef8:     	str	q0, [sp, #0x80]
1006bcefc:     	ldr	x8, [x22, #0x70]
1006bcf00:     	str	x8, [sp, #0x90]
1006bcf04:     	stp	xzr, xzr, [x22, #0x68]
1006bcf08:     	str	xzr, [x22, #0x60]
1006bcf0c:     	ldr	x8, [x25]
1006bcf10:     	subs	x8, x8, #0x1
1006bcf14:     	str	x8, [x25]
1006bcf18:     	b.ne	0x1006bcf2c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xa04>
1006bcf1c:     	ldr	x8, [x25, #0x8]
1006bcf20:     	ldr	x8, [x8, #0x30]
1006bcf24:     	mov	x0, x25
1006bcf28:     	blr	x8
1006bcf2c:     	mov	x25, #0x0               ; =0
1006bcf30:     	mov	x26, #0x0               ; =0
1006bcf34:     	mov	w1, #0xf                ; =15
1006bcf38:     	b	0x1006bc6ac <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x184>
1006bcf3c:     	bl	0x1006bdebc <_module_var_accessor_backend$services$canvas_collaboration$field_merge$CollaborationError>
1006bcf40:     	cbz	x0, 0x1006bd638 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1110>
1006bcf44:     	mov	x1, x0
1006bcf48:     	mov	w8, #0x16               ; =22
1006bcf4c:     	str	w8, [x23, #0x28]
1006bcf50:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bcf54:     	ldr	x2, [x8, #0x478]
1006bcf58:     	mov	x0, x22
1006bcf5c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006bcf60:     	cbz	x0, 0x1006bcfb0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xa88>
1006bcf64:     	str	x0, [sp, #0x80]
1006bcf68:     	add	x1, sp, #0x80
1006bcf6c:     	mov	x0, x22
1006bcf70:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1006bcf74:     	mov	x25, #0x0               ; =0
1006bcf78:     	mov	x26, #0x0               ; =0
1006bcf7c:     	mov	x24, #0x0               ; =0
1006bcf80:     	mov	w1, #0x16               ; =22
1006bcf84:     	b	0x1006bc6ac <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x184>
1006bcf88:     	mov	x25, #0x0               ; =0
1006bcf8c:     	mov	x26, #0x0               ; =0
1006bcf90:     	ldr	q0, [x22, #0x60]
1006bcf94:     	str	q0, [sp, #0x80]
1006bcf98:     	ldr	x8, [x22, #0x70]
1006bcf9c:     	str	x8, [sp, #0x90]
1006bcfa0:     	stp	xzr, xzr, [x22, #0x68]
1006bcfa4:     	str	xzr, [x22, #0x60]
1006bcfa8:     	mov	w1, #0xe                ; =14
1006bcfac:     	b	0x1006bc6ac <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x184>
1006bcfb0:     	mov	x25, #0x0               ; =0
1006bcfb4:     	mov	x26, #0x0               ; =0
1006bcfb8:     	mov	x24, #0x0               ; =0
1006bcfbc:     	ldr	q0, [x22, #0x60]
1006bcfc0:     	str	q0, [sp, #0x80]
1006bcfc4:     	ldr	x8, [x22, #0x70]
1006bcfc8:     	str	x8, [sp, #0x90]
1006bcfcc:     	stp	xzr, xzr, [x22, #0x68]
1006bcfd0:     	str	xzr, [x22, #0x60]
1006bcfd4:     	mov	w1, #0x16               ; =22
1006bcfd8:     	b	0x1006bc6ac <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x184>
1006bcfdc:     	mov	x1, x0
1006bcfe0:     	mov	x0, x25
1006bcfe4:     	mov	x28, x1
1006bcfe8:     	bl	0x102423e5c <_BINARY_OPERATION_BITOR_OBJECT_OBJECT_OBJECT>
1006bcfec:     	mov	x26, x0
1006bcff0:     	ldr	x8, [x25]
1006bcff4:     	subs	x8, x8, #0x1
1006bcff8:     	str	x8, [x25]
1006bcffc:     	b.ne	0x1006bd010 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xae8>
1006bd000:     	ldr	x8, [x25, #0x8]
1006bd004:     	ldr	x8, [x8, #0x30]
1006bd008:     	mov	x0, x25
1006bd00c:     	blr	x8
1006bd010:     	ldr	x8, [x28]
1006bd014:     	subs	x8, x8, #0x1
1006bd018:     	str	x8, [x28]
1006bd01c:     	b.ne	0x1006bd030 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xb08>
1006bd020:     	mov	x0, x28
1006bd024:     	ldr	x8, [x28, #0x8]
1006bd028:     	ldr	x8, [x8, #0x30]
1006bd02c:     	blr	x8
1006bd030:     	mov	x0, x26
1006bd034:     	bl	0x102495ce0 <_MAKE_ITERATOR>
1006bd038:     	mov	x9, x0
1006bd03c:     	ldr	x8, [x26]
1006bd040:     	subs	x8, x8, #0x1
1006bd044:     	str	x8, [x26]
1006bd048:     	b.ne	0x1006bd064 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xb3c>
1006bd04c:     	ldr	x8, [x26, #0x8]
1006bd050:     	ldr	x8, [x8, #0x30]
1006bd054:     	mov	x0, x26
1006bd058:     	mov	x25, x9
1006bd05c:     	blr	x8
1006bd060:     	mov	x9, x25
1006bd064:     	cbz	x9, 0x1006bd420 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xef8>
1006bd068:     	str	xzr, [sp, #0x58]
1006bd06c:     	mov	x26, #0x0               ; =0
1006bd070:     	str	x9, [sp, #0x38]
1006bd074:     	mov	x28, x26
1006bd078:     	ldr	x25, [sp, #0x58]
1006bd07c:     	ldr	x8, [x9, #0x8]
1006bd080:     	ldr	x8, [x8, #0xe0]
1006bd084:     	mov	x0, x9
1006bd088:     	blr	x8
1006bd08c:     	cbz	x0, 0x1006bd500 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xfd8>
1006bd090:     	mov	x26, x0
1006bd094:     	cbz	x28, 0x1006bd0e8 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xbc0>
1006bd098:     	ldr	x8, [x28]
1006bd09c:     	subs	x8, x8, #0x1
1006bd0a0:     	str	x8, [x28]
1006bd0a4:     	b.ne	0x1006bd0b8 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xb90>
1006bd0a8:     	ldr	x8, [x28, #0x8]
1006bd0ac:     	ldr	x8, [x8, #0x30]
1006bd0b0:     	mov	x0, x28
1006bd0b4:     	blr	x8
1006bd0b8:     	ldr	x8, [x26]
1006bd0bc:     	add	x8, x8, #0x1
1006bd0c0:     	str	x8, [x26]
1006bd0c4:     	ldr	x8, [x28]
1006bd0c8:     	subs	x8, x8, #0x1
1006bd0cc:     	str	x8, [x28]
1006bd0d0:     	b.ne	0x1006bd0f4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xbcc>
1006bd0d4:     	ldr	x8, [x28, #0x8]
1006bd0d8:     	ldr	x8, [x8, #0x30]
1006bd0dc:     	mov	x0, x28
1006bd0e0:     	blr	x8
1006bd0e4:     	b	0x1006bd0f4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xbcc>
1006bd0e8:     	ldr	x8, [x26]
1006bd0ec:     	add	x8, x8, #0x1
1006bd0f0:     	str	x8, [x26]
1006bd0f4:     	bl	0x1006bdbd8 <_module_var_accessor_backend$services$canvas_collaboration$field_merge$merge_fields>
1006bd0f8:     	str	x0, [sp, #0x58]
1006bd0fc:     	cbz	x0, 0x1006bd734 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x120c>
1006bd100:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006bd104:     	add	x8, x8, #0xf78
1006bd108:     	ldr	x2, [x8, #0x160]
1006bd10c:     	mov	x0, x22
1006bd110:     	mov	x1, x21
1006bd114:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006bd118:     	cbz	x0, 0x1006bd448 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xf20>
1006bd11c:     	mov	x28, x0
1006bd120:     	bl	0x1006bd878 <_module_var_accessor_backend$services$canvas_collaboration$field_merge$MISSING>
1006bd124:     	cbz	x0, 0x1006bd750 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1228>
1006bd128:     	mov	w8, #0x10               ; =16
1006bd12c:     	str	w8, [x23, #0x28]
1006bd130:     	stp	x26, x0, [x29, #-0x80]
1006bd134:     	sub	x2, x29, #0x80
1006bd138:     	mov	x0, x22
1006bd13c:     	mov	x1, x28
1006bd140:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006bd144:     	ldr	x8, [x28]
1006bd148:     	subs	x8, x8, #0x1
1006bd14c:     	str	x8, [x28]
1006bd150:     	str	x0, [sp, #0x48]
1006bd154:     	b.ne	0x1006bd16c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xc44>
1006bd158:     	ldr	x8, [x28, #0x8]
1006bd15c:     	ldr	x8, [x8, #0x30]
1006bd160:     	mov	x0, x28
1006bd164:     	blr	x8
1006bd168:     	ldr	x0, [sp, #0x48]
1006bd16c:     	cbz	x0, 0x1006bd448 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xf20>
1006bd170:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006bd174:     	add	x8, x8, #0xf78
1006bd178:     	ldr	x2, [x8, #0x160]
1006bd17c:     	mov	x0, x22
1006bd180:     	mov	x1, x20
1006bd184:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006bd188:     	cbz	x0, 0x1006bd468 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xf40>
1006bd18c:     	mov	x28, x0
1006bd190:     	bl	0x1006bd878 <_module_var_accessor_backend$services$canvas_collaboration$field_merge$MISSING>
1006bd194:     	cbz	x0, 0x1006bd778 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1250>
1006bd198:     	mov	w8, #0x10               ; =16
1006bd19c:     	str	w8, [x23, #0x28]
1006bd1a0:     	stp	x26, x0, [x29, #-0x80]
1006bd1a4:     	sub	x2, x29, #0x80
1006bd1a8:     	mov	x0, x22
1006bd1ac:     	mov	x1, x28
1006bd1b0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006bd1b4:     	ldr	x8, [x28]
1006bd1b8:     	subs	x8, x8, #0x1
1006bd1bc:     	str	x8, [x28]
1006bd1c0:     	str	x0, [sp, #0x50]
1006bd1c4:     	b.ne	0x1006bd1dc <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xcb4>
1006bd1c8:     	ldr	x8, [x28, #0x8]
1006bd1cc:     	ldr	x8, [x8, #0x30]
1006bd1d0:     	mov	x0, x28
1006bd1d4:     	blr	x8
1006bd1d8:     	ldr	x0, [sp, #0x50]
1006bd1dc:     	cbz	x0, 0x1006bd468 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xf40>
1006bd1e0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006bd1e4:     	add	x8, x8, #0xf78
1006bd1e8:     	ldr	x2, [x8, #0x160]
1006bd1ec:     	mov	x0, x22
1006bd1f0:     	mov	x1, x19
1006bd1f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006bd1f8:     	cbz	x0, 0x1006bd49c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xf74>
1006bd1fc:     	mov	x28, x0
1006bd200:     	bl	0x1006bd878 <_module_var_accessor_backend$services$canvas_collaboration$field_merge$MISSING>
1006bd204:     	cbz	x0, 0x1006bd7b4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x128c>
1006bd208:     	mov	w8, #0x10               ; =16
1006bd20c:     	str	w8, [x23, #0x28]
1006bd210:     	stp	x26, x0, [x29, #-0x80]
1006bd214:     	sub	x2, x29, #0x80
1006bd218:     	mov	x0, x22
1006bd21c:     	mov	x1, x28
1006bd220:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006bd224:     	ldr	x8, [x28]
1006bd228:     	subs	x8, x8, #0x1
1006bd22c:     	str	x8, [x28]
1006bd230:     	str	x0, [sp, #0x40]
1006bd234:     	b.ne	0x1006bd24c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xd24>
1006bd238:     	ldr	x8, [x28, #0x8]
1006bd23c:     	ldr	x8, [x8, #0x30]
1006bd240:     	mov	x0, x28
1006bd244:     	blr	x8
1006bd248:     	ldr	x0, [sp, #0x40]
1006bd24c:     	cbz	x0, 0x1006bd49c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xf74>
1006bd250:     	mov	w8, #0x10               ; =16
1006bd254:     	str	w8, [x23, #0x28]
1006bd258:     	ldp	x28, x8, [sp, #0x48]
1006bd25c:     	stp	x28, x8, [x29, #-0x80]
1006bd260:     	stur	x0, [x29, #-0x70]
1006bd264:     	sub	x2, x29, #0x80
1006bd268:     	mov	x0, x22
1006bd26c:     	ldr	x1, [sp, #0x58]
1006bd270:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006bd274:     	str	x0, [sp, #0x58]
1006bd278:     	ldr	x8, [x28]
1006bd27c:     	subs	x8, x8, #0x1
1006bd280:     	str	x8, [x28]
1006bd284:     	b.eq	0x1006bd2bc <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xd94>
1006bd288:     	ldr	x0, [sp, #0x50]
1006bd28c:     	ldr	x8, [x0]
1006bd290:     	subs	x8, x8, #0x1
1006bd294:     	str	x8, [x0]
1006bd298:     	b.eq	0x1006bd2e0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xdb8>
1006bd29c:     	ldr	x0, [sp, #0x40]
1006bd2a0:     	ldr	x8, [x0]
1006bd2a4:     	subs	x8, x8, #0x1
1006bd2a8:     	str	x8, [x0]
1006bd2ac:     	ldr	x28, [sp, #0x58]
1006bd2b0:     	b.eq	0x1006bd304 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xddc>
1006bd2b4:     	cbnz	x28, 0x1006bd314 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xdec>
1006bd2b8:     	b	0x1006bd448 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xf20>
1006bd2bc:     	ldr	x8, [x28, #0x8]
1006bd2c0:     	ldr	x8, [x8, #0x30]
1006bd2c4:     	mov	x0, x28
1006bd2c8:     	blr	x8
1006bd2cc:     	ldr	x0, [sp, #0x50]
1006bd2d0:     	ldr	x8, [x0]
1006bd2d4:     	subs	x8, x8, #0x1
1006bd2d8:     	str	x8, [x0]
1006bd2dc:     	b.ne	0x1006bd29c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xd74>
1006bd2e0:     	ldr	x8, [x0, #0x8]
1006bd2e4:     	ldr	x8, [x8, #0x30]
1006bd2e8:     	blr	x8
1006bd2ec:     	ldr	x0, [sp, #0x40]
1006bd2f0:     	ldr	x8, [x0]
1006bd2f4:     	subs	x8, x8, #0x1
1006bd2f8:     	str	x8, [x0]
1006bd2fc:     	ldr	x28, [sp, #0x58]
1006bd300:     	b.ne	0x1006bd2b4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xd8c>
1006bd304:     	ldr	x8, [x0, #0x8]
1006bd308:     	ldr	x8, [x8, #0x30]
1006bd30c:     	blr	x8
1006bd310:     	cbz	x28, 0x1006bd448 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xf20>
1006bd314:     	cbz	x25, 0x1006bd338 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xe10>
1006bd318:     	ldr	x8, [x25]
1006bd31c:     	subs	x8, x8, #0x1
1006bd320:     	str	x8, [x25]
1006bd324:     	b.ne	0x1006bd338 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xe10>
1006bd328:     	ldr	x8, [x25, #0x8]
1006bd32c:     	ldr	x8, [x8, #0x30]
1006bd330:     	mov	x0, x25
1006bd334:     	blr	x8
1006bd338:     	bl	0x1006bd878 <_module_var_accessor_backend$services$canvas_collaboration$field_merge$MISSING>
1006bd33c:     	cbz	x0, 0x1006bd810 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x12e8>
1006bd340:     	cmp	x28, x0
1006bd344:     	b.eq	0x1006bd364 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xe3c>
1006bd348:     	mov	x0, x22
1006bd34c:     	mov	x1, x24
1006bd350:     	mov	x2, x26
1006bd354:     	mov	x3, x28
1006bd358:     	bl	0x1006bdcfc <_SET_SUBSCRIPT>
1006bd35c:     	tbnz	w0, #0x0, 0x1006bd3f0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xec8>
1006bd360:     	b	0x1006bd5d0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x10a8>
1006bd364:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bd368:     	ldr	x2, [x8, #0x468]
1006bd36c:     	mov	x0, x22
1006bd370:     	mov	x1, x24
1006bd374:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006bd378:     	cbz	x0, 0x1006bd650 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1128>
1006bd37c:     	mov	x25, x0
1006bd380:     	mov	w8, #0x12               ; =18
1006bd384:     	str	w8, [x23, #0x28]
1006bd388:     	stur	x26, [x29, #-0x80]
1006bd38c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bd390:     	ldr	x8, [x8, #0x388]
1006bd394:     	stur	x8, [x29, #-0x78]
1006bd398:     	sub	x2, x29, #0x80
1006bd39c:     	mov	x0, x22
1006bd3a0:     	mov	x1, x25
1006bd3a4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006bd3a8:     	ldr	x8, [x25]
1006bd3ac:     	subs	x8, x8, #0x1
1006bd3b0:     	str	x8, [x25]
1006bd3b4:     	b.ne	0x1006bd3d0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xea8>
1006bd3b8:     	ldr	x8, [x25, #0x8]
1006bd3bc:     	ldr	x8, [x8, #0x30]
1006bd3c0:     	mov	x28, x0
1006bd3c4:     	mov	x0, x25
1006bd3c8:     	blr	x8
1006bd3cc:     	mov	x0, x28
1006bd3d0:     	cbz	x0, 0x1006bd674 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x114c>
1006bd3d4:     	ldr	x8, [x0]
1006bd3d8:     	subs	x8, x8, #0x1
1006bd3dc:     	str	x8, [x0]
1006bd3e0:     	b.ne	0x1006bd3f0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xec8>
1006bd3e4:     	ldr	x8, [x0, #0x8]
1006bd3e8:     	ldr	x8, [x8, #0x30]
1006bd3ec:     	blr	x8
1006bd3f0:     	mov	x0, x22
1006bd3f4:     	bl	0x1006bde20 <_CONSIDER_THREADING>
1006bd3f8:     	ldr	x9, [sp, #0x38]
1006bd3fc:     	tbnz	w0, #0x0, 0x1006bd074 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xb4c>
1006bd400:     	ldr	q0, [x22, #0x60]
1006bd404:     	str	q0, [sp, #0x80]
1006bd408:     	ldr	x8, [x22, #0x70]
1006bd40c:     	str	x8, [sp, #0x90]
1006bd410:     	stp	xzr, xzr, [x22, #0x68]
1006bd414:     	str	xzr, [x22, #0x60]
1006bd418:     	mov	w1, #0xf                ; =15
1006bd41c:     	b	0x1006bd690 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1168>
1006bd420:     	mov	x25, #0x0               ; =0
1006bd424:     	mov	x26, #0x0               ; =0
1006bd428:     	ldr	q0, [x22, #0x60]
1006bd42c:     	str	q0, [sp, #0x80]
1006bd430:     	ldr	x8, [x22, #0x70]
1006bd434:     	str	x8, [sp, #0x90]
1006bd438:     	stp	xzr, xzr, [x22, #0x68]
1006bd43c:     	str	xzr, [x22, #0x60]
1006bd440:     	mov	w1, #0xf                ; =15
1006bd444:     	b	0x1006bc6ac <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x184>
1006bd448:     	ldr	q0, [x22, #0x60]
1006bd44c:     	str	q0, [sp, #0x80]
1006bd450:     	ldr	x8, [x22, #0x70]
1006bd454:     	str	x8, [sp, #0x90]
1006bd458:     	stp	xzr, xzr, [x22, #0x68]
1006bd45c:     	str	xzr, [x22, #0x60]
1006bd460:     	mov	w1, #0x10               ; =16
1006bd464:     	b	0x1006bd694 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x116c>
1006bd468:     	ldr	q0, [x22, #0x60]
1006bd46c:     	str	q0, [sp, #0x80]
1006bd470:     	ldr	x8, [x22, #0x70]
1006bd474:     	str	x8, [sp, #0x90]
1006bd478:     	stp	xzr, xzr, [x22, #0x68]
1006bd47c:     	str	xzr, [x22, #0x60]
1006bd480:     	ldr	x9, [sp, #0x48]
1006bd484:     	ldr	x8, [x9]
1006bd488:     	subs	x8, x8, #0x1
1006bd48c:     	str	x8, [x9]
1006bd490:     	b.ne	0x1006bd4ec <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xfc4>
1006bd494:     	ldr	x0, [sp, #0x48]
1006bd498:     	b	0x1006bd584 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x105c>
1006bd49c:     	ldr	q0, [x22, #0x60]
1006bd4a0:     	str	q0, [sp, #0x80]
1006bd4a4:     	ldr	x8, [x22, #0x70]
1006bd4a8:     	str	x8, [sp, #0x90]
1006bd4ac:     	stp	xzr, xzr, [x22, #0x68]
1006bd4b0:     	str	xzr, [x22, #0x60]
1006bd4b4:     	ldr	x9, [sp, #0x48]
1006bd4b8:     	ldr	x8, [x9]
1006bd4bc:     	subs	x8, x8, #0x1
1006bd4c0:     	str	x8, [x9]
1006bd4c4:     	b.ne	0x1006bd4d8 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xfb0>
1006bd4c8:     	ldr	x0, [sp, #0x48]
1006bd4cc:     	ldr	x8, [x0, #0x8]
1006bd4d0:     	ldr	x8, [x8, #0x30]
1006bd4d4:     	blr	x8
1006bd4d8:     	ldr	x9, [sp, #0x50]
1006bd4dc:     	ldr	x8, [x9]
1006bd4e0:     	subs	x8, x8, #0x1
1006bd4e4:     	str	x8, [x9]
1006bd4e8:     	b.eq	0x1006bd580 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1058>
1006bd4ec:     	mov	w1, #0x10               ; =16
1006bd4f0:     	b	0x1006bd694 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x116c>
1006bd4f4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bd4f8:     	ldr	x2, [x8, #0x428]
1006bd4fc:     	b	0x1006bd564 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x103c>
1006bd500:     	mov	x0, x22
1006bd504:     	bl	0x1006bdac0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006bd508:     	tbz	w0, #0x0, 0x1006bd598 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1070>
1006bd50c:     	cbz	x28, 0x1006bd530 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1008>
1006bd510:     	ldr	x8, [x28]
1006bd514:     	subs	x8, x8, #0x1
1006bd518:     	str	x8, [x28]
1006bd51c:     	b.ne	0x1006bd530 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1008>
1006bd520:     	ldr	x8, [x28, #0x8]
1006bd524:     	ldr	x8, [x8, #0x30]
1006bd528:     	mov	x0, x28
1006bd52c:     	blr	x8
1006bd530:     	ldr	x9, [sp, #0x38]
1006bd534:     	ldr	x8, [x9]
1006bd538:     	subs	x8, x8, #0x1
1006bd53c:     	str	x8, [x9]
1006bd540:     	b.ne	0x1006bd554 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x102c>
1006bd544:     	ldr	x0, [sp, #0x38]
1006bd548:     	ldr	x8, [x0, #0x8]
1006bd54c:     	ldr	x8, [x8, #0x30]
1006bd550:     	blr	x8
1006bd554:     	mov	x23, x24
1006bd558:     	b	0x1006bc6f4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1cc>
1006bd55c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bd560:     	ldr	x2, [x8, #0x430]
1006bd564:     	add	x1, sp, #0x80
1006bd568:     	mov	x0, x22
1006bd56c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006bd570:     	mov	x25, #0x0               ; =0
1006bd574:     	mov	x26, #0x0               ; =0
1006bd578:     	mov	x24, #0x0               ; =0
1006bd57c:     	b	0x1006bce38 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x910>
1006bd580:     	ldr	x0, [sp, #0x50]
1006bd584:     	ldr	x8, [x0, #0x8]
1006bd588:     	ldr	x8, [x8, #0x30]
1006bd58c:     	blr	x8
1006bd590:     	mov	w1, #0x10               ; =16
1006bd594:     	b	0x1006bd694 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x116c>
1006bd598:     	ldr	q0, [x22, #0x60]
1006bd59c:     	str	q0, [sp, #0x80]
1006bd5a0:     	ldr	x8, [x22, #0x70]
1006bd5a4:     	stp	xzr, xzr, [x22, #0x68]
1006bd5a8:     	str	xzr, [x22, #0x60]
1006bd5ac:     	stur	x8, [x29, #-0x70]
1006bd5b0:     	ldr	q0, [sp, #0x80]
1006bd5b4:     	stur	q0, [x29, #-0x80]
1006bd5b8:     	stp	xzr, xzr, [sp, #0x88]
1006bd5bc:     	str	xzr, [sp, #0x80]
1006bd5c0:     	cbz	x28, 0x1006bd710 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x11e8>
1006bd5c4:     	mov	x26, x28
1006bd5c8:     	mov	w1, #0xf                ; =15
1006bd5cc:     	b	0x1006bd6ac <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1184>
1006bd5d0:     	ldr	q0, [x22, #0x60]
1006bd5d4:     	str	q0, [sp, #0x80]
1006bd5d8:     	ldr	x8, [x22, #0x70]
1006bd5dc:     	str	x8, [sp, #0x90]
1006bd5e0:     	stp	xzr, xzr, [x22, #0x68]
1006bd5e4:     	str	xzr, [x22, #0x60]
1006bd5e8:     	mov	w1, #0x14               ; =20
1006bd5ec:     	b	0x1006bd690 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1168>
1006bd5f0:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bd5f4:     	ldr	x2, [x8, #0x428]
1006bd5f8:     	add	x1, sp, #0x80
1006bd5fc:     	mov	x0, x22
1006bd600:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006bd604:     	mov	x25, #0x0               ; =0
1006bd608:     	mov	x26, #0x0               ; =0
1006bd60c:     	b	0x1006bce38 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x910>
1006bd610:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bd614:     	ldr	x2, [x8, #0x430]
1006bd618:     	add	x1, sp, #0x80
1006bd61c:     	mov	x0, x22
1006bd620:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006bd624:     	mov	x25, #0x0               ; =0
1006bd628:     	mov	x26, #0x0               ; =0
1006bd62c:     	mov	x24, #0x0               ; =0
1006bd630:     	mov	w1, #0xe                ; =14
1006bd634:     	b	0x1006bc6ac <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x184>
1006bd638:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bd63c:     	ldr	x2, [x8, #0x470]
1006bd640:     	add	x1, sp, #0x80
1006bd644:     	mov	x0, x22
1006bd648:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006bd64c:     	b	0x1006bcf74 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xa4c>
1006bd650:     	ldr	q0, [x22, #0x60]
1006bd654:     	str	q0, [sp, #0x80]
1006bd658:     	ldr	x8, [x22, #0x70]
1006bd65c:     	str	x8, [sp, #0x90]
1006bd660:     	stp	xzr, xzr, [x22, #0x68]
1006bd664:     	str	xzr, [x22, #0x60]
1006bd668:     	mov	w1, #0x12               ; =18
1006bd66c:     	mov	x25, x28
1006bd670:     	b	0x1006bd694 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x116c>
1006bd674:     	ldr	q0, [x22, #0x60]
1006bd678:     	str	q0, [sp, #0x80]
1006bd67c:     	ldr	x8, [x22, #0x70]
1006bd680:     	str	x8, [sp, #0x90]
1006bd684:     	stp	xzr, xzr, [x22, #0x68]
1006bd688:     	str	xzr, [x22, #0x60]
1006bd68c:     	mov	w1, #0x12               ; =18
1006bd690:     	ldr	x25, [sp, #0x58]
1006bd694:     	ldr	q0, [sp, #0x80]
1006bd698:     	stur	q0, [x29, #-0x80]
1006bd69c:     	ldr	x8, [sp, #0x90]
1006bd6a0:     	stur	x8, [x29, #-0x70]
1006bd6a4:     	stp	xzr, xzr, [sp, #0x88]
1006bd6a8:     	str	xzr, [sp, #0x80]
1006bd6ac:     	ldr	x8, [x26]
1006bd6b0:     	subs	x8, x8, #0x1
1006bd6b4:     	str	x8, [x26]
1006bd6b8:     	b.ne	0x1006bd6d4 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x11ac>
1006bd6bc:     	ldr	x8, [x26, #0x8]
1006bd6c0:     	ldr	x8, [x8, #0x30]
1006bd6c4:     	mov	x0, x26
1006bd6c8:     	mov	x28, x1
1006bd6cc:     	blr	x8
1006bd6d0:     	mov	x1, x28
1006bd6d4:     	ldr	x0, [sp, #0x38]
1006bd6d8:     	ldr	x8, [x0]
1006bd6dc:     	subs	x8, x8, #0x1
1006bd6e0:     	str	x8, [x0]
1006bd6e4:     	b.ne	0x1006bd6fc <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x11d4>
1006bd6e8:     	ldr	x8, [x0, #0x8]
1006bd6ec:     	ldr	x8, [x8, #0x30]
1006bd6f0:     	mov	x28, x1
1006bd6f4:     	blr	x8
1006bd6f8:     	mov	x1, x28
1006bd6fc:     	ldur	q0, [x29, #-0x80]
1006bd700:     	str	q0, [sp, #0x80]
1006bd704:     	ldur	x8, [x29, #-0x70]
1006bd708:     	str	x8, [sp, #0x90]
1006bd70c:     	b	0x1006bc6ac <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x184>
1006bd710:     	mov	x26, #0x0               ; =0
1006bd714:     	mov	w1, #0xf                ; =15
1006bd718:     	ldr	x0, [sp, #0x38]
1006bd71c:     	ldr	x8, [x0]
1006bd720:     	subs	x8, x8, #0x1
1006bd724:     	str	x8, [x0]
1006bd728:     	b.ne	0x1006bd6fc <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x11d4>
1006bd72c:     	b	0x1006bd6e8 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x11c0>
1006bd730:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1006bd734:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bd738:     	ldr	x2, [x8, #0x440]
1006bd73c:     	add	x1, sp, #0x80
1006bd740:     	mov	x0, x22
1006bd744:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006bd748:     	mov	w1, #0x10               ; =16
1006bd74c:     	b	0x1006bd694 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x116c>
1006bd750:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bd754:     	ldr	x2, [x8, #0x428]
1006bd758:     	add	x1, sp, #0x80
1006bd75c:     	mov	x0, x22
1006bd760:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006bd764:     	ldr	x8, [x28]
1006bd768:     	subs	x8, x8, #0x1
1006bd76c:     	str	x8, [x28]
1006bd770:     	b.ne	0x1006bd4ec <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xfc4>
1006bd774:     	b	0x1006bd800 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x12d8>
1006bd778:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bd77c:     	ldr	x2, [x8, #0x428]
1006bd780:     	add	x1, sp, #0x80
1006bd784:     	mov	x0, x22
1006bd788:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006bd78c:     	ldr	x9, [sp, #0x48]
1006bd790:     	ldr	x8, [x9]
1006bd794:     	subs	x8, x8, #0x1
1006bd798:     	str	x8, [x9]
1006bd79c:     	b.ne	0x1006bd7f0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x12c8>
1006bd7a0:     	ldr	x0, [sp, #0x48]
1006bd7a4:     	ldr	x8, [x0, #0x8]
1006bd7a8:     	ldr	x8, [x8, #0x30]
1006bd7ac:     	blr	x8
1006bd7b0:     	b	0x1006bd7f0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x12c8>
1006bd7b4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bd7b8:     	ldr	x2, [x8, #0x428]
1006bd7bc:     	add	x1, sp, #0x80
1006bd7c0:     	mov	x0, x22
1006bd7c4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006bd7c8:     	ldr	x9, [sp, #0x48]
1006bd7cc:     	ldr	x8, [x9]
1006bd7d0:     	subs	x8, x8, #0x1
1006bd7d4:     	str	x8, [x9]
1006bd7d8:     	b.eq	0x1006bd830 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1308>
1006bd7dc:     	ldr	x9, [sp, #0x50]
1006bd7e0:     	ldr	x8, [x9]
1006bd7e4:     	subs	x8, x8, #0x1
1006bd7e8:     	str	x8, [x9]
1006bd7ec:     	b.eq	0x1006bd854 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x132c>
1006bd7f0:     	ldr	x8, [x28]
1006bd7f4:     	subs	x8, x8, #0x1
1006bd7f8:     	str	x8, [x28]
1006bd7fc:     	b.ne	0x1006bd4ec <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xfc4>
1006bd800:     	ldr	x8, [x28, #0x8]
1006bd804:     	ldr	x8, [x8, #0x30]
1006bd808:     	mov	x0, x28
1006bd80c:     	b	0x1006bd58c <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x1064>
1006bd810:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bd814:     	ldr	x2, [x8, #0x428]
1006bd818:     	add	x1, sp, #0x80
1006bd81c:     	mov	x0, x22
1006bd820:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006bd824:     	mov	w1, #0x11               ; =17
1006bd828:     	mov	x25, x28
1006bd82c:     	b	0x1006bd694 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x116c>
1006bd830:     	ldr	x0, [sp, #0x48]
1006bd834:     	ldr	x8, [x0, #0x8]
1006bd838:     	ldr	x8, [x8, #0x30]
1006bd83c:     	blr	x8
1006bd840:     	ldr	x9, [sp, #0x50]
1006bd844:     	ldr	x8, [x9]
1006bd848:     	subs	x8, x8, #0x1
1006bd84c:     	str	x8, [x9]
1006bd850:     	b.ne	0x1006bd7f0 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x12c8>
1006bd854:     	ldr	x0, [sp, #0x50]
1006bd858:     	ldr	x8, [x0, #0x8]
1006bd85c:     	ldr	x8, [x8, #0x30]
1006bd860:     	blr	x8
1006bd864:     	ldr	x8, [x28]
1006bd868:     	subs	x8, x8, #0x1
1006bd86c:     	str	x8, [x28]
1006bd870:     	b.ne	0x1006bd4ec <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0xfc4>
1006bd874:     	b	0x1006bd800 <_impl_backend$services$canvas_collaboration$field_merge$$$function__1_merge_fields+0x12d8>

