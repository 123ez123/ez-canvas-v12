; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_collaboration.geometry_presence
; NOT original source code.

00000001006bf2ec <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview>:
1006bf2ec:     	sub	sp, sp, #0x1d0
1006bf2f0:     	stp	x28, x27, [sp, #0x170]
1006bf2f4:     	stp	x26, x25, [sp, #0x180]
1006bf2f8:     	stp	x24, x23, [sp, #0x190]
1006bf2fc:     	stp	x22, x21, [sp, #0x1a0]
1006bf300:     	stp	x20, x19, [sp, #0x1b0]
1006bf304:     	stp	x29, x30, [sp, #0x1c0]
1006bf308:     	add	x29, sp, #0x1c0
1006bf30c:     	mov	x24, x0
1006bf310:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bf314:     	ldr	x8, [x8, #0x10]
1006bf318:     	ldr	x8, [x8]
1006bf31c:     	stur	x8, [x29, #-0x60]
1006bf320:     	ldp	x28, x25, [x2]
1006bf324:     	ldp	x27, x23, [x2, #0x10]
1006bf328:     	ldr	x19, [x2, #0x20]
1006bf32c:     	stp	xzr, xzr, [x29, #-0xa0]
1006bf330:     	stur	xzr, [x29, #-0x90]
1006bf334:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bf338:     	ldr	x26, [x8, #0x500]
1006bf33c:     	cbz	x26, 0x1006bf37c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x90>
1006bf340:     	ldr	x8, [x26]
1006bf344:     	cmp	x8, #0x2
1006bf348:     	b.lt	0x1006bf358 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x6c>
1006bf34c:     	sub	x8, x8, #0x1
1006bf350:     	str	x8, [x26]
1006bf354:     	b	0x1006bf37c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x90>
1006bf358:     	ldr	x9, [x26, #0x10]
1006bf35c:     	cbz	x9, 0x1006bf3a4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xb8>
1006bf360:     	subs	x8, x8, #0x1
1006bf364:     	str	x8, [x26]
1006bf368:     	b.ne	0x1006bf37c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x90>
1006bf36c:     	ldr	x8, [x26, #0x8]
1006bf370:     	ldr	x8, [x8, #0x30]
1006bf374:     	mov	x0, x26
1006bf378:     	blr	x8
1006bf37c:     	adrp	x20, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bf380:     	add	x20, x20, #0x4f8
1006bf384:     	ldr	x1, [x20]
1006bf388:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006bf38c:     	ldr	x2, [x8, #0x980]
1006bf390:     	mov	x0, x24
1006bf394:     	mov	w3, #0x50               ; =80
1006bf398:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006bf39c:     	mov	x26, x0
1006bf3a0:     	str	x0, [x20, #0x8]
1006bf3a4:     	ldr	x9, [x24, #0x38]
1006bf3a8:     	add	x10, x26, #0x58
1006bf3ac:     	ldr	x8, [x9, #0x8]
1006bf3b0:     	str	x8, [x26, #0x88]
1006bf3b4:     	str	x10, [x9, #0x8]
1006bf3b8:     	cbz	x8, 0x1006bf404 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x118>
1006bf3bc:     	ldrb	w9, [x8, #0x45]
1006bf3c0:     	cmp	w9, #0x1
1006bf3c4:     	b.eq	0x1006bf3e4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xf8>
1006bf3c8:     	ldr	x9, [x8, #0x38]
1006bf3cc:     	ldr	x10, [x8, #0x20]
1006bf3d0:     	ldrsw	x11, [x10, #0xa8]
1006bf3d4:     	add	x10, x10, x11, lsl #1
1006bf3d8:     	add	x10, x10, #0xb8
1006bf3dc:     	cmp	x9, x10
1006bf3e0:     	b.lo	0x1006bf404 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x118>
1006bf3e4:     	ldr	x9, [x26, #0x80]
1006bf3e8:     	cbz	x9, 0x1006bf404 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x118>
1006bf3ec:     	ldr	x8, [x8, #0x28]
1006bf3f0:     	str	x8, [x9, #0x10]
1006bf3f4:     	cbz	x8, 0x1006bf404 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x118>
1006bf3f8:     	ldr	x9, [x8]
1006bf3fc:     	add	x9, x9, #0x1
1006bf400:     	str	x9, [x8]
1006bf404:     	str	wzr, [x26, #0x40]
1006bf408:     	ldr	x8, [x26]
1006bf40c:     	add	x8, x8, #0x1
1006bf410:     	str	x8, [x26]
1006bf414:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bf418:     	ldr	x1, [x1, #0x98]
1006bf41c:     	mov	x0, x19
1006bf420:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006bf424:     	cbz	w0, 0x1006bf464 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x178>
1006bf428:     	cmn	w0, #0x1
1006bf42c:     	b.eq	0x1006bf5b8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x2cc>
1006bf430:     	mov	x0, x24
1006bf434:     	mov	x1, x19
1006bf438:     	bl	0x10256fa2c <_BUILTIN_LEN>
1006bf43c:     	cbz	x0, 0x1006bf5b8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x2cc>
1006bf440:     	mov	x20, x0
1006bf444:     	mov	w1, #0x3e8              ; =1000
1006bf448:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
1006bf44c:     	mov	x21, x0
1006bf450:     	ldr	x8, [x20]
1006bf454:     	subs	x8, x8, #0x1
1006bf458:     	str	x8, [x20]
1006bf45c:     	b.eq	0x1006bfae8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x7fc>
1006bf460:     	tbz	w21, #0x0, 0x1006bfafc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x810>
1006bf464:     	mov	x0, x24
1006bf468:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1006bf46c:     	mov	x20, x0
1006bf470:     	str	xzr, [sp, #0xb8]
1006bf474:     	mov	x21, #0x0               ; =0
1006bf478:     	mov	x26, #0x0               ; =0
1006bf47c:     	str	xzr, [sp, #0x90]
1006bf480:     	mov	x22, #0x0               ; =0
1006bf484:     	ldr	x8, [x24, #0x38]
1006bf488:     	ldr	x9, [x8, #0x8]
1006bf48c:     	ldp	x24, x9, [x9, #0x28]
1006bf490:     	str	x9, [x8, #0x8]
1006bf494:     	mov	w8, #-0x1               ; =-1
1006bf498:     	str	w8, [x24, #0x40]
1006bf49c:     	ldr	x0, [x24, #0x10]
1006bf4a0:     	cbz	x0, 0x1006bf4b8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1cc>
1006bf4a4:     	str	xzr, [x24, #0x10]
1006bf4a8:     	ldr	x8, [x0]
1006bf4ac:     	subs	x8, x8, #0x1
1006bf4b0:     	str	x8, [x0]
1006bf4b4:     	b.eq	0x1006bf9c4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x6d8>
1006bf4b8:     	ldr	x8, [x24]
1006bf4bc:     	subs	x8, x8, #0x1
1006bf4c0:     	str	x8, [x24]
1006bf4c4:     	b.ne	0x1006bf4d8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1ec>
1006bf4c8:     	ldr	x8, [x24, #0x8]
1006bf4cc:     	ldr	x8, [x8, #0x30]
1006bf4d0:     	mov	x0, x24
1006bf4d4:     	blr	x8
1006bf4d8:     	str	xzr, [x24, #0x88]
1006bf4dc:     	cbz	x22, 0x1006bf500 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x214>
1006bf4e0:     	ldr	x8, [x22]
1006bf4e4:     	subs	x8, x8, #0x1
1006bf4e8:     	str	x8, [x22]
1006bf4ec:     	b.ne	0x1006bf500 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x214>
1006bf4f0:     	ldr	x8, [x22, #0x8]
1006bf4f4:     	ldr	x8, [x8, #0x30]
1006bf4f8:     	mov	x0, x22
1006bf4fc:     	blr	x8
1006bf500:     	ldr	x0, [sp, #0x90]
1006bf504:     	cbz	x0, 0x1006bf524 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x238>
1006bf508:     	ldr	x8, [x0]
1006bf50c:     	subs	x8, x8, #0x1
1006bf510:     	str	x8, [x0]
1006bf514:     	b.ne	0x1006bf524 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x238>
1006bf518:     	ldr	x8, [x0, #0x8]
1006bf51c:     	ldr	x8, [x8, #0x30]
1006bf520:     	blr	x8
1006bf524:     	cbz	x26, 0x1006bf548 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x25c>
1006bf528:     	ldr	x8, [x26]
1006bf52c:     	subs	x8, x8, #0x1
1006bf530:     	str	x8, [x26]
1006bf534:     	b.ne	0x1006bf548 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x25c>
1006bf538:     	ldr	x8, [x26, #0x8]
1006bf53c:     	ldr	x8, [x8, #0x30]
1006bf540:     	mov	x0, x26
1006bf544:     	blr	x8
1006bf548:     	cbz	x21, 0x1006bf55c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x270>
1006bf54c:     	ldr	x8, [x21]
1006bf550:     	subs	x8, x8, #0x1
1006bf554:     	str	x8, [x21]
1006bf558:     	b.eq	0x1006bf9e4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x6f8>
1006bf55c:     	ldr	x0, [sp, #0xb8]
1006bf560:     	cbz	x0, 0x1006bf574 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x288>
1006bf564:     	ldr	x8, [x0]
1006bf568:     	subs	x8, x8, #0x1
1006bf56c:     	str	x8, [x0]
1006bf570:     	b.eq	0x1006bfa00 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x714>
1006bf574:     	ldr	x8, [x28]
1006bf578:     	subs	x8, x8, #0x1
1006bf57c:     	str	x8, [x28]
1006bf580:     	b.eq	0x1006bfa1c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x730>
1006bf584:     	ldr	x8, [x25]
1006bf588:     	subs	x8, x8, #0x1
1006bf58c:     	str	x8, [x25]
1006bf590:     	b.eq	0x1006bfa3c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x750>
1006bf594:     	ldr	x8, [x27]
1006bf598:     	subs	x8, x8, #0x1
1006bf59c:     	str	x8, [x27]
1006bf5a0:     	b.eq	0x1006bfa5c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x770>
1006bf5a4:     	ldr	x8, [x23]
1006bf5a8:     	subs	x8, x8, #0x1
1006bf5ac:     	str	x8, [x23]
1006bf5b0:     	b.ne	0x1006bfa8c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x7a0>
1006bf5b4:     	b	0x1006bfa7c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x790>
1006bf5b8:     	stp	x28, x24, [sp, #0x98]
1006bf5bc:     	mov	x28, x25
1006bf5c0:     	mov	x25, x27
1006bf5c4:     	mov	x27, x23
1006bf5c8:     	mov	x10, #0x0               ; =0
1006bf5cc:     	mov	x21, #0x0               ; =0
1006bf5d0:     	stp	xzr, xzr, [sp, #0xa8]
1006bf5d4:     	mov	x9, #0x0                ; =0
1006bf5d8:     	ldr	q0, [x24, #0x60]
1006bf5dc:     	stur	q0, [x29, #-0xa0]
1006bf5e0:     	ldr	x8, [x24, #0x70]
1006bf5e4:     	stur	x8, [x29, #-0x90]
1006bf5e8:     	stp	xzr, xzr, [x24, #0x68]
1006bf5ec:     	str	xzr, [x24, #0x60]
1006bf5f0:     	mov	w22, #0x6               ; =6
1006bf5f4:     	mov	x24, x19
1006bf5f8:     	ldur	x23, [x29, #-0x90]
1006bf5fc:     	cbz	x23, 0x1006bf640 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x354>
1006bf600:     	ldr	x8, [x23, #0x18]
1006bf604:     	cmp	x8, x26
1006bf608:     	b.eq	0x1006bf698 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x3ac>
1006bf60c:     	mov	x20, x10
1006bf610:     	mov	x19, x21
1006bf614:     	mov	x21, x9
1006bf618:     	mov	x0, x26
1006bf61c:     	mov	x1, x22
1006bf620:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006bf624:     	str	x23, [x0, #0x10]
1006bf628:     	ldr	x8, [x23]
1006bf62c:     	add	x8, x8, #0x1
1006bf630:     	str	x8, [x23]
1006bf634:     	ldur	x8, [x29, #-0x90]
1006bf638:     	cbnz	x8, 0x1006bf660 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x374>
1006bf63c:     	b	0x1006bf688 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x39c>
1006bf640:     	mov	x20, x10
1006bf644:     	mov	x19, x21
1006bf648:     	mov	x21, x9
1006bf64c:     	mov	x0, x26
1006bf650:     	mov	x1, x22
1006bf654:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006bf658:     	ldur	x8, [x29, #-0x90]
1006bf65c:     	cbz	x8, 0x1006bf688 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x39c>
1006bf660:     	ldr	x9, [x8]
1006bf664:     	subs	x9, x9, #0x1
1006bf668:     	str	x9, [x8]
1006bf66c:     	b.ne	0x1006bf688 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x39c>
1006bf670:     	ldr	x9, [x8, #0x8]
1006bf674:     	ldr	x9, [x9, #0x30]
1006bf678:     	mov	x22, x0
1006bf67c:     	mov	x0, x8
1006bf680:     	blr	x9
1006bf684:     	mov	x0, x22
1006bf688:     	stur	x0, [x29, #-0x90]
1006bf68c:     	mov	x9, x21
1006bf690:     	mov	x21, x19
1006bf694:     	mov	x10, x20
1006bf698:     	str	x10, [sp, #0xb8]
1006bf69c:     	stp	x21, x10, [sp, #0x40]
1006bf6a0:     	mov	x19, x21
1006bf6a4:     	ldp	x8, x10, [sp, #0xa8]
1006bf6a8:     	stp	x9, x10, [sp, #0x30]
1006bf6ac:     	mov	x21, x9
1006bf6b0:     	stp	x24, x8, [sp, #0x20]
1006bf6b4:     	mov	x23, x27
1006bf6b8:     	stp	x25, x27, [sp, #0x10]
1006bf6bc:     	mov	x27, x25
1006bf6c0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006bf6c4:     	add	x1, x1, #0xcc9
1006bf6c8:     	mov	x25, x28
1006bf6cc:     	str	x28, [sp, #0x8]
1006bf6d0:     	ldr	x28, [sp, #0x98]
1006bf6d4:     	str	x28, [sp]
1006bf6d8:     	mov	x0, x26
1006bf6dc:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006bf6e0:     	adrp	x20, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bf6e4:     	ldr	x0, [x20, #0x500]
1006bf6e8:     	cmp	x26, x0
1006bf6ec:     	b.ne	0x1006bf710 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x424>
1006bf6f0:     	ldr	x8, [x0]
1006bf6f4:     	subs	x8, x8, #0x1
1006bf6f8:     	str	x8, [x0]
1006bf6fc:     	b.ne	0x1006bf70c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x420>
1006bf700:     	ldr	x8, [x0, #0x8]
1006bf704:     	ldr	x8, [x8, #0x30]
1006bf708:     	blr	x8
1006bf70c:     	str	xzr, [x20, #0x500]
1006bf710:     	ldr	x8, [sp, #0xa0]
1006bf714:     	ldr	x8, [x8, #0x38]
1006bf718:     	ldr	x9, [x8, #0x8]
1006bf71c:     	ldp	x22, x9, [x9, #0x28]
1006bf720:     	str	x9, [x8, #0x8]
1006bf724:     	mov	w8, #-0x1               ; =-1
1006bf728:     	str	w8, [x22, #0x40]
1006bf72c:     	ldr	x0, [x22, #0x10]
1006bf730:     	cbz	x0, 0x1006bf748 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x45c>
1006bf734:     	str	xzr, [x22, #0x10]
1006bf738:     	ldr	x8, [x0]
1006bf73c:     	subs	x8, x8, #0x1
1006bf740:     	str	x8, [x0]
1006bf744:     	b.eq	0x1006bf9a0 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x6b4>
1006bf748:     	ldr	x8, [x22]
1006bf74c:     	subs	x8, x8, #0x1
1006bf750:     	str	x8, [x22]
1006bf754:     	ldp	x20, x26, [sp, #0xa8]
1006bf758:     	b.ne	0x1006bf76c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x480>
1006bf75c:     	ldr	x8, [x22, #0x8]
1006bf760:     	ldr	x8, [x8, #0x30]
1006bf764:     	mov	x0, x22
1006bf768:     	blr	x8
1006bf76c:     	str	xzr, [x22, #0x88]
1006bf770:     	ldur	q0, [x29, #-0xa0]
1006bf774:     	str	q0, [sp, #0xc0]
1006bf778:     	ldur	x8, [x29, #-0x90]
1006bf77c:     	str	x8, [sp, #0xd0]
1006bf780:     	stp	xzr, xzr, [x29, #-0xa0]
1006bf784:     	stur	xzr, [x29, #-0x90]
1006bf788:     	cbz	x20, 0x1006bf7ac <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x4c0>
1006bf78c:     	ldr	x8, [x20]
1006bf790:     	subs	x8, x8, #0x1
1006bf794:     	str	x8, [x20]
1006bf798:     	b.ne	0x1006bf7ac <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x4c0>
1006bf79c:     	ldr	x8, [x20, #0x8]
1006bf7a0:     	ldr	x8, [x8, #0x30]
1006bf7a4:     	mov	x0, x20
1006bf7a8:     	blr	x8
1006bf7ac:     	cbz	x21, 0x1006bf7d0 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x4e4>
1006bf7b0:     	ldr	x8, [x21]
1006bf7b4:     	subs	x8, x8, #0x1
1006bf7b8:     	str	x8, [x21]
1006bf7bc:     	b.ne	0x1006bf7d0 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x4e4>
1006bf7c0:     	ldr	x8, [x21, #0x8]
1006bf7c4:     	ldr	x8, [x8, #0x30]
1006bf7c8:     	mov	x0, x21
1006bf7cc:     	blr	x8
1006bf7d0:     	mov	x20, x19
1006bf7d4:     	cbz	x26, 0x1006bf7f8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x50c>
1006bf7d8:     	ldr	x8, [x26]
1006bf7dc:     	subs	x8, x8, #0x1
1006bf7e0:     	str	x8, [x26]
1006bf7e4:     	b.ne	0x1006bf7f8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x50c>
1006bf7e8:     	ldr	x8, [x26, #0x8]
1006bf7ec:     	ldr	x8, [x8, #0x30]
1006bf7f0:     	mov	x0, x26
1006bf7f4:     	blr	x8
1006bf7f8:     	cbz	x20, 0x1006bf81c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x530>
1006bf7fc:     	ldr	x8, [x20]
1006bf800:     	subs	x8, x8, #0x1
1006bf804:     	str	x8, [x20]
1006bf808:     	b.ne	0x1006bf81c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x530>
1006bf80c:     	ldr	x8, [x20, #0x8]
1006bf810:     	ldr	x8, [x8, #0x30]
1006bf814:     	mov	x0, x20
1006bf818:     	blr	x8
1006bf81c:     	ldr	x21, [sp, #0xa0]
1006bf820:     	ldr	x0, [sp, #0xb8]
1006bf824:     	cbz	x0, 0x1006bf844 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x558>
1006bf828:     	ldr	x8, [x0]
1006bf82c:     	subs	x8, x8, #0x1
1006bf830:     	str	x8, [x0]
1006bf834:     	b.ne	0x1006bf844 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x558>
1006bf838:     	ldr	x8, [x0, #0x8]
1006bf83c:     	ldr	x8, [x8, #0x30]
1006bf840:     	blr	x8
1006bf844:     	ldr	q0, [sp, #0xc0]
1006bf848:     	stur	q0, [x29, #-0xa0]
1006bf84c:     	ldr	x8, [sp, #0xd0]
1006bf850:     	stur	x8, [x29, #-0x90]
1006bf854:     	ldr	x8, [x28]
1006bf858:     	subs	x8, x8, #0x1
1006bf85c:     	str	x8, [x28]
1006bf860:     	b.eq	0x1006bf90c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x620>
1006bf864:     	ldr	x8, [x25]
1006bf868:     	subs	x8, x8, #0x1
1006bf86c:     	str	x8, [x25]
1006bf870:     	b.eq	0x1006bf92c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x640>
1006bf874:     	ldr	x8, [x27]
1006bf878:     	subs	x8, x8, #0x1
1006bf87c:     	str	x8, [x27]
1006bf880:     	b.eq	0x1006bf94c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x660>
1006bf884:     	ldr	x8, [x23]
1006bf888:     	subs	x8, x8, #0x1
1006bf88c:     	str	x8, [x23]
1006bf890:     	b.eq	0x1006bf96c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x680>
1006bf894:     	ldr	x8, [x24]
1006bf898:     	subs	x8, x8, #0x1
1006bf89c:     	str	x8, [x24]
1006bf8a0:     	b.eq	0x1006bf98c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x6a0>
1006bf8a4:     	ldur	x8, [x29, #-0x90]
1006bf8a8:     	ldp	x0, x20, [x21, #0x60]
1006bf8ac:     	ldr	x19, [x21, #0x70]
1006bf8b0:     	ldur	q0, [x29, #-0xa0]
1006bf8b4:     	str	q0, [x21, #0x60]
1006bf8b8:     	str	x8, [x21, #0x70]
1006bf8bc:     	cbz	x0, 0x1006bf8dc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x5f0>
1006bf8c0:     	ldr	x8, [x0]
1006bf8c4:     	subs	x8, x8, #0x1
1006bf8c8:     	str	x8, [x0]
1006bf8cc:     	b.ne	0x1006bf8dc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x5f0>
1006bf8d0:     	ldr	x8, [x0, #0x8]
1006bf8d4:     	ldr	x8, [x8, #0x30]
1006bf8d8:     	blr	x8
1006bf8dc:     	cbz	x20, 0x1006bf900 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x614>
1006bf8e0:     	ldr	x8, [x20]
1006bf8e4:     	subs	x8, x8, #0x1
1006bf8e8:     	str	x8, [x20]
1006bf8ec:     	b.ne	0x1006bf900 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x614>
1006bf8f0:     	ldr	x8, [x20, #0x8]
1006bf8f4:     	ldr	x8, [x8, #0x30]
1006bf8f8:     	mov	x0, x20
1006bf8fc:     	blr	x8
1006bf900:     	mov	x20, #0x0               ; =0
1006bf904:     	cbnz	x19, 0x1006bfa8c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x7a0>
1006bf908:     	b	0x1006bfaac <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x7c0>
1006bf90c:     	ldr	x8, [x28, #0x8]
1006bf910:     	ldr	x8, [x8, #0x30]
1006bf914:     	mov	x0, x28
1006bf918:     	blr	x8
1006bf91c:     	ldr	x8, [x25]
1006bf920:     	subs	x8, x8, #0x1
1006bf924:     	str	x8, [x25]
1006bf928:     	b.ne	0x1006bf874 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x588>
1006bf92c:     	ldr	x8, [x25, #0x8]
1006bf930:     	ldr	x8, [x8, #0x30]
1006bf934:     	mov	x0, x25
1006bf938:     	blr	x8
1006bf93c:     	ldr	x8, [x27]
1006bf940:     	subs	x8, x8, #0x1
1006bf944:     	str	x8, [x27]
1006bf948:     	b.ne	0x1006bf884 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x598>
1006bf94c:     	ldr	x8, [x27, #0x8]
1006bf950:     	ldr	x8, [x8, #0x30]
1006bf954:     	mov	x0, x27
1006bf958:     	blr	x8
1006bf95c:     	ldr	x8, [x23]
1006bf960:     	subs	x8, x8, #0x1
1006bf964:     	str	x8, [x23]
1006bf968:     	b.ne	0x1006bf894 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x5a8>
1006bf96c:     	ldr	x8, [x23, #0x8]
1006bf970:     	ldr	x8, [x8, #0x30]
1006bf974:     	mov	x0, x23
1006bf978:     	blr	x8
1006bf97c:     	ldr	x8, [x24]
1006bf980:     	subs	x8, x8, #0x1
1006bf984:     	str	x8, [x24]
1006bf988:     	b.ne	0x1006bf8a4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x5b8>
1006bf98c:     	ldr	x8, [x24, #0x8]
1006bf990:     	ldr	x8, [x8, #0x30]
1006bf994:     	mov	x0, x24
1006bf998:     	blr	x8
1006bf99c:     	b	0x1006bf8a4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x5b8>
1006bf9a0:     	ldr	x8, [x0, #0x8]
1006bf9a4:     	ldr	x8, [x8, #0x30]
1006bf9a8:     	blr	x8
1006bf9ac:     	ldr	x8, [x22]
1006bf9b0:     	subs	x8, x8, #0x1
1006bf9b4:     	str	x8, [x22]
1006bf9b8:     	ldp	x20, x26, [sp, #0xa8]
1006bf9bc:     	b.ne	0x1006bf76c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x480>
1006bf9c0:     	b	0x1006bf75c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x470>
1006bf9c4:     	ldr	x8, [x0, #0x8]
1006bf9c8:     	ldr	x8, [x8, #0x30]
1006bf9cc:     	blr	x8
1006bf9d0:     	ldr	x8, [x24]
1006bf9d4:     	subs	x8, x8, #0x1
1006bf9d8:     	str	x8, [x24]
1006bf9dc:     	b.ne	0x1006bf4d8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1ec>
1006bf9e0:     	b	0x1006bf4c8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1dc>
1006bf9e4:     	ldr	x8, [x21, #0x8]
1006bf9e8:     	ldr	x8, [x8, #0x30]
1006bf9ec:     	mov	x0, x21
1006bf9f0:     	blr	x8
1006bf9f4:     	ldr	x0, [sp, #0xb8]
1006bf9f8:     	cbnz	x0, 0x1006bf564 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x278>
1006bf9fc:     	b	0x1006bf574 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x288>
1006bfa00:     	ldr	x8, [x0, #0x8]
1006bfa04:     	ldr	x8, [x8, #0x30]
1006bfa08:     	blr	x8
1006bfa0c:     	ldr	x8, [x28]
1006bfa10:     	subs	x8, x8, #0x1
1006bfa14:     	str	x8, [x28]
1006bfa18:     	b.ne	0x1006bf584 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x298>
1006bfa1c:     	ldr	x8, [x28, #0x8]
1006bfa20:     	ldr	x8, [x8, #0x30]
1006bfa24:     	mov	x0, x28
1006bfa28:     	blr	x8
1006bfa2c:     	ldr	x8, [x25]
1006bfa30:     	subs	x8, x8, #0x1
1006bfa34:     	str	x8, [x25]
1006bfa38:     	b.ne	0x1006bf594 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x2a8>
1006bfa3c:     	ldr	x8, [x25, #0x8]
1006bfa40:     	ldr	x8, [x8, #0x30]
1006bfa44:     	mov	x0, x25
1006bfa48:     	blr	x8
1006bfa4c:     	ldr	x8, [x27]
1006bfa50:     	subs	x8, x8, #0x1
1006bfa54:     	str	x8, [x27]
1006bfa58:     	b.ne	0x1006bf5a4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x2b8>
1006bfa5c:     	ldr	x8, [x27, #0x8]
1006bfa60:     	ldr	x8, [x8, #0x30]
1006bfa64:     	mov	x0, x27
1006bfa68:     	blr	x8
1006bfa6c:     	ldr	x8, [x23]
1006bfa70:     	subs	x8, x8, #0x1
1006bfa74:     	str	x8, [x23]
1006bfa78:     	b.ne	0x1006bfa8c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x7a0>
1006bfa7c:     	ldr	x8, [x23, #0x8]
1006bfa80:     	ldr	x8, [x8, #0x30]
1006bfa84:     	mov	x0, x23
1006bfa88:     	blr	x8
1006bfa8c:     	ldr	x8, [x19]
1006bfa90:     	subs	x8, x8, #0x1
1006bfa94:     	str	x8, [x19]
1006bfa98:     	b.ne	0x1006bfaac <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x7c0>
1006bfa9c:     	ldr	x8, [x19, #0x8]
1006bfaa0:     	ldr	x8, [x8, #0x30]
1006bfaa4:     	mov	x0, x19
1006bfaa8:     	blr	x8
1006bfaac:     	ldur	x8, [x29, #-0x60]
1006bfab0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bfab4:     	ldr	x9, [x9, #0x10]
1006bfab8:     	ldr	x9, [x9]
1006bfabc:     	cmp	x9, x8
1006bfac0:     	b.ne	0x1006c10a8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1dbc>
1006bfac4:     	mov	x0, x20
1006bfac8:     	ldp	x29, x30, [sp, #0x1c0]
1006bfacc:     	ldp	x20, x19, [sp, #0x1b0]
1006bfad0:     	ldp	x22, x21, [sp, #0x1a0]
1006bfad4:     	ldp	x24, x23, [sp, #0x190]
1006bfad8:     	ldp	x26, x25, [sp, #0x180]
1006bfadc:     	ldp	x28, x27, [sp, #0x170]
1006bfae0:     	add	sp, sp, #0x1d0
1006bfae4:     	ret
1006bfae8:     	ldr	x8, [x20, #0x8]
1006bfaec:     	ldr	x8, [x8, #0x30]
1006bfaf0:     	mov	x0, x20
1006bfaf4:     	blr	x8
1006bfaf8:     	tbnz	w21, #0x0, 0x1006bf464 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x178>
1006bfafc:     	mov	x0, x24
1006bfb00:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1006bfb04:     	str	x0, [sp, #0xa8]
1006bfb08:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bfb0c:     	ldr	x2, [x8, #0x518]
1006bfb10:     	mov	x0, x24
1006bfb14:     	mov	x1, x19
1006bfb18:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006bfb1c:     	mov	x21, x0
1006bfb20:     	stp	x28, x24, [sp, #0x98]
1006bfb24:     	cbz	x0, 0x1006bfb7c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x890>
1006bfb28:     	mov	w8, #0x9                ; =9
1006bfb2c:     	str	w8, [x26, #0x28]
1006bfb30:     	mov	x0, x24
1006bfb34:     	mov	x1, x21
1006bfb38:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006bfb3c:     	mov	x20, x0
1006bfb40:     	ldr	x8, [x21]
1006bfb44:     	subs	x8, x8, #0x1
1006bfb48:     	str	x8, [x21]
1006bfb4c:     	b.ne	0x1006bfb60 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x874>
1006bfb50:     	ldr	x8, [x21, #0x8]
1006bfb54:     	ldr	x8, [x8, #0x30]
1006bfb58:     	mov	x0, x21
1006bfb5c:     	blr	x8
1006bfb60:     	cbnz	x20, 0x1006bfbb4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x8c8>
1006bfb64:     	mov	x28, x25
1006bfb68:     	mov	x25, x27
1006bfb6c:     	mov	x27, x23
1006bfb70:     	mov	x10, #0x0               ; =0
1006bfb74:     	mov	x21, #0x0               ; =0
1006bfb78:     	b	0x1006bfb8c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x8a0>
1006bfb7c:     	mov	x28, x25
1006bfb80:     	mov	x25, x27
1006bfb84:     	mov	x27, x23
1006bfb88:     	mov	x10, #0x0               ; =0
1006bfb8c:     	str	xzr, [sp, #0xb0]
1006bfb90:     	mov	x9, #0x0                ; =0
1006bfb94:     	ldr	q0, [x24, #0x60]
1006bfb98:     	stur	q0, [x29, #-0xa0]
1006bfb9c:     	ldr	x8, [x24, #0x70]
1006bfba0:     	stur	x8, [x29, #-0x90]
1006bfba4:     	stp	xzr, xzr, [x24, #0x68]
1006bfba8:     	str	xzr, [x24, #0x60]
1006bfbac:     	mov	w22, #0x9               ; =9
1006bfbb0:     	b	0x1006bf5f4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x308>
1006bfbb4:     	mov	x0, x20
1006bfbb8:     	bl	0x102495f74 <_MAKE_ITERATOR>
1006bfbbc:     	ldr	x8, [x20]
1006bfbc0:     	subs	x8, x8, #0x1
1006bfbc4:     	str	x8, [x20]
1006bfbc8:     	b.ne	0x1006bfbe4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x8f8>
1006bfbcc:     	ldr	x8, [x20, #0x8]
1006bfbd0:     	ldr	x8, [x8, #0x30]
1006bfbd4:     	mov	x21, x0
1006bfbd8:     	mov	x0, x20
1006bfbdc:     	blr	x8
1006bfbe0:     	mov	x0, x21
1006bfbe4:     	cbz	x0, 0x1006bfb64 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x878>
1006bfbe8:     	ldr	x8, [x0, #0x8]
1006bfbec:     	ldr	x8, [x8, #0xe0]
1006bfbf0:     	str	x0, [sp, #0x70]
1006bfbf4:     	cbz	x8, 0x1006c0da8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1abc>
1006bfbf8:     	mov	x21, #0x0               ; =0
1006bfbfc:     	stp	xzr, xzr, [sp, #0xb0]
1006bfc00:     	str	xzr, [sp, #0x88]
1006bfc04:     	mov	x20, #0x0               ; =0
1006bfc08:     	mov	x22, x20
1006bfc0c:     	ldr	x9, [sp, #0x88]
1006bfc10:     	ldr	x10, [sp, #0xb0]
1006bfc14:     	stp	x9, x10, [sp, #0x78]
1006bfc18:     	blr	x8
1006bfc1c:     	cbz	x0, 0x1006c099c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x16b0>
1006bfc20:     	cbz	x22, 0x1006bfc4c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x960>
1006bfc24:     	ldr	x8, [x22]
1006bfc28:     	subs	x8, x8, #0x1
1006bfc2c:     	str	x8, [x22]
1006bfc30:     	b.ne	0x1006bfc4c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x960>
1006bfc34:     	ldr	x8, [x22, #0x8]
1006bfc38:     	ldr	x8, [x8, #0x30]
1006bfc3c:     	mov	x20, x0
1006bfc40:     	mov	x0, x22
1006bfc44:     	blr	x8
1006bfc48:     	mov	x0, x20
1006bfc4c:     	str	x0, [sp, #0x68]
1006bfc50:     	bl	0x102496074 <_MAKE_UNPACK_ITERATOR>
1006bfc54:     	cbz	x0, 0x1006c0ae8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x17fc>
1006bfc58:     	mov	x20, x0
1006bfc5c:     	ldr	x8, [x0, #0x8]
1006bfc60:     	ldr	x8, [x8, #0xe0]
1006bfc64:     	blr	x8
1006bfc68:     	str	x0, [sp, #0x90]
1006bfc6c:     	cbz	x0, 0x1006c1060 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1d74>
1006bfc70:     	ldr	x8, [x20, #0x8]
1006bfc74:     	ldr	x8, [x8, #0xe0]
1006bfc78:     	mov	x0, x20
1006bfc7c:     	blr	x8
1006bfc80:     	str	x0, [sp, #0xb0]
1006bfc84:     	cbz	x0, 0x1006c107c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1d90>
1006bfc88:     	sub	x1, x29, #0xa0
1006bfc8c:     	mov	x0, x24
1006bfc90:     	mov	x2, x20
1006bfc94:     	bl	0x1006c1428 <_UNPACK_ITERATOR_CHECK>
1006bfc98:     	tbz	w0, #0x0, 0x1006c0b14 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1828>
1006bfc9c:     	ldr	x8, [x20]
1006bfca0:     	subs	x8, x8, #0x1
1006bfca4:     	str	x8, [x20]
1006bfca8:     	ldr	x9, [sp, #0x90]
1006bfcac:     	b.ne	0x1006bfcc4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x9d8>
1006bfcb0:     	ldr	x8, [x20, #0x8]
1006bfcb4:     	ldr	x8, [x8, #0x30]
1006bfcb8:     	mov	x0, x20
1006bfcbc:     	blr	x8
1006bfcc0:     	ldr	x9, [sp, #0x90]
1006bfcc4:     	ldr	x8, [x9]
1006bfcc8:     	add	x8, x8, #0x1
1006bfccc:     	str	x8, [x9]
1006bfcd0:     	cbz	x21, 0x1006bfcf8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xa0c>
1006bfcd4:     	ldr	x8, [x21]
1006bfcd8:     	subs	x8, x8, #0x1
1006bfcdc:     	str	x8, [x21]
1006bfce0:     	b.ne	0x1006bfcf8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xa0c>
1006bfce4:     	ldr	x8, [x21, #0x8]
1006bfce8:     	ldr	x8, [x8, #0x30]
1006bfcec:     	mov	x0, x21
1006bfcf0:     	blr	x8
1006bfcf4:     	ldr	x9, [sp, #0x90]
1006bfcf8:     	ldr	x8, [x9]
1006bfcfc:     	subs	x8, x8, #0x1
1006bfd00:     	str	x8, [x9]
1006bfd04:     	b.ne	0x1006bfd18 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xa2c>
1006bfd08:     	ldr	x0, [sp, #0x90]
1006bfd0c:     	ldr	x8, [x0, #0x8]
1006bfd10:     	ldr	x8, [x8, #0x30]
1006bfd14:     	blr	x8
1006bfd18:     	ldr	x9, [sp, #0xb0]
1006bfd1c:     	ldr	x8, [x9]
1006bfd20:     	add	x8, x8, #0x1
1006bfd24:     	str	x8, [x9]
1006bfd28:     	ldr	x0, [sp, #0x80]
1006bfd2c:     	cbz	x0, 0x1006bfd4c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xa60>
1006bfd30:     	ldr	x8, [x0]
1006bfd34:     	subs	x8, x8, #0x1
1006bfd38:     	str	x8, [x0]
1006bfd3c:     	b.ne	0x1006bfd4c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xa60>
1006bfd40:     	ldr	x8, [x0, #0x8]
1006bfd44:     	ldr	x8, [x8, #0x30]
1006bfd48:     	blr	x8
1006bfd4c:     	ldr	x9, [sp, #0xb0]
1006bfd50:     	ldr	x8, [x9]
1006bfd54:     	subs	x8, x8, #0x1
1006bfd58:     	str	x8, [x9]
1006bfd5c:     	b.ne	0x1006bfd70 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xa84>
1006bfd60:     	ldr	x0, [sp, #0xb0]
1006bfd64:     	ldr	x8, [x0, #0x8]
1006bfd68:     	ldr	x8, [x8, #0x30]
1006bfd6c:     	blr	x8
1006bfd70:     	cbz	x28, 0x1006c0bf4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1908>
1006bfd74:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bfd78:     	ldr	x2, [x8, #0x528]
1006bfd7c:     	mov	x0, x24
1006bfd80:     	mov	x1, x28
1006bfd84:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006bfd88:     	cbz	x0, 0x1006c0a20 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1734>
1006bfd8c:     	mov	x20, x0
1006bfd90:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006bfd94:     	add	x8, x8, #0xf78
1006bfd98:     	ldr	x2, [x8, #0x160]
1006bfd9c:     	mov	x0, x24
1006bfda0:     	mov	x1, x20
1006bfda4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006bfda8:     	mov	x21, x0
1006bfdac:     	ldr	x8, [x20]
1006bfdb0:     	subs	x8, x8, #0x1
1006bfdb4:     	str	x8, [x20]
1006bfdb8:     	b.ne	0x1006bfdcc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xae0>
1006bfdbc:     	ldr	x8, [x20, #0x8]
1006bfdc0:     	ldr	x8, [x8, #0x30]
1006bfdc4:     	mov	x0, x20
1006bfdc8:     	blr	x8
1006bfdcc:     	cbz	x21, 0x1006c0a20 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1734>
1006bfdd0:     	cbz	x25, 0x1006c0c7c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1990>
1006bfdd4:     	mov	x0, x24
1006bfdd8:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1006bfddc:     	mov	x22, x0
1006bfde0:     	mov	w8, #0xa                ; =10
1006bfde4:     	str	w8, [x26, #0x28]
1006bfde8:     	stp	x25, x0, [x29, #-0x80]
1006bfdec:     	sub	x2, x29, #0x80
1006bfdf0:     	mov	x0, x24
1006bfdf4:     	mov	x1, x21
1006bfdf8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006bfdfc:     	mov	x20, x0
1006bfe00:     	ldr	x8, [x21]
1006bfe04:     	subs	x8, x8, #0x1
1006bfe08:     	str	x8, [x21]
1006bfe0c:     	b.eq	0x1006bfe28 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xb3c>
1006bfe10:     	ldr	x8, [x22]
1006bfe14:     	subs	x8, x8, #0x1
1006bfe18:     	str	x8, [x22]
1006bfe1c:     	b.eq	0x1006bfe48 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xb5c>
1006bfe20:     	cbnz	x20, 0x1006bfe5c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xb70>
1006bfe24:     	b	0x1006c0a20 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1734>
1006bfe28:     	ldr	x8, [x21, #0x8]
1006bfe2c:     	ldr	x8, [x8, #0x30]
1006bfe30:     	mov	x0, x21
1006bfe34:     	blr	x8
1006bfe38:     	ldr	x8, [x22]
1006bfe3c:     	subs	x8, x8, #0x1
1006bfe40:     	str	x8, [x22]
1006bfe44:     	b.ne	0x1006bfe20 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xb34>
1006bfe48:     	ldr	x8, [x22, #0x8]
1006bfe4c:     	ldr	x8, [x8, #0x30]
1006bfe50:     	mov	x0, x22
1006bfe54:     	blr	x8
1006bfe58:     	cbz	x20, 0x1006c0a20 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1734>
1006bfe5c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006bfe60:     	add	x8, x8, #0xf78
1006bfe64:     	ldr	x2, [x8, #0x160]
1006bfe68:     	mov	x0, x24
1006bfe6c:     	mov	x1, x20
1006bfe70:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006bfe74:     	mov	x22, x0
1006bfe78:     	ldr	x8, [x20]
1006bfe7c:     	subs	x8, x8, #0x1
1006bfe80:     	str	x8, [x20]
1006bfe84:     	b.ne	0x1006bfe98 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xbac>
1006bfe88:     	ldr	x8, [x20, #0x8]
1006bfe8c:     	ldr	x8, [x8, #0x30]
1006bfe90:     	mov	x0, x20
1006bfe94:     	blr	x8
1006bfe98:     	cbz	x22, 0x1006c0a20 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1734>
1006bfe9c:     	mov	x0, x24
1006bfea0:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1006bfea4:     	mov	x20, x0
1006bfea8:     	mov	w8, #0xa                ; =10
1006bfeac:     	str	w8, [x26, #0x28]
1006bfeb0:     	ldr	x8, [sp, #0x90]
1006bfeb4:     	stp	x8, x0, [x29, #-0x80]
1006bfeb8:     	sub	x2, x29, #0x80
1006bfebc:     	mov	x0, x24
1006bfec0:     	mov	x1, x22
1006bfec4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006bfec8:     	str	x0, [sp, #0x88]
1006bfecc:     	ldr	x8, [x22]
1006bfed0:     	subs	x8, x8, #0x1
1006bfed4:     	str	x8, [x22]
1006bfed8:     	b.eq	0x1006bfef8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xc0c>
1006bfedc:     	ldr	x8, [x20]
1006bfee0:     	subs	x8, x8, #0x1
1006bfee4:     	str	x8, [x20]
1006bfee8:     	b.eq	0x1006bff18 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xc2c>
1006bfeec:     	ldr	x8, [sp, #0x88]
1006bfef0:     	cbnz	x8, 0x1006bff30 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xc44>
1006bfef4:     	b	0x1006c0a20 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1734>
1006bfef8:     	ldr	x8, [x22, #0x8]
1006bfefc:     	ldr	x8, [x8, #0x30]
1006bff00:     	mov	x0, x22
1006bff04:     	blr	x8
1006bff08:     	ldr	x8, [x20]
1006bff0c:     	subs	x8, x8, #0x1
1006bff10:     	str	x8, [x20]
1006bff14:     	b.ne	0x1006bfeec <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xc00>
1006bff18:     	ldr	x8, [x20, #0x8]
1006bff1c:     	ldr	x8, [x8, #0x30]
1006bff20:     	mov	x0, x20
1006bff24:     	blr	x8
1006bff28:     	ldr	x8, [sp, #0x88]
1006bff2c:     	cbz	x8, 0x1006c0a20 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1734>
1006bff30:     	ldr	x0, [sp, #0x78]
1006bff34:     	cbz	x0, 0x1006bff54 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xc68>
1006bff38:     	ldr	x8, [x0]
1006bff3c:     	subs	x8, x8, #0x1
1006bff40:     	str	x8, [x0]
1006bff44:     	b.ne	0x1006bff54 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xc68>
1006bff48:     	ldr	x8, [x0, #0x8]
1006bff4c:     	ldr	x8, [x8, #0x30]
1006bff50:     	blr	x8
1006bff54:     	ldr	x0, [sp, #0xb0]
1006bff58:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006bff5c:     	ldr	x1, [x1, #0x98]
1006bff60:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006bff64:     	cbz	w0, 0x1006c02dc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xff0>
1006bff68:     	cmn	w0, #0x1
1006bff6c:     	b.eq	0x1006c0ac4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x17d8>
1006bff70:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006bff74:     	add	x8, x8, #0xf78
1006bff78:     	ldr	x2, [x8, #0x160]
1006bff7c:     	mov	x0, x24
1006bff80:     	ldr	x1, [sp, #0x88]
1006bff84:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006bff88:     	cbz	x0, 0x1006c0ac4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x17d8>
1006bff8c:     	mov	x22, x0
1006bff90:     	mov	w8, #0xb                ; =11
1006bff94:     	str	w8, [x26, #0x28]
1006bff98:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006bff9c:     	ldr	x2, [x8, #0x538]
1006bffa0:     	mov	x0, x24
1006bffa4:     	mov	x1, x22
1006bffa8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006bffac:     	mov	x20, x0
1006bffb0:     	ldr	x8, [x22]
1006bffb4:     	subs	x8, x8, #0x1
1006bffb8:     	str	x8, [x22]
1006bffbc:     	b.ne	0x1006bffd0 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xce4>
1006bffc0:     	ldr	x8, [x22, #0x8]
1006bffc4:     	ldr	x8, [x8, #0x30]
1006bffc8:     	mov	x0, x22
1006bffcc:     	blr	x8
1006bffd0:     	cbz	x20, 0x1006c0ac4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x17d8>
1006bffd4:     	mov	x0, x20
1006bffd8:     	mov	x1, x27
1006bffdc:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
1006bffe0:     	ldr	x8, [x20]
1006bffe4:     	subs	x8, x8, #0x1
1006bffe8:     	str	x8, [x20]
1006bffec:     	b.ne	0x1006c0008 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xd1c>
1006bfff0:     	ldr	x8, [x20, #0x8]
1006bfff4:     	ldr	x8, [x8, #0x30]
1006bfff8:     	mov	x22, x0
1006bfffc:     	mov	x0, x20
1006c0000:     	blr	x8
1006c0004:     	mov	x0, x22
1006c0008:     	cmp	w0, #0x1
1006c000c:     	b.eq	0x1006c02dc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xff0>
1006c0010:     	cmn	w0, #0x1
1006c0014:     	b.eq	0x1006c0ac4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x17d8>
1006c0018:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006c001c:     	add	x8, x8, #0xf78
1006c0020:     	ldr	x2, [x8, #0x160]
1006c0024:     	mov	x0, x24
1006c0028:     	ldr	x1, [sp, #0x88]
1006c002c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c0030:     	cbz	x0, 0x1006c0ac4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x17d8>
1006c0034:     	mov	x22, x0
1006c0038:     	mov	w8, #0xb                ; =11
1006c003c:     	str	w8, [x26, #0x28]
1006c0040:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c0044:     	ldr	x2, [x8, #0x540]
1006c0048:     	mov	x0, x24
1006c004c:     	mov	x1, x22
1006c0050:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006c0054:     	mov	x20, x0
1006c0058:     	ldr	x8, [x22]
1006c005c:     	subs	x8, x8, #0x1
1006c0060:     	str	x8, [x22]
1006c0064:     	b.ne	0x1006c0078 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xd8c>
1006c0068:     	ldr	x8, [x22, #0x8]
1006c006c:     	ldr	x8, [x8, #0x30]
1006c0070:     	mov	x0, x22
1006c0074:     	blr	x8
1006c0078:     	cbz	x20, 0x1006c0ac4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x17d8>
1006c007c:     	mov	x0, x20
1006c0080:     	mov	x1, x23
1006c0084:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
1006c0088:     	mov	x22, x0
1006c008c:     	ldr	x8, [x20]
1006c0090:     	subs	x8, x8, #0x1
1006c0094:     	str	x8, [x20]
1006c0098:     	b.ne	0x1006c00ac <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xdc0>
1006c009c:     	ldr	x8, [x20, #0x8]
1006c00a0:     	ldr	x8, [x8, #0x30]
1006c00a4:     	mov	x0, x20
1006c00a8:     	blr	x8
1006c00ac:     	cmp	w22, #0x1
1006c00b0:     	b.eq	0x1006c02dc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xff0>
1006c00b4:     	cmn	w22, #0x1
1006c00b8:     	b.eq	0x1006c0ac4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x17d8>
1006c00bc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006c00c0:     	add	x8, x8, #0xf78
1006c00c4:     	ldr	x2, [x8, #0x160]
1006c00c8:     	mov	x0, x24
1006c00cc:     	ldr	x1, [sp, #0x88]
1006c00d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c00d4:     	cbz	x0, 0x1006c0ea8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1bbc>
1006c00d8:     	mov	x22, x0
1006c00dc:     	mov	w8, #0xd                ; =13
1006c00e0:     	str	w8, [x26, #0x28]
1006c00e4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c00e8:     	ldr	x2, [x8, #0x548]
1006c00ec:     	mov	x0, x24
1006c00f0:     	mov	x1, x22
1006c00f4:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
1006c00f8:     	mov	x20, x0
1006c00fc:     	ldr	x8, [x22]
1006c0100:     	subs	x8, x8, #0x1
1006c0104:     	str	x8, [x22]
1006c0108:     	b.ne	0x1006c011c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xe30>
1006c010c:     	ldr	x8, [x22, #0x8]
1006c0110:     	ldr	x8, [x8, #0x30]
1006c0114:     	mov	x0, x22
1006c0118:     	blr	x8
1006c011c:     	cbz	x20, 0x1006c0ea8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1bbc>
1006c0120:     	mov	w8, #0xd                ; =13
1006c0124:     	str	w8, [x26, #0x28]
1006c0128:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c012c:     	ldr	x2, [x8, #0x550]
1006c0130:     	mov	x0, x24
1006c0134:     	mov	x1, x28
1006c0138:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006c013c:     	cbz	x0, 0x1006c0ec8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1bdc>
1006c0140:     	mov	x22, x0
1006c0144:     	mov	x0, x20
1006c0148:     	mov	x1, x22
1006c014c:     	bl	0x1025809d4 <_RICH_COMPARE_LE_NBOOL_OBJECT_OBJECT>
1006c0150:     	mov	x21, x0
1006c0154:     	ldr	x8, [x20]
1006c0158:     	subs	x8, x8, #0x1
1006c015c:     	str	x8, [x20]
1006c0160:     	b.eq	0x1006c0180 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xe94>
1006c0164:     	ldr	x8, [x22]
1006c0168:     	subs	x8, x8, #0x1
1006c016c:     	str	x8, [x22]
1006c0170:     	b.eq	0x1006c01a0 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xeb4>
1006c0174:     	cmp	w21, #0x1
1006c0178:     	b.ne	0x1006c01b8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xecc>
1006c017c:     	b	0x1006c02dc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xff0>
1006c0180:     	ldr	x8, [x20, #0x8]
1006c0184:     	ldr	x8, [x8, #0x30]
1006c0188:     	mov	x0, x20
1006c018c:     	blr	x8
1006c0190:     	ldr	x8, [x22]
1006c0194:     	subs	x8, x8, #0x1
1006c0198:     	str	x8, [x22]
1006c019c:     	b.ne	0x1006c0174 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xe88>
1006c01a0:     	ldr	x8, [x22, #0x8]
1006c01a4:     	ldr	x8, [x8, #0x30]
1006c01a8:     	mov	x0, x22
1006c01ac:     	blr	x8
1006c01b0:     	cmp	w21, #0x1
1006c01b4:     	b.eq	0x1006c02dc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xff0>
1006c01b8:     	stp	x25, x19, [sp, #0x58]
1006c01bc:     	ldr	x20, [sp, #0x70]
1006c01c0:     	stp	x27, x23, [sp, #0x78]
1006c01c4:     	cmn	w21, #0x1
1006c01c8:     	b.eq	0x1006c0f18 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1c2c>
1006c01cc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006c01d0:     	add	x8, x8, #0xf78
1006c01d4:     	ldr	x2, [x8, #0x160]
1006c01d8:     	mov	x0, x24
1006c01dc:     	ldr	x1, [sp, #0x88]
1006c01e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c01e4:     	cbz	x0, 0x1006c0f18 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1c2c>
1006c01e8:     	mov	x22, x0
1006c01ec:     	mov	w8, #0xd                ; =13
1006c01f0:     	str	w8, [x26, #0x28]
1006c01f4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c01f8:     	ldr	x2, [x8, #0x558]
1006c01fc:     	mov	x0, x24
1006c0200:     	mov	x1, x22
1006c0204:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006c0208:     	mov	x21, x0
1006c020c:     	ldr	x8, [x22]
1006c0210:     	subs	x8, x8, #0x1
1006c0214:     	str	x8, [x22]
1006c0218:     	b.ne	0x1006c022c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xf40>
1006c021c:     	ldr	x8, [x22, #0x8]
1006c0220:     	ldr	x8, [x8, #0x30]
1006c0224:     	mov	x0, x22
1006c0228:     	blr	x8
1006c022c:     	cbz	x21, 0x1006c0f14 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1c28>
1006c0230:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006c0234:     	add	x8, x8, #0xf78
1006c0238:     	ldr	x2, [x8, #0x160]
1006c023c:     	ldr	x19, [sp, #0xa0]
1006c0240:     	mov	x0, x19
1006c0244:     	ldr	x1, [sp, #0xb0]
1006c0248:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c024c:     	cbz	x0, 0x1006c0f34 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1c48>
1006c0250:     	mov	x22, x0
1006c0254:     	mov	w8, #0xd                ; =13
1006c0258:     	str	w8, [x26, #0x28]
1006c025c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c0260:     	ldr	x2, [x8, #0x558]
1006c0264:     	mov	x0, x19
1006c0268:     	mov	x1, x22
1006c026c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006c0270:     	mov	x19, x0
1006c0274:     	ldr	x8, [x22]
1006c0278:     	subs	x8, x8, #0x1
1006c027c:     	str	x8, [x22]
1006c0280:     	b.ne	0x1006c0294 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xfa8>
1006c0284:     	ldr	x8, [x22, #0x8]
1006c0288:     	ldr	x8, [x8, #0x30]
1006c028c:     	mov	x0, x22
1006c0290:     	blr	x8
1006c0294:     	cbz	x19, 0x1006c0f50 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1c64>
1006c0298:     	mov	x0, x21
1006c029c:     	mov	x1, x19
1006c02a0:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
1006c02a4:     	mov	x22, x0
1006c02a8:     	ldr	x8, [x21]
1006c02ac:     	subs	x8, x8, #0x1
1006c02b0:     	str	x8, [x21]
1006c02b4:     	b.eq	0x1006c02f4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1008>
1006c02b8:     	ldr	x8, [x19]
1006c02bc:     	subs	x8, x8, #0x1
1006c02c0:     	str	x8, [x19]
1006c02c4:     	b.eq	0x1006c0314 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1028>
1006c02c8:     	cmp	w22, #0x1
1006c02cc:     	ldp	x27, x23, [sp, #0x78]
1006c02d0:     	ldp	x25, x19, [sp, #0x58]
1006c02d4:     	ldp	x28, x24, [sp, #0x98]
1006c02d8:     	b.ne	0x1006c0338 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x104c>
1006c02dc:     	ldp	x20, x0, [sp, #0x68]
1006c02e0:     	ldr	x8, [x0, #0x8]
1006c02e4:     	ldr	x8, [x8, #0xe0]
1006c02e8:     	ldr	x21, [sp, #0x90]
1006c02ec:     	cbnz	x8, 0x1006bfc08 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x91c>
1006c02f0:     	b	0x1006c10a0 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1db4>
1006c02f4:     	ldr	x8, [x21, #0x8]
1006c02f8:     	ldr	x8, [x8, #0x30]
1006c02fc:     	mov	x0, x21
1006c0300:     	blr	x8
1006c0304:     	ldr	x8, [x19]
1006c0308:     	subs	x8, x8, #0x1
1006c030c:     	str	x8, [x19]
1006c0310:     	b.ne	0x1006c02c8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xfdc>
1006c0314:     	ldr	x8, [x19, #0x8]
1006c0318:     	ldr	x8, [x8, #0x30]
1006c031c:     	mov	x0, x19
1006c0320:     	blr	x8
1006c0324:     	cmp	w22, #0x1
1006c0328:     	ldp	x27, x23, [sp, #0x78]
1006c032c:     	ldp	x25, x19, [sp, #0x58]
1006c0330:     	ldp	x28, x24, [sp, #0x98]
1006c0334:     	b.eq	0x1006c02dc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0xff0>
1006c0338:     	cmn	w22, #0x1
1006c033c:     	b.eq	0x1006c0f14 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1c28>
1006c0340:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c0344:     	ldr	x22, [x8, #0x560]
1006c0348:     	ldr	x8, [x22, #0x8]
1006c034c:     	ldr	x8, [x8, #0xd8]
1006c0350:     	cbz	x8, 0x1006c0364 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1078>
1006c0354:     	mov	x0, x22
1006c0358:     	blr	x8
1006c035c:     	mov	x21, x0
1006c0360:     	b	0x1006c041c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1130>
1006c0364:     	adrp	x19, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c0368:     	ldr	x19, [x19, #0x288]
1006c036c:     	ldr	x8, [x19, #0xa8]
1006c0370:     	lsr	x9, x8, #10
1006c0374:     	and	x9, x9, #0x10
1006c0378:     	and	x8, x8, #0x10
1006c037c:     	add	x23, x9, x8
1006c0380:     	ldr	x8, [x19, #0x20]
1006c0384:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
1006c0388:     	add	x9, x9, #0x308
1006c038c:     	ldr	x9, [x9]
1006c0390:     	add	x1, x23, x8
1006c0394:     	mov	x0, #0x0                ; =0
1006c0398:     	blr	x9
1006c039c:     	add	x21, x0, x23
1006c03a0:     	stp	xzr, xzr, [x0]
1006c03a4:     	mov	x0, x21
1006c03a8:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
1006c03ac:     	str	x19, [x21, #0x8]
1006c03b0:     	ldrb	w8, [x19, #0xa9]
1006c03b4:     	tbz	w8, #0x1, 0x1006c03cc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x10e0>
1006c03b8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c03bc:     	ldr	x9, [x9, #0x288]
1006c03c0:     	ldr	x8, [x9]
1006c03c4:     	add	x8, x8, #0x1
1006c03c8:     	str	x8, [x9]
1006c03cc:     	mov	w8, #0x1                ; =1
1006c03d0:     	str	x8, [x21]
1006c03d4:     	str	xzr, [x21, #0x10]
1006c03d8:     	ldr	x8, [x22]
1006c03dc:     	add	x8, x8, #0x1
1006c03e0:     	str	x8, [x22]
1006c03e4:     	str	x22, [x21, #0x18]
1006c03e8:     	sub	x8, x21, #0x10
1006c03ec:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c03f0:     	ldr	x9, [x9, #0x358]
1006c03f4:     	ldr	x9, [x9, #0x270]
1006c03f8:     	ldr	x9, [x9, #0x10]
1006c03fc:     	ldr	x9, [x9, #0x2e8]
1006c0400:     	ldr	x10, [x9, #0x8]
1006c0404:     	str	x8, [x10]
1006c0408:     	ldur	x11, [x21, #-0x8]
1006c040c:     	and	x11, x11, #0x3
1006c0410:     	orr	x10, x11, x10
1006c0414:     	stp	x9, x10, [x21, #-0x10]
1006c0418:     	str	x8, [x9, #0x8]
1006c041c:     	ldr	x0, [sp, #0xa0]
1006c0420:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1006c0424:     	str	x0, [sp, #0x50]
1006c0428:     	mov	x22, #0x0               ; =0
1006c042c:     	b	0x1006c0440 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1154>
1006c0430:     	ldr	x8, [sp, #0xa0]
1006c0434:     	ldr	x1, [x8, #0x90]
1006c0438:     	mov	x22, x23
1006c043c:     	cbnz	x1, 0x1006c1188 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1e9c>
1006c0440:     	ldr	x8, [x21, #0x8]
1006c0444:     	ldr	x8, [x8, #0xe0]
1006c0448:     	mov	x0, x21
1006c044c:     	blr	x8
1006c0450:     	cbz	x0, 0x1006c057c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1290>
1006c0454:     	mov	x23, x0
1006c0458:     	cbz	x22, 0x1006c04ac <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x11c0>
1006c045c:     	ldr	x8, [x22]
1006c0460:     	subs	x8, x8, #0x1
1006c0464:     	str	x8, [x22]
1006c0468:     	b.ne	0x1006c047c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1190>
1006c046c:     	ldr	x8, [x22, #0x8]
1006c0470:     	ldr	x8, [x8, #0x30]
1006c0474:     	mov	x0, x22
1006c0478:     	blr	x8
1006c047c:     	ldr	x8, [x23]
1006c0480:     	add	x8, x8, #0x1
1006c0484:     	str	x8, [x23]
1006c0488:     	ldr	x8, [x22]
1006c048c:     	subs	x8, x8, #0x1
1006c0490:     	str	x8, [x22]
1006c0494:     	b.ne	0x1006c04b8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x11cc>
1006c0498:     	ldr	x8, [x22, #0x8]
1006c049c:     	ldr	x8, [x8, #0x30]
1006c04a0:     	mov	x0, x22
1006c04a4:     	blr	x8
1006c04a8:     	b	0x1006c04b8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x11cc>
1006c04ac:     	ldr	x8, [x23]
1006c04b0:     	add	x8, x8, #0x1
1006c04b4:     	str	x8, [x23]
1006c04b8:     	ldr	x0, [sp, #0xb0]
1006c04bc:     	mov	x1, x23
1006c04c0:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1006c04c4:     	cmp	w0, #0x1
1006c04c8:     	b.eq	0x1006c04d8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x11ec>
1006c04cc:     	cmn	w0, #0x1
1006c04d0:     	b.ne	0x1006c0528 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x123c>
1006c04d4:     	b	0x1006c0fac <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1cc0>
1006c04d8:     	ldr	x0, [sp, #0xa0]
1006c04dc:     	ldr	x1, [sp, #0xb0]
1006c04e0:     	mov	x2, x23
1006c04e4:     	bl	0x1006c1684 <_LOOKUP_SUBSCRIPT>
1006c04e8:     	cbz	x0, 0x1006c0fac <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1cc0>
1006c04ec:     	mov	x22, x0
1006c04f0:     	ldr	x0, [sp, #0x50]
1006c04f4:     	mov	x1, x23
1006c04f8:     	mov	x2, x22
1006c04fc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006c0500:     	mov	x19, x0
1006c0504:     	ldr	x8, [x22]
1006c0508:     	subs	x8, x8, #0x1
1006c050c:     	str	x8, [x22]
1006c0510:     	b.ne	0x1006c0524 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1238>
1006c0514:     	ldr	x8, [x22, #0x8]
1006c0518:     	ldr	x8, [x8, #0x30]
1006c051c:     	mov	x0, x22
1006c0520:     	blr	x8
1006c0524:     	cbnz	w19, 0x1006c0fac <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1cc0>
1006c0528:     	ldr	x8, [sp, #0xa0]
1006c052c:     	ldr	x22, [x8, #0x10]
1006c0530:     	ldr	x8, [x22, #0x28]
1006c0534:     	add	x8, x8, #0x160
1006c0538:     	ldar	w8, [x8]
1006c053c:     	cbnz	w8, 0x1006c054c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1260>
1006c0540:     	add	x8, x22, #0x78
1006c0544:     	ldar	w8, [x8]
1006c0548:     	cbz	w8, 0x1006c0560 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1274>
1006c054c:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1006c0550:     	tbz	w0, #0x1f, 0x1006c0560 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1274>
1006c0554:     	ldr	x8, [sp, #0xa0]
1006c0558:     	ldur	x8, [x8, #0x60]
1006c055c:     	cbnz	x8, 0x1006c0fb4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1cc8>
1006c0560:     	add	x8, x22, #0x68
1006c0564:     	ldar	w8, [x8]
1006c0568:     	cbz	w8, 0x1006c0430 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1144>
1006c056c:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1006c0570:     	ldr	x0, [sp, #0xa0]
1006c0574:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1006c0578:     	b	0x1006c0430 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1144>
1006c057c:     	ldr	x0, [sp, #0xa0]
1006c0580:     	bl	0x1006c1310 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006c0584:     	tbz	w0, #0x0, 0x1006c1154 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1e68>
1006c0588:     	ldr	x9, [sp, #0x50]
1006c058c:     	ldr	x8, [x9]
1006c0590:     	add	x8, x8, #0x1
1006c0594:     	str	x8, [x9]
1006c0598:     	ldr	x8, [x21]
1006c059c:     	subs	x8, x8, #0x1
1006c05a0:     	str	x8, [x21]
1006c05a4:     	b.eq	0x1006c05c4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x12d8>
1006c05a8:     	ldr	x9, [sp, #0x50]
1006c05ac:     	ldr	x8, [x9]
1006c05b0:     	subs	x8, x8, #0x1
1006c05b4:     	str	x8, [x9]
1006c05b8:     	b.eq	0x1006c05e8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x12fc>
1006c05bc:     	cbnz	x22, 0x1006c05fc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1310>
1006c05c0:     	b	0x1006c063c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1350>
1006c05c4:     	ldr	x8, [x21, #0x8]
1006c05c8:     	ldr	x8, [x8, #0x30]
1006c05cc:     	mov	x0, x21
1006c05d0:     	blr	x8
1006c05d4:     	ldr	x9, [sp, #0x50]
1006c05d8:     	ldr	x8, [x9]
1006c05dc:     	subs	x8, x8, #0x1
1006c05e0:     	str	x8, [x9]
1006c05e4:     	b.ne	0x1006c05bc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x12d0>
1006c05e8:     	ldr	x0, [sp, #0x50]
1006c05ec:     	ldr	x8, [x0, #0x8]
1006c05f0:     	ldr	x8, [x8, #0x30]
1006c05f4:     	blr	x8
1006c05f8:     	cbz	x22, 0x1006c063c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1350>
1006c05fc:     	ldr	x8, [x22]
1006c0600:     	subs	x8, x8, #0x1
1006c0604:     	str	x8, [x22]
1006c0608:     	b.ne	0x1006c0620 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1334>
1006c060c:     	ldr	x8, [x22, #0x8]
1006c0610:     	ldr	x8, [x8, #0x30]
1006c0614:     	mov	x0, x22
1006c0618:     	blr	x8
1006c061c:     	ldr	x8, [x22]
1006c0620:     	subs	x8, x8, #0x1
1006c0624:     	str	x8, [x22]
1006c0628:     	b.ne	0x1006c063c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1350>
1006c062c:     	ldr	x8, [x22, #0x8]
1006c0630:     	ldr	x8, [x8, #0x30]
1006c0634:     	mov	x0, x22
1006c0638:     	blr	x8
1006c063c:     	ldr	x8, [sp, #0xb8]
1006c0640:     	cbz	x8, 0x1006c0668 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x137c>
1006c0644:     	ldr	x9, [sp, #0xb8]
1006c0648:     	ldr	x8, [x9]
1006c064c:     	subs	x8, x8, #0x1
1006c0650:     	str	x8, [x9]
1006c0654:     	b.ne	0x1006c0668 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x137c>
1006c0658:     	ldr	x0, [sp, #0xb8]
1006c065c:     	ldr	x8, [x0, #0x8]
1006c0660:     	ldr	x8, [x8, #0x30]
1006c0664:     	blr	x8
1006c0668:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c066c:     	ldr	x8, [x8, #0x3a0]
1006c0670:     	ldr	x9, [sp, #0x50]
1006c0674:     	cmp	x9, x8
1006c0678:     	b.eq	0x1006c0708 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x141c>
1006c067c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c0680:     	ldr	x8, [x8, #0x380]
1006c0684:     	ldr	x9, [sp, #0x50]
1006c0688:     	cmp	x9, x8
1006c068c:     	b.eq	0x1006c096c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1680>
1006c0690:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c0694:     	ldr	x8, [x8, #0x388]
1006c0698:     	ldr	x9, [sp, #0x50]
1006c069c:     	cmp	x9, x8
1006c06a0:     	b.eq	0x1006c096c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1680>
1006c06a4:     	ldr	x8, [sp, #0x50]
1006c06a8:     	ldr	x8, [x8, #0x8]
1006c06ac:     	ldr	x9, [x8, #0x60]
1006c06b0:     	cbz	x9, 0x1006c06cc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x13e0>
1006c06b4:     	ldr	x9, [x9, #0x48]
1006c06b8:     	cbz	x9, 0x1006c06cc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x13e0>
1006c06bc:     	ldr	x0, [sp, #0x50]
1006c06c0:     	blr	x9
1006c06c4:     	sxtw	x0, w0
1006c06c8:     	b	0x1006c0700 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1414>
1006c06cc:     	ldr	x9, [x8, #0x70]
1006c06d0:     	cbz	x9, 0x1006c06e8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x13fc>
1006c06d4:     	ldr	x9, [x9]
1006c06d8:     	cbz	x9, 0x1006c06e8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x13fc>
1006c06dc:     	ldr	x0, [sp, #0x50]
1006c06e0:     	blr	x9
1006c06e4:     	b	0x1006c0700 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1414>
1006c06e8:     	ldr	x8, [x8, #0x68]
1006c06ec:     	cbz	x8, 0x1006c0708 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x141c>
1006c06f0:     	ldr	x8, [x8]
1006c06f4:     	cbz	x8, 0x1006c0708 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x141c>
1006c06f8:     	ldr	x0, [sp, #0x50]
1006c06fc:     	blr	x8
1006c0700:     	cmp	x0, #0x0
1006c0704:     	b.le	0x1006c0968 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x167c>
1006c0708:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c070c:     	ldr	x2, [x8, #0x518]
1006c0710:     	ldr	x0, [sp, #0xa0]
1006c0714:     	ldr	x1, [sp, #0x50]
1006c0718:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c071c:     	cbz	x0, 0x1006c1120 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1e34>
1006c0720:     	mov	x19, x0
1006c0724:     	mov	w8, #0x10               ; =16
1006c0728:     	str	w8, [x26, #0x28]
1006c072c:     	ldr	x0, [sp, #0xa0]
1006c0730:     	mov	x1, x19
1006c0734:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006c0738:     	mov	x22, x0
1006c073c:     	ldr	x8, [x19]
1006c0740:     	subs	x8, x8, #0x1
1006c0744:     	str	x8, [x19]
1006c0748:     	b.ne	0x1006c075c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1470>
1006c074c:     	ldr	x8, [x19, #0x8]
1006c0750:     	ldr	x8, [x8, #0x30]
1006c0754:     	mov	x0, x19
1006c0758:     	blr	x8
1006c075c:     	cbz	x22, 0x1006c1120 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1e34>
1006c0760:     	mov	x0, x22
1006c0764:     	bl	0x102495f74 <_MAKE_ITERATOR>
1006c0768:     	mov	x19, x0
1006c076c:     	ldr	x8, [x22]
1006c0770:     	subs	x8, x8, #0x1
1006c0774:     	str	x8, [x22]
1006c0778:     	b.ne	0x1006c078c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x14a0>
1006c077c:     	ldr	x8, [x22, #0x8]
1006c0780:     	ldr	x8, [x8, #0x30]
1006c0784:     	mov	x0, x22
1006c0788:     	blr	x8
1006c078c:     	cbz	x19, 0x1006c1120 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1e34>
1006c0790:     	mov	x0, x19
1006c0794:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
1006c0798:     	stur	x0, [x29, #-0x80]
1006c079c:     	sub	x0, x29, #0x80
1006c07a0:     	bl	0x1006c18ec <_MAKE_GENERATOR_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview$$$genexpr__1_genexpr>
1006c07a4:     	mov	x22, x0
1006c07a8:     	ldr	x8, [x19]
1006c07ac:     	subs	x8, x8, #0x1
1006c07b0:     	str	x8, [x19]
1006c07b4:     	b.ne	0x1006c07c8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x14dc>
1006c07b8:     	ldr	x8, [x19, #0x8]
1006c07bc:     	ldr	x8, [x8, #0x30]
1006c07c0:     	mov	x0, x19
1006c07c4:     	blr	x8
1006c07c8:     	ldr	x0, [sp, #0xa0]
1006c07cc:     	mov	x1, x22
1006c07d0:     	bl	0x10256facc <_BUILTIN_ANY>
1006c07d4:     	mov	x19, x0
1006c07d8:     	ldr	x8, [x22]
1006c07dc:     	subs	x8, x8, #0x1
1006c07e0:     	str	x8, [x22]
1006c07e4:     	b.ne	0x1006c07f8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x150c>
1006c07e8:     	ldr	x8, [x22, #0x8]
1006c07ec:     	ldr	x8, [x8, #0x30]
1006c07f0:     	mov	x0, x22
1006c07f4:     	blr	x8
1006c07f8:     	cbz	x19, 0x1006c1120 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1e34>
1006c07fc:     	mov	x0, x19
1006c0800:     	bl	0x1006c1250 <_CHECK_IF_TRUE>
1006c0804:     	mov	x22, x0
1006c0808:     	ldr	x8, [x19]
1006c080c:     	subs	x8, x8, #0x1
1006c0810:     	str	x8, [x19]
1006c0814:     	b.ne	0x1006c0828 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x153c>
1006c0818:     	ldr	x8, [x19, #0x8]
1006c081c:     	ldr	x8, [x8, #0x30]
1006c0820:     	mov	x0, x19
1006c0824:     	blr	x8
1006c0828:     	cmp	w22, #0x1
1006c082c:     	b.eq	0x1006c096c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1680>
1006c0830:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c0834:     	ldr	x19, [x8, #0x568]
1006c0838:     	ldr	x0, [sp, #0xa0]
1006c083c:     	ldr	x1, [sp, #0x88]
1006c0840:     	mov	x2, x19
1006c0844:     	bl	0x1006c1684 <_LOOKUP_SUBSCRIPT>
1006c0848:     	cbz	x0, 0x1006c1168 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1e7c>
1006c084c:     	mov	x22, x0
1006c0850:     	mov	w0, #0x1                ; =1
1006c0854:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1006c0858:     	mov	x21, x0
1006c085c:     	mov	x1, x19
1006c0860:     	mov	x2, x22
1006c0864:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006c0868:     	ldr	x8, [x22]
1006c086c:     	subs	x8, x8, #0x1
1006c0870:     	str	x8, [x22]
1006c0874:     	b.ne	0x1006c0888 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x159c>
1006c0878:     	ldr	x8, [x22, #0x8]
1006c087c:     	ldr	x8, [x8, #0x30]
1006c0880:     	mov	x0, x22
1006c0884:     	blr	x8
1006c0888:     	ldr	x19, [sp, #0xa0]
1006c088c:     	mov	x0, x19
1006c0890:     	mov	w1, #0x2                ; =2
1006c0894:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006c0898:     	str	x21, [x0, #0x18]
1006c089c:     	ldr	x9, [sp, #0x50]
1006c08a0:     	ldr	x8, [x9]
1006c08a4:     	add	x8, x8, #0x1
1006c08a8:     	str	x8, [x9]
1006c08ac:     	str	x9, [x0, #0x20]
1006c08b0:     	stur	x0, [x29, #-0x80]
1006c08b4:     	sub	x1, x29, #0x80
1006c08b8:     	mov	x0, x19
1006c08bc:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
1006c08c0:     	cbz	x0, 0x1006c1168 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1e7c>
1006c08c4:     	mov	x19, x0
1006c08c8:     	ldr	x8, [sp, #0xa8]
1006c08cc:     	cbz	x8, 0x1006c11a0 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1eb4>
1006c08d0:     	ldr	x0, [sp, #0xa8]
1006c08d4:     	ldr	x1, [sp, #0x90]
1006c08d8:     	mov	x2, x19
1006c08dc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006c08e0:     	mov	x22, x0
1006c08e4:     	ldr	x8, [x19]
1006c08e8:     	subs	x8, x8, #0x1
1006c08ec:     	str	x8, [x19]
1006c08f0:     	b.ne	0x1006c0904 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1618>
1006c08f4:     	ldr	x8, [x19, #0x8]
1006c08f8:     	ldr	x8, [x8, #0x30]
1006c08fc:     	mov	x0, x19
1006c0900:     	blr	x8
1006c0904:     	cbnz	w22, 0x1006c1168 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1e7c>
1006c0908:     	ldr	x8, [sp, #0xa0]
1006c090c:     	ldr	x19, [x8, #0x10]
1006c0910:     	ldr	x8, [x19, #0x28]
1006c0914:     	add	x8, x8, #0x160
1006c0918:     	ldar	w8, [x8]
1006c091c:     	cbnz	w8, 0x1006c092c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1640>
1006c0920:     	add	x8, x19, #0x78
1006c0924:     	ldar	w8, [x8]
1006c0928:     	cbz	w8, 0x1006c0940 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1654>
1006c092c:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1006c0930:     	tbz	w0, #0x1f, 0x1006c0940 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1654>
1006c0934:     	ldr	x8, [sp, #0xa0]
1006c0938:     	ldur	x8, [x8, #0x60]
1006c093c:     	cbnz	x8, 0x1006c1230 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1f44>
1006c0940:     	add	x8, x19, #0x68
1006c0944:     	ldar	w8, [x8]
1006c0948:     	cbz	w8, 0x1006c0958 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x166c>
1006c094c:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1006c0950:     	ldr	x0, [sp, #0xa0]
1006c0954:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1006c0958:     	ldr	x8, [sp, #0xa0]
1006c095c:     	ldr	x1, [x8, #0x90]
1006c0960:     	cbz	x1, 0x1006c096c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1680>
1006c0964:     	b	0x1006c121c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1f30>
1006c0968:     	cbnz	x0, 0x1006c1120 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1e34>
1006c096c:     	mov	x0, x20
1006c0970:     	ldr	x8, [x20, #0x8]
1006c0974:     	ldr	x8, [x8, #0xe0]
1006c0978:     	ldp	x27, x23, [sp, #0x78]
1006c097c:     	ldp	x25, x19, [sp, #0x58]
1006c0980:     	ldp	x21, x28, [sp, #0x90]
1006c0984:     	ldr	x20, [sp, #0x68]
1006c0988:     	ldr	x24, [sp, #0xa0]
1006c098c:     	ldr	x22, [sp, #0x50]
1006c0990:     	cbz	x8, 0x1006c0dbc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1ad0>
1006c0994:     	str	x22, [sp, #0xb8]
1006c0998:     	b	0x1006bfc08 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x91c>
1006c099c:     	mov	x20, x22
1006c09a0:     	ldp	x9, x8, [sp, #0x78]
1006c09a4:     	stp	x9, x21, [sp, #0x88]
1006c09a8:     	str	x8, [sp, #0xb0]
1006c09ac:     	mov	x0, x24
1006c09b0:     	bl	0x1006c1310 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006c09b4:     	tbz	w0, #0x0, 0x1006c0de0 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1af4>
1006c09b8:     	cbz	x20, 0x1006c09dc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x16f0>
1006c09bc:     	ldr	x8, [x20]
1006c09c0:     	subs	x8, x8, #0x1
1006c09c4:     	str	x8, [x20]
1006c09c8:     	b.ne	0x1006c09dc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x16f0>
1006c09cc:     	ldr	x8, [x20, #0x8]
1006c09d0:     	ldr	x8, [x8, #0x30]
1006c09d4:     	mov	x0, x20
1006c09d8:     	blr	x8
1006c09dc:     	ldr	x0, [sp, #0x70]
1006c09e0:     	ldr	x8, [x0]
1006c09e4:     	subs	x8, x8, #0x1
1006c09e8:     	str	x8, [x0]
1006c09ec:     	b.ne	0x1006c09fc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1710>
1006c09f0:     	ldr	x8, [x0, #0x8]
1006c09f4:     	ldr	x8, [x8, #0x30]
1006c09f8:     	blr	x8
1006c09fc:     	ldr	x20, [sp, #0xa8]
1006c0a00:     	cbz	x20, 0x1006c0a50 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1764>
1006c0a04:     	ldr	x8, [x20]
1006c0a08:     	add	x8, x8, #0x1
1006c0a0c:     	str	x8, [x20]
1006c0a10:     	mov	x22, x20
1006c0a14:     	ldr	x26, [sp, #0xb0]
1006c0a18:     	ldr	x21, [sp, #0x88]
1006c0a1c:     	b	0x1006bf484 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x198>
1006c0a20:     	ldp	x9, x8, [x24, #0x60]
1006c0a24:     	stp	x9, x8, [x29, #-0xa0]
1006c0a28:     	ldp	x20, x0, [sp, #0x68]
1006c0a2c:     	ldr	x10, [sp, #0xb8]
1006c0a30:     	ldr	x11, [sp, #0x78]
1006c0a34:     	ldr	x9, [x24, #0x70]
1006c0a38:     	stur	x9, [x29, #-0x90]
1006c0a3c:     	stp	xzr, xzr, [x24, #0x68]
1006c0a40:     	stur	xzr, [x24, #0x60]
1006c0a44:     	mov	w22, #0xa               ; =10
1006c0a48:     	ldr	x9, [sp, #0x90]
1006c0a4c:     	b	0x1006c0bd4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x18e8>
1006c0a50:     	mov	x28, x25
1006c0a54:     	mov	x25, x27
1006c0a58:     	mov	x27, x23
1006c0a5c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c0a60:     	ldr	x2, [x8, #0x570]
1006c0a64:     	sub	x1, x29, #0xa0
1006c0a68:     	mov	x0, x24
1006c0a6c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006c0a70:     	ldur	x8, [x29, #-0xa0]
1006c0a74:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c0a78:     	ldr	x9, [x9, #0x388]
1006c0a7c:     	cmp	x8, x9
1006c0a80:     	ldr	x21, [sp, #0x88]
1006c0a84:     	b.eq	0x1006c0aa4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x17b8>
1006c0a88:     	cbz	x8, 0x1006c0aa4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x17b8>
1006c0a8c:     	sub	x8, x29, #0xa0
1006c0a90:     	sub	x1, x29, #0xa0
1006c0a94:     	orr	x2, x8, #0x8
1006c0a98:     	add	x3, x8, #0x10
1006c0a9c:     	mov	x0, x24
1006c0aa0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006c0aa4:     	ldur	x1, [x29, #-0x98]
1006c0aa8:     	ldr	x0, [x24, #0x140]
1006c0aac:     	bl	0x1006c15b4 <_CHAIN_EXCEPTION>
1006c0ab0:     	str	xzr, [sp, #0xa8]
1006c0ab4:     	mov	w22, #0x13              ; =19
1006c0ab8:     	ldr	x9, [sp, #0x90]
1006c0abc:     	ldr	x10, [sp, #0xb8]
1006c0ac0:     	b	0x1006bf5f4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x308>
1006c0ac4:     	ldr	q0, [x24, #0x60]
1006c0ac8:     	stur	q0, [x29, #-0xa0]
1006c0acc:     	ldr	x8, [x24, #0x70]
1006c0ad0:     	stur	x8, [x29, #-0x90]
1006c0ad4:     	stp	xzr, xzr, [x24, #0x68]
1006c0ad8:     	stur	xzr, [x24, #0x60]
1006c0adc:     	mov	w22, #0xb               ; =11
1006c0ae0:     	ldp	x11, x9, [sp, #0x88]
1006c0ae4:     	b	0x1006c0bcc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x18e0>
1006c0ae8:     	ldr	q0, [x24, #0x60]
1006c0aec:     	stur	q0, [x29, #-0xa0]
1006c0af0:     	ldr	x8, [x24, #0x70]
1006c0af4:     	stur	x8, [x29, #-0x90]
1006c0af8:     	stp	xzr, xzr, [x24, #0x68]
1006c0afc:     	stur	xzr, [x24, #0x60]
1006c0b00:     	stur	x8, [x29, #-0xb0]
1006c0b04:     	ldur	q0, [x29, #-0xa0]
1006c0b08:     	stur	q0, [x29, #-0xc0]
1006c0b0c:     	ldr	x11, [sp, #0x78]
1006c0b10:     	b	0x1006c0bac <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x18c0>
1006c0b14:     	str	x19, [sp, #0x60]
1006c0b18:     	ldur	q0, [x29, #-0xa0]
1006c0b1c:     	stur	q0, [x29, #-0x80]
1006c0b20:     	ldur	x8, [x29, #-0x90]
1006c0b24:     	stur	x8, [x29, #-0x70]
1006c0b28:     	stp	xzr, xzr, [x29, #-0x98]
1006c0b2c:     	stur	xzr, [x29, #-0xa0]
1006c0b30:     	ldr	x8, [x20]
1006c0b34:     	subs	x8, x8, #0x1
1006c0b38:     	str	x8, [x20]
1006c0b3c:     	b.ne	0x1006c0b50 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1864>
1006c0b40:     	ldr	x8, [x20, #0x8]
1006c0b44:     	ldr	x8, [x8, #0x30]
1006c0b48:     	mov	x0, x20
1006c0b4c:     	blr	x8
1006c0b50:     	ldur	q0, [x29, #-0x80]
1006c0b54:     	stur	q0, [x29, #-0xc0]
1006c0b58:     	ldur	x8, [x29, #-0x70]
1006c0b5c:     	stur	x8, [x29, #-0xb0]
1006c0b60:     	stp	xzr, xzr, [x29, #-0x98]
1006c0b64:     	stur	xzr, [x29, #-0xa0]
1006c0b68:     	ldr	x0, [sp, #0x90]
1006c0b6c:     	cbz	x0, 0x1006c0b8c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x18a0>
1006c0b70:     	ldr	x8, [x0]
1006c0b74:     	subs	x8, x8, #0x1
1006c0b78:     	str	x8, [x0]
1006c0b7c:     	b.ne	0x1006c0b8c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x18a0>
1006c0b80:     	ldr	x8, [x0, #0x8]
1006c0b84:     	ldr	x8, [x8, #0x30]
1006c0b88:     	blr	x8
1006c0b8c:     	ldr	x0, [sp, #0xb0]
1006c0b90:     	ldr	x19, [sp, #0x60]
1006c0b94:     	ldr	x11, [sp, #0x78]
1006c0b98:     	cbz	x0, 0x1006c0bac <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x18c0>
1006c0b9c:     	ldr	x8, [x0]
1006c0ba0:     	subs	x8, x8, #0x1
1006c0ba4:     	str	x8, [x0]
1006c0ba8:     	b.eq	0x1006c0d98 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1aac>
1006c0bac:     	ldur	q0, [x29, #-0xc0]
1006c0bb0:     	stur	q0, [x29, #-0xa0]
1006c0bb4:     	ldur	x8, [x29, #-0xb0]
1006c0bb8:     	stur	x8, [x29, #-0x90]
1006c0bbc:     	mov	w22, #0x9               ; =9
1006c0bc0:     	mov	x9, x21
1006c0bc4:     	ldr	x8, [sp, #0x80]
1006c0bc8:     	str	x8, [sp, #0xb0]
1006c0bcc:     	ldp	x20, x0, [sp, #0x68]
1006c0bd0:     	ldr	x10, [sp, #0xb8]
1006c0bd4:     	ldur	q0, [x29, #-0xa0]
1006c0bd8:     	str	q0, [sp, #0xe0]
1006c0bdc:     	ldur	x8, [x29, #-0x90]
1006c0be0:     	str	x8, [sp, #0xf0]
1006c0be4:     	stp	xzr, xzr, [x29, #-0x98]
1006c0be8:     	stur	xzr, [x29, #-0xa0]
1006c0bec:     	str	x11, [sp, #0x88]
1006c0bf0:     	b	0x1006c0e24 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1b38>
1006c0bf4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c0bf8:     	ldr	x2, [x8, #0x520]
1006c0bfc:     	sub	x1, x29, #0xa0
1006c0c00:     	mov	x0, x24
1006c0c04:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006c0c08:     	ldur	x8, [x29, #-0xa0]
1006c0c0c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c0c10:     	ldr	x9, [x9, #0x388]
1006c0c14:     	mov	x28, x9
1006c0c18:     	cmp	x8, x9
1006c0c1c:     	b.eq	0x1006c0c3c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1950>
1006c0c20:     	cbz	x8, 0x1006c0c3c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1950>
1006c0c24:     	sub	x8, x29, #0xa0
1006c0c28:     	sub	x1, x29, #0xa0
1006c0c2c:     	orr	x2, x8, #0x8
1006c0c30:     	add	x3, x8, #0x10
1006c0c34:     	mov	x0, x24
1006c0c38:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006c0c3c:     	mov	x11, #0x0               ; =0
1006c0c40:     	ldur	x20, [x29, #-0x98]
1006c0c44:     	ldr	x21, [x24, #0x140]
1006c0c48:     	mov	w22, #0xa               ; =10
1006c0c4c:     	cmp	x21, x20
1006c0c50:     	b.eq	0x1006c0d88 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1a9c>
1006c0c54:     	cbz	x21, 0x1006c0d88 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1a9c>
1006c0c58:     	cmp	x21, x28
1006c0c5c:     	b.eq	0x1006c0d88 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1a9c>
1006c0c60:     	mov	x0, x21
1006c0c64:     	mov	x8, x0
1006c0c68:     	ldr	x0, [x0, #0x30]
1006c0c6c:     	cbz	x0, 0x1006c0d40 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1a54>
1006c0c70:     	cmp	x0, x20
1006c0c74:     	b.ne	0x1006c0c64 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1978>
1006c0c78:     	b	0x1006c0d20 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1a34>
1006c0c7c:     	ldr	x8, [x21]
1006c0c80:     	subs	x8, x8, #0x1
1006c0c84:     	str	x8, [x21]
1006c0c88:     	b.ne	0x1006c0c9c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x19b0>
1006c0c8c:     	ldr	x8, [x21, #0x8]
1006c0c90:     	ldr	x8, [x8, #0x30]
1006c0c94:     	mov	x0, x21
1006c0c98:     	blr	x8
1006c0c9c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c0ca0:     	ldr	x2, [x8, #0x530]
1006c0ca4:     	sub	x1, x29, #0xa0
1006c0ca8:     	mov	x0, x24
1006c0cac:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006c0cb0:     	ldur	x8, [x29, #-0xa0]
1006c0cb4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c0cb8:     	ldr	x9, [x9, #0x388]
1006c0cbc:     	mov	x28, x9
1006c0cc0:     	cmp	x8, x9
1006c0cc4:     	b.eq	0x1006c0ce4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x19f8>
1006c0cc8:     	cbz	x8, 0x1006c0ce4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x19f8>
1006c0ccc:     	sub	x8, x29, #0xa0
1006c0cd0:     	sub	x1, x29, #0xa0
1006c0cd4:     	orr	x2, x8, #0x8
1006c0cd8:     	add	x3, x8, #0x10
1006c0cdc:     	mov	x0, x24
1006c0ce0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006c0ce4:     	mov	x11, #0x0               ; =0
1006c0ce8:     	ldur	x20, [x29, #-0x98]
1006c0cec:     	ldr	x21, [x24, #0x140]
1006c0cf0:     	mov	w22, #0xa               ; =10
1006c0cf4:     	cmp	x21, x20
1006c0cf8:     	b.eq	0x1006c0d88 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1a9c>
1006c0cfc:     	cbz	x21, 0x1006c0d88 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1a9c>
1006c0d00:     	cmp	x21, x28
1006c0d04:     	b.eq	0x1006c0d88 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1a9c>
1006c0d08:     	mov	x0, x21
1006c0d0c:     	mov	x8, x0
1006c0d10:     	ldr	x0, [x0, #0x30]
1006c0d14:     	cbz	x0, 0x1006c0d40 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1a54>
1006c0d18:     	cmp	x0, x20
1006c0d1c:     	b.ne	0x1006c0d0c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1a20>
1006c0d20:     	str	xzr, [x8, #0x30]
1006c0d24:     	ldr	x8, [x0]
1006c0d28:     	subs	x8, x8, #0x1
1006c0d2c:     	str	x8, [x0]
1006c0d30:     	b.ne	0x1006c0d40 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1a54>
1006c0d34:     	ldr	x8, [x0, #0x8]
1006c0d38:     	ldr	x8, [x8, #0x30]
1006c0d3c:     	blr	x8
1006c0d40:     	ldr	x8, [x21]
1006c0d44:     	add	x8, x8, #0x1
1006c0d48:     	str	x8, [x21]
1006c0d4c:     	ldr	x0, [x20, #0x30]
1006c0d50:     	str	x21, [x20, #0x30]
1006c0d54:     	cbz	x0, 0x1006c0d74 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1a88>
1006c0d58:     	ldr	x8, [x0]
1006c0d5c:     	subs	x8, x8, #0x1
1006c0d60:     	str	x8, [x0]
1006c0d64:     	b.ne	0x1006c0d74 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1a88>
1006c0d68:     	ldr	x8, [x0, #0x8]
1006c0d6c:     	ldr	x8, [x8, #0x30]
1006c0d70:     	blr	x8
1006c0d74:     	mov	x10, #0x0               ; =0
1006c0d78:     	str	xzr, [sp, #0x88]
1006c0d7c:     	mov	w22, #0xa               ; =10
1006c0d80:     	ldp	x20, x0, [sp, #0x68]
1006c0d84:     	b	0x1006c0e04 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1b18>
1006c0d88:     	mov	x10, x11
1006c0d8c:     	ldr	x9, [sp, #0x90]
1006c0d90:     	ldp	x20, x0, [sp, #0x68]
1006c0d94:     	b	0x1006c0bd4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x18e8>
1006c0d98:     	ldr	x8, [x0, #0x8]
1006c0d9c:     	ldr	x8, [x8, #0x30]
1006c0da0:     	blr	x8
1006c0da4:     	b	0x1006c0b0c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1820>
1006c0da8:     	mov	x22, #0x0               ; =0
1006c0dac:     	mov	x20, #0x0               ; =0
1006c0db0:     	str	xzr, [sp, #0x88]
1006c0db4:     	str	xzr, [sp, #0xb0]
1006c0db8:     	mov	x21, #0x0               ; =0
1006c0dbc:     	str	x21, [sp, #0x90]
1006c0dc0:     	mov	x1, x0
1006c0dc4:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1006c0dc8:     	add	x0, x0, #0x9c7
1006c0dcc:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1006c0dd0:     	str	x22, [sp, #0xb8]
1006c0dd4:     	mov	x0, x24
1006c0dd8:     	bl	0x1006c1310 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006c0ddc:     	tbnz	w0, #0x0, 0x1006c09b8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x16cc>
1006c0de0:     	ldr	q0, [x24, #0x60]
1006c0de4:     	stur	q0, [x29, #-0xa0]
1006c0de8:     	ldr	x8, [x24, #0x70]
1006c0dec:     	stur	x8, [x29, #-0x90]
1006c0df0:     	stp	xzr, xzr, [x24, #0x68]
1006c0df4:     	str	xzr, [x24, #0x60]
1006c0df8:     	mov	w22, #0x9               ; =9
1006c0dfc:     	ldr	x10, [sp, #0xb8]
1006c0e00:     	ldr	x0, [sp, #0x70]
1006c0e04:     	ldur	q0, [x29, #-0xa0]
1006c0e08:     	str	q0, [sp, #0xe0]
1006c0e0c:     	ldur	x8, [x29, #-0x90]
1006c0e10:     	str	x8, [sp, #0xf0]
1006c0e14:     	stp	xzr, xzr, [x29, #-0x98]
1006c0e18:     	stur	xzr, [x29, #-0xa0]
1006c0e1c:     	ldr	x9, [sp, #0x90]
1006c0e20:     	cbz	x20, 0x1006c0e58 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1b6c>
1006c0e24:     	ldr	x8, [x20]
1006c0e28:     	subs	x8, x8, #0x1
1006c0e2c:     	str	x8, [x20]
1006c0e30:     	b.ne	0x1006c0e58 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1b6c>
1006c0e34:     	ldr	x8, [x20, #0x8]
1006c0e38:     	ldr	x8, [x8, #0x30]
1006c0e3c:     	mov	x21, x10
1006c0e40:     	mov	x0, x20
1006c0e44:     	mov	x20, x9
1006c0e48:     	blr	x8
1006c0e4c:     	ldr	x0, [sp, #0x70]
1006c0e50:     	mov	x10, x21
1006c0e54:     	mov	x9, x20
1006c0e58:     	mov	x28, x25
1006c0e5c:     	mov	x25, x27
1006c0e60:     	mov	x27, x23
1006c0e64:     	ldr	x8, [x0]
1006c0e68:     	subs	x8, x8, #0x1
1006c0e6c:     	str	x8, [x0]
1006c0e70:     	b.ne	0x1006c0e90 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1ba4>
1006c0e74:     	ldr	x8, [x0, #0x8]
1006c0e78:     	ldr	x8, [x8, #0x30]
1006c0e7c:     	mov	x20, x10
1006c0e80:     	mov	x21, x9
1006c0e84:     	blr	x8
1006c0e88:     	mov	x10, x20
1006c0e8c:     	mov	x9, x21
1006c0e90:     	ldr	q0, [sp, #0xe0]
1006c0e94:     	stur	q0, [x29, #-0xa0]
1006c0e98:     	ldr	x8, [sp, #0xf0]
1006c0e9c:     	stur	x8, [x29, #-0x90]
1006c0ea0:     	ldr	x21, [sp, #0x88]
1006c0ea4:     	b	0x1006bf5f4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x308>
1006c0ea8:     	ldr	q0, [x24, #0x60]
1006c0eac:     	stur	q0, [x29, #-0xa0]
1006c0eb0:     	ldr	x8, [x24, #0x70]
1006c0eb4:     	stur	x8, [x29, #-0x90]
1006c0eb8:     	stp	xzr, xzr, [x24, #0x68]
1006c0ebc:     	stur	xzr, [x24, #0x60]
1006c0ec0:     	mov	w22, #0xd               ; =13
1006c0ec4:     	b	0x1006c0ae0 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x17f4>
1006c0ec8:     	ldr	x21, [sp, #0x70]
1006c0ecc:     	ldr	q0, [x24, #0x60]
1006c0ed0:     	stur	q0, [x29, #-0xa0]
1006c0ed4:     	ldr	x8, [x24, #0x70]
1006c0ed8:     	stur	x8, [x29, #-0x90]
1006c0edc:     	stp	xzr, xzr, [x24, #0x68]
1006c0ee0:     	stur	xzr, [x24, #0x60]
1006c0ee4:     	ldr	x8, [x20]
1006c0ee8:     	subs	x8, x8, #0x1
1006c0eec:     	str	x8, [x20]
1006c0ef0:     	b.ne	0x1006c0f04 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1c18>
1006c0ef4:     	ldr	x8, [x20, #0x8]
1006c0ef8:     	ldr	x8, [x8, #0x30]
1006c0efc:     	mov	x0, x20
1006c0f00:     	blr	x8
1006c0f04:     	mov	w22, #0xd               ; =13
1006c0f08:     	ldp	x11, x9, [sp, #0x88]
1006c0f0c:     	mov	x0, x21
1006c0f10:     	b	0x1006c0fa4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1cb8>
1006c0f14:     	ldr	x24, [sp, #0xa0]
1006c0f18:     	ldr	q0, [x24, #0x60]
1006c0f1c:     	stur	q0, [x29, #-0xa0]
1006c0f20:     	ldr	x8, [x24, #0x70]
1006c0f24:     	stur	x8, [x29, #-0x90]
1006c0f28:     	stp	xzr, xzr, [x24, #0x68]
1006c0f2c:     	stur	xzr, [x24, #0x60]
1006c0f30:     	b	0x1006c0f8c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1ca0>
1006c0f34:     	ldr	q0, [x19, #0x60]
1006c0f38:     	stur	q0, [x29, #-0xa0]
1006c0f3c:     	ldr	x8, [x19, #0x70]
1006c0f40:     	stur	x8, [x29, #-0x90]
1006c0f44:     	stp	xzr, xzr, [x19, #0x68]
1006c0f48:     	stur	xzr, [x19, #0x60]
1006c0f4c:     	b	0x1006c0f6c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1c80>
1006c0f50:     	ldr	x9, [sp, #0xa0]
1006c0f54:     	ldr	q0, [x9, #0x60]
1006c0f58:     	stur	q0, [x29, #-0xa0]
1006c0f5c:     	ldr	x8, [x9, #0x70]
1006c0f60:     	stur	x8, [x29, #-0x90]
1006c0f64:     	stp	xzr, xzr, [x9, #0x68]
1006c0f68:     	stur	xzr, [x9, #0x60]
1006c0f6c:     	ldr	x8, [x21]
1006c0f70:     	subs	x8, x8, #0x1
1006c0f74:     	str	x8, [x21]
1006c0f78:     	b.ne	0x1006c0f8c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1ca0>
1006c0f7c:     	ldr	x8, [x21, #0x8]
1006c0f80:     	ldr	x8, [x8, #0x30]
1006c0f84:     	mov	x0, x21
1006c0f88:     	blr	x8
1006c0f8c:     	mov	w22, #0xd               ; =13
1006c0f90:     	ldp	x23, x11, [sp, #0x80]
1006c0f94:     	ldr	x27, [sp, #0x78]
1006c0f98:     	ldp	x25, x19, [sp, #0x58]
1006c0f9c:     	ldr	x9, [sp, #0x90]
1006c0fa0:     	mov	x0, x20
1006c0fa4:     	ldr	x20, [sp, #0x68]
1006c0fa8:     	b	0x1006c0bd0 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x18e4>
1006c0fac:     	ldr	x8, [sp, #0xa0]
1006c0fb0:     	ldur	x8, [x8, #0x60]
1006c0fb4:     	stur	x8, [x29, #-0xa0]
1006c0fb8:     	ldr	x10, [sp, #0xa0]
1006c0fbc:     	ldp	x8, x9, [x10, #0x68]
1006c0fc0:     	stur	x9, [x29, #-0x70]
1006c0fc4:     	stp	xzr, xzr, [x10, #0x68]
1006c0fc8:     	stur	xzr, [x10, #0x60]
1006c0fcc:     	stp	x8, xzr, [x29, #-0x98]
1006c0fd0:     	ldur	q0, [x29, #-0xa0]
1006c0fd4:     	stur	q0, [x29, #-0x80]
1006c0fd8:     	stp	xzr, xzr, [x29, #-0xa0]
1006c0fdc:     	ldr	x8, [x21]
1006c0fe0:     	subs	x8, x8, #0x1
1006c0fe4:     	str	x8, [x21]
1006c0fe8:     	b.eq	0x1006c10ac <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1dc0>
1006c0fec:     	ldr	x9, [sp, #0x50]
1006c0ff0:     	ldr	x8, [x9]
1006c0ff4:     	subs	x8, x8, #0x1
1006c0ff8:     	str	x8, [x9]
1006c0ffc:     	b.eq	0x1006c10d0 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1de4>
1006c1000:     	cbz	x23, 0x1006c10e4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1df8>
1006c1004:     	ldr	x8, [x23]
1006c1008:     	subs	x8, x8, #0x1
1006c100c:     	str	x8, [x23]
1006c1010:     	b.ne	0x1006c1024 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1d38>
1006c1014:     	ldr	x8, [x23, #0x8]
1006c1018:     	ldr	x8, [x8, #0x30]
1006c101c:     	mov	x0, x23
1006c1020:     	blr	x8
1006c1024:     	ldur	q0, [x29, #-0x80]
1006c1028:     	stur	q0, [x29, #-0xc0]
1006c102c:     	ldur	x8, [x29, #-0x70]
1006c1030:     	stur	x8, [x29, #-0xb0]
1006c1034:     	stp	xzr, xzr, [x29, #-0x98]
1006c1038:     	stur	xzr, [x29, #-0xa0]
1006c103c:     	ldr	x8, [x23]
1006c1040:     	subs	x8, x8, #0x1
1006c1044:     	str	x8, [x23]
1006c1048:     	b.ne	0x1006c10f4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1e08>
1006c104c:     	ldr	x8, [x23, #0x8]
1006c1050:     	ldr	x8, [x8, #0x30]
1006c1054:     	mov	x0, x23
1006c1058:     	blr	x8
1006c105c:     	b	0x1006c10f4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1e08>
1006c1060:     	str	x19, [sp, #0x60]
1006c1064:     	add	x0, x24, #0x60
1006c1068:     	sub	x1, x29, #0xa0
1006c106c:     	sub	x3, x29, #0x80
1006c1070:     	mov	x2, x24
1006c1074:     	bl	0x10249634c <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview.cold.2>
1006c1078:     	b	0x1006c1094 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1da8>
1006c107c:     	str	x19, [sp, #0x60]
1006c1080:     	add	x0, x24, #0x60
1006c1084:     	sub	x1, x29, #0xa0
1006c1088:     	sub	x3, x29, #0x80
1006c108c:     	mov	x2, x24
1006c1090:     	bl	0x1024962cc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview.cold.1>
1006c1094:     	ldur	x8, [x29, #-0x80]
1006c1098:     	str	x8, [sp, #0xb0]
1006c109c:     	b	0x1006c0b18 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x182c>
1006c10a0:     	ldr	x22, [sp, #0xb8]
1006c10a4:     	b	0x1006c0dbc <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1ad0>
1006c10a8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1006c10ac:     	ldr	x8, [x21, #0x8]
1006c10b0:     	ldr	x8, [x8, #0x30]
1006c10b4:     	mov	x0, x21
1006c10b8:     	blr	x8
1006c10bc:     	ldr	x9, [sp, #0x50]
1006c10c0:     	ldr	x8, [x9]
1006c10c4:     	subs	x8, x8, #0x1
1006c10c8:     	str	x8, [x9]
1006c10cc:     	b.ne	0x1006c1000 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1d14>
1006c10d0:     	ldr	x0, [sp, #0x50]
1006c10d4:     	ldr	x8, [x0, #0x8]
1006c10d8:     	ldr	x8, [x8, #0x30]
1006c10dc:     	blr	x8
1006c10e0:     	cbnz	x23, 0x1006c1004 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1d18>
1006c10e4:     	ldur	q0, [x29, #-0x80]
1006c10e8:     	stur	q0, [x29, #-0xc0]
1006c10ec:     	ldur	x8, [x29, #-0x70]
1006c10f0:     	stur	x8, [x29, #-0xb0]
1006c10f4:     	ldur	q0, [x29, #-0xc0]
1006c10f8:     	stur	q0, [x29, #-0xa0]
1006c10fc:     	ldur	x8, [x29, #-0xb0]
1006c1100:     	stur	x8, [x29, #-0x90]
1006c1104:     	mov	w22, #0xf               ; =15
1006c1108:     	ldp	x27, x23, [sp, #0x78]
1006c110c:     	ldp	x25, x19, [sp, #0x58]
1006c1110:     	mov	x0, x20
1006c1114:     	ldr	x20, [sp, #0x68]
1006c1118:     	ldr	x10, [sp, #0xb8]
1006c111c:     	b	0x1006c0e04 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1b18>
1006c1120:     	ldr	x24, [sp, #0xa0]
1006c1124:     	ldr	q0, [x24, #0x60]
1006c1128:     	stur	q0, [x29, #-0xa0]
1006c112c:     	ldr	x8, [x24, #0x70]
1006c1130:     	stur	x8, [x29, #-0x90]
1006c1134:     	stp	xzr, xzr, [x24, #0x68]
1006c1138:     	stur	xzr, [x24, #0x60]
1006c113c:     	mov	w22, #0x10              ; =16
1006c1140:     	ldp	x10, x25, [sp, #0x50]
1006c1144:     	ldp	x27, x23, [sp, #0x78]
1006c1148:     	mov	x0, x20
1006c114c:     	ldp	x19, x20, [sp, #0x60]
1006c1150:     	b	0x1006c0e04 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1b18>
1006c1154:     	ldr	x8, [sp, #0xa0]
1006c1158:     	ldur	x8, [x8, #0x60]
1006c115c:     	stur	x8, [x29, #-0xa0]
1006c1160:     	mov	x23, x22
1006c1164:     	b	0x1006c0fb8 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1ccc>
1006c1168:     	ldr	x24, [sp, #0xa0]
1006c116c:     	ldr	q0, [x24, #0x60]
1006c1170:     	stur	q0, [x29, #-0xa0]
1006c1174:     	ldr	x8, [x24, #0x70]
1006c1178:     	stur	x8, [x29, #-0x90]
1006c117c:     	stp	xzr, xzr, [x24, #0x68]
1006c1180:     	stur	xzr, [x24, #0x60]
1006c1184:     	b	0x1006c1214 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1f28>
1006c1188:     	ldr	x19, [sp, #0xa0]
1006c118c:     	str	xzr, [x19, #0x90]
1006c1190:     	mov	x0, x19
1006c1194:     	bl	0x1006c1a00 <_SET_CURRENT_EXCEPTION_TYPE0>
1006c1198:     	ldr	x8, [x19, #0x60]
1006c119c:     	b	0x1006c0fb4 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1cc8>
1006c11a0:     	ldr	x8, [x19]
1006c11a4:     	subs	x8, x8, #0x1
1006c11a8:     	str	x8, [x19]
1006c11ac:     	b.ne	0x1006c11c0 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1ed4>
1006c11b0:     	ldr	x8, [x19, #0x8]
1006c11b4:     	ldr	x8, [x8, #0x30]
1006c11b8:     	mov	x0, x19
1006c11bc:     	blr	x8
1006c11c0:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c11c4:     	ldr	x2, [x8, #0x570]
1006c11c8:     	sub	x1, x29, #0xa0
1006c11cc:     	ldr	x0, [sp, #0xa0]
1006c11d0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006c11d4:     	ldur	x8, [x29, #-0xa0]
1006c11d8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c11dc:     	ldr	x9, [x9, #0x388]
1006c11e0:     	cmp	x8, x9
1006c11e4:     	b.eq	0x1006c1204 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1f18>
1006c11e8:     	cbz	x8, 0x1006c1204 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1f18>
1006c11ec:     	sub	x8, x29, #0xa0
1006c11f0:     	sub	x1, x29, #0xa0
1006c11f4:     	orr	x2, x8, #0x8
1006c11f8:     	add	x3, x8, #0x10
1006c11fc:     	ldr	x0, [sp, #0xa0]
1006c1200:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006c1204:     	ldur	x1, [x29, #-0x98]
1006c1208:     	ldr	x24, [sp, #0xa0]
1006c120c:     	ldr	x0, [x24, #0x140]
1006c1210:     	bl	0x1006c15b4 <_CHAIN_EXCEPTION>
1006c1214:     	mov	w22, #0x12              ; =18
1006c1218:     	b	0x1006c1140 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1e54>
1006c121c:     	ldr	x19, [sp, #0xa0]
1006c1220:     	str	xzr, [x19, #0x90]
1006c1224:     	mov	x0, x19
1006c1228:     	bl	0x1006c1a00 <_SET_CURRENT_EXCEPTION_TYPE0>
1006c122c:     	ldr	x8, [x19, #0x60]
1006c1230:     	stur	x8, [x29, #-0xa0]
1006c1234:     	ldr	x24, [sp, #0xa0]
1006c1238:     	ldur	q0, [x24, #0x68]
1006c123c:     	stur	q0, [x29, #-0x98]
1006c1240:     	stp	xzr, xzr, [x24, #0x60]
1006c1244:     	stur	xzr, [x24, #0x70]
1006c1248:     	mov	w22, #0x9               ; =9
1006c124c:     	b	0x1006c1140 <_impl_backend$services$canvas_collaboration$geometry_presence$$$function__1_read_geometry_preview+0x1e54>

