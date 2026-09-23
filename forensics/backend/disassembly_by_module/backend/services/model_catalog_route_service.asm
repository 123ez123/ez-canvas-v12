; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.model_catalog_route_service
; NOT original source code.

0000000100cbe38c <_impl_backend$services$model_catalog_route_service$$$function__1___init__>:
100cbe38c:     	sub	sp, sp, #0x70
100cbe390:     	stp	x26, x25, [sp, #0x20]
100cbe394:     	stp	x24, x23, [sp, #0x30]
100cbe398:     	stp	x22, x21, [sp, #0x40]
100cbe39c:     	stp	x20, x19, [sp, #0x50]
100cbe3a0:     	stp	x29, x30, [sp, #0x60]
100cbe3a4:     	add	x29, sp, #0x60
100cbe3a8:     	mov	x21, x0
100cbe3ac:     	ldp	x20, x19, [x2]
100cbe3b0:     	adrp	x25, 0x10261b000 <__MergedGlobals.220+0x128>
100cbe3b4:     	ldr	x22, [x25, #0x4c0]
100cbe3b8:     	cbz	x22, 0x100cbe3f8 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x6c>
100cbe3bc:     	ldr	x8, [x22]
100cbe3c0:     	cmp	x8, #0x2
100cbe3c4:     	b.lt	0x100cbe3d4 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x48>
100cbe3c8:     	sub	x8, x8, #0x1
100cbe3cc:     	str	x8, [x22]
100cbe3d0:     	b	0x100cbe3f8 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x6c>
100cbe3d4:     	ldr	x9, [x22, #0x10]
100cbe3d8:     	cbz	x9, 0x100cbe420 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x94>
100cbe3dc:     	subs	x8, x8, #0x1
100cbe3e0:     	str	x8, [x22]
100cbe3e4:     	b.ne	0x100cbe3f8 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x6c>
100cbe3e8:     	ldr	x8, [x22, #0x8]
100cbe3ec:     	ldr	x8, [x8, #0x30]
100cbe3f0:     	mov	x0, x22
100cbe3f4:     	blr	x8
100cbe3f8:     	adrp	x23, 0x10261b000 <__MergedGlobals.220+0x128>
100cbe3fc:     	add	x23, x23, #0x488
100cbe400:     	ldr	x1, [x23]
100cbe404:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cbe408:     	ldr	x2, [x8, #0xcf0]
100cbe40c:     	mov	x0, x21
100cbe410:     	mov	w3, #0x10               ; =16
100cbe414:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cbe418:     	mov	x22, x0
100cbe41c:     	str	x0, [x23, #0x38]
100cbe420:     	ldr	x9, [x21, #0x38]
100cbe424:     	add	x10, x22, #0x58
100cbe428:     	ldr	x8, [x9, #0x8]
100cbe42c:     	str	x8, [x22, #0x88]
100cbe430:     	str	x10, [x9, #0x8]
100cbe434:     	cbz	x8, 0x100cbe480 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0xf4>
100cbe438:     	ldrb	w9, [x8, #0x45]
100cbe43c:     	cmp	w9, #0x1
100cbe440:     	b.eq	0x100cbe460 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0xd4>
100cbe444:     	ldr	x9, [x8, #0x38]
100cbe448:     	ldr	x10, [x8, #0x20]
100cbe44c:     	ldrsw	x11, [x10, #0xa8]
100cbe450:     	add	x10, x10, x11, lsl #1
100cbe454:     	add	x10, x10, #0xb8
100cbe458:     	cmp	x9, x10
100cbe45c:     	b.lo	0x100cbe480 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0xf4>
100cbe460:     	ldr	x9, [x22, #0x80]
100cbe464:     	cbz	x9, 0x100cbe480 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0xf4>
100cbe468:     	ldr	x8, [x8, #0x28]
100cbe46c:     	str	x8, [x9, #0x10]
100cbe470:     	cbz	x8, 0x100cbe480 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0xf4>
100cbe474:     	ldr	x9, [x8]
100cbe478:     	add	x9, x9, #0x1
100cbe47c:     	str	x9, [x8]
100cbe480:     	str	wzr, [x22, #0x40]
100cbe484:     	ldr	x8, [x22]
100cbe488:     	add	x8, x8, #0x1
100cbe48c:     	str	x8, [x22]
100cbe490:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cbe494:     	ldr	x2, [x8, #0x500]
100cbe498:     	mov	x0, x21
100cbe49c:     	mov	x1, x20
100cbe4a0:     	mov	x3, x19
100cbe4a4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100cbe4a8:     	cbz	w0, 0x100cbe554 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x1c8>
100cbe4ac:     	ldr	x8, [x21, #0x38]
100cbe4b0:     	ldr	x9, [x8, #0x8]
100cbe4b4:     	ldp	x21, x9, [x9, #0x28]
100cbe4b8:     	str	x9, [x8, #0x8]
100cbe4bc:     	mov	w8, #-0x1               ; =-1
100cbe4c0:     	str	w8, [x21, #0x40]
100cbe4c4:     	ldr	x0, [x21, #0x10]
100cbe4c8:     	cbz	x0, 0x100cbe4e0 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x154>
100cbe4cc:     	str	xzr, [x21, #0x10]
100cbe4d0:     	ldr	x8, [x0]
100cbe4d4:     	subs	x8, x8, #0x1
100cbe4d8:     	str	x8, [x0]
100cbe4dc:     	b.eq	0x100cbe5bc <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x230>
100cbe4e0:     	ldr	x8, [x21]
100cbe4e4:     	subs	x8, x8, #0x1
100cbe4e8:     	str	x8, [x21]
100cbe4ec:     	b.ne	0x100cbe500 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x174>
100cbe4f0:     	ldr	x8, [x21, #0x8]
100cbe4f4:     	ldr	x8, [x8, #0x30]
100cbe4f8:     	mov	x0, x21
100cbe4fc:     	blr	x8
100cbe500:     	str	xzr, [x21, #0x88]
100cbe504:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbe508:     	ldr	x8, [x8, #0x388]
100cbe50c:     	ldr	x9, [x8]
100cbe510:     	add	x9, x9, #0x1
100cbe514:     	str	x9, [x8]
100cbe518:     	ldr	x8, [x20]
100cbe51c:     	subs	x8, x8, #0x1
100cbe520:     	str	x8, [x20]
100cbe524:     	b.ne	0x100cbe538 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x1ac>
100cbe528:     	ldr	x8, [x20, #0x8]
100cbe52c:     	ldr	x8, [x8, #0x30]
100cbe530:     	mov	x0, x20
100cbe534:     	blr	x8
100cbe538:     	ldr	x8, [x19]
100cbe53c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbe540:     	ldr	x0, [x0, #0x388]
100cbe544:     	subs	x8, x8, #0x1
100cbe548:     	str	x8, [x19]
100cbe54c:     	b.ne	0x100cbe79c <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x410>
100cbe550:     	b	0x100cbe784 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x3f8>
100cbe554:     	ldr	q0, [x21, #0x60]
100cbe558:     	str	q0, [sp, #0x10]
100cbe55c:     	ldr	x24, [x21, #0x70]
100cbe560:     	stp	xzr, xzr, [x21, #0x68]
100cbe564:     	str	xzr, [x21, #0x60]
100cbe568:     	cbz	x24, 0x100cbe5a8 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x21c>
100cbe56c:     	ldr	x8, [x24, #0x18]
100cbe570:     	cmp	x8, x22
100cbe574:     	b.eq	0x100cbe5dc <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x250>
100cbe578:     	mov	x0, x22
100cbe57c:     	mov	w1, #0xd                ; =13
100cbe580:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cbe584:     	mov	x23, x0
100cbe588:     	str	x24, [x0, #0x10]
100cbe58c:     	ldr	x8, [x24]
100cbe590:     	cbnz	x8, 0x100cbe5e0 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x254>
100cbe594:     	ldr	x8, [x24, #0x8]
100cbe598:     	ldr	x8, [x8, #0x30]
100cbe59c:     	mov	x0, x24
100cbe5a0:     	blr	x8
100cbe5a4:     	b	0x100cbe5e0 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x254>
100cbe5a8:     	mov	x0, x22
100cbe5ac:     	mov	w1, #0xd                ; =13
100cbe5b0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cbe5b4:     	mov	x23, x0
100cbe5b8:     	b	0x100cbe5e0 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x254>
100cbe5bc:     	ldr	x8, [x0, #0x8]
100cbe5c0:     	ldr	x8, [x8, #0x30]
100cbe5c4:     	blr	x8
100cbe5c8:     	ldr	x8, [x21]
100cbe5cc:     	subs	x8, x8, #0x1
100cbe5d0:     	str	x8, [x21]
100cbe5d4:     	b.ne	0x100cbe500 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x174>
100cbe5d8:     	b	0x100cbe4f0 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x164>
100cbe5dc:     	mov	x23, x24
100cbe5e0:     	stp	x20, x19, [sp]
100cbe5e4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cbe5e8:     	add	x1, x1, #0x9e6
100cbe5ec:     	mov	x0, x22
100cbe5f0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cbe5f4:     	ldr	x0, [x25, #0x4c0]
100cbe5f8:     	cmp	x22, x0
100cbe5fc:     	b.ne	0x100cbe620 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x294>
100cbe600:     	ldr	x8, [x0]
100cbe604:     	subs	x8, x8, #0x1
100cbe608:     	str	x8, [x0]
100cbe60c:     	b.ne	0x100cbe61c <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x290>
100cbe610:     	ldr	x8, [x0, #0x8]
100cbe614:     	ldr	x8, [x8, #0x30]
100cbe618:     	blr	x8
100cbe61c:     	str	xzr, [x25, #0x4c0]
100cbe620:     	ldr	x8, [x21, #0x38]
100cbe624:     	ldr	x9, [x8, #0x8]
100cbe628:     	ldp	x22, x9, [x9, #0x28]
100cbe62c:     	str	x9, [x8, #0x8]
100cbe630:     	mov	w8, #-0x1               ; =-1
100cbe634:     	str	w8, [x22, #0x40]
100cbe638:     	ldr	x0, [x22, #0x10]
100cbe63c:     	cbz	x0, 0x100cbe654 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x2c8>
100cbe640:     	str	xzr, [x22, #0x10]
100cbe644:     	ldr	x8, [x0]
100cbe648:     	subs	x8, x8, #0x1
100cbe64c:     	str	x8, [x0]
100cbe650:     	b.eq	0x100cbe6a4 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x318>
100cbe654:     	ldr	x8, [x22]
100cbe658:     	subs	x8, x8, #0x1
100cbe65c:     	str	x8, [x22]
100cbe660:     	b.eq	0x100cbe6c0 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x334>
100cbe664:     	str	xzr, [x22, #0x88]
100cbe668:     	ldr	x8, [x20]
100cbe66c:     	subs	x8, x8, #0x1
100cbe670:     	str	x8, [x20]
100cbe674:     	b.eq	0x100cbe6e4 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x358>
100cbe678:     	ldr	x8, [x19]
100cbe67c:     	subs	x8, x8, #0x1
100cbe680:     	str	x8, [x19]
100cbe684:     	b.eq	0x100cbe704 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x378>
100cbe688:     	ldp	x0, x20, [x21, #0x60]
100cbe68c:     	ldr	x19, [x21, #0x70]
100cbe690:     	ldr	q0, [sp, #0x10]
100cbe694:     	str	q0, [x21, #0x60]
100cbe698:     	str	x23, [x21, #0x70]
100cbe69c:     	cbnz	x0, 0x100cbe72c <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x3a0>
100cbe6a0:     	b	0x100cbe748 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x3bc>
100cbe6a4:     	ldr	x8, [x0, #0x8]
100cbe6a8:     	ldr	x8, [x8, #0x30]
100cbe6ac:     	blr	x8
100cbe6b0:     	ldr	x8, [x22]
100cbe6b4:     	subs	x8, x8, #0x1
100cbe6b8:     	str	x8, [x22]
100cbe6bc:     	b.ne	0x100cbe664 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x2d8>
100cbe6c0:     	ldr	x8, [x22, #0x8]
100cbe6c4:     	ldr	x8, [x8, #0x30]
100cbe6c8:     	mov	x0, x22
100cbe6cc:     	blr	x8
100cbe6d0:     	str	xzr, [x22, #0x88]
100cbe6d4:     	ldr	x8, [x20]
100cbe6d8:     	subs	x8, x8, #0x1
100cbe6dc:     	str	x8, [x20]
100cbe6e0:     	b.ne	0x100cbe678 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x2ec>
100cbe6e4:     	ldr	x8, [x20, #0x8]
100cbe6e8:     	ldr	x8, [x8, #0x30]
100cbe6ec:     	mov	x0, x20
100cbe6f0:     	blr	x8
100cbe6f4:     	ldr	x8, [x19]
100cbe6f8:     	subs	x8, x8, #0x1
100cbe6fc:     	str	x8, [x19]
100cbe700:     	b.ne	0x100cbe688 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x2fc>
100cbe704:     	ldr	x8, [x19, #0x8]
100cbe708:     	ldr	x8, [x8, #0x30]
100cbe70c:     	mov	x0, x19
100cbe710:     	blr	x8
100cbe714:     	ldp	x0, x20, [x21, #0x60]
100cbe718:     	ldr	x19, [x21, #0x70]
100cbe71c:     	ldr	q0, [sp, #0x10]
100cbe720:     	str	q0, [x21, #0x60]
100cbe724:     	str	x23, [x21, #0x70]
100cbe728:     	cbz	x0, 0x100cbe748 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x3bc>
100cbe72c:     	ldr	x8, [x0]
100cbe730:     	subs	x8, x8, #0x1
100cbe734:     	str	x8, [x0]
100cbe738:     	b.ne	0x100cbe748 <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x3bc>
100cbe73c:     	ldr	x8, [x0, #0x8]
100cbe740:     	ldr	x8, [x8, #0x30]
100cbe744:     	blr	x8
100cbe748:     	cbz	x20, 0x100cbe76c <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x3e0>
100cbe74c:     	ldr	x8, [x20]
100cbe750:     	subs	x8, x8, #0x1
100cbe754:     	str	x8, [x20]
100cbe758:     	b.ne	0x100cbe76c <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x3e0>
100cbe75c:     	ldr	x8, [x20, #0x8]
100cbe760:     	ldr	x8, [x8, #0x30]
100cbe764:     	mov	x0, x20
100cbe768:     	blr	x8
100cbe76c:     	mov	x0, #0x0                ; =0
100cbe770:     	cbz	x19, 0x100cbe79c <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x410>
100cbe774:     	ldr	x8, [x19]
100cbe778:     	subs	x8, x8, #0x1
100cbe77c:     	str	x8, [x19]
100cbe780:     	b.ne	0x100cbe79c <_impl_backend$services$model_catalog_route_service$$$function__1___init__+0x410>
100cbe784:     	ldr	x8, [x19, #0x8]
100cbe788:     	ldr	x8, [x8, #0x30]
100cbe78c:     	mov	x20, x0
100cbe790:     	mov	x0, x19
100cbe794:     	blr	x8
100cbe798:     	mov	x0, x20
100cbe79c:     	ldp	x29, x30, [sp, #0x60]
100cbe7a0:     	ldp	x20, x19, [sp, #0x50]
100cbe7a4:     	ldp	x22, x21, [sp, #0x40]
100cbe7a8:     	ldp	x24, x23, [sp, #0x30]
100cbe7ac:     	ldp	x26, x25, [sp, #0x20]
100cbe7b0:     	add	sp, sp, #0x70
100cbe7b4:     	ret

0000000100cbe7b8 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err>:
100cbe7b8:     	sub	sp, sp, #0x80
100cbe7bc:     	stp	x28, x27, [sp, #0x20]
100cbe7c0:     	stp	x26, x25, [sp, #0x30]
100cbe7c4:     	stp	x24, x23, [sp, #0x40]
100cbe7c8:     	stp	x22, x21, [sp, #0x50]
100cbe7cc:     	stp	x20, x19, [sp, #0x60]
100cbe7d0:     	stp	x29, x30, [sp, #0x70]
100cbe7d4:     	add	x29, sp, #0x70
100cbe7d8:     	mov	x21, x0
100cbe7dc:     	ldp	x20, x19, [x2]
100cbe7e0:     	adrp	x26, 0x10261b000 <__MergedGlobals.220+0x128>
100cbe7e4:     	ldr	x22, [x26, #0x4c8]
100cbe7e8:     	cbz	x22, 0x100cbe828 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x70>
100cbe7ec:     	ldr	x8, [x22]
100cbe7f0:     	cmp	x8, #0x2
100cbe7f4:     	b.lt	0x100cbe804 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x4c>
100cbe7f8:     	sub	x8, x8, #0x1
100cbe7fc:     	str	x8, [x22]
100cbe800:     	b	0x100cbe828 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x70>
100cbe804:     	ldr	x9, [x22, #0x10]
100cbe808:     	cbz	x9, 0x100cbe850 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x98>
100cbe80c:     	subs	x8, x8, #0x1
100cbe810:     	str	x8, [x22]
100cbe814:     	b.ne	0x100cbe828 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x70>
100cbe818:     	ldr	x8, [x22, #0x8]
100cbe81c:     	ldr	x8, [x8, #0x30]
100cbe820:     	mov	x0, x22
100cbe824:     	blr	x8
100cbe828:     	adrp	x23, 0x10261b000 <__MergedGlobals.220+0x128>
100cbe82c:     	add	x23, x23, #0x4a8
100cbe830:     	ldr	x1, [x23]
100cbe834:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cbe838:     	ldr	x2, [x8, #0xcf0]
100cbe83c:     	mov	x0, x21
100cbe840:     	mov	w3, #0x10               ; =16
100cbe844:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cbe848:     	mov	x22, x0
100cbe84c:     	str	x0, [x23, #0x20]
100cbe850:     	ldr	x9, [x21, #0x38]
100cbe854:     	add	x10, x22, #0x58
100cbe858:     	ldr	x8, [x9, #0x8]
100cbe85c:     	str	x8, [x22, #0x88]
100cbe860:     	str	x10, [x9, #0x8]
100cbe864:     	cbz	x8, 0x100cbe8b0 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0xf8>
100cbe868:     	ldrb	w9, [x8, #0x45]
100cbe86c:     	cmp	w9, #0x1
100cbe870:     	b.eq	0x100cbe890 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0xd8>
100cbe874:     	ldr	x9, [x8, #0x38]
100cbe878:     	ldr	x10, [x8, #0x20]
100cbe87c:     	ldrsw	x11, [x10, #0xa8]
100cbe880:     	add	x10, x10, x11, lsl #1
100cbe884:     	add	x10, x10, #0xb8
100cbe888:     	cmp	x9, x10
100cbe88c:     	b.lo	0x100cbe8b0 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0xf8>
100cbe890:     	ldr	x9, [x22, #0x80]
100cbe894:     	cbz	x9, 0x100cbe8b0 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0xf8>
100cbe898:     	ldr	x8, [x8, #0x28]
100cbe89c:     	str	x8, [x9, #0x10]
100cbe8a0:     	cbz	x8, 0x100cbe8b0 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0xf8>
100cbe8a4:     	ldr	x9, [x8]
100cbe8a8:     	add	x9, x9, #0x1
100cbe8ac:     	str	x9, [x8]
100cbe8b0:     	str	wzr, [x22, #0x40]
100cbe8b4:     	ldr	x8, [x22]
100cbe8b8:     	add	x8, x8, #0x1
100cbe8bc:     	str	x8, [x22]
100cbe8c0:     	adrp	x27, 0x10261b000 <__MergedGlobals.220+0x128>
100cbe8c4:     	add	x27, x27, #0x508
100cbe8c8:     	ldp	x24, x25, [x27]
100cbe8cc:     	mov	w0, #0x3                ; =3
100cbe8d0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100cbe8d4:     	mov	x23, x0
100cbe8d8:     	mov	x1, x24
100cbe8dc:     	mov	x2, x25
100cbe8e0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cbe8e4:     	ldr	x25, [x27, #0x10]
100cbe8e8:     	mov	x0, x20
100cbe8ec:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100cbe8f0:     	cbz	x0, 0x100cbe934 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x17c>
100cbe8f4:     	mov	x24, x0
100cbe8f8:     	mov	x0, x23
100cbe8fc:     	mov	x1, x25
100cbe900:     	mov	x2, x24
100cbe904:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cbe908:     	ldr	x8, [x24]
100cbe90c:     	subs	x8, x8, #0x1
100cbe910:     	str	x8, [x24]
100cbe914:     	b.eq	0x100cbe93c <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x184>
100cbe918:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cbe91c:     	ldr	x24, [x8, #0x520]
100cbe920:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbe924:     	ldr	x0, [x0, #0x3a0]
100cbe928:     	cmp	x19, x0
100cbe92c:     	b.ne	0x100cbe964 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x1ac>
100cbe930:     	b	0x100cbea20 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x268>
100cbe934:     	mov	w24, #0x13              ; =19
100cbe938:     	b	0x100cbeabc <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x304>
100cbe93c:     	ldr	x8, [x24, #0x8]
100cbe940:     	ldr	x8, [x8, #0x30]
100cbe944:     	mov	x0, x24
100cbe948:     	blr	x8
100cbe94c:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cbe950:     	ldr	x24, [x8, #0x520]
100cbe954:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbe958:     	ldr	x0, [x0, #0x3a0]
100cbe95c:     	cmp	x19, x0
100cbe960:     	b.eq	0x100cbea20 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x268>
100cbe964:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbe968:     	ldr	x8, [x8, #0x380]
100cbe96c:     	cmp	x19, x8
100cbe970:     	b.eq	0x100cbea14 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x25c>
100cbe974:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbe978:     	ldr	x8, [x8, #0x388]
100cbe97c:     	cmp	x19, x8
100cbe980:     	b.eq	0x100cbea14 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x25c>
100cbe984:     	ldr	x8, [x19, #0x8]
100cbe988:     	ldr	x9, [x8, #0x60]
100cbe98c:     	cbz	x9, 0x100cbe9b4 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x1fc>
100cbe990:     	ldr	x9, [x9, #0x48]
100cbe994:     	cbz	x9, 0x100cbe9b4 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x1fc>
100cbe998:     	mov	x0, x19
100cbe99c:     	blr	x9
100cbe9a0:     	sxtw	x8, w0
100cbe9a4:     	mov	x0, x19
100cbe9a8:     	cmp	x8, #0x0
100cbe9ac:     	b.gt	0x100cbea20 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x268>
100cbe9b0:     	b	0x100cbea10 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x258>
100cbe9b4:     	ldr	x9, [x8, #0x70]
100cbe9b8:     	cbz	x9, 0x100cbe9e0 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x228>
100cbe9bc:     	ldr	x9, [x9]
100cbe9c0:     	cbz	x9, 0x100cbe9e0 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x228>
100cbe9c4:     	mov	x0, x19
100cbe9c8:     	blr	x9
100cbe9cc:     	mov	x8, x0
100cbe9d0:     	mov	x0, x19
100cbe9d4:     	cmp	x8, #0x0
100cbe9d8:     	b.gt	0x100cbea20 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x268>
100cbe9dc:     	b	0x100cbea10 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x258>
100cbe9e0:     	ldr	x8, [x8, #0x68]
100cbe9e4:     	mov	x0, x19
100cbe9e8:     	cbz	x8, 0x100cbea20 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x268>
100cbe9ec:     	ldr	x8, [x8]
100cbe9f0:     	mov	x0, x19
100cbe9f4:     	cbz	x8, 0x100cbea20 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x268>
100cbe9f8:     	mov	x0, x19
100cbe9fc:     	blr	x8
100cbea00:     	mov	x8, x0
100cbea04:     	mov	x0, x19
100cbea08:     	cmp	x8, #0x0
100cbea0c:     	b.gt	0x100cbea20 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x268>
100cbea10:     	cbnz	x8, 0x100cbeab8 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x300>
100cbea14:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cbea18:     	add	x8, x8, #0xf78
100cbea1c:     	ldr	x0, [x8, #0x48]
100cbea20:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100cbea24:     	cbz	x0, 0x100cbeab8 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x300>
100cbea28:     	mov	x25, x0
100cbea2c:     	mov	x0, x23
100cbea30:     	mov	x1, x24
100cbea34:     	mov	x2, x25
100cbea38:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cbea3c:     	ldr	x8, [x25]
100cbea40:     	subs	x8, x8, #0x1
100cbea44:     	str	x8, [x25]
100cbea48:     	b.ne	0x100cbea5c <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x2a4>
100cbea4c:     	ldr	x8, [x25, #0x8]
100cbea50:     	ldr	x8, [x8, #0x30]
100cbea54:     	mov	x0, x25
100cbea58:     	blr	x8
100cbea5c:     	ldr	x8, [x21, #0x38]
100cbea60:     	ldr	x9, [x8, #0x8]
100cbea64:     	ldp	x21, x9, [x9, #0x28]
100cbea68:     	str	x9, [x8, #0x8]
100cbea6c:     	mov	w8, #-0x1               ; =-1
100cbea70:     	str	w8, [x21, #0x40]
100cbea74:     	ldr	x0, [x21, #0x10]
100cbea78:     	cbz	x0, 0x100cbea90 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x2d8>
100cbea7c:     	str	xzr, [x21, #0x10]
100cbea80:     	ldr	x8, [x0]
100cbea84:     	subs	x8, x8, #0x1
100cbea88:     	str	x8, [x0]
100cbea8c:     	b.eq	0x100cbece4 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x52c>
100cbea90:     	ldr	x8, [x21]
100cbea94:     	subs	x8, x8, #0x1
100cbea98:     	str	x8, [x21]
100cbea9c:     	b.eq	0x100cbed00 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x548>
100cbeaa0:     	str	xzr, [x21, #0x88]
100cbeaa4:     	ldr	x8, [x20]
100cbeaa8:     	subs	x8, x8, #0x1
100cbeaac:     	str	x8, [x20]
100cbeab0:     	b.ne	0x100cbed34 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x57c>
100cbeab4:     	b	0x100cbed24 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x56c>
100cbeab8:     	mov	w24, #0x14              ; =20
100cbeabc:     	ldr	q0, [x21, #0x60]
100cbeac0:     	str	q0, [sp, #0x10]
100cbeac4:     	ldr	x25, [x21, #0x70]
100cbeac8:     	stp	xzr, xzr, [x21, #0x68]
100cbeacc:     	str	xzr, [x21, #0x60]
100cbead0:     	ldr	x8, [x23]
100cbead4:     	subs	x8, x8, #0x1
100cbead8:     	str	x8, [x23]
100cbeadc:     	b.eq	0x100cbeb20 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x368>
100cbeae0:     	cbz	x25, 0x100cbeb34 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x37c>
100cbeae4:     	ldr	x8, [x25, #0x18]
100cbeae8:     	cmp	x8, x22
100cbeaec:     	b.eq	0x100cbeb48 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x390>
100cbeaf0:     	mov	x0, x22
100cbeaf4:     	mov	x1, x24
100cbeaf8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cbeafc:     	mov	x23, x0
100cbeb00:     	str	x25, [x0, #0x10]
100cbeb04:     	ldr	x8, [x25]
100cbeb08:     	cbnz	x8, 0x100cbeb4c <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x394>
100cbeb0c:     	ldr	x8, [x25, #0x8]
100cbeb10:     	ldr	x8, [x8, #0x30]
100cbeb14:     	mov	x0, x25
100cbeb18:     	blr	x8
100cbeb1c:     	b	0x100cbeb4c <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x394>
100cbeb20:     	ldr	x8, [x23, #0x8]
100cbeb24:     	ldr	x8, [x8, #0x30]
100cbeb28:     	mov	x0, x23
100cbeb2c:     	blr	x8
100cbeb30:     	cbnz	x25, 0x100cbeae4 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x32c>
100cbeb34:     	mov	x0, x22
100cbeb38:     	mov	x1, x24
100cbeb3c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cbeb40:     	mov	x23, x0
100cbeb44:     	b	0x100cbeb4c <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x394>
100cbeb48:     	mov	x23, x25
100cbeb4c:     	stp	x20, x19, [sp]
100cbeb50:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cbeb54:     	add	x1, x1, #0x9e6
100cbeb58:     	mov	x0, x22
100cbeb5c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cbeb60:     	ldr	x0, [x26, #0x4c8]
100cbeb64:     	cmp	x22, x0
100cbeb68:     	b.ne	0x100cbeb8c <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x3d4>
100cbeb6c:     	ldr	x8, [x0]
100cbeb70:     	subs	x8, x8, #0x1
100cbeb74:     	str	x8, [x0]
100cbeb78:     	b.ne	0x100cbeb88 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x3d0>
100cbeb7c:     	ldr	x8, [x0, #0x8]
100cbeb80:     	ldr	x8, [x8, #0x30]
100cbeb84:     	blr	x8
100cbeb88:     	str	xzr, [x26, #0x4c8]
100cbeb8c:     	ldr	x8, [x21, #0x38]
100cbeb90:     	ldr	x9, [x8, #0x8]
100cbeb94:     	ldp	x22, x9, [x9, #0x28]
100cbeb98:     	str	x9, [x8, #0x8]
100cbeb9c:     	mov	w8, #-0x1               ; =-1
100cbeba0:     	str	w8, [x22, #0x40]
100cbeba4:     	ldr	x0, [x22, #0x10]
100cbeba8:     	cbz	x0, 0x100cbebc0 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x408>
100cbebac:     	str	xzr, [x22, #0x10]
100cbebb0:     	ldr	x8, [x0]
100cbebb4:     	subs	x8, x8, #0x1
100cbebb8:     	str	x8, [x0]
100cbebbc:     	b.eq	0x100cbec10 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x458>
100cbebc0:     	ldr	x8, [x22]
100cbebc4:     	subs	x8, x8, #0x1
100cbebc8:     	str	x8, [x22]
100cbebcc:     	b.eq	0x100cbec2c <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x474>
100cbebd0:     	str	xzr, [x22, #0x88]
100cbebd4:     	ldr	x8, [x20]
100cbebd8:     	subs	x8, x8, #0x1
100cbebdc:     	str	x8, [x20]
100cbebe0:     	b.eq	0x100cbec50 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x498>
100cbebe4:     	ldr	x8, [x19]
100cbebe8:     	subs	x8, x8, #0x1
100cbebec:     	str	x8, [x19]
100cbebf0:     	b.eq	0x100cbec70 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x4b8>
100cbebf4:     	ldp	x0, x20, [x21, #0x60]
100cbebf8:     	ldr	x19, [x21, #0x70]
100cbebfc:     	ldr	q0, [sp, #0x10]
100cbec00:     	str	q0, [x21, #0x60]
100cbec04:     	str	x23, [x21, #0x70]
100cbec08:     	cbnz	x0, 0x100cbec98 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x4e0>
100cbec0c:     	b	0x100cbecb4 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x4fc>
100cbec10:     	ldr	x8, [x0, #0x8]
100cbec14:     	ldr	x8, [x8, #0x30]
100cbec18:     	blr	x8
100cbec1c:     	ldr	x8, [x22]
100cbec20:     	subs	x8, x8, #0x1
100cbec24:     	str	x8, [x22]
100cbec28:     	b.ne	0x100cbebd0 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x418>
100cbec2c:     	ldr	x8, [x22, #0x8]
100cbec30:     	ldr	x8, [x8, #0x30]
100cbec34:     	mov	x0, x22
100cbec38:     	blr	x8
100cbec3c:     	str	xzr, [x22, #0x88]
100cbec40:     	ldr	x8, [x20]
100cbec44:     	subs	x8, x8, #0x1
100cbec48:     	str	x8, [x20]
100cbec4c:     	b.ne	0x100cbebe4 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x42c>
100cbec50:     	ldr	x8, [x20, #0x8]
100cbec54:     	ldr	x8, [x8, #0x30]
100cbec58:     	mov	x0, x20
100cbec5c:     	blr	x8
100cbec60:     	ldr	x8, [x19]
100cbec64:     	subs	x8, x8, #0x1
100cbec68:     	str	x8, [x19]
100cbec6c:     	b.ne	0x100cbebf4 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x43c>
100cbec70:     	ldr	x8, [x19, #0x8]
100cbec74:     	ldr	x8, [x8, #0x30]
100cbec78:     	mov	x0, x19
100cbec7c:     	blr	x8
100cbec80:     	ldp	x0, x20, [x21, #0x60]
100cbec84:     	ldr	x19, [x21, #0x70]
100cbec88:     	ldr	q0, [sp, #0x10]
100cbec8c:     	str	q0, [x21, #0x60]
100cbec90:     	str	x23, [x21, #0x70]
100cbec94:     	cbz	x0, 0x100cbecb4 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x4fc>
100cbec98:     	ldr	x8, [x0]
100cbec9c:     	subs	x8, x8, #0x1
100cbeca0:     	str	x8, [x0]
100cbeca4:     	b.ne	0x100cbecb4 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x4fc>
100cbeca8:     	ldr	x8, [x0, #0x8]
100cbecac:     	ldr	x8, [x8, #0x30]
100cbecb0:     	blr	x8
100cbecb4:     	cbz	x20, 0x100cbecd8 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x520>
100cbecb8:     	ldr	x8, [x20]
100cbecbc:     	subs	x8, x8, #0x1
100cbecc0:     	str	x8, [x20]
100cbecc4:     	b.ne	0x100cbecd8 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x520>
100cbecc8:     	ldr	x8, [x20, #0x8]
100cbeccc:     	ldr	x8, [x8, #0x30]
100cbecd0:     	mov	x0, x20
100cbecd4:     	blr	x8
100cbecd8:     	mov	x23, #0x0               ; =0
100cbecdc:     	cbnz	x19, 0x100cbed34 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x57c>
100cbece0:     	b	0x100cbed54 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x59c>
100cbece4:     	ldr	x8, [x0, #0x8]
100cbece8:     	ldr	x8, [x8, #0x30]
100cbecec:     	blr	x8
100cbecf0:     	ldr	x8, [x21]
100cbecf4:     	subs	x8, x8, #0x1
100cbecf8:     	str	x8, [x21]
100cbecfc:     	b.ne	0x100cbeaa0 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x2e8>
100cbed00:     	ldr	x8, [x21, #0x8]
100cbed04:     	ldr	x8, [x8, #0x30]
100cbed08:     	mov	x0, x21
100cbed0c:     	blr	x8
100cbed10:     	str	xzr, [x21, #0x88]
100cbed14:     	ldr	x8, [x20]
100cbed18:     	subs	x8, x8, #0x1
100cbed1c:     	str	x8, [x20]
100cbed20:     	b.ne	0x100cbed34 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x57c>
100cbed24:     	ldr	x8, [x20, #0x8]
100cbed28:     	ldr	x8, [x8, #0x30]
100cbed2c:     	mov	x0, x20
100cbed30:     	blr	x8
100cbed34:     	ldr	x8, [x19]
100cbed38:     	subs	x8, x8, #0x1
100cbed3c:     	str	x8, [x19]
100cbed40:     	b.ne	0x100cbed54 <_impl_backend$services$model_catalog_route_service$$$function__2__json_err+0x59c>
100cbed44:     	ldr	x8, [x19, #0x8]
100cbed48:     	ldr	x8, [x8, #0x30]
100cbed4c:     	mov	x0, x19
100cbed50:     	blr	x8
100cbed54:     	mov	x0, x23
100cbed58:     	ldp	x29, x30, [sp, #0x70]
100cbed5c:     	ldp	x20, x19, [sp, #0x60]
100cbed60:     	ldp	x22, x21, [sp, #0x50]
100cbed64:     	ldp	x24, x23, [sp, #0x40]
100cbed68:     	ldp	x26, x25, [sp, #0x30]
100cbed6c:     	ldp	x28, x27, [sp, #0x20]
100cbed70:     	add	sp, sp, #0x80
100cbed74:     	ret

0000000100cbee38 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value>:
100cbee38:     	sub	sp, sp, #0x100
100cbee3c:     	stp	x28, x27, [sp, #0xa0]
100cbee40:     	stp	x26, x25, [sp, #0xb0]
100cbee44:     	stp	x24, x23, [sp, #0xc0]
100cbee48:     	stp	x22, x21, [sp, #0xd0]
100cbee4c:     	stp	x20, x19, [sp, #0xe0]
100cbee50:     	stp	x29, x30, [sp, #0xf0]
100cbee54:     	add	x29, sp, #0xf0
100cbee58:     	mov	x21, x0
100cbee5c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbee60:     	ldr	x8, [x8, #0x10]
100cbee64:     	ldr	x8, [x8]
100cbee68:     	stur	x8, [x29, #-0x60]
100cbee6c:     	ldp	x27, x19, [x2]
100cbee70:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cbee74:     	ldr	x24, [x8, #0x4d0]
100cbee78:     	cbz	x24, 0x100cbeeb8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x80>
100cbee7c:     	ldr	x8, [x24]
100cbee80:     	cmp	x8, #0x2
100cbee84:     	b.lt	0x100cbee94 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x5c>
100cbee88:     	sub	x8, x8, #0x1
100cbee8c:     	str	x8, [x24]
100cbee90:     	b	0x100cbeeb8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x80>
100cbee94:     	ldr	x9, [x24, #0x10]
100cbee98:     	cbz	x9, 0x100cbeee0 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xa8>
100cbee9c:     	subs	x8, x8, #0x1
100cbeea0:     	str	x8, [x24]
100cbeea4:     	b.ne	0x100cbeeb8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x80>
100cbeea8:     	ldr	x8, [x24, #0x8]
100cbeeac:     	ldr	x8, [x8, #0x30]
100cbeeb0:     	mov	x0, x24
100cbeeb4:     	blr	x8
100cbeeb8:     	adrp	x20, 0x10261b000 <__MergedGlobals.220+0x128>
100cbeebc:     	add	x20, x20, #0x4a0
100cbeec0:     	ldr	x1, [x20]
100cbeec4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cbeec8:     	ldr	x2, [x8, #0xcf0]
100cbeecc:     	mov	x0, x21
100cbeed0:     	mov	w3, #0x38               ; =56
100cbeed4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cbeed8:     	mov	x24, x0
100cbeedc:     	str	x0, [x20, #0x30]
100cbeee0:     	ldr	x9, [x21, #0x38]
100cbeee4:     	add	x10, x24, #0x58
100cbeee8:     	ldr	x8, [x9, #0x8]
100cbeeec:     	str	x8, [x24, #0x88]
100cbeef0:     	str	x10, [x9, #0x8]
100cbeef4:     	cbz	x8, 0x100cbef40 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x108>
100cbeef8:     	ldrb	w9, [x8, #0x45]
100cbeefc:     	cmp	w9, #0x1
100cbef00:     	b.eq	0x100cbef20 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xe8>
100cbef04:     	ldr	x9, [x8, #0x38]
100cbef08:     	ldr	x10, [x8, #0x20]
100cbef0c:     	ldrsw	x11, [x10, #0xa8]
100cbef10:     	add	x10, x10, x11, lsl #1
100cbef14:     	add	x10, x10, #0xb8
100cbef18:     	cmp	x9, x10
100cbef1c:     	b.lo	0x100cbef40 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x108>
100cbef20:     	ldr	x9, [x24, #0x80]
100cbef24:     	cbz	x9, 0x100cbef40 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x108>
100cbef28:     	ldr	x8, [x8, #0x28]
100cbef2c:     	str	x8, [x9, #0x10]
100cbef30:     	cbz	x8, 0x100cbef40 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x108>
100cbef34:     	ldr	x9, [x8]
100cbef38:     	add	x9, x9, #0x1
100cbef3c:     	str	x9, [x8]
100cbef40:     	str	wzr, [x24, #0x40]
100cbef44:     	ldr	x8, [x24]
100cbef48:     	add	x8, x8, #0x1
100cbef4c:     	str	x8, [x24]
100cbef50:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cbef54:     	ldr	x2, [x8, #0x528]
100cbef58:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbef5c:     	ldr	x28, [x28, #0x388]
100cbef60:     	mov	x0, x21
100cbef64:     	mov	x1, x27
100cbef68:     	mov	x3, x28
100cbef6c:     	bl	0x10240d60c <_BUILTIN_GETATTR>
100cbef70:     	mov	x22, x0
100cbef74:     	str	x27, [sp, #0x78]
100cbef78:     	cbz	x0, 0x100cbf028 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1f0>
100cbef7c:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cbef80:     	add	x26, x26, #0xf78
100cbef84:     	cmp	x22, x28
100cbef88:     	b.eq	0x100cbf050 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x218>
100cbef8c:     	ldr	x2, [x26, #0x160]
100cbef90:     	mov	x0, x21
100cbef94:     	mov	x1, x22
100cbef98:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cbef9c:     	cbz	x0, 0x100cbf0d4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x29c>
100cbefa0:     	mov	x20, x0
100cbefa4:     	ldr	x8, [x26, #0x48]
100cbefa8:     	mov	w9, #0x1c               ; =28
100cbefac:     	str	w9, [x24, #0x28]
100cbefb0:     	stp	x19, x8, [x29, #-0x70]
100cbefb4:     	sub	x2, x29, #0x70
100cbefb8:     	mov	x0, x21
100cbefbc:     	mov	x1, x20
100cbefc0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100cbefc4:     	mov	x23, x0
100cbefc8:     	ldr	x8, [x20]
100cbefcc:     	subs	x8, x8, #0x1
100cbefd0:     	str	x8, [x20]
100cbefd4:     	b.eq	0x100cbf0e8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x2b0>
100cbefd8:     	cbz	x23, 0x100cbf0fc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x2c4>
100cbefdc:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbefe0:     	ldr	x20, [x20, #0x3a0]
100cbefe4:     	cmp	x23, x20
100cbefe8:     	b.eq	0x100cbf224 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x3ec>
100cbefec:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbeff0:     	ldr	x25, [x25, #0x380]
100cbeff4:     	cmp	x23, x25
100cbeff8:     	b.eq	0x100cbf274 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x43c>
100cbeffc:     	cmp	x23, x28
100cbf000:     	b.eq	0x100cbf274 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x43c>
100cbf004:     	ldr	x8, [x23, #0x8]
100cbf008:     	ldr	x9, [x8, #0x60]
100cbf00c:     	cbz	x9, 0x100cbf234 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x3fc>
100cbf010:     	ldr	x9, [x9, #0x48]
100cbf014:     	cbz	x9, 0x100cbf234 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x3fc>
100cbf018:     	mov	x0, x23
100cbf01c:     	blr	x9
100cbf020:     	sxtw	x0, w0
100cbf024:     	b	0x100cbf268 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x430>
100cbf028:     	mov	x26, #0x0               ; =0
100cbf02c:     	mov	x27, #0x0               ; =0
100cbf030:     	mov	x25, #0x0               ; =0
100cbf034:     	mov	x23, #0x0               ; =0
100cbf038:     	ldr	q0, [x21, #0x60]
100cbf03c:     	str	q0, [sp, #0x60]
100cbf040:     	ldr	x28, [x21, #0x70]
100cbf044:     	str	xzr, [x21, #0x70]
100cbf048:     	mov	w20, #0x19              ; =25
100cbf04c:     	b	0x100cbfcbc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xe84>
100cbf050:     	mov	x8, x26
100cbf054:     	mov	x26, #0x0               ; =0
100cbf058:     	mov	x27, #0x0               ; =0
100cbf05c:     	mov	x25, #0x0               ; =0
100cbf060:     	mov	x23, #0x0               ; =0
100cbf064:     	ldr	x20, [x8, #0x48]
100cbf068:     	ldr	x8, [x20]
100cbf06c:     	add	x8, x8, #0x1
100cbf070:     	str	x8, [x20]
100cbf074:     	ldr	x8, [x21, #0x38]
100cbf078:     	ldr	x9, [x8, #0x8]
100cbf07c:     	ldp	x21, x9, [x9, #0x28]
100cbf080:     	str	x9, [x8, #0x8]
100cbf084:     	mov	w8, #-0x1               ; =-1
100cbf088:     	str	w8, [x21, #0x40]
100cbf08c:     	ldr	x0, [x21, #0x10]
100cbf090:     	cbz	x0, 0x100cbf0a8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x270>
100cbf094:     	str	xzr, [x21, #0x10]
100cbf098:     	ldr	x8, [x0]
100cbf09c:     	subs	x8, x8, #0x1
100cbf0a0:     	str	x8, [x0]
100cbf0a4:     	b.eq	0x100cbf120 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x2e8>
100cbf0a8:     	ldr	x8, [x21]
100cbf0ac:     	subs	x8, x8, #0x1
100cbf0b0:     	str	x8, [x21]
100cbf0b4:     	b.eq	0x100cbf13c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x304>
100cbf0b8:     	str	xzr, [x21, #0x88]
100cbf0bc:     	ldr	x8, [x22]
100cbf0c0:     	subs	x8, x8, #0x1
100cbf0c4:     	str	x8, [x22]
100cbf0c8:     	b.eq	0x100cbf160 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x328>
100cbf0cc:     	cbnz	x23, 0x100cbf174 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x33c>
100cbf0d0:     	b	0x100cbf194 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x35c>
100cbf0d4:     	mov	x26, #0x0               ; =0
100cbf0d8:     	mov	x27, #0x0               ; =0
100cbf0dc:     	mov	x25, #0x0               ; =0
100cbf0e0:     	mov	x23, #0x0               ; =0
100cbf0e4:     	b	0x100cbf108 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x2d0>
100cbf0e8:     	ldr	x8, [x20, #0x8]
100cbf0ec:     	ldr	x8, [x8, #0x30]
100cbf0f0:     	mov	x0, x20
100cbf0f4:     	blr	x8
100cbf0f8:     	cbnz	x23, 0x100cbefdc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1a4>
100cbf0fc:     	mov	x26, #0x0               ; =0
100cbf100:     	mov	x27, #0x0               ; =0
100cbf104:     	mov	x25, #0x0               ; =0
100cbf108:     	ldr	q0, [x21, #0x60]
100cbf10c:     	str	q0, [sp, #0x60]
100cbf110:     	ldr	x28, [x21, #0x70]
100cbf114:     	str	xzr, [x21, #0x70]
100cbf118:     	mov	w20, #0x1c              ; =28
100cbf11c:     	b	0x100cbfcbc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xe84>
100cbf120:     	ldr	x8, [x0, #0x8]
100cbf124:     	ldr	x8, [x8, #0x30]
100cbf128:     	blr	x8
100cbf12c:     	ldr	x8, [x21]
100cbf130:     	subs	x8, x8, #0x1
100cbf134:     	str	x8, [x21]
100cbf138:     	b.ne	0x100cbf0b8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x280>
100cbf13c:     	ldr	x8, [x21, #0x8]
100cbf140:     	ldr	x8, [x8, #0x30]
100cbf144:     	mov	x0, x21
100cbf148:     	blr	x8
100cbf14c:     	str	xzr, [x21, #0x88]
100cbf150:     	ldr	x8, [x22]
100cbf154:     	subs	x8, x8, #0x1
100cbf158:     	str	x8, [x22]
100cbf15c:     	b.ne	0x100cbf0cc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x294>
100cbf160:     	ldr	x8, [x22, #0x8]
100cbf164:     	ldr	x8, [x8, #0x30]
100cbf168:     	mov	x0, x22
100cbf16c:     	blr	x8
100cbf170:     	cbz	x23, 0x100cbf194 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x35c>
100cbf174:     	ldr	x8, [x23]
100cbf178:     	subs	x8, x8, #0x1
100cbf17c:     	str	x8, [x23]
100cbf180:     	b.ne	0x100cbf194 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x35c>
100cbf184:     	ldr	x8, [x23, #0x8]
100cbf188:     	ldr	x8, [x8, #0x30]
100cbf18c:     	mov	x0, x23
100cbf190:     	blr	x8
100cbf194:     	cbz	x25, 0x100cbf1b8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x380>
100cbf198:     	ldr	x8, [x25]
100cbf19c:     	subs	x8, x8, #0x1
100cbf1a0:     	str	x8, [x25]
100cbf1a4:     	b.ne	0x100cbf1b8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x380>
100cbf1a8:     	ldr	x8, [x25, #0x8]
100cbf1ac:     	ldr	x8, [x8, #0x30]
100cbf1b0:     	mov	x0, x25
100cbf1b4:     	blr	x8
100cbf1b8:     	cbz	x27, 0x100cbf1dc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x3a4>
100cbf1bc:     	ldr	x8, [x27]
100cbf1c0:     	subs	x8, x8, #0x1
100cbf1c4:     	str	x8, [x27]
100cbf1c8:     	b.ne	0x100cbf1dc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x3a4>
100cbf1cc:     	ldr	x8, [x27, #0x8]
100cbf1d0:     	ldr	x8, [x8, #0x30]
100cbf1d4:     	mov	x0, x27
100cbf1d8:     	blr	x8
100cbf1dc:     	cbz	x26, 0x100cbf200 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x3c8>
100cbf1e0:     	ldr	x8, [x26]
100cbf1e4:     	subs	x8, x8, #0x1
100cbf1e8:     	str	x8, [x26]
100cbf1ec:     	b.ne	0x100cbf200 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x3c8>
100cbf1f0:     	ldr	x8, [x26, #0x8]
100cbf1f4:     	ldr	x8, [x8, #0x30]
100cbf1f8:     	mov	x0, x26
100cbf1fc:     	blr	x8
100cbf200:     	ldr	x0, [sp, #0x78]
100cbf204:     	ldr	x8, [x0]
100cbf208:     	subs	x8, x8, #0x1
100cbf20c:     	str	x8, [x0]
100cbf210:     	b.ne	0x100cbff80 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1148>
100cbf214:     	ldr	x8, [x0, #0x8]
100cbf218:     	ldr	x8, [x8, #0x30]
100cbf21c:     	blr	x8
100cbf220:     	b	0x100cbff80 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1148>
100cbf224:     	mov	x25, #0x0               ; =0
100cbf228:     	mov	x27, #0x0               ; =0
100cbf22c:     	mov	x26, #0x0               ; =0
100cbf230:     	b	0x100cbfc1c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xde4>
100cbf234:     	ldr	x9, [x8, #0x70]
100cbf238:     	cbz	x9, 0x100cbf250 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x418>
100cbf23c:     	ldr	x9, [x9]
100cbf240:     	cbz	x9, 0x100cbf250 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x418>
100cbf244:     	mov	x0, x23
100cbf248:     	blr	x9
100cbf24c:     	b	0x100cbf268 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x430>
100cbf250:     	ldr	x8, [x8, #0x68]
100cbf254:     	cbz	x8, 0x100cbf2b4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x47c>
100cbf258:     	ldr	x8, [x8]
100cbf25c:     	cbz	x8, 0x100cbf2b4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x47c>
100cbf260:     	mov	x0, x23
100cbf264:     	blr	x8
100cbf268:     	cmp	x0, #0x0
100cbf26c:     	b.gt	0x100cbf2b4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x47c>
100cbf270:     	cbnz	x0, 0x100cbf290 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x458>
100cbf274:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbf278:     	ldr	x1, [x1, #0x98]
100cbf27c:     	mov	x0, x22
100cbf280:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100cbf284:     	cbz	w0, 0x100cbf2b4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x47c>
100cbf288:     	cmn	w0, #0x1
100cbf28c:     	b.ne	0x100cbf304 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x4cc>
100cbf290:     	mov	x26, #0x0               ; =0
100cbf294:     	mov	x27, #0x0               ; =0
100cbf298:     	mov	x25, #0x0               ; =0
100cbf29c:     	ldr	q0, [x21, #0x60]
100cbf2a0:     	str	q0, [sp, #0x60]
100cbf2a4:     	ldr	x28, [x21, #0x70]
100cbf2a8:     	str	xzr, [x21, #0x70]
100cbf2ac:     	mov	w20, #0x1d              ; =29
100cbf2b0:     	b	0x100cbfcbc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xe84>
100cbf2b4:     	mov	x26, #0x0               ; =0
100cbf2b8:     	mov	x27, #0x0               ; =0
100cbf2bc:     	mov	x25, #0x0               ; =0
100cbf2c0:     	cmp	x23, x20
100cbf2c4:     	b.eq	0x100cbfc1c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xde4>
100cbf2c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbf2cc:     	ldr	x8, [x8, #0x380]
100cbf2d0:     	cmp	x23, x8
100cbf2d4:     	b.eq	0x100cbf388 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x550>
100cbf2d8:     	cmp	x23, x28
100cbf2dc:     	b.eq	0x100cbf388 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x550>
100cbf2e0:     	ldr	x8, [x23, #0x8]
100cbf2e4:     	ldr	x9, [x8, #0x60]
100cbf2e8:     	cbz	x9, 0x100cbf340 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x508>
100cbf2ec:     	ldr	x9, [x9, #0x48]
100cbf2f0:     	cbz	x9, 0x100cbf340 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x508>
100cbf2f4:     	mov	x0, x23
100cbf2f8:     	blr	x9
100cbf2fc:     	sxtw	x0, w0
100cbf300:     	b	0x100cbf374 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x53c>
100cbf304:     	cmp	x19, x20
100cbf308:     	b.eq	0x100cbf3dc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x5a4>
100cbf30c:     	cmp	x19, x25
100cbf310:     	b.eq	0x100cbf3d8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x5a0>
100cbf314:     	cmp	x19, x28
100cbf318:     	b.eq	0x100cbf3d8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x5a0>
100cbf31c:     	ldr	x8, [x19, #0x8]
100cbf320:     	ldr	x9, [x8, #0x60]
100cbf324:     	cbz	x9, 0x100cbf398 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x560>
100cbf328:     	ldr	x9, [x9, #0x48]
100cbf32c:     	cbz	x9, 0x100cbf398 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x560>
100cbf330:     	mov	x0, x19
100cbf334:     	blr	x9
100cbf338:     	sxtw	x0, w0
100cbf33c:     	b	0x100cbf3c8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x590>
100cbf340:     	ldr	x9, [x8, #0x70]
100cbf344:     	cbz	x9, 0x100cbf35c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x524>
100cbf348:     	ldr	x9, [x9]
100cbf34c:     	cbz	x9, 0x100cbf35c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x524>
100cbf350:     	mov	x0, x23
100cbf354:     	blr	x9
100cbf358:     	b	0x100cbf374 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x53c>
100cbf35c:     	ldr	x8, [x8, #0x68]
100cbf360:     	cbz	x8, 0x100cbf37c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x544>
100cbf364:     	ldr	x8, [x8]
100cbf368:     	cbz	x8, 0x100cbf37c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x544>
100cbf36c:     	mov	x0, x23
100cbf370:     	blr	x8
100cbf374:     	cmp	x0, #0x0
100cbf378:     	b.le	0x100cbf384 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x54c>
100cbf37c:     	mov	x20, x23
100cbf380:     	b	0x100cbfc20 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xde8>
100cbf384:     	cbnz	x0, 0x100cbfca8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xe70>
100cbf388:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cbf38c:     	add	x8, x8, #0xf78
100cbf390:     	ldr	x20, [x8, #0x48]
100cbf394:     	b	0x100cbfc20 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xde8>
100cbf398:     	ldr	x9, [x8, #0x70]
100cbf39c:     	cbz	x9, 0x100cbf3a8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x570>
100cbf3a0:     	ldr	x9, [x9]
100cbf3a4:     	cbnz	x9, 0x100cbf3c0 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x588>
100cbf3a8:     	ldr	x9, [x8, #0x68]
100cbf3ac:     	mov	x20, x19
100cbf3b0:     	cbz	x9, 0x100cbf3dc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x5a4>
100cbf3b4:     	ldr	x9, [x9]
100cbf3b8:     	mov	x20, x19
100cbf3bc:     	cbz	x9, 0x100cbf3dc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x5a4>
100cbf3c0:     	mov	x0, x19
100cbf3c4:     	blr	x9
100cbf3c8:     	mov	x20, x19
100cbf3cc:     	cmp	x0, #0x0
100cbf3d0:     	b.gt	0x100cbf3dc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x5a4>
100cbf3d4:     	cbnz	x0, 0x100cbf4e4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x6ac>
100cbf3d8:     	ldr	x20, [x26, #0x48]
100cbf3dc:     	mov	x0, x20
100cbf3e0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100cbf3e4:     	mov	x25, x0
100cbf3e8:     	cbz	x0, 0x100cbf4d8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x6a0>
100cbf3ec:     	ldr	x2, [x26, #0x1b8]
100cbf3f0:     	mov	x0, x21
100cbf3f4:     	mov	x1, x25
100cbf3f8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cbf3fc:     	mov	x20, x0
100cbf400:     	ldr	x8, [x25]
100cbf404:     	subs	x8, x8, #0x1
100cbf408:     	str	x8, [x25]
100cbf40c:     	b.ne	0x100cbf420 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x5e8>
100cbf410:     	ldr	x8, [x25, #0x8]
100cbf414:     	ldr	x8, [x8, #0x30]
100cbf418:     	mov	x0, x25
100cbf41c:     	blr	x8
100cbf420:     	cbz	x20, 0x100cbf4e4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x6ac>
100cbf424:     	mov	w8, #0x1e               ; =30
100cbf428:     	str	w8, [x24, #0x28]
100cbf42c:     	mov	x0, x21
100cbf430:     	mov	x1, x20
100cbf434:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cbf438:     	mov	x25, x0
100cbf43c:     	ldr	x8, [x20]
100cbf440:     	subs	x8, x8, #0x1
100cbf444:     	str	x8, [x20]
100cbf448:     	b.ne	0x100cbf45c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x624>
100cbf44c:     	ldr	x8, [x20, #0x8]
100cbf450:     	ldr	x8, [x8, #0x30]
100cbf454:     	mov	x0, x20
100cbf458:     	blr	x8
100cbf45c:     	cbz	x25, 0x100cbf4d8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x6a0>
100cbf460:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cbf464:     	ldr	x2, [x8, #0x530]
100cbf468:     	mov	x0, x21
100cbf46c:     	mov	x1, x22
100cbf470:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cbf474:     	mov	x26, x0
100cbf478:     	cbz	x0, 0x100cbf4bc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x684>
100cbf47c:     	mov	w8, #0x1f               ; =31
100cbf480:     	str	w8, [x24, #0x28]
100cbf484:     	mov	x0, x21
100cbf488:     	mov	x1, x26
100cbf48c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cbf490:     	mov	x20, x0
100cbf494:     	ldr	x8, [x26]
100cbf498:     	subs	x8, x8, #0x1
100cbf49c:     	str	x8, [x26]
100cbf4a0:     	b.ne	0x100cbf4b4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x67c>
100cbf4a4:     	ldr	x8, [x26, #0x8]
100cbf4a8:     	ldr	x8, [x8, #0x30]
100cbf4ac:     	mov	x0, x26
100cbf4b0:     	blr	x8
100cbf4b4:     	cbnz	x20, 0x100cbf508 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x6d0>
100cbf4b8:     	mov	x26, #0x0               ; =0
100cbf4bc:     	mov	x27, #0x0               ; =0
100cbf4c0:     	ldr	q0, [x21, #0x60]
100cbf4c4:     	str	q0, [sp, #0x60]
100cbf4c8:     	ldr	x28, [x21, #0x70]
100cbf4cc:     	str	xzr, [x21, #0x70]
100cbf4d0:     	mov	w20, #0x1f              ; =31
100cbf4d4:     	b	0x100cbfcbc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xe84>
100cbf4d8:     	mov	x26, #0x0               ; =0
100cbf4dc:     	mov	x27, #0x0               ; =0
100cbf4e0:     	b	0x100cbf4f0 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x6b8>
100cbf4e4:     	mov	x26, #0x0               ; =0
100cbf4e8:     	mov	x27, #0x0               ; =0
100cbf4ec:     	mov	x25, #0x0               ; =0
100cbf4f0:     	ldr	q0, [x21, #0x60]
100cbf4f4:     	str	q0, [sp, #0x60]
100cbf4f8:     	ldr	x28, [x21, #0x70]
100cbf4fc:     	str	xzr, [x21, #0x70]
100cbf500:     	mov	w20, #0x1e              ; =30
100cbf504:     	b	0x100cbfcbc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xe84>
100cbf508:     	mov	x0, x20
100cbf50c:     	bl	0x1024bba14 <_MAKE_ITERATOR>
100cbf510:     	mov	x9, x0
100cbf514:     	ldr	x8, [x20]
100cbf518:     	subs	x8, x8, #0x1
100cbf51c:     	str	x8, [x20]
100cbf520:     	str	x0, [sp, #0x38]
100cbf524:     	b.ne	0x100cbf53c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x704>
100cbf528:     	ldr	x8, [x20, #0x8]
100cbf52c:     	ldr	x8, [x8, #0x30]
100cbf530:     	mov	x0, x20
100cbf534:     	blr	x8
100cbf538:     	ldr	x9, [sp, #0x38]
100cbf53c:     	cbz	x9, 0x100cbf4b8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x680>
100cbf540:     	mov	x20, #0x0               ; =0
100cbf544:     	mov	x26, #0x0               ; =0
100cbf548:     	mov	x27, #0x0               ; =0
100cbf54c:     	ldr	x8, [x9, #0x8]
100cbf550:     	ldr	x8, [x8, #0xe0]
100cbf554:     	cbz	x8, 0x100cbfb9c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xd64>
100cbf558:     	mov	x0, x9
100cbf55c:     	blr	x8
100cbf560:     	cbz	x0, 0x100cbfbac <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xd74>
100cbf564:     	str	x0, [sp, #0x48]
100cbf568:     	cbz	x20, 0x100cbf590 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x758>
100cbf56c:     	ldr	x8, [x20]
100cbf570:     	subs	x8, x8, #0x1
100cbf574:     	str	x8, [x20]
100cbf578:     	b.ne	0x100cbf590 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x758>
100cbf57c:     	ldr	x8, [x20, #0x8]
100cbf580:     	ldr	x8, [x8, #0x30]
100cbf584:     	mov	x0, x20
100cbf588:     	blr	x8
100cbf58c:     	ldr	x0, [sp, #0x48]
100cbf590:     	ldr	x8, [x0, #0x8]
100cbf594:     	ldr	x8, [x8, #0xd8]
100cbf598:     	cbz	x8, 0x100cbf5cc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x794>
100cbf59c:     	blr	x8
100cbf5a0:     	cbz	x0, 0x100cc00d4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x129c>
100cbf5a4:     	mov	x20, x0
100cbf5a8:     	ldr	x1, [x0, #0x8]
100cbf5ac:     	ldr	x8, [x1, #0xe0]
100cbf5b0:     	adrp	x9, 0x1025d3000 <_module_requests$packages>
100cbf5b4:     	add	x9, x9, #0x498
100cbf5b8:     	ldr	x9, [x9]
100cbf5bc:     	cmp	x8, #0x0
100cbf5c0:     	ccmp	x9, x8, #0x4, ne
100cbf5c4:     	b.ne	0x100cbf694 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x85c>
100cbf5c8:     	b	0x100cc00cc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1294>
100cbf5cc:     	bl	0x102592d54 <dyld_stub_binder+0x102592d54>
100cbf5d0:     	cbz	w0, 0x100cbfb90 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xd58>
100cbf5d4:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbf5d8:     	ldr	x10, [x10, #0x288]
100cbf5dc:     	ldr	x8, [x10, #0xa8]
100cbf5e0:     	lsr	x9, x8, #10
100cbf5e4:     	and	x9, x9, #0x10
100cbf5e8:     	and	x8, x8, #0x10
100cbf5ec:     	add	x20, x9, x8
100cbf5f0:     	ldr	x8, [x10, #0x20]
100cbf5f4:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
100cbf5f8:     	add	x9, x9, #0x308
100cbf5fc:     	ldr	x9, [x9]
100cbf600:     	add	x1, x20, x8
100cbf604:     	mov	x0, #0x0                ; =0
100cbf608:     	blr	x9
100cbf60c:     	add	x20, x0, x20
100cbf610:     	stp	xzr, xzr, [x0]
100cbf614:     	mov	x0, x20
100cbf618:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
100cbf61c:     	adrp	x12, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbf620:     	ldr	x12, [x12, #0x288]
100cbf624:     	str	x12, [x20, #0x8]
100cbf628:     	ldrb	w8, [x12, #0xa9]
100cbf62c:     	tbz	w8, #0x1, 0x100cbf63c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x804>
100cbf630:     	ldr	x8, [x12]
100cbf634:     	add	x8, x8, #0x1
100cbf638:     	str	x8, [x12]
100cbf63c:     	mov	w8, #0x1                ; =1
100cbf640:     	str	x8, [x20]
100cbf644:     	str	xzr, [x20, #0x10]
100cbf648:     	ldr	x9, [sp, #0x48]
100cbf64c:     	ldr	x8, [x9]
100cbf650:     	add	x8, x8, #0x1
100cbf654:     	str	x8, [x9]
100cbf658:     	str	x9, [x20, #0x18]
100cbf65c:     	sub	x8, x20, #0x10
100cbf660:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbf664:     	ldr	x9, [x9, #0x358]
100cbf668:     	ldr	x9, [x9, #0x270]
100cbf66c:     	ldr	x9, [x9, #0x10]
100cbf670:     	ldr	x9, [x9, #0x2e8]
100cbf674:     	ldr	x10, [x9, #0x8]
100cbf678:     	str	x8, [x10]
100cbf67c:     	ldur	x11, [x20, #-0x8]
100cbf680:     	and	x11, x11, #0x3
100cbf684:     	orr	x10, x11, x10
100cbf688:     	stp	x9, x10, [x20, #-0x10]
100cbf68c:     	str	x8, [x9, #0x8]
100cbf690:     	ldr	x8, [x12, #0xe0]
100cbf694:     	mov	x0, x20
100cbf698:     	blr	x8
100cbf69c:     	str	x0, [sp, #0x50]
100cbf6a0:     	str	x20, [sp, #0x40]
100cbf6a4:     	cbz	x0, 0x100cc0008 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x11d0>
100cbf6a8:     	ldr	x8, [x20, #0x8]
100cbf6ac:     	ldr	x8, [x8, #0xe0]
100cbf6b0:     	mov	x0, x20
100cbf6b4:     	blr	x8
100cbf6b8:     	str	x0, [sp, #0x58]
100cbf6bc:     	cbz	x0, 0x100cc0038 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1200>
100cbf6c0:     	ldr	x8, [x20, #0x8]
100cbf6c4:     	ldr	x8, [x8, #0xe0]
100cbf6c8:     	mov	x0, x20
100cbf6cc:     	blr	x8
100cbf6d0:     	cbnz	x0, 0x100cc00a0 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1268>
100cbf6d4:     	ldur	x0, [x21, #0x60]
100cbf6d8:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbf6dc:     	ldr	x20, [x20, #0x3a0]
100cbf6e0:     	cbz	x0, 0x100cbf7cc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x994>
100cbf6e4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbf6e8:     	ldr	x8, [x8, #0x198]
100cbf6ec:     	ldr	x1, [x8]
100cbf6f0:     	ldr	x8, [x0, #0x8]
100cbf6f4:     	ldrb	w9, [x8, #0xab]
100cbf6f8:     	tst	w9, #0x40
100cbf6fc:     	csel	x8, x0, x8, eq
100cbf700:     	cmp	x8, x1
100cbf704:     	b.eq	0x100cbf744 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x90c>
100cbf708:     	ldr	x9, [x8, #0x8]
100cbf70c:     	ldrb	w9, [x9, #0xab]
100cbf710:     	tbz	w9, #0x7, 0x100cbfaa4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xc6c>
100cbf714:     	ldrb	w9, [x8, #0xab]
100cbf718:     	tbz	w9, #0x6, 0x100cbfaa4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xc6c>
100cbf71c:     	mov	x0, x8
100cbf720:     	bl	0x10240d00c <_Nuitka_Type_IsSubtype>
100cbf724:     	mov	x8, x0
100cbf728:     	ldur	x0, [x21, #0x60]
100cbf72c:     	cbz	w8, 0x100cbfaa4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xc6c>
100cbf730:     	ldp	x20, x9, [x21, #0x68]
100cbf734:     	stp	xzr, xzr, [x21, #0x60]
100cbf738:     	stur	xzr, [x21, #0x70]
100cbf73c:     	cbnz	x0, 0x100cbf750 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x918>
100cbf740:     	b	0x100cbf774 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x93c>
100cbf744:     	ldp	x20, x9, [x21, #0x68]
100cbf748:     	stp	xzr, xzr, [x21, #0x60]
100cbf74c:     	stur	xzr, [x21, #0x70]
100cbf750:     	ldr	x8, [x0]
100cbf754:     	subs	x8, x8, #0x1
100cbf758:     	str	x8, [x0]
100cbf75c:     	b.ne	0x100cbf774 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x93c>
100cbf760:     	ldr	x8, [x0, #0x8]
100cbf764:     	ldr	x8, [x8, #0x30]
100cbf768:     	str	x9, [sp, #0x60]
100cbf76c:     	blr	x8
100cbf770:     	ldr	x9, [sp, #0x60]
100cbf774:     	cbz	x20, 0x100cbf7a0 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x968>
100cbf778:     	ldr	x8, [x20]
100cbf77c:     	subs	x8, x8, #0x1
100cbf780:     	str	x8, [x20]
100cbf784:     	b.ne	0x100cbf7a0 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x968>
100cbf788:     	ldr	x8, [x20, #0x8]
100cbf78c:     	ldr	x8, [x8, #0x30]
100cbf790:     	mov	x0, x20
100cbf794:     	mov	x20, x9
100cbf798:     	blr	x8
100cbf79c:     	mov	x9, x20
100cbf7a0:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbf7a4:     	ldr	x20, [x20, #0x3a0]
100cbf7a8:     	cbz	x9, 0x100cbf7cc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x994>
100cbf7ac:     	ldr	x8, [x9]
100cbf7b0:     	subs	x8, x8, #0x1
100cbf7b4:     	str	x8, [x9]
100cbf7b8:     	b.ne	0x100cbf7cc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x994>
100cbf7bc:     	ldr	x8, [x9, #0x8]
100cbf7c0:     	ldr	x8, [x8, #0x30]
100cbf7c4:     	mov	x0, x9
100cbf7c8:     	blr	x8
100cbf7cc:     	ldr	x0, [sp, #0x40]
100cbf7d0:     	ldr	x8, [x0]
100cbf7d4:     	subs	x8, x8, #0x1
100cbf7d8:     	str	x8, [x0]
100cbf7dc:     	b.ne	0x100cbf7ec <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x9b4>
100cbf7e0:     	ldr	x8, [x0, #0x8]
100cbf7e4:     	ldr	x8, [x8, #0x30]
100cbf7e8:     	blr	x8
100cbf7ec:     	ldr	x9, [sp, #0x50]
100cbf7f0:     	ldr	x8, [x9]
100cbf7f4:     	add	x8, x8, #0x1
100cbf7f8:     	str	x8, [x9]
100cbf7fc:     	cbz	x27, 0x100cbf820 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x9e8>
100cbf800:     	ldr	x8, [x27]
100cbf804:     	subs	x8, x8, #0x1
100cbf808:     	str	x8, [x27]
100cbf80c:     	b.ne	0x100cbf820 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x9e8>
100cbf810:     	ldr	x8, [x27, #0x8]
100cbf814:     	ldr	x8, [x8, #0x30]
100cbf818:     	mov	x0, x27
100cbf81c:     	blr	x8
100cbf820:     	ldr	x27, [sp, #0x50]
100cbf824:     	ldr	x8, [x27]
100cbf828:     	subs	x8, x8, #0x1
100cbf82c:     	str	x8, [x27]
100cbf830:     	b.ne	0x100cbf844 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xa0c>
100cbf834:     	ldr	x8, [x27, #0x8]
100cbf838:     	ldr	x8, [x8, #0x30]
100cbf83c:     	mov	x0, x27
100cbf840:     	blr	x8
100cbf844:     	ldr	x9, [sp, #0x58]
100cbf848:     	ldr	x8, [x9]
100cbf84c:     	add	x8, x8, #0x1
100cbf850:     	str	x8, [x9]
100cbf854:     	cbz	x26, 0x100cbf87c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xa44>
100cbf858:     	ldr	x8, [x26]
100cbf85c:     	subs	x8, x8, #0x1
100cbf860:     	str	x8, [x26]
100cbf864:     	b.ne	0x100cbf87c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xa44>
100cbf868:     	ldr	x8, [x26, #0x8]
100cbf86c:     	ldr	x8, [x8, #0x30]
100cbf870:     	mov	x0, x26
100cbf874:     	blr	x8
100cbf878:     	ldr	x9, [sp, #0x58]
100cbf87c:     	ldr	x8, [x9]
100cbf880:     	subs	x8, x8, #0x1
100cbf884:     	str	x8, [x9]
100cbf888:     	b.ne	0x100cbf89c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xa64>
100cbf88c:     	ldr	x8, [x9, #0x8]
100cbf890:     	ldr	x8, [x8, #0x30]
100cbf894:     	ldr	x0, [sp, #0x58]
100cbf898:     	blr	x8
100cbf89c:     	cmp	x27, x20
100cbf8a0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cbf8a4:     	add	x8, x8, #0xf78
100cbf8a8:     	b.eq	0x100cbf8e4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xaac>
100cbf8ac:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbf8b0:     	ldr	x9, [x9, #0x380]
100cbf8b4:     	cmp	x27, x9
100cbf8b8:     	ccmp	x27, x28, #0x4, ne
100cbf8bc:     	b.eq	0x100cbf934 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xafc>
100cbf8c0:     	ldr	x8, [x27, #0x8]
100cbf8c4:     	ldr	x9, [x8, #0x60]
100cbf8c8:     	cbz	x9, 0x100cbf8ec <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xab4>
100cbf8cc:     	ldr	x9, [x9, #0x48]
100cbf8d0:     	cbz	x9, 0x100cbf8ec <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xab4>
100cbf8d4:     	mov	x0, x27
100cbf8d8:     	blr	x9
100cbf8dc:     	sxtw	x0, w0
100cbf8e0:     	b	0x100cbf91c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xae4>
100cbf8e4:     	mov	x8, x20
100cbf8e8:     	b	0x100cbf938 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xb00>
100cbf8ec:     	ldr	x9, [x8, #0x70]
100cbf8f0:     	cbz	x9, 0x100cbf8fc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xac4>
100cbf8f4:     	ldr	x9, [x9]
100cbf8f8:     	cbnz	x9, 0x100cbf914 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xadc>
100cbf8fc:     	ldr	x9, [x8, #0x68]
100cbf900:     	mov	x8, x27
100cbf904:     	cbz	x9, 0x100cbf938 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xb00>
100cbf908:     	ldr	x9, [x9]
100cbf90c:     	mov	x8, x27
100cbf910:     	cbz	x9, 0x100cbf938 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xb00>
100cbf914:     	mov	x0, x27
100cbf918:     	blr	x9
100cbf91c:     	mov	x8, x27
100cbf920:     	cmp	x0, #0x0
100cbf924:     	b.gt	0x100cbf938 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xb00>
100cbf928:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cbf92c:     	add	x8, x8, #0xf78
100cbf930:     	cbnz	x0, 0x100cbfa3c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xc04>
100cbf934:     	ldr	x8, [x8, #0x48]
100cbf938:     	mov	x0, x8
100cbf93c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100cbf940:     	cbz	x0, 0x100cbfa3c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xc04>
100cbf944:     	mov	x26, x0
100cbf948:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cbf94c:     	add	x8, x8, #0xf78
100cbf950:     	ldr	x2, [x8, #0x1b8]
100cbf954:     	mov	x0, x21
100cbf958:     	mov	x1, x26
100cbf95c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cbf960:     	mov	x20, x0
100cbf964:     	ldr	x8, [x26]
100cbf968:     	subs	x8, x8, #0x1
100cbf96c:     	str	x8, [x26]
100cbf970:     	b.ne	0x100cbf984 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xb4c>
100cbf974:     	ldr	x8, [x26, #0x8]
100cbf978:     	ldr	x8, [x8, #0x30]
100cbf97c:     	mov	x0, x26
100cbf980:     	blr	x8
100cbf984:     	cbz	x20, 0x100cbfa3c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xc04>
100cbf988:     	mov	w8, #0x20               ; =32
100cbf98c:     	str	w8, [x24, #0x28]
100cbf990:     	mov	x0, x21
100cbf994:     	mov	x1, x20
100cbf998:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cbf99c:     	mov	x26, x0
100cbf9a0:     	ldr	x8, [x20]
100cbf9a4:     	subs	x8, x8, #0x1
100cbf9a8:     	str	x8, [x20]
100cbf9ac:     	b.ne	0x100cbf9c0 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xb88>
100cbf9b0:     	ldr	x8, [x20, #0x8]
100cbf9b4:     	ldr	x8, [x8, #0x30]
100cbf9b8:     	mov	x0, x20
100cbf9bc:     	blr	x8
100cbf9c0:     	cbz	x26, 0x100cbfa3c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xc04>
100cbf9c4:     	mov	x0, x26
100cbf9c8:     	mov	x1, x25
100cbf9cc:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
100cbf9d0:     	mov	x20, x0
100cbf9d4:     	ldr	x8, [x26]
100cbf9d8:     	subs	x8, x8, #0x1
100cbf9dc:     	str	x8, [x26]
100cbf9e0:     	b.ne	0x100cbf9f4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xbbc>
100cbf9e4:     	ldr	x8, [x26, #0x8]
100cbf9e8:     	ldr	x8, [x8, #0x30]
100cbf9ec:     	mov	x0, x26
100cbf9f0:     	blr	x8
100cbf9f4:     	cmp	w20, #0x1
100cbf9f8:     	b.eq	0x100cbfb34 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xcfc>
100cbf9fc:     	cmn	w20, #0x1
100cbfa00:     	b.eq	0x100cbfa3c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xc04>
100cbfa04:     	mov	x0, x21
100cbfa08:     	bl	0x100cc0218 <_CONSIDER_THREADING>
100cbfa0c:     	ldr	x20, [sp, #0x48]
100cbfa10:     	ldr	x10, [sp, #0x58]
100cbfa14:     	mov	x26, x10
100cbfa18:     	ldr	x9, [sp, #0x38]
100cbfa1c:     	tbnz	w0, #0x0, 0x100cbf54c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x714>
100cbfa20:     	ldr	q0, [x21, #0x60]
100cbfa24:     	str	q0, [sp, #0x60]
100cbfa28:     	ldr	x28, [x21, #0x70]
100cbfa2c:     	stp	xzr, xzr, [x21, #0x60]
100cbfa30:     	mov	w20, #0x1f              ; =31
100cbfa34:     	mov	x26, x10
100cbfa38:     	b	0x100cbfa54 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xc1c>
100cbfa3c:     	ldr	q0, [x21, #0x60]
100cbfa40:     	str	q0, [sp, #0x60]
100cbfa44:     	ldr	x28, [x21, #0x70]
100cbfa48:     	stp	xzr, xzr, [x21, #0x60]
100cbfa4c:     	mov	w20, #0x20              ; =32
100cbfa50:     	ldr	x26, [sp, #0x58]
100cbfa54:     	stur	xzr, [x21, #0x70]
100cbfa58:     	ldr	x9, [sp, #0x48]
100cbfa5c:     	ldr	x8, [x9]
100cbfa60:     	subs	x8, x8, #0x1
100cbfa64:     	str	x8, [x9]
100cbfa68:     	b.ne	0x100cbfa7c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xc44>
100cbfa6c:     	ldr	x0, [sp, #0x48]
100cbfa70:     	ldr	x8, [x0, #0x8]
100cbfa74:     	ldr	x8, [x8, #0x30]
100cbfa78:     	blr	x8
100cbfa7c:     	ldr	x9, [sp, #0x38]
100cbfa80:     	ldr	x8, [x9]
100cbfa84:     	subs	x8, x8, #0x1
100cbfa88:     	str	x8, [x9]
100cbfa8c:     	b.ne	0x100cbfcc0 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xe88>
100cbfa90:     	ldr	x0, [sp, #0x38]
100cbfa94:     	ldr	x8, [x0, #0x8]
100cbfa98:     	ldr	x8, [x8, #0x30]
100cbfa9c:     	blr	x8
100cbfaa0:     	b	0x100cbfcc0 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xe88>
100cbfaa4:     	add	x8, x21, #0x68
100cbfaa8:     	ldr	x28, [x21, #0x70]
100cbfaac:     	fmov	d0, x0
100cbfab0:     	ld1.d	{ v0 }[1], [x8]
100cbfab4:     	str	q0, [sp, #0x60]
100cbfab8:     	stp	xzr, xzr, [x21, #0x60]
100cbfabc:     	stur	xzr, [x21, #0x70]
100cbfac0:     	ldr	x9, [sp, #0x40]
100cbfac4:     	ldr	x8, [x9]
100cbfac8:     	subs	x8, x8, #0x1
100cbfacc:     	str	x8, [x9]
100cbfad0:     	b.ne	0x100cbfae4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xcac>
100cbfad4:     	mov	x0, x9
100cbfad8:     	ldr	x8, [x9, #0x8]
100cbfadc:     	ldr	x8, [x8, #0x30]
100cbfae0:     	blr	x8
100cbfae4:     	ldr	x8, [sp, #0x50]
100cbfae8:     	cbz	x8, 0x100cbfb10 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xcd8>
100cbfaec:     	ldr	x9, [sp, #0x50]
100cbfaf0:     	ldr	x8, [x9]
100cbfaf4:     	subs	x8, x8, #0x1
100cbfaf8:     	str	x8, [x9]
100cbfafc:     	b.ne	0x100cbfb10 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xcd8>
100cbfb00:     	ldr	x0, [sp, #0x50]
100cbfb04:     	ldr	x8, [x0, #0x8]
100cbfb08:     	ldr	x8, [x8, #0x30]
100cbfb0c:     	blr	x8
100cbfb10:     	ldr	x8, [sp, #0x58]
100cbfb14:     	cbz	x8, 0x100cbfb2c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xcf4>
100cbfb18:     	ldr	x9, [sp, #0x58]
100cbfb1c:     	ldr	x8, [x9]
100cbfb20:     	subs	x8, x8, #0x1
100cbfb24:     	str	x8, [x9]
100cbfb28:     	b.eq	0x100cbfb78 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xd40>
100cbfb2c:     	mov	w20, #0x1f              ; =31
100cbfb30:     	b	0x100cbfa58 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xc20>
100cbfb34:     	ldr	x9, [sp, #0x58]
100cbfb38:     	ldr	x8, [x9]
100cbfb3c:     	add	x8, x8, #0x1
100cbfb40:     	str	x8, [x9]
100cbfb44:     	ldr	x8, [x23]
100cbfb48:     	subs	x8, x8, #0x1
100cbfb4c:     	str	x8, [x23]
100cbfb50:     	b.ne	0x100cbfb64 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xd2c>
100cbfb54:     	ldr	x8, [x23, #0x8]
100cbfb58:     	ldr	x8, [x8, #0x30]
100cbfb5c:     	mov	x0, x23
100cbfb60:     	blr	x8
100cbfb64:     	ldp	x27, x26, [sp, #0x50]
100cbfb68:     	mov	x23, x26
100cbfb6c:     	ldr	x8, [sp, #0x48]
100cbfb70:     	str	x8, [sp, #0x58]
100cbfb74:     	b	0x100cbfbc4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xd8c>
100cbfb78:     	ldr	x0, [sp, #0x58]
100cbfb7c:     	ldr	x8, [x0, #0x8]
100cbfb80:     	ldr	x8, [x8, #0x30]
100cbfb84:     	blr	x8
100cbfb88:     	mov	w20, #0x1f              ; =31
100cbfb8c:     	b	0x100cbfa58 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xc20>
100cbfb90:     	ldr	x0, [sp, #0x48]
100cbfb94:     	bl	0x1024bbe94 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value.cold.3>
100cbfb98:     	b	0x100cc00d4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x129c>
100cbfb9c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100cbfba0:     	add	x0, x0, #0x9c7
100cbfba4:     	mov	x1, x9
100cbfba8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100cbfbac:     	str	x20, [sp, #0x58]
100cbfbb0:     	mov	x0, x21
100cbfbb4:     	bl	0x100cc0100 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100cbfbb8:     	tbz	w0, #0x0, 0x100cbffdc <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x11a4>
100cbfbbc:     	ldr	x8, [sp, #0x58]
100cbfbc0:     	cbz	x8, 0x100cbfbe8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xdb0>
100cbfbc4:     	ldr	x9, [sp, #0x58]
100cbfbc8:     	ldr	x8, [x9]
100cbfbcc:     	subs	x8, x8, #0x1
100cbfbd0:     	str	x8, [x9]
100cbfbd4:     	b.ne	0x100cbfbe8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xdb0>
100cbfbd8:     	ldr	x0, [sp, #0x58]
100cbfbdc:     	ldr	x8, [x0, #0x8]
100cbfbe0:     	ldr	x8, [x8, #0x30]
100cbfbe4:     	blr	x8
100cbfbe8:     	ldr	x9, [sp, #0x38]
100cbfbec:     	ldr	x8, [x9]
100cbfbf0:     	subs	x8, x8, #0x1
100cbfbf4:     	str	x8, [x9]
100cbfbf8:     	b.ne	0x100cbfc0c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xdd4>
100cbfbfc:     	ldr	x0, [sp, #0x38]
100cbfc00:     	ldr	x8, [x0, #0x8]
100cbfc04:     	ldr	x8, [x8, #0x30]
100cbfc08:     	blr	x8
100cbfc0c:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbfc10:     	ldr	x20, [x20, #0x3a0]
100cbfc14:     	cmp	x23, x20
100cbfc18:     	b.ne	0x100cbf2c8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x490>
100cbfc1c:     	mov	x23, x20
100cbfc20:     	mov	x0, x20
100cbfc24:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100cbfc28:     	cbz	x0, 0x100cbfca8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xe70>
100cbfc2c:     	mov	x20, x0
100cbfc30:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cbfc34:     	ldr	x2, [x8, #0x538]
100cbfc38:     	mov	x0, x21
100cbfc3c:     	mov	x1, x20
100cbfc40:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cbfc44:     	mov	x28, x0
100cbfc48:     	ldr	x8, [x20]
100cbfc4c:     	subs	x8, x8, #0x1
100cbfc50:     	str	x8, [x20]
100cbfc54:     	b.ne	0x100cbfc68 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xe30>
100cbfc58:     	ldr	x8, [x20, #0x8]
100cbfc5c:     	ldr	x8, [x8, #0x30]
100cbfc60:     	mov	x0, x20
100cbfc64:     	blr	x8
100cbfc68:     	cbz	x28, 0x100cbfca8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xe70>
100cbfc6c:     	mov	w8, #0x23               ; =35
100cbfc70:     	str	w8, [x24, #0x28]
100cbfc74:     	mov	x0, x21
100cbfc78:     	mov	x1, x28
100cbfc7c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cbfc80:     	mov	x20, x0
100cbfc84:     	ldr	x8, [x28]
100cbfc88:     	subs	x8, x8, #0x1
100cbfc8c:     	str	x8, [x28]
100cbfc90:     	b.ne	0x100cbfca4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xe6c>
100cbfc94:     	ldr	x8, [x28, #0x8]
100cbfc98:     	ldr	x8, [x8, #0x30]
100cbfc9c:     	mov	x0, x28
100cbfca0:     	blr	x8
100cbfca4:     	cbnz	x20, 0x100cbf074 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x23c>
100cbfca8:     	ldr	q0, [x21, #0x60]
100cbfcac:     	str	q0, [sp, #0x60]
100cbfcb0:     	ldr	x28, [x21, #0x70]
100cbfcb4:     	str	xzr, [x21, #0x70]
100cbfcb8:     	mov	w20, #0x23              ; =35
100cbfcbc:     	stp	xzr, xzr, [x21, #0x60]
100cbfcc0:     	cbz	x28, 0x100cbfd00 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xec8>
100cbfcc4:     	ldr	x8, [x28, #0x18]
100cbfcc8:     	cmp	x8, x24
100cbfccc:     	b.eq	0x100cbfd14 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xedc>
100cbfcd0:     	mov	x0, x24
100cbfcd4:     	mov	x1, x20
100cbfcd8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cbfcdc:     	mov	x20, x0
100cbfce0:     	str	x28, [x0, #0x10]
100cbfce4:     	ldr	x8, [x28]
100cbfce8:     	cbnz	x8, 0x100cbfd18 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xee0>
100cbfcec:     	ldr	x8, [x28, #0x8]
100cbfcf0:     	ldr	x8, [x8, #0x30]
100cbfcf4:     	mov	x0, x28
100cbfcf8:     	blr	x8
100cbfcfc:     	b	0x100cbfd18 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xee0>
100cbfd00:     	mov	x0, x24
100cbfd04:     	mov	x1, x20
100cbfd08:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cbfd0c:     	mov	x20, x0
100cbfd10:     	b	0x100cbfd18 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xee0>
100cbfd14:     	mov	x20, x28
100cbfd18:     	stp	x27, x26, [sp, #0x28]
100cbfd1c:     	stp	x23, x25, [sp, #0x18]
100cbfd20:     	stp	x19, x22, [sp, #0x8]
100cbfd24:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cbfd28:     	add	x1, x1, #0xbb8
100cbfd2c:     	ldr	x8, [sp, #0x78]
100cbfd30:     	str	x8, [sp]
100cbfd34:     	mov	x0, x24
100cbfd38:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cbfd3c:     	adrp	x28, 0x10261b000 <__MergedGlobals.220+0x128>
100cbfd40:     	ldr	x0, [x28, #0x4d0]
100cbfd44:     	cmp	x24, x0
100cbfd48:     	b.ne	0x100cbfd6c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xf34>
100cbfd4c:     	ldr	x8, [x0]
100cbfd50:     	subs	x8, x8, #0x1
100cbfd54:     	str	x8, [x0]
100cbfd58:     	b.ne	0x100cbfd68 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xf30>
100cbfd5c:     	ldr	x8, [x0, #0x8]
100cbfd60:     	ldr	x8, [x8, #0x30]
100cbfd64:     	blr	x8
100cbfd68:     	str	xzr, [x28, #0x4d0]
100cbfd6c:     	ldr	x8, [x21, #0x38]
100cbfd70:     	ldr	x9, [x8, #0x8]
100cbfd74:     	ldp	x24, x9, [x9, #0x28]
100cbfd78:     	str	x9, [x8, #0x8]
100cbfd7c:     	mov	w8, #-0x1               ; =-1
100cbfd80:     	str	w8, [x24, #0x40]
100cbfd84:     	ldr	x0, [x24, #0x10]
100cbfd88:     	cbz	x0, 0x100cbfda0 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xf68>
100cbfd8c:     	str	xzr, [x24, #0x10]
100cbfd90:     	ldr	x8, [x0]
100cbfd94:     	subs	x8, x8, #0x1
100cbfd98:     	str	x8, [x0]
100cbfd9c:     	b.eq	0x100cbfe98 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1060>
100cbfda0:     	ldr	x8, [x24]
100cbfda4:     	subs	x8, x8, #0x1
100cbfda8:     	str	x8, [x24]
100cbfdac:     	b.ne	0x100cbfdc0 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xf88>
100cbfdb0:     	ldr	x8, [x24, #0x8]
100cbfdb4:     	ldr	x8, [x8, #0x30]
100cbfdb8:     	mov	x0, x24
100cbfdbc:     	blr	x8
100cbfdc0:     	str	xzr, [x24, #0x88]
100cbfdc4:     	cbz	x22, 0x100cbfde8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xfb0>
100cbfdc8:     	ldr	x8, [x22]
100cbfdcc:     	subs	x8, x8, #0x1
100cbfdd0:     	str	x8, [x22]
100cbfdd4:     	b.ne	0x100cbfde8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xfb0>
100cbfdd8:     	ldr	x8, [x22, #0x8]
100cbfddc:     	ldr	x8, [x8, #0x30]
100cbfde0:     	mov	x0, x22
100cbfde4:     	blr	x8
100cbfde8:     	cbz	x23, 0x100cbfe0c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xfd4>
100cbfdec:     	ldr	x8, [x23]
100cbfdf0:     	subs	x8, x8, #0x1
100cbfdf4:     	str	x8, [x23]
100cbfdf8:     	b.ne	0x100cbfe0c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xfd4>
100cbfdfc:     	ldr	x8, [x23, #0x8]
100cbfe00:     	ldr	x8, [x8, #0x30]
100cbfe04:     	mov	x0, x23
100cbfe08:     	blr	x8
100cbfe0c:     	cbz	x25, 0x100cbfe30 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xff8>
100cbfe10:     	ldr	x8, [x25]
100cbfe14:     	subs	x8, x8, #0x1
100cbfe18:     	str	x8, [x25]
100cbfe1c:     	b.ne	0x100cbfe30 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xff8>
100cbfe20:     	ldr	x8, [x25, #0x8]
100cbfe24:     	ldr	x8, [x8, #0x30]
100cbfe28:     	mov	x0, x25
100cbfe2c:     	blr	x8
100cbfe30:     	cbz	x27, 0x100cbfe44 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x100c>
100cbfe34:     	ldr	x8, [x27]
100cbfe38:     	subs	x8, x8, #0x1
100cbfe3c:     	str	x8, [x27]
100cbfe40:     	b.eq	0x100cbfeb8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1080>
100cbfe44:     	cbz	x26, 0x100cbfe58 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1020>
100cbfe48:     	ldr	x8, [x26]
100cbfe4c:     	subs	x8, x8, #0x1
100cbfe50:     	str	x8, [x26]
100cbfe54:     	b.eq	0x100cbfed0 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1098>
100cbfe58:     	ldr	x0, [sp, #0x78]
100cbfe5c:     	ldr	x8, [x0]
100cbfe60:     	subs	x8, x8, #0x1
100cbfe64:     	str	x8, [x0]
100cbfe68:     	b.eq	0x100cbfef4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x10bc>
100cbfe6c:     	ldr	x8, [x19]
100cbfe70:     	subs	x8, x8, #0x1
100cbfe74:     	str	x8, [x19]
100cbfe78:     	b.eq	0x100cbff10 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x10d8>
100cbfe7c:     	ldp	x0, x22, [x21, #0x60]
100cbfe80:     	ldr	x19, [x21, #0x70]
100cbfe84:     	ldr	q0, [sp, #0x60]
100cbfe88:     	str	q0, [x21, #0x60]
100cbfe8c:     	str	x20, [x21, #0x70]
100cbfe90:     	cbnz	x0, 0x100cbff38 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1100>
100cbfe94:     	b	0x100cbff54 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x111c>
100cbfe98:     	ldr	x8, [x0, #0x8]
100cbfe9c:     	ldr	x8, [x8, #0x30]
100cbfea0:     	blr	x8
100cbfea4:     	ldr	x8, [x24]
100cbfea8:     	subs	x8, x8, #0x1
100cbfeac:     	str	x8, [x24]
100cbfeb0:     	b.ne	0x100cbfdc0 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xf88>
100cbfeb4:     	b	0x100cbfdb0 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xf78>
100cbfeb8:     	ldr	x8, [x27, #0x8]
100cbfebc:     	ldr	x8, [x8, #0x30]
100cbfec0:     	mov	x0, x27
100cbfec4:     	blr	x8
100cbfec8:     	cbnz	x26, 0x100cbfe48 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1010>
100cbfecc:     	b	0x100cbfe58 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1020>
100cbfed0:     	ldr	x8, [x26, #0x8]
100cbfed4:     	ldr	x8, [x8, #0x30]
100cbfed8:     	mov	x0, x26
100cbfedc:     	blr	x8
100cbfee0:     	ldr	x0, [sp, #0x78]
100cbfee4:     	ldr	x8, [x0]
100cbfee8:     	subs	x8, x8, #0x1
100cbfeec:     	str	x8, [x0]
100cbfef0:     	b.ne	0x100cbfe6c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1034>
100cbfef4:     	ldr	x8, [x0, #0x8]
100cbfef8:     	ldr	x8, [x8, #0x30]
100cbfefc:     	blr	x8
100cbff00:     	ldr	x8, [x19]
100cbff04:     	subs	x8, x8, #0x1
100cbff08:     	str	x8, [x19]
100cbff0c:     	b.ne	0x100cbfe7c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1044>
100cbff10:     	ldr	x8, [x19, #0x8]
100cbff14:     	ldr	x8, [x8, #0x30]
100cbff18:     	mov	x0, x19
100cbff1c:     	blr	x8
100cbff20:     	ldp	x0, x22, [x21, #0x60]
100cbff24:     	ldr	x19, [x21, #0x70]
100cbff28:     	ldr	q0, [sp, #0x60]
100cbff2c:     	str	q0, [x21, #0x60]
100cbff30:     	str	x20, [x21, #0x70]
100cbff34:     	cbz	x0, 0x100cbff54 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x111c>
100cbff38:     	ldr	x8, [x0]
100cbff3c:     	subs	x8, x8, #0x1
100cbff40:     	str	x8, [x0]
100cbff44:     	b.ne	0x100cbff54 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x111c>
100cbff48:     	ldr	x8, [x0, #0x8]
100cbff4c:     	ldr	x8, [x8, #0x30]
100cbff50:     	blr	x8
100cbff54:     	cbz	x22, 0x100cbff78 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1140>
100cbff58:     	ldr	x8, [x22]
100cbff5c:     	subs	x8, x8, #0x1
100cbff60:     	str	x8, [x22]
100cbff64:     	b.ne	0x100cbff78 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1140>
100cbff68:     	ldr	x8, [x22, #0x8]
100cbff6c:     	ldr	x8, [x8, #0x30]
100cbff70:     	mov	x0, x22
100cbff74:     	blr	x8
100cbff78:     	mov	x20, #0x0               ; =0
100cbff7c:     	cbz	x19, 0x100cbffa0 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1168>
100cbff80:     	ldr	x8, [x19]
100cbff84:     	subs	x8, x8, #0x1
100cbff88:     	str	x8, [x19]
100cbff8c:     	b.ne	0x100cbffa0 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1168>
100cbff90:     	ldr	x8, [x19, #0x8]
100cbff94:     	ldr	x8, [x8, #0x30]
100cbff98:     	mov	x0, x19
100cbff9c:     	blr	x8
100cbffa0:     	ldur	x8, [x29, #-0x60]
100cbffa4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cbffa8:     	ldr	x9, [x9, #0x10]
100cbffac:     	ldr	x9, [x9]
100cbffb0:     	cmp	x9, x8
100cbffb4:     	b.ne	0x100cc0004 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x11cc>
100cbffb8:     	mov	x0, x20
100cbffbc:     	ldp	x29, x30, [sp, #0xf0]
100cbffc0:     	ldp	x20, x19, [sp, #0xe0]
100cbffc4:     	ldp	x22, x21, [sp, #0xd0]
100cbffc8:     	ldp	x24, x23, [sp, #0xc0]
100cbffcc:     	ldp	x26, x25, [sp, #0xb0]
100cbffd0:     	ldp	x28, x27, [sp, #0xa0]
100cbffd4:     	add	sp, sp, #0x100
100cbffd8:     	ret
100cbffdc:     	ldr	q0, [x21, #0x60]
100cbffe0:     	str	q0, [sp, #0x60]
100cbffe4:     	ldr	x28, [x21, #0x70]
100cbffe8:     	stp	xzr, xzr, [x21, #0x60]
100cbffec:     	mov	w20, #0x1f              ; =31
100cbfff0:     	ldr	x8, [sp, #0x58]
100cbfff4:     	str	x8, [sp, #0x48]
100cbfff8:     	stur	xzr, [x21, #0x70]
100cbfffc:     	cbnz	x8, 0x100cbfa58 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xc20>
100cc0000:     	b	0x100cbfa7c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xc44>
100cc0004:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100cc0008:     	ldur	x0, [x21, #0x60]
100cc000c:     	cbz	x0, 0x100cc002c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x11f4>
100cc0010:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc0014:     	ldr	x8, [x8, #0x198]
100cc0018:     	ldr	x1, [x8]
100cc001c:     	bl	0x100cc02b4 <_EXCEPTION_MATCH_BOOL_SINGLE>
100cc0020:     	cbz	w0, 0x100cc00ec <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x12b4>
100cc0024:     	mov	x0, x21
100cc0028:     	bl	0x100cc02f4 <_CLEAR_ERROR_OCCURRED>
100cc002c:     	mov	w8, #0x2                ; =2
100cc0030:     	stp	x8, xzr, [sp]
100cc0034:     	b	0x100cc0068 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1230>
100cc0038:     	ldur	x0, [x21, #0x60]
100cc003c:     	cbz	x0, 0x100cc005c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1224>
100cc0040:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc0044:     	ldr	x8, [x8, #0x198]
100cc0048:     	ldr	x1, [x8]
100cc004c:     	bl	0x100cc02b4 <_EXCEPTION_MATCH_BOOL_SINGLE>
100cc0050:     	cbz	w0, 0x100cc00ec <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x12b4>
100cc0054:     	mov	x0, x21
100cc0058:     	bl	0x100cc02f4 <_CLEAR_ERROR_OCCURRED>
100cc005c:     	mov	w8, #0x1                ; =1
100cc0060:     	mov	w9, #0x2                ; =2
100cc0064:     	stp	x9, x8, [sp]
100cc0068:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100cc006c:     	add	x0, x0, #0xa98
100cc0070:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
100cc0074:     	mov	x28, #0x0               ; =0
100cc0078:     	str	xzr, [sp, #0x58]
100cc007c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc0080:     	ldr	x8, [x8, #0x1e8]
100cc0084:     	ldr	x8, [x8]
100cc0088:     	ldr	x9, [x8]
100cc008c:     	add	x9, x9, #0x1
100cc0090:     	str	x9, [x8]
100cc0094:     	fmov	d0, x8
100cc0098:     	mov.d	v0[1], x0
100cc009c:     	b	0x100cc00b0 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0x1278>
100cc00a0:     	sub	x1, x29, #0x70
100cc00a4:     	bl	0x1024bbe24 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value.cold.2>
100cc00a8:     	mov	x28, #0x0               ; =0
100cc00ac:     	ldur	q0, [x29, #-0x70]
100cc00b0:     	str	q0, [sp, #0x60]
100cc00b4:     	ldr	x9, [sp, #0x40]
100cc00b8:     	ldr	x8, [x9]
100cc00bc:     	subs	x8, x8, #0x1
100cc00c0:     	str	x8, [x9]
100cc00c4:     	b.ne	0x100cbfae4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xcac>
100cc00c8:     	b	0x100cbfad4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xc9c>
100cc00cc:     	mov	x0, x20
100cc00d0:     	bl	0x1024bbdd4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value.cold.1>
100cc00d4:     	ldr	q0, [x21, #0x60]
100cc00d8:     	str	q0, [sp, #0x60]
100cc00dc:     	ldr	x28, [x21, #0x70]
100cc00e0:     	stp	xzr, xzr, [x21, #0x60]
100cc00e4:     	mov	w20, #0x1f              ; =31
100cc00e8:     	b	0x100cbfa54 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xc1c>
100cc00ec:     	str	xzr, [sp, #0x58]
100cc00f0:     	ldr	q0, [x21, #0x60]
100cc00f4:     	str	q0, [sp, #0x60]
100cc00f8:     	ldr	x28, [x21, #0x70]
100cc00fc:     	b	0x100cbfab8 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value+0xc80>

0000000100cc0448 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers>:
100cc0448:     	sub	sp, sp, #0xf0
100cc044c:     	stp	x28, x27, [sp, #0x90]
100cc0450:     	stp	x26, x25, [sp, #0xa0]
100cc0454:     	stp	x24, x23, [sp, #0xb0]
100cc0458:     	stp	x22, x21, [sp, #0xc0]
100cc045c:     	stp	x20, x19, [sp, #0xd0]
100cc0460:     	stp	x29, x30, [sp, #0xe0]
100cc0464:     	add	x29, sp, #0xe0
100cc0468:     	mov	x22, x0
100cc046c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc0470:     	ldr	x8, [x8, #0x10]
100cc0474:     	ldr	x8, [x8]
100cc0478:     	stur	x8, [x29, #-0x58]
100cc047c:     	ldp	x20, x19, [x2]
100cc0480:     	stp	xzr, xzr, [sp, #0x50]
100cc0484:     	str	xzr, [sp, #0x60]
100cc0488:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100cc048c:     	mov	x21, x0
100cc0490:     	adrp	x26, 0x10261b000 <__MergedGlobals.220+0x128>
100cc0494:     	ldr	x23, [x26, #0x4d8]
100cc0498:     	cbz	x23, 0x100cc04d8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x90>
100cc049c:     	ldr	x8, [x23]
100cc04a0:     	cmp	x8, #0x2
100cc04a4:     	b.lt	0x100cc04b4 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x6c>
100cc04a8:     	sub	x8, x8, #0x1
100cc04ac:     	str	x8, [x23]
100cc04b0:     	b	0x100cc04d8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x90>
100cc04b4:     	ldr	x9, [x23, #0x10]
100cc04b8:     	cbz	x9, 0x100cc0500 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xb8>
100cc04bc:     	subs	x8, x8, #0x1
100cc04c0:     	str	x8, [x23]
100cc04c4:     	b.ne	0x100cc04d8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x90>
100cc04c8:     	ldr	x8, [x23, #0x8]
100cc04cc:     	ldr	x8, [x8, #0x30]
100cc04d0:     	mov	x0, x23
100cc04d4:     	blr	x8
100cc04d8:     	adrp	x24, 0x10261b000 <__MergedGlobals.220+0x128>
100cc04dc:     	add	x24, x24, #0x490
100cc04e0:     	ldr	x1, [x24]
100cc04e4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cc04e8:     	ldr	x2, [x8, #0xcf0]
100cc04ec:     	mov	x0, x22
100cc04f0:     	mov	w3, #0x28               ; =40
100cc04f4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cc04f8:     	mov	x23, x0
100cc04fc:     	str	x0, [x24, #0x48]
100cc0500:     	ldr	x9, [x22, #0x38]
100cc0504:     	add	x10, x23, #0x58
100cc0508:     	ldr	x8, [x9, #0x8]
100cc050c:     	str	x8, [x23, #0x88]
100cc0510:     	str	x10, [x9, #0x8]
100cc0514:     	cbz	x8, 0x100cc0560 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x118>
100cc0518:     	ldrb	w9, [x8, #0x45]
100cc051c:     	cmp	w9, #0x1
100cc0520:     	b.eq	0x100cc0540 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xf8>
100cc0524:     	ldr	x9, [x8, #0x38]
100cc0528:     	ldr	x10, [x8, #0x20]
100cc052c:     	ldrsw	x11, [x10, #0xa8]
100cc0530:     	add	x10, x10, x11, lsl #1
100cc0534:     	add	x10, x10, #0xb8
100cc0538:     	cmp	x9, x10
100cc053c:     	b.lo	0x100cc0560 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x118>
100cc0540:     	ldr	x9, [x23, #0x80]
100cc0544:     	cbz	x9, 0x100cc0560 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x118>
100cc0548:     	ldr	x8, [x8, #0x28]
100cc054c:     	str	x8, [x9, #0x10]
100cc0550:     	cbz	x8, 0x100cc0560 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x118>
100cc0554:     	ldr	x9, [x8]
100cc0558:     	add	x9, x9, #0x1
100cc055c:     	str	x9, [x8]
100cc0560:     	str	wzr, [x23, #0x40]
100cc0564:     	ldr	x8, [x23]
100cc0568:     	add	x8, x8, #0x1
100cc056c:     	str	x8, [x23]
100cc0570:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc0574:     	ldr	x2, [x8, #0x540]
100cc0578:     	mov	x0, x22
100cc057c:     	mov	x1, x20
100cc0580:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc0584:     	cbnz	x0, 0x100cc0888 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x440>
100cc0588:     	mov	x25, #0x0               ; =0
100cc058c:     	mov	x27, #0x0               ; =0
100cc0590:     	ldr	q0, [x22, #0x60]
100cc0594:     	str	q0, [sp, #0x50]
100cc0598:     	ldr	x8, [x22, #0x70]
100cc059c:     	str	x8, [sp, #0x60]
100cc05a0:     	stp	xzr, xzr, [x22, #0x68]
100cc05a4:     	str	xzr, [x22, #0x60]
100cc05a8:     	mov	w1, #0x28               ; =40
100cc05ac:     	ldr	x24, [sp, #0x60]
100cc05b0:     	cbz	x24, 0x100cc05e4 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x19c>
100cc05b4:     	ldr	x8, [x24, #0x18]
100cc05b8:     	cmp	x8, x23
100cc05bc:     	b.eq	0x100cc0620 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x1d8>
100cc05c0:     	mov	x0, x23
100cc05c4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cc05c8:     	str	x24, [x0, #0x10]
100cc05cc:     	ldr	x8, [x24]
100cc05d0:     	add	x8, x8, #0x1
100cc05d4:     	str	x8, [x24]
100cc05d8:     	ldr	x8, [sp, #0x60]
100cc05dc:     	cbnz	x8, 0x100cc05f4 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x1ac>
100cc05e0:     	b	0x100cc061c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x1d4>
100cc05e4:     	mov	x0, x23
100cc05e8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cc05ec:     	ldr	x8, [sp, #0x60]
100cc05f0:     	cbz	x8, 0x100cc061c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x1d4>
100cc05f4:     	ldr	x9, [x8]
100cc05f8:     	subs	x9, x9, #0x1
100cc05fc:     	str	x9, [x8]
100cc0600:     	b.ne	0x100cc061c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x1d4>
100cc0604:     	ldr	x9, [x8, #0x8]
100cc0608:     	ldr	x9, [x9, #0x30]
100cc060c:     	mov	x24, x0
100cc0610:     	mov	x0, x8
100cc0614:     	blr	x9
100cc0618:     	mov	x0, x24
100cc061c:     	str	x0, [sp, #0x60]
100cc0620:     	stp	x27, x25, [sp, #0x18]
100cc0624:     	stp	x19, x21, [sp, #0x8]
100cc0628:     	str	x20, [sp]
100cc062c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cc0630:     	add	x1, x1, #0xbcc
100cc0634:     	mov	x0, x23
100cc0638:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cc063c:     	ldr	x0, [x26, #0x4d8]
100cc0640:     	cmp	x23, x0
100cc0644:     	b.ne	0x100cc0668 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x220>
100cc0648:     	ldr	x8, [x0]
100cc064c:     	subs	x8, x8, #0x1
100cc0650:     	str	x8, [x0]
100cc0654:     	b.ne	0x100cc0664 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x21c>
100cc0658:     	ldr	x8, [x0, #0x8]
100cc065c:     	ldr	x8, [x8, #0x30]
100cc0660:     	blr	x8
100cc0664:     	str	xzr, [x26, #0x4d8]
100cc0668:     	ldr	x8, [x22, #0x38]
100cc066c:     	ldr	x9, [x8, #0x8]
100cc0670:     	ldp	x23, x9, [x9, #0x28]
100cc0674:     	str	x9, [x8, #0x8]
100cc0678:     	mov	w8, #-0x1               ; =-1
100cc067c:     	str	w8, [x23, #0x40]
100cc0680:     	ldr	x0, [x23, #0x10]
100cc0684:     	cbz	x0, 0x100cc069c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x254>
100cc0688:     	str	xzr, [x23, #0x10]
100cc068c:     	ldr	x8, [x0]
100cc0690:     	subs	x8, x8, #0x1
100cc0694:     	str	x8, [x0]
100cc0698:     	b.eq	0x100cc0868 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x420>
100cc069c:     	ldr	x8, [x23]
100cc06a0:     	subs	x8, x8, #0x1
100cc06a4:     	str	x8, [x23]
100cc06a8:     	b.ne	0x100cc06bc <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x274>
100cc06ac:     	ldr	x8, [x23, #0x8]
100cc06b0:     	ldr	x8, [x8, #0x30]
100cc06b4:     	mov	x0, x23
100cc06b8:     	blr	x8
100cc06bc:     	str	xzr, [x23, #0x88]
100cc06c0:     	ldr	q0, [sp, #0x50]
100cc06c4:     	str	q0, [sp, #0x30]
100cc06c8:     	ldr	x8, [sp, #0x60]
100cc06cc:     	str	x8, [sp, #0x40]
100cc06d0:     	stp	xzr, xzr, [sp, #0x50]
100cc06d4:     	str	xzr, [sp, #0x60]
100cc06d8:     	cbz	x21, 0x100cc06fc <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x2b4>
100cc06dc:     	ldr	x8, [x21]
100cc06e0:     	subs	x8, x8, #0x1
100cc06e4:     	str	x8, [x21]
100cc06e8:     	b.ne	0x100cc06fc <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x2b4>
100cc06ec:     	ldr	x8, [x21, #0x8]
100cc06f0:     	ldr	x8, [x8, #0x30]
100cc06f4:     	mov	x0, x21
100cc06f8:     	blr	x8
100cc06fc:     	cbz	x27, 0x100cc0720 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x2d8>
100cc0700:     	ldr	x8, [x27]
100cc0704:     	subs	x8, x8, #0x1
100cc0708:     	str	x8, [x27]
100cc070c:     	b.ne	0x100cc0720 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x2d8>
100cc0710:     	ldr	x8, [x27, #0x8]
100cc0714:     	ldr	x8, [x8, #0x30]
100cc0718:     	mov	x0, x27
100cc071c:     	blr	x8
100cc0720:     	cbz	x25, 0x100cc0744 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x2fc>
100cc0724:     	ldr	x8, [x25]
100cc0728:     	subs	x8, x8, #0x1
100cc072c:     	str	x8, [x25]
100cc0730:     	b.ne	0x100cc0744 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x2fc>
100cc0734:     	ldr	x8, [x25, #0x8]
100cc0738:     	ldr	x8, [x8, #0x30]
100cc073c:     	mov	x0, x25
100cc0740:     	blr	x8
100cc0744:     	ldr	q0, [sp, #0x30]
100cc0748:     	str	q0, [sp, #0x50]
100cc074c:     	ldr	x8, [sp, #0x40]
100cc0750:     	str	x8, [sp, #0x60]
100cc0754:     	ldr	x8, [x20]
100cc0758:     	subs	x8, x8, #0x1
100cc075c:     	str	x8, [x20]
100cc0760:     	b.eq	0x100cc0834 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x3ec>
100cc0764:     	ldr	x8, [x19]
100cc0768:     	subs	x8, x8, #0x1
100cc076c:     	str	x8, [x19]
100cc0770:     	b.eq	0x100cc0854 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x40c>
100cc0774:     	ldr	x8, [sp, #0x60]
100cc0778:     	ldp	x0, x20, [x22, #0x60]
100cc077c:     	ldr	x19, [x22, #0x70]
100cc0780:     	ldr	q0, [sp, #0x50]
100cc0784:     	str	q0, [x22, #0x60]
100cc0788:     	str	x8, [x22, #0x70]
100cc078c:     	cbz	x0, 0x100cc07ac <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x364>
100cc0790:     	ldr	x8, [x0]
100cc0794:     	subs	x8, x8, #0x1
100cc0798:     	str	x8, [x0]
100cc079c:     	b.ne	0x100cc07ac <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x364>
100cc07a0:     	ldr	x8, [x0, #0x8]
100cc07a4:     	ldr	x8, [x8, #0x30]
100cc07a8:     	blr	x8
100cc07ac:     	cbz	x20, 0x100cc07d0 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x388>
100cc07b0:     	ldr	x8, [x20]
100cc07b4:     	subs	x8, x8, #0x1
100cc07b8:     	str	x8, [x20]
100cc07bc:     	b.ne	0x100cc07d0 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x388>
100cc07c0:     	ldr	x8, [x20, #0x8]
100cc07c4:     	ldr	x8, [x8, #0x30]
100cc07c8:     	mov	x0, x20
100cc07cc:     	blr	x8
100cc07d0:     	mov	x21, #0x0               ; =0
100cc07d4:     	cbz	x19, 0x100cc07f8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x3b0>
100cc07d8:     	ldr	x8, [x19]
100cc07dc:     	subs	x8, x8, #0x1
100cc07e0:     	str	x8, [x19]
100cc07e4:     	b.ne	0x100cc07f8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x3b0>
100cc07e8:     	ldr	x8, [x19, #0x8]
100cc07ec:     	ldr	x8, [x8, #0x30]
100cc07f0:     	mov	x0, x19
100cc07f4:     	blr	x8
100cc07f8:     	ldur	x8, [x29, #-0x58]
100cc07fc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc0800:     	ldr	x9, [x9, #0x10]
100cc0804:     	ldr	x9, [x9]
100cc0808:     	cmp	x9, x8
100cc080c:     	b.ne	0x100cc1368 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xf20>
100cc0810:     	mov	x0, x21
100cc0814:     	ldp	x29, x30, [sp, #0xe0]
100cc0818:     	ldp	x20, x19, [sp, #0xd0]
100cc081c:     	ldp	x22, x21, [sp, #0xc0]
100cc0820:     	ldp	x24, x23, [sp, #0xb0]
100cc0824:     	ldp	x26, x25, [sp, #0xa0]
100cc0828:     	ldp	x28, x27, [sp, #0x90]
100cc082c:     	add	sp, sp, #0xf0
100cc0830:     	ret
100cc0834:     	ldr	x8, [x20, #0x8]
100cc0838:     	ldr	x8, [x8, #0x30]
100cc083c:     	mov	x0, x20
100cc0840:     	blr	x8
100cc0844:     	ldr	x8, [x19]
100cc0848:     	subs	x8, x8, #0x1
100cc084c:     	str	x8, [x19]
100cc0850:     	b.ne	0x100cc0774 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x32c>
100cc0854:     	ldr	x8, [x19, #0x8]
100cc0858:     	ldr	x8, [x8, #0x30]
100cc085c:     	mov	x0, x19
100cc0860:     	blr	x8
100cc0864:     	b	0x100cc0774 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x32c>
100cc0868:     	ldr	x8, [x0, #0x8]
100cc086c:     	ldr	x8, [x8, #0x30]
100cc0870:     	blr	x8
100cc0874:     	ldr	x8, [x23]
100cc0878:     	subs	x8, x8, #0x1
100cc087c:     	str	x8, [x23]
100cc0880:     	b.ne	0x100cc06bc <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x274>
100cc0884:     	b	0x100cc06ac <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x264>
100cc0888:     	mov	x24, x0
100cc088c:     	bl	0x1024bba14 <_MAKE_ITERATOR>
100cc0890:     	mov	x9, x0
100cc0894:     	ldr	x8, [x24]
100cc0898:     	subs	x8, x8, #0x1
100cc089c:     	str	x8, [x24]
100cc08a0:     	str	x0, [sp, #0x28]
100cc08a4:     	b.ne	0x100cc08bc <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x474>
100cc08a8:     	ldr	x8, [x24, #0x8]
100cc08ac:     	ldr	x8, [x8, #0x30]
100cc08b0:     	mov	x0, x24
100cc08b4:     	blr	x8
100cc08b8:     	ldr	x9, [sp, #0x28]
100cc08bc:     	cbz	x9, 0x100cc0588 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x140>
100cc08c0:     	cbz	x20, 0x100cc0c64 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x81c>
100cc08c4:     	cbz	x19, 0x100cc0d1c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x8d4>
100cc08c8:     	mov	x28, #0x0               ; =0
100cc08cc:     	mov	x24, #0x0               ; =0
100cc08d0:     	b	0x100cc08e8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x4a0>
100cc08d4:     	ldr	x1, [x22, #0x90]
100cc08d8:     	mov	x28, x25
100cc08dc:     	mov	x24, x27
100cc08e0:     	ldr	x9, [sp, #0x28]
100cc08e4:     	cbnz	x1, 0x100cc1038 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xbf0>
100cc08e8:     	ldr	x8, [x9, #0x8]
100cc08ec:     	ldr	x8, [x8, #0xe0]
100cc08f0:     	cbz	x8, 0x100cc105c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xc14>
100cc08f4:     	mov	x0, x9
100cc08f8:     	blr	x8
100cc08fc:     	cbz	x0, 0x100cc106c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xc24>
100cc0900:     	mov	x27, x0
100cc0904:     	cbz	x24, 0x100cc0958 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x510>
100cc0908:     	ldr	x8, [x24]
100cc090c:     	subs	x8, x8, #0x1
100cc0910:     	str	x8, [x24]
100cc0914:     	b.ne	0x100cc0928 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x4e0>
100cc0918:     	ldr	x8, [x24, #0x8]
100cc091c:     	ldr	x8, [x8, #0x30]
100cc0920:     	mov	x0, x24
100cc0924:     	blr	x8
100cc0928:     	ldr	x8, [x27]
100cc092c:     	add	x8, x8, #0x1
100cc0930:     	str	x8, [x27]
100cc0934:     	ldr	x8, [x24]
100cc0938:     	subs	x8, x8, #0x1
100cc093c:     	str	x8, [x24]
100cc0940:     	b.ne	0x100cc0964 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x51c>
100cc0944:     	ldr	x8, [x24, #0x8]
100cc0948:     	ldr	x8, [x8, #0x30]
100cc094c:     	mov	x0, x24
100cc0950:     	blr	x8
100cc0954:     	b	0x100cc0964 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x51c>
100cc0958:     	ldr	x8, [x27]
100cc095c:     	add	x8, x8, #0x1
100cc0960:     	str	x8, [x27]
100cc0964:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc0968:     	ldr	x2, [x8, #0x550]
100cc096c:     	mov	x0, x22
100cc0970:     	mov	x1, x20
100cc0974:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc0978:     	cbz	x0, 0x100cc0e78 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xa30>
100cc097c:     	mov	x24, x0
100cc0980:     	mov	w8, #0x29               ; =41
100cc0984:     	str	w8, [x23, #0x28]
100cc0988:     	stp	x19, x27, [sp, #0x70]
100cc098c:     	add	x2, sp, #0x70
100cc0990:     	mov	x0, x22
100cc0994:     	mov	x1, x24
100cc0998:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100cc099c:     	mov	x25, x0
100cc09a0:     	ldr	x8, [x24]
100cc09a4:     	subs	x8, x8, #0x1
100cc09a8:     	str	x8, [x24]
100cc09ac:     	b.ne	0x100cc09c0 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x578>
100cc09b0:     	ldr	x8, [x24, #0x8]
100cc09b4:     	ldr	x8, [x8, #0x30]
100cc09b8:     	mov	x0, x24
100cc09bc:     	blr	x8
100cc09c0:     	cbz	x25, 0x100cc0e78 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xa30>
100cc09c4:     	cbz	x28, 0x100cc09e8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x5a0>
100cc09c8:     	ldr	x8, [x28]
100cc09cc:     	subs	x8, x8, #0x1
100cc09d0:     	str	x8, [x28]
100cc09d4:     	b.ne	0x100cc09e8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x5a0>
100cc09d8:     	ldr	x8, [x28, #0x8]
100cc09dc:     	ldr	x8, [x8, #0x30]
100cc09e0:     	mov	x0, x28
100cc09e4:     	blr	x8
100cc09e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc09ec:     	ldr	x8, [x8, #0x3a0]
100cc09f0:     	cmp	x25, x8
100cc09f4:     	b.eq	0x100cc0a78 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x630>
100cc09f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc09fc:     	ldr	x8, [x8, #0x380]
100cc0a00:     	cmp	x25, x8
100cc0a04:     	b.eq	0x100cc0c18 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x7d0>
100cc0a08:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc0a0c:     	ldr	x8, [x8, #0x388]
100cc0a10:     	cmp	x25, x8
100cc0a14:     	b.eq	0x100cc0c18 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x7d0>
100cc0a18:     	ldr	x8, [x25, #0x8]
100cc0a1c:     	ldr	x9, [x8, #0x60]
100cc0a20:     	cbz	x9, 0x100cc0a3c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x5f4>
100cc0a24:     	ldr	x9, [x9, #0x48]
100cc0a28:     	cbz	x9, 0x100cc0a3c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x5f4>
100cc0a2c:     	mov	x0, x25
100cc0a30:     	blr	x9
100cc0a34:     	sxtw	x0, w0
100cc0a38:     	b	0x100cc0a70 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x628>
100cc0a3c:     	ldr	x9, [x8, #0x70]
100cc0a40:     	cbz	x9, 0x100cc0a58 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x610>
100cc0a44:     	ldr	x9, [x9]
100cc0a48:     	cbz	x9, 0x100cc0a58 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x610>
100cc0a4c:     	mov	x0, x25
100cc0a50:     	blr	x9
100cc0a54:     	b	0x100cc0a70 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x628>
100cc0a58:     	ldr	x8, [x8, #0x68]
100cc0a5c:     	cbz	x8, 0x100cc0a78 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x630>
100cc0a60:     	ldr	x8, [x8]
100cc0a64:     	cbz	x8, 0x100cc0a78 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x630>
100cc0a68:     	mov	x0, x25
100cc0a6c:     	blr	x8
100cc0a70:     	cmp	x0, #0x0
100cc0a74:     	b.le	0x100cc0b84 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x73c>
100cc0a78:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc0a7c:     	ldr	x24, [x8, #0x560]
100cc0a80:     	ldr	x8, [x25, #0x8]
100cc0a84:     	ldr	x9, [x8, #0x70]
100cc0a88:     	cbz	x9, 0x100cc0aa4 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x65c>
100cc0a8c:     	ldr	x9, [x9, #0x8]
100cc0a90:     	cbz	x9, 0x100cc0aa4 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x65c>
100cc0a94:     	mov	x0, x25
100cc0a98:     	mov	x1, x24
100cc0a9c:     	blr	x9
100cc0aa0:     	b	0x100cc0bd4 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x78c>
100cc0aa4:     	ldr	x9, [x8, #0x68]
100cc0aa8:     	cbz	x9, 0x100cc0b14 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x6cc>
100cc0aac:     	ldr	x9, [x9, #0x18]
100cc0ab0:     	cbz	x9, 0x100cc0b14 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x6cc>
100cc0ab4:     	ldr	x8, [x24, #0x8]
100cc0ab8:     	ldr	x9, [x8, #0x60]
100cc0abc:     	cbz	x9, 0x100cc0f98 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xb50>
100cc0ac0:     	ldr	x9, [x9, #0x108]
100cc0ac4:     	cbz	x9, 0x100cc0f98 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xb50>
100cc0ac8:     	mov	x0, x24
100cc0acc:     	mov	x1, #0x0                ; =0
100cc0ad0:     	bl	0x102592b68 <dyld_stub_binder+0x102592b68>
100cc0ad4:     	cmn	x0, #0x1
100cc0ad8:     	b.eq	0x100cc0b98 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x750>
100cc0adc:     	mov	x24, x0
100cc0ae0:     	ldr	x8, [x25, #0x8]
100cc0ae4:     	ldr	x28, [x8, #0x68]
100cc0ae8:     	tbz	x0, #0x3f, 0x100cc0b04 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x6bc>
100cc0aec:     	ldr	x8, [x28]
100cc0af0:     	cbz	x8, 0x100cc0b04 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x6bc>
100cc0af4:     	mov	x0, x25
100cc0af8:     	blr	x8
100cc0afc:     	tbnz	x0, #0x3f, 0x100cc0fec <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xba4>
100cc0b00:     	add	x24, x0, x24
100cc0b04:     	ldr	x8, [x28, #0x18]
100cc0b08:     	mov	x0, x25
100cc0b0c:     	mov	x1, x24
100cc0b10:     	b	0x100cc0bd0 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x788>
100cc0b14:     	ldrb	w8, [x8, #0xab]
100cc0b18:     	tbz	w8, #0x7, 0x100cc0fbc <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xb74>
100cc0b1c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc0b20:     	ldr	x0, [x0, #0x2b8]
100cc0b24:     	cmp	x25, x0
100cc0b28:     	b.eq	0x100cc0b8c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x744>
100cc0b2c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cc0b30:     	add	x8, x8, #0xf78
100cc0b34:     	ldr	x2, [x8, #0x310]
100cc0b38:     	mov	x0, x22
100cc0b3c:     	mov	x1, x25
100cc0b40:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc0b44:     	cbz	x0, 0x100cc0fd0 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xb88>
100cc0b48:     	mov	x28, x0
100cc0b4c:     	mov	x0, x22
100cc0b50:     	mov	x1, x28
100cc0b54:     	mov	x2, x24
100cc0b58:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100cc0b5c:     	mov	x24, x0
100cc0b60:     	ldr	x8, [x28]
100cc0b64:     	subs	x8, x8, #0x1
100cc0b68:     	str	x8, [x28]
100cc0b6c:     	b.ne	0x100cc0bd8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x790>
100cc0b70:     	ldr	x8, [x28, #0x8]
100cc0b74:     	ldr	x8, [x8, #0x30]
100cc0b78:     	mov	x0, x28
100cc0b7c:     	blr	x8
100cc0b80:     	b	0x100cc0bd8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x790>
100cc0b84:     	cbz	x0, 0x100cc0c18 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x7d0>
100cc0b88:     	b	0x100cc1028 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xbe0>
100cc0b8c:     	mov	x1, x24
100cc0b90:     	bl	0x102592f64 <dyld_stub_binder+0x102592f64>
100cc0b94:     	b	0x100cc0bd4 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x78c>
100cc0b98:     	ldur	x8, [x22, #0x60]
100cc0b9c:     	cbnz	x8, 0x100cc0fec <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xba4>
100cc0ba0:     	ldr	x8, [x25, #0x8]
100cc0ba4:     	ldr	x24, [x8, #0x68]
100cc0ba8:     	ldr	x8, [x24]
100cc0bac:     	cbz	x8, 0x100cc0bc4 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x77c>
100cc0bb0:     	mov	x0, x25
100cc0bb4:     	blr	x8
100cc0bb8:     	tbnz	x0, #0x3f, 0x100cc0fec <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xba4>
100cc0bbc:     	sub	x1, x0, #0x1
100cc0bc0:     	b	0x100cc0bc8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x780>
100cc0bc4:     	mov	x1, #-0x1               ; =-1
100cc0bc8:     	ldr	x8, [x24, #0x18]
100cc0bcc:     	mov	x0, x25
100cc0bd0:     	blr	x8
100cc0bd4:     	mov	x24, x0
100cc0bd8:     	cbz	x24, 0x100cc0fec <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xba4>
100cc0bdc:     	cbz	x21, 0x100cc0e8c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xa44>
100cc0be0:     	mov	x0, x21
100cc0be4:     	mov	x1, x27
100cc0be8:     	mov	x2, x24
100cc0bec:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cc0bf0:     	mov	x28, x0
100cc0bf4:     	ldr	x8, [x24]
100cc0bf8:     	subs	x8, x8, #0x1
100cc0bfc:     	str	x8, [x24]
100cc0c00:     	b.ne	0x100cc0c14 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x7cc>
100cc0c04:     	ldr	x8, [x24, #0x8]
100cc0c08:     	ldr	x8, [x8, #0x30]
100cc0c0c:     	mov	x0, x24
100cc0c10:     	blr	x8
100cc0c14:     	cbnz	w28, 0x100cc0fec <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xba4>
100cc0c18:     	ldr	x24, [x22, #0x10]
100cc0c1c:     	ldr	x8, [x24, #0x28]
100cc0c20:     	add	x8, x8, #0x160
100cc0c24:     	ldar	w8, [x8]
100cc0c28:     	cbnz	w8, 0x100cc0c38 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x7f0>
100cc0c2c:     	add	x8, x24, #0x78
100cc0c30:     	ldar	w8, [x8]
100cc0c34:     	cbz	w8, 0x100cc0c48 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x800>
100cc0c38:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100cc0c3c:     	tbz	w0, #0x1f, 0x100cc0c48 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x800>
100cc0c40:     	ldur	x8, [x22, #0x60]
100cc0c44:     	cbnz	x8, 0x100cc1048 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xc00>
100cc0c48:     	add	x8, x24, #0x68
100cc0c4c:     	ldar	w8, [x8]
100cc0c50:     	cbz	w8, 0x100cc08d4 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x48c>
100cc0c54:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100cc0c58:     	mov	x0, x22
100cc0c5c:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100cc0c60:     	b	0x100cc08d4 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x48c>
100cc0c64:     	ldr	x8, [x9, #0x8]
100cc0c68:     	ldr	x8, [x8, #0xe0]
100cc0c6c:     	cbz	x8, 0x100cc1054 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xc0c>
100cc0c70:     	mov	x0, x9
100cc0c74:     	blr	x8
100cc0c78:     	mov	x27, x0
100cc0c7c:     	cbz	x0, 0x100cc0e6c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xa24>
100cc0c80:     	ldr	x8, [x27]
100cc0c84:     	add	x8, x8, #0x1
100cc0c88:     	str	x8, [x27]
100cc0c8c:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc0c90:     	ldr	x2, [x8, #0x548]
100cc0c94:     	add	x1, sp, #0x50
100cc0c98:     	mov	x0, x22
100cc0c9c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100cc0ca0:     	ldr	x8, [sp, #0x50]
100cc0ca4:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc0ca8:     	ldr	x10, [x10, #0x388]
100cc0cac:     	cmp	x8, x10
100cc0cb0:     	b.eq	0x100cc0cd8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x890>
100cc0cb4:     	cbz	x8, 0x100cc0cd8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x890>
100cc0cb8:     	add	x8, sp, #0x50
100cc0cbc:     	add	x1, sp, #0x50
100cc0cc0:     	orr	x2, x8, #0x8
100cc0cc4:     	add	x3, x8, #0x10
100cc0cc8:     	mov	x0, x22
100cc0ccc:     	mov	x24, x10
100cc0cd0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100cc0cd4:     	mov	x10, x24
100cc0cd8:     	mov	x25, #0x0               ; =0
100cc0cdc:     	ldr	x24, [sp, #0x58]
100cc0ce0:     	ldr	x28, [x22, #0x140]
100cc0ce4:     	mov	w1, #0x29               ; =41
100cc0ce8:     	cmp	x28, x24
100cc0cec:     	b.eq	0x100cc1008 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xbc0>
100cc0cf0:     	ldr	x9, [sp, #0x28]
100cc0cf4:     	cbz	x28, 0x100cc100c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xbc4>
100cc0cf8:     	cmp	x28, x10
100cc0cfc:     	b.eq	0x100cc100c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xbc4>
100cc0d00:     	mov	x0, x28
100cc0d04:     	mov	x8, x0
100cc0d08:     	ldr	x0, [x0, #0x30]
100cc0d0c:     	cbz	x0, 0x100cc0e28 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x9e0>
100cc0d10:     	cmp	x0, x24
100cc0d14:     	b.ne	0x100cc0d04 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x8bc>
100cc0d18:     	b	0x100cc0e04 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x9bc>
100cc0d1c:     	ldr	x8, [x9, #0x8]
100cc0d20:     	ldr	x8, [x8, #0xe0]
100cc0d24:     	cbz	x8, 0x100cc1054 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xc0c>
100cc0d28:     	mov	x0, x9
100cc0d2c:     	blr	x8
100cc0d30:     	mov	x27, x0
100cc0d34:     	cbz	x0, 0x100cc0e6c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xa24>
100cc0d38:     	ldr	x8, [x27]
100cc0d3c:     	add	x8, x8, #0x1
100cc0d40:     	str	x8, [x27]
100cc0d44:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc0d48:     	ldr	x2, [x8, #0x550]
100cc0d4c:     	mov	x0, x22
100cc0d50:     	mov	x1, x20
100cc0d54:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc0d58:     	cbz	x0, 0x100cc0e74 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xa2c>
100cc0d5c:     	ldr	x8, [x0]
100cc0d60:     	subs	x8, x8, #0x1
100cc0d64:     	str	x8, [x0]
100cc0d68:     	b.ne	0x100cc0d78 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x930>
100cc0d6c:     	ldr	x8, [x0, #0x8]
100cc0d70:     	ldr	x8, [x8, #0x30]
100cc0d74:     	blr	x8
100cc0d78:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc0d7c:     	ldr	x2, [x8, #0x558]
100cc0d80:     	add	x1, sp, #0x50
100cc0d84:     	mov	x0, x22
100cc0d88:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100cc0d8c:     	ldr	x8, [sp, #0x50]
100cc0d90:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc0d94:     	ldr	x10, [x10, #0x388]
100cc0d98:     	cmp	x8, x10
100cc0d9c:     	b.eq	0x100cc0dc4 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x97c>
100cc0da0:     	cbz	x8, 0x100cc0dc4 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x97c>
100cc0da4:     	add	x8, sp, #0x50
100cc0da8:     	add	x1, sp, #0x50
100cc0dac:     	orr	x2, x8, #0x8
100cc0db0:     	add	x3, x8, #0x10
100cc0db4:     	mov	x0, x22
100cc0db8:     	mov	x24, x10
100cc0dbc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100cc0dc0:     	mov	x10, x24
100cc0dc4:     	mov	x25, #0x0               ; =0
100cc0dc8:     	ldr	x24, [sp, #0x58]
100cc0dcc:     	ldr	x28, [x22, #0x140]
100cc0dd0:     	mov	w1, #0x29               ; =41
100cc0dd4:     	cmp	x28, x24
100cc0dd8:     	b.eq	0x100cc1008 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xbc0>
100cc0ddc:     	ldr	x9, [sp, #0x28]
100cc0de0:     	cbz	x28, 0x100cc100c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xbc4>
100cc0de4:     	cmp	x28, x10
100cc0de8:     	b.eq	0x100cc100c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xbc4>
100cc0dec:     	mov	x0, x28
100cc0df0:     	mov	x8, x0
100cc0df4:     	ldr	x0, [x0, #0x30]
100cc0df8:     	cbz	x0, 0x100cc0e28 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x9e0>
100cc0dfc:     	cmp	x0, x24
100cc0e00:     	b.ne	0x100cc0df0 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x9a8>
100cc0e04:     	str	xzr, [x8, #0x30]
100cc0e08:     	ldr	x8, [x0]
100cc0e0c:     	subs	x8, x8, #0x1
100cc0e10:     	str	x8, [x0]
100cc0e14:     	b.ne	0x100cc0e28 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x9e0>
100cc0e18:     	ldr	x8, [x0, #0x8]
100cc0e1c:     	ldr	x8, [x8, #0x30]
100cc0e20:     	blr	x8
100cc0e24:     	ldr	x9, [sp, #0x28]
100cc0e28:     	ldr	x8, [x28]
100cc0e2c:     	add	x8, x8, #0x1
100cc0e30:     	str	x8, [x28]
100cc0e34:     	ldr	x0, [x24, #0x30]
100cc0e38:     	str	x28, [x24, #0x30]
100cc0e3c:     	cbz	x0, 0x100cc0e60 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xa18>
100cc0e40:     	ldr	x8, [x0]
100cc0e44:     	subs	x8, x8, #0x1
100cc0e48:     	str	x8, [x0]
100cc0e4c:     	b.ne	0x100cc0e60 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xa18>
100cc0e50:     	ldr	x8, [x0, #0x8]
100cc0e54:     	ldr	x8, [x8, #0x30]
100cc0e58:     	blr	x8
100cc0e5c:     	ldr	x9, [sp, #0x28]
100cc0e60:     	mov	x25, #0x0               ; =0
100cc0e64:     	mov	w1, #0x29               ; =41
100cc0e68:     	b	0x100cc1164 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xd1c>
100cc0e6c:     	mov	x25, #0x0               ; =0
100cc0e70:     	b	0x100cc1074 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xc2c>
100cc0e74:     	mov	x28, #0x0               ; =0
100cc0e78:     	ldur	x8, [x22, #0x60]
100cc0e7c:     	str	x8, [sp, #0x50]
100cc0e80:     	mov	w1, #0x29               ; =41
100cc0e84:     	mov	x25, x28
100cc0e88:     	b	0x100cc0ff8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xbb0>
100cc0e8c:     	ldr	x8, [x24]
100cc0e90:     	subs	x8, x8, #0x1
100cc0e94:     	str	x8, [x24]
100cc0e98:     	b.ne	0x100cc0eac <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xa64>
100cc0e9c:     	ldr	x8, [x24, #0x8]
100cc0ea0:     	ldr	x8, [x8, #0x30]
100cc0ea4:     	mov	x0, x24
100cc0ea8:     	blr	x8
100cc0eac:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc0eb0:     	ldr	x2, [x8, #0x568]
100cc0eb4:     	add	x1, sp, #0x50
100cc0eb8:     	mov	x0, x22
100cc0ebc:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100cc0ec0:     	ldr	x8, [sp, #0x50]
100cc0ec4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc0ec8:     	ldr	x9, [x9, #0x388]
100cc0ecc:     	cmp	x8, x9
100cc0ed0:     	b.eq	0x100cc0ef0 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xaa8>
100cc0ed4:     	cbz	x8, 0x100cc0ef0 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xaa8>
100cc0ed8:     	add	x8, sp, #0x50
100cc0edc:     	add	x1, sp, #0x50
100cc0ee0:     	orr	x2, x8, #0x8
100cc0ee4:     	add	x3, x8, #0x10
100cc0ee8:     	mov	x0, x22
100cc0eec:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100cc0ef0:     	ldr	x24, [sp, #0x58]
100cc0ef4:     	ldr	x28, [x22, #0x140]
100cc0ef8:     	mov	w1, #0x2b               ; =43
100cc0efc:     	cmp	x28, x24
100cc0f00:     	b.eq	0x100cc1008 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xbc0>
100cc0f04:     	ldr	x9, [sp, #0x28]
100cc0f08:     	cbz	x28, 0x100cc100c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xbc4>
100cc0f0c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc0f10:     	ldr	x8, [x8, #0x388]
100cc0f14:     	cmp	x28, x8
100cc0f18:     	b.eq	0x100cc100c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xbc4>
100cc0f1c:     	mov	x0, x28
100cc0f20:     	mov	x8, x0
100cc0f24:     	ldr	x0, [x0, #0x30]
100cc0f28:     	cbz	x0, 0x100cc0f58 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xb10>
100cc0f2c:     	cmp	x0, x24
100cc0f30:     	b.ne	0x100cc0f20 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xad8>
100cc0f34:     	str	xzr, [x8, #0x30]
100cc0f38:     	ldr	x8, [x0]
100cc0f3c:     	subs	x8, x8, #0x1
100cc0f40:     	str	x8, [x0]
100cc0f44:     	b.ne	0x100cc0f58 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xb10>
100cc0f48:     	ldr	x8, [x0, #0x8]
100cc0f4c:     	ldr	x8, [x8, #0x30]
100cc0f50:     	blr	x8
100cc0f54:     	ldr	x9, [sp, #0x28]
100cc0f58:     	ldr	x8, [x28]
100cc0f5c:     	add	x8, x8, #0x1
100cc0f60:     	str	x8, [x28]
100cc0f64:     	ldr	x0, [x24, #0x30]
100cc0f68:     	str	x28, [x24, #0x30]
100cc0f6c:     	cbz	x0, 0x100cc0f90 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xb48>
100cc0f70:     	ldr	x8, [x0]
100cc0f74:     	subs	x8, x8, #0x1
100cc0f78:     	str	x8, [x0]
100cc0f7c:     	b.ne	0x100cc0f90 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xb48>
100cc0f80:     	ldr	x8, [x0, #0x8]
100cc0f84:     	ldr	x8, [x8, #0x30]
100cc0f88:     	blr	x8
100cc0f8c:     	ldr	x9, [sp, #0x28]
100cc0f90:     	mov	w1, #0x2b               ; =43
100cc0f94:     	b	0x100cc1164 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xd1c>
100cc0f98:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc0f9c:     	ldr	x9, [x9, #0x1c0]
100cc0fa0:     	ldr	x0, [x9]
100cc0fa4:     	ldr	x8, [x8, #0x18]
100cc0fa8:     	str	x8, [sp]
100cc0fac:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cc0fb0:     	add	x1, x1, #0x9e9
100cc0fb4:     	bl	0x102592940 <dyld_stub_binder+0x102592940>
100cc0fb8:     	b	0x100cc0fec <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xba4>
100cc0fbc:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100cc0fc0:     	add	x0, x0, #0xa31
100cc0fc4:     	mov	x1, x25
100cc0fc8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100cc0fcc:     	b	0x100cc0fec <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xba4>
100cc0fd0:     	ldr	x2, [x25, #0x18]
100cc0fd4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc0fd8:     	ldr	x8, [x8, #0x1c0]
100cc0fdc:     	ldr	x0, [x8]
100cc0fe0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cc0fe4:     	add	x1, x1, #0xa12
100cc0fe8:     	bl	0x10240f270 <_SET_CURRENT_EXCEPTION_TYPE0_FORMAT1>
100cc0fec:     	ldur	x8, [x22, #0x60]
100cc0ff0:     	str	x8, [sp, #0x50]
100cc0ff4:     	mov	w1, #0x2b               ; =43
100cc0ff8:     	ldp	x8, x9, [x22, #0x68]
100cc0ffc:     	stp	x8, x9, [sp, #0x58]
100cc1000:     	stp	xzr, xzr, [x22, #0x68]
100cc1004:     	stur	xzr, [x22, #0x60]
100cc1008:     	ldr	x9, [sp, #0x28]
100cc100c:     	ldr	q0, [sp, #0x50]
100cc1010:     	str	q0, [sp, #0x70]
100cc1014:     	ldr	x8, [sp, #0x60]
100cc1018:     	str	x8, [sp, #0x80]
100cc101c:     	stp	xzr, xzr, [sp, #0x58]
100cc1020:     	str	xzr, [sp, #0x50]
100cc1024:     	b	0x100cc1180 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xd38>
100cc1028:     	ldur	x8, [x22, #0x60]
100cc102c:     	str	x8, [sp, #0x50]
100cc1030:     	mov	w1, #0x2a               ; =42
100cc1034:     	b	0x100cc0ff8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xbb0>
100cc1038:     	str	xzr, [x22, #0x90]
100cc103c:     	mov	x0, x22
100cc1040:     	bl	0x100cc0398 <_SET_CURRENT_EXCEPTION_TYPE0>
100cc1044:     	ldr	x8, [x22, #0x60]
100cc1048:     	str	x8, [sp, #0x50]
100cc104c:     	mov	w1, #0x28               ; =40
100cc1050:     	b	0x100cc0ff8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xbb0>
100cc1054:     	mov	x28, #0x0               ; =0
100cc1058:     	mov	x24, #0x0               ; =0
100cc105c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100cc1060:     	add	x0, x0, #0x9c7
100cc1064:     	ldr	x1, [sp, #0x28]
100cc1068:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100cc106c:     	mov	x25, x28
100cc1070:     	mov	x27, x24
100cc1074:     	mov	x0, x22
100cc1078:     	bl	0x100cc0100 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100cc107c:     	tbz	w0, #0x0, 0x100cc1144 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xcfc>
100cc1080:     	ldr	x0, [sp, #0x28]
100cc1084:     	cbz	x27, 0x100cc10ac <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xc64>
100cc1088:     	ldr	x8, [x27]
100cc108c:     	subs	x8, x8, #0x1
100cc1090:     	str	x8, [x27]
100cc1094:     	b.ne	0x100cc10ac <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xc64>
100cc1098:     	ldr	x8, [x27, #0x8]
100cc109c:     	ldr	x8, [x8, #0x30]
100cc10a0:     	mov	x0, x27
100cc10a4:     	blr	x8
100cc10a8:     	ldr	x0, [sp, #0x28]
100cc10ac:     	ldr	x8, [x0]
100cc10b0:     	subs	x8, x8, #0x1
100cc10b4:     	str	x8, [x0]
100cc10b8:     	b.ne	0x100cc10c8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xc80>
100cc10bc:     	ldr	x8, [x0, #0x8]
100cc10c0:     	ldr	x8, [x8, #0x30]
100cc10c4:     	blr	x8
100cc10c8:     	cbz	x21, 0x100cc11e8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xda0>
100cc10cc:     	ldr	x8, [x21]
100cc10d0:     	add	x8, x8, #0x1
100cc10d4:     	str	x8, [x21]
100cc10d8:     	ldr	x8, [x22, #0x38]
100cc10dc:     	ldr	x9, [x8, #0x8]
100cc10e0:     	ldp	x22, x9, [x9, #0x28]
100cc10e4:     	str	x9, [x8, #0x8]
100cc10e8:     	mov	w8, #-0x1               ; =-1
100cc10ec:     	str	w8, [x22, #0x40]
100cc10f0:     	ldr	x0, [x22, #0x10]
100cc10f4:     	cbz	x0, 0x100cc1118 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xcd0>
100cc10f8:     	str	xzr, [x22, #0x10]
100cc10fc:     	ldr	x8, [x0]
100cc1100:     	subs	x8, x8, #0x1
100cc1104:     	str	x8, [x0]
100cc1108:     	b.ne	0x100cc1118 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xcd0>
100cc110c:     	ldr	x8, [x0, #0x8]
100cc1110:     	ldr	x8, [x8, #0x30]
100cc1114:     	blr	x8
100cc1118:     	ldr	x8, [x22]
100cc111c:     	subs	x8, x8, #0x1
100cc1120:     	str	x8, [x22]
100cc1124:     	b.eq	0x100cc12c8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xe80>
100cc1128:     	str	xzr, [x22, #0x88]
100cc112c:     	ldr	x8, [x21]
100cc1130:     	subs	x8, x8, #0x1
100cc1134:     	str	x8, [x21]
100cc1138:     	b.eq	0x100cc12ec <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xea4>
100cc113c:     	cbnz	x27, 0x100cc1300 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xeb8>
100cc1140:     	b	0x100cc1320 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xed8>
100cc1144:     	ldr	q0, [x22, #0x60]
100cc1148:     	str	q0, [sp, #0x50]
100cc114c:     	ldr	x8, [x22, #0x70]
100cc1150:     	str	x8, [sp, #0x60]
100cc1154:     	stp	xzr, xzr, [x22, #0x68]
100cc1158:     	stur	xzr, [x22, #0x60]
100cc115c:     	mov	w1, #0x28               ; =40
100cc1160:     	ldr	x9, [sp, #0x28]
100cc1164:     	ldr	q0, [sp, #0x50]
100cc1168:     	str	q0, [sp, #0x70]
100cc116c:     	ldr	x8, [sp, #0x60]
100cc1170:     	str	x8, [sp, #0x80]
100cc1174:     	stp	xzr, xzr, [sp, #0x58]
100cc1178:     	str	xzr, [sp, #0x50]
100cc117c:     	cbz	x27, 0x100cc11ac <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xd64>
100cc1180:     	ldr	x8, [x27]
100cc1184:     	subs	x8, x8, #0x1
100cc1188:     	str	x8, [x27]
100cc118c:     	b.ne	0x100cc11ac <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xd64>
100cc1190:     	ldr	x8, [x27, #0x8]
100cc1194:     	ldr	x8, [x8, #0x30]
100cc1198:     	mov	x0, x27
100cc119c:     	mov	x24, x1
100cc11a0:     	blr	x8
100cc11a4:     	ldr	x9, [sp, #0x28]
100cc11a8:     	mov	x1, x24
100cc11ac:     	ldr	x8, [x9]
100cc11b0:     	subs	x8, x8, #0x1
100cc11b4:     	str	x8, [x9]
100cc11b8:     	b.ne	0x100cc11d4 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xd8c>
100cc11bc:     	ldr	x8, [x9, #0x8]
100cc11c0:     	ldr	x8, [x8, #0x30]
100cc11c4:     	mov	x0, x9
100cc11c8:     	mov	x24, x1
100cc11cc:     	blr	x8
100cc11d0:     	mov	x1, x24
100cc11d4:     	ldr	q0, [sp, #0x70]
100cc11d8:     	str	q0, [sp, #0x50]
100cc11dc:     	ldr	x8, [sp, #0x80]
100cc11e0:     	str	x8, [sp, #0x60]
100cc11e4:     	b	0x100cc05ac <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x164>
100cc11e8:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc11ec:     	ldr	x2, [x8, #0x568]
100cc11f0:     	add	x1, sp, #0x50
100cc11f4:     	mov	x0, x22
100cc11f8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100cc11fc:     	ldr	x8, [sp, #0x50]
100cc1200:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc1204:     	ldr	x9, [x9, #0x388]
100cc1208:     	cmp	x8, x9
100cc120c:     	b.eq	0x100cc1234 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xdec>
100cc1210:     	cbz	x8, 0x100cc1234 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xdec>
100cc1214:     	add	x8, sp, #0x50
100cc1218:     	add	x1, sp, #0x50
100cc121c:     	orr	x2, x8, #0x8
100cc1220:     	add	x3, x8, #0x10
100cc1224:     	mov	x0, x22
100cc1228:     	mov	x24, x9
100cc122c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100cc1230:     	mov	x9, x24
100cc1234:     	ldr	x24, [sp, #0x58]
100cc1238:     	ldr	x28, [x22, #0x140]
100cc123c:     	mov	w1, #0x2c               ; =44
100cc1240:     	cmp	x28, x24
100cc1244:     	b.eq	0x100cc05ac <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x164>
100cc1248:     	cbz	x28, 0x100cc05ac <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x164>
100cc124c:     	cmp	x28, x9
100cc1250:     	b.eq	0x100cc05ac <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x164>
100cc1254:     	mov	x0, x28
100cc1258:     	mov	x8, x0
100cc125c:     	ldr	x0, [x0, #0x30]
100cc1260:     	cbz	x0, 0x100cc128c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xe44>
100cc1264:     	cmp	x0, x24
100cc1268:     	b.ne	0x100cc1258 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xe10>
100cc126c:     	str	xzr, [x8, #0x30]
100cc1270:     	ldr	x8, [x0]
100cc1274:     	subs	x8, x8, #0x1
100cc1278:     	str	x8, [x0]
100cc127c:     	b.ne	0x100cc128c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xe44>
100cc1280:     	ldr	x8, [x0, #0x8]
100cc1284:     	ldr	x8, [x8, #0x30]
100cc1288:     	blr	x8
100cc128c:     	ldr	x8, [x28]
100cc1290:     	add	x8, x8, #0x1
100cc1294:     	str	x8, [x28]
100cc1298:     	ldr	x0, [x24, #0x30]
100cc129c:     	str	x28, [x24, #0x30]
100cc12a0:     	cbz	x0, 0x100cc12c0 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xe78>
100cc12a4:     	ldr	x8, [x0]
100cc12a8:     	subs	x8, x8, #0x1
100cc12ac:     	str	x8, [x0]
100cc12b0:     	b.ne	0x100cc12c0 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xe78>
100cc12b4:     	ldr	x8, [x0, #0x8]
100cc12b8:     	ldr	x8, [x8, #0x30]
100cc12bc:     	blr	x8
100cc12c0:     	mov	w1, #0x2c               ; =44
100cc12c4:     	b	0x100cc05ac <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x164>
100cc12c8:     	ldr	x8, [x22, #0x8]
100cc12cc:     	ldr	x8, [x8, #0x30]
100cc12d0:     	mov	x0, x22
100cc12d4:     	blr	x8
100cc12d8:     	str	xzr, [x22, #0x88]
100cc12dc:     	ldr	x8, [x21]
100cc12e0:     	subs	x8, x8, #0x1
100cc12e4:     	str	x8, [x21]
100cc12e8:     	b.ne	0x100cc113c <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xcf4>
100cc12ec:     	ldr	x8, [x21, #0x8]
100cc12f0:     	ldr	x8, [x8, #0x30]
100cc12f4:     	mov	x0, x21
100cc12f8:     	blr	x8
100cc12fc:     	cbz	x27, 0x100cc1320 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xed8>
100cc1300:     	ldr	x8, [x27]
100cc1304:     	subs	x8, x8, #0x1
100cc1308:     	str	x8, [x27]
100cc130c:     	b.ne	0x100cc1320 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xed8>
100cc1310:     	ldr	x8, [x27, #0x8]
100cc1314:     	ldr	x8, [x8, #0x30]
100cc1318:     	mov	x0, x27
100cc131c:     	blr	x8
100cc1320:     	cbz	x25, 0x100cc1344 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xefc>
100cc1324:     	ldr	x8, [x25]
100cc1328:     	subs	x8, x8, #0x1
100cc132c:     	str	x8, [x25]
100cc1330:     	b.ne	0x100cc1344 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0xefc>
100cc1334:     	ldr	x8, [x25, #0x8]
100cc1338:     	ldr	x8, [x8, #0x30]
100cc133c:     	mov	x0, x25
100cc1340:     	blr	x8
100cc1344:     	ldr	x8, [x20]
100cc1348:     	subs	x8, x8, #0x1
100cc134c:     	str	x8, [x20]
100cc1350:     	b.ne	0x100cc07d8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x390>
100cc1354:     	ldr	x8, [x20, #0x8]
100cc1358:     	ldr	x8, [x8, #0x30]
100cc135c:     	mov	x0, x20
100cc1360:     	blr	x8
100cc1364:     	b	0x100cc07d8 <_impl_backend$services$model_catalog_route_service$$$function__4__cache_request_headers+0x390>
100cc1368:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cc136c <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query>:
100cc136c:     	sub	sp, sp, #0xa0
100cc1370:     	stp	x26, x25, [sp, #0x50]
100cc1374:     	stp	x24, x23, [sp, #0x60]
100cc1378:     	stp	x22, x21, [sp, #0x70]
100cc137c:     	stp	x20, x19, [sp, #0x80]
100cc1380:     	stp	x29, x30, [sp, #0x90]
100cc1384:     	add	x29, sp, #0x90
100cc1388:     	mov	x20, x0
100cc138c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc1390:     	ldr	x8, [x8, #0x10]
100cc1394:     	ldr	x8, [x8]
100cc1398:     	str	x8, [sp, #0x48]
100cc139c:     	ldr	x19, [x2]
100cc13a0:     	stp	xzr, xzr, [sp, #0x10]
100cc13a4:     	str	xzr, [sp, #0x20]
100cc13a8:     	adrp	x25, 0x10261b000 <__MergedGlobals.220+0x128>
100cc13ac:     	ldr	x21, [x25, #0x4e0]
100cc13b0:     	cbz	x21, 0x100cc13f0 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x84>
100cc13b4:     	ldr	x8, [x21]
100cc13b8:     	cmp	x8, #0x2
100cc13bc:     	b.lt	0x100cc13cc <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x60>
100cc13c0:     	sub	x8, x8, #0x1
100cc13c4:     	str	x8, [x21]
100cc13c8:     	b	0x100cc13f0 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x84>
100cc13cc:     	ldr	x9, [x21, #0x10]
100cc13d0:     	cbz	x9, 0x100cc1418 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0xac>
100cc13d4:     	subs	x8, x8, #0x1
100cc13d8:     	str	x8, [x21]
100cc13dc:     	b.ne	0x100cc13f0 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x84>
100cc13e0:     	ldr	x8, [x21, #0x8]
100cc13e4:     	ldr	x8, [x8, #0x30]
100cc13e8:     	mov	x0, x21
100cc13ec:     	blr	x8
100cc13f0:     	adrp	x22, 0x10261b000 <__MergedGlobals.220+0x128>
100cc13f4:     	add	x22, x22, #0x4b0
100cc13f8:     	ldr	x1, [x22]
100cc13fc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cc1400:     	ldr	x2, [x8, #0xcf0]
100cc1404:     	mov	x0, x20
100cc1408:     	mov	w3, #0x10               ; =16
100cc140c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cc1410:     	mov	x21, x0
100cc1414:     	str	x0, [x22, #0x30]
100cc1418:     	ldr	x9, [x20, #0x38]
100cc141c:     	add	x10, x21, #0x58
100cc1420:     	ldr	x8, [x9, #0x8]
100cc1424:     	str	x8, [x21, #0x88]
100cc1428:     	str	x10, [x9, #0x8]
100cc142c:     	cbz	x8, 0x100cc1478 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x10c>
100cc1430:     	ldrb	w9, [x8, #0x45]
100cc1434:     	cmp	w9, #0x1
100cc1438:     	b.eq	0x100cc1458 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0xec>
100cc143c:     	ldr	x9, [x8, #0x38]
100cc1440:     	ldr	x10, [x8, #0x20]
100cc1444:     	ldrsw	x11, [x10, #0xa8]
100cc1448:     	add	x10, x10, x11, lsl #1
100cc144c:     	add	x10, x10, #0xb8
100cc1450:     	cmp	x9, x10
100cc1454:     	b.lo	0x100cc1478 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x10c>
100cc1458:     	ldr	x9, [x21, #0x80]
100cc145c:     	cbz	x9, 0x100cc1478 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x10c>
100cc1460:     	ldr	x8, [x8, #0x28]
100cc1464:     	str	x8, [x9, #0x10]
100cc1468:     	cbz	x8, 0x100cc1478 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x10c>
100cc146c:     	ldr	x9, [x8]
100cc1470:     	add	x9, x9, #0x1
100cc1474:     	str	x9, [x8]
100cc1478:     	str	wzr, [x21, #0x40]
100cc147c:     	ldr	x8, [x21]
100cc1480:     	add	x8, x8, #0x1
100cc1484:     	str	x8, [x21]
100cc1488:     	bl	0x100cc1b38 <_module_var_accessor_backend$services$model_catalog_route_service$urllib>
100cc148c:     	cbz	x0, 0x100cc1b04 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x798>
100cc1490:     	mov	x1, x0
100cc1494:     	adrp	x26, 0x10261b000 <__MergedGlobals.220+0x128>
100cc1498:     	ldr	x2, [x26, #0x578]
100cc149c:     	mov	x0, x20
100cc14a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc14a4:     	mov	x22, x0
100cc14a8:     	cbz	x0, 0x100cc17ec <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x480>
100cc14ac:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc14b0:     	ldr	x2, [x8, #0x580]
100cc14b4:     	mov	x0, x20
100cc14b8:     	mov	x1, x22
100cc14bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc14c0:     	mov	x23, x0
100cc14c4:     	ldr	x8, [x22]
100cc14c8:     	subs	x8, x8, #0x1
100cc14cc:     	str	x8, [x22]
100cc14d0:     	b.eq	0x100cc1538 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x1cc>
100cc14d4:     	cbz	x23, 0x100cc154c <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x1e0>
100cc14d8:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc14dc:     	ldr	x0, [x0, #0x3a0]
100cc14e0:     	cmp	x19, x0
100cc14e4:     	b.eq	0x100cc15c0 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x254>
100cc14e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc14ec:     	ldr	x8, [x8, #0x380]
100cc14f0:     	cmp	x19, x8
100cc14f4:     	b.eq	0x100cc15b4 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x248>
100cc14f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc14fc:     	ldr	x8, [x8, #0x388]
100cc1500:     	cmp	x19, x8
100cc1504:     	b.eq	0x100cc15b4 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x248>
100cc1508:     	ldr	x8, [x19, #0x8]
100cc150c:     	ldr	x9, [x8, #0x60]
100cc1510:     	cbz	x9, 0x100cc1554 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x1e8>
100cc1514:     	ldr	x9, [x9, #0x48]
100cc1518:     	cbz	x9, 0x100cc1554 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x1e8>
100cc151c:     	mov	x0, x19
100cc1520:     	blr	x9
100cc1524:     	sxtw	x8, w0
100cc1528:     	mov	x0, x19
100cc152c:     	cmp	x8, #0x0
100cc1530:     	b.gt	0x100cc15c0 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x254>
100cc1534:     	b	0x100cc15b0 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x244>
100cc1538:     	ldr	x8, [x22, #0x8]
100cc153c:     	ldr	x8, [x8, #0x30]
100cc1540:     	mov	x0, x22
100cc1544:     	blr	x8
100cc1548:     	cbnz	x23, 0x100cc14d8 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x16c>
100cc154c:     	mov	x22, #0x0               ; =0
100cc1550:     	b	0x100cc17ec <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x480>
100cc1554:     	ldr	x9, [x8, #0x70]
100cc1558:     	cbz	x9, 0x100cc1580 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x214>
100cc155c:     	ldr	x9, [x9]
100cc1560:     	cbz	x9, 0x100cc1580 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x214>
100cc1564:     	mov	x0, x19
100cc1568:     	blr	x9
100cc156c:     	mov	x8, x0
100cc1570:     	mov	x0, x19
100cc1574:     	cmp	x8, #0x0
100cc1578:     	b.gt	0x100cc15c0 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x254>
100cc157c:     	b	0x100cc15b0 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x244>
100cc1580:     	ldr	x8, [x8, #0x68]
100cc1584:     	mov	x0, x19
100cc1588:     	cbz	x8, 0x100cc15c0 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x254>
100cc158c:     	ldr	x8, [x8]
100cc1590:     	mov	x0, x19
100cc1594:     	cbz	x8, 0x100cc15c0 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x254>
100cc1598:     	mov	x0, x19
100cc159c:     	blr	x8
100cc15a0:     	mov	x8, x0
100cc15a4:     	mov	x0, x19
100cc15a8:     	cmp	x8, #0x0
100cc15ac:     	b.gt	0x100cc15c0 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x254>
100cc15b0:     	cbnz	x8, 0x100cc1778 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x40c>
100cc15b4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cc15b8:     	add	x8, x8, #0xf78
100cc15bc:     	ldr	x0, [x8, #0x48]
100cc15c0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100cc15c4:     	cbz	x0, 0x100cc1778 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x40c>
100cc15c8:     	mov	x24, x0
100cc15cc:     	mov	w8, #0x30               ; =48
100cc15d0:     	str	w8, [x21, #0x28]
100cc15d4:     	mov	x0, x20
100cc15d8:     	mov	x1, x23
100cc15dc:     	mov	x2, x24
100cc15e0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100cc15e4:     	mov	x22, x0
100cc15e8:     	ldr	x8, [x23]
100cc15ec:     	subs	x8, x8, #0x1
100cc15f0:     	str	x8, [x23]
100cc15f4:     	b.eq	0x100cc17b8 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x44c>
100cc15f8:     	ldr	x8, [x24]
100cc15fc:     	subs	x8, x8, #0x1
100cc1600:     	str	x8, [x24]
100cc1604:     	b.eq	0x100cc17d8 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x46c>
100cc1608:     	cbz	x22, 0x100cc17ec <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x480>
100cc160c:     	bl	0x100cc1b38 <_module_var_accessor_backend$services$model_catalog_route_service$urllib>
100cc1610:     	cbz	x0, 0x100cc1b1c <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x7b0>
100cc1614:     	mov	x1, x0
100cc1618:     	ldr	x2, [x26, #0x578]
100cc161c:     	mov	x0, x20
100cc1620:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc1624:     	cbz	x0, 0x100cc1ae4 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x778>
100cc1628:     	mov	x24, x0
100cc162c:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc1630:     	ldr	x2, [x8, #0x588]
100cc1634:     	mov	x0, x20
100cc1638:     	mov	x1, x24
100cc163c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc1640:     	mov	x23, x0
100cc1644:     	ldr	x8, [x24]
100cc1648:     	subs	x8, x8, #0x1
100cc164c:     	str	x8, [x24]
100cc1650:     	b.ne	0x100cc1664 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x2f8>
100cc1654:     	ldr	x8, [x24, #0x8]
100cc1658:     	ldr	x8, [x8, #0x30]
100cc165c:     	mov	x0, x24
100cc1660:     	blr	x8
100cc1664:     	cbz	x23, 0x100cc1ae4 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x778>
100cc1668:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc166c:     	ldr	x2, [x8, #0x590]
100cc1670:     	mov	x0, x20
100cc1674:     	mov	x1, x22
100cc1678:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc167c:     	cbz	x0, 0x100cc1a60 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x6f4>
100cc1680:     	mov	x24, x0
100cc1684:     	mov	w8, #0x31               ; =49
100cc1688:     	str	w8, [x21, #0x28]
100cc168c:     	str	x0, [sp, #0x30]
100cc1690:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc1694:     	add	x8, x8, #0x598
100cc1698:     	ldp	x9, x4, [x8]
100cc169c:     	add	x2, sp, #0x30
100cc16a0:     	add	x3, x9, #0x18
100cc16a4:     	mov	x0, x20
100cc16a8:     	mov	x1, x23
100cc16ac:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100cc16b0:     	ldr	x8, [x23]
100cc16b4:     	subs	x8, x8, #0x1
100cc16b8:     	str	x8, [x23]
100cc16bc:     	b.eq	0x100cc1aa0 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x734>
100cc16c0:     	ldr	x8, [x24]
100cc16c4:     	subs	x8, x8, #0x1
100cc16c8:     	str	x8, [x24]
100cc16cc:     	b.eq	0x100cc1ac8 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x75c>
100cc16d0:     	cbz	x0, 0x100cc1ae4 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x778>
100cc16d4:     	ldr	x8, [x20, #0x38]
100cc16d8:     	ldr	x9, [x8, #0x8]
100cc16dc:     	ldp	x20, x9, [x9, #0x28]
100cc16e0:     	str	x9, [x8, #0x8]
100cc16e4:     	mov	w8, #-0x1               ; =-1
100cc16e8:     	str	w8, [x20, #0x40]
100cc16ec:     	ldr	x8, [x20, #0x10]
100cc16f0:     	cbz	x8, 0x100cc1720 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x3b4>
100cc16f4:     	str	xzr, [x20, #0x10]
100cc16f8:     	ldr	x9, [x8]
100cc16fc:     	subs	x9, x9, #0x1
100cc1700:     	str	x9, [x8]
100cc1704:     	b.ne	0x100cc1720 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x3b4>
100cc1708:     	ldr	x9, [x8, #0x8]
100cc170c:     	ldr	x9, [x9, #0x30]
100cc1710:     	mov	x21, x0
100cc1714:     	mov	x0, x8
100cc1718:     	blr	x9
100cc171c:     	mov	x0, x21
100cc1720:     	ldr	x8, [x20]
100cc1724:     	subs	x8, x8, #0x1
100cc1728:     	str	x8, [x20]
100cc172c:     	b.ne	0x100cc1748 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x3dc>
100cc1730:     	ldr	x8, [x20, #0x8]
100cc1734:     	ldr	x8, [x8, #0x30]
100cc1738:     	mov	x21, x0
100cc173c:     	mov	x0, x20
100cc1740:     	blr	x8
100cc1744:     	mov	x0, x21
100cc1748:     	str	xzr, [x20, #0x88]
100cc174c:     	ldr	x8, [x22]
100cc1750:     	subs	x8, x8, #0x1
100cc1754:     	str	x8, [x22]
100cc1758:     	b.ne	0x100cc19e4 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x678>
100cc175c:     	ldr	x8, [x22, #0x8]
100cc1760:     	ldr	x8, [x8, #0x30]
100cc1764:     	mov	x20, x0
100cc1768:     	mov	x0, x22
100cc176c:     	blr	x8
100cc1770:     	mov	x0, x20
100cc1774:     	b	0x100cc19e4 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x678>
100cc1778:     	ldr	q0, [x20, #0x60]
100cc177c:     	str	q0, [sp, #0x10]
100cc1780:     	ldr	x8, [x20, #0x70]
100cc1784:     	str	x8, [sp, #0x20]
100cc1788:     	stp	xzr, xzr, [x20, #0x68]
100cc178c:     	str	xzr, [x20, #0x60]
100cc1790:     	ldr	x8, [x23]
100cc1794:     	subs	x8, x8, #0x1
100cc1798:     	str	x8, [x23]
100cc179c:     	b.ne	0x100cc17b0 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x444>
100cc17a0:     	ldr	x8, [x23, #0x8]
100cc17a4:     	ldr	x8, [x8, #0x30]
100cc17a8:     	mov	x0, x23
100cc17ac:     	blr	x8
100cc17b0:     	mov	x22, #0x0               ; =0
100cc17b4:     	b	0x100cc1804 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x498>
100cc17b8:     	ldr	x8, [x23, #0x8]
100cc17bc:     	ldr	x8, [x8, #0x30]
100cc17c0:     	mov	x0, x23
100cc17c4:     	blr	x8
100cc17c8:     	ldr	x8, [x24]
100cc17cc:     	subs	x8, x8, #0x1
100cc17d0:     	str	x8, [x24]
100cc17d4:     	b.ne	0x100cc1608 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x29c>
100cc17d8:     	ldr	x8, [x24, #0x8]
100cc17dc:     	ldr	x8, [x8, #0x30]
100cc17e0:     	mov	x0, x24
100cc17e4:     	blr	x8
100cc17e8:     	cbnz	x22, 0x100cc160c <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x2a0>
100cc17ec:     	ldr	q0, [x20, #0x60]
100cc17f0:     	str	q0, [sp, #0x10]
100cc17f4:     	ldr	x8, [x20, #0x70]
100cc17f8:     	str	x8, [sp, #0x20]
100cc17fc:     	stp	xzr, xzr, [x20, #0x68]
100cc1800:     	str	xzr, [x20, #0x60]
100cc1804:     	mov	w1, #0x30               ; =48
100cc1808:     	ldr	x23, [sp, #0x20]
100cc180c:     	cbz	x23, 0x100cc1840 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x4d4>
100cc1810:     	ldr	x8, [x23, #0x18]
100cc1814:     	cmp	x8, x21
100cc1818:     	b.eq	0x100cc187c <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x510>
100cc181c:     	mov	x0, x21
100cc1820:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cc1824:     	str	x23, [x0, #0x10]
100cc1828:     	ldr	x8, [x23]
100cc182c:     	add	x8, x8, #0x1
100cc1830:     	str	x8, [x23]
100cc1834:     	ldr	x8, [sp, #0x20]
100cc1838:     	cbnz	x8, 0x100cc1850 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x4e4>
100cc183c:     	b	0x100cc1878 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x50c>
100cc1840:     	mov	x0, x21
100cc1844:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cc1848:     	ldr	x8, [sp, #0x20]
100cc184c:     	cbz	x8, 0x100cc1878 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x50c>
100cc1850:     	ldr	x9, [x8]
100cc1854:     	subs	x9, x9, #0x1
100cc1858:     	str	x9, [x8]
100cc185c:     	b.ne	0x100cc1878 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x50c>
100cc1860:     	ldr	x9, [x8, #0x8]
100cc1864:     	ldr	x9, [x9, #0x30]
100cc1868:     	mov	x23, x0
100cc186c:     	mov	x0, x8
100cc1870:     	blr	x9
100cc1874:     	mov	x0, x23
100cc1878:     	str	x0, [sp, #0x20]
100cc187c:     	stp	x19, x22, [sp]
100cc1880:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cc1884:     	add	x1, x1, #0x9e6
100cc1888:     	mov	x0, x21
100cc188c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cc1890:     	ldr	x0, [x25, #0x4e0]
100cc1894:     	cmp	x21, x0
100cc1898:     	b.ne	0x100cc18bc <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x550>
100cc189c:     	ldr	x8, [x0]
100cc18a0:     	subs	x8, x8, #0x1
100cc18a4:     	str	x8, [x0]
100cc18a8:     	b.ne	0x100cc18b8 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x54c>
100cc18ac:     	ldr	x8, [x0, #0x8]
100cc18b0:     	ldr	x8, [x8, #0x30]
100cc18b4:     	blr	x8
100cc18b8:     	str	xzr, [x25, #0x4e0]
100cc18bc:     	ldr	x8, [x20, #0x38]
100cc18c0:     	ldr	x9, [x8, #0x8]
100cc18c4:     	ldp	x21, x9, [x9, #0x28]
100cc18c8:     	str	x9, [x8, #0x8]
100cc18cc:     	mov	w8, #-0x1               ; =-1
100cc18d0:     	str	w8, [x21, #0x40]
100cc18d4:     	ldr	x0, [x21, #0x10]
100cc18d8:     	cbz	x0, 0x100cc18f0 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x584>
100cc18dc:     	str	xzr, [x21, #0x10]
100cc18e0:     	ldr	x8, [x0]
100cc18e4:     	subs	x8, x8, #0x1
100cc18e8:     	str	x8, [x0]
100cc18ec:     	b.eq	0x100cc1a40 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x6d4>
100cc18f0:     	ldr	x8, [x21]
100cc18f4:     	subs	x8, x8, #0x1
100cc18f8:     	str	x8, [x21]
100cc18fc:     	b.ne	0x100cc1910 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x5a4>
100cc1900:     	ldr	x8, [x21, #0x8]
100cc1904:     	ldr	x8, [x8, #0x30]
100cc1908:     	mov	x0, x21
100cc190c:     	blr	x8
100cc1910:     	str	xzr, [x21, #0x88]
100cc1914:     	ldr	q0, [sp, #0x10]
100cc1918:     	str	q0, [sp, #0x30]
100cc191c:     	ldr	x8, [sp, #0x20]
100cc1920:     	str	x8, [sp, #0x40]
100cc1924:     	stp	xzr, xzr, [sp, #0x10]
100cc1928:     	str	xzr, [sp, #0x20]
100cc192c:     	cbz	x22, 0x100cc1950 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x5e4>
100cc1930:     	ldr	x8, [x22]
100cc1934:     	subs	x8, x8, #0x1
100cc1938:     	str	x8, [x22]
100cc193c:     	b.ne	0x100cc1950 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x5e4>
100cc1940:     	ldr	x8, [x22, #0x8]
100cc1944:     	ldr	x8, [x8, #0x30]
100cc1948:     	mov	x0, x22
100cc194c:     	blr	x8
100cc1950:     	ldr	q0, [sp, #0x30]
100cc1954:     	str	q0, [sp, #0x10]
100cc1958:     	ldr	x8, [sp, #0x40]
100cc195c:     	str	x8, [sp, #0x20]
100cc1960:     	ldr	x8, [x19]
100cc1964:     	subs	x8, x8, #0x1
100cc1968:     	str	x8, [x19]
100cc196c:     	b.ne	0x100cc1980 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x614>
100cc1970:     	ldr	x8, [x19, #0x8]
100cc1974:     	ldr	x8, [x8, #0x30]
100cc1978:     	mov	x0, x19
100cc197c:     	blr	x8
100cc1980:     	ldr	x8, [sp, #0x20]
100cc1984:     	ldp	x0, x21, [x20, #0x60]
100cc1988:     	ldr	x19, [x20, #0x70]
100cc198c:     	ldr	q0, [sp, #0x10]
100cc1990:     	str	q0, [x20, #0x60]
100cc1994:     	str	x8, [x20, #0x70]
100cc1998:     	cbz	x0, 0x100cc19b8 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x64c>
100cc199c:     	ldr	x8, [x0]
100cc19a0:     	subs	x8, x8, #0x1
100cc19a4:     	str	x8, [x0]
100cc19a8:     	b.ne	0x100cc19b8 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x64c>
100cc19ac:     	ldr	x8, [x0, #0x8]
100cc19b0:     	ldr	x8, [x8, #0x30]
100cc19b4:     	blr	x8
100cc19b8:     	cbz	x21, 0x100cc19dc <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x670>
100cc19bc:     	ldr	x8, [x21]
100cc19c0:     	subs	x8, x8, #0x1
100cc19c4:     	str	x8, [x21]
100cc19c8:     	b.ne	0x100cc19dc <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x670>
100cc19cc:     	ldr	x8, [x21, #0x8]
100cc19d0:     	ldr	x8, [x8, #0x30]
100cc19d4:     	mov	x0, x21
100cc19d8:     	blr	x8
100cc19dc:     	mov	x0, #0x0                ; =0
100cc19e0:     	cbz	x19, 0x100cc1a0c <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x6a0>
100cc19e4:     	ldr	x8, [x19]
100cc19e8:     	subs	x8, x8, #0x1
100cc19ec:     	str	x8, [x19]
100cc19f0:     	b.ne	0x100cc1a0c <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x6a0>
100cc19f4:     	ldr	x8, [x19, #0x8]
100cc19f8:     	ldr	x8, [x8, #0x30]
100cc19fc:     	mov	x20, x0
100cc1a00:     	mov	x0, x19
100cc1a04:     	blr	x8
100cc1a08:     	mov	x0, x20
100cc1a0c:     	ldr	x8, [sp, #0x48]
100cc1a10:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc1a14:     	ldr	x9, [x9, #0x10]
100cc1a18:     	ldr	x9, [x9]
100cc1a1c:     	cmp	x9, x8
100cc1a20:     	b.ne	0x100cc1b34 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x7c8>
100cc1a24:     	ldp	x29, x30, [sp, #0x90]
100cc1a28:     	ldp	x20, x19, [sp, #0x80]
100cc1a2c:     	ldp	x22, x21, [sp, #0x70]
100cc1a30:     	ldp	x24, x23, [sp, #0x60]
100cc1a34:     	ldp	x26, x25, [sp, #0x50]
100cc1a38:     	add	sp, sp, #0xa0
100cc1a3c:     	ret
100cc1a40:     	ldr	x8, [x0, #0x8]
100cc1a44:     	ldr	x8, [x8, #0x30]
100cc1a48:     	blr	x8
100cc1a4c:     	ldr	x8, [x21]
100cc1a50:     	subs	x8, x8, #0x1
100cc1a54:     	str	x8, [x21]
100cc1a58:     	b.ne	0x100cc1910 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x5a4>
100cc1a5c:     	b	0x100cc1900 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x594>
100cc1a60:     	ldr	q0, [x20, #0x60]
100cc1a64:     	str	q0, [sp, #0x10]
100cc1a68:     	ldr	x8, [x20, #0x70]
100cc1a6c:     	str	x8, [sp, #0x20]
100cc1a70:     	stp	xzr, xzr, [x20, #0x68]
100cc1a74:     	str	xzr, [x20, #0x60]
100cc1a78:     	ldr	x8, [x23]
100cc1a7c:     	subs	x8, x8, #0x1
100cc1a80:     	str	x8, [x23]
100cc1a84:     	b.ne	0x100cc1a98 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x72c>
100cc1a88:     	ldr	x8, [x23, #0x8]
100cc1a8c:     	ldr	x8, [x8, #0x30]
100cc1a90:     	mov	x0, x23
100cc1a94:     	blr	x8
100cc1a98:     	mov	w1, #0x32               ; =50
100cc1a9c:     	b	0x100cc1808 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x49c>
100cc1aa0:     	ldr	x8, [x23, #0x8]
100cc1aa4:     	ldr	x8, [x8, #0x30]
100cc1aa8:     	mov	x26, x0
100cc1aac:     	mov	x0, x23
100cc1ab0:     	blr	x8
100cc1ab4:     	mov	x0, x26
100cc1ab8:     	ldr	x8, [x24]
100cc1abc:     	subs	x8, x8, #0x1
100cc1ac0:     	str	x8, [x24]
100cc1ac4:     	b.ne	0x100cc16d0 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x364>
100cc1ac8:     	ldr	x8, [x24, #0x8]
100cc1acc:     	ldr	x8, [x8, #0x30]
100cc1ad0:     	mov	x23, x0
100cc1ad4:     	mov	x0, x24
100cc1ad8:     	blr	x8
100cc1adc:     	mov	x0, x23
100cc1ae0:     	cbnz	x23, 0x100cc16d4 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x368>
100cc1ae4:     	ldr	q0, [x20, #0x60]
100cc1ae8:     	str	q0, [sp, #0x10]
100cc1aec:     	ldr	x8, [x20, #0x70]
100cc1af0:     	str	x8, [sp, #0x20]
100cc1af4:     	stp	xzr, xzr, [x20, #0x68]
100cc1af8:     	str	xzr, [x20, #0x60]
100cc1afc:     	mov	w1, #0x31               ; =49
100cc1b00:     	b	0x100cc1808 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x49c>
100cc1b04:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc1b08:     	ldr	x2, [x8, #0x570]
100cc1b0c:     	add	x1, sp, #0x10
100cc1b10:     	mov	x0, x20
100cc1b14:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cc1b18:     	b	0x100cc17b0 <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x444>
100cc1b1c:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc1b20:     	ldr	x2, [x8, #0x570]
100cc1b24:     	add	x1, sp, #0x10
100cc1b28:     	mov	x0, x20
100cc1b2c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100cc1b30:     	b	0x100cc1afc <_impl_backend$services$model_catalog_route_service$$$function__5__parse_query+0x790>
100cc1b34:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100cc1c5c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog>:
100cc1c5c:     	sub	sp, sp, #0x130
100cc1c60:     	stp	x28, x27, [sp, #0xd0]
100cc1c64:     	stp	x26, x25, [sp, #0xe0]
100cc1c68:     	stp	x24, x23, [sp, #0xf0]
100cc1c6c:     	stp	x22, x21, [sp, #0x100]
100cc1c70:     	stp	x20, x19, [sp, #0x110]
100cc1c74:     	stp	x29, x30, [sp, #0x120]
100cc1c78:     	add	x29, sp, #0x120
100cc1c7c:     	mov	x24, x0
100cc1c80:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc1c84:     	ldr	x8, [x8, #0x10]
100cc1c88:     	ldr	x8, [x8]
100cc1c8c:     	stur	x8, [x29, #-0x60]
100cc1c90:     	ldp	x25, x19, [x2]
100cc1c94:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc1c98:     	ldr	x21, [x8, #0x4f0]
100cc1c9c:     	cbz	x21, 0x100cc1cdc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x80>
100cc1ca0:     	ldr	x8, [x21]
100cc1ca4:     	cmp	x8, #0x2
100cc1ca8:     	b.lt	0x100cc1cb8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x5c>
100cc1cac:     	sub	x8, x8, #0x1
100cc1cb0:     	str	x8, [x21]
100cc1cb4:     	b	0x100cc1cdc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x80>
100cc1cb8:     	ldr	x9, [x21, #0x10]
100cc1cbc:     	cbz	x9, 0x100cc1d04 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xa8>
100cc1cc0:     	subs	x8, x8, #0x1
100cc1cc4:     	str	x8, [x21]
100cc1cc8:     	b.ne	0x100cc1cdc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x80>
100cc1ccc:     	ldr	x8, [x21, #0x8]
100cc1cd0:     	ldr	x8, [x8, #0x30]
100cc1cd4:     	mov	x0, x21
100cc1cd8:     	blr	x8
100cc1cdc:     	adrp	x20, 0x10261b000 <__MergedGlobals.220+0x128>
100cc1ce0:     	add	x20, x20, #0x498
100cc1ce4:     	ldr	x1, [x20]
100cc1ce8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cc1cec:     	ldr	x2, [x8, #0xcf0]
100cc1cf0:     	mov	x0, x24
100cc1cf4:     	mov	w3, #0x48               ; =72
100cc1cf8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cc1cfc:     	mov	x21, x0
100cc1d00:     	str	x0, [x20, #0x58]
100cc1d04:     	ldr	x9, [x24, #0x38]
100cc1d08:     	add	x10, x21, #0x58
100cc1d0c:     	ldr	x8, [x9, #0x8]
100cc1d10:     	str	x8, [x21, #0x88]
100cc1d14:     	str	x10, [x9, #0x8]
100cc1d18:     	cbz	x8, 0x100cc1d64 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x108>
100cc1d1c:     	ldrb	w9, [x8, #0x45]
100cc1d20:     	cmp	w9, #0x1
100cc1d24:     	b.eq	0x100cc1d44 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xe8>
100cc1d28:     	ldr	x9, [x8, #0x38]
100cc1d2c:     	ldr	x10, [x8, #0x20]
100cc1d30:     	ldrsw	x11, [x10, #0xa8]
100cc1d34:     	add	x10, x10, x11, lsl #1
100cc1d38:     	add	x10, x10, #0xb8
100cc1d3c:     	cmp	x9, x10
100cc1d40:     	b.lo	0x100cc1d64 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x108>
100cc1d44:     	ldr	x9, [x21, #0x80]
100cc1d48:     	cbz	x9, 0x100cc1d64 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x108>
100cc1d4c:     	ldr	x8, [x8, #0x28]
100cc1d50:     	str	x8, [x9, #0x10]
100cc1d54:     	cbz	x8, 0x100cc1d64 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x108>
100cc1d58:     	ldr	x9, [x8]
100cc1d5c:     	add	x9, x9, #0x1
100cc1d60:     	str	x9, [x8]
100cc1d64:     	str	wzr, [x21, #0x40]
100cc1d68:     	ldr	x8, [x21]
100cc1d6c:     	add	x8, x8, #0x1
100cc1d70:     	str	x8, [x21]
100cc1d74:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc1d78:     	ldr	x2, [x8, #0x5a8]
100cc1d7c:     	mov	x0, x24
100cc1d80:     	mov	x1, x25
100cc1d84:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc1d88:     	stp	x25, x24, [sp, #0x80]
100cc1d8c:     	str	x19, [sp, #0x90]
100cc1d90:     	cbz	x0, 0x100cc1edc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x280>
100cc1d94:     	mov	x20, x0
100cc1d98:     	adrp	x23, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100cc1d9c:     	add	x23, x23, #0xf78
100cc1da0:     	ldr	x2, [x23, #0x1d0]
100cc1da4:     	ldr	x3, [x23, #0x48]
100cc1da8:     	mov	x0, x24
100cc1dac:     	mov	x1, x19
100cc1db0:     	bl	0x10240d60c <_BUILTIN_GETATTR>
100cc1db4:     	cbz	x0, 0x100cc1e4c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1f0>
100cc1db8:     	mov	x22, x0
100cc1dbc:     	mov	w8, #0x38               ; =56
100cc1dc0:     	str	w8, [x21, #0x28]
100cc1dc4:     	mov	x0, x24
100cc1dc8:     	mov	x1, x20
100cc1dcc:     	mov	x2, x22
100cc1dd0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100cc1dd4:     	stur	x0, [x29, #-0x88]
100cc1dd8:     	ldr	x8, [x20]
100cc1ddc:     	subs	x8, x8, #0x1
100cc1de0:     	str	x8, [x20]
100cc1de4:     	b.eq	0x100cc1ea4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x248>
100cc1de8:     	ldr	x8, [x22]
100cc1dec:     	subs	x8, x8, #0x1
100cc1df0:     	str	x8, [x22]
100cc1df4:     	b.eq	0x100cc1ec4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x268>
100cc1df8:     	ldur	x1, [x29, #-0x88]
100cc1dfc:     	cbz	x1, 0x100cc1edc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x280>
100cc1e00:     	ldr	x2, [x23, #0x160]
100cc1e04:     	mov	x0, x24
100cc1e08:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc1e0c:     	cbz	x0, 0x100cc2578 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x91c>
100cc1e10:     	mov	x22, x0
100cc1e14:     	mov	w8, #0x39               ; =57
100cc1e18:     	str	w8, [x21, #0x28]
100cc1e1c:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc1e20:     	ldr	x2, [x8, #0x5b0]
100cc1e24:     	mov	x0, x24
100cc1e28:     	mov	x1, x22
100cc1e2c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100cc1e30:     	mov	x20, x0
100cc1e34:     	ldr	x8, [x22]
100cc1e38:     	subs	x8, x8, #0x1
100cc1e3c:     	str	x8, [x22]
100cc1e40:     	b.eq	0x100cc1f10 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x2b4>
100cc1e44:     	cbnz	x20, 0x100cc1f24 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x2c8>
100cc1e48:     	b	0x100cc2578 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x91c>
100cc1e4c:     	ldr	q0, [x24, #0x60]
100cc1e50:     	str	q0, [sp, #0x70]
100cc1e54:     	ldr	x22, [x24, #0x70]
100cc1e58:     	stp	xzr, xzr, [x24, #0x68]
100cc1e5c:     	str	xzr, [x24, #0x60]
100cc1e60:     	ldr	x8, [x20]
100cc1e64:     	subs	x8, x8, #0x1
100cc1e68:     	str	x8, [x20]
100cc1e6c:     	b.ne	0x100cc1e80 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x224>
100cc1e70:     	ldr	x8, [x20, #0x8]
100cc1e74:     	ldr	x8, [x8, #0x30]
100cc1e78:     	mov	x0, x20
100cc1e7c:     	blr	x8
100cc1e80:     	stur	xzr, [x29, #-0x88]
100cc1e84:     	mov	x19, #0x0               ; =0
100cc1e88:     	mov	x23, #0x0               ; =0
100cc1e8c:     	mov	x27, #0x0               ; =0
100cc1e90:     	mov	x26, #0x0               ; =0
100cc1e94:     	mov	x10, #0x0               ; =0
100cc1e98:     	mov	x9, #0x0                ; =0
100cc1e9c:     	mov	w25, #0x38              ; =56
100cc1ea0:     	b	0x100cc25a8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x94c>
100cc1ea4:     	ldr	x8, [x20, #0x8]
100cc1ea8:     	ldr	x8, [x8, #0x30]
100cc1eac:     	mov	x0, x20
100cc1eb0:     	blr	x8
100cc1eb4:     	ldr	x8, [x22]
100cc1eb8:     	subs	x8, x8, #0x1
100cc1ebc:     	str	x8, [x22]
100cc1ec0:     	b.ne	0x100cc1df8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x19c>
100cc1ec4:     	ldr	x8, [x22, #0x8]
100cc1ec8:     	ldr	x8, [x8, #0x30]
100cc1ecc:     	mov	x0, x22
100cc1ed0:     	blr	x8
100cc1ed4:     	ldur	x1, [x29, #-0x88]
100cc1ed8:     	cbnz	x1, 0x100cc1e00 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1a4>
100cc1edc:     	stur	xzr, [x29, #-0x88]
100cc1ee0:     	mov	x19, #0x0               ; =0
100cc1ee4:     	mov	x23, #0x0               ; =0
100cc1ee8:     	mov	x27, #0x0               ; =0
100cc1eec:     	mov	x26, #0x0               ; =0
100cc1ef0:     	mov	x10, #0x0               ; =0
100cc1ef4:     	mov	x9, #0x0                ; =0
100cc1ef8:     	ldr	q0, [x24, #0x60]
100cc1efc:     	str	q0, [sp, #0x70]
100cc1f00:     	ldr	x22, [x24, #0x70]
100cc1f04:     	str	xzr, [x24, #0x70]
100cc1f08:     	mov	w25, #0x38              ; =56
100cc1f0c:     	b	0x100cc25a4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x948>
100cc1f10:     	ldr	x8, [x22, #0x8]
100cc1f14:     	ldr	x8, [x8, #0x30]
100cc1f18:     	mov	x0, x22
100cc1f1c:     	blr	x8
100cc1f20:     	cbz	x20, 0x100cc2578 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x91c>
100cc1f24:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc1f28:     	ldr	x27, [x27, #0x3a0]
100cc1f2c:     	cmp	x20, x27
100cc1f30:     	b.eq	0x100cc1f78 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x31c>
100cc1f34:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc1f38:     	ldr	x8, [x8, #0x380]
100cc1f3c:     	cmp	x20, x8
100cc1f40:     	b.eq	0x100cc1ff4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x398>
100cc1f44:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc1f48:     	ldr	x8, [x8, #0x388]
100cc1f4c:     	cmp	x20, x8
100cc1f50:     	b.eq	0x100cc1ff4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x398>
100cc1f54:     	ldr	x8, [x20, #0x8]
100cc1f58:     	ldr	x9, [x8, #0x60]
100cc1f5c:     	cbz	x9, 0x100cc1f80 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x324>
100cc1f60:     	ldr	x9, [x9, #0x48]
100cc1f64:     	cbz	x9, 0x100cc1f80 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x324>
100cc1f68:     	mov	x0, x20
100cc1f6c:     	blr	x9
100cc1f70:     	sxtw	x0, w0
100cc1f74:     	b	0x100cc1fb4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x358>
100cc1f78:     	mov	x20, x27
100cc1f7c:     	b	0x100cc2024 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x3c8>
100cc1f80:     	ldr	x9, [x8, #0x70]
100cc1f84:     	cbz	x9, 0x100cc1f9c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x340>
100cc1f88:     	ldr	x9, [x9]
100cc1f8c:     	cbz	x9, 0x100cc1f9c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x340>
100cc1f90:     	mov	x0, x20
100cc1f94:     	blr	x9
100cc1f98:     	b	0x100cc1fb4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x358>
100cc1f9c:     	ldr	x8, [x8, #0x68]
100cc1fa0:     	cbz	x8, 0x100cc2024 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x3c8>
100cc1fa4:     	ldr	x8, [x8]
100cc1fa8:     	cbz	x8, 0x100cc2024 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x3c8>
100cc1fac:     	mov	x0, x20
100cc1fb0:     	blr	x8
100cc1fb4:     	cmp	x0, #0x0
100cc1fb8:     	b.gt	0x100cc2024 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x3c8>
100cc1fbc:     	cbz	x0, 0x100cc1ff4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x398>
100cc1fc0:     	ldr	q0, [x24, #0x60]
100cc1fc4:     	str	q0, [sp, #0x70]
100cc1fc8:     	ldr	x22, [x24, #0x70]
100cc1fcc:     	stp	xzr, xzr, [x24, #0x68]
100cc1fd0:     	str	xzr, [x24, #0x60]
100cc1fd4:     	ldr	x8, [x20]
100cc1fd8:     	subs	x8, x8, #0x1
100cc1fdc:     	str	x8, [x20]
100cc1fe0:     	b.ne	0x100cc2374 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x718>
100cc1fe4:     	ldr	x8, [x20, #0x8]
100cc1fe8:     	ldr	x8, [x8, #0x30]
100cc1fec:     	mov	x0, x20
100cc1ff0:     	b	0x100cc2370 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x714>
100cc1ff4:     	ldr	x8, [x20]
100cc1ff8:     	subs	x8, x8, #0x1
100cc1ffc:     	str	x8, [x20]
100cc2000:     	b.ne	0x100cc2014 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x3b8>
100cc2004:     	ldr	x8, [x20, #0x8]
100cc2008:     	ldr	x8, [x8, #0x30]
100cc200c:     	mov	x0, x20
100cc2010:     	blr	x8
100cc2014:     	ldr	x1, [x23, #0x48]
100cc2018:     	mov	x0, x24
100cc201c:     	bl	0x1024129d4 <_MAKE_LIST1>
100cc2020:     	mov	x20, x0
100cc2024:     	ldr	x8, [x20, #0x8]
100cc2028:     	ldr	x9, [x8, #0x70]
100cc202c:     	cbz	x9, 0x100cc2064 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x408>
100cc2030:     	ldr	x9, [x9, #0x8]
100cc2034:     	cbz	x9, 0x100cc2064 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x408>
100cc2038:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc203c:     	ldr	x10, [x10, #0x230]
100cc2040:     	cmp	x8, x10
100cc2044:     	b.eq	0x100cc212c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x4d0>
100cc2048:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc204c:     	ldr	x10, [x10, #0x2c0]
100cc2050:     	cmp	x8, x10
100cc2054:     	b.eq	0x100cc2150 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x4f4>
100cc2058:     	ldr	x1, [x23, #0x10]
100cc205c:     	mov	x0, x20
100cc2060:     	b	0x100cc207c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x420>
100cc2064:     	ldr	x9, [x8, #0x68]
100cc2068:     	cbz	x9, 0x100cc2088 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x42c>
100cc206c:     	ldr	x9, [x9, #0x18]
100cc2070:     	cbz	x9, 0x100cc2088 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x42c>
100cc2074:     	mov	x0, x20
100cc2078:     	mov	x1, #0x0                ; =0
100cc207c:     	blr	x9
100cc2080:     	mov	x24, x0
100cc2084:     	b	0x100cc2284 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x628>
100cc2088:     	ldrb	w8, [x8, #0xab]
100cc208c:     	tbnz	w8, #0x7, 0x100cc20a8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x44c>
100cc2090:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100cc2094:     	add	x0, x0, #0xa31
100cc2098:     	mov	x1, x20
100cc209c:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100cc20a0:     	mov	x24, #0x0               ; =0
100cc20a4:     	b	0x100cc2284 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x628>
100cc20a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc20ac:     	ldr	x8, [x8, #0x2b8]
100cc20b0:     	cmp	x20, x8
100cc20b4:     	b.eq	0x100cc216c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x510>
100cc20b8:     	mov	x26, x25
100cc20bc:     	ldr	x2, [x23, #0x310]
100cc20c0:     	mov	x0, x24
100cc20c4:     	mov	x1, x20
100cc20c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc20cc:     	cbz	x0, 0x100cc2260 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x604>
100cc20d0:     	mov	x25, x0
100cc20d4:     	mov	x0, #0x0                ; =0
100cc20d8:     	bl	0x102592a90 <dyld_stub_binder+0x102592a90>
100cc20dc:     	mov	x22, x0
100cc20e0:     	mov	x0, x24
100cc20e4:     	mov	x1, x25
100cc20e8:     	mov	x2, x22
100cc20ec:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100cc20f0:     	mov	x24, x0
100cc20f4:     	ldr	x8, [x25]
100cc20f8:     	subs	x8, x8, #0x1
100cc20fc:     	str	x8, [x25]
100cc2100:     	b.ne	0x100cc2114 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x4b8>
100cc2104:     	ldr	x8, [x25, #0x8]
100cc2108:     	ldr	x8, [x8, #0x30]
100cc210c:     	mov	x0, x25
100cc2110:     	blr	x8
100cc2114:     	ldr	x8, [x22]
100cc2118:     	subs	x8, x8, #0x1
100cc211c:     	str	x8, [x22]
100cc2120:     	mov	x25, x26
100cc2124:     	b.ne	0x100cc2284 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x628>
100cc2128:     	b	0x100cc219c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x540>
100cc212c:     	ldr	x8, [x20, #0x10]
100cc2130:     	cmp	x8, #0x0
100cc2134:     	b.le	0x100cc21b0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x554>
100cc2138:     	ldr	x8, [x20, #0x18]
100cc213c:     	ldr	x24, [x8]
100cc2140:     	ldr	x8, [x24]
100cc2144:     	add	x8, x8, #0x1
100cc2148:     	str	x8, [x24]
100cc214c:     	b	0x100cc2284 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x628>
100cc2150:     	ldr	x8, [x10, #0x68]
100cc2154:     	ldr	x8, [x8, #0x18]
100cc2158:     	mov	x0, x20
100cc215c:     	mov	x1, #0x0                ; =0
100cc2160:     	blr	x8
100cc2164:     	mov	x24, x0
100cc2168:     	b	0x100cc2284 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x628>
100cc216c:     	mov	x0, #0x0                ; =0
100cc2170:     	bl	0x102592a90 <dyld_stub_binder+0x102592a90>
100cc2174:     	mov	x22, x0
100cc2178:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc217c:     	ldr	x0, [x0, #0x2b8]
100cc2180:     	mov	x1, x22
100cc2184:     	bl	0x102592f64 <dyld_stub_binder+0x102592f64>
100cc2188:     	mov	x24, x0
100cc218c:     	ldr	x8, [x22]
100cc2190:     	subs	x8, x8, #0x1
100cc2194:     	str	x8, [x22]
100cc2198:     	b.ne	0x100cc2284 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x628>
100cc219c:     	ldr	x8, [x22, #0x8]
100cc21a0:     	ldr	x8, [x8, #0x30]
100cc21a4:     	mov	x0, x22
100cc21a8:     	blr	x8
100cc21ac:     	b	0x100cc2284 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x628>
100cc21b0:     	mov	x26, x25
100cc21b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc21b8:     	ldr	x8, [x8, #0x120]
100cc21bc:     	ldr	x25, [x8]
100cc21c0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100cc21c4:     	add	x0, x0, #0xa52
100cc21c8:     	bl	0x102592ea4 <dyld_stub_binder+0x102592ea4>
100cc21cc:     	mov	x8, x0
100cc21d0:     	mov	x10, x24
100cc21d4:     	ldp	x0, x24, [x24, #0x60]
100cc21d8:     	ldr	x22, [x10, #0x70]
100cc21dc:     	str	x25, [x10, #0x60]
100cc21e0:     	ldr	x9, [x25]
100cc21e4:     	add	x9, x9, #0x1
100cc21e8:     	str	x9, [x25]
100cc21ec:     	stp	x8, xzr, [x10, #0x68]
100cc21f0:     	cbz	x0, 0x100cc2210 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x5b4>
100cc21f4:     	ldr	x8, [x0]
100cc21f8:     	subs	x8, x8, #0x1
100cc21fc:     	str	x8, [x0]
100cc2200:     	b.ne	0x100cc2210 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x5b4>
100cc2204:     	ldr	x8, [x0, #0x8]
100cc2208:     	ldr	x8, [x8, #0x30]
100cc220c:     	blr	x8
100cc2210:     	cbz	x24, 0x100cc2234 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x5d8>
100cc2214:     	ldr	x8, [x24]
100cc2218:     	subs	x8, x8, #0x1
100cc221c:     	str	x8, [x24]
100cc2220:     	b.ne	0x100cc2234 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x5d8>
100cc2224:     	ldr	x8, [x24, #0x8]
100cc2228:     	ldr	x8, [x8, #0x30]
100cc222c:     	mov	x0, x24
100cc2230:     	blr	x8
100cc2234:     	mov	x25, x26
100cc2238:     	cbz	x22, 0x100cc20a0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x444>
100cc223c:     	ldr	x8, [x22]
100cc2240:     	subs	x8, x8, #0x1
100cc2244:     	str	x8, [x22]
100cc2248:     	b.ne	0x100cc20a0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x444>
100cc224c:     	ldr	x8, [x22, #0x8]
100cc2250:     	ldr	x8, [x8, #0x30]
100cc2254:     	mov	x0, x22
100cc2258:     	blr	x8
100cc225c:     	b	0x100cc20a0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x444>
100cc2260:     	ldr	x2, [x20, #0x18]
100cc2264:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc2268:     	ldr	x8, [x8, #0x1c0]
100cc226c:     	ldr	x0, [x8]
100cc2270:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cc2274:     	add	x1, x1, #0xa12
100cc2278:     	bl	0x10240f270 <_SET_CURRENT_EXCEPTION_TYPE0_FORMAT1>
100cc227c:     	mov	x24, #0x0               ; =0
100cc2280:     	mov	x25, x26
100cc2284:     	ldr	x8, [x20]
100cc2288:     	subs	x8, x8, #0x1
100cc228c:     	str	x8, [x20]
100cc2290:     	b.ne	0x100cc22a4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x648>
100cc2294:     	ldr	x8, [x20, #0x8]
100cc2298:     	ldr	x8, [x8, #0x30]
100cc229c:     	mov	x0, x20
100cc22a0:     	blr	x8
100cc22a4:     	cbz	x24, 0x100cc2984 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xd28>
100cc22a8:     	cmp	x24, x27
100cc22ac:     	b.eq	0x100cc22f4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x698>
100cc22b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc22b4:     	ldr	x8, [x8, #0x380]
100cc22b8:     	cmp	x24, x8
100cc22bc:     	b.eq	0x100cc2394 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x738>
100cc22c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc22c4:     	ldr	x8, [x8, #0x388]
100cc22c8:     	cmp	x24, x8
100cc22cc:     	b.eq	0x100cc2394 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x738>
100cc22d0:     	ldr	x8, [x24, #0x8]
100cc22d4:     	ldr	x9, [x8, #0x60]
100cc22d8:     	cbz	x9, 0x100cc22fc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x6a0>
100cc22dc:     	ldr	x9, [x9, #0x48]
100cc22e0:     	cbz	x9, 0x100cc22fc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x6a0>
100cc22e4:     	mov	x0, x24
100cc22e8:     	blr	x9
100cc22ec:     	sxtw	x0, w0
100cc22f0:     	b	0x100cc2330 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x6d4>
100cc22f4:     	mov	x24, x27
100cc22f8:     	b	0x100cc23c4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x768>
100cc22fc:     	ldr	x9, [x8, #0x70]
100cc2300:     	cbz	x9, 0x100cc2318 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x6bc>
100cc2304:     	ldr	x9, [x9]
100cc2308:     	cbz	x9, 0x100cc2318 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x6bc>
100cc230c:     	mov	x0, x24
100cc2310:     	blr	x9
100cc2314:     	b	0x100cc2330 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x6d4>
100cc2318:     	ldr	x8, [x8, #0x68]
100cc231c:     	cbz	x8, 0x100cc23c4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x768>
100cc2320:     	ldr	x8, [x8]
100cc2324:     	cbz	x8, 0x100cc23c4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x768>
100cc2328:     	mov	x0, x24
100cc232c:     	blr	x8
100cc2330:     	cmp	x0, #0x0
100cc2334:     	b.gt	0x100cc23c4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x768>
100cc2338:     	cbz	x0, 0x100cc2394 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x738>
100cc233c:     	ldr	x8, [sp, #0x88]
100cc2340:     	ldr	q0, [x8, #0x60]
100cc2344:     	str	q0, [sp, #0x70]
100cc2348:     	ldr	x22, [x8, #0x70]
100cc234c:     	stp	xzr, xzr, [x8, #0x68]
100cc2350:     	str	xzr, [x8, #0x60]
100cc2354:     	ldr	x8, [x24]
100cc2358:     	subs	x8, x8, #0x1
100cc235c:     	str	x8, [x24]
100cc2360:     	b.ne	0x100cc2374 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x718>
100cc2364:     	ldr	x8, [x24, #0x8]
100cc2368:     	ldr	x8, [x8, #0x30]
100cc236c:     	mov	x0, x24
100cc2370:     	blr	x8
100cc2374:     	mov	x19, #0x0               ; =0
100cc2378:     	mov	x23, #0x0               ; =0
100cc237c:     	mov	x27, #0x0               ; =0
100cc2380:     	mov	x26, #0x0               ; =0
100cc2384:     	mov	x10, #0x0               ; =0
100cc2388:     	mov	x9, #0x0                ; =0
100cc238c:     	mov	w25, #0x39              ; =57
100cc2390:     	b	0x100cc25a8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x94c>
100cc2394:     	ldr	x8, [x24]
100cc2398:     	subs	x8, x8, #0x1
100cc239c:     	str	x8, [x24]
100cc23a0:     	b.ne	0x100cc23b4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x758>
100cc23a4:     	ldr	x8, [x24, #0x8]
100cc23a8:     	ldr	x8, [x8, #0x30]
100cc23ac:     	mov	x0, x24
100cc23b0:     	blr	x8
100cc23b4:     	ldr	x24, [x23, #0x48]
100cc23b8:     	ldr	x8, [x24]
100cc23bc:     	add	x8, x8, #0x1
100cc23c0:     	str	x8, [x24]
100cc23c4:     	mov	x0, x24
100cc23c8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100cc23cc:     	mov	x20, x0
100cc23d0:     	ldr	x8, [x24]
100cc23d4:     	subs	x8, x8, #0x1
100cc23d8:     	str	x8, [x24]
100cc23dc:     	b.ne	0x100cc23f0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x794>
100cc23e0:     	ldr	x8, [x24, #0x8]
100cc23e4:     	ldr	x8, [x8, #0x30]
100cc23e8:     	mov	x0, x24
100cc23ec:     	blr	x8
100cc23f0:     	cbz	x20, 0x100cc2984 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xd28>
100cc23f4:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc23f8:     	ldr	x2, [x8, #0x538]
100cc23fc:     	ldr	x24, [sp, #0x88]
100cc2400:     	mov	x0, x24
100cc2404:     	mov	x1, x20
100cc2408:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc240c:     	mov	x22, x0
100cc2410:     	ldr	x8, [x20]
100cc2414:     	subs	x8, x8, #0x1
100cc2418:     	str	x8, [x20]
100cc241c:     	b.ne	0x100cc2430 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x7d4>
100cc2420:     	ldr	x8, [x20, #0x8]
100cc2424:     	ldr	x8, [x8, #0x30]
100cc2428:     	mov	x0, x20
100cc242c:     	blr	x8
100cc2430:     	cbz	x22, 0x100cc2578 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x91c>
100cc2434:     	mov	w8, #0x39               ; =57
100cc2438:     	str	w8, [x21, #0x28]
100cc243c:     	mov	x0, x24
100cc2440:     	mov	x1, x22
100cc2444:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cc2448:     	mov	x20, x0
100cc244c:     	ldr	x8, [x22]
100cc2450:     	subs	x8, x8, #0x1
100cc2454:     	str	x8, [x22]
100cc2458:     	b.ne	0x100cc246c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x810>
100cc245c:     	ldr	x8, [x22, #0x8]
100cc2460:     	ldr	x8, [x8, #0x30]
100cc2464:     	mov	x0, x22
100cc2468:     	blr	x8
100cc246c:     	cbz	x20, 0x100cc2578 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x91c>
100cc2470:     	ldr	x2, [x23, #0x1b8]
100cc2474:     	mov	x0, x24
100cc2478:     	mov	x1, x20
100cc247c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc2480:     	mov	x22, x0
100cc2484:     	ldr	x8, [x20]
100cc2488:     	subs	x8, x8, #0x1
100cc248c:     	str	x8, [x20]
100cc2490:     	b.ne	0x100cc24a4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x848>
100cc2494:     	ldr	x8, [x20, #0x8]
100cc2498:     	ldr	x8, [x8, #0x30]
100cc249c:     	mov	x0, x20
100cc24a0:     	blr	x8
100cc24a4:     	cbz	x22, 0x100cc2578 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x91c>
100cc24a8:     	mov	w8, #0x39               ; =57
100cc24ac:     	str	w8, [x21, #0x28]
100cc24b0:     	mov	x0, x24
100cc24b4:     	mov	x1, x22
100cc24b8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100cc24bc:     	ldr	x8, [x22]
100cc24c0:     	subs	x8, x8, #0x1
100cc24c4:     	str	x8, [x22]
100cc24c8:     	b.ne	0x100cc24e4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x888>
100cc24cc:     	ldr	x8, [x22, #0x8]
100cc24d0:     	ldr	x8, [x8, #0x30]
100cc24d4:     	mov	x20, x0
100cc24d8:     	mov	x0, x22
100cc24dc:     	blr	x8
100cc24e0:     	mov	x0, x20
100cc24e4:     	cbz	x0, 0x100cc2578 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x91c>
100cc24e8:     	str	x0, [sp, #0x68]
100cc24ec:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc24f0:     	ldr	x2, [x8, #0x5b8]
100cc24f4:     	mov	x0, x24
100cc24f8:     	mov	x1, x25
100cc24fc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc2500:     	cbz	x0, 0x100cc2544 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x8e8>
100cc2504:     	mov	x20, x0
100cc2508:     	ldr	x1, [sp, #0x68]
100cc250c:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100cc2510:     	ldr	x8, [x20]
100cc2514:     	subs	x8, x8, #0x1
100cc2518:     	str	x8, [x20]
100cc251c:     	b.ne	0x100cc2538 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x8dc>
100cc2520:     	ldr	x8, [x20, #0x8]
100cc2524:     	ldr	x8, [x8, #0x30]
100cc2528:     	mov	x22, x0
100cc252c:     	mov	x0, x20
100cc2530:     	blr	x8
100cc2534:     	mov	x0, x22
100cc2538:     	cbz	w0, 0x100cc29bc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xd60>
100cc253c:     	cmn	w0, #0x1
100cc2540:     	b.ne	0x100cc2a84 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xe28>
100cc2544:     	mov	x19, #0x0               ; =0
100cc2548:     	mov	x23, #0x0               ; =0
100cc254c:     	mov	x27, #0x0               ; =0
100cc2550:     	mov	x26, #0x0               ; =0
100cc2554:     	mov	x10, #0x0               ; =0
100cc2558:     	ldr	q0, [x24, #0x60]
100cc255c:     	str	q0, [sp, #0x70]
100cc2560:     	ldr	x22, [x24, #0x70]
100cc2564:     	str	xzr, [x24, #0x70]
100cc2568:     	mov	w25, #0x3a              ; =58
100cc256c:     	stp	xzr, xzr, [x24, #0x60]
100cc2570:     	ldr	x9, [sp, #0x68]
100cc2574:     	b	0x100cc25a8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x94c>
100cc2578:     	mov	x19, #0x0               ; =0
100cc257c:     	mov	x23, #0x0               ; =0
100cc2580:     	mov	x27, #0x0               ; =0
100cc2584:     	mov	x26, #0x0               ; =0
100cc2588:     	mov	x10, #0x0               ; =0
100cc258c:     	mov	x9, #0x0                ; =0
100cc2590:     	ldr	q0, [x24, #0x60]
100cc2594:     	str	q0, [sp, #0x70]
100cc2598:     	ldr	x22, [x24, #0x70]
100cc259c:     	str	xzr, [x24, #0x70]
100cc25a0:     	mov	w25, #0x39              ; =57
100cc25a4:     	stp	xzr, xzr, [x24, #0x60]
100cc25a8:     	cbz	x22, 0x100cc2620 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x9c4>
100cc25ac:     	ldr	x8, [x22, #0x18]
100cc25b0:     	cmp	x8, x21
100cc25b4:     	b.eq	0x100cc2648 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x9ec>
100cc25b8:     	mov	x28, x19
100cc25bc:     	mov	x19, x23
100cc25c0:     	mov	x20, x10
100cc25c4:     	mov	x23, x27
100cc25c8:     	mov	x27, x26
100cc25cc:     	mov	x26, x9
100cc25d0:     	mov	x24, x21
100cc25d4:     	mov	x0, x21
100cc25d8:     	mov	x1, x25
100cc25dc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cc25e0:     	mov	x21, x0
100cc25e4:     	str	x22, [x0, #0x10]
100cc25e8:     	ldr	x8, [x22]
100cc25ec:     	cbnz	x8, 0x100cc2600 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x9a4>
100cc25f0:     	ldr	x8, [x22, #0x8]
100cc25f4:     	ldr	x8, [x8, #0x30]
100cc25f8:     	mov	x0, x22
100cc25fc:     	blr	x8
100cc2600:     	ldr	x25, [sp, #0x80]
100cc2604:     	mov	x9, x26
100cc2608:     	mov	x26, x27
100cc260c:     	mov	x27, x23
100cc2610:     	mov	x10, x20
100cc2614:     	mov	x23, x19
100cc2618:     	mov	x19, x28
100cc261c:     	b	0x100cc2654 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x9f8>
100cc2620:     	mov	x22, x9
100cc2624:     	mov	x20, x10
100cc2628:     	mov	x0, x21
100cc262c:     	mov	x1, x25
100cc2630:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cc2634:     	mov	x24, x21
100cc2638:     	mov	x21, x0
100cc263c:     	mov	x10, x20
100cc2640:     	mov	x9, x22
100cc2644:     	b	0x100cc2650 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x9f4>
100cc2648:     	mov	x24, x21
100cc264c:     	mov	x21, x22
100cc2650:     	ldr	x25, [sp, #0x80]
100cc2654:     	mov	x28, x19
100cc2658:     	stp	x23, x19, [sp, #0x38]
100cc265c:     	mov	x19, x23
100cc2660:     	mov	x23, x27
100cc2664:     	stp	x26, x27, [sp, #0x28]
100cc2668:     	mov	x27, x26
100cc266c:     	mov	x20, x10
100cc2670:     	stp	x9, x10, [sp, #0x18]
100cc2674:     	mov	x26, x9
100cc2678:     	ldur	x10, [x29, #-0x88]
100cc267c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cc2680:     	add	x1, x1, #0xba9
100cc2684:     	ldr	x8, [sp, #0x90]
100cc2688:     	stp	x8, x10, [sp, #0x8]
100cc268c:     	str	x25, [sp]
100cc2690:     	mov	x0, x24
100cc2694:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cc2698:     	adrp	x22, 0x10261b000 <__MergedGlobals.220+0x128>
100cc269c:     	ldr	x0, [x22, #0x4f0]
100cc26a0:     	cmp	x24, x0
100cc26a4:     	ldr	x24, [sp, #0x88]
100cc26a8:     	b.ne	0x100cc26cc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xa70>
100cc26ac:     	ldr	x8, [x0]
100cc26b0:     	subs	x8, x8, #0x1
100cc26b4:     	str	x8, [x0]
100cc26b8:     	b.ne	0x100cc26c8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xa6c>
100cc26bc:     	ldr	x8, [x0, #0x8]
100cc26c0:     	ldr	x8, [x8, #0x30]
100cc26c4:     	blr	x8
100cc26c8:     	str	xzr, [x22, #0x4f0]
100cc26cc:     	ldr	x8, [x24, #0x38]
100cc26d0:     	ldr	x9, [x8, #0x8]
100cc26d4:     	ldp	x22, x9, [x9, #0x28]
100cc26d8:     	str	x9, [x8, #0x8]
100cc26dc:     	mov	w8, #-0x1               ; =-1
100cc26e0:     	str	w8, [x22, #0x40]
100cc26e4:     	ldr	x0, [x22, #0x10]
100cc26e8:     	cbz	x0, 0x100cc2700 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xaa4>
100cc26ec:     	str	xzr, [x22, #0x10]
100cc26f0:     	ldr	x8, [x0]
100cc26f4:     	subs	x8, x8, #0x1
100cc26f8:     	str	x8, [x0]
100cc26fc:     	b.eq	0x100cc2840 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xbe4>
100cc2700:     	ldr	x8, [x22]
100cc2704:     	subs	x8, x8, #0x1
100cc2708:     	str	x8, [x22]
100cc270c:     	b.ne	0x100cc2720 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xac4>
100cc2710:     	ldr	x8, [x22, #0x8]
100cc2714:     	ldr	x8, [x8, #0x30]
100cc2718:     	mov	x0, x22
100cc271c:     	blr	x8
100cc2720:     	str	xzr, [x22, #0x88]
100cc2724:     	ldur	x0, [x29, #-0x88]
100cc2728:     	cbz	x0, 0x100cc2748 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xaec>
100cc272c:     	ldr	x8, [x0]
100cc2730:     	subs	x8, x8, #0x1
100cc2734:     	str	x8, [x0]
100cc2738:     	b.ne	0x100cc2748 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xaec>
100cc273c:     	ldr	x8, [x0, #0x8]
100cc2740:     	ldr	x8, [x8, #0x30]
100cc2744:     	blr	x8
100cc2748:     	cbz	x26, 0x100cc276c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xb10>
100cc274c:     	ldr	x8, [x26]
100cc2750:     	subs	x8, x8, #0x1
100cc2754:     	str	x8, [x26]
100cc2758:     	b.ne	0x100cc276c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xb10>
100cc275c:     	ldr	x8, [x26, #0x8]
100cc2760:     	ldr	x8, [x8, #0x30]
100cc2764:     	mov	x0, x26
100cc2768:     	blr	x8
100cc276c:     	cbz	x20, 0x100cc2790 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xb34>
100cc2770:     	ldr	x8, [x20]
100cc2774:     	subs	x8, x8, #0x1
100cc2778:     	str	x8, [x20]
100cc277c:     	b.ne	0x100cc2790 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xb34>
100cc2780:     	ldr	x8, [x20, #0x8]
100cc2784:     	ldr	x8, [x8, #0x30]
100cc2788:     	mov	x0, x20
100cc278c:     	blr	x8
100cc2790:     	ldr	x20, [sp, #0x90]
100cc2794:     	cbz	x27, 0x100cc27b8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xb5c>
100cc2798:     	ldr	x8, [x27]
100cc279c:     	subs	x8, x8, #0x1
100cc27a0:     	str	x8, [x27]
100cc27a4:     	b.ne	0x100cc27b8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xb5c>
100cc27a8:     	ldr	x8, [x27, #0x8]
100cc27ac:     	ldr	x8, [x8, #0x30]
100cc27b0:     	mov	x0, x27
100cc27b4:     	blr	x8
100cc27b8:     	cbz	x23, 0x100cc27dc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xb80>
100cc27bc:     	ldr	x8, [x23]
100cc27c0:     	subs	x8, x8, #0x1
100cc27c4:     	str	x8, [x23]
100cc27c8:     	b.ne	0x100cc27dc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xb80>
100cc27cc:     	ldr	x8, [x23, #0x8]
100cc27d0:     	ldr	x8, [x8, #0x30]
100cc27d4:     	mov	x0, x23
100cc27d8:     	blr	x8
100cc27dc:     	cbz	x19, 0x100cc27f0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xb94>
100cc27e0:     	ldr	x8, [x19]
100cc27e4:     	subs	x8, x8, #0x1
100cc27e8:     	str	x8, [x19]
100cc27ec:     	b.eq	0x100cc2860 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xc04>
100cc27f0:     	cbz	x28, 0x100cc2804 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xba8>
100cc27f4:     	ldr	x8, [x28]
100cc27f8:     	subs	x8, x8, #0x1
100cc27fc:     	str	x8, [x28]
100cc2800:     	b.eq	0x100cc2878 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xc1c>
100cc2804:     	ldr	x8, [x25]
100cc2808:     	subs	x8, x8, #0x1
100cc280c:     	str	x8, [x25]
100cc2810:     	b.eq	0x100cc2898 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xc3c>
100cc2814:     	ldr	x8, [x20]
100cc2818:     	subs	x8, x8, #0x1
100cc281c:     	str	x8, [x20]
100cc2820:     	b.eq	0x100cc28b8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xc5c>
100cc2824:     	ldp	x0, x20, [x24, #0x60]
100cc2828:     	ldr	x19, [x24, #0x70]
100cc282c:     	ldr	q0, [sp, #0x70]
100cc2830:     	str	q0, [x24, #0x60]
100cc2834:     	str	x21, [x24, #0x70]
100cc2838:     	cbnz	x0, 0x100cc28e0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xc84>
100cc283c:     	b	0x100cc28fc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xca0>
100cc2840:     	ldr	x8, [x0, #0x8]
100cc2844:     	ldr	x8, [x8, #0x30]
100cc2848:     	blr	x8
100cc284c:     	ldr	x8, [x22]
100cc2850:     	subs	x8, x8, #0x1
100cc2854:     	str	x8, [x22]
100cc2858:     	b.ne	0x100cc2720 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xac4>
100cc285c:     	b	0x100cc2710 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xab4>
100cc2860:     	ldr	x8, [x19, #0x8]
100cc2864:     	ldr	x8, [x8, #0x30]
100cc2868:     	mov	x0, x19
100cc286c:     	blr	x8
100cc2870:     	cbnz	x28, 0x100cc27f4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xb98>
100cc2874:     	b	0x100cc2804 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xba8>
100cc2878:     	ldr	x8, [x28, #0x8]
100cc287c:     	ldr	x8, [x8, #0x30]
100cc2880:     	mov	x0, x28
100cc2884:     	blr	x8
100cc2888:     	ldr	x8, [x25]
100cc288c:     	subs	x8, x8, #0x1
100cc2890:     	str	x8, [x25]
100cc2894:     	b.ne	0x100cc2814 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xbb8>
100cc2898:     	ldr	x8, [x25, #0x8]
100cc289c:     	ldr	x8, [x8, #0x30]
100cc28a0:     	mov	x0, x25
100cc28a4:     	blr	x8
100cc28a8:     	ldr	x8, [x20]
100cc28ac:     	subs	x8, x8, #0x1
100cc28b0:     	str	x8, [x20]
100cc28b4:     	b.ne	0x100cc2824 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xbc8>
100cc28b8:     	ldr	x8, [x20, #0x8]
100cc28bc:     	ldr	x8, [x8, #0x30]
100cc28c0:     	mov	x0, x20
100cc28c4:     	blr	x8
100cc28c8:     	ldp	x0, x20, [x24, #0x60]
100cc28cc:     	ldr	x19, [x24, #0x70]
100cc28d0:     	ldr	q0, [sp, #0x70]
100cc28d4:     	str	q0, [x24, #0x60]
100cc28d8:     	str	x21, [x24, #0x70]
100cc28dc:     	cbz	x0, 0x100cc28fc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xca0>
100cc28e0:     	ldr	x8, [x0]
100cc28e4:     	subs	x8, x8, #0x1
100cc28e8:     	str	x8, [x0]
100cc28ec:     	b.ne	0x100cc28fc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xca0>
100cc28f0:     	ldr	x8, [x0, #0x8]
100cc28f4:     	ldr	x8, [x8, #0x30]
100cc28f8:     	blr	x8
100cc28fc:     	cbz	x20, 0x100cc2920 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xcc4>
100cc2900:     	ldr	x8, [x20]
100cc2904:     	subs	x8, x8, #0x1
100cc2908:     	str	x8, [x20]
100cc290c:     	b.ne	0x100cc2920 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xcc4>
100cc2910:     	ldr	x8, [x20, #0x8]
100cc2914:     	ldr	x8, [x8, #0x30]
100cc2918:     	mov	x0, x20
100cc291c:     	blr	x8
100cc2920:     	mov	x24, #0x0               ; =0
100cc2924:     	cbz	x19, 0x100cc2948 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xcec>
100cc2928:     	ldr	x8, [x19]
100cc292c:     	subs	x8, x8, #0x1
100cc2930:     	str	x8, [x19]
100cc2934:     	b.ne	0x100cc2948 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xcec>
100cc2938:     	ldr	x8, [x19, #0x8]
100cc293c:     	ldr	x8, [x8, #0x30]
100cc2940:     	mov	x0, x19
100cc2944:     	blr	x8
100cc2948:     	ldur	x8, [x29, #-0x60]
100cc294c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc2950:     	ldr	x9, [x9, #0x10]
100cc2954:     	ldr	x9, [x9]
100cc2958:     	cmp	x9, x8
100cc295c:     	b.ne	0x100cc30cc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1470>
100cc2960:     	mov	x0, x24
100cc2964:     	ldp	x29, x30, [sp, #0x120]
100cc2968:     	ldp	x20, x19, [sp, #0x110]
100cc296c:     	ldp	x22, x21, [sp, #0x100]
100cc2970:     	ldp	x24, x23, [sp, #0xf0]
100cc2974:     	ldp	x26, x25, [sp, #0xe0]
100cc2978:     	ldp	x28, x27, [sp, #0xd0]
100cc297c:     	add	sp, sp, #0x130
100cc2980:     	ret
100cc2984:     	mov	x19, #0x0               ; =0
100cc2988:     	mov	x23, #0x0               ; =0
100cc298c:     	mov	x27, #0x0               ; =0
100cc2990:     	mov	x26, #0x0               ; =0
100cc2994:     	mov	x10, #0x0               ; =0
100cc2998:     	mov	x9, #0x0                ; =0
100cc299c:     	ldr	x8, [sp, #0x88]
100cc29a0:     	ldr	q0, [x8, #0x60]
100cc29a4:     	str	q0, [sp, #0x70]
100cc29a8:     	ldr	x22, [x8, #0x70]
100cc29ac:     	stp	xzr, xzr, [x8, #0x68]
100cc29b0:     	mov	w25, #0x39              ; =57
100cc29b4:     	str	xzr, [x8, #0x60]
100cc29b8:     	b	0x100cc25a8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x94c>
100cc29bc:     	mov	w8, #0x3b               ; =59
100cc29c0:     	str	w8, [x21, #0x28]
100cc29c4:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc29c8:     	add	x8, x8, #0x5c0
100cc29cc:     	ldp	x2, x8, [x8]
100cc29d0:     	add	x3, x8, #0x18
100cc29d4:     	mov	x0, x24
100cc29d8:     	mov	x1, x25
100cc29dc:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100cc29e0:     	ldur	x22, [x29, #-0x88]
100cc29e4:     	cbz	x0, 0x100cc2b0c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xeb0>
100cc29e8:     	mov	x24, x0
100cc29ec:     	mov	x20, #0x0               ; =0
100cc29f0:     	stp	xzr, xzr, [sp, #0x58]
100cc29f4:     	mov	x23, #0x0               ; =0
100cc29f8:     	mov	x26, #0x0               ; =0
100cc29fc:     	ldr	x8, [sp, #0x88]
100cc2a00:     	ldr	x8, [x8, #0x38]
100cc2a04:     	ldr	x9, [x8, #0x8]
100cc2a08:     	ldp	x21, x9, [x9, #0x28]
100cc2a0c:     	str	x9, [x8, #0x8]
100cc2a10:     	mov	w8, #-0x1               ; =-1
100cc2a14:     	str	w8, [x21, #0x40]
100cc2a18:     	ldr	x0, [x21, #0x10]
100cc2a1c:     	cbz	x0, 0x100cc2a40 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xde4>
100cc2a20:     	str	xzr, [x21, #0x10]
100cc2a24:     	ldr	x8, [x0]
100cc2a28:     	subs	x8, x8, #0x1
100cc2a2c:     	str	x8, [x0]
100cc2a30:     	b.ne	0x100cc2a40 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xde4>
100cc2a34:     	ldr	x8, [x0, #0x8]
100cc2a38:     	ldr	x8, [x8, #0x30]
100cc2a3c:     	blr	x8
100cc2a40:     	ldr	x8, [x21]
100cc2a44:     	subs	x8, x8, #0x1
100cc2a48:     	str	x8, [x21]
100cc2a4c:     	b.eq	0x100cc2b68 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xf0c>
100cc2a50:     	str	xzr, [x21, #0x88]
100cc2a54:     	ldr	x8, [x22]
100cc2a58:     	subs	x8, x8, #0x1
100cc2a5c:     	str	x8, [x22]
100cc2a60:     	b.eq	0x100cc2b8c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xf30>
100cc2a64:     	ldr	x0, [sp, #0x68]
100cc2a68:     	ldr	x8, [x0]
100cc2a6c:     	subs	x8, x8, #0x1
100cc2a70:     	str	x8, [x0]
100cc2a74:     	b.eq	0x100cc2bb0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xf54>
100cc2a78:     	ldr	x0, [sp, #0x60]
100cc2a7c:     	cbnz	x0, 0x100cc2bc4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xf68>
100cc2a80:     	b	0x100cc2be0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xf84>
100cc2a84:     	mov	w8, #0x3d               ; =61
100cc2a88:     	str	w8, [x21, #0x28]
100cc2a8c:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc2a90:     	ldr	x2, [x8, #0x500]
100cc2a94:     	mov	x0, x24
100cc2a98:     	mov	x1, x25
100cc2a9c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100cc2aa0:     	ldur	x22, [x29, #-0x88]
100cc2aa4:     	cbz	x0, 0x100cc2b3c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xee0>
100cc2aa8:     	mov	w8, #0x3e               ; =62
100cc2aac:     	str	w8, [x21, #0x28]
100cc2ab0:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc2ab4:     	ldr	x2, [x8, #0x5d0]
100cc2ab8:     	mov	x1, x0
100cc2abc:     	mov	x0, x24
100cc2ac0:     	str	x1, [sp, #0x60]
100cc2ac4:     	mov	x3, x19
100cc2ac8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100cc2acc:     	mov	x26, x0
100cc2ad0:     	cbz	x0, 0x100cc2c94 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1038>
100cc2ad4:     	mov	x0, x26
100cc2ad8:     	bl	0x100cbed78 <_CHECK_IF_TRUE>
100cc2adc:     	cbz	w0, 0x100cc2cc0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1064>
100cc2ae0:     	cmn	w0, #0x1
100cc2ae4:     	b.ne	0x100cc2d04 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x10a8>
100cc2ae8:     	mov	x19, #0x0               ; =0
100cc2aec:     	mov	x23, #0x0               ; =0
100cc2af0:     	mov	x27, #0x0               ; =0
100cc2af4:     	ldr	q0, [x24, #0x60]
100cc2af8:     	str	q0, [sp, #0x70]
100cc2afc:     	ldr	x22, [x24, #0x70]
100cc2b00:     	str	xzr, [x24, #0x70]
100cc2b04:     	mov	w25, #0x3f              ; =63
100cc2b08:     	b	0x100cc2cb4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1058>
100cc2b0c:     	mov	x19, #0x0               ; =0
100cc2b10:     	mov	x23, #0x0               ; =0
100cc2b14:     	mov	x27, #0x0               ; =0
100cc2b18:     	mov	x26, #0x0               ; =0
100cc2b1c:     	mov	x10, #0x0               ; =0
100cc2b20:     	ldr	q0, [x24, #0x60]
100cc2b24:     	str	q0, [sp, #0x70]
100cc2b28:     	ldr	x22, [x24, #0x70]
100cc2b2c:     	stp	xzr, xzr, [x24, #0x68]
100cc2b30:     	mov	w25, #0x3b              ; =59
100cc2b34:     	str	xzr, [x24, #0x60]
100cc2b38:     	b	0x100cc2570 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x914>
100cc2b3c:     	mov	x19, #0x0               ; =0
100cc2b40:     	mov	x23, #0x0               ; =0
100cc2b44:     	mov	x27, #0x0               ; =0
100cc2b48:     	mov	x26, #0x0               ; =0
100cc2b4c:     	mov	x10, #0x0               ; =0
100cc2b50:     	ldr	q0, [x24, #0x60]
100cc2b54:     	str	q0, [sp, #0x70]
100cc2b58:     	ldr	x22, [x24, #0x70]
100cc2b5c:     	str	xzr, [x24, #0x70]
100cc2b60:     	mov	w25, #0x3d              ; =61
100cc2b64:     	b	0x100cc256c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x910>
100cc2b68:     	ldr	x8, [x21, #0x8]
100cc2b6c:     	ldr	x8, [x8, #0x30]
100cc2b70:     	mov	x0, x21
100cc2b74:     	blr	x8
100cc2b78:     	str	xzr, [x21, #0x88]
100cc2b7c:     	ldr	x8, [x22]
100cc2b80:     	subs	x8, x8, #0x1
100cc2b84:     	str	x8, [x22]
100cc2b88:     	b.ne	0x100cc2a64 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xe08>
100cc2b8c:     	ldr	x8, [x22, #0x8]
100cc2b90:     	ldr	x8, [x8, #0x30]
100cc2b94:     	mov	x0, x22
100cc2b98:     	blr	x8
100cc2b9c:     	ldr	x0, [sp, #0x68]
100cc2ba0:     	ldr	x8, [x0]
100cc2ba4:     	subs	x8, x8, #0x1
100cc2ba8:     	str	x8, [x0]
100cc2bac:     	b.ne	0x100cc2a78 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xe1c>
100cc2bb0:     	ldr	x8, [x0, #0x8]
100cc2bb4:     	ldr	x8, [x8, #0x30]
100cc2bb8:     	blr	x8
100cc2bbc:     	ldr	x0, [sp, #0x60]
100cc2bc0:     	cbz	x0, 0x100cc2be0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xf84>
100cc2bc4:     	ldr	x8, [x0]
100cc2bc8:     	subs	x8, x8, #0x1
100cc2bcc:     	str	x8, [x0]
100cc2bd0:     	b.ne	0x100cc2be0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xf84>
100cc2bd4:     	ldr	x8, [x0, #0x8]
100cc2bd8:     	ldr	x8, [x8, #0x30]
100cc2bdc:     	blr	x8
100cc2be0:     	cbz	x26, 0x100cc2c04 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xfa8>
100cc2be4:     	ldr	x8, [x26]
100cc2be8:     	subs	x8, x8, #0x1
100cc2bec:     	str	x8, [x26]
100cc2bf0:     	b.ne	0x100cc2c04 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xfa8>
100cc2bf4:     	ldr	x8, [x26, #0x8]
100cc2bf8:     	ldr	x8, [x8, #0x30]
100cc2bfc:     	mov	x0, x26
100cc2c00:     	blr	x8
100cc2c04:     	cbz	x23, 0x100cc2c28 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xfcc>
100cc2c08:     	ldr	x8, [x23]
100cc2c0c:     	subs	x8, x8, #0x1
100cc2c10:     	str	x8, [x23]
100cc2c14:     	b.ne	0x100cc2c28 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xfcc>
100cc2c18:     	ldr	x8, [x23, #0x8]
100cc2c1c:     	ldr	x8, [x8, #0x30]
100cc2c20:     	mov	x0, x23
100cc2c24:     	blr	x8
100cc2c28:     	ldr	x0, [sp, #0x58]
100cc2c2c:     	cbz	x0, 0x100cc2c4c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xff0>
100cc2c30:     	ldr	x8, [x0]
100cc2c34:     	subs	x8, x8, #0x1
100cc2c38:     	str	x8, [x0]
100cc2c3c:     	b.ne	0x100cc2c4c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xff0>
100cc2c40:     	ldr	x8, [x0, #0x8]
100cc2c44:     	ldr	x8, [x8, #0x30]
100cc2c48:     	blr	x8
100cc2c4c:     	cbz	x20, 0x100cc2c70 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1014>
100cc2c50:     	ldr	x8, [x20]
100cc2c54:     	subs	x8, x8, #0x1
100cc2c58:     	str	x8, [x20]
100cc2c5c:     	b.ne	0x100cc2c70 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1014>
100cc2c60:     	ldr	x8, [x20, #0x8]
100cc2c64:     	ldr	x8, [x8, #0x30]
100cc2c68:     	mov	x0, x20
100cc2c6c:     	blr	x8
100cc2c70:     	ldr	x8, [x25]
100cc2c74:     	subs	x8, x8, #0x1
100cc2c78:     	str	x8, [x25]
100cc2c7c:     	b.ne	0x100cc2928 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xccc>
100cc2c80:     	ldr	x8, [x25, #0x8]
100cc2c84:     	ldr	x8, [x8, #0x30]
100cc2c88:     	mov	x0, x25
100cc2c8c:     	blr	x8
100cc2c90:     	b	0x100cc2928 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xccc>
100cc2c94:     	mov	x19, #0x0               ; =0
100cc2c98:     	mov	x23, #0x0               ; =0
100cc2c9c:     	mov	x27, #0x0               ; =0
100cc2ca0:     	ldr	q0, [x24, #0x60]
100cc2ca4:     	str	q0, [sp, #0x70]
100cc2ca8:     	ldr	x22, [x24, #0x70]
100cc2cac:     	str	xzr, [x24, #0x70]
100cc2cb0:     	mov	w25, #0x3e              ; =62
100cc2cb4:     	stp	xzr, xzr, [x24, #0x60]
100cc2cb8:     	ldp	x10, x9, [sp, #0x60]
100cc2cbc:     	b	0x100cc25a8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x94c>
100cc2cc0:     	mov	w8, #0x40               ; =64
100cc2cc4:     	mov	x20, x21
100cc2cc8:     	str	w8, [x21, #0x28]
100cc2ccc:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc2cd0:     	add	x8, x8, #0x5c0
100cc2cd4:     	ldr	x2, [x8]
100cc2cd8:     	ldr	x8, [x8, #0x18]
100cc2cdc:     	add	x3, x8, #0x18
100cc2ce0:     	mov	x0, x24
100cc2ce4:     	mov	x1, x25
100cc2ce8:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100cc2cec:     	cbz	x0, 0x100cc2e7c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1220>
100cc2cf0:     	mov	x24, x0
100cc2cf4:     	mov	x20, #0x0               ; =0
100cc2cf8:     	str	xzr, [sp, #0x58]
100cc2cfc:     	mov	x23, #0x0               ; =0
100cc2d00:     	b	0x100cc29fc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xda0>
100cc2d04:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc2d08:     	ldr	x2, [x8, #0x5e0]
100cc2d0c:     	mov	x0, x24
100cc2d10:     	ldr	x1, [sp, #0x60]
100cc2d14:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc2d18:     	cbz	x0, 0x100cc2eb0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1254>
100cc2d1c:     	mov	x20, x0
100cc2d20:     	mov	x25, x27
100cc2d24:     	mov	w8, #0x41               ; =65
100cc2d28:     	mov	x28, x21
100cc2d2c:     	str	w8, [x21, #0x28]
100cc2d30:     	stur	x19, [x29, #-0x70]
100cc2d34:     	str	x26, [sp, #0x50]
100cc2d38:     	stur	x26, [x29, #-0x80]
100cc2d3c:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc2d40:     	ldr	x4, [x8, #0x5e8]
100cc2d44:     	sub	x2, x29, #0x70
100cc2d48:     	sub	x3, x29, #0x80
100cc2d4c:     	mov	x0, x24
100cc2d50:     	mov	x1, x20
100cc2d54:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100cc2d58:     	mov	x22, x0
100cc2d5c:     	ldr	x8, [x20]
100cc2d60:     	subs	x8, x8, #0x1
100cc2d64:     	str	x8, [x20]
100cc2d68:     	b.ne	0x100cc2d7c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1120>
100cc2d6c:     	ldr	x8, [x20, #0x8]
100cc2d70:     	ldr	x8, [x8, #0x30]
100cc2d74:     	mov	x0, x20
100cc2d78:     	blr	x8
100cc2d7c:     	mov	x27, x22
100cc2d80:     	cbz	x22, 0x100cc2ed4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1278>
100cc2d84:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc2d88:     	ldr	x2, [x8, #0x5f0]
100cc2d8c:     	ldr	x0, [sp, #0x88]
100cc2d90:     	ldr	x1, [sp, #0x60]
100cc2d94:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc2d98:     	cbz	x0, 0x100cc2f78 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x131c>
100cc2d9c:     	mov	x20, x0
100cc2da0:     	mov	w8, #0x49               ; =73
100cc2da4:     	str	w8, [x28, #0x28]
100cc2da8:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc2dac:     	ldr	x2, [x8, #0x5f8]
100cc2db0:     	ldp	x1, x0, [sp, #0x80]
100cc2db4:     	ldr	x3, [sp, #0x90]
100cc2db8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100cc2dbc:     	cbz	x0, 0x100cc2ef8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x129c>
100cc2dc0:     	mov	x22, x0
100cc2dc4:     	mov	w8, #0x45               ; =69
100cc2dc8:     	str	w8, [x28, #0x28]
100cc2dcc:     	ldr	x9, [sp, #0x68]
100cc2dd0:     	ldr	x8, [sp, #0x50]
100cc2dd4:     	stp	x9, x8, [x29, #-0x70]
100cc2dd8:     	stp	x27, x0, [x29, #-0x80]
100cc2ddc:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc2de0:     	ldr	x4, [x8, #0x600]
100cc2de4:     	sub	x2, x29, #0x70
100cc2de8:     	sub	x3, x29, #0x80
100cc2dec:     	ldr	x0, [sp, #0x88]
100cc2df0:     	mov	x1, x20
100cc2df4:     	bl	0x10241bfa0 <_CALL_FUNCTION_WITH_ARGS2_KW_SPLIT>
100cc2df8:     	str	x0, [sp, #0x58]
100cc2dfc:     	ldr	x8, [x20]
100cc2e00:     	subs	x8, x8, #0x1
100cc2e04:     	str	x8, [x20]
100cc2e08:     	b.eq	0x100cc2f40 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x12e4>
100cc2e0c:     	ldr	x8, [x22]
100cc2e10:     	subs	x8, x8, #0x1
100cc2e14:     	str	x8, [x22]
100cc2e18:     	b.eq	0x100cc2f60 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1304>
100cc2e1c:     	ldr	x8, [sp, #0x58]
100cc2e20:     	cbz	x8, 0x100cc2f78 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x131c>
100cc2e24:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc2e28:     	ldr	x1, [x1, #0x98]
100cc2e2c:     	ldr	x0, [sp, #0x58]
100cc2e30:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100cc2e34:     	cmn	w0, #0x1
100cc2e38:     	b.eq	0x100cc2e5c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1200>
100cc2e3c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc2e40:     	ldr	x8, [x8, #0x380]
100cc2e44:     	cmp	w0, #0x0
100cc2e48:     	csel	x0, x8, x25, eq
100cc2e4c:     	bl	0x100cbed78 <_CHECK_IF_TRUE>
100cc2e50:     	cbz	w0, 0x100cc2fac <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1350>
100cc2e54:     	cmn	w0, #0x1
100cc2e58:     	b.ne	0x100cc2ff4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1398>
100cc2e5c:     	mov	x19, #0x0               ; =0
100cc2e60:     	ldr	x8, [sp, #0x88]
100cc2e64:     	ldr	q0, [x8, #0x60]
100cc2e68:     	str	q0, [sp, #0x70]
100cc2e6c:     	ldr	x22, [x8, #0x70]
100cc2e70:     	str	xzr, [x8, #0x70]
100cc2e74:     	mov	w25, #0x4b              ; =75
100cc2e78:     	b	0x100cc323c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x15e0>
100cc2e7c:     	mov	x19, #0x0               ; =0
100cc2e80:     	mov	x23, #0x0               ; =0
100cc2e84:     	mov	x27, #0x0               ; =0
100cc2e88:     	ldr	x8, [sp, #0x88]
100cc2e8c:     	ldr	q0, [x8, #0x60]
100cc2e90:     	str	q0, [sp, #0x70]
100cc2e94:     	ldr	x22, [x8, #0x70]
100cc2e98:     	stp	xzr, xzr, [x8, #0x68]
100cc2e9c:     	mov	w25, #0x40              ; =64
100cc2ea0:     	str	xzr, [x8, #0x60]
100cc2ea4:     	ldp	x10, x9, [sp, #0x60]
100cc2ea8:     	mov	x21, x20
100cc2eac:     	b	0x100cc25a8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x94c>
100cc2eb0:     	mov	x19, #0x0               ; =0
100cc2eb4:     	mov	x23, #0x0               ; =0
100cc2eb8:     	mov	x27, #0x0               ; =0
100cc2ebc:     	ldr	q0, [x24, #0x60]
100cc2ec0:     	str	q0, [sp, #0x70]
100cc2ec4:     	ldr	x22, [x24, #0x70]
100cc2ec8:     	str	xzr, [x24, #0x70]
100cc2ecc:     	mov	w25, #0x41              ; =65
100cc2ed0:     	b	0x100cc2cb4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1058>
100cc2ed4:     	mov	x19, #0x0               ; =0
100cc2ed8:     	mov	x23, #0x0               ; =0
100cc2edc:     	ldr	x8, [sp, #0x88]
100cc2ee0:     	ldr	q0, [x8, #0x60]
100cc2ee4:     	str	q0, [sp, #0x70]
100cc2ee8:     	ldr	x22, [x8, #0x70]
100cc2eec:     	str	xzr, [x8, #0x70]
100cc2ef0:     	mov	w25, #0x41              ; =65
100cc2ef4:     	b	0x100cc2f98 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x133c>
100cc2ef8:     	ldr	x8, [sp, #0x88]
100cc2efc:     	ldr	q0, [x8, #0x60]
100cc2f00:     	str	q0, [sp, #0x70]
100cc2f04:     	ldr	x22, [x8, #0x70]
100cc2f08:     	stp	xzr, xzr, [x8, #0x68]
100cc2f0c:     	str	xzr, [x8, #0x60]
100cc2f10:     	ldr	x8, [x20]
100cc2f14:     	subs	x8, x8, #0x1
100cc2f18:     	str	x8, [x20]
100cc2f1c:     	b.ne	0x100cc2f30 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x12d4>
100cc2f20:     	ldr	x8, [x20, #0x8]
100cc2f24:     	ldr	x8, [x8, #0x30]
100cc2f28:     	mov	x0, x20
100cc2f2c:     	blr	x8
100cc2f30:     	mov	x19, #0x0               ; =0
100cc2f34:     	mov	x23, #0x0               ; =0
100cc2f38:     	mov	w25, #0x49              ; =73
100cc2f3c:     	b	0x100cc2f9c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1340>
100cc2f40:     	ldr	x8, [x20, #0x8]
100cc2f44:     	ldr	x8, [x8, #0x30]
100cc2f48:     	mov	x0, x20
100cc2f4c:     	blr	x8
100cc2f50:     	ldr	x8, [x22]
100cc2f54:     	subs	x8, x8, #0x1
100cc2f58:     	str	x8, [x22]
100cc2f5c:     	b.ne	0x100cc2e1c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x11c0>
100cc2f60:     	ldr	x8, [x22, #0x8]
100cc2f64:     	ldr	x8, [x8, #0x30]
100cc2f68:     	mov	x0, x22
100cc2f6c:     	blr	x8
100cc2f70:     	ldr	x8, [sp, #0x58]
100cc2f74:     	cbnz	x8, 0x100cc2e24 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x11c8>
100cc2f78:     	mov	x19, #0x0               ; =0
100cc2f7c:     	mov	x23, #0x0               ; =0
100cc2f80:     	ldr	x8, [sp, #0x88]
100cc2f84:     	ldr	q0, [x8, #0x60]
100cc2f88:     	str	q0, [sp, #0x70]
100cc2f8c:     	ldr	x22, [x8, #0x70]
100cc2f90:     	str	xzr, [x8, #0x70]
100cc2f94:     	mov	w25, #0x45              ; =69
100cc2f98:     	stp	xzr, xzr, [x8, #0x60]
100cc2f9c:     	ldp	x10, x9, [sp, #0x60]
100cc2fa0:     	ldr	x26, [sp, #0x50]
100cc2fa4:     	mov	x21, x28
100cc2fa8:     	b	0x100cc25a8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x94c>
100cc2fac:     	mov	w8, #0x4c               ; =76
100cc2fb0:     	str	w8, [x28, #0x28]
100cc2fb4:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc2fb8:     	add	x8, x8, #0x5c0
100cc2fbc:     	ldr	x2, [x8]
100cc2fc0:     	ldr	x8, [x8, #0x48]
100cc2fc4:     	add	x3, x8, #0x18
100cc2fc8:     	ldp	x1, x0, [sp, #0x80]
100cc2fcc:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100cc2fd0:     	cbz	x0, 0x100cc30ac <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1450>
100cc2fd4:     	mov	x24, x0
100cc2fd8:     	mov	x20, #0x0               ; =0
100cc2fdc:     	ldr	x25, [sp, #0x80]
100cc2fe0:     	ldur	x22, [x29, #-0x88]
100cc2fe4:     	ldr	x26, [sp, #0x50]
100cc2fe8:     	mov	x23, x27
100cc2fec:     	ldr	x19, [sp, #0x90]
100cc2ff0:     	b	0x100cc29fc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0xda0>
100cc2ff4:     	ldr	x2, [x23, #0x160]
100cc2ff8:     	ldr	x0, [sp, #0x88]
100cc2ffc:     	ldr	x1, [sp, #0x58]
100cc3000:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc3004:     	cbz	x0, 0x100cc3220 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x15c4>
100cc3008:     	mov	x20, x0
100cc300c:     	mov	w8, #0x4d               ; =77
100cc3010:     	str	w8, [x28, #0x28]
100cc3014:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc3018:     	ldr	x2, [x8, #0x610]
100cc301c:     	ldr	x0, [sp, #0x88]
100cc3020:     	mov	x1, x20
100cc3024:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100cc3028:     	mov	x24, x0
100cc302c:     	ldr	x8, [x20]
100cc3030:     	subs	x8, x8, #0x1
100cc3034:     	str	x8, [x20]
100cc3038:     	b.ne	0x100cc304c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x13f0>
100cc303c:     	ldr	x8, [x20, #0x8]
100cc3040:     	ldr	x8, [x8, #0x30]
100cc3044:     	mov	x0, x20
100cc3048:     	blr	x8
100cc304c:     	cbz	x24, 0x100cc3220 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x15c4>
100cc3050:     	mov	x0, x24
100cc3054:     	bl	0x100cbed78 <_CHECK_IF_TRUE>
100cc3058:     	cmp	w0, #0x1
100cc305c:     	b.eq	0x100cc30fc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x14a0>
100cc3060:     	cmn	w0, #0x1
100cc3064:     	b.ne	0x100cc30d0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1474>
100cc3068:     	ldr	x8, [sp, #0x88]
100cc306c:     	ldr	q0, [x8, #0x60]
100cc3070:     	str	q0, [sp, #0x70]
100cc3074:     	ldr	x22, [x8, #0x70]
100cc3078:     	stp	xzr, xzr, [x8, #0x68]
100cc307c:     	str	xzr, [x8, #0x60]
100cc3080:     	ldr	x8, [x24]
100cc3084:     	subs	x8, x8, #0x1
100cc3088:     	str	x8, [x24]
100cc308c:     	b.ne	0x100cc30a0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1444>
100cc3090:     	ldr	x8, [x24, #0x8]
100cc3094:     	ldr	x8, [x8, #0x30]
100cc3098:     	mov	x0, x24
100cc309c:     	blr	x8
100cc30a0:     	mov	x19, #0x0               ; =0
100cc30a4:     	mov	w25, #0x4d              ; =77
100cc30a8:     	b	0x100cc3240 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x15e4>
100cc30ac:     	mov	x19, #0x0               ; =0
100cc30b0:     	ldr	x8, [sp, #0x88]
100cc30b4:     	ldr	q0, [x8, #0x60]
100cc30b8:     	str	q0, [sp, #0x70]
100cc30bc:     	ldr	x22, [x8, #0x70]
100cc30c0:     	str	xzr, [x8, #0x70]
100cc30c4:     	mov	w25, #0x4c              ; =76
100cc30c8:     	b	0x100cc323c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x15e0>
100cc30cc:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100cc30d0:     	ldr	x8, [x24]
100cc30d4:     	subs	x8, x8, #0x1
100cc30d8:     	str	x8, [x24]
100cc30dc:     	b.ne	0x100cc30f0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1494>
100cc30e0:     	ldr	x8, [x24, #0x8]
100cc30e4:     	ldr	x8, [x8, #0x30]
100cc30e8:     	mov	x0, x24
100cc30ec:     	blr	x8
100cc30f0:     	ldr	x0, [sp, #0x88]
100cc30f4:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100cc30f8:     	mov	x24, x0
100cc30fc:     	ldr	x0, [sp, #0x88]
100cc3100:     	mov	x1, x24
100cc3104:     	mov	x2, #0x0                ; =0
100cc3108:     	bl	0x10240eedc <_TO_DICT>
100cc310c:     	mov	x20, x0
100cc3110:     	ldr	x8, [x24]
100cc3114:     	subs	x8, x8, #0x1
100cc3118:     	str	x8, [x24]
100cc311c:     	b.ne	0x100cc3130 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x14d4>
100cc3120:     	ldr	x8, [x24, #0x8]
100cc3124:     	ldr	x8, [x8, #0x30]
100cc3128:     	mov	x0, x24
100cc312c:     	blr	x8
100cc3130:     	cbz	x20, 0x100cc3220 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x15c4>
100cc3134:     	adrp	x22, 0x10261b000 <__MergedGlobals.220+0x128>
100cc3138:     	add	x22, x22, #0x508
100cc313c:     	ldp	x2, x1, [x22, #0x110]
100cc3140:     	mov	x0, x20
100cc3144:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cc3148:     	ldr	x19, [x22]
100cc314c:     	ldr	x25, [x22, #0x120]
100cc3150:     	mov	w0, #0x5                ; =5
100cc3154:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100cc3158:     	mov	x24, x0
100cc315c:     	mov	x1, x19
100cc3160:     	mov	x2, x25
100cc3164:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cc3168:     	ldr	x19, [x22, #0x128]
100cc316c:     	ldr	x2, [x23, #0x160]
100cc3170:     	ldr	x0, [sp, #0x88]
100cc3174:     	ldr	x1, [sp, #0x58]
100cc3178:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc317c:     	cbz	x0, 0x100cc33a0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1744>
100cc3180:     	mov	x22, x0
100cc3184:     	mov	w8, #0x51               ; =81
100cc3188:     	str	w8, [x28, #0x28]
100cc318c:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc3190:     	ldr	x2, [x8, #0x638]
100cc3194:     	ldr	x0, [sp, #0x88]
100cc3198:     	mov	x1, x22
100cc319c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100cc31a0:     	mov	x25, x0
100cc31a4:     	ldr	x8, [x22]
100cc31a8:     	subs	x8, x8, #0x1
100cc31ac:     	str	x8, [x22]
100cc31b0:     	b.ne	0x100cc31c4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1568>
100cc31b4:     	ldr	x8, [x22, #0x8]
100cc31b8:     	ldr	x8, [x8, #0x30]
100cc31bc:     	mov	x0, x22
100cc31c0:     	blr	x8
100cc31c4:     	cbz	x25, 0x100cc33a0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1744>
100cc31c8:     	mov	x0, x25
100cc31cc:     	bl	0x100cbed78 <_CHECK_IF_TRUE>
100cc31d0:     	cmp	w0, #0x1
100cc31d4:     	b.eq	0x100cc3284 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1628>
100cc31d8:     	cmn	w0, #0x1
100cc31dc:     	b.ne	0x100cc3250 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x15f4>
100cc31e0:     	ldr	x8, [sp, #0x88]
100cc31e4:     	ldr	q0, [x8, #0x60]
100cc31e8:     	str	q0, [sp, #0x70]
100cc31ec:     	ldr	x22, [x8, #0x70]
100cc31f0:     	stp	xzr, xzr, [x8, #0x68]
100cc31f4:     	str	xzr, [x8, #0x60]
100cc31f8:     	ldr	x8, [x25]
100cc31fc:     	subs	x8, x8, #0x1
100cc3200:     	str	x8, [x25]
100cc3204:     	b.ne	0x100cc3218 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x15bc>
100cc3208:     	ldr	x8, [x25, #0x8]
100cc320c:     	ldr	x8, [x8, #0x30]
100cc3210:     	mov	x0, x25
100cc3214:     	blr	x8
100cc3218:     	mov	w25, #0x51              ; =81
100cc321c:     	b	0x100cc33bc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1760>
100cc3220:     	mov	x19, #0x0               ; =0
100cc3224:     	ldr	x8, [sp, #0x88]
100cc3228:     	ldr	q0, [x8, #0x60]
100cc322c:     	str	q0, [sp, #0x70]
100cc3230:     	ldr	x22, [x8, #0x70]
100cc3234:     	str	xzr, [x8, #0x70]
100cc3238:     	mov	w25, #0x4d              ; =77
100cc323c:     	stp	xzr, xzr, [x8, #0x60]
100cc3240:     	ldp	x10, x9, [sp, #0x60]
100cc3244:     	ldp	x26, x23, [sp, #0x50]
100cc3248:     	mov	x21, x28
100cc324c:     	b	0x100cc25a8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x94c>
100cc3250:     	ldr	x8, [x25]
100cc3254:     	subs	x8, x8, #0x1
100cc3258:     	str	x8, [x25]
100cc325c:     	b.ne	0x100cc3270 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1614>
100cc3260:     	ldr	x8, [x25, #0x8]
100cc3264:     	ldr	x8, [x8, #0x30]
100cc3268:     	mov	x0, x25
100cc326c:     	blr	x8
100cc3270:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc3274:     	ldr	x25, [x8, #0x640]
100cc3278:     	ldr	x8, [x25]
100cc327c:     	add	x8, x8, #0x1
100cc3280:     	str	x8, [x25]
100cc3284:     	mov	x0, x25
100cc3288:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100cc328c:     	mov	x22, x0
100cc3290:     	ldr	x8, [x25]
100cc3294:     	subs	x8, x8, #0x1
100cc3298:     	str	x8, [x25]
100cc329c:     	b.ne	0x100cc32b0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1654>
100cc32a0:     	ldr	x8, [x25, #0x8]
100cc32a4:     	ldr	x8, [x8, #0x30]
100cc32a8:     	mov	x0, x25
100cc32ac:     	blr	x8
100cc32b0:     	cbz	x22, 0x100cc33a0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1744>
100cc32b4:     	mov	x0, x24
100cc32b8:     	mov	x1, x19
100cc32bc:     	mov	x2, x22
100cc32c0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cc32c4:     	ldr	x8, [x22]
100cc32c8:     	subs	x8, x8, #0x1
100cc32cc:     	str	x8, [x22]
100cc32d0:     	b.ne	0x100cc32e4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1688>
100cc32d4:     	ldr	x8, [x22, #0x8]
100cc32d8:     	ldr	x8, [x8, #0x30]
100cc32dc:     	mov	x0, x22
100cc32e0:     	blr	x8
100cc32e4:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc32e8:     	ldr	x19, [x8, #0x648]
100cc32ec:     	ldr	x2, [x23, #0x160]
100cc32f0:     	ldr	x0, [sp, #0x88]
100cc32f4:     	ldr	x1, [sp, #0x58]
100cc32f8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc32fc:     	cbz	x0, 0x100cc3530 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x18d4>
100cc3300:     	mov	x22, x0
100cc3304:     	mov	w8, #0x52               ; =82
100cc3308:     	str	w8, [x28, #0x28]
100cc330c:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc3310:     	ldr	x2, [x8, #0x650]
100cc3314:     	ldr	x0, [sp, #0x88]
100cc3318:     	mov	x1, x22
100cc331c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100cc3320:     	mov	x25, x0
100cc3324:     	ldr	x8, [x22]
100cc3328:     	subs	x8, x8, #0x1
100cc332c:     	str	x8, [x22]
100cc3330:     	b.ne	0x100cc3344 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x16e8>
100cc3334:     	ldr	x8, [x22, #0x8]
100cc3338:     	ldr	x8, [x8, #0x30]
100cc333c:     	mov	x0, x22
100cc3340:     	blr	x8
100cc3344:     	cbz	x25, 0x100cc3530 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x18d4>
100cc3348:     	mov	x0, x25
100cc334c:     	bl	0x100cbed78 <_CHECK_IF_TRUE>
100cc3350:     	cmp	w0, #0x1
100cc3354:     	b.eq	0x100cc3420 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x17c4>
100cc3358:     	cmn	w0, #0x1
100cc335c:     	b.ne	0x100cc33f0 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1794>
100cc3360:     	ldr	x8, [sp, #0x88]
100cc3364:     	ldr	q0, [x8, #0x60]
100cc3368:     	str	q0, [sp, #0x70]
100cc336c:     	ldr	x22, [x8, #0x70]
100cc3370:     	stp	xzr, xzr, [x8, #0x68]
100cc3374:     	str	xzr, [x8, #0x60]
100cc3378:     	ldr	x8, [x25]
100cc337c:     	subs	x8, x8, #0x1
100cc3380:     	str	x8, [x25]
100cc3384:     	b.ne	0x100cc3398 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x173c>
100cc3388:     	ldr	x8, [x25, #0x8]
100cc338c:     	ldr	x8, [x8, #0x30]
100cc3390:     	mov	x0, x25
100cc3394:     	blr	x8
100cc3398:     	mov	w25, #0x52              ; =82
100cc339c:     	b	0x100cc33bc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1760>
100cc33a0:     	ldr	x8, [sp, #0x88]
100cc33a4:     	ldr	q0, [x8, #0x60]
100cc33a8:     	str	q0, [sp, #0x70]
100cc33ac:     	ldr	x22, [x8, #0x70]
100cc33b0:     	str	xzr, [x8, #0x70]
100cc33b4:     	mov	w25, #0x51              ; =81
100cc33b8:     	stp	xzr, xzr, [x8, #0x60]
100cc33bc:     	ldr	x8, [x24]
100cc33c0:     	subs	x8, x8, #0x1
100cc33c4:     	str	x8, [x24]
100cc33c8:     	b.ne	0x100cc33dc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1780>
100cc33cc:     	ldr	x8, [x24, #0x8]
100cc33d0:     	ldr	x8, [x8, #0x30]
100cc33d4:     	mov	x0, x24
100cc33d8:     	blr	x8
100cc33dc:     	ldp	x10, x9, [sp, #0x60]
100cc33e0:     	ldp	x26, x23, [sp, #0x50]
100cc33e4:     	mov	x19, x20
100cc33e8:     	mov	x21, x28
100cc33ec:     	b	0x100cc25a8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x94c>
100cc33f0:     	ldr	x8, [x25]
100cc33f4:     	subs	x8, x8, #0x1
100cc33f8:     	str	x8, [x25]
100cc33fc:     	b.ne	0x100cc3410 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x17b4>
100cc3400:     	ldr	x8, [x25, #0x8]
100cc3404:     	ldr	x8, [x8, #0x30]
100cc3408:     	mov	x0, x25
100cc340c:     	blr	x8
100cc3410:     	ldr	x25, [x23, #0x50]
100cc3414:     	ldr	x8, [x25]
100cc3418:     	add	x8, x8, #0x1
100cc341c:     	str	x8, [x25]
100cc3420:     	ldr	x0, [sp, #0x88]
100cc3424:     	mov	x1, x25
100cc3428:     	bl	0x10240cad0 <_BUILTIN_BYTES1>
100cc342c:     	mov	x22, x0
100cc3430:     	ldr	x8, [x25]
100cc3434:     	subs	x8, x8, #0x1
100cc3438:     	str	x8, [x25]
100cc343c:     	b.ne	0x100cc3450 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x17f4>
100cc3440:     	ldr	x8, [x25, #0x8]
100cc3444:     	ldr	x8, [x8, #0x30]
100cc3448:     	mov	x0, x25
100cc344c:     	blr	x8
100cc3450:     	cbz	x22, 0x100cc3530 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x18d4>
100cc3454:     	mov	x0, x24
100cc3458:     	mov	x1, x19
100cc345c:     	mov	x2, x22
100cc3460:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cc3464:     	ldr	x8, [x22]
100cc3468:     	subs	x8, x8, #0x1
100cc346c:     	str	x8, [x22]
100cc3470:     	b.ne	0x100cc3484 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1828>
100cc3474:     	ldr	x8, [x22, #0x8]
100cc3478:     	ldr	x8, [x8, #0x30]
100cc347c:     	mov	x0, x22
100cc3480:     	blr	x8
100cc3484:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc3488:     	ldr	x19, [x8, #0x658]
100cc348c:     	ldr	x2, [x23, #0x160]
100cc3490:     	ldr	x0, [sp, #0x88]
100cc3494:     	ldr	x1, [sp, #0x58]
100cc3498:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100cc349c:     	cbz	x0, 0x100cc354c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x18f0>
100cc34a0:     	mov	x22, x0
100cc34a4:     	mov	w8, #0x54               ; =84
100cc34a8:     	str	w8, [x28, #0x28]
100cc34ac:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc34b0:     	ldr	x2, [x8, #0x660]
100cc34b4:     	ldr	x0, [sp, #0x88]
100cc34b8:     	mov	x1, x22
100cc34bc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100cc34c0:     	mov	x25, x0
100cc34c4:     	ldr	x8, [x22]
100cc34c8:     	subs	x8, x8, #0x1
100cc34cc:     	str	x8, [x22]
100cc34d0:     	b.ne	0x100cc34e4 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1888>
100cc34d4:     	ldr	x8, [x22, #0x8]
100cc34d8:     	ldr	x8, [x8, #0x30]
100cc34dc:     	mov	x0, x22
100cc34e0:     	blr	x8
100cc34e4:     	cbz	x25, 0x100cc354c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x18f0>
100cc34e8:     	mov	x0, x25
100cc34ec:     	bl	0x100cbed78 <_CHECK_IF_TRUE>
100cc34f0:     	cmp	w0, #0x1
100cc34f4:     	b.eq	0x100cc359c <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1940>
100cc34f8:     	cmn	w0, #0x1
100cc34fc:     	b.ne	0x100cc3568 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x190c>
100cc3500:     	ldr	x8, [sp, #0x88]
100cc3504:     	ldr	q0, [x8, #0x60]
100cc3508:     	str	q0, [sp, #0x70]
100cc350c:     	ldr	x22, [x8, #0x70]
100cc3510:     	stp	xzr, xzr, [x8, #0x68]
100cc3514:     	str	xzr, [x8, #0x60]
100cc3518:     	ldr	x8, [x25]
100cc351c:     	subs	x8, x8, #0x1
100cc3520:     	str	x8, [x25]
100cc3524:     	b.eq	0x100cc3630 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x19d4>
100cc3528:     	mov	w25, #0x54              ; =84
100cc352c:     	b	0x100cc33bc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1760>
100cc3530:     	ldr	x8, [sp, #0x88]
100cc3534:     	ldr	q0, [x8, #0x60]
100cc3538:     	str	q0, [sp, #0x70]
100cc353c:     	ldr	x22, [x8, #0x70]
100cc3540:     	str	xzr, [x8, #0x70]
100cc3544:     	mov	w25, #0x52              ; =82
100cc3548:     	b	0x100cc33b8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x175c>
100cc354c:     	ldr	x8, [sp, #0x88]
100cc3550:     	ldr	q0, [x8, #0x60]
100cc3554:     	str	q0, [sp, #0x70]
100cc3558:     	ldr	x22, [x8, #0x70]
100cc355c:     	str	xzr, [x8, #0x70]
100cc3560:     	mov	w25, #0x54              ; =84
100cc3564:     	b	0x100cc33b8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x175c>
100cc3568:     	ldr	x8, [x25]
100cc356c:     	subs	x8, x8, #0x1
100cc3570:     	str	x8, [x25]
100cc3574:     	b.ne	0x100cc3588 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x192c>
100cc3578:     	ldr	x8, [x25, #0x8]
100cc357c:     	ldr	x8, [x8, #0x30]
100cc3580:     	mov	x0, x25
100cc3584:     	blr	x8
100cc3588:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc358c:     	ldr	x25, [x8, #0x668]
100cc3590:     	ldr	x8, [x25]
100cc3594:     	add	x8, x8, #0x1
100cc3598:     	str	x8, [x25]
100cc359c:     	mov	x0, x25
100cc35a0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100cc35a4:     	mov	x22, x0
100cc35a8:     	ldr	x8, [x25]
100cc35ac:     	subs	x8, x8, #0x1
100cc35b0:     	str	x8, [x25]
100cc35b4:     	b.ne	0x100cc35c8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x196c>
100cc35b8:     	ldr	x8, [x25, #0x8]
100cc35bc:     	ldr	x8, [x8, #0x30]
100cc35c0:     	mov	x0, x25
100cc35c4:     	blr	x8
100cc35c8:     	cbz	x22, 0x100cc3614 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x19b8>
100cc35cc:     	mov	x0, x24
100cc35d0:     	mov	x1, x19
100cc35d4:     	mov	x2, x22
100cc35d8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cc35dc:     	ldr	x8, [x22]
100cc35e0:     	subs	x8, x8, #0x1
100cc35e4:     	str	x8, [x22]
100cc35e8:     	b.ne	0x100cc35fc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x19a0>
100cc35ec:     	ldr	x8, [x22, #0x8]
100cc35f0:     	ldr	x8, [x8, #0x30]
100cc35f4:     	mov	x0, x22
100cc35f8:     	blr	x8
100cc35fc:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc3600:     	ldr	x1, [x8, #0x528]
100cc3604:     	mov	x0, x24
100cc3608:     	mov	x2, x20
100cc360c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100cc3610:     	b	0x100cc2fdc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1380>
100cc3614:     	ldr	x8, [sp, #0x88]
100cc3618:     	ldr	q0, [x8, #0x60]
100cc361c:     	str	q0, [sp, #0x70]
100cc3620:     	ldr	x22, [x8, #0x70]
100cc3624:     	str	xzr, [x8, #0x70]
100cc3628:     	mov	w25, #0x53              ; =83
100cc362c:     	b	0x100cc33b8 <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x175c>
100cc3630:     	ldr	x8, [x25, #0x8]
100cc3634:     	ldr	x8, [x8, #0x30]
100cc3638:     	mov	x0, x25
100cc363c:     	blr	x8
100cc3640:     	mov	w25, #0x54              ; =84
100cc3644:     	b	0x100cc33bc <_impl_backend$services$model_catalog_route_service$$$function__6__handle_catalog+0x1760>

0000000100cc3648 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get>:
100cc3648:     	sub	sp, sp, #0x90
100cc364c:     	stp	x28, x27, [sp, #0x30]
100cc3650:     	stp	x26, x25, [sp, #0x40]
100cc3654:     	stp	x24, x23, [sp, #0x50]
100cc3658:     	stp	x22, x21, [sp, #0x60]
100cc365c:     	stp	x20, x19, [sp, #0x70]
100cc3660:     	stp	x29, x30, [sp, #0x80]
100cc3664:     	add	x29, sp, #0x80
100cc3668:     	mov	x22, x0
100cc366c:     	ldp	x21, x20, [x2]
100cc3670:     	ldr	x19, [x2, #0x10]
100cc3674:     	adrp	x27, 0x10261b000 <__MergedGlobals.220+0x128>
100cc3678:     	ldr	x23, [x27, #0x4f8]
100cc367c:     	cbz	x23, 0x100cc36bc <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x74>
100cc3680:     	ldr	x8, [x23]
100cc3684:     	cmp	x8, #0x2
100cc3688:     	b.lt	0x100cc3698 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x50>
100cc368c:     	sub	x8, x8, #0x1
100cc3690:     	str	x8, [x23]
100cc3694:     	b	0x100cc36bc <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x74>
100cc3698:     	ldr	x9, [x23, #0x10]
100cc369c:     	cbz	x9, 0x100cc36e4 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x9c>
100cc36a0:     	subs	x8, x8, #0x1
100cc36a4:     	str	x8, [x23]
100cc36a8:     	b.ne	0x100cc36bc <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x74>
100cc36ac:     	ldr	x8, [x23, #0x8]
100cc36b0:     	ldr	x8, [x8, #0x30]
100cc36b4:     	mov	x0, x23
100cc36b8:     	blr	x8
100cc36bc:     	adrp	x24, 0x10261b000 <__MergedGlobals.220+0x128>
100cc36c0:     	add	x24, x24, #0x4b8
100cc36c4:     	ldr	x1, [x24]
100cc36c8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100cc36cc:     	ldr	x2, [x8, #0xcf0]
100cc36d0:     	mov	x0, x22
100cc36d4:     	mov	w3, #0x18               ; =24
100cc36d8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100cc36dc:     	mov	x23, x0
100cc36e0:     	str	x0, [x24, #0x40]
100cc36e4:     	ldr	x9, [x22, #0x38]
100cc36e8:     	add	x10, x23, #0x58
100cc36ec:     	ldr	x8, [x9, #0x8]
100cc36f0:     	str	x8, [x23, #0x88]
100cc36f4:     	str	x10, [x9, #0x8]
100cc36f8:     	cbz	x8, 0x100cc3744 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0xfc>
100cc36fc:     	ldrb	w9, [x8, #0x45]
100cc3700:     	cmp	w9, #0x1
100cc3704:     	b.eq	0x100cc3724 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0xdc>
100cc3708:     	ldr	x9, [x8, #0x38]
100cc370c:     	ldr	x10, [x8, #0x20]
100cc3710:     	ldrsw	x11, [x10, #0xa8]
100cc3714:     	add	x10, x10, x11, lsl #1
100cc3718:     	add	x10, x10, #0xb8
100cc371c:     	cmp	x9, x10
100cc3720:     	b.lo	0x100cc3744 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0xfc>
100cc3724:     	ldr	x9, [x23, #0x80]
100cc3728:     	cbz	x9, 0x100cc3744 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0xfc>
100cc372c:     	ldr	x8, [x8, #0x28]
100cc3730:     	str	x8, [x9, #0x10]
100cc3734:     	cbz	x8, 0x100cc3744 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0xfc>
100cc3738:     	ldr	x9, [x8]
100cc373c:     	add	x9, x9, #0x1
100cc3740:     	str	x9, [x8]
100cc3744:     	str	wzr, [x23, #0x40]
100cc3748:     	ldr	x8, [x23]
100cc374c:     	add	x8, x8, #0x1
100cc3750:     	str	x8, [x23]
100cc3754:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc3758:     	ldr	x1, [x8, #0x670]
100cc375c:     	mov	x0, x19
100cc3760:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100cc3764:     	cmn	w0, #0x1
100cc3768:     	b.eq	0x100cc3814 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x1cc>
100cc376c:     	cmp	w0, #0x1
100cc3770:     	b.ne	0x100cc386c <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x224>
100cc3774:     	mov	w25, #0x5b              ; =91
100cc3778:     	str	w25, [x23, #0x28]
100cc377c:     	adrp	x8, 0x10261b000 <__MergedGlobals.220+0x128>
100cc3780:     	ldr	x2, [x8, #0x678]
100cc3784:     	mov	x0, x22
100cc3788:     	mov	x1, x21
100cc378c:     	mov	x3, x20
100cc3790:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100cc3794:     	cbz	x0, 0x100cc3818 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x1d0>
100cc3798:     	mov	x24, x0
100cc379c:     	ldr	x8, [x22, #0x38]
100cc37a0:     	ldr	x9, [x8, #0x8]
100cc37a4:     	ldp	x22, x9, [x9, #0x28]
100cc37a8:     	str	x9, [x8, #0x8]
100cc37ac:     	mov	w8, #-0x1               ; =-1
100cc37b0:     	str	w8, [x22, #0x40]
100cc37b4:     	ldr	x0, [x22, #0x10]
100cc37b8:     	cbz	x0, 0x100cc37dc <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x194>
100cc37bc:     	str	xzr, [x22, #0x10]
100cc37c0:     	ldr	x8, [x0]
100cc37c4:     	subs	x8, x8, #0x1
100cc37c8:     	str	x8, [x0]
100cc37cc:     	b.ne	0x100cc37dc <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x194>
100cc37d0:     	ldr	x8, [x0, #0x8]
100cc37d4:     	ldr	x8, [x8, #0x30]
100cc37d8:     	blr	x8
100cc37dc:     	ldr	x8, [x22]
100cc37e0:     	subs	x8, x8, #0x1
100cc37e4:     	str	x8, [x22]
100cc37e8:     	b.ne	0x100cc37fc <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x1b4>
100cc37ec:     	ldr	x8, [x22, #0x8]
100cc37f0:     	ldr	x8, [x8, #0x30]
100cc37f4:     	mov	x0, x22
100cc37f8:     	blr	x8
100cc37fc:     	str	xzr, [x22, #0x88]
100cc3800:     	ldr	x8, [x21]
100cc3804:     	subs	x8, x8, #0x1
100cc3808:     	str	x8, [x21]
100cc380c:     	b.ne	0x100cc38f8 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x2b0>
100cc3810:     	b	0x100cc38e8 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x2a0>
100cc3814:     	mov	w25, #0x5a              ; =90
100cc3818:     	ldr	q0, [x22, #0x60]
100cc381c:     	str	q0, [sp, #0x20]
100cc3820:     	ldr	x26, [x22, #0x70]
100cc3824:     	stp	xzr, xzr, [x22, #0x68]
100cc3828:     	str	xzr, [x22, #0x60]
100cc382c:     	cbz	x26, 0x100cc391c <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x2d4>
100cc3830:     	ldr	x8, [x26, #0x18]
100cc3834:     	cmp	x8, x23
100cc3838:     	b.eq	0x100cc3930 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x2e8>
100cc383c:     	mov	x0, x23
100cc3840:     	mov	x1, x25
100cc3844:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cc3848:     	mov	x24, x0
100cc384c:     	str	x26, [x0, #0x10]
100cc3850:     	ldr	x8, [x26]
100cc3854:     	cbnz	x8, 0x100cc3934 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x2ec>
100cc3858:     	ldr	x8, [x26, #0x8]
100cc385c:     	ldr	x8, [x8, #0x30]
100cc3860:     	mov	x0, x26
100cc3864:     	blr	x8
100cc3868:     	b	0x100cc3934 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x2ec>
100cc386c:     	ldr	x8, [x22, #0x38]
100cc3870:     	ldr	x9, [x8, #0x8]
100cc3874:     	ldp	x22, x9, [x9, #0x28]
100cc3878:     	str	x9, [x8, #0x8]
100cc387c:     	mov	w8, #-0x1               ; =-1
100cc3880:     	str	w8, [x22, #0x40]
100cc3884:     	ldr	x0, [x22, #0x10]
100cc3888:     	cbz	x0, 0x100cc38a0 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x258>
100cc388c:     	str	xzr, [x22, #0x10]
100cc3890:     	ldr	x8, [x0]
100cc3894:     	subs	x8, x8, #0x1
100cc3898:     	str	x8, [x0]
100cc389c:     	b.eq	0x100cc3b40 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x4f8>
100cc38a0:     	ldr	x8, [x22]
100cc38a4:     	subs	x8, x8, #0x1
100cc38a8:     	str	x8, [x22]
100cc38ac:     	b.ne	0x100cc38c0 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x278>
100cc38b0:     	ldr	x8, [x22, #0x8]
100cc38b4:     	ldr	x8, [x8, #0x30]
100cc38b8:     	mov	x0, x22
100cc38bc:     	blr	x8
100cc38c0:     	str	xzr, [x22, #0x88]
100cc38c4:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100cc38c8:     	ldr	x24, [x24, #0x388]
100cc38cc:     	ldr	x8, [x24]
100cc38d0:     	add	x8, x8, #0x1
100cc38d4:     	str	x8, [x24]
100cc38d8:     	ldr	x8, [x21]
100cc38dc:     	subs	x8, x8, #0x1
100cc38e0:     	str	x8, [x21]
100cc38e4:     	b.ne	0x100cc38f8 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x2b0>
100cc38e8:     	ldr	x8, [x21, #0x8]
100cc38ec:     	ldr	x8, [x8, #0x30]
100cc38f0:     	mov	x0, x21
100cc38f4:     	blr	x8
100cc38f8:     	ldr	x8, [x20]
100cc38fc:     	subs	x8, x8, #0x1
100cc3900:     	str	x8, [x20]
100cc3904:     	b.ne	0x100cc3afc <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x4b4>
100cc3908:     	ldr	x8, [x20, #0x8]
100cc390c:     	ldr	x8, [x8, #0x30]
100cc3910:     	mov	x0, x20
100cc3914:     	blr	x8
100cc3918:     	b	0x100cc3afc <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x4b4>
100cc391c:     	mov	x0, x23
100cc3920:     	mov	x1, x25
100cc3924:     	bl	0x102443930 <_MAKE_TRACEBACK>
100cc3928:     	mov	x24, x0
100cc392c:     	b	0x100cc3934 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x2ec>
100cc3930:     	mov	x24, x26
100cc3934:     	stp	x20, x19, [sp, #0x8]
100cc3938:     	str	x21, [sp]
100cc393c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100cc3940:     	add	x1, x1, #0x97d
100cc3944:     	mov	x0, x23
100cc3948:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100cc394c:     	ldr	x0, [x27, #0x4f8]
100cc3950:     	cmp	x23, x0
100cc3954:     	b.ne	0x100cc3978 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x330>
100cc3958:     	ldr	x8, [x0]
100cc395c:     	subs	x8, x8, #0x1
100cc3960:     	str	x8, [x0]
100cc3964:     	b.ne	0x100cc3974 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x32c>
100cc3968:     	ldr	x8, [x0, #0x8]
100cc396c:     	ldr	x8, [x8, #0x30]
100cc3970:     	blr	x8
100cc3974:     	str	xzr, [x27, #0x4f8]
100cc3978:     	ldr	x8, [x22, #0x38]
100cc397c:     	ldr	x9, [x8, #0x8]
100cc3980:     	ldp	x23, x9, [x9, #0x28]
100cc3984:     	str	x9, [x8, #0x8]
100cc3988:     	mov	w8, #-0x1               ; =-1
100cc398c:     	str	w8, [x23, #0x40]
100cc3990:     	ldr	x0, [x23, #0x10]
100cc3994:     	cbz	x0, 0x100cc39ac <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x364>
100cc3998:     	str	xzr, [x23, #0x10]
100cc399c:     	ldr	x8, [x0]
100cc39a0:     	subs	x8, x8, #0x1
100cc39a4:     	str	x8, [x0]
100cc39a8:     	b.eq	0x100cc3a0c <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x3c4>
100cc39ac:     	ldr	x8, [x23]
100cc39b0:     	subs	x8, x8, #0x1
100cc39b4:     	str	x8, [x23]
100cc39b8:     	b.eq	0x100cc3a28 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x3e0>
100cc39bc:     	str	xzr, [x23, #0x88]
100cc39c0:     	ldr	x8, [x21]
100cc39c4:     	subs	x8, x8, #0x1
100cc39c8:     	str	x8, [x21]
100cc39cc:     	b.eq	0x100cc3a4c <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x404>
100cc39d0:     	ldr	x8, [x20]
100cc39d4:     	subs	x8, x8, #0x1
100cc39d8:     	str	x8, [x20]
100cc39dc:     	b.eq	0x100cc3a6c <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x424>
100cc39e0:     	ldr	x8, [x19]
100cc39e4:     	subs	x8, x8, #0x1
100cc39e8:     	str	x8, [x19]
100cc39ec:     	b.eq	0x100cc3a8c <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x444>
100cc39f0:     	ldp	x0, x20, [x22, #0x60]
100cc39f4:     	ldr	x19, [x22, #0x70]
100cc39f8:     	ldr	q0, [sp, #0x20]
100cc39fc:     	str	q0, [x22, #0x60]
100cc3a00:     	str	x24, [x22, #0x70]
100cc3a04:     	cbnz	x0, 0x100cc3ab4 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x46c>
100cc3a08:     	b	0x100cc3ad0 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x488>
100cc3a0c:     	ldr	x8, [x0, #0x8]
100cc3a10:     	ldr	x8, [x8, #0x30]
100cc3a14:     	blr	x8
100cc3a18:     	ldr	x8, [x23]
100cc3a1c:     	subs	x8, x8, #0x1
100cc3a20:     	str	x8, [x23]
100cc3a24:     	b.ne	0x100cc39bc <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x374>
100cc3a28:     	ldr	x8, [x23, #0x8]
100cc3a2c:     	ldr	x8, [x8, #0x30]
100cc3a30:     	mov	x0, x23
100cc3a34:     	blr	x8
100cc3a38:     	str	xzr, [x23, #0x88]
100cc3a3c:     	ldr	x8, [x21]
100cc3a40:     	subs	x8, x8, #0x1
100cc3a44:     	str	x8, [x21]
100cc3a48:     	b.ne	0x100cc39d0 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x388>
100cc3a4c:     	ldr	x8, [x21, #0x8]
100cc3a50:     	ldr	x8, [x8, #0x30]
100cc3a54:     	mov	x0, x21
100cc3a58:     	blr	x8
100cc3a5c:     	ldr	x8, [x20]
100cc3a60:     	subs	x8, x8, #0x1
100cc3a64:     	str	x8, [x20]
100cc3a68:     	b.ne	0x100cc39e0 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x398>
100cc3a6c:     	ldr	x8, [x20, #0x8]
100cc3a70:     	ldr	x8, [x8, #0x30]
100cc3a74:     	mov	x0, x20
100cc3a78:     	blr	x8
100cc3a7c:     	ldr	x8, [x19]
100cc3a80:     	subs	x8, x8, #0x1
100cc3a84:     	str	x8, [x19]
100cc3a88:     	b.ne	0x100cc39f0 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x3a8>
100cc3a8c:     	ldr	x8, [x19, #0x8]
100cc3a90:     	ldr	x8, [x8, #0x30]
100cc3a94:     	mov	x0, x19
100cc3a98:     	blr	x8
100cc3a9c:     	ldp	x0, x20, [x22, #0x60]
100cc3aa0:     	ldr	x19, [x22, #0x70]
100cc3aa4:     	ldr	q0, [sp, #0x20]
100cc3aa8:     	str	q0, [x22, #0x60]
100cc3aac:     	str	x24, [x22, #0x70]
100cc3ab0:     	cbz	x0, 0x100cc3ad0 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x488>
100cc3ab4:     	ldr	x8, [x0]
100cc3ab8:     	subs	x8, x8, #0x1
100cc3abc:     	str	x8, [x0]
100cc3ac0:     	b.ne	0x100cc3ad0 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x488>
100cc3ac4:     	ldr	x8, [x0, #0x8]
100cc3ac8:     	ldr	x8, [x8, #0x30]
100cc3acc:     	blr	x8
100cc3ad0:     	cbz	x20, 0x100cc3af4 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x4ac>
100cc3ad4:     	ldr	x8, [x20]
100cc3ad8:     	subs	x8, x8, #0x1
100cc3adc:     	str	x8, [x20]
100cc3ae0:     	b.ne	0x100cc3af4 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x4ac>
100cc3ae4:     	ldr	x8, [x20, #0x8]
100cc3ae8:     	ldr	x8, [x8, #0x30]
100cc3aec:     	mov	x0, x20
100cc3af0:     	blr	x8
100cc3af4:     	mov	x24, #0x0               ; =0
100cc3af8:     	cbz	x19, 0x100cc3b1c <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x4d4>
100cc3afc:     	ldr	x8, [x19]
100cc3b00:     	subs	x8, x8, #0x1
100cc3b04:     	str	x8, [x19]
100cc3b08:     	b.ne	0x100cc3b1c <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x4d4>
100cc3b0c:     	ldr	x8, [x19, #0x8]
100cc3b10:     	ldr	x8, [x8, #0x30]
100cc3b14:     	mov	x0, x19
100cc3b18:     	blr	x8
100cc3b1c:     	mov	x0, x24
100cc3b20:     	ldp	x29, x30, [sp, #0x80]
100cc3b24:     	ldp	x20, x19, [sp, #0x70]
100cc3b28:     	ldp	x22, x21, [sp, #0x60]
100cc3b2c:     	ldp	x24, x23, [sp, #0x50]
100cc3b30:     	ldp	x26, x25, [sp, #0x40]
100cc3b34:     	ldp	x28, x27, [sp, #0x30]
100cc3b38:     	add	sp, sp, #0x90
100cc3b3c:     	ret
100cc3b40:     	ldr	x8, [x0, #0x8]
100cc3b44:     	ldr	x8, [x8, #0x30]
100cc3b48:     	blr	x8
100cc3b4c:     	ldr	x8, [x22]
100cc3b50:     	subs	x8, x8, #0x1
100cc3b54:     	str	x8, [x22]
100cc3b58:     	b.ne	0x100cc38c0 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x278>
100cc3b5c:     	b	0x100cc38b0 <_impl_backend$services$model_catalog_route_service$$$function__7_handle_get+0x268>

00000001024bbdd4 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value.cold.1>:
1024bbdd4:     	sub	sp, sp, #0x30
1024bbdd8:     	stp	x20, x19, [sp, #0x10]
1024bbddc:     	stp	x29, x30, [sp, #0x20]
1024bbde0:     	add	x29, sp, #0x20
1024bbde4:     	mov	x19, x0
1024bbde8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024bbdec:     	ldr	x8, [x8, #0x1c0]
1024bbdf0:     	ldr	x0, [x8]
1024bbdf4:     	ldr	x8, [x1, #0x18]
1024bbdf8:     	str	x8, [sp]
1024bbdfc:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1024bbe00:     	add	x1, x1, #0x981
1024bbe04:     	bl	0x102592940 <dyld_stub_binder+0x102592940>
1024bbe08:     	ldr	x8, [x19]
1024bbe0c:     	subs	x8, x8, #0x1
1024bbe10:     	str	x8, [x19]
1024bbe14:     	b.ne	0x1024bbe1c <_impl_backend$services$model_catalog_route_service$$$function__3__header_value.cold.1+0x48>
1024bbe18:     	bl	0x100cc3b60 <_OUTLINED_FUNCTION_0>
1024bbe1c:     	ldp	x29, x30, [sp, #0x20]
1024bbe20:     	b	0x100cc3b90 <_OUTLINED_FUNCTION_3>

00000001024bbe24 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value.cold.2>:
1024bbe24:     	sub	sp, sp, #0x30
1024bbe28:     	stp	x20, x19, [sp, #0x10]
1024bbe2c:     	stp	x29, x30, [sp, #0x20]
1024bbe30:     	add	x29, sp, #0x20
1024bbe34:     	mov	x19, x1
1024bbe38:     	ldr	x8, [x0]
1024bbe3c:     	subs	x8, x8, #0x1
1024bbe40:     	str	x8, [x0]
1024bbe44:     	b.ne	0x1024bbe54 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value.cold.2+0x30>
1024bbe48:     	ldr	x8, [x0, #0x8]
1024bbe4c:     	ldr	x8, [x8, #0x30]
1024bbe50:     	blr	x8
1024bbe54:     	mov	w8, #0x2                ; =2
1024bbe58:     	str	x8, [sp]
1024bbe5c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024bbe60:     	add	x0, x0, #0xaca
1024bbe64:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024bbe68:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024bbe6c:     	ldr	x8, [x8, #0x1e8]
1024bbe70:     	ldr	x8, [x8]
1024bbe74:     	ldr	x9, [x8]
1024bbe78:     	add	x9, x9, #0x1
1024bbe7c:     	str	x9, [x8]
1024bbe80:     	fmov	d0, x8
1024bbe84:     	mov.d	v0[1], x0
1024bbe88:     	str	q0, [x19]
1024bbe8c:     	ldp	x29, x30, [sp, #0x20]
1024bbe90:     	b	0x100cc3b90 <_OUTLINED_FUNCTION_3>

00000001024bbe94 <_impl_backend$services$model_catalog_route_service$$$function__3__header_value.cold.3>:
1024bbe94:     	sub	sp, sp, #0x20
1024bbe98:     	stp	x29, x30, [sp, #0x10]
1024bbe9c:     	add	x29, sp, #0x10
1024bbea0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024bbea4:     	ldr	x8, [x8, #0x1c0]
1024bbea8:     	ldr	x8, [x8]
1024bbeac:     	ldr	x9, [x0, #0x8]
1024bbeb0:     	ldr	x9, [x9, #0x18]
1024bbeb4:     	str	x9, [sp]
1024bbeb8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1024bbebc:     	add	x1, x1, #0xa73
1024bbec0:     	mov	x0, x8
1024bbec4:     	bl	0x102592940 <dyld_stub_binder+0x102592940>
1024bbec8:     	ldp	x29, x30, [sp, #0x10]
1024bbecc:     	add	sp, sp, #0x20
1024bbed0:     	ret

