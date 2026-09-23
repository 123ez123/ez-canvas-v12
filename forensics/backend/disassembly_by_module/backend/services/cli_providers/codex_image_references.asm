; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.cli_providers.codex_image_references
; NOT original source code.

0000000100809368 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference>:
100809368:     	stp	x28, x27, [sp, #-0x60]!
10080936c:     	stp	x26, x25, [sp, #0x10]
100809370:     	stp	x24, x23, [sp, #0x20]
100809374:     	stp	x22, x21, [sp, #0x30]
100809378:     	stp	x20, x19, [sp, #0x40]
10080937c:     	stp	x29, x30, [sp, #0x50]
100809380:     	add	x29, sp, #0x50
100809384:     	sub	sp, sp, #0x1f0
100809388:     	mov	x20, x0
10080938c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100809390:     	ldr	x8, [x8, #0x10]
100809394:     	ldr	x8, [x8]
100809398:     	stur	x8, [x29, #-0x60]
10080939c:     	ldr	x19, [x2]
1008093a0:     	stp	xzr, xzr, [x29, #-0xe0]
1008093a4:     	stur	xzr, [x29, #-0xd0]
1008093a8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008093ac:     	ldr	x22, [x8, #0xdb8]
1008093b0:     	cbz	x22, 0x1008093f0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x88>
1008093b4:     	ldr	x8, [x22]
1008093b8:     	cmp	x8, #0x2
1008093bc:     	b.lt	0x1008093cc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x64>
1008093c0:     	sub	x8, x8, #0x1
1008093c4:     	str	x8, [x22]
1008093c8:     	b	0x1008093f0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x88>
1008093cc:     	ldr	x9, [x22, #0x10]
1008093d0:     	cbz	x9, 0x100809418 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xb0>
1008093d4:     	subs	x8, x8, #0x1
1008093d8:     	str	x8, [x22]
1008093dc:     	b.ne	0x1008093f0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x88>
1008093e0:     	ldr	x8, [x22, #0x8]
1008093e4:     	ldr	x8, [x8, #0x30]
1008093e8:     	mov	x0, x22
1008093ec:     	blr	x8
1008093f0:     	adrp	x21, 0x102604000 <__MergedGlobals.83+0x480>
1008093f4:     	add	x21, x21, #0xdb0
1008093f8:     	ldr	x1, [x21]
1008093fc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100809400:     	ldr	x2, [x8, #0xae0]
100809404:     	mov	x0, x20
100809408:     	mov	w3, #0x48               ; =72
10080940c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100809410:     	mov	x22, x0
100809414:     	str	x0, [x21, #0x8]
100809418:     	ldr	x9, [x20, #0x38]
10080941c:     	add	x10, x22, #0x58
100809420:     	ldr	x8, [x9, #0x8]
100809424:     	str	x8, [x22, #0x88]
100809428:     	str	x10, [x9, #0x8]
10080942c:     	cbz	x8, 0x100809478 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x110>
100809430:     	ldrb	w9, [x8, #0x45]
100809434:     	cmp	w9, #0x1
100809438:     	b.eq	0x100809458 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xf0>
10080943c:     	ldr	x9, [x8, #0x38]
100809440:     	ldr	x10, [x8, #0x20]
100809444:     	ldrsw	x11, [x10, #0xa8]
100809448:     	add	x10, x10, x11, lsl #1
10080944c:     	add	x10, x10, #0xb8
100809450:     	cmp	x9, x10
100809454:     	b.lo	0x100809478 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x110>
100809458:     	ldr	x9, [x22, #0x80]
10080945c:     	cbz	x9, 0x100809478 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x110>
100809460:     	ldr	x8, [x8, #0x28]
100809464:     	str	x8, [x9, #0x10]
100809468:     	cbz	x8, 0x100809478 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x110>
10080946c:     	ldr	x9, [x8]
100809470:     	add	x9, x9, #0x1
100809474:     	str	x9, [x8]
100809478:     	str	wzr, [x22, #0x40]
10080947c:     	ldr	x8, [x22]
100809480:     	add	x8, x8, #0x1
100809484:     	str	x8, [x22]
100809488:     	adrp	x25, 0x1025d1000 <_global_constants+0x88>
10080948c:     	ldr	x0, [x25, #0xae8]
100809490:     	ldr	x21, [x0, #0x20]
100809494:     	ldrb	w8, [x21, #0xa]
100809498:     	str	x20, [sp, #0x90]
10080949c:     	cbz	w8, 0x10080a0cc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xd64>
1008094a0:     	ldr	w8, [x21, #0xc]
1008094a4:     	cbz	w8, 0x1008094c8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x160>
1008094a8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1008094ac:     	ldr	w10, [x9, #0xadc]
1008094b0:     	cmp	w8, w10
1008094b4:     	b.ne	0x1008094ec <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x184>
1008094b8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008094bc:     	ldr	x0, [x8, #0xdc0]
1008094c0:     	tbz	x0, #0x3f, 0x100809510 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1a8>
1008094c4:     	b	0x10080a10c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xda4>
1008094c8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1008094cc:     	ldr	w8, [x9, #0xae0]
1008094d0:     	add	w10, w8, #0x1
1008094d4:     	str	w10, [x9, #0xae0]
1008094d8:     	str	w8, [x21, #0xc]
1008094dc:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1008094e0:     	ldr	w10, [x9, #0xadc]
1008094e4:     	cmp	w8, w10
1008094e8:     	b.eq	0x1008094b8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x150>
1008094ec:     	str	w8, [x9, #0xadc]
1008094f0:     	adrp	x23, 0x102604000 <__MergedGlobals.83+0x480>
1008094f4:     	add	x23, x23, #0xdc0
1008094f8:     	ldr	x1, [x23, #0x8]
1008094fc:     	ldr	x2, [x1, #0x18]
100809500:     	mov	x0, x21
100809504:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100809508:     	str	x0, [x23]
10080950c:     	tbnz	x0, #0x3f, 0x10080a10c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xda4>
100809510:     	ldrb	w8, [x21, #0x9]
100809514:     	mov	w9, #0x1                ; =1
100809518:     	lsl	x8, x9, x8
10080951c:     	add	x8, x21, x8
100809520:     	add	x23, x8, #0x20
100809524:     	add	x8, x23, x0, lsl #4
100809528:     	ldr	x1, [x8, #0x8]
10080952c:     	cbz	x1, 0x10080a0e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xd78>
100809530:     	mov	w8, #0x8                ; =8
100809534:     	str	w8, [x22, #0x28]
100809538:     	mov	x0, x20
10080953c:     	mov	x2, x19
100809540:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100809544:     	cbz	x0, 0x1008095a4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x23c>
100809548:     	mov	x1, x0
10080954c:     	mov	w8, #0x9                ; =9
100809550:     	str	w8, [x22, #0x28]
100809554:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100809558:     	add	x27, x27, #0xf78
10080955c:     	ldr	x2, [x27, #0x220]
100809560:     	mov	x0, x20
100809564:     	str	x1, [sp, #0x98]
100809568:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10080956c:     	cbz	x0, 0x10080962c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2c4>
100809570:     	mov	x24, x0
100809574:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100809578:     	ldr	x2, [x8, #0xdd0]
10080957c:     	mov	x0, x20
100809580:     	mov	x1, x24
100809584:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100809588:     	mov	x21, x0
10080958c:     	ldr	x8, [x24]
100809590:     	subs	x8, x8, #0x1
100809594:     	str	x8, [x24]
100809598:     	b.eq	0x1008095e4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x27c>
10080959c:     	cbnz	x21, 0x1008095f8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x290>
1008095a0:     	b	0x100809630 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2c8>
1008095a4:     	str	xzr, [sp, #0x98]
1008095a8:     	mov	x21, #0x0               ; =0
1008095ac:     	mov	x28, #0x0               ; =0
1008095b0:     	mov	x23, #0x0               ; =0
1008095b4:     	mov	x27, #0x0               ; =0
1008095b8:     	mov	x26, #0x0               ; =0
1008095bc:     	mov	x9, #0x0                ; =0
1008095c0:     	str	xzr, [sp, #0x88]
1008095c4:     	ldr	q0, [x20, #0x60]
1008095c8:     	stur	q0, [x29, #-0xe0]
1008095cc:     	ldr	x8, [x20, #0x70]
1008095d0:     	stur	x8, [x29, #-0xd0]
1008095d4:     	stp	xzr, xzr, [x20, #0x68]
1008095d8:     	str	xzr, [x20, #0x60]
1008095dc:     	mov	w24, #0x8               ; =8
1008095e0:     	b	0x100809664 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2fc>
1008095e4:     	ldr	x8, [x24, #0x8]
1008095e8:     	ldr	x8, [x8, #0x30]
1008095ec:     	mov	x0, x24
1008095f0:     	blr	x8
1008095f4:     	cbz	x21, 0x100809630 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2c8>
1008095f8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008095fc:     	ldr	x1, [x8, #0xdd8]
100809600:     	mov	x0, x21
100809604:     	bl	0x1025817cc <_RICH_COMPARE_LE_NBOOL_OBJECT_LONG>
100809608:     	mov	x24, x0
10080960c:     	ldr	x8, [x21]
100809610:     	subs	x8, x8, #0x1
100809614:     	str	x8, [x21]
100809618:     	b.eq	0x100809a44 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x6dc>
10080961c:     	cmp	w24, #0x1
100809620:     	b.eq	0x100809a5c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x6f4>
100809624:     	cmn	w24, #0x1
100809628:     	b.ne	0x100809c18 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x8b0>
10080962c:     	mov	x21, #0x0               ; =0
100809630:     	mov	x28, #0x0               ; =0
100809634:     	mov	x23, #0x0               ; =0
100809638:     	mov	x27, #0x0               ; =0
10080963c:     	mov	x26, #0x0               ; =0
100809640:     	mov	x9, #0x0                ; =0
100809644:     	str	xzr, [sp, #0x88]
100809648:     	ldr	q0, [x20, #0x60]
10080964c:     	stur	q0, [x29, #-0xe0]
100809650:     	ldr	x8, [x20, #0x70]
100809654:     	stur	x8, [x29, #-0xd0]
100809658:     	stp	xzr, xzr, [x20, #0x68]
10080965c:     	str	xzr, [x20, #0x60]
100809660:     	mov	w24, #0x9               ; =9
100809664:     	mov	x20, x19
100809668:     	ldur	x25, [x29, #-0xd0]
10080966c:     	cbz	x25, 0x1008096b8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x350>
100809670:     	ldr	x8, [x25, #0x18]
100809674:     	cmp	x8, x22
100809678:     	b.eq	0x100809720 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x3b8>
10080967c:     	mov	x19, x28
100809680:     	mov	x28, x23
100809684:     	mov	x23, x27
100809688:     	mov	x27, x26
10080968c:     	mov	x26, x9
100809690:     	mov	x0, x22
100809694:     	mov	x1, x24
100809698:     	bl	0x102443930 <_MAKE_TRACEBACK>
10080969c:     	str	x25, [x0, #0x10]
1008096a0:     	ldr	x8, [x25]
1008096a4:     	add	x8, x8, #0x1
1008096a8:     	str	x8, [x25]
1008096ac:     	ldur	x8, [x29, #-0xd0]
1008096b0:     	cbnz	x8, 0x1008096e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x378>
1008096b4:     	b	0x100809708 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x3a0>
1008096b8:     	mov	x19, x28
1008096bc:     	mov	x28, x23
1008096c0:     	mov	x23, x27
1008096c4:     	mov	x27, x26
1008096c8:     	mov	x26, x9
1008096cc:     	mov	x0, x22
1008096d0:     	mov	x1, x24
1008096d4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1008096d8:     	ldur	x8, [x29, #-0xd0]
1008096dc:     	cbz	x8, 0x100809708 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x3a0>
1008096e0:     	ldr	x9, [x8]
1008096e4:     	subs	x9, x9, #0x1
1008096e8:     	str	x9, [x8]
1008096ec:     	b.ne	0x100809708 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x3a0>
1008096f0:     	ldr	x9, [x8, #0x8]
1008096f4:     	ldr	x9, [x9, #0x30]
1008096f8:     	mov	x24, x0
1008096fc:     	mov	x0, x8
100809700:     	blr	x9
100809704:     	mov	x0, x24
100809708:     	stur	x0, [x29, #-0xd0]
10080970c:     	mov	x9, x26
100809710:     	mov	x26, x27
100809714:     	mov	x27, x23
100809718:     	mov	x23, x28
10080971c:     	mov	x28, x19
100809720:     	stp	x28, x21, [sp, #0x38]
100809724:     	mov	x19, x28
100809728:     	mov	x28, x23
10080972c:     	stp	x27, x23, [sp, #0x28]
100809730:     	mov	x23, x27
100809734:     	mov	x27, x26
100809738:     	stp	x9, x26, [sp, #0x18]
10080973c:     	mov	x26, x9
100809740:     	ldr	x25, [sp, #0x88]
100809744:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100809748:     	add	x1, x1, #0xba9
10080974c:     	ldr	x8, [sp, #0x98]
100809750:     	stp	x8, x25, [sp, #0x8]
100809754:     	str	x20, [sp]
100809758:     	mov	x0, x22
10080975c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100809760:     	adrp	x24, 0x102604000 <__MergedGlobals.83+0x480>
100809764:     	ldr	x0, [x24, #0xdb8]
100809768:     	cmp	x22, x0
10080976c:     	b.ne	0x100809790 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x428>
100809770:     	ldr	x8, [x0]
100809774:     	subs	x8, x8, #0x1
100809778:     	str	x8, [x0]
10080977c:     	b.ne	0x10080978c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x424>
100809780:     	ldr	x8, [x0, #0x8]
100809784:     	ldr	x8, [x8, #0x30]
100809788:     	blr	x8
10080978c:     	str	xzr, [x24, #0xdb8]
100809790:     	ldr	x8, [sp, #0x90]
100809794:     	ldr	x8, [x8, #0x38]
100809798:     	ldr	x9, [x8, #0x8]
10080979c:     	ldp	x22, x9, [x9, #0x28]
1008097a0:     	str	x9, [x8, #0x8]
1008097a4:     	mov	w8, #-0x1               ; =-1
1008097a8:     	str	w8, [x22, #0x40]
1008097ac:     	ldr	x0, [x22, #0x10]
1008097b0:     	cbz	x0, 0x1008097c8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x460>
1008097b4:     	str	xzr, [x22, #0x10]
1008097b8:     	ldr	x8, [x0]
1008097bc:     	subs	x8, x8, #0x1
1008097c0:     	str	x8, [x0]
1008097c4:     	b.eq	0x100809a20 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x6b8>
1008097c8:     	ldr	x8, [x22]
1008097cc:     	subs	x8, x8, #0x1
1008097d0:     	str	x8, [x22]
1008097d4:     	ldr	x24, [sp, #0x98]
1008097d8:     	b.ne	0x1008097ec <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x484>
1008097dc:     	ldr	x8, [x22, #0x8]
1008097e0:     	ldr	x8, [x8, #0x30]
1008097e4:     	mov	x0, x22
1008097e8:     	blr	x8
1008097ec:     	str	xzr, [x22, #0x88]
1008097f0:     	ldur	q0, [x29, #-0xe0]
1008097f4:     	str	q0, [sp, #0xa0]
1008097f8:     	ldur	x8, [x29, #-0xd0]
1008097fc:     	str	x8, [sp, #0xb0]
100809800:     	stp	xzr, xzr, [x29, #-0xe0]
100809804:     	stur	xzr, [x29, #-0xd0]
100809808:     	cbz	x24, 0x10080982c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x4c4>
10080980c:     	ldr	x8, [x24]
100809810:     	subs	x8, x8, #0x1
100809814:     	str	x8, [x24]
100809818:     	b.ne	0x10080982c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x4c4>
10080981c:     	ldr	x8, [x24, #0x8]
100809820:     	ldr	x8, [x8, #0x30]
100809824:     	mov	x0, x24
100809828:     	blr	x8
10080982c:     	cbz	x25, 0x100809850 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x4e8>
100809830:     	ldr	x8, [x25]
100809834:     	subs	x8, x8, #0x1
100809838:     	str	x8, [x25]
10080983c:     	b.ne	0x100809850 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x4e8>
100809840:     	ldr	x8, [x25, #0x8]
100809844:     	ldr	x8, [x8, #0x30]
100809848:     	mov	x0, x25
10080984c:     	blr	x8
100809850:     	cbz	x26, 0x100809874 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x50c>
100809854:     	ldr	x8, [x26]
100809858:     	subs	x8, x8, #0x1
10080985c:     	str	x8, [x26]
100809860:     	b.ne	0x100809874 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x50c>
100809864:     	ldr	x8, [x26, #0x8]
100809868:     	ldr	x8, [x8, #0x30]
10080986c:     	mov	x0, x26
100809870:     	blr	x8
100809874:     	cbz	x27, 0x100809898 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x530>
100809878:     	ldr	x8, [x27]
10080987c:     	subs	x8, x8, #0x1
100809880:     	str	x8, [x27]
100809884:     	b.ne	0x100809898 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x530>
100809888:     	ldr	x8, [x27, #0x8]
10080988c:     	ldr	x8, [x8, #0x30]
100809890:     	mov	x0, x27
100809894:     	blr	x8
100809898:     	cbz	x23, 0x1008098bc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x554>
10080989c:     	ldr	x8, [x23]
1008098a0:     	subs	x8, x8, #0x1
1008098a4:     	str	x8, [x23]
1008098a8:     	b.ne	0x1008098bc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x554>
1008098ac:     	ldr	x8, [x23, #0x8]
1008098b0:     	ldr	x8, [x8, #0x30]
1008098b4:     	mov	x0, x23
1008098b8:     	blr	x8
1008098bc:     	cbz	x28, 0x1008098e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x578>
1008098c0:     	ldr	x8, [x28]
1008098c4:     	subs	x8, x8, #0x1
1008098c8:     	str	x8, [x28]
1008098cc:     	b.ne	0x1008098e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x578>
1008098d0:     	ldr	x8, [x28, #0x8]
1008098d4:     	ldr	x8, [x8, #0x30]
1008098d8:     	mov	x0, x28
1008098dc:     	blr	x8
1008098e0:     	cbz	x19, 0x100809904 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x59c>
1008098e4:     	ldr	x8, [x19]
1008098e8:     	subs	x8, x8, #0x1
1008098ec:     	str	x8, [x19]
1008098f0:     	b.ne	0x100809904 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x59c>
1008098f4:     	ldr	x8, [x19, #0x8]
1008098f8:     	ldr	x8, [x8, #0x30]
1008098fc:     	mov	x0, x19
100809900:     	blr	x8
100809904:     	mov	x19, x20
100809908:     	cbz	x21, 0x10080992c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x5c4>
10080990c:     	ldr	x8, [x21]
100809910:     	subs	x8, x8, #0x1
100809914:     	str	x8, [x21]
100809918:     	b.ne	0x10080992c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x5c4>
10080991c:     	ldr	x8, [x21, #0x8]
100809920:     	ldr	x8, [x8, #0x30]
100809924:     	mov	x0, x21
100809928:     	blr	x8
10080992c:     	ldr	q0, [sp, #0xa0]
100809930:     	stur	q0, [x29, #-0xe0]
100809934:     	ldr	x8, [sp, #0xb0]
100809938:     	stur	x8, [x29, #-0xd0]
10080993c:     	ldr	x8, [x19]
100809940:     	subs	x8, x8, #0x1
100809944:     	str	x8, [x19]
100809948:     	ldr	x20, [sp, #0x90]
10080994c:     	b.ne	0x100809960 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x5f8>
100809950:     	ldr	x8, [x19, #0x8]
100809954:     	ldr	x8, [x8, #0x30]
100809958:     	mov	x0, x19
10080995c:     	blr	x8
100809960:     	ldur	x8, [x29, #-0xd0]
100809964:     	ldp	x0, x21, [x20, #0x60]
100809968:     	ldr	x19, [x20, #0x70]
10080996c:     	ldur	q0, [x29, #-0xe0]
100809970:     	str	q0, [x20, #0x60]
100809974:     	str	x8, [x20, #0x70]
100809978:     	cbz	x0, 0x100809998 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x630>
10080997c:     	ldr	x8, [x0]
100809980:     	subs	x8, x8, #0x1
100809984:     	str	x8, [x0]
100809988:     	b.ne	0x100809998 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x630>
10080998c:     	ldr	x8, [x0, #0x8]
100809990:     	ldr	x8, [x8, #0x30]
100809994:     	blr	x8
100809998:     	cbz	x21, 0x1008099bc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x654>
10080999c:     	ldr	x8, [x21]
1008099a0:     	subs	x8, x8, #0x1
1008099a4:     	str	x8, [x21]
1008099a8:     	b.ne	0x1008099bc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x654>
1008099ac:     	ldr	x8, [x21, #0x8]
1008099b0:     	ldr	x8, [x8, #0x30]
1008099b4:     	mov	x0, x21
1008099b8:     	blr	x8
1008099bc:     	mov	x21, #0x0               ; =0
1008099c0:     	cbz	x19, 0x1008099e4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x67c>
1008099c4:     	ldr	x8, [x19]
1008099c8:     	subs	x8, x8, #0x1
1008099cc:     	str	x8, [x19]
1008099d0:     	b.ne	0x1008099e4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x67c>
1008099d4:     	ldr	x8, [x19, #0x8]
1008099d8:     	ldr	x8, [x8, #0x30]
1008099dc:     	mov	x0, x19
1008099e0:     	blr	x8
1008099e4:     	ldur	x8, [x29, #-0x60]
1008099e8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008099ec:     	ldr	x9, [x9, #0x10]
1008099f0:     	ldr	x9, [x9]
1008099f4:     	cmp	x9, x8
1008099f8:     	b.ne	0x10080b0b4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1d4c>
1008099fc:     	mov	x0, x21
100809a00:     	add	sp, sp, #0x1f0
100809a04:     	ldp	x29, x30, [sp, #0x50]
100809a08:     	ldp	x20, x19, [sp, #0x40]
100809a0c:     	ldp	x22, x21, [sp, #0x30]
100809a10:     	ldp	x24, x23, [sp, #0x20]
100809a14:     	ldp	x26, x25, [sp, #0x10]
100809a18:     	ldp	x28, x27, [sp], #0x60
100809a1c:     	ret
100809a20:     	ldr	x8, [x0, #0x8]
100809a24:     	ldr	x8, [x8, #0x30]
100809a28:     	blr	x8
100809a2c:     	ldr	x8, [x22]
100809a30:     	subs	x8, x8, #0x1
100809a34:     	str	x8, [x22]
100809a38:     	ldr	x24, [sp, #0x98]
100809a3c:     	b.ne	0x1008097ec <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x484>
100809a40:     	b	0x1008097dc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x474>
100809a44:     	ldr	x8, [x21, #0x8]
100809a48:     	ldr	x8, [x8, #0x30]
100809a4c:     	mov	x0, x21
100809a50:     	blr	x8
100809a54:     	cmp	w24, #0x1
100809a58:     	b.ne	0x100809624 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2bc>
100809a5c:     	mov	x28, #0x0               ; =0
100809a60:     	stp	xzr, xzr, [sp, #0x78]
100809a64:     	mov	x27, #0x0               ; =0
100809a68:     	mov	x26, #0x0               ; =0
100809a6c:     	mov	x25, #0x0               ; =0
100809a70:     	ldr	x23, [sp, #0x98]
100809a74:     	ldr	x8, [x23]
100809a78:     	add	x8, x8, #0x1
100809a7c:     	str	x8, [x23]
100809a80:     	ldr	x8, [x20, #0x38]
100809a84:     	ldr	x9, [x8, #0x8]
100809a88:     	ldp	x21, x9, [x9, #0x28]
100809a8c:     	str	x9, [x8, #0x8]
100809a90:     	mov	w8, #-0x1               ; =-1
100809a94:     	str	w8, [x21, #0x40]
100809a98:     	ldr	x0, [x21, #0x10]
100809a9c:     	cbz	x0, 0x100809ac0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x758>
100809aa0:     	str	xzr, [x21, #0x10]
100809aa4:     	ldr	x8, [x0]
100809aa8:     	subs	x8, x8, #0x1
100809aac:     	str	x8, [x0]
100809ab0:     	b.ne	0x100809ac0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x758>
100809ab4:     	ldr	x8, [x0, #0x8]
100809ab8:     	ldr	x8, [x8, #0x30]
100809abc:     	blr	x8
100809ac0:     	ldr	x8, [x21]
100809ac4:     	subs	x8, x8, #0x1
100809ac8:     	str	x8, [x21]
100809acc:     	b.ne	0x100809ae0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x778>
100809ad0:     	ldr	x8, [x21, #0x8]
100809ad4:     	ldr	x8, [x8, #0x30]
100809ad8:     	mov	x0, x21
100809adc:     	blr	x8
100809ae0:     	mov	x20, #0x0               ; =0
100809ae4:     	str	xzr, [x21, #0x88]
100809ae8:     	mov	x21, x23
100809aec:     	ldr	x8, [x23]
100809af0:     	subs	x8, x8, #0x1
100809af4:     	str	x8, [x23]
100809af8:     	ldr	x0, [sp, #0x80]
100809afc:     	b.ne	0x100809b14 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x7ac>
100809b00:     	ldr	x8, [x23, #0x8]
100809b04:     	ldr	x8, [x8, #0x30]
100809b08:     	mov	x0, x23
100809b0c:     	blr	x8
100809b10:     	ldr	x0, [sp, #0x80]
100809b14:     	cbz	x25, 0x100809b3c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x7d4>
100809b18:     	ldr	x8, [x25]
100809b1c:     	subs	x8, x8, #0x1
100809b20:     	str	x8, [x25]
100809b24:     	b.ne	0x100809b3c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x7d4>
100809b28:     	ldr	x8, [x25, #0x8]
100809b2c:     	ldr	x8, [x8, #0x30]
100809b30:     	mov	x0, x25
100809b34:     	blr	x8
100809b38:     	ldr	x0, [sp, #0x80]
100809b3c:     	ldr	x22, [sp, #0x78]
100809b40:     	cbz	x0, 0x100809b60 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x7f8>
100809b44:     	ldr	x8, [x0]
100809b48:     	subs	x8, x8, #0x1
100809b4c:     	str	x8, [x0]
100809b50:     	b.ne	0x100809b60 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x7f8>
100809b54:     	ldr	x8, [x0, #0x8]
100809b58:     	ldr	x8, [x8, #0x30]
100809b5c:     	blr	x8
100809b60:     	cbz	x26, 0x100809b84 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x81c>
100809b64:     	ldr	x8, [x26]
100809b68:     	subs	x8, x8, #0x1
100809b6c:     	str	x8, [x26]
100809b70:     	b.ne	0x100809b84 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x81c>
100809b74:     	ldr	x8, [x26, #0x8]
100809b78:     	ldr	x8, [x8, #0x30]
100809b7c:     	mov	x0, x26
100809b80:     	blr	x8
100809b84:     	cbz	x27, 0x100809ba8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x840>
100809b88:     	ldr	x8, [x27]
100809b8c:     	subs	x8, x8, #0x1
100809b90:     	str	x8, [x27]
100809b94:     	b.ne	0x100809ba8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x840>
100809b98:     	ldr	x8, [x27, #0x8]
100809b9c:     	ldr	x8, [x8, #0x30]
100809ba0:     	mov	x0, x27
100809ba4:     	blr	x8
100809ba8:     	cbz	x22, 0x100809bcc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x864>
100809bac:     	ldr	x8, [x22]
100809bb0:     	subs	x8, x8, #0x1
100809bb4:     	str	x8, [x22]
100809bb8:     	b.ne	0x100809bcc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x864>
100809bbc:     	ldr	x8, [x22, #0x8]
100809bc0:     	ldr	x8, [x8, #0x30]
100809bc4:     	mov	x0, x22
100809bc8:     	blr	x8
100809bcc:     	cbz	x28, 0x100809bf0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x888>
100809bd0:     	ldr	x8, [x28]
100809bd4:     	subs	x8, x8, #0x1
100809bd8:     	str	x8, [x28]
100809bdc:     	b.ne	0x100809bf0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x888>
100809be0:     	ldr	x8, [x28, #0x8]
100809be4:     	ldr	x8, [x8, #0x30]
100809be8:     	mov	x0, x28
100809bec:     	blr	x8
100809bf0:     	cbz	x20, 0x1008099c4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x65c>
100809bf4:     	ldr	x8, [x20]
100809bf8:     	subs	x8, x8, #0x1
100809bfc:     	str	x8, [x20]
100809c00:     	b.ne	0x1008099c4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x65c>
100809c04:     	ldr	x8, [x20, #0x8]
100809c08:     	ldr	x8, [x8, #0x30]
100809c0c:     	mov	x0, x20
100809c10:     	blr	x8
100809c14:     	b	0x1008099c4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x65c>
100809c18:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100809c1c:     	add	x8, x8, #0xde0
100809c20:     	ldr	x2, [x25, #0xae8]
100809c24:     	ldp	x1, x4, [x8]
100809c28:     	ldr	x5, [x27, #0x10]
100809c2c:     	mov	w8, #0xc                ; =12
100809c30:     	str	w8, [x22, #0x28]
100809c34:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100809c38:     	ldr	x3, [x3, #0x388]
100809c3c:     	mov	x0, x20
100809c40:     	bl	0x102410ab0 <_IMPORT_MODULE5>
100809c44:     	mov	x21, x0
100809c48:     	cbz	x0, 0x100809c98 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x930>
100809c4c:     	ldr	x0, [x21, #0x8]
100809c50:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100809c54:     	ldr	x24, [x24, #0x260]
100809c58:     	adrp	x26, 0x102604000 <__MergedGlobals.83+0x480>
100809c5c:     	cmp	x0, x24
100809c60:     	b.eq	0x100809c74 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x90c>
100809c64:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100809c68:     	ldr	x1, [x1, #0x260]
100809c6c:     	bl	0x102592e14 <dyld_stub_binder+0x102592e14>
100809c70:     	cbz	w0, 0x100809cd0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x968>
100809c74:     	ldr	x2, [x25, #0xae8]
100809c78:     	ldr	x3, [x26, #0xdf0]
100809c7c:     	ldr	x4, [x27, #0x10]
100809c80:     	mov	x0, x20
100809c84:     	mov	x1, x21
100809c88:     	bl	0x10256e2bc <_IMPORT_NAME_OR_MODULE>
100809c8c:     	str	x0, [sp, #0x88]
100809c90:     	cbnz	x0, 0x100809ce8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x980>
100809c94:     	b	0x100809ee8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xb80>
100809c98:     	mov	x28, #0x0               ; =0
100809c9c:     	mov	x23, #0x0               ; =0
100809ca0:     	mov	x27, #0x0               ; =0
100809ca4:     	mov	x26, #0x0               ; =0
100809ca8:     	mov	x9, #0x0                ; =0
100809cac:     	str	xzr, [sp, #0x88]
100809cb0:     	ldr	q0, [x20, #0x60]
100809cb4:     	stur	q0, [x29, #-0xe0]
100809cb8:     	ldr	x8, [x20, #0x70]
100809cbc:     	stur	x8, [x29, #-0xd0]
100809cc0:     	stp	xzr, xzr, [x20, #0x68]
100809cc4:     	str	xzr, [x20, #0x60]
100809cc8:     	mov	w24, #0xc               ; =12
100809ccc:     	b	0x100809664 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2fc>
100809cd0:     	ldr	x2, [x26, #0xdf0]
100809cd4:     	mov	x0, x20
100809cd8:     	mov	x1, x21
100809cdc:     	bl	0x102410b54 <_IMPORT_NAME_FROM_MODULE>
100809ce0:     	str	x0, [sp, #0x88]
100809ce4:     	cbz	x0, 0x100809ee8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xb80>
100809ce8:     	ldr	x0, [x21, #0x8]
100809cec:     	adrp	x26, 0x102604000 <__MergedGlobals.83+0x480>
100809cf0:     	cmp	x0, x24
100809cf4:     	b.eq	0x100809d08 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x9a0>
100809cf8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100809cfc:     	ldr	x1, [x1, #0x260]
100809d00:     	bl	0x102592e14 <dyld_stub_binder+0x102592e14>
100809d04:     	cbz	w0, 0x100809ed4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xb6c>
100809d08:     	ldr	x2, [x25, #0xae8]
100809d0c:     	ldr	x3, [x26, #0xdf8]
100809d10:     	ldr	x4, [x27, #0x10]
100809d14:     	mov	x0, x20
100809d18:     	mov	x1, x21
100809d1c:     	bl	0x10256e2bc <_IMPORT_NAME_OR_MODULE>
100809d20:     	cbz	x0, 0x100809ee8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xb80>
100809d24:     	str	x0, [sp, #0x80]
100809d28:     	ldr	x8, [x21]
100809d2c:     	subs	x8, x8, #0x1
100809d30:     	str	x8, [x21]
100809d34:     	b.ne	0x100809d48 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x9e0>
100809d38:     	ldr	x8, [x21, #0x8]
100809d3c:     	ldr	x8, [x8, #0x30]
100809d40:     	mov	x0, x21
100809d44:     	blr	x8
100809d48:     	mov	w8, #0xe                ; =14
100809d4c:     	str	w8, [x22, #0x28]
100809d50:     	ldr	x2, [x27, #0x118]
100809d54:     	mov	x0, x20
100809d58:     	ldr	x25, [sp, #0x88]
100809d5c:     	mov	x1, x25
100809d60:     	ldr	x23, [sp, #0x98]
100809d64:     	mov	x3, x23
100809d68:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100809d6c:     	cbz	x0, 0x100809f60 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xbf8>
100809d70:     	mov	x8, x0
100809d74:     	ldr	x2, [x27, #0xb0]
100809d78:     	mov	x0, x20
100809d7c:     	str	x8, [sp, #0x70]
100809d80:     	mov	x1, x8
100809d84:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100809d88:     	mov	x21, x0
100809d8c:     	cbz	x0, 0x100809fa4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xc3c>
100809d90:     	mov	w8, #0xe                ; =14
100809d94:     	str	w8, [x22, #0x28]
100809d98:     	mov	x0, x20
100809d9c:     	mov	x1, x21
100809da0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100809da4:     	mov	x26, x0
100809da8:     	ldr	x8, [x21]
100809dac:     	subs	x8, x8, #0x1
100809db0:     	str	x8, [x21]
100809db4:     	b.ne	0x100809dc8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xa60>
100809db8:     	ldr	x8, [x21, #0x8]
100809dbc:     	ldr	x8, [x8, #0x30]
100809dc0:     	mov	x0, x21
100809dc4:     	blr	x8
100809dc8:     	cbz	x26, 0x100809f9c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xc34>
100809dcc:     	ldr	x2, [x27, #0xb8]
100809dd0:     	mov	x0, x20
100809dd4:     	ldr	x1, [sp, #0x70]
100809dd8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100809ddc:     	cbz	x0, 0x100809f9c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xc34>
100809de0:     	str	x0, [sp, #0x68]
100809de4:     	ldr	x8, [x26]
100809de8:     	add	x8, x8, #0x1
100809dec:     	str	x8, [x26]
100809df0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100809df4:     	ldr	x2, [x8, #0xe00]
100809df8:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100809dfc:     	ldr	x3, [x3, #0x380]
100809e00:     	mov	x0, x20
100809e04:     	mov	x1, x26
100809e08:     	bl	0x10240d60c <_BUILTIN_GETATTR>
100809e0c:     	cbz	x0, 0x10080a1b0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xe48>
100809e10:     	mov	x21, x0
100809e14:     	bl	0x10080b610 <_CHECK_IF_TRUE>
100809e18:     	cmn	w0, #0x1
100809e1c:     	b.eq	0x10080a084 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xd1c>
100809e20:     	ldr	x8, [x21]
100809e24:     	subs	x8, x8, #0x1
100809e28:     	str	x8, [x21]
100809e2c:     	b.ne	0x100809e4c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xae4>
100809e30:     	ldr	x8, [x21, #0x8]
100809e34:     	ldr	x8, [x8, #0x30]
100809e38:     	mov	x24, x0
100809e3c:     	mov	x0, x21
100809e40:     	blr	x8
100809e44:     	mov	x0, x24
100809e48:     	ldr	x23, [sp, #0x98]
100809e4c:     	cbz	w0, 0x10080a14c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xde4>
100809e50:     	mov	x27, #0x0               ; =0
100809e54:     	ldr	x8, [x23]
100809e58:     	add	x8, x8, #0x1
100809e5c:     	str	x8, [x23]
100809e60:     	mov	w8, #0xe                ; =14
100809e64:     	str	w8, [x22, #0x28]
100809e68:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100809e6c:     	ldr	x2, [x8, #0xeb0]
100809e70:     	mov	x0, x20
100809e74:     	ldr	x21, [sp, #0x68]
100809e78:     	mov	x1, x21
100809e7c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100809e80:     	cbz	x0, 0x10080a388 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1020>
100809e84:     	ldr	x8, [x0]
100809e88:     	subs	x8, x8, #0x1
100809e8c:     	str	x8, [x0]
100809e90:     	ldr	x9, [sp, #0x70]
100809e94:     	b.eq	0x10080a618 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x12b0>
100809e98:     	ldr	x8, [x9]
100809e9c:     	subs	x8, x8, #0x1
100809ea0:     	str	x8, [x9]
100809ea4:     	b.eq	0x10080a638 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x12d0>
100809ea8:     	ldr	x8, [x26]
100809eac:     	subs	x8, x8, #0x1
100809eb0:     	str	x8, [x26]
100809eb4:     	b.eq	0x10080a658 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x12f0>
100809eb8:     	ldr	x8, [x21]
100809ebc:     	subs	x8, x8, #0x1
100809ec0:     	str	x8, [x21]
100809ec4:     	b.eq	0x10080a678 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1310>
100809ec8:     	mov	x28, #0x0               ; =0
100809ecc:     	str	xzr, [sp, #0x78]
100809ed0:     	b	0x100809a80 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x718>
100809ed4:     	ldr	x2, [x26, #0xdf8]
100809ed8:     	mov	x0, x20
100809edc:     	mov	x1, x21
100809ee0:     	bl	0x102410b54 <_IMPORT_NAME_FROM_MODULE>
100809ee4:     	cbnz	x0, 0x100809d24 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x9bc>
100809ee8:     	ldr	q0, [x20, #0x60]
100809eec:     	stur	q0, [x29, #-0xe0]
100809ef0:     	ldr	x8, [x20, #0x70]
100809ef4:     	stp	xzr, xzr, [x20, #0x68]
100809ef8:     	str	xzr, [x20, #0x60]
100809efc:     	stur	x8, [x29, #-0xb0]
100809f00:     	ldur	q0, [x29, #-0xe0]
100809f04:     	stur	q0, [x29, #-0xc0]
100809f08:     	stp	xzr, xzr, [x29, #-0xd8]
100809f0c:     	stur	xzr, [x29, #-0xe0]
100809f10:     	ldr	x8, [x21]
100809f14:     	subs	x8, x8, #0x1
100809f18:     	str	x8, [x21]
100809f1c:     	b.ne	0x100809f30 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xbc8>
100809f20:     	ldr	x8, [x21, #0x8]
100809f24:     	ldr	x8, [x8, #0x30]
100809f28:     	mov	x0, x21
100809f2c:     	blr	x8
100809f30:     	mov	x21, #0x0               ; =0
100809f34:     	mov	x28, #0x0               ; =0
100809f38:     	mov	x23, #0x0               ; =0
100809f3c:     	mov	x27, #0x0               ; =0
100809f40:     	mov	x26, #0x0               ; =0
100809f44:     	mov	x9, #0x0                ; =0
100809f48:     	ldur	q0, [x29, #-0xc0]
100809f4c:     	stur	q0, [x29, #-0xe0]
100809f50:     	ldur	x8, [x29, #-0xb0]
100809f54:     	stur	x8, [x29, #-0xd0]
100809f58:     	mov	w24, #0xc               ; =12
100809f5c:     	b	0x100809664 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2fc>
100809f60:     	mov	x25, #0x0               ; =0
100809f64:     	mov	x27, #0x0               ; =0
100809f68:     	mov	x23, #0x0               ; =0
100809f6c:     	mov	x28, #0x0               ; =0
100809f70:     	ldr	q0, [x20, #0x60]
100809f74:     	stur	q0, [x29, #-0xe0]
100809f78:     	ldr	x8, [x20, #0x70]
100809f7c:     	stur	x8, [x29, #-0xd0]
100809f80:     	stp	xzr, xzr, [x20, #0x68]
100809f84:     	str	xzr, [x20, #0x60]
100809f88:     	str	x8, [sp, #0xd0]
100809f8c:     	ldur	q0, [x29, #-0xe0]
100809f90:     	str	q0, [sp, #0xc0]
100809f94:     	mov	w24, #0xe               ; =14
100809f98:     	b	0x10080a064 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xcfc>
100809f9c:     	mov	x21, #0x0               ; =0
100809fa0:     	b	0x100809fa8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xc40>
100809fa4:     	mov	x26, #0x0               ; =0
100809fa8:     	mov	x28, #0x0               ; =0
100809fac:     	mov	x23, #0x0               ; =0
100809fb0:     	mov	x27, #0x0               ; =0
100809fb4:     	mov	x25, #0x0               ; =0
100809fb8:     	ldr	q0, [x20, #0x60]
100809fbc:     	stur	q0, [x29, #-0xe0]
100809fc0:     	ldr	x8, [x20, #0x70]
100809fc4:     	stur	x8, [x29, #-0xd0]
100809fc8:     	stp	xzr, xzr, [x20, #0x68]
100809fcc:     	str	xzr, [x20, #0x60]
100809fd0:     	mov	w24, #0xe               ; =14
100809fd4:     	ldr	x10, [sp, #0x70]
100809fd8:     	ldur	q0, [x29, #-0xe0]
100809fdc:     	str	q0, [sp, #0xc0]
100809fe0:     	ldur	x8, [x29, #-0xd0]
100809fe4:     	str	x8, [sp, #0xd0]
100809fe8:     	stp	xzr, xzr, [x29, #-0xd8]
100809fec:     	stur	xzr, [x29, #-0xe0]
100809ff0:     	ldr	x8, [x10]
100809ff4:     	subs	x8, x8, #0x1
100809ff8:     	str	x8, [x10]
100809ffc:     	ldr	x9, [sp, #0x80]
10080a000:     	b.ne	0x10080a018 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xcb0>
10080a004:     	ldr	x8, [x10, #0x8]
10080a008:     	ldr	x8, [x8, #0x30]
10080a00c:     	mov	x0, x10
10080a010:     	blr	x8
10080a014:     	ldr	x9, [sp, #0x80]
10080a018:     	cbz	x26, 0x10080a040 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xcd8>
10080a01c:     	ldr	x8, [x26]
10080a020:     	subs	x8, x8, #0x1
10080a024:     	str	x8, [x26]
10080a028:     	b.ne	0x10080a040 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xcd8>
10080a02c:     	ldr	x8, [x26, #0x8]
10080a030:     	ldr	x8, [x8, #0x30]
10080a034:     	mov	x0, x26
10080a038:     	blr	x8
10080a03c:     	ldr	x9, [sp, #0x80]
10080a040:     	cbz	x21, 0x10080a068 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xd00>
10080a044:     	ldr	x8, [x21]
10080a048:     	subs	x8, x8, #0x1
10080a04c:     	str	x8, [x21]
10080a050:     	b.ne	0x10080a068 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xd00>
10080a054:     	ldr	x8, [x21, #0x8]
10080a058:     	ldr	x8, [x8, #0x30]
10080a05c:     	mov	x0, x21
10080a060:     	blr	x8
10080a064:     	ldr	x9, [sp, #0x80]
10080a068:     	mov	x21, #0x0               ; =0
10080a06c:     	ldr	q0, [sp, #0xc0]
10080a070:     	stur	q0, [x29, #-0xe0]
10080a074:     	ldr	x8, [sp, #0xd0]
10080a078:     	stur	x8, [x29, #-0xd0]
10080a07c:     	mov	x26, x25
10080a080:     	b	0x100809664 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2fc>
10080a084:     	ldr	q0, [x20, #0x60]
10080a088:     	stur	q0, [x29, #-0xe0]
10080a08c:     	ldr	x8, [x20, #0x70]
10080a090:     	stur	x8, [x29, #-0xd0]
10080a094:     	stp	xzr, xzr, [x20, #0x68]
10080a098:     	str	xzr, [x20, #0x60]
10080a09c:     	ldr	x8, [x21]
10080a0a0:     	subs	x8, x8, #0x1
10080a0a4:     	str	x8, [x21]
10080a0a8:     	b.ne	0x10080a0bc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xd54>
10080a0ac:     	ldr	x8, [x21, #0x8]
10080a0b0:     	ldr	x8, [x8, #0x30]
10080a0b4:     	mov	x0, x21
10080a0b8:     	blr	x8
10080a0bc:     	mov	x28, #0x0               ; =0
10080a0c0:     	mov	x23, #0x0               ; =0
10080a0c4:     	mov	x27, #0x0               ; =0
10080a0c8:     	b	0x10080a1d4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xe6c>
10080a0cc:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080a0d0:     	ldr	x1, [x8, #0xdc8]
10080a0d4:     	bl	0x10080911c <_GET_STRING_DICT_VALUE>
10080a0d8:     	mov	x1, x0
10080a0dc:     	b	0x10080a108 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xda0>
10080a0e0:     	adrp	x24, 0x102604000 <__MergedGlobals.83+0x480>
10080a0e4:     	add	x24, x24, #0xdc0
10080a0e8:     	ldr	x1, [x24, #0x8]
10080a0ec:     	ldr	x2, [x1, #0x18]
10080a0f0:     	mov	x0, x21
10080a0f4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10080a0f8:     	str	x0, [x24]
10080a0fc:     	tbnz	x0, #0x3f, 0x10080a10c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xda4>
10080a100:     	add	x8, x23, x0, lsl #4
10080a104:     	ldr	x1, [x8, #0x8]
10080a108:     	cbnz	x1, 0x100809530 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1c8>
10080a10c:     	sub	x1, x29, #0xe0
10080a110:     	sub	x2, x29, #0xc0
10080a114:     	mov	x0, x20
10080a118:     	bl	0x10249f5f8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference.cold.1>
10080a11c:     	tbz	w0, #0x0, 0x10080a144 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xddc>
10080a120:     	str	xzr, [sp, #0x98]
10080a124:     	mov	x21, #0x0               ; =0
10080a128:     	mov	x28, #0x0               ; =0
10080a12c:     	mov	x23, #0x0               ; =0
10080a130:     	mov	x27, #0x0               ; =0
10080a134:     	mov	x26, #0x0               ; =0
10080a138:     	mov	x9, #0x0                ; =0
10080a13c:     	str	xzr, [sp, #0x88]
10080a140:     	b	0x1008095dc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x274>
10080a144:     	ldur	x1, [x29, #-0xc0]
10080a148:     	b	0x100809530 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1c8>
10080a14c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080a150:     	ldr	x2, [x8, #0xe08]
10080a154:     	mov	x0, x20
10080a158:     	mov	x1, x26
10080a15c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080a160:     	cbz	x0, 0x10080a1b0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xe48>
10080a164:     	mov	x21, x0
10080a168:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080a16c:     	ldr	x0, [x8, #0xe10]
10080a170:     	mov	x1, x21
10080a174:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
10080a178:     	ldr	x8, [x21]
10080a17c:     	subs	x8, x8, #0x1
10080a180:     	str	x8, [x21]
10080a184:     	b.ne	0x10080a1a4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xe3c>
10080a188:     	ldr	x8, [x21, #0x8]
10080a18c:     	ldr	x8, [x8, #0x30]
10080a190:     	mov	x24, x0
10080a194:     	mov	x0, x21
10080a198:     	blr	x8
10080a19c:     	mov	x0, x24
10080a1a0:     	ldr	x23, [sp, #0x98]
10080a1a4:     	cbz	w0, 0x100809e50 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xae8>
10080a1a8:     	cmn	w0, #0x1
10080a1ac:     	b.ne	0x10080a73c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x13d4>
10080a1b0:     	mov	x28, #0x0               ; =0
10080a1b4:     	mov	x23, #0x0               ; =0
10080a1b8:     	mov	x27, #0x0               ; =0
10080a1bc:     	ldr	q0, [x20, #0x60]
10080a1c0:     	stur	q0, [x29, #-0xe0]
10080a1c4:     	ldr	x8, [x20, #0x70]
10080a1c8:     	stur	x8, [x29, #-0xd0]
10080a1cc:     	stp	xzr, xzr, [x20, #0x68]
10080a1d0:     	str	xzr, [x20, #0x60]
10080a1d4:     	mov	w1, #0xf                ; =15
10080a1d8:     	ldur	q0, [x29, #-0xe0]
10080a1dc:     	str	q0, [sp, #0x100]
10080a1e0:     	ldur	x8, [x29, #-0xd0]
10080a1e4:     	str	x8, [sp, #0x110]
10080a1e8:     	stp	xzr, xzr, [x29, #-0xd8]
10080a1ec:     	stur	xzr, [x29, #-0xe0]
10080a1f0:     	ldr	x25, [x20, #0x140]
10080a1f4:     	cbz	x25, 0x10080a204 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xe9c>
10080a1f8:     	ldr	x8, [x25]
10080a1fc:     	add	x8, x8, #0x1
10080a200:     	str	x8, [x25]
10080a204:     	ldr	x21, [sp, #0x110]
10080a208:     	str	x25, [sp, #0x78]
10080a20c:     	cbz	x21, 0x10080a230 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xec8>
10080a210:     	cbz	w1, 0x10080a26c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xf04>
10080a214:     	mov	x0, x22
10080a218:     	bl	0x102443930 <_MAKE_TRACEBACK>
10080a21c:     	str	x21, [x0, #0x10]
10080a220:     	ldr	x8, [x21]
10080a224:     	add	x8, x8, #0x1
10080a228:     	str	x8, [x21]
10080a22c:     	b	0x10080a238 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xed0>
10080a230:     	mov	x0, x22
10080a234:     	bl	0x102443930 <_MAKE_TRACEBACK>
10080a238:     	ldr	x8, [sp, #0x110]
10080a23c:     	cbz	x8, 0x10080a268 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xf00>
10080a240:     	ldr	x9, [x8]
10080a244:     	subs	x9, x9, #0x1
10080a248:     	str	x9, [x8]
10080a24c:     	b.ne	0x10080a268 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xf00>
10080a250:     	ldr	x9, [x8, #0x8]
10080a254:     	ldr	x9, [x9, #0x30]
10080a258:     	mov	x21, x0
10080a25c:     	mov	x0, x8
10080a260:     	blr	x9
10080a264:     	mov	x0, x21
10080a268:     	str	x0, [sp, #0x110]
10080a26c:     	add	x1, sp, #0x100
10080a270:     	mov	x0, x20
10080a274:     	bl	0x10080b964 <_PUBLISH_CURRENT_EXCEPTION>
10080a278:     	ldr	x8, [x20, #0x140]
10080a27c:     	ldr	x1, [x8, #0x8]
10080a280:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080a284:     	ldr	x8, [x8, #0xc0]
10080a288:     	ldr	x2, [x8]
10080a28c:     	mov	x0, x20
10080a290:     	bl	0x10080baa4 <_EXCEPTION_MATCH_BOOL>
10080a294:     	mov	x25, x0
10080a298:     	cbz	w0, 0x10080a33c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xfd4>
10080a29c:     	ldr	x8, [x20, #0x140]
10080a2a0:     	ldr	x9, [x8, #0x8]
10080a2a4:     	ldr	x10, [x8, #0x28]
10080a2a8:     	cmp	x10, #0x0
10080a2ac:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080a2b0:     	ldr	x11, [x11, #0x388]
10080a2b4:     	csel	x10, x11, x10, eq
10080a2b8:     	mov	w11, #0xe               ; =14
10080a2bc:     	str	w11, [x22, #0x28]
10080a2c0:     	stp	x9, x8, [x29, #-0xa0]
10080a2c4:     	stur	x10, [x29, #-0x90]
10080a2c8:     	sub	x2, x29, #0xa0
10080a2cc:     	mov	x0, x20
10080a2d0:     	ldr	x21, [sp, #0x68]
10080a2d4:     	mov	x1, x21
10080a2d8:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10080a2dc:     	cbz	x0, 0x10080a364 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xffc>
10080a2e0:     	mov	x24, x0
10080a2e4:     	bl	0x10080b610 <_CHECK_IF_TRUE>
10080a2e8:     	mov	x21, x0
10080a2ec:     	ldr	x8, [x24]
10080a2f0:     	subs	x8, x8, #0x1
10080a2f4:     	str	x8, [x24]
10080a2f8:     	b.ne	0x10080a30c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xfa4>
10080a2fc:     	ldr	x8, [x24, #0x8]
10080a300:     	ldr	x8, [x8, #0x30]
10080a304:     	mov	x0, x24
10080a308:     	blr	x8
10080a30c:     	cbz	w21, 0x10080a3ac <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1044>
10080a310:     	cmn	w21, #0x1
10080a314:     	b.ne	0x10080a4a4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x113c>
10080a318:     	ldr	q0, [x20, #0x60]
10080a31c:     	stur	q0, [x29, #-0xe0]
10080a320:     	ldr	x8, [x20, #0x70]
10080a324:     	stur	x8, [x29, #-0xd0]
10080a328:     	stp	xzr, xzr, [x20, #0x68]
10080a32c:     	str	xzr, [x20, #0x60]
10080a330:     	mov	w24, #0xe               ; =14
10080a334:     	ldp	x21, x10, [sp, #0x68]
10080a338:     	b	0x10080a3e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1078>
10080a33c:     	sub	x1, x29, #0xe0
10080a340:     	mov	x0, x20
10080a344:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10080a348:     	ldr	x21, [sp, #0x68]
10080a34c:     	tbz	w0, #0x0, 0x10080b0c4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1d5c>
10080a350:     	mov	w24, #0x0               ; =0
10080a354:     	ldr	x10, [sp, #0x70]
10080a358:     	ldur	x8, [x29, #-0xd0]
10080a35c:     	cbnz	x8, 0x10080a3cc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1064>
10080a360:     	b	0x10080a3e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1078>
10080a364:     	ldr	q0, [x20, #0x60]
10080a368:     	stur	q0, [x29, #-0xe0]
10080a36c:     	ldr	x8, [x20, #0x70]
10080a370:     	stur	x8, [x29, #-0xd0]
10080a374:     	stp	xzr, xzr, [x20, #0x68]
10080a378:     	str	xzr, [x20, #0x60]
10080a37c:     	mov	w24, #0xe               ; =14
10080a380:     	ldr	x10, [sp, #0x70]
10080a384:     	b	0x10080a3e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1078>
10080a388:     	mov	x28, #0x0               ; =0
10080a38c:     	mov	x23, #0x0               ; =0
10080a390:     	ldr	q0, [x20, #0x60]
10080a394:     	stur	q0, [x29, #-0xe0]
10080a398:     	ldr	x8, [x20, #0x70]
10080a39c:     	stur	x8, [x29, #-0xd0]
10080a3a0:     	stp	xzr, xzr, [x20, #0x68]
10080a3a4:     	str	xzr, [x20, #0x60]
10080a3a8:     	b	0x10080a60c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x12a4>
10080a3ac:     	sub	x1, x29, #0xe0
10080a3b0:     	mov	x0, x20
10080a3b4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10080a3b8:     	tbz	w0, #0x0, 0x10080b114 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1dac>
10080a3bc:     	mov	w24, #0x0               ; =0
10080a3c0:     	ldp	x21, x10, [sp, #0x68]
10080a3c4:     	ldur	x8, [x29, #-0xd0]
10080a3c8:     	cbz	x8, 0x10080a3e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1078>
10080a3cc:     	ldr	x9, [x8, #0x18]
10080a3d0:     	cmp	x9, x22
10080a3d4:     	b.ne	0x10080a3e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1078>
10080a3d8:     	ldr	w8, [x8, #0x24]
10080a3dc:     	str	w8, [x22, #0x28]
10080a3e0:     	ldur	q0, [x29, #-0xe0]
10080a3e4:     	stur	q0, [x29, #-0xa0]
10080a3e8:     	ldur	x8, [x29, #-0xd0]
10080a3ec:     	stur	x8, [x29, #-0x90]
10080a3f0:     	stp	xzr, xzr, [x29, #-0xd8]
10080a3f4:     	stur	xzr, [x29, #-0xe0]
10080a3f8:     	ldr	x0, [x20, #0x140]
10080a3fc:     	ldr	x8, [sp, #0x78]
10080a400:     	str	x8, [x20, #0x140]
10080a404:     	cbz	x0, 0x10080a428 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x10c0>
10080a408:     	ldr	x8, [x0]
10080a40c:     	subs	x8, x8, #0x1
10080a410:     	str	x8, [x0]
10080a414:     	b.ne	0x10080a428 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x10c0>
10080a418:     	ldr	x8, [x0, #0x8]
10080a41c:     	ldr	x8, [x8, #0x30]
10080a420:     	blr	x8
10080a424:     	ldr	x10, [sp, #0x70]
10080a428:     	ldur	q0, [x29, #-0xa0]
10080a42c:     	str	q0, [sp, #0xe0]
10080a430:     	ldur	x8, [x29, #-0x90]
10080a434:     	str	x8, [sp, #0xf0]
10080a438:     	stp	xzr, xzr, [x29, #-0xd8]
10080a43c:     	stur	xzr, [x29, #-0xe0]
10080a440:     	cbz	w25, 0x10080a45c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x10f4>
10080a444:     	ldur	q0, [x29, #-0xa0]
10080a448:     	stur	q0, [x29, #-0xe0]
10080a44c:     	ldur	x8, [x29, #-0x90]
10080a450:     	stur	x8, [x29, #-0xd0]
10080a454:     	mov	x25, x26
10080a458:     	b	0x100809fd8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xc70>
10080a45c:     	mov	w8, #0xe                ; =14
10080a460:     	str	w8, [x22, #0x28]
10080a464:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080a468:     	ldr	x2, [x8, #0xeb0]
10080a46c:     	mov	x0, x20
10080a470:     	mov	x1, x21
10080a474:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10080a478:     	cbz	x0, 0x10080a5ec <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1284>
10080a47c:     	ldr	x8, [x0]
10080a480:     	subs	x8, x8, #0x1
10080a484:     	str	x8, [x0]
10080a488:     	ldr	x10, [sp, #0x70]
10080a48c:     	b.ne	0x10080a444 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x10dc>
10080a490:     	ldr	x8, [x0, #0x8]
10080a494:     	ldr	x8, [x8, #0x30]
10080a498:     	blr	x8
10080a49c:     	ldr	x10, [sp, #0x70]
10080a4a0:     	b	0x10080a444 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x10dc>
10080a4a4:     	ldr	x0, [x20, #0x140]
10080a4a8:     	ldp	x9, x8, [sp, #0x70]
10080a4ac:     	str	x8, [x20, #0x140]
10080a4b0:     	ldr	x21, [sp, #0x68]
10080a4b4:     	cbz	x0, 0x10080a4d8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1170>
10080a4b8:     	ldr	x8, [x0]
10080a4bc:     	subs	x8, x8, #0x1
10080a4c0:     	str	x8, [x0]
10080a4c4:     	b.ne	0x10080a4d8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1170>
10080a4c8:     	ldr	x8, [x0, #0x8]
10080a4cc:     	ldr	x8, [x8, #0x30]
10080a4d0:     	blr	x8
10080a4d4:     	ldr	x9, [sp, #0x70]
10080a4d8:     	ldr	x8, [x9]
10080a4dc:     	subs	x8, x8, #0x1
10080a4e0:     	str	x8, [x9]
10080a4e4:     	b.eq	0x10080a68c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1324>
10080a4e8:     	ldr	x8, [x26]
10080a4ec:     	subs	x8, x8, #0x1
10080a4f0:     	str	x8, [x26]
10080a4f4:     	b.eq	0x10080a6ac <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1344>
10080a4f8:     	ldr	x8, [x21]
10080a4fc:     	subs	x8, x8, #0x1
10080a500:     	str	x8, [x21]
10080a504:     	b.eq	0x10080a6cc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1364>
10080a508:     	cbz	x28, 0x10080a6e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1378>
10080a50c:     	mov	x0, x20
10080a510:     	mov	x1, x28
10080a514:     	bl	0x10256fa2c <_BUILTIN_LEN>
10080a518:     	mov	x21, x0
10080a51c:     	cbz	x0, 0x10080a854 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x14ec>
10080a520:     	str	x23, [sp, #0x78]
10080a524:     	mov	w8, #0x1c               ; =28
10080a528:     	str	w8, [x22, #0x28]
10080a52c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10080a530:     	add	x8, x8, #0xf78
10080a534:     	ldr	x2, [x8, #0x220]
10080a538:     	mov	x0, x20
10080a53c:     	ldr	x1, [sp, #0x98]
10080a540:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10080a544:     	cbz	x0, 0x10080a878 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1510>
10080a548:     	mov	x24, x0
10080a54c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080a550:     	ldr	x2, [x8, #0xdd0]
10080a554:     	mov	x0, x20
10080a558:     	mov	x1, x24
10080a55c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080a560:     	mov	x20, x0
10080a564:     	ldr	x8, [x24]
10080a568:     	subs	x8, x8, #0x1
10080a56c:     	str	x8, [x24]
10080a570:     	b.ne	0x10080a584 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x121c>
10080a574:     	ldr	x8, [x24, #0x8]
10080a578:     	ldr	x8, [x8, #0x30]
10080a57c:     	mov	x0, x24
10080a580:     	blr	x8
10080a584:     	cbz	x20, 0x10080a8c0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1558>
10080a588:     	mov	x0, x21
10080a58c:     	mov	x1, x20
10080a590:     	bl	0x102586204 <_RICH_COMPARE_GE_NBOOL_LONG_OBJECT>
10080a594:     	mov	x23, x0
10080a598:     	ldr	x8, [x21]
10080a59c:     	subs	x8, x8, #0x1
10080a5a0:     	str	x8, [x21]
10080a5a4:     	b.eq	0x10080a90c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x15a4>
10080a5a8:     	ldr	x8, [x20]
10080a5ac:     	subs	x8, x8, #0x1
10080a5b0:     	str	x8, [x20]
10080a5b4:     	b.eq	0x10080a92c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x15c4>
10080a5b8:     	cmp	w23, #0x1
10080a5bc:     	b.eq	0x10080a944 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x15dc>
10080a5c0:     	cmn	w23, #0x1
10080a5c4:     	b.ne	0x10080a95c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x15f4>
10080a5c8:     	mov	x21, #0x0               ; =0
10080a5cc:     	ldr	x9, [sp, #0x90]
10080a5d0:     	ldr	q0, [x9, #0x60]
10080a5d4:     	stur	q0, [x29, #-0xe0]
10080a5d8:     	ldr	x8, [x9, #0x70]
10080a5dc:     	stur	x8, [x29, #-0xd0]
10080a5e0:     	stp	xzr, xzr, [x9, #0x68]
10080a5e4:     	str	xzr, [x9, #0x60]
10080a5e8:     	b	0x10080a900 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1598>
10080a5ec:     	ldr	q0, [x20, #0x60]
10080a5f0:     	stur	q0, [x29, #-0xe0]
10080a5f4:     	ldr	x8, [x20, #0x70]
10080a5f8:     	stur	x8, [x29, #-0xd0]
10080a5fc:     	stp	xzr, xzr, [x20, #0x68]
10080a600:     	str	xzr, [x20, #0x60]
10080a604:     	add	x0, sp, #0xe0
10080a608:     	bl	0x10080bbd8 <_RELEASE_ERROR_OCCURRED_STATE>
10080a60c:     	mov	w24, #0xe               ; =14
10080a610:     	mov	x25, x26
10080a614:     	b	0x100809fd4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xc6c>
10080a618:     	ldr	x8, [x0, #0x8]
10080a61c:     	ldr	x8, [x8, #0x30]
10080a620:     	blr	x8
10080a624:     	ldr	x9, [sp, #0x70]
10080a628:     	ldr	x8, [x9]
10080a62c:     	subs	x8, x8, #0x1
10080a630:     	str	x8, [x9]
10080a634:     	b.ne	0x100809ea8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xb40>
10080a638:     	ldr	x8, [x9, #0x8]
10080a63c:     	ldr	x8, [x8, #0x30]
10080a640:     	mov	x0, x9
10080a644:     	blr	x8
10080a648:     	ldr	x8, [x26]
10080a64c:     	subs	x8, x8, #0x1
10080a650:     	str	x8, [x26]
10080a654:     	b.ne	0x100809eb8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xb50>
10080a658:     	ldr	x8, [x26, #0x8]
10080a65c:     	ldr	x8, [x8, #0x30]
10080a660:     	mov	x0, x26
10080a664:     	blr	x8
10080a668:     	ldr	x8, [x21]
10080a66c:     	subs	x8, x8, #0x1
10080a670:     	str	x8, [x21]
10080a674:     	b.ne	0x100809ec8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xb60>
10080a678:     	ldr	x8, [x21, #0x8]
10080a67c:     	ldr	x8, [x8, #0x30]
10080a680:     	mov	x0, x21
10080a684:     	blr	x8
10080a688:     	b	0x100809ec8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xb60>
10080a68c:     	ldr	x8, [x9, #0x8]
10080a690:     	ldr	x8, [x8, #0x30]
10080a694:     	mov	x0, x9
10080a698:     	blr	x8
10080a69c:     	ldr	x8, [x26]
10080a6a0:     	subs	x8, x8, #0x1
10080a6a4:     	str	x8, [x26]
10080a6a8:     	b.ne	0x10080a4f8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1190>
10080a6ac:     	ldr	x8, [x26, #0x8]
10080a6b0:     	ldr	x8, [x8, #0x30]
10080a6b4:     	mov	x0, x26
10080a6b8:     	blr	x8
10080a6bc:     	ldr	x8, [x21]
10080a6c0:     	subs	x8, x8, #0x1
10080a6c4:     	str	x8, [x21]
10080a6c8:     	b.ne	0x10080a508 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x11a0>
10080a6cc:     	ldr	x8, [x21, #0x8]
10080a6d0:     	ldr	x8, [x8, #0x30]
10080a6d4:     	mov	x0, x21
10080a6d8:     	blr	x8
10080a6dc:     	cbnz	x28, 0x10080a50c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x11a4>
10080a6e0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080a6e4:     	ldr	x2, [x8, #0xeb8]
10080a6e8:     	sub	x1, x29, #0xe0
10080a6ec:     	mov	x0, x20
10080a6f0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10080a6f4:     	ldur	x8, [x29, #-0xe0]
10080a6f8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080a6fc:     	ldr	x9, [x9, #0x388]
10080a700:     	cmp	x8, x9
10080a704:     	b.eq	0x10080a724 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x13bc>
10080a708:     	cbz	x8, 0x10080a724 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x13bc>
10080a70c:     	sub	x8, x29, #0xe0
10080a710:     	sub	x1, x29, #0xe0
10080a714:     	orr	x2, x8, #0x8
10080a718:     	add	x3, x8, #0x10
10080a71c:     	mov	x0, x20
10080a720:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10080a724:     	ldur	x1, [x29, #-0xd8]
10080a728:     	ldr	x0, [x20, #0x140]
10080a72c:     	bl	0x10080bc70 <_CHAIN_EXCEPTION>
10080a730:     	mov	x21, #0x0               ; =0
10080a734:     	mov	x28, #0x0               ; =0
10080a738:     	b	0x10080a86c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1504>
10080a73c:     	mov	w8, #0x11               ; =17
10080a740:     	str	w8, [x22, #0x28]
10080a744:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080a748:     	ldr	x2, [x8, #0xe18]
10080a74c:     	mov	x0, x20
10080a750:     	ldr	x1, [sp, #0x80]
10080a754:     	mov	x3, x26
10080a758:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10080a75c:     	cbz	x0, 0x10080a894 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x152c>
10080a760:     	mov	x1, x0
10080a764:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080a768:     	add	x8, x8, #0xe20
10080a76c:     	ldr	x24, [x8]
10080a770:     	mov	w9, #0x13               ; =19
10080a774:     	str	w9, [x22, #0x28]
10080a778:     	ldr	x2, [x8, #0x8]
10080a77c:     	mov	x0, x20
10080a780:     	mov	x27, x1
10080a784:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10080a788:     	cbz	x0, 0x10080a828 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x14c0>
10080a78c:     	mov	x21, x0
10080a790:     	mov	x1, x24
10080a794:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10080a798:     	mov	x24, x0
10080a79c:     	ldr	x8, [x21]
10080a7a0:     	subs	x8, x8, #0x1
10080a7a4:     	str	x8, [x21]
10080a7a8:     	b.ne	0x10080a7bc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1454>
10080a7ac:     	ldr	x8, [x21, #0x8]
10080a7b0:     	ldr	x8, [x8, #0x30]
10080a7b4:     	mov	x0, x21
10080a7b8:     	blr	x8
10080a7bc:     	cmp	w24, #0x1
10080a7c0:     	b.eq	0x10080aa74 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x170c>
10080a7c4:     	cmn	w24, #0x1
10080a7c8:     	b.eq	0x10080a828 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x14c0>
10080a7cc:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080a7d0:     	add	x8, x8, #0xe30
10080a7d4:     	ldp	x24, x2, [x8]
10080a7d8:     	ldr	x0, [sp, #0x90]
10080a7dc:     	mov	x1, x27
10080a7e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080a7e4:     	cbz	x0, 0x10080a828 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x14c0>
10080a7e8:     	mov	x21, x0
10080a7ec:     	mov	x1, x24
10080a7f0:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10080a7f4:     	mov	x24, x0
10080a7f8:     	ldr	x8, [x21]
10080a7fc:     	subs	x8, x8, #0x1
10080a800:     	str	x8, [x21]
10080a804:     	b.ne	0x10080a818 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x14b0>
10080a808:     	ldr	x8, [x21, #0x8]
10080a80c:     	ldr	x8, [x8, #0x30]
10080a810:     	mov	x0, x21
10080a814:     	blr	x8
10080a818:     	cmp	w24, #0x1
10080a81c:     	b.eq	0x10080aa74 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x170c>
10080a820:     	cmn	w24, #0x1
10080a824:     	b.ne	0x10080ac4c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x18e4>
10080a828:     	mov	x28, #0x0               ; =0
10080a82c:     	mov	x23, #0x0               ; =0
10080a830:     	ldr	x20, [sp, #0x90]
10080a834:     	ldr	q0, [x20, #0x60]
10080a838:     	stur	q0, [x29, #-0xe0]
10080a83c:     	ldr	x8, [x20, #0x70]
10080a840:     	stur	x8, [x29, #-0xd0]
10080a844:     	stp	xzr, xzr, [x20, #0x68]
10080a848:     	str	xzr, [x20, #0x60]
10080a84c:     	mov	w1, #0x13               ; =19
10080a850:     	b	0x10080a1d8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xe70>
10080a854:     	ldr	q0, [x20, #0x60]
10080a858:     	stur	q0, [x29, #-0xe0]
10080a85c:     	ldr	x8, [x20, #0x70]
10080a860:     	stur	x8, [x29, #-0xd0]
10080a864:     	stp	xzr, xzr, [x20, #0x68]
10080a868:     	str	xzr, [x20, #0x60]
10080a86c:     	mov	w24, #0x1c              ; =28
10080a870:     	ldr	x9, [sp, #0x80]
10080a874:     	b	0x100809664 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2fc>
10080a878:     	ldr	q0, [x20, #0x60]
10080a87c:     	stur	q0, [x29, #-0xe0]
10080a880:     	ldr	x8, [x20, #0x70]
10080a884:     	stur	x8, [x29, #-0xd0]
10080a888:     	stp	xzr, xzr, [x20, #0x68]
10080a88c:     	str	xzr, [x20, #0x60]
10080a890:     	b	0x10080a8dc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1574>
10080a894:     	mov	x28, #0x0               ; =0
10080a898:     	mov	x23, #0x0               ; =0
10080a89c:     	mov	x27, #0x0               ; =0
10080a8a0:     	ldr	q0, [x20, #0x60]
10080a8a4:     	stur	q0, [x29, #-0xe0]
10080a8a8:     	ldr	x8, [x20, #0x70]
10080a8ac:     	stur	x8, [x29, #-0xd0]
10080a8b0:     	stp	xzr, xzr, [x20, #0x68]
10080a8b4:     	str	xzr, [x20, #0x60]
10080a8b8:     	mov	w1, #0x11               ; =17
10080a8bc:     	b	0x10080a1d8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xe70>
10080a8c0:     	ldr	x9, [sp, #0x90]
10080a8c4:     	ldr	q0, [x9, #0x60]
10080a8c8:     	stur	q0, [x29, #-0xe0]
10080a8cc:     	ldr	x8, [x9, #0x70]
10080a8d0:     	stur	x8, [x29, #-0xd0]
10080a8d4:     	stp	xzr, xzr, [x9, #0x68]
10080a8d8:     	str	xzr, [x9, #0x60]
10080a8dc:     	ldr	x8, [x21]
10080a8e0:     	subs	x8, x8, #0x1
10080a8e4:     	str	x8, [x21]
10080a8e8:     	b.ne	0x10080a8fc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1594>
10080a8ec:     	ldr	x8, [x21, #0x8]
10080a8f0:     	ldr	x8, [x8, #0x30]
10080a8f4:     	mov	x0, x21
10080a8f8:     	blr	x8
10080a8fc:     	mov	x21, #0x0               ; =0
10080a900:     	mov	w24, #0x1c              ; =28
10080a904:     	ldp	x23, x9, [sp, #0x78]
10080a908:     	b	0x100809664 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2fc>
10080a90c:     	ldr	x8, [x21, #0x8]
10080a910:     	ldr	x8, [x8, #0x30]
10080a914:     	mov	x0, x21
10080a918:     	blr	x8
10080a91c:     	ldr	x8, [x20]
10080a920:     	subs	x8, x8, #0x1
10080a924:     	str	x8, [x20]
10080a928:     	b.ne	0x10080a5b8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1250>
10080a92c:     	ldr	x8, [x20, #0x8]
10080a930:     	ldr	x8, [x8, #0x30]
10080a934:     	mov	x0, x20
10080a938:     	blr	x8
10080a93c:     	cmp	w23, #0x1
10080a940:     	b.ne	0x10080a5c0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1258>
10080a944:     	ldp	x20, x23, [sp, #0x90]
10080a948:     	ldr	x8, [x23]
10080a94c:     	add	x8, x8, #0x1
10080a950:     	str	x8, [x23]
10080a954:     	ldr	x25, [sp, #0x88]
10080a958:     	b	0x100809a80 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x718>
10080a95c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080a960:     	ldr	x2, [x8, #0xec0]
10080a964:     	ldp	x0, x1, [sp, #0x90]
10080a968:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080a96c:     	cbz	x0, 0x10080ac24 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x18bc>
10080a970:     	mov	x24, x0
10080a974:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080a978:     	ldr	x2, [x8, #0xec8]
10080a97c:     	ldp	x0, x1, [sp, #0x90]
10080a980:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080a984:     	cbz	x0, 0x10080abdc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1874>
10080a988:     	mov	x21, x0
10080a98c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10080a990:     	add	x8, x8, #0xf78
10080a994:     	ldr	x2, [x8, #0x48]
10080a998:     	ldr	x0, [sp, #0x90]
10080a99c:     	mov	x1, x21
10080a9a0:     	bl	0x10241882c <_BUILTIN_FORMAT>
10080a9a4:     	mov	x20, x0
10080a9a8:     	ldr	x8, [x21]
10080a9ac:     	subs	x8, x8, #0x1
10080a9b0:     	str	x8, [x21]
10080a9b4:     	b.ne	0x10080a9c8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1660>
10080a9b8:     	ldr	x8, [x21, #0x8]
10080a9bc:     	ldr	x8, [x8, #0x30]
10080a9c0:     	mov	x0, x21
10080a9c4:     	blr	x8
10080a9c8:     	cbz	x20, 0x10080abdc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1874>
10080a9cc:     	ldr	x0, [sp, #0x90]
10080a9d0:     	mov	w1, #0x2                ; =2
10080a9d4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10080a9d8:     	mov	x21, x0
10080a9dc:     	str	x20, [x0, #0x18]
10080a9e0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080a9e4:     	ldr	x8, [x8, #0xed0]
10080a9e8:     	ldr	x9, [x8]
10080a9ec:     	add	x9, x9, #0x1
10080a9f0:     	str	x9, [x8]
10080a9f4:     	str	x8, [x0, #0x20]
10080a9f8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10080a9fc:     	add	x8, x8, #0xf78
10080aa00:     	ldr	x0, [x8, #0x48]
10080aa04:     	mov	x1, x21
10080aa08:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
10080aa0c:     	mov	x20, x0
10080aa10:     	ldr	x8, [x21]
10080aa14:     	subs	x8, x8, #0x1
10080aa18:     	str	x8, [x21]
10080aa1c:     	b.ne	0x10080aa30 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x16c8>
10080aa20:     	ldr	x8, [x21, #0x8]
10080aa24:     	ldr	x8, [x8, #0x30]
10080aa28:     	mov	x0, x21
10080aa2c:     	blr	x8
10080aa30:     	mov	w8, #0x1e               ; =30
10080aa34:     	str	w8, [x22, #0x28]
10080aa38:     	ldr	x0, [sp, #0x90]
10080aa3c:     	mov	x1, x24
10080aa40:     	mov	x2, x20
10080aa44:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10080aa48:     	mov	x21, x0
10080aa4c:     	ldr	x8, [x24]
10080aa50:     	subs	x8, x8, #0x1
10080aa54:     	str	x8, [x24]
10080aa58:     	b.eq	0x10080af3c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1bd4>
10080aa5c:     	ldr	x8, [x20]
10080aa60:     	subs	x8, x8, #0x1
10080aa64:     	str	x8, [x20]
10080aa68:     	b.eq	0x10080af5c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1bf4>
10080aa6c:     	cbnz	x21, 0x10080af70 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1c08>
10080aa70:     	b	0x10080ac28 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x18c0>
10080aa74:     	mov	w21, #0x14              ; =20
10080aa78:     	str	w21, [x22, #0x28]
10080aa7c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080aa80:     	add	x8, x8, #0xe40
10080aa84:     	ldp	x2, x8, [x8]
10080aa88:     	ldr	x3, [x8, #0x18]
10080aa8c:     	ldr	x0, [sp, #0x90]
10080aa90:     	mov	x1, x27
10080aa94:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10080aa98:     	cbz	x0, 0x10080abb0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1848>
10080aa9c:     	mov	x24, x0
10080aaa0:     	str	w21, [x22, #0x28]
10080aaa4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080aaa8:     	add	x8, x8, #0xe50
10080aaac:     	ldp	x2, x8, [x8]
10080aab0:     	ldr	x3, [x8, #0x18]
10080aab4:     	ldr	x0, [sp, #0x90]
10080aab8:     	mov	x1, x24
10080aabc:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10080aac0:     	mov	x21, x0
10080aac4:     	ldr	x8, [x24]
10080aac8:     	subs	x8, x8, #0x1
10080aacc:     	str	x8, [x24]
10080aad0:     	b.ne	0x10080aae4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x177c>
10080aad4:     	ldr	x8, [x24, #0x8]
10080aad8:     	ldr	x8, [x8, #0x30]
10080aadc:     	mov	x0, x24
10080aae0:     	blr	x8
10080aae4:     	cbz	x21, 0x10080abb0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1848>
10080aae8:     	mov	w8, #0x14               ; =20
10080aaec:     	str	w8, [x22, #0x28]
10080aaf0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080aaf4:     	ldr	x2, [x8, #0xe60]
10080aaf8:     	ldr	x0, [sp, #0x90]
10080aafc:     	mov	x1, x21
10080ab00:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10080ab04:     	mov	x24, x0
10080ab08:     	ldr	x8, [x21]
10080ab0c:     	subs	x8, x8, #0x1
10080ab10:     	str	x8, [x21]
10080ab14:     	b.ne	0x10080ab28 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x17c0>
10080ab18:     	ldr	x8, [x21, #0x8]
10080ab1c:     	ldr	x8, [x8, #0x30]
10080ab20:     	mov	x0, x21
10080ab24:     	blr	x8
10080ab28:     	cbz	x24, 0x10080abb0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1848>
10080ab2c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10080ab30:     	add	x8, x8, #0xf78
10080ab34:     	ldr	x2, [x8, #0x10]
10080ab38:     	ldr	x0, [sp, #0x90]
10080ab3c:     	mov	x1, x24
10080ab40:     	bl	0x10080b6d0 <_LOOKUP_SUBSCRIPT_CONST>
10080ab44:     	mov	x21, x0
10080ab48:     	ldr	x8, [x24]
10080ab4c:     	subs	x8, x8, #0x1
10080ab50:     	str	x8, [x24]
10080ab54:     	b.ne	0x10080ab68 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1800>
10080ab58:     	ldr	x8, [x24, #0x8]
10080ab5c:     	ldr	x8, [x8, #0x30]
10080ab60:     	mov	x0, x24
10080ab64:     	blr	x8
10080ab68:     	cbz	x21, 0x10080abb0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1848>
10080ab6c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080ab70:     	ldr	x1, [x8, #0xe68]
10080ab74:     	mov	x0, x21
10080ab78:     	bl	0x102583b38 <_RICH_COMPARE_LT_NBOOL_OBJECT_LONG>
10080ab7c:     	mov	x24, x0
10080ab80:     	ldr	x8, [x21]
10080ab84:     	subs	x8, x8, #0x1
10080ab88:     	str	x8, [x21]
10080ab8c:     	b.ne	0x10080aba0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1838>
10080ab90:     	ldr	x8, [x21, #0x8]
10080ab94:     	ldr	x8, [x8, #0x30]
10080ab98:     	mov	x0, x21
10080ab9c:     	blr	x8
10080aba0:     	cmp	w24, #0x1
10080aba4:     	b.eq	0x10080b0b8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1d50>
10080aba8:     	cmn	w24, #0x1
10080abac:     	b.ne	0x10080ac4c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x18e4>
10080abb0:     	mov	x28, #0x0               ; =0
10080abb4:     	mov	x23, #0x0               ; =0
10080abb8:     	ldr	x20, [sp, #0x90]
10080abbc:     	ldr	q0, [x20, #0x60]
10080abc0:     	stur	q0, [x29, #-0xe0]
10080abc4:     	ldr	x8, [x20, #0x70]
10080abc8:     	stur	x8, [x29, #-0xd0]
10080abcc:     	stp	xzr, xzr, [x20, #0x68]
10080abd0:     	str	xzr, [x20, #0x60]
10080abd4:     	mov	w1, #0x14               ; =20
10080abd8:     	b	0x10080a1d8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xe70>
10080abdc:     	ldr	x9, [sp, #0x90]
10080abe0:     	ldr	q0, [x9, #0x60]
10080abe4:     	stur	q0, [x29, #-0xe0]
10080abe8:     	ldr	x8, [x9, #0x70]
10080abec:     	stur	x8, [x29, #-0xd0]
10080abf0:     	stp	xzr, xzr, [x9, #0x68]
10080abf4:     	str	xzr, [x9, #0x60]
10080abf8:     	ldr	x8, [x24]
10080abfc:     	subs	x8, x8, #0x1
10080ac00:     	str	x8, [x24]
10080ac04:     	b.ne	0x10080ac18 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x18b0>
10080ac08:     	ldr	x8, [x24, #0x8]
10080ac0c:     	ldr	x8, [x8, #0x30]
10080ac10:     	mov	x0, x24
10080ac14:     	blr	x8
10080ac18:     	mov	x21, #0x0               ; =0
10080ac1c:     	mov	w24, #0x1e              ; =30
10080ac20:     	b	0x10080a904 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x159c>
10080ac24:     	mov	x21, #0x0               ; =0
10080ac28:     	ldr	x9, [sp, #0x90]
10080ac2c:     	ldr	q0, [x9, #0x60]
10080ac30:     	stur	q0, [x29, #-0xe0]
10080ac34:     	ldr	x8, [x9, #0x70]
10080ac38:     	stur	x8, [x29, #-0xd0]
10080ac3c:     	stp	xzr, xzr, [x9, #0x68]
10080ac40:     	str	xzr, [x9, #0x60]
10080ac44:     	mov	w24, #0x1e              ; =30
10080ac48:     	b	0x10080a904 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x159c>
10080ac4c:     	bl	0x1024111e0 <_IMPORT_HARD_IO>
10080ac50:     	mov	x1, x0
10080ac54:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080ac58:     	ldr	x2, [x8, #0xe70]
10080ac5c:     	ldr	x20, [sp, #0x90]
10080ac60:     	mov	x0, x20
10080ac64:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080ac68:     	mov	x24, x0
10080ac6c:     	mov	w8, #0x16               ; =22
10080ac70:     	str	w8, [x22, #0x28]
10080ac74:     	mov	x0, x20
10080ac78:     	mov	x1, x24
10080ac7c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10080ac80:     	mov	x23, x0
10080ac84:     	ldr	x8, [x24]
10080ac88:     	subs	x8, x8, #0x1
10080ac8c:     	str	x8, [x24]
10080ac90:     	b.ne	0x10080aca4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x193c>
10080ac94:     	ldr	x8, [x24, #0x8]
10080ac98:     	ldr	x8, [x8, #0x30]
10080ac9c:     	mov	x0, x24
10080aca0:     	blr	x8
10080aca4:     	cbz	x23, 0x10080b07c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1d14>
10080aca8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10080acac:     	add	x8, x8, #0xf78
10080acb0:     	ldr	x2, [x8, #0xb0]
10080acb4:     	ldr	x0, [sp, #0x90]
10080acb8:     	mov	x1, x23
10080acbc:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10080acc0:     	cbz	x0, 0x10080b048 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1ce0>
10080acc4:     	mov	x24, x0
10080acc8:     	mov	w8, #0x16               ; =22
10080accc:     	str	w8, [x22, #0x28]
10080acd0:     	ldr	x0, [sp, #0x90]
10080acd4:     	mov	x1, x24
10080acd8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10080acdc:     	str	x0, [sp, #0x78]
10080ace0:     	ldr	x8, [x24]
10080ace4:     	subs	x8, x8, #0x1
10080ace8:     	str	x8, [x24]
10080acec:     	b.ne	0x10080ad00 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1998>
10080acf0:     	ldr	x8, [x24, #0x8]
10080acf4:     	ldr	x8, [x8, #0x30]
10080acf8:     	mov	x0, x24
10080acfc:     	blr	x8
10080ad00:     	ldr	x8, [sp, #0x78]
10080ad04:     	cbz	x8, 0x10080b048 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1ce0>
10080ad08:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10080ad0c:     	add	x8, x8, #0xf78
10080ad10:     	ldr	x2, [x8, #0xb8]
10080ad14:     	ldr	x0, [sp, #0x90]
10080ad18:     	mov	x1, x23
10080ad1c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10080ad20:     	str	x0, [sp, #0x60]
10080ad24:     	cbz	x0, 0x10080b0d8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1d70>
10080ad28:     	ldr	x9, [sp, #0x78]
10080ad2c:     	ldr	x8, [x9]
10080ad30:     	add	x8, x8, #0x1
10080ad34:     	str	x8, [x9]
10080ad38:     	mov	w8, #0x17               ; =23
10080ad3c:     	str	w8, [x22, #0x28]
10080ad40:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080ad44:     	add	x8, x8, #0xe40
10080ad48:     	ldr	x2, [x8]
10080ad4c:     	ldr	x8, [x8, #0x38]
10080ad50:     	ldr	x3, [x8, #0x18]
10080ad54:     	ldr	x0, [sp, #0x90]
10080ad58:     	mov	x1, x27
10080ad5c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10080ad60:     	cbz	x0, 0x10080b174 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1e0c>
10080ad64:     	mov	x28, x0
10080ad68:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080ad6c:     	ldr	x2, [x8, #0xe80]
10080ad70:     	ldr	x0, [sp, #0x90]
10080ad74:     	mov	x1, x28
10080ad78:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080ad7c:     	mov	x20, x0
10080ad80:     	ldr	x8, [x28]
10080ad84:     	subs	x8, x8, #0x1
10080ad88:     	str	x8, [x28]
10080ad8c:     	b.ne	0x10080ada0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1a38>
10080ad90:     	ldr	x8, [x28, #0x8]
10080ad94:     	ldr	x8, [x8, #0x30]
10080ad98:     	mov	x0, x28
10080ad9c:     	blr	x8
10080ada0:     	cbz	x20, 0x10080b174 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1e0c>
10080ada4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080ada8:     	add	x8, x8, #0xe38
10080adac:     	ldr	q0, [x8, #0x50]
10080adb0:     	str	q0, [sp, #0x50]
10080adb4:     	ldr	x2, [x8]
10080adb8:     	ldr	x0, [sp, #0x90]
10080adbc:     	mov	x1, x27
10080adc0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080adc4:     	cbz	x0, 0x10080b0e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1d78>
10080adc8:     	mov	x24, x0
10080adcc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10080add0:     	add	x8, x8, #0xf78
10080add4:     	ldr	x2, [x8, #0x160]
10080add8:     	ldr	x0, [sp, #0x90]
10080addc:     	mov	x1, x24
10080ade0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080ade4:     	mov	x28, x0
10080ade8:     	ldr	x8, [x24]
10080adec:     	subs	x8, x8, #0x1
10080adf0:     	str	x8, [x24]
10080adf4:     	b.ne	0x10080ae08 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1aa0>
10080adf8:     	ldr	x8, [x24, #0x8]
10080adfc:     	ldr	x8, [x8, #0x30]
10080ae00:     	mov	x0, x24
10080ae04:     	blr	x8
10080ae08:     	cbz	x28, 0x10080b0e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1d78>
10080ae0c:     	mov	w8, #0x19               ; =25
10080ae10:     	str	w8, [x22, #0x28]
10080ae14:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080ae18:     	ldr	x2, [x8, #0xe98]
10080ae1c:     	ldr	x0, [sp, #0x90]
10080ae20:     	mov	x1, x28
10080ae24:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10080ae28:     	mov	x21, x0
10080ae2c:     	ldr	x8, [x28]
10080ae30:     	subs	x8, x8, #0x1
10080ae34:     	str	x8, [x28]
10080ae38:     	b.ne	0x10080ae4c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1ae4>
10080ae3c:     	ldr	x8, [x28, #0x8]
10080ae40:     	ldr	x8, [x8, #0x30]
10080ae44:     	mov	x0, x28
10080ae48:     	blr	x8
10080ae4c:     	cbz	x21, 0x10080b0e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1d78>
10080ae50:     	mov	w8, #0x17               ; =23
10080ae54:     	str	w8, [x22, #0x28]
10080ae58:     	ldr	x8, [sp, #0x78]
10080ae5c:     	stur	x8, [x29, #-0x80]
10080ae60:     	ldr	q0, [sp, #0x50]
10080ae64:     	stur	q0, [x29, #-0xc0]
10080ae68:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080ae6c:     	ldr	x8, [x8, #0x3a0]
10080ae70:     	stp	x8, x21, [x29, #-0xb0]
10080ae74:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080ae78:     	ldr	x4, [x8, #0xea0]
10080ae7c:     	sub	x2, x29, #0x80
10080ae80:     	sub	x3, x29, #0xc0
10080ae84:     	ldr	x0, [sp, #0x90]
10080ae88:     	mov	x1, x20
10080ae8c:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
10080ae90:     	mov	x24, x0
10080ae94:     	ldr	x8, [x20]
10080ae98:     	subs	x8, x8, #0x1
10080ae9c:     	str	x8, [x20]
10080aea0:     	b.eq	0x10080b140 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1dd8>
10080aea4:     	ldr	x8, [x21]
10080aea8:     	subs	x8, x8, #0x1
10080aeac:     	str	x8, [x21]
10080aeb0:     	b.eq	0x10080b160 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1df8>
10080aeb4:     	cbz	x24, 0x10080b174 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1e0c>
10080aeb8:     	ldr	x8, [x24]
10080aebc:     	subs	x8, x8, #0x1
10080aec0:     	str	x8, [x24]
10080aec4:     	b.ne	0x10080aed8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1b70>
10080aec8:     	ldr	x8, [x24, #0x8]
10080aecc:     	ldr	x8, [x8, #0x30]
10080aed0:     	mov	x0, x24
10080aed4:     	blr	x8
10080aed8:     	mov	w8, #0x1b               ; =27
10080aedc:     	str	w8, [x22, #0x28]
10080aee0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080aee4:     	ldr	x2, [x8, #0xea8]
10080aee8:     	ldr	x0, [sp, #0x90]
10080aeec:     	ldr	x1, [sp, #0x78]
10080aef0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10080aef4:     	cbz	x0, 0x10080b5dc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2274>
10080aef8:     	mov	x28, x0
10080aefc:     	mov	w8, #0x16               ; =22
10080af00:     	str	w8, [x22, #0x28]
10080af04:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080af08:     	ldr	x2, [x8, #0xeb0]
10080af0c:     	ldr	x0, [sp, #0x90]
10080af10:     	ldr	x1, [sp, #0x60]
10080af14:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10080af18:     	cbnz	x0, 0x10080b48c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2124>
10080af1c:     	ldr	x9, [sp, #0x90]
10080af20:     	ldr	q0, [x9, #0x60]
10080af24:     	stur	q0, [x29, #-0xe0]
10080af28:     	ldr	x8, [x9, #0x70]
10080af2c:     	stur	x8, [x29, #-0xd0]
10080af30:     	stp	xzr, xzr, [x9, #0x68]
10080af34:     	str	xzr, [x9, #0x60]
10080af38:     	b	0x10080b548 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x21e0>
10080af3c:     	ldr	x8, [x24, #0x8]
10080af40:     	ldr	x8, [x8, #0x30]
10080af44:     	mov	x0, x24
10080af48:     	blr	x8
10080af4c:     	ldr	x8, [x20]
10080af50:     	subs	x8, x8, #0x1
10080af54:     	str	x8, [x20]
10080af58:     	b.ne	0x10080aa6c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1704>
10080af5c:     	ldr	x8, [x20, #0x8]
10080af60:     	ldr	x8, [x8, #0x30]
10080af64:     	mov	x0, x20
10080af68:     	blr	x8
10080af6c:     	cbz	x21, 0x10080ac28 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x18c0>
10080af70:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080af74:     	ldr	x2, [x8, #0xed8]
10080af78:     	ldr	x0, [sp, #0x90]
10080af7c:     	mov	x1, x21
10080af80:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080af84:     	cbz	x0, 0x10080b024 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1cbc>
10080af88:     	mov	x24, x0
10080af8c:     	mov	w8, #0x1f               ; =31
10080af90:     	str	w8, [x22, #0x28]
10080af94:     	ldr	x0, [sp, #0x90]
10080af98:     	mov	x1, x24
10080af9c:     	mov	x2, x28
10080afa0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10080afa4:     	mov	x20, x0
10080afa8:     	ldr	x8, [x24]
10080afac:     	subs	x8, x8, #0x1
10080afb0:     	str	x8, [x24]
10080afb4:     	b.ne	0x10080afc8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1c60>
10080afb8:     	ldr	x8, [x24, #0x8]
10080afbc:     	ldr	x8, [x8, #0x30]
10080afc0:     	mov	x0, x24
10080afc4:     	blr	x8
10080afc8:     	cbz	x20, 0x10080b024 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1cbc>
10080afcc:     	ldr	x8, [x20]
10080afd0:     	subs	x8, x8, #0x1
10080afd4:     	str	x8, [x20]
10080afd8:     	b.ne	0x10080afec <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1c84>
10080afdc:     	ldr	x8, [x20, #0x8]
10080afe0:     	ldr	x8, [x8, #0x30]
10080afe4:     	mov	x0, x20
10080afe8:     	blr	x8
10080afec:     	ldr	x8, [sp, #0x90]
10080aff0:     	ldr	x0, [x8, #0x38]
10080aff4:     	bl	0x1008092d0 <_popFrameStack>
10080aff8:     	ldr	x8, [x21]
10080affc:     	add	x8, x8, #0x1
10080b000:     	str	x8, [x21]
10080b004:     	mov	x20, x21
10080b008:     	ldp	x0, x25, [sp, #0x80]
10080b00c:     	ldr	x23, [sp, #0x98]
10080b010:     	ldr	x8, [x23]
10080b014:     	subs	x8, x8, #0x1
10080b018:     	str	x8, [x23]
10080b01c:     	b.ne	0x100809b14 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x7ac>
10080b020:     	b	0x100809b00 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x798>
10080b024:     	ldr	x9, [sp, #0x90]
10080b028:     	ldr	q0, [x9, #0x60]
10080b02c:     	stur	q0, [x29, #-0xe0]
10080b030:     	ldr	x8, [x9, #0x70]
10080b034:     	stur	x8, [x29, #-0xd0]
10080b038:     	stp	xzr, xzr, [x9, #0x68]
10080b03c:     	str	xzr, [x9, #0x60]
10080b040:     	mov	w24, #0x1f              ; =31
10080b044:     	b	0x10080a904 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x159c>
10080b048:     	str	xzr, [sp, #0x60]
10080b04c:     	str	xzr, [sp, #0x78]
10080b050:     	mov	x28, #0x0               ; =0
10080b054:     	mov	x21, #0x0               ; =0
10080b058:     	ldr	x9, [sp, #0x90]
10080b05c:     	ldr	q0, [x9, #0x60]
10080b060:     	stur	q0, [x29, #-0xe0]
10080b064:     	ldr	x8, [x9, #0x70]
10080b068:     	stur	x8, [x29, #-0xd0]
10080b06c:     	stp	xzr, xzr, [x9, #0x68]
10080b070:     	str	xzr, [x9, #0x60]
10080b074:     	mov	w24, #0x16              ; =22
10080b078:     	b	0x10080b388 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2020>
10080b07c:     	mov	x21, #0x0               ; =0
10080b080:     	mov	x28, #0x0               ; =0
10080b084:     	ldr	x9, [sp, #0x90]
10080b088:     	ldr	q0, [x9, #0x60]
10080b08c:     	stur	q0, [x29, #-0xe0]
10080b090:     	ldr	x8, [x9, #0x70]
10080b094:     	stur	x8, [x29, #-0xd0]
10080b098:     	stp	xzr, xzr, [x9, #0x68]
10080b09c:     	str	xzr, [x9, #0x60]
10080b0a0:     	str	x8, [sp, #0x130]
10080b0a4:     	ldur	q0, [x29, #-0xe0]
10080b0a8:     	str	q0, [sp, #0x120]
10080b0ac:     	mov	w24, #0x16              ; =22
10080b0b0:     	b	0x10080b418 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x20b0>
10080b0b4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10080b0b8:     	ldp	x25, x20, [sp, #0x88]
10080b0bc:     	ldr	x23, [sp, #0x98]
10080b0c0:     	b	0x100809e54 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xaec>
10080b0c4:     	mov	w24, #0xe               ; =14
10080b0c8:     	ldr	x10, [sp, #0x70]
10080b0cc:     	ldur	x8, [x29, #-0xd0]
10080b0d0:     	cbnz	x8, 0x10080a3cc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1064>
10080b0d4:     	b	0x10080a3e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1078>
10080b0d8:     	str	xzr, [sp, #0x60]
10080b0dc:     	b	0x10080b050 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1ce8>
10080b0e0:     	ldr	x9, [sp, #0x90]
10080b0e4:     	ldr	q0, [x9, #0x60]
10080b0e8:     	stur	q0, [x29, #-0xe0]
10080b0ec:     	ldr	x8, [x9, #0x70]
10080b0f0:     	stur	x8, [x29, #-0xd0]
10080b0f4:     	stp	xzr, xzr, [x9, #0x68]
10080b0f8:     	str	xzr, [x9, #0x60]
10080b0fc:     	ldr	x8, [x20]
10080b100:     	subs	x8, x8, #0x1
10080b104:     	str	x8, [x20]
10080b108:     	b.eq	0x10080b128 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1dc0>
10080b10c:     	mov	w1, #0x19               ; =25
10080b110:     	b	0x10080b194 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1e2c>
10080b114:     	mov	w24, #0xe               ; =14
10080b118:     	ldp	x21, x10, [sp, #0x68]
10080b11c:     	ldur	x8, [x29, #-0xd0]
10080b120:     	cbnz	x8, 0x10080a3cc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1064>
10080b124:     	b	0x10080a3e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1078>
10080b128:     	ldr	x8, [x20, #0x8]
10080b12c:     	ldr	x8, [x8, #0x30]
10080b130:     	mov	x0, x20
10080b134:     	blr	x8
10080b138:     	mov	w1, #0x19               ; =25
10080b13c:     	b	0x10080b194 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1e2c>
10080b140:     	ldr	x8, [x20, #0x8]
10080b144:     	ldr	x8, [x8, #0x30]
10080b148:     	mov	x0, x20
10080b14c:     	blr	x8
10080b150:     	ldr	x8, [x21]
10080b154:     	subs	x8, x8, #0x1
10080b158:     	str	x8, [x21]
10080b15c:     	b.ne	0x10080aeb4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1b4c>
10080b160:     	ldr	x8, [x21, #0x8]
10080b164:     	ldr	x8, [x8, #0x30]
10080b168:     	mov	x0, x21
10080b16c:     	blr	x8
10080b170:     	cbnz	x24, 0x10080aeb8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1b50>
10080b174:     	ldr	x9, [sp, #0x90]
10080b178:     	ldr	q0, [x9, #0x60]
10080b17c:     	stur	q0, [x29, #-0xe0]
10080b180:     	ldr	x8, [x9, #0x70]
10080b184:     	stur	x8, [x29, #-0xd0]
10080b188:     	stp	xzr, xzr, [x9, #0x68]
10080b18c:     	str	xzr, [x9, #0x60]
10080b190:     	mov	w1, #0x17               ; =23
10080b194:     	ldur	q0, [x29, #-0xe0]
10080b198:     	stur	q0, [x29, #-0xc0]
10080b19c:     	ldur	x8, [x29, #-0xd0]
10080b1a0:     	stur	x8, [x29, #-0xb0]
10080b1a4:     	stp	xzr, xzr, [x29, #-0xd8]
10080b1a8:     	stur	xzr, [x29, #-0xe0]
10080b1ac:     	ldr	x8, [sp, #0x90]
10080b1b0:     	ldr	x25, [x8, #0x140]
10080b1b4:     	cbz	x25, 0x10080b1c4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1e5c>
10080b1b8:     	ldr	x8, [x25]
10080b1bc:     	add	x8, x8, #0x1
10080b1c0:     	str	x8, [x25]
10080b1c4:     	ldur	x21, [x29, #-0xb0]
10080b1c8:     	mov	x0, x22
10080b1cc:     	bl	0x102443930 <_MAKE_TRACEBACK>
10080b1d0:     	mov	x24, x0
10080b1d4:     	cbz	x21, 0x10080b1e8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1e80>
10080b1d8:     	str	x21, [x24, #0x10]
10080b1dc:     	ldr	x8, [x21]
10080b1e0:     	add	x8, x8, #0x1
10080b1e4:     	str	x8, [x21]
10080b1e8:     	ldur	x0, [x29, #-0xb0]
10080b1ec:     	cbz	x0, 0x10080b20c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1ea4>
10080b1f0:     	ldr	x8, [x0]
10080b1f4:     	subs	x8, x8, #0x1
10080b1f8:     	str	x8, [x0]
10080b1fc:     	b.ne	0x10080b20c <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1ea4>
10080b200:     	ldr	x8, [x0, #0x8]
10080b204:     	ldr	x8, [x8, #0x30]
10080b208:     	blr	x8
10080b20c:     	stur	x24, [x29, #-0xb0]
10080b210:     	sub	x1, x29, #0xc0
10080b214:     	ldr	x20, [sp, #0x90]
10080b218:     	mov	x0, x20
10080b21c:     	bl	0x10080b964 <_PUBLISH_CURRENT_EXCEPTION>
10080b220:     	ldr	x8, [x20, #0x140]
10080b224:     	ldr	x1, [x8, #0x8]
10080b228:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080b22c:     	ldr	x8, [x8, #0xc0]
10080b230:     	ldr	x2, [x8]
10080b234:     	mov	x0, x20
10080b238:     	bl	0x10080baa4 <_EXCEPTION_MATCH_BOOL>
10080b23c:     	mov	x20, x0
10080b240:     	cbz	w0, 0x10080b2e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1f78>
10080b244:     	ldr	x0, [sp, #0x90]
10080b248:     	ldr	x8, [x0, #0x140]
10080b24c:     	ldr	x9, [x8, #0x8]
10080b250:     	ldr	x10, [x8, #0x28]
10080b254:     	cmp	x10, #0x0
10080b258:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080b25c:     	ldr	x11, [x11, #0x388]
10080b260:     	csel	x10, x11, x10, eq
10080b264:     	mov	w11, #0x16              ; =22
10080b268:     	str	w11, [x22, #0x28]
10080b26c:     	stp	x9, x8, [x29, #-0x80]
10080b270:     	stur	x10, [x29, #-0x70]
10080b274:     	sub	x2, x29, #0x80
10080b278:     	ldr	x1, [sp, #0x60]
10080b27c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10080b280:     	cbz	x0, 0x10080b2bc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1f54>
10080b284:     	mov	x28, x0
10080b288:     	bl	0x10080b610 <_CHECK_IF_TRUE>
10080b28c:     	mov	x24, x0
10080b290:     	ldr	x8, [x28]
10080b294:     	subs	x8, x8, #0x1
10080b298:     	str	x8, [x28]
10080b29c:     	b.ne	0x10080b2b0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1f48>
10080b2a0:     	ldr	x8, [x28, #0x8]
10080b2a4:     	ldr	x8, [x8, #0x30]
10080b2a8:     	mov	x0, x28
10080b2ac:     	blr	x8
10080b2b0:     	cbz	w24, 0x10080b2e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1f78>
10080b2b4:     	cmn	w24, #0x1
10080b2b8:     	b.ne	0x10080b478 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2110>
10080b2bc:     	ldr	x9, [sp, #0x90]
10080b2c0:     	ldr	q0, [x9, #0x60]
10080b2c4:     	stur	q0, [x29, #-0xe0]
10080b2c8:     	ldr	x8, [x9, #0x70]
10080b2cc:     	stur	x8, [x29, #-0xd0]
10080b2d0:     	stp	xzr, xzr, [x9, #0x68]
10080b2d4:     	str	xzr, [x9, #0x60]
10080b2d8:     	mov	w24, #0x16              ; =22
10080b2dc:     	b	0x10080b310 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1fa8>
10080b2e0:     	sub	x1, x29, #0xe0
10080b2e4:     	ldr	x0, [sp, #0x90]
10080b2e8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10080b2ec:     	tbz	w0, #0x0, 0x10080b600 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2298>
10080b2f0:     	mov	w24, #0x0               ; =0
10080b2f4:     	ldur	x8, [x29, #-0xd0]
10080b2f8:     	cbz	x8, 0x10080b310 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1fa8>
10080b2fc:     	ldr	x9, [x8, #0x18]
10080b300:     	cmp	x9, x22
10080b304:     	b.ne	0x10080b310 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1fa8>
10080b308:     	ldr	w8, [x8, #0x24]
10080b30c:     	str	w8, [x22, #0x28]
10080b310:     	ldur	q0, [x29, #-0xe0]
10080b314:     	stur	q0, [x29, #-0x80]
10080b318:     	ldur	x8, [x29, #-0xd0]
10080b31c:     	stur	x8, [x29, #-0x70]
10080b320:     	stp	xzr, xzr, [x29, #-0xd8]
10080b324:     	stur	xzr, [x29, #-0xe0]
10080b328:     	ldr	x8, [sp, #0x90]
10080b32c:     	ldr	x0, [x8, #0x140]
10080b330:     	str	x25, [x8, #0x140]
10080b334:     	cbz	x0, 0x10080b354 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1fec>
10080b338:     	ldr	x8, [x0]
10080b33c:     	subs	x8, x8, #0x1
10080b340:     	str	x8, [x0]
10080b344:     	b.ne	0x10080b354 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1fec>
10080b348:     	ldr	x8, [x0, #0x8]
10080b34c:     	ldr	x8, [x8, #0x30]
10080b350:     	blr	x8
10080b354:     	ldur	q0, [x29, #-0x80]
10080b358:     	stur	q0, [x29, #-0x100]
10080b35c:     	ldur	x8, [x29, #-0x70]
10080b360:     	stur	x8, [x29, #-0xf0]
10080b364:     	stp	xzr, xzr, [x29, #-0xd8]
10080b368:     	stur	xzr, [x29, #-0xe0]
10080b36c:     	cbz	w20, 0x10080b438 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x20d0>
10080b370:     	mov	x28, #0x0               ; =0
10080b374:     	ldur	q0, [x29, #-0x80]
10080b378:     	stur	q0, [x29, #-0xe0]
10080b37c:     	ldur	x8, [x29, #-0x70]
10080b380:     	stur	x8, [x29, #-0xd0]
10080b384:     	ldr	x21, [sp, #0x78]
10080b388:     	ldur	q0, [x29, #-0xe0]
10080b38c:     	str	q0, [sp, #0x120]
10080b390:     	ldur	x8, [x29, #-0xd0]
10080b394:     	str	x8, [sp, #0x130]
10080b398:     	stp	xzr, xzr, [x29, #-0xd8]
10080b39c:     	stur	xzr, [x29, #-0xe0]
10080b3a0:     	ldr	x8, [x23]
10080b3a4:     	subs	x8, x8, #0x1
10080b3a8:     	str	x8, [x23]
10080b3ac:     	b.ne	0x10080b3c0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2058>
10080b3b0:     	ldr	x8, [x23, #0x8]
10080b3b4:     	ldr	x8, [x8, #0x30]
10080b3b8:     	mov	x0, x23
10080b3bc:     	blr	x8
10080b3c0:     	ldr	x8, [sp, #0x78]
10080b3c4:     	cbz	x8, 0x10080b3ec <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2084>
10080b3c8:     	ldr	x9, [sp, #0x78]
10080b3cc:     	ldr	x8, [x9]
10080b3d0:     	subs	x8, x8, #0x1
10080b3d4:     	str	x8, [x9]
10080b3d8:     	b.ne	0x10080b3ec <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2084>
10080b3dc:     	ldr	x0, [sp, #0x78]
10080b3e0:     	ldr	x8, [x0, #0x8]
10080b3e4:     	ldr	x8, [x8, #0x30]
10080b3e8:     	blr	x8
10080b3ec:     	ldr	x8, [sp, #0x60]
10080b3f0:     	cbz	x8, 0x10080b418 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x20b0>
10080b3f4:     	ldr	x9, [sp, #0x60]
10080b3f8:     	ldr	x8, [x9]
10080b3fc:     	subs	x8, x8, #0x1
10080b400:     	str	x8, [x9]
10080b404:     	b.ne	0x10080b418 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x20b0>
10080b408:     	ldr	x0, [sp, #0x60]
10080b40c:     	ldr	x8, [x0, #0x8]
10080b410:     	ldr	x8, [x8, #0x30]
10080b414:     	blr	x8
10080b418:     	ldr	q0, [sp, #0x120]
10080b41c:     	stur	q0, [x29, #-0xe0]
10080b420:     	ldr	x8, [sp, #0x130]
10080b424:     	stur	x8, [x29, #-0xd0]
10080b428:     	mov	x23, x21
10080b42c:     	mov	x1, x24
10080b430:     	ldr	x20, [sp, #0x90]
10080b434:     	b	0x10080a1d8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xe70>
10080b438:     	mov	w8, #0x16               ; =22
10080b43c:     	str	w8, [x22, #0x28]
10080b440:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080b444:     	ldr	x2, [x8, #0xeb0]
10080b448:     	ldr	x0, [sp, #0x90]
10080b44c:     	ldr	x1, [sp, #0x60]
10080b450:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10080b454:     	cbz	x0, 0x10080b520 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x21b8>
10080b458:     	ldr	x8, [x0]
10080b45c:     	subs	x8, x8, #0x1
10080b460:     	str	x8, [x0]
10080b464:     	b.ne	0x10080b370 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2008>
10080b468:     	ldr	x8, [x0, #0x8]
10080b46c:     	ldr	x8, [x8, #0x30]
10080b470:     	blr	x8
10080b474:     	b	0x10080b370 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2008>
10080b478:     	ldr	x8, [sp, #0x90]
10080b47c:     	ldr	x0, [x8, #0x140]
10080b480:     	str	x25, [x8, #0x140]
10080b484:     	mov	x28, #0x0               ; =0
10080b488:     	cbz	x0, 0x10080b4a8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2140>
10080b48c:     	ldr	x8, [x0]
10080b490:     	subs	x8, x8, #0x1
10080b494:     	str	x8, [x0]
10080b498:     	b.ne	0x10080b4a8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2140>
10080b49c:     	ldr	x8, [x0, #0x8]
10080b4a0:     	ldr	x8, [x8, #0x30]
10080b4a4:     	blr	x8
10080b4a8:     	ldr	x8, [x23]
10080b4ac:     	subs	x8, x8, #0x1
10080b4b0:     	str	x8, [x23]
10080b4b4:     	b.eq	0x10080b550 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x21e8>
10080b4b8:     	ldr	x9, [sp, #0x78]
10080b4bc:     	ldr	x8, [x9]
10080b4c0:     	subs	x8, x8, #0x1
10080b4c4:     	str	x8, [x9]
10080b4c8:     	b.eq	0x10080b574 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x220c>
10080b4cc:     	ldr	x9, [sp, #0x60]
10080b4d0:     	ldr	x8, [x9]
10080b4d4:     	subs	x8, x8, #0x1
10080b4d8:     	str	x8, [x9]
10080b4dc:     	b.eq	0x10080b598 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2230>
10080b4e0:     	mov	w8, #0xe                ; =14
10080b4e4:     	str	w8, [x22, #0x28]
10080b4e8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080b4ec:     	ldr	x2, [x8, #0xeb0]
10080b4f0:     	ldr	x0, [sp, #0x90]
10080b4f4:     	ldr	x1, [sp, #0x68]
10080b4f8:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10080b4fc:     	cbz	x0, 0x10080b5ac <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2244>
10080b500:     	ldr	x8, [x0]
10080b504:     	subs	x8, x8, #0x1
10080b508:     	str	x8, [x0]
10080b50c:     	ldp	x9, x23, [sp, #0x70]
10080b510:     	ldr	x20, [sp, #0x90]
10080b514:     	ldr	x21, [sp, #0x68]
10080b518:     	b.ne	0x10080a4d8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1170>
10080b51c:     	b	0x10080a4c8 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1160>
10080b520:     	ldr	x9, [sp, #0x90]
10080b524:     	ldr	q0, [x9, #0x60]
10080b528:     	stur	q0, [x29, #-0xe0]
10080b52c:     	ldr	x8, [x9, #0x70]
10080b530:     	stur	x8, [x29, #-0xd0]
10080b534:     	stp	xzr, xzr, [x9, #0x68]
10080b538:     	str	xzr, [x9, #0x60]
10080b53c:     	sub	x0, x29, #0x100
10080b540:     	bl	0x10080bbd8 <_RELEASE_ERROR_OCCURRED_STATE>
10080b544:     	mov	x28, #0x0               ; =0
10080b548:     	mov	w24, #0x16              ; =22
10080b54c:     	b	0x10080b384 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x201c>
10080b550:     	ldr	x8, [x23, #0x8]
10080b554:     	ldr	x8, [x8, #0x30]
10080b558:     	mov	x0, x23
10080b55c:     	blr	x8
10080b560:     	ldr	x9, [sp, #0x78]
10080b564:     	ldr	x8, [x9]
10080b568:     	subs	x8, x8, #0x1
10080b56c:     	str	x8, [x9]
10080b570:     	b.ne	0x10080b4cc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2164>
10080b574:     	ldr	x0, [sp, #0x78]
10080b578:     	ldr	x8, [x0, #0x8]
10080b57c:     	ldr	x8, [x8, #0x30]
10080b580:     	blr	x8
10080b584:     	ldr	x9, [sp, #0x60]
10080b588:     	ldr	x8, [x9]
10080b58c:     	subs	x8, x8, #0x1
10080b590:     	str	x8, [x9]
10080b594:     	b.ne	0x10080b4e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2178>
10080b598:     	ldr	x0, [sp, #0x60]
10080b59c:     	ldr	x8, [x0, #0x8]
10080b5a0:     	ldr	x8, [x8, #0x30]
10080b5a4:     	blr	x8
10080b5a8:     	b	0x10080b4e0 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x2178>
10080b5ac:     	ldr	x20, [sp, #0x90]
10080b5b0:     	ldr	q0, [x20, #0x60]
10080b5b4:     	stur	q0, [x29, #-0xe0]
10080b5b8:     	ldr	x8, [x20, #0x70]
10080b5bc:     	stur	x8, [x29, #-0xd0]
10080b5c0:     	stp	xzr, xzr, [x20, #0x68]
10080b5c4:     	str	xzr, [x20, #0x60]
10080b5c8:     	mov	w24, #0xe               ; =14
10080b5cc:     	mov	x25, x26
10080b5d0:     	ldr	x23, [sp, #0x78]
10080b5d4:     	ldr	x21, [sp, #0x68]
10080b5d8:     	b	0x100809fd4 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0xc6c>
10080b5dc:     	ldr	x9, [sp, #0x90]
10080b5e0:     	ldr	q0, [x9, #0x60]
10080b5e4:     	stur	q0, [x29, #-0xe0]
10080b5e8:     	ldr	x8, [x9, #0x70]
10080b5ec:     	stur	x8, [x29, #-0xd0]
10080b5f0:     	stp	xzr, xzr, [x9, #0x68]
10080b5f4:     	str	xzr, [x9, #0x60]
10080b5f8:     	mov	w1, #0x1b               ; =27
10080b5fc:     	b	0x10080b194 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1e2c>
10080b600:     	mov	w24, #0x16              ; =22
10080b604:     	ldur	x8, [x29, #-0xd0]
10080b608:     	cbnz	x8, 0x10080b2fc <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1f94>
10080b60c:     	b	0x10080b310 <_impl_backend$services$cli_providers$codex_image_references$$$function__1_compact_image_reference+0x1fa8>

