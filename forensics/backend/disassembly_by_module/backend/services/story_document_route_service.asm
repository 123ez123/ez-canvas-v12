; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.story_document_route_service
; NOT original source code.

0000000100e26444 <_impl_backend$services$story_document_route_service$$$function__1___init__>:
100e26444:     	sub	sp, sp, #0xa0
100e26448:     	stp	x28, x27, [sp, #0x40]
100e2644c:     	stp	x26, x25, [sp, #0x50]
100e26450:     	stp	x24, x23, [sp, #0x60]
100e26454:     	stp	x22, x21, [sp, #0x70]
100e26458:     	stp	x20, x19, [sp, #0x80]
100e2645c:     	stp	x29, x30, [sp, #0x90]
100e26460:     	add	x29, sp, #0x90
100e26464:     	mov	x23, x1
100e26468:     	mov	x22, x0
100e2646c:     	ldp	x21, x20, [x2]
100e26470:     	ldr	x19, [x2, #0x10]
100e26474:     	stp	xzr, xzr, [sp, #0x20]
100e26478:     	str	xzr, [sp, #0x30]
100e2647c:     	adrp	x28, 0x102622000 <__MergedGlobals.111+0x168>
100e26480:     	ldr	x24, [x28, #0xd90]
100e26484:     	cbz	x24, 0x100e264c4 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x80>
100e26488:     	ldr	x8, [x24]
100e2648c:     	cmp	x8, #0x2
100e26490:     	b.lt	0x100e264a0 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x5c>
100e26494:     	sub	x8, x8, #0x1
100e26498:     	str	x8, [x24]
100e2649c:     	b	0x100e264c4 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x80>
100e264a0:     	ldr	x9, [x24, #0x10]
100e264a4:     	cbz	x9, 0x100e264ec <_impl_backend$services$story_document_route_service$$$function__1___init__+0xa8>
100e264a8:     	subs	x8, x8, #0x1
100e264ac:     	str	x8, [x24]
100e264b0:     	b.ne	0x100e264c4 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x80>
100e264b4:     	ldr	x8, [x24, #0x8]
100e264b8:     	ldr	x8, [x8, #0x30]
100e264bc:     	mov	x0, x24
100e264c0:     	blr	x8
100e264c4:     	adrp	x25, 0x102622000 <__MergedGlobals.111+0x168>
100e264c8:     	add	x25, x25, #0xd08
100e264cc:     	ldr	x1, [x25]
100e264d0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e264d4:     	ldr	x2, [x8, #0xde0]
100e264d8:     	mov	x0, x22
100e264dc:     	mov	w3, #0x20               ; =32
100e264e0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e264e4:     	mov	x24, x0
100e264e8:     	str	x0, [x25, #0x88]
100e264ec:     	ldr	x9, [x22, #0x38]
100e264f0:     	add	x10, x24, #0x58
100e264f4:     	ldr	x8, [x9, #0x8]
100e264f8:     	str	x8, [x24, #0x88]
100e264fc:     	str	x10, [x9, #0x8]
100e26500:     	cbz	x8, 0x100e2654c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x108>
100e26504:     	ldrb	w9, [x8, #0x45]
100e26508:     	cmp	w9, #0x1
100e2650c:     	b.eq	0x100e2652c <_impl_backend$services$story_document_route_service$$$function__1___init__+0xe8>
100e26510:     	ldr	x9, [x8, #0x38]
100e26514:     	ldr	x10, [x8, #0x20]
100e26518:     	ldrsw	x11, [x10, #0xa8]
100e2651c:     	add	x10, x10, x11, lsl #1
100e26520:     	add	x10, x10, #0xb8
100e26524:     	cmp	x9, x10
100e26528:     	b.lo	0x100e2654c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x108>
100e2652c:     	ldr	x9, [x24, #0x80]
100e26530:     	cbz	x9, 0x100e2654c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x108>
100e26534:     	ldr	x8, [x8, #0x28]
100e26538:     	str	x8, [x9, #0x10]
100e2653c:     	cbz	x8, 0x100e2654c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x108>
100e26540:     	ldr	x9, [x8]
100e26544:     	add	x9, x9, #0x1
100e26548:     	str	x9, [x8]
100e2654c:     	str	wzr, [x24, #0x40]
100e26550:     	ldr	x8, [x24]
100e26554:     	add	x8, x8, #0x1
100e26558:     	str	x8, [x24]
100e2655c:     	ldr	x8, [x23, #0xd8]
100e26560:     	ldr	x2, [x8, #0x10]
100e26564:     	cbz	x2, 0x100e26614 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x1d0>
100e26568:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e2656c:     	ldr	x1, [x8, #0xde8]
100e26570:     	mov	x0, x22
100e26574:     	mov	x3, x21
100e26578:     	bl	0x10240d5c0 <_BUILTIN_SUPER0>
100e2657c:     	cbz	x0, 0x100e266fc <_impl_backend$services$story_document_route_service$$$function__1___init__+0x2b8>
100e26580:     	mov	x25, x0
100e26584:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e26588:     	add	x27, x27, #0xf78
100e2658c:     	ldr	x2, [x27, #0xd0]
100e26590:     	mov	x0, x22
100e26594:     	mov	x1, x25
100e26598:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2659c:     	mov	x26, x0
100e265a0:     	ldr	x8, [x25]
100e265a4:     	subs	x8, x8, #0x1
100e265a8:     	str	x8, [x25]
100e265ac:     	b.eq	0x100e266e8 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x2a4>
100e265b0:     	cbz	x26, 0x100e266fc <_impl_backend$services$story_document_route_service$$$function__1___init__+0x2b8>
100e265b4:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e265b8:     	ldr	x25, [x25, #0x3a0]
100e265bc:     	cmp	x19, x25
100e265c0:     	b.eq	0x100e26984 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x540>
100e265c4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e265c8:     	ldr	x8, [x8, #0x380]
100e265cc:     	cmp	x19, x8
100e265d0:     	b.eq	0x100e269cc <_impl_backend$services$story_document_route_service$$$function__1___init__+0x588>
100e265d4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e265d8:     	ldr	x8, [x8, #0x388]
100e265dc:     	cmp	x19, x8
100e265e0:     	b.eq	0x100e269cc <_impl_backend$services$story_document_route_service$$$function__1___init__+0x588>
100e265e4:     	ldr	x8, [x19, #0x8]
100e265e8:     	ldr	x9, [x8, #0x60]
100e265ec:     	cbz	x9, 0x100e2698c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x548>
100e265f0:     	ldr	x9, [x9, #0x48]
100e265f4:     	cbz	x9, 0x100e2698c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x548>
100e265f8:     	mov	x0, x19
100e265fc:     	blr	x9
100e26600:     	sxtw	x0, w0
100e26604:     	mov	x8, x19
100e26608:     	cmp	x0, #0x0
100e2660c:     	b.gt	0x100e269d0 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x58c>
100e26610:     	b	0x100e269c8 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x584>
100e26614:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e26618:     	add	x8, x8, #0xf78
100e2661c:     	ldr	x2, [x8, #0x60]
100e26620:     	add	x1, sp, #0x20
100e26624:     	mov	x0, x22
100e26628:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100e2662c:     	ldr	x8, [sp, #0x20]
100e26630:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e26634:     	ldr	x27, [x27, #0x388]
100e26638:     	cmp	x8, x27
100e2663c:     	b.eq	0x100e2665c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x218>
100e26640:     	cbz	x8, 0x100e2665c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x218>
100e26644:     	add	x8, sp, #0x20
100e26648:     	add	x1, sp, #0x20
100e2664c:     	orr	x2, x8, #0x8
100e26650:     	add	x3, x8, #0x10
100e26654:     	mov	x0, x22
100e26658:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e2665c:     	ldr	x25, [sp, #0x28]
100e26660:     	ldr	x26, [x22, #0x140]
100e26664:     	mov	w1, #0x16               ; =22
100e26668:     	cmp	x26, x25
100e2666c:     	b.eq	0x100e26718 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x2d4>
100e26670:     	cbz	x26, 0x100e26718 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x2d4>
100e26674:     	cmp	x26, x27
100e26678:     	b.eq	0x100e26718 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x2d4>
100e2667c:     	mov	x0, x26
100e26680:     	mov	x8, x0
100e26684:     	ldr	x0, [x0, #0x30]
100e26688:     	cbz	x0, 0x100e266b4 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x270>
100e2668c:     	cmp	x0, x25
100e26690:     	b.ne	0x100e26680 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x23c>
100e26694:     	str	xzr, [x8, #0x30]
100e26698:     	ldr	x8, [x0]
100e2669c:     	subs	x8, x8, #0x1
100e266a0:     	str	x8, [x0]
100e266a4:     	b.ne	0x100e266b4 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x270>
100e266a8:     	ldr	x8, [x0, #0x8]
100e266ac:     	ldr	x8, [x8, #0x30]
100e266b0:     	blr	x8
100e266b4:     	ldr	x8, [x26]
100e266b8:     	add	x8, x8, #0x1
100e266bc:     	str	x8, [x26]
100e266c0:     	ldr	x0, [x25, #0x30]
100e266c4:     	str	x26, [x25, #0x30]
100e266c8:     	cbz	x0, 0x100e26714 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x2d0>
100e266cc:     	ldr	x8, [x0]
100e266d0:     	subs	x8, x8, #0x1
100e266d4:     	str	x8, [x0]
100e266d8:     	b.ne	0x100e26714 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x2d0>
100e266dc:     	ldr	x8, [x0, #0x8]
100e266e0:     	ldr	x8, [x8, #0x30]
100e266e4:     	b	0x100e26b1c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x6d8>
100e266e8:     	ldr	x8, [x25, #0x8]
100e266ec:     	ldr	x8, [x8, #0x30]
100e266f0:     	mov	x0, x25
100e266f4:     	blr	x8
100e266f8:     	cbnz	x26, 0x100e265b4 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x170>
100e266fc:     	ldr	q0, [x22, #0x60]
100e26700:     	str	q0, [sp, #0x20]
100e26704:     	ldr	x8, [x22, #0x70]
100e26708:     	str	x8, [sp, #0x30]
100e2670c:     	stp	xzr, xzr, [x22, #0x68]
100e26710:     	str	xzr, [x22, #0x60]
100e26714:     	mov	w1, #0x16               ; =22
100e26718:     	ldr	x25, [sp, #0x30]
100e2671c:     	cbz	x25, 0x100e26750 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x30c>
100e26720:     	ldr	x8, [x25, #0x18]
100e26724:     	cmp	x8, x24
100e26728:     	b.eq	0x100e2678c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x348>
100e2672c:     	mov	x0, x24
100e26730:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e26734:     	str	x25, [x0, #0x10]
100e26738:     	ldr	x8, [x25]
100e2673c:     	add	x8, x8, #0x1
100e26740:     	str	x8, [x25]
100e26744:     	ldr	x8, [sp, #0x30]
100e26748:     	cbnz	x8, 0x100e26760 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x31c>
100e2674c:     	b	0x100e26788 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x344>
100e26750:     	mov	x0, x24
100e26754:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e26758:     	ldr	x8, [sp, #0x30]
100e2675c:     	cbz	x8, 0x100e26788 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x344>
100e26760:     	ldr	x9, [x8]
100e26764:     	subs	x9, x9, #0x1
100e26768:     	str	x9, [x8]
100e2676c:     	b.ne	0x100e26788 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x344>
100e26770:     	ldr	x9, [x8, #0x8]
100e26774:     	ldr	x9, [x9, #0x30]
100e26778:     	mov	x25, x0
100e2677c:     	mov	x0, x8
100e26780:     	blr	x9
100e26784:     	mov	x0, x25
100e26788:     	str	x0, [sp, #0x30]
100e2678c:     	ldr	x8, [x23, #0xd8]
100e26790:     	stp	x19, x8, [sp, #0x10]
100e26794:     	stp	x21, x20, [sp]
100e26798:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e2679c:     	add	x1, x1, #0xd38
100e267a0:     	mov	x0, x24
100e267a4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e267a8:     	ldr	x0, [x28, #0xd90]
100e267ac:     	cmp	x24, x0
100e267b0:     	b.ne	0x100e267d4 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x390>
100e267b4:     	ldr	x8, [x0]
100e267b8:     	subs	x8, x8, #0x1
100e267bc:     	str	x8, [x0]
100e267c0:     	b.ne	0x100e267d0 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x38c>
100e267c4:     	ldr	x8, [x0, #0x8]
100e267c8:     	ldr	x8, [x8, #0x30]
100e267cc:     	blr	x8
100e267d0:     	str	xzr, [x28, #0xd90]
100e267d4:     	ldr	x8, [x22, #0x38]
100e267d8:     	ldr	x9, [x8, #0x8]
100e267dc:     	ldp	x23, x9, [x9, #0x28]
100e267e0:     	str	x9, [x8, #0x8]
100e267e4:     	mov	w8, #-0x1               ; =-1
100e267e8:     	str	w8, [x23, #0x40]
100e267ec:     	ldr	x0, [x23, #0x10]
100e267f0:     	cbz	x0, 0x100e26808 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x3c4>
100e267f4:     	str	xzr, [x23, #0x10]
100e267f8:     	ldr	x8, [x0]
100e267fc:     	subs	x8, x8, #0x1
100e26800:     	str	x8, [x0]
100e26804:     	b.eq	0x100e268f0 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x4ac>
100e26808:     	ldr	x8, [x23]
100e2680c:     	subs	x8, x8, #0x1
100e26810:     	str	x8, [x23]
100e26814:     	b.eq	0x100e2690c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x4c8>
100e26818:     	str	xzr, [x23, #0x88]
100e2681c:     	ldr	x8, [x21]
100e26820:     	subs	x8, x8, #0x1
100e26824:     	str	x8, [x21]
100e26828:     	b.eq	0x100e26930 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x4ec>
100e2682c:     	ldr	x8, [x20]
100e26830:     	subs	x8, x8, #0x1
100e26834:     	str	x8, [x20]
100e26838:     	b.eq	0x100e26950 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x50c>
100e2683c:     	ldr	x8, [x19]
100e26840:     	subs	x8, x8, #0x1
100e26844:     	str	x8, [x19]
100e26848:     	b.eq	0x100e26970 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x52c>
100e2684c:     	ldr	x8, [sp, #0x30]
100e26850:     	ldp	x0, x20, [x22, #0x60]
100e26854:     	ldr	x19, [x22, #0x70]
100e26858:     	ldr	q0, [sp, #0x20]
100e2685c:     	str	q0, [x22, #0x60]
100e26860:     	str	x8, [x22, #0x70]
100e26864:     	cbz	x0, 0x100e26884 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x440>
100e26868:     	ldr	x8, [x0]
100e2686c:     	subs	x8, x8, #0x1
100e26870:     	str	x8, [x0]
100e26874:     	b.ne	0x100e26884 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x440>
100e26878:     	ldr	x8, [x0, #0x8]
100e2687c:     	ldr	x8, [x8, #0x30]
100e26880:     	blr	x8
100e26884:     	cbz	x20, 0x100e268a8 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x464>
100e26888:     	ldr	x8, [x20]
100e2688c:     	subs	x8, x8, #0x1
100e26890:     	str	x8, [x20]
100e26894:     	b.ne	0x100e268a8 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x464>
100e26898:     	ldr	x8, [x20, #0x8]
100e2689c:     	ldr	x8, [x8, #0x30]
100e268a0:     	mov	x0, x20
100e268a4:     	blr	x8
100e268a8:     	cbz	x19, 0x100e268cc <_impl_backend$services$story_document_route_service$$$function__1___init__+0x488>
100e268ac:     	ldr	x8, [x19]
100e268b0:     	subs	x8, x8, #0x1
100e268b4:     	str	x8, [x19]
100e268b8:     	b.ne	0x100e268cc <_impl_backend$services$story_document_route_service$$$function__1___init__+0x488>
100e268bc:     	ldr	x8, [x19, #0x8]
100e268c0:     	ldr	x8, [x8, #0x30]
100e268c4:     	mov	x0, x19
100e268c8:     	blr	x8
100e268cc:     	mov	x0, #0x0                ; =0
100e268d0:     	ldp	x29, x30, [sp, #0x90]
100e268d4:     	ldp	x20, x19, [sp, #0x80]
100e268d8:     	ldp	x22, x21, [sp, #0x70]
100e268dc:     	ldp	x24, x23, [sp, #0x60]
100e268e0:     	ldp	x26, x25, [sp, #0x50]
100e268e4:     	ldp	x28, x27, [sp, #0x40]
100e268e8:     	add	sp, sp, #0xa0
100e268ec:     	ret
100e268f0:     	ldr	x8, [x0, #0x8]
100e268f4:     	ldr	x8, [x8, #0x30]
100e268f8:     	blr	x8
100e268fc:     	ldr	x8, [x23]
100e26900:     	subs	x8, x8, #0x1
100e26904:     	str	x8, [x23]
100e26908:     	b.ne	0x100e26818 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x3d4>
100e2690c:     	ldr	x8, [x23, #0x8]
100e26910:     	ldr	x8, [x8, #0x30]
100e26914:     	mov	x0, x23
100e26918:     	blr	x8
100e2691c:     	str	xzr, [x23, #0x88]
100e26920:     	ldr	x8, [x21]
100e26924:     	subs	x8, x8, #0x1
100e26928:     	str	x8, [x21]
100e2692c:     	b.ne	0x100e2682c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x3e8>
100e26930:     	ldr	x8, [x21, #0x8]
100e26934:     	ldr	x8, [x8, #0x30]
100e26938:     	mov	x0, x21
100e2693c:     	blr	x8
100e26940:     	ldr	x8, [x20]
100e26944:     	subs	x8, x8, #0x1
100e26948:     	str	x8, [x20]
100e2694c:     	b.ne	0x100e2683c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x3f8>
100e26950:     	ldr	x8, [x20, #0x8]
100e26954:     	ldr	x8, [x8, #0x30]
100e26958:     	mov	x0, x20
100e2695c:     	blr	x8
100e26960:     	ldr	x8, [x19]
100e26964:     	subs	x8, x8, #0x1
100e26968:     	str	x8, [x19]
100e2696c:     	b.ne	0x100e2684c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x408>
100e26970:     	ldr	x8, [x19, #0x8]
100e26974:     	ldr	x8, [x8, #0x30]
100e26978:     	mov	x0, x19
100e2697c:     	blr	x8
100e26980:     	b	0x100e2684c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x408>
100e26984:     	mov	x8, x25
100e26988:     	b	0x100e269d0 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x58c>
100e2698c:     	ldr	x9, [x8, #0x70]
100e26990:     	cbz	x9, 0x100e2699c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x558>
100e26994:     	ldr	x9, [x9]
100e26998:     	cbnz	x9, 0x100e269b4 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x570>
100e2699c:     	ldr	x9, [x8, #0x68]
100e269a0:     	mov	x8, x19
100e269a4:     	cbz	x9, 0x100e269d0 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x58c>
100e269a8:     	ldr	x9, [x9]
100e269ac:     	mov	x8, x19
100e269b0:     	cbz	x9, 0x100e269d0 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x58c>
100e269b4:     	mov	x0, x19
100e269b8:     	blr	x9
100e269bc:     	mov	x8, x19
100e269c0:     	cmp	x0, #0x0
100e269c4:     	b.gt	0x100e269d0 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x58c>
100e269c8:     	cbnz	x0, 0x100e26ae8 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x6a4>
100e269cc:     	ldr	x8, [x27, #0x48]
100e269d0:     	mov	x0, x8
100e269d4:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e269d8:     	cbz	x0, 0x100e26ae8 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x6a4>
100e269dc:     	mov	x28, x0
100e269e0:     	mov	w8, #0x16               ; =22
100e269e4:     	str	w8, [x24, #0x28]
100e269e8:     	mov	x0, x22
100e269ec:     	mov	x1, x26
100e269f0:     	mov	x2, x28
100e269f4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e269f8:     	mov	x27, x0
100e269fc:     	ldr	x8, [x26]
100e26a00:     	subs	x8, x8, #0x1
100e26a04:     	str	x8, [x26]
100e26a08:     	b.eq	0x100e26b44 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x700>
100e26a0c:     	ldr	x8, [x28]
100e26a10:     	subs	x8, x8, #0x1
100e26a14:     	str	x8, [x28]
100e26a18:     	b.eq	0x100e26b64 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x720>
100e26a1c:     	cbz	x27, 0x100e26b78 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x734>
100e26a20:     	ldr	x8, [x27]
100e26a24:     	subs	x8, x8, #0x1
100e26a28:     	str	x8, [x27]
100e26a2c:     	adrp	x28, 0x102622000 <__MergedGlobals.111+0x168>
100e26a30:     	b.ne	0x100e26a44 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x600>
100e26a34:     	ldr	x8, [x27, #0x8]
100e26a38:     	ldr	x8, [x8, #0x30]
100e26a3c:     	mov	x0, x27
100e26a40:     	blr	x8
100e26a44:     	mov	x0, x20
100e26a48:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100e26a4c:     	cbz	x0, 0x100e26b24 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x6e0>
100e26a50:     	mov	x26, x0
100e26a54:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e26a58:     	ldr	x2, [x8, #0xe90]
100e26a5c:     	mov	x0, x22
100e26a60:     	mov	x1, x21
100e26a64:     	mov	x3, x26
100e26a68:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e26a6c:     	mov	x27, x0
100e26a70:     	ldr	x8, [x26]
100e26a74:     	subs	x8, x8, #0x1
100e26a78:     	str	x8, [x26]
100e26a7c:     	b.ne	0x100e26a90 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x64c>
100e26a80:     	ldr	x8, [x26, #0x8]
100e26a84:     	ldr	x8, [x8, #0x30]
100e26a88:     	mov	x0, x26
100e26a8c:     	blr	x8
100e26a90:     	tbz	w27, #0x0, 0x100e26b24 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x6e0>
100e26a94:     	cmp	x19, x25
100e26a98:     	b.eq	0x100e26bec <_impl_backend$services$story_document_route_service$$$function__1___init__+0x7a8>
100e26a9c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e26aa0:     	ldr	x8, [x8, #0x380]
100e26aa4:     	cmp	x19, x8
100e26aa8:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e26aac:     	add	x26, x26, #0xf78
100e26ab0:     	b.eq	0x100e26be8 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x7a4>
100e26ab4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e26ab8:     	ldr	x8, [x8, #0x388]
100e26abc:     	cmp	x19, x8
100e26ac0:     	b.eq	0x100e26be8 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x7a4>
100e26ac4:     	ldr	x8, [x19, #0x8]
100e26ac8:     	ldr	x9, [x8, #0x60]
100e26acc:     	cbz	x9, 0x100e26b9c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x758>
100e26ad0:     	ldr	x9, [x9, #0x48]
100e26ad4:     	cbz	x9, 0x100e26b9c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x758>
100e26ad8:     	mov	x0, x19
100e26adc:     	blr	x9
100e26ae0:     	sxtw	x0, w0
100e26ae4:     	b	0x100e26bd8 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x794>
100e26ae8:     	ldr	q0, [x22, #0x60]
100e26aec:     	str	q0, [sp, #0x20]
100e26af0:     	ldr	x8, [x22, #0x70]
100e26af4:     	str	x8, [sp, #0x30]
100e26af8:     	stp	xzr, xzr, [x22, #0x68]
100e26afc:     	str	xzr, [x22, #0x60]
100e26b00:     	ldr	x8, [x26]
100e26b04:     	subs	x8, x8, #0x1
100e26b08:     	str	x8, [x26]
100e26b0c:     	b.ne	0x100e26714 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x2d0>
100e26b10:     	ldr	x8, [x26, #0x8]
100e26b14:     	ldr	x8, [x8, #0x30]
100e26b18:     	mov	x0, x26
100e26b1c:     	blr	x8
100e26b20:     	b	0x100e26714 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x2d0>
100e26b24:     	ldr	q0, [x22, #0x60]
100e26b28:     	str	q0, [sp, #0x20]
100e26b2c:     	ldr	x8, [x22, #0x70]
100e26b30:     	str	x8, [sp, #0x30]
100e26b34:     	stp	xzr, xzr, [x22, #0x68]
100e26b38:     	str	xzr, [x22, #0x60]
100e26b3c:     	mov	w1, #0x17               ; =23
100e26b40:     	b	0x100e26718 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x2d4>
100e26b44:     	ldr	x8, [x26, #0x8]
100e26b48:     	ldr	x8, [x8, #0x30]
100e26b4c:     	mov	x0, x26
100e26b50:     	blr	x8
100e26b54:     	ldr	x8, [x28]
100e26b58:     	subs	x8, x8, #0x1
100e26b5c:     	str	x8, [x28]
100e26b60:     	b.ne	0x100e26a1c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x5d8>
100e26b64:     	ldr	x8, [x28, #0x8]
100e26b68:     	ldr	x8, [x8, #0x30]
100e26b6c:     	mov	x0, x28
100e26b70:     	blr	x8
100e26b74:     	cbnz	x27, 0x100e26a20 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x5dc>
100e26b78:     	ldr	q0, [x22, #0x60]
100e26b7c:     	str	q0, [sp, #0x20]
100e26b80:     	ldr	x8, [x22, #0x70]
100e26b84:     	str	x8, [sp, #0x30]
100e26b88:     	stp	xzr, xzr, [x22, #0x68]
100e26b8c:     	str	xzr, [x22, #0x60]
100e26b90:     	mov	w1, #0x16               ; =22
100e26b94:     	adrp	x28, 0x102622000 <__MergedGlobals.111+0x168>
100e26b98:     	b	0x100e26718 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x2d4>
100e26b9c:     	ldr	x9, [x8, #0x70]
100e26ba0:     	cbz	x9, 0x100e26bb8 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x774>
100e26ba4:     	ldr	x9, [x9]
100e26ba8:     	cbz	x9, 0x100e26bb8 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x774>
100e26bac:     	mov	x0, x19
100e26bb0:     	blr	x9
100e26bb4:     	b	0x100e26bd8 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x794>
100e26bb8:     	ldr	x8, [x8, #0x68]
100e26bbc:     	mov	x25, x19
100e26bc0:     	cbz	x8, 0x100e26bec <_impl_backend$services$story_document_route_service$$$function__1___init__+0x7a8>
100e26bc4:     	ldr	x8, [x8]
100e26bc8:     	mov	x25, x19
100e26bcc:     	cbz	x8, 0x100e26bec <_impl_backend$services$story_document_route_service$$$function__1___init__+0x7a8>
100e26bd0:     	mov	x0, x19
100e26bd4:     	blr	x8
100e26bd8:     	mov	x25, x19
100e26bdc:     	cmp	x0, #0x0
100e26be0:     	b.gt	0x100e26bec <_impl_backend$services$story_document_route_service$$$function__1___init__+0x7a8>
100e26be4:     	cbnz	x0, 0x100e26cf0 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x8ac>
100e26be8:     	ldr	x25, [x26, #0x48]
100e26bec:     	mov	x0, x25
100e26bf0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e26bf4:     	cbz	x0, 0x100e26cf0 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x8ac>
100e26bf8:     	mov	x25, x0
100e26bfc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e26c00:     	ldr	x2, [x8, #0xe98]
100e26c04:     	mov	x0, x22
100e26c08:     	mov	x1, x21
100e26c0c:     	mov	x3, x25
100e26c10:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e26c14:     	mov	x26, x0
100e26c18:     	ldr	x8, [x25]
100e26c1c:     	subs	x8, x8, #0x1
100e26c20:     	str	x8, [x25]
100e26c24:     	b.ne	0x100e26c38 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x7f4>
100e26c28:     	ldr	x8, [x25, #0x8]
100e26c2c:     	ldr	x8, [x8, #0x30]
100e26c30:     	mov	x0, x25
100e26c34:     	blr	x8
100e26c38:     	tbz	w26, #0x0, 0x100e26cf0 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x8ac>
100e26c3c:     	ldr	x8, [x22, #0x38]
100e26c40:     	ldr	x9, [x8, #0x8]
100e26c44:     	ldp	x22, x9, [x9, #0x28]
100e26c48:     	str	x9, [x8, #0x8]
100e26c4c:     	mov	w8, #-0x1               ; =-1
100e26c50:     	str	w8, [x22, #0x40]
100e26c54:     	ldr	x0, [x22, #0x10]
100e26c58:     	cbz	x0, 0x100e26c7c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x838>
100e26c5c:     	str	xzr, [x22, #0x10]
100e26c60:     	ldr	x8, [x0]
100e26c64:     	subs	x8, x8, #0x1
100e26c68:     	str	x8, [x0]
100e26c6c:     	b.ne	0x100e26c7c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x838>
100e26c70:     	ldr	x8, [x0, #0x8]
100e26c74:     	ldr	x8, [x8, #0x30]
100e26c78:     	blr	x8
100e26c7c:     	ldr	x8, [x22]
100e26c80:     	subs	x8, x8, #0x1
100e26c84:     	str	x8, [x22]
100e26c88:     	b.ne	0x100e26c9c <_impl_backend$services$story_document_route_service$$$function__1___init__+0x858>
100e26c8c:     	ldr	x8, [x22, #0x8]
100e26c90:     	ldr	x8, [x8, #0x30]
100e26c94:     	mov	x0, x22
100e26c98:     	blr	x8
100e26c9c:     	str	xzr, [x22, #0x88]
100e26ca0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e26ca4:     	ldr	x8, [x8, #0x388]
100e26ca8:     	ldr	x9, [x8]
100e26cac:     	add	x9, x9, #0x1
100e26cb0:     	str	x9, [x8]
100e26cb4:     	ldr	x8, [x21]
100e26cb8:     	subs	x8, x8, #0x1
100e26cbc:     	str	x8, [x21]
100e26cc0:     	b.eq	0x100e26d10 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x8cc>
100e26cc4:     	ldr	x8, [x20]
100e26cc8:     	subs	x8, x8, #0x1
100e26ccc:     	str	x8, [x20]
100e26cd0:     	b.eq	0x100e26d30 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x8ec>
100e26cd4:     	ldr	x8, [x19]
100e26cd8:     	subs	x8, x8, #0x1
100e26cdc:     	str	x8, [x19]
100e26ce0:     	b.eq	0x100e26d50 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x90c>
100e26ce4:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e26ce8:     	ldr	x0, [x0, #0x388]
100e26cec:     	b	0x100e268d0 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x48c>
100e26cf0:     	ldr	q0, [x22, #0x60]
100e26cf4:     	str	q0, [sp, #0x20]
100e26cf8:     	ldr	x8, [x22, #0x70]
100e26cfc:     	str	x8, [sp, #0x30]
100e26d00:     	stp	xzr, xzr, [x22, #0x68]
100e26d04:     	str	xzr, [x22, #0x60]
100e26d08:     	mov	w1, #0x18               ; =24
100e26d0c:     	b	0x100e26718 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x2d4>
100e26d10:     	ldr	x8, [x21, #0x8]
100e26d14:     	ldr	x8, [x8, #0x30]
100e26d18:     	mov	x0, x21
100e26d1c:     	blr	x8
100e26d20:     	ldr	x8, [x20]
100e26d24:     	subs	x8, x8, #0x1
100e26d28:     	str	x8, [x20]
100e26d2c:     	b.ne	0x100e26cd4 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x890>
100e26d30:     	ldr	x8, [x20, #0x8]
100e26d34:     	ldr	x8, [x8, #0x30]
100e26d38:     	mov	x0, x20
100e26d3c:     	blr	x8
100e26d40:     	ldr	x8, [x19]
100e26d44:     	subs	x8, x8, #0x1
100e26d48:     	str	x8, [x19]
100e26d4c:     	b.ne	0x100e26ce4 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x8a0>
100e26d50:     	ldr	x8, [x19, #0x8]
100e26d54:     	ldr	x8, [x8, #0x30]
100e26d58:     	mov	x0, x19
100e26d5c:     	blr	x8
100e26d60:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e26d64:     	ldr	x0, [x0, #0x388]
100e26d68:     	b	0x100e268d0 <_impl_backend$services$story_document_route_service$$$function__1___init__+0x48c>

0000000100e26e3c <_impl_backend$services$story_document_route_service$$$function__2___init__>:
100e26e3c:     	sub	sp, sp, #0xe0
100e26e40:     	stp	x28, x27, [sp, #0x80]
100e26e44:     	stp	x26, x25, [sp, #0x90]
100e26e48:     	stp	x24, x23, [sp, #0xa0]
100e26e4c:     	stp	x22, x21, [sp, #0xb0]
100e26e50:     	stp	x20, x19, [sp, #0xc0]
100e26e54:     	stp	x29, x30, [sp, #0xd0]
100e26e58:     	add	x29, sp, #0xd0
100e26e5c:     	mov	x24, x0
100e26e60:     	ldp	x28, x27, [x2]
100e26e64:     	ldp	x26, x25, [x2, #0x10]
100e26e68:     	ldp	x23, x9, [x2, #0x20]
100e26e6c:     	ldp	x8, x21, [x2, #0x30]
100e26e70:     	stp	x8, x9, [x29, #-0x60]
100e26e74:     	ldr	x19, [x2, #0x40]
100e26e78:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e26e7c:     	ldr	x20, [x8, #0xdc8]
100e26e80:     	str	x21, [sp, #0x68]
100e26e84:     	cbz	x20, 0x100e26ec4 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x88>
100e26e88:     	ldr	x8, [x20]
100e26e8c:     	cmp	x8, #0x2
100e26e90:     	b.lt	0x100e26ea0 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x64>
100e26e94:     	sub	x8, x8, #0x1
100e26e98:     	str	x8, [x20]
100e26e9c:     	b	0x100e26ec4 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x88>
100e26ea0:     	ldr	x9, [x20, #0x10]
100e26ea4:     	cbz	x9, 0x100e26eec <_impl_backend$services$story_document_route_service$$$function__2___init__+0xb0>
100e26ea8:     	subs	x8, x8, #0x1
100e26eac:     	str	x8, [x20]
100e26eb0:     	b.ne	0x100e26ec4 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x88>
100e26eb4:     	ldr	x8, [x20, #0x8]
100e26eb8:     	ldr	x8, [x8, #0x30]
100e26ebc:     	mov	x0, x20
100e26ec0:     	blr	x8
100e26ec4:     	adrp	x21, 0x102622000 <__MergedGlobals.111+0x168>
100e26ec8:     	add	x21, x21, #0xd10
100e26ecc:     	ldr	x1, [x21]
100e26ed0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e26ed4:     	ldr	x2, [x8, #0xde0]
100e26ed8:     	mov	x0, x24
100e26edc:     	mov	w3, #0x48               ; =72
100e26ee0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e26ee4:     	mov	x20, x0
100e26ee8:     	str	x0, [x21, #0xb8]
100e26eec:     	ldr	x9, [x24, #0x38]
100e26ef0:     	add	x10, x20, #0x58
100e26ef4:     	ldr	x8, [x9, #0x8]
100e26ef8:     	str	x8, [x20, #0x88]
100e26efc:     	str	x10, [x9, #0x8]
100e26f00:     	cbz	x8, 0x100e26f4c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x110>
100e26f04:     	ldrb	w9, [x8, #0x45]
100e26f08:     	cmp	w9, #0x1
100e26f0c:     	b.eq	0x100e26f2c <_impl_backend$services$story_document_route_service$$$function__2___init__+0xf0>
100e26f10:     	ldr	x9, [x8, #0x38]
100e26f14:     	ldr	x10, [x8, #0x20]
100e26f18:     	ldrsw	x11, [x10, #0xa8]
100e26f1c:     	add	x10, x10, x11, lsl #1
100e26f20:     	add	x10, x10, #0xb8
100e26f24:     	cmp	x9, x10
100e26f28:     	b.lo	0x100e26f4c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x110>
100e26f2c:     	ldr	x9, [x20, #0x80]
100e26f30:     	cbz	x9, 0x100e26f4c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x110>
100e26f34:     	ldr	x8, [x8, #0x28]
100e26f38:     	str	x8, [x9, #0x10]
100e26f3c:     	cbz	x8, 0x100e26f4c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x110>
100e26f40:     	ldr	x9, [x8]
100e26f44:     	add	x9, x9, #0x1
100e26f48:     	str	x9, [x8]
100e26f4c:     	str	wzr, [x20, #0x40]
100e26f50:     	ldr	x8, [x20]
100e26f54:     	add	x8, x8, #0x1
100e26f58:     	str	x8, [x20]
100e26f5c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e26f60:     	ldr	x2, [x8, #0xea0]
100e26f64:     	mov	x0, x24
100e26f68:     	mov	x1, x28
100e26f6c:     	mov	x3, x27
100e26f70:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e26f74:     	cbz	w0, 0x100e2720c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x3d0>
100e26f78:     	mov	x0, x26
100e26f7c:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100e26f80:     	cbz	x0, 0x100e27240 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x404>
100e26f84:     	mov	x21, x0
100e26f88:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e26f8c:     	ldr	x2, [x8, #0xea8]
100e26f90:     	mov	x0, x24
100e26f94:     	mov	x1, x28
100e26f98:     	mov	x3, x21
100e26f9c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e26fa0:     	mov	x22, x0
100e26fa4:     	ldr	x8, [x21]
100e26fa8:     	subs	x8, x8, #0x1
100e26fac:     	str	x8, [x21]
100e26fb0:     	b.eq	0x100e2722c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x3f0>
100e26fb4:     	cbz	w22, 0x100e27240 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x404>
100e26fb8:     	mov	x0, x25
100e26fbc:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100e26fc0:     	cbz	x0, 0x100e27274 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x438>
100e26fc4:     	mov	x21, x0
100e26fc8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e26fcc:     	ldr	x2, [x8, #0xeb0]
100e26fd0:     	mov	x0, x24
100e26fd4:     	mov	x1, x28
100e26fd8:     	mov	x3, x21
100e26fdc:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e26fe0:     	mov	x22, x0
100e26fe4:     	ldr	x8, [x21]
100e26fe8:     	subs	x8, x8, #0x1
100e26fec:     	str	x8, [x21]
100e26ff0:     	b.eq	0x100e27260 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x424>
100e26ff4:     	cbz	w22, 0x100e27274 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x438>
100e26ff8:     	mov	x0, x23
100e26ffc:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100e27000:     	cbz	x0, 0x100e27294 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x458>
100e27004:     	mov	x21, x0
100e27008:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2700c:     	ldr	x2, [x8, #0xeb8]
100e27010:     	mov	x0, x24
100e27014:     	mov	x1, x28
100e27018:     	mov	x3, x21
100e2701c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e27020:     	mov	x22, x0
100e27024:     	ldr	x8, [x21]
100e27028:     	subs	x8, x8, #0x1
100e2702c:     	str	x8, [x21]
100e27030:     	b.ne	0x100e27044 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x208>
100e27034:     	ldr	x8, [x21, #0x8]
100e27038:     	ldr	x8, [x8, #0x30]
100e2703c:     	mov	x0, x21
100e27040:     	blr	x8
100e27044:     	cbz	w22, 0x100e27294 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x458>
100e27048:     	ldur	x0, [x29, #-0x58]
100e2704c:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100e27050:     	cbz	x0, 0x100e272b4 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x478>
100e27054:     	mov	x21, x0
100e27058:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2705c:     	ldr	x2, [x8, #0xec0]
100e27060:     	mov	x0, x24
100e27064:     	mov	x1, x28
100e27068:     	mov	x3, x21
100e2706c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e27070:     	mov	x22, x0
100e27074:     	ldr	x8, [x21]
100e27078:     	subs	x8, x8, #0x1
100e2707c:     	str	x8, [x21]
100e27080:     	b.ne	0x100e27094 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x258>
100e27084:     	ldr	x8, [x21, #0x8]
100e27088:     	ldr	x8, [x8, #0x30]
100e2708c:     	mov	x0, x21
100e27090:     	blr	x8
100e27094:     	cbz	w22, 0x100e272b4 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x478>
100e27098:     	ldur	x0, [x29, #-0x60]
100e2709c:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100e270a0:     	cbz	x0, 0x100e272d4 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x498>
100e270a4:     	mov	x21, x0
100e270a8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e270ac:     	ldr	x2, [x8, #0xec8]
100e270b0:     	mov	x0, x24
100e270b4:     	mov	x1, x28
100e270b8:     	mov	x3, x21
100e270bc:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e270c0:     	mov	x22, x0
100e270c4:     	ldr	x8, [x21]
100e270c8:     	subs	x8, x8, #0x1
100e270cc:     	str	x8, [x21]
100e270d0:     	b.ne	0x100e270e4 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x2a8>
100e270d4:     	ldr	x8, [x21, #0x8]
100e270d8:     	ldr	x8, [x8, #0x30]
100e270dc:     	mov	x0, x21
100e270e0:     	blr	x8
100e270e4:     	cbz	w22, 0x100e272d4 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x498>
100e270e8:     	ldr	x0, [sp, #0x68]
100e270ec:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100e270f0:     	cbz	x0, 0x100e272f4 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x4b8>
100e270f4:     	mov	x21, x0
100e270f8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e270fc:     	ldr	x2, [x8, #0xed0]
100e27100:     	mov	x0, x24
100e27104:     	mov	x1, x28
100e27108:     	mov	x3, x21
100e2710c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e27110:     	mov	x22, x0
100e27114:     	ldr	x8, [x21]
100e27118:     	subs	x8, x8, #0x1
100e2711c:     	str	x8, [x21]
100e27120:     	b.ne	0x100e27134 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x2f8>
100e27124:     	ldr	x8, [x21, #0x8]
100e27128:     	ldr	x8, [x8, #0x30]
100e2712c:     	mov	x0, x21
100e27130:     	blr	x8
100e27134:     	cbz	w22, 0x100e272f4 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x4b8>
100e27138:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2713c:     	ldr	x2, [x8, #0xed8]
100e27140:     	mov	x0, x24
100e27144:     	mov	x1, x28
100e27148:     	mov	x3, x19
100e2714c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e27150:     	cbz	w0, 0x100e27350 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x514>
100e27154:     	ldr	x0, [x24, #0x38]
100e27158:     	bl	0x100e25660 <_popFrameStack>
100e2715c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e27160:     	ldr	x8, [x8, #0x388]
100e27164:     	ldr	x9, [x8]
100e27168:     	add	x9, x9, #0x1
100e2716c:     	str	x9, [x8]
100e27170:     	ldr	x8, [x28]
100e27174:     	subs	x8, x8, #0x1
100e27178:     	str	x8, [x28]
100e2717c:     	b.eq	0x100e276d0 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x894>
100e27180:     	ldr	x8, [x27]
100e27184:     	subs	x8, x8, #0x1
100e27188:     	str	x8, [x27]
100e2718c:     	b.eq	0x100e276f0 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x8b4>
100e27190:     	ldr	x8, [x26]
100e27194:     	subs	x8, x8, #0x1
100e27198:     	str	x8, [x26]
100e2719c:     	ldr	x20, [sp, #0x68]
100e271a0:     	b.eq	0x100e27714 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x8d8>
100e271a4:     	ldr	x8, [x25]
100e271a8:     	subs	x8, x8, #0x1
100e271ac:     	str	x8, [x25]
100e271b0:     	b.eq	0x100e27734 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x8f8>
100e271b4:     	ldr	x8, [x23]
100e271b8:     	subs	x8, x8, #0x1
100e271bc:     	str	x8, [x23]
100e271c0:     	b.eq	0x100e27754 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x918>
100e271c4:     	ldur	x0, [x29, #-0x58]
100e271c8:     	ldr	x8, [x0]
100e271cc:     	subs	x8, x8, #0x1
100e271d0:     	str	x8, [x0]
100e271d4:     	b.eq	0x100e27778 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x93c>
100e271d8:     	ldur	x0, [x29, #-0x60]
100e271dc:     	ldr	x8, [x0]
100e271e0:     	subs	x8, x8, #0x1
100e271e4:     	str	x8, [x0]
100e271e8:     	b.eq	0x100e27798 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x95c>
100e271ec:     	ldr	x8, [x20]
100e271f0:     	subs	x8, x8, #0x1
100e271f4:     	str	x8, [x20]
100e271f8:     	b.eq	0x100e277b4 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x978>
100e271fc:     	ldr	x8, [x19]
100e27200:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e27204:     	ldr	x0, [x0, #0x388]
100e27208:     	b	0x100e2768c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x850>
100e2720c:     	mov	w1, #0x2b               ; =43
100e27210:     	ldr	q0, [x24, #0x60]
100e27214:     	str	q0, [sp, #0x50]
100e27218:     	ldr	x21, [x24, #0x70]
100e2721c:     	stp	xzr, xzr, [x24, #0x68]
100e27220:     	str	xzr, [x24, #0x60]
100e27224:     	cbnz	x21, 0x100e27310 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x4d4>
100e27228:     	b	0x100e2736c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x530>
100e2722c:     	ldr	x8, [x21, #0x8]
100e27230:     	ldr	x8, [x8, #0x30]
100e27234:     	mov	x0, x21
100e27238:     	blr	x8
100e2723c:     	cbnz	w22, 0x100e26fb8 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x17c>
100e27240:     	mov	w1, #0x2c               ; =44
100e27244:     	ldr	q0, [x24, #0x60]
100e27248:     	str	q0, [sp, #0x50]
100e2724c:     	ldr	x21, [x24, #0x70]
100e27250:     	stp	xzr, xzr, [x24, #0x68]
100e27254:     	str	xzr, [x24, #0x60]
100e27258:     	cbnz	x21, 0x100e27310 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x4d4>
100e2725c:     	b	0x100e2736c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x530>
100e27260:     	ldr	x8, [x21, #0x8]
100e27264:     	ldr	x8, [x8, #0x30]
100e27268:     	mov	x0, x21
100e2726c:     	blr	x8
100e27270:     	cbnz	w22, 0x100e26ff8 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x1bc>
100e27274:     	mov	w1, #0x2d               ; =45
100e27278:     	ldr	q0, [x24, #0x60]
100e2727c:     	str	q0, [sp, #0x50]
100e27280:     	ldr	x21, [x24, #0x70]
100e27284:     	stp	xzr, xzr, [x24, #0x68]
100e27288:     	str	xzr, [x24, #0x60]
100e2728c:     	cbnz	x21, 0x100e27310 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x4d4>
100e27290:     	b	0x100e2736c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x530>
100e27294:     	mov	w1, #0x2e               ; =46
100e27298:     	ldr	q0, [x24, #0x60]
100e2729c:     	str	q0, [sp, #0x50]
100e272a0:     	ldr	x21, [x24, #0x70]
100e272a4:     	stp	xzr, xzr, [x24, #0x68]
100e272a8:     	str	xzr, [x24, #0x60]
100e272ac:     	cbnz	x21, 0x100e27310 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x4d4>
100e272b0:     	b	0x100e2736c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x530>
100e272b4:     	mov	w1, #0x2f               ; =47
100e272b8:     	ldr	q0, [x24, #0x60]
100e272bc:     	str	q0, [sp, #0x50]
100e272c0:     	ldr	x21, [x24, #0x70]
100e272c4:     	stp	xzr, xzr, [x24, #0x68]
100e272c8:     	str	xzr, [x24, #0x60]
100e272cc:     	cbnz	x21, 0x100e27310 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x4d4>
100e272d0:     	b	0x100e2736c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x530>
100e272d4:     	mov	w1, #0x30               ; =48
100e272d8:     	ldr	q0, [x24, #0x60]
100e272dc:     	str	q0, [sp, #0x50]
100e272e0:     	ldr	x21, [x24, #0x70]
100e272e4:     	stp	xzr, xzr, [x24, #0x68]
100e272e8:     	str	xzr, [x24, #0x60]
100e272ec:     	cbnz	x21, 0x100e27310 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x4d4>
100e272f0:     	b	0x100e2736c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x530>
100e272f4:     	mov	w1, #0x31               ; =49
100e272f8:     	ldr	q0, [x24, #0x60]
100e272fc:     	str	q0, [sp, #0x50]
100e27300:     	ldr	x21, [x24, #0x70]
100e27304:     	stp	xzr, xzr, [x24, #0x68]
100e27308:     	str	xzr, [x24, #0x60]
100e2730c:     	cbz	x21, 0x100e2736c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x530>
100e27310:     	ldr	x8, [x21, #0x18]
100e27314:     	cmp	x8, x20
100e27318:     	b.eq	0x100e27348 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x50c>
100e2731c:     	mov	x0, x20
100e27320:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e27324:     	mov	x22, x0
100e27328:     	str	x21, [x0, #0x10]
100e2732c:     	ldr	x8, [x21]
100e27330:     	cbnz	x8, 0x100e27378 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x53c>
100e27334:     	ldr	x8, [x21, #0x8]
100e27338:     	ldr	x8, [x8, #0x30]
100e2733c:     	mov	x0, x21
100e27340:     	blr	x8
100e27344:     	b	0x100e27378 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x53c>
100e27348:     	mov	x22, x21
100e2734c:     	b	0x100e27378 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x53c>
100e27350:     	mov	w1, #0x32               ; =50
100e27354:     	ldr	q0, [x24, #0x60]
100e27358:     	str	q0, [sp, #0x50]
100e2735c:     	ldr	x21, [x24, #0x70]
100e27360:     	stp	xzr, xzr, [x24, #0x68]
100e27364:     	str	xzr, [x24, #0x60]
100e27368:     	cbnz	x21, 0x100e27310 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x4d4>
100e2736c:     	mov	x0, x20
100e27370:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e27374:     	mov	x22, x0
100e27378:     	ldr	x21, [sp, #0x68]
100e2737c:     	stp	x21, x19, [sp, #0x38]
100e27380:     	ldur	x8, [x29, #-0x60]
100e27384:     	str	x8, [sp, #0x30]
100e27388:     	ldur	x8, [x29, #-0x58]
100e2738c:     	stp	x23, x8, [sp, #0x20]
100e27390:     	stp	x26, x25, [sp, #0x10]
100e27394:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e27398:     	add	x1, x1, #0xba9
100e2739c:     	stp	x28, x27, [sp]
100e273a0:     	mov	x0, x20
100e273a4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e273a8:     	adrp	x9, 0x102622000 <__MergedGlobals.111+0x168>
100e273ac:     	ldr	x0, [x9, #0xdc8]
100e273b0:     	cmp	x20, x0
100e273b4:     	b.ne	0x100e273dc <_impl_backend$services$story_document_route_service$$$function__2___init__+0x5a0>
100e273b8:     	ldr	x8, [x0]
100e273bc:     	subs	x8, x8, #0x1
100e273c0:     	str	x8, [x0]
100e273c4:     	b.ne	0x100e273d8 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x59c>
100e273c8:     	ldr	x8, [x0, #0x8]
100e273cc:     	ldr	x8, [x8, #0x30]
100e273d0:     	blr	x8
100e273d4:     	adrp	x9, 0x102622000 <__MergedGlobals.111+0x168>
100e273d8:     	str	xzr, [x9, #0xdc8]
100e273dc:     	ldr	x8, [x24, #0x38]
100e273e0:     	ldr	x9, [x8, #0x8]
100e273e4:     	ldp	x20, x9, [x9, #0x28]
100e273e8:     	str	x9, [x8, #0x8]
100e273ec:     	mov	w8, #-0x1               ; =-1
100e273f0:     	str	w8, [x20, #0x40]
100e273f4:     	ldr	x0, [x20, #0x10]
100e273f8:     	cbz	x0, 0x100e27410 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x5d4>
100e273fc:     	str	xzr, [x20, #0x10]
100e27400:     	ldr	x8, [x0]
100e27404:     	subs	x8, x8, #0x1
100e27408:     	str	x8, [x0]
100e2740c:     	b.eq	0x100e274d8 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x69c>
100e27410:     	ldr	x8, [x20]
100e27414:     	subs	x8, x8, #0x1
100e27418:     	str	x8, [x20]
100e2741c:     	b.eq	0x100e274f4 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x6b8>
100e27420:     	str	xzr, [x20, #0x88]
100e27424:     	ldr	x8, [x28]
100e27428:     	subs	x8, x8, #0x1
100e2742c:     	str	x8, [x28]
100e27430:     	b.eq	0x100e27518 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x6dc>
100e27434:     	ldr	x8, [x27]
100e27438:     	subs	x8, x8, #0x1
100e2743c:     	str	x8, [x27]
100e27440:     	b.eq	0x100e27538 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x6fc>
100e27444:     	ldr	x8, [x26]
100e27448:     	subs	x8, x8, #0x1
100e2744c:     	str	x8, [x26]
100e27450:     	b.eq	0x100e27558 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x71c>
100e27454:     	ldr	x8, [x25]
100e27458:     	subs	x8, x8, #0x1
100e2745c:     	str	x8, [x25]
100e27460:     	b.eq	0x100e27578 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x73c>
100e27464:     	ldr	x8, [x23]
100e27468:     	subs	x8, x8, #0x1
100e2746c:     	str	x8, [x23]
100e27470:     	b.eq	0x100e27598 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x75c>
100e27474:     	ldur	x0, [x29, #-0x58]
100e27478:     	ldr	x8, [x0]
100e2747c:     	subs	x8, x8, #0x1
100e27480:     	str	x8, [x0]
100e27484:     	b.eq	0x100e275bc <_impl_backend$services$story_document_route_service$$$function__2___init__+0x780>
100e27488:     	ldur	x0, [x29, #-0x60]
100e2748c:     	ldr	x8, [x0]
100e27490:     	subs	x8, x8, #0x1
100e27494:     	str	x8, [x0]
100e27498:     	b.eq	0x100e275dc <_impl_backend$services$story_document_route_service$$$function__2___init__+0x7a0>
100e2749c:     	ldr	x8, [x21]
100e274a0:     	subs	x8, x8, #0x1
100e274a4:     	str	x8, [x21]
100e274a8:     	b.eq	0x100e275f8 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x7bc>
100e274ac:     	ldr	x8, [x19]
100e274b0:     	subs	x8, x8, #0x1
100e274b4:     	str	x8, [x19]
100e274b8:     	b.eq	0x100e27618 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x7dc>
100e274bc:     	ldp	x0, x20, [x24, #0x60]
100e274c0:     	ldr	x19, [x24, #0x70]
100e274c4:     	ldr	q0, [sp, #0x50]
100e274c8:     	str	q0, [x24, #0x60]
100e274cc:     	str	x22, [x24, #0x70]
100e274d0:     	cbnz	x0, 0x100e27640 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x804>
100e274d4:     	b	0x100e2765c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x820>
100e274d8:     	ldr	x8, [x0, #0x8]
100e274dc:     	ldr	x8, [x8, #0x30]
100e274e0:     	blr	x8
100e274e4:     	ldr	x8, [x20]
100e274e8:     	subs	x8, x8, #0x1
100e274ec:     	str	x8, [x20]
100e274f0:     	b.ne	0x100e27420 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x5e4>
100e274f4:     	ldr	x8, [x20, #0x8]
100e274f8:     	ldr	x8, [x8, #0x30]
100e274fc:     	mov	x0, x20
100e27500:     	blr	x8
100e27504:     	str	xzr, [x20, #0x88]
100e27508:     	ldr	x8, [x28]
100e2750c:     	subs	x8, x8, #0x1
100e27510:     	str	x8, [x28]
100e27514:     	b.ne	0x100e27434 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x5f8>
100e27518:     	ldr	x8, [x28, #0x8]
100e2751c:     	ldr	x8, [x8, #0x30]
100e27520:     	mov	x0, x28
100e27524:     	blr	x8
100e27528:     	ldr	x8, [x27]
100e2752c:     	subs	x8, x8, #0x1
100e27530:     	str	x8, [x27]
100e27534:     	b.ne	0x100e27444 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x608>
100e27538:     	ldr	x8, [x27, #0x8]
100e2753c:     	ldr	x8, [x8, #0x30]
100e27540:     	mov	x0, x27
100e27544:     	blr	x8
100e27548:     	ldr	x8, [x26]
100e2754c:     	subs	x8, x8, #0x1
100e27550:     	str	x8, [x26]
100e27554:     	b.ne	0x100e27454 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x618>
100e27558:     	ldr	x8, [x26, #0x8]
100e2755c:     	ldr	x8, [x8, #0x30]
100e27560:     	mov	x0, x26
100e27564:     	blr	x8
100e27568:     	ldr	x8, [x25]
100e2756c:     	subs	x8, x8, #0x1
100e27570:     	str	x8, [x25]
100e27574:     	b.ne	0x100e27464 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x628>
100e27578:     	ldr	x8, [x25, #0x8]
100e2757c:     	ldr	x8, [x8, #0x30]
100e27580:     	mov	x0, x25
100e27584:     	blr	x8
100e27588:     	ldr	x8, [x23]
100e2758c:     	subs	x8, x8, #0x1
100e27590:     	str	x8, [x23]
100e27594:     	b.ne	0x100e27474 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x638>
100e27598:     	ldr	x8, [x23, #0x8]
100e2759c:     	ldr	x8, [x8, #0x30]
100e275a0:     	mov	x0, x23
100e275a4:     	blr	x8
100e275a8:     	ldur	x0, [x29, #-0x58]
100e275ac:     	ldr	x8, [x0]
100e275b0:     	subs	x8, x8, #0x1
100e275b4:     	str	x8, [x0]
100e275b8:     	b.ne	0x100e27488 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x64c>
100e275bc:     	ldr	x8, [x0, #0x8]
100e275c0:     	ldr	x8, [x8, #0x30]
100e275c4:     	blr	x8
100e275c8:     	ldur	x0, [x29, #-0x60]
100e275cc:     	ldr	x8, [x0]
100e275d0:     	subs	x8, x8, #0x1
100e275d4:     	str	x8, [x0]
100e275d8:     	b.ne	0x100e2749c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x660>
100e275dc:     	ldr	x8, [x0, #0x8]
100e275e0:     	ldr	x8, [x8, #0x30]
100e275e4:     	blr	x8
100e275e8:     	ldr	x8, [x21]
100e275ec:     	subs	x8, x8, #0x1
100e275f0:     	str	x8, [x21]
100e275f4:     	b.ne	0x100e274ac <_impl_backend$services$story_document_route_service$$$function__2___init__+0x670>
100e275f8:     	ldr	x8, [x21, #0x8]
100e275fc:     	ldr	x8, [x8, #0x30]
100e27600:     	mov	x0, x21
100e27604:     	blr	x8
100e27608:     	ldr	x8, [x19]
100e2760c:     	subs	x8, x8, #0x1
100e27610:     	str	x8, [x19]
100e27614:     	b.ne	0x100e274bc <_impl_backend$services$story_document_route_service$$$function__2___init__+0x680>
100e27618:     	ldr	x8, [x19, #0x8]
100e2761c:     	ldr	x8, [x8, #0x30]
100e27620:     	mov	x0, x19
100e27624:     	blr	x8
100e27628:     	ldp	x0, x20, [x24, #0x60]
100e2762c:     	ldr	x19, [x24, #0x70]
100e27630:     	ldr	q0, [sp, #0x50]
100e27634:     	str	q0, [x24, #0x60]
100e27638:     	str	x22, [x24, #0x70]
100e2763c:     	cbz	x0, 0x100e2765c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x820>
100e27640:     	ldr	x8, [x0]
100e27644:     	subs	x8, x8, #0x1
100e27648:     	str	x8, [x0]
100e2764c:     	b.ne	0x100e2765c <_impl_backend$services$story_document_route_service$$$function__2___init__+0x820>
100e27650:     	ldr	x8, [x0, #0x8]
100e27654:     	ldr	x8, [x8, #0x30]
100e27658:     	blr	x8
100e2765c:     	cbz	x20, 0x100e27680 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x844>
100e27660:     	ldr	x8, [x20]
100e27664:     	subs	x8, x8, #0x1
100e27668:     	str	x8, [x20]
100e2766c:     	b.ne	0x100e27680 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x844>
100e27670:     	ldr	x8, [x20, #0x8]
100e27674:     	ldr	x8, [x8, #0x30]
100e27678:     	mov	x0, x20
100e2767c:     	blr	x8
100e27680:     	mov	x0, #0x0                ; =0
100e27684:     	cbz	x19, 0x100e276b0 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x874>
100e27688:     	ldr	x8, [x19]
100e2768c:     	subs	x8, x8, #0x1
100e27690:     	str	x8, [x19]
100e27694:     	b.ne	0x100e276b0 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x874>
100e27698:     	ldr	x8, [x19, #0x8]
100e2769c:     	ldr	x8, [x8, #0x30]
100e276a0:     	mov	x20, x0
100e276a4:     	mov	x0, x19
100e276a8:     	blr	x8
100e276ac:     	mov	x0, x20
100e276b0:     	ldp	x29, x30, [sp, #0xd0]
100e276b4:     	ldp	x20, x19, [sp, #0xc0]
100e276b8:     	ldp	x22, x21, [sp, #0xb0]
100e276bc:     	ldp	x24, x23, [sp, #0xa0]
100e276c0:     	ldp	x26, x25, [sp, #0x90]
100e276c4:     	ldp	x28, x27, [sp, #0x80]
100e276c8:     	add	sp, sp, #0xe0
100e276cc:     	ret
100e276d0:     	ldr	x8, [x28, #0x8]
100e276d4:     	ldr	x8, [x8, #0x30]
100e276d8:     	mov	x0, x28
100e276dc:     	blr	x8
100e276e0:     	ldr	x8, [x27]
100e276e4:     	subs	x8, x8, #0x1
100e276e8:     	str	x8, [x27]
100e276ec:     	b.ne	0x100e27190 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x354>
100e276f0:     	ldr	x8, [x27, #0x8]
100e276f4:     	ldr	x8, [x8, #0x30]
100e276f8:     	mov	x0, x27
100e276fc:     	blr	x8
100e27700:     	ldr	x8, [x26]
100e27704:     	subs	x8, x8, #0x1
100e27708:     	str	x8, [x26]
100e2770c:     	ldr	x20, [sp, #0x68]
100e27710:     	b.ne	0x100e271a4 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x368>
100e27714:     	ldr	x8, [x26, #0x8]
100e27718:     	ldr	x8, [x8, #0x30]
100e2771c:     	mov	x0, x26
100e27720:     	blr	x8
100e27724:     	ldr	x8, [x25]
100e27728:     	subs	x8, x8, #0x1
100e2772c:     	str	x8, [x25]
100e27730:     	b.ne	0x100e271b4 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x378>
100e27734:     	ldr	x8, [x25, #0x8]
100e27738:     	ldr	x8, [x8, #0x30]
100e2773c:     	mov	x0, x25
100e27740:     	blr	x8
100e27744:     	ldr	x8, [x23]
100e27748:     	subs	x8, x8, #0x1
100e2774c:     	str	x8, [x23]
100e27750:     	b.ne	0x100e271c4 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x388>
100e27754:     	ldr	x8, [x23, #0x8]
100e27758:     	ldr	x8, [x8, #0x30]
100e2775c:     	mov	x0, x23
100e27760:     	blr	x8
100e27764:     	ldur	x0, [x29, #-0x58]
100e27768:     	ldr	x8, [x0]
100e2776c:     	subs	x8, x8, #0x1
100e27770:     	str	x8, [x0]
100e27774:     	b.ne	0x100e271d8 <_impl_backend$services$story_document_route_service$$$function__2___init__+0x39c>
100e27778:     	ldr	x8, [x0, #0x8]
100e2777c:     	ldr	x8, [x8, #0x30]
100e27780:     	blr	x8
100e27784:     	ldur	x0, [x29, #-0x60]
100e27788:     	ldr	x8, [x0]
100e2778c:     	subs	x8, x8, #0x1
100e27790:     	str	x8, [x0]
100e27794:     	b.ne	0x100e271ec <_impl_backend$services$story_document_route_service$$$function__2___init__+0x3b0>
100e27798:     	ldr	x8, [x0, #0x8]
100e2779c:     	ldr	x8, [x8, #0x30]
100e277a0:     	blr	x8
100e277a4:     	ldr	x8, [x20]
100e277a8:     	subs	x8, x8, #0x1
100e277ac:     	str	x8, [x20]
100e277b0:     	b.ne	0x100e271fc <_impl_backend$services$story_document_route_service$$$function__2___init__+0x3c0>
100e277b4:     	ldr	x8, [x20, #0x8]
100e277b8:     	ldr	x8, [x8, #0x30]
100e277bc:     	mov	x0, x20
100e277c0:     	blr	x8
100e277c4:     	b	0x100e271fc <_impl_backend$services$story_document_route_service$$$function__2___init__+0x3c0>

0000000100e277c8 <_impl_backend$services$story_document_route_service$$$function__3__json_ok>:
100e277c8:     	stp	x24, x23, [sp, #-0x40]!
100e277cc:     	stp	x22, x21, [sp, #0x10]
100e277d0:     	stp	x20, x19, [sp, #0x20]
100e277d4:     	stp	x29, x30, [sp, #0x30]
100e277d8:     	add	x29, sp, #0x30
100e277dc:     	ldr	x19, [x2]
100e277e0:     	adrp	x23, 0x102622000 <__MergedGlobals.111+0x168>
100e277e4:     	add	x23, x23, #0xee0
100e277e8:     	ldp	x21, x22, [x23]
100e277ec:     	mov	w0, #0x2                ; =2
100e277f0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100e277f4:     	mov	x20, x0
100e277f8:     	mov	x1, x21
100e277fc:     	mov	x2, x22
100e27800:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e27804:     	ldr	x1, [x23, #0x10]
100e27808:     	mov	x0, x20
100e2780c:     	mov	x2, x19
100e27810:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e27814:     	ldr	x8, [x19]
100e27818:     	subs	x8, x8, #0x1
100e2781c:     	str	x8, [x19]
100e27820:     	b.eq	0x100e2783c <_impl_backend$services$story_document_route_service$$$function__3__json_ok+0x74>
100e27824:     	mov	x0, x20
100e27828:     	ldp	x29, x30, [sp, #0x30]
100e2782c:     	ldp	x20, x19, [sp, #0x20]
100e27830:     	ldp	x22, x21, [sp, #0x10]
100e27834:     	ldp	x24, x23, [sp], #0x40
100e27838:     	ret
100e2783c:     	ldr	x8, [x19, #0x8]
100e27840:     	ldr	x8, [x8, #0x30]
100e27844:     	mov	x0, x19
100e27848:     	blr	x8
100e2784c:     	mov	x0, x20
100e27850:     	ldp	x29, x30, [sp, #0x30]
100e27854:     	ldp	x20, x19, [sp, #0x20]
100e27858:     	ldp	x22, x21, [sp, #0x10]
100e2785c:     	ldp	x24, x23, [sp], #0x40
100e27860:     	ret

0000000100e27864 <_impl_backend$services$story_document_route_service$$$function__4__json_err>:
100e27864:     	sub	sp, sp, #0x80
100e27868:     	stp	x28, x27, [sp, #0x20]
100e2786c:     	stp	x26, x25, [sp, #0x30]
100e27870:     	stp	x24, x23, [sp, #0x40]
100e27874:     	stp	x22, x21, [sp, #0x50]
100e27878:     	stp	x20, x19, [sp, #0x60]
100e2787c:     	stp	x29, x30, [sp, #0x70]
100e27880:     	add	x29, sp, #0x70
100e27884:     	mov	x21, x0
100e27888:     	ldp	x20, x19, [x2]
100e2788c:     	adrp	x26, 0x102622000 <__MergedGlobals.111+0x168>
100e27890:     	ldr	x22, [x26, #0xdd0]
100e27894:     	cbz	x22, 0x100e278d4 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x70>
100e27898:     	ldr	x8, [x22]
100e2789c:     	cmp	x8, #0x2
100e278a0:     	b.lt	0x100e278b0 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x4c>
100e278a4:     	sub	x8, x8, #0x1
100e278a8:     	str	x8, [x22]
100e278ac:     	b	0x100e278d4 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x70>
100e278b0:     	ldr	x9, [x22, #0x10]
100e278b4:     	cbz	x9, 0x100e278fc <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x98>
100e278b8:     	subs	x8, x8, #0x1
100e278bc:     	str	x8, [x22]
100e278c0:     	b.ne	0x100e278d4 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x70>
100e278c4:     	ldr	x8, [x22, #0x8]
100e278c8:     	ldr	x8, [x8, #0x30]
100e278cc:     	mov	x0, x22
100e278d0:     	blr	x8
100e278d4:     	adrp	x23, 0x102622000 <__MergedGlobals.111+0x168>
100e278d8:     	add	x23, x23, #0xd50
100e278dc:     	ldr	x1, [x23]
100e278e0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e278e4:     	ldr	x2, [x8, #0xde0]
100e278e8:     	mov	x0, x21
100e278ec:     	mov	w3, #0x10               ; =16
100e278f0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e278f4:     	mov	x22, x0
100e278f8:     	str	x0, [x23, #0x80]
100e278fc:     	ldr	x9, [x21, #0x38]
100e27900:     	add	x10, x22, #0x58
100e27904:     	ldr	x8, [x9, #0x8]
100e27908:     	str	x8, [x22, #0x88]
100e2790c:     	str	x10, [x9, #0x8]
100e27910:     	cbz	x8, 0x100e2795c <_impl_backend$services$story_document_route_service$$$function__4__json_err+0xf8>
100e27914:     	ldrb	w9, [x8, #0x45]
100e27918:     	cmp	w9, #0x1
100e2791c:     	b.eq	0x100e2793c <_impl_backend$services$story_document_route_service$$$function__4__json_err+0xd8>
100e27920:     	ldr	x9, [x8, #0x38]
100e27924:     	ldr	x10, [x8, #0x20]
100e27928:     	ldrsw	x11, [x10, #0xa8]
100e2792c:     	add	x10, x10, x11, lsl #1
100e27930:     	add	x10, x10, #0xb8
100e27934:     	cmp	x9, x10
100e27938:     	b.lo	0x100e2795c <_impl_backend$services$story_document_route_service$$$function__4__json_err+0xf8>
100e2793c:     	ldr	x9, [x22, #0x80]
100e27940:     	cbz	x9, 0x100e2795c <_impl_backend$services$story_document_route_service$$$function__4__json_err+0xf8>
100e27944:     	ldr	x8, [x8, #0x28]
100e27948:     	str	x8, [x9, #0x10]
100e2794c:     	cbz	x8, 0x100e2795c <_impl_backend$services$story_document_route_service$$$function__4__json_err+0xf8>
100e27950:     	ldr	x9, [x8]
100e27954:     	add	x9, x9, #0x1
100e27958:     	str	x9, [x8]
100e2795c:     	str	wzr, [x22, #0x40]
100e27960:     	ldr	x8, [x22]
100e27964:     	add	x8, x8, #0x1
100e27968:     	str	x8, [x22]
100e2796c:     	adrp	x27, 0x102622000 <__MergedGlobals.111+0x168>
100e27970:     	add	x27, x27, #0xee0
100e27974:     	ldr	x24, [x27]
100e27978:     	ldr	x25, [x27, #0x18]
100e2797c:     	mov	w0, #0x3                ; =3
100e27980:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100e27984:     	mov	x23, x0
100e27988:     	mov	x1, x24
100e2798c:     	mov	x2, x25
100e27990:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e27994:     	ldr	x25, [x27, #0x20]
100e27998:     	mov	x0, x20
100e2799c:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100e279a0:     	cbz	x0, 0x100e279e4 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x180>
100e279a4:     	mov	x24, x0
100e279a8:     	mov	x0, x23
100e279ac:     	mov	x1, x25
100e279b0:     	mov	x2, x24
100e279b4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e279b8:     	ldr	x8, [x24]
100e279bc:     	subs	x8, x8, #0x1
100e279c0:     	str	x8, [x24]
100e279c4:     	b.eq	0x100e279ec <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x188>
100e279c8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e279cc:     	ldr	x24, [x8, #0xe98]
100e279d0:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e279d4:     	ldr	x0, [x0, #0x3a0]
100e279d8:     	cmp	x19, x0
100e279dc:     	b.ne	0x100e27a14 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x1b0>
100e279e0:     	b	0x100e27ad0 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x26c>
100e279e4:     	mov	w24, #0x3c              ; =60
100e279e8:     	b	0x100e27b6c <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x308>
100e279ec:     	ldr	x8, [x24, #0x8]
100e279f0:     	ldr	x8, [x8, #0x30]
100e279f4:     	mov	x0, x24
100e279f8:     	blr	x8
100e279fc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e27a00:     	ldr	x24, [x8, #0xe98]
100e27a04:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e27a08:     	ldr	x0, [x0, #0x3a0]
100e27a0c:     	cmp	x19, x0
100e27a10:     	b.eq	0x100e27ad0 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x26c>
100e27a14:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e27a18:     	ldr	x8, [x8, #0x380]
100e27a1c:     	cmp	x19, x8
100e27a20:     	b.eq	0x100e27ac4 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x260>
100e27a24:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e27a28:     	ldr	x8, [x8, #0x388]
100e27a2c:     	cmp	x19, x8
100e27a30:     	b.eq	0x100e27ac4 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x260>
100e27a34:     	ldr	x8, [x19, #0x8]
100e27a38:     	ldr	x9, [x8, #0x60]
100e27a3c:     	cbz	x9, 0x100e27a64 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x200>
100e27a40:     	ldr	x9, [x9, #0x48]
100e27a44:     	cbz	x9, 0x100e27a64 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x200>
100e27a48:     	mov	x0, x19
100e27a4c:     	blr	x9
100e27a50:     	sxtw	x8, w0
100e27a54:     	mov	x0, x19
100e27a58:     	cmp	x8, #0x0
100e27a5c:     	b.gt	0x100e27ad0 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x26c>
100e27a60:     	b	0x100e27ac0 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x25c>
100e27a64:     	ldr	x9, [x8, #0x70]
100e27a68:     	cbz	x9, 0x100e27a90 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x22c>
100e27a6c:     	ldr	x9, [x9]
100e27a70:     	cbz	x9, 0x100e27a90 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x22c>
100e27a74:     	mov	x0, x19
100e27a78:     	blr	x9
100e27a7c:     	mov	x8, x0
100e27a80:     	mov	x0, x19
100e27a84:     	cmp	x8, #0x0
100e27a88:     	b.gt	0x100e27ad0 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x26c>
100e27a8c:     	b	0x100e27ac0 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x25c>
100e27a90:     	ldr	x8, [x8, #0x68]
100e27a94:     	mov	x0, x19
100e27a98:     	cbz	x8, 0x100e27ad0 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x26c>
100e27a9c:     	ldr	x8, [x8]
100e27aa0:     	mov	x0, x19
100e27aa4:     	cbz	x8, 0x100e27ad0 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x26c>
100e27aa8:     	mov	x0, x19
100e27aac:     	blr	x8
100e27ab0:     	mov	x8, x0
100e27ab4:     	mov	x0, x19
100e27ab8:     	cmp	x8, #0x0
100e27abc:     	b.gt	0x100e27ad0 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x26c>
100e27ac0:     	cbnz	x8, 0x100e27b68 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x304>
100e27ac4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e27ac8:     	add	x8, x8, #0xf78
100e27acc:     	ldr	x0, [x8, #0x48]
100e27ad0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e27ad4:     	cbz	x0, 0x100e27b68 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x304>
100e27ad8:     	mov	x25, x0
100e27adc:     	mov	x0, x23
100e27ae0:     	mov	x1, x24
100e27ae4:     	mov	x2, x25
100e27ae8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e27aec:     	ldr	x8, [x25]
100e27af0:     	subs	x8, x8, #0x1
100e27af4:     	str	x8, [x25]
100e27af8:     	b.ne	0x100e27b0c <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x2a8>
100e27afc:     	ldr	x8, [x25, #0x8]
100e27b00:     	ldr	x8, [x8, #0x30]
100e27b04:     	mov	x0, x25
100e27b08:     	blr	x8
100e27b0c:     	ldr	x8, [x21, #0x38]
100e27b10:     	ldr	x9, [x8, #0x8]
100e27b14:     	ldp	x21, x9, [x9, #0x28]
100e27b18:     	str	x9, [x8, #0x8]
100e27b1c:     	mov	w8, #-0x1               ; =-1
100e27b20:     	str	w8, [x21, #0x40]
100e27b24:     	ldr	x0, [x21, #0x10]
100e27b28:     	cbz	x0, 0x100e27b40 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x2dc>
100e27b2c:     	str	xzr, [x21, #0x10]
100e27b30:     	ldr	x8, [x0]
100e27b34:     	subs	x8, x8, #0x1
100e27b38:     	str	x8, [x0]
100e27b3c:     	b.eq	0x100e27d94 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x530>
100e27b40:     	ldr	x8, [x21]
100e27b44:     	subs	x8, x8, #0x1
100e27b48:     	str	x8, [x21]
100e27b4c:     	b.eq	0x100e27db0 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x54c>
100e27b50:     	str	xzr, [x21, #0x88]
100e27b54:     	ldr	x8, [x20]
100e27b58:     	subs	x8, x8, #0x1
100e27b5c:     	str	x8, [x20]
100e27b60:     	b.ne	0x100e27de4 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x580>
100e27b64:     	b	0x100e27dd4 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x570>
100e27b68:     	mov	w24, #0x3d              ; =61
100e27b6c:     	ldr	q0, [x21, #0x60]
100e27b70:     	str	q0, [sp, #0x10]
100e27b74:     	ldr	x25, [x21, #0x70]
100e27b78:     	stp	xzr, xzr, [x21, #0x68]
100e27b7c:     	str	xzr, [x21, #0x60]
100e27b80:     	ldr	x8, [x23]
100e27b84:     	subs	x8, x8, #0x1
100e27b88:     	str	x8, [x23]
100e27b8c:     	b.eq	0x100e27bd0 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x36c>
100e27b90:     	cbz	x25, 0x100e27be4 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x380>
100e27b94:     	ldr	x8, [x25, #0x18]
100e27b98:     	cmp	x8, x22
100e27b9c:     	b.eq	0x100e27bf8 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x394>
100e27ba0:     	mov	x0, x22
100e27ba4:     	mov	x1, x24
100e27ba8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e27bac:     	mov	x23, x0
100e27bb0:     	str	x25, [x0, #0x10]
100e27bb4:     	ldr	x8, [x25]
100e27bb8:     	cbnz	x8, 0x100e27bfc <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x398>
100e27bbc:     	ldr	x8, [x25, #0x8]
100e27bc0:     	ldr	x8, [x8, #0x30]
100e27bc4:     	mov	x0, x25
100e27bc8:     	blr	x8
100e27bcc:     	b	0x100e27bfc <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x398>
100e27bd0:     	ldr	x8, [x23, #0x8]
100e27bd4:     	ldr	x8, [x8, #0x30]
100e27bd8:     	mov	x0, x23
100e27bdc:     	blr	x8
100e27be0:     	cbnz	x25, 0x100e27b94 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x330>
100e27be4:     	mov	x0, x22
100e27be8:     	mov	x1, x24
100e27bec:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e27bf0:     	mov	x23, x0
100e27bf4:     	b	0x100e27bfc <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x398>
100e27bf8:     	mov	x23, x25
100e27bfc:     	stp	x20, x19, [sp]
100e27c00:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e27c04:     	add	x1, x1, #0x9e6
100e27c08:     	mov	x0, x22
100e27c0c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e27c10:     	ldr	x0, [x26, #0xdd0]
100e27c14:     	cmp	x22, x0
100e27c18:     	b.ne	0x100e27c3c <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x3d8>
100e27c1c:     	ldr	x8, [x0]
100e27c20:     	subs	x8, x8, #0x1
100e27c24:     	str	x8, [x0]
100e27c28:     	b.ne	0x100e27c38 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x3d4>
100e27c2c:     	ldr	x8, [x0, #0x8]
100e27c30:     	ldr	x8, [x8, #0x30]
100e27c34:     	blr	x8
100e27c38:     	str	xzr, [x26, #0xdd0]
100e27c3c:     	ldr	x8, [x21, #0x38]
100e27c40:     	ldr	x9, [x8, #0x8]
100e27c44:     	ldp	x22, x9, [x9, #0x28]
100e27c48:     	str	x9, [x8, #0x8]
100e27c4c:     	mov	w8, #-0x1               ; =-1
100e27c50:     	str	w8, [x22, #0x40]
100e27c54:     	ldr	x0, [x22, #0x10]
100e27c58:     	cbz	x0, 0x100e27c70 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x40c>
100e27c5c:     	str	xzr, [x22, #0x10]
100e27c60:     	ldr	x8, [x0]
100e27c64:     	subs	x8, x8, #0x1
100e27c68:     	str	x8, [x0]
100e27c6c:     	b.eq	0x100e27cc0 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x45c>
100e27c70:     	ldr	x8, [x22]
100e27c74:     	subs	x8, x8, #0x1
100e27c78:     	str	x8, [x22]
100e27c7c:     	b.eq	0x100e27cdc <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x478>
100e27c80:     	str	xzr, [x22, #0x88]
100e27c84:     	ldr	x8, [x20]
100e27c88:     	subs	x8, x8, #0x1
100e27c8c:     	str	x8, [x20]
100e27c90:     	b.eq	0x100e27d00 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x49c>
100e27c94:     	ldr	x8, [x19]
100e27c98:     	subs	x8, x8, #0x1
100e27c9c:     	str	x8, [x19]
100e27ca0:     	b.eq	0x100e27d20 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x4bc>
100e27ca4:     	ldp	x0, x20, [x21, #0x60]
100e27ca8:     	ldr	x19, [x21, #0x70]
100e27cac:     	ldr	q0, [sp, #0x10]
100e27cb0:     	str	q0, [x21, #0x60]
100e27cb4:     	str	x23, [x21, #0x70]
100e27cb8:     	cbnz	x0, 0x100e27d48 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x4e4>
100e27cbc:     	b	0x100e27d64 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x500>
100e27cc0:     	ldr	x8, [x0, #0x8]
100e27cc4:     	ldr	x8, [x8, #0x30]
100e27cc8:     	blr	x8
100e27ccc:     	ldr	x8, [x22]
100e27cd0:     	subs	x8, x8, #0x1
100e27cd4:     	str	x8, [x22]
100e27cd8:     	b.ne	0x100e27c80 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x41c>
100e27cdc:     	ldr	x8, [x22, #0x8]
100e27ce0:     	ldr	x8, [x8, #0x30]
100e27ce4:     	mov	x0, x22
100e27ce8:     	blr	x8
100e27cec:     	str	xzr, [x22, #0x88]
100e27cf0:     	ldr	x8, [x20]
100e27cf4:     	subs	x8, x8, #0x1
100e27cf8:     	str	x8, [x20]
100e27cfc:     	b.ne	0x100e27c94 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x430>
100e27d00:     	ldr	x8, [x20, #0x8]
100e27d04:     	ldr	x8, [x8, #0x30]
100e27d08:     	mov	x0, x20
100e27d0c:     	blr	x8
100e27d10:     	ldr	x8, [x19]
100e27d14:     	subs	x8, x8, #0x1
100e27d18:     	str	x8, [x19]
100e27d1c:     	b.ne	0x100e27ca4 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x440>
100e27d20:     	ldr	x8, [x19, #0x8]
100e27d24:     	ldr	x8, [x8, #0x30]
100e27d28:     	mov	x0, x19
100e27d2c:     	blr	x8
100e27d30:     	ldp	x0, x20, [x21, #0x60]
100e27d34:     	ldr	x19, [x21, #0x70]
100e27d38:     	ldr	q0, [sp, #0x10]
100e27d3c:     	str	q0, [x21, #0x60]
100e27d40:     	str	x23, [x21, #0x70]
100e27d44:     	cbz	x0, 0x100e27d64 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x500>
100e27d48:     	ldr	x8, [x0]
100e27d4c:     	subs	x8, x8, #0x1
100e27d50:     	str	x8, [x0]
100e27d54:     	b.ne	0x100e27d64 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x500>
100e27d58:     	ldr	x8, [x0, #0x8]
100e27d5c:     	ldr	x8, [x8, #0x30]
100e27d60:     	blr	x8
100e27d64:     	cbz	x20, 0x100e27d88 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x524>
100e27d68:     	ldr	x8, [x20]
100e27d6c:     	subs	x8, x8, #0x1
100e27d70:     	str	x8, [x20]
100e27d74:     	b.ne	0x100e27d88 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x524>
100e27d78:     	ldr	x8, [x20, #0x8]
100e27d7c:     	ldr	x8, [x8, #0x30]
100e27d80:     	mov	x0, x20
100e27d84:     	blr	x8
100e27d88:     	mov	x23, #0x0               ; =0
100e27d8c:     	cbnz	x19, 0x100e27de4 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x580>
100e27d90:     	b	0x100e27e04 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x5a0>
100e27d94:     	ldr	x8, [x0, #0x8]
100e27d98:     	ldr	x8, [x8, #0x30]
100e27d9c:     	blr	x8
100e27da0:     	ldr	x8, [x21]
100e27da4:     	subs	x8, x8, #0x1
100e27da8:     	str	x8, [x21]
100e27dac:     	b.ne	0x100e27b50 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x2ec>
100e27db0:     	ldr	x8, [x21, #0x8]
100e27db4:     	ldr	x8, [x8, #0x30]
100e27db8:     	mov	x0, x21
100e27dbc:     	blr	x8
100e27dc0:     	str	xzr, [x21, #0x88]
100e27dc4:     	ldr	x8, [x20]
100e27dc8:     	subs	x8, x8, #0x1
100e27dcc:     	str	x8, [x20]
100e27dd0:     	b.ne	0x100e27de4 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x580>
100e27dd4:     	ldr	x8, [x20, #0x8]
100e27dd8:     	ldr	x8, [x8, #0x30]
100e27ddc:     	mov	x0, x20
100e27de0:     	blr	x8
100e27de4:     	ldr	x8, [x19]
100e27de8:     	subs	x8, x8, #0x1
100e27dec:     	str	x8, [x19]
100e27df0:     	b.ne	0x100e27e04 <_impl_backend$services$story_document_route_service$$$function__4__json_err+0x5a0>
100e27df4:     	ldr	x8, [x19, #0x8]
100e27df8:     	ldr	x8, [x8, #0x30]
100e27dfc:     	mov	x0, x19
100e27e00:     	blr	x8
100e27e04:     	mov	x0, x23
100e27e08:     	ldp	x29, x30, [sp, #0x70]
100e27e0c:     	ldp	x20, x19, [sp, #0x60]
100e27e10:     	ldp	x22, x21, [sp, #0x50]
100e27e14:     	ldp	x24, x23, [sp, #0x40]
100e27e18:     	ldp	x26, x25, [sp, #0x30]
100e27e1c:     	ldp	x28, x27, [sp, #0x20]
100e27e20:     	add	sp, sp, #0x80
100e27e24:     	ret

0000000100e27e28 <_impl_backend$services$story_document_route_service$$$function__5__content_type>:
100e27e28:     	sub	sp, sp, #0xf0
100e27e2c:     	stp	x28, x27, [sp, #0x90]
100e27e30:     	stp	x26, x25, [sp, #0xa0]
100e27e34:     	stp	x24, x23, [sp, #0xb0]
100e27e38:     	stp	x22, x21, [sp, #0xc0]
100e27e3c:     	stp	x20, x19, [sp, #0xd0]
100e27e40:     	stp	x29, x30, [sp, #0xe0]
100e27e44:     	add	x29, sp, #0xe0
100e27e48:     	mov	x20, x0
100e27e4c:     	ldr	x19, [x2]
100e27e50:     	stp	xzr, xzr, [sp, #0x70]
100e27e54:     	str	xzr, [sp, #0x80]
100e27e58:     	adrp	x26, 0x102622000 <__MergedGlobals.111+0x168>
100e27e5c:     	ldr	x22, [x26, #0xdd8]
100e27e60:     	cbz	x22, 0x100e27ea0 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x78>
100e27e64:     	ldr	x8, [x22]
100e27e68:     	cmp	x8, #0x2
100e27e6c:     	b.lt	0x100e27e7c <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x54>
100e27e70:     	sub	x8, x8, #0x1
100e27e74:     	str	x8, [x22]
100e27e78:     	b	0x100e27ea0 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x78>
100e27e7c:     	ldr	x9, [x22, #0x10]
100e27e80:     	cbz	x9, 0x100e27ec8 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0xa0>
100e27e84:     	subs	x8, x8, #0x1
100e27e88:     	str	x8, [x22]
100e27e8c:     	b.ne	0x100e27ea0 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x78>
100e27e90:     	ldr	x8, [x22, #0x8]
100e27e94:     	ldr	x8, [x8, #0x30]
100e27e98:     	mov	x0, x22
100e27e9c:     	blr	x8
100e27ea0:     	adrp	x21, 0x102622000 <__MergedGlobals.111+0x168>
100e27ea4:     	add	x21, x21, #0xd18
100e27ea8:     	ldr	x1, [x21]
100e27eac:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e27eb0:     	ldr	x2, [x8, #0xde0]
100e27eb4:     	mov	x0, x20
100e27eb8:     	mov	w3, #0x10               ; =16
100e27ebc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e27ec0:     	mov	x22, x0
100e27ec4:     	str	x0, [x21, #0xc0]
100e27ec8:     	ldr	x9, [x20, #0x38]
100e27ecc:     	add	x10, x22, #0x58
100e27ed0:     	ldr	x8, [x9, #0x8]
100e27ed4:     	str	x8, [x22, #0x88]
100e27ed8:     	str	x10, [x9, #0x8]
100e27edc:     	cbz	x8, 0x100e27f28 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x100>
100e27ee0:     	ldrb	w9, [x8, #0x45]
100e27ee4:     	cmp	w9, #0x1
100e27ee8:     	b.eq	0x100e27f08 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0xe0>
100e27eec:     	ldr	x9, [x8, #0x38]
100e27ef0:     	ldr	x10, [x8, #0x20]
100e27ef4:     	ldrsw	x11, [x10, #0xa8]
100e27ef8:     	add	x10, x10, x11, lsl #1
100e27efc:     	add	x10, x10, #0xb8
100e27f00:     	cmp	x9, x10
100e27f04:     	b.lo	0x100e27f28 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x100>
100e27f08:     	ldr	x9, [x22, #0x80]
100e27f0c:     	cbz	x9, 0x100e27f28 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x100>
100e27f10:     	ldr	x8, [x8, #0x28]
100e27f14:     	str	x8, [x9, #0x10]
100e27f18:     	cbz	x8, 0x100e27f28 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x100>
100e27f1c:     	ldr	x9, [x8]
100e27f20:     	add	x9, x9, #0x1
100e27f24:     	str	x9, [x8]
100e27f28:     	str	wzr, [x22, #0x40]
100e27f2c:     	ldr	x8, [x22]
100e27f30:     	add	x8, x8, #0x1
100e27f34:     	str	x8, [x22]
100e27f38:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e27f3c:     	ldr	x2, [x8, #0xf08]
100e27f40:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e27f44:     	ldr	x24, [x24, #0x388]
100e27f48:     	mov	x0, x20
100e27f4c:     	mov	x1, x19
100e27f50:     	mov	x3, x24
100e27f54:     	bl	0x10240d60c <_BUILTIN_GETATTR>
100e27f58:     	mov	x21, x0
100e27f5c:     	cbz	x0, 0x100e27fc0 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x198>
100e27f60:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e27f64:     	add	x27, x27, #0xf78
100e27f68:     	cmp	x21, x24
100e27f6c:     	b.eq	0x100e28010 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x1e8>
100e27f70:     	ldr	x2, [x27, #0x160]
100e27f74:     	mov	x0, x20
100e27f78:     	mov	x1, x21
100e27f7c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e27f80:     	cbz	x0, 0x100e28170 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x348>
100e27f84:     	mov	x25, x0
100e27f88:     	mov	w8, #0x46               ; =70
100e27f8c:     	str	w8, [x22, #0x28]
100e27f90:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e27f94:     	ldr	x2, [x8, #0xf10]
100e27f98:     	mov	x0, x20
100e27f9c:     	mov	x1, x25
100e27fa0:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e27fa4:     	mov	x23, x0
100e27fa8:     	ldr	x8, [x25]
100e27fac:     	subs	x8, x8, #0x1
100e27fb0:     	str	x8, [x25]
100e27fb4:     	b.eq	0x100e28024 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x1fc>
100e27fb8:     	cbnz	x23, 0x100e28038 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x210>
100e27fbc:     	b	0x100e28170 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x348>
100e27fc0:     	ldr	q0, [x20, #0x60]
100e27fc4:     	str	q0, [sp, #0x70]
100e27fc8:     	ldr	x23, [x20, #0x70]
100e27fcc:     	str	x23, [sp, #0x80]
100e27fd0:     	stp	xzr, xzr, [x20, #0x68]
100e27fd4:     	str	xzr, [x20, #0x60]
100e27fd8:     	mov	w1, #0x42               ; =66
100e27fdc:     	cbz	x23, 0x100e28390 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x568>
100e27fe0:     	ldr	x8, [x23, #0x18]
100e27fe4:     	cmp	x8, x22
100e27fe8:     	b.eq	0x100e283cc <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x5a4>
100e27fec:     	mov	x0, x22
100e27ff0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e27ff4:     	str	x23, [x0, #0x10]
100e27ff8:     	ldr	x8, [x23]
100e27ffc:     	add	x8, x8, #0x1
100e28000:     	str	x8, [x23]
100e28004:     	ldr	x8, [sp, #0x80]
100e28008:     	cbnz	x8, 0x100e283a0 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x578>
100e2800c:     	b	0x100e283c8 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x5a0>
100e28010:     	ldr	x24, [x27, #0x48]
100e28014:     	ldr	x8, [x24]
100e28018:     	add	x8, x8, #0x1
100e2801c:     	str	x8, [x24]
100e28020:     	b	0x100e28254 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x42c>
100e28024:     	ldr	x8, [x25, #0x8]
100e28028:     	ldr	x8, [x8, #0x30]
100e2802c:     	mov	x0, x25
100e28030:     	blr	x8
100e28034:     	cbz	x23, 0x100e28170 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x348>
100e28038:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2803c:     	ldr	x8, [x8, #0x3a0]
100e28040:     	cmp	x23, x8
100e28044:     	b.eq	0x100e28084 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x25c>
100e28048:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2804c:     	ldr	x8, [x8, #0x380]
100e28050:     	cmp	x23, x8
100e28054:     	b.eq	0x100e28108 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x2e0>
100e28058:     	cmp	x23, x24
100e2805c:     	b.eq	0x100e28108 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x2e0>
100e28060:     	ldr	x8, [x23, #0x8]
100e28064:     	ldr	x9, [x8, #0x60]
100e28068:     	cbz	x9, 0x100e2808c <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x264>
100e2806c:     	ldr	x9, [x9, #0x48]
100e28070:     	cbz	x9, 0x100e2808c <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x264>
100e28074:     	mov	x0, x23
100e28078:     	blr	x9
100e2807c:     	sxtw	x0, w0
100e28080:     	b	0x100e280c0 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x298>
100e28084:     	mov	x23, x8
100e28088:     	b	0x100e28138 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x310>
100e2808c:     	ldr	x9, [x8, #0x70]
100e28090:     	cbz	x9, 0x100e280a8 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x280>
100e28094:     	ldr	x9, [x9]
100e28098:     	cbz	x9, 0x100e280a8 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x280>
100e2809c:     	mov	x0, x23
100e280a0:     	blr	x9
100e280a4:     	b	0x100e280c0 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x298>
100e280a8:     	ldr	x8, [x8, #0x68]
100e280ac:     	cbz	x8, 0x100e28138 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x310>
100e280b0:     	ldr	x8, [x8]
100e280b4:     	cbz	x8, 0x100e28138 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x310>
100e280b8:     	mov	x0, x23
100e280bc:     	blr	x8
100e280c0:     	cmp	x0, #0x0
100e280c4:     	b.gt	0x100e28138 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x310>
100e280c8:     	cbz	x0, 0x100e28108 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x2e0>
100e280cc:     	ldr	q0, [x20, #0x60]
100e280d0:     	str	q0, [sp, #0x70]
100e280d4:     	ldr	x8, [x20, #0x70]
100e280d8:     	str	x8, [sp, #0x80]
100e280dc:     	stp	xzr, xzr, [x20, #0x68]
100e280e0:     	str	xzr, [x20, #0x60]
100e280e4:     	ldr	x8, [x23]
100e280e8:     	subs	x8, x8, #0x1
100e280ec:     	str	x8, [x23]
100e280f0:     	b.ne	0x100e28188 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x360>
100e280f4:     	ldr	x8, [x23, #0x8]
100e280f8:     	ldr	x8, [x8, #0x30]
100e280fc:     	mov	x0, x23
100e28100:     	blr	x8
100e28104:     	b	0x100e28188 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x360>
100e28108:     	ldr	x8, [x23]
100e2810c:     	subs	x8, x8, #0x1
100e28110:     	str	x8, [x23]
100e28114:     	b.ne	0x100e28128 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x300>
100e28118:     	ldr	x8, [x23, #0x8]
100e2811c:     	ldr	x8, [x8, #0x30]
100e28120:     	mov	x0, x23
100e28124:     	blr	x8
100e28128:     	ldr	x23, [x27, #0x48]
100e2812c:     	ldr	x8, [x23]
100e28130:     	add	x8, x8, #0x1
100e28134:     	str	x8, [x23]
100e28138:     	mov	x0, x23
100e2813c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e28140:     	mov	x24, x0
100e28144:     	ldr	x8, [x23]
100e28148:     	subs	x8, x8, #0x1
100e2814c:     	str	x8, [x23]
100e28150:     	b.eq	0x100e2815c <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x334>
100e28154:     	cbnz	x24, 0x100e28254 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x42c>
100e28158:     	b	0x100e28170 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x348>
100e2815c:     	ldr	x8, [x23, #0x8]
100e28160:     	ldr	x8, [x8, #0x30]
100e28164:     	mov	x0, x23
100e28168:     	blr	x8
100e2816c:     	cbnz	x24, 0x100e28254 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x42c>
100e28170:     	ldr	q0, [x20, #0x60]
100e28174:     	str	q0, [sp, #0x70]
100e28178:     	ldr	x8, [x20, #0x70]
100e2817c:     	str	x8, [sp, #0x80]
100e28180:     	stp	xzr, xzr, [x20, #0x68]
100e28184:     	str	xzr, [x20, #0x60]
100e28188:     	ldr	q0, [sp, #0x70]
100e2818c:     	str	q0, [sp, #0x50]
100e28190:     	ldr	x8, [sp, #0x80]
100e28194:     	str	x8, [sp, #0x60]
100e28198:     	stp	xzr, xzr, [sp, #0x78]
100e2819c:     	str	xzr, [sp, #0x70]
100e281a0:     	ldr	x25, [x20, #0x140]
100e281a4:     	cbz	x25, 0x100e281b4 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x38c>
100e281a8:     	ldr	x8, [x25]
100e281ac:     	add	x8, x8, #0x1
100e281b0:     	str	x8, [x25]
100e281b4:     	ldr	x23, [sp, #0x60]
100e281b8:     	mov	x0, x22
100e281bc:     	mov	w1, #0x46               ; =70
100e281c0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e281c4:     	cbz	x23, 0x100e281ec <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x3c4>
100e281c8:     	str	x23, [x0, #0x10]
100e281cc:     	ldr	x8, [x23]
100e281d0:     	cbnz	x8, 0x100e281ec <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x3c4>
100e281d4:     	ldr	x8, [x23, #0x8]
100e281d8:     	ldr	x8, [x8, #0x30]
100e281dc:     	mov	x24, x0
100e281e0:     	mov	x0, x23
100e281e4:     	blr	x8
100e281e8:     	mov	x0, x24
100e281ec:     	str	x0, [sp, #0x60]
100e281f0:     	add	x1, sp, #0x50
100e281f4:     	mov	x0, x20
100e281f8:     	bl	0x100e285a8 <_PUBLISH_CURRENT_EXCEPTION>
100e281fc:     	ldr	x8, [x20, #0x140]
100e28200:     	ldr	x1, [x8, #0x8]
100e28204:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e28208:     	ldr	x8, [x8, #0xe0]
100e2820c:     	ldr	x2, [x8]
100e28210:     	mov	x0, x20
100e28214:     	bl	0x100e286e8 <_EXCEPTION_MATCH_BOOL>
100e28218:     	cbz	w0, 0x100e28304 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x4dc>
100e2821c:     	ldr	x24, [x27, #0x48]
100e28220:     	ldr	x8, [x24]
100e28224:     	add	x8, x8, #0x1
100e28228:     	str	x8, [x24]
100e2822c:     	ldr	x0, [x20, #0x140]
100e28230:     	str	x25, [x20, #0x140]
100e28234:     	cbz	x0, 0x100e28254 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x42c>
100e28238:     	ldr	x8, [x0]
100e2823c:     	subs	x8, x8, #0x1
100e28240:     	str	x8, [x0]
100e28244:     	b.ne	0x100e28254 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x42c>
100e28248:     	ldr	x8, [x0, #0x8]
100e2824c:     	ldr	x8, [x8, #0x30]
100e28250:     	blr	x8
100e28254:     	ldr	x8, [x20, #0x38]
100e28258:     	ldr	x9, [x8, #0x8]
100e2825c:     	ldp	x20, x9, [x9, #0x28]
100e28260:     	str	x9, [x8, #0x8]
100e28264:     	mov	w8, #-0x1               ; =-1
100e28268:     	str	w8, [x20, #0x40]
100e2826c:     	ldr	x0, [x20, #0x10]
100e28270:     	cbz	x0, 0x100e28288 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x460>
100e28274:     	str	xzr, [x20, #0x10]
100e28278:     	ldr	x8, [x0]
100e2827c:     	subs	x8, x8, #0x1
100e28280:     	str	x8, [x0]
100e28284:     	b.eq	0x100e282b0 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x488>
100e28288:     	ldr	x8, [x20]
100e2828c:     	subs	x8, x8, #0x1
100e28290:     	str	x8, [x20]
100e28294:     	b.eq	0x100e282cc <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x4a4>
100e28298:     	str	xzr, [x20, #0x88]
100e2829c:     	ldr	x8, [x21]
100e282a0:     	subs	x8, x8, #0x1
100e282a4:     	str	x8, [x21]
100e282a8:     	b.ne	0x100e28534 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x70c>
100e282ac:     	b	0x100e282f0 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x4c8>
100e282b0:     	ldr	x8, [x0, #0x8]
100e282b4:     	ldr	x8, [x8, #0x30]
100e282b8:     	blr	x8
100e282bc:     	ldr	x8, [x20]
100e282c0:     	subs	x8, x8, #0x1
100e282c4:     	str	x8, [x20]
100e282c8:     	b.ne	0x100e28298 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x470>
100e282cc:     	ldr	x8, [x20, #0x8]
100e282d0:     	ldr	x8, [x8, #0x30]
100e282d4:     	mov	x0, x20
100e282d8:     	blr	x8
100e282dc:     	str	xzr, [x20, #0x88]
100e282e0:     	ldr	x8, [x21]
100e282e4:     	subs	x8, x8, #0x1
100e282e8:     	str	x8, [x21]
100e282ec:     	b.ne	0x100e28534 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x70c>
100e282f0:     	ldr	x8, [x21, #0x8]
100e282f4:     	ldr	x8, [x8, #0x30]
100e282f8:     	mov	x0, x21
100e282fc:     	blr	x8
100e28300:     	b	0x100e28534 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x70c>
100e28304:     	add	x1, sp, #0x70
100e28308:     	mov	x0, x20
100e2830c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e28310:     	tbz	w0, #0x0, 0x100e28598 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x770>
100e28314:     	mov	w1, #0x0                ; =0
100e28318:     	ldr	x8, [sp, #0x80]
100e2831c:     	cbz	x8, 0x100e28334 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x50c>
100e28320:     	ldr	x9, [x8, #0x18]
100e28324:     	cmp	x9, x22
100e28328:     	b.ne	0x100e28334 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x50c>
100e2832c:     	ldr	w8, [x8, #0x24]
100e28330:     	str	w8, [x22, #0x28]
100e28334:     	ldr	q0, [sp, #0x70]
100e28338:     	str	q0, [sp, #0x30]
100e2833c:     	ldr	x8, [sp, #0x80]
100e28340:     	str	x8, [sp, #0x40]
100e28344:     	stp	xzr, xzr, [sp, #0x78]
100e28348:     	str	xzr, [sp, #0x70]
100e2834c:     	ldr	x0, [x20, #0x140]
100e28350:     	str	x25, [x20, #0x140]
100e28354:     	cbz	x0, 0x100e2837c <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x554>
100e28358:     	ldr	x8, [x0]
100e2835c:     	subs	x8, x8, #0x1
100e28360:     	str	x8, [x0]
100e28364:     	b.ne	0x100e2837c <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x554>
100e28368:     	ldr	x8, [x0, #0x8]
100e2836c:     	ldr	x8, [x8, #0x30]
100e28370:     	mov	x23, x1
100e28374:     	blr	x8
100e28378:     	mov	x1, x23
100e2837c:     	ldr	q0, [sp, #0x30]
100e28380:     	str	q0, [sp, #0x70]
100e28384:     	ldr	x23, [sp, #0x40]
100e28388:     	str	x23, [sp, #0x80]
100e2838c:     	cbnz	x23, 0x100e27fe0 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x1b8>
100e28390:     	mov	x0, x22
100e28394:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e28398:     	ldr	x8, [sp, #0x80]
100e2839c:     	cbz	x8, 0x100e283c8 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x5a0>
100e283a0:     	ldr	x9, [x8]
100e283a4:     	subs	x9, x9, #0x1
100e283a8:     	str	x9, [x8]
100e283ac:     	b.ne	0x100e283c8 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x5a0>
100e283b0:     	ldr	x9, [x8, #0x8]
100e283b4:     	ldr	x9, [x9, #0x30]
100e283b8:     	mov	x23, x0
100e283bc:     	mov	x0, x8
100e283c0:     	blr	x9
100e283c4:     	mov	x0, x23
100e283c8:     	str	x0, [sp, #0x80]
100e283cc:     	stp	x19, x21, [sp]
100e283d0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e283d4:     	add	x1, x1, #0x9e6
100e283d8:     	mov	x0, x22
100e283dc:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e283e0:     	ldr	x0, [x26, #0xdd8]
100e283e4:     	cmp	x22, x0
100e283e8:     	b.ne	0x100e2840c <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x5e4>
100e283ec:     	ldr	x8, [x0]
100e283f0:     	subs	x8, x8, #0x1
100e283f4:     	str	x8, [x0]
100e283f8:     	b.ne	0x100e28408 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x5e0>
100e283fc:     	ldr	x8, [x0, #0x8]
100e28400:     	ldr	x8, [x8, #0x30]
100e28404:     	blr	x8
100e28408:     	str	xzr, [x26, #0xdd8]
100e2840c:     	ldr	x8, [x20, #0x38]
100e28410:     	ldr	x9, [x8, #0x8]
100e28414:     	ldp	x22, x9, [x9, #0x28]
100e28418:     	str	x9, [x8, #0x8]
100e2841c:     	mov	w8, #-0x1               ; =-1
100e28420:     	str	w8, [x22, #0x40]
100e28424:     	ldr	x0, [x22, #0x10]
100e28428:     	cbz	x0, 0x100e28440 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x618>
100e2842c:     	str	xzr, [x22, #0x10]
100e28430:     	ldr	x8, [x0]
100e28434:     	subs	x8, x8, #0x1
100e28438:     	str	x8, [x0]
100e2843c:     	b.eq	0x100e28578 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x750>
100e28440:     	ldr	x8, [x22]
100e28444:     	subs	x8, x8, #0x1
100e28448:     	str	x8, [x22]
100e2844c:     	b.ne	0x100e28460 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x638>
100e28450:     	ldr	x8, [x22, #0x8]
100e28454:     	ldr	x8, [x8, #0x30]
100e28458:     	mov	x0, x22
100e2845c:     	blr	x8
100e28460:     	str	xzr, [x22, #0x88]
100e28464:     	ldr	q0, [sp, #0x70]
100e28468:     	str	q0, [sp, #0x10]
100e2846c:     	ldr	x8, [sp, #0x80]
100e28470:     	str	x8, [sp, #0x20]
100e28474:     	stp	xzr, xzr, [sp, #0x70]
100e28478:     	str	xzr, [sp, #0x80]
100e2847c:     	cbz	x21, 0x100e284a0 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x678>
100e28480:     	ldr	x8, [x21]
100e28484:     	subs	x8, x8, #0x1
100e28488:     	str	x8, [x21]
100e2848c:     	b.ne	0x100e284a0 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x678>
100e28490:     	ldr	x8, [x21, #0x8]
100e28494:     	ldr	x8, [x8, #0x30]
100e28498:     	mov	x0, x21
100e2849c:     	blr	x8
100e284a0:     	ldr	q0, [sp, #0x10]
100e284a4:     	str	q0, [sp, #0x70]
100e284a8:     	ldr	x8, [sp, #0x20]
100e284ac:     	str	x8, [sp, #0x80]
100e284b0:     	ldr	x8, [x19]
100e284b4:     	subs	x8, x8, #0x1
100e284b8:     	str	x8, [x19]
100e284bc:     	b.ne	0x100e284d0 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x6a8>
100e284c0:     	ldr	x8, [x19, #0x8]
100e284c4:     	ldr	x8, [x8, #0x30]
100e284c8:     	mov	x0, x19
100e284cc:     	blr	x8
100e284d0:     	ldr	x8, [sp, #0x80]
100e284d4:     	ldp	x0, x21, [x20, #0x60]
100e284d8:     	ldr	x19, [x20, #0x70]
100e284dc:     	ldr	q0, [sp, #0x70]
100e284e0:     	str	q0, [x20, #0x60]
100e284e4:     	str	x8, [x20, #0x70]
100e284e8:     	cbz	x0, 0x100e28508 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x6e0>
100e284ec:     	ldr	x8, [x0]
100e284f0:     	subs	x8, x8, #0x1
100e284f4:     	str	x8, [x0]
100e284f8:     	b.ne	0x100e28508 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x6e0>
100e284fc:     	ldr	x8, [x0, #0x8]
100e28500:     	ldr	x8, [x8, #0x30]
100e28504:     	blr	x8
100e28508:     	cbz	x21, 0x100e2852c <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x704>
100e2850c:     	ldr	x8, [x21]
100e28510:     	subs	x8, x8, #0x1
100e28514:     	str	x8, [x21]
100e28518:     	b.ne	0x100e2852c <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x704>
100e2851c:     	ldr	x8, [x21, #0x8]
100e28520:     	ldr	x8, [x8, #0x30]
100e28524:     	mov	x0, x21
100e28528:     	blr	x8
100e2852c:     	mov	x24, #0x0               ; =0
100e28530:     	cbz	x19, 0x100e28554 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x72c>
100e28534:     	ldr	x8, [x19]
100e28538:     	subs	x8, x8, #0x1
100e2853c:     	str	x8, [x19]
100e28540:     	b.ne	0x100e28554 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x72c>
100e28544:     	ldr	x8, [x19, #0x8]
100e28548:     	ldr	x8, [x8, #0x30]
100e2854c:     	mov	x0, x19
100e28550:     	blr	x8
100e28554:     	mov	x0, x24
100e28558:     	ldp	x29, x30, [sp, #0xe0]
100e2855c:     	ldp	x20, x19, [sp, #0xd0]
100e28560:     	ldp	x22, x21, [sp, #0xc0]
100e28564:     	ldp	x24, x23, [sp, #0xb0]
100e28568:     	ldp	x26, x25, [sp, #0xa0]
100e2856c:     	ldp	x28, x27, [sp, #0x90]
100e28570:     	add	sp, sp, #0xf0
100e28574:     	ret
100e28578:     	ldr	x8, [x0, #0x8]
100e2857c:     	ldr	x8, [x8, #0x30]
100e28580:     	blr	x8
100e28584:     	ldr	x8, [x22]
100e28588:     	subs	x8, x8, #0x1
100e2858c:     	str	x8, [x22]
100e28590:     	b.ne	0x100e28460 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x638>
100e28594:     	b	0x100e28450 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x628>
100e28598:     	mov	w1, #0x45               ; =69
100e2859c:     	ldr	x8, [sp, #0x80]
100e285a0:     	cbnz	x8, 0x100e28320 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x4f8>
100e285a4:     	b	0x100e28334 <_impl_backend$services$story_document_route_service$$$function__5__content_type+0x50c>

0000000100e2881c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name>:
100e2881c:     	sub	sp, sp, #0xc0
100e28820:     	stp	x28, x27, [sp, #0x60]
100e28824:     	stp	x26, x25, [sp, #0x70]
100e28828:     	stp	x24, x23, [sp, #0x80]
100e2882c:     	stp	x22, x21, [sp, #0x90]
100e28830:     	stp	x20, x19, [sp, #0xa0]
100e28834:     	stp	x29, x30, [sp, #0xb0]
100e28838:     	add	x29, sp, #0xb0
100e2883c:     	mov	x20, x0
100e28840:     	ldr	x19, [x2]
100e28844:     	stp	xzr, xzr, [sp, #0x40]
100e28848:     	str	xzr, [sp, #0x50]
100e2884c:     	adrp	x26, 0x102622000 <__MergedGlobals.111+0x168>
100e28850:     	ldr	x21, [x26, #0xde0]
100e28854:     	cbz	x21, 0x100e28894 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x78>
100e28858:     	ldr	x8, [x21]
100e2885c:     	cmp	x8, #0x2
100e28860:     	b.lt	0x100e28870 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x54>
100e28864:     	sub	x8, x8, #0x1
100e28868:     	str	x8, [x21]
100e2886c:     	b	0x100e28894 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x78>
100e28870:     	ldr	x9, [x21, #0x10]
100e28874:     	cbz	x9, 0x100e288bc <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0xa0>
100e28878:     	subs	x8, x8, #0x1
100e2887c:     	str	x8, [x21]
100e28880:     	b.ne	0x100e28894 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x78>
100e28884:     	ldr	x8, [x21, #0x8]
100e28888:     	ldr	x8, [x8, #0x30]
100e2888c:     	mov	x0, x21
100e28890:     	blr	x8
100e28894:     	adrp	x22, 0x102622000 <__MergedGlobals.111+0x168>
100e28898:     	add	x22, x22, #0xd78
100e2889c:     	ldr	x1, [x22]
100e288a0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e288a4:     	ldr	x2, [x8, #0xde0]
100e288a8:     	mov	x0, x20
100e288ac:     	mov	w3, #0x18               ; =24
100e288b0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e288b4:     	mov	x21, x0
100e288b8:     	str	x0, [x22, #0x68]
100e288bc:     	ldr	x9, [x20, #0x38]
100e288c0:     	add	x10, x21, #0x58
100e288c4:     	ldr	x8, [x9, #0x8]
100e288c8:     	str	x8, [x21, #0x88]
100e288cc:     	str	x10, [x9, #0x8]
100e288d0:     	cbz	x8, 0x100e2891c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x100>
100e288d4:     	ldrb	w9, [x8, #0x45]
100e288d8:     	cmp	w9, #0x1
100e288dc:     	b.eq	0x100e288fc <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0xe0>
100e288e0:     	ldr	x9, [x8, #0x38]
100e288e4:     	ldr	x10, [x8, #0x20]
100e288e8:     	ldrsw	x11, [x10, #0xa8]
100e288ec:     	add	x10, x10, x11, lsl #1
100e288f0:     	add	x10, x10, #0xb8
100e288f4:     	cmp	x9, x10
100e288f8:     	b.lo	0x100e2891c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x100>
100e288fc:     	ldr	x9, [x21, #0x80]
100e28900:     	cbz	x9, 0x100e2891c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x100>
100e28904:     	ldr	x8, [x8, #0x28]
100e28908:     	str	x8, [x9, #0x10]
100e2890c:     	cbz	x8, 0x100e2891c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x100>
100e28910:     	ldr	x9, [x8]
100e28914:     	add	x9, x9, #0x1
100e28918:     	str	x9, [x8]
100e2891c:     	str	wzr, [x21, #0x40]
100e28920:     	ldr	x8, [x21]
100e28924:     	add	x8, x8, #0x1
100e28928:     	str	x8, [x21]
100e2892c:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e28930:     	ldr	x27, [x27, #0x3a0]
100e28934:     	cmp	x19, x27
100e28938:     	b.eq	0x100e2898c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x170>
100e2893c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e28940:     	ldr	x8, [x8, #0x380]
100e28944:     	cmp	x19, x8
100e28948:     	b.eq	0x100e289dc <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x1c0>
100e2894c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e28950:     	ldr	x8, [x8, #0x388]
100e28954:     	cmp	x19, x8
100e28958:     	b.eq	0x100e289dc <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x1c0>
100e2895c:     	ldr	x8, [x19, #0x8]
100e28960:     	ldr	x9, [x8, #0x60]
100e28964:     	cbz	x9, 0x100e28994 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x178>
100e28968:     	ldr	x9, [x9, #0x48]
100e2896c:     	cbz	x9, 0x100e28994 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x178>
100e28970:     	mov	x0, x19
100e28974:     	blr	x9
100e28978:     	sxtw	x0, w0
100e2897c:     	mov	x8, x19
100e28980:     	cmp	x0, #0x0
100e28984:     	b.gt	0x100e289e8 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x1cc>
100e28988:     	b	0x100e289d0 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x1b4>
100e2898c:     	mov	x8, x27
100e28990:     	b	0x100e289e8 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x1cc>
100e28994:     	ldr	x9, [x8, #0x70]
100e28998:     	cbz	x9, 0x100e289a4 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x188>
100e2899c:     	ldr	x9, [x9]
100e289a0:     	cbnz	x9, 0x100e289bc <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x1a0>
100e289a4:     	ldr	x9, [x8, #0x68]
100e289a8:     	mov	x8, x19
100e289ac:     	cbz	x9, 0x100e289e8 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x1cc>
100e289b0:     	ldr	x9, [x9]
100e289b4:     	mov	x8, x19
100e289b8:     	cbz	x9, 0x100e289e8 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x1cc>
100e289bc:     	mov	x0, x19
100e289c0:     	blr	x9
100e289c4:     	mov	x8, x19
100e289c8:     	cmp	x0, #0x0
100e289cc:     	b.gt	0x100e289e8 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x1cc>
100e289d0:     	cbz	x0, 0x100e289dc <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x1c0>
100e289d4:     	mov	x22, #0x0               ; =0
100e289d8:     	b	0x100e28acc <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x2b0>
100e289dc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e289e0:     	add	x8, x8, #0xf78
100e289e4:     	ldr	x8, [x8, #0x48]
100e289e8:     	mov	x0, x8
100e289ec:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e289f0:     	mov	x22, x0
100e289f4:     	cbz	x0, 0x100e28acc <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x2b0>
100e289f8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e289fc:     	ldr	x2, [x8, #0xf18]
100e28a00:     	mov	x0, x20
100e28a04:     	mov	x1, x22
100e28a08:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e28a0c:     	mov	x23, x0
100e28a10:     	ldr	x8, [x22]
100e28a14:     	subs	x8, x8, #0x1
100e28a18:     	str	x8, [x22]
100e28a1c:     	b.eq	0x100e28a9c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x280>
100e28a20:     	cbz	x23, 0x100e28ab0 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x294>
100e28a24:     	mov	w8, #0x4c               ; =76
100e28a28:     	str	w8, [x21, #0x28]
100e28a2c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e28a30:     	ldr	x2, [x8, #0xf20]
100e28a34:     	mov	x0, x20
100e28a38:     	mov	x1, x23
100e28a3c:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e28a40:     	mov	x22, x0
100e28a44:     	ldr	x8, [x23]
100e28a48:     	subs	x8, x8, #0x1
100e28a4c:     	str	x8, [x23]
100e28a50:     	b.eq	0x100e28ab8 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x29c>
100e28a54:     	cbz	x22, 0x100e28acc <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x2b0>
100e28a58:     	mov	x0, x20
100e28a5c:     	mov	x1, x22
100e28a60:     	bl	0x10256ca04 <_OS_PATH_BASENAME>
100e28a64:     	cbz	x0, 0x100e28c08 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x3ec>
100e28a68:     	mov	x24, x0
100e28a6c:     	adrp	x28, 0x102622000 <__MergedGlobals.111+0x168>
100e28a70:     	ldr	x2, [x28, #0xf28]
100e28a74:     	mov	x0, x20
100e28a78:     	mov	x1, x24
100e28a7c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e28a80:     	mov	x23, x0
100e28a84:     	ldr	x8, [x24]
100e28a88:     	subs	x8, x8, #0x1
100e28a8c:     	str	x8, [x24]
100e28a90:     	b.eq	0x100e28af0 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x2d4>
100e28a94:     	cbnz	x23, 0x100e28b04 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x2e8>
100e28a98:     	b	0x100e28c0c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x3f0>
100e28a9c:     	ldr	x8, [x22, #0x8]
100e28aa0:     	ldr	x8, [x8, #0x30]
100e28aa4:     	mov	x0, x22
100e28aa8:     	blr	x8
100e28aac:     	cbnz	x23, 0x100e28a24 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x208>
100e28ab0:     	mov	x22, #0x0               ; =0
100e28ab4:     	b	0x100e28ad0 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x2b4>
100e28ab8:     	ldr	x8, [x23, #0x8]
100e28abc:     	ldr	x8, [x8, #0x30]
100e28ac0:     	mov	x0, x23
100e28ac4:     	blr	x8
100e28ac8:     	cbnz	x22, 0x100e28a58 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x23c>
100e28acc:     	mov	x23, #0x0               ; =0
100e28ad0:     	ldr	q0, [x20, #0x60]
100e28ad4:     	str	q0, [sp, #0x40]
100e28ad8:     	ldr	x8, [x20, #0x70]
100e28adc:     	str	x8, [sp, #0x50]
100e28ae0:     	stp	xzr, xzr, [x20, #0x68]
100e28ae4:     	str	xzr, [x20, #0x60]
100e28ae8:     	mov	w1, #0x4c               ; =76
100e28aec:     	b	0x100e28c28 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x40c>
100e28af0:     	ldr	x8, [x24, #0x8]
100e28af4:     	ldr	x8, [x8, #0x30]
100e28af8:     	mov	x0, x24
100e28afc:     	blr	x8
100e28b00:     	cbz	x23, 0x100e28c0c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x3f0>
100e28b04:     	mov	w8, #0x4d               ; =77
100e28b08:     	str	w8, [x21, #0x28]
100e28b0c:     	mov	x0, x20
100e28b10:     	mov	x1, x23
100e28b14:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e28b18:     	mov	x25, x0
100e28b1c:     	ldr	x8, [x23]
100e28b20:     	subs	x8, x8, #0x1
100e28b24:     	str	x8, [x23]
100e28b28:     	b.ne	0x100e28b3c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x320>
100e28b2c:     	ldr	x8, [x23, #0x8]
100e28b30:     	ldr	x8, [x8, #0x30]
100e28b34:     	mov	x0, x23
100e28b38:     	blr	x8
100e28b3c:     	cbz	x25, 0x100e28c08 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x3ec>
100e28b40:     	ldr	x2, [x28, #0xf28]
100e28b44:     	mov	x0, x20
100e28b48:     	mov	x1, x25
100e28b4c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e28b50:     	mov	x24, x0
100e28b54:     	ldr	x8, [x25]
100e28b58:     	subs	x8, x8, #0x1
100e28b5c:     	str	x8, [x25]
100e28b60:     	b.ne	0x100e28b74 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x358>
100e28b64:     	ldr	x8, [x25, #0x8]
100e28b68:     	ldr	x8, [x8, #0x30]
100e28b6c:     	mov	x0, x25
100e28b70:     	blr	x8
100e28b74:     	cbz	x24, 0x100e28c08 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x3ec>
100e28b78:     	mov	w8, #0x4d               ; =77
100e28b7c:     	str	w8, [x21, #0x28]
100e28b80:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e28b84:     	ldr	x2, [x8, #0xf30]
100e28b88:     	mov	x0, x20
100e28b8c:     	mov	x1, x24
100e28b90:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e28b94:     	mov	x23, x0
100e28b98:     	ldr	x8, [x24]
100e28b9c:     	subs	x8, x8, #0x1
100e28ba0:     	str	x8, [x24]
100e28ba4:     	b.ne	0x100e28bb8 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x39c>
100e28ba8:     	ldr	x8, [x24, #0x8]
100e28bac:     	ldr	x8, [x8, #0x30]
100e28bb0:     	mov	x0, x24
100e28bb4:     	blr	x8
100e28bb8:     	cbz	x23, 0x100e28c0c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x3f0>
100e28bbc:     	cmp	x23, x27
100e28bc0:     	b.eq	0x100e28ec8 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x6ac>
100e28bc4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e28bc8:     	ldr	x8, [x8, #0x380]
100e28bcc:     	cmp	x23, x8
100e28bd0:     	b.eq	0x100e29040 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x824>
100e28bd4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e28bd8:     	ldr	x8, [x8, #0x388]
100e28bdc:     	cmp	x23, x8
100e28be0:     	b.eq	0x100e29040 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x824>
100e28be4:     	ldr	x8, [x23, #0x8]
100e28be8:     	ldr	x9, [x8, #0x60]
100e28bec:     	cbz	x9, 0x100e28e8c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x670>
100e28bf0:     	ldr	x9, [x9, #0x48]
100e28bf4:     	cbz	x9, 0x100e28e8c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x670>
100e28bf8:     	mov	x0, x23
100e28bfc:     	blr	x9
100e28c00:     	sxtw	x0, w0
100e28c04:     	b	0x100e28ec0 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x6a4>
100e28c08:     	mov	x23, #0x0               ; =0
100e28c0c:     	ldr	q0, [x20, #0x60]
100e28c10:     	str	q0, [sp, #0x40]
100e28c14:     	ldr	x8, [x20, #0x70]
100e28c18:     	str	x8, [sp, #0x50]
100e28c1c:     	stp	xzr, xzr, [x20, #0x68]
100e28c20:     	str	xzr, [x20, #0x60]
100e28c24:     	mov	w1, #0x4d               ; =77
100e28c28:     	ldr	x24, [sp, #0x50]
100e28c2c:     	cbz	x24, 0x100e28c60 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x444>
100e28c30:     	ldr	x8, [x24, #0x18]
100e28c34:     	cmp	x8, x21
100e28c38:     	b.eq	0x100e28c9c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x480>
100e28c3c:     	mov	x0, x21
100e28c40:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e28c44:     	str	x24, [x0, #0x10]
100e28c48:     	ldr	x8, [x24]
100e28c4c:     	add	x8, x8, #0x1
100e28c50:     	str	x8, [x24]
100e28c54:     	ldr	x8, [sp, #0x50]
100e28c58:     	cbnz	x8, 0x100e28c70 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x454>
100e28c5c:     	b	0x100e28c98 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x47c>
100e28c60:     	mov	x0, x21
100e28c64:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e28c68:     	ldr	x8, [sp, #0x50]
100e28c6c:     	cbz	x8, 0x100e28c98 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x47c>
100e28c70:     	ldr	x9, [x8]
100e28c74:     	subs	x9, x9, #0x1
100e28c78:     	str	x9, [x8]
100e28c7c:     	b.ne	0x100e28c98 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x47c>
100e28c80:     	ldr	x9, [x8, #0x8]
100e28c84:     	ldr	x9, [x9, #0x30]
100e28c88:     	mov	x24, x0
100e28c8c:     	mov	x0, x8
100e28c90:     	blr	x9
100e28c94:     	mov	x0, x24
100e28c98:     	str	x0, [sp, #0x50]
100e28c9c:     	stp	x22, x23, [sp, #0x8]
100e28ca0:     	str	x19, [sp]
100e28ca4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e28ca8:     	add	x1, x1, #0x97d
100e28cac:     	mov	x0, x21
100e28cb0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e28cb4:     	ldr	x0, [x26, #0xde0]
100e28cb8:     	cmp	x21, x0
100e28cbc:     	b.ne	0x100e28ce0 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x4c4>
100e28cc0:     	ldr	x8, [x0]
100e28cc4:     	subs	x8, x8, #0x1
100e28cc8:     	str	x8, [x0]
100e28ccc:     	b.ne	0x100e28cdc <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x4c0>
100e28cd0:     	ldr	x8, [x0, #0x8]
100e28cd4:     	ldr	x8, [x8, #0x30]
100e28cd8:     	blr	x8
100e28cdc:     	str	xzr, [x26, #0xde0]
100e28ce0:     	ldr	x8, [x20, #0x38]
100e28ce4:     	ldr	x9, [x8, #0x8]
100e28ce8:     	ldp	x21, x9, [x9, #0x28]
100e28cec:     	str	x9, [x8, #0x8]
100e28cf0:     	mov	w8, #-0x1               ; =-1
100e28cf4:     	str	w8, [x21, #0x40]
100e28cf8:     	ldr	x0, [x21, #0x10]
100e28cfc:     	cbz	x0, 0x100e28d14 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x4f8>
100e28d00:     	str	xzr, [x21, #0x10]
100e28d04:     	ldr	x8, [x0]
100e28d08:     	subs	x8, x8, #0x1
100e28d0c:     	str	x8, [x0]
100e28d10:     	b.eq	0x100e28e6c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x650>
100e28d14:     	ldr	x8, [x21]
100e28d18:     	subs	x8, x8, #0x1
100e28d1c:     	str	x8, [x21]
100e28d20:     	b.ne	0x100e28d34 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x518>
100e28d24:     	ldr	x8, [x21, #0x8]
100e28d28:     	ldr	x8, [x8, #0x30]
100e28d2c:     	mov	x0, x21
100e28d30:     	blr	x8
100e28d34:     	str	xzr, [x21, #0x88]
100e28d38:     	ldr	q0, [sp, #0x40]
100e28d3c:     	str	q0, [sp, #0x20]
100e28d40:     	ldr	x8, [sp, #0x50]
100e28d44:     	str	x8, [sp, #0x30]
100e28d48:     	stp	xzr, xzr, [sp, #0x40]
100e28d4c:     	str	xzr, [sp, #0x50]
100e28d50:     	cbz	x22, 0x100e28d74 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x558>
100e28d54:     	ldr	x8, [x22]
100e28d58:     	subs	x8, x8, #0x1
100e28d5c:     	str	x8, [x22]
100e28d60:     	b.ne	0x100e28d74 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x558>
100e28d64:     	ldr	x8, [x22, #0x8]
100e28d68:     	ldr	x8, [x8, #0x30]
100e28d6c:     	mov	x0, x22
100e28d70:     	blr	x8
100e28d74:     	cbz	x23, 0x100e28d98 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x57c>
100e28d78:     	ldr	x8, [x23]
100e28d7c:     	subs	x8, x8, #0x1
100e28d80:     	str	x8, [x23]
100e28d84:     	b.ne	0x100e28d98 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x57c>
100e28d88:     	ldr	x8, [x23, #0x8]
100e28d8c:     	ldr	x8, [x8, #0x30]
100e28d90:     	mov	x0, x23
100e28d94:     	blr	x8
100e28d98:     	ldr	q0, [sp, #0x20]
100e28d9c:     	str	q0, [sp, #0x40]
100e28da0:     	ldr	x8, [sp, #0x30]
100e28da4:     	str	x8, [sp, #0x50]
100e28da8:     	ldr	x8, [x19]
100e28dac:     	subs	x8, x8, #0x1
100e28db0:     	str	x8, [x19]
100e28db4:     	b.ne	0x100e28dc8 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x5ac>
100e28db8:     	ldr	x8, [x19, #0x8]
100e28dbc:     	ldr	x8, [x8, #0x30]
100e28dc0:     	mov	x0, x19
100e28dc4:     	blr	x8
100e28dc8:     	ldr	x8, [sp, #0x50]
100e28dcc:     	ldp	x0, x21, [x20, #0x60]
100e28dd0:     	ldr	x19, [x20, #0x70]
100e28dd4:     	ldr	q0, [sp, #0x40]
100e28dd8:     	str	q0, [x20, #0x60]
100e28ddc:     	str	x8, [x20, #0x70]
100e28de0:     	cbz	x0, 0x100e28e00 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x5e4>
100e28de4:     	ldr	x8, [x0]
100e28de8:     	subs	x8, x8, #0x1
100e28dec:     	str	x8, [x0]
100e28df0:     	b.ne	0x100e28e00 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x5e4>
100e28df4:     	ldr	x8, [x0, #0x8]
100e28df8:     	ldr	x8, [x8, #0x30]
100e28dfc:     	blr	x8
100e28e00:     	cbz	x21, 0x100e28e24 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x608>
100e28e04:     	ldr	x8, [x21]
100e28e08:     	subs	x8, x8, #0x1
100e28e0c:     	str	x8, [x21]
100e28e10:     	b.ne	0x100e28e24 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x608>
100e28e14:     	ldr	x8, [x21, #0x8]
100e28e18:     	ldr	x8, [x8, #0x30]
100e28e1c:     	mov	x0, x21
100e28e20:     	blr	x8
100e28e24:     	cbz	x19, 0x100e28e48 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x62c>
100e28e28:     	ldr	x8, [x19]
100e28e2c:     	subs	x8, x8, #0x1
100e28e30:     	str	x8, [x19]
100e28e34:     	b.ne	0x100e28e48 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x62c>
100e28e38:     	ldr	x8, [x19, #0x8]
100e28e3c:     	ldr	x8, [x8, #0x30]
100e28e40:     	mov	x0, x19
100e28e44:     	blr	x8
100e28e48:     	mov	x0, #0x0                ; =0
100e28e4c:     	ldp	x29, x30, [sp, #0xb0]
100e28e50:     	ldp	x20, x19, [sp, #0xa0]
100e28e54:     	ldp	x22, x21, [sp, #0x90]
100e28e58:     	ldp	x24, x23, [sp, #0x80]
100e28e5c:     	ldp	x26, x25, [sp, #0x70]
100e28e60:     	ldp	x28, x27, [sp, #0x60]
100e28e64:     	add	sp, sp, #0xc0
100e28e68:     	ret
100e28e6c:     	ldr	x8, [x0, #0x8]
100e28e70:     	ldr	x8, [x8, #0x30]
100e28e74:     	blr	x8
100e28e78:     	ldr	x8, [x21]
100e28e7c:     	subs	x8, x8, #0x1
100e28e80:     	str	x8, [x21]
100e28e84:     	b.ne	0x100e28d34 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x518>
100e28e88:     	b	0x100e28d24 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x508>
100e28e8c:     	ldr	x9, [x8, #0x70]
100e28e90:     	cbz	x9, 0x100e28ea8 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x68c>
100e28e94:     	ldr	x9, [x9]
100e28e98:     	cbz	x9, 0x100e28ea8 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x68c>
100e28e9c:     	mov	x0, x23
100e28ea0:     	blr	x9
100e28ea4:     	b	0x100e28ec0 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x6a4>
100e28ea8:     	ldr	x8, [x8, #0x68]
100e28eac:     	cbz	x8, 0x100e28ec8 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x6ac>
100e28eb0:     	ldr	x8, [x8]
100e28eb4:     	cbz	x8, 0x100e28ec8 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x6ac>
100e28eb8:     	mov	x0, x23
100e28ebc:     	blr	x8
100e28ec0:     	cmp	x0, #0x0
100e28ec4:     	b.le	0x100e2901c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x800>
100e28ec8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e28ecc:     	ldr	x2, [x8, #0xf48]
100e28ed0:     	mov	x0, x20
100e28ed4:     	mov	x1, x23
100e28ed8:     	bl	0x100e291d8 <_LOOKUP_SUBSCRIPT>
100e28edc:     	cbz	x0, 0x100e28f74 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x758>
100e28ee0:     	ldr	x8, [x20, #0x38]
100e28ee4:     	ldr	x9, [x8, #0x8]
100e28ee8:     	ldp	x20, x9, [x9, #0x28]
100e28eec:     	str	x9, [x8, #0x8]
100e28ef0:     	mov	w8, #-0x1               ; =-1
100e28ef4:     	str	w8, [x20, #0x40]
100e28ef8:     	ldr	x8, [x20, #0x10]
100e28efc:     	mov	x21, x0
100e28f00:     	cbz	x8, 0x100e28f2c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x710>
100e28f04:     	str	xzr, [x20, #0x10]
100e28f08:     	ldr	x9, [x8]
100e28f0c:     	subs	x9, x9, #0x1
100e28f10:     	str	x9, [x8]
100e28f14:     	b.ne	0x100e28f2c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x710>
100e28f18:     	ldr	x9, [x8, #0x8]
100e28f1c:     	ldr	x9, [x9, #0x30]
100e28f20:     	mov	x0, x8
100e28f24:     	blr	x9
100e28f28:     	mov	x0, x21
100e28f2c:     	ldr	x8, [x20]
100e28f30:     	subs	x8, x8, #0x1
100e28f34:     	str	x8, [x20]
100e28f38:     	b.eq	0x100e28f94 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x778>
100e28f3c:     	str	xzr, [x20, #0x88]
100e28f40:     	ldr	x8, [x22]
100e28f44:     	subs	x8, x8, #0x1
100e28f48:     	str	x8, [x22]
100e28f4c:     	b.eq	0x100e28fbc <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x7a0>
100e28f50:     	ldr	x8, [x23]
100e28f54:     	subs	x8, x8, #0x1
100e28f58:     	str	x8, [x23]
100e28f5c:     	b.eq	0x100e28fe0 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x7c4>
100e28f60:     	ldr	x8, [x19]
100e28f64:     	subs	x8, x8, #0x1
100e28f68:     	str	x8, [x19]
100e28f6c:     	b.ne	0x100e28e4c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x630>
100e28f70:     	b	0x100e29004 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x7e8>
100e28f74:     	ldr	q0, [x20, #0x60]
100e28f78:     	str	q0, [sp, #0x40]
100e28f7c:     	ldr	x8, [x20, #0x70]
100e28f80:     	str	x8, [sp, #0x50]
100e28f84:     	stp	xzr, xzr, [x20, #0x68]
100e28f88:     	str	xzr, [x20, #0x60]
100e28f8c:     	mov	w1, #0x50               ; =80
100e28f90:     	b	0x100e28c28 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x40c>
100e28f94:     	ldr	x8, [x20, #0x8]
100e28f98:     	ldr	x8, [x8, #0x30]
100e28f9c:     	mov	x0, x20
100e28fa0:     	blr	x8
100e28fa4:     	mov	x0, x21
100e28fa8:     	str	xzr, [x20, #0x88]
100e28fac:     	ldr	x8, [x22]
100e28fb0:     	subs	x8, x8, #0x1
100e28fb4:     	str	x8, [x22]
100e28fb8:     	b.ne	0x100e28f50 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x734>
100e28fbc:     	ldr	x8, [x22, #0x8]
100e28fc0:     	ldr	x8, [x8, #0x30]
100e28fc4:     	mov	x0, x22
100e28fc8:     	blr	x8
100e28fcc:     	mov	x0, x21
100e28fd0:     	ldr	x8, [x23]
100e28fd4:     	subs	x8, x8, #0x1
100e28fd8:     	str	x8, [x23]
100e28fdc:     	b.ne	0x100e28f60 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x744>
100e28fe0:     	ldr	x8, [x23, #0x8]
100e28fe4:     	ldr	x8, [x8, #0x30]
100e28fe8:     	mov	x0, x23
100e28fec:     	blr	x8
100e28ff0:     	mov	x0, x21
100e28ff4:     	ldr	x8, [x19]
100e28ff8:     	subs	x8, x8, #0x1
100e28ffc:     	str	x8, [x19]
100e29000:     	b.ne	0x100e28e4c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x630>
100e29004:     	ldr	x8, [x19, #0x8]
100e29008:     	ldr	x8, [x8, #0x30]
100e2900c:     	mov	x0, x19
100e29010:     	blr	x8
100e29014:     	mov	x0, x21
100e29018:     	b	0x100e28e4c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x630>
100e2901c:     	cbz	x0, 0x100e29040 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x824>
100e29020:     	ldr	q0, [x20, #0x60]
100e29024:     	str	q0, [sp, #0x40]
100e29028:     	ldr	x8, [x20, #0x70]
100e2902c:     	str	x8, [sp, #0x50]
100e29030:     	stp	xzr, xzr, [x20, #0x68]
100e29034:     	str	xzr, [x20, #0x60]
100e29038:     	mov	w1, #0x4e               ; =78
100e2903c:     	b	0x100e28c28 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x40c>
100e29040:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e29044:     	cbz	x0, 0x100e2909c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x880>
100e29048:     	mov	x1, x0
100e2904c:     	mov	w8, #0x4f               ; =79
100e29050:     	str	w8, [x21, #0x28]
100e29054:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e29058:     	ldr	x2, [x8, #0xf40]
100e2905c:     	mov	x0, x20
100e29060:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e29064:     	cbz	x0, 0x100e2907c <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x860>
100e29068:     	str	x0, [sp, #0x40]
100e2906c:     	add	x1, sp, #0x40
100e29070:     	mov	x0, x20
100e29074:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e29078:     	b	0x100e29094 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x878>
100e2907c:     	ldr	q0, [x20, #0x60]
100e29080:     	str	q0, [sp, #0x40]
100e29084:     	ldr	x8, [x20, #0x70]
100e29088:     	str	x8, [sp, #0x50]
100e2908c:     	stp	xzr, xzr, [x20, #0x68]
100e29090:     	str	xzr, [x20, #0x60]
100e29094:     	mov	w1, #0x4f               ; =79
100e29098:     	b	0x100e28c28 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x40c>
100e2909c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e290a0:     	ldr	x2, [x8, #0xf38]
100e290a4:     	add	x1, sp, #0x40
100e290a8:     	mov	x0, x20
100e290ac:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e290b0:     	b	0x100e29094 <_impl_backend$services$story_document_route_service$$$function__6__safe_file_name+0x878>

0000000100e29440 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text>:
100e29440:     	sub	sp, sp, #0x70
100e29444:     	stp	x26, x25, [sp, #0x20]
100e29448:     	stp	x24, x23, [sp, #0x30]
100e2944c:     	stp	x22, x21, [sp, #0x40]
100e29450:     	stp	x20, x19, [sp, #0x50]
100e29454:     	stp	x29, x30, [sp, #0x60]
100e29458:     	add	x29, sp, #0x60
100e2945c:     	mov	x20, x0
100e29460:     	ldr	x19, [x2]
100e29464:     	adrp	x24, 0x102622000 <__MergedGlobals.111+0x168>
100e29468:     	ldr	x21, [x24, #0xdf0]
100e2946c:     	cbz	x21, 0x100e294ac <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x6c>
100e29470:     	ldr	x8, [x21]
100e29474:     	cmp	x8, #0x2
100e29478:     	b.lt	0x100e29488 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x48>
100e2947c:     	sub	x8, x8, #0x1
100e29480:     	str	x8, [x21]
100e29484:     	b	0x100e294ac <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x6c>
100e29488:     	ldr	x9, [x21, #0x10]
100e2948c:     	cbz	x9, 0x100e294d4 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x94>
100e29490:     	subs	x8, x8, #0x1
100e29494:     	str	x8, [x21]
100e29498:     	b.ne	0x100e294ac <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x6c>
100e2949c:     	ldr	x8, [x21, #0x8]
100e294a0:     	ldr	x8, [x8, #0x30]
100e294a4:     	mov	x0, x21
100e294a8:     	blr	x8
100e294ac:     	adrp	x22, 0x102622000 <__MergedGlobals.111+0x168>
100e294b0:     	add	x22, x22, #0xd68
100e294b4:     	ldr	x1, [x22]
100e294b8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e294bc:     	ldr	x2, [x8, #0xde0]
100e294c0:     	mov	x0, x20
100e294c4:     	mov	w3, #0x8                ; =8
100e294c8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e294cc:     	mov	x21, x0
100e294d0:     	str	x0, [x22, #0x88]
100e294d4:     	ldr	x9, [x20, #0x38]
100e294d8:     	add	x10, x21, #0x58
100e294dc:     	ldr	x8, [x9, #0x8]
100e294e0:     	str	x8, [x21, #0x88]
100e294e4:     	str	x10, [x9, #0x8]
100e294e8:     	cbz	x8, 0x100e29534 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0xf4>
100e294ec:     	ldrb	w9, [x8, #0x45]
100e294f0:     	cmp	w9, #0x1
100e294f4:     	b.eq	0x100e29514 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0xd4>
100e294f8:     	ldr	x9, [x8, #0x38]
100e294fc:     	ldr	x10, [x8, #0x20]
100e29500:     	ldrsw	x11, [x10, #0xa8]
100e29504:     	add	x10, x10, x11, lsl #1
100e29508:     	add	x10, x10, #0xb8
100e2950c:     	cmp	x9, x10
100e29510:     	b.lo	0x100e29534 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0xf4>
100e29514:     	ldr	x9, [x21, #0x80]
100e29518:     	cbz	x9, 0x100e29534 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0xf4>
100e2951c:     	ldr	x8, [x8, #0x28]
100e29520:     	str	x8, [x9, #0x10]
100e29524:     	cbz	x8, 0x100e29534 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0xf4>
100e29528:     	ldr	x9, [x8]
100e2952c:     	add	x9, x9, #0x1
100e29530:     	str	x9, [x8]
100e29534:     	str	wzr, [x21, #0x40]
100e29538:     	ldr	x8, [x21]
100e2953c:     	add	x8, x8, #0x1
100e29540:     	str	x8, [x21]
100e29544:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e29548:     	ldr	x0, [x0, #0x3a0]
100e2954c:     	cmp	x19, x0
100e29550:     	b.eq	0x100e29610 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x1d0>
100e29554:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e29558:     	ldr	x8, [x8, #0x380]
100e2955c:     	cmp	x19, x8
100e29560:     	b.eq	0x100e29604 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x1c4>
100e29564:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e29568:     	ldr	x8, [x8, #0x388]
100e2956c:     	cmp	x19, x8
100e29570:     	b.eq	0x100e29604 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x1c4>
100e29574:     	ldr	x8, [x19, #0x8]
100e29578:     	ldr	x9, [x8, #0x60]
100e2957c:     	cbz	x9, 0x100e295a4 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x164>
100e29580:     	ldr	x9, [x9, #0x48]
100e29584:     	cbz	x9, 0x100e295a4 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x164>
100e29588:     	mov	x0, x19
100e2958c:     	blr	x9
100e29590:     	sxtw	x8, w0
100e29594:     	mov	x0, x19
100e29598:     	cmp	x8, #0x0
100e2959c:     	b.gt	0x100e29610 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x1d0>
100e295a0:     	b	0x100e29600 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x1c0>
100e295a4:     	ldr	x9, [x8, #0x70]
100e295a8:     	cbz	x9, 0x100e295d0 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x190>
100e295ac:     	ldr	x9, [x9]
100e295b0:     	cbz	x9, 0x100e295d0 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x190>
100e295b4:     	mov	x0, x19
100e295b8:     	blr	x9
100e295bc:     	mov	x8, x0
100e295c0:     	mov	x0, x19
100e295c4:     	cmp	x8, #0x0
100e295c8:     	b.gt	0x100e29610 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x1d0>
100e295cc:     	b	0x100e29600 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x1c0>
100e295d0:     	ldr	x8, [x8, #0x68]
100e295d4:     	mov	x0, x19
100e295d8:     	cbz	x8, 0x100e29610 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x1d0>
100e295dc:     	ldr	x8, [x8]
100e295e0:     	mov	x0, x19
100e295e4:     	cbz	x8, 0x100e29610 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x1d0>
100e295e8:     	mov	x0, x19
100e295ec:     	blr	x8
100e295f0:     	mov	x8, x0
100e295f4:     	mov	x0, x19
100e295f8:     	cmp	x8, #0x0
100e295fc:     	b.gt	0x100e29610 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x1d0>
100e29600:     	cbnz	x8, 0x100e29834 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x3f4>
100e29604:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e29608:     	add	x8, x8, #0xf78
100e2960c:     	ldr	x0, [x8, #0x48]
100e29610:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e29614:     	cbz	x0, 0x100e29834 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x3f4>
100e29618:     	mov	x23, x0
100e2961c:     	adrp	x25, 0x102622000 <__MergedGlobals.111+0x168>
100e29620:     	ldr	x2, [x25, #0xf18]
100e29624:     	mov	x0, x20
100e29628:     	mov	x1, x23
100e2962c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e29630:     	mov	x22, x0
100e29634:     	ldr	x8, [x23]
100e29638:     	subs	x8, x8, #0x1
100e2963c:     	str	x8, [x23]
100e29640:     	b.eq	0x100e2964c <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x20c>
100e29644:     	cbnz	x22, 0x100e29660 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x220>
100e29648:     	b	0x100e29834 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x3f4>
100e2964c:     	ldr	x8, [x23, #0x8]
100e29650:     	ldr	x8, [x8, #0x30]
100e29654:     	mov	x0, x23
100e29658:     	blr	x8
100e2965c:     	cbz	x22, 0x100e29834 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x3f4>
100e29660:     	mov	w8, #0x54               ; =84
100e29664:     	str	w8, [x21, #0x28]
100e29668:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2966c:     	ldr	x2, [x8, #0xf50]
100e29670:     	mov	x0, x20
100e29674:     	mov	x1, x22
100e29678:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e2967c:     	mov	x23, x0
100e29680:     	ldr	x8, [x22]
100e29684:     	subs	x8, x8, #0x1
100e29688:     	str	x8, [x22]
100e2968c:     	b.eq	0x100e29698 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x258>
100e29690:     	cbnz	x23, 0x100e296ac <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x26c>
100e29694:     	b	0x100e29834 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x3f4>
100e29698:     	ldr	x8, [x22, #0x8]
100e2969c:     	ldr	x8, [x8, #0x30]
100e296a0:     	mov	x0, x22
100e296a4:     	blr	x8
100e296a8:     	cbz	x23, 0x100e29834 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x3f4>
100e296ac:     	ldr	x2, [x25, #0xf18]
100e296b0:     	mov	x0, x20
100e296b4:     	mov	x1, x23
100e296b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e296bc:     	mov	x22, x0
100e296c0:     	ldr	x8, [x23]
100e296c4:     	subs	x8, x8, #0x1
100e296c8:     	str	x8, [x23]
100e296cc:     	b.eq	0x100e296d8 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x298>
100e296d0:     	cbnz	x22, 0x100e296ec <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x2ac>
100e296d4:     	b	0x100e29834 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x3f4>
100e296d8:     	ldr	x8, [x23, #0x8]
100e296dc:     	ldr	x8, [x8, #0x30]
100e296e0:     	mov	x0, x23
100e296e4:     	blr	x8
100e296e8:     	cbz	x22, 0x100e29834 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x3f4>
100e296ec:     	mov	w8, #0x54               ; =84
100e296f0:     	str	w8, [x21, #0x28]
100e296f4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e296f8:     	ldr	x2, [x8, #0xf58]
100e296fc:     	mov	x0, x20
100e29700:     	mov	x1, x22
100e29704:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e29708:     	mov	x23, x0
100e2970c:     	ldr	x8, [x22]
100e29710:     	subs	x8, x8, #0x1
100e29714:     	str	x8, [x22]
100e29718:     	b.eq	0x100e29724 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x2e4>
100e2971c:     	cbnz	x23, 0x100e29738 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x2f8>
100e29720:     	b	0x100e29834 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x3f4>
100e29724:     	ldr	x8, [x22, #0x8]
100e29728:     	ldr	x8, [x8, #0x30]
100e2972c:     	mov	x0, x22
100e29730:     	blr	x8
100e29734:     	cbz	x23, 0x100e29834 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x3f4>
100e29738:     	ldr	x2, [x25, #0xf18]
100e2973c:     	mov	x0, x20
100e29740:     	mov	x1, x23
100e29744:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e29748:     	mov	x22, x0
100e2974c:     	ldr	x8, [x23]
100e29750:     	subs	x8, x8, #0x1
100e29754:     	str	x8, [x23]
100e29758:     	b.ne	0x100e2976c <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x32c>
100e2975c:     	ldr	x8, [x23, #0x8]
100e29760:     	ldr	x8, [x8, #0x30]
100e29764:     	mov	x0, x23
100e29768:     	blr	x8
100e2976c:     	cbz	x22, 0x100e29834 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x3f4>
100e29770:     	mov	w8, #0x54               ; =84
100e29774:     	str	w8, [x21, #0x28]
100e29778:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2977c:     	ldr	x2, [x8, #0xf60]
100e29780:     	mov	x0, x20
100e29784:     	mov	x1, x22
100e29788:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e2978c:     	ldr	x8, [x22]
100e29790:     	subs	x8, x8, #0x1
100e29794:     	str	x8, [x22]
100e29798:     	b.ne	0x100e297b4 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x374>
100e2979c:     	ldr	x8, [x22, #0x8]
100e297a0:     	ldr	x8, [x8, #0x30]
100e297a4:     	mov	x23, x0
100e297a8:     	mov	x0, x22
100e297ac:     	blr	x8
100e297b0:     	mov	x0, x23
100e297b4:     	cbz	x0, 0x100e29834 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x3f4>
100e297b8:     	ldr	x8, [x20, #0x38]
100e297bc:     	ldr	x9, [x8, #0x8]
100e297c0:     	ldp	x20, x9, [x9, #0x28]
100e297c4:     	str	x9, [x8, #0x8]
100e297c8:     	mov	w8, #-0x1               ; =-1
100e297cc:     	str	w8, [x20, #0x40]
100e297d0:     	ldr	x8, [x20, #0x10]
100e297d4:     	cbz	x8, 0x100e29804 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x3c4>
100e297d8:     	str	xzr, [x20, #0x10]
100e297dc:     	ldr	x9, [x8]
100e297e0:     	subs	x9, x9, #0x1
100e297e4:     	str	x9, [x8]
100e297e8:     	b.ne	0x100e29804 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x3c4>
100e297ec:     	ldr	x9, [x8, #0x8]
100e297f0:     	ldr	x9, [x9, #0x30]
100e297f4:     	mov	x21, x0
100e297f8:     	mov	x0, x8
100e297fc:     	blr	x9
100e29800:     	mov	x0, x21
100e29804:     	ldr	x8, [x20]
100e29808:     	subs	x8, x8, #0x1
100e2980c:     	str	x8, [x20]
100e29810:     	b.ne	0x100e2982c <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x3ec>
100e29814:     	ldr	x8, [x20, #0x8]
100e29818:     	ldr	x8, [x8, #0x30]
100e2981c:     	mov	x21, x0
100e29820:     	mov	x0, x20
100e29824:     	blr	x8
100e29828:     	mov	x0, x21
100e2982c:     	str	xzr, [x20, #0x88]
100e29830:     	b	0x100e29a04 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x5c4>
100e29834:     	ldr	q0, [x20, #0x60]
100e29838:     	str	q0, [sp, #0x10]
100e2983c:     	ldr	x23, [x20, #0x70]
100e29840:     	stp	xzr, xzr, [x20, #0x68]
100e29844:     	str	xzr, [x20, #0x60]
100e29848:     	cbz	x23, 0x100e29888 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x448>
100e2984c:     	ldr	x8, [x23, #0x18]
100e29850:     	cmp	x8, x21
100e29854:     	b.eq	0x100e2989c <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x45c>
100e29858:     	mov	x0, x21
100e2985c:     	mov	w1, #0x54               ; =84
100e29860:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e29864:     	mov	x22, x0
100e29868:     	str	x23, [x0, #0x10]
100e2986c:     	ldr	x8, [x23]
100e29870:     	cbnz	x8, 0x100e298a0 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x460>
100e29874:     	ldr	x8, [x23, #0x8]
100e29878:     	ldr	x8, [x8, #0x30]
100e2987c:     	mov	x0, x23
100e29880:     	blr	x8
100e29884:     	b	0x100e298a0 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x460>
100e29888:     	mov	x0, x21
100e2988c:     	mov	w1, #0x54               ; =84
100e29890:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e29894:     	mov	x22, x0
100e29898:     	b	0x100e298a0 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x460>
100e2989c:     	mov	x22, x23
100e298a0:     	str	x19, [sp]
100e298a4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e298a8:     	add	x1, x1, #0xb26
100e298ac:     	mov	x0, x21
100e298b0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e298b4:     	ldr	x0, [x24, #0xdf0]
100e298b8:     	cmp	x21, x0
100e298bc:     	b.ne	0x100e298e0 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x4a0>
100e298c0:     	ldr	x8, [x0]
100e298c4:     	subs	x8, x8, #0x1
100e298c8:     	str	x8, [x0]
100e298cc:     	b.ne	0x100e298dc <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x49c>
100e298d0:     	ldr	x8, [x0, #0x8]
100e298d4:     	ldr	x8, [x8, #0x30]
100e298d8:     	blr	x8
100e298dc:     	str	xzr, [x24, #0xdf0]
100e298e0:     	ldr	x8, [x20, #0x38]
100e298e4:     	ldr	x9, [x8, #0x8]
100e298e8:     	ldp	x21, x9, [x9, #0x28]
100e298ec:     	str	x9, [x8, #0x8]
100e298f0:     	mov	w8, #-0x1               ; =-1
100e298f4:     	str	w8, [x21, #0x40]
100e298f8:     	ldr	x0, [x21, #0x10]
100e298fc:     	cbz	x0, 0x100e29914 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x4d4>
100e29900:     	str	xzr, [x21, #0x10]
100e29904:     	ldr	x8, [x0]
100e29908:     	subs	x8, x8, #0x1
100e2990c:     	str	x8, [x0]
100e29910:     	b.eq	0x100e29954 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x514>
100e29914:     	ldr	x8, [x21]
100e29918:     	subs	x8, x8, #0x1
100e2991c:     	str	x8, [x21]
100e29920:     	b.eq	0x100e29970 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x530>
100e29924:     	str	xzr, [x21, #0x88]
100e29928:     	ldr	x8, [x19]
100e2992c:     	subs	x8, x8, #0x1
100e29930:     	str	x8, [x19]
100e29934:     	b.eq	0x100e29994 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x554>
100e29938:     	ldp	x0, x21, [x20, #0x60]
100e2993c:     	ldr	x19, [x20, #0x70]
100e29940:     	ldr	q0, [sp, #0x10]
100e29944:     	str	q0, [x20, #0x60]
100e29948:     	str	x22, [x20, #0x70]
100e2994c:     	cbnz	x0, 0x100e299bc <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x57c>
100e29950:     	b	0x100e299d8 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x598>
100e29954:     	ldr	x8, [x0, #0x8]
100e29958:     	ldr	x8, [x8, #0x30]
100e2995c:     	blr	x8
100e29960:     	ldr	x8, [x21]
100e29964:     	subs	x8, x8, #0x1
100e29968:     	str	x8, [x21]
100e2996c:     	b.ne	0x100e29924 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x4e4>
100e29970:     	ldr	x8, [x21, #0x8]
100e29974:     	ldr	x8, [x8, #0x30]
100e29978:     	mov	x0, x21
100e2997c:     	blr	x8
100e29980:     	str	xzr, [x21, #0x88]
100e29984:     	ldr	x8, [x19]
100e29988:     	subs	x8, x8, #0x1
100e2998c:     	str	x8, [x19]
100e29990:     	b.ne	0x100e29938 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x4f8>
100e29994:     	ldr	x8, [x19, #0x8]
100e29998:     	ldr	x8, [x8, #0x30]
100e2999c:     	mov	x0, x19
100e299a0:     	blr	x8
100e299a4:     	ldp	x0, x21, [x20, #0x60]
100e299a8:     	ldr	x19, [x20, #0x70]
100e299ac:     	ldr	q0, [sp, #0x10]
100e299b0:     	str	q0, [x20, #0x60]
100e299b4:     	str	x22, [x20, #0x70]
100e299b8:     	cbz	x0, 0x100e299d8 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x598>
100e299bc:     	ldr	x8, [x0]
100e299c0:     	subs	x8, x8, #0x1
100e299c4:     	str	x8, [x0]
100e299c8:     	b.ne	0x100e299d8 <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x598>
100e299cc:     	ldr	x8, [x0, #0x8]
100e299d0:     	ldr	x8, [x8, #0x30]
100e299d4:     	blr	x8
100e299d8:     	cbz	x21, 0x100e299fc <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x5bc>
100e299dc:     	ldr	x8, [x21]
100e299e0:     	subs	x8, x8, #0x1
100e299e4:     	str	x8, [x21]
100e299e8:     	b.ne	0x100e299fc <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x5bc>
100e299ec:     	ldr	x8, [x21, #0x8]
100e299f0:     	ldr	x8, [x8, #0x30]
100e299f4:     	mov	x0, x21
100e299f8:     	blr	x8
100e299fc:     	mov	x0, #0x0                ; =0
100e29a00:     	cbz	x19, 0x100e29a2c <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x5ec>
100e29a04:     	ldr	x8, [x19]
100e29a08:     	subs	x8, x8, #0x1
100e29a0c:     	str	x8, [x19]
100e29a10:     	b.ne	0x100e29a2c <_impl_backend$services$story_document_route_service$$$function__7__normalize_text+0x5ec>
100e29a14:     	ldr	x8, [x19, #0x8]
100e29a18:     	ldr	x8, [x8, #0x30]
100e29a1c:     	mov	x20, x0
100e29a20:     	mov	x0, x19
100e29a24:     	blr	x8
100e29a28:     	mov	x0, x20
100e29a2c:     	ldp	x29, x30, [sp, #0x60]
100e29a30:     	ldp	x20, x19, [sp, #0x50]
100e29a34:     	ldp	x22, x21, [sp, #0x40]
100e29a38:     	ldp	x24, x23, [sp, #0x30]
100e29a3c:     	ldp	x26, x25, [sp, #0x20]
100e29a40:     	add	sp, sp, #0x70
100e29a44:     	ret

0000000100e29a48 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text>:
100e29a48:     	sub	sp, sp, #0xd0
100e29a4c:     	stp	x28, x27, [sp, #0x70]
100e29a50:     	stp	x26, x25, [sp, #0x80]
100e29a54:     	stp	x24, x23, [sp, #0x90]
100e29a58:     	stp	x22, x21, [sp, #0xa0]
100e29a5c:     	stp	x20, x19, [sp, #0xb0]
100e29a60:     	stp	x29, x30, [sp, #0xc0]
100e29a64:     	add	x29, sp, #0xc0
100e29a68:     	mov	x22, x0
100e29a6c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e29a70:     	ldr	x8, [x8, #0x10]
100e29a74:     	ldr	x8, [x8]
100e29a78:     	stur	x8, [x29, #-0x58]
100e29a7c:     	ldp	x21, x20, [x2]
100e29a80:     	ldr	x19, [x2, #0x10]
100e29a84:     	stp	xzr, xzr, [sp, #0x30]
100e29a88:     	str	xzr, [sp, #0x40]
100e29a8c:     	adrp	x28, 0x102622000 <__MergedGlobals.111+0x168>
100e29a90:     	ldr	x24, [x28, #0xdf8]
100e29a94:     	cbz	x24, 0x100e29ad4 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x8c>
100e29a98:     	ldr	x8, [x24]
100e29a9c:     	cmp	x8, #0x2
100e29aa0:     	b.lt	0x100e29ab0 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x68>
100e29aa4:     	sub	x8, x8, #0x1
100e29aa8:     	str	x8, [x24]
100e29aac:     	b	0x100e29ad4 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x8c>
100e29ab0:     	ldr	x9, [x24, #0x10]
100e29ab4:     	cbz	x9, 0x100e29afc <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0xb4>
100e29ab8:     	subs	x8, x8, #0x1
100e29abc:     	str	x8, [x24]
100e29ac0:     	b.ne	0x100e29ad4 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x8c>
100e29ac4:     	ldr	x8, [x24, #0x8]
100e29ac8:     	ldr	x8, [x8, #0x30]
100e29acc:     	mov	x0, x24
100e29ad0:     	blr	x8
100e29ad4:     	adrp	x23, 0x102622000 <__MergedGlobals.111+0x168>
100e29ad8:     	add	x23, x23, #0xd40
100e29adc:     	ldr	x1, [x23]
100e29ae0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e29ae4:     	ldr	x2, [x8, #0xde0]
100e29ae8:     	mov	x0, x22
100e29aec:     	mov	w3, #0x20               ; =32
100e29af0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e29af4:     	mov	x24, x0
100e29af8:     	str	x0, [x23, #0xb8]
100e29afc:     	ldr	x9, [x22, #0x38]
100e29b00:     	add	x10, x24, #0x58
100e29b04:     	ldr	x8, [x9, #0x8]
100e29b08:     	str	x8, [x24, #0x88]
100e29b0c:     	str	x10, [x9, #0x8]
100e29b10:     	cbz	x8, 0x100e29b5c <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x114>
100e29b14:     	ldrb	w9, [x8, #0x45]
100e29b18:     	cmp	w9, #0x1
100e29b1c:     	b.eq	0x100e29b3c <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0xf4>
100e29b20:     	ldr	x9, [x8, #0x38]
100e29b24:     	ldr	x10, [x8, #0x20]
100e29b28:     	ldrsw	x11, [x10, #0xa8]
100e29b2c:     	add	x10, x10, x11, lsl #1
100e29b30:     	add	x10, x10, #0xb8
100e29b34:     	cmp	x9, x10
100e29b38:     	b.lo	0x100e29b5c <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x114>
100e29b3c:     	ldr	x9, [x24, #0x80]
100e29b40:     	cbz	x9, 0x100e29b5c <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x114>
100e29b44:     	ldr	x8, [x8, #0x28]
100e29b48:     	str	x8, [x9, #0x10]
100e29b4c:     	cbz	x8, 0x100e29b5c <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x114>
100e29b50:     	ldr	x9, [x8]
100e29b54:     	add	x9, x9, #0x1
100e29b58:     	str	x9, [x8]
100e29b5c:     	str	wzr, [x24, #0x40]
100e29b60:     	ldr	x8, [x24]
100e29b64:     	add	x8, x8, #0x1
100e29b68:     	str	x8, [x24]
100e29b6c:     	mov	w8, #0x57               ; =87
100e29b70:     	str	w8, [x24, #0x28]
100e29b74:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e29b78:     	ldr	x2, [x8, #0xf68]
100e29b7c:     	mov	x0, x22
100e29b80:     	mov	x1, x21
100e29b84:     	mov	x3, x20
100e29b88:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e29b8c:     	mov	x23, x0
100e29b90:     	cbz	x0, 0x100e29c08 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x1c0>
100e29b94:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e29b98:     	ldr	x2, [x8, #0xf28]
100e29b9c:     	mov	x0, x22
100e29ba0:     	mov	x1, x23
100e29ba4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e29ba8:     	mov	x25, x0
100e29bac:     	ldr	x8, [x23]
100e29bb0:     	subs	x8, x8, #0x1
100e29bb4:     	str	x8, [x23]
100e29bb8:     	b.eq	0x100e29bf0 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x1a8>
100e29bbc:     	cbz	x25, 0x100e29c04 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x1bc>
100e29bc0:     	mov	w8, #0x57               ; =87
100e29bc4:     	str	w8, [x24, #0x28]
100e29bc8:     	mov	x0, x22
100e29bcc:     	mov	x1, x25
100e29bd0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e29bd4:     	mov	x23, x0
100e29bd8:     	ldr	x8, [x25]
100e29bdc:     	subs	x8, x8, #0x1
100e29be0:     	str	x8, [x25]
100e29be4:     	b.eq	0x100e29ee4 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x49c>
100e29be8:     	cbnz	x23, 0x100e29ef8 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x4b0>
100e29bec:     	b	0x100e29c08 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x1c0>
100e29bf0:     	ldr	x8, [x23, #0x8]
100e29bf4:     	ldr	x8, [x8, #0x30]
100e29bf8:     	mov	x0, x23
100e29bfc:     	blr	x8
100e29c00:     	cbnz	x25, 0x100e29bc0 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x178>
100e29c04:     	mov	x23, #0x0               ; =0
100e29c08:     	ldr	q0, [x22, #0x60]
100e29c0c:     	str	q0, [sp, #0x30]
100e29c10:     	ldr	x8, [x22, #0x70]
100e29c14:     	str	x8, [sp, #0x40]
100e29c18:     	stp	xzr, xzr, [x22, #0x68]
100e29c1c:     	str	xzr, [x22, #0x60]
100e29c20:     	mov	w1, #0x57               ; =87
100e29c24:     	ldr	x25, [sp, #0x40]
100e29c28:     	cbz	x25, 0x100e29c5c <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x214>
100e29c2c:     	ldr	x8, [x25, #0x18]
100e29c30:     	cmp	x8, x24
100e29c34:     	b.eq	0x100e29c98 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x250>
100e29c38:     	mov	x0, x24
100e29c3c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e29c40:     	str	x25, [x0, #0x10]
100e29c44:     	ldr	x8, [x25]
100e29c48:     	add	x8, x8, #0x1
100e29c4c:     	str	x8, [x25]
100e29c50:     	ldr	x8, [sp, #0x40]
100e29c54:     	cbnz	x8, 0x100e29c6c <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x224>
100e29c58:     	b	0x100e29c94 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x24c>
100e29c5c:     	mov	x0, x24
100e29c60:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e29c64:     	ldr	x8, [sp, #0x40]
100e29c68:     	cbz	x8, 0x100e29c94 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x24c>
100e29c6c:     	ldr	x9, [x8]
100e29c70:     	subs	x9, x9, #0x1
100e29c74:     	str	x9, [x8]
100e29c78:     	b.ne	0x100e29c94 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x24c>
100e29c7c:     	ldr	x9, [x8, #0x8]
100e29c80:     	ldr	x9, [x9, #0x30]
100e29c84:     	mov	x25, x0
100e29c88:     	mov	x0, x8
100e29c8c:     	blr	x9
100e29c90:     	mov	x0, x25
100e29c94:     	str	x0, [sp, #0x40]
100e29c98:     	stp	x19, x23, [sp, #0x10]
100e29c9c:     	stp	x21, x20, [sp]
100e29ca0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e29ca4:     	add	x1, x1, #0xc2b
100e29ca8:     	mov	x0, x24
100e29cac:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e29cb0:     	ldr	x0, [x28, #0xdf8]
100e29cb4:     	cmp	x24, x0
100e29cb8:     	b.ne	0x100e29cdc <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x294>
100e29cbc:     	ldr	x8, [x0]
100e29cc0:     	subs	x8, x8, #0x1
100e29cc4:     	str	x8, [x0]
100e29cc8:     	b.ne	0x100e29cd8 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x290>
100e29ccc:     	ldr	x8, [x0, #0x8]
100e29cd0:     	ldr	x8, [x8, #0x30]
100e29cd4:     	blr	x8
100e29cd8:     	str	xzr, [x28, #0xdf8]
100e29cdc:     	ldr	x8, [x22, #0x38]
100e29ce0:     	ldr	x9, [x8, #0x8]
100e29ce4:     	ldp	x24, x9, [x9, #0x28]
100e29ce8:     	str	x9, [x8, #0x8]
100e29cec:     	mov	w8, #-0x1               ; =-1
100e29cf0:     	str	w8, [x24, #0x40]
100e29cf4:     	ldr	x0, [x24, #0x10]
100e29cf8:     	cbz	x0, 0x100e29d10 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x2c8>
100e29cfc:     	str	xzr, [x24, #0x10]
100e29d00:     	ldr	x8, [x0]
100e29d04:     	subs	x8, x8, #0x1
100e29d08:     	str	x8, [x0]
100e29d0c:     	b.eq	0x100e29ec4 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x47c>
100e29d10:     	ldr	x8, [x24]
100e29d14:     	subs	x8, x8, #0x1
100e29d18:     	str	x8, [x24]
100e29d1c:     	b.ne	0x100e29d30 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x2e8>
100e29d20:     	ldr	x8, [x24, #0x8]
100e29d24:     	ldr	x8, [x8, #0x30]
100e29d28:     	mov	x0, x24
100e29d2c:     	blr	x8
100e29d30:     	str	xzr, [x24, #0x88]
100e29d34:     	ldr	q0, [sp, #0x30]
100e29d38:     	str	q0, [sp, #0x50]
100e29d3c:     	ldr	x8, [sp, #0x40]
100e29d40:     	str	x8, [sp, #0x60]
100e29d44:     	stp	xzr, xzr, [sp, #0x30]
100e29d48:     	str	xzr, [sp, #0x40]
100e29d4c:     	cbz	x23, 0x100e29d70 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x328>
100e29d50:     	ldr	x8, [x23]
100e29d54:     	subs	x8, x8, #0x1
100e29d58:     	str	x8, [x23]
100e29d5c:     	b.ne	0x100e29d70 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x328>
100e29d60:     	ldr	x8, [x23, #0x8]
100e29d64:     	ldr	x8, [x8, #0x30]
100e29d68:     	mov	x0, x23
100e29d6c:     	blr	x8
100e29d70:     	ldr	q0, [sp, #0x50]
100e29d74:     	str	q0, [sp, #0x30]
100e29d78:     	ldr	x8, [sp, #0x60]
100e29d7c:     	str	x8, [sp, #0x40]
100e29d80:     	ldr	x8, [x21]
100e29d84:     	subs	x8, x8, #0x1
100e29d88:     	str	x8, [x21]
100e29d8c:     	b.eq	0x100e29e70 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x428>
100e29d90:     	ldr	x8, [x20]
100e29d94:     	subs	x8, x8, #0x1
100e29d98:     	str	x8, [x20]
100e29d9c:     	b.eq	0x100e29e90 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x448>
100e29da0:     	ldr	x8, [x19]
100e29da4:     	subs	x8, x8, #0x1
100e29da8:     	str	x8, [x19]
100e29dac:     	b.eq	0x100e29eb0 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x468>
100e29db0:     	ldr	x8, [sp, #0x40]
100e29db4:     	ldp	x0, x20, [x22, #0x60]
100e29db8:     	ldr	x19, [x22, #0x70]
100e29dbc:     	ldr	q0, [sp, #0x30]
100e29dc0:     	str	q0, [x22, #0x60]
100e29dc4:     	str	x8, [x22, #0x70]
100e29dc8:     	cbz	x0, 0x100e29de8 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x3a0>
100e29dcc:     	ldr	x8, [x0]
100e29dd0:     	subs	x8, x8, #0x1
100e29dd4:     	str	x8, [x0]
100e29dd8:     	b.ne	0x100e29de8 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x3a0>
100e29ddc:     	ldr	x8, [x0, #0x8]
100e29de0:     	ldr	x8, [x8, #0x30]
100e29de4:     	blr	x8
100e29de8:     	cbz	x20, 0x100e29e0c <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x3c4>
100e29dec:     	ldr	x8, [x20]
100e29df0:     	subs	x8, x8, #0x1
100e29df4:     	str	x8, [x20]
100e29df8:     	b.ne	0x100e29e0c <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x3c4>
100e29dfc:     	ldr	x8, [x20, #0x8]
100e29e00:     	ldr	x8, [x8, #0x30]
100e29e04:     	mov	x0, x20
100e29e08:     	blr	x8
100e29e0c:     	cbz	x19, 0x100e29e30 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x3e8>
100e29e10:     	ldr	x8, [x19]
100e29e14:     	subs	x8, x8, #0x1
100e29e18:     	str	x8, [x19]
100e29e1c:     	b.ne	0x100e29e30 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x3e8>
100e29e20:     	ldr	x8, [x19, #0x8]
100e29e24:     	ldr	x8, [x8, #0x30]
100e29e28:     	mov	x0, x19
100e29e2c:     	blr	x8
100e29e30:     	mov	x23, #0x0               ; =0
100e29e34:     	ldur	x8, [x29, #-0x58]
100e29e38:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e29e3c:     	ldr	x9, [x9, #0x10]
100e29e40:     	ldr	x9, [x9]
100e29e44:     	cmp	x9, x8
100e29e48:     	b.ne	0x100e2a420 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x9d8>
100e29e4c:     	mov	x0, x23
100e29e50:     	ldp	x29, x30, [sp, #0xc0]
100e29e54:     	ldp	x20, x19, [sp, #0xb0]
100e29e58:     	ldp	x22, x21, [sp, #0xa0]
100e29e5c:     	ldp	x24, x23, [sp, #0x90]
100e29e60:     	ldp	x26, x25, [sp, #0x80]
100e29e64:     	ldp	x28, x27, [sp, #0x70]
100e29e68:     	add	sp, sp, #0xd0
100e29e6c:     	ret
100e29e70:     	ldr	x8, [x21, #0x8]
100e29e74:     	ldr	x8, [x8, #0x30]
100e29e78:     	mov	x0, x21
100e29e7c:     	blr	x8
100e29e80:     	ldr	x8, [x20]
100e29e84:     	subs	x8, x8, #0x1
100e29e88:     	str	x8, [x20]
100e29e8c:     	b.ne	0x100e29da0 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x358>
100e29e90:     	ldr	x8, [x20, #0x8]
100e29e94:     	ldr	x8, [x8, #0x30]
100e29e98:     	mov	x0, x20
100e29e9c:     	blr	x8
100e29ea0:     	ldr	x8, [x19]
100e29ea4:     	subs	x8, x8, #0x1
100e29ea8:     	str	x8, [x19]
100e29eac:     	b.ne	0x100e29db0 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x368>
100e29eb0:     	ldr	x8, [x19, #0x8]
100e29eb4:     	ldr	x8, [x8, #0x30]
100e29eb8:     	mov	x0, x19
100e29ebc:     	blr	x8
100e29ec0:     	b	0x100e29db0 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x368>
100e29ec4:     	ldr	x8, [x0, #0x8]
100e29ec8:     	ldr	x8, [x8, #0x30]
100e29ecc:     	blr	x8
100e29ed0:     	ldr	x8, [x24]
100e29ed4:     	subs	x8, x8, #0x1
100e29ed8:     	str	x8, [x24]
100e29edc:     	b.ne	0x100e29d30 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x2e8>
100e29ee0:     	b	0x100e29d20 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x2d8>
100e29ee4:     	ldr	x8, [x25, #0x8]
100e29ee8:     	ldr	x8, [x8, #0x30]
100e29eec:     	mov	x0, x25
100e29ef0:     	blr	x8
100e29ef4:     	cbz	x23, 0x100e29c08 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x1c0>
100e29ef8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e29efc:     	ldr	x8, [x8, #0x3a0]
100e29f00:     	cmp	x23, x8
100e29f04:     	b.eq	0x100e29f88 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x540>
100e29f08:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e29f0c:     	ldr	x8, [x8, #0x380]
100e29f10:     	cmp	x23, x8
100e29f14:     	b.eq	0x100e2a06c <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x624>
100e29f18:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e29f1c:     	ldr	x8, [x8, #0x388]
100e29f20:     	cmp	x23, x8
100e29f24:     	b.eq	0x100e2a06c <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x624>
100e29f28:     	ldr	x8, [x23, #0x8]
100e29f2c:     	ldr	x9, [x8, #0x60]
100e29f30:     	cbz	x9, 0x100e29f4c <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x504>
100e29f34:     	ldr	x9, [x9, #0x48]
100e29f38:     	cbz	x9, 0x100e29f4c <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x504>
100e29f3c:     	mov	x0, x23
100e29f40:     	blr	x9
100e29f44:     	sxtw	x0, w0
100e29f48:     	b	0x100e29f80 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x538>
100e29f4c:     	ldr	x9, [x8, #0x70]
100e29f50:     	cbz	x9, 0x100e29f68 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x520>
100e29f54:     	ldr	x9, [x9]
100e29f58:     	cbz	x9, 0x100e29f68 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x520>
100e29f5c:     	mov	x0, x23
100e29f60:     	blr	x9
100e29f64:     	b	0x100e29f80 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x538>
100e29f68:     	ldr	x8, [x8, #0x68]
100e29f6c:     	cbz	x8, 0x100e29f88 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x540>
100e29f70:     	ldr	x8, [x8]
100e29f74:     	cbz	x8, 0x100e29f88 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x540>
100e29f78:     	mov	x0, x23
100e29f7c:     	blr	x8
100e29f80:     	cmp	x0, #0x0
100e29f84:     	b.le	0x100e2a048 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x600>
100e29f88:     	mov	x0, x22
100e29f8c:     	mov	x1, x23
100e29f90:     	bl	0x10256fa2c <_BUILTIN_LEN>
100e29f94:     	cbz	x0, 0x100e29ff8 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x5b0>
100e29f98:     	mov	x25, x0
100e29f9c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e29fa0:     	ldr	x2, [x8, #0xeb0]
100e29fa4:     	mov	x0, x22
100e29fa8:     	mov	x1, x21
100e29fac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e29fb0:     	cbz	x0, 0x100e2a018 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x5d0>
100e29fb4:     	mov	x26, x0
100e29fb8:     	mov	x0, x25
100e29fbc:     	mov	x1, x26
100e29fc0:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
100e29fc4:     	mov	x27, x0
100e29fc8:     	ldr	x8, [x25]
100e29fcc:     	subs	x8, x8, #0x1
100e29fd0:     	str	x8, [x25]
100e29fd4:     	b.eq	0x100e2a0d0 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x688>
100e29fd8:     	ldr	x8, [x26]
100e29fdc:     	subs	x8, x8, #0x1
100e29fe0:     	str	x8, [x26]
100e29fe4:     	b.eq	0x100e2a0f0 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x6a8>
100e29fe8:     	cmp	w27, #0x1
100e29fec:     	b.eq	0x100e2a108 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x6c0>
100e29ff0:     	cmn	w27, #0x1
100e29ff4:     	b.ne	0x100e2a24c <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x804>
100e29ff8:     	ldr	q0, [x22, #0x60]
100e29ffc:     	str	q0, [sp, #0x30]
100e2a000:     	ldr	x8, [x22, #0x70]
100e2a004:     	str	x8, [sp, #0x40]
100e2a008:     	stp	xzr, xzr, [x22, #0x68]
100e2a00c:     	str	xzr, [x22, #0x60]
100e2a010:     	mov	w1, #0x5a               ; =90
100e2a014:     	b	0x100e29c24 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x1dc>
100e2a018:     	ldr	q0, [x22, #0x60]
100e2a01c:     	str	q0, [sp, #0x30]
100e2a020:     	ldr	x8, [x22, #0x70]
100e2a024:     	str	x8, [sp, #0x40]
100e2a028:     	stp	xzr, xzr, [x22, #0x68]
100e2a02c:     	str	xzr, [x22, #0x60]
100e2a030:     	ldr	x8, [x25]
100e2a034:     	subs	x8, x8, #0x1
100e2a038:     	str	x8, [x25]
100e2a03c:     	b.eq	0x100e2a2dc <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x894>
100e2a040:     	mov	w1, #0x5a               ; =90
100e2a044:     	b	0x100e29c24 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x1dc>
100e2a048:     	cbz	x0, 0x100e2a06c <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x624>
100e2a04c:     	ldr	q0, [x22, #0x60]
100e2a050:     	str	q0, [sp, #0x30]
100e2a054:     	ldr	x8, [x22, #0x70]
100e2a058:     	str	x8, [sp, #0x40]
100e2a05c:     	stp	xzr, xzr, [x22, #0x68]
100e2a060:     	str	xzr, [x22, #0x60]
100e2a064:     	mov	w1, #0x58               ; =88
100e2a068:     	b	0x100e29c24 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x1dc>
100e2a06c:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e2a070:     	cbz	x0, 0x100e2a3ec <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x9a4>
100e2a074:     	mov	x1, x0
100e2a078:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2a07c:     	ldr	x8, [x8, #0xf70]
100e2a080:     	mov	w9, #0x59               ; =89
100e2a084:     	str	w9, [x24, #0x28]
100e2a088:     	stp	x8, x19, [sp, #0x50]
100e2a08c:     	add	x2, sp, #0x50
100e2a090:     	mov	x0, x22
100e2a094:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e2a098:     	cbz	x0, 0x100e2a0b0 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x668>
100e2a09c:     	str	x0, [sp, #0x30]
100e2a0a0:     	add	x1, sp, #0x30
100e2a0a4:     	mov	x0, x22
100e2a0a8:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e2a0ac:     	b	0x100e2a0c8 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x680>
100e2a0b0:     	ldr	q0, [x22, #0x60]
100e2a0b4:     	str	q0, [sp, #0x30]
100e2a0b8:     	ldr	x8, [x22, #0x70]
100e2a0bc:     	str	x8, [sp, #0x40]
100e2a0c0:     	stp	xzr, xzr, [x22, #0x68]
100e2a0c4:     	str	xzr, [x22, #0x60]
100e2a0c8:     	mov	w1, #0x59               ; =89
100e2a0cc:     	b	0x100e29c24 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x1dc>
100e2a0d0:     	ldr	x8, [x25, #0x8]
100e2a0d4:     	ldr	x8, [x8, #0x30]
100e2a0d8:     	mov	x0, x25
100e2a0dc:     	blr	x8
100e2a0e0:     	ldr	x8, [x26]
100e2a0e4:     	subs	x8, x8, #0x1
100e2a0e8:     	str	x8, [x26]
100e2a0ec:     	b.ne	0x100e29fe8 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x5a0>
100e2a0f0:     	ldr	x8, [x26, #0x8]
100e2a0f4:     	ldr	x8, [x8, #0x30]
100e2a0f8:     	mov	x0, x26
100e2a0fc:     	blr	x8
100e2a100:     	cmp	w27, #0x1
100e2a104:     	b.ne	0x100e29ff0 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x5a8>
100e2a108:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e2a10c:     	str	x0, [sp, #0x28]
100e2a110:     	cbz	x0, 0x100e2a404 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x9bc>
100e2a114:     	adrp	x25, 0x102622000 <__MergedGlobals.111+0x168>
100e2a118:     	add	x25, x25, #0xeb0
100e2a11c:     	ldp	x8, x27, [x25, #0xc8]
100e2a120:     	str	x8, [sp, #0x20]
100e2a124:     	mov	x0, x22
100e2a128:     	mov	w1, #0x3                ; =3
100e2a12c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e2a130:     	mov	x26, x0
100e2a134:     	ldr	x8, [x27]
100e2a138:     	add	x8, x8, #0x1
100e2a13c:     	str	x8, [x27]
100e2a140:     	str	x27, [x0, #0x18]
100e2a144:     	ldr	x2, [x25]
100e2a148:     	mov	x0, x22
100e2a14c:     	mov	x1, x21
100e2a150:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2a154:     	cbz	x0, 0x100e2a2f4 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x8ac>
100e2a158:     	mov	x27, x0
100e2a15c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e2a160:     	add	x8, x8, #0xf78
100e2a164:     	ldr	x2, [x8, #0x48]
100e2a168:     	mov	x0, x22
100e2a16c:     	mov	x1, x27
100e2a170:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e2a174:     	mov	x25, x0
100e2a178:     	ldr	x8, [x27]
100e2a17c:     	subs	x8, x8, #0x1
100e2a180:     	str	x8, [x27]
100e2a184:     	b.ne	0x100e2a198 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x750>
100e2a188:     	ldr	x8, [x27, #0x8]
100e2a18c:     	ldr	x8, [x8, #0x30]
100e2a190:     	mov	x0, x27
100e2a194:     	blr	x8
100e2a198:     	cbz	x25, 0x100e2a2f4 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x8ac>
100e2a19c:     	str	x25, [x26, #0x20]
100e2a1a0:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2a1a4:     	ldr	x8, [x8, #0xf88]
100e2a1a8:     	ldr	x9, [x8]
100e2a1ac:     	add	x9, x9, #0x1
100e2a1b0:     	str	x9, [x8]
100e2a1b4:     	str	x8, [x26, #0x28]
100e2a1b8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e2a1bc:     	add	x8, x8, #0xf78
100e2a1c0:     	ldr	x0, [x8, #0x48]
100e2a1c4:     	mov	x1, x26
100e2a1c8:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e2a1cc:     	mov	x27, x0
100e2a1d0:     	ldr	x8, [x26]
100e2a1d4:     	subs	x8, x8, #0x1
100e2a1d8:     	str	x8, [x26]
100e2a1dc:     	b.ne	0x100e2a1f0 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x7a8>
100e2a1e0:     	ldr	x8, [x26, #0x8]
100e2a1e4:     	ldr	x8, [x8, #0x30]
100e2a1e8:     	mov	x0, x26
100e2a1ec:     	blr	x8
100e2a1f0:     	mov	w8, #0x5b               ; =91
100e2a1f4:     	str	w8, [x24, #0x28]
100e2a1f8:     	ldp	x8, x1, [sp, #0x20]
100e2a1fc:     	stp	x8, x27, [sp, #0x50]
100e2a200:     	add	x2, sp, #0x50
100e2a204:     	mov	x0, x22
100e2a208:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e2a20c:     	mov	x25, x0
100e2a210:     	ldr	x8, [x27]
100e2a214:     	subs	x8, x8, #0x1
100e2a218:     	str	x8, [x27]
100e2a21c:     	b.ne	0x100e2a230 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x7e8>
100e2a220:     	ldr	x8, [x27, #0x8]
100e2a224:     	ldr	x8, [x8, #0x30]
100e2a228:     	mov	x0, x27
100e2a22c:     	blr	x8
100e2a230:     	cbz	x25, 0x100e2a3cc <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x984>
100e2a234:     	str	x25, [sp, #0x30]
100e2a238:     	add	x1, sp, #0x30
100e2a23c:     	mov	x0, x22
100e2a240:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e2a244:     	mov	w1, #0x5b               ; =91
100e2a248:     	b	0x100e29c24 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x1dc>
100e2a24c:     	ldr	x8, [x22, #0x38]
100e2a250:     	ldr	x9, [x8, #0x8]
100e2a254:     	ldp	x22, x9, [x9, #0x28]
100e2a258:     	str	x9, [x8, #0x8]
100e2a25c:     	mov	w8, #-0x1               ; =-1
100e2a260:     	str	w8, [x22, #0x40]
100e2a264:     	ldr	x0, [x22, #0x10]
100e2a268:     	cbz	x0, 0x100e2a28c <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x844>
100e2a26c:     	str	xzr, [x22, #0x10]
100e2a270:     	ldr	x8, [x0]
100e2a274:     	subs	x8, x8, #0x1
100e2a278:     	str	x8, [x0]
100e2a27c:     	b.ne	0x100e2a28c <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x844>
100e2a280:     	ldr	x8, [x0, #0x8]
100e2a284:     	ldr	x8, [x8, #0x30]
100e2a288:     	blr	x8
100e2a28c:     	ldr	x8, [x22]
100e2a290:     	subs	x8, x8, #0x1
100e2a294:     	str	x8, [x22]
100e2a298:     	b.eq	0x100e2a324 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x8dc>
100e2a29c:     	str	xzr, [x22, #0x88]
100e2a2a0:     	ldr	x8, [x23]
100e2a2a4:     	cbz	x8, 0x100e2a340 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x8f8>
100e2a2a8:     	ldr	x8, [x21]
100e2a2ac:     	subs	x8, x8, #0x1
100e2a2b0:     	str	x8, [x21]
100e2a2b4:     	b.eq	0x100e2a360 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x918>
100e2a2b8:     	ldr	x8, [x20]
100e2a2bc:     	subs	x8, x8, #0x1
100e2a2c0:     	str	x8, [x20]
100e2a2c4:     	b.eq	0x100e2a380 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x938>
100e2a2c8:     	ldr	x8, [x19]
100e2a2cc:     	subs	x8, x8, #0x1
100e2a2d0:     	str	x8, [x19]
100e2a2d4:     	b.ne	0x100e29e34 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x3ec>
100e2a2d8:     	b	0x100e2a3a0 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x958>
100e2a2dc:     	ldr	x8, [x25, #0x8]
100e2a2e0:     	ldr	x8, [x8, #0x30]
100e2a2e4:     	mov	x0, x25
100e2a2e8:     	blr	x8
100e2a2ec:     	mov	w1, #0x5a               ; =90
100e2a2f0:     	b	0x100e29c24 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x1dc>
100e2a2f4:     	ldr	q0, [x22, #0x60]
100e2a2f8:     	str	q0, [sp, #0x30]
100e2a2fc:     	ldr	x8, [x22, #0x70]
100e2a300:     	str	x8, [sp, #0x40]
100e2a304:     	stp	xzr, xzr, [x22, #0x68]
100e2a308:     	str	xzr, [x22, #0x60]
100e2a30c:     	ldr	x8, [x26]
100e2a310:     	subs	x8, x8, #0x1
100e2a314:     	str	x8, [x26]
100e2a318:     	b.eq	0x100e2a3b4 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x96c>
100e2a31c:     	mov	w1, #0x5d               ; =93
100e2a320:     	b	0x100e29c24 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x1dc>
100e2a324:     	ldr	x8, [x22, #0x8]
100e2a328:     	ldr	x8, [x8, #0x30]
100e2a32c:     	mov	x0, x22
100e2a330:     	blr	x8
100e2a334:     	str	xzr, [x22, #0x88]
100e2a338:     	ldr	x8, [x23]
100e2a33c:     	cbnz	x8, 0x100e2a2a8 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x860>
100e2a340:     	ldr	x8, [x23, #0x8]
100e2a344:     	ldr	x8, [x8, #0x30]
100e2a348:     	mov	x0, x23
100e2a34c:     	blr	x8
100e2a350:     	ldr	x8, [x21]
100e2a354:     	subs	x8, x8, #0x1
100e2a358:     	str	x8, [x21]
100e2a35c:     	b.ne	0x100e2a2b8 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x870>
100e2a360:     	ldr	x8, [x21, #0x8]
100e2a364:     	ldr	x8, [x8, #0x30]
100e2a368:     	mov	x0, x21
100e2a36c:     	blr	x8
100e2a370:     	ldr	x8, [x20]
100e2a374:     	subs	x8, x8, #0x1
100e2a378:     	str	x8, [x20]
100e2a37c:     	b.ne	0x100e2a2c8 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x880>
100e2a380:     	ldr	x8, [x20, #0x8]
100e2a384:     	ldr	x8, [x8, #0x30]
100e2a388:     	mov	x0, x20
100e2a38c:     	blr	x8
100e2a390:     	ldr	x8, [x19]
100e2a394:     	subs	x8, x8, #0x1
100e2a398:     	str	x8, [x19]
100e2a39c:     	b.ne	0x100e29e34 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x3ec>
100e2a3a0:     	ldr	x8, [x19, #0x8]
100e2a3a4:     	ldr	x8, [x8, #0x30]
100e2a3a8:     	mov	x0, x19
100e2a3ac:     	blr	x8
100e2a3b0:     	b	0x100e29e34 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x3ec>
100e2a3b4:     	ldr	x8, [x26, #0x8]
100e2a3b8:     	ldr	x8, [x8, #0x30]
100e2a3bc:     	mov	x0, x26
100e2a3c0:     	blr	x8
100e2a3c4:     	mov	w1, #0x5d               ; =93
100e2a3c8:     	b	0x100e29c24 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x1dc>
100e2a3cc:     	ldr	q0, [x22, #0x60]
100e2a3d0:     	str	q0, [sp, #0x30]
100e2a3d4:     	ldr	x8, [x22, #0x70]
100e2a3d8:     	str	x8, [sp, #0x40]
100e2a3dc:     	stp	xzr, xzr, [x22, #0x68]
100e2a3e0:     	str	xzr, [x22, #0x60]
100e2a3e4:     	mov	w1, #0x5b               ; =91
100e2a3e8:     	b	0x100e29c24 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x1dc>
100e2a3ec:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2a3f0:     	ldr	x2, [x8, #0xf38]
100e2a3f4:     	add	x1, sp, #0x30
100e2a3f8:     	mov	x0, x22
100e2a3fc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2a400:     	b	0x100e2a0c8 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x680>
100e2a404:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2a408:     	ldr	x2, [x8, #0xf38]
100e2a40c:     	add	x1, sp, #0x30
100e2a410:     	mov	x0, x22
100e2a414:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2a418:     	mov	w1, #0x5b               ; =91
100e2a41c:     	b	0x100e29c24 <_impl_backend$services$story_document_route_service$$$function__8__finalize_text+0x1dc>
100e2a420:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100e2a424 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file>:
100e2a424:     	sub	sp, sp, #0x180
100e2a428:     	stp	x28, x27, [sp, #0x120]
100e2a42c:     	stp	x26, x25, [sp, #0x130]
100e2a430:     	stp	x24, x23, [sp, #0x140]
100e2a434:     	stp	x22, x21, [sp, #0x150]
100e2a438:     	stp	x20, x19, [sp, #0x160]
100e2a43c:     	stp	x29, x30, [sp, #0x170]
100e2a440:     	add	x29, sp, #0x170
100e2a444:     	mov	x22, x0
100e2a448:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2a44c:     	ldr	x8, [x8, #0x10]
100e2a450:     	ldr	x8, [x8]
100e2a454:     	stur	x8, [x29, #-0x60]
100e2a458:     	ldp	x26, x21, [x2]
100e2a45c:     	ldr	x19, [x2, #0x10]
100e2a460:     	stp	xzr, xzr, [x29, #-0xa0]
100e2a464:     	stur	xzr, [x29, #-0x90]
100e2a468:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2a46c:     	ldr	x23, [x8, #0xe00]
100e2a470:     	cbz	x23, 0x100e2a4b0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x8c>
100e2a474:     	ldr	x8, [x23]
100e2a478:     	cmp	x8, #0x2
100e2a47c:     	b.lt	0x100e2a48c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x68>
100e2a480:     	sub	x8, x8, #0x1
100e2a484:     	str	x8, [x23]
100e2a488:     	b	0x100e2a4b0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x8c>
100e2a48c:     	ldr	x9, [x23, #0x10]
100e2a490:     	cbz	x9, 0x100e2a4d8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xb4>
100e2a494:     	subs	x8, x8, #0x1
100e2a498:     	str	x8, [x23]
100e2a49c:     	b.ne	0x100e2a4b0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x8c>
100e2a4a0:     	ldr	x8, [x23, #0x8]
100e2a4a4:     	ldr	x8, [x8, #0x30]
100e2a4a8:     	mov	x0, x23
100e2a4ac:     	blr	x8
100e2a4b0:     	adrp	x20, 0x102622000 <__MergedGlobals.111+0x168>
100e2a4b4:     	add	x20, x20, #0xd70
100e2a4b8:     	ldr	x1, [x20]
100e2a4bc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e2a4c0:     	ldr	x2, [x8, #0xde0]
100e2a4c4:     	mov	x0, x22
100e2a4c8:     	mov	w3, #0x48               ; =72
100e2a4cc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e2a4d0:     	mov	x23, x0
100e2a4d4:     	str	x0, [x20, #0x90]
100e2a4d8:     	ldr	x9, [x22, #0x38]
100e2a4dc:     	add	x10, x23, #0x58
100e2a4e0:     	ldr	x8, [x9, #0x8]
100e2a4e4:     	str	x8, [x23, #0x88]
100e2a4e8:     	str	x10, [x9, #0x8]
100e2a4ec:     	cbz	x8, 0x100e2a538 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x114>
100e2a4f0:     	ldrb	w9, [x8, #0x45]
100e2a4f4:     	cmp	w9, #0x1
100e2a4f8:     	b.eq	0x100e2a518 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xf4>
100e2a4fc:     	ldr	x9, [x8, #0x38]
100e2a500:     	ldr	x10, [x8, #0x20]
100e2a504:     	ldrsw	x11, [x10, #0xa8]
100e2a508:     	add	x10, x10, x11, lsl #1
100e2a50c:     	add	x10, x10, #0xb8
100e2a510:     	cmp	x9, x10
100e2a514:     	b.lo	0x100e2a538 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x114>
100e2a518:     	ldr	x9, [x23, #0x80]
100e2a51c:     	cbz	x9, 0x100e2a538 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x114>
100e2a520:     	ldr	x8, [x8, #0x28]
100e2a524:     	str	x8, [x9, #0x10]
100e2a528:     	cbz	x8, 0x100e2a538 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x114>
100e2a52c:     	ldr	x9, [x8]
100e2a530:     	add	x9, x9, #0x1
100e2a534:     	str	x9, [x8]
100e2a538:     	str	wzr, [x23, #0x40]
100e2a53c:     	ldr	x8, [x23]
100e2a540:     	add	x8, x8, #0x1
100e2a544:     	str	x8, [x23]
100e2a548:     	bl	0x100e2c174 <_module_var_accessor_backend$services$story_document_route_service$re>
100e2a54c:     	stp	x21, x26, [sp, #0x60]
100e2a550:     	cbz	x0, 0x100e2b348 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xf24>
100e2a554:     	mov	x1, x0
100e2a558:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2a55c:     	ldr	x2, [x8, #0xf98]
100e2a560:     	mov	x0, x22
100e2a564:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2a568:     	mov	x24, x0
100e2a56c:     	cbz	x0, 0x100e2a5e8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1c4>
100e2a570:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2a574:     	ldr	x20, [x8, #0xfa0]
100e2a578:     	bl	0x100e2c174 <_module_var_accessor_backend$services$story_document_route_service$re>
100e2a57c:     	cbz	x0, 0x100e2b378 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xf54>
100e2a580:     	mov	x1, x0
100e2a584:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2a588:     	ldr	x2, [x8, #0xfa8]
100e2a58c:     	mov	x0, x22
100e2a590:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2a594:     	cbz	x0, 0x100e2a5fc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1d8>
100e2a598:     	mov	x25, x0
100e2a59c:     	mov	w8, #0x62               ; =98
100e2a5a0:     	str	w8, [x23, #0x28]
100e2a5a4:     	stp	x20, x19, [x29, #-0x80]
100e2a5a8:     	stur	x0, [x29, #-0x70]
100e2a5ac:     	sub	x2, x29, #0x80
100e2a5b0:     	mov	x0, x22
100e2a5b4:     	mov	x1, x24
100e2a5b8:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100e2a5bc:     	mov	x20, x0
100e2a5c0:     	ldr	x8, [x24]
100e2a5c4:     	subs	x8, x8, #0x1
100e2a5c8:     	str	x8, [x24]
100e2a5cc:     	b.eq	0x100e2a64c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x228>
100e2a5d0:     	ldr	x8, [x25]
100e2a5d4:     	subs	x8, x8, #0x1
100e2a5d8:     	str	x8, [x25]
100e2a5dc:     	b.eq	0x100e2a66c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x248>
100e2a5e0:     	cbnz	x20, 0x100e2a680 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x25c>
100e2a5e4:     	b	0x100e2a734 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x310>
100e2a5e8:     	mov	x25, #0x0               ; =0
100e2a5ec:     	mov	x27, #0x0               ; =0
100e2a5f0:     	mov	x26, #0x0               ; =0
100e2a5f4:     	mov	x28, #0x0               ; =0
100e2a5f8:     	b	0x100e2a748 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x324>
100e2a5fc:     	ldr	q0, [x22, #0x60]
100e2a600:     	stur	q0, [x29, #-0xa0]
100e2a604:     	ldr	x8, [x22, #0x70]
100e2a608:     	stur	x8, [x29, #-0x90]
100e2a60c:     	stp	xzr, xzr, [x22, #0x68]
100e2a610:     	str	xzr, [x22, #0x60]
100e2a614:     	ldr	x8, [x24]
100e2a618:     	subs	x8, x8, #0x1
100e2a61c:     	str	x8, [x24]
100e2a620:     	b.ne	0x100e2a634 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x210>
100e2a624:     	ldr	x8, [x24, #0x8]
100e2a628:     	ldr	x8, [x8, #0x30]
100e2a62c:     	mov	x0, x24
100e2a630:     	blr	x8
100e2a634:     	mov	x25, #0x0               ; =0
100e2a638:     	mov	x27, #0x0               ; =0
100e2a63c:     	mov	x26, #0x0               ; =0
100e2a640:     	mov	x28, #0x0               ; =0
100e2a644:     	mov	x24, #0x0               ; =0
100e2a648:     	b	0x100e2a760 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x33c>
100e2a64c:     	ldr	x8, [x24, #0x8]
100e2a650:     	ldr	x8, [x8, #0x30]
100e2a654:     	mov	x0, x24
100e2a658:     	blr	x8
100e2a65c:     	ldr	x8, [x25]
100e2a660:     	subs	x8, x8, #0x1
100e2a664:     	str	x8, [x25]
100e2a668:     	b.ne	0x100e2a5e0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1bc>
100e2a66c:     	ldr	x8, [x25, #0x8]
100e2a670:     	ldr	x8, [x8, #0x30]
100e2a674:     	mov	x0, x25
100e2a678:     	blr	x8
100e2a67c:     	cbz	x20, 0x100e2a734 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x310>
100e2a680:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2a684:     	ldr	x27, [x27, #0x3a0]
100e2a688:     	cmp	x20, x27
100e2a68c:     	b.eq	0x100e2a714 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x2f0>
100e2a690:     	mov	w24, #0x0               ; =0
100e2a694:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2a698:     	ldr	x8, [x8, #0x380]
100e2a69c:     	cmp	x20, x8
100e2a6a0:     	b.eq	0x100e2a718 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x2f4>
100e2a6a4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2a6a8:     	ldr	x8, [x8, #0x388]
100e2a6ac:     	cmp	x20, x8
100e2a6b0:     	b.eq	0x100e2a718 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x2f4>
100e2a6b4:     	ldr	x8, [x20, #0x8]
100e2a6b8:     	ldr	x9, [x8, #0x60]
100e2a6bc:     	cbz	x9, 0x100e2a6d8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x2b4>
100e2a6c0:     	ldr	x9, [x9, #0x48]
100e2a6c4:     	cbz	x9, 0x100e2a6d8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x2b4>
100e2a6c8:     	mov	x0, x20
100e2a6cc:     	blr	x9
100e2a6d0:     	sxtw	x0, w0
100e2a6d4:     	b	0x100e2a70c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x2e8>
100e2a6d8:     	ldr	x9, [x8, #0x70]
100e2a6dc:     	cbz	x9, 0x100e2a6f4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x2d0>
100e2a6e0:     	ldr	x9, [x9]
100e2a6e4:     	cbz	x9, 0x100e2a6f4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x2d0>
100e2a6e8:     	mov	x0, x20
100e2a6ec:     	blr	x9
100e2a6f0:     	b	0x100e2a70c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x2e8>
100e2a6f4:     	ldr	x8, [x8, #0x68]
100e2a6f8:     	cbz	x8, 0x100e2a714 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x2f0>
100e2a6fc:     	ldr	x8, [x8]
100e2a700:     	cbz	x8, 0x100e2a714 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x2f0>
100e2a704:     	mov	x0, x20
100e2a708:     	blr	x8
100e2a70c:     	cmp	x0, #0x0
100e2a710:     	b.le	0x100e2add8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x9b4>
100e2a714:     	mov	w24, #0x1               ; =1
100e2a718:     	ldr	x8, [x20]
100e2a71c:     	subs	x8, x8, #0x1
100e2a720:     	str	x8, [x20]
100e2a724:     	b.eq	0x100e2adec <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x9c8>
100e2a728:     	cbz	w24, 0x100e2ae00 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x9dc>
100e2a72c:     	cmn	w24, #0x1
100e2a730:     	b.ne	0x100e2aad8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x6b4>
100e2a734:     	mov	x25, #0x0               ; =0
100e2a738:     	mov	x27, #0x0               ; =0
100e2a73c:     	mov	x26, #0x0               ; =0
100e2a740:     	mov	x28, #0x0               ; =0
100e2a744:     	mov	x24, #0x0               ; =0
100e2a748:     	ldr	q0, [x22, #0x60]
100e2a74c:     	stur	q0, [x29, #-0xa0]
100e2a750:     	ldr	x8, [x22, #0x70]
100e2a754:     	stur	x8, [x29, #-0x90]
100e2a758:     	stp	xzr, xzr, [x22, #0x68]
100e2a75c:     	str	xzr, [x22, #0x60]
100e2a760:     	mov	w20, #0x62              ; =98
100e2a764:     	ldur	x21, [x29, #-0x90]
100e2a768:     	cbz	x21, 0x100e2a7a0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x37c>
100e2a76c:     	ldr	x8, [x21, #0x18]
100e2a770:     	cmp	x8, x23
100e2a774:     	b.eq	0x100e2a7e0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x3bc>
100e2a778:     	mov	x0, x23
100e2a77c:     	mov	x1, x20
100e2a780:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e2a784:     	str	x21, [x0, #0x10]
100e2a788:     	ldr	x8, [x21]
100e2a78c:     	add	x8, x8, #0x1
100e2a790:     	str	x8, [x21]
100e2a794:     	ldur	x8, [x29, #-0x90]
100e2a798:     	cbnz	x8, 0x100e2a7b4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x390>
100e2a79c:     	b	0x100e2a7dc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x3b8>
100e2a7a0:     	mov	x0, x23
100e2a7a4:     	mov	x1, x20
100e2a7a8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e2a7ac:     	ldur	x8, [x29, #-0x90]
100e2a7b0:     	cbz	x8, 0x100e2a7dc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x3b8>
100e2a7b4:     	ldr	x9, [x8]
100e2a7b8:     	subs	x9, x9, #0x1
100e2a7bc:     	str	x9, [x8]
100e2a7c0:     	b.ne	0x100e2a7dc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x3b8>
100e2a7c4:     	ldr	x9, [x8, #0x8]
100e2a7c8:     	ldr	x9, [x9, #0x30]
100e2a7cc:     	mov	x20, x0
100e2a7d0:     	mov	x0, x8
100e2a7d4:     	blr	x9
100e2a7d8:     	mov	x0, x20
100e2a7dc:     	stur	x0, [x29, #-0x90]
100e2a7e0:     	stp	x27, x25, [sp, #0x38]
100e2a7e4:     	stp	x28, x26, [sp, #0x28]
100e2a7e8:     	stp	x24, xzr, [sp, #0x18]
100e2a7ec:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e2a7f0:     	add	x1, x1, #0xba9
100e2a7f4:     	ldp	x21, x8, [sp, #0x60]
100e2a7f8:     	stp	x21, x19, [sp, #0x8]
100e2a7fc:     	str	x8, [sp]
100e2a800:     	mov	x0, x23
100e2a804:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e2a808:     	adrp	x20, 0x102622000 <__MergedGlobals.111+0x168>
100e2a80c:     	ldr	x0, [x20, #0xe00]
100e2a810:     	cmp	x23, x0
100e2a814:     	b.ne	0x100e2a838 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x414>
100e2a818:     	ldr	x8, [x0]
100e2a81c:     	subs	x8, x8, #0x1
100e2a820:     	str	x8, [x0]
100e2a824:     	b.ne	0x100e2a834 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x410>
100e2a828:     	ldr	x8, [x0, #0x8]
100e2a82c:     	ldr	x8, [x8, #0x30]
100e2a830:     	blr	x8
100e2a834:     	str	xzr, [x20, #0xe00]
100e2a838:     	ldr	x8, [x22, #0x38]
100e2a83c:     	ldr	x9, [x8, #0x8]
100e2a840:     	ldp	x20, x9, [x9, #0x28]
100e2a844:     	str	x9, [x8, #0x8]
100e2a848:     	mov	w8, #-0x1               ; =-1
100e2a84c:     	str	w8, [x20, #0x40]
100e2a850:     	ldr	x0, [x20, #0x10]
100e2a854:     	cbz	x0, 0x100e2a86c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x448>
100e2a858:     	str	xzr, [x20, #0x10]
100e2a85c:     	ldr	x8, [x0]
100e2a860:     	subs	x8, x8, #0x1
100e2a864:     	str	x8, [x0]
100e2a868:     	b.eq	0x100e2aab8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x694>
100e2a86c:     	ldr	x8, [x20]
100e2a870:     	subs	x8, x8, #0x1
100e2a874:     	str	x8, [x20]
100e2a878:     	b.ne	0x100e2a88c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x468>
100e2a87c:     	ldr	x8, [x20, #0x8]
100e2a880:     	ldr	x8, [x8, #0x30]
100e2a884:     	mov	x0, x20
100e2a888:     	blr	x8
100e2a88c:     	str	xzr, [x20, #0x88]
100e2a890:     	ldur	q0, [x29, #-0xa0]
100e2a894:     	str	q0, [sp, #0x70]
100e2a898:     	ldur	x8, [x29, #-0x90]
100e2a89c:     	str	x8, [sp, #0x80]
100e2a8a0:     	stp	xzr, xzr, [x29, #-0xa0]
100e2a8a4:     	stur	xzr, [x29, #-0x90]
100e2a8a8:     	cbz	x24, 0x100e2a8cc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x4a8>
100e2a8ac:     	ldr	x8, [x24]
100e2a8b0:     	subs	x8, x8, #0x1
100e2a8b4:     	str	x8, [x24]
100e2a8b8:     	b.ne	0x100e2a8cc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x4a8>
100e2a8bc:     	ldr	x8, [x24, #0x8]
100e2a8c0:     	ldr	x8, [x8, #0x30]
100e2a8c4:     	mov	x0, x24
100e2a8c8:     	blr	x8
100e2a8cc:     	cbz	x28, 0x100e2a8f0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x4cc>
100e2a8d0:     	ldr	x8, [x28]
100e2a8d4:     	subs	x8, x8, #0x1
100e2a8d8:     	str	x8, [x28]
100e2a8dc:     	b.ne	0x100e2a8f0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x4cc>
100e2a8e0:     	ldr	x8, [x28, #0x8]
100e2a8e4:     	ldr	x8, [x8, #0x30]
100e2a8e8:     	mov	x0, x28
100e2a8ec:     	blr	x8
100e2a8f0:     	cbz	x26, 0x100e2a914 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x4f0>
100e2a8f4:     	ldr	x8, [x26]
100e2a8f8:     	subs	x8, x8, #0x1
100e2a8fc:     	str	x8, [x26]
100e2a900:     	b.ne	0x100e2a914 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x4f0>
100e2a904:     	ldr	x8, [x26, #0x8]
100e2a908:     	ldr	x8, [x8, #0x30]
100e2a90c:     	mov	x0, x26
100e2a910:     	blr	x8
100e2a914:     	cbz	x27, 0x100e2a938 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x514>
100e2a918:     	ldr	x8, [x27]
100e2a91c:     	subs	x8, x8, #0x1
100e2a920:     	str	x8, [x27]
100e2a924:     	b.ne	0x100e2a938 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x514>
100e2a928:     	ldr	x8, [x27, #0x8]
100e2a92c:     	ldr	x8, [x8, #0x30]
100e2a930:     	mov	x0, x27
100e2a934:     	blr	x8
100e2a938:     	ldr	x20, [sp, #0x68]
100e2a93c:     	cbz	x25, 0x100e2a960 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x53c>
100e2a940:     	ldr	x8, [x25]
100e2a944:     	subs	x8, x8, #0x1
100e2a948:     	str	x8, [x25]
100e2a94c:     	b.ne	0x100e2a960 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x53c>
100e2a950:     	ldr	x8, [x25, #0x8]
100e2a954:     	ldr	x8, [x8, #0x30]
100e2a958:     	mov	x0, x25
100e2a95c:     	blr	x8
100e2a960:     	ldr	q0, [sp, #0x70]
100e2a964:     	stur	q0, [x29, #-0xa0]
100e2a968:     	ldr	x8, [sp, #0x80]
100e2a96c:     	stur	x8, [x29, #-0x90]
100e2a970:     	ldr	x8, [x20]
100e2a974:     	subs	x8, x8, #0x1
100e2a978:     	str	x8, [x20]
100e2a97c:     	b.eq	0x100e2aa64 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x640>
100e2a980:     	ldr	x8, [x21]
100e2a984:     	subs	x8, x8, #0x1
100e2a988:     	str	x8, [x21]
100e2a98c:     	b.eq	0x100e2aa84 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x660>
100e2a990:     	ldr	x8, [x19]
100e2a994:     	subs	x8, x8, #0x1
100e2a998:     	str	x8, [x19]
100e2a99c:     	b.eq	0x100e2aaa4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x680>
100e2a9a0:     	ldur	x8, [x29, #-0x90]
100e2a9a4:     	ldp	x0, x20, [x22, #0x60]
100e2a9a8:     	ldr	x19, [x22, #0x70]
100e2a9ac:     	ldur	q0, [x29, #-0xa0]
100e2a9b0:     	str	q0, [x22, #0x60]
100e2a9b4:     	str	x8, [x22, #0x70]
100e2a9b8:     	cbz	x0, 0x100e2a9d8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x5b4>
100e2a9bc:     	ldr	x8, [x0]
100e2a9c0:     	subs	x8, x8, #0x1
100e2a9c4:     	str	x8, [x0]
100e2a9c8:     	b.ne	0x100e2a9d8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x5b4>
100e2a9cc:     	ldr	x8, [x0, #0x8]
100e2a9d0:     	ldr	x8, [x8, #0x30]
100e2a9d4:     	blr	x8
100e2a9d8:     	cbz	x20, 0x100e2a9fc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x5d8>
100e2a9dc:     	ldr	x8, [x20]
100e2a9e0:     	subs	x8, x8, #0x1
100e2a9e4:     	str	x8, [x20]
100e2a9e8:     	b.ne	0x100e2a9fc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x5d8>
100e2a9ec:     	ldr	x8, [x20, #0x8]
100e2a9f0:     	ldr	x8, [x8, #0x30]
100e2a9f4:     	mov	x0, x20
100e2a9f8:     	blr	x8
100e2a9fc:     	mov	x0, #0x0                ; =0
100e2aa00:     	cbz	x19, 0x100e2aa2c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x608>
100e2aa04:     	ldr	x8, [x19]
100e2aa08:     	subs	x8, x8, #0x1
100e2aa0c:     	str	x8, [x19]
100e2aa10:     	b.ne	0x100e2aa2c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x608>
100e2aa14:     	ldr	x8, [x19, #0x8]
100e2aa18:     	ldr	x8, [x8, #0x30]
100e2aa1c:     	mov	x20, x0
100e2aa20:     	mov	x0, x19
100e2aa24:     	blr	x8
100e2aa28:     	mov	x0, x20
100e2aa2c:     	ldur	x8, [x29, #-0x60]
100e2aa30:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2aa34:     	ldr	x9, [x9, #0x10]
100e2aa38:     	ldr	x9, [x9]
100e2aa3c:     	cmp	x9, x8
100e2aa40:     	b.ne	0x100e2b9d8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x15b4>
100e2aa44:     	ldp	x29, x30, [sp, #0x170]
100e2aa48:     	ldp	x20, x19, [sp, #0x160]
100e2aa4c:     	ldp	x22, x21, [sp, #0x150]
100e2aa50:     	ldp	x24, x23, [sp, #0x140]
100e2aa54:     	ldp	x26, x25, [sp, #0x130]
100e2aa58:     	ldp	x28, x27, [sp, #0x120]
100e2aa5c:     	add	sp, sp, #0x180
100e2aa60:     	ret
100e2aa64:     	ldr	x8, [x20, #0x8]
100e2aa68:     	ldr	x8, [x8, #0x30]
100e2aa6c:     	mov	x0, x20
100e2aa70:     	blr	x8
100e2aa74:     	ldr	x8, [x21]
100e2aa78:     	subs	x8, x8, #0x1
100e2aa7c:     	str	x8, [x21]
100e2aa80:     	b.ne	0x100e2a990 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x56c>
100e2aa84:     	ldr	x8, [x21, #0x8]
100e2aa88:     	ldr	x8, [x8, #0x30]
100e2aa8c:     	mov	x0, x21
100e2aa90:     	blr	x8
100e2aa94:     	ldr	x8, [x19]
100e2aa98:     	subs	x8, x8, #0x1
100e2aa9c:     	str	x8, [x19]
100e2aaa0:     	b.ne	0x100e2a9a0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x57c>
100e2aaa4:     	ldr	x8, [x19, #0x8]
100e2aaa8:     	ldr	x8, [x8, #0x30]
100e2aaac:     	mov	x0, x19
100e2aab0:     	blr	x8
100e2aab4:     	b	0x100e2a9a0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x57c>
100e2aab8:     	ldr	x8, [x0, #0x8]
100e2aabc:     	ldr	x8, [x8, #0x30]
100e2aac0:     	blr	x8
100e2aac4:     	ldr	x8, [x20]
100e2aac8:     	subs	x8, x8, #0x1
100e2aacc:     	str	x8, [x20]
100e2aad0:     	b.ne	0x100e2a88c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x468>
100e2aad4:     	b	0x100e2a87c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x458>
100e2aad8:     	adrp	x25, 0x1025d1000 <_global_constants+0x88>
100e2aadc:     	ldr	x0, [x25, #0xde8]
100e2aae0:     	ldr	x24, [x0, #0x20]
100e2aae4:     	ldrb	w8, [x24, #0xa]
100e2aae8:     	cbz	w8, 0x100e2b538 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1114>
100e2aaec:     	ldr	w8, [x24, #0xc]
100e2aaf0:     	cbz	w8, 0x100e2ab10 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x6ec>
100e2aaf4:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e2aaf8:     	ldr	w10, [x9, #0x220]
100e2aafc:     	cmp	w8, w10
100e2ab00:     	b.ne	0x100e2ab34 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x710>
100e2ab04:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2ab08:     	ldr	x0, [x8, #0xe10]
100e2ab0c:     	b	0x100e2ab54 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x730>
100e2ab10:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e2ab14:     	ldr	w8, [x9, #0x200]
100e2ab18:     	add	w10, w8, #0x1
100e2ab1c:     	str	w10, [x9, #0x200]
100e2ab20:     	str	w8, [x24, #0xc]
100e2ab24:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e2ab28:     	ldr	w10, [x9, #0x220]
100e2ab2c:     	cmp	w8, w10
100e2ab30:     	b.eq	0x100e2ab04 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x6e0>
100e2ab34:     	str	w8, [x9, #0x220]
100e2ab38:     	adrp	x20, 0x102622000 <__MergedGlobals.111+0x168>
100e2ab3c:     	add	x20, x20, #0xe10
100e2ab40:     	ldr	x1, [x20, #0x1a8]
100e2ab44:     	ldr	x2, [x1, #0x18]
100e2ab48:     	mov	x0, x24
100e2ab4c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e2ab50:     	str	x0, [x20]
100e2ab54:     	tbnz	x0, #0x3f, 0x100e2b58c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1168>
100e2ab58:     	ldrb	w8, [x24, #0x9]
100e2ab5c:     	mov	w9, #0x1                ; =1
100e2ab60:     	lsl	x8, x9, x8
100e2ab64:     	add	x8, x24, x8
100e2ab68:     	add	x26, x8, #0x20
100e2ab6c:     	add	x8, x26, x0, lsl #4
100e2ab70:     	ldr	x20, [x8, #0x8]
100e2ab74:     	cbz	x20, 0x100e2b560 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x113c>
100e2ab78:     	ldr	x0, [x25, #0xde8]
100e2ab7c:     	ldr	x24, [x0, #0x20]
100e2ab80:     	ldrb	w8, [x24, #0xa]
100e2ab84:     	cbz	w8, 0x100e2b54c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1128>
100e2ab88:     	ldr	w8, [x24, #0xc]
100e2ab8c:     	cbnz	w8, 0x100e2aba4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x780>
100e2ab90:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e2ab94:     	ldr	w8, [x9, #0x200]
100e2ab98:     	add	w10, w8, #0x1
100e2ab9c:     	str	w10, [x9, #0x200]
100e2aba0:     	str	w8, [x24, #0xc]
100e2aba4:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e2aba8:     	ldr	w10, [x9, #0x224]
100e2abac:     	cmp	w8, w10
100e2abb0:     	b.ne	0x100e2abc0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x79c>
100e2abb4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2abb8:     	ldr	x0, [x8, #0xe18]
100e2abbc:     	b	0x100e2abe0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x7bc>
100e2abc0:     	str	w8, [x9, #0x224]
100e2abc4:     	adrp	x21, 0x102622000 <__MergedGlobals.111+0x168>
100e2abc8:     	add	x21, x21, #0xe18
100e2abcc:     	ldr	x1, [x21, #0x1a8]
100e2abd0:     	ldr	x2, [x1, #0x18]
100e2abd4:     	mov	x0, x24
100e2abd8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e2abdc:     	str	x0, [x21]
100e2abe0:     	tbnz	x0, #0x3f, 0x100e2b5d4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x11b0>
100e2abe4:     	ldrb	w8, [x24, #0x9]
100e2abe8:     	mov	w9, #0x1                ; =1
100e2abec:     	lsl	x8, x9, x8
100e2abf0:     	add	x8, x24, x8
100e2abf4:     	add	x25, x8, #0x20
100e2abf8:     	add	x8, x25, x0, lsl #4
100e2abfc:     	ldr	x1, [x8, #0x8]
100e2ac00:     	cbz	x1, 0x100e2b5a8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1184>
100e2ac04:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2ac08:     	ldr	x2, [x8, #0xfc8]
100e2ac0c:     	mov	x0, x22
100e2ac10:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2ac14:     	cbz	x0, 0x100e2b124 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xd00>
100e2ac18:     	mov	x25, x0
100e2ac1c:     	mov	w8, #0x65               ; =101
100e2ac20:     	str	w8, [x23, #0x28]
100e2ac24:     	stur	x0, [x29, #-0x80]
100e2ac28:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2ac2c:     	ldr	x3, [x8, #0xfd0]
100e2ac30:     	sub	x2, x29, #0x80
100e2ac34:     	mov	x0, x22
100e2ac38:     	mov	x1, x20
100e2ac3c:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100e2ac40:     	mov	x24, x0
100e2ac44:     	ldr	x8, [x25]
100e2ac48:     	subs	x8, x8, #0x1
100e2ac4c:     	str	x8, [x25]
100e2ac50:     	b.ne	0x100e2ac64 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x840>
100e2ac54:     	ldr	x8, [x25, #0x8]
100e2ac58:     	ldr	x8, [x8, #0x30]
100e2ac5c:     	mov	x0, x25
100e2ac60:     	blr	x8
100e2ac64:     	cbz	x24, 0x100e2b124 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xd00>
100e2ac68:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2ac6c:     	ldr	x2, [x8, #0xfd8]
100e2ac70:     	mov	x0, x22
100e2ac74:     	mov	x1, x24
100e2ac78:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2ac7c:     	mov	x20, x0
100e2ac80:     	ldr	x8, [x24]
100e2ac84:     	subs	x8, x8, #0x1
100e2ac88:     	str	x8, [x24]
100e2ac8c:     	b.ne	0x100e2aca0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x87c>
100e2ac90:     	ldr	x8, [x24, #0x8]
100e2ac94:     	ldr	x8, [x8, #0x30]
100e2ac98:     	mov	x0, x24
100e2ac9c:     	blr	x8
100e2aca0:     	cbz	x20, 0x100e2b124 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xd00>
100e2aca4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2aca8:     	ldr	x21, [x8, #0xfe0]
100e2acac:     	mov	x0, x22
100e2acb0:     	mov	w1, #0x3                ; =3
100e2acb4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e2acb8:     	mov	x24, x0
100e2acbc:     	ldr	x8, [x21]
100e2acc0:     	add	x8, x8, #0x1
100e2acc4:     	str	x8, [x21]
100e2acc8:     	str	x21, [x0, #0x18]
100e2accc:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e2acd0:     	add	x28, x28, #0xf78
100e2acd4:     	ldr	x2, [x28, #0x48]
100e2acd8:     	mov	x0, x22
100e2acdc:     	mov	x1, x19
100e2ace0:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e2ace4:     	cbz	x0, 0x100e2ae88 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xa64>
100e2ace8:     	str	x0, [x24, #0x20]
100e2acec:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2acf0:     	ldr	x8, [x8, #0xfe8]
100e2acf4:     	ldr	x9, [x8]
100e2acf8:     	add	x9, x9, #0x1
100e2acfc:     	str	x9, [x8]
100e2ad00:     	str	x8, [x24, #0x28]
100e2ad04:     	ldr	x0, [x28, #0x48]
100e2ad08:     	mov	x1, x24
100e2ad0c:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e2ad10:     	mov	x25, x0
100e2ad14:     	ldr	x8, [x24]
100e2ad18:     	subs	x8, x8, #0x1
100e2ad1c:     	str	x8, [x24]
100e2ad20:     	b.ne	0x100e2ad34 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x910>
100e2ad24:     	ldr	x8, [x24, #0x8]
100e2ad28:     	ldr	x8, [x8, #0x30]
100e2ad2c:     	mov	x0, x24
100e2ad30:     	blr	x8
100e2ad34:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2ad38:     	ldr	x2, [x8, #0xff0]
100e2ad3c:     	mov	x0, x22
100e2ad40:     	mov	x1, x25
100e2ad44:     	bl	0x102409104 <_UNICODE_ENCODE2>
100e2ad48:     	mov	x24, x0
100e2ad4c:     	ldr	x8, [x25]
100e2ad50:     	subs	x8, x8, #0x1
100e2ad54:     	str	x8, [x25]
100e2ad58:     	ldr	x21, [sp, #0x60]
100e2ad5c:     	b.ne	0x100e2ad70 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x94c>
100e2ad60:     	ldr	x8, [x25, #0x8]
100e2ad64:     	ldr	x8, [x8, #0x30]
100e2ad68:     	mov	x0, x25
100e2ad6c:     	blr	x8
100e2ad70:     	cbz	x24, 0x100e2aed8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xab4>
100e2ad74:     	mov	x0, x21
100e2ad78:     	bl	0x100e250c0 <_CHECK_IF_TRUE>
100e2ad7c:     	cmp	w0, #0x1
100e2ad80:     	b.eq	0x100e2af24 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xb00>
100e2ad84:     	cmn	w0, #0x1
100e2ad88:     	b.ne	0x100e2af20 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xafc>
100e2ad8c:     	ldr	q0, [x22, #0x60]
100e2ad90:     	stur	q0, [x29, #-0xa0]
100e2ad94:     	ldr	x8, [x22, #0x70]
100e2ad98:     	stur	x8, [x29, #-0x90]
100e2ad9c:     	stp	xzr, xzr, [x22, #0x68]
100e2ada0:     	str	xzr, [x22, #0x60]
100e2ada4:     	ldr	x8, [x20]
100e2ada8:     	subs	x8, x8, #0x1
100e2adac:     	str	x8, [x20]
100e2adb0:     	b.ne	0x100e2adc4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x9a0>
100e2adb4:     	ldr	x8, [x20, #0x8]
100e2adb8:     	ldr	x8, [x8, #0x30]
100e2adbc:     	mov	x0, x20
100e2adc0:     	blr	x8
100e2adc4:     	ldr	x8, [x24]
100e2adc8:     	subs	x8, x8, #0x1
100e2adcc:     	str	x8, [x24]
100e2add0:     	b.ne	0x100e2b0e8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xcc4>
100e2add4:     	b	0x100e2b064 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xc40>
100e2add8:     	csetm	w24, ne
100e2addc:     	ldr	x8, [x20]
100e2ade0:     	subs	x8, x8, #0x1
100e2ade4:     	str	x8, [x20]
100e2ade8:     	b.ne	0x100e2a728 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x304>
100e2adec:     	ldr	x8, [x20, #0x8]
100e2adf0:     	ldr	x8, [x8, #0x30]
100e2adf4:     	mov	x0, x20
100e2adf8:     	blr	x8
100e2adfc:     	cbnz	w24, 0x100e2a72c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x308>
100e2ae00:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e2ae04:     	cbz	x0, 0x100e2b520 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x10fc>
100e2ae08:     	mov	x1, x0
100e2ae0c:     	mov	w8, #0x63               ; =99
100e2ae10:     	str	w8, [x23, #0x28]
100e2ae14:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2ae18:     	ldr	x2, [x8, #0xfb0]
100e2ae1c:     	mov	x0, x22
100e2ae20:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e2ae24:     	cbz	x0, 0x100e2ae54 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xa30>
100e2ae28:     	stur	x0, [x29, #-0xa0]
100e2ae2c:     	sub	x1, x29, #0xa0
100e2ae30:     	mov	x0, x22
100e2ae34:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e2ae38:     	mov	x25, #0x0               ; =0
100e2ae3c:     	mov	x27, #0x0               ; =0
100e2ae40:     	mov	x26, #0x0               ; =0
100e2ae44:     	mov	x28, #0x0               ; =0
100e2ae48:     	mov	x24, #0x0               ; =0
100e2ae4c:     	mov	w20, #0x63              ; =99
100e2ae50:     	b	0x100e2a764 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x340>
100e2ae54:     	mov	x25, #0x0               ; =0
100e2ae58:     	mov	x27, #0x0               ; =0
100e2ae5c:     	mov	x26, #0x0               ; =0
100e2ae60:     	mov	x28, #0x0               ; =0
100e2ae64:     	mov	x24, #0x0               ; =0
100e2ae68:     	ldr	q0, [x22, #0x60]
100e2ae6c:     	stur	q0, [x29, #-0xa0]
100e2ae70:     	ldr	x8, [x22, #0x70]
100e2ae74:     	stur	x8, [x29, #-0x90]
100e2ae78:     	stp	xzr, xzr, [x22, #0x68]
100e2ae7c:     	str	xzr, [x22, #0x60]
100e2ae80:     	mov	w20, #0x63              ; =99
100e2ae84:     	b	0x100e2a764 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x340>
100e2ae88:     	ldr	q0, [x22, #0x60]
100e2ae8c:     	stur	q0, [x29, #-0xa0]
100e2ae90:     	ldr	x8, [x22, #0x70]
100e2ae94:     	stur	x8, [x29, #-0x90]
100e2ae98:     	stp	xzr, xzr, [x22, #0x68]
100e2ae9c:     	str	xzr, [x22, #0x60]
100e2aea0:     	ldr	x8, [x20]
100e2aea4:     	subs	x8, x8, #0x1
100e2aea8:     	str	x8, [x20]
100e2aeac:     	b.ne	0x100e2aec0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xa9c>
100e2aeb0:     	ldr	x8, [x20, #0x8]
100e2aeb4:     	ldr	x8, [x8, #0x30]
100e2aeb8:     	mov	x0, x20
100e2aebc:     	blr	x8
100e2aec0:     	ldr	x8, [x24]
100e2aec4:     	subs	x8, x8, #0x1
100e2aec8:     	str	x8, [x24]
100e2aecc:     	b.eq	0x100e2af08 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xae4>
100e2aed0:     	mov	w1, #0x67               ; =103
100e2aed4:     	b	0x100e2b140 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xd1c>
100e2aed8:     	ldr	q0, [x22, #0x60]
100e2aedc:     	stur	q0, [x29, #-0xa0]
100e2aee0:     	ldr	x8, [x22, #0x70]
100e2aee4:     	stur	x8, [x29, #-0x90]
100e2aee8:     	stp	xzr, xzr, [x22, #0x68]
100e2aeec:     	str	xzr, [x22, #0x60]
100e2aef0:     	ldr	x8, [x20]
100e2aef4:     	subs	x8, x8, #0x1
100e2aef8:     	str	x8, [x20]
100e2aefc:     	b.eq	0x100e2b074 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xc50>
100e2af00:     	mov	w1, #0x66               ; =102
100e2af04:     	b	0x100e2b140 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xd1c>
100e2af08:     	ldr	x8, [x24, #0x8]
100e2af0c:     	ldr	x8, [x8, #0x30]
100e2af10:     	mov	x0, x24
100e2af14:     	blr	x8
100e2af18:     	mov	w1, #0x67               ; =103
100e2af1c:     	b	0x100e2b140 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xd1c>
100e2af20:     	ldr	x21, [x28, #0x50]
100e2af24:     	mov	x0, x22
100e2af28:     	mov	x1, x21
100e2af2c:     	bl	0x10240cad0 <_BUILTIN_BYTES1>
100e2af30:     	cbz	x0, 0x100e2b01c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xbf8>
100e2af34:     	mov	x26, x0
100e2af38:     	mov	x0, x24
100e2af3c:     	mov	x1, x26
100e2af40:     	bl	0x102423778 <_BINARY_OPERATION_ADD_OBJECT_BYTES_OBJECT>
100e2af44:     	mov	x25, x0
100e2af48:     	ldr	x8, [x24]
100e2af4c:     	subs	x8, x8, #0x1
100e2af50:     	str	x8, [x24]
100e2af54:     	b.eq	0x100e2b08c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xc68>
100e2af58:     	ldr	x8, [x26]
100e2af5c:     	subs	x8, x8, #0x1
100e2af60:     	str	x8, [x26]
100e2af64:     	b.eq	0x100e2b0ac <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xc88>
100e2af68:     	cbz	x25, 0x100e2b0c0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xc9c>
100e2af6c:     	mov	w8, #0x65               ; =101
100e2af70:     	str	w8, [x23, #0x28]
100e2af74:     	mov	x0, x22
100e2af78:     	mov	x1, x20
100e2af7c:     	mov	x2, x25
100e2af80:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e2af84:     	mov	x24, x0
100e2af88:     	ldr	x8, [x20]
100e2af8c:     	subs	x8, x8, #0x1
100e2af90:     	str	x8, [x20]
100e2af94:     	b.eq	0x100e2b0f0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xccc>
100e2af98:     	ldr	x8, [x25]
100e2af9c:     	subs	x8, x8, #0x1
100e2afa0:     	str	x8, [x25]
100e2afa4:     	b.eq	0x100e2b110 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xcec>
100e2afa8:     	cbz	x24, 0x100e2b124 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xd00>
100e2afac:     	mov	w8, #0x6f               ; =111
100e2afb0:     	str	w8, [x23, #0x28]
100e2afb4:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2afb8:     	ldr	x2, [x8]
100e2afbc:     	mov	x0, x22
100e2afc0:     	mov	x1, x24
100e2afc4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e2afc8:     	cbz	x0, 0x100e2b420 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xffc>
100e2afcc:     	cmp	x0, x27
100e2afd0:     	b.eq	0x100e2b3a0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xf7c>
100e2afd4:     	mov	w25, #0x0               ; =0
100e2afd8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2afdc:     	ldr	x8, [x8, #0x380]
100e2afe0:     	cmp	x0, x8
100e2afe4:     	b.eq	0x100e2b3f8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xfd4>
100e2afe8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2afec:     	ldr	x8, [x8, #0x388]
100e2aff0:     	cmp	x0, x8
100e2aff4:     	b.eq	0x100e2b3f8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xfd4>
100e2aff8:     	ldr	x8, [x0, #0x8]
100e2affc:     	ldr	x9, [x8, #0x60]
100e2b000:     	cbz	x9, 0x100e2b3a8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xf84>
100e2b004:     	ldr	x9, [x9, #0x48]
100e2b008:     	cbz	x9, 0x100e2b3a8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xf84>
100e2b00c:     	mov	x20, x0
100e2b010:     	blr	x9
100e2b014:     	sxtw	x0, w0
100e2b018:     	b	0x100e2b3e0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xfbc>
100e2b01c:     	ldr	q0, [x22, #0x60]
100e2b020:     	stur	q0, [x29, #-0xa0]
100e2b024:     	ldr	x8, [x22, #0x70]
100e2b028:     	stur	x8, [x29, #-0x90]
100e2b02c:     	stp	xzr, xzr, [x22, #0x68]
100e2b030:     	str	xzr, [x22, #0x60]
100e2b034:     	ldr	x8, [x20]
100e2b038:     	subs	x8, x8, #0x1
100e2b03c:     	str	x8, [x20]
100e2b040:     	b.ne	0x100e2b054 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xc30>
100e2b044:     	ldr	x8, [x20, #0x8]
100e2b048:     	ldr	x8, [x8, #0x30]
100e2b04c:     	mov	x0, x20
100e2b050:     	blr	x8
100e2b054:     	ldr	x8, [x24]
100e2b058:     	subs	x8, x8, #0x1
100e2b05c:     	str	x8, [x24]
100e2b060:     	b.ne	0x100e2b0e8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xcc4>
100e2b064:     	ldr	x8, [x24, #0x8]
100e2b068:     	ldr	x8, [x8, #0x30]
100e2b06c:     	mov	x0, x24
100e2b070:     	b	0x100e2b36c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xf48>
100e2b074:     	ldr	x8, [x20, #0x8]
100e2b078:     	ldr	x8, [x8, #0x30]
100e2b07c:     	mov	x0, x20
100e2b080:     	blr	x8
100e2b084:     	mov	w1, #0x66               ; =102
100e2b088:     	b	0x100e2b140 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xd1c>
100e2b08c:     	ldr	x8, [x24, #0x8]
100e2b090:     	ldr	x8, [x8, #0x30]
100e2b094:     	mov	x0, x24
100e2b098:     	blr	x8
100e2b09c:     	ldr	x8, [x26]
100e2b0a0:     	subs	x8, x8, #0x1
100e2b0a4:     	str	x8, [x26]
100e2b0a8:     	b.ne	0x100e2af68 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xb44>
100e2b0ac:     	ldr	x8, [x26, #0x8]
100e2b0b0:     	ldr	x8, [x8, #0x30]
100e2b0b4:     	mov	x0, x26
100e2b0b8:     	blr	x8
100e2b0bc:     	cbnz	x25, 0x100e2af6c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xb48>
100e2b0c0:     	ldr	q0, [x22, #0x60]
100e2b0c4:     	stur	q0, [x29, #-0xa0]
100e2b0c8:     	ldr	x8, [x22, #0x70]
100e2b0cc:     	stur	x8, [x29, #-0x90]
100e2b0d0:     	stp	xzr, xzr, [x22, #0x68]
100e2b0d4:     	str	xzr, [x22, #0x60]
100e2b0d8:     	ldr	x8, [x20]
100e2b0dc:     	subs	x8, x8, #0x1
100e2b0e0:     	str	x8, [x20]
100e2b0e4:     	b.eq	0x100e2b360 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xf3c>
100e2b0e8:     	mov	w1, #0x6a               ; =106
100e2b0ec:     	b	0x100e2b140 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xd1c>
100e2b0f0:     	ldr	x8, [x20, #0x8]
100e2b0f4:     	ldr	x8, [x8, #0x30]
100e2b0f8:     	mov	x0, x20
100e2b0fc:     	blr	x8
100e2b100:     	ldr	x8, [x25]
100e2b104:     	subs	x8, x8, #0x1
100e2b108:     	str	x8, [x25]
100e2b10c:     	b.ne	0x100e2afa8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xb84>
100e2b110:     	ldr	x8, [x25, #0x8]
100e2b114:     	ldr	x8, [x8, #0x30]
100e2b118:     	mov	x0, x25
100e2b11c:     	blr	x8
100e2b120:     	cbnz	x24, 0x100e2afac <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xb88>
100e2b124:     	ldr	q0, [x22, #0x60]
100e2b128:     	stur	q0, [x29, #-0xa0]
100e2b12c:     	ldr	x8, [x22, #0x70]
100e2b130:     	stur	x8, [x29, #-0x90]
100e2b134:     	stp	xzr, xzr, [x22, #0x68]
100e2b138:     	str	xzr, [x22, #0x60]
100e2b13c:     	mov	w1, #0x65               ; =101
100e2b140:     	ldur	q0, [x29, #-0xa0]
100e2b144:     	stur	q0, [x29, #-0x80]
100e2b148:     	ldur	x8, [x29, #-0x90]
100e2b14c:     	stur	x8, [x29, #-0x70]
100e2b150:     	stp	xzr, xzr, [x29, #-0x98]
100e2b154:     	stur	xzr, [x29, #-0xa0]
100e2b158:     	ldr	x24, [x22, #0x140]
100e2b15c:     	cbz	x24, 0x100e2b16c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xd48>
100e2b160:     	ldr	x8, [x24]
100e2b164:     	add	x8, x8, #0x1
100e2b168:     	str	x8, [x24]
100e2b16c:     	ldur	x20, [x29, #-0x70]
100e2b170:     	mov	x0, x23
100e2b174:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e2b178:     	cbz	x20, 0x100e2b18c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xd68>
100e2b17c:     	str	x20, [x0, #0x10]
100e2b180:     	ldr	x8, [x20]
100e2b184:     	add	x8, x8, #0x1
100e2b188:     	str	x8, [x20]
100e2b18c:     	ldur	x8, [x29, #-0x70]
100e2b190:     	cbz	x8, 0x100e2b1bc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xd98>
100e2b194:     	ldr	x9, [x8]
100e2b198:     	subs	x9, x9, #0x1
100e2b19c:     	str	x9, [x8]
100e2b1a0:     	b.ne	0x100e2b1bc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xd98>
100e2b1a4:     	ldr	x9, [x8, #0x8]
100e2b1a8:     	ldr	x9, [x9, #0x30]
100e2b1ac:     	mov	x20, x0
100e2b1b0:     	mov	x0, x8
100e2b1b4:     	blr	x9
100e2b1b8:     	mov	x0, x20
100e2b1bc:     	stur	x0, [x29, #-0x70]
100e2b1c0:     	sub	x1, x29, #0x80
100e2b1c4:     	mov	x0, x22
100e2b1c8:     	bl	0x100e285a8 <_PUBLISH_CURRENT_EXCEPTION>
100e2b1cc:     	ldr	x8, [x22, #0x140]
100e2b1d0:     	ldr	x1, [x8, #0x8]
100e2b1d4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2b1d8:     	ldr	x8, [x8, #0xe0]
100e2b1dc:     	ldr	x2, [x8]
100e2b1e0:     	mov	x0, x22
100e2b1e4:     	bl	0x100e286e8 <_EXCEPTION_MATCH_BOOL>
100e2b1e8:     	cbz	w0, 0x100e2b248 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xe24>
100e2b1ec:     	ldr	x20, [x22, #0x140]
100e2b1f0:     	ldr	x8, [x20]
100e2b1f4:     	add	x8, x8, #0x1
100e2b1f8:     	str	x8, [x20]
100e2b1fc:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e2b200:     	cbz	x0, 0x100e2b5f0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x11cc>
100e2b204:     	mov	x1, x0
100e2b208:     	mov	w8, #0x6d               ; =109
100e2b20c:     	str	w8, [x23, #0x28]
100e2b210:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2b214:     	ldr	x2, [x8, #0xff8]
100e2b218:     	mov	x0, x22
100e2b21c:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e2b220:     	cbz	x0, 0x100e2b27c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xe58>
100e2b224:     	stur	x0, [x29, #-0xa0]
100e2b228:     	ldr	x8, [x20]
100e2b22c:     	add	x8, x8, #0x1
100e2b230:     	str	x8, [x20]
100e2b234:     	sub	x1, x29, #0xa0
100e2b238:     	mov	x0, x22
100e2b23c:     	mov	x2, x20
100e2b240:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
100e2b244:     	b	0x100e2b294 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xe70>
100e2b248:     	sub	x1, x29, #0xa0
100e2b24c:     	mov	x0, x22
100e2b250:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e2b254:     	tbz	w0, #0x0, 0x100e2b608 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x11e4>
100e2b258:     	mov	w20, #0x0               ; =0
100e2b25c:     	ldur	x8, [x29, #-0x90]
100e2b260:     	cbz	x8, 0x100e2b2e0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xebc>
100e2b264:     	ldr	x9, [x8, #0x18]
100e2b268:     	cmp	x9, x23
100e2b26c:     	b.ne	0x100e2b2e0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xebc>
100e2b270:     	ldr	w8, [x8, #0x24]
100e2b274:     	str	w8, [x23, #0x28]
100e2b278:     	b	0x100e2b2e0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xebc>
100e2b27c:     	ldr	q0, [x22, #0x60]
100e2b280:     	stur	q0, [x29, #-0xa0]
100e2b284:     	ldr	x8, [x22, #0x70]
100e2b288:     	stur	x8, [x29, #-0x90]
100e2b28c:     	stp	xzr, xzr, [x22, #0x68]
100e2b290:     	str	xzr, [x22, #0x60]
100e2b294:     	ldur	q0, [x29, #-0xa0]
100e2b298:     	str	q0, [sp, #0xb0]
100e2b29c:     	ldur	x8, [x29, #-0x90]
100e2b2a0:     	str	x8, [sp, #0xc0]
100e2b2a4:     	stp	xzr, xzr, [x29, #-0x98]
100e2b2a8:     	stur	xzr, [x29, #-0xa0]
100e2b2ac:     	ldr	x8, [x20]
100e2b2b0:     	subs	x8, x8, #0x1
100e2b2b4:     	str	x8, [x20]
100e2b2b8:     	b.ne	0x100e2b2cc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xea8>
100e2b2bc:     	ldr	x8, [x20, #0x8]
100e2b2c0:     	ldr	x8, [x8, #0x30]
100e2b2c4:     	mov	x0, x20
100e2b2c8:     	blr	x8
100e2b2cc:     	ldr	q0, [sp, #0xb0]
100e2b2d0:     	stur	q0, [x29, #-0xa0]
100e2b2d4:     	ldr	x8, [sp, #0xc0]
100e2b2d8:     	stur	x8, [x29, #-0x90]
100e2b2dc:     	mov	w20, #0x6d              ; =109
100e2b2e0:     	ldur	q0, [x29, #-0xa0]
100e2b2e4:     	str	q0, [sp, #0x90]
100e2b2e8:     	ldur	x8, [x29, #-0x90]
100e2b2ec:     	str	x8, [sp, #0xa0]
100e2b2f0:     	stp	xzr, xzr, [x29, #-0x98]
100e2b2f4:     	stur	xzr, [x29, #-0xa0]
100e2b2f8:     	ldr	x0, [x22, #0x140]
100e2b2fc:     	str	x24, [x22, #0x140]
100e2b300:     	cbz	x0, 0x100e2b320 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xefc>
100e2b304:     	ldr	x8, [x0]
100e2b308:     	subs	x8, x8, #0x1
100e2b30c:     	str	x8, [x0]
100e2b310:     	b.ne	0x100e2b320 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xefc>
100e2b314:     	ldr	x8, [x0, #0x8]
100e2b318:     	ldr	x8, [x8, #0x30]
100e2b31c:     	blr	x8
100e2b320:     	mov	x25, #0x0               ; =0
100e2b324:     	mov	x27, #0x0               ; =0
100e2b328:     	mov	x26, #0x0               ; =0
100e2b32c:     	mov	x28, #0x0               ; =0
100e2b330:     	mov	x24, #0x0               ; =0
100e2b334:     	ldr	q0, [sp, #0x90]
100e2b338:     	stur	q0, [x29, #-0xa0]
100e2b33c:     	ldr	x8, [sp, #0xa0]
100e2b340:     	stur	x8, [x29, #-0x90]
100e2b344:     	b	0x100e2a764 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x340>
100e2b348:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2b34c:     	ldr	x2, [x8, #0xf90]
100e2b350:     	sub	x1, x29, #0xa0
100e2b354:     	mov	x0, x22
100e2b358:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2b35c:     	b	0x100e2a634 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x210>
100e2b360:     	ldr	x8, [x20, #0x8]
100e2b364:     	ldr	x8, [x8, #0x30]
100e2b368:     	mov	x0, x20
100e2b36c:     	blr	x8
100e2b370:     	mov	w1, #0x6a               ; =106
100e2b374:     	b	0x100e2b140 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xd1c>
100e2b378:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2b37c:     	ldr	x2, [x8, #0xf90]
100e2b380:     	sub	x1, x29, #0xa0
100e2b384:     	mov	x0, x22
100e2b388:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2b38c:     	ldr	x8, [x24]
100e2b390:     	subs	x8, x8, #0x1
100e2b394:     	str	x8, [x24]
100e2b398:     	b.ne	0x100e2a634 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x210>
100e2b39c:     	b	0x100e2a624 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x200>
100e2b3a0:     	mov	w25, #0x1               ; =1
100e2b3a4:     	b	0x100e2b3f8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xfd4>
100e2b3a8:     	ldr	x9, [x8, #0x70]
100e2b3ac:     	cbz	x9, 0x100e2b3c4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xfa0>
100e2b3b0:     	ldr	x9, [x9]
100e2b3b4:     	cbz	x9, 0x100e2b3c4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xfa0>
100e2b3b8:     	mov	x20, x0
100e2b3bc:     	blr	x9
100e2b3c0:     	b	0x100e2b3e0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xfbc>
100e2b3c4:     	mov	x20, x0
100e2b3c8:     	ldr	x8, [x8, #0x68]
100e2b3cc:     	cbz	x8, 0x100e2b3e8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xfc4>
100e2b3d0:     	ldr	x8, [x8]
100e2b3d4:     	cbz	x8, 0x100e2b3e8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xfc4>
100e2b3d8:     	mov	x0, x20
100e2b3dc:     	blr	x8
100e2b3e0:     	cmp	x0, #0x0
100e2b3e4:     	b.le	0x100e2b3f0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xfcc>
100e2b3e8:     	mov	w25, #0x1               ; =1
100e2b3ec:     	b	0x100e2b3f4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xfd0>
100e2b3f0:     	csetm	w25, ne
100e2b3f4:     	mov	x0, x20
100e2b3f8:     	ldr	x8, [x0]
100e2b3fc:     	subs	x8, x8, #0x1
100e2b400:     	str	x8, [x0]
100e2b404:     	b.ne	0x100e2b414 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xff0>
100e2b408:     	ldr	x8, [x0, #0x8]
100e2b40c:     	ldr	x8, [x8, #0x30]
100e2b410:     	blr	x8
100e2b414:     	cbz	w25, 0x100e2b450 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x102c>
100e2b418:     	cmn	w25, #0x1
100e2b41c:     	b.ne	0x100e2b4a0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x107c>
100e2b420:     	mov	x25, #0x0               ; =0
100e2b424:     	mov	x27, #0x0               ; =0
100e2b428:     	mov	x26, #0x0               ; =0
100e2b42c:     	mov	x28, #0x0               ; =0
100e2b430:     	ldr	q0, [x22, #0x60]
100e2b434:     	stur	q0, [x29, #-0xa0]
100e2b438:     	ldr	x8, [x22, #0x70]
100e2b43c:     	stur	x8, [x29, #-0x90]
100e2b440:     	stp	xzr, xzr, [x22, #0x68]
100e2b444:     	str	xzr, [x22, #0x60]
100e2b448:     	mov	w20, #0x6f              ; =111
100e2b44c:     	b	0x100e2a764 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x340>
100e2b450:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e2b454:     	cbz	x0, 0x100e2bbb8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1794>
100e2b458:     	mov	x1, x0
100e2b45c:     	mov	w8, #0x70               ; =112
100e2b460:     	str	w8, [x23, #0x28]
100e2b464:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2b468:     	ldr	x2, [x8, #0x8]
100e2b46c:     	mov	x0, x22
100e2b470:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e2b474:     	cbz	x0, 0x100e2b4f0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x10cc>
100e2b478:     	stur	x0, [x29, #-0xa0]
100e2b47c:     	sub	x1, x29, #0xa0
100e2b480:     	mov	x0, x22
100e2b484:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e2b488:     	mov	x25, #0x0               ; =0
100e2b48c:     	mov	x27, #0x0               ; =0
100e2b490:     	mov	x26, #0x0               ; =0
100e2b494:     	mov	x28, #0x0               ; =0
100e2b498:     	mov	w20, #0x70              ; =112
100e2b49c:     	b	0x100e2a764 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x340>
100e2b4a0:     	mov	w8, #0x71               ; =113
100e2b4a4:     	str	w8, [x23, #0x28]
100e2b4a8:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2b4ac:     	ldr	x2, [x8, #0x10]
100e2b4b0:     	mov	x0, x22
100e2b4b4:     	mov	x1, x24
100e2b4b8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e2b4bc:     	cbnz	x0, 0x100e2b618 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x11f4>
100e2b4c0:     	mov	x25, #0x0               ; =0
100e2b4c4:     	mov	x27, #0x0               ; =0
100e2b4c8:     	mov	x26, #0x0               ; =0
100e2b4cc:     	mov	x28, #0x0               ; =0
100e2b4d0:     	ldr	q0, [x22, #0x60]
100e2b4d4:     	stur	q0, [x29, #-0xa0]
100e2b4d8:     	ldr	x8, [x22, #0x70]
100e2b4dc:     	stur	x8, [x29, #-0x90]
100e2b4e0:     	stp	xzr, xzr, [x22, #0x68]
100e2b4e4:     	str	xzr, [x22, #0x60]
100e2b4e8:     	mov	w20, #0x71              ; =113
100e2b4ec:     	b	0x100e2a764 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x340>
100e2b4f0:     	mov	x25, #0x0               ; =0
100e2b4f4:     	mov	x27, #0x0               ; =0
100e2b4f8:     	mov	x26, #0x0               ; =0
100e2b4fc:     	mov	x28, #0x0               ; =0
100e2b500:     	ldr	q0, [x22, #0x60]
100e2b504:     	stur	q0, [x29, #-0xa0]
100e2b508:     	ldr	x8, [x22, #0x70]
100e2b50c:     	stur	x8, [x29, #-0x90]
100e2b510:     	stp	xzr, xzr, [x22, #0x68]
100e2b514:     	str	xzr, [x22, #0x60]
100e2b518:     	mov	w20, #0x70              ; =112
100e2b51c:     	b	0x100e2a764 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x340>
100e2b520:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2b524:     	ldr	x2, [x8, #0xf38]
100e2b528:     	sub	x1, x29, #0xa0
100e2b52c:     	mov	x0, x22
100e2b530:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2b534:     	b	0x100e2ae38 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xa14>
100e2b538:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2b53c:     	ldr	x1, [x8, #0xfb8]
100e2b540:     	bl	0x100e24e9c <_GET_STRING_DICT_VALUE>
100e2b544:     	mov	x20, x0
100e2b548:     	b	0x100e2b588 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1164>
100e2b54c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2b550:     	ldr	x1, [x8, #0xfc0]
100e2b554:     	bl	0x100e24e9c <_GET_STRING_DICT_VALUE>
100e2b558:     	mov	x1, x0
100e2b55c:     	b	0x100e2b5d0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x11ac>
100e2b560:     	adrp	x20, 0x102622000 <__MergedGlobals.111+0x168>
100e2b564:     	add	x20, x20, #0xe10
100e2b568:     	ldr	x1, [x20, #0x1a8]
100e2b56c:     	ldr	x2, [x1, #0x18]
100e2b570:     	mov	x0, x24
100e2b574:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e2b578:     	str	x0, [x20]
100e2b57c:     	tbnz	x0, #0x3f, 0x100e2b58c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1168>
100e2b580:     	add	x8, x26, x0, lsl #4
100e2b584:     	ldr	x20, [x8, #0x8]
100e2b588:     	cbnz	x20, 0x100e2ab78 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x754>
100e2b58c:     	sub	x1, x29, #0xa0
100e2b590:     	sub	x2, x29, #0x80
100e2b594:     	mov	x0, x22
100e2b598:     	bl	0x1024c266c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file.cold.1>
100e2b59c:     	tbnz	w0, #0x0, 0x100e2b13c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xd18>
100e2b5a0:     	ldur	x20, [x29, #-0x80]
100e2b5a4:     	b	0x100e2ab78 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x754>
100e2b5a8:     	adrp	x21, 0x102622000 <__MergedGlobals.111+0x168>
100e2b5ac:     	add	x21, x21, #0xe18
100e2b5b0:     	ldr	x1, [x21, #0x1a8]
100e2b5b4:     	ldr	x2, [x1, #0x18]
100e2b5b8:     	mov	x0, x24
100e2b5bc:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e2b5c0:     	str	x0, [x21]
100e2b5c4:     	tbnz	x0, #0x3f, 0x100e2b5d4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x11b0>
100e2b5c8:     	add	x8, x25, x0, lsl #4
100e2b5cc:     	ldr	x1, [x8, #0x8]
100e2b5d0:     	cbnz	x1, 0x100e2ac04 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x7e0>
100e2b5d4:     	sub	x1, x29, #0xa0
100e2b5d8:     	sub	x2, x29, #0x80
100e2b5dc:     	mov	x0, x22
100e2b5e0:     	bl	0x1024c270c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file.cold.2>
100e2b5e4:     	tbnz	w0, #0x0, 0x100e2b13c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xd18>
100e2b5e8:     	ldur	x1, [x29, #-0x80]
100e2b5ec:     	b	0x100e2ac04 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x7e0>
100e2b5f0:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2b5f4:     	ldr	x2, [x8, #0xf38]
100e2b5f8:     	sub	x1, x29, #0xa0
100e2b5fc:     	mov	x0, x22
100e2b600:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2b604:     	b	0x100e2b294 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xe70>
100e2b608:     	mov	w20, #0x64              ; =100
100e2b60c:     	ldur	x8, [x29, #-0x90]
100e2b610:     	cbnz	x8, 0x100e2b264 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xe40>
100e2b614:     	b	0x100e2b2e0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0xebc>
100e2b618:     	mov	x20, x0
100e2b61c:     	bl	0x1024c22e4 <_MAKE_ITERATOR>
100e2b620:     	str	x0, [sp, #0x58]
100e2b624:     	ldr	x8, [x20]
100e2b628:     	subs	x8, x8, #0x1
100e2b62c:     	str	x8, [x20]
100e2b630:     	b.ne	0x100e2b644 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1220>
100e2b634:     	mov	x0, x20
100e2b638:     	ldr	x8, [x20, #0x8]
100e2b63c:     	ldr	x8, [x8, #0x30]
100e2b640:     	blr	x8
100e2b644:     	ldr	x8, [sp, #0x58]
100e2b648:     	cbz	x8, 0x100e2b4c0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x109c>
100e2b64c:     	ldr	x8, [sp, #0x58]
100e2b650:     	ldr	x8, [x8, #0x8]
100e2b654:     	ldr	x8, [x8, #0xe0]
100e2b658:     	cbz	x8, 0x100e2bc2c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1808>
100e2b65c:     	mov	x20, #0x0               ; =0
100e2b660:     	mov	w26, #0x72              ; =114
100e2b664:     	adrp	x27, 0x102623000 <__MergedGlobals.114+0x330>
100e2b668:     	b	0x100e2b688 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1264>
100e2b66c:     	cmp	w20, #0x1
100e2b670:     	b.ne	0x100e2b934 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1510>
100e2b674:     	ldr	x8, [sp, #0x58]
100e2b678:     	ldr	x8, [x8, #0x8]
100e2b67c:     	ldr	x8, [x8, #0xe0]
100e2b680:     	mov	x20, x21
100e2b684:     	cbz	x8, 0x100e2bc30 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x180c>
100e2b688:     	ldr	x0, [sp, #0x58]
100e2b68c:     	blr	x8
100e2b690:     	cbz	x0, 0x100e2b894 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1470>
100e2b694:     	mov	x21, x0
100e2b698:     	cbz	x20, 0x100e2b6ec <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x12c8>
100e2b69c:     	ldr	x8, [x20]
100e2b6a0:     	subs	x8, x8, #0x1
100e2b6a4:     	str	x8, [x20]
100e2b6a8:     	b.ne	0x100e2b6bc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1298>
100e2b6ac:     	ldr	x8, [x20, #0x8]
100e2b6b0:     	ldr	x8, [x8, #0x30]
100e2b6b4:     	mov	x0, x20
100e2b6b8:     	blr	x8
100e2b6bc:     	ldr	x8, [x21]
100e2b6c0:     	add	x8, x8, #0x1
100e2b6c4:     	str	x8, [x21]
100e2b6c8:     	ldr	x8, [x20]
100e2b6cc:     	subs	x8, x8, #0x1
100e2b6d0:     	str	x8, [x20]
100e2b6d4:     	b.ne	0x100e2b6f8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x12d4>
100e2b6d8:     	ldr	x8, [x20, #0x8]
100e2b6dc:     	ldr	x8, [x8, #0x30]
100e2b6e0:     	mov	x0, x20
100e2b6e4:     	blr	x8
100e2b6e8:     	b	0x100e2b6f8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x12d4>
100e2b6ec:     	ldr	x8, [x21]
100e2b6f0:     	add	x8, x8, #0x1
100e2b6f4:     	str	x8, [x21]
100e2b6f8:     	str	w26, [x23, #0x28]
100e2b6fc:     	ldr	x2, [x27, #0x18]
100e2b700:     	mov	x0, x22
100e2b704:     	mov	x1, x21
100e2b708:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e2b70c:     	cbz	x0, 0x100e2b868 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1444>
100e2b710:     	mov	x20, x0
100e2b714:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2b718:     	ldr	x1, [x8, #0x20]
100e2b71c:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
100e2b720:     	mov	x25, x0
100e2b724:     	ldr	x8, [x20]
100e2b728:     	subs	x8, x8, #0x1
100e2b72c:     	str	x8, [x20]
100e2b730:     	b.ne	0x100e2b744 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1320>
100e2b734:     	ldr	x8, [x20, #0x8]
100e2b738:     	ldr	x8, [x8, #0x30]
100e2b73c:     	mov	x0, x20
100e2b740:     	blr	x8
100e2b744:     	cmp	w25, #0x1
100e2b748:     	b.eq	0x100e2b674 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1250>
100e2b74c:     	cmn	w25, #0x1
100e2b750:     	b.eq	0x100e2b868 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1444>
100e2b754:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2b758:     	ldr	x2, [x8, #0x28]
100e2b75c:     	mov	x0, x22
100e2b760:     	mov	x1, x21
100e2b764:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2b768:     	mov	x25, x0
100e2b76c:     	cbz	x0, 0x100e2b940 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x151c>
100e2b770:     	mov	w8, #0x74               ; =116
100e2b774:     	str	w8, [x23, #0x28]
100e2b778:     	adrp	x9, 0x102623000 <__MergedGlobals.114+0x330>
100e2b77c:     	add	x9, x9, #0x30
100e2b780:     	ldp	x8, x3, [x9]
100e2b784:     	add	x2, x8, #0x18
100e2b788:     	mov	x0, x22
100e2b78c:     	mov	x1, x25
100e2b790:     	bl	0x10241b5fc <_CALL_FUNCTION_WITH_ARGS1_VECTORCALL>
100e2b794:     	mov	x20, x0
100e2b798:     	ldr	x8, [x25]
100e2b79c:     	subs	x8, x8, #0x1
100e2b7a0:     	str	x8, [x25]
100e2b7a4:     	b.ne	0x100e2b7b8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1394>
100e2b7a8:     	ldr	x8, [x25, #0x8]
100e2b7ac:     	ldr	x8, [x8, #0x30]
100e2b7b0:     	mov	x0, x25
100e2b7b4:     	blr	x8
100e2b7b8:     	cbz	x20, 0x100e2b93c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1518>
100e2b7bc:     	mov	x0, x20
100e2b7c0:     	bl	0x100e250c0 <_CHECK_IF_TRUE>
100e2b7c4:     	cmp	w0, #0x1
100e2b7c8:     	b.eq	0x100e2b804 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x13e0>
100e2b7cc:     	cmn	w0, #0x1
100e2b7d0:     	b.eq	0x100e2bae4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x16c0>
100e2b7d4:     	ldr	x8, [x20]
100e2b7d8:     	subs	x8, x8, #0x1
100e2b7dc:     	str	x8, [x20]
100e2b7e0:     	b.ne	0x100e2b7f4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x13d0>
100e2b7e4:     	ldr	x8, [x20, #0x8]
100e2b7e8:     	ldr	x8, [x8, #0x30]
100e2b7ec:     	mov	x0, x20
100e2b7f0:     	blr	x8
100e2b7f4:     	ldr	x20, [x28, #0x48]
100e2b7f8:     	ldr	x8, [x20]
100e2b7fc:     	add	x8, x8, #0x1
100e2b800:     	str	x8, [x20]
100e2b804:     	mov	x0, x20
100e2b808:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e2b80c:     	mov	x25, x0
100e2b810:     	ldr	x8, [x20]
100e2b814:     	subs	x8, x8, #0x1
100e2b818:     	str	x8, [x20]
100e2b81c:     	b.ne	0x100e2b830 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x140c>
100e2b820:     	ldr	x8, [x20, #0x8]
100e2b824:     	ldr	x8, [x8, #0x30]
100e2b828:     	mov	x0, x20
100e2b82c:     	blr	x8
100e2b830:     	cbz	x25, 0x100e2b940 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x151c>
100e2b834:     	ldr	x1, [x28, #0x258]
100e2b838:     	mov	x0, x25
100e2b83c:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
100e2b840:     	mov	x20, x0
100e2b844:     	ldr	x8, [x25]
100e2b848:     	subs	x8, x8, #0x1
100e2b84c:     	str	x8, [x25]
100e2b850:     	b.ne	0x100e2b66c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1248>
100e2b854:     	ldr	x8, [x25, #0x8]
100e2b858:     	ldr	x8, [x8, #0x30]
100e2b85c:     	mov	x0, x25
100e2b860:     	blr	x8
100e2b864:     	b	0x100e2b66c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1248>
100e2b868:     	mov	x25, #0x0               ; =0
100e2b86c:     	mov	x27, #0x0               ; =0
100e2b870:     	mov	x26, #0x0               ; =0
100e2b874:     	ldr	q0, [x22, #0x60]
100e2b878:     	stur	q0, [x29, #-0xa0]
100e2b87c:     	ldr	x8, [x22, #0x70]
100e2b880:     	stur	x8, [x29, #-0x90]
100e2b884:     	stp	xzr, xzr, [x22, #0x68]
100e2b888:     	str	xzr, [x22, #0x60]
100e2b88c:     	mov	w20, #0x72              ; =114
100e2b890:     	b	0x100e2b964 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1540>
100e2b894:     	mov	x21, x20
100e2b898:     	mov	x0, x22
100e2b89c:     	bl	0x100e2c298 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e2b8a0:     	tbz	w0, #0x0, 0x100e2bc4c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1828>
100e2b8a4:     	cbz	x21, 0x100e2b8c8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x14a4>
100e2b8a8:     	ldr	x8, [x21]
100e2b8ac:     	subs	x8, x8, #0x1
100e2b8b0:     	str	x8, [x21]
100e2b8b4:     	b.ne	0x100e2b8c8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x14a4>
100e2b8b8:     	mov	x0, x21
100e2b8bc:     	ldr	x8, [x21, #0x8]
100e2b8c0:     	ldr	x8, [x8, #0x30]
100e2b8c4:     	blr	x8
100e2b8c8:     	ldr	x9, [sp, #0x58]
100e2b8cc:     	ldr	x8, [x9]
100e2b8d0:     	subs	x8, x8, #0x1
100e2b8d4:     	str	x8, [x9]
100e2b8d8:     	b.ne	0x100e2b8ec <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x14c8>
100e2b8dc:     	ldr	x0, [sp, #0x58]
100e2b8e0:     	ldr	x8, [x0, #0x8]
100e2b8e4:     	ldr	x8, [x8, #0x30]
100e2b8e8:     	blr	x8
100e2b8ec:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e2b8f0:     	cbz	x0, 0x100e2bfcc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1ba8>
100e2b8f4:     	mov	x1, x0
100e2b8f8:     	mov	w8, #0x7e               ; =126
100e2b8fc:     	str	w8, [x23, #0x28]
100e2b900:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2b904:     	ldr	x2, [x8, #0x78]
100e2b908:     	mov	x0, x22
100e2b90c:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e2b910:     	cbz	x0, 0x100e2bb2c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1708>
100e2b914:     	stur	x0, [x29, #-0xa0]
100e2b918:     	sub	x1, x29, #0xa0
100e2b91c:     	mov	x0, x22
100e2b920:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e2b924:     	mov	x25, #0x0               ; =0
100e2b928:     	mov	x27, #0x0               ; =0
100e2b92c:     	mov	x26, #0x0               ; =0
100e2b930:     	b	0x100e2bb50 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x172c>
100e2b934:     	cmn	w20, #0x1
100e2b938:     	b.ne	0x100e2b9dc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x15b8>
100e2b93c:     	mov	x25, #0x0               ; =0
100e2b940:     	mov	x27, #0x0               ; =0
100e2b944:     	mov	x26, #0x0               ; =0
100e2b948:     	ldr	q0, [x22, #0x60]
100e2b94c:     	stur	q0, [x29, #-0xa0]
100e2b950:     	ldr	x8, [x22, #0x70]
100e2b954:     	stur	x8, [x29, #-0x90]
100e2b958:     	stp	xzr, xzr, [x22, #0x68]
100e2b95c:     	str	xzr, [x22, #0x60]
100e2b960:     	mov	w20, #0x74              ; =116
100e2b964:     	ldur	q0, [x29, #-0xa0]
100e2b968:     	stur	q0, [x29, #-0x80]
100e2b96c:     	ldur	x8, [x29, #-0x90]
100e2b970:     	stur	x8, [x29, #-0x70]
100e2b974:     	stp	xzr, xzr, [x29, #-0x98]
100e2b978:     	stur	xzr, [x29, #-0xa0]
100e2b97c:     	ldr	x8, [x21]
100e2b980:     	subs	x8, x8, #0x1
100e2b984:     	str	x8, [x21]
100e2b988:     	b.ne	0x100e2b99c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1578>
100e2b98c:     	ldr	x8, [x21, #0x8]
100e2b990:     	ldr	x8, [x8, #0x30]
100e2b994:     	mov	x0, x21
100e2b998:     	blr	x8
100e2b99c:     	mov	x28, x21
100e2b9a0:     	ldr	x9, [sp, #0x58]
100e2b9a4:     	ldr	x8, [x9]
100e2b9a8:     	subs	x8, x8, #0x1
100e2b9ac:     	str	x8, [x9]
100e2b9b0:     	b.ne	0x100e2b9c4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x15a0>
100e2b9b4:     	ldr	x0, [sp, #0x58]
100e2b9b8:     	ldr	x8, [x0, #0x8]
100e2b9bc:     	ldr	x8, [x8, #0x30]
100e2b9c0:     	blr	x8
100e2b9c4:     	ldur	q0, [x29, #-0x80]
100e2b9c8:     	stur	q0, [x29, #-0xa0]
100e2b9cc:     	ldur	x8, [x29, #-0x70]
100e2b9d0:     	stur	x8, [x29, #-0x90]
100e2b9d4:     	b	0x100e2a764 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x340>
100e2b9d8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100e2b9dc:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2b9e0:     	ldr	x2, [x8, #0x40]
100e2b9e4:     	mov	x0, x22
100e2b9e8:     	ldr	x1, [sp, #0x68]
100e2b9ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2b9f0:     	cbz	x0, 0x100e2bb5c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1738>
100e2b9f4:     	mov	x20, x0
100e2b9f8:     	mov	w26, #0x76              ; =118
100e2b9fc:     	str	w26, [x23, #0x28]
100e2ba00:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2ba04:     	ldr	x2, [x8, #0x48]
100e2ba08:     	mov	x0, x22
100e2ba0c:     	mov	x1, x21
100e2ba10:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e2ba14:     	cbz	x0, 0x100e2bb6c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1748>
100e2ba18:     	mov	x25, x0
100e2ba1c:     	str	w26, [x23, #0x28]
100e2ba20:     	mov	x0, x22
100e2ba24:     	mov	x1, x20
100e2ba28:     	mov	x2, x25
100e2ba2c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e2ba30:     	mov	x26, x0
100e2ba34:     	ldr	x8, [x20]
100e2ba38:     	subs	x8, x8, #0x1
100e2ba3c:     	str	x8, [x20]
100e2ba40:     	b.eq	0x100e2bbd0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x17ac>
100e2ba44:     	ldr	x8, [x25]
100e2ba48:     	subs	x8, x8, #0x1
100e2ba4c:     	str	x8, [x25]
100e2ba50:     	b.eq	0x100e2bbf0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x17cc>
100e2ba54:     	cbz	x26, 0x100e2bc04 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x17e0>
100e2ba58:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2ba5c:     	ldr	x2, [x8, #0x50]
100e2ba60:     	mov	x0, x22
100e2ba64:     	mov	x1, x21
100e2ba68:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2ba6c:     	cbz	x0, 0x100e2bc90 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x186c>
100e2ba70:     	mov	x20, x0
100e2ba74:     	mov	w8, #0x77               ; =119
100e2ba78:     	str	w8, [x23, #0x28]
100e2ba7c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2ba80:     	add	x8, x8, #0x58
100e2ba84:     	ldp	x9, x3, [x8]
100e2ba88:     	add	x2, x9, #0x18
100e2ba8c:     	mov	x0, x22
100e2ba90:     	mov	x1, x20
100e2ba94:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100e2ba98:     	mov	x27, x0
100e2ba9c:     	ldr	x8, [x20]
100e2baa0:     	subs	x8, x8, #0x1
100e2baa4:     	str	x8, [x20]
100e2baa8:     	b.ne	0x100e2babc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1698>
100e2baac:     	ldr	x8, [x20, #0x8]
100e2bab0:     	ldr	x8, [x8, #0x30]
100e2bab4:     	mov	x0, x20
100e2bab8:     	blr	x8
100e2babc:     	cbz	x27, 0x100e2bc9c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1878>
100e2bac0:     	mov	x0, x27
100e2bac4:     	bl	0x100e250c0 <_CHECK_IF_TRUE>
100e2bac8:     	mov	x1, x27
100e2bacc:     	cmp	w0, #0x1
100e2bad0:     	b.eq	0x100e2bcc4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x18a0>
100e2bad4:     	cmn	w0, #0x1
100e2bad8:     	b.ne	0x100e2bcc0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x189c>
100e2badc:     	mov	x25, #0x0               ; =0
100e2bae0:     	b	0x100e2bd08 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x18e4>
100e2bae4:     	ldr	q0, [x22, #0x60]
100e2bae8:     	stur	q0, [x29, #-0xa0]
100e2baec:     	ldr	x8, [x22, #0x70]
100e2baf0:     	stur	x8, [x29, #-0x90]
100e2baf4:     	stp	xzr, xzr, [x22, #0x68]
100e2baf8:     	str	xzr, [x22, #0x60]
100e2bafc:     	ldr	x8, [x20]
100e2bb00:     	subs	x8, x8, #0x1
100e2bb04:     	str	x8, [x20]
100e2bb08:     	b.ne	0x100e2bb1c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x16f8>
100e2bb0c:     	ldr	x8, [x20, #0x8]
100e2bb10:     	ldr	x8, [x8, #0x30]
100e2bb14:     	mov	x0, x20
100e2bb18:     	blr	x8
100e2bb1c:     	mov	x25, #0x0               ; =0
100e2bb20:     	mov	x27, #0x0               ; =0
100e2bb24:     	mov	x26, #0x0               ; =0
100e2bb28:     	b	0x100e2b960 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x153c>
100e2bb2c:     	mov	x25, #0x0               ; =0
100e2bb30:     	mov	x27, #0x0               ; =0
100e2bb34:     	mov	x26, #0x0               ; =0
100e2bb38:     	ldr	q0, [x22, #0x60]
100e2bb3c:     	stur	q0, [x29, #-0xa0]
100e2bb40:     	ldr	x8, [x22, #0x70]
100e2bb44:     	stur	x8, [x29, #-0x90]
100e2bb48:     	stp	xzr, xzr, [x22, #0x68]
100e2bb4c:     	str	xzr, [x22, #0x60]
100e2bb50:     	mov	w20, #0x7e              ; =126
100e2bb54:     	mov	x28, x21
100e2bb58:     	b	0x100e2a764 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x340>
100e2bb5c:     	mov	x25, #0x0               ; =0
100e2bb60:     	mov	x27, #0x0               ; =0
100e2bb64:     	mov	x26, #0x0               ; =0
100e2bb68:     	b	0x100e2bc0c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x17e8>
100e2bb6c:     	ldr	q0, [x22, #0x60]
100e2bb70:     	stur	q0, [x29, #-0xa0]
100e2bb74:     	ldr	x8, [x22, #0x70]
100e2bb78:     	stur	x8, [x29, #-0x90]
100e2bb7c:     	stp	xzr, xzr, [x22, #0x68]
100e2bb80:     	str	xzr, [x22, #0x60]
100e2bb84:     	ldr	x8, [x20]
100e2bb88:     	subs	x8, x8, #0x1
100e2bb8c:     	str	x8, [x20]
100e2bb90:     	b.ne	0x100e2bba4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1780>
100e2bb94:     	ldr	x8, [x20, #0x8]
100e2bb98:     	ldr	x8, [x8, #0x30]
100e2bb9c:     	mov	x0, x20
100e2bba0:     	blr	x8
100e2bba4:     	mov	x25, #0x0               ; =0
100e2bba8:     	mov	x27, #0x0               ; =0
100e2bbac:     	mov	x26, #0x0               ; =0
100e2bbb0:     	mov	w20, #0x76              ; =118
100e2bbb4:     	b	0x100e2b964 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1540>
100e2bbb8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2bbbc:     	ldr	x2, [x8, #0xf38]
100e2bbc0:     	sub	x1, x29, #0xa0
100e2bbc4:     	mov	x0, x22
100e2bbc8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2bbcc:     	b	0x100e2b488 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1064>
100e2bbd0:     	ldr	x8, [x20, #0x8]
100e2bbd4:     	ldr	x8, [x8, #0x30]
100e2bbd8:     	mov	x0, x20
100e2bbdc:     	blr	x8
100e2bbe0:     	ldr	x8, [x25]
100e2bbe4:     	subs	x8, x8, #0x1
100e2bbe8:     	str	x8, [x25]
100e2bbec:     	b.ne	0x100e2ba54 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1630>
100e2bbf0:     	ldr	x8, [x25, #0x8]
100e2bbf4:     	ldr	x8, [x8, #0x30]
100e2bbf8:     	mov	x0, x25
100e2bbfc:     	blr	x8
100e2bc00:     	cbnz	x26, 0x100e2ba58 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1634>
100e2bc04:     	mov	x25, #0x0               ; =0
100e2bc08:     	mov	x27, #0x0               ; =0
100e2bc0c:     	ldr	q0, [x22, #0x60]
100e2bc10:     	stur	q0, [x29, #-0xa0]
100e2bc14:     	ldr	x8, [x22, #0x70]
100e2bc18:     	stur	x8, [x29, #-0x90]
100e2bc1c:     	stp	xzr, xzr, [x22, #0x68]
100e2bc20:     	str	xzr, [x22, #0x60]
100e2bc24:     	mov	w20, #0x76              ; =118
100e2bc28:     	b	0x100e2b964 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1540>
100e2bc2c:     	mov	x21, #0x0               ; =0
100e2bc30:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e2bc34:     	add	x0, x0, #0x9c7
100e2bc38:     	ldr	x1, [sp, #0x58]
100e2bc3c:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e2bc40:     	mov	x0, x22
100e2bc44:     	bl	0x100e2c298 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e2bc48:     	tbnz	w0, #0x0, 0x100e2b8a4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1480>
100e2bc4c:     	mov	x26, #0x0               ; =0
100e2bc50:     	mov	x27, #0x0               ; =0
100e2bc54:     	mov	x25, #0x0               ; =0
100e2bc58:     	mov	x28, #0x0               ; =0
100e2bc5c:     	ldr	q0, [x22, #0x60]
100e2bc60:     	stur	q0, [x29, #-0xa0]
100e2bc64:     	ldr	x8, [x22, #0x70]
100e2bc68:     	stp	xzr, xzr, [x22, #0x68]
100e2bc6c:     	str	xzr, [x22, #0x60]
100e2bc70:     	stur	x8, [x29, #-0x70]
100e2bc74:     	ldur	q0, [x29, #-0xa0]
100e2bc78:     	stur	q0, [x29, #-0x80]
100e2bc7c:     	stp	xzr, xzr, [x29, #-0x98]
100e2bc80:     	stur	xzr, [x29, #-0xa0]
100e2bc84:     	mov	w20, #0x71              ; =113
100e2bc88:     	cbnz	x21, 0x100e2b97c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1558>
100e2bc8c:     	b	0x100e2b9a0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x157c>
100e2bc90:     	mov	x25, #0x0               ; =0
100e2bc94:     	mov	x27, #0x0               ; =0
100e2bc98:     	b	0x100e2bca0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x187c>
100e2bc9c:     	mov	x25, #0x0               ; =0
100e2bca0:     	ldr	q0, [x22, #0x60]
100e2bca4:     	stur	q0, [x29, #-0xa0]
100e2bca8:     	ldr	x8, [x22, #0x70]
100e2bcac:     	stur	x8, [x29, #-0x90]
100e2bcb0:     	stp	xzr, xzr, [x22, #0x68]
100e2bcb4:     	str	xzr, [x22, #0x60]
100e2bcb8:     	mov	w20, #0x77              ; =119
100e2bcbc:     	b	0x100e2b964 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1540>
100e2bcc0:     	ldr	x1, [x28, #0x50]
100e2bcc4:     	mov	x0, x22
100e2bcc8:     	bl	0x10240cad0 <_BUILTIN_BYTES1>
100e2bccc:     	mov	x25, x0
100e2bcd0:     	cbz	x0, 0x100e2bd08 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x18e4>
100e2bcd4:     	mov	x0, x25
100e2bcd8:     	bl	0x100e250c0 <_CHECK_IF_TRUE>
100e2bcdc:     	cbz	w0, 0x100e2bd28 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1904>
100e2bce0:     	cmn	w0, #0x1
100e2bce4:     	b.ne	0x100e2bd64 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1940>
100e2bce8:     	ldr	q0, [x22, #0x60]
100e2bcec:     	stur	q0, [x29, #-0xa0]
100e2bcf0:     	ldr	x8, [x22, #0x70]
100e2bcf4:     	stur	x8, [x29, #-0x90]
100e2bcf8:     	stp	xzr, xzr, [x22, #0x68]
100e2bcfc:     	str	xzr, [x22, #0x60]
100e2bd00:     	mov	w20, #0x79              ; =121
100e2bd04:     	b	0x100e2b964 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1540>
100e2bd08:     	ldr	q0, [x22, #0x60]
100e2bd0c:     	stur	q0, [x29, #-0xa0]
100e2bd10:     	ldr	x8, [x22, #0x70]
100e2bd14:     	stur	x8, [x29, #-0x90]
100e2bd18:     	stp	xzr, xzr, [x22, #0x68]
100e2bd1c:     	str	xzr, [x22, #0x60]
100e2bd20:     	mov	w20, #0x78              ; =120
100e2bd24:     	b	0x100e2b964 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1540>
100e2bd28:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e2bd2c:     	cbz	x0, 0x100e2c140 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1d1c>
100e2bd30:     	mov	x1, x0
100e2bd34:     	mov	w8, #0x7a               ; =122
100e2bd38:     	str	w8, [x23, #0x28]
100e2bd3c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2bd40:     	ldr	x2, [x8, #0x68]
100e2bd44:     	mov	x0, x22
100e2bd48:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e2bd4c:     	cbz	x0, 0x100e2bdfc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x19d8>
100e2bd50:     	stur	x0, [x29, #-0xa0]
100e2bd54:     	sub	x1, x29, #0xa0
100e2bd58:     	mov	x0, x22
100e2bd5c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e2bd60:     	b	0x100e2be14 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x19f0>
100e2bd64:     	mov	x0, x22
100e2bd68:     	mov	x1, x25
100e2bd6c:     	bl	0x10256fa2c <_BUILTIN_LEN>
100e2bd70:     	cbz	x0, 0x100e2bddc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x19b8>
100e2bd74:     	mov	x20, x0
100e2bd78:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2bd7c:     	ldr	x2, [x8, #0xea8]
100e2bd80:     	mov	x0, x22
100e2bd84:     	ldr	x1, [sp, #0x68]
100e2bd88:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2bd8c:     	cbz	x0, 0x100e2be1c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x19f8>
100e2bd90:     	mov	x28, x0
100e2bd94:     	mov	x0, x20
100e2bd98:     	mov	x1, x28
100e2bd9c:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
100e2bda0:     	str	w0, [sp, #0x54]
100e2bda4:     	ldr	x8, [x20]
100e2bda8:     	subs	x8, x8, #0x1
100e2bdac:     	str	x8, [x20]
100e2bdb0:     	b.eq	0x100e2be4c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1a28>
100e2bdb4:     	ldr	x8, [x28]
100e2bdb8:     	subs	x8, x8, #0x1
100e2bdbc:     	str	x8, [x28]
100e2bdc0:     	b.eq	0x100e2be6c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1a48>
100e2bdc4:     	ldr	w8, [sp, #0x54]
100e2bdc8:     	cmp	w8, #0x1
100e2bdcc:     	b.eq	0x100e2be88 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1a64>
100e2bdd0:     	ldr	w8, [sp, #0x54]
100e2bdd4:     	cmn	w8, #0x1
100e2bdd8:     	b.ne	0x100e2bec8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1aa4>
100e2bddc:     	ldr	q0, [x22, #0x60]
100e2bde0:     	stur	q0, [x29, #-0xa0]
100e2bde4:     	ldr	x8, [x22, #0x70]
100e2bde8:     	stur	x8, [x29, #-0x90]
100e2bdec:     	stp	xzr, xzr, [x22, #0x68]
100e2bdf0:     	str	xzr, [x22, #0x60]
100e2bdf4:     	mov	w20, #0x7b              ; =123
100e2bdf8:     	b	0x100e2b964 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1540>
100e2bdfc:     	ldr	q0, [x22, #0x60]
100e2be00:     	stur	q0, [x29, #-0xa0]
100e2be04:     	ldr	x8, [x22, #0x70]
100e2be08:     	stur	x8, [x29, #-0x90]
100e2be0c:     	stp	xzr, xzr, [x22, #0x68]
100e2be10:     	str	xzr, [x22, #0x60]
100e2be14:     	mov	w20, #0x7a              ; =122
100e2be18:     	b	0x100e2b964 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1540>
100e2be1c:     	ldr	q0, [x22, #0x60]
100e2be20:     	stur	q0, [x29, #-0xa0]
100e2be24:     	ldr	x8, [x22, #0x70]
100e2be28:     	stur	x8, [x29, #-0x90]
100e2be2c:     	stp	xzr, xzr, [x22, #0x68]
100e2be30:     	str	xzr, [x22, #0x60]
100e2be34:     	ldr	x8, [x20]
100e2be38:     	subs	x8, x8, #0x1
100e2be3c:     	str	x8, [x20]
100e2be40:     	b.eq	0x100e2bfb4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1b90>
100e2be44:     	mov	w20, #0x7b              ; =123
100e2be48:     	b	0x100e2b964 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1540>
100e2be4c:     	ldr	x8, [x20, #0x8]
100e2be50:     	ldr	x8, [x8, #0x30]
100e2be54:     	mov	x0, x20
100e2be58:     	blr	x8
100e2be5c:     	ldr	x8, [x28]
100e2be60:     	subs	x8, x8, #0x1
100e2be64:     	str	x8, [x28]
100e2be68:     	b.ne	0x100e2bdc4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x19a0>
100e2be6c:     	ldr	x8, [x28, #0x8]
100e2be70:     	ldr	x8, [x8, #0x30]
100e2be74:     	mov	x0, x28
100e2be78:     	blr	x8
100e2be7c:     	ldr	w8, [sp, #0x54]
100e2be80:     	cmp	w8, #0x1
100e2be84:     	b.ne	0x100e2bdd0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x19ac>
100e2be88:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e2be8c:     	cbz	x0, 0x100e2c158 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1d34>
100e2be90:     	mov	x1, x0
100e2be94:     	mov	w8, #0x7c               ; =124
100e2be98:     	str	w8, [x23, #0x28]
100e2be9c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2bea0:     	ldr	x2, [x8, #0x70]
100e2bea4:     	mov	x0, x22
100e2bea8:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e2beac:     	cbz	x0, 0x100e2c120 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1cfc>
100e2beb0:     	stur	x0, [x29, #-0xa0]
100e2beb4:     	sub	x1, x29, #0xa0
100e2beb8:     	mov	x0, x22
100e2bebc:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e2bec0:     	mov	w20, #0x7c              ; =124
100e2bec4:     	b	0x100e2b964 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1540>
100e2bec8:     	mov	x0, x22
100e2becc:     	mov	w1, #0x2                ; =2
100e2bed0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e2bed4:     	ldr	x8, [x26]
100e2bed8:     	add	x8, x8, #0x1
100e2bedc:     	str	x8, [x26]
100e2bee0:     	str	x26, [x0, #0x18]
100e2bee4:     	ldr	x8, [x25]
100e2bee8:     	add	x8, x8, #0x1
100e2beec:     	str	x8, [x25]
100e2bef0:     	mov	x20, x0
100e2bef4:     	str	x25, [x0, #0x20]
100e2bef8:     	ldr	x8, [x21]
100e2befc:     	subs	x8, x8, #0x1
100e2bf00:     	str	x8, [x21]
100e2bf04:     	b.eq	0x100e2bfe4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1bc0>
100e2bf08:     	ldr	x9, [sp, #0x58]
100e2bf0c:     	ldr	x8, [x9]
100e2bf10:     	subs	x8, x8, #0x1
100e2bf14:     	str	x8, [x9]
100e2bf18:     	b.eq	0x100e2c008 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1be4>
100e2bf1c:     	ldr	x0, [x22, #0x38]
100e2bf20:     	bl	0x100e25660 <_popFrameStack>
100e2bf24:     	ldr	x8, [x24]
100e2bf28:     	subs	x8, x8, #0x1
100e2bf2c:     	str	x8, [x24]
100e2bf30:     	b.eq	0x100e2c030 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1c0c>
100e2bf34:     	ldr	x8, [x21]
100e2bf38:     	subs	x8, x8, #0x1
100e2bf3c:     	str	x8, [x21]
100e2bf40:     	b.eq	0x100e2c050 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1c2c>
100e2bf44:     	ldr	x8, [x26]
100e2bf48:     	subs	x8, x8, #0x1
100e2bf4c:     	str	x8, [x26]
100e2bf50:     	b.eq	0x100e2c070 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1c4c>
100e2bf54:     	ldr	x8, [x27]
100e2bf58:     	subs	x8, x8, #0x1
100e2bf5c:     	str	x8, [x27]
100e2bf60:     	b.eq	0x100e2c090 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1c6c>
100e2bf64:     	ldr	x8, [x25]
100e2bf68:     	subs	x8, x8, #0x1
100e2bf6c:     	str	x8, [x25]
100e2bf70:     	b.eq	0x100e2c0b0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1c8c>
100e2bf74:     	ldr	x9, [sp, #0x68]
100e2bf78:     	ldr	x8, [x9]
100e2bf7c:     	subs	x8, x8, #0x1
100e2bf80:     	str	x8, [x9]
100e2bf84:     	b.eq	0x100e2c0d4 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1cb0>
100e2bf88:     	ldr	x9, [sp, #0x60]
100e2bf8c:     	ldr	x8, [x9]
100e2bf90:     	subs	x8, x8, #0x1
100e2bf94:     	str	x8, [x9]
100e2bf98:     	b.eq	0x100e2c0f8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1cd4>
100e2bf9c:     	ldr	x8, [x19]
100e2bfa0:     	subs	x8, x8, #0x1
100e2bfa4:     	str	x8, [x19]
100e2bfa8:     	mov	x0, x20
100e2bfac:     	b.ne	0x100e2aa2c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x608>
100e2bfb0:     	b	0x100e2aa14 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x5f0>
100e2bfb4:     	ldr	x8, [x20, #0x8]
100e2bfb8:     	ldr	x8, [x8, #0x30]
100e2bfbc:     	mov	x0, x20
100e2bfc0:     	blr	x8
100e2bfc4:     	mov	w20, #0x7b              ; =123
100e2bfc8:     	b	0x100e2b964 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1540>
100e2bfcc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2bfd0:     	ldr	x2, [x8, #0xf38]
100e2bfd4:     	sub	x1, x29, #0xa0
100e2bfd8:     	mov	x0, x22
100e2bfdc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2bfe0:     	b	0x100e2b924 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1500>
100e2bfe4:     	mov	x0, x21
100e2bfe8:     	ldr	x8, [x21, #0x8]
100e2bfec:     	ldr	x8, [x8, #0x30]
100e2bff0:     	blr	x8
100e2bff4:     	ldr	x9, [sp, #0x58]
100e2bff8:     	ldr	x8, [x9]
100e2bffc:     	subs	x8, x8, #0x1
100e2c000:     	str	x8, [x9]
100e2c004:     	b.ne	0x100e2bf1c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1af8>
100e2c008:     	ldr	x0, [sp, #0x58]
100e2c00c:     	ldr	x8, [x0, #0x8]
100e2c010:     	ldr	x8, [x8, #0x30]
100e2c014:     	blr	x8
100e2c018:     	ldr	x0, [x22, #0x38]
100e2c01c:     	bl	0x100e25660 <_popFrameStack>
100e2c020:     	ldr	x8, [x24]
100e2c024:     	subs	x8, x8, #0x1
100e2c028:     	str	x8, [x24]
100e2c02c:     	b.ne	0x100e2bf34 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1b10>
100e2c030:     	ldr	x8, [x24, #0x8]
100e2c034:     	ldr	x8, [x8, #0x30]
100e2c038:     	mov	x0, x24
100e2c03c:     	blr	x8
100e2c040:     	ldr	x8, [x21]
100e2c044:     	subs	x8, x8, #0x1
100e2c048:     	str	x8, [x21]
100e2c04c:     	b.ne	0x100e2bf44 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1b20>
100e2c050:     	ldr	x8, [x21, #0x8]
100e2c054:     	ldr	x8, [x8, #0x30]
100e2c058:     	mov	x0, x21
100e2c05c:     	blr	x8
100e2c060:     	ldr	x8, [x26]
100e2c064:     	subs	x8, x8, #0x1
100e2c068:     	str	x8, [x26]
100e2c06c:     	b.ne	0x100e2bf54 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1b30>
100e2c070:     	ldr	x8, [x26, #0x8]
100e2c074:     	ldr	x8, [x8, #0x30]
100e2c078:     	mov	x0, x26
100e2c07c:     	blr	x8
100e2c080:     	ldr	x8, [x27]
100e2c084:     	subs	x8, x8, #0x1
100e2c088:     	str	x8, [x27]
100e2c08c:     	b.ne	0x100e2bf64 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1b40>
100e2c090:     	ldr	x8, [x27, #0x8]
100e2c094:     	ldr	x8, [x8, #0x30]
100e2c098:     	mov	x0, x27
100e2c09c:     	blr	x8
100e2c0a0:     	ldr	x8, [x25]
100e2c0a4:     	subs	x8, x8, #0x1
100e2c0a8:     	str	x8, [x25]
100e2c0ac:     	b.ne	0x100e2bf74 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1b50>
100e2c0b0:     	ldr	x8, [x25, #0x8]
100e2c0b4:     	ldr	x8, [x8, #0x30]
100e2c0b8:     	mov	x0, x25
100e2c0bc:     	blr	x8
100e2c0c0:     	ldr	x9, [sp, #0x68]
100e2c0c4:     	ldr	x8, [x9]
100e2c0c8:     	subs	x8, x8, #0x1
100e2c0cc:     	str	x8, [x9]
100e2c0d0:     	b.ne	0x100e2bf88 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1b64>
100e2c0d4:     	mov	x0, x9
100e2c0d8:     	ldr	x8, [x9, #0x8]
100e2c0dc:     	ldr	x8, [x8, #0x30]
100e2c0e0:     	blr	x8
100e2c0e4:     	ldr	x9, [sp, #0x60]
100e2c0e8:     	ldr	x8, [x9]
100e2c0ec:     	subs	x8, x8, #0x1
100e2c0f0:     	str	x8, [x9]
100e2c0f4:     	b.ne	0x100e2bf9c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1b78>
100e2c0f8:     	ldr	x0, [sp, #0x60]
100e2c0fc:     	ldr	x8, [x0, #0x8]
100e2c100:     	ldr	x8, [x8, #0x30]
100e2c104:     	blr	x8
100e2c108:     	ldr	x8, [x19]
100e2c10c:     	subs	x8, x8, #0x1
100e2c110:     	str	x8, [x19]
100e2c114:     	mov	x0, x20
100e2c118:     	b.ne	0x100e2aa2c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x608>
100e2c11c:     	b	0x100e2aa14 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x5f0>
100e2c120:     	ldr	q0, [x22, #0x60]
100e2c124:     	stur	q0, [x29, #-0xa0]
100e2c128:     	ldr	x8, [x22, #0x70]
100e2c12c:     	stur	x8, [x29, #-0x90]
100e2c130:     	stp	xzr, xzr, [x22, #0x68]
100e2c134:     	str	xzr, [x22, #0x60]
100e2c138:     	mov	w20, #0x7c              ; =124
100e2c13c:     	b	0x100e2b964 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1540>
100e2c140:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2c144:     	ldr	x2, [x8, #0xf38]
100e2c148:     	sub	x1, x29, #0xa0
100e2c14c:     	mov	x0, x22
100e2c150:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2c154:     	b	0x100e2be14 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x19f0>
100e2c158:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2c15c:     	ldr	x2, [x8, #0xf38]
100e2c160:     	sub	x1, x29, #0xa0
100e2c164:     	mov	x0, x22
100e2c168:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2c16c:     	mov	w20, #0x7c              ; =124
100e2c170:     	b	0x100e2b964 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1540>

0000000100e2c3f0 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text>:
100e2c3f0:     	sub	sp, sp, #0x90
100e2c3f4:     	stp	x26, x25, [sp, #0x40]
100e2c3f8:     	stp	x24, x23, [sp, #0x50]
100e2c3fc:     	stp	x22, x21, [sp, #0x60]
100e2c400:     	stp	x20, x19, [sp, #0x70]
100e2c404:     	stp	x29, x30, [sp, #0x80]
100e2c408:     	add	x29, sp, #0x80
100e2c40c:     	mov	x20, x0
100e2c410:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2c414:     	ldr	x8, [x8, #0x10]
100e2c418:     	ldr	x8, [x8]
100e2c41c:     	str	x8, [sp, #0x38]
100e2c420:     	ldr	x19, [x2]
100e2c424:     	adrp	x26, 0x102622000 <__MergedGlobals.111+0x168>
100e2c428:     	ldr	x22, [x26, #0xe20]
100e2c42c:     	cbz	x22, 0x100e2c46c <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x7c>
100e2c430:     	ldr	x8, [x22]
100e2c434:     	cmp	x8, #0x2
100e2c438:     	b.lt	0x100e2c448 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x58>
100e2c43c:     	sub	x8, x8, #0x1
100e2c440:     	str	x8, [x22]
100e2c444:     	b	0x100e2c46c <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x7c>
100e2c448:     	ldr	x9, [x22, #0x10]
100e2c44c:     	cbz	x9, 0x100e2c494 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0xa4>
100e2c450:     	subs	x8, x8, #0x1
100e2c454:     	str	x8, [x22]
100e2c458:     	b.ne	0x100e2c46c <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x7c>
100e2c45c:     	ldr	x8, [x22, #0x8]
100e2c460:     	ldr	x8, [x8, #0x30]
100e2c464:     	mov	x0, x22
100e2c468:     	blr	x8
100e2c46c:     	adrp	x21, 0x102622000 <__MergedGlobals.111+0x168>
100e2c470:     	add	x21, x21, #0xd60
100e2c474:     	ldr	x1, [x21]
100e2c478:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e2c47c:     	ldr	x2, [x8, #0xde0]
100e2c480:     	mov	x0, x20
100e2c484:     	mov	w3, #0x18               ; =24
100e2c488:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e2c48c:     	mov	x22, x0
100e2c490:     	str	x0, [x21, #0xc0]
100e2c494:     	ldr	x9, [x20, #0x38]
100e2c498:     	add	x10, x22, #0x58
100e2c49c:     	ldr	x8, [x9, #0x8]
100e2c4a0:     	str	x8, [x22, #0x88]
100e2c4a4:     	str	x10, [x9, #0x8]
100e2c4a8:     	cbz	x8, 0x100e2c4f4 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x104>
100e2c4ac:     	ldrb	w9, [x8, #0x45]
100e2c4b0:     	cmp	w9, #0x1
100e2c4b4:     	b.eq	0x100e2c4d4 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0xe4>
100e2c4b8:     	ldr	x9, [x8, #0x38]
100e2c4bc:     	ldr	x10, [x8, #0x20]
100e2c4c0:     	ldrsw	x11, [x10, #0xa8]
100e2c4c4:     	add	x10, x10, x11, lsl #1
100e2c4c8:     	add	x10, x10, #0xb8
100e2c4cc:     	cmp	x9, x10
100e2c4d0:     	b.lo	0x100e2c4f4 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x104>
100e2c4d4:     	ldr	x9, [x22, #0x80]
100e2c4d8:     	cbz	x9, 0x100e2c4f4 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x104>
100e2c4dc:     	ldr	x8, [x8, #0x28]
100e2c4e0:     	str	x8, [x9, #0x10]
100e2c4e4:     	cbz	x8, 0x100e2c4f4 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x104>
100e2c4e8:     	ldr	x9, [x8]
100e2c4ec:     	add	x9, x9, #0x1
100e2c4f0:     	str	x9, [x8]
100e2c4f4:     	str	wzr, [x22, #0x40]
100e2c4f8:     	ldr	x8, [x22]
100e2c4fc:     	add	x8, x8, #0x1
100e2c500:     	str	x8, [x22]
100e2c504:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2c508:     	ldr	x2, [x8, #0x80]
100e2c50c:     	mov	x0, x20
100e2c510:     	mov	x1, x19
100e2c514:     	bl	0x100e291d8 <_LOOKUP_SUBSCRIPT>
100e2c518:     	mov	x23, x0
100e2c51c:     	cbz	x0, 0x100e2c588 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x198>
100e2c520:     	mov	x0, x20
100e2c524:     	mov	x1, x23
100e2c528:     	bl	0x10240cad0 <_BUILTIN_BYTES1>
100e2c52c:     	mov	x21, x0
100e2c530:     	ldr	x8, [x23]
100e2c534:     	subs	x8, x8, #0x1
100e2c538:     	str	x8, [x23]
100e2c53c:     	b.eq	0x100e2c590 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x1a0>
100e2c540:     	cbz	x21, 0x100e2c5a4 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x1b4>
100e2c544:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2c548:     	ldr	x1, [x8, #0x88]
100e2c54c:     	mov	x0, x21
100e2c550:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100e2c554:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2c558:     	ldr	x24, [x24, #0x3a0]
100e2c55c:     	cmp	w0, #0x1
100e2c560:     	b.eq	0x100e2c8a8 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x4b8>
100e2c564:     	cmn	w0, #0x1
100e2c568:     	b.ne	0x100e2c800 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x410>
100e2c56c:     	mov	x23, #0x0               ; =0
100e2c570:     	ldr	q0, [x20, #0x60]
100e2c574:     	str	q0, [sp, #0x20]
100e2c578:     	ldr	x24, [x20, #0x70]
100e2c57c:     	str	xzr, [x20, #0x70]
100e2c580:     	mov	w1, #0x83               ; =131
100e2c584:     	b	0x100e2c5bc <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x1cc>
100e2c588:     	mov	x21, #0x0               ; =0
100e2c58c:     	b	0x100e2c5a8 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x1b8>
100e2c590:     	ldr	x8, [x23, #0x8]
100e2c594:     	ldr	x8, [x8, #0x30]
100e2c598:     	mov	x0, x23
100e2c59c:     	blr	x8
100e2c5a0:     	cbnz	x21, 0x100e2c544 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x154>
100e2c5a4:     	mov	x23, #0x0               ; =0
100e2c5a8:     	ldr	q0, [x20, #0x60]
100e2c5ac:     	str	q0, [sp, #0x20]
100e2c5b0:     	ldr	x24, [x20, #0x70]
100e2c5b4:     	str	xzr, [x20, #0x70]
100e2c5b8:     	mov	w1, #0x82               ; =130
100e2c5bc:     	stp	xzr, xzr, [x20, #0x60]
100e2c5c0:     	cbz	x24, 0x100e2c5fc <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x20c>
100e2c5c4:     	ldr	x8, [x24, #0x18]
100e2c5c8:     	cmp	x8, x22
100e2c5cc:     	b.eq	0x100e2c60c <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x21c>
100e2c5d0:     	mov	x0, x22
100e2c5d4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e2c5d8:     	mov	x25, x0
100e2c5dc:     	str	x24, [x0, #0x10]
100e2c5e0:     	ldr	x8, [x24]
100e2c5e4:     	cbnz	x8, 0x100e2c610 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x220>
100e2c5e8:     	ldr	x8, [x24, #0x8]
100e2c5ec:     	ldr	x8, [x8, #0x30]
100e2c5f0:     	mov	x0, x24
100e2c5f4:     	blr	x8
100e2c5f8:     	b	0x100e2c610 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x220>
100e2c5fc:     	mov	x0, x22
100e2c600:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e2c604:     	mov	x25, x0
100e2c608:     	b	0x100e2c610 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x220>
100e2c60c:     	mov	x25, x24
100e2c610:     	stp	x21, x23, [sp, #0x8]
100e2c614:     	str	x19, [sp]
100e2c618:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e2c61c:     	add	x1, x1, #0x97d
100e2c620:     	mov	x0, x22
100e2c624:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e2c628:     	ldr	x0, [x26, #0xe20]
100e2c62c:     	cmp	x22, x0
100e2c630:     	b.ne	0x100e2c654 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x264>
100e2c634:     	ldr	x8, [x0]
100e2c638:     	subs	x8, x8, #0x1
100e2c63c:     	str	x8, [x0]
100e2c640:     	b.ne	0x100e2c650 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x260>
100e2c644:     	ldr	x8, [x0, #0x8]
100e2c648:     	ldr	x8, [x8, #0x30]
100e2c64c:     	blr	x8
100e2c650:     	str	xzr, [x26, #0xe20]
100e2c654:     	ldr	x8, [x20, #0x38]
100e2c658:     	ldr	x9, [x8, #0x8]
100e2c65c:     	ldp	x22, x9, [x9, #0x28]
100e2c660:     	str	x9, [x8, #0x8]
100e2c664:     	mov	w8, #-0x1               ; =-1
100e2c668:     	str	w8, [x22, #0x40]
100e2c66c:     	ldr	x0, [x22, #0x10]
100e2c670:     	cbz	x0, 0x100e2c688 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x298>
100e2c674:     	str	xzr, [x22, #0x10]
100e2c678:     	ldr	x8, [x0]
100e2c67c:     	subs	x8, x8, #0x1
100e2c680:     	str	x8, [x0]
100e2c684:     	b.eq	0x100e2c7bc <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x3cc>
100e2c688:     	ldr	x8, [x22]
100e2c68c:     	subs	x8, x8, #0x1
100e2c690:     	str	x8, [x22]
100e2c694:     	b.ne	0x100e2c6a8 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x2b8>
100e2c698:     	ldr	x8, [x22, #0x8]
100e2c69c:     	ldr	x8, [x8, #0x30]
100e2c6a0:     	mov	x0, x22
100e2c6a4:     	blr	x8
100e2c6a8:     	str	xzr, [x22, #0x88]
100e2c6ac:     	cbz	x21, 0x100e2c6d0 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x2e0>
100e2c6b0:     	ldr	x8, [x21]
100e2c6b4:     	subs	x8, x8, #0x1
100e2c6b8:     	str	x8, [x21]
100e2c6bc:     	b.ne	0x100e2c6d0 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x2e0>
100e2c6c0:     	ldr	x8, [x21, #0x8]
100e2c6c4:     	ldr	x8, [x8, #0x30]
100e2c6c8:     	mov	x0, x21
100e2c6cc:     	blr	x8
100e2c6d0:     	cbz	x23, 0x100e2c6e4 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x2f4>
100e2c6d4:     	ldr	x8, [x23]
100e2c6d8:     	subs	x8, x8, #0x1
100e2c6dc:     	str	x8, [x23]
100e2c6e0:     	b.eq	0x100e2c7dc <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x3ec>
100e2c6e4:     	ldr	x8, [x19]
100e2c6e8:     	subs	x8, x8, #0x1
100e2c6ec:     	str	x8, [x19]
100e2c6f0:     	b.ne	0x100e2c704 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x314>
100e2c6f4:     	ldr	x8, [x19, #0x8]
100e2c6f8:     	ldr	x8, [x8, #0x30]
100e2c6fc:     	mov	x0, x19
100e2c700:     	blr	x8
100e2c704:     	ldp	x0, x21, [x20, #0x60]
100e2c708:     	ldr	x19, [x20, #0x70]
100e2c70c:     	ldr	q0, [sp, #0x20]
100e2c710:     	str	q0, [x20, #0x60]
100e2c714:     	str	x25, [x20, #0x70]
100e2c718:     	cbz	x0, 0x100e2c738 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x348>
100e2c71c:     	ldr	x8, [x0]
100e2c720:     	subs	x8, x8, #0x1
100e2c724:     	str	x8, [x0]
100e2c728:     	b.ne	0x100e2c738 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x348>
100e2c72c:     	ldr	x8, [x0, #0x8]
100e2c730:     	ldr	x8, [x8, #0x30]
100e2c734:     	blr	x8
100e2c738:     	cbz	x21, 0x100e2c75c <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x36c>
100e2c73c:     	ldr	x8, [x21]
100e2c740:     	subs	x8, x8, #0x1
100e2c744:     	str	x8, [x21]
100e2c748:     	b.ne	0x100e2c75c <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x36c>
100e2c74c:     	ldr	x8, [x21, #0x8]
100e2c750:     	ldr	x8, [x8, #0x30]
100e2c754:     	mov	x0, x21
100e2c758:     	blr	x8
100e2c75c:     	mov	x24, #0x0               ; =0
100e2c760:     	cbz	x19, 0x100e2c784 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x394>
100e2c764:     	ldr	x8, [x19]
100e2c768:     	subs	x8, x8, #0x1
100e2c76c:     	str	x8, [x19]
100e2c770:     	b.ne	0x100e2c784 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x394>
100e2c774:     	ldr	x8, [x19, #0x8]
100e2c778:     	ldr	x8, [x8, #0x30]
100e2c77c:     	mov	x0, x19
100e2c780:     	blr	x8
100e2c784:     	ldr	x8, [sp, #0x38]
100e2c788:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2c78c:     	ldr	x9, [x9, #0x10]
100e2c790:     	ldr	x9, [x9]
100e2c794:     	cmp	x9, x8
100e2c798:     	b.ne	0x100e2cad8 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x6e8>
100e2c79c:     	mov	x0, x24
100e2c7a0:     	ldp	x29, x30, [sp, #0x80]
100e2c7a4:     	ldp	x20, x19, [sp, #0x70]
100e2c7a8:     	ldp	x22, x21, [sp, #0x60]
100e2c7ac:     	ldp	x24, x23, [sp, #0x50]
100e2c7b0:     	ldp	x26, x25, [sp, #0x40]
100e2c7b4:     	add	sp, sp, #0x90
100e2c7b8:     	ret
100e2c7bc:     	ldr	x8, [x0, #0x8]
100e2c7c0:     	ldr	x8, [x8, #0x30]
100e2c7c4:     	blr	x8
100e2c7c8:     	ldr	x8, [x22]
100e2c7cc:     	subs	x8, x8, #0x1
100e2c7d0:     	str	x8, [x22]
100e2c7d4:     	b.ne	0x100e2c6a8 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x2b8>
100e2c7d8:     	b	0x100e2c698 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x2a8>
100e2c7dc:     	ldr	x8, [x23, #0x8]
100e2c7e0:     	ldr	x8, [x8, #0x30]
100e2c7e4:     	mov	x0, x23
100e2c7e8:     	blr	x8
100e2c7ec:     	ldr	x8, [x19]
100e2c7f0:     	subs	x8, x8, #0x1
100e2c7f4:     	str	x8, [x19]
100e2c7f8:     	b.ne	0x100e2c704 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x314>
100e2c7fc:     	b	0x100e2c6f4 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x304>
100e2c800:     	cmp	x21, x24
100e2c804:     	b.eq	0x100e2c980 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x590>
100e2c808:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2c80c:     	ldr	x24, [x24, #0x380]
100e2c810:     	cmp	x21, x24
100e2c814:     	b.eq	0x100e2c8a8 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x4b8>
100e2c818:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2c81c:     	ldr	x8, [x8, #0x388]
100e2c820:     	cmp	x21, x8
100e2c824:     	b.eq	0x100e2c8a8 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x4b8>
100e2c828:     	ldr	x8, [x21, #0x8]
100e2c82c:     	ldr	x9, [x8, #0x60]
100e2c830:     	cbz	x9, 0x100e2c84c <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x45c>
100e2c834:     	ldr	x9, [x9, #0x48]
100e2c838:     	cbz	x9, 0x100e2c84c <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x45c>
100e2c83c:     	mov	x0, x21
100e2c840:     	blr	x9
100e2c844:     	sxtw	x0, w0
100e2c848:     	b	0x100e2c880 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x490>
100e2c84c:     	ldr	x9, [x8, #0x70]
100e2c850:     	cbz	x9, 0x100e2c868 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x478>
100e2c854:     	ldr	x9, [x9]
100e2c858:     	cbz	x9, 0x100e2c868 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x478>
100e2c85c:     	mov	x0, x21
100e2c860:     	blr	x9
100e2c864:     	b	0x100e2c880 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x490>
100e2c868:     	ldr	x8, [x8, #0x68]
100e2c86c:     	cbz	x8, 0x100e2c980 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x590>
100e2c870:     	ldr	x8, [x8]
100e2c874:     	cbz	x8, 0x100e2c980 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x590>
100e2c878:     	mov	x0, x21
100e2c87c:     	blr	x8
100e2c880:     	cmp	x0, #0x0
100e2c884:     	b.gt	0x100e2c980 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x590>
100e2c888:     	cbz	x0, 0x100e2c8a8 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x4b8>
100e2c88c:     	mov	x23, #0x0               ; =0
100e2c890:     	ldr	q0, [x20, #0x60]
100e2c894:     	str	q0, [sp, #0x20]
100e2c898:     	ldr	x24, [x20, #0x70]
100e2c89c:     	str	xzr, [x20, #0x70]
100e2c8a0:     	mov	w1, #0x85               ; =133
100e2c8a4:     	b	0x100e2c5bc <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x1cc>
100e2c8a8:     	mov	x23, #0x0               ; =0
100e2c8ac:     	ldr	x8, [x24]
100e2c8b0:     	add	x8, x8, #0x1
100e2c8b4:     	str	x8, [x24]
100e2c8b8:     	ldr	x8, [x20, #0x38]
100e2c8bc:     	ldr	x9, [x8, #0x8]
100e2c8c0:     	ldp	x20, x9, [x9, #0x28]
100e2c8c4:     	str	x9, [x8, #0x8]
100e2c8c8:     	mov	w8, #-0x1               ; =-1
100e2c8cc:     	str	w8, [x20, #0x40]
100e2c8d0:     	ldr	x0, [x20, #0x10]
100e2c8d4:     	cbz	x0, 0x100e2c8f8 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x508>
100e2c8d8:     	str	xzr, [x20, #0x10]
100e2c8dc:     	ldr	x8, [x0]
100e2c8e0:     	subs	x8, x8, #0x1
100e2c8e4:     	str	x8, [x0]
100e2c8e8:     	b.ne	0x100e2c8f8 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x508>
100e2c8ec:     	ldr	x8, [x0, #0x8]
100e2c8f0:     	ldr	x8, [x8, #0x30]
100e2c8f4:     	blr	x8
100e2c8f8:     	ldr	x8, [x20]
100e2c8fc:     	subs	x8, x8, #0x1
100e2c900:     	str	x8, [x20]
100e2c904:     	b.eq	0x100e2c924 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x534>
100e2c908:     	str	xzr, [x20, #0x88]
100e2c90c:     	ldr	x8, [x21]
100e2c910:     	subs	x8, x8, #0x1
100e2c914:     	str	x8, [x21]
100e2c918:     	b.eq	0x100e2c948 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x558>
100e2c91c:     	cbnz	x23, 0x100e2c95c <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x56c>
100e2c920:     	b	0x100e2c764 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x374>
100e2c924:     	ldr	x8, [x20, #0x8]
100e2c928:     	ldr	x8, [x8, #0x30]
100e2c92c:     	mov	x0, x20
100e2c930:     	blr	x8
100e2c934:     	str	xzr, [x20, #0x88]
100e2c938:     	ldr	x8, [x21]
100e2c93c:     	subs	x8, x8, #0x1
100e2c940:     	str	x8, [x21]
100e2c944:     	b.ne	0x100e2c91c <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x52c>
100e2c948:     	ldr	x8, [x21, #0x8]
100e2c94c:     	ldr	x8, [x8, #0x30]
100e2c950:     	mov	x0, x21
100e2c954:     	blr	x8
100e2c958:     	cbz	x23, 0x100e2c764 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x374>
100e2c95c:     	ldr	x8, [x23]
100e2c960:     	subs	x8, x8, #0x1
100e2c964:     	str	x8, [x23]
100e2c968:     	b.ne	0x100e2c764 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x374>
100e2c96c:     	ldr	x8, [x23, #0x8]
100e2c970:     	ldr	x8, [x8, #0x30]
100e2c974:     	mov	x0, x23
100e2c978:     	blr	x8
100e2c97c:     	b	0x100e2c764 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x374>
100e2c980:     	mov	x0, x21
100e2c984:     	bl	0x1024c22e4 <_MAKE_ITERATOR>
100e2c988:     	mov	x23, x0
100e2c98c:     	cbz	x0, 0x100e2cac0 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x6d0>
100e2c990:     	mov	x0, x23
100e2c994:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100e2c998:     	str	x0, [sp, #0x30]
100e2c99c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e2c9a0:     	ldr	x1, [x8, #0xde0]
100e2c9a4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2c9a8:     	add	x8, x8, #0xd00
100e2c9ac:     	ldr	x2, [x8, #0x3a8]
100e2c9b0:     	ldr	x3, [x8, #0x3b0]
100e2c9b4:     	ldr	x4, [x8]
100e2c9b8:     	adrp	x0, 0x100e2c000 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file+0x1bdc>
100e2c9bc:     	add	x0, x0, #0xadc
100e2c9c0:     	add	x5, sp, #0x30
100e2c9c4:     	mov	w6, #0x1                ; =1
100e2c9c8:     	mov	w7, #0x78               ; =120
100e2c9cc:     	bl	0x102405f44 <_Nuitka_Generator_New>
100e2c9d0:     	mov	x24, x0
100e2c9d4:     	ldr	x8, [x23]
100e2c9d8:     	subs	x8, x8, #0x1
100e2c9dc:     	str	x8, [x23]
100e2c9e0:     	b.ne	0x100e2c9f4 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x604>
100e2c9e4:     	ldr	x8, [x23, #0x8]
100e2c9e8:     	ldr	x8, [x8, #0x30]
100e2c9ec:     	mov	x0, x23
100e2c9f0:     	blr	x8
100e2c9f4:     	mov	x0, x20
100e2c9f8:     	mov	x1, x24
100e2c9fc:     	bl	0x10256fca0 <_BUILTIN_SUM1>
100e2ca00:     	mov	x23, x0
100e2ca04:     	ldr	x8, [x24]
100e2ca08:     	subs	x8, x8, #0x1
100e2ca0c:     	str	x8, [x24]
100e2ca10:     	b.ne	0x100e2ca24 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x634>
100e2ca14:     	ldr	x8, [x24, #0x8]
100e2ca18:     	ldr	x8, [x8, #0x30]
100e2ca1c:     	mov	x0, x24
100e2ca20:     	blr	x8
100e2ca24:     	cbz	x23, 0x100e2cac0 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x6d0>
100e2ca28:     	mov	x0, x20
100e2ca2c:     	mov	x1, x21
100e2ca30:     	bl	0x10256fa2c <_BUILTIN_LEN>
100e2ca34:     	cbz	x0, 0x100e2caa8 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x6b8>
100e2ca38:     	mov	x24, x0
100e2ca3c:     	mov	x0, x23
100e2ca40:     	mov	x1, x24
100e2ca44:     	bl	0x10242bd1c <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_LONG>
100e2ca48:     	mov	x25, x0
100e2ca4c:     	ldr	x8, [x24]
100e2ca50:     	subs	x8, x8, #0x1
100e2ca54:     	str	x8, [x24]
100e2ca58:     	b.ne	0x100e2ca6c <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x67c>
100e2ca5c:     	ldr	x8, [x24, #0x8]
100e2ca60:     	ldr	x8, [x8, #0x30]
100e2ca64:     	mov	x0, x24
100e2ca68:     	blr	x8
100e2ca6c:     	cbz	x25, 0x100e2caa8 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x6b8>
100e2ca70:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2ca74:     	ldr	x1, [x8, #0x90]
100e2ca78:     	mov	x0, x25
100e2ca7c:     	bl	0x10243b354 <_RICH_COMPARE_GT_OBJECT_OBJECT_FLOAT>
100e2ca80:     	mov	x24, x0
100e2ca84:     	ldr	x8, [x25]
100e2ca88:     	subs	x8, x8, #0x1
100e2ca8c:     	str	x8, [x25]
100e2ca90:     	b.ne	0x100e2caa4 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x6b4>
100e2ca94:     	ldr	x8, [x25, #0x8]
100e2ca98:     	ldr	x8, [x8, #0x30]
100e2ca9c:     	mov	x0, x25
100e2caa0:     	blr	x8
100e2caa4:     	cbnz	x24, 0x100e2c8b8 <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x4c8>
100e2caa8:     	ldr	q0, [x20, #0x60]
100e2caac:     	str	q0, [sp, #0x20]
100e2cab0:     	ldr	x24, [x20, #0x70]
100e2cab4:     	str	xzr, [x20, #0x70]
100e2cab8:     	mov	w1, #0x8c               ; =140
100e2cabc:     	b	0x100e2c5bc <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x1cc>
100e2cac0:     	ldr	q0, [x20, #0x60]
100e2cac4:     	str	q0, [sp, #0x20]
100e2cac8:     	ldr	x24, [x20, #0x70]
100e2cacc:     	str	xzr, [x20, #0x70]
100e2cad0:     	mov	w1, #0x87               ; =135
100e2cad4:     	b	0x100e2c5bc <_impl_backend$services$story_document_route_service$$$function__10__looks_binary_text+0x1cc>
100e2cad8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100e2d420 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt>:
100e2d420:     	sub	sp, sp, #0x130
100e2d424:     	stp	x28, x27, [sp, #0xd0]
100e2d428:     	stp	x26, x25, [sp, #0xe0]
100e2d42c:     	stp	x24, x23, [sp, #0xf0]
100e2d430:     	stp	x22, x21, [sp, #0x100]
100e2d434:     	stp	x20, x19, [sp, #0x110]
100e2d438:     	stp	x29, x30, [sp, #0x120]
100e2d43c:     	add	x29, sp, #0x120
100e2d440:     	mov	x21, x0
100e2d444:     	ldp	x20, x19, [x2]
100e2d448:     	stp	xzr, xzr, [x29, #-0x70]
100e2d44c:     	stur	xzr, [x29, #-0x60]
100e2d450:     	adrp	x28, 0x102622000 <__MergedGlobals.111+0x168>
100e2d454:     	ldr	x22, [x28, #0xe30]
100e2d458:     	cbz	x22, 0x100e2d498 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x78>
100e2d45c:     	ldr	x8, [x22]
100e2d460:     	cmp	x8, #0x2
100e2d464:     	b.lt	0x100e2d474 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x54>
100e2d468:     	sub	x8, x8, #0x1
100e2d46c:     	str	x8, [x22]
100e2d470:     	b	0x100e2d498 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x78>
100e2d474:     	ldr	x9, [x22, #0x10]
100e2d478:     	cbz	x9, 0x100e2d4c0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xa0>
100e2d47c:     	subs	x8, x8, #0x1
100e2d480:     	str	x8, [x22]
100e2d484:     	b.ne	0x100e2d498 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x78>
100e2d488:     	ldr	x8, [x22, #0x8]
100e2d48c:     	ldr	x8, [x8, #0x30]
100e2d490:     	mov	x0, x22
100e2d494:     	blr	x8
100e2d498:     	adrp	x23, 0x102622000 <__MergedGlobals.111+0x168>
100e2d49c:     	add	x23, x23, #0xd38
100e2d4a0:     	ldr	x1, [x23]
100e2d4a4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e2d4a8:     	ldr	x2, [x8, #0xde0]
100e2d4ac:     	mov	x0, x21
100e2d4b0:     	mov	w3, #0x28               ; =40
100e2d4b4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e2d4b8:     	mov	x22, x0
100e2d4bc:     	str	x0, [x23, #0xf8]
100e2d4c0:     	ldr	x9, [x21, #0x38]
100e2d4c4:     	add	x10, x22, #0x58
100e2d4c8:     	ldr	x8, [x9, #0x8]
100e2d4cc:     	str	x8, [x22, #0x88]
100e2d4d0:     	str	x10, [x9, #0x8]
100e2d4d4:     	cbz	x8, 0x100e2d520 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x100>
100e2d4d8:     	ldrb	w9, [x8, #0x45]
100e2d4dc:     	cmp	w9, #0x1
100e2d4e0:     	b.eq	0x100e2d500 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xe0>
100e2d4e4:     	ldr	x9, [x8, #0x38]
100e2d4e8:     	ldr	x10, [x8, #0x20]
100e2d4ec:     	ldrsw	x11, [x10, #0xa8]
100e2d4f0:     	add	x10, x10, x11, lsl #1
100e2d4f4:     	add	x10, x10, #0xb8
100e2d4f8:     	cmp	x9, x10
100e2d4fc:     	b.lo	0x100e2d520 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x100>
100e2d500:     	ldr	x9, [x22, #0x80]
100e2d504:     	cbz	x9, 0x100e2d520 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x100>
100e2d508:     	ldr	x8, [x8, #0x28]
100e2d50c:     	str	x8, [x9, #0x10]
100e2d510:     	cbz	x8, 0x100e2d520 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x100>
100e2d514:     	ldr	x9, [x8]
100e2d518:     	add	x9, x9, #0x1
100e2d51c:     	str	x9, [x8]
100e2d520:     	str	wzr, [x22, #0x40]
100e2d524:     	ldr	x8, [x22]
100e2d528:     	add	x8, x8, #0x1
100e2d52c:     	str	x8, [x22]
100e2d530:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2d534:     	ldr	x2, [x8, #0xb8]
100e2d538:     	mov	x0, x21
100e2d53c:     	mov	x1, x19
100e2d540:     	bl	0x100e291d8 <_LOOKUP_SUBSCRIPT>
100e2d544:     	mov	x24, x0
100e2d548:     	cbz	x0, 0x100e2d6b4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x294>
100e2d54c:     	mov	x0, x21
100e2d550:     	mov	x1, x24
100e2d554:     	bl	0x10240cad0 <_BUILTIN_BYTES1>
100e2d558:     	mov	x23, x0
100e2d55c:     	ldr	x8, [x24]
100e2d560:     	subs	x8, x8, #0x1
100e2d564:     	str	x8, [x24]
100e2d568:     	b.eq	0x100e2d574 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x154>
100e2d56c:     	cbnz	x23, 0x100e2d588 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x168>
100e2d570:     	b	0x100e2d6d0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x2b0>
100e2d574:     	ldr	x8, [x24, #0x8]
100e2d578:     	ldr	x8, [x8, #0x30]
100e2d57c:     	mov	x0, x24
100e2d580:     	blr	x8
100e2d584:     	cbz	x23, 0x100e2d6d0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x2b0>
100e2d588:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2d58c:     	ldr	x2, [x8, #0xc0]
100e2d590:     	mov	x0, x21
100e2d594:     	mov	x1, x23
100e2d598:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2d59c:     	mov	x24, x0
100e2d5a0:     	ldr	x8, [x23]
100e2d5a4:     	subs	x8, x8, #0x1
100e2d5a8:     	str	x8, [x23]
100e2d5ac:     	b.eq	0x100e2d6a0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x280>
100e2d5b0:     	cbz	x24, 0x100e2d6b4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x294>
100e2d5b4:     	mov	w8, #0x8f               ; =143
100e2d5b8:     	str	w8, [x22, #0x28]
100e2d5bc:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2d5c0:     	ldr	x2, [x8, #0xc8]
100e2d5c4:     	mov	x0, x21
100e2d5c8:     	mov	x1, x24
100e2d5cc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e2d5d0:     	mov	x23, x0
100e2d5d4:     	ldr	x8, [x24]
100e2d5d8:     	subs	x8, x8, #0x1
100e2d5dc:     	str	x8, [x24]
100e2d5e0:     	b.eq	0x100e2d6bc <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x29c>
100e2d5e4:     	cbz	x23, 0x100e2d6d0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x2b0>
100e2d5e8:     	adrp	x27, 0x102623000 <__MergedGlobals.114+0x330>
100e2d5ec:     	ldr	x2, [x27, #0xd0]
100e2d5f0:     	mov	x0, x21
100e2d5f4:     	mov	x1, x23
100e2d5f8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2d5fc:     	cbz	x0, 0x100e2dad4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x6b4>
100e2d600:     	mov	x25, x0
100e2d604:     	mov	w8, #0x90               ; =144
100e2d608:     	str	w8, [x22, #0x28]
100e2d60c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2d610:     	ldr	x2, [x8, #0xd8]
100e2d614:     	mov	x0, x21
100e2d618:     	mov	x1, x25
100e2d61c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e2d620:     	mov	x24, x0
100e2d624:     	ldr	x8, [x25]
100e2d628:     	subs	x8, x8, #0x1
100e2d62c:     	str	x8, [x25]
100e2d630:     	b.ne	0x100e2d644 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x224>
100e2d634:     	ldr	x8, [x25, #0x8]
100e2d638:     	ldr	x8, [x8, #0x30]
100e2d63c:     	mov	x0, x25
100e2d640:     	blr	x8
100e2d644:     	cbz	x24, 0x100e2dad8 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x6b8>
100e2d648:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2d64c:     	ldr	x26, [x26, #0x3a0]
100e2d650:     	cmp	x24, x26
100e2d654:     	b.eq	0x100e2d9d0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x5b0>
100e2d658:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2d65c:     	ldr	x8, [x8, #0x380]
100e2d660:     	mov	w25, #0x1               ; =1
100e2d664:     	cmp	x24, x8
100e2d668:     	b.eq	0x100e2d9d4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x5b4>
100e2d66c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2d670:     	ldr	x8, [x8, #0x388]
100e2d674:     	cmp	x24, x8
100e2d678:     	b.eq	0x100e2d9d4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x5b4>
100e2d67c:     	ldr	x8, [x24, #0x8]
100e2d680:     	ldr	x9, [x8, #0x60]
100e2d684:     	cbz	x9, 0x100e2d994 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x574>
100e2d688:     	ldr	x9, [x9, #0x48]
100e2d68c:     	cbz	x9, 0x100e2d994 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x574>
100e2d690:     	mov	x0, x24
100e2d694:     	blr	x9
100e2d698:     	sxtw	x0, w0
100e2d69c:     	b	0x100e2d9c8 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x5a8>
100e2d6a0:     	ldr	x8, [x23, #0x8]
100e2d6a4:     	ldr	x8, [x8, #0x30]
100e2d6a8:     	mov	x0, x23
100e2d6ac:     	blr	x8
100e2d6b0:     	cbnz	x24, 0x100e2d5b4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x194>
100e2d6b4:     	mov	x23, #0x0               ; =0
100e2d6b8:     	b	0x100e2d6d4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x2b4>
100e2d6bc:     	ldr	x8, [x24, #0x8]
100e2d6c0:     	ldr	x8, [x8, #0x30]
100e2d6c4:     	mov	x0, x24
100e2d6c8:     	blr	x8
100e2d6cc:     	cbnz	x23, 0x100e2d5e8 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x1c8>
100e2d6d0:     	mov	x24, #0x0               ; =0
100e2d6d4:     	ldr	q0, [x21, #0x60]
100e2d6d8:     	stur	q0, [x29, #-0x70]
100e2d6dc:     	ldr	x8, [x21, #0x70]
100e2d6e0:     	stur	x8, [x29, #-0x60]
100e2d6e4:     	stp	xzr, xzr, [x21, #0x68]
100e2d6e8:     	str	xzr, [x21, #0x60]
100e2d6ec:     	mov	w1, #0x8f               ; =143
100e2d6f0:     	ldur	x25, [x29, #-0x60]
100e2d6f4:     	cbz	x25, 0x100e2d728 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x308>
100e2d6f8:     	ldr	x8, [x25, #0x18]
100e2d6fc:     	cmp	x8, x22
100e2d700:     	b.eq	0x100e2d764 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x344>
100e2d704:     	mov	x0, x22
100e2d708:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e2d70c:     	str	x25, [x0, #0x10]
100e2d710:     	ldr	x8, [x25]
100e2d714:     	add	x8, x8, #0x1
100e2d718:     	str	x8, [x25]
100e2d71c:     	ldur	x8, [x29, #-0x60]
100e2d720:     	cbnz	x8, 0x100e2d738 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x318>
100e2d724:     	b	0x100e2d760 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x340>
100e2d728:     	mov	x0, x22
100e2d72c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e2d730:     	ldur	x8, [x29, #-0x60]
100e2d734:     	cbz	x8, 0x100e2d760 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x340>
100e2d738:     	ldr	x9, [x8]
100e2d73c:     	subs	x9, x9, #0x1
100e2d740:     	str	x9, [x8]
100e2d744:     	b.ne	0x100e2d760 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x340>
100e2d748:     	ldr	x9, [x8, #0x8]
100e2d74c:     	ldr	x9, [x9, #0x30]
100e2d750:     	mov	x25, x0
100e2d754:     	mov	x0, x8
100e2d758:     	blr	x9
100e2d75c:     	mov	x0, x25
100e2d760:     	stur	x0, [x29, #-0x60]
100e2d764:     	stp	xzr, x24, [sp, #0x18]
100e2d768:     	stp	x19, x23, [sp, #0x8]
100e2d76c:     	str	x20, [sp]
100e2d770:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e2d774:     	add	x1, x1, #0xf1e
100e2d778:     	mov	x0, x22
100e2d77c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e2d780:     	ldr	x0, [x28, #0xe30]
100e2d784:     	cmp	x22, x0
100e2d788:     	b.ne	0x100e2d7ac <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x38c>
100e2d78c:     	ldr	x8, [x0]
100e2d790:     	subs	x8, x8, #0x1
100e2d794:     	str	x8, [x0]
100e2d798:     	b.ne	0x100e2d7a8 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x388>
100e2d79c:     	ldr	x8, [x0, #0x8]
100e2d7a0:     	ldr	x8, [x8, #0x30]
100e2d7a4:     	blr	x8
100e2d7a8:     	str	xzr, [x28, #0xe30]
100e2d7ac:     	ldr	x8, [x21, #0x38]
100e2d7b0:     	ldr	x9, [x8, #0x8]
100e2d7b4:     	ldp	x22, x9, [x9, #0x28]
100e2d7b8:     	str	x9, [x8, #0x8]
100e2d7bc:     	mov	w8, #-0x1               ; =-1
100e2d7c0:     	str	w8, [x22, #0x40]
100e2d7c4:     	ldr	x0, [x22, #0x10]
100e2d7c8:     	cbz	x0, 0x100e2d7e0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x3c0>
100e2d7cc:     	str	xzr, [x22, #0x10]
100e2d7d0:     	ldr	x8, [x0]
100e2d7d4:     	subs	x8, x8, #0x1
100e2d7d8:     	str	x8, [x0]
100e2d7dc:     	b.eq	0x100e2d974 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x554>
100e2d7e0:     	ldr	x8, [x22]
100e2d7e4:     	subs	x8, x8, #0x1
100e2d7e8:     	str	x8, [x22]
100e2d7ec:     	b.ne	0x100e2d800 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x3e0>
100e2d7f0:     	ldr	x8, [x22, #0x8]
100e2d7f4:     	ldr	x8, [x8, #0x30]
100e2d7f8:     	mov	x0, x22
100e2d7fc:     	blr	x8
100e2d800:     	str	xzr, [x22, #0x88]
100e2d804:     	ldur	q0, [x29, #-0x70]
100e2d808:     	str	q0, [sp, #0x30]
100e2d80c:     	ldur	x8, [x29, #-0x60]
100e2d810:     	str	x8, [sp, #0x40]
100e2d814:     	stp	xzr, xzr, [x29, #-0x70]
100e2d818:     	stur	xzr, [x29, #-0x60]
100e2d81c:     	cbz	x23, 0x100e2d840 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x420>
100e2d820:     	ldr	x8, [x23]
100e2d824:     	subs	x8, x8, #0x1
100e2d828:     	str	x8, [x23]
100e2d82c:     	b.ne	0x100e2d840 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x420>
100e2d830:     	ldr	x8, [x23, #0x8]
100e2d834:     	ldr	x8, [x8, #0x30]
100e2d838:     	mov	x0, x23
100e2d83c:     	blr	x8
100e2d840:     	cbz	x24, 0x100e2d864 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x444>
100e2d844:     	ldr	x8, [x24]
100e2d848:     	subs	x8, x8, #0x1
100e2d84c:     	str	x8, [x24]
100e2d850:     	b.ne	0x100e2d864 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x444>
100e2d854:     	ldr	x8, [x24, #0x8]
100e2d858:     	ldr	x8, [x8, #0x30]
100e2d85c:     	mov	x0, x24
100e2d860:     	blr	x8
100e2d864:     	ldr	q0, [sp, #0x30]
100e2d868:     	stur	q0, [x29, #-0x70]
100e2d86c:     	ldr	x8, [sp, #0x40]
100e2d870:     	stur	x8, [x29, #-0x60]
100e2d874:     	ldr	x8, [x20]
100e2d878:     	subs	x8, x8, #0x1
100e2d87c:     	str	x8, [x20]
100e2d880:     	b.eq	0x100e2d940 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x520>
100e2d884:     	ldr	x8, [x19]
100e2d888:     	subs	x8, x8, #0x1
100e2d88c:     	str	x8, [x19]
100e2d890:     	b.eq	0x100e2d960 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x540>
100e2d894:     	ldur	x8, [x29, #-0x60]
100e2d898:     	ldp	x0, x20, [x21, #0x60]
100e2d89c:     	ldr	x19, [x21, #0x70]
100e2d8a0:     	ldur	q0, [x29, #-0x70]
100e2d8a4:     	str	q0, [x21, #0x60]
100e2d8a8:     	str	x8, [x21, #0x70]
100e2d8ac:     	cbz	x0, 0x100e2d8cc <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x4ac>
100e2d8b0:     	ldr	x8, [x0]
100e2d8b4:     	subs	x8, x8, #0x1
100e2d8b8:     	str	x8, [x0]
100e2d8bc:     	b.ne	0x100e2d8cc <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x4ac>
100e2d8c0:     	ldr	x8, [x0, #0x8]
100e2d8c4:     	ldr	x8, [x8, #0x30]
100e2d8c8:     	blr	x8
100e2d8cc:     	cbz	x20, 0x100e2d8f0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x4d0>
100e2d8d0:     	ldr	x8, [x20]
100e2d8d4:     	subs	x8, x8, #0x1
100e2d8d8:     	str	x8, [x20]
100e2d8dc:     	b.ne	0x100e2d8f0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x4d0>
100e2d8e0:     	ldr	x8, [x20, #0x8]
100e2d8e4:     	ldr	x8, [x8, #0x30]
100e2d8e8:     	mov	x0, x20
100e2d8ec:     	blr	x8
100e2d8f0:     	mov	x0, #0x0                ; =0
100e2d8f4:     	cbz	x19, 0x100e2d920 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x500>
100e2d8f8:     	ldr	x8, [x19]
100e2d8fc:     	subs	x8, x8, #0x1
100e2d900:     	str	x8, [x19]
100e2d904:     	b.ne	0x100e2d920 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x500>
100e2d908:     	ldr	x8, [x19, #0x8]
100e2d90c:     	ldr	x8, [x8, #0x30]
100e2d910:     	mov	x20, x0
100e2d914:     	mov	x0, x19
100e2d918:     	blr	x8
100e2d91c:     	mov	x0, x20
100e2d920:     	ldp	x29, x30, [sp, #0x120]
100e2d924:     	ldp	x20, x19, [sp, #0x110]
100e2d928:     	ldp	x22, x21, [sp, #0x100]
100e2d92c:     	ldp	x24, x23, [sp, #0xf0]
100e2d930:     	ldp	x26, x25, [sp, #0xe0]
100e2d934:     	ldp	x28, x27, [sp, #0xd0]
100e2d938:     	add	sp, sp, #0x130
100e2d93c:     	ret
100e2d940:     	ldr	x8, [x20, #0x8]
100e2d944:     	ldr	x8, [x8, #0x30]
100e2d948:     	mov	x0, x20
100e2d94c:     	blr	x8
100e2d950:     	ldr	x8, [x19]
100e2d954:     	subs	x8, x8, #0x1
100e2d958:     	str	x8, [x19]
100e2d95c:     	b.ne	0x100e2d894 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x474>
100e2d960:     	ldr	x8, [x19, #0x8]
100e2d964:     	ldr	x8, [x8, #0x30]
100e2d968:     	mov	x0, x19
100e2d96c:     	blr	x8
100e2d970:     	b	0x100e2d894 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x474>
100e2d974:     	ldr	x8, [x0, #0x8]
100e2d978:     	ldr	x8, [x8, #0x30]
100e2d97c:     	blr	x8
100e2d980:     	ldr	x8, [x22]
100e2d984:     	subs	x8, x8, #0x1
100e2d988:     	str	x8, [x22]
100e2d98c:     	b.ne	0x100e2d800 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x3e0>
100e2d990:     	b	0x100e2d7f0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x3d0>
100e2d994:     	ldr	x9, [x8, #0x70]
100e2d998:     	cbz	x9, 0x100e2d9b0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x590>
100e2d99c:     	ldr	x9, [x9]
100e2d9a0:     	cbz	x9, 0x100e2d9b0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x590>
100e2d9a4:     	mov	x0, x24
100e2d9a8:     	blr	x9
100e2d9ac:     	b	0x100e2d9c8 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x5a8>
100e2d9b0:     	ldr	x8, [x8, #0x68]
100e2d9b4:     	cbz	x8, 0x100e2d9d0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x5b0>
100e2d9b8:     	ldr	x8, [x8]
100e2d9bc:     	cbz	x8, 0x100e2d9d0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x5b0>
100e2d9c0:     	mov	x0, x24
100e2d9c4:     	blr	x8
100e2d9c8:     	cmp	x0, #0x0
100e2d9cc:     	b.le	0x100e2db1c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x6fc>
100e2d9d0:     	mov	w25, #0x0               ; =0
100e2d9d4:     	ldr	x8, [x24]
100e2d9d8:     	subs	x8, x8, #0x1
100e2d9dc:     	str	x8, [x24]
100e2d9e0:     	b.ne	0x100e2d9f4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x5d4>
100e2d9e4:     	ldr	x8, [x24, #0x8]
100e2d9e8:     	ldr	x8, [x8, #0x30]
100e2d9ec:     	mov	x0, x24
100e2d9f0:     	blr	x8
100e2d9f4:     	cbz	w25, 0x100e2da90 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x670>
100e2d9f8:     	ldr	x2, [x27, #0xd0]
100e2d9fc:     	mov	x0, x21
100e2da00:     	mov	x1, x19
100e2da04:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2da08:     	cbz	x0, 0x100e2dad4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x6b4>
100e2da0c:     	mov	x25, x0
100e2da10:     	mov	w8, #0x90               ; =144
100e2da14:     	str	w8, [x22, #0x28]
100e2da18:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2da1c:     	ldr	x2, [x8, #0xe0]
100e2da20:     	mov	x0, x21
100e2da24:     	mov	x1, x25
100e2da28:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e2da2c:     	mov	x24, x0
100e2da30:     	ldr	x8, [x25]
100e2da34:     	subs	x8, x8, #0x1
100e2da38:     	str	x8, [x25]
100e2da3c:     	b.ne	0x100e2da50 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x630>
100e2da40:     	ldr	x8, [x25, #0x8]
100e2da44:     	ldr	x8, [x8, #0x30]
100e2da48:     	mov	x0, x25
100e2da4c:     	blr	x8
100e2da50:     	cbz	x24, 0x100e2dad8 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x6b8>
100e2da54:     	mov	x0, x24
100e2da58:     	bl	0x100e250c0 <_CHECK_IF_TRUE>
100e2da5c:     	cmn	w0, #0x1
100e2da60:     	b.eq	0x100e2db20 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x700>
100e2da64:     	ldr	x8, [x24]
100e2da68:     	subs	x8, x8, #0x1
100e2da6c:     	str	x8, [x24]
100e2da70:     	b.ne	0x100e2da8c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x66c>
100e2da74:     	ldr	x8, [x24, #0x8]
100e2da78:     	ldr	x8, [x8, #0x30]
100e2da7c:     	mov	x25, x0
100e2da80:     	mov	x0, x24
100e2da84:     	blr	x8
100e2da88:     	mov	x0, x25
100e2da8c:     	cbz	w0, 0x100e2db64 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x744>
100e2da90:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e2da94:     	cbz	x0, 0x100e2e3e4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xfc4>
100e2da98:     	mov	x1, x0
100e2da9c:     	mov	w8, #0x91               ; =145
100e2daa0:     	str	w8, [x22, #0x28]
100e2daa4:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2daa8:     	ldr	x2, [x8, #0xe8]
100e2daac:     	mov	x0, x21
100e2dab0:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e2dab4:     	cbz	x0, 0x100e2daf8 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x6d8>
100e2dab8:     	stur	x0, [x29, #-0x70]
100e2dabc:     	sub	x1, x29, #0x70
100e2dac0:     	mov	x0, x21
100e2dac4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e2dac8:     	mov	x24, #0x0               ; =0
100e2dacc:     	mov	w1, #0x91               ; =145
100e2dad0:     	b	0x100e2d6f0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x2d0>
100e2dad4:     	mov	x24, #0x0               ; =0
100e2dad8:     	ldr	q0, [x21, #0x60]
100e2dadc:     	stur	q0, [x29, #-0x70]
100e2dae0:     	ldr	x8, [x21, #0x70]
100e2dae4:     	stur	x8, [x29, #-0x60]
100e2dae8:     	stp	xzr, xzr, [x21, #0x68]
100e2daec:     	str	xzr, [x21, #0x60]
100e2daf0:     	mov	w1, #0x90               ; =144
100e2daf4:     	b	0x100e2d6f0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x2d0>
100e2daf8:     	mov	x24, #0x0               ; =0
100e2dafc:     	ldr	q0, [x21, #0x60]
100e2db00:     	stur	q0, [x29, #-0x70]
100e2db04:     	ldr	x8, [x21, #0x70]
100e2db08:     	stur	x8, [x29, #-0x60]
100e2db0c:     	stp	xzr, xzr, [x21, #0x68]
100e2db10:     	str	xzr, [x21, #0x60]
100e2db14:     	mov	w1, #0x91               ; =145
100e2db18:     	b	0x100e2d6f0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x2d0>
100e2db1c:     	cbz	x0, 0x100e2d9d4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x5b4>
100e2db20:     	ldr	q0, [x21, #0x60]
100e2db24:     	stur	q0, [x29, #-0x70]
100e2db28:     	ldr	x8, [x21, #0x70]
100e2db2c:     	stur	x8, [x29, #-0x60]
100e2db30:     	stp	xzr, xzr, [x21, #0x68]
100e2db34:     	str	xzr, [x21, #0x60]
100e2db38:     	ldr	x8, [x24]
100e2db3c:     	subs	x8, x8, #0x1
100e2db40:     	str	x8, [x24]
100e2db44:     	b.ne	0x100e2db58 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x738>
100e2db48:     	ldr	x8, [x24, #0x8]
100e2db4c:     	ldr	x8, [x8, #0x30]
100e2db50:     	mov	x0, x24
100e2db54:     	blr	x8
100e2db58:     	mov	x24, #0x0               ; =0
100e2db5c:     	mov	w1, #0x90               ; =144
100e2db60:     	b	0x100e2d6f0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x2d0>
100e2db64:     	mov	w8, #0x92               ; =146
100e2db68:     	str	w8, [x22, #0x28]
100e2db6c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2db70:     	ldr	x2, [x8, #0xf0]
100e2db74:     	mov	x0, x21
100e2db78:     	mov	x1, x20
100e2db7c:     	mov	x3, x19
100e2db80:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e2db84:     	cbz	x0, 0x100e2dbd8 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x7b8>
100e2db88:     	cmp	x0, x26
100e2db8c:     	b.eq	0x100e2dc48 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x828>
100e2db90:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2db94:     	ldr	x8, [x8, #0x380]
100e2db98:     	mov	w24, #0x1               ; =1
100e2db9c:     	cmp	x0, x8
100e2dba0:     	b.eq	0x100e2dc4c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x82c>
100e2dba4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2dba8:     	ldr	x8, [x8, #0x388]
100e2dbac:     	cmp	x0, x8
100e2dbb0:     	b.eq	0x100e2dc4c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x82c>
100e2dbb4:     	ldr	x8, [x0, #0x8]
100e2dbb8:     	ldr	x9, [x8, #0x60]
100e2dbbc:     	cbz	x9, 0x100e2dbfc <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x7dc>
100e2dbc0:     	ldr	x9, [x9, #0x48]
100e2dbc4:     	cbz	x9, 0x100e2dbfc <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x7dc>
100e2dbc8:     	mov	x25, x0
100e2dbcc:     	blr	x9
100e2dbd0:     	sxtw	x8, w0
100e2dbd4:     	b	0x100e2dc34 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x814>
100e2dbd8:     	mov	x24, #0x0               ; =0
100e2dbdc:     	ldr	q0, [x21, #0x60]
100e2dbe0:     	stur	q0, [x29, #-0x70]
100e2dbe4:     	ldr	x8, [x21, #0x70]
100e2dbe8:     	stur	x8, [x29, #-0x60]
100e2dbec:     	stp	xzr, xzr, [x21, #0x68]
100e2dbf0:     	str	xzr, [x21, #0x60]
100e2dbf4:     	mov	w1, #0x92               ; =146
100e2dbf8:     	b	0x100e2d6f0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x2d0>
100e2dbfc:     	ldr	x9, [x8, #0x70]
100e2dc00:     	cbz	x9, 0x100e2dc18 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x7f8>
100e2dc04:     	ldr	x9, [x9]
100e2dc08:     	cbz	x9, 0x100e2dc18 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x7f8>
100e2dc0c:     	mov	x25, x0
100e2dc10:     	blr	x9
100e2dc14:     	b	0x100e2dc30 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x810>
100e2dc18:     	ldr	x8, [x8, #0x68]
100e2dc1c:     	cbz	x8, 0x100e2dc48 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x828>
100e2dc20:     	ldr	x8, [x8]
100e2dc24:     	cbz	x8, 0x100e2dc48 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x828>
100e2dc28:     	mov	x25, x0
100e2dc2c:     	blr	x8
100e2dc30:     	mov	x8, x0
100e2dc34:     	cmp	x8, #0x0
100e2dc38:     	b.le	0x100e2e234 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xe14>
100e2dc3c:     	mov	w24, #0x0               ; =0
100e2dc40:     	mov	x0, x25
100e2dc44:     	b	0x100e2dc4c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x82c>
100e2dc48:     	mov	w24, #0x0               ; =0
100e2dc4c:     	ldr	x8, [x0]
100e2dc50:     	subs	x8, x8, #0x1
100e2dc54:     	str	x8, [x0]
100e2dc58:     	b.ne	0x100e2dc68 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x848>
100e2dc5c:     	ldr	x8, [x0, #0x8]
100e2dc60:     	ldr	x8, [x8, #0x30]
100e2dc64:     	blr	x8
100e2dc68:     	tbz	w24, #0x0, 0x100e2dc94 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x874>
100e2dc6c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2dc70:     	ldr	x24, [x8, #0x100]
100e2dc74:     	ldr	x8, [x24, #0x8]
100e2dc78:     	ldr	x8, [x8, #0xd8]
100e2dc7c:     	cbz	x8, 0x100e2dcd8 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x8b8>
100e2dc80:     	mov	x0, x24
100e2dc84:     	blr	x8
100e2dc88:     	mov	x25, x0
100e2dc8c:     	ldr	x8, [x0, #0x8]
100e2dc90:     	b	0x100e2dd8c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x96c>
100e2dc94:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e2dc98:     	cbz	x0, 0x100e2e3fc <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xfdc>
100e2dc9c:     	mov	x1, x0
100e2dca0:     	mov	w8, #0x93               ; =147
100e2dca4:     	str	w8, [x22, #0x28]
100e2dca8:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2dcac:     	ldr	x2, [x8, #0xf8]
100e2dcb0:     	mov	x0, x21
100e2dcb4:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e2dcb8:     	cbz	x0, 0x100e2e060 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xc40>
100e2dcbc:     	stur	x0, [x29, #-0x70]
100e2dcc0:     	sub	x1, x29, #0x70
100e2dcc4:     	mov	x0, x21
100e2dcc8:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e2dccc:     	mov	x24, #0x0               ; =0
100e2dcd0:     	mov	w1, #0x93               ; =147
100e2dcd4:     	b	0x100e2d6f0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x2d0>
100e2dcd8:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2dcdc:     	ldr	x26, [x26, #0x288]
100e2dce0:     	ldr	x8, [x26, #0xa8]
100e2dce4:     	lsr	x9, x8, #10
100e2dce8:     	and	x9, x9, #0x10
100e2dcec:     	and	x8, x8, #0x10
100e2dcf0:     	add	x25, x9, x8
100e2dcf4:     	ldr	x8, [x26, #0x20]
100e2dcf8:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
100e2dcfc:     	add	x9, x9, #0x308
100e2dd00:     	ldr	x9, [x9]
100e2dd04:     	add	x1, x25, x8
100e2dd08:     	mov	x0, #0x0                ; =0
100e2dd0c:     	blr	x9
100e2dd10:     	add	x25, x0, x25
100e2dd14:     	stp	xzr, xzr, [x0]
100e2dd18:     	mov	x0, x25
100e2dd1c:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
100e2dd20:     	str	x26, [x25, #0x8]
100e2dd24:     	ldrb	w8, [x26, #0xa9]
100e2dd28:     	tbz	w8, #0x1, 0x100e2dd38 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x918>
100e2dd2c:     	ldr	x8, [x26]
100e2dd30:     	add	x8, x8, #0x1
100e2dd34:     	str	x8, [x26]
100e2dd38:     	mov	w8, #0x1                ; =1
100e2dd3c:     	str	x8, [x25]
100e2dd40:     	ldr	x8, [x24]
100e2dd44:     	add	x8, x8, #0x1
100e2dd48:     	str	x8, [x24]
100e2dd4c:     	stp	xzr, x24, [x25, #0x10]
100e2dd50:     	sub	x8, x25, #0x10
100e2dd54:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2dd58:     	ldr	x9, [x9, #0x358]
100e2dd5c:     	ldr	x9, [x9, #0x270]
100e2dd60:     	ldr	x9, [x9, #0x10]
100e2dd64:     	ldr	x9, [x9, #0x2e8]
100e2dd68:     	ldr	x10, [x9, #0x8]
100e2dd6c:     	str	x8, [x10]
100e2dd70:     	ldur	x11, [x25, #-0x8]
100e2dd74:     	and	x11, x11, #0x3
100e2dd78:     	orr	x10, x11, x10
100e2dd7c:     	stp	x9, x10, [x25, #-0x10]
100e2dd80:     	str	x8, [x9, #0x8]
100e2dd84:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2dd88:     	ldr	x8, [x8, #0x288]
100e2dd8c:     	ldr	x8, [x8, #0xe0]
100e2dd90:     	mov	x0, x25
100e2dd94:     	blr	x8
100e2dd98:     	cbz	x0, 0x100e2e04c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xc2c>
100e2dd9c:     	mov	x24, #0x0               ; =0
100e2dda0:     	b	0x100e2ddb8 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x998>
100e2dda4:     	ldr	x8, [x25, #0x8]
100e2dda8:     	ldr	x8, [x8, #0xe0]
100e2ddac:     	mov	x0, x25
100e2ddb0:     	blr	x8
100e2ddb4:     	cbz	x0, 0x100e2e110 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xcf0>
100e2ddb8:     	mov	x26, x24
100e2ddbc:     	mov	x24, x0
100e2ddc0:     	cbz	x26, 0x100e2de14 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x9f4>
100e2ddc4:     	ldr	x8, [x26]
100e2ddc8:     	subs	x8, x8, #0x1
100e2ddcc:     	str	x8, [x26]
100e2ddd0:     	b.ne	0x100e2dde4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x9c4>
100e2ddd4:     	ldr	x8, [x26, #0x8]
100e2ddd8:     	ldr	x8, [x8, #0x30]
100e2dddc:     	mov	x0, x26
100e2dde0:     	blr	x8
100e2dde4:     	ldr	x8, [x24]
100e2dde8:     	add	x8, x8, #0x1
100e2ddec:     	str	x8, [x24]
100e2ddf0:     	ldr	x8, [x26]
100e2ddf4:     	subs	x8, x8, #0x1
100e2ddf8:     	str	x8, [x26]
100e2ddfc:     	b.ne	0x100e2de20 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xa00>
100e2de00:     	ldr	x8, [x26, #0x8]
100e2de04:     	ldr	x8, [x8, #0x30]
100e2de08:     	mov	x0, x26
100e2de0c:     	blr	x8
100e2de10:     	b	0x100e2de20 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xa00>
100e2de14:     	ldr	x8, [x24]
100e2de18:     	add	x8, x8, #0x1
100e2de1c:     	str	x8, [x24]
100e2de20:     	cbz	x19, 0x100e2df74 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xb54>
100e2de24:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2de28:     	ldr	x2, [x8, #0x108]
100e2de2c:     	mov	x0, x21
100e2de30:     	mov	x1, x19
100e2de34:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2de38:     	cbz	x0, 0x100e2de80 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xa60>
100e2de3c:     	mov	x27, x0
100e2de40:     	mov	w8, #0x97               ; =151
100e2de44:     	str	w8, [x22, #0x28]
100e2de48:     	mov	x0, x21
100e2de4c:     	mov	x1, x27
100e2de50:     	mov	x2, x24
100e2de54:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e2de58:     	mov	x26, x0
100e2de5c:     	ldr	x8, [x27]
100e2de60:     	subs	x8, x8, #0x1
100e2de64:     	str	x8, [x27]
100e2de68:     	b.ne	0x100e2de7c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xa5c>
100e2de6c:     	ldr	x8, [x27, #0x8]
100e2de70:     	ldr	x8, [x8, #0x30]
100e2de74:     	mov	x0, x27
100e2de78:     	blr	x8
100e2de7c:     	cbnz	x26, 0x100e2e29c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xe7c>
100e2de80:     	ldr	q0, [x21, #0x60]
100e2de84:     	stur	q0, [x29, #-0x70]
100e2de88:     	ldr	x8, [x21, #0x70]
100e2de8c:     	stur	x8, [x29, #-0x60]
100e2de90:     	stp	xzr, xzr, [x21, #0x68]
100e2de94:     	stur	xzr, [x21, #0x60]
100e2de98:     	ldur	q0, [x29, #-0x70]
100e2de9c:     	str	q0, [sp, #0x90]
100e2dea0:     	ldur	x8, [x29, #-0x60]
100e2dea4:     	str	x8, [sp, #0xa0]
100e2dea8:     	stp	xzr, xzr, [x29, #-0x68]
100e2deac:     	stur	xzr, [x29, #-0x70]
100e2deb0:     	ldr	x26, [x21, #0x140]
100e2deb4:     	cbz	x26, 0x100e2dec4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xaa4>
100e2deb8:     	ldr	x8, [x26]
100e2debc:     	add	x8, x8, #0x1
100e2dec0:     	str	x8, [x26]
100e2dec4:     	ldr	x27, [sp, #0xa0]
100e2dec8:     	mov	x0, x22
100e2decc:     	mov	w1, #0x97               ; =151
100e2ded0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e2ded4:     	cbz	x27, 0x100e2dee8 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xac8>
100e2ded8:     	str	x27, [x0, #0x10]
100e2dedc:     	ldr	x8, [x27]
100e2dee0:     	add	x8, x8, #0x1
100e2dee4:     	str	x8, [x27]
100e2dee8:     	ldr	x8, [sp, #0xa0]
100e2deec:     	cbz	x8, 0x100e2df18 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xaf8>
100e2def0:     	ldr	x9, [x8]
100e2def4:     	subs	x9, x9, #0x1
100e2def8:     	str	x9, [x8]
100e2defc:     	b.ne	0x100e2df18 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xaf8>
100e2df00:     	ldr	x9, [x8, #0x8]
100e2df04:     	ldr	x9, [x9, #0x30]
100e2df08:     	mov	x27, x0
100e2df0c:     	mov	x0, x8
100e2df10:     	blr	x9
100e2df14:     	mov	x0, x27
100e2df18:     	str	x0, [sp, #0xa0]
100e2df1c:     	add	x1, sp, #0x90
100e2df20:     	mov	x0, x21
100e2df24:     	bl	0x100e285a8 <_PUBLISH_CURRENT_EXCEPTION>
100e2df28:     	ldr	x8, [x21, #0x140]
100e2df2c:     	ldr	x1, [x8, #0x8]
100e2df30:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2df34:     	ldr	x8, [x8, #0x1d0]
100e2df38:     	ldr	x2, [x8]
100e2df3c:     	mov	x0, x21
100e2df40:     	bl	0x100e286e8 <_EXCEPTION_MATCH_BOOL>
100e2df44:     	cbz	w0, 0x100e2e084 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xc64>
100e2df48:     	ldr	x0, [x21, #0x140]
100e2df4c:     	str	x26, [x21, #0x140]
100e2df50:     	cbz	x0, 0x100e2dda4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x984>
100e2df54:     	ldr	x8, [x0]
100e2df58:     	subs	x8, x8, #0x1
100e2df5c:     	str	x8, [x0]
100e2df60:     	b.ne	0x100e2dda4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x984>
100e2df64:     	ldr	x8, [x0, #0x8]
100e2df68:     	ldr	x8, [x8, #0x30]
100e2df6c:     	blr	x8
100e2df70:     	b	0x100e2dda4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x984>
100e2df74:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2df78:     	ldr	x2, [x8, #0xef0]
100e2df7c:     	sub	x1, x29, #0x70
100e2df80:     	mov	x0, x21
100e2df84:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e2df88:     	ldur	x8, [x29, #-0x70]
100e2df8c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2df90:     	ldr	x9, [x9, #0x388]
100e2df94:     	cmp	x8, x9
100e2df98:     	ccmp	x8, #0x0, #0x4, ne
100e2df9c:     	b.eq	0x100e2dfb8 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xb98>
100e2dfa0:     	sub	x1, x29, #0x70
100e2dfa4:     	sub	x8, x29, #0x70
100e2dfa8:     	orr	x2, x8, #0x8
100e2dfac:     	add	x3, x8, #0x10
100e2dfb0:     	mov	x0, x21
100e2dfb4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e2dfb8:     	ldur	x26, [x29, #-0x68]
100e2dfbc:     	ldr	x27, [x21, #0x140]
100e2dfc0:     	cmp	x27, x26
100e2dfc4:     	b.eq	0x100e2de98 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xa78>
100e2dfc8:     	cbz	x27, 0x100e2de98 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xa78>
100e2dfcc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2dfd0:     	ldr	x8, [x8, #0x388]
100e2dfd4:     	cmp	x27, x8
100e2dfd8:     	b.eq	0x100e2de98 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xa78>
100e2dfdc:     	mov	x0, x27
100e2dfe0:     	mov	x8, x0
100e2dfe4:     	ldr	x0, [x0, #0x30]
100e2dfe8:     	cbz	x0, 0x100e2e014 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xbf4>
100e2dfec:     	cmp	x0, x26
100e2dff0:     	b.ne	0x100e2dfe0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xbc0>
100e2dff4:     	str	xzr, [x8, #0x30]
100e2dff8:     	ldr	x8, [x0]
100e2dffc:     	subs	x8, x8, #0x1
100e2e000:     	str	x8, [x0]
100e2e004:     	b.ne	0x100e2e014 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xbf4>
100e2e008:     	ldr	x8, [x0, #0x8]
100e2e00c:     	ldr	x8, [x8, #0x30]
100e2e010:     	blr	x8
100e2e014:     	ldr	x8, [x27]
100e2e018:     	add	x8, x8, #0x1
100e2e01c:     	str	x8, [x27]
100e2e020:     	ldr	x0, [x26, #0x30]
100e2e024:     	str	x27, [x26, #0x30]
100e2e028:     	cbz	x0, 0x100e2de98 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xa78>
100e2e02c:     	ldr	x8, [x0]
100e2e030:     	subs	x8, x8, #0x1
100e2e034:     	str	x8, [x0]
100e2e038:     	b.ne	0x100e2de98 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xa78>
100e2e03c:     	ldr	x8, [x0, #0x8]
100e2e040:     	ldr	x8, [x8, #0x30]
100e2e044:     	blr	x8
100e2e048:     	b	0x100e2de98 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xa78>
100e2e04c:     	mov	x0, x21
100e2e050:     	bl	0x100e2c298 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e2e054:     	mov	x24, #0x0               ; =0
100e2e058:     	tbnz	w0, #0x0, 0x100e2e13c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xd1c>
100e2e05c:     	b	0x100e2e198 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xd78>
100e2e060:     	mov	x24, #0x0               ; =0
100e2e064:     	ldr	q0, [x21, #0x60]
100e2e068:     	stur	q0, [x29, #-0x70]
100e2e06c:     	ldr	x8, [x21, #0x70]
100e2e070:     	stur	x8, [x29, #-0x60]
100e2e074:     	stp	xzr, xzr, [x21, #0x68]
100e2e078:     	str	xzr, [x21, #0x60]
100e2e07c:     	mov	w1, #0x93               ; =147
100e2e080:     	b	0x100e2d6f0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x2d0>
100e2e084:     	sub	x1, x29, #0x70
100e2e088:     	mov	x0, x21
100e2e08c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e2e090:     	tbz	w0, #0x0, 0x100e2e42c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x100c>
100e2e094:     	mov	w1, #0x0                ; =0
100e2e098:     	ldur	x8, [x29, #-0x60]
100e2e09c:     	cbz	x8, 0x100e2e0b4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xc94>
100e2e0a0:     	ldr	x9, [x8, #0x18]
100e2e0a4:     	cmp	x9, x22
100e2e0a8:     	b.ne	0x100e2e0b4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xc94>
100e2e0ac:     	ldr	w8, [x8, #0x24]
100e2e0b0:     	str	w8, [x22, #0x28]
100e2e0b4:     	ldur	q0, [x29, #-0x70]
100e2e0b8:     	str	q0, [sp, #0x70]
100e2e0bc:     	ldur	x8, [x29, #-0x60]
100e2e0c0:     	str	x8, [sp, #0x80]
100e2e0c4:     	stp	xzr, xzr, [x29, #-0x68]
100e2e0c8:     	stur	xzr, [x29, #-0x70]
100e2e0cc:     	ldr	x0, [x21, #0x140]
100e2e0d0:     	str	x26, [x21, #0x140]
100e2e0d4:     	cbz	x0, 0x100e2e0fc <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xcdc>
100e2e0d8:     	ldr	x8, [x0]
100e2e0dc:     	subs	x8, x8, #0x1
100e2e0e0:     	str	x8, [x0]
100e2e0e4:     	b.ne	0x100e2e0fc <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xcdc>
100e2e0e8:     	ldr	x8, [x0, #0x8]
100e2e0ec:     	ldr	x8, [x8, #0x30]
100e2e0f0:     	mov	x26, x1
100e2e0f4:     	blr	x8
100e2e0f8:     	mov	x1, x26
100e2e0fc:     	ldr	q0, [sp, #0x70]
100e2e100:     	stur	q0, [x29, #-0x70]
100e2e104:     	ldr	x8, [sp, #0x80]
100e2e108:     	stur	x8, [x29, #-0x60]
100e2e10c:     	b	0x100e2e1b4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xd94>
100e2e110:     	mov	x0, x21
100e2e114:     	bl	0x100e2c298 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e2e118:     	tbz	w0, #0x0, 0x100e2e198 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xd78>
100e2e11c:     	ldr	x8, [x24]
100e2e120:     	subs	x8, x8, #0x1
100e2e124:     	str	x8, [x24]
100e2e128:     	b.ne	0x100e2e13c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xd1c>
100e2e12c:     	ldr	x8, [x24, #0x8]
100e2e130:     	ldr	x8, [x8, #0x30]
100e2e134:     	mov	x0, x24
100e2e138:     	blr	x8
100e2e13c:     	ldr	x8, [x25]
100e2e140:     	subs	x8, x8, #0x1
100e2e144:     	str	x8, [x25]
100e2e148:     	b.ne	0x100e2e15c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xd3c>
100e2e14c:     	ldr	x8, [x25, #0x8]
100e2e150:     	ldr	x8, [x8, #0x30]
100e2e154:     	mov	x0, x25
100e2e158:     	blr	x8
100e2e15c:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e2e160:     	cbz	x0, 0x100e2e414 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xff4>
100e2e164:     	mov	x1, x0
100e2e168:     	mov	w8, #0x9a               ; =154
100e2e16c:     	str	w8, [x22, #0x28]
100e2e170:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2e174:     	ldr	x2, [x8, #0x110]
100e2e178:     	mov	x0, x21
100e2e17c:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e2e180:     	cbz	x0, 0x100e2e27c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xe5c>
100e2e184:     	stur	x0, [x29, #-0x70]
100e2e188:     	sub	x1, x29, #0x70
100e2e18c:     	mov	x0, x21
100e2e190:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e2e194:     	b	0x100e2e294 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xe74>
100e2e198:     	ldr	q0, [x21, #0x60]
100e2e19c:     	stur	q0, [x29, #-0x70]
100e2e1a0:     	ldr	x8, [x21, #0x70]
100e2e1a4:     	stur	x8, [x29, #-0x60]
100e2e1a8:     	stp	xzr, xzr, [x21, #0x68]
100e2e1ac:     	str	xzr, [x21, #0x60]
100e2e1b0:     	mov	w1, #0x95               ; =149
100e2e1b4:     	ldur	q0, [x29, #-0x70]
100e2e1b8:     	str	q0, [sp, #0x50]
100e2e1bc:     	ldur	x8, [x29, #-0x60]
100e2e1c0:     	str	x8, [sp, #0x60]
100e2e1c4:     	stp	xzr, xzr, [x29, #-0x68]
100e2e1c8:     	stur	xzr, [x29, #-0x70]
100e2e1cc:     	cbz	x24, 0x100e2e1f8 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xdd8>
100e2e1d0:     	ldr	x8, [x24]
100e2e1d4:     	subs	x8, x8, #0x1
100e2e1d8:     	str	x8, [x24]
100e2e1dc:     	b.ne	0x100e2e1f8 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xdd8>
100e2e1e0:     	ldr	x8, [x24, #0x8]
100e2e1e4:     	ldr	x8, [x8, #0x30]
100e2e1e8:     	mov	x0, x24
100e2e1ec:     	mov	x26, x1
100e2e1f0:     	blr	x8
100e2e1f4:     	mov	x1, x26
100e2e1f8:     	ldr	x8, [x25]
100e2e1fc:     	subs	x8, x8, #0x1
100e2e200:     	str	x8, [x25]
100e2e204:     	b.ne	0x100e2e220 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xe00>
100e2e208:     	ldr	x8, [x25, #0x8]
100e2e20c:     	ldr	x8, [x8, #0x30]
100e2e210:     	mov	x0, x25
100e2e214:     	mov	x25, x1
100e2e218:     	blr	x8
100e2e21c:     	mov	x1, x25
100e2e220:     	ldr	q0, [sp, #0x50]
100e2e224:     	stur	q0, [x29, #-0x70]
100e2e228:     	ldr	x8, [sp, #0x60]
100e2e22c:     	stur	x8, [x29, #-0x60]
100e2e230:     	b	0x100e2d6f0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x2d0>
100e2e234:     	mov	x0, x25
100e2e238:     	cbz	x8, 0x100e2dc4c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x82c>
100e2e23c:     	ldr	q0, [x21, #0x60]
100e2e240:     	stur	q0, [x29, #-0x70]
100e2e244:     	ldr	x8, [x21, #0x70]
100e2e248:     	stur	x8, [x29, #-0x60]
100e2e24c:     	stp	xzr, xzr, [x21, #0x68]
100e2e250:     	str	xzr, [x21, #0x60]
100e2e254:     	ldr	x8, [x0]
100e2e258:     	subs	x8, x8, #0x1
100e2e25c:     	str	x8, [x0]
100e2e260:     	b.ne	0x100e2e270 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xe50>
100e2e264:     	ldr	x8, [x0, #0x8]
100e2e268:     	ldr	x8, [x8, #0x30]
100e2e26c:     	blr	x8
100e2e270:     	mov	x24, #0x0               ; =0
100e2e274:     	mov	w1, #0x92               ; =146
100e2e278:     	b	0x100e2d6f0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x2d0>
100e2e27c:     	ldr	q0, [x21, #0x60]
100e2e280:     	stur	q0, [x29, #-0x70]
100e2e284:     	ldr	x8, [x21, #0x70]
100e2e288:     	stur	x8, [x29, #-0x60]
100e2e28c:     	stp	xzr, xzr, [x21, #0x68]
100e2e290:     	str	xzr, [x21, #0x60]
100e2e294:     	mov	w1, #0x9a               ; =154
100e2e298:     	b	0x100e2d6f0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x2d0>
100e2e29c:     	mov	x0, x21
100e2e2a0:     	mov	w1, #0x2                ; =2
100e2e2a4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e2e2a8:     	mov	x22, x0
100e2e2ac:     	str	x26, [x0, #0x18]
100e2e2b0:     	mov	x0, x21
100e2e2b4:     	mov	x1, #0x0                ; =0
100e2e2b8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e2e2bc:     	mov	x26, x22
100e2e2c0:     	str	x0, [x22, #0x20]
100e2e2c4:     	ldr	x8, [x24]
100e2e2c8:     	subs	x8, x8, #0x1
100e2e2cc:     	str	x8, [x24]
100e2e2d0:     	b.eq	0x100e2e334 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xf14>
100e2e2d4:     	ldr	x8, [x25]
100e2e2d8:     	subs	x8, x8, #0x1
100e2e2dc:     	str	x8, [x25]
100e2e2e0:     	b.eq	0x100e2e354 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xf34>
100e2e2e4:     	ldr	x0, [x21, #0x38]
100e2e2e8:     	bl	0x100e25660 <_popFrameStack>
100e2e2ec:     	ldr	x8, [x23]
100e2e2f0:     	subs	x8, x8, #0x1
100e2e2f4:     	str	x8, [x23]
100e2e2f8:     	b.eq	0x100e2e37c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xf5c>
100e2e2fc:     	ldr	x8, [x24]
100e2e300:     	subs	x8, x8, #0x1
100e2e304:     	str	x8, [x24]
100e2e308:     	b.eq	0x100e2e39c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xf7c>
100e2e30c:     	ldr	x8, [x20]
100e2e310:     	subs	x8, x8, #0x1
100e2e314:     	str	x8, [x20]
100e2e318:     	b.eq	0x100e2e3bc <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xf9c>
100e2e31c:     	ldr	x8, [x19]
100e2e320:     	subs	x8, x8, #0x1
100e2e324:     	str	x8, [x19]
100e2e328:     	mov	x0, x26
100e2e32c:     	b.ne	0x100e2d920 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x500>
100e2e330:     	b	0x100e2d908 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x4e8>
100e2e334:     	ldr	x8, [x24, #0x8]
100e2e338:     	ldr	x8, [x8, #0x30]
100e2e33c:     	mov	x0, x24
100e2e340:     	blr	x8
100e2e344:     	ldr	x8, [x25]
100e2e348:     	subs	x8, x8, #0x1
100e2e34c:     	str	x8, [x25]
100e2e350:     	b.ne	0x100e2e2e4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xec4>
100e2e354:     	ldr	x8, [x25, #0x8]
100e2e358:     	ldr	x8, [x8, #0x30]
100e2e35c:     	mov	x0, x25
100e2e360:     	blr	x8
100e2e364:     	ldr	x0, [x21, #0x38]
100e2e368:     	bl	0x100e25660 <_popFrameStack>
100e2e36c:     	ldr	x8, [x23]
100e2e370:     	subs	x8, x8, #0x1
100e2e374:     	str	x8, [x23]
100e2e378:     	b.ne	0x100e2e2fc <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xedc>
100e2e37c:     	ldr	x8, [x23, #0x8]
100e2e380:     	ldr	x8, [x8, #0x30]
100e2e384:     	mov	x0, x23
100e2e388:     	blr	x8
100e2e38c:     	ldr	x8, [x24]
100e2e390:     	subs	x8, x8, #0x1
100e2e394:     	str	x8, [x24]
100e2e398:     	b.ne	0x100e2e30c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xeec>
100e2e39c:     	ldr	x8, [x24, #0x8]
100e2e3a0:     	ldr	x8, [x8, #0x30]
100e2e3a4:     	mov	x0, x24
100e2e3a8:     	blr	x8
100e2e3ac:     	ldr	x8, [x20]
100e2e3b0:     	subs	x8, x8, #0x1
100e2e3b4:     	str	x8, [x20]
100e2e3b8:     	b.ne	0x100e2e31c <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xefc>
100e2e3bc:     	ldr	x8, [x20, #0x8]
100e2e3c0:     	ldr	x8, [x8, #0x30]
100e2e3c4:     	mov	x0, x20
100e2e3c8:     	blr	x8
100e2e3cc:     	ldr	x8, [x19]
100e2e3d0:     	subs	x8, x8, #0x1
100e2e3d4:     	str	x8, [x19]
100e2e3d8:     	mov	x0, x26
100e2e3dc:     	b.ne	0x100e2d920 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x500>
100e2e3e0:     	b	0x100e2d908 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x4e8>
100e2e3e4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2e3e8:     	ldr	x2, [x8, #0xf38]
100e2e3ec:     	sub	x1, x29, #0x70
100e2e3f0:     	mov	x0, x21
100e2e3f4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2e3f8:     	b	0x100e2dac8 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x6a8>
100e2e3fc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2e400:     	ldr	x2, [x8, #0xf38]
100e2e404:     	sub	x1, x29, #0x70
100e2e408:     	mov	x0, x21
100e2e40c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2e410:     	b	0x100e2dccc <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0x8ac>
100e2e414:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2e418:     	ldr	x2, [x8, #0xf38]
100e2e41c:     	sub	x1, x29, #0x70
100e2e420:     	mov	x0, x21
100e2e424:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2e428:     	b	0x100e2e294 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xe74>
100e2e42c:     	mov	w1, #0x96               ; =150
100e2e430:     	ldur	x8, [x29, #-0x60]
100e2e434:     	cbnz	x8, 0x100e2e0a0 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xc80>
100e2e438:     	b	0x100e2e0b4 <_impl_backend$services$story_document_route_service$$$function__11__extract_txt+0xc94>

0000000100e2e43c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive>:
100e2e43c:     	sub	sp, sp, #0x120
100e2e440:     	stp	x28, x27, [sp, #0xc0]
100e2e444:     	stp	x26, x25, [sp, #0xd0]
100e2e448:     	stp	x24, x23, [sp, #0xe0]
100e2e44c:     	stp	x22, x21, [sp, #0xf0]
100e2e450:     	stp	x20, x19, [sp, #0x100]
100e2e454:     	stp	x29, x30, [sp, #0x110]
100e2e458:     	add	x29, sp, #0x110
100e2e45c:     	mov	x21, x0
100e2e460:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2e464:     	ldr	x8, [x8, #0x10]
100e2e468:     	ldr	x8, [x8]
100e2e46c:     	stur	x8, [x29, #-0x60]
100e2e470:     	ldp	x20, x19, [x2]
100e2e474:     	stp	xzr, xzr, [sp, #0x70]
100e2e478:     	str	xzr, [sp, #0x80]
100e2e47c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2e480:     	ldr	x23, [x8, #0xe38]
100e2e484:     	cbz	x23, 0x100e2e4c4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x88>
100e2e488:     	ldr	x8, [x23]
100e2e48c:     	cmp	x8, #0x2
100e2e490:     	b.lt	0x100e2e4a0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x64>
100e2e494:     	sub	x8, x8, #0x1
100e2e498:     	str	x8, [x23]
100e2e49c:     	b	0x100e2e4c4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x88>
100e2e4a0:     	ldr	x9, [x23, #0x10]
100e2e4a4:     	cbz	x9, 0x100e2e4ec <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xb0>
100e2e4a8:     	subs	x8, x8, #0x1
100e2e4ac:     	str	x8, [x23]
100e2e4b0:     	b.ne	0x100e2e4c4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x88>
100e2e4b4:     	ldr	x8, [x23, #0x8]
100e2e4b8:     	ldr	x8, [x8, #0x30]
100e2e4bc:     	mov	x0, x23
100e2e4c0:     	blr	x8
100e2e4c4:     	adrp	x22, 0x102622000 <__MergedGlobals.111+0x168>
100e2e4c8:     	add	x22, x22, #0xd80
100e2e4cc:     	ldr	x1, [x22]
100e2e4d0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e2e4d4:     	ldr	x2, [x8, #0xde0]
100e2e4d8:     	mov	x0, x21
100e2e4dc:     	mov	w3, #0x38               ; =56
100e2e4e0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e2e4e4:     	mov	x23, x0
100e2e4e8:     	str	x0, [x22, #0xb8]
100e2e4ec:     	ldr	x9, [x21, #0x38]
100e2e4f0:     	add	x10, x23, #0x58
100e2e4f4:     	ldr	x8, [x9, #0x8]
100e2e4f8:     	str	x8, [x23, #0x88]
100e2e4fc:     	str	x10, [x9, #0x8]
100e2e500:     	cbz	x8, 0x100e2e54c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x110>
100e2e504:     	ldrb	w9, [x8, #0x45]
100e2e508:     	cmp	w9, #0x1
100e2e50c:     	b.eq	0x100e2e52c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xf0>
100e2e510:     	ldr	x9, [x8, #0x38]
100e2e514:     	ldr	x10, [x8, #0x20]
100e2e518:     	ldrsw	x11, [x10, #0xa8]
100e2e51c:     	add	x10, x10, x11, lsl #1
100e2e520:     	add	x10, x10, #0xb8
100e2e524:     	cmp	x9, x10
100e2e528:     	b.lo	0x100e2e54c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x110>
100e2e52c:     	ldr	x9, [x23, #0x80]
100e2e530:     	cbz	x9, 0x100e2e54c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x110>
100e2e534:     	ldr	x8, [x8, #0x28]
100e2e538:     	str	x8, [x9, #0x10]
100e2e53c:     	cbz	x8, 0x100e2e54c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x110>
100e2e540:     	ldr	x9, [x8]
100e2e544:     	add	x9, x9, #0x1
100e2e548:     	str	x9, [x8]
100e2e54c:     	str	wzr, [x23, #0x40]
100e2e550:     	ldr	x8, [x23]
100e2e554:     	add	x8, x8, #0x1
100e2e558:     	str	x8, [x23]
100e2e55c:     	mov	w8, #0x9d               ; =157
100e2e560:     	str	w8, [x23, #0x28]
100e2e564:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2e568:     	ldr	x2, [x8, #0x118]
100e2e56c:     	mov	x0, x21
100e2e570:     	mov	x1, x19
100e2e574:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e2e578:     	mov	x22, x0
100e2e57c:     	cbz	x0, 0x100e2e604 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1c8>
100e2e580:     	mov	x0, x21
100e2e584:     	mov	x1, x22
100e2e588:     	bl	0x10256fa2c <_BUILTIN_LEN>
100e2e58c:     	mov	x24, x0
100e2e590:     	cbz	x0, 0x100e2e634 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1f8>
100e2e594:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2e598:     	ldr	x2, [x8, #0xec0]
100e2e59c:     	mov	x0, x21
100e2e5a0:     	mov	x1, x20
100e2e5a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2e5a8:     	cbz	x0, 0x100e2e660 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x224>
100e2e5ac:     	mov	x25, x0
100e2e5b0:     	mov	x0, x24
100e2e5b4:     	mov	x1, x25
100e2e5b8:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
100e2e5bc:     	mov	x26, x0
100e2e5c0:     	ldr	x8, [x24]
100e2e5c4:     	subs	x8, x8, #0x1
100e2e5c8:     	str	x8, [x24]
100e2e5cc:     	b.eq	0x100e2e6b0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x274>
100e2e5d0:     	ldr	x8, [x25]
100e2e5d4:     	subs	x8, x8, #0x1
100e2e5d8:     	str	x8, [x25]
100e2e5dc:     	b.eq	0x100e2e6d0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x294>
100e2e5e0:     	cmp	w26, #0x1
100e2e5e4:     	b.eq	0x100e2e6e8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x2ac>
100e2e5e8:     	cmn	w26, #0x1
100e2e5ec:     	b.ne	0x100e2ea90 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x654>
100e2e5f0:     	mov	x27, #0x0               ; =0
100e2e5f4:     	mov	x26, #0x0               ; =0
100e2e5f8:     	mov	x25, #0x0               ; =0
100e2e5fc:     	mov	x24, #0x0               ; =0
100e2e600:     	b	0x100e2e640 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x204>
100e2e604:     	mov	x27, #0x0               ; =0
100e2e608:     	mov	x26, #0x0               ; =0
100e2e60c:     	mov	x25, #0x0               ; =0
100e2e610:     	mov	x24, #0x0               ; =0
100e2e614:     	ldr	q0, [x21, #0x60]
100e2e618:     	str	q0, [sp, #0x70]
100e2e61c:     	ldr	x8, [x21, #0x70]
100e2e620:     	str	x8, [sp, #0x80]
100e2e624:     	stp	xzr, xzr, [x21, #0x68]
100e2e628:     	str	xzr, [x21, #0x60]
100e2e62c:     	mov	w1, #0x9d               ; =157
100e2e630:     	b	0x100e2e760 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x324>
100e2e634:     	mov	x27, #0x0               ; =0
100e2e638:     	mov	x26, #0x0               ; =0
100e2e63c:     	mov	x25, #0x0               ; =0
100e2e640:     	ldr	q0, [x21, #0x60]
100e2e644:     	str	q0, [sp, #0x70]
100e2e648:     	ldr	x8, [x21, #0x70]
100e2e64c:     	str	x8, [sp, #0x80]
100e2e650:     	stp	xzr, xzr, [x21, #0x68]
100e2e654:     	str	xzr, [x21, #0x60]
100e2e658:     	mov	w1, #0x9e               ; =158
100e2e65c:     	b	0x100e2e760 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x324>
100e2e660:     	ldr	q0, [x21, #0x60]
100e2e664:     	str	q0, [sp, #0x70]
100e2e668:     	ldr	x8, [x21, #0x70]
100e2e66c:     	str	x8, [sp, #0x80]
100e2e670:     	stp	xzr, xzr, [x21, #0x68]
100e2e674:     	str	xzr, [x21, #0x60]
100e2e678:     	ldr	x8, [x24]
100e2e67c:     	subs	x8, x8, #0x1
100e2e680:     	str	x8, [x24]
100e2e684:     	b.ne	0x100e2e698 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x25c>
100e2e688:     	ldr	x8, [x24, #0x8]
100e2e68c:     	ldr	x8, [x8, #0x30]
100e2e690:     	mov	x0, x24
100e2e694:     	blr	x8
100e2e698:     	mov	x27, #0x0               ; =0
100e2e69c:     	mov	x26, #0x0               ; =0
100e2e6a0:     	mov	x25, #0x0               ; =0
100e2e6a4:     	mov	x24, #0x0               ; =0
100e2e6a8:     	mov	w1, #0x9e               ; =158
100e2e6ac:     	b	0x100e2e760 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x324>
100e2e6b0:     	ldr	x8, [x24, #0x8]
100e2e6b4:     	ldr	x8, [x8, #0x30]
100e2e6b8:     	mov	x0, x24
100e2e6bc:     	blr	x8
100e2e6c0:     	ldr	x8, [x25]
100e2e6c4:     	subs	x8, x8, #0x1
100e2e6c8:     	str	x8, [x25]
100e2e6cc:     	b.ne	0x100e2e5e0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1a4>
100e2e6d0:     	ldr	x8, [x25, #0x8]
100e2e6d4:     	ldr	x8, [x8, #0x30]
100e2e6d8:     	mov	x0, x25
100e2e6dc:     	blr	x8
100e2e6e0:     	cmp	w26, #0x1
100e2e6e4:     	b.ne	0x100e2e5e8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1ac>
100e2e6e8:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e2e6ec:     	cbz	x0, 0x100e2f19c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xd60>
100e2e6f0:     	mov	x1, x0
100e2e6f4:     	mov	w8, #0x9f               ; =159
100e2e6f8:     	str	w8, [x23, #0x28]
100e2e6fc:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2e700:     	ldr	x2, [x8, #0x120]
100e2e704:     	mov	x0, x21
100e2e708:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e2e70c:     	cbz	x0, 0x100e2e734 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x2f8>
100e2e710:     	str	x0, [sp, #0x70]
100e2e714:     	add	x1, sp, #0x70
100e2e718:     	mov	x0, x21
100e2e71c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e2e720:     	mov	x27, #0x0               ; =0
100e2e724:     	mov	x26, #0x0               ; =0
100e2e728:     	mov	x25, #0x0               ; =0
100e2e72c:     	mov	x24, #0x0               ; =0
100e2e730:     	b	0x100e2e75c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x320>
100e2e734:     	mov	x27, #0x0               ; =0
100e2e738:     	mov	x26, #0x0               ; =0
100e2e73c:     	mov	x25, #0x0               ; =0
100e2e740:     	mov	x24, #0x0               ; =0
100e2e744:     	ldr	q0, [x21, #0x60]
100e2e748:     	str	q0, [sp, #0x70]
100e2e74c:     	ldr	x8, [x21, #0x70]
100e2e750:     	str	x8, [sp, #0x80]
100e2e754:     	stp	xzr, xzr, [x21, #0x68]
100e2e758:     	str	xzr, [x21, #0x60]
100e2e75c:     	mov	w1, #0x9f               ; =159
100e2e760:     	ldr	x28, [sp, #0x80]
100e2e764:     	cbz	x28, 0x100e2e798 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x35c>
100e2e768:     	ldr	x8, [x28, #0x18]
100e2e76c:     	cmp	x8, x23
100e2e770:     	b.eq	0x100e2e7d4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x398>
100e2e774:     	mov	x0, x23
100e2e778:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e2e77c:     	str	x28, [x0, #0x10]
100e2e780:     	ldr	x8, [x28]
100e2e784:     	add	x8, x8, #0x1
100e2e788:     	str	x8, [x28]
100e2e78c:     	ldr	x8, [sp, #0x80]
100e2e790:     	cbnz	x8, 0x100e2e7a8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x36c>
100e2e794:     	b	0x100e2e7d0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x394>
100e2e798:     	mov	x0, x23
100e2e79c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e2e7a0:     	ldr	x8, [sp, #0x80]
100e2e7a4:     	cbz	x8, 0x100e2e7d0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x394>
100e2e7a8:     	ldr	x9, [x8]
100e2e7ac:     	subs	x9, x9, #0x1
100e2e7b0:     	str	x9, [x8]
100e2e7b4:     	b.ne	0x100e2e7d0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x394>
100e2e7b8:     	ldr	x9, [x8, #0x8]
100e2e7bc:     	ldr	x9, [x9, #0x30]
100e2e7c0:     	mov	x28, x0
100e2e7c4:     	mov	x0, x8
100e2e7c8:     	blr	x9
100e2e7cc:     	mov	x0, x28
100e2e7d0:     	str	x0, [sp, #0x80]
100e2e7d4:     	stp	x26, x27, [sp, #0x28]
100e2e7d8:     	stp	x24, x25, [sp, #0x18]
100e2e7dc:     	stp	x19, x22, [sp, #0x8]
100e2e7e0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e2e7e4:     	add	x1, x1, #0xbb8
100e2e7e8:     	str	x20, [sp]
100e2e7ec:     	mov	x0, x23
100e2e7f0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e2e7f4:     	adrp	x28, 0x102622000 <__MergedGlobals.111+0x168>
100e2e7f8:     	ldr	x0, [x28, #0xe38]
100e2e7fc:     	cmp	x23, x0
100e2e800:     	b.ne	0x100e2e824 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x3e8>
100e2e804:     	ldr	x8, [x0]
100e2e808:     	subs	x8, x8, #0x1
100e2e80c:     	str	x8, [x0]
100e2e810:     	b.ne	0x100e2e820 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x3e4>
100e2e814:     	ldr	x8, [x0, #0x8]
100e2e818:     	ldr	x8, [x8, #0x30]
100e2e81c:     	blr	x8
100e2e820:     	str	xzr, [x28, #0xe38]
100e2e824:     	ldr	x8, [x21, #0x38]
100e2e828:     	ldr	x9, [x8, #0x8]
100e2e82c:     	ldp	x23, x9, [x9, #0x28]
100e2e830:     	str	x9, [x8, #0x8]
100e2e834:     	mov	w8, #-0x1               ; =-1
100e2e838:     	str	w8, [x23, #0x40]
100e2e83c:     	ldr	x0, [x23, #0x10]
100e2e840:     	cbz	x0, 0x100e2e858 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x41c>
100e2e844:     	str	xzr, [x23, #0x10]
100e2e848:     	ldr	x8, [x0]
100e2e84c:     	subs	x8, x8, #0x1
100e2e850:     	str	x8, [x0]
100e2e854:     	b.eq	0x100e2ea70 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x634>
100e2e858:     	ldr	x8, [x23]
100e2e85c:     	subs	x8, x8, #0x1
100e2e860:     	str	x8, [x23]
100e2e864:     	b.ne	0x100e2e878 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x43c>
100e2e868:     	ldr	x8, [x23, #0x8]
100e2e86c:     	ldr	x8, [x8, #0x30]
100e2e870:     	mov	x0, x23
100e2e874:     	blr	x8
100e2e878:     	str	xzr, [x23, #0x88]
100e2e87c:     	ldr	q0, [sp, #0x70]
100e2e880:     	str	q0, [sp, #0x50]
100e2e884:     	ldr	x8, [sp, #0x80]
100e2e888:     	str	x8, [sp, #0x60]
100e2e88c:     	stp	xzr, xzr, [sp, #0x70]
100e2e890:     	str	xzr, [sp, #0x80]
100e2e894:     	cbz	x22, 0x100e2e8b8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x47c>
100e2e898:     	ldr	x8, [x22]
100e2e89c:     	subs	x8, x8, #0x1
100e2e8a0:     	str	x8, [x22]
100e2e8a4:     	b.ne	0x100e2e8b8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x47c>
100e2e8a8:     	ldr	x8, [x22, #0x8]
100e2e8ac:     	ldr	x8, [x8, #0x30]
100e2e8b0:     	mov	x0, x22
100e2e8b4:     	blr	x8
100e2e8b8:     	cbz	x24, 0x100e2e8dc <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x4a0>
100e2e8bc:     	ldr	x8, [x24]
100e2e8c0:     	subs	x8, x8, #0x1
100e2e8c4:     	str	x8, [x24]
100e2e8c8:     	b.ne	0x100e2e8dc <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x4a0>
100e2e8cc:     	ldr	x8, [x24, #0x8]
100e2e8d0:     	ldr	x8, [x8, #0x30]
100e2e8d4:     	mov	x0, x24
100e2e8d8:     	blr	x8
100e2e8dc:     	cbz	x25, 0x100e2e900 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x4c4>
100e2e8e0:     	ldr	x8, [x25]
100e2e8e4:     	subs	x8, x8, #0x1
100e2e8e8:     	str	x8, [x25]
100e2e8ec:     	b.ne	0x100e2e900 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x4c4>
100e2e8f0:     	ldr	x8, [x25, #0x8]
100e2e8f4:     	ldr	x8, [x8, #0x30]
100e2e8f8:     	mov	x0, x25
100e2e8fc:     	blr	x8
100e2e900:     	cbz	x26, 0x100e2e924 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x4e8>
100e2e904:     	ldr	x8, [x26]
100e2e908:     	subs	x8, x8, #0x1
100e2e90c:     	str	x8, [x26]
100e2e910:     	b.ne	0x100e2e924 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x4e8>
100e2e914:     	ldr	x8, [x26, #0x8]
100e2e918:     	ldr	x8, [x8, #0x30]
100e2e91c:     	mov	x0, x26
100e2e920:     	blr	x8
100e2e924:     	cbz	x27, 0x100e2e948 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x50c>
100e2e928:     	ldr	x8, [x27]
100e2e92c:     	subs	x8, x8, #0x1
100e2e930:     	str	x8, [x27]
100e2e934:     	b.ne	0x100e2e948 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x50c>
100e2e938:     	ldr	x8, [x27, #0x8]
100e2e93c:     	ldr	x8, [x8, #0x30]
100e2e940:     	mov	x0, x27
100e2e944:     	blr	x8
100e2e948:     	ldr	q0, [sp, #0x50]
100e2e94c:     	str	q0, [sp, #0x70]
100e2e950:     	ldr	x8, [sp, #0x60]
100e2e954:     	str	x8, [sp, #0x80]
100e2e958:     	ldr	x8, [x20]
100e2e95c:     	subs	x8, x8, #0x1
100e2e960:     	str	x8, [x20]
100e2e964:     	b.eq	0x100e2ea3c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x600>
100e2e968:     	ldr	x8, [x19]
100e2e96c:     	subs	x8, x8, #0x1
100e2e970:     	str	x8, [x19]
100e2e974:     	b.eq	0x100e2ea5c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x620>
100e2e978:     	ldr	x8, [sp, #0x80]
100e2e97c:     	ldp	x0, x20, [x21, #0x60]
100e2e980:     	ldr	x19, [x21, #0x70]
100e2e984:     	ldr	q0, [sp, #0x70]
100e2e988:     	str	q0, [x21, #0x60]
100e2e98c:     	str	x8, [x21, #0x70]
100e2e990:     	cbz	x0, 0x100e2e9b0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x574>
100e2e994:     	ldr	x8, [x0]
100e2e998:     	subs	x8, x8, #0x1
100e2e99c:     	str	x8, [x0]
100e2e9a0:     	b.ne	0x100e2e9b0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x574>
100e2e9a4:     	ldr	x8, [x0, #0x8]
100e2e9a8:     	ldr	x8, [x8, #0x30]
100e2e9ac:     	blr	x8
100e2e9b0:     	cbz	x20, 0x100e2e9d4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x598>
100e2e9b4:     	ldr	x8, [x20]
100e2e9b8:     	subs	x8, x8, #0x1
100e2e9bc:     	str	x8, [x20]
100e2e9c0:     	b.ne	0x100e2e9d4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x598>
100e2e9c4:     	ldr	x8, [x20, #0x8]
100e2e9c8:     	ldr	x8, [x8, #0x30]
100e2e9cc:     	mov	x0, x20
100e2e9d0:     	blr	x8
100e2e9d4:     	mov	x0, #0x0                ; =0
100e2e9d8:     	cbz	x19, 0x100e2ea04 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x5c8>
100e2e9dc:     	ldr	x8, [x19]
100e2e9e0:     	subs	x8, x8, #0x1
100e2e9e4:     	str	x8, [x19]
100e2e9e8:     	b.ne	0x100e2ea04 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x5c8>
100e2e9ec:     	ldr	x8, [x19, #0x8]
100e2e9f0:     	ldr	x8, [x8, #0x30]
100e2e9f4:     	mov	x20, x0
100e2e9f8:     	mov	x0, x19
100e2e9fc:     	blr	x8
100e2ea00:     	mov	x0, x20
100e2ea04:     	ldur	x8, [x29, #-0x60]
100e2ea08:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2ea0c:     	ldr	x9, [x9, #0x10]
100e2ea10:     	ldr	x9, [x9]
100e2ea14:     	cmp	x9, x8
100e2ea18:     	b.ne	0x100e2f808 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x13cc>
100e2ea1c:     	ldp	x29, x30, [sp, #0x110]
100e2ea20:     	ldp	x20, x19, [sp, #0x100]
100e2ea24:     	ldp	x22, x21, [sp, #0xf0]
100e2ea28:     	ldp	x24, x23, [sp, #0xe0]
100e2ea2c:     	ldp	x26, x25, [sp, #0xd0]
100e2ea30:     	ldp	x28, x27, [sp, #0xc0]
100e2ea34:     	add	sp, sp, #0x120
100e2ea38:     	ret
100e2ea3c:     	ldr	x8, [x20, #0x8]
100e2ea40:     	ldr	x8, [x8, #0x30]
100e2ea44:     	mov	x0, x20
100e2ea48:     	blr	x8
100e2ea4c:     	ldr	x8, [x19]
100e2ea50:     	subs	x8, x8, #0x1
100e2ea54:     	str	x8, [x19]
100e2ea58:     	b.ne	0x100e2e978 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x53c>
100e2ea5c:     	ldr	x8, [x19, #0x8]
100e2ea60:     	ldr	x8, [x8, #0x30]
100e2ea64:     	mov	x0, x19
100e2ea68:     	blr	x8
100e2ea6c:     	b	0x100e2e978 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x53c>
100e2ea70:     	ldr	x8, [x0, #0x8]
100e2ea74:     	ldr	x8, [x8, #0x30]
100e2ea78:     	blr	x8
100e2ea7c:     	ldr	x8, [x23]
100e2ea80:     	subs	x8, x8, #0x1
100e2ea84:     	str	x8, [x23]
100e2ea88:     	b.ne	0x100e2e878 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x43c>
100e2ea8c:     	b	0x100e2e868 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x42c>
100e2ea90:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e2ea94:     	add	x8, x8, #0xf78
100e2ea98:     	ldr	x24, [x8, #0x10]
100e2ea9c:     	ldr	x8, [x24]
100e2eaa0:     	add	x8, x8, #0x1
100e2eaa4:     	str	x8, [x24]
100e2eaa8:     	mov	x0, x22
100e2eaac:     	bl	0x1024c22e4 <_MAKE_ITERATOR>
100e2eab0:     	cbz	x0, 0x100e2f000 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xbc4>
100e2eab4:     	str	x0, [sp, #0x48]
100e2eab8:     	mov	x28, #0x0               ; =0
100e2eabc:     	mov	x25, #0x0               ; =0
100e2eac0:     	mov	x26, x28
100e2eac4:     	mov	x28, x25
100e2eac8:     	b	0x100e2ead4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x698>
100e2eacc:     	mov	x28, x25
100e2ead0:     	cbnz	w27, 0x100e2eca8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x86c>
100e2ead4:     	ldr	x1, [sp, #0x48]
100e2ead8:     	ldr	x8, [x1, #0x8]
100e2eadc:     	ldr	x8, [x8, #0xe0]
100e2eae0:     	cbz	x8, 0x100e2f4d4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1098>
100e2eae4:     	mov	x0, x1
100e2eae8:     	blr	x8
100e2eaec:     	cbz	x0, 0x100e2f4e0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x10a4>
100e2eaf0:     	mov	x25, x0
100e2eaf4:     	cbz	x28, 0x100e2eb48 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x70c>
100e2eaf8:     	ldr	x8, [x28]
100e2eafc:     	subs	x8, x8, #0x1
100e2eb00:     	str	x8, [x28]
100e2eb04:     	b.ne	0x100e2eb18 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x6dc>
100e2eb08:     	ldr	x8, [x28, #0x8]
100e2eb0c:     	ldr	x8, [x8, #0x30]
100e2eb10:     	mov	x0, x28
100e2eb14:     	blr	x8
100e2eb18:     	ldr	x8, [x25]
100e2eb1c:     	add	x8, x8, #0x1
100e2eb20:     	str	x8, [x25]
100e2eb24:     	ldr	x8, [x28]
100e2eb28:     	subs	x8, x8, #0x1
100e2eb2c:     	str	x8, [x28]
100e2eb30:     	b.ne	0x100e2eb54 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x718>
100e2eb34:     	ldr	x8, [x28, #0x8]
100e2eb38:     	ldr	x8, [x8, #0x30]
100e2eb3c:     	mov	x0, x28
100e2eb40:     	blr	x8
100e2eb44:     	b	0x100e2eb54 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x718>
100e2eb48:     	ldr	x8, [x25]
100e2eb4c:     	add	x8, x8, #0x1
100e2eb50:     	str	x8, [x25]
100e2eb54:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2eb58:     	ldr	x2, [x8, #0x128]
100e2eb5c:     	mov	x0, x21
100e2eb60:     	mov	x1, x25
100e2eb64:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2eb68:     	cbz	x0, 0x100e2f02c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xbf0>
100e2eb6c:     	mov	x28, x0
100e2eb70:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e2eb74:     	add	x8, x8, #0xf78
100e2eb78:     	ldr	x1, [x8, #0x18]
100e2eb7c:     	bl	0x102577174 <_BINARY_OPERATION_BITAND_NBOOL_OBJECT_LONG>
100e2eb80:     	mov	x27, x0
100e2eb84:     	ldr	x8, [x28]
100e2eb88:     	subs	x8, x8, #0x1
100e2eb8c:     	str	x8, [x28]
100e2eb90:     	b.ne	0x100e2eba4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x768>
100e2eb94:     	ldr	x8, [x28, #0x8]
100e2eb98:     	ldr	x8, [x8, #0x30]
100e2eb9c:     	mov	x0, x28
100e2eba0:     	blr	x8
100e2eba4:     	cmp	w27, #0x1
100e2eba8:     	b.eq	0x100e2f04c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc10>
100e2ebac:     	cmn	w27, #0x1
100e2ebb0:     	b.eq	0x100e2f02c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xbf0>
100e2ebb4:     	mov	w8, #0xa5               ; =165
100e2ebb8:     	str	w8, [x23, #0x28]
100e2ebbc:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2ebc0:     	ldr	x2, [x8, #0x138]
100e2ebc4:     	mov	x0, x21
100e2ebc8:     	mov	x1, x25
100e2ebcc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e2ebd0:     	cbz	x0, 0x100e2f088 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc4c>
100e2ebd4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2ebd8:     	ldr	x8, [x8, #0x3a0]
100e2ebdc:     	cmp	x0, x8
100e2ebe0:     	b.eq	0x100e2ec78 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x83c>
100e2ebe4:     	mov	w27, #0x1               ; =1
100e2ebe8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2ebec:     	ldr	x8, [x8, #0x380]
100e2ebf0:     	cmp	x0, x8
100e2ebf4:     	b.eq	0x100e2ec7c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x840>
100e2ebf8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2ebfc:     	ldr	x8, [x8, #0x388]
100e2ec00:     	cmp	x0, x8
100e2ec04:     	b.eq	0x100e2ec7c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x840>
100e2ec08:     	ldr	x8, [x0, #0x8]
100e2ec0c:     	ldr	x9, [x8, #0x60]
100e2ec10:     	cbz	x9, 0x100e2ec2c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x7f0>
100e2ec14:     	ldr	x9, [x9, #0x48]
100e2ec18:     	cbz	x9, 0x100e2ec2c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x7f0>
100e2ec1c:     	mov	x28, x0
100e2ec20:     	blr	x9
100e2ec24:     	sxtw	x8, w0
100e2ec28:     	b	0x100e2ec64 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x828>
100e2ec2c:     	ldr	x9, [x8, #0x70]
100e2ec30:     	cbz	x9, 0x100e2ec48 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x80c>
100e2ec34:     	ldr	x9, [x9]
100e2ec38:     	cbz	x9, 0x100e2ec48 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x80c>
100e2ec3c:     	mov	x28, x0
100e2ec40:     	blr	x9
100e2ec44:     	b	0x100e2ec60 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x824>
100e2ec48:     	ldr	x8, [x8, #0x68]
100e2ec4c:     	cbz	x8, 0x100e2ec78 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x83c>
100e2ec50:     	ldr	x8, [x8]
100e2ec54:     	cbz	x8, 0x100e2ec78 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x83c>
100e2ec58:     	mov	x28, x0
100e2ec5c:     	blr	x8
100e2ec60:     	mov	x8, x0
100e2ec64:     	cmp	x8, #0x0
100e2ec68:     	b.le	0x100e2ec9c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x860>
100e2ec6c:     	mov	w27, #0x0               ; =0
100e2ec70:     	mov	x0, x28
100e2ec74:     	b	0x100e2ec7c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x840>
100e2ec78:     	mov	w27, #0x0               ; =0
100e2ec7c:     	ldr	x8, [x0]
100e2ec80:     	subs	x8, x8, #0x1
100e2ec84:     	str	x8, [x0]
100e2ec88:     	b.ne	0x100e2eacc <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x690>
100e2ec8c:     	ldr	x8, [x0, #0x8]
100e2ec90:     	ldr	x8, [x8, #0x30]
100e2ec94:     	blr	x8
100e2ec98:     	b	0x100e2eacc <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x690>
100e2ec9c:     	mov	x0, x28
100e2eca0:     	cbz	x8, 0x100e2ec7c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x840>
100e2eca4:     	b	0x100e2f14c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xd10>
100e2eca8:     	cbz	x24, 0x100e2f22c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xdf0>
100e2ecac:     	stur	x24, [x29, #-0x80]
100e2ecb0:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2ecb4:     	ldr	x2, [x8, #0x148]
100e2ecb8:     	mov	x0, x21
100e2ecbc:     	mov	x1, x25
100e2ecc0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2ecc4:     	cbz	x0, 0x100e2f17c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xd40>
100e2ecc8:     	mov	x27, x0
100e2eccc:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100e2ecd0:     	mov	x28, x0
100e2ecd4:     	ldr	x8, [x27]
100e2ecd8:     	subs	x8, x8, #0x1
100e2ecdc:     	str	x8, [x27]
100e2ece0:     	b.ne	0x100e2ecf4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x8b8>
100e2ece4:     	ldr	x8, [x27, #0x8]
100e2ece8:     	ldr	x8, [x8, #0x30]
100e2ecec:     	mov	x0, x27
100e2ecf0:     	blr	x8
100e2ecf4:     	cbz	x28, 0x100e2f17c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xd40>
100e2ecf8:     	sub	x0, x29, #0x80
100e2ecfc:     	mov	x1, x28
100e2ed00:     	bl	0x10257ac60 <_INPLACE_OPERATION_ADD_OBJECT_OBJECT>
100e2ed04:     	mov	x27, x0
100e2ed08:     	ldr	x8, [x28]
100e2ed0c:     	subs	x8, x8, #0x1
100e2ed10:     	str	x8, [x28]
100e2ed14:     	b.ne	0x100e2ed28 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x8ec>
100e2ed18:     	ldr	x8, [x28, #0x8]
100e2ed1c:     	ldr	x8, [x8, #0x30]
100e2ed20:     	mov	x0, x28
100e2ed24:     	blr	x8
100e2ed28:     	tbz	w27, #0x0, 0x100e2f17c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xd40>
100e2ed2c:     	ldur	x24, [x29, #-0x80]
100e2ed30:     	cbz	x20, 0x100e2f300 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xec4>
100e2ed34:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2ed38:     	ldr	x2, [x8, #0xec8]
100e2ed3c:     	mov	x0, x21
100e2ed40:     	mov	x1, x20
100e2ed44:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2ed48:     	cbz	x0, 0x100e2f1b4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xd78>
100e2ed4c:     	mov	x28, x0
100e2ed50:     	mov	x0, x24
100e2ed54:     	mov	x1, x28
100e2ed58:     	bl	0x102587508 <_RICH_COMPARE_GT_NBOOL_OBJECT_OBJECT>
100e2ed5c:     	mov	x27, x0
100e2ed60:     	ldr	x8, [x28]
100e2ed64:     	subs	x8, x8, #0x1
100e2ed68:     	str	x8, [x28]
100e2ed6c:     	b.ne	0x100e2ed80 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x944>
100e2ed70:     	ldr	x8, [x28, #0x8]
100e2ed74:     	ldr	x8, [x8, #0x30]
100e2ed78:     	mov	x0, x28
100e2ed7c:     	blr	x8
100e2ed80:     	cmn	w27, #0x1
100e2ed84:     	b.eq	0x100e2f1b4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xd78>
100e2ed88:     	cmp	w27, #0x1
100e2ed8c:     	b.eq	0x100e2f3e4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xfa8>
100e2ed90:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2ed94:     	ldr	x2, [x8, #0x148]
100e2ed98:     	mov	x0, x21
100e2ed9c:     	mov	x1, x25
100e2eda0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2eda4:     	cbz	x0, 0x100e2f1d4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xd98>
100e2eda8:     	mov	x27, x0
100e2edac:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2edb0:     	ldr	x28, [x8, #0x160]
100e2edb4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e2edb8:     	add	x8, x8, #0x390
100e2edbc:     	ldr	x0, [x8]
100e2edc0:     	ldr	x2, [x28, #0x18]
100e2edc4:     	cmn	x2, #0x1
100e2edc8:     	b.ne	0x100e2edec <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x9b0>
100e2edcc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2edd0:     	ldr	x8, [x8, #0x2c0]
100e2edd4:     	ldr	x8, [x8, #0x78]
100e2edd8:     	str	x0, [sp, #0x40]
100e2eddc:     	mov	x0, x28
100e2ede0:     	blr	x8
100e2ede4:     	mov	x2, x0
100e2ede8:     	ldr	x0, [sp, #0x40]
100e2edec:     	ldr	x8, [x0, #0x20]
100e2edf0:     	ldrb	w8, [x8, #0xa]
100e2edf4:     	cbz	w8, 0x100e2efe4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xba8>
100e2edf8:     	sub	x3, x29, #0x80
100e2edfc:     	mov	x1, x28
100e2ee00:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100e2ee04:     	str	x27, [sp, #0x40]
100e2ee08:     	ldur	x8, [x29, #-0x80]
100e2ee0c:     	cbz	x8, 0x100e2effc <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xbc0>
100e2ee10:     	ldr	x8, [x8]
100e2ee14:     	str	x8, [sp, #0x38]
100e2ee18:     	cbz	x8, 0x100e2effc <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xbc0>
100e2ee1c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e2ee20:     	add	x8, x8, #0xf78
100e2ee24:     	ldr	x27, [x8, #0x18]
100e2ee28:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2ee2c:     	ldr	x2, [x8, #0x168]
100e2ee30:     	mov	x0, x21
100e2ee34:     	mov	x1, x25
100e2ee38:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2ee3c:     	cbz	x0, 0x100e2f424 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xfe8>
100e2ee40:     	mov	x28, x0
100e2ee44:     	mov	w8, #0xaa               ; =170
100e2ee48:     	str	w8, [x23, #0x28]
100e2ee4c:     	stp	x27, x0, [x29, #-0x80]
100e2ee50:     	sub	x2, x29, #0x80
100e2ee54:     	mov	x0, x21
100e2ee58:     	ldr	x1, [sp, #0x38]
100e2ee5c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e2ee60:     	mov	x9, x0
100e2ee64:     	ldr	x8, [x28]
100e2ee68:     	subs	x8, x8, #0x1
100e2ee6c:     	str	x8, [x28]
100e2ee70:     	b.ne	0x100e2ee8c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xa50>
100e2ee74:     	ldr	x8, [x28, #0x8]
100e2ee78:     	ldr	x8, [x8, #0x30]
100e2ee7c:     	mov	x0, x28
100e2ee80:     	mov	x27, x9
100e2ee84:     	blr	x8
100e2ee88:     	mov	x9, x27
100e2ee8c:     	ldr	x27, [sp, #0x40]
100e2ee90:     	cbz	x9, 0x100e2f458 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x101c>
100e2ee94:     	mov	x0, x27
100e2ee98:     	mov	x28, x9
100e2ee9c:     	mov	x1, x9
100e2eea0:     	bl	0x10242c198 <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_OBJECT>
100e2eea4:     	str	x0, [sp, #0x38]
100e2eea8:     	ldr	x8, [x27]
100e2eeac:     	subs	x8, x8, #0x1
100e2eeb0:     	str	x8, [x27]
100e2eeb4:     	b.eq	0x100e2eed4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xa98>
100e2eeb8:     	ldr	x8, [x28]
100e2eebc:     	subs	x8, x8, #0x1
100e2eec0:     	str	x8, [x28]
100e2eec4:     	b.eq	0x100e2eef4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xab8>
100e2eec8:     	ldr	x28, [sp, #0x38]
100e2eecc:     	cbnz	x28, 0x100e2ef0c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xad0>
100e2eed0:     	b	0x100e2f1d4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xd98>
100e2eed4:     	ldr	x8, [x27, #0x8]
100e2eed8:     	ldr	x8, [x8, #0x30]
100e2eedc:     	mov	x0, x27
100e2eee0:     	blr	x8
100e2eee4:     	ldr	x8, [x28]
100e2eee8:     	subs	x8, x8, #0x1
100e2eeec:     	str	x8, [x28]
100e2eef0:     	b.ne	0x100e2eec8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xa8c>
100e2eef4:     	ldr	x8, [x28, #0x8]
100e2eef8:     	ldr	x8, [x8, #0x30]
100e2eefc:     	mov	x0, x28
100e2ef00:     	blr	x8
100e2ef04:     	ldr	x28, [sp, #0x38]
100e2ef08:     	cbz	x28, 0x100e2f1d4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xd98>
100e2ef0c:     	cbz	x26, 0x100e2ef30 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xaf4>
100e2ef10:     	ldr	x8, [x26]
100e2ef14:     	subs	x8, x8, #0x1
100e2ef18:     	str	x8, [x26]
100e2ef1c:     	b.ne	0x100e2ef30 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xaf4>
100e2ef20:     	ldr	x8, [x26, #0x8]
100e2ef24:     	ldr	x8, [x8, #0x30]
100e2ef28:     	mov	x0, x26
100e2ef2c:     	blr	x8
100e2ef30:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2ef34:     	ldr	x2, [x8, #0xed0]
100e2ef38:     	mov	x0, x21
100e2ef3c:     	mov	x1, x20
100e2ef40:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2ef44:     	cbz	x0, 0x100e2f1f4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xdb8>
100e2ef48:     	mov	x26, x0
100e2ef4c:     	mov	x0, x28
100e2ef50:     	mov	x1, x26
100e2ef54:     	bl	0x102587508 <_RICH_COMPARE_GT_NBOOL_OBJECT_OBJECT>
100e2ef58:     	ldr	x8, [x26]
100e2ef5c:     	subs	x8, x8, #0x1
100e2ef60:     	str	x8, [x26]
100e2ef64:     	b.ne	0x100e2ef80 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xb44>
100e2ef68:     	ldr	x8, [x26, #0x8]
100e2ef6c:     	ldr	x8, [x8, #0x30]
100e2ef70:     	mov	x27, x0
100e2ef74:     	mov	x0, x26
100e2ef78:     	blr	x8
100e2ef7c:     	mov	x0, x27
100e2ef80:     	cmp	w0, #0x1
100e2ef84:     	b.eq	0x100e2f498 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x105c>
100e2ef88:     	cmn	w0, #0x1
100e2ef8c:     	b.eq	0x100e2f1f4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xdb8>
100e2ef90:     	ldr	x26, [x21, #0x10]
100e2ef94:     	ldr	x8, [x26, #0x28]
100e2ef98:     	add	x8, x8, #0x160
100e2ef9c:     	ldar	w8, [x8]
100e2efa0:     	cbnz	w8, 0x100e2efb0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xb74>
100e2efa4:     	add	x8, x26, #0x78
100e2efa8:     	ldar	w8, [x8]
100e2efac:     	cbz	w8, 0x100e2efc0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xb84>
100e2efb0:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100e2efb4:     	tbz	w0, #0x1f, 0x100e2efc0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xb84>
100e2efb8:     	ldur	x8, [x21, #0x60]
100e2efbc:     	cbnz	x8, 0x100e2f834 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x13f8>
100e2efc0:     	add	x8, x26, #0x68
100e2efc4:     	ldar	w8, [x8]
100e2efc8:     	cbz	w8, 0x100e2efd8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xb9c>
100e2efcc:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100e2efd0:     	mov	x0, x21
100e2efd4:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100e2efd8:     	ldr	x1, [x21, #0x90]
100e2efdc:     	cbz	x1, 0x100e2eac0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x684>
100e2efe0:     	b	0x100e2f824 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x13e8>
100e2efe4:     	sub	x3, x29, #0x80
100e2efe8:     	mov	x1, x28
100e2efec:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100e2eff0:     	str	x27, [sp, #0x40]
100e2eff4:     	ldur	x8, [x29, #-0x80]
100e2eff8:     	cbnz	x8, 0x100e2ee10 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x9d4>
100e2effc:     	bl	0x1024c27ac <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive.cold.1>
100e2f000:     	mov	x27, #0x0               ; =0
100e2f004:     	mov	x26, #0x0               ; =0
100e2f008:     	mov	x25, #0x0               ; =0
100e2f00c:     	ldr	q0, [x21, #0x60]
100e2f010:     	str	q0, [sp, #0x70]
100e2f014:     	ldr	x8, [x21, #0x70]
100e2f018:     	str	x8, [sp, #0x80]
100e2f01c:     	stp	xzr, xzr, [x21, #0x68]
100e2f020:     	str	xzr, [x21, #0x60]
100e2f024:     	mov	w1, #0xa2               ; =162
100e2f028:     	b	0x100e2e760 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x324>
100e2f02c:     	ldr	q0, [x21, #0x60]
100e2f030:     	str	q0, [sp, #0x70]
100e2f034:     	ldr	x8, [x21, #0x70]
100e2f038:     	str	x8, [sp, #0x80]
100e2f03c:     	stp	xzr, xzr, [x21, #0x68]
100e2f040:     	stur	xzr, [x21, #0x60]
100e2f044:     	mov	w1, #0xa3               ; =163
100e2f048:     	b	0x100e2f0c4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc88>
100e2f04c:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e2f050:     	cbz	x0, 0x100e2f80c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x13d0>
100e2f054:     	mov	x1, x0
100e2f058:     	mov	w8, #0xa4               ; =164
100e2f05c:     	str	w8, [x23, #0x28]
100e2f060:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2f064:     	ldr	x2, [x8, #0x130]
100e2f068:     	mov	x0, x21
100e2f06c:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e2f070:     	cbz	x0, 0x100e2f0a8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc6c>
100e2f074:     	str	x0, [sp, #0x70]
100e2f078:     	add	x1, sp, #0x70
100e2f07c:     	mov	x0, x21
100e2f080:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e2f084:     	b	0x100e2f0c0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc84>
100e2f088:     	ldr	q0, [x21, #0x60]
100e2f08c:     	str	q0, [sp, #0x70]
100e2f090:     	ldr	x8, [x21, #0x70]
100e2f094:     	str	x8, [sp, #0x80]
100e2f098:     	stp	xzr, xzr, [x21, #0x68]
100e2f09c:     	stur	xzr, [x21, #0x60]
100e2f0a0:     	mov	w1, #0xa5               ; =165
100e2f0a4:     	b	0x100e2f0c4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc88>
100e2f0a8:     	ldr	q0, [x21, #0x60]
100e2f0ac:     	str	q0, [sp, #0x70]
100e2f0b0:     	ldr	x8, [x21, #0x70]
100e2f0b4:     	str	x8, [sp, #0x80]
100e2f0b8:     	stp	xzr, xzr, [x21, #0x68]
100e2f0bc:     	stur	xzr, [x21, #0x60]
100e2f0c0:     	mov	w1, #0xa4               ; =164
100e2f0c4:     	mov	x28, x26
100e2f0c8:     	ldr	q0, [sp, #0x70]
100e2f0cc:     	stur	q0, [x29, #-0x80]
100e2f0d0:     	ldr	x8, [sp, #0x80]
100e2f0d4:     	stur	x8, [x29, #-0x70]
100e2f0d8:     	stp	xzr, xzr, [sp, #0x78]
100e2f0dc:     	str	xzr, [sp, #0x70]
100e2f0e0:     	mov	x26, x28
100e2f0e4:     	ldr	x8, [x25]
100e2f0e8:     	subs	x8, x8, #0x1
100e2f0ec:     	str	x8, [x25]
100e2f0f0:     	b.ne	0x100e2f10c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xcd0>
100e2f0f4:     	ldr	x8, [x25, #0x8]
100e2f0f8:     	ldr	x8, [x8, #0x30]
100e2f0fc:     	mov	x0, x25
100e2f100:     	mov	x27, x1
100e2f104:     	blr	x8
100e2f108:     	mov	x1, x27
100e2f10c:     	ldr	x0, [sp, #0x48]
100e2f110:     	ldr	x8, [x0]
100e2f114:     	subs	x8, x8, #0x1
100e2f118:     	str	x8, [x0]
100e2f11c:     	b.ne	0x100e2f134 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xcf8>
100e2f120:     	ldr	x8, [x0, #0x8]
100e2f124:     	ldr	x8, [x8, #0x30]
100e2f128:     	mov	x27, x1
100e2f12c:     	blr	x8
100e2f130:     	mov	x1, x27
100e2f134:     	mov	x27, #0x0               ; =0
100e2f138:     	ldur	q0, [x29, #-0x80]
100e2f13c:     	str	q0, [sp, #0x70]
100e2f140:     	ldur	x8, [x29, #-0x70]
100e2f144:     	str	x8, [sp, #0x80]
100e2f148:     	b	0x100e2e760 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x324>
100e2f14c:     	ldr	q0, [x21, #0x60]
100e2f150:     	str	q0, [sp, #0x70]
100e2f154:     	ldr	x8, [x21, #0x70]
100e2f158:     	str	x8, [sp, #0x80]
100e2f15c:     	stp	xzr, xzr, [x21, #0x68]
100e2f160:     	stur	xzr, [x21, #0x60]
100e2f164:     	ldr	x8, [x0]
100e2f168:     	subs	x9, x8, #0x1
100e2f16c:     	str	x9, [x0]
100e2f170:     	b.eq	0x100e2f214 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xdd8>
100e2f174:     	mov	w1, #0xa5               ; =165
100e2f178:     	b	0x100e2f0c4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc88>
100e2f17c:     	ldr	q0, [x21, #0x60]
100e2f180:     	str	q0, [sp, #0x70]
100e2f184:     	ldr	x8, [x21, #0x70]
100e2f188:     	str	x8, [sp, #0x80]
100e2f18c:     	stp	xzr, xzr, [x21, #0x68]
100e2f190:     	stur	xzr, [x21, #0x60]
100e2f194:     	mov	w1, #0xa7               ; =167
100e2f198:     	b	0x100e2f5fc <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x11c0>
100e2f19c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2f1a0:     	ldr	x2, [x8, #0xf38]
100e2f1a4:     	add	x1, sp, #0x70
100e2f1a8:     	mov	x0, x21
100e2f1ac:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2f1b0:     	b	0x100e2e720 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x2e4>
100e2f1b4:     	ldr	q0, [x21, #0x60]
100e2f1b8:     	str	q0, [sp, #0x70]
100e2f1bc:     	ldr	x8, [x21, #0x70]
100e2f1c0:     	str	x8, [sp, #0x80]
100e2f1c4:     	stp	xzr, xzr, [x21, #0x68]
100e2f1c8:     	stur	xzr, [x21, #0x60]
100e2f1cc:     	mov	w1, #0xa8               ; =168
100e2f1d0:     	b	0x100e2f0c4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc88>
100e2f1d4:     	ldr	q0, [x21, #0x60]
100e2f1d8:     	str	q0, [sp, #0x70]
100e2f1dc:     	ldr	x8, [x21, #0x70]
100e2f1e0:     	str	x8, [sp, #0x80]
100e2f1e4:     	stp	xzr, xzr, [x21, #0x68]
100e2f1e8:     	stur	xzr, [x21, #0x60]
100e2f1ec:     	mov	w1, #0xaa               ; =170
100e2f1f0:     	b	0x100e2f0c4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc88>
100e2f1f4:     	ldr	q0, [x21, #0x60]
100e2f1f8:     	str	q0, [sp, #0x70]
100e2f1fc:     	ldr	x8, [x21, #0x70]
100e2f200:     	str	x8, [sp, #0x80]
100e2f204:     	stp	xzr, xzr, [x21, #0x68]
100e2f208:     	stur	xzr, [x21, #0x60]
100e2f20c:     	mov	w1, #0xab               ; =171
100e2f210:     	b	0x100e2f0c8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc8c>
100e2f214:     	mov	x8, x0
100e2f218:     	ldr	x8, [x8, #0x8]
100e2f21c:     	ldr	x8, [x8, #0x30]
100e2f220:     	blr	x8
100e2f224:     	mov	w1, #0xa5               ; =165
100e2f228:     	b	0x100e2f0c4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc88>
100e2f22c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2f230:     	ldr	x2, [x8, #0x140]
100e2f234:     	add	x1, sp, #0x70
100e2f238:     	mov	x0, x21
100e2f23c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e2f240:     	ldr	x8, [sp, #0x70]
100e2f244:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2f248:     	ldr	x9, [x9, #0x388]
100e2f24c:     	cmp	x8, x9
100e2f250:     	b.eq	0x100e2f270 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xe34>
100e2f254:     	cbz	x8, 0x100e2f270 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xe34>
100e2f258:     	add	x8, sp, #0x70
100e2f25c:     	add	x1, sp, #0x70
100e2f260:     	orr	x2, x8, #0x8
100e2f264:     	add	x3, x8, #0x10
100e2f268:     	mov	x0, x21
100e2f26c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e2f270:     	mov	x24, #0x0               ; =0
100e2f274:     	ldr	x27, [sp, #0x78]
100e2f278:     	ldr	x28, [x21, #0x140]
100e2f27c:     	cmp	x28, x27
100e2f280:     	b.eq	0x100e2f194 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xd58>
100e2f284:     	cbz	x28, 0x100e2f194 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xd58>
100e2f288:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2f28c:     	ldr	x8, [x8, #0x388]
100e2f290:     	cmp	x28, x8
100e2f294:     	b.eq	0x100e2f194 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xd58>
100e2f298:     	mov	x0, x28
100e2f29c:     	mov	x8, x0
100e2f2a0:     	ldr	x0, [x0, #0x30]
100e2f2a4:     	cbz	x0, 0x100e2f2d0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xe94>
100e2f2a8:     	cmp	x0, x27
100e2f2ac:     	b.ne	0x100e2f29c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xe60>
100e2f2b0:     	str	xzr, [x8, #0x30]
100e2f2b4:     	ldr	x8, [x0]
100e2f2b8:     	subs	x8, x8, #0x1
100e2f2bc:     	str	x8, [x0]
100e2f2c0:     	b.ne	0x100e2f2d0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xe94>
100e2f2c4:     	ldr	x8, [x0, #0x8]
100e2f2c8:     	ldr	x8, [x8, #0x30]
100e2f2cc:     	blr	x8
100e2f2d0:     	ldr	x8, [x28]
100e2f2d4:     	add	x8, x8, #0x1
100e2f2d8:     	str	x8, [x28]
100e2f2dc:     	ldr	x0, [x27, #0x30]
100e2f2e0:     	str	x28, [x27, #0x30]
100e2f2e4:     	cbz	x0, 0x100e2f2f8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xebc>
100e2f2e8:     	ldr	x8, [x0]
100e2f2ec:     	subs	x8, x8, #0x1
100e2f2f0:     	str	x8, [x0]
100e2f2f4:     	b.eq	0x100e2f7f4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x13b8>
100e2f2f8:     	mov	x24, #0x0               ; =0
100e2f2fc:     	b	0x100e2f194 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xd58>
100e2f300:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2f304:     	ldr	x2, [x8, #0x150]
100e2f308:     	add	x1, sp, #0x70
100e2f30c:     	mov	x0, x21
100e2f310:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e2f314:     	ldr	x8, [sp, #0x70]
100e2f318:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2f31c:     	ldr	x9, [x9, #0x388]
100e2f320:     	cmp	x8, x9
100e2f324:     	b.eq	0x100e2f344 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xf08>
100e2f328:     	cbz	x8, 0x100e2f344 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xf08>
100e2f32c:     	add	x8, sp, #0x70
100e2f330:     	add	x1, sp, #0x70
100e2f334:     	orr	x2, x8, #0x8
100e2f338:     	add	x3, x8, #0x10
100e2f33c:     	mov	x0, x21
100e2f340:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e2f344:     	mov	x28, #0x0               ; =0
100e2f348:     	ldr	x26, [sp, #0x78]
100e2f34c:     	ldr	x27, [x21, #0x140]
100e2f350:     	cmp	x27, x26
100e2f354:     	b.eq	0x100e2f7a8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x136c>
100e2f358:     	cbz	x27, 0x100e2f7a8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x136c>
100e2f35c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2f360:     	ldr	x8, [x8, #0x388]
100e2f364:     	cmp	x27, x8
100e2f368:     	b.eq	0x100e2f7a8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x136c>
100e2f36c:     	mov	x0, x27
100e2f370:     	mov	x8, x0
100e2f374:     	ldr	x0, [x0, #0x30]
100e2f378:     	cbz	x0, 0x100e2f3a4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xf68>
100e2f37c:     	cmp	x0, x26
100e2f380:     	b.ne	0x100e2f370 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xf34>
100e2f384:     	str	xzr, [x8, #0x30]
100e2f388:     	ldr	x8, [x0]
100e2f38c:     	subs	x8, x8, #0x1
100e2f390:     	str	x8, [x0]
100e2f394:     	b.ne	0x100e2f3a4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xf68>
100e2f398:     	ldr	x8, [x0, #0x8]
100e2f39c:     	ldr	x8, [x8, #0x30]
100e2f3a0:     	blr	x8
100e2f3a4:     	ldr	x8, [x27]
100e2f3a8:     	add	x8, x8, #0x1
100e2f3ac:     	str	x8, [x27]
100e2f3b0:     	ldr	x0, [x26, #0x30]
100e2f3b4:     	str	x27, [x26, #0x30]
100e2f3b8:     	cbz	x0, 0x100e2f3d8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xf9c>
100e2f3bc:     	ldr	x8, [x0]
100e2f3c0:     	subs	x8, x8, #0x1
100e2f3c4:     	str	x8, [x0]
100e2f3c8:     	b.ne	0x100e2f3d8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xf9c>
100e2f3cc:     	ldr	x8, [x0, #0x8]
100e2f3d0:     	ldr	x8, [x8, #0x30]
100e2f3d4:     	blr	x8
100e2f3d8:     	mov	x26, #0x0               ; =0
100e2f3dc:     	mov	w1, #0xa8               ; =168
100e2f3e0:     	b	0x100e2f5fc <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x11c0>
100e2f3e4:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e2f3e8:     	cbz	x0, 0x100e2f86c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1430>
100e2f3ec:     	mov	x1, x0
100e2f3f0:     	mov	w8, #0xa9               ; =169
100e2f3f4:     	str	w8, [x23, #0x28]
100e2f3f8:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2f3fc:     	ldr	x2, [x8, #0x158]
100e2f400:     	mov	x0, x21
100e2f404:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e2f408:     	cbz	x0, 0x100e2f7b0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1374>
100e2f40c:     	str	x0, [sp, #0x70]
100e2f410:     	add	x1, sp, #0x70
100e2f414:     	mov	x0, x21
100e2f418:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e2f41c:     	mov	w1, #0xa9               ; =169
100e2f420:     	b	0x100e2f0c4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc88>
100e2f424:     	ldr	q0, [x21, #0x60]
100e2f428:     	str	q0, [sp, #0x70]
100e2f42c:     	ldr	x8, [x21, #0x70]
100e2f430:     	str	x8, [sp, #0x80]
100e2f434:     	stp	xzr, xzr, [x21, #0x68]
100e2f438:     	stur	xzr, [x21, #0x60]
100e2f43c:     	ldr	x9, [sp, #0x40]
100e2f440:     	ldr	x8, [x9]
100e2f444:     	subs	x8, x8, #0x1
100e2f448:     	str	x8, [x9]
100e2f44c:     	b.eq	0x100e2f480 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1044>
100e2f450:     	mov	w1, #0xaa               ; =170
100e2f454:     	b	0x100e2f0c4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc88>
100e2f458:     	ldr	q0, [x21, #0x60]
100e2f45c:     	str	q0, [sp, #0x70]
100e2f460:     	ldr	x8, [x21, #0x70]
100e2f464:     	str	x8, [sp, #0x80]
100e2f468:     	stp	xzr, xzr, [x21, #0x68]
100e2f46c:     	stur	xzr, [x21, #0x60]
100e2f470:     	ldr	x8, [x27]
100e2f474:     	subs	x8, x8, #0x1
100e2f478:     	str	x8, [x27]
100e2f47c:     	b.ne	0x100e2f450 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1014>
100e2f480:     	ldr	x0, [sp, #0x40]
100e2f484:     	ldr	x8, [x0, #0x8]
100e2f488:     	ldr	x8, [x8, #0x30]
100e2f48c:     	blr	x8
100e2f490:     	mov	w1, #0xaa               ; =170
100e2f494:     	b	0x100e2f0c4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc88>
100e2f498:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e2f49c:     	cbz	x0, 0x100e2f888 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x144c>
100e2f4a0:     	mov	x1, x0
100e2f4a4:     	mov	w8, #0xac               ; =172
100e2f4a8:     	str	w8, [x23, #0x28]
100e2f4ac:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2f4b0:     	ldr	x2, [x8, #0x170]
100e2f4b4:     	mov	x0, x21
100e2f4b8:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e2f4bc:     	cbz	x0, 0x100e2f7d0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1394>
100e2f4c0:     	str	x0, [sp, #0x70]
100e2f4c4:     	add	x1, sp, #0x70
100e2f4c8:     	mov	x0, x21
100e2f4cc:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e2f4d0:     	b	0x100e2f7e8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x13ac>
100e2f4d4:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e2f4d8:     	add	x0, x0, #0x9c7
100e2f4dc:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e2f4e0:     	mov	x0, x21
100e2f4e4:     	bl	0x100e2c298 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e2f4e8:     	tbz	w0, #0x0, 0x100e2f5dc <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x11a0>
100e2f4ec:     	cbz	x28, 0x100e2f510 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x10d4>
100e2f4f0:     	ldr	x8, [x28]
100e2f4f4:     	subs	x8, x8, #0x1
100e2f4f8:     	str	x8, [x28]
100e2f4fc:     	b.ne	0x100e2f510 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x10d4>
100e2f500:     	ldr	x8, [x28, #0x8]
100e2f504:     	ldr	x8, [x8, #0x30]
100e2f508:     	mov	x0, x28
100e2f50c:     	blr	x8
100e2f510:     	ldr	x0, [sp, #0x48]
100e2f514:     	ldr	x8, [x0]
100e2f518:     	subs	x8, x8, #0x1
100e2f51c:     	str	x8, [x0]
100e2f520:     	b.ne	0x100e2f530 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x10f4>
100e2f524:     	ldr	x8, [x0, #0x8]
100e2f528:     	ldr	x8, [x8, #0x30]
100e2f52c:     	blr	x8
100e2f530:     	mov	w8, #0xae               ; =174
100e2f534:     	str	w8, [x23, #0x28]
100e2f538:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2f53c:     	ldr	x2, [x8, #0x178]
100e2f540:     	mov	x0, x21
100e2f544:     	mov	x1, x19
100e2f548:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e2f54c:     	cbz	x0, 0x100e2f61c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x11e0>
100e2f550:     	mov	x25, x0
100e2f554:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
100e2f558:     	mov	x27, x0
100e2f55c:     	ldr	x8, [x25]
100e2f560:     	subs	x8, x8, #0x1
100e2f564:     	str	x8, [x25]
100e2f568:     	b.ne	0x100e2f57c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1140>
100e2f56c:     	ldr	x8, [x25, #0x8]
100e2f570:     	ldr	x8, [x8, #0x30]
100e2f574:     	mov	x0, x25
100e2f578:     	blr	x8
100e2f57c:     	cbz	x27, 0x100e2f620 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x11e4>
100e2f580:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2f584:     	ldr	x1, [x8, #0x180]
100e2f588:     	mov	x0, x27
100e2f58c:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
100e2f590:     	cbz	w0, 0x100e2f644 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1208>
100e2f594:     	cmn	w0, #0x1
100e2f598:     	b.eq	0x100e2f5b8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x117c>
100e2f59c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2f5a0:     	ldr	x1, [x8, #0x188]
100e2f5a4:     	mov	x0, x27
100e2f5a8:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
100e2f5ac:     	cbz	w0, 0x100e2f644 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1208>
100e2f5b0:     	cmn	w0, #0x1
100e2f5b4:     	b.ne	0x100e2f6a4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1268>
100e2f5b8:     	ldr	q0, [x21, #0x60]
100e2f5bc:     	str	q0, [sp, #0x70]
100e2f5c0:     	ldr	x8, [x21, #0x70]
100e2f5c4:     	str	x8, [sp, #0x80]
100e2f5c8:     	stp	xzr, xzr, [x21, #0x68]
100e2f5cc:     	stur	xzr, [x21, #0x60]
100e2f5d0:     	mov	w1, #0xaf               ; =175
100e2f5d4:     	mov	x25, x28
100e2f5d8:     	b	0x100e2e760 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x324>
100e2f5dc:     	ldr	q0, [x21, #0x60]
100e2f5e0:     	str	q0, [sp, #0x70]
100e2f5e4:     	ldr	x8, [x21, #0x70]
100e2f5e8:     	str	x8, [sp, #0x80]
100e2f5ec:     	stp	xzr, xzr, [x21, #0x68]
100e2f5f0:     	stur	xzr, [x21, #0x60]
100e2f5f4:     	mov	w1, #0xa2               ; =162
100e2f5f8:     	mov	x25, x28
100e2f5fc:     	ldr	q0, [sp, #0x70]
100e2f600:     	stur	q0, [x29, #-0x80]
100e2f604:     	ldr	x8, [sp, #0x80]
100e2f608:     	stur	x8, [x29, #-0x70]
100e2f60c:     	stp	xzr, xzr, [sp, #0x78]
100e2f610:     	str	xzr, [sp, #0x70]
100e2f614:     	cbnz	x25, 0x100e2f0e4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xca8>
100e2f618:     	b	0x100e2f10c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xcd0>
100e2f61c:     	mov	x27, #0x0               ; =0
100e2f620:     	ldr	q0, [x21, #0x60]
100e2f624:     	str	q0, [sp, #0x70]
100e2f628:     	ldr	x8, [x21, #0x70]
100e2f62c:     	str	x8, [sp, #0x80]
100e2f630:     	stp	xzr, xzr, [x21, #0x68]
100e2f634:     	stur	xzr, [x21, #0x60]
100e2f638:     	mov	w1, #0xae               ; =174
100e2f63c:     	mov	x25, x28
100e2f640:     	b	0x100e2e760 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x324>
100e2f644:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e2f648:     	cbz	x0, 0x100e2f854 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1418>
100e2f64c:     	mov	x1, x0
100e2f650:     	mov	w8, #0xb0               ; =176
100e2f654:     	str	w8, [x23, #0x28]
100e2f658:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2f65c:     	ldr	x2, [x8, #0x190]
100e2f660:     	mov	x0, x21
100e2f664:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e2f668:     	cbz	x0, 0x100e2f680 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1244>
100e2f66c:     	str	x0, [sp, #0x70]
100e2f670:     	add	x1, sp, #0x70
100e2f674:     	mov	x0, x21
100e2f678:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e2f67c:     	b	0x100e2f698 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x125c>
100e2f680:     	ldr	q0, [x21, #0x60]
100e2f684:     	str	q0, [sp, #0x70]
100e2f688:     	ldr	x8, [x21, #0x70]
100e2f68c:     	str	x8, [sp, #0x80]
100e2f690:     	stp	xzr, xzr, [x21, #0x68]
100e2f694:     	stur	xzr, [x21, #0x60]
100e2f698:     	mov	w1, #0xb0               ; =176
100e2f69c:     	mov	x25, x28
100e2f6a0:     	b	0x100e2e760 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x324>
100e2f6a4:     	ldr	x0, [x21, #0x38]
100e2f6a8:     	bl	0x100e25660 <_popFrameStack>
100e2f6ac:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2f6b0:     	ldr	x9, [x9, #0x388]
100e2f6b4:     	ldr	x8, [x9]
100e2f6b8:     	add	x8, x8, #0x1
100e2f6bc:     	str	x8, [x9]
100e2f6c0:     	ldr	x8, [x22]
100e2f6c4:     	subs	x8, x8, #0x1
100e2f6c8:     	str	x8, [x22]
100e2f6cc:     	b.ne	0x100e2f6e0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x12a4>
100e2f6d0:     	ldr	x8, [x22, #0x8]
100e2f6d4:     	ldr	x8, [x8, #0x30]
100e2f6d8:     	mov	x0, x22
100e2f6dc:     	blr	x8
100e2f6e0:     	cbz	x24, 0x100e2f704 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x12c8>
100e2f6e4:     	ldr	x8, [x24]
100e2f6e8:     	subs	x8, x8, #0x1
100e2f6ec:     	str	x8, [x24]
100e2f6f0:     	b.ne	0x100e2f704 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x12c8>
100e2f6f4:     	ldr	x8, [x24, #0x8]
100e2f6f8:     	ldr	x8, [x8, #0x30]
100e2f6fc:     	mov	x0, x24
100e2f700:     	blr	x8
100e2f704:     	cbz	x28, 0x100e2f728 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x12ec>
100e2f708:     	ldr	x8, [x28]
100e2f70c:     	subs	x8, x8, #0x1
100e2f710:     	str	x8, [x28]
100e2f714:     	b.ne	0x100e2f728 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x12ec>
100e2f718:     	ldr	x8, [x28, #0x8]
100e2f71c:     	ldr	x8, [x8, #0x30]
100e2f720:     	mov	x0, x28
100e2f724:     	blr	x8
100e2f728:     	cbz	x26, 0x100e2f74c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1310>
100e2f72c:     	ldr	x8, [x26]
100e2f730:     	subs	x8, x8, #0x1
100e2f734:     	str	x8, [x26]
100e2f738:     	b.ne	0x100e2f74c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1310>
100e2f73c:     	ldr	x8, [x26, #0x8]
100e2f740:     	ldr	x8, [x8, #0x30]
100e2f744:     	mov	x0, x26
100e2f748:     	blr	x8
100e2f74c:     	ldr	x8, [x27]
100e2f750:     	subs	x8, x8, #0x1
100e2f754:     	str	x8, [x27]
100e2f758:     	b.ne	0x100e2f76c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1330>
100e2f75c:     	ldr	x8, [x27, #0x8]
100e2f760:     	ldr	x8, [x8, #0x30]
100e2f764:     	mov	x0, x27
100e2f768:     	blr	x8
100e2f76c:     	ldr	x8, [x20]
100e2f770:     	subs	x8, x8, #0x1
100e2f774:     	str	x8, [x20]
100e2f778:     	b.ne	0x100e2f78c <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x1350>
100e2f77c:     	ldr	x8, [x20, #0x8]
100e2f780:     	ldr	x8, [x8, #0x30]
100e2f784:     	mov	x0, x20
100e2f788:     	blr	x8
100e2f78c:     	ldr	x8, [x19]
100e2f790:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2f794:     	ldr	x0, [x0, #0x388]
100e2f798:     	subs	x8, x8, #0x1
100e2f79c:     	str	x8, [x19]
100e2f7a0:     	b.ne	0x100e2ea04 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x5c8>
100e2f7a4:     	b	0x100e2e9ec <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x5b0>
100e2f7a8:     	mov	w1, #0xa8               ; =168
100e2f7ac:     	b	0x100e2f0c8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc8c>
100e2f7b0:     	ldr	q0, [x21, #0x60]
100e2f7b4:     	str	q0, [sp, #0x70]
100e2f7b8:     	ldr	x8, [x21, #0x70]
100e2f7bc:     	str	x8, [sp, #0x80]
100e2f7c0:     	stp	xzr, xzr, [x21, #0x68]
100e2f7c4:     	stur	xzr, [x21, #0x60]
100e2f7c8:     	mov	w1, #0xa9               ; =169
100e2f7cc:     	b	0x100e2f0c4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc88>
100e2f7d0:     	ldr	q0, [x21, #0x60]
100e2f7d4:     	str	q0, [sp, #0x70]
100e2f7d8:     	ldr	x8, [x21, #0x70]
100e2f7dc:     	str	x8, [sp, #0x80]
100e2f7e0:     	stp	xzr, xzr, [x21, #0x68]
100e2f7e4:     	stur	xzr, [x21, #0x60]
100e2f7e8:     	mov	w1, #0xac               ; =172
100e2f7ec:     	ldr	x28, [sp, #0x38]
100e2f7f0:     	b	0x100e2f0c8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc8c>
100e2f7f4:     	ldr	x8, [x0, #0x8]
100e2f7f8:     	ldr	x8, [x8, #0x30]
100e2f7fc:     	blr	x8
100e2f800:     	mov	x24, #0x0               ; =0
100e2f804:     	b	0x100e2f194 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xd58>
100e2f808:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100e2f80c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2f810:     	ldr	x2, [x8, #0xf38]
100e2f814:     	add	x1, sp, #0x70
100e2f818:     	mov	x0, x21
100e2f81c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2f820:     	b	0x100e2f0c0 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc84>
100e2f824:     	str	xzr, [x21, #0x90]
100e2f828:     	mov	x0, x21
100e2f82c:     	bl	0x100e2d370 <_SET_CURRENT_EXCEPTION_TYPE0>
100e2f830:     	ldr	x8, [x21, #0x60]
100e2f834:     	str	x8, [sp, #0x70]
100e2f838:     	ldur	q0, [x21, #0x68]
100e2f83c:     	stur	q0, [sp, #0x78]
100e2f840:     	stp	xzr, xzr, [x21, #0x60]
100e2f844:     	stur	xzr, [x21, #0x70]
100e2f848:     	mov	w1, #0xa2               ; =162
100e2f84c:     	ldr	x28, [sp, #0x38]
100e2f850:     	b	0x100e2f0c8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc8c>
100e2f854:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2f858:     	ldr	x2, [x8, #0xf38]
100e2f85c:     	add	x1, sp, #0x70
100e2f860:     	mov	x0, x21
100e2f864:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2f868:     	b	0x100e2f698 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x125c>
100e2f86c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2f870:     	ldr	x2, [x8, #0xf38]
100e2f874:     	add	x1, sp, #0x70
100e2f878:     	mov	x0, x21
100e2f87c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2f880:     	mov	w1, #0xa9               ; =169
100e2f884:     	b	0x100e2f0c4 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0xc88>
100e2f888:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2f88c:     	ldr	x2, [x8, #0xf38]
100e2f890:     	add	x1, sp, #0x70
100e2f894:     	mov	x0, x21
100e2f898:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e2f89c:     	b	0x100e2f7e8 <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive+0x13ac>

0000000100e2f8a0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx>:
100e2f8a0:     	stp	x28, x27, [sp, #-0x60]!
100e2f8a4:     	stp	x26, x25, [sp, #0x10]
100e2f8a8:     	stp	x24, x23, [sp, #0x20]
100e2f8ac:     	stp	x22, x21, [sp, #0x30]
100e2f8b0:     	stp	x20, x19, [sp, #0x40]
100e2f8b4:     	stp	x29, x30, [sp, #0x50]
100e2f8b8:     	add	x29, sp, #0x50
100e2f8bc:     	sub	sp, sp, #0x200
100e2f8c0:     	mov	x21, x0
100e2f8c4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2f8c8:     	ldr	x8, [x8, #0x10]
100e2f8cc:     	ldr	x8, [x8]
100e2f8d0:     	stur	x8, [x29, #-0x60]
100e2f8d4:     	ldp	x23, x25, [x2]
100e2f8d8:     	stp	xzr, xzr, [x29, #-0xc0]
100e2f8dc:     	stur	xzr, [x29, #-0xb0]
100e2f8e0:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2f8e4:     	ldr	x22, [x8, #0xe40]
100e2f8e8:     	cbz	x22, 0x100e2f928 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x88>
100e2f8ec:     	ldr	x8, [x22]
100e2f8f0:     	cmp	x8, #0x2
100e2f8f4:     	b.lt	0x100e2f904 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x64>
100e2f8f8:     	sub	x8, x8, #0x1
100e2f8fc:     	str	x8, [x22]
100e2f900:     	b	0x100e2f928 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x88>
100e2f904:     	ldr	x9, [x22, #0x10]
100e2f908:     	cbz	x9, 0x100e2f950 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xb0>
100e2f90c:     	subs	x8, x8, #0x1
100e2f910:     	str	x8, [x22]
100e2f914:     	b.ne	0x100e2f928 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x88>
100e2f918:     	ldr	x8, [x22, #0x8]
100e2f91c:     	ldr	x8, [x8, #0x30]
100e2f920:     	mov	x0, x22
100e2f924:     	blr	x8
100e2f928:     	adrp	x19, 0x102622000 <__MergedGlobals.111+0x168>
100e2f92c:     	add	x19, x19, #0xd28
100e2f930:     	ldr	x1, [x19]
100e2f934:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e2f938:     	ldr	x2, [x8, #0xde0]
100e2f93c:     	mov	x0, x21
100e2f940:     	mov	w3, #0x78               ; =120
100e2f944:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e2f948:     	mov	x22, x0
100e2f94c:     	str	x0, [x19, #0x118]
100e2f950:     	ldr	x9, [x21, #0x38]
100e2f954:     	add	x10, x22, #0x58
100e2f958:     	ldr	x8, [x9, #0x8]
100e2f95c:     	str	x8, [x22, #0x88]
100e2f960:     	str	x10, [x9, #0x8]
100e2f964:     	cbz	x8, 0x100e2f9b0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x110>
100e2f968:     	ldrb	w9, [x8, #0x45]
100e2f96c:     	cmp	w9, #0x1
100e2f970:     	b.eq	0x100e2f990 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xf0>
100e2f974:     	ldr	x9, [x8, #0x38]
100e2f978:     	ldr	x10, [x8, #0x20]
100e2f97c:     	ldrsw	x11, [x10, #0xa8]
100e2f980:     	add	x10, x10, x11, lsl #1
100e2f984:     	add	x10, x10, #0xb8
100e2f988:     	cmp	x9, x10
100e2f98c:     	b.lo	0x100e2f9b0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x110>
100e2f990:     	ldr	x9, [x22, #0x80]
100e2f994:     	cbz	x9, 0x100e2f9b0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x110>
100e2f998:     	ldr	x8, [x8, #0x28]
100e2f99c:     	str	x8, [x9, #0x10]
100e2f9a0:     	cbz	x8, 0x100e2f9b0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x110>
100e2f9a4:     	ldr	x9, [x8]
100e2f9a8:     	add	x9, x9, #0x1
100e2f9ac:     	str	x9, [x8]
100e2f9b0:     	str	wzr, [x22, #0x40]
100e2f9b4:     	ldr	x8, [x22]
100e2f9b8:     	add	x8, x8, #0x1
100e2f9bc:     	str	x8, [x22]
100e2f9c0:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2f9c4:     	ldr	x2, [x8, #0xd0]
100e2f9c8:     	mov	x0, x21
100e2f9cc:     	mov	x1, x25
100e2f9d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e2f9d4:     	mov	x20, x0
100e2f9d8:     	str	x23, [sp, #0xa0]
100e2f9dc:     	str	x21, [sp, #0xc8]
100e2f9e0:     	str	x25, [sp, #0x90]
100e2f9e4:     	cbz	x0, 0x100e2fa20 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x180>
100e2f9e8:     	mov	w8, #0xb3               ; =179
100e2f9ec:     	str	w8, [x22, #0x28]
100e2f9f0:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e2f9f4:     	ldr	x2, [x8, #0xe0]
100e2f9f8:     	mov	x0, x21
100e2f9fc:     	mov	x1, x20
100e2fa00:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e2fa04:     	mov	x19, x0
100e2fa08:     	ldr	x8, [x20]
100e2fa0c:     	subs	x8, x8, #0x1
100e2fa10:     	str	x8, [x20]
100e2fa14:     	b.eq	0x100e2fa4c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1ac>
100e2fa18:     	cbnz	x19, 0x100e2fa60 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1c0>
100e2fa1c:     	b	0x100e2fb24 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x284>
100e2fa20:     	mov	x23, #0x0               ; =0
100e2fa24:     	mov	x25, #0x0               ; =0
100e2fa28:     	mov	x15, #0x0               ; =0
100e2fa2c:     	mov	x16, #0x0               ; =0
100e2fa30:     	mov	x24, #0x0               ; =0
100e2fa34:     	mov	x14, #0x0               ; =0
100e2fa38:     	mov	x13, #0x0               ; =0
100e2fa3c:     	mov	x12, #0x0               ; =0
100e2fa40:     	mov	x11, #0x0               ; =0
100e2fa44:     	mov	x10, #0x0               ; =0
100e2fa48:     	b	0x100e2fb50 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2b0>
100e2fa4c:     	ldr	x8, [x20, #0x8]
100e2fa50:     	ldr	x8, [x8, #0x30]
100e2fa54:     	mov	x0, x20
100e2fa58:     	blr	x8
100e2fa5c:     	cbz	x19, 0x100e2fb24 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x284>
100e2fa60:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2fa64:     	ldr	x8, [x8, #0x3a0]
100e2fa68:     	cmp	x19, x8
100e2fa6c:     	b.eq	0x100e2fb04 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x264>
100e2fa70:     	mov	w20, #0x0               ; =0
100e2fa74:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2fa78:     	ldr	x8, [x8, #0x380]
100e2fa7c:     	cmp	x19, x8
100e2fa80:     	b.eq	0x100e2fb08 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x268>
100e2fa84:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2fa88:     	ldr	x8, [x8, #0x388]
100e2fa8c:     	cmp	x19, x8
100e2fa90:     	b.eq	0x100e2fb08 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x268>
100e2fa94:     	ldr	x8, [x19, #0x8]
100e2fa98:     	ldr	x9, [x8, #0x60]
100e2fa9c:     	cbz	x9, 0x100e2fac0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x220>
100e2faa0:     	ldr	x9, [x9, #0x48]
100e2faa4:     	cbz	x9, 0x100e2fac0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x220>
100e2faa8:     	mov	x0, x19
100e2faac:     	blr	x9
100e2fab0:     	sxtw	x0, w0
100e2fab4:     	cmp	x0, #0x0
100e2fab8:     	b.gt	0x100e2fb04 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x264>
100e2fabc:     	b	0x100e3024c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x9ac>
100e2fac0:     	ldr	x9, [x8, #0x70]
100e2fac4:     	cbz	x9, 0x100e2fae4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x244>
100e2fac8:     	ldr	x9, [x9]
100e2facc:     	cbz	x9, 0x100e2fae4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x244>
100e2fad0:     	mov	x0, x19
100e2fad4:     	blr	x9
100e2fad8:     	cmp	x0, #0x0
100e2fadc:     	b.gt	0x100e2fb04 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x264>
100e2fae0:     	b	0x100e3024c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x9ac>
100e2fae4:     	ldr	x8, [x8, #0x68]
100e2fae8:     	cbz	x8, 0x100e2fb04 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x264>
100e2faec:     	ldr	x8, [x8]
100e2faf0:     	cbz	x8, 0x100e2fb04 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x264>
100e2faf4:     	mov	x0, x19
100e2faf8:     	blr	x8
100e2fafc:     	cmp	x0, #0x0
100e2fb00:     	b.le	0x100e3024c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x9ac>
100e2fb04:     	mov	w20, #0x1               ; =1
100e2fb08:     	ldr	x8, [x19]
100e2fb0c:     	subs	x8, x8, #0x1
100e2fb10:     	str	x8, [x19]
100e2fb14:     	b.eq	0x100e30260 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x9c0>
100e2fb18:     	cbz	w20, 0x100e30274 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x9d4>
100e2fb1c:     	cmn	w20, #0x1
100e2fb20:     	b.ne	0x100e30050 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x7b0>
100e2fb24:     	mov	x23, #0x0               ; =0
100e2fb28:     	mov	x25, #0x0               ; =0
100e2fb2c:     	mov	x15, #0x0               ; =0
100e2fb30:     	mov	x16, #0x0               ; =0
100e2fb34:     	mov	x24, #0x0               ; =0
100e2fb38:     	mov	x14, #0x0               ; =0
100e2fb3c:     	mov	x13, #0x0               ; =0
100e2fb40:     	mov	x12, #0x0               ; =0
100e2fb44:     	mov	x11, #0x0               ; =0
100e2fb48:     	mov	x10, #0x0               ; =0
100e2fb4c:     	mov	x20, #0x0               ; =0
100e2fb50:     	mov	x9, #0x0                ; =0
100e2fb54:     	ldr	q0, [x21, #0x60]
100e2fb58:     	stur	q0, [x29, #-0xc0]
100e2fb5c:     	ldr	x8, [x21, #0x70]
100e2fb60:     	stur	x8, [x29, #-0xb0]
100e2fb64:     	stp	xzr, xzr, [x21, #0x68]
100e2fb68:     	str	xzr, [x21, #0x60]
100e2fb6c:     	mov	w1, #0xb3               ; =179
100e2fb70:     	ldur	x28, [x29, #-0xb0]
100e2fb74:     	stp	x25, x24, [sp, #0xb8]
100e2fb78:     	stp	x16, x15, [sp, #0xa8]
100e2fb7c:     	cbz	x28, 0x100e2fbd0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x330>
100e2fb80:     	ldr	x8, [x28, #0x18]
100e2fb84:     	cmp	x8, x22
100e2fb88:     	b.eq	0x100e2fc54 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x3b4>
100e2fb8c:     	mov	x0, x22
100e2fb90:     	mov	x27, x23
100e2fb94:     	mov	x19, x14
100e2fb98:     	mov	x26, x13
100e2fb9c:     	mov	x21, x12
100e2fba0:     	mov	x25, x11
100e2fba4:     	mov	x24, x10
100e2fba8:     	mov	x23, x20
100e2fbac:     	mov	x20, x9
100e2fbb0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e2fbb4:     	str	x28, [x0, #0x10]
100e2fbb8:     	ldr	x8, [x28]
100e2fbbc:     	add	x8, x8, #0x1
100e2fbc0:     	str	x8, [x28]
100e2fbc4:     	ldur	x8, [x29, #-0xb0]
100e2fbc8:     	cbnz	x8, 0x100e2fc00 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x360>
100e2fbcc:     	b	0x100e2fc28 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x388>
100e2fbd0:     	mov	x0, x22
100e2fbd4:     	mov	x27, x23
100e2fbd8:     	mov	x19, x14
100e2fbdc:     	mov	x26, x13
100e2fbe0:     	mov	x21, x12
100e2fbe4:     	mov	x25, x11
100e2fbe8:     	mov	x24, x10
100e2fbec:     	mov	x23, x20
100e2fbf0:     	mov	x20, x9
100e2fbf4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e2fbf8:     	ldur	x8, [x29, #-0xb0]
100e2fbfc:     	cbz	x8, 0x100e2fc28 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x388>
100e2fc00:     	ldr	x9, [x8]
100e2fc04:     	subs	x9, x9, #0x1
100e2fc08:     	str	x9, [x8]
100e2fc0c:     	b.ne	0x100e2fc28 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x388>
100e2fc10:     	ldr	x9, [x8, #0x8]
100e2fc14:     	ldr	x9, [x9, #0x30]
100e2fc18:     	mov	x28, x0
100e2fc1c:     	mov	x0, x8
100e2fc20:     	blr	x9
100e2fc24:     	mov	x0, x28
100e2fc28:     	stur	x0, [x29, #-0xb0]
100e2fc2c:     	mov	x9, x20
100e2fc30:     	mov	x20, x23
100e2fc34:     	mov	x10, x24
100e2fc38:     	mov	x11, x25
100e2fc3c:     	mov	x12, x21
100e2fc40:     	mov	x13, x26
100e2fc44:     	mov	x14, x19
100e2fc48:     	mov	x23, x27
100e2fc4c:     	ldp	x25, x24, [sp, #0xb8]
100e2fc50:     	ldp	x16, x15, [sp, #0xa8]
100e2fc54:     	str	x23, [sp, #0x98]
100e2fc58:     	stp	x25, x23, [sp, #0x68]
100e2fc5c:     	stp	x16, x15, [sp, #0x58]
100e2fc60:     	stp	x14, x24, [sp, #0x48]
100e2fc64:     	mov	x19, x14
100e2fc68:     	mov	x26, x13
100e2fc6c:     	stp	x12, x13, [sp, #0x38]
100e2fc70:     	mov	x21, x12
100e2fc74:     	mov	x25, x11
100e2fc78:     	stp	x10, x11, [sp, #0x28]
100e2fc7c:     	mov	x24, x10
100e2fc80:     	stp	x20, xzr, [sp, #0x18]
100e2fc84:     	mov	x23, x20
100e2fc88:     	mov	x20, x9
100e2fc8c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e2fc90:     	add	x1, x1, #0xc4c
100e2fc94:     	ldr	x27, [sp, #0x90]
100e2fc98:     	stp	x27, x9, [sp, #0x8]
100e2fc9c:     	ldr	x28, [sp, #0xa0]
100e2fca0:     	str	x28, [sp]
100e2fca4:     	mov	x0, x22
100e2fca8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e2fcac:     	adrp	x9, 0x102622000 <__MergedGlobals.111+0x168>
100e2fcb0:     	ldr	x0, [x9, #0xe40]
100e2fcb4:     	cmp	x22, x0
100e2fcb8:     	b.ne	0x100e2fce0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x440>
100e2fcbc:     	ldr	x8, [x0]
100e2fcc0:     	subs	x8, x8, #0x1
100e2fcc4:     	str	x8, [x0]
100e2fcc8:     	b.ne	0x100e2fcdc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x43c>
100e2fccc:     	ldr	x8, [x0, #0x8]
100e2fcd0:     	ldr	x8, [x8, #0x30]
100e2fcd4:     	blr	x8
100e2fcd8:     	adrp	x9, 0x102622000 <__MergedGlobals.111+0x168>
100e2fcdc:     	str	xzr, [x9, #0xe40]
100e2fce0:     	ldr	x8, [sp, #0xc8]
100e2fce4:     	ldr	x8, [x8, #0x38]
100e2fce8:     	ldr	x9, [x8, #0x8]
100e2fcec:     	ldp	x22, x9, [x9, #0x28]
100e2fcf0:     	str	x9, [x8, #0x8]
100e2fcf4:     	mov	w8, #-0x1               ; =-1
100e2fcf8:     	str	w8, [x22, #0x40]
100e2fcfc:     	ldr	x0, [x22, #0x10]
100e2fd00:     	cbz	x0, 0x100e2fd18 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x478>
100e2fd04:     	str	xzr, [x22, #0x10]
100e2fd08:     	ldr	x8, [x0]
100e2fd0c:     	subs	x8, x8, #0x1
100e2fd10:     	str	x8, [x0]
100e2fd14:     	b.eq	0x100e30030 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x790>
100e2fd18:     	ldr	x8, [x22]
100e2fd1c:     	subs	x8, x8, #0x1
100e2fd20:     	str	x8, [x22]
100e2fd24:     	b.ne	0x100e2fd38 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x498>
100e2fd28:     	ldr	x8, [x22, #0x8]
100e2fd2c:     	ldr	x8, [x8, #0x30]
100e2fd30:     	mov	x0, x22
100e2fd34:     	blr	x8
100e2fd38:     	str	xzr, [x22, #0x88]
100e2fd3c:     	ldur	q0, [x29, #-0xc0]
100e2fd40:     	str	q0, [sp, #0xd0]
100e2fd44:     	ldur	x8, [x29, #-0xb0]
100e2fd48:     	str	x8, [sp, #0xe0]
100e2fd4c:     	stp	xzr, xzr, [x29, #-0xc0]
100e2fd50:     	stur	xzr, [x29, #-0xb0]
100e2fd54:     	cbz	x20, 0x100e2fd78 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x4d8>
100e2fd58:     	ldr	x8, [x20]
100e2fd5c:     	subs	x8, x8, #0x1
100e2fd60:     	str	x8, [x20]
100e2fd64:     	b.ne	0x100e2fd78 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x4d8>
100e2fd68:     	ldr	x8, [x20, #0x8]
100e2fd6c:     	ldr	x8, [x8, #0x30]
100e2fd70:     	mov	x0, x20
100e2fd74:     	blr	x8
100e2fd78:     	cbz	x23, 0x100e2fd9c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x4fc>
100e2fd7c:     	ldr	x8, [x23]
100e2fd80:     	subs	x8, x8, #0x1
100e2fd84:     	str	x8, [x23]
100e2fd88:     	b.ne	0x100e2fd9c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x4fc>
100e2fd8c:     	ldr	x8, [x23, #0x8]
100e2fd90:     	ldr	x8, [x8, #0x30]
100e2fd94:     	mov	x0, x23
100e2fd98:     	blr	x8
100e2fd9c:     	cbz	x24, 0x100e2fdc0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x520>
100e2fda0:     	ldr	x8, [x24]
100e2fda4:     	subs	x8, x8, #0x1
100e2fda8:     	str	x8, [x24]
100e2fdac:     	b.ne	0x100e2fdc0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x520>
100e2fdb0:     	ldr	x8, [x24, #0x8]
100e2fdb4:     	ldr	x8, [x8, #0x30]
100e2fdb8:     	mov	x0, x24
100e2fdbc:     	blr	x8
100e2fdc0:     	cbz	x25, 0x100e2fde4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x544>
100e2fdc4:     	ldr	x8, [x25]
100e2fdc8:     	subs	x8, x8, #0x1
100e2fdcc:     	str	x8, [x25]
100e2fdd0:     	b.ne	0x100e2fde4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x544>
100e2fdd4:     	ldr	x8, [x25, #0x8]
100e2fdd8:     	ldr	x8, [x8, #0x30]
100e2fddc:     	mov	x0, x25
100e2fde0:     	blr	x8
100e2fde4:     	cbz	x21, 0x100e2fe08 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x568>
100e2fde8:     	ldr	x8, [x21]
100e2fdec:     	subs	x8, x8, #0x1
100e2fdf0:     	str	x8, [x21]
100e2fdf4:     	b.ne	0x100e2fe08 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x568>
100e2fdf8:     	ldr	x8, [x21, #0x8]
100e2fdfc:     	ldr	x8, [x8, #0x30]
100e2fe00:     	mov	x0, x21
100e2fe04:     	blr	x8
100e2fe08:     	ldr	x21, [sp, #0xc8]
100e2fe0c:     	cbz	x26, 0x100e2fe30 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x590>
100e2fe10:     	ldr	x8, [x26]
100e2fe14:     	subs	x8, x8, #0x1
100e2fe18:     	str	x8, [x26]
100e2fe1c:     	b.ne	0x100e2fe30 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x590>
100e2fe20:     	ldr	x8, [x26, #0x8]
100e2fe24:     	ldr	x8, [x8, #0x30]
100e2fe28:     	mov	x0, x26
100e2fe2c:     	blr	x8
100e2fe30:     	cbz	x19, 0x100e2fe54 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x5b4>
100e2fe34:     	ldr	x8, [x19]
100e2fe38:     	subs	x8, x8, #0x1
100e2fe3c:     	str	x8, [x19]
100e2fe40:     	b.ne	0x100e2fe54 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x5b4>
100e2fe44:     	ldr	x8, [x19, #0x8]
100e2fe48:     	ldr	x8, [x8, #0x30]
100e2fe4c:     	mov	x0, x19
100e2fe50:     	blr	x8
100e2fe54:     	ldr	x0, [sp, #0xc0]
100e2fe58:     	cbz	x0, 0x100e2fe78 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x5d8>
100e2fe5c:     	ldr	x8, [x0]
100e2fe60:     	subs	x8, x8, #0x1
100e2fe64:     	str	x8, [x0]
100e2fe68:     	b.ne	0x100e2fe78 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x5d8>
100e2fe6c:     	ldr	x8, [x0, #0x8]
100e2fe70:     	ldr	x8, [x8, #0x30]
100e2fe74:     	blr	x8
100e2fe78:     	ldr	x0, [sp, #0xa8]
100e2fe7c:     	cbz	x0, 0x100e2fe9c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x5fc>
100e2fe80:     	ldr	x8, [x0]
100e2fe84:     	subs	x8, x8, #0x1
100e2fe88:     	str	x8, [x0]
100e2fe8c:     	b.ne	0x100e2fe9c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x5fc>
100e2fe90:     	ldr	x8, [x0, #0x8]
100e2fe94:     	ldr	x8, [x8, #0x30]
100e2fe98:     	blr	x8
100e2fe9c:     	ldr	x0, [sp, #0xb0]
100e2fea0:     	cbz	x0, 0x100e2fec0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x620>
100e2fea4:     	ldr	x8, [x0]
100e2fea8:     	subs	x8, x8, #0x1
100e2feac:     	str	x8, [x0]
100e2feb0:     	b.ne	0x100e2fec0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x620>
100e2feb4:     	ldr	x8, [x0, #0x8]
100e2feb8:     	ldr	x8, [x8, #0x30]
100e2febc:     	blr	x8
100e2fec0:     	ldr	x0, [sp, #0xb8]
100e2fec4:     	cbz	x0, 0x100e2fee4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x644>
100e2fec8:     	ldr	x8, [x0]
100e2fecc:     	subs	x8, x8, #0x1
100e2fed0:     	str	x8, [x0]
100e2fed4:     	b.ne	0x100e2fee4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x644>
100e2fed8:     	ldr	x8, [x0, #0x8]
100e2fedc:     	ldr	x8, [x8, #0x30]
100e2fee0:     	blr	x8
100e2fee4:     	ldr	x0, [sp, #0x98]
100e2fee8:     	cbz	x0, 0x100e2ff08 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x668>
100e2feec:     	ldr	x8, [x0]
100e2fef0:     	subs	x8, x8, #0x1
100e2fef4:     	str	x8, [x0]
100e2fef8:     	b.ne	0x100e2ff08 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x668>
100e2fefc:     	ldr	x8, [x0, #0x8]
100e2ff00:     	ldr	x8, [x8, #0x30]
100e2ff04:     	blr	x8
100e2ff08:     	ldr	q0, [sp, #0xd0]
100e2ff0c:     	stur	q0, [x29, #-0xc0]
100e2ff10:     	ldr	x8, [sp, #0xe0]
100e2ff14:     	stur	x8, [x29, #-0xb0]
100e2ff18:     	ldr	x8, [x28]
100e2ff1c:     	subs	x8, x8, #0x1
100e2ff20:     	str	x8, [x28]
100e2ff24:     	b.eq	0x100e2fffc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x75c>
100e2ff28:     	ldr	x8, [x27]
100e2ff2c:     	subs	x8, x8, #0x1
100e2ff30:     	str	x8, [x27]
100e2ff34:     	b.eq	0x100e3001c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x77c>
100e2ff38:     	ldur	x8, [x29, #-0xb0]
100e2ff3c:     	ldp	x0, x19, [x21, #0x60]
100e2ff40:     	ldr	x20, [x21, #0x70]
100e2ff44:     	ldur	q0, [x29, #-0xc0]
100e2ff48:     	str	q0, [x21, #0x60]
100e2ff4c:     	str	x8, [x21, #0x70]
100e2ff50:     	cbz	x0, 0x100e2ff70 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x6d0>
100e2ff54:     	ldr	x8, [x0]
100e2ff58:     	subs	x8, x8, #0x1
100e2ff5c:     	str	x8, [x0]
100e2ff60:     	b.ne	0x100e2ff70 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x6d0>
100e2ff64:     	ldr	x8, [x0, #0x8]
100e2ff68:     	ldr	x8, [x8, #0x30]
100e2ff6c:     	blr	x8
100e2ff70:     	cbz	x19, 0x100e2ff94 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x6f4>
100e2ff74:     	ldr	x8, [x19]
100e2ff78:     	subs	x8, x8, #0x1
100e2ff7c:     	str	x8, [x19]
100e2ff80:     	b.ne	0x100e2ff94 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x6f4>
100e2ff84:     	ldr	x8, [x19, #0x8]
100e2ff88:     	ldr	x8, [x8, #0x30]
100e2ff8c:     	mov	x0, x19
100e2ff90:     	blr	x8
100e2ff94:     	mov	x0, #0x0                ; =0
100e2ff98:     	cbz	x20, 0x100e2ffc4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x724>
100e2ff9c:     	ldr	x8, [x20]
100e2ffa0:     	subs	x8, x8, #0x1
100e2ffa4:     	str	x8, [x20]
100e2ffa8:     	b.ne	0x100e2ffc4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x724>
100e2ffac:     	ldr	x8, [x20, #0x8]
100e2ffb0:     	ldr	x8, [x8, #0x30]
100e2ffb4:     	mov	x19, x0
100e2ffb8:     	mov	x0, x20
100e2ffbc:     	blr	x8
100e2ffc0:     	mov	x0, x19
100e2ffc4:     	ldur	x8, [x29, #-0x60]
100e2ffc8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2ffcc:     	ldr	x9, [x9, #0x10]
100e2ffd0:     	ldr	x9, [x9]
100e2ffd4:     	cmp	x9, x8
100e2ffd8:     	b.ne	0x100e31704 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1e64>
100e2ffdc:     	add	sp, sp, #0x200
100e2ffe0:     	ldp	x29, x30, [sp, #0x50]
100e2ffe4:     	ldp	x20, x19, [sp, #0x40]
100e2ffe8:     	ldp	x22, x21, [sp, #0x30]
100e2ffec:     	ldp	x24, x23, [sp, #0x20]
100e2fff0:     	ldp	x26, x25, [sp, #0x10]
100e2fff4:     	ldp	x28, x27, [sp], #0x60
100e2fff8:     	ret
100e2fffc:     	ldr	x8, [x28, #0x8]
100e30000:     	ldr	x8, [x8, #0x30]
100e30004:     	mov	x0, x28
100e30008:     	blr	x8
100e3000c:     	ldr	x8, [x27]
100e30010:     	subs	x8, x8, #0x1
100e30014:     	str	x8, [x27]
100e30018:     	b.ne	0x100e2ff38 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x698>
100e3001c:     	ldr	x8, [x27, #0x8]
100e30020:     	ldr	x8, [x8, #0x30]
100e30024:     	mov	x0, x27
100e30028:     	blr	x8
100e3002c:     	b	0x100e2ff38 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x698>
100e30030:     	ldr	x8, [x0, #0x8]
100e30034:     	ldr	x8, [x8, #0x30]
100e30038:     	blr	x8
100e3003c:     	ldr	x8, [x22]
100e30040:     	subs	x8, x8, #0x1
100e30044:     	str	x8, [x22]
100e30048:     	b.ne	0x100e2fd38 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x498>
100e3004c:     	b	0x100e2fd28 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x488>
100e30050:     	bl	0x100e32494 <_module_var_accessor_backend$services$story_document_route_service$zipfile>
100e30054:     	cbz	x0, 0x100e31538 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1c98>
100e30058:     	mov	x1, x0
100e3005c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e30060:     	ldr	x2, [x8, #0x1a8]
100e30064:     	mov	x0, x21
100e30068:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e3006c:     	cbz	x0, 0x100e303a0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xb00>
100e30070:     	mov	x20, x0
100e30074:     	bl	0x1024111e0 <_IMPORT_HARD_IO>
100e30078:     	mov	x1, x0
100e3007c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e30080:     	ldr	x2, [x8, #0x1b0]
100e30084:     	mov	x0, x21
100e30088:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e3008c:     	mov	x19, x0
100e30090:     	mov	w8, #0xb6               ; =182
100e30094:     	str	w8, [x22, #0x28]
100e30098:     	mov	x0, x21
100e3009c:     	mov	x1, x19
100e300a0:     	mov	x2, x25
100e300a4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e300a8:     	mov	x23, x0
100e300ac:     	ldr	x8, [x19]
100e300b0:     	subs	x8, x8, #0x1
100e300b4:     	str	x8, [x19]
100e300b8:     	b.ne	0x100e300cc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x82c>
100e300bc:     	ldr	x8, [x19, #0x8]
100e300c0:     	ldr	x8, [x8, #0x30]
100e300c4:     	mov	x0, x19
100e300c8:     	blr	x8
100e300cc:     	ldr	x26, [sp, #0xa0]
100e300d0:     	cbz	x23, 0x100e30330 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xa90>
100e300d4:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e300d8:     	add	x27, x27, #0xf78
100e300dc:     	ldr	x8, [x27, #0x1a0]
100e300e0:     	mov	w9, #0xb6               ; =182
100e300e4:     	str	w9, [x22, #0x28]
100e300e8:     	stp	x23, x8, [x29, #-0x80]
100e300ec:     	sub	x2, x29, #0x80
100e300f0:     	mov	x0, x21
100e300f4:     	mov	x1, x20
100e300f8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e300fc:     	mov	x19, x0
100e30100:     	ldr	x8, [x20]
100e30104:     	subs	x8, x8, #0x1
100e30108:     	str	x8, [x20]
100e3010c:     	b.eq	0x100e3036c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xacc>
100e30110:     	ldr	x8, [x23]
100e30114:     	subs	x8, x8, #0x1
100e30118:     	str	x8, [x23]
100e3011c:     	b.eq	0x100e3038c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xaec>
100e30120:     	cbz	x19, 0x100e303a0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xb00>
100e30124:     	ldr	x2, [x27, #0xb0]
100e30128:     	mov	x0, x21
100e3012c:     	mov	x1, x19
100e30130:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100e30134:     	mov	x20, x0
100e30138:     	cbz	x0, 0x100e303dc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xb3c>
100e3013c:     	mov	w8, #0xb6               ; =182
100e30140:     	str	w8, [x22, #0x28]
100e30144:     	mov	x0, x21
100e30148:     	mov	x1, x20
100e3014c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e30150:     	ldr	x8, [x20]
100e30154:     	subs	x8, x8, #0x1
100e30158:     	str	x8, [x20]
100e3015c:     	str	x0, [sp, #0xb8]
100e30160:     	b.ne	0x100e30178 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x8d8>
100e30164:     	ldr	x8, [x20, #0x8]
100e30168:     	ldr	x8, [x8, #0x30]
100e3016c:     	mov	x0, x20
100e30170:     	blr	x8
100e30174:     	ldr	x0, [sp, #0xb8]
100e30178:     	cbz	x0, 0x100e303d8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xb38>
100e3017c:     	ldr	x2, [x27, #0xb8]
100e30180:     	mov	x0, x21
100e30184:     	mov	x1, x19
100e30188:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100e3018c:     	mov	x20, x0
100e30190:     	cbz	x0, 0x100e30564 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xcc4>
100e30194:     	ldr	x3, [sp, #0xb8]
100e30198:     	ldr	x8, [x3]
100e3019c:     	add	x8, x8, #0x1
100e301a0:     	str	x8, [x3]
100e301a4:     	mov	w23, #0xb7              ; =183
100e301a8:     	str	w23, [x22, #0x28]
100e301ac:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e301b0:     	ldr	x2, [x8, #0x1b8]
100e301b4:     	mov	x0, x21
100e301b8:     	mov	x1, x26
100e301bc:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e301c0:     	cbz	x0, 0x100e30404 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xb64>
100e301c4:     	ldr	x8, [x0]
100e301c8:     	subs	x8, x8, #0x1
100e301cc:     	str	x8, [x0]
100e301d0:     	b.ne	0x100e301e0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x940>
100e301d4:     	ldr	x8, [x0, #0x8]
100e301d8:     	ldr	x8, [x8, #0x30]
100e301dc:     	blr	x8
100e301e0:     	mov	w23, #0xb8              ; =184
100e301e4:     	str	w23, [x22, #0x28]
100e301e8:     	ldr	x2, [x27, #0x190]
100e301ec:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e301f0:     	ldr	x8, [x8, #0x1c0]
100e301f4:     	ldr	x3, [x8, #0x18]
100e301f8:     	mov	x0, x21
100e301fc:     	ldr	x1, [sp, #0xb8]
100e30200:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e30204:     	str	x0, [sp, #0xc0]
100e30208:     	cbz	x0, 0x100e30404 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xb64>
100e3020c:     	mov	w8, #0xb6               ; =182
100e30210:     	str	w8, [x22, #0x28]
100e30214:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e30218:     	ldr	x2, [x8, #0x1c8]
100e3021c:     	mov	x0, x21
100e30220:     	mov	x1, x20
100e30224:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100e30228:     	cbz	x0, 0x100e30688 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xde8>
100e3022c:     	ldr	x8, [x0]
100e30230:     	subs	x8, x8, #0x1
100e30234:     	str	x8, [x0]
100e30238:     	b.ne	0x100e30b30 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1290>
100e3023c:     	ldr	x8, [x0, #0x8]
100e30240:     	ldr	x8, [x8, #0x30]
100e30244:     	blr	x8
100e30248:     	b	0x100e30b30 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1290>
100e3024c:     	csetm	w20, ne
100e30250:     	ldr	x8, [x19]
100e30254:     	subs	x8, x8, #0x1
100e30258:     	str	x8, [x19]
100e3025c:     	b.ne	0x100e2fb18 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x278>
100e30260:     	ldr	x8, [x19, #0x8]
100e30264:     	ldr	x8, [x8, #0x30]
100e30268:     	mov	x0, x19
100e3026c:     	blr	x8
100e30270:     	cbnz	w20, 0x100e2fb1c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x27c>
100e30274:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e30278:     	cbz	x0, 0x100e31520 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1c80>
100e3027c:     	mov	x1, x0
100e30280:     	mov	w8, #0xb4               ; =180
100e30284:     	str	w8, [x22, #0x28]
100e30288:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e3028c:     	ldr	x2, [x8, #0x198]
100e30290:     	mov	x0, x21
100e30294:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e30298:     	cbz	x0, 0x100e302e0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xa40>
100e3029c:     	stur	x0, [x29, #-0xc0]
100e302a0:     	sub	x1, x29, #0xc0
100e302a4:     	mov	x0, x21
100e302a8:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e302ac:     	mov	x23, #0x0               ; =0
100e302b0:     	mov	x25, #0x0               ; =0
100e302b4:     	mov	x15, #0x0               ; =0
100e302b8:     	mov	x16, #0x0               ; =0
100e302bc:     	mov	x24, #0x0               ; =0
100e302c0:     	mov	x14, #0x0               ; =0
100e302c4:     	mov	x13, #0x0               ; =0
100e302c8:     	mov	x12, #0x0               ; =0
100e302cc:     	mov	x11, #0x0               ; =0
100e302d0:     	mov	x10, #0x0               ; =0
100e302d4:     	mov	x20, #0x0               ; =0
100e302d8:     	mov	x9, #0x0                ; =0
100e302dc:     	b	0x100e30328 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xa88>
100e302e0:     	mov	x23, #0x0               ; =0
100e302e4:     	mov	x25, #0x0               ; =0
100e302e8:     	mov	x15, #0x0               ; =0
100e302ec:     	mov	x16, #0x0               ; =0
100e302f0:     	mov	x24, #0x0               ; =0
100e302f4:     	mov	x14, #0x0               ; =0
100e302f8:     	mov	x13, #0x0               ; =0
100e302fc:     	mov	x12, #0x0               ; =0
100e30300:     	mov	x11, #0x0               ; =0
100e30304:     	mov	x10, #0x0               ; =0
100e30308:     	mov	x20, #0x0               ; =0
100e3030c:     	mov	x9, #0x0                ; =0
100e30310:     	ldr	q0, [x21, #0x60]
100e30314:     	stur	q0, [x29, #-0xc0]
100e30318:     	ldr	x8, [x21, #0x70]
100e3031c:     	stur	x8, [x29, #-0xb0]
100e30320:     	stp	xzr, xzr, [x21, #0x68]
100e30324:     	str	xzr, [x21, #0x60]
100e30328:     	mov	w1, #0xb4               ; =180
100e3032c:     	b	0x100e2fb70 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2d0>
100e30330:     	ldr	q0, [x21, #0x60]
100e30334:     	stur	q0, [x29, #-0xc0]
100e30338:     	ldr	x8, [x21, #0x70]
100e3033c:     	stur	x8, [x29, #-0xb0]
100e30340:     	stp	xzr, xzr, [x21, #0x68]
100e30344:     	str	xzr, [x21, #0x60]
100e30348:     	ldr	x8, [x20]
100e3034c:     	subs	x8, x8, #0x1
100e30350:     	str	x8, [x20]
100e30354:     	b.ne	0x100e303b8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xb18>
100e30358:     	ldr	x8, [x20, #0x8]
100e3035c:     	ldr	x8, [x8, #0x30]
100e30360:     	mov	x0, x20
100e30364:     	blr	x8
100e30368:     	b	0x100e303b8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xb18>
100e3036c:     	ldr	x8, [x20, #0x8]
100e30370:     	ldr	x8, [x8, #0x30]
100e30374:     	mov	x0, x20
100e30378:     	blr	x8
100e3037c:     	ldr	x8, [x23]
100e30380:     	subs	x8, x8, #0x1
100e30384:     	str	x8, [x23]
100e30388:     	b.ne	0x100e30120 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x880>
100e3038c:     	ldr	x8, [x23, #0x8]
100e30390:     	ldr	x8, [x8, #0x30]
100e30394:     	mov	x0, x23
100e30398:     	blr	x8
100e3039c:     	cbnz	x19, 0x100e30124 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x884>
100e303a0:     	ldr	q0, [x21, #0x60]
100e303a4:     	stur	q0, [x29, #-0xc0]
100e303a8:     	ldr	x8, [x21, #0x70]
100e303ac:     	stur	x8, [x29, #-0xb0]
100e303b0:     	stp	xzr, xzr, [x21, #0x68]
100e303b4:     	str	xzr, [x21, #0x60]
100e303b8:     	mov	x28, #0x0               ; =0
100e303bc:     	mov	x20, #0x0               ; =0
100e303c0:     	ldur	q0, [x29, #-0xc0]
100e303c4:     	stur	q0, [x29, #-0x100]
100e303c8:     	ldur	x8, [x29, #-0xb0]
100e303cc:     	stur	x8, [x29, #-0xf0]
100e303d0:     	mov	w1, #0xb6               ; =182
100e303d4:     	b	0x100e307a0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xf00>
100e303d8:     	mov	x20, #0x0               ; =0
100e303dc:     	str	xzr, [sp, #0xc0]
100e303e0:     	mov	x23, #0x0               ; =0
100e303e4:     	ldr	q0, [x21, #0x60]
100e303e8:     	stur	q0, [x29, #-0xc0]
100e303ec:     	ldr	x8, [x21, #0x70]
100e303f0:     	stur	x8, [x29, #-0xb0]
100e303f4:     	stp	xzr, xzr, [x21, #0x68]
100e303f8:     	str	xzr, [x21, #0x60]
100e303fc:     	mov	w1, #0xb6               ; =182
100e30400:     	b	0x100e306fc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xe5c>
100e30404:     	mov	x26, x21
100e30408:     	ldr	q0, [x26, #0x60]!
100e3040c:     	stur	q0, [x29, #-0xc0]
100e30410:     	ldr	x8, [x26, #0x10]
100e30414:     	stp	xzr, xzr, [x26]
100e30418:     	str	xzr, [x26, #0x10]
100e3041c:     	stur	x8, [x29, #-0x70]
100e30420:     	ldur	q0, [x29, #-0xc0]
100e30424:     	stur	q0, [x29, #-0x80]
100e30428:     	stp	xzr, xzr, [x29, #-0xb8]
100e3042c:     	stur	xzr, [x29, #-0xc0]
100e30430:     	ldr	x28, [x26, #0xe0]
100e30434:     	cbz	x28, 0x100e30444 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xba4>
100e30438:     	ldr	x8, [x28]
100e3043c:     	add	x8, x8, #0x1
100e30440:     	str	x8, [x28]
100e30444:     	ldur	x24, [x29, #-0x70]
100e30448:     	mov	x0, x22
100e3044c:     	mov	x1, x23
100e30450:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e30454:     	cbz	x24, 0x100e30468 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xbc8>
100e30458:     	str	x24, [x0, #0x10]
100e3045c:     	ldr	x8, [x24]
100e30460:     	add	x8, x8, #0x1
100e30464:     	str	x8, [x24]
100e30468:     	ldur	x8, [x29, #-0x70]
100e3046c:     	cbz	x8, 0x100e30498 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xbf8>
100e30470:     	ldr	x9, [x8]
100e30474:     	subs	x9, x9, #0x1
100e30478:     	str	x9, [x8]
100e3047c:     	b.ne	0x100e30498 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xbf8>
100e30480:     	ldr	x9, [x8, #0x8]
100e30484:     	ldr	x9, [x9, #0x30]
100e30488:     	mov	x23, x0
100e3048c:     	mov	x0, x8
100e30490:     	blr	x9
100e30494:     	mov	x0, x23
100e30498:     	stur	x0, [x29, #-0x70]
100e3049c:     	sub	x1, x29, #0x80
100e304a0:     	mov	x0, x21
100e304a4:     	bl	0x100e285a8 <_PUBLISH_CURRENT_EXCEPTION>
100e304a8:     	ldr	x8, [x21, #0x140]
100e304ac:     	ldr	x1, [x8, #0x8]
100e304b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e304b4:     	ldr	x8, [x8, #0xc0]
100e304b8:     	ldr	x2, [x8]
100e304bc:     	mov	x0, x21
100e304c0:     	bl	0x100e286e8 <_EXCEPTION_MATCH_BOOL>
100e304c4:     	mov	x23, x0
100e304c8:     	cbz	w0, 0x100e30590 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xcf0>
100e304cc:     	ldr	x8, [x21, #0x140]
100e304d0:     	ldr	x9, [x8, #0x8]
100e304d4:     	ldr	x10, [x8, #0x28]
100e304d8:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e304dc:     	ldr	x11, [x11, #0x388]
100e304e0:     	cmp	x10, #0x0
100e304e4:     	csel	x10, x11, x10, eq
100e304e8:     	mov	w11, #0xb6              ; =182
100e304ec:     	str	w11, [x22, #0x28]
100e304f0:     	stp	x9, x8, [x29, #-0xa0]
100e304f4:     	stur	x10, [x29, #-0x90]
100e304f8:     	sub	x2, x29, #0xa0
100e304fc:     	mov	x0, x21
100e30500:     	mov	x1, x20
100e30504:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100e30508:     	cbz	x0, 0x100e30544 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xca4>
100e3050c:     	mov	x24, x0
100e30510:     	bl	0x100e250c0 <_CHECK_IF_TRUE>
100e30514:     	mov	x25, x0
100e30518:     	ldr	x8, [x24]
100e3051c:     	subs	x8, x8, #0x1
100e30520:     	str	x8, [x24]
100e30524:     	b.ne	0x100e30538 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xc98>
100e30528:     	ldr	x8, [x24, #0x8]
100e3052c:     	ldr	x8, [x8, #0x30]
100e30530:     	mov	x0, x24
100e30534:     	blr	x8
100e30538:     	cbz	w25, 0x100e30590 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xcf0>
100e3053c:     	cmn	w25, #0x1
100e30540:     	b.ne	0x100e306a4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xe04>
100e30544:     	ldr	q0, [x21, #0x60]
100e30548:     	stur	q0, [x29, #-0xc0]
100e3054c:     	ldr	x8, [x21, #0x70]
100e30550:     	stur	x8, [x29, #-0xb0]
100e30554:     	stp	xzr, xzr, [x26, #0x8]
100e30558:     	str	xzr, [x26]
100e3055c:     	mov	w1, #0xb6               ; =182
100e30560:     	b	0x100e305c0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xd20>
100e30564:     	str	xzr, [sp, #0xc0]
100e30568:     	mov	x23, #0x0               ; =0
100e3056c:     	ldr	q0, [x21, #0x60]
100e30570:     	stur	q0, [x29, #-0xc0]
100e30574:     	ldr	x8, [x21, #0x70]
100e30578:     	stur	x8, [x29, #-0xb0]
100e3057c:     	stp	xzr, xzr, [x21, #0x68]
100e30580:     	str	xzr, [x21, #0x60]
100e30584:     	mov	w1, #0xb6               ; =182
100e30588:     	ldr	x0, [sp, #0xb8]
100e3058c:     	b	0x100e306fc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xe5c>
100e30590:     	sub	x1, x29, #0xc0
100e30594:     	mov	x0, x21
100e30598:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e3059c:     	tbz	w0, #0x0, 0x100e316f4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1e54>
100e305a0:     	mov	w1, #0x0                ; =0
100e305a4:     	ldur	x8, [x29, #-0xb0]
100e305a8:     	cbz	x8, 0x100e305c0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xd20>
100e305ac:     	ldr	x9, [x8, #0x18]
100e305b0:     	cmp	x9, x22
100e305b4:     	b.ne	0x100e305c0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xd20>
100e305b8:     	ldr	w8, [x8, #0x24]
100e305bc:     	str	w8, [x22, #0x28]
100e305c0:     	ldur	q0, [x29, #-0xc0]
100e305c4:     	stur	q0, [x29, #-0xa0]
100e305c8:     	ldur	x8, [x29, #-0xb0]
100e305cc:     	stur	x8, [x29, #-0x90]
100e305d0:     	stp	xzr, xzr, [x29, #-0xb8]
100e305d4:     	stur	xzr, [x29, #-0xc0]
100e305d8:     	ldr	x0, [x21, #0x140]
100e305dc:     	str	x28, [x21, #0x140]
100e305e0:     	cbz	x0, 0x100e30608 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xd68>
100e305e4:     	ldr	x8, [x0]
100e305e8:     	subs	x8, x8, #0x1
100e305ec:     	str	x8, [x0]
100e305f0:     	b.ne	0x100e30608 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xd68>
100e305f4:     	ldr	x8, [x0, #0x8]
100e305f8:     	ldr	x8, [x8, #0x30]
100e305fc:     	mov	x24, x1
100e30600:     	blr	x8
100e30604:     	mov	x1, x24
100e30608:     	ldur	q0, [x29, #-0xa0]
100e3060c:     	stur	q0, [x29, #-0xe0]
100e30610:     	ldur	x8, [x29, #-0x90]
100e30614:     	stur	x8, [x29, #-0xd0]
100e30618:     	stp	xzr, xzr, [x29, #-0xb8]
100e3061c:     	stur	xzr, [x29, #-0xc0]
100e30620:     	cbz	w23, 0x100e3063c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xd9c>
100e30624:     	str	xzr, [sp, #0xc0]
100e30628:     	ldur	q0, [x29, #-0xa0]
100e3062c:     	stur	q0, [x29, #-0xc0]
100e30630:     	ldur	x8, [x29, #-0x90]
100e30634:     	stur	x8, [x29, #-0xb0]
100e30638:     	b	0x100e306f4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xe54>
100e3063c:     	mov	x23, x1
100e30640:     	mov	w8, #0xb6               ; =182
100e30644:     	str	w8, [x22, #0x28]
100e30648:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e3064c:     	ldr	x2, [x8, #0x1c8]
100e30650:     	mov	x0, x21
100e30654:     	mov	x1, x20
100e30658:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100e3065c:     	cbz	x0, 0x100e306cc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xe2c>
100e30660:     	ldr	x8, [x0]
100e30664:     	subs	x8, x8, #0x1
100e30668:     	str	x8, [x0]
100e3066c:     	mov	x1, x23
100e30670:     	b.ne	0x100e30624 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xd84>
100e30674:     	ldr	x8, [x0, #0x8]
100e30678:     	ldr	x8, [x8, #0x30]
100e3067c:     	blr	x8
100e30680:     	mov	x1, x23
100e30684:     	b	0x100e30624 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xd84>
100e30688:     	ldr	q0, [x21, #0x60]
100e3068c:     	stur	q0, [x29, #-0xc0]
100e30690:     	ldr	x8, [x21, #0x70]
100e30694:     	stur	x8, [x29, #-0xb0]
100e30698:     	stp	xzr, xzr, [x21, #0x68]
100e3069c:     	str	xzr, [x21, #0x60]
100e306a0:     	b	0x100e306f0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xe50>
100e306a4:     	ldr	x0, [x21, #0x140]
100e306a8:     	str	x28, [x21, #0x140]
100e306ac:     	cbz	x0, 0x100e30b28 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1288>
100e306b0:     	str	xzr, [sp, #0xc0]
100e306b4:     	ldr	x8, [x0]
100e306b8:     	subs	x8, x8, #0x1
100e306bc:     	str	x8, [x0]
100e306c0:     	ldr	x26, [sp, #0xa0]
100e306c4:     	b.ne	0x100e30b30 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1290>
100e306c8:     	b	0x100e3023c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x99c>
100e306cc:     	ldr	q0, [x21, #0x60]
100e306d0:     	stur	q0, [x29, #-0xc0]
100e306d4:     	ldr	x8, [x21, #0x70]
100e306d8:     	stur	x8, [x29, #-0xb0]
100e306dc:     	stp	xzr, xzr, [x26, #0x8]
100e306e0:     	str	xzr, [x26]
100e306e4:     	sub	x0, x29, #0xe0
100e306e8:     	bl	0x100e325b8 <_RELEASE_ERROR_OCCURRED_STATE>
100e306ec:     	str	xzr, [sp, #0xc0]
100e306f0:     	mov	w1, #0xb6               ; =182
100e306f4:     	ldr	x0, [sp, #0xb8]
100e306f8:     	mov	x23, x0
100e306fc:     	ldur	q0, [x29, #-0xc0]
100e30700:     	stur	q0, [x29, #-0x100]
100e30704:     	ldur	x8, [x29, #-0xb0]
100e30708:     	stur	x8, [x29, #-0xf0]
100e3070c:     	stp	xzr, xzr, [x29, #-0xb8]
100e30710:     	stur	xzr, [x29, #-0xc0]
100e30714:     	ldr	x8, [x19]
100e30718:     	subs	x8, x8, #0x1
100e3071c:     	str	x8, [x19]
100e30720:     	b.ne	0x100e30744 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xea4>
100e30724:     	ldr	x8, [x19, #0x8]
100e30728:     	ldr	x8, [x8, #0x30]
100e3072c:     	mov	x24, x0
100e30730:     	mov	x0, x19
100e30734:     	mov	x19, x1
100e30738:     	blr	x8
100e3073c:     	mov	x0, x24
100e30740:     	mov	x1, x19
100e30744:     	cbz	x0, 0x100e3076c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xecc>
100e30748:     	ldr	x8, [x0]
100e3074c:     	subs	x8, x8, #0x1
100e30750:     	str	x8, [x0]
100e30754:     	b.ne	0x100e3076c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xecc>
100e30758:     	ldr	x8, [x0, #0x8]
100e3075c:     	ldr	x8, [x8, #0x30]
100e30760:     	mov	x19, x1
100e30764:     	blr	x8
100e30768:     	mov	x1, x19
100e3076c:     	cbz	x20, 0x100e30798 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xef8>
100e30770:     	ldr	x8, [x20]
100e30774:     	subs	x8, x8, #0x1
100e30778:     	str	x8, [x20]
100e3077c:     	b.ne	0x100e30798 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xef8>
100e30780:     	ldr	x8, [x20, #0x8]
100e30784:     	ldr	x8, [x8, #0x30]
100e30788:     	mov	x0, x20
100e3078c:     	mov	x19, x1
100e30790:     	blr	x8
100e30794:     	mov	x1, x19
100e30798:     	mov	x28, x23
100e3079c:     	ldr	x20, [sp, #0xc0]
100e307a0:     	ldur	q0, [x29, #-0x100]
100e307a4:     	str	q0, [sp, #0x130]
100e307a8:     	ldur	x8, [x29, #-0xf0]
100e307ac:     	str	x8, [sp, #0x140]
100e307b0:     	stp	xzr, xzr, [x29, #-0xb8]
100e307b4:     	stur	xzr, [x29, #-0xc0]
100e307b8:     	ldr	x24, [x21, #0x140]
100e307bc:     	cbz	x24, 0x100e307cc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xf2c>
100e307c0:     	ldr	x8, [x24]
100e307c4:     	add	x8, x8, #0x1
100e307c8:     	str	x8, [x24]
100e307cc:     	ldr	x19, [sp, #0x140]
100e307d0:     	cbz	x19, 0x100e307f4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xf54>
100e307d4:     	cbz	w1, 0x100e30830 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xf90>
100e307d8:     	mov	x0, x22
100e307dc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e307e0:     	str	x19, [x0, #0x10]
100e307e4:     	ldr	x8, [x19]
100e307e8:     	add	x8, x8, #0x1
100e307ec:     	str	x8, [x19]
100e307f0:     	b	0x100e307fc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xf5c>
100e307f4:     	mov	x0, x22
100e307f8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e307fc:     	ldr	x8, [sp, #0x140]
100e30800:     	cbz	x8, 0x100e3082c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xf8c>
100e30804:     	ldr	x9, [x8]
100e30808:     	subs	x9, x9, #0x1
100e3080c:     	str	x9, [x8]
100e30810:     	b.ne	0x100e3082c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xf8c>
100e30814:     	ldr	x9, [x8, #0x8]
100e30818:     	ldr	x9, [x9, #0x30]
100e3081c:     	mov	x19, x0
100e30820:     	mov	x0, x8
100e30824:     	blr	x9
100e30828:     	mov	x0, x19
100e3082c:     	str	x0, [sp, #0x140]
100e30830:     	add	x1, sp, #0x130
100e30834:     	mov	x0, x21
100e30838:     	bl	0x100e285a8 <_PUBLISH_CURRENT_EXCEPTION>
100e3083c:     	ldr	x8, [x21, #0x140]
100e30840:     	ldr	x19, [x8, #0x8]
100e30844:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e30848:     	cbz	x0, 0x100e31550 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1cb0>
100e3084c:     	mov	x2, x0
100e30850:     	mov	x0, x21
100e30854:     	mov	x1, x19
100e30858:     	bl	0x100e286e8 <_EXCEPTION_MATCH_BOOL>
100e3085c:     	cbz	w0, 0x100e30888 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xfe8>
100e30860:     	cmn	w0, #0x1
100e30864:     	b.ne	0x100e3096c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x10cc>
100e30868:     	ldr	q0, [x21, #0x60]
100e3086c:     	stur	q0, [x29, #-0xc0]
100e30870:     	ldr	x8, [x21, #0x70]
100e30874:     	stur	x8, [x29, #-0xb0]
100e30878:     	stp	xzr, xzr, [x21, #0x68]
100e3087c:     	str	xzr, [x21, #0x60]
100e30880:     	mov	w1, #0xb9               ; =185
100e30884:     	b	0x100e30aa0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1200>
100e30888:     	mov	x26, x20
100e3088c:     	ldr	x8, [x21, #0x140]
100e30890:     	ldr	x19, [x8, #0x8]
100e30894:     	bl	0x100e32494 <_module_var_accessor_backend$services$story_document_route_service$zipfile>
100e30898:     	cbz	x0, 0x100e31630 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1d90>
100e3089c:     	mov	x1, x0
100e308a0:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e308a4:     	ldr	x2, [x8, #0x1d0]
100e308a8:     	mov	x0, x21
100e308ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e308b0:     	cbz	x0, 0x100e309a0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1100>
100e308b4:     	mov	x20, x0
100e308b8:     	mov	x0, x21
100e308bc:     	mov	w1, #0x3                ; =3
100e308c0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e308c4:     	mov	x23, x0
100e308c8:     	str	x20, [x0, #0x18]
100e308cc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e308d0:     	ldr	x8, [x8, #0x130]
100e308d4:     	ldr	x8, [x8]
100e308d8:     	ldr	x9, [x8]
100e308dc:     	add	x9, x9, #0x1
100e308e0:     	str	x9, [x8]
100e308e4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e308e8:     	ldr	x9, [x9, #0x160]
100e308ec:     	str	x8, [x0, #0x20]
100e308f0:     	ldr	x8, [x9]
100e308f4:     	ldr	x9, [x8]
100e308f8:     	add	x9, x9, #0x1
100e308fc:     	str	x9, [x8]
100e30900:     	str	x8, [x0, #0x28]
100e30904:     	mov	x0, x21
100e30908:     	mov	x1, x19
100e3090c:     	mov	x2, x23
100e30910:     	bl	0x100e286e8 <_EXCEPTION_MATCH_BOOL>
100e30914:     	ldr	x9, [x23]
100e30918:     	subs	x9, x9, #0x1
100e3091c:     	str	x9, [x23]
100e30920:     	b.ne	0x100e3093c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x109c>
100e30924:     	ldr	x9, [x23, #0x8]
100e30928:     	ldr	x9, [x9, #0x30]
100e3092c:     	mov	x19, x0
100e30930:     	mov	x0, x23
100e30934:     	blr	x9
100e30938:     	mov	x0, x19
100e3093c:     	cbz	w0, 0x100e309c4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1124>
100e30940:     	cmn	w0, #0x1
100e30944:     	mov	x20, x26
100e30948:     	b.ne	0x100e309e0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1140>
100e3094c:     	ldr	q0, [x21, #0x60]
100e30950:     	stur	q0, [x29, #-0xc0]
100e30954:     	ldr	x8, [x21, #0x70]
100e30958:     	stur	x8, [x29, #-0xb0]
100e3095c:     	stp	xzr, xzr, [x21, #0x68]
100e30960:     	str	xzr, [x21, #0x60]
100e30964:     	mov	w1, #0xbb               ; =187
100e30968:     	b	0x100e30aa0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1200>
100e3096c:     	sub	x1, x29, #0xc0
100e30970:     	mov	x0, x21
100e30974:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e30978:     	tbz	w0, #0x0, 0x100e31648 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1da8>
100e3097c:     	mov	w1, #0x0                ; =0
100e30980:     	ldur	x8, [x29, #-0xb0]
100e30984:     	cbz	x8, 0x100e30aa0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1200>
100e30988:     	ldr	x9, [x8, #0x18]
100e3098c:     	cmp	x9, x22
100e30990:     	b.ne	0x100e30aa0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1200>
100e30994:     	ldr	w8, [x8, #0x24]
100e30998:     	str	w8, [x22, #0x28]
100e3099c:     	b	0x100e30aa0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1200>
100e309a0:     	ldr	q0, [x21, #0x60]
100e309a4:     	stur	q0, [x29, #-0xc0]
100e309a8:     	ldr	x8, [x21, #0x70]
100e309ac:     	stur	x8, [x29, #-0xb0]
100e309b0:     	stp	xzr, xzr, [x21, #0x68]
100e309b4:     	str	xzr, [x21, #0x60]
100e309b8:     	mov	w1, #0xbb               ; =187
100e309bc:     	mov	x20, x26
100e309c0:     	b	0x100e30aa0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1200>
100e309c4:     	sub	x1, x29, #0xc0
100e309c8:     	mov	x0, x21
100e309cc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e309d0:     	mov	x20, x26
100e309d4:     	tbnz	w0, #0x0, 0x100e3097c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x10dc>
100e309d8:     	mov	w1, #0xb5               ; =181
100e309dc:     	b	0x100e30980 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x10e0>
100e309e0:     	ldr	x19, [x21, #0x140]
100e309e4:     	ldr	x8, [x19]
100e309e8:     	add	x8, x8, #0x1
100e309ec:     	str	x8, [x19]
100e309f0:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e309f4:     	cbz	x0, 0x100e316dc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1e3c>
100e309f8:     	mov	x1, x0
100e309fc:     	mov	w8, #0xbc               ; =188
100e30a00:     	str	w8, [x22, #0x28]
100e30a04:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e30a08:     	ldr	x2, [x8, #0x190]
100e30a0c:     	mov	x0, x21
100e30a10:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e30a14:     	cbz	x0, 0x100e30a3c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x119c>
100e30a18:     	stur	x0, [x29, #-0xc0]
100e30a1c:     	ldr	x8, [x19]
100e30a20:     	add	x8, x8, #0x1
100e30a24:     	str	x8, [x19]
100e30a28:     	sub	x1, x29, #0xc0
100e30a2c:     	mov	x0, x21
100e30a30:     	mov	x2, x19
100e30a34:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
100e30a38:     	b	0x100e30a54 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x11b4>
100e30a3c:     	ldr	q0, [x21, #0x60]
100e30a40:     	stur	q0, [x29, #-0xc0]
100e30a44:     	ldr	x8, [x21, #0x70]
100e30a48:     	stur	x8, [x29, #-0xb0]
100e30a4c:     	stp	xzr, xzr, [x21, #0x68]
100e30a50:     	str	xzr, [x21, #0x60]
100e30a54:     	ldur	q0, [x29, #-0xc0]
100e30a58:     	str	q0, [sp, #0x110]
100e30a5c:     	ldur	x8, [x29, #-0xb0]
100e30a60:     	str	x8, [sp, #0x120]
100e30a64:     	stp	xzr, xzr, [x29, #-0xb8]
100e30a68:     	stur	xzr, [x29, #-0xc0]
100e30a6c:     	ldr	x8, [x19]
100e30a70:     	subs	x8, x8, #0x1
100e30a74:     	str	x8, [x19]
100e30a78:     	b.ne	0x100e30a8c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x11ec>
100e30a7c:     	ldr	x8, [x19, #0x8]
100e30a80:     	ldr	x8, [x8, #0x30]
100e30a84:     	mov	x0, x19
100e30a88:     	blr	x8
100e30a8c:     	ldr	q0, [sp, #0x110]
100e30a90:     	stur	q0, [x29, #-0xc0]
100e30a94:     	ldr	x8, [sp, #0x120]
100e30a98:     	stur	x8, [x29, #-0xb0]
100e30a9c:     	mov	w1, #0xbc               ; =188
100e30aa0:     	ldur	q0, [x29, #-0xc0]
100e30aa4:     	str	q0, [sp, #0xf0]
100e30aa8:     	ldur	x8, [x29, #-0xb0]
100e30aac:     	str	x8, [sp, #0x100]
100e30ab0:     	stp	xzr, xzr, [x29, #-0xb8]
100e30ab4:     	stur	xzr, [x29, #-0xc0]
100e30ab8:     	ldr	x0, [x21, #0x140]
100e30abc:     	str	x24, [x21, #0x140]
100e30ac0:     	cbz	x0, 0x100e30ae8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1248>
100e30ac4:     	ldr	x8, [x0]
100e30ac8:     	subs	x8, x8, #0x1
100e30acc:     	str	x8, [x0]
100e30ad0:     	b.ne	0x100e30ae8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1248>
100e30ad4:     	ldr	x8, [x0, #0x8]
100e30ad8:     	ldr	x8, [x8, #0x30]
100e30adc:     	mov	x19, x1
100e30ae0:     	blr	x8
100e30ae4:     	mov	x1, x19
100e30ae8:     	mov	x23, #0x0               ; =0
100e30aec:     	mov	x25, #0x0               ; =0
100e30af0:     	mov	x15, #0x0               ; =0
100e30af4:     	mov	x16, #0x0               ; =0
100e30af8:     	mov	x24, #0x0               ; =0
100e30afc:     	mov	x14, #0x0               ; =0
100e30b00:     	mov	x13, #0x0               ; =0
100e30b04:     	mov	x12, #0x0               ; =0
100e30b08:     	mov	x11, #0x0               ; =0
100e30b0c:     	mov	x10, #0x0               ; =0
100e30b10:     	ldr	q0, [sp, #0xf0]
100e30b14:     	stur	q0, [x29, #-0xc0]
100e30b18:     	ldr	x8, [sp, #0x100]
100e30b1c:     	stur	x8, [x29, #-0xb0]
100e30b20:     	mov	x9, x28
100e30b24:     	b	0x100e2fb70 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2d0>
100e30b28:     	str	xzr, [sp, #0xc0]
100e30b2c:     	ldr	x26, [sp, #0xa0]
100e30b30:     	ldr	x8, [x19]
100e30b34:     	subs	x8, x8, #0x1
100e30b38:     	str	x8, [x19]
100e30b3c:     	b.eq	0x100e31098 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x17f8>
100e30b40:     	ldr	x9, [sp, #0xb8]
100e30b44:     	ldr	x8, [x9]
100e30b48:     	subs	x8, x8, #0x1
100e30b4c:     	str	x8, [x9]
100e30b50:     	b.eq	0x100e310bc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x181c>
100e30b54:     	ldr	x8, [x20]
100e30b58:     	subs	x8, x8, #0x1
100e30b5c:     	str	x8, [x20]
100e30b60:     	b.eq	0x100e310dc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x183c>
100e30b64:     	bl	0x100e32650 <_module_var_accessor_backend$services$story_document_route_service$ElementTree>
100e30b68:     	cbz	x0, 0x100e310f4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1854>
100e30b6c:     	mov	x1, x0
100e30b70:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e30b74:     	ldr	x2, [x8, #0x1e0]
100e30b78:     	mov	x0, x21
100e30b7c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e30b80:     	ldr	x2, [sp, #0xc0]
100e30b84:     	cbz	x0, 0x100e3107c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x17dc>
100e30b88:     	mov	x19, x0
100e30b8c:     	cbz	x2, 0x100e3110c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x186c>
100e30b90:     	mov	w8, #0xbf               ; =191
100e30b94:     	str	w8, [x22, #0x28]
100e30b98:     	mov	x0, x21
100e30b9c:     	mov	x1, x19
100e30ba0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e30ba4:     	mov	x28, x0
100e30ba8:     	ldr	x8, [x19]
100e30bac:     	subs	x8, x8, #0x1
100e30bb0:     	str	x8, [x19]
100e30bb4:     	b.ne	0x100e30bc8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1328>
100e30bb8:     	ldr	x8, [x19, #0x8]
100e30bbc:     	ldr	x8, [x8, #0x30]
100e30bc0:     	mov	x0, x19
100e30bc4:     	blr	x8
100e30bc8:     	cbz	x28, 0x100e3107c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x17dc>
100e30bcc:     	adrp	x24, 0x102623000 <__MergedGlobals.114+0x330>
100e30bd0:     	add	x24, x24, #0x200
100e30bd4:     	ldr	x20, [x24]
100e30bd8:     	mov	x0, x21
100e30bdc:     	mov	w1, #0x3                ; =3
100e30be0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e30be4:     	mov	x19, x0
100e30be8:     	ldr	x8, [x20]
100e30bec:     	add	x8, x8, #0x1
100e30bf0:     	str	x8, [x20]
100e30bf4:     	str	x20, [x0, #0x18]
100e30bf8:     	ldr	x2, [x24, #0x8]
100e30bfc:     	mov	x0, x21
100e30c00:     	mov	x1, x26
100e30c04:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e30c08:     	cbz	x0, 0x100e31358 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1ab8>
100e30c0c:     	mov	x20, x0
100e30c10:     	ldr	x2, [x27, #0x48]
100e30c14:     	mov	x0, x21
100e30c18:     	mov	x1, x20
100e30c1c:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e30c20:     	mov	x23, x0
100e30c24:     	ldr	x8, [x20]
100e30c28:     	subs	x8, x8, #0x1
100e30c2c:     	str	x8, [x20]
100e30c30:     	b.ne	0x100e30c44 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x13a4>
100e30c34:     	ldr	x8, [x20, #0x8]
100e30c38:     	ldr	x8, [x8, #0x30]
100e30c3c:     	mov	x0, x20
100e30c40:     	blr	x8
100e30c44:     	cbz	x23, 0x100e31358 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1ab8>
100e30c48:     	str	x23, [x19, #0x20]
100e30c4c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e30c50:     	ldr	x8, [x8, #0x210]
100e30c54:     	ldr	x9, [x8]
100e30c58:     	add	x9, x9, #0x1
100e30c5c:     	str	x9, [x8]
100e30c60:     	str	x8, [x19, #0x28]
100e30c64:     	ldr	x0, [x27, #0x48]
100e30c68:     	mov	x1, x19
100e30c6c:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e30c70:     	str	x0, [sp, #0xb0]
100e30c74:     	ldr	x8, [x19]
100e30c78:     	subs	x8, x8, #0x1
100e30c7c:     	str	x8, [x19]
100e30c80:     	b.ne	0x100e30c94 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x13f4>
100e30c84:     	ldr	x8, [x19, #0x8]
100e30c88:     	ldr	x8, [x8, #0x30]
100e30c8c:     	mov	x0, x19
100e30c90:     	blr	x8
100e30c94:     	ldr	x20, [x24]
100e30c98:     	mov	x0, x21
100e30c9c:     	mov	w1, #0x3                ; =3
100e30ca0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e30ca4:     	mov	x19, x0
100e30ca8:     	ldr	x8, [x20]
100e30cac:     	add	x8, x8, #0x1
100e30cb0:     	str	x8, [x20]
100e30cb4:     	str	x20, [x0, #0x18]
100e30cb8:     	ldr	x2, [x24, #0x8]
100e30cbc:     	mov	x0, x21
100e30cc0:     	mov	x1, x26
100e30cc4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e30cc8:     	cbz	x0, 0x100e314b4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1c14>
100e30ccc:     	mov	x20, x0
100e30cd0:     	ldr	x2, [x27, #0x48]
100e30cd4:     	mov	x0, x21
100e30cd8:     	mov	x1, x20
100e30cdc:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e30ce0:     	mov	x23, x0
100e30ce4:     	ldr	x8, [x20]
100e30ce8:     	subs	x8, x8, #0x1
100e30cec:     	str	x8, [x20]
100e30cf0:     	b.ne	0x100e30d04 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1464>
100e30cf4:     	ldr	x8, [x20, #0x8]
100e30cf8:     	ldr	x8, [x8, #0x30]
100e30cfc:     	mov	x0, x20
100e30d00:     	blr	x8
100e30d04:     	cbz	x23, 0x100e314b4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1c14>
100e30d08:     	str	x23, [x19, #0x20]
100e30d0c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e30d10:     	ldr	x8, [x8, #0x218]
100e30d14:     	ldr	x9, [x8]
100e30d18:     	add	x9, x9, #0x1
100e30d1c:     	str	x9, [x8]
100e30d20:     	str	x8, [x19, #0x28]
100e30d24:     	ldr	x0, [x27, #0x48]
100e30d28:     	mov	x1, x19
100e30d2c:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e30d30:     	str	x0, [sp, #0xa8]
100e30d34:     	ldr	x8, [x19]
100e30d38:     	subs	x8, x8, #0x1
100e30d3c:     	str	x8, [x19]
100e30d40:     	b.ne	0x100e30d54 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x14b4>
100e30d44:     	ldr	x8, [x19, #0x8]
100e30d48:     	ldr	x8, [x8, #0x30]
100e30d4c:     	mov	x0, x19
100e30d50:     	blr	x8
100e30d54:     	ldr	x20, [x24]
100e30d58:     	mov	x0, x21
100e30d5c:     	mov	w1, #0x3                ; =3
100e30d60:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e30d64:     	mov	x19, x0
100e30d68:     	ldr	x8, [x20]
100e30d6c:     	add	x8, x8, #0x1
100e30d70:     	str	x8, [x20]
100e30d74:     	str	x20, [x0, #0x18]
100e30d78:     	ldr	x2, [x24, #0x8]
100e30d7c:     	mov	x0, x21
100e30d80:     	mov	x1, x26
100e30d84:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e30d88:     	cbz	x0, 0x100e3156c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1ccc>
100e30d8c:     	mov	x20, x0
100e30d90:     	ldr	x2, [x27, #0x48]
100e30d94:     	mov	x0, x21
100e30d98:     	mov	x1, x20
100e30d9c:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e30da0:     	mov	x23, x0
100e30da4:     	ldr	x8, [x20]
100e30da8:     	subs	x8, x8, #0x1
100e30dac:     	str	x8, [x20]
100e30db0:     	b.ne	0x100e30dc4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1524>
100e30db4:     	ldr	x8, [x20, #0x8]
100e30db8:     	ldr	x8, [x8, #0x30]
100e30dbc:     	mov	x0, x20
100e30dc0:     	blr	x8
100e30dc4:     	ldr	x21, [sp, #0xc8]
100e30dc8:     	cbz	x23, 0x100e3156c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1ccc>
100e30dcc:     	str	x23, [x19, #0x20]
100e30dd0:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e30dd4:     	ldr	x8, [x8, #0x220]
100e30dd8:     	ldr	x9, [x8]
100e30ddc:     	add	x9, x9, #0x1
100e30de0:     	str	x9, [x8]
100e30de4:     	str	x8, [x19, #0x28]
100e30de8:     	ldr	x0, [x27, #0x48]
100e30dec:     	mov	x1, x19
100e30df0:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e30df4:     	str	x0, [sp, #0x88]
100e30df8:     	ldr	x8, [x19]
100e30dfc:     	subs	x8, x8, #0x1
100e30e00:     	str	x8, [x19]
100e30e04:     	b.ne	0x100e30e18 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1578>
100e30e08:     	ldr	x8, [x19, #0x8]
100e30e0c:     	ldr	x8, [x8, #0x30]
100e30e10:     	mov	x0, x19
100e30e14:     	blr	x8
100e30e18:     	ldr	x20, [x24]
100e30e1c:     	ldr	x21, [sp, #0xc8]
100e30e20:     	mov	x0, x21
100e30e24:     	mov	w1, #0x3                ; =3
100e30e28:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e30e2c:     	mov	x19, x0
100e30e30:     	ldr	x8, [x20]
100e30e34:     	add	x8, x8, #0x1
100e30e38:     	str	x8, [x20]
100e30e3c:     	str	x20, [x0, #0x18]
100e30e40:     	ldr	x2, [x24, #0x8]
100e30e44:     	mov	x0, x21
100e30e48:     	ldr	x1, [sp, #0xa0]
100e30e4c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e30e50:     	cbz	x0, 0x100e315d4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1d34>
100e30e54:     	mov	x20, x0
100e30e58:     	ldr	x2, [x27, #0x48]
100e30e5c:     	ldr	x0, [sp, #0xc8]
100e30e60:     	mov	x1, x20
100e30e64:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e30e68:     	mov	x23, x0
100e30e6c:     	ldr	x8, [x20]
100e30e70:     	subs	x8, x8, #0x1
100e30e74:     	str	x8, [x20]
100e30e78:     	b.ne	0x100e30e8c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x15ec>
100e30e7c:     	ldr	x8, [x20, #0x8]
100e30e80:     	ldr	x8, [x8, #0x30]
100e30e84:     	mov	x0, x20
100e30e88:     	blr	x8
100e30e8c:     	cbz	x23, 0x100e315d4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1d34>
100e30e90:     	str	x23, [x19, #0x20]
100e30e94:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e30e98:     	ldr	x8, [x8, #0x228]
100e30e9c:     	ldr	x9, [x8]
100e30ea0:     	add	x9, x9, #0x1
100e30ea4:     	str	x9, [x8]
100e30ea8:     	str	x8, [x19, #0x28]
100e30eac:     	ldr	x0, [x27, #0x48]
100e30eb0:     	mov	x1, x19
100e30eb4:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e30eb8:     	mov	x23, x0
100e30ebc:     	ldr	x8, [x19]
100e30ec0:     	subs	x8, x8, #0x1
100e30ec4:     	str	x8, [x19]
100e30ec8:     	b.ne	0x100e30edc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x163c>
100e30ecc:     	ldr	x8, [x19, #0x8]
100e30ed0:     	ldr	x8, [x8, #0x30]
100e30ed4:     	mov	x0, x19
100e30ed8:     	blr	x8
100e30edc:     	mov	x0, #0x0                ; =0
100e30ee0:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
100e30ee4:     	mov	x21, x0
100e30ee8:     	mov	x1, x23
100e30eec:     	bl	0x102592d90 <dyld_stub_binder+0x102592d90>
100e30ef0:     	ldr	x8, [x23]
100e30ef4:     	subs	x8, x8, #0x1
100e30ef8:     	str	x8, [x23]
100e30efc:     	b.ne	0x100e30f10 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1670>
100e30f00:     	ldr	x8, [x23, #0x8]
100e30f04:     	ldr	x8, [x8, #0x30]
100e30f08:     	mov	x0, x23
100e30f0c:     	blr	x8
100e30f10:     	ldr	x23, [x24]
100e30f14:     	ldr	x20, [sp, #0xc8]
100e30f18:     	mov	x0, x20
100e30f1c:     	mov	w1, #0x3                ; =3
100e30f20:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e30f24:     	mov	x19, x0
100e30f28:     	ldr	x8, [x23]
100e30f2c:     	add	x8, x8, #0x1
100e30f30:     	str	x8, [x23]
100e30f34:     	str	x23, [x0, #0x18]
100e30f38:     	ldr	x2, [x24, #0x8]
100e30f3c:     	mov	x0, x20
100e30f40:     	ldr	x1, [sp, #0xa0]
100e30f44:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e30f48:     	cbz	x0, 0x100e31650 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1db0>
100e30f4c:     	mov	x23, x0
100e30f50:     	ldr	x2, [x27, #0x48]
100e30f54:     	ldr	x0, [sp, #0xc8]
100e30f58:     	mov	x1, x23
100e30f5c:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e30f60:     	mov	x24, x0
100e30f64:     	ldr	x8, [x23]
100e30f68:     	subs	x8, x8, #0x1
100e30f6c:     	str	x8, [x23]
100e30f70:     	b.ne	0x100e30f84 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x16e4>
100e30f74:     	ldr	x8, [x23, #0x8]
100e30f78:     	ldr	x8, [x8, #0x30]
100e30f7c:     	mov	x0, x23
100e30f80:     	blr	x8
100e30f84:     	cbz	x24, 0x100e31650 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1db0>
100e30f88:     	str	x24, [x19, #0x20]
100e30f8c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e30f90:     	ldr	x8, [x8, #0x230]
100e30f94:     	ldr	x9, [x8]
100e30f98:     	add	x9, x9, #0x1
100e30f9c:     	str	x9, [x8]
100e30fa0:     	str	x8, [x19, #0x28]
100e30fa4:     	ldr	x0, [x27, #0x48]
100e30fa8:     	mov	x1, x19
100e30fac:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e30fb0:     	mov	x23, x0
100e30fb4:     	ldr	x8, [x19]
100e30fb8:     	subs	x8, x8, #0x1
100e30fbc:     	str	x8, [x19]
100e30fc0:     	b.ne	0x100e30fd4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1734>
100e30fc4:     	ldr	x8, [x19, #0x8]
100e30fc8:     	ldr	x8, [x8, #0x30]
100e30fcc:     	mov	x0, x19
100e30fd0:     	blr	x8
100e30fd4:     	mov	x0, x21
100e30fd8:     	mov	x1, x23
100e30fdc:     	bl	0x102592d90 <dyld_stub_binder+0x102592d90>
100e30fe0:     	ldr	x8, [x23]
100e30fe4:     	subs	x8, x8, #0x1
100e30fe8:     	str	x8, [x23]
100e30fec:     	b.ne	0x100e31000 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1760>
100e30ff0:     	ldr	x8, [x23, #0x8]
100e30ff4:     	ldr	x8, [x8, #0x30]
100e30ff8:     	mov	x0, x23
100e30ffc:     	blr	x8
100e31000:     	ldr	x19, [sp, #0xc8]
100e31004:     	mov	x0, x19
100e31008:     	mov	x1, #0x0                ; =0
100e3100c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e31010:     	mov	x24, x0
100e31014:     	mov	w8, #0xcb               ; =203
100e31018:     	str	w8, [x22, #0x28]
100e3101c:     	ldr	x2, [x27, #0x2b8]
100e31020:     	mov	x0, x19
100e31024:     	mov	x1, x28
100e31028:     	ldr	x3, [sp, #0xb0]
100e3102c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e31030:     	cbnz	x0, 0x100e31720 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1e80>
100e31034:     	mov	x23, #0x0               ; =0
100e31038:     	mov	x25, #0x0               ; =0
100e3103c:     	mov	x15, #0x0               ; =0
100e31040:     	mov	x16, #0x0               ; =0
100e31044:     	ldp	x20, x9, [sp, #0xc0]
100e31048:     	ldr	q0, [x9, #0x60]
100e3104c:     	stur	q0, [x29, #-0xc0]
100e31050:     	ldr	x8, [x9, #0x70]
100e31054:     	stur	x8, [x29, #-0xb0]
100e31058:     	stp	xzr, xzr, [x9, #0x68]
100e3105c:     	str	xzr, [x9, #0x60]
100e31060:     	mov	w1, #0xcb               ; =203
100e31064:     	ldp	x11, x9, [sp, #0xb0]
100e31068:     	mov	x10, x28
100e3106c:     	ldr	x12, [sp, #0xa8]
100e31070:     	ldr	x13, [sp, #0x88]
100e31074:     	mov	x14, x21
100e31078:     	b	0x100e2fb70 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2d0>
100e3107c:     	ldr	q0, [x21, #0x60]
100e31080:     	stur	q0, [x29, #-0xc0]
100e31084:     	ldr	x8, [x21, #0x70]
100e31088:     	stur	x8, [x29, #-0xb0]
100e3108c:     	stp	xzr, xzr, [x21, #0x68]
100e31090:     	str	xzr, [x21, #0x60]
100e31094:     	b	0x100e3117c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x18dc>
100e31098:     	ldr	x8, [x19, #0x8]
100e3109c:     	ldr	x8, [x8, #0x30]
100e310a0:     	mov	x0, x19
100e310a4:     	blr	x8
100e310a8:     	ldr	x9, [sp, #0xb8]
100e310ac:     	ldr	x8, [x9]
100e310b0:     	subs	x8, x8, #0x1
100e310b4:     	str	x8, [x9]
100e310b8:     	b.ne	0x100e30b54 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x12b4>
100e310bc:     	ldr	x0, [sp, #0xb8]
100e310c0:     	ldr	x8, [x0, #0x8]
100e310c4:     	ldr	x8, [x8, #0x30]
100e310c8:     	blr	x8
100e310cc:     	ldr	x8, [x20]
100e310d0:     	subs	x8, x8, #0x1
100e310d4:     	str	x8, [x20]
100e310d8:     	b.ne	0x100e30b64 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x12c4>
100e310dc:     	ldr	x8, [x20, #0x8]
100e310e0:     	ldr	x8, [x8, #0x30]
100e310e4:     	mov	x0, x20
100e310e8:     	blr	x8
100e310ec:     	bl	0x100e32650 <_module_var_accessor_backend$services$story_document_route_service$ElementTree>
100e310f0:     	cbnz	x0, 0x100e30b6c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x12cc>
100e310f4:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e310f8:     	ldr	x2, [x8, #0x1d8]
100e310fc:     	sub	x1, x29, #0xc0
100e31100:     	mov	x0, x21
100e31104:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e31108:     	b	0x100e3117c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x18dc>
100e3110c:     	ldr	x8, [x19]
100e31110:     	subs	x8, x8, #0x1
100e31114:     	str	x8, [x19]
100e31118:     	b.ne	0x100e3112c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x188c>
100e3111c:     	ldr	x8, [x19, #0x8]
100e31120:     	ldr	x8, [x8, #0x30]
100e31124:     	mov	x0, x19
100e31128:     	blr	x8
100e3112c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e31130:     	ldr	x2, [x8, #0x1e8]
100e31134:     	sub	x1, x29, #0xc0
100e31138:     	mov	x0, x21
100e3113c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e31140:     	ldur	x8, [x29, #-0xc0]
100e31144:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e31148:     	ldr	x9, [x9, #0x388]
100e3114c:     	cmp	x8, x9
100e31150:     	b.eq	0x100e31170 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x18d0>
100e31154:     	cbz	x8, 0x100e31170 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x18d0>
100e31158:     	sub	x8, x29, #0xc0
100e3115c:     	sub	x1, x29, #0xc0
100e31160:     	orr	x2, x8, #0x8
100e31164:     	add	x3, x8, #0x10
100e31168:     	mov	x0, x21
100e3116c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e31170:     	ldur	x1, [x29, #-0xb8]
100e31174:     	ldr	x0, [x21, #0x140]
100e31178:     	bl	0x100e26d6c <_CHAIN_EXCEPTION>
100e3117c:     	ldur	q0, [x29, #-0xc0]
100e31180:     	stur	q0, [x29, #-0xa0]
100e31184:     	ldur	x8, [x29, #-0xb0]
100e31188:     	stur	x8, [x29, #-0x90]
100e3118c:     	stp	xzr, xzr, [x29, #-0xb8]
100e31190:     	stur	xzr, [x29, #-0xc0]
100e31194:     	ldr	x23, [x21, #0x140]
100e31198:     	cbz	x23, 0x100e311a8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1908>
100e3119c:     	ldr	x8, [x23]
100e311a0:     	add	x8, x8, #0x1
100e311a4:     	str	x8, [x23]
100e311a8:     	ldur	x19, [x29, #-0x90]
100e311ac:     	mov	x0, x22
100e311b0:     	mov	w1, #0xbf               ; =191
100e311b4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e311b8:     	cbz	x19, 0x100e311cc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x192c>
100e311bc:     	str	x19, [x0, #0x10]
100e311c0:     	ldr	x8, [x19]
100e311c4:     	add	x8, x8, #0x1
100e311c8:     	str	x8, [x19]
100e311cc:     	ldur	x8, [x29, #-0x90]
100e311d0:     	cbz	x8, 0x100e311fc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x195c>
100e311d4:     	ldr	x9, [x8]
100e311d8:     	subs	x9, x9, #0x1
100e311dc:     	str	x9, [x8]
100e311e0:     	b.ne	0x100e311fc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x195c>
100e311e4:     	ldr	x9, [x8, #0x8]
100e311e8:     	ldr	x9, [x9, #0x30]
100e311ec:     	mov	x19, x0
100e311f0:     	mov	x0, x8
100e311f4:     	blr	x9
100e311f8:     	mov	x0, x19
100e311fc:     	stur	x0, [x29, #-0x90]
100e31200:     	sub	x1, x29, #0xa0
100e31204:     	mov	x0, x21
100e31208:     	bl	0x100e285a8 <_PUBLISH_CURRENT_EXCEPTION>
100e3120c:     	ldr	x8, [x21, #0x140]
100e31210:     	ldr	x19, [x8, #0x8]
100e31214:     	bl	0x100e32650 <_module_var_accessor_backend$services$story_document_route_service$ElementTree>
100e31218:     	cbz	x0, 0x100e31708 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1e68>
100e3121c:     	mov	x1, x0
100e31220:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e31224:     	ldr	x2, [x8, #0x1f0]
100e31228:     	mov	x0, x21
100e3122c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e31230:     	cbz	x0, 0x100e312a0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1a00>
100e31234:     	mov	x20, x0
100e31238:     	mov	x0, x21
100e3123c:     	mov	x1, x19
100e31240:     	mov	x2, x20
100e31244:     	bl	0x100e286e8 <_EXCEPTION_MATCH_BOOL>
100e31248:     	ldr	x8, [x20]
100e3124c:     	subs	x8, x8, #0x1
100e31250:     	str	x8, [x20]
100e31254:     	b.ne	0x100e31270 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x19d0>
100e31258:     	ldr	x8, [x20, #0x8]
100e3125c:     	ldr	x8, [x8, #0x30]
100e31260:     	mov	x19, x0
100e31264:     	mov	x0, x20
100e31268:     	blr	x8
100e3126c:     	mov	x0, x19
100e31270:     	cbz	w0, 0x100e312c4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1a24>
100e31274:     	cmn	w0, #0x1
100e31278:     	ldr	x20, [sp, #0xc0]
100e3127c:     	b.ne	0x100e312fc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1a5c>
100e31280:     	ldr	q0, [x21, #0x60]
100e31284:     	stur	q0, [x29, #-0xc0]
100e31288:     	ldr	x8, [x21, #0x70]
100e3128c:     	stur	x8, [x29, #-0xb0]
100e31290:     	stp	xzr, xzr, [x21, #0x68]
100e31294:     	str	xzr, [x21, #0x60]
100e31298:     	mov	w1, #0xc0               ; =192
100e3129c:     	b	0x100e3142c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1b8c>
100e312a0:     	ldr	q0, [x21, #0x60]
100e312a4:     	stur	q0, [x29, #-0xc0]
100e312a8:     	ldr	x8, [x21, #0x70]
100e312ac:     	stur	x8, [x29, #-0xb0]
100e312b0:     	stp	xzr, xzr, [x21, #0x68]
100e312b4:     	str	xzr, [x21, #0x60]
100e312b8:     	mov	w1, #0xc0               ; =192
100e312bc:     	ldr	x20, [sp, #0xc0]
100e312c0:     	b	0x100e3142c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1b8c>
100e312c4:     	sub	x1, x29, #0xc0
100e312c8:     	mov	x0, x21
100e312cc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e312d0:     	ldr	x20, [sp, #0xc0]
100e312d4:     	tbz	w0, #0x0, 0x100e31bf0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2350>
100e312d8:     	mov	w1, #0x0                ; =0
100e312dc:     	ldur	x8, [x29, #-0xb0]
100e312e0:     	cbz	x8, 0x100e3142c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1b8c>
100e312e4:     	ldr	x9, [x8, #0x18]
100e312e8:     	cmp	x9, x22
100e312ec:     	b.ne	0x100e3142c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1b8c>
100e312f0:     	ldr	w8, [x8, #0x24]
100e312f4:     	str	w8, [x22, #0x28]
100e312f8:     	b	0x100e3142c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1b8c>
100e312fc:     	ldr	x19, [x21, #0x140]
100e31300:     	ldr	x8, [x19]
100e31304:     	add	x8, x8, #0x1
100e31308:     	str	x8, [x19]
100e3130c:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e31310:     	cbz	x0, 0x100e31c00 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2360>
100e31314:     	mov	x1, x0
100e31318:     	mov	w8, #0xc1               ; =193
100e3131c:     	str	w8, [x22, #0x28]
100e31320:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e31324:     	ldr	x2, [x8, #0x1f8]
100e31328:     	mov	x0, x21
100e3132c:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e31330:     	cbz	x0, 0x100e313c8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1b28>
100e31334:     	stur	x0, [x29, #-0xc0]
100e31338:     	ldr	x8, [x19]
100e3133c:     	add	x8, x8, #0x1
100e31340:     	str	x8, [x19]
100e31344:     	sub	x1, x29, #0xc0
100e31348:     	mov	x0, x21
100e3134c:     	mov	x2, x19
100e31350:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
100e31354:     	b	0x100e313e0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1b40>
100e31358:     	ldr	q0, [x21, #0x60]
100e3135c:     	stur	q0, [x29, #-0xc0]
100e31360:     	ldr	x8, [x21, #0x70]
100e31364:     	stur	x8, [x29, #-0xb0]
100e31368:     	stp	xzr, xzr, [x21, #0x68]
100e3136c:     	str	xzr, [x21, #0x60]
100e31370:     	ldr	x8, [x19]
100e31374:     	subs	x8, x8, #0x1
100e31378:     	str	x8, [x19]
100e3137c:     	ldr	x20, [sp, #0xc0]
100e31380:     	b.ne	0x100e31394 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1af4>
100e31384:     	ldr	x8, [x19, #0x8]
100e31388:     	ldr	x8, [x8, #0x30]
100e3138c:     	mov	x0, x19
100e31390:     	blr	x8
100e31394:     	mov	x23, #0x0               ; =0
100e31398:     	mov	x25, #0x0               ; =0
100e3139c:     	mov	x15, #0x0               ; =0
100e313a0:     	mov	x16, #0x0               ; =0
100e313a4:     	mov	x24, #0x0               ; =0
100e313a8:     	mov	x14, #0x0               ; =0
100e313ac:     	mov	x13, #0x0               ; =0
100e313b0:     	mov	x12, #0x0               ; =0
100e313b4:     	mov	x11, #0x0               ; =0
100e313b8:     	mov	w1, #0xc3               ; =195
100e313bc:     	ldr	x9, [sp, #0xb8]
100e313c0:     	mov	x10, x28
100e313c4:     	b	0x100e2fb70 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2d0>
100e313c8:     	ldr	q0, [x21, #0x60]
100e313cc:     	stur	q0, [x29, #-0xc0]
100e313d0:     	ldr	x8, [x21, #0x70]
100e313d4:     	stur	x8, [x29, #-0xb0]
100e313d8:     	stp	xzr, xzr, [x21, #0x68]
100e313dc:     	str	xzr, [x21, #0x60]
100e313e0:     	ldur	q0, [x29, #-0xc0]
100e313e4:     	stur	q0, [x29, #-0xe0]
100e313e8:     	ldur	x8, [x29, #-0xb0]
100e313ec:     	stur	x8, [x29, #-0xd0]
100e313f0:     	stp	xzr, xzr, [x29, #-0xb8]
100e313f4:     	stur	xzr, [x29, #-0xc0]
100e313f8:     	ldr	x8, [x19]
100e313fc:     	subs	x8, x8, #0x1
100e31400:     	str	x8, [x19]
100e31404:     	b.ne	0x100e31418 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1b78>
100e31408:     	ldr	x8, [x19, #0x8]
100e3140c:     	ldr	x8, [x8, #0x30]
100e31410:     	mov	x0, x19
100e31414:     	blr	x8
100e31418:     	ldur	q0, [x29, #-0xe0]
100e3141c:     	stur	q0, [x29, #-0xc0]
100e31420:     	ldur	x8, [x29, #-0xd0]
100e31424:     	stur	x8, [x29, #-0xb0]
100e31428:     	mov	w1, #0xc1               ; =193
100e3142c:     	ldur	q0, [x29, #-0xc0]
100e31430:     	stur	q0, [x29, #-0x100]
100e31434:     	ldur	x8, [x29, #-0xb0]
100e31438:     	stur	x8, [x29, #-0xf0]
100e3143c:     	stp	xzr, xzr, [x29, #-0xb8]
100e31440:     	stur	xzr, [x29, #-0xc0]
100e31444:     	ldr	x0, [x21, #0x140]
100e31448:     	str	x23, [x21, #0x140]
100e3144c:     	cbz	x0, 0x100e31474 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1bd4>
100e31450:     	ldr	x8, [x0]
100e31454:     	subs	x8, x8, #0x1
100e31458:     	str	x8, [x0]
100e3145c:     	b.ne	0x100e31474 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1bd4>
100e31460:     	ldr	x8, [x0, #0x8]
100e31464:     	ldr	x8, [x8, #0x30]
100e31468:     	mov	x19, x1
100e3146c:     	blr	x8
100e31470:     	mov	x1, x19
100e31474:     	mov	x23, #0x0               ; =0
100e31478:     	mov	x25, #0x0               ; =0
100e3147c:     	mov	x15, #0x0               ; =0
100e31480:     	mov	x16, #0x0               ; =0
100e31484:     	mov	x24, #0x0               ; =0
100e31488:     	mov	x14, #0x0               ; =0
100e3148c:     	mov	x13, #0x0               ; =0
100e31490:     	mov	x12, #0x0               ; =0
100e31494:     	mov	x11, #0x0               ; =0
100e31498:     	mov	x10, #0x0               ; =0
100e3149c:     	ldur	q0, [x29, #-0x100]
100e314a0:     	stur	q0, [x29, #-0xc0]
100e314a4:     	ldur	x8, [x29, #-0xf0]
100e314a8:     	stur	x8, [x29, #-0xb0]
100e314ac:     	ldr	x9, [sp, #0xb8]
100e314b0:     	b	0x100e2fb70 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2d0>
100e314b4:     	ldr	q0, [x21, #0x60]
100e314b8:     	stur	q0, [x29, #-0xc0]
100e314bc:     	ldr	x8, [x21, #0x70]
100e314c0:     	stur	x8, [x29, #-0xb0]
100e314c4:     	stp	xzr, xzr, [x21, #0x68]
100e314c8:     	str	xzr, [x21, #0x60]
100e314cc:     	ldr	x8, [x19]
100e314d0:     	subs	x8, x8, #0x1
100e314d4:     	str	x8, [x19]
100e314d8:     	b.ne	0x100e314ec <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1c4c>
100e314dc:     	ldr	x8, [x19, #0x8]
100e314e0:     	ldr	x8, [x8, #0x30]
100e314e4:     	mov	x0, x19
100e314e8:     	blr	x8
100e314ec:     	mov	x23, #0x0               ; =0
100e314f0:     	mov	x25, #0x0               ; =0
100e314f4:     	mov	x15, #0x0               ; =0
100e314f8:     	mov	x16, #0x0               ; =0
100e314fc:     	mov	x24, #0x0               ; =0
100e31500:     	mov	x14, #0x0               ; =0
100e31504:     	mov	x13, #0x0               ; =0
100e31508:     	mov	x12, #0x0               ; =0
100e3150c:     	mov	w1, #0xc4               ; =196
100e31510:     	ldp	x9, x20, [sp, #0xb8]
100e31514:     	mov	x10, x28
100e31518:     	ldr	x11, [sp, #0xb0]
100e3151c:     	b	0x100e2fb70 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2d0>
100e31520:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e31524:     	ldr	x2, [x8, #0xf38]
100e31528:     	sub	x1, x29, #0xc0
100e3152c:     	mov	x0, x21
100e31530:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e31534:     	b	0x100e302ac <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xa0c>
100e31538:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e3153c:     	ldr	x2, [x8, #0x1a0]
100e31540:     	sub	x1, x29, #0xc0
100e31544:     	mov	x0, x21
100e31548:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e3154c:     	b	0x100e303b8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xb18>
100e31550:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e31554:     	ldr	x2, [x8, #0xf38]
100e31558:     	sub	x1, x29, #0xc0
100e3155c:     	mov	x0, x21
100e31560:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e31564:     	mov	w1, #0xb9               ; =185
100e31568:     	b	0x100e30aa0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1200>
100e3156c:     	ldr	q0, [x21, #0x60]
100e31570:     	stur	q0, [x29, #-0xc0]
100e31574:     	ldr	x8, [x21, #0x70]
100e31578:     	stur	x8, [x29, #-0xb0]
100e3157c:     	stp	xzr, xzr, [x21, #0x68]
100e31580:     	str	xzr, [x21, #0x60]
100e31584:     	ldr	x8, [x19]
100e31588:     	subs	x8, x8, #0x1
100e3158c:     	str	x8, [x19]
100e31590:     	b.ne	0x100e315a4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1d04>
100e31594:     	ldr	x8, [x19, #0x8]
100e31598:     	ldr	x8, [x8, #0x30]
100e3159c:     	mov	x0, x19
100e315a0:     	blr	x8
100e315a4:     	mov	x23, #0x0               ; =0
100e315a8:     	mov	x25, #0x0               ; =0
100e315ac:     	mov	x15, #0x0               ; =0
100e315b0:     	mov	x16, #0x0               ; =0
100e315b4:     	mov	x24, #0x0               ; =0
100e315b8:     	mov	x14, #0x0               ; =0
100e315bc:     	mov	x13, #0x0               ; =0
100e315c0:     	mov	w1, #0xc5               ; =197
100e315c4:     	ldp	x9, x20, [sp, #0xb8]
100e315c8:     	mov	x10, x28
100e315cc:     	ldp	x12, x11, [sp, #0xa8]
100e315d0:     	b	0x100e2fb70 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2d0>
100e315d4:     	ldr	x9, [sp, #0xc8]
100e315d8:     	ldr	q0, [x9, #0x60]
100e315dc:     	stur	q0, [x29, #-0xc0]
100e315e0:     	ldr	x8, [x9, #0x70]
100e315e4:     	stur	x8, [x29, #-0xb0]
100e315e8:     	stp	xzr, xzr, [x9, #0x68]
100e315ec:     	str	xzr, [x9, #0x60]
100e315f0:     	ldr	x8, [x19]
100e315f4:     	subs	x8, x8, #0x1
100e315f8:     	str	x8, [x19]
100e315fc:     	b.ne	0x100e31610 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1d70>
100e31600:     	ldr	x8, [x19, #0x8]
100e31604:     	ldr	x8, [x8, #0x30]
100e31608:     	mov	x0, x19
100e3160c:     	blr	x8
100e31610:     	mov	x23, #0x0               ; =0
100e31614:     	mov	x25, #0x0               ; =0
100e31618:     	mov	x15, #0x0               ; =0
100e3161c:     	mov	x16, #0x0               ; =0
100e31620:     	mov	x24, #0x0               ; =0
100e31624:     	mov	x14, #0x0               ; =0
100e31628:     	mov	w1, #0xc7               ; =199
100e3162c:     	b	0x100e316c8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1e28>
100e31630:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e31634:     	ldr	x2, [x8, #0x1a0]
100e31638:     	sub	x1, x29, #0xc0
100e3163c:     	mov	x0, x21
100e31640:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e31644:     	b	0x100e309b8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1118>
100e31648:     	mov	w1, #0xba               ; =186
100e3164c:     	b	0x100e30980 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x10e0>
100e31650:     	ldr	x9, [sp, #0xc8]
100e31654:     	ldr	q0, [x9, #0x60]
100e31658:     	stur	q0, [x29, #-0xc0]
100e3165c:     	ldr	x8, [x9, #0x70]
100e31660:     	stur	x8, [x29, #-0xb0]
100e31664:     	stp	xzr, xzr, [x9, #0x68]
100e31668:     	str	xzr, [x9, #0x60]
100e3166c:     	ldr	x8, [x21]
100e31670:     	subs	x8, x8, #0x1
100e31674:     	str	x8, [x21]
100e31678:     	b.ne	0x100e3168c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1dec>
100e3167c:     	ldr	x8, [x21, #0x8]
100e31680:     	ldr	x8, [x8, #0x30]
100e31684:     	mov	x0, x21
100e31688:     	blr	x8
100e3168c:     	ldr	x8, [x19]
100e31690:     	subs	x8, x8, #0x1
100e31694:     	str	x8, [x19]
100e31698:     	b.ne	0x100e316ac <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1e0c>
100e3169c:     	ldr	x8, [x19, #0x8]
100e316a0:     	ldr	x8, [x8, #0x30]
100e316a4:     	mov	x0, x19
100e316a8:     	blr	x8
100e316ac:     	mov	x23, #0x0               ; =0
100e316b0:     	mov	x25, #0x0               ; =0
100e316b4:     	mov	x15, #0x0               ; =0
100e316b8:     	mov	x16, #0x0               ; =0
100e316bc:     	mov	x24, #0x0               ; =0
100e316c0:     	mov	x14, #0x0               ; =0
100e316c4:     	mov	w1, #0xc8               ; =200
100e316c8:     	ldp	x9, x20, [sp, #0xb8]
100e316cc:     	mov	x10, x28
100e316d0:     	ldp	x12, x11, [sp, #0xa8]
100e316d4:     	ldr	x13, [sp, #0x88]
100e316d8:     	b	0x100e2fb70 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2d0>
100e316dc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e316e0:     	ldr	x2, [x8, #0xf38]
100e316e4:     	sub	x1, x29, #0xc0
100e316e8:     	mov	x0, x21
100e316ec:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e316f0:     	b	0x100e30a54 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x11b4>
100e316f4:     	mov	w1, #0xb6               ; =182
100e316f8:     	ldur	x8, [x29, #-0xb0]
100e316fc:     	cbnz	x8, 0x100e305ac <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xd0c>
100e31700:     	b	0x100e305c0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0xd20>
100e31704:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100e31708:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e3170c:     	ldr	x2, [x8, #0x1d8]
100e31710:     	sub	x1, x29, #0xc0
100e31714:     	mov	x0, x21
100e31718:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e3171c:     	b	0x100e312b8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1a18>
100e31720:     	mov	x19, x0
100e31724:     	bl	0x1024c22e4 <_MAKE_ITERATOR>
100e31728:     	str	x0, [sp, #0x78]
100e3172c:     	ldr	x8, [x19]
100e31730:     	subs	x8, x8, #0x1
100e31734:     	str	x8, [x19]
100e31738:     	b.ne	0x100e3174c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1eac>
100e3173c:     	ldr	x8, [x19, #0x8]
100e31740:     	ldr	x8, [x8, #0x30]
100e31744:     	mov	x0, x19
100e31748:     	blr	x8
100e3174c:     	ldr	x8, [sp, #0x78]
100e31750:     	cbz	x8, 0x100e31034 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1794>
100e31754:     	str	xzr, [sp, #0x98]
100e31758:     	mov	x25, #0x0               ; =0
100e3175c:     	mov	x19, #0x0               ; =0
100e31760:     	mov	x26, #0x0               ; =0
100e31764:     	ldr	x8, [sp, #0x78]
100e31768:     	ldr	x8, [x8, #0x8]
100e3176c:     	ldr	x8, [x8, #0xe0]
100e31770:     	cbz	x8, 0x100e3209c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x27fc>
100e31774:     	ldr	x0, [sp, #0x78]
100e31778:     	blr	x8
100e3177c:     	cbz	x0, 0x100e320ac <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x280c>
100e31780:     	mov	x20, x0
100e31784:     	cbz	x26, 0x100e317d8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1f38>
100e31788:     	ldr	x8, [x26]
100e3178c:     	subs	x8, x8, #0x1
100e31790:     	str	x8, [x26]
100e31794:     	b.ne	0x100e317a8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1f08>
100e31798:     	mov	x0, x26
100e3179c:     	ldr	x8, [x26, #0x8]
100e317a0:     	ldr	x8, [x8, #0x30]
100e317a4:     	blr	x8
100e317a8:     	ldr	x8, [x20]
100e317ac:     	add	x8, x8, #0x1
100e317b0:     	str	x8, [x20]
100e317b4:     	ldr	x8, [x26]
100e317b8:     	subs	x8, x8, #0x1
100e317bc:     	str	x8, [x26]
100e317c0:     	b.ne	0x100e317e4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1f44>
100e317c4:     	mov	x0, x26
100e317c8:     	ldr	x8, [x26, #0x8]
100e317cc:     	ldr	x8, [x8, #0x30]
100e317d0:     	blr	x8
100e317d4:     	b	0x100e317e4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1f44>
100e317d8:     	ldr	x8, [x20]
100e317dc:     	add	x8, x8, #0x1
100e317e0:     	str	x8, [x20]
100e317e4:     	ldr	x0, [sp, #0xc8]
100e317e8:     	mov	x1, #0x0                ; =0
100e317ec:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e317f0:     	str	x0, [sp, #0x80]
100e317f4:     	cbz	x19, 0x100e31818 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1f78>
100e317f8:     	ldr	x8, [x19]
100e317fc:     	subs	x8, x8, #0x1
100e31800:     	str	x8, [x19]
100e31804:     	b.ne	0x100e31818 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1f78>
100e31808:     	mov	x0, x19
100e3180c:     	ldr	x8, [x19, #0x8]
100e31810:     	ldr	x8, [x8, #0x30]
100e31814:     	blr	x8
100e31818:     	mov	w8, #0xcd               ; =205
100e3181c:     	str	w8, [x22, #0x28]
100e31820:     	ldr	x2, [x27, #0x2b8]
100e31824:     	ldr	x0, [sp, #0xc8]
100e31828:     	mov	x1, x20
100e3182c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e31830:     	cbz	x0, 0x100e31c18 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2378>
100e31834:     	mov	x19, x0
100e31838:     	bl	0x1024c22e4 <_MAKE_ITERATOR>
100e3183c:     	mov	x23, x0
100e31840:     	ldr	x8, [x19]
100e31844:     	subs	x8, x8, #0x1
100e31848:     	str	x8, [x19]
100e3184c:     	b.ne	0x100e31860 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1fc0>
100e31850:     	ldr	x8, [x19, #0x8]
100e31854:     	ldr	x8, [x8, #0x30]
100e31858:     	mov	x0, x19
100e3185c:     	blr	x8
100e31860:     	cbz	x23, 0x100e31c18 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2378>
100e31864:     	mov	x19, #0x0               ; =0
100e31868:     	b	0x100e31884 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1fe4>
100e3186c:     	ldr	x0, [sp, #0x80]
100e31870:     	bl	0x102411a30 <_LIST_APPEND0>
100e31874:     	ldr	x0, [sp, #0xc8]
100e31878:     	bl	0x100e2d120 <_CONSIDER_THREADING>
100e3187c:     	mov	x25, x19
100e31880:     	tbz	w0, #0x0, 0x100e31c94 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x23f4>
100e31884:     	mov	x26, x19
100e31888:     	ldr	x8, [x23, #0x8]
100e3188c:     	ldr	x8, [x8, #0xe0]
100e31890:     	cbz	x8, 0x100e31ab4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2214>
100e31894:     	mov	x0, x23
100e31898:     	blr	x8
100e3189c:     	cbz	x0, 0x100e31ac4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2224>
100e318a0:     	mov	x19, x0
100e318a4:     	cbz	x26, 0x100e318c8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2028>
100e318a8:     	ldr	x8, [x26]
100e318ac:     	subs	x8, x8, #0x1
100e318b0:     	str	x8, [x26]
100e318b4:     	b.ne	0x100e318c8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2028>
100e318b8:     	ldr	x8, [x26, #0x8]
100e318bc:     	ldr	x8, [x8, #0x30]
100e318c0:     	mov	x0, x26
100e318c4:     	blr	x8
100e318c8:     	ldr	x8, [x19]
100e318cc:     	add	x8, x8, #0x1
100e318d0:     	str	x8, [x19]
100e318d4:     	cbz	x25, 0x100e318f8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2058>
100e318d8:     	ldr	x8, [x25]
100e318dc:     	subs	x8, x8, #0x1
100e318e0:     	str	x8, [x25]
100e318e4:     	b.ne	0x100e318f8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2058>
100e318e8:     	mov	x0, x25
100e318ec:     	ldr	x8, [x25, #0x8]
100e318f0:     	ldr	x8, [x8, #0x30]
100e318f4:     	blr	x8
100e318f8:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e318fc:     	ldr	x2, [x8, #0x238]
100e31900:     	ldr	x0, [sp, #0xc8]
100e31904:     	mov	x1, x19
100e31908:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e3190c:     	cbz	x0, 0x100e31c4c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x23ac>
100e31910:     	mov	x25, x0
100e31914:     	ldr	x1, [sp, #0xa8]
100e31918:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100e3191c:     	mov	x26, x0
100e31920:     	ldr	x8, [x25]
100e31924:     	subs	x8, x8, #0x1
100e31928:     	str	x8, [x25]
100e3192c:     	b.ne	0x100e31940 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x20a0>
100e31930:     	ldr	x8, [x25, #0x8]
100e31934:     	ldr	x8, [x8, #0x30]
100e31938:     	mov	x0, x25
100e3193c:     	blr	x8
100e31940:     	cmp	w26, #0x1
100e31944:     	b.eq	0x100e31954 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x20b4>
100e31948:     	cmn	w26, #0x1
100e3194c:     	b.ne	0x100e319d4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2134>
100e31950:     	b	0x100e31c4c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x23ac>
100e31954:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e31958:     	ldr	x2, [x8, #0x240]
100e3195c:     	ldr	x0, [sp, #0xc8]
100e31960:     	mov	x1, x19
100e31964:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e31968:     	cbz	x0, 0x100e31c4c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x23ac>
100e3196c:     	mov	x25, x0
100e31970:     	bl	0x100e250c0 <_CHECK_IF_TRUE>
100e31974:     	cmn	w0, #0x1
100e31978:     	b.eq	0x100e31cb8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2418>
100e3197c:     	mov	x26, x0
100e31980:     	ldr	x8, [x25]
100e31984:     	subs	x8, x8, #0x1
100e31988:     	str	x8, [x25]
100e3198c:     	b.ne	0x100e319a0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2100>
100e31990:     	ldr	x8, [x25, #0x8]
100e31994:     	ldr	x8, [x8, #0x30]
100e31998:     	mov	x0, x25
100e3199c:     	blr	x8
100e319a0:     	cbz	w26, 0x100e319d4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2134>
100e319a4:     	ldr	x8, [sp, #0x80]
100e319a8:     	cbz	x8, 0x100e31d70 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x24d0>
100e319ac:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e319b0:     	ldr	x2, [x8, #0x240]
100e319b4:     	ldr	x0, [sp, #0xc8]
100e319b8:     	mov	x1, x19
100e319bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e319c0:     	cbz	x0, 0x100e31dd0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2530>
100e319c4:     	mov	x1, x0
100e319c8:     	ldr	x0, [sp, #0x80]
100e319cc:     	bl	0x10241197c <_LIST_APPEND1>
100e319d0:     	b	0x100e31874 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1fd4>
100e319d4:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e319d8:     	ldr	x2, [x8, #0x238]
100e319dc:     	ldr	x0, [sp, #0xc8]
100e319e0:     	mov	x1, x19
100e319e4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e319e8:     	cbz	x0, 0x100e31c70 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x23d0>
100e319ec:     	mov	x25, x0
100e319f0:     	ldr	x1, [sp, #0x88]
100e319f4:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100e319f8:     	mov	x26, x0
100e319fc:     	ldr	x8, [x25]
100e31a00:     	subs	x8, x8, #0x1
100e31a04:     	str	x8, [x25]
100e31a08:     	b.ne	0x100e31a1c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x217c>
100e31a0c:     	ldr	x8, [x25, #0x8]
100e31a10:     	ldr	x8, [x8, #0x30]
100e31a14:     	mov	x0, x25
100e31a18:     	blr	x8
100e31a1c:     	cmp	w26, #0x1
100e31a20:     	b.eq	0x100e31a8c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x21ec>
100e31a24:     	cmn	w26, #0x1
100e31a28:     	b.eq	0x100e31c70 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x23d0>
100e31a2c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e31a30:     	ldr	x2, [x8, #0x238]
100e31a34:     	ldr	x0, [sp, #0xc8]
100e31a38:     	mov	x1, x19
100e31a3c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e31a40:     	cbz	x0, 0x100e31cec <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x244c>
100e31a44:     	mov	x25, x0
100e31a48:     	mov	x0, x21
100e31a4c:     	mov	x1, x25
100e31a50:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
100e31a54:     	mov	x26, x0
100e31a58:     	ldr	x8, [x25]
100e31a5c:     	subs	x8, x8, #0x1
100e31a60:     	str	x8, [x25]
100e31a64:     	b.ne	0x100e31a78 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x21d8>
100e31a68:     	ldr	x8, [x25, #0x8]
100e31a6c:     	ldr	x8, [x8, #0x30]
100e31a70:     	mov	x0, x25
100e31a74:     	blr	x8
100e31a78:     	cmp	w26, #0x1
100e31a7c:     	b.eq	0x100e31aa0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2200>
100e31a80:     	cmn	w26, #0x1
100e31a84:     	b.ne	0x100e31874 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1fd4>
100e31a88:     	b	0x100e31cec <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x244c>
100e31a8c:     	ldr	x8, [sp, #0x80]
100e31a90:     	cbz	x8, 0x100e31d10 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2470>
100e31a94:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e31a98:     	ldr	x1, [x8, #0x250]
100e31a9c:     	b	0x100e3186c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1fcc>
100e31aa0:     	ldr	x8, [sp, #0x80]
100e31aa4:     	cbz	x8, 0x100e31e0c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x256c>
100e31aa8:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e31aac:     	ldr	x1, [x8, #0x258]
100e31ab0:     	b	0x100e3186c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1fcc>
100e31ab4:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e31ab8:     	add	x0, x0, #0x9c7
100e31abc:     	mov	x1, x23
100e31ac0:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e31ac4:     	ldr	x0, [sp, #0xc8]
100e31ac8:     	bl	0x100e2c298 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e31acc:     	tbz	w0, #0x0, 0x100e31fa0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2700>
100e31ad0:     	cbz	x26, 0x100e31af4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2254>
100e31ad4:     	ldr	x8, [x26]
100e31ad8:     	subs	x8, x8, #0x1
100e31adc:     	str	x8, [x26]
100e31ae0:     	b.ne	0x100e31af4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2254>
100e31ae4:     	ldr	x8, [x26, #0x8]
100e31ae8:     	ldr	x8, [x8, #0x30]
100e31aec:     	mov	x0, x26
100e31af0:     	blr	x8
100e31af4:     	ldr	x8, [x23]
100e31af8:     	subs	x8, x8, #0x1
100e31afc:     	str	x8, [x23]
100e31b00:     	b.ne	0x100e31b14 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2274>
100e31b04:     	ldr	x8, [x23, #0x8]
100e31b08:     	ldr	x8, [x8, #0x30]
100e31b0c:     	mov	x0, x23
100e31b10:     	blr	x8
100e31b14:     	ldr	x8, [sp, #0x80]
100e31b18:     	cbz	x8, 0x100e31fdc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x273c>
100e31b1c:     	ldr	x1, [x27, #0x48]
100e31b20:     	ldr	x0, [sp, #0xc8]
100e31b24:     	ldr	x2, [sp, #0x80]
100e31b28:     	bl	0x10241624c <_UNICODE_JOIN>
100e31b2c:     	cbz	x0, 0x100e31f7c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x26dc>
100e31b30:     	mov	x19, x0
100e31b34:     	ldr	x0, [sp, #0xc8]
100e31b38:     	mov	x1, x19
100e31b3c:     	bl	0x10240a328 <_UNICODE_STRIP1>
100e31b40:     	mov	x23, x0
100e31b44:     	ldr	x8, [x19]
100e31b48:     	subs	x8, x8, #0x1
100e31b4c:     	str	x8, [x19]
100e31b50:     	b.ne	0x100e31b64 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x22c4>
100e31b54:     	ldr	x8, [x19, #0x8]
100e31b58:     	ldr	x8, [x8, #0x30]
100e31b5c:     	mov	x0, x19
100e31b60:     	blr	x8
100e31b64:     	cbz	x23, 0x100e31f7c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x26dc>
100e31b68:     	ldr	x8, [sp, #0x98]
100e31b6c:     	cbz	x8, 0x100e31b94 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x22f4>
100e31b70:     	ldr	x9, [sp, #0x98]
100e31b74:     	ldr	x8, [x9]
100e31b78:     	subs	x8, x8, #0x1
100e31b7c:     	str	x8, [x9]
100e31b80:     	b.ne	0x100e31b94 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x22f4>
100e31b84:     	ldr	x0, [sp, #0x98]
100e31b88:     	ldr	x8, [x0, #0x8]
100e31b8c:     	ldr	x8, [x8, #0x30]
100e31b90:     	blr	x8
100e31b94:     	mov	x0, x23
100e31b98:     	bl	0x100e250c0 <_CHECK_IF_TRUE>
100e31b9c:     	cmp	w0, #0x1
100e31ba0:     	b.ne	0x100e31bb4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2314>
100e31ba4:     	cbz	x24, 0x100e3203c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x279c>
100e31ba8:     	mov	x0, x24
100e31bac:     	mov	x1, x23
100e31bb0:     	bl	0x102411a30 <_LIST_APPEND0>
100e31bb4:     	ldr	x0, [sp, #0xc8]
100e31bb8:     	bl	0x100e2d120 <_CONSIDER_THREADING>
100e31bbc:     	str	x23, [sp, #0x98]
100e31bc0:     	ldr	x19, [sp, #0x80]
100e31bc4:     	mov	x26, x20
100e31bc8:     	tbnz	w0, #0x0, 0x100e31764 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1ec4>
100e31bcc:     	ldr	x9, [sp, #0xc8]
100e31bd0:     	ldr	q0, [x9, #0x60]
100e31bd4:     	stur	q0, [x29, #-0xc0]
100e31bd8:     	ldr	x8, [x9, #0x70]
100e31bdc:     	stur	x8, [x29, #-0xb0]
100e31be0:     	stp	xzr, xzr, [x9, #0x68]
100e31be4:     	str	xzr, [x9, #0x60]
100e31be8:     	mov	w27, #0xcb              ; =203
100e31bec:     	b	0x100e32094 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x27f4>
100e31bf0:     	mov	w1, #0xbe               ; =190
100e31bf4:     	ldur	x8, [x29, #-0xb0]
100e31bf8:     	cbnz	x8, 0x100e312e4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1a44>
100e31bfc:     	b	0x100e3142c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1b8c>
100e31c00:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e31c04:     	ldr	x2, [x8, #0xf38]
100e31c08:     	sub	x1, x29, #0xc0
100e31c0c:     	mov	x0, x21
100e31c10:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e31c14:     	b	0x100e313e0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x1b40>
100e31c18:     	ldr	x9, [sp, #0xc8]
100e31c1c:     	ldr	q0, [x9, #0x60]
100e31c20:     	stur	q0, [x29, #-0xc0]
100e31c24:     	ldr	x8, [x9, #0x70]
100e31c28:     	stp	xzr, xzr, [x9, #0x68]
100e31c2c:     	str	xzr, [x9, #0x60]
100e31c30:     	stur	x8, [x29, #-0xd0]
100e31c34:     	ldur	q0, [x29, #-0xc0]
100e31c38:     	stur	q0, [x29, #-0xe0]
100e31c3c:     	stp	xzr, xzr, [x29, #-0xb8]
100e31c40:     	stur	xzr, [x29, #-0xc0]
100e31c44:     	mov	w27, #0xcd              ; =205
100e31c48:     	b	0x100e31ef4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2654>
100e31c4c:     	ldr	x9, [sp, #0xc8]
100e31c50:     	ldr	q0, [x9, #0x60]
100e31c54:     	stur	q0, [x29, #-0xc0]
100e31c58:     	ldr	x8, [x9, #0x70]
100e31c5c:     	stur	x8, [x29, #-0xb0]
100e31c60:     	stp	xzr, xzr, [x9, #0x68]
100e31c64:     	str	xzr, [x9, #0x60]
100e31c68:     	mov	w27, #0xce              ; =206
100e31c6c:     	b	0x100e31e68 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x25c8>
100e31c70:     	ldr	x9, [sp, #0xc8]
100e31c74:     	ldr	q0, [x9, #0x60]
100e31c78:     	stur	q0, [x29, #-0xc0]
100e31c7c:     	ldr	x8, [x9, #0x70]
100e31c80:     	stur	x8, [x29, #-0xb0]
100e31c84:     	stp	xzr, xzr, [x9, #0x68]
100e31c88:     	str	xzr, [x9, #0x60]
100e31c8c:     	mov	w27, #0xd0              ; =208
100e31c90:     	b	0x100e31e68 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x25c8>
100e31c94:     	ldr	x9, [sp, #0xc8]
100e31c98:     	ldr	q0, [x9, #0x60]
100e31c9c:     	stur	q0, [x29, #-0xc0]
100e31ca0:     	ldr	x8, [x9, #0x70]
100e31ca4:     	stur	x8, [x29, #-0xb0]
100e31ca8:     	stp	xzr, xzr, [x9, #0x68]
100e31cac:     	str	xzr, [x9, #0x60]
100e31cb0:     	mov	w27, #0xcd              ; =205
100e31cb4:     	b	0x100e31e68 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x25c8>
100e31cb8:     	ldr	x9, [sp, #0xc8]
100e31cbc:     	ldr	q0, [x9, #0x60]
100e31cc0:     	stur	q0, [x29, #-0xc0]
100e31cc4:     	ldr	x8, [x9, #0x70]
100e31cc8:     	stur	x8, [x29, #-0xb0]
100e31ccc:     	stp	xzr, xzr, [x9, #0x68]
100e31cd0:     	str	xzr, [x9, #0x60]
100e31cd4:     	ldr	x8, [x25]
100e31cd8:     	subs	x8, x8, #0x1
100e31cdc:     	str	x8, [x25]
100e31ce0:     	b.eq	0x100e31df4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2554>
100e31ce4:     	mov	w27, #0xce              ; =206
100e31ce8:     	b	0x100e31e68 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x25c8>
100e31cec:     	ldr	x9, [sp, #0xc8]
100e31cf0:     	ldr	q0, [x9, #0x60]
100e31cf4:     	stur	q0, [x29, #-0xc0]
100e31cf8:     	ldr	x8, [x9, #0x70]
100e31cfc:     	stur	x8, [x29, #-0xb0]
100e31d00:     	stp	xzr, xzr, [x9, #0x68]
100e31d04:     	str	xzr, [x9, #0x60]
100e31d08:     	mov	w27, #0xd2              ; =210
100e31d0c:     	b	0x100e31e68 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x25c8>
100e31d10:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e31d14:     	ldr	x2, [x8, #0x248]
100e31d18:     	sub	x1, x29, #0xc0
100e31d1c:     	ldr	x0, [sp, #0xc8]
100e31d20:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e31d24:     	ldur	x8, [x29, #-0xc0]
100e31d28:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e31d2c:     	ldr	x9, [x9, #0x388]
100e31d30:     	cmp	x8, x9
100e31d34:     	b.eq	0x100e31d54 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x24b4>
100e31d38:     	cbz	x8, 0x100e31d54 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x24b4>
100e31d3c:     	sub	x8, x29, #0xc0
100e31d40:     	sub	x1, x29, #0xc0
100e31d44:     	orr	x2, x8, #0x8
100e31d48:     	add	x3, x8, #0x10
100e31d4c:     	ldr	x0, [sp, #0xc8]
100e31d50:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e31d54:     	ldur	x1, [x29, #-0xb8]
100e31d58:     	ldr	x8, [sp, #0xc8]
100e31d5c:     	ldr	x0, [x8, #0x140]
100e31d60:     	bl	0x100e26d6c <_CHAIN_EXCEPTION>
100e31d64:     	str	xzr, [sp, #0x80]
100e31d68:     	mov	w27, #0xd1              ; =209
100e31d6c:     	b	0x100e31e68 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x25c8>
100e31d70:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e31d74:     	ldr	x2, [x8, #0x248]
100e31d78:     	sub	x1, x29, #0xc0
100e31d7c:     	ldr	x0, [sp, #0xc8]
100e31d80:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e31d84:     	ldur	x8, [x29, #-0xc0]
100e31d88:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e31d8c:     	ldr	x9, [x9, #0x388]
100e31d90:     	cmp	x8, x9
100e31d94:     	b.eq	0x100e31db4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2514>
100e31d98:     	cbz	x8, 0x100e31db4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2514>
100e31d9c:     	sub	x8, x29, #0xc0
100e31da0:     	sub	x1, x29, #0xc0
100e31da4:     	orr	x2, x8, #0x8
100e31da8:     	add	x3, x8, #0x10
100e31dac:     	ldr	x0, [sp, #0xc8]
100e31db0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e31db4:     	ldur	x1, [x29, #-0xb8]
100e31db8:     	ldr	x8, [sp, #0xc8]
100e31dbc:     	ldr	x0, [x8, #0x140]
100e31dc0:     	bl	0x100e26d6c <_CHAIN_EXCEPTION>
100e31dc4:     	str	xzr, [sp, #0x80]
100e31dc8:     	mov	w27, #0xcf              ; =207
100e31dcc:     	b	0x100e31e68 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x25c8>
100e31dd0:     	ldr	x9, [sp, #0xc8]
100e31dd4:     	ldr	q0, [x9, #0x60]
100e31dd8:     	stur	q0, [x29, #-0xc0]
100e31ddc:     	ldr	x8, [x9, #0x70]
100e31de0:     	stur	x8, [x29, #-0xb0]
100e31de4:     	stp	xzr, xzr, [x9, #0x68]
100e31de8:     	str	xzr, [x9, #0x60]
100e31dec:     	mov	w27, #0xcf              ; =207
100e31df0:     	b	0x100e31e68 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x25c8>
100e31df4:     	ldr	x8, [x25, #0x8]
100e31df8:     	ldr	x8, [x8, #0x30]
100e31dfc:     	mov	x0, x25
100e31e00:     	blr	x8
100e31e04:     	mov	w27, #0xce              ; =206
100e31e08:     	b	0x100e31e68 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x25c8>
100e31e0c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e31e10:     	ldr	x2, [x8, #0x248]
100e31e14:     	sub	x1, x29, #0xc0
100e31e18:     	ldr	x0, [sp, #0xc8]
100e31e1c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e31e20:     	ldur	x8, [x29, #-0xc0]
100e31e24:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e31e28:     	ldr	x9, [x9, #0x388]
100e31e2c:     	cmp	x8, x9
100e31e30:     	b.eq	0x100e31e50 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x25b0>
100e31e34:     	cbz	x8, 0x100e31e50 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x25b0>
100e31e38:     	sub	x8, x29, #0xc0
100e31e3c:     	sub	x1, x29, #0xc0
100e31e40:     	orr	x2, x8, #0x8
100e31e44:     	add	x3, x8, #0x10
100e31e48:     	ldr	x0, [sp, #0xc8]
100e31e4c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e31e50:     	ldur	x1, [x29, #-0xb8]
100e31e54:     	ldr	x8, [sp, #0xc8]
100e31e58:     	ldr	x0, [x8, #0x140]
100e31e5c:     	bl	0x100e26d6c <_CHAIN_EXCEPTION>
100e31e60:     	str	xzr, [sp, #0x80]
100e31e64:     	mov	w27, #0xd3              ; =211
100e31e68:     	ldur	q0, [x29, #-0xc0]
100e31e6c:     	stur	q0, [x29, #-0xa0]
100e31e70:     	ldur	x8, [x29, #-0xb0]
100e31e74:     	stur	x8, [x29, #-0x90]
100e31e78:     	stp	xzr, xzr, [x29, #-0xb8]
100e31e7c:     	stur	xzr, [x29, #-0xc0]
100e31e80:     	mov	x26, x19
100e31e84:     	ldr	x8, [x26]
100e31e88:     	subs	x8, x8, #0x1
100e31e8c:     	str	x8, [x26]
100e31e90:     	b.ne	0x100e31ea4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2604>
100e31e94:     	ldr	x8, [x26, #0x8]
100e31e98:     	ldr	x8, [x8, #0x30]
100e31e9c:     	mov	x0, x26
100e31ea0:     	blr	x8
100e31ea4:     	mov	x25, x19
100e31ea8:     	ldr	x8, [x23]
100e31eac:     	subs	x8, x8, #0x1
100e31eb0:     	str	x8, [x23]
100e31eb4:     	b.ne	0x100e31ec8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2628>
100e31eb8:     	ldr	x8, [x23, #0x8]
100e31ebc:     	ldr	x8, [x8, #0x30]
100e31ec0:     	mov	x0, x23
100e31ec4:     	blr	x8
100e31ec8:     	ldur	q0, [x29, #-0xa0]
100e31ecc:     	stur	q0, [x29, #-0xc0]
100e31ed0:     	ldur	x8, [x29, #-0x90]
100e31ed4:     	stur	x8, [x29, #-0xb0]
100e31ed8:     	ldur	q0, [x29, #-0xc0]
100e31edc:     	stur	q0, [x29, #-0xe0]
100e31ee0:     	ldur	x8, [x29, #-0xb0]
100e31ee4:     	stur	x8, [x29, #-0xd0]
100e31ee8:     	stp	xzr, xzr, [x29, #-0xb8]
100e31eec:     	stur	xzr, [x29, #-0xc0]
100e31ef0:     	cbz	x20, 0x100e31f1c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x267c>
100e31ef4:     	ldr	x8, [x20]
100e31ef8:     	subs	x8, x8, #0x1
100e31efc:     	str	x8, [x20]
100e31f00:     	b.ne	0x100e31f14 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2674>
100e31f04:     	ldr	x8, [x20, #0x8]
100e31f08:     	ldr	x8, [x8, #0x30]
100e31f0c:     	mov	x0, x20
100e31f10:     	blr	x8
100e31f14:     	mov	x26, x20
100e31f18:     	b	0x100e31f20 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2680>
100e31f1c:     	mov	x26, #0x0               ; =0
100e31f20:     	ldp	x9, x19, [sp, #0x78]
100e31f24:     	ldr	x8, [x9]
100e31f28:     	subs	x8, x8, #0x1
100e31f2c:     	str	x8, [x9]
100e31f30:     	b.ne	0x100e31f44 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x26a4>
100e31f34:     	ldr	x0, [sp, #0x78]
100e31f38:     	ldr	x8, [x0, #0x8]
100e31f3c:     	ldr	x8, [x8, #0x30]
100e31f40:     	blr	x8
100e31f44:     	ldur	q0, [x29, #-0xe0]
100e31f48:     	stur	q0, [x29, #-0xc0]
100e31f4c:     	ldur	x8, [x29, #-0xd0]
100e31f50:     	stur	x8, [x29, #-0xb0]
100e31f54:     	ldp	x9, x20, [sp, #0xb8]
100e31f58:     	mov	x10, x28
100e31f5c:     	ldp	x12, x11, [sp, #0xa8]
100e31f60:     	ldr	x13, [sp, #0x88]
100e31f64:     	mov	x14, x21
100e31f68:     	ldr	x23, [sp, #0x98]
100e31f6c:     	mov	x15, x19
100e31f70:     	mov	x16, x26
100e31f74:     	mov	x1, x27
100e31f78:     	b	0x100e2fb70 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2d0>
100e31f7c:     	ldr	x9, [sp, #0xc8]
100e31f80:     	ldr	q0, [x9, #0x60]
100e31f84:     	stur	q0, [x29, #-0xc0]
100e31f88:     	ldr	x8, [x9, #0x70]
100e31f8c:     	stur	x8, [x29, #-0xb0]
100e31f90:     	stp	xzr, xzr, [x9, #0x68]
100e31f94:     	str	xzr, [x9, #0x60]
100e31f98:     	mov	w27, #0xd4              ; =212
100e31f9c:     	b	0x100e31ed8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2638>
100e31fa0:     	ldr	x9, [sp, #0xc8]
100e31fa4:     	ldr	q0, [x9, #0x60]
100e31fa8:     	stur	q0, [x29, #-0xc0]
100e31fac:     	ldr	x8, [x9, #0x70]
100e31fb0:     	stp	xzr, xzr, [x9, #0x68]
100e31fb4:     	str	xzr, [x9, #0x60]
100e31fb8:     	stur	x8, [x29, #-0x90]
100e31fbc:     	ldur	q0, [x29, #-0xc0]
100e31fc0:     	stur	q0, [x29, #-0xa0]
100e31fc4:     	stp	xzr, xzr, [x29, #-0xb8]
100e31fc8:     	stur	xzr, [x29, #-0xc0]
100e31fcc:     	mov	w27, #0xcd              ; =205
100e31fd0:     	mov	x19, x25
100e31fd4:     	cbnz	x26, 0x100e31e84 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x25e4>
100e31fd8:     	b	0x100e31ea8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2608>
100e31fdc:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e31fe0:     	ldr	x2, [x8, #0x248]
100e31fe4:     	sub	x1, x29, #0xc0
100e31fe8:     	ldr	x0, [sp, #0xc8]
100e31fec:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e31ff0:     	ldur	x8, [x29, #-0xc0]
100e31ff4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e31ff8:     	ldr	x9, [x9, #0x388]
100e31ffc:     	cmp	x8, x9
100e32000:     	b.eq	0x100e32020 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2780>
100e32004:     	cbz	x8, 0x100e32020 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2780>
100e32008:     	sub	x8, x29, #0xc0
100e3200c:     	sub	x1, x29, #0xc0
100e32010:     	orr	x2, x8, #0x8
100e32014:     	add	x3, x8, #0x10
100e32018:     	ldr	x0, [sp, #0xc8]
100e3201c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e32020:     	ldur	x1, [x29, #-0xb8]
100e32024:     	ldr	x8, [sp, #0xc8]
100e32028:     	ldr	x0, [x8, #0x140]
100e3202c:     	bl	0x100e26d6c <_CHAIN_EXCEPTION>
100e32030:     	str	xzr, [sp, #0x80]
100e32034:     	mov	w27, #0xd4              ; =212
100e32038:     	b	0x100e31ed8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2638>
100e3203c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e32040:     	ldr	x2, [x8, #0x260]
100e32044:     	sub	x1, x29, #0xc0
100e32048:     	ldr	x0, [sp, #0xc8]
100e3204c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e32050:     	ldur	x8, [x29, #-0xc0]
100e32054:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e32058:     	ldr	x9, [x9, #0x388]
100e3205c:     	cmp	x8, x9
100e32060:     	b.eq	0x100e32080 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x27e0>
100e32064:     	cbz	x8, 0x100e32080 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x27e0>
100e32068:     	sub	x8, x29, #0xc0
100e3206c:     	sub	x1, x29, #0xc0
100e32070:     	orr	x2, x8, #0x8
100e32074:     	add	x3, x8, #0x10
100e32078:     	ldr	x0, [sp, #0xc8]
100e3207c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e32080:     	ldur	x1, [x29, #-0xb8]
100e32084:     	ldr	x8, [sp, #0xc8]
100e32088:     	ldr	x0, [x8, #0x140]
100e3208c:     	bl	0x100e26d6c <_CHAIN_EXCEPTION>
100e32090:     	mov	w27, #0xd6              ; =214
100e32094:     	str	x23, [sp, #0x98]
100e32098:     	b	0x100e31ed8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2638>
100e3209c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e320a0:     	add	x0, x0, #0x9c7
100e320a4:     	ldr	x1, [sp, #0x78]
100e320a8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e320ac:     	ldr	x0, [sp, #0xc8]
100e320b0:     	bl	0x100e2c298 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e320b4:     	tbz	w0, #0x0, 0x100e321f0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2950>
100e320b8:     	cbz	x26, 0x100e320dc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x283c>
100e320bc:     	ldr	x8, [x26]
100e320c0:     	subs	x8, x8, #0x1
100e320c4:     	str	x8, [x26]
100e320c8:     	b.ne	0x100e320dc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x283c>
100e320cc:     	mov	x0, x26
100e320d0:     	ldr	x8, [x26, #0x8]
100e320d4:     	ldr	x8, [x8, #0x30]
100e320d8:     	blr	x8
100e320dc:     	ldr	x9, [sp, #0x78]
100e320e0:     	ldr	x8, [x9]
100e320e4:     	subs	x8, x8, #0x1
100e320e8:     	str	x8, [x9]
100e320ec:     	b.ne	0x100e32100 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2860>
100e320f0:     	ldr	x0, [sp, #0x78]
100e320f4:     	ldr	x8, [x0, #0x8]
100e320f8:     	ldr	x8, [x8, #0x30]
100e320fc:     	blr	x8
100e32100:     	cbz	x24, 0x100e3221c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x297c>
100e32104:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e32108:     	ldr	x1, [x8, #0x258]
100e3210c:     	ldr	x0, [sp, #0xc8]
100e32110:     	mov	x2, x24
100e32114:     	bl	0x10241624c <_UNICODE_JOIN>
100e32118:     	cbz	x0, 0x100e32278 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x29d8>
100e3211c:     	mov	x27, x0
100e32120:     	ldr	x20, [sp, #0xc8]
100e32124:     	mov	x0, x20
100e32128:     	mov	w1, #0x2                ; =2
100e3212c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e32130:     	mov	x22, x0
100e32134:     	str	x27, [x0, #0x18]
100e32138:     	mov	x0, x20
100e3213c:     	mov	x1, #0x0                ; =0
100e32140:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e32144:     	mov	x27, x22
100e32148:     	str	x0, [x22, #0x20]
100e3214c:     	ldr	x0, [x20, #0x38]
100e32150:     	bl	0x100e25660 <_popFrameStack>
100e32154:     	ldr	x9, [sp, #0xb8]
100e32158:     	ldr	x8, [x9]
100e3215c:     	subs	x8, x8, #0x1
100e32160:     	str	x8, [x9]
100e32164:     	b.eq	0x100e322bc <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2a1c>
100e32168:     	ldr	x9, [sp, #0xc0]
100e3216c:     	ldr	x8, [x9]
100e32170:     	subs	x8, x8, #0x1
100e32174:     	str	x8, [x9]
100e32178:     	b.eq	0x100e322e0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2a40>
100e3217c:     	ldr	x8, [x28]
100e32180:     	subs	x8, x8, #0x1
100e32184:     	str	x8, [x28]
100e32188:     	b.eq	0x100e32300 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2a60>
100e3218c:     	ldr	x9, [sp, #0xb0]
100e32190:     	ldr	x8, [x9]
100e32194:     	subs	x8, x8, #0x1
100e32198:     	str	x8, [x9]
100e3219c:     	b.eq	0x100e32324 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2a84>
100e321a0:     	ldr	x9, [sp, #0xa8]
100e321a4:     	ldr	x8, [x9]
100e321a8:     	subs	x8, x8, #0x1
100e321ac:     	str	x8, [x9]
100e321b0:     	b.eq	0x100e32348 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2aa8>
100e321b4:     	ldr	x9, [sp, #0x88]
100e321b8:     	ldr	x8, [x9]
100e321bc:     	subs	x8, x8, #0x1
100e321c0:     	str	x8, [x9]
100e321c4:     	b.eq	0x100e3236c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2acc>
100e321c8:     	ldr	x8, [x21]
100e321cc:     	subs	x8, x8, #0x1
100e321d0:     	str	x8, [x21]
100e321d4:     	b.eq	0x100e3238c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2aec>
100e321d8:     	ldr	x8, [x24]
100e321dc:     	subs	x8, x8, #0x1
100e321e0:     	str	x8, [x24]
100e321e4:     	b.eq	0x100e323ac <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2b0c>
100e321e8:     	cbnz	x26, 0x100e323c0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2b20>
100e321ec:     	b	0x100e323e0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2b40>
100e321f0:     	ldr	x9, [sp, #0xc8]
100e321f4:     	ldr	q0, [x9, #0x60]
100e321f8:     	stur	q0, [x29, #-0xc0]
100e321fc:     	ldr	x8, [x9, #0x70]
100e32200:     	stur	x8, [x29, #-0xb0]
100e32204:     	stp	xzr, xzr, [x9, #0x68]
100e32208:     	str	xzr, [x9, #0x60]
100e3220c:     	mov	w27, #0xcb              ; =203
100e32210:     	mov	x20, x26
100e32214:     	str	x19, [sp, #0x80]
100e32218:     	b	0x100e31ed8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2638>
100e3221c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e32220:     	ldr	x2, [x8, #0x260]
100e32224:     	sub	x1, x29, #0xc0
100e32228:     	ldr	x0, [sp, #0xc8]
100e3222c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e32230:     	ldur	x8, [x29, #-0xc0]
100e32234:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e32238:     	ldr	x9, [x9, #0x388]
100e3223c:     	cmp	x8, x9
100e32240:     	b.eq	0x100e32260 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x29c0>
100e32244:     	cbz	x8, 0x100e32260 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x29c0>
100e32248:     	sub	x8, x29, #0xc0
100e3224c:     	sub	x1, x29, #0xc0
100e32250:     	orr	x2, x8, #0x8
100e32254:     	add	x3, x8, #0x10
100e32258:     	ldr	x0, [sp, #0xc8]
100e3225c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e32260:     	ldur	x1, [x29, #-0xb8]
100e32264:     	ldr	x8, [sp, #0xc8]
100e32268:     	ldr	x0, [x8, #0x140]
100e3226c:     	bl	0x100e26d6c <_CHAIN_EXCEPTION>
100e32270:     	mov	x24, #0x0               ; =0
100e32274:     	b	0x100e32294 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x29f4>
100e32278:     	ldr	x9, [sp, #0xc8]
100e3227c:     	ldr	q0, [x9, #0x60]
100e32280:     	stur	q0, [x29, #-0xc0]
100e32284:     	ldr	x8, [x9, #0x70]
100e32288:     	stur	x8, [x29, #-0xb0]
100e3228c:     	stp	xzr, xzr, [x9, #0x68]
100e32290:     	str	xzr, [x9, #0x60]
100e32294:     	mov	w1, #0xd7               ; =215
100e32298:     	ldp	x9, x20, [sp, #0xb8]
100e3229c:     	mov	x10, x28
100e322a0:     	ldp	x12, x11, [sp, #0xa8]
100e322a4:     	ldr	x13, [sp, #0x88]
100e322a8:     	mov	x14, x21
100e322ac:     	ldr	x23, [sp, #0x98]
100e322b0:     	mov	x15, x19
100e322b4:     	mov	x16, x26
100e322b8:     	b	0x100e2fb70 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2d0>
100e322bc:     	ldr	x0, [sp, #0xb8]
100e322c0:     	ldr	x8, [x0, #0x8]
100e322c4:     	ldr	x8, [x8, #0x30]
100e322c8:     	blr	x8
100e322cc:     	ldr	x9, [sp, #0xc0]
100e322d0:     	ldr	x8, [x9]
100e322d4:     	subs	x8, x8, #0x1
100e322d8:     	str	x8, [x9]
100e322dc:     	b.ne	0x100e3217c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x28dc>
100e322e0:     	ldr	x0, [sp, #0xc0]
100e322e4:     	ldr	x8, [x0, #0x8]
100e322e8:     	ldr	x8, [x8, #0x30]
100e322ec:     	blr	x8
100e322f0:     	ldr	x8, [x28]
100e322f4:     	subs	x8, x8, #0x1
100e322f8:     	str	x8, [x28]
100e322fc:     	b.ne	0x100e3218c <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x28ec>
100e32300:     	ldr	x8, [x28, #0x8]
100e32304:     	ldr	x8, [x8, #0x30]
100e32308:     	mov	x0, x28
100e3230c:     	blr	x8
100e32310:     	ldr	x9, [sp, #0xb0]
100e32314:     	ldr	x8, [x9]
100e32318:     	subs	x8, x8, #0x1
100e3231c:     	str	x8, [x9]
100e32320:     	b.ne	0x100e321a0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2900>
100e32324:     	ldr	x0, [sp, #0xb0]
100e32328:     	ldr	x8, [x0, #0x8]
100e3232c:     	ldr	x8, [x8, #0x30]
100e32330:     	blr	x8
100e32334:     	ldr	x9, [sp, #0xa8]
100e32338:     	ldr	x8, [x9]
100e3233c:     	subs	x8, x8, #0x1
100e32340:     	str	x8, [x9]
100e32344:     	b.ne	0x100e321b4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2914>
100e32348:     	ldr	x0, [sp, #0xa8]
100e3234c:     	ldr	x8, [x0, #0x8]
100e32350:     	ldr	x8, [x8, #0x30]
100e32354:     	blr	x8
100e32358:     	ldr	x9, [sp, #0x88]
100e3235c:     	ldr	x8, [x9]
100e32360:     	subs	x8, x8, #0x1
100e32364:     	str	x8, [x9]
100e32368:     	b.ne	0x100e321c8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2928>
100e3236c:     	ldr	x0, [sp, #0x88]
100e32370:     	ldr	x8, [x0, #0x8]
100e32374:     	ldr	x8, [x8, #0x30]
100e32378:     	blr	x8
100e3237c:     	ldr	x8, [x21]
100e32380:     	subs	x8, x8, #0x1
100e32384:     	str	x8, [x21]
100e32388:     	b.ne	0x100e321d8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2938>
100e3238c:     	ldr	x8, [x21, #0x8]
100e32390:     	ldr	x8, [x8, #0x30]
100e32394:     	mov	x0, x21
100e32398:     	blr	x8
100e3239c:     	ldr	x8, [x24]
100e323a0:     	subs	x8, x8, #0x1
100e323a4:     	str	x8, [x24]
100e323a8:     	b.ne	0x100e321e8 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2948>
100e323ac:     	ldr	x8, [x24, #0x8]
100e323b0:     	ldr	x8, [x8, #0x30]
100e323b4:     	mov	x0, x24
100e323b8:     	blr	x8
100e323bc:     	cbz	x26, 0x100e323e0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2b40>
100e323c0:     	ldr	x8, [x26]
100e323c4:     	subs	x8, x8, #0x1
100e323c8:     	str	x8, [x26]
100e323cc:     	b.ne	0x100e323e0 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2b40>
100e323d0:     	mov	x0, x26
100e323d4:     	ldr	x8, [x26, #0x8]
100e323d8:     	ldr	x8, [x8, #0x30]
100e323dc:     	blr	x8
100e323e0:     	cbz	x19, 0x100e32404 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2b64>
100e323e4:     	ldr	x8, [x19]
100e323e8:     	subs	x8, x8, #0x1
100e323ec:     	str	x8, [x19]
100e323f0:     	b.ne	0x100e32404 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2b64>
100e323f4:     	mov	x0, x19
100e323f8:     	ldr	x8, [x19, #0x8]
100e323fc:     	ldr	x8, [x8, #0x30]
100e32400:     	blr	x8
100e32404:     	cbz	x25, 0x100e32428 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2b88>
100e32408:     	ldr	x8, [x25]
100e3240c:     	subs	x8, x8, #0x1
100e32410:     	str	x8, [x25]
100e32414:     	b.ne	0x100e32428 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2b88>
100e32418:     	mov	x0, x25
100e3241c:     	ldr	x8, [x25, #0x8]
100e32420:     	ldr	x8, [x8, #0x30]
100e32424:     	blr	x8
100e32428:     	ldr	x8, [sp, #0x98]
100e3242c:     	cbz	x8, 0x100e32454 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2bb4>
100e32430:     	ldr	x9, [sp, #0x98]
100e32434:     	ldr	x8, [x9]
100e32438:     	subs	x8, x8, #0x1
100e3243c:     	str	x8, [x9]
100e32440:     	b.ne	0x100e32454 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2bb4>
100e32444:     	ldr	x0, [sp, #0x98]
100e32448:     	ldr	x8, [x0, #0x8]
100e3244c:     	ldr	x8, [x8, #0x30]
100e32450:     	blr	x8
100e32454:     	ldr	x9, [sp, #0xa0]
100e32458:     	ldr	x8, [x9]
100e3245c:     	subs	x8, x8, #0x1
100e32460:     	str	x8, [x9]
100e32464:     	b.ne	0x100e32478 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x2bd8>
100e32468:     	ldr	x0, [sp, #0xa0]
100e3246c:     	ldr	x8, [x0, #0x8]
100e32470:     	ldr	x8, [x8, #0x30]
100e32474:     	blr	x8
100e32478:     	ldr	x20, [sp, #0x90]
100e3247c:     	ldr	x8, [x20]
100e32480:     	subs	x8, x8, #0x1
100e32484:     	str	x8, [x20]
100e32488:     	mov	x0, x27
100e3248c:     	b.ne	0x100e2ffc4 <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x724>
100e32490:     	b	0x100e2ffac <_impl_backend$services$story_document_route_service$$$function__13__extract_docx+0x70c>

0000000100e32774 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory>:
100e32774:     	sub	sp, sp, #0xf0
100e32778:     	stp	x26, x25, [sp, #0xa0]
100e3277c:     	stp	x24, x23, [sp, #0xb0]
100e32780:     	stp	x22, x21, [sp, #0xc0]
100e32784:     	stp	x20, x19, [sp, #0xd0]
100e32788:     	stp	x29, x30, [sp, #0xe0]
100e3278c:     	add	x29, sp, #0xe0
100e32790:     	mov	x20, x0
100e32794:     	ldr	x19, [x2]
100e32798:     	stp	xzr, xzr, [x29, #-0x60]
100e3279c:     	stur	xzr, [x29, #-0x50]
100e327a0:     	adrp	x23, 0x102622000 <__MergedGlobals.111+0x168>
100e327a4:     	ldr	x21, [x23, #0xe58]
100e327a8:     	cbz	x21, 0x100e327e8 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x74>
100e327ac:     	ldr	x8, [x21]
100e327b0:     	cmp	x8, #0x2
100e327b4:     	b.lt	0x100e327c4 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x50>
100e327b8:     	sub	x8, x8, #0x1
100e327bc:     	str	x8, [x21]
100e327c0:     	b	0x100e327e8 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x74>
100e327c4:     	ldr	x9, [x21, #0x10]
100e327c8:     	cbz	x9, 0x100e32810 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x9c>
100e327cc:     	subs	x8, x8, #0x1
100e327d0:     	str	x8, [x21]
100e327d4:     	b.ne	0x100e327e8 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x74>
100e327d8:     	ldr	x8, [x21, #0x8]
100e327dc:     	ldr	x8, [x8, #0x30]
100e327e0:     	mov	x0, x21
100e327e4:     	blr	x8
100e327e8:     	adrp	x22, 0x102622000 <__MergedGlobals.111+0x168>
100e327ec:     	add	x22, x22, #0xd48
100e327f0:     	ldr	x1, [x22]
100e327f4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e327f8:     	ldr	x2, [x8, #0xde0]
100e327fc:     	mov	x0, x20
100e32800:     	mov	w3, #0x18               ; =24
100e32804:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e32808:     	mov	x21, x0
100e3280c:     	str	x0, [x22, #0x110]
100e32810:     	ldr	x9, [x20, #0x38]
100e32814:     	add	x10, x21, #0x58
100e32818:     	ldr	x8, [x9, #0x8]
100e3281c:     	str	x8, [x21, #0x88]
100e32820:     	str	x10, [x9, #0x8]
100e32824:     	cbz	x8, 0x100e32870 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0xfc>
100e32828:     	ldrb	w9, [x8, #0x45]
100e3282c:     	cmp	w9, #0x1
100e32830:     	b.eq	0x100e32850 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0xdc>
100e32834:     	ldr	x9, [x8, #0x38]
100e32838:     	ldr	x10, [x8, #0x20]
100e3283c:     	ldrsw	x11, [x10, #0xa8]
100e32840:     	add	x10, x10, x11, lsl #1
100e32844:     	add	x10, x10, #0xb8
100e32848:     	cmp	x9, x10
100e3284c:     	b.lo	0x100e32870 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0xfc>
100e32850:     	ldr	x9, [x21, #0x80]
100e32854:     	cbz	x9, 0x100e32870 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0xfc>
100e32858:     	ldr	x8, [x8, #0x28]
100e3285c:     	str	x8, [x9, #0x10]
100e32860:     	cbz	x8, 0x100e32870 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0xfc>
100e32864:     	ldr	x9, [x8]
100e32868:     	add	x9, x9, #0x1
100e3286c:     	str	x9, [x8]
100e32870:     	str	wzr, [x21, #0x40]
100e32874:     	ldr	x8, [x21]
100e32878:     	add	x8, x8, #0x1
100e3287c:     	str	x8, [x21]
100e32880:     	adrp	x24, 0x102622000 <__MergedGlobals.111+0x168>
100e32884:     	ldr	x2, [x24, #0xed8]
100e32888:     	mov	x0, x20
100e3288c:     	mov	x1, x19
100e32890:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e32894:     	cbz	x0, 0x100e32970 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x1fc>
100e32898:     	ldr	x8, [x0]
100e3289c:     	subs	x8, x8, #0x1
100e328a0:     	str	x8, [x0]
100e328a4:     	b.eq	0x100e329c0 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x24c>
100e328a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e328ac:     	ldr	x8, [x8, #0x388]
100e328b0:     	cmp	x0, x8
100e328b4:     	b.eq	0x100e329e0 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x26c>
100e328b8:     	ldr	x2, [x24, #0xed8]
100e328bc:     	mov	x0, x20
100e328c0:     	mov	x1, x19
100e328c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e328c8:     	cbz	x0, 0x100e32af8 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x384>
100e328cc:     	ldr	x8, [x20, #0x38]
100e328d0:     	ldr	x9, [x8, #0x8]
100e328d4:     	ldp	x20, x9, [x9, #0x28]
100e328d8:     	str	x9, [x8, #0x8]
100e328dc:     	mov	w8, #-0x1               ; =-1
100e328e0:     	str	w8, [x20, #0x40]
100e328e4:     	ldr	x8, [x20, #0x10]
100e328e8:     	cbz	x8, 0x100e32918 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x1a4>
100e328ec:     	str	xzr, [x20, #0x10]
100e328f0:     	ldr	x9, [x8]
100e328f4:     	subs	x9, x9, #0x1
100e328f8:     	str	x9, [x8]
100e328fc:     	b.ne	0x100e32918 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x1a4>
100e32900:     	ldr	x9, [x8, #0x8]
100e32904:     	ldr	x9, [x9, #0x30]
100e32908:     	mov	x21, x0
100e3290c:     	mov	x0, x8
100e32910:     	blr	x9
100e32914:     	mov	x0, x21
100e32918:     	ldr	x8, [x20]
100e3291c:     	subs	x8, x8, #0x1
100e32920:     	str	x8, [x20]
100e32924:     	b.ne	0x100e32940 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x1cc>
100e32928:     	ldr	x8, [x20, #0x8]
100e3292c:     	ldr	x8, [x8, #0x30]
100e32930:     	mov	x21, x0
100e32934:     	mov	x0, x20
100e32938:     	blr	x8
100e3293c:     	mov	x0, x21
100e32940:     	str	xzr, [x20, #0x88]
100e32944:     	ldr	x8, [x19]
100e32948:     	subs	x8, x8, #0x1
100e3294c:     	str	x8, [x19]
100e32950:     	b.ne	0x100e32c74 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x500>
100e32954:     	ldr	x8, [x19, #0x8]
100e32958:     	ldr	x8, [x8, #0x30]
100e3295c:     	mov	x20, x0
100e32960:     	mov	x0, x19
100e32964:     	blr	x8
100e32968:     	mov	x0, x20
100e3296c:     	b	0x100e32c74 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x500>
100e32970:     	ldr	q0, [x20, #0x60]
100e32974:     	stur	q0, [x29, #-0x60]
100e32978:     	ldr	x22, [x20, #0x70]
100e3297c:     	stur	x22, [x29, #-0x50]
100e32980:     	stp	xzr, xzr, [x20, #0x68]
100e32984:     	str	xzr, [x20, #0x60]
100e32988:     	mov	w1, #0xda               ; =218
100e3298c:     	cbz	x22, 0x100e32b18 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x3a4>
100e32990:     	ldr	x8, [x22, #0x18]
100e32994:     	cmp	x8, x21
100e32998:     	b.eq	0x100e32b54 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x3e0>
100e3299c:     	mov	x0, x21
100e329a0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e329a4:     	str	x22, [x0, #0x10]
100e329a8:     	ldr	x8, [x22]
100e329ac:     	add	x8, x8, #0x1
100e329b0:     	str	x8, [x22]
100e329b4:     	ldur	x8, [x29, #-0x50]
100e329b8:     	cbnz	x8, 0x100e32b28 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x3b4>
100e329bc:     	b	0x100e32b50 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x3dc>
100e329c0:     	ldr	x8, [x0, #0x8]
100e329c4:     	ldr	x8, [x8, #0x30]
100e329c8:     	mov	x22, x0
100e329cc:     	blr	x8
100e329d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e329d4:     	ldr	x8, [x8, #0x388]
100e329d8:     	cmp	x22, x8
100e329dc:     	b.ne	0x100e328b8 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x144>
100e329e0:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e329e4:     	add	x8, x8, #0x268
100e329e8:     	adrp	x24, 0x1025d1000 <_global_constants+0x88>
100e329ec:     	ldr	x2, [x24, #0xde8]
100e329f0:     	ldp	x1, x4, [x8]
100e329f4:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e329f8:     	add	x25, x25, #0xf78
100e329fc:     	ldr	x5, [x25, #0x10]
100e32a00:     	mov	w8, #0xdd               ; =221
100e32a04:     	str	w8, [x21, #0x28]
100e32a08:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e32a0c:     	ldr	x3, [x3, #0x388]
100e32a10:     	mov	x0, x20
100e32a14:     	bl	0x102410ab0 <_IMPORT_MODULE5>
100e32a18:     	cbz	x0, 0x100e32ce4 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x570>
100e32a1c:     	mov	x22, x0
100e32a20:     	ldr	x0, [x0, #0x8]
100e32a24:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e32a28:     	ldr	x8, [x8, #0x260]
100e32a2c:     	adrp	x26, 0x102623000 <__MergedGlobals.114+0x330>
100e32a30:     	cmp	x0, x8
100e32a34:     	b.eq	0x100e32a48 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x2d4>
100e32a38:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e32a3c:     	ldr	x1, [x1, #0x260]
100e32a40:     	bl	0x102592e14 <dyld_stub_binder+0x102592e14>
100e32a44:     	cbz	w0, 0x100e32e20 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x6ac>
100e32a48:     	ldr	x2, [x24, #0xde8]
100e32a4c:     	ldr	x3, [x26, #0x278]
100e32a50:     	ldr	x4, [x25, #0x10]
100e32a54:     	mov	x0, x20
100e32a58:     	mov	x1, x22
100e32a5c:     	bl	0x10256e2bc <_IMPORT_NAME_OR_MODULE>
100e32a60:     	ldr	x8, [x22]
100e32a64:     	subs	x8, x8, #0x1
100e32a68:     	str	x8, [x22]
100e32a6c:     	b.ne	0x100e32a88 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x314>
100e32a70:     	ldr	x8, [x22, #0x8]
100e32a74:     	ldr	x8, [x8, #0x30]
100e32a78:     	mov	x24, x0
100e32a7c:     	mov	x0, x22
100e32a80:     	blr	x8
100e32a84:     	mov	x0, x24
100e32a88:     	cbz	x0, 0x100e32ce4 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x570>
100e32a8c:     	ldr	x8, [x20, #0x38]
100e32a90:     	ldr	x9, [x8, #0x8]
100e32a94:     	ldp	x20, x9, [x9, #0x28]
100e32a98:     	str	x9, [x8, #0x8]
100e32a9c:     	mov	w8, #-0x1               ; =-1
100e32aa0:     	str	w8, [x20, #0x40]
100e32aa4:     	ldr	x8, [x20, #0x10]
100e32aa8:     	cbz	x8, 0x100e32ad8 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x364>
100e32aac:     	str	xzr, [x20, #0x10]
100e32ab0:     	ldr	x9, [x8]
100e32ab4:     	subs	x9, x9, #0x1
100e32ab8:     	str	x9, [x8]
100e32abc:     	b.ne	0x100e32ad8 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x364>
100e32ac0:     	ldr	x9, [x8, #0x8]
100e32ac4:     	ldr	x9, [x9, #0x30]
100e32ac8:     	mov	x21, x0
100e32acc:     	mov	x0, x8
100e32ad0:     	blr	x9
100e32ad4:     	mov	x0, x21
100e32ad8:     	ldr	x8, [x20]
100e32adc:     	subs	x8, x8, #0x1
100e32ae0:     	str	x8, [x20]
100e32ae4:     	b.eq	0x100e32e44 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x6d0>
100e32ae8:     	str	xzr, [x20, #0x88]
100e32aec:     	ldr	x8, [x0]
100e32af0:     	cbnz	x8, 0x100e32944 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x1d0>
100e32af4:     	b	0x100e32e68 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x6f4>
100e32af8:     	ldr	q0, [x20, #0x60]
100e32afc:     	stur	q0, [x29, #-0x60]
100e32b00:     	ldr	x22, [x20, #0x70]
100e32b04:     	stur	x22, [x29, #-0x50]
100e32b08:     	stp	xzr, xzr, [x20, #0x68]
100e32b0c:     	str	xzr, [x20, #0x60]
100e32b10:     	mov	w1, #0xdb               ; =219
100e32b14:     	cbnz	x22, 0x100e32990 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x21c>
100e32b18:     	mov	x0, x21
100e32b1c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e32b20:     	ldur	x8, [x29, #-0x50]
100e32b24:     	cbz	x8, 0x100e32b50 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x3dc>
100e32b28:     	ldr	x9, [x8]
100e32b2c:     	subs	x9, x9, #0x1
100e32b30:     	str	x9, [x8]
100e32b34:     	b.ne	0x100e32b50 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x3dc>
100e32b38:     	ldr	x9, [x8, #0x8]
100e32b3c:     	ldr	x9, [x9, #0x30]
100e32b40:     	mov	x22, x0
100e32b44:     	mov	x0, x8
100e32b48:     	blr	x9
100e32b4c:     	mov	x0, x22
100e32b50:     	stur	x0, [x29, #-0x50]
100e32b54:     	stp	xzr, xzr, [sp, #0x8]
100e32b58:     	str	x19, [sp]
100e32b5c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e32b60:     	add	x1, x1, #0x97d
100e32b64:     	mov	x0, x21
100e32b68:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e32b6c:     	ldr	x0, [x23, #0xe58]
100e32b70:     	cmp	x21, x0
100e32b74:     	b.ne	0x100e32b98 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x424>
100e32b78:     	ldr	x8, [x0]
100e32b7c:     	subs	x8, x8, #0x1
100e32b80:     	str	x8, [x0]
100e32b84:     	b.ne	0x100e32b94 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x420>
100e32b88:     	ldr	x8, [x0, #0x8]
100e32b8c:     	ldr	x8, [x8, #0x30]
100e32b90:     	blr	x8
100e32b94:     	str	xzr, [x23, #0xe58]
100e32b98:     	ldr	x8, [x20, #0x38]
100e32b9c:     	ldr	x9, [x8, #0x8]
100e32ba0:     	ldp	x21, x9, [x9, #0x28]
100e32ba4:     	str	x9, [x8, #0x8]
100e32ba8:     	mov	w8, #-0x1               ; =-1
100e32bac:     	str	w8, [x21, #0x40]
100e32bb0:     	ldr	x0, [x21, #0x10]
100e32bb4:     	cbz	x0, 0x100e32bcc <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x458>
100e32bb8:     	str	xzr, [x21, #0x10]
100e32bbc:     	ldr	x8, [x0]
100e32bc0:     	subs	x8, x8, #0x1
100e32bc4:     	str	x8, [x0]
100e32bc8:     	b.eq	0x100e32c90 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x51c>
100e32bcc:     	ldr	x8, [x21]
100e32bd0:     	subs	x8, x8, #0x1
100e32bd4:     	str	x8, [x21]
100e32bd8:     	b.eq	0x100e32cac <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x538>
100e32bdc:     	str	xzr, [x21, #0x88]
100e32be0:     	ldr	x8, [x19]
100e32be4:     	subs	x8, x8, #0x1
100e32be8:     	str	x8, [x19]
100e32bec:     	b.eq	0x100e32cd0 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x55c>
100e32bf0:     	ldur	x8, [x29, #-0x50]
100e32bf4:     	ldp	x0, x21, [x20, #0x60]
100e32bf8:     	ldr	x19, [x20, #0x70]
100e32bfc:     	ldur	q0, [x29, #-0x60]
100e32c00:     	str	q0, [x20, #0x60]
100e32c04:     	str	x8, [x20, #0x70]
100e32c08:     	cbz	x0, 0x100e32c28 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x4b4>
100e32c0c:     	ldr	x8, [x0]
100e32c10:     	subs	x8, x8, #0x1
100e32c14:     	str	x8, [x0]
100e32c18:     	b.ne	0x100e32c28 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x4b4>
100e32c1c:     	ldr	x8, [x0, #0x8]
100e32c20:     	ldr	x8, [x8, #0x30]
100e32c24:     	blr	x8
100e32c28:     	cbz	x21, 0x100e32c4c <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x4d8>
100e32c2c:     	ldr	x8, [x21]
100e32c30:     	subs	x8, x8, #0x1
100e32c34:     	str	x8, [x21]
100e32c38:     	b.ne	0x100e32c4c <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x4d8>
100e32c3c:     	ldr	x8, [x21, #0x8]
100e32c40:     	ldr	x8, [x8, #0x30]
100e32c44:     	mov	x0, x21
100e32c48:     	blr	x8
100e32c4c:     	cbz	x19, 0x100e32c70 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x4fc>
100e32c50:     	ldr	x8, [x19]
100e32c54:     	subs	x8, x8, #0x1
100e32c58:     	str	x8, [x19]
100e32c5c:     	b.ne	0x100e32c70 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x4fc>
100e32c60:     	ldr	x8, [x19, #0x8]
100e32c64:     	ldr	x8, [x8, #0x30]
100e32c68:     	mov	x0, x19
100e32c6c:     	blr	x8
100e32c70:     	mov	x0, #0x0                ; =0
100e32c74:     	ldp	x29, x30, [sp, #0xe0]
100e32c78:     	ldp	x20, x19, [sp, #0xd0]
100e32c7c:     	ldp	x22, x21, [sp, #0xc0]
100e32c80:     	ldp	x24, x23, [sp, #0xb0]
100e32c84:     	ldp	x26, x25, [sp, #0xa0]
100e32c88:     	add	sp, sp, #0xf0
100e32c8c:     	ret
100e32c90:     	ldr	x8, [x0, #0x8]
100e32c94:     	ldr	x8, [x8, #0x30]
100e32c98:     	blr	x8
100e32c9c:     	ldr	x8, [x21]
100e32ca0:     	subs	x8, x8, #0x1
100e32ca4:     	str	x8, [x21]
100e32ca8:     	b.ne	0x100e32bdc <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x468>
100e32cac:     	ldr	x8, [x21, #0x8]
100e32cb0:     	ldr	x8, [x8, #0x30]
100e32cb4:     	mov	x0, x21
100e32cb8:     	blr	x8
100e32cbc:     	str	xzr, [x21, #0x88]
100e32cc0:     	ldr	x8, [x19]
100e32cc4:     	subs	x8, x8, #0x1
100e32cc8:     	str	x8, [x19]
100e32ccc:     	b.ne	0x100e32bf0 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x47c>
100e32cd0:     	ldr	x8, [x19, #0x8]
100e32cd4:     	ldr	x8, [x8, #0x30]
100e32cd8:     	mov	x0, x19
100e32cdc:     	blr	x8
100e32ce0:     	b	0x100e32bf0 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x47c>
100e32ce4:     	mov	x25, x20
100e32ce8:     	ldr	q0, [x25, #0x60]!
100e32cec:     	stur	q0, [x29, #-0x60]
100e32cf0:     	ldr	x8, [x25, #0x10]
100e32cf4:     	stp	xzr, xzr, [x25]
100e32cf8:     	str	xzr, [x25, #0x10]
100e32cfc:     	str	x8, [sp, #0x70]
100e32d00:     	ldur	q0, [x29, #-0x60]
100e32d04:     	str	q0, [sp, #0x60]
100e32d08:     	stp	xzr, xzr, [x29, #-0x58]
100e32d0c:     	stur	xzr, [x29, #-0x60]
100e32d10:     	ldr	x24, [x25, #0xe0]
100e32d14:     	cbz	x24, 0x100e32d24 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x5b0>
100e32d18:     	ldr	x8, [x24]
100e32d1c:     	add	x8, x8, #0x1
100e32d20:     	str	x8, [x24]
100e32d24:     	ldr	x22, [sp, #0x70]
100e32d28:     	mov	x0, x21
100e32d2c:     	mov	w1, #0xdd               ; =221
100e32d30:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e32d34:     	cbz	x22, 0x100e32d5c <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x5e8>
100e32d38:     	str	x22, [x0, #0x10]
100e32d3c:     	ldr	x8, [x22]
100e32d40:     	cbnz	x8, 0x100e32d5c <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x5e8>
100e32d44:     	ldr	x8, [x22, #0x8]
100e32d48:     	ldr	x8, [x8, #0x30]
100e32d4c:     	mov	x26, x0
100e32d50:     	mov	x0, x22
100e32d54:     	blr	x8
100e32d58:     	mov	x0, x26
100e32d5c:     	str	x0, [sp, #0x70]
100e32d60:     	add	x1, sp, #0x60
100e32d64:     	mov	x0, x20
100e32d68:     	bl	0x100e285a8 <_PUBLISH_CURRENT_EXCEPTION>
100e32d6c:     	ldr	x8, [x20, #0x140]
100e32d70:     	ldr	x1, [x8, #0x8]
100e32d74:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e32d78:     	ldr	x8, [x8, #0x110]
100e32d7c:     	ldr	x2, [x8]
100e32d80:     	mov	x0, x20
100e32d84:     	bl	0x100e286e8 <_EXCEPTION_MATCH_BOOL>
100e32d88:     	cbz	w0, 0x100e32dec <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x678>
100e32d8c:     	ldr	x22, [x20, #0x140]
100e32d90:     	ldr	x8, [x22]
100e32d94:     	add	x8, x8, #0x1
100e32d98:     	str	x8, [x22]
100e32d9c:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e32da0:     	cbz	x0, 0x100e32f64 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x7f0>
100e32da4:     	mov	x1, x0
100e32da8:     	mov	w8, #0xdf               ; =223
100e32dac:     	str	w8, [x21, #0x28]
100e32db0:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e32db4:     	ldr	x2, [x8, #0x280]
100e32db8:     	mov	x0, x20
100e32dbc:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e32dc0:     	cbz	x0, 0x100e32e80 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x70c>
100e32dc4:     	stur	x0, [x29, #-0x60]
100e32dc8:     	ldr	x8, [x22]
100e32dcc:     	add	x8, x8, #0x1
100e32dd0:     	str	x8, [x22]
100e32dd4:     	sub	x1, x29, #0x60
100e32dd8:     	mov	x0, x20
100e32ddc:     	mov	x2, x22
100e32de0:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
100e32de4:     	mov	w1, #0xe2               ; =226
100e32de8:     	b	0x100e32e9c <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x728>
100e32dec:     	sub	x1, x29, #0x60
100e32df0:     	mov	x0, x20
100e32df4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e32df8:     	tbz	w0, #0x0, 0x100e32f7c <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x808>
100e32dfc:     	mov	w1, #0x0                ; =0
100e32e00:     	ldur	x8, [x29, #-0x50]
100e32e04:     	cbz	x8, 0x100e32eec <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x778>
100e32e08:     	ldr	x9, [x8, #0x18]
100e32e0c:     	cmp	x9, x21
100e32e10:     	b.ne	0x100e32eec <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x778>
100e32e14:     	ldr	w8, [x8, #0x24]
100e32e18:     	str	w8, [x21, #0x28]
100e32e1c:     	b	0x100e32eec <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x778>
100e32e20:     	ldr	x2, [x26, #0x278]
100e32e24:     	mov	x0, x20
100e32e28:     	mov	x1, x22
100e32e2c:     	bl	0x102410b54 <_IMPORT_NAME_FROM_MODULE>
100e32e30:     	ldr	x8, [x22]
100e32e34:     	subs	x8, x8, #0x1
100e32e38:     	str	x8, [x22]
100e32e3c:     	b.ne	0x100e32a88 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x314>
100e32e40:     	b	0x100e32a70 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x2fc>
100e32e44:     	ldr	x8, [x20, #0x8]
100e32e48:     	ldr	x8, [x8, #0x30]
100e32e4c:     	mov	x21, x0
100e32e50:     	mov	x0, x20
100e32e54:     	blr	x8
100e32e58:     	mov	x0, x21
100e32e5c:     	str	xzr, [x20, #0x88]
100e32e60:     	ldr	x8, [x21]
100e32e64:     	cbnz	x8, 0x100e32944 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x1d0>
100e32e68:     	ldr	x8, [x0, #0x8]
100e32e6c:     	ldr	x8, [x8, #0x30]
100e32e70:     	mov	x20, x0
100e32e74:     	blr	x8
100e32e78:     	mov	x0, x20
100e32e7c:     	b	0x100e32944 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x1d0>
100e32e80:     	ldr	q0, [x20, #0x60]
100e32e84:     	stur	q0, [x29, #-0x60]
100e32e88:     	ldr	x8, [x20, #0x70]
100e32e8c:     	stur	x8, [x29, #-0x50]
100e32e90:     	stp	xzr, xzr, [x25, #0x8]
100e32e94:     	str	xzr, [x25]
100e32e98:     	mov	w1, #0xdf               ; =223
100e32e9c:     	ldur	q0, [x29, #-0x60]
100e32ea0:     	str	q0, [sp, #0x40]
100e32ea4:     	ldur	x8, [x29, #-0x50]
100e32ea8:     	str	x8, [sp, #0x50]
100e32eac:     	stp	xzr, xzr, [x29, #-0x58]
100e32eb0:     	stur	xzr, [x29, #-0x60]
100e32eb4:     	ldr	x8, [x22]
100e32eb8:     	subs	x8, x8, #0x1
100e32ebc:     	str	x8, [x22]
100e32ec0:     	b.ne	0x100e32edc <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x768>
100e32ec4:     	ldr	x8, [x22, #0x8]
100e32ec8:     	ldr	x8, [x8, #0x30]
100e32ecc:     	mov	x0, x22
100e32ed0:     	mov	x22, x1
100e32ed4:     	blr	x8
100e32ed8:     	mov	x1, x22
100e32edc:     	ldr	q0, [sp, #0x40]
100e32ee0:     	stur	q0, [x29, #-0x60]
100e32ee4:     	ldr	x8, [sp, #0x50]
100e32ee8:     	stur	x8, [x29, #-0x50]
100e32eec:     	ldur	q0, [x29, #-0x60]
100e32ef0:     	str	q0, [sp, #0x20]
100e32ef4:     	ldur	x8, [x29, #-0x50]
100e32ef8:     	str	x8, [sp, #0x30]
100e32efc:     	stp	xzr, xzr, [x29, #-0x58]
100e32f00:     	stur	xzr, [x29, #-0x60]
100e32f04:     	ldr	x0, [x20, #0x140]
100e32f08:     	str	x24, [x20, #0x140]
100e32f0c:     	cbz	x0, 0x100e32f20 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x7ac>
100e32f10:     	ldr	x8, [x0]
100e32f14:     	subs	x8, x8, #0x1
100e32f18:     	str	x8, [x0]
100e32f1c:     	b.eq	0x100e32f38 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x7c4>
100e32f20:     	ldr	q0, [sp, #0x20]
100e32f24:     	stur	q0, [x29, #-0x60]
100e32f28:     	ldr	x22, [sp, #0x30]
100e32f2c:     	stur	x22, [x29, #-0x50]
100e32f30:     	cbnz	x22, 0x100e32990 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x21c>
100e32f34:     	b	0x100e32b18 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x3a4>
100e32f38:     	ldr	x8, [x0, #0x8]
100e32f3c:     	ldr	x8, [x8, #0x30]
100e32f40:     	mov	x22, x1
100e32f44:     	blr	x8
100e32f48:     	mov	x1, x22
100e32f4c:     	ldr	q0, [sp, #0x20]
100e32f50:     	stur	q0, [x29, #-0x60]
100e32f54:     	ldr	x22, [sp, #0x30]
100e32f58:     	stur	x22, [x29, #-0x50]
100e32f5c:     	cbnz	x22, 0x100e32990 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x21c>
100e32f60:     	b	0x100e32b18 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x3a4>
100e32f64:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e32f68:     	ldr	x2, [x8, #0xf38]
100e32f6c:     	sub	x1, x29, #0x60
100e32f70:     	mov	x0, x20
100e32f74:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e32f78:     	b	0x100e32e98 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x724>
100e32f7c:     	mov	w1, #0xdc               ; =220
100e32f80:     	ldur	x8, [x29, #-0x50]
100e32f84:     	cbnz	x8, 0x100e32e08 <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x694>
100e32f88:     	b	0x100e32eec <_impl_backend$services$story_document_route_service$$$function__14__get_pdf_reader_factory+0x778>

0000000100e32f8c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf>:
100e32f8c:     	stp	x28, x27, [sp, #-0x60]!
100e32f90:     	stp	x26, x25, [sp, #0x10]
100e32f94:     	stp	x24, x23, [sp, #0x20]
100e32f98:     	stp	x22, x21, [sp, #0x30]
100e32f9c:     	stp	x20, x19, [sp, #0x40]
100e32fa0:     	stp	x29, x30, [sp, #0x50]
100e32fa4:     	add	x29, sp, #0x50
100e32fa8:     	sub	sp, sp, #0x1a0
100e32fac:     	mov	x26, x0
100e32fb0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e32fb4:     	ldr	x8, [x8, #0x10]
100e32fb8:     	ldr	x8, [x8]
100e32fbc:     	stur	x8, [x29, #-0x60]
100e32fc0:     	ldp	x23, x19, [x2]
100e32fc4:     	stp	xzr, xzr, [x29, #-0xa0]
100e32fc8:     	stur	xzr, [x29, #-0x90]
100e32fcc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e32fd0:     	ldr	x22, [x8, #0xe60]
100e32fd4:     	cbz	x22, 0x100e33014 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x88>
100e32fd8:     	ldr	x8, [x22]
100e32fdc:     	cmp	x8, #0x2
100e32fe0:     	b.lt	0x100e32ff0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x64>
100e32fe4:     	sub	x8, x8, #0x1
100e32fe8:     	str	x8, [x22]
100e32fec:     	b	0x100e33014 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x88>
100e32ff0:     	ldr	x9, [x22, #0x10]
100e32ff4:     	cbz	x9, 0x100e3303c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xb0>
100e32ff8:     	subs	x8, x8, #0x1
100e32ffc:     	str	x8, [x22]
100e33000:     	b.ne	0x100e33014 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x88>
100e33004:     	ldr	x8, [x22, #0x8]
100e33008:     	ldr	x8, [x8, #0x30]
100e3300c:     	mov	x0, x22
100e33010:     	blr	x8
100e33014:     	adrp	x20, 0x102622000 <__MergedGlobals.111+0x168>
100e33018:     	add	x20, x20, #0xd30
100e3301c:     	ldr	x1, [x20]
100e33020:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e33024:     	ldr	x2, [x8, #0xde0]
100e33028:     	mov	x0, x26
100e3302c:     	mov	w3, #0x70               ; =112
100e33030:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e33034:     	mov	x22, x0
100e33038:     	str	x0, [x20, #0x130]
100e3303c:     	ldr	x9, [x26, #0x38]
100e33040:     	add	x10, x22, #0x58
100e33044:     	ldr	x8, [x9, #0x8]
100e33048:     	str	x8, [x22, #0x88]
100e3304c:     	str	x10, [x9, #0x8]
100e33050:     	cbz	x8, 0x100e3309c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x110>
100e33054:     	ldrb	w9, [x8, #0x45]
100e33058:     	cmp	w9, #0x1
100e3305c:     	b.eq	0x100e3307c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xf0>
100e33060:     	ldr	x9, [x8, #0x38]
100e33064:     	ldr	x10, [x8, #0x20]
100e33068:     	ldrsw	x11, [x10, #0xa8]
100e3306c:     	add	x10, x10, x11, lsl #1
100e33070:     	add	x10, x10, #0xb8
100e33074:     	cmp	x9, x10
100e33078:     	b.lo	0x100e3309c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x110>
100e3307c:     	ldr	x9, [x22, #0x80]
100e33080:     	cbz	x9, 0x100e3309c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x110>
100e33084:     	ldr	x8, [x8, #0x28]
100e33088:     	str	x8, [x9, #0x10]
100e3308c:     	cbz	x8, 0x100e3309c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x110>
100e33090:     	ldr	x9, [x8]
100e33094:     	add	x9, x9, #0x1
100e33098:     	str	x9, [x8]
100e3309c:     	str	wzr, [x22, #0x40]
100e330a0:     	ldr	x8, [x22]
100e330a4:     	add	x8, x8, #0x1
100e330a8:     	str	x8, [x22]
100e330ac:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e330b0:     	ldr	x2, [x8, #0xb8]
100e330b4:     	mov	x0, x26
100e330b8:     	mov	x1, x19
100e330bc:     	bl	0x100e291d8 <_LOOKUP_SUBSCRIPT>
100e330c0:     	mov	x20, x0
100e330c4:     	str	x23, [sp, #0x98]
100e330c8:     	str	x19, [sp, #0xc8]
100e330cc:     	cbz	x0, 0x100e33260 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2d4>
100e330d0:     	mov	x0, x26
100e330d4:     	mov	x1, x20
100e330d8:     	bl	0x10240cad0 <_BUILTIN_BYTES1>
100e330dc:     	mov	x23, x0
100e330e0:     	ldr	x8, [x20]
100e330e4:     	subs	x8, x8, #0x1
100e330e8:     	str	x8, [x20]
100e330ec:     	b.eq	0x100e33214 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x288>
100e330f0:     	cbz	x23, 0x100e33228 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x29c>
100e330f4:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e330f8:     	ldr	x2, [x8, #0xc0]
100e330fc:     	mov	x0, x26
100e33100:     	mov	x1, x23
100e33104:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e33108:     	mov	x20, x0
100e3310c:     	ldr	x8, [x23]
100e33110:     	subs	x8, x8, #0x1
100e33114:     	str	x8, [x23]
100e33118:     	b.eq	0x100e3324c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2c0>
100e3311c:     	cbz	x20, 0x100e33260 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2d4>
100e33120:     	mov	w8, #0xe6               ; =230
100e33124:     	str	w8, [x22, #0x28]
100e33128:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e3312c:     	ldr	x2, [x8, #0xc8]
100e33130:     	mov	x0, x26
100e33134:     	mov	x1, x20
100e33138:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e3313c:     	mov	x1, x0
100e33140:     	ldr	x8, [x20]
100e33144:     	subs	x8, x8, #0x1
100e33148:     	str	x8, [x20]
100e3314c:     	b.eq	0x100e33740 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x7b4>
100e33150:     	cbz	x1, 0x100e3375c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x7d0>
100e33154:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e33158:     	ldr	x2, [x8, #0xd0]
100e3315c:     	mov	x0, x26
100e33160:     	str	x1, [sp, #0xa8]
100e33164:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e33168:     	mov	x23, x0
100e3316c:     	cbz	x0, 0x100e33780 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x7f4>
100e33170:     	mov	w8, #0xe7               ; =231
100e33174:     	str	w8, [x22, #0x28]
100e33178:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e3317c:     	ldr	x2, [x8, #0xd8]
100e33180:     	mov	x0, x26
100e33184:     	mov	x1, x23
100e33188:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e3318c:     	mov	x20, x0
100e33190:     	ldr	x8, [x23]
100e33194:     	subs	x8, x8, #0x1
100e33198:     	str	x8, [x23]
100e3319c:     	b.ne	0x100e331b0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x224>
100e331a0:     	ldr	x8, [x23, #0x8]
100e331a4:     	ldr	x8, [x8, #0x30]
100e331a8:     	mov	x0, x23
100e331ac:     	blr	x8
100e331b0:     	cbz	x20, 0x100e337a0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x814>
100e331b4:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e331b8:     	ldr	x25, [x25, #0x3a0]
100e331bc:     	cmp	x20, x25
100e331c0:     	ldr	x9, [sp, #0xa8]
100e331c4:     	b.eq	0x100e337e8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x85c>
100e331c8:     	mov	w23, #0x0               ; =0
100e331cc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e331d0:     	ldr	x8, [x8, #0x380]
100e331d4:     	cmp	x20, x8
100e331d8:     	b.eq	0x100e33810 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x884>
100e331dc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e331e0:     	ldr	x8, [x8, #0x388]
100e331e4:     	cmp	x20, x8
100e331e8:     	ldr	x27, [sp, #0x98]
100e331ec:     	b.eq	0x100e33854 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x8c8>
100e331f0:     	ldr	x8, [x20, #0x8]
100e331f4:     	ldr	x9, [x8, #0x60]
100e331f8:     	cbz	x9, 0x100e337f4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x868>
100e331fc:     	ldr	x9, [x9, #0x48]
100e33200:     	cbz	x9, 0x100e337f4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x868>
100e33204:     	mov	x0, x20
100e33208:     	blr	x9
100e3320c:     	sxtw	x0, w0
100e33210:     	b	0x100e33830 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x8a4>
100e33214:     	ldr	x8, [x20, #0x8]
100e33218:     	ldr	x8, [x8, #0x30]
100e3321c:     	mov	x0, x20
100e33220:     	blr	x8
100e33224:     	cbnz	x23, 0x100e330f4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x168>
100e33228:     	mov	x9, #0x0                ; =0
100e3322c:     	mov	x12, #0x0               ; =0
100e33230:     	mov	x25, #0x0               ; =0
100e33234:     	mov	x21, #0x0               ; =0
100e33238:     	mov	x11, #0x0               ; =0
100e3323c:     	mov	x19, #0x0               ; =0
100e33240:     	mov	x10, #0x0               ; =0
100e33244:     	mov	x20, #0x0               ; =0
100e33248:     	b	0x100e33280 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2f4>
100e3324c:     	ldr	x8, [x23, #0x8]
100e33250:     	ldr	x8, [x8, #0x30]
100e33254:     	mov	x0, x23
100e33258:     	blr	x8
100e3325c:     	cbnz	x20, 0x100e33120 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x194>
100e33260:     	mov	x9, #0x0                ; =0
100e33264:     	mov	x12, #0x0               ; =0
100e33268:     	mov	x25, #0x0               ; =0
100e3326c:     	mov	x21, #0x0               ; =0
100e33270:     	mov	x11, #0x0               ; =0
100e33274:     	mov	x19, #0x0               ; =0
100e33278:     	mov	x10, #0x0               ; =0
100e3327c:     	mov	x23, #0x0               ; =0
100e33280:     	mov	x24, #0x0               ; =0
100e33284:     	mov	x27, #0x0               ; =0
100e33288:     	ldr	q0, [x26, #0x60]
100e3328c:     	stur	q0, [x29, #-0xa0]
100e33290:     	ldr	x8, [x26, #0x70]
100e33294:     	stur	x8, [x29, #-0x90]
100e33298:     	stp	xzr, xzr, [x26, #0x68]
100e3329c:     	str	xzr, [x26, #0x60]
100e332a0:     	mov	w1, #0xe6               ; =230
100e332a4:     	ldur	x28, [x29, #-0x90]
100e332a8:     	stp	x21, x10, [sp, #0xb0]
100e332ac:     	str	x11, [sp, #0xc0]
100e332b0:     	stp	x12, x25, [sp, #0xa0]
100e332b4:     	cbz	x28, 0x100e33300 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x374>
100e332b8:     	ldr	x8, [x28, #0x18]
100e332bc:     	cmp	x8, x22
100e332c0:     	b.eq	0x100e33378 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x3ec>
100e332c4:     	mov	x25, x19
100e332c8:     	mov	x19, x23
100e332cc:     	mov	x23, x24
100e332d0:     	mov	x24, x27
100e332d4:     	mov	x27, x9
100e332d8:     	mov	x21, x22
100e332dc:     	mov	x0, x22
100e332e0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e332e4:     	str	x28, [x0, #0x10]
100e332e8:     	ldr	x8, [x28]
100e332ec:     	add	x8, x8, #0x1
100e332f0:     	str	x8, [x28]
100e332f4:     	ldur	x8, [x29, #-0x90]
100e332f8:     	cbnz	x8, 0x100e33328 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x39c>
100e332fc:     	b	0x100e33350 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x3c4>
100e33300:     	mov	x25, x19
100e33304:     	mov	x19, x23
100e33308:     	mov	x23, x24
100e3330c:     	mov	x24, x27
100e33310:     	mov	x27, x9
100e33314:     	mov	x21, x22
100e33318:     	mov	x0, x22
100e3331c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e33320:     	ldur	x8, [x29, #-0x90]
100e33324:     	cbz	x8, 0x100e33350 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x3c4>
100e33328:     	ldr	x9, [x8]
100e3332c:     	subs	x9, x9, #0x1
100e33330:     	str	x9, [x8]
100e33334:     	b.ne	0x100e33350 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x3c4>
100e33338:     	ldr	x9, [x8, #0x8]
100e3333c:     	ldr	x9, [x9, #0x30]
100e33340:     	mov	x22, x0
100e33344:     	mov	x0, x8
100e33348:     	blr	x9
100e3334c:     	mov	x0, x22
100e33350:     	stur	x0, [x29, #-0x90]
100e33354:     	mov	x9, x27
100e33358:     	mov	x27, x24
100e3335c:     	mov	x24, x23
100e33360:     	mov	x23, x19
100e33364:     	mov	x19, x25
100e33368:     	mov	x22, x21
100e3336c:     	ldp	x21, x10, [sp, #0xb0]
100e33370:     	ldr	x11, [sp, #0xc0]
100e33374:     	ldp	x12, x25, [sp, #0xa0]
100e33378:     	stp	x25, x12, [sp, #0x60]
100e3337c:     	stp	x21, xzr, [sp, #0x50]
100e33380:     	stp	x19, x11, [sp, #0x40]
100e33384:     	mov	x25, x19
100e33388:     	stp	x20, x10, [sp, #0x30]
100e3338c:     	mov	x21, x20
100e33390:     	mov	x19, x23
100e33394:     	stp	x24, x23, [sp, #0x20]
100e33398:     	mov	x23, x24
100e3339c:     	mov	x24, x27
100e333a0:     	stp	x9, x27, [sp, #0x10]
100e333a4:     	mov	x27, x9
100e333a8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e333ac:     	add	x1, x1, #0xdba
100e333b0:     	ldr	x8, [sp, #0xc8]
100e333b4:     	ldr	x28, [sp, #0x98]
100e333b8:     	stp	x28, x8, [sp]
100e333bc:     	mov	x0, x22
100e333c0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e333c4:     	adrp	x20, 0x102622000 <__MergedGlobals.111+0x168>
100e333c8:     	ldr	x0, [x20, #0xe60]
100e333cc:     	cmp	x22, x0
100e333d0:     	b.ne	0x100e333f4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x468>
100e333d4:     	ldr	x8, [x0]
100e333d8:     	subs	x8, x8, #0x1
100e333dc:     	str	x8, [x0]
100e333e0:     	b.ne	0x100e333f0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x464>
100e333e4:     	ldr	x8, [x0, #0x8]
100e333e8:     	ldr	x8, [x8, #0x30]
100e333ec:     	blr	x8
100e333f0:     	str	xzr, [x20, #0xe60]
100e333f4:     	ldr	x8, [x26, #0x38]
100e333f8:     	ldr	x9, [x8, #0x8]
100e333fc:     	ldp	x20, x9, [x9, #0x28]
100e33400:     	str	x9, [x8, #0x8]
100e33404:     	mov	w8, #-0x1               ; =-1
100e33408:     	str	w8, [x20, #0x40]
100e3340c:     	ldr	x0, [x20, #0x10]
100e33410:     	cbz	x0, 0x100e33428 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x49c>
100e33414:     	str	xzr, [x20, #0x10]
100e33418:     	ldr	x8, [x0]
100e3341c:     	subs	x8, x8, #0x1
100e33420:     	str	x8, [x0]
100e33424:     	b.eq	0x100e33720 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x794>
100e33428:     	ldr	x8, [x20]
100e3342c:     	subs	x8, x8, #0x1
100e33430:     	str	x8, [x20]
100e33434:     	b.ne	0x100e33448 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x4bc>
100e33438:     	ldr	x8, [x20, #0x8]
100e3343c:     	ldr	x8, [x8, #0x30]
100e33440:     	mov	x0, x20
100e33444:     	blr	x8
100e33448:     	str	xzr, [x20, #0x88]
100e3344c:     	ldur	q0, [x29, #-0xa0]
100e33450:     	str	q0, [sp, #0xd0]
100e33454:     	ldur	x8, [x29, #-0x90]
100e33458:     	str	x8, [sp, #0xe0]
100e3345c:     	stp	xzr, xzr, [x29, #-0xa0]
100e33460:     	stur	xzr, [x29, #-0x90]
100e33464:     	cbz	x27, 0x100e33488 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x4fc>
100e33468:     	ldr	x8, [x27]
100e3346c:     	subs	x8, x8, #0x1
100e33470:     	str	x8, [x27]
100e33474:     	b.ne	0x100e33488 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x4fc>
100e33478:     	ldr	x8, [x27, #0x8]
100e3347c:     	ldr	x8, [x8, #0x30]
100e33480:     	mov	x0, x27
100e33484:     	blr	x8
100e33488:     	cbz	x24, 0x100e334ac <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x520>
100e3348c:     	ldr	x8, [x24]
100e33490:     	subs	x8, x8, #0x1
100e33494:     	str	x8, [x24]
100e33498:     	b.ne	0x100e334ac <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x520>
100e3349c:     	ldr	x8, [x24, #0x8]
100e334a0:     	ldr	x8, [x8, #0x30]
100e334a4:     	mov	x0, x24
100e334a8:     	blr	x8
100e334ac:     	cbz	x23, 0x100e334d0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x544>
100e334b0:     	ldr	x8, [x23]
100e334b4:     	subs	x8, x8, #0x1
100e334b8:     	str	x8, [x23]
100e334bc:     	b.ne	0x100e334d0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x544>
100e334c0:     	ldr	x8, [x23, #0x8]
100e334c4:     	ldr	x8, [x8, #0x30]
100e334c8:     	mov	x0, x23
100e334cc:     	blr	x8
100e334d0:     	cbz	x19, 0x100e334f4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x568>
100e334d4:     	ldr	x8, [x19]
100e334d8:     	subs	x8, x8, #0x1
100e334dc:     	str	x8, [x19]
100e334e0:     	b.ne	0x100e334f4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x568>
100e334e4:     	ldr	x8, [x19, #0x8]
100e334e8:     	ldr	x8, [x8, #0x30]
100e334ec:     	mov	x0, x19
100e334f0:     	blr	x8
100e334f4:     	cbz	x21, 0x100e33518 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x58c>
100e334f8:     	ldr	x8, [x21]
100e334fc:     	subs	x8, x8, #0x1
100e33500:     	str	x8, [x21]
100e33504:     	b.ne	0x100e33518 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x58c>
100e33508:     	ldr	x8, [x21, #0x8]
100e3350c:     	ldr	x8, [x8, #0x30]
100e33510:     	mov	x0, x21
100e33514:     	blr	x8
100e33518:     	ldp	x0, x21, [sp, #0xb8]
100e3351c:     	cbz	x0, 0x100e3353c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x5b0>
100e33520:     	ldr	x8, [x0]
100e33524:     	subs	x8, x8, #0x1
100e33528:     	str	x8, [x0]
100e3352c:     	b.ne	0x100e3353c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x5b0>
100e33530:     	ldr	x8, [x0, #0x8]
100e33534:     	ldr	x8, [x8, #0x30]
100e33538:     	blr	x8
100e3353c:     	ldr	x20, [sp, #0xb0]
100e33540:     	cbz	x25, 0x100e33564 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x5d8>
100e33544:     	ldr	x8, [x25]
100e33548:     	subs	x8, x8, #0x1
100e3354c:     	str	x8, [x25]
100e33550:     	b.ne	0x100e33564 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x5d8>
100e33554:     	ldr	x8, [x25, #0x8]
100e33558:     	ldr	x8, [x8, #0x30]
100e3355c:     	mov	x0, x25
100e33560:     	blr	x8
100e33564:     	cbz	x21, 0x100e33588 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x5fc>
100e33568:     	ldr	x8, [x21]
100e3356c:     	subs	x8, x8, #0x1
100e33570:     	str	x8, [x21]
100e33574:     	b.ne	0x100e33588 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x5fc>
100e33578:     	ldr	x8, [x21, #0x8]
100e3357c:     	ldr	x8, [x8, #0x30]
100e33580:     	mov	x0, x21
100e33584:     	blr	x8
100e33588:     	cbz	x20, 0x100e335ac <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x620>
100e3358c:     	ldr	x8, [x20]
100e33590:     	subs	x8, x8, #0x1
100e33594:     	str	x8, [x20]
100e33598:     	b.ne	0x100e335ac <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x620>
100e3359c:     	ldr	x8, [x20, #0x8]
100e335a0:     	ldr	x8, [x8, #0x30]
100e335a4:     	mov	x0, x20
100e335a8:     	blr	x8
100e335ac:     	ldr	x0, [sp, #0xa8]
100e335b0:     	cbz	x0, 0x100e335d0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x644>
100e335b4:     	ldr	x8, [x0]
100e335b8:     	subs	x8, x8, #0x1
100e335bc:     	str	x8, [x0]
100e335c0:     	b.ne	0x100e335d0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x644>
100e335c4:     	ldr	x8, [x0, #0x8]
100e335c8:     	ldr	x8, [x8, #0x30]
100e335cc:     	blr	x8
100e335d0:     	ldr	x0, [sp, #0xa0]
100e335d4:     	cbz	x0, 0x100e335f4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x668>
100e335d8:     	ldr	x8, [x0]
100e335dc:     	subs	x8, x8, #0x1
100e335e0:     	str	x8, [x0]
100e335e4:     	b.ne	0x100e335f4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x668>
100e335e8:     	ldr	x8, [x0, #0x8]
100e335ec:     	ldr	x8, [x8, #0x30]
100e335f0:     	blr	x8
100e335f4:     	ldr	q0, [sp, #0xd0]
100e335f8:     	stur	q0, [x29, #-0xa0]
100e335fc:     	ldr	x8, [sp, #0xe0]
100e33600:     	stur	x8, [x29, #-0x90]
100e33604:     	ldr	x8, [x28]
100e33608:     	subs	x8, x8, #0x1
100e3360c:     	str	x8, [x28]
100e33610:     	b.eq	0x100e336ec <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x760>
100e33614:     	ldr	x0, [sp, #0xc8]
100e33618:     	ldr	x8, [x0]
100e3361c:     	subs	x8, x8, #0x1
100e33620:     	str	x8, [x0]
100e33624:     	b.eq	0x100e33710 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x784>
100e33628:     	ldur	x8, [x29, #-0x90]
100e3362c:     	ldp	x0, x20, [x26, #0x60]
100e33630:     	ldr	x19, [x26, #0x70]
100e33634:     	ldur	q0, [x29, #-0xa0]
100e33638:     	str	q0, [x26, #0x60]
100e3363c:     	str	x8, [x26, #0x70]
100e33640:     	cbz	x0, 0x100e33660 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x6d4>
100e33644:     	ldr	x8, [x0]
100e33648:     	subs	x8, x8, #0x1
100e3364c:     	str	x8, [x0]
100e33650:     	b.ne	0x100e33660 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x6d4>
100e33654:     	ldr	x8, [x0, #0x8]
100e33658:     	ldr	x8, [x8, #0x30]
100e3365c:     	blr	x8
100e33660:     	cbz	x20, 0x100e33684 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x6f8>
100e33664:     	ldr	x8, [x20]
100e33668:     	subs	x8, x8, #0x1
100e3366c:     	str	x8, [x20]
100e33670:     	b.ne	0x100e33684 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x6f8>
100e33674:     	ldr	x8, [x20, #0x8]
100e33678:     	ldr	x8, [x8, #0x30]
100e3367c:     	mov	x0, x20
100e33680:     	blr	x8
100e33684:     	mov	x0, #0x0                ; =0
100e33688:     	cbz	x19, 0x100e336b4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x728>
100e3368c:     	ldr	x8, [x19]
100e33690:     	subs	x8, x8, #0x1
100e33694:     	str	x8, [x19]
100e33698:     	b.ne	0x100e336b4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x728>
100e3369c:     	ldr	x8, [x19, #0x8]
100e336a0:     	ldr	x8, [x8, #0x30]
100e336a4:     	mov	x20, x0
100e336a8:     	mov	x0, x19
100e336ac:     	blr	x8
100e336b0:     	mov	x0, x20
100e336b4:     	ldur	x8, [x29, #-0x60]
100e336b8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e336bc:     	ldr	x9, [x9, #0x10]
100e336c0:     	ldr	x9, [x9]
100e336c4:     	cmp	x9, x8
100e336c8:     	b.ne	0x100e348fc <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1970>
100e336cc:     	add	sp, sp, #0x1a0
100e336d0:     	ldp	x29, x30, [sp, #0x50]
100e336d4:     	ldp	x20, x19, [sp, #0x40]
100e336d8:     	ldp	x22, x21, [sp, #0x30]
100e336dc:     	ldp	x24, x23, [sp, #0x20]
100e336e0:     	ldp	x26, x25, [sp, #0x10]
100e336e4:     	ldp	x28, x27, [sp], #0x60
100e336e8:     	ret
100e336ec:     	ldr	x8, [x28, #0x8]
100e336f0:     	ldr	x8, [x8, #0x30]
100e336f4:     	mov	x0, x28
100e336f8:     	blr	x8
100e336fc:     	ldr	x0, [sp, #0xc8]
100e33700:     	ldr	x8, [x0]
100e33704:     	subs	x8, x8, #0x1
100e33708:     	str	x8, [x0]
100e3370c:     	b.ne	0x100e33628 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x69c>
100e33710:     	ldr	x8, [x0, #0x8]
100e33714:     	ldr	x8, [x8, #0x30]
100e33718:     	blr	x8
100e3371c:     	b	0x100e33628 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x69c>
100e33720:     	ldr	x8, [x0, #0x8]
100e33724:     	ldr	x8, [x8, #0x30]
100e33728:     	blr	x8
100e3372c:     	ldr	x8, [x20]
100e33730:     	subs	x8, x8, #0x1
100e33734:     	str	x8, [x20]
100e33738:     	b.ne	0x100e33448 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x4bc>
100e3373c:     	b	0x100e33438 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x4ac>
100e33740:     	ldr	x8, [x20, #0x8]
100e33744:     	ldr	x8, [x8, #0x30]
100e33748:     	mov	x0, x20
100e3374c:     	mov	x20, x1
100e33750:     	blr	x8
100e33754:     	mov	x1, x20
100e33758:     	cbnz	x20, 0x100e33154 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1c8>
100e3375c:     	mov	x9, #0x0                ; =0
100e33760:     	mov	x12, #0x0               ; =0
100e33764:     	mov	x25, #0x0               ; =0
100e33768:     	mov	x21, #0x0               ; =0
100e3376c:     	mov	x11, #0x0               ; =0
100e33770:     	mov	x19, #0x0               ; =0
100e33774:     	mov	x10, #0x0               ; =0
100e33778:     	mov	x20, #0x0               ; =0
100e3377c:     	b	0x100e3327c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2f0>
100e33780:     	mov	x12, #0x0               ; =0
100e33784:     	mov	x25, #0x0               ; =0
100e33788:     	mov	x21, #0x0               ; =0
100e3378c:     	mov	x11, #0x0               ; =0
100e33790:     	mov	x19, #0x0               ; =0
100e33794:     	mov	x10, #0x0               ; =0
100e33798:     	mov	x20, #0x0               ; =0
100e3379c:     	b	0x100e337bc <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x830>
100e337a0:     	mov	x12, #0x0               ; =0
100e337a4:     	mov	x25, #0x0               ; =0
100e337a8:     	mov	x21, #0x0               ; =0
100e337ac:     	mov	x11, #0x0               ; =0
100e337b0:     	mov	x19, #0x0               ; =0
100e337b4:     	mov	x10, #0x0               ; =0
100e337b8:     	mov	x23, #0x0               ; =0
100e337bc:     	mov	x24, #0x0               ; =0
100e337c0:     	mov	x27, #0x0               ; =0
100e337c4:     	ldr	q0, [x26, #0x60]
100e337c8:     	stur	q0, [x29, #-0xa0]
100e337cc:     	ldr	x8, [x26, #0x70]
100e337d0:     	stur	x8, [x29, #-0x90]
100e337d4:     	stp	xzr, xzr, [x26, #0x68]
100e337d8:     	str	xzr, [x26, #0x60]
100e337dc:     	mov	w1, #0xe7               ; =231
100e337e0:     	ldr	x9, [sp, #0xa8]
100e337e4:     	b	0x100e332a4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x318>
100e337e8:     	mov	w23, #0x1               ; =1
100e337ec:     	ldr	x27, [sp, #0x98]
100e337f0:     	b	0x100e33854 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x8c8>
100e337f4:     	ldr	x9, [x8, #0x70]
100e337f8:     	cbz	x9, 0x100e33818 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x88c>
100e337fc:     	ldr	x9, [x9]
100e33800:     	cbz	x9, 0x100e33818 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x88c>
100e33804:     	mov	x0, x20
100e33808:     	blr	x9
100e3380c:     	b	0x100e33830 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x8a4>
100e33810:     	ldr	x27, [sp, #0x98]
100e33814:     	b	0x100e33854 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x8c8>
100e33818:     	ldr	x8, [x8, #0x68]
100e3381c:     	cbz	x8, 0x100e3384c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x8c0>
100e33820:     	ldr	x8, [x8]
100e33824:     	cbz	x8, 0x100e3384c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x8c0>
100e33828:     	mov	x0, x20
100e3382c:     	blr	x8
100e33830:     	cmp	x0, #0x0
100e33834:     	ldr	x9, [sp, #0xa8]
100e33838:     	b.le	0x100e33844 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x8b8>
100e3383c:     	mov	w23, #0x1               ; =1
100e33840:     	b	0x100e33854 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x8c8>
100e33844:     	csetm	w23, ne
100e33848:     	b	0x100e33854 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x8c8>
100e3384c:     	mov	w23, #0x1               ; =1
100e33850:     	ldr	x9, [sp, #0xa8]
100e33854:     	ldr	x8, [x20]
100e33858:     	subs	x8, x8, #0x1
100e3385c:     	str	x8, [x20]
100e33860:     	b.ne	0x100e33878 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x8ec>
100e33864:     	ldr	x8, [x20, #0x8]
100e33868:     	ldr	x8, [x8, #0x30]
100e3386c:     	mov	x0, x20
100e33870:     	blr	x8
100e33874:     	ldr	x9, [sp, #0xa8]
100e33878:     	cbz	w23, 0x100e338cc <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x940>
100e3387c:     	cmn	w23, #0x1
100e33880:     	b.ne	0x100e33930 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x9a4>
100e33884:     	mov	x12, #0x0               ; =0
100e33888:     	mov	x25, #0x0               ; =0
100e3388c:     	mov	x21, #0x0               ; =0
100e33890:     	mov	x11, #0x0               ; =0
100e33894:     	mov	x19, #0x0               ; =0
100e33898:     	mov	x10, #0x0               ; =0
100e3389c:     	mov	x20, #0x0               ; =0
100e338a0:     	mov	x23, #0x0               ; =0
100e338a4:     	mov	x24, #0x0               ; =0
100e338a8:     	mov	x27, #0x0               ; =0
100e338ac:     	ldr	q0, [x26, #0x60]
100e338b0:     	stur	q0, [x29, #-0xa0]
100e338b4:     	ldr	x8, [x26, #0x70]
100e338b8:     	stur	x8, [x29, #-0x90]
100e338bc:     	stp	xzr, xzr, [x26, #0x68]
100e338c0:     	str	xzr, [x26, #0x60]
100e338c4:     	mov	w1, #0xe7               ; =231
100e338c8:     	b	0x100e332a4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x318>
100e338cc:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e338d0:     	cbz	x0, 0x100e34440 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x14b4>
100e338d4:     	mov	x1, x0
100e338d8:     	mov	w8, #0xe8               ; =232
100e338dc:     	str	w8, [x22, #0x28]
100e338e0:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e338e4:     	ldr	x2, [x8, #0x288]
100e338e8:     	mov	x0, x26
100e338ec:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e338f0:     	cbz	x0, 0x100e33a6c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xae0>
100e338f4:     	stur	x0, [x29, #-0xa0]
100e338f8:     	sub	x1, x29, #0xa0
100e338fc:     	mov	x0, x26
100e33900:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e33904:     	mov	x12, #0x0               ; =0
100e33908:     	mov	x25, #0x0               ; =0
100e3390c:     	mov	x21, #0x0               ; =0
100e33910:     	mov	x11, #0x0               ; =0
100e33914:     	mov	x19, #0x0               ; =0
100e33918:     	mov	x10, #0x0               ; =0
100e3391c:     	mov	x20, #0x0               ; =0
100e33920:     	mov	x23, #0x0               ; =0
100e33924:     	mov	x24, #0x0               ; =0
100e33928:     	mov	x27, #0x0               ; =0
100e3392c:     	b	0x100e33aac <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xb20>
100e33930:     	mov	w23, #0xea              ; =234
100e33934:     	str	w23, [x22, #0x28]
100e33938:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e3393c:     	ldr	x2, [x8, #0x290]
100e33940:     	mov	x0, x26
100e33944:     	mov	x1, x27
100e33948:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e3394c:     	cbz	x0, 0x100e33b58 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xbcc>
100e33950:     	mov	x20, x0
100e33954:     	bl	0x1024111e0 <_IMPORT_HARD_IO>
100e33958:     	mov	x1, x0
100e3395c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e33960:     	ldr	x2, [x8, #0x1b0]
100e33964:     	mov	x0, x26
100e33968:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e3396c:     	mov	x24, x0
100e33970:     	str	w23, [x22, #0x28]
100e33974:     	mov	x0, x26
100e33978:     	mov	x1, x24
100e3397c:     	mov	x2, x19
100e33980:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e33984:     	mov	x23, x0
100e33988:     	ldr	x8, [x24]
100e3398c:     	subs	x8, x8, #0x1
100e33990:     	str	x8, [x24]
100e33994:     	b.ne	0x100e339a8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xa1c>
100e33998:     	ldr	x8, [x24, #0x8]
100e3399c:     	ldr	x8, [x8, #0x30]
100e339a0:     	mov	x0, x24
100e339a4:     	blr	x8
100e339a8:     	cbz	x23, 0x100e33ab8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xb2c>
100e339ac:     	mov	w8, #0xea               ; =234
100e339b0:     	str	w8, [x22, #0x28]
100e339b4:     	stur	x23, [x29, #-0x80]
100e339b8:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e339bc:     	add	x8, x8, #0x298
100e339c0:     	ldp	x9, x4, [x8]
100e339c4:     	sub	x2, x29, #0x80
100e339c8:     	add	x3, x9, #0x18
100e339cc:     	mov	x0, x26
100e339d0:     	mov	x1, x20
100e339d4:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100e339d8:     	str	x0, [sp, #0x88]
100e339dc:     	ldr	x8, [x20]
100e339e0:     	subs	x8, x8, #0x1
100e339e4:     	str	x8, [x20]
100e339e8:     	b.eq	0x100e33b20 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xb94>
100e339ec:     	ldr	x8, [x23]
100e339f0:     	subs	x8, x8, #0x1
100e339f4:     	str	x8, [x23]
100e339f8:     	b.eq	0x100e33b40 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xbb4>
100e339fc:     	ldr	x1, [sp, #0x88]
100e33a00:     	cbz	x1, 0x100e33b58 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xbcc>
100e33a04:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e33a08:     	ldr	x2, [x8, #0x2a8]
100e33a0c:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e33a10:     	ldr	x20, [x20, #0x380]
100e33a14:     	mov	x0, x26
100e33a18:     	mov	x3, x20
100e33a1c:     	bl	0x10240d60c <_BUILTIN_GETATTR>
100e33a20:     	cbz	x0, 0x100e33c18 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xc8c>
100e33a24:     	cmp	x0, x25
100e33a28:     	b.eq	0x100e33be0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xc54>
100e33a2c:     	mov	w23, #0x0               ; =0
100e33a30:     	cmp	x0, x20
100e33a34:     	b.eq	0x100e33bf0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xc64>
100e33a38:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e33a3c:     	ldr	x8, [x8, #0x388]
100e33a40:     	cmp	x0, x8
100e33a44:     	b.eq	0x100e33bf0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xc64>
100e33a48:     	ldr	x8, [x0, #0x8]
100e33a4c:     	ldr	x9, [x8, #0x60]
100e33a50:     	cbz	x9, 0x100e33b9c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xc10>
100e33a54:     	ldr	x9, [x9, #0x48]
100e33a58:     	cbz	x9, 0x100e33b9c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xc10>
100e33a5c:     	mov	x20, x0
100e33a60:     	blr	x9
100e33a64:     	sxtw	x0, w0
100e33a68:     	b	0x100e33bd0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xc44>
100e33a6c:     	mov	x12, #0x0               ; =0
100e33a70:     	mov	x25, #0x0               ; =0
100e33a74:     	mov	x21, #0x0               ; =0
100e33a78:     	mov	x11, #0x0               ; =0
100e33a7c:     	mov	x19, #0x0               ; =0
100e33a80:     	mov	x10, #0x0               ; =0
100e33a84:     	mov	x20, #0x0               ; =0
100e33a88:     	mov	x23, #0x0               ; =0
100e33a8c:     	mov	x24, #0x0               ; =0
100e33a90:     	mov	x27, #0x0               ; =0
100e33a94:     	ldr	q0, [x26, #0x60]
100e33a98:     	stur	q0, [x29, #-0xa0]
100e33a9c:     	ldr	x8, [x26, #0x70]
100e33aa0:     	stur	x8, [x29, #-0x90]
100e33aa4:     	stp	xzr, xzr, [x26, #0x68]
100e33aa8:     	str	xzr, [x26, #0x60]
100e33aac:     	mov	w1, #0xe8               ; =232
100e33ab0:     	ldr	x9, [sp, #0xa8]
100e33ab4:     	b	0x100e332a4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x318>
100e33ab8:     	ldr	q0, [x26, #0x60]
100e33abc:     	stur	q0, [x29, #-0xa0]
100e33ac0:     	ldr	x8, [x26, #0x70]
100e33ac4:     	stur	x8, [x29, #-0x90]
100e33ac8:     	stp	xzr, xzr, [x26, #0x68]
100e33acc:     	mov	x25, x26
100e33ad0:     	str	xzr, [x26, #0x60]
100e33ad4:     	ldr	x8, [x20]
100e33ad8:     	subs	x8, x8, #0x1
100e33adc:     	str	x8, [x20]
100e33ae0:     	b.ne	0x100e33af4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xb68>
100e33ae4:     	ldr	x8, [x20, #0x8]
100e33ae8:     	ldr	x8, [x8, #0x30]
100e33aec:     	mov	x0, x20
100e33af0:     	blr	x8
100e33af4:     	mov	x27, #0x0               ; =0
100e33af8:     	mov	x21, #0x0               ; =0
100e33afc:     	str	xzr, [sp, #0xc0]
100e33b00:     	mov	x19, #0x0               ; =0
100e33b04:     	mov	x9, #0x0                ; =0
100e33b08:     	str	xzr, [sp, #0x90]
100e33b0c:     	mov	x23, #0x0               ; =0
100e33b10:     	mov	x24, #0x0               ; =0
100e33b14:     	mov	w1, #0xea               ; =234
100e33b18:     	mov	x20, x25
100e33b1c:     	b	0x100e341a4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1218>
100e33b20:     	ldr	x8, [x20, #0x8]
100e33b24:     	ldr	x8, [x8, #0x30]
100e33b28:     	mov	x0, x20
100e33b2c:     	blr	x8
100e33b30:     	ldr	x8, [x23]
100e33b34:     	subs	x8, x8, #0x1
100e33b38:     	str	x8, [x23]
100e33b3c:     	b.ne	0x100e339fc <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xa70>
100e33b40:     	ldr	x8, [x23, #0x8]
100e33b44:     	ldr	x8, [x8, #0x30]
100e33b48:     	mov	x0, x23
100e33b4c:     	blr	x8
100e33b50:     	ldr	x1, [sp, #0x88]
100e33b54:     	cbnz	x1, 0x100e33a04 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xa78>
100e33b58:     	mov	x27, #0x0               ; =0
100e33b5c:     	mov	x21, #0x0               ; =0
100e33b60:     	str	xzr, [sp, #0xc0]
100e33b64:     	mov	x19, #0x0               ; =0
100e33b68:     	mov	x9, #0x0                ; =0
100e33b6c:     	str	xzr, [sp, #0x90]
100e33b70:     	mov	x23, #0x0               ; =0
100e33b74:     	mov	x24, #0x0               ; =0
100e33b78:     	ldr	q0, [x26, #0x60]
100e33b7c:     	stur	q0, [x29, #-0xa0]
100e33b80:     	ldr	x8, [x26, #0x70]
100e33b84:     	stur	x8, [x29, #-0x90]
100e33b88:     	stp	xzr, xzr, [x26, #0x68]
100e33b8c:     	str	xzr, [x26, #0x60]
100e33b90:     	mov	x20, x26
100e33b94:     	mov	w1, #0xea               ; =234
100e33b98:     	b	0x100e341a4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1218>
100e33b9c:     	ldr	x9, [x8, #0x70]
100e33ba0:     	cbz	x9, 0x100e33bb8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xc2c>
100e33ba4:     	ldr	x9, [x9]
100e33ba8:     	cbz	x9, 0x100e33bb8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xc2c>
100e33bac:     	mov	x20, x0
100e33bb0:     	blr	x9
100e33bb4:     	b	0x100e33bd0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xc44>
100e33bb8:     	ldr	x8, [x8, #0x68]
100e33bbc:     	cbz	x8, 0x100e33be0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xc54>
100e33bc0:     	ldr	x8, [x8]
100e33bc4:     	cbz	x8, 0x100e33be0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xc54>
100e33bc8:     	mov	x20, x0
100e33bcc:     	blr	x8
100e33bd0:     	cmp	x0, #0x0
100e33bd4:     	b.le	0x100e33be8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xc5c>
100e33bd8:     	mov	w23, #0x1               ; =1
100e33bdc:     	b	0x100e33bec <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xc60>
100e33be0:     	mov	w23, #0x1               ; =1
100e33be4:     	b	0x100e33bf0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xc64>
100e33be8:     	csetm	w23, ne
100e33bec:     	mov	x0, x20
100e33bf0:     	ldr	x8, [x0]
100e33bf4:     	subs	x8, x8, #0x1
100e33bf8:     	str	x8, [x0]
100e33bfc:     	b.ne	0x100e33c0c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xc80>
100e33c00:     	ldr	x8, [x0, #0x8]
100e33c04:     	ldr	x8, [x8, #0x30]
100e33c08:     	blr	x8
100e33c0c:     	cbz	w23, 0x100e33c5c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xcd0>
100e33c10:     	cmn	w23, #0x1
100e33c14:     	b.ne	0x100e33d48 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xdbc>
100e33c18:     	mov	x21, #0x0               ; =0
100e33c1c:     	str	xzr, [sp, #0xc0]
100e33c20:     	mov	x19, #0x0               ; =0
100e33c24:     	mov	x9, #0x0                ; =0
100e33c28:     	str	xzr, [sp, #0x90]
100e33c2c:     	mov	x23, #0x0               ; =0
100e33c30:     	mov	x24, #0x0               ; =0
100e33c34:     	ldr	q0, [x26, #0x60]
100e33c38:     	stur	q0, [x29, #-0xa0]
100e33c3c:     	ldr	x8, [x26, #0x70]
100e33c40:     	stur	x8, [x29, #-0x90]
100e33c44:     	stp	xzr, xzr, [x26, #0x68]
100e33c48:     	str	xzr, [x26, #0x60]
100e33c4c:     	mov	x20, x26
100e33c50:     	mov	w1, #0xeb               ; =235
100e33c54:     	ldr	x27, [sp, #0x88]
100e33c58:     	b	0x100e341a4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1218>
100e33c5c:     	str	xzr, [sp, #0x80]
100e33c60:     	adrp	x24, 0x102623000 <__MergedGlobals.114+0x330>
100e33c64:     	ldr	x2, [x24, #0x2c8]
100e33c68:     	mov	x0, x26
100e33c6c:     	ldr	x1, [sp, #0x88]
100e33c70:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e33c74:     	cbz	x0, 0x100e33e94 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xf08>
100e33c78:     	mov	x20, x0
100e33c7c:     	mov	x0, x26
100e33c80:     	mov	x1, x20
100e33c84:     	bl	0x10256fa2c <_BUILTIN_LEN>
100e33c88:     	mov	x23, x0
100e33c8c:     	ldr	x8, [x20]
100e33c90:     	subs	x8, x8, #0x1
100e33c94:     	str	x8, [x20]
100e33c98:     	b.ne	0x100e33cac <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xd20>
100e33c9c:     	ldr	x8, [x20, #0x8]
100e33ca0:     	ldr	x8, [x8, #0x30]
100e33ca4:     	mov	x0, x20
100e33ca8:     	blr	x8
100e33cac:     	cbz	x23, 0x100e33e08 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xe7c>
100e33cb0:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e33cb4:     	ldr	x2, [x8, #0xeb8]
100e33cb8:     	mov	x0, x26
100e33cbc:     	mov	x1, x27
100e33cc0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e33cc4:     	cbz	x0, 0x100e33ed4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xf48>
100e33cc8:     	mov	x20, x0
100e33ccc:     	str	x23, [sp, #0x78]
100e33cd0:     	mov	x0, x23
100e33cd4:     	mov	x1, x20
100e33cd8:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
100e33cdc:     	mov	x23, x0
100e33ce0:     	ldr	x8, [x20]
100e33ce4:     	subs	x8, x8, #0x1
100e33ce8:     	str	x8, [x20]
100e33cec:     	b.ne	0x100e33d00 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xd74>
100e33cf0:     	ldr	x8, [x20, #0x8]
100e33cf4:     	ldr	x8, [x8, #0x30]
100e33cf8:     	mov	x0, x20
100e33cfc:     	blr	x8
100e33d00:     	cmp	w23, #0x1
100e33d04:     	b.eq	0x100e33f0c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xf80>
100e33d08:     	cmn	w23, #0x1
100e33d0c:     	b.ne	0x100e34064 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x10d8>
100e33d10:     	mov	x21, #0x0               ; =0
100e33d14:     	str	xzr, [sp, #0xc0]
100e33d18:     	mov	x19, #0x0               ; =0
100e33d1c:     	mov	x9, #0x0                ; =0
100e33d20:     	str	xzr, [sp, #0x90]
100e33d24:     	ldr	q0, [x26, #0x60]
100e33d28:     	stur	q0, [x29, #-0xa0]
100e33d2c:     	ldr	x8, [x26, #0x70]
100e33d30:     	stur	x8, [x29, #-0x90]
100e33d34:     	stp	xzr, xzr, [x26, #0x68]
100e33d38:     	str	xzr, [x26, #0x60]
100e33d3c:     	mov	x20, x26
100e33d40:     	mov	w1, #0xf0               ; =240
100e33d44:     	b	0x100e3419c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1210>
100e33d48:     	mov	w8, #0xec               ; =236
100e33d4c:     	str	w8, [x22, #0x28]
100e33d50:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e33d54:     	add	x8, x8, #0x2b0
100e33d58:     	ldp	x2, x8, [x8]
100e33d5c:     	ldr	x3, [x8, #0x18]
100e33d60:     	mov	x0, x26
100e33d64:     	ldr	x1, [sp, #0x88]
100e33d68:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e33d6c:     	mov	x24, x0
100e33d70:     	cbz	x0, 0x100e33dc8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xe3c>
100e33d74:     	mov	x0, x24
100e33d78:     	bl	0x100e250c0 <_CHECK_IF_TRUE>
100e33d7c:     	cbz	w0, 0x100e33e20 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xe94>
100e33d80:     	cmn	w0, #0x1
100e33d84:     	b.ne	0x100e33e78 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xeec>
100e33d88:     	mov	x21, #0x0               ; =0
100e33d8c:     	str	xzr, [sp, #0xc0]
100e33d90:     	mov	x19, #0x0               ; =0
100e33d94:     	mov	x9, #0x0                ; =0
100e33d98:     	str	xzr, [sp, #0x90]
100e33d9c:     	mov	x23, #0x0               ; =0
100e33da0:     	ldr	q0, [x26, #0x60]
100e33da4:     	stur	q0, [x29, #-0xa0]
100e33da8:     	ldr	x8, [x26, #0x70]
100e33dac:     	stur	x8, [x29, #-0x90]
100e33db0:     	stp	xzr, xzr, [x26, #0x68]
100e33db4:     	str	xzr, [x26, #0x60]
100e33db8:     	mov	x20, x26
100e33dbc:     	mov	w1, #0xed               ; =237
100e33dc0:     	ldr	x27, [sp, #0x88]
100e33dc4:     	b	0x100e341a4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1218>
100e33dc8:     	mov	x21, #0x0               ; =0
100e33dcc:     	str	xzr, [sp, #0xc0]
100e33dd0:     	mov	x19, #0x0               ; =0
100e33dd4:     	mov	x9, #0x0                ; =0
100e33dd8:     	str	xzr, [sp, #0x90]
100e33ddc:     	mov	x23, #0x0               ; =0
100e33de0:     	ldr	q0, [x26, #0x60]
100e33de4:     	stur	q0, [x29, #-0xa0]
100e33de8:     	ldr	x8, [x26, #0x70]
100e33dec:     	stur	x8, [x29, #-0x90]
100e33df0:     	stp	xzr, xzr, [x26, #0x68]
100e33df4:     	str	xzr, [x26, #0x60]
100e33df8:     	mov	x20, x26
100e33dfc:     	mov	w1, #0xec               ; =236
100e33e00:     	ldr	x27, [sp, #0x88]
100e33e04:     	b	0x100e341a4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1218>
100e33e08:     	mov	x21, #0x0               ; =0
100e33e0c:     	str	xzr, [sp, #0xc0]
100e33e10:     	mov	x19, #0x0               ; =0
100e33e14:     	mov	x9, #0x0                ; =0
100e33e18:     	str	xzr, [sp, #0x90]
100e33e1c:     	b	0x100e33eac <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xf20>
100e33e20:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e33e24:     	cbz	x0, 0x100e34c58 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1ccc>
100e33e28:     	mov	x1, x0
100e33e2c:     	mov	w8, #0xee               ; =238
100e33e30:     	str	w8, [x22, #0x28]
100e33e34:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e33e38:     	ldr	x2, [x8, #0x2c0]
100e33e3c:     	mov	x0, x26
100e33e40:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e33e44:     	ldr	x27, [sp, #0x88]
100e33e48:     	cbz	x0, 0x100e340d4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1148>
100e33e4c:     	stur	x0, [x29, #-0xa0]
100e33e50:     	sub	x1, x29, #0xa0
100e33e54:     	mov	x0, x26
100e33e58:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e33e5c:     	mov	x21, #0x0               ; =0
100e33e60:     	str	xzr, [sp, #0xc0]
100e33e64:     	mov	x19, #0x0               ; =0
100e33e68:     	mov	x9, #0x0                ; =0
100e33e6c:     	str	xzr, [sp, #0x90]
100e33e70:     	mov	x23, #0x0               ; =0
100e33e74:     	b	0x100e34104 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1178>
100e33e78:     	str	x24, [sp, #0x80]
100e33e7c:     	adrp	x24, 0x102623000 <__MergedGlobals.114+0x330>
100e33e80:     	ldr	x2, [x24, #0x2c8]
100e33e84:     	mov	x0, x26
100e33e88:     	ldr	x1, [sp, #0x88]
100e33e8c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e33e90:     	cbnz	x0, 0x100e33c78 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xcec>
100e33e94:     	mov	x21, #0x0               ; =0
100e33e98:     	str	xzr, [sp, #0xc0]
100e33e9c:     	mov	x19, #0x0               ; =0
100e33ea0:     	mov	x9, #0x0                ; =0
100e33ea4:     	str	xzr, [sp, #0x90]
100e33ea8:     	mov	x23, #0x0               ; =0
100e33eac:     	ldr	q0, [x26, #0x60]
100e33eb0:     	stur	q0, [x29, #-0xa0]
100e33eb4:     	ldr	x8, [x26, #0x70]
100e33eb8:     	stur	x8, [x29, #-0x90]
100e33ebc:     	stp	xzr, xzr, [x26, #0x68]
100e33ec0:     	str	xzr, [x26, #0x60]
100e33ec4:     	mov	x20, x26
100e33ec8:     	mov	w1, #0xef               ; =239
100e33ecc:     	ldp	x24, x27, [sp, #0x80]
100e33ed0:     	b	0x100e341a4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1218>
100e33ed4:     	mov	x21, #0x0               ; =0
100e33ed8:     	str	xzr, [sp, #0xc0]
100e33edc:     	mov	x19, #0x0               ; =0
100e33ee0:     	mov	x9, #0x0                ; =0
100e33ee4:     	str	xzr, [sp, #0x90]
100e33ee8:     	ldr	q0, [x26, #0x60]
100e33eec:     	stur	q0, [x29, #-0xa0]
100e33ef0:     	ldr	x8, [x26, #0x70]
100e33ef4:     	stur	x8, [x29, #-0x90]
100e33ef8:     	stp	xzr, xzr, [x26, #0x68]
100e33efc:     	str	xzr, [x26, #0x60]
100e33f00:     	mov	x20, x26
100e33f04:     	mov	w1, #0xf0               ; =240
100e33f08:     	b	0x100e33ecc <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0xf40>
100e33f0c:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e33f10:     	cbz	x0, 0x100e34db8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1e2c>
100e33f14:     	mov	x20, x0
100e33f18:     	adrp	x24, 0x102622000 <__MergedGlobals.111+0x168>
100e33f1c:     	add	x24, x24, #0xeb8
100e33f20:     	ldr	x19, [x24, #0xc0]
100e33f24:     	ldr	x25, [x24, #0x418]
100e33f28:     	mov	x21, x26
100e33f2c:     	mov	x0, x26
100e33f30:     	mov	w1, #0x3                ; =3
100e33f34:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e33f38:     	mov	x23, x0
100e33f3c:     	ldr	x8, [x25]
100e33f40:     	add	x8, x8, #0x1
100e33f44:     	str	x8, [x25]
100e33f48:     	str	x25, [x0, #0x18]
100e33f4c:     	ldr	x2, [x24]
100e33f50:     	mov	x0, x26
100e33f54:     	mov	x1, x27
100e33f58:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e33f5c:     	cbz	x0, 0x100e34110 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1184>
100e33f60:     	mov	x24, x0
100e33f64:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e33f68:     	add	x27, x27, #0xf78
100e33f6c:     	ldr	x2, [x27, #0x48]
100e33f70:     	mov	x0, x21
100e33f74:     	mov	x1, x24
100e33f78:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e33f7c:     	mov	x25, x0
100e33f80:     	ldr	x8, [x24]
100e33f84:     	subs	x8, x8, #0x1
100e33f88:     	str	x8, [x24]
100e33f8c:     	b.ne	0x100e33fa0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1014>
100e33f90:     	ldr	x8, [x24, #0x8]
100e33f94:     	ldr	x8, [x8, #0x30]
100e33f98:     	mov	x0, x24
100e33f9c:     	blr	x8
100e33fa0:     	mov	x21, x26
100e33fa4:     	cbz	x25, 0x100e34110 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1184>
100e33fa8:     	str	x25, [x23, #0x20]
100e33fac:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e33fb0:     	ldr	x8, [x8, #0x2d8]
100e33fb4:     	ldr	x9, [x8]
100e33fb8:     	add	x9, x9, #0x1
100e33fbc:     	str	x9, [x8]
100e33fc0:     	str	x8, [x23, #0x28]
100e33fc4:     	ldr	x0, [x27, #0x48]
100e33fc8:     	mov	x1, x23
100e33fcc:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e33fd0:     	mov	x24, x0
100e33fd4:     	ldr	x8, [x23]
100e33fd8:     	subs	x8, x8, #0x1
100e33fdc:     	str	x8, [x23]
100e33fe0:     	b.ne	0x100e33ff4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1068>
100e33fe4:     	ldr	x8, [x23, #0x8]
100e33fe8:     	ldr	x8, [x8, #0x30]
100e33fec:     	mov	x0, x23
100e33ff0:     	blr	x8
100e33ff4:     	mov	w8, #0xf1               ; =241
100e33ff8:     	str	w8, [x22, #0x28]
100e33ffc:     	stp	x19, x24, [x29, #-0x80]
100e34000:     	sub	x2, x29, #0x80
100e34004:     	mov	x0, x21
100e34008:     	mov	x1, x20
100e3400c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e34010:     	mov	x20, x0
100e34014:     	ldr	x8, [x24]
100e34018:     	subs	x8, x8, #0x1
100e3401c:     	str	x8, [x24]
100e34020:     	b.ne	0x100e34034 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x10a8>
100e34024:     	ldr	x8, [x24, #0x8]
100e34028:     	ldr	x8, [x8, #0x30]
100e3402c:     	mov	x0, x24
100e34030:     	blr	x8
100e34034:     	cbz	x20, 0x100e34168 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x11dc>
100e34038:     	stur	x20, [x29, #-0xa0]
100e3403c:     	sub	x1, x29, #0xa0
100e34040:     	mov	x20, x21
100e34044:     	mov	x0, x21
100e34048:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e3404c:     	mov	x21, #0x0               ; =0
100e34050:     	str	xzr, [sp, #0xc0]
100e34054:     	mov	x19, #0x0               ; =0
100e34058:     	mov	x9, #0x0                ; =0
100e3405c:     	str	xzr, [sp, #0x90]
100e34060:     	b	0x100e34198 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x120c>
100e34064:     	mov	x0, x26
100e34068:     	mov	x1, #0x0                ; =0
100e3406c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e34070:     	str	x0, [sp, #0x90]
100e34074:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e34078:     	add	x28, x28, #0xf78
100e3407c:     	ldr	x19, [x28, #0x10]
100e34080:     	ldr	x8, [x19]
100e34084:     	add	x8, x8, #0x2
100e34088:     	str	x8, [x19]
100e3408c:     	ldr	x2, [x24, #0x2c8]
100e34090:     	mov	x0, x26
100e34094:     	ldr	x27, [sp, #0x88]
100e34098:     	mov	x1, x27
100e3409c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e340a0:     	cbnz	x0, 0x100e34478 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x14ec>
100e340a4:     	mov	x21, #0x0               ; =0
100e340a8:     	str	xzr, [sp, #0xc0]
100e340ac:     	ldr	q0, [x26, #0x60]
100e340b0:     	stur	q0, [x29, #-0xa0]
100e340b4:     	ldr	x8, [x26, #0x70]
100e340b8:     	stur	x8, [x29, #-0x90]
100e340bc:     	stp	xzr, xzr, [x26, #0x68]
100e340c0:     	str	xzr, [x26, #0x60]
100e340c4:     	mov	x20, x26
100e340c8:     	mov	w1, #0xf8               ; =248
100e340cc:     	mov	x9, x19
100e340d0:     	b	0x100e341a0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1214>
100e340d4:     	mov	x21, #0x0               ; =0
100e340d8:     	str	xzr, [sp, #0xc0]
100e340dc:     	mov	x19, #0x0               ; =0
100e340e0:     	mov	x9, #0x0                ; =0
100e340e4:     	str	xzr, [sp, #0x90]
100e340e8:     	mov	x23, #0x0               ; =0
100e340ec:     	ldr	q0, [x26, #0x60]
100e340f0:     	stur	q0, [x29, #-0xa0]
100e340f4:     	ldr	x8, [x26, #0x70]
100e340f8:     	stur	x8, [x29, #-0x90]
100e340fc:     	stp	xzr, xzr, [x26, #0x68]
100e34100:     	str	xzr, [x26, #0x60]
100e34104:     	mov	x20, x26
100e34108:     	mov	w1, #0xee               ; =238
100e3410c:     	b	0x100e341a4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1218>
100e34110:     	ldr	q0, [x21, #0x60]
100e34114:     	stur	q0, [x29, #-0xa0]
100e34118:     	ldr	x8, [x21, #0x70]
100e3411c:     	stur	x8, [x29, #-0x90]
100e34120:     	stp	xzr, xzr, [x21, #0x68]
100e34124:     	mov	x20, x21
100e34128:     	str	xzr, [x21, #0x60]
100e3412c:     	ldr	x8, [x23]
100e34130:     	subs	x8, x8, #0x1
100e34134:     	str	x8, [x23]
100e34138:     	b.ne	0x100e3414c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x11c0>
100e3413c:     	ldr	x8, [x23, #0x8]
100e34140:     	ldr	x8, [x8, #0x30]
100e34144:     	mov	x0, x23
100e34148:     	blr	x8
100e3414c:     	mov	x21, #0x0               ; =0
100e34150:     	str	xzr, [sp, #0xc0]
100e34154:     	mov	x19, #0x0               ; =0
100e34158:     	mov	x9, #0x0                ; =0
100e3415c:     	str	xzr, [sp, #0x90]
100e34160:     	mov	w1, #0xf3               ; =243
100e34164:     	b	0x100e3419c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1210>
100e34168:     	str	xzr, [sp, #0xc0]
100e3416c:     	mov	x19, #0x0               ; =0
100e34170:     	mov	x9, #0x0                ; =0
100e34174:     	str	xzr, [sp, #0x90]
100e34178:     	mov	x20, x21
100e3417c:     	mov	x21, #0x0               ; =0
100e34180:     	ldr	q0, [x20, #0x60]
100e34184:     	stur	q0, [x29, #-0xa0]
100e34188:     	ldr	x8, [x20, #0x70]
100e3418c:     	stur	x8, [x29, #-0x90]
100e34190:     	stp	xzr, xzr, [x20, #0x68]
100e34194:     	str	xzr, [x20, #0x60]
100e34198:     	mov	w1, #0xf1               ; =241
100e3419c:     	ldr	x27, [sp, #0x88]
100e341a0:     	ldp	x23, x24, [sp, #0x78]
100e341a4:     	str	x9, [sp, #0xb8]
100e341a8:     	ldur	q0, [x29, #-0xa0]
100e341ac:     	stur	q0, [x29, #-0xc0]
100e341b0:     	ldur	x8, [x29, #-0x90]
100e341b4:     	stur	x8, [x29, #-0xb0]
100e341b8:     	stp	xzr, xzr, [x29, #-0x98]
100e341bc:     	stur	xzr, [x29, #-0xa0]
100e341c0:     	mov	x26, x20
100e341c4:     	ldr	x25, [x20, #0x140]
100e341c8:     	cbz	x25, 0x100e341d8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x124c>
100e341cc:     	ldr	x8, [x25]
100e341d0:     	add	x8, x8, #0x1
100e341d4:     	str	x8, [x25]
100e341d8:     	ldur	x20, [x29, #-0xb0]
100e341dc:     	mov	x0, x22
100e341e0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e341e4:     	cbz	x20, 0x100e341f8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x126c>
100e341e8:     	str	x20, [x0, #0x10]
100e341ec:     	ldr	x8, [x20]
100e341f0:     	add	x8, x8, #0x1
100e341f4:     	str	x8, [x20]
100e341f8:     	ldur	x8, [x29, #-0xb0]
100e341fc:     	ldr	x28, [sp, #0x90]
100e34200:     	cbz	x8, 0x100e3422c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x12a0>
100e34204:     	ldr	x9, [x8]
100e34208:     	subs	x9, x9, #0x1
100e3420c:     	str	x9, [x8]
100e34210:     	b.ne	0x100e3422c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x12a0>
100e34214:     	ldr	x9, [x8, #0x8]
100e34218:     	ldr	x9, [x9, #0x30]
100e3421c:     	mov	x20, x0
100e34220:     	mov	x0, x8
100e34224:     	blr	x9
100e34228:     	mov	x0, x20
100e3422c:     	stur	x0, [x29, #-0xb0]
100e34230:     	sub	x1, x29, #0xc0
100e34234:     	mov	x0, x26
100e34238:     	bl	0x100e285a8 <_PUBLISH_CURRENT_EXCEPTION>
100e3423c:     	ldr	x8, [x26, #0x140]
100e34240:     	ldr	x20, [x8, #0x8]
100e34244:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e34248:     	cbz	x0, 0x100e34458 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x14cc>
100e3424c:     	mov	x2, x0
100e34250:     	mov	x0, x26
100e34254:     	mov	x1, x20
100e34258:     	bl	0x100e286e8 <_EXCEPTION_MATCH_BOOL>
100e3425c:     	cbz	w0, 0x100e3428c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1300>
100e34260:     	cmn	w0, #0x1
100e34264:     	mov	x20, x28
100e34268:     	b.ne	0x100e34308 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x137c>
100e3426c:     	ldr	q0, [x26, #0x60]
100e34270:     	stur	q0, [x29, #-0xa0]
100e34274:     	ldr	x8, [x26, #0x70]
100e34278:     	stur	x8, [x29, #-0x90]
100e3427c:     	stp	xzr, xzr, [x26, #0x68]
100e34280:     	str	xzr, [x26, #0x60]
100e34284:     	mov	w1, #0x103              ; =259
100e34288:     	b	0x100e3435c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x13d0>
100e3428c:     	ldr	x8, [x26, #0x140]
100e34290:     	ldr	x1, [x8, #0x8]
100e34294:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e34298:     	ldr	x8, [x8, #0xe0]
100e3429c:     	ldr	x2, [x8]
100e342a0:     	mov	x0, x26
100e342a4:     	bl	0x100e286e8 <_EXCEPTION_MATCH_BOOL>
100e342a8:     	cbz	w0, 0x100e34328 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x139c>
100e342ac:     	ldr	x20, [x26, #0x140]
100e342b0:     	ldr	x8, [x20]
100e342b4:     	add	x8, x8, #0x1
100e342b8:     	str	x8, [x20]
100e342bc:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e342c0:     	cbz	x0, 0x100e3484c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x18c0>
100e342c4:     	mov	x1, x0
100e342c8:     	mov	w8, #0x106              ; =262
100e342cc:     	str	w8, [x22, #0x28]
100e342d0:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e342d4:     	ldr	x2, [x8, #0x300]
100e342d8:     	mov	x0, x26
100e342dc:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e342e0:     	cbz	x0, 0x100e34364 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x13d8>
100e342e4:     	stur	x0, [x29, #-0xa0]
100e342e8:     	ldr	x8, [x20]
100e342ec:     	add	x8, x8, #0x1
100e342f0:     	str	x8, [x20]
100e342f4:     	sub	x1, x29, #0xa0
100e342f8:     	mov	x0, x26
100e342fc:     	mov	x2, x20
100e34300:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
100e34304:     	b	0x100e3437c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x13f0>
100e34308:     	sub	x1, x29, #0xa0
100e3430c:     	mov	x0, x26
100e34310:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e34314:     	tbnz	w0, #0x0, 0x100e3433c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x13b0>
100e34318:     	mov	w1, #0x104              ; =260
100e3431c:     	ldur	x8, [x29, #-0x90]
100e34320:     	cbnz	x8, 0x100e34348 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x13bc>
100e34324:     	b	0x100e3435c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x13d0>
100e34328:     	sub	x1, x29, #0xa0
100e3432c:     	mov	x0, x26
100e34330:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e34334:     	mov	x20, x28
100e34338:     	tbz	w0, #0x0, 0x100e348ec <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1960>
100e3433c:     	mov	w1, #0x0                ; =0
100e34340:     	ldur	x8, [x29, #-0x90]
100e34344:     	cbz	x8, 0x100e3435c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x13d0>
100e34348:     	ldr	x9, [x8, #0x18]
100e3434c:     	cmp	x9, x22
100e34350:     	b.ne	0x100e3435c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x13d0>
100e34354:     	ldr	w8, [x8, #0x24]
100e34358:     	str	w8, [x22, #0x28]
100e3435c:     	ldr	x9, [sp, #0xa8]
100e34360:     	b	0x100e343d4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1448>
100e34364:     	ldr	q0, [x26, #0x60]
100e34368:     	stur	q0, [x29, #-0xa0]
100e3436c:     	ldr	x8, [x26, #0x70]
100e34370:     	stur	x8, [x29, #-0x90]
100e34374:     	stp	xzr, xzr, [x26, #0x68]
100e34378:     	str	xzr, [x26, #0x60]
100e3437c:     	ldur	q0, [x29, #-0xa0]
100e34380:     	stur	q0, [x29, #-0xe0]
100e34384:     	ldur	x8, [x29, #-0x90]
100e34388:     	stur	x8, [x29, #-0xd0]
100e3438c:     	stp	xzr, xzr, [x29, #-0x98]
100e34390:     	stur	xzr, [x29, #-0xa0]
100e34394:     	ldr	x8, [x20]
100e34398:     	subs	x8, x8, #0x1
100e3439c:     	str	x8, [x20]
100e343a0:     	ldr	x9, [sp, #0xa8]
100e343a4:     	b.ne	0x100e343bc <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1430>
100e343a8:     	ldr	x8, [x20, #0x8]
100e343ac:     	ldr	x8, [x8, #0x30]
100e343b0:     	mov	x0, x20
100e343b4:     	blr	x8
100e343b8:     	ldr	x9, [sp, #0xa8]
100e343bc:     	ldur	q0, [x29, #-0xe0]
100e343c0:     	stur	q0, [x29, #-0xa0]
100e343c4:     	ldur	x8, [x29, #-0xd0]
100e343c8:     	stur	x8, [x29, #-0x90]
100e343cc:     	mov	w1, #0x106              ; =262
100e343d0:     	mov	x20, x28
100e343d4:     	ldur	q0, [x29, #-0xa0]
100e343d8:     	str	q0, [sp, #0xf0]
100e343dc:     	ldur	x8, [x29, #-0x90]
100e343e0:     	str	x8, [sp, #0x100]
100e343e4:     	stp	xzr, xzr, [x29, #-0x98]
100e343e8:     	stur	xzr, [x29, #-0xa0]
100e343ec:     	ldr	x0, [x26, #0x140]
100e343f0:     	str	x25, [x26, #0x140]
100e343f4:     	cbz	x0, 0x100e34420 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1494>
100e343f8:     	ldr	x8, [x0]
100e343fc:     	subs	x8, x8, #0x1
100e34400:     	str	x8, [x0]
100e34404:     	b.ne	0x100e34420 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1494>
100e34408:     	ldr	x8, [x0, #0x8]
100e3440c:     	ldr	x8, [x8, #0x30]
100e34410:     	mov	x25, x1
100e34414:     	blr	x8
100e34418:     	mov	x1, x25
100e3441c:     	ldr	x9, [sp, #0xa8]
100e34420:     	mov	x12, #0x0               ; =0
100e34424:     	mov	x25, #0x0               ; =0
100e34428:     	ldr	q0, [sp, #0xf0]
100e3442c:     	stur	q0, [x29, #-0xa0]
100e34430:     	ldr	x8, [sp, #0x100]
100e34434:     	stur	x8, [x29, #-0x90]
100e34438:     	ldp	x10, x11, [sp, #0xb8]
100e3443c:     	b	0x100e332a4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x318>
100e34440:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e34444:     	ldr	x2, [x8, #0xf38]
100e34448:     	sub	x1, x29, #0xa0
100e3444c:     	mov	x0, x26
100e34450:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e34454:     	b	0x100e33904 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x978>
100e34458:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e3445c:     	ldr	x2, [x8, #0xf38]
100e34460:     	sub	x1, x29, #0xa0
100e34464:     	mov	x0, x26
100e34468:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e3446c:     	mov	w1, #0x103              ; =259
100e34470:     	ldr	x9, [sp, #0xa8]
100e34474:     	b	0x100e343d0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1444>
100e34478:     	mov	x20, x0
100e3447c:     	mov	x21, x26
100e34480:     	bl	0x1024c22e4 <_MAKE_ITERATOR>
100e34484:     	mov	x27, x0
100e34488:     	ldr	x8, [x20]
100e3448c:     	subs	x8, x8, #0x1
100e34490:     	str	x8, [x20]
100e34494:     	b.ne	0x100e344a8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x151c>
100e34498:     	ldr	x8, [x20, #0x8]
100e3449c:     	ldr	x8, [x8, #0x30]
100e344a0:     	mov	x0, x20
100e344a4:     	blr	x8
100e344a8:     	cbz	x27, 0x100e3481c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1890>
100e344ac:     	ldr	x8, [sp, #0x98]
100e344b0:     	cbz	x8, 0x100e34864 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x18d8>
100e344b4:     	stp	xzr, x19, [sp, #0xb0]
100e344b8:     	str	xzr, [sp, #0xc0]
100e344bc:     	ldr	x8, [x27, #0x8]
100e344c0:     	ldr	x8, [x8, #0xe0]
100e344c4:     	cbz	x8, 0x100e351e8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x225c>
100e344c8:     	mov	x0, x27
100e344cc:     	blr	x8
100e344d0:     	cbz	x0, 0x100e351f8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x226c>
100e344d4:     	mov	x25, x0
100e344d8:     	ldr	x8, [sp, #0xc0]
100e344dc:     	cbz	x8, 0x100e34538 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x15ac>
100e344e0:     	ldr	x9, [sp, #0xc0]
100e344e4:     	ldr	x8, [x9]
100e344e8:     	subs	x8, x8, #0x1
100e344ec:     	str	x8, [x9]
100e344f0:     	b.ne	0x100e34504 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1578>
100e344f4:     	ldr	x0, [sp, #0xc0]
100e344f8:     	ldr	x8, [x0, #0x8]
100e344fc:     	ldr	x8, [x8, #0x30]
100e34500:     	blr	x8
100e34504:     	ldr	x8, [x25]
100e34508:     	add	x8, x8, #0x1
100e3450c:     	str	x8, [x25]
100e34510:     	ldr	x9, [sp, #0xc0]
100e34514:     	ldr	x8, [x9]
100e34518:     	subs	x8, x8, #0x1
100e3451c:     	str	x8, [x9]
100e34520:     	b.ne	0x100e34544 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x15b8>
100e34524:     	ldr	x0, [sp, #0xc0]
100e34528:     	ldr	x8, [x0, #0x8]
100e3452c:     	ldr	x8, [x8, #0x30]
100e34530:     	blr	x8
100e34534:     	b	0x100e34544 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x15b8>
100e34538:     	ldr	x8, [x25]
100e3453c:     	add	x8, x8, #0x1
100e34540:     	str	x8, [x25]
100e34544:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e34548:     	ldr	x2, [x8, #0xf68]
100e3454c:     	mov	x0, x21
100e34550:     	ldr	x1, [sp, #0x98]
100e34554:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e34558:     	cbz	x0, 0x100e34900 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1974>
100e3455c:     	mov	x20, x0
100e34560:     	mov	w8, #0xf9               ; =249
100e34564:     	str	w8, [x22, #0x28]
100e34568:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e3456c:     	ldr	x2, [x8, #0x2e0]
100e34570:     	mov	x0, x21
100e34574:     	mov	x1, x25
100e34578:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e3457c:     	cbz	x0, 0x100e34a30 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1aa4>
100e34580:     	mov	x23, x0
100e34584:     	bl	0x100e250c0 <_CHECK_IF_TRUE>
100e34588:     	cmp	w0, #0x1
100e3458c:     	b.eq	0x100e345c8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x163c>
100e34590:     	cmn	w0, #0x1
100e34594:     	b.eq	0x100e34c94 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1d08>
100e34598:     	ldr	x8, [x23]
100e3459c:     	subs	x8, x8, #0x1
100e345a0:     	str	x8, [x23]
100e345a4:     	b.ne	0x100e345b8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x162c>
100e345a8:     	ldr	x8, [x23, #0x8]
100e345ac:     	ldr	x8, [x8, #0x30]
100e345b0:     	mov	x0, x23
100e345b4:     	blr	x8
100e345b8:     	ldr	x23, [x28, #0x48]
100e345bc:     	ldr	x8, [x23]
100e345c0:     	add	x8, x8, #0x1
100e345c4:     	str	x8, [x23]
100e345c8:     	mov	w8, #0xf9               ; =249
100e345cc:     	str	w8, [x22, #0x28]
100e345d0:     	mov	x0, x21
100e345d4:     	mov	x1, x20
100e345d8:     	mov	x2, x23
100e345dc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e345e0:     	mov	x26, x0
100e345e4:     	ldr	x8, [x20]
100e345e8:     	subs	x8, x8, #0x1
100e345ec:     	str	x8, [x20]
100e345f0:     	b.eq	0x100e3460c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1680>
100e345f4:     	ldr	x8, [x23]
100e345f8:     	subs	x8, x8, #0x1
100e345fc:     	str	x8, [x23]
100e34600:     	b.eq	0x100e3462c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x16a0>
100e34604:     	cbnz	x26, 0x100e34640 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x16b4>
100e34608:     	b	0x100e34900 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1974>
100e3460c:     	ldr	x8, [x20, #0x8]
100e34610:     	ldr	x8, [x8, #0x30]
100e34614:     	mov	x0, x20
100e34618:     	blr	x8
100e3461c:     	ldr	x8, [x23]
100e34620:     	subs	x8, x8, #0x1
100e34624:     	str	x8, [x23]
100e34628:     	b.ne	0x100e34604 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1678>
100e3462c:     	ldr	x8, [x23, #0x8]
100e34630:     	ldr	x8, [x8, #0x30]
100e34634:     	mov	x0, x23
100e34638:     	blr	x8
100e3463c:     	cbz	x26, 0x100e34900 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1974>
100e34640:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e34644:     	ldr	x2, [x8, #0xf28]
100e34648:     	mov	x0, x21
100e3464c:     	mov	x1, x26
100e34650:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e34654:     	mov	x20, x0
100e34658:     	ldr	x8, [x26]
100e3465c:     	subs	x8, x8, #0x1
100e34660:     	str	x8, [x26]
100e34664:     	b.ne	0x100e34678 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x16ec>
100e34668:     	ldr	x8, [x26, #0x8]
100e3466c:     	ldr	x8, [x8, #0x30]
100e34670:     	mov	x0, x26
100e34674:     	blr	x8
100e34678:     	cbz	x20, 0x100e34900 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1974>
100e3467c:     	mov	w8, #0xf9               ; =249
100e34680:     	str	w8, [x22, #0x28]
100e34684:     	mov	x0, x21
100e34688:     	mov	x1, x20
100e3468c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e34690:     	mov	x24, x0
100e34694:     	ldr	x8, [x20]
100e34698:     	subs	x8, x8, #0x1
100e3469c:     	str	x8, [x20]
100e346a0:     	b.ne	0x100e346b4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1728>
100e346a4:     	ldr	x8, [x20, #0x8]
100e346a8:     	ldr	x8, [x8, #0x30]
100e346ac:     	mov	x0, x20
100e346b0:     	blr	x8
100e346b4:     	cbz	x24, 0x100e34900 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1974>
100e346b8:     	ldr	x8, [sp, #0xb0]
100e346bc:     	cbz	x8, 0x100e346e4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1758>
100e346c0:     	ldr	x9, [sp, #0xb0]
100e346c4:     	ldr	x8, [x9]
100e346c8:     	subs	x8, x8, #0x1
100e346cc:     	str	x8, [x9]
100e346d0:     	b.ne	0x100e346e4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1758>
100e346d4:     	ldr	x0, [sp, #0xb0]
100e346d8:     	ldr	x8, [x0, #0x8]
100e346dc:     	ldr	x8, [x8, #0x30]
100e346e0:     	blr	x8
100e346e4:     	mov	x0, x24
100e346e8:     	bl	0x100e250c0 <_CHECK_IF_TRUE>
100e346ec:     	cbz	w0, 0x100e346fc <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1770>
100e346f0:     	cmn	w0, #0x1
100e346f4:     	b.ne	0x100e34724 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1798>
100e346f8:     	b	0x100e34cf0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1d64>
100e346fc:     	ldr	x8, [sp, #0xb8]
100e34700:     	cbz	x8, 0x100e34d40 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1db4>
100e34704:     	ldr	x8, [sp, #0xb8]
100e34708:     	stur	x8, [x29, #-0x80]
100e3470c:     	ldr	x1, [x28, #0x18]
100e34710:     	sub	x0, x29, #0x80
100e34714:     	bl	0x102579a8c <_INPLACE_OPERATION_ADD_OBJECT_LONG>
100e34718:     	tbz	w0, #0x0, 0x100e34d98 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1e0c>
100e3471c:     	ldur	x8, [x29, #-0x80]
100e34720:     	str	x8, [sp, #0xb8]
100e34724:     	cbz	x19, 0x100e34a6c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1ae0>
100e34728:     	stur	x19, [x29, #-0x80]
100e3472c:     	mov	x0, x21
100e34730:     	mov	x1, x24
100e34734:     	bl	0x10256fa2c <_BUILTIN_LEN>
100e34738:     	cbz	x0, 0x100e349e4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1a58>
100e3473c:     	mov	x20, x0
100e34740:     	sub	x0, x29, #0x80
100e34744:     	mov	x1, x20
100e34748:     	bl	0x102579a8c <_INPLACE_OPERATION_ADD_OBJECT_LONG>
100e3474c:     	mov	x23, x0
100e34750:     	ldr	x8, [x20]
100e34754:     	subs	x8, x8, #0x1
100e34758:     	str	x8, [x20]
100e3475c:     	b.ne	0x100e34770 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x17e4>
100e34760:     	ldr	x8, [x20, #0x8]
100e34764:     	ldr	x8, [x8, #0x30]
100e34768:     	mov	x0, x20
100e3476c:     	blr	x8
100e34770:     	tbz	w23, #0x0, 0x100e349e4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1a58>
100e34774:     	ldur	x19, [x29, #-0x80]
100e34778:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e3477c:     	ldr	x2, [x8, #0xeb0]
100e34780:     	mov	x0, x21
100e34784:     	ldr	x1, [sp, #0x98]
100e34788:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e3478c:     	cbz	x0, 0x100e34a10 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1a84>
100e34790:     	mov	x20, x0
100e34794:     	mov	x0, x19
100e34798:     	mov	x1, x20
100e3479c:     	bl	0x102587508 <_RICH_COMPARE_GT_NBOOL_OBJECT_OBJECT>
100e347a0:     	mov	x23, x0
100e347a4:     	ldr	x8, [x20]
100e347a8:     	subs	x8, x8, #0x1
100e347ac:     	str	x8, [x20]
100e347b0:     	b.ne	0x100e347c4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1838>
100e347b4:     	ldr	x8, [x20, #0x8]
100e347b8:     	ldr	x8, [x8, #0x30]
100e347bc:     	mov	x0, x20
100e347c0:     	blr	x8
100e347c4:     	cmp	w23, #0x1
100e347c8:     	b.eq	0x100e34ac4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1b38>
100e347cc:     	cmn	w23, #0x1
100e347d0:     	b.eq	0x100e34a10 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1a84>
100e347d4:     	ldr	x8, [sp, #0x90]
100e347d8:     	cbz	x8, 0x100e34c00 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1c74>
100e347dc:     	ldr	x0, [sp, #0x90]
100e347e0:     	mov	x1, x24
100e347e4:     	bl	0x102411a30 <_LIST_APPEND0>
100e347e8:     	mov	x0, x21
100e347ec:     	bl	0x100e2d120 <_CONSIDER_THREADING>
100e347f0:     	str	x24, [sp, #0xb0]
100e347f4:     	str	x25, [sp, #0xc0]
100e347f8:     	tbnz	w0, #0x0, 0x100e344bc <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1530>
100e347fc:     	ldr	q0, [x21, #0x60]
100e34800:     	stur	q0, [x29, #-0xa0]
100e34804:     	ldr	x8, [x21, #0x70]
100e34808:     	stur	x8, [x29, #-0x90]
100e3480c:     	stp	xzr, xzr, [x21, #0x68]
100e34810:     	str	xzr, [x21, #0x60]
100e34814:     	mov	w26, #0xf8              ; =248
100e34818:     	b	0x100e34f28 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1f9c>
100e3481c:     	str	xzr, [sp, #0xc0]
100e34820:     	mov	x20, x21
100e34824:     	mov	x21, #0x0               ; =0
100e34828:     	ldr	q0, [x20, #0x60]
100e3482c:     	stur	q0, [x29, #-0xa0]
100e34830:     	ldr	x8, [x20, #0x70]
100e34834:     	stur	x8, [x29, #-0x90]
100e34838:     	stp	xzr, xzr, [x20, #0x68]
100e3483c:     	str	xzr, [x20, #0x60]
100e34840:     	mov	w1, #0xf8               ; =248
100e34844:     	mov	x9, x19
100e34848:     	b	0x100e3419c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1210>
100e3484c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e34850:     	ldr	x2, [x8, #0xf38]
100e34854:     	sub	x1, x29, #0xa0
100e34858:     	mov	x0, x26
100e3485c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e34860:     	b	0x100e3437c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x13f0>
100e34864:     	ldr	x8, [x27, #0x8]
100e34868:     	ldr	x8, [x8, #0xe0]
100e3486c:     	cbz	x8, 0x100e351e0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2254>
100e34870:     	mov	x0, x27
100e34874:     	blr	x8
100e34878:     	cbz	x0, 0x100e34924 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1998>
100e3487c:     	mov	x25, x0
100e34880:     	ldr	x8, [x0]
100e34884:     	add	x8, x8, #0x1
100e34888:     	str	x8, [x0]
100e3488c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e34890:     	ldr	x2, [x8, #0x150]
100e34894:     	sub	x1, x29, #0xa0
100e34898:     	mov	x0, x21
100e3489c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e348a0:     	ldur	x8, [x29, #-0xa0]
100e348a4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e348a8:     	ldr	x9, [x9, #0x388]
100e348ac:     	cmp	x8, x9
100e348b0:     	b.eq	0x100e348d0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1944>
100e348b4:     	cbz	x8, 0x100e348d0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1944>
100e348b8:     	sub	x8, x29, #0xa0
100e348bc:     	sub	x1, x29, #0xa0
100e348c0:     	orr	x2, x8, #0x8
100e348c4:     	add	x3, x8, #0x10
100e348c8:     	mov	x0, x21
100e348cc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e348d0:     	ldur	x1, [x29, #-0x98]
100e348d4:     	ldr	x0, [x21, #0x140]
100e348d8:     	bl	0x100e26d6c <_CHAIN_EXCEPTION>
100e348dc:     	mov	x24, #0x0               ; =0
100e348e0:     	mov	w26, #0xf9              ; =249
100e348e4:     	str	x19, [sp, #0xb8]
100e348e8:     	b	0x100e34f28 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1f9c>
100e348ec:     	mov	w1, #0xe9               ; =233
100e348f0:     	ldur	x8, [x29, #-0x90]
100e348f4:     	cbnz	x8, 0x100e34348 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x13bc>
100e348f8:     	b	0x100e3435c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x13d0>
100e348fc:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100e34900:     	ldr	q0, [x21, #0x60]
100e34904:     	stur	q0, [x29, #-0xa0]
100e34908:     	ldr	x8, [x21, #0x70]
100e3490c:     	stur	x8, [x29, #-0x90]
100e34910:     	stp	xzr, xzr, [x21, #0x68]
100e34914:     	str	xzr, [x21, #0x60]
100e34918:     	mov	w26, #0xf9              ; =249
100e3491c:     	ldr	x24, [sp, #0xb0]
100e34920:     	b	0x100e34f28 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1f9c>
100e34924:     	mov	x0, x21
100e34928:     	bl	0x100e2c298 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e3492c:     	str	xzr, [sp, #0xb0]
100e34930:     	tbz	w0, #0x0, 0x100e34a04 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1a78>
100e34934:     	mov	w20, #0x1               ; =1
100e34938:     	ldr	x8, [sp, #0xb0]
100e3493c:     	stp	x19, x8, [sp, #0xb8]
100e34940:     	ldr	x8, [x27]
100e34944:     	subs	x8, x8, #0x1
100e34948:     	str	x8, [x27]
100e3494c:     	b.ne	0x100e34960 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x19d4>
100e34950:     	ldr	x8, [x27, #0x8]
100e34954:     	ldr	x8, [x8, #0x30]
100e34958:     	mov	x0, x27
100e3495c:     	blr	x8
100e34960:     	ldr	x8, [sp, #0x90]
100e34964:     	cbnz	x8, 0x100e34dec <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1e60>
100e34968:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e3496c:     	ldr	x2, [x8, #0x2f8]
100e34970:     	sub	x1, x29, #0xa0
100e34974:     	mov	x0, x21
100e34978:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e3497c:     	ldur	x8, [x29, #-0xa0]
100e34980:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e34984:     	ldr	x9, [x9, #0x388]
100e34988:     	cmp	x8, x9
100e3498c:     	b.eq	0x100e349ac <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1a20>
100e34990:     	cbz	x8, 0x100e349ac <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1a20>
100e34994:     	sub	x8, x29, #0xa0
100e34998:     	sub	x1, x29, #0xa0
100e3499c:     	orr	x2, x8, #0x8
100e349a0:     	add	x3, x8, #0x10
100e349a4:     	mov	x0, x21
100e349a8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e349ac:     	ldur	x1, [x29, #-0x98]
100e349b0:     	mov	x26, x21
100e349b4:     	ldr	x0, [x21, #0x140]
100e349b8:     	bl	0x100e26d6c <_CHAIN_EXCEPTION>
100e349bc:     	mov	x12, #0x0               ; =0
100e349c0:     	mov	x25, #0x0               ; =0
100e349c4:     	mov	x20, #0x0               ; =0
100e349c8:     	mov	w1, #0x108              ; =264
100e349cc:     	ldr	x9, [sp, #0xa8]
100e349d0:     	ldp	x24, x27, [sp, #0x80]
100e349d4:     	ldr	x23, [sp, #0x78]
100e349d8:     	ldp	x21, x10, [sp, #0xb0]
100e349dc:     	ldr	x11, [sp, #0xc0]
100e349e0:     	b	0x100e332a4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x318>
100e349e4:     	ldr	q0, [x21, #0x60]
100e349e8:     	stur	q0, [x29, #-0xa0]
100e349ec:     	ldr	x8, [x21, #0x70]
100e349f0:     	stur	x8, [x29, #-0x90]
100e349f4:     	stp	xzr, xzr, [x21, #0x68]
100e349f8:     	str	xzr, [x21, #0x60]
100e349fc:     	mov	w26, #0xfc              ; =252
100e34a00:     	b	0x100e34f28 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1f9c>
100e34a04:     	ldr	x8, [sp, #0xb0]
100e34a08:     	stp	x19, x8, [sp, #0xb8]
100e34a0c:     	b	0x100e35238 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x22ac>
100e34a10:     	ldr	q0, [x21, #0x60]
100e34a14:     	stur	q0, [x29, #-0xa0]
100e34a18:     	ldr	x8, [x21, #0x70]
100e34a1c:     	stur	x8, [x29, #-0x90]
100e34a20:     	stp	xzr, xzr, [x21, #0x68]
100e34a24:     	str	xzr, [x21, #0x60]
100e34a28:     	mov	w26, #0xfd              ; =253
100e34a2c:     	b	0x100e34f28 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1f9c>
100e34a30:     	ldr	q0, [x21, #0x60]
100e34a34:     	stur	q0, [x29, #-0xa0]
100e34a38:     	ldr	x8, [x21, #0x70]
100e34a3c:     	stur	x8, [x29, #-0x90]
100e34a40:     	stp	xzr, xzr, [x21, #0x68]
100e34a44:     	str	xzr, [x21, #0x60]
100e34a48:     	ldr	x8, [x20]
100e34a4c:     	subs	x8, x8, #0x1
100e34a50:     	str	x8, [x20]
100e34a54:     	b.ne	0x100e34918 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x198c>
100e34a58:     	ldr	x8, [x20, #0x8]
100e34a5c:     	ldr	x8, [x8, #0x30]
100e34a60:     	mov	x0, x20
100e34a64:     	blr	x8
100e34a68:     	b	0x100e34918 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x198c>
100e34a6c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e34a70:     	ldr	x2, [x8, #0x2f0]
100e34a74:     	sub	x1, x29, #0xa0
100e34a78:     	mov	x0, x21
100e34a7c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e34a80:     	ldur	x8, [x29, #-0xa0]
100e34a84:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e34a88:     	ldr	x9, [x9, #0x388]
100e34a8c:     	cmp	x8, x9
100e34a90:     	b.eq	0x100e34ab0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1b24>
100e34a94:     	cbz	x8, 0x100e34ab0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1b24>
100e34a98:     	sub	x8, x29, #0xa0
100e34a9c:     	sub	x1, x29, #0xa0
100e34aa0:     	orr	x2, x8, #0x8
100e34aa4:     	add	x3, x8, #0x10
100e34aa8:     	mov	x0, x21
100e34aac:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e34ab0:     	ldur	x1, [x29, #-0x98]
100e34ab4:     	ldr	x0, [x21, #0x140]
100e34ab8:     	bl	0x100e26d6c <_CHAIN_EXCEPTION>
100e34abc:     	mov	w26, #0xfc              ; =252
100e34ac0:     	b	0x100e34f28 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1f9c>
100e34ac4:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e34ac8:     	str	x0, [sp, #0xc0]
100e34acc:     	cbz	x0, 0x100e35518 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x258c>
100e34ad0:     	adrp	x9, 0x102622000 <__MergedGlobals.111+0x168>
100e34ad4:     	add	x9, x9, #0xeb0
100e34ad8:     	ldp	x8, x26, [x9, #0xc8]
100e34adc:     	str	x8, [sp, #0xb0]
100e34ae0:     	mov	x0, x21
100e34ae4:     	mov	w1, #0x3                ; =3
100e34ae8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e34aec:     	mov	x23, x0
100e34af0:     	ldr	x8, [x26]
100e34af4:     	add	x8, x8, #0x1
100e34af8:     	str	x8, [x26]
100e34afc:     	str	x26, [x0, #0x18]
100e34b00:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e34b04:     	add	x8, x8, #0xeb0
100e34b08:     	ldr	x2, [x8]
100e34b0c:     	mov	x0, x21
100e34b10:     	ldr	x1, [sp, #0x98]
100e34b14:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e34b18:     	cbz	x0, 0x100e34d10 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1d84>
100e34b1c:     	mov	x20, x0
100e34b20:     	ldr	x2, [x28, #0x48]
100e34b24:     	mov	x0, x21
100e34b28:     	mov	x1, x20
100e34b2c:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e34b30:     	mov	x26, x0
100e34b34:     	ldr	x8, [x20]
100e34b38:     	subs	x8, x8, #0x1
100e34b3c:     	str	x8, [x20]
100e34b40:     	b.ne	0x100e34b54 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1bc8>
100e34b44:     	ldr	x8, [x20, #0x8]
100e34b48:     	ldr	x8, [x8, #0x30]
100e34b4c:     	mov	x0, x20
100e34b50:     	blr	x8
100e34b54:     	cbz	x26, 0x100e34d10 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1d84>
100e34b58:     	str	x26, [x23, #0x20]
100e34b5c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e34b60:     	ldr	x8, [x8, #0xf88]
100e34b64:     	ldr	x9, [x8]
100e34b68:     	add	x9, x9, #0x1
100e34b6c:     	str	x9, [x8]
100e34b70:     	str	x8, [x23, #0x28]
100e34b74:     	ldr	x0, [x28, #0x48]
100e34b78:     	mov	x1, x23
100e34b7c:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e34b80:     	mov	x26, x0
100e34b84:     	ldr	x8, [x23]
100e34b88:     	subs	x8, x8, #0x1
100e34b8c:     	str	x8, [x23]
100e34b90:     	b.ne	0x100e34ba4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1c18>
100e34b94:     	ldr	x8, [x23, #0x8]
100e34b98:     	ldr	x8, [x8, #0x30]
100e34b9c:     	mov	x0, x23
100e34ba0:     	blr	x8
100e34ba4:     	mov	w8, #0xfe               ; =254
100e34ba8:     	str	w8, [x22, #0x28]
100e34bac:     	ldr	x8, [sp, #0xb0]
100e34bb0:     	stp	x8, x26, [x29, #-0x80]
100e34bb4:     	sub	x2, x29, #0x80
100e34bb8:     	mov	x0, x21
100e34bbc:     	ldr	x1, [sp, #0xc0]
100e34bc0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e34bc4:     	mov	x20, x0
100e34bc8:     	ldr	x8, [x26]
100e34bcc:     	subs	x8, x8, #0x1
100e34bd0:     	str	x8, [x26]
100e34bd4:     	b.ne	0x100e34be8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1c5c>
100e34bd8:     	ldr	x8, [x26, #0x8]
100e34bdc:     	ldr	x8, [x8, #0x30]
100e34be0:     	mov	x0, x26
100e34be4:     	blr	x8
100e34be8:     	cbz	x20, 0x100e34f0c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1f80>
100e34bec:     	stur	x20, [x29, #-0xa0]
100e34bf0:     	sub	x1, x29, #0xa0
100e34bf4:     	mov	x0, x21
100e34bf8:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e34bfc:     	b	0x100e34f24 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1f98>
100e34c00:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e34c04:     	ldr	x2, [x8, #0x2f8]
100e34c08:     	sub	x1, x29, #0xa0
100e34c0c:     	mov	x0, x21
100e34c10:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e34c14:     	ldur	x8, [x29, #-0xa0]
100e34c18:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e34c1c:     	ldr	x9, [x9, #0x388]
100e34c20:     	cmp	x8, x9
100e34c24:     	b.eq	0x100e34c44 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1cb8>
100e34c28:     	cbz	x8, 0x100e34c44 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1cb8>
100e34c2c:     	sub	x8, x29, #0xa0
100e34c30:     	sub	x1, x29, #0xa0
100e34c34:     	orr	x2, x8, #0x8
100e34c38:     	add	x3, x8, #0x10
100e34c3c:     	mov	x0, x21
100e34c40:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e34c44:     	ldur	x1, [x29, #-0x98]
100e34c48:     	ldr	x0, [x21, #0x140]
100e34c4c:     	bl	0x100e26d6c <_CHAIN_EXCEPTION>
100e34c50:     	mov	w26, #0x102             ; =258
100e34c54:     	b	0x100e34f28 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1f9c>
100e34c58:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e34c5c:     	ldr	x2, [x8, #0xf38]
100e34c60:     	sub	x1, x29, #0xa0
100e34c64:     	mov	x0, x26
100e34c68:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e34c6c:     	mov	x21, #0x0               ; =0
100e34c70:     	str	xzr, [sp, #0xc0]
100e34c74:     	mov	x19, #0x0               ; =0
100e34c78:     	mov	x9, #0x0                ; =0
100e34c7c:     	str	xzr, [sp, #0x90]
100e34c80:     	mov	x23, #0x0               ; =0
100e34c84:     	mov	x20, x26
100e34c88:     	mov	w1, #0xee               ; =238
100e34c8c:     	ldr	x27, [sp, #0x88]
100e34c90:     	b	0x100e341a4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1218>
100e34c94:     	ldr	q0, [x21, #0x60]
100e34c98:     	stur	q0, [x29, #-0xa0]
100e34c9c:     	ldr	x8, [x21, #0x70]
100e34ca0:     	stur	x8, [x29, #-0x90]
100e34ca4:     	stp	xzr, xzr, [x21, #0x68]
100e34ca8:     	str	xzr, [x21, #0x60]
100e34cac:     	ldr	x8, [x20]
100e34cb0:     	subs	x8, x8, #0x1
100e34cb4:     	str	x8, [x20]
100e34cb8:     	b.ne	0x100e34ccc <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1d40>
100e34cbc:     	ldr	x8, [x20, #0x8]
100e34cc0:     	ldr	x8, [x8, #0x30]
100e34cc4:     	mov	x0, x20
100e34cc8:     	blr	x8
100e34ccc:     	ldr	x8, [x23]
100e34cd0:     	subs	x8, x8, #0x1
100e34cd4:     	str	x8, [x23]
100e34cd8:     	b.ne	0x100e34918 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x198c>
100e34cdc:     	ldr	x8, [x23, #0x8]
100e34ce0:     	ldr	x8, [x8, #0x30]
100e34ce4:     	mov	x0, x23
100e34ce8:     	blr	x8
100e34cec:     	b	0x100e34918 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x198c>
100e34cf0:     	ldr	q0, [x21, #0x60]
100e34cf4:     	stur	q0, [x29, #-0xa0]
100e34cf8:     	ldr	x8, [x21, #0x70]
100e34cfc:     	stur	x8, [x29, #-0x90]
100e34d00:     	stp	xzr, xzr, [x21, #0x68]
100e34d04:     	str	xzr, [x21, #0x60]
100e34d08:     	mov	w26, #0xfa              ; =250
100e34d0c:     	b	0x100e34f28 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1f9c>
100e34d10:     	ldr	q0, [x21, #0x60]
100e34d14:     	stur	q0, [x29, #-0xa0]
100e34d18:     	ldr	x8, [x21, #0x70]
100e34d1c:     	stur	x8, [x29, #-0x90]
100e34d20:     	stp	xzr, xzr, [x21, #0x68]
100e34d24:     	str	xzr, [x21, #0x60]
100e34d28:     	ldr	x8, [x23]
100e34d2c:     	subs	x8, x8, #0x1
100e34d30:     	str	x8, [x23]
100e34d34:     	b.eq	0x100e34dd4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1e48>
100e34d38:     	mov	w26, #0x100             ; =256
100e34d3c:     	b	0x100e34f28 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1f9c>
100e34d40:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e34d44:     	ldr	x2, [x8, #0x2e8]
100e34d48:     	sub	x1, x29, #0xa0
100e34d4c:     	mov	x0, x21
100e34d50:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e34d54:     	ldur	x8, [x29, #-0xa0]
100e34d58:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e34d5c:     	ldr	x9, [x9, #0x388]
100e34d60:     	cmp	x8, x9
100e34d64:     	b.eq	0x100e34d84 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1df8>
100e34d68:     	cbz	x8, 0x100e34d84 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1df8>
100e34d6c:     	sub	x8, x29, #0xa0
100e34d70:     	sub	x1, x29, #0xa0
100e34d74:     	orr	x2, x8, #0x8
100e34d78:     	add	x3, x8, #0x10
100e34d7c:     	mov	x0, x21
100e34d80:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e34d84:     	ldur	x1, [x29, #-0x98]
100e34d88:     	ldr	x0, [x21, #0x140]
100e34d8c:     	bl	0x100e26d6c <_CHAIN_EXCEPTION>
100e34d90:     	mov	w26, #0xfb              ; =251
100e34d94:     	b	0x100e34f28 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1f9c>
100e34d98:     	ldr	q0, [x21, #0x60]
100e34d9c:     	stur	q0, [x29, #-0xa0]
100e34da0:     	ldr	x8, [x21, #0x70]
100e34da4:     	stur	x8, [x29, #-0x90]
100e34da8:     	stp	xzr, xzr, [x21, #0x68]
100e34dac:     	str	xzr, [x21, #0x60]
100e34db0:     	mov	w26, #0xfb              ; =251
100e34db4:     	b	0x100e34f28 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1f9c>
100e34db8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e34dbc:     	ldr	x2, [x8, #0xf38]
100e34dc0:     	sub	x1, x29, #0xa0
100e34dc4:     	mov	x20, x26
100e34dc8:     	mov	x0, x26
100e34dcc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e34dd0:     	b	0x100e3404c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x10c0>
100e34dd4:     	ldr	x8, [x23, #0x8]
100e34dd8:     	ldr	x8, [x8, #0x30]
100e34ddc:     	mov	x0, x23
100e34de0:     	blr	x8
100e34de4:     	mov	w26, #0x100             ; =256
100e34de8:     	b	0x100e34f28 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1f9c>
100e34dec:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e34df0:     	ldr	x23, [x8, #0x308]
100e34df4:     	ldr	x0, [sp, #0x90]
100e34df8:     	bl	0x1024c22e4 <_MAKE_ITERATOR>
100e34dfc:     	mov	x25, x0
100e34e00:     	cbz	x0, 0x100e34fb4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2028>
100e34e04:     	mov	x0, x25
100e34e08:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100e34e0c:     	stur	x0, [x29, #-0x80]
100e34e10:     	sub	x0, x29, #0x80
100e34e14:     	bl	0x100e3554c <_MAKE_GENERATOR_backend$services$story_document_route_service$$$function__15__extract_pdf$$$genexpr__1_genexpr>
100e34e18:     	mov	x26, x0
100e34e1c:     	ldr	x8, [x25]
100e34e20:     	subs	x8, x8, #0x1
100e34e24:     	str	x8, [x25]
100e34e28:     	b.ne	0x100e34e3c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1eb0>
100e34e2c:     	ldr	x8, [x25, #0x8]
100e34e30:     	ldr	x8, [x8, #0x30]
100e34e34:     	mov	x0, x25
100e34e38:     	blr	x8
100e34e3c:     	mov	x0, x21
100e34e40:     	mov	x1, x23
100e34e44:     	mov	x2, x26
100e34e48:     	bl	0x10241624c <_UNICODE_JOIN>
100e34e4c:     	mov	x25, x0
100e34e50:     	ldr	x8, [x26]
100e34e54:     	subs	x8, x8, #0x1
100e34e58:     	str	x8, [x26]
100e34e5c:     	b.ne	0x100e34e70 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1ee4>
100e34e60:     	ldr	x8, [x26, #0x8]
100e34e64:     	ldr	x8, [x8, #0x30]
100e34e68:     	mov	x0, x26
100e34e6c:     	blr	x8
100e34e70:     	cbz	x25, 0x100e34fb4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2028>
100e34e74:     	mov	x0, x21
100e34e78:     	mov	x1, x25
100e34e7c:     	bl	0x10240a328 <_UNICODE_STRIP1>
100e34e80:     	mov	x26, x0
100e34e84:     	bl	0x100e250c0 <_CHECK_IF_TRUE>
100e34e88:     	mov	x23, x0
100e34e8c:     	ldr	x8, [x26]
100e34e90:     	subs	x8, x8, #0x1
100e34e94:     	str	x8, [x26]
100e34e98:     	b.ne	0x100e34eac <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1f20>
100e34e9c:     	ldr	x8, [x26, #0x8]
100e34ea0:     	ldr	x8, [x8, #0x30]
100e34ea4:     	mov	x0, x26
100e34ea8:     	blr	x8
100e34eac:     	cbz	w23, 0x100e34fec <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2060>
100e34eb0:     	mov	x0, x21
100e34eb4:     	mov	x1, #0x0                ; =0
100e34eb8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e34ebc:     	str	x0, [sp, #0xa0]
100e34ec0:     	ldr	x8, [sp, #0xb8]
100e34ec4:     	cbz	x8, 0x100e35030 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x20a4>
100e34ec8:     	ldr	x0, [sp, #0xb8]
100e34ecc:     	bl	0x100e250c0 <_CHECK_IF_TRUE>
100e34ed0:     	cbz	w0, 0x100e3515c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x21d0>
100e34ed4:     	cmn	w0, #0x1
100e34ed8:     	b.ne	0x100e350c8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x213c>
100e34edc:     	mov	x26, x21
100e34ee0:     	ldr	q0, [x21, #0x60]
100e34ee4:     	stur	q0, [x29, #-0xa0]
100e34ee8:     	ldr	x8, [x21, #0x70]
100e34eec:     	stur	x8, [x29, #-0x90]
100e34ef0:     	stp	xzr, xzr, [x21, #0x68]
100e34ef4:     	str	xzr, [x21, #0x60]
100e34ef8:     	mov	w1, #0x10f              ; =271
100e34efc:     	ldr	x9, [sp, #0xa8]
100e34f00:     	ldp	x24, x27, [sp, #0x80]
100e34f04:     	ldr	x23, [sp, #0x78]
100e34f08:     	b	0x100e35500 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2574>
100e34f0c:     	ldr	q0, [x21, #0x60]
100e34f10:     	stur	q0, [x29, #-0xa0]
100e34f14:     	ldr	x8, [x21, #0x70]
100e34f18:     	stur	x8, [x29, #-0x90]
100e34f1c:     	stp	xzr, xzr, [x21, #0x68]
100e34f20:     	str	xzr, [x21, #0x60]
100e34f24:     	mov	w26, #0xfe              ; =254
100e34f28:     	ldur	q0, [x29, #-0xa0]
100e34f2c:     	stur	q0, [x29, #-0x80]
100e34f30:     	ldur	x8, [x29, #-0x90]
100e34f34:     	stur	x8, [x29, #-0x70]
100e34f38:     	stp	xzr, xzr, [x29, #-0x98]
100e34f3c:     	stur	xzr, [x29, #-0xa0]
100e34f40:     	str	x25, [sp, #0xc0]
100e34f44:     	str	x24, [sp, #0xb0]
100e34f48:     	ldr	x9, [sp, #0xc0]
100e34f4c:     	ldr	x8, [x9]
100e34f50:     	subs	x8, x8, #0x1
100e34f54:     	str	x8, [x9]
100e34f58:     	b.ne	0x100e34f6c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1fe0>
100e34f5c:     	ldr	x0, [sp, #0xc0]
100e34f60:     	ldr	x8, [x0, #0x8]
100e34f64:     	ldr	x8, [x8, #0x30]
100e34f68:     	blr	x8
100e34f6c:     	ldr	x8, [x27]
100e34f70:     	subs	x8, x8, #0x1
100e34f74:     	str	x8, [x27]
100e34f78:     	b.ne	0x100e34f8c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2000>
100e34f7c:     	ldr	x8, [x27, #0x8]
100e34f80:     	ldr	x8, [x8, #0x30]
100e34f84:     	mov	x0, x27
100e34f88:     	blr	x8
100e34f8c:     	ldur	q0, [x29, #-0x80]
100e34f90:     	stur	q0, [x29, #-0xa0]
100e34f94:     	ldur	x8, [x29, #-0x70]
100e34f98:     	stur	x8, [x29, #-0x90]
100e34f9c:     	ldp	x24, x27, [sp, #0x80]
100e34fa0:     	ldr	x23, [sp, #0x78]
100e34fa4:     	mov	x20, x21
100e34fa8:     	ldp	x21, x9, [sp, #0xb0]
100e34fac:     	mov	x1, x26
100e34fb0:     	b	0x100e341a4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1218>
100e34fb4:     	mov	x12, #0x0               ; =0
100e34fb8:     	mov	x26, x21
100e34fbc:     	ldr	q0, [x21, #0x60]
100e34fc0:     	stur	q0, [x29, #-0xa0]
100e34fc4:     	ldr	x8, [x21, #0x70]
100e34fc8:     	stur	x8, [x29, #-0x90]
100e34fcc:     	stp	xzr, xzr, [x21, #0x68]
100e34fd0:     	str	xzr, [x21, #0x60]
100e34fd4:     	mov	w1, #0x108              ; =264
100e34fd8:     	ldr	x9, [sp, #0xa8]
100e34fdc:     	ldp	x24, x27, [sp, #0x80]
100e34fe0:     	ldr	x23, [sp, #0x78]
100e34fe4:     	ldr	x20, [sp, #0x90]
100e34fe8:     	b	0x100e349d8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1a4c>
100e34fec:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e34ff0:     	cbz	x0, 0x100e35530 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x25a4>
100e34ff4:     	mov	x1, x0
100e34ff8:     	mov	w8, #0x10a              ; =266
100e34ffc:     	str	w8, [x22, #0x28]
100e35000:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e35004:     	ldr	x2, [x8, #0x310]
100e35008:     	mov	x0, x21
100e3500c:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e35010:     	cbz	x0, 0x100e350a0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2114>
100e35014:     	stur	x0, [x29, #-0xa0]
100e35018:     	sub	x1, x29, #0xa0
100e3501c:     	mov	x26, x21
100e35020:     	mov	x0, x21
100e35024:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e35028:     	mov	x12, #0x0               ; =0
100e3502c:     	b	0x100e350c0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2134>
100e35030:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e35034:     	ldr	x2, [x8, #0x2e8]
100e35038:     	sub	x1, x29, #0xa0
100e3503c:     	mov	x0, x21
100e35040:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e35044:     	ldur	x8, [x29, #-0xa0]
100e35048:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e3504c:     	ldr	x9, [x9, #0x388]
100e35050:     	cmp	x8, x9
100e35054:     	b.eq	0x100e35074 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x20e8>
100e35058:     	cbz	x8, 0x100e35074 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x20e8>
100e3505c:     	sub	x8, x29, #0xa0
100e35060:     	sub	x1, x29, #0xa0
100e35064:     	orr	x2, x8, #0x8
100e35068:     	add	x3, x8, #0x10
100e3506c:     	mov	x0, x21
100e35070:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e35074:     	ldur	x1, [x29, #-0x98]
100e35078:     	mov	x26, x21
100e3507c:     	ldr	x0, [x21, #0x140]
100e35080:     	bl	0x100e26d6c <_CHAIN_EXCEPTION>
100e35084:     	mov	x10, #0x0               ; =0
100e35088:     	mov	w1, #0x10f              ; =271
100e3508c:     	ldr	x9, [sp, #0xa8]
100e35090:     	ldp	x24, x27, [sp, #0x80]
100e35094:     	ldr	x23, [sp, #0x78]
100e35098:     	ldr	x20, [sp, #0x90]
100e3509c:     	b	0x100e35508 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x257c>
100e350a0:     	mov	x12, #0x0               ; =0
100e350a4:     	mov	x26, x21
100e350a8:     	ldr	q0, [x21, #0x60]
100e350ac:     	stur	q0, [x29, #-0xa0]
100e350b0:     	ldr	x8, [x21, #0x70]
100e350b4:     	stur	x8, [x29, #-0x90]
100e350b8:     	stp	xzr, xzr, [x21, #0x68]
100e350bc:     	str	xzr, [x21, #0x60]
100e350c0:     	mov	w1, #0x10a              ; =266
100e350c4:     	b	0x100e34fd8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x204c>
100e350c8:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e350cc:     	ldr	x27, [x8, #0x318]
100e350d0:     	mov	x0, x21
100e350d4:     	mov	w1, #0x3                ; =3
100e350d8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e350dc:     	mov	x24, x0
100e350e0:     	ldr	x8, [x27]
100e350e4:     	add	x8, x8, #0x1
100e350e8:     	str	x8, [x27]
100e350ec:     	str	x27, [x0, #0x18]
100e350f0:     	ldr	x2, [x28, #0x48]
100e350f4:     	mov	x0, x21
100e350f8:     	ldr	x1, [sp, #0xb8]
100e350fc:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e35100:     	cbz	x0, 0x100e354b4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2528>
100e35104:     	str	x0, [x24, #0x20]
100e35108:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e3510c:     	ldr	x8, [x8, #0x320]
100e35110:     	ldr	x9, [x8]
100e35114:     	add	x9, x9, #0x1
100e35118:     	str	x9, [x8]
100e3511c:     	str	x8, [x24, #0x28]
100e35120:     	ldr	x0, [x28, #0x48]
100e35124:     	mov	x1, x24
100e35128:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e3512c:     	mov	x22, x0
100e35130:     	ldr	x8, [x24]
100e35134:     	subs	x8, x8, #0x1
100e35138:     	str	x8, [x24]
100e3513c:     	b.ne	0x100e35150 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x21c4>
100e35140:     	ldr	x8, [x24, #0x8]
100e35144:     	ldr	x8, [x8, #0x30]
100e35148:     	mov	x0, x24
100e3514c:     	blr	x8
100e35150:     	ldr	x0, [sp, #0xa0]
100e35154:     	mov	x1, x22
100e35158:     	bl	0x10241197c <_LIST_APPEND1>
100e3515c:     	ldr	x0, [x21, #0x38]
100e35160:     	bl	0x100e25660 <_popFrameStack>
100e35164:     	mov	x0, x21
100e35168:     	mov	w1, #0x3                ; =3
100e3516c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e35170:     	ldr	x8, [x25]
100e35174:     	add	x8, x8, #0x1
100e35178:     	str	x8, [x25]
100e3517c:     	str	x25, [x0, #0x18]
100e35180:     	ldr	x9, [sp, #0xa0]
100e35184:     	ldr	x8, [x9]
100e35188:     	add	x8, x8, #0x1
100e3518c:     	str	x8, [x9]
100e35190:     	str	x9, [x0, #0x20]
100e35194:     	ldr	x9, [sp, #0x78]
100e35198:     	ldr	x8, [x9]
100e3519c:     	add	x8, x8, #0x1
100e351a0:     	str	x8, [x9]
100e351a4:     	mov	x21, x0
100e351a8:     	str	x9, [x0, #0x28]
100e351ac:     	ldr	x9, [sp, #0xa8]
100e351b0:     	ldr	x8, [x9]
100e351b4:     	subs	x8, x8, #0x1
100e351b8:     	str	x8, [x9]
100e351bc:     	b.eq	0x100e35290 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2304>
100e351c0:     	ldr	x9, [sp, #0x88]
100e351c4:     	ldr	x8, [x9]
100e351c8:     	subs	x8, x8, #0x1
100e351cc:     	str	x8, [x9]
100e351d0:     	b.eq	0x100e352b4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2328>
100e351d4:     	ldr	x8, [sp, #0x80]
100e351d8:     	cbnz	x8, 0x100e352cc <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2340>
100e351dc:     	b	0x100e352f0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2364>
100e351e0:     	stp	xzr, x19, [sp, #0xb0]
100e351e4:     	str	xzr, [sp, #0xc0]
100e351e8:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e351ec:     	add	x0, x0, #0x9c7
100e351f0:     	mov	x1, x27
100e351f4:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e351f8:     	mov	x0, x21
100e351fc:     	bl	0x100e2c298 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e35200:     	tbz	w0, #0x0, 0x100e35238 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x22ac>
100e35204:     	ldr	x8, [sp, #0xc0]
100e35208:     	cbz	x8, 0x100e35284 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x22f8>
100e3520c:     	ldr	x9, [sp, #0xc0]
100e35210:     	ldr	x8, [x9]
100e35214:     	subs	x8, x8, #0x1
100e35218:     	str	x8, [x9]
100e3521c:     	b.ne	0x100e35230 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x22a4>
100e35220:     	ldr	x0, [sp, #0xc0]
100e35224:     	ldr	x8, [x0, #0x8]
100e35228:     	ldr	x8, [x8, #0x30]
100e3522c:     	blr	x8
100e35230:     	mov	w20, #0x0               ; =0
100e35234:     	b	0x100e34940 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x19b4>
100e35238:     	ldr	q0, [x21, #0x60]
100e3523c:     	stur	q0, [x29, #-0xa0]
100e35240:     	ldr	x8, [x21, #0x70]
100e35244:     	stp	xzr, xzr, [x21, #0x68]
100e35248:     	str	xzr, [x21, #0x60]
100e3524c:     	stur	x8, [x29, #-0x70]
100e35250:     	ldur	q0, [x29, #-0xa0]
100e35254:     	stur	q0, [x29, #-0x80]
100e35258:     	stp	xzr, xzr, [x29, #-0x98]
100e3525c:     	stur	xzr, [x29, #-0xa0]
100e35260:     	mov	w26, #0xf8              ; =248
100e35264:     	ldr	x8, [sp, #0xc0]
100e35268:     	cbnz	x8, 0x100e34f48 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1fbc>
100e3526c:     	str	xzr, [sp, #0xc0]
100e35270:     	ldr	x8, [x27]
100e35274:     	subs	x8, x8, #0x1
100e35278:     	str	x8, [x27]
100e3527c:     	b.ne	0x100e34f8c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2000>
100e35280:     	b	0x100e34f7c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1ff0>
100e35284:     	str	xzr, [sp, #0xc0]
100e35288:     	mov	w20, #0x1               ; =1
100e3528c:     	b	0x100e34940 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x19b4>
100e35290:     	ldr	x0, [sp, #0xa8]
100e35294:     	ldr	x8, [x0, #0x8]
100e35298:     	ldr	x8, [x8, #0x30]
100e3529c:     	blr	x8
100e352a0:     	ldr	x9, [sp, #0x88]
100e352a4:     	ldr	x8, [x9]
100e352a8:     	subs	x8, x8, #0x1
100e352ac:     	str	x8, [x9]
100e352b0:     	b.ne	0x100e351d4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2248>
100e352b4:     	ldr	x0, [sp, #0x88]
100e352b8:     	ldr	x8, [x0, #0x8]
100e352bc:     	ldr	x8, [x8, #0x30]
100e352c0:     	blr	x8
100e352c4:     	ldr	x8, [sp, #0x80]
100e352c8:     	cbz	x8, 0x100e352f0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2364>
100e352cc:     	ldr	x9, [sp, #0x80]
100e352d0:     	ldr	x8, [x9]
100e352d4:     	subs	x8, x8, #0x1
100e352d8:     	str	x8, [x9]
100e352dc:     	b.ne	0x100e352f0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2364>
100e352e0:     	ldr	x0, [sp, #0x80]
100e352e4:     	ldr	x8, [x0, #0x8]
100e352e8:     	ldr	x8, [x8, #0x30]
100e352ec:     	blr	x8
100e352f0:     	ldr	x9, [sp, #0x78]
100e352f4:     	ldr	x8, [x9]
100e352f8:     	subs	x8, x8, #0x1
100e352fc:     	str	x8, [x9]
100e35300:     	b.eq	0x100e35334 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x23a8>
100e35304:     	ldr	x9, [sp, #0x90]
100e35308:     	ldr	x8, [x9]
100e3530c:     	subs	x8, x8, #0x1
100e35310:     	str	x8, [x9]
100e35314:     	b.eq	0x100e35358 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x23cc>
100e35318:     	ldr	x9, [sp, #0xb8]
100e3531c:     	ldr	x8, [x9]
100e35320:     	subs	x8, x8, #0x1
100e35324:     	str	x8, [x9]
100e35328:     	b.eq	0x100e3537c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x23f0>
100e3532c:     	cbnz	x19, 0x100e35390 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2404>
100e35330:     	b	0x100e353b0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2424>
100e35334:     	ldr	x0, [sp, #0x78]
100e35338:     	ldr	x8, [x0, #0x8]
100e3533c:     	ldr	x8, [x8, #0x30]
100e35340:     	blr	x8
100e35344:     	ldr	x9, [sp, #0x90]
100e35348:     	ldr	x8, [x9]
100e3534c:     	subs	x8, x8, #0x1
100e35350:     	str	x8, [x9]
100e35354:     	b.ne	0x100e35318 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x238c>
100e35358:     	ldr	x0, [sp, #0x90]
100e3535c:     	ldr	x8, [x0, #0x8]
100e35360:     	ldr	x8, [x8, #0x30]
100e35364:     	blr	x8
100e35368:     	ldr	x9, [sp, #0xb8]
100e3536c:     	ldr	x8, [x9]
100e35370:     	subs	x8, x8, #0x1
100e35374:     	str	x8, [x9]
100e35378:     	b.ne	0x100e3532c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x23a0>
100e3537c:     	ldr	x0, [sp, #0xb8]
100e35380:     	ldr	x8, [x0, #0x8]
100e35384:     	ldr	x8, [x8, #0x30]
100e35388:     	blr	x8
100e3538c:     	cbz	x19, 0x100e353b0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2424>
100e35390:     	ldr	x8, [x19]
100e35394:     	subs	x8, x8, #0x1
100e35398:     	str	x8, [x19]
100e3539c:     	b.ne	0x100e353b0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2424>
100e353a0:     	ldr	x8, [x19, #0x8]
100e353a4:     	ldr	x8, [x8, #0x30]
100e353a8:     	mov	x0, x19
100e353ac:     	blr	x8
100e353b0:     	tbnz	w20, #0x0, 0x100e353d8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x244c>
100e353b4:     	ldr	x9, [sp, #0xc0]
100e353b8:     	ldr	x8, [x9]
100e353bc:     	subs	x8, x8, #0x1
100e353c0:     	str	x8, [x9]
100e353c4:     	b.ne	0x100e353d8 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x244c>
100e353c8:     	ldr	x0, [sp, #0xc0]
100e353cc:     	ldr	x8, [x0, #0x8]
100e353d0:     	ldr	x8, [x8, #0x30]
100e353d4:     	blr	x8
100e353d8:     	ldr	x8, [sp, #0xb0]
100e353dc:     	cbz	x8, 0x100e35404 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2478>
100e353e0:     	ldr	x9, [sp, #0xb0]
100e353e4:     	ldr	x8, [x9]
100e353e8:     	subs	x8, x8, #0x1
100e353ec:     	str	x8, [x9]
100e353f0:     	b.ne	0x100e35404 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2478>
100e353f4:     	ldr	x0, [sp, #0xb0]
100e353f8:     	ldr	x8, [x0, #0x8]
100e353fc:     	ldr	x8, [x8, #0x30]
100e35400:     	blr	x8
100e35404:     	ldr	x8, [x25]
100e35408:     	subs	x8, x8, #0x1
100e3540c:     	str	x8, [x25]
100e35410:     	b.eq	0x100e35458 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x24cc>
100e35414:     	ldr	x9, [sp, #0xa0]
100e35418:     	ldr	x8, [x9]
100e3541c:     	subs	x8, x8, #0x1
100e35420:     	str	x8, [x9]
100e35424:     	b.eq	0x100e3547c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x24f0>
100e35428:     	ldr	x9, [sp, #0x98]
100e3542c:     	ldr	x8, [x9]
100e35430:     	subs	x8, x8, #0x1
100e35434:     	str	x8, [x9]
100e35438:     	b.eq	0x100e354a0 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2514>
100e3543c:     	ldr	x19, [sp, #0xc8]
100e35440:     	ldr	x8, [x19]
100e35444:     	subs	x8, x8, #0x1
100e35448:     	str	x8, [x19]
100e3544c:     	mov	x0, x21
100e35450:     	b.ne	0x100e336b4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x728>
100e35454:     	b	0x100e3369c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x710>
100e35458:     	ldr	x8, [x25, #0x8]
100e3545c:     	ldr	x8, [x8, #0x30]
100e35460:     	mov	x0, x25
100e35464:     	blr	x8
100e35468:     	ldr	x9, [sp, #0xa0]
100e3546c:     	ldr	x8, [x9]
100e35470:     	subs	x8, x8, #0x1
100e35474:     	str	x8, [x9]
100e35478:     	b.ne	0x100e35428 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x249c>
100e3547c:     	ldr	x0, [sp, #0xa0]
100e35480:     	ldr	x8, [x0, #0x8]
100e35484:     	ldr	x8, [x8, #0x30]
100e35488:     	blr	x8
100e3548c:     	ldr	x9, [sp, #0x98]
100e35490:     	ldr	x8, [x9]
100e35494:     	subs	x8, x8, #0x1
100e35498:     	str	x8, [x9]
100e3549c:     	b.ne	0x100e3543c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x24b0>
100e354a0:     	ldr	x0, [sp, #0x98]
100e354a4:     	ldr	x8, [x0, #0x8]
100e354a8:     	ldr	x8, [x8, #0x30]
100e354ac:     	blr	x8
100e354b0:     	b	0x100e3543c <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x24b0>
100e354b4:     	ldr	q0, [x21, #0x60]
100e354b8:     	stur	q0, [x29, #-0xa0]
100e354bc:     	ldr	x8, [x21, #0x70]
100e354c0:     	stur	x8, [x29, #-0x90]
100e354c4:     	stp	xzr, xzr, [x21, #0x68]
100e354c8:     	str	xzr, [x21, #0x60]
100e354cc:     	ldr	x8, [x24]
100e354d0:     	subs	x8, x8, #0x1
100e354d4:     	str	x8, [x24]
100e354d8:     	b.ne	0x100e354ec <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x2560>
100e354dc:     	ldr	x8, [x24, #0x8]
100e354e0:     	ldr	x8, [x8, #0x30]
100e354e4:     	mov	x0, x24
100e354e8:     	blr	x8
100e354ec:     	mov	w1, #0x110              ; =272
100e354f0:     	ldr	x9, [sp, #0xa8]
100e354f4:     	ldp	x24, x27, [sp, #0x80]
100e354f8:     	ldr	x23, [sp, #0x78]
100e354fc:     	mov	x26, x21
100e35500:     	ldr	x20, [sp, #0x90]
100e35504:     	ldr	x10, [sp, #0xb8]
100e35508:     	ldr	x21, [sp, #0xb0]
100e3550c:     	ldr	x11, [sp, #0xc0]
100e35510:     	ldr	x12, [sp, #0xa0]
100e35514:     	b	0x100e332a4 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x318>
100e35518:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e3551c:     	ldr	x2, [x8, #0xf38]
100e35520:     	sub	x1, x29, #0xa0
100e35524:     	mov	x0, x21
100e35528:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e3552c:     	b	0x100e34f24 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x1f98>
100e35530:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e35534:     	ldr	x2, [x8, #0xf38]
100e35538:     	sub	x1, x29, #0xa0
100e3553c:     	mov	x26, x21
100e35540:     	mov	x0, x21
100e35544:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e35548:     	b	0x100e35028 <_impl_backend$services$story_document_route_service$$$function__15__extract_pdf+0x209c>

0000000100e35bf4 <_impl_backend$services$story_document_route_service$$$function__16__extract_document>:
100e35bf4:     	sub	sp, sp, #0x150
100e35bf8:     	stp	x28, x27, [sp, #0xf0]
100e35bfc:     	stp	x26, x25, [sp, #0x100]
100e35c00:     	stp	x24, x23, [sp, #0x110]
100e35c04:     	stp	x22, x21, [sp, #0x120]
100e35c08:     	stp	x20, x19, [sp, #0x130]
100e35c0c:     	stp	x29, x30, [sp, #0x140]
100e35c10:     	add	x29, sp, #0x140
100e35c14:     	mov	x22, x0
100e35c18:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e35c1c:     	ldr	x8, [x8, #0x10]
100e35c20:     	ldr	x8, [x8]
100e35c24:     	stur	x8, [x29, #-0x60]
100e35c28:     	ldp	x28, x20, [x2]
100e35c2c:     	ldr	x19, [x2, #0x10]
100e35c30:     	stp	xzr, xzr, [sp, #0xa0]
100e35c34:     	str	xzr, [sp, #0xb0]
100e35c38:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e35c3c:     	ldr	x23, [x8, #0xe70]
100e35c40:     	cbz	x23, 0x100e35c80 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x8c>
100e35c44:     	ldr	x8, [x23]
100e35c48:     	cmp	x8, #0x2
100e35c4c:     	b.lt	0x100e35c5c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x68>
100e35c50:     	sub	x8, x8, #0x1
100e35c54:     	str	x8, [x23]
100e35c58:     	b	0x100e35c80 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x8c>
100e35c5c:     	ldr	x9, [x23, #0x10]
100e35c60:     	cbz	x9, 0x100e35ca8 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xb4>
100e35c64:     	subs	x8, x8, #0x1
100e35c68:     	str	x8, [x23]
100e35c6c:     	b.ne	0x100e35c80 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x8c>
100e35c70:     	ldr	x8, [x23, #0x8]
100e35c74:     	ldr	x8, [x8, #0x30]
100e35c78:     	mov	x0, x23
100e35c7c:     	blr	x8
100e35c80:     	adrp	x21, 0x102622000 <__MergedGlobals.111+0x168>
100e35c84:     	add	x21, x21, #0xd20
100e35c88:     	ldr	x1, [x21]
100e35c8c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e35c90:     	ldr	x2, [x8, #0xde0]
100e35c94:     	mov	x0, x22
100e35c98:     	mov	w3, #0x40               ; =64
100e35c9c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e35ca0:     	mov	x23, x0
100e35ca4:     	str	x0, [x21, #0x150]
100e35ca8:     	ldr	x9, [x22, #0x38]
100e35cac:     	add	x10, x23, #0x58
100e35cb0:     	ldr	x8, [x9, #0x8]
100e35cb4:     	str	x8, [x23, #0x88]
100e35cb8:     	str	x10, [x9, #0x8]
100e35cbc:     	cbz	x8, 0x100e35d08 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x114>
100e35cc0:     	ldrb	w9, [x8, #0x45]
100e35cc4:     	cmp	w9, #0x1
100e35cc8:     	b.eq	0x100e35ce8 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xf4>
100e35ccc:     	ldr	x9, [x8, #0x38]
100e35cd0:     	ldr	x10, [x8, #0x20]
100e35cd4:     	ldrsw	x11, [x10, #0xa8]
100e35cd8:     	add	x10, x10, x11, lsl #1
100e35cdc:     	add	x10, x10, #0xb8
100e35ce0:     	cmp	x9, x10
100e35ce4:     	b.lo	0x100e35d08 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x114>
100e35ce8:     	ldr	x9, [x23, #0x80]
100e35cec:     	cbz	x9, 0x100e35d08 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x114>
100e35cf0:     	ldr	x8, [x8, #0x28]
100e35cf4:     	str	x8, [x9, #0x10]
100e35cf8:     	cbz	x8, 0x100e35d08 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x114>
100e35cfc:     	ldr	x9, [x8]
100e35d00:     	add	x9, x9, #0x1
100e35d04:     	str	x9, [x8]
100e35d08:     	str	wzr, [x23, #0x40]
100e35d0c:     	ldr	x8, [x23]
100e35d10:     	add	x8, x8, #0x1
100e35d14:     	str	x8, [x23]
100e35d18:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
100e35d1c:     	mov	x1, x0
100e35d20:     	mov	w8, #0x114              ; =276
100e35d24:     	str	w8, [x23, #0x28]
100e35d28:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e35d2c:     	ldr	x2, [x8, #0x330]
100e35d30:     	mov	x0, x22
100e35d34:     	mov	x3, x20
100e35d38:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e35d3c:     	mov	x25, x0
100e35d40:     	str	x28, [sp, #0x58]
100e35d44:     	cbz	x0, 0x100e35e48 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x254>
100e35d48:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e35d4c:     	add	x26, x26, #0xf78
100e35d50:     	ldr	x2, [x26, #0x18]
100e35d54:     	mov	x0, x22
100e35d58:     	mov	x1, x25
100e35d5c:     	mov	w3, #0x1                ; =1
100e35d60:     	bl	0x100e25180 <_LOOKUP_SUBSCRIPT_CONST>
100e35d64:     	mov	x24, x0
100e35d68:     	ldr	x8, [x25]
100e35d6c:     	subs	x8, x8, #0x1
100e35d70:     	str	x8, [x25]
100e35d74:     	b.eq	0x100e35d80 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x18c>
100e35d78:     	cbnz	x24, 0x100e35d94 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x1a0>
100e35d7c:     	b	0x100e35e64 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x270>
100e35d80:     	ldr	x8, [x25, #0x8]
100e35d84:     	ldr	x8, [x8, #0x30]
100e35d88:     	mov	x0, x25
100e35d8c:     	blr	x8
100e35d90:     	cbz	x24, 0x100e35e64 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x270>
100e35d94:     	ldr	x2, [x26, #0x1b8]
100e35d98:     	mov	x0, x22
100e35d9c:     	mov	x1, x24
100e35da0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e35da4:     	mov	x25, x0
100e35da8:     	ldr	x8, [x24]
100e35dac:     	subs	x8, x8, #0x1
100e35db0:     	str	x8, [x24]
100e35db4:     	b.eq	0x100e35e34 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x240>
100e35db8:     	cbz	x25, 0x100e35e48 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x254>
100e35dbc:     	mov	w8, #0x114              ; =276
100e35dc0:     	str	w8, [x23, #0x28]
100e35dc4:     	mov	x0, x22
100e35dc8:     	mov	x1, x25
100e35dcc:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e35dd0:     	mov	x24, x0
100e35dd4:     	ldr	x8, [x25]
100e35dd8:     	subs	x8, x8, #0x1
100e35ddc:     	str	x8, [x25]
100e35de0:     	b.eq	0x100e35e50 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x25c>
100e35de4:     	cbz	x24, 0x100e35e64 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x270>
100e35de8:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e35dec:     	ldr	x1, [x8, #0x338]
100e35df0:     	mov	x0, x24
100e35df4:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100e35df8:     	cmp	w0, #0x1
100e35dfc:     	b.eq	0x100e361d4 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x5e0>
100e35e00:     	cmn	w0, #0x1
100e35e04:     	b.ne	0x100e3621c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x628>
100e35e08:     	mov	x25, #0x0               ; =0
100e35e0c:     	mov	x26, #0x0               ; =0
100e35e10:     	mov	x27, #0x0               ; =0
100e35e14:     	ldr	q0, [x22, #0x60]
100e35e18:     	str	q0, [sp, #0xa0]
100e35e1c:     	ldr	x8, [x22, #0x70]
100e35e20:     	str	x8, [sp, #0xb0]
100e35e24:     	stp	xzr, xzr, [x22, #0x68]
100e35e28:     	str	xzr, [x22, #0x60]
100e35e2c:     	mov	w28, #0x115             ; =277
100e35e30:     	b	0x100e35e8c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x298>
100e35e34:     	ldr	x8, [x24, #0x8]
100e35e38:     	ldr	x8, [x8, #0x30]
100e35e3c:     	mov	x0, x24
100e35e40:     	blr	x8
100e35e44:     	cbnz	x25, 0x100e35dbc <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x1c8>
100e35e48:     	mov	x24, #0x0               ; =0
100e35e4c:     	b	0x100e35e68 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x274>
100e35e50:     	ldr	x8, [x25, #0x8]
100e35e54:     	ldr	x8, [x8, #0x30]
100e35e58:     	mov	x0, x25
100e35e5c:     	blr	x8
100e35e60:     	cbnz	x24, 0x100e35de8 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x1f4>
100e35e64:     	mov	x25, #0x0               ; =0
100e35e68:     	mov	x26, #0x0               ; =0
100e35e6c:     	mov	x27, #0x0               ; =0
100e35e70:     	ldr	q0, [x22, #0x60]
100e35e74:     	str	q0, [sp, #0xa0]
100e35e78:     	ldr	x8, [x22, #0x70]
100e35e7c:     	str	x8, [sp, #0xb0]
100e35e80:     	stp	xzr, xzr, [x22, #0x68]
100e35e84:     	str	xzr, [x22, #0x60]
100e35e88:     	mov	w28, #0x114             ; =276
100e35e8c:     	ldr	x21, [sp, #0xb0]
100e35e90:     	cbz	x21, 0x100e35ec8 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x2d4>
100e35e94:     	ldr	x8, [x21, #0x18]
100e35e98:     	cmp	x8, x23
100e35e9c:     	b.eq	0x100e35f08 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x314>
100e35ea0:     	mov	x0, x23
100e35ea4:     	mov	x1, x28
100e35ea8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e35eac:     	str	x21, [x0, #0x10]
100e35eb0:     	ldr	x8, [x21]
100e35eb4:     	add	x8, x8, #0x1
100e35eb8:     	str	x8, [x21]
100e35ebc:     	ldr	x8, [sp, #0xb0]
100e35ec0:     	cbnz	x8, 0x100e35edc <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x2e8>
100e35ec4:     	b	0x100e35f04 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x310>
100e35ec8:     	mov	x0, x23
100e35ecc:     	mov	x1, x28
100e35ed0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e35ed4:     	ldr	x8, [sp, #0xb0]
100e35ed8:     	cbz	x8, 0x100e35f04 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x310>
100e35edc:     	ldr	x9, [x8]
100e35ee0:     	subs	x9, x9, #0x1
100e35ee4:     	str	x9, [x8]
100e35ee8:     	b.ne	0x100e35f04 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x310>
100e35eec:     	ldr	x9, [x8, #0x8]
100e35ef0:     	ldr	x9, [x9, #0x30]
100e35ef4:     	mov	x21, x0
100e35ef8:     	mov	x0, x8
100e35efc:     	blr	x9
100e35f00:     	mov	x0, x21
100e35f04:     	str	x0, [sp, #0xb0]
100e35f08:     	stp	x25, xzr, [sp, #0x30]
100e35f0c:     	stp	x27, x26, [sp, #0x20]
100e35f10:     	stp	x19, x24, [sp, #0x10]
100e35f14:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e35f18:     	add	x1, x1, #0xbd2
100e35f1c:     	ldr	x21, [sp, #0x58]
100e35f20:     	stp	x21, x20, [sp]
100e35f24:     	mov	x0, x23
100e35f28:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e35f2c:     	adrp	x28, 0x102622000 <__MergedGlobals.111+0x168>
100e35f30:     	ldr	x0, [x28, #0xe70]
100e35f34:     	cmp	x23, x0
100e35f38:     	b.ne	0x100e35f5c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x368>
100e35f3c:     	ldr	x8, [x0]
100e35f40:     	subs	x8, x8, #0x1
100e35f44:     	str	x8, [x0]
100e35f48:     	b.ne	0x100e35f58 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x364>
100e35f4c:     	ldr	x8, [x0, #0x8]
100e35f50:     	ldr	x8, [x8, #0x30]
100e35f54:     	blr	x8
100e35f58:     	str	xzr, [x28, #0xe70]
100e35f5c:     	ldr	x8, [x22, #0x38]
100e35f60:     	ldr	x9, [x8, #0x8]
100e35f64:     	ldp	x23, x9, [x9, #0x28]
100e35f68:     	str	x9, [x8, #0x8]
100e35f6c:     	mov	w8, #-0x1               ; =-1
100e35f70:     	str	w8, [x23, #0x40]
100e35f74:     	ldr	x0, [x23, #0x10]
100e35f78:     	cbz	x0, 0x100e35f90 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x39c>
100e35f7c:     	str	xzr, [x23, #0x10]
100e35f80:     	ldr	x8, [x0]
100e35f84:     	subs	x8, x8, #0x1
100e35f88:     	str	x8, [x0]
100e35f8c:     	b.eq	0x100e361b4 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x5c0>
100e35f90:     	ldr	x8, [x23]
100e35f94:     	subs	x8, x8, #0x1
100e35f98:     	str	x8, [x23]
100e35f9c:     	b.ne	0x100e35fb0 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x3bc>
100e35fa0:     	ldr	x8, [x23, #0x8]
100e35fa4:     	ldr	x8, [x8, #0x30]
100e35fa8:     	mov	x0, x23
100e35fac:     	blr	x8
100e35fb0:     	str	xzr, [x23, #0x88]
100e35fb4:     	ldr	q0, [sp, #0xa0]
100e35fb8:     	str	q0, [sp, #0x60]
100e35fbc:     	ldr	x8, [sp, #0xb0]
100e35fc0:     	str	x8, [sp, #0x70]
100e35fc4:     	stp	xzr, xzr, [sp, #0xa0]
100e35fc8:     	str	xzr, [sp, #0xb0]
100e35fcc:     	cbz	x24, 0x100e35ff0 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x3fc>
100e35fd0:     	ldr	x8, [x24]
100e35fd4:     	subs	x8, x8, #0x1
100e35fd8:     	str	x8, [x24]
100e35fdc:     	b.ne	0x100e35ff0 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x3fc>
100e35fe0:     	ldr	x8, [x24, #0x8]
100e35fe4:     	ldr	x8, [x8, #0x30]
100e35fe8:     	mov	x0, x24
100e35fec:     	blr	x8
100e35ff0:     	cbz	x27, 0x100e36014 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x420>
100e35ff4:     	ldr	x8, [x27]
100e35ff8:     	subs	x8, x8, #0x1
100e35ffc:     	str	x8, [x27]
100e36000:     	b.ne	0x100e36014 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x420>
100e36004:     	ldr	x8, [x27, #0x8]
100e36008:     	ldr	x8, [x8, #0x30]
100e3600c:     	mov	x0, x27
100e36010:     	blr	x8
100e36014:     	cbz	x26, 0x100e36038 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x444>
100e36018:     	ldr	x8, [x26]
100e3601c:     	subs	x8, x8, #0x1
100e36020:     	str	x8, [x26]
100e36024:     	b.ne	0x100e36038 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x444>
100e36028:     	ldr	x8, [x26, #0x8]
100e3602c:     	ldr	x8, [x8, #0x30]
100e36030:     	mov	x0, x26
100e36034:     	blr	x8
100e36038:     	cbz	x25, 0x100e3605c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x468>
100e3603c:     	ldr	x8, [x25]
100e36040:     	subs	x8, x8, #0x1
100e36044:     	str	x8, [x25]
100e36048:     	b.ne	0x100e3605c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x468>
100e3604c:     	ldr	x8, [x25, #0x8]
100e36050:     	ldr	x8, [x8, #0x30]
100e36054:     	mov	x0, x25
100e36058:     	blr	x8
100e3605c:     	ldr	q0, [sp, #0x60]
100e36060:     	str	q0, [sp, #0xa0]
100e36064:     	ldr	x8, [sp, #0x70]
100e36068:     	str	x8, [sp, #0xb0]
100e3606c:     	ldr	x8, [x21]
100e36070:     	subs	x8, x8, #0x1
100e36074:     	str	x8, [x21]
100e36078:     	b.eq	0x100e36160 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x56c>
100e3607c:     	ldr	x8, [x20]
100e36080:     	subs	x8, x8, #0x1
100e36084:     	str	x8, [x20]
100e36088:     	b.eq	0x100e36180 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x58c>
100e3608c:     	ldr	x8, [x19]
100e36090:     	subs	x8, x8, #0x1
100e36094:     	str	x8, [x19]
100e36098:     	b.eq	0x100e361a0 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x5ac>
100e3609c:     	ldr	x8, [sp, #0xb0]
100e360a0:     	ldp	x0, x20, [x22, #0x60]
100e360a4:     	ldr	x19, [x22, #0x70]
100e360a8:     	ldr	q0, [sp, #0xa0]
100e360ac:     	str	q0, [x22, #0x60]
100e360b0:     	str	x8, [x22, #0x70]
100e360b4:     	cbz	x0, 0x100e360d4 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x4e0>
100e360b8:     	ldr	x8, [x0]
100e360bc:     	subs	x8, x8, #0x1
100e360c0:     	str	x8, [x0]
100e360c4:     	b.ne	0x100e360d4 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x4e0>
100e360c8:     	ldr	x8, [x0, #0x8]
100e360cc:     	ldr	x8, [x8, #0x30]
100e360d0:     	blr	x8
100e360d4:     	cbz	x20, 0x100e360f8 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x504>
100e360d8:     	ldr	x8, [x20]
100e360dc:     	subs	x8, x8, #0x1
100e360e0:     	str	x8, [x20]
100e360e4:     	b.ne	0x100e360f8 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x504>
100e360e8:     	ldr	x8, [x20, #0x8]
100e360ec:     	ldr	x8, [x8, #0x30]
100e360f0:     	mov	x0, x20
100e360f4:     	blr	x8
100e360f8:     	mov	x0, #0x0                ; =0
100e360fc:     	cbz	x19, 0x100e36128 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x534>
100e36100:     	ldr	x8, [x19]
100e36104:     	subs	x8, x8, #0x1
100e36108:     	str	x8, [x19]
100e3610c:     	b.ne	0x100e36128 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x534>
100e36110:     	ldr	x8, [x19, #0x8]
100e36114:     	ldr	x8, [x8, #0x30]
100e36118:     	mov	x20, x0
100e3611c:     	mov	x0, x19
100e36120:     	blr	x8
100e36124:     	mov	x0, x20
100e36128:     	ldur	x8, [x29, #-0x60]
100e3612c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e36130:     	ldr	x9, [x9, #0x10]
100e36134:     	ldr	x9, [x9]
100e36138:     	cmp	x9, x8
100e3613c:     	b.ne	0x100e36e8c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x1298>
100e36140:     	ldp	x29, x30, [sp, #0x140]
100e36144:     	ldp	x20, x19, [sp, #0x130]
100e36148:     	ldp	x22, x21, [sp, #0x120]
100e3614c:     	ldp	x24, x23, [sp, #0x110]
100e36150:     	ldp	x26, x25, [sp, #0x100]
100e36154:     	ldp	x28, x27, [sp, #0xf0]
100e36158:     	add	sp, sp, #0x150
100e3615c:     	ret
100e36160:     	ldr	x8, [x21, #0x8]
100e36164:     	ldr	x8, [x8, #0x30]
100e36168:     	mov	x0, x21
100e3616c:     	blr	x8
100e36170:     	ldr	x8, [x20]
100e36174:     	subs	x8, x8, #0x1
100e36178:     	str	x8, [x20]
100e3617c:     	b.ne	0x100e3608c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x498>
100e36180:     	ldr	x8, [x20, #0x8]
100e36184:     	ldr	x8, [x8, #0x30]
100e36188:     	mov	x0, x20
100e3618c:     	blr	x8
100e36190:     	ldr	x8, [x19]
100e36194:     	subs	x8, x8, #0x1
100e36198:     	str	x8, [x19]
100e3619c:     	b.ne	0x100e3609c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x4a8>
100e361a0:     	ldr	x8, [x19, #0x8]
100e361a4:     	ldr	x8, [x8, #0x30]
100e361a8:     	mov	x0, x19
100e361ac:     	blr	x8
100e361b0:     	b	0x100e3609c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x4a8>
100e361b4:     	ldr	x8, [x0, #0x8]
100e361b8:     	ldr	x8, [x8, #0x30]
100e361bc:     	blr	x8
100e361c0:     	ldr	x8, [x23]
100e361c4:     	subs	x8, x8, #0x1
100e361c8:     	str	x8, [x23]
100e361cc:     	b.ne	0x100e35fb0 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x3bc>
100e361d0:     	b	0x100e35fa0 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x3ac>
100e361d4:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e361d8:     	cbz	x0, 0x100e36af4 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xf00>
100e361dc:     	mov	x1, x0
100e361e0:     	mov	w8, #0x116              ; =278
100e361e4:     	str	w8, [x23, #0x28]
100e361e8:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e361ec:     	ldr	x2, [x8, #0x340]
100e361f0:     	mov	x0, x22
100e361f4:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e361f8:     	cbz	x0, 0x100e362a0 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x6ac>
100e361fc:     	str	x0, [sp, #0xa0]
100e36200:     	add	x1, sp, #0xa0
100e36204:     	mov	x0, x22
100e36208:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e3620c:     	mov	x25, #0x0               ; =0
100e36210:     	mov	x26, #0x0               ; =0
100e36214:     	mov	x27, #0x0               ; =0
100e36218:     	b	0x100e362c4 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x6d0>
100e3621c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e36220:     	ldr	x2, [x8, #0x348]
100e36224:     	mov	x0, x22
100e36228:     	mov	x1, x28
100e3622c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e36230:     	mov	x25, x0
100e36234:     	cbz	x0, 0x100e36278 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x684>
100e36238:     	mov	x0, x25
100e3623c:     	mov	x1, x24
100e36240:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100e36244:     	mov	x26, x0
100e36248:     	ldr	x8, [x25]
100e3624c:     	subs	x8, x8, #0x1
100e36250:     	str	x8, [x25]
100e36254:     	b.ne	0x100e36268 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x674>
100e36258:     	ldr	x8, [x25, #0x8]
100e3625c:     	ldr	x8, [x8, #0x30]
100e36260:     	mov	x0, x25
100e36264:     	blr	x8
100e36268:     	cbz	w26, 0x100e362cc <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x6d8>
100e3626c:     	cmn	w26, #0x1
100e36270:     	b.ne	0x100e36318 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x724>
100e36274:     	mov	x25, #0x0               ; =0
100e36278:     	mov	x26, #0x0               ; =0
100e3627c:     	mov	x27, #0x0               ; =0
100e36280:     	ldr	q0, [x22, #0x60]
100e36284:     	str	q0, [sp, #0xa0]
100e36288:     	ldr	x8, [x22, #0x70]
100e3628c:     	str	x8, [sp, #0xb0]
100e36290:     	stp	xzr, xzr, [x22, #0x68]
100e36294:     	str	xzr, [x22, #0x60]
100e36298:     	mov	w28, #0x11a             ; =282
100e3629c:     	b	0x100e35e8c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x298>
100e362a0:     	mov	x25, #0x0               ; =0
100e362a4:     	mov	x26, #0x0               ; =0
100e362a8:     	mov	x27, #0x0               ; =0
100e362ac:     	ldr	q0, [x22, #0x60]
100e362b0:     	str	q0, [sp, #0xa0]
100e362b4:     	ldr	x8, [x22, #0x70]
100e362b8:     	str	x8, [sp, #0xb0]
100e362bc:     	stp	xzr, xzr, [x22, #0x68]
100e362c0:     	str	xzr, [x22, #0x60]
100e362c4:     	mov	w28, #0x116             ; =278
100e362c8:     	b	0x100e35e8c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x298>
100e362cc:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e362d0:     	cbz	x0, 0x100e36d28 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x1134>
100e362d4:     	mov	x1, x0
100e362d8:     	mov	w8, #0x11b              ; =283
100e362dc:     	str	w8, [x23, #0x28]
100e362e0:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e362e4:     	ldr	x2, [x8, #0x350]
100e362e8:     	mov	x0, x22
100e362ec:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e362f0:     	cbz	x0, 0x100e3637c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x788>
100e362f4:     	str	x0, [sp, #0xa0]
100e362f8:     	add	x1, sp, #0xa0
100e362fc:     	mov	x0, x22
100e36300:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e36304:     	mov	x25, #0x0               ; =0
100e36308:     	mov	x26, #0x0               ; =0
100e3630c:     	mov	x27, #0x0               ; =0
100e36310:     	mov	w28, #0x11b             ; =283
100e36314:     	b	0x100e35e8c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x298>
100e36318:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e3631c:     	ldr	x8, [x8, #0x388]
100e36320:     	ldr	x9, [x8]
100e36324:     	add	x9, x9, #0x1
100e36328:     	str	x9, [x8]
100e3632c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e36330:     	ldr	x1, [x8, #0x358]
100e36334:     	mov	x0, x24
100e36338:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100e3633c:     	cmp	w0, #0x1
100e36340:     	b.eq	0x100e363a8 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x7b4>
100e36344:     	cmn	w0, #0x1
100e36348:     	b.ne	0x100e36418 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x824>
100e3634c:     	mov	x25, #0x0               ; =0
100e36350:     	mov	x26, #0x0               ; =0
100e36354:     	ldr	q0, [x22, #0x60]
100e36358:     	str	q0, [sp, #0xa0]
100e3635c:     	ldr	x8, [x22, #0x70]
100e36360:     	str	x8, [sp, #0xb0]
100e36364:     	stp	xzr, xzr, [x22, #0x68]
100e36368:     	str	xzr, [x22, #0x60]
100e3636c:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e36370:     	ldr	x27, [x27, #0x388]
100e36374:     	mov	w28, #0x11e             ; =286
100e36378:     	b	0x100e35e8c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x298>
100e3637c:     	mov	x25, #0x0               ; =0
100e36380:     	mov	x26, #0x0               ; =0
100e36384:     	mov	x27, #0x0               ; =0
100e36388:     	ldr	q0, [x22, #0x60]
100e3638c:     	str	q0, [sp, #0xa0]
100e36390:     	ldr	x8, [x22, #0x70]
100e36394:     	str	x8, [sp, #0xb0]
100e36398:     	stp	xzr, xzr, [x22, #0x68]
100e3639c:     	str	xzr, [x22, #0x60]
100e363a0:     	mov	w28, #0x11b             ; =283
100e363a4:     	b	0x100e35e8c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x298>
100e363a8:     	mov	w8, #0x11f              ; =287
100e363ac:     	str	w8, [x23, #0x28]
100e363b0:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e363b4:     	ldr	x2, [x8, #0x360]
100e363b8:     	mov	x0, x22
100e363bc:     	mov	x1, x28
100e363c0:     	mov	x3, x19
100e363c4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e363c8:     	cbnz	x0, 0x100e36548 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x954>
100e363cc:     	ldr	q0, [x22, #0x60]
100e363d0:     	str	q0, [sp, #0xa0]
100e363d4:     	ldr	x8, [x22, #0x70]
100e363d8:     	str	x8, [sp, #0xb0]
100e363dc:     	stp	xzr, xzr, [x22, #0x68]
100e363e0:     	str	xzr, [x22, #0x60]
100e363e4:     	str	x8, [sp, #0x90]
100e363e8:     	ldr	q0, [sp, #0xa0]
100e363ec:     	str	q0, [sp, #0x80]
100e363f0:     	mov	x25, #0x0               ; =0
100e363f4:     	mov	x26, #0x0               ; =0
100e363f8:     	ldr	q0, [sp, #0x80]
100e363fc:     	str	q0, [sp, #0xa0]
100e36400:     	ldr	x8, [sp, #0x90]
100e36404:     	str	x8, [sp, #0xb0]
100e36408:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e3640c:     	ldr	x27, [x27, #0x388]
100e36410:     	mov	w28, #0x11f             ; =287
100e36414:     	b	0x100e35e8c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x298>
100e36418:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e3641c:     	ldr	x1, [x8, #0x368]
100e36420:     	mov	x0, x24
100e36424:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100e36428:     	cmp	w0, #0x1
100e3642c:     	b.eq	0x100e36468 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x874>
100e36430:     	cmn	w0, #0x1
100e36434:     	b.ne	0x100e364d8 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x8e4>
100e36438:     	mov	x25, #0x0               ; =0
100e3643c:     	mov	x26, #0x0               ; =0
100e36440:     	ldr	q0, [x22, #0x60]
100e36444:     	str	q0, [sp, #0xa0]
100e36448:     	ldr	x8, [x22, #0x70]
100e3644c:     	str	x8, [sp, #0xb0]
100e36450:     	stp	xzr, xzr, [x22, #0x68]
100e36454:     	str	xzr, [x22, #0x60]
100e36458:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e3645c:     	ldr	x27, [x27, #0x388]
100e36460:     	mov	w28, #0x120             ; =288
100e36464:     	b	0x100e35e8c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x298>
100e36468:     	mov	w8, #0x121              ; =289
100e3646c:     	str	w8, [x23, #0x28]
100e36470:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e36474:     	ldr	x2, [x8, #0x370]
100e36478:     	mov	x0, x22
100e3647c:     	mov	x1, x28
100e36480:     	mov	x3, x19
100e36484:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e36488:     	cbnz	x0, 0x100e365d4 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x9e0>
100e3648c:     	ldr	q0, [x22, #0x60]
100e36490:     	str	q0, [sp, #0xa0]
100e36494:     	ldr	x8, [x22, #0x70]
100e36498:     	str	x8, [sp, #0xb0]
100e3649c:     	stp	xzr, xzr, [x22, #0x68]
100e364a0:     	str	xzr, [x22, #0x60]
100e364a4:     	str	x8, [sp, #0x90]
100e364a8:     	ldr	q0, [sp, #0xa0]
100e364ac:     	str	q0, [sp, #0x80]
100e364b0:     	mov	x25, #0x0               ; =0
100e364b4:     	mov	x26, #0x0               ; =0
100e364b8:     	ldr	q0, [sp, #0x80]
100e364bc:     	str	q0, [sp, #0xa0]
100e364c0:     	ldr	x8, [sp, #0x90]
100e364c4:     	str	x8, [sp, #0xb0]
100e364c8:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e364cc:     	ldr	x27, [x27, #0x388]
100e364d0:     	mov	w28, #0x121             ; =289
100e364d4:     	b	0x100e35e8c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x298>
100e364d8:     	mov	w8, #0x123              ; =291
100e364dc:     	str	w8, [x23, #0x28]
100e364e0:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e364e4:     	ldr	x2, [x8, #0x378]
100e364e8:     	mov	x0, x22
100e364ec:     	mov	x1, x28
100e364f0:     	mov	x3, x19
100e364f4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e364f8:     	cbnz	x0, 0x100e3693c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xd48>
100e364fc:     	ldr	q0, [x22, #0x60]
100e36500:     	str	q0, [sp, #0xa0]
100e36504:     	ldr	x8, [x22, #0x70]
100e36508:     	str	x8, [sp, #0xb0]
100e3650c:     	stp	xzr, xzr, [x22, #0x68]
100e36510:     	str	xzr, [x22, #0x60]
100e36514:     	str	x8, [sp, #0x90]
100e36518:     	ldr	q0, [sp, #0xa0]
100e3651c:     	str	q0, [sp, #0x80]
100e36520:     	mov	x25, #0x0               ; =0
100e36524:     	mov	x26, #0x0               ; =0
100e36528:     	ldr	q0, [sp, #0x80]
100e3652c:     	str	q0, [sp, #0xa0]
100e36530:     	ldr	x8, [sp, #0x90]
100e36534:     	str	x8, [sp, #0xb0]
100e36538:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e3653c:     	ldr	x27, [x27, #0x388]
100e36540:     	mov	w28, #0x123             ; =291
100e36544:     	b	0x100e35e8c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x298>
100e36548:     	mov	x26, x0
100e3654c:     	bl	0x1024c23e4 <_MAKE_UNPACK_ITERATOR>
100e36550:     	mov	x25, x0
100e36554:     	ldr	x8, [x26]
100e36558:     	subs	x8, x8, #0x1
100e3655c:     	str	x8, [x26]
100e36560:     	b.ne	0x100e36574 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x980>
100e36564:     	ldr	x8, [x26, #0x8]
100e36568:     	ldr	x8, [x8, #0x30]
100e3656c:     	mov	x0, x26
100e36570:     	blr	x8
100e36574:     	cbz	x25, 0x100e363cc <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x7d8>
100e36578:     	add	x1, sp, #0xa0
100e3657c:     	mov	x0, x22
100e36580:     	mov	x2, x25
100e36584:     	mov	w3, #0x0                ; =0
100e36588:     	mov	w4, #0x2                ; =2
100e3658c:     	bl	0x100e36e90 <_UNPACK_NEXT>
100e36590:     	mov	x26, x0
100e36594:     	cbz	x0, 0x100e36a54 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xe60>
100e36598:     	add	x1, sp, #0xa0
100e3659c:     	mov	x0, x22
100e365a0:     	mov	x2, x25
100e365a4:     	mov	w3, #0x1                ; =1
100e365a8:     	mov	w4, #0x2                ; =2
100e365ac:     	bl	0x100e36e90 <_UNPACK_NEXT>
100e365b0:     	mov	x28, x0
100e365b4:     	cbz	x0, 0x100e36a58 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xe64>
100e365b8:     	add	x1, sp, #0xa0
100e365bc:     	mov	x0, x22
100e365c0:     	mov	x2, x25
100e365c4:     	mov	w3, #0x2                ; =2
100e365c8:     	bl	0x100e36f0c <_UNPACK_ITERATOR_CHECK>
100e365cc:     	tbnz	w0, #0x0, 0x100e3665c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xa68>
100e365d0:     	b	0x100e36a58 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xe64>
100e365d4:     	mov	x26, x0
100e365d8:     	bl	0x1024c23e4 <_MAKE_UNPACK_ITERATOR>
100e365dc:     	mov	x25, x0
100e365e0:     	ldr	x8, [x26]
100e365e4:     	subs	x8, x8, #0x1
100e365e8:     	str	x8, [x26]
100e365ec:     	b.ne	0x100e36600 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xa0c>
100e365f0:     	mov	x0, x26
100e365f4:     	ldr	x8, [x26, #0x8]
100e365f8:     	ldr	x8, [x8, #0x30]
100e365fc:     	blr	x8
100e36600:     	cbz	x25, 0x100e3648c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x898>
100e36604:     	add	x1, sp, #0xa0
100e36608:     	mov	x0, x22
100e3660c:     	mov	x2, x25
100e36610:     	mov	w3, #0x0                ; =0
100e36614:     	mov	w4, #0x2                ; =2
100e36618:     	bl	0x100e36e90 <_UNPACK_NEXT>
100e3661c:     	mov	x26, x0
100e36620:     	cbz	x0, 0x100e36b2c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xf38>
100e36624:     	add	x1, sp, #0xa0
100e36628:     	mov	x0, x22
100e3662c:     	mov	x2, x25
100e36630:     	mov	w3, #0x1                ; =1
100e36634:     	mov	w4, #0x2                ; =2
100e36638:     	bl	0x100e36e90 <_UNPACK_NEXT>
100e3663c:     	mov	x28, x0
100e36640:     	cbz	x0, 0x100e36b30 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xf3c>
100e36644:     	add	x1, sp, #0xa0
100e36648:     	mov	x0, x22
100e3664c:     	mov	x2, x25
100e36650:     	mov	w3, #0x2                ; =2
100e36654:     	bl	0x100e36f0c <_UNPACK_ITERATOR_CHECK>
100e36658:     	tbz	w0, #0x0, 0x100e36b30 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xf3c>
100e3665c:     	ldr	x8, [x25]
100e36660:     	subs	x8, x8, #0x1
100e36664:     	str	x8, [x25]
100e36668:     	b.eq	0x100e36bd8 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xfe4>
100e3666c:     	ldr	x8, [x26]
100e36670:     	cbz	x8, 0x100e36bf0 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xffc>
100e36674:     	ldr	x8, [x28]
100e36678:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e3667c:     	ldr	x27, [x27, #0x388]
100e36680:     	mov	x25, x28
100e36684:     	cbnz	x8, 0x100e36698 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xaa4>
100e36688:     	ldr	x8, [x28, #0x8]
100e3668c:     	ldr	x8, [x8, #0x30]
100e36690:     	mov	x0, x28
100e36694:     	blr	x8
100e36698:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e3669c:     	ldr	x2, [x8, #0x380]
100e366a0:     	mov	x0, x22
100e366a4:     	ldr	x1, [sp, #0x58]
100e366a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e366ac:     	cbz	x0, 0x100e36b0c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xf18>
100e366b0:     	mov	x28, x0
100e366b4:     	mov	w8, #0x124              ; =292
100e366b8:     	str	w8, [x23, #0x28]
100e366bc:     	stur	x26, [x29, #-0x80]
100e366c0:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e366c4:     	add	x8, x8, #0x388
100e366c8:     	ldp	x9, x4, [x8]
100e366cc:     	sub	x2, x29, #0x80
100e366d0:     	add	x3, x9, #0x18
100e366d4:     	mov	x0, x22
100e366d8:     	mov	x1, x28
100e366dc:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100e366e0:     	str	x0, [sp, #0x50]
100e366e4:     	ldr	x8, [x28]
100e366e8:     	subs	x8, x8, #0x1
100e366ec:     	str	x8, [x28]
100e366f0:     	b.ne	0x100e36704 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xb10>
100e366f4:     	ldr	x8, [x28, #0x8]
100e366f8:     	ldr	x8, [x8, #0x30]
100e366fc:     	mov	x0, x28
100e36700:     	blr	x8
100e36704:     	ldr	x8, [sp, #0x50]
100e36708:     	cbz	x8, 0x100e36b0c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xf18>
100e3670c:     	ldr	x8, [x26]
100e36710:     	subs	x8, x8, #0x1
100e36714:     	str	x8, [x26]
100e36718:     	b.ne	0x100e3672c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xb38>
100e3671c:     	ldr	x8, [x26, #0x8]
100e36720:     	ldr	x8, [x8, #0x30]
100e36724:     	mov	x0, x26
100e36728:     	blr	x8
100e3672c:     	adrp	x21, 0x102623000 <__MergedGlobals.114+0x330>
100e36730:     	add	x21, x21, #0xc0
100e36734:     	ldr	x26, [x21, #0x2d8]
100e36738:     	mov	w0, #0x6                ; =6
100e3673c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100e36740:     	mov	x28, x0
100e36744:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e36748:     	ldr	x2, [x2, #0x3a0]
100e3674c:     	mov	x1, x26
100e36750:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e36754:     	ldr	x1, [x21, #0x2e0]
100e36758:     	str	x28, [sp, #0x48]
100e3675c:     	mov	x0, x28
100e36760:     	mov	x2, x20
100e36764:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e36768:     	ldr	x8, [x21, #0x2e8]
100e3676c:     	str	x8, [sp, #0x40]
100e36770:     	ldr	x2, [x21]
100e36774:     	mov	x0, x22
100e36778:     	mov	x1, x24
100e3677c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e36780:     	cbz	x0, 0x100e36cdc <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x10e8>
100e36784:     	mov	x28, x0
100e36788:     	mov	w8, #0x12c              ; =300
100e3678c:     	str	w8, [x23, #0x28]
100e36790:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e36794:     	ldr	x2, [x8, #0xf30]
100e36798:     	mov	x0, x22
100e3679c:     	mov	x1, x28
100e367a0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e367a4:     	mov	x26, x0
100e367a8:     	ldr	x8, [x28]
100e367ac:     	subs	x8, x8, #0x1
100e367b0:     	str	x8, [x28]
100e367b4:     	b.ne	0x100e367c8 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xbd4>
100e367b8:     	ldr	x8, [x28, #0x8]
100e367bc:     	ldr	x8, [x8, #0x30]
100e367c0:     	mov	x0, x28
100e367c4:     	blr	x8
100e367c8:     	cbz	x26, 0x100e36cdc <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x10e8>
100e367cc:     	ldp	x1, x0, [sp, #0x40]
100e367d0:     	mov	x2, x26
100e367d4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e367d8:     	ldr	x8, [x26]
100e367dc:     	subs	x8, x8, #0x1
100e367e0:     	str	x8, [x26]
100e367e4:     	b.ne	0x100e367f8 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xc04>
100e367e8:     	ldr	x8, [x26, #0x8]
100e367ec:     	ldr	x8, [x8, #0x30]
100e367f0:     	mov	x0, x26
100e367f4:     	blr	x8
100e367f8:     	adrp	x21, 0x102623000 <__MergedGlobals.114+0x330>
100e367fc:     	add	x21, x21, #0x240
100e36800:     	ldr	x1, [x21]
100e36804:     	ldp	x0, x26, [sp, #0x48]
100e36808:     	mov	x2, x26
100e3680c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e36810:     	ldr	x28, [x21, #0x170]
100e36814:     	mov	x0, x22
100e36818:     	mov	x1, x26
100e3681c:     	bl	0x10256fa2c <_BUILTIN_LEN>
100e36820:     	cbz	x0, 0x100e36d40 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x114c>
100e36824:     	mov	x26, x0
100e36828:     	ldr	x0, [sp, #0x48]
100e3682c:     	mov	x1, x28
100e36830:     	mov	x2, x26
100e36834:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e36838:     	ldr	x8, [x26]
100e3683c:     	subs	x8, x8, #0x1
100e36840:     	str	x8, [x26]
100e36844:     	b.ne	0x100e36858 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xc64>
100e36848:     	ldr	x8, [x26, #0x8]
100e3684c:     	ldr	x8, [x8, #0x30]
100e36850:     	mov	x0, x26
100e36854:     	blr	x8
100e36858:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e3685c:     	ldr	x1, [x8, #0x3b8]
100e36860:     	ldr	x0, [sp, #0x48]
100e36864:     	mov	x2, x25
100e36868:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e3686c:     	ldr	x0, [x22, #0x38]
100e36870:     	bl	0x100e25660 <_popFrameStack>
100e36874:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e36878:     	ldr	x8, [x8, #0x388]
100e3687c:     	cmp	x27, x8
100e36880:     	b.eq	0x100e36898 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xca4>
100e36884:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e36888:     	ldr	x1, [x8, #0x3c0]
100e3688c:     	ldr	x0, [sp, #0x48]
100e36890:     	mov	x2, x27
100e36894:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e36898:     	ldr	x8, [sp, #0x48]
100e3689c:     	ldr	x9, [x8]
100e368a0:     	add	x9, x9, #0x1
100e368a4:     	str	x9, [x8]
100e368a8:     	ldr	x8, [x24]
100e368ac:     	subs	x8, x8, #0x1
100e368b0:     	str	x8, [x24]
100e368b4:     	b.eq	0x100e36d98 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x11a4>
100e368b8:     	ldr	x8, [x27]
100e368bc:     	subs	x8, x8, #0x1
100e368c0:     	str	x8, [x27]
100e368c4:     	b.eq	0x100e36db8 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x11c4>
100e368c8:     	ldr	x9, [sp, #0x50]
100e368cc:     	ldr	x8, [x9]
100e368d0:     	subs	x8, x8, #0x1
100e368d4:     	str	x8, [x9]
100e368d8:     	b.eq	0x100e36ddc <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x11e8>
100e368dc:     	ldr	x8, [x25]
100e368e0:     	subs	x8, x8, #0x1
100e368e4:     	str	x8, [x25]
100e368e8:     	b.eq	0x100e36dfc <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x1208>
100e368ec:     	ldr	x8, [sp, #0x48]
100e368f0:     	ldr	x9, [x8]
100e368f4:     	subs	x9, x9, #0x1
100e368f8:     	str	x9, [x8]
100e368fc:     	b.eq	0x100e36e20 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x122c>
100e36900:     	ldr	x9, [sp, #0x58]
100e36904:     	ldr	x8, [x9]
100e36908:     	subs	x8, x8, #0x1
100e3690c:     	str	x8, [x9]
100e36910:     	b.eq	0x100e36e44 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x1250>
100e36914:     	ldr	x8, [x20]
100e36918:     	subs	x8, x8, #0x1
100e3691c:     	str	x8, [x20]
100e36920:     	b.eq	0x100e36e64 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x1270>
100e36924:     	ldr	x8, [x19]
100e36928:     	subs	x8, x8, #0x1
100e3692c:     	str	x8, [x19]
100e36930:     	ldr	x0, [sp, #0x48]
100e36934:     	b.ne	0x100e36128 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x534>
100e36938:     	b	0x100e36110 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x51c>
100e3693c:     	mov	x25, x0
100e36940:     	bl	0x1024c23e4 <_MAKE_UNPACK_ITERATOR>
100e36944:     	mov	x27, x0
100e36948:     	ldr	x8, [x25]
100e3694c:     	subs	x8, x8, #0x1
100e36950:     	str	x8, [x25]
100e36954:     	b.ne	0x100e36968 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xd74>
100e36958:     	mov	x0, x25
100e3695c:     	ldr	x8, [x25, #0x8]
100e36960:     	ldr	x8, [x8, #0x30]
100e36964:     	blr	x8
100e36968:     	cbz	x27, 0x100e364fc <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x908>
100e3696c:     	add	x1, sp, #0xa0
100e36970:     	mov	x0, x22
100e36974:     	mov	x2, x27
100e36978:     	mov	w3, #0x0                ; =0
100e3697c:     	mov	w4, #0x3                ; =3
100e36980:     	bl	0x100e36e90 <_UNPACK_NEXT>
100e36984:     	mov	x26, x0
100e36988:     	cbz	x0, 0x100e36bcc <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xfd8>
100e3698c:     	add	x1, sp, #0xa0
100e36990:     	mov	x0, x22
100e36994:     	mov	x2, x27
100e36998:     	mov	w3, #0x1                ; =1
100e3699c:     	mov	w4, #0x3                ; =3
100e369a0:     	bl	0x100e36e90 <_UNPACK_NEXT>
100e369a4:     	mov	x25, x0
100e369a8:     	cbz	x0, 0x100e36c18 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x1024>
100e369ac:     	add	x1, sp, #0xa0
100e369b0:     	mov	x0, x22
100e369b4:     	mov	x2, x27
100e369b8:     	mov	w3, #0x2                ; =2
100e369bc:     	mov	w4, #0x3                ; =3
100e369c0:     	bl	0x100e36e90 <_UNPACK_NEXT>
100e369c4:     	mov	x28, x0
100e369c8:     	cbz	x0, 0x100e36c1c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x1028>
100e369cc:     	add	x1, sp, #0xa0
100e369d0:     	mov	x0, x22
100e369d4:     	mov	x2, x27
100e369d8:     	mov	w3, #0x3                ; =3
100e369dc:     	bl	0x100e36f0c <_UNPACK_ITERATOR_CHECK>
100e369e0:     	tbz	w0, #0x0, 0x100e36c1c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x1028>
100e369e4:     	ldr	x8, [x27]
100e369e8:     	subs	x8, x8, #0x1
100e369ec:     	str	x8, [x27]
100e369f0:     	b.eq	0x100e36d54 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x1160>
100e369f4:     	ldr	x8, [x26]
100e369f8:     	cbz	x8, 0x100e36d6c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x1178>
100e369fc:     	ldr	x8, [x25]
100e36a00:     	cbz	x8, 0x100e36d84 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x1190>
100e36a04:     	ldr	x8, [x28]
100e36a08:     	add	x8, x8, #0x1
100e36a0c:     	str	x8, [x28]
100e36a10:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e36a14:     	ldr	x8, [x8, #0x388]
100e36a18:     	ldr	x9, [x8]
100e36a1c:     	subs	x9, x9, #0x1
100e36a20:     	str	x9, [x8]
100e36a24:     	b.ne	0x100e36a3c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xe48>
100e36a28:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e36a2c:     	ldr	x0, [x0, #0x388]
100e36a30:     	ldr	x8, [x0, #0x8]
100e36a34:     	ldr	x8, [x8, #0x30]
100e36a38:     	blr	x8
100e36a3c:     	ldr	x8, [x28]
100e36a40:     	mov	x27, x28
100e36a44:     	subs	x8, x8, #0x1
100e36a48:     	str	x8, [x28]
100e36a4c:     	b.ne	0x100e36698 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xaa4>
100e36a50:     	b	0x100e36688 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xa94>
100e36a54:     	mov	x28, #0x0               ; =0
100e36a58:     	ldr	q0, [sp, #0xa0]
100e36a5c:     	stur	q0, [x29, #-0x80]
100e36a60:     	ldr	x8, [sp, #0xb0]
100e36a64:     	stur	x8, [x29, #-0x70]
100e36a68:     	stp	xzr, xzr, [sp, #0xa8]
100e36a6c:     	str	xzr, [sp, #0xa0]
100e36a70:     	ldr	x8, [x25]
100e36a74:     	subs	x8, x8, #0x1
100e36a78:     	str	x8, [x25]
100e36a7c:     	b.ne	0x100e36a90 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xe9c>
100e36a80:     	ldr	x8, [x25, #0x8]
100e36a84:     	ldr	x8, [x8, #0x30]
100e36a88:     	mov	x0, x25
100e36a8c:     	blr	x8
100e36a90:     	ldur	q0, [x29, #-0x80]
100e36a94:     	str	q0, [sp, #0x80]
100e36a98:     	ldur	x8, [x29, #-0x70]
100e36a9c:     	str	x8, [sp, #0x90]
100e36aa0:     	stp	xzr, xzr, [sp, #0xa8]
100e36aa4:     	str	xzr, [sp, #0xa0]
100e36aa8:     	cbz	x26, 0x100e36acc <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xed8>
100e36aac:     	ldr	x8, [x26]
100e36ab0:     	subs	x8, x8, #0x1
100e36ab4:     	str	x8, [x26]
100e36ab8:     	b.ne	0x100e36acc <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xed8>
100e36abc:     	ldr	x8, [x26, #0x8]
100e36ac0:     	ldr	x8, [x8, #0x30]
100e36ac4:     	mov	x0, x26
100e36ac8:     	blr	x8
100e36acc:     	cbz	x28, 0x100e363f0 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x7fc>
100e36ad0:     	ldr	x8, [x28]
100e36ad4:     	subs	x8, x8, #0x1
100e36ad8:     	str	x8, [x28]
100e36adc:     	b.ne	0x100e363f0 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x7fc>
100e36ae0:     	ldr	x8, [x28, #0x8]
100e36ae4:     	ldr	x8, [x8, #0x30]
100e36ae8:     	mov	x0, x28
100e36aec:     	blr	x8
100e36af0:     	b	0x100e363f0 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x7fc>
100e36af4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e36af8:     	ldr	x2, [x8, #0xf38]
100e36afc:     	add	x1, sp, #0xa0
100e36b00:     	mov	x0, x22
100e36b04:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e36b08:     	b	0x100e3620c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x618>
100e36b0c:     	ldr	q0, [x22, #0x60]
100e36b10:     	str	q0, [sp, #0xa0]
100e36b14:     	ldr	x8, [x22, #0x70]
100e36b18:     	str	x8, [sp, #0xb0]
100e36b1c:     	stp	xzr, xzr, [x22, #0x68]
100e36b20:     	str	xzr, [x22, #0x60]
100e36b24:     	mov	w28, #0x124             ; =292
100e36b28:     	b	0x100e35e8c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x298>
100e36b2c:     	mov	x28, #0x0               ; =0
100e36b30:     	ldr	q0, [sp, #0xa0]
100e36b34:     	stur	q0, [x29, #-0x80]
100e36b38:     	ldr	x8, [sp, #0xb0]
100e36b3c:     	stur	x8, [x29, #-0x70]
100e36b40:     	stp	xzr, xzr, [sp, #0xa8]
100e36b44:     	str	xzr, [sp, #0xa0]
100e36b48:     	ldr	x8, [x25]
100e36b4c:     	subs	x8, x8, #0x1
100e36b50:     	str	x8, [x25]
100e36b54:     	b.ne	0x100e36b68 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xf74>
100e36b58:     	ldr	x8, [x25, #0x8]
100e36b5c:     	ldr	x8, [x8, #0x30]
100e36b60:     	mov	x0, x25
100e36b64:     	blr	x8
100e36b68:     	ldur	q0, [x29, #-0x80]
100e36b6c:     	str	q0, [sp, #0x80]
100e36b70:     	ldur	x8, [x29, #-0x70]
100e36b74:     	str	x8, [sp, #0x90]
100e36b78:     	stp	xzr, xzr, [sp, #0xa8]
100e36b7c:     	str	xzr, [sp, #0xa0]
100e36b80:     	cbz	x26, 0x100e36ba4 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xfb0>
100e36b84:     	ldr	x8, [x26]
100e36b88:     	subs	x8, x8, #0x1
100e36b8c:     	str	x8, [x26]
100e36b90:     	b.ne	0x100e36ba4 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xfb0>
100e36b94:     	ldr	x8, [x26, #0x8]
100e36b98:     	ldr	x8, [x8, #0x30]
100e36b9c:     	mov	x0, x26
100e36ba0:     	blr	x8
100e36ba4:     	cbz	x28, 0x100e364b0 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x8bc>
100e36ba8:     	ldr	x8, [x28]
100e36bac:     	subs	x8, x8, #0x1
100e36bb0:     	str	x8, [x28]
100e36bb4:     	b.ne	0x100e364b0 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x8bc>
100e36bb8:     	ldr	x8, [x28, #0x8]
100e36bbc:     	ldr	x8, [x8, #0x30]
100e36bc0:     	mov	x0, x28
100e36bc4:     	blr	x8
100e36bc8:     	b	0x100e364b0 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x8bc>
100e36bcc:     	mov	x28, #0x0               ; =0
100e36bd0:     	mov	x25, #0x0               ; =0
100e36bd4:     	b	0x100e36c1c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x1028>
100e36bd8:     	ldr	x8, [x25, #0x8]
100e36bdc:     	ldr	x8, [x8, #0x30]
100e36be0:     	mov	x0, x25
100e36be4:     	blr	x8
100e36be8:     	ldr	x8, [x26]
100e36bec:     	cbnz	x8, 0x100e36674 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xa80>
100e36bf0:     	ldr	x8, [x26, #0x8]
100e36bf4:     	ldr	x8, [x8, #0x30]
100e36bf8:     	mov	x0, x26
100e36bfc:     	blr	x8
100e36c00:     	ldr	x8, [x28]
100e36c04:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e36c08:     	ldr	x27, [x27, #0x388]
100e36c0c:     	mov	x25, x28
100e36c10:     	cbnz	x8, 0x100e36698 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xaa4>
100e36c14:     	b	0x100e36688 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xa94>
100e36c18:     	mov	x28, #0x0               ; =0
100e36c1c:     	ldr	q0, [sp, #0xa0]
100e36c20:     	stur	q0, [x29, #-0x80]
100e36c24:     	ldr	x8, [sp, #0xb0]
100e36c28:     	stur	x8, [x29, #-0x70]
100e36c2c:     	stp	xzr, xzr, [sp, #0xa8]
100e36c30:     	str	xzr, [sp, #0xa0]
100e36c34:     	ldr	x8, [x27]
100e36c38:     	subs	x8, x8, #0x1
100e36c3c:     	str	x8, [x27]
100e36c40:     	b.ne	0x100e36c54 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x1060>
100e36c44:     	ldr	x8, [x27, #0x8]
100e36c48:     	ldr	x8, [x8, #0x30]
100e36c4c:     	mov	x0, x27
100e36c50:     	blr	x8
100e36c54:     	ldur	q0, [x29, #-0x80]
100e36c58:     	str	q0, [sp, #0x80]
100e36c5c:     	ldur	x8, [x29, #-0x70]
100e36c60:     	str	x8, [sp, #0x90]
100e36c64:     	stp	xzr, xzr, [sp, #0xa8]
100e36c68:     	str	xzr, [sp, #0xa0]
100e36c6c:     	cbz	x26, 0x100e36c90 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x109c>
100e36c70:     	ldr	x8, [x26]
100e36c74:     	subs	x8, x8, #0x1
100e36c78:     	str	x8, [x26]
100e36c7c:     	b.ne	0x100e36c90 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x109c>
100e36c80:     	ldr	x8, [x26, #0x8]
100e36c84:     	ldr	x8, [x8, #0x30]
100e36c88:     	mov	x0, x26
100e36c8c:     	blr	x8
100e36c90:     	cbz	x25, 0x100e36cb4 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x10c0>
100e36c94:     	ldr	x8, [x25]
100e36c98:     	subs	x8, x8, #0x1
100e36c9c:     	str	x8, [x25]
100e36ca0:     	b.ne	0x100e36cb4 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x10c0>
100e36ca4:     	ldr	x8, [x25, #0x8]
100e36ca8:     	ldr	x8, [x8, #0x30]
100e36cac:     	mov	x0, x25
100e36cb0:     	blr	x8
100e36cb4:     	cbz	x28, 0x100e36520 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x92c>
100e36cb8:     	ldr	x8, [x28]
100e36cbc:     	subs	x8, x8, #0x1
100e36cc0:     	str	x8, [x28]
100e36cc4:     	b.ne	0x100e36520 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x92c>
100e36cc8:     	ldr	x8, [x28, #0x8]
100e36ccc:     	ldr	x8, [x8, #0x30]
100e36cd0:     	mov	x0, x28
100e36cd4:     	blr	x8
100e36cd8:     	b	0x100e36520 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x92c>
100e36cdc:     	mov	x8, x22
100e36ce0:     	ldr	x9, [x8, #0x60]!
100e36ce4:     	str	x9, [sp, #0xa0]
100e36ce8:     	mov	w28, #0x12c             ; =300
100e36cec:     	ldp	x9, x10, [x22, #0x68]
100e36cf0:     	stp	x9, x10, [sp, #0xa8]
100e36cf4:     	stp	xzr, xzr, [x8, #0x8]
100e36cf8:     	str	xzr, [x8]
100e36cfc:     	ldr	x8, [sp, #0x48]
100e36d00:     	ldr	x9, [x8]
100e36d04:     	subs	x9, x9, #0x1
100e36d08:     	str	x9, [x8]
100e36d0c:     	b.ne	0x100e36d20 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x112c>
100e36d10:     	ldr	x0, [sp, #0x48]
100e36d14:     	ldr	x8, [x0, #0x8]
100e36d18:     	ldr	x8, [x8, #0x30]
100e36d1c:     	blr	x8
100e36d20:     	ldr	x26, [sp, #0x50]
100e36d24:     	b	0x100e35e8c <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x298>
100e36d28:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e36d2c:     	ldr	x2, [x8, #0xf38]
100e36d30:     	add	x1, sp, #0xa0
100e36d34:     	mov	x0, x22
100e36d38:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e36d3c:     	b	0x100e36304 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x710>
100e36d40:     	mov	x8, x22
100e36d44:     	ldr	x9, [x8, #0x60]!
100e36d48:     	str	x9, [sp, #0xa0]
100e36d4c:     	mov	w28, #0x12e             ; =302
100e36d50:     	b	0x100e36cec <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x10f8>
100e36d54:     	ldr	x8, [x27, #0x8]
100e36d58:     	ldr	x8, [x8, #0x30]
100e36d5c:     	mov	x0, x27
100e36d60:     	blr	x8
100e36d64:     	ldr	x8, [x26]
100e36d68:     	cbnz	x8, 0x100e369fc <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xe08>
100e36d6c:     	ldr	x8, [x26, #0x8]
100e36d70:     	ldr	x8, [x8, #0x30]
100e36d74:     	mov	x0, x26
100e36d78:     	blr	x8
100e36d7c:     	ldr	x8, [x25]
100e36d80:     	cbnz	x8, 0x100e36a04 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xe10>
100e36d84:     	ldr	x8, [x25, #0x8]
100e36d88:     	ldr	x8, [x8, #0x30]
100e36d8c:     	mov	x0, x25
100e36d90:     	blr	x8
100e36d94:     	b	0x100e36a04 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xe10>
100e36d98:     	ldr	x8, [x24, #0x8]
100e36d9c:     	ldr	x8, [x8, #0x30]
100e36da0:     	mov	x0, x24
100e36da4:     	blr	x8
100e36da8:     	ldr	x8, [x27]
100e36dac:     	subs	x8, x8, #0x1
100e36db0:     	str	x8, [x27]
100e36db4:     	b.ne	0x100e368c8 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xcd4>
100e36db8:     	ldr	x8, [x27, #0x8]
100e36dbc:     	ldr	x8, [x8, #0x30]
100e36dc0:     	mov	x0, x27
100e36dc4:     	blr	x8
100e36dc8:     	ldr	x9, [sp, #0x50]
100e36dcc:     	ldr	x8, [x9]
100e36dd0:     	subs	x8, x8, #0x1
100e36dd4:     	str	x8, [x9]
100e36dd8:     	b.ne	0x100e368dc <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xce8>
100e36ddc:     	ldr	x0, [sp, #0x50]
100e36de0:     	ldr	x8, [x0, #0x8]
100e36de4:     	ldr	x8, [x8, #0x30]
100e36de8:     	blr	x8
100e36dec:     	ldr	x8, [x25]
100e36df0:     	subs	x8, x8, #0x1
100e36df4:     	str	x8, [x25]
100e36df8:     	b.ne	0x100e368ec <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xcf8>
100e36dfc:     	ldr	x8, [x25, #0x8]
100e36e00:     	ldr	x8, [x8, #0x30]
100e36e04:     	mov	x0, x25
100e36e08:     	blr	x8
100e36e0c:     	ldr	x8, [sp, #0x48]
100e36e10:     	ldr	x9, [x8]
100e36e14:     	subs	x9, x9, #0x1
100e36e18:     	str	x9, [x8]
100e36e1c:     	b.ne	0x100e36900 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xd0c>
100e36e20:     	ldr	x0, [sp, #0x48]
100e36e24:     	ldr	x8, [x0, #0x8]
100e36e28:     	ldr	x8, [x8, #0x30]
100e36e2c:     	blr	x8
100e36e30:     	ldr	x9, [sp, #0x58]
100e36e34:     	ldr	x8, [x9]
100e36e38:     	subs	x8, x8, #0x1
100e36e3c:     	str	x8, [x9]
100e36e40:     	b.ne	0x100e36914 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xd20>
100e36e44:     	mov	x0, x9
100e36e48:     	ldr	x8, [x9, #0x8]
100e36e4c:     	ldr	x8, [x8, #0x30]
100e36e50:     	blr	x8
100e36e54:     	ldr	x8, [x20]
100e36e58:     	subs	x8, x8, #0x1
100e36e5c:     	str	x8, [x20]
100e36e60:     	b.ne	0x100e36924 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0xd30>
100e36e64:     	ldr	x8, [x20, #0x8]
100e36e68:     	ldr	x8, [x8, #0x30]
100e36e6c:     	mov	x0, x20
100e36e70:     	blr	x8
100e36e74:     	ldr	x8, [x19]
100e36e78:     	subs	x8, x8, #0x1
100e36e7c:     	str	x8, [x19]
100e36e80:     	ldr	x0, [sp, #0x48]
100e36e84:     	b.ne	0x100e36128 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x534>
100e36e88:     	b	0x100e36110 <_impl_backend$services$story_document_route_service$$$function__16__extract_document+0x51c>
100e36e8c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100e37144 <_impl_backend$services$story_document_route_service$$$function__17_handle_post>:
100e37144:     	sub	sp, sp, #0x1b0
100e37148:     	stp	x28, x27, [sp, #0x150]
100e3714c:     	stp	x26, x25, [sp, #0x160]
100e37150:     	stp	x24, x23, [sp, #0x170]
100e37154:     	stp	x22, x21, [sp, #0x180]
100e37158:     	stp	x20, x19, [sp, #0x190]
100e3715c:     	stp	x29, x30, [sp, #0x1a0]
100e37160:     	add	x29, sp, #0x1a0
100e37164:     	mov	x22, x0
100e37168:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e3716c:     	ldr	x8, [x8, #0x10]
100e37170:     	ldr	x8, [x8]
100e37174:     	stur	x8, [x29, #-0x60]
100e37178:     	ldp	x28, x27, [x2]
100e3717c:     	ldr	x19, [x2, #0x10]
100e37180:     	stp	xzr, xzr, [x29, #-0xc0]
100e37184:     	stur	xzr, [x29, #-0xb0]
100e37188:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e3718c:     	ldr	x23, [x8, #0xe78]
100e37190:     	cbz	x23, 0x100e371d0 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x8c>
100e37194:     	ldr	x8, [x23]
100e37198:     	cmp	x8, #0x2
100e3719c:     	b.lt	0x100e371ac <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x68>
100e371a0:     	sub	x8, x8, #0x1
100e371a4:     	str	x8, [x23]
100e371a8:     	b	0x100e371d0 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x8c>
100e371ac:     	ldr	x9, [x23, #0x10]
100e371b0:     	cbz	x9, 0x100e371f8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xb4>
100e371b4:     	subs	x8, x8, #0x1
100e371b8:     	str	x8, [x23]
100e371bc:     	b.ne	0x100e371d0 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x8c>
100e371c0:     	ldr	x8, [x23, #0x8]
100e371c4:     	ldr	x8, [x8, #0x30]
100e371c8:     	mov	x0, x23
100e371cc:     	blr	x8
100e371d0:     	adrp	x20, 0x102622000 <__MergedGlobals.111+0x168>
100e371d4:     	add	x20, x20, #0xd88
100e371d8:     	ldr	x1, [x20]
100e371dc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e371e0:     	ldr	x2, [x8, #0xde0]
100e371e4:     	mov	x0, x22
100e371e8:     	mov	w3, #0x38               ; =56
100e371ec:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e371f0:     	mov	x23, x0
100e371f4:     	str	x0, [x20, #0xf0]
100e371f8:     	ldr	x9, [x22, #0x38]
100e371fc:     	add	x10, x23, #0x58
100e37200:     	ldr	x8, [x9, #0x8]
100e37204:     	str	x8, [x23, #0x88]
100e37208:     	str	x10, [x9, #0x8]
100e3720c:     	cbz	x8, 0x100e37258 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x114>
100e37210:     	ldrb	w9, [x8, #0x45]
100e37214:     	cmp	w9, #0x1
100e37218:     	b.eq	0x100e37238 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xf4>
100e3721c:     	ldr	x9, [x8, #0x38]
100e37220:     	ldr	x10, [x8, #0x20]
100e37224:     	ldrsw	x11, [x10, #0xa8]
100e37228:     	add	x10, x10, x11, lsl #1
100e3722c:     	add	x10, x10, #0xb8
100e37230:     	cmp	x9, x10
100e37234:     	b.lo	0x100e37258 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x114>
100e37238:     	ldr	x9, [x23, #0x80]
100e3723c:     	cbz	x9, 0x100e37258 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x114>
100e37240:     	ldr	x8, [x8, #0x28]
100e37244:     	str	x8, [x9, #0x10]
100e37248:     	cbz	x8, 0x100e37258 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x114>
100e3724c:     	ldr	x9, [x8]
100e37250:     	add	x9, x9, #0x1
100e37254:     	str	x9, [x8]
100e37258:     	str	wzr, [x23, #0x40]
100e3725c:     	ldr	x8, [x23]
100e37260:     	add	x8, x8, #0x1
100e37264:     	str	x8, [x23]
100e37268:     	adrp	x21, 0x1025d1000 <_global_constants+0x88>
100e3726c:     	ldr	x0, [x21, #0xde8]
100e37270:     	ldr	x20, [x0, #0x20]
100e37274:     	ldrb	w8, [x20, #0xa]
100e37278:     	cbz	w8, 0x100e3762c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x4e8>
100e3727c:     	ldr	w8, [x20, #0xc]
100e37280:     	cbz	w8, 0x100e372a4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x160>
100e37284:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e37288:     	ldr	w10, [x9, #0x230]
100e3728c:     	cmp	w8, w10
100e37290:     	b.ne	0x100e372c8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x184>
100e37294:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e37298:     	ldr	x0, [x8, #0xe80]
100e3729c:     	tbz	x0, #0x3f, 0x100e372ec <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1a8>
100e372a0:     	b	0x100e3766c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x528>
100e372a4:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e372a8:     	ldr	w8, [x9, #0x200]
100e372ac:     	add	w10, w8, #0x1
100e372b0:     	str	w10, [x9, #0x200]
100e372b4:     	str	w8, [x20, #0xc]
100e372b8:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e372bc:     	ldr	w10, [x9, #0x230]
100e372c0:     	cmp	w8, w10
100e372c4:     	b.eq	0x100e37294 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x150>
100e372c8:     	str	w8, [x9, #0x230]
100e372cc:     	adrp	x24, 0x102622000 <__MergedGlobals.111+0x168>
100e372d0:     	add	x24, x24, #0xe80
100e372d4:     	ldr	x1, [x24, #0x548]
100e372d8:     	ldr	x2, [x1, #0x18]
100e372dc:     	mov	x0, x20
100e372e0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e372e4:     	str	x0, [x24]
100e372e8:     	tbnz	x0, #0x3f, 0x100e3766c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x528>
100e372ec:     	ldrb	w8, [x20, #0x9]
100e372f0:     	mov	w9, #0x1                ; =1
100e372f4:     	lsl	x8, x9, x8
100e372f8:     	add	x8, x20, x8
100e372fc:     	add	x24, x8, #0x20
100e37300:     	add	x8, x24, x0, lsl #4
100e37304:     	ldr	x1, [x8, #0x8]
100e37308:     	cbz	x1, 0x100e37640 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x4fc>
100e3730c:     	mov	x0, x19
100e37310:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
100e37314:     	cmp	w0, #0x1
100e37318:     	b.eq	0x100e37384 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x240>
100e3731c:     	cmn	w0, #0x1
100e37320:     	b.ne	0x100e37474 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x330>
100e37324:     	mov	x25, #0x0               ; =0
100e37328:     	mov	x26, #0x0               ; =0
100e3732c:     	mov	x24, #0x0               ; =0
100e37330:     	ldr	q0, [x22, #0x60]
100e37334:     	stur	q0, [x29, #-0xc0]
100e37338:     	ldr	x8, [x22, #0x70]
100e3733c:     	stur	x8, [x29, #-0xb0]
100e37340:     	stp	xzr, xzr, [x22, #0x68]
100e37344:     	str	xzr, [x22, #0x60]
100e37348:     	mov	w1, #0x136              ; =310
100e3734c:     	mov	x20, x8
100e37350:     	cbz	x8, 0x100e380b0 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xf6c>
100e37354:     	ldr	x8, [x20, #0x18]
100e37358:     	cmp	x8, x23
100e3735c:     	b.eq	0x100e380ec <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xfa8>
100e37360:     	mov	x0, x23
100e37364:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e37368:     	str	x20, [x0, #0x10]
100e3736c:     	ldr	x8, [x20]
100e37370:     	add	x8, x8, #0x1
100e37374:     	str	x8, [x20]
100e37378:     	ldur	x8, [x29, #-0xb0]
100e3737c:     	cbnz	x8, 0x100e380c0 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xf7c>
100e37380:     	b	0x100e380e8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xfa4>
100e37384:     	str	x28, [sp, #0x58]
100e37388:     	mov	x25, #0x0               ; =0
100e3738c:     	mov	x26, #0x0               ; =0
100e37390:     	mov	x24, #0x0               ; =0
100e37394:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e37398:     	ldr	x28, [x28, #0x388]
100e3739c:     	ldr	x8, [x28]
100e373a0:     	add	x8, x8, #0x1
100e373a4:     	str	x8, [x28]
100e373a8:     	ldr	x8, [x22, #0x38]
100e373ac:     	ldr	x9, [x8, #0x8]
100e373b0:     	ldp	x20, x9, [x9, #0x28]
100e373b4:     	str	x9, [x8, #0x8]
100e373b8:     	mov	w8, #-0x1               ; =-1
100e373bc:     	str	w8, [x20, #0x40]
100e373c0:     	ldr	x0, [x20, #0x10]
100e373c4:     	cbz	x0, 0x100e373dc <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x298>
100e373c8:     	str	xzr, [x20, #0x10]
100e373cc:     	ldr	x8, [x0]
100e373d0:     	subs	x8, x8, #0x1
100e373d4:     	str	x8, [x0]
100e373d8:     	b.eq	0x100e3750c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x3c8>
100e373dc:     	ldr	x8, [x20]
100e373e0:     	subs	x8, x8, #0x1
100e373e4:     	str	x8, [x20]
100e373e8:     	b.ne	0x100e373fc <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x2b8>
100e373ec:     	ldr	x8, [x20, #0x8]
100e373f0:     	ldr	x8, [x8, #0x30]
100e373f4:     	mov	x0, x20
100e373f8:     	blr	x8
100e373fc:     	str	xzr, [x20, #0x88]
100e37400:     	cbz	x24, 0x100e37424 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x2e0>
100e37404:     	ldr	x8, [x24]
100e37408:     	subs	x8, x8, #0x1
100e3740c:     	str	x8, [x24]
100e37410:     	b.ne	0x100e37424 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x2e0>
100e37414:     	ldr	x8, [x24, #0x8]
100e37418:     	ldr	x8, [x8, #0x30]
100e3741c:     	mov	x0, x24
100e37420:     	blr	x8
100e37424:     	cbz	x26, 0x100e37438 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x2f4>
100e37428:     	ldr	x8, [x26]
100e3742c:     	subs	x8, x8, #0x1
100e37430:     	str	x8, [x26]
100e37434:     	b.eq	0x100e3752c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x3e8>
100e37438:     	cbz	x25, 0x100e3744c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x308>
100e3743c:     	ldr	x8, [x25]
100e37440:     	subs	x8, x8, #0x1
100e37444:     	str	x8, [x25]
100e37448:     	b.eq	0x100e37544 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x400>
100e3744c:     	ldr	x0, [sp, #0x58]
100e37450:     	ldr	x8, [x0]
100e37454:     	subs	x8, x8, #0x1
100e37458:     	str	x8, [x0]
100e3745c:     	b.eq	0x100e37568 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x424>
100e37460:     	ldr	x8, [x27]
100e37464:     	subs	x8, x8, #0x1
100e37468:     	str	x8, [x27]
100e3746c:     	b.ne	0x100e382bc <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1178>
100e37470:     	b	0x100e37584 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x440>
100e37474:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e37478:     	ldr	x2, [x8, #0xea0]
100e3747c:     	mov	x0, x22
100e37480:     	mov	x1, x28
100e37484:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e37488:     	mov	x25, x0
100e3748c:     	cbz	x0, 0x100e374e4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x3a0>
100e37490:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e37494:     	ldr	x2, [x8, #0xea8]
100e37498:     	mov	x0, x22
100e3749c:     	mov	x1, x28
100e374a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e374a4:     	cbz	x0, 0x100e37860 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x71c>
100e374a8:     	mov	x24, x0
100e374ac:     	ldr	x0, [x21, #0xde8]
100e374b0:     	ldr	x20, [x0, #0x20]
100e374b4:     	ldrb	w8, [x20, #0xa]
100e374b8:     	cbz	w8, 0x100e376a4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x560>
100e374bc:     	ldr	w8, [x20, #0xc]
100e374c0:     	cbz	w8, 0x100e37598 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x454>
100e374c4:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e374c8:     	ldr	w10, [x9, #0x234]
100e374cc:     	cmp	w8, w10
100e374d0:     	b.ne	0x100e375bc <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x478>
100e374d4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e374d8:     	ldr	x0, [x8, #0xe88]
100e374dc:     	tbz	x0, #0x3f, 0x100e375e0 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x49c>
100e374e0:     	b	0x100e376b8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x574>
100e374e4:     	mov	x24, #0x0               ; =0
100e374e8:     	mov	x26, #0x0               ; =0
100e374ec:     	ldr	q0, [x22, #0x60]
100e374f0:     	stur	q0, [x29, #-0xc0]
100e374f4:     	ldr	x8, [x22, #0x70]
100e374f8:     	stur	x8, [x29, #-0xb0]
100e374fc:     	stp	xzr, xzr, [x22, #0x68]
100e37500:     	str	xzr, [x22, #0x60]
100e37504:     	mov	w1, #0x139              ; =313
100e37508:     	b	0x100e378a8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x764>
100e3750c:     	ldr	x8, [x0, #0x8]
100e37510:     	ldr	x8, [x8, #0x30]
100e37514:     	blr	x8
100e37518:     	ldr	x8, [x20]
100e3751c:     	subs	x8, x8, #0x1
100e37520:     	str	x8, [x20]
100e37524:     	b.ne	0x100e373fc <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x2b8>
100e37528:     	b	0x100e373ec <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x2a8>
100e3752c:     	ldr	x8, [x26, #0x8]
100e37530:     	ldr	x8, [x8, #0x30]
100e37534:     	mov	x0, x26
100e37538:     	blr	x8
100e3753c:     	cbnz	x25, 0x100e3743c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x2f8>
100e37540:     	b	0x100e3744c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x308>
100e37544:     	ldr	x8, [x25, #0x8]
100e37548:     	ldr	x8, [x8, #0x30]
100e3754c:     	mov	x0, x25
100e37550:     	blr	x8
100e37554:     	ldr	x0, [sp, #0x58]
100e37558:     	ldr	x8, [x0]
100e3755c:     	subs	x8, x8, #0x1
100e37560:     	str	x8, [x0]
100e37564:     	b.ne	0x100e37460 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x31c>
100e37568:     	ldr	x8, [x0, #0x8]
100e3756c:     	ldr	x8, [x8, #0x30]
100e37570:     	blr	x8
100e37574:     	ldr	x8, [x27]
100e37578:     	subs	x8, x8, #0x1
100e3757c:     	str	x8, [x27]
100e37580:     	b.ne	0x100e382bc <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1178>
100e37584:     	ldr	x8, [x27, #0x8]
100e37588:     	ldr	x8, [x8, #0x30]
100e3758c:     	mov	x0, x27
100e37590:     	blr	x8
100e37594:     	b	0x100e382bc <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1178>
100e37598:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e3759c:     	ldr	w8, [x9, #0x200]
100e375a0:     	add	w10, w8, #0x1
100e375a4:     	str	w10, [x9, #0x200]
100e375a8:     	str	w8, [x20, #0xc]
100e375ac:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e375b0:     	ldr	w10, [x9, #0x234]
100e375b4:     	cmp	w8, w10
100e375b8:     	b.eq	0x100e374d4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x390>
100e375bc:     	str	w8, [x9, #0x234]
100e375c0:     	adrp	x21, 0x102622000 <__MergedGlobals.111+0x168>
100e375c4:     	add	x21, x21, #0xe88
100e375c8:     	ldr	x1, [x21, #0x548]
100e375cc:     	ldr	x2, [x1, #0x18]
100e375d0:     	mov	x0, x20
100e375d4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e375d8:     	str	x0, [x21]
100e375dc:     	tbnz	x0, #0x3f, 0x100e376b8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x574>
100e375e0:     	ldrb	w8, [x20, #0x9]
100e375e4:     	mov	w9, #0x1                ; =1
100e375e8:     	lsl	x8, x9, x8
100e375ec:     	add	x8, x20, x8
100e375f0:     	add	x21, x8, #0x20
100e375f4:     	add	x8, x21, x0, lsl #4
100e375f8:     	ldr	x1, [x8, #0x8]
100e375fc:     	cbnz	x1, 0x100e3771c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x5d8>
100e37600:     	adrp	x26, 0x102622000 <__MergedGlobals.111+0x168>
100e37604:     	add	x26, x26, #0xe88
100e37608:     	ldr	x1, [x26, #0x548]
100e3760c:     	ldr	x2, [x1, #0x18]
100e37610:     	mov	x0, x20
100e37614:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e37618:     	str	x0, [x26]
100e3761c:     	tbnz	x0, #0x3f, 0x100e376b8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x574>
100e37620:     	add	x8, x21, x0, lsl #4
100e37624:     	ldr	x1, [x8, #0x8]
100e37628:     	b	0x100e376b4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x570>
100e3762c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e37630:     	ldr	x1, [x8, #0x3c8]
100e37634:     	bl	0x100e24e9c <_GET_STRING_DICT_VALUE>
100e37638:     	mov	x1, x0
100e3763c:     	b	0x100e37668 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x524>
100e37640:     	adrp	x25, 0x102622000 <__MergedGlobals.111+0x168>
100e37644:     	add	x25, x25, #0xe80
100e37648:     	ldr	x1, [x25, #0x548]
100e3764c:     	ldr	x2, [x1, #0x18]
100e37650:     	mov	x0, x20
100e37654:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e37658:     	str	x0, [x25]
100e3765c:     	tbnz	x0, #0x3f, 0x100e3766c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x528>
100e37660:     	add	x8, x24, x0, lsl #4
100e37664:     	ldr	x1, [x8, #0x8]
100e37668:     	cbnz	x1, 0x100e3730c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1c8>
100e3766c:     	sub	x1, x29, #0xc0
100e37670:     	sub	x2, x29, #0x80
100e37674:     	mov	x0, x22
100e37678:     	bl	0x1024c28e4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post.cold.1>
100e3767c:     	tbz	w0, #0x0, 0x100e3769c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x558>
100e37680:     	mov	x25, #0x0               ; =0
100e37684:     	mov	x26, #0x0               ; =0
100e37688:     	mov	x24, #0x0               ; =0
100e3768c:     	mov	w1, #0x136              ; =310
100e37690:     	ldur	x20, [x29, #-0xb0]
100e37694:     	cbnz	x20, 0x100e37354 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x210>
100e37698:     	b	0x100e380b0 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xf6c>
100e3769c:     	ldur	x1, [x29, #-0x80]
100e376a0:     	b	0x100e3730c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1c8>
100e376a4:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e376a8:     	ldr	x1, [x8, #0x3d0]
100e376ac:     	bl	0x100e24e9c <_GET_STRING_DICT_VALUE>
100e376b0:     	mov	x1, x0
100e376b4:     	cbnz	x1, 0x100e3771c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x5d8>
100e376b8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e376bc:     	add	x8, x8, #0x390
100e376c0:     	ldr	x20, [x8]
100e376c4:     	adrp	x26, 0x102623000 <__MergedGlobals.114+0x330>
100e376c8:     	ldr	x21, [x26, #0x3d0]
100e376cc:     	ldr	x2, [x21, #0x18]
100e376d0:     	cmn	x2, #0x1
100e376d4:     	b.ne	0x100e376f0 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x5ac>
100e376d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e376dc:     	ldr	x8, [x8, #0x2c0]
100e376e0:     	ldr	x8, [x8, #0x78]
100e376e4:     	mov	x0, x21
100e376e8:     	blr	x8
100e376ec:     	mov	x2, x0
100e376f0:     	ldr	x8, [x20, #0x20]
100e376f4:     	ldrb	w8, [x8, #0xa]
100e376f8:     	cbz	w8, 0x100e384f4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x13b0>
100e376fc:     	sub	x3, x29, #0x80
100e37700:     	mov	x0, x20
100e37704:     	mov	x1, x21
100e37708:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100e3770c:     	ldur	x8, [x29, #-0x80]
100e37710:     	cbz	x8, 0x100e3850c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x13c8>
100e37714:     	ldr	x1, [x8]
100e37718:     	cbz	x1, 0x100e3850c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x13c8>
100e3771c:     	mov	x0, x24
100e37720:     	bl	0x1024238a0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_OBJECT>
100e37724:     	mov	x20, x0
100e37728:     	ldr	x8, [x24]
100e3772c:     	subs	x8, x8, #0x1
100e37730:     	str	x8, [x24]
100e37734:     	b.ne	0x100e37748 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x604>
100e37738:     	ldr	x8, [x24, #0x8]
100e3773c:     	ldr	x8, [x8, #0x30]
100e37740:     	mov	x0, x24
100e37744:     	blr	x8
100e37748:     	cbz	x20, 0x100e37860 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x71c>
100e3774c:     	mov	w8, #0x139              ; =313
100e37750:     	str	w8, [x23, #0x28]
100e37754:     	stp	x27, x20, [x29, #-0x80]
100e37758:     	sub	x2, x29, #0x80
100e3775c:     	mov	x0, x22
100e37760:     	mov	x1, x25
100e37764:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e37768:     	mov	x24, x0
100e3776c:     	ldr	x8, [x25]
100e37770:     	subs	x8, x8, #0x1
100e37774:     	str	x8, [x25]
100e37778:     	b.eq	0x100e37b78 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xa34>
100e3777c:     	ldr	x8, [x20]
100e37780:     	subs	x8, x8, #0x1
100e37784:     	str	x8, [x20]
100e37788:     	b.eq	0x100e37b98 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xa54>
100e3778c:     	cbz	x24, 0x100e37bac <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xa68>
100e37790:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e37794:     	ldr	x2, [x8, #0x3d8]
100e37798:     	mov	x0, x22
100e3779c:     	mov	x1, x28
100e377a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e377a4:     	cbz	x0, 0x100e37818 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x6d4>
100e377a8:     	mov	x20, x0
100e377ac:     	mov	w8, #0x13f              ; =319
100e377b0:     	str	w8, [x23, #0x28]
100e377b4:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e377b8:     	ldr	x2, [x8, #0x3e0]
100e377bc:     	mov	x0, x22
100e377c0:     	mov	x1, x28
100e377c4:     	mov	x3, x27
100e377c8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e377cc:     	cbz	x0, 0x100e37d10 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xbcc>
100e377d0:     	mov	x25, x0
100e377d4:     	mov	w8, #0x13d              ; =317
100e377d8:     	str	w8, [x23, #0x28]
100e377dc:     	stp	x24, x0, [x29, #-0x80]
100e377e0:     	sub	x2, x29, #0x80
100e377e4:     	mov	x0, x22
100e377e8:     	mov	x1, x20
100e377ec:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e377f0:     	mov	x21, x0
100e377f4:     	ldr	x8, [x20]
100e377f8:     	subs	x8, x8, #0x1
100e377fc:     	str	x8, [x20]
100e37800:     	b.eq	0x100e37e60 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xd1c>
100e37804:     	ldr	x8, [x25]
100e37808:     	subs	x8, x8, #0x1
100e3780c:     	str	x8, [x25]
100e37810:     	b.eq	0x100e37e80 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xd3c>
100e37814:     	cbnz	x21, 0x100e37e94 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xd50>
100e37818:     	ldr	q0, [x22, #0x60]
100e3781c:     	stur	q0, [x29, #-0xc0]
100e37820:     	ldr	x8, [x22, #0x70]
100e37824:     	stur	x8, [x29, #-0xb0]
100e37828:     	stp	xzr, xzr, [x22, #0x68]
100e3782c:     	str	xzr, [x22, #0x60]
100e37830:     	mov	w1, #0x13d              ; =317
100e37834:     	ldur	q0, [x29, #-0xc0]
100e37838:     	str	q0, [sp, #0xc0]
100e3783c:     	ldur	x8, [x29, #-0xb0]
100e37840:     	str	x8, [sp, #0xd0]
100e37844:     	mov	x25, #0x0               ; =0
100e37848:     	mov	x26, #0x0               ; =0
100e3784c:     	ldr	q0, [sp, #0xc0]
100e37850:     	stur	q0, [x29, #-0xc0]
100e37854:     	ldr	x8, [sp, #0xd0]
100e37858:     	stur	x8, [x29, #-0xb0]
100e3785c:     	b	0x100e378a8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x764>
100e37860:     	ldr	q0, [x22, #0x60]
100e37864:     	stur	q0, [x29, #-0xc0]
100e37868:     	ldr	x8, [x22, #0x70]
100e3786c:     	stur	x8, [x29, #-0xb0]
100e37870:     	stp	xzr, xzr, [x22, #0x68]
100e37874:     	str	xzr, [x22, #0x60]
100e37878:     	ldr	x8, [x25]
100e3787c:     	subs	x8, x8, #0x1
100e37880:     	str	x8, [x25]
100e37884:     	b.ne	0x100e37898 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x754>
100e37888:     	ldr	x8, [x25, #0x8]
100e3788c:     	ldr	x8, [x8, #0x30]
100e37890:     	mov	x0, x25
100e37894:     	blr	x8
100e37898:     	mov	x24, #0x0               ; =0
100e3789c:     	mov	x25, #0x0               ; =0
100e378a0:     	mov	x26, #0x0               ; =0
100e378a4:     	mov	w1, #0x13b              ; =315
100e378a8:     	ldur	q0, [x29, #-0xc0]
100e378ac:     	str	q0, [sp, #0xa0]
100e378b0:     	ldur	x8, [x29, #-0xb0]
100e378b4:     	str	x8, [sp, #0xb0]
100e378b8:     	stp	xzr, xzr, [x29, #-0xb8]
100e378bc:     	stur	xzr, [x29, #-0xc0]
100e378c0:     	ldr	x21, [x22, #0x140]
100e378c4:     	cbz	x21, 0x100e378d4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x790>
100e378c8:     	ldr	x8, [x21]
100e378cc:     	add	x8, x8, #0x1
100e378d0:     	str	x8, [x21]
100e378d4:     	ldr	x20, [sp, #0xb0]
100e378d8:     	mov	x0, x23
100e378dc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e378e0:     	cbz	x20, 0x100e378f4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x7b0>
100e378e4:     	str	x20, [x0, #0x10]
100e378e8:     	ldr	x8, [x20]
100e378ec:     	add	x8, x8, #0x1
100e378f0:     	str	x8, [x20]
100e378f4:     	ldr	x8, [sp, #0xb0]
100e378f8:     	cbz	x8, 0x100e37924 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x7e0>
100e378fc:     	ldr	x9, [x8]
100e37900:     	subs	x9, x9, #0x1
100e37904:     	str	x9, [x8]
100e37908:     	b.ne	0x100e37924 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x7e0>
100e3790c:     	ldr	x9, [x8, #0x8]
100e37910:     	ldr	x9, [x9, #0x30]
100e37914:     	mov	x20, x0
100e37918:     	mov	x0, x8
100e3791c:     	blr	x9
100e37920:     	mov	x0, x20
100e37924:     	str	x0, [sp, #0xb0]
100e37928:     	add	x1, sp, #0xa0
100e3792c:     	mov	x0, x22
100e37930:     	bl	0x100e285a8 <_PUBLISH_CURRENT_EXCEPTION>
100e37934:     	ldr	x8, [x22, #0x140]
100e37938:     	ldr	x20, [x8, #0x8]
100e3793c:     	bl	0x100e290b4 <_module_var_accessor_backend$services$story_document_route_service$StoryDocumentError>
100e37940:     	cbz	x0, 0x100e383c8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1284>
100e37944:     	mov	x2, x0
100e37948:     	mov	x0, x22
100e3794c:     	mov	x1, x20
100e37950:     	bl	0x100e286e8 <_EXCEPTION_MATCH_BOOL>
100e37954:     	cbz	w0, 0x100e37980 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x83c>
100e37958:     	cmn	w0, #0x1
100e3795c:     	b.ne	0x100e37a1c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x8d8>
100e37960:     	ldr	q0, [x22, #0x60]
100e37964:     	stur	q0, [x29, #-0xc0]
100e37968:     	ldr	x8, [x22, #0x70]
100e3796c:     	stur	x8, [x29, #-0xb0]
100e37970:     	stp	xzr, xzr, [x22, #0x68]
100e37974:     	str	xzr, [x22, #0x60]
100e37978:     	mov	w1, #0x142              ; =322
100e3797c:     	b	0x100e38050 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xf0c>
100e37980:     	str	x27, [sp, #0x50]
100e37984:     	ldr	x8, [x22, #0x140]
100e37988:     	ldr	x1, [x8, #0x8]
100e3798c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e37990:     	ldr	x8, [x8, #0x1e8]
100e37994:     	ldr	x2, [x8]
100e37998:     	mov	x0, x22
100e3799c:     	bl	0x100e286e8 <_EXCEPTION_MATCH_BOOL>
100e379a0:     	ldr	x27, [x22, #0x140]
100e379a4:     	cbz	w0, 0x100e37ae8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x9a4>
100e379a8:     	ldr	x8, [x27]
100e379ac:     	add	x8, x8, #0x1
100e379b0:     	str	x8, [x27]
100e379b4:     	mov	x0, x27
100e379b8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e379bc:     	cbz	x0, 0x100e37bb4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xa70>
100e379c0:     	mov	x20, x0
100e379c4:     	str	x21, [sp, #0x48]
100e379c8:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e379cc:     	ldr	x1, [x8, #0x400]
100e379d0:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100e379d4:     	mov	x21, x0
100e379d8:     	ldr	x8, [x20]
100e379dc:     	subs	x8, x8, #0x1
100e379e0:     	str	x8, [x20]
100e379e4:     	b.ne	0x100e379f8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x8b4>
100e379e8:     	ldr	x8, [x20, #0x8]
100e379ec:     	ldr	x8, [x8, #0x30]
100e379f0:     	mov	x0, x20
100e379f4:     	blr	x8
100e379f8:     	cmp	w21, #0x1
100e379fc:     	b.eq	0x100e37c98 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xb54>
100e37a00:     	cmn	w21, #0x1
100e37a04:     	b.ne	0x100e37cd4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xb90>
100e37a08:     	mov	x8, x22
100e37a0c:     	ldr	x9, [x8, #0x60]!
100e37a10:     	stur	x9, [x29, #-0xc0]
100e37a14:     	mov	w1, #0x145              ; =325
100e37a18:     	b	0x100e37fd8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xe94>
100e37a1c:     	stp	x21, x27, [sp, #0x48]
100e37a20:     	ldr	x27, [x22, #0x140]
100e37a24:     	ldr	x8, [x27]
100e37a28:     	add	x8, x8, #0x1
100e37a2c:     	str	x8, [x27]
100e37a30:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e37a34:     	ldr	x2, [x8, #0x3f8]
100e37a38:     	mov	x0, x22
100e37a3c:     	mov	x1, x28
100e37a40:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e37a44:     	cbz	x0, 0x100e37b5c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xa18>
100e37a48:     	mov	x20, x0
100e37a4c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e37a50:     	ldr	x2, [x8, #0xe90]
100e37a54:     	mov	x0, x22
100e37a58:     	mov	x1, x27
100e37a5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e37a60:     	cbz	x0, 0x100e37bc8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xa84>
100e37a64:     	mov	x21, x0
100e37a68:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e37a6c:     	ldr	x2, [x8, #0xe98]
100e37a70:     	mov	x0, x22
100e37a74:     	mov	x1, x27
100e37a78:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e37a7c:     	cbz	x0, 0x100e37c04 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xac0>
100e37a80:     	str	x28, [sp, #0x58]
100e37a84:     	mov	w8, #0x143              ; =323
100e37a88:     	str	w8, [x23, #0x28]
100e37a8c:     	stp	x21, x0, [x29, #-0xa0]
100e37a90:     	str	x0, [sp, #0x40]
100e37a94:     	sub	x2, x29, #0xa0
100e37a98:     	mov	x0, x22
100e37a9c:     	mov	x1, x20
100e37aa0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e37aa4:     	mov	x28, x0
100e37aa8:     	ldr	x8, [x20]
100e37aac:     	subs	x8, x8, #0x1
100e37ab0:     	str	x8, [x20]
100e37ab4:     	b.eq	0x100e37d40 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xbfc>
100e37ab8:     	ldr	x8, [x21]
100e37abc:     	subs	x8, x8, #0x1
100e37ac0:     	str	x8, [x21]
100e37ac4:     	b.eq	0x100e37d60 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xc1c>
100e37ac8:     	ldr	x0, [sp, #0x40]
100e37acc:     	ldr	x8, [x0]
100e37ad0:     	subs	x8, x8, #0x1
100e37ad4:     	str	x8, [x0]
100e37ad8:     	b.eq	0x100e37d84 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xc40>
100e37adc:     	ldr	x21, [sp, #0x48]
100e37ae0:     	cbnz	x28, 0x100e37d98 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xc54>
100e37ae4:     	b	0x100e37df0 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xcac>
100e37ae8:     	ldr	x1, [x27, #0x8]
100e37aec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e37af0:     	ldr	x8, [x8, #0xe0]
100e37af4:     	ldr	x2, [x8]
100e37af8:     	mov	x0, x22
100e37afc:     	bl	0x100e286e8 <_EXCEPTION_MATCH_BOOL>
100e37b00:     	cbz	w0, 0x100e37c60 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xb1c>
100e37b04:     	mov	w8, #0x149              ; =329
100e37b08:     	str	w8, [x23, #0x28]
100e37b0c:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e37b10:     	add	x8, x8, #0x3f8
100e37b14:     	ldr	x2, [x8]
100e37b18:     	ldr	x8, [x8, #0x18]
100e37b1c:     	add	x3, x8, #0x18
100e37b20:     	mov	x0, x22
100e37b24:     	str	x28, [sp, #0x58]
100e37b28:     	mov	x1, x28
100e37b2c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100e37b30:     	mov	x28, x0
100e37b34:     	cbnz	x0, 0x100e37db8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xc74>
100e37b38:     	ldr	q0, [x22, #0x60]
100e37b3c:     	stur	q0, [x29, #-0xc0]
100e37b40:     	ldr	x8, [x22, #0x70]
100e37b44:     	stur	x8, [x29, #-0xb0]
100e37b48:     	stp	xzr, xzr, [x22, #0x68]
100e37b4c:     	str	xzr, [x22, #0x60]
100e37b50:     	mov	w1, #0x149              ; =329
100e37b54:     	ldp	x27, x28, [sp, #0x50]
100e37b58:     	b	0x100e38050 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xf0c>
100e37b5c:     	ldr	q0, [x22, #0x60]
100e37b60:     	stur	q0, [x29, #-0xc0]
100e37b64:     	ldr	x8, [x22, #0x70]
100e37b68:     	stur	x8, [x29, #-0xb0]
100e37b6c:     	stp	xzr, xzr, [x22, #0x68]
100e37b70:     	str	xzr, [x22, #0x60]
100e37b74:     	b	0x100e37e0c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xcc8>
100e37b78:     	ldr	x8, [x25, #0x8]
100e37b7c:     	ldr	x8, [x8, #0x30]
100e37b80:     	mov	x0, x25
100e37b84:     	blr	x8
100e37b88:     	ldr	x8, [x20]
100e37b8c:     	subs	x8, x8, #0x1
100e37b90:     	str	x8, [x20]
100e37b94:     	b.ne	0x100e3778c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x648>
100e37b98:     	ldr	x8, [x20, #0x8]
100e37b9c:     	ldr	x8, [x8, #0x30]
100e37ba0:     	mov	x0, x20
100e37ba4:     	blr	x8
100e37ba8:     	cbnz	x24, 0x100e37790 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x64c>
100e37bac:     	mov	x25, #0x0               ; =0
100e37bb0:     	b	0x100e374e8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x3a4>
100e37bb4:     	mov	x8, x22
100e37bb8:     	ldr	x9, [x8, #0x60]!
100e37bbc:     	stur	x9, [x29, #-0xc0]
100e37bc0:     	mov	w1, #0x145              ; =325
100e37bc4:     	b	0x100e37ff4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xeb0>
100e37bc8:     	ldr	q0, [x22, #0x60]
100e37bcc:     	stur	q0, [x29, #-0xc0]
100e37bd0:     	ldr	x8, [x22, #0x70]
100e37bd4:     	stur	x8, [x29, #-0xb0]
100e37bd8:     	stp	xzr, xzr, [x22, #0x68]
100e37bdc:     	str	xzr, [x22, #0x60]
100e37be0:     	ldr	x8, [x20]
100e37be4:     	subs	x8, x8, #0x1
100e37be8:     	str	x8, [x20]
100e37bec:     	b.ne	0x100e37e0c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xcc8>
100e37bf0:     	ldr	x8, [x20, #0x8]
100e37bf4:     	ldr	x8, [x8, #0x30]
100e37bf8:     	mov	x0, x20
100e37bfc:     	blr	x8
100e37c00:     	b	0x100e37e0c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xcc8>
100e37c04:     	ldr	q0, [x22, #0x60]
100e37c08:     	stur	q0, [x29, #-0xc0]
100e37c0c:     	ldr	x8, [x22, #0x70]
100e37c10:     	stur	x8, [x29, #-0xb0]
100e37c14:     	stp	xzr, xzr, [x22, #0x68]
100e37c18:     	str	xzr, [x22, #0x60]
100e37c1c:     	ldr	x8, [x20]
100e37c20:     	subs	x8, x8, #0x1
100e37c24:     	str	x8, [x20]
100e37c28:     	b.ne	0x100e37c3c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xaf8>
100e37c2c:     	ldr	x8, [x20, #0x8]
100e37c30:     	ldr	x8, [x8, #0x30]
100e37c34:     	mov	x0, x20
100e37c38:     	blr	x8
100e37c3c:     	ldr	x8, [x21]
100e37c40:     	subs	x8, x8, #0x1
100e37c44:     	str	x8, [x21]
100e37c48:     	b.ne	0x100e37e0c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xcc8>
100e37c4c:     	ldr	x8, [x21, #0x8]
100e37c50:     	ldr	x8, [x8, #0x30]
100e37c54:     	mov	x0, x21
100e37c58:     	blr	x8
100e37c5c:     	b	0x100e37e0c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xcc8>
100e37c60:     	sub	x1, x29, #0xc0
100e37c64:     	mov	x0, x22
100e37c68:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e37c6c:     	tbz	w0, #0x0, 0x100e3855c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1418>
100e37c70:     	mov	w1, #0x0                ; =0
100e37c74:     	ldr	x27, [sp, #0x50]
100e37c78:     	ldur	x8, [x29, #-0xb0]
100e37c7c:     	cbz	x8, 0x100e38050 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xf0c>
100e37c80:     	ldr	x9, [x8, #0x18]
100e37c84:     	cmp	x9, x23
100e37c88:     	b.ne	0x100e38050 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xf0c>
100e37c8c:     	ldr	w8, [x8, #0x24]
100e37c90:     	str	w8, [x23, #0x28]
100e37c94:     	b	0x100e38050 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xf0c>
100e37c98:     	mov	w8, #0x146              ; =326
100e37c9c:     	str	w8, [x23, #0x28]
100e37ca0:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e37ca4:     	add	x8, x8, #0x70
100e37ca8:     	ldr	x2, [x8, #0x388]
100e37cac:     	ldr	x8, [x8]
100e37cb0:     	add	x3, x8, #0x18
100e37cb4:     	mov	x0, x22
100e37cb8:     	str	x28, [sp, #0x58]
100e37cbc:     	mov	x1, x28
100e37cc0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100e37cc4:     	cbz	x0, 0x100e37fc4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xe80>
100e37cc8:     	mov	x28, x0
100e37ccc:     	ldr	x21, [sp, #0x48]
100e37cd0:     	b	0x100e37d98 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xc54>
100e37cd4:     	mov	w8, #0x147              ; =327
100e37cd8:     	str	w8, [x23, #0x28]
100e37cdc:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e37ce0:     	add	x8, x8, #0x3f8
100e37ce4:     	ldr	x2, [x8]
100e37ce8:     	ldr	x8, [x8, #0x10]
100e37cec:     	add	x3, x8, #0x18
100e37cf0:     	mov	x0, x22
100e37cf4:     	str	x28, [sp, #0x58]
100e37cf8:     	mov	x1, x28
100e37cfc:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100e37d00:     	ldr	x21, [sp, #0x48]
100e37d04:     	cbz	x0, 0x100e37fe0 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xe9c>
100e37d08:     	mov	x28, x0
100e37d0c:     	b	0x100e37d98 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xc54>
100e37d10:     	ldr	q0, [x22, #0x60]
100e37d14:     	stur	q0, [x29, #-0xc0]
100e37d18:     	ldr	x8, [x22, #0x70]
100e37d1c:     	stur	x8, [x29, #-0xb0]
100e37d20:     	stp	xzr, xzr, [x22, #0x68]
100e37d24:     	str	xzr, [x22, #0x60]
100e37d28:     	ldr	x8, [x20]
100e37d2c:     	subs	x8, x8, #0x1
100e37d30:     	str	x8, [x20]
100e37d34:     	b.eq	0x100e3838c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1248>
100e37d38:     	mov	w1, #0x13f              ; =319
100e37d3c:     	b	0x100e37834 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x6f0>
100e37d40:     	ldr	x8, [x20, #0x8]
100e37d44:     	ldr	x8, [x8, #0x30]
100e37d48:     	mov	x0, x20
100e37d4c:     	blr	x8
100e37d50:     	ldr	x8, [x21]
100e37d54:     	subs	x8, x8, #0x1
100e37d58:     	str	x8, [x21]
100e37d5c:     	b.ne	0x100e37ac8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x984>
100e37d60:     	ldr	x8, [x21, #0x8]
100e37d64:     	ldr	x8, [x8, #0x30]
100e37d68:     	mov	x0, x21
100e37d6c:     	blr	x8
100e37d70:     	ldr	x0, [sp, #0x40]
100e37d74:     	ldr	x8, [x0]
100e37d78:     	subs	x8, x8, #0x1
100e37d7c:     	str	x8, [x0]
100e37d80:     	b.ne	0x100e37adc <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x998>
100e37d84:     	ldr	x8, [x0, #0x8]
100e37d88:     	ldr	x8, [x8, #0x30]
100e37d8c:     	blr	x8
100e37d90:     	ldr	x21, [sp, #0x48]
100e37d94:     	cbz	x28, 0x100e37df0 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xcac>
100e37d98:     	ldr	x8, [x27]
100e37d9c:     	subs	x8, x8, #0x1
100e37da0:     	str	x8, [x27]
100e37da4:     	b.ne	0x100e37db8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xc74>
100e37da8:     	ldr	x8, [x27, #0x8]
100e37dac:     	ldr	x8, [x8, #0x30]
100e37db0:     	mov	x0, x27
100e37db4:     	blr	x8
100e37db8:     	ldr	x0, [x22, #0x140]
100e37dbc:     	str	x21, [x22, #0x140]
100e37dc0:     	cbz	x0, 0x100e37dd4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xc90>
100e37dc4:     	ldr	x8, [x0]
100e37dc8:     	subs	x8, x8, #0x1
100e37dcc:     	str	x8, [x0]
100e37dd0:     	b.eq	0x100e37ddc <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xc98>
100e37dd4:     	ldr	x27, [sp, #0x50]
100e37dd8:     	b	0x100e373a8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x264>
100e37ddc:     	ldr	x8, [x0, #0x8]
100e37de0:     	ldr	x8, [x8, #0x30]
100e37de4:     	blr	x8
100e37de8:     	ldr	x27, [sp, #0x50]
100e37dec:     	b	0x100e373a8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x264>
100e37df0:     	ldr	q0, [x22, #0x60]
100e37df4:     	stur	q0, [x29, #-0xc0]
100e37df8:     	ldr	x8, [x22, #0x70]
100e37dfc:     	stur	x8, [x29, #-0xb0]
100e37e00:     	stp	xzr, xzr, [x22, #0x68]
100e37e04:     	str	xzr, [x22, #0x60]
100e37e08:     	ldr	x28, [sp, #0x58]
100e37e0c:     	ldur	q0, [x29, #-0xc0]
100e37e10:     	stur	q0, [x29, #-0xa0]
100e37e14:     	ldur	x8, [x29, #-0xb0]
100e37e18:     	stur	x8, [x29, #-0x90]
100e37e1c:     	stp	xzr, xzr, [x29, #-0xb8]
100e37e20:     	stur	xzr, [x29, #-0xc0]
100e37e24:     	ldr	x8, [x27]
100e37e28:     	subs	x8, x8, #0x1
100e37e2c:     	str	x8, [x27]
100e37e30:     	b.ne	0x100e37e44 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xd00>
100e37e34:     	ldr	x8, [x27, #0x8]
100e37e38:     	ldr	x8, [x8, #0x30]
100e37e3c:     	mov	x0, x27
100e37e40:     	blr	x8
100e37e44:     	ldur	q0, [x29, #-0xa0]
100e37e48:     	stur	q0, [x29, #-0xc0]
100e37e4c:     	ldur	x8, [x29, #-0x90]
100e37e50:     	stur	x8, [x29, #-0xb0]
100e37e54:     	mov	w1, #0x143              ; =323
100e37e58:     	ldp	x21, x27, [sp, #0x48]
100e37e5c:     	b	0x100e38050 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xf0c>
100e37e60:     	ldr	x8, [x20, #0x8]
100e37e64:     	ldr	x8, [x8, #0x30]
100e37e68:     	mov	x0, x20
100e37e6c:     	blr	x8
100e37e70:     	ldr	x8, [x25]
100e37e74:     	subs	x8, x8, #0x1
100e37e78:     	str	x8, [x25]
100e37e7c:     	b.ne	0x100e37814 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x6d0>
100e37e80:     	ldr	x8, [x25, #0x8]
100e37e84:     	ldr	x8, [x8, #0x30]
100e37e88:     	mov	x0, x25
100e37e8c:     	blr	x8
100e37e90:     	cbz	x21, 0x100e37818 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x6d4>
100e37e94:     	str	x27, [sp, #0x50]
100e37e98:     	mov	x0, x21
100e37e9c:     	bl	0x1024c23e4 <_MAKE_UNPACK_ITERATOR>
100e37ea0:     	mov	x27, x0
100e37ea4:     	ldr	x8, [x21]
100e37ea8:     	subs	x8, x8, #0x1
100e37eac:     	str	x8, [x21]
100e37eb0:     	b.ne	0x100e37ec4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xd80>
100e37eb4:     	ldr	x8, [x21, #0x8]
100e37eb8:     	ldr	x8, [x8, #0x30]
100e37ebc:     	mov	x0, x21
100e37ec0:     	blr	x8
100e37ec4:     	cbz	x27, 0x100e383a4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1260>
100e37ec8:     	ldr	x8, [x27, #0x8]
100e37ecc:     	ldr	x8, [x8, #0xe0]
100e37ed0:     	mov	x0, x27
100e37ed4:     	blr	x8
100e37ed8:     	mov	x26, x0
100e37edc:     	sub	x1, x29, #0xc0
100e37ee0:     	cbz	x0, 0x100e38574 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1430>
100e37ee4:     	mov	x0, x22
100e37ee8:     	mov	x2, x27
100e37eec:     	mov	w3, #0x1                ; =1
100e37ef0:     	mov	w4, #0x2                ; =2
100e37ef4:     	bl	0x100e36e90 <_UNPACK_NEXT>
100e37ef8:     	mov	x25, x0
100e37efc:     	cbz	x0, 0x100e38584 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1440>
100e37f00:     	sub	x1, x29, #0xc0
100e37f04:     	mov	x0, x22
100e37f08:     	mov	x2, x27
100e37f0c:     	mov	w3, #0x2                ; =2
100e37f10:     	bl	0x100e36f0c <_UNPACK_ITERATOR_CHECK>
100e37f14:     	tbz	w0, #0x0, 0x100e38584 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1440>
100e37f18:     	ldr	x8, [x27]
100e37f1c:     	subs	x8, x8, #0x1
100e37f20:     	str	x8, [x27]
100e37f24:     	b.eq	0x100e383e4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x12a0>
100e37f28:     	ldr	x8, [x26]
100e37f2c:     	cbz	x8, 0x100e383fc <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x12b8>
100e37f30:     	ldr	x8, [x25]
100e37f34:     	cbz	x8, 0x100e38414 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x12d0>
100e37f38:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e37f3c:     	ldr	x2, [x8, #0x3e8]
100e37f40:     	mov	x0, x22
100e37f44:     	mov	x1, x28
100e37f48:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e37f4c:     	cbz	x0, 0x100e3843c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x12f8>
100e37f50:     	mov	x20, x0
100e37f54:     	mov	w27, #0x141             ; =321
100e37f58:     	str	w27, [x23, #0x28]
100e37f5c:     	stp	x26, x25, [x29, #-0x80]
100e37f60:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e37f64:     	ldr	x2, [x8, #0x3f0]
100e37f68:     	sub	x3, x29, #0x80
100e37f6c:     	mov	x0, x22
100e37f70:     	str	x28, [sp, #0x58]
100e37f74:     	mov	x1, x28
100e37f78:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100e37f7c:     	cbz	x0, 0x100e38460 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x131c>
100e37f80:     	mov	x21, x0
100e37f84:     	str	w27, [x23, #0x28]
100e37f88:     	mov	x0, x22
100e37f8c:     	mov	x1, x20
100e37f90:     	mov	x2, x21
100e37f94:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e37f98:     	mov	x28, x0
100e37f9c:     	ldr	x8, [x20]
100e37fa0:     	subs	x8, x8, #0x1
100e37fa4:     	str	x8, [x20]
100e37fa8:     	b.eq	0x100e3849c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1358>
100e37fac:     	ldr	x8, [x21]
100e37fb0:     	subs	x8, x8, #0x1
100e37fb4:     	str	x8, [x21]
100e37fb8:     	b.eq	0x100e384bc <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1378>
100e37fbc:     	cbnz	x28, 0x100e37dd4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xc90>
100e37fc0:     	b	0x100e384d0 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x138c>
100e37fc4:     	mov	x8, x22
100e37fc8:     	ldr	x9, [x8, #0x60]!
100e37fcc:     	stur	x9, [x29, #-0xc0]
100e37fd0:     	mov	w1, #0x146              ; =326
100e37fd4:     	ldr	x28, [sp, #0x58]
100e37fd8:     	ldr	x21, [sp, #0x48]
100e37fdc:     	b	0x100e37ff4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xeb0>
100e37fe0:     	mov	x8, x22
100e37fe4:     	ldr	x9, [x8, #0x60]!
100e37fe8:     	stur	x9, [x29, #-0xc0]
100e37fec:     	mov	w1, #0x147              ; =327
100e37ff0:     	ldr	x28, [sp, #0x58]
100e37ff4:     	ldp	x9, x10, [x22, #0x68]
100e37ff8:     	stp	xzr, xzr, [x8, #0x8]
100e37ffc:     	str	xzr, [x8]
100e38000:     	stur	x10, [x29, #-0x90]
100e38004:     	stp	x9, xzr, [x29, #-0xb8]
100e38008:     	ldur	q0, [x29, #-0xc0]
100e3800c:     	stur	q0, [x29, #-0xa0]
100e38010:     	stp	xzr, xzr, [x29, #-0xc0]
100e38014:     	ldr	x8, [x27]
100e38018:     	subs	x8, x8, #0x1
100e3801c:     	str	x8, [x27]
100e38020:     	b.ne	0x100e3803c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xef8>
100e38024:     	ldr	x8, [x27, #0x8]
100e38028:     	ldr	x8, [x8, #0x30]
100e3802c:     	mov	x0, x27
100e38030:     	mov	x20, x1
100e38034:     	blr	x8
100e38038:     	mov	x1, x20
100e3803c:     	ldur	q0, [x29, #-0xa0]
100e38040:     	stur	q0, [x29, #-0xc0]
100e38044:     	ldur	x8, [x29, #-0x90]
100e38048:     	stur	x8, [x29, #-0xb0]
100e3804c:     	ldr	x27, [sp, #0x50]
100e38050:     	ldur	q0, [x29, #-0xc0]
100e38054:     	str	q0, [sp, #0x80]
100e38058:     	ldur	x8, [x29, #-0xb0]
100e3805c:     	str	x8, [sp, #0x90]
100e38060:     	stp	xzr, xzr, [x29, #-0xb8]
100e38064:     	stur	xzr, [x29, #-0xc0]
100e38068:     	ldr	x0, [x22, #0x140]
100e3806c:     	str	x21, [x22, #0x140]
100e38070:     	cbz	x0, 0x100e38098 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xf54>
100e38074:     	ldr	x8, [x0]
100e38078:     	subs	x8, x8, #0x1
100e3807c:     	str	x8, [x0]
100e38080:     	b.ne	0x100e38098 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xf54>
100e38084:     	ldr	x8, [x0, #0x8]
100e38088:     	ldr	x8, [x8, #0x30]
100e3808c:     	mov	x20, x1
100e38090:     	blr	x8
100e38094:     	mov	x1, x20
100e38098:     	ldr	q0, [sp, #0x80]
100e3809c:     	stur	q0, [x29, #-0xc0]
100e380a0:     	ldr	x8, [sp, #0x90]
100e380a4:     	stur	x8, [x29, #-0xb0]
100e380a8:     	mov	x20, x8
100e380ac:     	cbnz	x8, 0x100e37354 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x210>
100e380b0:     	mov	x0, x23
100e380b4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e380b8:     	ldur	x8, [x29, #-0xb0]
100e380bc:     	cbz	x8, 0x100e380e8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xfa4>
100e380c0:     	ldr	x9, [x8]
100e380c4:     	subs	x9, x9, #0x1
100e380c8:     	str	x9, [x8]
100e380cc:     	b.ne	0x100e380e8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xfa4>
100e380d0:     	ldr	x9, [x8, #0x8]
100e380d4:     	ldr	x9, [x9, #0x30]
100e380d8:     	mov	x20, x0
100e380dc:     	mov	x0, x8
100e380e0:     	blr	x9
100e380e4:     	mov	x0, x20
100e380e8:     	stur	x0, [x29, #-0xb0]
100e380ec:     	stp	x25, xzr, [sp, #0x28]
100e380f0:     	stp	x24, x26, [sp, #0x18]
100e380f4:     	stp	x27, x19, [sp, #0x8]
100e380f8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e380fc:     	add	x1, x1, #0xbb8
100e38100:     	str	x28, [sp]
100e38104:     	mov	x0, x23
100e38108:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e3810c:     	adrp	x20, 0x102622000 <__MergedGlobals.111+0x168>
100e38110:     	ldr	x0, [x20, #0xe78]
100e38114:     	cmp	x23, x0
100e38118:     	b.ne	0x100e3813c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xff8>
100e3811c:     	ldr	x8, [x0]
100e38120:     	subs	x8, x8, #0x1
100e38124:     	str	x8, [x0]
100e38128:     	b.ne	0x100e38138 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xff4>
100e3812c:     	ldr	x8, [x0, #0x8]
100e38130:     	ldr	x8, [x8, #0x30]
100e38134:     	blr	x8
100e38138:     	str	xzr, [x20, #0xe78]
100e3813c:     	ldr	x8, [x22, #0x38]
100e38140:     	ldr	x9, [x8, #0x8]
100e38144:     	ldp	x20, x9, [x9, #0x28]
100e38148:     	str	x9, [x8, #0x8]
100e3814c:     	mov	w8, #-0x1               ; =-1
100e38150:     	str	w8, [x20, #0x40]
100e38154:     	ldr	x0, [x20, #0x10]
100e38158:     	cbz	x0, 0x100e38170 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x102c>
100e3815c:     	str	xzr, [x20, #0x10]
100e38160:     	ldr	x8, [x0]
100e38164:     	subs	x8, x8, #0x1
100e38168:     	str	x8, [x0]
100e3816c:     	b.eq	0x100e3836c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1228>
100e38170:     	ldr	x8, [x20]
100e38174:     	subs	x8, x8, #0x1
100e38178:     	str	x8, [x20]
100e3817c:     	b.ne	0x100e38190 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x104c>
100e38180:     	ldr	x8, [x20, #0x8]
100e38184:     	ldr	x8, [x8, #0x30]
100e38188:     	mov	x0, x20
100e3818c:     	blr	x8
100e38190:     	str	xzr, [x20, #0x88]
100e38194:     	ldur	q0, [x29, #-0xc0]
100e38198:     	str	q0, [sp, #0x60]
100e3819c:     	ldur	x8, [x29, #-0xb0]
100e381a0:     	str	x8, [sp, #0x70]
100e381a4:     	stp	xzr, xzr, [x29, #-0xc0]
100e381a8:     	stur	xzr, [x29, #-0xb0]
100e381ac:     	cbz	x24, 0x100e381d0 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x108c>
100e381b0:     	ldr	x8, [x24]
100e381b4:     	subs	x8, x8, #0x1
100e381b8:     	str	x8, [x24]
100e381bc:     	b.ne	0x100e381d0 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x108c>
100e381c0:     	ldr	x8, [x24, #0x8]
100e381c4:     	ldr	x8, [x8, #0x30]
100e381c8:     	mov	x0, x24
100e381cc:     	blr	x8
100e381d0:     	cbz	x26, 0x100e381f4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x10b0>
100e381d4:     	ldr	x8, [x26]
100e381d8:     	subs	x8, x8, #0x1
100e381dc:     	str	x8, [x26]
100e381e0:     	b.ne	0x100e381f4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x10b0>
100e381e4:     	ldr	x8, [x26, #0x8]
100e381e8:     	ldr	x8, [x8, #0x30]
100e381ec:     	mov	x0, x26
100e381f0:     	blr	x8
100e381f4:     	cbz	x25, 0x100e38218 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x10d4>
100e381f8:     	ldr	x8, [x25]
100e381fc:     	subs	x8, x8, #0x1
100e38200:     	str	x8, [x25]
100e38204:     	b.ne	0x100e38218 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x10d4>
100e38208:     	ldr	x8, [x25, #0x8]
100e3820c:     	ldr	x8, [x8, #0x30]
100e38210:     	mov	x0, x25
100e38214:     	blr	x8
100e38218:     	ldr	q0, [sp, #0x60]
100e3821c:     	stur	q0, [x29, #-0xc0]
100e38220:     	ldr	x8, [sp, #0x70]
100e38224:     	stur	x8, [x29, #-0xb0]
100e38228:     	ldr	x8, [x28]
100e3822c:     	subs	x8, x8, #0x1
100e38230:     	str	x8, [x28]
100e38234:     	b.eq	0x100e38318 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x11d4>
100e38238:     	ldr	x8, [x27]
100e3823c:     	subs	x8, x8, #0x1
100e38240:     	str	x8, [x27]
100e38244:     	b.eq	0x100e38338 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x11f4>
100e38248:     	ldr	x8, [x19]
100e3824c:     	subs	x8, x8, #0x1
100e38250:     	str	x8, [x19]
100e38254:     	b.eq	0x100e38358 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1214>
100e38258:     	ldur	x8, [x29, #-0xb0]
100e3825c:     	ldp	x0, x20, [x22, #0x60]
100e38260:     	ldr	x19, [x22, #0x70]
100e38264:     	ldur	q0, [x29, #-0xc0]
100e38268:     	str	q0, [x22, #0x60]
100e3826c:     	str	x8, [x22, #0x70]
100e38270:     	cbz	x0, 0x100e38290 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x114c>
100e38274:     	ldr	x8, [x0]
100e38278:     	subs	x8, x8, #0x1
100e3827c:     	str	x8, [x0]
100e38280:     	b.ne	0x100e38290 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x114c>
100e38284:     	ldr	x8, [x0, #0x8]
100e38288:     	ldr	x8, [x8, #0x30]
100e3828c:     	blr	x8
100e38290:     	cbz	x20, 0x100e382b4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1170>
100e38294:     	ldr	x8, [x20]
100e38298:     	subs	x8, x8, #0x1
100e3829c:     	str	x8, [x20]
100e382a0:     	b.ne	0x100e382b4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1170>
100e382a4:     	ldr	x8, [x20, #0x8]
100e382a8:     	ldr	x8, [x8, #0x30]
100e382ac:     	mov	x0, x20
100e382b0:     	blr	x8
100e382b4:     	mov	x28, #0x0               ; =0
100e382b8:     	cbz	x19, 0x100e382dc <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1198>
100e382bc:     	ldr	x8, [x19]
100e382c0:     	subs	x8, x8, #0x1
100e382c4:     	str	x8, [x19]
100e382c8:     	b.ne	0x100e382dc <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1198>
100e382cc:     	ldr	x8, [x19, #0x8]
100e382d0:     	ldr	x8, [x8, #0x30]
100e382d4:     	mov	x0, x19
100e382d8:     	blr	x8
100e382dc:     	ldur	x8, [x29, #-0x60]
100e382e0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e382e4:     	ldr	x9, [x9, #0x10]
100e382e8:     	ldr	x9, [x9]
100e382ec:     	cmp	x9, x8
100e382f0:     	b.ne	0x100e38570 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x142c>
100e382f4:     	mov	x0, x28
100e382f8:     	ldp	x29, x30, [sp, #0x1a0]
100e382fc:     	ldp	x20, x19, [sp, #0x190]
100e38300:     	ldp	x22, x21, [sp, #0x180]
100e38304:     	ldp	x24, x23, [sp, #0x170]
100e38308:     	ldp	x26, x25, [sp, #0x160]
100e3830c:     	ldp	x28, x27, [sp, #0x150]
100e38310:     	add	sp, sp, #0x1b0
100e38314:     	ret
100e38318:     	ldr	x8, [x28, #0x8]
100e3831c:     	ldr	x8, [x8, #0x30]
100e38320:     	mov	x0, x28
100e38324:     	blr	x8
100e38328:     	ldr	x8, [x27]
100e3832c:     	subs	x8, x8, #0x1
100e38330:     	str	x8, [x27]
100e38334:     	b.ne	0x100e38248 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1104>
100e38338:     	ldr	x8, [x27, #0x8]
100e3833c:     	ldr	x8, [x8, #0x30]
100e38340:     	mov	x0, x27
100e38344:     	blr	x8
100e38348:     	ldr	x8, [x19]
100e3834c:     	subs	x8, x8, #0x1
100e38350:     	str	x8, [x19]
100e38354:     	b.ne	0x100e38258 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1114>
100e38358:     	ldr	x8, [x19, #0x8]
100e3835c:     	ldr	x8, [x8, #0x30]
100e38360:     	mov	x0, x19
100e38364:     	blr	x8
100e38368:     	b	0x100e38258 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1114>
100e3836c:     	ldr	x8, [x0, #0x8]
100e38370:     	ldr	x8, [x8, #0x30]
100e38374:     	blr	x8
100e38378:     	ldr	x8, [x20]
100e3837c:     	subs	x8, x8, #0x1
100e38380:     	str	x8, [x20]
100e38384:     	b.ne	0x100e38190 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x104c>
100e38388:     	b	0x100e38180 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x103c>
100e3838c:     	ldr	x8, [x20, #0x8]
100e38390:     	ldr	x8, [x8, #0x30]
100e38394:     	mov	x0, x20
100e38398:     	blr	x8
100e3839c:     	mov	w1, #0x13f              ; =319
100e383a0:     	b	0x100e37834 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x6f0>
100e383a4:     	ldr	q0, [x22, #0x60]
100e383a8:     	stur	q0, [x29, #-0xc0]
100e383ac:     	ldr	x8, [x22, #0x70]
100e383b0:     	stur	x8, [x29, #-0xb0]
100e383b4:     	stp	xzr, xzr, [x22, #0x68]
100e383b8:     	str	xzr, [x22, #0x60]
100e383bc:     	mov	w1, #0x13d              ; =317
100e383c0:     	ldr	x27, [sp, #0x50]
100e383c4:     	b	0x100e37834 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x6f0>
100e383c8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e383cc:     	ldr	x2, [x8, #0xf38]
100e383d0:     	sub	x1, x29, #0xc0
100e383d4:     	mov	x0, x22
100e383d8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e383dc:     	mov	w1, #0x142              ; =322
100e383e0:     	b	0x100e38050 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xf0c>
100e383e4:     	ldr	x8, [x27, #0x8]
100e383e8:     	ldr	x8, [x8, #0x30]
100e383ec:     	mov	x0, x27
100e383f0:     	blr	x8
100e383f4:     	ldr	x8, [x26]
100e383f8:     	cbnz	x8, 0x100e37f30 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xdec>
100e383fc:     	ldr	x8, [x26, #0x8]
100e38400:     	ldr	x8, [x8, #0x30]
100e38404:     	mov	x0, x26
100e38408:     	blr	x8
100e3840c:     	ldr	x8, [x25]
100e38410:     	cbnz	x8, 0x100e37f38 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xdf4>
100e38414:     	ldr	x8, [x25, #0x8]
100e38418:     	ldr	x8, [x8, #0x30]
100e3841c:     	mov	x0, x25
100e38420:     	blr	x8
100e38424:     	adrp	x8, 0x102623000 <__MergedGlobals.114+0x330>
100e38428:     	ldr	x2, [x8, #0x3e8]
100e3842c:     	mov	x0, x22
100e38430:     	mov	x1, x28
100e38434:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e38438:     	cbnz	x0, 0x100e37f50 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xe0c>
100e3843c:     	ldr	q0, [x22, #0x60]
100e38440:     	stur	q0, [x29, #-0xc0]
100e38444:     	ldr	x8, [x22, #0x70]
100e38448:     	stur	x8, [x29, #-0xb0]
100e3844c:     	stp	xzr, xzr, [x22, #0x68]
100e38450:     	str	xzr, [x22, #0x60]
100e38454:     	mov	w1, #0x141              ; =321
100e38458:     	ldr	x27, [sp, #0x50]
100e3845c:     	b	0x100e378a8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x764>
100e38460:     	ldr	q0, [x22, #0x60]
100e38464:     	stur	q0, [x29, #-0xc0]
100e38468:     	ldr	x8, [x22, #0x70]
100e3846c:     	stur	x8, [x29, #-0xb0]
100e38470:     	stp	xzr, xzr, [x22, #0x68]
100e38474:     	str	xzr, [x22, #0x60]
100e38478:     	ldr	x8, [x20]
100e3847c:     	subs	x8, x8, #0x1
100e38480:     	str	x8, [x20]
100e38484:     	b.ne	0x100e384e8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x13a4>
100e38488:     	ldr	x8, [x20, #0x8]
100e3848c:     	ldr	x8, [x8, #0x30]
100e38490:     	mov	x0, x20
100e38494:     	blr	x8
100e38498:     	b	0x100e384e8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x13a4>
100e3849c:     	ldr	x8, [x20, #0x8]
100e384a0:     	ldr	x8, [x8, #0x30]
100e384a4:     	mov	x0, x20
100e384a8:     	blr	x8
100e384ac:     	ldr	x8, [x21]
100e384b0:     	subs	x8, x8, #0x1
100e384b4:     	str	x8, [x21]
100e384b8:     	b.ne	0x100e37fbc <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xe78>
100e384bc:     	ldr	x8, [x21, #0x8]
100e384c0:     	ldr	x8, [x8, #0x30]
100e384c4:     	mov	x0, x21
100e384c8:     	blr	x8
100e384cc:     	cbnz	x28, 0x100e37dd4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xc90>
100e384d0:     	ldr	q0, [x22, #0x60]
100e384d4:     	stur	q0, [x29, #-0xc0]
100e384d8:     	ldr	x8, [x22, #0x70]
100e384dc:     	stur	x8, [x29, #-0xb0]
100e384e0:     	stp	xzr, xzr, [x22, #0x68]
100e384e4:     	str	xzr, [x22, #0x60]
100e384e8:     	mov	w1, #0x141              ; =321
100e384ec:     	ldp	x27, x28, [sp, #0x50]
100e384f0:     	b	0x100e378a8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x764>
100e384f4:     	sub	x3, x29, #0x80
100e384f8:     	mov	x0, x20
100e384fc:     	mov	x1, x21
100e38500:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100e38504:     	ldur	x8, [x29, #-0x80]
100e38508:     	cbnz	x8, 0x100e37714 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x5d0>
100e3850c:     	ldr	x2, [x26, #0x3d0]
100e38510:     	sub	x1, x29, #0xc0
100e38514:     	mov	x0, x22
100e38518:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e3851c:     	ldr	x8, [x25]
100e38520:     	subs	x8, x8, #0x1
100e38524:     	str	x8, [x25]
100e38528:     	b.ne	0x100e3853c <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x13f8>
100e3852c:     	ldr	x8, [x25, #0x8]
100e38530:     	ldr	x8, [x8, #0x30]
100e38534:     	mov	x0, x25
100e38538:     	blr	x8
100e3853c:     	ldr	x8, [x24]
100e38540:     	subs	x8, x8, #0x1
100e38544:     	str	x8, [x24]
100e38548:     	b.ne	0x100e37898 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x754>
100e3854c:     	ldr	x8, [x24, #0x8]
100e38550:     	ldr	x8, [x8, #0x30]
100e38554:     	mov	x0, x24
100e38558:     	b	0x100e37894 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x750>
100e3855c:     	mov	w1, #0x138              ; =312
100e38560:     	ldr	x27, [sp, #0x50]
100e38564:     	ldur	x8, [x29, #-0xb0]
100e38568:     	cbnz	x8, 0x100e37c80 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xb3c>
100e3856c:     	b	0x100e38050 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0xf0c>
100e38570:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100e38574:     	sub	x2, x29, #0x80
100e38578:     	mov	x0, x22
100e3857c:     	bl	0x1024c2984 <_impl_backend$services$story_document_route_service$$$function__17_handle_post.cold.2>
100e38580:     	ldur	x25, [x29, #-0x80]
100e38584:     	ldur	q0, [x29, #-0xc0]
100e38588:     	stur	q0, [x29, #-0x80]
100e3858c:     	ldur	x8, [x29, #-0xb0]
100e38590:     	stur	x8, [x29, #-0x70]
100e38594:     	stp	xzr, xzr, [x29, #-0xb8]
100e38598:     	stur	xzr, [x29, #-0xc0]
100e3859c:     	ldr	x8, [x27]
100e385a0:     	subs	x8, x8, #0x1
100e385a4:     	str	x8, [x27]
100e385a8:     	b.ne	0x100e385bc <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x1478>
100e385ac:     	ldr	x8, [x27, #0x8]
100e385b0:     	ldr	x8, [x8, #0x30]
100e385b4:     	mov	x0, x27
100e385b8:     	blr	x8
100e385bc:     	ldur	q0, [x29, #-0x80]
100e385c0:     	str	q0, [sp, #0xc0]
100e385c4:     	ldur	x8, [x29, #-0x70]
100e385c8:     	str	x8, [sp, #0xd0]
100e385cc:     	stp	xzr, xzr, [x29, #-0xb8]
100e385d0:     	stur	xzr, [x29, #-0xc0]
100e385d4:     	cbz	x26, 0x100e385f8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x14b4>
100e385d8:     	ldr	x8, [x26]
100e385dc:     	subs	x8, x8, #0x1
100e385e0:     	str	x8, [x26]
100e385e4:     	b.ne	0x100e385f8 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x14b4>
100e385e8:     	ldr	x8, [x26, #0x8]
100e385ec:     	ldr	x8, [x8, #0x30]
100e385f0:     	mov	x0, x26
100e385f4:     	blr	x8
100e385f8:     	ldr	x27, [sp, #0x50]
100e385fc:     	cbz	x25, 0x100e38620 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x14dc>
100e38600:     	ldr	x8, [x25]
100e38604:     	subs	x8, x8, #0x1
100e38608:     	str	x8, [x25]
100e3860c:     	b.ne	0x100e38620 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x14dc>
100e38610:     	ldr	x8, [x25, #0x8]
100e38614:     	ldr	x8, [x8, #0x30]
100e38618:     	mov	x0, x25
100e3861c:     	blr	x8
100e38620:     	mov	w1, #0x13d              ; =317
100e38624:     	b	0x100e37844 <_impl_backend$services$story_document_route_service$$$function__17_handle_post+0x700>

00000001024c266c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file.cold.1>:
1024c266c:     	sub	sp, sp, #0x50
1024c2670:     	stp	x24, x23, [sp, #0x10]
1024c2674:     	stp	x22, x21, [sp, #0x20]
1024c2678:     	stp	x20, x19, [sp, #0x30]
1024c267c:     	stp	x29, x30, [sp, #0x40]
1024c2680:     	add	x29, sp, #0x40
1024c2684:     	bl	0x100e38708 <_OUTLINED_FUNCTION_11>
1024c2688:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024c268c:     	add	x8, x8, #0x390
1024c2690:     	ldr	x22, [x8]
1024c2694:     	adrp	x24, 0x102622000 <__MergedGlobals.111+0x168>
1024c2698:     	ldr	x23, [x24, #0xfb8]
1024c269c:     	ldr	x2, [x23, #0x18]
1024c26a0:     	cmn	x2, #0x1
1024c26a4:     	b.ne	0x1024c26bc <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file.cold.1+0x50>
1024c26a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c26ac:     	ldr	x8, [x8, #0x2c0]
1024c26b0:     	ldr	x8, [x8, #0x78]
1024c26b4:     	bl	0x100e38718 <_OUTLINED_FUNCTION_12>
1024c26b8:     	mov	x2, x0
1024c26bc:     	ldr	x8, [x22, #0x20]
1024c26c0:     	ldrb	w8, [x8, #0xa]
1024c26c4:     	cbz	w8, 0x1024c2700 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file.cold.1+0x94>
1024c26c8:     	bl	0x100e3863c <_OUTLINED_FUNCTION_1>
1024c26cc:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024c26d0:     	ldr	x8, [sp, #0x8]
1024c26d4:     	cbz	x8, 0x1024c26ec <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file.cold.1+0x80>
1024c26d8:     	ldr	x8, [x8]
1024c26dc:     	str	x8, [x21]
1024c26e0:     	cbz	x8, 0x1024c26ec <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file.cold.1+0x80>
1024c26e4:     	mov	w0, #0x0                ; =0
1024c26e8:     	b	0x1024c26f8 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file.cold.1+0x8c>
1024c26ec:     	ldr	x2, [x24, #0xfb8]
1024c26f0:     	bl	0x100e3865c <_OUTLINED_FUNCTION_3>
1024c26f4:     	mov	w0, #0x1                ; =1
1024c26f8:     	ldp	x29, x30, [sp, #0x40]
1024c26fc:     	b	0x100e38628 <_OUTLINED_FUNCTION_0>
1024c2700:     	bl	0x100e3863c <_OUTLINED_FUNCTION_1>
1024c2704:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024c2708:     	b	0x1024c26d0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file.cold.1+0x64>

00000001024c270c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file.cold.2>:
1024c270c:     	sub	sp, sp, #0x50
1024c2710:     	stp	x24, x23, [sp, #0x10]
1024c2714:     	stp	x22, x21, [sp, #0x20]
1024c2718:     	stp	x20, x19, [sp, #0x30]
1024c271c:     	stp	x29, x30, [sp, #0x40]
1024c2720:     	add	x29, sp, #0x40
1024c2724:     	bl	0x100e38708 <_OUTLINED_FUNCTION_11>
1024c2728:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024c272c:     	add	x8, x8, #0x390
1024c2730:     	ldr	x22, [x8]
1024c2734:     	adrp	x24, 0x102622000 <__MergedGlobals.111+0x168>
1024c2738:     	ldr	x23, [x24, #0xfc0]
1024c273c:     	ldr	x2, [x23, #0x18]
1024c2740:     	cmn	x2, #0x1
1024c2744:     	b.ne	0x1024c275c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file.cold.2+0x50>
1024c2748:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c274c:     	ldr	x8, [x8, #0x2c0]
1024c2750:     	ldr	x8, [x8, #0x78]
1024c2754:     	bl	0x100e38718 <_OUTLINED_FUNCTION_12>
1024c2758:     	mov	x2, x0
1024c275c:     	ldr	x8, [x22, #0x20]
1024c2760:     	ldrb	w8, [x8, #0xa]
1024c2764:     	cbz	w8, 0x1024c27a0 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file.cold.2+0x94>
1024c2768:     	bl	0x100e3863c <_OUTLINED_FUNCTION_1>
1024c276c:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024c2770:     	ldr	x8, [sp, #0x8]
1024c2774:     	cbz	x8, 0x1024c278c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file.cold.2+0x80>
1024c2778:     	ldr	x8, [x8]
1024c277c:     	str	x8, [x21]
1024c2780:     	cbz	x8, 0x1024c278c <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file.cold.2+0x80>
1024c2784:     	mov	w0, #0x0                ; =0
1024c2788:     	b	0x1024c2798 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file.cold.2+0x8c>
1024c278c:     	ldr	x2, [x24, #0xfc0]
1024c2790:     	bl	0x100e3865c <_OUTLINED_FUNCTION_3>
1024c2794:     	mov	w0, #0x1                ; =1
1024c2798:     	ldp	x29, x30, [sp, #0x40]
1024c279c:     	b	0x100e38628 <_OUTLINED_FUNCTION_0>
1024c27a0:     	bl	0x100e3863c <_OUTLINED_FUNCTION_1>
1024c27a4:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024c27a8:     	b	0x1024c2770 <_impl_backend$services$story_document_route_service$$$function__9__parse_multipart_file.cold.2+0x64>

00000001024c27ac <_impl_backend$services$story_document_route_service$$$function__12__validate_docx_archive.cold.1>:
1024c27ac:     	stp	x29, x30, [sp, #-0x10]!
1024c27b0:     	mov	x29, sp
1024c27b4:     	mov	w0, #0x0                ; =0
1024c27b8:     	bl	0x102592964 <dyld_stub_binder+0x102592964>
1024c27bc:     	mov	w0, #0x1                ; =1
1024c27c0:     	bl	0x102592f4c <dyld_stub_binder+0x102592f4c>

00000001024c28e4 <_impl_backend$services$story_document_route_service$$$function__17_handle_post.cold.1>:
1024c28e4:     	sub	sp, sp, #0x50
1024c28e8:     	stp	x24, x23, [sp, #0x10]
1024c28ec:     	stp	x22, x21, [sp, #0x20]
1024c28f0:     	stp	x20, x19, [sp, #0x30]
1024c28f4:     	stp	x29, x30, [sp, #0x40]
1024c28f8:     	add	x29, sp, #0x40
1024c28fc:     	bl	0x100e38708 <_OUTLINED_FUNCTION_11>
1024c2900:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024c2904:     	add	x8, x8, #0x390
1024c2908:     	ldr	x22, [x8]
1024c290c:     	adrp	x24, 0x102623000 <__MergedGlobals.114+0x330>
1024c2910:     	ldr	x23, [x24, #0x3c8]
1024c2914:     	ldr	x2, [x23, #0x18]
1024c2918:     	cmn	x2, #0x1
1024c291c:     	b.ne	0x1024c2934 <_impl_backend$services$story_document_route_service$$$function__17_handle_post.cold.1+0x50>
1024c2920:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c2924:     	ldr	x8, [x8, #0x2c0]
1024c2928:     	ldr	x8, [x8, #0x78]
1024c292c:     	bl	0x100e38718 <_OUTLINED_FUNCTION_12>
1024c2930:     	mov	x2, x0
1024c2934:     	ldr	x8, [x22, #0x20]
1024c2938:     	ldrb	w8, [x8, #0xa]
1024c293c:     	cbz	w8, 0x1024c2978 <_impl_backend$services$story_document_route_service$$$function__17_handle_post.cold.1+0x94>
1024c2940:     	bl	0x100e3863c <_OUTLINED_FUNCTION_1>
1024c2944:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024c2948:     	ldr	x8, [sp, #0x8]
1024c294c:     	cbz	x8, 0x1024c2964 <_impl_backend$services$story_document_route_service$$$function__17_handle_post.cold.1+0x80>
1024c2950:     	ldr	x8, [x8]
1024c2954:     	str	x8, [x21]
1024c2958:     	cbz	x8, 0x1024c2964 <_impl_backend$services$story_document_route_service$$$function__17_handle_post.cold.1+0x80>
1024c295c:     	mov	w0, #0x0                ; =0
1024c2960:     	b	0x1024c2970 <_impl_backend$services$story_document_route_service$$$function__17_handle_post.cold.1+0x8c>
1024c2964:     	ldr	x2, [x24, #0x3c8]
1024c2968:     	bl	0x100e3865c <_OUTLINED_FUNCTION_3>
1024c296c:     	mov	w0, #0x1                ; =1
1024c2970:     	ldp	x29, x30, [sp, #0x40]
1024c2974:     	b	0x100e38628 <_OUTLINED_FUNCTION_0>
1024c2978:     	bl	0x100e3863c <_OUTLINED_FUNCTION_1>
1024c297c:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024c2980:     	b	0x1024c2948 <_impl_backend$services$story_document_route_service$$$function__17_handle_post.cold.1+0x64>

00000001024c2984 <_impl_backend$services$story_document_route_service$$$function__17_handle_post.cold.2>:
1024c2984:     	sub	sp, sp, #0x40
1024c2988:     	stp	x22, x21, [sp, #0x10]
1024c298c:     	stp	x20, x19, [sp, #0x20]
1024c2990:     	stp	x29, x30, [sp, #0x30]
1024c2994:     	add	x29, sp, #0x30
1024c2998:     	mov	x19, x2
1024c299c:     	mov	x20, x1
1024c29a0:     	mov	x21, x0
1024c29a4:     	mov	x22, x0
1024c29a8:     	ldr	x0, [x22, #0x60]!
1024c29ac:     	cbz	x0, 0x1024c29cc <_impl_backend$services$story_document_route_service$$$function__17_handle_post.cold.2+0x48>
1024c29b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c29b4:     	ldr	x8, [x8, #0x198]
1024c29b8:     	ldr	x1, [x8]
1024c29bc:     	bl	0x100e2c3b0 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024c29c0:     	cbz	w0, 0x1024c29fc <_impl_backend$services$story_document_route_service$$$function__17_handle_post.cold.2+0x78>
1024c29c4:     	mov	x0, x21
1024c29c8:     	bl	0x100e370a0 <_CLEAR_ERROR_OCCURRED>
1024c29cc:     	mov	w8, #0x2                ; =2
1024c29d0:     	stp	x8, xzr, [sp]
1024c29d4:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024c29d8:     	add	x0, x0, #0xa98
1024c29dc:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024c29e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c29e4:     	ldr	x8, [x8, #0x1e8]
1024c29e8:     	ldr	x8, [x8]
1024c29ec:     	bl	0x100e386f8 <_OUTLINED_FUNCTION_10>
1024c29f0:     	stp	x8, x0, [x20]
1024c29f4:     	str	xzr, [x20, #0x10]
1024c29f8:     	b	0x1024c2a14 <_impl_backend$services$story_document_route_service$$$function__17_handle_post.cold.2+0x90>
1024c29fc:     	ldr	q0, [x21, #0x60]
1024c2a00:     	str	q0, [x20]
1024c2a04:     	ldr	x8, [x21, #0x70]
1024c2a08:     	str	x8, [x20, #0x10]
1024c2a0c:     	stp	xzr, xzr, [x22]
1024c2a10:     	str	xzr, [x22, #0x10]
1024c2a14:     	str	xzr, [x19]
1024c2a18:     	ldp	x29, x30, [sp, #0x30]
1024c2a1c:     	b	0x100e3864c <_OUTLINED_FUNCTION_2>

