; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_collaboration.host_ports
; NOT original source code.

00000001006ca374 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output>:
1006ca374:     	sub	sp, sp, #0xc0
1006ca378:     	stp	x28, x27, [sp, #0x60]
1006ca37c:     	stp	x26, x25, [sp, #0x70]
1006ca380:     	stp	x24, x23, [sp, #0x80]
1006ca384:     	stp	x22, x21, [sp, #0x90]
1006ca388:     	stp	x20, x19, [sp, #0xa0]
1006ca38c:     	stp	x29, x30, [sp, #0xb0]
1006ca390:     	add	x29, sp, #0xb0
1006ca394:     	mov	x21, x0
1006ca398:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ca39c:     	ldr	x8, [x8, #0x10]
1006ca3a0:     	ldr	x8, [x8]
1006ca3a4:     	str	x8, [sp, #0x58]
1006ca3a8:     	ldp	x20, x19, [x2]
1006ca3ac:     	stp	xzr, xzr, [sp, #0x20]
1006ca3b0:     	str	xzr, [sp, #0x30]
1006ca3b4:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ca3b8:     	ldr	x22, [x28, #0x9f0]
1006ca3bc:     	cbz	x22, 0x1006ca3fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x88>
1006ca3c0:     	ldr	x8, [x22]
1006ca3c4:     	cmp	x8, #0x2
1006ca3c8:     	b.lt	0x1006ca3d8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x64>
1006ca3cc:     	sub	x8, x8, #0x1
1006ca3d0:     	str	x8, [x22]
1006ca3d4:     	b	0x1006ca3fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x88>
1006ca3d8:     	ldr	x9, [x22, #0x10]
1006ca3dc:     	cbz	x9, 0x1006ca424 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0xb0>
1006ca3e0:     	subs	x8, x8, #0x1
1006ca3e4:     	str	x8, [x22]
1006ca3e8:     	b.ne	0x1006ca3fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x88>
1006ca3ec:     	ldr	x8, [x22, #0x8]
1006ca3f0:     	ldr	x8, [x8, #0x30]
1006ca3f4:     	mov	x0, x22
1006ca3f8:     	blr	x8
1006ca3fc:     	adrp	x23, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ca400:     	add	x23, x23, #0x9e8
1006ca404:     	ldr	x1, [x23]
1006ca408:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006ca40c:     	ldr	x2, [x8, #0x9a0]
1006ca410:     	mov	x0, x21
1006ca414:     	mov	w3, #0x18               ; =24
1006ca418:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006ca41c:     	mov	x22, x0
1006ca420:     	str	x0, [x23, #0x8]
1006ca424:     	ldr	x9, [x21, #0x38]
1006ca428:     	add	x10, x22, #0x58
1006ca42c:     	ldr	x8, [x9, #0x8]
1006ca430:     	str	x8, [x22, #0x88]
1006ca434:     	str	x10, [x9, #0x8]
1006ca438:     	cbz	x8, 0x1006ca484 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x110>
1006ca43c:     	ldrb	w9, [x8, #0x45]
1006ca440:     	cmp	w9, #0x1
1006ca444:     	b.eq	0x1006ca464 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0xf0>
1006ca448:     	ldr	x9, [x8, #0x38]
1006ca44c:     	ldr	x10, [x8, #0x20]
1006ca450:     	ldrsw	x11, [x10, #0xa8]
1006ca454:     	add	x10, x10, x11, lsl #1
1006ca458:     	add	x10, x10, #0xb8
1006ca45c:     	cmp	x9, x10
1006ca460:     	b.lo	0x1006ca484 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x110>
1006ca464:     	ldr	x9, [x22, #0x80]
1006ca468:     	cbz	x9, 0x1006ca484 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x110>
1006ca46c:     	ldr	x8, [x8, #0x28]
1006ca470:     	str	x8, [x9, #0x10]
1006ca474:     	cbz	x8, 0x1006ca484 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x110>
1006ca478:     	ldr	x9, [x8]
1006ca47c:     	add	x9, x9, #0x1
1006ca480:     	str	x9, [x8]
1006ca484:     	str	wzr, [x22, #0x40]
1006ca488:     	ldr	x8, [x22]
1006ca48c:     	add	x8, x8, #0x1
1006ca490:     	str	x8, [x22]
1006ca494:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
1006ca498:     	mov	x1, x0
1006ca49c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ca4a0:     	ldr	x2, [x8, #0xa58]
1006ca4a4:     	mov	x0, x21
1006ca4a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ca4ac:     	cbz	x0, 0x1006ca508 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x194>
1006ca4b0:     	mov	x24, x0
1006ca4b4:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1006ca4b8:     	mov	x1, x0
1006ca4bc:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ca4c0:     	ldr	x2, [x8, #0xa60]
1006ca4c4:     	mov	x0, x21
1006ca4c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ca4cc:     	cbz	x0, 0x1006ca5fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x288>
1006ca4d0:     	mov	x25, x0
1006ca4d4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006ca4d8:     	add	x8, x8, #0xf78
1006ca4dc:     	ldr	x2, [x8, #0x160]
1006ca4e0:     	mov	x0, x21
1006ca4e4:     	mov	x1, x25
1006ca4e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ca4ec:     	mov	x23, x0
1006ca4f0:     	ldr	x8, [x25]
1006ca4f4:     	subs	x8, x8, #0x1
1006ca4f8:     	str	x8, [x25]
1006ca4fc:     	b.eq	0x1006ca528 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x1b4>
1006ca500:     	cbnz	x23, 0x1006ca53c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x1c8>
1006ca504:     	b	0x1006ca5fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x288>
1006ca508:     	mov	x23, #0x0               ; =0
1006ca50c:     	ldr	q0, [x21, #0x60]
1006ca510:     	str	q0, [sp, #0x20]
1006ca514:     	ldr	x8, [x21, #0x70]
1006ca518:     	str	x8, [sp, #0x30]
1006ca51c:     	stp	xzr, xzr, [x21, #0x68]
1006ca520:     	str	xzr, [x21, #0x60]
1006ca524:     	b	0x1006ca638 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x2c4>
1006ca528:     	ldr	x8, [x25, #0x8]
1006ca52c:     	ldr	x8, [x8, #0x30]
1006ca530:     	mov	x0, x25
1006ca534:     	blr	x8
1006ca538:     	cbz	x23, 0x1006ca5fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x288>
1006ca53c:     	mov	w8, #0xe                ; =14
1006ca540:     	str	w8, [x22, #0x28]
1006ca544:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ca548:     	ldr	x2, [x8, #0xa68]
1006ca54c:     	mov	x0, x21
1006ca550:     	mov	x1, x23
1006ca554:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
1006ca558:     	mov	x25, x0
1006ca55c:     	ldr	x8, [x23]
1006ca560:     	subs	x8, x8, #0x1
1006ca564:     	str	x8, [x23]
1006ca568:     	b.eq	0x1006ca5e8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x274>
1006ca56c:     	cbz	x25, 0x1006ca5fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x288>
1006ca570:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ca574:     	add	x8, x8, #0xa70
1006ca578:     	ldp	x23, x1, [x8]
1006ca57c:     	mov	x0, x20
1006ca580:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
1006ca584:     	cbz	x0, 0x1006ca8d0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x55c>
1006ca588:     	mov	x26, x0
1006ca58c:     	mov	w8, #0xe                ; =14
1006ca590:     	str	w8, [x22, #0x28]
1006ca594:     	stp	x25, x23, [sp, #0x40]
1006ca598:     	str	x0, [sp, #0x50]
1006ca59c:     	add	x2, sp, #0x40
1006ca5a0:     	mov	x0, x21
1006ca5a4:     	mov	x1, x24
1006ca5a8:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006ca5ac:     	mov	x23, x0
1006ca5b0:     	ldr	x8, [x24]
1006ca5b4:     	subs	x8, x8, #0x1
1006ca5b8:     	str	x8, [x24]
1006ca5bc:     	b.eq	0x1006ca928 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x5b4>
1006ca5c0:     	ldr	x8, [x25]
1006ca5c4:     	subs	x8, x8, #0x1
1006ca5c8:     	str	x8, [x25]
1006ca5cc:     	b.eq	0x1006ca948 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x5d4>
1006ca5d0:     	ldr	x8, [x26]
1006ca5d4:     	subs	x8, x8, #0x1
1006ca5d8:     	str	x8, [x26]
1006ca5dc:     	b.eq	0x1006ca968 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x5f4>
1006ca5e0:     	cbnz	x23, 0x1006ca97c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x608>
1006ca5e4:     	b	0x1006ca50c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x198>
1006ca5e8:     	ldr	x8, [x23, #0x8]
1006ca5ec:     	ldr	x8, [x8, #0x30]
1006ca5f0:     	mov	x0, x23
1006ca5f4:     	blr	x8
1006ca5f8:     	cbnz	x25, 0x1006ca570 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x1fc>
1006ca5fc:     	ldr	q0, [x21, #0x60]
1006ca600:     	str	q0, [sp, #0x20]
1006ca604:     	ldr	x8, [x21, #0x70]
1006ca608:     	str	x8, [sp, #0x30]
1006ca60c:     	stp	xzr, xzr, [x21, #0x68]
1006ca610:     	str	xzr, [x21, #0x60]
1006ca614:     	ldr	x8, [x24]
1006ca618:     	subs	x8, x8, #0x1
1006ca61c:     	str	x8, [x24]
1006ca620:     	b.ne	0x1006ca634 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x2c0>
1006ca624:     	ldr	x8, [x24, #0x8]
1006ca628:     	ldr	x8, [x8, #0x30]
1006ca62c:     	mov	x0, x24
1006ca630:     	blr	x8
1006ca634:     	mov	x23, #0x0               ; =0
1006ca638:     	mov	w1, #0xe                ; =14
1006ca63c:     	ldr	x24, [sp, #0x30]
1006ca640:     	cbz	x24, 0x1006ca674 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x300>
1006ca644:     	ldr	x8, [x24, #0x18]
1006ca648:     	cmp	x8, x22
1006ca64c:     	b.eq	0x1006ca6b0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x33c>
1006ca650:     	mov	x0, x22
1006ca654:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ca658:     	str	x24, [x0, #0x10]
1006ca65c:     	ldr	x8, [x24]
1006ca660:     	add	x8, x8, #0x1
1006ca664:     	str	x8, [x24]
1006ca668:     	ldr	x8, [sp, #0x30]
1006ca66c:     	cbnz	x8, 0x1006ca684 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x310>
1006ca670:     	b	0x1006ca6ac <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x338>
1006ca674:     	mov	x0, x22
1006ca678:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ca67c:     	ldr	x8, [sp, #0x30]
1006ca680:     	cbz	x8, 0x1006ca6ac <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x338>
1006ca684:     	ldr	x9, [x8]
1006ca688:     	subs	x9, x9, #0x1
1006ca68c:     	str	x9, [x8]
1006ca690:     	b.ne	0x1006ca6ac <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x338>
1006ca694:     	ldr	x9, [x8, #0x8]
1006ca698:     	ldr	x9, [x9, #0x30]
1006ca69c:     	mov	x24, x0
1006ca6a0:     	mov	x0, x8
1006ca6a4:     	blr	x9
1006ca6a8:     	mov	x0, x24
1006ca6ac:     	str	x0, [sp, #0x30]
1006ca6b0:     	stp	x19, x23, [sp, #0x8]
1006ca6b4:     	str	x20, [sp]
1006ca6b8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006ca6bc:     	add	x1, x1, #0x97d
1006ca6c0:     	mov	x0, x22
1006ca6c4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006ca6c8:     	ldr	x0, [x28, #0x9f0]
1006ca6cc:     	cmp	x22, x0
1006ca6d0:     	b.ne	0x1006ca6f4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x380>
1006ca6d4:     	ldr	x8, [x0]
1006ca6d8:     	subs	x8, x8, #0x1
1006ca6dc:     	str	x8, [x0]
1006ca6e0:     	b.ne	0x1006ca6f0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x37c>
1006ca6e4:     	ldr	x8, [x0, #0x8]
1006ca6e8:     	ldr	x8, [x8, #0x30]
1006ca6ec:     	blr	x8
1006ca6f0:     	str	xzr, [x28, #0x9f0]
1006ca6f4:     	ldr	x8, [x21, #0x38]
1006ca6f8:     	ldr	x9, [x8, #0x8]
1006ca6fc:     	ldp	x22, x9, [x9, #0x28]
1006ca700:     	str	x9, [x8, #0x8]
1006ca704:     	mov	w8, #-0x1               ; =-1
1006ca708:     	str	w8, [x22, #0x40]
1006ca70c:     	ldr	x0, [x22, #0x10]
1006ca710:     	cbz	x0, 0x1006ca728 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x3b4>
1006ca714:     	str	xzr, [x22, #0x10]
1006ca718:     	ldr	x8, [x0]
1006ca71c:     	subs	x8, x8, #0x1
1006ca720:     	str	x8, [x0]
1006ca724:     	b.eq	0x1006ca8b0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x53c>
1006ca728:     	ldr	x8, [x22]
1006ca72c:     	subs	x8, x8, #0x1
1006ca730:     	str	x8, [x22]
1006ca734:     	b.ne	0x1006ca748 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x3d4>
1006ca738:     	ldr	x8, [x22, #0x8]
1006ca73c:     	ldr	x8, [x8, #0x30]
1006ca740:     	mov	x0, x22
1006ca744:     	blr	x8
1006ca748:     	str	xzr, [x22, #0x88]
1006ca74c:     	ldr	q0, [sp, #0x20]
1006ca750:     	str	q0, [sp, #0x40]
1006ca754:     	ldr	x8, [sp, #0x30]
1006ca758:     	str	x8, [sp, #0x50]
1006ca75c:     	stp	xzr, xzr, [sp, #0x20]
1006ca760:     	str	xzr, [sp, #0x30]
1006ca764:     	cbz	x23, 0x1006ca788 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x414>
1006ca768:     	ldr	x8, [x23]
1006ca76c:     	subs	x8, x8, #0x1
1006ca770:     	str	x8, [x23]
1006ca774:     	b.ne	0x1006ca788 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x414>
1006ca778:     	ldr	x8, [x23, #0x8]
1006ca77c:     	ldr	x8, [x8, #0x30]
1006ca780:     	mov	x0, x23
1006ca784:     	blr	x8
1006ca788:     	ldr	q0, [sp, #0x40]
1006ca78c:     	str	q0, [sp, #0x20]
1006ca790:     	ldr	x8, [sp, #0x50]
1006ca794:     	str	x8, [sp, #0x30]
1006ca798:     	ldr	x8, [x20]
1006ca79c:     	subs	x8, x8, #0x1
1006ca7a0:     	str	x8, [x20]
1006ca7a4:     	b.eq	0x1006ca87c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x508>
1006ca7a8:     	ldr	x8, [x19]
1006ca7ac:     	subs	x8, x8, #0x1
1006ca7b0:     	str	x8, [x19]
1006ca7b4:     	b.eq	0x1006ca89c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x528>
1006ca7b8:     	ldr	x8, [sp, #0x30]
1006ca7bc:     	ldp	x0, x20, [x21, #0x60]
1006ca7c0:     	ldr	x19, [x21, #0x70]
1006ca7c4:     	ldr	q0, [sp, #0x20]
1006ca7c8:     	str	q0, [x21, #0x60]
1006ca7cc:     	str	x8, [x21, #0x70]
1006ca7d0:     	cbz	x0, 0x1006ca7f0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x47c>
1006ca7d4:     	ldr	x8, [x0]
1006ca7d8:     	subs	x8, x8, #0x1
1006ca7dc:     	str	x8, [x0]
1006ca7e0:     	b.ne	0x1006ca7f0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x47c>
1006ca7e4:     	ldr	x8, [x0, #0x8]
1006ca7e8:     	ldr	x8, [x8, #0x30]
1006ca7ec:     	blr	x8
1006ca7f0:     	cbz	x20, 0x1006ca814 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x4a0>
1006ca7f4:     	ldr	x8, [x20]
1006ca7f8:     	subs	x8, x8, #0x1
1006ca7fc:     	str	x8, [x20]
1006ca800:     	b.ne	0x1006ca814 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x4a0>
1006ca804:     	ldr	x8, [x20, #0x8]
1006ca808:     	ldr	x8, [x8, #0x30]
1006ca80c:     	mov	x0, x20
1006ca810:     	blr	x8
1006ca814:     	mov	x0, #0x0                ; =0
1006ca818:     	cbz	x19, 0x1006ca844 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x4d0>
1006ca81c:     	ldr	x8, [x19]
1006ca820:     	subs	x8, x8, #0x1
1006ca824:     	str	x8, [x19]
1006ca828:     	b.ne	0x1006ca844 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x4d0>
1006ca82c:     	ldr	x8, [x19, #0x8]
1006ca830:     	ldr	x8, [x8, #0x30]
1006ca834:     	mov	x20, x0
1006ca838:     	mov	x0, x19
1006ca83c:     	blr	x8
1006ca840:     	mov	x0, x20
1006ca844:     	ldr	x8, [sp, #0x58]
1006ca848:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ca84c:     	ldr	x9, [x9, #0x10]
1006ca850:     	ldr	x9, [x9]
1006ca854:     	cmp	x9, x8
1006ca858:     	b.ne	0x1006cad64 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x9f0>
1006ca85c:     	ldp	x29, x30, [sp, #0xb0]
1006ca860:     	ldp	x20, x19, [sp, #0xa0]
1006ca864:     	ldp	x22, x21, [sp, #0x90]
1006ca868:     	ldp	x24, x23, [sp, #0x80]
1006ca86c:     	ldp	x26, x25, [sp, #0x70]
1006ca870:     	ldp	x28, x27, [sp, #0x60]
1006ca874:     	add	sp, sp, #0xc0
1006ca878:     	ret
1006ca87c:     	ldr	x8, [x20, #0x8]
1006ca880:     	ldr	x8, [x8, #0x30]
1006ca884:     	mov	x0, x20
1006ca888:     	blr	x8
1006ca88c:     	ldr	x8, [x19]
1006ca890:     	subs	x8, x8, #0x1
1006ca894:     	str	x8, [x19]
1006ca898:     	b.ne	0x1006ca7b8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x444>
1006ca89c:     	ldr	x8, [x19, #0x8]
1006ca8a0:     	ldr	x8, [x8, #0x30]
1006ca8a4:     	mov	x0, x19
1006ca8a8:     	blr	x8
1006ca8ac:     	b	0x1006ca7b8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x444>
1006ca8b0:     	ldr	x8, [x0, #0x8]
1006ca8b4:     	ldr	x8, [x8, #0x30]
1006ca8b8:     	blr	x8
1006ca8bc:     	ldr	x8, [x22]
1006ca8c0:     	subs	x8, x8, #0x1
1006ca8c4:     	str	x8, [x22]
1006ca8c8:     	b.ne	0x1006ca748 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x3d4>
1006ca8cc:     	b	0x1006ca738 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x3c4>
1006ca8d0:     	ldr	q0, [x21, #0x60]
1006ca8d4:     	str	q0, [sp, #0x20]
1006ca8d8:     	ldr	x8, [x21, #0x70]
1006ca8dc:     	str	x8, [sp, #0x30]
1006ca8e0:     	stp	xzr, xzr, [x21, #0x68]
1006ca8e4:     	str	xzr, [x21, #0x60]
1006ca8e8:     	ldr	x8, [x24]
1006ca8ec:     	subs	x8, x8, #0x1
1006ca8f0:     	str	x8, [x24]
1006ca8f4:     	b.ne	0x1006ca908 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x594>
1006ca8f8:     	ldr	x8, [x24, #0x8]
1006ca8fc:     	ldr	x8, [x8, #0x30]
1006ca900:     	mov	x0, x24
1006ca904:     	blr	x8
1006ca908:     	ldr	x8, [x25]
1006ca90c:     	subs	x8, x8, #0x1
1006ca910:     	str	x8, [x25]
1006ca914:     	b.ne	0x1006ca634 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x2c0>
1006ca918:     	ldr	x8, [x25, #0x8]
1006ca91c:     	ldr	x8, [x8, #0x30]
1006ca920:     	mov	x0, x25
1006ca924:     	b	0x1006ca630 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x2bc>
1006ca928:     	ldr	x8, [x24, #0x8]
1006ca92c:     	ldr	x8, [x8, #0x30]
1006ca930:     	mov	x0, x24
1006ca934:     	blr	x8
1006ca938:     	ldr	x8, [x25]
1006ca93c:     	subs	x8, x8, #0x1
1006ca940:     	str	x8, [x25]
1006ca944:     	b.ne	0x1006ca5d0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x25c>
1006ca948:     	ldr	x8, [x25, #0x8]
1006ca94c:     	ldr	x8, [x8, #0x30]
1006ca950:     	mov	x0, x25
1006ca954:     	blr	x8
1006ca958:     	ldr	x8, [x26]
1006ca95c:     	subs	x8, x8, #0x1
1006ca960:     	str	x8, [x26]
1006ca964:     	b.ne	0x1006ca5e0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x26c>
1006ca968:     	ldr	x8, [x26, #0x8]
1006ca96c:     	ldr	x8, [x8, #0x30]
1006ca970:     	mov	x0, x26
1006ca974:     	blr	x8
1006ca978:     	cbz	x23, 0x1006ca50c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x198>
1006ca97c:     	bl	0x1006cad68 <_module_var_accessor_backend$services$canvas_collaboration$host_ports$subprocess>
1006ca980:     	cbz	x0, 0x1006cad20 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x9ac>
1006ca984:     	mov	x1, x0
1006ca988:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ca98c:     	ldr	x2, [x8, #0xa88]
1006ca990:     	mov	x0, x21
1006ca994:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ca998:     	cbz	x0, 0x1006cac90 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x91c>
1006ca99c:     	mov	x24, x0
1006ca9a0:     	mov	x0, x21
1006ca9a4:     	mov	w1, #0x1                ; =1
1006ca9a8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006ca9ac:     	mov	x25, x0
1006ca9b0:     	ldr	x8, [x23]
1006ca9b4:     	add	x8, x8, #0x1
1006ca9b8:     	str	x8, [x23]
1006ca9bc:     	str	x23, [x0, #0x18]
1006ca9c0:     	mov	x0, x21
1006ca9c4:     	mov	w1, #0x2                ; =2
1006ca9c8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006ca9cc:     	str	x25, [x0, #0x18]
1006ca9d0:     	ldr	x8, [x19]
1006ca9d4:     	add	x8, x8, #0x1
1006ca9d8:     	str	x8, [x19]
1006ca9dc:     	str	x19, [x0, #0x20]
1006ca9e0:     	str	x0, [sp, #0x40]
1006ca9e4:     	add	x1, sp, #0x40
1006ca9e8:     	mov	x0, x21
1006ca9ec:     	bl	0x102489774 <_impl___main__$$$helper_function__unpack_list>
1006ca9f0:     	cbz	x0, 0x1006caa8c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x718>
1006ca9f4:     	mov	x25, x0
1006ca9f8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ca9fc:     	ldr	x26, [x8, #0xa90]
1006caa00:     	bl	0x1006cad68 <_module_var_accessor_backend$services$canvas_collaboration$host_ports$subprocess>
1006caa04:     	cbz	x0, 0x1006cad3c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x9c8>
1006caa08:     	mov	x1, x0
1006caa0c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006caa10:     	ldr	x2, [x8, #0xa98]
1006caa14:     	mov	x0, x21
1006caa18:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006caa1c:     	cbz	x0, 0x1006caacc <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x758>
1006caa20:     	mov	x27, x0
1006caa24:     	mov	w8, #0xf                ; =15
1006caa28:     	str	w8, [x22, #0x28]
1006caa2c:     	stp	x25, x26, [sp, #0x38]
1006caa30:     	str	x0, [sp, #0x48]
1006caa34:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006caa38:     	ldr	x4, [x8, #0xaa0]
1006caa3c:     	add	x2, sp, #0x38
1006caa40:     	add	x3, sp, #0x40
1006caa44:     	mov	x0, x21
1006caa48:     	mov	x1, x24
1006caa4c:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
1006caa50:     	mov	x26, x0
1006caa54:     	ldr	x8, [x24]
1006caa58:     	subs	x8, x8, #0x1
1006caa5c:     	str	x8, [x24]
1006caa60:     	b.eq	0x1006cab2c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x7b8>
1006caa64:     	ldr	x8, [x25]
1006caa68:     	subs	x8, x8, #0x1
1006caa6c:     	str	x8, [x25]
1006caa70:     	b.eq	0x1006cab4c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x7d8>
1006caa74:     	ldr	x8, [x27]
1006caa78:     	subs	x8, x8, #0x1
1006caa7c:     	str	x8, [x27]
1006caa80:     	b.eq	0x1006cab6c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x7f8>
1006caa84:     	cbnz	x26, 0x1006cab80 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x80c>
1006caa88:     	b	0x1006cac90 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x91c>
1006caa8c:     	ldr	q0, [x21, #0x60]
1006caa90:     	str	q0, [sp, #0x20]
1006caa94:     	ldr	x8, [x21, #0x70]
1006caa98:     	str	x8, [sp, #0x30]
1006caa9c:     	stp	xzr, xzr, [x21, #0x68]
1006caaa0:     	str	xzr, [x21, #0x60]
1006caaa4:     	ldr	x8, [x24]
1006caaa8:     	subs	x8, x8, #0x1
1006caaac:     	str	x8, [x24]
1006caab0:     	b.ne	0x1006caac4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x750>
1006caab4:     	ldr	x8, [x24, #0x8]
1006caab8:     	ldr	x8, [x8, #0x30]
1006caabc:     	mov	x0, x24
1006caac0:     	blr	x8
1006caac4:     	mov	w1, #0xf                ; =15
1006caac8:     	b	0x1006ca63c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x2c8>
1006caacc:     	ldr	q0, [x21, #0x60]
1006caad0:     	str	q0, [sp, #0x20]
1006caad4:     	ldr	x8, [x21, #0x70]
1006caad8:     	str	x8, [sp, #0x30]
1006caadc:     	stp	xzr, xzr, [x21, #0x68]
1006caae0:     	str	xzr, [x21, #0x60]
1006caae4:     	ldr	x8, [x24]
1006caae8:     	subs	x8, x8, #0x1
1006caaec:     	str	x8, [x24]
1006caaf0:     	b.ne	0x1006cab04 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x790>
1006caaf4:     	ldr	x8, [x24, #0x8]
1006caaf8:     	ldr	x8, [x8, #0x30]
1006caafc:     	mov	x0, x24
1006cab00:     	blr	x8
1006cab04:     	ldr	x8, [x25]
1006cab08:     	subs	x8, x8, #0x1
1006cab0c:     	str	x8, [x25]
1006cab10:     	b.ne	0x1006cab24 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x7b0>
1006cab14:     	ldr	x8, [x25, #0x8]
1006cab18:     	ldr	x8, [x8, #0x30]
1006cab1c:     	mov	x0, x25
1006cab20:     	blr	x8
1006cab24:     	mov	w1, #0x10               ; =16
1006cab28:     	b	0x1006ca63c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x2c8>
1006cab2c:     	ldr	x8, [x24, #0x8]
1006cab30:     	ldr	x8, [x8, #0x30]
1006cab34:     	mov	x0, x24
1006cab38:     	blr	x8
1006cab3c:     	ldr	x8, [x25]
1006cab40:     	subs	x8, x8, #0x1
1006cab44:     	str	x8, [x25]
1006cab48:     	b.ne	0x1006caa74 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x700>
1006cab4c:     	ldr	x8, [x25, #0x8]
1006cab50:     	ldr	x8, [x8, #0x30]
1006cab54:     	mov	x0, x25
1006cab58:     	blr	x8
1006cab5c:     	ldr	x8, [x27]
1006cab60:     	subs	x8, x8, #0x1
1006cab64:     	str	x8, [x27]
1006cab68:     	b.ne	0x1006caa84 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x710>
1006cab6c:     	ldr	x8, [x27, #0x8]
1006cab70:     	ldr	x8, [x8, #0x30]
1006cab74:     	mov	x0, x27
1006cab78:     	blr	x8
1006cab7c:     	cbz	x26, 0x1006cac90 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x91c>
1006cab80:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cab84:     	ldr	x2, [x8, #0xaa8]
1006cab88:     	mov	x0, x21
1006cab8c:     	mov	x1, x26
1006cab90:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006cab94:     	mov	x24, x0
1006cab98:     	ldr	x8, [x26]
1006cab9c:     	subs	x8, x8, #0x1
1006caba0:     	str	x8, [x26]
1006caba4:     	b.ne	0x1006cabb8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x844>
1006caba8:     	ldr	x8, [x26, #0x8]
1006cabac:     	ldr	x8, [x8, #0x30]
1006cabb0:     	mov	x0, x26
1006cabb4:     	blr	x8
1006cabb8:     	cbz	x24, 0x1006cac90 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x91c>
1006cabbc:     	mov	w8, #0xf                ; =15
1006cabc0:     	str	w8, [x22, #0x28]
1006cabc4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cabc8:     	add	x8, x8, #0xab0
1006cabcc:     	ldp	x9, x3, [x8]
1006cabd0:     	add	x2, x9, #0x18
1006cabd4:     	mov	x0, x21
1006cabd8:     	mov	x1, x24
1006cabdc:     	bl	0x10241b5fc <_CALL_FUNCTION_WITH_ARGS1_VECTORCALL>
1006cabe0:     	ldr	x8, [x24]
1006cabe4:     	subs	x8, x8, #0x1
1006cabe8:     	str	x8, [x24]
1006cabec:     	b.ne	0x1006cac08 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x894>
1006cabf0:     	ldr	x8, [x24, #0x8]
1006cabf4:     	ldr	x8, [x8, #0x30]
1006cabf8:     	mov	x25, x0
1006cabfc:     	mov	x0, x24
1006cac00:     	blr	x8
1006cac04:     	mov	x0, x25
1006cac08:     	cbz	x0, 0x1006cac90 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x91c>
1006cac0c:     	ldr	x8, [x21, #0x38]
1006cac10:     	ldr	x9, [x8, #0x8]
1006cac14:     	ldp	x21, x9, [x9, #0x28]
1006cac18:     	str	x9, [x8, #0x8]
1006cac1c:     	mov	w8, #-0x1               ; =-1
1006cac20:     	str	w8, [x21, #0x40]
1006cac24:     	ldr	x8, [x21, #0x10]
1006cac28:     	cbz	x8, 0x1006cac58 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x8e4>
1006cac2c:     	str	xzr, [x21, #0x10]
1006cac30:     	ldr	x9, [x8]
1006cac34:     	subs	x9, x9, #0x1
1006cac38:     	str	x9, [x8]
1006cac3c:     	b.ne	0x1006cac58 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x8e4>
1006cac40:     	ldr	x9, [x8, #0x8]
1006cac44:     	ldr	x9, [x9, #0x30]
1006cac48:     	mov	x22, x0
1006cac4c:     	mov	x0, x8
1006cac50:     	blr	x9
1006cac54:     	mov	x0, x22
1006cac58:     	ldr	x8, [x21]
1006cac5c:     	subs	x8, x8, #0x1
1006cac60:     	str	x8, [x21]
1006cac64:     	b.eq	0x1006cacb0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x93c>
1006cac68:     	str	xzr, [x21, #0x88]
1006cac6c:     	ldr	x8, [x23]
1006cac70:     	subs	x8, x8, #0x1
1006cac74:     	str	x8, [x23]
1006cac78:     	b.eq	0x1006cacdc <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x968>
1006cac7c:     	ldr	x8, [x20]
1006cac80:     	subs	x8, x8, #0x1
1006cac84:     	str	x8, [x20]
1006cac88:     	b.ne	0x1006ca81c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x4a8>
1006cac8c:     	b	0x1006cad04 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x990>
1006cac90:     	ldr	q0, [x21, #0x60]
1006cac94:     	str	q0, [sp, #0x20]
1006cac98:     	ldr	x8, [x21, #0x70]
1006cac9c:     	str	x8, [sp, #0x30]
1006caca0:     	stp	xzr, xzr, [x21, #0x68]
1006caca4:     	str	xzr, [x21, #0x60]
1006caca8:     	mov	w1, #0xf                ; =15
1006cacac:     	b	0x1006ca63c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x2c8>
1006cacb0:     	ldr	x8, [x21, #0x8]
1006cacb4:     	ldr	x8, [x8, #0x30]
1006cacb8:     	mov	x22, x0
1006cacbc:     	mov	x0, x21
1006cacc0:     	blr	x8
1006cacc4:     	mov	x0, x22
1006cacc8:     	str	xzr, [x21, #0x88]
1006caccc:     	ldr	x8, [x23]
1006cacd0:     	subs	x8, x8, #0x1
1006cacd4:     	str	x8, [x23]
1006cacd8:     	b.ne	0x1006cac7c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x908>
1006cacdc:     	ldr	x8, [x23, #0x8]
1006cace0:     	ldr	x8, [x8, #0x30]
1006cace4:     	mov	x21, x0
1006cace8:     	mov	x0, x23
1006cacec:     	blr	x8
1006cacf0:     	mov	x0, x21
1006cacf4:     	ldr	x8, [x20]
1006cacf8:     	subs	x8, x8, #0x1
1006cacfc:     	str	x8, [x20]
1006cad00:     	b.ne	0x1006ca81c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x4a8>
1006cad04:     	ldr	x8, [x20, #0x8]
1006cad08:     	ldr	x8, [x8, #0x30]
1006cad0c:     	mov	x21, x0
1006cad10:     	mov	x0, x20
1006cad14:     	blr	x8
1006cad18:     	mov	x0, x21
1006cad1c:     	b	0x1006ca81c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x4a8>
1006cad20:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cad24:     	ldr	x2, [x8, #0xa80]
1006cad28:     	add	x1, sp, #0x20
1006cad2c:     	mov	x0, x21
1006cad30:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006cad34:     	mov	w1, #0xf                ; =15
1006cad38:     	b	0x1006ca63c <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x2c8>
1006cad3c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cad40:     	ldr	x2, [x8, #0xa80]
1006cad44:     	add	x1, sp, #0x20
1006cad48:     	mov	x0, x21
1006cad4c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006cad50:     	ldr	x8, [x24]
1006cad54:     	subs	x8, x8, #0x1
1006cad58:     	str	x8, [x24]
1006cad5c:     	b.ne	0x1006cab04 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x790>
1006cad60:     	b	0x1006caaf4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__1_system_output+0x780>
1006cad64:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001006cae8c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range>:
1006cae8c:     	sub	sp, sp, #0x160
1006cae90:     	stp	x28, x27, [sp, #0x100]
1006cae94:     	stp	x26, x25, [sp, #0x110]
1006cae98:     	stp	x24, x23, [sp, #0x120]
1006cae9c:     	stp	x22, x21, [sp, #0x130]
1006caea0:     	stp	x20, x19, [sp, #0x140]
1006caea4:     	stp	x29, x30, [sp, #0x150]
1006caea8:     	add	x29, sp, #0x150
1006caeac:     	mov	x19, x0
1006caeb0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006caeb4:     	ldr	x8, [x8, #0x10]
1006caeb8:     	ldr	x8, [x8]
1006caebc:     	stur	x8, [x29, #-0x60]
1006caec0:     	stp	xzr, xzr, [sp, #0x90]
1006caec4:     	str	xzr, [sp, #0xa0]
1006caec8:     	adrp	x26, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006caecc:     	ldr	x20, [x26, #0xa00]
1006caed0:     	adrp	x27, 0x1025d1000 <_global_constants+0x88>
1006caed4:     	cbz	x20, 0x1006caf14 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x88>
1006caed8:     	ldr	x8, [x20]
1006caedc:     	cmp	x8, #0x2
1006caee0:     	b.lt	0x1006caef0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x64>
1006caee4:     	sub	x8, x8, #0x1
1006caee8:     	str	x8, [x20]
1006caeec:     	b	0x1006caf14 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x88>
1006caef0:     	ldr	x9, [x20, #0x10]
1006caef4:     	cbz	x9, 0x1006caf38 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xac>
1006caef8:     	subs	x8, x8, #0x1
1006caefc:     	str	x8, [x20]
1006caf00:     	b.ne	0x1006caf14 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x88>
1006caf04:     	ldr	x8, [x20, #0x8]
1006caf08:     	ldr	x8, [x8, #0x30]
1006caf0c:     	mov	x0, x20
1006caf10:     	blr	x8
1006caf14:     	adrp	x21, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006caf18:     	add	x21, x21, #0x9d8
1006caf1c:     	ldr	x1, [x21]
1006caf20:     	ldr	x2, [x27, #0x9a0]
1006caf24:     	mov	x0, x19
1006caf28:     	mov	w3, #0x28               ; =40
1006caf2c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006caf30:     	mov	x20, x0
1006caf34:     	str	x0, [x21, #0x28]
1006caf38:     	ldr	x9, [x19, #0x38]
1006caf3c:     	add	x10, x20, #0x58
1006caf40:     	ldr	x8, [x9, #0x8]
1006caf44:     	str	x8, [x20, #0x88]
1006caf48:     	str	x10, [x9, #0x8]
1006caf4c:     	cbz	x8, 0x1006caf98 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x10c>
1006caf50:     	ldrb	w9, [x8, #0x45]
1006caf54:     	cmp	w9, #0x1
1006caf58:     	b.eq	0x1006caf78 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xec>
1006caf5c:     	ldr	x9, [x8, #0x38]
1006caf60:     	ldr	x10, [x8, #0x20]
1006caf64:     	ldrsw	x11, [x10, #0xa8]
1006caf68:     	add	x10, x10, x11, lsl #1
1006caf6c:     	add	x10, x10, #0xb8
1006caf70:     	cmp	x9, x10
1006caf74:     	b.lo	0x1006caf98 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x10c>
1006caf78:     	ldr	x9, [x20, #0x80]
1006caf7c:     	cbz	x9, 0x1006caf98 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x10c>
1006caf80:     	ldr	x8, [x8, #0x28]
1006caf84:     	str	x8, [x9, #0x10]
1006caf88:     	cbz	x8, 0x1006caf98 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x10c>
1006caf8c:     	ldr	x9, [x8]
1006caf90:     	add	x9, x9, #0x1
1006caf94:     	str	x9, [x8]
1006caf98:     	str	wzr, [x20, #0x40]
1006caf9c:     	ldr	x8, [x20]
1006cafa0:     	add	x8, x8, #0x1
1006cafa4:     	str	x8, [x20]
1006cafa8:     	adrp	x21, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cafac:     	ldr	x1, [x21, #0xac0]
1006cafb0:     	mov	x0, x19
1006cafb4:     	bl	0x10256c80c <_OS_PATH_FILE_EXISTS>
1006cafb8:     	cbz	x0, 0x1006cb024 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x198>
1006cafbc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cafc0:     	ldr	x8, [x8, #0x3a0]
1006cafc4:     	cmp	x0, x8
1006cafc8:     	b.eq	0x1006cb110 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x284>
1006cafcc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cafd0:     	ldr	x8, [x8, #0x380]
1006cafd4:     	mov	w22, #0x1               ; =1
1006cafd8:     	cmp	x0, x8
1006cafdc:     	b.eq	0x1006cb114 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x288>
1006cafe0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cafe4:     	ldr	x8, [x8, #0x388]
1006cafe8:     	cmp	x0, x8
1006cafec:     	b.eq	0x1006cb114 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x288>
1006caff0:     	ldr	x8, [x0, #0x8]
1006caff4:     	ldr	x9, [x8, #0x60]
1006caff8:     	cbz	x9, 0x1006cb078 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x1ec>
1006caffc:     	ldr	x9, [x9, #0x48]
1006cb000:     	cbz	x9, 0x1006cb078 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x1ec>
1006cb004:     	mov	x23, x0
1006cb008:     	blr	x9
1006cb00c:     	sxtw	x8, w0
1006cb010:     	cmp	x8, #0x0
1006cb014:     	b.le	0x1006cb09c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x210>
1006cb018:     	mov	w22, #0x0               ; =0
1006cb01c:     	mov	x0, x23
1006cb020:     	b	0x1006cb114 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x288>
1006cb024:     	mov	x21, #0x0               ; =0
1006cb028:     	ldr	q0, [x19, #0x60]
1006cb02c:     	str	q0, [sp, #0x90]
1006cb030:     	ldr	x22, [x19, #0x70]
1006cb034:     	str	x22, [sp, #0xa0]
1006cb038:     	stp	xzr, xzr, [x19, #0x68]
1006cb03c:     	str	xzr, [x19, #0x60]
1006cb040:     	mov	w1, #0x1b               ; =27
1006cb044:     	cbz	x22, 0x1006cb8b0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xa24>
1006cb048:     	ldr	x8, [x22, #0x18]
1006cb04c:     	cmp	x8, x20
1006cb050:     	b.eq	0x1006cb8ec <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xa60>
1006cb054:     	mov	x0, x20
1006cb058:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006cb05c:     	str	x22, [x0, #0x10]
1006cb060:     	ldr	x8, [x22]
1006cb064:     	add	x8, x8, #0x1
1006cb068:     	str	x8, [x22]
1006cb06c:     	ldr	x8, [sp, #0xa0]
1006cb070:     	cbnz	x8, 0x1006cb8c0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xa34>
1006cb074:     	b	0x1006cb8e8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xa5c>
1006cb078:     	ldr	x9, [x8, #0x70]
1006cb07c:     	cbz	x9, 0x1006cb0e8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x25c>
1006cb080:     	ldr	x9, [x9]
1006cb084:     	cbz	x9, 0x1006cb0e8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x25c>
1006cb088:     	mov	x23, x0
1006cb08c:     	blr	x9
1006cb090:     	mov	x8, x0
1006cb094:     	cmp	x0, #0x0
1006cb098:     	b.gt	0x1006cb018 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x18c>
1006cb09c:     	mov	x0, x23
1006cb0a0:     	cbz	x8, 0x1006cb114 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x288>
1006cb0a4:     	ldr	q0, [x19, #0x60]
1006cb0a8:     	str	q0, [sp, #0x90]
1006cb0ac:     	ldr	x22, [x19, #0x70]
1006cb0b0:     	str	x22, [sp, #0xa0]
1006cb0b4:     	stp	xzr, xzr, [x19, #0x68]
1006cb0b8:     	str	xzr, [x19, #0x60]
1006cb0bc:     	ldr	x8, [x0]
1006cb0c0:     	subs	x8, x8, #0x1
1006cb0c4:     	str	x8, [x0]
1006cb0c8:     	b.ne	0x1006cb0d8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x24c>
1006cb0cc:     	ldr	x8, [x0, #0x8]
1006cb0d0:     	ldr	x8, [x8, #0x30]
1006cb0d4:     	blr	x8
1006cb0d8:     	mov	x21, #0x0               ; =0
1006cb0dc:     	mov	w1, #0x1b               ; =27
1006cb0e0:     	cbnz	x22, 0x1006cb048 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x1bc>
1006cb0e4:     	b	0x1006cb8b0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xa24>
1006cb0e8:     	ldr	x8, [x8, #0x68]
1006cb0ec:     	cbz	x8, 0x1006cb110 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x284>
1006cb0f0:     	ldr	x8, [x8]
1006cb0f4:     	cbz	x8, 0x1006cb110 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x284>
1006cb0f8:     	mov	x23, x0
1006cb0fc:     	blr	x8
1006cb100:     	mov	x8, x0
1006cb104:     	cmp	x0, #0x0
1006cb108:     	b.gt	0x1006cb018 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x18c>
1006cb10c:     	b	0x1006cb09c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x210>
1006cb110:     	mov	w22, #0x0               ; =0
1006cb114:     	ldr	x8, [x0]
1006cb118:     	subs	x8, x8, #0x1
1006cb11c:     	str	x8, [x0]
1006cb120:     	b.eq	0x1006cb150 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x2c4>
1006cb124:     	tbz	w22, #0x0, 0x1006cb160 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x2d4>
1006cb128:     	mov	x21, #0x0               ; =0
1006cb12c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cb130:     	ldr	x23, [x8, #0xad0]
1006cb134:     	ldr	x8, [x23, #0x8]
1006cb138:     	ldr	x8, [x8, #0xd8]
1006cb13c:     	cbz	x8, 0x1006cb394 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x508>
1006cb140:     	mov	x0, x23
1006cb144:     	blr	x8
1006cb148:     	mov	x22, x0
1006cb14c:     	b	0x1006cb444 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x5b8>
1006cb150:     	ldr	x8, [x0, #0x8]
1006cb154:     	ldr	x8, [x8, #0x30]
1006cb158:     	blr	x8
1006cb15c:     	tbnz	w22, #0x0, 0x1006cb128 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x29c>
1006cb160:     	ldr	x1, [x21, #0xac0]
1006cb164:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006cb168:     	add	x25, x25, #0xf78
1006cb16c:     	ldr	x4, [x25, #0x2e0]
1006cb170:     	str	xzr, [sp]
1006cb174:     	mov	x0, x19
1006cb178:     	mov	x2, #0x0                ; =0
1006cb17c:     	mov	x3, #0x0                ; =0
1006cb180:     	mov	x5, #0x0                ; =0
1006cb184:     	mov	x6, #0x0                ; =0
1006cb188:     	mov	x7, #0x0                ; =0
1006cb18c:     	bl	0x10240c868 <_BUILTIN_OPEN>
1006cb190:     	cbz	x0, 0x1006cb594 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x708>
1006cb194:     	mov	x23, x0
1006cb198:     	ldr	x2, [x25, #0xb0]
1006cb19c:     	mov	x0, x19
1006cb1a0:     	mov	x1, x23
1006cb1a4:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006cb1a8:     	mov	x22, x0
1006cb1ac:     	cbz	x0, 0x1006cb5c4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x738>
1006cb1b0:     	mov	w8, #0x1c               ; =28
1006cb1b4:     	str	w8, [x20, #0x28]
1006cb1b8:     	mov	x0, x19
1006cb1bc:     	mov	x1, x22
1006cb1c0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006cb1c4:     	mov	x21, x0
1006cb1c8:     	ldr	x8, [x22]
1006cb1cc:     	subs	x8, x8, #0x1
1006cb1d0:     	str	x8, [x22]
1006cb1d4:     	b.ne	0x1006cb1e8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x35c>
1006cb1d8:     	ldr	x8, [x22, #0x8]
1006cb1dc:     	ldr	x8, [x8, #0x30]
1006cb1e0:     	mov	x0, x22
1006cb1e4:     	blr	x8
1006cb1e8:     	cbz	x21, 0x1006cb5cc <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x740>
1006cb1ec:     	ldr	x2, [x25, #0xb8]
1006cb1f0:     	mov	x0, x19
1006cb1f4:     	mov	x1, x23
1006cb1f8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006cb1fc:     	mov	x22, x0
1006cb200:     	cbz	x0, 0x1006cb5d0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x744>
1006cb204:     	ldr	x8, [x21]
1006cb208:     	add	x8, x8, #0x1
1006cb20c:     	str	x8, [x21]
1006cb210:     	mov	w8, #0x1d               ; =29
1006cb214:     	str	w8, [x20, #0x28]
1006cb218:     	ldr	x2, [x25, #0x190]
1006cb21c:     	mov	x0, x19
1006cb220:     	mov	x1, x21
1006cb224:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006cb228:     	cbz	x0, 0x1006cb5f4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x768>
1006cb22c:     	mov	x24, x0
1006cb230:     	ldr	x2, [x25, #0x348]
1006cb234:     	mov	x0, x19
1006cb238:     	mov	x1, x24
1006cb23c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006cb240:     	mov	x25, x0
1006cb244:     	ldr	x8, [x24]
1006cb248:     	subs	x8, x8, #0x1
1006cb24c:     	str	x8, [x24]
1006cb250:     	b.ne	0x1006cb264 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x3d8>
1006cb254:     	ldr	x8, [x24, #0x8]
1006cb258:     	ldr	x8, [x8, #0x30]
1006cb25c:     	mov	x0, x24
1006cb260:     	blr	x8
1006cb264:     	cbz	x25, 0x1006cb5f4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x768>
1006cb268:     	mov	w8, #0x1d               ; =29
1006cb26c:     	str	w8, [x20, #0x28]
1006cb270:     	mov	x0, x19
1006cb274:     	mov	x1, x25
1006cb278:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006cb27c:     	mov	x24, x0
1006cb280:     	ldr	x8, [x25]
1006cb284:     	subs	x8, x8, #0x1
1006cb288:     	str	x8, [x25]
1006cb28c:     	b.ne	0x1006cb2a0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x414>
1006cb290:     	ldr	x8, [x25, #0x8]
1006cb294:     	ldr	x8, [x8, #0x30]
1006cb298:     	mov	x0, x25
1006cb29c:     	blr	x8
1006cb2a0:     	cbz	x24, 0x1006cb5f4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x768>
1006cb2a4:     	mov	w8, #0x1d               ; =29
1006cb2a8:     	str	w8, [x20, #0x28]
1006cb2ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cb2b0:     	ldr	x8, [x8, #0x238]
1006cb2b4:     	stp	x8, x24, [x29, #-0x80]
1006cb2b8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cb2bc:     	ldr	x1, [x1, #0x240]
1006cb2c0:     	sub	x2, x29, #0x80
1006cb2c4:     	mov	x0, x19
1006cb2c8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006cb2cc:     	mov	x25, x0
1006cb2d0:     	ldr	x8, [x24]
1006cb2d4:     	subs	x8, x8, #0x1
1006cb2d8:     	str	x8, [x24]
1006cb2dc:     	b.ne	0x1006cb2f0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x464>
1006cb2e0:     	ldr	x8, [x24, #0x8]
1006cb2e4:     	ldr	x8, [x8, #0x30]
1006cb2e8:     	mov	x0, x24
1006cb2ec:     	blr	x8
1006cb2f0:     	cbz	x25, 0x1006cb5f4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x768>
1006cb2f4:     	mov	x0, x25
1006cb2f8:     	bl	0x102592d84 <dyld_stub_binder+0x102592d84>
1006cb2fc:     	ldr	x8, [x25]
1006cb300:     	subs	x8, x8, #0x1
1006cb304:     	str	x8, [x25]
1006cb308:     	b.ne	0x1006cb324 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x498>
1006cb30c:     	ldr	x8, [x25, #0x8]
1006cb310:     	ldr	x8, [x8, #0x30]
1006cb314:     	mov	x24, x0
1006cb318:     	mov	x0, x25
1006cb31c:     	blr	x8
1006cb320:     	mov	x0, x24
1006cb324:     	cbz	x0, 0x1006cb5f4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x768>
1006cb328:     	mov	x24, x0
1006cb32c:     	mov	w8, #0x1c               ; =28
1006cb330:     	str	w8, [x20, #0x28]
1006cb334:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cb338:     	ldr	x2, [x8, #0xac8]
1006cb33c:     	mov	x0, x19
1006cb340:     	mov	x1, x22
1006cb344:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006cb348:     	cbz	x0, 0x1006cbbdc <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xd50>
1006cb34c:     	ldr	x8, [x0]
1006cb350:     	subs	x8, x8, #0x1
1006cb354:     	str	x8, [x0]
1006cb358:     	b.eq	0x1006cbbfc <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xd70>
1006cb35c:     	ldr	x8, [x23]
1006cb360:     	subs	x8, x8, #0x1
1006cb364:     	str	x8, [x23]
1006cb368:     	b.eq	0x1006cbc18 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xd8c>
1006cb36c:     	ldr	x8, [x21]
1006cb370:     	subs	x8, x8, #0x1
1006cb374:     	str	x8, [x21]
1006cb378:     	b.eq	0x1006cbc38 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xdac>
1006cb37c:     	ldr	x8, [x22]
1006cb380:     	subs	x8, x8, #0x1
1006cb384:     	str	x8, [x22]
1006cb388:     	b.eq	0x1006cbc58 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xdcc>
1006cb38c:     	mov	x0, x24
1006cb390:     	b	0x1006cb4ac <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x620>
1006cb394:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cb398:     	ldr	x24, [x24, #0x288]
1006cb39c:     	ldr	x8, [x24, #0xa8]
1006cb3a0:     	lsr	x9, x8, #10
1006cb3a4:     	and	x9, x9, #0x10
1006cb3a8:     	and	x8, x8, #0x10
1006cb3ac:     	add	x22, x9, x8
1006cb3b0:     	ldr	x8, [x24, #0x20]
1006cb3b4:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
1006cb3b8:     	add	x9, x9, #0x308
1006cb3bc:     	ldr	x9, [x9]
1006cb3c0:     	add	x1, x22, x8
1006cb3c4:     	mov	x0, #0x0                ; =0
1006cb3c8:     	blr	x9
1006cb3cc:     	add	x22, x0, x22
1006cb3d0:     	stp	xzr, xzr, [x0]
1006cb3d4:     	mov	x0, x22
1006cb3d8:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
1006cb3dc:     	str	x24, [x22, #0x8]
1006cb3e0:     	ldrb	w8, [x24, #0xa9]
1006cb3e4:     	tbz	w8, #0x1, 0x1006cb3f4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x568>
1006cb3e8:     	ldr	x8, [x24]
1006cb3ec:     	add	x8, x8, #0x1
1006cb3f0:     	str	x8, [x24]
1006cb3f4:     	mov	w8, #0x1                ; =1
1006cb3f8:     	str	x8, [x22]
1006cb3fc:     	str	xzr, [x22, #0x10]
1006cb400:     	ldr	x8, [x23]
1006cb404:     	add	x8, x8, #0x1
1006cb408:     	str	x8, [x23]
1006cb40c:     	str	x23, [x22, #0x18]
1006cb410:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cb414:     	ldr	x8, [x8, #0x358]
1006cb418:     	sub	x9, x22, #0x10
1006cb41c:     	ldr	x8, [x8, #0x270]
1006cb420:     	ldr	x8, [x8, #0x10]
1006cb424:     	ldr	x8, [x8, #0x2e8]
1006cb428:     	ldr	x10, [x8, #0x8]
1006cb42c:     	str	x9, [x10]
1006cb430:     	ldur	x11, [x22, #-0x8]
1006cb434:     	and	x11, x11, #0x3
1006cb438:     	orr	x10, x11, x10
1006cb43c:     	stp	x8, x10, [x22, #-0x10]
1006cb440:     	str	x9, [x8, #0x8]
1006cb444:     	mov	x0, x22
1006cb448:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
1006cb44c:     	stur	x0, [x29, #-0xa0]
1006cb450:     	ldr	x1, [x27, #0x9a0]
1006cb454:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cb458:     	add	x8, x8, #0x9b8
1006cb45c:     	ldp	x2, x3, [x8, #0x140]
1006cb460:     	ldr	x4, [x8]
1006cb464:     	adrp	x0, 0x1006cc000 <_RELEASE_ERROR_OCCURRED_STATE+0x5c>
1006cb468:     	add	x0, x0, #0x10c
1006cb46c:     	sub	x5, x29, #0xa0
1006cb470:     	mov	w6, #0x1                ; =1
1006cb474:     	mov	w7, #0x478              ; =1144
1006cb478:     	bl	0x102405f44 <_Nuitka_Generator_New>
1006cb47c:     	mov	x23, x0
1006cb480:     	ldr	x8, [x22]
1006cb484:     	subs	x8, x8, #0x1
1006cb488:     	str	x8, [x22]
1006cb48c:     	b.eq	0x1006cb52c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x6a0>
1006cb490:     	mov	x0, x23
1006cb494:     	bl	0x102592d84 <dyld_stub_binder+0x102592d84>
1006cb498:     	ldr	x8, [x23]
1006cb49c:     	subs	x8, x8, #0x1
1006cb4a0:     	str	x8, [x23]
1006cb4a4:     	b.eq	0x1006cb554 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x6c8>
1006cb4a8:     	cbz	x0, 0x1006cb570 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x6e4>
1006cb4ac:     	ldr	x8, [x19, #0x38]
1006cb4b0:     	ldr	x9, [x8, #0x8]
1006cb4b4:     	ldp	x19, x9, [x9, #0x28]
1006cb4b8:     	str	x9, [x8, #0x8]
1006cb4bc:     	mov	w8, #-0x1               ; =-1
1006cb4c0:     	str	w8, [x19, #0x40]
1006cb4c4:     	ldr	x8, [x19, #0x10]
1006cb4c8:     	cbz	x8, 0x1006cb4f8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x66c>
1006cb4cc:     	str	xzr, [x19, #0x10]
1006cb4d0:     	ldr	x9, [x8]
1006cb4d4:     	subs	x9, x9, #0x1
1006cb4d8:     	str	x9, [x8]
1006cb4dc:     	b.ne	0x1006cb4f8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x66c>
1006cb4e0:     	ldr	x9, [x8, #0x8]
1006cb4e4:     	ldr	x9, [x9, #0x30]
1006cb4e8:     	mov	x20, x0
1006cb4ec:     	mov	x0, x8
1006cb4f0:     	blr	x9
1006cb4f4:     	mov	x0, x20
1006cb4f8:     	ldr	x8, [x19]
1006cb4fc:     	subs	x8, x8, #0x1
1006cb500:     	str	x8, [x19]
1006cb504:     	b.ne	0x1006cb520 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x694>
1006cb508:     	ldr	x8, [x19, #0x8]
1006cb50c:     	ldr	x8, [x8, #0x30]
1006cb510:     	mov	x20, x0
1006cb514:     	mov	x0, x19
1006cb518:     	blr	x8
1006cb51c:     	mov	x0, x20
1006cb520:     	str	xzr, [x19, #0x88]
1006cb524:     	cbnz	x21, 0x1006cba38 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xbac>
1006cb528:     	b	0x1006cba60 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xbd4>
1006cb52c:     	ldr	x8, [x22, #0x8]
1006cb530:     	ldr	x8, [x8, #0x30]
1006cb534:     	mov	x0, x22
1006cb538:     	blr	x8
1006cb53c:     	mov	x0, x23
1006cb540:     	bl	0x102592d84 <dyld_stub_binder+0x102592d84>
1006cb544:     	ldr	x8, [x23]
1006cb548:     	subs	x8, x8, #0x1
1006cb54c:     	str	x8, [x23]
1006cb550:     	b.ne	0x1006cb4a8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x61c>
1006cb554:     	ldr	x8, [x23, #0x8]
1006cb558:     	ldr	x8, [x8, #0x30]
1006cb55c:     	mov	x22, x0
1006cb560:     	mov	x0, x23
1006cb564:     	blr	x8
1006cb568:     	mov	x0, x22
1006cb56c:     	cbnz	x22, 0x1006cb4ac <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x620>
1006cb570:     	ldr	q0, [x19, #0x60]
1006cb574:     	str	q0, [sp, #0x90]
1006cb578:     	ldr	x22, [x19, #0x70]
1006cb57c:     	str	x22, [sp, #0xa0]
1006cb580:     	stp	xzr, xzr, [x19, #0x68]
1006cb584:     	str	xzr, [x19, #0x60]
1006cb588:     	mov	w1, #0x1f               ; =31
1006cb58c:     	cbnz	x22, 0x1006cb048 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x1bc>
1006cb590:     	b	0x1006cb8b0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xa24>
1006cb594:     	mov	x24, #0x0               ; =0
1006cb598:     	ldr	q0, [x19, #0x60]
1006cb59c:     	str	q0, [sp, #0x90]
1006cb5a0:     	ldr	x8, [x19, #0x70]
1006cb5a4:     	str	x8, [sp, #0xa0]
1006cb5a8:     	stp	xzr, xzr, [x19, #0x68]
1006cb5ac:     	str	xzr, [x19, #0x60]
1006cb5b0:     	str	x8, [sp, #0x60]
1006cb5b4:     	ldr	q0, [sp, #0x90]
1006cb5b8:     	str	q0, [sp, #0x50]
1006cb5bc:     	mov	w1, #0x1c               ; =28
1006cb5c0:     	b	0x1006cb898 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xa0c>
1006cb5c4:     	mov	x21, #0x0               ; =0
1006cb5c8:     	b	0x1006cb5d0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x744>
1006cb5cc:     	mov	x22, #0x0               ; =0
1006cb5d0:     	mov	x24, #0x0               ; =0
1006cb5d4:     	ldr	q0, [x19, #0x60]
1006cb5d8:     	str	q0, [sp, #0x90]
1006cb5dc:     	ldr	x8, [x19, #0x70]
1006cb5e0:     	str	x8, [sp, #0xa0]
1006cb5e4:     	stp	xzr, xzr, [x19, #0x68]
1006cb5e8:     	str	xzr, [x19, #0x60]
1006cb5ec:     	mov	w1, #0x1c               ; =28
1006cb5f0:     	b	0x1006cb800 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x974>
1006cb5f4:     	ldr	q0, [x19, #0x60]
1006cb5f8:     	str	q0, [sp, #0x90]
1006cb5fc:     	ldr	x8, [x19, #0x70]
1006cb600:     	str	x8, [sp, #0xa0]
1006cb604:     	stp	xzr, xzr, [x19, #0x68]
1006cb608:     	str	xzr, [x19, #0x60]
1006cb60c:     	ldr	q0, [sp, #0x90]
1006cb610:     	stur	q0, [x29, #-0x80]
1006cb614:     	stur	x8, [x29, #-0x70]
1006cb618:     	stp	xzr, xzr, [sp, #0x98]
1006cb61c:     	str	xzr, [sp, #0x90]
1006cb620:     	ldr	x28, [x19, #0x140]
1006cb624:     	cbz	x28, 0x1006cb634 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x7a8>
1006cb628:     	ldr	x8, [x28]
1006cb62c:     	add	x8, x8, #0x1
1006cb630:     	str	x8, [x28]
1006cb634:     	ldur	x24, [x29, #-0x70]
1006cb638:     	mov	x0, x20
1006cb63c:     	mov	w1, #0x1d               ; =29
1006cb640:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006cb644:     	cbz	x24, 0x1006cb658 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x7cc>
1006cb648:     	str	x24, [x0, #0x10]
1006cb64c:     	ldr	x8, [x24]
1006cb650:     	add	x8, x8, #0x1
1006cb654:     	str	x8, [x24]
1006cb658:     	ldur	x8, [x29, #-0x70]
1006cb65c:     	cbz	x8, 0x1006cb688 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x7fc>
1006cb660:     	ldr	x9, [x8]
1006cb664:     	subs	x9, x9, #0x1
1006cb668:     	str	x9, [x8]
1006cb66c:     	b.ne	0x1006cb688 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x7fc>
1006cb670:     	ldr	x9, [x8, #0x8]
1006cb674:     	ldr	x9, [x9, #0x30]
1006cb678:     	mov	x24, x0
1006cb67c:     	mov	x0, x8
1006cb680:     	blr	x9
1006cb684:     	mov	x0, x24
1006cb688:     	stur	x0, [x29, #-0x70]
1006cb68c:     	sub	x1, x29, #0x80
1006cb690:     	mov	x0, x19
1006cb694:     	bl	0x1006cbd40 <_PUBLISH_CURRENT_EXCEPTION>
1006cb698:     	ldr	x8, [x19, #0x140]
1006cb69c:     	ldr	x1, [x8, #0x8]
1006cb6a0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cb6a4:     	ldr	x8, [x8, #0xc0]
1006cb6a8:     	ldr	x2, [x8]
1006cb6ac:     	mov	x0, x19
1006cb6b0:     	bl	0x1006cbe80 <_EXCEPTION_MATCH_BOOL>
1006cb6b4:     	mov	x24, x0
1006cb6b8:     	cbz	w0, 0x1006cb758 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x8cc>
1006cb6bc:     	ldr	x8, [x19, #0x140]
1006cb6c0:     	ldr	x9, [x8, #0x8]
1006cb6c4:     	ldr	x10, [x8, #0x28]
1006cb6c8:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cb6cc:     	ldr	x11, [x11, #0x388]
1006cb6d0:     	cmp	x10, #0x0
1006cb6d4:     	csel	x10, x11, x10, eq
1006cb6d8:     	mov	w11, #0x1c              ; =28
1006cb6dc:     	str	w11, [x20, #0x28]
1006cb6e0:     	stp	x9, x8, [x29, #-0xa0]
1006cb6e4:     	stur	x10, [x29, #-0x90]
1006cb6e8:     	sub	x2, x29, #0xa0
1006cb6ec:     	mov	x0, x19
1006cb6f0:     	mov	x1, x22
1006cb6f4:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006cb6f8:     	cbz	x0, 0x1006cb738 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x8ac>
1006cb6fc:     	mov	x25, x0
1006cb700:     	bl	0x1006cbc80 <_CHECK_IF_TRUE>
1006cb704:     	ldr	x8, [x25]
1006cb708:     	subs	x8, x8, #0x1
1006cb70c:     	str	x8, [x25]
1006cb710:     	b.ne	0x1006cb72c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x8a0>
1006cb714:     	ldr	x8, [x25, #0x8]
1006cb718:     	ldr	x8, [x8, #0x30]
1006cb71c:     	str	w0, [sp, #0x2c]
1006cb720:     	mov	x0, x25
1006cb724:     	blr	x8
1006cb728:     	ldr	w0, [sp, #0x2c]
1006cb72c:     	cbz	w0, 0x1006cb758 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x8cc>
1006cb730:     	cmn	w0, #0x1
1006cb734:     	b.ne	0x1006cbb04 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xc78>
1006cb738:     	ldr	q0, [x19, #0x60]
1006cb73c:     	str	q0, [sp, #0x90]
1006cb740:     	ldr	x8, [x19, #0x70]
1006cb744:     	str	x8, [sp, #0xa0]
1006cb748:     	stp	xzr, xzr, [x19, #0x68]
1006cb74c:     	str	xzr, [x19, #0x60]
1006cb750:     	mov	w1, #0x1c               ; =28
1006cb754:     	b	0x1006cb788 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x8fc>
1006cb758:     	add	x1, sp, #0x90
1006cb75c:     	mov	x0, x19
1006cb760:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006cb764:     	tbz	w0, #0x0, 0x1006cbc6c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xde0>
1006cb768:     	mov	w1, #0x0                ; =0
1006cb76c:     	ldr	x8, [sp, #0xa0]
1006cb770:     	cbz	x8, 0x1006cb788 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x8fc>
1006cb774:     	ldr	x9, [x8, #0x18]
1006cb778:     	cmp	x9, x20
1006cb77c:     	b.ne	0x1006cb788 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x8fc>
1006cb780:     	ldr	w8, [x8, #0x24]
1006cb784:     	str	w8, [x20, #0x28]
1006cb788:     	ldr	q0, [sp, #0x90]
1006cb78c:     	stur	q0, [x29, #-0xa0]
1006cb790:     	ldr	x8, [sp, #0xa0]
1006cb794:     	stur	x8, [x29, #-0x90]
1006cb798:     	stp	xzr, xzr, [sp, #0x98]
1006cb79c:     	str	xzr, [sp, #0x90]
1006cb7a0:     	ldr	x0, [x19, #0x140]
1006cb7a4:     	str	x28, [x19, #0x140]
1006cb7a8:     	cbz	x0, 0x1006cb7d0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x944>
1006cb7ac:     	ldr	x8, [x0]
1006cb7b0:     	subs	x8, x8, #0x1
1006cb7b4:     	str	x8, [x0]
1006cb7b8:     	b.ne	0x1006cb7d0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x944>
1006cb7bc:     	ldr	x8, [x0, #0x8]
1006cb7c0:     	ldr	x8, [x8, #0x30]
1006cb7c4:     	mov	x25, x1
1006cb7c8:     	blr	x8
1006cb7cc:     	mov	x1, x25
1006cb7d0:     	ldur	q0, [x29, #-0xa0]
1006cb7d4:     	str	q0, [sp, #0x70]
1006cb7d8:     	ldur	x8, [x29, #-0x90]
1006cb7dc:     	str	x8, [sp, #0x80]
1006cb7e0:     	stp	xzr, xzr, [sp, #0x98]
1006cb7e4:     	str	xzr, [sp, #0x90]
1006cb7e8:     	cbz	w24, 0x1006cbab8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xc2c>
1006cb7ec:     	ldur	q0, [x29, #-0xa0]
1006cb7f0:     	str	q0, [sp, #0x90]
1006cb7f4:     	ldur	x8, [x29, #-0x90]
1006cb7f8:     	str	x8, [sp, #0xa0]
1006cb7fc:     	mov	x24, x21
1006cb800:     	ldr	q0, [sp, #0x90]
1006cb804:     	str	q0, [sp, #0x50]
1006cb808:     	ldr	x8, [sp, #0xa0]
1006cb80c:     	str	x8, [sp, #0x60]
1006cb810:     	stp	xzr, xzr, [sp, #0x98]
1006cb814:     	str	xzr, [sp, #0x90]
1006cb818:     	ldr	x8, [x23]
1006cb81c:     	subs	x8, x8, #0x1
1006cb820:     	str	x8, [x23]
1006cb824:     	b.ne	0x1006cb840 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x9b4>
1006cb828:     	ldr	x8, [x23, #0x8]
1006cb82c:     	ldr	x8, [x8, #0x30]
1006cb830:     	mov	x0, x23
1006cb834:     	mov	x23, x1
1006cb838:     	blr	x8
1006cb83c:     	mov	x1, x23
1006cb840:     	cbz	x21, 0x1006cb86c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x9e0>
1006cb844:     	ldr	x8, [x21]
1006cb848:     	subs	x8, x8, #0x1
1006cb84c:     	str	x8, [x21]
1006cb850:     	b.ne	0x1006cb86c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x9e0>
1006cb854:     	ldr	x8, [x21, #0x8]
1006cb858:     	ldr	x8, [x8, #0x30]
1006cb85c:     	mov	x0, x21
1006cb860:     	mov	x21, x1
1006cb864:     	blr	x8
1006cb868:     	mov	x1, x21
1006cb86c:     	cbz	x22, 0x1006cb898 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xa0c>
1006cb870:     	ldr	x8, [x22]
1006cb874:     	subs	x8, x8, #0x1
1006cb878:     	str	x8, [x22]
1006cb87c:     	b.ne	0x1006cb898 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xa0c>
1006cb880:     	ldr	x8, [x22, #0x8]
1006cb884:     	ldr	x8, [x8, #0x30]
1006cb888:     	mov	x0, x22
1006cb88c:     	mov	x21, x1
1006cb890:     	blr	x8
1006cb894:     	mov	x1, x21
1006cb898:     	ldr	q0, [sp, #0x50]
1006cb89c:     	str	q0, [sp, #0x90]
1006cb8a0:     	ldr	x22, [sp, #0x60]
1006cb8a4:     	str	x22, [sp, #0xa0]
1006cb8a8:     	mov	x21, x24
1006cb8ac:     	cbnz	x22, 0x1006cb048 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x1bc>
1006cb8b0:     	mov	x0, x20
1006cb8b4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006cb8b8:     	ldr	x8, [sp, #0xa0]
1006cb8bc:     	cbz	x8, 0x1006cb8e8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xa5c>
1006cb8c0:     	ldr	x9, [x8]
1006cb8c4:     	subs	x9, x9, #0x1
1006cb8c8:     	str	x9, [x8]
1006cb8cc:     	b.ne	0x1006cb8e8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xa5c>
1006cb8d0:     	ldr	x9, [x8, #0x8]
1006cb8d4:     	ldr	x9, [x9, #0x30]
1006cb8d8:     	mov	x22, x0
1006cb8dc:     	mov	x0, x8
1006cb8e0:     	blr	x9
1006cb8e4:     	mov	x0, x22
1006cb8e8:     	str	x0, [sp, #0xa0]
1006cb8ec:     	str	x21, [sp, #0x20]
1006cb8f0:     	movi.2d	v0, #0000000000000000
1006cb8f4:     	stp	q0, q0, [sp]
1006cb8f8:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
1006cb8fc:     	add	x1, x1, #0x2c2
1006cb900:     	mov	x0, x20
1006cb904:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006cb908:     	ldr	x0, [x26, #0xa00]
1006cb90c:     	cmp	x20, x0
1006cb910:     	b.ne	0x1006cb934 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xaa8>
1006cb914:     	ldr	x8, [x0]
1006cb918:     	subs	x8, x8, #0x1
1006cb91c:     	str	x8, [x0]
1006cb920:     	b.ne	0x1006cb930 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xaa4>
1006cb924:     	ldr	x8, [x0, #0x8]
1006cb928:     	ldr	x8, [x8, #0x30]
1006cb92c:     	blr	x8
1006cb930:     	str	xzr, [x26, #0xa00]
1006cb934:     	ldr	x8, [x19, #0x38]
1006cb938:     	ldr	x9, [x8, #0x8]
1006cb93c:     	ldp	x20, x9, [x9, #0x28]
1006cb940:     	str	x9, [x8, #0x8]
1006cb944:     	mov	w8, #-0x1               ; =-1
1006cb948:     	str	w8, [x20, #0x40]
1006cb94c:     	ldr	x0, [x20, #0x10]
1006cb950:     	cbz	x0, 0x1006cb968 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xadc>
1006cb954:     	str	xzr, [x20, #0x10]
1006cb958:     	ldr	x8, [x0]
1006cb95c:     	subs	x8, x8, #0x1
1006cb960:     	str	x8, [x0]
1006cb964:     	b.eq	0x1006cba98 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xc0c>
1006cb968:     	ldr	x8, [x20]
1006cb96c:     	subs	x8, x8, #0x1
1006cb970:     	str	x8, [x20]
1006cb974:     	b.ne	0x1006cb988 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xafc>
1006cb978:     	ldr	x8, [x20, #0x8]
1006cb97c:     	ldr	x8, [x8, #0x30]
1006cb980:     	mov	x0, x20
1006cb984:     	blr	x8
1006cb988:     	str	xzr, [x20, #0x88]
1006cb98c:     	ldr	q0, [sp, #0x90]
1006cb990:     	str	q0, [sp, #0x30]
1006cb994:     	ldr	x8, [sp, #0xa0]
1006cb998:     	str	x8, [sp, #0x40]
1006cb99c:     	stp	xzr, xzr, [sp, #0x90]
1006cb9a0:     	str	xzr, [sp, #0xa0]
1006cb9a4:     	cbz	x21, 0x1006cb9c8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xb3c>
1006cb9a8:     	ldr	x8, [x21]
1006cb9ac:     	subs	x8, x8, #0x1
1006cb9b0:     	str	x8, [x21]
1006cb9b4:     	b.ne	0x1006cb9c8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xb3c>
1006cb9b8:     	ldr	x8, [x21, #0x8]
1006cb9bc:     	ldr	x8, [x8, #0x30]
1006cb9c0:     	mov	x0, x21
1006cb9c4:     	blr	x8
1006cb9c8:     	ldr	q0, [sp, #0x30]
1006cb9cc:     	str	q0, [sp, #0x90]
1006cb9d0:     	ldr	x8, [sp, #0x40]
1006cb9d4:     	str	x8, [sp, #0xa0]
1006cb9d8:     	ldp	x0, x20, [x19, #0x60]
1006cb9dc:     	ldr	x21, [x19, #0x70]
1006cb9e0:     	ldr	q0, [sp, #0x90]
1006cb9e4:     	str	q0, [x19, #0x60]
1006cb9e8:     	str	x8, [x19, #0x70]
1006cb9ec:     	cbz	x0, 0x1006cba0c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xb80>
1006cb9f0:     	ldr	x8, [x0]
1006cb9f4:     	subs	x8, x8, #0x1
1006cb9f8:     	str	x8, [x0]
1006cb9fc:     	b.ne	0x1006cba0c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xb80>
1006cba00:     	ldr	x8, [x0, #0x8]
1006cba04:     	ldr	x8, [x8, #0x30]
1006cba08:     	blr	x8
1006cba0c:     	cbz	x20, 0x1006cba30 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xba4>
1006cba10:     	ldr	x8, [x20]
1006cba14:     	subs	x8, x8, #0x1
1006cba18:     	str	x8, [x20]
1006cba1c:     	b.ne	0x1006cba30 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xba4>
1006cba20:     	ldr	x8, [x20, #0x8]
1006cba24:     	ldr	x8, [x8, #0x30]
1006cba28:     	mov	x0, x20
1006cba2c:     	blr	x8
1006cba30:     	mov	x0, #0x0                ; =0
1006cba34:     	cbz	x21, 0x1006cba60 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xbd4>
1006cba38:     	ldr	x8, [x21]
1006cba3c:     	subs	x8, x8, #0x1
1006cba40:     	str	x8, [x21]
1006cba44:     	b.ne	0x1006cba60 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xbd4>
1006cba48:     	ldr	x8, [x21, #0x8]
1006cba4c:     	ldr	x8, [x8, #0x30]
1006cba50:     	mov	x19, x0
1006cba54:     	mov	x0, x21
1006cba58:     	blr	x8
1006cba5c:     	mov	x0, x19
1006cba60:     	ldur	x8, [x29, #-0x60]
1006cba64:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cba68:     	ldr	x9, [x9, #0x10]
1006cba6c:     	ldr	x9, [x9]
1006cba70:     	cmp	x9, x8
1006cba74:     	b.ne	0x1006cbc7c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xdf0>
1006cba78:     	ldp	x29, x30, [sp, #0x150]
1006cba7c:     	ldp	x20, x19, [sp, #0x140]
1006cba80:     	ldp	x22, x21, [sp, #0x130]
1006cba84:     	ldp	x24, x23, [sp, #0x120]
1006cba88:     	ldp	x26, x25, [sp, #0x110]
1006cba8c:     	ldp	x28, x27, [sp, #0x100]
1006cba90:     	add	sp, sp, #0x160
1006cba94:     	ret
1006cba98:     	ldr	x8, [x0, #0x8]
1006cba9c:     	ldr	x8, [x8, #0x30]
1006cbaa0:     	blr	x8
1006cbaa4:     	ldr	x8, [x20]
1006cbaa8:     	subs	x8, x8, #0x1
1006cbaac:     	str	x8, [x20]
1006cbab0:     	b.ne	0x1006cb988 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xafc>
1006cbab4:     	b	0x1006cb978 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xaec>
1006cbab8:     	mov	x24, x1
1006cbabc:     	mov	w8, #0x1c               ; =28
1006cbac0:     	str	w8, [x20, #0x28]
1006cbac4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cbac8:     	ldr	x2, [x8, #0xac8]
1006cbacc:     	mov	x0, x19
1006cbad0:     	mov	x1, x22
1006cbad4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006cbad8:     	cbz	x0, 0x1006cbb60 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xcd4>
1006cbadc:     	ldr	x8, [x0]
1006cbae0:     	subs	x8, x8, #0x1
1006cbae4:     	str	x8, [x0]
1006cbae8:     	mov	x1, x24
1006cbaec:     	b.ne	0x1006cb7ec <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x960>
1006cbaf0:     	ldr	x8, [x0, #0x8]
1006cbaf4:     	ldr	x8, [x8, #0x30]
1006cbaf8:     	blr	x8
1006cbafc:     	mov	x1, x24
1006cbb00:     	b	0x1006cb7ec <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x960>
1006cbb04:     	ldr	x0, [x19, #0x140]
1006cbb08:     	str	x28, [x19, #0x140]
1006cbb0c:     	cbz	x0, 0x1006cbb2c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xca0>
1006cbb10:     	ldr	x8, [x0]
1006cbb14:     	subs	x8, x8, #0x1
1006cbb18:     	str	x8, [x0]
1006cbb1c:     	b.ne	0x1006cbb2c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xca0>
1006cbb20:     	ldr	x8, [x0, #0x8]
1006cbb24:     	ldr	x8, [x8, #0x30]
1006cbb28:     	blr	x8
1006cbb2c:     	ldr	x8, [x23]
1006cbb30:     	subs	x8, x8, #0x1
1006cbb34:     	str	x8, [x23]
1006cbb38:     	b.eq	0x1006cbb88 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xcfc>
1006cbb3c:     	ldr	x8, [x21]
1006cbb40:     	subs	x8, x8, #0x1
1006cbb44:     	str	x8, [x21]
1006cbb48:     	b.eq	0x1006cbba8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xd1c>
1006cbb4c:     	ldr	x8, [x22]
1006cbb50:     	subs	x8, x8, #0x1
1006cbb54:     	str	x8, [x22]
1006cbb58:     	b.ne	0x1006cb12c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x2a0>
1006cbb5c:     	b	0x1006cbbc8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xd3c>
1006cbb60:     	ldr	q0, [x19, #0x60]
1006cbb64:     	str	q0, [sp, #0x90]
1006cbb68:     	ldr	x8, [x19, #0x70]
1006cbb6c:     	str	x8, [sp, #0xa0]
1006cbb70:     	stp	xzr, xzr, [x19, #0x68]
1006cbb74:     	str	xzr, [x19, #0x60]
1006cbb78:     	add	x0, sp, #0x70
1006cbb7c:     	bl	0x1006cbfa4 <_RELEASE_ERROR_OCCURRED_STATE>
1006cbb80:     	mov	w1, #0x1c               ; =28
1006cbb84:     	b	0x1006cb7fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x970>
1006cbb88:     	ldr	x8, [x23, #0x8]
1006cbb8c:     	ldr	x8, [x8, #0x30]
1006cbb90:     	mov	x0, x23
1006cbb94:     	blr	x8
1006cbb98:     	ldr	x8, [x21]
1006cbb9c:     	subs	x8, x8, #0x1
1006cbba0:     	str	x8, [x21]
1006cbba4:     	b.ne	0x1006cbb4c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0xcc0>
1006cbba8:     	ldr	x8, [x21, #0x8]
1006cbbac:     	ldr	x8, [x8, #0x30]
1006cbbb0:     	mov	x0, x21
1006cbbb4:     	blr	x8
1006cbbb8:     	ldr	x8, [x22]
1006cbbbc:     	subs	x8, x8, #0x1
1006cbbc0:     	str	x8, [x22]
1006cbbc4:     	b.ne	0x1006cb12c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x2a0>
1006cbbc8:     	ldr	x8, [x22, #0x8]
1006cbbcc:     	ldr	x8, [x8, #0x30]
1006cbbd0:     	mov	x0, x22
1006cbbd4:     	blr	x8
1006cbbd8:     	b	0x1006cb12c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x2a0>
1006cbbdc:     	ldr	q0, [x19, #0x60]
1006cbbe0:     	str	q0, [sp, #0x90]
1006cbbe4:     	ldr	x8, [x19, #0x70]
1006cbbe8:     	str	x8, [sp, #0xa0]
1006cbbec:     	stp	xzr, xzr, [x19, #0x68]
1006cbbf0:     	str	xzr, [x19, #0x60]
1006cbbf4:     	mov	w1, #0x1c               ; =28
1006cbbf8:     	b	0x1006cb7fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x970>
1006cbbfc:     	ldr	x8, [x0, #0x8]
1006cbc00:     	ldr	x8, [x8, #0x30]
1006cbc04:     	blr	x8
1006cbc08:     	ldr	x8, [x23]
1006cbc0c:     	subs	x8, x8, #0x1
1006cbc10:     	str	x8, [x23]
1006cbc14:     	b.ne	0x1006cb36c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x4e0>
1006cbc18:     	ldr	x8, [x23, #0x8]
1006cbc1c:     	ldr	x8, [x8, #0x30]
1006cbc20:     	mov	x0, x23
1006cbc24:     	blr	x8
1006cbc28:     	ldr	x8, [x21]
1006cbc2c:     	subs	x8, x8, #0x1
1006cbc30:     	str	x8, [x21]
1006cbc34:     	b.ne	0x1006cb37c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x4f0>
1006cbc38:     	ldr	x8, [x21, #0x8]
1006cbc3c:     	ldr	x8, [x8, #0x30]
1006cbc40:     	mov	x0, x21
1006cbc44:     	blr	x8
1006cbc48:     	ldr	x8, [x22]
1006cbc4c:     	subs	x8, x8, #0x1
1006cbc50:     	str	x8, [x22]
1006cbc54:     	b.ne	0x1006cb38c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x500>
1006cbc58:     	ldr	x8, [x22, #0x8]
1006cbc5c:     	ldr	x8, [x8, #0x30]
1006cbc60:     	mov	x0, x22
1006cbc64:     	blr	x8
1006cbc68:     	b	0x1006cb38c <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x500>
1006cbc6c:     	mov	w1, #0x1c               ; =28
1006cbc70:     	ldr	x8, [sp, #0xa0]
1006cbc74:     	cbnz	x8, 0x1006cb774 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x8e8>
1006cbc78:     	b	0x1006cb788 <_impl_backend$services$canvas_collaboration$host_ports$$$function__2_dynamic_port_range+0x8fc>
1006cbc7c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001006cccac <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports>:
1006cccac:     	sub	sp, sp, #0x160
1006cccb0:     	stp	x28, x27, [sp, #0x100]
1006cccb4:     	stp	x26, x25, [sp, #0x110]
1006cccb8:     	stp	x24, x23, [sp, #0x120]
1006cccbc:     	stp	x22, x21, [sp, #0x130]
1006cccc0:     	stp	x20, x19, [sp, #0x140]
1006cccc4:     	stp	x29, x30, [sp, #0x150]
1006cccc8:     	add	x29, sp, #0x150
1006ccccc:     	mov	x20, x0
1006cccd0:     	ldr	x19, [x2]
1006cccd4:     	stp	xzr, xzr, [x29, #-0x80]
1006cccd8:     	stur	xzr, [x29, #-0x70]
1006cccdc:     	adrp	x27, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ccce0:     	ldr	x21, [x27, #0xa10]
1006ccce4:     	cbz	x21, 0x1006ccd24 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x78>
1006ccce8:     	ldr	x8, [x21]
1006cccec:     	cmp	x8, #0x2
1006cccf0:     	b.lt	0x1006ccd00 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x54>
1006cccf4:     	sub	x8, x8, #0x1
1006cccf8:     	str	x8, [x21]
1006cccfc:     	b	0x1006ccd24 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x78>
1006ccd00:     	ldr	x9, [x21, #0x10]
1006ccd04:     	cbz	x9, 0x1006ccd4c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xa0>
1006ccd08:     	subs	x8, x8, #0x1
1006ccd0c:     	str	x8, [x21]
1006ccd10:     	b.ne	0x1006ccd24 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x78>
1006ccd14:     	ldr	x8, [x21, #0x8]
1006ccd18:     	ldr	x8, [x8, #0x30]
1006ccd1c:     	mov	x0, x21
1006ccd20:     	blr	x8
1006ccd24:     	adrp	x22, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ccd28:     	add	x22, x22, #0x9d0
1006ccd2c:     	ldr	x1, [x22]
1006ccd30:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006ccd34:     	ldr	x2, [x8, #0x9a0]
1006ccd38:     	mov	x0, x20
1006ccd3c:     	mov	w3, #0x20               ; =32
1006ccd40:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006ccd44:     	mov	x21, x0
1006ccd48:     	str	x0, [x22, #0x40]
1006ccd4c:     	ldr	x9, [x20, #0x38]
1006ccd50:     	add	x10, x21, #0x58
1006ccd54:     	ldr	x8, [x9, #0x8]
1006ccd58:     	str	x8, [x21, #0x88]
1006ccd5c:     	str	x10, [x9, #0x8]
1006ccd60:     	cbz	x8, 0x1006ccdac <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x100>
1006ccd64:     	ldrb	w9, [x8, #0x45]
1006ccd68:     	cmp	w9, #0x1
1006ccd6c:     	b.eq	0x1006ccd8c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xe0>
1006ccd70:     	ldr	x9, [x8, #0x38]
1006ccd74:     	ldr	x10, [x8, #0x20]
1006ccd78:     	ldrsw	x11, [x10, #0xa8]
1006ccd7c:     	add	x10, x10, x11, lsl #1
1006ccd80:     	add	x10, x10, #0xb8
1006ccd84:     	cmp	x9, x10
1006ccd88:     	b.lo	0x1006ccdac <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x100>
1006ccd8c:     	ldr	x9, [x21, #0x80]
1006ccd90:     	cbz	x9, 0x1006ccdac <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x100>
1006ccd94:     	ldr	x8, [x8, #0x28]
1006ccd98:     	str	x8, [x9, #0x10]
1006ccd9c:     	cbz	x8, 0x1006ccdac <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x100>
1006ccda0:     	ldr	x9, [x8]
1006ccda4:     	add	x9, x9, #0x1
1006ccda8:     	str	x9, [x8]
1006ccdac:     	str	wzr, [x21, #0x40]
1006ccdb0:     	ldr	x8, [x21]
1006ccdb4:     	add	x8, x8, #0x1
1006ccdb8:     	str	x8, [x21]
1006ccdbc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006ccdc0:     	ldr	x0, [x8, #0x9a8]
1006ccdc4:     	ldr	x22, [x0, #0x20]
1006ccdc8:     	ldrb	w8, [x22, #0xa]
1006ccdcc:     	cbz	w8, 0x1006cddc4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1118>
1006ccdd0:     	ldr	w8, [x22, #0xc]
1006ccdd4:     	cbz	w8, 0x1006ccdf8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x14c>
1006ccdd8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006ccddc:     	ldr	w10, [x9, #0x7bc]
1006ccde0:     	cmp	w8, w10
1006ccde4:     	b.ne	0x1006cce1c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x170>
1006ccde8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ccdec:     	ldr	x0, [x8, #0xa18]
1006ccdf0:     	tbz	x0, #0x3f, 0x1006cce40 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x194>
1006ccdf4:     	b	0x1006cde04 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1158>
1006ccdf8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006ccdfc:     	ldr	w8, [x9, #0x7b8]
1006cce00:     	add	w10, w8, #0x1
1006cce04:     	str	w10, [x9, #0x7b8]
1006cce08:     	str	w8, [x22, #0xc]
1006cce0c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006cce10:     	ldr	w10, [x9, #0x7bc]
1006cce14:     	cmp	w8, w10
1006cce18:     	b.eq	0x1006ccde8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x13c>
1006cce1c:     	str	w8, [x9, #0x7bc]
1006cce20:     	adrp	x23, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cce24:     	add	x23, x23, #0xa18
1006cce28:     	ldr	x1, [x23, #0xf0]
1006cce2c:     	ldr	x2, [x1, #0x18]
1006cce30:     	mov	x0, x22
1006cce34:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006cce38:     	str	x0, [x23]
1006cce3c:     	tbnz	x0, #0x3f, 0x1006cde04 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1158>
1006cce40:     	ldrb	w8, [x22, #0x9]
1006cce44:     	mov	w9, #0x1                ; =1
1006cce48:     	lsl	x8, x9, x8
1006cce4c:     	add	x8, x22, x8
1006cce50:     	add	x23, x8, #0x20
1006cce54:     	add	x8, x23, x0, lsl #4
1006cce58:     	ldr	x1, [x8, #0x8]
1006cce5c:     	cbz	x1, 0x1006cddd8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x112c>
1006cce60:     	mov	w8, #0x26               ; =38
1006cce64:     	str	w8, [x21, #0x28]
1006cce68:     	mov	x0, x20
1006cce6c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006cce70:     	cbz	x0, 0x1006ccf90 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x2e4>
1006cce74:     	mov	x22, x0
1006cce78:     	ldr	x8, [x0, #0x8]
1006cce7c:     	ldr	x8, [x8, #0xd8]
1006cce80:     	cbz	x8, 0x1006cd7d8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xb2c>
1006cce84:     	mov	x0, x22
1006cce88:     	blr	x8
1006cce8c:     	mov	x24, x0
1006cce90:     	cbz	x0, 0x1006cceb4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x208>
1006cce94:     	ldr	x8, [x24, #0x8]
1006cce98:     	ldr	x9, [x8, #0xe0]
1006cce9c:     	adrp	x10, 0x1025d3000 <_module_requests$packages>
1006ccea0:     	add	x10, x10, #0x498
1006ccea4:     	ldr	x10, [x10]
1006ccea8:     	cmp	x9, #0x0
1006cceac:     	ccmp	x10, x9, #0x4, ne
1006cceb0:     	b.eq	0x1006cde48 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x119c>
1006cceb4:     	ldr	x8, [x22]
1006cceb8:     	subs	x8, x8, #0x1
1006ccebc:     	str	x8, [x22]
1006ccec0:     	b.eq	0x1006ccf7c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x2d0>
1006ccec4:     	cbz	x24, 0x1006ccf90 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x2e4>
1006ccec8:     	ldr	x8, [x24, #0x8]
1006ccecc:     	ldr	x8, [x8, #0xe0]
1006cced0:     	mov	x0, x24
1006cced4:     	blr	x8
1006cced8:     	mov	x23, x0
1006ccedc:     	cbz	x0, 0x1006cde80 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x11d4>
1006ccee0:     	ldr	x8, [x24, #0x8]
1006ccee4:     	ldr	x8, [x8, #0xe0]
1006ccee8:     	mov	x0, x24
1006cceec:     	blr	x8
1006ccef0:     	cbz	x0, 0x1006cde98 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x11ec>
1006ccef4:     	mov	x22, x0
1006ccef8:     	ldr	x8, [x24, #0x8]
1006ccefc:     	ldr	x8, [x8, #0xe0]
1006ccf00:     	mov	x0, x24
1006ccf04:     	blr	x8
1006ccf08:     	cbnz	x0, 0x1006cdeb0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1204>
1006ccf0c:     	sub	x25, x29, #0x80
1006ccf10:     	mov	x28, x20
1006ccf14:     	ldr	x0, [x28, #0x60]!
1006ccf18:     	cbz	x0, 0x1006cd390 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x6e4>
1006ccf1c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ccf20:     	ldr	x8, [x8, #0x198]
1006ccf24:     	ldr	x1, [x8]
1006ccf28:     	ldr	x8, [x0, #0x8]
1006ccf2c:     	ldrb	w9, [x8, #0xab]
1006ccf30:     	tst	w9, #0x40
1006ccf34:     	csel	x8, x0, x8, eq
1006ccf38:     	cmp	x8, x1
1006ccf3c:     	b.eq	0x1006cd320 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x674>
1006ccf40:     	ldr	x9, [x8, #0x8]
1006ccf44:     	ldrb	w9, [x9, #0xab]
1006ccf48:     	tbz	w9, #0x7, 0x1006cd270 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x5c4>
1006ccf4c:     	ldrb	w9, [x8, #0xab]
1006ccf50:     	tbz	w9, #0x6, 0x1006cd270 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x5c4>
1006ccf54:     	mov	x0, x8
1006ccf58:     	bl	0x10240d00c <_Nuitka_Type_IsSubtype>
1006ccf5c:     	mov	x8, x0
1006ccf60:     	ldr	x0, [x28]
1006ccf64:     	cbz	w8, 0x1006cd270 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x5c4>
1006ccf68:     	ldp	x26, x25, [x20, #0x68]
1006ccf6c:     	stp	xzr, xzr, [x28]
1006ccf70:     	str	xzr, [x28, #0x10]
1006ccf74:     	cbnz	x0, 0x1006cd32c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x680>
1006ccf78:     	b	0x1006cd348 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x69c>
1006ccf7c:     	ldr	x8, [x22, #0x8]
1006ccf80:     	ldr	x8, [x8, #0x30]
1006ccf84:     	mov	x0, x22
1006ccf88:     	blr	x8
1006ccf8c:     	cbnz	x24, 0x1006ccec8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x21c>
1006ccf90:     	mov	x8, x20
1006ccf94:     	ldr	q0, [x8, #0x60]!
1006ccf98:     	stur	q0, [x29, #-0x80]
1006ccf9c:     	ldr	x9, [x20, #0x70]
1006ccfa0:     	stur	x9, [x29, #-0x70]
1006ccfa4:     	stp	xzr, xzr, [x8]
1006ccfa8:     	str	xzr, [x8, #0x10]
1006ccfac:     	ldur	q0, [x29, #-0x80]
1006ccfb0:     	str	q0, [sp, #0x90]
1006ccfb4:     	ldur	x8, [x29, #-0x70]
1006ccfb8:     	str	x8, [sp, #0xa0]
1006ccfbc:     	ldr	q0, [sp, #0x90]
1006ccfc0:     	str	q0, [sp, #0x70]
1006ccfc4:     	ldr	x8, [sp, #0xa0]
1006ccfc8:     	str	x8, [sp, #0x80]
1006ccfcc:     	stp	xzr, xzr, [x29, #-0x78]
1006ccfd0:     	stur	xzr, [x29, #-0x80]
1006ccfd4:     	ldr	x24, [x20, #0x140]
1006ccfd8:     	cbz	x24, 0x1006ccfe8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x33c>
1006ccfdc:     	ldr	x8, [x24]
1006ccfe0:     	add	x8, x8, #0x1
1006ccfe4:     	str	x8, [x24]
1006ccfe8:     	ldr	x22, [sp, #0x80]
1006ccfec:     	mov	x0, x21
1006ccff0:     	mov	w1, #0x26               ; =38
1006ccff4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ccff8:     	cbz	x22, 0x1006cd00c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x360>
1006ccffc:     	str	x22, [x0, #0x10]
1006cd000:     	ldr	x8, [x22]
1006cd004:     	add	x8, x8, #0x1
1006cd008:     	str	x8, [x22]
1006cd00c:     	ldr	x8, [sp, #0x80]
1006cd010:     	cbz	x8, 0x1006cd03c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x390>
1006cd014:     	ldr	x9, [x8]
1006cd018:     	subs	x9, x9, #0x1
1006cd01c:     	str	x9, [x8]
1006cd020:     	b.ne	0x1006cd03c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x390>
1006cd024:     	ldr	x9, [x8, #0x8]
1006cd028:     	ldr	x9, [x9, #0x30]
1006cd02c:     	mov	x22, x0
1006cd030:     	mov	x0, x8
1006cd034:     	blr	x9
1006cd038:     	mov	x0, x22
1006cd03c:     	str	x0, [sp, #0x80]
1006cd040:     	add	x1, sp, #0x70
1006cd044:     	mov	x0, x20
1006cd048:     	bl	0x1006cbd40 <_PUBLISH_CURRENT_EXCEPTION>
1006cd04c:     	ldr	x8, [x20, #0x140]
1006cd050:     	ldr	x23, [x8, #0x8]
1006cd054:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cd058:     	ldr	x8, [x8, #0x160]
1006cd05c:     	ldr	x25, [x8]
1006cd060:     	mov	x0, x20
1006cd064:     	mov	w1, #0x3                ; =3
1006cd068:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006cd06c:     	mov	x22, x0
1006cd070:     	ldr	x8, [x25]
1006cd074:     	add	x8, x8, #0x1
1006cd078:     	str	x8, [x25]
1006cd07c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cd080:     	ldr	x8, [x8, #0x1e8]
1006cd084:     	str	x25, [x0, #0x18]
1006cd088:     	ldr	x8, [x8]
1006cd08c:     	ldr	x9, [x8]
1006cd090:     	add	x9, x9, #0x1
1006cd094:     	str	x9, [x8]
1006cd098:     	str	x8, [x0, #0x20]
1006cd09c:     	bl	0x1006cad68 <_module_var_accessor_backend$services$canvas_collaboration$host_ports$subprocess>
1006cd0a0:     	cbz	x0, 0x1006cde20 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1174>
1006cd0a4:     	mov	x1, x0
1006cd0a8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cd0ac:     	ldr	x2, [x8, #0xb10]
1006cd0b0:     	mov	x0, x20
1006cd0b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006cd0b8:     	cbz	x0, 0x1006cd108 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x45c>
1006cd0bc:     	str	x0, [x22, #0x28]
1006cd0c0:     	mov	x0, x20
1006cd0c4:     	mov	x1, x23
1006cd0c8:     	mov	x2, x22
1006cd0cc:     	bl	0x1006cbe80 <_EXCEPTION_MATCH_BOOL>
1006cd0d0:     	ldr	x8, [x22]
1006cd0d4:     	subs	x8, x8, #0x1
1006cd0d8:     	str	x8, [x22]
1006cd0dc:     	b.eq	0x1006cd1e0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x534>
1006cd0e0:     	cbz	w0, 0x1006cd1fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x550>
1006cd0e4:     	cmn	w0, #0x1
1006cd0e8:     	b.ne	0x1006cd230 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x584>
1006cd0ec:     	ldr	q0, [x20, #0x60]
1006cd0f0:     	stur	q0, [x29, #-0x80]
1006cd0f4:     	ldr	x8, [x20, #0x70]
1006cd0f8:     	stur	x8, [x29, #-0x70]
1006cd0fc:     	stp	xzr, xzr, [x20, #0x68]
1006cd100:     	str	xzr, [x20, #0x60]
1006cd104:     	b	0x1006cd140 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x494>
1006cd108:     	ldr	q0, [x20, #0x60]
1006cd10c:     	stur	q0, [x29, #-0x80]
1006cd110:     	ldr	x8, [x20, #0x70]
1006cd114:     	stur	x8, [x29, #-0x70]
1006cd118:     	stp	xzr, xzr, [x20, #0x68]
1006cd11c:     	str	xzr, [x20, #0x60]
1006cd120:     	ldr	x8, [x22]
1006cd124:     	subs	x8, x8, #0x1
1006cd128:     	str	x8, [x22]
1006cd12c:     	b.ne	0x1006cd140 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x494>
1006cd130:     	ldr	x8, [x22, #0x8]
1006cd134:     	ldr	x8, [x8, #0x30]
1006cd138:     	mov	x0, x22
1006cd13c:     	blr	x8
1006cd140:     	mov	w1, #0x27               ; =39
1006cd144:     	ldur	q0, [x29, #-0x80]
1006cd148:     	str	q0, [sp, #0x50]
1006cd14c:     	ldur	x8, [x29, #-0x70]
1006cd150:     	str	x8, [sp, #0x60]
1006cd154:     	stp	xzr, xzr, [x29, #-0x78]
1006cd158:     	stur	xzr, [x29, #-0x80]
1006cd15c:     	ldr	x0, [x20, #0x140]
1006cd160:     	str	x24, [x20, #0x140]
1006cd164:     	cbz	x0, 0x1006cd18c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x4e0>
1006cd168:     	ldr	x8, [x0]
1006cd16c:     	subs	x8, x8, #0x1
1006cd170:     	str	x8, [x0]
1006cd174:     	b.ne	0x1006cd18c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x4e0>
1006cd178:     	ldr	x8, [x0, #0x8]
1006cd17c:     	ldr	x8, [x8, #0x30]
1006cd180:     	mov	x22, x1
1006cd184:     	blr	x8
1006cd188:     	mov	x1, x22
1006cd18c:     	mov	x24, #0x0               ; =0
1006cd190:     	mov	x22, #0x0               ; =0
1006cd194:     	mov	x23, #0x0               ; =0
1006cd198:     	ldr	q0, [sp, #0x50]
1006cd19c:     	stur	q0, [x29, #-0x80]
1006cd1a0:     	ldr	x8, [sp, #0x60]
1006cd1a4:     	stur	x8, [x29, #-0x70]
1006cd1a8:     	mov	x25, x8
1006cd1ac:     	cbz	x8, 0x1006cdb70 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xec4>
1006cd1b0:     	ldr	x8, [x25, #0x18]
1006cd1b4:     	cmp	x8, x21
1006cd1b8:     	b.eq	0x1006cdbac <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xf00>
1006cd1bc:     	mov	x0, x21
1006cd1c0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006cd1c4:     	str	x25, [x0, #0x10]
1006cd1c8:     	ldr	x8, [x25]
1006cd1cc:     	add	x8, x8, #0x1
1006cd1d0:     	str	x8, [x25]
1006cd1d4:     	ldur	x8, [x29, #-0x70]
1006cd1d8:     	cbnz	x8, 0x1006cdb80 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xed4>
1006cd1dc:     	b	0x1006cdba8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xefc>
1006cd1e0:     	ldr	x8, [x22, #0x8]
1006cd1e4:     	ldr	x8, [x8, #0x30]
1006cd1e8:     	mov	x23, x0
1006cd1ec:     	mov	x0, x22
1006cd1f0:     	blr	x8
1006cd1f4:     	mov	x0, x23
1006cd1f8:     	cbnz	w0, 0x1006cd0e4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x438>
1006cd1fc:     	sub	x1, x29, #0x80
1006cd200:     	mov	x0, x20
1006cd204:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006cd208:     	tbz	w0, #0x0, 0x1006cded4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1228>
1006cd20c:     	mov	w1, #0x0                ; =0
1006cd210:     	ldur	x8, [x29, #-0x70]
1006cd214:     	cbz	x8, 0x1006cd144 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x498>
1006cd218:     	ldr	x9, [x8, #0x18]
1006cd21c:     	cmp	x9, x21
1006cd220:     	b.ne	0x1006cd144 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x498>
1006cd224:     	ldr	w8, [x8, #0x24]
1006cd228:     	str	w8, [x21, #0x28]
1006cd22c:     	b	0x1006cd144 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x498>
1006cd230:     	bl	0x1006cdf28 <_module_var_accessor_backend$services$canvas_collaboration$host_ports$CollaborationError>
1006cd234:     	cbz	x0, 0x1006cdee4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1238>
1006cd238:     	mov	x1, x0
1006cd23c:     	mov	w8, #0x28               ; =40
1006cd240:     	str	w8, [x21, #0x28]
1006cd244:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cd248:     	ldr	x2, [x8, #0xb20]
1006cd24c:     	mov	x0, x20
1006cd250:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006cd254:     	cbz	x0, 0x1006cd788 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xadc>
1006cd258:     	stur	x0, [x29, #-0x80]
1006cd25c:     	sub	x1, x29, #0x80
1006cd260:     	mov	x0, x20
1006cd264:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1006cd268:     	mov	w1, #0x28               ; =40
1006cd26c:     	b	0x1006cd144 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x498>
1006cd270:     	stur	x0, [x29, #-0x80]
1006cd274:     	ldur	q0, [x20, #0x68]
1006cd278:     	stur	q0, [x25, #0x8]
1006cd27c:     	stp	xzr, xzr, [x28]
1006cd280:     	str	xzr, [x28, #0x10]
1006cd284:     	ldur	q0, [x29, #-0x80]
1006cd288:     	stur	q0, [x29, #-0xa0]
1006cd28c:     	ldur	x8, [x29, #-0x70]
1006cd290:     	stur	x8, [x29, #-0x90]
1006cd294:     	stp	xzr, xzr, [x29, #-0x78]
1006cd298:     	stur	xzr, [x29, #-0x80]
1006cd29c:     	ldr	x8, [x24]
1006cd2a0:     	subs	x8, x8, #0x1
1006cd2a4:     	str	x8, [x24]
1006cd2a8:     	b.ne	0x1006cd2bc <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x610>
1006cd2ac:     	ldr	x8, [x24, #0x8]
1006cd2b0:     	ldr	x8, [x8, #0x30]
1006cd2b4:     	mov	x0, x24
1006cd2b8:     	blr	x8
1006cd2bc:     	ldur	q0, [x29, #-0xa0]
1006cd2c0:     	str	q0, [sp, #0x90]
1006cd2c4:     	ldur	x8, [x29, #-0x90]
1006cd2c8:     	str	x8, [sp, #0xa0]
1006cd2cc:     	stp	xzr, xzr, [x29, #-0x78]
1006cd2d0:     	stur	xzr, [x29, #-0x80]
1006cd2d4:     	cbz	x23, 0x1006cd2f8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x64c>
1006cd2d8:     	ldr	x8, [x23]
1006cd2dc:     	subs	x8, x8, #0x1
1006cd2e0:     	str	x8, [x23]
1006cd2e4:     	b.ne	0x1006cd2f8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x64c>
1006cd2e8:     	ldr	x8, [x23, #0x8]
1006cd2ec:     	ldr	x8, [x8, #0x30]
1006cd2f0:     	mov	x0, x23
1006cd2f4:     	blr	x8
1006cd2f8:     	cbz	x22, 0x1006ccfbc <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x310>
1006cd2fc:     	ldr	x8, [x22]
1006cd300:     	subs	x8, x8, #0x1
1006cd304:     	str	x8, [x22]
1006cd308:     	b.ne	0x1006ccfbc <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x310>
1006cd30c:     	ldr	x8, [x22, #0x8]
1006cd310:     	ldr	x8, [x8, #0x30]
1006cd314:     	mov	x0, x22
1006cd318:     	blr	x8
1006cd31c:     	b	0x1006ccfbc <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x310>
1006cd320:     	ldp	x26, x25, [x20, #0x68]
1006cd324:     	stp	xzr, xzr, [x28]
1006cd328:     	str	xzr, [x28, #0x10]
1006cd32c:     	ldr	x8, [x0]
1006cd330:     	subs	x8, x8, #0x1
1006cd334:     	str	x8, [x0]
1006cd338:     	b.ne	0x1006cd348 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x69c>
1006cd33c:     	ldr	x8, [x0, #0x8]
1006cd340:     	ldr	x8, [x8, #0x30]
1006cd344:     	blr	x8
1006cd348:     	cbz	x26, 0x1006cd36c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x6c0>
1006cd34c:     	ldr	x8, [x26]
1006cd350:     	subs	x8, x8, #0x1
1006cd354:     	str	x8, [x26]
1006cd358:     	b.ne	0x1006cd36c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x6c0>
1006cd35c:     	ldr	x8, [x26, #0x8]
1006cd360:     	ldr	x8, [x8, #0x30]
1006cd364:     	mov	x0, x26
1006cd368:     	blr	x8
1006cd36c:     	cbz	x25, 0x1006cd390 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x6e4>
1006cd370:     	ldr	x8, [x25]
1006cd374:     	subs	x8, x8, #0x1
1006cd378:     	str	x8, [x25]
1006cd37c:     	b.ne	0x1006cd390 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x6e4>
1006cd380:     	ldr	x8, [x25, #0x8]
1006cd384:     	ldr	x8, [x8, #0x30]
1006cd388:     	mov	x0, x25
1006cd38c:     	blr	x8
1006cd390:     	ldr	x8, [x24]
1006cd394:     	subs	x8, x8, #0x1
1006cd398:     	str	x8, [x24]
1006cd39c:     	b.eq	0x1006cd3d8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x72c>
1006cd3a0:     	ldr	x8, [x23]
1006cd3a4:     	cbz	x8, 0x1006cd3f0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x744>
1006cd3a8:     	ldr	x8, [x22]
1006cd3ac:     	cbz	x8, 0x1006cd408 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x75c>
1006cd3b0:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cd3b4:     	ldr	x24, [x8, #0xb28]
1006cd3b8:     	ldr	x8, [x24, #0x8]
1006cd3bc:     	ldr	x8, [x8, #0xd8]
1006cd3c0:     	str	x22, [sp, #0x28]
1006cd3c4:     	cbz	x8, 0x1006cd430 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x784>
1006cd3c8:     	mov	x0, x24
1006cd3cc:     	blr	x8
1006cd3d0:     	mov	x25, x0
1006cd3d4:     	b	0x1006cd4e0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x834>
1006cd3d8:     	ldr	x8, [x24, #0x8]
1006cd3dc:     	ldr	x8, [x8, #0x30]
1006cd3e0:     	mov	x0, x24
1006cd3e4:     	blr	x8
1006cd3e8:     	ldr	x8, [x23]
1006cd3ec:     	cbnz	x8, 0x1006cd3a8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x6fc>
1006cd3f0:     	ldr	x8, [x23, #0x8]
1006cd3f4:     	ldr	x8, [x8, #0x30]
1006cd3f8:     	mov	x0, x23
1006cd3fc:     	blr	x8
1006cd400:     	ldr	x8, [x22]
1006cd404:     	cbnz	x8, 0x1006cd3b0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x704>
1006cd408:     	ldr	x8, [x22, #0x8]
1006cd40c:     	ldr	x8, [x8, #0x30]
1006cd410:     	mov	x0, x22
1006cd414:     	blr	x8
1006cd418:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cd41c:     	ldr	x24, [x8, #0xb28]
1006cd420:     	ldr	x8, [x24, #0x8]
1006cd424:     	ldr	x8, [x8, #0xd8]
1006cd428:     	str	x22, [sp, #0x28]
1006cd42c:     	cbnz	x8, 0x1006cd3c8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x71c>
1006cd430:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cd434:     	ldr	x26, [x26, #0x288]
1006cd438:     	ldr	x8, [x26, #0xa8]
1006cd43c:     	lsr	x9, x8, #10
1006cd440:     	and	x9, x9, #0x10
1006cd444:     	and	x8, x8, #0x10
1006cd448:     	add	x25, x9, x8
1006cd44c:     	ldr	x8, [x26, #0x20]
1006cd450:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
1006cd454:     	add	x9, x9, #0x308
1006cd458:     	ldr	x9, [x9]
1006cd45c:     	add	x1, x25, x8
1006cd460:     	mov	x0, #0x0                ; =0
1006cd464:     	blr	x9
1006cd468:     	add	x25, x0, x25
1006cd46c:     	stp	xzr, xzr, [x0]
1006cd470:     	mov	x0, x25
1006cd474:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
1006cd478:     	str	x26, [x25, #0x8]
1006cd47c:     	ldrb	w8, [x26, #0xa9]
1006cd480:     	tbz	w8, #0x1, 0x1006cd490 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x7e4>
1006cd484:     	ldr	x8, [x26]
1006cd488:     	add	x8, x8, #0x1
1006cd48c:     	str	x8, [x26]
1006cd490:     	mov	w8, #0x1                ; =1
1006cd494:     	str	x8, [x25]
1006cd498:     	str	xzr, [x25, #0x10]
1006cd49c:     	ldr	x8, [x24]
1006cd4a0:     	add	x8, x8, #0x1
1006cd4a4:     	str	x8, [x24]
1006cd4a8:     	str	x24, [x25, #0x18]
1006cd4ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cd4b0:     	ldr	x8, [x8, #0x358]
1006cd4b4:     	sub	x9, x25, #0x10
1006cd4b8:     	ldr	x8, [x8, #0x270]
1006cd4bc:     	ldr	x8, [x8, #0x10]
1006cd4c0:     	ldr	x8, [x8, #0x2e8]
1006cd4c4:     	ldr	x10, [x8, #0x8]
1006cd4c8:     	str	x9, [x10]
1006cd4cc:     	ldur	x11, [x25, #-0x8]
1006cd4d0:     	and	x11, x11, #0x3
1006cd4d4:     	orr	x10, x11, x10
1006cd4d8:     	stp	x8, x10, [x25, #-0x10]
1006cd4dc:     	str	x9, [x8, #0x8]
1006cd4e0:     	mov	x0, x20
1006cd4e4:     	mov	x1, #0x0                ; =0
1006cd4e8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1006cd4ec:     	mov	x24, x0
1006cd4f0:     	mov	x27, #0x0               ; =0
1006cd4f4:     	mov	x22, x28
1006cd4f8:     	b	0x1006cd508 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x85c>
1006cd4fc:     	ldr	x1, [x20, #0x90]
1006cd500:     	mov	x27, x26
1006cd504:     	cbnz	x1, 0x1006cda44 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xd98>
1006cd508:     	ldr	x8, [x25, #0x8]
1006cd50c:     	ldr	x8, [x8, #0xe0]
1006cd510:     	mov	x0, x25
1006cd514:     	blr	x8
1006cd518:     	cbz	x0, 0x1006cd728 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xa7c>
1006cd51c:     	mov	x26, x0
1006cd520:     	cbz	x27, 0x1006cd580 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x8d4>
1006cd524:     	ldr	x8, [x27]
1006cd528:     	subs	x8, x8, #0x1
1006cd52c:     	str	x8, [x27]
1006cd530:     	b.ne	0x1006cd544 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x898>
1006cd534:     	ldr	x8, [x27, #0x8]
1006cd538:     	ldr	x8, [x8, #0x30]
1006cd53c:     	mov	x0, x27
1006cd540:     	blr	x8
1006cd544:     	ldr	x8, [x26]
1006cd548:     	add	x8, x8, #0x1
1006cd54c:     	str	x8, [x26]
1006cd550:     	ldr	x8, [x27]
1006cd554:     	subs	x8, x8, #0x1
1006cd558:     	str	x8, [x27]
1006cd55c:     	b.eq	0x1006cd68c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x9e0>
1006cd560:     	mov	x0, x26
1006cd564:     	mov	x1, x19
1006cd568:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
1006cd56c:     	cmp	w0, #0x1
1006cd570:     	b.eq	0x1006cd5a0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x8f4>
1006cd574:     	cmn	w0, #0x1
1006cd578:     	b.ne	0x1006cd6dc <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xa30>
1006cd57c:     	b	0x1006cd76c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xac0>
1006cd580:     	ldr	x8, [x26]
1006cd584:     	add	x8, x8, #0x1
1006cd588:     	str	x8, [x26]
1006cd58c:     	mov	x0, x26
1006cd590:     	mov	x1, x19
1006cd594:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
1006cd598:     	cmp	w0, #0x1
1006cd59c:     	b.ne	0x1006cd574 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x8c8>
1006cd5a0:     	ldr	x8, [x26]
1006cd5a4:     	add	x8, x8, #0x1
1006cd5a8:     	str	x8, [x26]
1006cd5ac:     	mov	x0, x23
1006cd5b0:     	mov	x1, x26
1006cd5b4:     	bl	0x1024330e4 <_RICH_COMPARE_LE_OBJECT_OBJECT_OBJECT>
1006cd5b8:     	mov	x27, x0
1006cd5bc:     	cbz	x0, 0x1006cd7a8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xafc>
1006cd5c0:     	mov	x0, x27
1006cd5c4:     	bl	0x1006cbc80 <_CHECK_IF_TRUE>
1006cd5c8:     	cbz	w0, 0x1006cd638 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x98c>
1006cd5cc:     	cmn	w0, #0x1
1006cd5d0:     	b.eq	0x1006cd7a8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xafc>
1006cd5d4:     	mov	x0, x26
1006cd5d8:     	ldr	x1, [sp, #0x28]
1006cd5dc:     	bl	0x1024330e4 <_RICH_COMPARE_LE_OBJECT_OBJECT_OBJECT>
1006cd5e0:     	mov	x28, x0
1006cd5e4:     	cbz	x0, 0x1006cd7f0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xb44>
1006cd5e8:     	ldr	x8, [x26]
1006cd5ec:     	subs	x8, x8, #0x1
1006cd5f0:     	str	x8, [x26]
1006cd5f4:     	b.eq	0x1006cd658 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x9ac>
1006cd5f8:     	ldr	x8, [x27]
1006cd5fc:     	subs	x8, x8, #0x1
1006cd600:     	str	x8, [x27]
1006cd604:     	b.eq	0x1006cd678 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x9cc>
1006cd608:     	mov	x0, x28
1006cd60c:     	bl	0x1006cbc80 <_CHECK_IF_TRUE>
1006cd610:     	mov	x27, x0
1006cd614:     	ldr	x8, [x28]
1006cd618:     	subs	x8, x8, #0x1
1006cd61c:     	str	x8, [x28]
1006cd620:     	b.eq	0x1006cd6b4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xa08>
1006cd624:     	cbz	w27, 0x1006cd6c8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xa1c>
1006cd628:     	cmn	w27, #0x1
1006cd62c:     	mov	x28, x22
1006cd630:     	b.ne	0x1006cd6dc <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xa30>
1006cd634:     	b	0x1006cd76c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xac0>
1006cd638:     	ldr	x8, [x27]
1006cd63c:     	add	x8, x8, #0x1
1006cd640:     	str	x8, [x27]
1006cd644:     	mov	x28, x27
1006cd648:     	ldr	x8, [x26]
1006cd64c:     	subs	x8, x8, #0x1
1006cd650:     	str	x8, [x26]
1006cd654:     	b.ne	0x1006cd5f8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x94c>
1006cd658:     	ldr	x8, [x26, #0x8]
1006cd65c:     	ldr	x8, [x8, #0x30]
1006cd660:     	mov	x0, x26
1006cd664:     	blr	x8
1006cd668:     	ldr	x8, [x27]
1006cd66c:     	subs	x8, x8, #0x1
1006cd670:     	str	x8, [x27]
1006cd674:     	b.ne	0x1006cd608 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x95c>
1006cd678:     	ldr	x8, [x27, #0x8]
1006cd67c:     	ldr	x8, [x8, #0x30]
1006cd680:     	mov	x0, x27
1006cd684:     	blr	x8
1006cd688:     	b	0x1006cd608 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x95c>
1006cd68c:     	ldr	x8, [x27, #0x8]
1006cd690:     	ldr	x8, [x8, #0x30]
1006cd694:     	mov	x0, x27
1006cd698:     	blr	x8
1006cd69c:     	mov	x0, x26
1006cd6a0:     	mov	x1, x19
1006cd6a4:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
1006cd6a8:     	cmp	w0, #0x1
1006cd6ac:     	b.ne	0x1006cd574 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x8c8>
1006cd6b0:     	b	0x1006cd5a0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x8f4>
1006cd6b4:     	ldr	x8, [x28, #0x8]
1006cd6b8:     	ldr	x8, [x8, #0x30]
1006cd6bc:     	mov	x0, x28
1006cd6c0:     	blr	x8
1006cd6c4:     	cbnz	w27, 0x1006cd628 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x97c>
1006cd6c8:     	mov	x0, x24
1006cd6cc:     	mov	x1, x26
1006cd6d0:     	bl	0x102411a30 <_LIST_APPEND0>
1006cd6d4:     	mov	x28, x22
1006cd6d8:     	tbz	w0, #0x0, 0x1006cd76c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xac0>
1006cd6dc:     	ldr	x27, [x20, #0x10]
1006cd6e0:     	ldr	x8, [x27, #0x28]
1006cd6e4:     	add	x8, x8, #0x160
1006cd6e8:     	ldar	w8, [x8]
1006cd6ec:     	cbnz	w8, 0x1006cd6fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xa50>
1006cd6f0:     	add	x8, x27, #0x78
1006cd6f4:     	ldar	w8, [x8]
1006cd6f8:     	cbz	w8, 0x1006cd70c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xa60>
1006cd6fc:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1006cd700:     	tbz	w0, #0x1f, 0x1006cd70c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xa60>
1006cd704:     	ldr	x8, [x28]
1006cd708:     	cbnz	x8, 0x1006cda54 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xda8>
1006cd70c:     	add	x8, x27, #0x68
1006cd710:     	ldar	w8, [x8]
1006cd714:     	cbz	w8, 0x1006cd4fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x850>
1006cd718:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1006cd71c:     	mov	x0, x20
1006cd720:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1006cd724:     	b	0x1006cd4fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x850>
1006cd728:     	mov	x0, x20
1006cd72c:     	bl	0x1006cc8f0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006cd730:     	tbz	w0, #0x0, 0x1006cd7b0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xb04>
1006cd734:     	ldr	x8, [x24]
1006cd738:     	add	x8, x8, #0x1
1006cd73c:     	str	x8, [x24]
1006cd740:     	ldr	x8, [x25]
1006cd744:     	subs	x8, x8, #0x1
1006cd748:     	str	x8, [x25]
1006cd74c:     	ldr	x22, [sp, #0x28]
1006cd750:     	b.eq	0x1006cd878 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xbcc>
1006cd754:     	ldr	x8, [x24]
1006cd758:     	subs	x8, x8, #0x1
1006cd75c:     	str	x8, [x24]
1006cd760:     	b.eq	0x1006cd898 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xbec>
1006cd764:     	cbnz	x27, 0x1006cd8ac <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xc00>
1006cd768:     	b	0x1006cd8ec <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xc40>
1006cd76c:     	ldr	q0, [x20, #0x60]
1006cd770:     	stur	q0, [x29, #-0x80]
1006cd774:     	ldr	x8, [x20, #0x70]
1006cd778:     	stur	x8, [x29, #-0x70]
1006cd77c:     	stp	xzr, xzr, [x28, #0x8]
1006cd780:     	str	xzr, [x28]
1006cd784:     	b	0x1006cd7cc <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xb20>
1006cd788:     	ldr	q0, [x20, #0x60]
1006cd78c:     	stur	q0, [x29, #-0x80]
1006cd790:     	ldr	x8, [x20, #0x70]
1006cd794:     	stur	x8, [x29, #-0x70]
1006cd798:     	stp	xzr, xzr, [x20, #0x68]
1006cd79c:     	str	xzr, [x20, #0x60]
1006cd7a0:     	mov	w1, #0x28               ; =40
1006cd7a4:     	b	0x1006cd144 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x498>
1006cd7a8:     	ldr	x8, [x28]
1006cd7ac:     	b	0x1006cd7f8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xb4c>
1006cd7b0:     	ldr	q0, [x20, #0x60]
1006cd7b4:     	stur	q0, [x29, #-0x80]
1006cd7b8:     	ldr	x8, [x20, #0x70]
1006cd7bc:     	stur	x8, [x29, #-0x70]
1006cd7c0:     	stp	xzr, xzr, [x28, #0x8]
1006cd7c4:     	str	xzr, [x28]
1006cd7c8:     	mov	x26, x27
1006cd7cc:     	adrp	x27, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cd7d0:     	ldr	x22, [sp, #0x28]
1006cd7d4:     	b	0x1006cda74 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xdc8>
1006cd7d8:     	add	x1, x22, #0x8
1006cd7dc:     	sub	x2, x29, #0xa0
1006cd7e0:     	mov	x0, x22
1006cd7e4:     	bl	0x102496a08 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports.cold.2>
1006cd7e8:     	ldur	x24, [x29, #-0xa0]
1006cd7ec:     	b	0x1006cceb4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x208>
1006cd7f0:     	mov	x28, x22
1006cd7f4:     	ldr	x8, [x22]
1006cd7f8:     	stur	x8, [x29, #-0x80]
1006cd7fc:     	ldp	x8, x9, [x20, #0x68]
1006cd800:     	stp	xzr, xzr, [x28, #0x8]
1006cd804:     	str	xzr, [x28]
1006cd808:     	stur	x9, [x29, #-0x90]
1006cd80c:     	stp	x8, xzr, [x29, #-0x78]
1006cd810:     	ldur	q0, [x29, #-0x80]
1006cd814:     	stur	q0, [x29, #-0xa0]
1006cd818:     	stp	xzr, xzr, [x29, #-0x80]
1006cd81c:     	ldr	x8, [x26]
1006cd820:     	subs	x8, x8, #0x1
1006cd824:     	str	x8, [x26]
1006cd828:     	ldr	x22, [sp, #0x28]
1006cd82c:     	b.ne	0x1006cd840 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xb94>
1006cd830:     	ldr	x8, [x26, #0x8]
1006cd834:     	ldr	x8, [x8, #0x30]
1006cd838:     	mov	x0, x26
1006cd83c:     	blr	x8
1006cd840:     	cbz	x27, 0x1006cd864 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xbb8>
1006cd844:     	ldr	x8, [x27]
1006cd848:     	subs	x8, x8, #0x1
1006cd84c:     	str	x8, [x27]
1006cd850:     	b.ne	0x1006cd864 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xbb8>
1006cd854:     	ldr	x8, [x27, #0x8]
1006cd858:     	ldr	x8, [x8, #0x30]
1006cd85c:     	mov	x0, x27
1006cd860:     	blr	x8
1006cd864:     	ldur	q0, [x29, #-0xa0]
1006cd868:     	stur	q0, [x29, #-0x80]
1006cd86c:     	ldur	x8, [x29, #-0x90]
1006cd870:     	stur	x8, [x29, #-0x70]
1006cd874:     	b	0x1006cda70 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xdc4>
1006cd878:     	ldr	x8, [x25, #0x8]
1006cd87c:     	ldr	x8, [x8, #0x30]
1006cd880:     	mov	x0, x25
1006cd884:     	blr	x8
1006cd888:     	ldr	x8, [x24]
1006cd88c:     	subs	x8, x8, #0x1
1006cd890:     	str	x8, [x24]
1006cd894:     	b.ne	0x1006cd764 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xab8>
1006cd898:     	ldr	x8, [x24, #0x8]
1006cd89c:     	ldr	x8, [x8, #0x30]
1006cd8a0:     	mov	x0, x24
1006cd8a4:     	blr	x8
1006cd8a8:     	cbz	x27, 0x1006cd8ec <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xc40>
1006cd8ac:     	ldr	x8, [x27]
1006cd8b0:     	subs	x8, x8, #0x1
1006cd8b4:     	str	x8, [x27]
1006cd8b8:     	b.ne	0x1006cd8d0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xc24>
1006cd8bc:     	ldr	x8, [x27, #0x8]
1006cd8c0:     	ldr	x8, [x8, #0x30]
1006cd8c4:     	mov	x0, x27
1006cd8c8:     	blr	x8
1006cd8cc:     	ldr	x8, [x27]
1006cd8d0:     	subs	x8, x8, #0x1
1006cd8d4:     	str	x8, [x27]
1006cd8d8:     	b.ne	0x1006cd8ec <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xc40>
1006cd8dc:     	ldr	x8, [x27, #0x8]
1006cd8e0:     	ldr	x8, [x8, #0x30]
1006cd8e4:     	mov	x0, x27
1006cd8e8:     	blr	x8
1006cd8ec:     	bl	0x1006ce04c <_module_var_accessor_backend$services$canvas_collaboration$host_ports$random>
1006cd8f0:     	cbz	x0, 0x1006cdf00 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1254>
1006cd8f4:     	mov	x1, x0
1006cd8f8:     	mov	w26, #0x2a              ; =42
1006cd8fc:     	str	w26, [x21, #0x28]
1006cd900:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cd904:     	ldr	x2, [x8, #0xb38]
1006cd908:     	mov	x0, x20
1006cd90c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006cd910:     	adrp	x27, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cd914:     	cbz	x0, 0x1006cd9c8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xd1c>
1006cd918:     	mov	x25, x0
1006cd91c:     	str	w26, [x21, #0x28]
1006cd920:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cd924:     	ldr	x2, [x8, #0xb40]
1006cd928:     	mov	x0, x20
1006cd92c:     	mov	x1, x25
1006cd930:     	mov	x3, x24
1006cd934:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006cd938:     	ldr	x8, [x25]
1006cd93c:     	subs	x8, x8, #0x1
1006cd940:     	str	x8, [x25]
1006cd944:     	b.ne	0x1006cd960 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xcb4>
1006cd948:     	ldr	x8, [x25, #0x8]
1006cd94c:     	ldr	x8, [x8, #0x30]
1006cd950:     	mov	x26, x0
1006cd954:     	mov	x0, x25
1006cd958:     	blr	x8
1006cd95c:     	mov	x0, x26
1006cd960:     	cbz	x0, 0x1006cd9c8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xd1c>
1006cd964:     	ldr	x8, [x0]
1006cd968:     	subs	x8, x8, #0x1
1006cd96c:     	str	x8, [x0]
1006cd970:     	b.ne	0x1006cd980 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xcd4>
1006cd974:     	ldr	x8, [x0, #0x8]
1006cd978:     	ldr	x8, [x8, #0x30]
1006cd97c:     	blr	x8
1006cd980:     	ldr	x0, [x20, #0x38]
1006cd984:     	bl	0x1006ca138 <_popFrameStack>
1006cd988:     	ldr	x8, [x24]
1006cd98c:     	add	x8, x8, #0x1
1006cd990:     	str	x8, [x24]
1006cd994:     	ldr	x8, [x23]
1006cd998:     	subs	x8, x8, #0x1
1006cd99c:     	str	x8, [x23]
1006cd9a0:     	b.eq	0x1006cd9f0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xd44>
1006cd9a4:     	ldr	x8, [x22]
1006cd9a8:     	subs	x8, x8, #0x1
1006cd9ac:     	str	x8, [x22]
1006cd9b0:     	b.eq	0x1006cda10 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xd64>
1006cd9b4:     	ldr	x8, [x24]
1006cd9b8:     	subs	x8, x8, #0x1
1006cd9bc:     	str	x8, [x24]
1006cd9c0:     	b.ne	0x1006cdd60 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x10b4>
1006cd9c4:     	b	0x1006cda30 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xd84>
1006cd9c8:     	ldr	q0, [x20, #0x60]
1006cd9cc:     	stur	q0, [x29, #-0x80]
1006cd9d0:     	ldr	x8, [x20, #0x70]
1006cd9d4:     	stur	x8, [x29, #-0x70]
1006cd9d8:     	stp	xzr, xzr, [x28, #0x8]
1006cd9dc:     	str	xzr, [x28]
1006cd9e0:     	mov	w1, #0x2a               ; =42
1006cd9e4:     	mov	x25, x8
1006cd9e8:     	cbnz	x8, 0x1006cd1b0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x504>
1006cd9ec:     	b	0x1006cdb70 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xec4>
1006cd9f0:     	ldr	x8, [x23, #0x8]
1006cd9f4:     	ldr	x8, [x8, #0x30]
1006cd9f8:     	mov	x0, x23
1006cd9fc:     	blr	x8
1006cda00:     	ldr	x8, [x22]
1006cda04:     	subs	x8, x8, #0x1
1006cda08:     	str	x8, [x22]
1006cda0c:     	b.ne	0x1006cd9b4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xd08>
1006cda10:     	ldr	x8, [x22, #0x8]
1006cda14:     	ldr	x8, [x8, #0x30]
1006cda18:     	mov	x0, x22
1006cda1c:     	blr	x8
1006cda20:     	ldr	x8, [x24]
1006cda24:     	subs	x8, x8, #0x1
1006cda28:     	str	x8, [x24]
1006cda2c:     	b.ne	0x1006cdd60 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x10b4>
1006cda30:     	ldr	x8, [x24, #0x8]
1006cda34:     	ldr	x8, [x8, #0x30]
1006cda38:     	mov	x0, x24
1006cda3c:     	blr	x8
1006cda40:     	b	0x1006cdd60 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x10b4>
1006cda44:     	str	xzr, [x20, #0x90]
1006cda48:     	mov	x0, x20
1006cda4c:     	bl	0x1006ccbfc <_SET_CURRENT_EXCEPTION_TYPE0>
1006cda50:     	ldr	x8, [x20, #0x60]
1006cda54:     	ldr	x22, [sp, #0x28]
1006cda58:     	stur	x8, [x29, #-0x80]
1006cda5c:     	ldur	q0, [x20, #0x68]
1006cda60:     	sub	x8, x29, #0x80
1006cda64:     	stur	q0, [x8, #0x8]
1006cda68:     	stp	xzr, xzr, [x28]
1006cda6c:     	str	xzr, [x28, #0x10]
1006cda70:     	adrp	x27, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cda74:     	ldur	q0, [x29, #-0x80]
1006cda78:     	str	q0, [sp, #0x90]
1006cda7c:     	ldur	x8, [x29, #-0x70]
1006cda80:     	str	x8, [sp, #0xa0]
1006cda84:     	stp	xzr, xzr, [x29, #-0x78]
1006cda88:     	stur	xzr, [x29, #-0x80]
1006cda8c:     	ldr	x8, [x25]
1006cda90:     	subs	x8, x8, #0x1
1006cda94:     	str	x8, [x25]
1006cda98:     	b.eq	0x1006cdb0c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xe60>
1006cda9c:     	ldr	x8, [x24]
1006cdaa0:     	subs	x8, x8, #0x1
1006cdaa4:     	str	x8, [x24]
1006cdaa8:     	b.eq	0x1006cdb2c <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xe80>
1006cdaac:     	cbz	x26, 0x1006cdb40 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xe94>
1006cdab0:     	ldr	x8, [x26]
1006cdab4:     	subs	x8, x8, #0x1
1006cdab8:     	str	x8, [x26]
1006cdabc:     	b.ne	0x1006cdad0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xe24>
1006cdac0:     	ldr	x8, [x26, #0x8]
1006cdac4:     	ldr	x8, [x8, #0x30]
1006cdac8:     	mov	x0, x26
1006cdacc:     	blr	x8
1006cdad0:     	ldr	q0, [sp, #0x90]
1006cdad4:     	str	q0, [sp, #0x70]
1006cdad8:     	ldr	x8, [sp, #0xa0]
1006cdadc:     	str	x8, [sp, #0x80]
1006cdae0:     	stp	xzr, xzr, [x29, #-0x78]
1006cdae4:     	stur	xzr, [x29, #-0x80]
1006cdae8:     	ldr	x8, [x26]
1006cdaec:     	subs	x8, x8, #0x1
1006cdaf0:     	str	x8, [x26]
1006cdaf4:     	b.ne	0x1006cdb50 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xea4>
1006cdaf8:     	ldr	x8, [x26, #0x8]
1006cdafc:     	ldr	x8, [x8, #0x30]
1006cdb00:     	mov	x0, x26
1006cdb04:     	blr	x8
1006cdb08:     	b	0x1006cdb50 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xea4>
1006cdb0c:     	ldr	x8, [x25, #0x8]
1006cdb10:     	ldr	x8, [x8, #0x30]
1006cdb14:     	mov	x0, x25
1006cdb18:     	blr	x8
1006cdb1c:     	ldr	x8, [x24]
1006cdb20:     	subs	x8, x8, #0x1
1006cdb24:     	str	x8, [x24]
1006cdb28:     	b.ne	0x1006cdaac <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xe00>
1006cdb2c:     	ldr	x8, [x24, #0x8]
1006cdb30:     	ldr	x8, [x8, #0x30]
1006cdb34:     	mov	x0, x24
1006cdb38:     	blr	x8
1006cdb3c:     	cbnz	x26, 0x1006cdab0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xe04>
1006cdb40:     	ldr	q0, [sp, #0x90]
1006cdb44:     	str	q0, [sp, #0x70]
1006cdb48:     	ldr	x8, [sp, #0xa0]
1006cdb4c:     	str	x8, [sp, #0x80]
1006cdb50:     	mov	x24, #0x0               ; =0
1006cdb54:     	ldr	q0, [sp, #0x70]
1006cdb58:     	stur	q0, [x29, #-0x80]
1006cdb5c:     	ldr	x8, [sp, #0x80]
1006cdb60:     	stur	x8, [x29, #-0x70]
1006cdb64:     	mov	w1, #0x29               ; =41
1006cdb68:     	mov	x25, x8
1006cdb6c:     	cbnz	x8, 0x1006cd1b0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x504>
1006cdb70:     	mov	x0, x21
1006cdb74:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006cdb78:     	ldur	x8, [x29, #-0x70]
1006cdb7c:     	cbz	x8, 0x1006cdba8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xefc>
1006cdb80:     	ldr	x9, [x8]
1006cdb84:     	subs	x9, x9, #0x1
1006cdb88:     	str	x9, [x8]
1006cdb8c:     	b.ne	0x1006cdba8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xefc>
1006cdb90:     	ldr	x9, [x8, #0x8]
1006cdb94:     	ldr	x9, [x9, #0x30]
1006cdb98:     	mov	x25, x0
1006cdb9c:     	mov	x0, x8
1006cdba0:     	blr	x9
1006cdba4:     	mov	x0, x25
1006cdba8:     	stur	x0, [x29, #-0x70]
1006cdbac:     	stp	x22, x24, [sp, #0x10]
1006cdbb0:     	stp	x19, x23, [sp]
1006cdbb4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006cdbb8:     	add	x1, x1, #0xc2b
1006cdbbc:     	mov	x0, x21
1006cdbc0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006cdbc4:     	ldr	x0, [x27, #0xa10]
1006cdbc8:     	cmp	x21, x0
1006cdbcc:     	b.ne	0x1006cdbf0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xf44>
1006cdbd0:     	ldr	x8, [x0]
1006cdbd4:     	subs	x8, x8, #0x1
1006cdbd8:     	str	x8, [x0]
1006cdbdc:     	b.ne	0x1006cdbec <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xf40>
1006cdbe0:     	ldr	x8, [x0, #0x8]
1006cdbe4:     	ldr	x8, [x8, #0x30]
1006cdbe8:     	blr	x8
1006cdbec:     	str	xzr, [x27, #0xa10]
1006cdbf0:     	ldr	x8, [x20, #0x38]
1006cdbf4:     	ldr	x9, [x8, #0x8]
1006cdbf8:     	ldp	x21, x9, [x9, #0x28]
1006cdbfc:     	str	x9, [x8, #0x8]
1006cdc00:     	mov	w8, #-0x1               ; =-1
1006cdc04:     	str	w8, [x21, #0x40]
1006cdc08:     	ldr	x0, [x21, #0x10]
1006cdc0c:     	cbz	x0, 0x1006cdc24 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xf78>
1006cdc10:     	str	xzr, [x21, #0x10]
1006cdc14:     	ldr	x8, [x0]
1006cdc18:     	subs	x8, x8, #0x1
1006cdc1c:     	str	x8, [x0]
1006cdc20:     	b.eq	0x1006cdda4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x10f8>
1006cdc24:     	ldr	x8, [x21]
1006cdc28:     	subs	x8, x8, #0x1
1006cdc2c:     	str	x8, [x21]
1006cdc30:     	b.ne	0x1006cdc44 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xf98>
1006cdc34:     	ldr	x8, [x21, #0x8]
1006cdc38:     	ldr	x8, [x8, #0x30]
1006cdc3c:     	mov	x0, x21
1006cdc40:     	blr	x8
1006cdc44:     	str	xzr, [x21, #0x88]
1006cdc48:     	ldur	q0, [x29, #-0x80]
1006cdc4c:     	str	q0, [sp, #0x30]
1006cdc50:     	ldur	x8, [x29, #-0x70]
1006cdc54:     	str	x8, [sp, #0x40]
1006cdc58:     	stp	xzr, xzr, [x29, #-0x80]
1006cdc5c:     	stur	xzr, [x29, #-0x70]
1006cdc60:     	cbz	x23, 0x1006cdc84 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xfd8>
1006cdc64:     	ldr	x8, [x23]
1006cdc68:     	subs	x8, x8, #0x1
1006cdc6c:     	str	x8, [x23]
1006cdc70:     	b.ne	0x1006cdc84 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xfd8>
1006cdc74:     	ldr	x8, [x23, #0x8]
1006cdc78:     	ldr	x8, [x8, #0x30]
1006cdc7c:     	mov	x0, x23
1006cdc80:     	blr	x8
1006cdc84:     	cbz	x22, 0x1006cdca8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xffc>
1006cdc88:     	ldr	x8, [x22]
1006cdc8c:     	subs	x8, x8, #0x1
1006cdc90:     	str	x8, [x22]
1006cdc94:     	b.ne	0x1006cdca8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xffc>
1006cdc98:     	ldr	x8, [x22, #0x8]
1006cdc9c:     	ldr	x8, [x8, #0x30]
1006cdca0:     	mov	x0, x22
1006cdca4:     	blr	x8
1006cdca8:     	cbz	x24, 0x1006cdccc <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1020>
1006cdcac:     	ldr	x8, [x24]
1006cdcb0:     	subs	x8, x8, #0x1
1006cdcb4:     	str	x8, [x24]
1006cdcb8:     	b.ne	0x1006cdccc <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1020>
1006cdcbc:     	ldr	x8, [x24, #0x8]
1006cdcc0:     	ldr	x8, [x8, #0x30]
1006cdcc4:     	mov	x0, x24
1006cdcc8:     	blr	x8
1006cdccc:     	ldr	q0, [sp, #0x30]
1006cdcd0:     	stur	q0, [x29, #-0x80]
1006cdcd4:     	ldr	x8, [sp, #0x40]
1006cdcd8:     	stur	x8, [x29, #-0x70]
1006cdcdc:     	ldr	x8, [x19]
1006cdce0:     	subs	x8, x8, #0x1
1006cdce4:     	str	x8, [x19]
1006cdce8:     	b.ne	0x1006cdcfc <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1050>
1006cdcec:     	ldr	x8, [x19, #0x8]
1006cdcf0:     	ldr	x8, [x8, #0x30]
1006cdcf4:     	mov	x0, x19
1006cdcf8:     	blr	x8
1006cdcfc:     	ldur	x8, [x29, #-0x70]
1006cdd00:     	ldp	x0, x21, [x20, #0x60]
1006cdd04:     	ldr	x19, [x20, #0x70]
1006cdd08:     	ldur	q0, [x29, #-0x80]
1006cdd0c:     	str	q0, [x20, #0x60]
1006cdd10:     	str	x8, [x20, #0x70]
1006cdd14:     	cbz	x0, 0x1006cdd34 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1088>
1006cdd18:     	ldr	x8, [x0]
1006cdd1c:     	subs	x8, x8, #0x1
1006cdd20:     	str	x8, [x0]
1006cdd24:     	b.ne	0x1006cdd34 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1088>
1006cdd28:     	ldr	x8, [x0, #0x8]
1006cdd2c:     	ldr	x8, [x8, #0x30]
1006cdd30:     	blr	x8
1006cdd34:     	cbz	x21, 0x1006cdd58 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x10ac>
1006cdd38:     	ldr	x8, [x21]
1006cdd3c:     	subs	x8, x8, #0x1
1006cdd40:     	str	x8, [x21]
1006cdd44:     	b.ne	0x1006cdd58 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x10ac>
1006cdd48:     	ldr	x8, [x21, #0x8]
1006cdd4c:     	ldr	x8, [x8, #0x30]
1006cdd50:     	mov	x0, x21
1006cdd54:     	blr	x8
1006cdd58:     	mov	x24, #0x0               ; =0
1006cdd5c:     	cbz	x19, 0x1006cdd80 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x10d4>
1006cdd60:     	ldr	x8, [x19]
1006cdd64:     	subs	x8, x8, #0x1
1006cdd68:     	str	x8, [x19]
1006cdd6c:     	b.ne	0x1006cdd80 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x10d4>
1006cdd70:     	ldr	x8, [x19, #0x8]
1006cdd74:     	ldr	x8, [x8, #0x30]
1006cdd78:     	mov	x0, x19
1006cdd7c:     	blr	x8
1006cdd80:     	mov	x0, x24
1006cdd84:     	ldp	x29, x30, [sp, #0x150]
1006cdd88:     	ldp	x20, x19, [sp, #0x140]
1006cdd8c:     	ldp	x22, x21, [sp, #0x130]
1006cdd90:     	ldp	x24, x23, [sp, #0x120]
1006cdd94:     	ldp	x26, x25, [sp, #0x110]
1006cdd98:     	ldp	x28, x27, [sp, #0x100]
1006cdd9c:     	add	sp, sp, #0x160
1006cdda0:     	ret
1006cdda4:     	ldr	x8, [x0, #0x8]
1006cdda8:     	ldr	x8, [x8, #0x30]
1006cddac:     	blr	x8
1006cddb0:     	ldr	x8, [x21]
1006cddb4:     	subs	x8, x8, #0x1
1006cddb8:     	str	x8, [x21]
1006cddbc:     	b.ne	0x1006cdc44 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xf98>
1006cddc0:     	b	0x1006cdc34 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xf88>
1006cddc4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cddc8:     	ldr	x1, [x8, #0xb08]
1006cddcc:     	bl	0x1006c9f84 <_GET_STRING_DICT_VALUE>
1006cddd0:     	mov	x1, x0
1006cddd4:     	b	0x1006cde00 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1154>
1006cddd8:     	adrp	x24, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cdddc:     	add	x24, x24, #0xa18
1006cdde0:     	ldr	x1, [x24, #0xf0]
1006cdde4:     	ldr	x2, [x1, #0x18]
1006cdde8:     	mov	x0, x22
1006cddec:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006cddf0:     	str	x0, [x24]
1006cddf4:     	tbnz	x0, #0x3f, 0x1006cde04 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1158>
1006cddf8:     	add	x8, x23, x0, lsl #4
1006cddfc:     	ldr	x1, [x8, #0x8]
1006cde00:     	cbnz	x1, 0x1006cce60 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1b4>
1006cde04:     	sub	x1, x29, #0x80
1006cde08:     	sub	x2, x29, #0xa0
1006cde0c:     	mov	x0, x20
1006cde10:     	bl	0x102496968 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports.cold.1>
1006cde14:     	tbnz	w0, #0x0, 0x1006ccfac <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x300>
1006cde18:     	ldur	x1, [x29, #-0xa0]
1006cde1c:     	b	0x1006cce60 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1b4>
1006cde20:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cde24:     	ldr	x2, [x8, #0xa80]
1006cde28:     	sub	x1, x29, #0x80
1006cde2c:     	mov	x0, x20
1006cde30:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006cde34:     	ldr	x8, [x22]
1006cde38:     	subs	x8, x8, #0x1
1006cde3c:     	str	x8, [x22]
1006cde40:     	b.ne	0x1006cd140 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x494>
1006cde44:     	b	0x1006cd130 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x484>
1006cde48:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cde4c:     	ldr	x9, [x9, #0x1c0]
1006cde50:     	ldr	x0, [x9]
1006cde54:     	ldr	x8, [x8, #0x18]
1006cde58:     	str	x8, [sp]
1006cde5c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006cde60:     	add	x1, x1, #0x981
1006cde64:     	bl	0x102592940 <dyld_stub_binder+0x102592940>
1006cde68:     	ldr	x8, [x24]
1006cde6c:     	subs	x8, x8, #0x1
1006cde70:     	str	x8, [x24]
1006cde74:     	b.eq	0x1006cdebc <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x1210>
1006cde78:     	mov	x24, #0x0               ; =0
1006cde7c:     	b	0x1006cceb4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x208>
1006cde80:     	sub	x1, x29, #0x80
1006cde84:     	sub	x2, x29, #0xa0
1006cde88:     	mov	x0, x20
1006cde8c:     	bl	0x102496bf0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports.cold.5>
1006cde90:     	ldur	x22, [x29, #-0xa0]
1006cde94:     	b	0x1006cd284 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x5d8>
1006cde98:     	sub	x1, x29, #0x80
1006cde9c:     	sub	x2, x29, #0xa0
1006cdea0:     	mov	x0, x20
1006cdea4:     	bl	0x102496b74 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports.cold.4>
1006cdea8:     	ldur	x22, [x29, #-0xa0]
1006cdeac:     	b	0x1006cd284 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x5d8>
1006cdeb0:     	sub	x1, x29, #0x80
1006cdeb4:     	bl	0x102496b08 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports.cold.3>
1006cdeb8:     	b	0x1006cd284 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x5d8>
1006cdebc:     	ldr	x8, [x24, #0x8]
1006cdec0:     	ldr	x8, [x8, #0x30]
1006cdec4:     	mov	x0, x24
1006cdec8:     	blr	x8
1006cdecc:     	mov	x24, #0x0               ; =0
1006cded0:     	b	0x1006cceb4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x208>
1006cded4:     	mov	w1, #0x25               ; =37
1006cded8:     	ldur	x8, [x29, #-0x70]
1006cdedc:     	cbnz	x8, 0x1006cd218 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x56c>
1006cdee0:     	b	0x1006cd144 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x498>
1006cdee4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cdee8:     	ldr	x2, [x8, #0xb18]
1006cdeec:     	sub	x1, x29, #0x80
1006cdef0:     	mov	x0, x20
1006cdef4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006cdef8:     	mov	w1, #0x28               ; =40
1006cdefc:     	b	0x1006cd144 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x498>
1006cdf00:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cdf04:     	ldr	x2, [x8, #0xb30]
1006cdf08:     	sub	x1, x29, #0x80
1006cdf0c:     	mov	x0, x20
1006cdf10:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006cdf14:     	mov	w1, #0x2a               ; =42
1006cdf18:     	adrp	x27, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cdf1c:     	ldur	x25, [x29, #-0x70]
1006cdf20:     	cbnz	x25, 0x1006cd1b0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0x504>
1006cdf24:     	b	0x1006cdb70 <_impl_backend$services$canvas_collaboration$host_ports$$$function__3_candidate_ports+0xec4>

00000001006ce214 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict>:
1006ce214:     	sub	sp, sp, #0xf0
1006ce218:     	stp	x28, x27, [sp, #0x90]
1006ce21c:     	stp	x26, x25, [sp, #0xa0]
1006ce220:     	stp	x24, x23, [sp, #0xb0]
1006ce224:     	stp	x22, x21, [sp, #0xc0]
1006ce228:     	stp	x20, x19, [sp, #0xd0]
1006ce22c:     	stp	x29, x30, [sp, #0xe0]
1006ce230:     	add	x29, sp, #0xe0
1006ce234:     	mov	x20, x0
1006ce238:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ce23c:     	ldr	x8, [x8, #0x10]
1006ce240:     	ldr	x8, [x8]
1006ce244:     	stur	x8, [x29, #-0x58]
1006ce248:     	ldr	x19, [x2]
1006ce24c:     	stp	xzr, xzr, [sp, #0x50]
1006ce250:     	str	xzr, [sp, #0x60]
1006ce254:     	mov	x1, #0x0                ; =0
1006ce258:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1006ce25c:     	mov	x21, x0
1006ce260:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ce264:     	ldr	x22, [x28, #0xa30]
1006ce268:     	cbz	x22, 0x1006ce2a8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x94>
1006ce26c:     	ldr	x8, [x22]
1006ce270:     	cmp	x8, #0x2
1006ce274:     	b.lt	0x1006ce284 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x70>
1006ce278:     	sub	x8, x8, #0x1
1006ce27c:     	str	x8, [x22]
1006ce280:     	b	0x1006ce2a8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x94>
1006ce284:     	ldr	x9, [x22, #0x10]
1006ce288:     	cbz	x9, 0x1006ce2d0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0xbc>
1006ce28c:     	subs	x8, x8, #0x1
1006ce290:     	str	x8, [x22]
1006ce294:     	b.ne	0x1006ce2a8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x94>
1006ce298:     	ldr	x8, [x22, #0x8]
1006ce29c:     	ldr	x8, [x8, #0x30]
1006ce2a0:     	mov	x0, x22
1006ce2a4:     	blr	x8
1006ce2a8:     	adrp	x23, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ce2ac:     	add	x23, x23, #0x9e0
1006ce2b0:     	ldr	x1, [x23]
1006ce2b4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006ce2b8:     	ldr	x2, [x8, #0x9a0]
1006ce2bc:     	mov	x0, x20
1006ce2c0:     	mov	w3, #0x48               ; =72
1006ce2c4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006ce2c8:     	mov	x22, x0
1006ce2cc:     	str	x0, [x23, #0x50]
1006ce2d0:     	ldr	x9, [x20, #0x38]
1006ce2d4:     	add	x10, x22, #0x58
1006ce2d8:     	ldr	x8, [x9, #0x8]
1006ce2dc:     	str	x8, [x22, #0x88]
1006ce2e0:     	str	x10, [x9, #0x8]
1006ce2e4:     	cbz	x8, 0x1006ce330 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x11c>
1006ce2e8:     	ldrb	w9, [x8, #0x45]
1006ce2ec:     	cmp	w9, #0x1
1006ce2f0:     	b.eq	0x1006ce310 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0xfc>
1006ce2f4:     	ldr	x9, [x8, #0x38]
1006ce2f8:     	ldr	x10, [x8, #0x20]
1006ce2fc:     	ldrsw	x11, [x10, #0xa8]
1006ce300:     	add	x10, x10, x11, lsl #1
1006ce304:     	add	x10, x10, #0xb8
1006ce308:     	cmp	x9, x10
1006ce30c:     	b.lo	0x1006ce330 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x11c>
1006ce310:     	ldr	x9, [x22, #0x80]
1006ce314:     	cbz	x9, 0x1006ce330 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x11c>
1006ce318:     	ldr	x8, [x8, #0x28]
1006ce31c:     	str	x8, [x9, #0x10]
1006ce320:     	cbz	x8, 0x1006ce330 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x11c>
1006ce324:     	ldr	x9, [x8]
1006ce328:     	add	x9, x9, #0x1
1006ce32c:     	str	x9, [x8]
1006ce330:     	str	wzr, [x22, #0x40]
1006ce334:     	ldr	x8, [x22]
1006ce338:     	add	x8, x8, #0x1
1006ce33c:     	str	x8, [x22]
1006ce340:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ce344:     	add	x8, x8, #0xb48
1006ce348:     	ldp	x23, x2, [x8]
1006ce34c:     	mov	x0, x20
1006ce350:     	mov	x1, x21
1006ce354:     	bl	0x1006cec18 <_LOOKUP_SUBSCRIPT>
1006ce358:     	cbnz	x0, 0x1006ce654 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x440>
1006ce35c:     	mov	x23, #0x0               ; =0
1006ce360:     	mov	x24, #0x0               ; =0
1006ce364:     	mov	x25, #0x0               ; =0
1006ce368:     	ldr	q0, [x20, #0x60]
1006ce36c:     	str	q0, [sp, #0x50]
1006ce370:     	ldr	x8, [x20, #0x70]
1006ce374:     	str	x8, [sp, #0x60]
1006ce378:     	stp	xzr, xzr, [x20, #0x68]
1006ce37c:     	str	xzr, [x20, #0x60]
1006ce380:     	mov	w1, #0x3e               ; =62
1006ce384:     	ldr	x26, [sp, #0x60]
1006ce388:     	cbz	x26, 0x1006ce3bc <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x1a8>
1006ce38c:     	ldr	x8, [x26, #0x18]
1006ce390:     	cmp	x8, x22
1006ce394:     	b.eq	0x1006ce3f8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x1e4>
1006ce398:     	mov	x0, x22
1006ce39c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ce3a0:     	str	x26, [x0, #0x10]
1006ce3a4:     	ldr	x8, [x26]
1006ce3a8:     	add	x8, x8, #0x1
1006ce3ac:     	str	x8, [x26]
1006ce3b0:     	ldr	x8, [sp, #0x60]
1006ce3b4:     	cbnz	x8, 0x1006ce3cc <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x1b8>
1006ce3b8:     	b	0x1006ce3f4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x1e0>
1006ce3bc:     	mov	x0, x22
1006ce3c0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ce3c4:     	ldr	x8, [sp, #0x60]
1006ce3c8:     	cbz	x8, 0x1006ce3f4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x1e0>
1006ce3cc:     	ldr	x9, [x8]
1006ce3d0:     	subs	x9, x9, #0x1
1006ce3d4:     	str	x9, [x8]
1006ce3d8:     	b.ne	0x1006ce3f4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x1e0>
1006ce3dc:     	ldr	x9, [x8, #0x8]
1006ce3e0:     	ldr	x9, [x9, #0x30]
1006ce3e4:     	mov	x26, x0
1006ce3e8:     	mov	x0, x8
1006ce3ec:     	blr	x9
1006ce3f0:     	mov	x0, x26
1006ce3f4:     	str	x0, [sp, #0x60]
1006ce3f8:     	stp	x25, x24, [sp, #0x38]
1006ce3fc:     	str	x23, [sp, #0x30]
1006ce400:     	movi.2d	v0, #0000000000000000
1006ce404:     	stp	q0, q0, [sp, #0x10]
1006ce408:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
1006ce40c:     	add	x1, x1, #0x2c8
1006ce410:     	stp	x19, x21, [sp]
1006ce414:     	mov	x0, x22
1006ce418:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006ce41c:     	ldr	x0, [x28, #0xa30]
1006ce420:     	cmp	x22, x0
1006ce424:     	b.ne	0x1006ce448 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x234>
1006ce428:     	ldr	x8, [x0]
1006ce42c:     	subs	x8, x8, #0x1
1006ce430:     	str	x8, [x0]
1006ce434:     	b.ne	0x1006ce444 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x230>
1006ce438:     	ldr	x8, [x0, #0x8]
1006ce43c:     	ldr	x8, [x8, #0x30]
1006ce440:     	blr	x8
1006ce444:     	str	xzr, [x28, #0xa30]
1006ce448:     	ldr	x8, [x20, #0x38]
1006ce44c:     	ldr	x9, [x8, #0x8]
1006ce450:     	ldp	x22, x9, [x9, #0x28]
1006ce454:     	str	x9, [x8, #0x8]
1006ce458:     	mov	w8, #-0x1               ; =-1
1006ce45c:     	str	w8, [x22, #0x40]
1006ce460:     	ldr	x0, [x22, #0x10]
1006ce464:     	cbz	x0, 0x1006ce47c <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x268>
1006ce468:     	str	xzr, [x22, #0x10]
1006ce46c:     	ldr	x8, [x0]
1006ce470:     	subs	x8, x8, #0x1
1006ce474:     	str	x8, [x0]
1006ce478:     	b.eq	0x1006ce634 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x420>
1006ce47c:     	ldr	x8, [x22]
1006ce480:     	subs	x8, x8, #0x1
1006ce484:     	str	x8, [x22]
1006ce488:     	b.ne	0x1006ce49c <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x288>
1006ce48c:     	ldr	x8, [x22, #0x8]
1006ce490:     	ldr	x8, [x8, #0x30]
1006ce494:     	mov	x0, x22
1006ce498:     	blr	x8
1006ce49c:     	str	xzr, [x22, #0x88]
1006ce4a0:     	ldr	q0, [sp, #0x50]
1006ce4a4:     	str	q0, [sp, #0x70]
1006ce4a8:     	ldr	x8, [sp, #0x60]
1006ce4ac:     	str	x8, [sp, #0x80]
1006ce4b0:     	stp	xzr, xzr, [sp, #0x50]
1006ce4b4:     	str	xzr, [sp, #0x60]
1006ce4b8:     	ldr	x8, [x21]
1006ce4bc:     	subs	x8, x8, #0x1
1006ce4c0:     	str	x8, [x21]
1006ce4c4:     	b.ne	0x1006ce4d8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x2c4>
1006ce4c8:     	ldr	x8, [x21, #0x8]
1006ce4cc:     	ldr	x8, [x8, #0x30]
1006ce4d0:     	mov	x0, x21
1006ce4d4:     	blr	x8
1006ce4d8:     	cbz	x23, 0x1006ce4fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x2e8>
1006ce4dc:     	ldr	x8, [x23]
1006ce4e0:     	subs	x8, x8, #0x1
1006ce4e4:     	str	x8, [x23]
1006ce4e8:     	b.ne	0x1006ce4fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x2e8>
1006ce4ec:     	ldr	x8, [x23, #0x8]
1006ce4f0:     	ldr	x8, [x8, #0x30]
1006ce4f4:     	mov	x0, x23
1006ce4f8:     	blr	x8
1006ce4fc:     	cbz	x25, 0x1006ce520 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x30c>
1006ce500:     	ldr	x8, [x25]
1006ce504:     	subs	x8, x8, #0x1
1006ce508:     	str	x8, [x25]
1006ce50c:     	b.ne	0x1006ce520 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x30c>
1006ce510:     	ldr	x8, [x25, #0x8]
1006ce514:     	ldr	x8, [x8, #0x30]
1006ce518:     	mov	x0, x25
1006ce51c:     	blr	x8
1006ce520:     	cbz	x24, 0x1006ce544 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x330>
1006ce524:     	ldr	x8, [x24]
1006ce528:     	subs	x8, x8, #0x1
1006ce52c:     	str	x8, [x24]
1006ce530:     	b.ne	0x1006ce544 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x330>
1006ce534:     	ldr	x8, [x24, #0x8]
1006ce538:     	ldr	x8, [x8, #0x30]
1006ce53c:     	mov	x0, x24
1006ce540:     	blr	x8
1006ce544:     	ldr	q0, [sp, #0x70]
1006ce548:     	str	q0, [sp, #0x50]
1006ce54c:     	ldr	x8, [sp, #0x80]
1006ce550:     	str	x8, [sp, #0x60]
1006ce554:     	ldr	x8, [x19]
1006ce558:     	subs	x8, x8, #0x1
1006ce55c:     	str	x8, [x19]
1006ce560:     	b.ne	0x1006ce574 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x360>
1006ce564:     	ldr	x8, [x19, #0x8]
1006ce568:     	ldr	x8, [x8, #0x30]
1006ce56c:     	mov	x0, x19
1006ce570:     	blr	x8
1006ce574:     	ldr	x8, [sp, #0x60]
1006ce578:     	ldp	x0, x21, [x20, #0x60]
1006ce57c:     	ldr	x19, [x20, #0x70]
1006ce580:     	ldr	q0, [sp, #0x50]
1006ce584:     	str	q0, [x20, #0x60]
1006ce588:     	str	x8, [x20, #0x70]
1006ce58c:     	cbz	x0, 0x1006ce5ac <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x398>
1006ce590:     	ldr	x8, [x0]
1006ce594:     	subs	x8, x8, #0x1
1006ce598:     	str	x8, [x0]
1006ce59c:     	b.ne	0x1006ce5ac <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x398>
1006ce5a0:     	ldr	x8, [x0, #0x8]
1006ce5a4:     	ldr	x8, [x8, #0x30]
1006ce5a8:     	blr	x8
1006ce5ac:     	cbz	x21, 0x1006ce5d0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x3bc>
1006ce5b0:     	ldr	x8, [x21]
1006ce5b4:     	subs	x8, x8, #0x1
1006ce5b8:     	str	x8, [x21]
1006ce5bc:     	b.ne	0x1006ce5d0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x3bc>
1006ce5c0:     	ldr	x8, [x21, #0x8]
1006ce5c4:     	ldr	x8, [x8, #0x30]
1006ce5c8:     	mov	x0, x21
1006ce5cc:     	blr	x8
1006ce5d0:     	mov	x24, #0x0               ; =0
1006ce5d4:     	cbz	x19, 0x1006ce5f8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x3e4>
1006ce5d8:     	ldr	x8, [x19]
1006ce5dc:     	subs	x8, x8, #0x1
1006ce5e0:     	str	x8, [x19]
1006ce5e4:     	b.ne	0x1006ce5f8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x3e4>
1006ce5e8:     	ldr	x8, [x19, #0x8]
1006ce5ec:     	ldr	x8, [x8, #0x30]
1006ce5f0:     	mov	x0, x19
1006ce5f4:     	blr	x8
1006ce5f8:     	ldur	x8, [x29, #-0x58]
1006ce5fc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ce600:     	ldr	x9, [x9, #0x10]
1006ce604:     	ldr	x9, [x9]
1006ce608:     	cmp	x9, x8
1006ce60c:     	b.ne	0x1006cec14 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0xa00>
1006ce610:     	mov	x0, x24
1006ce614:     	ldp	x29, x30, [sp, #0xe0]
1006ce618:     	ldp	x20, x19, [sp, #0xd0]
1006ce61c:     	ldp	x22, x21, [sp, #0xc0]
1006ce620:     	ldp	x24, x23, [sp, #0xb0]
1006ce624:     	ldp	x26, x25, [sp, #0xa0]
1006ce628:     	ldp	x28, x27, [sp, #0x90]
1006ce62c:     	add	sp, sp, #0xf0
1006ce630:     	ret
1006ce634:     	ldr	x8, [x0, #0x8]
1006ce638:     	ldr	x8, [x8, #0x30]
1006ce63c:     	blr	x8
1006ce640:     	ldr	x8, [x22]
1006ce644:     	subs	x8, x8, #0x1
1006ce648:     	str	x8, [x22]
1006ce64c:     	b.ne	0x1006ce49c <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x288>
1006ce650:     	b	0x1006ce48c <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x278>
1006ce654:     	mov	x25, x0
1006ce658:     	bl	0x1024966e0 <_MAKE_ITERATOR>
1006ce65c:     	mov	x24, x0
1006ce660:     	ldr	x8, [x25]
1006ce664:     	subs	x8, x8, #0x1
1006ce668:     	str	x8, [x25]
1006ce66c:     	b.ne	0x1006ce680 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x46c>
1006ce670:     	ldr	x8, [x25, #0x8]
1006ce674:     	ldr	x8, [x8, #0x30]
1006ce678:     	mov	x0, x25
1006ce67c:     	blr	x8
1006ce680:     	cbz	x24, 0x1006ce804 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x5f0>
1006ce684:     	mov	x0, x24
1006ce688:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
1006ce68c:     	str	x0, [sp, #0x70]
1006ce690:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006ce694:     	ldr	x1, [x8, #0x9a0]
1006ce698:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ce69c:     	add	x8, x8, #0x9c0
1006ce6a0:     	ldr	x2, [x8, #0x138]
1006ce6a4:     	ldr	x3, [x8, #0x200]
1006ce6a8:     	ldr	x4, [x8]
1006ce6ac:     	adrp	x0, 0x1006ce000 <_module_var_accessor_backend$services$canvas_collaboration$host_ports$CollaborationError+0xd8>
1006ce6b0:     	add	x0, x0, #0xe80
1006ce6b4:     	add	x5, sp, #0x70
1006ce6b8:     	mov	w6, #0x1                ; =1
1006ce6bc:     	mov	w7, #0x478              ; =1144
1006ce6c0:     	bl	0x102405f44 <_Nuitka_Generator_New>
1006ce6c4:     	mov	x25, x0
1006ce6c8:     	ldr	x8, [x24]
1006ce6cc:     	subs	x8, x8, #0x1
1006ce6d0:     	str	x8, [x24]
1006ce6d4:     	b.ne	0x1006ce6e8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x4d4>
1006ce6d8:     	ldr	x8, [x24, #0x8]
1006ce6dc:     	ldr	x8, [x8, #0x30]
1006ce6e0:     	mov	x0, x24
1006ce6e4:     	blr	x8
1006ce6e8:     	mov	x0, x20
1006ce6ec:     	mov	x1, x23
1006ce6f0:     	mov	x2, x25
1006ce6f4:     	bl	0x10241624c <_UNICODE_JOIN>
1006ce6f8:     	mov	x23, x0
1006ce6fc:     	ldr	x8, [x25]
1006ce700:     	subs	x8, x8, #0x1
1006ce704:     	str	x8, [x25]
1006ce708:     	b.ne	0x1006ce71c <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x508>
1006ce70c:     	ldr	x8, [x25, #0x8]
1006ce710:     	ldr	x8, [x8, #0x30]
1006ce714:     	mov	x0, x25
1006ce718:     	blr	x8
1006ce71c:     	cbz	x23, 0x1006ce360 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x14c>
1006ce720:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ce724:     	ldr	x24, [x8, #0xb58]
1006ce728:     	mov	x0, x20
1006ce72c:     	mov	w1, #0x3                ; =3
1006ce730:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006ce734:     	mov	x25, x0
1006ce738:     	ldr	x8, [x24]
1006ce73c:     	add	x8, x8, #0x1
1006ce740:     	str	x8, [x24]
1006ce744:     	str	x24, [x0, #0x18]
1006ce748:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006ce74c:     	add	x26, x26, #0xf78
1006ce750:     	ldr	x2, [x26, #0x48]
1006ce754:     	mov	x0, x20
1006ce758:     	mov	x1, x19
1006ce75c:     	bl	0x10241882c <_BUILTIN_FORMAT>
1006ce760:     	cbz	x0, 0x1006ce80c <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x5f8>
1006ce764:     	str	x0, [x25, #0x20]
1006ce768:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ce76c:     	ldr	x8, [x8, #0xb60]
1006ce770:     	ldr	x9, [x8]
1006ce774:     	add	x9, x9, #0x1
1006ce778:     	str	x9, [x8]
1006ce77c:     	str	x8, [x25, #0x28]
1006ce780:     	ldr	x0, [x26, #0x48]
1006ce784:     	mov	x1, x25
1006ce788:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
1006ce78c:     	mov	x24, x0
1006ce790:     	ldr	x8, [x25]
1006ce794:     	subs	x8, x8, #0x1
1006ce798:     	str	x8, [x25]
1006ce79c:     	b.ne	0x1006ce7b0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x59c>
1006ce7a0:     	ldr	x8, [x25, #0x8]
1006ce7a4:     	ldr	x8, [x8, #0x30]
1006ce7a8:     	mov	x0, x25
1006ce7ac:     	blr	x8
1006ce7b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ce7b4:     	ldr	x8, [x8, #0x3a0]
1006ce7b8:     	cmp	x23, x8
1006ce7bc:     	b.eq	0x1006ce890 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x67c>
1006ce7c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ce7c4:     	ldr	x8, [x8, #0x380]
1006ce7c8:     	cmp	x23, x8
1006ce7cc:     	b.eq	0x1006ce8fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x6e8>
1006ce7d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ce7d4:     	ldr	x8, [x8, #0x388]
1006ce7d8:     	cmp	x23, x8
1006ce7dc:     	b.eq	0x1006ce8fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x6e8>
1006ce7e0:     	ldr	x8, [x23, #0x8]
1006ce7e4:     	ldr	x9, [x8, #0x60]
1006ce7e8:     	cbz	x9, 0x1006ce854 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x640>
1006ce7ec:     	ldr	x9, [x9, #0x48]
1006ce7f0:     	cbz	x9, 0x1006ce854 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x640>
1006ce7f4:     	mov	x0, x23
1006ce7f8:     	blr	x9
1006ce7fc:     	sxtw	x0, w0
1006ce800:     	b	0x1006ce888 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x674>
1006ce804:     	mov	x23, #0x0               ; =0
1006ce808:     	b	0x1006ce364 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x150>
1006ce80c:     	ldr	q0, [x20, #0x60]
1006ce810:     	str	q0, [sp, #0x50]
1006ce814:     	ldr	x8, [x20, #0x70]
1006ce818:     	str	x8, [sp, #0x60]
1006ce81c:     	stp	xzr, xzr, [x20, #0x68]
1006ce820:     	str	xzr, [x20, #0x60]
1006ce824:     	ldr	x8, [x25]
1006ce828:     	subs	x8, x8, #0x1
1006ce82c:     	str	x8, [x25]
1006ce830:     	b.ne	0x1006ce844 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x630>
1006ce834:     	ldr	x8, [x25, #0x8]
1006ce838:     	ldr	x8, [x8, #0x30]
1006ce83c:     	mov	x0, x25
1006ce840:     	blr	x8
1006ce844:     	mov	x24, #0x0               ; =0
1006ce848:     	mov	x25, #0x0               ; =0
1006ce84c:     	mov	w1, #0x3f               ; =63
1006ce850:     	b	0x1006ce384 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x170>
1006ce854:     	ldr	x9, [x8, #0x70]
1006ce858:     	cbz	x9, 0x1006ce870 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x65c>
1006ce85c:     	ldr	x9, [x9]
1006ce860:     	cbz	x9, 0x1006ce870 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x65c>
1006ce864:     	mov	x0, x23
1006ce868:     	blr	x9
1006ce86c:     	b	0x1006ce888 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x674>
1006ce870:     	ldr	x8, [x8, #0x68]
1006ce874:     	cbz	x8, 0x1006ce890 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x67c>
1006ce878:     	ldr	x8, [x8]
1006ce87c:     	cbz	x8, 0x1006ce890 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x67c>
1006ce880:     	mov	x0, x23
1006ce884:     	blr	x8
1006ce888:     	cmp	x0, #0x1
1006ce88c:     	b.lt	0x1006ce8fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x6e8>
1006ce890:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ce894:     	ldr	x27, [x8, #0xb68]
1006ce898:     	mov	x0, x20
1006ce89c:     	mov	w1, #0x2                ; =2
1006ce8a0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006ce8a4:     	mov	x25, x0
1006ce8a8:     	ldr	x8, [x27]
1006ce8ac:     	add	x8, x8, #0x1
1006ce8b0:     	str	x8, [x27]
1006ce8b4:     	str	x27, [x0, #0x18]
1006ce8b8:     	ldr	x8, [x23]
1006ce8bc:     	add	x8, x8, #0x1
1006ce8c0:     	str	x8, [x23]
1006ce8c4:     	str	x23, [x0, #0x20]
1006ce8c8:     	ldr	x0, [x26, #0x48]
1006ce8cc:     	mov	x1, x25
1006ce8d0:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
1006ce8d4:     	mov	x26, x0
1006ce8d8:     	ldr	x8, [x25]
1006ce8dc:     	subs	x8, x8, #0x1
1006ce8e0:     	str	x8, [x25]
1006ce8e4:     	b.ne	0x1006ce910 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x6fc>
1006ce8e8:     	ldr	x8, [x25, #0x8]
1006ce8ec:     	ldr	x8, [x8, #0x30]
1006ce8f0:     	mov	x0, x25
1006ce8f4:     	blr	x8
1006ce8f8:     	b	0x1006ce910 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x6fc>
1006ce8fc:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ce900:     	ldr	x26, [x8, #0xb70]
1006ce904:     	ldr	x8, [x26]
1006ce908:     	add	x8, x8, #0x1
1006ce90c:     	str	x8, [x26]
1006ce910:     	mov	x0, x24
1006ce914:     	mov	x1, x26
1006ce918:     	bl	0x102576b5c <_BINARY_OPERATION_ADD_OBJECT_UNICODE_UNICODE>
1006ce91c:     	mov	x25, x0
1006ce920:     	ldr	x8, [x24]
1006ce924:     	subs	x8, x8, #0x1
1006ce928:     	str	x8, [x24]
1006ce92c:     	b.eq	0x1006ceacc <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x8b8>
1006ce930:     	ldr	x8, [x26]
1006ce934:     	subs	x8, x8, #0x1
1006ce938:     	str	x8, [x26]
1006ce93c:     	b.eq	0x1006ceaec <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x8d8>
1006ce940:     	bl	0x1006cdf28 <_module_var_accessor_backend$services$canvas_collaboration$host_ports$CollaborationError>
1006ce944:     	mov	x24, x0
1006ce948:     	cbz	x0, 0x1006ceb08 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x8f4>
1006ce94c:     	adrp	x27, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ce950:     	add	x27, x27, #0xb78
1006ce954:     	ldp	x8, x1, [x27]
1006ce958:     	str	x8, [sp, #0x48]
1006ce95c:     	mov	x0, x25
1006ce960:     	bl	0x102576b5c <_BINARY_OPERATION_ADD_OBJECT_UNICODE_UNICODE>
1006ce964:     	mov	x26, x0
1006ce968:     	ldr	x8, [x27, #0x10]
1006ce96c:     	mov	w9, #0x40               ; =64
1006ce970:     	str	w9, [x22, #0x28]
1006ce974:     	ldr	x9, [sp, #0x48]
1006ce978:     	stp	x9, x0, [sp, #0x70]
1006ce97c:     	str	x8, [sp, #0x80]
1006ce980:     	add	x2, sp, #0x70
1006ce984:     	mov	x0, x20
1006ce988:     	mov	x1, x24
1006ce98c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006ce990:     	mov	x24, x0
1006ce994:     	ldr	x8, [x26]
1006ce998:     	subs	x8, x8, #0x1
1006ce99c:     	str	x8, [x26]
1006ce9a0:     	b.ne	0x1006ce9b4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x7a0>
1006ce9a4:     	ldr	x8, [x26, #0x8]
1006ce9a8:     	ldr	x8, [x8, #0x30]
1006ce9ac:     	mov	x0, x26
1006ce9b0:     	blr	x8
1006ce9b4:     	cbz	x24, 0x1006ceb20 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x90c>
1006ce9b8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ce9bc:     	add	x8, x8, #0xb50
1006ce9c0:     	ldr	x27, [x8, #0x40]
1006ce9c4:     	mov	w0, #0x2                ; =2
1006ce9c8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1006ce9cc:     	mov	x26, x0
1006ce9d0:     	mov	x1, x27
1006ce9d4:     	mov	x2, x19
1006ce9d8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006ce9dc:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ce9e0:     	add	x8, x8, #0xb50
1006ce9e4:     	ldr	x9, [x8, #0x48]
1006ce9e8:     	str	x9, [sp, #0x48]
1006ce9ec:     	ldr	x2, [x8]
1006ce9f0:     	mov	x0, x20
1006ce9f4:     	mov	x1, x21
1006ce9f8:     	bl	0x1006cec18 <_LOOKUP_SUBSCRIPT>
1006ce9fc:     	cbz	x0, 0x1006ceb40 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x92c>
1006cea00:     	mov	x27, x0
1006cea04:     	mov	x0, x26
1006cea08:     	ldr	x1, [sp, #0x48]
1006cea0c:     	mov	x2, x27
1006cea10:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006cea14:     	ldr	x8, [x27]
1006cea18:     	subs	x8, x8, #0x1
1006cea1c:     	str	x8, [x27]
1006cea20:     	b.ne	0x1006cea34 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x820>
1006cea24:     	ldr	x8, [x27, #0x8]
1006cea28:     	ldr	x8, [x8, #0x30]
1006cea2c:     	mov	x0, x27
1006cea30:     	blr	x8
1006cea34:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cea38:     	ldr	x2, [x8, #0xba0]
1006cea3c:     	mov	x0, x20
1006cea40:     	mov	x1, x24
1006cea44:     	mov	x3, x26
1006cea48:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006cea4c:     	mov	x27, x0
1006cea50:     	ldr	x8, [x26]
1006cea54:     	subs	x8, x8, #0x1
1006cea58:     	str	x8, [x26]
1006cea5c:     	b.ne	0x1006cea70 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x85c>
1006cea60:     	ldr	x8, [x26, #0x8]
1006cea64:     	ldr	x8, [x8, #0x30]
1006cea68:     	mov	x0, x26
1006cea6c:     	blr	x8
1006cea70:     	tbz	w27, #0x0, 0x1006ceb80 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x96c>
1006cea74:     	ldr	x0, [x20, #0x38]
1006cea78:     	bl	0x1006ca138 <_popFrameStack>
1006cea7c:     	ldr	x8, [x24]
1006cea80:     	add	x8, x8, #0x1
1006cea84:     	str	x8, [x24]
1006cea88:     	ldr	x8, [x21]
1006cea8c:     	subs	x8, x8, #0x1
1006cea90:     	str	x8, [x21]
1006cea94:     	b.eq	0x1006ceba0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x98c>
1006cea98:     	ldr	x8, [x23]
1006cea9c:     	subs	x8, x8, #0x1
1006ceaa0:     	str	x8, [x23]
1006ceaa4:     	b.eq	0x1006cebc0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x9ac>
1006ceaa8:     	ldr	x8, [x25]
1006ceaac:     	subs	x8, x8, #0x1
1006ceab0:     	str	x8, [x25]
1006ceab4:     	b.eq	0x1006cebe0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x9cc>
1006ceab8:     	ldr	x8, [x24]
1006ceabc:     	subs	x8, x8, #0x1
1006ceac0:     	str	x8, [x24]
1006ceac4:     	b.ne	0x1006ce5d8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x3c4>
1006ceac8:     	b	0x1006cec00 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x9ec>
1006ceacc:     	ldr	x8, [x24, #0x8]
1006cead0:     	ldr	x8, [x8, #0x30]
1006cead4:     	mov	x0, x24
1006cead8:     	blr	x8
1006ceadc:     	ldr	x8, [x26]
1006ceae0:     	subs	x8, x8, #0x1
1006ceae4:     	str	x8, [x26]
1006ceae8:     	b.ne	0x1006ce940 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x72c>
1006ceaec:     	ldr	x8, [x26, #0x8]
1006ceaf0:     	ldr	x8, [x8, #0x30]
1006ceaf4:     	mov	x0, x26
1006ceaf8:     	blr	x8
1006ceafc:     	bl	0x1006cdf28 <_module_var_accessor_backend$services$canvas_collaboration$host_ports$CollaborationError>
1006ceb00:     	mov	x24, x0
1006ceb04:     	cbnz	x0, 0x1006ce94c <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x738>
1006ceb08:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006ceb0c:     	ldr	x2, [x8, #0xb18]
1006ceb10:     	add	x1, sp, #0x50
1006ceb14:     	mov	x0, x20
1006ceb18:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006ceb1c:     	b	0x1006ceb38 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x924>
1006ceb20:     	ldr	q0, [x20, #0x60]
1006ceb24:     	str	q0, [sp, #0x50]
1006ceb28:     	ldr	x8, [x20, #0x70]
1006ceb2c:     	str	x8, [sp, #0x60]
1006ceb30:     	stp	xzr, xzr, [x20, #0x68]
1006ceb34:     	str	xzr, [x20, #0x60]
1006ceb38:     	mov	w1, #0x40               ; =64
1006ceb3c:     	b	0x1006ce384 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x170>
1006ceb40:     	ldr	q0, [x20, #0x60]
1006ceb44:     	str	q0, [sp, #0x50]
1006ceb48:     	ldr	x8, [x20, #0x70]
1006ceb4c:     	str	x8, [sp, #0x60]
1006ceb50:     	stp	xzr, xzr, [x20, #0x68]
1006ceb54:     	str	xzr, [x20, #0x60]
1006ceb58:     	ldr	x8, [x26]
1006ceb5c:     	subs	x8, x8, #0x1
1006ceb60:     	str	x8, [x26]
1006ceb64:     	b.ne	0x1006ceb78 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x964>
1006ceb68:     	ldr	x8, [x26, #0x8]
1006ceb6c:     	ldr	x8, [x8, #0x30]
1006ceb70:     	mov	x0, x26
1006ceb74:     	blr	x8
1006ceb78:     	mov	w1, #0x41               ; =65
1006ceb7c:     	b	0x1006ce384 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x170>
1006ceb80:     	ldr	q0, [x20, #0x60]
1006ceb84:     	str	q0, [sp, #0x50]
1006ceb88:     	ldr	x8, [x20, #0x70]
1006ceb8c:     	str	x8, [sp, #0x60]
1006ceb90:     	stp	xzr, xzr, [x20, #0x68]
1006ceb94:     	str	xzr, [x20, #0x60]
1006ceb98:     	mov	w1, #0x41               ; =65
1006ceb9c:     	b	0x1006ce384 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x170>
1006ceba0:     	ldr	x8, [x21, #0x8]
1006ceba4:     	ldr	x8, [x8, #0x30]
1006ceba8:     	mov	x0, x21
1006cebac:     	blr	x8
1006cebb0:     	ldr	x8, [x23]
1006cebb4:     	subs	x8, x8, #0x1
1006cebb8:     	str	x8, [x23]
1006cebbc:     	b.ne	0x1006ceaa8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x894>
1006cebc0:     	ldr	x8, [x23, #0x8]
1006cebc4:     	ldr	x8, [x8, #0x30]
1006cebc8:     	mov	x0, x23
1006cebcc:     	blr	x8
1006cebd0:     	ldr	x8, [x25]
1006cebd4:     	subs	x8, x8, #0x1
1006cebd8:     	str	x8, [x25]
1006cebdc:     	b.ne	0x1006ceab8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x8a4>
1006cebe0:     	ldr	x8, [x25, #0x8]
1006cebe4:     	ldr	x8, [x8, #0x30]
1006cebe8:     	mov	x0, x25
1006cebec:     	blr	x8
1006cebf0:     	ldr	x8, [x24]
1006cebf4:     	subs	x8, x8, #0x1
1006cebf8:     	str	x8, [x24]
1006cebfc:     	b.ne	0x1006ce5d8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x3c4>
1006cec00:     	ldr	x8, [x24, #0x8]
1006cec04:     	ldr	x8, [x8, #0x30]
1006cec08:     	mov	x0, x24
1006cec0c:     	blr	x8
1006cec10:     	b	0x1006ce5d8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__4_port_conflict+0x3c4>
1006cec14:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001006cf678 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server>:
1006cf678:     	sub	sp, sp, #0x180
1006cf67c:     	stp	x28, x27, [sp, #0x120]
1006cf680:     	stp	x26, x25, [sp, #0x130]
1006cf684:     	stp	x24, x23, [sp, #0x140]
1006cf688:     	stp	x22, x21, [sp, #0x150]
1006cf68c:     	stp	x20, x19, [sp, #0x160]
1006cf690:     	stp	x29, x30, [sp, #0x170]
1006cf694:     	add	x29, sp, #0x170
1006cf698:     	mov	x24, x0
1006cf69c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cf6a0:     	ldr	x8, [x8, #0x10]
1006cf6a4:     	ldr	x8, [x8]
1006cf6a8:     	stur	x8, [x29, #-0x60]
1006cf6ac:     	ldp	x23, x27, [x2]
1006cf6b0:     	ldp	x21, x20, [x2, #0x10]
1006cf6b4:     	ldr	x19, [x2, #0x20]
1006cf6b8:     	stp	xzr, xzr, [sp, #0xb0]
1006cf6bc:     	str	xzr, [sp, #0xc0]
1006cf6c0:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cf6c4:     	ldr	x25, [x28, #0xa40]
1006cf6c8:     	cbz	x25, 0x1006cf708 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x90>
1006cf6cc:     	ldr	x8, [x25]
1006cf6d0:     	cmp	x8, #0x2
1006cf6d4:     	b.lt	0x1006cf6e4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x6c>
1006cf6d8:     	sub	x8, x8, #0x1
1006cf6dc:     	str	x8, [x25]
1006cf6e0:     	b	0x1006cf708 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x90>
1006cf6e4:     	ldr	x9, [x25, #0x10]
1006cf6e8:     	cbz	x9, 0x1006cf730 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xb8>
1006cf6ec:     	subs	x8, x8, #0x1
1006cf6f0:     	str	x8, [x25]
1006cf6f4:     	b.ne	0x1006cf708 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x90>
1006cf6f8:     	ldr	x8, [x25, #0x8]
1006cf6fc:     	ldr	x8, [x8, #0x30]
1006cf700:     	mov	x0, x25
1006cf704:     	blr	x8
1006cf708:     	adrp	x22, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cf70c:     	add	x22, x22, #0x9c8
1006cf710:     	ldr	x1, [x22]
1006cf714:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006cf718:     	ldr	x2, [x8, #0x9a0]
1006cf71c:     	mov	x0, x24
1006cf720:     	mov	w3, #0x38               ; =56
1006cf724:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006cf728:     	mov	x25, x0
1006cf72c:     	str	x0, [x22, #0x78]
1006cf730:     	ldr	x9, [x24, #0x38]
1006cf734:     	add	x10, x25, #0x58
1006cf738:     	ldr	x8, [x9, #0x8]
1006cf73c:     	str	x8, [x25, #0x88]
1006cf740:     	str	x10, [x9, #0x8]
1006cf744:     	cbz	x8, 0x1006cf790 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x118>
1006cf748:     	ldrb	w9, [x8, #0x45]
1006cf74c:     	cmp	w9, #0x1
1006cf750:     	b.eq	0x1006cf770 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xf8>
1006cf754:     	ldr	x9, [x8, #0x38]
1006cf758:     	ldr	x10, [x8, #0x20]
1006cf75c:     	ldrsw	x11, [x10, #0xa8]
1006cf760:     	add	x10, x10, x11, lsl #1
1006cf764:     	add	x10, x10, #0xb8
1006cf768:     	cmp	x9, x10
1006cf76c:     	b.lo	0x1006cf790 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x118>
1006cf770:     	ldr	x9, [x25, #0x80]
1006cf774:     	cbz	x9, 0x1006cf790 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x118>
1006cf778:     	ldr	x8, [x8, #0x28]
1006cf77c:     	str	x8, [x9, #0x10]
1006cf780:     	cbz	x8, 0x1006cf790 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x118>
1006cf784:     	ldr	x9, [x8]
1006cf788:     	add	x9, x9, #0x1
1006cf78c:     	str	x9, [x8]
1006cf790:     	str	wzr, [x25, #0x40]
1006cf794:     	ldr	x8, [x25]
1006cf798:     	add	x8, x8, #0x1
1006cf79c:     	str	x8, [x25]
1006cf7a0:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cf7a4:     	ldr	x22, [x22, #0x3a0]
1006cf7a8:     	cmp	x20, x22
1006cf7ac:     	b.eq	0x1006cf840 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1c8>
1006cf7b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cf7b4:     	ldr	x8, [x8, #0x380]
1006cf7b8:     	cmp	x20, x8
1006cf7bc:     	b.eq	0x1006cf8e0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x268>
1006cf7c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cf7c4:     	ldr	x8, [x8, #0x388]
1006cf7c8:     	cmp	x20, x8
1006cf7cc:     	b.eq	0x1006cf8e0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x268>
1006cf7d0:     	ldr	x8, [x20, #0x8]
1006cf7d4:     	ldr	x9, [x8, #0x60]
1006cf7d8:     	cbz	x9, 0x1006cf7fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x184>
1006cf7dc:     	ldr	x9, [x9, #0x48]
1006cf7e0:     	cbz	x9, 0x1006cf7fc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x184>
1006cf7e4:     	mov	x0, x20
1006cf7e8:     	blr	x9
1006cf7ec:     	sxtw	x0, w0
1006cf7f0:     	cmp	x0, #0x0
1006cf7f4:     	b.gt	0x1006cf840 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1c8>
1006cf7f8:     	b	0x1006cf8b8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x240>
1006cf7fc:     	ldr	x9, [x8, #0x70]
1006cf800:     	cbz	x9, 0x1006cf820 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1a8>
1006cf804:     	ldr	x9, [x9]
1006cf808:     	cbz	x9, 0x1006cf820 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1a8>
1006cf80c:     	mov	x0, x20
1006cf810:     	blr	x9
1006cf814:     	cmp	x0, #0x0
1006cf818:     	b.gt	0x1006cf840 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1c8>
1006cf81c:     	b	0x1006cf8b8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x240>
1006cf820:     	ldr	x8, [x8, #0x68]
1006cf824:     	cbz	x8, 0x1006cf840 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1c8>
1006cf828:     	ldr	x8, [x8]
1006cf82c:     	cbz	x8, 0x1006cf840 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1c8>
1006cf830:     	mov	x0, x20
1006cf834:     	blr	x8
1006cf838:     	cmp	x0, #0x0
1006cf83c:     	b.le	0x1006cf8b8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x240>
1006cf840:     	cmp	x19, x22
1006cf844:     	b.eq	0x1006cf8e0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x268>
1006cf848:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cf84c:     	ldr	x8, [x8, #0x380]
1006cf850:     	cmp	x19, x8
1006cf854:     	b.eq	0x1006cfd0c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x694>
1006cf858:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cf85c:     	ldr	x8, [x8, #0x388]
1006cf860:     	cmp	x19, x8
1006cf864:     	b.eq	0x1006cfd0c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x694>
1006cf868:     	ldr	x8, [x19, #0x8]
1006cf86c:     	ldr	x9, [x8, #0x60]
1006cf870:     	cbz	x9, 0x1006cf894 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x21c>
1006cf874:     	ldr	x9, [x9, #0x48]
1006cf878:     	cbz	x9, 0x1006cf894 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x21c>
1006cf87c:     	mov	x0, x19
1006cf880:     	blr	x9
1006cf884:     	sxtw	x0, w0
1006cf888:     	cmp	x0, #0x0
1006cf88c:     	b.gt	0x1006cf8e0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x268>
1006cf890:     	b	0x1006cfce4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x66c>
1006cf894:     	ldr	x9, [x8, #0x70]
1006cf898:     	cbz	x9, 0x1006cf8c0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x248>
1006cf89c:     	ldr	x9, [x9]
1006cf8a0:     	cbz	x9, 0x1006cf8c0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x248>
1006cf8a4:     	mov	x0, x19
1006cf8a8:     	blr	x9
1006cf8ac:     	cmp	x0, #0x0
1006cf8b0:     	b.gt	0x1006cf8e0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x268>
1006cf8b4:     	b	0x1006cfce4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x66c>
1006cf8b8:     	cbnz	x0, 0x1006cfce8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x670>
1006cf8bc:     	b	0x1006cf8e0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x268>
1006cf8c0:     	ldr	x8, [x8, #0x68]
1006cf8c4:     	cbz	x8, 0x1006cf8e0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x268>
1006cf8c8:     	ldr	x8, [x8]
1006cf8cc:     	cbz	x8, 0x1006cf8e0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x268>
1006cf8d0:     	mov	x0, x19
1006cf8d4:     	blr	x8
1006cf8d8:     	cmp	x0, #0x0
1006cf8dc:     	b.le	0x1006cfce4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x66c>
1006cf8e0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006cf8e4:     	ldr	x0, [x8, #0x9a8]
1006cf8e8:     	ldr	x26, [x0, #0x20]
1006cf8ec:     	ldrb	w8, [x26, #0xa]
1006cf8f0:     	cbz	w8, 0x1006d08c8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1250>
1006cf8f4:     	ldr	w8, [x26, #0xc]
1006cf8f8:     	cbz	w8, 0x1006cf91c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x2a4>
1006cf8fc:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006cf900:     	ldr	w10, [x9, #0x7cc]
1006cf904:     	cmp	w8, w10
1006cf908:     	b.ne	0x1006cf940 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x2c8>
1006cf90c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cf910:     	ldr	x0, [x8, #0xa50]
1006cf914:     	tbz	x0, #0x3f, 0x1006cf964 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x2ec>
1006cf918:     	b	0x1006d0914 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x129c>
1006cf91c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006cf920:     	ldr	w8, [x9, #0x7b8]
1006cf924:     	add	w10, w8, #0x1
1006cf928:     	str	w10, [x9, #0x7b8]
1006cf92c:     	str	w8, [x26, #0xc]
1006cf930:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006cf934:     	ldr	w10, [x9, #0x7cc]
1006cf938:     	cmp	w8, w10
1006cf93c:     	b.eq	0x1006cf90c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x294>
1006cf940:     	str	w8, [x9, #0x7cc]
1006cf944:     	adrp	x22, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cf948:     	add	x22, x22, #0xa50
1006cf94c:     	ldr	x1, [x22, #0x180]
1006cf950:     	ldr	x2, [x1, #0x18]
1006cf954:     	mov	x0, x26
1006cf958:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006cf95c:     	str	x0, [x22]
1006cf960:     	tbnz	x0, #0x3f, 0x1006d0914 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x129c>
1006cf964:     	ldrb	w8, [x26, #0x9]
1006cf968:     	mov	w9, #0x1                ; =1
1006cf96c:     	lsl	x8, x9, x8
1006cf970:     	add	x8, x26, x8
1006cf974:     	add	x22, x8, #0x20
1006cf978:     	add	x8, x22, x0, lsl #4
1006cf97c:     	ldr	x1, [x8, #0x8]
1006cf980:     	cbz	x1, 0x1006d08dc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1264>
1006cf984:     	mov	w8, #0x4b               ; =75
1006cf988:     	str	w8, [x25, #0x28]
1006cf98c:     	mov	x0, x24
1006cf990:     	mov	x2, x20
1006cf994:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006cf998:     	cbnz	x0, 0x1006cffec <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x974>
1006cf99c:     	mov	x26, #0x0               ; =0
1006cf9a0:     	ldr	q0, [x24, #0x60]
1006cf9a4:     	str	q0, [sp, #0xb0]
1006cf9a8:     	ldr	x8, [x24, #0x70]
1006cf9ac:     	str	x8, [sp, #0xc0]
1006cf9b0:     	stp	xzr, xzr, [x24, #0x68]
1006cf9b4:     	str	xzr, [x24, #0x60]
1006cf9b8:     	mov	w1, #0x4b               ; =75
1006cf9bc:     	ldr	x22, [sp, #0xc0]
1006cf9c0:     	cbz	x22, 0x1006cf9f4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x37c>
1006cf9c4:     	ldr	x8, [x22, #0x18]
1006cf9c8:     	cmp	x8, x25
1006cf9cc:     	b.eq	0x1006cfa30 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x3b8>
1006cf9d0:     	mov	x0, x25
1006cf9d4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006cf9d8:     	str	x22, [x0, #0x10]
1006cf9dc:     	ldr	x8, [x22]
1006cf9e0:     	add	x8, x8, #0x1
1006cf9e4:     	str	x8, [x22]
1006cf9e8:     	ldr	x8, [sp, #0xc0]
1006cf9ec:     	cbnz	x8, 0x1006cfa04 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x38c>
1006cf9f0:     	b	0x1006cfa2c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x3b4>
1006cf9f4:     	mov	x0, x25
1006cf9f8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006cf9fc:     	ldr	x8, [sp, #0xc0]
1006cfa00:     	cbz	x8, 0x1006cfa2c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x3b4>
1006cfa04:     	ldr	x9, [x8]
1006cfa08:     	subs	x9, x9, #0x1
1006cfa0c:     	str	x9, [x8]
1006cfa10:     	b.ne	0x1006cfa2c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x3b4>
1006cfa14:     	ldr	x9, [x8, #0x8]
1006cfa18:     	ldr	x9, [x9, #0x30]
1006cfa1c:     	mov	x22, x0
1006cfa20:     	mov	x0, x8
1006cfa24:     	blr	x9
1006cfa28:     	mov	x0, x22
1006cfa2c:     	str	x0, [sp, #0xc0]
1006cfa30:     	stp	xzr, x26, [sp, #0x28]
1006cfa34:     	stp	x20, x19, [sp, #0x18]
1006cfa38:     	stp	x27, x21, [sp, #0x8]
1006cfa3c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006cfa40:     	add	x1, x1, #0xbb8
1006cfa44:     	str	x23, [sp]
1006cfa48:     	mov	x0, x25
1006cfa4c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006cfa50:     	ldr	x0, [x28, #0xa40]
1006cfa54:     	cmp	x25, x0
1006cfa58:     	b.ne	0x1006cfa7c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x404>
1006cfa5c:     	ldr	x8, [x0]
1006cfa60:     	subs	x8, x8, #0x1
1006cfa64:     	str	x8, [x0]
1006cfa68:     	b.ne	0x1006cfa78 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x400>
1006cfa6c:     	ldr	x8, [x0, #0x8]
1006cfa70:     	ldr	x8, [x8, #0x30]
1006cfa74:     	blr	x8
1006cfa78:     	str	xzr, [x28, #0xa40]
1006cfa7c:     	ldr	x8, [x24, #0x38]
1006cfa80:     	ldr	x9, [x8, #0x8]
1006cfa84:     	ldp	x25, x9, [x9, #0x28]
1006cfa88:     	str	x9, [x8, #0x8]
1006cfa8c:     	mov	w8, #-0x1               ; =-1
1006cfa90:     	str	w8, [x25, #0x40]
1006cfa94:     	ldr	x0, [x25, #0x10]
1006cfa98:     	cbz	x0, 0x1006cfab0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x438>
1006cfa9c:     	str	xzr, [x25, #0x10]
1006cfaa0:     	ldr	x8, [x0]
1006cfaa4:     	subs	x8, x8, #0x1
1006cfaa8:     	str	x8, [x0]
1006cfaac:     	b.eq	0x1006cfcc4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x64c>
1006cfab0:     	ldr	x8, [x25]
1006cfab4:     	subs	x8, x8, #0x1
1006cfab8:     	str	x8, [x25]
1006cfabc:     	b.ne	0x1006cfad0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x458>
1006cfac0:     	ldr	x8, [x25, #0x8]
1006cfac4:     	ldr	x8, [x8, #0x30]
1006cfac8:     	mov	x0, x25
1006cfacc:     	blr	x8
1006cfad0:     	str	xzr, [x25, #0x88]
1006cfad4:     	ldr	q0, [sp, #0xb0]
1006cfad8:     	str	q0, [sp, #0x50]
1006cfadc:     	ldr	x8, [sp, #0xc0]
1006cfae0:     	str	x8, [sp, #0x60]
1006cfae4:     	stp	xzr, xzr, [sp, #0xb0]
1006cfae8:     	str	xzr, [sp, #0xc0]
1006cfaec:     	cbz	x26, 0x1006cfb10 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x498>
1006cfaf0:     	ldr	x8, [x26]
1006cfaf4:     	subs	x8, x8, #0x1
1006cfaf8:     	str	x8, [x26]
1006cfafc:     	b.ne	0x1006cfb10 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x498>
1006cfb00:     	ldr	x8, [x26, #0x8]
1006cfb04:     	ldr	x8, [x8, #0x30]
1006cfb08:     	mov	x0, x26
1006cfb0c:     	blr	x8
1006cfb10:     	ldr	q0, [sp, #0x50]
1006cfb14:     	str	q0, [sp, #0xb0]
1006cfb18:     	ldr	x8, [sp, #0x60]
1006cfb1c:     	str	x8, [sp, #0xc0]
1006cfb20:     	ldr	x8, [x23]
1006cfb24:     	subs	x8, x8, #0x1
1006cfb28:     	str	x8, [x23]
1006cfb2c:     	b.eq	0x1006cfc30 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x5b8>
1006cfb30:     	ldr	x8, [x27]
1006cfb34:     	subs	x8, x8, #0x1
1006cfb38:     	str	x8, [x27]
1006cfb3c:     	b.eq	0x1006cfc50 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x5d8>
1006cfb40:     	ldr	x8, [x21]
1006cfb44:     	subs	x8, x8, #0x1
1006cfb48:     	str	x8, [x21]
1006cfb4c:     	b.eq	0x1006cfc70 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x5f8>
1006cfb50:     	ldr	x8, [x20]
1006cfb54:     	subs	x8, x8, #0x1
1006cfb58:     	str	x8, [x20]
1006cfb5c:     	b.eq	0x1006cfc90 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x618>
1006cfb60:     	ldr	x8, [x19]
1006cfb64:     	subs	x8, x8, #0x1
1006cfb68:     	str	x8, [x19]
1006cfb6c:     	b.eq	0x1006cfcb0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x638>
1006cfb70:     	ldr	x8, [sp, #0xc0]
1006cfb74:     	ldp	x0, x20, [x24, #0x60]
1006cfb78:     	ldr	x19, [x24, #0x70]
1006cfb7c:     	ldr	q0, [sp, #0xb0]
1006cfb80:     	str	q0, [x24, #0x60]
1006cfb84:     	str	x8, [x24, #0x70]
1006cfb88:     	cbz	x0, 0x1006cfba8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x530>
1006cfb8c:     	ldr	x8, [x0]
1006cfb90:     	subs	x8, x8, #0x1
1006cfb94:     	str	x8, [x0]
1006cfb98:     	b.ne	0x1006cfba8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x530>
1006cfb9c:     	ldr	x8, [x0, #0x8]
1006cfba0:     	ldr	x8, [x8, #0x30]
1006cfba4:     	blr	x8
1006cfba8:     	cbz	x20, 0x1006cfbcc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x554>
1006cfbac:     	ldr	x8, [x20]
1006cfbb0:     	subs	x8, x8, #0x1
1006cfbb4:     	str	x8, [x20]
1006cfbb8:     	b.ne	0x1006cfbcc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x554>
1006cfbbc:     	ldr	x8, [x20, #0x8]
1006cfbc0:     	ldr	x8, [x8, #0x30]
1006cfbc4:     	mov	x0, x20
1006cfbc8:     	blr	x8
1006cfbcc:     	mov	x28, #0x0               ; =0
1006cfbd0:     	cbz	x19, 0x1006cfbf4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x57c>
1006cfbd4:     	ldr	x8, [x19]
1006cfbd8:     	subs	x8, x8, #0x1
1006cfbdc:     	str	x8, [x19]
1006cfbe0:     	b.ne	0x1006cfbf4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x57c>
1006cfbe4:     	ldr	x8, [x19, #0x8]
1006cfbe8:     	ldr	x8, [x8, #0x30]
1006cfbec:     	mov	x0, x19
1006cfbf0:     	blr	x8
1006cfbf4:     	ldur	x8, [x29, #-0x60]
1006cfbf8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cfbfc:     	ldr	x9, [x9, #0x10]
1006cfc00:     	ldr	x9, [x9]
1006cfc04:     	cmp	x9, x8
1006cfc08:     	b.ne	0x1006d0b04 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x148c>
1006cfc0c:     	mov	x0, x28
1006cfc10:     	ldp	x29, x30, [sp, #0x170]
1006cfc14:     	ldp	x20, x19, [sp, #0x160]
1006cfc18:     	ldp	x22, x21, [sp, #0x150]
1006cfc1c:     	ldp	x24, x23, [sp, #0x140]
1006cfc20:     	ldp	x26, x25, [sp, #0x130]
1006cfc24:     	ldp	x28, x27, [sp, #0x120]
1006cfc28:     	add	sp, sp, #0x180
1006cfc2c:     	ret
1006cfc30:     	ldr	x8, [x23, #0x8]
1006cfc34:     	ldr	x8, [x8, #0x30]
1006cfc38:     	mov	x0, x23
1006cfc3c:     	blr	x8
1006cfc40:     	ldr	x8, [x27]
1006cfc44:     	subs	x8, x8, #0x1
1006cfc48:     	str	x8, [x27]
1006cfc4c:     	b.ne	0x1006cfb40 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x4c8>
1006cfc50:     	ldr	x8, [x27, #0x8]
1006cfc54:     	ldr	x8, [x8, #0x30]
1006cfc58:     	mov	x0, x27
1006cfc5c:     	blr	x8
1006cfc60:     	ldr	x8, [x21]
1006cfc64:     	subs	x8, x8, #0x1
1006cfc68:     	str	x8, [x21]
1006cfc6c:     	b.ne	0x1006cfb50 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x4d8>
1006cfc70:     	ldr	x8, [x21, #0x8]
1006cfc74:     	ldr	x8, [x8, #0x30]
1006cfc78:     	mov	x0, x21
1006cfc7c:     	blr	x8
1006cfc80:     	ldr	x8, [x20]
1006cfc84:     	subs	x8, x8, #0x1
1006cfc88:     	str	x8, [x20]
1006cfc8c:     	b.ne	0x1006cfb60 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x4e8>
1006cfc90:     	ldr	x8, [x20, #0x8]
1006cfc94:     	ldr	x8, [x8, #0x30]
1006cfc98:     	mov	x0, x20
1006cfc9c:     	blr	x8
1006cfca0:     	ldr	x8, [x19]
1006cfca4:     	subs	x8, x8, #0x1
1006cfca8:     	str	x8, [x19]
1006cfcac:     	b.ne	0x1006cfb70 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x4f8>
1006cfcb0:     	ldr	x8, [x19, #0x8]
1006cfcb4:     	ldr	x8, [x8, #0x30]
1006cfcb8:     	mov	x0, x19
1006cfcbc:     	blr	x8
1006cfcc0:     	b	0x1006cfb70 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x4f8>
1006cfcc4:     	ldr	x8, [x0, #0x8]
1006cfcc8:     	ldr	x8, [x8, #0x30]
1006cfccc:     	blr	x8
1006cfcd0:     	ldr	x8, [x25]
1006cfcd4:     	subs	x8, x8, #0x1
1006cfcd8:     	str	x8, [x25]
1006cfcdc:     	b.ne	0x1006cfad0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x458>
1006cfce0:     	b	0x1006cfac0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x448>
1006cfce4:     	cbz	x0, 0x1006cfd0c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x694>
1006cfce8:     	mov	x26, #0x0               ; =0
1006cfcec:     	ldr	q0, [x24, #0x60]
1006cfcf0:     	str	q0, [sp, #0xb0]
1006cfcf4:     	ldr	x8, [x24, #0x70]
1006cfcf8:     	str	x8, [sp, #0xc0]
1006cfcfc:     	stp	xzr, xzr, [x24, #0x68]
1006cfd00:     	str	xzr, [x24, #0x60]
1006cfd04:     	mov	w1, #0x46               ; =70
1006cfd08:     	b	0x1006cf9bc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x344>
1006cfd0c:     	mov	x0, x24
1006cfd10:     	mov	w1, #0x2                ; =2
1006cfd14:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006cfd18:     	mov	x22, x0
1006cfd1c:     	ldr	x8, [x21]
1006cfd20:     	add	x8, x8, #0x1
1006cfd24:     	str	x8, [x21]
1006cfd28:     	str	x21, [x0, #0x18]
1006cfd2c:     	ldr	x8, [x20]
1006cfd30:     	add	x8, x8, #0x1
1006cfd34:     	str	x8, [x20]
1006cfd38:     	str	x20, [x0, #0x20]
1006cfd3c:     	mov	w8, #0x48               ; =72
1006cfd40:     	str	w8, [x25, #0x28]
1006cfd44:     	stp	x0, x27, [x29, #-0x80]
1006cfd48:     	sub	x2, x29, #0x80
1006cfd4c:     	mov	x0, x24
1006cfd50:     	mov	x1, x23
1006cfd54:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006cfd58:     	mov	x28, x0
1006cfd5c:     	ldr	x8, [x22]
1006cfd60:     	subs	x8, x8, #0x1
1006cfd64:     	str	x8, [x22]
1006cfd68:     	b.eq	0x1006cfe40 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x7c8>
1006cfd6c:     	cbz	x28, 0x1006cfe54 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x7dc>
1006cfd70:     	mov	x26, #0x0               ; =0
1006cfd74:     	ldr	x8, [x24, #0x38]
1006cfd78:     	ldr	x9, [x8, #0x8]
1006cfd7c:     	ldp	x24, x9, [x9, #0x28]
1006cfd80:     	str	x9, [x8, #0x8]
1006cfd84:     	mov	w8, #-0x1               ; =-1
1006cfd88:     	str	w8, [x24, #0x40]
1006cfd8c:     	ldr	x0, [x24, #0x10]
1006cfd90:     	cbz	x0, 0x1006cfdb4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x73c>
1006cfd94:     	str	xzr, [x24, #0x10]
1006cfd98:     	ldr	x8, [x0]
1006cfd9c:     	subs	x8, x8, #0x1
1006cfda0:     	str	x8, [x0]
1006cfda4:     	b.ne	0x1006cfdb4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x73c>
1006cfda8:     	ldr	x8, [x0, #0x8]
1006cfdac:     	ldr	x8, [x8, #0x30]
1006cfdb0:     	blr	x8
1006cfdb4:     	ldr	x8, [x24]
1006cfdb8:     	subs	x8, x8, #0x1
1006cfdbc:     	str	x8, [x24]
1006cfdc0:     	b.ne	0x1006cfdd4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x75c>
1006cfdc4:     	ldr	x8, [x24, #0x8]
1006cfdc8:     	ldr	x8, [x8, #0x30]
1006cfdcc:     	mov	x0, x24
1006cfdd0:     	blr	x8
1006cfdd4:     	str	xzr, [x24, #0x88]
1006cfdd8:     	cbz	x26, 0x1006cfdfc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x784>
1006cfddc:     	ldr	x8, [x26]
1006cfde0:     	subs	x8, x8, #0x1
1006cfde4:     	str	x8, [x26]
1006cfde8:     	b.ne	0x1006cfdfc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x784>
1006cfdec:     	ldr	x8, [x26, #0x8]
1006cfdf0:     	ldr	x8, [x8, #0x30]
1006cfdf4:     	mov	x0, x26
1006cfdf8:     	blr	x8
1006cfdfc:     	ldr	x8, [x23]
1006cfe00:     	subs	x8, x8, #0x1
1006cfe04:     	str	x8, [x23]
1006cfe08:     	b.eq	0x1006cff78 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x900>
1006cfe0c:     	ldr	x8, [x27]
1006cfe10:     	subs	x8, x8, #0x1
1006cfe14:     	str	x8, [x27]
1006cfe18:     	b.eq	0x1006cff98 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x920>
1006cfe1c:     	ldr	x8, [x21]
1006cfe20:     	subs	x8, x8, #0x1
1006cfe24:     	str	x8, [x21]
1006cfe28:     	b.eq	0x1006cffb8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x940>
1006cfe2c:     	ldr	x8, [x20]
1006cfe30:     	subs	x8, x8, #0x1
1006cfe34:     	str	x8, [x20]
1006cfe38:     	b.ne	0x1006cfbd4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x55c>
1006cfe3c:     	b	0x1006cffd8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x960>
1006cfe40:     	ldr	x8, [x22, #0x8]
1006cfe44:     	ldr	x8, [x8, #0x30]
1006cfe48:     	mov	x0, x22
1006cfe4c:     	blr	x8
1006cfe50:     	cbnz	x28, 0x1006cfd70 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x6f8>
1006cfe54:     	mov	x28, x24
1006cfe58:     	ldr	q0, [x28, #0x60]!
1006cfe5c:     	str	q0, [sp, #0xb0]
1006cfe60:     	ldr	x8, [x28, #0x10]
1006cfe64:     	stp	xzr, xzr, [x28]
1006cfe68:     	str	xzr, [x28, #0x10]
1006cfe6c:     	stur	x8, [x29, #-0x70]
1006cfe70:     	ldr	q0, [sp, #0xb0]
1006cfe74:     	stur	q0, [x29, #-0x80]
1006cfe78:     	stp	xzr, xzr, [sp, #0xb8]
1006cfe7c:     	str	xzr, [sp, #0xb0]
1006cfe80:     	ldr	x26, [x28, #0xe0]
1006cfe84:     	cbz	x26, 0x1006cfe94 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x81c>
1006cfe88:     	ldr	x8, [x26]
1006cfe8c:     	add	x8, x8, #0x1
1006cfe90:     	str	x8, [x26]
1006cfe94:     	ldur	x22, [x29, #-0x70]
1006cfe98:     	mov	x0, x25
1006cfe9c:     	mov	w1, #0x48               ; =72
1006cfea0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006cfea4:     	cbz	x22, 0x1006cfeb8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x840>
1006cfea8:     	str	x22, [x0, #0x10]
1006cfeac:     	ldr	x8, [x22]
1006cfeb0:     	add	x8, x8, #0x1
1006cfeb4:     	str	x8, [x22]
1006cfeb8:     	ldur	x8, [x29, #-0x70]
1006cfebc:     	cbz	x8, 0x1006cfee8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x870>
1006cfec0:     	ldr	x9, [x8]
1006cfec4:     	subs	x9, x9, #0x1
1006cfec8:     	str	x9, [x8]
1006cfecc:     	b.ne	0x1006cfee8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x870>
1006cfed0:     	ldr	x9, [x8, #0x8]
1006cfed4:     	ldr	x9, [x9, #0x30]
1006cfed8:     	mov	x22, x0
1006cfedc:     	mov	x0, x8
1006cfee0:     	blr	x9
1006cfee4:     	mov	x0, x22
1006cfee8:     	stur	x0, [x29, #-0x70]
1006cfeec:     	sub	x1, x29, #0x80
1006cfef0:     	mov	x0, x24
1006cfef4:     	bl	0x1006cbd40 <_PUBLISH_CURRENT_EXCEPTION>
1006cfef8:     	ldr	x8, [x24, #0x140]
1006cfefc:     	ldr	x1, [x8, #0x8]
1006cff00:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006cff04:     	ldr	x8, [x8, #0x160]
1006cff08:     	ldr	x2, [x8]
1006cff0c:     	mov	x0, x24
1006cff10:     	bl	0x1006cbe80 <_EXCEPTION_MATCH_BOOL>
1006cff14:     	cbz	w0, 0x1006d051c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xea4>
1006cff18:     	stp	x27, x26, [sp, #0x40]
1006cff1c:     	ldr	x26, [x24, #0x140]
1006cff20:     	ldr	x8, [x26]
1006cff24:     	add	x8, x8, #0x1
1006cff28:     	str	x8, [x26]
1006cff2c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006cff30:     	ldr	x0, [x8, #0x9a8]
1006cff34:     	ldr	x27, [x0, #0x20]
1006cff38:     	ldrb	w8, [x27, #0xa]
1006cff3c:     	cbz	w8, 0x1006d0a50 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x13d8>
1006cff40:     	ldr	w8, [x27, #0xc]
1006cff44:     	cbnz	w8, 0x1006cff5c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x8e4>
1006cff48:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006cff4c:     	ldr	w8, [x9, #0x7b8]
1006cff50:     	add	w10, w8, #0x1
1006cff54:     	str	w10, [x9, #0x7b8]
1006cff58:     	str	w8, [x27, #0xc]
1006cff5c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006cff60:     	ldr	w10, [x9, #0x7c8]
1006cff64:     	cmp	w8, w10
1006cff68:     	b.ne	0x1006d0554 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xedc>
1006cff6c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006cff70:     	ldr	x0, [x8, #0xa48]
1006cff74:     	b	0x1006d0574 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xefc>
1006cff78:     	ldr	x8, [x23, #0x8]
1006cff7c:     	ldr	x8, [x8, #0x30]
1006cff80:     	mov	x0, x23
1006cff84:     	blr	x8
1006cff88:     	ldr	x8, [x27]
1006cff8c:     	subs	x8, x8, #0x1
1006cff90:     	str	x8, [x27]
1006cff94:     	b.ne	0x1006cfe1c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x7a4>
1006cff98:     	ldr	x8, [x27, #0x8]
1006cff9c:     	ldr	x8, [x8, #0x30]
1006cffa0:     	mov	x0, x27
1006cffa4:     	blr	x8
1006cffa8:     	ldr	x8, [x21]
1006cffac:     	subs	x8, x8, #0x1
1006cffb0:     	str	x8, [x21]
1006cffb4:     	b.ne	0x1006cfe2c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x7b4>
1006cffb8:     	ldr	x8, [x21, #0x8]
1006cffbc:     	ldr	x8, [x8, #0x30]
1006cffc0:     	mov	x0, x21
1006cffc4:     	blr	x8
1006cffc8:     	ldr	x8, [x20]
1006cffcc:     	subs	x8, x8, #0x1
1006cffd0:     	str	x8, [x20]
1006cffd4:     	b.ne	0x1006cfbd4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x55c>
1006cffd8:     	ldr	x8, [x20, #0x8]
1006cffdc:     	ldr	x8, [x8, #0x30]
1006cffe0:     	mov	x0, x20
1006cffe4:     	blr	x8
1006cffe8:     	b	0x1006cfbd4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x55c>
1006cffec:     	mov	x22, x0
1006cfff0:     	bl	0x1024966e0 <_MAKE_ITERATOR>
1006cfff4:     	mov	x26, x0
1006cfff8:     	ldr	x8, [x22]
1006cfffc:     	subs	x8, x8, #0x1
1006d0000:     	str	x8, [x22]
1006d0004:     	b.ne	0x1006d0018 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x9a0>
1006d0008:     	ldr	x8, [x22, #0x8]
1006d000c:     	ldr	x8, [x8, #0x30]
1006d0010:     	mov	x0, x22
1006d0014:     	blr	x8
1006d0018:     	cbz	x26, 0x1006cf9a0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x328>
1006d001c:     	stp	x26, x27, [sp, #0x38]
1006d0020:     	mov	x28, #0x0               ; =0
1006d0024:     	b	0x1006d0034 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x9bc>
1006d0028:     	ldr	x1, [x24, #0x90]
1006d002c:     	mov	x28, x26
1006d0030:     	cbnz	x1, 0x1006d0a20 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x13a8>
1006d0034:     	ldr	x1, [sp, #0x38]
1006d0038:     	ldr	x8, [x1, #0x8]
1006d003c:     	ldr	x8, [x8, #0xe0]
1006d0040:     	cbz	x8, 0x1006d0938 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x12c0>
1006d0044:     	mov	x0, x1
1006d0048:     	blr	x8
1006d004c:     	cbz	x0, 0x1006d0944 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x12cc>
1006d0050:     	mov	x26, x0
1006d0054:     	cbz	x28, 0x1006d014c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xad4>
1006d0058:     	ldr	x8, [x28]
1006d005c:     	subs	x8, x8, #0x1
1006d0060:     	str	x8, [x28]
1006d0064:     	b.ne	0x1006d0078 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xa00>
1006d0068:     	ldr	x8, [x28, #0x8]
1006d006c:     	ldr	x8, [x8, #0x30]
1006d0070:     	mov	x0, x28
1006d0074:     	blr	x8
1006d0078:     	ldr	x8, [x26]
1006d007c:     	add	x8, x8, #0x1
1006d0080:     	str	x8, [x26]
1006d0084:     	ldr	x8, [x28]
1006d0088:     	subs	x8, x8, #0x1
1006d008c:     	str	x8, [x28]
1006d0090:     	b.ne	0x1006d00a4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xa2c>
1006d0094:     	ldr	x8, [x28, #0x8]
1006d0098:     	ldr	x8, [x8, #0x30]
1006d009c:     	mov	x0, x28
1006d00a0:     	blr	x8
1006d00a4:     	cbz	x23, 0x1006d015c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xae4>
1006d00a8:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d00ac:     	cbz	x21, 0x1006d01e4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xb6c>
1006d00b0:     	mov	x0, x24
1006d00b4:     	mov	w1, #0x2                ; =2
1006d00b8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006d00bc:     	mov	x9, x27
1006d00c0:     	mov	x27, x0
1006d00c4:     	ldr	x8, [x21]
1006d00c8:     	add	x8, x8, #0x1
1006d00cc:     	str	x8, [x21]
1006d00d0:     	str	x21, [x0, #0x18]
1006d00d4:     	ldr	x8, [x26]
1006d00d8:     	add	x8, x8, #0x1
1006d00dc:     	str	x8, [x26]
1006d00e0:     	str	x26, [x0, #0x20]
1006d00e4:     	cbz	x9, 0x1006d0268 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xbf0>
1006d00e8:     	mov	w8, #0x4d               ; =77
1006d00ec:     	str	w8, [x25, #0x28]
1006d00f0:     	stp	x27, x9, [x29, #-0xa0]
1006d00f4:     	sub	x2, x29, #0xa0
1006d00f8:     	mov	x0, x24
1006d00fc:     	mov	x1, x23
1006d0100:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006d0104:     	mov	x28, x0
1006d0108:     	ldr	x8, [x27]
1006d010c:     	subs	x8, x8, #0x1
1006d0110:     	str	x8, [x27]
1006d0114:     	b.ne	0x1006d0128 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xab0>
1006d0118:     	ldr	x8, [x27, #0x8]
1006d011c:     	ldr	x8, [x8, #0x30]
1006d0120:     	mov	x0, x27
1006d0124:     	blr	x8
1006d0128:     	cbnz	x28, 0x1006d0880 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1208>
1006d012c:     	ldr	q0, [x24, #0x60]
1006d0130:     	str	q0, [sp, #0xb0]
1006d0134:     	ldr	x8, [x24, #0x70]
1006d0138:     	str	x8, [sp, #0xc0]
1006d013c:     	stp	xzr, xzr, [x24, #0x68]
1006d0140:     	stur	xzr, [x24, #0x60]
1006d0144:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d0148:     	b	0x1006d035c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xce4>
1006d014c:     	ldr	x8, [x26]
1006d0150:     	add	x8, x8, #0x1
1006d0154:     	str	x8, [x26]
1006d0158:     	cbnz	x23, 0x1006d00a8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xa30>
1006d015c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d0160:     	ldr	x2, [x8, #0xbd8]
1006d0164:     	add	x1, sp, #0xb0
1006d0168:     	mov	x0, x24
1006d016c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006d0170:     	ldr	x8, [sp, #0xb0]
1006d0174:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006d0178:     	ldr	x9, [x9, #0x388]
1006d017c:     	cmp	x8, x9
1006d0180:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d0184:     	b.eq	0x1006d01a4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xb2c>
1006d0188:     	cbz	x8, 0x1006d01a4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xb2c>
1006d018c:     	add	x1, sp, #0xb0
1006d0190:     	add	x8, sp, #0xb0
1006d0194:     	orr	x2, x8, #0x8
1006d0198:     	add	x3, x8, #0x10
1006d019c:     	mov	x0, x24
1006d01a0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006d01a4:     	ldr	x22, [sp, #0xb8]
1006d01a8:     	ldr	x27, [x24, #0x140]
1006d01ac:     	cmp	x27, x22
1006d01b0:     	b.eq	0x1006d035c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xce4>
1006d01b4:     	cbz	x27, 0x1006d035c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xce4>
1006d01b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006d01bc:     	ldr	x8, [x8, #0x388]
1006d01c0:     	cmp	x27, x8
1006d01c4:     	b.eq	0x1006d035c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xce4>
1006d01c8:     	mov	x0, x27
1006d01cc:     	mov	x8, x0
1006d01d0:     	ldr	x0, [x0, #0x30]
1006d01d4:     	cbz	x0, 0x1006d0328 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xcb0>
1006d01d8:     	cmp	x0, x22
1006d01dc:     	b.ne	0x1006d01cc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xb54>
1006d01e0:     	b	0x1006d0308 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xc90>
1006d01e4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d01e8:     	ldr	x2, [x8, #0xbe0]
1006d01ec:     	add	x1, sp, #0xb0
1006d01f0:     	mov	x0, x24
1006d01f4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006d01f8:     	ldr	x8, [sp, #0xb0]
1006d01fc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006d0200:     	ldr	x9, [x9, #0x388]
1006d0204:     	cmp	x8, x9
1006d0208:     	b.eq	0x1006d0228 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xbb0>
1006d020c:     	cbz	x8, 0x1006d0228 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xbb0>
1006d0210:     	add	x1, sp, #0xb0
1006d0214:     	add	x8, sp, #0xb0
1006d0218:     	orr	x2, x8, #0x8
1006d021c:     	add	x3, x8, #0x10
1006d0220:     	mov	x0, x24
1006d0224:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006d0228:     	ldr	x22, [sp, #0xb8]
1006d022c:     	ldr	x27, [x24, #0x140]
1006d0230:     	cmp	x27, x22
1006d0234:     	b.eq	0x1006d035c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xce4>
1006d0238:     	cbz	x27, 0x1006d035c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xce4>
1006d023c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006d0240:     	ldr	x8, [x8, #0x388]
1006d0244:     	cmp	x27, x8
1006d0248:     	b.eq	0x1006d035c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xce4>
1006d024c:     	mov	x0, x27
1006d0250:     	mov	x8, x0
1006d0254:     	ldr	x0, [x0, #0x30]
1006d0258:     	cbz	x0, 0x1006d0328 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xcb0>
1006d025c:     	cmp	x0, x22
1006d0260:     	b.ne	0x1006d0250 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xbd8>
1006d0264:     	b	0x1006d0308 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xc90>
1006d0268:     	ldr	x8, [x27]
1006d026c:     	subs	x8, x8, #0x1
1006d0270:     	str	x8, [x27]
1006d0274:     	b.ne	0x1006d0288 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xc10>
1006d0278:     	ldr	x8, [x27, #0x8]
1006d027c:     	ldr	x8, [x8, #0x30]
1006d0280:     	mov	x0, x27
1006d0284:     	blr	x8
1006d0288:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d028c:     	ldr	x2, [x8, #0xbe8]
1006d0290:     	add	x1, sp, #0xb0
1006d0294:     	mov	x0, x24
1006d0298:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006d029c:     	ldr	x8, [sp, #0xb0]
1006d02a0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006d02a4:     	ldr	x9, [x9, #0x388]
1006d02a8:     	cmp	x8, x9
1006d02ac:     	b.eq	0x1006d02cc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xc54>
1006d02b0:     	cbz	x8, 0x1006d02cc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xc54>
1006d02b4:     	add	x1, sp, #0xb0
1006d02b8:     	add	x8, sp, #0xb0
1006d02bc:     	orr	x2, x8, #0x8
1006d02c0:     	add	x3, x8, #0x10
1006d02c4:     	mov	x0, x24
1006d02c8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006d02cc:     	ldr	x22, [sp, #0xb8]
1006d02d0:     	ldr	x27, [x24, #0x140]
1006d02d4:     	cmp	x27, x22
1006d02d8:     	b.eq	0x1006d035c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xce4>
1006d02dc:     	cbz	x27, 0x1006d035c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xce4>
1006d02e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006d02e4:     	ldr	x8, [x8, #0x388]
1006d02e8:     	cmp	x27, x8
1006d02ec:     	b.eq	0x1006d035c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xce4>
1006d02f0:     	mov	x0, x27
1006d02f4:     	mov	x8, x0
1006d02f8:     	ldr	x0, [x0, #0x30]
1006d02fc:     	cbz	x0, 0x1006d0328 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xcb0>
1006d0300:     	cmp	x0, x22
1006d0304:     	b.ne	0x1006d02f4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xc7c>
1006d0308:     	str	xzr, [x8, #0x30]
1006d030c:     	ldr	x8, [x0]
1006d0310:     	subs	x8, x8, #0x1
1006d0314:     	str	x8, [x0]
1006d0318:     	b.ne	0x1006d0328 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xcb0>
1006d031c:     	ldr	x8, [x0, #0x8]
1006d0320:     	ldr	x8, [x8, #0x30]
1006d0324:     	blr	x8
1006d0328:     	ldr	x8, [x27]
1006d032c:     	add	x8, x8, #0x1
1006d0330:     	str	x8, [x27]
1006d0334:     	ldr	x0, [x22, #0x30]
1006d0338:     	str	x27, [x22, #0x30]
1006d033c:     	cbz	x0, 0x1006d035c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xce4>
1006d0340:     	ldr	x8, [x0]
1006d0344:     	subs	x8, x8, #0x1
1006d0348:     	str	x8, [x0]
1006d034c:     	b.ne	0x1006d035c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xce4>
1006d0350:     	ldr	x8, [x0, #0x8]
1006d0354:     	ldr	x8, [x8, #0x30]
1006d0358:     	blr	x8
1006d035c:     	ldr	q0, [sp, #0xb0]
1006d0360:     	stur	q0, [x29, #-0x80]
1006d0364:     	ldr	x8, [sp, #0xc0]
1006d0368:     	stur	x8, [x29, #-0x70]
1006d036c:     	stp	xzr, xzr, [sp, #0xb8]
1006d0370:     	str	xzr, [sp, #0xb0]
1006d0374:     	ldr	x9, [x24, #0x140]
1006d0378:     	cbz	x9, 0x1006d0388 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xd10>
1006d037c:     	ldr	x8, [x9]
1006d0380:     	add	x8, x8, #0x1
1006d0384:     	str	x8, [x9]
1006d0388:     	str	x9, [sp, #0x48]
1006d038c:     	ldur	x22, [x29, #-0x70]
1006d0390:     	mov	x0, x25
1006d0394:     	mov	w1, #0x4d               ; =77
1006d0398:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006d039c:     	cbz	x22, 0x1006d03b0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xd38>
1006d03a0:     	str	x22, [x0, #0x10]
1006d03a4:     	ldr	x8, [x22]
1006d03a8:     	add	x8, x8, #0x1
1006d03ac:     	str	x8, [x22]
1006d03b0:     	ldur	x8, [x29, #-0x70]
1006d03b4:     	cbz	x8, 0x1006d03e0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xd68>
1006d03b8:     	ldr	x9, [x8]
1006d03bc:     	subs	x9, x9, #0x1
1006d03c0:     	str	x9, [x8]
1006d03c4:     	b.ne	0x1006d03e0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xd68>
1006d03c8:     	ldr	x9, [x8, #0x8]
1006d03cc:     	ldr	x9, [x9, #0x30]
1006d03d0:     	mov	x22, x0
1006d03d4:     	mov	x0, x8
1006d03d8:     	blr	x9
1006d03dc:     	mov	x0, x22
1006d03e0:     	stur	x0, [x29, #-0x70]
1006d03e4:     	sub	x1, x29, #0x80
1006d03e8:     	mov	x0, x24
1006d03ec:     	bl	0x1006cbd40 <_PUBLISH_CURRENT_EXCEPTION>
1006d03f0:     	ldr	x8, [x24, #0x140]
1006d03f4:     	ldr	x1, [x8, #0x8]
1006d03f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006d03fc:     	ldr	x8, [x8, #0x160]
1006d0400:     	ldr	x2, [x8]
1006d0404:     	mov	x0, x24
1006d0408:     	bl	0x1006cbe80 <_EXCEPTION_MATCH_BOOL>
1006d040c:     	cbz	w0, 0x1006d06a4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x102c>
1006d0410:     	ldr	x28, [x24, #0x140]
1006d0414:     	ldr	x8, [x28]
1006d0418:     	add	x8, x8, #0x1
1006d041c:     	str	x8, [x28]
1006d0420:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d0424:     	ldr	x2, [x8, #0xbf0]
1006d0428:     	mov	x0, x24
1006d042c:     	mov	x1, x28
1006d0430:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006d0434:     	cbz	x0, 0x1006d06dc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1064>
1006d0438:     	mov	x27, x0
1006d043c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d0440:     	ldr	x0, [x8, #0xbf8]
1006d0444:     	mov	x1, x27
1006d0448:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
1006d044c:     	mov	x22, x0
1006d0450:     	ldr	x8, [x27]
1006d0454:     	subs	x8, x8, #0x1
1006d0458:     	str	x8, [x27]
1006d045c:     	b.ne	0x1006d0470 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xdf8>
1006d0460:     	ldr	x8, [x27, #0x8]
1006d0464:     	ldr	x8, [x8, #0x30]
1006d0468:     	mov	x0, x27
1006d046c:     	blr	x8
1006d0470:     	ldr	x27, [sp, #0x40]
1006d0474:     	cbz	w22, 0x1006d0720 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x10a8>
1006d0478:     	cmn	w22, #0x1
1006d047c:     	b.eq	0x1006d0700 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1088>
1006d0480:     	ldr	x8, [x28]
1006d0484:     	subs	x8, x8, #0x1
1006d0488:     	str	x8, [x28]
1006d048c:     	b.ne	0x1006d04a0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xe28>
1006d0490:     	ldr	x8, [x28, #0x8]
1006d0494:     	ldr	x8, [x8, #0x30]
1006d0498:     	mov	x0, x28
1006d049c:     	blr	x8
1006d04a0:     	ldr	x0, [x24, #0x140]
1006d04a4:     	ldr	x8, [sp, #0x48]
1006d04a8:     	str	x8, [x24, #0x140]
1006d04ac:     	cbz	x0, 0x1006d04cc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xe54>
1006d04b0:     	ldr	x8, [x0]
1006d04b4:     	subs	x8, x8, #0x1
1006d04b8:     	str	x8, [x0]
1006d04bc:     	b.ne	0x1006d04cc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xe54>
1006d04c0:     	ldr	x8, [x0, #0x8]
1006d04c4:     	ldr	x8, [x8, #0x30]
1006d04c8:     	blr	x8
1006d04cc:     	ldr	x22, [x24, #0x10]
1006d04d0:     	ldr	x8, [x22, #0x28]
1006d04d4:     	add	x8, x8, #0x160
1006d04d8:     	ldar	w8, [x8]
1006d04dc:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d04e0:     	cbnz	w8, 0x1006d04f0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xe78>
1006d04e4:     	add	x8, x22, #0x78
1006d04e8:     	ldar	w8, [x8]
1006d04ec:     	cbz	w8, 0x1006d0500 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xe88>
1006d04f0:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1006d04f4:     	tbz	w0, #0x1f, 0x1006d0500 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xe88>
1006d04f8:     	ldur	x8, [x24, #0x60]
1006d04fc:     	cbnz	x8, 0x1006d0a34 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x13bc>
1006d0500:     	add	x8, x22, #0x68
1006d0504:     	ldar	w8, [x8]
1006d0508:     	cbz	w8, 0x1006d0028 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x9b0>
1006d050c:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1006d0510:     	mov	x0, x24
1006d0514:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1006d0518:     	b	0x1006d0028 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x9b0>
1006d051c:     	add	x1, sp, #0xb0
1006d0520:     	mov	x0, x24
1006d0524:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006d0528:     	tbz	w0, #0x0, 0x1006d0ab8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1440>
1006d052c:     	mov	w1, #0x0                ; =0
1006d0530:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d0534:     	ldr	x8, [sp, #0xc0]
1006d0538:     	cbz	x8, 0x1006d0644 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xfcc>
1006d053c:     	ldr	x9, [x8, #0x18]
1006d0540:     	cmp	x9, x25
1006d0544:     	b.ne	0x1006d0644 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xfcc>
1006d0548:     	ldr	w8, [x8, #0x24]
1006d054c:     	str	w8, [x25, #0x28]
1006d0550:     	b	0x1006d0644 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xfcc>
1006d0554:     	str	w8, [x9, #0x7c8]
1006d0558:     	adrp	x22, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d055c:     	add	x22, x22, #0xa48
1006d0560:     	ldr	x1, [x22, #0x180]
1006d0564:     	ldr	x2, [x1, #0x18]
1006d0568:     	mov	x0, x27
1006d056c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006d0570:     	str	x0, [x22]
1006d0574:     	tbnz	x0, #0x3f, 0x1006d0a98 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1420>
1006d0578:     	ldrb	w8, [x27, #0x9]
1006d057c:     	mov	w9, #0x1                ; =1
1006d0580:     	lsl	x8, x9, x8
1006d0584:     	add	x8, x27, x8
1006d0588:     	add	x22, x8, #0x20
1006d058c:     	add	x8, x22, x0, lsl #4
1006d0590:     	ldr	x1, [x8, #0x8]
1006d0594:     	cbz	x1, 0x1006d0a64 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x13ec>
1006d0598:     	mov	w8, #0x4a               ; =74
1006d059c:     	str	w8, [x25, #0x28]
1006d05a0:     	mov	x0, x24
1006d05a4:     	mov	x2, x20
1006d05a8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006d05ac:     	cbz	x0, 0x1006d05d4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xf5c>
1006d05b0:     	str	x0, [sp, #0xb0]
1006d05b4:     	ldr	x8, [x26]
1006d05b8:     	add	x8, x8, #0x1
1006d05bc:     	str	x8, [x26]
1006d05c0:     	add	x1, sp, #0xb0
1006d05c4:     	mov	x0, x24
1006d05c8:     	mov	x2, x26
1006d05cc:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
1006d05d0:     	b	0x1006d05ec <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xf74>
1006d05d4:     	ldr	q0, [x24, #0x60]
1006d05d8:     	str	q0, [sp, #0xb0]
1006d05dc:     	ldr	x8, [x24, #0x70]
1006d05e0:     	str	x8, [sp, #0xc0]
1006d05e4:     	stp	xzr, xzr, [x28, #0x8]
1006d05e8:     	str	xzr, [x28]
1006d05ec:     	ldr	x27, [sp, #0x40]
1006d05f0:     	ldr	q0, [sp, #0xb0]
1006d05f4:     	stur	q0, [x29, #-0xa0]
1006d05f8:     	ldr	x8, [sp, #0xc0]
1006d05fc:     	stur	x8, [x29, #-0x90]
1006d0600:     	stp	xzr, xzr, [sp, #0xb8]
1006d0604:     	str	xzr, [sp, #0xb0]
1006d0608:     	ldr	x8, [x26]
1006d060c:     	subs	x8, x8, #0x1
1006d0610:     	str	x8, [x26]
1006d0614:     	b.ne	0x1006d0628 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xfb0>
1006d0618:     	ldr	x8, [x26, #0x8]
1006d061c:     	ldr	x8, [x8, #0x30]
1006d0620:     	mov	x0, x26
1006d0624:     	blr	x8
1006d0628:     	ldur	q0, [x29, #-0xa0]
1006d062c:     	str	q0, [sp, #0xb0]
1006d0630:     	ldur	x8, [x29, #-0x90]
1006d0634:     	str	x8, [sp, #0xc0]
1006d0638:     	mov	w1, #0x4a               ; =74
1006d063c:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d0640:     	ldr	x26, [sp, #0x48]
1006d0644:     	ldr	q0, [sp, #0xb0]
1006d0648:     	str	q0, [sp, #0x90]
1006d064c:     	ldr	x8, [sp, #0xc0]
1006d0650:     	str	x8, [sp, #0xa0]
1006d0654:     	stp	xzr, xzr, [sp, #0xb8]
1006d0658:     	str	xzr, [sp, #0xb0]
1006d065c:     	ldr	x0, [x24, #0x140]
1006d0660:     	str	x26, [x24, #0x140]
1006d0664:     	cbz	x0, 0x1006d068c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1014>
1006d0668:     	ldr	x8, [x0]
1006d066c:     	subs	x8, x8, #0x1
1006d0670:     	str	x8, [x0]
1006d0674:     	b.ne	0x1006d068c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1014>
1006d0678:     	ldr	x8, [x0, #0x8]
1006d067c:     	ldr	x8, [x8, #0x30]
1006d0680:     	mov	x22, x1
1006d0684:     	blr	x8
1006d0688:     	mov	x1, x22
1006d068c:     	mov	x26, #0x0               ; =0
1006d0690:     	ldr	q0, [sp, #0x90]
1006d0694:     	str	q0, [sp, #0xb0]
1006d0698:     	ldr	x8, [sp, #0xa0]
1006d069c:     	str	x8, [sp, #0xc0]
1006d06a0:     	b	0x1006cf9bc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x344>
1006d06a4:     	add	x1, sp, #0xb0
1006d06a8:     	mov	x0, x24
1006d06ac:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006d06b0:     	ldr	x27, [sp, #0x40]
1006d06b4:     	tbz	w0, #0x0, 0x1006d0acc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1454>
1006d06b8:     	mov	w1, #0x0                ; =0
1006d06bc:     	ldr	x8, [sp, #0xc0]
1006d06c0:     	cbz	x8, 0x1006d07a4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x112c>
1006d06c4:     	ldr	x9, [x8, #0x18]
1006d06c8:     	cmp	x9, x25
1006d06cc:     	b.ne	0x1006d07a4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x112c>
1006d06d0:     	ldr	w8, [x8, #0x24]
1006d06d4:     	str	w8, [x25, #0x28]
1006d06d8:     	b	0x1006d07a4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x112c>
1006d06dc:     	ldr	q0, [x24, #0x60]
1006d06e0:     	str	q0, [sp, #0xb0]
1006d06e4:     	ldr	x8, [x24, #0x70]
1006d06e8:     	str	x8, [sp, #0xc0]
1006d06ec:     	stp	xzr, xzr, [x24, #0x68]
1006d06f0:     	stur	xzr, [x24, #0x60]
1006d06f4:     	mov	w1, #0x4f               ; =79
1006d06f8:     	ldr	x27, [sp, #0x40]
1006d06fc:     	b	0x1006d0750 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x10d8>
1006d0700:     	ldr	q0, [x24, #0x60]
1006d0704:     	str	q0, [sp, #0xb0]
1006d0708:     	ldr	x8, [x24, #0x70]
1006d070c:     	str	x8, [sp, #0xc0]
1006d0710:     	stp	xzr, xzr, [x24, #0x68]
1006d0714:     	stur	xzr, [x24, #0x60]
1006d0718:     	mov	w1, #0x4f               ; =79
1006d071c:     	b	0x1006d0750 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x10d8>
1006d0720:     	add	x1, sp, #0xb0
1006d0724:     	mov	x0, x24
1006d0728:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006d072c:     	tbz	w0, #0x0, 0x1006d0adc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1464>
1006d0730:     	mov	w1, #0x0                ; =0
1006d0734:     	ldr	x8, [sp, #0xc0]
1006d0738:     	cbz	x8, 0x1006d0750 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x10d8>
1006d073c:     	ldr	x9, [x8, #0x18]
1006d0740:     	cmp	x9, x25
1006d0744:     	b.ne	0x1006d0750 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x10d8>
1006d0748:     	ldr	w8, [x8, #0x24]
1006d074c:     	str	w8, [x25, #0x28]
1006d0750:     	ldr	q0, [sp, #0xb0]
1006d0754:     	stur	q0, [x29, #-0xa0]
1006d0758:     	ldr	x8, [sp, #0xc0]
1006d075c:     	stur	x8, [x29, #-0x90]
1006d0760:     	stp	xzr, xzr, [sp, #0xb8]
1006d0764:     	str	xzr, [sp, #0xb0]
1006d0768:     	ldr	x8, [x28]
1006d076c:     	subs	x8, x8, #0x1
1006d0770:     	str	x8, [x28]
1006d0774:     	b.ne	0x1006d0790 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1118>
1006d0778:     	ldr	x8, [x28, #0x8]
1006d077c:     	ldr	x8, [x8, #0x30]
1006d0780:     	mov	x0, x28
1006d0784:     	mov	x22, x1
1006d0788:     	blr	x8
1006d078c:     	mov	x1, x22
1006d0790:     	ldur	q0, [x29, #-0xa0]
1006d0794:     	str	q0, [sp, #0xb0]
1006d0798:     	ldur	x8, [x29, #-0x90]
1006d079c:     	str	x8, [sp, #0xc0]
1006d07a0:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d07a4:     	ldr	q0, [sp, #0xb0]
1006d07a8:     	str	q0, [sp, #0x90]
1006d07ac:     	ldr	x8, [sp, #0xc0]
1006d07b0:     	str	x8, [sp, #0xa0]
1006d07b4:     	stp	xzr, xzr, [sp, #0xb8]
1006d07b8:     	str	xzr, [sp, #0xb0]
1006d07bc:     	ldr	x0, [x24, #0x140]
1006d07c0:     	ldr	x8, [sp, #0x48]
1006d07c4:     	str	x8, [x24, #0x140]
1006d07c8:     	cbz	x0, 0x1006d07f0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1178>
1006d07cc:     	ldr	x8, [x0]
1006d07d0:     	subs	x8, x8, #0x1
1006d07d4:     	str	x8, [x0]
1006d07d8:     	b.ne	0x1006d07f0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1178>
1006d07dc:     	ldr	x8, [x0, #0x8]
1006d07e0:     	ldr	x8, [x8, #0x30]
1006d07e4:     	mov	x22, x1
1006d07e8:     	blr	x8
1006d07ec:     	mov	x1, x22
1006d07f0:     	ldr	q0, [sp, #0x90]
1006d07f4:     	str	q0, [sp, #0xb0]
1006d07f8:     	ldr	x8, [sp, #0xa0]
1006d07fc:     	str	x8, [sp, #0xc0]
1006d0800:     	ldr	q0, [sp, #0xb0]
1006d0804:     	str	q0, [sp, #0x70]
1006d0808:     	ldr	x8, [sp, #0xc0]
1006d080c:     	str	x8, [sp, #0x80]
1006d0810:     	stp	xzr, xzr, [sp, #0xb8]
1006d0814:     	str	xzr, [sp, #0xb0]
1006d0818:     	cbz	x26, 0x1006d0844 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x11cc>
1006d081c:     	ldr	x8, [x26]
1006d0820:     	subs	x8, x8, #0x1
1006d0824:     	str	x8, [x26]
1006d0828:     	b.ne	0x1006d0844 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x11cc>
1006d082c:     	ldr	x8, [x26, #0x8]
1006d0830:     	ldr	x8, [x8, #0x30]
1006d0834:     	mov	x0, x26
1006d0838:     	mov	x22, x1
1006d083c:     	blr	x8
1006d0840:     	mov	x1, x22
1006d0844:     	ldr	x0, [sp, #0x38]
1006d0848:     	ldr	x8, [x0]
1006d084c:     	subs	x8, x8, #0x1
1006d0850:     	str	x8, [x0]
1006d0854:     	b.ne	0x1006d086c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x11f4>
1006d0858:     	ldr	x8, [x0, #0x8]
1006d085c:     	ldr	x8, [x8, #0x30]
1006d0860:     	mov	x22, x1
1006d0864:     	blr	x8
1006d0868:     	mov	x1, x22
1006d086c:     	ldr	q0, [sp, #0x70]
1006d0870:     	str	q0, [sp, #0xb0]
1006d0874:     	ldr	x8, [sp, #0x80]
1006d0878:     	str	x8, [sp, #0xc0]
1006d087c:     	b	0x1006cf9bc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x344>
1006d0880:     	ldr	x8, [x26]
1006d0884:     	subs	x8, x8, #0x1
1006d0888:     	str	x8, [x26]
1006d088c:     	ldr	x27, [sp, #0x40]
1006d0890:     	b.ne	0x1006d08a4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x122c>
1006d0894:     	ldr	x8, [x26, #0x8]
1006d0898:     	ldr	x8, [x8, #0x30]
1006d089c:     	mov	x0, x26
1006d08a0:     	blr	x8
1006d08a4:     	ldr	x0, [sp, #0x38]
1006d08a8:     	ldr	x8, [x0]
1006d08ac:     	subs	x8, x8, #0x1
1006d08b0:     	str	x8, [x0]
1006d08b4:     	b.ne	0x1006cfd74 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x6fc>
1006d08b8:     	ldr	x8, [x0, #0x8]
1006d08bc:     	ldr	x8, [x8, #0x30]
1006d08c0:     	blr	x8
1006d08c4:     	b	0x1006cfd74 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x6fc>
1006d08c8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d08cc:     	ldr	x1, [x8, #0xbd0]
1006d08d0:     	bl	0x1006c9f84 <_GET_STRING_DICT_VALUE>
1006d08d4:     	mov	x1, x0
1006d08d8:     	b	0x1006d0910 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1298>
1006d08dc:     	mov	x28, x27
1006d08e0:     	adrp	x27, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d08e4:     	add	x27, x27, #0xa50
1006d08e8:     	ldr	x1, [x27, #0x180]
1006d08ec:     	ldr	x2, [x1, #0x18]
1006d08f0:     	mov	x0, x26
1006d08f4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006d08f8:     	str	x0, [x27]
1006d08fc:     	mov	x27, x28
1006d0900:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d0904:     	tbnz	x0, #0x3f, 0x1006d0914 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x129c>
1006d0908:     	add	x8, x22, x0, lsl #4
1006d090c:     	ldr	x1, [x8, #0x8]
1006d0910:     	cbnz	x1, 0x1006cf984 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x30c>
1006d0914:     	add	x1, sp, #0xb0
1006d0918:     	sub	x2, x29, #0x80
1006d091c:     	mov	x0, x24
1006d0920:     	bl	0x102496d08 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server.cold.2>
1006d0924:     	tbz	w0, #0x0, 0x1006d0930 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x12b8>
1006d0928:     	mov	x26, #0x0               ; =0
1006d092c:     	b	0x1006cf9b8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x340>
1006d0930:     	ldur	x1, [x29, #-0x80]
1006d0934:     	b	0x1006cf984 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x30c>
1006d0938:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1006d093c:     	add	x0, x0, #0x9c7
1006d0940:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1006d0944:     	mov	x0, x24
1006d0948:     	bl	0x1006cc8f0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006d094c:     	tbz	w0, #0x0, 0x1006d09d0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1358>
1006d0950:     	cbz	x28, 0x1006d0974 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x12fc>
1006d0954:     	ldr	x8, [x28]
1006d0958:     	subs	x8, x8, #0x1
1006d095c:     	str	x8, [x28]
1006d0960:     	b.ne	0x1006d0974 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x12fc>
1006d0964:     	ldr	x8, [x28, #0x8]
1006d0968:     	ldr	x8, [x8, #0x30]
1006d096c:     	mov	x0, x28
1006d0970:     	blr	x8
1006d0974:     	ldr	x0, [sp, #0x38]
1006d0978:     	ldr	x8, [x0]
1006d097c:     	subs	x8, x8, #0x1
1006d0980:     	str	x8, [x0]
1006d0984:     	b.ne	0x1006d0994 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x131c>
1006d0988:     	ldr	x8, [x0, #0x8]
1006d098c:     	ldr	x8, [x8, #0x30]
1006d0990:     	blr	x8
1006d0994:     	bl	0x1006cdf28 <_module_var_accessor_backend$services$canvas_collaboration$host_ports$CollaborationError>
1006d0998:     	cbz	x0, 0x1006d0aec <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1474>
1006d099c:     	mov	x1, x0
1006d09a0:     	mov	w8, #0x51               ; =81
1006d09a4:     	str	w8, [x25, #0x28]
1006d09a8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d09ac:     	ldr	x2, [x8, #0xc00]
1006d09b0:     	mov	x0, x24
1006d09b4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006d09b8:     	cbz	x0, 0x1006d09f8 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1380>
1006d09bc:     	str	x0, [sp, #0xb0]
1006d09c0:     	add	x1, sp, #0xb0
1006d09c4:     	mov	x0, x24
1006d09c8:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1006d09cc:     	b	0x1006d0a10 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1398>
1006d09d0:     	ldr	q0, [x24, #0x60]
1006d09d4:     	str	q0, [sp, #0xb0]
1006d09d8:     	ldr	x8, [x24, #0x70]
1006d09dc:     	str	x8, [sp, #0xc0]
1006d09e0:     	stp	xzr, xzr, [x24, #0x68]
1006d09e4:     	stur	xzr, [x24, #0x60]
1006d09e8:     	mov	w1, #0x4b               ; =75
1006d09ec:     	mov	x26, x28
1006d09f0:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d09f4:     	b	0x1006d0800 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1188>
1006d09f8:     	ldr	q0, [x24, #0x60]
1006d09fc:     	str	q0, [sp, #0xb0]
1006d0a00:     	ldr	x8, [x24, #0x70]
1006d0a04:     	str	x8, [sp, #0xc0]
1006d0a08:     	stp	xzr, xzr, [x24, #0x68]
1006d0a0c:     	stur	xzr, [x24, #0x60]
1006d0a10:     	mov	w1, #0x51               ; =81
1006d0a14:     	mov	x26, x28
1006d0a18:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d0a1c:     	b	0x1006cf9bc <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x344>
1006d0a20:     	str	xzr, [x24, #0x90]
1006d0a24:     	mov	x0, x24
1006d0a28:     	bl	0x1006ccbfc <_SET_CURRENT_EXCEPTION_TYPE0>
1006d0a2c:     	ldr	x8, [x24, #0x60]
1006d0a30:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d0a34:     	str	x8, [sp, #0xb0]
1006d0a38:     	ldur	q0, [x24, #0x68]
1006d0a3c:     	stur	q0, [sp, #0xb8]
1006d0a40:     	stp	xzr, xzr, [x24, #0x60]
1006d0a44:     	stur	xzr, [x24, #0x70]
1006d0a48:     	mov	w1, #0x4b               ; =75
1006d0a4c:     	b	0x1006d0800 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1188>
1006d0a50:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d0a54:     	ldr	x1, [x8, #0xbc8]
1006d0a58:     	bl	0x1006c9f84 <_GET_STRING_DICT_VALUE>
1006d0a5c:     	mov	x1, x0
1006d0a60:     	b	0x1006d0a94 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x141c>
1006d0a64:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d0a68:     	add	x8, x8, #0xa48
1006d0a6c:     	ldr	x1, [x8, #0x180]
1006d0a70:     	ldr	x2, [x1, #0x18]
1006d0a74:     	mov	x0, x27
1006d0a78:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006d0a7c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d0a80:     	add	x8, x8, #0xa48
1006d0a84:     	str	x0, [x8]
1006d0a88:     	tbnz	x0, #0x3f, 0x1006d0a98 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1420>
1006d0a8c:     	add	x8, x22, x0, lsl #4
1006d0a90:     	ldr	x1, [x8, #0x8]
1006d0a94:     	cbnz	x1, 0x1006d0598 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xf20>
1006d0a98:     	add	x1, sp, #0xb0
1006d0a9c:     	sub	x2, x29, #0xa0
1006d0aa0:     	mov	x0, x24
1006d0aa4:     	bl	0x102496c68 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server.cold.1>
1006d0aa8:     	ldr	x27, [sp, #0x40]
1006d0aac:     	tbnz	w0, #0x0, 0x1006d05f0 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xf78>
1006d0ab0:     	ldur	x1, [x29, #-0xa0]
1006d0ab4:     	b	0x1006d0598 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xf20>
1006d0ab8:     	mov	w1, #0x47               ; =71
1006d0abc:     	adrp	x28, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d0ac0:     	ldr	x8, [sp, #0xc0]
1006d0ac4:     	cbnz	x8, 0x1006d053c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xec4>
1006d0ac8:     	b	0x1006d0644 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0xfcc>
1006d0acc:     	mov	w1, #0x4c               ; =76
1006d0ad0:     	ldr	x8, [sp, #0xc0]
1006d0ad4:     	cbnz	x8, 0x1006d06c4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x104c>
1006d0ad8:     	b	0x1006d07a4 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x112c>
1006d0adc:     	mov	w1, #0x50               ; =80
1006d0ae0:     	ldr	x8, [sp, #0xc0]
1006d0ae4:     	cbnz	x8, 0x1006d073c <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x10c4>
1006d0ae8:     	b	0x1006d0750 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x10d8>
1006d0aec:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006d0af0:     	ldr	x2, [x8, #0xb18]
1006d0af4:     	add	x1, sp, #0xb0
1006d0af8:     	mov	x0, x24
1006d0afc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006d0b00:     	b	0x1006d0a10 <_impl_backend$services$canvas_collaboration$host_ports$$$function__5_bind_host_server+0x1398>
1006d0b04:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

