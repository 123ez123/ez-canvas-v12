; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.custom_provider_image_catalog
; NOT original source code.

000000010096a418 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__>:
10096a418:     	sub	sp, sp, #0x80
10096a41c:     	stp	x26, x25, [sp, #0x30]
10096a420:     	stp	x24, x23, [sp, #0x40]
10096a424:     	stp	x22, x21, [sp, #0x50]
10096a428:     	stp	x20, x19, [sp, #0x60]
10096a42c:     	stp	x29, x30, [sp, #0x70]
10096a430:     	add	x29, sp, #0x70
10096a434:     	mov	x21, x1
10096a438:     	mov	x20, x0
10096a43c:     	ldr	x19, [x2]
10096a440:     	stp	xzr, xzr, [sp, #0x10]
10096a444:     	str	xzr, [sp, #0x20]
10096a448:     	adrp	x25, 0x10260b000 <__MergedGlobals.147+0xe18>
10096a44c:     	ldr	x22, [x25, #0xd28]
10096a450:     	cbz	x22, 0x10096a490 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x78>
10096a454:     	ldr	x8, [x22]
10096a458:     	cmp	x8, #0x2
10096a45c:     	b.lt	0x10096a46c <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x54>
10096a460:     	sub	x8, x8, #0x1
10096a464:     	str	x8, [x22]
10096a468:     	b	0x10096a490 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x78>
10096a46c:     	ldr	x9, [x22, #0x10]
10096a470:     	cbz	x9, 0x10096a4b8 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0xa0>
10096a474:     	subs	x8, x8, #0x1
10096a478:     	str	x8, [x22]
10096a47c:     	b.ne	0x10096a490 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x78>
10096a480:     	ldr	x8, [x22, #0x8]
10096a484:     	ldr	x8, [x8, #0x30]
10096a488:     	mov	x0, x22
10096a48c:     	blr	x8
10096a490:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
10096a494:     	add	x23, x23, #0xce8
10096a498:     	ldr	x1, [x23]
10096a49c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10096a4a0:     	ldr	x2, [x8, #0xba0]
10096a4a4:     	mov	x0, x20
10096a4a8:     	mov	w3, #0x10               ; =16
10096a4ac:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10096a4b0:     	mov	x22, x0
10096a4b4:     	str	x0, [x23, #0x40]
10096a4b8:     	ldr	x9, [x20, #0x38]
10096a4bc:     	add	x10, x22, #0x58
10096a4c0:     	ldr	x8, [x9, #0x8]
10096a4c4:     	str	x8, [x22, #0x88]
10096a4c8:     	str	x10, [x9, #0x8]
10096a4cc:     	cbz	x8, 0x10096a518 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x100>
10096a4d0:     	ldrb	w9, [x8, #0x45]
10096a4d4:     	cmp	w9, #0x1
10096a4d8:     	b.eq	0x10096a4f8 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0xe0>
10096a4dc:     	ldr	x9, [x8, #0x38]
10096a4e0:     	ldr	x10, [x8, #0x20]
10096a4e4:     	ldrsw	x11, [x10, #0xa8]
10096a4e8:     	add	x10, x10, x11, lsl #1
10096a4ec:     	add	x10, x10, #0xb8
10096a4f0:     	cmp	x9, x10
10096a4f4:     	b.lo	0x10096a518 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x100>
10096a4f8:     	ldr	x9, [x22, #0x80]
10096a4fc:     	cbz	x9, 0x10096a518 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x100>
10096a500:     	ldr	x8, [x8, #0x28]
10096a504:     	str	x8, [x9, #0x10]
10096a508:     	cbz	x8, 0x10096a518 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x100>
10096a50c:     	ldr	x9, [x8]
10096a510:     	add	x9, x9, #0x1
10096a514:     	str	x9, [x8]
10096a518:     	str	wzr, [x22, #0x40]
10096a51c:     	ldr	x8, [x22]
10096a520:     	add	x8, x8, #0x1
10096a524:     	str	x8, [x22]
10096a528:     	ldr	x8, [x21, #0xd8]
10096a52c:     	ldr	x2, [x8, #0x10]
10096a530:     	cbz	x2, 0x10096a584 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x16c>
10096a534:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10096a538:     	ldr	x1, [x8, #0xba8]
10096a53c:     	mov	x0, x20
10096a540:     	mov	x3, x19
10096a544:     	bl	0x10240d5c0 <_BUILTIN_SUPER0>
10096a548:     	cbz	x0, 0x10096a824 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x40c>
10096a54c:     	mov	x24, x0
10096a550:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096a554:     	add	x8, x8, #0xf78
10096a558:     	ldr	x2, [x8, #0xd0]
10096a55c:     	mov	x0, x20
10096a560:     	mov	x1, x24
10096a564:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096a568:     	mov	x23, x0
10096a56c:     	ldr	x8, [x24]
10096a570:     	subs	x8, x8, #0x1
10096a574:     	str	x8, [x24]
10096a578:     	b.eq	0x10096a65c <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x244>
10096a57c:     	cbnz	x23, 0x10096a670 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x258>
10096a580:     	b	0x10096a824 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x40c>
10096a584:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096a588:     	add	x8, x8, #0xf78
10096a58c:     	ldr	x2, [x8, #0x60]
10096a590:     	add	x1, sp, #0x10
10096a594:     	mov	x0, x20
10096a598:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
10096a59c:     	ldr	x8, [sp, #0x10]
10096a5a0:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096a5a4:     	ldr	x26, [x26, #0x388]
10096a5a8:     	cmp	x8, x26
10096a5ac:     	b.eq	0x10096a5cc <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x1b4>
10096a5b0:     	cbz	x8, 0x10096a5cc <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x1b4>
10096a5b4:     	add	x8, sp, #0x10
10096a5b8:     	add	x1, sp, #0x10
10096a5bc:     	orr	x2, x8, #0x8
10096a5c0:     	add	x3, x8, #0x10
10096a5c4:     	mov	x0, x20
10096a5c8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10096a5cc:     	ldr	x23, [sp, #0x18]
10096a5d0:     	ldr	x24, [x20, #0x140]
10096a5d4:     	mov	w1, #0xb                ; =11
10096a5d8:     	cmp	x24, x23
10096a5dc:     	b.eq	0x10096a840 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x428>
10096a5e0:     	cbz	x24, 0x10096a840 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x428>
10096a5e4:     	cmp	x24, x26
10096a5e8:     	b.eq	0x10096a840 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x428>
10096a5ec:     	mov	x0, x24
10096a5f0:     	mov	x8, x0
10096a5f4:     	ldr	x0, [x0, #0x30]
10096a5f8:     	cbz	x0, 0x10096a624 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x20c>
10096a5fc:     	cmp	x0, x23
10096a600:     	b.ne	0x10096a5f0 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x1d8>
10096a604:     	str	xzr, [x8, #0x30]
10096a608:     	ldr	x8, [x0]
10096a60c:     	subs	x8, x8, #0x1
10096a610:     	str	x8, [x0]
10096a614:     	b.ne	0x10096a624 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x20c>
10096a618:     	ldr	x8, [x0, #0x8]
10096a61c:     	ldr	x8, [x8, #0x30]
10096a620:     	blr	x8
10096a624:     	ldr	x8, [x24]
10096a628:     	add	x8, x8, #0x1
10096a62c:     	str	x8, [x24]
10096a630:     	ldr	x0, [x23, #0x30]
10096a634:     	str	x24, [x23, #0x30]
10096a638:     	cbz	x0, 0x10096a83c <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x424>
10096a63c:     	ldr	x8, [x0]
10096a640:     	subs	x8, x8, #0x1
10096a644:     	str	x8, [x0]
10096a648:     	b.ne	0x10096a83c <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x424>
10096a64c:     	ldr	x8, [x0, #0x8]
10096a650:     	ldr	x8, [x8, #0x30]
10096a654:     	blr	x8
10096a658:     	b	0x10096a83c <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x424>
10096a65c:     	ldr	x8, [x24, #0x8]
10096a660:     	ldr	x8, [x8, #0x30]
10096a664:     	mov	x0, x24
10096a668:     	blr	x8
10096a66c:     	cbz	x23, 0x10096a824 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x40c>
10096a670:     	mov	w8, #0xb                ; =11
10096a674:     	str	w8, [x22, #0x28]
10096a678:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096a67c:     	add	x8, x8, #0xdb0
10096a680:     	ldp	x9, x3, [x8]
10096a684:     	add	x2, x9, #0x18
10096a688:     	mov	x0, x20
10096a68c:     	mov	x1, x23
10096a690:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
10096a694:     	ldr	x8, [x23]
10096a698:     	subs	x8, x8, #0x1
10096a69c:     	str	x8, [x23]
10096a6a0:     	b.eq	0x10096a808 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x3f0>
10096a6a4:     	cbz	x0, 0x10096a824 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x40c>
10096a6a8:     	ldr	x8, [x0]
10096a6ac:     	subs	x8, x8, #0x1
10096a6b0:     	str	x8, [x0]
10096a6b4:     	b.ne	0x10096a6c4 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x2ac>
10096a6b8:     	ldr	x8, [x0, #0x8]
10096a6bc:     	ldr	x8, [x8, #0x30]
10096a6c0:     	blr	x8
10096a6c4:     	mov	x0, x20
10096a6c8:     	mov	x1, #0x0                ; =0
10096a6cc:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10096a6d0:     	mov	x24, x0
10096a6d4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096a6d8:     	ldr	x2, [x8, #0xdc0]
10096a6dc:     	mov	x0, x20
10096a6e0:     	mov	x1, x19
10096a6e4:     	mov	x3, x24
10096a6e8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10096a6ec:     	mov	x23, x0
10096a6f0:     	ldr	x8, [x24]
10096a6f4:     	subs	x8, x8, #0x1
10096a6f8:     	str	x8, [x24]
10096a6fc:     	b.eq	0x10096aa44 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x62c>
10096a700:     	tbz	w23, #0x0, 0x10096aa58 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x640>
10096a704:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096a708:     	ldr	x2, [x8, #0xdc8]
10096a70c:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096a710:     	ldr	x3, [x3, #0x388]
10096a714:     	mov	x0, x20
10096a718:     	mov	x1, x19
10096a71c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10096a720:     	tbz	w0, #0x0, 0x10096aa78 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x660>
10096a724:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096a728:     	ldr	x2, [x8, #0xdd0]
10096a72c:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096a730:     	ldr	x3, [x3, #0x388]
10096a734:     	mov	x0, x20
10096a738:     	mov	x1, x19
10096a73c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10096a740:     	tbz	w0, #0x0, 0x10096aa98 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x680>
10096a744:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096a748:     	ldr	x2, [x8, #0xdd8]
10096a74c:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096a750:     	ldr	x3, [x3, #0x388]
10096a754:     	mov	x0, x20
10096a758:     	mov	x1, x19
10096a75c:     	mov	x23, x3
10096a760:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10096a764:     	tbz	w0, #0x0, 0x10096aab8 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x6a0>
10096a768:     	ldr	x8, [x20, #0x38]
10096a76c:     	ldr	x9, [x8, #0x8]
10096a770:     	ldp	x20, x9, [x9, #0x28]
10096a774:     	str	x9, [x8, #0x8]
10096a778:     	mov	w8, #-0x1               ; =-1
10096a77c:     	str	w8, [x20, #0x40]
10096a780:     	ldr	x0, [x20, #0x10]
10096a784:     	cbz	x0, 0x10096a7a8 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x390>
10096a788:     	str	xzr, [x20, #0x10]
10096a78c:     	ldr	x8, [x0]
10096a790:     	subs	x8, x8, #0x1
10096a794:     	str	x8, [x0]
10096a798:     	b.ne	0x10096a7a8 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x390>
10096a79c:     	ldr	x8, [x0, #0x8]
10096a7a0:     	ldr	x8, [x8, #0x30]
10096a7a4:     	blr	x8
10096a7a8:     	ldr	x8, [x20]
10096a7ac:     	subs	x8, x8, #0x1
10096a7b0:     	str	x8, [x20]
10096a7b4:     	b.ne	0x10096a7c8 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x3b0>
10096a7b8:     	ldr	x8, [x20, #0x8]
10096a7bc:     	ldr	x8, [x8, #0x30]
10096a7c0:     	mov	x0, x20
10096a7c4:     	blr	x8
10096a7c8:     	str	xzr, [x20, #0x88]
10096a7cc:     	mov	x0, x23
10096a7d0:     	ldr	x8, [x23]
10096a7d4:     	add	x8, x8, #0x1
10096a7d8:     	str	x8, [x23]
10096a7dc:     	ldr	x8, [x19]
10096a7e0:     	subs	x8, x8, #0x1
10096a7e4:     	str	x8, [x19]
10096a7e8:     	b.ne	0x10096a9d4 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x5bc>
10096a7ec:     	ldr	x8, [x19, #0x8]
10096a7f0:     	ldr	x8, [x8, #0x30]
10096a7f4:     	mov	x0, x19
10096a7f8:     	blr	x8
10096a7fc:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096a800:     	ldr	x0, [x0, #0x388]
10096a804:     	b	0x10096a9d4 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x5bc>
10096a808:     	ldr	x8, [x23, #0x8]
10096a80c:     	ldr	x8, [x8, #0x30]
10096a810:     	mov	x24, x0
10096a814:     	mov	x0, x23
10096a818:     	blr	x8
10096a81c:     	mov	x0, x24
10096a820:     	cbnz	x24, 0x10096a6a8 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x290>
10096a824:     	ldr	q0, [x20, #0x60]
10096a828:     	str	q0, [sp, #0x10]
10096a82c:     	ldr	x8, [x20, #0x70]
10096a830:     	str	x8, [sp, #0x20]
10096a834:     	stp	xzr, xzr, [x20, #0x68]
10096a838:     	str	xzr, [x20, #0x60]
10096a83c:     	mov	w1, #0xb                ; =11
10096a840:     	ldr	x23, [sp, #0x20]
10096a844:     	cbz	x23, 0x10096a878 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x460>
10096a848:     	ldr	x8, [x23, #0x18]
10096a84c:     	cmp	x8, x22
10096a850:     	b.eq	0x10096a8b4 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x49c>
10096a854:     	mov	x0, x22
10096a858:     	bl	0x102443930 <_MAKE_TRACEBACK>
10096a85c:     	str	x23, [x0, #0x10]
10096a860:     	ldr	x8, [x23]
10096a864:     	add	x8, x8, #0x1
10096a868:     	str	x8, [x23]
10096a86c:     	ldr	x8, [sp, #0x20]
10096a870:     	cbnz	x8, 0x10096a888 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x470>
10096a874:     	b	0x10096a8b0 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x498>
10096a878:     	mov	x0, x22
10096a87c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10096a880:     	ldr	x8, [sp, #0x20]
10096a884:     	cbz	x8, 0x10096a8b0 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x498>
10096a888:     	ldr	x9, [x8]
10096a88c:     	subs	x9, x9, #0x1
10096a890:     	str	x9, [x8]
10096a894:     	b.ne	0x10096a8b0 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x498>
10096a898:     	ldr	x9, [x8, #0x8]
10096a89c:     	ldr	x9, [x9, #0x30]
10096a8a0:     	mov	x23, x0
10096a8a4:     	mov	x0, x8
10096a8a8:     	blr	x9
10096a8ac:     	mov	x0, x23
10096a8b0:     	str	x0, [sp, #0x20]
10096a8b4:     	ldr	x8, [x21, #0xd8]
10096a8b8:     	stp	x19, x8, [sp]
10096a8bc:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10096a8c0:     	add	x1, x1, #0xc28
10096a8c4:     	mov	x0, x22
10096a8c8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10096a8cc:     	ldr	x0, [x25, #0xd28]
10096a8d0:     	cmp	x22, x0
10096a8d4:     	b.ne	0x10096a8f8 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x4e0>
10096a8d8:     	ldr	x8, [x0]
10096a8dc:     	subs	x8, x8, #0x1
10096a8e0:     	str	x8, [x0]
10096a8e4:     	b.ne	0x10096a8f4 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x4dc>
10096a8e8:     	ldr	x8, [x0, #0x8]
10096a8ec:     	ldr	x8, [x8, #0x30]
10096a8f0:     	blr	x8
10096a8f4:     	str	xzr, [x25, #0xd28]
10096a8f8:     	ldr	x8, [x20, #0x38]
10096a8fc:     	ldr	x9, [x8, #0x8]
10096a900:     	ldp	x21, x9, [x9, #0x28]
10096a904:     	str	x9, [x8, #0x8]
10096a908:     	mov	w8, #-0x1               ; =-1
10096a90c:     	str	w8, [x21, #0x40]
10096a910:     	ldr	x0, [x21, #0x10]
10096a914:     	cbz	x0, 0x10096a92c <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x514>
10096a918:     	str	xzr, [x21, #0x10]
10096a91c:     	ldr	x8, [x0]
10096a920:     	subs	x8, x8, #0x1
10096a924:     	str	x8, [x0]
10096a928:     	b.eq	0x10096a9f0 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x5d8>
10096a92c:     	ldr	x8, [x21]
10096a930:     	subs	x8, x8, #0x1
10096a934:     	str	x8, [x21]
10096a938:     	b.eq	0x10096aa0c <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x5f4>
10096a93c:     	str	xzr, [x21, #0x88]
10096a940:     	ldr	x8, [x19]
10096a944:     	subs	x8, x8, #0x1
10096a948:     	str	x8, [x19]
10096a94c:     	b.eq	0x10096aa30 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x618>
10096a950:     	ldr	x8, [sp, #0x20]
10096a954:     	ldp	x0, x21, [x20, #0x60]
10096a958:     	ldr	x19, [x20, #0x70]
10096a95c:     	ldr	q0, [sp, #0x10]
10096a960:     	str	q0, [x20, #0x60]
10096a964:     	str	x8, [x20, #0x70]
10096a968:     	cbz	x0, 0x10096a988 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x570>
10096a96c:     	ldr	x8, [x0]
10096a970:     	subs	x8, x8, #0x1
10096a974:     	str	x8, [x0]
10096a978:     	b.ne	0x10096a988 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x570>
10096a97c:     	ldr	x8, [x0, #0x8]
10096a980:     	ldr	x8, [x8, #0x30]
10096a984:     	blr	x8
10096a988:     	cbz	x21, 0x10096a9ac <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x594>
10096a98c:     	ldr	x8, [x21]
10096a990:     	subs	x8, x8, #0x1
10096a994:     	str	x8, [x21]
10096a998:     	b.ne	0x10096a9ac <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x594>
10096a99c:     	ldr	x8, [x21, #0x8]
10096a9a0:     	ldr	x8, [x8, #0x30]
10096a9a4:     	mov	x0, x21
10096a9a8:     	blr	x8
10096a9ac:     	cbz	x19, 0x10096a9d0 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x5b8>
10096a9b0:     	ldr	x8, [x19]
10096a9b4:     	subs	x8, x8, #0x1
10096a9b8:     	str	x8, [x19]
10096a9bc:     	b.ne	0x10096a9d0 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x5b8>
10096a9c0:     	ldr	x8, [x19, #0x8]
10096a9c4:     	ldr	x8, [x8, #0x30]
10096a9c8:     	mov	x0, x19
10096a9cc:     	blr	x8
10096a9d0:     	mov	x0, #0x0                ; =0
10096a9d4:     	ldp	x29, x30, [sp, #0x70]
10096a9d8:     	ldp	x20, x19, [sp, #0x60]
10096a9dc:     	ldp	x22, x21, [sp, #0x50]
10096a9e0:     	ldp	x24, x23, [sp, #0x40]
10096a9e4:     	ldp	x26, x25, [sp, #0x30]
10096a9e8:     	add	sp, sp, #0x80
10096a9ec:     	ret
10096a9f0:     	ldr	x8, [x0, #0x8]
10096a9f4:     	ldr	x8, [x8, #0x30]
10096a9f8:     	blr	x8
10096a9fc:     	ldr	x8, [x21]
10096aa00:     	subs	x8, x8, #0x1
10096aa04:     	str	x8, [x21]
10096aa08:     	b.ne	0x10096a93c <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x524>
10096aa0c:     	ldr	x8, [x21, #0x8]
10096aa10:     	ldr	x8, [x8, #0x30]
10096aa14:     	mov	x0, x21
10096aa18:     	blr	x8
10096aa1c:     	str	xzr, [x21, #0x88]
10096aa20:     	ldr	x8, [x19]
10096aa24:     	subs	x8, x8, #0x1
10096aa28:     	str	x8, [x19]
10096aa2c:     	b.ne	0x10096a950 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x538>
10096aa30:     	ldr	x8, [x19, #0x8]
10096aa34:     	ldr	x8, [x8, #0x30]
10096aa38:     	mov	x0, x19
10096aa3c:     	blr	x8
10096aa40:     	b	0x10096a950 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x538>
10096aa44:     	ldr	x8, [x24, #0x8]
10096aa48:     	ldr	x8, [x8, #0x30]
10096aa4c:     	mov	x0, x24
10096aa50:     	blr	x8
10096aa54:     	tbnz	w23, #0x0, 0x10096a704 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x2ec>
10096aa58:     	ldr	q0, [x20, #0x60]
10096aa5c:     	str	q0, [sp, #0x10]
10096aa60:     	ldr	x8, [x20, #0x70]
10096aa64:     	str	x8, [sp, #0x20]
10096aa68:     	stp	xzr, xzr, [x20, #0x68]
10096aa6c:     	str	xzr, [x20, #0x60]
10096aa70:     	mov	w1, #0xc                ; =12
10096aa74:     	b	0x10096a840 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x428>
10096aa78:     	ldr	q0, [x20, #0x60]
10096aa7c:     	str	q0, [sp, #0x10]
10096aa80:     	ldr	x8, [x20, #0x70]
10096aa84:     	str	x8, [sp, #0x20]
10096aa88:     	stp	xzr, xzr, [x20, #0x68]
10096aa8c:     	str	xzr, [x20, #0x60]
10096aa90:     	mov	w1, #0xd                ; =13
10096aa94:     	b	0x10096a840 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x428>
10096aa98:     	ldr	q0, [x20, #0x60]
10096aa9c:     	str	q0, [sp, #0x10]
10096aaa0:     	ldr	x8, [x20, #0x70]
10096aaa4:     	str	x8, [sp, #0x20]
10096aaa8:     	stp	xzr, xzr, [x20, #0x68]
10096aaac:     	str	xzr, [x20, #0x60]
10096aab0:     	mov	w1, #0xe                ; =14
10096aab4:     	b	0x10096a840 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x428>
10096aab8:     	ldr	q0, [x20, #0x60]
10096aabc:     	str	q0, [sp, #0x10]
10096aac0:     	ldr	x8, [x20, #0x70]
10096aac4:     	str	x8, [sp, #0x20]
10096aac8:     	stp	xzr, xzr, [x20, #0x68]
10096aacc:     	str	xzr, [x20, #0x60]
10096aad0:     	mov	w1, #0xf                ; =15
10096aad4:     	b	0x10096a840 <_impl_backend$services$custom_provider_image_catalog$$$function__1___init__+0x428>

000000010096aba8 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag>:
10096aba8:     	sub	sp, sp, #0x80
10096abac:     	stp	x26, x25, [sp, #0x30]
10096abb0:     	stp	x24, x23, [sp, #0x40]
10096abb4:     	stp	x22, x21, [sp, #0x50]
10096abb8:     	stp	x20, x19, [sp, #0x60]
10096abbc:     	stp	x29, x30, [sp, #0x70]
10096abc0:     	add	x29, sp, #0x70
10096abc4:     	mov	x22, x0
10096abc8:     	ldp	x21, x20, [x2]
10096abcc:     	ldr	x19, [x2, #0x10]
10096abd0:     	adrp	x26, 0x10260b000 <__MergedGlobals.147+0xe18>
10096abd4:     	ldr	x23, [x26, #0xd30]
10096abd8:     	cbz	x23, 0x10096ac18 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x70>
10096abdc:     	ldr	x8, [x23]
10096abe0:     	cmp	x8, #0x2
10096abe4:     	b.lt	0x10096abf4 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x4c>
10096abe8:     	sub	x8, x8, #0x1
10096abec:     	str	x8, [x23]
10096abf0:     	b	0x10096ac18 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x70>
10096abf4:     	ldr	x9, [x23, #0x10]
10096abf8:     	cbz	x9, 0x10096ac40 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x98>
10096abfc:     	subs	x8, x8, #0x1
10096ac00:     	str	x8, [x23]
10096ac04:     	b.ne	0x10096ac18 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x70>
10096ac08:     	ldr	x8, [x23, #0x8]
10096ac0c:     	ldr	x8, [x8, #0x30]
10096ac10:     	mov	x0, x23
10096ac14:     	blr	x8
10096ac18:     	adrp	x24, 0x10260b000 <__MergedGlobals.147+0xe18>
10096ac1c:     	add	x24, x24, #0xd10
10096ac20:     	ldr	x1, [x24]
10096ac24:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10096ac28:     	ldr	x2, [x8, #0xba0]
10096ac2c:     	mov	x0, x22
10096ac30:     	mov	w3, #0x18               ; =24
10096ac34:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10096ac38:     	mov	x23, x0
10096ac3c:     	str	x0, [x24, #0x20]
10096ac40:     	ldr	x9, [x22, #0x38]
10096ac44:     	add	x10, x23, #0x58
10096ac48:     	ldr	x8, [x9, #0x8]
10096ac4c:     	str	x8, [x23, #0x88]
10096ac50:     	str	x10, [x9, #0x8]
10096ac54:     	cbz	x8, 0x10096aca0 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0xf8>
10096ac58:     	ldrb	w9, [x8, #0x45]
10096ac5c:     	cmp	w9, #0x1
10096ac60:     	b.eq	0x10096ac80 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0xd8>
10096ac64:     	ldr	x9, [x8, #0x38]
10096ac68:     	ldr	x10, [x8, #0x20]
10096ac6c:     	ldrsw	x11, [x10, #0xa8]
10096ac70:     	add	x10, x10, x11, lsl #1
10096ac74:     	add	x10, x10, #0xb8
10096ac78:     	cmp	x9, x10
10096ac7c:     	b.lo	0x10096aca0 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0xf8>
10096ac80:     	ldr	x9, [x23, #0x80]
10096ac84:     	cbz	x9, 0x10096aca0 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0xf8>
10096ac88:     	ldr	x8, [x8, #0x28]
10096ac8c:     	str	x8, [x9, #0x10]
10096ac90:     	cbz	x8, 0x10096aca0 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0xf8>
10096ac94:     	ldr	x9, [x8]
10096ac98:     	add	x9, x9, #0x1
10096ac9c:     	str	x9, [x8]
10096aca0:     	str	wzr, [x23, #0x40]
10096aca4:     	ldr	x8, [x23]
10096aca8:     	add	x8, x8, #0x1
10096acac:     	str	x8, [x23]
10096acb0:     	adrp	x24, 0x10260b000 <__MergedGlobals.147+0xe18>
10096acb4:     	ldr	x1, [x24, #0xdc8]
10096acb8:     	mov	x0, x20
10096acbc:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10096acc0:     	cmn	w0, #0x1
10096acc4:     	b.eq	0x10096ad10 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x168>
10096acc8:     	cmp	w0, #0x1
10096accc:     	b.ne	0x10096ad30 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x188>
10096acd0:     	mov	x0, x22
10096acd4:     	mov	x1, #0x0                ; =0
10096acd8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10096acdc:     	mov	x25, x0
10096ace0:     	ldr	x2, [x24, #0xdc8]
10096ace4:     	mov	x0, x22
10096ace8:     	mov	x1, x21
10096acec:     	mov	x3, x25
10096acf0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10096acf4:     	mov	x24, x0
10096acf8:     	ldr	x8, [x25]
10096acfc:     	subs	x8, x8, #0x1
10096ad00:     	str	x8, [x25]
10096ad04:     	b.eq	0x10096ae14 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x26c>
10096ad08:     	tbz	w24, #0x0, 0x10096ae28 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x280>
10096ad0c:     	b	0x10096af88 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x3e0>
10096ad10:     	mov	w1, #0x12               ; =18
10096ad14:     	ldr	q0, [x22, #0x60]
10096ad18:     	str	q0, [sp, #0x20]
10096ad1c:     	ldr	x25, [x22, #0x70]
10096ad20:     	stp	xzr, xzr, [x22, #0x68]
10096ad24:     	str	xzr, [x22, #0x60]
10096ad28:     	cbnz	x25, 0x10096aee0 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x338>
10096ad2c:     	b	0x10096b08c <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x4e4>
10096ad30:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096ad34:     	ldr	x1, [x8, #0xde0]
10096ad38:     	mov	x0, x20
10096ad3c:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10096ad40:     	cmn	w0, #0x1
10096ad44:     	b.eq	0x10096adf4 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x24c>
10096ad48:     	cmp	w0, #0x1
10096ad4c:     	b.ne	0x10096ae68 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x2c0>
10096ad50:     	ldr	x2, [x24, #0xdc8]
10096ad54:     	mov	x0, x22
10096ad58:     	mov	x1, x21
10096ad5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096ad60:     	cbz	x0, 0x10096adf4 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x24c>
10096ad64:     	ldr	x8, [x0]
10096ad68:     	subs	x8, x8, #0x1
10096ad6c:     	str	x8, [x0]
10096ad70:     	b.eq	0x10096ae48 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x2a0>
10096ad74:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ad78:     	ldr	x8, [x8, #0x388]
10096ad7c:     	cmp	x0, x8
10096ad80:     	b.eq	0x10096ae68 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x2c0>
10096ad84:     	mov	x0, x22
10096ad88:     	mov	x1, #0x0                ; =0
10096ad8c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10096ad90:     	mov	x25, x0
10096ad94:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096ad98:     	ldr	x2, [x8, #0xdd0]
10096ad9c:     	mov	x0, x22
10096ada0:     	mov	x1, x21
10096ada4:     	mov	x3, x25
10096ada8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10096adac:     	mov	x24, x0
10096adb0:     	ldr	x8, [x25]
10096adb4:     	subs	x8, x8, #0x1
10096adb8:     	str	x8, [x25]
10096adbc:     	b.ne	0x10096add0 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x228>
10096adc0:     	ldr	x8, [x25, #0x8]
10096adc4:     	ldr	x8, [x8, #0x30]
10096adc8:     	mov	x0, x25
10096adcc:     	blr	x8
10096add0:     	tbnz	w24, #0x0, 0x10096af88 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x3e0>
10096add4:     	mov	w1, #0x15               ; =21
10096add8:     	ldr	q0, [x22, #0x60]
10096addc:     	str	q0, [sp, #0x20]
10096ade0:     	ldr	x25, [x22, #0x70]
10096ade4:     	stp	xzr, xzr, [x22, #0x68]
10096ade8:     	str	xzr, [x22, #0x60]
10096adec:     	cbnz	x25, 0x10096aee0 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x338>
10096adf0:     	b	0x10096b08c <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x4e4>
10096adf4:     	mov	w1, #0x14               ; =20
10096adf8:     	ldr	q0, [x22, #0x60]
10096adfc:     	str	q0, [sp, #0x20]
10096ae00:     	ldr	x25, [x22, #0x70]
10096ae04:     	stp	xzr, xzr, [x22, #0x68]
10096ae08:     	str	xzr, [x22, #0x60]
10096ae0c:     	cbnz	x25, 0x10096aee0 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x338>
10096ae10:     	b	0x10096b08c <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x4e4>
10096ae14:     	ldr	x8, [x25, #0x8]
10096ae18:     	ldr	x8, [x8, #0x30]
10096ae1c:     	mov	x0, x25
10096ae20:     	blr	x8
10096ae24:     	tbnz	w24, #0x0, 0x10096af88 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x3e0>
10096ae28:     	mov	w1, #0x13               ; =19
10096ae2c:     	ldr	q0, [x22, #0x60]
10096ae30:     	str	q0, [sp, #0x20]
10096ae34:     	ldr	x25, [x22, #0x70]
10096ae38:     	stp	xzr, xzr, [x22, #0x68]
10096ae3c:     	str	xzr, [x22, #0x60]
10096ae40:     	cbnz	x25, 0x10096aee0 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x338>
10096ae44:     	b	0x10096b08c <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x4e4>
10096ae48:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ae4c:     	ldr	x25, [x25, #0x388]
10096ae50:     	ldr	x8, [x0, #0x8]
10096ae54:     	ldr	x8, [x8, #0x30]
10096ae58:     	mov	x24, x0
10096ae5c:     	blr	x8
10096ae60:     	cmp	x24, x25
10096ae64:     	b.ne	0x10096ad84 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x1dc>
10096ae68:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096ae6c:     	ldr	x0, [x8, #0xde8]
10096ae70:     	mov	x1, x20
10096ae74:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10096ae78:     	cmn	w0, #0x1
10096ae7c:     	b.eq	0x10096aec4 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x31c>
10096ae80:     	cmp	w0, #0x1
10096ae84:     	b.ne	0x10096af88 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x3e0>
10096ae88:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096ae8c:     	ldr	x2, [x8, #0xdd0]
10096ae90:     	mov	x0, x22
10096ae94:     	mov	x1, x21
10096ae98:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096ae9c:     	cbz	x0, 0x10096aec4 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x31c>
10096aea0:     	ldr	x8, [x0]
10096aea4:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096aea8:     	ldr	x25, [x25, #0x388]
10096aeac:     	subs	x8, x8, #0x1
10096aeb0:     	str	x8, [x0]
10096aeb4:     	b.eq	0x10096af20 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x378>
10096aeb8:     	cmp	x0, x25
10096aebc:     	b.ne	0x10096af38 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x390>
10096aec0:     	b	0x10096af88 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x3e0>
10096aec4:     	mov	w1, #0x16               ; =22
10096aec8:     	ldr	q0, [x22, #0x60]
10096aecc:     	str	q0, [sp, #0x20]
10096aed0:     	ldr	x25, [x22, #0x70]
10096aed4:     	stp	xzr, xzr, [x22, #0x68]
10096aed8:     	str	xzr, [x22, #0x60]
10096aedc:     	cbz	x25, 0x10096b08c <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x4e4>
10096aee0:     	ldr	x8, [x25, #0x18]
10096aee4:     	cmp	x8, x23
10096aee8:     	b.eq	0x10096af18 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x370>
10096aeec:     	mov	x0, x23
10096aef0:     	bl	0x102443930 <_MAKE_TRACEBACK>
10096aef4:     	mov	x24, x0
10096aef8:     	str	x25, [x0, #0x10]
10096aefc:     	ldr	x8, [x25]
10096af00:     	cbnz	x8, 0x10096b098 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x4f0>
10096af04:     	ldr	x8, [x25, #0x8]
10096af08:     	ldr	x8, [x8, #0x30]
10096af0c:     	mov	x0, x25
10096af10:     	blr	x8
10096af14:     	b	0x10096b098 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x4f0>
10096af18:     	mov	x24, x25
10096af1c:     	b	0x10096b098 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x4f0>
10096af20:     	ldr	x8, [x0, #0x8]
10096af24:     	ldr	x8, [x8, #0x30]
10096af28:     	mov	x24, x0
10096af2c:     	blr	x8
10096af30:     	cmp	x24, x25
10096af34:     	b.eq	0x10096af88 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x3e0>
10096af38:     	mov	x0, x22
10096af3c:     	mov	x1, #0x0                ; =0
10096af40:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10096af44:     	mov	x25, x0
10096af48:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096af4c:     	ldr	x2, [x8, #0xdd8]
10096af50:     	mov	x0, x22
10096af54:     	mov	x1, x21
10096af58:     	mov	x3, x25
10096af5c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10096af60:     	mov	x24, x0
10096af64:     	ldr	x8, [x25]
10096af68:     	subs	x8, x8, #0x1
10096af6c:     	str	x8, [x25]
10096af70:     	b.ne	0x10096af84 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x3dc>
10096af74:     	ldr	x8, [x25, #0x8]
10096af78:     	ldr	x8, [x8, #0x30]
10096af7c:     	mov	x0, x25
10096af80:     	blr	x8
10096af84:     	cbz	w24, 0x10096b070 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x4c8>
10096af88:     	ldr	x8, [x22, #0x38]
10096af8c:     	ldr	x9, [x8, #0x8]
10096af90:     	ldp	x22, x9, [x9, #0x28]
10096af94:     	str	x9, [x8, #0x8]
10096af98:     	mov	w8, #-0x1               ; =-1
10096af9c:     	str	w8, [x22, #0x40]
10096afa0:     	ldr	x0, [x22, #0x10]
10096afa4:     	cbz	x0, 0x10096afc8 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x420>
10096afa8:     	str	xzr, [x22, #0x10]
10096afac:     	ldr	x8, [x0]
10096afb0:     	subs	x8, x8, #0x1
10096afb4:     	str	x8, [x0]
10096afb8:     	b.ne	0x10096afc8 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x420>
10096afbc:     	ldr	x8, [x0, #0x8]
10096afc0:     	ldr	x8, [x8, #0x30]
10096afc4:     	blr	x8
10096afc8:     	ldr	x8, [x22]
10096afcc:     	subs	x8, x8, #0x1
10096afd0:     	str	x8, [x22]
10096afd4:     	b.ne	0x10096afe8 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x440>
10096afd8:     	ldr	x8, [x22, #0x8]
10096afdc:     	ldr	x8, [x8, #0x30]
10096afe0:     	mov	x0, x22
10096afe4:     	blr	x8
10096afe8:     	str	xzr, [x22, #0x88]
10096afec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096aff0:     	ldr	x8, [x8, #0x388]
10096aff4:     	ldr	x9, [x8]
10096aff8:     	add	x9, x9, #0x1
10096affc:     	str	x9, [x8]
10096b000:     	ldr	x8, [x21]
10096b004:     	subs	x8, x8, #0x1
10096b008:     	str	x8, [x21]
10096b00c:     	b.eq	0x10096b03c <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x494>
10096b010:     	ldr	x8, [x20]
10096b014:     	subs	x8, x8, #0x1
10096b018:     	str	x8, [x20]
10096b01c:     	b.eq	0x10096b05c <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x4b4>
10096b020:     	ldr	x8, [x19]
10096b024:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096b028:     	ldr	x0, [x0, #0x388]
10096b02c:     	subs	x8, x8, #0x1
10096b030:     	str	x8, [x19]
10096b034:     	b.ne	0x10096b288 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x6e0>
10096b038:     	b	0x10096b270 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x6c8>
10096b03c:     	ldr	x8, [x21, #0x8]
10096b040:     	ldr	x8, [x8, #0x30]
10096b044:     	mov	x0, x21
10096b048:     	blr	x8
10096b04c:     	ldr	x8, [x20]
10096b050:     	subs	x8, x8, #0x1
10096b054:     	str	x8, [x20]
10096b058:     	b.ne	0x10096b020 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x478>
10096b05c:     	ldr	x8, [x20, #0x8]
10096b060:     	ldr	x8, [x8, #0x30]
10096b064:     	mov	x0, x20
10096b068:     	blr	x8
10096b06c:     	b	0x10096b020 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x478>
10096b070:     	mov	w1, #0x17               ; =23
10096b074:     	ldr	q0, [x22, #0x60]
10096b078:     	str	q0, [sp, #0x20]
10096b07c:     	ldr	x25, [x22, #0x70]
10096b080:     	stp	xzr, xzr, [x22, #0x68]
10096b084:     	str	xzr, [x22, #0x60]
10096b088:     	cbnz	x25, 0x10096aee0 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x338>
10096b08c:     	mov	x0, x23
10096b090:     	bl	0x102443930 <_MAKE_TRACEBACK>
10096b094:     	mov	x24, x0
10096b098:     	stp	x20, x19, [sp, #0x8]
10096b09c:     	str	x21, [sp]
10096b0a0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10096b0a4:     	add	x1, x1, #0x97d
10096b0a8:     	mov	x0, x23
10096b0ac:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10096b0b0:     	ldr	x0, [x26, #0xd30]
10096b0b4:     	cmp	x23, x0
10096b0b8:     	b.ne	0x10096b0dc <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x534>
10096b0bc:     	ldr	x8, [x0]
10096b0c0:     	subs	x8, x8, #0x1
10096b0c4:     	str	x8, [x0]
10096b0c8:     	b.ne	0x10096b0d8 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x530>
10096b0cc:     	ldr	x8, [x0, #0x8]
10096b0d0:     	ldr	x8, [x8, #0x30]
10096b0d4:     	blr	x8
10096b0d8:     	str	xzr, [x26, #0xd30]
10096b0dc:     	ldr	x8, [x22, #0x38]
10096b0e0:     	ldr	x9, [x8, #0x8]
10096b0e4:     	ldp	x23, x9, [x9, #0x28]
10096b0e8:     	str	x9, [x8, #0x8]
10096b0ec:     	mov	w8, #-0x1               ; =-1
10096b0f0:     	str	w8, [x23, #0x40]
10096b0f4:     	ldr	x0, [x23, #0x10]
10096b0f8:     	cbz	x0, 0x10096b110 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x568>
10096b0fc:     	str	xzr, [x23, #0x10]
10096b100:     	ldr	x8, [x0]
10096b104:     	subs	x8, x8, #0x1
10096b108:     	str	x8, [x0]
10096b10c:     	b.eq	0x10096b170 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x5c8>
10096b110:     	ldr	x8, [x23]
10096b114:     	subs	x8, x8, #0x1
10096b118:     	str	x8, [x23]
10096b11c:     	b.eq	0x10096b18c <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x5e4>
10096b120:     	str	xzr, [x23, #0x88]
10096b124:     	ldr	x8, [x21]
10096b128:     	subs	x8, x8, #0x1
10096b12c:     	str	x8, [x21]
10096b130:     	b.eq	0x10096b1b0 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x608>
10096b134:     	ldr	x8, [x20]
10096b138:     	subs	x8, x8, #0x1
10096b13c:     	str	x8, [x20]
10096b140:     	b.eq	0x10096b1d0 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x628>
10096b144:     	ldr	x8, [x19]
10096b148:     	subs	x8, x8, #0x1
10096b14c:     	str	x8, [x19]
10096b150:     	b.eq	0x10096b1f0 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x648>
10096b154:     	ldp	x0, x20, [x22, #0x60]
10096b158:     	ldr	x19, [x22, #0x70]
10096b15c:     	ldr	q0, [sp, #0x20]
10096b160:     	str	q0, [x22, #0x60]
10096b164:     	str	x24, [x22, #0x70]
10096b168:     	cbnz	x0, 0x10096b218 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x670>
10096b16c:     	b	0x10096b234 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x68c>
10096b170:     	ldr	x8, [x0, #0x8]
10096b174:     	ldr	x8, [x8, #0x30]
10096b178:     	blr	x8
10096b17c:     	ldr	x8, [x23]
10096b180:     	subs	x8, x8, #0x1
10096b184:     	str	x8, [x23]
10096b188:     	b.ne	0x10096b120 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x578>
10096b18c:     	ldr	x8, [x23, #0x8]
10096b190:     	ldr	x8, [x8, #0x30]
10096b194:     	mov	x0, x23
10096b198:     	blr	x8
10096b19c:     	str	xzr, [x23, #0x88]
10096b1a0:     	ldr	x8, [x21]
10096b1a4:     	subs	x8, x8, #0x1
10096b1a8:     	str	x8, [x21]
10096b1ac:     	b.ne	0x10096b134 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x58c>
10096b1b0:     	ldr	x8, [x21, #0x8]
10096b1b4:     	ldr	x8, [x8, #0x30]
10096b1b8:     	mov	x0, x21
10096b1bc:     	blr	x8
10096b1c0:     	ldr	x8, [x20]
10096b1c4:     	subs	x8, x8, #0x1
10096b1c8:     	str	x8, [x20]
10096b1cc:     	b.ne	0x10096b144 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x59c>
10096b1d0:     	ldr	x8, [x20, #0x8]
10096b1d4:     	ldr	x8, [x8, #0x30]
10096b1d8:     	mov	x0, x20
10096b1dc:     	blr	x8
10096b1e0:     	ldr	x8, [x19]
10096b1e4:     	subs	x8, x8, #0x1
10096b1e8:     	str	x8, [x19]
10096b1ec:     	b.ne	0x10096b154 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x5ac>
10096b1f0:     	ldr	x8, [x19, #0x8]
10096b1f4:     	ldr	x8, [x8, #0x30]
10096b1f8:     	mov	x0, x19
10096b1fc:     	blr	x8
10096b200:     	ldp	x0, x20, [x22, #0x60]
10096b204:     	ldr	x19, [x22, #0x70]
10096b208:     	ldr	q0, [sp, #0x20]
10096b20c:     	str	q0, [x22, #0x60]
10096b210:     	str	x24, [x22, #0x70]
10096b214:     	cbz	x0, 0x10096b234 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x68c>
10096b218:     	ldr	x8, [x0]
10096b21c:     	subs	x8, x8, #0x1
10096b220:     	str	x8, [x0]
10096b224:     	b.ne	0x10096b234 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x68c>
10096b228:     	ldr	x8, [x0, #0x8]
10096b22c:     	ldr	x8, [x8, #0x30]
10096b230:     	blr	x8
10096b234:     	cbz	x20, 0x10096b258 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x6b0>
10096b238:     	ldr	x8, [x20]
10096b23c:     	subs	x8, x8, #0x1
10096b240:     	str	x8, [x20]
10096b244:     	b.ne	0x10096b258 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x6b0>
10096b248:     	ldr	x8, [x20, #0x8]
10096b24c:     	ldr	x8, [x8, #0x30]
10096b250:     	mov	x0, x20
10096b254:     	blr	x8
10096b258:     	mov	x0, #0x0                ; =0
10096b25c:     	cbz	x19, 0x10096b288 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x6e0>
10096b260:     	ldr	x8, [x19]
10096b264:     	subs	x8, x8, #0x1
10096b268:     	str	x8, [x19]
10096b26c:     	b.ne	0x10096b288 <_impl_backend$services$custom_provider_image_catalog$$$function__2_handle_starttag+0x6e0>
10096b270:     	ldr	x8, [x19, #0x8]
10096b274:     	ldr	x8, [x8, #0x30]
10096b278:     	mov	x20, x0
10096b27c:     	mov	x0, x19
10096b280:     	blr	x8
10096b284:     	mov	x0, x20
10096b288:     	ldp	x29, x30, [sp, #0x70]
10096b28c:     	ldp	x20, x19, [sp, #0x60]
10096b290:     	ldp	x22, x21, [sp, #0x50]
10096b294:     	ldp	x24, x23, [sp, #0x40]
10096b298:     	ldp	x26, x25, [sp, #0x30]
10096b29c:     	add	sp, sp, #0x80
10096b2a0:     	ret

000000010096b2a4 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data>:
10096b2a4:     	sub	sp, sp, #0x70
10096b2a8:     	stp	x26, x25, [sp, #0x20]
10096b2ac:     	stp	x24, x23, [sp, #0x30]
10096b2b0:     	stp	x22, x21, [sp, #0x40]
10096b2b4:     	stp	x20, x19, [sp, #0x50]
10096b2b8:     	stp	x29, x30, [sp, #0x60]
10096b2bc:     	add	x29, sp, #0x60
10096b2c0:     	mov	x21, x0
10096b2c4:     	ldp	x20, x19, [x2]
10096b2c8:     	adrp	x25, 0x10260b000 <__MergedGlobals.147+0xe18>
10096b2cc:     	ldr	x22, [x25, #0xd38]
10096b2d0:     	cbz	x22, 0x10096b310 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x6c>
10096b2d4:     	ldr	x8, [x22]
10096b2d8:     	cmp	x8, #0x2
10096b2dc:     	b.lt	0x10096b2ec <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x48>
10096b2e0:     	sub	x8, x8, #0x1
10096b2e4:     	str	x8, [x22]
10096b2e8:     	b	0x10096b310 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x6c>
10096b2ec:     	ldr	x9, [x22, #0x10]
10096b2f0:     	cbz	x9, 0x10096b338 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x94>
10096b2f4:     	subs	x8, x8, #0x1
10096b2f8:     	str	x8, [x22]
10096b2fc:     	b.ne	0x10096b310 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x6c>
10096b300:     	ldr	x8, [x22, #0x8]
10096b304:     	ldr	x8, [x8, #0x30]
10096b308:     	mov	x0, x22
10096b30c:     	blr	x8
10096b310:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
10096b314:     	add	x23, x23, #0xd00
10096b318:     	ldr	x1, [x23]
10096b31c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10096b320:     	ldr	x2, [x8, #0xba0]
10096b324:     	mov	x0, x21
10096b328:     	mov	w3, #0x10               ; =16
10096b32c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10096b330:     	mov	x22, x0
10096b334:     	str	x0, [x23, #0x38]
10096b338:     	ldr	x9, [x21, #0x38]
10096b33c:     	add	x10, x22, #0x58
10096b340:     	ldr	x8, [x9, #0x8]
10096b344:     	str	x8, [x22, #0x88]
10096b348:     	str	x10, [x9, #0x8]
10096b34c:     	cbz	x8, 0x10096b398 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0xf4>
10096b350:     	ldrb	w9, [x8, #0x45]
10096b354:     	cmp	w9, #0x1
10096b358:     	b.eq	0x10096b378 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0xd4>
10096b35c:     	ldr	x9, [x8, #0x38]
10096b360:     	ldr	x10, [x8, #0x20]
10096b364:     	ldrsw	x11, [x10, #0xa8]
10096b368:     	add	x10, x10, x11, lsl #1
10096b36c:     	add	x10, x10, #0xb8
10096b370:     	cmp	x9, x10
10096b374:     	b.lo	0x10096b398 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0xf4>
10096b378:     	ldr	x9, [x22, #0x80]
10096b37c:     	cbz	x9, 0x10096b398 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0xf4>
10096b380:     	ldr	x8, [x8, #0x28]
10096b384:     	str	x8, [x9, #0x10]
10096b388:     	cbz	x8, 0x10096b398 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0xf4>
10096b38c:     	ldr	x9, [x8]
10096b390:     	add	x9, x9, #0x1
10096b394:     	str	x9, [x8]
10096b398:     	str	wzr, [x22, #0x40]
10096b39c:     	ldr	x8, [x22]
10096b3a0:     	add	x8, x8, #0x1
10096b3a4:     	str	x8, [x22]
10096b3a8:     	adrp	x24, 0x10260b000 <__MergedGlobals.147+0xe18>
10096b3ac:     	ldr	x2, [x24, #0xdd8]
10096b3b0:     	mov	x0, x21
10096b3b4:     	mov	x1, x20
10096b3b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096b3bc:     	cbz	x0, 0x10096b3e4 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x140>
10096b3c0:     	ldr	x8, [x0]
10096b3c4:     	subs	x8, x8, #0x1
10096b3c8:     	str	x8, [x0]
10096b3cc:     	b.eq	0x10096b404 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x160>
10096b3d0:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096b3d4:     	ldr	x26, [x26, #0x388]
10096b3d8:     	cmp	x0, x26
10096b3dc:     	b.ne	0x10096b424 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x180>
10096b3e0:     	b	0x10096b520 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x27c>
10096b3e4:     	mov	w1, #0x1a               ; =26
10096b3e8:     	ldr	q0, [x21, #0x60]
10096b3ec:     	str	q0, [sp, #0x10]
10096b3f0:     	ldr	x24, [x21, #0x70]
10096b3f4:     	stp	xzr, xzr, [x21, #0x68]
10096b3f8:     	str	xzr, [x21, #0x60]
10096b3fc:     	cbnz	x24, 0x10096b484 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x1e0>
10096b400:     	b	0x10096b618 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x374>
10096b404:     	ldr	x8, [x0, #0x8]
10096b408:     	ldr	x8, [x8, #0x30]
10096b40c:     	mov	x23, x0
10096b410:     	blr	x8
10096b414:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096b418:     	ldr	x26, [x26, #0x388]
10096b41c:     	cmp	x23, x26
10096b420:     	b.eq	0x10096b520 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x27c>
10096b424:     	ldr	x2, [x24, #0xdd8]
10096b428:     	mov	x0, x21
10096b42c:     	mov	x1, x20
10096b430:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096b434:     	cbz	x0, 0x10096b5fc <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x358>
10096b438:     	mov	x24, x0
10096b43c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096b440:     	ldr	x2, [x8, #0xdf0]
10096b444:     	mov	x0, x21
10096b448:     	mov	x1, x24
10096b44c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096b450:     	mov	x23, x0
10096b454:     	ldr	x8, [x24]
10096b458:     	subs	x8, x8, #0x1
10096b45c:     	str	x8, [x24]
10096b460:     	b.eq	0x10096b4c4 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x220>
10096b464:     	mov	w1, #0x1b               ; =27
10096b468:     	cbnz	x23, 0x10096b4dc <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x238>
10096b46c:     	ldr	q0, [x21, #0x60]
10096b470:     	str	q0, [sp, #0x10]
10096b474:     	ldr	x24, [x21, #0x70]
10096b478:     	stp	xzr, xzr, [x21, #0x68]
10096b47c:     	str	xzr, [x21, #0x60]
10096b480:     	cbz	x24, 0x10096b618 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x374>
10096b484:     	ldr	x8, [x24, #0x18]
10096b488:     	cmp	x8, x22
10096b48c:     	b.eq	0x10096b4bc <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x218>
10096b490:     	mov	x0, x22
10096b494:     	bl	0x102443930 <_MAKE_TRACEBACK>
10096b498:     	mov	x23, x0
10096b49c:     	str	x24, [x0, #0x10]
10096b4a0:     	ldr	x8, [x24]
10096b4a4:     	cbnz	x8, 0x10096b624 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x380>
10096b4a8:     	ldr	x8, [x24, #0x8]
10096b4ac:     	ldr	x8, [x8, #0x30]
10096b4b0:     	mov	x0, x24
10096b4b4:     	blr	x8
10096b4b8:     	b	0x10096b624 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x380>
10096b4bc:     	mov	x23, x24
10096b4c0:     	b	0x10096b624 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x380>
10096b4c4:     	ldr	x8, [x24, #0x8]
10096b4c8:     	ldr	x8, [x8, #0x30]
10096b4cc:     	mov	x0, x24
10096b4d0:     	blr	x8
10096b4d4:     	mov	w1, #0x1b               ; =27
10096b4d8:     	cbz	x23, 0x10096b46c <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x1c8>
10096b4dc:     	str	w1, [x22, #0x28]
10096b4e0:     	mov	x0, x21
10096b4e4:     	mov	x1, x23
10096b4e8:     	mov	x2, x19
10096b4ec:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10096b4f0:     	ldr	x8, [x23]
10096b4f4:     	subs	x8, x8, #0x1
10096b4f8:     	str	x8, [x23]
10096b4fc:     	b.eq	0x10096b5e0 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x33c>
10096b500:     	cbz	x0, 0x10096b5fc <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x358>
10096b504:     	ldr	x8, [x0]
10096b508:     	subs	x8, x8, #0x1
10096b50c:     	str	x8, [x0]
10096b510:     	b.ne	0x10096b520 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x27c>
10096b514:     	ldr	x8, [x0, #0x8]
10096b518:     	ldr	x8, [x8, #0x30]
10096b51c:     	blr	x8
10096b520:     	ldr	x8, [x21, #0x38]
10096b524:     	ldr	x9, [x8, #0x8]
10096b528:     	ldp	x21, x9, [x9, #0x28]
10096b52c:     	str	x9, [x8, #0x8]
10096b530:     	mov	w8, #-0x1               ; =-1
10096b534:     	str	w8, [x21, #0x40]
10096b538:     	ldr	x0, [x21, #0x10]
10096b53c:     	cbz	x0, 0x10096b554 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x2b0>
10096b540:     	str	xzr, [x21, #0x10]
10096b544:     	ldr	x8, [x0]
10096b548:     	subs	x8, x8, #0x1
10096b54c:     	str	x8, [x0]
10096b550:     	b.eq	0x10096b5c0 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x31c>
10096b554:     	ldr	x8, [x21]
10096b558:     	subs	x8, x8, #0x1
10096b55c:     	str	x8, [x21]
10096b560:     	b.ne	0x10096b574 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x2d0>
10096b564:     	ldr	x8, [x21, #0x8]
10096b568:     	ldr	x8, [x8, #0x30]
10096b56c:     	mov	x0, x21
10096b570:     	blr	x8
10096b574:     	str	xzr, [x21, #0x88]
10096b578:     	ldr	x8, [x26]
10096b57c:     	add	x8, x8, #0x1
10096b580:     	str	x8, [x26]
10096b584:     	ldr	x8, [x20]
10096b588:     	subs	x8, x8, #0x1
10096b58c:     	str	x8, [x20]
10096b590:     	b.ne	0x10096b5a4 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x300>
10096b594:     	ldr	x8, [x20, #0x8]
10096b598:     	ldr	x8, [x8, #0x30]
10096b59c:     	mov	x0, x20
10096b5a0:     	blr	x8
10096b5a4:     	ldr	x8, [x19]
10096b5a8:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096b5ac:     	ldr	x0, [x0, #0x388]
10096b5b0:     	subs	x8, x8, #0x1
10096b5b4:     	str	x8, [x19]
10096b5b8:     	b.ne	0x10096b7e0 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x53c>
10096b5bc:     	b	0x10096b7c8 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x524>
10096b5c0:     	ldr	x8, [x0, #0x8]
10096b5c4:     	ldr	x8, [x8, #0x30]
10096b5c8:     	blr	x8
10096b5cc:     	ldr	x8, [x21]
10096b5d0:     	subs	x8, x8, #0x1
10096b5d4:     	str	x8, [x21]
10096b5d8:     	b.ne	0x10096b574 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x2d0>
10096b5dc:     	b	0x10096b564 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x2c0>
10096b5e0:     	ldr	x8, [x23, #0x8]
10096b5e4:     	ldr	x8, [x8, #0x30]
10096b5e8:     	mov	x24, x0
10096b5ec:     	mov	x0, x23
10096b5f0:     	blr	x8
10096b5f4:     	mov	x0, x24
10096b5f8:     	cbnz	x24, 0x10096b504 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x260>
10096b5fc:     	mov	w1, #0x1b               ; =27
10096b600:     	ldr	q0, [x21, #0x60]
10096b604:     	str	q0, [sp, #0x10]
10096b608:     	ldr	x24, [x21, #0x70]
10096b60c:     	stp	xzr, xzr, [x21, #0x68]
10096b610:     	str	xzr, [x21, #0x60]
10096b614:     	cbnz	x24, 0x10096b484 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x1e0>
10096b618:     	mov	x0, x22
10096b61c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10096b620:     	mov	x23, x0
10096b624:     	stp	x20, x19, [sp]
10096b628:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10096b62c:     	add	x1, x1, #0x9e6
10096b630:     	mov	x0, x22
10096b634:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10096b638:     	ldr	x0, [x25, #0xd38]
10096b63c:     	cmp	x22, x0
10096b640:     	b.ne	0x10096b664 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x3c0>
10096b644:     	ldr	x8, [x0]
10096b648:     	subs	x8, x8, #0x1
10096b64c:     	str	x8, [x0]
10096b650:     	b.ne	0x10096b660 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x3bc>
10096b654:     	ldr	x8, [x0, #0x8]
10096b658:     	ldr	x8, [x8, #0x30]
10096b65c:     	blr	x8
10096b660:     	str	xzr, [x25, #0xd38]
10096b664:     	ldr	x8, [x21, #0x38]
10096b668:     	ldr	x9, [x8, #0x8]
10096b66c:     	ldp	x22, x9, [x9, #0x28]
10096b670:     	str	x9, [x8, #0x8]
10096b674:     	mov	w8, #-0x1               ; =-1
10096b678:     	str	w8, [x22, #0x40]
10096b67c:     	ldr	x0, [x22, #0x10]
10096b680:     	cbz	x0, 0x10096b698 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x3f4>
10096b684:     	str	xzr, [x22, #0x10]
10096b688:     	ldr	x8, [x0]
10096b68c:     	subs	x8, x8, #0x1
10096b690:     	str	x8, [x0]
10096b694:     	b.eq	0x10096b6e8 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x444>
10096b698:     	ldr	x8, [x22]
10096b69c:     	subs	x8, x8, #0x1
10096b6a0:     	str	x8, [x22]
10096b6a4:     	b.eq	0x10096b704 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x460>
10096b6a8:     	str	xzr, [x22, #0x88]
10096b6ac:     	ldr	x8, [x20]
10096b6b0:     	subs	x8, x8, #0x1
10096b6b4:     	str	x8, [x20]
10096b6b8:     	b.eq	0x10096b728 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x484>
10096b6bc:     	ldr	x8, [x19]
10096b6c0:     	subs	x8, x8, #0x1
10096b6c4:     	str	x8, [x19]
10096b6c8:     	b.eq	0x10096b748 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x4a4>
10096b6cc:     	ldp	x0, x20, [x21, #0x60]
10096b6d0:     	ldr	x19, [x21, #0x70]
10096b6d4:     	ldr	q0, [sp, #0x10]
10096b6d8:     	str	q0, [x21, #0x60]
10096b6dc:     	str	x23, [x21, #0x70]
10096b6e0:     	cbnz	x0, 0x10096b770 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x4cc>
10096b6e4:     	b	0x10096b78c <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x4e8>
10096b6e8:     	ldr	x8, [x0, #0x8]
10096b6ec:     	ldr	x8, [x8, #0x30]
10096b6f0:     	blr	x8
10096b6f4:     	ldr	x8, [x22]
10096b6f8:     	subs	x8, x8, #0x1
10096b6fc:     	str	x8, [x22]
10096b700:     	b.ne	0x10096b6a8 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x404>
10096b704:     	ldr	x8, [x22, #0x8]
10096b708:     	ldr	x8, [x8, #0x30]
10096b70c:     	mov	x0, x22
10096b710:     	blr	x8
10096b714:     	str	xzr, [x22, #0x88]
10096b718:     	ldr	x8, [x20]
10096b71c:     	subs	x8, x8, #0x1
10096b720:     	str	x8, [x20]
10096b724:     	b.ne	0x10096b6bc <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x418>
10096b728:     	ldr	x8, [x20, #0x8]
10096b72c:     	ldr	x8, [x8, #0x30]
10096b730:     	mov	x0, x20
10096b734:     	blr	x8
10096b738:     	ldr	x8, [x19]
10096b73c:     	subs	x8, x8, #0x1
10096b740:     	str	x8, [x19]
10096b744:     	b.ne	0x10096b6cc <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x428>
10096b748:     	ldr	x8, [x19, #0x8]
10096b74c:     	ldr	x8, [x8, #0x30]
10096b750:     	mov	x0, x19
10096b754:     	blr	x8
10096b758:     	ldp	x0, x20, [x21, #0x60]
10096b75c:     	ldr	x19, [x21, #0x70]
10096b760:     	ldr	q0, [sp, #0x10]
10096b764:     	str	q0, [x21, #0x60]
10096b768:     	str	x23, [x21, #0x70]
10096b76c:     	cbz	x0, 0x10096b78c <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x4e8>
10096b770:     	ldr	x8, [x0]
10096b774:     	subs	x8, x8, #0x1
10096b778:     	str	x8, [x0]
10096b77c:     	b.ne	0x10096b78c <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x4e8>
10096b780:     	ldr	x8, [x0, #0x8]
10096b784:     	ldr	x8, [x8, #0x30]
10096b788:     	blr	x8
10096b78c:     	cbz	x20, 0x10096b7b0 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x50c>
10096b790:     	ldr	x8, [x20]
10096b794:     	subs	x8, x8, #0x1
10096b798:     	str	x8, [x20]
10096b79c:     	b.ne	0x10096b7b0 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x50c>
10096b7a0:     	ldr	x8, [x20, #0x8]
10096b7a4:     	ldr	x8, [x8, #0x30]
10096b7a8:     	mov	x0, x20
10096b7ac:     	blr	x8
10096b7b0:     	mov	x0, #0x0                ; =0
10096b7b4:     	cbz	x19, 0x10096b7e0 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x53c>
10096b7b8:     	ldr	x8, [x19]
10096b7bc:     	subs	x8, x8, #0x1
10096b7c0:     	str	x8, [x19]
10096b7c4:     	b.ne	0x10096b7e0 <_impl_backend$services$custom_provider_image_catalog$$$function__3_handle_data+0x53c>
10096b7c8:     	ldr	x8, [x19, #0x8]
10096b7cc:     	ldr	x8, [x8, #0x30]
10096b7d0:     	mov	x20, x0
10096b7d4:     	mov	x0, x19
10096b7d8:     	blr	x8
10096b7dc:     	mov	x0, x20
10096b7e0:     	ldp	x29, x30, [sp, #0x60]
10096b7e4:     	ldp	x20, x19, [sp, #0x50]
10096b7e8:     	ldp	x22, x21, [sp, #0x40]
10096b7ec:     	ldp	x24, x23, [sp, #0x30]
10096b7f0:     	ldp	x26, x25, [sp, #0x20]
10096b7f4:     	add	sp, sp, #0x70
10096b7f8:     	ret

000000010096b7fc <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag>:
10096b7fc:     	sub	sp, sp, #0x80
10096b800:     	stp	x28, x27, [sp, #0x20]
10096b804:     	stp	x26, x25, [sp, #0x30]
10096b808:     	stp	x24, x23, [sp, #0x40]
10096b80c:     	stp	x22, x21, [sp, #0x50]
10096b810:     	stp	x20, x19, [sp, #0x60]
10096b814:     	stp	x29, x30, [sp, #0x70]
10096b818:     	add	x29, sp, #0x70
10096b81c:     	mov	x21, x0
10096b820:     	ldp	x20, x19, [x2]
10096b824:     	adrp	x26, 0x10260b000 <__MergedGlobals.147+0xe18>
10096b828:     	ldr	x22, [x26, #0xd40]
10096b82c:     	cbz	x22, 0x10096b86c <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x70>
10096b830:     	ldr	x8, [x22]
10096b834:     	cmp	x8, #0x2
10096b838:     	b.lt	0x10096b848 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x4c>
10096b83c:     	sub	x8, x8, #0x1
10096b840:     	str	x8, [x22]
10096b844:     	b	0x10096b86c <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x70>
10096b848:     	ldr	x9, [x22, #0x10]
10096b84c:     	cbz	x9, 0x10096b894 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x98>
10096b850:     	subs	x8, x8, #0x1
10096b854:     	str	x8, [x22]
10096b858:     	b.ne	0x10096b86c <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x70>
10096b85c:     	ldr	x8, [x22, #0x8]
10096b860:     	ldr	x8, [x8, #0x30]
10096b864:     	mov	x0, x22
10096b868:     	blr	x8
10096b86c:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
10096b870:     	add	x23, x23, #0xd08
10096b874:     	ldr	x1, [x23]
10096b878:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10096b87c:     	ldr	x2, [x8, #0xba0]
10096b880:     	mov	x0, x21
10096b884:     	mov	w3, #0x10               ; =16
10096b888:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10096b88c:     	mov	x22, x0
10096b890:     	str	x0, [x23, #0x38]
10096b894:     	ldr	x9, [x21, #0x38]
10096b898:     	add	x10, x22, #0x58
10096b89c:     	ldr	x8, [x9, #0x8]
10096b8a0:     	str	x8, [x22, #0x88]
10096b8a4:     	str	x10, [x9, #0x8]
10096b8a8:     	cbz	x8, 0x10096b8f4 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0xf8>
10096b8ac:     	ldrb	w9, [x8, #0x45]
10096b8b0:     	cmp	w9, #0x1
10096b8b4:     	b.eq	0x10096b8d4 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0xd8>
10096b8b8:     	ldr	x9, [x8, #0x38]
10096b8bc:     	ldr	x10, [x8, #0x20]
10096b8c0:     	ldrsw	x11, [x10, #0xa8]
10096b8c4:     	add	x10, x10, x11, lsl #1
10096b8c8:     	add	x10, x10, #0xb8
10096b8cc:     	cmp	x9, x10
10096b8d0:     	b.lo	0x10096b8f4 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0xf8>
10096b8d4:     	ldr	x9, [x22, #0x80]
10096b8d8:     	cbz	x9, 0x10096b8f4 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0xf8>
10096b8dc:     	ldr	x8, [x8, #0x28]
10096b8e0:     	str	x8, [x9, #0x10]
10096b8e4:     	cbz	x8, 0x10096b8f4 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0xf8>
10096b8e8:     	ldr	x9, [x8]
10096b8ec:     	add	x9, x9, #0x1
10096b8f0:     	str	x9, [x8]
10096b8f4:     	str	wzr, [x22, #0x40]
10096b8f8:     	ldr	x8, [x22]
10096b8fc:     	add	x8, x8, #0x1
10096b900:     	str	x8, [x22]
10096b904:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096b908:     	ldr	x0, [x8, #0xde8]
10096b90c:     	mov	x1, x19
10096b910:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10096b914:     	cmp	w0, #0x1
10096b918:     	b.eq	0x10096ba18 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x21c>
10096b91c:     	cmn	w0, #0x1
10096b920:     	b.eq	0x10096ba54 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x258>
10096b924:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096b928:     	ldr	x1, [x8, #0xde0]
10096b92c:     	mov	x0, x19
10096b930:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10096b934:     	cmp	w0, #0x1
10096b938:     	b.eq	0x10096ba6c <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x270>
10096b93c:     	cmn	w0, #0x1
10096b940:     	b.eq	0x10096baa8 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x2ac>
10096b944:     	adrp	x27, 0x10260b000 <__MergedGlobals.147+0xe18>
10096b948:     	ldr	x1, [x27, #0xdc8]
10096b94c:     	mov	x0, x19
10096b950:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10096b954:     	cmp	w0, #0x1
10096b958:     	b.eq	0x10096bc5c <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x460>
10096b95c:     	cmn	w0, #0x1
10096b960:     	b.eq	0x10096bc94 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x498>
10096b964:     	ldr	x8, [x21, #0x38]
10096b968:     	ldr	x9, [x8, #0x8]
10096b96c:     	ldp	x21, x9, [x9, #0x28]
10096b970:     	str	x9, [x8, #0x8]
10096b974:     	mov	w8, #-0x1               ; =-1
10096b978:     	str	w8, [x21, #0x40]
10096b97c:     	ldr	x0, [x21, #0x10]
10096b980:     	cbz	x0, 0x10096b9a4 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x1a8>
10096b984:     	str	xzr, [x21, #0x10]
10096b988:     	ldr	x8, [x0]
10096b98c:     	subs	x8, x8, #0x1
10096b990:     	str	x8, [x0]
10096b994:     	b.ne	0x10096b9a4 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x1a8>
10096b998:     	ldr	x8, [x0, #0x8]
10096b99c:     	ldr	x8, [x8, #0x30]
10096b9a0:     	blr	x8
10096b9a4:     	ldr	x8, [x21]
10096b9a8:     	subs	x8, x8, #0x1
10096b9ac:     	str	x8, [x21]
10096b9b0:     	b.ne	0x10096b9c4 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x1c8>
10096b9b4:     	ldr	x8, [x21, #0x8]
10096b9b8:     	ldr	x8, [x8, #0x30]
10096b9bc:     	mov	x0, x21
10096b9c0:     	blr	x8
10096b9c4:     	str	xzr, [x21, #0x88]
10096b9c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096b9cc:     	ldr	x8, [x8, #0x388]
10096b9d0:     	ldr	x9, [x8]
10096b9d4:     	add	x9, x9, #0x1
10096b9d8:     	str	x9, [x8]
10096b9dc:     	ldr	x8, [x20]
10096b9e0:     	subs	x8, x8, #0x1
10096b9e4:     	str	x8, [x20]
10096b9e8:     	b.ne	0x10096b9fc <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x200>
10096b9ec:     	ldr	x8, [x20, #0x8]
10096b9f0:     	ldr	x8, [x8, #0x30]
10096b9f4:     	mov	x0, x20
10096b9f8:     	blr	x8
10096b9fc:     	ldr	x8, [x19]
10096ba00:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ba04:     	ldr	x0, [x0, #0x388]
10096ba08:     	subs	x8, x8, #0x1
10096ba0c:     	str	x8, [x19]
10096ba10:     	b.ne	0x10096c210 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0xa14>
10096ba14:     	b	0x10096c1f8 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x9fc>
10096ba18:     	adrp	x27, 0x10260b000 <__MergedGlobals.147+0xe18>
10096ba1c:     	ldr	x2, [x27, #0xdd8]
10096ba20:     	mov	x0, x21
10096ba24:     	mov	x1, x20
10096ba28:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096ba2c:     	cbz	x0, 0x10096ba54 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x258>
10096ba30:     	ldr	x8, [x0]
10096ba34:     	subs	x8, x8, #0x1
10096ba38:     	str	x8, [x0]
10096ba3c:     	b.eq	0x10096bac0 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x2c4>
10096ba40:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ba44:     	ldr	x8, [x8, #0x388]
10096ba48:     	cmp	x0, x8
10096ba4c:     	b.ne	0x10096bae0 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x2e4>
10096ba50:     	b	0x10096b924 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x128>
10096ba54:     	ldr	q0, [x21, #0x60]
10096ba58:     	str	q0, [sp, #0x10]
10096ba5c:     	ldr	x23, [x21, #0x70]
10096ba60:     	str	xzr, [x21, #0x70]
10096ba64:     	mov	w1, #0x1e               ; =30
10096ba68:     	b	0x10096c000 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x804>
10096ba6c:     	adrp	x27, 0x10260b000 <__MergedGlobals.147+0xe18>
10096ba70:     	ldr	x2, [x27, #0xdd0]
10096ba74:     	mov	x0, x21
10096ba78:     	mov	x1, x20
10096ba7c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096ba80:     	cbz	x0, 0x10096baa8 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x2ac>
10096ba84:     	ldr	x8, [x0]
10096ba88:     	subs	x8, x8, #0x1
10096ba8c:     	str	x8, [x0]
10096ba90:     	b.eq	0x10096bce8 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x4ec>
10096ba94:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ba98:     	ldr	x8, [x8, #0x388]
10096ba9c:     	cmp	x0, x8
10096baa0:     	b.ne	0x10096bd08 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x50c>
10096baa4:     	b	0x10096b944 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x148>
10096baa8:     	ldr	q0, [x21, #0x60]
10096baac:     	str	q0, [sp, #0x10]
10096bab0:     	ldr	x23, [x21, #0x70]
10096bab4:     	str	xzr, [x21, #0x70]
10096bab8:     	mov	w1, #0x21               ; =33
10096babc:     	b	0x10096c000 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x804>
10096bac0:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096bac4:     	ldr	x24, [x24, #0x388]
10096bac8:     	ldr	x8, [x0, #0x8]
10096bacc:     	ldr	x8, [x8, #0x30]
10096bad0:     	mov	x23, x0
10096bad4:     	blr	x8
10096bad8:     	cmp	x23, x24
10096badc:     	b.eq	0x10096b924 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x128>
10096bae0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096bae4:     	ldr	x2, [x8, #0xdd0]
10096bae8:     	mov	x0, x21
10096baec:     	mov	x1, x20
10096baf0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096baf4:     	cbz	x0, 0x10096bfec <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x7f0>
10096baf8:     	mov	x23, x0
10096bafc:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096bb00:     	ldr	x2, [x8, #0xdf0]
10096bb04:     	mov	x0, x21
10096bb08:     	mov	x1, x23
10096bb0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096bb10:     	mov	x24, x0
10096bb14:     	ldr	x8, [x23]
10096bb18:     	subs	x8, x8, #0x1
10096bb1c:     	str	x8, [x23]
10096bb20:     	b.ne	0x10096bb34 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x338>
10096bb24:     	ldr	x8, [x23, #0x8]
10096bb28:     	ldr	x8, [x8, #0x30]
10096bb2c:     	mov	x0, x23
10096bb30:     	blr	x8
10096bb34:     	cbz	x24, 0x10096bfec <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x7f0>
10096bb38:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096bb3c:     	add	x8, x8, #0xf78
10096bb40:     	ldr	x25, [x8, #0x48]
10096bb44:     	ldr	x2, [x27, #0xdd8]
10096bb48:     	mov	x0, x21
10096bb4c:     	mov	x1, x20
10096bb50:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096bb54:     	cbz	x0, 0x10096bcac <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x4b0>
10096bb58:     	mov	x23, x0
10096bb5c:     	mov	x0, x21
10096bb60:     	mov	x1, x25
10096bb64:     	mov	x2, x23
10096bb68:     	bl	0x10241624c <_UNICODE_JOIN>
10096bb6c:     	mov	x25, x0
10096bb70:     	ldr	x8, [x23]
10096bb74:     	subs	x8, x8, #0x1
10096bb78:     	str	x8, [x23]
10096bb7c:     	b.ne	0x10096bb90 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x394>
10096bb80:     	ldr	x8, [x23, #0x8]
10096bb84:     	ldr	x8, [x8, #0x30]
10096bb88:     	mov	x0, x23
10096bb8c:     	blr	x8
10096bb90:     	cbz	x25, 0x10096bcac <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x4b0>
10096bb94:     	mov	x0, x21
10096bb98:     	mov	x1, x25
10096bb9c:     	bl	0x10240a328 <_UNICODE_STRIP1>
10096bba0:     	mov	x23, x0
10096bba4:     	ldr	x8, [x25]
10096bba8:     	subs	x8, x8, #0x1
10096bbac:     	str	x8, [x25]
10096bbb0:     	b.ne	0x10096bbc4 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x3c8>
10096bbb4:     	ldr	x8, [x25, #0x8]
10096bbb8:     	ldr	x8, [x8, #0x30]
10096bbbc:     	mov	x0, x25
10096bbc0:     	blr	x8
10096bbc4:     	cbz	x23, 0x10096bcac <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x4b0>
10096bbc8:     	mov	w8, #0x1f               ; =31
10096bbcc:     	str	w8, [x22, #0x28]
10096bbd0:     	mov	x0, x21
10096bbd4:     	mov	x1, x24
10096bbd8:     	mov	x2, x23
10096bbdc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10096bbe0:     	mov	x25, x0
10096bbe4:     	ldr	x8, [x24]
10096bbe8:     	subs	x8, x8, #0x1
10096bbec:     	str	x8, [x24]
10096bbf0:     	b.eq	0x10096bfb8 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x7bc>
10096bbf4:     	ldr	x8, [x23]
10096bbf8:     	subs	x8, x8, #0x1
10096bbfc:     	str	x8, [x23]
10096bc00:     	b.eq	0x10096bfd8 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x7dc>
10096bc04:     	cbz	x25, 0x10096bfec <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x7f0>
10096bc08:     	ldr	x8, [x25]
10096bc0c:     	subs	x8, x8, #0x1
10096bc10:     	str	x8, [x25]
10096bc14:     	b.ne	0x10096bc28 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x42c>
10096bc18:     	ldr	x8, [x25, #0x8]
10096bc1c:     	ldr	x8, [x8, #0x30]
10096bc20:     	mov	x0, x25
10096bc24:     	blr	x8
10096bc28:     	ldr	x2, [x27, #0xdd8]
10096bc2c:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096bc30:     	ldr	x3, [x3, #0x388]
10096bc34:     	mov	x0, x21
10096bc38:     	mov	x1, x20
10096bc3c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10096bc40:     	tbnz	w0, #0x0, 0x10096b964 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x168>
10096bc44:     	ldr	q0, [x21, #0x60]
10096bc48:     	str	q0, [sp, #0x10]
10096bc4c:     	ldr	x23, [x21, #0x70]
10096bc50:     	str	xzr, [x21, #0x70]
10096bc54:     	mov	w1, #0x20               ; =32
10096bc58:     	b	0x10096c000 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x804>
10096bc5c:     	ldr	x2, [x27, #0xdc8]
10096bc60:     	mov	x0, x21
10096bc64:     	mov	x1, x20
10096bc68:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096bc6c:     	cbz	x0, 0x10096bc94 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x498>
10096bc70:     	ldr	x8, [x0]
10096bc74:     	subs	x8, x8, #0x1
10096bc78:     	str	x8, [x0]
10096bc7c:     	b.eq	0x10096be0c <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x610>
10096bc80:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096bc84:     	ldr	x8, [x8, #0x388]
10096bc88:     	cmp	x0, x8
10096bc8c:     	b.ne	0x10096be2c <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x630>
10096bc90:     	b	0x10096b964 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x168>
10096bc94:     	ldr	q0, [x21, #0x60]
10096bc98:     	str	q0, [sp, #0x10]
10096bc9c:     	ldr	x23, [x21, #0x70]
10096bca0:     	str	xzr, [x21, #0x70]
10096bca4:     	mov	w1, #0x24               ; =36
10096bca8:     	b	0x10096c000 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x804>
10096bcac:     	ldr	q0, [x21, #0x60]
10096bcb0:     	str	q0, [sp, #0x10]
10096bcb4:     	ldr	x23, [x21, #0x70]
10096bcb8:     	stp	xzr, xzr, [x21, #0x68]
10096bcbc:     	str	xzr, [x21, #0x60]
10096bcc0:     	ldr	x8, [x24]
10096bcc4:     	subs	x8, x8, #0x1
10096bcc8:     	str	x8, [x24]
10096bccc:     	b.ne	0x10096bce0 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x4e4>
10096bcd0:     	ldr	x8, [x24, #0x8]
10096bcd4:     	ldr	x8, [x8, #0x30]
10096bcd8:     	mov	x0, x24
10096bcdc:     	blr	x8
10096bce0:     	mov	w1, #0x1f               ; =31
10096bce4:     	b	0x10096c004 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x808>
10096bce8:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096bcec:     	ldr	x24, [x24, #0x388]
10096bcf0:     	ldr	x8, [x0, #0x8]
10096bcf4:     	ldr	x8, [x8, #0x30]
10096bcf8:     	mov	x23, x0
10096bcfc:     	blr	x8
10096bd00:     	cmp	x23, x24
10096bd04:     	b.eq	0x10096b944 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x148>
10096bd08:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096bd0c:     	ldr	x2, [x8, #0xdc8]
10096bd10:     	mov	x0, x21
10096bd14:     	mov	x1, x20
10096bd18:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096bd1c:     	cbz	x0, 0x10096bfa0 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x7a4>
10096bd20:     	mov	x23, x0
10096bd24:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096bd28:     	ldr	x2, [x8, #0xdf0]
10096bd2c:     	mov	x0, x21
10096bd30:     	mov	x1, x23
10096bd34:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096bd38:     	mov	x24, x0
10096bd3c:     	ldr	x8, [x23]
10096bd40:     	subs	x8, x8, #0x1
10096bd44:     	str	x8, [x23]
10096bd48:     	b.ne	0x10096bd5c <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x560>
10096bd4c:     	ldr	x8, [x23, #0x8]
10096bd50:     	ldr	x8, [x8, #0x30]
10096bd54:     	mov	x0, x23
10096bd58:     	blr	x8
10096bd5c:     	cbz	x24, 0x10096bfa0 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x7a4>
10096bd60:     	ldr	x2, [x27, #0xdd0]
10096bd64:     	mov	x0, x21
10096bd68:     	mov	x1, x20
10096bd6c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096bd70:     	cbz	x0, 0x10096bf30 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x734>
10096bd74:     	mov	x25, x0
10096bd78:     	mov	w8, #0x22               ; =34
10096bd7c:     	str	w8, [x22, #0x28]
10096bd80:     	mov	x0, x21
10096bd84:     	mov	x1, x24
10096bd88:     	mov	x2, x25
10096bd8c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10096bd90:     	mov	x23, x0
10096bd94:     	ldr	x8, [x24]
10096bd98:     	subs	x8, x8, #0x1
10096bd9c:     	str	x8, [x24]
10096bda0:     	b.eq	0x10096bf6c <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x770>
10096bda4:     	ldr	x8, [x25]
10096bda8:     	subs	x8, x8, #0x1
10096bdac:     	str	x8, [x25]
10096bdb0:     	b.eq	0x10096bf8c <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x790>
10096bdb4:     	cbz	x23, 0x10096bfa0 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x7a4>
10096bdb8:     	ldr	x8, [x23]
10096bdbc:     	subs	x8, x8, #0x1
10096bdc0:     	str	x8, [x23]
10096bdc4:     	b.ne	0x10096bdd8 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x5dc>
10096bdc8:     	ldr	x8, [x23, #0x8]
10096bdcc:     	ldr	x8, [x8, #0x30]
10096bdd0:     	mov	x0, x23
10096bdd4:     	blr	x8
10096bdd8:     	ldr	x2, [x27, #0xdd0]
10096bddc:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096bde0:     	ldr	x3, [x3, #0x388]
10096bde4:     	mov	x0, x21
10096bde8:     	mov	x1, x20
10096bdec:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10096bdf0:     	tbnz	w0, #0x0, 0x10096b964 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x168>
10096bdf4:     	ldr	q0, [x21, #0x60]
10096bdf8:     	str	q0, [sp, #0x10]
10096bdfc:     	ldr	x23, [x21, #0x70]
10096be00:     	str	xzr, [x21, #0x70]
10096be04:     	mov	w1, #0x23               ; =35
10096be08:     	b	0x10096c000 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x804>
10096be0c:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096be10:     	ldr	x24, [x24, #0x388]
10096be14:     	ldr	x8, [x0, #0x8]
10096be18:     	ldr	x8, [x8, #0x30]
10096be1c:     	mov	x23, x0
10096be20:     	blr	x8
10096be24:     	cmp	x23, x24
10096be28:     	b.eq	0x10096b964 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x168>
10096be2c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096be30:     	ldr	x2, [x8, #0xdc0]
10096be34:     	mov	x0, x21
10096be38:     	mov	x1, x20
10096be3c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096be40:     	cbz	x0, 0x10096c290 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0xa94>
10096be44:     	mov	x23, x0
10096be48:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096be4c:     	ldr	x2, [x8, #0xdf0]
10096be50:     	mov	x0, x21
10096be54:     	mov	x1, x23
10096be58:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096be5c:     	mov	x24, x0
10096be60:     	ldr	x8, [x23]
10096be64:     	subs	x8, x8, #0x1
10096be68:     	str	x8, [x23]
10096be6c:     	b.ne	0x10096be80 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x684>
10096be70:     	ldr	x8, [x23, #0x8]
10096be74:     	ldr	x8, [x8, #0x30]
10096be78:     	mov	x0, x23
10096be7c:     	blr	x8
10096be80:     	cbz	x24, 0x10096c290 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0xa94>
10096be84:     	ldr	x2, [x27, #0xdc8]
10096be88:     	mov	x0, x21
10096be8c:     	mov	x1, x20
10096be90:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096be94:     	cbz	x0, 0x10096c230 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0xa34>
10096be98:     	mov	x25, x0
10096be9c:     	mov	w8, #0x25               ; =37
10096bea0:     	str	w8, [x22, #0x28]
10096bea4:     	mov	x0, x21
10096bea8:     	mov	x1, x24
10096beac:     	mov	x2, x25
10096beb0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10096beb4:     	mov	x23, x0
10096beb8:     	ldr	x8, [x24]
10096bebc:     	subs	x8, x8, #0x1
10096bec0:     	str	x8, [x24]
10096bec4:     	b.eq	0x10096c25c <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0xa60>
10096bec8:     	ldr	x8, [x25]
10096becc:     	subs	x8, x8, #0x1
10096bed0:     	str	x8, [x25]
10096bed4:     	b.eq	0x10096c27c <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0xa80>
10096bed8:     	cbz	x23, 0x10096c290 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0xa94>
10096bedc:     	ldr	x8, [x23]
10096bee0:     	subs	x8, x8, #0x1
10096bee4:     	str	x8, [x23]
10096bee8:     	b.ne	0x10096befc <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x700>
10096beec:     	ldr	x8, [x23, #0x8]
10096bef0:     	ldr	x8, [x8, #0x30]
10096bef4:     	mov	x0, x23
10096bef8:     	blr	x8
10096befc:     	ldr	x2, [x27, #0xdc8]
10096bf00:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096bf04:     	ldr	x3, [x3, #0x388]
10096bf08:     	mov	x0, x21
10096bf0c:     	mov	x1, x20
10096bf10:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10096bf14:     	tbnz	w0, #0x0, 0x10096b964 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x168>
10096bf18:     	ldr	q0, [x21, #0x60]
10096bf1c:     	str	q0, [sp, #0x10]
10096bf20:     	ldr	x23, [x21, #0x70]
10096bf24:     	str	xzr, [x21, #0x70]
10096bf28:     	mov	w1, #0x26               ; =38
10096bf2c:     	b	0x10096c000 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x804>
10096bf30:     	ldr	q0, [x21, #0x60]
10096bf34:     	str	q0, [sp, #0x10]
10096bf38:     	ldr	x23, [x21, #0x70]
10096bf3c:     	stp	xzr, xzr, [x21, #0x68]
10096bf40:     	str	xzr, [x21, #0x60]
10096bf44:     	ldr	x8, [x24]
10096bf48:     	subs	x8, x8, #0x1
10096bf4c:     	str	x8, [x24]
10096bf50:     	b.ne	0x10096bf64 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x768>
10096bf54:     	ldr	x8, [x24, #0x8]
10096bf58:     	ldr	x8, [x8, #0x30]
10096bf5c:     	mov	x0, x24
10096bf60:     	blr	x8
10096bf64:     	mov	w1, #0x22               ; =34
10096bf68:     	b	0x10096c004 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x808>
10096bf6c:     	ldr	x8, [x24, #0x8]
10096bf70:     	ldr	x8, [x8, #0x30]
10096bf74:     	mov	x0, x24
10096bf78:     	blr	x8
10096bf7c:     	ldr	x8, [x25]
10096bf80:     	subs	x8, x8, #0x1
10096bf84:     	str	x8, [x25]
10096bf88:     	b.ne	0x10096bdb4 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x5b8>
10096bf8c:     	ldr	x8, [x25, #0x8]
10096bf90:     	ldr	x8, [x8, #0x30]
10096bf94:     	mov	x0, x25
10096bf98:     	blr	x8
10096bf9c:     	cbnz	x23, 0x10096bdb8 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x5bc>
10096bfa0:     	ldr	q0, [x21, #0x60]
10096bfa4:     	str	q0, [sp, #0x10]
10096bfa8:     	ldr	x23, [x21, #0x70]
10096bfac:     	str	xzr, [x21, #0x70]
10096bfb0:     	mov	w1, #0x22               ; =34
10096bfb4:     	b	0x10096c000 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x804>
10096bfb8:     	ldr	x8, [x24, #0x8]
10096bfbc:     	ldr	x8, [x8, #0x30]
10096bfc0:     	mov	x0, x24
10096bfc4:     	blr	x8
10096bfc8:     	ldr	x8, [x23]
10096bfcc:     	subs	x8, x8, #0x1
10096bfd0:     	str	x8, [x23]
10096bfd4:     	b.ne	0x10096bc04 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x408>
10096bfd8:     	ldr	x8, [x23, #0x8]
10096bfdc:     	ldr	x8, [x8, #0x30]
10096bfe0:     	mov	x0, x23
10096bfe4:     	blr	x8
10096bfe8:     	cbnz	x25, 0x10096bc08 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x40c>
10096bfec:     	ldr	q0, [x21, #0x60]
10096bff0:     	str	q0, [sp, #0x10]
10096bff4:     	ldr	x23, [x21, #0x70]
10096bff8:     	str	xzr, [x21, #0x70]
10096bffc:     	mov	w1, #0x1f               ; =31
10096c000:     	stp	xzr, xzr, [x21, #0x60]
10096c004:     	cbz	x23, 0x10096c040 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x844>
10096c008:     	ldr	x8, [x23, #0x18]
10096c00c:     	cmp	x8, x22
10096c010:     	b.eq	0x10096c050 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x854>
10096c014:     	mov	x0, x22
10096c018:     	bl	0x102443930 <_MAKE_TRACEBACK>
10096c01c:     	mov	x24, x0
10096c020:     	str	x23, [x0, #0x10]
10096c024:     	ldr	x8, [x23]
10096c028:     	cbnz	x8, 0x10096c054 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x858>
10096c02c:     	ldr	x8, [x23, #0x8]
10096c030:     	ldr	x8, [x8, #0x30]
10096c034:     	mov	x0, x23
10096c038:     	blr	x8
10096c03c:     	b	0x10096c054 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x858>
10096c040:     	mov	x0, x22
10096c044:     	bl	0x102443930 <_MAKE_TRACEBACK>
10096c048:     	mov	x24, x0
10096c04c:     	b	0x10096c054 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x858>
10096c050:     	mov	x24, x23
10096c054:     	stp	x20, x19, [sp]
10096c058:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10096c05c:     	add	x1, x1, #0x9e6
10096c060:     	mov	x0, x22
10096c064:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10096c068:     	ldr	x0, [x26, #0xd40]
10096c06c:     	cmp	x22, x0
10096c070:     	b.ne	0x10096c094 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x898>
10096c074:     	ldr	x8, [x0]
10096c078:     	subs	x8, x8, #0x1
10096c07c:     	str	x8, [x0]
10096c080:     	b.ne	0x10096c090 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x894>
10096c084:     	ldr	x8, [x0, #0x8]
10096c088:     	ldr	x8, [x8, #0x30]
10096c08c:     	blr	x8
10096c090:     	str	xzr, [x26, #0xd40]
10096c094:     	ldr	x8, [x21, #0x38]
10096c098:     	ldr	x9, [x8, #0x8]
10096c09c:     	ldp	x22, x9, [x9, #0x28]
10096c0a0:     	str	x9, [x8, #0x8]
10096c0a4:     	mov	w8, #-0x1               ; =-1
10096c0a8:     	str	w8, [x22, #0x40]
10096c0ac:     	ldr	x0, [x22, #0x10]
10096c0b0:     	cbz	x0, 0x10096c0c8 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x8cc>
10096c0b4:     	str	xzr, [x22, #0x10]
10096c0b8:     	ldr	x8, [x0]
10096c0bc:     	subs	x8, x8, #0x1
10096c0c0:     	str	x8, [x0]
10096c0c4:     	b.eq	0x10096c118 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x91c>
10096c0c8:     	ldr	x8, [x22]
10096c0cc:     	subs	x8, x8, #0x1
10096c0d0:     	str	x8, [x22]
10096c0d4:     	b.eq	0x10096c134 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x938>
10096c0d8:     	str	xzr, [x22, #0x88]
10096c0dc:     	ldr	x8, [x20]
10096c0e0:     	subs	x8, x8, #0x1
10096c0e4:     	str	x8, [x20]
10096c0e8:     	b.eq	0x10096c158 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x95c>
10096c0ec:     	ldr	x8, [x19]
10096c0f0:     	subs	x8, x8, #0x1
10096c0f4:     	str	x8, [x19]
10096c0f8:     	b.eq	0x10096c178 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x97c>
10096c0fc:     	ldp	x0, x20, [x21, #0x60]
10096c100:     	ldr	x19, [x21, #0x70]
10096c104:     	ldr	q0, [sp, #0x10]
10096c108:     	str	q0, [x21, #0x60]
10096c10c:     	str	x24, [x21, #0x70]
10096c110:     	cbnz	x0, 0x10096c1a0 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x9a4>
10096c114:     	b	0x10096c1bc <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x9c0>
10096c118:     	ldr	x8, [x0, #0x8]
10096c11c:     	ldr	x8, [x8, #0x30]
10096c120:     	blr	x8
10096c124:     	ldr	x8, [x22]
10096c128:     	subs	x8, x8, #0x1
10096c12c:     	str	x8, [x22]
10096c130:     	b.ne	0x10096c0d8 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x8dc>
10096c134:     	ldr	x8, [x22, #0x8]
10096c138:     	ldr	x8, [x8, #0x30]
10096c13c:     	mov	x0, x22
10096c140:     	blr	x8
10096c144:     	str	xzr, [x22, #0x88]
10096c148:     	ldr	x8, [x20]
10096c14c:     	subs	x8, x8, #0x1
10096c150:     	str	x8, [x20]
10096c154:     	b.ne	0x10096c0ec <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x8f0>
10096c158:     	ldr	x8, [x20, #0x8]
10096c15c:     	ldr	x8, [x8, #0x30]
10096c160:     	mov	x0, x20
10096c164:     	blr	x8
10096c168:     	ldr	x8, [x19]
10096c16c:     	subs	x8, x8, #0x1
10096c170:     	str	x8, [x19]
10096c174:     	b.ne	0x10096c0fc <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x900>
10096c178:     	ldr	x8, [x19, #0x8]
10096c17c:     	ldr	x8, [x8, #0x30]
10096c180:     	mov	x0, x19
10096c184:     	blr	x8
10096c188:     	ldp	x0, x20, [x21, #0x60]
10096c18c:     	ldr	x19, [x21, #0x70]
10096c190:     	ldr	q0, [sp, #0x10]
10096c194:     	str	q0, [x21, #0x60]
10096c198:     	str	x24, [x21, #0x70]
10096c19c:     	cbz	x0, 0x10096c1bc <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x9c0>
10096c1a0:     	ldr	x8, [x0]
10096c1a4:     	subs	x8, x8, #0x1
10096c1a8:     	str	x8, [x0]
10096c1ac:     	b.ne	0x10096c1bc <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x9c0>
10096c1b0:     	ldr	x8, [x0, #0x8]
10096c1b4:     	ldr	x8, [x8, #0x30]
10096c1b8:     	blr	x8
10096c1bc:     	cbz	x20, 0x10096c1e0 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x9e4>
10096c1c0:     	ldr	x8, [x20]
10096c1c4:     	subs	x8, x8, #0x1
10096c1c8:     	str	x8, [x20]
10096c1cc:     	b.ne	0x10096c1e0 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x9e4>
10096c1d0:     	ldr	x8, [x20, #0x8]
10096c1d4:     	ldr	x8, [x8, #0x30]
10096c1d8:     	mov	x0, x20
10096c1dc:     	blr	x8
10096c1e0:     	mov	x0, #0x0                ; =0
10096c1e4:     	cbz	x19, 0x10096c210 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0xa14>
10096c1e8:     	ldr	x8, [x19]
10096c1ec:     	subs	x8, x8, #0x1
10096c1f0:     	str	x8, [x19]
10096c1f4:     	b.ne	0x10096c210 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0xa14>
10096c1f8:     	ldr	x8, [x19, #0x8]
10096c1fc:     	ldr	x8, [x8, #0x30]
10096c200:     	mov	x20, x0
10096c204:     	mov	x0, x19
10096c208:     	blr	x8
10096c20c:     	mov	x0, x20
10096c210:     	ldp	x29, x30, [sp, #0x70]
10096c214:     	ldp	x20, x19, [sp, #0x60]
10096c218:     	ldp	x22, x21, [sp, #0x50]
10096c21c:     	ldp	x24, x23, [sp, #0x40]
10096c220:     	ldp	x26, x25, [sp, #0x30]
10096c224:     	ldp	x28, x27, [sp, #0x20]
10096c228:     	add	sp, sp, #0x80
10096c22c:     	ret
10096c230:     	ldr	q0, [x21, #0x60]
10096c234:     	str	q0, [sp, #0x10]
10096c238:     	ldr	x23, [x21, #0x70]
10096c23c:     	stp	xzr, xzr, [x21, #0x68]
10096c240:     	str	xzr, [x21, #0x60]
10096c244:     	ldr	x8, [x24]
10096c248:     	subs	x8, x8, #0x1
10096c24c:     	str	x8, [x24]
10096c250:     	b.eq	0x10096c2a8 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0xaac>
10096c254:     	mov	w1, #0x25               ; =37
10096c258:     	b	0x10096c004 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x808>
10096c25c:     	ldr	x8, [x24, #0x8]
10096c260:     	ldr	x8, [x8, #0x30]
10096c264:     	mov	x0, x24
10096c268:     	blr	x8
10096c26c:     	ldr	x8, [x25]
10096c270:     	subs	x8, x8, #0x1
10096c274:     	str	x8, [x25]
10096c278:     	b.ne	0x10096bed8 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x6dc>
10096c27c:     	ldr	x8, [x25, #0x8]
10096c280:     	ldr	x8, [x8, #0x30]
10096c284:     	mov	x0, x25
10096c288:     	blr	x8
10096c28c:     	cbnz	x23, 0x10096bedc <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x6e0>
10096c290:     	ldr	q0, [x21, #0x60]
10096c294:     	str	q0, [sp, #0x10]
10096c298:     	ldr	x23, [x21, #0x70]
10096c29c:     	str	xzr, [x21, #0x70]
10096c2a0:     	mov	w1, #0x25               ; =37
10096c2a4:     	b	0x10096c000 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x804>
10096c2a8:     	ldr	x8, [x24, #0x8]
10096c2ac:     	ldr	x8, [x8, #0x30]
10096c2b0:     	mov	x0, x24
10096c2b4:     	blr	x8
10096c2b8:     	mov	w1, #0x25               ; =37
10096c2bc:     	b	0x10096c004 <_impl_backend$services$custom_provider_image_catalog$$$function__4_handle_endtag+0x808>

000000010096c2c0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models>:
10096c2c0:     	sub	sp, sp, #0x140
10096c2c4:     	stp	x28, x27, [sp, #0xe0]
10096c2c8:     	stp	x26, x25, [sp, #0xf0]
10096c2cc:     	stp	x24, x23, [sp, #0x100]
10096c2d0:     	stp	x22, x21, [sp, #0x110]
10096c2d4:     	stp	x20, x19, [sp, #0x120]
10096c2d8:     	stp	x29, x30, [sp, #0x130]
10096c2dc:     	add	x29, sp, #0x130
10096c2e0:     	mov	x20, x0
10096c2e4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096c2e8:     	ldr	x8, [x8, #0x10]
10096c2ec:     	ldr	x8, [x8]
10096c2f0:     	stur	x8, [x29, #-0x60]
10096c2f4:     	ldr	x19, [x2]
10096c2f8:     	stp	xzr, xzr, [sp, #0x90]
10096c2fc:     	str	xzr, [sp, #0xa0]
10096c300:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096c304:     	ldr	x21, [x8, #0xd48]
10096c308:     	cbz	x21, 0x10096c348 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x88>
10096c30c:     	ldr	x8, [x21]
10096c310:     	cmp	x8, #0x2
10096c314:     	b.lt	0x10096c324 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x64>
10096c318:     	sub	x8, x8, #0x1
10096c31c:     	str	x8, [x21]
10096c320:     	b	0x10096c348 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x88>
10096c324:     	ldr	x9, [x21, #0x10]
10096c328:     	cbz	x9, 0x10096c370 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xb0>
10096c32c:     	subs	x8, x8, #0x1
10096c330:     	str	x8, [x21]
10096c334:     	b.ne	0x10096c348 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x88>
10096c338:     	ldr	x8, [x21, #0x8]
10096c33c:     	ldr	x8, [x8, #0x30]
10096c340:     	mov	x0, x21
10096c344:     	blr	x8
10096c348:     	adrp	x22, 0x10260b000 <__MergedGlobals.147+0xe18>
10096c34c:     	add	x22, x22, #0xcf8
10096c350:     	ldr	x1, [x22]
10096c354:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10096c358:     	ldr	x2, [x8, #0xba0]
10096c35c:     	mov	x0, x20
10096c360:     	mov	w3, #0x30               ; =48
10096c364:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10096c368:     	mov	x21, x0
10096c36c:     	str	x0, [x22, #0x50]
10096c370:     	ldr	x9, [x20, #0x38]
10096c374:     	add	x10, x21, #0x58
10096c378:     	ldr	x8, [x9, #0x8]
10096c37c:     	str	x8, [x21, #0x88]
10096c380:     	str	x10, [x9, #0x8]
10096c384:     	cbz	x8, 0x10096c3d0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x110>
10096c388:     	ldrb	w9, [x8, #0x45]
10096c38c:     	cmp	w9, #0x1
10096c390:     	b.eq	0x10096c3b0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xf0>
10096c394:     	ldr	x9, [x8, #0x38]
10096c398:     	ldr	x10, [x8, #0x20]
10096c39c:     	ldrsw	x11, [x10, #0xa8]
10096c3a0:     	add	x10, x10, x11, lsl #1
10096c3a4:     	add	x10, x10, #0xb8
10096c3a8:     	cmp	x9, x10
10096c3ac:     	b.lo	0x10096c3d0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x110>
10096c3b0:     	ldr	x9, [x21, #0x80]
10096c3b4:     	cbz	x9, 0x10096c3d0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x110>
10096c3b8:     	ldr	x8, [x8, #0x28]
10096c3bc:     	str	x8, [x9, #0x10]
10096c3c0:     	cbz	x8, 0x10096c3d0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x110>
10096c3c4:     	ldr	x9, [x8]
10096c3c8:     	add	x9, x9, #0x1
10096c3cc:     	str	x9, [x8]
10096c3d0:     	str	wzr, [x21, #0x40]
10096c3d4:     	ldr	x8, [x21]
10096c3d8:     	add	x8, x8, #0x1
10096c3dc:     	str	x8, [x21]
10096c3e0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096c3e4:     	ldr	x1, [x8, #0xdf8]
10096c3e8:     	mov	x0, x19
10096c3ec:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10096c3f0:     	cbz	w0, 0x10096c430 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x170>
10096c3f4:     	cmn	w0, #0x1
10096c3f8:     	b.ne	0x10096c564 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x2a4>
10096c3fc:     	mov	x26, #0x0               ; =0
10096c400:     	mov	x27, #0x0               ; =0
10096c404:     	mov	x24, #0x0               ; =0
10096c408:     	mov	x22, #0x0               ; =0
10096c40c:     	mov	x23, #0x0               ; =0
10096c410:     	ldr	q0, [x20, #0x60]
10096c414:     	str	q0, [sp, #0x90]
10096c418:     	ldr	x8, [x20, #0x70]
10096c41c:     	str	x8, [sp, #0xa0]
10096c420:     	stp	xzr, xzr, [x20, #0x68]
10096c424:     	str	xzr, [x20, #0x60]
10096c428:     	mov	w28, #0x2a              ; =42
10096c42c:     	b	0x10096c72c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x46c>
10096c430:     	mov	x0, x20
10096c434:     	mov	x1, #0x0                ; =0
10096c438:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10096c43c:     	mov	x22, x0
10096c440:     	mov	x26, #0x0               ; =0
10096c444:     	mov	x27, #0x0               ; =0
10096c448:     	mov	x24, #0x0               ; =0
10096c44c:     	mov	x21, #0x0               ; =0
10096c450:     	mov	x23, #0x0               ; =0
10096c454:     	ldr	x8, [x20, #0x38]
10096c458:     	ldr	x9, [x8, #0x8]
10096c45c:     	ldp	x20, x9, [x9, #0x28]
10096c460:     	str	x9, [x8, #0x8]
10096c464:     	mov	w8, #-0x1               ; =-1
10096c468:     	str	w8, [x20, #0x40]
10096c46c:     	ldr	x0, [x20, #0x10]
10096c470:     	cbz	x0, 0x10096c488 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1c8>
10096c474:     	str	xzr, [x20, #0x10]
10096c478:     	ldr	x8, [x0]
10096c47c:     	subs	x8, x8, #0x1
10096c480:     	str	x8, [x0]
10096c484:     	b.eq	0x10096c6e0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x420>
10096c488:     	ldr	x8, [x20]
10096c48c:     	subs	x8, x8, #0x1
10096c490:     	str	x8, [x20]
10096c494:     	b.ne	0x10096c4a8 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1e8>
10096c498:     	ldr	x8, [x20, #0x8]
10096c49c:     	ldr	x8, [x8, #0x30]
10096c4a0:     	mov	x0, x20
10096c4a4:     	blr	x8
10096c4a8:     	str	xzr, [x20, #0x88]
10096c4ac:     	cbz	x23, 0x10096c4d0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x210>
10096c4b0:     	ldr	x8, [x23]
10096c4b4:     	subs	x8, x8, #0x1
10096c4b8:     	str	x8, [x23]
10096c4bc:     	b.ne	0x10096c4d0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x210>
10096c4c0:     	ldr	x8, [x23, #0x8]
10096c4c4:     	ldr	x8, [x8, #0x30]
10096c4c8:     	mov	x0, x23
10096c4cc:     	blr	x8
10096c4d0:     	cbz	x21, 0x10096c4f4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x234>
10096c4d4:     	ldr	x8, [x21]
10096c4d8:     	subs	x8, x8, #0x1
10096c4dc:     	str	x8, [x21]
10096c4e0:     	b.ne	0x10096c4f4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x234>
10096c4e4:     	ldr	x8, [x21, #0x8]
10096c4e8:     	ldr	x8, [x8, #0x30]
10096c4ec:     	mov	x0, x21
10096c4f0:     	blr	x8
10096c4f4:     	cbz	x24, 0x10096c518 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x258>
10096c4f8:     	ldr	x8, [x24]
10096c4fc:     	subs	x8, x8, #0x1
10096c500:     	str	x8, [x24]
10096c504:     	b.ne	0x10096c518 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x258>
10096c508:     	ldr	x8, [x24, #0x8]
10096c50c:     	ldr	x8, [x8, #0x30]
10096c510:     	mov	x0, x24
10096c514:     	blr	x8
10096c518:     	cbz	x27, 0x10096c53c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x27c>
10096c51c:     	ldr	x8, [x27]
10096c520:     	subs	x8, x8, #0x1
10096c524:     	str	x8, [x27]
10096c528:     	b.ne	0x10096c53c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x27c>
10096c52c:     	ldr	x8, [x27, #0x8]
10096c530:     	ldr	x8, [x8, #0x30]
10096c534:     	mov	x0, x27
10096c538:     	blr	x8
10096c53c:     	cbz	x26, 0x10096c9ac <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x6ec>
10096c540:     	ldr	x8, [x26]
10096c544:     	subs	x8, x8, #0x1
10096c548:     	str	x8, [x26]
10096c54c:     	b.ne	0x10096c9ac <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x6ec>
10096c550:     	ldr	x8, [x26, #0x8]
10096c554:     	ldr	x8, [x8, #0x30]
10096c558:     	mov	x0, x26
10096c55c:     	blr	x8
10096c560:     	b	0x10096c9ac <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x6ec>
10096c564:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10096c568:     	ldr	x0, [x8, #0xba8]
10096c56c:     	ldr	x22, [x0, #0x20]
10096c570:     	ldrb	w8, [x22, #0xa]
10096c574:     	cbz	w8, 0x10096d3b4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x10f4>
10096c578:     	ldr	w8, [x22, #0xc]
10096c57c:     	cbz	w8, 0x10096c59c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x2dc>
10096c580:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10096c584:     	ldr	w10, [x9, #0xc10]
10096c588:     	cmp	w8, w10
10096c58c:     	b.ne	0x10096c5c0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x300>
10096c590:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096c594:     	ldr	x0, [x8, #0xd50]
10096c598:     	b	0x10096c5e0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x320>
10096c59c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10096c5a0:     	ldr	w8, [x9, #0xc14]
10096c5a4:     	add	w10, w8, #0x1
10096c5a8:     	str	w10, [x9, #0xc14]
10096c5ac:     	str	w8, [x22, #0xc]
10096c5b0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10096c5b4:     	ldr	w10, [x9, #0xc10]
10096c5b8:     	cmp	w8, w10
10096c5bc:     	b.eq	0x10096c590 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x2d0>
10096c5c0:     	str	w8, [x9, #0xc10]
10096c5c4:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
10096c5c8:     	add	x23, x23, #0xd50
10096c5cc:     	ldr	x1, [x23, #0xb0]
10096c5d0:     	ldr	x2, [x1, #0x18]
10096c5d4:     	mov	x0, x22
10096c5d8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10096c5dc:     	str	x0, [x23]
10096c5e0:     	tbnz	x0, #0x3f, 0x10096d3f4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1134>
10096c5e4:     	ldrb	w8, [x22, #0x9]
10096c5e8:     	mov	w9, #0x1                ; =1
10096c5ec:     	lsl	x8, x9, x8
10096c5f0:     	add	x8, x22, x8
10096c5f4:     	add	x23, x8, #0x20
10096c5f8:     	add	x8, x23, x0, lsl #4
10096c5fc:     	ldr	x1, [x8, #0x8]
10096c600:     	cbz	x1, 0x10096d3c8 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1108>
10096c604:     	mov	w8, #0x2c               ; =44
10096c608:     	str	w8, [x21, #0x28]
10096c60c:     	mov	x0, x20
10096c610:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10096c614:     	mov	x23, x0
10096c618:     	cbz	x0, 0x10096c6b0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x3f0>
10096c61c:     	mov	w8, #0x2d               ; =45
10096c620:     	str	w8, [x21, #0x28]
10096c624:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096c628:     	ldr	x2, [x8, #0xe08]
10096c62c:     	mov	x0, x20
10096c630:     	mov	x1, x23
10096c634:     	mov	x3, x19
10096c638:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10096c63c:     	cbz	x0, 0x10096c700 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x440>
10096c640:     	ldr	x8, [x0]
10096c644:     	subs	x8, x8, #0x1
10096c648:     	str	x8, [x0]
10096c64c:     	b.ne	0x10096c65c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x39c>
10096c650:     	ldr	x8, [x0, #0x8]
10096c654:     	ldr	x8, [x8, #0x30]
10096c658:     	blr	x8
10096c65c:     	mov	x0, x20
10096c660:     	mov	x1, #0x0                ; =0
10096c664:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10096c668:     	mov	x22, x0
10096c66c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096c670:     	ldr	x2, [x8, #0xdc0]
10096c674:     	mov	x0, x20
10096c678:     	mov	x1, x23
10096c67c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096c680:     	cbnz	x0, 0x10096ca28 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x768>
10096c684:     	mov	x26, #0x0               ; =0
10096c688:     	mov	x27, #0x0               ; =0
10096c68c:     	mov	x24, #0x0               ; =0
10096c690:     	ldr	q0, [x20, #0x60]
10096c694:     	str	q0, [sp, #0x90]
10096c698:     	ldr	x8, [x20, #0x70]
10096c69c:     	str	x8, [sp, #0xa0]
10096c6a0:     	stp	xzr, xzr, [x20, #0x68]
10096c6a4:     	str	xzr, [x20, #0x60]
10096c6a8:     	mov	w28, #0x2f              ; =47
10096c6ac:     	b	0x10096c72c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x46c>
10096c6b0:     	mov	x26, #0x0               ; =0
10096c6b4:     	mov	x27, #0x0               ; =0
10096c6b8:     	mov	x24, #0x0               ; =0
10096c6bc:     	mov	x22, #0x0               ; =0
10096c6c0:     	ldr	q0, [x20, #0x60]
10096c6c4:     	str	q0, [sp, #0x90]
10096c6c8:     	ldr	x8, [x20, #0x70]
10096c6cc:     	str	x8, [sp, #0xa0]
10096c6d0:     	stp	xzr, xzr, [x20, #0x68]
10096c6d4:     	str	xzr, [x20, #0x60]
10096c6d8:     	mov	w28, #0x2c              ; =44
10096c6dc:     	b	0x10096c72c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x46c>
10096c6e0:     	ldr	x8, [x0, #0x8]
10096c6e4:     	ldr	x8, [x8, #0x30]
10096c6e8:     	blr	x8
10096c6ec:     	ldr	x8, [x20]
10096c6f0:     	subs	x8, x8, #0x1
10096c6f4:     	str	x8, [x20]
10096c6f8:     	b.ne	0x10096c4a8 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1e8>
10096c6fc:     	b	0x10096c498 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1d8>
10096c700:     	mov	x26, #0x0               ; =0
10096c704:     	mov	x27, #0x0               ; =0
10096c708:     	mov	x24, #0x0               ; =0
10096c70c:     	mov	x22, #0x0               ; =0
10096c710:     	ldr	q0, [x20, #0x60]
10096c714:     	str	q0, [sp, #0x90]
10096c718:     	ldr	x8, [x20, #0x70]
10096c71c:     	str	x8, [sp, #0xa0]
10096c720:     	stp	xzr, xzr, [x20, #0x68]
10096c724:     	str	xzr, [x20, #0x60]
10096c728:     	mov	w28, #0x2d              ; =45
10096c72c:     	ldr	x25, [sp, #0xa0]
10096c730:     	cbz	x25, 0x10096c768 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x4a8>
10096c734:     	ldr	x8, [x25, #0x18]
10096c738:     	cmp	x8, x21
10096c73c:     	b.eq	0x10096c7a8 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x4e8>
10096c740:     	mov	x0, x21
10096c744:     	mov	x1, x28
10096c748:     	bl	0x102443930 <_MAKE_TRACEBACK>
10096c74c:     	str	x25, [x0, #0x10]
10096c750:     	ldr	x8, [x25]
10096c754:     	add	x8, x8, #0x1
10096c758:     	str	x8, [x25]
10096c75c:     	ldr	x8, [sp, #0xa0]
10096c760:     	cbnz	x8, 0x10096c77c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x4bc>
10096c764:     	b	0x10096c7a4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x4e4>
10096c768:     	mov	x0, x21
10096c76c:     	mov	x1, x28
10096c770:     	bl	0x102443930 <_MAKE_TRACEBACK>
10096c774:     	ldr	x8, [sp, #0xa0]
10096c778:     	cbz	x8, 0x10096c7a4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x4e4>
10096c77c:     	ldr	x9, [x8]
10096c780:     	subs	x9, x9, #0x1
10096c784:     	str	x9, [x8]
10096c788:     	b.ne	0x10096c7a4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x4e4>
10096c78c:     	ldr	x9, [x8, #0x8]
10096c790:     	ldr	x9, [x9, #0x30]
10096c794:     	mov	x25, x0
10096c798:     	mov	x0, x8
10096c79c:     	blr	x9
10096c7a0:     	mov	x0, x25
10096c7a4:     	str	x0, [sp, #0xa0]
10096c7a8:     	stp	x27, x26, [sp, #0x20]
10096c7ac:     	stp	x22, x24, [sp, #0x10]
10096c7b0:     	stp	x19, x23, [sp]
10096c7b4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10096c7b8:     	add	x1, x1, #0xd69
10096c7bc:     	mov	x0, x21
10096c7c0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10096c7c4:     	adrp	x25, 0x10260b000 <__MergedGlobals.147+0xe18>
10096c7c8:     	ldr	x0, [x25, #0xd48]
10096c7cc:     	cmp	x21, x0
10096c7d0:     	b.ne	0x10096c7f4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x534>
10096c7d4:     	ldr	x8, [x0]
10096c7d8:     	subs	x8, x8, #0x1
10096c7dc:     	str	x8, [x0]
10096c7e0:     	b.ne	0x10096c7f0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x530>
10096c7e4:     	ldr	x8, [x0, #0x8]
10096c7e8:     	ldr	x8, [x8, #0x30]
10096c7ec:     	blr	x8
10096c7f0:     	str	xzr, [x25, #0xd48]
10096c7f4:     	ldr	x8, [x20, #0x38]
10096c7f8:     	ldr	x9, [x8, #0x8]
10096c7fc:     	ldp	x21, x9, [x9, #0x28]
10096c800:     	str	x9, [x8, #0x8]
10096c804:     	mov	w8, #-0x1               ; =-1
10096c808:     	str	w8, [x21, #0x40]
10096c80c:     	ldr	x0, [x21, #0x10]
10096c810:     	cbz	x0, 0x10096c828 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x568>
10096c814:     	str	xzr, [x21, #0x10]
10096c818:     	ldr	x8, [x0]
10096c81c:     	subs	x8, x8, #0x1
10096c820:     	str	x8, [x0]
10096c824:     	b.eq	0x10096ca08 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x748>
10096c828:     	ldr	x8, [x21]
10096c82c:     	subs	x8, x8, #0x1
10096c830:     	str	x8, [x21]
10096c834:     	b.ne	0x10096c848 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x588>
10096c838:     	ldr	x8, [x21, #0x8]
10096c83c:     	ldr	x8, [x8, #0x30]
10096c840:     	mov	x0, x21
10096c844:     	blr	x8
10096c848:     	str	xzr, [x21, #0x88]
10096c84c:     	ldr	q0, [sp, #0x90]
10096c850:     	str	q0, [sp, #0x50]
10096c854:     	ldr	x8, [sp, #0xa0]
10096c858:     	str	x8, [sp, #0x60]
10096c85c:     	stp	xzr, xzr, [sp, #0x90]
10096c860:     	str	xzr, [sp, #0xa0]
10096c864:     	cbz	x23, 0x10096c888 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x5c8>
10096c868:     	ldr	x8, [x23]
10096c86c:     	subs	x8, x8, #0x1
10096c870:     	str	x8, [x23]
10096c874:     	b.ne	0x10096c888 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x5c8>
10096c878:     	ldr	x8, [x23, #0x8]
10096c87c:     	ldr	x8, [x8, #0x30]
10096c880:     	mov	x0, x23
10096c884:     	blr	x8
10096c888:     	cbz	x22, 0x10096c8ac <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x5ec>
10096c88c:     	ldr	x8, [x22]
10096c890:     	subs	x8, x8, #0x1
10096c894:     	str	x8, [x22]
10096c898:     	b.ne	0x10096c8ac <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x5ec>
10096c89c:     	ldr	x8, [x22, #0x8]
10096c8a0:     	ldr	x8, [x8, #0x30]
10096c8a4:     	mov	x0, x22
10096c8a8:     	blr	x8
10096c8ac:     	cbz	x24, 0x10096c8d0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x610>
10096c8b0:     	ldr	x8, [x24]
10096c8b4:     	subs	x8, x8, #0x1
10096c8b8:     	str	x8, [x24]
10096c8bc:     	b.ne	0x10096c8d0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x610>
10096c8c0:     	ldr	x8, [x24, #0x8]
10096c8c4:     	ldr	x8, [x8, #0x30]
10096c8c8:     	mov	x0, x24
10096c8cc:     	blr	x8
10096c8d0:     	cbz	x27, 0x10096c8f4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x634>
10096c8d4:     	ldr	x8, [x27]
10096c8d8:     	subs	x8, x8, #0x1
10096c8dc:     	str	x8, [x27]
10096c8e0:     	b.ne	0x10096c8f4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x634>
10096c8e4:     	ldr	x8, [x27, #0x8]
10096c8e8:     	ldr	x8, [x8, #0x30]
10096c8ec:     	mov	x0, x27
10096c8f0:     	blr	x8
10096c8f4:     	cbz	x26, 0x10096c918 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x658>
10096c8f8:     	ldr	x8, [x26]
10096c8fc:     	subs	x8, x8, #0x1
10096c900:     	str	x8, [x26]
10096c904:     	b.ne	0x10096c918 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x658>
10096c908:     	ldr	x8, [x26, #0x8]
10096c90c:     	ldr	x8, [x8, #0x30]
10096c910:     	mov	x0, x26
10096c914:     	blr	x8
10096c918:     	ldr	q0, [sp, #0x50]
10096c91c:     	str	q0, [sp, #0x90]
10096c920:     	ldr	x8, [sp, #0x60]
10096c924:     	str	x8, [sp, #0xa0]
10096c928:     	ldr	x8, [x19]
10096c92c:     	subs	x8, x8, #0x1
10096c930:     	str	x8, [x19]
10096c934:     	b.ne	0x10096c948 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x688>
10096c938:     	ldr	x8, [x19, #0x8]
10096c93c:     	ldr	x8, [x8, #0x30]
10096c940:     	mov	x0, x19
10096c944:     	blr	x8
10096c948:     	ldr	x8, [sp, #0xa0]
10096c94c:     	ldp	x0, x21, [x20, #0x60]
10096c950:     	ldr	x19, [x20, #0x70]
10096c954:     	ldr	q0, [sp, #0x90]
10096c958:     	str	q0, [x20, #0x60]
10096c95c:     	str	x8, [x20, #0x70]
10096c960:     	cbz	x0, 0x10096c980 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x6c0>
10096c964:     	ldr	x8, [x0]
10096c968:     	subs	x8, x8, #0x1
10096c96c:     	str	x8, [x0]
10096c970:     	b.ne	0x10096c980 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x6c0>
10096c974:     	ldr	x8, [x0, #0x8]
10096c978:     	ldr	x8, [x8, #0x30]
10096c97c:     	blr	x8
10096c980:     	cbz	x21, 0x10096c9a4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x6e4>
10096c984:     	ldr	x8, [x21]
10096c988:     	subs	x8, x8, #0x1
10096c98c:     	str	x8, [x21]
10096c990:     	b.ne	0x10096c9a4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x6e4>
10096c994:     	ldr	x8, [x21, #0x8]
10096c998:     	ldr	x8, [x8, #0x30]
10096c99c:     	mov	x0, x21
10096c9a0:     	blr	x8
10096c9a4:     	mov	x22, #0x0               ; =0
10096c9a8:     	cbz	x19, 0x10096c9cc <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x70c>
10096c9ac:     	ldr	x8, [x19]
10096c9b0:     	subs	x8, x8, #0x1
10096c9b4:     	str	x8, [x19]
10096c9b8:     	b.ne	0x10096c9cc <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x70c>
10096c9bc:     	ldr	x8, [x19, #0x8]
10096c9c0:     	ldr	x8, [x8, #0x30]
10096c9c4:     	mov	x0, x19
10096c9c8:     	blr	x8
10096c9cc:     	ldur	x8, [x29, #-0x60]
10096c9d0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096c9d4:     	ldr	x9, [x9, #0x10]
10096c9d8:     	ldr	x9, [x9]
10096c9dc:     	cmp	x9, x8
10096c9e0:     	b.ne	0x10096d630 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1370>
10096c9e4:     	mov	x0, x22
10096c9e8:     	ldp	x29, x30, [sp, #0x130]
10096c9ec:     	ldp	x20, x19, [sp, #0x120]
10096c9f0:     	ldp	x22, x21, [sp, #0x110]
10096c9f4:     	ldp	x24, x23, [sp, #0x100]
10096c9f8:     	ldp	x26, x25, [sp, #0xf0]
10096c9fc:     	ldp	x28, x27, [sp, #0xe0]
10096ca00:     	add	sp, sp, #0x140
10096ca04:     	ret
10096ca08:     	ldr	x8, [x0, #0x8]
10096ca0c:     	ldr	x8, [x8, #0x30]
10096ca10:     	blr	x8
10096ca14:     	ldr	x8, [x21]
10096ca18:     	subs	x8, x8, #0x1
10096ca1c:     	str	x8, [x21]
10096ca20:     	b.ne	0x10096c848 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x588>
10096ca24:     	b	0x10096c838 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x578>
10096ca28:     	mov	x24, x0
10096ca2c:     	bl	0x1024a773c <_MAKE_ITERATOR>
10096ca30:     	mov	x25, x0
10096ca34:     	ldr	x8, [x24]
10096ca38:     	subs	x8, x8, #0x1
10096ca3c:     	str	x8, [x24]
10096ca40:     	b.ne	0x10096ca54 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x794>
10096ca44:     	ldr	x8, [x24, #0x8]
10096ca48:     	ldr	x8, [x8, #0x30]
10096ca4c:     	mov	x0, x24
10096ca50:     	blr	x8
10096ca54:     	cbz	x25, 0x10096c684 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x3c4>
10096ca58:     	mov	x26, #0x0               ; =0
10096ca5c:     	mov	x27, #0x0               ; =0
10096ca60:     	mov	x24, #0x0               ; =0
10096ca64:     	b	0x10096ca6c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x7ac>
10096ca68:     	cbnz	w28, 0x10096cc68 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x9a8>
10096ca6c:     	ldr	x8, [x25, #0x8]
10096ca70:     	ldr	x8, [x8, #0xe0]
10096ca74:     	cbz	x8, 0x10096d428 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1168>
10096ca78:     	mov	x28, x24
10096ca7c:     	mov	x0, x25
10096ca80:     	blr	x8
10096ca84:     	cbz	x0, 0x10096d2cc <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x100c>
10096ca88:     	mov	x24, x0
10096ca8c:     	cbz	x28, 0x10096cae0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x820>
10096ca90:     	ldr	x8, [x28]
10096ca94:     	subs	x8, x8, #0x1
10096ca98:     	str	x8, [x28]
10096ca9c:     	b.ne	0x10096cab0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x7f0>
10096caa0:     	ldr	x8, [x28, #0x8]
10096caa4:     	ldr	x8, [x8, #0x30]
10096caa8:     	mov	x0, x28
10096caac:     	blr	x8
10096cab0:     	ldr	x8, [x24]
10096cab4:     	add	x8, x8, #0x1
10096cab8:     	str	x8, [x24]
10096cabc:     	ldr	x8, [x28]
10096cac0:     	subs	x8, x8, #0x1
10096cac4:     	str	x8, [x28]
10096cac8:     	b.ne	0x10096caec <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x82c>
10096cacc:     	ldr	x8, [x28, #0x8]
10096cad0:     	ldr	x8, [x8, #0x30]
10096cad4:     	mov	x0, x28
10096cad8:     	blr	x8
10096cadc:     	b	0x10096caec <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x82c>
10096cae0:     	ldr	x8, [x24]
10096cae4:     	add	x8, x8, #0x1
10096cae8:     	str	x8, [x24]
10096caec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096caf0:     	ldr	x8, [x8, #0x3a0]
10096caf4:     	cmp	x24, x8
10096caf8:     	b.eq	0x10096cb78 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x8b8>
10096cafc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096cb00:     	ldr	x8, [x8, #0x380]
10096cb04:     	cmp	x24, x8
10096cb08:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096cb0c:     	ldr	x8, [x8, #0x388]
10096cb10:     	ccmp	x24, x8, #0x4, ne
10096cb14:     	b.eq	0x10096ca6c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x7ac>
10096cb18:     	ldr	x8, [x24, #0x8]
10096cb1c:     	ldr	x9, [x8, #0x60]
10096cb20:     	cbz	x9, 0x10096cb3c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x87c>
10096cb24:     	ldr	x9, [x9, #0x48]
10096cb28:     	cbz	x9, 0x10096cb3c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x87c>
10096cb2c:     	mov	x0, x24
10096cb30:     	blr	x9
10096cb34:     	sxtw	x0, w0
10096cb38:     	b	0x10096cb70 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x8b0>
10096cb3c:     	ldr	x9, [x8, #0x70]
10096cb40:     	cbz	x9, 0x10096cb58 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x898>
10096cb44:     	ldr	x9, [x9]
10096cb48:     	cbz	x9, 0x10096cb58 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x898>
10096cb4c:     	mov	x0, x24
10096cb50:     	blr	x9
10096cb54:     	b	0x10096cb70 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x8b0>
10096cb58:     	ldr	x8, [x8, #0x68]
10096cb5c:     	cbz	x8, 0x10096cb78 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x8b8>
10096cb60:     	ldr	x8, [x8]
10096cb64:     	cbz	x8, 0x10096cb78 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x8b8>
10096cb68:     	mov	x0, x24
10096cb6c:     	blr	x8
10096cb70:     	cmp	x0, #0x0
10096cb74:     	b.le	0x10096cc08 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x948>
10096cb78:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096cb7c:     	add	x8, x8, #0xf78
10096cb80:     	ldr	x2, [x8, #0x10]
10096cb84:     	mov	x0, x20
10096cb88:     	mov	x1, x24
10096cb8c:     	bl	0x100969c3c <_LOOKUP_SUBSCRIPT_CONST>
10096cb90:     	cbz	x0, 0x10096d2ac <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xfec>
10096cb94:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096cb98:     	ldr	x8, [x8, #0x3a0]
10096cb9c:     	cmp	x0, x8
10096cba0:     	b.eq	0x10096cc38 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x978>
10096cba4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096cba8:     	ldr	x8, [x8, #0x380]
10096cbac:     	cmp	x0, x8
10096cbb0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096cbb4:     	ldr	x8, [x8, #0x388]
10096cbb8:     	ccmp	x0, x8, #0x4, ne
10096cbbc:     	b.ne	0x10096cbc8 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x908>
10096cbc0:     	mov	w28, #0x0               ; =0
10096cbc4:     	b	0x10096cc48 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x988>
10096cbc8:     	ldr	x8, [x0, #0x8]
10096cbcc:     	ldr	x9, [x8, #0x60]
10096cbd0:     	cbz	x9, 0x10096cbec <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x92c>
10096cbd4:     	ldr	x9, [x9, #0x48]
10096cbd8:     	cbz	x9, 0x10096cbec <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x92c>
10096cbdc:     	str	x0, [sp, #0x48]
10096cbe0:     	blr	x9
10096cbe4:     	sxtw	x0, w0
10096cbe8:     	b	0x10096cc28 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x968>
10096cbec:     	ldr	x9, [x8, #0x70]
10096cbf0:     	cbz	x9, 0x10096cc10 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x950>
10096cbf4:     	ldr	x9, [x9]
10096cbf8:     	cbz	x9, 0x10096cc10 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x950>
10096cbfc:     	str	x0, [sp, #0x48]
10096cc00:     	blr	x9
10096cc04:     	b	0x10096cc28 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x968>
10096cc08:     	cbz	x0, 0x10096ca6c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x7ac>
10096cc0c:     	b	0x10096d2ac <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xfec>
10096cc10:     	ldr	x8, [x8, #0x68]
10096cc14:     	cbz	x8, 0x10096cc38 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x978>
10096cc18:     	ldr	x8, [x8]
10096cc1c:     	cbz	x8, 0x10096cc38 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x978>
10096cc20:     	str	x0, [sp, #0x48]
10096cc24:     	blr	x8
10096cc28:     	cmp	x0, #0x0
10096cc2c:     	b.le	0x10096cc40 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x980>
10096cc30:     	mov	w28, #0x1               ; =1
10096cc34:     	b	0x10096cc44 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x984>
10096cc38:     	mov	w28, #0x1               ; =1
10096cc3c:     	b	0x10096cc48 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x988>
10096cc40:     	csetm	w28, ne
10096cc44:     	ldr	x0, [sp, #0x48]
10096cc48:     	ldr	x8, [x0]
10096cc4c:     	subs	x8, x8, #0x1
10096cc50:     	str	x8, [x0]
10096cc54:     	b.ne	0x10096ca68 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x7a8>
10096cc58:     	ldr	x8, [x0, #0x8]
10096cc5c:     	ldr	x8, [x8, #0x30]
10096cc60:     	blr	x8
10096cc64:     	b	0x10096ca68 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x7a8>
10096cc68:     	cmn	w28, #0x1
10096cc6c:     	b.eq	0x10096d2ac <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xfec>
10096cc70:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096cc74:     	add	x8, x8, #0xf78
10096cc78:     	ldr	x2, [x8, #0x10]
10096cc7c:     	mov	x0, x20
10096cc80:     	mov	x1, x24
10096cc84:     	bl	0x100969c3c <_LOOKUP_SUBSCRIPT_CONST>
10096cc88:     	cbz	x0, 0x10096d394 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x10d4>
10096cc8c:     	mov	x28, x0
10096cc90:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096cc94:     	add	x8, x8, #0xf78
10096cc98:     	ldr	x2, [x8, #0x10]
10096cc9c:     	mov	x0, x20
10096cca0:     	mov	x1, x28
10096cca4:     	bl	0x100969c3c <_LOOKUP_SUBSCRIPT_CONST>
10096cca8:     	ldr	x8, [x28]
10096ccac:     	subs	x8, x8, #0x1
10096ccb0:     	str	x8, [x28]
10096ccb4:     	b.ne	0x10096ccd0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xa10>
10096ccb8:     	ldr	x8, [x28, #0x8]
10096ccbc:     	ldr	x8, [x8, #0x30]
10096ccc0:     	str	x0, [sp, #0x48]
10096ccc4:     	mov	x0, x28
10096ccc8:     	blr	x8
10096cccc:     	ldr	x0, [sp, #0x48]
10096ccd0:     	cbz	x0, 0x10096d394 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x10d4>
10096ccd4:     	mov	x28, x0
10096ccd8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096ccdc:     	ldr	x2, [x8, #0xe10]
10096cce0:     	mov	x0, x20
10096cce4:     	mov	x1, x28
10096cce8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096ccec:     	mov	x9, x0
10096ccf0:     	ldr	x8, [x28]
10096ccf4:     	subs	x8, x8, #0x1
10096ccf8:     	str	x8, [x28]
10096ccfc:     	b.ne	0x10096cd18 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xa58>
10096cd00:     	ldr	x8, [x28, #0x8]
10096cd04:     	ldr	x8, [x8, #0x30]
10096cd08:     	mov	x0, x28
10096cd0c:     	mov	x28, x9
10096cd10:     	blr	x8
10096cd14:     	mov	x9, x28
10096cd18:     	cbz	x9, 0x10096d394 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x10d4>
10096cd1c:     	mov	w8, #0x32               ; =50
10096cd20:     	str	w8, [x21, #0x28]
10096cd24:     	mov	x0, x20
10096cd28:     	mov	x28, x9
10096cd2c:     	mov	x1, x9
10096cd30:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10096cd34:     	mov	x9, x28
10096cd38:     	mov	x28, x0
10096cd3c:     	ldr	x8, [x9]
10096cd40:     	subs	x8, x8, #0x1
10096cd44:     	str	x8, [x9]
10096cd48:     	b.ne	0x10096cd5c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xa9c>
10096cd4c:     	ldr	x8, [x9, #0x8]
10096cd50:     	ldr	x8, [x8, #0x30]
10096cd54:     	mov	x0, x9
10096cd58:     	blr	x8
10096cd5c:     	cbz	x28, 0x10096d394 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x10d4>
10096cd60:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096cd64:     	ldr	x2, [x8, #0xe18]
10096cd68:     	mov	x0, x20
10096cd6c:     	mov	x1, x28
10096cd70:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096cd74:     	ldr	x8, [x28]
10096cd78:     	subs	x8, x8, #0x1
10096cd7c:     	str	x8, [x28]
10096cd80:     	b.ne	0x10096cd9c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xadc>
10096cd84:     	ldr	x8, [x28, #0x8]
10096cd88:     	ldr	x8, [x8, #0x30]
10096cd8c:     	str	x0, [sp, #0x48]
10096cd90:     	mov	x0, x28
10096cd94:     	blr	x8
10096cd98:     	ldr	x0, [sp, #0x48]
10096cd9c:     	cbz	x0, 0x10096d394 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x10d4>
10096cda0:     	mov	x28, x0
10096cda4:     	mov	w8, #0x32               ; =50
10096cda8:     	str	w8, [x21, #0x28]
10096cdac:     	mov	x0, x20
10096cdb0:     	mov	x1, x28
10096cdb4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10096cdb8:     	ldr	x8, [x28]
10096cdbc:     	subs	x8, x8, #0x1
10096cdc0:     	str	x8, [x28]
10096cdc4:     	b.ne	0x10096cde4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xb24>
10096cdc8:     	ldr	x8, [x28, #0x8]
10096cdcc:     	ldr	x8, [x8, #0x30]
10096cdd0:     	mov	x9, x28
10096cdd4:     	mov	x28, x0
10096cdd8:     	mov	x0, x9
10096cddc:     	blr	x8
10096cde0:     	mov	x0, x28
10096cde4:     	str	x0, [sp, #0x48]
10096cde8:     	cbz	x0, 0x10096d394 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x10d4>
10096cdec:     	cbz	x27, 0x10096ce10 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xb50>
10096cdf0:     	ldr	x8, [x27]
10096cdf4:     	subs	x8, x8, #0x1
10096cdf8:     	str	x8, [x27]
10096cdfc:     	b.ne	0x10096ce10 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xb50>
10096ce00:     	ldr	x8, [x27, #0x8]
10096ce04:     	ldr	x8, [x8, #0x30]
10096ce08:     	mov	x0, x27
10096ce0c:     	blr	x8
10096ce10:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096ce14:     	ldr	x0, [x8, #0xe20]
10096ce18:     	ldr	x27, [sp, #0x48]
10096ce1c:     	mov	x1, x27
10096ce20:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10096ce24:     	cbz	w0, 0x10096ca6c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x7ac>
10096ce28:     	str	x25, [sp, #0x30]
10096ce2c:     	cmn	w0, #0x1
10096ce30:     	b.eq	0x10096d4d0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1210>
10096ce34:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096ce38:     	ldr	x2, [x8, #0xe28]
10096ce3c:     	mov	x0, x20
10096ce40:     	mov	x1, x24
10096ce44:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
10096ce48:     	cbz	x0, 0x10096d4f0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1230>
10096ce4c:     	mov	x27, x0
10096ce50:     	bl	0x1024a773c <_MAKE_ITERATOR>
10096ce54:     	str	x0, [sp, #0x38]
10096ce58:     	ldr	x8, [x27]
10096ce5c:     	subs	x8, x8, #0x1
10096ce60:     	str	x8, [x27]
10096ce64:     	b.ne	0x10096ce78 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xbb8>
10096ce68:     	ldr	x8, [x27, #0x8]
10096ce6c:     	ldr	x8, [x8, #0x30]
10096ce70:     	mov	x0, x27
10096ce74:     	blr	x8
10096ce78:     	ldr	x8, [sp, #0x38]
10096ce7c:     	cbz	x8, 0x10096d4f0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1230>
10096ce80:     	mov	x27, #0x0               ; =0
10096ce84:     	b	0x10096ce98 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xbd8>
10096ce88:     	ldr	x1, [x20, #0x90]
10096ce8c:     	ldr	x26, [sp, #0x40]
10096ce90:     	mov	x27, x26
10096ce94:     	cbnz	x1, 0x10096d6b8 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x13f8>
10096ce98:     	ldr	x0, [sp, #0x38]
10096ce9c:     	ldr	x8, [x0, #0x8]
10096cea0:     	ldr	x8, [x8, #0xe0]
10096cea4:     	cbz	x8, 0x10096d230 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xf70>
10096cea8:     	blr	x8
10096ceac:     	str	x0, [sp, #0x40]
10096ceb0:     	cbz	x0, 0x10096d240 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xf80>
10096ceb4:     	cbz	x27, 0x10096ced8 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xc18>
10096ceb8:     	ldr	x8, [x27]
10096cebc:     	subs	x8, x8, #0x1
10096cec0:     	str	x8, [x27]
10096cec4:     	b.ne	0x10096ced8 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xc18>
10096cec8:     	ldr	x8, [x27, #0x8]
10096cecc:     	ldr	x8, [x8, #0x30]
10096ced0:     	mov	x0, x27
10096ced4:     	blr	x8
10096ced8:     	ldr	x9, [sp, #0x40]
10096cedc:     	ldr	x8, [x9]
10096cee0:     	add	x8, x8, #0x1
10096cee4:     	str	x8, [x9]
10096cee8:     	cbz	x26, 0x10096cf0c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xc4c>
10096ceec:     	ldr	x8, [x26]
10096cef0:     	subs	x8, x8, #0x1
10096cef4:     	str	x8, [x26]
10096cef8:     	b.ne	0x10096cf0c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xc4c>
10096cefc:     	ldr	x8, [x26, #0x8]
10096cf00:     	ldr	x8, [x8, #0x30]
10096cf04:     	mov	x0, x26
10096cf08:     	blr	x8
10096cf0c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096cf10:     	ldr	x8, [x8, #0x3a0]
10096cf14:     	ldr	x9, [sp, #0x40]
10096cf18:     	cmp	x9, x8
10096cf1c:     	b.eq	0x10096cfa4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xce4>
10096cf20:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096cf24:     	ldr	x8, [x8, #0x380]
10096cf28:     	ldr	x9, [sp, #0x40]
10096cf2c:     	cmp	x9, x8
10096cf30:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096cf34:     	ldr	x8, [x8, #0x388]
10096cf38:     	ccmp	x9, x8, #0x4, ne
10096cf3c:     	b.eq	0x10096d1e4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xf24>
10096cf40:     	ldr	x8, [sp, #0x40]
10096cf44:     	ldr	x8, [x8, #0x8]
10096cf48:     	ldr	x9, [x8, #0x60]
10096cf4c:     	cbz	x9, 0x10096cf68 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xca8>
10096cf50:     	ldr	x9, [x9, #0x48]
10096cf54:     	cbz	x9, 0x10096cf68 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xca8>
10096cf58:     	ldr	x0, [sp, #0x40]
10096cf5c:     	blr	x9
10096cf60:     	sxtw	x0, w0
10096cf64:     	b	0x10096cf9c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xcdc>
10096cf68:     	ldr	x9, [x8, #0x70]
10096cf6c:     	cbz	x9, 0x10096cf84 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xcc4>
10096cf70:     	ldr	x9, [x9]
10096cf74:     	cbz	x9, 0x10096cf84 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xcc4>
10096cf78:     	ldr	x0, [sp, #0x40]
10096cf7c:     	blr	x9
10096cf80:     	b	0x10096cf9c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xcdc>
10096cf84:     	ldr	x8, [x8, #0x68]
10096cf88:     	cbz	x8, 0x10096cfa4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xce4>
10096cf8c:     	ldr	x8, [x8]
10096cf90:     	cbz	x8, 0x10096cfa4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xce4>
10096cf94:     	ldr	x0, [sp, #0x40]
10096cf98:     	blr	x8
10096cf9c:     	cmp	x0, #0x0
10096cfa0:     	b.le	0x10096d188 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xec8>
10096cfa4:     	bl	0x10096db04 <_module_var_accessor_backend$services$custom_provider_image_catalog$re>
10096cfa8:     	cbz	x0, 0x10096d768 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x14a8>
10096cfac:     	mov	x1, x0
10096cfb0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096cfb4:     	ldr	x2, [x8, #0xe38]
10096cfb8:     	mov	x0, x20
10096cfbc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096cfc0:     	cbz	x0, 0x10096d510 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1250>
10096cfc4:     	mov	x27, x0
10096cfc8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096cfcc:     	ldr	x25, [x8, #0xe40]
10096cfd0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096cfd4:     	add	x8, x8, #0xf78
10096cfd8:     	ldr	x2, [x8, #0x10]
10096cfdc:     	mov	x0, x20
10096cfe0:     	ldr	x1, [sp, #0x40]
10096cfe4:     	bl	0x100969c3c <_LOOKUP_SUBSCRIPT_CONST>
10096cfe8:     	cbz	x0, 0x10096d530 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1270>
10096cfec:     	mov	x28, x0
10096cff0:     	mov	w8, #0x36               ; =54
10096cff4:     	str	w8, [x21, #0x28]
10096cff8:     	stp	x25, x0, [x29, #-0x80]
10096cffc:     	sub	x2, x29, #0x80
10096d000:     	mov	x0, x20
10096d004:     	mov	x1, x27
10096d008:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10096d00c:     	mov	x26, x0
10096d010:     	ldr	x8, [x27]
10096d014:     	subs	x8, x8, #0x1
10096d018:     	str	x8, [x27]
10096d01c:     	b.eq	0x10096d038 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xd78>
10096d020:     	ldr	x8, [x28]
10096d024:     	subs	x8, x8, #0x1
10096d028:     	str	x8, [x28]
10096d02c:     	b.eq	0x10096d058 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xd98>
10096d030:     	cbnz	x26, 0x10096d06c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xdac>
10096d034:     	b	0x10096d510 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1250>
10096d038:     	ldr	x8, [x27, #0x8]
10096d03c:     	ldr	x8, [x8, #0x30]
10096d040:     	mov	x0, x27
10096d044:     	blr	x8
10096d048:     	ldr	x8, [x28]
10096d04c:     	subs	x8, x8, #0x1
10096d050:     	str	x8, [x28]
10096d054:     	b.ne	0x10096d030 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xd70>
10096d058:     	ldr	x8, [x28, #0x8]
10096d05c:     	ldr	x8, [x8, #0x30]
10096d060:     	mov	x0, x28
10096d064:     	blr	x8
10096d068:     	cbz	x26, 0x10096d510 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1250>
10096d06c:     	mov	x0, x26
10096d070:     	bl	0x100969b7c <_CHECK_IF_TRUE>
10096d074:     	cmn	w0, #0x1
10096d078:     	b.eq	0x10096d568 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x12a8>
10096d07c:     	mov	x27, x0
10096d080:     	ldr	x8, [x26]
10096d084:     	subs	x8, x8, #0x1
10096d088:     	str	x8, [x26]
10096d08c:     	b.ne	0x10096d0a0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xde0>
10096d090:     	ldr	x8, [x26, #0x8]
10096d094:     	ldr	x8, [x8, #0x30]
10096d098:     	mov	x0, x26
10096d09c:     	blr	x8
10096d0a0:     	cbz	w27, 0x10096d1e4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xf24>
10096d0a4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096d0a8:     	add	x8, x8, #0xf78
10096d0ac:     	ldr	x2, [x8, #0x10]
10096d0b0:     	mov	x0, x20
10096d0b4:     	ldr	x1, [sp, #0x40]
10096d0b8:     	bl	0x100969c3c <_LOOKUP_SUBSCRIPT_CONST>
10096d0bc:     	cbz	x0, 0x10096d510 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1250>
10096d0c0:     	mov	x27, x0
10096d0c4:     	cbz	x22, 0x10096d598 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x12d8>
10096d0c8:     	mov	x0, x22
10096d0cc:     	mov	x1, x27
10096d0d0:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10096d0d4:     	mov	x26, x0
10096d0d8:     	ldr	x8, [x27]
10096d0dc:     	subs	x8, x8, #0x1
10096d0e0:     	str	x8, [x27]
10096d0e4:     	b.ne	0x10096d0f8 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xe38>
10096d0e8:     	ldr	x8, [x27, #0x8]
10096d0ec:     	ldr	x8, [x8, #0x30]
10096d0f0:     	mov	x0, x27
10096d0f4:     	blr	x8
10096d0f8:     	cbz	w26, 0x10096d108 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xe48>
10096d0fc:     	cmn	w26, #0x1
10096d100:     	b.ne	0x10096d1e4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xf24>
10096d104:     	b	0x10096d510 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1250>
10096d108:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096d10c:     	ldr	x2, [x8, #0xdf0]
10096d110:     	mov	x0, x20
10096d114:     	mov	x1, x22
10096d118:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096d11c:     	cbz	x0, 0x10096d610 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1350>
10096d120:     	mov	x26, x0
10096d124:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096d128:     	add	x8, x8, #0xf78
10096d12c:     	ldr	x2, [x8, #0x10]
10096d130:     	mov	x0, x20
10096d134:     	ldr	x1, [sp, #0x40]
10096d138:     	bl	0x100969c3c <_LOOKUP_SUBSCRIPT_CONST>
10096d13c:     	cbz	x0, 0x10096d64c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x138c>
10096d140:     	mov	x28, x0
10096d144:     	mov	w8, #0x37               ; =55
10096d148:     	str	w8, [x21, #0x28]
10096d14c:     	mov	x0, x20
10096d150:     	mov	x1, x26
10096d154:     	mov	x2, x28
10096d158:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10096d15c:     	mov	x27, x0
10096d160:     	ldr	x8, [x26]
10096d164:     	subs	x8, x8, #0x1
10096d168:     	str	x8, [x26]
10096d16c:     	b.eq	0x10096d190 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xed0>
10096d170:     	ldr	x8, [x28]
10096d174:     	subs	x8, x8, #0x1
10096d178:     	str	x8, [x28]
10096d17c:     	b.eq	0x10096d1b0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xef0>
10096d180:     	cbnz	x27, 0x10096d1c4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xf04>
10096d184:     	b	0x10096d610 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1350>
10096d188:     	cbz	x0, 0x10096d1e4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xf24>
10096d18c:     	b	0x10096d510 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1250>
10096d190:     	ldr	x8, [x26, #0x8]
10096d194:     	ldr	x8, [x8, #0x30]
10096d198:     	mov	x0, x26
10096d19c:     	blr	x8
10096d1a0:     	ldr	x8, [x28]
10096d1a4:     	subs	x8, x8, #0x1
10096d1a8:     	str	x8, [x28]
10096d1ac:     	b.ne	0x10096d180 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xec0>
10096d1b0:     	ldr	x8, [x28, #0x8]
10096d1b4:     	ldr	x8, [x8, #0x30]
10096d1b8:     	mov	x0, x28
10096d1bc:     	blr	x8
10096d1c0:     	cbz	x27, 0x10096d610 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1350>
10096d1c4:     	ldr	x8, [x27]
10096d1c8:     	subs	x8, x8, #0x1
10096d1cc:     	str	x8, [x27]
10096d1d0:     	b.ne	0x10096d1e4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xf24>
10096d1d4:     	ldr	x8, [x27, #0x8]
10096d1d8:     	ldr	x8, [x8, #0x30]
10096d1dc:     	mov	x0, x27
10096d1e0:     	blr	x8
10096d1e4:     	ldr	x26, [x20, #0x10]
10096d1e8:     	ldr	x8, [x26, #0x28]
10096d1ec:     	add	x8, x8, #0x160
10096d1f0:     	ldar	w8, [x8]
10096d1f4:     	cbnz	w8, 0x10096d204 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xf44>
10096d1f8:     	add	x8, x26, #0x78
10096d1fc:     	ldar	w8, [x8]
10096d200:     	cbz	w8, 0x10096d214 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xf54>
10096d204:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
10096d208:     	tbz	w0, #0x1f, 0x10096d214 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xf54>
10096d20c:     	ldur	x8, [x20, #0x60]
10096d210:     	cbnz	x8, 0x10096d6c8 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1408>
10096d214:     	add	x8, x26, #0x68
10096d218:     	ldar	w8, [x8]
10096d21c:     	cbz	w8, 0x10096ce88 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xbc8>
10096d220:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
10096d224:     	mov	x0, x20
10096d228:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
10096d22c:     	b	0x10096ce88 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xbc8>
10096d230:     	mov	x1, x0
10096d234:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10096d238:     	add	x0, x0, #0x9c7
10096d23c:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10096d240:     	mov	x0, x20
10096d244:     	bl	0x10096d784 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10096d248:     	tbz	w0, #0x0, 0x10096d694 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x13d4>
10096d24c:     	cbz	x27, 0x10096d270 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xfb0>
10096d250:     	ldr	x8, [x27]
10096d254:     	subs	x8, x8, #0x1
10096d258:     	str	x8, [x27]
10096d25c:     	b.ne	0x10096d270 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xfb0>
10096d260:     	ldr	x8, [x27, #0x8]
10096d264:     	ldr	x8, [x8, #0x30]
10096d268:     	mov	x0, x27
10096d26c:     	blr	x8
10096d270:     	ldr	x9, [sp, #0x38]
10096d274:     	ldr	x8, [x9]
10096d278:     	subs	x8, x8, #0x1
10096d27c:     	str	x8, [x9]
10096d280:     	b.ne	0x10096d294 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0xfd4>
10096d284:     	ldr	x0, [sp, #0x38]
10096d288:     	ldr	x8, [x0, #0x8]
10096d28c:     	ldr	x8, [x8, #0x30]
10096d290:     	blr	x8
10096d294:     	mov	x0, x20
10096d298:     	bl	0x10096dc28 <_CONSIDER_THREADING>
10096d29c:     	ldr	x25, [sp, #0x30]
10096d2a0:     	ldr	x27, [sp, #0x48]
10096d2a4:     	cbnz	w0, 0x10096ca6c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x7ac>
10096d2a8:     	b	0x10096d444 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1184>
10096d2ac:     	ldr	q0, [x20, #0x60]
10096d2b0:     	str	q0, [sp, #0x90]
10096d2b4:     	ldr	x8, [x20, #0x70]
10096d2b8:     	str	x8, [sp, #0xa0]
10096d2bc:     	stp	xzr, xzr, [x20, #0x68]
10096d2c0:     	stur	xzr, [x20, #0x60]
10096d2c4:     	mov	w28, #0x30              ; =48
10096d2c8:     	b	0x10096d460 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x11a0>
10096d2cc:     	mov	x24, x28
10096d2d0:     	mov	x0, x20
10096d2d4:     	bl	0x10096d784 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10096d2d8:     	tbz	w0, #0x0, 0x10096d444 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1184>
10096d2dc:     	cbz	x24, 0x10096d300 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1040>
10096d2e0:     	ldr	x8, [x24]
10096d2e4:     	subs	x8, x8, #0x1
10096d2e8:     	str	x8, [x24]
10096d2ec:     	b.ne	0x10096d300 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1040>
10096d2f0:     	ldr	x8, [x24, #0x8]
10096d2f4:     	ldr	x8, [x8, #0x30]
10096d2f8:     	mov	x0, x24
10096d2fc:     	blr	x8
10096d300:     	ldr	x8, [x25]
10096d304:     	subs	x8, x8, #0x1
10096d308:     	str	x8, [x25]
10096d30c:     	b.ne	0x10096d320 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1060>
10096d310:     	ldr	x8, [x25, #0x8]
10096d314:     	ldr	x8, [x8, #0x30]
10096d318:     	mov	x0, x25
10096d31c:     	blr	x8
10096d320:     	cbz	x22, 0x10096d338 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1078>
10096d324:     	ldr	x8, [x22]
10096d328:     	add	x8, x8, #0x1
10096d32c:     	str	x8, [x22]
10096d330:     	mov	x21, x22
10096d334:     	b	0x10096c454 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x194>
10096d338:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096d33c:     	ldr	x2, [x8, #0xe48]
10096d340:     	add	x1, sp, #0x90
10096d344:     	mov	x0, x20
10096d348:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10096d34c:     	ldr	x8, [sp, #0x90]
10096d350:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096d354:     	ldr	x9, [x9, #0x388]
10096d358:     	cmp	x8, x9
10096d35c:     	b.eq	0x10096d37c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x10bc>
10096d360:     	cbz	x8, 0x10096d37c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x10bc>
10096d364:     	add	x8, sp, #0x90
10096d368:     	add	x1, sp, #0x90
10096d36c:     	orr	x2, x8, #0x8
10096d370:     	add	x3, x8, #0x10
10096d374:     	mov	x0, x20
10096d378:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10096d37c:     	ldr	x1, [sp, #0x98]
10096d380:     	ldr	x0, [x20, #0x140]
10096d384:     	bl	0x10096aad8 <_CHAIN_EXCEPTION>
10096d388:     	mov	x22, #0x0               ; =0
10096d38c:     	mov	w28, #0x38              ; =56
10096d390:     	b	0x10096c72c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x46c>
10096d394:     	ldr	q0, [x20, #0x60]
10096d398:     	str	q0, [sp, #0x90]
10096d39c:     	ldr	x8, [x20, #0x70]
10096d3a0:     	str	x8, [sp, #0xa0]
10096d3a4:     	stp	xzr, xzr, [x20, #0x68]
10096d3a8:     	stur	xzr, [x20, #0x60]
10096d3ac:     	mov	w28, #0x32              ; =50
10096d3b0:     	b	0x10096d460 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x11a0>
10096d3b4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096d3b8:     	ldr	x1, [x8, #0xe00]
10096d3bc:     	bl	0x100969890 <_GET_STRING_DICT_VALUE>
10096d3c0:     	mov	x1, x0
10096d3c4:     	b	0x10096d3f0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1130>
10096d3c8:     	adrp	x24, 0x10260b000 <__MergedGlobals.147+0xe18>
10096d3cc:     	add	x24, x24, #0xd50
10096d3d0:     	ldr	x1, [x24, #0xb0]
10096d3d4:     	ldr	x2, [x1, #0x18]
10096d3d8:     	mov	x0, x22
10096d3dc:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10096d3e0:     	str	x0, [x24]
10096d3e4:     	tbnz	x0, #0x3f, 0x10096d3f4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1134>
10096d3e8:     	add	x8, x23, x0, lsl #4
10096d3ec:     	ldr	x1, [x8, #0x8]
10096d3f0:     	cbnz	x1, 0x10096c604 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x344>
10096d3f4:     	add	x1, sp, #0x90
10096d3f8:     	sub	x2, x29, #0x80
10096d3fc:     	mov	x0, x20
10096d400:     	bl	0x1024a7a94 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models.cold.1>
10096d404:     	tbz	w0, #0x0, 0x10096d420 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1160>
10096d408:     	mov	x26, #0x0               ; =0
10096d40c:     	mov	x27, #0x0               ; =0
10096d410:     	mov	x24, #0x0               ; =0
10096d414:     	mov	x22, #0x0               ; =0
10096d418:     	mov	x23, #0x0               ; =0
10096d41c:     	b	0x10096c6d8 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x418>
10096d420:     	ldur	x1, [x29, #-0x80]
10096d424:     	b	0x10096c604 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x344>
10096d428:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10096d42c:     	add	x0, x0, #0x9c7
10096d430:     	mov	x1, x25
10096d434:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10096d438:     	mov	x0, x20
10096d43c:     	bl	0x10096d784 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10096d440:     	tbnz	w0, #0x0, 0x10096d2dc <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x101c>
10096d444:     	ldr	q0, [x20, #0x60]
10096d448:     	str	q0, [sp, #0x90]
10096d44c:     	ldr	x8, [x20, #0x70]
10096d450:     	str	x8, [sp, #0xa0]
10096d454:     	stp	xzr, xzr, [x20, #0x68]
10096d458:     	stur	xzr, [x20, #0x60]
10096d45c:     	mov	w28, #0x2f              ; =47
10096d460:     	ldr	q0, [sp, #0x90]
10096d464:     	str	q0, [sp, #0x70]
10096d468:     	ldr	x8, [sp, #0xa0]
10096d46c:     	str	x8, [sp, #0x80]
10096d470:     	stp	xzr, xzr, [sp, #0x98]
10096d474:     	str	xzr, [sp, #0x90]
10096d478:     	cbz	x24, 0x10096d49c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x11dc>
10096d47c:     	ldr	x8, [x24]
10096d480:     	subs	x8, x8, #0x1
10096d484:     	str	x8, [x24]
10096d488:     	b.ne	0x10096d49c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x11dc>
10096d48c:     	ldr	x8, [x24, #0x8]
10096d490:     	ldr	x8, [x8, #0x30]
10096d494:     	mov	x0, x24
10096d498:     	blr	x8
10096d49c:     	ldr	x8, [x25]
10096d4a0:     	subs	x8, x8, #0x1
10096d4a4:     	str	x8, [x25]
10096d4a8:     	b.ne	0x10096d4bc <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x11fc>
10096d4ac:     	ldr	x8, [x25, #0x8]
10096d4b0:     	ldr	x8, [x8, #0x30]
10096d4b4:     	mov	x0, x25
10096d4b8:     	blr	x8
10096d4bc:     	ldr	q0, [sp, #0x70]
10096d4c0:     	str	q0, [sp, #0x90]
10096d4c4:     	ldr	x8, [sp, #0x80]
10096d4c8:     	str	x8, [sp, #0xa0]
10096d4cc:     	b	0x10096c72c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x46c>
10096d4d0:     	ldr	q0, [x20, #0x60]
10096d4d4:     	str	q0, [sp, #0x90]
10096d4d8:     	ldr	x8, [x20, #0x70]
10096d4dc:     	str	x8, [sp, #0xa0]
10096d4e0:     	stp	xzr, xzr, [x20, #0x68]
10096d4e4:     	stur	xzr, [x20, #0x60]
10096d4e8:     	mov	w28, #0x33              ; =51
10096d4ec:     	b	0x10096d75c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x149c>
10096d4f0:     	ldr	q0, [x20, #0x60]
10096d4f4:     	str	q0, [sp, #0x90]
10096d4f8:     	ldr	x8, [x20, #0x70]
10096d4fc:     	str	x8, [sp, #0xa0]
10096d500:     	stp	xzr, xzr, [x20, #0x68]
10096d504:     	stur	xzr, [x20, #0x60]
10096d508:     	mov	w28, #0x35              ; =53
10096d50c:     	b	0x10096d75c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x149c>
10096d510:     	ldr	q0, [x20, #0x60]
10096d514:     	str	q0, [sp, #0x90]
10096d518:     	ldr	x8, [x20, #0x70]
10096d51c:     	str	x8, [sp, #0xa0]
10096d520:     	stp	xzr, xzr, [x20, #0x68]
10096d524:     	stur	xzr, [x20, #0x60]
10096d528:     	mov	w28, #0x36              ; =54
10096d52c:     	b	0x10096d6e0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1420>
10096d530:     	ldr	q0, [x20, #0x60]
10096d534:     	str	q0, [sp, #0x90]
10096d538:     	ldr	x8, [x20, #0x70]
10096d53c:     	str	x8, [sp, #0xa0]
10096d540:     	stp	xzr, xzr, [x20, #0x68]
10096d544:     	stur	xzr, [x20, #0x60]
10096d548:     	ldr	x8, [x27]
10096d54c:     	subs	x8, x8, #0x1
10096d550:     	str	x8, [x27]
10096d554:     	b.ne	0x10096d590 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x12d0>
10096d558:     	ldr	x8, [x27, #0x8]
10096d55c:     	ldr	x8, [x8, #0x30]
10096d560:     	mov	x0, x27
10096d564:     	b	0x10096d640 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1380>
10096d568:     	ldr	q0, [x20, #0x60]
10096d56c:     	str	q0, [sp, #0x90]
10096d570:     	ldr	x8, [x20, #0x70]
10096d574:     	str	x8, [sp, #0xa0]
10096d578:     	stp	xzr, xzr, [x20, #0x68]
10096d57c:     	stur	xzr, [x20, #0x60]
10096d580:     	ldr	x8, [x26]
10096d584:     	subs	x8, x8, #0x1
10096d588:     	str	x8, [x26]
10096d58c:     	b.eq	0x10096d634 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1374>
10096d590:     	mov	w28, #0x36              ; =54
10096d594:     	b	0x10096d6e0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1420>
10096d598:     	ldr	x8, [x27]
10096d59c:     	subs	x8, x8, #0x1
10096d5a0:     	str	x8, [x27]
10096d5a4:     	b.ne	0x10096d5b8 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x12f8>
10096d5a8:     	ldr	x8, [x27, #0x8]
10096d5ac:     	ldr	x8, [x8, #0x30]
10096d5b0:     	mov	x0, x27
10096d5b4:     	blr	x8
10096d5b8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096d5bc:     	ldr	x2, [x8, #0xe48]
10096d5c0:     	add	x1, sp, #0x90
10096d5c4:     	mov	x0, x20
10096d5c8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10096d5cc:     	ldr	x8, [sp, #0x90]
10096d5d0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096d5d4:     	ldr	x9, [x9, #0x388]
10096d5d8:     	cmp	x8, x9
10096d5dc:     	b.eq	0x10096d5fc <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x133c>
10096d5e0:     	cbz	x8, 0x10096d5fc <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x133c>
10096d5e4:     	add	x8, sp, #0x90
10096d5e8:     	add	x1, sp, #0x90
10096d5ec:     	orr	x2, x8, #0x8
10096d5f0:     	add	x3, x8, #0x10
10096d5f4:     	mov	x0, x20
10096d5f8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10096d5fc:     	ldr	x1, [sp, #0x98]
10096d600:     	ldr	x0, [x20, #0x140]
10096d604:     	bl	0x10096aad8 <_CHAIN_EXCEPTION>
10096d608:     	mov	w28, #0x36              ; =54
10096d60c:     	b	0x10096d6e0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1420>
10096d610:     	ldr	q0, [x20, #0x60]
10096d614:     	str	q0, [sp, #0x90]
10096d618:     	ldr	x8, [x20, #0x70]
10096d61c:     	str	x8, [sp, #0xa0]
10096d620:     	stp	xzr, xzr, [x20, #0x68]
10096d624:     	stur	xzr, [x20, #0x60]
10096d628:     	mov	w28, #0x37              ; =55
10096d62c:     	b	0x10096d6e0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1420>
10096d630:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10096d634:     	ldr	x8, [x26, #0x8]
10096d638:     	ldr	x8, [x8, #0x30]
10096d63c:     	mov	x0, x26
10096d640:     	blr	x8
10096d644:     	mov	w28, #0x36              ; =54
10096d648:     	b	0x10096d6e0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1420>
10096d64c:     	ldr	q0, [x20, #0x60]
10096d650:     	str	q0, [sp, #0x90]
10096d654:     	ldr	x8, [x20, #0x70]
10096d658:     	str	x8, [sp, #0xa0]
10096d65c:     	stp	xzr, xzr, [x20, #0x68]
10096d660:     	stur	xzr, [x20, #0x60]
10096d664:     	ldr	x8, [x26]
10096d668:     	subs	x8, x8, #0x1
10096d66c:     	str	x8, [x26]
10096d670:     	b.eq	0x10096d67c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x13bc>
10096d674:     	mov	w28, #0x37              ; =55
10096d678:     	b	0x10096d6e0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1420>
10096d67c:     	ldr	x8, [x26, #0x8]
10096d680:     	ldr	x8, [x8, #0x30]
10096d684:     	mov	x0, x26
10096d688:     	blr	x8
10096d68c:     	mov	w28, #0x37              ; =55
10096d690:     	b	0x10096d6e0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1420>
10096d694:     	ldr	q0, [x20, #0x60]
10096d698:     	str	q0, [sp, #0x90]
10096d69c:     	ldr	x8, [x20, #0x70]
10096d6a0:     	str	x8, [sp, #0xa0]
10096d6a4:     	stp	xzr, xzr, [x20, #0x68]
10096d6a8:     	stur	xzr, [x20, #0x60]
10096d6ac:     	mov	w28, #0x35              ; =53
10096d6b0:     	str	x27, [sp, #0x40]
10096d6b4:     	b	0x10096d6e4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1424>
10096d6b8:     	str	xzr, [x20, #0x90]
10096d6bc:     	mov	x0, x20
10096d6c0:     	bl	0x10096dd04 <_SET_CURRENT_EXCEPTION_TYPE0>
10096d6c4:     	ldr	x8, [x20, #0x60]
10096d6c8:     	str	x8, [sp, #0x90]
10096d6cc:     	ldur	q0, [x20, #0x68]
10096d6d0:     	stur	q0, [sp, #0x98]
10096d6d4:     	stp	xzr, xzr, [x20, #0x60]
10096d6d8:     	stur	xzr, [x20, #0x70]
10096d6dc:     	mov	w28, #0x35              ; =53
10096d6e0:     	ldr	x26, [sp, #0x40]
10096d6e4:     	ldr	q0, [sp, #0x90]
10096d6e8:     	stur	q0, [x29, #-0x80]
10096d6ec:     	ldr	x8, [sp, #0xa0]
10096d6f0:     	stur	x8, [x29, #-0x70]
10096d6f4:     	stp	xzr, xzr, [sp, #0x98]
10096d6f8:     	str	xzr, [sp, #0x90]
10096d6fc:     	ldr	x8, [sp, #0x40]
10096d700:     	cbz	x8, 0x10096d728 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1468>
10096d704:     	ldr	x9, [sp, #0x40]
10096d708:     	ldr	x8, [x9]
10096d70c:     	subs	x8, x8, #0x1
10096d710:     	str	x8, [x9]
10096d714:     	b.ne	0x10096d728 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1468>
10096d718:     	ldr	x0, [sp, #0x40]
10096d71c:     	ldr	x8, [x0, #0x8]
10096d720:     	ldr	x8, [x8, #0x30]
10096d724:     	blr	x8
10096d728:     	ldr	x9, [sp, #0x38]
10096d72c:     	ldr	x8, [x9]
10096d730:     	subs	x8, x8, #0x1
10096d734:     	str	x8, [x9]
10096d738:     	b.ne	0x10096d74c <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x148c>
10096d73c:     	ldr	x0, [sp, #0x38]
10096d740:     	ldr	x8, [x0, #0x8]
10096d744:     	ldr	x8, [x8, #0x30]
10096d748:     	blr	x8
10096d74c:     	ldur	q0, [x29, #-0x80]
10096d750:     	str	q0, [sp, #0x90]
10096d754:     	ldur	x8, [x29, #-0x70]
10096d758:     	str	x8, [sp, #0xa0]
10096d75c:     	ldr	x25, [sp, #0x30]
10096d760:     	ldr	x27, [sp, #0x48]
10096d764:     	b	0x10096d460 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x11a0>
10096d768:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096d76c:     	ldr	x2, [x8, #0xe30]
10096d770:     	add	x1, sp, #0x90
10096d774:     	mov	x0, x20
10096d778:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10096d77c:     	mov	w28, #0x36              ; =54
10096d780:     	b	0x10096d6e0 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models+0x1420>

000000010096ddb4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities>:
10096ddb4:     	sub	sp, sp, #0x1c0
10096ddb8:     	stp	x28, x27, [sp, #0x160]
10096ddbc:     	stp	x26, x25, [sp, #0x170]
10096ddc0:     	stp	x24, x23, [sp, #0x180]
10096ddc4:     	stp	x22, x21, [sp, #0x190]
10096ddc8:     	stp	x20, x19, [sp, #0x1a0]
10096ddcc:     	stp	x29, x30, [sp, #0x1b0]
10096ddd0:     	add	x29, sp, #0x1b0
10096ddd4:     	mov	x21, x0
10096ddd8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096dddc:     	ldr	x8, [x8, #0x10]
10096dde0:     	ldr	x8, [x8]
10096dde4:     	stur	x8, [x29, #-0x60]
10096dde8:     	ldr	x19, [x2]
10096ddec:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
10096ddf0:     	mov	x22, x0
10096ddf4:     	stp	xzr, xzr, [x29, #-0xa0]
10096ddf8:     	stur	xzr, [x29, #-0x90]
10096ddfc:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096de00:     	ldr	x24, [x8, #0xd60]
10096de04:     	cbz	x24, 0x10096de44 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x90>
10096de08:     	ldr	x8, [x24]
10096de0c:     	cmp	x8, #0x2
10096de10:     	b.lt	0x10096de20 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x6c>
10096de14:     	sub	x8, x8, #0x1
10096de18:     	str	x8, [x24]
10096de1c:     	b	0x10096de44 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x90>
10096de20:     	ldr	x9, [x24, #0x10]
10096de24:     	cbz	x9, 0x10096de6c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xb8>
10096de28:     	subs	x8, x8, #0x1
10096de2c:     	str	x8, [x24]
10096de30:     	b.ne	0x10096de44 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x90>
10096de34:     	ldr	x8, [x24, #0x8]
10096de38:     	ldr	x8, [x8, #0x30]
10096de3c:     	mov	x0, x24
10096de40:     	blr	x8
10096de44:     	adrp	x20, 0x10260b000 <__MergedGlobals.147+0xe18>
10096de48:     	add	x20, x20, #0xd18
10096de4c:     	ldr	x1, [x20]
10096de50:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10096de54:     	ldr	x2, [x8, #0xba0]
10096de58:     	mov	x0, x21
10096de5c:     	mov	w3, #0x50               ; =80
10096de60:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10096de64:     	mov	x24, x0
10096de68:     	str	x0, [x20, #0x48]
10096de6c:     	ldr	x9, [x21, #0x38]
10096de70:     	add	x10, x24, #0x58
10096de74:     	ldr	x8, [x9, #0x8]
10096de78:     	str	x8, [x24, #0x88]
10096de7c:     	str	x10, [x9, #0x8]
10096de80:     	cbz	x8, 0x10096decc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x118>
10096de84:     	ldrb	w9, [x8, #0x45]
10096de88:     	cmp	w9, #0x1
10096de8c:     	b.eq	0x10096deac <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xf8>
10096de90:     	ldr	x9, [x8, #0x38]
10096de94:     	ldr	x10, [x8, #0x20]
10096de98:     	ldrsw	x11, [x10, #0xa8]
10096de9c:     	add	x10, x10, x11, lsl #1
10096dea0:     	add	x10, x10, #0xb8
10096dea4:     	cmp	x9, x10
10096dea8:     	b.lo	0x10096decc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x118>
10096deac:     	ldr	x9, [x24, #0x80]
10096deb0:     	cbz	x9, 0x10096decc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x118>
10096deb4:     	ldr	x8, [x8, #0x28]
10096deb8:     	str	x8, [x9, #0x10]
10096debc:     	cbz	x8, 0x10096decc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x118>
10096dec0:     	ldr	x9, [x8]
10096dec4:     	add	x9, x9, #0x1
10096dec8:     	str	x9, [x8]
10096decc:     	str	wzr, [x24, #0x40]
10096ded0:     	ldr	x8, [x24]
10096ded4:     	add	x8, x8, #0x1
10096ded8:     	str	x8, [x24]
10096dedc:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096dee0:     	ldr	x1, [x1, #0x98]
10096dee4:     	mov	x0, x19
10096dee8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10096deec:     	stp	x22, x19, [sp, #0x90]
10096def0:     	cbz	w0, 0x10096df14 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x160>
10096def4:     	cmn	w0, #0x1
10096def8:     	b.ne	0x10096df28 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x174>
10096defc:     	str	xzr, [sp, #0xa8]
10096df00:     	mov	x26, #0x0               ; =0
10096df04:     	mov	x20, #0x0               ; =0
10096df08:     	mov	x11, #0x0               ; =0
10096df0c:     	mov	x22, #0x0               ; =0
10096df10:     	b	0x10096dfb8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x204>
10096df14:     	mov	x0, x21
10096df18:     	mov	x1, #0x0                ; =0
10096df1c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10096df20:     	mov	x27, x0
10096df24:     	b	0x10096e018 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x264>
10096df28:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096df2c:     	add	x8, x8, #0xf78
10096df30:     	ldr	x2, [x8, #0x160]
10096df34:     	mov	x0, x21
10096df38:     	mov	x1, x19
10096df3c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096df40:     	mov	x22, x0
10096df44:     	cbz	x0, 0x10096dfa8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1f4>
10096df48:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096df4c:     	ldr	x23, [x8, #0xe50]
10096df50:     	mov	x0, x21
10096df54:     	mov	x1, #0x0                ; =0
10096df58:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10096df5c:     	mov	x20, x0
10096df60:     	mov	w8, #0x3c               ; =60
10096df64:     	str	w8, [x24, #0x28]
10096df68:     	stp	x23, x0, [x29, #-0x80]
10096df6c:     	sub	x2, x29, #0x80
10096df70:     	mov	x0, x21
10096df74:     	mov	x1, x22
10096df78:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10096df7c:     	mov	x27, x0
10096df80:     	ldr	x8, [x22]
10096df84:     	subs	x8, x8, #0x1
10096df88:     	str	x8, [x22]
10096df8c:     	b.eq	0x10096dfe4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x230>
10096df90:     	ldr	x8, [x20]
10096df94:     	subs	x8, x8, #0x1
10096df98:     	str	x8, [x20]
10096df9c:     	b.eq	0x10096e004 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x250>
10096dfa0:     	cbnz	x27, 0x10096e018 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x264>
10096dfa4:     	b	0x10096defc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x148>
10096dfa8:     	str	xzr, [sp, #0xa8]
10096dfac:     	mov	x26, #0x0               ; =0
10096dfb0:     	mov	x20, #0x0               ; =0
10096dfb4:     	mov	x11, #0x0               ; =0
10096dfb8:     	mov	x9, #0x0                ; =0
10096dfbc:     	mov	x10, #0x0               ; =0
10096dfc0:     	str	xzr, [sp, #0xa0]
10096dfc4:     	ldr	q0, [x21, #0x60]
10096dfc8:     	stur	q0, [x29, #-0xa0]
10096dfcc:     	ldr	x8, [x21, #0x70]
10096dfd0:     	stur	x8, [x29, #-0x90]
10096dfd4:     	stp	xzr, xzr, [x21, #0x68]
10096dfd8:     	str	xzr, [x21, #0x60]
10096dfdc:     	mov	w27, #0x3c              ; =60
10096dfe0:     	b	0x10096e094 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2e0>
10096dfe4:     	ldr	x8, [x22, #0x8]
10096dfe8:     	ldr	x8, [x8, #0x30]
10096dfec:     	mov	x0, x22
10096dff0:     	blr	x8
10096dff4:     	ldr	x8, [x20]
10096dff8:     	subs	x8, x8, #0x1
10096dffc:     	str	x8, [x20]
10096e000:     	b.ne	0x10096dfa0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1ec>
10096e004:     	ldr	x8, [x20, #0x8]
10096e008:     	ldr	x8, [x8, #0x30]
10096e00c:     	mov	x0, x20
10096e010:     	blr	x8
10096e014:     	cbz	x27, 0x10096defc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x148>
10096e018:     	mov	x0, x21
10096e01c:     	mov	x1, #0x0                ; =0
10096e020:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10096e024:     	str	x0, [sp, #0xa0]
10096e028:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096e02c:     	ldr	x1, [x1, #0x230]
10096e030:     	mov	x0, x27
10096e034:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10096e038:     	cmn	w0, #0x1
10096e03c:     	str	x27, [sp, #0xa8]
10096e040:     	b.eq	0x10096e060 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2ac>
10096e044:     	cbz	w0, 0x10096e4a0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x6ec>
10096e048:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096e04c:     	ldr	x2, [x8, #0xe58]
10096e050:     	mov	x0, x21
10096e054:     	mov	x1, x27
10096e058:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
10096e05c:     	cbnz	x0, 0x10096e4ac <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x6f8>
10096e060:     	mov	x26, #0x0               ; =0
10096e064:     	mov	x20, #0x0               ; =0
10096e068:     	mov	x11, #0x0               ; =0
10096e06c:     	mov	x22, #0x0               ; =0
10096e070:     	mov	x9, #0x0                ; =0
10096e074:     	mov	x10, #0x0               ; =0
10096e078:     	ldr	q0, [x21, #0x60]
10096e07c:     	stur	q0, [x29, #-0xa0]
10096e080:     	ldr	x8, [x21, #0x70]
10096e084:     	stur	x8, [x29, #-0x90]
10096e088:     	stp	xzr, xzr, [x21, #0x68]
10096e08c:     	str	xzr, [x21, #0x60]
10096e090:     	mov	w27, #0x3e              ; =62
10096e094:     	ldur	x23, [x29, #-0x90]
10096e098:     	cbz	x23, 0x10096e0e0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x32c>
10096e09c:     	ldr	x8, [x23, #0x18]
10096e0a0:     	cmp	x8, x24
10096e0a4:     	b.eq	0x10096e140 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x38c>
10096e0a8:     	mov	x19, x11
10096e0ac:     	mov	x28, x22
10096e0b0:     	mov	x22, x10
10096e0b4:     	mov	x25, x9
10096e0b8:     	mov	x0, x24
10096e0bc:     	mov	x1, x27
10096e0c0:     	bl	0x102443930 <_MAKE_TRACEBACK>
10096e0c4:     	str	x23, [x0, #0x10]
10096e0c8:     	ldr	x8, [x23]
10096e0cc:     	add	x8, x8, #0x1
10096e0d0:     	str	x8, [x23]
10096e0d4:     	ldur	x8, [x29, #-0x90]
10096e0d8:     	cbnz	x8, 0x10096e104 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x350>
10096e0dc:     	b	0x10096e12c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x378>
10096e0e0:     	mov	x19, x11
10096e0e4:     	mov	x28, x22
10096e0e8:     	mov	x22, x10
10096e0ec:     	mov	x25, x9
10096e0f0:     	mov	x0, x24
10096e0f4:     	mov	x1, x27
10096e0f8:     	bl	0x102443930 <_MAKE_TRACEBACK>
10096e0fc:     	ldur	x8, [x29, #-0x90]
10096e100:     	cbz	x8, 0x10096e12c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x378>
10096e104:     	ldr	x9, [x8]
10096e108:     	subs	x9, x9, #0x1
10096e10c:     	str	x9, [x8]
10096e110:     	b.ne	0x10096e12c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x378>
10096e114:     	ldr	x9, [x8, #0x8]
10096e118:     	ldr	x9, [x9, #0x30]
10096e11c:     	mov	x23, x0
10096e120:     	mov	x0, x8
10096e124:     	blr	x9
10096e128:     	mov	x0, x23
10096e12c:     	stur	x0, [x29, #-0x90]
10096e130:     	mov	x9, x25
10096e134:     	mov	x10, x22
10096e138:     	mov	x22, x28
10096e13c:     	mov	x11, x19
10096e140:     	stp	x20, x26, [sp, #0x40]
10096e144:     	ldr	x23, [sp, #0x90]
10096e148:     	stp	x11, x23, [sp, #0x30]
10096e14c:     	mov	x19, x11
10096e150:     	mov	x28, x22
10096e154:     	stp	x9, x22, [sp, #0x20]
10096e158:     	mov	x25, x9
10096e15c:     	mov	x22, x10
10096e160:     	ldr	x8, [sp, #0xa0]
10096e164:     	stp	x8, x10, [sp, #0x10]
10096e168:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
10096e16c:     	add	x1, x1, #0x614
10096e170:     	ldr	x10, [sp, #0xa8]
10096e174:     	ldr	x8, [sp, #0x98]
10096e178:     	stp	x8, x10, [sp]
10096e17c:     	mov	x0, x24
10096e180:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10096e184:     	adrp	x27, 0x10260b000 <__MergedGlobals.147+0xe18>
10096e188:     	ldr	x0, [x27, #0xd60]
10096e18c:     	cmp	x24, x0
10096e190:     	b.ne	0x10096e1b4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x400>
10096e194:     	ldr	x8, [x0]
10096e198:     	subs	x8, x8, #0x1
10096e19c:     	str	x8, [x0]
10096e1a0:     	b.ne	0x10096e1b0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x3fc>
10096e1a4:     	ldr	x8, [x0, #0x8]
10096e1a8:     	ldr	x8, [x8, #0x30]
10096e1ac:     	blr	x8
10096e1b0:     	str	xzr, [x27, #0xd60]
10096e1b4:     	ldr	x8, [x21, #0x38]
10096e1b8:     	ldr	x9, [x8, #0x8]
10096e1bc:     	ldp	x24, x9, [x9, #0x28]
10096e1c0:     	str	x9, [x8, #0x8]
10096e1c4:     	mov	w8, #-0x1               ; =-1
10096e1c8:     	str	w8, [x24, #0x40]
10096e1cc:     	ldr	x0, [x24, #0x10]
10096e1d0:     	cbz	x0, 0x10096e1e8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x434>
10096e1d4:     	str	xzr, [x24, #0x10]
10096e1d8:     	ldr	x8, [x0]
10096e1dc:     	subs	x8, x8, #0x1
10096e1e0:     	str	x8, [x0]
10096e1e4:     	b.eq	0x10096e440 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x68c>
10096e1e8:     	ldr	x8, [x24]
10096e1ec:     	subs	x8, x8, #0x1
10096e1f0:     	str	x8, [x24]
10096e1f4:     	ldr	x27, [sp, #0xa8]
10096e1f8:     	b.ne	0x10096e20c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x458>
10096e1fc:     	ldr	x8, [x24, #0x8]
10096e200:     	ldr	x8, [x8, #0x30]
10096e204:     	mov	x0, x24
10096e208:     	blr	x8
10096e20c:     	str	xzr, [x24, #0x88]
10096e210:     	ldur	q0, [x29, #-0xa0]
10096e214:     	str	q0, [sp, #0xb0]
10096e218:     	ldur	x8, [x29, #-0x90]
10096e21c:     	str	x8, [sp, #0xc0]
10096e220:     	stp	xzr, xzr, [x29, #-0xa0]
10096e224:     	stur	xzr, [x29, #-0x90]
10096e228:     	cbz	x27, 0x10096e24c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x498>
10096e22c:     	ldr	x8, [x27]
10096e230:     	subs	x8, x8, #0x1
10096e234:     	str	x8, [x27]
10096e238:     	b.ne	0x10096e24c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x498>
10096e23c:     	ldr	x8, [x27, #0x8]
10096e240:     	ldr	x8, [x8, #0x30]
10096e244:     	mov	x0, x27
10096e248:     	blr	x8
10096e24c:     	ldr	x0, [sp, #0xa0]
10096e250:     	cbz	x0, 0x10096e270 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x4bc>
10096e254:     	ldr	x8, [x0]
10096e258:     	subs	x8, x8, #0x1
10096e25c:     	str	x8, [x0]
10096e260:     	b.ne	0x10096e270 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x4bc>
10096e264:     	ldr	x8, [x0, #0x8]
10096e268:     	ldr	x8, [x8, #0x30]
10096e26c:     	blr	x8
10096e270:     	ldr	x24, [sp, #0x98]
10096e274:     	cbz	x22, 0x10096e298 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x4e4>
10096e278:     	ldr	x8, [x22]
10096e27c:     	subs	x8, x8, #0x1
10096e280:     	str	x8, [x22]
10096e284:     	b.ne	0x10096e298 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x4e4>
10096e288:     	ldr	x8, [x22, #0x8]
10096e28c:     	ldr	x8, [x8, #0x30]
10096e290:     	mov	x0, x22
10096e294:     	blr	x8
10096e298:     	cbz	x25, 0x10096e2bc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x508>
10096e29c:     	ldr	x8, [x25]
10096e2a0:     	subs	x8, x8, #0x1
10096e2a4:     	str	x8, [x25]
10096e2a8:     	b.ne	0x10096e2bc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x508>
10096e2ac:     	ldr	x8, [x25, #0x8]
10096e2b0:     	ldr	x8, [x8, #0x30]
10096e2b4:     	mov	x0, x25
10096e2b8:     	blr	x8
10096e2bc:     	cbz	x28, 0x10096e2d0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x51c>
10096e2c0:     	ldr	x8, [x28]
10096e2c4:     	subs	x8, x8, #0x1
10096e2c8:     	str	x8, [x28]
10096e2cc:     	b.eq	0x10096e464 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x6b0>
10096e2d0:     	cbz	x19, 0x10096e2e4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x530>
10096e2d4:     	ldr	x8, [x19]
10096e2d8:     	subs	x8, x8, #0x1
10096e2dc:     	str	x8, [x19]
10096e2e0:     	b.eq	0x10096e47c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x6c8>
10096e2e4:     	ldr	x8, [x23]
10096e2e8:     	subs	x8, x8, #0x1
10096e2ec:     	str	x8, [x23]
10096e2f0:     	b.ne	0x10096e304 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x550>
10096e2f4:     	ldr	x8, [x23, #0x8]
10096e2f8:     	ldr	x8, [x8, #0x30]
10096e2fc:     	mov	x0, x23
10096e300:     	blr	x8
10096e304:     	cbz	x20, 0x10096e328 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x574>
10096e308:     	ldr	x8, [x20]
10096e30c:     	subs	x8, x8, #0x1
10096e310:     	str	x8, [x20]
10096e314:     	b.ne	0x10096e328 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x574>
10096e318:     	ldr	x8, [x20, #0x8]
10096e31c:     	ldr	x8, [x8, #0x30]
10096e320:     	mov	x0, x20
10096e324:     	blr	x8
10096e328:     	cbz	x26, 0x10096e34c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x598>
10096e32c:     	ldr	x8, [x26]
10096e330:     	subs	x8, x8, #0x1
10096e334:     	str	x8, [x26]
10096e338:     	b.ne	0x10096e34c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x598>
10096e33c:     	ldr	x8, [x26, #0x8]
10096e340:     	ldr	x8, [x8, #0x30]
10096e344:     	mov	x0, x26
10096e348:     	blr	x8
10096e34c:     	ldr	q0, [sp, #0xb0]
10096e350:     	stur	q0, [x29, #-0xa0]
10096e354:     	ldr	x8, [sp, #0xc0]
10096e358:     	stur	x8, [x29, #-0x90]
10096e35c:     	ldr	x8, [x24]
10096e360:     	subs	x8, x8, #0x1
10096e364:     	str	x8, [x24]
10096e368:     	b.ne	0x10096e37c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x5c8>
10096e36c:     	ldr	x8, [x24, #0x8]
10096e370:     	ldr	x8, [x8, #0x30]
10096e374:     	mov	x0, x24
10096e378:     	blr	x8
10096e37c:     	ldur	x8, [x29, #-0x90]
10096e380:     	ldp	x0, x20, [x21, #0x60]
10096e384:     	ldr	x19, [x21, #0x70]
10096e388:     	ldur	q0, [x29, #-0xa0]
10096e38c:     	str	q0, [x21, #0x60]
10096e390:     	str	x8, [x21, #0x70]
10096e394:     	cbz	x0, 0x10096e3b4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x600>
10096e398:     	ldr	x8, [x0]
10096e39c:     	subs	x8, x8, #0x1
10096e3a0:     	str	x8, [x0]
10096e3a4:     	b.ne	0x10096e3b4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x600>
10096e3a8:     	ldr	x8, [x0, #0x8]
10096e3ac:     	ldr	x8, [x8, #0x30]
10096e3b0:     	blr	x8
10096e3b4:     	cbz	x20, 0x10096e3d8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x624>
10096e3b8:     	ldr	x8, [x20]
10096e3bc:     	subs	x8, x8, #0x1
10096e3c0:     	str	x8, [x20]
10096e3c4:     	b.ne	0x10096e3d8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x624>
10096e3c8:     	ldr	x8, [x20, #0x8]
10096e3cc:     	ldr	x8, [x8, #0x30]
10096e3d0:     	mov	x0, x20
10096e3d4:     	blr	x8
10096e3d8:     	mov	x0, #0x0                ; =0
10096e3dc:     	cbz	x19, 0x10096e408 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x654>
10096e3e0:     	ldr	x8, [x19]
10096e3e4:     	subs	x8, x8, #0x1
10096e3e8:     	str	x8, [x19]
10096e3ec:     	b.ne	0x10096e408 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x654>
10096e3f0:     	ldr	x8, [x19, #0x8]
10096e3f4:     	ldr	x8, [x8, #0x30]
10096e3f8:     	mov	x20, x0
10096e3fc:     	mov	x0, x19
10096e400:     	blr	x8
10096e404:     	mov	x0, x20
10096e408:     	ldur	x8, [x29, #-0x60]
10096e40c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096e410:     	ldr	x9, [x9, #0x10]
10096e414:     	ldr	x9, [x9]
10096e418:     	cmp	x9, x8
10096e41c:     	b.ne	0x100970190 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x23dc>
10096e420:     	ldp	x29, x30, [sp, #0x1b0]
10096e424:     	ldp	x20, x19, [sp, #0x1a0]
10096e428:     	ldp	x22, x21, [sp, #0x190]
10096e42c:     	ldp	x24, x23, [sp, #0x180]
10096e430:     	ldp	x26, x25, [sp, #0x170]
10096e434:     	ldp	x28, x27, [sp, #0x160]
10096e438:     	add	sp, sp, #0x1c0
10096e43c:     	ret
10096e440:     	ldr	x8, [x0, #0x8]
10096e444:     	ldr	x8, [x8, #0x30]
10096e448:     	blr	x8
10096e44c:     	ldr	x8, [x24]
10096e450:     	subs	x8, x8, #0x1
10096e454:     	str	x8, [x24]
10096e458:     	ldr	x27, [sp, #0xa8]
10096e45c:     	b.ne	0x10096e20c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x458>
10096e460:     	b	0x10096e1fc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x448>
10096e464:     	ldr	x8, [x28, #0x8]
10096e468:     	ldr	x8, [x8, #0x30]
10096e46c:     	mov	x0, x28
10096e470:     	blr	x8
10096e474:     	cbnz	x19, 0x10096e2d4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x520>
10096e478:     	b	0x10096e2e4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x530>
10096e47c:     	ldr	x8, [x19, #0x8]
10096e480:     	ldr	x8, [x8, #0x30]
10096e484:     	mov	x0, x19
10096e488:     	blr	x8
10096e48c:     	ldr	x8, [x23]
10096e490:     	subs	x8, x8, #0x1
10096e494:     	str	x8, [x23]
10096e498:     	b.ne	0x10096e304 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x550>
10096e49c:     	b	0x10096e2f4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x540>
10096e4a0:     	mov	x0, x21
10096e4a4:     	mov	x1, #0x0                ; =0
10096e4a8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10096e4ac:     	mov	x20, x0
10096e4b0:     	bl	0x1024a773c <_MAKE_ITERATOR>
10096e4b4:     	mov	x28, x0
10096e4b8:     	ldr	x8, [x20]
10096e4bc:     	subs	x8, x8, #0x1
10096e4c0:     	str	x8, [x20]
10096e4c4:     	b.ne	0x10096e4d8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x724>
10096e4c8:     	ldr	x8, [x20, #0x8]
10096e4cc:     	ldr	x8, [x8, #0x30]
10096e4d0:     	mov	x0, x20
10096e4d4:     	blr	x8
10096e4d8:     	cbz	x28, 0x10096e060 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2ac>
10096e4dc:     	ldr	x8, [x28, #0x8]
10096e4e0:     	ldr	x8, [x8, #0xe0]
10096e4e4:     	cbz	x8, 0x10096fe30 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x207c>
10096e4e8:     	mov	x9, #0x0                ; =0
10096e4ec:     	mov	x26, #0x0               ; =0
10096e4f0:     	mov	x23, #0x0               ; =0
10096e4f4:     	stp	xzr, xzr, [sp, #0x60]
10096e4f8:     	str	xzr, [sp, #0x58]
10096e4fc:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096e500:     	ldr	x25, [x25, #0x98]
10096e504:     	adrp	x19, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096e508:     	add	x19, x19, #0xf78
10096e50c:     	str	x28, [sp, #0x70]
10096e510:     	b	0x10096e528 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x774>
10096e514:     	ldr	x27, [sp, #0xa8]
10096e518:     	ldr	x8, [x28, #0x8]
10096e51c:     	ldr	x8, [x8, #0xe0]
10096e520:     	ldr	x9, [sp, #0x88]
10096e524:     	cbz	x8, 0x10096fe44 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2090>
10096e528:     	mov	x27, x9
10096e52c:     	mov	x0, x28
10096e530:     	blr	x8
10096e534:     	cbz	x0, 0x10096f95c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1ba8>
10096e538:     	cbz	x27, 0x10096e59c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x7e8>
10096e53c:     	ldr	x8, [x27]
10096e540:     	subs	x8, x8, #0x1
10096e544:     	str	x8, [x27]
10096e548:     	b.ne	0x10096e564 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x7b0>
10096e54c:     	ldr	x8, [x27, #0x8]
10096e550:     	ldr	x8, [x8, #0x30]
10096e554:     	mov	x20, x0
10096e558:     	mov	x0, x27
10096e55c:     	blr	x8
10096e560:     	mov	x0, x20
10096e564:     	ldr	x8, [x0]
10096e568:     	add	x8, x8, #0x1
10096e56c:     	str	x8, [x0]
10096e570:     	ldr	x8, [x27]
10096e574:     	subs	x8, x8, #0x1
10096e578:     	str	x8, [x27]
10096e57c:     	b.ne	0x10096e5a8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x7f4>
10096e580:     	ldr	x8, [x27, #0x8]
10096e584:     	ldr	x8, [x8, #0x30]
10096e588:     	mov	x20, x0
10096e58c:     	mov	x0, x27
10096e590:     	blr	x8
10096e594:     	mov	x0, x20
10096e598:     	b	0x10096e5a8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x7f4>
10096e59c:     	ldr	x8, [x0]
10096e5a0:     	add	x8, x8, #0x1
10096e5a4:     	str	x8, [x0]
10096e5a8:     	str	x0, [sp, #0x88]
10096e5ac:     	mov	x1, x25
10096e5b0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10096e5b4:     	cbz	w0, 0x10096e514 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x760>
10096e5b8:     	cmn	w0, #0x1
10096e5bc:     	b.eq	0x10096fa90 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1cdc>
10096e5c0:     	mov	x22, x23
10096e5c4:     	ldr	x2, [x19, #0x160]
10096e5c8:     	mov	x0, x21
10096e5cc:     	ldr	x23, [sp, #0x88]
10096e5d0:     	mov	x1, x23
10096e5d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096e5d8:     	cbz	x0, 0x10096fab4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1d00>
10096e5dc:     	mov	x20, x0
10096e5e0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096e5e4:     	ldr	x28, [x8, #0xe60]
10096e5e8:     	ldr	x2, [x19, #0x160]
10096e5ec:     	mov	x0, x21
10096e5f0:     	mov	x1, x23
10096e5f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096e5f8:     	cbz	x0, 0x10096fadc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1d28>
10096e5fc:     	mov	x27, x0
10096e600:     	str	x26, [sp, #0x78]
10096e604:     	mov	w23, #0x41              ; =65
10096e608:     	str	w23, [x24, #0x28]
10096e60c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096e610:     	ldr	x2, [x8, #0xe68]
10096e614:     	mov	x0, x21
10096e618:     	mov	x1, x27
10096e61c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10096e620:     	mov	x26, x0
10096e624:     	ldr	x8, [x27]
10096e628:     	subs	x8, x8, #0x1
10096e62c:     	str	x8, [x27]
10096e630:     	b.ne	0x10096e644 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x890>
10096e634:     	ldr	x8, [x27, #0x8]
10096e638:     	ldr	x8, [x8, #0x30]
10096e63c:     	mov	x0, x27
10096e640:     	blr	x8
10096e644:     	cbz	x26, 0x10096fb20 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1d6c>
10096e648:     	str	w23, [x24, #0x28]
10096e64c:     	stp	x28, x26, [x29, #-0x80]
10096e650:     	sub	x2, x29, #0x80
10096e654:     	mov	x0, x21
10096e658:     	mov	x1, x20
10096e65c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10096e660:     	ldr	x8, [x20]
10096e664:     	subs	x8, x8, #0x1
10096e668:     	str	x8, [x20]
10096e66c:     	ldr	x27, [sp, #0xa8]
10096e670:     	str	x0, [sp, #0x80]
10096e674:     	b.eq	0x10096e698 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x8e4>
10096e678:     	ldr	x8, [x26]
10096e67c:     	subs	x8, x8, #0x1
10096e680:     	str	x8, [x26]
10096e684:     	ldr	x28, [sp, #0x70]
10096e688:     	mov	x23, x22
10096e68c:     	b.eq	0x10096e6c4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x910>
10096e690:     	cbnz	x0, 0x10096e6dc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x928>
10096e694:     	b	0x10096fb6c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1db8>
10096e698:     	ldr	x8, [x20, #0x8]
10096e69c:     	ldr	x8, [x8, #0x30]
10096e6a0:     	mov	x0, x20
10096e6a4:     	blr	x8
10096e6a8:     	ldr	x0, [sp, #0x80]
10096e6ac:     	ldr	x8, [x26]
10096e6b0:     	subs	x8, x8, #0x1
10096e6b4:     	str	x8, [x26]
10096e6b8:     	ldr	x28, [sp, #0x70]
10096e6bc:     	mov	x23, x22
10096e6c0:     	b.ne	0x10096e690 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x8dc>
10096e6c4:     	ldr	x8, [x26, #0x8]
10096e6c8:     	ldr	x8, [x8, #0x30]
10096e6cc:     	mov	x0, x26
10096e6d0:     	blr	x8
10096e6d4:     	ldr	x0, [sp, #0x80]
10096e6d8:     	cbz	x0, 0x10096fb6c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1db8>
10096e6dc:     	ldr	x0, [sp, #0x78]
10096e6e0:     	cbz	x0, 0x10096e700 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x94c>
10096e6e4:     	ldr	x8, [x0]
10096e6e8:     	subs	x8, x8, #0x1
10096e6ec:     	str	x8, [x0]
10096e6f0:     	b.ne	0x10096e700 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x94c>
10096e6f4:     	ldr	x8, [x0, #0x8]
10096e6f8:     	ldr	x8, [x8, #0x30]
10096e6fc:     	blr	x8
10096e700:     	ldr	x2, [x19, #0x160]
10096e704:     	mov	x0, x21
10096e708:     	ldr	x1, [sp, #0x88]
10096e70c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096e710:     	cbz	x0, 0x10096fb90 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1ddc>
10096e714:     	mov	x20, x0
10096e718:     	mov	x19, x25
10096e71c:     	mov	w8, #0x42               ; =66
10096e720:     	str	w8, [x24, #0x28]
10096e724:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096e728:     	ldr	x2, [x8, #0xe70]
10096e72c:     	mov	x0, x21
10096e730:     	mov	x1, x20
10096e734:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10096e738:     	mov	x22, x0
10096e73c:     	ldr	x8, [x20]
10096e740:     	subs	x8, x8, #0x1
10096e744:     	str	x8, [x20]
10096e748:     	b.ne	0x10096e75c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x9a8>
10096e74c:     	ldr	x8, [x20, #0x8]
10096e750:     	ldr	x8, [x8, #0x30]
10096e754:     	mov	x0, x20
10096e758:     	blr	x8
10096e75c:     	ldr	x9, [sp, #0x80]
10096e760:     	cbz	x22, 0x10096fbb4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1e00>
10096e764:     	cbz	x23, 0x10096e78c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x9d8>
10096e768:     	ldr	x8, [x23]
10096e76c:     	subs	x8, x8, #0x1
10096e770:     	str	x8, [x23]
10096e774:     	b.ne	0x10096e78c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x9d8>
10096e778:     	ldr	x8, [x23, #0x8]
10096e77c:     	ldr	x8, [x8, #0x30]
10096e780:     	mov	x0, x23
10096e784:     	blr	x8
10096e788:     	ldr	x9, [sp, #0x80]
10096e78c:     	mov	x20, x9
10096e790:     	mov	x0, x9
10096e794:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096e798:     	ldr	x1, [x1, #0x2c0]
10096e79c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10096e7a0:     	cbz	w0, 0x10096e840 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xa8c>
10096e7a4:     	cmn	w0, #0x1
10096e7a8:     	b.eq	0x10096fa70 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1cbc>
10096e7ac:     	bl	0x10096db04 <_module_var_accessor_backend$services$custom_provider_image_catalog$re>
10096e7b0:     	cbz	x0, 0x100970078 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x22c4>
10096e7b4:     	mov	x1, x0
10096e7b8:     	adrp	x9, 0x10260b000 <__MergedGlobals.147+0xe18>
10096e7bc:     	add	x9, x9, #0xe38
10096e7c0:     	ldr	x11, [x9, #0x8]
10096e7c4:     	mov	w10, #0x43              ; =67
10096e7c8:     	str	w10, [x24, #0x28]
10096e7cc:     	ldr	x8, [sp, #0x80]
10096e7d0:     	stp	x11, x8, [x29, #-0x80]
10096e7d4:     	ldr	x2, [x9]
10096e7d8:     	sub	x3, x29, #0x80
10096e7dc:     	mov	x0, x21
10096e7e0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10096e7e4:     	cbz	x0, 0x10096fa70 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1cbc>
10096e7e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096e7ec:     	ldr	x8, [x8, #0x3a0]
10096e7f0:     	cmp	x0, x8
10096e7f4:     	b.eq	0x10096e890 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xadc>
10096e7f8:     	mov	w20, #0x0               ; =0
10096e7fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096e800:     	ldr	x8, [x8, #0x380]
10096e804:     	cmp	x0, x8
10096e808:     	b.eq	0x10096e8a0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xaec>
10096e80c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096e810:     	ldr	x8, [x8, #0x388]
10096e814:     	cmp	x0, x8
10096e818:     	b.eq	0x10096e8a0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xaec>
10096e81c:     	ldr	x8, [x0, #0x8]
10096e820:     	ldr	x9, [x8, #0x60]
10096e824:     	cbz	x9, 0x10096e84c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xa98>
10096e828:     	ldr	x9, [x9, #0x48]
10096e82c:     	cbz	x9, 0x10096e84c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xa98>
10096e830:     	mov	x26, x0
10096e834:     	blr	x9
10096e838:     	sxtw	x0, w0
10096e83c:     	b	0x10096e880 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xacc>
10096e840:     	mov	x23, x22
10096e844:     	mov	x26, x20
10096e848:     	b	0x10096ed90 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xfdc>
10096e84c:     	ldr	x9, [x8, #0x70]
10096e850:     	cbz	x9, 0x10096e868 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xab4>
10096e854:     	ldr	x9, [x9]
10096e858:     	cbz	x9, 0x10096e868 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xab4>
10096e85c:     	mov	x26, x0
10096e860:     	blr	x9
10096e864:     	b	0x10096e880 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xacc>
10096e868:     	ldr	x8, [x8, #0x68]
10096e86c:     	cbz	x8, 0x10096e890 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xadc>
10096e870:     	ldr	x8, [x8]
10096e874:     	cbz	x8, 0x10096e890 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xadc>
10096e878:     	mov	x26, x0
10096e87c:     	blr	x8
10096e880:     	cmp	x0, #0x0
10096e884:     	b.le	0x10096e898 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xae4>
10096e888:     	mov	w20, #0x1               ; =1
10096e88c:     	b	0x10096e89c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xae8>
10096e890:     	mov	w20, #0x1               ; =1
10096e894:     	b	0x10096e8a0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xaec>
10096e898:     	csetm	w20, ne
10096e89c:     	mov	x0, x26
10096e8a0:     	ldr	x8, [x0]
10096e8a4:     	subs	x8, x8, #0x1
10096e8a8:     	str	x8, [x0]
10096e8ac:     	b.ne	0x10096e8bc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xb08>
10096e8b0:     	ldr	x8, [x0, #0x8]
10096e8b4:     	ldr	x8, [x8, #0x30]
10096e8b8:     	blr	x8
10096e8bc:     	cbz	w20, 0x10096ed88 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xfd4>
10096e8c0:     	cmn	w20, #0x1
10096e8c4:     	b.eq	0x10096fa70 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1cbc>
10096e8c8:     	mov	x0, x22
10096e8cc:     	mov	x1, x19
10096e8d0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10096e8d4:     	cmn	w0, #0x1
10096e8d8:     	b.eq	0x10096fa70 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1cbc>
10096e8dc:     	cmp	w0, #0x0
10096e8e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096e8e4:     	ldr	x8, [x8, #0x3a0]
10096e8e8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096e8ec:     	ldr	x9, [x9, #0x380]
10096e8f0:     	csel	x0, x9, x8, eq
10096e8f4:     	bl	0x100969b7c <_CHECK_IF_TRUE>
10096e8f8:     	cbz	w0, 0x10096ed88 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xfd4>
10096e8fc:     	cmn	w0, #0x1
10096e900:     	b.eq	0x10096fa70 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1cbc>
10096e904:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096e908:     	add	x8, x8, #0xf78
10096e90c:     	ldr	x2, [x8, #0x160]
10096e910:     	mov	x0, x21
10096e914:     	mov	x1, x22
10096e918:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096e91c:     	cbz	x0, 0x10096fdb4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2000>
10096e920:     	mov	x20, x0
10096e924:     	mov	w8, #0x45               ; =69
10096e928:     	str	w8, [x24, #0x28]
10096e92c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096e930:     	ldr	x2, [x8, #0xe78]
10096e934:     	mov	x0, x21
10096e938:     	mov	x1, x20
10096e93c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10096e940:     	mov	x26, x0
10096e944:     	ldr	x8, [x20]
10096e948:     	subs	x8, x8, #0x1
10096e94c:     	str	x8, [x20]
10096e950:     	b.ne	0x10096e964 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xbb0>
10096e954:     	ldr	x8, [x20, #0x8]
10096e958:     	ldr	x8, [x8, #0x30]
10096e95c:     	mov	x0, x20
10096e960:     	blr	x8
10096e964:     	cbz	x26, 0x10096fdb4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2000>
10096e968:     	mov	x0, x21
10096e96c:     	mov	w1, #0x2                ; =2
10096e970:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10096e974:     	mov	x20, x0
10096e978:     	str	x26, [x0, #0x18]
10096e97c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096e980:     	add	x8, x8, #0xf78
10096e984:     	ldr	x2, [x8, #0x160]
10096e988:     	mov	x0, x21
10096e98c:     	mov	x1, x22
10096e990:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096e994:     	cbz	x0, 0x10096fdd0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x201c>
10096e998:     	mov	x26, x0
10096e99c:     	mov	w8, #0x45               ; =69
10096e9a0:     	str	w8, [x24, #0x28]
10096e9a4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096e9a8:     	ldr	x2, [x8, #0xe80]
10096e9ac:     	mov	x0, x21
10096e9b0:     	mov	x1, x26
10096e9b4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10096e9b8:     	mov	x27, x0
10096e9bc:     	ldr	x8, [x26]
10096e9c0:     	subs	x8, x8, #0x1
10096e9c4:     	str	x8, [x26]
10096e9c8:     	b.ne	0x10096e9dc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xc28>
10096e9cc:     	ldr	x8, [x26, #0x8]
10096e9d0:     	ldr	x8, [x8, #0x30]
10096e9d4:     	mov	x0, x26
10096e9d8:     	blr	x8
10096e9dc:     	cbz	x27, 0x10096fdd0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x201c>
10096e9e0:     	str	x27, [x20, #0x20]
10096e9e4:     	ldr	x8, [x20, #0x8]
10096e9e8:     	ldr	x8, [x8, #0xd8]
10096e9ec:     	cbz	x8, 0x10096ea04 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xc50>
10096e9f0:     	mov	x0, x20
10096e9f4:     	blr	x8
10096e9f8:     	mov	x26, x0
10096e9fc:     	ldr	x8, [x20]
10096ea00:     	b	0x10096eabc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xd08>
10096ea04:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ea08:     	ldr	x27, [x27, #0x288]
10096ea0c:     	ldr	x8, [x27, #0xa8]
10096ea10:     	lsr	x9, x8, #10
10096ea14:     	and	x9, x9, #0x10
10096ea18:     	and	x8, x8, #0x10
10096ea1c:     	add	x23, x9, x8
10096ea20:     	ldr	x8, [x27, #0x20]
10096ea24:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
10096ea28:     	add	x9, x9, #0x308
10096ea2c:     	ldr	x9, [x9]
10096ea30:     	add	x1, x23, x8
10096ea34:     	mov	x0, #0x0                ; =0
10096ea38:     	blr	x9
10096ea3c:     	add	x26, x0, x23
10096ea40:     	stp	xzr, xzr, [x0]
10096ea44:     	mov	x0, x26
10096ea48:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
10096ea4c:     	str	x27, [x26, #0x8]
10096ea50:     	ldrb	w8, [x27, #0xa9]
10096ea54:     	tbz	w8, #0x1, 0x10096ea6c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xcb8>
10096ea58:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ea5c:     	ldr	x9, [x9, #0x288]
10096ea60:     	ldr	x8, [x9]
10096ea64:     	add	x8, x8, #0x1
10096ea68:     	str	x8, [x9]
10096ea6c:     	mov	w8, #0x1                ; =1
10096ea70:     	str	x8, [x26]
10096ea74:     	str	xzr, [x26, #0x10]
10096ea78:     	ldr	x8, [x20]
10096ea7c:     	add	x8, x8, #0x1
10096ea80:     	str	x8, [x20]
10096ea84:     	str	x20, [x26, #0x18]
10096ea88:     	sub	x9, x26, #0x10
10096ea8c:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ea90:     	ldr	x10, [x10, #0x358]
10096ea94:     	ldr	x10, [x10, #0x270]
10096ea98:     	ldr	x10, [x10, #0x10]
10096ea9c:     	ldr	x10, [x10, #0x2e8]
10096eaa0:     	ldr	x11, [x10, #0x8]
10096eaa4:     	str	x9, [x11]
10096eaa8:     	ldur	x12, [x26, #-0x8]
10096eaac:     	and	x12, x12, #0x3
10096eab0:     	orr	x11, x12, x11
10096eab4:     	stp	x10, x11, [x26, #-0x10]
10096eab8:     	str	x9, [x10, #0x8]
10096eabc:     	ldr	x23, [sp, #0x90]
10096eac0:     	ldr	x27, [sp, #0xa8]
10096eac4:     	subs	x8, x8, #0x1
10096eac8:     	str	x8, [x20]
10096eacc:     	b.ne	0x10096eae0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xd2c>
10096ead0:     	ldr	x8, [x20, #0x8]
10096ead4:     	ldr	x8, [x8, #0x30]
10096ead8:     	mov	x0, x20
10096eadc:     	blr	x8
10096eae0:     	ldr	x8, [x26, #0x8]
10096eae4:     	ldr	x8, [x8, #0xe0]
10096eae8:     	mov	x0, x26
10096eaec:     	blr	x8
10096eaf0:     	str	x0, [sp, #0x78]
10096eaf4:     	cbz	x0, 0x1009700cc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2318>
10096eaf8:     	ldr	x8, [x26, #0x8]
10096eafc:     	ldr	x8, [x8, #0xe0]
10096eb00:     	mov	x0, x26
10096eb04:     	blr	x8
10096eb08:     	cbz	x0, 0x1009700e0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x232c>
10096eb0c:     	mov	x20, x0
10096eb10:     	sub	x1, x29, #0xa0
10096eb14:     	mov	x0, x21
10096eb18:     	mov	x2, x26
10096eb1c:     	bl	0x1009706ac <_UNPACK_ITERATOR_CHECK>
10096eb20:     	tbz	w0, #0x0, 0x1009700f4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2340>
10096eb24:     	ldr	x8, [x26]
10096eb28:     	subs	x8, x8, #0x1
10096eb2c:     	str	x8, [x26]
10096eb30:     	b.ne	0x10096eb44 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xd90>
10096eb34:     	ldr	x8, [x26, #0x8]
10096eb38:     	ldr	x8, [x8, #0x30]
10096eb3c:     	mov	x0, x26
10096eb40:     	blr	x8
10096eb44:     	ldr	x9, [sp, #0x78]
10096eb48:     	ldr	x8, [x9]
10096eb4c:     	add	x8, x8, #0x1
10096eb50:     	str	x8, [x9]
10096eb54:     	ldr	x8, [sp, #0x68]
10096eb58:     	cbz	x8, 0x10096eb88 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xdd4>
10096eb5c:     	ldr	x8, [sp, #0x68]
10096eb60:     	ldr	x8, [x8]
10096eb64:     	subs	x8, x8, #0x1
10096eb68:     	ldr	x10, [sp, #0x68]
10096eb6c:     	str	x8, [x10]
10096eb70:     	ldr	x0, [sp, #0x68]
10096eb74:     	b.ne	0x10096eb88 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xdd4>
10096eb78:     	ldr	x8, [x0, #0x8]
10096eb7c:     	ldr	x8, [x8, #0x30]
10096eb80:     	blr	x8
10096eb84:     	ldr	x9, [sp, #0x78]
10096eb88:     	ldr	x8, [x9]
10096eb8c:     	subs	x8, x8, #0x1
10096eb90:     	str	x8, [x9]
10096eb94:     	b.ne	0x10096eba8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xdf4>
10096eb98:     	ldr	x0, [sp, #0x78]
10096eb9c:     	ldr	x8, [x0, #0x8]
10096eba0:     	ldr	x8, [x8, #0x30]
10096eba4:     	blr	x8
10096eba8:     	ldr	x0, [x23, #0x10]
10096ebac:     	str	x20, [x23, #0x10]
10096ebb0:     	ldr	x8, [x20]
10096ebb4:     	add	x8, x8, #0x1
10096ebb8:     	str	x8, [x20]
10096ebbc:     	cbz	x0, 0x10096ebdc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xe28>
10096ebc0:     	ldr	x8, [x0]
10096ebc4:     	subs	x8, x8, #0x1
10096ebc8:     	str	x8, [x0]
10096ebcc:     	b.ne	0x10096ebdc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xe28>
10096ebd0:     	ldr	x8, [x0, #0x8]
10096ebd4:     	ldr	x8, [x8, #0x30]
10096ebd8:     	blr	x8
10096ebdc:     	ldr	x8, [x20]
10096ebe0:     	subs	x8, x8, #0x1
10096ebe4:     	str	x8, [x20]
10096ebe8:     	b.ne	0x10096ebfc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xe48>
10096ebec:     	ldr	x8, [x20, #0x8]
10096ebf0:     	ldr	x8, [x8, #0x30]
10096ebf4:     	mov	x0, x20
10096ebf8:     	blr	x8
10096ebfc:     	ldr	x20, [sp, #0x78]
10096ec00:     	mov	x0, x20
10096ec04:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ec08:     	ldr	x1, [x1, #0x230]
10096ec0c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10096ec10:     	cbz	w0, 0x10096ed84 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xfd0>
10096ec14:     	cmn	w0, #0x1
10096ec18:     	b.eq	0x10096febc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2108>
10096ec1c:     	mov	x0, x21
10096ec20:     	ldr	x1, [sp, #0x78]
10096ec24:     	bl	0x10256fa2c <_BUILTIN_LEN>
10096ec28:     	cbz	x0, 0x10096fed8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2124>
10096ec2c:     	mov	x27, x0
10096ec30:     	mov	x1, #0x0                ; =0
10096ec34:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
10096ec38:     	mov	x23, x0
10096ec3c:     	cmp	w0, #0x0
10096ec40:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ec44:     	ldr	x8, [x8, #0x3a0]
10096ec48:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ec4c:     	ldr	x9, [x9, #0x380]
10096ec50:     	csel	x26, x8, x9, ne
10096ec54:     	ldr	x8, [x26]
10096ec58:     	add	x8, x8, #0x1
10096ec5c:     	str	x8, [x26]
10096ec60:     	mov	x0, x26
10096ec64:     	bl	0x100969b7c <_CHECK_IF_TRUE>
10096ec68:     	mov	x20, x26
10096ec6c:     	cbz	w0, 0x10096ec9c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xee8>
10096ec70:     	cmn	w0, #0x1
10096ec74:     	b.eq	0x10096ff00 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x214c>
10096ec78:     	mov	x0, x27
10096ec7c:     	mov	w1, #0x32               ; =50
10096ec80:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
10096ec84:     	cmp	w0, #0x0
10096ec88:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ec8c:     	ldr	x8, [x8, #0x3a0]
10096ec90:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ec94:     	ldr	x9, [x9, #0x380]
10096ec98:     	csel	x20, x8, x9, ne
10096ec9c:     	ldr	x8, [x20]
10096eca0:     	add	x8, x8, #0x1
10096eca4:     	str	x8, [x20]
10096eca8:     	ldr	x8, [x27]
10096ecac:     	subs	x8, x8, #0x1
10096ecb0:     	str	x8, [x27]
10096ecb4:     	b.ne	0x10096ecc8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xf14>
10096ecb8:     	ldr	x8, [x27, #0x8]
10096ecbc:     	ldr	x8, [x8, #0x30]
10096ecc0:     	mov	x0, x27
10096ecc4:     	blr	x8
10096ecc8:     	ldr	x8, [x26]
10096eccc:     	subs	x8, x8, #0x1
10096ecd0:     	str	x8, [x26]
10096ecd4:     	b.ne	0x10096ed00 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xf4c>
10096ecd8:     	cmp	w23, #0x0
10096ecdc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ece0:     	ldr	x8, [x8, #0x3a0]
10096ece4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ece8:     	ldr	x9, [x9, #0x380]
10096ecec:     	csel	x8, x8, x9, ne
10096ecf0:     	ldr	x8, [x8, #0x8]
10096ecf4:     	ldr	x8, [x8, #0x30]
10096ecf8:     	mov	x0, x26
10096ecfc:     	blr	x8
10096ed00:     	mov	x0, x20
10096ed04:     	bl	0x100969b7c <_CHECK_IF_TRUE>
10096ed08:     	ldr	x8, [x20]
10096ed0c:     	subs	x8, x8, #0x1
10096ed10:     	str	x8, [x20]
10096ed14:     	ldr	x26, [sp, #0x90]
10096ed18:     	ldr	x27, [sp, #0xa8]
10096ed1c:     	b.ne	0x10096ed38 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xf84>
10096ed20:     	ldr	x8, [x20, #0x8]
10096ed24:     	ldr	x8, [x8, #0x30]
10096ed28:     	mov	x23, x0
10096ed2c:     	mov	x0, x20
10096ed30:     	blr	x8
10096ed34:     	mov	x0, x23
10096ed38:     	cbz	w0, 0x10096ed78 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xfc4>
10096ed3c:     	cmn	w0, #0x1
10096ed40:     	b.eq	0x10096febc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2108>
10096ed44:     	ldr	x0, [x26, #0x10]
10096ed48:     	mov	x1, x19
10096ed4c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10096ed50:     	cmn	w0, #0x1
10096ed54:     	b.eq	0x10096febc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2108>
10096ed58:     	cmp	w0, #0x0
10096ed5c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ed60:     	ldr	x8, [x8, #0x3a0]
10096ed64:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ed68:     	ldr	x9, [x9, #0x380]
10096ed6c:     	csel	x0, x9, x8, eq
10096ed70:     	bl	0x100969b7c <_CHECK_IF_TRUE>
10096ed74:     	cbnz	w0, 0x10096edb0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xffc>
10096ed78:     	ldr	x8, [sp, #0x78]
10096ed7c:     	str	x8, [sp, #0x68]
10096ed80:     	b	0x10096ed88 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xfd4>
10096ed84:     	str	x20, [sp, #0x68]
10096ed88:     	mov	x23, x22
10096ed8c:     	ldr	x26, [sp, #0x80]
10096ed90:     	mov	x25, x19
10096ed94:     	adrp	x19, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096ed98:     	add	x19, x19, #0xf78
10096ed9c:     	ldr	x8, [x28, #0x8]
10096eda0:     	ldr	x8, [x8, #0xe0]
10096eda4:     	ldr	x9, [sp, #0x88]
10096eda8:     	cbnz	x8, 0x10096e528 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x774>
10096edac:     	b	0x10096fe44 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2090>
10096edb0:     	cmn	w0, #0x1
10096edb4:     	b.eq	0x100970050 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x229c>
10096edb8:     	ldr	x0, [sp, #0x78]
10096edbc:     	bl	0x1024a773c <_MAKE_ITERATOR>
10096edc0:     	cbz	x0, 0x100970090 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x22dc>
10096edc4:     	mov	x20, x0
10096edc8:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
10096edcc:     	ldr	x9, [sp, #0x90]
10096edd0:     	stp	x0, x9, [x29, #-0x80]
10096edd4:     	ldr	x8, [x9]
10096edd8:     	add	x8, x8, #0x1
10096eddc:     	str	x8, [x9]
10096ede0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10096ede4:     	ldr	x1, [x8, #0xba0]
10096ede8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096edec:     	add	x8, x8, #0xcd0
10096edf0:     	ldr	x2, [x8, #0x220]
10096edf4:     	ldr	x3, [x8, #0x228]
10096edf8:     	ldr	x4, [x8]
10096edfc:     	sub	x5, x29, #0x80
10096ee00:     	adrp	x0, 0x100970000 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x224c>
10096ee04:     	add	x0, x0, #0x910
10096ee08:     	mov	w6, #0x2                ; =2
10096ee0c:     	mov	w7, #0x478              ; =1144
10096ee10:     	bl	0x102405f44 <_Nuitka_Generator_New>
10096ee14:     	mov	x26, x0
10096ee18:     	ldr	x8, [x20]
10096ee1c:     	subs	x8, x8, #0x1
10096ee20:     	str	x8, [x20]
10096ee24:     	b.ne	0x10096ee38 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1084>
10096ee28:     	ldr	x8, [x20, #0x8]
10096ee2c:     	ldr	x8, [x8, #0x30]
10096ee30:     	mov	x0, x20
10096ee34:     	blr	x8
10096ee38:     	mov	x0, x21
10096ee3c:     	mov	x1, x26
10096ee40:     	bl	0x10256f960 <_BUILTIN_ALL>
10096ee44:     	mov	x20, x0
10096ee48:     	ldr	x8, [x26]
10096ee4c:     	subs	x8, x8, #0x1
10096ee50:     	str	x8, [x26]
10096ee54:     	b.ne	0x10096ee68 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x10b4>
10096ee58:     	ldr	x8, [x26, #0x8]
10096ee5c:     	ldr	x8, [x8, #0x30]
10096ee60:     	mov	x0, x26
10096ee64:     	blr	x8
10096ee68:     	cbz	x20, 0x100970090 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x22dc>
10096ee6c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ee70:     	ldr	x8, [x8, #0x3a0]
10096ee74:     	cmp	x20, x8
10096ee78:     	b.eq	0x10096ef00 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x114c>
10096ee7c:     	mov	w26, #0x0               ; =0
10096ee80:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ee84:     	ldr	x8, [x8, #0x380]
10096ee88:     	cmp	x20, x8
10096ee8c:     	b.eq	0x10096ef04 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1150>
10096ee90:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ee94:     	ldr	x8, [x8, #0x388]
10096ee98:     	cmp	x20, x8
10096ee9c:     	b.eq	0x10096ef04 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1150>
10096eea0:     	ldr	x8, [x20, #0x8]
10096eea4:     	ldr	x9, [x8, #0x60]
10096eea8:     	cbz	x9, 0x10096eec4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1110>
10096eeac:     	ldr	x9, [x9, #0x48]
10096eeb0:     	cbz	x9, 0x10096eec4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1110>
10096eeb4:     	mov	x0, x20
10096eeb8:     	blr	x9
10096eebc:     	sxtw	x0, w0
10096eec0:     	b	0x10096eef8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1144>
10096eec4:     	ldr	x9, [x8, #0x70]
10096eec8:     	cbz	x9, 0x10096eee0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x112c>
10096eecc:     	ldr	x9, [x9]
10096eed0:     	cbz	x9, 0x10096eee0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x112c>
10096eed4:     	mov	x0, x20
10096eed8:     	blr	x9
10096eedc:     	b	0x10096eef8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1144>
10096eee0:     	ldr	x8, [x8, #0x68]
10096eee4:     	cbz	x8, 0x10096ef00 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x114c>
10096eee8:     	ldr	x8, [x8]
10096eeec:     	cbz	x8, 0x10096ef00 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x114c>
10096eef0:     	mov	x0, x20
10096eef4:     	blr	x8
10096eef8:     	cmp	x0, #0x0
10096eefc:     	b.le	0x10096f20c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1458>
10096ef00:     	mov	w26, #0x1               ; =1
10096ef04:     	ldr	x8, [x20]
10096ef08:     	subs	x8, x8, #0x1
10096ef0c:     	str	x8, [x20]
10096ef10:     	b.ne	0x10096ef24 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1170>
10096ef14:     	ldr	x8, [x20, #0x8]
10096ef18:     	ldr	x8, [x8, #0x30]
10096ef1c:     	mov	x0, x20
10096ef20:     	blr	x8
10096ef24:     	cbz	w26, 0x10096f1f4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1440>
10096ef28:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096ef2c:     	add	x8, x8, #0xf78
10096ef30:     	ldr	x2, [x8, #0x160]
10096ef34:     	mov	x0, x21
10096ef38:     	mov	x1, x22
10096ef3c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096ef40:     	cbz	x0, 0x1009700b0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x22fc>
10096ef44:     	mov	x26, x0
10096ef48:     	mov	w8, #0x4b               ; =75
10096ef4c:     	str	w8, [x24, #0x28]
10096ef50:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096ef54:     	ldr	x2, [x8, #0xe88]
10096ef58:     	mov	x0, x21
10096ef5c:     	mov	x1, x26
10096ef60:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10096ef64:     	mov	x20, x0
10096ef68:     	ldr	x8, [x26]
10096ef6c:     	subs	x8, x8, #0x1
10096ef70:     	str	x8, [x26]
10096ef74:     	b.ne	0x10096ef88 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x11d4>
10096ef78:     	ldr	x8, [x26, #0x8]
10096ef7c:     	ldr	x8, [x8, #0x30]
10096ef80:     	mov	x0, x26
10096ef84:     	blr	x8
10096ef88:     	cbz	x20, 0x1009700b0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x22fc>
10096ef8c:     	mov	x0, x20
10096ef90:     	bl	0x10240cddc <_BUILTIN_TYPE1>
10096ef94:     	mov	x26, x0
10096ef98:     	ldr	x8, [x20]
10096ef9c:     	subs	x8, x8, #0x1
10096efa0:     	str	x8, [x20]
10096efa4:     	b.ne	0x10096efb8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1204>
10096efa8:     	ldr	x8, [x20, #0x8]
10096efac:     	ldr	x8, [x8, #0x30]
10096efb0:     	mov	x0, x20
10096efb4:     	blr	x8
10096efb8:     	cbz	x26, 0x1009700b0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x22fc>
10096efbc:     	ldr	x8, [x26]
10096efc0:     	subs	x8, x8, #0x1
10096efc4:     	str	x8, [x26]
10096efc8:     	b.ne	0x10096efdc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1228>
10096efcc:     	ldr	x8, [x26, #0x8]
10096efd0:     	ldr	x8, [x8, #0x30]
10096efd4:     	mov	x0, x26
10096efd8:     	blr	x8
10096efdc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096efe0:     	ldr	x8, [x8, #0x238]
10096efe4:     	cmp	x26, x8
10096efe8:     	b.ne	0x10096f1f4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1440>
10096efec:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096eff0:     	ldr	x2, [x8, #0xe90]
10096eff4:     	mov	x0, x21
10096eff8:     	mov	x1, x22
10096effc:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
10096f000:     	cbz	x0, 0x100970208 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2454>
10096f004:     	mov	x26, x0
10096f008:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096f00c:     	add	x8, x8, #0xf78
10096f010:     	ldr	x0, [x8, #0x10]
10096f014:     	mov	x1, x26
10096f018:     	bl	0x10243412c <_RICH_COMPARE_LE_OBJECT_LONG_OBJECT>
10096f01c:     	mov	x20, x0
10096f020:     	cbz	x0, 0x100970194 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x23e0>
10096f024:     	mov	x0, x20
10096f028:     	bl	0x100969b7c <_CHECK_IF_TRUE>
10096f02c:     	cbz	w0, 0x10096f054 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x12a0>
10096f030:     	cmn	w0, #0x1
10096f034:     	b.eq	0x100970194 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x23e0>
10096f038:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096f03c:     	ldr	x1, [x8, #0xe98]
10096f040:     	mov	x0, x26
10096f044:     	bl	0x102433eb0 <_RICH_COMPARE_LE_OBJECT_OBJECT_LONG>
10096f048:     	mov	x27, x0
10096f04c:     	cbnz	x0, 0x10096f064 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x12b0>
10096f050:     	b	0x100970194 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x23e0>
10096f054:     	ldr	x8, [x20]
10096f058:     	add	x8, x8, #0x1
10096f05c:     	str	x8, [x20]
10096f060:     	mov	x27, x20
10096f064:     	ldr	x8, [x26]
10096f068:     	subs	x8, x8, #0x1
10096f06c:     	str	x8, [x26]
10096f070:     	b.ne	0x10096f084 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x12d0>
10096f074:     	ldr	x8, [x26, #0x8]
10096f078:     	ldr	x8, [x8, #0x30]
10096f07c:     	mov	x0, x26
10096f080:     	blr	x8
10096f084:     	ldr	x8, [x20]
10096f088:     	subs	x8, x8, #0x1
10096f08c:     	str	x8, [x20]
10096f090:     	b.ne	0x10096f0a4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x12f0>
10096f094:     	ldr	x8, [x20, #0x8]
10096f098:     	ldr	x8, [x8, #0x30]
10096f09c:     	mov	x0, x20
10096f0a0:     	blr	x8
10096f0a4:     	mov	x0, x27
10096f0a8:     	bl	0x100969b7c <_CHECK_IF_TRUE>
10096f0ac:     	mov	x20, x0
10096f0b0:     	ldr	x8, [x27]
10096f0b4:     	subs	x8, x8, #0x1
10096f0b8:     	str	x8, [x27]
10096f0bc:     	b.ne	0x10096f0d0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x131c>
10096f0c0:     	ldr	x8, [x27, #0x8]
10096f0c4:     	ldr	x8, [x8, #0x30]
10096f0c8:     	mov	x0, x27
10096f0cc:     	blr	x8
10096f0d0:     	cbz	w20, 0x10096f1f4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1440>
10096f0d4:     	cmn	w20, #0x1
10096f0d8:     	b.eq	0x1009700b0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x22fc>
10096f0dc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096f0e0:     	add	x8, x8, #0xf78
10096f0e4:     	ldr	x2, [x8, #0x160]
10096f0e8:     	mov	x0, x21
10096f0ec:     	mov	x1, x22
10096f0f0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096f0f4:     	cbz	x0, 0x100970244 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2490>
10096f0f8:     	mov	x26, x0
10096f0fc:     	mov	w8, #0x4d               ; =77
10096f100:     	str	w8, [x24, #0x28]
10096f104:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096f108:     	ldr	x2, [x8, #0xea0]
10096f10c:     	mov	x0, x21
10096f110:     	mov	x1, x26
10096f114:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10096f118:     	mov	x20, x0
10096f11c:     	ldr	x8, [x26]
10096f120:     	subs	x8, x8, #0x1
10096f124:     	str	x8, [x26]
10096f128:     	b.ne	0x10096f13c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1388>
10096f12c:     	ldr	x8, [x26, #0x8]
10096f130:     	ldr	x8, [x8, #0x30]
10096f134:     	mov	x0, x26
10096f138:     	blr	x8
10096f13c:     	cbz	x20, 0x100970244 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2490>
10096f140:     	ldr	x8, [sp, #0x60]
10096f144:     	cbz	x8, 0x10096f16c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x13b8>
10096f148:     	ldr	x9, [sp, #0x60]
10096f14c:     	ldr	x8, [x9]
10096f150:     	subs	x8, x8, #0x1
10096f154:     	str	x8, [x9]
10096f158:     	b.ne	0x10096f16c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x13b8>
10096f15c:     	ldr	x0, [sp, #0x60]
10096f160:     	ldr	x8, [x0, #0x8]
10096f164:     	ldr	x8, [x8, #0x30]
10096f168:     	blr	x8
10096f16c:     	mov	x0, x20
10096f170:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096f174:     	ldr	x1, [x1, #0x230]
10096f178:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10096f17c:     	cmn	w0, #0x1
10096f180:     	b.eq	0x100970264 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x24b0>
10096f184:     	cmp	w0, #0x0
10096f188:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096f18c:     	ldr	x8, [x8, #0x3a0]
10096f190:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096f194:     	ldr	x9, [x9, #0x380]
10096f198:     	csel	x0, x9, x8, eq
10096f19c:     	bl	0x100969b7c <_CHECK_IF_TRUE>
10096f1a0:     	cbz	w0, 0x10096f1f0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x143c>
10096f1a4:     	cmn	w0, #0x1
10096f1a8:     	b.eq	0x100970264 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x24b0>
10096f1ac:     	mov	x0, x21
10096f1b0:     	mov	x1, x20
10096f1b4:     	bl	0x10256fa2c <_BUILTIN_LEN>
10096f1b8:     	cbz	x0, 0x100970264 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x24b0>
10096f1bc:     	mov	x26, x0
10096f1c0:     	mov	w1, #0x14               ; =20
10096f1c4:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
10096f1c8:     	mov	x27, x0
10096f1cc:     	ldr	x8, [x26]
10096f1d0:     	subs	x8, x8, #0x1
10096f1d4:     	str	x8, [x26]
10096f1d8:     	b.ne	0x10096f1ec <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1438>
10096f1dc:     	ldr	x8, [x26, #0x8]
10096f1e0:     	ldr	x8, [x8, #0x30]
10096f1e4:     	mov	x0, x26
10096f1e8:     	blr	x8
10096f1ec:     	tbz	w27, #0x0, 0x10096f224 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1470>
10096f1f0:     	str	x20, [sp, #0x60]
10096f1f4:     	ldp	x8, x26, [sp, #0x78]
10096f1f8:     	str	x8, [sp, #0x68]
10096f1fc:     	mov	x23, x22
10096f200:     	ldr	x27, [sp, #0xa8]
10096f204:     	ldr	x28, [sp, #0x70]
10096f208:     	b	0x10096ed90 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0xfdc>
10096f20c:     	csetm	w26, ne
10096f210:     	ldr	x8, [x20]
10096f214:     	subs	x8, x8, #0x1
10096f218:     	str	x8, [x20]
10096f21c:     	b.ne	0x10096ef24 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1170>
10096f220:     	b	0x10096ef14 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1160>
10096f224:     	mov	x0, x20
10096f228:     	bl	0x1024a773c <_MAKE_ITERATOR>
10096f22c:     	cbz	x0, 0x100970264 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x24b0>
10096f230:     	mov	x26, x0
10096f234:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
10096f238:     	stur	x0, [x29, #-0x80]
10096f23c:     	sub	x0, x29, #0x80
10096f240:     	bl	0x100970838 <_MAKE_GENERATOR_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities$$$genexpr__2_genexpr>
10096f244:     	mov	x27, x0
10096f248:     	ldr	x8, [x26]
10096f24c:     	subs	x8, x8, #0x1
10096f250:     	str	x8, [x26]
10096f254:     	b.ne	0x10096f268 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x14b4>
10096f258:     	ldr	x8, [x26, #0x8]
10096f25c:     	ldr	x8, [x8, #0x30]
10096f260:     	mov	x0, x26
10096f264:     	blr	x8
10096f268:     	mov	x0, x21
10096f26c:     	mov	x1, x27
10096f270:     	bl	0x10256f960 <_BUILTIN_ALL>
10096f274:     	mov	x26, x0
10096f278:     	ldr	x8, [x27]
10096f27c:     	subs	x8, x8, #0x1
10096f280:     	str	x8, [x27]
10096f284:     	b.ne	0x10096f298 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x14e4>
10096f288:     	ldr	x8, [x27, #0x8]
10096f28c:     	ldr	x8, [x8, #0x30]
10096f290:     	mov	x0, x27
10096f294:     	blr	x8
10096f298:     	cbz	x26, 0x100970264 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x24b0>
10096f29c:     	mov	x0, x26
10096f2a0:     	bl	0x100969b7c <_CHECK_IF_TRUE>
10096f2a4:     	mov	x27, x0
10096f2a8:     	ldr	x8, [x26]
10096f2ac:     	subs	x8, x8, #0x1
10096f2b0:     	str	x8, [x26]
10096f2b4:     	b.ne	0x10096f2c8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1514>
10096f2b8:     	ldr	x8, [x26, #0x8]
10096f2bc:     	ldr	x8, [x8, #0x30]
10096f2c0:     	mov	x0, x26
10096f2c4:     	blr	x8
10096f2c8:     	cbz	w27, 0x10096f1f0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x143c>
10096f2cc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096f2d0:     	add	x8, x8, #0xf78
10096f2d4:     	ldr	x2, [x8, #0x160]
10096f2d8:     	mov	x0, x21
10096f2dc:     	mov	x1, x22
10096f2e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096f2e4:     	cbz	x0, 0x1009702b8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2504>
10096f2e8:     	mov	x27, x0
10096f2ec:     	mov	w8, #0x50               ; =80
10096f2f0:     	str	w8, [x24, #0x28]
10096f2f4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096f2f8:     	ldr	x2, [x8, #0xea8]
10096f2fc:     	mov	x0, x21
10096f300:     	mov	x1, x27
10096f304:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10096f308:     	mov	x26, x0
10096f30c:     	ldr	x8, [x27]
10096f310:     	subs	x8, x8, #0x1
10096f314:     	str	x8, [x27]
10096f318:     	b.ne	0x10096f32c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1578>
10096f31c:     	ldr	x8, [x27, #0x8]
10096f320:     	ldr	x8, [x8, #0x30]
10096f324:     	mov	x0, x27
10096f328:     	blr	x8
10096f32c:     	cbz	x26, 0x1009702b8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2504>
10096f330:     	ldr	x8, [sp, #0x58]
10096f334:     	cbz	x8, 0x10096f35c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x15a8>
10096f338:     	ldr	x9, [sp, #0x58]
10096f33c:     	ldr	x8, [x9]
10096f340:     	subs	x8, x8, #0x1
10096f344:     	str	x8, [x9]
10096f348:     	b.ne	0x10096f35c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x15a8>
10096f34c:     	ldr	x0, [sp, #0x58]
10096f350:     	ldr	x8, [x0, #0x8]
10096f354:     	ldr	x8, [x8, #0x30]
10096f358:     	blr	x8
10096f35c:     	mov	x0, x26
10096f360:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096f364:     	ldr	x1, [x1, #0x230]
10096f368:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10096f36c:     	cmn	w0, #0x1
10096f370:     	b.eq	0x10097028c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x24d8>
10096f374:     	cmp	w0, #0x0
10096f378:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096f37c:     	ldr	x8, [x8, #0x3a0]
10096f380:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096f384:     	ldr	x9, [x9, #0x380]
10096f388:     	csel	x0, x9, x8, eq
10096f38c:     	bl	0x100969b7c <_CHECK_IF_TRUE>
10096f390:     	cbz	w0, 0x10096f954 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1ba0>
10096f394:     	cmn	w0, #0x1
10096f398:     	b.eq	0x10097028c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x24d8>
10096f39c:     	mov	x0, x21
10096f3a0:     	mov	x1, x26
10096f3a4:     	bl	0x10256fa2c <_BUILTIN_LEN>
10096f3a8:     	cbz	x0, 0x10097028c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x24d8>
10096f3ac:     	mov	x27, x0
10096f3b0:     	mov	w1, #0x1                ; =1
10096f3b4:     	bl	0x10243e9b4 <_RICH_COMPARE_NE_CBOOL_LONG_DIGIT>
10096f3b8:     	mov	x23, x0
10096f3bc:     	ldr	x8, [x27]
10096f3c0:     	subs	x8, x8, #0x1
10096f3c4:     	str	x8, [x27]
10096f3c8:     	b.ne	0x10096f3dc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1628>
10096f3cc:     	ldr	x8, [x27, #0x8]
10096f3d0:     	ldr	x8, [x8, #0x30]
10096f3d4:     	mov	x0, x27
10096f3d8:     	blr	x8
10096f3dc:     	tbnz	w23, #0x0, 0x10096f954 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1ba0>
10096f3e0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096f3e4:     	add	x8, x8, #0xf78
10096f3e8:     	ldr	x2, [x8, #0x10]
10096f3ec:     	mov	x0, x21
10096f3f0:     	mov	x1, x26
10096f3f4:     	bl	0x100969c3c <_LOOKUP_SUBSCRIPT_CONST>
10096f3f8:     	cbz	x0, 0x10097028c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x24d8>
10096f3fc:     	mov	x27, x0
10096f400:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096f404:     	ldr	x1, [x1, #0x2c0]
10096f408:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10096f40c:     	mov	x23, x0
10096f410:     	ldr	x8, [x27]
10096f414:     	subs	x8, x8, #0x1
10096f418:     	str	x8, [x27]
10096f41c:     	b.ne	0x10096f430 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x167c>
10096f420:     	ldr	x8, [x27, #0x8]
10096f424:     	ldr	x8, [x8, #0x30]
10096f428:     	mov	x0, x27
10096f42c:     	blr	x8
10096f430:     	cmn	w23, #0x1
10096f434:     	b.eq	0x10097028c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x24d8>
10096f438:     	cmp	w23, #0x0
10096f43c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096f440:     	ldr	x8, [x8, #0x3a0]
10096f444:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096f448:     	ldr	x9, [x9, #0x380]
10096f44c:     	csel	x0, x9, x8, eq
10096f450:     	bl	0x100969b7c <_CHECK_IF_TRUE>
10096f454:     	cbz	w0, 0x10096f954 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1ba0>
10096f458:     	cmn	w0, #0x1
10096f45c:     	b.eq	0x10097028c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x24d8>
10096f460:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096f464:     	add	x8, x8, #0xf78
10096f468:     	ldr	x2, [x8, #0x10]
10096f46c:     	mov	x0, x21
10096f470:     	mov	x1, x26
10096f474:     	bl	0x100969c3c <_LOOKUP_SUBSCRIPT_CONST>
10096f478:     	cbz	x0, 0x100970328 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2574>
10096f47c:     	mov	x27, x0
10096f480:     	mov	x0, x21
10096f484:     	mov	x1, x27
10096f488:     	bl	0x10256fa2c <_BUILTIN_LEN>
10096f48c:     	mov	x25, x0
10096f490:     	ldr	x8, [x27]
10096f494:     	subs	x8, x8, #0x1
10096f498:     	str	x8, [x27]
10096f49c:     	b.ne	0x10096f4b0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x16fc>
10096f4a0:     	ldr	x8, [x27, #0x8]
10096f4a4:     	ldr	x8, [x8, #0x30]
10096f4a8:     	mov	x0, x27
10096f4ac:     	blr	x8
10096f4b0:     	cbz	x25, 0x100970328 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2574>
10096f4b4:     	mov	x0, x25
10096f4b8:     	mov	x1, #0x0                ; =0
10096f4bc:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
10096f4c0:     	mov	x28, x0
10096f4c4:     	cmp	w0, #0x0
10096f4c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096f4cc:     	ldr	x8, [x8, #0x3a0]
10096f4d0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096f4d4:     	ldr	x9, [x9, #0x380]
10096f4d8:     	csel	x23, x8, x9, ne
10096f4dc:     	ldr	x8, [x23]
10096f4e0:     	add	x8, x8, #0x1
10096f4e4:     	str	x8, [x23]
10096f4e8:     	mov	x0, x23
10096f4ec:     	bl	0x100969b7c <_CHECK_IF_TRUE>
10096f4f0:     	mov	x27, x23
10096f4f4:     	cbz	w0, 0x10096f524 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1770>
10096f4f8:     	cmn	w0, #0x1
10096f4fc:     	b.eq	0x1009704cc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2718>
10096f500:     	mov	x0, x25
10096f504:     	mov	w1, #0x28               ; =40
10096f508:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
10096f50c:     	cmp	w0, #0x0
10096f510:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096f514:     	ldr	x8, [x8, #0x3a0]
10096f518:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096f51c:     	ldr	x9, [x9, #0x380]
10096f520:     	csel	x27, x8, x9, ne
10096f524:     	ldr	x8, [x27]
10096f528:     	add	x8, x8, #0x1
10096f52c:     	str	x8, [x27]
10096f530:     	ldr	x8, [x25]
10096f534:     	subs	x8, x8, #0x1
10096f538:     	str	x8, [x25]
10096f53c:     	b.ne	0x10096f550 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x179c>
10096f540:     	ldr	x8, [x25, #0x8]
10096f544:     	ldr	x8, [x8, #0x30]
10096f548:     	mov	x0, x25
10096f54c:     	blr	x8
10096f550:     	ldr	x8, [x23]
10096f554:     	subs	x8, x8, #0x1
10096f558:     	str	x8, [x23]
10096f55c:     	b.ne	0x10096f588 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x17d4>
10096f560:     	cmp	w28, #0x0
10096f564:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096f568:     	ldr	x8, [x8, #0x3a0]
10096f56c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096f570:     	ldr	x9, [x9, #0x380]
10096f574:     	csel	x8, x8, x9, ne
10096f578:     	ldr	x8, [x8, #0x8]
10096f57c:     	ldr	x8, [x8, #0x30]
10096f580:     	mov	x0, x23
10096f584:     	blr	x8
10096f588:     	mov	x0, x27
10096f58c:     	bl	0x100969b7c <_CHECK_IF_TRUE>
10096f590:     	mov	x23, x0
10096f594:     	ldr	x8, [x27]
10096f598:     	subs	x8, x8, #0x1
10096f59c:     	str	x8, [x27]
10096f5a0:     	b.ne	0x10096f5b4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1800>
10096f5a4:     	ldr	x8, [x27, #0x8]
10096f5a8:     	ldr	x8, [x8, #0x30]
10096f5ac:     	mov	x0, x27
10096f5b0:     	blr	x8
10096f5b4:     	cbz	w23, 0x10096f954 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1ba0>
10096f5b8:     	cmn	w23, #0x1
10096f5bc:     	b.eq	0x10097028c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x24d8>
10096f5c0:     	ldr	x8, [sp, #0xa0]
10096f5c4:     	cbz	x8, 0x100970550 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x279c>
10096f5c8:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
10096f5cc:     	add	x23, x23, #0xeb8
10096f5d0:     	ldr	x27, [x23]
10096f5d4:     	mov	w0, #0x6                ; =6
10096f5d8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10096f5dc:     	str	x0, [sp, #0x60]
10096f5e0:     	mov	x1, x27
10096f5e4:     	ldr	x2, [sp, #0x80]
10096f5e8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10096f5ec:     	ldr	x23, [x23, #0x8]
10096f5f0:     	mov	w8, #0x53               ; =83
10096f5f4:     	str	w8, [x24, #0x28]
10096f5f8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10096f5fc:     	add	x8, x8, #0x300
10096f600:     	ldr	x1, [x8]
10096f604:     	mov	x0, x21
10096f608:     	ldr	x2, [sp, #0x78]
10096f60c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10096f610:     	mov	x27, x0
10096f614:     	mov	x0, x21
10096f618:     	mov	x1, x27
10096f61c:     	bl	0x102412794 <_MAKE_LIST>
10096f620:     	mov	x25, x0
10096f624:     	ldr	x8, [x27]
10096f628:     	subs	x8, x8, #0x1
10096f62c:     	str	x8, [x27]
10096f630:     	b.ne	0x10096f644 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1890>
10096f634:     	ldr	x8, [x27, #0x8]
10096f638:     	ldr	x8, [x8, #0x30]
10096f63c:     	mov	x0, x27
10096f640:     	blr	x8
10096f644:     	cbz	x25, 0x1009702f4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2540>
10096f648:     	ldr	x0, [sp, #0x60]
10096f64c:     	mov	x1, x23
10096f650:     	mov	x2, x25
10096f654:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10096f658:     	ldr	x8, [x25]
10096f65c:     	subs	x8, x8, #0x1
10096f660:     	str	x8, [x25]
10096f664:     	b.ne	0x10096f678 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x18c4>
10096f668:     	ldr	x8, [x25, #0x8]
10096f66c:     	ldr	x8, [x8, #0x30]
10096f670:     	mov	x0, x25
10096f674:     	blr	x8
10096f678:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096f67c:     	ldr	x8, [x8, #0xec8]
10096f680:     	str	x8, [sp, #0x58]
10096f684:     	ldr	x0, [sp, #0x78]
10096f688:     	bl	0x1024a773c <_MAKE_ITERATOR>
10096f68c:     	cbz	x0, 0x1009705a8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x27f4>
10096f690:     	mov	x25, x0
10096f694:     	mov	x0, x21
10096f698:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10096f69c:     	mov	x23, x0
10096f6a0:     	mov	x27, #0x0               ; =0
10096f6a4:     	ldr	x8, [x25, #0x8]
10096f6a8:     	ldr	x8, [x8, #0xe0]
10096f6ac:     	cbz	x8, 0x10096f790 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x19dc>
10096f6b0:     	mov	x0, x25
10096f6b4:     	blr	x8
10096f6b8:     	cbz	x0, 0x10096f7a0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x19ec>
10096f6bc:     	mov	x28, x0
10096f6c0:     	cbz	x27, 0x10096f714 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1960>
10096f6c4:     	ldr	x8, [x27]
10096f6c8:     	subs	x8, x8, #0x1
10096f6cc:     	str	x8, [x27]
10096f6d0:     	b.ne	0x10096f6e4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1930>
10096f6d4:     	ldr	x8, [x27, #0x8]
10096f6d8:     	ldr	x8, [x8, #0x30]
10096f6dc:     	mov	x0, x27
10096f6e0:     	blr	x8
10096f6e4:     	ldr	x8, [x28]
10096f6e8:     	add	x8, x8, #0x1
10096f6ec:     	str	x8, [x28]
10096f6f0:     	ldr	x8, [x27]
10096f6f4:     	subs	x8, x8, #0x1
10096f6f8:     	str	x8, [x27]
10096f6fc:     	b.ne	0x10096f720 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x196c>
10096f700:     	ldr	x8, [x27, #0x8]
10096f704:     	ldr	x8, [x8, #0x30]
10096f708:     	mov	x0, x27
10096f70c:     	blr	x8
10096f710:     	b	0x10096f720 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x196c>
10096f714:     	ldr	x8, [x28]
10096f718:     	add	x8, x8, #0x1
10096f71c:     	str	x8, [x28]
10096f720:     	ldr	x8, [sp, #0x90]
10096f724:     	ldr	x1, [x8, #0x10]
10096f728:     	cbz	x1, 0x100970360 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x25ac>
10096f72c:     	mov	x0, x21
10096f730:     	mov	x2, x28
10096f734:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
10096f738:     	cbz	x0, 0x1009702d8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2524>
10096f73c:     	mov	x27, x0
10096f740:     	mov	x0, x23
10096f744:     	mov	x1, x28
10096f748:     	mov	x2, x27
10096f74c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10096f750:     	str	w0, [sp, #0x68]
10096f754:     	ldr	x8, [x27]
10096f758:     	subs	x8, x8, #0x1
10096f75c:     	str	x8, [x27]
10096f760:     	b.ne	0x10096f774 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x19c0>
10096f764:     	ldr	x8, [x27, #0x8]
10096f768:     	ldr	x8, [x8, #0x30]
10096f76c:     	mov	x0, x27
10096f770:     	blr	x8
10096f774:     	ldr	w8, [sp, #0x68]
10096f778:     	cbnz	w8, 0x1009702d8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2524>
10096f77c:     	mov	x0, x21
10096f780:     	bl	0x10096dc28 <_CONSIDER_THREADING>
10096f784:     	mov	x27, x28
10096f788:     	tbnz	w0, #0x0, 0x10096f6a4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x18f0>
10096f78c:     	b	0x1009702d8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2524>
10096f790:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10096f794:     	add	x0, x0, #0x9c7
10096f798:     	mov	x1, x25
10096f79c:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10096f7a0:     	mov	x0, x21
10096f7a4:     	bl	0x10096d784 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10096f7a8:     	tbz	w0, #0x0, 0x100970604 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2850>
10096f7ac:     	ldr	x8, [x23]
10096f7b0:     	add	x8, x8, #0x1
10096f7b4:     	str	x8, [x23]
10096f7b8:     	ldr	x8, [x25]
10096f7bc:     	subs	x8, x8, #0x1
10096f7c0:     	str	x8, [x25]
10096f7c4:     	b.eq	0x10096f7e0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1a2c>
10096f7c8:     	ldr	x8, [x23]
10096f7cc:     	subs	x8, x8, #0x1
10096f7d0:     	str	x8, [x23]
10096f7d4:     	b.eq	0x10096f800 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1a4c>
10096f7d8:     	cbnz	x27, 0x10096f814 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1a60>
10096f7dc:     	b	0x10096f854 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1aa0>
10096f7e0:     	ldr	x8, [x25, #0x8]
10096f7e4:     	ldr	x8, [x8, #0x30]
10096f7e8:     	mov	x0, x25
10096f7ec:     	blr	x8
10096f7f0:     	ldr	x8, [x23]
10096f7f4:     	subs	x8, x8, #0x1
10096f7f8:     	str	x8, [x23]
10096f7fc:     	b.ne	0x10096f7d8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1a24>
10096f800:     	ldr	x8, [x23, #0x8]
10096f804:     	ldr	x8, [x8, #0x30]
10096f808:     	mov	x0, x23
10096f80c:     	blr	x8
10096f810:     	cbz	x27, 0x10096f854 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1aa0>
10096f814:     	ldr	x8, [x27]
10096f818:     	subs	x8, x8, #0x1
10096f81c:     	str	x8, [x27]
10096f820:     	b.ne	0x10096f838 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1a84>
10096f824:     	ldr	x8, [x27, #0x8]
10096f828:     	ldr	x8, [x8, #0x30]
10096f82c:     	mov	x0, x27
10096f830:     	blr	x8
10096f834:     	ldr	x8, [x27]
10096f838:     	subs	x8, x8, #0x1
10096f83c:     	str	x8, [x27]
10096f840:     	b.ne	0x10096f854 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1aa0>
10096f844:     	ldr	x8, [x27, #0x8]
10096f848:     	ldr	x8, [x8, #0x30]
10096f84c:     	mov	x0, x27
10096f850:     	blr	x8
10096f854:     	ldp	x1, x0, [sp, #0x58]
10096f858:     	mov	x2, x23
10096f85c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10096f860:     	ldr	x8, [x23]
10096f864:     	subs	x8, x8, #0x1
10096f868:     	str	x8, [x23]
10096f86c:     	b.ne	0x10096f880 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1acc>
10096f870:     	ldr	x8, [x23, #0x8]
10096f874:     	ldr	x8, [x8, #0x30]
10096f878:     	mov	x0, x23
10096f87c:     	blr	x8
10096f880:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096f884:     	ldr	x23, [x8, #0xe90]
10096f888:     	mov	x0, x21
10096f88c:     	mov	x1, x22
10096f890:     	mov	x2, x23
10096f894:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
10096f898:     	cbz	x0, 0x1009705d0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x281c>
10096f89c:     	mov	x27, x0
10096f8a0:     	ldr	x0, [sp, #0x60]
10096f8a4:     	mov	x1, x23
10096f8a8:     	mov	x2, x27
10096f8ac:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10096f8b0:     	ldr	x8, [x27]
10096f8b4:     	subs	x8, x8, #0x1
10096f8b8:     	str	x8, [x27]
10096f8bc:     	b.ne	0x10096f8d0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1b1c>
10096f8c0:     	ldr	x8, [x27, #0x8]
10096f8c4:     	ldr	x8, [x8, #0x30]
10096f8c8:     	mov	x0, x27
10096f8cc:     	blr	x8
10096f8d0:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
10096f8d4:     	add	x23, x23, #0xed0
10096f8d8:     	ldr	x1, [x23]
10096f8dc:     	ldr	x0, [sp, #0x60]
10096f8e0:     	mov	x2, x20
10096f8e4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10096f8e8:     	ldr	x23, [x23, #0x8]
10096f8ec:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096f8f0:     	add	x8, x8, #0xf78
10096f8f4:     	ldr	x2, [x8, #0x10]
10096f8f8:     	mov	x0, x21
10096f8fc:     	mov	x1, x26
10096f900:     	bl	0x100969c3c <_LOOKUP_SUBSCRIPT_CONST>
10096f904:     	cbz	x0, 0x1009705d0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x281c>
10096f908:     	mov	x27, x0
10096f90c:     	ldr	x0, [sp, #0x60]
10096f910:     	mov	x1, x23
10096f914:     	mov	x2, x27
10096f918:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10096f91c:     	ldr	x8, [x27]
10096f920:     	subs	x8, x8, #0x1
10096f924:     	str	x8, [x27]
10096f928:     	b.ne	0x10096f93c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1b88>
10096f92c:     	ldr	x8, [x27, #0x8]
10096f930:     	ldr	x8, [x8, #0x30]
10096f934:     	mov	x0, x27
10096f938:     	blr	x8
10096f93c:     	ldr	x0, [sp, #0xa0]
10096f940:     	ldr	x1, [sp, #0x60]
10096f944:     	bl	0x10241197c <_LIST_APPEND1>
10096f948:     	mov	x0, x21
10096f94c:     	bl	0x10096dc28 <_CONSIDER_THREADING>
10096f950:     	cbz	w0, 0x100970624 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2870>
10096f954:     	str	x26, [sp, #0x58]
10096f958:     	b	0x10096f1f0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x143c>
10096f95c:     	mov	x9, x26
10096f960:     	ldp	x26, x20, [sp, #0x58]
10096f964:     	ldr	x8, [sp, #0x68]
10096f968:     	stp	x8, x9, [sp, #0x78]
10096f96c:     	mov	x22, x23
10096f970:     	str	x27, [sp, #0x88]
10096f974:     	ldr	x27, [sp, #0xa8]
10096f978:     	mov	x0, x21
10096f97c:     	bl	0x10096d784 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10096f980:     	tbz	w0, #0x0, 0x10096fe78 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x20c4>
10096f984:     	ldr	x9, [sp, #0x88]
10096f988:     	cbz	x9, 0x10096f9ac <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1bf8>
10096f98c:     	ldr	x8, [x9]
10096f990:     	subs	x8, x8, #0x1
10096f994:     	str	x8, [x9]
10096f998:     	b.ne	0x10096f9ac <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1bf8>
10096f99c:     	ldr	x8, [x9, #0x8]
10096f9a0:     	ldr	x8, [x8, #0x30]
10096f9a4:     	ldr	x0, [sp, #0x88]
10096f9a8:     	blr	x8
10096f9ac:     	str	x22, [sp, #0x68]
10096f9b0:     	ldr	x8, [x28]
10096f9b4:     	subs	x8, x8, #0x1
10096f9b8:     	str	x8, [x28]
10096f9bc:     	ldr	x23, [sp, #0x90]
10096f9c0:     	b.ne	0x10096f9d4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1c20>
10096f9c4:     	ldr	x8, [x28, #0x8]
10096f9c8:     	ldr	x8, [x8, #0x30]
10096f9cc:     	mov	x0, x28
10096f9d0:     	blr	x8
10096f9d4:     	ldr	x10, [sp, #0xa0]
10096f9d8:     	cbz	x10, 0x10096fbdc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1e28>
10096f9dc:     	ldr	x8, [x10]
10096f9e0:     	add	x8, x8, #0x1
10096f9e4:     	str	x8, [x10]
10096f9e8:     	ldr	x8, [x21, #0x38]
10096f9ec:     	ldr	x9, [x8, #0x8]
10096f9f0:     	ldp	x21, x9, [x9, #0x28]
10096f9f4:     	str	x9, [x8, #0x8]
10096f9f8:     	mov	w8, #-0x1               ; =-1
10096f9fc:     	str	w8, [x21, #0x40]
10096fa00:     	ldr	x0, [x21, #0x10]
10096fa04:     	mov	x22, x10
10096fa08:     	cbz	x0, 0x10096fa2c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1c78>
10096fa0c:     	str	xzr, [x21, #0x10]
10096fa10:     	ldr	x8, [x0]
10096fa14:     	subs	x8, x8, #0x1
10096fa18:     	str	x8, [x0]
10096fa1c:     	b.ne	0x10096fa2c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1c78>
10096fa20:     	ldr	x8, [x0, #0x8]
10096fa24:     	ldr	x8, [x8, #0x30]
10096fa28:     	blr	x8
10096fa2c:     	ldr	x8, [x21]
10096fa30:     	subs	x8, x8, #0x1
10096fa34:     	str	x8, [x21]
10096fa38:     	ldr	x0, [sp, #0x88]
10096fa3c:     	b.eq	0x10096fc44 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1e90>
10096fa40:     	str	xzr, [x21, #0x88]
10096fa44:     	ldr	x8, [x27]
10096fa48:     	subs	x8, x8, #0x1
10096fa4c:     	str	x8, [x27]
10096fa50:     	b.eq	0x10096fc6c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1eb8>
10096fa54:     	ldr	x8, [x22]
10096fa58:     	subs	x8, x8, #0x1
10096fa5c:     	str	x8, [x22]
10096fa60:     	b.eq	0x10096fc90 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1edc>
10096fa64:     	ldr	x19, [sp, #0x98]
10096fa68:     	cbnz	x0, 0x10096fcac <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1ef8>
10096fa6c:     	b	0x10096fcc8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1f14>
10096fa70:     	ldr	q0, [x21, #0x60]
10096fa74:     	stur	q0, [x29, #-0xa0]
10096fa78:     	ldr	x8, [x21, #0x70]
10096fa7c:     	stur	x8, [x29, #-0x90]
10096fa80:     	stp	xzr, xzr, [x21, #0x68]
10096fa84:     	str	xzr, [x21, #0x60]
10096fa88:     	mov	w27, #0x43              ; =67
10096fa8c:     	b	0x10096ffa0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x21ec>
10096fa90:     	ldr	q0, [x21, #0x60]
10096fa94:     	stur	q0, [x29, #-0xa0]
10096fa98:     	ldr	x8, [x21, #0x70]
10096fa9c:     	stur	x8, [x29, #-0x90]
10096faa0:     	stp	xzr, xzr, [x21, #0x68]
10096faa4:     	str	xzr, [x21, #0x60]
10096faa8:     	mov	w27, #0x3f              ; =63
10096faac:     	mov	x9, x26
10096fab0:     	b	0x10096fbd0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1e1c>
10096fab4:     	ldr	q0, [x21, #0x60]
10096fab8:     	stur	q0, [x29, #-0xa0]
10096fabc:     	ldr	x8, [x21, #0x70]
10096fac0:     	stur	x8, [x29, #-0x90]
10096fac4:     	stp	xzr, xzr, [x21, #0x68]
10096fac8:     	str	xzr, [x21, #0x60]
10096facc:     	mov	w27, #0x41              ; =65
10096fad0:     	mov	x9, x26
10096fad4:     	mov	x10, x23
10096fad8:     	b	0x10096ffa4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x21f0>
10096fadc:     	ldr	q0, [x21, #0x60]
10096fae0:     	stur	q0, [x29, #-0xa0]
10096fae4:     	ldr	x8, [x21, #0x70]
10096fae8:     	stur	x8, [x29, #-0x90]
10096faec:     	stp	xzr, xzr, [x21, #0x68]
10096faf0:     	str	xzr, [x21, #0x60]
10096faf4:     	ldr	x8, [x20]
10096faf8:     	subs	x8, x8, #0x1
10096fafc:     	str	x8, [x20]
10096fb00:     	b.ne	0x10096fb14 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1d60>
10096fb04:     	ldr	x8, [x20, #0x8]
10096fb08:     	ldr	x8, [x8, #0x30]
10096fb0c:     	mov	x0, x20
10096fb10:     	blr	x8
10096fb14:     	mov	w27, #0x41              ; =65
10096fb18:     	mov	x9, x26
10096fb1c:     	b	0x10096fb60 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1dac>
10096fb20:     	ldr	q0, [x21, #0x60]
10096fb24:     	stur	q0, [x29, #-0xa0]
10096fb28:     	ldr	x8, [x21, #0x70]
10096fb2c:     	stur	x8, [x29, #-0x90]
10096fb30:     	stp	xzr, xzr, [x21, #0x68]
10096fb34:     	str	xzr, [x21, #0x60]
10096fb38:     	ldr	x8, [x20]
10096fb3c:     	subs	x8, x8, #0x1
10096fb40:     	str	x8, [x20]
10096fb44:     	b.ne	0x10096fb58 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1da4>
10096fb48:     	ldr	x8, [x20, #0x8]
10096fb4c:     	ldr	x8, [x8, #0x30]
10096fb50:     	mov	x0, x20
10096fb54:     	blr	x8
10096fb58:     	mov	w27, #0x41              ; =65
10096fb5c:     	ldr	x9, [sp, #0x78]
10096fb60:     	ldr	x10, [sp, #0x88]
10096fb64:     	ldr	x28, [sp, #0x70]
10096fb68:     	b	0x10096ffa4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x21f0>
10096fb6c:     	ldr	q0, [x21, #0x60]
10096fb70:     	stur	q0, [x29, #-0xa0]
10096fb74:     	ldr	x8, [x21, #0x70]
10096fb78:     	stur	x8, [x29, #-0x90]
10096fb7c:     	stp	xzr, xzr, [x21, #0x68]
10096fb80:     	str	xzr, [x21, #0x60]
10096fb84:     	mov	w27, #0x41              ; =65
10096fb88:     	ldr	x9, [sp, #0x78]
10096fb8c:     	b	0x10096fbd0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1e1c>
10096fb90:     	ldr	q0, [x21, #0x60]
10096fb94:     	stur	q0, [x29, #-0xa0]
10096fb98:     	ldr	x8, [x21, #0x70]
10096fb9c:     	stur	x8, [x29, #-0x90]
10096fba0:     	stp	xzr, xzr, [x21, #0x68]
10096fba4:     	str	xzr, [x21, #0x60]
10096fba8:     	mov	w27, #0x42              ; =66
10096fbac:     	mov	x22, x23
10096fbb0:     	b	0x10096ffa0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x21ec>
10096fbb4:     	ldr	q0, [x21, #0x60]
10096fbb8:     	stur	q0, [x29, #-0xa0]
10096fbbc:     	ldr	x8, [x21, #0x70]
10096fbc0:     	stur	x8, [x29, #-0x90]
10096fbc4:     	stp	xzr, xzr, [x21, #0x68]
10096fbc8:     	str	xzr, [x21, #0x60]
10096fbcc:     	mov	w27, #0x42              ; =66
10096fbd0:     	mov	x22, x23
10096fbd4:     	ldr	x10, [sp, #0x88]
10096fbd8:     	b	0x10096ffa4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x21f0>
10096fbdc:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096fbe0:     	ldr	x2, [x8, #0xeb0]
10096fbe4:     	sub	x1, x29, #0xa0
10096fbe8:     	mov	x0, x21
10096fbec:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10096fbf0:     	ldur	x8, [x29, #-0xa0]
10096fbf4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096fbf8:     	ldr	x9, [x9, #0x388]
10096fbfc:     	cmp	x8, x9
10096fc00:     	b.eq	0x10096fc20 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1e6c>
10096fc04:     	cbz	x8, 0x10096fc20 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1e6c>
10096fc08:     	sub	x8, x29, #0xa0
10096fc0c:     	sub	x1, x29, #0xa0
10096fc10:     	orr	x2, x8, #0x8
10096fc14:     	add	x3, x8, #0x10
10096fc18:     	mov	x0, x21
10096fc1c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10096fc20:     	ldur	x1, [x29, #-0x98]
10096fc24:     	ldr	x0, [x21, #0x140]
10096fc28:     	bl	0x10096aad8 <_CHAIN_EXCEPTION>
10096fc2c:     	str	xzr, [sp, #0xa0]
10096fc30:     	mov	w27, #0x56              ; =86
10096fc34:     	ldp	x9, x10, [sp, #0x80]
10096fc38:     	ldr	x22, [sp, #0x68]
10096fc3c:     	ldr	x11, [sp, #0x78]
10096fc40:     	b	0x10096e094 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2e0>
10096fc44:     	ldr	x8, [x21, #0x8]
10096fc48:     	ldr	x8, [x8, #0x30]
10096fc4c:     	mov	x0, x21
10096fc50:     	blr	x8
10096fc54:     	ldr	x0, [sp, #0x88]
10096fc58:     	str	xzr, [x21, #0x88]
10096fc5c:     	ldr	x8, [x27]
10096fc60:     	subs	x8, x8, #0x1
10096fc64:     	str	x8, [x27]
10096fc68:     	b.ne	0x10096fa54 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1ca0>
10096fc6c:     	ldr	x8, [x27, #0x8]
10096fc70:     	ldr	x8, [x8, #0x30]
10096fc74:     	mov	x0, x27
10096fc78:     	blr	x8
10096fc7c:     	ldr	x0, [sp, #0x88]
10096fc80:     	ldr	x8, [x22]
10096fc84:     	subs	x8, x8, #0x1
10096fc88:     	str	x8, [x22]
10096fc8c:     	b.ne	0x10096fa64 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1cb0>
10096fc90:     	mov	x0, x22
10096fc94:     	ldr	x8, [x22, #0x8]
10096fc98:     	ldr	x8, [x8, #0x30]
10096fc9c:     	blr	x8
10096fca0:     	ldr	x0, [sp, #0x88]
10096fca4:     	ldr	x19, [sp, #0x98]
10096fca8:     	cbz	x0, 0x10096fcc8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1f14>
10096fcac:     	ldr	x8, [x0]
10096fcb0:     	subs	x8, x8, #0x1
10096fcb4:     	str	x8, [x0]
10096fcb8:     	b.ne	0x10096fcc8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1f14>
10096fcbc:     	ldr	x8, [x0, #0x8]
10096fcc0:     	ldr	x8, [x8, #0x30]
10096fcc4:     	blr	x8
10096fcc8:     	ldr	x0, [sp, #0x80]
10096fccc:     	cbz	x0, 0x10096fcec <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1f38>
10096fcd0:     	ldr	x8, [x0]
10096fcd4:     	subs	x8, x8, #0x1
10096fcd8:     	str	x8, [x0]
10096fcdc:     	b.ne	0x10096fcec <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1f38>
10096fce0:     	ldr	x8, [x0, #0x8]
10096fce4:     	ldr	x8, [x8, #0x30]
10096fce8:     	blr	x8
10096fcec:     	ldr	x0, [sp, #0x68]
10096fcf0:     	cbz	x0, 0x10096fd10 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1f5c>
10096fcf4:     	ldr	x8, [x0]
10096fcf8:     	subs	x8, x8, #0x1
10096fcfc:     	str	x8, [x0]
10096fd00:     	b.ne	0x10096fd10 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1f5c>
10096fd04:     	ldr	x8, [x0, #0x8]
10096fd08:     	ldr	x8, [x8, #0x30]
10096fd0c:     	blr	x8
10096fd10:     	ldr	x0, [sp, #0x78]
10096fd14:     	cbz	x0, 0x10096fd34 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1f80>
10096fd18:     	ldr	x8, [x0]
10096fd1c:     	subs	x8, x8, #0x1
10096fd20:     	str	x8, [x0]
10096fd24:     	b.ne	0x10096fd34 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1f80>
10096fd28:     	ldr	x8, [x0, #0x8]
10096fd2c:     	ldr	x8, [x8, #0x30]
10096fd30:     	blr	x8
10096fd34:     	ldr	x8, [x23]
10096fd38:     	subs	x8, x8, #0x1
10096fd3c:     	str	x8, [x23]
10096fd40:     	b.ne	0x10096fd54 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1fa0>
10096fd44:     	ldr	x8, [x23, #0x8]
10096fd48:     	ldr	x8, [x8, #0x30]
10096fd4c:     	mov	x0, x23
10096fd50:     	blr	x8
10096fd54:     	cbz	x20, 0x10096fd78 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1fc4>
10096fd58:     	ldr	x8, [x20]
10096fd5c:     	subs	x8, x8, #0x1
10096fd60:     	str	x8, [x20]
10096fd64:     	b.ne	0x10096fd78 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1fc4>
10096fd68:     	ldr	x8, [x20, #0x8]
10096fd6c:     	ldr	x8, [x8, #0x30]
10096fd70:     	mov	x0, x20
10096fd74:     	blr	x8
10096fd78:     	cbz	x26, 0x10096fd9c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1fe8>
10096fd7c:     	ldr	x8, [x26]
10096fd80:     	subs	x8, x8, #0x1
10096fd84:     	str	x8, [x26]
10096fd88:     	b.ne	0x10096fd9c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1fe8>
10096fd8c:     	ldr	x8, [x26, #0x8]
10096fd90:     	ldr	x8, [x8, #0x30]
10096fd94:     	mov	x0, x26
10096fd98:     	blr	x8
10096fd9c:     	ldr	x8, [x19]
10096fda0:     	subs	x8, x8, #0x1
10096fda4:     	str	x8, [x19]
10096fda8:     	mov	x0, x22
10096fdac:     	b.ne	0x10096e408 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x654>
10096fdb0:     	b	0x10096e3f0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x63c>
10096fdb4:     	ldr	q0, [x21, #0x60]
10096fdb8:     	stur	q0, [x29, #-0xa0]
10096fdbc:     	ldr	x8, [x21, #0x70]
10096fdc0:     	stur	x8, [x29, #-0x90]
10096fdc4:     	stp	xzr, xzr, [x21, #0x68]
10096fdc8:     	str	xzr, [x21, #0x60]
10096fdcc:     	b	0x10096fe08 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2054>
10096fdd0:     	ldr	q0, [x21, #0x60]
10096fdd4:     	stur	q0, [x29, #-0xa0]
10096fdd8:     	ldr	x8, [x21, #0x70]
10096fddc:     	stur	x8, [x29, #-0x90]
10096fde0:     	stp	xzr, xzr, [x21, #0x68]
10096fde4:     	str	xzr, [x21, #0x60]
10096fde8:     	ldr	x8, [x20]
10096fdec:     	subs	x8, x8, #0x1
10096fdf0:     	str	x8, [x20]
10096fdf4:     	b.ne	0x10096fe08 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2054>
10096fdf8:     	ldr	x8, [x20, #0x8]
10096fdfc:     	ldr	x8, [x8, #0x30]
10096fe00:     	mov	x0, x20
10096fe04:     	blr	x8
10096fe08:     	ldur	q0, [x29, #-0xa0]
10096fe0c:     	stur	q0, [x29, #-0xc0]
10096fe10:     	ldur	x8, [x29, #-0x90]
10096fe14:     	stur	x8, [x29, #-0xb0]
10096fe18:     	ldur	q0, [x29, #-0xc0]
10096fe1c:     	stur	q0, [x29, #-0xa0]
10096fe20:     	ldur	x8, [x29, #-0xb0]
10096fe24:     	stur	x8, [x29, #-0x90]
10096fe28:     	mov	w27, #0x45              ; =69
10096fe2c:     	b	0x10096ffa0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x21ec>
10096fe30:     	stp	xzr, xzr, [sp, #0x58]
10096fe34:     	str	xzr, [sp, #0x68]
10096fe38:     	mov	x23, #0x0               ; =0
10096fe3c:     	mov	x26, #0x0               ; =0
10096fe40:     	mov	x9, #0x0                ; =0
10096fe44:     	str	x9, [sp, #0x88]
10096fe48:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10096fe4c:     	add	x0, x0, #0x9c7
10096fe50:     	mov	x1, x28
10096fe54:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10096fe58:     	mov	x9, x26
10096fe5c:     	ldp	x26, x20, [sp, #0x58]
10096fe60:     	ldr	x8, [sp, #0x68]
10096fe64:     	stp	x8, x9, [sp, #0x78]
10096fe68:     	mov	x22, x23
10096fe6c:     	mov	x0, x21
10096fe70:     	bl	0x10096d784 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10096fe74:     	tbnz	w0, #0x0, 0x10096f984 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1bd0>
10096fe78:     	ldr	q0, [x21, #0x60]
10096fe7c:     	stur	q0, [x29, #-0xa0]
10096fe80:     	ldr	x8, [x21, #0x70]
10096fe84:     	stur	x8, [x29, #-0x90]
10096fe88:     	stp	xzr, xzr, [x21, #0x68]
10096fe8c:     	str	xzr, [x21, #0x60]
10096fe90:     	mov	w27, #0x3e              ; =62
10096fe94:     	ldur	q0, [x29, #-0xa0]
10096fe98:     	str	q0, [sp, #0xd0]
10096fe9c:     	ldur	x8, [x29, #-0x90]
10096fea0:     	str	x8, [sp, #0xe0]
10096fea4:     	stp	xzr, xzr, [x29, #-0x98]
10096fea8:     	stur	xzr, [x29, #-0xa0]
10096feac:     	ldp	x9, x10, [sp, #0x80]
10096feb0:     	ldr	x11, [sp, #0x78]
10096feb4:     	cbnz	x10, 0x10096ffc4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2210>
10096feb8:     	b	0x10096fffc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2248>
10096febc:     	ldr	q0, [x21, #0x60]
10096fec0:     	stur	q0, [x29, #-0xa0]
10096fec4:     	ldr	x8, [x21, #0x70]
10096fec8:     	stur	x8, [x29, #-0x90]
10096fecc:     	stp	xzr, xzr, [x21, #0x68]
10096fed0:     	str	xzr, [x21, #0x60]
10096fed4:     	b	0x10096ff94 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x21e0>
10096fed8:     	ldr	q0, [x21, #0x60]
10096fedc:     	stur	q0, [x29, #-0xa0]
10096fee0:     	ldr	x8, [x21, #0x70]
10096fee4:     	stur	x8, [x29, #-0x90]
10096fee8:     	stp	xzr, xzr, [x21, #0x68]
10096feec:     	str	xzr, [x21, #0x60]
10096fef0:     	stur	x8, [x29, #-0x70]
10096fef4:     	ldur	q0, [x29, #-0xa0]
10096fef8:     	stur	q0, [x29, #-0x80]
10096fefc:     	b	0x10096ff84 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x21d0>
10096ff00:     	ldr	q0, [x21, #0x60]
10096ff04:     	stur	q0, [x29, #-0xa0]
10096ff08:     	ldr	x8, [x21, #0x70]
10096ff0c:     	stp	xzr, xzr, [x21, #0x68]
10096ff10:     	str	xzr, [x21, #0x60]
10096ff14:     	stur	x8, [x29, #-0x70]
10096ff18:     	ldur	q0, [x29, #-0xa0]
10096ff1c:     	stur	q0, [x29, #-0x80]
10096ff20:     	stp	xzr, xzr, [x29, #-0x98]
10096ff24:     	stur	xzr, [x29, #-0xa0]
10096ff28:     	ldr	x8, [x27]
10096ff2c:     	subs	x8, x8, #0x1
10096ff30:     	str	x8, [x27]
10096ff34:     	b.ne	0x10096ff48 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2194>
10096ff38:     	ldr	x8, [x27, #0x8]
10096ff3c:     	ldr	x8, [x8, #0x30]
10096ff40:     	mov	x0, x27
10096ff44:     	blr	x8
10096ff48:     	ldr	x8, [x26]
10096ff4c:     	subs	x8, x8, #0x1
10096ff50:     	str	x8, [x26]
10096ff54:     	ldr	x28, [sp, #0x70]
10096ff58:     	b.ne	0x10096ff84 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x21d0>
10096ff5c:     	cmp	w23, #0x0
10096ff60:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ff64:     	ldr	x8, [x8, #0x3a0]
10096ff68:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096ff6c:     	ldr	x9, [x9, #0x380]
10096ff70:     	csel	x8, x8, x9, ne
10096ff74:     	ldr	x8, [x8, #0x8]
10096ff78:     	ldr	x8, [x8, #0x30]
10096ff7c:     	mov	x0, x26
10096ff80:     	blr	x8
10096ff84:     	ldur	q0, [x29, #-0x80]
10096ff88:     	stur	q0, [x29, #-0xa0]
10096ff8c:     	ldur	x8, [x29, #-0x70]
10096ff90:     	stur	x8, [x29, #-0x90]
10096ff94:     	mov	w27, #0x46              ; =70
10096ff98:     	ldr	x8, [sp, #0x78]
10096ff9c:     	str	x8, [sp, #0x68]
10096ffa0:     	ldp	x9, x10, [sp, #0x80]
10096ffa4:     	ldur	q0, [x29, #-0xa0]
10096ffa8:     	str	q0, [sp, #0xd0]
10096ffac:     	ldur	x8, [x29, #-0x90]
10096ffb0:     	str	x8, [sp, #0xe0]
10096ffb4:     	stp	xzr, xzr, [x29, #-0x98]
10096ffb8:     	stur	xzr, [x29, #-0xa0]
10096ffbc:     	ldp	x20, x11, [sp, #0x60]
10096ffc0:     	ldr	x26, [sp, #0x58]
10096ffc4:     	ldr	x8, [x10]
10096ffc8:     	subs	x8, x8, #0x1
10096ffcc:     	str	x8, [x10]
10096ffd0:     	b.ne	0x10096fffc <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2248>
10096ffd4:     	ldr	x8, [x10, #0x8]
10096ffd8:     	ldr	x8, [x8, #0x30]
10096ffdc:     	mov	x23, x9
10096ffe0:     	mov	x25, x10
10096ffe4:     	mov	x19, x11
10096ffe8:     	mov	x0, x10
10096ffec:     	blr	x8
10096fff0:     	mov	x11, x19
10096fff4:     	mov	x10, x25
10096fff8:     	mov	x9, x23
10096fffc:     	ldr	x8, [x28]
100970000:     	subs	x8, x8, #0x1
100970004:     	str	x8, [x28]
100970008:     	b.ne	0x10097003c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2288>
10097000c:     	ldr	x8, [x28, #0x8]
100970010:     	ldr	x8, [x8, #0x30]
100970014:     	mov	x23, x9
100970018:     	mov	x25, x22
10097001c:     	mov	x22, x10
100970020:     	mov	x19, x11
100970024:     	mov	x0, x28
100970028:     	blr	x8
10097002c:     	mov	x11, x19
100970030:     	mov	x10, x22
100970034:     	mov	x22, x25
100970038:     	mov	x9, x23
10097003c:     	ldr	q0, [sp, #0xd0]
100970040:     	stur	q0, [x29, #-0xa0]
100970044:     	ldr	x8, [sp, #0xe0]
100970048:     	stur	x8, [x29, #-0x90]
10097004c:     	b	0x10096e094 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2e0>
100970050:     	ldr	q0, [x21, #0x60]
100970054:     	stur	q0, [x29, #-0xa0]
100970058:     	ldr	x8, [x21, #0x70]
10097005c:     	stur	x8, [x29, #-0x90]
100970060:     	stp	xzr, xzr, [x21, #0x68]
100970064:     	str	xzr, [x21, #0x60]
100970068:     	mov	w27, #0x46              ; =70
10097006c:     	ldp	x8, x9, [sp, #0x78]
100970070:     	str	x8, [sp, #0x68]
100970074:     	b	0x10096fb60 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1dac>
100970078:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10097007c:     	ldr	x2, [x8, #0xe30]
100970080:     	sub	x1, x29, #0xa0
100970084:     	mov	x0, x21
100970088:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10097008c:     	b	0x10096fa88 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1cd4>
100970090:     	ldr	q0, [x21, #0x60]
100970094:     	stur	q0, [x29, #-0xa0]
100970098:     	ldr	x8, [x21, #0x70]
10097009c:     	stur	x8, [x29, #-0x90]
1009700a0:     	stp	xzr, xzr, [x21, #0x68]
1009700a4:     	str	xzr, [x21, #0x60]
1009700a8:     	mov	w27, #0x48              ; =72
1009700ac:     	b	0x10097006c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x22b8>
1009700b0:     	ldr	q0, [x21, #0x60]
1009700b4:     	stur	q0, [x29, #-0xa0]
1009700b8:     	ldr	x8, [x21, #0x70]
1009700bc:     	stur	x8, [x29, #-0x90]
1009700c0:     	stp	xzr, xzr, [x21, #0x68]
1009700c4:     	str	xzr, [x21, #0x60]
1009700c8:     	b	0x10097023c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2488>
1009700cc:     	sub	x1, x29, #0xa0
1009700d0:     	sub	x2, x29, #0x80
1009700d4:     	mov	x0, x21
1009700d8:     	bl	0x1024a7bb4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities.cold.2>
1009700dc:     	b	0x1009700f0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x233c>
1009700e0:     	sub	x1, x29, #0xa0
1009700e4:     	sub	x2, x29, #0x80
1009700e8:     	mov	x0, x21
1009700ec:     	bl	0x1024a7b34 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities.cold.1>
1009700f0:     	ldur	x20, [x29, #-0x80]
1009700f4:     	ldur	q0, [x29, #-0xa0]
1009700f8:     	stur	q0, [x29, #-0x80]
1009700fc:     	ldur	x8, [x29, #-0x90]
100970100:     	stur	x8, [x29, #-0x70]
100970104:     	stp	xzr, xzr, [x29, #-0x98]
100970108:     	stur	xzr, [x29, #-0xa0]
10097010c:     	ldr	x8, [x26]
100970110:     	subs	x8, x8, #0x1
100970114:     	str	x8, [x26]
100970118:     	b.ne	0x10097012c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2378>
10097011c:     	ldr	x8, [x26, #0x8]
100970120:     	ldr	x8, [x8, #0x30]
100970124:     	mov	x0, x26
100970128:     	blr	x8
10097012c:     	ldur	q0, [x29, #-0x80]
100970130:     	stur	q0, [x29, #-0xc0]
100970134:     	ldur	x8, [x29, #-0x70]
100970138:     	stur	x8, [x29, #-0xb0]
10097013c:     	stp	xzr, xzr, [x29, #-0x98]
100970140:     	stur	xzr, [x29, #-0xa0]
100970144:     	ldr	x0, [sp, #0x78]
100970148:     	cbz	x0, 0x100970168 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x23b4>
10097014c:     	ldr	x8, [x0]
100970150:     	subs	x8, x8, #0x1
100970154:     	str	x8, [x0]
100970158:     	b.ne	0x100970168 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x23b4>
10097015c:     	ldr	x8, [x0, #0x8]
100970160:     	ldr	x8, [x8, #0x30]
100970164:     	blr	x8
100970168:     	cbz	x20, 0x10096fe18 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2064>
10097016c:     	ldr	x8, [x20]
100970170:     	subs	x8, x8, #0x1
100970174:     	str	x8, [x20]
100970178:     	b.ne	0x10096fe18 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2064>
10097017c:     	ldr	x8, [x20, #0x8]
100970180:     	ldr	x8, [x8, #0x30]
100970184:     	mov	x0, x20
100970188:     	blr	x8
10097018c:     	b	0x10096fe18 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2064>
100970190:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100970194:     	mov	x8, x21
100970198:     	ldr	x11, [x8, #0x60]!
10097019c:     	ldp	x9, x10, [x21, #0x68]
1009701a0:     	stp	xzr, xzr, [x8, #0x8]
1009701a4:     	str	xzr, [x8]
1009701a8:     	stur	x10, [x29, #-0x70]
1009701ac:     	stp	x11, x9, [x29, #-0xa0]
1009701b0:     	ldur	q0, [x29, #-0xa0]
1009701b4:     	stur	q0, [x29, #-0x80]
1009701b8:     	stp	xzr, xzr, [x29, #-0x98]
1009701bc:     	stur	xzr, [x29, #-0xa0]
1009701c0:     	ldr	x8, [x26]
1009701c4:     	subs	x8, x8, #0x1
1009701c8:     	str	x8, [x26]
1009701cc:     	b.ne	0x1009701e0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x242c>
1009701d0:     	ldr	x8, [x26, #0x8]
1009701d4:     	ldr	x8, [x8, #0x30]
1009701d8:     	mov	x0, x26
1009701dc:     	blr	x8
1009701e0:     	cbz	x20, 0x10097022c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2478>
1009701e4:     	ldr	x8, [x20]
1009701e8:     	subs	x8, x8, #0x1
1009701ec:     	str	x8, [x20]
1009701f0:     	b.ne	0x10097022c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2478>
1009701f4:     	ldr	x8, [x20, #0x8]
1009701f8:     	ldr	x8, [x8, #0x30]
1009701fc:     	mov	x0, x20
100970200:     	blr	x8
100970204:     	b	0x10097022c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2478>
100970208:     	ldr	q0, [x21, #0x60]
10097020c:     	stur	q0, [x29, #-0xa0]
100970210:     	ldr	x8, [x21, #0x70]
100970214:     	stur	x8, [x29, #-0x90]
100970218:     	stp	xzr, xzr, [x21, #0x68]
10097021c:     	str	xzr, [x21, #0x60]
100970220:     	stur	x8, [x29, #-0x70]
100970224:     	ldur	q0, [x29, #-0xa0]
100970228:     	stur	q0, [x29, #-0x80]
10097022c:     	ldur	q0, [x29, #-0x80]
100970230:     	stur	q0, [x29, #-0xa0]
100970234:     	ldur	x8, [x29, #-0x70]
100970238:     	stur	x8, [x29, #-0x90]
10097023c:     	mov	w27, #0x4b              ; =75
100970240:     	b	0x10097006c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x22b8>
100970244:     	ldr	q0, [x21, #0x60]
100970248:     	stur	q0, [x29, #-0xa0]
10097024c:     	ldr	x8, [x21, #0x70]
100970250:     	stur	x8, [x29, #-0x90]
100970254:     	stp	xzr, xzr, [x21, #0x68]
100970258:     	str	xzr, [x21, #0x60]
10097025c:     	mov	w27, #0x4d              ; =77
100970260:     	b	0x10097006c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x22b8>
100970264:     	ldr	q0, [x21, #0x60]
100970268:     	stur	q0, [x29, #-0xa0]
10097026c:     	ldr	x8, [x21, #0x70]
100970270:     	stur	x8, [x29, #-0x90]
100970274:     	stp	xzr, xzr, [x21, #0x68]
100970278:     	str	xzr, [x21, #0x60]
10097027c:     	mov	w27, #0x4e              ; =78
100970280:     	ldp	x8, x9, [sp, #0x78]
100970284:     	stp	x20, x8, [sp, #0x60]
100970288:     	b	0x10096fb60 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1dac>
10097028c:     	ldr	q0, [x21, #0x60]
100970290:     	stur	q0, [x29, #-0xa0]
100970294:     	ldr	x8, [x21, #0x70]
100970298:     	stur	x8, [x29, #-0x90]
10097029c:     	stp	xzr, xzr, [x21, #0x68]
1009702a0:     	str	xzr, [x21, #0x60]
1009702a4:     	mov	w27, #0x51              ; =81
1009702a8:     	ldp	x8, x9, [sp, #0x78]
1009702ac:     	stp	x20, x8, [sp, #0x60]
1009702b0:     	str	x26, [sp, #0x58]
1009702b4:     	b	0x10096fb60 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x1dac>
1009702b8:     	ldr	q0, [x21, #0x60]
1009702bc:     	stur	q0, [x29, #-0xa0]
1009702c0:     	ldr	x8, [x21, #0x70]
1009702c4:     	stur	x8, [x29, #-0x90]
1009702c8:     	stp	xzr, xzr, [x21, #0x68]
1009702cc:     	str	xzr, [x21, #0x60]
1009702d0:     	mov	w27, #0x50              ; =80
1009702d4:     	b	0x100970280 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x24cc>
1009702d8:     	ldr	q0, [x21, #0x60]
1009702dc:     	stur	q0, [x29, #-0xa0]
1009702e0:     	ldr	x8, [x21, #0x70]
1009702e4:     	stur	x8, [x29, #-0x90]
1009702e8:     	stp	xzr, xzr, [x21, #0x68]
1009702ec:     	str	xzr, [x21, #0x60]
1009702f0:     	b	0x1009703b0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x25fc>
1009702f4:     	ldr	q0, [x21, #0x60]
1009702f8:     	stur	q0, [x29, #-0xa0]
1009702fc:     	ldr	x8, [x21, #0x70]
100970300:     	stur	x8, [x29, #-0x90]
100970304:     	stp	xzr, xzr, [x21, #0x68]
100970308:     	str	xzr, [x21, #0x60]
10097030c:     	mov	w27, #0x53              ; =83
100970310:     	ldr	x9, [sp, #0x60]
100970314:     	ldr	x8, [x9]
100970318:     	subs	x8, x8, #0x1
10097031c:     	str	x8, [x9]
100970320:     	b.ne	0x1009704c4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2710>
100970324:     	b	0x1009704b4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2700>
100970328:     	ldr	q0, [x21, #0x60]
10097032c:     	stur	q0, [x29, #-0xa0]
100970330:     	ldr	x8, [x21, #0x70]
100970334:     	stur	x8, [x29, #-0x90]
100970338:     	stp	xzr, xzr, [x21, #0x68]
10097033c:     	str	xzr, [x21, #0x60]
100970340:     	stur	x8, [x29, #-0x70]
100970344:     	ldur	q0, [x29, #-0xa0]
100970348:     	stur	q0, [x29, #-0x80]
10097034c:     	ldur	q0, [x29, #-0x80]
100970350:     	stur	q0, [x29, #-0xa0]
100970354:     	ldur	x8, [x29, #-0x70]
100970358:     	stur	x8, [x29, #-0x90]
10097035c:     	b	0x1009702a4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x24f0>
100970360:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100970364:     	ldr	x2, [x8, #0xec8]
100970368:     	sub	x1, x29, #0xa0
10097036c:     	mov	x0, x21
100970370:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100970374:     	ldur	x8, [x29, #-0xa0]
100970378:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10097037c:     	ldr	x9, [x9, #0x388]
100970380:     	cmp	x8, x9
100970384:     	b.eq	0x1009703a4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x25f0>
100970388:     	cbz	x8, 0x1009703a4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x25f0>
10097038c:     	sub	x8, x29, #0xa0
100970390:     	sub	x1, x29, #0xa0
100970394:     	orr	x2, x8, #0x8
100970398:     	add	x3, x8, #0x10
10097039c:     	mov	x0, x21
1009703a0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1009703a4:     	ldur	x1, [x29, #-0x98]
1009703a8:     	ldr	x0, [x21, #0x140]
1009703ac:     	bl	0x10096aad8 <_CHAIN_EXCEPTION>
1009703b0:     	ldur	q0, [x29, #-0xa0]
1009703b4:     	stur	q0, [x29, #-0x80]
1009703b8:     	ldur	x8, [x29, #-0x90]
1009703bc:     	stur	x8, [x29, #-0x70]
1009703c0:     	stp	xzr, xzr, [x29, #-0x98]
1009703c4:     	stur	xzr, [x29, #-0xa0]
1009703c8:     	ldr	x8, [x25]
1009703cc:     	subs	x8, x8, #0x1
1009703d0:     	str	x8, [x25]
1009703d4:     	b.eq	0x100970448 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2694>
1009703d8:     	ldr	x8, [x23]
1009703dc:     	subs	x8, x8, #0x1
1009703e0:     	str	x8, [x23]
1009703e4:     	b.eq	0x100970468 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x26b4>
1009703e8:     	cbz	x28, 0x10097047c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x26c8>
1009703ec:     	ldr	x8, [x28]
1009703f0:     	subs	x8, x8, #0x1
1009703f4:     	str	x8, [x28]
1009703f8:     	b.ne	0x10097040c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2658>
1009703fc:     	mov	x0, x28
100970400:     	ldr	x8, [x28, #0x8]
100970404:     	ldr	x8, [x8, #0x30]
100970408:     	blr	x8
10097040c:     	ldur	q0, [x29, #-0x80]
100970410:     	stur	q0, [x29, #-0xc0]
100970414:     	ldur	x8, [x29, #-0x70]
100970418:     	stur	x8, [x29, #-0xb0]
10097041c:     	stp	xzr, xzr, [x29, #-0x98]
100970420:     	stur	xzr, [x29, #-0xa0]
100970424:     	ldr	x8, [x28]
100970428:     	subs	x8, x8, #0x1
10097042c:     	str	x8, [x28]
100970430:     	b.ne	0x10097048c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x26d8>
100970434:     	ldr	x8, [x28, #0x8]
100970438:     	ldr	x8, [x8, #0x30]
10097043c:     	mov	x0, x28
100970440:     	blr	x8
100970444:     	b	0x10097048c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x26d8>
100970448:     	ldr	x8, [x25, #0x8]
10097044c:     	ldr	x8, [x8, #0x30]
100970450:     	mov	x0, x25
100970454:     	blr	x8
100970458:     	ldr	x8, [x23]
10097045c:     	subs	x8, x8, #0x1
100970460:     	str	x8, [x23]
100970464:     	b.ne	0x1009703e8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2634>
100970468:     	ldr	x8, [x23, #0x8]
10097046c:     	ldr	x8, [x8, #0x30]
100970470:     	mov	x0, x23
100970474:     	blr	x8
100970478:     	cbnz	x28, 0x1009703ec <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2638>
10097047c:     	ldur	q0, [x29, #-0x80]
100970480:     	stur	q0, [x29, #-0xc0]
100970484:     	ldur	x8, [x29, #-0x70]
100970488:     	stur	x8, [x29, #-0xb0]
10097048c:     	ldur	q0, [x29, #-0xc0]
100970490:     	stur	q0, [x29, #-0xa0]
100970494:     	ldur	x8, [x29, #-0xb0]
100970498:     	stur	x8, [x29, #-0x90]
10097049c:     	mov	w27, #0x54              ; =84
1009704a0:     	ldr	x9, [sp, #0x60]
1009704a4:     	ldr	x8, [x9]
1009704a8:     	subs	x8, x8, #0x1
1009704ac:     	str	x8, [x9]
1009704b0:     	b.ne	0x1009704c4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2710>
1009704b4:     	ldr	x0, [sp, #0x60]
1009704b8:     	ldr	x8, [x0, #0x8]
1009704bc:     	ldr	x8, [x8, #0x30]
1009704c0:     	blr	x8
1009704c4:     	ldr	x28, [sp, #0x70]
1009704c8:     	b	0x10096fe94 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x20e0>
1009704cc:     	ldr	q0, [x21, #0x60]
1009704d0:     	stur	q0, [x29, #-0xa0]
1009704d4:     	ldr	x8, [x21, #0x70]
1009704d8:     	stp	xzr, xzr, [x21, #0x68]
1009704dc:     	str	xzr, [x21, #0x60]
1009704e0:     	stur	x8, [x29, #-0x70]
1009704e4:     	ldur	q0, [x29, #-0xa0]
1009704e8:     	stur	q0, [x29, #-0x80]
1009704ec:     	stp	xzr, xzr, [x29, #-0x98]
1009704f0:     	stur	xzr, [x29, #-0xa0]
1009704f4:     	ldr	x8, [x25]
1009704f8:     	subs	x8, x8, #0x1
1009704fc:     	str	x8, [x25]
100970500:     	b.ne	0x100970514 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2760>
100970504:     	ldr	x8, [x25, #0x8]
100970508:     	ldr	x8, [x8, #0x30]
10097050c:     	mov	x0, x25
100970510:     	blr	x8
100970514:     	ldr	x8, [x23]
100970518:     	subs	x8, x8, #0x1
10097051c:     	str	x8, [x23]
100970520:     	b.ne	0x10097034c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2598>
100970524:     	cmp	w28, #0x0
100970528:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10097052c:     	ldr	x8, [x8, #0x3a0]
100970530:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100970534:     	ldr	x9, [x9, #0x380]
100970538:     	csel	x8, x8, x9, ne
10097053c:     	ldr	x8, [x8, #0x8]
100970540:     	ldr	x8, [x8, #0x30]
100970544:     	mov	x0, x23
100970548:     	blr	x8
10097054c:     	b	0x10097034c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2598>
100970550:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100970554:     	ldr	x2, [x8, #0xeb0]
100970558:     	sub	x1, x29, #0xa0
10097055c:     	mov	x0, x21
100970560:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100970564:     	ldur	x8, [x29, #-0xa0]
100970568:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10097056c:     	ldr	x9, [x9, #0x388]
100970570:     	cmp	x8, x9
100970574:     	b.eq	0x100970594 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x27e0>
100970578:     	cbz	x8, 0x100970594 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x27e0>
10097057c:     	sub	x8, x29, #0xa0
100970580:     	sub	x1, x29, #0xa0
100970584:     	orr	x2, x8, #0x8
100970588:     	add	x3, x8, #0x10
10097058c:     	mov	x0, x21
100970590:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100970594:     	ldur	x1, [x29, #-0x98]
100970598:     	ldr	x0, [x21, #0x140]
10097059c:     	bl	0x10096aad8 <_CHAIN_EXCEPTION>
1009705a0:     	mov	w27, #0x53              ; =83
1009705a4:     	b	0x1009702a8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x24f4>
1009705a8:     	ldr	q0, [x21, #0x60]
1009705ac:     	stur	q0, [x29, #-0xa0]
1009705b0:     	ldr	x8, [x21, #0x70]
1009705b4:     	stur	x8, [x29, #-0x90]
1009705b8:     	stp	xzr, xzr, [x21, #0x68]
1009705bc:     	str	xzr, [x21, #0x60]
1009705c0:     	stur	x8, [x29, #-0xb0]
1009705c4:     	ldur	q0, [x29, #-0xa0]
1009705c8:     	stur	q0, [x29, #-0xc0]
1009705cc:     	b	0x10097048c <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x26d8>
1009705d0:     	ldr	q0, [x21, #0x60]
1009705d4:     	stur	q0, [x29, #-0xa0]
1009705d8:     	ldr	x8, [x21, #0x70]
1009705dc:     	stur	x8, [x29, #-0x90]
1009705e0:     	stp	xzr, xzr, [x21, #0x68]
1009705e4:     	str	xzr, [x21, #0x60]
1009705e8:     	mov	w27, #0x55              ; =85
1009705ec:     	ldr	x9, [sp, #0x60]
1009705f0:     	ldr	x8, [x9]
1009705f4:     	subs	x8, x8, #0x1
1009705f8:     	str	x8, [x9]
1009705fc:     	b.ne	0x1009704c4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2710>
100970600:     	b	0x1009704b4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2700>
100970604:     	ldr	q0, [x21, #0x60]
100970608:     	stur	q0, [x29, #-0xa0]
10097060c:     	ldr	x8, [x21, #0x70]
100970610:     	stur	x8, [x29, #-0x90]
100970614:     	stp	xzr, xzr, [x21, #0x68]
100970618:     	str	xzr, [x21, #0x60]
10097061c:     	mov	x28, x27
100970620:     	b	0x1009703b0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x25fc>
100970624:     	ldr	q0, [x21, #0x60]
100970628:     	stur	q0, [x29, #-0xa0]
10097062c:     	ldr	x8, [x21, #0x70]
100970630:     	stur	x8, [x29, #-0x90]
100970634:     	stp	xzr, xzr, [x21, #0x68]
100970638:     	str	xzr, [x21, #0x60]
10097063c:     	mov	w27, #0x3e              ; =62
100970640:     	b	0x1009704c4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities+0x2710>

0000000100971f60 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles>:
100971f60:     	sub	sp, sp, #0x1e0
100971f64:     	stp	x28, x27, [sp, #0x180]
100971f68:     	stp	x26, x25, [sp, #0x190]
100971f6c:     	stp	x24, x23, [sp, #0x1a0]
100971f70:     	stp	x22, x21, [sp, #0x1b0]
100971f74:     	stp	x20, x19, [sp, #0x1c0]
100971f78:     	stp	x29, x30, [sp, #0x1d0]
100971f7c:     	add	x29, sp, #0x1d0
100971f80:     	mov	x21, x0
100971f84:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100971f88:     	ldr	x8, [x8, #0x10]
100971f8c:     	ldr	x8, [x8]
100971f90:     	stur	x8, [x29, #-0x60]
100971f94:     	ldp	x24, x19, [x2]
100971f98:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
100971f9c:     	mov	x22, x0
100971fa0:     	stp	xzr, xzr, [x29, #-0xa0]
100971fa4:     	stur	xzr, [x29, #-0x90]
100971fa8:     	adrp	x25, 0x1025d1000 <_global_constants+0x88>
100971fac:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100971fb0:     	ldr	x23, [x8, #0xd78]
100971fb4:     	cbz	x23, 0x100971ff4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x94>
100971fb8:     	ldr	x8, [x23]
100971fbc:     	cmp	x8, #0x2
100971fc0:     	b.lt	0x100971fd0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x70>
100971fc4:     	sub	x8, x8, #0x1
100971fc8:     	str	x8, [x23]
100971fcc:     	b	0x100971ff4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x94>
100971fd0:     	ldr	x9, [x23, #0x10]
100971fd4:     	cbz	x9, 0x100972018 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xb8>
100971fd8:     	subs	x8, x8, #0x1
100971fdc:     	str	x8, [x23]
100971fe0:     	b.ne	0x100971ff4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x94>
100971fe4:     	ldr	x8, [x23, #0x8]
100971fe8:     	ldr	x8, [x8, #0x30]
100971fec:     	mov	x0, x23
100971ff0:     	blr	x8
100971ff4:     	adrp	x20, 0x10260b000 <__MergedGlobals.147+0xe18>
100971ff8:     	add	x20, x20, #0xd20
100971ffc:     	ldr	x1, [x20]
100972000:     	ldr	x2, [x25, #0xba0]
100972004:     	mov	x0, x21
100972008:     	mov	w3, #0x48               ; =72
10097200c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100972010:     	mov	x23, x0
100972014:     	str	x0, [x20, #0x58]
100972018:     	ldr	x9, [x21, #0x38]
10097201c:     	add	x10, x23, #0x58
100972020:     	ldr	x8, [x9, #0x8]
100972024:     	str	x8, [x23, #0x88]
100972028:     	str	x10, [x9, #0x8]
10097202c:     	cbz	x8, 0x100972078 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x118>
100972030:     	ldrb	w9, [x8, #0x45]
100972034:     	cmp	w9, #0x1
100972038:     	b.eq	0x100972058 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xf8>
10097203c:     	ldr	x9, [x8, #0x38]
100972040:     	ldr	x10, [x8, #0x20]
100972044:     	ldrsw	x11, [x10, #0xa8]
100972048:     	add	x10, x10, x11, lsl #1
10097204c:     	add	x10, x10, #0xb8
100972050:     	cmp	x9, x10
100972054:     	b.lo	0x100972078 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x118>
100972058:     	ldr	x9, [x23, #0x80]
10097205c:     	cbz	x9, 0x100972078 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x118>
100972060:     	ldr	x8, [x8, #0x28]
100972064:     	str	x8, [x9, #0x10]
100972068:     	cbz	x8, 0x100972078 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x118>
10097206c:     	ldr	x9, [x8]
100972070:     	add	x9, x9, #0x1
100972074:     	str	x9, [x8]
100972078:     	str	wzr, [x23, #0x40]
10097207c:     	ldr	x8, [x23]
100972080:     	add	x8, x8, #0x1
100972084:     	str	x8, [x23]
100972088:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10097208c:     	add	x27, x27, #0xf78
100972090:     	ldr	x2, [x27, #0x160]
100972094:     	mov	x0, x21
100972098:     	mov	x1, x24
10097209c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009720a0:     	mov	x20, x0
1009720a4:     	stp	x24, x22, [sp, #0xb8]
1009720a8:     	str	x19, [sp, #0xc8]
1009720ac:     	cbz	x0, 0x100972124 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1c4>
1009720b0:     	mov	w8, #0x5a               ; =90
1009720b4:     	str	w8, [x23, #0x28]
1009720b8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009720bc:     	ldr	x2, [x8, #0xf00]
1009720c0:     	mov	x0, x21
1009720c4:     	mov	x1, x20
1009720c8:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
1009720cc:     	mov	x24, x0
1009720d0:     	ldr	x8, [x20]
1009720d4:     	subs	x8, x8, #0x1
1009720d8:     	str	x8, [x20]
1009720dc:     	b.eq	0x100972138 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1d8>
1009720e0:     	cbz	x24, 0x10097214c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1ec>
1009720e4:     	ldr	x0, [x22, #0x10]
1009720e8:     	str	x24, [x22, #0x10]
1009720ec:     	cbz	x0, 0x100972100 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1a0>
1009720f0:     	ldr	x8, [x0]
1009720f4:     	subs	x8, x8, #0x1
1009720f8:     	str	x8, [x0]
1009720fc:     	b.eq	0x100972534 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x5d4>
100972100:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100972104:     	ldr	x24, [x8, #0xf08]
100972108:     	ldr	x8, [x24, #0x8]
10097210c:     	ldr	x8, [x8, #0xd8]
100972110:     	cbz	x8, 0x100972554 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x5f4>
100972114:     	mov	x0, x24
100972118:     	blr	x8
10097211c:     	mov	x20, x0
100972120:     	b	0x100972604 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x6a4>
100972124:     	mov	x22, #0x0               ; =0
100972128:     	mov	x27, #0x0               ; =0
10097212c:     	mov	x28, #0x0               ; =0
100972130:     	mov	x24, #0x0               ; =0
100972134:     	b	0x10097215c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1fc>
100972138:     	ldr	x8, [x20, #0x8]
10097213c:     	ldr	x8, [x8, #0x30]
100972140:     	mov	x0, x20
100972144:     	blr	x8
100972148:     	cbnz	x24, 0x1009720e4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x184>
10097214c:     	mov	x22, #0x0               ; =0
100972150:     	mov	x27, #0x0               ; =0
100972154:     	mov	x28, #0x0               ; =0
100972158:     	mov	x20, #0x0               ; =0
10097215c:     	mov	x9, #0x0                ; =0
100972160:     	ldr	q0, [x21, #0x60]
100972164:     	stur	q0, [x29, #-0xa0]
100972168:     	ldr	x8, [x21, #0x70]
10097216c:     	stur	x8, [x29, #-0x90]
100972170:     	stp	xzr, xzr, [x21, #0x68]
100972174:     	str	xzr, [x21, #0x60]
100972178:     	mov	w25, #0x5a              ; =90
10097217c:     	mov	x19, x24
100972180:     	ldur	x26, [x29, #-0x90]
100972184:     	cbz	x26, 0x1009721c4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x264>
100972188:     	ldr	x8, [x26, #0x18]
10097218c:     	cmp	x8, x23
100972190:     	b.eq	0x100972214 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2b4>
100972194:     	mov	x24, x22
100972198:     	mov	x22, x9
10097219c:     	mov	x0, x23
1009721a0:     	mov	x1, x25
1009721a4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1009721a8:     	str	x26, [x0, #0x10]
1009721ac:     	ldr	x8, [x26]
1009721b0:     	add	x8, x8, #0x1
1009721b4:     	str	x8, [x26]
1009721b8:     	ldur	x8, [x29, #-0x90]
1009721bc:     	cbnz	x8, 0x1009721e0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x280>
1009721c0:     	b	0x100972208 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2a8>
1009721c4:     	mov	x24, x22
1009721c8:     	mov	x22, x9
1009721cc:     	mov	x0, x23
1009721d0:     	mov	x1, x25
1009721d4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1009721d8:     	ldur	x8, [x29, #-0x90]
1009721dc:     	cbz	x8, 0x100972208 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2a8>
1009721e0:     	ldr	x9, [x8]
1009721e4:     	subs	x9, x9, #0x1
1009721e8:     	str	x9, [x8]
1009721ec:     	b.ne	0x100972208 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2a8>
1009721f0:     	ldr	x9, [x8, #0x8]
1009721f4:     	ldr	x9, [x9, #0x30]
1009721f8:     	mov	x25, x0
1009721fc:     	mov	x0, x8
100972200:     	blr	x9
100972204:     	mov	x0, x25
100972208:     	stur	x0, [x29, #-0x90]
10097220c:     	mov	x9, x22
100972210:     	mov	x22, x24
100972214:     	mov	x24, x22
100972218:     	stp	x27, x22, [sp, #0x38]
10097221c:     	stp	x20, x28, [sp, #0x28]
100972220:     	stp	x9, x19, [sp, #0x18]
100972224:     	mov	x22, x9
100972228:     	ldp	x10, x8, [sp, #0xc0]
10097222c:     	stp	x8, x10, [sp, #0x8]
100972230:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
100972234:     	add	x1, x1, #0x61f
100972238:     	ldr	x25, [sp, #0xb8]
10097223c:     	str	x25, [sp]
100972240:     	mov	x0, x23
100972244:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100972248:     	adrp	x26, 0x10260b000 <__MergedGlobals.147+0xe18>
10097224c:     	ldr	x0, [x26, #0xd78]
100972250:     	cmp	x23, x0
100972254:     	b.ne	0x100972278 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x318>
100972258:     	ldr	x8, [x0]
10097225c:     	subs	x8, x8, #0x1
100972260:     	str	x8, [x0]
100972264:     	b.ne	0x100972274 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x314>
100972268:     	ldr	x8, [x0, #0x8]
10097226c:     	ldr	x8, [x8, #0x30]
100972270:     	blr	x8
100972274:     	str	xzr, [x26, #0xd78]
100972278:     	ldr	x8, [x21, #0x38]
10097227c:     	ldr	x9, [x8, #0x8]
100972280:     	ldp	x23, x9, [x9, #0x28]
100972284:     	str	x9, [x8, #0x8]
100972288:     	mov	w8, #-0x1               ; =-1
10097228c:     	str	w8, [x23, #0x40]
100972290:     	ldr	x0, [x23, #0x10]
100972294:     	cbz	x0, 0x1009722ac <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x34c>
100972298:     	str	xzr, [x23, #0x10]
10097229c:     	ldr	x8, [x0]
1009722a0:     	subs	x8, x8, #0x1
1009722a4:     	str	x8, [x0]
1009722a8:     	b.eq	0x100972510 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x5b0>
1009722ac:     	ldr	x8, [x23]
1009722b0:     	subs	x8, x8, #0x1
1009722b4:     	str	x8, [x23]
1009722b8:     	ldr	x26, [sp, #0xc0]
1009722bc:     	b.ne	0x1009722d0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x370>
1009722c0:     	ldr	x8, [x23, #0x8]
1009722c4:     	ldr	x8, [x8, #0x30]
1009722c8:     	mov	x0, x23
1009722cc:     	blr	x8
1009722d0:     	str	xzr, [x23, #0x88]
1009722d4:     	ldur	q0, [x29, #-0xa0]
1009722d8:     	str	q0, [sp, #0xd0]
1009722dc:     	ldur	x8, [x29, #-0x90]
1009722e0:     	str	x8, [sp, #0xe0]
1009722e4:     	stp	xzr, xzr, [x29, #-0xa0]
1009722e8:     	stur	xzr, [x29, #-0x90]
1009722ec:     	ldr	x8, [x26]
1009722f0:     	subs	x8, x8, #0x1
1009722f4:     	str	x8, [x26]
1009722f8:     	b.ne	0x10097230c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x3ac>
1009722fc:     	ldr	x8, [x26, #0x8]
100972300:     	ldr	x8, [x8, #0x30]
100972304:     	mov	x0, x26
100972308:     	blr	x8
10097230c:     	cbz	x22, 0x100972330 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x3d0>
100972310:     	ldr	x8, [x22]
100972314:     	subs	x8, x8, #0x1
100972318:     	str	x8, [x22]
10097231c:     	b.ne	0x100972330 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x3d0>
100972320:     	ldr	x8, [x22, #0x8]
100972324:     	ldr	x8, [x8, #0x30]
100972328:     	mov	x0, x22
10097232c:     	blr	x8
100972330:     	cbz	x19, 0x100972354 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x3f4>
100972334:     	ldr	x8, [x19]
100972338:     	subs	x8, x8, #0x1
10097233c:     	str	x8, [x19]
100972340:     	b.ne	0x100972354 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x3f4>
100972344:     	ldr	x8, [x19, #0x8]
100972348:     	ldr	x8, [x8, #0x30]
10097234c:     	mov	x0, x19
100972350:     	blr	x8
100972354:     	cbz	x20, 0x100972378 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x418>
100972358:     	ldr	x8, [x20]
10097235c:     	subs	x8, x8, #0x1
100972360:     	str	x8, [x20]
100972364:     	b.ne	0x100972378 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x418>
100972368:     	ldr	x8, [x20, #0x8]
10097236c:     	ldr	x8, [x8, #0x30]
100972370:     	mov	x0, x20
100972374:     	blr	x8
100972378:     	cbz	x28, 0x10097239c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x43c>
10097237c:     	ldr	x8, [x28]
100972380:     	subs	x8, x8, #0x1
100972384:     	str	x8, [x28]
100972388:     	b.ne	0x10097239c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x43c>
10097238c:     	ldr	x8, [x28, #0x8]
100972390:     	ldr	x8, [x8, #0x30]
100972394:     	mov	x0, x28
100972398:     	blr	x8
10097239c:     	cbz	x27, 0x1009723c0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x460>
1009723a0:     	ldr	x8, [x27]
1009723a4:     	subs	x8, x8, #0x1
1009723a8:     	str	x8, [x27]
1009723ac:     	b.ne	0x1009723c0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x460>
1009723b0:     	ldr	x8, [x27, #0x8]
1009723b4:     	ldr	x8, [x8, #0x30]
1009723b8:     	mov	x0, x27
1009723bc:     	blr	x8
1009723c0:     	cbz	x24, 0x1009723e4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x484>
1009723c4:     	ldr	x8, [x24]
1009723c8:     	subs	x8, x8, #0x1
1009723cc:     	str	x8, [x24]
1009723d0:     	b.ne	0x1009723e4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x484>
1009723d4:     	ldr	x8, [x24, #0x8]
1009723d8:     	ldr	x8, [x8, #0x30]
1009723dc:     	mov	x0, x24
1009723e0:     	blr	x8
1009723e4:     	ldr	q0, [sp, #0xd0]
1009723e8:     	stur	q0, [x29, #-0xa0]
1009723ec:     	ldr	x8, [sp, #0xe0]
1009723f0:     	stur	x8, [x29, #-0x90]
1009723f4:     	ldr	x8, [x25]
1009723f8:     	subs	x8, x8, #0x1
1009723fc:     	str	x8, [x25]
100972400:     	ldr	x19, [sp, #0xc8]
100972404:     	b.eq	0x1009724dc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x57c>
100972408:     	ldr	x8, [x19]
10097240c:     	subs	x8, x8, #0x1
100972410:     	str	x8, [x19]
100972414:     	b.eq	0x1009724fc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x59c>
100972418:     	ldur	x8, [x29, #-0x90]
10097241c:     	ldp	x0, x20, [x21, #0x60]
100972420:     	ldr	x22, [x21, #0x70]
100972424:     	ldur	q0, [x29, #-0xa0]
100972428:     	str	q0, [x21, #0x60]
10097242c:     	str	x8, [x21, #0x70]
100972430:     	cbz	x0, 0x100972450 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x4f0>
100972434:     	ldr	x8, [x0]
100972438:     	subs	x8, x8, #0x1
10097243c:     	str	x8, [x0]
100972440:     	b.ne	0x100972450 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x4f0>
100972444:     	ldr	x8, [x0, #0x8]
100972448:     	ldr	x8, [x8, #0x30]
10097244c:     	blr	x8
100972450:     	cbz	x20, 0x100972474 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x514>
100972454:     	ldr	x8, [x20]
100972458:     	subs	x8, x8, #0x1
10097245c:     	str	x8, [x20]
100972460:     	b.ne	0x100972474 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x514>
100972464:     	ldr	x8, [x20, #0x8]
100972468:     	ldr	x8, [x8, #0x30]
10097246c:     	mov	x0, x20
100972470:     	blr	x8
100972474:     	mov	x0, #0x0                ; =0
100972478:     	cbz	x22, 0x1009724a4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x544>
10097247c:     	ldr	x8, [x22]
100972480:     	subs	x8, x8, #0x1
100972484:     	str	x8, [x22]
100972488:     	b.ne	0x1009724a4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x544>
10097248c:     	ldr	x8, [x22, #0x8]
100972490:     	ldr	x8, [x8, #0x30]
100972494:     	mov	x19, x0
100972498:     	mov	x0, x22
10097249c:     	blr	x8
1009724a0:     	mov	x0, x19
1009724a4:     	ldur	x8, [x29, #-0x60]
1009724a8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009724ac:     	ldr	x9, [x9, #0x10]
1009724b0:     	ldr	x9, [x9]
1009724b4:     	cmp	x9, x8
1009724b8:     	b.ne	0x1009743dc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x247c>
1009724bc:     	ldp	x29, x30, [sp, #0x1d0]
1009724c0:     	ldp	x20, x19, [sp, #0x1c0]
1009724c4:     	ldp	x22, x21, [sp, #0x1b0]
1009724c8:     	ldp	x24, x23, [sp, #0x1a0]
1009724cc:     	ldp	x26, x25, [sp, #0x190]
1009724d0:     	ldp	x28, x27, [sp, #0x180]
1009724d4:     	add	sp, sp, #0x1e0
1009724d8:     	ret
1009724dc:     	ldr	x8, [x25, #0x8]
1009724e0:     	ldr	x8, [x8, #0x30]
1009724e4:     	mov	x0, x25
1009724e8:     	blr	x8
1009724ec:     	ldr	x8, [x19]
1009724f0:     	subs	x8, x8, #0x1
1009724f4:     	str	x8, [x19]
1009724f8:     	b.ne	0x100972418 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x4b8>
1009724fc:     	ldr	x8, [x19, #0x8]
100972500:     	ldr	x8, [x8, #0x30]
100972504:     	mov	x0, x19
100972508:     	blr	x8
10097250c:     	b	0x100972418 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x4b8>
100972510:     	ldr	x8, [x0, #0x8]
100972514:     	ldr	x8, [x8, #0x30]
100972518:     	blr	x8
10097251c:     	ldr	x8, [x23]
100972520:     	subs	x8, x8, #0x1
100972524:     	str	x8, [x23]
100972528:     	ldr	x26, [sp, #0xc0]
10097252c:     	b.ne	0x1009722d0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x370>
100972530:     	b	0x1009722c0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x360>
100972534:     	ldr	x8, [x0, #0x8]
100972538:     	ldr	x8, [x8, #0x30]
10097253c:     	blr	x8
100972540:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100972544:     	ldr	x24, [x8, #0xf08]
100972548:     	ldr	x8, [x24, #0x8]
10097254c:     	ldr	x8, [x8, #0xd8]
100972550:     	cbnz	x8, 0x100972114 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1b4>
100972554:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100972558:     	ldr	x26, [x26, #0x288]
10097255c:     	ldr	x8, [x26, #0xa8]
100972560:     	lsr	x9, x8, #10
100972564:     	and	x9, x9, #0x10
100972568:     	and	x8, x8, #0x10
10097256c:     	add	x20, x9, x8
100972570:     	ldr	x8, [x26, #0x20]
100972574:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
100972578:     	add	x9, x9, #0x308
10097257c:     	ldr	x9, [x9]
100972580:     	add	x1, x20, x8
100972584:     	mov	x0, #0x0                ; =0
100972588:     	blr	x9
10097258c:     	add	x20, x0, x20
100972590:     	stp	xzr, xzr, [x0]
100972594:     	mov	x0, x20
100972598:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
10097259c:     	str	x26, [x20, #0x8]
1009725a0:     	ldrb	w8, [x26, #0xa9]
1009725a4:     	tbz	w8, #0x1, 0x1009725b4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x654>
1009725a8:     	ldr	x8, [x26]
1009725ac:     	add	x8, x8, #0x1
1009725b0:     	str	x8, [x26]
1009725b4:     	mov	w8, #0x1                ; =1
1009725b8:     	str	x8, [x20]
1009725bc:     	str	xzr, [x20, #0x10]
1009725c0:     	ldr	x8, [x24]
1009725c4:     	add	x8, x8, #0x1
1009725c8:     	str	x8, [x24]
1009725cc:     	str	x24, [x20, #0x18]
1009725d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009725d4:     	ldr	x8, [x8, #0x358]
1009725d8:     	sub	x9, x20, #0x10
1009725dc:     	ldr	x8, [x8, #0x270]
1009725e0:     	ldr	x8, [x8, #0x10]
1009725e4:     	ldr	x8, [x8, #0x2e8]
1009725e8:     	ldr	x10, [x8, #0x8]
1009725ec:     	str	x9, [x10]
1009725f0:     	ldur	x11, [x20, #-0x8]
1009725f4:     	and	x11, x11, #0x3
1009725f8:     	orr	x10, x11, x10
1009725fc:     	stp	x8, x10, [x20, #-0x10]
100972600:     	str	x9, [x8, #0x8]
100972604:     	mov	x0, x20
100972608:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
10097260c:     	stp	x0, x22, [x29, #-0x80]
100972610:     	ldr	x8, [x22]
100972614:     	add	x8, x8, #0x1
100972618:     	str	x8, [x22]
10097261c:     	ldr	x1, [x25, #0xba0]
100972620:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100972624:     	add	x8, x8, #0xce0
100972628:     	ldr	x2, [x8, #0x210]
10097262c:     	ldr	x3, [x8, #0x3f0]
100972630:     	ldr	x4, [x8]
100972634:     	adrp	x0, 0x100974000 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x20a0>
100972638:     	add	x0, x0, #0xca0
10097263c:     	sub	x5, x29, #0x80
100972640:     	mov	w6, #0x2                ; =2
100972644:     	mov	w7, #0x478              ; =1144
100972648:     	bl	0x102405f44 <_Nuitka_Generator_New>
10097264c:     	mov	x24, x0
100972650:     	ldr	x8, [x20]
100972654:     	subs	x8, x8, #0x1
100972658:     	str	x8, [x20]
10097265c:     	b.ne	0x100972670 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x710>
100972660:     	ldr	x8, [x20, #0x8]
100972664:     	ldr	x8, [x8, #0x30]
100972668:     	mov	x0, x20
10097266c:     	blr	x8
100972670:     	mov	x0, x21
100972674:     	mov	x1, x24
100972678:     	bl	0x10256f960 <_BUILTIN_ALL>
10097267c:     	mov	x20, x0
100972680:     	ldr	x8, [x24]
100972684:     	subs	x8, x8, #0x1
100972688:     	str	x8, [x24]
10097268c:     	b.eq	0x1009726f0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x790>
100972690:     	cbz	x20, 0x100972704 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x7a4>
100972694:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100972698:     	ldr	x8, [x8, #0x3a0]
10097269c:     	cmp	x20, x8
1009726a0:     	b.eq	0x100972738 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x7d8>
1009726a4:     	mov	w24, #0x0               ; =0
1009726a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009726ac:     	ldr	x8, [x8, #0x380]
1009726b0:     	cmp	x20, x8
1009726b4:     	b.eq	0x100972770 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x810>
1009726b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009726bc:     	ldr	x8, [x8, #0x388]
1009726c0:     	cmp	x20, x8
1009726c4:     	ldr	x25, [sp, #0xb8]
1009726c8:     	b.eq	0x1009727ac <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x84c>
1009726cc:     	ldr	x8, [x20, #0x8]
1009726d0:     	ldr	x9, [x8, #0x60]
1009726d4:     	cbz	x9, 0x100972754 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x7f4>
1009726d8:     	ldr	x9, [x9, #0x48]
1009726dc:     	cbz	x9, 0x100972754 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x7f4>
1009726e0:     	mov	x0, x20
1009726e4:     	blr	x9
1009726e8:     	sxtw	x0, w0
1009726ec:     	b	0x1009727a0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x840>
1009726f0:     	ldr	x8, [x24, #0x8]
1009726f4:     	ldr	x8, [x8, #0x30]
1009726f8:     	mov	x0, x24
1009726fc:     	blr	x8
100972700:     	cbnz	x20, 0x100972694 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x734>
100972704:     	mov	x22, #0x0               ; =0
100972708:     	mov	x27, #0x0               ; =0
10097270c:     	mov	x28, #0x0               ; =0
100972710:     	mov	x24, #0x0               ; =0
100972714:     	mov	x9, #0x0                ; =0
100972718:     	ldr	q0, [x21, #0x60]
10097271c:     	stur	q0, [x29, #-0xa0]
100972720:     	ldr	x8, [x21, #0x70]
100972724:     	stur	x8, [x29, #-0x90]
100972728:     	stp	xzr, xzr, [x21, #0x68]
10097272c:     	str	xzr, [x21, #0x60]
100972730:     	mov	w25, #0x5b              ; =91
100972734:     	b	0x10097217c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x21c>
100972738:     	mov	w24, #0x1               ; =1
10097273c:     	ldr	x25, [sp, #0xb8]
100972740:     	ldr	x8, [x20]
100972744:     	subs	x8, x8, #0x1
100972748:     	str	x8, [x20]
10097274c:     	b.ne	0x1009727bc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x85c>
100972750:     	b	0x100972a78 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xb18>
100972754:     	ldr	x9, [x8, #0x70]
100972758:     	cbz	x9, 0x100972788 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x828>
10097275c:     	ldr	x9, [x9]
100972760:     	cbz	x9, 0x100972788 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x828>
100972764:     	mov	x0, x20
100972768:     	blr	x9
10097276c:     	b	0x1009727a0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x840>
100972770:     	ldr	x25, [sp, #0xb8]
100972774:     	ldr	x8, [x20]
100972778:     	subs	x8, x8, #0x1
10097277c:     	str	x8, [x20]
100972780:     	b.ne	0x1009727bc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x85c>
100972784:     	b	0x100972a78 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xb18>
100972788:     	ldr	x8, [x8, #0x68]
10097278c:     	cbz	x8, 0x1009727a8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x848>
100972790:     	ldr	x8, [x8]
100972794:     	cbz	x8, 0x1009727a8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x848>
100972798:     	mov	x0, x20
10097279c:     	blr	x8
1009727a0:     	cmp	x0, #0x0
1009727a4:     	b.le	0x100972a64 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xb04>
1009727a8:     	mov	w24, #0x1               ; =1
1009727ac:     	ldr	x8, [x20]
1009727b0:     	subs	x8, x8, #0x1
1009727b4:     	str	x8, [x20]
1009727b8:     	b.eq	0x100972a78 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xb18>
1009727bc:     	cbz	w24, 0x100972a8c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xb2c>
1009727c0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1009727c4:     	ldr	x0, [x8, #0xba8]
1009727c8:     	ldr	x20, [x0, #0x20]
1009727cc:     	ldrb	w8, [x20, #0xa]
1009727d0:     	cbz	w8, 0x100974188 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2228>
1009727d4:     	ldr	w8, [x20, #0xc]
1009727d8:     	cbz	w8, 0x1009727f8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x898>
1009727dc:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1009727e0:     	ldr	w10, [x9, #0xc1c]
1009727e4:     	cmp	w8, w10
1009727e8:     	b.ne	0x10097281c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x8bc>
1009727ec:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009727f0:     	ldr	x0, [x8, #0xd88]
1009727f4:     	b	0x10097283c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x8dc>
1009727f8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1009727fc:     	ldr	w8, [x9, #0xc14]
100972800:     	add	w10, w8, #0x1
100972804:     	str	w10, [x9, #0xc14]
100972808:     	str	w8, [x20, #0xc]
10097280c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100972810:     	ldr	w10, [x9, #0xc1c]
100972814:     	cmp	w8, w10
100972818:     	b.eq	0x1009727ec <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x88c>
10097281c:     	str	w8, [x9, #0xc1c]
100972820:     	adrp	x24, 0x10260b000 <__MergedGlobals.147+0xe18>
100972824:     	add	x24, x24, #0xd88
100972828:     	ldr	x1, [x24, #0x188]
10097282c:     	ldr	x2, [x1, #0x18]
100972830:     	mov	x0, x20
100972834:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100972838:     	str	x0, [x24]
10097283c:     	tbnz	x0, #0x3f, 0x1009741c8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2268>
100972840:     	ldrb	w8, [x20, #0x9]
100972844:     	mov	w9, #0x1                ; =1
100972848:     	lsl	x8, x9, x8
10097284c:     	add	x8, x20, x8
100972850:     	add	x24, x8, #0x20
100972854:     	add	x8, x24, x0, lsl #4
100972858:     	ldr	x1, [x8, #0x8]
10097285c:     	cbz	x1, 0x10097419c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x223c>
100972860:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100972864:     	ldr	x2, [x8, #0xf18]
100972868:     	mov	x0, x21
10097286c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100972870:     	mov	x24, x0
100972874:     	cbz	x0, 0x100972a1c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xabc>
100972878:     	mov	w8, #0x5d               ; =93
10097287c:     	str	w8, [x23, #0x28]
100972880:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100972884:     	ldr	x2, [x8, #0xf20]
100972888:     	mov	x0, x21
10097288c:     	mov	x1, x24
100972890:     	mov	x3, x19
100972894:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100972898:     	mov	x20, x0
10097289c:     	ldr	x8, [x24]
1009728a0:     	subs	x8, x8, #0x1
1009728a4:     	str	x8, [x24]
1009728a8:     	b.ne	0x1009728bc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x95c>
1009728ac:     	ldr	x8, [x24, #0x8]
1009728b0:     	ldr	x8, [x8, #0x30]
1009728b4:     	mov	x0, x24
1009728b8:     	blr	x8
1009728bc:     	cbz	x20, 0x100972a30 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xad0>
1009728c0:     	ldr	x2, [x27, #0x1d0]
1009728c4:     	mov	x0, x21
1009728c8:     	mov	x1, x20
1009728cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009728d0:     	mov	x24, x0
1009728d4:     	ldr	x8, [x20]
1009728d8:     	subs	x8, x8, #0x1
1009728dc:     	str	x8, [x20]
1009728e0:     	b.ne	0x1009728f4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x994>
1009728e4:     	ldr	x8, [x20, #0x8]
1009728e8:     	ldr	x8, [x8, #0x30]
1009728ec:     	mov	x0, x20
1009728f0:     	blr	x8
1009728f4:     	cbz	x24, 0x100972a1c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xabc>
1009728f8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009728fc:     	ldr	x2, [x8, #0xf28]
100972900:     	mov	x0, x21
100972904:     	mov	x1, x24
100972908:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10097290c:     	mov	x20, x0
100972910:     	ldr	x8, [x24]
100972914:     	subs	x8, x8, #0x1
100972918:     	str	x8, [x24]
10097291c:     	b.ne	0x100972930 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x9d0>
100972920:     	ldr	x8, [x24, #0x8]
100972924:     	ldr	x8, [x8, #0x30]
100972928:     	mov	x0, x24
10097292c:     	blr	x8
100972930:     	ldr	x25, [sp, #0xb8]
100972934:     	cbz	x20, 0x100972a30 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xad0>
100972938:     	mov	w8, #0x5d               ; =93
10097293c:     	str	w8, [x23, #0x28]
100972940:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100972944:     	ldr	x2, [x8, #0xf30]
100972948:     	mov	x0, x21
10097294c:     	mov	x1, x20
100972950:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100972954:     	mov	x9, x0
100972958:     	ldr	x8, [x20]
10097295c:     	subs	x8, x8, #0x1
100972960:     	str	x8, [x20]
100972964:     	b.ne	0x100972980 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xa20>
100972968:     	ldr	x8, [x20, #0x8]
10097296c:     	ldr	x8, [x8, #0x30]
100972970:     	mov	x0, x20
100972974:     	mov	x20, x9
100972978:     	blr	x8
10097297c:     	mov	x9, x20
100972980:     	cbz	x9, 0x100972c88 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xd28>
100972984:     	str	x9, [sp, #0xb0]
100972988:     	mov	x0, x21
10097298c:     	mov	x1, #0x0                ; =0
100972990:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100972994:     	mov	x24, x0
100972998:     	ldr	x2, [x27, #0x160]
10097299c:     	mov	x0, x21
1009729a0:     	mov	x1, x25
1009729a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009729a8:     	cbz	x0, 0x100972ca0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xd40>
1009729ac:     	mov	x26, x0
1009729b0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009729b4:     	ldr	x20, [x8, #0xf38]
1009729b8:     	mov	x0, x21
1009729bc:     	mov	x1, #0x0                ; =0
1009729c0:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1009729c4:     	mov	x25, x0
1009729c8:     	mov	w8, #0x5f               ; =95
1009729cc:     	str	w8, [x23, #0x28]
1009729d0:     	stp	x20, x0, [x29, #-0x80]
1009729d4:     	sub	x2, x29, #0x80
1009729d8:     	mov	x0, x21
1009729dc:     	mov	x1, x26
1009729e0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1009729e4:     	mov	x20, x0
1009729e8:     	ldr	x8, [x26]
1009729ec:     	subs	x8, x8, #0x1
1009729f0:     	str	x8, [x26]
1009729f4:     	b.eq	0x100972cd4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xd74>
1009729f8:     	ldr	x8, [x25]
1009729fc:     	subs	x8, x8, #0x1
100972a00:     	str	x8, [x25]
100972a04:     	b.eq	0x100972cf4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xd94>
100972a08:     	cbnz	x20, 0x100972d08 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xda8>
100972a0c:     	mov	x22, #0x0               ; =0
100972a10:     	mov	x27, #0x0               ; =0
100972a14:     	mov	x28, #0x0               ; =0
100972a18:     	b	0x100972cb0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xd50>
100972a1c:     	mov	x22, #0x0               ; =0
100972a20:     	mov	x27, #0x0               ; =0
100972a24:     	mov	x28, #0x0               ; =0
100972a28:     	mov	x20, #0x0               ; =0
100972a2c:     	b	0x100972a40 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xae0>
100972a30:     	mov	x22, #0x0               ; =0
100972a34:     	mov	x27, #0x0               ; =0
100972a38:     	mov	x28, #0x0               ; =0
100972a3c:     	mov	x24, #0x0               ; =0
100972a40:     	mov	x9, #0x0                ; =0
100972a44:     	ldr	q0, [x21, #0x60]
100972a48:     	stur	q0, [x29, #-0xa0]
100972a4c:     	ldr	x8, [x21, #0x70]
100972a50:     	stur	x8, [x29, #-0x90]
100972a54:     	stp	xzr, xzr, [x21, #0x68]
100972a58:     	str	xzr, [x21, #0x60]
100972a5c:     	mov	w25, #0x5d              ; =93
100972a60:     	b	0x10097217c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x21c>
100972a64:     	csetm	w24, ne
100972a68:     	ldr	x8, [x20]
100972a6c:     	subs	x8, x8, #0x1
100972a70:     	str	x8, [x20]
100972a74:     	b.ne	0x1009727bc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x85c>
100972a78:     	ldr	x8, [x20, #0x8]
100972a7c:     	ldr	x8, [x8, #0x30]
100972a80:     	mov	x0, x20
100972a84:     	blr	x8
100972a88:     	cbnz	w24, 0x1009727c0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x860>
100972a8c:     	mov	x0, x21
100972a90:     	mov	x1, #0x0                ; =0
100972a94:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100972a98:     	mov	x24, x0
100972a9c:     	mov	x26, #0x0               ; =0
100972aa0:     	mov	x27, #0x0               ; =0
100972aa4:     	mov	x28, #0x0               ; =0
100972aa8:     	mov	x20, #0x0               ; =0
100972aac:     	mov	x23, #0x0               ; =0
100972ab0:     	str	xzr, [sp, #0xb0]
100972ab4:     	ldr	x8, [x21, #0x38]
100972ab8:     	ldr	x9, [x8, #0x8]
100972abc:     	ldp	x21, x9, [x9, #0x28]
100972ac0:     	str	x9, [x8, #0x8]
100972ac4:     	mov	w8, #-0x1               ; =-1
100972ac8:     	str	w8, [x21, #0x40]
100972acc:     	ldr	x0, [x21, #0x10]
100972ad0:     	cbz	x0, 0x100972af4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xb94>
100972ad4:     	str	xzr, [x21, #0x10]
100972ad8:     	ldr	x8, [x0]
100972adc:     	subs	x8, x8, #0x1
100972ae0:     	str	x8, [x0]
100972ae4:     	b.ne	0x100972af4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xb94>
100972ae8:     	ldr	x8, [x0, #0x8]
100972aec:     	ldr	x8, [x8, #0x30]
100972af0:     	blr	x8
100972af4:     	ldr	x8, [x21]
100972af8:     	subs	x8, x8, #0x1
100972afc:     	str	x8, [x21]
100972b00:     	b.eq	0x100972b24 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xbc4>
100972b04:     	str	xzr, [x21, #0x88]
100972b08:     	ldr	x8, [x22]
100972b0c:     	subs	x8, x8, #0x1
100972b10:     	str	x8, [x22]
100972b14:     	b.eq	0x100972b48 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xbe8>
100972b18:     	ldr	x0, [sp, #0xb0]
100972b1c:     	cbnz	x0, 0x100972b60 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xc00>
100972b20:     	b	0x100972b7c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xc1c>
100972b24:     	ldr	x8, [x21, #0x8]
100972b28:     	ldr	x8, [x8, #0x30]
100972b2c:     	mov	x0, x21
100972b30:     	blr	x8
100972b34:     	str	xzr, [x21, #0x88]
100972b38:     	ldr	x8, [x22]
100972b3c:     	subs	x8, x8, #0x1
100972b40:     	str	x8, [x22]
100972b44:     	b.ne	0x100972b18 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xbb8>
100972b48:     	ldr	x8, [x22, #0x8]
100972b4c:     	ldr	x8, [x8, #0x30]
100972b50:     	mov	x0, x22
100972b54:     	blr	x8
100972b58:     	ldr	x0, [sp, #0xb0]
100972b5c:     	cbz	x0, 0x100972b7c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xc1c>
100972b60:     	ldr	x8, [x0]
100972b64:     	subs	x8, x8, #0x1
100972b68:     	str	x8, [x0]
100972b6c:     	b.ne	0x100972b7c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xc1c>
100972b70:     	ldr	x8, [x0, #0x8]
100972b74:     	ldr	x8, [x8, #0x30]
100972b78:     	blr	x8
100972b7c:     	mov	x21, x26
100972b80:     	cbz	x23, 0x100972ba4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xc44>
100972b84:     	ldr	x8, [x23]
100972b88:     	subs	x8, x8, #0x1
100972b8c:     	str	x8, [x23]
100972b90:     	b.ne	0x100972ba4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xc44>
100972b94:     	ldr	x8, [x23, #0x8]
100972b98:     	ldr	x8, [x8, #0x30]
100972b9c:     	mov	x0, x23
100972ba0:     	blr	x8
100972ba4:     	cbz	x20, 0x100972bc8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xc68>
100972ba8:     	ldr	x8, [x20]
100972bac:     	subs	x8, x8, #0x1
100972bb0:     	str	x8, [x20]
100972bb4:     	b.ne	0x100972bc8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xc68>
100972bb8:     	ldr	x8, [x20, #0x8]
100972bbc:     	ldr	x8, [x8, #0x30]
100972bc0:     	mov	x0, x20
100972bc4:     	blr	x8
100972bc8:     	cbz	x28, 0x100972bec <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xc8c>
100972bcc:     	ldr	x8, [x28]
100972bd0:     	subs	x8, x8, #0x1
100972bd4:     	str	x8, [x28]
100972bd8:     	b.ne	0x100972bec <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xc8c>
100972bdc:     	ldr	x8, [x28, #0x8]
100972be0:     	ldr	x8, [x8, #0x30]
100972be4:     	mov	x0, x28
100972be8:     	blr	x8
100972bec:     	cbz	x27, 0x100972c10 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xcb0>
100972bf0:     	ldr	x8, [x27]
100972bf4:     	subs	x8, x8, #0x1
100972bf8:     	str	x8, [x27]
100972bfc:     	b.ne	0x100972c10 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xcb0>
100972c00:     	ldr	x8, [x27, #0x8]
100972c04:     	ldr	x8, [x8, #0x30]
100972c08:     	mov	x0, x27
100972c0c:     	blr	x8
100972c10:     	cbz	x21, 0x100972c34 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xcd4>
100972c14:     	ldr	x8, [x21]
100972c18:     	subs	x8, x8, #0x1
100972c1c:     	str	x8, [x21]
100972c20:     	b.ne	0x100972c34 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xcd4>
100972c24:     	ldr	x8, [x21, #0x8]
100972c28:     	ldr	x8, [x8, #0x30]
100972c2c:     	mov	x0, x21
100972c30:     	blr	x8
100972c34:     	ldr	x8, [x25]
100972c38:     	subs	x8, x8, #0x1
100972c3c:     	str	x8, [x25]
100972c40:     	ldr	x22, [sp, #0xc8]
100972c44:     	b.eq	0x100972c60 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xd00>
100972c48:     	ldr	x8, [x22]
100972c4c:     	subs	x8, x8, #0x1
100972c50:     	str	x8, [x22]
100972c54:     	mov	x0, x24
100972c58:     	b.ne	0x1009724a4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x544>
100972c5c:     	b	0x10097248c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x52c>
100972c60:     	ldr	x8, [x25, #0x8]
100972c64:     	ldr	x8, [x8, #0x30]
100972c68:     	mov	x0, x25
100972c6c:     	blr	x8
100972c70:     	ldr	x8, [x22]
100972c74:     	subs	x8, x8, #0x1
100972c78:     	str	x8, [x22]
100972c7c:     	mov	x0, x24
100972c80:     	b.ne	0x1009724a4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x544>
100972c84:     	b	0x10097248c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x52c>
100972c88:     	mov	x22, #0x0               ; =0
100972c8c:     	mov	x27, #0x0               ; =0
100972c90:     	mov	x28, #0x0               ; =0
100972c94:     	mov	x20, #0x0               ; =0
100972c98:     	mov	x24, #0x0               ; =0
100972c9c:     	b	0x100972a44 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xae4>
100972ca0:     	mov	x22, #0x0               ; =0
100972ca4:     	mov	x27, #0x0               ; =0
100972ca8:     	mov	x28, #0x0               ; =0
100972cac:     	mov	x20, #0x0               ; =0
100972cb0:     	ldr	q0, [x21, #0x60]
100972cb4:     	stur	q0, [x29, #-0xa0]
100972cb8:     	ldr	x8, [x21, #0x70]
100972cbc:     	stur	x8, [x29, #-0x90]
100972cc0:     	stp	xzr, xzr, [x21, #0x68]
100972cc4:     	str	xzr, [x21, #0x60]
100972cc8:     	mov	w25, #0x5f              ; =95
100972ccc:     	ldr	x9, [sp, #0xb0]
100972cd0:     	b	0x10097217c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x21c>
100972cd4:     	ldr	x8, [x26, #0x8]
100972cd8:     	ldr	x8, [x8, #0x30]
100972cdc:     	mov	x0, x26
100972ce0:     	blr	x8
100972ce4:     	ldr	x8, [x25]
100972ce8:     	subs	x8, x8, #0x1
100972cec:     	str	x8, [x25]
100972cf0:     	b.ne	0x100972a08 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xaa8>
100972cf4:     	ldr	x8, [x25, #0x8]
100972cf8:     	ldr	x8, [x8, #0x30]
100972cfc:     	mov	x0, x25
100972d00:     	blr	x8
100972d04:     	cbz	x20, 0x100972a0c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xaac>
100972d08:     	mov	x0, x20
100972d0c:     	bl	0x1024a773c <_MAKE_ITERATOR>
100972d10:     	ldr	x8, [x20]
100972d14:     	subs	x8, x8, #0x1
100972d18:     	str	x8, [x20]
100972d1c:     	str	x0, [sp, #0x88]
100972d20:     	b.ne	0x100972d38 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xdd8>
100972d24:     	ldr	x8, [x20, #0x8]
100972d28:     	ldr	x8, [x8, #0x30]
100972d2c:     	mov	x0, x20
100972d30:     	blr	x8
100972d34:     	ldr	x0, [sp, #0x88]
100972d38:     	ldr	x9, [sp, #0xb0]
100972d3c:     	mov	x22, #0x0               ; =0
100972d40:     	mov	x27, #0x0               ; =0
100972d44:     	mov	x28, #0x0               ; =0
100972d48:     	mov	x20, #0x0               ; =0
100972d4c:     	cbz	x0, 0x10097413c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x21dc>
100972d50:     	str	x24, [sp, #0x78]
100972d54:     	ldr	x8, [x0, #0x8]
100972d58:     	ldr	x8, [x8, #0xe0]
100972d5c:     	mov	x26, x22
100972d60:     	cbz	x8, 0x1009748d4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2974>
100972d64:     	blr	x8
100972d68:     	cbz	x0, 0x1009748e4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2984>
100972d6c:     	mov	x19, x0
100972d70:     	cbz	x20, 0x100972dc4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xe64>
100972d74:     	ldr	x8, [x20]
100972d78:     	subs	x8, x8, #0x1
100972d7c:     	str	x8, [x20]
100972d80:     	b.ne	0x100972d94 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xe34>
100972d84:     	ldr	x8, [x20, #0x8]
100972d88:     	ldr	x8, [x8, #0x30]
100972d8c:     	mov	x0, x20
100972d90:     	blr	x8
100972d94:     	ldr	x8, [x19]
100972d98:     	add	x8, x8, #0x1
100972d9c:     	str	x8, [x19]
100972da0:     	ldr	x8, [x20]
100972da4:     	subs	x8, x8, #0x1
100972da8:     	str	x8, [x20]
100972dac:     	b.ne	0x100972dd0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xe70>
100972db0:     	ldr	x8, [x20, #0x8]
100972db4:     	ldr	x8, [x8, #0x30]
100972db8:     	mov	x0, x20
100972dbc:     	blr	x8
100972dc0:     	b	0x100972dd0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xe70>
100972dc4:     	ldr	x8, [x19]
100972dc8:     	add	x8, x8, #0x1
100972dcc:     	str	x8, [x19]
100972dd0:     	str	x19, [sp, #0xa8]
100972dd4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100972dd8:     	add	x8, x8, #0xf40
100972ddc:     	ldp	x20, x1, [x8]
100972de0:     	mov	x0, x21
100972de4:     	bl	0x10240e0dc <_DICT_COPY>
100972de8:     	mov	x25, x0
100972dec:     	mov	w0, #0x3                ; =3
100972df0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100972df4:     	str	x0, [sp, #0xa0]
100972df8:     	mov	x1, x20
100972dfc:     	mov	x2, x25
100972e00:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100972e04:     	ldr	x8, [x25]
100972e08:     	subs	x8, x8, #0x1
100972e0c:     	str	x8, [x25]
100972e10:     	b.ne	0x100972e24 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xec4>
100972e14:     	ldr	x8, [x25, #0x8]
100972e18:     	ldr	x8, [x8, #0x30]
100972e1c:     	mov	x0, x25
100972e20:     	blr	x8
100972e24:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100972e28:     	add	x8, x8, #0xf78
100972e2c:     	ldr	x8, [x8, #0x298]
100972e30:     	str	x8, [sp, #0x90]
100972e34:     	adrp	x19, 0x10260b000 <__MergedGlobals.147+0xe18>
100972e38:     	add	x19, x19, #0xec0
100972e3c:     	ldp	x8, x20, [x19, #0x90]
100972e40:     	str	x8, [sp, #0x80]
100972e44:     	mov	w0, #0x3                ; =3
100972e48:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100972e4c:     	mov	x25, x0
100972e50:     	ldr	x1, [sp, #0x90]
100972e54:     	mov	x2, x20
100972e58:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100972e5c:     	ldr	x8, [x19, #0xa0]
100972e60:     	str	x8, [sp, #0x90]
100972e64:     	ldr	x2, [x19]
100972e68:     	mov	x0, x21
100972e6c:     	ldr	x19, [sp, #0xa8]
100972e70:     	mov	x1, x19
100972e74:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
100972e78:     	str	x25, [sp, #0x98]
100972e7c:     	cbz	x0, 0x100974284 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2324>
100972e80:     	mov	x20, x0
100972e84:     	mov	x0, x25
100972e88:     	ldr	x1, [sp, #0x90]
100972e8c:     	mov	x2, x20
100972e90:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100972e94:     	ldr	x8, [x20]
100972e98:     	subs	x8, x8, #0x1
100972e9c:     	str	x8, [x20]
100972ea0:     	b.ne	0x100972eb4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xf54>
100972ea4:     	ldr	x8, [x20, #0x8]
100972ea8:     	ldr	x8, [x8, #0x30]
100972eac:     	mov	x0, x20
100972eb0:     	blr	x8
100972eb4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100972eb8:     	add	x8, x8, #0xec0
100972ebc:     	ldr	x9, [x8, #0xa8]
100972ec0:     	str	x9, [sp, #0x90]
100972ec4:     	ldr	x2, [x8]
100972ec8:     	mov	x0, x21
100972ecc:     	mov	x1, x19
100972ed0:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
100972ed4:     	cbz	x0, 0x100974284 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2324>
100972ed8:     	mov	x25, x0
100972edc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100972ee0:     	add	x8, x8, #0xf78
100972ee4:     	ldr	x2, [x8, #0x10]
100972ee8:     	mov	x0, x21
100972eec:     	mov	x1, x25
100972ef0:     	bl	0x100969c3c <_LOOKUP_SUBSCRIPT_CONST>
100972ef4:     	mov	x20, x0
100972ef8:     	ldr	x8, [x25]
100972efc:     	subs	x8, x8, #0x1
100972f00:     	str	x8, [x25]
100972f04:     	b.ne	0x100972f18 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xfb8>
100972f08:     	ldr	x8, [x25, #0x8]
100972f0c:     	ldr	x8, [x8, #0x30]
100972f10:     	mov	x0, x25
100972f14:     	blr	x8
100972f18:     	cbz	x20, 0x100974284 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2324>
100972f1c:     	ldp	x1, x19, [sp, #0x90]
100972f20:     	mov	x0, x19
100972f24:     	mov	x2, x20
100972f28:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100972f2c:     	ldr	x8, [x20]
100972f30:     	subs	x8, x8, #0x1
100972f34:     	str	x8, [x20]
100972f38:     	b.ne	0x100972f4c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xfec>
100972f3c:     	ldr	x8, [x20, #0x8]
100972f40:     	ldr	x8, [x8, #0x30]
100972f44:     	mov	x0, x20
100972f48:     	blr	x8
100972f4c:     	ldr	x0, [sp, #0xa0]
100972f50:     	ldr	x1, [sp, #0x80]
100972f54:     	mov	x2, x19
100972f58:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100972f5c:     	ldr	x8, [x19]
100972f60:     	subs	x8, x8, #0x1
100972f64:     	str	x8, [x19]
100972f68:     	b.ne	0x100972f7c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x101c>
100972f6c:     	ldr	x8, [x19, #0x8]
100972f70:     	ldr	x8, [x8, #0x30]
100972f74:     	mov	x0, x19
100972f78:     	blr	x8
100972f7c:     	adrp	x19, 0x10260b000 <__MergedGlobals.147+0xe18>
100972f80:     	add	x19, x19, #0xec8
100972f84:     	ldr	x8, [x19, #0xa8]
100972f88:     	str	x8, [sp, #0x90]
100972f8c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100972f90:     	add	x8, x8, #0xf78
100972f94:     	ldr	x20, [x8, #0x298]
100972f98:     	ldr	x25, [x19, #0x90]
100972f9c:     	mov	w0, #0x2                ; =2
100972fa0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100972fa4:     	str	x0, [sp, #0x98]
100972fa8:     	mov	x1, x20
100972fac:     	mov	x2, x25
100972fb0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100972fb4:     	ldr	x8, [x19, #0x98]
100972fb8:     	str	x8, [sp, #0x80]
100972fbc:     	ldr	x2, [x19]
100972fc0:     	mov	x0, x21
100972fc4:     	ldr	x1, [sp, #0xa8]
100972fc8:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
100972fcc:     	cbz	x0, 0x10097425c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x22fc>
100972fd0:     	mov	x25, x0
100972fd4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100972fd8:     	ldr	x2, [x8, #0xf78]
100972fdc:     	mov	x0, x21
100972fe0:     	mov	x1, x25
100972fe4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100972fe8:     	mov	x20, x0
100972fec:     	ldr	x8, [x25]
100972ff0:     	subs	x8, x8, #0x1
100972ff4:     	str	x8, [x25]
100972ff8:     	b.ne	0x10097300c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x10ac>
100972ffc:     	ldr	x8, [x25, #0x8]
100973000:     	ldr	x8, [x8, #0x30]
100973004:     	mov	x0, x25
100973008:     	blr	x8
10097300c:     	cbz	x20, 0x10097425c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x22fc>
100973010:     	mov	w8, #0x63               ; =99
100973014:     	str	w8, [x23, #0x28]
100973018:     	mov	x0, x21
10097301c:     	mov	x1, x20
100973020:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100973024:     	mov	x25, x0
100973028:     	ldr	x8, [x20]
10097302c:     	subs	x8, x8, #0x1
100973030:     	str	x8, [x20]
100973034:     	b.ne	0x100973048 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x10e8>
100973038:     	ldr	x8, [x20, #0x8]
10097303c:     	ldr	x8, [x8, #0x30]
100973040:     	mov	x0, x20
100973044:     	blr	x8
100973048:     	cbz	x25, 0x10097425c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x22fc>
10097304c:     	mov	w8, #0x63               ; =99
100973050:     	str	w8, [x23, #0x28]
100973054:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100973058:     	add	x8, x8, #0x300
10097305c:     	ldr	x1, [x8]
100973060:     	mov	x0, x21
100973064:     	mov	x2, x25
100973068:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10097306c:     	mov	x19, x0
100973070:     	ldr	x8, [x25]
100973074:     	subs	x8, x8, #0x1
100973078:     	str	x8, [x25]
10097307c:     	b.ne	0x100973090 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1130>
100973080:     	ldr	x8, [x25, #0x8]
100973084:     	ldr	x8, [x8, #0x30]
100973088:     	mov	x0, x25
10097308c:     	blr	x8
100973090:     	mov	x0, x21
100973094:     	mov	x1, x19
100973098:     	bl	0x102412794 <_MAKE_LIST>
10097309c:     	mov	x20, x0
1009730a0:     	ldr	x8, [x19]
1009730a4:     	subs	x8, x8, #0x1
1009730a8:     	str	x8, [x19]
1009730ac:     	b.ne	0x1009730c0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1160>
1009730b0:     	ldr	x8, [x19, #0x8]
1009730b4:     	ldr	x8, [x8, #0x30]
1009730b8:     	mov	x0, x19
1009730bc:     	blr	x8
1009730c0:     	ldr	x25, [sp, #0x98]
1009730c4:     	ldr	x19, [sp, #0xa8]
1009730c8:     	cbz	x20, 0x10097425c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x22fc>
1009730cc:     	mov	x0, x25
1009730d0:     	ldr	x1, [sp, #0x80]
1009730d4:     	mov	x2, x20
1009730d8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1009730dc:     	ldr	x8, [x20]
1009730e0:     	subs	x8, x8, #0x1
1009730e4:     	str	x8, [x20]
1009730e8:     	b.ne	0x1009730fc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x119c>
1009730ec:     	ldr	x8, [x20, #0x8]
1009730f0:     	ldr	x8, [x8, #0x30]
1009730f4:     	mov	x0, x20
1009730f8:     	blr	x8
1009730fc:     	ldr	x0, [sp, #0xa0]
100973100:     	ldr	x1, [sp, #0x90]
100973104:     	mov	x2, x25
100973108:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10097310c:     	ldr	x8, [x25]
100973110:     	subs	x8, x8, #0x1
100973114:     	str	x8, [x25]
100973118:     	b.ne	0x10097312c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x11cc>
10097311c:     	ldr	x8, [x25, #0x8]
100973120:     	ldr	x8, [x8, #0x30]
100973124:     	mov	x0, x25
100973128:     	blr	x8
10097312c:     	cbz	x28, 0x100973150 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x11f0>
100973130:     	ldr	x8, [x28]
100973134:     	subs	x8, x8, #0x1
100973138:     	str	x8, [x28]
10097313c:     	b.ne	0x100973150 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x11f0>
100973140:     	ldr	x8, [x28, #0x8]
100973144:     	ldr	x8, [x8, #0x30]
100973148:     	mov	x0, x28
10097314c:     	blr	x8
100973150:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100973154:     	ldr	x2, [x8, #0xed0]
100973158:     	mov	x0, x21
10097315c:     	mov	x1, x19
100973160:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
100973164:     	cbz	x0, 0x10097432c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x23cc>
100973168:     	mov	x20, x0
10097316c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100973170:     	ldr	x8, [x8, #0x3a0]
100973174:     	cmp	x0, x8
100973178:     	b.eq	0x1009731c4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1264>
10097317c:     	mov	w25, #0x1               ; =1
100973180:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100973184:     	ldr	x8, [x8, #0x380]
100973188:     	cmp	x20, x8
10097318c:     	b.eq	0x100973220 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x12c0>
100973190:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100973194:     	ldr	x8, [x8, #0x388]
100973198:     	cmp	x20, x8
10097319c:     	b.eq	0x100973220 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x12c0>
1009731a0:     	ldr	x8, [x20, #0x8]
1009731a4:     	ldr	x9, [x8, #0x60]
1009731a8:     	cbz	x9, 0x1009731cc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x126c>
1009731ac:     	ldr	x9, [x9, #0x48]
1009731b0:     	cbz	x9, 0x1009731cc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x126c>
1009731b4:     	mov	x0, x20
1009731b8:     	blr	x9
1009731bc:     	sxtw	x0, w0
1009731c0:     	b	0x100973200 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x12a0>
1009731c4:     	mov	w25, #0x0               ; =0
1009731c8:     	b	0x100973220 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x12c0>
1009731cc:     	ldr	x9, [x8, #0x70]
1009731d0:     	cbz	x9, 0x1009731e8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1288>
1009731d4:     	ldr	x9, [x9]
1009731d8:     	cbz	x9, 0x1009731e8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1288>
1009731dc:     	mov	x0, x20
1009731e0:     	blr	x9
1009731e4:     	b	0x100973200 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x12a0>
1009731e8:     	ldr	x8, [x8, #0x68]
1009731ec:     	cbz	x8, 0x100973208 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x12a8>
1009731f0:     	ldr	x8, [x8]
1009731f4:     	cbz	x8, 0x100973208 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x12a8>
1009731f8:     	mov	x0, x20
1009731fc:     	blr	x8
100973200:     	cmp	x0, #0x0
100973204:     	b.le	0x100973210 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x12b0>
100973208:     	mov	w25, #0x0               ; =0
10097320c:     	b	0x100973214 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x12b4>
100973210:     	cbnz	x0, 0x100974540 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x25e0>
100973214:     	mov	x22, x26
100973218:     	ldr	x24, [sp, #0x78]
10097321c:     	ldr	x19, [sp, #0xa8]
100973220:     	ldr	x8, [x20]
100973224:     	subs	x8, x8, #0x1
100973228:     	str	x8, [x20]
10097322c:     	b.ne	0x100973240 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x12e0>
100973230:     	ldr	x8, [x20, #0x8]
100973234:     	ldr	x8, [x8, #0x30]
100973238:     	mov	x0, x20
10097323c:     	blr	x8
100973240:     	tbnz	w25, #0x0, 0x10097339c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x143c>
100973244:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100973248:     	add	x8, x8, #0xf78
10097324c:     	ldr	x20, [x8, #0x298]
100973250:     	mov	x24, x19
100973254:     	adrp	x19, 0x10260b000 <__MergedGlobals.147+0xe18>
100973258:     	add	x19, x19, #0xed0
10097325c:     	ldr	x25, [x19, #0x88]
100973260:     	mov	w0, #0x3                ; =3
100973264:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100973268:     	mov	x28, x0
10097326c:     	mov	x1, x20
100973270:     	mov	x2, x25
100973274:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100973278:     	ldr	x25, [x19, #0x90]
10097327c:     	ldr	x2, [x19]
100973280:     	mov	x0, x21
100973284:     	mov	x22, x24
100973288:     	mov	x1, x24
10097328c:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
100973290:     	mov	x24, x28
100973294:     	cbz	x0, 0x1009742ec <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x238c>
100973298:     	mov	x20, x0
10097329c:     	mov	x0, x28
1009732a0:     	mov	x1, x25
1009732a4:     	mov	x2, x20
1009732a8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1009732ac:     	ldr	x8, [x20]
1009732b0:     	subs	x8, x8, #0x1
1009732b4:     	str	x8, [x20]
1009732b8:     	b.ne	0x1009732cc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x136c>
1009732bc:     	ldr	x8, [x20, #0x8]
1009732c0:     	ldr	x8, [x8, #0x30]
1009732c4:     	mov	x0, x20
1009732c8:     	blr	x8
1009732cc:     	ldr	x25, [x19, #0x98]
1009732d0:     	ldr	x2, [x19]
1009732d4:     	mov	x0, x21
1009732d8:     	mov	x1, x22
1009732dc:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
1009732e0:     	cbz	x0, 0x1009742ec <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x238c>
1009732e4:     	mov	x20, x0
1009732e8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1009732ec:     	add	x8, x8, #0xf78
1009732f0:     	ldr	x2, [x8, #0x10]
1009732f4:     	mov	x0, x21
1009732f8:     	mov	x1, x20
1009732fc:     	bl	0x100969c3c <_LOOKUP_SUBSCRIPT_CONST>
100973300:     	mov	x28, x0
100973304:     	ldr	x8, [x20]
100973308:     	subs	x8, x8, #0x1
10097330c:     	str	x8, [x20]
100973310:     	b.ne	0x100973324 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x13c4>
100973314:     	ldr	x8, [x20, #0x8]
100973318:     	ldr	x8, [x8, #0x30]
10097331c:     	mov	x0, x20
100973320:     	blr	x8
100973324:     	cbz	x28, 0x1009742ec <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x238c>
100973328:     	mov	x0, x24
10097332c:     	mov	x1, x25
100973330:     	mov	x2, x28
100973334:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100973338:     	ldr	x8, [x28]
10097333c:     	subs	x8, x8, #0x1
100973340:     	str	x8, [x28]
100973344:     	b.ne	0x100973358 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x13f8>
100973348:     	ldr	x8, [x28, #0x8]
10097334c:     	ldr	x8, [x8, #0x30]
100973350:     	mov	x0, x28
100973354:     	blr	x8
100973358:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10097335c:     	ldr	x1, [x8, #0xed0]
100973360:     	ldr	x0, [sp, #0xa0]
100973364:     	mov	x20, x24
100973368:     	mov	x2, x24
10097336c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100973370:     	ldr	x8, [x24]
100973374:     	subs	x8, x8, #0x1
100973378:     	str	x8, [x24]
10097337c:     	mov	x22, x26
100973380:     	ldr	x24, [sp, #0x78]
100973384:     	ldr	x19, [sp, #0xa8]
100973388:     	b.ne	0x10097339c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x143c>
10097338c:     	ldr	x8, [x20, #0x8]
100973390:     	ldr	x8, [x8, #0x30]
100973394:     	mov	x0, x20
100973398:     	blr	x8
10097339c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009733a0:     	add	x8, x8, #0xeb8
1009733a4:     	ldr	x20, [x8, #0xc8]
1009733a8:     	ldr	x2, [x8]
1009733ac:     	mov	x0, x21
1009733b0:     	mov	x1, x19
1009733b4:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
1009733b8:     	cbz	x0, 0x10097434c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x23ec>
1009733bc:     	mov	x25, x0
1009733c0:     	mov	x0, x21
1009733c4:     	mov	w1, #0x1                ; =1
1009733c8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1009733cc:     	mov	x28, x0
1009733d0:     	ldr	x8, [x0, #0x18]
1009733d4:     	str	x25, [x8]
1009733d8:     	mov	w0, #0xa                ; =10
1009733dc:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1009733e0:     	str	x0, [sp, #0x80]
1009733e4:     	mov	x1, x20
1009733e8:     	mov	x2, x28
1009733ec:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1009733f0:     	ldr	x8, [x28]
1009733f4:     	subs	x8, x8, #0x1
1009733f8:     	str	x8, [x28]
1009733fc:     	b.ne	0x100973410 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x14b0>
100973400:     	ldr	x8, [x28, #0x8]
100973404:     	ldr	x8, [x8, #0x30]
100973408:     	mov	x0, x28
10097340c:     	blr	x8
100973410:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100973414:     	add	x8, x8, #0xf88
100973418:     	ldp	x20, x1, [x8]
10097341c:     	mov	x0, x21
100973420:     	bl	0x1024129d4 <_MAKE_LIST1>
100973424:     	mov	x25, x0
100973428:     	ldr	x28, [sp, #0x80]
10097342c:     	mov	x0, x28
100973430:     	mov	x1, x20
100973434:     	mov	x2, x25
100973438:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10097343c:     	ldr	x8, [x25]
100973440:     	subs	x8, x8, #0x1
100973444:     	str	x8, [x25]
100973448:     	b.ne	0x10097345c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x14fc>
10097344c:     	ldr	x8, [x25, #0x8]
100973450:     	ldr	x8, [x8, #0x30]
100973454:     	mov	x0, x25
100973458:     	blr	x8
10097345c:     	adrp	x19, 0x10260b000 <__MergedGlobals.147+0xe18>
100973460:     	add	x19, x19, #0xdf8
100973464:     	ldp	x1, x2, [x19, #0x1a0]
100973468:     	mov	x0, x28
10097346c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100973470:     	ldr	x25, [x19, #0x1b0]
100973474:     	ldr	x1, [x19]
100973478:     	ldr	x0, [sp, #0xb0]
10097347c:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
100973480:     	cbz	x0, 0x100974394 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2434>
100973484:     	mov	x20, x0
100973488:     	mov	x0, x28
10097348c:     	mov	x1, x25
100973490:     	mov	x2, x20
100973494:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100973498:     	ldr	x8, [x20]
10097349c:     	subs	x8, x8, #0x1
1009734a0:     	str	x8, [x20]
1009734a4:     	b.ne	0x1009734b8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1558>
1009734a8:     	ldr	x8, [x20, #0x8]
1009734ac:     	ldr	x8, [x8, #0x30]
1009734b0:     	mov	x0, x20
1009734b4:     	blr	x8
1009734b8:     	adrp	x19, 0x10260b000 <__MergedGlobals.147+0xe18>
1009734bc:     	add	x19, x19, #0xf40
1009734c0:     	ldp	x1, x2, [x19, #0x78]
1009734c4:     	mov	x0, x28
1009734c8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1009734cc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1009734d0:     	add	x8, x8, #0xf78
1009734d4:     	ldr	x28, [x8, #0x298]
1009734d8:     	ldp	x8, x25, [x19, #0x88]
1009734dc:     	str	x8, [sp, #0x98]
1009734e0:     	mov	w0, #0x3                ; =3
1009734e4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1009734e8:     	mov	x20, x0
1009734ec:     	mov	x1, x28
1009734f0:     	mov	x2, x25
1009734f4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1009734f8:     	ldr	x25, [x19, #0x98]
1009734fc:     	ldr	x1, [x19]
100973500:     	ldr	x2, [x19, #0x10]
100973504:     	ldr	x3, [x19, #0x30]
100973508:     	mov	x0, x21
10097350c:     	bl	0x102412c0c <_MAKE_LIST3>
100973510:     	mov	x28, x0
100973514:     	mov	x0, x20
100973518:     	mov	x1, x25
10097351c:     	mov	x2, x28
100973520:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100973524:     	ldr	x8, [x28]
100973528:     	subs	x8, x8, #0x1
10097352c:     	str	x8, [x28]
100973530:     	b.ne	0x100973544 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x15e4>
100973534:     	ldr	x8, [x28, #0x8]
100973538:     	ldr	x8, [x8, #0x30]
10097353c:     	mov	x0, x28
100973540:     	blr	x8
100973544:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100973548:     	ldr	x1, [x8, #0xfe0]
10097354c:     	mov	x0, x20
100973550:     	ldr	x2, [sp, #0xa0]
100973554:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100973558:     	ldr	x28, [sp, #0x80]
10097355c:     	mov	x0, x28
100973560:     	ldr	x1, [sp, #0x98]
100973564:     	mov	x2, x20
100973568:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10097356c:     	ldr	x8, [x20]
100973570:     	subs	x8, x8, #0x1
100973574:     	str	x8, [x20]
100973578:     	b.ne	0x10097358c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x162c>
10097357c:     	ldr	x8, [x20, #0x8]
100973580:     	ldr	x8, [x8, #0x30]
100973584:     	mov	x0, x20
100973588:     	blr	x8
10097358c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100973590:     	add	x8, x8, #0xfe8
100973594:     	ldp	x20, x1, [x8]
100973598:     	mov	x0, x21
10097359c:     	bl	0x10240e0dc <_DICT_COPY>
1009735a0:     	mov	x25, x0
1009735a4:     	mov	x0, x28
1009735a8:     	mov	x1, x20
1009735ac:     	mov	x2, x25
1009735b0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1009735b4:     	ldr	x8, [x25]
1009735b8:     	subs	x8, x8, #0x1
1009735bc:     	str	x8, [x25]
1009735c0:     	b.ne	0x1009735d4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1674>
1009735c4:     	ldr	x8, [x25, #0x8]
1009735c8:     	ldr	x8, [x8, #0x30]
1009735cc:     	mov	x0, x25
1009735d0:     	blr	x8
1009735d4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009735d8:     	add	x8, x8, #0xff8
1009735dc:     	ldp	x20, x1, [x8]
1009735e0:     	mov	x0, x21
1009735e4:     	bl	0x1024129d4 <_MAKE_LIST1>
1009735e8:     	mov	x25, x0
1009735ec:     	mov	x0, x28
1009735f0:     	mov	x1, x20
1009735f4:     	mov	x2, x25
1009735f8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1009735fc:     	ldr	x8, [x25]
100973600:     	subs	x8, x8, #0x1
100973604:     	str	x8, [x25]
100973608:     	b.ne	0x10097361c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x16bc>
10097360c:     	ldr	x8, [x25, #0x8]
100973610:     	ldr	x8, [x8, #0x30]
100973614:     	mov	x0, x25
100973618:     	blr	x8
10097361c:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
100973620:     	add	x8, x8, #0x8
100973624:     	ldp	x20, x1, [x8]
100973628:     	mov	x0, x21
10097362c:     	bl	0x10240e5d4 <_DEEP_COPY_DICT>
100973630:     	mov	x25, x0
100973634:     	mov	x0, x28
100973638:     	mov	x1, x20
10097363c:     	mov	x2, x25
100973640:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100973644:     	ldr	x8, [x25]
100973648:     	subs	x8, x8, #0x1
10097364c:     	str	x8, [x25]
100973650:     	b.ne	0x100973664 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1704>
100973654:     	ldr	x8, [x25, #0x8]
100973658:     	ldr	x8, [x8, #0x30]
10097365c:     	mov	x0, x25
100973660:     	blr	x8
100973664:     	adrp	x19, 0x10260b000 <__MergedGlobals.147+0xe18>
100973668:     	add	x19, x19, #0xec0
10097366c:     	ldp	x9, x8, [x19, #0x158]
100973670:     	stp	x8, x9, [sp, #0x60]
100973674:     	ldr	x8, [x19, #0xb0]
100973678:     	str	x8, [sp, #0x58]
10097367c:     	ldp	x20, x25, [x19, #0x168]
100973680:     	mov	w0, #0x2                ; =2
100973684:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100973688:     	str	x0, [sp, #0x70]
10097368c:     	mov	x1, x20
100973690:     	mov	x2, x25
100973694:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100973698:     	ldr	x8, [x19, #0x178]
10097369c:     	str	x8, [sp, #0x50]
1009736a0:     	ldr	x2, [x19]
1009736a4:     	mov	x0, x21
1009736a8:     	ldr	x1, [sp, #0xa8]
1009736ac:     	mov	x19, x1
1009736b0:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
1009736b4:     	cbz	x0, 0x10097415c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x21fc>
1009736b8:     	mov	x20, x0
1009736bc:     	bl	0x1024a773c <_MAKE_ITERATOR>
1009736c0:     	mov	x25, x0
1009736c4:     	ldr	x8, [x20]
1009736c8:     	subs	x8, x8, #0x1
1009736cc:     	str	x8, [x20]
1009736d0:     	b.ne	0x1009736e4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1784>
1009736d4:     	ldr	x8, [x20, #0x8]
1009736d8:     	ldr	x8, [x8, #0x30]
1009736dc:     	mov	x0, x20
1009736e0:     	blr	x8
1009736e4:     	cbz	x25, 0x10097415c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x21fc>
1009736e8:     	mov	x0, x21
1009736ec:     	mov	x1, #0x0                ; =0
1009736f0:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1009736f4:     	stp	x25, x0, [sp, #0x90]
1009736f8:     	mov	x20, #0x0               ; =0
1009736fc:     	adrp	x24, 0x10260b000 <__MergedGlobals.147+0xe18>
100973700:     	add	x24, x24, #0xec8
100973704:     	b	0x100973714 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x17b4>
100973708:     	ldr	x1, [x21, #0x90]
10097370c:     	mov	x20, x19
100973710:     	cbnz	x1, 0x100974614 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x26b4>
100973714:     	ldr	x8, [x25, #0x8]
100973718:     	ldr	x8, [x8, #0xe0]
10097371c:     	cbz	x8, 0x1009738f0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1990>
100973720:     	mov	x0, x25
100973724:     	blr	x8
100973728:     	cbz	x0, 0x100973900 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x19a0>
10097372c:     	cbz	x20, 0x10097378c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x182c>
100973730:     	ldr	x8, [x20]
100973734:     	subs	x8, x8, #0x1
100973738:     	str	x8, [x20]
10097373c:     	b.ne	0x100973758 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x17f8>
100973740:     	ldr	x8, [x20, #0x8]
100973744:     	ldr	x8, [x8, #0x30]
100973748:     	mov	x19, x0
10097374c:     	mov	x0, x20
100973750:     	blr	x8
100973754:     	mov	x0, x19
100973758:     	ldr	x8, [x0]
10097375c:     	add	x8, x8, #0x1
100973760:     	mov	x19, x0
100973764:     	str	x8, [x0]
100973768:     	ldr	x8, [x20]
10097376c:     	subs	x8, x8, #0x1
100973770:     	str	x8, [x20]
100973774:     	b.ne	0x10097379c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x183c>
100973778:     	ldr	x8, [x20, #0x8]
10097377c:     	ldr	x8, [x8, #0x30]
100973780:     	mov	x0, x20
100973784:     	blr	x8
100973788:     	b	0x10097379c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x183c>
10097378c:     	ldr	x8, [x0]
100973790:     	add	x8, x8, #0x1
100973794:     	mov	x19, x0
100973798:     	str	x8, [x0]
10097379c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009737a0:     	add	x8, x8, #0xed8
1009737a4:     	ldr	x28, [x8, #0x168]
1009737a8:     	ldr	x2, [x8]
1009737ac:     	mov	x0, x21
1009737b0:     	ldr	x1, [sp, #0xa8]
1009737b4:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
1009737b8:     	cbz	x0, 0x100974204 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x22a4>
1009737bc:     	mov	x25, x0
1009737c0:     	mov	w0, #0x3                ; =3
1009737c4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1009737c8:     	mov	x20, x0
1009737cc:     	mov	x1, x28
1009737d0:     	mov	x2, x25
1009737d4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1009737d8:     	ldr	x8, [x25]
1009737dc:     	subs	x8, x8, #0x1
1009737e0:     	str	x8, [x25]
1009737e4:     	b.ne	0x1009737f8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1898>
1009737e8:     	ldr	x8, [x25, #0x8]
1009737ec:     	ldr	x8, [x8, #0x30]
1009737f0:     	mov	x0, x25
1009737f4:     	blr	x8
1009737f8:     	ldr	x1, [x24, #0x180]
1009737fc:     	mov	x22, x20
100973800:     	mov	x0, x20
100973804:     	mov	x2, x19
100973808:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10097380c:     	ldr	x25, [x24, #0x188]
100973810:     	ldr	x2, [x24]
100973814:     	mov	x0, x21
100973818:     	ldr	x1, [sp, #0xa8]
10097381c:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
100973820:     	cbz	x0, 0x100974220 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x22c0>
100973824:     	mov	x20, x0
100973828:     	mov	x0, x21
10097382c:     	mov	x1, x20
100973830:     	mov	x2, x19
100973834:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
100973838:     	mov	x28, x0
10097383c:     	ldr	x8, [x20]
100973840:     	subs	x8, x8, #0x1
100973844:     	str	x8, [x20]
100973848:     	b.ne	0x10097385c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x18fc>
10097384c:     	ldr	x8, [x20, #0x8]
100973850:     	ldr	x8, [x8, #0x30]
100973854:     	mov	x0, x20
100973858:     	blr	x8
10097385c:     	cbz	x28, 0x100974220 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x22c0>
100973860:     	mov	x0, x22
100973864:     	mov	x1, x25
100973868:     	mov	x2, x28
10097386c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100973870:     	ldr	x8, [x28]
100973874:     	subs	x8, x8, #0x1
100973878:     	str	x8, [x28]
10097387c:     	b.ne	0x100973890 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1930>
100973880:     	ldr	x8, [x28, #0x8]
100973884:     	ldr	x8, [x8, #0x30]
100973888:     	mov	x0, x28
10097388c:     	blr	x8
100973890:     	ldr	x0, [sp, #0x98]
100973894:     	mov	x1, x22
100973898:     	bl	0x10241197c <_LIST_APPEND1>
10097389c:     	ldr	x25, [sp, #0x90]
1009738a0:     	tbz	w0, #0x0, 0x100974204 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x22a4>
1009738a4:     	ldr	x20, [x21, #0x10]
1009738a8:     	ldr	x8, [x20, #0x28]
1009738ac:     	add	x8, x8, #0x160
1009738b0:     	ldar	w8, [x8]
1009738b4:     	cbnz	w8, 0x1009738c4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1964>
1009738b8:     	add	x8, x20, #0x78
1009738bc:     	ldar	w8, [x8]
1009738c0:     	cbz	w8, 0x1009738d4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1974>
1009738c4:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1009738c8:     	tbz	w0, #0x1f, 0x1009738d4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1974>
1009738cc:     	ldur	x8, [x21, #0x60]
1009738d0:     	cbnz	x8, 0x100974624 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x26c4>
1009738d4:     	add	x8, x20, #0x68
1009738d8:     	ldar	w8, [x8]
1009738dc:     	cbz	w8, 0x100973708 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x17a8>
1009738e0:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1009738e4:     	mov	x0, x21
1009738e8:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1009738ec:     	b	0x100973708 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x17a8>
1009738f0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1009738f4:     	add	x0, x0, #0x9c7
1009738f8:     	mov	x1, x25
1009738fc:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100973900:     	mov	x0, x21
100973904:     	bl	0x10096d784 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100973908:     	tbz	w0, #0x0, 0x1009743e0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2480>
10097390c:     	ldp	x9, x10, [sp, #0x90]
100973910:     	ldr	x8, [x10]
100973914:     	add	x8, x8, #0x1
100973918:     	str	x8, [x10]
10097391c:     	ldr	x8, [x9]
100973920:     	subs	x8, x8, #0x1
100973924:     	str	x8, [x9]
100973928:     	b.eq	0x100973948 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x19e8>
10097392c:     	ldr	x9, [sp, #0x98]
100973930:     	ldr	x8, [x9]
100973934:     	subs	x8, x8, #0x1
100973938:     	str	x8, [x9]
10097393c:     	b.eq	0x10097396c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1a0c>
100973940:     	cbnz	x20, 0x100973980 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1a20>
100973944:     	b	0x1009739c0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1a60>
100973948:     	ldr	x0, [sp, #0x90]
10097394c:     	ldr	x8, [x0, #0x8]
100973950:     	ldr	x8, [x8, #0x30]
100973954:     	blr	x8
100973958:     	ldr	x9, [sp, #0x98]
10097395c:     	ldr	x8, [x9]
100973960:     	subs	x8, x8, #0x1
100973964:     	str	x8, [x9]
100973968:     	b.ne	0x100973940 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x19e0>
10097396c:     	ldr	x0, [sp, #0x98]
100973970:     	ldr	x8, [x0, #0x8]
100973974:     	ldr	x8, [x8, #0x30]
100973978:     	blr	x8
10097397c:     	cbz	x20, 0x1009739c0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1a60>
100973980:     	ldr	x8, [x20]
100973984:     	subs	x8, x8, #0x1
100973988:     	str	x8, [x20]
10097398c:     	b.ne	0x1009739a4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1a44>
100973990:     	ldr	x8, [x20, #0x8]
100973994:     	ldr	x8, [x8, #0x30]
100973998:     	mov	x0, x20
10097399c:     	blr	x8
1009739a0:     	ldr	x8, [x20]
1009739a4:     	subs	x8, x8, #0x1
1009739a8:     	str	x8, [x20]
1009739ac:     	b.ne	0x1009739c0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1a60>
1009739b0:     	ldr	x8, [x20, #0x8]
1009739b4:     	ldr	x8, [x8, #0x30]
1009739b8:     	mov	x0, x20
1009739bc:     	blr	x8
1009739c0:     	ldr	x0, [sp, #0x70]
1009739c4:     	ldr	x1, [sp, #0x50]
1009739c8:     	ldr	x19, [sp, #0x98]
1009739cc:     	mov	x2, x19
1009739d0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1009739d4:     	ldr	x8, [x19]
1009739d8:     	subs	x8, x8, #0x1
1009739dc:     	str	x8, [x19]
1009739e0:     	b.ne	0x1009739f4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1a94>
1009739e4:     	ldr	x0, [sp, #0x98]
1009739e8:     	ldr	x8, [x0, #0x8]
1009739ec:     	ldr	x8, [x8, #0x30]
1009739f0:     	blr	x8
1009739f4:     	mov	w0, #0x1                ; =1
1009739f8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1009739fc:     	mov	x20, x0
100973a00:     	ldr	x1, [sp, #0x58]
100973a04:     	ldr	x19, [sp, #0x70]
100973a08:     	mov	x2, x19
100973a0c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100973a10:     	ldr	x8, [x19]
100973a14:     	subs	x8, x8, #0x1
100973a18:     	str	x8, [x19]
100973a1c:     	b.ne	0x100973a30 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1ad0>
100973a20:     	ldr	x0, [sp, #0x70]
100973a24:     	ldr	x8, [x0, #0x8]
100973a28:     	ldr	x8, [x8, #0x30]
100973a2c:     	blr	x8
100973a30:     	mov	w0, #0x1                ; =1
100973a34:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100973a38:     	mov	x25, x0
100973a3c:     	ldr	x1, [sp, #0x60]
100973a40:     	mov	x2, x20
100973a44:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100973a48:     	ldr	x8, [x20]
100973a4c:     	subs	x8, x8, #0x1
100973a50:     	str	x8, [x20]
100973a54:     	b.ne	0x100973a68 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1b08>
100973a58:     	ldr	x8, [x20, #0x8]
100973a5c:     	ldr	x8, [x8, #0x30]
100973a60:     	mov	x0, x20
100973a64:     	blr	x8
100973a68:     	ldr	x0, [sp, #0x80]
100973a6c:     	ldr	x1, [sp, #0x68]
100973a70:     	mov	x2, x25
100973a74:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100973a78:     	ldr	x8, [x25]
100973a7c:     	subs	x8, x8, #0x1
100973a80:     	str	x8, [x25]
100973a84:     	b.ne	0x100973a98 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1b38>
100973a88:     	ldr	x8, [x25, #0x8]
100973a8c:     	ldr	x8, [x8, #0x30]
100973a90:     	mov	x0, x25
100973a94:     	blr	x8
100973a98:     	cbz	x27, 0x100973abc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1b5c>
100973a9c:     	ldr	x8, [x27]
100973aa0:     	subs	x8, x8, #0x1
100973aa4:     	str	x8, [x27]
100973aa8:     	b.ne	0x100973abc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1b5c>
100973aac:     	ldr	x8, [x27, #0x8]
100973ab0:     	ldr	x8, [x8, #0x30]
100973ab4:     	mov	x0, x27
100973ab8:     	blr	x8
100973abc:     	ldr	x8, [sp, #0x78]
100973ac0:     	cbz	x8, 0x100974400 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x24a0>
100973ac4:     	ldp	x0, x1, [sp, #0x78]
100973ac8:     	bl	0x102411a30 <_LIST_APPEND0>
100973acc:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100973ad0:     	ldr	x2, [x8, #0xe90]
100973ad4:     	mov	x0, x21
100973ad8:     	ldr	x1, [sp, #0xa8]
100973adc:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
100973ae0:     	cbz	x0, 0x1009744e8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2588>
100973ae4:     	mov	x20, x0
100973ae8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100973aec:     	ldr	x8, [x8, #0x3a0]
100973af0:     	cmp	x0, x8
100973af4:     	b.eq	0x100973b7c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1c1c>
100973af8:     	mov	w25, #0x1               ; =1
100973afc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100973b00:     	ldr	x8, [x8, #0x380]
100973b04:     	cmp	x20, x8
100973b08:     	b.eq	0x100973b80 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1c20>
100973b0c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100973b10:     	ldr	x8, [x8, #0x388]
100973b14:     	cmp	x20, x8
100973b18:     	b.eq	0x100973b80 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1c20>
100973b1c:     	ldr	x8, [x20, #0x8]
100973b20:     	ldr	x9, [x8, #0x60]
100973b24:     	cbz	x9, 0x100973b40 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1be0>
100973b28:     	ldr	x9, [x9, #0x48]
100973b2c:     	cbz	x9, 0x100973b40 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1be0>
100973b30:     	mov	x0, x20
100973b34:     	blr	x9
100973b38:     	sxtw	x0, w0
100973b3c:     	b	0x100973b74 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1c14>
100973b40:     	ldr	x9, [x8, #0x70]
100973b44:     	cbz	x9, 0x100973b5c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1bfc>
100973b48:     	ldr	x9, [x9]
100973b4c:     	cbz	x9, 0x100973b5c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1bfc>
100973b50:     	mov	x0, x20
100973b54:     	blr	x9
100973b58:     	b	0x100973b74 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1c14>
100973b5c:     	ldr	x8, [x8, #0x68]
100973b60:     	cbz	x8, 0x100973b7c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1c1c>
100973b64:     	ldr	x8, [x8]
100973b68:     	cbz	x8, 0x100973b7c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1c1c>
100973b6c:     	mov	x0, x20
100973b70:     	blr	x8
100973b74:     	cmp	x0, #0x0
100973b78:     	b.le	0x1009740fc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x219c>
100973b7c:     	mov	w25, #0x0               ; =0
100973b80:     	ldr	x8, [x20]
100973b84:     	subs	x8, x8, #0x1
100973b88:     	str	x8, [x20]
100973b8c:     	b.ne	0x100973ba0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1c40>
100973b90:     	ldr	x8, [x20, #0x8]
100973b94:     	ldr	x8, [x8, #0x30]
100973b98:     	mov	x0, x20
100973b9c:     	blr	x8
100973ba0:     	tbnz	w25, #0x0, 0x100974098 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2138>
100973ba4:     	bl	0x100974a58 <_module_var_accessor_backend$services$custom_provider_image_catalog$json>
100973ba8:     	cbz	x0, 0x100974a18 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2ab8>
100973bac:     	mov	x1, x0
100973bb0:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
100973bb4:     	ldr	x2, [x8, #0x68]
100973bb8:     	mov	x0, x21
100973bbc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100973bc0:     	cbz	x0, 0x100974508 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x25a8>
100973bc4:     	mov	x25, x0
100973bc8:     	bl	0x100974a58 <_module_var_accessor_backend$services$custom_provider_image_catalog$json>
100973bcc:     	cbz	x0, 0x100974a30 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2ad0>
100973bd0:     	mov	x1, x0
100973bd4:     	mov	w8, #0x73               ; =115
100973bd8:     	str	w8, [x23, #0x28]
100973bdc:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
100973be0:     	ldr	x2, [x8, #0x70]
100973be4:     	mov	x0, x21
100973be8:     	ldr	x3, [sp, #0x80]
100973bec:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100973bf0:     	cbz	x0, 0x1009745d0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2670>
100973bf4:     	mov	x27, x0
100973bf8:     	mov	w8, #0x73               ; =115
100973bfc:     	str	w8, [x23, #0x28]
100973c00:     	mov	x0, x21
100973c04:     	mov	x1, x25
100973c08:     	mov	x2, x27
100973c0c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100973c10:     	mov	x20, x0
100973c14:     	ldr	x8, [x25]
100973c18:     	subs	x8, x8, #0x1
100973c1c:     	str	x8, [x25]
100973c20:     	b.eq	0x100973c3c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1cdc>
100973c24:     	ldr	x8, [x27]
100973c28:     	subs	x8, x8, #0x1
100973c2c:     	str	x8, [x27]
100973c30:     	b.eq	0x100973c5c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1cfc>
100973c34:     	cbnz	x20, 0x100973c70 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1d10>
100973c38:     	b	0x100974508 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x25a8>
100973c3c:     	ldr	x8, [x25, #0x8]
100973c40:     	ldr	x8, [x8, #0x30]
100973c44:     	mov	x0, x25
100973c48:     	blr	x8
100973c4c:     	ldr	x8, [x27]
100973c50:     	subs	x8, x8, #0x1
100973c54:     	str	x8, [x27]
100973c58:     	b.ne	0x100973c34 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1cd4>
100973c5c:     	ldr	x8, [x27, #0x8]
100973c60:     	ldr	x8, [x8, #0x30]
100973c64:     	mov	x0, x27
100973c68:     	blr	x8
100973c6c:     	cbz	x20, 0x100974508 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x25a8>
100973c70:     	cbz	x26, 0x100973c94 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1d34>
100973c74:     	ldr	x8, [x26]
100973c78:     	subs	x8, x8, #0x1
100973c7c:     	str	x8, [x26]
100973c80:     	b.ne	0x100973c94 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1d34>
100973c84:     	mov	x0, x26
100973c88:     	ldr	x8, [x26, #0x8]
100973c8c:     	ldr	x8, [x8, #0x30]
100973c90:     	blr	x8
100973c94:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
100973c98:     	ldr	x2, [x8, #0x78]
100973c9c:     	mov	x0, x21
100973ca0:     	mov	x1, x20
100973ca4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100973ca8:     	cbz	x0, 0x100974524 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x25c4>
100973cac:     	mov	x25, x0
100973cb0:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
100973cb4:     	ldr	x1, [x8, #0x80]
100973cb8:     	ldr	x0, [sp, #0xb0]
100973cbc:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
100973cc0:     	cbz	x0, 0x100974808 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x28a8>
100973cc4:     	mov	x26, x0
100973cc8:     	adrp	x9, 0x10260c000 <__MergedGlobals.94+0x358>
100973ccc:     	add	x9, x9, #0x88
100973cd0:     	ldr	x8, [x9]
100973cd4:     	mov	w10, #0x74              ; =116
100973cd8:     	str	w10, [x23, #0x28]
100973cdc:     	stp	x0, x8, [x29, #-0x80]
100973ce0:     	ldr	x3, [x9, #0x8]
100973ce4:     	sub	x2, x29, #0x80
100973ce8:     	mov	x0, x21
100973cec:     	mov	x1, x25
100973cf0:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100973cf4:     	mov	x27, x0
100973cf8:     	ldr	x8, [x25]
100973cfc:     	subs	x8, x8, #0x1
100973d00:     	str	x8, [x25]
100973d04:     	b.eq	0x100973d20 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1dc0>
100973d08:     	ldr	x8, [x26]
100973d0c:     	subs	x8, x8, #0x1
100973d10:     	str	x8, [x26]
100973d14:     	b.eq	0x100973d40 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1de0>
100973d18:     	cbnz	x27, 0x100973d54 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1df4>
100973d1c:     	b	0x100974524 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x25c4>
100973d20:     	ldr	x8, [x25, #0x8]
100973d24:     	ldr	x8, [x8, #0x30]
100973d28:     	mov	x0, x25
100973d2c:     	blr	x8
100973d30:     	ldr	x8, [x26]
100973d34:     	subs	x8, x8, #0x1
100973d38:     	str	x8, [x26]
100973d3c:     	b.ne	0x100973d18 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1db8>
100973d40:     	ldr	x8, [x26, #0x8]
100973d44:     	ldr	x8, [x8, #0x30]
100973d48:     	mov	x0, x26
100973d4c:     	blr	x8
100973d50:     	cbz	x27, 0x100974524 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x25c4>
100973d54:     	ldr	x8, [x27]
100973d58:     	subs	x8, x8, #0x1
100973d5c:     	str	x8, [x27]
100973d60:     	b.ne	0x100973d74 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1e14>
100973d64:     	ldr	x8, [x27, #0x8]
100973d68:     	ldr	x8, [x8, #0x30]
100973d6c:     	mov	x0, x27
100973d70:     	blr	x8
100973d74:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100973d78:     	ldr	x2, [x8, #0xfc8]
100973d7c:     	mov	x0, x21
100973d80:     	mov	x1, x20
100973d84:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
100973d88:     	cbz	x0, 0x1009743b8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2458>
100973d8c:     	mov	x25, x0
100973d90:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100973d94:     	ldr	x2, [x8, #0xfd8]
100973d98:     	mov	x0, x21
100973d9c:     	mov	x1, x25
100973da0:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
100973da4:     	mov	x26, x0
100973da8:     	ldr	x8, [x25]
100973dac:     	subs	x8, x8, #0x1
100973db0:     	str	x8, [x25]
100973db4:     	b.ne	0x100973dc8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1e68>
100973db8:     	ldr	x8, [x25, #0x8]
100973dbc:     	ldr	x8, [x8, #0x30]
100973dc0:     	mov	x0, x25
100973dc4:     	blr	x8
100973dc8:     	cbz	x26, 0x1009743b8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2458>
100973dcc:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100973dd0:     	ldr	x2, [x8, #0xdf0]
100973dd4:     	mov	x0, x21
100973dd8:     	mov	x1, x26
100973ddc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100973de0:     	mov	x25, x0
100973de4:     	ldr	x8, [x26]
100973de8:     	subs	x8, x8, #0x1
100973dec:     	str	x8, [x26]
100973df0:     	b.ne	0x100973e04 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1ea4>
100973df4:     	ldr	x8, [x26, #0x8]
100973df8:     	ldr	x8, [x8, #0x30]
100973dfc:     	mov	x0, x26
100973e00:     	blr	x8
100973e04:     	cbz	x25, 0x1009743b8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2458>
100973e08:     	mov	w8, #0x75               ; =117
100973e0c:     	str	w8, [x23, #0x28]
100973e10:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
100973e14:     	ldr	x2, [x8, #0x98]
100973e18:     	mov	x0, x21
100973e1c:     	mov	x1, x25
100973e20:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100973e24:     	mov	x26, x0
100973e28:     	ldr	x8, [x25]
100973e2c:     	subs	x8, x8, #0x1
100973e30:     	str	x8, [x25]
100973e34:     	b.ne	0x100973e48 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1ee8>
100973e38:     	ldr	x8, [x25, #0x8]
100973e3c:     	ldr	x8, [x8, #0x30]
100973e40:     	mov	x0, x25
100973e44:     	blr	x8
100973e48:     	cbz	x26, 0x1009743b8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2458>
100973e4c:     	ldr	x8, [x26]
100973e50:     	subs	x8, x8, #0x1
100973e54:     	str	x8, [x26]
100973e58:     	b.ne	0x100973e6c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1f0c>
100973e5c:     	ldr	x8, [x26, #0x8]
100973e60:     	ldr	x8, [x8, #0x30]
100973e64:     	mov	x0, x26
100973e68:     	blr	x8
100973e6c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100973e70:     	add	x8, x8, #0xf78
100973e74:     	ldr	x26, [x8, #0x298]
100973e78:     	adrp	x19, 0x10260c000 <__MergedGlobals.94+0x358>
100973e7c:     	add	x19, x19, #0xa0
100973e80:     	ldr	x27, [x19]
100973e84:     	mov	w0, #0x4                ; =4
100973e88:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100973e8c:     	mov	x25, x0
100973e90:     	mov	x1, x26
100973e94:     	mov	x2, x27
100973e98:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100973e9c:     	ldp	x27, x1, [x19, #0x8]
100973ea0:     	mov	x0, x21
100973ea4:     	bl	0x10240e0dc <_DICT_COPY>
100973ea8:     	mov	x26, x0
100973eac:     	mov	x0, x25
100973eb0:     	mov	x1, x27
100973eb4:     	mov	x2, x26
100973eb8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100973ebc:     	ldr	x8, [x26]
100973ec0:     	subs	x8, x8, #0x1
100973ec4:     	str	x8, [x26]
100973ec8:     	b.ne	0x100973edc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1f7c>
100973ecc:     	ldr	x8, [x26, #0x8]
100973ed0:     	ldr	x8, [x8, #0x30]
100973ed4:     	mov	x0, x26
100973ed8:     	blr	x8
100973edc:     	adrp	x19, 0x10260b000 <__MergedGlobals.147+0xe18>
100973ee0:     	add	x19, x19, #0xe90
100973ee4:     	ldr	x1, [x19, #0x228]
100973ee8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100973eec:     	add	x8, x8, #0xf78
100973ef0:     	ldr	x2, [x8, #0x18]
100973ef4:     	mov	x0, x25
100973ef8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100973efc:     	ldr	x27, [x19, #0x230]
100973f00:     	ldr	x2, [x19]
100973f04:     	mov	x0, x21
100973f08:     	ldr	x1, [sp, #0xa8]
100973f0c:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
100973f10:     	cbz	x0, 0x10097484c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x28ec>
100973f14:     	mov	x26, x0
100973f18:     	mov	x0, x25
100973f1c:     	mov	x1, x27
100973f20:     	mov	x2, x26
100973f24:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100973f28:     	ldr	x8, [x26]
100973f2c:     	subs	x8, x8, #0x1
100973f30:     	str	x8, [x26]
100973f34:     	b.ne	0x100973f48 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1fe8>
100973f38:     	ldr	x8, [x26, #0x8]
100973f3c:     	ldr	x8, [x8, #0x30]
100973f40:     	mov	x0, x26
100973f44:     	blr	x8
100973f48:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100973f4c:     	ldr	x2, [x8, #0xfc8]
100973f50:     	mov	x0, x21
100973f54:     	mov	x1, x20
100973f58:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
100973f5c:     	cbz	x0, 0x100974570 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2610>
100973f60:     	mov	x27, x0
100973f64:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100973f68:     	ldr	x2, [x8, #0xfe0]
100973f6c:     	mov	x0, x21
100973f70:     	mov	x1, x27
100973f74:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
100973f78:     	mov	x26, x0
100973f7c:     	ldr	x8, [x27]
100973f80:     	subs	x8, x8, #0x1
100973f84:     	str	x8, [x27]
100973f88:     	b.ne	0x100973f9c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x203c>
100973f8c:     	ldr	x8, [x27, #0x8]
100973f90:     	ldr	x8, [x8, #0x30]
100973f94:     	mov	x0, x27
100973f98:     	blr	x8
100973f9c:     	cbz	x26, 0x100974570 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2610>
100973fa0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100973fa4:     	ldr	x2, [x8, #0xf90]
100973fa8:     	mov	x0, x21
100973fac:     	mov	x1, x26
100973fb0:     	mov	x3, x25
100973fb4:     	bl	0x100974b7c <_SET_SUBSCRIPT>
100973fb8:     	mov	x27, x0
100973fbc:     	ldr	x8, [x26]
100973fc0:     	subs	x8, x8, #0x1
100973fc4:     	str	x8, [x26]
100973fc8:     	b.eq	0x100973fe4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2084>
100973fcc:     	ldr	x8, [x25]
100973fd0:     	subs	x8, x8, #0x1
100973fd4:     	str	x8, [x25]
100973fd8:     	b.eq	0x100974004 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x20a4>
100973fdc:     	tbnz	w27, #0x0, 0x100974018 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x20b8>
100973fe0:     	b	0x100974890 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2930>
100973fe4:     	ldr	x8, [x26, #0x8]
100973fe8:     	ldr	x8, [x8, #0x30]
100973fec:     	mov	x0, x26
100973ff0:     	blr	x8
100973ff4:     	ldr	x8, [x25]
100973ff8:     	subs	x8, x8, #0x1
100973ffc:     	str	x8, [x25]
100974000:     	b.ne	0x100973fdc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x207c>
100974004:     	ldr	x8, [x25, #0x8]
100974008:     	ldr	x8, [x8, #0x30]
10097400c:     	mov	x0, x25
100974010:     	blr	x8
100974014:     	tbz	w27, #0x0, 0x100974890 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2930>
100974018:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10097401c:     	ldr	x2, [x8, #0xdf0]
100974020:     	mov	x0, x21
100974024:     	ldr	x1, [sp, #0x78]
100974028:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10097402c:     	cbz	x0, 0x1009745ac <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x264c>
100974030:     	mov	x26, x0
100974034:     	mov	w8, #0x7a               ; =122
100974038:     	str	w8, [x23, #0x28]
10097403c:     	mov	x0, x21
100974040:     	mov	x1, x26
100974044:     	mov	x2, x20
100974048:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10097404c:     	mov	x25, x0
100974050:     	ldr	x8, [x26]
100974054:     	subs	x8, x8, #0x1
100974058:     	str	x8, [x26]
10097405c:     	b.ne	0x100974070 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2110>
100974060:     	ldr	x8, [x26, #0x8]
100974064:     	ldr	x8, [x8, #0x30]
100974068:     	mov	x0, x26
10097406c:     	blr	x8
100974070:     	cbz	x25, 0x1009745ac <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x264c>
100974074:     	ldr	x8, [x25]
100974078:     	subs	x8, x8, #0x1
10097407c:     	str	x8, [x25]
100974080:     	b.ne	0x100974094 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2134>
100974084:     	ldr	x8, [x25, #0x8]
100974088:     	ldr	x8, [x8, #0x30]
10097408c:     	mov	x0, x25
100974090:     	blr	x8
100974094:     	mov	x26, x20
100974098:     	ldr	x20, [x21, #0x10]
10097409c:     	ldr	x8, [x20, #0x28]
1009740a0:     	add	x8, x8, #0x160
1009740a4:     	ldar	w8, [x8]
1009740a8:     	cbnz	w8, 0x1009740b8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2158>
1009740ac:     	add	x8, x20, #0x78
1009740b0:     	ldar	w8, [x8]
1009740b4:     	cbz	w8, 0x1009740c8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2168>
1009740b8:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1009740bc:     	tbz	w0, #0x1f, 0x1009740c8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2168>
1009740c0:     	ldur	x8, [x21, #0x60]
1009740c4:     	cbnz	x8, 0x1009749fc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2a9c>
1009740c8:     	add	x8, x20, #0x68
1009740cc:     	ldar	w8, [x8]
1009740d0:     	cbz	w8, 0x1009740e0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2180>
1009740d4:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1009740d8:     	mov	x0, x21
1009740dc:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1009740e0:     	ldr	x1, [x21, #0x90]
1009740e4:     	ldp	x24, x27, [sp, #0x78]
1009740e8:     	ldp	x28, x20, [sp, #0xa0]
1009740ec:     	mov	x22, x26
1009740f0:     	ldr	x0, [sp, #0x88]
1009740f4:     	cbz	x1, 0x100972d54 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xdf4>
1009740f8:     	b	0x1009749ec <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2a8c>
1009740fc:     	cbz	x0, 0x100973b80 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x1c20>
100974100:     	ldr	q0, [x21, #0x60]
100974104:     	stur	q0, [x29, #-0xa0]
100974108:     	ldr	x8, [x21, #0x70]
10097410c:     	stur	x8, [x29, #-0x90]
100974110:     	stp	xzr, xzr, [x21, #0x68]
100974114:     	stur	xzr, [x21, #0x60]
100974118:     	ldr	x8, [x20]
10097411c:     	subs	x8, x8, #0x1
100974120:     	str	x8, [x20]
100974124:     	b.ne	0x100974500 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x25a0>
100974128:     	ldr	x8, [x20, #0x8]
10097412c:     	ldr	x8, [x8, #0x30]
100974130:     	mov	x0, x20
100974134:     	blr	x8
100974138:     	b	0x100974500 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x25a0>
10097413c:     	ldr	q0, [x21, #0x60]
100974140:     	stur	q0, [x29, #-0xa0]
100974144:     	ldr	x8, [x21, #0x70]
100974148:     	stur	x8, [x29, #-0x90]
10097414c:     	stp	xzr, xzr, [x21, #0x68]
100974150:     	stur	xzr, [x21, #0x60]
100974154:     	mov	w25, #0x5f              ; =95
100974158:     	b	0x10097217c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x21c>
10097415c:     	ldr	q0, [x21, #0x60]
100974160:     	stur	q0, [x29, #-0xa0]
100974164:     	ldr	x8, [x21, #0x70]
100974168:     	stur	x8, [x29, #-0x90]
10097416c:     	stp	xzr, xzr, [x21, #0x68]
100974170:     	stur	xzr, [x21, #0x60]
100974174:     	stur	x8, [x29, #-0xb0]
100974178:     	ldur	q0, [x29, #-0xa0]
10097417c:     	stur	q0, [x29, #-0xc0]
100974180:     	mov	x20, x19
100974184:     	b	0x100974734 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x27d4>
100974188:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10097418c:     	ldr	x1, [x8, #0xf10]
100974190:     	bl	0x100969890 <_GET_STRING_DICT_VALUE>
100974194:     	mov	x1, x0
100974198:     	b	0x1009741c4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2264>
10097419c:     	adrp	x25, 0x10260b000 <__MergedGlobals.147+0xe18>
1009741a0:     	add	x25, x25, #0xd88
1009741a4:     	ldr	x1, [x25, #0x188]
1009741a8:     	ldr	x2, [x1, #0x18]
1009741ac:     	mov	x0, x20
1009741b0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1009741b4:     	str	x0, [x25]
1009741b8:     	tbnz	x0, #0x3f, 0x1009741c8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2268>
1009741bc:     	add	x8, x24, x0, lsl #4
1009741c0:     	ldr	x1, [x8, #0x8]
1009741c4:     	cbnz	x1, 0x100972860 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x900>
1009741c8:     	sub	x1, x29, #0xa0
1009741cc:     	sub	x2, x29, #0x80
1009741d0:     	mov	x0, x21
1009741d4:     	bl	0x1024a7d30 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles.cold.1>
1009741d8:     	tbz	w0, #0x0, 0x1009741fc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x229c>
1009741dc:     	mov	x22, #0x0               ; =0
1009741e0:     	mov	x27, #0x0               ; =0
1009741e4:     	mov	x28, #0x0               ; =0
1009741e8:     	mov	x20, #0x0               ; =0
1009741ec:     	mov	x24, #0x0               ; =0
1009741f0:     	mov	x9, #0x0                ; =0
1009741f4:     	mov	w25, #0x5d              ; =93
1009741f8:     	b	0x10097217c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x21c>
1009741fc:     	ldur	x1, [x29, #-0x80]
100974200:     	b	0x100972860 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x900>
100974204:     	ldr	q0, [x21, #0x60]
100974208:     	stur	q0, [x29, #-0xa0]
10097420c:     	ldr	x8, [x21, #0x70]
100974210:     	stur	x8, [x29, #-0x90]
100974214:     	stp	xzr, xzr, [x21, #0x68]
100974218:     	stur	xzr, [x21, #0x60]
10097421c:     	b	0x100974638 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x26d8>
100974220:     	ldr	q0, [x21, #0x60]
100974224:     	stur	q0, [x29, #-0xa0]
100974228:     	ldr	x8, [x21, #0x70]
10097422c:     	stur	x8, [x29, #-0x90]
100974230:     	stp	xzr, xzr, [x21, #0x68]
100974234:     	stur	xzr, [x21, #0x60]
100974238:     	ldr	x8, [x22]
10097423c:     	subs	x8, x8, #0x1
100974240:     	str	x8, [x22]
100974244:     	b.ne	0x100974638 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x26d8>
100974248:     	ldr	x8, [x22, #0x8]
10097424c:     	ldr	x8, [x8, #0x30]
100974250:     	mov	x0, x22
100974254:     	blr	x8
100974258:     	b	0x100974638 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x26d8>
10097425c:     	ldp	x9, x8, [x21, #0x60]
100974260:     	stp	x9, x8, [x29, #-0xa0]
100974264:     	ldr	x9, [x21, #0x70]
100974268:     	stur	x9, [x29, #-0x90]
10097426c:     	stp	xzr, xzr, [x21, #0x68]
100974270:     	stur	xzr, [x21, #0x60]
100974274:     	ldr	x9, [sp, #0x98]
100974278:     	ldr	x8, [x9]
10097427c:     	mov	w25, #0x63              ; =99
100974280:     	b	0x1009742a8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2348>
100974284:     	ldp	x9, x8, [x21, #0x60]
100974288:     	stp	x9, x8, [x29, #-0xa0]
10097428c:     	ldr	x9, [x21, #0x70]
100974290:     	stur	x9, [x29, #-0x90]
100974294:     	stp	xzr, xzr, [x21, #0x68]
100974298:     	stur	xzr, [x21, #0x60]
10097429c:     	ldr	x9, [sp, #0x98]
1009742a0:     	ldr	x8, [x9]
1009742a4:     	mov	w25, #0x62              ; =98
1009742a8:     	subs	x8, x8, #0x1
1009742ac:     	str	x8, [x9]
1009742b0:     	b.ne	0x1009742c4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2364>
1009742b4:     	ldr	x0, [sp, #0x98]
1009742b8:     	ldr	x8, [x0, #0x8]
1009742bc:     	ldr	x8, [x8, #0x30]
1009742c0:     	blr	x8
1009742c4:     	ldr	x9, [sp, #0xa0]
1009742c8:     	ldr	x8, [x9]
1009742cc:     	subs	x8, x8, #0x1
1009742d0:     	str	x8, [x9]
1009742d4:     	b.ne	0x10097436c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x240c>
1009742d8:     	ldr	x0, [sp, #0xa0]
1009742dc:     	ldr	x8, [x0, #0x8]
1009742e0:     	ldr	x8, [x8, #0x30]
1009742e4:     	blr	x8
1009742e8:     	b	0x10097436c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x240c>
1009742ec:     	ldp	x9, x8, [x21, #0x60]
1009742f0:     	stp	x9, x8, [x29, #-0xa0]
1009742f4:     	ldr	x9, [x21, #0x70]
1009742f8:     	stur	x9, [x29, #-0x90]
1009742fc:     	stp	xzr, xzr, [x21, #0x68]
100974300:     	stur	xzr, [x21, #0x60]
100974304:     	ldr	x8, [x24]
100974308:     	subs	x8, x8, #0x1
10097430c:     	str	x8, [x24]
100974310:     	b.ne	0x100974324 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x23c4>
100974314:     	ldr	x8, [x24, #0x8]
100974318:     	ldr	x8, [x8, #0x30]
10097431c:     	mov	x0, x24
100974320:     	blr	x8
100974324:     	mov	w25, #0x66              ; =102
100974328:     	b	0x100974368 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2408>
10097432c:     	ldr	q0, [x21, #0x60]
100974330:     	stur	q0, [x29, #-0xa0]
100974334:     	ldr	x8, [x21, #0x70]
100974338:     	stur	x8, [x29, #-0x90]
10097433c:     	stp	xzr, xzr, [x21, #0x68]
100974340:     	stur	xzr, [x21, #0x60]
100974344:     	mov	w25, #0x65              ; =101
100974348:     	b	0x100974368 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2408>
10097434c:     	ldr	q0, [x21, #0x60]
100974350:     	stur	q0, [x29, #-0xa0]
100974354:     	ldr	x8, [x21, #0x70]
100974358:     	stur	x8, [x29, #-0x90]
10097435c:     	stp	xzr, xzr, [x21, #0x68]
100974360:     	stur	xzr, [x21, #0x60]
100974364:     	mov	w25, #0x68              ; =104
100974368:     	ldr	x28, [sp, #0xa0]
10097436c:     	ldur	q0, [x29, #-0xa0]
100974370:     	stur	q0, [x29, #-0xe0]
100974374:     	ldur	x8, [x29, #-0x90]
100974378:     	stur	x8, [x29, #-0xd0]
10097437c:     	stp	xzr, xzr, [x29, #-0x98]
100974380:     	stur	xzr, [x29, #-0xa0]
100974384:     	mov	x22, x26
100974388:     	ldr	x24, [sp, #0x78]
10097438c:     	ldr	x20, [sp, #0xa8]
100974390:     	b	0x1009747a8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2848>
100974394:     	ldr	q0, [x21, #0x60]
100974398:     	stur	q0, [x29, #-0xa0]
10097439c:     	ldr	x8, [x21, #0x70]
1009743a0:     	stur	x8, [x29, #-0x90]
1009743a4:     	stp	xzr, xzr, [x21, #0x68]
1009743a8:     	stur	xzr, [x21, #0x60]
1009743ac:     	mov	w25, #0x69              ; =105
1009743b0:     	ldr	x20, [sp, #0xa8]
1009743b4:     	b	0x100974768 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2808>
1009743b8:     	ldr	q0, [x21, #0x60]
1009743bc:     	stur	q0, [x29, #-0xa0]
1009743c0:     	ldr	x8, [x21, #0x70]
1009743c4:     	stur	x8, [x29, #-0x90]
1009743c8:     	stp	xzr, xzr, [x21, #0x68]
1009743cc:     	stur	xzr, [x21, #0x60]
1009743d0:     	mov	w25, #0x75              ; =117
1009743d4:     	mov	x22, x20
1009743d8:     	b	0x1009748b0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2950>
1009743dc:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1009743e0:     	ldr	q0, [x21, #0x60]
1009743e4:     	stur	q0, [x29, #-0xa0]
1009743e8:     	ldr	x8, [x21, #0x70]
1009743ec:     	stur	x8, [x29, #-0x90]
1009743f0:     	stp	xzr, xzr, [x21, #0x68]
1009743f4:     	stur	xzr, [x21, #0x60]
1009743f8:     	mov	x19, x20
1009743fc:     	b	0x100974638 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x26d8>
100974400:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
100974404:     	ldr	x2, [x8, #0x58]
100974408:     	sub	x1, x29, #0xa0
10097440c:     	mov	x0, x21
100974410:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100974414:     	ldur	x8, [x29, #-0xa0]
100974418:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10097441c:     	ldr	x9, [x9, #0x388]
100974420:     	cmp	x8, x9
100974424:     	b.eq	0x100974444 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x24e4>
100974428:     	cbz	x8, 0x100974444 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x24e4>
10097442c:     	sub	x8, x29, #0xa0
100974430:     	sub	x1, x29, #0xa0
100974434:     	orr	x2, x8, #0x8
100974438:     	add	x3, x8, #0x10
10097443c:     	mov	x0, x21
100974440:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100974444:     	mov	x22, #0x0               ; =0
100974448:     	ldur	x20, [x29, #-0x98]
10097444c:     	ldr	x27, [x21, #0x140]
100974450:     	mov	w25, #0x71              ; =113
100974454:     	cmp	x27, x20
100974458:     	b.eq	0x1009748b0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2950>
10097445c:     	cbz	x27, 0x1009748b0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2950>
100974460:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100974464:     	ldr	x8, [x8, #0x388]
100974468:     	cmp	x27, x8
10097446c:     	b.eq	0x1009748b0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2950>
100974470:     	mov	x0, x27
100974474:     	mov	x8, x0
100974478:     	ldr	x0, [x0, #0x30]
10097447c:     	cbz	x0, 0x1009744a8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2548>
100974480:     	cmp	x0, x20
100974484:     	b.ne	0x100974474 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2514>
100974488:     	str	xzr, [x8, #0x30]
10097448c:     	ldr	x8, [x0]
100974490:     	subs	x8, x8, #0x1
100974494:     	str	x8, [x0]
100974498:     	b.ne	0x1009744a8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2548>
10097449c:     	ldr	x8, [x0, #0x8]
1009744a0:     	ldr	x8, [x8, #0x30]
1009744a4:     	blr	x8
1009744a8:     	ldr	x8, [x27]
1009744ac:     	add	x8, x8, #0x1
1009744b0:     	str	x8, [x27]
1009744b4:     	ldr	x0, [x20, #0x30]
1009744b8:     	str	x27, [x20, #0x30]
1009744bc:     	cbz	x0, 0x1009744dc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x257c>
1009744c0:     	ldr	x8, [x0]
1009744c4:     	subs	x8, x8, #0x1
1009744c8:     	str	x8, [x0]
1009744cc:     	b.ne	0x1009744dc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x257c>
1009744d0:     	ldr	x8, [x0, #0x8]
1009744d4:     	ldr	x8, [x8, #0x30]
1009744d8:     	blr	x8
1009744dc:     	mov	x22, #0x0               ; =0
1009744e0:     	mov	w25, #0x71              ; =113
1009744e4:     	b	0x1009748b0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2950>
1009744e8:     	ldr	q0, [x21, #0x60]
1009744ec:     	stur	q0, [x29, #-0xa0]
1009744f0:     	ldr	x8, [x21, #0x70]
1009744f4:     	stur	x8, [x29, #-0x90]
1009744f8:     	stp	xzr, xzr, [x21, #0x68]
1009744fc:     	stur	xzr, [x21, #0x60]
100974500:     	mov	w25, #0x72              ; =114
100974504:     	b	0x10097460c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x26ac>
100974508:     	ldr	q0, [x21, #0x60]
10097450c:     	stur	q0, [x29, #-0xa0]
100974510:     	ldr	x8, [x21, #0x70]
100974514:     	stur	x8, [x29, #-0x90]
100974518:     	stp	xzr, xzr, [x21, #0x68]
10097451c:     	stur	xzr, [x21, #0x60]
100974520:     	b	0x100974608 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x26a8>
100974524:     	ldr	q0, [x21, #0x60]
100974528:     	stur	q0, [x29, #-0xa0]
10097452c:     	ldr	x8, [x21, #0x70]
100974530:     	stur	x8, [x29, #-0x90]
100974534:     	stp	xzr, xzr, [x21, #0x68]
100974538:     	stur	xzr, [x21, #0x60]
10097453c:     	b	0x100974840 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x28e0>
100974540:     	ldr	q0, [x21, #0x60]
100974544:     	stur	q0, [x29, #-0xa0]
100974548:     	ldr	x8, [x21, #0x70]
10097454c:     	stur	x8, [x29, #-0x90]
100974550:     	stp	xzr, xzr, [x21, #0x68]
100974554:     	stur	xzr, [x21, #0x60]
100974558:     	ldr	x8, [x20]
10097455c:     	subs	x8, x8, #0x1
100974560:     	str	x8, [x20]
100974564:     	b.eq	0x1009748bc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x295c>
100974568:     	mov	w25, #0x65              ; =101
10097456c:     	b	0x100974368 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2408>
100974570:     	ldr	q0, [x21, #0x60]
100974574:     	stur	q0, [x29, #-0xa0]
100974578:     	ldr	x8, [x21, #0x70]
10097457c:     	stur	x8, [x29, #-0x90]
100974580:     	stp	xzr, xzr, [x21, #0x68]
100974584:     	stur	xzr, [x21, #0x60]
100974588:     	ldr	x8, [x25]
10097458c:     	subs	x8, x8, #0x1
100974590:     	str	x8, [x25]
100974594:     	b.ne	0x1009748a8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2948>
100974598:     	ldr	x8, [x25, #0x8]
10097459c:     	ldr	x8, [x8, #0x30]
1009745a0:     	mov	x0, x25
1009745a4:     	blr	x8
1009745a8:     	b	0x1009748a8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2948>
1009745ac:     	ldr	q0, [x21, #0x60]
1009745b0:     	stur	q0, [x29, #-0xa0]
1009745b4:     	ldr	x8, [x21, #0x70]
1009745b8:     	stur	x8, [x29, #-0x90]
1009745bc:     	stp	xzr, xzr, [x21, #0x68]
1009745c0:     	stur	xzr, [x21, #0x60]
1009745c4:     	mov	w25, #0x7a              ; =122
1009745c8:     	mov	x22, x20
1009745cc:     	b	0x1009748b0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2950>
1009745d0:     	ldr	q0, [x21, #0x60]
1009745d4:     	stur	q0, [x29, #-0xa0]
1009745d8:     	ldr	x8, [x21, #0x70]
1009745dc:     	stur	x8, [x29, #-0x90]
1009745e0:     	stp	xzr, xzr, [x21, #0x68]
1009745e4:     	stur	xzr, [x21, #0x60]
1009745e8:     	ldr	x8, [x25]
1009745ec:     	subs	x8, x8, #0x1
1009745f0:     	str	x8, [x25]
1009745f4:     	b.ne	0x100974608 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x26a8>
1009745f8:     	ldr	x8, [x25, #0x8]
1009745fc:     	ldr	x8, [x8, #0x30]
100974600:     	mov	x0, x25
100974604:     	blr	x8
100974608:     	mov	w25, #0x73              ; =115
10097460c:     	mov	x22, x26
100974610:     	b	0x1009748b0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2950>
100974614:     	str	xzr, [x21, #0x90]
100974618:     	mov	x0, x21
10097461c:     	bl	0x10096dd04 <_SET_CURRENT_EXCEPTION_TYPE0>
100974620:     	ldr	x8, [x21, #0x60]
100974624:     	stur	x8, [x29, #-0xa0]
100974628:     	ldur	q0, [x21, #0x68]
10097462c:     	stur	q0, [x29, #-0x98]
100974630:     	stp	xzr, xzr, [x21, #0x60]
100974634:     	stur	xzr, [x21, #0x70]
100974638:     	ldur	q0, [x29, #-0xa0]
10097463c:     	stur	q0, [x29, #-0x80]
100974640:     	ldur	x8, [x29, #-0x90]
100974644:     	stur	x8, [x29, #-0x70]
100974648:     	stp	xzr, xzr, [x29, #-0x98]
10097464c:     	stur	xzr, [x29, #-0xa0]
100974650:     	ldr	x0, [sp, #0x90]
100974654:     	ldr	x8, [x0]
100974658:     	subs	x8, x8, #0x1
10097465c:     	str	x8, [x0]
100974660:     	b.eq	0x1009746e8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2788>
100974664:     	ldr	x0, [sp, #0x98]
100974668:     	ldr	x8, [x0]
10097466c:     	subs	x8, x8, #0x1
100974670:     	str	x8, [x0]
100974674:     	b.eq	0x100974708 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x27a8>
100974678:     	cbz	x19, 0x100974718 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x27b8>
10097467c:     	mov	x20, x19
100974680:     	ldr	x8, [x19]
100974684:     	subs	x8, x8, #0x1
100974688:     	str	x8, [x19]
10097468c:     	b.ne	0x1009746a0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2740>
100974690:     	ldr	x8, [x20, #0x8]
100974694:     	ldr	x8, [x8, #0x30]
100974698:     	mov	x0, x20
10097469c:     	blr	x8
1009746a0:     	ldur	q0, [x29, #-0x80]
1009746a4:     	stur	q0, [x29, #-0xc0]
1009746a8:     	ldur	x8, [x29, #-0x70]
1009746ac:     	stur	x8, [x29, #-0xb0]
1009746b0:     	stp	xzr, xzr, [x29, #-0x98]
1009746b4:     	stur	xzr, [x29, #-0xa0]
1009746b8:     	ldr	x8, [x20]
1009746bc:     	subs	x8, x8, #0x1
1009746c0:     	str	x8, [x20]
1009746c4:     	mov	x22, x26
1009746c8:     	ldp	x24, x28, [sp, #0x78]
1009746cc:     	ldr	x20, [sp, #0xa8]
1009746d0:     	b.ne	0x100974734 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x27d4>
1009746d4:     	ldr	x8, [x19, #0x8]
1009746d8:     	ldr	x8, [x8, #0x30]
1009746dc:     	mov	x0, x19
1009746e0:     	blr	x8
1009746e4:     	b	0x100974734 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x27d4>
1009746e8:     	ldr	x8, [x0, #0x8]
1009746ec:     	ldr	x8, [x8, #0x30]
1009746f0:     	blr	x8
1009746f4:     	ldr	x0, [sp, #0x98]
1009746f8:     	ldr	x8, [x0]
1009746fc:     	subs	x8, x8, #0x1
100974700:     	str	x8, [x0]
100974704:     	b.ne	0x100974678 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2718>
100974708:     	ldr	x8, [x0, #0x8]
10097470c:     	ldr	x8, [x8, #0x30]
100974710:     	blr	x8
100974714:     	cbnz	x19, 0x10097467c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x271c>
100974718:     	ldur	q0, [x29, #-0x80]
10097471c:     	stur	q0, [x29, #-0xc0]
100974720:     	ldur	x8, [x29, #-0x70]
100974724:     	stur	x8, [x29, #-0xb0]
100974728:     	mov	x22, x26
10097472c:     	ldp	x24, x28, [sp, #0x78]
100974730:     	ldr	x20, [sp, #0xa8]
100974734:     	ldur	q0, [x29, #-0xc0]
100974738:     	stur	q0, [x29, #-0xa0]
10097473c:     	ldur	x8, [x29, #-0xb0]
100974740:     	stur	x8, [x29, #-0x90]
100974744:     	ldr	x0, [sp, #0x70]
100974748:     	ldr	x8, [x0]
10097474c:     	subs	x8, x8, #0x1
100974750:     	str	x8, [x0]
100974754:     	b.ne	0x100974764 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2804>
100974758:     	ldr	x8, [x0, #0x8]
10097475c:     	ldr	x8, [x8, #0x30]
100974760:     	blr	x8
100974764:     	mov	w25, #0x6d              ; =109
100974768:     	ldr	x8, [x28]
10097476c:     	subs	x8, x8, #0x1
100974770:     	str	x8, [x28]
100974774:     	b.ne	0x100974788 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2828>
100974778:     	ldr	x8, [x28, #0x8]
10097477c:     	ldr	x8, [x8, #0x30]
100974780:     	mov	x0, x28
100974784:     	blr	x8
100974788:     	ldur	q0, [x29, #-0xa0]
10097478c:     	stur	q0, [x29, #-0xe0]
100974790:     	ldur	x8, [x29, #-0x90]
100974794:     	stur	x8, [x29, #-0xd0]
100974798:     	stp	xzr, xzr, [x29, #-0x98]
10097479c:     	stur	xzr, [x29, #-0xa0]
1009747a0:     	cbz	x20, 0x1009747cc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x286c>
1009747a4:     	ldr	x28, [sp, #0xa0]
1009747a8:     	ldr	x8, [x20]
1009747ac:     	subs	x8, x8, #0x1
1009747b0:     	str	x8, [x20]
1009747b4:     	b.ne	0x1009747d0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2870>
1009747b8:     	ldr	x8, [x20, #0x8]
1009747bc:     	ldr	x8, [x8, #0x30]
1009747c0:     	mov	x0, x20
1009747c4:     	blr	x8
1009747c8:     	b	0x1009747d0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2870>
1009747cc:     	ldr	x28, [sp, #0xa0]
1009747d0:     	ldr	x0, [sp, #0x88]
1009747d4:     	ldr	x8, [x0]
1009747d8:     	subs	x8, x8, #0x1
1009747dc:     	str	x8, [x0]
1009747e0:     	b.ne	0x1009747f0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2890>
1009747e4:     	ldr	x8, [x0, #0x8]
1009747e8:     	ldr	x8, [x8, #0x30]
1009747ec:     	blr	x8
1009747f0:     	ldur	q0, [x29, #-0xe0]
1009747f4:     	stur	q0, [x29, #-0xa0]
1009747f8:     	ldur	x8, [x29, #-0xd0]
1009747fc:     	stur	x8, [x29, #-0x90]
100974800:     	ldr	x9, [sp, #0xb0]
100974804:     	b	0x10097217c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x21c>
100974808:     	ldr	q0, [x21, #0x60]
10097480c:     	stur	q0, [x29, #-0xa0]
100974810:     	ldr	x8, [x21, #0x70]
100974814:     	stur	x8, [x29, #-0x90]
100974818:     	stp	xzr, xzr, [x21, #0x68]
10097481c:     	stur	xzr, [x21, #0x60]
100974820:     	ldr	x8, [x25]
100974824:     	subs	x8, x8, #0x1
100974828:     	str	x8, [x25]
10097482c:     	b.ne	0x100974840 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x28e0>
100974830:     	ldr	x8, [x25, #0x8]
100974834:     	ldr	x8, [x8, #0x30]
100974838:     	mov	x0, x25
10097483c:     	blr	x8
100974840:     	mov	w25, #0x74              ; =116
100974844:     	mov	x22, x20
100974848:     	b	0x1009748b0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2950>
10097484c:     	ldr	q0, [x21, #0x60]
100974850:     	stur	q0, [x29, #-0xa0]
100974854:     	ldr	x8, [x21, #0x70]
100974858:     	stur	x8, [x29, #-0x90]
10097485c:     	stp	xzr, xzr, [x21, #0x68]
100974860:     	stur	xzr, [x21, #0x60]
100974864:     	ldr	x8, [x25]
100974868:     	subs	x8, x8, #0x1
10097486c:     	str	x8, [x25]
100974870:     	b.ne	0x100974884 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2924>
100974874:     	ldr	x8, [x25, #0x8]
100974878:     	ldr	x8, [x8, #0x30]
10097487c:     	mov	x0, x25
100974880:     	blr	x8
100974884:     	mov	w25, #0x78              ; =120
100974888:     	mov	x22, x20
10097488c:     	b	0x1009748b0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2950>
100974890:     	ldr	q0, [x21, #0x60]
100974894:     	stur	q0, [x29, #-0xa0]
100974898:     	ldr	x8, [x21, #0x70]
10097489c:     	stur	x8, [x29, #-0x90]
1009748a0:     	stp	xzr, xzr, [x21, #0x68]
1009748a4:     	stur	xzr, [x21, #0x60]
1009748a8:     	mov	w25, #0x76              ; =118
1009748ac:     	mov	x22, x20
1009748b0:     	ldp	x24, x27, [sp, #0x78]
1009748b4:     	ldr	x20, [sp, #0xa8]
1009748b8:     	b	0x100974788 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2828>
1009748bc:     	ldr	x8, [x20, #0x8]
1009748c0:     	ldr	x8, [x8, #0x30]
1009748c4:     	mov	x0, x20
1009748c8:     	blr	x8
1009748cc:     	mov	w25, #0x65              ; =101
1009748d0:     	b	0x100974368 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2408>
1009748d4:     	mov	x1, x0
1009748d8:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1009748dc:     	add	x0, x0, #0x9c7
1009748e0:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1009748e4:     	mov	x0, x21
1009748e8:     	bl	0x10096d784 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1009748ec:     	tbz	w0, #0x0, 0x10097495c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x29fc>
1009748f0:     	cbz	x20, 0x100974914 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x29b4>
1009748f4:     	ldr	x8, [x20]
1009748f8:     	subs	x8, x8, #0x1
1009748fc:     	str	x8, [x20]
100974900:     	b.ne	0x100974914 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x29b4>
100974904:     	ldr	x8, [x20, #0x8]
100974908:     	ldr	x8, [x8, #0x30]
10097490c:     	mov	x0, x20
100974910:     	blr	x8
100974914:     	ldr	x9, [sp, #0x88]
100974918:     	ldr	x8, [x9]
10097491c:     	subs	x8, x8, #0x1
100974920:     	str	x8, [x9]
100974924:     	b.ne	0x100974938 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x29d8>
100974928:     	ldr	x0, [sp, #0x88]
10097492c:     	ldr	x8, [x0, #0x8]
100974930:     	ldr	x8, [x8, #0x30]
100974934:     	blr	x8
100974938:     	ldr	x8, [sp, #0x78]
10097493c:     	cbz	x8, 0x100974988 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2a28>
100974940:     	ldr	x23, [sp, #0x78]
100974944:     	ldr	x8, [x23]
100974948:     	add	x8, x8, #0x1
10097494c:     	str	x8, [x23]
100974950:     	mov	x24, x23
100974954:     	ldp	x25, x22, [sp, #0xb8]
100974958:     	b	0x100972ab4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0xb54>
10097495c:     	ldr	q0, [x21, #0x60]
100974960:     	stur	q0, [x29, #-0xa0]
100974964:     	ldr	x8, [x21, #0x70]
100974968:     	stur	x8, [x29, #-0x90]
10097496c:     	stp	xzr, xzr, [x21, #0x68]
100974970:     	stur	xzr, [x21, #0x60]
100974974:     	mov	w25, #0x5f              ; =95
100974978:     	str	x28, [sp, #0xa0]
10097497c:     	mov	x22, x26
100974980:     	ldr	x24, [sp, #0x78]
100974984:     	b	0x100974788 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2828>
100974988:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
10097498c:     	ldr	x2, [x8, #0x58]
100974990:     	sub	x1, x29, #0xa0
100974994:     	mov	x0, x21
100974998:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10097499c:     	ldur	x8, [x29, #-0xa0]
1009749a0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009749a4:     	ldr	x9, [x9, #0x388]
1009749a8:     	cmp	x8, x9
1009749ac:     	b.eq	0x1009749cc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2a6c>
1009749b0:     	cbz	x8, 0x1009749cc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2a6c>
1009749b4:     	sub	x8, x29, #0xa0
1009749b8:     	sub	x1, x29, #0xa0
1009749bc:     	orr	x2, x8, #0x8
1009749c0:     	add	x3, x8, #0x10
1009749c4:     	mov	x0, x21
1009749c8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1009749cc:     	ldur	x1, [x29, #-0x98]
1009749d0:     	ldr	x0, [x21, #0x140]
1009749d4:     	bl	0x10096aad8 <_CHAIN_EXCEPTION>
1009749d8:     	mov	x24, #0x0               ; =0
1009749dc:     	mov	w25, #0x7b              ; =123
1009749e0:     	ldr	x9, [sp, #0xb0]
1009749e4:     	mov	x22, x26
1009749e8:     	b	0x10097217c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x21c>
1009749ec:     	str	xzr, [x21, #0x90]
1009749f0:     	mov	x0, x21
1009749f4:     	bl	0x10096dd04 <_SET_CURRENT_EXCEPTION_TYPE0>
1009749f8:     	ldr	x8, [x21, #0x60]
1009749fc:     	stur	x8, [x29, #-0xa0]
100974a00:     	ldur	q0, [x21, #0x68]
100974a04:     	stur	q0, [x29, #-0x98]
100974a08:     	stp	xzr, xzr, [x21, #0x60]
100974a0c:     	stur	xzr, [x21, #0x70]
100974a10:     	mov	w25, #0x5f              ; =95
100974a14:     	b	0x10097460c <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x26ac>
100974a18:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
100974a1c:     	ldr	x2, [x8, #0x60]
100974a20:     	sub	x1, x29, #0xa0
100974a24:     	mov	x0, x21
100974a28:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100974a2c:     	b	0x100974608 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x26a8>
100974a30:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
100974a34:     	ldr	x2, [x8, #0x60]
100974a38:     	sub	x1, x29, #0xa0
100974a3c:     	mov	x0, x21
100974a40:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100974a44:     	ldr	x8, [x25]
100974a48:     	subs	x8, x8, #0x1
100974a4c:     	str	x8, [x25]
100974a50:     	b.ne	0x100974608 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x26a8>
100974a54:     	b	0x1009745f8 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles+0x2698>

00000001009753dc <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog>:
1009753dc:     	sub	sp, sp, #0x160
1009753e0:     	stp	x28, x27, [sp, #0x100]
1009753e4:     	stp	x26, x25, [sp, #0x110]
1009753e8:     	stp	x24, x23, [sp, #0x120]
1009753ec:     	stp	x22, x21, [sp, #0x130]
1009753f0:     	stp	x20, x19, [sp, #0x140]
1009753f4:     	stp	x29, x30, [sp, #0x150]
1009753f8:     	add	x29, sp, #0x150
1009753fc:     	mov	x19, x2
100975400:     	mov	x22, x0
100975404:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100975408:     	ldr	x8, [x8, #0x10]
10097540c:     	ldr	x8, [x8]
100975410:     	stur	x8, [x29, #-0x60]
100975414:     	ldr	x0, [x2]
100975418:     	bl	0x102408a88 <_Nuitka_Cell_New1>
10097541c:     	str	x0, [sp, #0x68]
100975420:     	ldp	x24, x20, [x19, #0x8]
100975424:     	ldr	x19, [x19, #0x18]
100975428:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
10097542c:     	str	x0, [sp, #0x60]
100975430:     	stp	xzr, xzr, [x29, #-0xa0]
100975434:     	stur	xzr, [x29, #-0x90]
100975438:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10097543c:     	ldr	x25, [x8, #0xd98]
100975440:     	cbz	x25, 0x100975480 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xa4>
100975444:     	ldr	x8, [x25]
100975448:     	cmp	x8, #0x2
10097544c:     	b.lt	0x10097545c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x80>
100975450:     	sub	x8, x8, #0x1
100975454:     	str	x8, [x25]
100975458:     	b	0x100975480 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xa4>
10097545c:     	ldr	x9, [x25, #0x10]
100975460:     	cbz	x9, 0x1009754a8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xcc>
100975464:     	subs	x8, x8, #0x1
100975468:     	str	x8, [x25]
10097546c:     	b.ne	0x100975480 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xa4>
100975470:     	ldr	x8, [x25, #0x8]
100975474:     	ldr	x8, [x8, #0x30]
100975478:     	mov	x0, x25
10097547c:     	blr	x8
100975480:     	adrp	x21, 0x10260b000 <__MergedGlobals.147+0xe18>
100975484:     	add	x21, x21, #0xcf0
100975488:     	ldr	x1, [x21]
10097548c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100975490:     	ldr	x2, [x8, #0xba0]
100975494:     	mov	x0, x22
100975498:     	mov	w3, #0x40               ; =64
10097549c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1009754a0:     	mov	x25, x0
1009754a4:     	str	x0, [x21, #0xa8]
1009754a8:     	ldr	x9, [x22, #0x38]
1009754ac:     	add	x10, x25, #0x58
1009754b0:     	ldr	x8, [x9, #0x8]
1009754b4:     	str	x8, [x25, #0x88]
1009754b8:     	str	x10, [x9, #0x8]
1009754bc:     	cbz	x8, 0x100975508 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x12c>
1009754c0:     	ldrb	w9, [x8, #0x45]
1009754c4:     	cmp	w9, #0x1
1009754c8:     	b.eq	0x1009754e8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x10c>
1009754cc:     	ldr	x9, [x8, #0x38]
1009754d0:     	ldr	x10, [x8, #0x20]
1009754d4:     	ldrsw	x11, [x10, #0xa8]
1009754d8:     	add	x10, x10, x11, lsl #1
1009754dc:     	add	x10, x10, #0xb8
1009754e0:     	cmp	x9, x10
1009754e4:     	b.lo	0x100975508 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x12c>
1009754e8:     	ldr	x9, [x25, #0x80]
1009754ec:     	cbz	x9, 0x100975508 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x12c>
1009754f0:     	ldr	x8, [x8, #0x28]
1009754f4:     	str	x8, [x9, #0x10]
1009754f8:     	cbz	x8, 0x100975508 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x12c>
1009754fc:     	ldr	x9, [x8]
100975500:     	add	x9, x9, #0x1
100975504:     	str	x9, [x8]
100975508:     	str	wzr, [x25, #0x40]
10097550c:     	ldr	x8, [x25]
100975510:     	add	x8, x8, #0x1
100975514:     	str	x8, [x25]
100975518:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10097551c:     	ldr	x0, [x8, #0xba8]
100975520:     	ldr	x26, [x0, #0x20]
100975524:     	ldrb	w8, [x26, #0xa]
100975528:     	cbz	w8, 0x100975e74 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xa98>
10097552c:     	ldr	w8, [x26, #0xc]
100975530:     	cbz	w8, 0x100975554 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x178>
100975534:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100975538:     	ldr	w10, [x9, #0xc24]
10097553c:     	cmp	w8, w10
100975540:     	b.ne	0x100975578 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x19c>
100975544:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100975548:     	ldr	x0, [x8, #0xda0]
10097554c:     	tbz	x0, #0x3f, 0x10097559c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1c0>
100975550:     	b	0x100975eb4 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xad8>
100975554:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100975558:     	ldr	w8, [x9, #0xc14]
10097555c:     	add	w10, w8, #0x1
100975560:     	str	w10, [x9, #0xc14]
100975564:     	str	w8, [x26, #0xc]
100975568:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10097556c:     	ldr	w10, [x9, #0xc24]
100975570:     	cmp	w8, w10
100975574:     	b.eq	0x100975544 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x168>
100975578:     	str	w8, [x9, #0xc24]
10097557c:     	adrp	x21, 0x10260b000 <__MergedGlobals.147+0xe18>
100975580:     	add	x21, x21, #0xda0
100975584:     	ldr	x1, [x21, #0x338]
100975588:     	ldr	x2, [x1, #0x18]
10097558c:     	mov	x0, x26
100975590:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100975594:     	str	x0, [x21]
100975598:     	tbnz	x0, #0x3f, 0x100975eb4 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xad8>
10097559c:     	ldrb	w8, [x26, #0x9]
1009755a0:     	mov	w9, #0x1                ; =1
1009755a4:     	lsl	x8, x9, x8
1009755a8:     	add	x8, x26, x8
1009755ac:     	add	x21, x8, #0x20
1009755b0:     	add	x8, x21, x0, lsl #4
1009755b4:     	ldr	x23, [x8, #0x8]
1009755b8:     	cbz	x23, 0x100975e88 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xaac>
1009755bc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009755c0:     	ldr	x8, [x8, #0x3a0]
1009755c4:     	cmp	x20, x8
1009755c8:     	b.eq	0x10097565c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x280>
1009755cc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009755d0:     	ldr	x8, [x8, #0x380]
1009755d4:     	cmp	x20, x8
1009755d8:     	b.eq	0x1009756ac <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x2d0>
1009755dc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009755e0:     	ldr	x8, [x8, #0x388]
1009755e4:     	cmp	x20, x8
1009755e8:     	b.eq	0x1009756ac <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x2d0>
1009755ec:     	ldr	x8, [x20, #0x8]
1009755f0:     	ldr	x9, [x8, #0x60]
1009755f4:     	cbz	x9, 0x100975618 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x23c>
1009755f8:     	ldr	x9, [x9, #0x48]
1009755fc:     	cbz	x9, 0x100975618 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x23c>
100975600:     	mov	x0, x20
100975604:     	blr	x9
100975608:     	sxtw	x0, w0
10097560c:     	cmp	x0, #0x0
100975610:     	b.gt	0x10097565c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x280>
100975614:     	b	0x100975670 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x294>
100975618:     	ldr	x9, [x8, #0x70]
10097561c:     	cbz	x9, 0x10097563c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x260>
100975620:     	ldr	x9, [x9]
100975624:     	cbz	x9, 0x10097563c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x260>
100975628:     	mov	x0, x20
10097562c:     	blr	x9
100975630:     	cmp	x0, #0x0
100975634:     	b.gt	0x10097565c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x280>
100975638:     	b	0x100975670 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x294>
10097563c:     	ldr	x8, [x8, #0x68]
100975640:     	cbz	x8, 0x10097565c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x280>
100975644:     	ldr	x8, [x8]
100975648:     	cbz	x8, 0x10097565c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x280>
10097564c:     	mov	x0, x20
100975650:     	blr	x8
100975654:     	cmp	x0, #0x0
100975658:     	b.le	0x100975670 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x294>
10097565c:     	ldr	x8, [x20]
100975660:     	add	x8, x8, #0x1
100975664:     	str	x8, [x20]
100975668:     	mov	x27, x20
10097566c:     	b	0x1009756b8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x2dc>
100975670:     	cbz	x0, 0x1009756ac <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x2d0>
100975674:     	mov	x26, #0x0               ; =0
100975678:     	mov	x27, #0x0               ; =0
10097567c:     	mov	x28, #0x0               ; =0
100975680:     	ldr	q0, [x22, #0x60]
100975684:     	stur	q0, [x29, #-0xa0]
100975688:     	ldr	x8, [x22, #0x70]
10097568c:     	stur	x8, [x29, #-0x90]
100975690:     	stp	xzr, xzr, [x22, #0x68]
100975694:     	str	xzr, [x22, #0x60]
100975698:     	mov	w1, #0x7f               ; =127
10097569c:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
1009756a0:     	mov	x21, x8
1009756a4:     	cbnz	x8, 0x1009758c0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x4e4>
1009756a8:     	b	0x100975840 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x464>
1009756ac:     	mov	x0, x22
1009756b0:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1009756b4:     	mov	x27, x0
1009756b8:     	adrp	x21, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1009756bc:     	add	x21, x21, #0xf78
1009756c0:     	ldr	x2, [x21, #0x160]
1009756c4:     	mov	x0, x22
1009756c8:     	str	x24, [sp, #0x58]
1009756cc:     	mov	x1, x24
1009756d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009756d4:     	cbz	x0, 0x100975868 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x48c>
1009756d8:     	mov	x24, x0
1009756dc:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
1009756e0:     	ldr	x26, [x8, #0xe0]
1009756e4:     	mov	x0, x22
1009756e8:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1009756ec:     	mov	x28, x0
1009756f0:     	mov	w8, #0x7f               ; =127
1009756f4:     	str	w8, [x25, #0x28]
1009756f8:     	stp	x26, x0, [x29, #-0x80]
1009756fc:     	sub	x2, x29, #0x80
100975700:     	mov	x0, x22
100975704:     	mov	x1, x24
100975708:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10097570c:     	mov	x26, x0
100975710:     	ldr	x8, [x24]
100975714:     	subs	x8, x8, #0x1
100975718:     	str	x8, [x24]
10097571c:     	b.eq	0x100975738 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x35c>
100975720:     	ldr	x8, [x28]
100975724:     	subs	x8, x8, #0x1
100975728:     	str	x8, [x28]
10097572c:     	b.eq	0x100975758 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x37c>
100975730:     	cbnz	x26, 0x10097576c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x390>
100975734:     	b	0x100975868 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x48c>
100975738:     	ldr	x8, [x24, #0x8]
10097573c:     	ldr	x8, [x8, #0x30]
100975740:     	mov	x0, x24
100975744:     	blr	x8
100975748:     	ldr	x8, [x28]
10097574c:     	subs	x8, x8, #0x1
100975750:     	str	x8, [x28]
100975754:     	b.ne	0x100975730 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x354>
100975758:     	ldr	x8, [x28, #0x8]
10097575c:     	ldr	x8, [x8, #0x30]
100975760:     	mov	x0, x28
100975764:     	blr	x8
100975768:     	cbz	x26, 0x100975868 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x48c>
10097576c:     	ldr	x2, [x21, #0x160]
100975770:     	mov	x0, x22
100975774:     	mov	x1, x26
100975778:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10097577c:     	mov	x24, x0
100975780:     	ldr	x8, [x26]
100975784:     	subs	x8, x8, #0x1
100975788:     	str	x8, [x26]
10097578c:     	b.eq	0x100975854 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x478>
100975790:     	cbz	x24, 0x100975868 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x48c>
100975794:     	mov	w8, #0x7f               ; =127
100975798:     	str	w8, [x25, #0x28]
10097579c:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
1009757a0:     	ldr	x2, [x8, #0xe8]
1009757a4:     	mov	x0, x22
1009757a8:     	mov	x1, x24
1009757ac:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
1009757b0:     	mov	x28, x0
1009757b4:     	ldr	x8, [x24]
1009757b8:     	subs	x8, x8, #0x1
1009757bc:     	str	x8, [x24]
1009757c0:     	b.eq	0x100975c1c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x840>
1009757c4:     	ldr	x24, [sp, #0x58]
1009757c8:     	cbz	x28, 0x100975c34 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x858>
1009757cc:     	mov	w8, #0x7f               ; =127
1009757d0:     	str	w8, [x25, #0x28]
1009757d4:     	stp	x27, x28, [x29, #-0x80]
1009757d8:     	sub	x2, x29, #0x80
1009757dc:     	mov	x0, x22
1009757e0:     	mov	x1, x23
1009757e4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1009757e8:     	mov	x26, x0
1009757ec:     	ldr	x8, [x27]
1009757f0:     	subs	x8, x8, #0x1
1009757f4:     	str	x8, [x27]
1009757f8:     	b.eq	0x100975c70 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x894>
1009757fc:     	ldr	x8, [x28]
100975800:     	subs	x8, x8, #0x1
100975804:     	str	x8, [x28]
100975808:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
10097580c:     	b.eq	0x100975c94 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x8b8>
100975810:     	cbnz	x26, 0x100975ca8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x8cc>
100975814:     	mov	x27, #0x0               ; =0
100975818:     	mov	x28, #0x0               ; =0
10097581c:     	ldr	q0, [x22, #0x60]
100975820:     	stur	q0, [x29, #-0xa0]
100975824:     	ldr	x8, [x22, #0x70]
100975828:     	stur	x8, [x29, #-0x90]
10097582c:     	stp	xzr, xzr, [x22, #0x68]
100975830:     	str	xzr, [x22, #0x60]
100975834:     	mov	w1, #0x7f               ; =127
100975838:     	mov	x21, x8
10097583c:     	cbnz	x8, 0x1009758c0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x4e4>
100975840:     	mov	x0, x25
100975844:     	bl	0x102443930 <_MAKE_TRACEBACK>
100975848:     	ldur	x8, [x29, #-0x90]
10097584c:     	cbnz	x8, 0x1009758ec <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x510>
100975850:     	b	0x100975914 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x538>
100975854:     	ldr	x8, [x26, #0x8]
100975858:     	ldr	x8, [x8, #0x30]
10097585c:     	mov	x0, x26
100975860:     	blr	x8
100975864:     	cbnz	x24, 0x100975794 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x3b8>
100975868:     	ldr	q0, [x22, #0x60]
10097586c:     	stur	q0, [x29, #-0xa0]
100975870:     	ldr	x8, [x22, #0x70]
100975874:     	stur	x8, [x29, #-0x90]
100975878:     	stp	xzr, xzr, [x22, #0x68]
10097587c:     	str	xzr, [x22, #0x60]
100975880:     	ldr	x8, [x27]
100975884:     	subs	x8, x8, #0x1
100975888:     	str	x8, [x27]
10097588c:     	b.ne	0x1009758a0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x4c4>
100975890:     	ldr	x8, [x27, #0x8]
100975894:     	ldr	x8, [x8, #0x30]
100975898:     	mov	x0, x27
10097589c:     	blr	x8
1009758a0:     	mov	x26, #0x0               ; =0
1009758a4:     	mov	x27, #0x0               ; =0
1009758a8:     	mov	x28, #0x0               ; =0
1009758ac:     	mov	w1, #0x7f               ; =127
1009758b0:     	ldr	x24, [sp, #0x58]
1009758b4:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
1009758b8:     	ldur	x21, [x29, #-0x90]
1009758bc:     	cbz	x21, 0x100975840 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x464>
1009758c0:     	ldr	x8, [x21, #0x18]
1009758c4:     	cmp	x8, x25
1009758c8:     	b.eq	0x100975918 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x53c>
1009758cc:     	mov	x0, x25
1009758d0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1009758d4:     	str	x21, [x0, #0x10]
1009758d8:     	ldr	x8, [x21]
1009758dc:     	add	x8, x8, #0x1
1009758e0:     	str	x8, [x21]
1009758e4:     	ldur	x8, [x29, #-0x90]
1009758e8:     	cbz	x8, 0x100975914 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x538>
1009758ec:     	ldr	x9, [x8]
1009758f0:     	subs	x9, x9, #0x1
1009758f4:     	str	x9, [x8]
1009758f8:     	b.ne	0x100975914 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x538>
1009758fc:     	ldr	x9, [x8, #0x8]
100975900:     	ldr	x9, [x9, #0x30]
100975904:     	mov	x21, x0
100975908:     	mov	x0, x8
10097590c:     	blr	x9
100975910:     	mov	x0, x21
100975914:     	stur	x0, [x29, #-0x90]
100975918:     	stp	x28, x27, [sp, #0x30]
10097591c:     	ldp	x21, x8, [sp, #0x60]
100975920:     	stp	x26, x21, [sp, #0x20]
100975924:     	stp	x20, x19, [sp, #0x10]
100975928:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
10097592c:     	add	x1, x1, #0x629
100975930:     	stp	x8, x24, [sp]
100975934:     	mov	x0, x25
100975938:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10097593c:     	ldr	x0, [x23, #0xd98]
100975940:     	cmp	x25, x0
100975944:     	b.ne	0x100975968 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x58c>
100975948:     	ldr	x8, [x0]
10097594c:     	subs	x8, x8, #0x1
100975950:     	str	x8, [x0]
100975954:     	b.ne	0x100975964 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x588>
100975958:     	ldr	x8, [x0, #0x8]
10097595c:     	ldr	x8, [x8, #0x30]
100975960:     	blr	x8
100975964:     	str	xzr, [x23, #0xd98]
100975968:     	ldr	x8, [x22, #0x38]
10097596c:     	ldr	x9, [x8, #0x8]
100975970:     	ldp	x23, x9, [x9, #0x28]
100975974:     	str	x9, [x8, #0x8]
100975978:     	mov	w8, #-0x1               ; =-1
10097597c:     	str	w8, [x23, #0x40]
100975980:     	ldr	x0, [x23, #0x10]
100975984:     	cbz	x0, 0x10097599c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x5c0>
100975988:     	str	xzr, [x23, #0x10]
10097598c:     	ldr	x8, [x0]
100975990:     	subs	x8, x8, #0x1
100975994:     	str	x8, [x0]
100975998:     	b.eq	0x100975bd4 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x7f8>
10097599c:     	ldr	x8, [x23]
1009759a0:     	subs	x8, x8, #0x1
1009759a4:     	str	x8, [x23]
1009759a8:     	ldr	x25, [sp, #0x68]
1009759ac:     	b.ne	0x1009759c0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x5e4>
1009759b0:     	ldr	x8, [x23, #0x8]
1009759b4:     	ldr	x8, [x8, #0x30]
1009759b8:     	mov	x0, x23
1009759bc:     	blr	x8
1009759c0:     	str	xzr, [x23, #0x88]
1009759c4:     	ldur	q0, [x29, #-0xa0]
1009759c8:     	str	q0, [sp, #0x70]
1009759cc:     	ldur	x8, [x29, #-0x90]
1009759d0:     	str	x8, [sp, #0x80]
1009759d4:     	stp	xzr, xzr, [x29, #-0xa0]
1009759d8:     	stur	xzr, [x29, #-0x90]
1009759dc:     	ldr	x8, [x25]
1009759e0:     	subs	x8, x8, #0x1
1009759e4:     	str	x8, [x25]
1009759e8:     	b.eq	0x1009759f4 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x618>
1009759ec:     	cbnz	x26, 0x100975a08 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x62c>
1009759f0:     	b	0x100975a18 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x63c>
1009759f4:     	ldr	x8, [x25, #0x8]
1009759f8:     	ldr	x8, [x8, #0x30]
1009759fc:     	mov	x0, x25
100975a00:     	blr	x8
100975a04:     	cbz	x26, 0x100975a18 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x63c>
100975a08:     	ldr	x8, [x26]
100975a0c:     	subs	x8, x8, #0x1
100975a10:     	str	x8, [x26]
100975a14:     	b.eq	0x100975bf8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x81c>
100975a18:     	ldr	x8, [x21]
100975a1c:     	subs	x8, x8, #0x1
100975a20:     	str	x8, [x21]
100975a24:     	b.ne	0x100975a38 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x65c>
100975a28:     	ldr	x8, [x21, #0x8]
100975a2c:     	ldr	x8, [x8, #0x30]
100975a30:     	mov	x0, x21
100975a34:     	blr	x8
100975a38:     	cbz	x28, 0x100975a5c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x680>
100975a3c:     	ldr	x8, [x28]
100975a40:     	subs	x8, x8, #0x1
100975a44:     	str	x8, [x28]
100975a48:     	b.ne	0x100975a5c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x680>
100975a4c:     	ldr	x8, [x28, #0x8]
100975a50:     	ldr	x8, [x8, #0x30]
100975a54:     	mov	x0, x28
100975a58:     	blr	x8
100975a5c:     	cbz	x27, 0x100975a80 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x6a4>
100975a60:     	ldr	x8, [x27]
100975a64:     	subs	x8, x8, #0x1
100975a68:     	str	x8, [x27]
100975a6c:     	b.ne	0x100975a80 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x6a4>
100975a70:     	ldr	x8, [x27, #0x8]
100975a74:     	ldr	x8, [x8, #0x30]
100975a78:     	mov	x0, x27
100975a7c:     	blr	x8
100975a80:     	ldr	q0, [sp, #0x70]
100975a84:     	stur	q0, [x29, #-0xa0]
100975a88:     	ldr	x8, [sp, #0x80]
100975a8c:     	stur	x8, [x29, #-0x90]
100975a90:     	ldr	x8, [x24]
100975a94:     	subs	x8, x8, #0x1
100975a98:     	str	x8, [x24]
100975a9c:     	b.eq	0x100975b80 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x7a4>
100975aa0:     	ldr	x8, [x20]
100975aa4:     	subs	x8, x8, #0x1
100975aa8:     	str	x8, [x20]
100975aac:     	b.eq	0x100975ba0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x7c4>
100975ab0:     	ldr	x8, [x19]
100975ab4:     	subs	x8, x8, #0x1
100975ab8:     	str	x8, [x19]
100975abc:     	b.eq	0x100975bc0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x7e4>
100975ac0:     	ldur	x8, [x29, #-0x90]
100975ac4:     	ldp	x0, x20, [x22, #0x60]
100975ac8:     	ldr	x19, [x22, #0x70]
100975acc:     	ldur	q0, [x29, #-0xa0]
100975ad0:     	str	q0, [x22, #0x60]
100975ad4:     	str	x8, [x22, #0x70]
100975ad8:     	cbz	x0, 0x100975af8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x71c>
100975adc:     	ldr	x8, [x0]
100975ae0:     	subs	x8, x8, #0x1
100975ae4:     	str	x8, [x0]
100975ae8:     	b.ne	0x100975af8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x71c>
100975aec:     	ldr	x8, [x0, #0x8]
100975af0:     	ldr	x8, [x8, #0x30]
100975af4:     	blr	x8
100975af8:     	cbz	x20, 0x100975b1c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x740>
100975afc:     	ldr	x8, [x20]
100975b00:     	subs	x8, x8, #0x1
100975b04:     	str	x8, [x20]
100975b08:     	b.ne	0x100975b1c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x740>
100975b0c:     	ldr	x8, [x20, #0x8]
100975b10:     	ldr	x8, [x8, #0x30]
100975b14:     	mov	x0, x20
100975b18:     	blr	x8
100975b1c:     	mov	x23, #0x0               ; =0
100975b20:     	cbz	x19, 0x100975b44 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x768>
100975b24:     	ldr	x8, [x19]
100975b28:     	subs	x8, x8, #0x1
100975b2c:     	str	x8, [x19]
100975b30:     	b.ne	0x100975b44 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x768>
100975b34:     	ldr	x8, [x19, #0x8]
100975b38:     	ldr	x8, [x8, #0x30]
100975b3c:     	mov	x0, x19
100975b40:     	blr	x8
100975b44:     	ldur	x8, [x29, #-0x60]
100975b48:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100975b4c:     	ldr	x9, [x9, #0x10]
100975b50:     	ldr	x9, [x9]
100975b54:     	cmp	x9, x8
100975b58:     	b.ne	0x100976468 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x108c>
100975b5c:     	mov	x0, x23
100975b60:     	ldp	x29, x30, [sp, #0x150]
100975b64:     	ldp	x20, x19, [sp, #0x140]
100975b68:     	ldp	x22, x21, [sp, #0x130]
100975b6c:     	ldp	x24, x23, [sp, #0x120]
100975b70:     	ldp	x26, x25, [sp, #0x110]
100975b74:     	ldp	x28, x27, [sp, #0x100]
100975b78:     	add	sp, sp, #0x160
100975b7c:     	ret
100975b80:     	ldr	x8, [x24, #0x8]
100975b84:     	ldr	x8, [x8, #0x30]
100975b88:     	mov	x0, x24
100975b8c:     	blr	x8
100975b90:     	ldr	x8, [x20]
100975b94:     	subs	x8, x8, #0x1
100975b98:     	str	x8, [x20]
100975b9c:     	b.ne	0x100975ab0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x6d4>
100975ba0:     	ldr	x8, [x20, #0x8]
100975ba4:     	ldr	x8, [x8, #0x30]
100975ba8:     	mov	x0, x20
100975bac:     	blr	x8
100975bb0:     	ldr	x8, [x19]
100975bb4:     	subs	x8, x8, #0x1
100975bb8:     	str	x8, [x19]
100975bbc:     	b.ne	0x100975ac0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x6e4>
100975bc0:     	ldr	x8, [x19, #0x8]
100975bc4:     	ldr	x8, [x8, #0x30]
100975bc8:     	mov	x0, x19
100975bcc:     	blr	x8
100975bd0:     	b	0x100975ac0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x6e4>
100975bd4:     	ldr	x8, [x0, #0x8]
100975bd8:     	ldr	x8, [x8, #0x30]
100975bdc:     	blr	x8
100975be0:     	ldr	x8, [x23]
100975be4:     	subs	x8, x8, #0x1
100975be8:     	str	x8, [x23]
100975bec:     	ldr	x25, [sp, #0x68]
100975bf0:     	b.ne	0x1009759c0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x5e4>
100975bf4:     	b	0x1009759b0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x5d4>
100975bf8:     	ldr	x8, [x26, #0x8]
100975bfc:     	ldr	x8, [x8, #0x30]
100975c00:     	mov	x0, x26
100975c04:     	blr	x8
100975c08:     	ldr	x8, [x21]
100975c0c:     	subs	x8, x8, #0x1
100975c10:     	str	x8, [x21]
100975c14:     	b.ne	0x100975a38 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x65c>
100975c18:     	b	0x100975a28 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x64c>
100975c1c:     	ldr	x8, [x24, #0x8]
100975c20:     	ldr	x8, [x8, #0x30]
100975c24:     	mov	x0, x24
100975c28:     	blr	x8
100975c2c:     	ldr	x24, [sp, #0x58]
100975c30:     	cbnz	x28, 0x1009757cc <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x3f0>
100975c34:     	ldr	q0, [x22, #0x60]
100975c38:     	stur	q0, [x29, #-0xa0]
100975c3c:     	ldr	x8, [x22, #0x70]
100975c40:     	stur	x8, [x29, #-0x90]
100975c44:     	stp	xzr, xzr, [x22, #0x68]
100975c48:     	str	xzr, [x22, #0x60]
100975c4c:     	ldr	x8, [x27]
100975c50:     	subs	x8, x8, #0x1
100975c54:     	str	x8, [x27]
100975c58:     	b.ne	0x100975ec8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xaec>
100975c5c:     	ldr	x8, [x27, #0x8]
100975c60:     	ldr	x8, [x8, #0x30]
100975c64:     	mov	x0, x27
100975c68:     	blr	x8
100975c6c:     	b	0x100975ec8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xaec>
100975c70:     	ldr	x8, [x27, #0x8]
100975c74:     	ldr	x8, [x8, #0x30]
100975c78:     	mov	x0, x27
100975c7c:     	blr	x8
100975c80:     	ldr	x8, [x28]
100975c84:     	subs	x8, x8, #0x1
100975c88:     	str	x8, [x28]
100975c8c:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
100975c90:     	b.ne	0x100975810 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x434>
100975c94:     	ldr	x8, [x28, #0x8]
100975c98:     	ldr	x8, [x8, #0x30]
100975c9c:     	mov	x0, x28
100975ca0:     	blr	x8
100975ca4:     	cbz	x26, 0x100975814 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x438>
100975ca8:     	mov	x0, x26
100975cac:     	bl	0x1024a773c <_MAKE_ITERATOR>
100975cb0:     	cbz	x0, 0x100975e30 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xa54>
100975cb4:     	mov	x23, x0
100975cb8:     	mov	x0, #0x0                ; =0
100975cbc:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
100975cc0:     	str	x0, [sp, #0x50]
100975cc4:     	mov	x28, #0x0               ; =0
100975cc8:     	b	0x100975cdc <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x900>
100975ccc:     	ldr	x1, [x22, #0x90]
100975cd0:     	mov	x28, x27
100975cd4:     	ldr	x24, [sp, #0x58]
100975cd8:     	cbnz	x1, 0x100976414 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1038>
100975cdc:     	ldr	x8, [x23, #0x8]
100975ce0:     	ldr	x8, [x8, #0xe0]
100975ce4:     	cbz	x8, 0x100975ef0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xb14>
100975ce8:     	mov	x0, x23
100975cec:     	blr	x8
100975cf0:     	cbz	x0, 0x100975f00 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xb24>
100975cf4:     	mov	x27, x0
100975cf8:     	cbz	x28, 0x100975d4c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x970>
100975cfc:     	ldr	x8, [x28]
100975d00:     	subs	x8, x8, #0x1
100975d04:     	str	x8, [x28]
100975d08:     	b.ne	0x100975d1c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x940>
100975d0c:     	ldr	x8, [x28, #0x8]
100975d10:     	ldr	x8, [x8, #0x30]
100975d14:     	mov	x0, x28
100975d18:     	blr	x8
100975d1c:     	ldr	x8, [x27]
100975d20:     	add	x8, x8, #0x1
100975d24:     	str	x8, [x27]
100975d28:     	ldr	x8, [x28]
100975d2c:     	subs	x8, x8, #0x1
100975d30:     	str	x8, [x28]
100975d34:     	b.ne	0x100975d58 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x97c>
100975d38:     	ldr	x8, [x28, #0x8]
100975d3c:     	ldr	x8, [x8, #0x30]
100975d40:     	mov	x0, x28
100975d44:     	blr	x8
100975d48:     	b	0x100975d58 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x97c>
100975d4c:     	ldr	x8, [x27]
100975d50:     	add	x8, x8, #0x1
100975d54:     	str	x8, [x27]
100975d58:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100975d5c:     	ldr	x2, [x8, #0xf80]
100975d60:     	mov	x0, x22
100975d64:     	mov	x1, x27
100975d68:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
100975d6c:     	cbz	x0, 0x100975e68 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xa8c>
100975d70:     	mov	x28, x0
100975d74:     	ldr	x2, [x21, #0x10]
100975d78:     	mov	x0, x22
100975d7c:     	mov	x1, x28
100975d80:     	bl	0x100969c3c <_LOOKUP_SUBSCRIPT_CONST>
100975d84:     	mov	x24, x0
100975d88:     	ldr	x8, [x28]
100975d8c:     	subs	x8, x8, #0x1
100975d90:     	str	x8, [x28]
100975d94:     	b.ne	0x100975da8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x9cc>
100975d98:     	ldr	x8, [x28, #0x8]
100975d9c:     	ldr	x8, [x8, #0x30]
100975da0:     	mov	x0, x28
100975da4:     	blr	x8
100975da8:     	cbz	x24, 0x100975e58 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xa7c>
100975dac:     	ldr	x0, [sp, #0x50]
100975db0:     	mov	x1, x24
100975db4:     	bl	0x102592d90 <dyld_stub_binder+0x102592d90>
100975db8:     	mov	x28, x0
100975dbc:     	ldr	x8, [x24]
100975dc0:     	subs	x8, x8, #0x1
100975dc4:     	str	x8, [x24]
100975dc8:     	b.ne	0x100975ddc <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xa00>
100975dcc:     	ldr	x8, [x24, #0x8]
100975dd0:     	ldr	x8, [x8, #0x30]
100975dd4:     	mov	x0, x24
100975dd8:     	blr	x8
100975ddc:     	cmn	w28, #0x1
100975de0:     	b.eq	0x100975e58 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xa7c>
100975de4:     	ldr	x24, [x22, #0x10]
100975de8:     	ldr	x8, [x24, #0x28]
100975dec:     	add	x8, x8, #0x160
100975df0:     	ldar	w8, [x8]
100975df4:     	cbnz	w8, 0x100975e04 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xa28>
100975df8:     	add	x8, x24, #0x78
100975dfc:     	ldar	w8, [x8]
100975e00:     	cbz	w8, 0x100975e14 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xa38>
100975e04:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100975e08:     	tbz	w0, #0x1f, 0x100975e14 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xa38>
100975e0c:     	ldur	x8, [x22, #0x60]
100975e10:     	cbnz	x8, 0x100975e5c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xa80>
100975e14:     	add	x8, x24, #0x68
100975e18:     	ldar	w8, [x8]
100975e1c:     	cbz	w8, 0x100975ccc <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x8f0>
100975e20:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100975e24:     	mov	x0, x22
100975e28:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100975e2c:     	b	0x100975ccc <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x8f0>
100975e30:     	ldr	q0, [x22, #0x60]
100975e34:     	stur	q0, [x29, #-0xa0]
100975e38:     	ldr	x8, [x22, #0x70]
100975e3c:     	stur	x8, [x29, #-0x90]
100975e40:     	stp	xzr, xzr, [x22, #0x68]
100975e44:     	str	xzr, [x22, #0x60]
100975e48:     	str	x8, [sp, #0xa0]
100975e4c:     	ldur	q0, [x29, #-0xa0]
100975e50:     	str	q0, [sp, #0x90]
100975e54:     	b	0x100976040 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xc64>
100975e58:     	ldur	x8, [x22, #0x60]
100975e5c:     	stur	x8, [x29, #-0xa0]
100975e60:     	ldr	x24, [sp, #0x58]
100975e64:     	b	0x100975f50 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xb74>
100975e68:     	ldur	x8, [x22, #0x60]
100975e6c:     	stur	x8, [x29, #-0xa0]
100975e70:     	b	0x100975f50 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xb74>
100975e74:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
100975e78:     	ldr	x1, [x8, #0xd8]
100975e7c:     	bl	0x100969890 <_GET_STRING_DICT_VALUE>
100975e80:     	mov	x23, x0
100975e84:     	b	0x100975eb0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xad4>
100975e88:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
100975e8c:     	add	x23, x23, #0xda0
100975e90:     	ldr	x1, [x23, #0x338]
100975e94:     	ldr	x2, [x1, #0x18]
100975e98:     	mov	x0, x26
100975e9c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100975ea0:     	str	x0, [x23]
100975ea4:     	tbnz	x0, #0x3f, 0x100975eb4 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xad8>
100975ea8:     	add	x8, x21, x0, lsl #4
100975eac:     	ldr	x23, [x8, #0x8]
100975eb0:     	cbnz	x23, 0x1009755bc <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1e0>
100975eb4:     	sub	x1, x29, #0xa0
100975eb8:     	sub	x2, x29, #0x80
100975ebc:     	mov	x0, x22
100975ec0:     	bl	0x1024a7dd0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog.cold.1>
100975ec4:     	tbz	w0, #0x0, 0x100975ee8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xb0c>
100975ec8:     	mov	x26, #0x0               ; =0
100975ecc:     	mov	x27, #0x0               ; =0
100975ed0:     	mov	x28, #0x0               ; =0
100975ed4:     	mov	w1, #0x7f               ; =127
100975ed8:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
100975edc:     	ldur	x21, [x29, #-0x90]
100975ee0:     	cbnz	x21, 0x1009758c0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x4e4>
100975ee4:     	b	0x100975840 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x464>
100975ee8:     	ldur	x23, [x29, #-0x80]
100975eec:     	b	0x1009755bc <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1e0>
100975ef0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100975ef4:     	add	x0, x0, #0x9c7
100975ef8:     	mov	x1, x23
100975efc:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100975f00:     	mov	x0, x22
100975f04:     	bl	0x10096d784 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100975f08:     	tbz	w0, #0x0, 0x100975f44 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xb68>
100975f0c:     	ldr	x9, [sp, #0x50]
100975f10:     	ldr	x8, [x9]
100975f14:     	add	x8, x8, #0x1
100975f18:     	str	x8, [x9]
100975f1c:     	ldr	x8, [x23]
100975f20:     	subs	x8, x8, #0x1
100975f24:     	str	x8, [x23]
100975f28:     	b.eq	0x100976068 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xc8c>
100975f2c:     	ldr	x8, [x9]
100975f30:     	subs	x8, x8, #0x1
100975f34:     	str	x8, [x9]
100975f38:     	b.eq	0x10097608c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xcb0>
100975f3c:     	cbnz	x28, 0x1009760a4 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xcc8>
100975f40:     	b	0x1009760ec <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xd10>
100975f44:     	ldur	x8, [x22, #0x60]
100975f48:     	stur	x8, [x29, #-0xa0]
100975f4c:     	mov	x27, x28
100975f50:     	ldp	x8, x9, [x22, #0x68]
100975f54:     	stur	x9, [x29, #-0x70]
100975f58:     	stp	xzr, xzr, [x22, #0x68]
100975f5c:     	stur	xzr, [x22, #0x60]
100975f60:     	stp	x8, xzr, [x29, #-0x98]
100975f64:     	ldur	q0, [x29, #-0xa0]
100975f68:     	stur	q0, [x29, #-0x80]
100975f6c:     	stp	xzr, xzr, [x29, #-0xa0]
100975f70:     	ldr	x8, [x23]
100975f74:     	subs	x8, x8, #0x1
100975f78:     	str	x8, [x23]
100975f7c:     	b.eq	0x100975ff8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xc1c>
100975f80:     	ldr	x0, [sp, #0x50]
100975f84:     	ldr	x8, [x0]
100975f88:     	subs	x8, x8, #0x1
100975f8c:     	str	x8, [x0]
100975f90:     	b.eq	0x10097601c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xc40>
100975f94:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
100975f98:     	cbz	x27, 0x100976030 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xc54>
100975f9c:     	ldr	x8, [x27]
100975fa0:     	subs	x8, x8, #0x1
100975fa4:     	str	x8, [x27]
100975fa8:     	b.ne	0x100975fbc <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xbe0>
100975fac:     	ldr	x8, [x27, #0x8]
100975fb0:     	ldr	x8, [x8, #0x30]
100975fb4:     	mov	x0, x27
100975fb8:     	blr	x8
100975fbc:     	ldur	q0, [x29, #-0x80]
100975fc0:     	str	q0, [sp, #0x90]
100975fc4:     	ldur	x8, [x29, #-0x70]
100975fc8:     	str	x8, [sp, #0xa0]
100975fcc:     	stp	xzr, xzr, [x29, #-0x98]
100975fd0:     	stur	xzr, [x29, #-0xa0]
100975fd4:     	ldr	x8, [x27]
100975fd8:     	subs	x8, x8, #0x1
100975fdc:     	str	x8, [x27]
100975fe0:     	b.ne	0x100976040 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xc64>
100975fe4:     	ldr	x8, [x27, #0x8]
100975fe8:     	ldr	x8, [x8, #0x30]
100975fec:     	mov	x0, x27
100975ff0:     	blr	x8
100975ff4:     	b	0x100976040 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xc64>
100975ff8:     	ldr	x8, [x23, #0x8]
100975ffc:     	ldr	x8, [x8, #0x30]
100976000:     	mov	x0, x23
100976004:     	blr	x8
100976008:     	ldr	x0, [sp, #0x50]
10097600c:     	ldr	x8, [x0]
100976010:     	subs	x8, x8, #0x1
100976014:     	str	x8, [x0]
100976018:     	b.ne	0x100975f94 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xbb8>
10097601c:     	ldr	x8, [x0, #0x8]
100976020:     	ldr	x8, [x8, #0x30]
100976024:     	blr	x8
100976028:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
10097602c:     	cbnz	x27, 0x100975f9c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xbc0>
100976030:     	ldur	q0, [x29, #-0x80]
100976034:     	str	q0, [sp, #0x90]
100976038:     	ldur	x8, [x29, #-0x70]
10097603c:     	str	x8, [sp, #0xa0]
100976040:     	mov	x27, #0x0               ; =0
100976044:     	mov	x28, #0x0               ; =0
100976048:     	ldr	q0, [sp, #0x90]
10097604c:     	stur	q0, [x29, #-0xa0]
100976050:     	ldr	x8, [sp, #0xa0]
100976054:     	stur	x8, [x29, #-0x90]
100976058:     	mov	w1, #0x80               ; =128
10097605c:     	mov	x21, x8
100976060:     	cbnz	x8, 0x1009758c0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x4e4>
100976064:     	b	0x100975840 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x464>
100976068:     	ldr	x8, [x23, #0x8]
10097606c:     	ldr	x8, [x8, #0x30]
100976070:     	mov	x0, x23
100976074:     	blr	x8
100976078:     	ldr	x9, [sp, #0x50]
10097607c:     	ldr	x8, [x9]
100976080:     	subs	x8, x8, #0x1
100976084:     	str	x8, [x9]
100976088:     	b.ne	0x100975f3c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xb60>
10097608c:     	ldr	x8, [x9, #0x8]
100976090:     	ldr	x8, [x8, #0x30]
100976094:     	mov	x0, x9
100976098:     	blr	x8
10097609c:     	ldr	x9, [sp, #0x50]
1009760a0:     	cbz	x28, 0x1009760ec <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xd10>
1009760a4:     	ldr	x8, [x28]
1009760a8:     	subs	x8, x8, #0x1
1009760ac:     	str	x8, [x28]
1009760b0:     	b.ne	0x1009760cc <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xcf0>
1009760b4:     	ldr	x8, [x28, #0x8]
1009760b8:     	ldr	x8, [x8, #0x30]
1009760bc:     	mov	x0, x28
1009760c0:     	blr	x8
1009760c4:     	ldr	x9, [sp, #0x50]
1009760c8:     	ldr	x8, [x28]
1009760cc:     	subs	x8, x8, #0x1
1009760d0:     	str	x8, [x28]
1009760d4:     	b.ne	0x1009760ec <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xd10>
1009760d8:     	ldr	x8, [x28, #0x8]
1009760dc:     	ldr	x8, [x8, #0x30]
1009760e0:     	mov	x0, x28
1009760e4:     	blr	x8
1009760e8:     	ldr	x9, [sp, #0x50]
1009760ec:     	ldr	x8, [sp, #0x60]
1009760f0:     	ldr	x0, [x8, #0x10]
1009760f4:     	str	x9, [x8, #0x10]
1009760f8:     	cbz	x0, 0x10097612c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xd50>
1009760fc:     	ldr	x8, [x0]
100976100:     	subs	x8, x8, #0x1
100976104:     	str	x8, [x0]
100976108:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10097610c:     	ldr	x23, [x23, #0x3a0]
100976110:     	b.ne	0x100976134 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xd58>
100976114:     	ldr	x8, [x0, #0x8]
100976118:     	ldr	x8, [x8, #0x30]
10097611c:     	blr	x8
100976120:     	ldr	x8, [sp, #0x60]
100976124:     	ldr	x9, [x8, #0x10]
100976128:     	b	0x100976134 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xd58>
10097612c:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100976130:     	ldr	x23, [x23, #0x3a0]
100976134:     	cmp	x9, x23
100976138:     	b.eq	0x1009761b4 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xdd8>
10097613c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100976140:     	ldr	x8, [x8, #0x380]
100976144:     	cmp	x9, x8
100976148:     	b.eq	0x1009764ac <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x10d0>
10097614c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100976150:     	ldr	x8, [x8, #0x388]
100976154:     	cmp	x9, x8
100976158:     	b.eq	0x1009764ac <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x10d0>
10097615c:     	mov	x0, x9
100976160:     	ldr	x8, [x9, #0x8]
100976164:     	ldr	x9, [x8, #0x60]
100976168:     	cbz	x9, 0x100976180 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xda4>
10097616c:     	ldr	x9, [x9, #0x48]
100976170:     	cbz	x9, 0x100976180 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xda4>
100976174:     	blr	x9
100976178:     	sxtw	x0, w0
10097617c:     	b	0x1009761ac <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xdd0>
100976180:     	ldr	x9, [x8, #0x70]
100976184:     	cbz	x9, 0x100976198 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xdbc>
100976188:     	ldr	x9, [x9]
10097618c:     	cbz	x9, 0x100976198 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xdbc>
100976190:     	blr	x9
100976194:     	b	0x1009761ac <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xdd0>
100976198:     	ldr	x8, [x8, #0x68]
10097619c:     	cbz	x8, 0x1009761b4 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xdd8>
1009761a0:     	ldr	x8, [x8]
1009761a4:     	cbz	x8, 0x1009761b4 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xdd8>
1009761a8:     	blr	x8
1009761ac:     	cmp	x0, #0x0
1009761b0:     	b.le	0x1009763dc <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1000>
1009761b4:     	ldr	x2, [x21, #0x160]
1009761b8:     	mov	x0, x22
1009761bc:     	mov	x1, x24
1009761c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009761c4:     	cbz	x0, 0x1009763a4 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xfc8>
1009761c8:     	mov	x24, x0
1009761cc:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
1009761d0:     	ldr	x21, [x8, #0xf0]
1009761d4:     	mov	x0, x22
1009761d8:     	mov	x1, #0x0                ; =0
1009761dc:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1009761e0:     	mov	x23, x0
1009761e4:     	mov	w8, #0x81               ; =129
1009761e8:     	str	w8, [x25, #0x28]
1009761ec:     	stp	x21, x0, [x29, #-0x80]
1009761f0:     	sub	x2, x29, #0x80
1009761f4:     	mov	x0, x22
1009761f8:     	mov	x1, x24
1009761fc:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100976200:     	mov	x27, x0
100976204:     	ldr	x8, [x24]
100976208:     	subs	x8, x8, #0x1
10097620c:     	str	x8, [x24]
100976210:     	b.eq	0x100976230 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xe54>
100976214:     	ldr	x8, [x23]
100976218:     	subs	x8, x8, #0x1
10097621c:     	str	x8, [x23]
100976220:     	b.eq	0x100976250 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xe74>
100976224:     	ldr	x24, [sp, #0x58]
100976228:     	cbz	x27, 0x1009763e4 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1008>
10097622c:     	b	0x100976268 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xe8c>
100976230:     	ldr	x8, [x24, #0x8]
100976234:     	ldr	x8, [x8, #0x30]
100976238:     	mov	x0, x24
10097623c:     	blr	x8
100976240:     	ldr	x8, [x23]
100976244:     	subs	x8, x8, #0x1
100976248:     	str	x8, [x23]
10097624c:     	b.ne	0x100976224 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xe48>
100976250:     	ldr	x8, [x23, #0x8]
100976254:     	ldr	x8, [x8, #0x30]
100976258:     	mov	x0, x23
10097625c:     	blr	x8
100976260:     	ldr	x24, [sp, #0x58]
100976264:     	cbz	x27, 0x1009763e4 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1008>
100976268:     	mov	x0, x27
10097626c:     	bl	0x1024a773c <_MAKE_ITERATOR>
100976270:     	mov	x23, x0
100976274:     	ldr	x8, [x27]
100976278:     	subs	x8, x8, #0x1
10097627c:     	str	x8, [x27]
100976280:     	b.ne	0x100976294 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xeb8>
100976284:     	ldr	x8, [x27, #0x8]
100976288:     	ldr	x8, [x8, #0x30]
10097628c:     	mov	x0, x27
100976290:     	blr	x8
100976294:     	cbz	x23, 0x1009763a4 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xfc8>
100976298:     	mov	x0, x23
10097629c:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
1009762a0:     	ldp	x10, x9, [sp, #0x60]
1009762a4:     	stp	x0, x10, [x29, #-0x80]
1009762a8:     	ldr	x8, [x10]
1009762ac:     	add	x8, x8, #0x1
1009762b0:     	str	x8, [x10]
1009762b4:     	stur	x9, [x29, #-0x70]
1009762b8:     	ldr	x8, [x9]
1009762bc:     	add	x8, x8, #0x1
1009762c0:     	str	x8, [x9]
1009762c4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1009762c8:     	ldr	x1, [x8, #0xba0]
1009762cc:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009762d0:     	add	x8, x8, #0xcc8
1009762d4:     	ldr	x2, [x8, #0x228]
1009762d8:     	ldr	x3, [x8, #0x4c0]
1009762dc:     	ldr	x4, [x8]
1009762e0:     	adrp	x0, 0x100976000 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xc24>
1009762e4:     	add	x0, x0, #0xd54
1009762e8:     	sub	x5, x29, #0x80
1009762ec:     	mov	w6, #0x3                ; =3
1009762f0:     	mov	w7, #0x478              ; =1144
1009762f4:     	bl	0x102405f44 <_Nuitka_Generator_New>
1009762f8:     	mov	x24, x0
1009762fc:     	ldr	x8, [x23]
100976300:     	subs	x8, x8, #0x1
100976304:     	str	x8, [x23]
100976308:     	b.ne	0x10097631c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xf40>
10097630c:     	ldr	x8, [x23, #0x8]
100976310:     	ldr	x8, [x8, #0x30]
100976314:     	mov	x0, x23
100976318:     	blr	x8
10097631c:     	mov	x0, x22
100976320:     	mov	x1, x24
100976324:     	bl	0x10256facc <_BUILTIN_ANY>
100976328:     	mov	x23, x0
10097632c:     	ldr	x8, [x24]
100976330:     	subs	x8, x8, #0x1
100976334:     	str	x8, [x24]
100976338:     	b.ne	0x10097634c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xf70>
10097633c:     	ldr	x8, [x24, #0x8]
100976340:     	ldr	x8, [x8, #0x30]
100976344:     	mov	x0, x24
100976348:     	blr	x8
10097634c:     	cbz	x23, 0x1009763a4 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xfc8>
100976350:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100976354:     	ldr	x8, [x8, #0x3a0]
100976358:     	cmp	x23, x8
10097635c:     	b.eq	0x100976490 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x10b4>
100976360:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100976364:     	ldr	x8, [x8, #0x380]
100976368:     	cmp	x23, x8
10097636c:     	b.eq	0x100976428 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x104c>
100976370:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100976374:     	ldr	x8, [x8, #0x388]
100976378:     	cmp	x23, x8
10097637c:     	b.eq	0x100976428 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x104c>
100976380:     	ldr	x8, [x23, #0x8]
100976384:     	ldr	x9, [x8, #0x60]
100976388:     	cbz	x9, 0x10097644c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1070>
10097638c:     	ldr	x9, [x9, #0x48]
100976390:     	cbz	x9, 0x10097644c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1070>
100976394:     	mov	x0, x23
100976398:     	blr	x9
10097639c:     	sxtw	x0, w0
1009763a0:     	b	0x100976484 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x10a8>
1009763a4:     	mov	x27, #0x0               ; =0
1009763a8:     	mov	x28, #0x0               ; =0
1009763ac:     	ldr	q0, [x22, #0x60]
1009763b0:     	stur	q0, [x29, #-0xa0]
1009763b4:     	ldr	x8, [x22, #0x70]
1009763b8:     	stur	x8, [x29, #-0x90]
1009763bc:     	stp	xzr, xzr, [x22, #0x68]
1009763c0:     	stur	xzr, [x22, #0x60]
1009763c4:     	mov	w1, #0x81               ; =129
1009763c8:     	ldr	x24, [sp, #0x58]
1009763cc:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
1009763d0:     	mov	x21, x8
1009763d4:     	cbnz	x8, 0x1009758c0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x4e4>
1009763d8:     	b	0x100975840 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x464>
1009763dc:     	cbz	x0, 0x1009764ac <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x10d0>
1009763e0:     	mov	x27, #0x0               ; =0
1009763e4:     	mov	x28, #0x0               ; =0
1009763e8:     	ldr	q0, [x22, #0x60]
1009763ec:     	stur	q0, [x29, #-0xa0]
1009763f0:     	ldr	x8, [x22, #0x70]
1009763f4:     	stur	x8, [x29, #-0x90]
1009763f8:     	stp	xzr, xzr, [x22, #0x68]
1009763fc:     	stur	xzr, [x22, #0x60]
100976400:     	mov	w1, #0x81               ; =129
100976404:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
100976408:     	mov	x21, x8
10097640c:     	cbnz	x8, 0x1009758c0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x4e4>
100976410:     	b	0x100975840 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x464>
100976414:     	str	xzr, [x22, #0x90]
100976418:     	mov	x0, x22
10097641c:     	bl	0x10096dd04 <_SET_CURRENT_EXCEPTION_TYPE0>
100976420:     	ldr	x8, [x22, #0x60]
100976424:     	b	0x100975e5c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0xa80>
100976428:     	ldr	x8, [x23]
10097642c:     	subs	x8, x8, #0x1
100976430:     	str	x8, [x23]
100976434:     	b.ne	0x100976670 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1294>
100976438:     	ldr	x8, [x23, #0x8]
10097643c:     	ldr	x8, [x8, #0x30]
100976440:     	mov	x0, x23
100976444:     	blr	x8
100976448:     	b	0x100976670 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1294>
10097644c:     	ldr	x9, [x8, #0x70]
100976450:     	cbz	x9, 0x10097646c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1090>
100976454:     	ldr	x9, [x9]
100976458:     	cbz	x9, 0x10097646c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1090>
10097645c:     	mov	x0, x23
100976460:     	blr	x9
100976464:     	b	0x100976484 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x10a8>
100976468:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10097646c:     	ldr	x8, [x8, #0x68]
100976470:     	cbz	x8, 0x100976490 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x10b4>
100976474:     	ldr	x8, [x8]
100976478:     	cbz	x8, 0x100976490 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x10b4>
10097647c:     	mov	x0, x23
100976480:     	blr	x8
100976484:     	cmp	x0, #0x0
100976488:     	cset	w21, gt
10097648c:     	b	0x100976494 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x10b8>
100976490:     	mov	w21, #0x1               ; =1
100976494:     	ldr	x8, [x23]
100976498:     	subs	x8, x8, #0x1
10097649c:     	str	x8, [x23]
1009764a0:     	b.eq	0x100976658 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x127c>
1009764a4:     	ldr	x24, [sp, #0x58]
1009764a8:     	cbz	w21, 0x100976670 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1294>
1009764ac:     	mov	x27, #0x0               ; =0
1009764b0:     	mov	x28, #0x0               ; =0
1009764b4:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009764b8:     	ldr	x23, [x23, #0x388]
1009764bc:     	ldr	x8, [x23]
1009764c0:     	add	x8, x8, #0x1
1009764c4:     	str	x8, [x23]
1009764c8:     	ldr	x8, [x22, #0x38]
1009764cc:     	ldr	x9, [x8, #0x8]
1009764d0:     	ldp	x22, x9, [x9, #0x28]
1009764d4:     	str	x9, [x8, #0x8]
1009764d8:     	mov	w8, #-0x1               ; =-1
1009764dc:     	str	w8, [x22, #0x40]
1009764e0:     	ldr	x0, [x22, #0x10]
1009764e4:     	ldp	x21, x25, [sp, #0x60]
1009764e8:     	cbz	x0, 0x10097650c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1130>
1009764ec:     	str	xzr, [x22, #0x10]
1009764f0:     	ldr	x8, [x0]
1009764f4:     	subs	x8, x8, #0x1
1009764f8:     	str	x8, [x0]
1009764fc:     	b.ne	0x10097650c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1130>
100976500:     	ldr	x8, [x0, #0x8]
100976504:     	ldr	x8, [x8, #0x30]
100976508:     	blr	x8
10097650c:     	ldr	x8, [x22]
100976510:     	subs	x8, x8, #0x1
100976514:     	str	x8, [x22]
100976518:     	b.eq	0x100976558 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x117c>
10097651c:     	str	xzr, [x22, #0x88]
100976520:     	ldr	x8, [x25]
100976524:     	subs	x8, x8, #0x1
100976528:     	str	x8, [x25]
10097652c:     	b.eq	0x10097657c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x11a0>
100976530:     	ldr	x8, [x26]
100976534:     	subs	x8, x8, #0x1
100976538:     	str	x8, [x26]
10097653c:     	b.eq	0x10097659c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x11c0>
100976540:     	ldr	x8, [x21]
100976544:     	subs	x8, x8, #0x1
100976548:     	str	x8, [x21]
10097654c:     	b.eq	0x1009765bc <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x11e0>
100976550:     	cbnz	x28, 0x1009765d0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x11f4>
100976554:     	b	0x1009765f0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1214>
100976558:     	ldr	x8, [x22, #0x8]
10097655c:     	ldr	x8, [x8, #0x30]
100976560:     	mov	x0, x22
100976564:     	blr	x8
100976568:     	str	xzr, [x22, #0x88]
10097656c:     	ldr	x8, [x25]
100976570:     	subs	x8, x8, #0x1
100976574:     	str	x8, [x25]
100976578:     	b.ne	0x100976530 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1154>
10097657c:     	ldr	x8, [x25, #0x8]
100976580:     	ldr	x8, [x8, #0x30]
100976584:     	mov	x0, x25
100976588:     	blr	x8
10097658c:     	ldr	x8, [x26]
100976590:     	subs	x8, x8, #0x1
100976594:     	str	x8, [x26]
100976598:     	b.ne	0x100976540 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1164>
10097659c:     	ldr	x8, [x26, #0x8]
1009765a0:     	ldr	x8, [x8, #0x30]
1009765a4:     	mov	x0, x26
1009765a8:     	blr	x8
1009765ac:     	ldr	x8, [x21]
1009765b0:     	subs	x8, x8, #0x1
1009765b4:     	str	x8, [x21]
1009765b8:     	b.ne	0x100976550 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1174>
1009765bc:     	ldr	x8, [x21, #0x8]
1009765c0:     	ldr	x8, [x8, #0x30]
1009765c4:     	mov	x0, x21
1009765c8:     	blr	x8
1009765cc:     	cbz	x28, 0x1009765f0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1214>
1009765d0:     	ldr	x8, [x28]
1009765d4:     	subs	x8, x8, #0x1
1009765d8:     	str	x8, [x28]
1009765dc:     	b.ne	0x1009765f0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1214>
1009765e0:     	ldr	x8, [x28, #0x8]
1009765e4:     	ldr	x8, [x8, #0x30]
1009765e8:     	mov	x0, x28
1009765ec:     	blr	x8
1009765f0:     	cbz	x27, 0x100976614 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1238>
1009765f4:     	ldr	x8, [x27]
1009765f8:     	subs	x8, x8, #0x1
1009765fc:     	str	x8, [x27]
100976600:     	b.ne	0x100976614 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1238>
100976604:     	ldr	x8, [x27, #0x8]
100976608:     	ldr	x8, [x8, #0x30]
10097660c:     	mov	x0, x27
100976610:     	blr	x8
100976614:     	ldr	x8, [x24]
100976618:     	subs	x8, x8, #0x1
10097661c:     	str	x8, [x24]
100976620:     	b.ne	0x100976634 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1258>
100976624:     	ldr	x8, [x24, #0x8]
100976628:     	ldr	x8, [x8, #0x30]
10097662c:     	mov	x0, x24
100976630:     	blr	x8
100976634:     	ldr	x8, [x20]
100976638:     	subs	x8, x8, #0x1
10097663c:     	str	x8, [x20]
100976640:     	b.ne	0x100975b24 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x748>
100976644:     	ldr	x8, [x20, #0x8]
100976648:     	ldr	x8, [x8, #0x30]
10097664c:     	mov	x0, x20
100976650:     	blr	x8
100976654:     	b	0x100975b24 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x748>
100976658:     	ldr	x8, [x23, #0x8]
10097665c:     	ldr	x8, [x8, #0x30]
100976660:     	mov	x0, x23
100976664:     	blr	x8
100976668:     	ldr	x24, [sp, #0x58]
10097666c:     	tbnz	w21, #0x0, 0x1009764ac <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x10d0>
100976670:     	ldr	x8, [sp, #0x68]
100976674:     	ldr	x1, [x8, #0x10]
100976678:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
10097667c:     	ldr	x2, [x8, #0xf8]
100976680:     	mov	x0, x22
100976684:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100976688:     	str	x0, [sp, #0x50]
10097668c:     	cbz	x0, 0x100976a04 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1628>
100976690:     	adrp	x21, 0x10260c000 <__MergedGlobals.94+0x358>
100976694:     	add	x21, x21, #0x100
100976698:     	ldp	x23, x24, [x21]
10097669c:     	mov	w0, #0x4                ; =4
1009766a0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1009766a4:     	mov	x27, x0
1009766a8:     	mov	x1, x23
1009766ac:     	mov	x2, x24
1009766b0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1009766b4:     	ldr	x1, [x21, #0x10]
1009766b8:     	mov	x24, x27
1009766bc:     	mov	x0, x27
1009766c0:     	mov	x2, x19
1009766c4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1009766c8:     	ldr	x8, [sp, #0x68]
1009766cc:     	ldr	x1, [x8, #0x10]
1009766d0:     	ldp	x8, x2, [x21, #0x18]
1009766d4:     	str	x8, [sp, #0x48]
1009766d8:     	mov	x0, x22
1009766dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009766e0:     	cbz	x0, 0x100976964 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1588>
1009766e4:     	mov	x23, x0
1009766e8:     	bl	0x100974a58 <_module_var_accessor_backend$services$custom_provider_image_catalog$json>
1009766ec:     	cbz	x0, 0x100976c98 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x18bc>
1009766f0:     	mov	x1, x0
1009766f4:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
1009766f8:     	ldr	x2, [x8, #0x70]
1009766fc:     	mov	x0, x22
100976700:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100976704:     	cbz	x0, 0x1009768e0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1504>
100976708:     	mov	x27, x0
10097670c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100976710:     	ldr	x2, [x8, #0xf38]
100976714:     	mov	x0, x22
100976718:     	mov	x1, x20
10097671c:     	bl	0x10096d89c <_LOOKUP_SUBSCRIPT>
100976720:     	cbz	x0, 0x100976854 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1478>
100976724:     	mov	x28, x0
100976728:     	mov	w8, #0x85               ; =133
10097672c:     	str	w8, [x25, #0x28]
100976730:     	stur	x0, [x29, #-0x80]
100976734:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100976738:     	add	x8, x8, #0xdb0
10097673c:     	ldr	x9, [x8]
100976740:     	ldr	x4, [x8, #0x378]
100976744:     	sub	x2, x29, #0x80
100976748:     	add	x3, x9, #0x18
10097674c:     	mov	x0, x22
100976750:     	mov	x1, x27
100976754:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100976758:     	mov	x21, x0
10097675c:     	ldr	x8, [x27]
100976760:     	subs	x8, x8, #0x1
100976764:     	str	x8, [x27]
100976768:     	b.eq	0x1009768ac <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x14d0>
10097676c:     	ldr	x8, [x28]
100976770:     	subs	x8, x8, #0x1
100976774:     	str	x8, [x28]
100976778:     	b.eq	0x1009768cc <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x14f0>
10097677c:     	cbz	x21, 0x1009768e0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1504>
100976780:     	mov	w8, #0x85               ; =133
100976784:     	str	w8, [x25, #0x28]
100976788:     	mov	x0, x22
10097678c:     	mov	x1, x23
100976790:     	mov	x2, x21
100976794:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100976798:     	mov	x27, x0
10097679c:     	ldr	x8, [x23]
1009767a0:     	subs	x8, x8, #0x1
1009767a4:     	str	x8, [x23]
1009767a8:     	b.eq	0x100976930 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1554>
1009767ac:     	ldr	x8, [x21]
1009767b0:     	subs	x8, x8, #0x1
1009767b4:     	str	x8, [x21]
1009767b8:     	b.eq	0x100976950 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1574>
1009767bc:     	cbz	x27, 0x100976964 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1588>
1009767c0:     	mov	x0, x24
1009767c4:     	ldr	x1, [sp, #0x48]
1009767c8:     	mov	x2, x27
1009767cc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1009767d0:     	ldr	x8, [x27]
1009767d4:     	subs	x8, x8, #0x1
1009767d8:     	str	x8, [x27]
1009767dc:     	b.ne	0x1009767f0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1414>
1009767e0:     	ldr	x8, [x27, #0x8]
1009767e4:     	ldr	x8, [x8, #0x30]
1009767e8:     	mov	x0, x27
1009767ec:     	blr	x8
1009767f0:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
1009767f4:     	add	x8, x8, #0x130
1009767f8:     	ldp	x1, x2, [x8]
1009767fc:     	mov	x0, x24
100976800:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100976804:     	mov	w8, #0x83               ; =131
100976808:     	str	w8, [x25, #0x28]
10097680c:     	ldp	x21, x8, [sp, #0x50]
100976810:     	stp	x8, x26, [x29, #-0x80]
100976814:     	stur	x24, [x29, #-0x70]
100976818:     	sub	x2, x29, #0x80
10097681c:     	mov	x0, x22
100976820:     	mov	x1, x21
100976824:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100976828:     	mov	x27, x0
10097682c:     	ldr	x8, [x21]
100976830:     	subs	x8, x8, #0x1
100976834:     	str	x8, [x21]
100976838:     	b.eq	0x1009769d0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x15f4>
10097683c:     	ldr	x8, [x24]
100976840:     	subs	x8, x8, #0x1
100976844:     	str	x8, [x24]
100976848:     	b.eq	0x1009769f0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1614>
10097684c:     	cbz	x27, 0x100976a04 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1628>
100976850:     	b	0x100976a5c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1680>
100976854:     	ldr	q0, [x22, #0x60]
100976858:     	stur	q0, [x29, #-0xa0]
10097685c:     	ldr	x8, [x22, #0x70]
100976860:     	stur	x8, [x29, #-0x90]
100976864:     	stp	xzr, xzr, [x22, #0x68]
100976868:     	stur	xzr, [x22, #0x60]
10097686c:     	ldr	x8, [x23]
100976870:     	subs	x8, x8, #0x1
100976874:     	str	x8, [x23]
100976878:     	b.ne	0x10097688c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x14b0>
10097687c:     	ldr	x8, [x23, #0x8]
100976880:     	ldr	x8, [x8, #0x30]
100976884:     	mov	x0, x23
100976888:     	blr	x8
10097688c:     	ldr	x8, [x27]
100976890:     	subs	x8, x8, #0x1
100976894:     	str	x8, [x27]
100976898:     	b.ne	0x10097697c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x15a0>
10097689c:     	ldr	x8, [x27, #0x8]
1009768a0:     	ldr	x8, [x8, #0x30]
1009768a4:     	mov	x0, x27
1009768a8:     	b	0x100976914 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1538>
1009768ac:     	ldr	x8, [x27, #0x8]
1009768b0:     	ldr	x8, [x8, #0x30]
1009768b4:     	mov	x0, x27
1009768b8:     	blr	x8
1009768bc:     	ldr	x8, [x28]
1009768c0:     	subs	x8, x8, #0x1
1009768c4:     	str	x8, [x28]
1009768c8:     	b.ne	0x10097677c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x13a0>
1009768cc:     	ldr	x8, [x28, #0x8]
1009768d0:     	ldr	x8, [x8, #0x30]
1009768d4:     	mov	x0, x28
1009768d8:     	blr	x8
1009768dc:     	cbnz	x21, 0x100976780 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x13a4>
1009768e0:     	ldr	q0, [x22, #0x60]
1009768e4:     	stur	q0, [x29, #-0xa0]
1009768e8:     	ldr	x8, [x22, #0x70]
1009768ec:     	stur	x8, [x29, #-0x90]
1009768f0:     	stp	xzr, xzr, [x22, #0x68]
1009768f4:     	stur	xzr, [x22, #0x60]
1009768f8:     	ldr	x8, [x23]
1009768fc:     	subs	x8, x8, #0x1
100976900:     	str	x8, [x23]
100976904:     	b.ne	0x10097697c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x15a0>
100976908:     	ldr	x8, [x23, #0x8]
10097690c:     	ldr	x8, [x8, #0x30]
100976910:     	mov	x0, x23
100976914:     	blr	x8
100976918:     	ldr	x9, [sp, #0x50]
10097691c:     	ldr	x8, [x9]
100976920:     	subs	x8, x8, #0x1
100976924:     	str	x8, [x9]
100976928:     	b.ne	0x1009769a0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x15c4>
10097692c:     	b	0x100976990 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x15b4>
100976930:     	ldr	x8, [x23, #0x8]
100976934:     	ldr	x8, [x8, #0x30]
100976938:     	mov	x0, x23
10097693c:     	blr	x8
100976940:     	ldr	x8, [x21]
100976944:     	subs	x8, x8, #0x1
100976948:     	str	x8, [x21]
10097694c:     	b.ne	0x1009767bc <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x13e0>
100976950:     	ldr	x8, [x21, #0x8]
100976954:     	ldr	x8, [x8, #0x30]
100976958:     	mov	x0, x21
10097695c:     	blr	x8
100976960:     	cbnz	x27, 0x1009767c0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x13e4>
100976964:     	ldr	q0, [x22, #0x60]
100976968:     	stur	q0, [x29, #-0xa0]
10097696c:     	ldr	x8, [x22, #0x70]
100976970:     	stur	x8, [x29, #-0x90]
100976974:     	stp	xzr, xzr, [x22, #0x68]
100976978:     	stur	xzr, [x22, #0x60]
10097697c:     	ldr	x9, [sp, #0x50]
100976980:     	ldr	x8, [x9]
100976984:     	subs	x8, x8, #0x1
100976988:     	str	x8, [x9]
10097698c:     	b.ne	0x1009769a0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x15c4>
100976990:     	ldr	x0, [sp, #0x50]
100976994:     	ldr	x8, [x0, #0x8]
100976998:     	ldr	x8, [x8, #0x30]
10097699c:     	blr	x8
1009769a0:     	ldr	x8, [x24]
1009769a4:     	subs	x8, x8, #0x1
1009769a8:     	str	x8, [x24]
1009769ac:     	b.eq	0x1009769b8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x15dc>
1009769b0:     	mov	w1, #0x85               ; =133
1009769b4:     	b	0x100976a20 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1644>
1009769b8:     	ldr	x8, [x24, #0x8]
1009769bc:     	ldr	x8, [x8, #0x30]
1009769c0:     	mov	x0, x24
1009769c4:     	blr	x8
1009769c8:     	mov	w1, #0x85               ; =133
1009769cc:     	b	0x100976a20 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1644>
1009769d0:     	ldr	x0, [sp, #0x50]
1009769d4:     	ldr	x8, [x0, #0x8]
1009769d8:     	ldr	x8, [x8, #0x30]
1009769dc:     	blr	x8
1009769e0:     	ldr	x8, [x24]
1009769e4:     	subs	x8, x8, #0x1
1009769e8:     	str	x8, [x24]
1009769ec:     	b.ne	0x10097684c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1470>
1009769f0:     	ldr	x8, [x24, #0x8]
1009769f4:     	ldr	x8, [x8, #0x30]
1009769f8:     	mov	x0, x24
1009769fc:     	blr	x8
100976a00:     	cbnz	x27, 0x100976a5c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1680>
100976a04:     	ldr	q0, [x22, #0x60]
100976a08:     	stur	q0, [x29, #-0xa0]
100976a0c:     	ldr	x8, [x22, #0x70]
100976a10:     	stur	x8, [x29, #-0x90]
100976a14:     	stp	xzr, xzr, [x22, #0x68]
100976a18:     	stur	xzr, [x22, #0x60]
100976a1c:     	mov	w1, #0x83               ; =131
100976a20:     	ldur	q0, [x29, #-0xa0]
100976a24:     	str	q0, [sp, #0x90]
100976a28:     	ldur	x8, [x29, #-0x90]
100976a2c:     	str	x8, [sp, #0xa0]
100976a30:     	mov	x27, #0x0               ; =0
100976a34:     	mov	x28, #0x0               ; =0
100976a38:     	ldr	q0, [sp, #0x90]
100976a3c:     	stur	q0, [x29, #-0xa0]
100976a40:     	ldr	x8, [sp, #0xa0]
100976a44:     	stur	x8, [x29, #-0x90]
100976a48:     	ldr	x24, [sp, #0x58]
100976a4c:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
100976a50:     	mov	x21, x8
100976a54:     	cbnz	x8, 0x1009758c0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x4e4>
100976a58:     	b	0x100975840 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x464>
100976a5c:     	mov	x0, x27
100976a60:     	bl	0x1024a783c <_MAKE_UNPACK_ITERATOR>
100976a64:     	mov	x23, x0
100976a68:     	ldr	x8, [x27]
100976a6c:     	subs	x8, x8, #0x1
100976a70:     	str	x8, [x27]
100976a74:     	b.ne	0x100976a88 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x16ac>
100976a78:     	ldr	x8, [x27, #0x8]
100976a7c:     	ldr	x8, [x8, #0x30]
100976a80:     	mov	x0, x27
100976a84:     	blr	x8
100976a88:     	cbz	x23, 0x100976a04 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1628>
100976a8c:     	sub	x1, x29, #0xa0
100976a90:     	mov	x0, x22
100976a94:     	mov	x2, x23
100976a98:     	mov	w3, #0x0                ; =0
100976a9c:     	bl	0x100970644 <_UNPACK_NEXT>
100976aa0:     	mov	x28, x0
100976aa4:     	cbz	x0, 0x100976bf4 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1818>
100976aa8:     	sub	x1, x29, #0xa0
100976aac:     	mov	x0, x22
100976ab0:     	mov	x2, x23
100976ab4:     	mov	w3, #0x1                ; =1
100976ab8:     	bl	0x100970644 <_UNPACK_NEXT>
100976abc:     	mov	x27, x0
100976ac0:     	cbz	x0, 0x100976bf8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x181c>
100976ac4:     	sub	x1, x29, #0xa0
100976ac8:     	mov	x0, x22
100976acc:     	mov	x2, x23
100976ad0:     	bl	0x1009706ac <_UNPACK_ITERATOR_CHECK>
100976ad4:     	tbz	w0, #0x0, 0x100976bf8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x181c>
100976ad8:     	ldr	x8, [x23]
100976adc:     	subs	x8, x8, #0x1
100976ae0:     	str	x8, [x23]
100976ae4:     	b.eq	0x100976cc0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x18e4>
100976ae8:     	ldr	x8, [x28]
100976aec:     	cbz	x8, 0x100976cd8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x18fc>
100976af0:     	ldr	x8, [x27]
100976af4:     	cbz	x8, 0x100976cf0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1914>
100976af8:     	adrp	x21, 0x10260c000 <__MergedGlobals.94+0x358>
100976afc:     	add	x21, x21, #0x110
100976b00:     	ldr	x24, [x21, #0x30]
100976b04:     	mov	w0, #0x4                ; =4
100976b08:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100976b0c:     	mov	x23, x0
100976b10:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100976b14:     	ldr	x2, [x2, #0x3a0]
100976b18:     	mov	x1, x24
100976b1c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100976b20:     	ldr	x1, [x21, #0x38]
100976b24:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100976b28:     	ldr	x2, [x2, #0x380]
100976b2c:     	mov	x0, x23
100976b30:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100976b34:     	ldr	x1, [x21, #0x40]
100976b38:     	mov	x0, x23
100976b3c:     	mov	x2, x28
100976b40:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100976b44:     	ldp	x8, x1, [x21, #0x48]
100976b48:     	str	x8, [sp, #0x48]
100976b4c:     	mov	x0, x22
100976b50:     	bl	0x10240e0dc <_DICT_COPY>
100976b54:     	str	x0, [sp, #0x50]
100976b58:     	mov	x0, x22
100976b5c:     	mov	w1, #0x3                ; =3
100976b60:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100976b64:     	mov	x24, x0
100976b68:     	ldr	x8, [sp, #0x50]
100976b6c:     	str	x8, [x0, #0x18]
100976b70:     	ldr	x8, [x21]
100976b74:     	str	x8, [sp, #0x50]
100976b78:     	mov	w0, #0x1                ; =1
100976b7c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100976b80:     	mov	x21, x0
100976b84:     	ldr	x1, [sp, #0x50]
100976b88:     	mov	x2, x19
100976b8c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100976b90:     	str	x21, [x24, #0x20]
100976b94:     	ldr	x8, [x27]
100976b98:     	add	x8, x8, #0x1
100976b9c:     	str	x8, [x27]
100976ba0:     	str	x27, [x24, #0x28]
100976ba4:     	stur	x24, [x29, #-0x80]
100976ba8:     	sub	x1, x29, #0x80
100976bac:     	mov	x0, x22
100976bb0:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
100976bb4:     	cbz	x0, 0x100976d04 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1928>
100976bb8:     	mov	x24, x0
100976bbc:     	mov	x0, x23
100976bc0:     	ldr	x1, [sp, #0x48]
100976bc4:     	mov	x2, x24
100976bc8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100976bcc:     	ldr	x8, [x24]
100976bd0:     	subs	x8, x8, #0x1
100976bd4:     	str	x8, [x24]
100976bd8:     	b.ne	0x100976bec <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1810>
100976bdc:     	ldr	x8, [x24, #0x8]
100976be0:     	ldr	x8, [x8, #0x30]
100976be4:     	mov	x0, x24
100976be8:     	blr	x8
100976bec:     	ldr	x24, [sp, #0x58]
100976bf0:     	b	0x1009764c8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x10ec>
100976bf4:     	mov	x27, #0x0               ; =0
100976bf8:     	ldur	q0, [x29, #-0xa0]
100976bfc:     	stur	q0, [x29, #-0x80]
100976c00:     	ldur	x8, [x29, #-0x90]
100976c04:     	stur	x8, [x29, #-0x70]
100976c08:     	stp	xzr, xzr, [x29, #-0x98]
100976c0c:     	stur	xzr, [x29, #-0xa0]
100976c10:     	ldr	x8, [x23]
100976c14:     	subs	x8, x8, #0x1
100976c18:     	str	x8, [x23]
100976c1c:     	b.ne	0x100976c30 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1854>
100976c20:     	ldr	x8, [x23, #0x8]
100976c24:     	ldr	x8, [x8, #0x30]
100976c28:     	mov	x0, x23
100976c2c:     	blr	x8
100976c30:     	ldur	q0, [x29, #-0x80]
100976c34:     	str	q0, [sp, #0x90]
100976c38:     	ldur	x8, [x29, #-0x70]
100976c3c:     	str	x8, [sp, #0xa0]
100976c40:     	stp	xzr, xzr, [x29, #-0x98]
100976c44:     	stur	xzr, [x29, #-0xa0]
100976c48:     	cbz	x28, 0x100976c6c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1890>
100976c4c:     	ldr	x8, [x28]
100976c50:     	subs	x8, x8, #0x1
100976c54:     	str	x8, [x28]
100976c58:     	b.ne	0x100976c6c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1890>
100976c5c:     	ldr	x8, [x28, #0x8]
100976c60:     	ldr	x8, [x8, #0x30]
100976c64:     	mov	x0, x28
100976c68:     	blr	x8
100976c6c:     	cbz	x27, 0x100976c90 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x18b4>
100976c70:     	ldr	x8, [x27]
100976c74:     	subs	x8, x8, #0x1
100976c78:     	str	x8, [x27]
100976c7c:     	b.ne	0x100976c90 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x18b4>
100976c80:     	ldr	x8, [x27, #0x8]
100976c84:     	ldr	x8, [x8, #0x30]
100976c88:     	mov	x0, x27
100976c8c:     	blr	x8
100976c90:     	mov	w1, #0x83               ; =131
100976c94:     	b	0x100976a30 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1654>
100976c98:     	sub	x1, x29, #0xa0
100976c9c:     	mov	x0, x22
100976ca0:     	mov	x2, x23
100976ca4:     	bl	0x1024a7e70 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog.cold.2>
100976ca8:     	ldr	x9, [sp, #0x50]
100976cac:     	ldr	x8, [x9]
100976cb0:     	subs	x8, x8, #0x1
100976cb4:     	str	x8, [x9]
100976cb8:     	b.ne	0x1009769a0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x15c4>
100976cbc:     	b	0x100976990 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x15b4>
100976cc0:     	ldr	x8, [x23, #0x8]
100976cc4:     	ldr	x8, [x8, #0x30]
100976cc8:     	mov	x0, x23
100976ccc:     	blr	x8
100976cd0:     	ldr	x8, [x28]
100976cd4:     	cbnz	x8, 0x100976af0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1714>
100976cd8:     	ldr	x8, [x28, #0x8]
100976cdc:     	ldr	x8, [x8, #0x30]
100976ce0:     	mov	x0, x28
100976ce4:     	blr	x8
100976ce8:     	ldr	x8, [x27]
100976cec:     	cbnz	x8, 0x100976af8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x171c>
100976cf0:     	ldr	x8, [x27, #0x8]
100976cf4:     	ldr	x8, [x8, #0x30]
100976cf8:     	mov	x0, x27
100976cfc:     	blr	x8
100976d00:     	b	0x100976af8 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x171c>
100976d04:     	ldr	q0, [x22, #0x60]
100976d08:     	stur	q0, [x29, #-0xa0]
100976d0c:     	ldr	x8, [x22, #0x70]
100976d10:     	stur	x8, [x29, #-0x90]
100976d14:     	stp	xzr, xzr, [x22, #0x68]
100976d18:     	stur	xzr, [x22, #0x60]
100976d1c:     	ldr	x8, [x23]
100976d20:     	subs	x8, x8, #0x1
100976d24:     	str	x8, [x23]
100976d28:     	b.ne	0x100976d3c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x1960>
100976d2c:     	ldr	x8, [x23, #0x8]
100976d30:     	ldr	x8, [x8, #0x30]
100976d34:     	mov	x0, x23
100976d38:     	blr	x8
100976d3c:     	mov	w1, #0x89               ; =137
100976d40:     	ldr	x24, [sp, #0x58]
100976d44:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
100976d48:     	ldur	x21, [x29, #-0x90]
100976d4c:     	cbnz	x21, 0x1009758c0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x4e4>
100976d50:     	b	0x100975840 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog+0x464>

00000001024a7a94 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models.cold.1>:
1024a7a94:     	sub	sp, sp, #0x50
1024a7a98:     	stp	x24, x23, [sp, #0x10]
1024a7a9c:     	stp	x22, x21, [sp, #0x20]
1024a7aa0:     	stp	x20, x19, [sp, #0x30]
1024a7aa4:     	stp	x29, x30, [sp, #0x40]
1024a7aa8:     	add	x29, sp, #0x40
1024a7aac:     	bl	0x100977830 <_OUTLINED_FUNCTION_13>
1024a7ab0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024a7ab4:     	add	x8, x8, #0x390
1024a7ab8:     	ldr	x22, [x8]
1024a7abc:     	adrp	x24, 0x10260b000 <__MergedGlobals.147+0xe18>
1024a7ac0:     	ldr	x23, [x24, #0xe00]
1024a7ac4:     	ldr	x2, [x23, #0x18]
1024a7ac8:     	cmn	x2, #0x1
1024a7acc:     	b.ne	0x1024a7ae4 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models.cold.1+0x50>
1024a7ad0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a7ad4:     	ldr	x8, [x8, #0x2c0]
1024a7ad8:     	ldr	x8, [x8, #0x78]
1024a7adc:     	bl	0x100977848 <_OUTLINED_FUNCTION_15>
1024a7ae0:     	mov	x2, x0
1024a7ae4:     	ldr	x8, [x22, #0x20]
1024a7ae8:     	ldrb	w8, [x8, #0xa]
1024a7aec:     	cbz	w8, 0x1024a7b28 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models.cold.1+0x94>
1024a7af0:     	bl	0x100977748 <_OUTLINED_FUNCTION_2>
1024a7af4:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024a7af8:     	ldr	x8, [sp, #0x8]
1024a7afc:     	cbz	x8, 0x1024a7b14 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models.cold.1+0x80>
1024a7b00:     	ldr	x8, [x8]
1024a7b04:     	str	x8, [x21]
1024a7b08:     	cbz	x8, 0x1024a7b14 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models.cold.1+0x80>
1024a7b0c:     	mov	w0, #0x0                ; =0
1024a7b10:     	b	0x1024a7b20 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models.cold.1+0x8c>
1024a7b14:     	ldr	x2, [x24, #0xe00]
1024a7b18:     	bl	0x100977768 <_OUTLINED_FUNCTION_4>
1024a7b1c:     	mov	w0, #0x1                ; =1
1024a7b20:     	ldp	x29, x30, [sp, #0x40]
1024a7b24:     	b	0x100977734 <_OUTLINED_FUNCTION_1>
1024a7b28:     	bl	0x100977748 <_OUTLINED_FUNCTION_2>
1024a7b2c:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024a7b30:     	b	0x1024a7af8 <_impl_backend$services$custom_provider_image_catalog$$$function__5_documented_image_models.cold.1+0x64>

00000001024a7b34 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities.cold.1>:
1024a7b34:     	sub	sp, sp, #0x40
1024a7b38:     	stp	x22, x21, [sp, #0x10]
1024a7b3c:     	stp	x20, x19, [sp, #0x20]
1024a7b40:     	stp	x29, x30, [sp, #0x30]
1024a7b44:     	add	x29, sp, #0x30
1024a7b48:     	mov	x19, x2
1024a7b4c:     	mov	x20, x1
1024a7b50:     	bl	0x100977820 <_OUTLINED_FUNCTION_12>
1024a7b54:     	cbz	x0, 0x1024a7b70 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities.cold.1+0x3c>
1024a7b58:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a7b5c:     	ldr	x8, [x8, #0x198]
1024a7b60:     	ldr	x1, [x8]
1024a7b64:     	bl	0x10096dcc4 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024a7b68:     	cbz	w0, 0x1024a7ba4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities.cold.1+0x70>
1024a7b6c:     	bl	0x100977840 <_OUTLINED_FUNCTION_14>
1024a7b70:     	mov	w8, #0x1                ; =1
1024a7b74:     	mov	w9, #0x2                ; =2
1024a7b78:     	stp	x9, x8, [sp]
1024a7b7c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024a7b80:     	add	x0, x0, #0xa98
1024a7b84:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024a7b88:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a7b8c:     	ldr	x8, [x8, #0x1e8]
1024a7b90:     	ldr	x8, [x8]
1024a7b94:     	bl	0x1009777ac <_OUTLINED_FUNCTION_7>
1024a7b98:     	stp	x8, x0, [x20]
1024a7b9c:     	str	xzr, [x20, #0x10]
1024a7ba0:     	b	0x1024a7ba8 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities.cold.1+0x74>
1024a7ba4:     	bl	0x1009777e8 <_OUTLINED_FUNCTION_10>
1024a7ba8:     	str	xzr, [x19]
1024a7bac:     	ldp	x29, x30, [sp, #0x30]
1024a7bb0:     	b	0x100977724 <_OUTLINED_FUNCTION_0>

00000001024a7bb4 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities.cold.2>:
1024a7bb4:     	sub	sp, sp, #0x40
1024a7bb8:     	stp	x22, x21, [sp, #0x10]
1024a7bbc:     	stp	x20, x19, [sp, #0x20]
1024a7bc0:     	stp	x29, x30, [sp, #0x30]
1024a7bc4:     	add	x29, sp, #0x30
1024a7bc8:     	mov	x19, x2
1024a7bcc:     	mov	x20, x1
1024a7bd0:     	bl	0x100977820 <_OUTLINED_FUNCTION_12>
1024a7bd4:     	cbz	x0, 0x1024a7bf0 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities.cold.2+0x3c>
1024a7bd8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a7bdc:     	ldr	x8, [x8, #0x198]
1024a7be0:     	ldr	x1, [x8]
1024a7be4:     	bl	0x10096dcc4 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024a7be8:     	cbz	w0, 0x1024a7c20 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities.cold.2+0x6c>
1024a7bec:     	bl	0x100977840 <_OUTLINED_FUNCTION_14>
1024a7bf0:     	mov	w8, #0x2                ; =2
1024a7bf4:     	stp	x8, xzr, [sp]
1024a7bf8:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024a7bfc:     	add	x0, x0, #0xa98
1024a7c00:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024a7c04:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a7c08:     	ldr	x8, [x8, #0x1e8]
1024a7c0c:     	ldr	x8, [x8]
1024a7c10:     	bl	0x1009777ac <_OUTLINED_FUNCTION_7>
1024a7c14:     	stp	x8, x0, [x20]
1024a7c18:     	str	xzr, [x20, #0x10]
1024a7c1c:     	b	0x1024a7c24 <_impl_backend$services$custom_provider_image_catalog$$$function__6_image_capabilities.cold.2+0x70>
1024a7c20:     	bl	0x1009777e8 <_OUTLINED_FUNCTION_10>
1024a7c24:     	str	xzr, [x19]
1024a7c28:     	ldp	x29, x30, [sp, #0x30]
1024a7c2c:     	b	0x100977724 <_OUTLINED_FUNCTION_0>

00000001024a7d30 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles.cold.1>:
1024a7d30:     	sub	sp, sp, #0x50
1024a7d34:     	stp	x24, x23, [sp, #0x10]
1024a7d38:     	stp	x22, x21, [sp, #0x20]
1024a7d3c:     	stp	x20, x19, [sp, #0x30]
1024a7d40:     	stp	x29, x30, [sp, #0x40]
1024a7d44:     	add	x29, sp, #0x40
1024a7d48:     	bl	0x100977830 <_OUTLINED_FUNCTION_13>
1024a7d4c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024a7d50:     	add	x8, x8, #0x390
1024a7d54:     	ldr	x22, [x8]
1024a7d58:     	adrp	x24, 0x10260b000 <__MergedGlobals.147+0xe18>
1024a7d5c:     	ldr	x23, [x24, #0xf10]
1024a7d60:     	ldr	x2, [x23, #0x18]
1024a7d64:     	cmn	x2, #0x1
1024a7d68:     	b.ne	0x1024a7d80 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles.cold.1+0x50>
1024a7d6c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a7d70:     	ldr	x8, [x8, #0x2c0]
1024a7d74:     	ldr	x8, [x8, #0x78]
1024a7d78:     	bl	0x100977848 <_OUTLINED_FUNCTION_15>
1024a7d7c:     	mov	x2, x0
1024a7d80:     	ldr	x8, [x22, #0x20]
1024a7d84:     	ldrb	w8, [x8, #0xa]
1024a7d88:     	cbz	w8, 0x1024a7dc4 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles.cold.1+0x94>
1024a7d8c:     	bl	0x100977748 <_OUTLINED_FUNCTION_2>
1024a7d90:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024a7d94:     	ldr	x8, [sp, #0x8]
1024a7d98:     	cbz	x8, 0x1024a7db0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles.cold.1+0x80>
1024a7d9c:     	ldr	x8, [x8]
1024a7da0:     	str	x8, [x21]
1024a7da4:     	cbz	x8, 0x1024a7db0 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles.cold.1+0x80>
1024a7da8:     	mov	w0, #0x0                ; =0
1024a7dac:     	b	0x1024a7dbc <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles.cold.1+0x8c>
1024a7db0:     	ldr	x2, [x24, #0xf10]
1024a7db4:     	bl	0x100977768 <_OUTLINED_FUNCTION_4>
1024a7db8:     	mov	w0, #0x1                ; =1
1024a7dbc:     	ldp	x29, x30, [sp, #0x40]
1024a7dc0:     	b	0x100977734 <_OUTLINED_FUNCTION_1>
1024a7dc4:     	bl	0x100977748 <_OUTLINED_FUNCTION_2>
1024a7dc8:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024a7dcc:     	b	0x1024a7d94 <_impl_backend$services$custom_provider_image_catalog$$$function__7_image_profiles.cold.1+0x64>

00000001024a7dd0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog.cold.1>:
1024a7dd0:     	sub	sp, sp, #0x50
1024a7dd4:     	stp	x24, x23, [sp, #0x10]
1024a7dd8:     	stp	x22, x21, [sp, #0x20]
1024a7ddc:     	stp	x20, x19, [sp, #0x30]
1024a7de0:     	stp	x29, x30, [sp, #0x40]
1024a7de4:     	add	x29, sp, #0x40
1024a7de8:     	bl	0x100977830 <_OUTLINED_FUNCTION_13>
1024a7dec:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024a7df0:     	add	x8, x8, #0x390
1024a7df4:     	ldr	x22, [x8]
1024a7df8:     	adrp	x24, 0x10260c000 <__MergedGlobals.94+0x358>
1024a7dfc:     	ldr	x23, [x24, #0xd8]
1024a7e00:     	ldr	x2, [x23, #0x18]
1024a7e04:     	cmn	x2, #0x1
1024a7e08:     	b.ne	0x1024a7e20 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog.cold.1+0x50>
1024a7e0c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a7e10:     	ldr	x8, [x8, #0x2c0]
1024a7e14:     	ldr	x8, [x8, #0x78]
1024a7e18:     	bl	0x100977848 <_OUTLINED_FUNCTION_15>
1024a7e1c:     	mov	x2, x0
1024a7e20:     	ldr	x8, [x22, #0x20]
1024a7e24:     	ldrb	w8, [x8, #0xa]
1024a7e28:     	cbz	w8, 0x1024a7e64 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog.cold.1+0x94>
1024a7e2c:     	bl	0x100977748 <_OUTLINED_FUNCTION_2>
1024a7e30:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024a7e34:     	ldr	x8, [sp, #0x8]
1024a7e38:     	cbz	x8, 0x1024a7e50 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog.cold.1+0x80>
1024a7e3c:     	ldr	x8, [x8]
1024a7e40:     	str	x8, [x21]
1024a7e44:     	cbz	x8, 0x1024a7e50 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog.cold.1+0x80>
1024a7e48:     	mov	w0, #0x0                ; =0
1024a7e4c:     	b	0x1024a7e5c <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog.cold.1+0x8c>
1024a7e50:     	ldr	x2, [x24, #0xd8]
1024a7e54:     	bl	0x100977768 <_OUTLINED_FUNCTION_4>
1024a7e58:     	mov	w0, #0x1                ; =1
1024a7e5c:     	ldp	x29, x30, [sp, #0x40]
1024a7e60:     	b	0x100977734 <_OUTLINED_FUNCTION_1>
1024a7e64:     	bl	0x100977748 <_OUTLINED_FUNCTION_2>
1024a7e68:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024a7e6c:     	b	0x1024a7e34 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog.cold.1+0x64>

00000001024a7e70 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog.cold.2>:
1024a7e70:     	stp	x20, x19, [sp, #-0x20]!
1024a7e74:     	stp	x29, x30, [sp, #0x10]
1024a7e78:     	add	x29, sp, #0x10
1024a7e7c:     	mov	x19, x2
1024a7e80:     	adrp	x8, 0x10260c000 <__MergedGlobals.94+0x358>
1024a7e84:     	ldr	x2, [x8, #0x60]
1024a7e88:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1024a7e8c:     	ldr	x8, [x19]
1024a7e90:     	subs	x8, x8, #0x1
1024a7e94:     	str	x8, [x19]
1024a7e98:     	b.ne	0x1024a7ea0 <_impl_backend$services$custom_provider_image_catalog$$$function__8_compile_image_catalog.cold.2+0x30>
1024a7e9c:     	bl	0x100977758 <_OUTLINED_FUNCTION_3>
1024a7ea0:     	ldp	x29, x30, [sp, #0x10]
1024a7ea4:     	ldp	x20, x19, [sp], #0x20
1024a7ea8:     	ret

