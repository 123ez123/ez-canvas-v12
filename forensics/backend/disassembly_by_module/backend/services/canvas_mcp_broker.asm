; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_mcp_broker
; NOT original source code.

000000010076624c <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json>:
10076624c:     	sub	sp, sp, #0x90
100766250:     	stp	x26, x25, [sp, #0x40]
100766254:     	stp	x24, x23, [sp, #0x50]
100766258:     	stp	x22, x21, [sp, #0x60]
10076625c:     	stp	x20, x19, [sp, #0x70]
100766260:     	stp	x29, x30, [sp, #0x80]
100766264:     	add	x29, sp, #0x80
100766268:     	mov	x20, x0
10076626c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100766270:     	ldr	x8, [x8, #0x10]
100766274:     	ldr	x8, [x8]
100766278:     	str	x8, [sp, #0x38]
10076627c:     	ldr	x19, [x2]
100766280:     	stp	xzr, xzr, [sp, #0x10]
100766284:     	str	xzr, [sp, #0x20]
100766288:     	adrp	x24, 0x102600000 <__MergedGlobals.136+0xa38>
10076628c:     	ldr	x21, [x24, #0xe08]
100766290:     	cbz	x21, 0x1007662d0 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x84>
100766294:     	ldr	x8, [x21]
100766298:     	cmp	x8, #0x2
10076629c:     	b.lt	0x1007662ac <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x60>
1007662a0:     	sub	x8, x8, #0x1
1007662a4:     	str	x8, [x21]
1007662a8:     	b	0x1007662d0 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x84>
1007662ac:     	ldr	x9, [x21, #0x10]
1007662b0:     	cbz	x9, 0x1007662f8 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0xac>
1007662b4:     	subs	x8, x8, #0x1
1007662b8:     	str	x8, [x21]
1007662bc:     	b.ne	0x1007662d0 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x84>
1007662c0:     	ldr	x8, [x21, #0x8]
1007662c4:     	ldr	x8, [x8, #0x30]
1007662c8:     	mov	x0, x21
1007662cc:     	blr	x8
1007662d0:     	adrp	x22, 0x102600000 <__MergedGlobals.136+0xa38>
1007662d4:     	add	x22, x22, #0xdc8
1007662d8:     	ldr	x1, [x22]
1007662dc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007662e0:     	ldr	x2, [x8, #0xa30]
1007662e4:     	mov	x0, x20
1007662e8:     	mov	w3, #0x8                ; =8
1007662ec:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007662f0:     	mov	x21, x0
1007662f4:     	str	x0, [x22, #0x40]
1007662f8:     	ldr	x9, [x20, #0x38]
1007662fc:     	add	x10, x21, #0x58
100766300:     	ldr	x8, [x9, #0x8]
100766304:     	str	x8, [x21, #0x88]
100766308:     	str	x10, [x9, #0x8]
10076630c:     	cbz	x8, 0x100766358 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x10c>
100766310:     	ldrb	w9, [x8, #0x45]
100766314:     	cmp	w9, #0x1
100766318:     	b.eq	0x100766338 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0xec>
10076631c:     	ldr	x9, [x8, #0x38]
100766320:     	ldr	x10, [x8, #0x20]
100766324:     	ldrsw	x11, [x10, #0xa8]
100766328:     	add	x10, x10, x11, lsl #1
10076632c:     	add	x10, x10, #0xb8
100766330:     	cmp	x9, x10
100766334:     	b.lo	0x100766358 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x10c>
100766338:     	ldr	x9, [x21, #0x80]
10076633c:     	cbz	x9, 0x100766358 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x10c>
100766340:     	ldr	x8, [x8, #0x28]
100766344:     	str	x8, [x9, #0x10]
100766348:     	cbz	x8, 0x100766358 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x10c>
10076634c:     	ldr	x9, [x8]
100766350:     	add	x9, x9, #0x1
100766354:     	str	x9, [x8]
100766358:     	str	wzr, [x21, #0x40]
10076635c:     	ldr	x8, [x21]
100766360:     	add	x8, x8, #0x1
100766364:     	str	x8, [x21]
100766368:     	bl	0x1007669bc <_module_var_accessor_backend$services$canvas_mcp_broker$json>
10076636c:     	cbz	x0, 0x100766588 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x33c>
100766370:     	mov	x1, x0
100766374:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100766378:     	ldr	x2, [x8, #0xed0]
10076637c:     	mov	x0, x20
100766380:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100766384:     	cbz	x0, 0x100766668 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x41c>
100766388:     	mov	x22, x0
10076638c:     	mov	w8, #0xe                ; =14
100766390:     	str	w8, [x21, #0x28]
100766394:     	str	x19, [sp, #0x30]
100766398:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076639c:     	add	x8, x8, #0xed8
1007663a0:     	ldp	x9, x4, [x8]
1007663a4:     	add	x2, sp, #0x30
1007663a8:     	add	x3, x9, #0x18
1007663ac:     	mov	x0, x20
1007663b0:     	mov	x1, x22
1007663b4:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
1007663b8:     	mov	x23, x0
1007663bc:     	ldr	x8, [x22]
1007663c0:     	subs	x8, x8, #0x1
1007663c4:     	str	x8, [x22]
1007663c8:     	b.eq	0x1007663d4 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x188>
1007663cc:     	cbnz	x23, 0x1007663e8 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x19c>
1007663d0:     	b	0x100766668 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x41c>
1007663d4:     	ldr	x8, [x22, #0x8]
1007663d8:     	ldr	x8, [x8, #0x30]
1007663dc:     	mov	x0, x22
1007663e0:     	blr	x8
1007663e4:     	cbz	x23, 0x100766668 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x41c>
1007663e8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007663ec:     	ldr	x2, [x8, #0xee8]
1007663f0:     	mov	x0, x20
1007663f4:     	mov	x1, x23
1007663f8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007663fc:     	mov	x22, x0
100766400:     	ldr	x8, [x23]
100766404:     	subs	x8, x8, #0x1
100766408:     	str	x8, [x23]
10076640c:     	b.eq	0x100766418 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x1cc>
100766410:     	cbnz	x22, 0x10076642c <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x1e0>
100766414:     	b	0x100766668 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x41c>
100766418:     	ldr	x8, [x23, #0x8]
10076641c:     	ldr	x8, [x8, #0x30]
100766420:     	mov	x0, x23
100766424:     	blr	x8
100766428:     	cbz	x22, 0x100766668 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x41c>
10076642c:     	mov	w8, #0xe                ; =14
100766430:     	str	w8, [x21, #0x28]
100766434:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100766438:     	ldr	x2, [x8, #0xef0]
10076643c:     	mov	x0, x20
100766440:     	mov	x1, x22
100766444:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100766448:     	mov	x23, x0
10076644c:     	ldr	x8, [x22]
100766450:     	subs	x8, x8, #0x1
100766454:     	str	x8, [x22]
100766458:     	b.eq	0x100766464 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x218>
10076645c:     	cbnz	x23, 0x100766478 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x22c>
100766460:     	b	0x100766668 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x41c>
100766464:     	ldr	x8, [x22, #0x8]
100766468:     	ldr	x8, [x8, #0x30]
10076646c:     	mov	x0, x22
100766470:     	blr	x8
100766474:     	cbz	x23, 0x100766668 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x41c>
100766478:     	mov	x0, x20
10076647c:     	mov	x1, x23
100766480:     	bl	0x10256fa2c <_BUILTIN_LEN>
100766484:     	mov	x22, x0
100766488:     	ldr	x8, [x23]
10076648c:     	subs	x8, x8, #0x1
100766490:     	str	x8, [x23]
100766494:     	b.eq	0x1007664a0 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x254>
100766498:     	cbnz	x22, 0x1007664b4 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x268>
10076649c:     	b	0x100766668 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x41c>
1007664a0:     	ldr	x8, [x23, #0x8]
1007664a4:     	ldr	x8, [x8, #0x30]
1007664a8:     	mov	x0, x23
1007664ac:     	blr	x8
1007664b0:     	cbz	x22, 0x100766668 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x41c>
1007664b4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007664b8:     	ldr	x0, [x8, #0xa38]
1007664bc:     	ldr	x23, [x0, #0x20]
1007664c0:     	ldrb	w8, [x23, #0xa]
1007664c4:     	cbz	w8, 0x1007665ac <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x360>
1007664c8:     	ldr	w8, [x23, #0xc]
1007664cc:     	cbz	w8, 0x1007664f0 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x2a4>
1007664d0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007664d4:     	ldr	w10, [x9, #0x970]
1007664d8:     	cmp	w8, w10
1007664dc:     	b.ne	0x100766514 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x2c8>
1007664e0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007664e4:     	ldr	x0, [x8, #0xe18]
1007664e8:     	tbz	x0, #0x3f, 0x100766538 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x2ec>
1007664ec:     	b	0x1007665c0 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x374>
1007664f0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007664f4:     	ldr	w8, [x9, #0x96c]
1007664f8:     	add	w10, w8, #0x1
1007664fc:     	str	w10, [x9, #0x96c]
100766500:     	str	w8, [x23, #0xc]
100766504:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100766508:     	ldr	w10, [x9, #0x970]
10076650c:     	cmp	w8, w10
100766510:     	b.eq	0x1007664e0 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x294>
100766514:     	str	w8, [x9, #0x970]
100766518:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
10076651c:     	add	x25, x25, #0xe18
100766520:     	ldr	x1, [x25, #0xe0]
100766524:     	ldr	x2, [x1, #0x18]
100766528:     	mov	x0, x23
10076652c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100766530:     	str	x0, [x25]
100766534:     	tbnz	x0, #0x3f, 0x1007665c0 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x374>
100766538:     	ldrb	w8, [x23, #0x9]
10076653c:     	mov	w9, #0x1                ; =1
100766540:     	lsl	x8, x9, x8
100766544:     	add	x8, x23, x8
100766548:     	add	x8, x8, #0x20
10076654c:     	add	x9, x8, x0, lsl #4
100766550:     	ldr	x1, [x9, #0x8]
100766554:     	cbnz	x1, 0x10076662c <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x3e0>
100766558:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
10076655c:     	add	x25, x25, #0xe18
100766560:     	ldr	x1, [x25, #0xe0]
100766564:     	ldr	x2, [x1, #0x18]
100766568:     	mov	x0, x23
10076656c:     	mov	x23, x8
100766570:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100766574:     	str	x0, [x25]
100766578:     	tbnz	x0, #0x3f, 0x1007665c0 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x374>
10076657c:     	add	x8, x23, x0, lsl #4
100766580:     	ldr	x1, [x8, #0x8]
100766584:     	b	0x1007665bc <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x370>
100766588:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076658c:     	ldr	x2, [x8, #0xec8]
100766590:     	add	x1, sp, #0x10
100766594:     	mov	x0, x20
100766598:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10076659c:     	mov	w1, #0xe                ; =14
1007665a0:     	ldr	x22, [sp, #0x20]
1007665a4:     	cbnz	x22, 0x10076668c <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x440>
1007665a8:     	b	0x1007666fc <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x4b0>
1007665ac:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007665b0:     	ldr	x1, [x8, #0xef8]
1007665b4:     	bl	0x100765908 <_GET_STRING_DICT_VALUE>
1007665b8:     	mov	x1, x0
1007665bc:     	cbnz	x1, 0x10076662c <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x3e0>
1007665c0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007665c4:     	add	x8, x8, #0x390
1007665c8:     	ldr	x0, [x8]
1007665cc:     	adrp	x23, 0x102600000 <__MergedGlobals.136+0xa38>
1007665d0:     	ldr	x1, [x23, #0xef8]
1007665d4:     	ldr	x2, [x1, #0x18]
1007665d8:     	cmn	x2, #0x1
1007665dc:     	b.ne	0x100766608 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x3bc>
1007665e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007665e4:     	ldr	x8, [x8, #0x2c0]
1007665e8:     	ldr	x8, [x8, #0x78]
1007665ec:     	mov	x25, x0
1007665f0:     	mov	x0, x1
1007665f4:     	mov	x26, x1
1007665f8:     	blr	x8
1007665fc:     	mov	x1, x26
100766600:     	mov	x2, x0
100766604:     	mov	x0, x25
100766608:     	ldr	x8, [x0, #0x20]
10076660c:     	ldrb	w8, [x8, #0xa]
100766610:     	cbz	w8, 0x100766968 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x71c>
100766614:     	add	x3, sp, #0x30
100766618:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
10076661c:     	ldr	x8, [sp, #0x30]
100766620:     	cbz	x8, 0x100766978 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x72c>
100766624:     	ldr	x1, [x8]
100766628:     	cbz	x1, 0x100766978 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x72c>
10076662c:     	mov	x0, x22
100766630:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
100766634:     	mov	x23, x0
100766638:     	ldr	x8, [x22]
10076663c:     	subs	x8, x8, #0x1
100766640:     	str	x8, [x22]
100766644:     	b.ne	0x100766658 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x40c>
100766648:     	ldr	x8, [x22, #0x8]
10076664c:     	ldr	x8, [x8, #0x30]
100766650:     	mov	x0, x22
100766654:     	blr	x8
100766658:     	cmp	w23, #0x1
10076665c:     	b.eq	0x1007666bc <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x470>
100766660:     	cmn	w23, #0x1
100766664:     	b.ne	0x1007668f0 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x6a4>
100766668:     	ldr	q0, [x20, #0x60]
10076666c:     	str	q0, [sp, #0x10]
100766670:     	ldr	x8, [x20, #0x70]
100766674:     	str	x8, [sp, #0x20]
100766678:     	stp	xzr, xzr, [x20, #0x68]
10076667c:     	str	xzr, [x20, #0x60]
100766680:     	mov	w1, #0xe                ; =14
100766684:     	ldr	x22, [sp, #0x20]
100766688:     	cbz	x22, 0x1007666fc <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x4b0>
10076668c:     	ldr	x8, [x22, #0x18]
100766690:     	cmp	x8, x21
100766694:     	b.eq	0x100766738 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x4ec>
100766698:     	mov	x0, x21
10076669c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007666a0:     	str	x22, [x0, #0x10]
1007666a4:     	ldr	x8, [x22]
1007666a8:     	add	x8, x8, #0x1
1007666ac:     	str	x8, [x22]
1007666b0:     	ldr	x8, [sp, #0x20]
1007666b4:     	cbnz	x8, 0x10076670c <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x4c0>
1007666b8:     	b	0x100766734 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x4e8>
1007666bc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007666c0:     	ldr	x2, [x8, #0xf00]
1007666c4:     	mov	w8, #0xf                ; =15
1007666c8:     	str	w8, [x21, #0x28]
1007666cc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007666d0:     	ldr	x8, [x8, #0x1e8]
1007666d4:     	ldr	x1, [x8]
1007666d8:     	mov	x0, x20
1007666dc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007666e0:     	str	x0, [sp, #0x10]
1007666e4:     	add	x1, sp, #0x10
1007666e8:     	mov	x0, x20
1007666ec:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007666f0:     	mov	w1, #0xf                ; =15
1007666f4:     	ldr	x22, [sp, #0x20]
1007666f8:     	cbnz	x22, 0x10076668c <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x440>
1007666fc:     	mov	x0, x21
100766700:     	bl	0x102443930 <_MAKE_TRACEBACK>
100766704:     	ldr	x8, [sp, #0x20]
100766708:     	cbz	x8, 0x100766734 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x4e8>
10076670c:     	ldr	x9, [x8]
100766710:     	subs	x9, x9, #0x1
100766714:     	str	x9, [x8]
100766718:     	b.ne	0x100766734 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x4e8>
10076671c:     	ldr	x9, [x8, #0x8]
100766720:     	ldr	x9, [x9, #0x30]
100766724:     	mov	x22, x0
100766728:     	mov	x0, x8
10076672c:     	blr	x9
100766730:     	mov	x0, x22
100766734:     	str	x0, [sp, #0x20]
100766738:     	str	x19, [sp]
10076673c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100766740:     	add	x1, x1, #0xb26
100766744:     	mov	x0, x21
100766748:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10076674c:     	ldr	x0, [x24, #0xe08]
100766750:     	cmp	x21, x0
100766754:     	b.ne	0x100766778 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x52c>
100766758:     	ldr	x8, [x0]
10076675c:     	subs	x8, x8, #0x1
100766760:     	str	x8, [x0]
100766764:     	b.ne	0x100766774 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x528>
100766768:     	ldr	x8, [x0, #0x8]
10076676c:     	ldr	x8, [x8, #0x30]
100766770:     	blr	x8
100766774:     	str	xzr, [x24, #0xe08]
100766778:     	ldr	x8, [x20, #0x38]
10076677c:     	ldr	x9, [x8, #0x8]
100766780:     	ldp	x21, x9, [x9, #0x28]
100766784:     	str	x9, [x8, #0x8]
100766788:     	mov	w8, #-0x1               ; =-1
10076678c:     	str	w8, [x21, #0x40]
100766790:     	ldr	x0, [x21, #0x10]
100766794:     	cbz	x0, 0x1007667ac <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x560>
100766798:     	str	xzr, [x21, #0x10]
10076679c:     	ldr	x8, [x0]
1007667a0:     	subs	x8, x8, #0x1
1007667a4:     	str	x8, [x0]
1007667a8:     	b.eq	0x100766850 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x604>
1007667ac:     	ldr	x8, [x21]
1007667b0:     	subs	x8, x8, #0x1
1007667b4:     	str	x8, [x21]
1007667b8:     	b.eq	0x10076686c <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x620>
1007667bc:     	str	xzr, [x21, #0x88]
1007667c0:     	ldr	x8, [x19]
1007667c4:     	subs	x8, x8, #0x1
1007667c8:     	str	x8, [x19]
1007667cc:     	b.eq	0x100766890 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x644>
1007667d0:     	ldr	x8, [sp, #0x20]
1007667d4:     	ldp	x0, x21, [x20, #0x60]
1007667d8:     	ldr	x19, [x20, #0x70]
1007667dc:     	ldr	q0, [sp, #0x10]
1007667e0:     	str	q0, [x20, #0x60]
1007667e4:     	str	x8, [x20, #0x70]
1007667e8:     	cbz	x0, 0x100766808 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x5bc>
1007667ec:     	ldr	x8, [x0]
1007667f0:     	subs	x8, x8, #0x1
1007667f4:     	str	x8, [x0]
1007667f8:     	b.ne	0x100766808 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x5bc>
1007667fc:     	ldr	x8, [x0, #0x8]
100766800:     	ldr	x8, [x8, #0x30]
100766804:     	blr	x8
100766808:     	cbz	x21, 0x10076681c <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x5d0>
10076680c:     	ldr	x8, [x21]
100766810:     	subs	x8, x8, #0x1
100766814:     	str	x8, [x21]
100766818:     	b.eq	0x1007668a4 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x658>
10076681c:     	cbz	x19, 0x1007668b8 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x66c>
100766820:     	mov	x20, #0x0               ; =0
100766824:     	mov	x0, #0x0                ; =0
100766828:     	ldr	x8, [x19]
10076682c:     	subs	x8, x8, #0x1
100766830:     	str	x8, [x19]
100766834:     	b.ne	0x1007668bc <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x670>
100766838:     	ldr	x8, [x19, #0x8]
10076683c:     	ldr	x8, [x8, #0x30]
100766840:     	mov	x0, x19
100766844:     	blr	x8
100766848:     	mov	x0, x20
10076684c:     	b	0x1007668bc <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x670>
100766850:     	ldr	x8, [x0, #0x8]
100766854:     	ldr	x8, [x8, #0x30]
100766858:     	blr	x8
10076685c:     	ldr	x8, [x21]
100766860:     	subs	x8, x8, #0x1
100766864:     	str	x8, [x21]
100766868:     	b.ne	0x1007667bc <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x570>
10076686c:     	ldr	x8, [x21, #0x8]
100766870:     	ldr	x8, [x8, #0x30]
100766874:     	mov	x0, x21
100766878:     	blr	x8
10076687c:     	str	xzr, [x21, #0x88]
100766880:     	ldr	x8, [x19]
100766884:     	subs	x8, x8, #0x1
100766888:     	str	x8, [x19]
10076688c:     	b.ne	0x1007667d0 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x584>
100766890:     	ldr	x8, [x19, #0x8]
100766894:     	ldr	x8, [x8, #0x30]
100766898:     	mov	x0, x19
10076689c:     	blr	x8
1007668a0:     	b	0x1007667d0 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x584>
1007668a4:     	ldr	x8, [x21, #0x8]
1007668a8:     	ldr	x8, [x8, #0x30]
1007668ac:     	mov	x0, x21
1007668b0:     	blr	x8
1007668b4:     	cbnz	x19, 0x100766820 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x5d4>
1007668b8:     	mov	x0, #0x0                ; =0
1007668bc:     	ldr	x8, [sp, #0x38]
1007668c0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007668c4:     	ldr	x9, [x9, #0x10]
1007668c8:     	ldr	x9, [x9]
1007668cc:     	cmp	x9, x8
1007668d0:     	b.ne	0x1007669b8 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x76c>
1007668d4:     	ldp	x29, x30, [sp, #0x80]
1007668d8:     	ldp	x20, x19, [sp, #0x70]
1007668dc:     	ldp	x22, x21, [sp, #0x60]
1007668e0:     	ldp	x24, x23, [sp, #0x50]
1007668e4:     	ldp	x26, x25, [sp, #0x40]
1007668e8:     	add	sp, sp, #0x90
1007668ec:     	ret
1007668f0:     	ldr	x8, [x20, #0x38]
1007668f4:     	ldr	x9, [x8, #0x8]
1007668f8:     	ldp	x20, x9, [x9, #0x28]
1007668fc:     	str	x9, [x8, #0x8]
100766900:     	mov	w8, #-0x1               ; =-1
100766904:     	str	w8, [x20, #0x40]
100766908:     	ldr	x0, [x20, #0x10]
10076690c:     	cbz	x0, 0x100766930 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x6e4>
100766910:     	str	xzr, [x20, #0x10]
100766914:     	ldr	x8, [x0]
100766918:     	subs	x8, x8, #0x1
10076691c:     	str	x8, [x0]
100766920:     	b.ne	0x100766930 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x6e4>
100766924:     	ldr	x8, [x0, #0x8]
100766928:     	ldr	x8, [x8, #0x30]
10076692c:     	blr	x8
100766930:     	ldr	x8, [x20]
100766934:     	subs	x8, x8, #0x1
100766938:     	str	x8, [x20]
10076693c:     	b.ne	0x100766950 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x704>
100766940:     	ldr	x8, [x20, #0x8]
100766944:     	ldr	x8, [x8, #0x30]
100766948:     	mov	x0, x20
10076694c:     	blr	x8
100766950:     	str	xzr, [x20, #0x88]
100766954:     	ldr	x8, [x19]
100766958:     	mov	x20, x19
10076695c:     	mov	x0, x19
100766960:     	cbnz	x8, 0x1007668bc <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x670>
100766964:     	b	0x100766838 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x5ec>
100766968:     	add	x3, sp, #0x30
10076696c:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100766970:     	ldr	x8, [sp, #0x30]
100766974:     	cbnz	x8, 0x100766624 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x3d8>
100766978:     	ldr	x2, [x23, #0xef8]
10076697c:     	add	x1, sp, #0x10
100766980:     	mov	x0, x20
100766984:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100766988:     	ldr	x8, [x22]
10076698c:     	subs	x8, x8, #0x1
100766990:     	str	x8, [x22]
100766994:     	b.ne	0x100766680 <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x434>
100766998:     	ldr	x8, [x22, #0x8]
10076699c:     	ldr	x8, [x8, #0x30]
1007669a0:     	mov	x0, x22
1007669a4:     	blr	x8
1007669a8:     	mov	w1, #0xe                ; =14
1007669ac:     	ldr	x22, [sp, #0x20]
1007669b0:     	cbnz	x22, 0x10076668c <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x440>
1007669b4:     	b	0x1007666fc <_impl_backend$services$canvas_mcp_broker$$$function__1_bounded_json+0x4b0>
1007669b8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100766ae0 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result>:
100766ae0:     	sub	sp, sp, #0xa0
100766ae4:     	stp	x28, x27, [sp, #0x40]
100766ae8:     	stp	x26, x25, [sp, #0x50]
100766aec:     	stp	x24, x23, [sp, #0x60]
100766af0:     	stp	x22, x21, [sp, #0x70]
100766af4:     	stp	x20, x19, [sp, #0x80]
100766af8:     	stp	x29, x30, [sp, #0x90]
100766afc:     	add	x29, sp, #0x90
100766b00:     	mov	x21, x0
100766b04:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100766b08:     	ldr	x8, [x8, #0x10]
100766b0c:     	ldr	x8, [x8]
100766b10:     	str	x8, [sp, #0x38]
100766b14:     	ldp	x20, x19, [x2]
100766b18:     	stp	xzr, xzr, [sp, #0x10]
100766b1c:     	str	xzr, [sp, #0x20]
100766b20:     	adrp	x28, 0x102600000 <__MergedGlobals.136+0xa38>
100766b24:     	ldr	x22, [x28, #0xe20]
100766b28:     	cbz	x22, 0x100766b68 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x88>
100766b2c:     	ldr	x8, [x22]
100766b30:     	cmp	x8, #0x2
100766b34:     	b.lt	0x100766b44 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x64>
100766b38:     	sub	x8, x8, #0x1
100766b3c:     	str	x8, [x22]
100766b40:     	b	0x100766b68 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x88>
100766b44:     	ldr	x9, [x22, #0x10]
100766b48:     	cbz	x9, 0x100766b90 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0xb0>
100766b4c:     	subs	x8, x8, #0x1
100766b50:     	str	x8, [x22]
100766b54:     	b.ne	0x100766b68 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x88>
100766b58:     	ldr	x8, [x22, #0x8]
100766b5c:     	ldr	x8, [x8, #0x30]
100766b60:     	mov	x0, x22
100766b64:     	blr	x8
100766b68:     	adrp	x23, 0x102600000 <__MergedGlobals.136+0xa38>
100766b6c:     	add	x23, x23, #0xe00
100766b70:     	ldr	x1, [x23]
100766b74:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100766b78:     	ldr	x2, [x8, #0xa30]
100766b7c:     	mov	x0, x21
100766b80:     	mov	w3, #0x10               ; =16
100766b84:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100766b88:     	mov	x22, x0
100766b8c:     	str	x0, [x23, #0x20]
100766b90:     	ldr	x9, [x21, #0x38]
100766b94:     	add	x10, x22, #0x58
100766b98:     	ldr	x8, [x9, #0x8]
100766b9c:     	str	x8, [x22, #0x88]
100766ba0:     	str	x10, [x9, #0x8]
100766ba4:     	cbz	x8, 0x100766bf0 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x110>
100766ba8:     	ldrb	w9, [x8, #0x45]
100766bac:     	cmp	w9, #0x1
100766bb0:     	b.eq	0x100766bd0 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0xf0>
100766bb4:     	ldr	x9, [x8, #0x38]
100766bb8:     	ldr	x10, [x8, #0x20]
100766bbc:     	ldrsw	x11, [x10, #0xa8]
100766bc0:     	add	x10, x10, x11, lsl #1
100766bc4:     	add	x10, x10, #0xb8
100766bc8:     	cmp	x9, x10
100766bcc:     	b.lo	0x100766bf0 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x110>
100766bd0:     	ldr	x9, [x22, #0x80]
100766bd4:     	cbz	x9, 0x100766bf0 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x110>
100766bd8:     	ldr	x8, [x8, #0x28]
100766bdc:     	str	x8, [x9, #0x10]
100766be0:     	cbz	x8, 0x100766bf0 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x110>
100766be4:     	ldr	x9, [x8]
100766be8:     	add	x9, x9, #0x1
100766bec:     	str	x9, [x8]
100766bf0:     	str	wzr, [x22, #0x40]
100766bf4:     	ldr	x8, [x22]
100766bf8:     	add	x8, x8, #0x1
100766bfc:     	adrp	x27, 0x102600000 <__MergedGlobals.136+0xa38>
100766c00:     	add	x27, x27, #0xf08
100766c04:     	str	x8, [x22]
100766c08:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100766c0c:     	add	x8, x8, #0xf78
100766c10:     	ldr	x25, [x8, #0x298]
100766c14:     	ldp	x24, x26, [x27]
100766c18:     	mov	w0, #0x2                ; =2
100766c1c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100766c20:     	mov	x23, x0
100766c24:     	mov	x1, x25
100766c28:     	mov	x2, x26
100766c2c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100766c30:     	ldr	x25, [x27, #0x8]
100766c34:     	bl	0x1007669bc <_module_var_accessor_backend$services$canvas_mcp_broker$json>
100766c38:     	cbz	x0, 0x100766e58 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x378>
100766c3c:     	mov	x1, x0
100766c40:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100766c44:     	ldr	x2, [x8, #0xed0]
100766c48:     	mov	x0, x21
100766c4c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100766c50:     	cbz	x0, 0x100766da0 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x2c0>
100766c54:     	mov	x27, x0
100766c58:     	mov	w8, #0x14               ; =20
100766c5c:     	str	w8, [x22, #0x28]
100766c60:     	str	x20, [sp, #0x30]
100766c64:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100766c68:     	add	x8, x8, #0xf18
100766c6c:     	ldp	x9, x4, [x8]
100766c70:     	add	x2, sp, #0x30
100766c74:     	add	x3, x9, #0x18
100766c78:     	mov	x0, x21
100766c7c:     	mov	x1, x27
100766c80:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100766c84:     	mov	x26, x0
100766c88:     	ldr	x8, [x27]
100766c8c:     	subs	x8, x8, #0x1
100766c90:     	str	x8, [x27]
100766c94:     	b.eq	0x100766d8c <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x2ac>
100766c98:     	cbz	x26, 0x100766da0 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x2c0>
100766c9c:     	mov	x0, x23
100766ca0:     	mov	x1, x25
100766ca4:     	mov	x2, x26
100766ca8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100766cac:     	ldr	x8, [x26]
100766cb0:     	subs	x8, x8, #0x1
100766cb4:     	str	x8, [x26]
100766cb8:     	b.ne	0x100766ccc <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x1ec>
100766cbc:     	ldr	x8, [x26, #0x8]
100766cc0:     	ldr	x8, [x8, #0x30]
100766cc4:     	mov	x0, x26
100766cc8:     	blr	x8
100766ccc:     	mov	x0, x21
100766cd0:     	mov	w1, #0x1                ; =1
100766cd4:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100766cd8:     	mov	x25, x0
100766cdc:     	ldr	x8, [x0, #0x18]
100766ce0:     	str	x23, [x8]
100766ce4:     	mov	w0, #0x2                ; =2
100766ce8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100766cec:     	mov	x22, x0
100766cf0:     	mov	x1, x24
100766cf4:     	mov	x2, x25
100766cf8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100766cfc:     	ldr	x8, [x25]
100766d00:     	subs	x8, x8, #0x1
100766d04:     	str	x8, [x25]
100766d08:     	b.ne	0x100766d1c <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x23c>
100766d0c:     	ldr	x8, [x25, #0x8]
100766d10:     	ldr	x8, [x8, #0x30]
100766d14:     	mov	x0, x25
100766d18:     	blr	x8
100766d1c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100766d20:     	ldr	x1, [x8, #0xf28]
100766d24:     	mov	x0, x22
100766d28:     	mov	x2, x19
100766d2c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100766d30:     	ldr	x8, [x21, #0x38]
100766d34:     	ldr	x9, [x8, #0x8]
100766d38:     	ldp	x21, x9, [x9, #0x28]
100766d3c:     	str	x9, [x8, #0x8]
100766d40:     	mov	w8, #-0x1               ; =-1
100766d44:     	str	w8, [x21, #0x40]
100766d48:     	ldr	x0, [x21, #0x10]
100766d4c:     	cbz	x0, 0x100766d64 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x284>
100766d50:     	str	xzr, [x21, #0x10]
100766d54:     	ldr	x8, [x0]
100766d58:     	subs	x8, x8, #0x1
100766d5c:     	str	x8, [x0]
100766d60:     	b.eq	0x100766e04 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x324>
100766d64:     	ldr	x8, [x21]
100766d68:     	subs	x8, x8, #0x1
100766d6c:     	str	x8, [x21]
100766d70:     	b.eq	0x100766e20 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x340>
100766d74:     	str	xzr, [x21, #0x88]
100766d78:     	ldr	x8, [x20]
100766d7c:     	subs	x8, x8, #0x1
100766d80:     	str	x8, [x20]
100766d84:     	b.ne	0x100766fe0 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x500>
100766d88:     	b	0x100766e44 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x364>
100766d8c:     	ldr	x8, [x27, #0x8]
100766d90:     	ldr	x8, [x8, #0x30]
100766d94:     	mov	x0, x27
100766d98:     	blr	x8
100766d9c:     	cbnz	x26, 0x100766c9c <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x1bc>
100766da0:     	ldr	q0, [x21, #0x60]
100766da4:     	str	q0, [sp, #0x10]
100766da8:     	ldr	x8, [x21, #0x70]
100766dac:     	str	x8, [sp, #0x20]
100766db0:     	stp	xzr, xzr, [x21, #0x68]
100766db4:     	str	xzr, [x21, #0x60]
100766db8:     	ldr	x8, [x23]
100766dbc:     	subs	x8, x8, #0x1
100766dc0:     	str	x8, [x23]
100766dc4:     	b.eq	0x100766e7c <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x39c>
100766dc8:     	ldr	x23, [sp, #0x20]
100766dcc:     	cbz	x23, 0x100766e94 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x3b4>
100766dd0:     	ldr	x8, [x23, #0x18]
100766dd4:     	cmp	x8, x22
100766dd8:     	b.eq	0x100766ed4 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x3f4>
100766ddc:     	mov	x0, x22
100766de0:     	mov	w1, #0x14               ; =20
100766de4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100766de8:     	str	x23, [x0, #0x10]
100766dec:     	ldr	x8, [x23]
100766df0:     	add	x8, x8, #0x1
100766df4:     	str	x8, [x23]
100766df8:     	ldr	x8, [sp, #0x20]
100766dfc:     	cbnz	x8, 0x100766ea8 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x3c8>
100766e00:     	b	0x100766ed0 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x3f0>
100766e04:     	ldr	x8, [x0, #0x8]
100766e08:     	ldr	x8, [x8, #0x30]
100766e0c:     	blr	x8
100766e10:     	ldr	x8, [x21]
100766e14:     	subs	x8, x8, #0x1
100766e18:     	str	x8, [x21]
100766e1c:     	b.ne	0x100766d74 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x294>
100766e20:     	ldr	x8, [x21, #0x8]
100766e24:     	ldr	x8, [x8, #0x30]
100766e28:     	mov	x0, x21
100766e2c:     	blr	x8
100766e30:     	str	xzr, [x21, #0x88]
100766e34:     	ldr	x8, [x20]
100766e38:     	subs	x8, x8, #0x1
100766e3c:     	str	x8, [x20]
100766e40:     	b.ne	0x100766fe0 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x500>
100766e44:     	ldr	x8, [x20, #0x8]
100766e48:     	ldr	x8, [x8, #0x30]
100766e4c:     	mov	x0, x20
100766e50:     	blr	x8
100766e54:     	b	0x100766fe0 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x500>
100766e58:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100766e5c:     	ldr	x2, [x8, #0xec8]
100766e60:     	add	x1, sp, #0x10
100766e64:     	mov	x0, x21
100766e68:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100766e6c:     	ldr	x8, [x23]
100766e70:     	subs	x8, x8, #0x1
100766e74:     	str	x8, [x23]
100766e78:     	b.ne	0x100766dc8 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x2e8>
100766e7c:     	ldr	x8, [x23, #0x8]
100766e80:     	ldr	x8, [x8, #0x30]
100766e84:     	mov	x0, x23
100766e88:     	blr	x8
100766e8c:     	ldr	x23, [sp, #0x20]
100766e90:     	cbnz	x23, 0x100766dd0 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x2f0>
100766e94:     	mov	x0, x22
100766e98:     	mov	w1, #0x14               ; =20
100766e9c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100766ea0:     	ldr	x8, [sp, #0x20]
100766ea4:     	cbz	x8, 0x100766ed0 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x3f0>
100766ea8:     	ldr	x9, [x8]
100766eac:     	subs	x9, x9, #0x1
100766eb0:     	str	x9, [x8]
100766eb4:     	b.ne	0x100766ed0 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x3f0>
100766eb8:     	ldr	x9, [x8, #0x8]
100766ebc:     	ldr	x9, [x9, #0x30]
100766ec0:     	mov	x23, x0
100766ec4:     	mov	x0, x8
100766ec8:     	blr	x9
100766ecc:     	mov	x0, x23
100766ed0:     	str	x0, [sp, #0x20]
100766ed4:     	stp	x20, x19, [sp]
100766ed8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100766edc:     	add	x1, x1, #0x9e6
100766ee0:     	mov	x0, x22
100766ee4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100766ee8:     	ldr	x0, [x28, #0xe20]
100766eec:     	cmp	x22, x0
100766ef0:     	b.ne	0x100766f14 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x434>
100766ef4:     	ldr	x8, [x0]
100766ef8:     	subs	x8, x8, #0x1
100766efc:     	str	x8, [x0]
100766f00:     	b.ne	0x100766f10 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x430>
100766f04:     	ldr	x8, [x0, #0x8]
100766f08:     	ldr	x8, [x8, #0x30]
100766f0c:     	blr	x8
100766f10:     	str	xzr, [x28, #0xe20]
100766f14:     	ldr	x8, [x21, #0x38]
100766f18:     	ldr	x9, [x8, #0x8]
100766f1c:     	ldp	x22, x9, [x9, #0x28]
100766f20:     	str	x9, [x8, #0x8]
100766f24:     	mov	w8, #-0x1               ; =-1
100766f28:     	str	w8, [x22, #0x40]
100766f2c:     	ldr	x0, [x22, #0x10]
100766f30:     	cbz	x0, 0x100766f48 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x468>
100766f34:     	str	xzr, [x22, #0x10]
100766f38:     	ldr	x8, [x0]
100766f3c:     	subs	x8, x8, #0x1
100766f40:     	str	x8, [x0]
100766f44:     	b.eq	0x10076703c <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x55c>
100766f48:     	ldr	x8, [x22]
100766f4c:     	subs	x8, x8, #0x1
100766f50:     	str	x8, [x22]
100766f54:     	b.eq	0x100767058 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x578>
100766f58:     	str	xzr, [x22, #0x88]
100766f5c:     	ldr	x8, [x20]
100766f60:     	subs	x8, x8, #0x1
100766f64:     	str	x8, [x20]
100766f68:     	b.eq	0x10076707c <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x59c>
100766f6c:     	ldr	x8, [x19]
100766f70:     	subs	x8, x8, #0x1
100766f74:     	str	x8, [x19]
100766f78:     	b.eq	0x10076709c <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x5bc>
100766f7c:     	ldr	x8, [sp, #0x20]
100766f80:     	ldp	x0, x20, [x21, #0x60]
100766f84:     	ldr	x19, [x21, #0x70]
100766f88:     	ldr	q0, [sp, #0x10]
100766f8c:     	str	q0, [x21, #0x60]
100766f90:     	str	x8, [x21, #0x70]
100766f94:     	cbz	x0, 0x100766fb4 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x4d4>
100766f98:     	ldr	x8, [x0]
100766f9c:     	subs	x8, x8, #0x1
100766fa0:     	str	x8, [x0]
100766fa4:     	b.ne	0x100766fb4 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x4d4>
100766fa8:     	ldr	x8, [x0, #0x8]
100766fac:     	ldr	x8, [x8, #0x30]
100766fb0:     	blr	x8
100766fb4:     	cbz	x20, 0x100766fd8 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x4f8>
100766fb8:     	ldr	x8, [x20]
100766fbc:     	subs	x8, x8, #0x1
100766fc0:     	str	x8, [x20]
100766fc4:     	b.ne	0x100766fd8 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x4f8>
100766fc8:     	ldr	x8, [x20, #0x8]
100766fcc:     	ldr	x8, [x8, #0x30]
100766fd0:     	mov	x0, x20
100766fd4:     	blr	x8
100766fd8:     	mov	x22, #0x0               ; =0
100766fdc:     	cbz	x19, 0x100767000 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x520>
100766fe0:     	ldr	x8, [x19]
100766fe4:     	subs	x8, x8, #0x1
100766fe8:     	str	x8, [x19]
100766fec:     	b.ne	0x100767000 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x520>
100766ff0:     	ldr	x8, [x19, #0x8]
100766ff4:     	ldr	x8, [x8, #0x30]
100766ff8:     	mov	x0, x19
100766ffc:     	blr	x8
100767000:     	ldr	x8, [sp, #0x38]
100767004:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100767008:     	ldr	x9, [x9, #0x10]
10076700c:     	ldr	x9, [x9]
100767010:     	cmp	x9, x8
100767014:     	b.ne	0x1007670b0 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x5d0>
100767018:     	mov	x0, x22
10076701c:     	ldp	x29, x30, [sp, #0x90]
100767020:     	ldp	x20, x19, [sp, #0x80]
100767024:     	ldp	x22, x21, [sp, #0x70]
100767028:     	ldp	x24, x23, [sp, #0x60]
10076702c:     	ldp	x26, x25, [sp, #0x50]
100767030:     	ldp	x28, x27, [sp, #0x40]
100767034:     	add	sp, sp, #0xa0
100767038:     	ret
10076703c:     	ldr	x8, [x0, #0x8]
100767040:     	ldr	x8, [x8, #0x30]
100767044:     	blr	x8
100767048:     	ldr	x8, [x22]
10076704c:     	subs	x8, x8, #0x1
100767050:     	str	x8, [x22]
100767054:     	b.ne	0x100766f58 <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x478>
100767058:     	ldr	x8, [x22, #0x8]
10076705c:     	ldr	x8, [x8, #0x30]
100767060:     	mov	x0, x22
100767064:     	blr	x8
100767068:     	str	xzr, [x22, #0x88]
10076706c:     	ldr	x8, [x20]
100767070:     	subs	x8, x8, #0x1
100767074:     	str	x8, [x20]
100767078:     	b.ne	0x100766f6c <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x48c>
10076707c:     	ldr	x8, [x20, #0x8]
100767080:     	ldr	x8, [x8, #0x30]
100767084:     	mov	x0, x20
100767088:     	blr	x8
10076708c:     	ldr	x8, [x19]
100767090:     	subs	x8, x8, #0x1
100767094:     	str	x8, [x19]
100767098:     	b.ne	0x100766f7c <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x49c>
10076709c:     	ldr	x8, [x19, #0x8]
1007670a0:     	ldr	x8, [x8, #0x30]
1007670a4:     	mov	x0, x19
1007670a8:     	blr	x8
1007670ac:     	b	0x100766f7c <_impl_backend$services$canvas_mcp_broker$$$function__2_tool_result+0x49c>
1007670b0:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001007670b4 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__>:
1007670b4:     	sub	sp, sp, #0xb0
1007670b8:     	stp	x28, x27, [sp, #0x50]
1007670bc:     	stp	x26, x25, [sp, #0x60]
1007670c0:     	stp	x24, x23, [sp, #0x70]
1007670c4:     	stp	x22, x21, [sp, #0x80]
1007670c8:     	stp	x20, x19, [sp, #0x90]
1007670cc:     	stp	x29, x30, [sp, #0xa0]
1007670d0:     	add	x29, sp, #0xa0
1007670d4:     	mov	x22, x0
1007670d8:     	ldp	x24, x23, [x2]
1007670dc:     	ldp	x21, x20, [x2, #0x10]
1007670e0:     	ldr	x19, [x2, #0x20]
1007670e4:     	stp	xzr, xzr, [sp, #0x30]
1007670e8:     	str	xzr, [sp, #0x40]
1007670ec:     	adrp	x27, 0x102600000 <__MergedGlobals.136+0xa38>
1007670f0:     	ldr	x25, [x27, #0xe30]
1007670f4:     	cbz	x25, 0x100767134 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x80>
1007670f8:     	ldr	x8, [x25]
1007670fc:     	cmp	x8, #0x2
100767100:     	b.lt	0x100767110 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x5c>
100767104:     	sub	x8, x8, #0x1
100767108:     	str	x8, [x25]
10076710c:     	b	0x100767134 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x80>
100767110:     	ldr	x9, [x25, #0x10]
100767114:     	cbz	x9, 0x10076715c <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0xa8>
100767118:     	subs	x8, x8, #0x1
10076711c:     	str	x8, [x25]
100767120:     	b.ne	0x100767134 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x80>
100767124:     	ldr	x8, [x25, #0x8]
100767128:     	ldr	x8, [x8, #0x30]
10076712c:     	mov	x0, x25
100767130:     	blr	x8
100767134:     	adrp	x26, 0x102600000 <__MergedGlobals.136+0xa38>
100767138:     	add	x26, x26, #0xda0
10076713c:     	ldr	x1, [x26]
100767140:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100767144:     	ldr	x2, [x8, #0xa30]
100767148:     	mov	x0, x22
10076714c:     	mov	w3, #0x28               ; =40
100767150:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100767154:     	mov	x25, x0
100767158:     	str	x0, [x26, #0x90]
10076715c:     	ldr	x9, [x22, #0x38]
100767160:     	add	x10, x25, #0x58
100767164:     	ldr	x8, [x9, #0x8]
100767168:     	str	x8, [x25, #0x88]
10076716c:     	str	x10, [x9, #0x8]
100767170:     	cbz	x8, 0x1007671bc <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x108>
100767174:     	ldrb	w9, [x8, #0x45]
100767178:     	cmp	w9, #0x1
10076717c:     	b.eq	0x10076719c <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0xe8>
100767180:     	ldr	x9, [x8, #0x38]
100767184:     	ldr	x10, [x8, #0x20]
100767188:     	ldrsw	x11, [x10, #0xa8]
10076718c:     	add	x10, x10, x11, lsl #1
100767190:     	add	x10, x10, #0xb8
100767194:     	cmp	x9, x10
100767198:     	b.lo	0x1007671bc <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x108>
10076719c:     	ldr	x9, [x25, #0x80]
1007671a0:     	cbz	x9, 0x1007671bc <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x108>
1007671a4:     	ldr	x8, [x8, #0x28]
1007671a8:     	str	x8, [x9, #0x10]
1007671ac:     	cbz	x8, 0x1007671bc <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x108>
1007671b0:     	ldr	x9, [x8]
1007671b4:     	add	x9, x9, #0x1
1007671b8:     	str	x9, [x8]
1007671bc:     	str	wzr, [x25, #0x40]
1007671c0:     	ldr	x8, [x25]
1007671c4:     	add	x8, x8, #0x1
1007671c8:     	str	x8, [x25]
1007671cc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007671d0:     	ldr	x2, [x8, #0xf30]
1007671d4:     	mov	x0, x22
1007671d8:     	mov	x1, x24
1007671dc:     	mov	x3, x23
1007671e0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1007671e4:     	tbz	w0, #0x0, 0x1007672b0 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x1fc>
1007671e8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007671ec:     	ldr	x2, [x8, #0xf38]
1007671f0:     	mov	x0, x22
1007671f4:     	mov	x1, x24
1007671f8:     	mov	x3, x21
1007671fc:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100767200:     	tbz	w0, #0x0, 0x1007672d0 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x21c>
100767204:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100767208:     	ldr	x2, [x8, #0xf40]
10076720c:     	mov	x0, x22
100767210:     	mov	x1, x24
100767214:     	mov	x3, x20
100767218:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10076721c:     	tbz	w0, #0x0, 0x1007672f0 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x23c>
100767220:     	bl	0x1007679fc <_module_var_accessor_backend$services$canvas_mcp_broker$threading>
100767224:     	cbz	x0, 0x100767988 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x8d4>
100767228:     	mov	x1, x0
10076722c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100767230:     	ldr	x2, [x8, #0xf50]
100767234:     	mov	x0, x22
100767238:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076723c:     	cbz	x0, 0x100767310 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x25c>
100767240:     	mov	x26, x0
100767244:     	bl	0x1007679fc <_module_var_accessor_backend$services$canvas_mcp_broker$threading>
100767248:     	cbz	x0, 0x1007679a4 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x8f0>
10076724c:     	mov	x1, x0
100767250:     	mov	w27, #0x1c              ; =28
100767254:     	str	w27, [x25, #0x28]
100767258:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076725c:     	ldr	x2, [x8, #0xf58]
100767260:     	mov	x0, x22
100767264:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100767268:     	cbz	x0, 0x100767330 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x27c>
10076726c:     	mov	x28, x0
100767270:     	str	w27, [x25, #0x28]
100767274:     	mov	x0, x22
100767278:     	mov	x1, x26
10076727c:     	mov	x2, x28
100767280:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100767284:     	mov	x27, x0
100767288:     	ldr	x8, [x26]
10076728c:     	subs	x8, x8, #0x1
100767290:     	str	x8, [x26]
100767294:     	b.eq	0x10076736c <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x2b8>
100767298:     	ldr	x8, [x28]
10076729c:     	subs	x8, x8, #0x1
1007672a0:     	str	x8, [x28]
1007672a4:     	b.eq	0x10076738c <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x2d8>
1007672a8:     	cbnz	x27, 0x1007673a0 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x2ec>
1007672ac:     	b	0x100767560 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4ac>
1007672b0:     	ldr	q0, [x22, #0x60]
1007672b4:     	str	q0, [sp, #0x30]
1007672b8:     	ldr	x8, [x22, #0x70]
1007672bc:     	str	x8, [sp, #0x40]
1007672c0:     	stp	xzr, xzr, [x22, #0x68]
1007672c4:     	str	xzr, [x22, #0x60]
1007672c8:     	mov	w1, #0x19               ; =25
1007672cc:     	b	0x100767580 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4cc>
1007672d0:     	ldr	q0, [x22, #0x60]
1007672d4:     	str	q0, [sp, #0x30]
1007672d8:     	ldr	x8, [x22, #0x70]
1007672dc:     	str	x8, [sp, #0x40]
1007672e0:     	stp	xzr, xzr, [x22, #0x68]
1007672e4:     	str	xzr, [x22, #0x60]
1007672e8:     	mov	w1, #0x1a               ; =26
1007672ec:     	b	0x100767580 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4cc>
1007672f0:     	ldr	q0, [x22, #0x60]
1007672f4:     	str	q0, [sp, #0x30]
1007672f8:     	ldr	x8, [x22, #0x70]
1007672fc:     	str	x8, [sp, #0x40]
100767300:     	stp	xzr, xzr, [x22, #0x68]
100767304:     	str	xzr, [x22, #0x60]
100767308:     	mov	w1, #0x1b               ; =27
10076730c:     	b	0x100767580 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4cc>
100767310:     	ldr	q0, [x22, #0x60]
100767314:     	str	q0, [sp, #0x30]
100767318:     	ldr	x8, [x22, #0x70]
10076731c:     	str	x8, [sp, #0x40]
100767320:     	stp	xzr, xzr, [x22, #0x68]
100767324:     	str	xzr, [x22, #0x60]
100767328:     	mov	w1, #0x1c               ; =28
10076732c:     	b	0x100767580 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4cc>
100767330:     	ldr	q0, [x22, #0x60]
100767334:     	str	q0, [sp, #0x30]
100767338:     	ldr	x8, [x22, #0x70]
10076733c:     	str	x8, [sp, #0x40]
100767340:     	stp	xzr, xzr, [x22, #0x68]
100767344:     	str	xzr, [x22, #0x60]
100767348:     	ldr	x8, [x26]
10076734c:     	subs	x8, x8, #0x1
100767350:     	str	x8, [x26]
100767354:     	b.ne	0x100767578 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4c4>
100767358:     	ldr	x8, [x26, #0x8]
10076735c:     	ldr	x8, [x8, #0x30]
100767360:     	mov	x0, x26
100767364:     	blr	x8
100767368:     	b	0x100767578 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4c4>
10076736c:     	ldr	x8, [x26, #0x8]
100767370:     	ldr	x8, [x8, #0x30]
100767374:     	mov	x0, x26
100767378:     	blr	x8
10076737c:     	ldr	x8, [x28]
100767380:     	subs	x8, x8, #0x1
100767384:     	str	x8, [x28]
100767388:     	b.ne	0x1007672a8 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x1f4>
10076738c:     	ldr	x8, [x28, #0x8]
100767390:     	ldr	x8, [x8, #0x30]
100767394:     	mov	x0, x28
100767398:     	blr	x8
10076739c:     	cbz	x27, 0x100767560 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4ac>
1007673a0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007673a4:     	ldr	x2, [x8, #0xf60]
1007673a8:     	mov	x0, x22
1007673ac:     	mov	x1, x24
1007673b0:     	mov	x3, x27
1007673b4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1007673b8:     	mov	x26, x0
1007673bc:     	ldr	x8, [x27]
1007673c0:     	subs	x8, x8, #0x1
1007673c4:     	str	x8, [x27]
1007673c8:     	b.ne	0x1007673dc <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x328>
1007673cc:     	ldr	x8, [x27, #0x8]
1007673d0:     	ldr	x8, [x8, #0x30]
1007673d4:     	mov	x0, x27
1007673d8:     	blr	x8
1007673dc:     	tbz	w26, #0x0, 0x100767560 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4ac>
1007673e0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007673e4:     	ldr	x2, [x8, #0xf68]
1007673e8:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007673ec:     	ldr	x26, [x26, #0x388]
1007673f0:     	mov	x0, x22
1007673f4:     	mov	x1, x24
1007673f8:     	mov	x3, x26
1007673fc:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100767400:     	adrp	x27, 0x102600000 <__MergedGlobals.136+0xa38>
100767404:     	tbz	w0, #0x0, 0x10076784c <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x798>
100767408:     	bl	0x100767b20 <_module_var_accessor_backend$services$canvas_mcp_broker$secrets>
10076740c:     	cbz	x0, 0x1007679e0 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x92c>
100767410:     	mov	x1, x0
100767414:     	mov	w8, #0x1e               ; =30
100767418:     	str	w8, [x25, #0x28]
10076741c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100767420:     	add	x8, x8, #0xf78
100767424:     	ldp	x2, x8, [x8]
100767428:     	ldr	x3, [x8, #0x18]
10076742c:     	mov	x0, x22
100767430:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100767434:     	cbz	x0, 0x10076786c <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x7b8>
100767438:     	mov	x27, x0
10076743c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100767440:     	ldr	x2, [x8, #0xf88]
100767444:     	mov	x0, x22
100767448:     	mov	x1, x24
10076744c:     	mov	x3, x27
100767450:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100767454:     	mov	x28, x0
100767458:     	ldr	x8, [x27]
10076745c:     	subs	x8, x8, #0x1
100767460:     	str	x8, [x27]
100767464:     	b.ne	0x100767478 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x3c4>
100767468:     	ldr	x8, [x27, #0x8]
10076746c:     	ldr	x8, [x8, #0x30]
100767470:     	mov	x0, x27
100767474:     	blr	x8
100767478:     	tbz	w28, #0x0, 0x10076788c <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x7d8>
10076747c:     	mov	x0, #0x0                ; =0
100767480:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
100767484:     	mov	x27, x0
100767488:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076748c:     	ldr	x2, [x8, #0xf90]
100767490:     	mov	x0, x22
100767494:     	mov	x1, x24
100767498:     	mov	x3, x27
10076749c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1007674a0:     	ldr	x9, [x27]
1007674a4:     	subs	x9, x9, #0x1
1007674a8:     	str	x9, [x27]
1007674ac:     	b.ne	0x1007674cc <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x418>
1007674b0:     	mov	x8, x27
1007674b4:     	ldr	x9, [x27, #0x8]
1007674b8:     	ldr	x9, [x9, #0x30]
1007674bc:     	mov	x27, x0
1007674c0:     	mov	x0, x8
1007674c4:     	blr	x9
1007674c8:     	mov	x0, x27
1007674cc:     	adrp	x27, 0x102600000 <__MergedGlobals.136+0xa38>
1007674d0:     	tbz	w0, #0x0, 0x1007678ac <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x7f8>
1007674d4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007674d8:     	ldr	x2, [x8, #0xf98]
1007674dc:     	mov	x0, x22
1007674e0:     	mov	x1, x24
1007674e4:     	mov	x3, x19
1007674e8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1007674ec:     	tbz	w0, #0x0, 0x1007678cc <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x818>
1007674f0:     	ldr	x0, [x22, #0x38]
1007674f4:     	bl	0x100765d54 <_popFrameStack>
1007674f8:     	ldr	x8, [x26]
1007674fc:     	add	x8, x8, #0x1
100767500:     	str	x8, [x26]
100767504:     	ldr	x8, [x24]
100767508:     	subs	x8, x8, #0x1
10076750c:     	str	x8, [x24]
100767510:     	b.eq	0x1007678ec <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x838>
100767514:     	ldr	x8, [x23]
100767518:     	subs	x8, x8, #0x1
10076751c:     	str	x8, [x23]
100767520:     	b.eq	0x10076790c <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x858>
100767524:     	ldr	x8, [x21]
100767528:     	subs	x8, x8, #0x1
10076752c:     	str	x8, [x21]
100767530:     	b.eq	0x10076792c <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x878>
100767534:     	ldr	x8, [x20]
100767538:     	subs	x8, x8, #0x1
10076753c:     	str	x8, [x20]
100767540:     	b.eq	0x10076794c <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x898>
100767544:     	ldr	x8, [x19]
100767548:     	subs	x8, x8, #0x1
10076754c:     	str	x8, [x19]
100767550:     	b.eq	0x10076796c <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x8b8>
100767554:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100767558:     	ldr	x0, [x0, #0x388]
10076755c:     	b	0x100767758 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x6a4>
100767560:     	ldr	q0, [x22, #0x60]
100767564:     	str	q0, [sp, #0x30]
100767568:     	ldr	x8, [x22, #0x70]
10076756c:     	str	x8, [sp, #0x40]
100767570:     	stp	xzr, xzr, [x22, #0x68]
100767574:     	str	xzr, [x22, #0x60]
100767578:     	mov	w1, #0x1c               ; =28
10076757c:     	adrp	x27, 0x102600000 <__MergedGlobals.136+0xa38>
100767580:     	ldr	x26, [sp, #0x40]
100767584:     	cbz	x26, 0x1007675b8 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x504>
100767588:     	ldr	x8, [x26, #0x18]
10076758c:     	cmp	x8, x25
100767590:     	b.eq	0x1007675f4 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x540>
100767594:     	mov	x0, x25
100767598:     	bl	0x102443930 <_MAKE_TRACEBACK>
10076759c:     	str	x26, [x0, #0x10]
1007675a0:     	ldr	x8, [x26]
1007675a4:     	add	x8, x8, #0x1
1007675a8:     	str	x8, [x26]
1007675ac:     	ldr	x8, [sp, #0x40]
1007675b0:     	cbnz	x8, 0x1007675c8 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x514>
1007675b4:     	b	0x1007675f0 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x53c>
1007675b8:     	mov	x0, x25
1007675bc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007675c0:     	ldr	x8, [sp, #0x40]
1007675c4:     	cbz	x8, 0x1007675f0 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x53c>
1007675c8:     	ldr	x9, [x8]
1007675cc:     	subs	x9, x9, #0x1
1007675d0:     	str	x9, [x8]
1007675d4:     	b.ne	0x1007675f0 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x53c>
1007675d8:     	ldr	x9, [x8, #0x8]
1007675dc:     	ldr	x9, [x9, #0x30]
1007675e0:     	mov	x26, x0
1007675e4:     	mov	x0, x8
1007675e8:     	blr	x9
1007675ec:     	mov	x0, x26
1007675f0:     	str	x0, [sp, #0x40]
1007675f4:     	stp	x20, x19, [sp, #0x18]
1007675f8:     	stp	x23, x21, [sp, #0x8]
1007675fc:     	str	x24, [sp]
100767600:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100767604:     	add	x1, x1, #0xbcc
100767608:     	mov	x0, x25
10076760c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100767610:     	ldr	x0, [x27, #0xe30]
100767614:     	cmp	x25, x0
100767618:     	b.ne	0x10076763c <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x588>
10076761c:     	ldr	x8, [x0]
100767620:     	subs	x8, x8, #0x1
100767624:     	str	x8, [x0]
100767628:     	b.ne	0x100767638 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x584>
10076762c:     	ldr	x8, [x0, #0x8]
100767630:     	ldr	x8, [x8, #0x30]
100767634:     	blr	x8
100767638:     	str	xzr, [x27, #0xe30]
10076763c:     	ldr	x8, [x22, #0x38]
100767640:     	ldr	x9, [x8, #0x8]
100767644:     	ldp	x25, x9, [x9, #0x28]
100767648:     	str	x9, [x8, #0x8]
10076764c:     	mov	w8, #-0x1               ; =-1
100767650:     	str	w8, [x25, #0x40]
100767654:     	ldr	x0, [x25, #0x10]
100767658:     	cbz	x0, 0x100767670 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x5bc>
10076765c:     	str	xzr, [x25, #0x10]
100767660:     	ldr	x8, [x0]
100767664:     	subs	x8, x8, #0x1
100767668:     	str	x8, [x0]
10076766c:     	b.eq	0x100767778 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x6c4>
100767670:     	ldr	x8, [x25]
100767674:     	subs	x8, x8, #0x1
100767678:     	str	x8, [x25]
10076767c:     	b.eq	0x100767794 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x6e0>
100767680:     	str	xzr, [x25, #0x88]
100767684:     	ldr	x8, [x24]
100767688:     	subs	x8, x8, #0x1
10076768c:     	str	x8, [x24]
100767690:     	b.eq	0x1007677b8 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x704>
100767694:     	ldr	x8, [x23]
100767698:     	subs	x8, x8, #0x1
10076769c:     	str	x8, [x23]
1007676a0:     	b.eq	0x1007677d8 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x724>
1007676a4:     	ldr	x8, [x21]
1007676a8:     	subs	x8, x8, #0x1
1007676ac:     	str	x8, [x21]
1007676b0:     	b.eq	0x1007677f8 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x744>
1007676b4:     	ldr	x8, [x20]
1007676b8:     	subs	x8, x8, #0x1
1007676bc:     	str	x8, [x20]
1007676c0:     	b.eq	0x100767818 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x764>
1007676c4:     	ldr	x8, [x19]
1007676c8:     	subs	x8, x8, #0x1
1007676cc:     	str	x8, [x19]
1007676d0:     	b.eq	0x100767838 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x784>
1007676d4:     	ldr	x8, [sp, #0x40]
1007676d8:     	ldp	x0, x20, [x22, #0x60]
1007676dc:     	ldr	x19, [x22, #0x70]
1007676e0:     	ldr	q0, [sp, #0x30]
1007676e4:     	str	q0, [x22, #0x60]
1007676e8:     	str	x8, [x22, #0x70]
1007676ec:     	cbz	x0, 0x10076770c <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x658>
1007676f0:     	ldr	x8, [x0]
1007676f4:     	subs	x8, x8, #0x1
1007676f8:     	str	x8, [x0]
1007676fc:     	b.ne	0x10076770c <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x658>
100767700:     	ldr	x8, [x0, #0x8]
100767704:     	ldr	x8, [x8, #0x30]
100767708:     	blr	x8
10076770c:     	cbz	x20, 0x100767730 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x67c>
100767710:     	ldr	x8, [x20]
100767714:     	subs	x8, x8, #0x1
100767718:     	str	x8, [x20]
10076771c:     	b.ne	0x100767730 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x67c>
100767720:     	ldr	x8, [x20, #0x8]
100767724:     	ldr	x8, [x8, #0x30]
100767728:     	mov	x0, x20
10076772c:     	blr	x8
100767730:     	cbz	x19, 0x100767754 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x6a0>
100767734:     	ldr	x8, [x19]
100767738:     	subs	x8, x8, #0x1
10076773c:     	str	x8, [x19]
100767740:     	b.ne	0x100767754 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x6a0>
100767744:     	ldr	x8, [x19, #0x8]
100767748:     	ldr	x8, [x8, #0x30]
10076774c:     	mov	x0, x19
100767750:     	blr	x8
100767754:     	mov	x0, #0x0                ; =0
100767758:     	ldp	x29, x30, [sp, #0xa0]
10076775c:     	ldp	x20, x19, [sp, #0x90]
100767760:     	ldp	x22, x21, [sp, #0x80]
100767764:     	ldp	x24, x23, [sp, #0x70]
100767768:     	ldp	x26, x25, [sp, #0x60]
10076776c:     	ldp	x28, x27, [sp, #0x50]
100767770:     	add	sp, sp, #0xb0
100767774:     	ret
100767778:     	ldr	x8, [x0, #0x8]
10076777c:     	ldr	x8, [x8, #0x30]
100767780:     	blr	x8
100767784:     	ldr	x8, [x25]
100767788:     	subs	x8, x8, #0x1
10076778c:     	str	x8, [x25]
100767790:     	b.ne	0x100767680 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x5cc>
100767794:     	ldr	x8, [x25, #0x8]
100767798:     	ldr	x8, [x8, #0x30]
10076779c:     	mov	x0, x25
1007677a0:     	blr	x8
1007677a4:     	str	xzr, [x25, #0x88]
1007677a8:     	ldr	x8, [x24]
1007677ac:     	subs	x8, x8, #0x1
1007677b0:     	str	x8, [x24]
1007677b4:     	b.ne	0x100767694 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x5e0>
1007677b8:     	ldr	x8, [x24, #0x8]
1007677bc:     	ldr	x8, [x8, #0x30]
1007677c0:     	mov	x0, x24
1007677c4:     	blr	x8
1007677c8:     	ldr	x8, [x23]
1007677cc:     	subs	x8, x8, #0x1
1007677d0:     	str	x8, [x23]
1007677d4:     	b.ne	0x1007676a4 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x5f0>
1007677d8:     	ldr	x8, [x23, #0x8]
1007677dc:     	ldr	x8, [x8, #0x30]
1007677e0:     	mov	x0, x23
1007677e4:     	blr	x8
1007677e8:     	ldr	x8, [x21]
1007677ec:     	subs	x8, x8, #0x1
1007677f0:     	str	x8, [x21]
1007677f4:     	b.ne	0x1007676b4 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x600>
1007677f8:     	ldr	x8, [x21, #0x8]
1007677fc:     	ldr	x8, [x8, #0x30]
100767800:     	mov	x0, x21
100767804:     	blr	x8
100767808:     	ldr	x8, [x20]
10076780c:     	subs	x8, x8, #0x1
100767810:     	str	x8, [x20]
100767814:     	b.ne	0x1007676c4 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x610>
100767818:     	ldr	x8, [x20, #0x8]
10076781c:     	ldr	x8, [x8, #0x30]
100767820:     	mov	x0, x20
100767824:     	blr	x8
100767828:     	ldr	x8, [x19]
10076782c:     	subs	x8, x8, #0x1
100767830:     	str	x8, [x19]
100767834:     	b.ne	0x1007676d4 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x620>
100767838:     	ldr	x8, [x19, #0x8]
10076783c:     	ldr	x8, [x8, #0x30]
100767840:     	mov	x0, x19
100767844:     	blr	x8
100767848:     	b	0x1007676d4 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x620>
10076784c:     	ldr	q0, [x22, #0x60]
100767850:     	str	q0, [sp, #0x30]
100767854:     	ldr	x8, [x22, #0x70]
100767858:     	str	x8, [sp, #0x40]
10076785c:     	stp	xzr, xzr, [x22, #0x68]
100767860:     	str	xzr, [x22, #0x60]
100767864:     	mov	w1, #0x1d               ; =29
100767868:     	b	0x100767580 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4cc>
10076786c:     	ldr	q0, [x22, #0x60]
100767870:     	str	q0, [sp, #0x30]
100767874:     	ldr	x8, [x22, #0x70]
100767878:     	str	x8, [sp, #0x40]
10076787c:     	stp	xzr, xzr, [x22, #0x68]
100767880:     	str	xzr, [x22, #0x60]
100767884:     	mov	w1, #0x1e               ; =30
100767888:     	b	0x100767580 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4cc>
10076788c:     	ldr	q0, [x22, #0x60]
100767890:     	str	q0, [sp, #0x30]
100767894:     	ldr	x8, [x22, #0x70]
100767898:     	str	x8, [sp, #0x40]
10076789c:     	stp	xzr, xzr, [x22, #0x68]
1007678a0:     	str	xzr, [x22, #0x60]
1007678a4:     	mov	w1, #0x1e               ; =30
1007678a8:     	b	0x10076757c <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4c8>
1007678ac:     	ldr	q0, [x22, #0x60]
1007678b0:     	str	q0, [sp, #0x30]
1007678b4:     	ldr	x8, [x22, #0x70]
1007678b8:     	str	x8, [sp, #0x40]
1007678bc:     	stp	xzr, xzr, [x22, #0x68]
1007678c0:     	str	xzr, [x22, #0x60]
1007678c4:     	mov	w1, #0x1f               ; =31
1007678c8:     	b	0x100767580 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4cc>
1007678cc:     	ldr	q0, [x22, #0x60]
1007678d0:     	str	q0, [sp, #0x30]
1007678d4:     	ldr	x8, [x22, #0x70]
1007678d8:     	str	x8, [sp, #0x40]
1007678dc:     	stp	xzr, xzr, [x22, #0x68]
1007678e0:     	str	xzr, [x22, #0x60]
1007678e4:     	mov	w1, #0x20               ; =32
1007678e8:     	b	0x100767580 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4cc>
1007678ec:     	ldr	x8, [x24, #0x8]
1007678f0:     	ldr	x8, [x8, #0x30]
1007678f4:     	mov	x0, x24
1007678f8:     	blr	x8
1007678fc:     	ldr	x8, [x23]
100767900:     	subs	x8, x8, #0x1
100767904:     	str	x8, [x23]
100767908:     	b.ne	0x100767524 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x470>
10076790c:     	ldr	x8, [x23, #0x8]
100767910:     	ldr	x8, [x8, #0x30]
100767914:     	mov	x0, x23
100767918:     	blr	x8
10076791c:     	ldr	x8, [x21]
100767920:     	subs	x8, x8, #0x1
100767924:     	str	x8, [x21]
100767928:     	b.ne	0x100767534 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x480>
10076792c:     	ldr	x8, [x21, #0x8]
100767930:     	ldr	x8, [x8, #0x30]
100767934:     	mov	x0, x21
100767938:     	blr	x8
10076793c:     	ldr	x8, [x20]
100767940:     	subs	x8, x8, #0x1
100767944:     	str	x8, [x20]
100767948:     	b.ne	0x100767544 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x490>
10076794c:     	ldr	x8, [x20, #0x8]
100767950:     	ldr	x8, [x8, #0x30]
100767954:     	mov	x0, x20
100767958:     	blr	x8
10076795c:     	ldr	x8, [x19]
100767960:     	subs	x8, x8, #0x1
100767964:     	str	x8, [x19]
100767968:     	b.ne	0x100767554 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4a0>
10076796c:     	ldr	x8, [x19, #0x8]
100767970:     	ldr	x8, [x8, #0x30]
100767974:     	mov	x0, x19
100767978:     	blr	x8
10076797c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100767980:     	ldr	x0, [x0, #0x388]
100767984:     	b	0x100767758 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x6a4>
100767988:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076798c:     	ldr	x2, [x8, #0xf48]
100767990:     	add	x1, sp, #0x30
100767994:     	mov	x0, x22
100767998:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10076799c:     	mov	w1, #0x1c               ; =28
1007679a0:     	b	0x100767580 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4cc>
1007679a4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007679a8:     	ldr	x2, [x8, #0xf48]
1007679ac:     	add	x1, sp, #0x30
1007679b0:     	mov	x0, x22
1007679b4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007679b8:     	ldr	x8, [x26]
1007679bc:     	subs	x8, x8, #0x1
1007679c0:     	str	x8, [x26]
1007679c4:     	b.ne	0x1007679d8 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x924>
1007679c8:     	ldr	x8, [x26, #0x8]
1007679cc:     	ldr	x8, [x8, #0x30]
1007679d0:     	mov	x0, x26
1007679d4:     	blr	x8
1007679d8:     	mov	w1, #0x1c               ; =28
1007679dc:     	b	0x100767580 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4cc>
1007679e0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007679e4:     	ldr	x2, [x8, #0xf70]
1007679e8:     	add	x1, sp, #0x30
1007679ec:     	mov	x0, x22
1007679f0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007679f4:     	mov	w1, #0x1e               ; =30
1007679f8:     	b	0x100767580 <_impl_backend$services$canvas_mcp_broker$$$function__3___init__+0x4cc>

0000000100767c44 <_impl_backend$services$canvas_mcp_broker$$$function__4__active>:
100767c44:     	sub	sp, sp, #0xa0
100767c48:     	stp	x26, x25, [sp, #0x50]
100767c4c:     	stp	x24, x23, [sp, #0x60]
100767c50:     	stp	x22, x21, [sp, #0x70]
100767c54:     	stp	x20, x19, [sp, #0x80]
100767c58:     	stp	x29, x30, [sp, #0x90]
100767c5c:     	add	x29, sp, #0x90
100767c60:     	mov	x20, x0
100767c64:     	ldr	x19, [x2]
100767c68:     	stp	xzr, xzr, [sp, #0x30]
100767c6c:     	str	xzr, [sp, #0x40]
100767c70:     	adrp	x26, 0x102600000 <__MergedGlobals.136+0xa38>
100767c74:     	ldr	x22, [x26, #0xe48]
100767c78:     	cbz	x22, 0x100767cb8 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x74>
100767c7c:     	ldr	x8, [x22]
100767c80:     	cmp	x8, #0x2
100767c84:     	b.lt	0x100767c94 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x50>
100767c88:     	sub	x8, x8, #0x1
100767c8c:     	str	x8, [x22]
100767c90:     	b	0x100767cb8 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x74>
100767c94:     	ldr	x9, [x22, #0x10]
100767c98:     	cbz	x9, 0x100767ce0 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x9c>
100767c9c:     	subs	x8, x8, #0x1
100767ca0:     	str	x8, [x22]
100767ca4:     	b.ne	0x100767cb8 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x74>
100767ca8:     	ldr	x8, [x22, #0x8]
100767cac:     	ldr	x8, [x8, #0x30]
100767cb0:     	mov	x0, x22
100767cb4:     	blr	x8
100767cb8:     	adrp	x21, 0x102600000 <__MergedGlobals.136+0xa38>
100767cbc:     	add	x21, x21, #0xda8
100767cc0:     	ldr	x1, [x21]
100767cc4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100767cc8:     	ldr	x2, [x8, #0xa30]
100767ccc:     	mov	x0, x20
100767cd0:     	mov	w3, #0x10               ; =16
100767cd4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100767cd8:     	mov	x22, x0
100767cdc:     	str	x0, [x21, #0xa0]
100767ce0:     	ldr	x9, [x20, #0x38]
100767ce4:     	add	x10, x22, #0x58
100767ce8:     	ldr	x8, [x9, #0x8]
100767cec:     	str	x8, [x22, #0x88]
100767cf0:     	str	x10, [x9, #0x8]
100767cf4:     	cbz	x8, 0x100767d40 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0xfc>
100767cf8:     	ldrb	w9, [x8, #0x45]
100767cfc:     	cmp	w9, #0x1
100767d00:     	b.eq	0x100767d20 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0xdc>
100767d04:     	ldr	x9, [x8, #0x38]
100767d08:     	ldr	x10, [x8, #0x20]
100767d0c:     	ldrsw	x11, [x10, #0xa8]
100767d10:     	add	x10, x10, x11, lsl #1
100767d14:     	add	x10, x10, #0xb8
100767d18:     	cmp	x9, x10
100767d1c:     	b.lo	0x100767d40 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0xfc>
100767d20:     	ldr	x9, [x22, #0x80]
100767d24:     	cbz	x9, 0x100767d40 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0xfc>
100767d28:     	ldr	x8, [x8, #0x28]
100767d2c:     	str	x8, [x9, #0x10]
100767d30:     	cbz	x8, 0x100767d40 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0xfc>
100767d34:     	ldr	x9, [x8]
100767d38:     	add	x9, x9, #0x1
100767d3c:     	str	x9, [x8]
100767d40:     	str	wzr, [x22, #0x40]
100767d44:     	ldr	x8, [x22]
100767d48:     	add	x8, x8, #0x1
100767d4c:     	str	x8, [x22]
100767d50:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100767d54:     	ldr	x2, [x8, #0xf68]
100767d58:     	mov	x0, x20
100767d5c:     	mov	x1, x19
100767d60:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100767d64:     	mov	x21, x0
100767d68:     	cbz	x0, 0x100767dc8 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x184>
100767d6c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100767d70:     	ldr	x8, [x8, #0x3a0]
100767d74:     	cmp	x21, x8
100767d78:     	b.eq	0x100767e5c <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x218>
100767d7c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100767d80:     	ldr	x8, [x8, #0x380]
100767d84:     	cmp	x21, x8
100767d88:     	b.eq	0x100768240 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x5fc>
100767d8c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100767d90:     	ldr	x8, [x8, #0x388]
100767d94:     	cmp	x21, x8
100767d98:     	b.eq	0x100768240 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x5fc>
100767d9c:     	ldr	x8, [x21, #0x8]
100767da0:     	ldr	x9, [x8, #0x60]
100767da4:     	cbz	x9, 0x100767e18 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x1d4>
100767da8:     	ldr	x9, [x9, #0x48]
100767dac:     	cbz	x9, 0x100767e18 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x1d4>
100767db0:     	mov	x0, x21
100767db4:     	blr	x9
100767db8:     	sxtw	x0, w0
100767dbc:     	cmp	x0, #0x0
100767dc0:     	b.gt	0x100767e5c <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x218>
100767dc4:     	b	0x100767f18 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x2d4>
100767dc8:     	ldr	q0, [x20, #0x60]
100767dcc:     	str	q0, [sp, #0x30]
100767dd0:     	ldr	x25, [x20, #0x70]
100767dd4:     	str	x25, [sp, #0x40]
100767dd8:     	stp	xzr, xzr, [x20, #0x68]
100767ddc:     	str	xzr, [x20, #0x60]
100767de0:     	mov	w1, #0x23               ; =35
100767de4:     	cbz	x25, 0x100767fd0 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x38c>
100767de8:     	ldr	x8, [x25, #0x18]
100767dec:     	cmp	x8, x22
100767df0:     	b.eq	0x10076800c <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x3c8>
100767df4:     	mov	x0, x22
100767df8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100767dfc:     	str	x25, [x0, #0x10]
100767e00:     	ldr	x8, [x25]
100767e04:     	add	x8, x8, #0x1
100767e08:     	str	x8, [x25]
100767e0c:     	ldr	x8, [sp, #0x40]
100767e10:     	cbnz	x8, 0x100767fe0 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x39c>
100767e14:     	b	0x100768008 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x3c4>
100767e18:     	ldr	x9, [x8, #0x70]
100767e1c:     	cbz	x9, 0x100767e3c <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x1f8>
100767e20:     	ldr	x9, [x9]
100767e24:     	cbz	x9, 0x100767e3c <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x1f8>
100767e28:     	mov	x0, x21
100767e2c:     	blr	x9
100767e30:     	cmp	x0, #0x0
100767e34:     	b.gt	0x100767e5c <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x218>
100767e38:     	b	0x100767f18 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x2d4>
100767e3c:     	ldr	x8, [x8, #0x68]
100767e40:     	cbz	x8, 0x100767e5c <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x218>
100767e44:     	ldr	x8, [x8]
100767e48:     	cbz	x8, 0x100767e5c <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x218>
100767e4c:     	mov	x0, x21
100767e50:     	blr	x8
100767e54:     	cmp	x0, #0x0
100767e58:     	b.le	0x100767f18 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x2d4>
100767e5c:     	mov	w8, #0x24               ; =36
100767e60:     	str	w8, [x22, #0x28]
100767e64:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100767e68:     	ldr	x2, [x8, #0xf30]
100767e6c:     	mov	x0, x20
100767e70:     	mov	x1, x19
100767e74:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100767e78:     	cbz	x0, 0x100767fb0 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x36c>
100767e7c:     	mov	x24, x0
100767e80:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100767e84:     	ldr	x2, [x8, #0xfa0]
100767e88:     	mov	x0, x20
100767e8c:     	mov	x1, x21
100767e90:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
100767e94:     	cbz	x0, 0x100767ed4 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x290>
100767e98:     	mov	x25, x0
100767e9c:     	mov	x0, x24
100767ea0:     	mov	x1, x25
100767ea4:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
100767ea8:     	mov	x23, x0
100767eac:     	ldr	x8, [x24]
100767eb0:     	subs	x8, x8, #0x1
100767eb4:     	str	x8, [x24]
100767eb8:     	b.eq	0x100767f20 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x2dc>
100767ebc:     	ldr	x8, [x25]
100767ec0:     	subs	x8, x8, #0x1
100767ec4:     	str	x8, [x25]
100767ec8:     	b.eq	0x100767f40 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x2fc>
100767ecc:     	cbnz	x23, 0x100767f54 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x310>
100767ed0:     	b	0x100767fb0 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x36c>
100767ed4:     	ldr	q0, [x20, #0x60]
100767ed8:     	str	q0, [sp, #0x30]
100767edc:     	ldr	x25, [x20, #0x70]
100767ee0:     	str	x25, [sp, #0x40]
100767ee4:     	stp	xzr, xzr, [x20, #0x68]
100767ee8:     	str	xzr, [x20, #0x60]
100767eec:     	ldr	x8, [x24]
100767ef0:     	subs	x8, x8, #0x1
100767ef4:     	str	x8, [x24]
100767ef8:     	b.ne	0x1007681fc <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x5b8>
100767efc:     	ldr	x8, [x24, #0x8]
100767f00:     	ldr	x8, [x8, #0x30]
100767f04:     	mov	x0, x24
100767f08:     	blr	x8
100767f0c:     	mov	w1, #0x24               ; =36
100767f10:     	cbnz	x25, 0x100767de8 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x1a4>
100767f14:     	b	0x100767fd0 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x38c>
100767f18:     	cbnz	x0, 0x100767fb0 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x36c>
100767f1c:     	b	0x100768240 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x5fc>
100767f20:     	ldr	x8, [x24, #0x8]
100767f24:     	ldr	x8, [x8, #0x30]
100767f28:     	mov	x0, x24
100767f2c:     	blr	x8
100767f30:     	ldr	x8, [x25]
100767f34:     	subs	x8, x8, #0x1
100767f38:     	str	x8, [x25]
100767f3c:     	b.ne	0x100767ecc <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x288>
100767f40:     	ldr	x8, [x25, #0x8]
100767f44:     	ldr	x8, [x8, #0x30]
100767f48:     	mov	x0, x25
100767f4c:     	blr	x8
100767f50:     	cbz	x23, 0x100767fb0 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x36c>
100767f54:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100767f58:     	ldr	x2, [x8, #0xf38]
100767f5c:     	mov	x0, x20
100767f60:     	mov	x1, x19
100767f64:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100767f68:     	cbz	x0, 0x1007681d4 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x590>
100767f6c:     	mov	x24, x0
100767f70:     	mov	x0, x23
100767f74:     	mov	x1, x24
100767f78:     	bl	0x102587508 <_RICH_COMPARE_GT_NBOOL_OBJECT_OBJECT>
100767f7c:     	mov	x25, x0
100767f80:     	ldr	x8, [x23]
100767f84:     	subs	x8, x8, #0x1
100767f88:     	str	x8, [x23]
100767f8c:     	b.eq	0x100768208 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x5c4>
100767f90:     	ldr	x8, [x24]
100767f94:     	subs	x8, x8, #0x1
100767f98:     	str	x8, [x24]
100767f9c:     	b.eq	0x100768228 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x5e4>
100767fa0:     	cmp	w25, #0x1
100767fa4:     	b.eq	0x100768240 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x5fc>
100767fa8:     	cmn	w25, #0x1
100767fac:     	b.ne	0x100768284 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x640>
100767fb0:     	ldr	q0, [x20, #0x60]
100767fb4:     	str	q0, [sp, #0x30]
100767fb8:     	ldr	x25, [x20, #0x70]
100767fbc:     	str	x25, [sp, #0x40]
100767fc0:     	stp	xzr, xzr, [x20, #0x68]
100767fc4:     	str	xzr, [x20, #0x60]
100767fc8:     	mov	w1, #0x24               ; =36
100767fcc:     	cbnz	x25, 0x100767de8 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x1a4>
100767fd0:     	mov	x0, x22
100767fd4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100767fd8:     	ldr	x8, [sp, #0x40]
100767fdc:     	cbz	x8, 0x100768008 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x3c4>
100767fe0:     	ldr	x9, [x8]
100767fe4:     	subs	x9, x9, #0x1
100767fe8:     	str	x9, [x8]
100767fec:     	b.ne	0x100768008 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x3c4>
100767ff0:     	ldr	x9, [x8, #0x8]
100767ff4:     	ldr	x9, [x9, #0x30]
100767ff8:     	mov	x23, x0
100767ffc:     	mov	x0, x8
100768000:     	blr	x9
100768004:     	mov	x0, x23
100768008:     	str	x0, [sp, #0x40]
10076800c:     	stp	x19, x21, [sp]
100768010:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100768014:     	add	x1, x1, #0x9e6
100768018:     	mov	x0, x22
10076801c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100768020:     	ldr	x0, [x26, #0xe48]
100768024:     	cmp	x22, x0
100768028:     	b.ne	0x10076804c <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x408>
10076802c:     	ldr	x8, [x0]
100768030:     	subs	x8, x8, #0x1
100768034:     	str	x8, [x0]
100768038:     	b.ne	0x100768048 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x404>
10076803c:     	ldr	x8, [x0, #0x8]
100768040:     	ldr	x8, [x8, #0x30]
100768044:     	blr	x8
100768048:     	str	xzr, [x26, #0xe48]
10076804c:     	ldr	x8, [x20, #0x38]
100768050:     	ldr	x9, [x8, #0x8]
100768054:     	ldp	x22, x9, [x9, #0x28]
100768058:     	str	x9, [x8, #0x8]
10076805c:     	mov	w8, #-0x1               ; =-1
100768060:     	str	w8, [x22, #0x40]
100768064:     	ldr	x0, [x22, #0x10]
100768068:     	cbz	x0, 0x100768080 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x43c>
10076806c:     	str	xzr, [x22, #0x10]
100768070:     	ldr	x8, [x0]
100768074:     	subs	x8, x8, #0x1
100768078:     	str	x8, [x0]
10076807c:     	b.eq	0x1007681b4 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x570>
100768080:     	ldr	x8, [x22]
100768084:     	subs	x8, x8, #0x1
100768088:     	str	x8, [x22]
10076808c:     	b.ne	0x1007680a0 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x45c>
100768090:     	ldr	x8, [x22, #0x8]
100768094:     	ldr	x8, [x8, #0x30]
100768098:     	mov	x0, x22
10076809c:     	blr	x8
1007680a0:     	str	xzr, [x22, #0x88]
1007680a4:     	ldr	q0, [sp, #0x30]
1007680a8:     	str	q0, [sp, #0x10]
1007680ac:     	ldr	x8, [sp, #0x40]
1007680b0:     	str	x8, [sp, #0x20]
1007680b4:     	stp	xzr, xzr, [sp, #0x30]
1007680b8:     	str	xzr, [sp, #0x40]
1007680bc:     	cbz	x21, 0x1007680e0 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x49c>
1007680c0:     	ldr	x8, [x21]
1007680c4:     	subs	x8, x8, #0x1
1007680c8:     	str	x8, [x21]
1007680cc:     	b.ne	0x1007680e0 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x49c>
1007680d0:     	ldr	x8, [x21, #0x8]
1007680d4:     	ldr	x8, [x8, #0x30]
1007680d8:     	mov	x0, x21
1007680dc:     	blr	x8
1007680e0:     	ldr	q0, [sp, #0x10]
1007680e4:     	str	q0, [sp, #0x30]
1007680e8:     	ldr	x8, [sp, #0x20]
1007680ec:     	str	x8, [sp, #0x40]
1007680f0:     	ldr	x8, [x19]
1007680f4:     	subs	x8, x8, #0x1
1007680f8:     	str	x8, [x19]
1007680fc:     	b.ne	0x100768110 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x4cc>
100768100:     	ldr	x8, [x19, #0x8]
100768104:     	ldr	x8, [x8, #0x30]
100768108:     	mov	x0, x19
10076810c:     	blr	x8
100768110:     	ldr	x8, [sp, #0x40]
100768114:     	ldp	x0, x21, [x20, #0x60]
100768118:     	ldr	x19, [x20, #0x70]
10076811c:     	ldr	q0, [sp, #0x30]
100768120:     	str	q0, [x20, #0x60]
100768124:     	str	x8, [x20, #0x70]
100768128:     	cbz	x0, 0x100768148 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x504>
10076812c:     	ldr	x8, [x0]
100768130:     	subs	x8, x8, #0x1
100768134:     	str	x8, [x0]
100768138:     	b.ne	0x100768148 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x504>
10076813c:     	ldr	x8, [x0, #0x8]
100768140:     	ldr	x8, [x8, #0x30]
100768144:     	blr	x8
100768148:     	cbz	x21, 0x10076816c <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x528>
10076814c:     	ldr	x8, [x21]
100768150:     	subs	x8, x8, #0x1
100768154:     	str	x8, [x21]
100768158:     	b.ne	0x10076816c <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x528>
10076815c:     	ldr	x8, [x21, #0x8]
100768160:     	ldr	x8, [x8, #0x30]
100768164:     	mov	x0, x21
100768168:     	blr	x8
10076816c:     	cbz	x19, 0x100768190 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x54c>
100768170:     	ldr	x8, [x19]
100768174:     	subs	x8, x8, #0x1
100768178:     	str	x8, [x19]
10076817c:     	b.ne	0x100768190 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x54c>
100768180:     	ldr	x8, [x19, #0x8]
100768184:     	ldr	x8, [x8, #0x30]
100768188:     	mov	x0, x19
10076818c:     	blr	x8
100768190:     	mov	x21, #0x0               ; =0
100768194:     	mov	x0, x21
100768198:     	ldp	x29, x30, [sp, #0x90]
10076819c:     	ldp	x20, x19, [sp, #0x80]
1007681a0:     	ldp	x22, x21, [sp, #0x70]
1007681a4:     	ldp	x24, x23, [sp, #0x60]
1007681a8:     	ldp	x26, x25, [sp, #0x50]
1007681ac:     	add	sp, sp, #0xa0
1007681b0:     	ret
1007681b4:     	ldr	x8, [x0, #0x8]
1007681b8:     	ldr	x8, [x8, #0x30]
1007681bc:     	blr	x8
1007681c0:     	ldr	x8, [x22]
1007681c4:     	subs	x8, x8, #0x1
1007681c8:     	str	x8, [x22]
1007681cc:     	b.ne	0x1007680a0 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x45c>
1007681d0:     	b	0x100768090 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x44c>
1007681d4:     	ldr	q0, [x20, #0x60]
1007681d8:     	str	q0, [sp, #0x30]
1007681dc:     	ldr	x25, [x20, #0x70]
1007681e0:     	str	x25, [sp, #0x40]
1007681e4:     	stp	xzr, xzr, [x20, #0x68]
1007681e8:     	str	xzr, [x20, #0x60]
1007681ec:     	ldr	x8, [x23]
1007681f0:     	subs	x8, x8, #0x1
1007681f4:     	str	x8, [x23]
1007681f8:     	b.eq	0x1007682f4 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x6b0>
1007681fc:     	mov	w1, #0x24               ; =36
100768200:     	cbnz	x25, 0x100767de8 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x1a4>
100768204:     	b	0x100767fd0 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x38c>
100768208:     	ldr	x8, [x23, #0x8]
10076820c:     	ldr	x8, [x8, #0x30]
100768210:     	mov	x0, x23
100768214:     	blr	x8
100768218:     	ldr	x8, [x24]
10076821c:     	subs	x8, x8, #0x1
100768220:     	str	x8, [x24]
100768224:     	b.ne	0x100767fa0 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x35c>
100768228:     	ldr	x8, [x24, #0x8]
10076822c:     	ldr	x8, [x8, #0x30]
100768230:     	mov	x0, x24
100768234:     	blr	x8
100768238:     	cmp	w25, #0x1
10076823c:     	b.ne	0x100767fa8 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x364>
100768240:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100768244:     	ldr	x2, [x8, #0xfa8]
100768248:     	mov	w8, #0x25               ; =37
10076824c:     	str	w8, [x22, #0x28]
100768250:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100768254:     	ldr	x8, [x8, #0x170]
100768258:     	ldr	x1, [x8]
10076825c:     	mov	x0, x20
100768260:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100768264:     	str	x0, [sp, #0x30]
100768268:     	add	x1, sp, #0x30
10076826c:     	mov	x0, x20
100768270:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100768274:     	mov	w1, #0x25               ; =37
100768278:     	ldr	x25, [sp, #0x40]
10076827c:     	cbnz	x25, 0x100767de8 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x1a4>
100768280:     	b	0x100767fd0 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x38c>
100768284:     	ldr	x8, [x20, #0x38]
100768288:     	ldr	x9, [x8, #0x8]
10076828c:     	ldp	x20, x9, [x9, #0x28]
100768290:     	str	x9, [x8, #0x8]
100768294:     	mov	w8, #-0x1               ; =-1
100768298:     	str	w8, [x20, #0x40]
10076829c:     	ldr	x0, [x20, #0x10]
1007682a0:     	cbz	x0, 0x1007682c4 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x680>
1007682a4:     	str	xzr, [x20, #0x10]
1007682a8:     	ldr	x8, [x0]
1007682ac:     	subs	x8, x8, #0x1
1007682b0:     	str	x8, [x0]
1007682b4:     	b.ne	0x1007682c4 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x680>
1007682b8:     	ldr	x8, [x0, #0x8]
1007682bc:     	ldr	x8, [x8, #0x30]
1007682c0:     	blr	x8
1007682c4:     	ldr	x8, [x20]
1007682c8:     	subs	x8, x8, #0x1
1007682cc:     	str	x8, [x20]
1007682d0:     	b.eq	0x100768310 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x6cc>
1007682d4:     	str	xzr, [x20, #0x88]
1007682d8:     	ldr	x8, [x21]
1007682dc:     	cbz	x8, 0x10076832c <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x6e8>
1007682e0:     	ldr	x8, [x19]
1007682e4:     	subs	x8, x8, #0x1
1007682e8:     	str	x8, [x19]
1007682ec:     	b.ne	0x100768194 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x550>
1007682f0:     	b	0x10076834c <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x708>
1007682f4:     	ldr	x8, [x23, #0x8]
1007682f8:     	ldr	x8, [x8, #0x30]
1007682fc:     	mov	x0, x23
100768300:     	blr	x8
100768304:     	mov	w1, #0x24               ; =36
100768308:     	cbnz	x25, 0x100767de8 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x1a4>
10076830c:     	b	0x100767fd0 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x38c>
100768310:     	ldr	x8, [x20, #0x8]
100768314:     	ldr	x8, [x8, #0x30]
100768318:     	mov	x0, x20
10076831c:     	blr	x8
100768320:     	str	xzr, [x20, #0x88]
100768324:     	ldr	x8, [x21]
100768328:     	cbnz	x8, 0x1007682e0 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x69c>
10076832c:     	ldr	x8, [x21, #0x8]
100768330:     	ldr	x8, [x8, #0x30]
100768334:     	mov	x0, x21
100768338:     	blr	x8
10076833c:     	ldr	x8, [x19]
100768340:     	subs	x8, x8, #0x1
100768344:     	str	x8, [x19]
100768348:     	b.ne	0x100768194 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x550>
10076834c:     	ldr	x8, [x19, #0x8]
100768350:     	ldr	x8, [x8, #0x30]
100768354:     	mov	x0, x19
100768358:     	blr	x8
10076835c:     	b	0x100768194 <_impl_backend$services$canvas_mcp_broker$$$function__4__active+0x550>

0000000100768688 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize>:
100768688:     	sub	sp, sp, #0x160
10076868c:     	stp	x28, x27, [sp, #0x100]
100768690:     	stp	x26, x25, [sp, #0x110]
100768694:     	stp	x24, x23, [sp, #0x120]
100768698:     	stp	x22, x21, [sp, #0x130]
10076869c:     	stp	x20, x19, [sp, #0x140]
1007686a0:     	stp	x29, x30, [sp, #0x150]
1007686a4:     	add	x29, sp, #0x150
1007686a8:     	mov	x21, x0
1007686ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007686b0:     	ldr	x8, [x8, #0x10]
1007686b4:     	ldr	x8, [x8]
1007686b8:     	stur	x8, [x29, #-0x60]
1007686bc:     	ldp	x20, x19, [x2]
1007686c0:     	stp	xzr, xzr, [sp, #0x90]
1007686c4:     	str	xzr, [sp, #0xa0]
1007686c8:     	adrp	x28, 0x102600000 <__MergedGlobals.136+0xa38>
1007686cc:     	ldr	x23, [x28, #0xe50]
1007686d0:     	cbz	x23, 0x100768710 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x88>
1007686d4:     	ldr	x8, [x23]
1007686d8:     	cmp	x8, #0x2
1007686dc:     	b.lt	0x1007686ec <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x64>
1007686e0:     	sub	x8, x8, #0x1
1007686e4:     	str	x8, [x23]
1007686e8:     	b	0x100768710 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x88>
1007686ec:     	ldr	x9, [x23, #0x10]
1007686f0:     	cbz	x9, 0x100768738 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xb0>
1007686f4:     	subs	x8, x8, #0x1
1007686f8:     	str	x8, [x23]
1007686fc:     	b.ne	0x100768710 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x88>
100768700:     	ldr	x8, [x23, #0x8]
100768704:     	ldr	x8, [x8, #0x30]
100768708:     	mov	x0, x23
10076870c:     	blr	x8
100768710:     	adrp	x22, 0x102600000 <__MergedGlobals.136+0xa38>
100768714:     	add	x22, x22, #0xdc0
100768718:     	ldr	x1, [x22]
10076871c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100768720:     	ldr	x2, [x8, #0xa30]
100768724:     	mov	x0, x21
100768728:     	mov	w3, #0x18               ; =24
10076872c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100768730:     	mov	x23, x0
100768734:     	str	x0, [x22, #0x90]
100768738:     	ldr	x9, [x21, #0x38]
10076873c:     	add	x10, x23, #0x58
100768740:     	ldr	x8, [x9, #0x8]
100768744:     	str	x8, [x23, #0x88]
100768748:     	str	x10, [x9, #0x8]
10076874c:     	cbz	x8, 0x100768798 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x110>
100768750:     	ldrb	w9, [x8, #0x45]
100768754:     	cmp	w9, #0x1
100768758:     	b.eq	0x100768778 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xf0>
10076875c:     	ldr	x9, [x8, #0x38]
100768760:     	ldr	x10, [x8, #0x20]
100768764:     	ldrsw	x11, [x10, #0xa8]
100768768:     	add	x10, x10, x11, lsl #1
10076876c:     	add	x10, x10, #0xb8
100768770:     	cmp	x9, x10
100768774:     	b.lo	0x100768798 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x110>
100768778:     	ldr	x9, [x23, #0x80]
10076877c:     	cbz	x9, 0x100768798 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x110>
100768780:     	ldr	x8, [x8, #0x28]
100768784:     	str	x8, [x9, #0x10]
100768788:     	cbz	x8, 0x100768798 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x110>
10076878c:     	ldr	x9, [x8]
100768790:     	add	x9, x9, #0x1
100768794:     	str	x9, [x8]
100768798:     	str	wzr, [x23, #0x40]
10076879c:     	ldr	x8, [x23]
1007687a0:     	add	x8, x8, #0x1
1007687a4:     	str	x8, [x23]
1007687a8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007687ac:     	ldr	x2, [x8, #0xf60]
1007687b0:     	mov	x0, x21
1007687b4:     	mov	x1, x20
1007687b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007687bc:     	cbz	x0, 0x100768944 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x2bc>
1007687c0:     	mov	x26, x0
1007687c4:     	adrp	x24, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007687c8:     	add	x24, x24, #0xf78
1007687cc:     	ldr	x2, [x24, #0xb0]
1007687d0:     	mov	x0, x21
1007687d4:     	mov	x1, x26
1007687d8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1007687dc:     	mov	x22, x0
1007687e0:     	cbz	x0, 0x10076899c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x314>
1007687e4:     	mov	w8, #0x29               ; =41
1007687e8:     	str	w8, [x23, #0x28]
1007687ec:     	mov	x0, x21
1007687f0:     	mov	x1, x22
1007687f4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007687f8:     	mov	x25, x0
1007687fc:     	ldr	x8, [x22]
100768800:     	subs	x8, x8, #0x1
100768804:     	str	x8, [x22]
100768808:     	b.eq	0x1007689a8 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x320>
10076880c:     	cbz	x25, 0x1007689bc <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x334>
100768810:     	ldr	x2, [x24, #0xb8]
100768814:     	mov	x0, x21
100768818:     	mov	x1, x26
10076881c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100768820:     	mov	x24, x0
100768824:     	cbz	x0, 0x1007689c0 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x338>
100768828:     	mov	w8, #0x2a               ; =42
10076882c:     	str	w8, [x23, #0x28]
100768830:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100768834:     	ldr	x2, [x8, #0xfb0]
100768838:     	mov	x0, x21
10076883c:     	mov	x1, x20
100768840:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100768844:     	mov	x22, x0
100768848:     	cbz	x0, 0x100768d0c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x684>
10076884c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100768850:     	ldr	x1, [x1, #0x2c0]
100768854:     	mov	x0, x19
100768858:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10076885c:     	cbz	w0, 0x100768d2c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x6a4>
100768860:     	cmn	w0, #0x1
100768864:     	b.eq	0x100768924 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x29c>
100768868:     	bl	0x1007693a0 <_module_var_accessor_backend$services$canvas_mcp_broker$hmac>
10076886c:     	cbz	x0, 0x100769380 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xcf8>
100768870:     	mov	x1, x0
100768874:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100768878:     	ldr	x2, [x8, #0xfc0]
10076887c:     	mov	x0, x21
100768880:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100768884:     	cbz	x0, 0x100768924 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x29c>
100768888:     	mov	x27, x0
10076888c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100768890:     	ldr	x2, [x8, #0xf88]
100768894:     	mov	x0, x21
100768898:     	mov	x1, x22
10076889c:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
1007688a0:     	cbz	x0, 0x100768efc <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x874>
1007688a4:     	mov	x28, x0
1007688a8:     	mov	w8, #0x2b               ; =43
1007688ac:     	str	w8, [x23, #0x28]
1007688b0:     	stp	x19, x0, [x29, #-0x80]
1007688b4:     	sub	x2, x29, #0x80
1007688b8:     	mov	x0, x21
1007688bc:     	mov	x1, x27
1007688c0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007688c4:     	ldr	x8, [x27]
1007688c8:     	subs	x8, x8, #0x1
1007688cc:     	str	x8, [x27]
1007688d0:     	b.eq	0x1007691d8 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xb50>
1007688d4:     	ldr	x8, [x28]
1007688d8:     	subs	x8, x8, #0x1
1007688dc:     	str	x8, [x28]
1007688e0:     	b.eq	0x100769200 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xb78>
1007688e4:     	cbz	x0, 0x10076921c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xb94>
1007688e8:     	mov	x28, x0
1007688ec:     	bl	0x100768360 <_CHECK_IF_TRUE>
1007688f0:     	mov	x27, x0
1007688f4:     	mov	x0, x28
1007688f8:     	ldr	x8, [x28]
1007688fc:     	subs	x8, x8, #0x1
100768900:     	str	x8, [x28]
100768904:     	adrp	x28, 0x102600000 <__MergedGlobals.136+0xa38>
100768908:     	b.ne	0x100768918 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x290>
10076890c:     	ldr	x8, [x0, #0x8]
100768910:     	ldr	x8, [x8, #0x30]
100768914:     	blr	x8
100768918:     	cbz	w27, 0x100768d2c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x6a4>
10076891c:     	cmn	w27, #0x1
100768920:     	b.ne	0x100769258 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xbd0>
100768924:     	ldr	q0, [x21, #0x60]
100768928:     	str	q0, [sp, #0x90]
10076892c:     	ldr	x8, [x21, #0x70]
100768930:     	str	x8, [sp, #0xa0]
100768934:     	stp	xzr, xzr, [x21, #0x68]
100768938:     	str	xzr, [x21, #0x60]
10076893c:     	mov	w1, #0x2b               ; =43
100768940:     	b	0x100768d64 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x6dc>
100768944:     	mov	x22, #0x0               ; =0
100768948:     	ldr	q0, [x21, #0x60]
10076894c:     	str	q0, [sp, #0x90]
100768950:     	ldr	x8, [x21, #0x70]
100768954:     	str	x8, [sp, #0xa0]
100768958:     	stp	xzr, xzr, [x21, #0x68]
10076895c:     	str	xzr, [x21, #0x60]
100768960:     	str	x8, [sp, #0x60]
100768964:     	ldr	q0, [sp, #0x90]
100768968:     	str	q0, [sp, #0x50]
10076896c:     	mov	w27, #0x29              ; =41
100768970:     	ldr	q0, [sp, #0x50]
100768974:     	str	q0, [sp, #0x90]
100768978:     	mov	x24, x8
10076897c:     	str	x8, [sp, #0xa0]
100768980:     	cbnz	x8, 0x100768a54 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x3cc>
100768984:     	mov	x0, x23
100768988:     	mov	x1, x27
10076898c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100768990:     	ldr	x8, [sp, #0xa0]
100768994:     	cbnz	x8, 0x100768a84 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x3fc>
100768998:     	b	0x100768aac <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x424>
10076899c:     	mov	x24, #0x0               ; =0
1007689a0:     	mov	x25, #0x0               ; =0
1007689a4:     	b	0x1007689c4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x33c>
1007689a8:     	ldr	x8, [x22, #0x8]
1007689ac:     	ldr	x8, [x8, #0x30]
1007689b0:     	mov	x0, x22
1007689b4:     	blr	x8
1007689b8:     	cbnz	x25, 0x100768810 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x188>
1007689bc:     	mov	x24, #0x0               ; =0
1007689c0:     	mov	x22, #0x0               ; =0
1007689c4:     	ldr	q0, [x21, #0x60]
1007689c8:     	str	q0, [sp, #0x90]
1007689cc:     	ldr	x8, [x21, #0x70]
1007689d0:     	str	x8, [sp, #0xa0]
1007689d4:     	stp	xzr, xzr, [x21, #0x68]
1007689d8:     	str	xzr, [x21, #0x60]
1007689dc:     	mov	w27, #0x29              ; =41
1007689e0:     	ldr	q0, [sp, #0x90]
1007689e4:     	str	q0, [sp, #0x50]
1007689e8:     	ldr	x8, [sp, #0xa0]
1007689ec:     	str	x8, [sp, #0x60]
1007689f0:     	stp	xzr, xzr, [sp, #0x98]
1007689f4:     	str	xzr, [sp, #0x90]
1007689f8:     	ldr	x8, [x26]
1007689fc:     	subs	x8, x8, #0x1
100768a00:     	str	x8, [x26]
100768a04:     	b.ne	0x100768a18 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x390>
100768a08:     	ldr	x8, [x26, #0x8]
100768a0c:     	ldr	x8, [x8, #0x30]
100768a10:     	mov	x0, x26
100768a14:     	blr	x8
100768a18:     	cbz	x25, 0x100768a2c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x3a4>
100768a1c:     	ldr	x8, [x25]
100768a20:     	subs	x8, x8, #0x1
100768a24:     	str	x8, [x25]
100768a28:     	b.eq	0x100768ccc <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x644>
100768a2c:     	cbz	x24, 0x100768a40 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x3b8>
100768a30:     	ldr	x8, [x24]
100768a34:     	subs	x8, x8, #0x1
100768a38:     	str	x8, [x24]
100768a3c:     	b.eq	0x100768ce4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x65c>
100768a40:     	ldr	q0, [sp, #0x50]
100768a44:     	str	q0, [sp, #0x90]
100768a48:     	ldr	x24, [sp, #0x60]
100768a4c:     	str	x24, [sp, #0xa0]
100768a50:     	cbz	x24, 0x100768984 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x2fc>
100768a54:     	ldr	x8, [x24, #0x18]
100768a58:     	cmp	x8, x23
100768a5c:     	b.eq	0x100768ab0 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x428>
100768a60:     	mov	x0, x23
100768a64:     	mov	x1, x27
100768a68:     	bl	0x102443930 <_MAKE_TRACEBACK>
100768a6c:     	str	x24, [x0, #0x10]
100768a70:     	ldr	x8, [x24]
100768a74:     	add	x8, x8, #0x1
100768a78:     	str	x8, [x24]
100768a7c:     	ldr	x8, [sp, #0xa0]
100768a80:     	cbz	x8, 0x100768aac <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x424>
100768a84:     	ldr	x9, [x8]
100768a88:     	subs	x9, x9, #0x1
100768a8c:     	str	x9, [x8]
100768a90:     	b.ne	0x100768aac <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x424>
100768a94:     	ldr	x9, [x8, #0x8]
100768a98:     	ldr	x9, [x9, #0x30]
100768a9c:     	mov	x24, x0
100768aa0:     	mov	x0, x8
100768aa4:     	blr	x9
100768aa8:     	mov	x0, x24
100768aac:     	str	x0, [sp, #0xa0]
100768ab0:     	stp	x19, x22, [sp, #0x8]
100768ab4:     	str	x20, [sp]
100768ab8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100768abc:     	add	x1, x1, #0x97d
100768ac0:     	mov	x0, x23
100768ac4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100768ac8:     	ldr	x0, [x28, #0xe50]
100768acc:     	cmp	x23, x0
100768ad0:     	b.ne	0x100768af4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x46c>
100768ad4:     	ldr	x8, [x0]
100768ad8:     	subs	x8, x8, #0x1
100768adc:     	str	x8, [x0]
100768ae0:     	b.ne	0x100768af0 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x468>
100768ae4:     	ldr	x8, [x0, #0x8]
100768ae8:     	ldr	x8, [x8, #0x30]
100768aec:     	blr	x8
100768af0:     	str	xzr, [x28, #0xe50]
100768af4:     	ldr	x8, [x21, #0x38]
100768af8:     	ldr	x9, [x8, #0x8]
100768afc:     	ldp	x23, x9, [x9, #0x28]
100768b00:     	str	x9, [x8, #0x8]
100768b04:     	mov	w8, #-0x1               ; =-1
100768b08:     	str	w8, [x23, #0x40]
100768b0c:     	ldr	x0, [x23, #0x10]
100768b10:     	cbz	x0, 0x100768b28 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x4a0>
100768b14:     	str	xzr, [x23, #0x10]
100768b18:     	ldr	x8, [x0]
100768b1c:     	subs	x8, x8, #0x1
100768b20:     	str	x8, [x0]
100768b24:     	b.eq	0x100768cac <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x624>
100768b28:     	ldr	x8, [x23]
100768b2c:     	subs	x8, x8, #0x1
100768b30:     	str	x8, [x23]
100768b34:     	b.ne	0x100768b48 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x4c0>
100768b38:     	ldr	x8, [x23, #0x8]
100768b3c:     	ldr	x8, [x8, #0x30]
100768b40:     	mov	x0, x23
100768b44:     	blr	x8
100768b48:     	str	xzr, [x23, #0x88]
100768b4c:     	ldr	q0, [sp, #0x90]
100768b50:     	str	q0, [sp, #0x30]
100768b54:     	ldr	x8, [sp, #0xa0]
100768b58:     	str	x8, [sp, #0x40]
100768b5c:     	stp	xzr, xzr, [sp, #0x90]
100768b60:     	str	xzr, [sp, #0xa0]
100768b64:     	cbz	x22, 0x100768b88 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x500>
100768b68:     	ldr	x8, [x22]
100768b6c:     	subs	x8, x8, #0x1
100768b70:     	str	x8, [x22]
100768b74:     	b.ne	0x100768b88 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x500>
100768b78:     	ldr	x8, [x22, #0x8]
100768b7c:     	ldr	x8, [x8, #0x30]
100768b80:     	mov	x0, x22
100768b84:     	blr	x8
100768b88:     	ldr	q0, [sp, #0x30]
100768b8c:     	str	q0, [sp, #0x90]
100768b90:     	ldr	x8, [sp, #0x40]
100768b94:     	str	x8, [sp, #0xa0]
100768b98:     	ldr	x8, [x20]
100768b9c:     	subs	x8, x8, #0x1
100768ba0:     	str	x8, [x20]
100768ba4:     	b.eq	0x100768c78 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x5f0>
100768ba8:     	ldr	x8, [x19]
100768bac:     	subs	x8, x8, #0x1
100768bb0:     	str	x8, [x19]
100768bb4:     	b.eq	0x100768c98 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x610>
100768bb8:     	ldr	x8, [sp, #0xa0]
100768bbc:     	ldp	x0, x20, [x21, #0x60]
100768bc0:     	ldr	x19, [x21, #0x70]
100768bc4:     	ldr	q0, [sp, #0x90]
100768bc8:     	str	q0, [x21, #0x60]
100768bcc:     	str	x8, [x21, #0x70]
100768bd0:     	cbz	x0, 0x100768bf0 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x568>
100768bd4:     	ldr	x8, [x0]
100768bd8:     	subs	x8, x8, #0x1
100768bdc:     	str	x8, [x0]
100768be0:     	b.ne	0x100768bf0 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x568>
100768be4:     	ldr	x8, [x0, #0x8]
100768be8:     	ldr	x8, [x8, #0x30]
100768bec:     	blr	x8
100768bf0:     	cbz	x20, 0x100768c14 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x58c>
100768bf4:     	ldr	x8, [x20]
100768bf8:     	subs	x8, x8, #0x1
100768bfc:     	str	x8, [x20]
100768c00:     	b.ne	0x100768c14 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x58c>
100768c04:     	ldr	x8, [x20, #0x8]
100768c08:     	ldr	x8, [x8, #0x30]
100768c0c:     	mov	x0, x20
100768c10:     	blr	x8
100768c14:     	mov	x27, #0x0               ; =0
100768c18:     	cbz	x19, 0x100768c3c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x5b4>
100768c1c:     	ldr	x8, [x19]
100768c20:     	subs	x8, x8, #0x1
100768c24:     	str	x8, [x19]
100768c28:     	b.ne	0x100768c3c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x5b4>
100768c2c:     	ldr	x8, [x19, #0x8]
100768c30:     	ldr	x8, [x8, #0x30]
100768c34:     	mov	x0, x19
100768c38:     	blr	x8
100768c3c:     	ldur	x8, [x29, #-0x60]
100768c40:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100768c44:     	ldr	x9, [x9, #0x10]
100768c48:     	ldr	x9, [x9]
100768c4c:     	cmp	x9, x8
100768c50:     	b.ne	0x10076939c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xd14>
100768c54:     	mov	x0, x27
100768c58:     	ldp	x29, x30, [sp, #0x150]
100768c5c:     	ldp	x20, x19, [sp, #0x140]
100768c60:     	ldp	x22, x21, [sp, #0x130]
100768c64:     	ldp	x24, x23, [sp, #0x120]
100768c68:     	ldp	x26, x25, [sp, #0x110]
100768c6c:     	ldp	x28, x27, [sp, #0x100]
100768c70:     	add	sp, sp, #0x160
100768c74:     	ret
100768c78:     	ldr	x8, [x20, #0x8]
100768c7c:     	ldr	x8, [x8, #0x30]
100768c80:     	mov	x0, x20
100768c84:     	blr	x8
100768c88:     	ldr	x8, [x19]
100768c8c:     	subs	x8, x8, #0x1
100768c90:     	str	x8, [x19]
100768c94:     	b.ne	0x100768bb8 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x530>
100768c98:     	ldr	x8, [x19, #0x8]
100768c9c:     	ldr	x8, [x8, #0x30]
100768ca0:     	mov	x0, x19
100768ca4:     	blr	x8
100768ca8:     	b	0x100768bb8 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x530>
100768cac:     	ldr	x8, [x0, #0x8]
100768cb0:     	ldr	x8, [x8, #0x30]
100768cb4:     	blr	x8
100768cb8:     	ldr	x8, [x23]
100768cbc:     	subs	x8, x8, #0x1
100768cc0:     	str	x8, [x23]
100768cc4:     	b.ne	0x100768b48 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x4c0>
100768cc8:     	b	0x100768b38 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x4b0>
100768ccc:     	ldr	x8, [x25, #0x8]
100768cd0:     	ldr	x8, [x8, #0x30]
100768cd4:     	mov	x0, x25
100768cd8:     	blr	x8
100768cdc:     	cbnz	x24, 0x100768a30 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x3a8>
100768ce0:     	b	0x100768a40 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x3b8>
100768ce4:     	ldr	x8, [x24, #0x8]
100768ce8:     	ldr	x8, [x8, #0x30]
100768cec:     	mov	x0, x24
100768cf0:     	blr	x8
100768cf4:     	ldr	q0, [sp, #0x50]
100768cf8:     	str	q0, [sp, #0x90]
100768cfc:     	ldr	x24, [sp, #0x60]
100768d00:     	str	x24, [sp, #0xa0]
100768d04:     	cbnz	x24, 0x100768a54 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x3cc>
100768d08:     	b	0x100768984 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x2fc>
100768d0c:     	ldr	q0, [x21, #0x60]
100768d10:     	str	q0, [sp, #0x90]
100768d14:     	ldr	x8, [x21, #0x70]
100768d18:     	str	x8, [sp, #0xa0]
100768d1c:     	stp	xzr, xzr, [x21, #0x68]
100768d20:     	str	xzr, [x21, #0x60]
100768d24:     	mov	w1, #0x2a               ; =42
100768d28:     	b	0x100768d64 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x6dc>
100768d2c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100768d30:     	ldr	x2, [x8, #0xfc8]
100768d34:     	mov	w8, #0x2c               ; =44
100768d38:     	str	w8, [x23, #0x28]
100768d3c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100768d40:     	ldr	x8, [x8, #0x170]
100768d44:     	ldr	x1, [x8]
100768d48:     	mov	x0, x21
100768d4c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100768d50:     	str	x0, [sp, #0x90]
100768d54:     	add	x1, sp, #0x90
100768d58:     	mov	x0, x21
100768d5c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100768d60:     	mov	w1, #0x2c               ; =44
100768d64:     	ldr	q0, [sp, #0x90]
100768d68:     	stur	q0, [x29, #-0x80]
100768d6c:     	ldr	x8, [sp, #0xa0]
100768d70:     	stur	x8, [x29, #-0x70]
100768d74:     	stp	xzr, xzr, [sp, #0x98]
100768d78:     	str	xzr, [sp, #0x90]
100768d7c:     	ldr	x9, [x21, #0x140]
100768d80:     	cbz	x9, 0x100768d90 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x708>
100768d84:     	ldr	x8, [x9]
100768d88:     	add	x8, x8, #0x1
100768d8c:     	str	x8, [x9]
100768d90:     	str	x9, [sp, #0x28]
100768d94:     	ldur	x27, [x29, #-0x70]
100768d98:     	mov	x0, x23
100768d9c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100768da0:     	cbz	x27, 0x100768db4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x72c>
100768da4:     	str	x27, [x0, #0x10]
100768da8:     	ldr	x8, [x27]
100768dac:     	add	x8, x8, #0x1
100768db0:     	str	x8, [x27]
100768db4:     	ldur	x8, [x29, #-0x70]
100768db8:     	cbz	x8, 0x100768de4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x75c>
100768dbc:     	ldr	x9, [x8]
100768dc0:     	subs	x9, x9, #0x1
100768dc4:     	str	x9, [x8]
100768dc8:     	b.ne	0x100768de4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x75c>
100768dcc:     	ldr	x9, [x8, #0x8]
100768dd0:     	ldr	x9, [x9, #0x30]
100768dd4:     	mov	x27, x0
100768dd8:     	mov	x0, x8
100768ddc:     	blr	x9
100768de0:     	mov	x0, x27
100768de4:     	stur	x0, [x29, #-0x70]
100768de8:     	sub	x1, x29, #0x80
100768dec:     	mov	x0, x21
100768df0:     	bl	0x1007694c4 <_PUBLISH_CURRENT_EXCEPTION>
100768df4:     	ldr	x8, [x21, #0x140]
100768df8:     	ldr	x1, [x8, #0x8]
100768dfc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100768e00:     	ldr	x8, [x8, #0xc0]
100768e04:     	ldr	x2, [x8]
100768e08:     	mov	x0, x21
100768e0c:     	bl	0x100769604 <_EXCEPTION_MATCH_BOOL>
100768e10:     	str	w0, [sp, #0x24]
100768e14:     	cbz	w0, 0x100768eac <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x824>
100768e18:     	ldr	x8, [x21, #0x140]
100768e1c:     	ldr	x9, [x8, #0x8]
100768e20:     	ldr	x10, [x8, #0x28]
100768e24:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100768e28:     	ldr	x27, [x27, #0x388]
100768e2c:     	cmp	x10, #0x0
100768e30:     	csel	x10, x27, x10, eq
100768e34:     	mov	w11, #0x29              ; =41
100768e38:     	str	w11, [x23, #0x28]
100768e3c:     	stp	x9, x8, [x29, #-0xa0]
100768e40:     	stur	x10, [x29, #-0x90]
100768e44:     	sub	x2, x29, #0xa0
100768e48:     	mov	x0, x21
100768e4c:     	mov	x1, x24
100768e50:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100768e54:     	cbz	x0, 0x100768f88 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x900>
100768e58:     	mov	x28, x0
100768e5c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100768e60:     	ldr	x8, [x8, #0x3a0]
100768e64:     	cmp	x0, x8
100768e68:     	b.eq	0x100768f4c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x8c4>
100768e6c:     	mov	w9, #0x0                ; =0
100768e70:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100768e74:     	ldr	x8, [x8, #0x380]
100768e78:     	cmp	x28, x8
100768e7c:     	b.eq	0x100768f50 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x8c8>
100768e80:     	cmp	x28, x27
100768e84:     	b.eq	0x100768f50 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x8c8>
100768e88:     	ldr	x8, [x28, #0x8]
100768e8c:     	ldr	x9, [x8, #0x60]
100768e90:     	cbz	x9, 0x100768ee0 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x858>
100768e94:     	ldr	x9, [x9, #0x48]
100768e98:     	cbz	x9, 0x100768ee0 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x858>
100768e9c:     	mov	x0, x28
100768ea0:     	blr	x9
100768ea4:     	sxtw	x0, w0
100768ea8:     	b	0x100768f44 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x8bc>
100768eac:     	add	x1, sp, #0x90
100768eb0:     	mov	x0, x21
100768eb4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100768eb8:     	tbz	w0, #0x0, 0x100769070 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x9e8>
100768ebc:     	mov	w27, #0x0               ; =0
100768ec0:     	ldr	x8, [sp, #0xa0]
100768ec4:     	cbz	x8, 0x100768fa4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x91c>
100768ec8:     	ldr	x9, [x8, #0x18]
100768ecc:     	cmp	x9, x23
100768ed0:     	b.ne	0x100768fa4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x91c>
100768ed4:     	ldr	w8, [x8, #0x24]
100768ed8:     	str	w8, [x23, #0x28]
100768edc:     	b	0x100768fa4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x91c>
100768ee0:     	ldr	x9, [x8, #0x70]
100768ee4:     	cbz	x9, 0x100768f2c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x8a4>
100768ee8:     	ldr	x9, [x9]
100768eec:     	cbz	x9, 0x100768f2c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x8a4>
100768ef0:     	mov	x0, x28
100768ef4:     	blr	x9
100768ef8:     	b	0x100768f44 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x8bc>
100768efc:     	ldr	q0, [x21, #0x60]
100768f00:     	str	q0, [sp, #0x90]
100768f04:     	ldr	x8, [x21, #0x70]
100768f08:     	str	x8, [sp, #0xa0]
100768f0c:     	stp	xzr, xzr, [x21, #0x68]
100768f10:     	str	xzr, [x21, #0x60]
100768f14:     	ldr	x8, [x27]
100768f18:     	subs	x8, x8, #0x1
100768f1c:     	str	x8, [x27]
100768f20:     	b.eq	0x100769240 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xbb8>
100768f24:     	mov	w1, #0x2b               ; =43
100768f28:     	b	0x100768d64 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x6dc>
100768f2c:     	ldr	x8, [x8, #0x68]
100768f30:     	cbz	x8, 0x100768f4c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x8c4>
100768f34:     	ldr	x8, [x8]
100768f38:     	cbz	x8, 0x100768f4c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x8c4>
100768f3c:     	mov	x0, x28
100768f40:     	blr	x8
100768f44:     	cmp	x0, #0x0
100768f48:     	b.le	0x1007691c0 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xb38>
100768f4c:     	mov	w9, #0x1                ; =1
100768f50:     	ldr	x8, [x28]
100768f54:     	subs	x8, x8, #0x1
100768f58:     	str	x8, [x28]
100768f5c:     	b.ne	0x100768f78 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x8f0>
100768f60:     	ldr	x8, [x28, #0x8]
100768f64:     	ldr	x8, [x8, #0x30]
100768f68:     	mov	x0, x28
100768f6c:     	mov	x28, x9
100768f70:     	blr	x8
100768f74:     	mov	x9, x28
100768f78:     	cbz	w9, 0x10076905c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x9d4>
100768f7c:     	cmn	w9, #0x1
100768f80:     	adrp	x28, 0x102600000 <__MergedGlobals.136+0xa38>
100768f84:     	b.ne	0x100769080 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x9f8>
100768f88:     	ldr	q0, [x21, #0x60]
100768f8c:     	str	q0, [sp, #0x90]
100768f90:     	ldr	x8, [x21, #0x70]
100768f94:     	str	x8, [sp, #0xa0]
100768f98:     	stp	xzr, xzr, [x21, #0x68]
100768f9c:     	str	xzr, [x21, #0x60]
100768fa0:     	mov	w27, #0x29              ; =41
100768fa4:     	ldr	q0, [sp, #0x90]
100768fa8:     	stur	q0, [x29, #-0xa0]
100768fac:     	ldr	x8, [sp, #0xa0]
100768fb0:     	stur	x8, [x29, #-0x90]
100768fb4:     	stp	xzr, xzr, [sp, #0x98]
100768fb8:     	str	xzr, [sp, #0x90]
100768fbc:     	ldr	x0, [x21, #0x140]
100768fc0:     	ldr	x8, [sp, #0x28]
100768fc4:     	str	x8, [x21, #0x140]
100768fc8:     	cbz	x0, 0x100768fe8 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x960>
100768fcc:     	ldr	x8, [x0]
100768fd0:     	subs	x8, x8, #0x1
100768fd4:     	str	x8, [x0]
100768fd8:     	b.ne	0x100768fe8 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x960>
100768fdc:     	ldr	x8, [x0, #0x8]
100768fe0:     	ldr	x8, [x8, #0x30]
100768fe4:     	blr	x8
100768fe8:     	ldur	q0, [x29, #-0xa0]
100768fec:     	str	q0, [sp, #0x70]
100768ff0:     	ldur	x8, [x29, #-0x90]
100768ff4:     	str	x8, [sp, #0x80]
100768ff8:     	stp	xzr, xzr, [sp, #0x98]
100768ffc:     	str	xzr, [sp, #0x90]
100769000:     	ldr	w8, [sp, #0x24]
100769004:     	cbz	w8, 0x10076901c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x994>
100769008:     	ldur	q0, [x29, #-0xa0]
10076900c:     	str	q0, [sp, #0x90]
100769010:     	ldur	x8, [x29, #-0x90]
100769014:     	str	x8, [sp, #0xa0]
100769018:     	b	0x1007689e0 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x358>
10076901c:     	mov	w8, #0x29               ; =41
100769020:     	str	w8, [x23, #0x28]
100769024:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100769028:     	ldr	x2, [x8, #0xfd8]
10076902c:     	mov	x0, x21
100769030:     	mov	x1, x24
100769034:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100769038:     	cbz	x0, 0x1007690f8 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xa70>
10076903c:     	ldr	x8, [x0]
100769040:     	subs	x8, x8, #0x1
100769044:     	str	x8, [x0]
100769048:     	b.ne	0x100769008 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x980>
10076904c:     	ldr	x8, [x0, #0x8]
100769050:     	ldr	x8, [x8, #0x30]
100769054:     	blr	x8
100769058:     	b	0x100769008 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x980>
10076905c:     	add	x1, sp, #0x90
100769060:     	mov	x0, x21
100769064:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100769068:     	adrp	x28, 0x102600000 <__MergedGlobals.136+0xa38>
10076906c:     	tbnz	w0, #0x0, 0x100768ebc <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x834>
100769070:     	mov	w27, #0x29              ; =41
100769074:     	ldr	x8, [sp, #0xa0]
100769078:     	cbnz	x8, 0x100768ec8 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x840>
10076907c:     	b	0x100768fa4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x91c>
100769080:     	ldr	x0, [x21, #0x140]
100769084:     	ldr	x8, [sp, #0x28]
100769088:     	str	x8, [x21, #0x140]
10076908c:     	cbz	x0, 0x1007690ac <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xa24>
100769090:     	ldr	x8, [x0]
100769094:     	subs	x8, x8, #0x1
100769098:     	str	x8, [x0]
10076909c:     	b.ne	0x1007690ac <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xa24>
1007690a0:     	ldr	x8, [x0, #0x8]
1007690a4:     	ldr	x8, [x8, #0x30]
1007690a8:     	blr	x8
1007690ac:     	ldr	x0, [x21, #0x38]
1007690b0:     	bl	0x100765d54 <_popFrameStack>
1007690b4:     	ldr	x8, [x26]
1007690b8:     	subs	x8, x8, #0x1
1007690bc:     	str	x8, [x26]
1007690c0:     	b.eq	0x10076911c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xa94>
1007690c4:     	ldr	x8, [x25]
1007690c8:     	subs	x8, x8, #0x1
1007690cc:     	str	x8, [x25]
1007690d0:     	b.eq	0x10076913c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xab4>
1007690d4:     	ldr	x8, [x24]
1007690d8:     	subs	x8, x8, #0x1
1007690dc:     	str	x8, [x24]
1007690e0:     	b.eq	0x10076915c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xad4>
1007690e4:     	ldr	x8, [x27]
1007690e8:     	add	x8, x8, #0x1
1007690ec:     	str	x8, [x27]
1007690f0:     	cbnz	x22, 0x10076917c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xaf4>
1007690f4:     	b	0x10076919c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xb14>
1007690f8:     	ldr	q0, [x21, #0x60]
1007690fc:     	str	q0, [sp, #0x90]
100769100:     	ldr	x8, [x21, #0x70]
100769104:     	str	x8, [sp, #0xa0]
100769108:     	stp	xzr, xzr, [x21, #0x68]
10076910c:     	str	xzr, [x21, #0x60]
100769110:     	add	x0, sp, #0x70
100769114:     	bl	0x100769728 <_RELEASE_ERROR_OCCURRED_STATE>
100769118:     	b	0x1007689dc <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x354>
10076911c:     	ldr	x8, [x26, #0x8]
100769120:     	ldr	x8, [x8, #0x30]
100769124:     	mov	x0, x26
100769128:     	blr	x8
10076912c:     	ldr	x8, [x25]
100769130:     	subs	x8, x8, #0x1
100769134:     	str	x8, [x25]
100769138:     	b.ne	0x1007690d4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xa4c>
10076913c:     	ldr	x8, [x25, #0x8]
100769140:     	ldr	x8, [x8, #0x30]
100769144:     	mov	x0, x25
100769148:     	blr	x8
10076914c:     	ldr	x8, [x24]
100769150:     	subs	x8, x8, #0x1
100769154:     	str	x8, [x24]
100769158:     	b.ne	0x1007690e4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xa5c>
10076915c:     	ldr	x8, [x24, #0x8]
100769160:     	ldr	x8, [x8, #0x30]
100769164:     	mov	x0, x24
100769168:     	blr	x8
10076916c:     	ldr	x8, [x27]
100769170:     	add	x8, x8, #0x1
100769174:     	str	x8, [x27]
100769178:     	cbz	x22, 0x10076919c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xb14>
10076917c:     	ldr	x8, [x22]
100769180:     	subs	x8, x8, #0x1
100769184:     	str	x8, [x22]
100769188:     	b.ne	0x10076919c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xb14>
10076918c:     	ldr	x8, [x22, #0x8]
100769190:     	ldr	x8, [x8, #0x30]
100769194:     	mov	x0, x22
100769198:     	blr	x8
10076919c:     	ldr	x8, [x20]
1007691a0:     	subs	x8, x8, #0x1
1007691a4:     	str	x8, [x20]
1007691a8:     	b.ne	0x100768c1c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x594>
1007691ac:     	ldr	x8, [x20, #0x8]
1007691b0:     	ldr	x8, [x8, #0x30]
1007691b4:     	mov	x0, x20
1007691b8:     	blr	x8
1007691bc:     	b	0x100768c1c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x594>
1007691c0:     	csetm	w9, ne
1007691c4:     	ldr	x8, [x28]
1007691c8:     	subs	x8, x8, #0x1
1007691cc:     	str	x8, [x28]
1007691d0:     	b.ne	0x100768f78 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x8f0>
1007691d4:     	b	0x100768f60 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x8d8>
1007691d8:     	ldr	x8, [x27, #0x8]
1007691dc:     	ldr	x8, [x8, #0x30]
1007691e0:     	str	x0, [sp, #0x28]
1007691e4:     	mov	x0, x27
1007691e8:     	blr	x8
1007691ec:     	ldr	x0, [sp, #0x28]
1007691f0:     	ldr	x8, [x28]
1007691f4:     	subs	x8, x8, #0x1
1007691f8:     	str	x8, [x28]
1007691fc:     	b.ne	0x1007688e4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x25c>
100769200:     	ldr	x8, [x28, #0x8]
100769204:     	ldr	x8, [x8, #0x30]
100769208:     	mov	x27, x0
10076920c:     	mov	x0, x28
100769210:     	blr	x8
100769214:     	mov	x0, x27
100769218:     	cbnz	x27, 0x1007688e8 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x260>
10076921c:     	ldr	q0, [x21, #0x60]
100769220:     	str	q0, [sp, #0x90]
100769224:     	ldr	x8, [x21, #0x70]
100769228:     	str	x8, [sp, #0xa0]
10076922c:     	stp	xzr, xzr, [x21, #0x68]
100769230:     	str	xzr, [x21, #0x60]
100769234:     	mov	w1, #0x2b               ; =43
100769238:     	adrp	x28, 0x102600000 <__MergedGlobals.136+0xa38>
10076923c:     	b	0x100768d64 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x6dc>
100769240:     	ldr	x8, [x27, #0x8]
100769244:     	ldr	x8, [x8, #0x30]
100769248:     	mov	x0, x27
10076924c:     	blr	x8
100769250:     	mov	w1, #0x2b               ; =43
100769254:     	b	0x100768d64 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x6dc>
100769258:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076925c:     	ldr	x2, [x8, #0xfd0]
100769260:     	mov	x0, x21
100769264:     	mov	x1, x22
100769268:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
10076926c:     	cbz	x0, 0x1007692f0 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xc68>
100769270:     	mov	x27, x0
100769274:     	mov	w8, #0x29               ; =41
100769278:     	str	w8, [x23, #0x28]
10076927c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100769280:     	ldr	x2, [x8, #0xfd8]
100769284:     	mov	x0, x21
100769288:     	mov	x1, x24
10076928c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100769290:     	cbz	x0, 0x1007689c4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x33c>
100769294:     	ldr	x8, [x0]
100769298:     	subs	x8, x8, #0x1
10076929c:     	str	x8, [x0]
1007692a0:     	b.eq	0x100769310 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xc88>
1007692a4:     	ldr	x8, [x26]
1007692a8:     	subs	x8, x8, #0x1
1007692ac:     	str	x8, [x26]
1007692b0:     	b.eq	0x10076932c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xca4>
1007692b4:     	ldr	x8, [x25]
1007692b8:     	subs	x8, x8, #0x1
1007692bc:     	str	x8, [x25]
1007692c0:     	b.eq	0x10076934c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xcc4>
1007692c4:     	ldr	x8, [x24]
1007692c8:     	subs	x8, x8, #0x1
1007692cc:     	str	x8, [x24]
1007692d0:     	b.eq	0x10076936c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xce4>
1007692d4:     	ldr	x0, [x21, #0x38]
1007692d8:     	bl	0x100765d54 <_popFrameStack>
1007692dc:     	ldr	x8, [x22]
1007692e0:     	subs	x8, x8, #0x1
1007692e4:     	str	x8, [x22]
1007692e8:     	b.ne	0x10076919c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xb14>
1007692ec:     	b	0x10076918c <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xb04>
1007692f0:     	ldr	q0, [x21, #0x60]
1007692f4:     	str	q0, [sp, #0x90]
1007692f8:     	ldr	x8, [x21, #0x70]
1007692fc:     	str	x8, [sp, #0xa0]
100769300:     	stp	xzr, xzr, [x21, #0x68]
100769304:     	str	xzr, [x21, #0x60]
100769308:     	mov	w1, #0x2d               ; =45
10076930c:     	b	0x100768d64 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x6dc>
100769310:     	ldr	x8, [x0, #0x8]
100769314:     	ldr	x8, [x8, #0x30]
100769318:     	blr	x8
10076931c:     	ldr	x8, [x26]
100769320:     	subs	x8, x8, #0x1
100769324:     	str	x8, [x26]
100769328:     	b.ne	0x1007692b4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xc2c>
10076932c:     	ldr	x8, [x26, #0x8]
100769330:     	ldr	x8, [x8, #0x30]
100769334:     	mov	x0, x26
100769338:     	blr	x8
10076933c:     	ldr	x8, [x25]
100769340:     	subs	x8, x8, #0x1
100769344:     	str	x8, [x25]
100769348:     	b.ne	0x1007692c4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xc3c>
10076934c:     	ldr	x8, [x25, #0x8]
100769350:     	ldr	x8, [x8, #0x30]
100769354:     	mov	x0, x25
100769358:     	blr	x8
10076935c:     	ldr	x8, [x24]
100769360:     	subs	x8, x8, #0x1
100769364:     	str	x8, [x24]
100769368:     	b.ne	0x1007692d4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xc4c>
10076936c:     	ldr	x8, [x24, #0x8]
100769370:     	ldr	x8, [x8, #0x30]
100769374:     	mov	x0, x24
100769378:     	blr	x8
10076937c:     	b	0x1007692d4 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0xc4c>
100769380:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100769384:     	ldr	x2, [x8, #0xfb8]
100769388:     	add	x1, sp, #0x90
10076938c:     	mov	x0, x21
100769390:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100769394:     	mov	w1, #0x2b               ; =43
100769398:     	b	0x100768d64 <_impl_backend$services$canvas_mcp_broker$$$function__5_authorize+0x6dc>
10076939c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100769890 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable>:
100769890:     	stp	x28, x27, [sp, #-0x60]!
100769894:     	stp	x26, x25, [sp, #0x10]
100769898:     	stp	x24, x23, [sp, #0x20]
10076989c:     	stp	x22, x21, [sp, #0x30]
1007698a0:     	stp	x20, x19, [sp, #0x40]
1007698a4:     	stp	x29, x30, [sp, #0x50]
1007698a8:     	add	x29, sp, #0x50
1007698ac:     	sub	sp, sp, #0x1a0
1007698b0:     	mov	x24, x0
1007698b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007698b8:     	ldr	x8, [x8, #0x10]
1007698bc:     	ldr	x8, [x8]
1007698c0:     	stur	x8, [x29, #-0x60]
1007698c4:     	ldp	x28, x22, [x2]
1007698c8:     	ldp	x21, x23, [x2, #0x10]
1007698cc:     	ldr	x19, [x2, #0x20]
1007698d0:     	stp	xzr, xzr, [x29, #-0xc0]
1007698d4:     	stur	xzr, [x29, #-0xb0]
1007698d8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007698dc:     	ldr	x25, [x8, #0xe60]
1007698e0:     	cbz	x25, 0x100769920 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x90>
1007698e4:     	ldr	x8, [x25]
1007698e8:     	cmp	x8, #0x2
1007698ec:     	b.lt	0x1007698fc <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x6c>
1007698f0:     	sub	x8, x8, #0x1
1007698f4:     	str	x8, [x25]
1007698f8:     	b	0x100769920 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x90>
1007698fc:     	ldr	x9, [x25, #0x10]
100769900:     	cbz	x9, 0x100769948 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xb8>
100769904:     	subs	x8, x8, #0x1
100769908:     	str	x8, [x25]
10076990c:     	b.ne	0x100769920 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x90>
100769910:     	ldr	x8, [x25, #0x8]
100769914:     	ldr	x8, [x8, #0x30]
100769918:     	mov	x0, x25
10076991c:     	blr	x8
100769920:     	adrp	x20, 0x102600000 <__MergedGlobals.136+0xa38>
100769924:     	add	x20, x20, #0xde8
100769928:     	ldr	x1, [x20]
10076992c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100769930:     	ldr	x2, [x8, #0xa30]
100769934:     	mov	x0, x24
100769938:     	mov	w3, #0x40               ; =64
10076993c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100769940:     	mov	x25, x0
100769944:     	str	x0, [x20, #0x78]
100769948:     	ldr	x9, [x24, #0x38]
10076994c:     	add	x10, x25, #0x58
100769950:     	ldr	x8, [x9, #0x8]
100769954:     	str	x8, [x25, #0x88]
100769958:     	str	x10, [x9, #0x8]
10076995c:     	cbz	x8, 0x1007699a8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x118>
100769960:     	ldrb	w9, [x8, #0x45]
100769964:     	cmp	w9, #0x1
100769968:     	b.eq	0x100769988 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xf8>
10076996c:     	ldr	x9, [x8, #0x38]
100769970:     	ldr	x10, [x8, #0x20]
100769974:     	ldrsw	x11, [x10, #0xa8]
100769978:     	add	x10, x10, x11, lsl #1
10076997c:     	add	x10, x10, #0xb8
100769980:     	cmp	x9, x10
100769984:     	b.lo	0x1007699a8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x118>
100769988:     	ldr	x9, [x25, #0x80]
10076998c:     	cbz	x9, 0x1007699a8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x118>
100769990:     	ldr	x8, [x8, #0x28]
100769994:     	str	x8, [x9, #0x10]
100769998:     	cbz	x8, 0x1007699a8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x118>
10076999c:     	ldr	x9, [x8]
1007699a0:     	add	x9, x9, #0x1
1007699a4:     	str	x9, [x8]
1007699a8:     	str	wzr, [x25, #0x40]
1007699ac:     	ldr	x8, [x25]
1007699b0:     	add	x8, x8, #0x1
1007699b4:     	str	x8, [x25]
1007699b8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007699bc:     	ldr	x1, [x1, #0x2c0]
1007699c0:     	mov	x0, x22
1007699c4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007699c8:     	stp	x23, x28, [sp, #0x80]
1007699cc:     	cbz	w0, 0x100769c3c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x3ac>
1007699d0:     	cmn	w0, #0x1
1007699d4:     	b.ne	0x1007699e8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x158>
1007699d8:     	mov	x27, #0x0               ; =0
1007699dc:     	mov	x28, #0x0               ; =0
1007699e0:     	mov	x26, #0x0               ; =0
1007699e4:     	b	0x100769a6c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1dc>
1007699e8:     	mov	x0, x24
1007699ec:     	mov	x1, x22
1007699f0:     	bl	0x10256fa2c <_BUILTIN_LEN>
1007699f4:     	mov	x26, x0
1007699f8:     	cbz	x0, 0x100769a64 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1d4>
1007699fc:     	mov	x0, x26
100769a00:     	mov	w1, #0x8                ; =8
100769a04:     	bl	0x10243a238 <_RICH_COMPARE_GE_CBOOL_LONG_DIGIT>
100769a08:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100769a0c:     	ldr	x27, [x27, #0x380]
100769a10:     	mov	x20, x27
100769a14:     	cbz	w0, 0x100769a34 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1a4>
100769a18:     	mov	x0, x26
100769a1c:     	mov	w1, #0x64               ; =100
100769a20:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
100769a24:     	cmp	w0, #0x0
100769a28:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100769a2c:     	ldr	x8, [x8, #0x3a0]
100769a30:     	csel	x20, x8, x27, ne
100769a34:     	ldr	x8, [x20]
100769a38:     	add	x8, x8, #0x1
100769a3c:     	str	x8, [x20]
100769a40:     	ldr	x8, [x26]
100769a44:     	subs	x8, x8, #0x1
100769a48:     	str	x8, [x26]
100769a4c:     	b.eq	0x100769a8c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1fc>
100769a50:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100769a54:     	ldr	x8, [x8, #0x3a0]
100769a58:     	cmp	x20, x8
100769a5c:     	b.ne	0x100769aac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x21c>
100769a60:     	b	0x100769b2c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x29c>
100769a64:     	mov	x27, #0x0               ; =0
100769a68:     	mov	x28, #0x0               ; =0
100769a6c:     	ldr	q0, [x24, #0x60]
100769a70:     	stur	q0, [x29, #-0xc0]
100769a74:     	ldr	x8, [x24, #0x70]
100769a78:     	stur	x8, [x29, #-0xb0]
100769a7c:     	stp	xzr, xzr, [x24, #0x68]
100769a80:     	str	xzr, [x24, #0x60]
100769a84:     	mov	w20, #0x30              ; =48
100769a88:     	b	0x100769c7c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x3ec>
100769a8c:     	ldr	x8, [x26, #0x8]
100769a90:     	ldr	x8, [x8, #0x30]
100769a94:     	mov	x0, x26
100769a98:     	blr	x8
100769a9c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100769aa0:     	ldr	x8, [x8, #0x3a0]
100769aa4:     	cmp	x20, x8
100769aa8:     	b.eq	0x100769b2c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x29c>
100769aac:     	cmp	x20, x27
100769ab0:     	b.eq	0x100769af4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x264>
100769ab4:     	ldr	x8, [x20, #0x8]
100769ab8:     	ldr	x9, [x8, #0x60]
100769abc:     	cbz	x9, 0x100769ad8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x248>
100769ac0:     	ldr	x9, [x9, #0x48]
100769ac4:     	cbz	x9, 0x100769ad8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x248>
100769ac8:     	mov	x0, x20
100769acc:     	blr	x9
100769ad0:     	sxtw	x0, w0
100769ad4:     	b	0x100769b24 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x294>
100769ad8:     	ldr	x9, [x8, #0x70]
100769adc:     	cbz	x9, 0x100769b0c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x27c>
100769ae0:     	ldr	x9, [x9]
100769ae4:     	cbz	x9, 0x100769b0c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x27c>
100769ae8:     	mov	x0, x20
100769aec:     	blr	x9
100769af0:     	b	0x100769b24 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x294>
100769af4:     	mov	w26, #0x0               ; =0
100769af8:     	ldr	x8, [x20]
100769afc:     	subs	x8, x8, #0x1
100769b00:     	str	x8, [x20]
100769b04:     	b.ne	0x100769b40 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2b0>
100769b08:     	b	0x100769c28 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x398>
100769b0c:     	ldr	x8, [x8, #0x68]
100769b10:     	cbz	x8, 0x100769b2c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x29c>
100769b14:     	ldr	x8, [x8]
100769b18:     	cbz	x8, 0x100769b2c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x29c>
100769b1c:     	mov	x0, x20
100769b20:     	blr	x8
100769b24:     	cmp	x0, #0x0
100769b28:     	b.le	0x100769c14 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x384>
100769b2c:     	mov	w26, #0x1               ; =1
100769b30:     	ldr	x8, [x20]
100769b34:     	subs	x8, x8, #0x1
100769b38:     	str	x8, [x20]
100769b3c:     	b.eq	0x100769c28 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x398>
100769b40:     	cbz	w26, 0x100769c3c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x3ac>
100769b44:     	cmn	w26, #0x1
100769b48:     	b.eq	0x1007699d8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x148>
100769b4c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100769b50:     	ldr	x1, [x1, #0x2c0]
100769b54:     	mov	x0, x21
100769b58:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100769b5c:     	cbz	w0, 0x10076a040 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x7b0>
100769b60:     	cmn	w0, #0x1
100769b64:     	b.eq	0x100769be8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x358>
100769b68:     	mov	x0, x24
100769b6c:     	mov	x1, x21
100769b70:     	bl	0x10256fa2c <_BUILTIN_LEN>
100769b74:     	cbz	x0, 0x100769be8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x358>
100769b78:     	mov	x20, x0
100769b7c:     	mov	w1, #0x1                ; =1
100769b80:     	bl	0x10243a238 <_RICH_COMPARE_GE_CBOOL_LONG_DIGIT>
100769b84:     	mov	x26, x27
100769b88:     	cbz	w0, 0x100769ba8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x318>
100769b8c:     	mov	x0, x20
100769b90:     	mov	w1, #0x12c              ; =300
100769b94:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
100769b98:     	cmp	w0, #0x0
100769b9c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100769ba0:     	ldr	x8, [x8, #0x3a0]
100769ba4:     	csel	x26, x8, x27, ne
100769ba8:     	ldr	x8, [x26]
100769bac:     	add	x8, x8, #0x1
100769bb0:     	str	x8, [x26]
100769bb4:     	ldr	x8, [x20]
100769bb8:     	subs	x8, x8, #0x1
100769bbc:     	str	x8, [x20]
100769bc0:     	b.eq	0x100769ffc <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x76c>
100769bc4:     	mov	x0, x26
100769bc8:     	bl	0x100768360 <_CHECK_IF_TRUE>
100769bcc:     	ldr	x8, [x26]
100769bd0:     	subs	x8, x8, #0x1
100769bd4:     	str	x8, [x26]
100769bd8:     	b.eq	0x10076a024 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x794>
100769bdc:     	cbz	w0, 0x10076a040 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x7b0>
100769be0:     	cmn	w0, #0x1
100769be4:     	b.ne	0x10076a050 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x7c0>
100769be8:     	mov	x27, #0x0               ; =0
100769bec:     	mov	x28, #0x0               ; =0
100769bf0:     	mov	x26, #0x0               ; =0
100769bf4:     	ldr	q0, [x24, #0x60]
100769bf8:     	stur	q0, [x29, #-0xc0]
100769bfc:     	ldr	x8, [x24, #0x70]
100769c00:     	stur	x8, [x29, #-0xb0]
100769c04:     	stp	xzr, xzr, [x24, #0x68]
100769c08:     	str	xzr, [x24, #0x60]
100769c0c:     	mov	w20, #0x32              ; =50
100769c10:     	b	0x100769c7c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x3ec>
100769c14:     	csetm	w26, ne
100769c18:     	ldr	x8, [x20]
100769c1c:     	subs	x8, x8, #0x1
100769c20:     	str	x8, [x20]
100769c24:     	b.ne	0x100769b40 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2b0>
100769c28:     	ldr	x8, [x20, #0x8]
100769c2c:     	ldr	x8, [x8, #0x30]
100769c30:     	mov	x0, x20
100769c34:     	blr	x8
100769c38:     	cbnz	w26, 0x100769b44 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2b4>
100769c3c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100769c40:     	ldr	x2, [x8, #0xfe0]
100769c44:     	mov	w20, #0x31              ; =49
100769c48:     	str	w20, [x25, #0x28]
100769c4c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100769c50:     	ldr	x8, [x8, #0x1e8]
100769c54:     	ldr	x1, [x8]
100769c58:     	mov	x0, x24
100769c5c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100769c60:     	stur	x0, [x29, #-0xc0]
100769c64:     	sub	x1, x29, #0xc0
100769c68:     	mov	x0, x24
100769c6c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100769c70:     	mov	x27, #0x0               ; =0
100769c74:     	mov	x28, #0x0               ; =0
100769c78:     	mov	x26, #0x0               ; =0
100769c7c:     	ldur	x23, [x29, #-0xb0]
100769c80:     	cbz	x23, 0x100769cb8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x428>
100769c84:     	ldr	x8, [x23, #0x18]
100769c88:     	cmp	x8, x25
100769c8c:     	b.eq	0x100769cf8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x468>
100769c90:     	mov	x0, x25
100769c94:     	mov	x1, x20
100769c98:     	bl	0x102443930 <_MAKE_TRACEBACK>
100769c9c:     	str	x23, [x0, #0x10]
100769ca0:     	ldr	x8, [x23]
100769ca4:     	add	x8, x8, #0x1
100769ca8:     	str	x8, [x23]
100769cac:     	ldur	x8, [x29, #-0xb0]
100769cb0:     	cbnz	x8, 0x100769ccc <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x43c>
100769cb4:     	b	0x100769cf4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x464>
100769cb8:     	mov	x0, x25
100769cbc:     	mov	x1, x20
100769cc0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100769cc4:     	ldur	x8, [x29, #-0xb0]
100769cc8:     	cbz	x8, 0x100769cf4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x464>
100769ccc:     	ldr	x9, [x8]
100769cd0:     	subs	x9, x9, #0x1
100769cd4:     	str	x9, [x8]
100769cd8:     	b.ne	0x100769cf4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x464>
100769cdc:     	ldr	x9, [x8, #0x8]
100769ce0:     	ldr	x9, [x9, #0x30]
100769ce4:     	mov	x20, x0
100769ce8:     	mov	x0, x8
100769cec:     	blr	x9
100769cf0:     	mov	x0, x20
100769cf4:     	stur	x0, [x29, #-0xb0]
100769cf8:     	stp	x28, x27, [sp, #0x30]
100769cfc:     	stp	x19, x26, [sp, #0x20]
100769d00:     	ldp	x23, x8, [sp, #0x80]
100769d04:     	stp	x21, x23, [sp, #0x10]
100769d08:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100769d0c:     	add	x1, x1, #0xbd2
100769d10:     	stp	x8, x22, [sp]
100769d14:     	mov	x0, x25
100769d18:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100769d1c:     	adrp	x20, 0x102600000 <__MergedGlobals.136+0xa38>
100769d20:     	ldr	x0, [x20, #0xe60]
100769d24:     	cmp	x25, x0
100769d28:     	b.ne	0x100769d4c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x4bc>
100769d2c:     	ldr	x8, [x0]
100769d30:     	subs	x8, x8, #0x1
100769d34:     	str	x8, [x0]
100769d38:     	b.ne	0x100769d48 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x4b8>
100769d3c:     	ldr	x8, [x0, #0x8]
100769d40:     	ldr	x8, [x8, #0x30]
100769d44:     	blr	x8
100769d48:     	str	xzr, [x20, #0xe60]
100769d4c:     	ldr	x8, [x24, #0x38]
100769d50:     	ldr	x9, [x8, #0x8]
100769d54:     	ldp	x20, x9, [x9, #0x28]
100769d58:     	str	x9, [x8, #0x8]
100769d5c:     	mov	w8, #-0x1               ; =-1
100769d60:     	str	w8, [x20, #0x40]
100769d64:     	ldr	x0, [x20, #0x10]
100769d68:     	cbz	x0, 0x100769d80 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x4f0>
100769d6c:     	str	xzr, [x20, #0x10]
100769d70:     	ldr	x8, [x0]
100769d74:     	subs	x8, x8, #0x1
100769d78:     	str	x8, [x0]
100769d7c:     	b.eq	0x100769fdc <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x74c>
100769d80:     	ldr	x8, [x20]
100769d84:     	subs	x8, x8, #0x1
100769d88:     	str	x8, [x20]
100769d8c:     	b.ne	0x100769da0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x510>
100769d90:     	ldr	x8, [x20, #0x8]
100769d94:     	ldr	x8, [x8, #0x30]
100769d98:     	mov	x0, x20
100769d9c:     	blr	x8
100769da0:     	str	xzr, [x20, #0x88]
100769da4:     	ldur	q0, [x29, #-0xc0]
100769da8:     	str	q0, [sp, #0x90]
100769dac:     	ldur	x8, [x29, #-0xb0]
100769db0:     	str	x8, [sp, #0xa0]
100769db4:     	stp	xzr, xzr, [x29, #-0xc0]
100769db8:     	stur	xzr, [x29, #-0xb0]
100769dbc:     	cbz	x26, 0x100769de0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x550>
100769dc0:     	ldr	x8, [x26]
100769dc4:     	subs	x8, x8, #0x1
100769dc8:     	str	x8, [x26]
100769dcc:     	b.ne	0x100769de0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x550>
100769dd0:     	ldr	x8, [x26, #0x8]
100769dd4:     	ldr	x8, [x8, #0x30]
100769dd8:     	mov	x0, x26
100769ddc:     	blr	x8
100769de0:     	cbz	x28, 0x100769e04 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x574>
100769de4:     	ldr	x8, [x28]
100769de8:     	subs	x8, x8, #0x1
100769dec:     	str	x8, [x28]
100769df0:     	b.ne	0x100769e04 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x574>
100769df4:     	ldr	x8, [x28, #0x8]
100769df8:     	ldr	x8, [x8, #0x30]
100769dfc:     	mov	x0, x28
100769e00:     	blr	x8
100769e04:     	cbz	x27, 0x100769e28 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x598>
100769e08:     	ldr	x8, [x27]
100769e0c:     	subs	x8, x8, #0x1
100769e10:     	str	x8, [x27]
100769e14:     	b.ne	0x100769e28 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x598>
100769e18:     	ldr	x8, [x27, #0x8]
100769e1c:     	ldr	x8, [x8, #0x30]
100769e20:     	mov	x0, x27
100769e24:     	blr	x8
100769e28:     	ldr	q0, [sp, #0x90]
100769e2c:     	stur	q0, [x29, #-0xc0]
100769e30:     	ldr	x8, [sp, #0xa0]
100769e34:     	stur	x8, [x29, #-0xb0]
100769e38:     	ldr	x0, [sp, #0x88]
100769e3c:     	ldr	x8, [x0]
100769e40:     	subs	x8, x8, #0x1
100769e44:     	str	x8, [x0]
100769e48:     	b.eq	0x100769f4c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x6bc>
100769e4c:     	ldr	x8, [x22]
100769e50:     	subs	x8, x8, #0x1
100769e54:     	str	x8, [x22]
100769e58:     	b.eq	0x100769f68 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x6d8>
100769e5c:     	ldr	x8, [x21]
100769e60:     	subs	x8, x8, #0x1
100769e64:     	str	x8, [x21]
100769e68:     	b.eq	0x100769f88 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x6f8>
100769e6c:     	ldr	x8, [x23]
100769e70:     	subs	x8, x8, #0x1
100769e74:     	str	x8, [x23]
100769e78:     	b.eq	0x100769fa8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x718>
100769e7c:     	ldr	x8, [x19]
100769e80:     	subs	x8, x8, #0x1
100769e84:     	str	x8, [x19]
100769e88:     	b.eq	0x100769fc8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x738>
100769e8c:     	ldur	x8, [x29, #-0xb0]
100769e90:     	ldp	x0, x20, [x24, #0x60]
100769e94:     	ldr	x19, [x24, #0x70]
100769e98:     	ldur	q0, [x29, #-0xc0]
100769e9c:     	str	q0, [x24, #0x60]
100769ea0:     	str	x8, [x24, #0x70]
100769ea4:     	cbz	x0, 0x100769ec4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x634>
100769ea8:     	ldr	x8, [x0]
100769eac:     	subs	x8, x8, #0x1
100769eb0:     	str	x8, [x0]
100769eb4:     	b.ne	0x100769ec4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x634>
100769eb8:     	ldr	x8, [x0, #0x8]
100769ebc:     	ldr	x8, [x8, #0x30]
100769ec0:     	blr	x8
100769ec4:     	cbz	x20, 0x100769ee8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x658>
100769ec8:     	ldr	x8, [x20]
100769ecc:     	subs	x8, x8, #0x1
100769ed0:     	str	x8, [x20]
100769ed4:     	b.ne	0x100769ee8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x658>
100769ed8:     	ldr	x8, [x20, #0x8]
100769edc:     	ldr	x8, [x8, #0x30]
100769ee0:     	mov	x0, x20
100769ee4:     	blr	x8
100769ee8:     	mov	x20, #0x0               ; =0
100769eec:     	cbz	x19, 0x100769f10 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x680>
100769ef0:     	ldr	x8, [x19]
100769ef4:     	subs	x8, x8, #0x1
100769ef8:     	str	x8, [x19]
100769efc:     	b.ne	0x100769f10 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x680>
100769f00:     	ldr	x8, [x19, #0x8]
100769f04:     	ldr	x8, [x8, #0x30]
100769f08:     	mov	x0, x19
100769f0c:     	blr	x8
100769f10:     	ldur	x8, [x29, #-0x60]
100769f14:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100769f18:     	ldr	x9, [x9, #0x10]
100769f1c:     	ldr	x9, [x9]
100769f20:     	cmp	x9, x8
100769f24:     	b.ne	0x10076a7c8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xf38>
100769f28:     	mov	x0, x20
100769f2c:     	add	sp, sp, #0x1a0
100769f30:     	ldp	x29, x30, [sp, #0x50]
100769f34:     	ldp	x20, x19, [sp, #0x40]
100769f38:     	ldp	x22, x21, [sp, #0x30]
100769f3c:     	ldp	x24, x23, [sp, #0x20]
100769f40:     	ldp	x26, x25, [sp, #0x10]
100769f44:     	ldp	x28, x27, [sp], #0x60
100769f48:     	ret
100769f4c:     	ldr	x8, [x0, #0x8]
100769f50:     	ldr	x8, [x8, #0x30]
100769f54:     	blr	x8
100769f58:     	ldr	x8, [x22]
100769f5c:     	subs	x8, x8, #0x1
100769f60:     	str	x8, [x22]
100769f64:     	b.ne	0x100769e5c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x5cc>
100769f68:     	ldr	x8, [x22, #0x8]
100769f6c:     	ldr	x8, [x8, #0x30]
100769f70:     	mov	x0, x22
100769f74:     	blr	x8
100769f78:     	ldr	x8, [x21]
100769f7c:     	subs	x8, x8, #0x1
100769f80:     	str	x8, [x21]
100769f84:     	b.ne	0x100769e6c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x5dc>
100769f88:     	ldr	x8, [x21, #0x8]
100769f8c:     	ldr	x8, [x8, #0x30]
100769f90:     	mov	x0, x21
100769f94:     	blr	x8
100769f98:     	ldr	x8, [x23]
100769f9c:     	subs	x8, x8, #0x1
100769fa0:     	str	x8, [x23]
100769fa4:     	b.ne	0x100769e7c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x5ec>
100769fa8:     	ldr	x8, [x23, #0x8]
100769fac:     	ldr	x8, [x8, #0x30]
100769fb0:     	mov	x0, x23
100769fb4:     	blr	x8
100769fb8:     	ldr	x8, [x19]
100769fbc:     	subs	x8, x8, #0x1
100769fc0:     	str	x8, [x19]
100769fc4:     	b.ne	0x100769e8c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x5fc>
100769fc8:     	ldr	x8, [x19, #0x8]
100769fcc:     	ldr	x8, [x8, #0x30]
100769fd0:     	mov	x0, x19
100769fd4:     	blr	x8
100769fd8:     	b	0x100769e8c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x5fc>
100769fdc:     	ldr	x8, [x0, #0x8]
100769fe0:     	ldr	x8, [x8, #0x30]
100769fe4:     	blr	x8
100769fe8:     	ldr	x8, [x20]
100769fec:     	subs	x8, x8, #0x1
100769ff0:     	str	x8, [x20]
100769ff4:     	b.ne	0x100769da0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x510>
100769ff8:     	b	0x100769d90 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x500>
100769ffc:     	ldr	x8, [x20, #0x8]
10076a000:     	ldr	x8, [x8, #0x30]
10076a004:     	mov	x0, x20
10076a008:     	blr	x8
10076a00c:     	mov	x0, x26
10076a010:     	bl	0x100768360 <_CHECK_IF_TRUE>
10076a014:     	ldr	x8, [x26]
10076a018:     	subs	x8, x8, #0x1
10076a01c:     	str	x8, [x26]
10076a020:     	b.ne	0x100769bdc <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x34c>
10076a024:     	ldr	x8, [x26, #0x8]
10076a028:     	ldr	x8, [x8, #0x30]
10076a02c:     	mov	x20, x0
10076a030:     	mov	x0, x26
10076a034:     	blr	x8
10076a038:     	mov	x0, x20
10076a03c:     	cbnz	w0, 0x100769be0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x350>
10076a040:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076a044:     	ldr	x2, [x8, #0xfe8]
10076a048:     	mov	w20, #0x33              ; =51
10076a04c:     	b	0x100769c48 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x3b8>
10076a050:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076a054:     	ldr	x1, [x1, #0x230]
10076a058:     	mov	x0, x23
10076a05c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10076a060:     	cbz	w0, 0x10076a214 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x984>
10076a064:     	cmn	w0, #0x1
10076a068:     	b.ne	0x10076a098 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x808>
10076a06c:     	mov	x27, #0x0               ; =0
10076a070:     	mov	x28, #0x0               ; =0
10076a074:     	mov	x26, #0x0               ; =0
10076a078:     	ldr	q0, [x24, #0x60]
10076a07c:     	stur	q0, [x29, #-0xc0]
10076a080:     	ldr	x8, [x24, #0x70]
10076a084:     	stur	x8, [x29, #-0xb0]
10076a088:     	stp	xzr, xzr, [x24, #0x68]
10076a08c:     	str	xzr, [x24, #0x60]
10076a090:     	mov	w20, #0x34              ; =52
10076a094:     	b	0x100769c7c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x3ec>
10076a098:     	mov	x0, x24
10076a09c:     	mov	x1, x23
10076a0a0:     	bl	0x10256fa2c <_BUILTIN_LEN>
10076a0a4:     	cbz	x0, 0x10076a134 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x8a4>
10076a0a8:     	mov	x20, x0
10076a0ac:     	mov	w1, #0x1                ; =1
10076a0b0:     	bl	0x10243a238 <_RICH_COMPARE_GE_CBOOL_LONG_DIGIT>
10076a0b4:     	cmp	w0, #0x0
10076a0b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076a0bc:     	ldr	x8, [x8, #0x3a0]
10076a0c0:     	csel	x26, x8, x27, ne
10076a0c4:     	mov	x0, x26
10076a0c8:     	bl	0x100768360 <_CHECK_IF_TRUE>
10076a0cc:     	cmn	w0, #0x1
10076a0d0:     	b.eq	0x10076a15c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x8cc>
10076a0d4:     	cbz	w0, 0x10076a0f4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x864>
10076a0d8:     	mov	x0, x20
10076a0dc:     	mov	w1, #0xc8               ; =200
10076a0e0:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
10076a0e4:     	cmp	w0, #0x0
10076a0e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076a0ec:     	ldr	x8, [x8, #0x3a0]
10076a0f0:     	csel	x26, x8, x27, ne
10076a0f4:     	ldr	x8, [x26]
10076a0f8:     	add	x8, x8, #0x1
10076a0fc:     	str	x8, [x26]
10076a100:     	ldr	x8, [x20]
10076a104:     	subs	x8, x8, #0x1
10076a108:     	str	x8, [x20]
10076a10c:     	b.eq	0x10076a1c8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x938>
10076a110:     	mov	x0, x26
10076a114:     	bl	0x100768360 <_CHECK_IF_TRUE>
10076a118:     	ldr	x8, [x26]
10076a11c:     	subs	x8, x8, #0x1
10076a120:     	str	x8, [x26]
10076a124:     	b.eq	0x10076a1f0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x960>
10076a128:     	cmn	w0, #0x1
10076a12c:     	b.ne	0x10076a210 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x980>
10076a130:     	b	0x10076a06c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x7dc>
10076a134:     	ldr	q0, [x24, #0x60]
10076a138:     	stur	q0, [x29, #-0xc0]
10076a13c:     	ldr	x8, [x24, #0x70]
10076a140:     	stur	x8, [x29, #-0xb0]
10076a144:     	stp	xzr, xzr, [x24, #0x68]
10076a148:     	str	xzr, [x24, #0x60]
10076a14c:     	stur	x8, [x29, #-0x70]
10076a150:     	ldur	q0, [x29, #-0xc0]
10076a154:     	stur	q0, [x29, #-0x80]
10076a158:     	b	0x10076a1a4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x914>
10076a15c:     	ldr	q0, [x24, #0x60]
10076a160:     	stur	q0, [x29, #-0xc0]
10076a164:     	ldr	x8, [x24, #0x70]
10076a168:     	stp	xzr, xzr, [x24, #0x68]
10076a16c:     	str	xzr, [x24, #0x60]
10076a170:     	stur	x8, [x29, #-0x70]
10076a174:     	ldur	q0, [x29, #-0xc0]
10076a178:     	stur	q0, [x29, #-0x80]
10076a17c:     	stp	xzr, xzr, [x29, #-0xb8]
10076a180:     	stur	xzr, [x29, #-0xc0]
10076a184:     	ldr	x8, [x20]
10076a188:     	subs	x8, x8, #0x1
10076a18c:     	str	x8, [x20]
10076a190:     	b.ne	0x10076a1a4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x914>
10076a194:     	ldr	x8, [x20, #0x8]
10076a198:     	ldr	x8, [x8, #0x30]
10076a19c:     	mov	x0, x20
10076a1a0:     	blr	x8
10076a1a4:     	mov	x27, #0x0               ; =0
10076a1a8:     	mov	x28, #0x0               ; =0
10076a1ac:     	mov	x26, #0x0               ; =0
10076a1b0:     	ldur	q0, [x29, #-0x80]
10076a1b4:     	stur	q0, [x29, #-0xc0]
10076a1b8:     	ldur	x8, [x29, #-0x70]
10076a1bc:     	stur	x8, [x29, #-0xb0]
10076a1c0:     	mov	w20, #0x34              ; =52
10076a1c4:     	b	0x100769c7c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x3ec>
10076a1c8:     	ldr	x8, [x20, #0x8]
10076a1cc:     	ldr	x8, [x8, #0x30]
10076a1d0:     	mov	x0, x20
10076a1d4:     	blr	x8
10076a1d8:     	mov	x0, x26
10076a1dc:     	bl	0x100768360 <_CHECK_IF_TRUE>
10076a1e0:     	ldr	x8, [x26]
10076a1e4:     	subs	x8, x8, #0x1
10076a1e8:     	str	x8, [x26]
10076a1ec:     	b.ne	0x10076a128 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x898>
10076a1f0:     	ldr	x8, [x26, #0x8]
10076a1f4:     	ldr	x8, [x8, #0x30]
10076a1f8:     	mov	x20, x0
10076a1fc:     	mov	x0, x26
10076a200:     	blr	x8
10076a204:     	mov	x0, x20
10076a208:     	cmn	w0, #0x1
10076a20c:     	b.eq	0x10076a06c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x7dc>
10076a210:     	cbnz	w0, 0x10076a224 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x994>
10076a214:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076a218:     	ldr	x2, [x8, #0xff0]
10076a21c:     	mov	w20, #0x35              ; =53
10076a220:     	b	0x100769c48 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x3b8>
10076a224:     	mov	x0, x24
10076a228:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10076a22c:     	mov	x26, x0
10076a230:     	mov	x0, x23
10076a234:     	bl	0x10249b170 <_MAKE_ITERATOR>
10076a238:     	str	x0, [sp, #0x68]
10076a23c:     	mov	x27, #0x0               ; =0
10076a240:     	mov	x28, #0x0               ; =0
10076a244:     	cbz	x0, 0x10076a728 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xe98>
10076a248:     	ldr	x8, [sp, #0x68]
10076a24c:     	ldr	x8, [x8, #0x8]
10076a250:     	ldr	x8, [x8, #0xe0]
10076a254:     	cbz	x8, 0x10076a908 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1078>
10076a258:     	ldr	x0, [sp, #0x68]
10076a25c:     	blr	x8
10076a260:     	str	x0, [sp, #0x78]
10076a264:     	cbz	x0, 0x10076a918 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1088>
10076a268:     	cbz	x28, 0x10076a2c0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xa30>
10076a26c:     	ldr	x8, [x28]
10076a270:     	subs	x8, x8, #0x1
10076a274:     	str	x8, [x28]
10076a278:     	b.ne	0x10076a28c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x9fc>
10076a27c:     	ldr	x8, [x28, #0x8]
10076a280:     	ldr	x8, [x8, #0x30]
10076a284:     	mov	x0, x28
10076a288:     	blr	x8
10076a28c:     	ldr	x9, [sp, #0x78]
10076a290:     	ldr	x8, [x9]
10076a294:     	add	x8, x8, #0x1
10076a298:     	str	x8, [x9]
10076a29c:     	ldr	x8, [x28]
10076a2a0:     	subs	x8, x8, #0x1
10076a2a4:     	str	x8, [x28]
10076a2a8:     	b.ne	0x10076a2d0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xa40>
10076a2ac:     	ldr	x8, [x28, #0x8]
10076a2b0:     	ldr	x8, [x8, #0x30]
10076a2b4:     	mov	x0, x28
10076a2b8:     	blr	x8
10076a2bc:     	b	0x10076a2d0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xa40>
10076a2c0:     	ldr	x9, [sp, #0x78]
10076a2c4:     	ldr	x8, [x9]
10076a2c8:     	add	x8, x8, #0x1
10076a2cc:     	str	x8, [x9]
10076a2d0:     	ldr	x0, [sp, #0x78]
10076a2d4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076a2d8:     	ldr	x1, [x1, #0x98]
10076a2dc:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10076a2e0:     	cmn	w0, #0x1
10076a2e4:     	b.eq	0x10076a748 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xeb8>
10076a2e8:     	cmp	w0, #0x0
10076a2ec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076a2f0:     	ldr	x8, [x8, #0x3a0]
10076a2f4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076a2f8:     	ldr	x9, [x9, #0x380]
10076a2fc:     	csel	x0, x9, x8, eq
10076a300:     	bl	0x100768360 <_CHECK_IF_TRUE>
10076a304:     	cbz	w0, 0x10076a78c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xefc>
10076a308:     	cmn	w0, #0x1
10076a30c:     	b.eq	0x10076a748 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xeb8>
10076a310:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10076a314:     	add	x8, x8, #0xf78
10076a318:     	ldr	x2, [x8, #0x160]
10076a31c:     	mov	x0, x24
10076a320:     	ldr	x1, [sp, #0x78]
10076a324:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076a328:     	cbz	x0, 0x10076a748 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xeb8>
10076a32c:     	mov	x20, x0
10076a330:     	mov	w8, #0x38               ; =56
10076a334:     	str	w8, [x25, #0x28]
10076a338:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076a33c:     	ldr	x2, [x8, #0xff8]
10076a340:     	mov	x0, x24
10076a344:     	mov	x1, x20
10076a348:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10076a34c:     	mov	x28, x0
10076a350:     	ldr	x8, [x20]
10076a354:     	subs	x8, x8, #0x1
10076a358:     	str	x8, [x20]
10076a35c:     	b.ne	0x10076a370 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xae0>
10076a360:     	ldr	x8, [x20, #0x8]
10076a364:     	ldr	x8, [x8, #0x30]
10076a368:     	mov	x0, x20
10076a36c:     	blr	x8
10076a370:     	cbz	x28, 0x10076a748 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xeb8>
10076a374:     	mov	x0, x28
10076a378:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076a37c:     	ldr	x1, [x1, #0x2c0]
10076a380:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10076a384:     	mov	x20, x0
10076a388:     	ldr	x8, [x28]
10076a38c:     	subs	x8, x8, #0x1
10076a390:     	str	x8, [x28]
10076a394:     	b.ne	0x10076a3a8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xb18>
10076a398:     	ldr	x8, [x28, #0x8]
10076a39c:     	ldr	x8, [x8, #0x30]
10076a3a0:     	mov	x0, x28
10076a3a4:     	blr	x8
10076a3a8:     	cmn	w20, #0x1
10076a3ac:     	b.eq	0x10076a748 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xeb8>
10076a3b0:     	cmp	w20, #0x0
10076a3b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076a3b8:     	ldr	x8, [x8, #0x3a0]
10076a3bc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076a3c0:     	ldr	x9, [x9, #0x380]
10076a3c4:     	csel	x0, x9, x8, eq
10076a3c8:     	bl	0x100768360 <_CHECK_IF_TRUE>
10076a3cc:     	cbz	w0, 0x10076a78c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xefc>
10076a3d0:     	cmn	w0, #0x1
10076a3d4:     	b.eq	0x10076a748 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xeb8>
10076a3d8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10076a3dc:     	add	x8, x8, #0xf78
10076a3e0:     	ldr	x2, [x8, #0x168]
10076a3e4:     	mov	x0, x24
10076a3e8:     	ldr	x1, [sp, #0x78]
10076a3ec:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
10076a3f0:     	str	x0, [sp, #0x70]
10076a3f4:     	cbz	x0, 0x10076a824 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xf94>
10076a3f8:     	cbz	x27, 0x10076a41c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xb8c>
10076a3fc:     	ldr	x8, [x27]
10076a400:     	subs	x8, x8, #0x1
10076a404:     	str	x8, [x27]
10076a408:     	b.ne	0x10076a41c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xb8c>
10076a40c:     	ldr	x8, [x27, #0x8]
10076a410:     	ldr	x8, [x8, #0x30]
10076a414:     	mov	x0, x27
10076a418:     	blr	x8
10076a41c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076a420:     	ldr	x2, [x8, #0x8]
10076a424:     	mov	x0, x24
10076a428:     	ldr	x1, [sp, #0x70]
10076a42c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076a430:     	cbz	x0, 0x10076a7d4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xf44>
10076a434:     	mov	x20, x0
10076a438:     	mov	w8, #0x3b               ; =59
10076a43c:     	str	w8, [x25, #0x28]
10076a440:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076a444:     	ldr	x2, [x8, #0x10]
10076a448:     	mov	x0, x24
10076a44c:     	mov	x1, x20
10076a450:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10076a454:     	mov	x27, x0
10076a458:     	ldr	x8, [x20]
10076a45c:     	subs	x8, x8, #0x1
10076a460:     	str	x8, [x20]
10076a464:     	b.ne	0x10076a478 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xbe8>
10076a468:     	ldr	x8, [x20, #0x8]
10076a46c:     	ldr	x8, [x8, #0x30]
10076a470:     	mov	x0, x20
10076a474:     	blr	x8
10076a478:     	cbz	x27, 0x10076a7d4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xf44>
10076a47c:     	mov	x0, x27
10076a480:     	bl	0x100768360 <_CHECK_IF_TRUE>
10076a484:     	mov	x20, x0
10076a488:     	ldr	x8, [x27]
10076a48c:     	subs	x8, x8, #0x1
10076a490:     	str	x8, [x27]
10076a494:     	b.ne	0x10076a4a8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xc18>
10076a498:     	ldr	x8, [x27, #0x8]
10076a49c:     	ldr	x8, [x8, #0x30]
10076a4a0:     	mov	x0, x27
10076a4a4:     	blr	x8
10076a4a8:     	cbz	w20, 0x10076a7f4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xf64>
10076a4ac:     	cmn	w20, #0x1
10076a4b0:     	b.eq	0x10076a7d4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xf44>
10076a4b4:     	cbz	x26, 0x10076a848 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xfb8>
10076a4b8:     	mov	x0, x24
10076a4bc:     	mov	x1, x26
10076a4c0:     	ldr	x2, [sp, #0x70]
10076a4c4:     	bl	0x102569ef8 <_DICT_HAS_ITEM>
10076a4c8:     	cbnz	w0, 0x10076a7cc <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xf3c>
10076a4cc:     	mov	x0, x24
10076a4d0:     	ldr	x1, [sp, #0x70]
10076a4d4:     	bl	0x10256fa2c <_BUILTIN_LEN>
10076a4d8:     	cbz	x0, 0x10076a7d4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xf44>
10076a4dc:     	mov	x20, x0
10076a4e0:     	mov	w1, #0x80               ; =128
10076a4e4:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
10076a4e8:     	mov	x27, x0
10076a4ec:     	ldr	x8, [x20]
10076a4f0:     	subs	x8, x8, #0x1
10076a4f4:     	str	x8, [x20]
10076a4f8:     	b.eq	0x10076a504 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xc74>
10076a4fc:     	cbz	w27, 0x10076a518 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xc88>
10076a500:     	b	0x10076a7f4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xf64>
10076a504:     	ldr	x8, [x20, #0x8]
10076a508:     	ldr	x8, [x8, #0x30]
10076a50c:     	mov	x0, x20
10076a510:     	blr	x8
10076a514:     	tbnz	w27, #0x0, 0x10076a7f4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xf64>
10076a518:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10076a51c:     	add	x8, x8, #0xf78
10076a520:     	ldr	x2, [x8, #0x160]
10076a524:     	mov	x0, x24
10076a528:     	ldr	x1, [sp, #0x78]
10076a52c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076a530:     	cbz	x0, 0x10076a76c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xedc>
10076a534:     	mov	x20, x0
10076a538:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076a53c:     	ldr	x23, [x8, #0x28]
10076a540:     	mov	x0, x24
10076a544:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10076a548:     	mov	x28, x0
10076a54c:     	mov	w8, #0x3d               ; =61
10076a550:     	str	w8, [x25, #0x28]
10076a554:     	stp	x23, x0, [x29, #-0x80]
10076a558:     	sub	x2, x29, #0x80
10076a55c:     	mov	x0, x24
10076a560:     	mov	x1, x20
10076a564:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10076a568:     	mov	x27, x0
10076a56c:     	ldr	x8, [x20]
10076a570:     	subs	x8, x8, #0x1
10076a574:     	str	x8, [x20]
10076a578:     	b.eq	0x10076a594 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xd04>
10076a57c:     	ldr	x8, [x28]
10076a580:     	subs	x8, x8, #0x1
10076a584:     	str	x8, [x28]
10076a588:     	b.eq	0x10076a5b4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xd24>
10076a58c:     	cbnz	x27, 0x10076a5c8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xd38>
10076a590:     	b	0x10076a76c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xedc>
10076a594:     	ldr	x8, [x20, #0x8]
10076a598:     	ldr	x8, [x8, #0x30]
10076a59c:     	mov	x0, x20
10076a5a0:     	blr	x8
10076a5a4:     	ldr	x8, [x28]
10076a5a8:     	subs	x8, x8, #0x1
10076a5ac:     	str	x8, [x28]
10076a5b0:     	b.ne	0x10076a58c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xcfc>
10076a5b4:     	ldr	x8, [x28, #0x8]
10076a5b8:     	ldr	x8, [x8, #0x30]
10076a5bc:     	mov	x0, x28
10076a5c0:     	blr	x8
10076a5c4:     	cbz	x27, 0x10076a76c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xedc>
10076a5c8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10076a5cc:     	add	x8, x8, #0xf78
10076a5d0:     	ldr	x2, [x8, #0x160]
10076a5d4:     	mov	x0, x24
10076a5d8:     	mov	x1, x27
10076a5dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076a5e0:     	mov	x28, x0
10076a5e4:     	ldr	x8, [x27]
10076a5e8:     	subs	x8, x8, #0x1
10076a5ec:     	str	x8, [x27]
10076a5f0:     	b.ne	0x10076a604 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xd74>
10076a5f4:     	ldr	x8, [x27, #0x8]
10076a5f8:     	ldr	x8, [x8, #0x30]
10076a5fc:     	mov	x0, x27
10076a600:     	blr	x8
10076a604:     	cbz	x28, 0x10076a76c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xedc>
10076a608:     	mov	w8, #0x3d               ; =61
10076a60c:     	str	w8, [x25, #0x28]
10076a610:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076a614:     	ldr	x2, [x8, #0x30]
10076a618:     	mov	x0, x24
10076a61c:     	mov	x1, x28
10076a620:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10076a624:     	mov	x27, x0
10076a628:     	ldr	x8, [x28]
10076a62c:     	subs	x8, x8, #0x1
10076a630:     	str	x8, [x28]
10076a634:     	b.ne	0x10076a648 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xdb8>
10076a638:     	ldr	x8, [x28, #0x8]
10076a63c:     	ldr	x8, [x8, #0x30]
10076a640:     	mov	x0, x28
10076a644:     	blr	x8
10076a648:     	cbz	x27, 0x10076a76c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xedc>
10076a64c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076a650:     	ldr	x1, [x8, #0x38]
10076a654:     	mov	x0, x27
10076a658:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
10076a65c:     	mov	x20, x0
10076a660:     	ldr	x8, [x27]
10076a664:     	subs	x8, x8, #0x1
10076a668:     	str	x8, [x27]
10076a66c:     	b.ne	0x10076a680 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xdf0>
10076a670:     	ldr	x8, [x27, #0x8]
10076a674:     	ldr	x8, [x8, #0x30]
10076a678:     	mov	x0, x27
10076a67c:     	blr	x8
10076a680:     	cmp	w20, #0x1
10076a684:     	b.eq	0x10076a8a0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1010>
10076a688:     	cmn	w20, #0x1
10076a68c:     	b.eq	0x10076a76c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xedc>
10076a690:     	bl	0x10076c17c <_module_var_accessor_backend$services$canvas_mcp_broker$copy>
10076a694:     	cbz	x0, 0x10076ad5c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x14cc>
10076a698:     	mov	x1, x0
10076a69c:     	mov	w8, #0x3f               ; =63
10076a6a0:     	str	w8, [x25, #0x28]
10076a6a4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076a6a8:     	ldr	x2, [x8, #0x50]
10076a6ac:     	mov	x0, x24
10076a6b0:     	ldr	x3, [sp, #0x78]
10076a6b4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10076a6b8:     	cbz	x0, 0x10076a804 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xf74>
10076a6bc:     	mov	x20, x0
10076a6c0:     	mov	x0, x26
10076a6c4:     	ldr	x1, [sp, #0x70]
10076a6c8:     	mov	x2, x20
10076a6cc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10076a6d0:     	mov	x27, x0
10076a6d4:     	ldr	x8, [x20]
10076a6d8:     	subs	x8, x8, #0x1
10076a6dc:     	str	x8, [x20]
10076a6e0:     	b.ne	0x10076a6f4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xe64>
10076a6e4:     	ldr	x8, [x20, #0x8]
10076a6e8:     	ldr	x8, [x8, #0x30]
10076a6ec:     	mov	x0, x20
10076a6f0:     	blr	x8
10076a6f4:     	cbnz	w27, 0x10076a804 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xf74>
10076a6f8:     	mov	x0, x24
10076a6fc:     	bl	0x10076c2a0 <_CONSIDER_THREADING>
10076a700:     	ldp	x27, x28, [sp, #0x70]
10076a704:     	tbnz	w0, #0x0, 0x10076a248 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x9b8>
10076a708:     	ldr	q0, [x24, #0x60]
10076a70c:     	stur	q0, [x29, #-0xc0]
10076a710:     	ldr	x8, [x24, #0x70]
10076a714:     	stur	x8, [x29, #-0xb0]
10076a718:     	stp	xzr, xzr, [x24, #0x68]
10076a71c:     	str	xzr, [x24, #0x60]
10076a720:     	mov	w20, #0x37              ; =55
10076a724:     	b	0x10076a8d4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1044>
10076a728:     	ldr	q0, [x24, #0x60]
10076a72c:     	stur	q0, [x29, #-0xc0]
10076a730:     	ldr	x8, [x24, #0x70]
10076a734:     	stur	x8, [x29, #-0xb0]
10076a738:     	stp	xzr, xzr, [x24, #0x68]
10076a73c:     	str	xzr, [x24, #0x60]
10076a740:     	mov	w20, #0x37              ; =55
10076a744:     	b	0x100769c7c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x3ec>
10076a748:     	ldr	q0, [x24, #0x60]
10076a74c:     	stur	q0, [x29, #-0xc0]
10076a750:     	ldr	x8, [x24, #0x70]
10076a754:     	stur	x8, [x29, #-0xb0]
10076a758:     	stp	xzr, xzr, [x24, #0x68]
10076a75c:     	str	xzr, [x24, #0x60]
10076a760:     	mov	w20, #0x38              ; =56
10076a764:     	str	x27, [sp, #0x70]
10076a768:     	b	0x10076a8d4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1044>
10076a76c:     	ldr	q0, [x24, #0x60]
10076a770:     	stur	q0, [x29, #-0xc0]
10076a774:     	ldr	x8, [x24, #0x70]
10076a778:     	stur	x8, [x29, #-0xb0]
10076a77c:     	stp	xzr, xzr, [x24, #0x68]
10076a780:     	str	xzr, [x24, #0x60]
10076a784:     	mov	w20, #0x3d              ; =61
10076a788:     	b	0x10076a8d4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1044>
10076a78c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076a790:     	ldr	x2, [x8]
10076a794:     	mov	w20, #0x39              ; =57
10076a798:     	str	w20, [x25, #0x28]
10076a79c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076a7a0:     	ldr	x8, [x8, #0x1e8]
10076a7a4:     	ldr	x1, [x8]
10076a7a8:     	mov	x0, x24
10076a7ac:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10076a7b0:     	stur	x0, [x29, #-0xc0]
10076a7b4:     	sub	x1, x29, #0xc0
10076a7b8:     	mov	x0, x24
10076a7bc:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10076a7c0:     	str	x27, [sp, #0x70]
10076a7c4:     	b	0x10076a8d4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1044>
10076a7c8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10076a7cc:     	cmn	w0, #0x1
10076a7d0:     	b.ne	0x10076a7f4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xf64>
10076a7d4:     	ldr	q0, [x24, #0x60]
10076a7d8:     	stur	q0, [x29, #-0xc0]
10076a7dc:     	ldr	x8, [x24, #0x70]
10076a7e0:     	stur	x8, [x29, #-0xb0]
10076a7e4:     	stp	xzr, xzr, [x24, #0x68]
10076a7e8:     	str	xzr, [x24, #0x60]
10076a7ec:     	mov	w20, #0x3b              ; =59
10076a7f0:     	b	0x10076a8d4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1044>
10076a7f4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076a7f8:     	ldr	x2, [x8, #0x20]
10076a7fc:     	mov	w20, #0x3c              ; =60
10076a800:     	b	0x10076a8ac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x101c>
10076a804:     	ldr	q0, [x24, #0x60]
10076a808:     	stur	q0, [x29, #-0xc0]
10076a80c:     	ldr	x8, [x24, #0x70]
10076a810:     	stur	x8, [x29, #-0xb0]
10076a814:     	stp	xzr, xzr, [x24, #0x68]
10076a818:     	str	xzr, [x24, #0x60]
10076a81c:     	mov	w20, #0x3f              ; =63
10076a820:     	b	0x10076a8d4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1044>
10076a824:     	ldr	q0, [x24, #0x60]
10076a828:     	stur	q0, [x29, #-0xc0]
10076a82c:     	ldr	x8, [x24, #0x70]
10076a830:     	stur	x8, [x29, #-0xb0]
10076a834:     	stp	xzr, xzr, [x24, #0x68]
10076a838:     	str	xzr, [x24, #0x60]
10076a83c:     	mov	w20, #0x3a              ; =58
10076a840:     	str	x27, [sp, #0x70]
10076a844:     	b	0x10076a8d4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1044>
10076a848:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076a84c:     	ldr	x2, [x8, #0x18]
10076a850:     	sub	x1, x29, #0xc0
10076a854:     	mov	x0, x24
10076a858:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10076a85c:     	ldur	x8, [x29, #-0xc0]
10076a860:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076a864:     	ldr	x9, [x9, #0x388]
10076a868:     	cmp	x8, x9
10076a86c:     	b.eq	0x10076a88c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xffc>
10076a870:     	cbz	x8, 0x10076a88c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0xffc>
10076a874:     	sub	x8, x29, #0xc0
10076a878:     	sub	x1, x29, #0xc0
10076a87c:     	orr	x2, x8, #0x8
10076a880:     	add	x3, x8, #0x10
10076a884:     	mov	x0, x24
10076a888:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10076a88c:     	ldur	x1, [x29, #-0xb8]
10076a890:     	ldr	x0, [x24, #0x140]
10076a894:     	bl	0x10076c0ac <_CHAIN_EXCEPTION>
10076a898:     	mov	w20, #0x3b              ; =59
10076a89c:     	b	0x10076a8d4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1044>
10076a8a0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076a8a4:     	ldr	x2, [x8, #0x40]
10076a8a8:     	mov	w20, #0x3e              ; =62
10076a8ac:     	str	w20, [x25, #0x28]
10076a8b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076a8b4:     	ldr	x8, [x8, #0x1e8]
10076a8b8:     	ldr	x1, [x8]
10076a8bc:     	mov	x0, x24
10076a8c0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10076a8c4:     	stur	x0, [x29, #-0xc0]
10076a8c8:     	sub	x1, x29, #0xc0
10076a8cc:     	mov	x0, x24
10076a8d0:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10076a8d4:     	ldur	q0, [x29, #-0xc0]
10076a8d8:     	stur	q0, [x29, #-0x80]
10076a8dc:     	ldur	x8, [x29, #-0xb0]
10076a8e0:     	stur	x8, [x29, #-0x70]
10076a8e4:     	stp	xzr, xzr, [x29, #-0xb8]
10076a8e8:     	stur	xzr, [x29, #-0xc0]
10076a8ec:     	ldp	x27, x9, [sp, #0x70]
10076a8f0:     	ldr	x8, [x9]
10076a8f4:     	subs	x8, x8, #0x1
10076a8f8:     	str	x8, [x9]
10076a8fc:     	b.eq	0x10076ab9c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x130c>
10076a900:     	ldr	x28, [sp, #0x78]
10076a904:     	b	0x10076abb0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1320>
10076a908:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10076a90c:     	add	x0, x0, #0x9c7
10076a910:     	ldr	x1, [sp, #0x68]
10076a914:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10076a918:     	mov	x0, x24
10076a91c:     	bl	0x10076bf94 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10076a920:     	tbz	w0, #0x0, 0x10076ab58 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x12c8>
10076a924:     	cbz	x28, 0x10076a948 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x10b8>
10076a928:     	ldr	x8, [x28]
10076a92c:     	subs	x8, x8, #0x1
10076a930:     	str	x8, [x28]
10076a934:     	b.ne	0x10076a948 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x10b8>
10076a938:     	ldr	x8, [x28, #0x8]
10076a93c:     	ldr	x8, [x8, #0x30]
10076a940:     	mov	x0, x28
10076a944:     	blr	x8
10076a948:     	ldr	x9, [sp, #0x68]
10076a94c:     	ldr	x8, [x9]
10076a950:     	subs	x8, x8, #0x1
10076a954:     	str	x8, [x9]
10076a958:     	b.ne	0x10076a96c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x10dc>
10076a95c:     	ldr	x0, [sp, #0x68]
10076a960:     	ldr	x8, [x0, #0x8]
10076a964:     	ldr	x8, [x8, #0x30]
10076a968:     	blr	x8
10076a96c:     	bl	0x10076c33c <_module_var_accessor_backend$services$canvas_mcp_broker$bounded_json>
10076a970:     	cbz	x0, 0x10076ba8c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x21fc>
10076a974:     	cbz	x26, 0x10076abe8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1358>
10076a978:     	mov	x1, x0
10076a97c:     	mov	w8, #0x40               ; =64
10076a980:     	str	w8, [x25, #0x28]
10076a984:     	mov	x0, x24
10076a988:     	mov	x2, x26
10076a98c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10076a990:     	cbz	x0, 0x10076ac44 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x13b4>
10076a994:     	ldr	x8, [x0]
10076a998:     	subs	x8, x8, #0x1
10076a99c:     	str	x8, [x0]
10076a9a0:     	b.ne	0x10076a9b0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1120>
10076a9a4:     	ldr	x8, [x0, #0x8]
10076a9a8:     	ldr	x8, [x8, #0x30]
10076a9ac:     	blr	x8
10076a9b0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076a9b4:     	ldr	x2, [x8, #0xf60]
10076a9b8:     	mov	x0, x24
10076a9bc:     	ldr	x1, [sp, #0x88]
10076a9c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076a9c4:     	str	x0, [sp, #0x78]
10076a9c8:     	cbz	x0, 0x10076ad24 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1494>
10076a9cc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10076a9d0:     	add	x8, x8, #0xf78
10076a9d4:     	ldr	x2, [x8, #0xb0]
10076a9d8:     	mov	x0, x24
10076a9dc:     	ldr	x1, [sp, #0x78]
10076a9e0:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10076a9e4:     	cbz	x0, 0x10076ac64 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x13d4>
10076a9e8:     	mov	x20, x0
10076a9ec:     	mov	w8, #0x41               ; =65
10076a9f0:     	str	w8, [x25, #0x28]
10076a9f4:     	mov	x0, x24
10076a9f8:     	mov	x1, x20
10076a9fc:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10076aa00:     	str	x0, [sp, #0x70]
10076aa04:     	ldr	x8, [x20]
10076aa08:     	subs	x8, x8, #0x1
10076aa0c:     	str	x8, [x20]
10076aa10:     	b.ne	0x10076aa24 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1194>
10076aa14:     	ldr	x8, [x20, #0x8]
10076aa18:     	ldr	x8, [x8, #0x30]
10076aa1c:     	mov	x0, x20
10076aa20:     	blr	x8
10076aa24:     	ldr	x8, [sp, #0x70]
10076aa28:     	cbz	x8, 0x10076ac64 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x13d4>
10076aa2c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10076aa30:     	add	x8, x8, #0xf78
10076aa34:     	ldr	x2, [x8, #0xb8]
10076aa38:     	mov	x0, x24
10076aa3c:     	ldr	x1, [sp, #0x78]
10076aa40:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10076aa44:     	str	x0, [sp, #0x68]
10076aa48:     	cbz	x0, 0x10076ac68 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x13d8>
10076aa4c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076aa50:     	ldr	x2, [x8, #0xf68]
10076aa54:     	mov	x0, x24
10076aa58:     	ldr	x1, [sp, #0x88]
10076aa5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076aa60:     	cbz	x0, 0x10076ae90 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1600>
10076aa64:     	mov	x20, x0
10076aa68:     	bl	0x100768360 <_CHECK_IF_TRUE>
10076aa6c:     	cmn	w0, #0x1
10076aa70:     	b.eq	0x10076ad78 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x14e8>
10076aa74:     	mov	x23, x0
10076aa78:     	ldr	x8, [x20]
10076aa7c:     	subs	x8, x8, #0x1
10076aa80:     	str	x8, [x20]
10076aa84:     	b.ne	0x10076aa98 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1208>
10076aa88:     	ldr	x8, [x20, #0x8]
10076aa8c:     	ldr	x8, [x8, #0x30]
10076aa90:     	mov	x0, x20
10076aa94:     	blr	x8
10076aa98:     	cbz	w23, 0x10076b440 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1bb0>
10076aa9c:     	mov	w8, #0x42               ; =66
10076aaa0:     	str	w8, [x25, #0x28]
10076aaa4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076aaa8:     	ldr	x2, [x8, #0xf30]
10076aaac:     	mov	x0, x24
10076aab0:     	ldr	x1, [sp, #0x88]
10076aab4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10076aab8:     	str	x0, [sp, #0x60]
10076aabc:     	cbz	x0, 0x10076ae90 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1600>
10076aac0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076aac4:     	ldr	x2, [x8, #0xf68]
10076aac8:     	mov	x0, x24
10076aacc:     	ldr	x1, [sp, #0x88]
10076aad0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076aad4:     	cbz	x0, 0x10076adb0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1520>
10076aad8:     	mov	x20, x0
10076aadc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076aae0:     	ldr	x2, [x8, #0xfa0]
10076aae4:     	mov	x0, x24
10076aae8:     	mov	x1, x20
10076aaec:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
10076aaf0:     	mov	x23, x0
10076aaf4:     	ldr	x8, [x20]
10076aaf8:     	subs	x8, x8, #0x1
10076aafc:     	str	x8, [x20]
10076ab00:     	b.ne	0x10076ab14 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1284>
10076ab04:     	ldr	x8, [x20, #0x8]
10076ab08:     	ldr	x8, [x8, #0x30]
10076ab0c:     	mov	x0, x20
10076ab10:     	blr	x8
10076ab14:     	cbz	x23, 0x10076adb0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1520>
10076ab18:     	ldr	x20, [sp, #0x60]
10076ab1c:     	mov	x0, x20
10076ab20:     	mov	x1, x23
10076ab24:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
10076ab28:     	str	x0, [sp, #0x58]
10076ab2c:     	ldr	x8, [x20]
10076ab30:     	subs	x8, x8, #0x1
10076ab34:     	str	x8, [x20]
10076ab38:     	b.eq	0x10076adf0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1560>
10076ab3c:     	ldr	x8, [x23]
10076ab40:     	subs	x8, x8, #0x1
10076ab44:     	str	x8, [x23]
10076ab48:     	b.eq	0x10076ae10 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1580>
10076ab4c:     	ldr	x8, [sp, #0x58]
10076ab50:     	cbnz	x8, 0x10076ae28 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1598>
10076ab54:     	b	0x10076ae90 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1600>
10076ab58:     	ldr	q0, [x24, #0x60]
10076ab5c:     	stur	q0, [x29, #-0xc0]
10076ab60:     	ldr	x8, [x24, #0x70]
10076ab64:     	stp	xzr, xzr, [x24, #0x68]
10076ab68:     	str	xzr, [x24, #0x60]
10076ab6c:     	stur	x8, [x29, #-0x70]
10076ab70:     	ldur	q0, [x29, #-0xc0]
10076ab74:     	stur	q0, [x29, #-0x80]
10076ab78:     	stp	xzr, xzr, [x29, #-0xb8]
10076ab7c:     	stur	xzr, [x29, #-0xc0]
10076ab80:     	mov	w20, #0x37              ; =55
10076ab84:     	cbz	x28, 0x10076abb0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1320>
10076ab88:     	str	x28, [sp, #0x78]
10076ab8c:     	ldr	x8, [x28]
10076ab90:     	subs	x8, x8, #0x1
10076ab94:     	str	x8, [x28]
10076ab98:     	b.ne	0x10076a900 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1070>
10076ab9c:     	ldr	x28, [sp, #0x78]
10076aba0:     	ldr	x8, [x28, #0x8]
10076aba4:     	ldr	x8, [x8, #0x30]
10076aba8:     	mov	x0, x28
10076abac:     	blr	x8
10076abb0:     	ldr	x9, [sp, #0x68]
10076abb4:     	ldr	x8, [x9]
10076abb8:     	subs	x8, x8, #0x1
10076abbc:     	str	x8, [x9]
10076abc0:     	b.ne	0x10076abd4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1344>
10076abc4:     	ldr	x0, [sp, #0x68]
10076abc8:     	ldr	x8, [x0, #0x8]
10076abcc:     	ldr	x8, [x8, #0x30]
10076abd0:     	blr	x8
10076abd4:     	ldur	q0, [x29, #-0x80]
10076abd8:     	stur	q0, [x29, #-0xc0]
10076abdc:     	ldur	x8, [x29, #-0x70]
10076abe0:     	stur	x8, [x29, #-0xb0]
10076abe4:     	b	0x100769c7c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x3ec>
10076abe8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076abec:     	ldr	x2, [x8, #0x18]
10076abf0:     	sub	x1, x29, #0xc0
10076abf4:     	mov	x0, x24
10076abf8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10076abfc:     	ldur	x8, [x29, #-0xc0]
10076ac00:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076ac04:     	ldr	x9, [x9, #0x388]
10076ac08:     	cmp	x8, x9
10076ac0c:     	b.eq	0x10076ac2c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x139c>
10076ac10:     	cbz	x8, 0x10076ac2c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x139c>
10076ac14:     	sub	x8, x29, #0xc0
10076ac18:     	sub	x1, x29, #0xc0
10076ac1c:     	orr	x2, x8, #0x8
10076ac20:     	add	x3, x8, #0x10
10076ac24:     	mov	x0, x24
10076ac28:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10076ac2c:     	ldur	x1, [x29, #-0xb8]
10076ac30:     	ldr	x0, [x24, #0x140]
10076ac34:     	bl	0x10076c0ac <_CHAIN_EXCEPTION>
10076ac38:     	mov	x26, #0x0               ; =0
10076ac3c:     	mov	w20, #0x40              ; =64
10076ac40:     	b	0x100769c7c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x3ec>
10076ac44:     	ldr	q0, [x24, #0x60]
10076ac48:     	stur	q0, [x29, #-0xc0]
10076ac4c:     	ldr	x8, [x24, #0x70]
10076ac50:     	stur	x8, [x29, #-0xb0]
10076ac54:     	stp	xzr, xzr, [x24, #0x68]
10076ac58:     	str	xzr, [x24, #0x60]
10076ac5c:     	mov	w20, #0x40              ; =64
10076ac60:     	b	0x100769c7c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x3ec>
10076ac64:     	str	xzr, [sp, #0x70]
10076ac68:     	mov	x8, x24
10076ac6c:     	ldr	x11, [x8, #0x60]!
10076ac70:     	str	xzr, [sp, #0x68]
10076ac74:     	ldp	x9, x10, [x24, #0x68]
10076ac78:     	stp	x11, x9, [x29, #-0xc0]
10076ac7c:     	stur	x10, [x29, #-0xb0]
10076ac80:     	stp	xzr, xzr, [x8, #0x8]
10076ac84:     	str	xzr, [x8]
10076ac88:     	mov	w20, #0x41              ; =65
10076ac8c:     	ldur	q0, [x29, #-0xc0]
10076ac90:     	str	q0, [sp, #0xb0]
10076ac94:     	ldur	x8, [x29, #-0xb0]
10076ac98:     	str	x8, [sp, #0xc0]
10076ac9c:     	stp	xzr, xzr, [x29, #-0xb8]
10076aca0:     	stur	xzr, [x29, #-0xc0]
10076aca4:     	ldr	x9, [sp, #0x78]
10076aca8:     	ldr	x8, [x9]
10076acac:     	subs	x8, x8, #0x1
10076acb0:     	str	x8, [x9]
10076acb4:     	b.ne	0x10076acc8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1438>
10076acb8:     	ldr	x0, [sp, #0x78]
10076acbc:     	ldr	x8, [x0, #0x8]
10076acc0:     	ldr	x8, [x8, #0x30]
10076acc4:     	blr	x8
10076acc8:     	ldr	x8, [sp, #0x70]
10076accc:     	cbz	x8, 0x10076acf4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1464>
10076acd0:     	ldr	x9, [sp, #0x70]
10076acd4:     	ldr	x8, [x9]
10076acd8:     	subs	x8, x8, #0x1
10076acdc:     	str	x8, [x9]
10076ace0:     	b.ne	0x10076acf4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1464>
10076ace4:     	ldr	x0, [sp, #0x70]
10076ace8:     	ldr	x8, [x0, #0x8]
10076acec:     	ldr	x8, [x8, #0x30]
10076acf0:     	blr	x8
10076acf4:     	ldr	x8, [sp, #0x68]
10076acf8:     	cbz	x8, 0x10076ad4c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x14bc>
10076acfc:     	ldr	x9, [sp, #0x68]
10076ad00:     	ldr	x8, [x9]
10076ad04:     	subs	x8, x8, #0x1
10076ad08:     	str	x8, [x9]
10076ad0c:     	b.ne	0x10076ad4c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x14bc>
10076ad10:     	ldr	x0, [sp, #0x68]
10076ad14:     	ldr	x8, [x0, #0x8]
10076ad18:     	ldr	x8, [x8, #0x30]
10076ad1c:     	blr	x8
10076ad20:     	b	0x10076ad4c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x14bc>
10076ad24:     	ldr	q0, [x24, #0x60]
10076ad28:     	stur	q0, [x29, #-0xc0]
10076ad2c:     	ldr	x8, [x24, #0x70]
10076ad30:     	stur	x8, [x29, #-0xb0]
10076ad34:     	stp	xzr, xzr, [x24, #0x68]
10076ad38:     	str	xzr, [x24, #0x60]
10076ad3c:     	str	x8, [sp, #0xc0]
10076ad40:     	ldur	q0, [x29, #-0xc0]
10076ad44:     	str	q0, [sp, #0xb0]
10076ad48:     	mov	w20, #0x41              ; =65
10076ad4c:     	ldr	q0, [sp, #0xb0]
10076ad50:     	stur	q0, [x29, #-0xc0]
10076ad54:     	ldr	x8, [sp, #0xc0]
10076ad58:     	b	0x10076abe0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1350>
10076ad5c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076ad60:     	ldr	x2, [x8, #0x48]
10076ad64:     	sub	x1, x29, #0xc0
10076ad68:     	mov	x0, x24
10076ad6c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10076ad70:     	mov	w20, #0x3f              ; =63
10076ad74:     	b	0x10076a8d4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1044>
10076ad78:     	ldr	q0, [x24, #0x60]
10076ad7c:     	stur	q0, [x29, #-0xc0]
10076ad80:     	ldr	x8, [x24, #0x70]
10076ad84:     	stur	x8, [x29, #-0xb0]
10076ad88:     	stp	xzr, xzr, [x24, #0x68]
10076ad8c:     	str	xzr, [x24, #0x60]
10076ad90:     	ldr	x8, [x20]
10076ad94:     	subs	x8, x8, #0x1
10076ad98:     	str	x8, [x20]
10076ad9c:     	b.ne	0x10076aea8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1618>
10076ada0:     	ldr	x8, [x20, #0x8]
10076ada4:     	ldr	x8, [x8, #0x30]
10076ada8:     	mov	x0, x20
10076adac:     	b	0x10076ade8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1558>
10076adb0:     	ldr	q0, [x24, #0x60]
10076adb4:     	stur	q0, [x29, #-0xc0]
10076adb8:     	ldr	x8, [x24, #0x70]
10076adbc:     	stur	x8, [x29, #-0xb0]
10076adc0:     	stp	xzr, xzr, [x24, #0x68]
10076adc4:     	str	xzr, [x24, #0x60]
10076adc8:     	ldr	x9, [sp, #0x60]
10076adcc:     	ldr	x8, [x9]
10076add0:     	subs	x8, x8, #0x1
10076add4:     	str	x8, [x9]
10076add8:     	b.ne	0x10076aea8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1618>
10076addc:     	ldr	x0, [sp, #0x60]
10076ade0:     	ldr	x8, [x0, #0x8]
10076ade4:     	ldr	x8, [x8, #0x30]
10076ade8:     	blr	x8
10076adec:     	b	0x10076aea8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1618>
10076adf0:     	ldr	x0, [sp, #0x60]
10076adf4:     	ldr	x8, [x0, #0x8]
10076adf8:     	ldr	x8, [x8, #0x30]
10076adfc:     	blr	x8
10076ae00:     	ldr	x8, [x23]
10076ae04:     	subs	x8, x8, #0x1
10076ae08:     	str	x8, [x23]
10076ae0c:     	b.ne	0x10076ab4c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x12bc>
10076ae10:     	ldr	x8, [x23, #0x8]
10076ae14:     	ldr	x8, [x8, #0x30]
10076ae18:     	mov	x0, x23
10076ae1c:     	blr	x8
10076ae20:     	ldr	x8, [sp, #0x58]
10076ae24:     	cbz	x8, 0x10076ae90 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1600>
10076ae28:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076ae2c:     	ldr	x2, [x8, #0xf38]
10076ae30:     	mov	x0, x24
10076ae34:     	ldr	x1, [sp, #0x88]
10076ae38:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076ae3c:     	cbz	x0, 0x10076b318 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1a88>
10076ae40:     	mov	x23, x0
10076ae44:     	ldr	x20, [sp, #0x58]
10076ae48:     	mov	x0, x20
10076ae4c:     	mov	x1, x23
10076ae50:     	bl	0x1025809d4 <_RICH_COMPARE_LE_NBOOL_OBJECT_OBJECT>
10076ae54:     	str	w0, [sp, #0x60]
10076ae58:     	ldr	x8, [x20]
10076ae5c:     	subs	x8, x8, #0x1
10076ae60:     	str	x8, [x20]
10076ae64:     	b.eq	0x10076b34c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1abc>
10076ae68:     	ldr	x8, [x23]
10076ae6c:     	subs	x8, x8, #0x1
10076ae70:     	str	x8, [x23]
10076ae74:     	b.eq	0x10076b36c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1adc>
10076ae78:     	ldr	w8, [sp, #0x60]
10076ae7c:     	cmp	w8, #0x1
10076ae80:     	b.eq	0x10076b388 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1af8>
10076ae84:     	ldr	w8, [sp, #0x60]
10076ae88:     	cmn	w8, #0x1
10076ae8c:     	b.ne	0x10076b440 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1bb0>
10076ae90:     	ldr	q0, [x24, #0x60]
10076ae94:     	stur	q0, [x29, #-0xc0]
10076ae98:     	ldr	x8, [x24, #0x70]
10076ae9c:     	stur	x8, [x29, #-0xb0]
10076aea0:     	stp	xzr, xzr, [x24, #0x68]
10076aea4:     	str	xzr, [x24, #0x60]
10076aea8:     	mov	w20, #0x42              ; =66
10076aeac:     	ldur	q0, [x29, #-0xc0]
10076aeb0:     	str	q0, [sp, #0xf0]
10076aeb4:     	ldur	x8, [x29, #-0xb0]
10076aeb8:     	str	x8, [sp, #0x100]
10076aebc:     	stp	xzr, xzr, [x29, #-0xb8]
10076aec0:     	stur	xzr, [x29, #-0xc0]
10076aec4:     	ldr	x8, [x24, #0x140]
10076aec8:     	str	x8, [sp, #0x60]
10076aecc:     	cbz	x8, 0x10076aee0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1650>
10076aed0:     	ldr	x9, [sp, #0x60]
10076aed4:     	ldr	x8, [x9]
10076aed8:     	add	x8, x8, #0x1
10076aedc:     	str	x8, [x9]
10076aee0:     	ldr	x23, [sp, #0x100]
10076aee4:     	mov	x0, x25
10076aee8:     	mov	x1, x20
10076aeec:     	bl	0x102443930 <_MAKE_TRACEBACK>
10076aef0:     	mov	x20, x0
10076aef4:     	cbz	x23, 0x10076af08 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1678>
10076aef8:     	str	x23, [x20, #0x10]
10076aefc:     	ldr	x8, [x23]
10076af00:     	add	x8, x8, #0x1
10076af04:     	str	x8, [x23]
10076af08:     	ldr	x0, [sp, #0x100]
10076af0c:     	cbz	x0, 0x10076af2c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x169c>
10076af10:     	ldr	x8, [x0]
10076af14:     	subs	x8, x8, #0x1
10076af18:     	str	x8, [x0]
10076af1c:     	b.ne	0x10076af2c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x169c>
10076af20:     	ldr	x8, [x0, #0x8]
10076af24:     	ldr	x8, [x8, #0x30]
10076af28:     	blr	x8
10076af2c:     	str	x20, [sp, #0x100]
10076af30:     	add	x1, sp, #0xf0
10076af34:     	mov	x0, x24
10076af38:     	bl	0x1007694c4 <_PUBLISH_CURRENT_EXCEPTION>
10076af3c:     	ldr	x8, [x24, #0x140]
10076af40:     	ldr	x1, [x8, #0x8]
10076af44:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076af48:     	ldr	x8, [x8, #0xc0]
10076af4c:     	ldr	x2, [x8]
10076af50:     	mov	x0, x24
10076af54:     	bl	0x100769604 <_EXCEPTION_MATCH_BOOL>
10076af58:     	str	w0, [sp, #0x58]
10076af5c:     	cbz	w0, 0x10076b008 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1778>
10076af60:     	ldr	x8, [x24, #0x140]
10076af64:     	ldr	x9, [x8, #0x8]
10076af68:     	ldr	x10, [x8, #0x28]
10076af6c:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076af70:     	ldr	x20, [x20, #0x388]
10076af74:     	cmp	x10, #0x0
10076af78:     	csel	x10, x20, x10, eq
10076af7c:     	mov	w11, #0x41              ; =65
10076af80:     	str	w11, [x25, #0x28]
10076af84:     	stp	x9, x8, [x29, #-0xa0]
10076af88:     	stur	x10, [x29, #-0x90]
10076af8c:     	sub	x2, x29, #0xa0
10076af90:     	mov	x0, x24
10076af94:     	ldr	x1, [sp, #0x68]
10076af98:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10076af9c:     	str	x0, [sp, #0x50]
10076afa0:     	cbz	x0, 0x10076afe8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1758>
10076afa4:     	ldr	x23, [sp, #0x50]
10076afa8:     	mov	x0, x23
10076afac:     	bl	0x100768360 <_CHECK_IF_TRUE>
10076afb0:     	str	w0, [sp, #0x48]
10076afb4:     	ldr	x8, [x23]
10076afb8:     	subs	x8, x8, #0x1
10076afbc:     	str	x8, [x23]
10076afc0:     	b.ne	0x10076afd4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1744>
10076afc4:     	ldr	x0, [sp, #0x50]
10076afc8:     	ldr	x8, [x0, #0x8]
10076afcc:     	ldr	x8, [x8, #0x30]
10076afd0:     	blr	x8
10076afd4:     	ldr	w8, [sp, #0x48]
10076afd8:     	cbz	w8, 0x10076b008 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1778>
10076afdc:     	ldr	w8, [sp, #0x48]
10076afe0:     	cmn	w8, #0x1
10076afe4:     	b.ne	0x10076b0f0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1860>
10076afe8:     	ldr	q0, [x24, #0x60]
10076afec:     	stur	q0, [x29, #-0xc0]
10076aff0:     	ldr	x8, [x24, #0x70]
10076aff4:     	stur	x8, [x29, #-0xb0]
10076aff8:     	stp	xzr, xzr, [x24, #0x68]
10076affc:     	str	xzr, [x24, #0x60]
10076b000:     	mov	w20, #0x41              ; =65
10076b004:     	b	0x10076b038 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x17a8>
10076b008:     	sub	x1, x29, #0xc0
10076b00c:     	mov	x0, x24
10076b010:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10076b014:     	tbz	w0, #0x0, 0x10076bc50 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x23c0>
10076b018:     	mov	w20, #0x0               ; =0
10076b01c:     	ldur	x8, [x29, #-0xb0]
10076b020:     	cbz	x8, 0x10076b038 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x17a8>
10076b024:     	ldr	x9, [x8, #0x18]
10076b028:     	cmp	x9, x25
10076b02c:     	b.ne	0x10076b038 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x17a8>
10076b030:     	ldr	w8, [x8, #0x24]
10076b034:     	str	w8, [x25, #0x28]
10076b038:     	ldur	q0, [x29, #-0xc0]
10076b03c:     	stur	q0, [x29, #-0xa0]
10076b040:     	ldur	x8, [x29, #-0xb0]
10076b044:     	stur	x8, [x29, #-0x90]
10076b048:     	stp	xzr, xzr, [x29, #-0xb8]
10076b04c:     	stur	xzr, [x29, #-0xc0]
10076b050:     	ldr	x0, [x24, #0x140]
10076b054:     	ldr	x8, [sp, #0x60]
10076b058:     	str	x8, [x24, #0x140]
10076b05c:     	cbz	x0, 0x10076b07c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x17ec>
10076b060:     	ldr	x8, [x0]
10076b064:     	subs	x8, x8, #0x1
10076b068:     	str	x8, [x0]
10076b06c:     	b.ne	0x10076b07c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x17ec>
10076b070:     	ldr	x8, [x0, #0x8]
10076b074:     	ldr	x8, [x8, #0x30]
10076b078:     	blr	x8
10076b07c:     	ldur	q0, [x29, #-0xa0]
10076b080:     	str	q0, [sp, #0xd0]
10076b084:     	ldur	x8, [x29, #-0x90]
10076b088:     	str	x8, [sp, #0xe0]
10076b08c:     	stp	xzr, xzr, [x29, #-0xb8]
10076b090:     	stur	xzr, [x29, #-0xc0]
10076b094:     	ldr	w8, [sp, #0x58]
10076b098:     	cbz	w8, 0x10076b0b0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1820>
10076b09c:     	ldur	q0, [x29, #-0xa0]
10076b0a0:     	stur	q0, [x29, #-0xc0]
10076b0a4:     	ldur	x8, [x29, #-0x90]
10076b0a8:     	stur	x8, [x29, #-0xb0]
10076b0ac:     	b	0x10076ac8c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x13fc>
10076b0b0:     	mov	w8, #0x41               ; =65
10076b0b4:     	str	w8, [x25, #0x28]
10076b0b8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076b0bc:     	ldr	x2, [x8, #0xfd8]
10076b0c0:     	mov	x0, x24
10076b0c4:     	ldr	x1, [sp, #0x68]
10076b0c8:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10076b0cc:     	cbz	x0, 0x10076b220 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1990>
10076b0d0:     	ldr	x8, [x0]
10076b0d4:     	subs	x8, x8, #0x1
10076b0d8:     	str	x8, [x0]
10076b0dc:     	b.ne	0x10076b09c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x180c>
10076b0e0:     	ldr	x8, [x0, #0x8]
10076b0e4:     	ldr	x8, [x8, #0x30]
10076b0e8:     	blr	x8
10076b0ec:     	b	0x10076b09c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x180c>
10076b0f0:     	ldr	x0, [x24, #0x140]
10076b0f4:     	ldr	x8, [sp, #0x60]
10076b0f8:     	str	x8, [x24, #0x140]
10076b0fc:     	cbz	x0, 0x10076b11c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x188c>
10076b100:     	ldr	x8, [x0]
10076b104:     	subs	x8, x8, #0x1
10076b108:     	str	x8, [x0]
10076b10c:     	b.ne	0x10076b11c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x188c>
10076b110:     	ldr	x8, [x0, #0x8]
10076b114:     	ldr	x8, [x8, #0x30]
10076b118:     	blr	x8
10076b11c:     	ldr	x0, [x24, #0x38]
10076b120:     	bl	0x100765d54 <_popFrameStack>
10076b124:     	ldr	x9, [sp, #0x78]
10076b128:     	ldr	x8, [x9]
10076b12c:     	subs	x8, x8, #0x1
10076b130:     	str	x8, [x9]
10076b134:     	b.eq	0x10076b2bc <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1a2c>
10076b138:     	ldr	x9, [sp, #0x70]
10076b13c:     	ldr	x8, [x9]
10076b140:     	subs	x8, x8, #0x1
10076b144:     	str	x8, [x9]
10076b148:     	b.eq	0x10076b2e0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1a50>
10076b14c:     	ldr	x9, [sp, #0x68]
10076b150:     	ldr	x8, [x9]
10076b154:     	subs	x8, x8, #0x1
10076b158:     	str	x8, [x9]
10076b15c:     	b.eq	0x10076b304 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1a74>
10076b160:     	ldr	x8, [x20]
10076b164:     	add	x8, x8, #0x1
10076b168:     	str	x8, [x20]
10076b16c:     	ldr	x8, [x26]
10076b170:     	subs	x8, x8, #0x1
10076b174:     	str	x8, [x26]
10076b178:     	b.ne	0x10076b18c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x18fc>
10076b17c:     	ldr	x8, [x26, #0x8]
10076b180:     	ldr	x8, [x8, #0x30]
10076b184:     	mov	x0, x26
10076b188:     	blr	x8
10076b18c:     	cbz	x28, 0x10076b1b0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1920>
10076b190:     	ldr	x8, [x28]
10076b194:     	subs	x8, x8, #0x1
10076b198:     	str	x8, [x28]
10076b19c:     	b.ne	0x10076b1b0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1920>
10076b1a0:     	ldr	x8, [x28, #0x8]
10076b1a4:     	ldr	x8, [x8, #0x30]
10076b1a8:     	mov	x0, x28
10076b1ac:     	blr	x8
10076b1b0:     	cbz	x27, 0x10076b1d4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1944>
10076b1b4:     	ldr	x8, [x27]
10076b1b8:     	subs	x8, x8, #0x1
10076b1bc:     	str	x8, [x27]
10076b1c0:     	b.ne	0x10076b1d4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1944>
10076b1c4:     	ldr	x8, [x27, #0x8]
10076b1c8:     	ldr	x8, [x8, #0x30]
10076b1cc:     	mov	x0, x27
10076b1d0:     	blr	x8
10076b1d4:     	ldr	x9, [sp, #0x88]
10076b1d8:     	ldr	x8, [x9]
10076b1dc:     	subs	x8, x8, #0x1
10076b1e0:     	str	x8, [x9]
10076b1e4:     	b.eq	0x10076b244 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x19b4>
10076b1e8:     	ldr	x8, [x22]
10076b1ec:     	subs	x8, x8, #0x1
10076b1f0:     	str	x8, [x22]
10076b1f4:     	b.eq	0x10076b264 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x19d4>
10076b1f8:     	ldr	x8, [x21]
10076b1fc:     	subs	x8, x8, #0x1
10076b200:     	str	x8, [x21]
10076b204:     	b.eq	0x10076b284 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x19f4>
10076b208:     	ldr	x9, [sp, #0x80]
10076b20c:     	ldr	x8, [x9]
10076b210:     	subs	x8, x8, #0x1
10076b214:     	str	x8, [x9]
10076b218:     	b.ne	0x100769ef0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x660>
10076b21c:     	b	0x10076b2a8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1a18>
10076b220:     	ldr	q0, [x24, #0x60]
10076b224:     	stur	q0, [x29, #-0xc0]
10076b228:     	ldr	x8, [x24, #0x70]
10076b22c:     	stur	x8, [x29, #-0xb0]
10076b230:     	stp	xzr, xzr, [x24, #0x68]
10076b234:     	str	xzr, [x24, #0x60]
10076b238:     	add	x0, sp, #0xd0
10076b23c:     	bl	0x100769728 <_RELEASE_ERROR_OCCURRED_STATE>
10076b240:     	b	0x10076ac88 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x13f8>
10076b244:     	ldr	x0, [sp, #0x88]
10076b248:     	ldr	x8, [x0, #0x8]
10076b24c:     	ldr	x8, [x8, #0x30]
10076b250:     	blr	x8
10076b254:     	ldr	x8, [x22]
10076b258:     	subs	x8, x8, #0x1
10076b25c:     	str	x8, [x22]
10076b260:     	b.ne	0x10076b1f8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1968>
10076b264:     	ldr	x8, [x22, #0x8]
10076b268:     	ldr	x8, [x8, #0x30]
10076b26c:     	mov	x0, x22
10076b270:     	blr	x8
10076b274:     	ldr	x8, [x21]
10076b278:     	subs	x8, x8, #0x1
10076b27c:     	str	x8, [x21]
10076b280:     	b.ne	0x10076b208 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1978>
10076b284:     	ldr	x8, [x21, #0x8]
10076b288:     	ldr	x8, [x8, #0x30]
10076b28c:     	mov	x0, x21
10076b290:     	blr	x8
10076b294:     	ldr	x9, [sp, #0x80]
10076b298:     	ldr	x8, [x9]
10076b29c:     	subs	x8, x8, #0x1
10076b2a0:     	str	x8, [x9]
10076b2a4:     	b.ne	0x100769ef0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x660>
10076b2a8:     	ldr	x0, [sp, #0x80]
10076b2ac:     	ldr	x8, [x0, #0x8]
10076b2b0:     	ldr	x8, [x8, #0x30]
10076b2b4:     	blr	x8
10076b2b8:     	b	0x100769ef0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x660>
10076b2bc:     	ldr	x0, [sp, #0x78]
10076b2c0:     	ldr	x8, [x0, #0x8]
10076b2c4:     	ldr	x8, [x8, #0x30]
10076b2c8:     	blr	x8
10076b2cc:     	ldr	x9, [sp, #0x70]
10076b2d0:     	ldr	x8, [x9]
10076b2d4:     	subs	x8, x8, #0x1
10076b2d8:     	str	x8, [x9]
10076b2dc:     	b.ne	0x10076b14c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x18bc>
10076b2e0:     	ldr	x0, [sp, #0x70]
10076b2e4:     	ldr	x8, [x0, #0x8]
10076b2e8:     	ldr	x8, [x8, #0x30]
10076b2ec:     	blr	x8
10076b2f0:     	ldr	x9, [sp, #0x68]
10076b2f4:     	ldr	x8, [x9]
10076b2f8:     	subs	x8, x8, #0x1
10076b2fc:     	str	x8, [x9]
10076b300:     	b.ne	0x10076b160 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x18d0>
10076b304:     	ldr	x0, [sp, #0x68]
10076b308:     	ldr	x8, [x0, #0x8]
10076b30c:     	ldr	x8, [x8, #0x30]
10076b310:     	blr	x8
10076b314:     	b	0x10076b160 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x18d0>
10076b318:     	ldr	q0, [x24, #0x60]
10076b31c:     	stur	q0, [x29, #-0xc0]
10076b320:     	ldr	x8, [x24, #0x70]
10076b324:     	stur	x8, [x29, #-0xb0]
10076b328:     	stp	xzr, xzr, [x24, #0x68]
10076b32c:     	str	xzr, [x24, #0x60]
10076b330:     	ldr	x9, [sp, #0x58]
10076b334:     	ldr	x8, [x9]
10076b338:     	subs	x8, x8, #0x1
10076b33c:     	str	x8, [x9]
10076b340:     	b.ne	0x10076aea8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1618>
10076b344:     	ldr	x0, [sp, #0x58]
10076b348:     	b	0x10076ade0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1550>
10076b34c:     	ldr	x0, [sp, #0x58]
10076b350:     	ldr	x8, [x0, #0x8]
10076b354:     	ldr	x8, [x8, #0x30]
10076b358:     	blr	x8
10076b35c:     	ldr	x8, [x23]
10076b360:     	subs	x8, x8, #0x1
10076b364:     	str	x8, [x23]
10076b368:     	b.ne	0x10076ae78 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x15e8>
10076b36c:     	ldr	x8, [x23, #0x8]
10076b370:     	ldr	x8, [x8, #0x30]
10076b374:     	mov	x0, x23
10076b378:     	blr	x8
10076b37c:     	ldr	w8, [sp, #0x60]
10076b380:     	cmp	w8, #0x1
10076b384:     	b.ne	0x10076ae84 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x15f4>
10076b388:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076b38c:     	ldr	x2, [x8, #0xf68]
10076b390:     	mov	x0, x24
10076b394:     	ldr	x1, [sp, #0x88]
10076b398:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076b39c:     	cbz	x0, 0x10076b420 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1b90>
10076b3a0:     	mov	x20, x0
10076b3a4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076b3a8:     	ldr	x2, [x8, #0x60]
10076b3ac:     	mov	x0, x24
10076b3b0:     	mov	x1, x20
10076b3b4:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
10076b3b8:     	mov	x23, x0
10076b3bc:     	ldr	x8, [x20]
10076b3c0:     	subs	x8, x8, #0x1
10076b3c4:     	str	x8, [x20]
10076b3c8:     	b.ne	0x10076b3dc <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1b4c>
10076b3cc:     	ldr	x8, [x20, #0x8]
10076b3d0:     	ldr	x8, [x8, #0x30]
10076b3d4:     	mov	x0, x20
10076b3d8:     	blr	x8
10076b3dc:     	cbz	x23, 0x10076b420 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1b90>
10076b3e0:     	mov	x0, x23
10076b3e4:     	mov	x1, x22
10076b3e8:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
10076b3ec:     	mov	x20, x0
10076b3f0:     	ldr	x8, [x23]
10076b3f4:     	subs	x8, x8, #0x1
10076b3f8:     	str	x8, [x23]
10076b3fc:     	b.ne	0x10076b410 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1b80>
10076b400:     	ldr	x8, [x23, #0x8]
10076b404:     	ldr	x8, [x8, #0x30]
10076b408:     	mov	x0, x23
10076b40c:     	blr	x8
10076b410:     	cmp	w20, #0x1
10076b414:     	b.eq	0x10076bb9c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x230c>
10076b418:     	cmn	w20, #0x1
10076b41c:     	b.ne	0x10076b440 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1bb0>
10076b420:     	ldr	q0, [x24, #0x60]
10076b424:     	stur	q0, [x29, #-0xc0]
10076b428:     	ldr	x8, [x24, #0x70]
10076b42c:     	stur	x8, [x29, #-0xb0]
10076b430:     	stp	xzr, xzr, [x24, #0x68]
10076b434:     	str	xzr, [x24, #0x60]
10076b438:     	mov	w20, #0x43              ; =67
10076b43c:     	b	0x10076aeac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x161c>
10076b440:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076b444:     	ldr	x2, [x8, #0xf68]
10076b448:     	mov	x0, x24
10076b44c:     	ldr	x1, [sp, #0x88]
10076b450:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076b454:     	cbz	x0, 0x10076b9d0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2140>
10076b458:     	mov	x20, x0
10076b45c:     	bl	0x100768360 <_CHECK_IF_TRUE>
10076b460:     	cmn	w0, #0x1
10076b464:     	b.eq	0x10076b9f0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2160>
10076b468:     	mov	x23, x0
10076b46c:     	ldr	x8, [x20]
10076b470:     	subs	x8, x8, #0x1
10076b474:     	str	x8, [x20]
10076b478:     	b.ne	0x10076b48c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1bfc>
10076b47c:     	ldr	x8, [x20, #0x8]
10076b480:     	ldr	x8, [x8, #0x30]
10076b484:     	mov	x0, x20
10076b488:     	blr	x8
10076b48c:     	cbz	w23, 0x10076b5b0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1d20>
10076b490:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076b494:     	ldr	x2, [x8, #0xf90]
10076b498:     	mov	x0, x24
10076b49c:     	ldr	x1, [sp, #0x88]
10076b4a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076b4a4:     	cbz	x0, 0x10076bb5c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x22cc>
10076b4a8:     	mov	x20, x0
10076b4ac:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076b4b0:     	ldr	x2, [x8, #0x70]
10076b4b4:     	mov	x0, x24
10076b4b8:     	mov	x1, x20
10076b4bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076b4c0:     	str	x0, [sp, #0x60]
10076b4c4:     	ldr	x8, [x20]
10076b4c8:     	subs	x8, x8, #0x1
10076b4cc:     	str	x8, [x20]
10076b4d0:     	b.ne	0x10076b4e4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1c54>
10076b4d4:     	ldr	x8, [x20, #0x8]
10076b4d8:     	ldr	x8, [x8, #0x30]
10076b4dc:     	mov	x0, x20
10076b4e0:     	blr	x8
10076b4e4:     	ldr	x8, [sp, #0x60]
10076b4e8:     	cbz	x8, 0x10076bb5c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x22cc>
10076b4ec:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076b4f0:     	ldr	x2, [x8, #0xf68]
10076b4f4:     	mov	x0, x24
10076b4f8:     	ldr	x1, [sp, #0x88]
10076b4fc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076b500:     	cbz	x0, 0x10076ba58 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x21c8>
10076b504:     	mov	x20, x0
10076b508:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10076b50c:     	add	x8, x8, #0xf78
10076b510:     	ldr	x2, [x8, #0x158]
10076b514:     	mov	x0, x24
10076b518:     	mov	x1, x20
10076b51c:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
10076b520:     	str	x0, [sp, #0x58]
10076b524:     	ldr	x8, [x20]
10076b528:     	subs	x8, x8, #0x1
10076b52c:     	str	x8, [x20]
10076b530:     	b.ne	0x10076b544 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1cb4>
10076b534:     	ldr	x8, [x20, #0x8]
10076b538:     	ldr	x8, [x8, #0x30]
10076b53c:     	mov	x0, x20
10076b540:     	blr	x8
10076b544:     	ldr	x8, [sp, #0x58]
10076b548:     	cbz	x8, 0x10076ba58 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x21c8>
10076b54c:     	mov	w8, #0x46               ; =70
10076b550:     	str	w8, [x25, #0x28]
10076b554:     	mov	x0, x24
10076b558:     	ldp	x2, x20, [sp, #0x58]
10076b55c:     	mov	x1, x20
10076b560:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10076b564:     	mov	x23, x0
10076b568:     	ldr	x8, [x20]
10076b56c:     	subs	x8, x8, #0x1
10076b570:     	str	x8, [x20]
10076b574:     	b.eq	0x10076bb24 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2294>
10076b578:     	ldr	x9, [sp, #0x58]
10076b57c:     	ldr	x8, [x9]
10076b580:     	subs	x8, x8, #0x1
10076b584:     	str	x8, [x9]
10076b588:     	b.eq	0x10076bb48 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x22b8>
10076b58c:     	cbz	x23, 0x10076bb5c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x22cc>
10076b590:     	ldr	x8, [x23]
10076b594:     	subs	x8, x8, #0x1
10076b598:     	str	x8, [x23]
10076b59c:     	b.ne	0x10076b5b0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1d20>
10076b5a0:     	ldr	x8, [x23, #0x8]
10076b5a4:     	ldr	x8, [x8, #0x30]
10076b5a8:     	mov	x0, x23
10076b5ac:     	blr	x8
10076b5b0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076b5b4:     	ldr	x23, [x8, #0xfd0]
10076b5b8:     	bl	0x100767b20 <_module_var_accessor_backend$services$canvas_mcp_broker$secrets>
10076b5bc:     	cbz	x0, 0x10076bf78 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x26e8>
10076b5c0:     	mov	x1, x0
10076b5c4:     	mov	w8, #0x48               ; =72
10076b5c8:     	str	w8, [x25, #0x28]
10076b5cc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076b5d0:     	add	x8, x8, #0xf78
10076b5d4:     	ldr	x2, [x8]
10076b5d8:     	ldr	x8, [x8, #0x100]
10076b5dc:     	ldr	x3, [x8, #0x18]
10076b5e0:     	mov	x0, x24
10076b5e4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10076b5e8:     	cbz	x0, 0x10076ba38 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x21a8>
10076b5ec:     	mov	x20, x0
10076b5f0:     	mov	w0, #0x9                ; =9
10076b5f4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10076b5f8:     	str	x0, [sp, #0x60]
10076b5fc:     	mov	x1, x23
10076b600:     	mov	x2, x20
10076b604:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10076b608:     	ldr	x8, [x20]
10076b60c:     	subs	x8, x8, #0x1
10076b610:     	str	x8, [x20]
10076b614:     	b.ne	0x10076b628 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1d98>
10076b618:     	ldr	x8, [x20, #0x8]
10076b61c:     	ldr	x8, [x8, #0x30]
10076b620:     	mov	x0, x20
10076b624:     	blr	x8
10076b628:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076b62c:     	ldr	x23, [x8, #0xf88]
10076b630:     	mov	x0, x24
10076b634:     	ldr	x1, [sp, #0x88]
10076b638:     	mov	x2, x23
10076b63c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076b640:     	cbz	x0, 0x10076baa8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2218>
10076b644:     	mov	x20, x0
10076b648:     	ldr	x0, [sp, #0x60]
10076b64c:     	mov	x1, x23
10076b650:     	mov	x2, x20
10076b654:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10076b658:     	ldr	x8, [x20]
10076b65c:     	subs	x8, x8, #0x1
10076b660:     	str	x8, [x20]
10076b664:     	b.ne	0x10076b678 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1de8>
10076b668:     	ldr	x8, [x20, #0x8]
10076b66c:     	ldr	x8, [x8, #0x30]
10076b670:     	mov	x0, x20
10076b674:     	blr	x8
10076b678:     	adrp	x23, 0x102600000 <__MergedGlobals.136+0xa38>
10076b67c:     	add	x23, x23, #0xf30
10076b680:     	ldr	x1, [x23, #0x130]
10076b684:     	ldr	x20, [sp, #0x60]
10076b688:     	mov	x0, x20
10076b68c:     	mov	x2, x22
10076b690:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10076b694:     	ldr	x1, [x23, #0x150]
10076b698:     	mov	x0, x20
10076b69c:     	mov	x2, x21
10076b6a0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10076b6a4:     	ldr	x1, [x23, #0x158]
10076b6a8:     	mov	x0, x20
10076b6ac:     	mov	x2, x26
10076b6b0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10076b6b4:     	ldr	x1, [x23, #0x160]
10076b6b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076b6bc:     	ldr	x8, [x8, #0x3a0]
10076b6c0:     	cmp	x19, x8
10076b6c4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076b6c8:     	ldr	x9, [x9, #0x380]
10076b6cc:     	csel	x2, x8, x9, eq
10076b6d0:     	mov	x0, x20
10076b6d4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10076b6d8:     	ldr	x8, [x23, #0x70]
10076b6dc:     	str	x8, [sp, #0x58]
10076b6e0:     	mov	w20, #0x4a              ; =74
10076b6e4:     	str	w20, [x25, #0x28]
10076b6e8:     	ldr	x2, [x23]
10076b6ec:     	mov	x0, x24
10076b6f0:     	ldr	x1, [sp, #0x88]
10076b6f4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10076b6f8:     	cbz	x0, 0x10076baac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x221c>
10076b6fc:     	mov	x23, x0
10076b700:     	ldp	x1, x0, [sp, #0x58]
10076b704:     	mov	x2, x23
10076b708:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10076b70c:     	ldr	x8, [x23]
10076b710:     	subs	x8, x8, #0x1
10076b714:     	str	x8, [x23]
10076b718:     	b.ne	0x10076b72c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1e9c>
10076b71c:     	ldr	x8, [x23, #0x8]
10076b720:     	ldr	x8, [x8, #0x30]
10076b724:     	mov	x0, x23
10076b728:     	blr	x8
10076b72c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076b730:     	ldr	x23, [x8, #0x98]
10076b734:     	mov	x0, x24
10076b738:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10076b73c:     	mov	x20, x0
10076b740:     	ldr	x0, [sp, #0x60]
10076b744:     	mov	x1, x23
10076b748:     	mov	x2, x20
10076b74c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10076b750:     	ldr	x8, [x20]
10076b754:     	subs	x8, x8, #0x1
10076b758:     	str	x8, [x20]
10076b75c:     	b.ne	0x10076b770 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1ee0>
10076b760:     	ldr	x8, [x20, #0x8]
10076b764:     	ldr	x8, [x8, #0x30]
10076b768:     	mov	x0, x20
10076b76c:     	blr	x8
10076b770:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10076b774:     	add	x8, x8, #0xf78
10076b778:     	ldr	x23, [x8, #0x158]
10076b77c:     	mov	x0, x24
10076b780:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10076b784:     	mov	x20, x0
10076b788:     	ldr	x0, [sp, #0x60]
10076b78c:     	mov	x1, x23
10076b790:     	mov	x2, x20
10076b794:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10076b798:     	ldr	x8, [x20]
10076b79c:     	subs	x8, x8, #0x1
10076b7a0:     	str	x8, [x20]
10076b7a4:     	b.ne	0x10076b7b8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1f28>
10076b7a8:     	ldr	x8, [x20, #0x8]
10076b7ac:     	ldr	x8, [x8, #0x30]
10076b7b0:     	mov	x0, x20
10076b7b4:     	blr	x8
10076b7b8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076b7bc:     	ldr	x2, [x8, #0xf68]
10076b7c0:     	mov	x0, x24
10076b7c4:     	ldr	x1, [sp, #0x88]
10076b7c8:     	ldr	x20, [sp, #0x60]
10076b7cc:     	mov	x3, x20
10076b7d0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10076b7d4:     	mov	x23, x0
10076b7d8:     	ldr	x8, [x20]
10076b7dc:     	subs	x8, x8, #0x1
10076b7e0:     	str	x8, [x20]
10076b7e4:     	b.ne	0x10076b7f8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1f68>
10076b7e8:     	ldr	x0, [sp, #0x60]
10076b7ec:     	ldr	x8, [x0, #0x8]
10076b7f0:     	ldr	x8, [x8, #0x30]
10076b7f4:     	blr	x8
10076b7f8:     	tbz	w23, #0x0, 0x10076bb04 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2274>
10076b7fc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076b800:     	ldr	x2, [x8, #0xf60]
10076b804:     	mov	x0, x24
10076b808:     	ldr	x1, [sp, #0x88]
10076b80c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076b810:     	cbz	x0, 0x10076bb7c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x22ec>
10076b814:     	mov	x20, x0
10076b818:     	mov	w8, #0x4d               ; =77
10076b81c:     	str	w8, [x25, #0x28]
10076b820:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076b824:     	ldr	x2, [x8, #0xa0]
10076b828:     	mov	x0, x24
10076b82c:     	mov	x1, x20
10076b830:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10076b834:     	mov	x23, x0
10076b838:     	ldr	x8, [x20]
10076b83c:     	subs	x8, x8, #0x1
10076b840:     	str	x8, [x20]
10076b844:     	b.ne	0x10076b858 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1fc8>
10076b848:     	ldr	x8, [x20, #0x8]
10076b84c:     	ldr	x8, [x8, #0x30]
10076b850:     	mov	x0, x20
10076b854:     	blr	x8
10076b858:     	cbz	x23, 0x10076bb7c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x22ec>
10076b85c:     	ldr	x8, [x23]
10076b860:     	subs	x8, x8, #0x1
10076b864:     	str	x8, [x23]
10076b868:     	b.ne	0x10076b87c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1fec>
10076b86c:     	ldr	x8, [x23, #0x8]
10076b870:     	ldr	x8, [x8, #0x30]
10076b874:     	mov	x0, x23
10076b878:     	blr	x8
10076b87c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076b880:     	ldr	x0, [x8, #0xa8]
10076b884:     	bl	0x10076c460 <_MAKE_ITERATOR_INFALLIBLE>
10076b888:     	str	x0, [sp, #0x48]
10076b88c:     	mov	x0, x24
10076b890:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10076b894:     	mov	x20, x0
10076b898:     	ldr	x8, [sp, #0x88]
10076b89c:     	cbz	x8, 0x10076bbd4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2344>
10076b8a0:     	mov	x23, #0x0               ; =0
10076b8a4:     	ldr	x0, [sp, #0x48]
10076b8a8:     	ldr	x8, [x0, #0x8]
10076b8ac:     	ldr	x8, [x8, #0xe0]
10076b8b0:     	blr	x8
10076b8b4:     	str	x0, [sp, #0x60]
10076b8b8:     	cbz	x0, 0x10076bc68 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x23d8>
10076b8bc:     	cbz	x23, 0x10076b914 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2084>
10076b8c0:     	ldr	x8, [x23]
10076b8c4:     	subs	x8, x8, #0x1
10076b8c8:     	str	x8, [x23]
10076b8cc:     	b.ne	0x10076b8e0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2050>
10076b8d0:     	mov	x0, x23
10076b8d4:     	ldr	x8, [x23, #0x8]
10076b8d8:     	ldr	x8, [x8, #0x30]
10076b8dc:     	blr	x8
10076b8e0:     	ldr	x9, [sp, #0x60]
10076b8e4:     	ldr	x8, [x9]
10076b8e8:     	add	x8, x8, #0x1
10076b8ec:     	str	x8, [x9]
10076b8f0:     	ldr	x8, [x23]
10076b8f4:     	subs	x8, x8, #0x1
10076b8f8:     	str	x8, [x23]
10076b8fc:     	b.ne	0x10076b924 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2094>
10076b900:     	ldr	x8, [x23, #0x8]
10076b904:     	ldr	x8, [x8, #0x30]
10076b908:     	mov	x0, x23
10076b90c:     	blr	x8
10076b910:     	b	0x10076b924 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2094>
10076b914:     	ldr	x9, [sp, #0x60]
10076b918:     	ldr	x8, [x9]
10076b91c:     	add	x8, x8, #0x1
10076b920:     	str	x8, [x9]
10076b924:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076b928:     	ldr	x2, [x8, #0xf68]
10076b92c:     	mov	x0, x24
10076b930:     	ldr	x1, [sp, #0x88]
10076b934:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076b938:     	str	x0, [sp, #0x50]
10076b93c:     	cbz	x0, 0x10076bcb4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2424>
10076b940:     	mov	x0, x24
10076b944:     	ldr	x23, [sp, #0x50]
10076b948:     	mov	x1, x23
10076b94c:     	ldr	x2, [sp, #0x60]
10076b950:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
10076b954:     	str	x0, [sp, #0x58]
10076b958:     	ldr	x8, [x23]
10076b95c:     	subs	x8, x8, #0x1
10076b960:     	str	x8, [x23]
10076b964:     	b.ne	0x10076b978 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x20e8>
10076b968:     	ldr	x0, [sp, #0x50]
10076b96c:     	ldr	x8, [x0, #0x8]
10076b970:     	ldr	x8, [x8, #0x30]
10076b974:     	blr	x8
10076b978:     	ldr	x8, [sp, #0x58]
10076b97c:     	cbz	x8, 0x10076bcb4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2424>
10076b980:     	mov	x0, x20
10076b984:     	ldp	x23, x1, [sp, #0x58]
10076b988:     	mov	x2, x23
10076b98c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10076b990:     	str	w0, [sp, #0x50]
10076b994:     	ldr	x8, [x23]
10076b998:     	subs	x8, x8, #0x1
10076b99c:     	str	x8, [x23]
10076b9a0:     	b.ne	0x10076b9b4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2124>
10076b9a4:     	ldr	x0, [sp, #0x58]
10076b9a8:     	ldr	x8, [x0, #0x8]
10076b9ac:     	ldr	x8, [x8, #0x30]
10076b9b0:     	blr	x8
10076b9b4:     	ldr	w8, [sp, #0x50]
10076b9b8:     	cbnz	w8, 0x10076bcb4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2424>
10076b9bc:     	mov	x0, x24
10076b9c0:     	bl	0x10076c2a0 <_CONSIDER_THREADING>
10076b9c4:     	ldr	x23, [sp, #0x60]
10076b9c8:     	tbnz	w0, #0x0, 0x10076b8a4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2014>
10076b9cc:     	b	0x10076bcb4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2424>
10076b9d0:     	ldr	q0, [x24, #0x60]
10076b9d4:     	stur	q0, [x29, #-0xc0]
10076b9d8:     	ldr	x8, [x24, #0x70]
10076b9dc:     	stur	x8, [x29, #-0xb0]
10076b9e0:     	stp	xzr, xzr, [x24, #0x68]
10076b9e4:     	str	xzr, [x24, #0x60]
10076b9e8:     	mov	w20, #0x45              ; =69
10076b9ec:     	b	0x10076aeac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x161c>
10076b9f0:     	ldr	q0, [x24, #0x60]
10076b9f4:     	stur	q0, [x29, #-0xc0]
10076b9f8:     	ldr	x8, [x24, #0x70]
10076b9fc:     	stur	x8, [x29, #-0xb0]
10076ba00:     	stp	xzr, xzr, [x24, #0x68]
10076ba04:     	str	xzr, [x24, #0x60]
10076ba08:     	ldr	x8, [x20]
10076ba0c:     	subs	x8, x8, #0x1
10076ba10:     	str	x8, [x20]
10076ba14:     	b.eq	0x10076ba20 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2190>
10076ba18:     	mov	w20, #0x45              ; =69
10076ba1c:     	b	0x10076aeac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x161c>
10076ba20:     	ldr	x8, [x20, #0x8]
10076ba24:     	ldr	x8, [x8, #0x30]
10076ba28:     	mov	x0, x20
10076ba2c:     	blr	x8
10076ba30:     	mov	w20, #0x45              ; =69
10076ba34:     	b	0x10076aeac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x161c>
10076ba38:     	ldr	q0, [x24, #0x60]
10076ba3c:     	stur	q0, [x29, #-0xc0]
10076ba40:     	ldr	x8, [x24, #0x70]
10076ba44:     	stur	x8, [x29, #-0xb0]
10076ba48:     	stp	xzr, xzr, [x24, #0x68]
10076ba4c:     	str	xzr, [x24, #0x60]
10076ba50:     	mov	w20, #0x48              ; =72
10076ba54:     	b	0x10076aeac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x161c>
10076ba58:     	ldr	q0, [x24, #0x60]
10076ba5c:     	stur	q0, [x29, #-0xc0]
10076ba60:     	ldr	x8, [x24, #0x70]
10076ba64:     	stur	x8, [x29, #-0xb0]
10076ba68:     	stp	xzr, xzr, [x24, #0x68]
10076ba6c:     	str	xzr, [x24, #0x60]
10076ba70:     	ldr	x9, [sp, #0x60]
10076ba74:     	ldr	x8, [x9]
10076ba78:     	subs	x8, x8, #0x1
10076ba7c:     	str	x8, [x9]
10076ba80:     	b.eq	0x10076baec <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x225c>
10076ba84:     	mov	w20, #0x46              ; =70
10076ba88:     	b	0x10076aeac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x161c>
10076ba8c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076ba90:     	ldr	x2, [x8, #0x58]
10076ba94:     	sub	x1, x29, #0xc0
10076ba98:     	mov	x0, x24
10076ba9c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10076baa0:     	mov	w20, #0x40              ; =64
10076baa4:     	b	0x100769c7c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x3ec>
10076baa8:     	mov	w20, #0x48              ; =72
10076baac:     	ldr	q0, [x24, #0x60]
10076bab0:     	stur	q0, [x29, #-0xc0]
10076bab4:     	ldr	x8, [x24, #0x70]
10076bab8:     	stur	x8, [x29, #-0xb0]
10076babc:     	stp	xzr, xzr, [x24, #0x68]
10076bac0:     	str	xzr, [x24, #0x60]
10076bac4:     	ldr	x9, [sp, #0x60]
10076bac8:     	ldr	x8, [x9]
10076bacc:     	subs	x8, x8, #0x1
10076bad0:     	str	x8, [x9]
10076bad4:     	b.ne	0x10076aeac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x161c>
10076bad8:     	ldr	x0, [sp, #0x60]
10076badc:     	ldr	x8, [x0, #0x8]
10076bae0:     	ldr	x8, [x8, #0x30]
10076bae4:     	blr	x8
10076bae8:     	b	0x10076aeac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x161c>
10076baec:     	ldr	x0, [sp, #0x60]
10076baf0:     	ldr	x8, [x0, #0x8]
10076baf4:     	ldr	x8, [x8, #0x30]
10076baf8:     	blr	x8
10076bafc:     	mov	w20, #0x46              ; =70
10076bb00:     	b	0x10076aeac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x161c>
10076bb04:     	ldr	q0, [x24, #0x60]
10076bb08:     	stur	q0, [x29, #-0xc0]
10076bb0c:     	ldr	x8, [x24, #0x70]
10076bb10:     	stur	x8, [x29, #-0xb0]
10076bb14:     	stp	xzr, xzr, [x24, #0x68]
10076bb18:     	str	xzr, [x24, #0x60]
10076bb1c:     	mov	w20, #0x47              ; =71
10076bb20:     	b	0x10076aeac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x161c>
10076bb24:     	ldr	x0, [sp, #0x60]
10076bb28:     	ldr	x8, [x0, #0x8]
10076bb2c:     	ldr	x8, [x8, #0x30]
10076bb30:     	blr	x8
10076bb34:     	ldr	x9, [sp, #0x58]
10076bb38:     	ldr	x8, [x9]
10076bb3c:     	subs	x8, x8, #0x1
10076bb40:     	str	x8, [x9]
10076bb44:     	b.ne	0x10076b58c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1cfc>
10076bb48:     	ldr	x0, [sp, #0x58]
10076bb4c:     	ldr	x8, [x0, #0x8]
10076bb50:     	ldr	x8, [x8, #0x30]
10076bb54:     	blr	x8
10076bb58:     	cbnz	x23, 0x10076b590 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1d00>
10076bb5c:     	ldr	q0, [x24, #0x60]
10076bb60:     	stur	q0, [x29, #-0xc0]
10076bb64:     	ldr	x8, [x24, #0x70]
10076bb68:     	stur	x8, [x29, #-0xb0]
10076bb6c:     	stp	xzr, xzr, [x24, #0x68]
10076bb70:     	str	xzr, [x24, #0x60]
10076bb74:     	mov	w20, #0x46              ; =70
10076bb78:     	b	0x10076aeac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x161c>
10076bb7c:     	ldr	q0, [x24, #0x60]
10076bb80:     	stur	q0, [x29, #-0xc0]
10076bb84:     	ldr	x8, [x24, #0x70]
10076bb88:     	stur	x8, [x29, #-0xb0]
10076bb8c:     	stp	xzr, xzr, [x24, #0x68]
10076bb90:     	str	xzr, [x24, #0x60]
10076bb94:     	mov	w20, #0x4d              ; =77
10076bb98:     	b	0x10076aeac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x161c>
10076bb9c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076bba0:     	ldr	x2, [x8, #0x68]
10076bba4:     	mov	w20, #0x44              ; =68
10076bba8:     	str	w20, [x25, #0x28]
10076bbac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076bbb0:     	ldr	x8, [x8, #0x1e8]
10076bbb4:     	ldr	x1, [x8]
10076bbb8:     	mov	x0, x24
10076bbbc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10076bbc0:     	stur	x0, [x29, #-0xc0]
10076bbc4:     	sub	x1, x29, #0xc0
10076bbc8:     	mov	x0, x24
10076bbcc:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10076bbd0:     	b	0x10076aeac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x161c>
10076bbd4:     	ldr	x0, [sp, #0x48]
10076bbd8:     	ldr	x8, [x0, #0x8]
10076bbdc:     	ldr	x8, [x8, #0xe0]
10076bbe0:     	blr	x8
10076bbe4:     	str	x0, [sp, #0x60]
10076bbe8:     	cbz	x0, 0x10076bc60 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x23d0>
10076bbec:     	ldr	x9, [sp, #0x60]
10076bbf0:     	ldr	x8, [x9]
10076bbf4:     	add	x8, x8, #0x1
10076bbf8:     	str	x8, [x9]
10076bbfc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076bc00:     	ldr	x2, [x8, #0xb0]
10076bc04:     	sub	x1, x29, #0xc0
10076bc08:     	mov	x0, x24
10076bc0c:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
10076bc10:     	ldur	x8, [x29, #-0xc0]
10076bc14:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076bc18:     	ldr	x9, [x9, #0x388]
10076bc1c:     	cmp	x8, x9
10076bc20:     	b.eq	0x10076bc40 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x23b0>
10076bc24:     	cbz	x8, 0x10076bc40 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x23b0>
10076bc28:     	sub	x8, x29, #0xc0
10076bc2c:     	sub	x1, x29, #0xc0
10076bc30:     	orr	x2, x8, #0x8
10076bc34:     	add	x3, x8, #0x10
10076bc38:     	mov	x0, x24
10076bc3c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10076bc40:     	ldur	x1, [x29, #-0xb8]
10076bc44:     	ldr	x0, [x24, #0x140]
10076bc48:     	bl	0x10076c0ac <_CHAIN_EXCEPTION>
10076bc4c:     	b	0x10076bccc <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x243c>
10076bc50:     	mov	w20, #0x41              ; =65
10076bc54:     	ldur	x8, [x29, #-0xb0]
10076bc58:     	cbnz	x8, 0x10076b024 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x1794>
10076bc5c:     	b	0x10076b038 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x17a8>
10076bc60:     	str	xzr, [sp, #0x60]
10076bc64:     	b	0x10076bc6c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x23dc>
10076bc68:     	str	x23, [sp, #0x60]
10076bc6c:     	mov	x0, x24
10076bc70:     	bl	0x10076bf94 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10076bc74:     	tbz	w0, #0x0, 0x10076bcb4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2424>
10076bc78:     	ldr	x8, [x20]
10076bc7c:     	add	x8, x8, #0x1
10076bc80:     	str	x8, [x20]
10076bc84:     	ldr	x9, [sp, #0x48]
10076bc88:     	ldr	x8, [x9]
10076bc8c:     	subs	x8, x8, #0x1
10076bc90:     	str	x8, [x9]
10076bc94:     	b.eq	0x10076bdd4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2544>
10076bc98:     	ldr	x8, [x20]
10076bc9c:     	subs	x8, x8, #0x1
10076bca0:     	str	x8, [x20]
10076bca4:     	b.eq	0x10076bdf4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2564>
10076bca8:     	ldr	x8, [sp, #0x60]
10076bcac:     	cbnz	x8, 0x10076be0c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x257c>
10076bcb0:     	b	0x10076be58 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x25c8>
10076bcb4:     	ldr	q0, [x24, #0x60]
10076bcb8:     	stur	q0, [x29, #-0xc0]
10076bcbc:     	ldr	x8, [x24, #0x70]
10076bcc0:     	stur	x8, [x29, #-0xb0]
10076bcc4:     	stp	xzr, xzr, [x24, #0x68]
10076bcc8:     	str	xzr, [x24, #0x60]
10076bccc:     	ldur	q0, [x29, #-0xc0]
10076bcd0:     	stur	q0, [x29, #-0x80]
10076bcd4:     	ldur	x8, [x29, #-0xb0]
10076bcd8:     	stur	x8, [x29, #-0x70]
10076bcdc:     	stp	xzr, xzr, [x29, #-0xb8]
10076bce0:     	stur	xzr, [x29, #-0xc0]
10076bce4:     	ldr	x9, [sp, #0x48]
10076bce8:     	ldr	x8, [x9]
10076bcec:     	subs	x8, x8, #0x1
10076bcf0:     	str	x8, [x9]
10076bcf4:     	b.eq	0x10076bd74 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x24e4>
10076bcf8:     	ldr	x8, [x20]
10076bcfc:     	subs	x8, x8, #0x1
10076bd00:     	str	x8, [x20]
10076bd04:     	b.eq	0x10076bd94 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2504>
10076bd08:     	ldr	x8, [sp, #0x60]
10076bd0c:     	cbz	x8, 0x10076bdac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x251c>
10076bd10:     	ldr	x9, [sp, #0x60]
10076bd14:     	ldr	x8, [x9]
10076bd18:     	subs	x8, x8, #0x1
10076bd1c:     	str	x8, [x9]
10076bd20:     	b.ne	0x10076bd34 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x24a4>
10076bd24:     	ldr	x0, [sp, #0x60]
10076bd28:     	ldr	x8, [x0, #0x8]
10076bd2c:     	ldr	x8, [x8, #0x30]
10076bd30:     	blr	x8
10076bd34:     	ldur	q0, [x29, #-0x80]
10076bd38:     	stur	q0, [x29, #-0xe0]
10076bd3c:     	ldur	x8, [x29, #-0x70]
10076bd40:     	stur	x8, [x29, #-0xd0]
10076bd44:     	stp	xzr, xzr, [x29, #-0xb8]
10076bd48:     	stur	xzr, [x29, #-0xc0]
10076bd4c:     	ldr	x9, [sp, #0x60]
10076bd50:     	ldr	x8, [x9]
10076bd54:     	subs	x8, x8, #0x1
10076bd58:     	str	x8, [x9]
10076bd5c:     	b.ne	0x10076bdbc <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x252c>
10076bd60:     	ldr	x0, [sp, #0x60]
10076bd64:     	ldr	x8, [x0, #0x8]
10076bd68:     	ldr	x8, [x8, #0x30]
10076bd6c:     	blr	x8
10076bd70:     	b	0x10076bdbc <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x252c>
10076bd74:     	ldr	x0, [sp, #0x48]
10076bd78:     	ldr	x8, [x0, #0x8]
10076bd7c:     	ldr	x8, [x8, #0x30]
10076bd80:     	blr	x8
10076bd84:     	ldr	x8, [x20]
10076bd88:     	subs	x8, x8, #0x1
10076bd8c:     	str	x8, [x20]
10076bd90:     	b.ne	0x10076bd08 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2478>
10076bd94:     	ldr	x8, [x20, #0x8]
10076bd98:     	ldr	x8, [x8, #0x30]
10076bd9c:     	mov	x0, x20
10076bda0:     	blr	x8
10076bda4:     	ldr	x8, [sp, #0x60]
10076bda8:     	cbnz	x8, 0x10076bd10 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2480>
10076bdac:     	ldur	q0, [x29, #-0x80]
10076bdb0:     	stur	q0, [x29, #-0xe0]
10076bdb4:     	ldur	x8, [x29, #-0x70]
10076bdb8:     	stur	x8, [x29, #-0xd0]
10076bdbc:     	ldur	q0, [x29, #-0xe0]
10076bdc0:     	stur	q0, [x29, #-0xc0]
10076bdc4:     	ldur	x8, [x29, #-0xd0]
10076bdc8:     	stur	x8, [x29, #-0xb0]
10076bdcc:     	mov	w20, #0x4e              ; =78
10076bdd0:     	b	0x10076aeac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x161c>
10076bdd4:     	ldr	x0, [sp, #0x48]
10076bdd8:     	ldr	x8, [x0, #0x8]
10076bddc:     	ldr	x8, [x8, #0x30]
10076bde0:     	blr	x8
10076bde4:     	ldr	x8, [x20]
10076bde8:     	subs	x8, x8, #0x1
10076bdec:     	str	x8, [x20]
10076bdf0:     	b.ne	0x10076bca8 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2418>
10076bdf4:     	ldr	x8, [x20, #0x8]
10076bdf8:     	ldr	x8, [x8, #0x30]
10076bdfc:     	mov	x0, x20
10076be00:     	blr	x8
10076be04:     	ldr	x8, [sp, #0x60]
10076be08:     	cbz	x8, 0x10076be58 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x25c8>
10076be0c:     	ldr	x9, [sp, #0x60]
10076be10:     	ldr	x8, [x9]
10076be14:     	subs	x8, x8, #0x1
10076be18:     	str	x8, [x9]
10076be1c:     	b.ne	0x10076be38 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x25a8>
10076be20:     	ldr	x23, [sp, #0x60]
10076be24:     	ldr	x8, [x23, #0x8]
10076be28:     	ldr	x8, [x8, #0x30]
10076be2c:     	mov	x0, x23
10076be30:     	blr	x8
10076be34:     	ldr	x8, [x23]
10076be38:     	subs	x8, x8, #0x1
10076be3c:     	ldr	x9, [sp, #0x60]
10076be40:     	str	x8, [x9]
10076be44:     	b.ne	0x10076be58 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x25c8>
10076be48:     	ldr	x0, [sp, #0x60]
10076be4c:     	ldr	x8, [x0, #0x8]
10076be50:     	ldr	x8, [x8, #0x30]
10076be54:     	blr	x8
10076be58:     	mov	w8, #0x41               ; =65
10076be5c:     	str	w8, [x25, #0x28]
10076be60:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076be64:     	ldr	x2, [x8, #0xfd8]
10076be68:     	mov	x0, x24
10076be6c:     	ldr	x1, [sp, #0x68]
10076be70:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10076be74:     	cbz	x0, 0x10076bee0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2650>
10076be78:     	ldr	x8, [x0]
10076be7c:     	subs	x8, x8, #0x1
10076be80:     	str	x8, [x0]
10076be84:     	b.eq	0x10076befc <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x266c>
10076be88:     	ldr	x9, [sp, #0x78]
10076be8c:     	ldr	x8, [x9]
10076be90:     	subs	x8, x8, #0x1
10076be94:     	str	x8, [x9]
10076be98:     	b.eq	0x10076bf1c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x268c>
10076be9c:     	ldr	x9, [sp, #0x70]
10076bea0:     	ldr	x8, [x9]
10076bea4:     	subs	x8, x8, #0x1
10076bea8:     	str	x8, [x9]
10076beac:     	b.eq	0x10076bf40 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x26b0>
10076beb0:     	ldr	x9, [sp, #0x68]
10076beb4:     	ldr	x8, [x9]
10076beb8:     	subs	x8, x8, #0x1
10076bebc:     	str	x8, [x9]
10076bec0:     	b.eq	0x10076bf64 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x26d4>
10076bec4:     	ldr	x0, [x24, #0x38]
10076bec8:     	bl	0x100765d54 <_popFrameStack>
10076becc:     	ldr	x8, [x26]
10076bed0:     	subs	x8, x8, #0x1
10076bed4:     	str	x8, [x26]
10076bed8:     	b.ne	0x10076b18c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x18fc>
10076bedc:     	b	0x10076b17c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x18ec>
10076bee0:     	ldr	q0, [x24, #0x60]
10076bee4:     	stur	q0, [x29, #-0xc0]
10076bee8:     	ldr	x8, [x24, #0x70]
10076beec:     	stur	x8, [x29, #-0xb0]
10076bef0:     	stp	xzr, xzr, [x24, #0x68]
10076bef4:     	str	xzr, [x24, #0x60]
10076bef8:     	b	0x10076ac88 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x13f8>
10076befc:     	ldr	x8, [x0, #0x8]
10076bf00:     	ldr	x8, [x8, #0x30]
10076bf04:     	blr	x8
10076bf08:     	ldr	x9, [sp, #0x78]
10076bf0c:     	ldr	x8, [x9]
10076bf10:     	subs	x8, x8, #0x1
10076bf14:     	str	x8, [x9]
10076bf18:     	b.ne	0x10076be9c <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x260c>
10076bf1c:     	ldr	x0, [sp, #0x78]
10076bf20:     	ldr	x8, [x0, #0x8]
10076bf24:     	ldr	x8, [x8, #0x30]
10076bf28:     	blr	x8
10076bf2c:     	ldr	x9, [sp, #0x70]
10076bf30:     	ldr	x8, [x9]
10076bf34:     	subs	x8, x8, #0x1
10076bf38:     	str	x8, [x9]
10076bf3c:     	b.ne	0x10076beb0 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2620>
10076bf40:     	ldr	x0, [sp, #0x70]
10076bf44:     	ldr	x8, [x0, #0x8]
10076bf48:     	ldr	x8, [x8, #0x30]
10076bf4c:     	blr	x8
10076bf50:     	ldr	x9, [sp, #0x68]
10076bf54:     	ldr	x8, [x9]
10076bf58:     	subs	x8, x8, #0x1
10076bf5c:     	str	x8, [x9]
10076bf60:     	b.ne	0x10076bec4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2634>
10076bf64:     	ldr	x0, [sp, #0x68]
10076bf68:     	ldr	x8, [x0, #0x8]
10076bf6c:     	ldr	x8, [x8, #0x30]
10076bf70:     	blr	x8
10076bf74:     	b	0x10076bec4 <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x2634>
10076bf78:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076bf7c:     	ldr	x2, [x8, #0xf70]
10076bf80:     	sub	x1, x29, #0xc0
10076bf84:     	mov	x0, x24
10076bf88:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10076bf8c:     	mov	w20, #0x48              ; =72
10076bf90:     	b	0x10076aeac <_impl_backend$services$canvas_mcp_broker$$$function__6_enable+0x161c>

000000010076c5f4 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer>:
10076c5f4:     	sub	sp, sp, #0xc0
10076c5f8:     	stp	x28, x27, [sp, #0x60]
10076c5fc:     	stp	x26, x25, [sp, #0x70]
10076c600:     	stp	x24, x23, [sp, #0x80]
10076c604:     	stp	x22, x21, [sp, #0x90]
10076c608:     	stp	x20, x19, [sp, #0xa0]
10076c60c:     	stp	x29, x30, [sp, #0xb0]
10076c610:     	add	x29, sp, #0xb0
10076c614:     	mov	x22, x0
10076c618:     	ldp	x21, x20, [x2]
10076c61c:     	ldr	x19, [x2, #0x10]
10076c620:     	stp	xzr, xzr, [sp, #0x40]
10076c624:     	str	xzr, [sp, #0x50]
10076c628:     	adrp	x27, 0x102600000 <__MergedGlobals.136+0xa38>
10076c62c:     	ldr	x24, [x27, #0xe78]
10076c630:     	cbz	x24, 0x10076c670 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x7c>
10076c634:     	ldr	x8, [x24]
10076c638:     	cmp	x8, #0x2
10076c63c:     	b.lt	0x10076c64c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x58>
10076c640:     	sub	x8, x8, #0x1
10076c644:     	str	x8, [x24]
10076c648:     	b	0x10076c670 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x7c>
10076c64c:     	ldr	x9, [x24, #0x10]
10076c650:     	cbz	x9, 0x10076c698 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0xa4>
10076c654:     	subs	x8, x8, #0x1
10076c658:     	str	x8, [x24]
10076c65c:     	b.ne	0x10076c670 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x7c>
10076c660:     	ldr	x8, [x24, #0x8]
10076c664:     	ldr	x8, [x8, #0x30]
10076c668:     	mov	x0, x24
10076c66c:     	blr	x8
10076c670:     	adrp	x23, 0x102600000 <__MergedGlobals.136+0xa38>
10076c674:     	add	x23, x23, #0xdb8
10076c678:     	ldr	x1, [x23]
10076c67c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10076c680:     	ldr	x2, [x8, #0xa30]
10076c684:     	mov	x0, x22
10076c688:     	mov	w3, #0x20               ; =32
10076c68c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10076c690:     	mov	x24, x0
10076c694:     	str	x0, [x23, #0xc0]
10076c698:     	ldr	x9, [x22, #0x38]
10076c69c:     	add	x10, x24, #0x58
10076c6a0:     	ldr	x8, [x9, #0x8]
10076c6a4:     	str	x8, [x24, #0x88]
10076c6a8:     	str	x10, [x9, #0x8]
10076c6ac:     	cbz	x8, 0x10076c6f8 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x104>
10076c6b0:     	ldrb	w9, [x8, #0x45]
10076c6b4:     	cmp	w9, #0x1
10076c6b8:     	b.eq	0x10076c6d8 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0xe4>
10076c6bc:     	ldr	x9, [x8, #0x38]
10076c6c0:     	ldr	x10, [x8, #0x20]
10076c6c4:     	ldrsw	x11, [x10, #0xa8]
10076c6c8:     	add	x10, x10, x11, lsl #1
10076c6cc:     	add	x10, x10, #0xb8
10076c6d0:     	cmp	x9, x10
10076c6d4:     	b.lo	0x10076c6f8 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x104>
10076c6d8:     	ldr	x9, [x24, #0x80]
10076c6dc:     	cbz	x9, 0x10076c6f8 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x104>
10076c6e0:     	ldr	x8, [x8, #0x28]
10076c6e4:     	str	x8, [x9, #0x10]
10076c6e8:     	cbz	x8, 0x10076c6f8 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x104>
10076c6ec:     	ldr	x9, [x8]
10076c6f0:     	add	x9, x9, #0x1
10076c6f4:     	str	x9, [x8]
10076c6f8:     	str	wzr, [x24, #0x40]
10076c6fc:     	ldr	x8, [x24]
10076c700:     	add	x8, x8, #0x1
10076c704:     	str	x8, [x24]
10076c708:     	mov	w8, #0x51               ; =81
10076c70c:     	str	w8, [x24, #0x28]
10076c710:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076c714:     	ldr	x2, [x8, #0xfb0]
10076c718:     	mov	x0, x22
10076c71c:     	mov	x1, x21
10076c720:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10076c724:     	mov	x23, x0
10076c728:     	cbz	x0, 0x10076c770 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x17c>
10076c72c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076c730:     	ldr	x2, [x8, #0x60]
10076c734:     	mov	x0, x22
10076c738:     	mov	x1, x23
10076c73c:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
10076c740:     	cbz	x0, 0x10076c80c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x218>
10076c744:     	mov	x25, x0
10076c748:     	mov	x1, x20
10076c74c:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
10076c750:     	mov	x26, x0
10076c754:     	ldr	x8, [x25]
10076c758:     	subs	x8, x8, #0x1
10076c75c:     	str	x8, [x25]
10076c760:     	b.eq	0x10076c794 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x1a0>
10076c764:     	cmp	w26, #0x1
10076c768:     	b.ne	0x10076c7ac <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x1b8>
10076c76c:     	b	0x10076c85c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x268>
10076c770:     	ldr	q0, [x22, #0x60]
10076c774:     	str	q0, [sp, #0x40]
10076c778:     	ldr	x25, [x22, #0x70]
10076c77c:     	str	x25, [sp, #0x50]
10076c780:     	stp	xzr, xzr, [x22, #0x68]
10076c784:     	str	xzr, [x22, #0x60]
10076c788:     	mov	w1, #0x51               ; =81
10076c78c:     	cbnz	x25, 0x10076c82c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x238>
10076c790:     	b	0x10076c89c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x2a8>
10076c794:     	ldr	x8, [x25, #0x8]
10076c798:     	ldr	x8, [x8, #0x30]
10076c79c:     	mov	x0, x25
10076c7a0:     	blr	x8
10076c7a4:     	cmp	w26, #0x1
10076c7a8:     	b.eq	0x10076c85c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x268>
10076c7ac:     	cmn	w26, #0x1
10076c7b0:     	b.eq	0x10076c80c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x218>
10076c7b4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076c7b8:     	ldr	x2, [x8, #0xfd0]
10076c7bc:     	mov	x0, x22
10076c7c0:     	mov	x1, x23
10076c7c4:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
10076c7c8:     	cbz	x0, 0x10076c80c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x218>
10076c7cc:     	mov	x25, x0
10076c7d0:     	mov	x1, x19
10076c7d4:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
10076c7d8:     	mov	x26, x0
10076c7dc:     	ldr	x8, [x25]
10076c7e0:     	subs	x8, x8, #0x1
10076c7e4:     	str	x8, [x25]
10076c7e8:     	b.ne	0x10076c7fc <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x208>
10076c7ec:     	ldr	x8, [x25, #0x8]
10076c7f0:     	ldr	x8, [x8, #0x30]
10076c7f4:     	mov	x0, x25
10076c7f8:     	blr	x8
10076c7fc:     	cmp	w26, #0x1
10076c800:     	b.eq	0x10076c85c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x268>
10076c804:     	cmn	w26, #0x1
10076c808:     	b.ne	0x10076cb0c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x518>
10076c80c:     	ldr	q0, [x22, #0x60]
10076c810:     	str	q0, [sp, #0x40]
10076c814:     	ldr	x25, [x22, #0x70]
10076c818:     	str	x25, [sp, #0x50]
10076c81c:     	stp	xzr, xzr, [x22, #0x68]
10076c820:     	str	xzr, [x22, #0x60]
10076c824:     	mov	w1, #0x52               ; =82
10076c828:     	cbz	x25, 0x10076c89c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x2a8>
10076c82c:     	ldr	x8, [x25, #0x18]
10076c830:     	cmp	x8, x24
10076c834:     	b.eq	0x10076c8d8 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x2e4>
10076c838:     	mov	x0, x24
10076c83c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10076c840:     	str	x25, [x0, #0x10]
10076c844:     	ldr	x8, [x25]
10076c848:     	add	x8, x8, #0x1
10076c84c:     	str	x8, [x25]
10076c850:     	ldr	x8, [sp, #0x50]
10076c854:     	cbnz	x8, 0x10076c8ac <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x2b8>
10076c858:     	b	0x10076c8d4 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x2e0>
10076c85c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076c860:     	ldr	x2, [x8, #0xb8]
10076c864:     	mov	w8, #0x53               ; =83
10076c868:     	str	w8, [x24, #0x28]
10076c86c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076c870:     	ldr	x8, [x8, #0x170]
10076c874:     	ldr	x1, [x8]
10076c878:     	mov	x0, x22
10076c87c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10076c880:     	str	x0, [sp, #0x40]
10076c884:     	add	x1, sp, #0x40
10076c888:     	mov	x0, x22
10076c88c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10076c890:     	mov	w1, #0x53               ; =83
10076c894:     	ldr	x25, [sp, #0x50]
10076c898:     	cbnz	x25, 0x10076c82c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x238>
10076c89c:     	mov	x0, x24
10076c8a0:     	bl	0x102443930 <_MAKE_TRACEBACK>
10076c8a4:     	ldr	x8, [sp, #0x50]
10076c8a8:     	cbz	x8, 0x10076c8d4 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x2e0>
10076c8ac:     	ldr	x9, [x8]
10076c8b0:     	subs	x9, x9, #0x1
10076c8b4:     	str	x9, [x8]
10076c8b8:     	b.ne	0x10076c8d4 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x2e0>
10076c8bc:     	ldr	x9, [x8, #0x8]
10076c8c0:     	ldr	x9, [x9, #0x30]
10076c8c4:     	mov	x25, x0
10076c8c8:     	mov	x0, x8
10076c8cc:     	blr	x9
10076c8d0:     	mov	x0, x25
10076c8d4:     	str	x0, [sp, #0x50]
10076c8d8:     	stp	x19, x23, [sp, #0x10]
10076c8dc:     	stp	x21, x20, [sp]
10076c8e0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10076c8e4:     	add	x1, x1, #0xc2b
10076c8e8:     	mov	x0, x24
10076c8ec:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10076c8f0:     	ldr	x0, [x27, #0xe78]
10076c8f4:     	cmp	x24, x0
10076c8f8:     	b.ne	0x10076c91c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x328>
10076c8fc:     	ldr	x8, [x0]
10076c900:     	subs	x8, x8, #0x1
10076c904:     	str	x8, [x0]
10076c908:     	b.ne	0x10076c918 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x324>
10076c90c:     	ldr	x8, [x0, #0x8]
10076c910:     	ldr	x8, [x8, #0x30]
10076c914:     	blr	x8
10076c918:     	str	xzr, [x27, #0xe78]
10076c91c:     	ldr	x8, [x22, #0x38]
10076c920:     	ldr	x9, [x8, #0x8]
10076c924:     	ldp	x24, x9, [x9, #0x28]
10076c928:     	str	x9, [x8, #0x8]
10076c92c:     	mov	w8, #-0x1               ; =-1
10076c930:     	str	w8, [x24, #0x40]
10076c934:     	ldr	x0, [x24, #0x10]
10076c938:     	cbz	x0, 0x10076c950 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x35c>
10076c93c:     	str	xzr, [x24, #0x10]
10076c940:     	ldr	x8, [x0]
10076c944:     	subs	x8, x8, #0x1
10076c948:     	str	x8, [x0]
10076c94c:     	b.eq	0x10076caec <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x4f8>
10076c950:     	ldr	x8, [x24]
10076c954:     	subs	x8, x8, #0x1
10076c958:     	str	x8, [x24]
10076c95c:     	b.ne	0x10076c970 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x37c>
10076c960:     	ldr	x8, [x24, #0x8]
10076c964:     	ldr	x8, [x8, #0x30]
10076c968:     	mov	x0, x24
10076c96c:     	blr	x8
10076c970:     	str	xzr, [x24, #0x88]
10076c974:     	ldr	q0, [sp, #0x40]
10076c978:     	str	q0, [sp, #0x20]
10076c97c:     	ldr	x8, [sp, #0x50]
10076c980:     	str	x8, [sp, #0x30]
10076c984:     	stp	xzr, xzr, [sp, #0x40]
10076c988:     	str	xzr, [sp, #0x50]
10076c98c:     	cbz	x23, 0x10076c9b0 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x3bc>
10076c990:     	ldr	x8, [x23]
10076c994:     	subs	x8, x8, #0x1
10076c998:     	str	x8, [x23]
10076c99c:     	b.ne	0x10076c9b0 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x3bc>
10076c9a0:     	ldr	x8, [x23, #0x8]
10076c9a4:     	ldr	x8, [x8, #0x30]
10076c9a8:     	mov	x0, x23
10076c9ac:     	blr	x8
10076c9b0:     	ldr	q0, [sp, #0x20]
10076c9b4:     	str	q0, [sp, #0x40]
10076c9b8:     	ldr	x8, [sp, #0x30]
10076c9bc:     	str	x8, [sp, #0x50]
10076c9c0:     	ldr	x8, [x21]
10076c9c4:     	subs	x8, x8, #0x1
10076c9c8:     	str	x8, [x21]
10076c9cc:     	b.eq	0x10076ca98 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x4a4>
10076c9d0:     	ldr	x8, [x20]
10076c9d4:     	subs	x8, x8, #0x1
10076c9d8:     	str	x8, [x20]
10076c9dc:     	b.eq	0x10076cab8 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x4c4>
10076c9e0:     	ldr	x8, [x19]
10076c9e4:     	subs	x8, x8, #0x1
10076c9e8:     	str	x8, [x19]
10076c9ec:     	b.eq	0x10076cad8 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x4e4>
10076c9f0:     	ldr	x8, [sp, #0x50]
10076c9f4:     	ldp	x0, x20, [x22, #0x60]
10076c9f8:     	ldr	x19, [x22, #0x70]
10076c9fc:     	ldr	q0, [sp, #0x40]
10076ca00:     	str	q0, [x22, #0x60]
10076ca04:     	str	x8, [x22, #0x70]
10076ca08:     	cbz	x0, 0x10076ca28 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x434>
10076ca0c:     	ldr	x8, [x0]
10076ca10:     	subs	x8, x8, #0x1
10076ca14:     	str	x8, [x0]
10076ca18:     	b.ne	0x10076ca28 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x434>
10076ca1c:     	ldr	x8, [x0, #0x8]
10076ca20:     	ldr	x8, [x8, #0x30]
10076ca24:     	blr	x8
10076ca28:     	cbz	x20, 0x10076ca4c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x458>
10076ca2c:     	ldr	x8, [x20]
10076ca30:     	subs	x8, x8, #0x1
10076ca34:     	str	x8, [x20]
10076ca38:     	b.ne	0x10076ca4c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x458>
10076ca3c:     	ldr	x8, [x20, #0x8]
10076ca40:     	ldr	x8, [x8, #0x30]
10076ca44:     	mov	x0, x20
10076ca48:     	blr	x8
10076ca4c:     	cbz	x19, 0x10076ca70 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x47c>
10076ca50:     	ldr	x8, [x19]
10076ca54:     	subs	x8, x8, #0x1
10076ca58:     	str	x8, [x19]
10076ca5c:     	b.ne	0x10076ca70 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x47c>
10076ca60:     	ldr	x8, [x19, #0x8]
10076ca64:     	ldr	x8, [x8, #0x30]
10076ca68:     	mov	x0, x19
10076ca6c:     	blr	x8
10076ca70:     	mov	x23, #0x0               ; =0
10076ca74:     	mov	x0, x23
10076ca78:     	ldp	x29, x30, [sp, #0xb0]
10076ca7c:     	ldp	x20, x19, [sp, #0xa0]
10076ca80:     	ldp	x22, x21, [sp, #0x90]
10076ca84:     	ldp	x24, x23, [sp, #0x80]
10076ca88:     	ldp	x26, x25, [sp, #0x70]
10076ca8c:     	ldp	x28, x27, [sp, #0x60]
10076ca90:     	add	sp, sp, #0xc0
10076ca94:     	ret
10076ca98:     	ldr	x8, [x21, #0x8]
10076ca9c:     	ldr	x8, [x8, #0x30]
10076caa0:     	mov	x0, x21
10076caa4:     	blr	x8
10076caa8:     	ldr	x8, [x20]
10076caac:     	subs	x8, x8, #0x1
10076cab0:     	str	x8, [x20]
10076cab4:     	b.ne	0x10076c9e0 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x3ec>
10076cab8:     	ldr	x8, [x20, #0x8]
10076cabc:     	ldr	x8, [x8, #0x30]
10076cac0:     	mov	x0, x20
10076cac4:     	blr	x8
10076cac8:     	ldr	x8, [x19]
10076cacc:     	subs	x8, x8, #0x1
10076cad0:     	str	x8, [x19]
10076cad4:     	b.ne	0x10076c9f0 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x3fc>
10076cad8:     	ldr	x8, [x19, #0x8]
10076cadc:     	ldr	x8, [x8, #0x30]
10076cae0:     	mov	x0, x19
10076cae4:     	blr	x8
10076cae8:     	b	0x10076c9f0 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x3fc>
10076caec:     	ldr	x8, [x0, #0x8]
10076caf0:     	ldr	x8, [x8, #0x30]
10076caf4:     	blr	x8
10076caf8:     	ldr	x8, [x24]
10076cafc:     	subs	x8, x8, #0x1
10076cb00:     	str	x8, [x24]
10076cb04:     	b.ne	0x10076c970 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x37c>
10076cb08:     	b	0x10076c960 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x36c>
10076cb0c:     	ldr	x8, [x22, #0x38]
10076cb10:     	ldr	x9, [x8, #0x8]
10076cb14:     	ldp	x22, x9, [x9, #0x28]
10076cb18:     	str	x9, [x8, #0x8]
10076cb1c:     	mov	w8, #-0x1               ; =-1
10076cb20:     	str	w8, [x22, #0x40]
10076cb24:     	ldr	x0, [x22, #0x10]
10076cb28:     	cbz	x0, 0x10076cb4c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x558>
10076cb2c:     	str	xzr, [x22, #0x10]
10076cb30:     	ldr	x8, [x0]
10076cb34:     	subs	x8, x8, #0x1
10076cb38:     	str	x8, [x0]
10076cb3c:     	b.ne	0x10076cb4c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x558>
10076cb40:     	ldr	x8, [x0, #0x8]
10076cb44:     	ldr	x8, [x8, #0x30]
10076cb48:     	blr	x8
10076cb4c:     	ldr	x8, [x22]
10076cb50:     	subs	x8, x8, #0x1
10076cb54:     	str	x8, [x22]
10076cb58:     	b.eq	0x10076cb9c <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x5a8>
10076cb5c:     	str	xzr, [x22, #0x88]
10076cb60:     	ldr	x8, [x23]
10076cb64:     	cbz	x8, 0x10076cbb8 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x5c4>
10076cb68:     	ldr	x8, [x21]
10076cb6c:     	subs	x8, x8, #0x1
10076cb70:     	str	x8, [x21]
10076cb74:     	b.eq	0x10076cbd8 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x5e4>
10076cb78:     	ldr	x8, [x20]
10076cb7c:     	subs	x8, x8, #0x1
10076cb80:     	str	x8, [x20]
10076cb84:     	b.eq	0x10076cbf8 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x604>
10076cb88:     	ldr	x8, [x19]
10076cb8c:     	subs	x8, x8, #0x1
10076cb90:     	str	x8, [x19]
10076cb94:     	b.ne	0x10076ca74 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x480>
10076cb98:     	b	0x10076cc18 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x624>
10076cb9c:     	ldr	x8, [x22, #0x8]
10076cba0:     	ldr	x8, [x8, #0x30]
10076cba4:     	mov	x0, x22
10076cba8:     	blr	x8
10076cbac:     	str	xzr, [x22, #0x88]
10076cbb0:     	ldr	x8, [x23]
10076cbb4:     	cbnz	x8, 0x10076cb68 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x574>
10076cbb8:     	ldr	x8, [x23, #0x8]
10076cbbc:     	ldr	x8, [x8, #0x30]
10076cbc0:     	mov	x0, x23
10076cbc4:     	blr	x8
10076cbc8:     	ldr	x8, [x21]
10076cbcc:     	subs	x8, x8, #0x1
10076cbd0:     	str	x8, [x21]
10076cbd4:     	b.ne	0x10076cb78 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x584>
10076cbd8:     	ldr	x8, [x21, #0x8]
10076cbdc:     	ldr	x8, [x8, #0x30]
10076cbe0:     	mov	x0, x21
10076cbe4:     	blr	x8
10076cbe8:     	ldr	x8, [x20]
10076cbec:     	subs	x8, x8, #0x1
10076cbf0:     	str	x8, [x20]
10076cbf4:     	b.ne	0x10076cb88 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x594>
10076cbf8:     	ldr	x8, [x20, #0x8]
10076cbfc:     	ldr	x8, [x8, #0x30]
10076cc00:     	mov	x0, x20
10076cc04:     	blr	x8
10076cc08:     	ldr	x8, [x19]
10076cc0c:     	subs	x8, x8, #0x1
10076cc10:     	str	x8, [x19]
10076cc14:     	b.ne	0x10076ca74 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x480>
10076cc18:     	ldr	x8, [x19, #0x8]
10076cc1c:     	ldr	x8, [x8, #0x30]
10076cc20:     	mov	x0, x19
10076cc24:     	blr	x8
10076cc28:     	b	0x10076ca74 <_impl_backend$services$canvas_mcp_broker$$$function__7__renderer+0x480>

000000010076cc2c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable>:
10076cc2c:     	sub	sp, sp, #0x170
10076cc30:     	stp	x28, x27, [sp, #0x110]
10076cc34:     	stp	x26, x25, [sp, #0x120]
10076cc38:     	stp	x24, x23, [sp, #0x130]
10076cc3c:     	stp	x22, x21, [sp, #0x140]
10076cc40:     	stp	x20, x19, [sp, #0x150]
10076cc44:     	stp	x29, x30, [sp, #0x160]
10076cc48:     	add	x29, sp, #0x160
10076cc4c:     	mov	x22, x0
10076cc50:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076cc54:     	ldr	x8, [x8, #0x10]
10076cc58:     	ldr	x8, [x8]
10076cc5c:     	stur	x8, [x29, #-0x60]
10076cc60:     	ldp	x21, x20, [x2]
10076cc64:     	ldr	x19, [x2, #0x10]
10076cc68:     	stp	xzr, xzr, [x29, #-0xa0]
10076cc6c:     	stur	xzr, [x29, #-0x90]
10076cc70:     	adrp	x26, 0x102600000 <__MergedGlobals.136+0xa38>
10076cc74:     	ldr	x24, [x26, #0xe80]
10076cc78:     	cbz	x24, 0x10076ccb8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x8c>
10076cc7c:     	ldr	x8, [x24]
10076cc80:     	cmp	x8, #0x2
10076cc84:     	b.lt	0x10076cc94 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x68>
10076cc88:     	sub	x8, x8, #0x1
10076cc8c:     	str	x8, [x24]
10076cc90:     	b	0x10076ccb8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x8c>
10076cc94:     	ldr	x9, [x24, #0x10]
10076cc98:     	cbz	x9, 0x10076cce0 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xb4>
10076cc9c:     	subs	x8, x8, #0x1
10076cca0:     	str	x8, [x24]
10076cca4:     	b.ne	0x10076ccb8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x8c>
10076cca8:     	ldr	x8, [x24, #0x8]
10076ccac:     	ldr	x8, [x8, #0x30]
10076ccb0:     	mov	x0, x24
10076ccb4:     	blr	x8
10076ccb8:     	adrp	x23, 0x102600000 <__MergedGlobals.136+0xa38>
10076ccbc:     	add	x23, x23, #0xde0
10076ccc0:     	ldr	x1, [x23]
10076ccc4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10076ccc8:     	ldr	x2, [x8, #0xa30]
10076cccc:     	mov	x0, x22
10076ccd0:     	mov	w3, #0x20               ; =32
10076ccd4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10076ccd8:     	mov	x24, x0
10076ccdc:     	str	x0, [x23, #0xa0]
10076cce0:     	ldr	x9, [x22, #0x38]
10076cce4:     	add	x10, x24, #0x58
10076cce8:     	ldr	x8, [x9, #0x8]
10076ccec:     	str	x8, [x24, #0x88]
10076ccf0:     	str	x10, [x9, #0x8]
10076ccf4:     	cbz	x8, 0x10076cd40 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x114>
10076ccf8:     	ldrb	w9, [x8, #0x45]
10076ccfc:     	cmp	w9, #0x1
10076cd00:     	b.eq	0x10076cd20 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xf4>
10076cd04:     	ldr	x9, [x8, #0x38]
10076cd08:     	ldr	x10, [x8, #0x20]
10076cd0c:     	ldrsw	x11, [x10, #0xa8]
10076cd10:     	add	x10, x10, x11, lsl #1
10076cd14:     	add	x10, x10, #0xb8
10076cd18:     	cmp	x9, x10
10076cd1c:     	b.lo	0x10076cd40 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x114>
10076cd20:     	ldr	x9, [x24, #0x80]
10076cd24:     	cbz	x9, 0x10076cd40 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x114>
10076cd28:     	ldr	x8, [x8, #0x28]
10076cd2c:     	str	x8, [x9, #0x10]
10076cd30:     	cbz	x8, 0x10076cd40 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x114>
10076cd34:     	ldr	x9, [x8]
10076cd38:     	add	x9, x9, #0x1
10076cd3c:     	str	x9, [x8]
10076cd40:     	str	wzr, [x24, #0x40]
10076cd44:     	ldr	x8, [x24]
10076cd48:     	add	x8, x8, #0x1
10076cd4c:     	str	x8, [x24]
10076cd50:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
10076cd54:     	ldr	x2, [x25, #0xf60]
10076cd58:     	mov	x0, x22
10076cd5c:     	mov	x1, x21
10076cd60:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076cd64:     	cbz	x0, 0x10076ce40 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x214>
10076cd68:     	mov	x27, x0
10076cd6c:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10076cd70:     	add	x26, x26, #0xf78
10076cd74:     	ldr	x2, [x26, #0xb0]
10076cd78:     	mov	x0, x22
10076cd7c:     	mov	x1, x27
10076cd80:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10076cd84:     	mov	x23, x0
10076cd88:     	cbz	x0, 0x10076ce98 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x26c>
10076cd8c:     	mov	w8, #0x57               ; =87
10076cd90:     	str	w8, [x24, #0x28]
10076cd94:     	mov	x0, x22
10076cd98:     	mov	x1, x23
10076cd9c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10076cda0:     	ldr	x8, [x23]
10076cda4:     	subs	x8, x8, #0x1
10076cda8:     	str	x8, [x23]
10076cdac:     	b.eq	0x10076cea0 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x274>
10076cdb0:     	cbz	x0, 0x10076cebc <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x290>
10076cdb4:     	str	x0, [sp, #0x38]
10076cdb8:     	ldr	x2, [x26, #0xb8]
10076cdbc:     	mov	x0, x22
10076cdc0:     	mov	x1, x27
10076cdc4:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10076cdc8:     	str	x0, [sp, #0x30]
10076cdcc:     	cbz	x0, 0x10076cee8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x2bc>
10076cdd0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076cdd4:     	ldr	x2, [x8, #0xf68]
10076cdd8:     	mov	x0, x22
10076cddc:     	mov	x1, x21
10076cde0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076cde4:     	mov	x23, x0
10076cde8:     	cbz	x0, 0x10076cf14 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x2e8>
10076cdec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076cdf0:     	ldr	x8, [x8, #0x3a0]
10076cdf4:     	cmp	x23, x8
10076cdf8:     	b.eq	0x10076cf70 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x344>
10076cdfc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076ce00:     	ldr	x8, [x8, #0x380]
10076ce04:     	cmp	x23, x8
10076ce08:     	b.eq	0x10076d314 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x6e8>
10076ce0c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076ce10:     	ldr	x8, [x8, #0x388]
10076ce14:     	cmp	x23, x8
10076ce18:     	b.eq	0x10076d314 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x6e8>
10076ce1c:     	ldr	x8, [x23, #0x8]
10076ce20:     	ldr	x9, [x8, #0x60]
10076ce24:     	cbz	x9, 0x10076cf34 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x308>
10076ce28:     	ldr	x9, [x9, #0x48]
10076ce2c:     	cbz	x9, 0x10076cf34 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x308>
10076ce30:     	mov	x0, x23
10076ce34:     	blr	x9
10076ce38:     	sxtw	x0, w0
10076ce3c:     	b	0x10076cf68 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x33c>
10076ce40:     	mov	x23, #0x0               ; =0
10076ce44:     	ldr	q0, [x22, #0x60]
10076ce48:     	stur	q0, [x29, #-0xa0]
10076ce4c:     	ldr	x8, [x22, #0x70]
10076ce50:     	stur	x8, [x29, #-0x90]
10076ce54:     	stp	xzr, xzr, [x22, #0x68]
10076ce58:     	str	xzr, [x22, #0x60]
10076ce5c:     	str	x8, [sp, #0x70]
10076ce60:     	ldur	q0, [x29, #-0xa0]
10076ce64:     	str	q0, [sp, #0x60]
10076ce68:     	mov	w28, #0x57              ; =87
10076ce6c:     	ldr	q0, [sp, #0x60]
10076ce70:     	stur	q0, [x29, #-0xa0]
10076ce74:     	mov	x25, x8
10076ce78:     	stur	x8, [x29, #-0x90]
10076ce7c:     	cbnz	x8, 0x10076d60c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x9e0>
10076ce80:     	mov	x0, x24
10076ce84:     	mov	x1, x28
10076ce88:     	bl	0x102443930 <_MAKE_TRACEBACK>
10076ce8c:     	ldur	x8, [x29, #-0x90]
10076ce90:     	cbnz	x8, 0x10076d63c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xa10>
10076ce94:     	b	0x10076d664 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xa38>
10076ce98:     	mov	x25, #0x0               ; =0
10076ce9c:     	b	0x10076cec4 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x298>
10076cea0:     	ldr	x8, [x23, #0x8]
10076cea4:     	ldr	x8, [x8, #0x30]
10076cea8:     	mov	x28, x0
10076ceac:     	mov	x0, x23
10076ceb0:     	blr	x8
10076ceb4:     	mov	x0, x28
10076ceb8:     	cbnz	x28, 0x10076cdb4 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x188>
10076cebc:     	mov	x25, #0x0               ; =0
10076cec0:     	mov	x23, #0x0               ; =0
10076cec4:     	ldr	q0, [x22, #0x60]
10076cec8:     	stur	q0, [x29, #-0xa0]
10076cecc:     	ldr	x8, [x22, #0x70]
10076ced0:     	stur	x8, [x29, #-0x90]
10076ced4:     	stp	xzr, xzr, [x22, #0x68]
10076ced8:     	str	xzr, [x22, #0x60]
10076cedc:     	mov	w28, #0x57              ; =87
10076cee0:     	adrp	x26, 0x102600000 <__MergedGlobals.136+0xa38>
10076cee4:     	b	0x10076d574 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x948>
10076cee8:     	mov	x25, #0x0               ; =0
10076ceec:     	mov	x23, #0x0               ; =0
10076cef0:     	ldr	q0, [x22, #0x60]
10076cef4:     	stur	q0, [x29, #-0xa0]
10076cef8:     	ldr	x8, [x22, #0x70]
10076cefc:     	stur	x8, [x29, #-0x90]
10076cf00:     	stp	xzr, xzr, [x22, #0x68]
10076cf04:     	str	xzr, [x22, #0x60]
10076cf08:     	mov	w28, #0x57              ; =87
10076cf0c:     	adrp	x26, 0x102600000 <__MergedGlobals.136+0xa38>
10076cf10:     	b	0x10076d570 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x944>
10076cf14:     	ldr	q0, [x22, #0x60]
10076cf18:     	stur	q0, [x29, #-0xa0]
10076cf1c:     	ldr	x8, [x22, #0x70]
10076cf20:     	stur	x8, [x29, #-0x90]
10076cf24:     	stp	xzr, xzr, [x22, #0x68]
10076cf28:     	str	xzr, [x22, #0x60]
10076cf2c:     	mov	w1, #0x58               ; =88
10076cf30:     	b	0x10076d1bc <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x590>
10076cf34:     	ldr	x9, [x8, #0x70]
10076cf38:     	cbz	x9, 0x10076cf50 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x324>
10076cf3c:     	ldr	x9, [x9]
10076cf40:     	cbz	x9, 0x10076cf50 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x324>
10076cf44:     	mov	x0, x23
10076cf48:     	blr	x9
10076cf4c:     	b	0x10076cf68 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x33c>
10076cf50:     	ldr	x8, [x8, #0x68]
10076cf54:     	cbz	x8, 0x10076cf70 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x344>
10076cf58:     	ldr	x8, [x8]
10076cf5c:     	cbz	x8, 0x10076cf70 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x344>
10076cf60:     	mov	x0, x23
10076cf64:     	blr	x8
10076cf68:     	cmp	x0, #0x0
10076cf6c:     	b.le	0x10076d19c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x570>
10076cf70:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076cf74:     	ldr	x2, [x8, #0x60]
10076cf78:     	mov	x0, x22
10076cf7c:     	mov	x1, x23
10076cf80:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
10076cf84:     	cbz	x0, 0x10076d1a0 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x574>
10076cf88:     	mov	x28, x0
10076cf8c:     	mov	x1, x20
10076cf90:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
10076cf94:     	ldr	x8, [x28]
10076cf98:     	subs	x8, x8, #0x1
10076cf9c:     	str	x8, [x28]
10076cfa0:     	b.ne	0x10076cfbc <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x390>
10076cfa4:     	ldr	x8, [x28, #0x8]
10076cfa8:     	ldr	x8, [x8, #0x30]
10076cfac:     	str	w0, [sp, #0x28]
10076cfb0:     	mov	x0, x28
10076cfb4:     	blr	x8
10076cfb8:     	ldr	w0, [sp, #0x28]
10076cfbc:     	cmp	w0, #0x1
10076cfc0:     	b.eq	0x10076d14c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x520>
10076cfc4:     	cmn	w0, #0x1
10076cfc8:     	b.eq	0x10076d1a0 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x574>
10076cfcc:     	cmp	w0, #0x1
10076cfd0:     	b.ne	0x10076d314 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x6e8>
10076cfd4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076cfd8:     	ldr	x2, [x8, #0xf90]
10076cfdc:     	mov	x0, x22
10076cfe0:     	mov	x1, x21
10076cfe4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076cfe8:     	cbz	x0, 0x10076db34 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xf08>
10076cfec:     	mov	x28, x0
10076cff0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076cff4:     	ldr	x2, [x8, #0x70]
10076cff8:     	mov	x0, x22
10076cffc:     	mov	x1, x28
10076d000:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076d004:     	ldr	x8, [x28]
10076d008:     	subs	x8, x8, #0x1
10076d00c:     	str	x8, [x28]
10076d010:     	str	x0, [sp, #0x28]
10076d014:     	b.ne	0x10076d02c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x400>
10076d018:     	ldr	x8, [x28, #0x8]
10076d01c:     	ldr	x8, [x8, #0x30]
10076d020:     	mov	x0, x28
10076d024:     	blr	x8
10076d028:     	ldr	x0, [sp, #0x28]
10076d02c:     	cbz	x0, 0x10076db34 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xf08>
10076d030:     	ldr	x2, [x26, #0x158]
10076d034:     	mov	x0, x22
10076d038:     	mov	x1, x23
10076d03c:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
10076d040:     	cbz	x0, 0x10076dab0 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xe84>
10076d044:     	mov	x28, x0
10076d048:     	mov	w8, #0x5a               ; =90
10076d04c:     	str	w8, [x24, #0x28]
10076d050:     	mov	x0, x22
10076d054:     	ldr	x26, [sp, #0x28]
10076d058:     	mov	x1, x26
10076d05c:     	mov	x2, x28
10076d060:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10076d064:     	mov	x9, x0
10076d068:     	ldr	x8, [x26]
10076d06c:     	subs	x8, x8, #0x1
10076d070:     	str	x8, [x26]
10076d074:     	b.eq	0x10076daf0 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xec4>
10076d078:     	ldr	x8, [x28]
10076d07c:     	subs	x8, x8, #0x1
10076d080:     	str	x8, [x28]
10076d084:     	b.eq	0x10076db18 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xeec>
10076d088:     	cbz	x9, 0x10076db34 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xf08>
10076d08c:     	ldr	x8, [x9]
10076d090:     	subs	x8, x8, #0x1
10076d094:     	str	x8, [x9]
10076d098:     	b.ne	0x10076d0ac <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x480>
10076d09c:     	ldr	x8, [x9, #0x8]
10076d0a0:     	ldr	x8, [x8, #0x30]
10076d0a4:     	mov	x0, x9
10076d0a8:     	blr	x8
10076d0ac:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076d0b0:     	ldr	x2, [x8, #0xf68]
10076d0b4:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076d0b8:     	ldr	x3, [x3, #0x388]
10076d0bc:     	mov	x0, x22
10076d0c0:     	mov	x1, x21
10076d0c4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10076d0c8:     	tbz	w0, #0x0, 0x10076db54 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xf28>
10076d0cc:     	ldr	x2, [x25, #0xf60]
10076d0d0:     	mov	x0, x22
10076d0d4:     	mov	x1, x21
10076d0d8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076d0dc:     	cbz	x0, 0x10076db74 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xf48>
10076d0e0:     	mov	x25, x0
10076d0e4:     	mov	w8, #0x5c               ; =92
10076d0e8:     	str	w8, [x24, #0x28]
10076d0ec:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076d0f0:     	ldr	x2, [x8, #0xa0]
10076d0f4:     	mov	x0, x22
10076d0f8:     	mov	x1, x25
10076d0fc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10076d100:     	ldr	x8, [x25]
10076d104:     	subs	x8, x8, #0x1
10076d108:     	str	x8, [x25]
10076d10c:     	b.ne	0x10076d128 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x4fc>
10076d110:     	ldr	x8, [x25, #0x8]
10076d114:     	ldr	x8, [x8, #0x30]
10076d118:     	mov	x26, x0
10076d11c:     	mov	x0, x25
10076d120:     	blr	x8
10076d124:     	mov	x0, x26
10076d128:     	cbz	x0, 0x10076db74 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xf48>
10076d12c:     	ldr	x8, [x0]
10076d130:     	subs	x8, x8, #0x1
10076d134:     	str	x8, [x0]
10076d138:     	b.ne	0x10076d314 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x6e8>
10076d13c:     	ldr	x8, [x0, #0x8]
10076d140:     	ldr	x8, [x8, #0x30]
10076d144:     	blr	x8
10076d148:     	b	0x10076d314 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x6e8>
10076d14c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076d150:     	ldr	x2, [x8, #0xfd0]
10076d154:     	mov	x0, x22
10076d158:     	mov	x1, x23
10076d15c:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
10076d160:     	cbz	x0, 0x10076d1a0 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x574>
10076d164:     	mov	x28, x0
10076d168:     	mov	x1, x19
10076d16c:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
10076d170:     	ldr	x8, [x28]
10076d174:     	subs	x8, x8, #0x1
10076d178:     	str	x8, [x28]
10076d17c:     	b.ne	0x10076cfc4 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x398>
10076d180:     	ldr	x8, [x28, #0x8]
10076d184:     	ldr	x8, [x8, #0x30]
10076d188:     	str	w0, [sp, #0x28]
10076d18c:     	mov	x0, x28
10076d190:     	blr	x8
10076d194:     	ldr	w0, [sp, #0x28]
10076d198:     	b	0x10076cfc4 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x398>
10076d19c:     	cbz	x0, 0x10076d314 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x6e8>
10076d1a0:     	ldr	q0, [x22, #0x60]
10076d1a4:     	stur	q0, [x29, #-0xa0]
10076d1a8:     	ldr	x8, [x22, #0x70]
10076d1ac:     	stur	x8, [x29, #-0x90]
10076d1b0:     	stp	xzr, xzr, [x22, #0x68]
10076d1b4:     	str	xzr, [x22, #0x60]
10076d1b8:     	mov	w1, #0x59               ; =89
10076d1bc:     	ldur	q0, [x29, #-0xa0]
10076d1c0:     	str	q0, [sp, #0xa0]
10076d1c4:     	ldur	x8, [x29, #-0x90]
10076d1c8:     	str	x8, [sp, #0xb0]
10076d1cc:     	stp	xzr, xzr, [x29, #-0x98]
10076d1d0:     	stur	xzr, [x29, #-0xa0]
10076d1d4:     	ldr	x28, [x22, #0x140]
10076d1d8:     	cbz	x28, 0x10076d1e8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x5bc>
10076d1dc:     	ldr	x8, [x28]
10076d1e0:     	add	x8, x8, #0x1
10076d1e4:     	str	x8, [x28]
10076d1e8:     	ldr	x25, [sp, #0xb0]
10076d1ec:     	mov	x0, x24
10076d1f0:     	bl	0x102443930 <_MAKE_TRACEBACK>
10076d1f4:     	adrp	x26, 0x102600000 <__MergedGlobals.136+0xa38>
10076d1f8:     	cbz	x25, 0x10076d224 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x5f8>
10076d1fc:     	str	x25, [x0, #0x10]
10076d200:     	ldr	x8, [x25]
10076d204:     	cbnz	x8, 0x10076d224 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x5f8>
10076d208:     	ldr	x8, [x25, #0x8]
10076d20c:     	ldr	x8, [x8, #0x30]
10076d210:     	mov	x26, x0
10076d214:     	mov	x0, x25
10076d218:     	blr	x8
10076d21c:     	mov	x0, x26
10076d220:     	adrp	x26, 0x102600000 <__MergedGlobals.136+0xa38>
10076d224:     	str	x0, [sp, #0xb0]
10076d228:     	add	x1, sp, #0xa0
10076d22c:     	mov	x0, x22
10076d230:     	bl	0x1007694c4 <_PUBLISH_CURRENT_EXCEPTION>
10076d234:     	ldr	x8, [x22, #0x140]
10076d238:     	ldr	x1, [x8, #0x8]
10076d23c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076d240:     	ldr	x8, [x8, #0xc0]
10076d244:     	ldr	x2, [x8]
10076d248:     	mov	x0, x22
10076d24c:     	bl	0x100769604 <_EXCEPTION_MATCH_BOOL>
10076d250:     	str	w0, [sp, #0x24]
10076d254:     	str	x28, [sp, #0x28]
10076d258:     	cbz	w0, 0x10076d2f0 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x6c4>
10076d25c:     	ldr	x8, [x22, #0x140]
10076d260:     	ldr	x9, [x8, #0x8]
10076d264:     	ldr	x10, [x8, #0x28]
10076d268:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076d26c:     	ldr	x28, [x28, #0x388]
10076d270:     	cmp	x10, #0x0
10076d274:     	csel	x10, x28, x10, eq
10076d278:     	mov	w11, #0x57              ; =87
10076d27c:     	str	w11, [x24, #0x28]
10076d280:     	stp	x9, x8, [x29, #-0x80]
10076d284:     	stur	x10, [x29, #-0x70]
10076d288:     	sub	x2, x29, #0x80
10076d28c:     	mov	x0, x22
10076d290:     	ldr	x1, [sp, #0x30]
10076d294:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10076d298:     	cbz	x0, 0x10076d39c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x770>
10076d29c:     	mov	x25, x0
10076d2a0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076d2a4:     	ldr	x8, [x8, #0x3a0]
10076d2a8:     	cmp	x0, x8
10076d2ac:     	b.eq	0x10076d46c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x840>
10076d2b0:     	mov	w26, #0x0               ; =0
10076d2b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076d2b8:     	ldr	x8, [x8, #0x380]
10076d2bc:     	cmp	x25, x8
10076d2c0:     	b.eq	0x10076d470 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x844>
10076d2c4:     	cmp	x25, x28
10076d2c8:     	b.eq	0x10076d470 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x844>
10076d2cc:     	ldr	x8, [x25, #0x8]
10076d2d0:     	ldr	x9, [x8, #0x60]
10076d2d4:     	cbz	x9, 0x10076d430 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x804>
10076d2d8:     	ldr	x9, [x9, #0x48]
10076d2dc:     	cbz	x9, 0x10076d430 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x804>
10076d2e0:     	mov	x0, x25
10076d2e4:     	blr	x9
10076d2e8:     	sxtw	x0, w0
10076d2ec:     	b	0x10076d464 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x838>
10076d2f0:     	sub	x1, x29, #0xa0
10076d2f4:     	mov	x0, x22
10076d2f8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10076d2fc:     	ldr	x25, [sp, #0x30]
10076d300:     	tbz	w0, #0x0, 0x10076db94 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xf68>
10076d304:     	mov	w28, #0x0               ; =0
10076d308:     	ldur	x8, [x29, #-0x90]
10076d30c:     	cbnz	x8, 0x10076d4e8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x8bc>
10076d310:     	b	0x10076d4fc <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x8d0>
10076d314:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
10076d318:     	add	x25, x25, #0xfd8
10076d31c:     	ldr	x1, [x25, #0xe8]
10076d320:     	mov	x0, x22
10076d324:     	bl	0x10240e0dc <_DICT_COPY>
10076d328:     	mov	x28, x0
10076d32c:     	mov	w8, #0x57               ; =87
10076d330:     	str	w8, [x24, #0x28]
10076d334:     	ldr	x2, [x25]
10076d338:     	mov	x0, x22
10076d33c:     	ldr	x25, [sp, #0x30]
10076d340:     	mov	x1, x25
10076d344:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10076d348:     	cbz	x0, 0x10076cef0 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x2c4>
10076d34c:     	ldr	x8, [x0]
10076d350:     	subs	x8, x8, #0x1
10076d354:     	str	x8, [x0]
10076d358:     	b.eq	0x10076d3c0 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x794>
10076d35c:     	ldr	x8, [x27]
10076d360:     	subs	x8, x8, #0x1
10076d364:     	str	x8, [x27]
10076d368:     	b.eq	0x10076d3dc <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x7b0>
10076d36c:     	ldr	x0, [sp, #0x38]
10076d370:     	ldr	x8, [x0]
10076d374:     	subs	x8, x8, #0x1
10076d378:     	str	x8, [x0]
10076d37c:     	b.eq	0x10076d400 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x7d4>
10076d380:     	ldr	x8, [x25]
10076d384:     	subs	x8, x8, #0x1
10076d388:     	str	x8, [x25]
10076d38c:     	b.eq	0x10076d41c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x7f0>
10076d390:     	ldr	x0, [x22, #0x38]
10076d394:     	bl	0x100765d54 <_popFrameStack>
10076d398:     	b	0x10076da34 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xe08>
10076d39c:     	ldr	q0, [x22, #0x60]
10076d3a0:     	stur	q0, [x29, #-0xa0]
10076d3a4:     	ldr	x8, [x22, #0x70]
10076d3a8:     	stur	x8, [x29, #-0x90]
10076d3ac:     	stp	xzr, xzr, [x22, #0x68]
10076d3b0:     	str	xzr, [x22, #0x60]
10076d3b4:     	mov	w28, #0x57              ; =87
10076d3b8:     	ldr	x25, [sp, #0x30]
10076d3bc:     	b	0x10076d4fc <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x8d0>
10076d3c0:     	ldr	x8, [x0, #0x8]
10076d3c4:     	ldr	x8, [x8, #0x30]
10076d3c8:     	blr	x8
10076d3cc:     	ldr	x8, [x27]
10076d3d0:     	subs	x8, x8, #0x1
10076d3d4:     	str	x8, [x27]
10076d3d8:     	b.ne	0x10076d36c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x740>
10076d3dc:     	ldr	x8, [x27, #0x8]
10076d3e0:     	ldr	x8, [x8, #0x30]
10076d3e4:     	mov	x0, x27
10076d3e8:     	blr	x8
10076d3ec:     	ldr	x0, [sp, #0x38]
10076d3f0:     	ldr	x8, [x0]
10076d3f4:     	subs	x8, x8, #0x1
10076d3f8:     	str	x8, [x0]
10076d3fc:     	b.ne	0x10076d380 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x754>
10076d400:     	ldr	x8, [x0, #0x8]
10076d404:     	ldr	x8, [x8, #0x30]
10076d408:     	blr	x8
10076d40c:     	ldr	x8, [x25]
10076d410:     	subs	x8, x8, #0x1
10076d414:     	str	x8, [x25]
10076d418:     	b.ne	0x10076d390 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x764>
10076d41c:     	ldr	x8, [x25, #0x8]
10076d420:     	ldr	x8, [x8, #0x30]
10076d424:     	mov	x0, x25
10076d428:     	blr	x8
10076d42c:     	b	0x10076d390 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x764>
10076d430:     	ldr	x9, [x8, #0x70]
10076d434:     	cbz	x9, 0x10076d44c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x820>
10076d438:     	ldr	x9, [x9]
10076d43c:     	cbz	x9, 0x10076d44c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x820>
10076d440:     	mov	x0, x25
10076d444:     	blr	x9
10076d448:     	b	0x10076d464 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x838>
10076d44c:     	ldr	x8, [x8, #0x68]
10076d450:     	cbz	x8, 0x10076d46c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x840>
10076d454:     	ldr	x8, [x8]
10076d458:     	cbz	x8, 0x10076d46c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x840>
10076d45c:     	mov	x0, x25
10076d460:     	blr	x8
10076d464:     	cmp	x0, #0x0
10076d468:     	b.le	0x10076da98 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xe6c>
10076d46c:     	mov	w26, #0x1               ; =1
10076d470:     	ldr	x8, [x25]
10076d474:     	subs	x8, x8, #0x1
10076d478:     	str	x8, [x25]
10076d47c:     	b.ne	0x10076d490 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x864>
10076d480:     	ldr	x8, [x25, #0x8]
10076d484:     	ldr	x8, [x8, #0x30]
10076d488:     	mov	x0, x25
10076d48c:     	blr	x8
10076d490:     	cbz	w26, 0x10076d4c4 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x898>
10076d494:     	cmn	w26, #0x1
10076d498:     	ldr	x25, [sp, #0x30]
10076d49c:     	b.ne	0x10076d930 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xd04>
10076d4a0:     	ldr	q0, [x22, #0x60]
10076d4a4:     	stur	q0, [x29, #-0xa0]
10076d4a8:     	ldr	x8, [x22, #0x70]
10076d4ac:     	stur	x8, [x29, #-0x90]
10076d4b0:     	stp	xzr, xzr, [x22, #0x68]
10076d4b4:     	str	xzr, [x22, #0x60]
10076d4b8:     	mov	w28, #0x57              ; =87
10076d4bc:     	adrp	x26, 0x102600000 <__MergedGlobals.136+0xa38>
10076d4c0:     	b	0x10076d4fc <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x8d0>
10076d4c4:     	sub	x1, x29, #0xa0
10076d4c8:     	mov	x0, x22
10076d4cc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10076d4d0:     	ldr	x25, [sp, #0x30]
10076d4d4:     	tbz	w0, #0x0, 0x10076dba4 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xf78>
10076d4d8:     	mov	w28, #0x0               ; =0
10076d4dc:     	adrp	x26, 0x102600000 <__MergedGlobals.136+0xa38>
10076d4e0:     	ldur	x8, [x29, #-0x90]
10076d4e4:     	cbz	x8, 0x10076d4fc <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x8d0>
10076d4e8:     	ldr	x9, [x8, #0x18]
10076d4ec:     	cmp	x9, x24
10076d4f0:     	b.ne	0x10076d4fc <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x8d0>
10076d4f4:     	ldr	w8, [x8, #0x24]
10076d4f8:     	str	w8, [x24, #0x28]
10076d4fc:     	ldur	q0, [x29, #-0xa0]
10076d500:     	stur	q0, [x29, #-0x80]
10076d504:     	ldur	x8, [x29, #-0x90]
10076d508:     	stur	x8, [x29, #-0x70]
10076d50c:     	stp	xzr, xzr, [x29, #-0x98]
10076d510:     	stur	xzr, [x29, #-0xa0]
10076d514:     	ldr	x0, [x22, #0x140]
10076d518:     	ldr	x8, [sp, #0x28]
10076d51c:     	str	x8, [x22, #0x140]
10076d520:     	cbz	x0, 0x10076d540 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x914>
10076d524:     	ldr	x8, [x0]
10076d528:     	subs	x8, x8, #0x1
10076d52c:     	str	x8, [x0]
10076d530:     	b.ne	0x10076d540 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x914>
10076d534:     	ldr	x8, [x0, #0x8]
10076d538:     	ldr	x8, [x8, #0x30]
10076d53c:     	blr	x8
10076d540:     	ldur	q0, [x29, #-0x80]
10076d544:     	str	q0, [sp, #0x80]
10076d548:     	ldur	x8, [x29, #-0x70]
10076d54c:     	str	x8, [sp, #0x90]
10076d550:     	stp	xzr, xzr, [x29, #-0x98]
10076d554:     	stur	xzr, [x29, #-0xa0]
10076d558:     	ldr	w8, [sp, #0x24]
10076d55c:     	cbz	w8, 0x10076d8f0 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xcc4>
10076d560:     	ldur	q0, [x29, #-0x80]
10076d564:     	stur	q0, [x29, #-0xa0]
10076d568:     	ldur	x8, [x29, #-0x70]
10076d56c:     	stur	x8, [x29, #-0x90]
10076d570:     	ldr	x0, [sp, #0x38]
10076d574:     	ldur	q0, [x29, #-0xa0]
10076d578:     	str	q0, [sp, #0x60]
10076d57c:     	ldur	x8, [x29, #-0x90]
10076d580:     	str	x8, [sp, #0x70]
10076d584:     	stp	xzr, xzr, [x29, #-0x98]
10076d588:     	stur	xzr, [x29, #-0xa0]
10076d58c:     	ldr	x8, [x27]
10076d590:     	subs	x8, x8, #0x1
10076d594:     	str	x8, [x27]
10076d598:     	b.ne	0x10076d5d0 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x9a4>
10076d59c:     	ldr	x8, [x27, #0x8]
10076d5a0:     	ldr	x8, [x8, #0x30]
10076d5a4:     	mov	x9, x27
10076d5a8:     	mov	x27, x23
10076d5ac:     	mov	x23, x21
10076d5b0:     	mov	x21, x20
10076d5b4:     	mov	x20, x0
10076d5b8:     	mov	x0, x9
10076d5bc:     	blr	x8
10076d5c0:     	mov	x0, x20
10076d5c4:     	mov	x20, x21
10076d5c8:     	mov	x21, x23
10076d5cc:     	mov	x23, x27
10076d5d0:     	cbz	x0, 0x10076d5e4 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x9b8>
10076d5d4:     	ldr	x8, [x0]
10076d5d8:     	subs	x8, x8, #0x1
10076d5dc:     	str	x8, [x0]
10076d5e0:     	b.eq	0x10076d8b4 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xc88>
10076d5e4:     	cbz	x25, 0x10076d5f8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x9cc>
10076d5e8:     	ldr	x8, [x25]
10076d5ec:     	subs	x8, x8, #0x1
10076d5f0:     	str	x8, [x25]
10076d5f4:     	b.eq	0x10076d8c8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xc9c>
10076d5f8:     	ldr	q0, [sp, #0x60]
10076d5fc:     	stur	q0, [x29, #-0xa0]
10076d600:     	ldr	x25, [sp, #0x70]
10076d604:     	stur	x25, [x29, #-0x90]
10076d608:     	cbz	x25, 0x10076ce80 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x254>
10076d60c:     	ldr	x8, [x25, #0x18]
10076d610:     	cmp	x8, x24
10076d614:     	b.eq	0x10076d668 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xa3c>
10076d618:     	mov	x0, x24
10076d61c:     	mov	x1, x28
10076d620:     	bl	0x102443930 <_MAKE_TRACEBACK>
10076d624:     	str	x25, [x0, #0x10]
10076d628:     	ldr	x8, [x25]
10076d62c:     	add	x8, x8, #0x1
10076d630:     	str	x8, [x25]
10076d634:     	ldur	x8, [x29, #-0x90]
10076d638:     	cbz	x8, 0x10076d664 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xa38>
10076d63c:     	ldr	x9, [x8]
10076d640:     	subs	x9, x9, #0x1
10076d644:     	str	x9, [x8]
10076d648:     	b.ne	0x10076d664 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xa38>
10076d64c:     	ldr	x9, [x8, #0x8]
10076d650:     	ldr	x9, [x9, #0x30]
10076d654:     	mov	x25, x0
10076d658:     	mov	x0, x8
10076d65c:     	blr	x9
10076d660:     	mov	x0, x25
10076d664:     	stur	x0, [x29, #-0x90]
10076d668:     	stp	x19, x23, [sp, #0x10]
10076d66c:     	stp	x21, x20, [sp]
10076d670:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10076d674:     	add	x1, x1, #0xc2b
10076d678:     	mov	x0, x24
10076d67c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10076d680:     	ldr	x0, [x26, #0xe80]
10076d684:     	cmp	x24, x0
10076d688:     	b.ne	0x10076d6ac <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xa80>
10076d68c:     	ldr	x8, [x0]
10076d690:     	subs	x8, x8, #0x1
10076d694:     	str	x8, [x0]
10076d698:     	b.ne	0x10076d6a8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xa7c>
10076d69c:     	ldr	x8, [x0, #0x8]
10076d6a0:     	ldr	x8, [x8, #0x30]
10076d6a4:     	blr	x8
10076d6a8:     	str	xzr, [x26, #0xe80]
10076d6ac:     	ldr	x8, [x22, #0x38]
10076d6b0:     	ldr	x9, [x8, #0x8]
10076d6b4:     	ldp	x24, x9, [x9, #0x28]
10076d6b8:     	str	x9, [x8, #0x8]
10076d6bc:     	mov	w8, #-0x1               ; =-1
10076d6c0:     	str	w8, [x24, #0x40]
10076d6c4:     	ldr	x0, [x24, #0x10]
10076d6c8:     	cbz	x0, 0x10076d6e0 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xab4>
10076d6cc:     	str	xzr, [x24, #0x10]
10076d6d0:     	ldr	x8, [x0]
10076d6d4:     	subs	x8, x8, #0x1
10076d6d8:     	str	x8, [x0]
10076d6dc:     	b.eq	0x10076d894 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xc68>
10076d6e0:     	ldr	x8, [x24]
10076d6e4:     	subs	x8, x8, #0x1
10076d6e8:     	str	x8, [x24]
10076d6ec:     	b.ne	0x10076d700 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xad4>
10076d6f0:     	ldr	x8, [x24, #0x8]
10076d6f4:     	ldr	x8, [x8, #0x30]
10076d6f8:     	mov	x0, x24
10076d6fc:     	blr	x8
10076d700:     	str	xzr, [x24, #0x88]
10076d704:     	ldur	q0, [x29, #-0xa0]
10076d708:     	str	q0, [sp, #0x40]
10076d70c:     	ldur	x8, [x29, #-0x90]
10076d710:     	str	x8, [sp, #0x50]
10076d714:     	stp	xzr, xzr, [x29, #-0xa0]
10076d718:     	stur	xzr, [x29, #-0x90]
10076d71c:     	cbz	x23, 0x10076d740 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xb14>
10076d720:     	ldr	x8, [x23]
10076d724:     	subs	x8, x8, #0x1
10076d728:     	str	x8, [x23]
10076d72c:     	b.ne	0x10076d740 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xb14>
10076d730:     	ldr	x8, [x23, #0x8]
10076d734:     	ldr	x8, [x8, #0x30]
10076d738:     	mov	x0, x23
10076d73c:     	blr	x8
10076d740:     	ldr	q0, [sp, #0x40]
10076d744:     	stur	q0, [x29, #-0xa0]
10076d748:     	ldr	x8, [sp, #0x50]
10076d74c:     	stur	x8, [x29, #-0x90]
10076d750:     	ldr	x8, [x21]
10076d754:     	subs	x8, x8, #0x1
10076d758:     	str	x8, [x21]
10076d75c:     	b.eq	0x10076d840 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xc14>
10076d760:     	ldr	x8, [x20]
10076d764:     	subs	x8, x8, #0x1
10076d768:     	str	x8, [x20]
10076d76c:     	b.eq	0x10076d860 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xc34>
10076d770:     	ldr	x8, [x19]
10076d774:     	subs	x8, x8, #0x1
10076d778:     	str	x8, [x19]
10076d77c:     	b.eq	0x10076d880 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xc54>
10076d780:     	ldur	x8, [x29, #-0x90]
10076d784:     	ldp	x0, x20, [x22, #0x60]
10076d788:     	ldr	x19, [x22, #0x70]
10076d78c:     	ldur	q0, [x29, #-0xa0]
10076d790:     	str	q0, [x22, #0x60]
10076d794:     	str	x8, [x22, #0x70]
10076d798:     	cbz	x0, 0x10076d7b8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xb8c>
10076d79c:     	ldr	x8, [x0]
10076d7a0:     	subs	x8, x8, #0x1
10076d7a4:     	str	x8, [x0]
10076d7a8:     	b.ne	0x10076d7b8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xb8c>
10076d7ac:     	ldr	x8, [x0, #0x8]
10076d7b0:     	ldr	x8, [x8, #0x30]
10076d7b4:     	blr	x8
10076d7b8:     	cbz	x20, 0x10076d7dc <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xbb0>
10076d7bc:     	ldr	x8, [x20]
10076d7c0:     	subs	x8, x8, #0x1
10076d7c4:     	str	x8, [x20]
10076d7c8:     	b.ne	0x10076d7dc <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xbb0>
10076d7cc:     	ldr	x8, [x20, #0x8]
10076d7d0:     	ldr	x8, [x8, #0x30]
10076d7d4:     	mov	x0, x20
10076d7d8:     	blr	x8
10076d7dc:     	mov	x28, #0x0               ; =0
10076d7e0:     	cbz	x19, 0x10076d804 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xbd8>
10076d7e4:     	ldr	x8, [x19]
10076d7e8:     	subs	x8, x8, #0x1
10076d7ec:     	str	x8, [x19]
10076d7f0:     	b.ne	0x10076d804 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xbd8>
10076d7f4:     	ldr	x8, [x19, #0x8]
10076d7f8:     	ldr	x8, [x8, #0x30]
10076d7fc:     	mov	x0, x19
10076d800:     	blr	x8
10076d804:     	ldur	x8, [x29, #-0x60]
10076d808:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076d80c:     	ldr	x9, [x9, #0x10]
10076d810:     	ldr	x9, [x9]
10076d814:     	cmp	x9, x8
10076d818:     	b.ne	0x10076dbb8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xf8c>
10076d81c:     	mov	x0, x28
10076d820:     	ldp	x29, x30, [sp, #0x160]
10076d824:     	ldp	x20, x19, [sp, #0x150]
10076d828:     	ldp	x22, x21, [sp, #0x140]
10076d82c:     	ldp	x24, x23, [sp, #0x130]
10076d830:     	ldp	x26, x25, [sp, #0x120]
10076d834:     	ldp	x28, x27, [sp, #0x110]
10076d838:     	add	sp, sp, #0x170
10076d83c:     	ret
10076d840:     	ldr	x8, [x21, #0x8]
10076d844:     	ldr	x8, [x8, #0x30]
10076d848:     	mov	x0, x21
10076d84c:     	blr	x8
10076d850:     	ldr	x8, [x20]
10076d854:     	subs	x8, x8, #0x1
10076d858:     	str	x8, [x20]
10076d85c:     	b.ne	0x10076d770 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xb44>
10076d860:     	ldr	x8, [x20, #0x8]
10076d864:     	ldr	x8, [x8, #0x30]
10076d868:     	mov	x0, x20
10076d86c:     	blr	x8
10076d870:     	ldr	x8, [x19]
10076d874:     	subs	x8, x8, #0x1
10076d878:     	str	x8, [x19]
10076d87c:     	b.ne	0x10076d780 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xb54>
10076d880:     	ldr	x8, [x19, #0x8]
10076d884:     	ldr	x8, [x8, #0x30]
10076d888:     	mov	x0, x19
10076d88c:     	blr	x8
10076d890:     	b	0x10076d780 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xb54>
10076d894:     	ldr	x8, [x0, #0x8]
10076d898:     	ldr	x8, [x8, #0x30]
10076d89c:     	blr	x8
10076d8a0:     	ldr	x8, [x24]
10076d8a4:     	subs	x8, x8, #0x1
10076d8a8:     	str	x8, [x24]
10076d8ac:     	b.ne	0x10076d700 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xad4>
10076d8b0:     	b	0x10076d6f0 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xac4>
10076d8b4:     	ldr	x8, [x0, #0x8]
10076d8b8:     	ldr	x8, [x8, #0x30]
10076d8bc:     	blr	x8
10076d8c0:     	cbnz	x25, 0x10076d5e8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x9bc>
10076d8c4:     	b	0x10076d5f8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x9cc>
10076d8c8:     	ldr	x8, [x25, #0x8]
10076d8cc:     	ldr	x8, [x8, #0x30]
10076d8d0:     	mov	x0, x25
10076d8d4:     	blr	x8
10076d8d8:     	ldr	q0, [sp, #0x60]
10076d8dc:     	stur	q0, [x29, #-0xa0]
10076d8e0:     	ldr	x25, [sp, #0x70]
10076d8e4:     	stur	x25, [x29, #-0x90]
10076d8e8:     	cbnz	x25, 0x10076d60c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x9e0>
10076d8ec:     	b	0x10076ce80 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x254>
10076d8f0:     	mov	w8, #0x57               ; =87
10076d8f4:     	str	w8, [x24, #0x28]
10076d8f8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076d8fc:     	ldr	x2, [x8, #0xfd8]
10076d900:     	mov	x0, x22
10076d904:     	mov	x1, x25
10076d908:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10076d90c:     	cbz	x0, 0x10076d9ac <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xd80>
10076d910:     	ldr	x8, [x0]
10076d914:     	subs	x8, x8, #0x1
10076d918:     	str	x8, [x0]
10076d91c:     	b.ne	0x10076d560 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x934>
10076d920:     	ldr	x8, [x0, #0x8]
10076d924:     	ldr	x8, [x8, #0x30]
10076d928:     	blr	x8
10076d92c:     	b	0x10076d560 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x934>
10076d930:     	ldr	x0, [x22, #0x140]
10076d934:     	ldr	x8, [sp, #0x28]
10076d938:     	str	x8, [x22, #0x140]
10076d93c:     	cbz	x0, 0x10076d95c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xd30>
10076d940:     	ldr	x8, [x0]
10076d944:     	subs	x8, x8, #0x1
10076d948:     	str	x8, [x0]
10076d94c:     	b.ne	0x10076d95c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xd30>
10076d950:     	ldr	x8, [x0, #0x8]
10076d954:     	ldr	x8, [x8, #0x30]
10076d958:     	blr	x8
10076d95c:     	ldr	x0, [x22, #0x38]
10076d960:     	bl	0x100765d54 <_popFrameStack>
10076d964:     	ldr	x8, [x27]
10076d968:     	subs	x8, x8, #0x1
10076d96c:     	str	x8, [x27]
10076d970:     	b.eq	0x10076d9d4 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xda8>
10076d974:     	ldr	x0, [sp, #0x38]
10076d978:     	ldr	x8, [x0]
10076d97c:     	subs	x8, x8, #0x1
10076d980:     	str	x8, [x0]
10076d984:     	b.eq	0x10076d9f8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xdcc>
10076d988:     	ldr	x8, [x25]
10076d98c:     	subs	x8, x8, #0x1
10076d990:     	str	x8, [x25]
10076d994:     	b.eq	0x10076da14 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xde8>
10076d998:     	ldr	x8, [x28]
10076d99c:     	add	x8, x8, #0x1
10076d9a0:     	str	x8, [x28]
10076d9a4:     	cbnz	x23, 0x10076da34 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xe08>
10076d9a8:     	b	0x10076da54 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xe28>
10076d9ac:     	ldr	q0, [x22, #0x60]
10076d9b0:     	stur	q0, [x29, #-0xa0]
10076d9b4:     	ldr	x8, [x22, #0x70]
10076d9b8:     	stur	x8, [x29, #-0x90]
10076d9bc:     	stp	xzr, xzr, [x22, #0x68]
10076d9c0:     	str	xzr, [x22, #0x60]
10076d9c4:     	add	x0, sp, #0x80
10076d9c8:     	bl	0x100769728 <_RELEASE_ERROR_OCCURRED_STATE>
10076d9cc:     	mov	w28, #0x57              ; =87
10076d9d0:     	b	0x10076d570 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x944>
10076d9d4:     	ldr	x8, [x27, #0x8]
10076d9d8:     	ldr	x8, [x8, #0x30]
10076d9dc:     	mov	x0, x27
10076d9e0:     	blr	x8
10076d9e4:     	ldr	x0, [sp, #0x38]
10076d9e8:     	ldr	x8, [x0]
10076d9ec:     	subs	x8, x8, #0x1
10076d9f0:     	str	x8, [x0]
10076d9f4:     	b.ne	0x10076d988 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xd5c>
10076d9f8:     	ldr	x8, [x0, #0x8]
10076d9fc:     	ldr	x8, [x8, #0x30]
10076da00:     	blr	x8
10076da04:     	ldr	x8, [x25]
10076da08:     	subs	x8, x8, #0x1
10076da0c:     	str	x8, [x25]
10076da10:     	b.ne	0x10076d998 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xd6c>
10076da14:     	ldr	x8, [x25, #0x8]
10076da18:     	ldr	x8, [x8, #0x30]
10076da1c:     	mov	x0, x25
10076da20:     	blr	x8
10076da24:     	ldr	x8, [x28]
10076da28:     	add	x8, x8, #0x1
10076da2c:     	str	x8, [x28]
10076da30:     	cbz	x23, 0x10076da54 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xe28>
10076da34:     	ldr	x8, [x23]
10076da38:     	subs	x8, x8, #0x1
10076da3c:     	str	x8, [x23]
10076da40:     	b.ne	0x10076da54 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xe28>
10076da44:     	ldr	x8, [x23, #0x8]
10076da48:     	ldr	x8, [x8, #0x30]
10076da4c:     	mov	x0, x23
10076da50:     	blr	x8
10076da54:     	ldr	x8, [x21]
10076da58:     	subs	x8, x8, #0x1
10076da5c:     	str	x8, [x21]
10076da60:     	b.ne	0x10076da74 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xe48>
10076da64:     	ldr	x8, [x21, #0x8]
10076da68:     	ldr	x8, [x8, #0x30]
10076da6c:     	mov	x0, x21
10076da70:     	blr	x8
10076da74:     	ldr	x8, [x20]
10076da78:     	subs	x8, x8, #0x1
10076da7c:     	str	x8, [x20]
10076da80:     	b.ne	0x10076d7e4 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xbb8>
10076da84:     	ldr	x8, [x20, #0x8]
10076da88:     	ldr	x8, [x8, #0x30]
10076da8c:     	mov	x0, x20
10076da90:     	blr	x8
10076da94:     	b	0x10076d7e4 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xbb8>
10076da98:     	csetm	w26, ne
10076da9c:     	ldr	x8, [x25]
10076daa0:     	subs	x8, x8, #0x1
10076daa4:     	str	x8, [x25]
10076daa8:     	b.ne	0x10076d490 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x864>
10076daac:     	b	0x10076d480 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x854>
10076dab0:     	ldr	q0, [x22, #0x60]
10076dab4:     	stur	q0, [x29, #-0xa0]
10076dab8:     	ldr	x8, [x22, #0x70]
10076dabc:     	stur	x8, [x29, #-0x90]
10076dac0:     	stp	xzr, xzr, [x22, #0x68]
10076dac4:     	str	xzr, [x22, #0x60]
10076dac8:     	ldr	x0, [sp, #0x28]
10076dacc:     	ldr	x8, [x0]
10076dad0:     	subs	x8, x8, #0x1
10076dad4:     	str	x8, [x0]
10076dad8:     	b.ne	0x10076dae8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0xebc>
10076dadc:     	ldr	x8, [x0, #0x8]
10076dae0:     	ldr	x8, [x8, #0x30]
10076dae4:     	blr	x8
10076dae8:     	mov	w1, #0x5a               ; =90
10076daec:     	b	0x10076d1bc <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x590>
10076daf0:     	ldr	x8, [x26, #0x8]
10076daf4:     	ldr	x8, [x8, #0x30]
10076daf8:     	mov	x0, x26
10076dafc:     	mov	x26, x9
10076db00:     	blr	x8
10076db04:     	mov	x9, x26
10076db08:     	ldr	x8, [x28]
10076db0c:     	subs	x8, x8, #0x1
10076db10:     	str	x8, [x28]
10076db14:     	b.ne	0x10076d088 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x45c>
10076db18:     	ldr	x8, [x28, #0x8]
10076db1c:     	ldr	x8, [x8, #0x30]
10076db20:     	mov	x0, x28
10076db24:     	mov	x26, x9
10076db28:     	blr	x8
10076db2c:     	mov	x9, x26
10076db30:     	cbnz	x26, 0x10076d08c <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x460>
10076db34:     	ldr	q0, [x22, #0x60]
10076db38:     	stur	q0, [x29, #-0xa0]
10076db3c:     	ldr	x8, [x22, #0x70]
10076db40:     	stur	x8, [x29, #-0x90]
10076db44:     	stp	xzr, xzr, [x22, #0x68]
10076db48:     	str	xzr, [x22, #0x60]
10076db4c:     	mov	w1, #0x5a               ; =90
10076db50:     	b	0x10076d1bc <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x590>
10076db54:     	ldr	q0, [x22, #0x60]
10076db58:     	stur	q0, [x29, #-0xa0]
10076db5c:     	ldr	x8, [x22, #0x70]
10076db60:     	stur	x8, [x29, #-0x90]
10076db64:     	stp	xzr, xzr, [x22, #0x68]
10076db68:     	str	xzr, [x22, #0x60]
10076db6c:     	mov	w1, #0x5b               ; =91
10076db70:     	b	0x10076d1bc <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x590>
10076db74:     	ldr	q0, [x22, #0x60]
10076db78:     	stur	q0, [x29, #-0xa0]
10076db7c:     	ldr	x8, [x22, #0x70]
10076db80:     	stur	x8, [x29, #-0x90]
10076db84:     	stp	xzr, xzr, [x22, #0x68]
10076db88:     	str	xzr, [x22, #0x60]
10076db8c:     	mov	w1, #0x5c               ; =92
10076db90:     	b	0x10076d1bc <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x590>
10076db94:     	mov	w28, #0x57              ; =87
10076db98:     	ldur	x8, [x29, #-0x90]
10076db9c:     	cbnz	x8, 0x10076d4e8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x8bc>
10076dba0:     	b	0x10076d4fc <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x8d0>
10076dba4:     	mov	w28, #0x57              ; =87
10076dba8:     	adrp	x26, 0x102600000 <__MergedGlobals.136+0xa38>
10076dbac:     	ldur	x8, [x29, #-0x90]
10076dbb0:     	cbnz	x8, 0x10076d4e8 <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x8bc>
10076dbb4:     	b	0x10076d4fc <_impl_backend$services$canvas_mcp_broker$$$function__8_disable+0x8d0>
10076dbb8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

000000010076dbbc <_impl_backend$services$canvas_mcp_broker$$$function__9_poll>:
10076dbbc:     	stp	x28, x27, [sp, #-0x60]!
10076dbc0:     	stp	x26, x25, [sp, #0x10]
10076dbc4:     	stp	x24, x23, [sp, #0x20]
10076dbc8:     	stp	x22, x21, [sp, #0x30]
10076dbcc:     	stp	x20, x19, [sp, #0x40]
10076dbd0:     	stp	x29, x30, [sp, #0x50]
10076dbd4:     	add	x29, sp, #0x50
10076dbd8:     	sub	sp, sp, #0x1b0
10076dbdc:     	mov	x24, x0
10076dbe0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076dbe4:     	ldr	x8, [x8, #0x10]
10076dbe8:     	ldr	x8, [x8]
10076dbec:     	stur	x8, [x29, #-0x60]
10076dbf0:     	ldp	x23, x27, [x2]
10076dbf4:     	ldp	x21, x28, [x2, #0x10]
10076dbf8:     	ldr	x19, [x2, #0x20]
10076dbfc:     	stp	xzr, xzr, [x29, #-0xc0]
10076dc00:     	stur	xzr, [x29, #-0xb0]
10076dc04:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076dc08:     	ldr	x26, [x8, #0xe88]
10076dc0c:     	cbz	x26, 0x10076dc4c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x90>
10076dc10:     	ldr	x8, [x26]
10076dc14:     	cmp	x8, #0x2
10076dc18:     	b.lt	0x10076dc28 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x6c>
10076dc1c:     	sub	x8, x8, #0x1
10076dc20:     	str	x8, [x26]
10076dc24:     	b	0x10076dc4c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x90>
10076dc28:     	ldr	x9, [x26, #0x10]
10076dc2c:     	cbz	x9, 0x10076dc74 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xb8>
10076dc30:     	subs	x8, x8, #0x1
10076dc34:     	str	x8, [x26]
10076dc38:     	b.ne	0x10076dc4c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x90>
10076dc3c:     	ldr	x8, [x26, #0x8]
10076dc40:     	ldr	x8, [x8, #0x30]
10076dc44:     	mov	x0, x26
10076dc48:     	blr	x8
10076dc4c:     	adrp	x20, 0x102600000 <__MergedGlobals.136+0xa38>
10076dc50:     	add	x20, x20, #0xdf8
10076dc54:     	ldr	x1, [x20]
10076dc58:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10076dc5c:     	ldr	x2, [x8, #0xa30]
10076dc60:     	mov	x0, x24
10076dc64:     	mov	w3, #0x48               ; =72
10076dc68:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10076dc6c:     	mov	x26, x0
10076dc70:     	str	x0, [x20, #0x90]
10076dc74:     	str	x21, [sp, #0x88]
10076dc78:     	ldr	x9, [x24, #0x38]
10076dc7c:     	add	x10, x26, #0x58
10076dc80:     	ldr	x8, [x9, #0x8]
10076dc84:     	str	x8, [x26, #0x88]
10076dc88:     	str	x10, [x9, #0x8]
10076dc8c:     	cbz	x8, 0x10076dcd8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x11c>
10076dc90:     	ldrb	w9, [x8, #0x45]
10076dc94:     	cmp	w9, #0x1
10076dc98:     	b.eq	0x10076dcb8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xfc>
10076dc9c:     	ldr	x9, [x8, #0x38]
10076dca0:     	ldr	x10, [x8, #0x20]
10076dca4:     	ldrsw	x11, [x10, #0xa8]
10076dca8:     	add	x10, x10, x11, lsl #1
10076dcac:     	add	x10, x10, #0xb8
10076dcb0:     	cmp	x9, x10
10076dcb4:     	b.lo	0x10076dcd8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x11c>
10076dcb8:     	ldr	x9, [x26, #0x80]
10076dcbc:     	cbz	x9, 0x10076dcd8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x11c>
10076dcc0:     	ldr	x8, [x8, #0x28]
10076dcc4:     	str	x8, [x9, #0x10]
10076dcc8:     	cbz	x8, 0x10076dcd8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x11c>
10076dccc:     	ldr	x9, [x8]
10076dcd0:     	add	x9, x9, #0x1
10076dcd4:     	str	x9, [x8]
10076dcd8:     	str	wzr, [x26, #0x40]
10076dcdc:     	ldr	x8, [x26]
10076dce0:     	add	x8, x8, #0x1
10076dce4:     	str	x8, [x26]
10076dce8:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
10076dcec:     	ldr	x2, [x25, #0xf60]
10076dcf0:     	mov	x0, x24
10076dcf4:     	mov	x1, x23
10076dcf8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076dcfc:     	str	x27, [sp, #0x90]
10076dd00:     	cbz	x0, 0x10076de28 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x26c>
10076dd04:     	mov	x8, x0
10076dd08:     	adrp	x22, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10076dd0c:     	add	x22, x22, #0xf78
10076dd10:     	ldr	x2, [x22, #0xb0]
10076dd14:     	mov	x0, x24
10076dd18:     	str	x8, [sp, #0x80]
10076dd1c:     	mov	x1, x8
10076dd20:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10076dd24:     	cbz	x0, 0x10076dea4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x2e8>
10076dd28:     	mov	x20, x0
10076dd2c:     	mov	w8, #0x60               ; =96
10076dd30:     	str	w8, [x26, #0x28]
10076dd34:     	mov	x0, x24
10076dd38:     	mov	x1, x20
10076dd3c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10076dd40:     	ldr	x8, [x20]
10076dd44:     	subs	x8, x8, #0x1
10076dd48:     	str	x8, [x20]
10076dd4c:     	str	x0, [sp, #0x78]
10076dd50:     	b.eq	0x10076de8c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x2d0>
10076dd54:     	cbz	x0, 0x10076dea4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x2e8>
10076dd58:     	ldr	x2, [x22, #0xb8]
10076dd5c:     	mov	x0, x24
10076dd60:     	ldr	x1, [sp, #0x80]
10076dd64:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10076dd68:     	str	x0, [sp, #0x68]
10076dd6c:     	cbz	x0, 0x10076e37c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x7c0>
10076dd70:     	mov	w8, #0x61               ; =97
10076dd74:     	str	w8, [x26, #0x28]
10076dd78:     	ldr	x8, [sp, #0x88]
10076dd7c:     	stp	x27, x8, [x29, #-0x80]
10076dd80:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076dd84:     	ldr	x2, [x8, #0xc8]
10076dd88:     	sub	x3, x29, #0x80
10076dd8c:     	mov	x0, x24
10076dd90:     	mov	x1, x23
10076dd94:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10076dd98:     	str	x0, [sp, #0x98]
10076dd9c:     	cbz	x0, 0x10076e390 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x7d4>
10076dda0:     	mov	x1, x0
10076dda4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076dda8:     	ldr	x2, [x8, #0x80]
10076ddac:     	mov	x0, x24
10076ddb0:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
10076ddb4:     	mov	x20, x0
10076ddb8:     	cbz	x0, 0x10076de00 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x244>
10076ddbc:     	mov	x0, x28
10076ddc0:     	mov	x1, x20
10076ddc4:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
10076ddc8:     	mov	x21, x0
10076ddcc:     	ldr	x8, [x20]
10076ddd0:     	subs	x8, x8, #0x1
10076ddd4:     	str	x8, [x20]
10076ddd8:     	b.ne	0x10076ddec <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x230>
10076dddc:     	ldr	x8, [x20, #0x8]
10076dde0:     	ldr	x8, [x8, #0x30]
10076dde4:     	mov	x0, x20
10076dde8:     	blr	x8
10076ddec:     	cmp	w21, #0x1
10076ddf0:     	b.eq	0x10076e560 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x9a4>
10076ddf4:     	cmn	w21, #0x1
10076ddf8:     	b.ne	0x10076e5ec <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xa30>
10076ddfc:     	mov	x20, #0x0               ; =0
10076de00:     	mov	x21, #0x0               ; =0
10076de04:     	mov	x27, #0x0               ; =0
10076de08:     	ldr	q0, [x24, #0x60]
10076de0c:     	stur	q0, [x29, #-0xc0]
10076de10:     	ldr	x8, [x24, #0x70]
10076de14:     	stur	x8, [x29, #-0xb0]
10076de18:     	stp	xzr, xzr, [x24, #0x68]
10076de1c:     	str	xzr, [x24, #0x60]
10076de20:     	mov	w22, #0x62              ; =98
10076de24:     	b	0x10076e3b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x7fc>
10076de28:     	str	xzr, [sp, #0x98]
10076de2c:     	mov	x27, #0x0               ; =0
10076de30:     	mov	x21, #0x0               ; =0
10076de34:     	mov	x20, #0x0               ; =0
10076de38:     	ldr	q0, [x24, #0x60]
10076de3c:     	stur	q0, [x29, #-0xc0]
10076de40:     	ldr	x8, [x24, #0x70]
10076de44:     	stur	x8, [x29, #-0xb0]
10076de48:     	stp	xzr, xzr, [x24, #0x68]
10076de4c:     	str	xzr, [x24, #0x60]
10076de50:     	str	x8, [sp, #0xd0]
10076de54:     	ldur	q0, [x29, #-0xc0]
10076de58:     	str	q0, [sp, #0xc0]
10076de5c:     	mov	w22, #0x60              ; =96
10076de60:     	ldr	q0, [sp, #0xc0]
10076de64:     	stur	q0, [x29, #-0xc0]
10076de68:     	mov	x25, x8
10076de6c:     	stur	x8, [x29, #-0xb0]
10076de70:     	cbnz	x8, 0x10076dfa8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x3ec>
10076de74:     	mov	x0, x26
10076de78:     	mov	x1, x22
10076de7c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10076de80:     	ldur	x8, [x29, #-0xb0]
10076de84:     	cbnz	x8, 0x10076dfd8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x41c>
10076de88:     	b	0x10076e000 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x444>
10076de8c:     	ldr	x8, [x20, #0x8]
10076de90:     	ldr	x8, [x8, #0x30]
10076de94:     	mov	x0, x20
10076de98:     	blr	x8
10076de9c:     	ldr	x0, [sp, #0x78]
10076dea0:     	cbnz	x0, 0x10076dd58 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x19c>
10076dea4:     	mov	x8, x24
10076dea8:     	ldr	x9, [x8, #0x60]!
10076deac:     	stur	x9, [x29, #-0xc0]
10076deb0:     	ldr	x11, [sp, #0x80]
10076deb4:     	str	xzr, [sp, #0x98]
10076deb8:     	mov	x27, #0x0               ; =0
10076debc:     	mov	x21, #0x0               ; =0
10076dec0:     	mov	x20, #0x0               ; =0
10076dec4:     	mov	x25, #0x0               ; =0
10076dec8:     	ldp	x9, x10, [x24, #0x68]
10076decc:     	stp	x9, x10, [x29, #-0xb8]
10076ded0:     	stp	xzr, xzr, [x8, #0x8]
10076ded4:     	str	xzr, [x8]
10076ded8:     	mov	w22, #0x60              ; =96
10076dedc:     	ldur	q0, [x29, #-0xc0]
10076dee0:     	str	q0, [sp, #0xc0]
10076dee4:     	ldur	x8, [x29, #-0xb0]
10076dee8:     	str	x8, [sp, #0xd0]
10076deec:     	stp	xzr, xzr, [x29, #-0xb8]
10076def0:     	stur	xzr, [x29, #-0xc0]
10076def4:     	ldr	x8, [x11]
10076def8:     	subs	x8, x8, #0x1
10076defc:     	str	x8, [x11]
10076df00:     	b.ne	0x10076df6c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x3b0>
10076df04:     	ldr	x8, [x11, #0x8]
10076df08:     	ldr	x8, [x8, #0x30]
10076df0c:     	str	w22, [sp, #0x70]
10076df10:     	mov	x22, x24
10076df14:     	mov	x24, x26
10076df18:     	mov	x26, x28
10076df1c:     	mov	x28, x19
10076df20:     	mov	x19, x21
10076df24:     	mov	x21, x20
10076df28:     	mov	x20, x27
10076df2c:     	mov	x27, x23
10076df30:     	mov	x23, x25
10076df34:     	mov	x25, x0
10076df38:     	mov	x0, x11
10076df3c:     	blr	x8
10076df40:     	mov	x0, x25
10076df44:     	mov	x25, x23
10076df48:     	mov	x23, x27
10076df4c:     	mov	x27, x20
10076df50:     	mov	x20, x21
10076df54:     	mov	x21, x19
10076df58:     	mov	x19, x28
10076df5c:     	mov	x28, x26
10076df60:     	mov	x26, x24
10076df64:     	mov	x24, x22
10076df68:     	ldr	w22, [sp, #0x70]
10076df6c:     	cbz	x0, 0x10076df80 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x3c4>
10076df70:     	ldr	x8, [x0]
10076df74:     	subs	x8, x8, #0x1
10076df78:     	str	x8, [x0]
10076df7c:     	b.eq	0x10076e340 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x784>
10076df80:     	cbz	x25, 0x10076df94 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x3d8>
10076df84:     	ldr	x8, [x25]
10076df88:     	subs	x8, x8, #0x1
10076df8c:     	str	x8, [x25]
10076df90:     	b.eq	0x10076e354 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x798>
10076df94:     	ldr	q0, [sp, #0xc0]
10076df98:     	stur	q0, [x29, #-0xc0]
10076df9c:     	ldr	x25, [sp, #0xd0]
10076dfa0:     	stur	x25, [x29, #-0xb0]
10076dfa4:     	cbz	x25, 0x10076de74 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x2b8>
10076dfa8:     	ldr	x8, [x25, #0x18]
10076dfac:     	cmp	x8, x26
10076dfb0:     	b.eq	0x10076e004 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x448>
10076dfb4:     	mov	x0, x26
10076dfb8:     	mov	x1, x22
10076dfbc:     	bl	0x102443930 <_MAKE_TRACEBACK>
10076dfc0:     	str	x25, [x0, #0x10]
10076dfc4:     	ldr	x8, [x25]
10076dfc8:     	add	x8, x8, #0x1
10076dfcc:     	str	x8, [x25]
10076dfd0:     	ldur	x8, [x29, #-0xb0]
10076dfd4:     	cbz	x8, 0x10076e000 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x444>
10076dfd8:     	ldr	x9, [x8]
10076dfdc:     	subs	x9, x9, #0x1
10076dfe0:     	str	x9, [x8]
10076dfe4:     	b.ne	0x10076e000 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x444>
10076dfe8:     	ldr	x9, [x8, #0x8]
10076dfec:     	ldr	x9, [x9, #0x30]
10076dff0:     	mov	x22, x0
10076dff4:     	mov	x0, x8
10076dff8:     	blr	x9
10076dffc:     	mov	x0, x22
10076e000:     	stur	x0, [x29, #-0xb0]
10076e004:     	stp	x21, x20, [sp, #0x38]
10076e008:     	ldp	x8, x9, [sp, #0x90]
10076e00c:     	stp	x9, x27, [sp, #0x28]
10076e010:     	stp	x28, x19, [sp, #0x18]
10076e014:     	ldr	x25, [sp, #0x88]
10076e018:     	stp	x8, x25, [sp, #0x8]
10076e01c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10076e020:     	add	x1, x1, #0xba9
10076e024:     	str	x23, [sp]
10076e028:     	mov	x0, x26
10076e02c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10076e030:     	adrp	x22, 0x102600000 <__MergedGlobals.136+0xa38>
10076e034:     	ldr	x0, [x22, #0xe88]
10076e038:     	cmp	x26, x0
10076e03c:     	b.ne	0x10076e060 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x4a4>
10076e040:     	ldr	x8, [x0]
10076e044:     	subs	x8, x8, #0x1
10076e048:     	str	x8, [x0]
10076e04c:     	b.ne	0x10076e05c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x4a0>
10076e050:     	ldr	x8, [x0, #0x8]
10076e054:     	ldr	x8, [x8, #0x30]
10076e058:     	blr	x8
10076e05c:     	str	xzr, [x22, #0xe88]
10076e060:     	ldr	x8, [x24, #0x38]
10076e064:     	ldr	x9, [x8, #0x8]
10076e068:     	ldp	x22, x9, [x9, #0x28]
10076e06c:     	str	x9, [x8, #0x8]
10076e070:     	mov	w8, #-0x1               ; =-1
10076e074:     	str	w8, [x22, #0x40]
10076e078:     	ldr	x0, [x22, #0x10]
10076e07c:     	cbz	x0, 0x10076e094 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x4d8>
10076e080:     	str	xzr, [x22, #0x10]
10076e084:     	ldr	x8, [x0]
10076e088:     	subs	x8, x8, #0x1
10076e08c:     	str	x8, [x0]
10076e090:     	b.eq	0x10076e31c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x760>
10076e094:     	ldr	x8, [x22]
10076e098:     	subs	x8, x8, #0x1
10076e09c:     	str	x8, [x22]
10076e0a0:     	ldr	x26, [sp, #0x98]
10076e0a4:     	b.ne	0x10076e0b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x4fc>
10076e0a8:     	ldr	x8, [x22, #0x8]
10076e0ac:     	ldr	x8, [x8, #0x30]
10076e0b0:     	mov	x0, x22
10076e0b4:     	blr	x8
10076e0b8:     	str	xzr, [x22, #0x88]
10076e0bc:     	ldur	q0, [x29, #-0xc0]
10076e0c0:     	str	q0, [sp, #0xa0]
10076e0c4:     	ldur	x8, [x29, #-0xb0]
10076e0c8:     	str	x8, [sp, #0xb0]
10076e0cc:     	stp	xzr, xzr, [x29, #-0xc0]
10076e0d0:     	stur	xzr, [x29, #-0xb0]
10076e0d4:     	cbz	x26, 0x10076e0f8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x53c>
10076e0d8:     	ldr	x8, [x26]
10076e0dc:     	subs	x8, x8, #0x1
10076e0e0:     	str	x8, [x26]
10076e0e4:     	b.ne	0x10076e0f8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x53c>
10076e0e8:     	ldr	x8, [x26, #0x8]
10076e0ec:     	ldr	x8, [x8, #0x30]
10076e0f0:     	mov	x0, x26
10076e0f4:     	blr	x8
10076e0f8:     	cbz	x27, 0x10076e11c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x560>
10076e0fc:     	ldr	x8, [x27]
10076e100:     	subs	x8, x8, #0x1
10076e104:     	str	x8, [x27]
10076e108:     	b.ne	0x10076e11c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x560>
10076e10c:     	ldr	x8, [x27, #0x8]
10076e110:     	ldr	x8, [x8, #0x30]
10076e114:     	mov	x0, x27
10076e118:     	blr	x8
10076e11c:     	cbz	x21, 0x10076e140 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x584>
10076e120:     	ldr	x8, [x21]
10076e124:     	subs	x8, x8, #0x1
10076e128:     	str	x8, [x21]
10076e12c:     	b.ne	0x10076e140 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x584>
10076e130:     	ldr	x8, [x21, #0x8]
10076e134:     	ldr	x8, [x8, #0x30]
10076e138:     	mov	x0, x21
10076e13c:     	blr	x8
10076e140:     	ldr	x21, [sp, #0x90]
10076e144:     	cbz	x20, 0x10076e168 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x5ac>
10076e148:     	ldr	x8, [x20]
10076e14c:     	subs	x8, x8, #0x1
10076e150:     	str	x8, [x20]
10076e154:     	b.ne	0x10076e168 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x5ac>
10076e158:     	ldr	x8, [x20, #0x8]
10076e15c:     	ldr	x8, [x8, #0x30]
10076e160:     	mov	x0, x20
10076e164:     	blr	x8
10076e168:     	ldr	q0, [sp, #0xa0]
10076e16c:     	stur	q0, [x29, #-0xc0]
10076e170:     	ldr	x8, [sp, #0xb0]
10076e174:     	stur	x8, [x29, #-0xb0]
10076e178:     	ldr	x8, [x23]
10076e17c:     	subs	x8, x8, #0x1
10076e180:     	str	x8, [x23]
10076e184:     	b.eq	0x10076e288 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x6cc>
10076e188:     	ldr	x8, [x21]
10076e18c:     	subs	x8, x8, #0x1
10076e190:     	str	x8, [x21]
10076e194:     	b.eq	0x10076e2a8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x6ec>
10076e198:     	ldr	x8, [x25]
10076e19c:     	subs	x8, x8, #0x1
10076e1a0:     	str	x8, [x25]
10076e1a4:     	b.eq	0x10076e2c8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x70c>
10076e1a8:     	ldr	x8, [x28]
10076e1ac:     	subs	x8, x8, #0x1
10076e1b0:     	str	x8, [x28]
10076e1b4:     	b.eq	0x10076e2e8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x72c>
10076e1b8:     	ldr	x8, [x19]
10076e1bc:     	subs	x8, x8, #0x1
10076e1c0:     	str	x8, [x19]
10076e1c4:     	b.eq	0x10076e308 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x74c>
10076e1c8:     	ldur	x8, [x29, #-0xb0]
10076e1cc:     	ldp	x0, x20, [x24, #0x60]
10076e1d0:     	ldr	x19, [x24, #0x70]
10076e1d4:     	ldur	q0, [x29, #-0xc0]
10076e1d8:     	str	q0, [x24, #0x60]
10076e1dc:     	str	x8, [x24, #0x70]
10076e1e0:     	cbz	x0, 0x10076e200 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x644>
10076e1e4:     	ldr	x8, [x0]
10076e1e8:     	subs	x8, x8, #0x1
10076e1ec:     	str	x8, [x0]
10076e1f0:     	b.ne	0x10076e200 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x644>
10076e1f4:     	ldr	x8, [x0, #0x8]
10076e1f8:     	ldr	x8, [x8, #0x30]
10076e1fc:     	blr	x8
10076e200:     	cbz	x20, 0x10076e224 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x668>
10076e204:     	ldr	x8, [x20]
10076e208:     	subs	x8, x8, #0x1
10076e20c:     	str	x8, [x20]
10076e210:     	b.ne	0x10076e224 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x668>
10076e214:     	ldr	x8, [x20, #0x8]
10076e218:     	ldr	x8, [x8, #0x30]
10076e21c:     	mov	x0, x20
10076e220:     	blr	x8
10076e224:     	mov	x22, #0x0               ; =0
10076e228:     	cbz	x19, 0x10076e24c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x690>
10076e22c:     	ldr	x8, [x19]
10076e230:     	subs	x8, x8, #0x1
10076e234:     	str	x8, [x19]
10076e238:     	b.ne	0x10076e24c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x690>
10076e23c:     	ldr	x8, [x19, #0x8]
10076e240:     	ldr	x8, [x8, #0x30]
10076e244:     	mov	x0, x19
10076e248:     	blr	x8
10076e24c:     	ldur	x8, [x29, #-0x60]
10076e250:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076e254:     	ldr	x9, [x9, #0x10]
10076e258:     	ldr	x9, [x9]
10076e25c:     	cmp	x9, x8
10076e260:     	b.ne	0x10076f5dc <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1a20>
10076e264:     	mov	x0, x22
10076e268:     	add	sp, sp, #0x1b0
10076e26c:     	ldp	x29, x30, [sp, #0x50]
10076e270:     	ldp	x20, x19, [sp, #0x40]
10076e274:     	ldp	x22, x21, [sp, #0x30]
10076e278:     	ldp	x24, x23, [sp, #0x20]
10076e27c:     	ldp	x26, x25, [sp, #0x10]
10076e280:     	ldp	x28, x27, [sp], #0x60
10076e284:     	ret
10076e288:     	ldr	x8, [x23, #0x8]
10076e28c:     	ldr	x8, [x8, #0x30]
10076e290:     	mov	x0, x23
10076e294:     	blr	x8
10076e298:     	ldr	x8, [x21]
10076e29c:     	subs	x8, x8, #0x1
10076e2a0:     	str	x8, [x21]
10076e2a4:     	b.ne	0x10076e198 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x5dc>
10076e2a8:     	ldr	x8, [x21, #0x8]
10076e2ac:     	ldr	x8, [x8, #0x30]
10076e2b0:     	mov	x0, x21
10076e2b4:     	blr	x8
10076e2b8:     	ldr	x8, [x25]
10076e2bc:     	subs	x8, x8, #0x1
10076e2c0:     	str	x8, [x25]
10076e2c4:     	b.ne	0x10076e1a8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x5ec>
10076e2c8:     	ldr	x8, [x25, #0x8]
10076e2cc:     	ldr	x8, [x8, #0x30]
10076e2d0:     	mov	x0, x25
10076e2d4:     	blr	x8
10076e2d8:     	ldr	x8, [x28]
10076e2dc:     	subs	x8, x8, #0x1
10076e2e0:     	str	x8, [x28]
10076e2e4:     	b.ne	0x10076e1b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x5fc>
10076e2e8:     	ldr	x8, [x28, #0x8]
10076e2ec:     	ldr	x8, [x8, #0x30]
10076e2f0:     	mov	x0, x28
10076e2f4:     	blr	x8
10076e2f8:     	ldr	x8, [x19]
10076e2fc:     	subs	x8, x8, #0x1
10076e300:     	str	x8, [x19]
10076e304:     	b.ne	0x10076e1c8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x60c>
10076e308:     	ldr	x8, [x19, #0x8]
10076e30c:     	ldr	x8, [x8, #0x30]
10076e310:     	mov	x0, x19
10076e314:     	blr	x8
10076e318:     	b	0x10076e1c8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x60c>
10076e31c:     	ldr	x8, [x0, #0x8]
10076e320:     	ldr	x8, [x8, #0x30]
10076e324:     	blr	x8
10076e328:     	ldr	x8, [x22]
10076e32c:     	subs	x8, x8, #0x1
10076e330:     	str	x8, [x22]
10076e334:     	ldr	x26, [sp, #0x98]
10076e338:     	b.ne	0x10076e0b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x4fc>
10076e33c:     	b	0x10076e0a8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x4ec>
10076e340:     	ldr	x8, [x0, #0x8]
10076e344:     	ldr	x8, [x8, #0x30]
10076e348:     	blr	x8
10076e34c:     	cbnz	x25, 0x10076df84 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x3c8>
10076e350:     	b	0x10076df94 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x3d8>
10076e354:     	ldr	x8, [x25, #0x8]
10076e358:     	ldr	x8, [x8, #0x30]
10076e35c:     	mov	x0, x25
10076e360:     	blr	x8
10076e364:     	ldr	q0, [sp, #0xc0]
10076e368:     	stur	q0, [x29, #-0xc0]
10076e36c:     	ldr	x25, [sp, #0xd0]
10076e370:     	stur	x25, [x29, #-0xb0]
10076e374:     	cbnz	x25, 0x10076dfa8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x3ec>
10076e378:     	b	0x10076de74 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x2b8>
10076e37c:     	mov	x8, x24
10076e380:     	ldr	x9, [x8, #0x60]!
10076e384:     	stur	x9, [x29, #-0xc0]
10076e388:     	ldr	x0, [sp, #0x78]
10076e38c:     	b	0x10076deb0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x2f4>
10076e390:     	mov	x20, #0x0               ; =0
10076e394:     	mov	x21, #0x0               ; =0
10076e398:     	mov	x27, #0x0               ; =0
10076e39c:     	ldr	q0, [x24, #0x60]
10076e3a0:     	stur	q0, [x29, #-0xc0]
10076e3a4:     	ldr	x8, [x24, #0x70]
10076e3a8:     	stur	x8, [x29, #-0xb0]
10076e3ac:     	stp	xzr, xzr, [x24, #0x68]
10076e3b0:     	str	xzr, [x24, #0x60]
10076e3b4:     	mov	w22, #0x61              ; =97
10076e3b8:     	ldur	q0, [x29, #-0xc0]
10076e3bc:     	str	q0, [sp, #0x100]
10076e3c0:     	ldur	x8, [x29, #-0xb0]
10076e3c4:     	str	x8, [sp, #0x110]
10076e3c8:     	stp	xzr, xzr, [x29, #-0xb8]
10076e3cc:     	stur	xzr, [x29, #-0xc0]
10076e3d0:     	ldr	x9, [x24, #0x140]
10076e3d4:     	cbz	x9, 0x10076e3e4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x828>
10076e3d8:     	ldr	x8, [x9]
10076e3dc:     	add	x8, x8, #0x1
10076e3e0:     	str	x8, [x9]
10076e3e4:     	str	x9, [sp, #0x60]
10076e3e8:     	ldr	x25, [sp, #0x110]
10076e3ec:     	mov	x0, x26
10076e3f0:     	mov	x1, x22
10076e3f4:     	bl	0x102443930 <_MAKE_TRACEBACK>
10076e3f8:     	cbz	x25, 0x10076e40c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x850>
10076e3fc:     	str	x25, [x0, #0x10]
10076e400:     	ldr	x8, [x25]
10076e404:     	add	x8, x8, #0x1
10076e408:     	str	x8, [x25]
10076e40c:     	ldr	x8, [sp, #0x110]
10076e410:     	ldr	x25, [sp, #0x68]
10076e414:     	cbz	x8, 0x10076e440 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x884>
10076e418:     	ldr	x9, [x8]
10076e41c:     	subs	x9, x9, #0x1
10076e420:     	str	x9, [x8]
10076e424:     	b.ne	0x10076e440 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x884>
10076e428:     	ldr	x9, [x8, #0x8]
10076e42c:     	ldr	x9, [x9, #0x30]
10076e430:     	mov	x22, x0
10076e434:     	mov	x0, x8
10076e438:     	blr	x9
10076e43c:     	mov	x0, x22
10076e440:     	str	x0, [sp, #0x110]
10076e444:     	add	x1, sp, #0x100
10076e448:     	mov	x0, x24
10076e44c:     	bl	0x1007694c4 <_PUBLISH_CURRENT_EXCEPTION>
10076e450:     	ldr	x8, [x24, #0x140]
10076e454:     	ldr	x1, [x8, #0x8]
10076e458:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076e45c:     	ldr	x8, [x8, #0xc0]
10076e460:     	ldr	x2, [x8]
10076e464:     	mov	x0, x24
10076e468:     	bl	0x100769604 <_EXCEPTION_MATCH_BOOL>
10076e46c:     	mov	x22, x0
10076e470:     	cbz	w0, 0x10076e514 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x958>
10076e474:     	str	w22, [sp, #0x58]
10076e478:     	ldr	x8, [x24, #0x140]
10076e47c:     	ldr	x9, [x8, #0x8]
10076e480:     	ldr	x10, [x8, #0x28]
10076e484:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076e488:     	ldr	x22, [x22, #0x388]
10076e48c:     	cmp	x10, #0x0
10076e490:     	csel	x10, x22, x10, eq
10076e494:     	mov	w11, #0x60              ; =96
10076e498:     	str	w11, [x26, #0x28]
10076e49c:     	stp	x9, x8, [x29, #-0xa0]
10076e4a0:     	stur	x10, [x29, #-0x90]
10076e4a4:     	sub	x2, x29, #0xa0
10076e4a8:     	mov	x0, x24
10076e4ac:     	mov	x1, x25
10076e4b0:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10076e4b4:     	cbz	x0, 0x10076e538 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x97c>
10076e4b8:     	mov	x25, x0
10076e4bc:     	str	x28, [sp, #0x50]
10076e4c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076e4c4:     	ldr	x8, [x8, #0x3a0]
10076e4c8:     	cmp	x0, x8
10076e4cc:     	ldr	x11, [sp, #0x80]
10076e4d0:     	b.eq	0x10076eb44 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xf88>
10076e4d4:     	mov	w28, #0x0               ; =0
10076e4d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076e4dc:     	ldr	x8, [x8, #0x380]
10076e4e0:     	cmp	x25, x8
10076e4e4:     	b.eq	0x10076eb48 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xf8c>
10076e4e8:     	cmp	x25, x22
10076e4ec:     	b.eq	0x10076eb48 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xf8c>
10076e4f0:     	ldr	x8, [x25, #0x8]
10076e4f4:     	ldr	x9, [x8, #0x60]
10076e4f8:     	cbz	x9, 0x10076ead8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xf1c>
10076e4fc:     	ldr	x9, [x9, #0x48]
10076e500:     	cbz	x9, 0x10076ead8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xf1c>
10076e504:     	mov	x0, x25
10076e508:     	blr	x9
10076e50c:     	sxtw	x0, w0
10076e510:     	b	0x10076eb38 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xf7c>
10076e514:     	sub	x1, x29, #0xc0
10076e518:     	mov	x0, x24
10076e51c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10076e520:     	tbz	w0, #0x0, 0x10076f1d8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x161c>
10076e524:     	str	wzr, [sp, #0x70]
10076e528:     	ldr	x11, [sp, #0x80]
10076e52c:     	ldur	x8, [x29, #-0xb0]
10076e530:     	cbnz	x8, 0x10076ebd4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1018>
10076e534:     	b	0x10076ebe8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x102c>
10076e538:     	ldr	q0, [x24, #0x60]
10076e53c:     	stur	q0, [x29, #-0xc0]
10076e540:     	ldr	x8, [x24, #0x70]
10076e544:     	stur	x8, [x29, #-0xb0]
10076e548:     	stp	xzr, xzr, [x24, #0x68]
10076e54c:     	str	xzr, [x24, #0x60]
10076e550:     	mov	w8, #0x60               ; =96
10076e554:     	str	w8, [sp, #0x70]
10076e558:     	ldr	x11, [sp, #0x80]
10076e55c:     	b	0x10076eb9c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xfe0>
10076e560:     	mov	w8, #0x63               ; =99
10076e564:     	str	w8, [x26, #0x28]
10076e568:     	ldr	x8, [sp, #0x88]
10076e56c:     	stp	x27, x8, [x29, #-0x80]
10076e570:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076e574:     	ldr	x2, [x8, #0xd0]
10076e578:     	sub	x3, x29, #0x80
10076e57c:     	mov	x0, x24
10076e580:     	mov	x1, x23
10076e584:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10076e588:     	cbz	x0, 0x10076eaf4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xf38>
10076e58c:     	ldr	x8, [x0]
10076e590:     	subs	x8, x8, #0x1
10076e594:     	str	x8, [x0]
10076e598:     	b.ne	0x10076e5a8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x9ec>
10076e59c:     	ldr	x8, [x0, #0x8]
10076e5a0:     	ldr	x8, [x8, #0x30]
10076e5a4:     	blr	x8
10076e5a8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076e5ac:     	ldr	x2, [x8, #0xd8]
10076e5b0:     	mov	w22, #0x64              ; =100
10076e5b4:     	str	w22, [x26, #0x28]
10076e5b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076e5bc:     	ldr	x8, [x8, #0x170]
10076e5c0:     	ldr	x1, [x8]
10076e5c4:     	mov	x0, x24
10076e5c8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10076e5cc:     	stur	x0, [x29, #-0xc0]
10076e5d0:     	sub	x1, x29, #0xc0
10076e5d4:     	mov	x0, x24
10076e5d8:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10076e5dc:     	mov	x20, #0x0               ; =0
10076e5e0:     	mov	x21, #0x0               ; =0
10076e5e4:     	mov	x27, #0x0               ; =0
10076e5e8:     	b	0x10076e3b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x7fc>
10076e5ec:     	mov	w8, #0x65               ; =101
10076e5f0:     	str	w8, [x26, #0x28]
10076e5f4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076e5f8:     	ldr	x2, [x8, #0xf30]
10076e5fc:     	mov	x0, x24
10076e600:     	mov	x1, x23
10076e604:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10076e608:     	mov	x20, x0
10076e60c:     	cbz	x0, 0x10076ef14 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1358>
10076e610:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076e614:     	ldr	x2, [x8, #0xfa0]
10076e618:     	mov	x0, x24
10076e61c:     	ldr	x1, [sp, #0x98]
10076e620:     	mov	x3, x20
10076e624:     	bl	0x10076f7dc <_SET_SUBSCRIPT>
10076e628:     	ldr	x8, [x20]
10076e62c:     	subs	x8, x8, #0x1
10076e630:     	str	x8, [x20]
10076e634:     	b.ne	0x10076e650 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xa94>
10076e638:     	ldr	x8, [x20, #0x8]
10076e63c:     	ldr	x8, [x8, #0x30]
10076e640:     	mov	x21, x0
10076e644:     	mov	x0, x20
10076e648:     	blr	x8
10076e64c:     	mov	x0, x21
10076e650:     	tbz	w0, #0x0, 0x10076ef10 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1354>
10076e654:     	str	x28, [sp, #0x50]
10076e658:     	bl	0x100765bd4 <_module_var_accessor_backend$services$canvas_mcp_broker$time>
10076e65c:     	cbz	x0, 0x10076f538 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x197c>
10076e660:     	mov	x1, x0
10076e664:     	mov	w27, #0x66              ; =102
10076e668:     	str	w27, [x26, #0x28]
10076e66c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076e670:     	ldr	x2, [x8, #0xe8]
10076e674:     	mov	x0, x24
10076e678:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10076e67c:     	mov	x20, x0
10076e680:     	cbz	x0, 0x10076ef54 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1398>
10076e684:     	adrp	x21, 0x102601000 <__MergedGlobals.99+0x290>
10076e688:     	add	x21, x21, #0xf0
10076e68c:     	ldr	x0, [x21]
10076e690:     	bl	0x10076f900 <_LOOKUP_BUILTIN>
10076e694:     	str	x0, [sp, #0x70]
10076e698:     	ldp	x28, x0, [x21, #0x8]
10076e69c:     	bl	0x10076f900 <_LOOKUP_BUILTIN>
10076e6a0:     	mov	x1, x0
10076e6a4:     	ldr	x8, [x22, #0x10]
10076e6a8:     	str	w27, [x26, #0x28]
10076e6ac:     	stp	x8, x19, [x29, #-0x80]
10076e6b0:     	sub	x2, x29, #0x80
10076e6b4:     	mov	x0, x24
10076e6b8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10076e6bc:     	cbz	x0, 0x10076ef80 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x13c4>
10076e6c0:     	mov	x27, x0
10076e6c4:     	mov	w8, #0x66               ; =102
10076e6c8:     	str	w8, [x26, #0x28]
10076e6cc:     	stp	x28, x0, [x29, #-0x80]
10076e6d0:     	sub	x2, x29, #0x80
10076e6d4:     	mov	x0, x24
10076e6d8:     	ldr	x1, [sp, #0x70]
10076e6dc:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10076e6e0:     	mov	x21, x0
10076e6e4:     	ldr	x8, [x27]
10076e6e8:     	subs	x8, x8, #0x1
10076e6ec:     	str	x8, [x27]
10076e6f0:     	b.ne	0x10076e704 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xb48>
10076e6f4:     	ldr	x8, [x27, #0x8]
10076e6f8:     	ldr	x8, [x8, #0x30]
10076e6fc:     	mov	x0, x27
10076e700:     	blr	x8
10076e704:     	ldr	x28, [sp, #0x50]
10076e708:     	cbz	x21, 0x10076efd0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1414>
10076e70c:     	mov	x0, x20
10076e710:     	mov	x1, x21
10076e714:     	bl	0x1024238a0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_OBJECT>
10076e718:     	mov	x27, x0
10076e71c:     	ldr	x8, [x20]
10076e720:     	subs	x8, x8, #0x1
10076e724:     	str	x8, [x20]
10076e728:     	b.eq	0x10076effc <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1440>
10076e72c:     	ldr	x8, [x21]
10076e730:     	subs	x8, x8, #0x1
10076e734:     	str	x8, [x21]
10076e738:     	b.eq	0x10076f01c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1460>
10076e73c:     	cbz	x27, 0x10076f030 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1474>
10076e740:     	cbz	x23, 0x10076f058 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x149c>
10076e744:     	ldr	x8, [sp, #0x90]
10076e748:     	cbz	x8, 0x10076f064 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x14a8>
10076e74c:     	ldr	x8, [sp, #0x88]
10076e750:     	adrp	x9, 0x102601000 <__MergedGlobals.99+0x290>
10076e754:     	cbz	x8, 0x10076f11c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1560>
10076e758:     	mov	x20, #0x0               ; =0
10076e75c:     	str	xzr, [sp, #0x70]
10076e760:     	ldr	x2, [x9, #0xc8]
10076e764:     	mov	x0, x24
10076e768:     	mov	x1, x23
10076e76c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076e770:     	cbz	x0, 0x10076f1f0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1634>
10076e774:     	mov	x21, x0
10076e778:     	mov	w8, #0x68               ; =104
10076e77c:     	str	w8, [x26, #0x28]
10076e780:     	ldp	x8, x9, [sp, #0x88]
10076e784:     	stp	x9, x8, [x29, #-0x80]
10076e788:     	sub	x2, x29, #0x80
10076e78c:     	mov	x0, x24
10076e790:     	mov	x1, x21
10076e794:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10076e798:     	ldr	x8, [x21]
10076e79c:     	subs	x8, x8, #0x1
10076e7a0:     	str	x8, [x21]
10076e7a4:     	b.ne	0x10076e7c4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xc08>
10076e7a8:     	ldr	x8, [x21, #0x8]
10076e7ac:     	ldr	x8, [x8, #0x30]
10076e7b0:     	mov	x28, x0
10076e7b4:     	mov	x0, x21
10076e7b8:     	blr	x8
10076e7bc:     	mov	x0, x28
10076e7c0:     	ldr	x28, [sp, #0x50]
10076e7c4:     	cbz	x0, 0x10076f218 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x165c>
10076e7c8:     	ldr	x8, [x0]
10076e7cc:     	subs	x8, x8, #0x1
10076e7d0:     	str	x8, [x0]
10076e7d4:     	b.ne	0x10076e7e4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xc28>
10076e7d8:     	ldr	x8, [x0, #0x8]
10076e7dc:     	ldr	x8, [x8, #0x30]
10076e7e0:     	blr	x8
10076e7e4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076e7e8:     	ldr	x2, [x8, #0x98]
10076e7ec:     	mov	x0, x24
10076e7f0:     	ldr	x1, [sp, #0x98]
10076e7f4:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
10076e7f8:     	cbz	x0, 0x10076f0f8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x153c>
10076e7fc:     	mov	x21, x0
10076e800:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076e804:     	ldr	x2, [x8, #0x110]
10076e808:     	mov	x0, x24
10076e80c:     	mov	x1, x21
10076e810:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076e814:     	ldr	x8, [x21]
10076e818:     	subs	x8, x8, #0x1
10076e81c:     	str	x8, [x21]
10076e820:     	b.ne	0x10076e83c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xc80>
10076e824:     	ldr	x8, [x21, #0x8]
10076e828:     	ldr	x8, [x8, #0x30]
10076e82c:     	str	x0, [sp, #0x60]
10076e830:     	mov	x0, x21
10076e834:     	blr	x8
10076e838:     	ldr	x0, [sp, #0x60]
10076e83c:     	cbz	x0, 0x10076f0f8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x153c>
10076e840:     	mov	x21, x0
10076e844:     	mov	w8, #0x6a               ; =106
10076e848:     	str	w8, [x26, #0x28]
10076e84c:     	mov	x0, x24
10076e850:     	mov	x1, x21
10076e854:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10076e858:     	ldr	x8, [x21]
10076e85c:     	subs	x8, x8, #0x1
10076e860:     	str	x8, [x21]
10076e864:     	b.ne	0x10076e880 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xcc4>
10076e868:     	ldr	x8, [x21, #0x8]
10076e86c:     	ldr	x8, [x8, #0x30]
10076e870:     	str	x0, [sp, #0x60]
10076e874:     	mov	x0, x21
10076e878:     	blr	x8
10076e87c:     	ldr	x0, [sp, #0x60]
10076e880:     	cbz	x0, 0x10076f0f8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x153c>
10076e884:     	mov	x21, x0
10076e888:     	bl	0x10249b170 <_MAKE_ITERATOR>
10076e88c:     	str	x0, [sp, #0x60]
10076e890:     	ldr	x8, [x21]
10076e894:     	subs	x8, x8, #0x1
10076e898:     	str	x8, [x21]
10076e89c:     	b.ne	0x10076e8b0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xcf4>
10076e8a0:     	ldr	x8, [x21, #0x8]
10076e8a4:     	ldr	x8, [x8, #0x30]
10076e8a8:     	mov	x0, x21
10076e8ac:     	blr	x8
10076e8b0:     	ldr	x21, [sp, #0x60]
10076e8b4:     	cbz	x21, 0x10076f0f8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x153c>
10076e8b8:     	mov	x0, x21
10076e8bc:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
10076e8c0:     	stur	x0, [x29, #-0x80]
10076e8c4:     	sub	x0, x29, #0x80
10076e8c8:     	bl	0x10076f99c <_MAKE_GENERATOR_backend$services$canvas_mcp_broker$$$function__9_poll$$$genexpr__1_genexpr>
10076e8cc:     	str	x0, [sp, #0x58]
10076e8d0:     	ldr	x8, [x21]
10076e8d4:     	subs	x8, x8, #0x1
10076e8d8:     	str	x8, [x21]
10076e8dc:     	b.ne	0x10076e8f0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xd34>
10076e8e0:     	ldr	x8, [x21, #0x8]
10076e8e4:     	ldr	x8, [x8, #0x30]
10076e8e8:     	mov	x0, x21
10076e8ec:     	blr	x8
10076e8f0:     	mov	x0, x24
10076e8f4:     	ldr	x21, [sp, #0x58]
10076e8f8:     	mov	x1, x21
10076e8fc:     	bl	0x10249b2cc <_BUILTIN_NEXT2>
10076e900:     	mov	x9, x0
10076e904:     	ldr	x8, [x21]
10076e908:     	subs	x8, x8, #0x1
10076e90c:     	str	x8, [x21]
10076e910:     	b.ne	0x10076e92c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xd70>
10076e914:     	ldr	x8, [x21, #0x8]
10076e918:     	ldr	x8, [x8, #0x30]
10076e91c:     	mov	x0, x21
10076e920:     	mov	x21, x9
10076e924:     	blr	x8
10076e928:     	mov	x9, x21
10076e92c:     	ldr	x0, [sp, #0x70]
10076e930:     	cbz	x9, 0x10076f28c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x16d0>
10076e934:     	str	x24, [sp, #0x60]
10076e938:     	cbz	x0, 0x10076e960 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xda4>
10076e93c:     	ldr	x8, [x0]
10076e940:     	subs	x8, x8, #0x1
10076e944:     	str	x8, [x0]
10076e948:     	b.ne	0x10076e960 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xda4>
10076e94c:     	ldr	x8, [x0, #0x8]
10076e950:     	ldr	x8, [x8, #0x30]
10076e954:     	mov	x21, x9
10076e958:     	blr	x8
10076e95c:     	mov	x9, x21
10076e960:     	str	x9, [sp, #0x58]
10076e964:     	mov	x0, x9
10076e968:     	bl	0x100768360 <_CHECK_IF_TRUE>
10076e96c:     	cbnz	w0, 0x10076f23c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1680>
10076e970:     	bl	0x100765bd4 <_module_var_accessor_backend$services$canvas_mcp_broker$time>
10076e974:     	cbz	x0, 0x10076f7c0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1c04>
10076e978:     	mov	x1, x0
10076e97c:     	mov	w8, #0x6e               ; =110
10076e980:     	str	w8, [x26, #0x28]
10076e984:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076e988:     	ldr	x2, [x8, #0xe8]
10076e98c:     	ldr	x0, [sp, #0x60]
10076e990:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10076e994:     	cbz	x0, 0x10076f268 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x16ac>
10076e998:     	mov	x24, x0
10076e99c:     	mov	x0, x27
10076e9a0:     	mov	x1, x24
10076e9a4:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
10076e9a8:     	mov	x21, x0
10076e9ac:     	ldr	x8, [x24]
10076e9b0:     	subs	x8, x8, #0x1
10076e9b4:     	str	x8, [x24]
10076e9b8:     	b.ne	0x10076e9cc <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xe10>
10076e9bc:     	ldr	x8, [x24, #0x8]
10076e9c0:     	ldr	x8, [x8, #0x30]
10076e9c4:     	mov	x0, x24
10076e9c8:     	blr	x8
10076e9cc:     	cbz	x21, 0x10076f268 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x16ac>
10076e9d0:     	cbz	x20, 0x10076e9f4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xe38>
10076e9d4:     	ldr	x8, [x20]
10076e9d8:     	subs	x8, x8, #0x1
10076e9dc:     	str	x8, [x20]
10076e9e0:     	b.ne	0x10076e9f4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xe38>
10076e9e4:     	ldr	x8, [x20, #0x8]
10076e9e8:     	ldr	x8, [x8, #0x30]
10076e9ec:     	mov	x0, x20
10076e9f0:     	blr	x8
10076e9f4:     	ldr	x1, [x22, #0x10]
10076e9f8:     	mov	x0, x21
10076e9fc:     	bl	0x1025817cc <_RICH_COMPARE_LE_NBOOL_OBJECT_LONG>
10076ea00:     	cmp	w0, #0x1
10076ea04:     	b.eq	0x10076f478 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x18bc>
10076ea08:     	cmn	w0, #0x1
10076ea0c:     	b.eq	0x10076f514 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1958>
10076ea10:     	ldr	x2, [x25, #0xf60]
10076ea14:     	ldr	x24, [sp, #0x60]
10076ea18:     	mov	x0, x24
10076ea1c:     	mov	x1, x23
10076ea20:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076ea24:     	cbz	x0, 0x10076f560 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x19a4>
10076ea28:     	mov	x20, x0
10076ea2c:     	mov	w8, #0x71               ; =113
10076ea30:     	str	w8, [x26, #0x28]
10076ea34:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076ea38:     	ldr	x2, [x8, #0x148]
10076ea3c:     	mov	x0, x24
10076ea40:     	mov	x1, x20
10076ea44:     	mov	x3, x21
10076ea48:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10076ea4c:     	mov	x24, x0
10076ea50:     	ldr	x8, [x20]
10076ea54:     	subs	x8, x8, #0x1
10076ea58:     	str	x8, [x20]
10076ea5c:     	b.ne	0x10076ea70 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xeb4>
10076ea60:     	ldr	x8, [x20, #0x8]
10076ea64:     	ldr	x8, [x8, #0x30]
10076ea68:     	mov	x0, x20
10076ea6c:     	blr	x8
10076ea70:     	cbz	x24, 0x10076f55c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x19a0>
10076ea74:     	ldr	x8, [x24]
10076ea78:     	subs	x8, x8, #0x1
10076ea7c:     	str	x8, [x24]
10076ea80:     	b.ne	0x10076ea94 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xed8>
10076ea84:     	ldr	x8, [x24, #0x8]
10076ea88:     	ldr	x8, [x8, #0x30]
10076ea8c:     	mov	x0, x24
10076ea90:     	blr	x8
10076ea94:     	ldr	x24, [sp, #0x60]
10076ea98:     	mov	x0, x24
10076ea9c:     	bl	0x10076c2a0 <_CONSIDER_THREADING>
10076eaa0:     	mov	x20, x21
10076eaa4:     	ldp	x28, x8, [sp, #0x50]
10076eaa8:     	str	x8, [sp, #0x70]
10076eaac:     	adrp	x9, 0x102601000 <__MergedGlobals.99+0x290>
10076eab0:     	tbnz	w0, #0x0, 0x10076e760 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xba4>
10076eab4:     	ldr	q0, [x24, #0x60]
10076eab8:     	stur	q0, [x29, #-0xc0]
10076eabc:     	ldr	x8, [x24, #0x70]
10076eac0:     	stur	x8, [x29, #-0xb0]
10076eac4:     	stp	xzr, xzr, [x24, #0x68]
10076eac8:     	str	xzr, [x24, #0x60]
10076eacc:     	mov	w22, #0x67              ; =103
10076ead0:     	mov	x20, x21
10076ead4:     	b	0x10076f584 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x19c8>
10076ead8:     	ldr	x9, [x8, #0x70]
10076eadc:     	cbz	x9, 0x10076eb20 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xf64>
10076eae0:     	ldr	x9, [x9]
10076eae4:     	cbz	x9, 0x10076eb20 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xf64>
10076eae8:     	mov	x0, x25
10076eaec:     	blr	x9
10076eaf0:     	b	0x10076eb38 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xf7c>
10076eaf4:     	mov	x20, #0x0               ; =0
10076eaf8:     	mov	x21, #0x0               ; =0
10076eafc:     	mov	x27, #0x0               ; =0
10076eb00:     	ldr	q0, [x24, #0x60]
10076eb04:     	stur	q0, [x29, #-0xc0]
10076eb08:     	ldr	x8, [x24, #0x70]
10076eb0c:     	stur	x8, [x29, #-0xb0]
10076eb10:     	stp	xzr, xzr, [x24, #0x68]
10076eb14:     	str	xzr, [x24, #0x60]
10076eb18:     	mov	w22, #0x63              ; =99
10076eb1c:     	b	0x10076e3b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x7fc>
10076eb20:     	ldr	x8, [x8, #0x68]
10076eb24:     	cbz	x8, 0x10076eb44 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xf88>
10076eb28:     	ldr	x8, [x8]
10076eb2c:     	cbz	x8, 0x10076eb44 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xf88>
10076eb30:     	mov	x0, x25
10076eb34:     	blr	x8
10076eb38:     	cmp	x0, #0x0
10076eb3c:     	ldr	x11, [sp, #0x80]
10076eb40:     	b.le	0x10076ef3c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1380>
10076eb44:     	mov	w28, #0x1               ; =1
10076eb48:     	ldr	x8, [x25]
10076eb4c:     	subs	x8, x8, #0x1
10076eb50:     	str	x8, [x25]
10076eb54:     	b.ne	0x10076eb6c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xfb0>
10076eb58:     	ldr	x8, [x25, #0x8]
10076eb5c:     	ldr	x8, [x8, #0x30]
10076eb60:     	mov	x0, x25
10076eb64:     	blr	x8
10076eb68:     	ldr	x11, [sp, #0x80]
10076eb6c:     	cbz	w28, 0x10076eba8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xfec>
10076eb70:     	cmn	w28, #0x1
10076eb74:     	b.ne	0x10076ecb0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x10f4>
10076eb78:     	ldr	q0, [x24, #0x60]
10076eb7c:     	stur	q0, [x29, #-0xc0]
10076eb80:     	ldr	x8, [x24, #0x70]
10076eb84:     	stur	x8, [x29, #-0xb0]
10076eb88:     	stp	xzr, xzr, [x24, #0x68]
10076eb8c:     	str	xzr, [x24, #0x60]
10076eb90:     	mov	w8, #0x60               ; =96
10076eb94:     	str	w8, [sp, #0x70]
10076eb98:     	ldr	x28, [sp, #0x50]
10076eb9c:     	ldr	x25, [sp, #0x68]
10076eba0:     	ldr	w22, [sp, #0x58]
10076eba4:     	b	0x10076ebe8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x102c>
10076eba8:     	sub	x1, x29, #0xc0
10076ebac:     	mov	x0, x24
10076ebb0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10076ebb4:     	ldr	x25, [sp, #0x68]
10076ebb8:     	tbz	w0, #0x0, 0x10076f1f8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x163c>
10076ebbc:     	str	wzr, [sp, #0x70]
10076ebc0:     	ldr	x28, [sp, #0x50]
10076ebc4:     	ldr	x11, [sp, #0x80]
10076ebc8:     	ldr	w22, [sp, #0x58]
10076ebcc:     	ldur	x8, [x29, #-0xb0]
10076ebd0:     	cbz	x8, 0x10076ebe8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x102c>
10076ebd4:     	ldr	x9, [x8, #0x18]
10076ebd8:     	cmp	x9, x26
10076ebdc:     	b.ne	0x10076ebe8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x102c>
10076ebe0:     	ldr	w8, [x8, #0x24]
10076ebe4:     	str	w8, [x26, #0x28]
10076ebe8:     	ldur	q0, [x29, #-0xc0]
10076ebec:     	stur	q0, [x29, #-0xa0]
10076ebf0:     	ldur	x8, [x29, #-0xb0]
10076ebf4:     	stur	x8, [x29, #-0x90]
10076ebf8:     	stp	xzr, xzr, [x29, #-0xb8]
10076ebfc:     	stur	xzr, [x29, #-0xc0]
10076ec00:     	ldr	x0, [x24, #0x140]
10076ec04:     	ldr	x8, [sp, #0x60]
10076ec08:     	str	x8, [x24, #0x140]
10076ec0c:     	cbz	x0, 0x10076ec30 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1074>
10076ec10:     	ldr	x8, [x0]
10076ec14:     	subs	x8, x8, #0x1
10076ec18:     	str	x8, [x0]
10076ec1c:     	b.ne	0x10076ec30 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1074>
10076ec20:     	ldr	x8, [x0, #0x8]
10076ec24:     	ldr	x8, [x8, #0x30]
10076ec28:     	blr	x8
10076ec2c:     	ldr	x11, [sp, #0x80]
10076ec30:     	ldur	q0, [x29, #-0xa0]
10076ec34:     	str	q0, [sp, #0xe0]
10076ec38:     	ldur	x8, [x29, #-0x90]
10076ec3c:     	str	x8, [sp, #0xf0]
10076ec40:     	stp	xzr, xzr, [x29, #-0xb8]
10076ec44:     	stur	xzr, [x29, #-0xc0]
10076ec48:     	cbz	w22, 0x10076ec68 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x10ac>
10076ec4c:     	ldur	q0, [x29, #-0xa0]
10076ec50:     	stur	q0, [x29, #-0xc0]
10076ec54:     	ldur	x8, [x29, #-0x90]
10076ec58:     	stur	x8, [x29, #-0xb0]
10076ec5c:     	ldr	x0, [sp, #0x78]
10076ec60:     	ldr	w22, [sp, #0x70]
10076ec64:     	b	0x10076dedc <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x320>
10076ec68:     	mov	w8, #0x60               ; =96
10076ec6c:     	str	w8, [x26, #0x28]
10076ec70:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076ec74:     	ldr	x2, [x8, #0xfd8]
10076ec78:     	mov	x0, x24
10076ec7c:     	mov	x1, x25
10076ec80:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10076ec84:     	cbz	x0, 0x10076ed3c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1180>
10076ec88:     	ldr	x8, [x0]
10076ec8c:     	subs	x8, x8, #0x1
10076ec90:     	str	x8, [x0]
10076ec94:     	ldr	x11, [sp, #0x80]
10076ec98:     	b.ne	0x10076ec4c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1090>
10076ec9c:     	ldr	x8, [x0, #0x8]
10076eca0:     	ldr	x8, [x8, #0x30]
10076eca4:     	blr	x8
10076eca8:     	ldr	x11, [sp, #0x80]
10076ecac:     	b	0x10076ec4c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1090>
10076ecb0:     	ldr	x0, [x24, #0x140]
10076ecb4:     	ldr	x8, [sp, #0x60]
10076ecb8:     	str	x8, [x24, #0x140]
10076ecbc:     	ldr	x25, [sp, #0x50]
10076ecc0:     	cbz	x0, 0x10076ece0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1124>
10076ecc4:     	ldr	x8, [x0]
10076ecc8:     	subs	x8, x8, #0x1
10076eccc:     	str	x8, [x0]
10076ecd0:     	b.ne	0x10076ece0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1124>
10076ecd4:     	ldr	x8, [x0, #0x8]
10076ecd8:     	ldr	x8, [x8, #0x30]
10076ecdc:     	blr	x8
10076ece0:     	ldr	x0, [x24, #0x38]
10076ece4:     	bl	0x100765d54 <_popFrameStack>
10076ece8:     	ldr	x0, [sp, #0x80]
10076ecec:     	ldr	x8, [x0]
10076ecf0:     	subs	x8, x8, #0x1
10076ecf4:     	str	x8, [x0]
10076ecf8:     	ldr	x24, [sp, #0x98]
10076ecfc:     	b.eq	0x10076ed68 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x11ac>
10076ed00:     	ldr	x0, [sp, #0x78]
10076ed04:     	ldr	x8, [x0]
10076ed08:     	subs	x8, x8, #0x1
10076ed0c:     	str	x8, [x0]
10076ed10:     	b.eq	0x10076ed88 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x11cc>
10076ed14:     	ldr	x0, [sp, #0x68]
10076ed18:     	ldr	x8, [x0]
10076ed1c:     	subs	x8, x8, #0x1
10076ed20:     	str	x8, [x0]
10076ed24:     	b.eq	0x10076eda8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x11ec>
10076ed28:     	ldr	x8, [x22]
10076ed2c:     	add	x8, x8, #0x1
10076ed30:     	str	x8, [x22]
10076ed34:     	cbnz	x24, 0x10076edc4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1208>
10076ed38:     	b	0x10076ede4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1228>
10076ed3c:     	ldr	q0, [x24, #0x60]
10076ed40:     	stur	q0, [x29, #-0xc0]
10076ed44:     	ldr	x8, [x24, #0x70]
10076ed48:     	stur	x8, [x29, #-0xb0]
10076ed4c:     	stp	xzr, xzr, [x24, #0x68]
10076ed50:     	str	xzr, [x24, #0x60]
10076ed54:     	add	x0, sp, #0xe0
10076ed58:     	bl	0x100769728 <_RELEASE_ERROR_OCCURRED_STATE>
10076ed5c:     	mov	w22, #0x60              ; =96
10076ed60:     	ldp	x0, x11, [sp, #0x78]
10076ed64:     	b	0x10076dedc <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x320>
10076ed68:     	ldr	x8, [x0, #0x8]
10076ed6c:     	ldr	x8, [x8, #0x30]
10076ed70:     	blr	x8
10076ed74:     	ldr	x0, [sp, #0x78]
10076ed78:     	ldr	x8, [x0]
10076ed7c:     	subs	x8, x8, #0x1
10076ed80:     	str	x8, [x0]
10076ed84:     	b.ne	0x10076ed14 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1158>
10076ed88:     	ldr	x8, [x0, #0x8]
10076ed8c:     	ldr	x8, [x8, #0x30]
10076ed90:     	blr	x8
10076ed94:     	ldr	x0, [sp, #0x68]
10076ed98:     	ldr	x8, [x0]
10076ed9c:     	subs	x8, x8, #0x1
10076eda0:     	str	x8, [x0]
10076eda4:     	b.ne	0x10076ed28 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x116c>
10076eda8:     	ldr	x8, [x0, #0x8]
10076edac:     	ldr	x8, [x8, #0x30]
10076edb0:     	blr	x8
10076edb4:     	ldr	x8, [x22]
10076edb8:     	add	x8, x8, #0x1
10076edbc:     	str	x8, [x22]
10076edc0:     	cbz	x24, 0x10076ede4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1228>
10076edc4:     	ldr	x8, [x24]
10076edc8:     	subs	x8, x8, #0x1
10076edcc:     	str	x8, [x24]
10076edd0:     	b.ne	0x10076ede4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1228>
10076edd4:     	ldr	x8, [x24, #0x8]
10076edd8:     	ldr	x8, [x8, #0x30]
10076eddc:     	mov	x0, x24
10076ede0:     	blr	x8
10076ede4:     	cbz	x27, 0x10076ee08 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x124c>
10076ede8:     	ldr	x8, [x27]
10076edec:     	subs	x8, x8, #0x1
10076edf0:     	str	x8, [x27]
10076edf4:     	b.ne	0x10076ee08 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x124c>
10076edf8:     	ldr	x8, [x27, #0x8]
10076edfc:     	ldr	x8, [x8, #0x30]
10076ee00:     	mov	x0, x27
10076ee04:     	blr	x8
10076ee08:     	cbz	x21, 0x10076ee2c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1270>
10076ee0c:     	ldr	x8, [x21]
10076ee10:     	subs	x8, x8, #0x1
10076ee14:     	str	x8, [x21]
10076ee18:     	b.ne	0x10076ee2c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1270>
10076ee1c:     	ldr	x8, [x21, #0x8]
10076ee20:     	ldr	x8, [x8, #0x30]
10076ee24:     	mov	x0, x21
10076ee28:     	blr	x8
10076ee2c:     	ldr	x21, [sp, #0x90]
10076ee30:     	cbz	x20, 0x10076ee54 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1298>
10076ee34:     	ldr	x8, [x20]
10076ee38:     	subs	x8, x8, #0x1
10076ee3c:     	str	x8, [x20]
10076ee40:     	b.ne	0x10076ee54 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1298>
10076ee44:     	ldr	x8, [x20, #0x8]
10076ee48:     	ldr	x8, [x8, #0x30]
10076ee4c:     	mov	x0, x20
10076ee50:     	blr	x8
10076ee54:     	ldr	x8, [x23]
10076ee58:     	subs	x8, x8, #0x1
10076ee5c:     	str	x8, [x23]
10076ee60:     	b.eq	0x10076ee9c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x12e0>
10076ee64:     	ldr	x8, [x21]
10076ee68:     	subs	x8, x8, #0x1
10076ee6c:     	str	x8, [x21]
10076ee70:     	b.eq	0x10076eebc <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1300>
10076ee74:     	ldr	x0, [sp, #0x88]
10076ee78:     	ldr	x8, [x0]
10076ee7c:     	subs	x8, x8, #0x1
10076ee80:     	str	x8, [x0]
10076ee84:     	b.eq	0x10076eee0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1324>
10076ee88:     	ldr	x8, [x25]
10076ee8c:     	subs	x8, x8, #0x1
10076ee90:     	str	x8, [x25]
10076ee94:     	b.ne	0x10076e22c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x670>
10076ee98:     	b	0x10076eefc <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1340>
10076ee9c:     	ldr	x8, [x23, #0x8]
10076eea0:     	ldr	x8, [x8, #0x30]
10076eea4:     	mov	x0, x23
10076eea8:     	blr	x8
10076eeac:     	ldr	x8, [x21]
10076eeb0:     	subs	x8, x8, #0x1
10076eeb4:     	str	x8, [x21]
10076eeb8:     	b.ne	0x10076ee74 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x12b8>
10076eebc:     	ldr	x8, [x21, #0x8]
10076eec0:     	ldr	x8, [x8, #0x30]
10076eec4:     	mov	x0, x21
10076eec8:     	blr	x8
10076eecc:     	ldr	x0, [sp, #0x88]
10076eed0:     	ldr	x8, [x0]
10076eed4:     	subs	x8, x8, #0x1
10076eed8:     	str	x8, [x0]
10076eedc:     	b.ne	0x10076ee88 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x12cc>
10076eee0:     	ldr	x8, [x0, #0x8]
10076eee4:     	ldr	x8, [x8, #0x30]
10076eee8:     	blr	x8
10076eeec:     	ldr	x8, [x25]
10076eef0:     	subs	x8, x8, #0x1
10076eef4:     	str	x8, [x25]
10076eef8:     	b.ne	0x10076e22c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x670>
10076eefc:     	ldr	x8, [x25, #0x8]
10076ef00:     	ldr	x8, [x8, #0x30]
10076ef04:     	mov	x0, x25
10076ef08:     	blr	x8
10076ef0c:     	b	0x10076e22c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x670>
10076ef10:     	mov	x20, #0x0               ; =0
10076ef14:     	mov	x21, #0x0               ; =0
10076ef18:     	mov	x27, #0x0               ; =0
10076ef1c:     	ldr	q0, [x24, #0x60]
10076ef20:     	stur	q0, [x29, #-0xc0]
10076ef24:     	ldr	x8, [x24, #0x70]
10076ef28:     	stur	x8, [x29, #-0xb0]
10076ef2c:     	stp	xzr, xzr, [x24, #0x68]
10076ef30:     	str	xzr, [x24, #0x60]
10076ef34:     	mov	w22, #0x65              ; =101
10076ef38:     	b	0x10076e3b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x7fc>
10076ef3c:     	csetm	w28, ne
10076ef40:     	ldr	x8, [x25]
10076ef44:     	subs	x8, x8, #0x1
10076ef48:     	str	x8, [x25]
10076ef4c:     	b.ne	0x10076eb6c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xfb0>
10076ef50:     	b	0x10076eb58 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xf9c>
10076ef54:     	mov	x21, #0x0               ; =0
10076ef58:     	mov	x27, #0x0               ; =0
10076ef5c:     	ldr	q0, [x24, #0x60]
10076ef60:     	stur	q0, [x29, #-0xc0]
10076ef64:     	ldr	x8, [x24, #0x70]
10076ef68:     	stur	x8, [x29, #-0xb0]
10076ef6c:     	stp	xzr, xzr, [x24, #0x68]
10076ef70:     	str	xzr, [x24, #0x60]
10076ef74:     	mov	w22, #0x66              ; =102
10076ef78:     	ldr	x28, [sp, #0x50]
10076ef7c:     	b	0x10076e3b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x7fc>
10076ef80:     	ldr	q0, [x24, #0x60]
10076ef84:     	stur	q0, [x29, #-0xc0]
10076ef88:     	ldr	x8, [x24, #0x70]
10076ef8c:     	stur	x8, [x29, #-0xb0]
10076ef90:     	stp	xzr, xzr, [x24, #0x68]
10076ef94:     	str	xzr, [x24, #0x60]
10076ef98:     	ldr	x8, [x20]
10076ef9c:     	subs	x8, x8, #0x1
10076efa0:     	str	x8, [x20]
10076efa4:     	ldr	x28, [sp, #0x50]
10076efa8:     	b.ne	0x10076efbc <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1400>
10076efac:     	ldr	x8, [x20, #0x8]
10076efb0:     	ldr	x8, [x8, #0x30]
10076efb4:     	mov	x0, x20
10076efb8:     	blr	x8
10076efbc:     	mov	x20, #0x0               ; =0
10076efc0:     	mov	x21, #0x0               ; =0
10076efc4:     	mov	x27, #0x0               ; =0
10076efc8:     	mov	w22, #0x66              ; =102
10076efcc:     	b	0x10076e3b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x7fc>
10076efd0:     	ldr	q0, [x24, #0x60]
10076efd4:     	stur	q0, [x29, #-0xc0]
10076efd8:     	ldr	x8, [x24, #0x70]
10076efdc:     	stur	x8, [x29, #-0xb0]
10076efe0:     	stp	xzr, xzr, [x24, #0x68]
10076efe4:     	str	xzr, [x24, #0x60]
10076efe8:     	ldr	x8, [x20]
10076efec:     	subs	x8, x8, #0x1
10076eff0:     	str	x8, [x20]
10076eff4:     	b.ne	0x10076efbc <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1400>
10076eff8:     	b	0x10076efac <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x13f0>
10076effc:     	ldr	x8, [x20, #0x8]
10076f000:     	ldr	x8, [x8, #0x30]
10076f004:     	mov	x0, x20
10076f008:     	blr	x8
10076f00c:     	ldr	x8, [x21]
10076f010:     	subs	x8, x8, #0x1
10076f014:     	str	x8, [x21]
10076f018:     	b.ne	0x10076e73c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xb80>
10076f01c:     	ldr	x8, [x21, #0x8]
10076f020:     	ldr	x8, [x8, #0x30]
10076f024:     	mov	x0, x21
10076f028:     	blr	x8
10076f02c:     	cbnz	x27, 0x10076e740 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0xb84>
10076f030:     	mov	x20, #0x0               ; =0
10076f034:     	mov	x21, #0x0               ; =0
10076f038:     	ldr	q0, [x24, #0x60]
10076f03c:     	stur	q0, [x29, #-0xc0]
10076f040:     	ldr	x8, [x24, #0x70]
10076f044:     	stur	x8, [x29, #-0xb0]
10076f048:     	stp	xzr, xzr, [x24, #0x68]
10076f04c:     	str	xzr, [x24, #0x60]
10076f050:     	mov	w22, #0x66              ; =102
10076f054:     	b	0x10076e3b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x7fc>
10076f058:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076f05c:     	ldr	x2, [x8, #0xb0]
10076f060:     	b	0x10076f0a0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x14e4>
10076f064:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076f068:     	ldr	x2, [x8, #0xc8]
10076f06c:     	mov	x0, x24
10076f070:     	mov	x1, x23
10076f074:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076f078:     	cbz	x0, 0x10076f1b0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x15f4>
10076f07c:     	ldr	x8, [x0]
10076f080:     	subs	x8, x8, #0x1
10076f084:     	str	x8, [x0]
10076f088:     	b.ne	0x10076f098 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x14dc>
10076f08c:     	ldr	x8, [x0, #0x8]
10076f090:     	ldr	x8, [x8, #0x30]
10076f094:     	blr	x8
10076f098:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076f09c:     	ldr	x2, [x8, #0x60]
10076f0a0:     	sub	x1, x29, #0xc0
10076f0a4:     	mov	x0, x24
10076f0a8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10076f0ac:     	ldur	x8, [x29, #-0xc0]
10076f0b0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076f0b4:     	ldr	x9, [x9, #0x388]
10076f0b8:     	cmp	x8, x9
10076f0bc:     	b.eq	0x10076f0dc <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1520>
10076f0c0:     	cbz	x8, 0x10076f0dc <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1520>
10076f0c4:     	sub	x8, x29, #0xc0
10076f0c8:     	sub	x1, x29, #0xc0
10076f0cc:     	orr	x2, x8, #0x8
10076f0d0:     	add	x3, x8, #0x10
10076f0d4:     	mov	x0, x24
10076f0d8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10076f0dc:     	ldur	x1, [x29, #-0xb8]
10076f0e0:     	ldr	x0, [x24, #0x140]
10076f0e4:     	bl	0x10076c0ac <_CHAIN_EXCEPTION>
10076f0e8:     	mov	x20, #0x0               ; =0
10076f0ec:     	mov	x21, #0x0               ; =0
10076f0f0:     	mov	w22, #0x68              ; =104
10076f0f4:     	b	0x10076e3b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x7fc>
10076f0f8:     	ldr	q0, [x24, #0x60]
10076f0fc:     	stur	q0, [x29, #-0xc0]
10076f100:     	ldr	x8, [x24, #0x70]
10076f104:     	stur	x8, [x29, #-0xb0]
10076f108:     	stp	xzr, xzr, [x24, #0x68]
10076f10c:     	str	xzr, [x24, #0x60]
10076f110:     	mov	w22, #0x6a              ; =106
10076f114:     	ldr	x21, [sp, #0x70]
10076f118:     	b	0x10076e3b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x7fc>
10076f11c:     	ldr	x2, [x9, #0xc8]
10076f120:     	mov	x0, x24
10076f124:     	mov	x1, x23
10076f128:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10076f12c:     	cbz	x0, 0x10076f1b0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x15f4>
10076f130:     	ldr	x8, [x0]
10076f134:     	subs	x8, x8, #0x1
10076f138:     	str	x8, [x0]
10076f13c:     	b.ne	0x10076f14c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1590>
10076f140:     	ldr	x8, [x0, #0x8]
10076f144:     	ldr	x8, [x8, #0x30]
10076f148:     	blr	x8
10076f14c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076f150:     	ldr	x2, [x8, #0x108]
10076f154:     	sub	x1, x29, #0xc0
10076f158:     	mov	x0, x24
10076f15c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10076f160:     	ldur	x8, [x29, #-0xc0]
10076f164:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10076f168:     	ldr	x9, [x9, #0x388]
10076f16c:     	cmp	x8, x9
10076f170:     	b.eq	0x10076f190 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x15d4>
10076f174:     	cbz	x8, 0x10076f190 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x15d4>
10076f178:     	sub	x8, x29, #0xc0
10076f17c:     	sub	x1, x29, #0xc0
10076f180:     	orr	x2, x8, #0x8
10076f184:     	add	x3, x8, #0x10
10076f188:     	mov	x0, x24
10076f18c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10076f190:     	ldur	x1, [x29, #-0xb8]
10076f194:     	ldr	x0, [x24, #0x140]
10076f198:     	bl	0x10076c0ac <_CHAIN_EXCEPTION>
10076f19c:     	mov	x20, #0x0               ; =0
10076f1a0:     	mov	x21, #0x0               ; =0
10076f1a4:     	mov	w22, #0x68              ; =104
10076f1a8:     	ldr	x28, [sp, #0x50]
10076f1ac:     	b	0x10076e3b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x7fc>
10076f1b0:     	mov	x20, #0x0               ; =0
10076f1b4:     	mov	x21, #0x0               ; =0
10076f1b8:     	ldr	q0, [x24, #0x60]
10076f1bc:     	stur	q0, [x29, #-0xc0]
10076f1c0:     	ldr	x8, [x24, #0x70]
10076f1c4:     	stur	x8, [x29, #-0xb0]
10076f1c8:     	stp	xzr, xzr, [x24, #0x68]
10076f1cc:     	str	xzr, [x24, #0x60]
10076f1d0:     	mov	w22, #0x68              ; =104
10076f1d4:     	b	0x10076e3b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x7fc>
10076f1d8:     	mov	w8, #0x60               ; =96
10076f1dc:     	str	w8, [sp, #0x70]
10076f1e0:     	ldr	x11, [sp, #0x80]
10076f1e4:     	ldur	x8, [x29, #-0xb0]
10076f1e8:     	cbnz	x8, 0x10076ebd4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1018>
10076f1ec:     	b	0x10076ebe8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x102c>
10076f1f0:     	ldr	x21, [sp, #0x70]
10076f1f4:     	b	0x10076f1b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x15fc>
10076f1f8:     	mov	w8, #0x60               ; =96
10076f1fc:     	str	w8, [sp, #0x70]
10076f200:     	ldr	x28, [sp, #0x50]
10076f204:     	ldr	x11, [sp, #0x80]
10076f208:     	ldr	w22, [sp, #0x58]
10076f20c:     	ldur	x8, [x29, #-0xb0]
10076f210:     	cbnz	x8, 0x10076ebd4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1018>
10076f214:     	b	0x10076ebe8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x102c>
10076f218:     	ldr	q0, [x24, #0x60]
10076f21c:     	stur	q0, [x29, #-0xc0]
10076f220:     	ldr	x8, [x24, #0x70]
10076f224:     	stur	x8, [x29, #-0xb0]
10076f228:     	stp	xzr, xzr, [x24, #0x68]
10076f22c:     	str	xzr, [x24, #0x60]
10076f230:     	mov	w22, #0x68              ; =104
10076f234:     	ldr	x21, [sp, #0x70]
10076f238:     	b	0x10076e3b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x7fc>
10076f23c:     	cmn	w0, #0x1
10076f240:     	b.ne	0x10076f2b0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x16f4>
10076f244:     	ldr	x24, [sp, #0x60]
10076f248:     	ldr	q0, [x24, #0x60]
10076f24c:     	stur	q0, [x29, #-0xc0]
10076f250:     	ldr	x8, [x24, #0x70]
10076f254:     	stur	x8, [x29, #-0xb0]
10076f258:     	stp	xzr, xzr, [x24, #0x68]
10076f25c:     	str	xzr, [x24, #0x60]
10076f260:     	mov	w22, #0x6b              ; =107
10076f264:     	b	0x10076f580 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x19c4>
10076f268:     	ldr	x24, [sp, #0x60]
10076f26c:     	ldr	q0, [x24, #0x60]
10076f270:     	stur	q0, [x29, #-0xc0]
10076f274:     	ldr	x8, [x24, #0x70]
10076f278:     	stur	x8, [x29, #-0xb0]
10076f27c:     	stp	xzr, xzr, [x24, #0x68]
10076f280:     	str	xzr, [x24, #0x60]
10076f284:     	mov	w22, #0x6e              ; =110
10076f288:     	b	0x10076f580 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x19c4>
10076f28c:     	ldr	q0, [x24, #0x60]
10076f290:     	stur	q0, [x29, #-0xc0]
10076f294:     	ldr	x8, [x24, #0x70]
10076f298:     	stur	x8, [x29, #-0xb0]
10076f29c:     	stp	xzr, xzr, [x24, #0x68]
10076f2a0:     	str	xzr, [x24, #0x60]
10076f2a4:     	mov	w22, #0x6a              ; =106
10076f2a8:     	mov	x21, x0
10076f2ac:     	b	0x10076e3b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x7fc>
10076f2b0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076f2b4:     	add	x8, x8, #0x118
10076f2b8:     	ldp	x3, x2, [x8]
10076f2bc:     	ldp	x1, x0, [sp, #0x58]
10076f2c0:     	bl	0x10076f7dc <_SET_SUBSCRIPT>
10076f2c4:     	tbz	w0, #0x0, 0x10076f58c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x19d0>
10076f2c8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076f2cc:     	add	x8, x8, #0x128
10076f2d0:     	ldp	x24, x0, [x8]
10076f2d4:     	bl	0x10076c460 <_MAKE_ITERATOR_INFALLIBLE>
10076f2d8:     	mov	x28, x0
10076f2dc:     	ldr	x0, [sp, #0x60]
10076f2e0:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10076f2e4:     	mov	x21, x0
10076f2e8:     	mov	x22, #0x0               ; =0
10076f2ec:     	ldr	x8, [x28, #0x8]
10076f2f0:     	ldr	x8, [x8, #0xe0]
10076f2f4:     	mov	x0, x28
10076f2f8:     	blr	x8
10076f2fc:     	cbz	x0, 0x10076f6c0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1b04>
10076f300:     	mov	x25, x0
10076f304:     	cbz	x22, 0x10076f358 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x179c>
10076f308:     	ldr	x8, [x22]
10076f30c:     	subs	x8, x8, #0x1
10076f310:     	str	x8, [x22]
10076f314:     	b.ne	0x10076f328 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x176c>
10076f318:     	ldr	x8, [x22, #0x8]
10076f31c:     	ldr	x8, [x8, #0x30]
10076f320:     	mov	x0, x22
10076f324:     	blr	x8
10076f328:     	ldr	x8, [x25]
10076f32c:     	add	x8, x8, #0x1
10076f330:     	str	x8, [x25]
10076f334:     	ldr	x8, [x22]
10076f338:     	subs	x8, x8, #0x1
10076f33c:     	str	x8, [x22]
10076f340:     	b.ne	0x10076f364 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x17a8>
10076f344:     	ldr	x8, [x22, #0x8]
10076f348:     	ldr	x8, [x8, #0x30]
10076f34c:     	mov	x0, x22
10076f350:     	blr	x8
10076f354:     	b	0x10076f364 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x17a8>
10076f358:     	ldr	x8, [x25]
10076f35c:     	add	x8, x8, #0x1
10076f360:     	str	x8, [x25]
10076f364:     	ldp	x1, x0, [sp, #0x58]
10076f368:     	mov	x2, x25
10076f36c:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
10076f370:     	cbz	x0, 0x10076f3c4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1808>
10076f374:     	mov	x22, x0
10076f378:     	mov	x0, x21
10076f37c:     	mov	x1, x25
10076f380:     	mov	x2, x22
10076f384:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10076f388:     	str	w0, [sp, #0x70]
10076f38c:     	ldr	x8, [x22]
10076f390:     	subs	x8, x8, #0x1
10076f394:     	str	x8, [x22]
10076f398:     	b.ne	0x10076f3ac <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x17f0>
10076f39c:     	ldr	x8, [x22, #0x8]
10076f3a0:     	ldr	x8, [x8, #0x30]
10076f3a4:     	mov	x0, x22
10076f3a8:     	blr	x8
10076f3ac:     	ldr	w8, [sp, #0x70]
10076f3b0:     	cbnz	w8, 0x10076f3c4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1808>
10076f3b4:     	ldr	x0, [sp, #0x60]
10076f3b8:     	bl	0x10076c2a0 <_CONSIDER_THREADING>
10076f3bc:     	mov	x22, x25
10076f3c0:     	tbnz	w0, #0x0, 0x10076f2ec <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1730>
10076f3c4:     	ldr	x8, [sp, #0x60]
10076f3c8:     	ldr	x9, [x8, #0x60]!
10076f3cc:     	stur	x9, [x29, #-0xc0]
10076f3d0:     	mov	x22, x25
10076f3d4:     	ldr	x10, [sp, #0x60]
10076f3d8:     	ldp	x9, x10, [x10, #0x68]
10076f3dc:     	stp	xzr, xzr, [x8, #0x8]
10076f3e0:     	str	xzr, [x8]
10076f3e4:     	stur	x10, [x29, #-0x70]
10076f3e8:     	stp	x9, xzr, [x29, #-0xb8]
10076f3ec:     	ldur	q0, [x29, #-0xc0]
10076f3f0:     	stur	q0, [x29, #-0x80]
10076f3f4:     	stp	xzr, xzr, [x29, #-0xc0]
10076f3f8:     	ldr	x8, [x28]
10076f3fc:     	subs	x8, x8, #0x1
10076f400:     	str	x8, [x28]
10076f404:     	b.eq	0x10076f65c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1aa0>
10076f408:     	ldr	x8, [x21]
10076f40c:     	subs	x8, x8, #0x1
10076f410:     	str	x8, [x21]
10076f414:     	b.eq	0x10076f67c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1ac0>
10076f418:     	cbz	x22, 0x10076f690 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1ad4>
10076f41c:     	ldr	x8, [x22]
10076f420:     	subs	x8, x8, #0x1
10076f424:     	str	x8, [x22]
10076f428:     	b.ne	0x10076f43c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1880>
10076f42c:     	ldr	x8, [x22, #0x8]
10076f430:     	ldr	x8, [x8, #0x30]
10076f434:     	mov	x0, x22
10076f438:     	blr	x8
10076f43c:     	ldur	q0, [x29, #-0x80]
10076f440:     	stur	q0, [x29, #-0xe0]
10076f444:     	ldur	x8, [x29, #-0x70]
10076f448:     	stur	x8, [x29, #-0xd0]
10076f44c:     	stp	xzr, xzr, [x29, #-0xb8]
10076f450:     	stur	xzr, [x29, #-0xc0]
10076f454:     	ldr	x8, [x22]
10076f458:     	subs	x8, x8, #0x1
10076f45c:     	str	x8, [x22]
10076f460:     	b.ne	0x10076f6a0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1ae4>
10076f464:     	ldr	x8, [x22, #0x8]
10076f468:     	ldr	x8, [x8, #0x30]
10076f46c:     	mov	x0, x22
10076f470:     	blr	x8
10076f474:     	b	0x10076f6a0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1ae4>
10076f478:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076f47c:     	ldr	x1, [x8, #0x140]
10076f480:     	ldr	x0, [sp, #0x60]
10076f484:     	bl	0x10240e0dc <_DICT_COPY>
10076f488:     	mov	x22, x0
10076f48c:     	mov	x20, x21
10076f490:     	mov	w8, #0x60               ; =96
10076f494:     	str	w8, [x26, #0x28]
10076f498:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10076f49c:     	ldr	x2, [x8, #0xfd8]
10076f4a0:     	ldp	x0, x1, [sp, #0x60]
10076f4a4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10076f4a8:     	cbz	x0, 0x10076f5b0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x19f4>
10076f4ac:     	ldr	x8, [x0]
10076f4b0:     	subs	x8, x8, #0x1
10076f4b4:     	str	x8, [x0]
10076f4b8:     	b.eq	0x10076f5e0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1a24>
10076f4bc:     	ldr	x9, [sp, #0x80]
10076f4c0:     	ldr	x8, [x9]
10076f4c4:     	subs	x8, x8, #0x1
10076f4c8:     	str	x8, [x9]
10076f4cc:     	b.eq	0x10076f600 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1a44>
10076f4d0:     	ldr	x9, [sp, #0x78]
10076f4d4:     	ldr	x8, [x9]
10076f4d8:     	subs	x8, x8, #0x1
10076f4dc:     	str	x8, [x9]
10076f4e0:     	b.eq	0x10076f624 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1a68>
10076f4e4:     	ldr	x9, [sp, #0x68]
10076f4e8:     	ldr	x8, [x9]
10076f4ec:     	subs	x8, x8, #0x1
10076f4f0:     	str	x8, [x9]
10076f4f4:     	b.eq	0x10076f648 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1a8c>
10076f4f8:     	ldr	x8, [sp, #0x60]
10076f4fc:     	ldr	x0, [x8, #0x38]
10076f500:     	bl	0x100765d54 <_popFrameStack>
10076f504:     	ldp	x25, x21, [sp, #0x50]
10076f508:     	ldr	x24, [sp, #0x98]
10076f50c:     	cbnz	x24, 0x10076edc4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1208>
10076f510:     	b	0x10076ede4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1228>
10076f514:     	ldr	x24, [sp, #0x60]
10076f518:     	ldr	q0, [x24, #0x60]
10076f51c:     	stur	q0, [x29, #-0xc0]
10076f520:     	ldr	x8, [x24, #0x70]
10076f524:     	stur	x8, [x29, #-0xb0]
10076f528:     	stp	xzr, xzr, [x24, #0x68]
10076f52c:     	str	xzr, [x24, #0x60]
10076f530:     	mov	w22, #0x6f              ; =111
10076f534:     	b	0x10076f57c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x19c0>
10076f538:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076f53c:     	ldr	x2, [x8, #0xe0]
10076f540:     	sub	x1, x29, #0xc0
10076f544:     	mov	x0, x24
10076f548:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10076f54c:     	mov	x20, #0x0               ; =0
10076f550:     	mov	x21, #0x0               ; =0
10076f554:     	mov	x27, #0x0               ; =0
10076f558:     	b	0x10076ef74 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x13b8>
10076f55c:     	ldr	x24, [sp, #0x60]
10076f560:     	ldr	q0, [x24, #0x60]
10076f564:     	stur	q0, [x29, #-0xc0]
10076f568:     	ldr	x8, [x24, #0x70]
10076f56c:     	stur	x8, [x29, #-0xb0]
10076f570:     	stp	xzr, xzr, [x24, #0x68]
10076f574:     	str	xzr, [x24, #0x60]
10076f578:     	mov	w22, #0x71              ; =113
10076f57c:     	mov	x20, x21
10076f580:     	ldr	x28, [sp, #0x50]
10076f584:     	ldr	x21, [sp, #0x58]
10076f588:     	b	0x10076e3b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x7fc>
10076f58c:     	ldr	x24, [sp, #0x60]
10076f590:     	ldr	q0, [x24, #0x60]
10076f594:     	stur	q0, [x29, #-0xc0]
10076f598:     	ldr	x8, [x24, #0x70]
10076f59c:     	stur	x8, [x29, #-0xb0]
10076f5a0:     	stp	xzr, xzr, [x24, #0x68]
10076f5a4:     	str	xzr, [x24, #0x60]
10076f5a8:     	mov	w22, #0x6c              ; =108
10076f5ac:     	b	0x10076f580 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x19c4>
10076f5b0:     	ldp	x24, x25, [sp, #0x60]
10076f5b4:     	ldr	q0, [x24, #0x60]
10076f5b8:     	stur	q0, [x29, #-0xc0]
10076f5bc:     	ldr	x8, [x24, #0x70]
10076f5c0:     	stur	x8, [x29, #-0xb0]
10076f5c4:     	stp	xzr, xzr, [x24, #0x68]
10076f5c8:     	str	xzr, [x24, #0x60]
10076f5cc:     	mov	w22, #0x60              ; =96
10076f5d0:     	ldp	x28, x21, [sp, #0x50]
10076f5d4:     	ldp	x0, x11, [sp, #0x78]
10076f5d8:     	b	0x10076dedc <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x320>
10076f5dc:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10076f5e0:     	ldr	x8, [x0, #0x8]
10076f5e4:     	ldr	x8, [x8, #0x30]
10076f5e8:     	blr	x8
10076f5ec:     	ldr	x9, [sp, #0x80]
10076f5f0:     	ldr	x8, [x9]
10076f5f4:     	subs	x8, x8, #0x1
10076f5f8:     	str	x8, [x9]
10076f5fc:     	b.ne	0x10076f4d0 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1914>
10076f600:     	ldr	x0, [sp, #0x80]
10076f604:     	ldr	x8, [x0, #0x8]
10076f608:     	ldr	x8, [x8, #0x30]
10076f60c:     	blr	x8
10076f610:     	ldr	x9, [sp, #0x78]
10076f614:     	ldr	x8, [x9]
10076f618:     	subs	x8, x8, #0x1
10076f61c:     	str	x8, [x9]
10076f620:     	b.ne	0x10076f4e4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1928>
10076f624:     	ldr	x0, [sp, #0x78]
10076f628:     	ldr	x8, [x0, #0x8]
10076f62c:     	ldr	x8, [x8, #0x30]
10076f630:     	blr	x8
10076f634:     	ldr	x9, [sp, #0x68]
10076f638:     	ldr	x8, [x9]
10076f63c:     	subs	x8, x8, #0x1
10076f640:     	str	x8, [x9]
10076f644:     	b.ne	0x10076f4f8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x193c>
10076f648:     	ldr	x0, [sp, #0x68]
10076f64c:     	ldr	x8, [x0, #0x8]
10076f650:     	ldr	x8, [x8, #0x30]
10076f654:     	blr	x8
10076f658:     	b	0x10076f4f8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x193c>
10076f65c:     	ldr	x8, [x28, #0x8]
10076f660:     	ldr	x8, [x8, #0x30]
10076f664:     	mov	x0, x28
10076f668:     	blr	x8
10076f66c:     	ldr	x8, [x21]
10076f670:     	subs	x8, x8, #0x1
10076f674:     	str	x8, [x21]
10076f678:     	b.ne	0x10076f418 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x185c>
10076f67c:     	ldr	x8, [x21, #0x8]
10076f680:     	ldr	x8, [x8, #0x30]
10076f684:     	mov	x0, x21
10076f688:     	blr	x8
10076f68c:     	cbnz	x22, 0x10076f41c <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1860>
10076f690:     	ldur	q0, [x29, #-0x80]
10076f694:     	stur	q0, [x29, #-0xe0]
10076f698:     	ldur	x8, [x29, #-0x70]
10076f69c:     	stur	x8, [x29, #-0xd0]
10076f6a0:     	ldur	q0, [x29, #-0xe0]
10076f6a4:     	stur	q0, [x29, #-0xc0]
10076f6a8:     	ldur	x8, [x29, #-0xd0]
10076f6ac:     	stur	x8, [x29, #-0xb0]
10076f6b0:     	mov	w22, #0x6d              ; =109
10076f6b4:     	ldp	x28, x21, [sp, #0x50]
10076f6b8:     	ldr	x24, [sp, #0x60]
10076f6bc:     	b	0x10076e3b8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x7fc>
10076f6c0:     	ldr	x0, [sp, #0x60]
10076f6c4:     	bl	0x10076bf94 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10076f6c8:     	tbz	w0, #0x0, 0x10076f700 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1b44>
10076f6cc:     	ldr	x8, [x21]
10076f6d0:     	add	x8, x8, #0x1
10076f6d4:     	str	x8, [x21]
10076f6d8:     	ldr	x8, [x28]
10076f6dc:     	subs	x8, x8, #0x1
10076f6e0:     	str	x8, [x28]
10076f6e4:     	b.eq	0x10076f710 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1b54>
10076f6e8:     	ldr	x8, [x21]
10076f6ec:     	subs	x8, x8, #0x1
10076f6f0:     	str	x8, [x21]
10076f6f4:     	b.eq	0x10076f730 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1b74>
10076f6f8:     	cbnz	x22, 0x10076f744 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1b88>
10076f6fc:     	b	0x10076f784 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1bc8>
10076f700:     	ldr	x8, [sp, #0x60]
10076f704:     	ldr	x9, [x8, #0x60]!
10076f708:     	stur	x9, [x29, #-0xc0]
10076f70c:     	b	0x10076f3d4 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1818>
10076f710:     	ldr	x8, [x28, #0x8]
10076f714:     	ldr	x8, [x8, #0x30]
10076f718:     	mov	x0, x28
10076f71c:     	blr	x8
10076f720:     	ldr	x8, [x21]
10076f724:     	subs	x8, x8, #0x1
10076f728:     	str	x8, [x21]
10076f72c:     	b.ne	0x10076f6f8 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1b3c>
10076f730:     	ldr	x8, [x21, #0x8]
10076f734:     	ldr	x8, [x8, #0x30]
10076f738:     	mov	x0, x21
10076f73c:     	blr	x8
10076f740:     	cbz	x22, 0x10076f784 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1bc8>
10076f744:     	ldr	x8, [x22]
10076f748:     	subs	x8, x8, #0x1
10076f74c:     	str	x8, [x22]
10076f750:     	b.ne	0x10076f768 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1bac>
10076f754:     	ldr	x8, [x22, #0x8]
10076f758:     	ldr	x8, [x8, #0x30]
10076f75c:     	mov	x0, x22
10076f760:     	blr	x8
10076f764:     	ldr	x8, [x22]
10076f768:     	subs	x8, x8, #0x1
10076f76c:     	str	x8, [x22]
10076f770:     	b.ne	0x10076f784 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x1bc8>
10076f774:     	ldr	x8, [x22, #0x8]
10076f778:     	ldr	x8, [x8, #0x30]
10076f77c:     	mov	x0, x22
10076f780:     	blr	x8
10076f784:     	mov	w0, #0x1                ; =1
10076f788:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10076f78c:     	mov	x22, x0
10076f790:     	mov	x1, x24
10076f794:     	mov	x2, x21
10076f798:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10076f79c:     	ldr	x8, [x21]
10076f7a0:     	subs	x8, x8, #0x1
10076f7a4:     	str	x8, [x21]
10076f7a8:     	b.ne	0x10076f490 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x18d4>
10076f7ac:     	ldr	x8, [x21, #0x8]
10076f7b0:     	ldr	x8, [x8, #0x30]
10076f7b4:     	mov	x0, x21
10076f7b8:     	blr	x8
10076f7bc:     	b	0x10076f490 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x18d4>
10076f7c0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10076f7c4:     	ldr	x2, [x8, #0xe0]
10076f7c8:     	sub	x1, x29, #0xc0
10076f7cc:     	ldr	x24, [sp, #0x60]
10076f7d0:     	mov	x0, x24
10076f7d4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10076f7d8:     	b	0x10076f284 <_impl_backend$services$canvas_mcp_broker$$$function__9_poll+0x16c8>

00000001007701bc <_impl_backend$services$canvas_mcp_broker$$$function__10_complete>:
1007701bc:     	sub	sp, sp, #0x1a0
1007701c0:     	stp	x28, x27, [sp, #0x140]
1007701c4:     	stp	x26, x25, [sp, #0x150]
1007701c8:     	stp	x24, x23, [sp, #0x160]
1007701cc:     	stp	x22, x21, [sp, #0x170]
1007701d0:     	stp	x20, x19, [sp, #0x180]
1007701d4:     	stp	x29, x30, [sp, #0x190]
1007701d8:     	add	x29, sp, #0x190
1007701dc:     	mov	x24, x0
1007701e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007701e4:     	ldr	x8, [x8, #0x10]
1007701e8:     	ldr	x8, [x8]
1007701ec:     	stur	x8, [x29, #-0x60]
1007701f0:     	ldp	x23, x22, [x2]
1007701f4:     	ldp	x21, x26, [x2, #0x10]
1007701f8:     	ldr	x19, [x2, #0x20]
1007701fc:     	stp	xzr, xzr, [x29, #-0xc0]
100770200:     	stur	xzr, [x29, #-0xb0]
100770204:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100770208:     	ldr	x25, [x8, #0xe98]
10077020c:     	cbz	x25, 0x10077024c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x90>
100770210:     	ldr	x8, [x25]
100770214:     	cmp	x8, #0x2
100770218:     	b.lt	0x100770228 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x6c>
10077021c:     	sub	x8, x8, #0x1
100770220:     	str	x8, [x25]
100770224:     	b	0x10077024c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x90>
100770228:     	ldr	x9, [x25, #0x10]
10077022c:     	cbz	x9, 0x100770274 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xb8>
100770230:     	subs	x8, x8, #0x1
100770234:     	str	x8, [x25]
100770238:     	b.ne	0x10077024c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x90>
10077023c:     	ldr	x8, [x25, #0x8]
100770240:     	ldr	x8, [x8, #0x30]
100770244:     	mov	x0, x25
100770248:     	blr	x8
10077024c:     	adrp	x20, 0x102600000 <__MergedGlobals.136+0xa38>
100770250:     	add	x20, x20, #0xdd8
100770254:     	ldr	x1, [x20]
100770258:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10077025c:     	ldr	x2, [x8, #0xa30]
100770260:     	mov	x0, x24
100770264:     	mov	w3, #0x38               ; =56
100770268:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10077026c:     	mov	x25, x0
100770270:     	str	x0, [x20, #0xc0]
100770274:     	ldr	x9, [x24, #0x38]
100770278:     	add	x10, x25, #0x58
10077027c:     	ldr	x8, [x9, #0x8]
100770280:     	str	x8, [x25, #0x88]
100770284:     	str	x10, [x9, #0x8]
100770288:     	cbz	x8, 0x1007702d4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x118>
10077028c:     	ldrb	w9, [x8, #0x45]
100770290:     	cmp	w9, #0x1
100770294:     	b.eq	0x1007702b4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xf8>
100770298:     	ldr	x9, [x8, #0x38]
10077029c:     	ldr	x10, [x8, #0x20]
1007702a0:     	ldrsw	x11, [x10, #0xa8]
1007702a4:     	add	x10, x10, x11, lsl #1
1007702a8:     	add	x10, x10, #0xb8
1007702ac:     	cmp	x9, x10
1007702b0:     	b.lo	0x1007702d4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x118>
1007702b4:     	ldr	x9, [x25, #0x80]
1007702b8:     	cbz	x9, 0x1007702d4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x118>
1007702bc:     	ldr	x8, [x8, #0x28]
1007702c0:     	str	x8, [x9, #0x10]
1007702c4:     	cbz	x8, 0x1007702d4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x118>
1007702c8:     	ldr	x9, [x8]
1007702cc:     	add	x9, x9, #0x1
1007702d0:     	str	x9, [x8]
1007702d4:     	str	wzr, [x25, #0x40]
1007702d8:     	ldr	x8, [x25]
1007702dc:     	add	x8, x8, #0x1
1007702e0:     	str	x8, [x25]
1007702e4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007702e8:     	ldr	x1, [x1, #0x98]
1007702ec:     	mov	x0, x19
1007702f0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007702f4:     	str	x26, [sp, #0x68]
1007702f8:     	cbz	w0, 0x100770364 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x1a8>
1007702fc:     	cmn	w0, #0x1
100770300:     	b.ne	0x1007706a8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x4ec>
100770304:     	mov	x27, #0x0               ; =0
100770308:     	mov	x26, #0x0               ; =0
10077030c:     	ldr	q0, [x24, #0x60]
100770310:     	stur	q0, [x29, #-0xc0]
100770314:     	ldr	x8, [x24, #0x70]
100770318:     	stur	x8, [x29, #-0xb0]
10077031c:     	stp	xzr, xzr, [x24, #0x68]
100770320:     	str	xzr, [x24, #0x60]
100770324:     	mov	w28, #0x74              ; =116
100770328:     	mov	x20, x8
10077032c:     	cbz	x8, 0x1007703a8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x1ec>
100770330:     	ldr	x8, [x20, #0x18]
100770334:     	cmp	x8, x25
100770338:     	b.eq	0x1007703e8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x22c>
10077033c:     	mov	x0, x25
100770340:     	mov	x1, x28
100770344:     	bl	0x102443930 <_MAKE_TRACEBACK>
100770348:     	str	x20, [x0, #0x10]
10077034c:     	ldr	x8, [x20]
100770350:     	add	x8, x8, #0x1
100770354:     	str	x8, [x20]
100770358:     	ldur	x8, [x29, #-0xb0]
10077035c:     	cbnz	x8, 0x1007703bc <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x200>
100770360:     	b	0x1007703e4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x228>
100770364:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100770368:     	ldr	x2, [x8, #0x168]
10077036c:     	mov	w28, #0x75              ; =117
100770370:     	str	w28, [x25, #0x28]
100770374:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100770378:     	ldr	x8, [x8, #0x1e8]
10077037c:     	ldr	x1, [x8]
100770380:     	mov	x0, x24
100770384:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100770388:     	stur	x0, [x29, #-0xc0]
10077038c:     	sub	x1, x29, #0xc0
100770390:     	mov	x0, x24
100770394:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100770398:     	mov	x27, #0x0               ; =0
10077039c:     	mov	x26, #0x0               ; =0
1007703a0:     	ldur	x20, [x29, #-0xb0]
1007703a4:     	cbnz	x20, 0x100770330 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x174>
1007703a8:     	mov	x0, x25
1007703ac:     	mov	x1, x28
1007703b0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007703b4:     	ldur	x8, [x29, #-0xb0]
1007703b8:     	cbz	x8, 0x1007703e4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x228>
1007703bc:     	ldr	x9, [x8]
1007703c0:     	subs	x9, x9, #0x1
1007703c4:     	str	x9, [x8]
1007703c8:     	b.ne	0x1007703e4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x228>
1007703cc:     	ldr	x9, [x8, #0x8]
1007703d0:     	ldr	x9, [x9, #0x30]
1007703d4:     	mov	x20, x0
1007703d8:     	mov	x0, x8
1007703dc:     	blr	x9
1007703e0:     	mov	x0, x20
1007703e4:     	stur	x0, [x29, #-0xb0]
1007703e8:     	stp	x26, x27, [sp, #0x28]
1007703ec:     	ldr	x20, [sp, #0x68]
1007703f0:     	stp	x20, x19, [sp, #0x18]
1007703f4:     	stp	x22, x21, [sp, #0x8]
1007703f8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007703fc:     	add	x1, x1, #0xbb8
100770400:     	str	x23, [sp]
100770404:     	mov	x0, x25
100770408:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10077040c:     	adrp	x28, 0x102600000 <__MergedGlobals.136+0xa38>
100770410:     	ldr	x0, [x28, #0xe98]
100770414:     	cmp	x25, x0
100770418:     	b.ne	0x10077043c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x280>
10077041c:     	ldr	x8, [x0]
100770420:     	subs	x8, x8, #0x1
100770424:     	str	x8, [x0]
100770428:     	b.ne	0x100770438 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x27c>
10077042c:     	ldr	x8, [x0, #0x8]
100770430:     	ldr	x8, [x8, #0x30]
100770434:     	blr	x8
100770438:     	str	xzr, [x28, #0xe98]
10077043c:     	ldr	x8, [x24, #0x38]
100770440:     	ldr	x9, [x8, #0x8]
100770444:     	ldp	x25, x9, [x9, #0x28]
100770448:     	str	x9, [x8, #0x8]
10077044c:     	mov	w8, #-0x1               ; =-1
100770450:     	str	w8, [x25, #0x40]
100770454:     	ldr	x0, [x25, #0x10]
100770458:     	cbz	x0, 0x100770470 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x2b4>
10077045c:     	str	xzr, [x25, #0x10]
100770460:     	ldr	x8, [x0]
100770464:     	subs	x8, x8, #0x1
100770468:     	str	x8, [x0]
10077046c:     	b.eq	0x100770948 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x78c>
100770470:     	ldr	x8, [x25]
100770474:     	subs	x8, x8, #0x1
100770478:     	str	x8, [x25]
10077047c:     	b.ne	0x100770490 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x2d4>
100770480:     	ldr	x8, [x25, #0x8]
100770484:     	ldr	x8, [x8, #0x30]
100770488:     	mov	x0, x25
10077048c:     	blr	x8
100770490:     	str	xzr, [x25, #0x88]
100770494:     	ldur	q0, [x29, #-0xc0]
100770498:     	str	q0, [sp, #0x70]
10077049c:     	ldur	x8, [x29, #-0xb0]
1007704a0:     	str	x8, [sp, #0x80]
1007704a4:     	stp	xzr, xzr, [x29, #-0xc0]
1007704a8:     	stur	xzr, [x29, #-0xb0]
1007704ac:     	cbz	x26, 0x1007704d0 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x314>
1007704b0:     	ldr	x8, [x26]
1007704b4:     	subs	x8, x8, #0x1
1007704b8:     	str	x8, [x26]
1007704bc:     	b.ne	0x1007704d0 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x314>
1007704c0:     	ldr	x8, [x26, #0x8]
1007704c4:     	ldr	x8, [x8, #0x30]
1007704c8:     	mov	x0, x26
1007704cc:     	blr	x8
1007704d0:     	cbz	x27, 0x1007704f4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x338>
1007704d4:     	ldr	x8, [x27]
1007704d8:     	subs	x8, x8, #0x1
1007704dc:     	str	x8, [x27]
1007704e0:     	b.ne	0x1007704f4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x338>
1007704e4:     	ldr	x8, [x27, #0x8]
1007704e8:     	ldr	x8, [x8, #0x30]
1007704ec:     	mov	x0, x27
1007704f0:     	blr	x8
1007704f4:     	ldr	q0, [sp, #0x70]
1007704f8:     	stur	q0, [x29, #-0xc0]
1007704fc:     	ldr	x8, [sp, #0x80]
100770500:     	stur	x8, [x29, #-0xb0]
100770504:     	ldr	x8, [x23]
100770508:     	subs	x8, x8, #0x1
10077050c:     	str	x8, [x23]
100770510:     	b.eq	0x100770614 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x458>
100770514:     	ldr	x8, [x22]
100770518:     	subs	x8, x8, #0x1
10077051c:     	str	x8, [x22]
100770520:     	b.eq	0x100770634 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x478>
100770524:     	ldr	x8, [x21]
100770528:     	subs	x8, x8, #0x1
10077052c:     	str	x8, [x21]
100770530:     	b.eq	0x100770654 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x498>
100770534:     	ldr	x8, [x20]
100770538:     	subs	x8, x8, #0x1
10077053c:     	str	x8, [x20]
100770540:     	b.eq	0x100770674 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x4b8>
100770544:     	ldr	x8, [x19]
100770548:     	subs	x8, x8, #0x1
10077054c:     	str	x8, [x19]
100770550:     	b.eq	0x100770694 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x4d8>
100770554:     	ldur	x8, [x29, #-0xb0]
100770558:     	ldp	x0, x20, [x24, #0x60]
10077055c:     	ldr	x19, [x24, #0x70]
100770560:     	ldur	q0, [x29, #-0xc0]
100770564:     	str	q0, [x24, #0x60]
100770568:     	str	x8, [x24, #0x70]
10077056c:     	cbz	x0, 0x10077058c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x3d0>
100770570:     	ldr	x8, [x0]
100770574:     	subs	x8, x8, #0x1
100770578:     	str	x8, [x0]
10077057c:     	b.ne	0x10077058c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x3d0>
100770580:     	ldr	x8, [x0, #0x8]
100770584:     	ldr	x8, [x8, #0x30]
100770588:     	blr	x8
10077058c:     	cbz	x20, 0x1007705b0 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x3f4>
100770590:     	ldr	x8, [x20]
100770594:     	subs	x8, x8, #0x1
100770598:     	str	x8, [x20]
10077059c:     	b.ne	0x1007705b0 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x3f4>
1007705a0:     	ldr	x8, [x20, #0x8]
1007705a4:     	ldr	x8, [x8, #0x30]
1007705a8:     	mov	x0, x20
1007705ac:     	blr	x8
1007705b0:     	mov	x28, #0x0               ; =0
1007705b4:     	cbz	x19, 0x1007705d8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x41c>
1007705b8:     	ldr	x8, [x19]
1007705bc:     	subs	x8, x8, #0x1
1007705c0:     	str	x8, [x19]
1007705c4:     	b.ne	0x1007705d8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x41c>
1007705c8:     	ldr	x8, [x19, #0x8]
1007705cc:     	ldr	x8, [x8, #0x30]
1007705d0:     	mov	x0, x19
1007705d4:     	blr	x8
1007705d8:     	ldur	x8, [x29, #-0x60]
1007705dc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007705e0:     	ldr	x9, [x9, #0x10]
1007705e4:     	ldr	x9, [x9]
1007705e8:     	cmp	x9, x8
1007705ec:     	b.ne	0x100771458 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x129c>
1007705f0:     	mov	x0, x28
1007705f4:     	ldp	x29, x30, [sp, #0x190]
1007705f8:     	ldp	x20, x19, [sp, #0x180]
1007705fc:     	ldp	x22, x21, [sp, #0x170]
100770600:     	ldp	x24, x23, [sp, #0x160]
100770604:     	ldp	x26, x25, [sp, #0x150]
100770608:     	ldp	x28, x27, [sp, #0x140]
10077060c:     	add	sp, sp, #0x1a0
100770610:     	ret
100770614:     	ldr	x8, [x23, #0x8]
100770618:     	ldr	x8, [x8, #0x30]
10077061c:     	mov	x0, x23
100770620:     	blr	x8
100770624:     	ldr	x8, [x22]
100770628:     	subs	x8, x8, #0x1
10077062c:     	str	x8, [x22]
100770630:     	b.ne	0x100770524 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x368>
100770634:     	ldr	x8, [x22, #0x8]
100770638:     	ldr	x8, [x8, #0x30]
10077063c:     	mov	x0, x22
100770640:     	blr	x8
100770644:     	ldr	x8, [x21]
100770648:     	subs	x8, x8, #0x1
10077064c:     	str	x8, [x21]
100770650:     	b.ne	0x100770534 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x378>
100770654:     	ldr	x8, [x21, #0x8]
100770658:     	ldr	x8, [x8, #0x30]
10077065c:     	mov	x0, x21
100770660:     	blr	x8
100770664:     	ldr	x8, [x20]
100770668:     	subs	x8, x8, #0x1
10077066c:     	str	x8, [x20]
100770670:     	b.ne	0x100770544 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x388>
100770674:     	ldr	x8, [x20, #0x8]
100770678:     	ldr	x8, [x8, #0x30]
10077067c:     	mov	x0, x20
100770680:     	blr	x8
100770684:     	ldr	x8, [x19]
100770688:     	subs	x8, x8, #0x1
10077068c:     	str	x8, [x19]
100770690:     	b.ne	0x100770554 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x398>
100770694:     	ldr	x8, [x19, #0x8]
100770698:     	ldr	x8, [x8, #0x30]
10077069c:     	mov	x0, x19
1007706a0:     	blr	x8
1007706a4:     	b	0x100770554 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x398>
1007706a8:     	bl	0x10076c33c <_module_var_accessor_backend$services$canvas_mcp_broker$bounded_json>
1007706ac:     	cbz	x0, 0x100771144 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xf88>
1007706b0:     	mov	x1, x0
1007706b4:     	mov	w8, #0x76               ; =118
1007706b8:     	str	w8, [x25, #0x28]
1007706bc:     	mov	x0, x24
1007706c0:     	mov	x2, x19
1007706c4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007706c8:     	cbz	x0, 0x100770968 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x7ac>
1007706cc:     	ldr	x8, [x0]
1007706d0:     	subs	x8, x8, #0x1
1007706d4:     	str	x8, [x0]
1007706d8:     	b.eq	0x100770998 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x7dc>
1007706dc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007706e0:     	ldr	x2, [x8, #0xf60]
1007706e4:     	mov	x0, x24
1007706e8:     	mov	x1, x23
1007706ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007706f0:     	cbz	x0, 0x1007709bc <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x800>
1007706f4:     	mov	x20, x0
1007706f8:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007706fc:     	add	x28, x28, #0xf78
100770700:     	ldr	x2, [x28, #0xb0]
100770704:     	mov	x0, x24
100770708:     	mov	x1, x20
10077070c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100770710:     	mov	x26, x0
100770714:     	cbz	x0, 0x1007709f0 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x834>
100770718:     	mov	w8, #0x77               ; =119
10077071c:     	str	w8, [x25, #0x28]
100770720:     	mov	x0, x24
100770724:     	mov	x1, x26
100770728:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10077072c:     	ldr	x8, [x26]
100770730:     	subs	x8, x8, #0x1
100770734:     	str	x8, [x26]
100770738:     	b.ne	0x10077075c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x5a0>
10077073c:     	ldr	x8, [x26, #0x8]
100770740:     	ldr	x8, [x8, #0x30]
100770744:     	mov	x27, x20
100770748:     	mov	x20, x0
10077074c:     	mov	x0, x26
100770750:     	blr	x8
100770754:     	mov	x0, x20
100770758:     	mov	x20, x27
10077075c:     	cbz	x0, 0x1007709fc <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x840>
100770760:     	stp	x20, x0, [sp, #0x50]
100770764:     	ldr	x2, [x28, #0xb8]
100770768:     	mov	x0, x24
10077076c:     	mov	x1, x20
100770770:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100770774:     	cbz	x0, 0x100770a28 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x86c>
100770778:     	mov	x20, x0
10077077c:     	mov	w8, #0x78               ; =120
100770780:     	str	w8, [x25, #0x28]
100770784:     	stp	x22, x21, [x29, #-0x80]
100770788:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077078c:     	ldr	x2, [x8, #0xc8]
100770790:     	sub	x3, x29, #0x80
100770794:     	mov	x0, x24
100770798:     	mov	x1, x23
10077079c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1007707a0:     	mov	x26, x0
1007707a4:     	str	x20, [sp, #0x60]
1007707a8:     	cbz	x0, 0x100770a58 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x89c>
1007707ac:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007707b0:     	ldr	x2, [x8, #0x98]
1007707b4:     	mov	x0, x24
1007707b8:     	mov	x1, x26
1007707bc:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
1007707c0:     	mov	x27, x0
1007707c4:     	cbz	x0, 0x100770a80 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x8c4>
1007707c8:     	ldr	x2, [x28, #0x160]
1007707cc:     	mov	x0, x24
1007707d0:     	mov	x1, x27
1007707d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007707d8:     	mov	x28, x0
1007707dc:     	ldr	x8, [x27]
1007707e0:     	subs	x8, x8, #0x1
1007707e4:     	str	x8, [x27]
1007707e8:     	b.ne	0x1007707fc <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x640>
1007707ec:     	ldr	x8, [x27, #0x8]
1007707f0:     	ldr	x8, [x8, #0x30]
1007707f4:     	mov	x0, x27
1007707f8:     	blr	x8
1007707fc:     	cbz	x28, 0x100770a7c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x8c0>
100770800:     	mov	w8, #0x79               ; =121
100770804:     	str	w8, [x25, #0x28]
100770808:     	mov	x0, x24
10077080c:     	mov	x1, x28
100770810:     	ldr	x2, [sp, #0x68]
100770814:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100770818:     	mov	x27, x0
10077081c:     	ldr	x8, [x28]
100770820:     	subs	x8, x8, #0x1
100770824:     	str	x8, [x28]
100770828:     	b.ne	0x10077083c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x680>
10077082c:     	ldr	x8, [x28, #0x8]
100770830:     	ldr	x8, [x8, #0x30]
100770834:     	mov	x0, x28
100770838:     	blr	x8
10077083c:     	cbz	x27, 0x100770a80 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x8c4>
100770840:     	mov	x0, x27
100770844:     	bl	0x100768360 <_CHECK_IF_TRUE>
100770848:     	cbz	w0, 0x100770ea4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xce8>
10077084c:     	cmn	w0, #0x1
100770850:     	b.eq	0x100771124 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xf68>
100770854:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100770858:     	ldr	x2, [x8, #0x120]
10077085c:     	mov	x0, x24
100770860:     	mov	x1, x27
100770864:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
100770868:     	cbz	x0, 0x100771124 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xf68>
10077086c:     	mov	x28, x0
100770870:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100770874:     	ldr	x1, [x8, #0x170]
100770878:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10077087c:     	ldr	x8, [x28]
100770880:     	subs	x8, x8, #0x1
100770884:     	str	x8, [x28]
100770888:     	b.ne	0x1007708a4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x6e8>
10077088c:     	ldr	x8, [x28, #0x8]
100770890:     	ldr	x8, [x8, #0x30]
100770894:     	mov	x20, x0
100770898:     	mov	x0, x28
10077089c:     	blr	x8
1007708a0:     	mov	x0, x20
1007708a4:     	cmp	w0, #0x1
1007708a8:     	b.eq	0x1007710d4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xf18>
1007708ac:     	cmn	w0, #0x1
1007708b0:     	b.eq	0x100771124 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xf68>
1007708b4:     	cmp	w0, #0x1
1007708b8:     	b.ne	0x100770ea4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xce8>
1007708bc:     	adrp	x20, 0x102600000 <__MergedGlobals.136+0xa38>
1007708c0:     	add	x20, x20, #0xfd8
1007708c4:     	ldr	x1, [x20, #0xe8]
1007708c8:     	mov	x0, x24
1007708cc:     	bl	0x10240e0dc <_DICT_COPY>
1007708d0:     	mov	x28, x0
1007708d4:     	mov	w8, #0x77               ; =119
1007708d8:     	str	w8, [x25, #0x28]
1007708dc:     	ldr	x2, [x20]
1007708e0:     	mov	x0, x24
1007708e4:     	ldr	x1, [sp, #0x60]
1007708e8:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1007708ec:     	cbz	x0, 0x1007712c4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x1108>
1007708f0:     	ldr	x8, [x0]
1007708f4:     	subs	x8, x8, #0x1
1007708f8:     	str	x8, [x0]
1007708fc:     	ldr	x20, [sp, #0x50]
100770900:     	b.eq	0x1007712e8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x112c>
100770904:     	ldr	x8, [x20]
100770908:     	subs	x8, x8, #0x1
10077090c:     	str	x8, [x20]
100770910:     	b.eq	0x100771304 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x1148>
100770914:     	ldr	x0, [sp, #0x58]
100770918:     	ldr	x8, [x0]
10077091c:     	subs	x8, x8, #0x1
100770920:     	str	x8, [x0]
100770924:     	b.eq	0x100771328 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x116c>
100770928:     	ldr	x0, [sp, #0x60]
10077092c:     	ldr	x8, [x0]
100770930:     	subs	x8, x8, #0x1
100770934:     	str	x8, [x0]
100770938:     	b.eq	0x100771348 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x118c>
10077093c:     	ldr	x0, [x24, #0x38]
100770940:     	bl	0x100765d54 <_popFrameStack>
100770944:     	b	0x100770f98 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xddc>
100770948:     	ldr	x8, [x0, #0x8]
10077094c:     	ldr	x8, [x8, #0x30]
100770950:     	blr	x8
100770954:     	ldr	x8, [x25]
100770958:     	subs	x8, x8, #0x1
10077095c:     	str	x8, [x25]
100770960:     	b.ne	0x100770490 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x2d4>
100770964:     	b	0x100770480 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x2c4>
100770968:     	mov	x27, #0x0               ; =0
10077096c:     	mov	x26, #0x0               ; =0
100770970:     	ldr	q0, [x24, #0x60]
100770974:     	stur	q0, [x29, #-0xc0]
100770978:     	ldr	x8, [x24, #0x70]
10077097c:     	stur	x8, [x29, #-0xb0]
100770980:     	stp	xzr, xzr, [x24, #0x68]
100770984:     	str	xzr, [x24, #0x60]
100770988:     	mov	w28, #0x76              ; =118
10077098c:     	mov	x20, x8
100770990:     	cbnz	x8, 0x100770330 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x174>
100770994:     	b	0x1007703a8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x1ec>
100770998:     	ldr	x8, [x0, #0x8]
10077099c:     	ldr	x8, [x8, #0x30]
1007709a0:     	blr	x8
1007709a4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007709a8:     	ldr	x2, [x8, #0xf60]
1007709ac:     	mov	x0, x24
1007709b0:     	mov	x1, x23
1007709b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007709b8:     	cbnz	x0, 0x1007706f4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x538>
1007709bc:     	mov	x26, #0x0               ; =0
1007709c0:     	mov	x27, #0x0               ; =0
1007709c4:     	ldr	q0, [x24, #0x60]
1007709c8:     	stur	q0, [x29, #-0xc0]
1007709cc:     	ldr	x8, [x24, #0x70]
1007709d0:     	stur	x8, [x29, #-0xb0]
1007709d4:     	stp	xzr, xzr, [x24, #0x68]
1007709d8:     	str	xzr, [x24, #0x60]
1007709dc:     	str	x8, [sp, #0xa0]
1007709e0:     	ldur	q0, [x29, #-0xc0]
1007709e4:     	str	q0, [sp, #0x90]
1007709e8:     	mov	w28, #0x77              ; =119
1007709ec:     	b	0x100770d90 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xbd4>
1007709f0:     	mov	x10, #0x0               ; =0
1007709f4:     	mov	x27, #0x0               ; =0
1007709f8:     	b	0x100770a08 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x84c>
1007709fc:     	mov	x10, #0x0               ; =0
100770a00:     	mov	x27, #0x0               ; =0
100770a04:     	mov	x26, #0x0               ; =0
100770a08:     	ldr	q0, [x24, #0x60]
100770a0c:     	stur	q0, [x29, #-0xc0]
100770a10:     	ldr	x8, [x24, #0x70]
100770a14:     	stur	x8, [x29, #-0xb0]
100770a18:     	stp	xzr, xzr, [x24, #0x68]
100770a1c:     	str	xzr, [x24, #0x60]
100770a20:     	mov	w28, #0x77              ; =119
100770a24:     	b	0x100770cd0 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xb14>
100770a28:     	mov	x10, #0x0               ; =0
100770a2c:     	mov	x27, #0x0               ; =0
100770a30:     	mov	x26, #0x0               ; =0
100770a34:     	ldr	q0, [x24, #0x60]
100770a38:     	stur	q0, [x29, #-0xc0]
100770a3c:     	ldr	x8, [x24, #0x70]
100770a40:     	stur	x8, [x29, #-0xb0]
100770a44:     	stp	xzr, xzr, [x24, #0x68]
100770a48:     	str	xzr, [x24, #0x60]
100770a4c:     	mov	w28, #0x77              ; =119
100770a50:     	ldp	x20, x0, [sp, #0x50]
100770a54:     	b	0x100770cd0 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xb14>
100770a58:     	mov	x27, #0x0               ; =0
100770a5c:     	ldr	q0, [x24, #0x60]
100770a60:     	stur	q0, [x29, #-0xc0]
100770a64:     	ldr	x8, [x24, #0x70]
100770a68:     	stur	x8, [x29, #-0xb0]
100770a6c:     	stp	xzr, xzr, [x24, #0x68]
100770a70:     	str	xzr, [x24, #0x60]
100770a74:     	mov	w1, #0x78               ; =120
100770a78:     	b	0x100770a9c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x8e0>
100770a7c:     	mov	x27, #0x0               ; =0
100770a80:     	ldr	q0, [x24, #0x60]
100770a84:     	stur	q0, [x29, #-0xc0]
100770a88:     	ldr	x8, [x24, #0x70]
100770a8c:     	stur	x8, [x29, #-0xb0]
100770a90:     	stp	xzr, xzr, [x24, #0x68]
100770a94:     	str	xzr, [x24, #0x60]
100770a98:     	mov	w1, #0x79               ; =121
100770a9c:     	ldur	q0, [x29, #-0xc0]
100770aa0:     	stur	q0, [x29, #-0x80]
100770aa4:     	ldur	x8, [x29, #-0xb0]
100770aa8:     	stur	x8, [x29, #-0x70]
100770aac:     	stp	xzr, xzr, [x29, #-0xb8]
100770ab0:     	stur	xzr, [x29, #-0xc0]
100770ab4:     	ldr	x28, [x24, #0x140]
100770ab8:     	cbz	x28, 0x100770ac8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x90c>
100770abc:     	ldr	x8, [x28]
100770ac0:     	add	x8, x8, #0x1
100770ac4:     	str	x8, [x28]
100770ac8:     	ldur	x20, [x29, #-0x70]
100770acc:     	mov	x0, x25
100770ad0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100770ad4:     	cbz	x20, 0x100770ae8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x92c>
100770ad8:     	str	x20, [x0, #0x10]
100770adc:     	ldr	x8, [x20]
100770ae0:     	add	x8, x8, #0x1
100770ae4:     	str	x8, [x20]
100770ae8:     	ldur	x8, [x29, #-0x70]
100770aec:     	cbz	x8, 0x100770b18 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x95c>
100770af0:     	ldr	x9, [x8]
100770af4:     	subs	x9, x9, #0x1
100770af8:     	str	x9, [x8]
100770afc:     	b.ne	0x100770b18 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x95c>
100770b00:     	ldr	x9, [x8, #0x8]
100770b04:     	ldr	x9, [x9, #0x30]
100770b08:     	mov	x20, x0
100770b0c:     	mov	x0, x8
100770b10:     	blr	x9
100770b14:     	mov	x0, x20
100770b18:     	stur	x0, [x29, #-0x70]
100770b1c:     	sub	x1, x29, #0x80
100770b20:     	mov	x0, x24
100770b24:     	bl	0x1007694c4 <_PUBLISH_CURRENT_EXCEPTION>
100770b28:     	ldr	x8, [x24, #0x140]
100770b2c:     	ldr	x1, [x8, #0x8]
100770b30:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100770b34:     	ldr	x8, [x8, #0xc0]
100770b38:     	ldr	x2, [x8]
100770b3c:     	mov	x0, x24
100770b40:     	bl	0x100769604 <_EXCEPTION_MATCH_BOOL>
100770b44:     	str	w0, [sp, #0x40]
100770b48:     	str	x28, [sp, #0x48]
100770b4c:     	cbz	w0, 0x100770bf8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xa3c>
100770b50:     	ldr	x8, [x24, #0x140]
100770b54:     	ldr	x9, [x8, #0x8]
100770b58:     	ldr	x10, [x8, #0x28]
100770b5c:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100770b60:     	ldr	x28, [x28, #0x388]
100770b64:     	cmp	x10, #0x0
100770b68:     	csel	x10, x28, x10, eq
100770b6c:     	mov	w11, #0x77              ; =119
100770b70:     	str	w11, [x25, #0x28]
100770b74:     	stp	x9, x8, [x29, #-0xa0]
100770b78:     	stur	x10, [x29, #-0x90]
100770b7c:     	sub	x2, x29, #0xa0
100770b80:     	mov	x0, x24
100770b84:     	ldr	x1, [sp, #0x60]
100770b88:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100770b8c:     	ldr	x20, [sp, #0x50]
100770b90:     	cbz	x0, 0x100770bd4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xa18>
100770b94:     	str	x0, [sp, #0x38]
100770b98:     	bl	0x100768360 <_CHECK_IF_TRUE>
100770b9c:     	mov	x9, x0
100770ba0:     	ldr	x0, [sp, #0x38]
100770ba4:     	ldr	x8, [x0]
100770ba8:     	subs	x8, x8, #0x1
100770bac:     	str	x8, [x0]
100770bb0:     	b.ne	0x100770bc8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xa0c>
100770bb4:     	ldr	x8, [x0, #0x8]
100770bb8:     	ldr	x8, [x8, #0x30]
100770bbc:     	str	w9, [sp, #0x38]
100770bc0:     	blr	x8
100770bc4:     	ldr	w9, [sp, #0x38]
100770bc8:     	cbz	w9, 0x100770c20 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xa64>
100770bcc:     	cmn	w9, #0x1
100770bd0:     	b.ne	0x100770df4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xc38>
100770bd4:     	ldr	q0, [x24, #0x60]
100770bd8:     	stur	q0, [x29, #-0xc0]
100770bdc:     	ldr	x8, [x24, #0x70]
100770be0:     	stur	x8, [x29, #-0xb0]
100770be4:     	stp	xzr, xzr, [x24, #0x68]
100770be8:     	str	xzr, [x24, #0x60]
100770bec:     	mov	w28, #0x77              ; =119
100770bf0:     	ldr	x10, [sp, #0x60]
100770bf4:     	b	0x100770c54 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xa98>
100770bf8:     	sub	x1, x29, #0xc0
100770bfc:     	mov	x0, x24
100770c00:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100770c04:     	ldr	x10, [sp, #0x60]
100770c08:     	ldr	x20, [sp, #0x50]
100770c0c:     	tbz	w0, #0x0, 0x100771434 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x1278>
100770c10:     	mov	w28, #0x0               ; =0
100770c14:     	ldur	x8, [x29, #-0xb0]
100770c18:     	cbnz	x8, 0x100770c40 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xa84>
100770c1c:     	b	0x100770c54 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xa98>
100770c20:     	sub	x1, x29, #0xc0
100770c24:     	mov	x0, x24
100770c28:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100770c2c:     	tbz	w0, #0x0, 0x100771444 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x1288>
100770c30:     	mov	w28, #0x0               ; =0
100770c34:     	ldr	x10, [sp, #0x60]
100770c38:     	ldur	x8, [x29, #-0xb0]
100770c3c:     	cbz	x8, 0x100770c54 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xa98>
100770c40:     	ldr	x9, [x8, #0x18]
100770c44:     	cmp	x9, x25
100770c48:     	b.ne	0x100770c54 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xa98>
100770c4c:     	ldr	w8, [x8, #0x24]
100770c50:     	str	w8, [x25, #0x28]
100770c54:     	ldur	q0, [x29, #-0xc0]
100770c58:     	stur	q0, [x29, #-0xa0]
100770c5c:     	ldur	x8, [x29, #-0xb0]
100770c60:     	stur	x8, [x29, #-0x90]
100770c64:     	stp	xzr, xzr, [x29, #-0xb8]
100770c68:     	stur	xzr, [x29, #-0xc0]
100770c6c:     	ldr	x0, [x24, #0x140]
100770c70:     	ldr	x8, [sp, #0x48]
100770c74:     	str	x8, [x24, #0x140]
100770c78:     	cbz	x0, 0x100770c9c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xae0>
100770c7c:     	ldr	x8, [x0]
100770c80:     	subs	x8, x8, #0x1
100770c84:     	str	x8, [x0]
100770c88:     	b.ne	0x100770c9c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xae0>
100770c8c:     	ldr	x8, [x0, #0x8]
100770c90:     	ldr	x8, [x8, #0x30]
100770c94:     	blr	x8
100770c98:     	ldr	x10, [sp, #0x60]
100770c9c:     	ldur	q0, [x29, #-0xa0]
100770ca0:     	str	q0, [sp, #0xb0]
100770ca4:     	ldur	x8, [x29, #-0x90]
100770ca8:     	str	x8, [sp, #0xc0]
100770cac:     	stp	xzr, xzr, [x29, #-0xb8]
100770cb0:     	stur	xzr, [x29, #-0xc0]
100770cb4:     	ldr	w8, [sp, #0x40]
100770cb8:     	cbz	w8, 0x100770dac <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xbf0>
100770cbc:     	ldur	q0, [x29, #-0xa0]
100770cc0:     	stur	q0, [x29, #-0xc0]
100770cc4:     	ldur	x8, [x29, #-0x90]
100770cc8:     	stur	x8, [x29, #-0xb0]
100770ccc:     	ldr	x0, [sp, #0x58]
100770cd0:     	ldur	q0, [x29, #-0xc0]
100770cd4:     	str	q0, [sp, #0x90]
100770cd8:     	ldur	x8, [x29, #-0xb0]
100770cdc:     	str	x8, [sp, #0xa0]
100770ce0:     	stp	xzr, xzr, [x29, #-0xb8]
100770ce4:     	stur	xzr, [x29, #-0xc0]
100770ce8:     	ldr	x8, [x20]
100770cec:     	subs	x8, x8, #0x1
100770cf0:     	str	x8, [x20]
100770cf4:     	b.ne	0x100770d44 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xb88>
100770cf8:     	ldr	x8, [x20, #0x8]
100770cfc:     	ldr	x8, [x8, #0x30]
100770d00:     	mov	x9, x20
100770d04:     	mov	x20, x0
100770d08:     	mov	x0, x9
100770d0c:     	str	x26, [sp, #0x48]
100770d10:     	mov	x26, x27
100770d14:     	mov	x27, x23
100770d18:     	mov	x23, x22
100770d1c:     	mov	x22, x21
100770d20:     	mov	x21, x10
100770d24:     	blr	x8
100770d28:     	mov	x10, x21
100770d2c:     	mov	x21, x22
100770d30:     	mov	x22, x23
100770d34:     	mov	x23, x27
100770d38:     	mov	x27, x26
100770d3c:     	ldr	x26, [sp, #0x48]
100770d40:     	mov	x0, x20
100770d44:     	cbz	x0, 0x100770d6c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xbb0>
100770d48:     	ldr	x8, [x0]
100770d4c:     	subs	x8, x8, #0x1
100770d50:     	str	x8, [x0]
100770d54:     	b.ne	0x100770d6c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xbb0>
100770d58:     	ldr	x8, [x0, #0x8]
100770d5c:     	ldr	x8, [x8, #0x30]
100770d60:     	mov	x20, x10
100770d64:     	blr	x8
100770d68:     	mov	x10, x20
100770d6c:     	cbz	x10, 0x100770d90 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xbd4>
100770d70:     	ldr	x8, [x10]
100770d74:     	subs	x8, x8, #0x1
100770d78:     	str	x8, [x10]
100770d7c:     	b.ne	0x100770d90 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xbd4>
100770d80:     	ldr	x8, [x10, #0x8]
100770d84:     	ldr	x8, [x8, #0x30]
100770d88:     	mov	x0, x10
100770d8c:     	blr	x8
100770d90:     	ldr	q0, [sp, #0x90]
100770d94:     	stur	q0, [x29, #-0xc0]
100770d98:     	ldr	x8, [sp, #0xa0]
100770d9c:     	stur	x8, [x29, #-0xb0]
100770da0:     	mov	x20, x8
100770da4:     	cbnz	x8, 0x100770330 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x174>
100770da8:     	b	0x1007703a8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x1ec>
100770dac:     	mov	w8, #0x77               ; =119
100770db0:     	str	w8, [x25, #0x28]
100770db4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100770db8:     	ldr	x2, [x8, #0xfd8]
100770dbc:     	mov	x0, x24
100770dc0:     	mov	x1, x10
100770dc4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100770dc8:     	cbz	x0, 0x100770e74 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xcb8>
100770dcc:     	ldr	x8, [x0]
100770dd0:     	subs	x8, x8, #0x1
100770dd4:     	str	x8, [x0]
100770dd8:     	ldr	x10, [sp, #0x60]
100770ddc:     	b.ne	0x100770cbc <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xb00>
100770de0:     	ldr	x8, [x0, #0x8]
100770de4:     	ldr	x8, [x8, #0x30]
100770de8:     	blr	x8
100770dec:     	ldr	x10, [sp, #0x60]
100770df0:     	b	0x100770cbc <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xb00>
100770df4:     	ldr	x0, [x24, #0x140]
100770df8:     	ldr	x8, [sp, #0x48]
100770dfc:     	str	x8, [x24, #0x140]
100770e00:     	cbz	x0, 0x100770e20 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xc64>
100770e04:     	ldr	x8, [x0]
100770e08:     	subs	x8, x8, #0x1
100770e0c:     	str	x8, [x0]
100770e10:     	b.ne	0x100770e20 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xc64>
100770e14:     	ldr	x8, [x0, #0x8]
100770e18:     	ldr	x8, [x8, #0x30]
100770e1c:     	blr	x8
100770e20:     	ldr	x0, [x24, #0x38]
100770e24:     	bl	0x100765d54 <_popFrameStack>
100770e28:     	ldr	x8, [x20]
100770e2c:     	subs	x8, x8, #0x1
100770e30:     	str	x8, [x20]
100770e34:     	b.eq	0x100770f38 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xd7c>
100770e38:     	ldr	x0, [sp, #0x58]
100770e3c:     	ldr	x8, [x0]
100770e40:     	subs	x8, x8, #0x1
100770e44:     	str	x8, [x0]
100770e48:     	b.eq	0x100770f5c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xda0>
100770e4c:     	ldr	x0, [sp, #0x60]
100770e50:     	ldr	x8, [x0]
100770e54:     	subs	x8, x8, #0x1
100770e58:     	str	x8, [x0]
100770e5c:     	b.eq	0x100770f7c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xdc0>
100770e60:     	ldr	x8, [x28]
100770e64:     	add	x8, x8, #0x1
100770e68:     	str	x8, [x28]
100770e6c:     	cbnz	x26, 0x100770f98 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xddc>
100770e70:     	b	0x100770fb8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xdfc>
100770e74:     	ldr	q0, [x24, #0x60]
100770e78:     	stur	q0, [x29, #-0xc0]
100770e7c:     	ldr	x8, [x24, #0x70]
100770e80:     	stur	x8, [x29, #-0xb0]
100770e84:     	stp	xzr, xzr, [x24, #0x68]
100770e88:     	str	xzr, [x24, #0x60]
100770e8c:     	add	x0, sp, #0xb0
100770e90:     	bl	0x100769728 <_RELEASE_ERROR_OCCURRED_STATE>
100770e94:     	mov	w28, #0x77              ; =119
100770e98:     	ldr	x0, [sp, #0x58]
100770e9c:     	ldr	x10, [sp, #0x60]
100770ea0:     	b	0x100770cd0 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xb14>
100770ea4:     	mov	x0, x27
100770ea8:     	bl	0x100768360 <_CHECK_IF_TRUE>
100770eac:     	cbz	w0, 0x100771098 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xedc>
100770eb0:     	cmn	w0, #0x1
100770eb4:     	b.eq	0x100770f18 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xd5c>
100770eb8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100770ebc:     	ldr	x2, [x8, #0x120]
100770ec0:     	mov	x0, x24
100770ec4:     	mov	x1, x27
100770ec8:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
100770ecc:     	cbz	x0, 0x100770f18 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xd5c>
100770ed0:     	mov	x28, x0
100770ed4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100770ed8:     	ldr	x1, [x8, #0x118]
100770edc:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
100770ee0:     	ldr	x8, [x28]
100770ee4:     	subs	x8, x8, #0x1
100770ee8:     	str	x8, [x28]
100770eec:     	b.ne	0x100770f08 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xd4c>
100770ef0:     	ldr	x8, [x28, #0x8]
100770ef4:     	ldr	x8, [x8, #0x30]
100770ef8:     	str	w0, [sp, #0x48]
100770efc:     	mov	x0, x28
100770f00:     	blr	x8
100770f04:     	ldr	w0, [sp, #0x48]
100770f08:     	cmp	w0, #0x1
100770f0c:     	b.eq	0x100771098 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xedc>
100770f10:     	cmn	w0, #0x1
100770f14:     	b.ne	0x100771170 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xfb4>
100770f18:     	ldr	q0, [x24, #0x60]
100770f1c:     	stur	q0, [x29, #-0xc0]
100770f20:     	ldr	x8, [x24, #0x70]
100770f24:     	stur	x8, [x29, #-0xb0]
100770f28:     	stp	xzr, xzr, [x24, #0x68]
100770f2c:     	str	xzr, [x24, #0x60]
100770f30:     	mov	w1, #0x7c               ; =124
100770f34:     	b	0x100770a9c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x8e0>
100770f38:     	ldr	x8, [x20, #0x8]
100770f3c:     	ldr	x8, [x8, #0x30]
100770f40:     	mov	x0, x20
100770f44:     	blr	x8
100770f48:     	ldr	x0, [sp, #0x58]
100770f4c:     	ldr	x8, [x0]
100770f50:     	subs	x8, x8, #0x1
100770f54:     	str	x8, [x0]
100770f58:     	b.ne	0x100770e4c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xc90>
100770f5c:     	ldr	x8, [x0, #0x8]
100770f60:     	ldr	x8, [x8, #0x30]
100770f64:     	blr	x8
100770f68:     	ldr	x0, [sp, #0x60]
100770f6c:     	ldr	x8, [x0]
100770f70:     	subs	x8, x8, #0x1
100770f74:     	str	x8, [x0]
100770f78:     	b.ne	0x100770e60 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xca4>
100770f7c:     	ldr	x8, [x0, #0x8]
100770f80:     	ldr	x8, [x8, #0x30]
100770f84:     	blr	x8
100770f88:     	ldr	x8, [x28]
100770f8c:     	add	x8, x8, #0x1
100770f90:     	str	x8, [x28]
100770f94:     	cbz	x26, 0x100770fb8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xdfc>
100770f98:     	ldr	x8, [x26]
100770f9c:     	subs	x8, x8, #0x1
100770fa0:     	str	x8, [x26]
100770fa4:     	b.ne	0x100770fb8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xdfc>
100770fa8:     	ldr	x8, [x26, #0x8]
100770fac:     	ldr	x8, [x8, #0x30]
100770fb0:     	mov	x0, x26
100770fb4:     	blr	x8
100770fb8:     	cbz	x27, 0x100770fdc <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xe20>
100770fbc:     	ldr	x8, [x27]
100770fc0:     	subs	x8, x8, #0x1
100770fc4:     	str	x8, [x27]
100770fc8:     	b.ne	0x100770fdc <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xe20>
100770fcc:     	ldr	x8, [x27, #0x8]
100770fd0:     	ldr	x8, [x8, #0x30]
100770fd4:     	mov	x0, x27
100770fd8:     	blr	x8
100770fdc:     	ldr	x8, [x23]
100770fe0:     	subs	x8, x8, #0x1
100770fe4:     	str	x8, [x23]
100770fe8:     	b.eq	0x100771024 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xe68>
100770fec:     	ldr	x8, [x22]
100770ff0:     	subs	x8, x8, #0x1
100770ff4:     	str	x8, [x22]
100770ff8:     	b.eq	0x100771044 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xe88>
100770ffc:     	ldr	x8, [x21]
100771000:     	subs	x8, x8, #0x1
100771004:     	str	x8, [x21]
100771008:     	b.eq	0x100771064 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xea8>
10077100c:     	ldr	x0, [sp, #0x68]
100771010:     	ldr	x8, [x0]
100771014:     	subs	x8, x8, #0x1
100771018:     	str	x8, [x0]
10077101c:     	b.ne	0x1007705b8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x3fc>
100771020:     	b	0x100771088 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xecc>
100771024:     	ldr	x8, [x23, #0x8]
100771028:     	ldr	x8, [x8, #0x30]
10077102c:     	mov	x0, x23
100771030:     	blr	x8
100771034:     	ldr	x8, [x22]
100771038:     	subs	x8, x8, #0x1
10077103c:     	str	x8, [x22]
100771040:     	b.ne	0x100770ffc <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xe40>
100771044:     	ldr	x8, [x22, #0x8]
100771048:     	ldr	x8, [x8, #0x30]
10077104c:     	mov	x0, x22
100771050:     	blr	x8
100771054:     	ldr	x8, [x21]
100771058:     	subs	x8, x8, #0x1
10077105c:     	str	x8, [x21]
100771060:     	b.ne	0x10077100c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xe50>
100771064:     	ldr	x8, [x21, #0x8]
100771068:     	ldr	x8, [x8, #0x30]
10077106c:     	mov	x0, x21
100771070:     	blr	x8
100771074:     	ldr	x0, [sp, #0x68]
100771078:     	ldr	x8, [x0]
10077107c:     	subs	x8, x8, #0x1
100771080:     	str	x8, [x0]
100771084:     	b.ne	0x1007705b8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x3fc>
100771088:     	ldr	x8, [x0, #0x8]
10077108c:     	ldr	x8, [x8, #0x30]
100771090:     	blr	x8
100771094:     	b	0x1007705b8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x3fc>
100771098:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077109c:     	ldr	x2, [x8, #0x180]
1007710a0:     	mov	w8, #0x7d               ; =125
1007710a4:     	str	w8, [x25, #0x28]
1007710a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007710ac:     	ldr	x8, [x8, #0x1e8]
1007710b0:     	ldr	x1, [x8]
1007710b4:     	mov	x0, x24
1007710b8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007710bc:     	stur	x0, [x29, #-0xc0]
1007710c0:     	sub	x1, x29, #0xc0
1007710c4:     	mov	x0, x24
1007710c8:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007710cc:     	mov	w1, #0x7d               ; =125
1007710d0:     	b	0x100770a9c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x8e0>
1007710d4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007710d8:     	ldr	x2, [x8, #0x178]
1007710dc:     	mov	x0, x24
1007710e0:     	mov	x1, x27
1007710e4:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
1007710e8:     	cbz	x0, 0x100771124 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xf68>
1007710ec:     	mov	x28, x0
1007710f0:     	mov	x1, x19
1007710f4:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
1007710f8:     	ldr	x8, [x28]
1007710fc:     	subs	x8, x8, #0x1
100771100:     	str	x8, [x28]
100771104:     	b.ne	0x1007708ac <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x6f0>
100771108:     	ldr	x8, [x28, #0x8]
10077110c:     	ldr	x8, [x8, #0x30]
100771110:     	mov	x20, x0
100771114:     	mov	x0, x28
100771118:     	blr	x8
10077111c:     	mov	x0, x20
100771120:     	b	0x1007708ac <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x6f0>
100771124:     	ldr	q0, [x24, #0x60]
100771128:     	stur	q0, [x29, #-0xc0]
10077112c:     	ldr	x8, [x24, #0x70]
100771130:     	stur	x8, [x29, #-0xb0]
100771134:     	stp	xzr, xzr, [x24, #0x68]
100771138:     	str	xzr, [x24, #0x60]
10077113c:     	mov	w1, #0x7a               ; =122
100771140:     	b	0x100770a9c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x8e0>
100771144:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100771148:     	ldr	x2, [x8, #0x58]
10077114c:     	sub	x1, x29, #0xc0
100771150:     	mov	x0, x24
100771154:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100771158:     	mov	x27, #0x0               ; =0
10077115c:     	mov	x26, #0x0               ; =0
100771160:     	mov	w28, #0x76              ; =118
100771164:     	ldur	x20, [x29, #-0xb0]
100771168:     	cbnz	x20, 0x100770330 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x174>
10077116c:     	b	0x1007703a8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x1ec>
100771170:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100771174:     	ldr	x2, [x8, #0x70]
100771178:     	mov	x0, x24
10077117c:     	mov	x1, x27
100771180:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100771184:     	str	x0, [sp, #0x40]
100771188:     	cbz	x0, 0x100771358 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x119c>
10077118c:     	str	x26, [sp, #0x48]
100771190:     	mov	x26, x23
100771194:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100771198:     	ldr	x23, [x8, #0x170]
10077119c:     	bl	0x10076c17c <_module_var_accessor_backend$services$canvas_mcp_broker$copy>
1007711a0:     	cbz	x0, 0x10077145c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x12a0>
1007711a4:     	mov	x1, x0
1007711a8:     	mov	w20, #0x7e              ; =126
1007711ac:     	str	w20, [x25, #0x28]
1007711b0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007711b4:     	ldr	x2, [x8, #0x50]
1007711b8:     	mov	x0, x24
1007711bc:     	mov	x3, x19
1007711c0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007711c4:     	cbz	x0, 0x100771378 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x11bc>
1007711c8:     	mov	x28, x0
1007711cc:     	str	w20, [x25, #0x28]
1007711d0:     	stp	x23, x0, [x29, #-0x80]
1007711d4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007711d8:     	ldr	x3, [x8, #0x188]
1007711dc:     	sub	x2, x29, #0x80
1007711e0:     	mov	x0, x24
1007711e4:     	ldr	x20, [sp, #0x40]
1007711e8:     	mov	x1, x20
1007711ec:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
1007711f0:     	mov	x23, x0
1007711f4:     	ldr	x8, [x20]
1007711f8:     	subs	x8, x8, #0x1
1007711fc:     	str	x8, [x20]
100771200:     	b.eq	0x1007713d8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x121c>
100771204:     	ldr	x8, [x28]
100771208:     	subs	x8, x8, #0x1
10077120c:     	str	x8, [x28]
100771210:     	b.eq	0x1007713f8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x123c>
100771214:     	cbz	x23, 0x10077140c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x1250>
100771218:     	ldr	x8, [x23]
10077121c:     	subs	x8, x8, #0x1
100771220:     	str	x8, [x23]
100771224:     	b.ne	0x100771238 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x107c>
100771228:     	ldr	x8, [x23, #0x8]
10077122c:     	ldr	x8, [x8, #0x30]
100771230:     	mov	x0, x23
100771234:     	blr	x8
100771238:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10077123c:     	ldr	x2, [x8, #0xf60]
100771240:     	mov	x0, x24
100771244:     	mov	x1, x26
100771248:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10077124c:     	cbz	x0, 0x1007713b8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x11fc>
100771250:     	mov	x28, x0
100771254:     	mov	w8, #0x7f               ; =127
100771258:     	str	w8, [x25, #0x28]
10077125c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100771260:     	ldr	x2, [x8, #0xa0]
100771264:     	mov	x0, x24
100771268:     	mov	x1, x28
10077126c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100771270:     	mov	x20, x0
100771274:     	ldr	x8, [x28]
100771278:     	subs	x8, x8, #0x1
10077127c:     	str	x8, [x28]
100771280:     	b.ne	0x100771294 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x10d8>
100771284:     	ldr	x8, [x28, #0x8]
100771288:     	ldr	x8, [x8, #0x30]
10077128c:     	mov	x0, x28
100771290:     	blr	x8
100771294:     	cbz	x20, 0x1007713b8 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x11fc>
100771298:     	ldr	x8, [x20]
10077129c:     	subs	x8, x8, #0x1
1007712a0:     	str	x8, [x20]
1007712a4:     	mov	x23, x26
1007712a8:     	ldr	x26, [sp, #0x48]
1007712ac:     	b.ne	0x1007708bc <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x700>
1007712b0:     	ldr	x8, [x20, #0x8]
1007712b4:     	ldr	x8, [x8, #0x30]
1007712b8:     	mov	x0, x20
1007712bc:     	blr	x8
1007712c0:     	b	0x1007708bc <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x700>
1007712c4:     	ldr	q0, [x24, #0x60]
1007712c8:     	stur	q0, [x29, #-0xc0]
1007712cc:     	ldr	x8, [x24, #0x70]
1007712d0:     	stur	x8, [x29, #-0xb0]
1007712d4:     	stp	xzr, xzr, [x24, #0x68]
1007712d8:     	str	xzr, [x24, #0x60]
1007712dc:     	mov	w28, #0x77              ; =119
1007712e0:     	ldp	x20, x0, [sp, #0x50]
1007712e4:     	b	0x100770e9c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xce0>
1007712e8:     	ldr	x8, [x0, #0x8]
1007712ec:     	ldr	x8, [x8, #0x30]
1007712f0:     	blr	x8
1007712f4:     	ldr	x8, [x20]
1007712f8:     	subs	x8, x8, #0x1
1007712fc:     	str	x8, [x20]
100771300:     	b.ne	0x100770914 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x758>
100771304:     	ldr	x8, [x20, #0x8]
100771308:     	ldr	x8, [x8, #0x30]
10077130c:     	mov	x0, x20
100771310:     	blr	x8
100771314:     	ldr	x0, [sp, #0x58]
100771318:     	ldr	x8, [x0]
10077131c:     	subs	x8, x8, #0x1
100771320:     	str	x8, [x0]
100771324:     	b.ne	0x100770928 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x76c>
100771328:     	ldr	x8, [x0, #0x8]
10077132c:     	ldr	x8, [x8, #0x30]
100771330:     	blr	x8
100771334:     	ldr	x0, [sp, #0x60]
100771338:     	ldr	x8, [x0]
10077133c:     	subs	x8, x8, #0x1
100771340:     	str	x8, [x0]
100771344:     	b.ne	0x10077093c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x780>
100771348:     	ldr	x8, [x0, #0x8]
10077134c:     	ldr	x8, [x8, #0x30]
100771350:     	blr	x8
100771354:     	b	0x10077093c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x780>
100771358:     	ldr	q0, [x24, #0x60]
10077135c:     	stur	q0, [x29, #-0xc0]
100771360:     	ldr	x8, [x24, #0x70]
100771364:     	stur	x8, [x29, #-0xb0]
100771368:     	stp	xzr, xzr, [x24, #0x68]
10077136c:     	str	xzr, [x24, #0x60]
100771370:     	mov	w1, #0x7e               ; =126
100771374:     	b	0x100770a9c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x8e0>
100771378:     	ldr	q0, [x24, #0x60]
10077137c:     	stur	q0, [x29, #-0xc0]
100771380:     	ldr	x8, [x24, #0x70]
100771384:     	stur	x8, [x29, #-0xb0]
100771388:     	stp	xzr, xzr, [x24, #0x68]
10077138c:     	str	xzr, [x24, #0x60]
100771390:     	ldr	x9, [sp, #0x40]
100771394:     	ldr	x8, [x9]
100771398:     	subs	x8, x8, #0x1
10077139c:     	str	x8, [x9]
1007713a0:     	b.ne	0x100771424 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x1268>
1007713a4:     	ldr	x0, [sp, #0x40]
1007713a8:     	ldr	x8, [x0, #0x8]
1007713ac:     	ldr	x8, [x8, #0x30]
1007713b0:     	blr	x8
1007713b4:     	b	0x100771424 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x1268>
1007713b8:     	ldr	q0, [x24, #0x60]
1007713bc:     	stur	q0, [x29, #-0xc0]
1007713c0:     	ldr	x8, [x24, #0x70]
1007713c4:     	stur	x8, [x29, #-0xb0]
1007713c8:     	stp	xzr, xzr, [x24, #0x68]
1007713cc:     	str	xzr, [x24, #0x60]
1007713d0:     	mov	w1, #0x7f               ; =127
1007713d4:     	b	0x100771428 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x126c>
1007713d8:     	ldr	x0, [sp, #0x40]
1007713dc:     	ldr	x8, [x0, #0x8]
1007713e0:     	ldr	x8, [x8, #0x30]
1007713e4:     	blr	x8
1007713e8:     	ldr	x8, [x28]
1007713ec:     	subs	x8, x8, #0x1
1007713f0:     	str	x8, [x28]
1007713f4:     	b.ne	0x100771214 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x1058>
1007713f8:     	ldr	x8, [x28, #0x8]
1007713fc:     	ldr	x8, [x8, #0x30]
100771400:     	mov	x0, x28
100771404:     	blr	x8
100771408:     	cbnz	x23, 0x100771218 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x105c>
10077140c:     	ldr	q0, [x24, #0x60]
100771410:     	stur	q0, [x29, #-0xc0]
100771414:     	ldr	x8, [x24, #0x70]
100771418:     	stur	x8, [x29, #-0xb0]
10077141c:     	stp	xzr, xzr, [x24, #0x68]
100771420:     	str	xzr, [x24, #0x60]
100771424:     	mov	w1, #0x7e               ; =126
100771428:     	mov	x23, x26
10077142c:     	ldr	x26, [sp, #0x48]
100771430:     	b	0x100770a9c <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x8e0>
100771434:     	mov	w28, #0x77              ; =119
100771438:     	ldur	x8, [x29, #-0xb0]
10077143c:     	cbnz	x8, 0x100770c40 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xa84>
100771440:     	b	0x100770c54 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xa98>
100771444:     	mov	w28, #0x77              ; =119
100771448:     	ldr	x10, [sp, #0x60]
10077144c:     	ldur	x8, [x29, #-0xb0]
100771450:     	cbnz	x8, 0x100770c40 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xa84>
100771454:     	b	0x100770c54 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0xa98>
100771458:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10077145c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100771460:     	ldr	x2, [x8, #0x48]
100771464:     	sub	x1, x29, #0xc0
100771468:     	mov	x0, x24
10077146c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100771470:     	ldr	x9, [sp, #0x40]
100771474:     	ldr	x8, [x9]
100771478:     	subs	x8, x8, #0x1
10077147c:     	str	x8, [x9]
100771480:     	b.ne	0x100771424 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x1268>
100771484:     	b	0x1007713a4 <_impl_backend$services$canvas_mcp_broker$$$function__10_complete+0x11e8>

0000000100771488 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools>:
100771488:     	sub	sp, sp, #0x160
10077148c:     	stp	x28, x27, [sp, #0x100]
100771490:     	stp	x26, x25, [sp, #0x110]
100771494:     	stp	x24, x23, [sp, #0x120]
100771498:     	stp	x22, x21, [sp, #0x130]
10077149c:     	stp	x20, x19, [sp, #0x140]
1007714a0:     	stp	x29, x30, [sp, #0x150]
1007714a4:     	add	x29, sp, #0x150
1007714a8:     	mov	x21, x0
1007714ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007714b0:     	ldr	x8, [x8, #0x10]
1007714b4:     	ldr	x8, [x8]
1007714b8:     	stur	x8, [x29, #-0x60]
1007714bc:     	ldp	x20, x19, [x2]
1007714c0:     	stp	xzr, xzr, [x29, #-0xa0]
1007714c4:     	stur	xzr, [x29, #-0x90]
1007714c8:     	adrp	x27, 0x102600000 <__MergedGlobals.136+0xa38>
1007714cc:     	ldr	x22, [x27, #0xea0]
1007714d0:     	cbz	x22, 0x100771510 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x88>
1007714d4:     	ldr	x8, [x22]
1007714d8:     	cmp	x8, #0x2
1007714dc:     	b.lt	0x1007714ec <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x64>
1007714e0:     	sub	x8, x8, #0x1
1007714e4:     	str	x8, [x22]
1007714e8:     	b	0x100771510 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x88>
1007714ec:     	ldr	x9, [x22, #0x10]
1007714f0:     	cbz	x9, 0x100771538 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xb0>
1007714f4:     	subs	x8, x8, #0x1
1007714f8:     	str	x8, [x22]
1007714fc:     	b.ne	0x100771510 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x88>
100771500:     	ldr	x8, [x22, #0x8]
100771504:     	ldr	x8, [x8, #0x30]
100771508:     	mov	x0, x22
10077150c:     	blr	x8
100771510:     	adrp	x23, 0x102600000 <__MergedGlobals.136+0xa38>
100771514:     	add	x23, x23, #0xdf0
100771518:     	ldr	x1, [x23]
10077151c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100771520:     	ldr	x2, [x8, #0xa30]
100771524:     	mov	x0, x21
100771528:     	mov	w3, #0x18               ; =24
10077152c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100771530:     	mov	x22, x0
100771534:     	str	x0, [x23, #0xb0]
100771538:     	ldr	x9, [x21, #0x38]
10077153c:     	add	x10, x22, #0x58
100771540:     	ldr	x8, [x9, #0x8]
100771544:     	str	x8, [x22, #0x88]
100771548:     	str	x10, [x9, #0x8]
10077154c:     	cbz	x8, 0x100771598 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x110>
100771550:     	ldrb	w9, [x8, #0x45]
100771554:     	cmp	w9, #0x1
100771558:     	b.eq	0x100771578 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xf0>
10077155c:     	ldr	x9, [x8, #0x38]
100771560:     	ldr	x10, [x8, #0x20]
100771564:     	ldrsw	x11, [x10, #0xa8]
100771568:     	add	x10, x10, x11, lsl #1
10077156c:     	add	x10, x10, #0xb8
100771570:     	cmp	x9, x10
100771574:     	b.lo	0x100771598 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x110>
100771578:     	ldr	x9, [x22, #0x80]
10077157c:     	cbz	x9, 0x100771598 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x110>
100771580:     	ldr	x8, [x8, #0x28]
100771584:     	str	x8, [x9, #0x10]
100771588:     	cbz	x8, 0x100771598 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x110>
10077158c:     	ldr	x9, [x8]
100771590:     	add	x9, x9, #0x1
100771594:     	str	x9, [x8]
100771598:     	str	wzr, [x22, #0x40]
10077159c:     	ldr	x8, [x22]
1007715a0:     	add	x8, x8, #0x1
1007715a4:     	str	x8, [x22]
1007715a8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007715ac:     	ldr	x2, [x8, #0xf60]
1007715b0:     	mov	x0, x21
1007715b4:     	mov	x1, x20
1007715b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007715bc:     	cbz	x0, 0x1007717dc <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x354>
1007715c0:     	mov	x25, x0
1007715c4:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007715c8:     	add	x26, x26, #0xf78
1007715cc:     	ldr	x2, [x26, #0xb0]
1007715d0:     	mov	x0, x21
1007715d4:     	mov	x1, x25
1007715d8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1007715dc:     	mov	x23, x0
1007715e0:     	cbz	x0, 0x100771834 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x3ac>
1007715e4:     	mov	w8, #0x83               ; =131
1007715e8:     	str	w8, [x22, #0x28]
1007715ec:     	mov	x0, x21
1007715f0:     	mov	x1, x23
1007715f4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007715f8:     	mov	x24, x0
1007715fc:     	ldr	x8, [x23]
100771600:     	subs	x8, x8, #0x1
100771604:     	str	x8, [x23]
100771608:     	b.eq	0x10077183c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x3b4>
10077160c:     	cbz	x24, 0x100771850 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x3c8>
100771610:     	ldr	x2, [x26, #0xb8]
100771614:     	mov	x0, x21
100771618:     	mov	x1, x25
10077161c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100771620:     	mov	x23, x0
100771624:     	cbz	x0, 0x100771854 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x3cc>
100771628:     	mov	w8, #0x84               ; =132
10077162c:     	str	w8, [x22, #0x28]
100771630:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100771634:     	ldr	x2, [x8, #0x190]
100771638:     	mov	x0, x21
10077163c:     	mov	x1, x20
100771640:     	mov	x3, x19
100771644:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100771648:     	str	x23, [sp, #0x28]
10077164c:     	cbz	x0, 0x100771ba0 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x718>
100771650:     	ldr	x8, [x0]
100771654:     	subs	x8, x8, #0x1
100771658:     	str	x8, [x0]
10077165c:     	b.ne	0x10077166c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x1e4>
100771660:     	ldr	x8, [x0, #0x8]
100771664:     	ldr	x8, [x8, #0x30]
100771668:     	blr	x8
10077166c:     	mov	x23, x27
100771670:     	bl	0x10076c17c <_module_var_accessor_backend$services$canvas_mcp_broker$copy>
100771674:     	cbz	x0, 0x1007722e4 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xe5c>
100771678:     	mov	x1, x0
10077167c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100771680:     	ldr	x2, [x8, #0x50]
100771684:     	mov	x0, x21
100771688:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10077168c:     	cbz	x0, 0x100771c04 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x77c>
100771690:     	mov	x27, x0
100771694:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100771698:     	ldr	x2, [x8, #0xf68]
10077169c:     	mov	x0, x21
1007716a0:     	mov	x1, x20
1007716a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007716a8:     	cbz	x0, 0x100771bc4 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x73c>
1007716ac:     	mov	x28, x0
1007716b0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007716b4:     	ldr	x2, [x8, #0x88]
1007716b8:     	mov	x0, x21
1007716bc:     	mov	x1, x28
1007716c0:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
1007716c4:     	mov	x26, x0
1007716c8:     	ldr	x8, [x28]
1007716cc:     	subs	x8, x8, #0x1
1007716d0:     	str	x8, [x28]
1007716d4:     	b.ne	0x1007716e8 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x260>
1007716d8:     	ldr	x8, [x28, #0x8]
1007716dc:     	ldr	x8, [x8, #0x30]
1007716e0:     	mov	x0, x28
1007716e4:     	blr	x8
1007716e8:     	cbz	x26, 0x100771bc4 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x73c>
1007716ec:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007716f0:     	ldr	x2, [x8, #0x110]
1007716f4:     	mov	x0, x21
1007716f8:     	mov	x1, x26
1007716fc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100771700:     	mov	x28, x0
100771704:     	ldr	x8, [x26]
100771708:     	subs	x8, x8, #0x1
10077170c:     	str	x8, [x26]
100771710:     	b.ne	0x100771724 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x29c>
100771714:     	ldr	x8, [x26, #0x8]
100771718:     	ldr	x8, [x8, #0x30]
10077171c:     	mov	x0, x26
100771720:     	blr	x8
100771724:     	cbz	x28, 0x100771bc4 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x73c>
100771728:     	mov	w8, #0x85               ; =133
10077172c:     	str	w8, [x22, #0x28]
100771730:     	mov	x0, x21
100771734:     	mov	x1, x28
100771738:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10077173c:     	mov	x26, x0
100771740:     	ldr	x8, [x28]
100771744:     	subs	x8, x8, #0x1
100771748:     	str	x8, [x28]
10077174c:     	b.ne	0x100771760 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x2d8>
100771750:     	ldr	x8, [x28, #0x8]
100771754:     	ldr	x8, [x8, #0x30]
100771758:     	mov	x0, x28
10077175c:     	blr	x8
100771760:     	cbz	x26, 0x100771bc4 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x73c>
100771764:     	mov	x0, x21
100771768:     	mov	x1, x26
10077176c:     	bl	0x102412794 <_MAKE_LIST>
100771770:     	mov	x28, x0
100771774:     	ldr	x8, [x26]
100771778:     	subs	x8, x8, #0x1
10077177c:     	str	x8, [x26]
100771780:     	b.ne	0x100771794 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x30c>
100771784:     	ldr	x8, [x26, #0x8]
100771788:     	ldr	x8, [x8, #0x30]
10077178c:     	mov	x0, x26
100771790:     	blr	x8
100771794:     	cbz	x28, 0x100771bc4 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x73c>
100771798:     	mov	w8, #0x85               ; =133
10077179c:     	str	w8, [x22, #0x28]
1007717a0:     	mov	x0, x21
1007717a4:     	mov	x1, x27
1007717a8:     	mov	x2, x28
1007717ac:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007717b0:     	mov	x26, x0
1007717b4:     	ldr	x8, [x27]
1007717b8:     	subs	x8, x8, #0x1
1007717bc:     	str	x8, [x27]
1007717c0:     	b.eq	0x100772098 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xc10>
1007717c4:     	ldr	x8, [x28]
1007717c8:     	subs	x8, x8, #0x1
1007717cc:     	str	x8, [x28]
1007717d0:     	b.eq	0x1007720b8 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xc30>
1007717d4:     	cbnz	x26, 0x1007720cc <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xc44>
1007717d8:     	b	0x100771c08 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x780>
1007717dc:     	mov	x26, #0x0               ; =0
1007717e0:     	ldr	q0, [x21, #0x60]
1007717e4:     	stur	q0, [x29, #-0xa0]
1007717e8:     	ldr	x8, [x21, #0x70]
1007717ec:     	stur	x8, [x29, #-0x90]
1007717f0:     	stp	xzr, xzr, [x21, #0x68]
1007717f4:     	str	xzr, [x21, #0x60]
1007717f8:     	str	x8, [sp, #0x60]
1007717fc:     	ldur	q0, [x29, #-0xa0]
100771800:     	str	q0, [sp, #0x50]
100771804:     	mov	w28, #0x83              ; =131
100771808:     	ldr	q0, [sp, #0x50]
10077180c:     	stur	q0, [x29, #-0xa0]
100771810:     	mov	x23, x8
100771814:     	stur	x8, [x29, #-0x90]
100771818:     	cbnz	x8, 0x1007718e8 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x460>
10077181c:     	mov	x0, x22
100771820:     	mov	x1, x28
100771824:     	bl	0x102443930 <_MAKE_TRACEBACK>
100771828:     	ldur	x8, [x29, #-0x90]
10077182c:     	cbnz	x8, 0x100771918 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x490>
100771830:     	b	0x100771940 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x4b8>
100771834:     	mov	x24, #0x0               ; =0
100771838:     	b	0x100771854 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x3cc>
10077183c:     	ldr	x8, [x23, #0x8]
100771840:     	ldr	x8, [x8, #0x30]
100771844:     	mov	x0, x23
100771848:     	blr	x8
10077184c:     	cbnz	x24, 0x100771610 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x188>
100771850:     	mov	x23, #0x0               ; =0
100771854:     	mov	x26, #0x0               ; =0
100771858:     	ldr	q0, [x21, #0x60]
10077185c:     	stur	q0, [x29, #-0xa0]
100771860:     	ldr	x8, [x21, #0x70]
100771864:     	stur	x8, [x29, #-0x90]
100771868:     	stp	xzr, xzr, [x21, #0x68]
10077186c:     	str	xzr, [x21, #0x60]
100771870:     	mov	w28, #0x83              ; =131
100771874:     	ldur	q0, [x29, #-0xa0]
100771878:     	str	q0, [sp, #0x50]
10077187c:     	ldur	x8, [x29, #-0x90]
100771880:     	str	x8, [sp, #0x60]
100771884:     	stp	xzr, xzr, [x29, #-0x98]
100771888:     	stur	xzr, [x29, #-0xa0]
10077188c:     	ldr	x8, [x25]
100771890:     	subs	x8, x8, #0x1
100771894:     	str	x8, [x25]
100771898:     	b.ne	0x1007718ac <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x424>
10077189c:     	ldr	x8, [x25, #0x8]
1007718a0:     	ldr	x8, [x8, #0x30]
1007718a4:     	mov	x0, x25
1007718a8:     	blr	x8
1007718ac:     	cbz	x24, 0x1007718c0 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x438>
1007718b0:     	ldr	x8, [x24]
1007718b4:     	subs	x8, x8, #0x1
1007718b8:     	str	x8, [x24]
1007718bc:     	b.eq	0x100771b60 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x6d8>
1007718c0:     	cbz	x23, 0x1007718d4 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x44c>
1007718c4:     	ldr	x8, [x23]
1007718c8:     	subs	x8, x8, #0x1
1007718cc:     	str	x8, [x23]
1007718d0:     	b.eq	0x100771b78 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x6f0>
1007718d4:     	ldr	q0, [sp, #0x50]
1007718d8:     	stur	q0, [x29, #-0xa0]
1007718dc:     	ldr	x23, [sp, #0x60]
1007718e0:     	stur	x23, [x29, #-0x90]
1007718e4:     	cbz	x23, 0x10077181c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x394>
1007718e8:     	ldr	x8, [x23, #0x18]
1007718ec:     	cmp	x8, x22
1007718f0:     	b.eq	0x100771944 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x4bc>
1007718f4:     	mov	x0, x22
1007718f8:     	mov	x1, x28
1007718fc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100771900:     	str	x23, [x0, #0x10]
100771904:     	ldr	x8, [x23]
100771908:     	add	x8, x8, #0x1
10077190c:     	str	x8, [x23]
100771910:     	ldur	x8, [x29, #-0x90]
100771914:     	cbz	x8, 0x100771940 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x4b8>
100771918:     	ldr	x9, [x8]
10077191c:     	subs	x9, x9, #0x1
100771920:     	str	x9, [x8]
100771924:     	b.ne	0x100771940 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x4b8>
100771928:     	ldr	x9, [x8, #0x8]
10077192c:     	ldr	x9, [x9, #0x30]
100771930:     	mov	x23, x0
100771934:     	mov	x0, x8
100771938:     	blr	x9
10077193c:     	mov	x0, x23
100771940:     	stur	x0, [x29, #-0x90]
100771944:     	stp	x19, x26, [sp, #0x8]
100771948:     	str	x20, [sp]
10077194c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100771950:     	add	x1, x1, #0x97d
100771954:     	mov	x0, x22
100771958:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10077195c:     	ldr	x0, [x27, #0xea0]
100771960:     	cmp	x22, x0
100771964:     	b.ne	0x100771988 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x500>
100771968:     	ldr	x8, [x0]
10077196c:     	subs	x8, x8, #0x1
100771970:     	str	x8, [x0]
100771974:     	b.ne	0x100771984 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x4fc>
100771978:     	ldr	x8, [x0, #0x8]
10077197c:     	ldr	x8, [x8, #0x30]
100771980:     	blr	x8
100771984:     	str	xzr, [x27, #0xea0]
100771988:     	ldr	x8, [x21, #0x38]
10077198c:     	ldr	x9, [x8, #0x8]
100771990:     	ldp	x22, x9, [x9, #0x28]
100771994:     	str	x9, [x8, #0x8]
100771998:     	mov	w8, #-0x1               ; =-1
10077199c:     	str	w8, [x22, #0x40]
1007719a0:     	ldr	x0, [x22, #0x10]
1007719a4:     	cbz	x0, 0x1007719bc <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x534>
1007719a8:     	str	xzr, [x22, #0x10]
1007719ac:     	ldr	x8, [x0]
1007719b0:     	subs	x8, x8, #0x1
1007719b4:     	str	x8, [x0]
1007719b8:     	b.eq	0x100771b40 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x6b8>
1007719bc:     	ldr	x8, [x22]
1007719c0:     	subs	x8, x8, #0x1
1007719c4:     	str	x8, [x22]
1007719c8:     	b.ne	0x1007719dc <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x554>
1007719cc:     	ldr	x8, [x22, #0x8]
1007719d0:     	ldr	x8, [x8, #0x30]
1007719d4:     	mov	x0, x22
1007719d8:     	blr	x8
1007719dc:     	str	xzr, [x22, #0x88]
1007719e0:     	ldur	q0, [x29, #-0xa0]
1007719e4:     	str	q0, [sp, #0x30]
1007719e8:     	ldur	x8, [x29, #-0x90]
1007719ec:     	str	x8, [sp, #0x40]
1007719f0:     	stp	xzr, xzr, [x29, #-0xa0]
1007719f4:     	stur	xzr, [x29, #-0x90]
1007719f8:     	cbz	x26, 0x100771a1c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x594>
1007719fc:     	ldr	x8, [x26]
100771a00:     	subs	x8, x8, #0x1
100771a04:     	str	x8, [x26]
100771a08:     	b.ne	0x100771a1c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x594>
100771a0c:     	ldr	x8, [x26, #0x8]
100771a10:     	ldr	x8, [x8, #0x30]
100771a14:     	mov	x0, x26
100771a18:     	blr	x8
100771a1c:     	ldr	q0, [sp, #0x30]
100771a20:     	stur	q0, [x29, #-0xa0]
100771a24:     	ldr	x8, [sp, #0x40]
100771a28:     	stur	x8, [x29, #-0x90]
100771a2c:     	ldr	x8, [x20]
100771a30:     	subs	x8, x8, #0x1
100771a34:     	str	x8, [x20]
100771a38:     	b.eq	0x100771b0c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x684>
100771a3c:     	ldr	x8, [x19]
100771a40:     	subs	x8, x8, #0x1
100771a44:     	str	x8, [x19]
100771a48:     	b.eq	0x100771b2c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x6a4>
100771a4c:     	ldur	x8, [x29, #-0x90]
100771a50:     	ldp	x0, x20, [x21, #0x60]
100771a54:     	ldr	x19, [x21, #0x70]
100771a58:     	ldur	q0, [x29, #-0xa0]
100771a5c:     	str	q0, [x21, #0x60]
100771a60:     	str	x8, [x21, #0x70]
100771a64:     	cbz	x0, 0x100771a84 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x5fc>
100771a68:     	ldr	x8, [x0]
100771a6c:     	subs	x8, x8, #0x1
100771a70:     	str	x8, [x0]
100771a74:     	b.ne	0x100771a84 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x5fc>
100771a78:     	ldr	x8, [x0, #0x8]
100771a7c:     	ldr	x8, [x8, #0x30]
100771a80:     	blr	x8
100771a84:     	cbz	x20, 0x100771aa8 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x620>
100771a88:     	ldr	x8, [x20]
100771a8c:     	subs	x8, x8, #0x1
100771a90:     	str	x8, [x20]
100771a94:     	b.ne	0x100771aa8 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x620>
100771a98:     	ldr	x8, [x20, #0x8]
100771a9c:     	ldr	x8, [x8, #0x30]
100771aa0:     	mov	x0, x20
100771aa4:     	blr	x8
100771aa8:     	mov	x28, #0x0               ; =0
100771aac:     	cbz	x19, 0x100771ad0 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x648>
100771ab0:     	ldr	x8, [x19]
100771ab4:     	subs	x8, x8, #0x1
100771ab8:     	str	x8, [x19]
100771abc:     	b.ne	0x100771ad0 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x648>
100771ac0:     	ldr	x8, [x19, #0x8]
100771ac4:     	ldr	x8, [x8, #0x30]
100771ac8:     	mov	x0, x19
100771acc:     	blr	x8
100771ad0:     	ldur	x8, [x29, #-0x60]
100771ad4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100771ad8:     	ldr	x9, [x9, #0x10]
100771adc:     	ldr	x9, [x9]
100771ae0:     	cmp	x9, x8
100771ae4:     	b.ne	0x100772320 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xe98>
100771ae8:     	mov	x0, x28
100771aec:     	ldp	x29, x30, [sp, #0x150]
100771af0:     	ldp	x20, x19, [sp, #0x140]
100771af4:     	ldp	x22, x21, [sp, #0x130]
100771af8:     	ldp	x24, x23, [sp, #0x120]
100771afc:     	ldp	x26, x25, [sp, #0x110]
100771b00:     	ldp	x28, x27, [sp, #0x100]
100771b04:     	add	sp, sp, #0x160
100771b08:     	ret
100771b0c:     	ldr	x8, [x20, #0x8]
100771b10:     	ldr	x8, [x8, #0x30]
100771b14:     	mov	x0, x20
100771b18:     	blr	x8
100771b1c:     	ldr	x8, [x19]
100771b20:     	subs	x8, x8, #0x1
100771b24:     	str	x8, [x19]
100771b28:     	b.ne	0x100771a4c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x5c4>
100771b2c:     	ldr	x8, [x19, #0x8]
100771b30:     	ldr	x8, [x8, #0x30]
100771b34:     	mov	x0, x19
100771b38:     	blr	x8
100771b3c:     	b	0x100771a4c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x5c4>
100771b40:     	ldr	x8, [x0, #0x8]
100771b44:     	ldr	x8, [x8, #0x30]
100771b48:     	blr	x8
100771b4c:     	ldr	x8, [x22]
100771b50:     	subs	x8, x8, #0x1
100771b54:     	str	x8, [x22]
100771b58:     	b.ne	0x1007719dc <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x554>
100771b5c:     	b	0x1007719cc <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x544>
100771b60:     	ldr	x8, [x24, #0x8]
100771b64:     	ldr	x8, [x8, #0x30]
100771b68:     	mov	x0, x24
100771b6c:     	blr	x8
100771b70:     	cbnz	x23, 0x1007718c4 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x43c>
100771b74:     	b	0x1007718d4 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x44c>
100771b78:     	ldr	x8, [x23, #0x8]
100771b7c:     	ldr	x8, [x8, #0x30]
100771b80:     	mov	x0, x23
100771b84:     	blr	x8
100771b88:     	ldr	q0, [sp, #0x50]
100771b8c:     	stur	q0, [x29, #-0xa0]
100771b90:     	ldr	x23, [sp, #0x60]
100771b94:     	stur	x23, [x29, #-0x90]
100771b98:     	cbnz	x23, 0x1007718e8 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x460>
100771b9c:     	b	0x10077181c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x394>
100771ba0:     	mov	x26, #0x0               ; =0
100771ba4:     	ldr	q0, [x21, #0x60]
100771ba8:     	stur	q0, [x29, #-0xa0]
100771bac:     	ldr	x8, [x21, #0x70]
100771bb0:     	stur	x8, [x29, #-0x90]
100771bb4:     	stp	xzr, xzr, [x21, #0x68]
100771bb8:     	str	xzr, [x21, #0x60]
100771bbc:     	mov	w1, #0x84               ; =132
100771bc0:     	b	0x100771c28 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x7a0>
100771bc4:     	ldr	q0, [x21, #0x60]
100771bc8:     	stur	q0, [x29, #-0xa0]
100771bcc:     	ldr	x8, [x21, #0x70]
100771bd0:     	stur	x8, [x29, #-0x90]
100771bd4:     	stp	xzr, xzr, [x21, #0x68]
100771bd8:     	str	xzr, [x21, #0x60]
100771bdc:     	ldr	x8, [x27]
100771be0:     	subs	x8, x8, #0x1
100771be4:     	str	x8, [x27]
100771be8:     	b.ne	0x100771bfc <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x774>
100771bec:     	ldr	x8, [x27, #0x8]
100771bf0:     	ldr	x8, [x8, #0x30]
100771bf4:     	mov	x0, x27
100771bf8:     	blr	x8
100771bfc:     	mov	x26, #0x0               ; =0
100771c00:     	b	0x100771c20 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x798>
100771c04:     	mov	x26, #0x0               ; =0
100771c08:     	ldr	q0, [x21, #0x60]
100771c0c:     	stur	q0, [x29, #-0xa0]
100771c10:     	ldr	x8, [x21, #0x70]
100771c14:     	stur	x8, [x29, #-0x90]
100771c18:     	stp	xzr, xzr, [x21, #0x68]
100771c1c:     	str	xzr, [x21, #0x60]
100771c20:     	mov	w1, #0x85               ; =133
100771c24:     	mov	x27, x23
100771c28:     	ldur	q0, [x29, #-0xa0]
100771c2c:     	str	q0, [sp, #0x90]
100771c30:     	ldur	x8, [x29, #-0x90]
100771c34:     	str	x8, [sp, #0xa0]
100771c38:     	stp	xzr, xzr, [x29, #-0x98]
100771c3c:     	stur	xzr, [x29, #-0xa0]
100771c40:     	ldr	x28, [x21, #0x140]
100771c44:     	cbz	x28, 0x100771c54 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x7cc>
100771c48:     	ldr	x8, [x28]
100771c4c:     	add	x8, x8, #0x1
100771c50:     	str	x8, [x28]
100771c54:     	ldr	x23, [sp, #0xa0]
100771c58:     	mov	x0, x22
100771c5c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100771c60:     	cbz	x23, 0x100771c74 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x7ec>
100771c64:     	str	x23, [x0, #0x10]
100771c68:     	ldr	x8, [x23]
100771c6c:     	add	x8, x8, #0x1
100771c70:     	str	x8, [x23]
100771c74:     	ldr	x8, [sp, #0xa0]
100771c78:     	cbz	x8, 0x100771ca4 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x81c>
100771c7c:     	ldr	x9, [x8]
100771c80:     	subs	x9, x9, #0x1
100771c84:     	str	x9, [x8]
100771c88:     	b.ne	0x100771ca4 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x81c>
100771c8c:     	ldr	x9, [x8, #0x8]
100771c90:     	ldr	x9, [x9, #0x30]
100771c94:     	mov	x23, x0
100771c98:     	mov	x0, x8
100771c9c:     	blr	x9
100771ca0:     	mov	x0, x23
100771ca4:     	str	x0, [sp, #0xa0]
100771ca8:     	add	x1, sp, #0x90
100771cac:     	mov	x0, x21
100771cb0:     	bl	0x1007694c4 <_PUBLISH_CURRENT_EXCEPTION>
100771cb4:     	ldr	x8, [x21, #0x140]
100771cb8:     	ldr	x1, [x8, #0x8]
100771cbc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100771cc0:     	ldr	x8, [x8, #0xc0]
100771cc4:     	ldr	x2, [x8]
100771cc8:     	mov	x0, x21
100771ccc:     	bl	0x100769604 <_EXCEPTION_MATCH_BOOL>
100771cd0:     	str	w0, [sp, #0x1c]
100771cd4:     	str	x28, [sp, #0x20]
100771cd8:     	cbz	w0, 0x100771d74 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x8ec>
100771cdc:     	ldr	x8, [x21, #0x140]
100771ce0:     	ldr	x9, [x8, #0x8]
100771ce4:     	ldr	x10, [x8, #0x28]
100771ce8:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100771cec:     	ldr	x28, [x28, #0x388]
100771cf0:     	cmp	x10, #0x0
100771cf4:     	csel	x10, x28, x10, eq
100771cf8:     	mov	w11, #0x83              ; =131
100771cfc:     	str	w11, [x22, #0x28]
100771d00:     	stp	x9, x8, [x29, #-0x80]
100771d04:     	stur	x10, [x29, #-0x70]
100771d08:     	sub	x2, x29, #0x80
100771d0c:     	mov	x0, x21
100771d10:     	ldr	x23, [sp, #0x28]
100771d14:     	mov	x1, x23
100771d18:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100771d1c:     	cbz	x0, 0x100771d98 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x910>
100771d20:     	mov	x27, x0
100771d24:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100771d28:     	ldr	x8, [x8, #0x3a0]
100771d2c:     	cmp	x0, x8
100771d30:     	b.eq	0x100771df8 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x970>
100771d34:     	mov	w23, #0x0               ; =0
100771d38:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100771d3c:     	ldr	x8, [x8, #0x380]
100771d40:     	cmp	x27, x8
100771d44:     	b.eq	0x100771dfc <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x974>
100771d48:     	cmp	x27, x28
100771d4c:     	b.eq	0x100771dfc <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x974>
100771d50:     	ldr	x8, [x27, #0x8]
100771d54:     	ldr	x9, [x8, #0x60]
100771d58:     	cbz	x9, 0x100771dbc <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x934>
100771d5c:     	ldr	x9, [x9, #0x48]
100771d60:     	cbz	x9, 0x100771dbc <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x934>
100771d64:     	mov	x0, x27
100771d68:     	blr	x9
100771d6c:     	sxtw	x0, w0
100771d70:     	b	0x100771df0 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x968>
100771d74:     	sub	x1, x29, #0xa0
100771d78:     	mov	x0, x21
100771d7c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100771d80:     	ldr	x23, [sp, #0x28]
100771d84:     	tbz	w0, #0x0, 0x1007722fc <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xe74>
100771d88:     	mov	w28, #0x0               ; =0
100771d8c:     	ldur	x8, [x29, #-0x90]
100771d90:     	cbnz	x8, 0x100771e74 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x9ec>
100771d94:     	b	0x100771e88 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xa00>
100771d98:     	ldr	q0, [x21, #0x60]
100771d9c:     	stur	q0, [x29, #-0xa0]
100771da0:     	ldr	x8, [x21, #0x70]
100771da4:     	stur	x8, [x29, #-0x90]
100771da8:     	stp	xzr, xzr, [x21, #0x68]
100771dac:     	str	xzr, [x21, #0x60]
100771db0:     	mov	w28, #0x83              ; =131
100771db4:     	adrp	x27, 0x102600000 <__MergedGlobals.136+0xa38>
100771db8:     	b	0x100771e88 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xa00>
100771dbc:     	ldr	x9, [x8, #0x70]
100771dc0:     	cbz	x9, 0x100771dd8 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x950>
100771dc4:     	ldr	x9, [x9]
100771dc8:     	cbz	x9, 0x100771dd8 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x950>
100771dcc:     	mov	x0, x27
100771dd0:     	blr	x9
100771dd4:     	b	0x100771df0 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x968>
100771dd8:     	ldr	x8, [x8, #0x68]
100771ddc:     	cbz	x8, 0x100771df8 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x970>
100771de0:     	ldr	x8, [x8]
100771de4:     	cbz	x8, 0x100771df8 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x970>
100771de8:     	mov	x0, x27
100771dec:     	blr	x8
100771df0:     	cmp	x0, #0x0
100771df4:     	b.le	0x100772080 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xbf8>
100771df8:     	mov	w23, #0x1               ; =1
100771dfc:     	ldr	x8, [x27]
100771e00:     	subs	x8, x8, #0x1
100771e04:     	str	x8, [x27]
100771e08:     	b.ne	0x100771e1c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x994>
100771e0c:     	ldr	x8, [x27, #0x8]
100771e10:     	ldr	x8, [x8, #0x30]
100771e14:     	mov	x0, x27
100771e18:     	blr	x8
100771e1c:     	cbz	w23, 0x100771e50 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x9c8>
100771e20:     	cmn	w23, #0x1
100771e24:     	adrp	x27, 0x102600000 <__MergedGlobals.136+0xa38>
100771e28:     	b.ne	0x100771f40 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xab8>
100771e2c:     	ldr	q0, [x21, #0x60]
100771e30:     	stur	q0, [x29, #-0xa0]
100771e34:     	ldr	x8, [x21, #0x70]
100771e38:     	stur	x8, [x29, #-0x90]
100771e3c:     	stp	xzr, xzr, [x21, #0x68]
100771e40:     	str	xzr, [x21, #0x60]
100771e44:     	mov	w28, #0x83              ; =131
100771e48:     	ldr	x23, [sp, #0x28]
100771e4c:     	b	0x100771e88 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xa00>
100771e50:     	sub	x1, x29, #0xa0
100771e54:     	mov	x0, x21
100771e58:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100771e5c:     	adrp	x27, 0x102600000 <__MergedGlobals.136+0xa38>
100771e60:     	tbz	w0, #0x0, 0x10077230c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xe84>
100771e64:     	mov	w28, #0x0               ; =0
100771e68:     	ldr	x23, [sp, #0x28]
100771e6c:     	ldur	x8, [x29, #-0x90]
100771e70:     	cbz	x8, 0x100771e88 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xa00>
100771e74:     	ldr	x9, [x8, #0x18]
100771e78:     	cmp	x9, x22
100771e7c:     	b.ne	0x100771e88 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xa00>
100771e80:     	ldr	w8, [x8, #0x24]
100771e84:     	str	w8, [x22, #0x28]
100771e88:     	ldur	q0, [x29, #-0xa0]
100771e8c:     	stur	q0, [x29, #-0x80]
100771e90:     	ldur	x8, [x29, #-0x90]
100771e94:     	stur	x8, [x29, #-0x70]
100771e98:     	stp	xzr, xzr, [x29, #-0x98]
100771e9c:     	stur	xzr, [x29, #-0xa0]
100771ea0:     	ldr	x0, [x21, #0x140]
100771ea4:     	ldr	x8, [sp, #0x20]
100771ea8:     	str	x8, [x21, #0x140]
100771eac:     	cbz	x0, 0x100771ecc <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xa44>
100771eb0:     	ldr	x8, [x0]
100771eb4:     	subs	x8, x8, #0x1
100771eb8:     	str	x8, [x0]
100771ebc:     	b.ne	0x100771ecc <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xa44>
100771ec0:     	ldr	x8, [x0, #0x8]
100771ec4:     	ldr	x8, [x8, #0x30]
100771ec8:     	blr	x8
100771ecc:     	ldur	q0, [x29, #-0x80]
100771ed0:     	str	q0, [sp, #0x70]
100771ed4:     	ldur	x8, [x29, #-0x70]
100771ed8:     	str	x8, [sp, #0x80]
100771edc:     	stp	xzr, xzr, [x29, #-0x98]
100771ee0:     	stur	xzr, [x29, #-0xa0]
100771ee4:     	ldr	w8, [sp, #0x1c]
100771ee8:     	cbz	w8, 0x100771f00 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xa78>
100771eec:     	ldur	q0, [x29, #-0x80]
100771ef0:     	stur	q0, [x29, #-0xa0]
100771ef4:     	ldur	x8, [x29, #-0x70]
100771ef8:     	stur	x8, [x29, #-0x90]
100771efc:     	b	0x100771874 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x3ec>
100771f00:     	mov	w8, #0x83               ; =131
100771f04:     	str	w8, [x22, #0x28]
100771f08:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100771f0c:     	ldr	x2, [x8, #0xfd8]
100771f10:     	mov	x0, x21
100771f14:     	mov	x1, x23
100771f18:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100771f1c:     	cbz	x0, 0x100771fb8 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xb30>
100771f20:     	ldr	x8, [x0]
100771f24:     	subs	x8, x8, #0x1
100771f28:     	str	x8, [x0]
100771f2c:     	b.ne	0x100771eec <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xa64>
100771f30:     	ldr	x8, [x0, #0x8]
100771f34:     	ldr	x8, [x8, #0x30]
100771f38:     	blr	x8
100771f3c:     	b	0x100771eec <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xa64>
100771f40:     	ldr	x0, [x21, #0x140]
100771f44:     	ldp	x8, x22, [sp, #0x20]
100771f48:     	str	x8, [x21, #0x140]
100771f4c:     	cbz	x0, 0x100771f6c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xae4>
100771f50:     	ldr	x8, [x0]
100771f54:     	subs	x8, x8, #0x1
100771f58:     	str	x8, [x0]
100771f5c:     	b.ne	0x100771f6c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xae4>
100771f60:     	ldr	x8, [x0, #0x8]
100771f64:     	ldr	x8, [x8, #0x30]
100771f68:     	blr	x8
100771f6c:     	ldr	x0, [x21, #0x38]
100771f70:     	bl	0x100765d54 <_popFrameStack>
100771f74:     	ldr	x8, [x25]
100771f78:     	subs	x8, x8, #0x1
100771f7c:     	str	x8, [x25]
100771f80:     	b.eq	0x100771fdc <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xb54>
100771f84:     	ldr	x8, [x24]
100771f88:     	subs	x8, x8, #0x1
100771f8c:     	str	x8, [x24]
100771f90:     	b.eq	0x100771ffc <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xb74>
100771f94:     	ldr	x8, [x22]
100771f98:     	subs	x8, x8, #0x1
100771f9c:     	str	x8, [x22]
100771fa0:     	b.eq	0x10077201c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xb94>
100771fa4:     	ldr	x8, [x28]
100771fa8:     	add	x8, x8, #0x1
100771fac:     	str	x8, [x28]
100771fb0:     	cbnz	x26, 0x10077203c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xbb4>
100771fb4:     	b	0x10077205c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xbd4>
100771fb8:     	ldr	q0, [x21, #0x60]
100771fbc:     	stur	q0, [x29, #-0xa0]
100771fc0:     	ldr	x8, [x21, #0x70]
100771fc4:     	stur	x8, [x29, #-0x90]
100771fc8:     	stp	xzr, xzr, [x21, #0x68]
100771fcc:     	str	xzr, [x21, #0x60]
100771fd0:     	add	x0, sp, #0x70
100771fd4:     	bl	0x100769728 <_RELEASE_ERROR_OCCURRED_STATE>
100771fd8:     	b	0x100771870 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x3e8>
100771fdc:     	ldr	x8, [x25, #0x8]
100771fe0:     	ldr	x8, [x8, #0x30]
100771fe4:     	mov	x0, x25
100771fe8:     	blr	x8
100771fec:     	ldr	x8, [x24]
100771ff0:     	subs	x8, x8, #0x1
100771ff4:     	str	x8, [x24]
100771ff8:     	b.ne	0x100771f94 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xb0c>
100771ffc:     	ldr	x8, [x24, #0x8]
100772000:     	ldr	x8, [x8, #0x30]
100772004:     	mov	x0, x24
100772008:     	blr	x8
10077200c:     	ldr	x8, [x22]
100772010:     	subs	x8, x8, #0x1
100772014:     	str	x8, [x22]
100772018:     	b.ne	0x100771fa4 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xb1c>
10077201c:     	ldr	x8, [x22, #0x8]
100772020:     	ldr	x8, [x8, #0x30]
100772024:     	mov	x0, x22
100772028:     	blr	x8
10077202c:     	ldr	x8, [x28]
100772030:     	add	x8, x8, #0x1
100772034:     	str	x8, [x28]
100772038:     	cbz	x26, 0x10077205c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xbd4>
10077203c:     	ldr	x8, [x26]
100772040:     	subs	x8, x8, #0x1
100772044:     	str	x8, [x26]
100772048:     	b.ne	0x10077205c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xbd4>
10077204c:     	ldr	x8, [x26, #0x8]
100772050:     	ldr	x8, [x8, #0x30]
100772054:     	mov	x0, x26
100772058:     	blr	x8
10077205c:     	ldr	x8, [x20]
100772060:     	subs	x8, x8, #0x1
100772064:     	str	x8, [x20]
100772068:     	b.ne	0x100771ab0 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x628>
10077206c:     	ldr	x8, [x20, #0x8]
100772070:     	ldr	x8, [x8, #0x30]
100772074:     	mov	x0, x20
100772078:     	blr	x8
10077207c:     	b	0x100771ab0 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x628>
100772080:     	csetm	w23, ne
100772084:     	ldr	x8, [x27]
100772088:     	subs	x8, x8, #0x1
10077208c:     	str	x8, [x27]
100772090:     	b.ne	0x100771e1c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x994>
100772094:     	b	0x100771e0c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x984>
100772098:     	ldr	x8, [x27, #0x8]
10077209c:     	ldr	x8, [x8, #0x30]
1007720a0:     	mov	x0, x27
1007720a4:     	blr	x8
1007720a8:     	ldr	x8, [x28]
1007720ac:     	subs	x8, x8, #0x1
1007720b0:     	str	x8, [x28]
1007720b4:     	b.ne	0x1007717d4 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x34c>
1007720b8:     	ldr	x8, [x28, #0x8]
1007720bc:     	ldr	x8, [x8, #0x30]
1007720c0:     	mov	x0, x28
1007720c4:     	blr	x8
1007720c8:     	cbz	x26, 0x100771c08 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x780>
1007720cc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007720d0:     	ldr	x2, [x8, #0x198]
1007720d4:     	mov	x0, x21
1007720d8:     	mov	x1, x26
1007720dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007720e0:     	cbz	x0, 0x1007721e8 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xd60>
1007720e4:     	mov	x27, x0
1007720e8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007720ec:     	ldr	x1, [x8, #0x1a0]
1007720f0:     	mov	x0, x21
1007720f4:     	bl	0x10240e5d4 <_DEEP_COPY_DICT>
1007720f8:     	mov	x28, x0
1007720fc:     	mov	w8, #0x86               ; =134
100772100:     	str	w8, [x22, #0x28]
100772104:     	mov	x0, x21
100772108:     	mov	x1, x27
10077210c:     	mov	x2, x28
100772110:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100772114:     	ldr	x8, [x27]
100772118:     	subs	x8, x8, #0x1
10077211c:     	str	x8, [x27]
100772120:     	b.eq	0x100772208 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xd80>
100772124:     	ldr	x8, [x28]
100772128:     	subs	x8, x8, #0x1
10077212c:     	str	x8, [x28]
100772130:     	mov	x27, x23
100772134:     	b.eq	0x100772234 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xdac>
100772138:     	ldr	x23, [sp, #0x28]
10077213c:     	cbz	x0, 0x100772254 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xdcc>
100772140:     	ldr	x8, [x0]
100772144:     	subs	x8, x8, #0x1
100772148:     	str	x8, [x0]
10077214c:     	b.ne	0x10077215c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xcd4>
100772150:     	ldr	x8, [x0, #0x8]
100772154:     	ldr	x8, [x8, #0x30]
100772158:     	blr	x8
10077215c:     	ldr	x8, [x26]
100772160:     	add	x8, x8, #0x1
100772164:     	str	x8, [x26]
100772168:     	mov	w8, #0x83               ; =131
10077216c:     	str	w8, [x22, #0x28]
100772170:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100772174:     	ldr	x2, [x8, #0xfd8]
100772178:     	mov	x0, x21
10077217c:     	mov	x1, x23
100772180:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100772184:     	cbz	x0, 0x100771858 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x3d0>
100772188:     	ldr	x8, [x0]
10077218c:     	subs	x8, x8, #0x1
100772190:     	str	x8, [x0]
100772194:     	b.eq	0x100772274 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xdec>
100772198:     	ldr	x8, [x25]
10077219c:     	subs	x8, x8, #0x1
1007721a0:     	str	x8, [x25]
1007721a4:     	b.eq	0x100772290 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xe08>
1007721a8:     	ldr	x8, [x24]
1007721ac:     	subs	x8, x8, #0x1
1007721b0:     	str	x8, [x24]
1007721b4:     	b.eq	0x1007722b0 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xe28>
1007721b8:     	ldr	x8, [x23]
1007721bc:     	subs	x8, x8, #0x1
1007721c0:     	str	x8, [x23]
1007721c4:     	b.eq	0x1007722d0 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xe48>
1007721c8:     	ldr	x0, [x21, #0x38]
1007721cc:     	bl	0x100765d54 <_popFrameStack>
1007721d0:     	mov	x28, x26
1007721d4:     	ldr	x8, [x26]
1007721d8:     	subs	x8, x8, #0x1
1007721dc:     	str	x8, [x26]
1007721e0:     	b.ne	0x10077205c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xbd4>
1007721e4:     	b	0x10077204c <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xbc4>
1007721e8:     	ldr	q0, [x21, #0x60]
1007721ec:     	stur	q0, [x29, #-0xa0]
1007721f0:     	ldr	x8, [x21, #0x70]
1007721f4:     	stur	x8, [x29, #-0x90]
1007721f8:     	stp	xzr, xzr, [x21, #0x68]
1007721fc:     	str	xzr, [x21, #0x60]
100772200:     	mov	w1, #0x86               ; =134
100772204:     	b	0x100771c24 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x79c>
100772208:     	ldr	x8, [x27, #0x8]
10077220c:     	ldr	x8, [x8, #0x30]
100772210:     	str	x0, [sp, #0x20]
100772214:     	mov	x0, x27
100772218:     	blr	x8
10077221c:     	ldr	x0, [sp, #0x20]
100772220:     	ldr	x8, [x28]
100772224:     	subs	x8, x8, #0x1
100772228:     	str	x8, [x28]
10077222c:     	mov	x27, x23
100772230:     	b.ne	0x100772138 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xcb0>
100772234:     	ldr	x8, [x28, #0x8]
100772238:     	ldr	x8, [x8, #0x30]
10077223c:     	mov	x23, x0
100772240:     	mov	x0, x28
100772244:     	blr	x8
100772248:     	mov	x0, x23
10077224c:     	ldr	x23, [sp, #0x28]
100772250:     	cbnz	x0, 0x100772140 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xcb8>
100772254:     	ldr	q0, [x21, #0x60]
100772258:     	stur	q0, [x29, #-0xa0]
10077225c:     	ldr	x8, [x21, #0x70]
100772260:     	stur	x8, [x29, #-0x90]
100772264:     	stp	xzr, xzr, [x21, #0x68]
100772268:     	str	xzr, [x21, #0x60]
10077226c:     	mov	w1, #0x86               ; =134
100772270:     	b	0x100771c28 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x7a0>
100772274:     	ldr	x8, [x0, #0x8]
100772278:     	ldr	x8, [x8, #0x30]
10077227c:     	blr	x8
100772280:     	ldr	x8, [x25]
100772284:     	subs	x8, x8, #0x1
100772288:     	str	x8, [x25]
10077228c:     	b.ne	0x1007721a8 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xd20>
100772290:     	ldr	x8, [x25, #0x8]
100772294:     	ldr	x8, [x8, #0x30]
100772298:     	mov	x0, x25
10077229c:     	blr	x8
1007722a0:     	ldr	x8, [x24]
1007722a4:     	subs	x8, x8, #0x1
1007722a8:     	str	x8, [x24]
1007722ac:     	b.ne	0x1007721b8 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xd30>
1007722b0:     	ldr	x8, [x24, #0x8]
1007722b4:     	ldr	x8, [x8, #0x30]
1007722b8:     	mov	x0, x24
1007722bc:     	blr	x8
1007722c0:     	ldr	x8, [x23]
1007722c4:     	subs	x8, x8, #0x1
1007722c8:     	str	x8, [x23]
1007722cc:     	b.ne	0x1007721c8 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xd40>
1007722d0:     	ldr	x8, [x23, #0x8]
1007722d4:     	ldr	x8, [x8, #0x30]
1007722d8:     	mov	x0, x23
1007722dc:     	blr	x8
1007722e0:     	b	0x1007721c8 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xd40>
1007722e4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007722e8:     	ldr	x2, [x8, #0x48]
1007722ec:     	sub	x1, x29, #0xa0
1007722f0:     	mov	x0, x21
1007722f4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007722f8:     	b	0x100771bfc <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x774>
1007722fc:     	mov	w28, #0x83              ; =131
100772300:     	ldur	x8, [x29, #-0x90]
100772304:     	cbnz	x8, 0x100771e74 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x9ec>
100772308:     	b	0x100771e88 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xa00>
10077230c:     	mov	w28, #0x83              ; =131
100772310:     	ldr	x23, [sp, #0x28]
100772314:     	ldur	x8, [x29, #-0x90]
100772318:     	cbnz	x8, 0x100771e74 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0x9ec>
10077231c:     	b	0x100771e88 <_impl_backend$services$canvas_mcp_broker$$$function__11_list_tools+0xa00>
100772320:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100772324 <_impl_backend$services$canvas_mcp_broker$$$function__12_call>:
100772324:     	stp	x28, x27, [sp, #-0x60]!
100772328:     	stp	x26, x25, [sp, #0x10]
10077232c:     	stp	x24, x23, [sp, #0x20]
100772330:     	stp	x22, x21, [sp, #0x30]
100772334:     	stp	x20, x19, [sp, #0x40]
100772338:     	stp	x29, x30, [sp, #0x50]
10077233c:     	add	x29, sp, #0x50
100772340:     	sub	sp, sp, #0x1e0
100772344:     	mov	x23, x0
100772348:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077234c:     	ldr	x8, [x8, #0x10]
100772350:     	ldr	x8, [x8]
100772354:     	stur	x8, [x29, #-0x60]
100772358:     	ldp	x25, x22, [x2]
10077235c:     	ldp	x21, x19, [x2, #0x10]
100772360:     	stp	xzr, xzr, [x29, #-0xc0]
100772364:     	stur	xzr, [x29, #-0xb0]
100772368:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10077236c:     	ldr	x24, [x8, #0xea8]
100772370:     	cbz	x24, 0x1007723b0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x8c>
100772374:     	ldr	x8, [x24]
100772378:     	cmp	x8, #0x2
10077237c:     	b.lt	0x10077238c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x68>
100772380:     	sub	x8, x8, #0x1
100772384:     	str	x8, [x24]
100772388:     	b	0x1007723b0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x8c>
10077238c:     	ldr	x9, [x24, #0x10]
100772390:     	cbz	x9, 0x1007723d8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xb4>
100772394:     	subs	x8, x8, #0x1
100772398:     	str	x8, [x24]
10077239c:     	b.ne	0x1007723b0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x8c>
1007723a0:     	ldr	x8, [x24, #0x8]
1007723a4:     	ldr	x8, [x8, #0x30]
1007723a8:     	mov	x0, x24
1007723ac:     	blr	x8
1007723b0:     	adrp	x20, 0x102600000 <__MergedGlobals.136+0xa38>
1007723b4:     	add	x20, x20, #0xdd0
1007723b8:     	ldr	x1, [x20]
1007723bc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007723c0:     	ldr	x2, [x8, #0xa30]
1007723c4:     	mov	x0, x23
1007723c8:     	mov	w3, #0x60               ; =96
1007723cc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007723d0:     	mov	x24, x0
1007723d4:     	str	x0, [x20, #0xd8]
1007723d8:     	ldr	x9, [x23, #0x38]
1007723dc:     	add	x10, x24, #0x58
1007723e0:     	ldr	x8, [x9, #0x8]
1007723e4:     	str	x8, [x24, #0x88]
1007723e8:     	str	x10, [x9, #0x8]
1007723ec:     	cbz	x8, 0x100772438 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x114>
1007723f0:     	ldrb	w9, [x8, #0x45]
1007723f4:     	cmp	w9, #0x1
1007723f8:     	b.eq	0x100772418 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xf4>
1007723fc:     	ldr	x9, [x8, #0x38]
100772400:     	ldr	x10, [x8, #0x20]
100772404:     	ldrsw	x11, [x10, #0xa8]
100772408:     	add	x10, x10, x11, lsl #1
10077240c:     	add	x10, x10, #0xb8
100772410:     	cmp	x9, x10
100772414:     	b.lo	0x100772438 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x114>
100772418:     	ldr	x9, [x24, #0x80]
10077241c:     	cbz	x9, 0x100772438 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x114>
100772420:     	ldr	x8, [x8, #0x28]
100772424:     	str	x8, [x9, #0x10]
100772428:     	cbz	x8, 0x100772438 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x114>
10077242c:     	ldr	x9, [x8]
100772430:     	add	x9, x9, #0x1
100772434:     	str	x9, [x8]
100772438:     	str	wzr, [x24, #0x40]
10077243c:     	ldr	x8, [x24]
100772440:     	add	x8, x8, #0x1
100772444:     	str	x8, [x24]
100772448:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077244c:     	ldr	x1, [x1, #0x98]
100772450:     	mov	x0, x19
100772454:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100772458:     	stp	x21, x22, [sp, #0xc0]
10077245c:     	stp	x23, x25, [sp, #0xe0]
100772460:     	str	x19, [sp, #0xd8]
100772464:     	cbz	w0, 0x1007724b0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x18c>
100772468:     	cmn	w0, #0x1
10077246c:     	b.ne	0x10077250c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1e8>
100772470:     	mov	x22, #0x0               ; =0
100772474:     	mov	x25, #0x0               ; =0
100772478:     	mov	x27, #0x0               ; =0
10077247c:     	mov	x10, #0x0               ; =0
100772480:     	mov	x12, #0x0               ; =0
100772484:     	mov	x28, #0x0               ; =0
100772488:     	mov	x9, #0x0                ; =0
10077248c:     	mov	x11, #0x0               ; =0
100772490:     	ldr	q0, [x23, #0x60]
100772494:     	stur	q0, [x29, #-0xc0]
100772498:     	ldr	x8, [x23, #0x70]
10077249c:     	stur	x8, [x29, #-0xb0]
1007724a0:     	stp	xzr, xzr, [x23, #0x68]
1007724a4:     	str	xzr, [x23, #0x60]
1007724a8:     	mov	w1, #0x8f               ; =143
1007724ac:     	b	0x100773680 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x135c>
1007724b0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007724b4:     	ldr	x2, [x8, #0x1a8]
1007724b8:     	mov	w8, #0x90               ; =144
1007724bc:     	str	w8, [x24, #0x28]
1007724c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007724c4:     	ldr	x8, [x8, #0x1e8]
1007724c8:     	ldr	x1, [x8]
1007724cc:     	mov	x0, x23
1007724d0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007724d4:     	stur	x0, [x29, #-0xc0]
1007724d8:     	sub	x1, x29, #0xc0
1007724dc:     	mov	x0, x23
1007724e0:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007724e4:     	mov	w1, #0x90               ; =144
1007724e8:     	mov	x22, #0x0               ; =0
1007724ec:     	mov	x25, #0x0               ; =0
1007724f0:     	mov	x27, #0x0               ; =0
1007724f4:     	mov	x10, #0x0               ; =0
1007724f8:     	mov	x12, #0x0               ; =0
1007724fc:     	mov	x28, #0x0               ; =0
100772500:     	mov	x9, #0x0                ; =0
100772504:     	mov	x11, #0x0               ; =0
100772508:     	b	0x100773680 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x135c>
10077250c:     	bl	0x10076c33c <_module_var_accessor_backend$services$canvas_mcp_broker$bounded_json>
100772510:     	cbz	x0, 0x100772d44 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xa20>
100772514:     	mov	x1, x0
100772518:     	mov	w8, #0x91               ; =145
10077251c:     	str	w8, [x24, #0x28]
100772520:     	mov	x0, x23
100772524:     	mov	x2, x19
100772528:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10077252c:     	cbz	x0, 0x100772690 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x36c>
100772530:     	ldr	x8, [x0]
100772534:     	subs	x8, x8, #0x1
100772538:     	str	x8, [x0]
10077253c:     	b.eq	0x1007726d0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x3ac>
100772540:     	adrp	x28, 0x102600000 <__MergedGlobals.136+0xa38>
100772544:     	ldr	x2, [x28, #0xf60]
100772548:     	mov	x0, x23
10077254c:     	mov	x1, x25
100772550:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100772554:     	cbz	x0, 0x1007726f4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x3d0>
100772558:     	mov	x8, x0
10077255c:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100772560:     	add	x26, x26, #0xf78
100772564:     	ldr	x2, [x26, #0xb0]
100772568:     	mov	x0, x23
10077256c:     	str	x8, [sp, #0xb8]
100772570:     	mov	x1, x8
100772574:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100772578:     	cbz	x0, 0x100772740 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x41c>
10077257c:     	mov	x20, x0
100772580:     	mov	w8, #0x92               ; =146
100772584:     	str	w8, [x24, #0x28]
100772588:     	mov	x0, x23
10077258c:     	mov	x1, x20
100772590:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100772594:     	mov	x27, x0
100772598:     	ldr	x8, [x20]
10077259c:     	subs	x8, x8, #0x1
1007725a0:     	str	x8, [x20]
1007725a4:     	b.ne	0x1007725b8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x294>
1007725a8:     	ldr	x8, [x20, #0x8]
1007725ac:     	ldr	x8, [x8, #0x30]
1007725b0:     	mov	x0, x20
1007725b4:     	blr	x8
1007725b8:     	cbz	x27, 0x100772744 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x420>
1007725bc:     	ldr	x2, [x26, #0xb8]
1007725c0:     	mov	x0, x23
1007725c4:     	ldr	x1, [sp, #0xb8]
1007725c8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1007725cc:     	cbz	x0, 0x100772744 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x420>
1007725d0:     	str	x0, [sp, #0x90]
1007725d4:     	mov	w8, #0x93               ; =147
1007725d8:     	str	w8, [x24, #0x28]
1007725dc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007725e0:     	ldr	x2, [x8, #0x190]
1007725e4:     	mov	x0, x23
1007725e8:     	mov	x1, x25
1007725ec:     	ldr	x3, [sp, #0xc8]
1007725f0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007725f4:     	cbz	x0, 0x10077278c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x468>
1007725f8:     	ldr	x8, [x0]
1007725fc:     	subs	x8, x8, #0x1
100772600:     	str	x8, [x0]
100772604:     	b.ne	0x100772614 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2f0>
100772608:     	ldr	x8, [x0, #0x8]
10077260c:     	ldr	x8, [x8, #0x30]
100772610:     	blr	x8
100772614:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100772618:     	ldr	x2, [x8, #0xf68]
10077261c:     	mov	x0, x23
100772620:     	mov	x1, x25
100772624:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100772628:     	cbz	x0, 0x1007727cc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x4a8>
10077262c:     	str	x0, [sp, #0xa0]
100772630:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100772634:     	ldr	x1, [x8, #0x1b0]
100772638:     	ldr	x0, [sp, #0xc0]
10077263c:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100772640:     	cmp	w0, #0x1
100772644:     	b.eq	0x10077280c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x4e8>
100772648:     	cmn	w0, #0x1
10077264c:     	b.ne	0x100772944 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x620>
100772650:     	mov	x22, #0x0               ; =0
100772654:     	mov	x25, #0x0               ; =0
100772658:     	str	xzr, [sp, #0xa8]
10077265c:     	mov	x12, #0x0               ; =0
100772660:     	mov	x21, #0x0               ; =0
100772664:     	mov	x20, #0x0               ; =0
100772668:     	mov	x10, #0x0               ; =0
10077266c:     	ldr	q0, [x23, #0x60]
100772670:     	stur	q0, [x29, #-0xc0]
100772674:     	ldr	x8, [x23, #0x70]
100772678:     	stur	x8, [x29, #-0xb0]
10077267c:     	stp	xzr, xzr, [x23, #0x68]
100772680:     	str	xzr, [x23, #0x60]
100772684:     	mov	w1, #0x95               ; =149
100772688:     	ldr	x9, [sp, #0xa0]
10077268c:     	b	0x1007732e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfc0>
100772690:     	mov	x22, #0x0               ; =0
100772694:     	mov	x25, #0x0               ; =0
100772698:     	mov	x27, #0x0               ; =0
10077269c:     	mov	x10, #0x0               ; =0
1007726a0:     	mov	x12, #0x0               ; =0
1007726a4:     	mov	x28, #0x0               ; =0
1007726a8:     	mov	x9, #0x0                ; =0
1007726ac:     	mov	x11, #0x0               ; =0
1007726b0:     	ldr	q0, [x23, #0x60]
1007726b4:     	stur	q0, [x29, #-0xc0]
1007726b8:     	ldr	x8, [x23, #0x70]
1007726bc:     	stur	x8, [x29, #-0xb0]
1007726c0:     	stp	xzr, xzr, [x23, #0x68]
1007726c4:     	str	xzr, [x23, #0x60]
1007726c8:     	mov	w1, #0x91               ; =145
1007726cc:     	b	0x100773680 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x135c>
1007726d0:     	ldr	x8, [x0, #0x8]
1007726d4:     	ldr	x8, [x8, #0x30]
1007726d8:     	blr	x8
1007726dc:     	adrp	x28, 0x102600000 <__MergedGlobals.136+0xa38>
1007726e0:     	ldr	x2, [x28, #0xf60]
1007726e4:     	mov	x0, x23
1007726e8:     	mov	x1, x25
1007726ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007726f0:     	cbnz	x0, 0x100772558 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x234>
1007726f4:     	mov	x11, #0x0               ; =0
1007726f8:     	mov	x9, #0x0                ; =0
1007726fc:     	mov	x28, #0x0               ; =0
100772700:     	mov	x12, #0x0               ; =0
100772704:     	mov	x10, #0x0               ; =0
100772708:     	mov	x27, #0x0               ; =0
10077270c:     	mov	x25, #0x0               ; =0
100772710:     	mov	x22, #0x0               ; =0
100772714:     	ldr	q0, [x23, #0x60]
100772718:     	stur	q0, [x29, #-0xc0]
10077271c:     	ldr	x8, [x23, #0x70]
100772720:     	stur	x8, [x29, #-0xb0]
100772724:     	stp	xzr, xzr, [x23, #0x68]
100772728:     	str	xzr, [x23, #0x60]
10077272c:     	str	x8, [sp, #0x120]
100772730:     	ldur	q0, [x29, #-0xc0]
100772734:     	str	q0, [sp, #0x110]
100772738:     	mov	w1, #0x92               ; =146
10077273c:     	b	0x100773670 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x134c>
100772740:     	mov	x27, #0x0               ; =0
100772744:     	mov	x8, x23
100772748:     	ldr	x9, [x8, #0x60]!
10077274c:     	stur	x9, [x29, #-0xc0]
100772750:     	ldr	x12, [sp, #0xb8]
100772754:     	mov	x11, #0x0               ; =0
100772758:     	stp	xzr, xzr, [sp, #0xa8]
10077275c:     	mov	x20, #0x0               ; =0
100772760:     	mov	x21, #0x0               ; =0
100772764:     	str	xzr, [sp, #0xd0]
100772768:     	mov	x25, #0x0               ; =0
10077276c:     	mov	x22, #0x0               ; =0
100772770:     	mov	x0, #0x0                ; =0
100772774:     	ldp	x9, x10, [x23, #0x68]
100772778:     	stp	x9, x10, [x29, #-0xb8]
10077277c:     	stp	xzr, xzr, [x8, #0x8]
100772780:     	str	xzr, [x8]
100772784:     	mov	w1, #0x92               ; =146
100772788:     	b	0x100773574 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1250>
10077278c:     	mov	x22, #0x0               ; =0
100772790:     	mov	x25, #0x0               ; =0
100772794:     	str	xzr, [sp, #0xa8]
100772798:     	mov	x12, #0x0               ; =0
10077279c:     	mov	x21, #0x0               ; =0
1007727a0:     	mov	x20, #0x0               ; =0
1007727a4:     	mov	x10, #0x0               ; =0
1007727a8:     	mov	x9, #0x0                ; =0
1007727ac:     	ldr	q0, [x23, #0x60]
1007727b0:     	stur	q0, [x29, #-0xc0]
1007727b4:     	ldr	x8, [x23, #0x70]
1007727b8:     	stur	x8, [x29, #-0xb0]
1007727bc:     	stp	xzr, xzr, [x23, #0x68]
1007727c0:     	str	xzr, [x23, #0x60]
1007727c4:     	mov	w1, #0x93               ; =147
1007727c8:     	b	0x1007732e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfc0>
1007727cc:     	mov	x22, #0x0               ; =0
1007727d0:     	mov	x25, #0x0               ; =0
1007727d4:     	str	xzr, [sp, #0xa8]
1007727d8:     	mov	x12, #0x0               ; =0
1007727dc:     	mov	x21, #0x0               ; =0
1007727e0:     	mov	x20, #0x0               ; =0
1007727e4:     	mov	x10, #0x0               ; =0
1007727e8:     	mov	x9, #0x0                ; =0
1007727ec:     	ldr	q0, [x23, #0x60]
1007727f0:     	stur	q0, [x29, #-0xc0]
1007727f4:     	ldr	x8, [x23, #0x70]
1007727f8:     	stur	x8, [x29, #-0xb0]
1007727fc:     	stp	xzr, xzr, [x23, #0x68]
100772800:     	str	xzr, [x23, #0x60]
100772804:     	mov	w1, #0x94               ; =148
100772808:     	b	0x1007732e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfc0>
10077280c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100772810:     	ldr	x2, [x8, #0x98]
100772814:     	mov	x0, x23
100772818:     	ldr	x1, [sp, #0xa0]
10077281c:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
100772820:     	mov	x21, x0
100772824:     	cbz	x0, 0x1007729b8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x694>
100772828:     	ldr	x2, [x26, #0x160]
10077282c:     	mov	x0, x23
100772830:     	mov	x1, x21
100772834:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100772838:     	mov	x20, x0
10077283c:     	ldr	x8, [x21]
100772840:     	subs	x8, x8, #0x1
100772844:     	str	x8, [x21]
100772848:     	b.ne	0x10077285c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x538>
10077284c:     	ldr	x8, [x21, #0x8]
100772850:     	ldr	x8, [x8, #0x30]
100772854:     	mov	x0, x21
100772858:     	blr	x8
10077285c:     	cbz	x20, 0x100772a0c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x6e8>
100772860:     	ldr	x2, [x26, #0x160]
100772864:     	mov	x0, x23
100772868:     	mov	x1, x19
10077286c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100772870:     	cbz	x0, 0x100772bb4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x890>
100772874:     	mov	x21, x0
100772878:     	mov	w8, #0x96               ; =150
10077287c:     	str	w8, [x24, #0x28]
100772880:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100772884:     	ldr	x2, [x8, #0x1b8]
100772888:     	mov	x0, x23
10077288c:     	mov	x1, x21
100772890:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100772894:     	mov	x22, x0
100772898:     	ldr	x8, [x21]
10077289c:     	subs	x8, x8, #0x1
1007728a0:     	str	x8, [x21]
1007728a4:     	b.ne	0x1007728b8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x594>
1007728a8:     	ldr	x8, [x21, #0x8]
1007728ac:     	ldr	x8, [x8, #0x30]
1007728b0:     	mov	x0, x21
1007728b4:     	blr	x8
1007728b8:     	cbz	x22, 0x100772c18 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x8f4>
1007728bc:     	mov	w8, #0x96               ; =150
1007728c0:     	str	w8, [x24, #0x28]
1007728c4:     	mov	x0, x23
1007728c8:     	mov	x1, x20
1007728cc:     	mov	x2, x22
1007728d0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007728d4:     	ldr	x8, [x20]
1007728d8:     	subs	x8, x8, #0x1
1007728dc:     	str	x8, [x20]
1007728e0:     	b.eq	0x100772cb0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x98c>
1007728e4:     	ldr	x8, [x22]
1007728e8:     	subs	x8, x8, #0x1
1007728ec:     	str	x8, [x22]
1007728f0:     	b.eq	0x100772cd8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x9b4>
1007728f4:     	cbz	x0, 0x100772cf4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x9d0>
1007728f8:     	str	x0, [sp, #0xb0]
1007728fc:     	bl	0x100768360 <_CHECK_IF_TRUE>
100772900:     	cbz	w0, 0x100772d80 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xa5c>
100772904:     	cmn	w0, #0x1
100772908:     	b.ne	0x100772e24 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xb00>
10077290c:     	mov	x22, #0x0               ; =0
100772910:     	mov	x25, #0x0               ; =0
100772914:     	str	xzr, [sp, #0xa8]
100772918:     	mov	x12, #0x0               ; =0
10077291c:     	mov	x21, #0x0               ; =0
100772920:     	mov	x20, #0x0               ; =0
100772924:     	ldr	q0, [x23, #0x60]
100772928:     	stur	q0, [x29, #-0xc0]
10077292c:     	ldr	x8, [x23, #0x70]
100772930:     	stur	x8, [x29, #-0xb0]
100772934:     	stp	xzr, xzr, [x23, #0x68]
100772938:     	str	xzr, [x23, #0x60]
10077293c:     	mov	w1, #0x97               ; =151
100772940:     	b	0x100772fb0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xc8c>
100772944:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100772948:     	ldr	x2, [x8, #0x88]
10077294c:     	mov	x0, x23
100772950:     	ldr	x1, [sp, #0xa0]
100772954:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
100772958:     	mov	x20, x0
10077295c:     	cbz	x0, 0x1007729d0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x6ac>
100772960:     	mov	x0, x20
100772964:     	ldr	x1, [sp, #0xc0]
100772968:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10077296c:     	mov	x21, x0
100772970:     	ldr	x8, [x20]
100772974:     	subs	x8, x8, #0x1
100772978:     	str	x8, [x20]
10077297c:     	b.ne	0x100772990 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x66c>
100772980:     	ldr	x8, [x20, #0x8]
100772984:     	ldr	x8, [x8, #0x30]
100772988:     	mov	x0, x20
10077298c:     	blr	x8
100772990:     	cbz	w21, 0x100772a48 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x724>
100772994:     	cmn	w21, #0x1
100772998:     	b.ne	0x100772aa4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x780>
10077299c:     	mov	x22, #0x0               ; =0
1007729a0:     	mov	x25, #0x0               ; =0
1007729a4:     	str	xzr, [sp, #0xa8]
1007729a8:     	mov	x12, #0x0               ; =0
1007729ac:     	mov	x21, #0x0               ; =0
1007729b0:     	mov	x20, #0x0               ; =0
1007729b4:     	b	0x1007729e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x6c0>
1007729b8:     	mov	x22, #0x0               ; =0
1007729bc:     	mov	x25, #0x0               ; =0
1007729c0:     	str	xzr, [sp, #0xa8]
1007729c4:     	mov	x12, #0x0               ; =0
1007729c8:     	mov	x20, #0x0               ; =0
1007729cc:     	b	0x100772a20 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x6fc>
1007729d0:     	mov	x22, #0x0               ; =0
1007729d4:     	mov	x25, #0x0               ; =0
1007729d8:     	str	xzr, [sp, #0xa8]
1007729dc:     	mov	x12, #0x0               ; =0
1007729e0:     	mov	x21, #0x0               ; =0
1007729e4:     	mov	x10, #0x0               ; =0
1007729e8:     	ldr	q0, [x23, #0x60]
1007729ec:     	stur	q0, [x29, #-0xc0]
1007729f0:     	ldr	x8, [x23, #0x70]
1007729f4:     	stur	x8, [x29, #-0xb0]
1007729f8:     	stp	xzr, xzr, [x23, #0x68]
1007729fc:     	str	xzr, [x23, #0x60]
100772a00:     	mov	w1, #0x9a               ; =154
100772a04:     	ldr	x9, [sp, #0xa0]
100772a08:     	b	0x1007732e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfc0>
100772a0c:     	mov	x22, #0x0               ; =0
100772a10:     	mov	x25, #0x0               ; =0
100772a14:     	str	xzr, [sp, #0xa8]
100772a18:     	mov	x12, #0x0               ; =0
100772a1c:     	mov	x21, #0x0               ; =0
100772a20:     	mov	x10, #0x0               ; =0
100772a24:     	ldr	q0, [x23, #0x60]
100772a28:     	stur	q0, [x29, #-0xc0]
100772a2c:     	ldr	x8, [x23, #0x70]
100772a30:     	stur	x8, [x29, #-0xb0]
100772a34:     	stp	xzr, xzr, [x23, #0x68]
100772a38:     	str	xzr, [x23, #0x60]
100772a3c:     	mov	w1, #0x96               ; =150
100772a40:     	ldr	x9, [sp, #0xa0]
100772a44:     	b	0x1007732e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfc0>
100772a48:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100772a4c:     	ldr	x2, [x8, #0x1d8]
100772a50:     	mov	w8, #0x9b               ; =155
100772a54:     	str	w8, [x24, #0x28]
100772a58:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100772a5c:     	ldr	x8, [x8, #0x1e8]
100772a60:     	ldr	x1, [x8]
100772a64:     	mov	x0, x23
100772a68:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100772a6c:     	stur	x0, [x29, #-0xc0]
100772a70:     	sub	x1, x29, #0xc0
100772a74:     	mov	x0, x23
100772a78:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100772a7c:     	mov	w1, #0x9b               ; =155
100772a80:     	mov	x22, #0x0               ; =0
100772a84:     	mov	x25, #0x0               ; =0
100772a88:     	str	xzr, [sp, #0xa8]
100772a8c:     	mov	x12, #0x0               ; =0
100772a90:     	mov	x21, #0x0               ; =0
100772a94:     	mov	x20, #0x0               ; =0
100772a98:     	mov	x10, #0x0               ; =0
100772a9c:     	ldr	x9, [sp, #0xa0]
100772aa0:     	b	0x1007732e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfc0>
100772aa4:     	bl	0x10076c17c <_module_var_accessor_backend$services$canvas_mcp_broker$copy>
100772aa8:     	cbz	x0, 0x100773f8c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1c68>
100772aac:     	mov	x1, x0
100772ab0:     	mov	w8, #0x9c               ; =156
100772ab4:     	str	w8, [x24, #0x28]
100772ab8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100772abc:     	ldr	x2, [x8, #0x50]
100772ac0:     	mov	x0, x23
100772ac4:     	mov	x3, x19
100772ac8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100772acc:     	cbz	x0, 0x100772c70 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x94c>
100772ad0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100772ad4:     	ldr	x2, [x8, #0x1e0]
100772ad8:     	mov	x20, x0
100772adc:     	mov	x0, x23
100772ae0:     	mov	x1, x20
100772ae4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100772ae8:     	mov	x22, x0
100772aec:     	cbz	x0, 0x100772d0c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x9e8>
100772af0:     	str	x20, [sp, #0x80]
100772af4:     	mov	w8, #0x9d               ; =157
100772af8:     	str	w8, [x24, #0x28]
100772afc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100772b00:     	ldr	x2, [x8, #0x1e8]
100772b04:     	mov	x0, x23
100772b08:     	mov	x1, x22
100772b0c:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100772b10:     	mov	x21, x0
100772b14:     	ldr	x8, [x22]
100772b18:     	subs	x8, x8, #0x1
100772b1c:     	str	x8, [x22]
100772b20:     	b.ne	0x100772b34 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x810>
100772b24:     	ldr	x8, [x22, #0x8]
100772b28:     	ldr	x8, [x8, #0x30]
100772b2c:     	mov	x0, x22
100772b30:     	blr	x8
100772b34:     	cbz	x21, 0x100772ef0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xbcc>
100772b38:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100772b3c:     	ldr	x1, [x1, #0x2c0]
100772b40:     	mov	x0, x21
100772b44:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100772b48:     	cmn	w0, #0x1
100772b4c:     	b.eq	0x100772f24 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xc00>
100772b50:     	str	x21, [sp, #0x78]
100772b54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100772b58:     	ldr	x8, [x8, #0x3a0]
100772b5c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100772b60:     	ldr	x9, [x9, #0x380]
100772b64:     	cmp	w0, #0x0
100772b68:     	mov	x25, x9
100772b6c:     	csel	x0, x9, x8, eq
100772b70:     	bl	0x100768360 <_CHECK_IF_TRUE>
100772b74:     	cbz	w0, 0x100773090 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xd6c>
100772b78:     	cmn	w0, #0x1
100772b7c:     	b.ne	0x100772fbc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xc98>
100772b80:     	mov	x22, #0x0               ; =0
100772b84:     	mov	x25, #0x0               ; =0
100772b88:     	str	xzr, [sp, #0xa8]
100772b8c:     	mov	x12, #0x0               ; =0
100772b90:     	mov	x10, #0x0               ; =0
100772b94:     	ldr	q0, [x23, #0x60]
100772b98:     	stur	q0, [x29, #-0xc0]
100772b9c:     	ldr	x8, [x23, #0x70]
100772ba0:     	stur	x8, [x29, #-0xb0]
100772ba4:     	stp	xzr, xzr, [x23, #0x68]
100772ba8:     	str	xzr, [x23, #0x60]
100772bac:     	mov	w1, #0x9e               ; =158
100772bb0:     	b	0x1007730dc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xdb8>
100772bb4:     	ldr	q0, [x23, #0x60]
100772bb8:     	stur	q0, [x29, #-0xc0]
100772bbc:     	ldr	x8, [x23, #0x70]
100772bc0:     	stur	x8, [x29, #-0xb0]
100772bc4:     	stp	xzr, xzr, [x23, #0x68]
100772bc8:     	str	xzr, [x23, #0x60]
100772bcc:     	ldr	x8, [x20]
100772bd0:     	subs	x8, x8, #0x1
100772bd4:     	str	x8, [x20]
100772bd8:     	ldr	x9, [sp, #0xa0]
100772bdc:     	b.ne	0x100772bf4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x8d0>
100772be0:     	ldr	x8, [x20, #0x8]
100772be4:     	ldr	x8, [x8, #0x30]
100772be8:     	mov	x0, x20
100772bec:     	blr	x8
100772bf0:     	ldr	x9, [sp, #0xa0]
100772bf4:     	mov	x22, #0x0               ; =0
100772bf8:     	mov	x25, #0x0               ; =0
100772bfc:     	str	xzr, [sp, #0xa8]
100772c00:     	mov	x12, #0x0               ; =0
100772c04:     	mov	x21, #0x0               ; =0
100772c08:     	mov	x20, #0x0               ; =0
100772c0c:     	mov	x10, #0x0               ; =0
100772c10:     	mov	w1, #0x96               ; =150
100772c14:     	b	0x1007732e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfc0>
100772c18:     	ldr	q0, [x23, #0x60]
100772c1c:     	stur	q0, [x29, #-0xc0]
100772c20:     	ldr	x8, [x23, #0x70]
100772c24:     	stur	x8, [x29, #-0xb0]
100772c28:     	stp	xzr, xzr, [x23, #0x68]
100772c2c:     	str	xzr, [x23, #0x60]
100772c30:     	ldr	x8, [x20]
100772c34:     	subs	x8, x8, #0x1
100772c38:     	str	x8, [x20]
100772c3c:     	b.ne	0x100772c50 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x92c>
100772c40:     	ldr	x8, [x20, #0x8]
100772c44:     	ldr	x8, [x8, #0x30]
100772c48:     	mov	x0, x20
100772c4c:     	blr	x8
100772c50:     	mov	x22, #0x0               ; =0
100772c54:     	mov	x25, #0x0               ; =0
100772c58:     	str	xzr, [sp, #0xa8]
100772c5c:     	mov	x12, #0x0               ; =0
100772c60:     	mov	x21, #0x0               ; =0
100772c64:     	mov	x20, #0x0               ; =0
100772c68:     	mov	x10, #0x0               ; =0
100772c6c:     	b	0x100772a3c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x718>
100772c70:     	mov	x22, #0x0               ; =0
100772c74:     	mov	x25, #0x0               ; =0
100772c78:     	str	xzr, [sp, #0xa8]
100772c7c:     	mov	x12, #0x0               ; =0
100772c80:     	mov	x21, #0x0               ; =0
100772c84:     	mov	x20, #0x0               ; =0
100772c88:     	mov	x10, #0x0               ; =0
100772c8c:     	ldr	q0, [x23, #0x60]
100772c90:     	stur	q0, [x29, #-0xc0]
100772c94:     	ldr	x8, [x23, #0x70]
100772c98:     	stur	x8, [x29, #-0xb0]
100772c9c:     	stp	xzr, xzr, [x23, #0x68]
100772ca0:     	str	xzr, [x23, #0x60]
100772ca4:     	mov	w1, #0x9c               ; =156
100772ca8:     	ldr	x9, [sp, #0xa0]
100772cac:     	b	0x1007732e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfc0>
100772cb0:     	ldr	x8, [x20, #0x8]
100772cb4:     	ldr	x8, [x8, #0x30]
100772cb8:     	mov	x21, x0
100772cbc:     	mov	x0, x20
100772cc0:     	blr	x8
100772cc4:     	mov	x0, x21
100772cc8:     	ldr	x8, [x22]
100772ccc:     	subs	x8, x8, #0x1
100772cd0:     	str	x8, [x22]
100772cd4:     	b.ne	0x1007728f4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x5d0>
100772cd8:     	ldr	x8, [x22, #0x8]
100772cdc:     	ldr	x8, [x8, #0x30]
100772ce0:     	mov	x20, x0
100772ce4:     	mov	x0, x22
100772ce8:     	blr	x8
100772cec:     	mov	x0, x20
100772cf0:     	cbnz	x20, 0x1007728f8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x5d4>
100772cf4:     	mov	x22, #0x0               ; =0
100772cf8:     	mov	x25, #0x0               ; =0
100772cfc:     	str	xzr, [sp, #0xa8]
100772d00:     	mov	x12, #0x0               ; =0
100772d04:     	mov	x21, #0x0               ; =0
100772d08:     	b	0x1007729c8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x6a4>
100772d0c:     	mov	x25, #0x0               ; =0
100772d10:     	str	xzr, [sp, #0xa8]
100772d14:     	mov	x12, #0x0               ; =0
100772d18:     	mov	x21, #0x0               ; =0
100772d1c:     	mov	x10, #0x0               ; =0
100772d20:     	ldr	q0, [x23, #0x60]
100772d24:     	stur	q0, [x29, #-0xc0]
100772d28:     	ldr	x8, [x23, #0x70]
100772d2c:     	stur	x8, [x29, #-0xb0]
100772d30:     	stp	xzr, xzr, [x23, #0x68]
100772d34:     	str	xzr, [x23, #0x60]
100772d38:     	mov	w1, #0x9d               ; =157
100772d3c:     	ldr	x9, [sp, #0xa0]
100772d40:     	b	0x1007732e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfc0>
100772d44:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100772d48:     	ldr	x2, [x8, #0x58]
100772d4c:     	sub	x1, x29, #0xc0
100772d50:     	mov	x0, x23
100772d54:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100772d58:     	mov	x22, #0x0               ; =0
100772d5c:     	mov	x25, #0x0               ; =0
100772d60:     	mov	x27, #0x0               ; =0
100772d64:     	mov	x10, #0x0               ; =0
100772d68:     	mov	x12, #0x0               ; =0
100772d6c:     	mov	x28, #0x0               ; =0
100772d70:     	mov	x9, #0x0                ; =0
100772d74:     	mov	x11, #0x0               ; =0
100772d78:     	mov	w1, #0x91               ; =145
100772d7c:     	b	0x100773680 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x135c>
100772d80:     	bl	0x1007753bc <_module_var_accessor_backend$services$canvas_mcp_broker$tool_result>
100772d84:     	mov	x20, x0
100772d88:     	cbz	x0, 0x1007741a4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1e80>
100772d8c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100772d90:     	ldr	x1, [x8, #0x1c8]
100772d94:     	mov	x0, x23
100772d98:     	bl	0x10240e0dc <_DICT_COPY>
100772d9c:     	mov	x22, x0
100772da0:     	mov	w8, #0x98               ; =152
100772da4:     	str	w8, [x24, #0x28]
100772da8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100772dac:     	ldr	x8, [x8, #0x3a0]
100772db0:     	stp	x0, x8, [x29, #-0x80]
100772db4:     	sub	x2, x29, #0x80
100772db8:     	mov	x0, x23
100772dbc:     	mov	x1, x20
100772dc0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100772dc4:     	mov	x28, x0
100772dc8:     	ldr	x8, [x22]
100772dcc:     	subs	x8, x8, #0x1
100772dd0:     	str	x8, [x22]
100772dd4:     	b.ne	0x100772de8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xac4>
100772dd8:     	ldr	x8, [x22, #0x8]
100772ddc:     	ldr	x8, [x8, #0x30]
100772de0:     	mov	x0, x22
100772de4:     	blr	x8
100772de8:     	cbnz	x28, 0x100772e4c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xb28>
100772dec:     	mov	x22, #0x0               ; =0
100772df0:     	mov	x25, #0x0               ; =0
100772df4:     	str	xzr, [sp, #0xa8]
100772df8:     	mov	x12, #0x0               ; =0
100772dfc:     	mov	x21, #0x0               ; =0
100772e00:     	mov	x20, #0x0               ; =0
100772e04:     	ldr	q0, [x23, #0x60]
100772e08:     	stur	q0, [x29, #-0xc0]
100772e0c:     	ldr	x8, [x23, #0x70]
100772e10:     	stur	x8, [x29, #-0xb0]
100772e14:     	stp	xzr, xzr, [x23, #0x68]
100772e18:     	str	xzr, [x23, #0x60]
100772e1c:     	mov	w1, #0x98               ; =152
100772e20:     	b	0x100772fb0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xc8c>
100772e24:     	mov	w8, #0x99               ; =153
100772e28:     	str	w8, [x24, #0x28]
100772e2c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100772e30:     	ldr	x2, [x8, #0x1d0]
100772e34:     	mov	x0, x23
100772e38:     	mov	x1, x25
100772e3c:     	ldr	x3, [sp, #0xb0]
100772e40:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100772e44:     	cbz	x0, 0x100772f7c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xc58>
100772e48:     	mov	x28, x0
100772e4c:     	mov	x22, #0x0               ; =0
100772e50:     	mov	x25, #0x0               ; =0
100772e54:     	str	xzr, [sp, #0xa8]
100772e58:     	str	xzr, [sp, #0xd0]
100772e5c:     	mov	x21, #0x0               ; =0
100772e60:     	mov	x20, #0x0               ; =0
100772e64:     	mov	w8, #0x92               ; =146
100772e68:     	str	w8, [x24, #0x28]
100772e6c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100772e70:     	ldr	x2, [x8, #0xfd8]
100772e74:     	mov	x0, x23
100772e78:     	ldr	x1, [sp, #0x90]
100772e7c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100772e80:     	cbz	x0, 0x100772f60 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xc3c>
100772e84:     	str	x22, [sp, #0x98]
100772e88:     	mov	x24, x25
100772e8c:     	ldr	x25, [sp, #0xa8]
100772e90:     	ldr	x8, [x0]
100772e94:     	subs	x8, x8, #0x1
100772e98:     	str	x8, [x0]
100772e9c:     	b.eq	0x1007730e8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xdc4>
100772ea0:     	ldr	x0, [sp, #0xb8]
100772ea4:     	ldr	x8, [x0]
100772ea8:     	subs	x8, x8, #0x1
100772eac:     	str	x8, [x0]
100772eb0:     	b.eq	0x100773108 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xde4>
100772eb4:     	ldr	x8, [x27]
100772eb8:     	subs	x8, x8, #0x1
100772ebc:     	str	x8, [x27]
100772ec0:     	b.eq	0x100773124 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xe00>
100772ec4:     	ldr	x0, [sp, #0x90]
100772ec8:     	ldr	x8, [x0]
100772ecc:     	subs	x8, x8, #0x1
100772ed0:     	str	x8, [x0]
100772ed4:     	b.eq	0x100773148 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xe24>
100772ed8:     	ldr	x0, [x23, #0x38]
100772edc:     	bl	0x100765d54 <_popFrameStack>
100772ee0:     	mov	x23, x25
100772ee4:     	mov	x25, x24
100772ee8:     	ldr	x22, [sp, #0x98]
100772eec:     	b	0x100773be8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x18c4>
100772ef0:     	mov	x22, #0x0               ; =0
100772ef4:     	mov	x25, #0x0               ; =0
100772ef8:     	str	xzr, [sp, #0xa8]
100772efc:     	mov	x12, #0x0               ; =0
100772f00:     	mov	x10, #0x0               ; =0
100772f04:     	ldr	q0, [x23, #0x60]
100772f08:     	stur	q0, [x29, #-0xc0]
100772f0c:     	ldr	x8, [x23, #0x70]
100772f10:     	stur	x8, [x29, #-0xb0]
100772f14:     	stp	xzr, xzr, [x23, #0x68]
100772f18:     	str	xzr, [x23, #0x60]
100772f1c:     	mov	w1, #0x9d               ; =157
100772f20:     	b	0x100772f54 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xc30>
100772f24:     	mov	x22, #0x0               ; =0
100772f28:     	mov	x25, #0x0               ; =0
100772f2c:     	str	xzr, [sp, #0xa8]
100772f30:     	mov	x12, #0x0               ; =0
100772f34:     	mov	x10, #0x0               ; =0
100772f38:     	ldr	q0, [x23, #0x60]
100772f3c:     	stur	q0, [x29, #-0xc0]
100772f40:     	ldr	x8, [x23, #0x70]
100772f44:     	stur	x8, [x29, #-0xb0]
100772f48:     	stp	xzr, xzr, [x23, #0x68]
100772f4c:     	str	xzr, [x23, #0x60]
100772f50:     	mov	w1, #0x9e               ; =158
100772f54:     	ldr	x9, [sp, #0xa0]
100772f58:     	ldr	x20, [sp, #0x80]
100772f5c:     	b	0x1007732e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfc0>
100772f60:     	ldr	q0, [x23, #0x60]
100772f64:     	stur	q0, [x29, #-0xc0]
100772f68:     	ldr	x8, [x23, #0x70]
100772f6c:     	stur	x8, [x29, #-0xb0]
100772f70:     	stp	xzr, xzr, [x23, #0x68]
100772f74:     	str	xzr, [x23, #0x60]
100772f78:     	b	0x100773d68 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1a44>
100772f7c:     	mov	x22, #0x0               ; =0
100772f80:     	mov	x25, #0x0               ; =0
100772f84:     	str	xzr, [sp, #0xa8]
100772f88:     	mov	x12, #0x0               ; =0
100772f8c:     	mov	x21, #0x0               ; =0
100772f90:     	mov	x20, #0x0               ; =0
100772f94:     	ldr	q0, [x23, #0x60]
100772f98:     	stur	q0, [x29, #-0xc0]
100772f9c:     	ldr	x8, [x23, #0x70]
100772fa0:     	stur	x8, [x29, #-0xb0]
100772fa4:     	stp	xzr, xzr, [x23, #0x68]
100772fa8:     	str	xzr, [x23, #0x60]
100772fac:     	mov	w1, #0x99               ; =153
100772fb0:     	ldr	x9, [sp, #0xa0]
100772fb4:     	ldr	x10, [sp, #0xb0]
100772fb8:     	b	0x1007732e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfc0>
100772fbc:     	str	x24, [sp, #0x98]
100772fc0:     	str	x27, [sp, #0x88]
100772fc4:     	mov	x0, x23
100772fc8:     	ldr	x1, [sp, #0x78]
100772fcc:     	bl	0x10256fa2c <_BUILTIN_LEN>
100772fd0:     	cbz	x0, 0x100773158 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xe34>
100772fd4:     	mov	x20, x0
100772fd8:     	mov	w1, #0x8                ; =8
100772fdc:     	bl	0x10243a238 <_RICH_COMPARE_GE_CBOOL_LONG_DIGIT>
100772fe0:     	cmp	w0, #0x0
100772fe4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100772fe8:     	ldr	x8, [x8, #0x3a0]
100772fec:     	csel	x21, x8, x25, ne
100772ff0:     	mov	x0, x21
100772ff4:     	bl	0x100768360 <_CHECK_IF_TRUE>
100772ff8:     	cmn	w0, #0x1
100772ffc:     	b.eq	0x100773184 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xe60>
100773000:     	cbz	w0, 0x100773020 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xcfc>
100773004:     	mov	x0, x20
100773008:     	mov	w1, #0x64               ; =100
10077300c:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
100773010:     	cmp	w0, #0x0
100773014:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100773018:     	ldr	x8, [x8, #0x3a0]
10077301c:     	csel	x21, x8, x25, ne
100773020:     	ldr	x8, [x21]
100773024:     	add	x8, x8, #0x1
100773028:     	str	x8, [x21]
10077302c:     	ldr	x8, [x20]
100773030:     	subs	x8, x8, #0x1
100773034:     	str	x8, [x20]
100773038:     	b.ne	0x10077304c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xd28>
10077303c:     	ldr	x8, [x20, #0x8]
100773040:     	ldr	x8, [x8, #0x30]
100773044:     	mov	x0, x20
100773048:     	blr	x8
10077304c:     	mov	x0, x21
100773050:     	bl	0x100768360 <_CHECK_IF_TRUE>
100773054:     	mov	x20, x0
100773058:     	ldr	x8, [x21]
10077305c:     	subs	x8, x8, #0x1
100773060:     	str	x8, [x21]
100773064:     	b.ne	0x100773078 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xd54>
100773068:     	ldr	x8, [x21, #0x8]
10077306c:     	ldr	x8, [x8, #0x30]
100773070:     	mov	x0, x21
100773074:     	blr	x8
100773078:     	cmn	w20, #0x1
10077307c:     	b.eq	0x10077320c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xee8>
100773080:     	ldr	x27, [sp, #0x88]
100773084:     	ldp	x19, x23, [sp, #0xd8]
100773088:     	ldr	x24, [sp, #0x98]
10077308c:     	cbnz	w20, 0x100773244 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xf20>
100773090:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100773094:     	ldr	x2, [x8, #0x1f0]
100773098:     	mov	w8, #0x9f               ; =159
10077309c:     	str	w8, [x24, #0x28]
1007730a0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007730a4:     	ldr	x8, [x8, #0x1e8]
1007730a8:     	ldr	x1, [x8]
1007730ac:     	mov	x0, x23
1007730b0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007730b4:     	stur	x0, [x29, #-0xc0]
1007730b8:     	sub	x1, x29, #0xc0
1007730bc:     	mov	x0, x23
1007730c0:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007730c4:     	mov	w1, #0x9f               ; =159
1007730c8:     	mov	x22, #0x0               ; =0
1007730cc:     	mov	x25, #0x0               ; =0
1007730d0:     	str	xzr, [sp, #0xa8]
1007730d4:     	mov	x12, #0x0               ; =0
1007730d8:     	mov	x10, #0x0               ; =0
1007730dc:     	ldr	x9, [sp, #0xa0]
1007730e0:     	ldp	x21, x20, [sp, #0x78]
1007730e4:     	b	0x1007732e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfc0>
1007730e8:     	ldr	x8, [x0, #0x8]
1007730ec:     	ldr	x8, [x8, #0x30]
1007730f0:     	blr	x8
1007730f4:     	ldr	x0, [sp, #0xb8]
1007730f8:     	ldr	x8, [x0]
1007730fc:     	subs	x8, x8, #0x1
100773100:     	str	x8, [x0]
100773104:     	b.ne	0x100772eb4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xb90>
100773108:     	ldr	x8, [x0, #0x8]
10077310c:     	ldr	x8, [x8, #0x30]
100773110:     	blr	x8
100773114:     	ldr	x8, [x27]
100773118:     	subs	x8, x8, #0x1
10077311c:     	str	x8, [x27]
100773120:     	b.ne	0x100772ec4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xba0>
100773124:     	mov	x0, x27
100773128:     	ldr	x8, [x27, #0x8]
10077312c:     	ldr	x8, [x8, #0x30]
100773130:     	blr	x8
100773134:     	ldr	x0, [sp, #0x90]
100773138:     	ldr	x8, [x0]
10077313c:     	subs	x8, x8, #0x1
100773140:     	str	x8, [x0]
100773144:     	b.ne	0x100772ed8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xbb4>
100773148:     	ldr	x8, [x0, #0x8]
10077314c:     	ldr	x8, [x8, #0x30]
100773150:     	blr	x8
100773154:     	b	0x100772ed8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xbb4>
100773158:     	ldr	x9, [sp, #0xe0]
10077315c:     	ldr	q0, [x9, #0x60]
100773160:     	stur	q0, [x29, #-0xc0]
100773164:     	ldr	x8, [x9, #0x70]
100773168:     	stur	x8, [x29, #-0xb0]
10077316c:     	stp	xzr, xzr, [x9, #0x68]
100773170:     	str	xzr, [x9, #0x60]
100773174:     	stur	x8, [x29, #-0x70]
100773178:     	ldur	q0, [x29, #-0xc0]
10077317c:     	stur	q0, [x29, #-0x80]
100773180:     	b	0x1007731d0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xeac>
100773184:     	ldr	x9, [sp, #0xe0]
100773188:     	ldr	q0, [x9, #0x60]
10077318c:     	stur	q0, [x29, #-0xc0]
100773190:     	ldr	x8, [x9, #0x70]
100773194:     	stp	xzr, xzr, [x9, #0x68]
100773198:     	str	xzr, [x9, #0x60]
10077319c:     	stur	x8, [x29, #-0x70]
1007731a0:     	ldur	q0, [x29, #-0xc0]
1007731a4:     	stur	q0, [x29, #-0x80]
1007731a8:     	stp	xzr, xzr, [x29, #-0xb8]
1007731ac:     	stur	xzr, [x29, #-0xc0]
1007731b0:     	ldr	x8, [x20]
1007731b4:     	subs	x8, x8, #0x1
1007731b8:     	str	x8, [x20]
1007731bc:     	b.ne	0x1007731d0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xeac>
1007731c0:     	ldr	x8, [x20, #0x8]
1007731c4:     	ldr	x8, [x8, #0x30]
1007731c8:     	mov	x0, x20
1007731cc:     	blr	x8
1007731d0:     	mov	x22, #0x0               ; =0
1007731d4:     	mov	x25, #0x0               ; =0
1007731d8:     	str	xzr, [sp, #0xa8]
1007731dc:     	mov	x12, #0x0               ; =0
1007731e0:     	mov	x10, #0x0               ; =0
1007731e4:     	ldur	q0, [x29, #-0x80]
1007731e8:     	stur	q0, [x29, #-0xc0]
1007731ec:     	ldur	x8, [x29, #-0x70]
1007731f0:     	stur	x8, [x29, #-0xb0]
1007731f4:     	mov	w1, #0x9e               ; =158
1007731f8:     	ldr	x9, [sp, #0xa0]
1007731fc:     	ldp	x20, x27, [sp, #0x80]
100773200:     	ldr	x21, [sp, #0x78]
100773204:     	ldp	x19, x23, [sp, #0xd8]
100773208:     	b	0x1007732e0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfbc>
10077320c:     	mov	x22, #0x0               ; =0
100773210:     	mov	x25, #0x0               ; =0
100773214:     	str	xzr, [sp, #0xa8]
100773218:     	mov	x12, #0x0               ; =0
10077321c:     	mov	x10, #0x0               ; =0
100773220:     	ldr	x23, [sp, #0xe0]
100773224:     	ldr	q0, [x23, #0x60]
100773228:     	stur	q0, [x29, #-0xc0]
10077322c:     	ldr	x8, [x23, #0x70]
100773230:     	stur	x8, [x29, #-0xb0]
100773234:     	stp	xzr, xzr, [x23, #0x68]
100773238:     	str	xzr, [x23, #0x60]
10077323c:     	mov	w1, #0x9e               ; =158
100773240:     	b	0x1007732d0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfac>
100773244:     	adrp	x22, 0x102600000 <__MergedGlobals.136+0xa38>
100773248:     	ldr	x2, [x22, #0xf90]
10077324c:     	mov	x0, x23
100773250:     	ldr	x1, [sp, #0xe8]
100773254:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100773258:     	cbz	x0, 0x10077329c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xf78>
10077325c:     	mov	x20, x0
100773260:     	ldr	x1, [sp, #0x78]
100773264:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100773268:     	mov	x21, x0
10077326c:     	ldr	x8, [x20]
100773270:     	subs	x8, x8, #0x1
100773274:     	str	x8, [x20]
100773278:     	b.ne	0x10077328c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xf68>
10077327c:     	ldr	x8, [x20, #0x8]
100773280:     	ldr	x8, [x8, #0x30]
100773284:     	mov	x0, x20
100773288:     	blr	x8
10077328c:     	cmp	w21, #0x1
100773290:     	b.eq	0x100773e28 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1b04>
100773294:     	cmn	w21, #0x1
100773298:     	b.ne	0x100773e90 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1b6c>
10077329c:     	mov	x22, #0x0               ; =0
1007732a0:     	mov	x25, #0x0               ; =0
1007732a4:     	str	xzr, [sp, #0xa8]
1007732a8:     	mov	x12, #0x0               ; =0
1007732ac:     	mov	x10, #0x0               ; =0
1007732b0:     	ldr	x23, [sp, #0xe0]
1007732b4:     	ldr	q0, [x23, #0x60]
1007732b8:     	stur	q0, [x29, #-0xc0]
1007732bc:     	ldr	x8, [x23, #0x70]
1007732c0:     	stur	x8, [x29, #-0xb0]
1007732c4:     	stp	xzr, xzr, [x23, #0x68]
1007732c8:     	str	xzr, [x23, #0x60]
1007732cc:     	mov	w1, #0xa0               ; =160
1007732d0:     	ldr	x9, [sp, #0xa0]
1007732d4:     	ldp	x20, x27, [sp, #0x80]
1007732d8:     	ldr	x21, [sp, #0x78]
1007732dc:     	ldr	x19, [sp, #0xd8]
1007732e0:     	ldr	x24, [sp, #0x98]
1007732e4:     	str	x12, [sp, #0xd0]
1007732e8:     	str	x10, [sp, #0xb0]
1007732ec:     	str	x9, [sp, #0xa0]
1007732f0:     	ldur	q0, [x29, #-0xc0]
1007732f4:     	stur	q0, [x29, #-0xe0]
1007732f8:     	ldur	x8, [x29, #-0xb0]
1007732fc:     	stur	x8, [x29, #-0xd0]
100773300:     	stp	xzr, xzr, [x29, #-0xb8]
100773304:     	stur	xzr, [x29, #-0xc0]
100773308:     	ldr	x28, [x23, #0x140]
10077330c:     	cbz	x28, 0x10077331c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xff8>
100773310:     	ldr	x8, [x28]
100773314:     	add	x8, x8, #0x1
100773318:     	str	x8, [x28]
10077331c:     	ldur	x26, [x29, #-0xd0]
100773320:     	mov	x0, x24
100773324:     	bl	0x102443930 <_MAKE_TRACEBACK>
100773328:     	cbz	x26, 0x10077333c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1018>
10077332c:     	str	x26, [x0, #0x10]
100773330:     	ldr	x8, [x26]
100773334:     	add	x8, x8, #0x1
100773338:     	str	x8, [x26]
10077333c:     	ldur	x8, [x29, #-0xd0]
100773340:     	cbz	x8, 0x10077336c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1048>
100773344:     	ldr	x9, [x8]
100773348:     	subs	x9, x9, #0x1
10077334c:     	str	x9, [x8]
100773350:     	b.ne	0x10077336c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1048>
100773354:     	ldr	x9, [x8, #0x8]
100773358:     	ldr	x9, [x9, #0x30]
10077335c:     	mov	x26, x0
100773360:     	mov	x0, x8
100773364:     	blr	x9
100773368:     	mov	x0, x26
10077336c:     	stur	x0, [x29, #-0xd0]
100773370:     	sub	x1, x29, #0xe0
100773374:     	mov	x0, x23
100773378:     	bl	0x1007694c4 <_PUBLISH_CURRENT_EXCEPTION>
10077337c:     	ldr	x8, [x23, #0x140]
100773380:     	ldr	x1, [x8, #0x8]
100773384:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100773388:     	ldr	x8, [x8, #0xc0]
10077338c:     	ldr	x2, [x8]
100773390:     	mov	x0, x23
100773394:     	bl	0x100769604 <_EXCEPTION_MATCH_BOOL>
100773398:     	mov	x26, x0
10077339c:     	cbz	w0, 0x100773458 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1134>
1007733a0:     	str	x27, [sp, #0x88]
1007733a4:     	mov	x27, x26
1007733a8:     	str	x28, [sp, #0x98]
1007733ac:     	ldr	x8, [x23, #0x140]
1007733b0:     	ldr	x9, [x8, #0x8]
1007733b4:     	ldr	x10, [x8, #0x28]
1007733b8:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007733bc:     	ldr	x28, [x28, #0x388]
1007733c0:     	cmp	x10, #0x0
1007733c4:     	csel	x10, x28, x10, eq
1007733c8:     	mov	w11, #0x92              ; =146
1007733cc:     	str	w11, [x24, #0x28]
1007733d0:     	stp	x9, x8, [x29, #-0xa0]
1007733d4:     	stur	x10, [x29, #-0x90]
1007733d8:     	sub	x2, x29, #0xa0
1007733dc:     	mov	x0, x23
1007733e0:     	ldr	x1, [sp, #0x90]
1007733e4:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1007733e8:     	cbz	x0, 0x100773474 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1150>
1007733ec:     	mov	x26, x0
1007733f0:     	bl	0x100768360 <_CHECK_IF_TRUE>
1007733f4:     	ldr	x8, [x26]
1007733f8:     	subs	x8, x8, #0x1
1007733fc:     	str	x8, [x26]
100773400:     	b.ne	0x10077341c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x10f8>
100773404:     	ldr	x8, [x26, #0x8]
100773408:     	ldr	x8, [x8, #0x30]
10077340c:     	str	w0, [sp, #0x80]
100773410:     	mov	x0, x26
100773414:     	blr	x8
100773418:     	ldr	w0, [sp, #0x80]
10077341c:     	ldr	x12, [sp, #0xb8]
100773420:     	cbz	w0, 0x1007734a4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1180>
100773424:     	cmn	w0, #0x1
100773428:     	b.ne	0x100773b68 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1844>
10077342c:     	mov	x26, x27
100773430:     	ldr	q0, [x23, #0x60]
100773434:     	stur	q0, [x29, #-0xc0]
100773438:     	ldr	x8, [x23, #0x70]
10077343c:     	stur	x8, [x29, #-0xb0]
100773440:     	stp	xzr, xzr, [x23, #0x68]
100773444:     	str	xzr, [x23, #0x60]
100773448:     	mov	w1, #0x92               ; =146
10077344c:     	ldr	x28, [sp, #0x98]
100773450:     	ldr	x27, [sp, #0x88]
100773454:     	b	0x1007734e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x11c0>
100773458:     	sub	x1, x29, #0xc0
10077345c:     	mov	x0, x23
100773460:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100773464:     	tbz	w0, #0x0, 0x100773e18 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1af4>
100773468:     	mov	w1, #0x0                ; =0
10077346c:     	ldr	x12, [sp, #0xb8]
100773470:     	b	0x1007734c8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x11a4>
100773474:     	ldr	q0, [x23, #0x60]
100773478:     	stur	q0, [x29, #-0xc0]
10077347c:     	ldr	x8, [x23, #0x70]
100773480:     	stur	x8, [x29, #-0xb0]
100773484:     	stp	xzr, xzr, [x23, #0x68]
100773488:     	str	xzr, [x23, #0x60]
10077348c:     	mov	w1, #0x92               ; =146
100773490:     	ldr	x12, [sp, #0xb8]
100773494:     	ldr	x28, [sp, #0x98]
100773498:     	mov	x26, x27
10077349c:     	ldr	x27, [sp, #0x88]
1007734a0:     	b	0x1007734e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x11c0>
1007734a4:     	sub	x1, x29, #0xc0
1007734a8:     	mov	x0, x23
1007734ac:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007734b0:     	mov	x26, x27
1007734b4:     	tbz	w0, #0x0, 0x100773e20 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1afc>
1007734b8:     	mov	w1, #0x0                ; =0
1007734bc:     	ldr	x12, [sp, #0xb8]
1007734c0:     	ldr	x28, [sp, #0x98]
1007734c4:     	ldr	x27, [sp, #0x88]
1007734c8:     	ldur	x8, [x29, #-0xb0]
1007734cc:     	cbz	x8, 0x1007734e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x11c0>
1007734d0:     	ldr	x9, [x8, #0x18]
1007734d4:     	cmp	x9, x24
1007734d8:     	b.ne	0x1007734e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x11c0>
1007734dc:     	ldr	w8, [x8, #0x24]
1007734e0:     	str	w8, [x24, #0x28]
1007734e4:     	ldur	q0, [x29, #-0xc0]
1007734e8:     	stur	q0, [x29, #-0xa0]
1007734ec:     	ldur	x8, [x29, #-0xb0]
1007734f0:     	stur	x8, [x29, #-0x90]
1007734f4:     	stp	xzr, xzr, [x29, #-0xb8]
1007734f8:     	stur	xzr, [x29, #-0xc0]
1007734fc:     	ldr	x0, [x23, #0x140]
100773500:     	str	x28, [x23, #0x140]
100773504:     	cbz	x0, 0x100773540 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x121c>
100773508:     	ldr	x8, [x0]
10077350c:     	subs	x8, x8, #0x1
100773510:     	str	x8, [x0]
100773514:     	b.ne	0x100773540 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x121c>
100773518:     	ldr	x8, [x0, #0x8]
10077351c:     	ldr	x8, [x8, #0x30]
100773520:     	mov	x28, x27
100773524:     	mov	x27, x26
100773528:     	mov	x26, x1
10077352c:     	blr	x8
100773530:     	mov	x1, x26
100773534:     	mov	x26, x27
100773538:     	mov	x27, x28
10077353c:     	ldr	x12, [sp, #0xb8]
100773540:     	ldur	q0, [x29, #-0xa0]
100773544:     	stur	q0, [x29, #-0x100]
100773548:     	ldur	x8, [x29, #-0x90]
10077354c:     	stur	x8, [x29, #-0xf0]
100773550:     	stp	xzr, xzr, [x29, #-0xb8]
100773554:     	stur	xzr, [x29, #-0xc0]
100773558:     	cbz	w26, 0x100773b14 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x17f0>
10077355c:     	ldur	q0, [x29, #-0xa0]
100773560:     	stur	q0, [x29, #-0xc0]
100773564:     	ldur	x8, [x29, #-0x90]
100773568:     	stur	x8, [x29, #-0xb0]
10077356c:     	ldr	x11, [sp, #0xa0]
100773570:     	ldr	x0, [sp, #0x90]
100773574:     	ldur	q0, [x29, #-0xc0]
100773578:     	str	q0, [sp, #0x110]
10077357c:     	ldur	x8, [x29, #-0xb0]
100773580:     	str	x8, [sp, #0x120]
100773584:     	stp	xzr, xzr, [x29, #-0xb8]
100773588:     	stur	xzr, [x29, #-0xc0]
10077358c:     	ldr	x8, [x12]
100773590:     	subs	x8, x8, #0x1
100773594:     	str	x8, [x12]
100773598:     	b.ne	0x1007735e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x12c0>
10077359c:     	ldr	x8, [x12, #0x8]
1007735a0:     	ldr	x8, [x8, #0x30]
1007735a4:     	mov	x26, x11
1007735a8:     	str	x24, [sp, #0x98]
1007735ac:     	mov	x23, x22
1007735b0:     	mov	x22, x20
1007735b4:     	mov	x20, x27
1007735b8:     	mov	x27, x0
1007735bc:     	mov	x0, x12
1007735c0:     	mov	x19, x1
1007735c4:     	blr	x8
1007735c8:     	mov	x1, x19
1007735cc:     	mov	x0, x27
1007735d0:     	mov	x27, x20
1007735d4:     	mov	x20, x22
1007735d8:     	mov	x22, x23
1007735dc:     	ldr	x24, [sp, #0x98]
1007735e0:     	mov	x11, x26
1007735e4:     	cbz	x27, 0x100773624 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1300>
1007735e8:     	ldr	x8, [x27]
1007735ec:     	subs	x8, x8, #0x1
1007735f0:     	str	x8, [x27]
1007735f4:     	b.ne	0x100773624 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1300>
1007735f8:     	ldr	x8, [x27, #0x8]
1007735fc:     	ldr	x8, [x8, #0x30]
100773600:     	mov	x26, x11
100773604:     	mov	x9, x27
100773608:     	mov	x27, x0
10077360c:     	mov	x0, x9
100773610:     	mov	x28, x1
100773614:     	blr	x8
100773618:     	mov	x1, x28
10077361c:     	mov	x0, x27
100773620:     	mov	x11, x26
100773624:     	cbz	x0, 0x100773660 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x133c>
100773628:     	ldr	x8, [x0]
10077362c:     	subs	x8, x8, #0x1
100773630:     	str	x8, [x0]
100773634:     	ldr	x27, [sp, #0xa8]
100773638:     	b.ne	0x100773658 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1334>
10077363c:     	ldr	x8, [x0, #0x8]
100773640:     	ldr	x8, [x8, #0x30]
100773644:     	mov	x26, x11
100773648:     	mov	x28, x1
10077364c:     	blr	x8
100773650:     	mov	x1, x28
100773654:     	mov	x11, x26
100773658:     	ldr	x9, [sp, #0xb0]
10077365c:     	b	0x100773664 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1340>
100773660:     	ldp	x27, x9, [sp, #0xa8]
100773664:     	ldr	x10, [sp, #0xd0]
100773668:     	mov	x12, x21
10077366c:     	mov	x28, x20
100773670:     	ldr	q0, [sp, #0x110]
100773674:     	stur	q0, [x29, #-0xc0]
100773678:     	ldr	x8, [sp, #0x120]
10077367c:     	stur	x8, [x29, #-0xb0]
100773680:     	ldur	x26, [x29, #-0xb0]
100773684:     	cbz	x26, 0x1007736d4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x13b0>
100773688:     	ldr	x8, [x26, #0x18]
10077368c:     	cmp	x8, x24
100773690:     	b.eq	0x100773748 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1424>
100773694:     	mov	x23, x12
100773698:     	mov	x19, x10
10077369c:     	mov	x20, x27
1007736a0:     	mov	x21, x22
1007736a4:     	mov	x22, x25
1007736a8:     	mov	x25, x9
1007736ac:     	mov	x27, x11
1007736b0:     	mov	x0, x24
1007736b4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007736b8:     	str	x26, [x0, #0x10]
1007736bc:     	ldr	x8, [x26]
1007736c0:     	add	x8, x8, #0x1
1007736c4:     	str	x8, [x26]
1007736c8:     	ldur	x8, [x29, #-0xb0]
1007736cc:     	cbnz	x8, 0x100773700 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x13dc>
1007736d0:     	b	0x100773728 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1404>
1007736d4:     	mov	x23, x12
1007736d8:     	mov	x19, x10
1007736dc:     	mov	x20, x27
1007736e0:     	mov	x21, x22
1007736e4:     	mov	x22, x25
1007736e8:     	mov	x25, x9
1007736ec:     	mov	x27, x11
1007736f0:     	mov	x0, x24
1007736f4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007736f8:     	ldur	x8, [x29, #-0xb0]
1007736fc:     	cbz	x8, 0x100773728 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1404>
100773700:     	ldr	x9, [x8]
100773704:     	subs	x9, x9, #0x1
100773708:     	str	x9, [x8]
10077370c:     	b.ne	0x100773728 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1404>
100773710:     	ldr	x9, [x8, #0x8]
100773714:     	ldr	x9, [x9, #0x30]
100773718:     	mov	x26, x0
10077371c:     	mov	x0, x8
100773720:     	blr	x9
100773724:     	mov	x0, x26
100773728:     	stur	x0, [x29, #-0xb0]
10077372c:     	mov	x11, x27
100773730:     	mov	x9, x25
100773734:     	mov	x25, x22
100773738:     	mov	x22, x21
10077373c:     	mov	x27, x20
100773740:     	mov	x10, x19
100773744:     	mov	x12, x23
100773748:     	mov	x21, x22
10077374c:     	stp	x25, x22, [sp, #0x50]
100773750:     	mov	x22, x25
100773754:     	mov	x20, x27
100773758:     	stp	x10, x27, [sp, #0x40]
10077375c:     	str	x10, [sp, #0xd0]
100773760:     	mov	x23, x12
100773764:     	stp	x28, x12, [sp, #0x30]
100773768:     	mov	x19, x28
10077376c:     	mov	x25, x9
100773770:     	stp	x11, x9, [sp, #0x20]
100773774:     	mov	x27, x11
100773778:     	ldr	x8, [sp, #0xd8]
10077377c:     	ldp	x26, x28, [sp, #0xc0]
100773780:     	stp	x26, x8, [sp, #0x10]
100773784:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100773788:     	add	x1, x1, #0xd3d
10077378c:     	ldr	x8, [sp, #0xe8]
100773790:     	stp	x8, x28, [sp]
100773794:     	mov	x0, x24
100773798:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10077379c:     	adrp	x9, 0x102600000 <__MergedGlobals.136+0xa38>
1007737a0:     	ldr	x0, [x9, #0xea8]
1007737a4:     	cmp	x24, x0
1007737a8:     	b.ne	0x1007737d0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x14ac>
1007737ac:     	ldr	x8, [x0]
1007737b0:     	subs	x8, x8, #0x1
1007737b4:     	str	x8, [x0]
1007737b8:     	b.ne	0x1007737cc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x14a8>
1007737bc:     	ldr	x8, [x0, #0x8]
1007737c0:     	ldr	x8, [x8, #0x30]
1007737c4:     	blr	x8
1007737c8:     	adrp	x9, 0x102600000 <__MergedGlobals.136+0xa38>
1007737cc:     	str	xzr, [x9, #0xea8]
1007737d0:     	ldr	x8, [sp, #0xe0]
1007737d4:     	ldr	x8, [x8, #0x38]
1007737d8:     	ldr	x9, [x8, #0x8]
1007737dc:     	ldp	x24, x9, [x9, #0x28]
1007737e0:     	str	x9, [x8, #0x8]
1007737e4:     	mov	w8, #-0x1               ; =-1
1007737e8:     	str	w8, [x24, #0x40]
1007737ec:     	ldr	x0, [x24, #0x10]
1007737f0:     	cbz	x0, 0x100773808 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x14e4>
1007737f4:     	str	xzr, [x24, #0x10]
1007737f8:     	ldr	x8, [x0]
1007737fc:     	subs	x8, x8, #0x1
100773800:     	str	x8, [x0]
100773804:     	b.eq	0x100773af4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x17d0>
100773808:     	ldr	x8, [x24]
10077380c:     	subs	x8, x8, #0x1
100773810:     	str	x8, [x24]
100773814:     	b.ne	0x100773828 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1504>
100773818:     	ldr	x8, [x24, #0x8]
10077381c:     	ldr	x8, [x8, #0x30]
100773820:     	mov	x0, x24
100773824:     	blr	x8
100773828:     	str	xzr, [x24, #0x88]
10077382c:     	ldur	q0, [x29, #-0xc0]
100773830:     	str	q0, [sp, #0xf0]
100773834:     	ldur	x8, [x29, #-0xb0]
100773838:     	str	x8, [sp, #0x100]
10077383c:     	stp	xzr, xzr, [x29, #-0xc0]
100773840:     	stur	xzr, [x29, #-0xb0]
100773844:     	cbz	x27, 0x100773868 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1544>
100773848:     	ldr	x8, [x27]
10077384c:     	subs	x8, x8, #0x1
100773850:     	str	x8, [x27]
100773854:     	b.ne	0x100773868 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1544>
100773858:     	ldr	x8, [x27, #0x8]
10077385c:     	ldr	x8, [x8, #0x30]
100773860:     	mov	x0, x27
100773864:     	blr	x8
100773868:     	cbz	x25, 0x10077388c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1568>
10077386c:     	mov	x0, x25
100773870:     	ldr	x8, [x25]
100773874:     	subs	x8, x8, #0x1
100773878:     	str	x8, [x25]
10077387c:     	b.ne	0x10077388c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1568>
100773880:     	ldr	x8, [x0, #0x8]
100773884:     	ldr	x8, [x8, #0x30]
100773888:     	blr	x8
10077388c:     	mov	x24, x22
100773890:     	cbz	x19, 0x1007738b4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1590>
100773894:     	ldr	x8, [x19]
100773898:     	subs	x8, x8, #0x1
10077389c:     	str	x8, [x19]
1007738a0:     	b.ne	0x1007738b4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1590>
1007738a4:     	ldr	x8, [x19, #0x8]
1007738a8:     	ldr	x8, [x8, #0x30]
1007738ac:     	mov	x0, x19
1007738b0:     	blr	x8
1007738b4:     	cbz	x23, 0x1007738d8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x15b4>
1007738b8:     	ldr	x8, [x23]
1007738bc:     	subs	x8, x8, #0x1
1007738c0:     	str	x8, [x23]
1007738c4:     	b.ne	0x1007738d8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x15b4>
1007738c8:     	ldr	x8, [x23, #0x8]
1007738cc:     	ldr	x8, [x8, #0x30]
1007738d0:     	mov	x0, x23
1007738d4:     	blr	x8
1007738d8:     	ldr	x0, [sp, #0xd0]
1007738dc:     	cbz	x0, 0x1007738fc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x15d8>
1007738e0:     	ldr	x8, [x0]
1007738e4:     	subs	x8, x8, #0x1
1007738e8:     	str	x8, [x0]
1007738ec:     	b.ne	0x1007738fc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x15d8>
1007738f0:     	ldr	x8, [x0, #0x8]
1007738f4:     	ldr	x8, [x8, #0x30]
1007738f8:     	blr	x8
1007738fc:     	ldr	x19, [sp, #0xd8]
100773900:     	cbz	x20, 0x100773924 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1600>
100773904:     	ldr	x8, [x20]
100773908:     	subs	x8, x8, #0x1
10077390c:     	str	x8, [x20]
100773910:     	b.ne	0x100773924 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1600>
100773914:     	ldr	x8, [x20, #0x8]
100773918:     	ldr	x8, [x8, #0x30]
10077391c:     	mov	x0, x20
100773920:     	blr	x8
100773924:     	ldr	x22, [sp, #0xe0]
100773928:     	cbz	x24, 0x10077394c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1628>
10077392c:     	ldr	x8, [x24]
100773930:     	subs	x8, x8, #0x1
100773934:     	str	x8, [x24]
100773938:     	b.ne	0x10077394c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1628>
10077393c:     	ldr	x8, [x24, #0x8]
100773940:     	ldr	x8, [x8, #0x30]
100773944:     	mov	x0, x24
100773948:     	blr	x8
10077394c:     	cbz	x21, 0x100773970 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x164c>
100773950:     	ldr	x8, [x21]
100773954:     	subs	x8, x8, #0x1
100773958:     	str	x8, [x21]
10077395c:     	b.ne	0x100773970 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x164c>
100773960:     	ldr	x8, [x21, #0x8]
100773964:     	ldr	x8, [x8, #0x30]
100773968:     	mov	x0, x21
10077396c:     	blr	x8
100773970:     	ldr	q0, [sp, #0xf0]
100773974:     	stur	q0, [x29, #-0xc0]
100773978:     	ldr	x8, [sp, #0x100]
10077397c:     	stur	x8, [x29, #-0xb0]
100773980:     	ldr	x0, [sp, #0xe8]
100773984:     	ldr	x8, [x0]
100773988:     	subs	x8, x8, #0x1
10077398c:     	str	x8, [x0]
100773990:     	b.eq	0x100773a84 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1760>
100773994:     	ldr	x8, [x28]
100773998:     	subs	x8, x8, #0x1
10077399c:     	str	x8, [x28]
1007739a0:     	b.eq	0x100773aa0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x177c>
1007739a4:     	ldr	x8, [x26]
1007739a8:     	subs	x8, x8, #0x1
1007739ac:     	str	x8, [x26]
1007739b0:     	b.eq	0x100773ac0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x179c>
1007739b4:     	ldr	x8, [x19]
1007739b8:     	subs	x8, x8, #0x1
1007739bc:     	str	x8, [x19]
1007739c0:     	b.eq	0x100773ae0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x17bc>
1007739c4:     	ldur	x8, [x29, #-0xb0]
1007739c8:     	ldp	x0, x20, [x22, #0x60]
1007739cc:     	ldr	x19, [x22, #0x70]
1007739d0:     	ldur	q0, [x29, #-0xc0]
1007739d4:     	str	q0, [x22, #0x60]
1007739d8:     	str	x8, [x22, #0x70]
1007739dc:     	cbz	x0, 0x1007739fc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x16d8>
1007739e0:     	ldr	x8, [x0]
1007739e4:     	subs	x8, x8, #0x1
1007739e8:     	str	x8, [x0]
1007739ec:     	b.ne	0x1007739fc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x16d8>
1007739f0:     	ldr	x8, [x0, #0x8]
1007739f4:     	ldr	x8, [x8, #0x30]
1007739f8:     	blr	x8
1007739fc:     	cbz	x20, 0x100773a20 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x16fc>
100773a00:     	ldr	x8, [x20]
100773a04:     	subs	x8, x8, #0x1
100773a08:     	str	x8, [x20]
100773a0c:     	b.ne	0x100773a20 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x16fc>
100773a10:     	ldr	x8, [x20, #0x8]
100773a14:     	ldr	x8, [x8, #0x30]
100773a18:     	mov	x0, x20
100773a1c:     	blr	x8
100773a20:     	mov	x28, #0x0               ; =0
100773a24:     	cbz	x19, 0x100773a48 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1724>
100773a28:     	ldr	x8, [x19]
100773a2c:     	subs	x8, x8, #0x1
100773a30:     	str	x8, [x19]
100773a34:     	b.ne	0x100773a48 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1724>
100773a38:     	ldr	x8, [x19, #0x8]
100773a3c:     	ldr	x8, [x8, #0x30]
100773a40:     	mov	x0, x19
100773a44:     	blr	x8
100773a48:     	ldur	x8, [x29, #-0x60]
100773a4c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100773a50:     	ldr	x9, [x9, #0x10]
100773a54:     	ldr	x9, [x9]
100773a58:     	cmp	x9, x8
100773a5c:     	b.ne	0x100773f50 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1c2c>
100773a60:     	mov	x0, x28
100773a64:     	add	sp, sp, #0x1e0
100773a68:     	ldp	x29, x30, [sp, #0x50]
100773a6c:     	ldp	x20, x19, [sp, #0x40]
100773a70:     	ldp	x22, x21, [sp, #0x30]
100773a74:     	ldp	x24, x23, [sp, #0x20]
100773a78:     	ldp	x26, x25, [sp, #0x10]
100773a7c:     	ldp	x28, x27, [sp], #0x60
100773a80:     	ret
100773a84:     	ldr	x8, [x0, #0x8]
100773a88:     	ldr	x8, [x8, #0x30]
100773a8c:     	blr	x8
100773a90:     	ldr	x8, [x28]
100773a94:     	subs	x8, x8, #0x1
100773a98:     	str	x8, [x28]
100773a9c:     	b.ne	0x1007739a4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1680>
100773aa0:     	ldr	x8, [x28, #0x8]
100773aa4:     	ldr	x8, [x8, #0x30]
100773aa8:     	mov	x0, x28
100773aac:     	blr	x8
100773ab0:     	ldr	x8, [x26]
100773ab4:     	subs	x8, x8, #0x1
100773ab8:     	str	x8, [x26]
100773abc:     	b.ne	0x1007739b4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1690>
100773ac0:     	ldr	x8, [x26, #0x8]
100773ac4:     	ldr	x8, [x8, #0x30]
100773ac8:     	mov	x0, x26
100773acc:     	blr	x8
100773ad0:     	ldr	x8, [x19]
100773ad4:     	subs	x8, x8, #0x1
100773ad8:     	str	x8, [x19]
100773adc:     	b.ne	0x1007739c4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x16a0>
100773ae0:     	ldr	x8, [x19, #0x8]
100773ae4:     	ldr	x8, [x8, #0x30]
100773ae8:     	mov	x0, x19
100773aec:     	blr	x8
100773af0:     	b	0x1007739c4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x16a0>
100773af4:     	ldr	x8, [x0, #0x8]
100773af8:     	ldr	x8, [x8, #0x30]
100773afc:     	blr	x8
100773b00:     	ldr	x8, [x24]
100773b04:     	subs	x8, x8, #0x1
100773b08:     	str	x8, [x24]
100773b0c:     	b.ne	0x100773828 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1504>
100773b10:     	b	0x100773818 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x14f4>
100773b14:     	mov	x26, x1
100773b18:     	mov	w8, #0x92               ; =146
100773b1c:     	str	w8, [x24, #0x28]
100773b20:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100773b24:     	ldr	x2, [x8, #0xfd8]
100773b28:     	mov	x0, x23
100773b2c:     	ldr	x1, [sp, #0x90]
100773b30:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100773b34:     	cbz	x0, 0x100773d48 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1a24>
100773b38:     	ldr	x8, [x0]
100773b3c:     	subs	x8, x8, #0x1
100773b40:     	str	x8, [x0]
100773b44:     	ldr	x12, [sp, #0xb8]
100773b48:     	mov	x1, x26
100773b4c:     	b.ne	0x10077355c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1238>
100773b50:     	ldr	x8, [x0, #0x8]
100773b54:     	ldr	x8, [x8, #0x30]
100773b58:     	blr	x8
100773b5c:     	mov	x1, x26
100773b60:     	ldr	x12, [sp, #0xb8]
100773b64:     	b	0x10077355c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1238>
100773b68:     	ldr	x0, [x23, #0x140]
100773b6c:     	ldr	x8, [sp, #0x98]
100773b70:     	str	x8, [x23, #0x140]
100773b74:     	ldr	x24, [sp, #0x88]
100773b78:     	cbz	x0, 0x100773b98 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1874>
100773b7c:     	ldr	x8, [x0]
100773b80:     	subs	x8, x8, #0x1
100773b84:     	str	x8, [x0]
100773b88:     	b.ne	0x100773b98 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1874>
100773b8c:     	ldr	x8, [x0, #0x8]
100773b90:     	ldr	x8, [x8, #0x30]
100773b94:     	blr	x8
100773b98:     	ldr	x0, [x23, #0x38]
100773b9c:     	bl	0x100765d54 <_popFrameStack>
100773ba0:     	ldr	x0, [sp, #0xb8]
100773ba4:     	ldr	x8, [x0]
100773ba8:     	subs	x8, x8, #0x1
100773bac:     	str	x8, [x0]
100773bb0:     	b.eq	0x100773dc8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1aa4>
100773bb4:     	ldr	x8, [x24]
100773bb8:     	subs	x8, x8, #0x1
100773bbc:     	str	x8, [x24]
100773bc0:     	b.eq	0x100773de4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1ac0>
100773bc4:     	ldr	x0, [sp, #0x90]
100773bc8:     	ldr	x8, [x0]
100773bcc:     	subs	x8, x8, #0x1
100773bd0:     	str	x8, [x0]
100773bd4:     	b.eq	0x100773e08 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1ae4>
100773bd8:     	ldr	x8, [x28]
100773bdc:     	add	x8, x8, #0x1
100773be0:     	str	x8, [x28]
100773be4:     	ldr	x23, [sp, #0xa8]
100773be8:     	ldr	x0, [sp, #0xa0]
100773bec:     	cbz	x0, 0x100773c0c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x18e8>
100773bf0:     	ldr	x8, [x0]
100773bf4:     	subs	x8, x8, #0x1
100773bf8:     	str	x8, [x0]
100773bfc:     	b.ne	0x100773c0c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x18e8>
100773c00:     	ldr	x8, [x0, #0x8]
100773c04:     	ldr	x8, [x8, #0x30]
100773c08:     	blr	x8
100773c0c:     	ldr	x0, [sp, #0xb0]
100773c10:     	cbz	x0, 0x100773c30 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x190c>
100773c14:     	ldr	x8, [x0]
100773c18:     	subs	x8, x8, #0x1
100773c1c:     	str	x8, [x0]
100773c20:     	b.ne	0x100773c30 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x190c>
100773c24:     	ldr	x8, [x0, #0x8]
100773c28:     	ldr	x8, [x8, #0x30]
100773c2c:     	blr	x8
100773c30:     	cbz	x20, 0x100773c54 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1930>
100773c34:     	ldr	x8, [x20]
100773c38:     	subs	x8, x8, #0x1
100773c3c:     	str	x8, [x20]
100773c40:     	b.ne	0x100773c54 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1930>
100773c44:     	ldr	x8, [x20, #0x8]
100773c48:     	ldr	x8, [x8, #0x30]
100773c4c:     	mov	x0, x20
100773c50:     	blr	x8
100773c54:     	cbz	x21, 0x100773c78 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1954>
100773c58:     	ldr	x8, [x21]
100773c5c:     	subs	x8, x8, #0x1
100773c60:     	str	x8, [x21]
100773c64:     	b.ne	0x100773c78 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1954>
100773c68:     	ldr	x8, [x21, #0x8]
100773c6c:     	ldr	x8, [x8, #0x30]
100773c70:     	mov	x0, x21
100773c74:     	blr	x8
100773c78:     	ldr	x0, [sp, #0xd0]
100773c7c:     	cbz	x0, 0x100773c9c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1978>
100773c80:     	ldr	x8, [x0]
100773c84:     	subs	x8, x8, #0x1
100773c88:     	str	x8, [x0]
100773c8c:     	b.ne	0x100773c9c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1978>
100773c90:     	ldr	x8, [x0, #0x8]
100773c94:     	ldr	x8, [x8, #0x30]
100773c98:     	blr	x8
100773c9c:     	cbz	x23, 0x100773cc0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x199c>
100773ca0:     	ldr	x8, [x23]
100773ca4:     	subs	x8, x8, #0x1
100773ca8:     	str	x8, [x23]
100773cac:     	b.ne	0x100773cc0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x199c>
100773cb0:     	ldr	x8, [x23, #0x8]
100773cb4:     	ldr	x8, [x8, #0x30]
100773cb8:     	mov	x0, x23
100773cbc:     	blr	x8
100773cc0:     	cbz	x25, 0x100773ce4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x19c0>
100773cc4:     	ldr	x8, [x25]
100773cc8:     	subs	x8, x8, #0x1
100773ccc:     	str	x8, [x25]
100773cd0:     	b.ne	0x100773ce4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x19c0>
100773cd4:     	ldr	x8, [x25, #0x8]
100773cd8:     	ldr	x8, [x8, #0x30]
100773cdc:     	mov	x0, x25
100773ce0:     	blr	x8
100773ce4:     	cbz	x22, 0x100773d08 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x19e4>
100773ce8:     	ldr	x8, [x22]
100773cec:     	subs	x8, x8, #0x1
100773cf0:     	str	x8, [x22]
100773cf4:     	b.ne	0x100773d08 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x19e4>
100773cf8:     	ldr	x8, [x22, #0x8]
100773cfc:     	ldr	x8, [x8, #0x30]
100773d00:     	mov	x0, x22
100773d04:     	blr	x8
100773d08:     	ldr	x0, [sp, #0xe8]
100773d0c:     	ldr	x8, [x0]
100773d10:     	subs	x8, x8, #0x1
100773d14:     	str	x8, [x0]
100773d18:     	b.eq	0x100773d78 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1a54>
100773d1c:     	ldr	x0, [sp, #0xc8]
100773d20:     	ldr	x8, [x0]
100773d24:     	subs	x8, x8, #0x1
100773d28:     	str	x8, [x0]
100773d2c:     	b.eq	0x100773d98 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1a74>
100773d30:     	ldr	x0, [sp, #0xc0]
100773d34:     	ldr	x8, [x0]
100773d38:     	subs	x8, x8, #0x1
100773d3c:     	str	x8, [x0]
100773d40:     	b.ne	0x100773a28 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1704>
100773d44:     	b	0x100773db8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1a94>
100773d48:     	ldr	q0, [x23, #0x60]
100773d4c:     	stur	q0, [x29, #-0xc0]
100773d50:     	ldr	x8, [x23, #0x70]
100773d54:     	stur	x8, [x29, #-0xb0]
100773d58:     	stp	xzr, xzr, [x23, #0x68]
100773d5c:     	str	xzr, [x23, #0x60]
100773d60:     	sub	x0, x29, #0x100
100773d64:     	bl	0x100769728 <_RELEASE_ERROR_OCCURRED_STATE>
100773d68:     	mov	w1, #0x92               ; =146
100773d6c:     	ldr	x11, [sp, #0xa0]
100773d70:     	ldr	x12, [sp, #0xb8]
100773d74:     	b	0x100773570 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x124c>
100773d78:     	ldr	x8, [x0, #0x8]
100773d7c:     	ldr	x8, [x8, #0x30]
100773d80:     	blr	x8
100773d84:     	ldr	x0, [sp, #0xc8]
100773d88:     	ldr	x8, [x0]
100773d8c:     	subs	x8, x8, #0x1
100773d90:     	str	x8, [x0]
100773d94:     	b.ne	0x100773d30 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1a0c>
100773d98:     	ldr	x8, [x0, #0x8]
100773d9c:     	ldr	x8, [x8, #0x30]
100773da0:     	blr	x8
100773da4:     	ldr	x0, [sp, #0xc0]
100773da8:     	ldr	x8, [x0]
100773dac:     	subs	x8, x8, #0x1
100773db0:     	str	x8, [x0]
100773db4:     	b.ne	0x100773a28 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1704>
100773db8:     	ldr	x8, [x0, #0x8]
100773dbc:     	ldr	x8, [x8, #0x30]
100773dc0:     	blr	x8
100773dc4:     	b	0x100773a28 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1704>
100773dc8:     	ldr	x8, [x0, #0x8]
100773dcc:     	ldr	x8, [x8, #0x30]
100773dd0:     	blr	x8
100773dd4:     	ldr	x8, [x24]
100773dd8:     	subs	x8, x8, #0x1
100773ddc:     	str	x8, [x24]
100773de0:     	b.ne	0x100773bc4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x18a0>
100773de4:     	ldr	x8, [x24, #0x8]
100773de8:     	ldr	x8, [x8, #0x30]
100773dec:     	mov	x0, x24
100773df0:     	blr	x8
100773df4:     	ldr	x0, [sp, #0x90]
100773df8:     	ldr	x8, [x0]
100773dfc:     	subs	x8, x8, #0x1
100773e00:     	str	x8, [x0]
100773e04:     	b.ne	0x100773bd8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x18b4>
100773e08:     	ldr	x8, [x0, #0x8]
100773e0c:     	ldr	x8, [x8, #0x30]
100773e10:     	blr	x8
100773e14:     	b	0x100773bd8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x18b4>
100773e18:     	mov	w1, #0x92               ; =146
100773e1c:     	b	0x10077346c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1148>
100773e20:     	mov	w1, #0x92               ; =146
100773e24:     	b	0x1007734bc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1198>
100773e28:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100773e2c:     	ldr	x2, [x8, #0x1f8]
100773e30:     	mov	w8, #0xa1               ; =161
100773e34:     	ldr	x24, [sp, #0x98]
100773e38:     	str	w8, [x24, #0x28]
100773e3c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100773e40:     	ldr	x8, [x8, #0x1e8]
100773e44:     	ldr	x1, [x8]
100773e48:     	ldr	x23, [sp, #0xe0]
100773e4c:     	mov	x0, x23
100773e50:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100773e54:     	stur	x0, [x29, #-0xc0]
100773e58:     	sub	x1, x29, #0xc0
100773e5c:     	mov	x0, x23
100773e60:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100773e64:     	mov	w1, #0xa1               ; =161
100773e68:     	mov	x22, #0x0               ; =0
100773e6c:     	mov	x25, #0x0               ; =0
100773e70:     	str	xzr, [sp, #0xa8]
100773e74:     	mov	x12, #0x0               ; =0
100773e78:     	mov	x10, #0x0               ; =0
100773e7c:     	ldr	x9, [sp, #0xa0]
100773e80:     	ldp	x20, x27, [sp, #0x80]
100773e84:     	ldr	x21, [sp, #0x78]
100773e88:     	ldr	x19, [sp, #0xd8]
100773e8c:     	b	0x1007732e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfc0>
100773e90:     	ldr	x2, [x22, #0xf90]
100773e94:     	ldp	x0, x1, [sp, #0xe0]
100773e98:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100773e9c:     	cbz	x0, 0x100773f54 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1c30>
100773ea0:     	mov	x21, x0
100773ea4:     	ldr	x0, [sp, #0xe0]
100773ea8:     	mov	x1, x21
100773eac:     	bl	0x10256fa2c <_BUILTIN_LEN>
100773eb0:     	mov	x20, x0
100773eb4:     	ldr	x8, [x21]
100773eb8:     	subs	x8, x8, #0x1
100773ebc:     	str	x8, [x21]
100773ec0:     	b.ne	0x100773ed4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1bb0>
100773ec4:     	ldr	x8, [x21, #0x8]
100773ec8:     	ldr	x8, [x8, #0x30]
100773ecc:     	mov	x0, x21
100773ed0:     	blr	x8
100773ed4:     	cbz	x20, 0x100773f54 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1c30>
100773ed8:     	mov	x0, x20
100773edc:     	mov	w1, #0x2710             ; =10000
100773ee0:     	bl	0x10243a238 <_RICH_COMPARE_GE_CBOOL_LONG_DIGIT>
100773ee4:     	mov	x21, x0
100773ee8:     	ldr	x8, [x20]
100773eec:     	subs	x8, x8, #0x1
100773ef0:     	str	x8, [x20]
100773ef4:     	b.ne	0x100773f08 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1be4>
100773ef8:     	ldr	x8, [x20, #0x8]
100773efc:     	ldr	x8, [x8, #0x30]
100773f00:     	mov	x0, x20
100773f04:     	blr	x8
100773f08:     	cbz	w21, 0x100773fc0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1c9c>
100773f0c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100773f10:     	ldr	x2, [x8, #0x200]
100773f14:     	mov	w8, #0xa3               ; =163
100773f18:     	ldr	x24, [sp, #0x98]
100773f1c:     	str	w8, [x24, #0x28]
100773f20:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100773f24:     	ldr	x8, [x8, #0x1e8]
100773f28:     	ldr	x1, [x8]
100773f2c:     	ldr	x23, [sp, #0xe0]
100773f30:     	mov	x0, x23
100773f34:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100773f38:     	stur	x0, [x29, #-0xc0]
100773f3c:     	sub	x1, x29, #0xc0
100773f40:     	mov	x0, x23
100773f44:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100773f48:     	mov	w1, #0xa3               ; =163
100773f4c:     	b	0x100773e68 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1b44>
100773f50:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100773f54:     	mov	x22, #0x0               ; =0
100773f58:     	mov	x25, #0x0               ; =0
100773f5c:     	str	xzr, [sp, #0xa8]
100773f60:     	mov	x12, #0x0               ; =0
100773f64:     	mov	x10, #0x0               ; =0
100773f68:     	ldr	x23, [sp, #0xe0]
100773f6c:     	ldr	q0, [x23, #0x60]
100773f70:     	stur	q0, [x29, #-0xc0]
100773f74:     	ldr	x8, [x23, #0x70]
100773f78:     	stur	x8, [x29, #-0xb0]
100773f7c:     	stp	xzr, xzr, [x23, #0x68]
100773f80:     	str	xzr, [x23, #0x60]
100773f84:     	mov	w1, #0xa2               ; =162
100773f88:     	b	0x1007732d0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfac>
100773f8c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100773f90:     	ldr	x2, [x8, #0x48]
100773f94:     	sub	x1, x29, #0xc0
100773f98:     	mov	x0, x23
100773f9c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100773fa0:     	mov	x22, #0x0               ; =0
100773fa4:     	mov	x25, #0x0               ; =0
100773fa8:     	str	xzr, [sp, #0xa8]
100773fac:     	mov	x12, #0x0               ; =0
100773fb0:     	mov	x21, #0x0               ; =0
100773fb4:     	mov	x20, #0x0               ; =0
100773fb8:     	mov	x10, #0x0               ; =0
100773fbc:     	b	0x100772ca4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x980>
100773fc0:     	bl	0x1007669bc <_module_var_accessor_backend$services$canvas_mcp_broker$json>
100773fc4:     	cbz	x0, 0x10077463c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2318>
100773fc8:     	mov	x1, x0
100773fcc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100773fd0:     	ldr	x2, [x8, #0xed0]
100773fd4:     	ldr	x0, [sp, #0xe0]
100773fd8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100773fdc:     	cbz	x0, 0x100774208 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1ee4>
100773fe0:     	mov	x21, x0
100773fe4:     	ldr	x19, [sp, #0xe0]
100773fe8:     	mov	x0, x19
100773fec:     	mov	w1, #0x2                ; =2
100773ff0:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100773ff4:     	mov	x20, x0
100773ff8:     	ldr	x9, [sp, #0xc0]
100773ffc:     	ldr	x8, [x9]
100774000:     	add	x8, x8, #0x1
100774004:     	str	x8, [x9]
100774008:     	ldr	x8, [x0, #0x18]
10077400c:     	str	x9, [x8]
100774010:     	ldr	x9, [sp, #0x80]
100774014:     	ldr	x8, [x9]
100774018:     	add	x8, x8, #0x1
10077401c:     	str	x8, [x9]
100774020:     	ldr	x8, [x0, #0x18]
100774024:     	str	x9, [x8, #0x8]
100774028:     	mov	w8, #0xa4               ; =164
10077402c:     	ldr	x9, [sp, #0x98]
100774030:     	str	w8, [x9, #0x28]
100774034:     	stur	x0, [x29, #-0x80]
100774038:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077403c:     	add	x8, x8, #0x208
100774040:     	ldp	x9, x4, [x8]
100774044:     	sub	x2, x29, #0x80
100774048:     	add	x3, x9, #0x18
10077404c:     	mov	x0, x19
100774050:     	mov	x1, x21
100774054:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100774058:     	str	x0, [sp, #0xd0]
10077405c:     	ldr	x8, [x21]
100774060:     	subs	x8, x8, #0x1
100774064:     	str	x8, [x21]
100774068:     	b.eq	0x1007741d0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1eac>
10077406c:     	ldr	x8, [x20]
100774070:     	subs	x8, x8, #0x1
100774074:     	str	x8, [x20]
100774078:     	b.eq	0x1007741f0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1ecc>
10077407c:     	ldr	x8, [sp, #0xd0]
100774080:     	cbz	x8, 0x100774208 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1ee4>
100774084:     	ldr	x2, [x26, #0x158]
100774088:     	ldr	x0, [sp, #0xe0]
10077408c:     	ldr	x1, [sp, #0xa0]
100774090:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
100774094:     	cbz	x0, 0x100774160 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1e3c>
100774098:     	mov	x20, x0
10077409c:     	ldr	x2, [x26, #0x160]
1007740a0:     	ldr	x0, [sp, #0xe0]
1007740a4:     	mov	x1, x20
1007740a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007740ac:     	mov	x21, x0
1007740b0:     	ldr	x8, [x20]
1007740b4:     	subs	x8, x8, #0x1
1007740b8:     	str	x8, [x20]
1007740bc:     	b.ne	0x1007740d0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1dac>
1007740c0:     	ldr	x8, [x20, #0x8]
1007740c4:     	ldr	x8, [x8, #0x30]
1007740c8:     	mov	x0, x20
1007740cc:     	blr	x8
1007740d0:     	cbz	x21, 0x100774160 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1e3c>
1007740d4:     	mov	w8, #0xa5               ; =165
1007740d8:     	ldr	x9, [sp, #0x98]
1007740dc:     	str	w8, [x9, #0x28]
1007740e0:     	ldr	x0, [sp, #0xe0]
1007740e4:     	mov	x1, x21
1007740e8:     	ldr	x2, [sp, #0x78]
1007740ec:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007740f0:     	mov	x19, x0
1007740f4:     	ldr	x8, [x21]
1007740f8:     	subs	x8, x8, #0x1
1007740fc:     	str	x8, [x21]
100774100:     	b.ne	0x100774114 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1df0>
100774104:     	ldr	x8, [x21, #0x8]
100774108:     	ldr	x8, [x8, #0x30]
10077410c:     	mov	x0, x21
100774110:     	blr	x8
100774114:     	cbz	x19, 0x100774160 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1e3c>
100774118:     	mov	x0, x19
10077411c:     	bl	0x100768360 <_CHECK_IF_TRUE>
100774120:     	str	x19, [sp, #0xa8]
100774124:     	cbz	w0, 0x100774240 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1f1c>
100774128:     	cmn	w0, #0x1
10077412c:     	b.ne	0x100774308 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1fe4>
100774130:     	mov	x22, #0x0               ; =0
100774134:     	mov	x25, #0x0               ; =0
100774138:     	mov	x10, #0x0               ; =0
10077413c:     	ldr	x23, [sp, #0xe0]
100774140:     	ldr	q0, [x23, #0x60]
100774144:     	stur	q0, [x29, #-0xc0]
100774148:     	ldr	x8, [x23, #0x70]
10077414c:     	stur	x8, [x29, #-0xb0]
100774150:     	stp	xzr, xzr, [x23, #0x68]
100774154:     	str	xzr, [x23, #0x60]
100774158:     	mov	w1, #0xa6               ; =166
10077415c:     	b	0x100774190 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1e6c>
100774160:     	mov	x22, #0x0               ; =0
100774164:     	mov	x25, #0x0               ; =0
100774168:     	str	xzr, [sp, #0xa8]
10077416c:     	mov	x10, #0x0               ; =0
100774170:     	ldr	x23, [sp, #0xe0]
100774174:     	ldr	q0, [x23, #0x60]
100774178:     	stur	q0, [x29, #-0xc0]
10077417c:     	ldr	x8, [x23, #0x70]
100774180:     	stur	x8, [x29, #-0xb0]
100774184:     	stp	xzr, xzr, [x23, #0x68]
100774188:     	str	xzr, [x23, #0x60]
10077418c:     	mov	w1, #0xa5               ; =165
100774190:     	ldr	x9, [sp, #0xa0]
100774194:     	ldp	x20, x27, [sp, #0x80]
100774198:     	ldr	x21, [sp, #0x78]
10077419c:     	ldr	x12, [sp, #0xd0]
1007741a0:     	b	0x1007732dc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfb8>
1007741a4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007741a8:     	ldr	x2, [x8, #0x1c0]
1007741ac:     	sub	x1, x29, #0xc0
1007741b0:     	mov	x0, x23
1007741b4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007741b8:     	mov	x22, #0x0               ; =0
1007741bc:     	mov	x25, #0x0               ; =0
1007741c0:     	str	xzr, [sp, #0xa8]
1007741c4:     	mov	x12, #0x0               ; =0
1007741c8:     	mov	x21, #0x0               ; =0
1007741cc:     	b	0x100772e1c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xaf8>
1007741d0:     	ldr	x8, [x21, #0x8]
1007741d4:     	ldr	x8, [x8, #0x30]
1007741d8:     	mov	x0, x21
1007741dc:     	blr	x8
1007741e0:     	ldr	x8, [x20]
1007741e4:     	subs	x8, x8, #0x1
1007741e8:     	str	x8, [x20]
1007741ec:     	b.ne	0x10077407c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1d58>
1007741f0:     	ldr	x8, [x20, #0x8]
1007741f4:     	ldr	x8, [x8, #0x30]
1007741f8:     	mov	x0, x20
1007741fc:     	blr	x8
100774200:     	ldr	x8, [sp, #0xd0]
100774204:     	cbnz	x8, 0x100774084 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1d60>
100774208:     	mov	x22, #0x0               ; =0
10077420c:     	mov	x25, #0x0               ; =0
100774210:     	str	xzr, [sp, #0xa8]
100774214:     	mov	x12, #0x0               ; =0
100774218:     	mov	x10, #0x0               ; =0
10077421c:     	ldr	x23, [sp, #0xe0]
100774220:     	ldr	q0, [x23, #0x60]
100774224:     	stur	q0, [x29, #-0xc0]
100774228:     	ldr	x8, [x23, #0x70]
10077422c:     	stur	x8, [x29, #-0xb0]
100774230:     	stp	xzr, xzr, [x23, #0x68]
100774234:     	str	xzr, [x23, #0x60]
100774238:     	mov	w1, #0xa4               ; =164
10077423c:     	b	0x1007732d0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfac>
100774240:     	adrp	x20, 0x102601000 <__MergedGlobals.99+0x290>
100774244:     	ldr	x2, [x20, #0x98]
100774248:     	ldr	x0, [sp, #0xe0]
10077424c:     	ldr	x1, [sp, #0xa0]
100774250:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
100774254:     	mov	x22, x0
100774258:     	cbz	x0, 0x100774394 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2070>
10077425c:     	ldr	x0, [sp, #0xe0]
100774260:     	mov	x1, x22
100774264:     	bl	0x10256fa2c <_BUILTIN_LEN>
100774268:     	mov	x21, x0
10077426c:     	ldr	x8, [x22]
100774270:     	subs	x8, x8, #0x1
100774274:     	str	x8, [x22]
100774278:     	b.ne	0x10077428c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1f68>
10077427c:     	ldr	x8, [x22, #0x8]
100774280:     	ldr	x8, [x8, #0x30]
100774284:     	mov	x0, x22
100774288:     	blr	x8
10077428c:     	cbz	x21, 0x100774390 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x206c>
100774290:     	mov	x0, x21
100774294:     	mov	w1, #0x3e8              ; =1000
100774298:     	bl	0x10243a238 <_RICH_COMPARE_GE_CBOOL_LONG_DIGIT>
10077429c:     	mov	x22, x0
1007742a0:     	ldr	x8, [x21]
1007742a4:     	subs	x8, x8, #0x1
1007742a8:     	str	x8, [x21]
1007742ac:     	b.ne	0x1007742c0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1f9c>
1007742b0:     	ldr	x8, [x21, #0x8]
1007742b4:     	ldr	x8, [x8, #0x30]
1007742b8:     	mov	x0, x21
1007742bc:     	blr	x8
1007742c0:     	cbz	w22, 0x100774468 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2144>
1007742c4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007742c8:     	ldr	x2, [x8, #0x228]
1007742cc:     	mov	w8, #0xab               ; =171
1007742d0:     	ldr	x24, [sp, #0x98]
1007742d4:     	str	w8, [x24, #0x28]
1007742d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007742dc:     	ldr	x8, [x8, #0x1e8]
1007742e0:     	ldr	x1, [x8]
1007742e4:     	ldr	x23, [sp, #0xe0]
1007742e8:     	mov	x0, x23
1007742ec:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007742f0:     	stur	x0, [x29, #-0xc0]
1007742f4:     	sub	x1, x29, #0xc0
1007742f8:     	mov	x0, x23
1007742fc:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100774300:     	mov	w1, #0xab               ; =171
100774304:     	b	0x100774400 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x20dc>
100774308:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077430c:     	ldr	x2, [x8, #0x218]
100774310:     	ldr	x0, [sp, #0xe0]
100774314:     	mov	x1, x19
100774318:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
10077431c:     	cbz	x0, 0x100774360 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x203c>
100774320:     	mov	x21, x0
100774324:     	ldr	x1, [sp, #0xd0]
100774328:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
10077432c:     	mov	x22, x0
100774330:     	ldr	x8, [x21]
100774334:     	subs	x8, x8, #0x1
100774338:     	str	x8, [x21]
10077433c:     	b.ne	0x100774350 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x202c>
100774340:     	ldr	x8, [x21, #0x8]
100774344:     	ldr	x8, [x8, #0x30]
100774348:     	mov	x0, x21
10077434c:     	blr	x8
100774350:     	cmp	w22, #0x1
100774354:     	b.eq	0x1007743c0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x209c>
100774358:     	cmn	w22, #0x1
10077435c:     	b.ne	0x100774420 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x20fc>
100774360:     	mov	x22, #0x0               ; =0
100774364:     	mov	x25, #0x0               ; =0
100774368:     	mov	x10, #0x0               ; =0
10077436c:     	ldr	x23, [sp, #0xe0]
100774370:     	ldr	q0, [x23, #0x60]
100774374:     	stur	q0, [x29, #-0xc0]
100774378:     	ldr	x8, [x23, #0x70]
10077437c:     	stur	x8, [x29, #-0xb0]
100774380:     	stp	xzr, xzr, [x23, #0x68]
100774384:     	str	xzr, [x23, #0x60]
100774388:     	mov	w1, #0xa7               ; =167
10077438c:     	b	0x100774190 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1e6c>
100774390:     	mov	x22, #0x0               ; =0
100774394:     	mov	x25, #0x0               ; =0
100774398:     	mov	x10, #0x0               ; =0
10077439c:     	ldr	x23, [sp, #0xe0]
1007743a0:     	ldr	q0, [x23, #0x60]
1007743a4:     	stur	q0, [x29, #-0xc0]
1007743a8:     	ldr	x8, [x23, #0x70]
1007743ac:     	stur	x8, [x29, #-0xb0]
1007743b0:     	stp	xzr, xzr, [x23, #0x68]
1007743b4:     	str	xzr, [x23, #0x60]
1007743b8:     	mov	w1, #0xaa               ; =170
1007743bc:     	b	0x100774190 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1e6c>
1007743c0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007743c4:     	ldr	x2, [x8, #0x220]
1007743c8:     	mov	w8, #0xa8               ; =168
1007743cc:     	ldr	x24, [sp, #0x98]
1007743d0:     	str	w8, [x24, #0x28]
1007743d4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007743d8:     	ldr	x8, [x8, #0x1e8]
1007743dc:     	ldr	x1, [x8]
1007743e0:     	ldr	x23, [sp, #0xe0]
1007743e4:     	mov	x0, x23
1007743e8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007743ec:     	stur	x0, [x29, #-0xc0]
1007743f0:     	sub	x1, x29, #0xc0
1007743f4:     	mov	x0, x23
1007743f8:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007743fc:     	mov	w1, #0xa8               ; =168
100774400:     	mov	x22, #0x0               ; =0
100774404:     	mov	x25, #0x0               ; =0
100774408:     	mov	x10, #0x0               ; =0
10077440c:     	ldr	x9, [sp, #0xa0]
100774410:     	ldp	x20, x27, [sp, #0x80]
100774414:     	ldr	x21, [sp, #0x78]
100774418:     	ldp	x12, x19, [sp, #0xd0]
10077441c:     	b	0x1007732e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfc0>
100774420:     	mov	w8, #0xa9               ; =169
100774424:     	ldr	x9, [sp, #0x98]
100774428:     	str	w8, [x9, #0x28]
10077442c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100774430:     	ldr	x2, [x8, #0x1d0]
100774434:     	ldp	x0, x1, [sp, #0xe0]
100774438:     	mov	x3, x19
10077443c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100774440:     	cbz	x0, 0x10077460c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x22e8>
100774444:     	mov	x28, x0
100774448:     	mov	x22, #0x0               ; =0
10077444c:     	mov	x25, #0x0               ; =0
100774450:     	str	xzr, [sp, #0xb0]
100774454:     	ldp	x20, x27, [sp, #0x80]
100774458:     	ldr	x21, [sp, #0x78]
10077445c:     	ldp	x19, x23, [sp, #0xd8]
100774460:     	ldr	x24, [sp, #0x98]
100774464:     	b	0x100772e64 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xb40>
100774468:     	ldr	x2, [x20, #0x98]
10077446c:     	ldr	x0, [sp, #0xe0]
100774470:     	ldr	x1, [sp, #0xa0]
100774474:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
100774478:     	mov	x22, x0
10077447c:     	cbz	x0, 0x1007745e0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x22bc>
100774480:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100774484:     	ldr	x2, [x8, #0x110]
100774488:     	ldr	x0, [sp, #0xe0]
10077448c:     	mov	x1, x22
100774490:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100774494:     	mov	x21, x0
100774498:     	ldr	x8, [x22]
10077449c:     	subs	x8, x8, #0x1
1007744a0:     	str	x8, [x22]
1007744a4:     	b.ne	0x1007744b8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2194>
1007744a8:     	ldr	x8, [x22, #0x8]
1007744ac:     	ldr	x8, [x8, #0x30]
1007744b0:     	mov	x0, x22
1007744b4:     	blr	x8
1007744b8:     	cbz	x21, 0x1007745dc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x22b8>
1007744bc:     	mov	w8, #0xac               ; =172
1007744c0:     	ldr	x9, [sp, #0x98]
1007744c4:     	str	w8, [x9, #0x28]
1007744c8:     	ldr	x0, [sp, #0xe0]
1007744cc:     	mov	x1, x21
1007744d0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007744d4:     	mov	x22, x0
1007744d8:     	ldr	x8, [x21]
1007744dc:     	subs	x8, x8, #0x1
1007744e0:     	str	x8, [x21]
1007744e4:     	b.ne	0x1007744f8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x21d4>
1007744e8:     	ldr	x8, [x21, #0x8]
1007744ec:     	ldr	x8, [x8, #0x30]
1007744f0:     	mov	x0, x21
1007744f4:     	blr	x8
1007744f8:     	cbz	x22, 0x1007745e0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x22bc>
1007744fc:     	mov	x0, x22
100774500:     	bl	0x10249b170 <_MAKE_ITERATOR>
100774504:     	mov	x21, x0
100774508:     	ldr	x8, [x22]
10077450c:     	subs	x8, x8, #0x1
100774510:     	str	x8, [x22]
100774514:     	b.ne	0x100774528 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2204>
100774518:     	ldr	x8, [x22, #0x8]
10077451c:     	ldr	x8, [x8, #0x30]
100774520:     	mov	x0, x22
100774524:     	blr	x8
100774528:     	cbz	x21, 0x1007745dc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x22b8>
10077452c:     	mov	x0, x21
100774530:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100774534:     	stur	x0, [x29, #-0x80]
100774538:     	sub	x0, x29, #0x80
10077453c:     	bl	0x1007754e0 <_MAKE_GENERATOR_backend$services$canvas_mcp_broker$$$function__12_call$$$genexpr__1_genexpr>
100774540:     	mov	x22, x0
100774544:     	ldr	x8, [x21]
100774548:     	subs	x8, x8, #0x1
10077454c:     	str	x8, [x21]
100774550:     	b.ne	0x100774564 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2240>
100774554:     	ldr	x8, [x21, #0x8]
100774558:     	ldr	x8, [x8, #0x30]
10077455c:     	mov	x0, x21
100774560:     	blr	x8
100774564:     	ldr	x0, [sp, #0xe0]
100774568:     	mov	x1, x22
10077456c:     	bl	0x10256fca0 <_BUILTIN_SUM1>
100774570:     	mov	x21, x0
100774574:     	ldr	x8, [x22]
100774578:     	subs	x8, x8, #0x1
10077457c:     	str	x8, [x22]
100774580:     	b.ne	0x100774594 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2270>
100774584:     	ldr	x8, [x22, #0x8]
100774588:     	ldr	x8, [x8, #0x30]
10077458c:     	mov	x0, x22
100774590:     	blr	x8
100774594:     	cbz	x21, 0x1007745dc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x22b8>
100774598:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077459c:     	ldr	x1, [x8, #0x230]
1007745a0:     	mov	x0, x21
1007745a4:     	bl	0x102585f18 <_RICH_COMPARE_GE_NBOOL_OBJECT_LONG>
1007745a8:     	mov	x22, x0
1007745ac:     	ldr	x8, [x21]
1007745b0:     	subs	x8, x8, #0x1
1007745b4:     	str	x8, [x21]
1007745b8:     	b.ne	0x1007745cc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x22a8>
1007745bc:     	ldr	x8, [x21, #0x8]
1007745c0:     	ldr	x8, [x8, #0x30]
1007745c4:     	mov	x0, x21
1007745c8:     	blr	x8
1007745cc:     	cmp	w22, #0x1
1007745d0:     	b.eq	0x10077466c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2348>
1007745d4:     	cmn	w22, #0x1
1007745d8:     	b.ne	0x1007746b0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x238c>
1007745dc:     	mov	x22, #0x0               ; =0
1007745e0:     	mov	x25, #0x0               ; =0
1007745e4:     	mov	x10, #0x0               ; =0
1007745e8:     	ldr	x23, [sp, #0xe0]
1007745ec:     	ldr	q0, [x23, #0x60]
1007745f0:     	stur	q0, [x29, #-0xc0]
1007745f4:     	ldr	x8, [x23, #0x70]
1007745f8:     	stur	x8, [x29, #-0xb0]
1007745fc:     	stp	xzr, xzr, [x23, #0x68]
100774600:     	str	xzr, [x23, #0x60]
100774604:     	mov	w1, #0xac               ; =172
100774608:     	b	0x100774190 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1e6c>
10077460c:     	mov	x22, #0x0               ; =0
100774610:     	mov	x25, #0x0               ; =0
100774614:     	mov	x10, #0x0               ; =0
100774618:     	ldr	x23, [sp, #0xe0]
10077461c:     	ldr	q0, [x23, #0x60]
100774620:     	stur	q0, [x29, #-0xc0]
100774624:     	ldr	x8, [x23, #0x70]
100774628:     	stur	x8, [x29, #-0xb0]
10077462c:     	stp	xzr, xzr, [x23, #0x68]
100774630:     	str	xzr, [x23, #0x60]
100774634:     	mov	w1, #0xa9               ; =169
100774638:     	b	0x100774190 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1e6c>
10077463c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100774640:     	ldr	x2, [x8, #0xec8]
100774644:     	sub	x1, x29, #0xc0
100774648:     	ldr	x23, [sp, #0xe0]
10077464c:     	mov	x0, x23
100774650:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100774654:     	mov	x22, #0x0               ; =0
100774658:     	mov	x25, #0x0               ; =0
10077465c:     	str	xzr, [sp, #0xa8]
100774660:     	mov	x12, #0x0               ; =0
100774664:     	mov	x10, #0x0               ; =0
100774668:     	b	0x100774238 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1f14>
10077466c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100774670:     	ldr	x2, [x8, #0x238]
100774674:     	mov	w8, #0xad               ; =173
100774678:     	ldr	x24, [sp, #0x98]
10077467c:     	str	w8, [x24, #0x28]
100774680:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100774684:     	ldr	x8, [x8, #0x1e8]
100774688:     	ldr	x1, [x8]
10077468c:     	ldr	x23, [sp, #0xe0]
100774690:     	mov	x0, x23
100774694:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100774698:     	stur	x0, [x29, #-0xc0]
10077469c:     	sub	x1, x29, #0xc0
1007746a0:     	mov	x0, x23
1007746a4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007746a8:     	mov	w1, #0xad               ; =173
1007746ac:     	b	0x100774400 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x20dc>
1007746b0:     	adrp	x23, 0x102600000 <__MergedGlobals.136+0xa38>
1007746b4:     	ldr	x2, [x23, #0xf98]
1007746b8:     	ldp	x0, x1, [sp, #0xe0]
1007746bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007746c0:     	cbz	x0, 0x100774754 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2430>
1007746c4:     	mov	x21, x0
1007746c8:     	bl	0x100768360 <_CHECK_IF_TRUE>
1007746cc:     	cmn	w0, #0x1
1007746d0:     	b.eq	0x100774784 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2460>
1007746d4:     	mov	x22, x0
1007746d8:     	ldr	x8, [x21]
1007746dc:     	subs	x8, x8, #0x1
1007746e0:     	str	x8, [x21]
1007746e4:     	b.ne	0x1007746f8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x23d4>
1007746e8:     	ldr	x8, [x21, #0x8]
1007746ec:     	ldr	x8, [x8, #0x30]
1007746f0:     	mov	x0, x21
1007746f4:     	blr	x8
1007746f8:     	cbz	w22, 0x1007747e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x24c0>
1007746fc:     	mov	w8, #0xae               ; =174
100774700:     	ldr	x9, [sp, #0x98]
100774704:     	str	w8, [x9, #0x28]
100774708:     	ldr	x2, [x23, #0xf98]
10077470c:     	ldp	x0, x1, [sp, #0xe0]
100774710:     	ldr	x3, [sp, #0x78]
100774714:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100774718:     	cbz	x0, 0x100774754 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2430>
10077471c:     	mov	x21, x0
100774720:     	bl	0x100768360 <_CHECK_IF_TRUE>
100774724:     	mov	x22, x0
100774728:     	ldr	x8, [x21]
10077472c:     	subs	x8, x8, #0x1
100774730:     	str	x8, [x21]
100774734:     	b.ne	0x100774748 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2424>
100774738:     	ldr	x8, [x21, #0x8]
10077473c:     	ldr	x8, [x8, #0x30]
100774740:     	mov	x0, x21
100774744:     	blr	x8
100774748:     	cbz	w22, 0x100774a9c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2778>
10077474c:     	cmn	w22, #0x1
100774750:     	b.ne	0x1007747e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x24c0>
100774754:     	mov	x22, #0x0               ; =0
100774758:     	mov	x25, #0x0               ; =0
10077475c:     	mov	x10, #0x0               ; =0
100774760:     	ldr	x23, [sp, #0xe0]
100774764:     	ldr	q0, [x23, #0x60]
100774768:     	stur	q0, [x29, #-0xc0]
10077476c:     	ldr	x8, [x23, #0x70]
100774770:     	stur	x8, [x29, #-0xb0]
100774774:     	stp	xzr, xzr, [x23, #0x68]
100774778:     	str	xzr, [x23, #0x60]
10077477c:     	mov	w1, #0xae               ; =174
100774780:     	b	0x100774190 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1e6c>
100774784:     	ldr	x9, [sp, #0xe0]
100774788:     	ldr	q0, [x9, #0x60]
10077478c:     	stur	q0, [x29, #-0xc0]
100774790:     	ldr	x8, [x9, #0x70]
100774794:     	stur	x8, [x29, #-0xb0]
100774798:     	stp	xzr, xzr, [x9, #0x68]
10077479c:     	str	xzr, [x9, #0x60]
1007747a0:     	ldr	x8, [x21]
1007747a4:     	subs	x8, x8, #0x1
1007747a8:     	str	x8, [x21]
1007747ac:     	b.ne	0x1007747c0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x249c>
1007747b0:     	ldr	x8, [x21, #0x8]
1007747b4:     	ldr	x8, [x8, #0x30]
1007747b8:     	mov	x0, x21
1007747bc:     	blr	x8
1007747c0:     	mov	x22, #0x0               ; =0
1007747c4:     	mov	x25, #0x0               ; =0
1007747c8:     	mov	x10, #0x0               ; =0
1007747cc:     	mov	w1, #0xae               ; =174
1007747d0:     	ldr	x9, [sp, #0xa0]
1007747d4:     	ldp	x20, x27, [sp, #0x80]
1007747d8:     	ldr	x21, [sp, #0x78]
1007747dc:     	ldr	x12, [sp, #0xd0]
1007747e0:     	b	0x100773204 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xee0>
1007747e4:     	adrp	x23, 0x102601000 <__MergedGlobals.99+0x290>
1007747e8:     	ldr	x21, [x23, #0x248]
1007747ec:     	bl	0x100767b20 <_module_var_accessor_backend$services$canvas_mcp_broker$secrets>
1007747f0:     	cbz	x0, 0x100774f44 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2c20>
1007747f4:     	mov	x1, x0
1007747f8:     	mov	w8, #0xb0               ; =176
1007747fc:     	ldr	x9, [sp, #0x98]
100774800:     	str	w8, [x9, #0x28]
100774804:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100774808:     	add	x8, x8, #0xf78
10077480c:     	ldr	x2, [x8]
100774810:     	ldr	x8, [x8, #0x2d8]
100774814:     	ldr	x3, [x8, #0x18]
100774818:     	ldr	x0, [sp, #0xe0]
10077481c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100774820:     	mov	x22, x0
100774824:     	cbz	x0, 0x100774a70 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x274c>
100774828:     	mov	w0, #0x5                ; =5
10077482c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100774830:     	str	x0, [sp, #0xb0]
100774834:     	mov	x1, x21
100774838:     	mov	x2, x22
10077483c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100774840:     	ldr	x8, [x22]
100774844:     	subs	x8, x8, #0x1
100774848:     	str	x8, [x22]
10077484c:     	b.ne	0x100774860 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x253c>
100774850:     	ldr	x8, [x22, #0x8]
100774854:     	ldr	x8, [x8, #0x30]
100774858:     	mov	x0, x22
10077485c:     	blr	x8
100774860:     	ldr	x1, [x26, #0x168]
100774864:     	ldr	x21, [sp, #0xb0]
100774868:     	mov	x0, x21
10077486c:     	ldr	x2, [sp, #0xc0]
100774870:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100774874:     	adrp	x24, 0x102601000 <__MergedGlobals.99+0x290>
100774878:     	add	x24, x24, #0x120
10077487c:     	ldr	x1, [x24, #0x138]
100774880:     	mov	x0, x21
100774884:     	ldr	x2, [sp, #0x80]
100774888:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10077488c:     	ldr	x1, [x24, #0xf8]
100774890:     	mov	x0, x21
100774894:     	ldr	x2, [sp, #0xd0]
100774898:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10077489c:     	ldr	x1, [x24]
1007748a0:     	ldr	x2, [x24, #0x30]
1007748a4:     	mov	x0, x21
1007748a8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007748ac:     	ldr	x2, [x26, #0x158]
1007748b0:     	ldr	x0, [sp, #0xe0]
1007748b4:     	ldr	x1, [sp, #0xa0]
1007748b8:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
1007748bc:     	mov	x22, x0
1007748c0:     	cbz	x0, 0x100774ae4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x27c0>
1007748c4:     	ldr	x0, [sp, #0xe0]
1007748c8:     	mov	x1, x22
1007748cc:     	ldr	x2, [sp, #0x78]
1007748d0:     	ldr	x3, [sp, #0xb0]
1007748d4:     	bl	0x10076f7dc <_SET_SUBSCRIPT>
1007748d8:     	mov	x21, x0
1007748dc:     	ldr	x8, [x22]
1007748e0:     	subs	x8, x8, #0x1
1007748e4:     	str	x8, [x22]
1007748e8:     	b.ne	0x1007748fc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x25d8>
1007748ec:     	ldr	x8, [x22, #0x8]
1007748f0:     	ldr	x8, [x8, #0x30]
1007748f4:     	mov	x0, x22
1007748f8:     	blr	x8
1007748fc:     	tbz	w21, #0x0, 0x100774ae0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x27bc>
100774900:     	ldr	x2, [x20, #0x98]
100774904:     	ldr	x0, [sp, #0xe0]
100774908:     	ldr	x1, [sp, #0xa0]
10077490c:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
100774910:     	mov	x22, x0
100774914:     	cbz	x0, 0x100774ba4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2880>
100774918:     	ldr	x2, [x23, #0x248]
10077491c:     	ldr	x0, [sp, #0xe0]
100774920:     	ldr	x1, [sp, #0xb0]
100774924:     	bl	0x10256bf8c <_DICT_GET_ITEM_WITH_ERROR>
100774928:     	cbz	x0, 0x100774b0c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x27e8>
10077492c:     	mov	x20, x0
100774930:     	ldr	x0, [sp, #0xe0]
100774934:     	mov	x1, x22
100774938:     	mov	x2, x20
10077493c:     	ldr	x3, [sp, #0xb0]
100774940:     	bl	0x10076f7dc <_SET_SUBSCRIPT>
100774944:     	mov	x21, x0
100774948:     	ldr	x8, [x22]
10077494c:     	subs	x8, x8, #0x1
100774950:     	str	x8, [x22]
100774954:     	b.eq	0x100774b6c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2848>
100774958:     	ldr	x8, [x20]
10077495c:     	subs	x8, x8, #0x1
100774960:     	str	x8, [x20]
100774964:     	b.eq	0x100774b8c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2868>
100774968:     	tbz	w21, #0x0, 0x100774ba0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x287c>
10077496c:     	ldr	x2, [x28, #0xf60]
100774970:     	ldp	x0, x1, [sp, #0xe0]
100774974:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100774978:     	cbz	x0, 0x100774be4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x28c0>
10077497c:     	mov	x20, x0
100774980:     	mov	w8, #0xb3               ; =179
100774984:     	ldr	x9, [sp, #0x98]
100774988:     	str	w8, [x9, #0x28]
10077498c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100774990:     	ldr	x2, [x8, #0xa0]
100774994:     	ldr	x0, [sp, #0xe0]
100774998:     	mov	x1, x20
10077499c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007749a0:     	mov	x22, x0
1007749a4:     	ldr	x8, [x20]
1007749a8:     	subs	x8, x8, #0x1
1007749ac:     	str	x8, [x20]
1007749b0:     	b.ne	0x1007749c4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x26a0>
1007749b4:     	ldr	x8, [x20, #0x8]
1007749b8:     	ldr	x8, [x8, #0x30]
1007749bc:     	mov	x0, x20
1007749c0:     	blr	x8
1007749c4:     	cbz	x22, 0x100774be8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x28c4>
1007749c8:     	ldr	x8, [x22]
1007749cc:     	subs	x8, x8, #0x1
1007749d0:     	str	x8, [x22]
1007749d4:     	b.ne	0x1007749e8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x26c4>
1007749d8:     	ldr	x8, [x22, #0x8]
1007749dc:     	ldr	x8, [x8, #0x30]
1007749e0:     	mov	x0, x22
1007749e4:     	blr	x8
1007749e8:     	bl	0x100765bd4 <_module_var_accessor_backend$services$canvas_mcp_broker$time>
1007749ec:     	cbz	x0, 0x1007752d8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2fb4>
1007749f0:     	mov	x1, x0
1007749f4:     	mov	w8, #0xb4               ; =180
1007749f8:     	ldr	x9, [sp, #0x98]
1007749fc:     	str	w8, [x9, #0x28]
100774a00:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100774a04:     	ldr	x2, [x8, #0xe8]
100774a08:     	ldr	x0, [sp, #0xe0]
100774a0c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100774a10:     	cbz	x0, 0x100774ef4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2bd0>
100774a14:     	mov	x20, x0
100774a18:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100774a1c:     	ldr	x2, [x8, #0xf40]
100774a20:     	ldp	x0, x1, [sp, #0xe0]
100774a24:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100774a28:     	cbz	x0, 0x100774e70 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2b4c>
100774a2c:     	mov	x22, x0
100774a30:     	mov	x0, x20
100774a34:     	mov	x1, x22
100774a38:     	bl	0x1024238a0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_OBJECT>
100774a3c:     	str	x0, [sp, #0x68]
100774a40:     	ldr	x8, [x20]
100774a44:     	subs	x8, x8, #0x1
100774a48:     	str	x8, [x20]
100774a4c:     	b.eq	0x100774ebc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2b98>
100774a50:     	ldr	x8, [x22]
100774a54:     	subs	x8, x8, #0x1
100774a58:     	str	x8, [x22]
100774a5c:     	b.eq	0x100774edc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2bb8>
100774a60:     	ldr	x8, [sp, #0x68]
100774a64:     	cbz	x8, 0x100774ef4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2bd0>
100774a68:     	mov	x22, #0x0               ; =0
100774a6c:     	b	0x100774c20 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x28fc>
100774a70:     	mov	x25, #0x0               ; =0
100774a74:     	mov	x10, #0x0               ; =0
100774a78:     	ldr	x23, [sp, #0xe0]
100774a7c:     	ldr	q0, [x23, #0x60]
100774a80:     	stur	q0, [x29, #-0xc0]
100774a84:     	ldr	x8, [x23, #0x70]
100774a88:     	stur	x8, [x29, #-0xb0]
100774a8c:     	stp	xzr, xzr, [x23, #0x68]
100774a90:     	str	xzr, [x23, #0x60]
100774a94:     	mov	w1, #0xb0               ; =176
100774a98:     	b	0x100774190 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x1e6c>
100774a9c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100774aa0:     	ldr	x2, [x8, #0x240]
100774aa4:     	mov	w8, #0xaf               ; =175
100774aa8:     	ldr	x24, [sp, #0x98]
100774aac:     	str	w8, [x24, #0x28]
100774ab0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100774ab4:     	ldr	x8, [x8, #0x1e8]
100774ab8:     	ldr	x1, [x8]
100774abc:     	ldr	x23, [sp, #0xe0]
100774ac0:     	mov	x0, x23
100774ac4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100774ac8:     	stur	x0, [x29, #-0xc0]
100774acc:     	sub	x1, x29, #0xc0
100774ad0:     	mov	x0, x23
100774ad4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100774ad8:     	mov	w1, #0xaf               ; =175
100774adc:     	b	0x100774400 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x20dc>
100774ae0:     	mov	x22, #0x0               ; =0
100774ae4:     	mov	x25, #0x0               ; =0
100774ae8:     	ldr	x23, [sp, #0xe0]
100774aec:     	ldr	q0, [x23, #0x60]
100774af0:     	stur	q0, [x29, #-0xc0]
100774af4:     	ldr	x8, [x23, #0x70]
100774af8:     	stur	x8, [x29, #-0xb0]
100774afc:     	stp	xzr, xzr, [x23, #0x68]
100774b00:     	str	xzr, [x23, #0x60]
100774b04:     	mov	w1, #0xb1               ; =177
100774b08:     	b	0x100774bc8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x28a4>
100774b0c:     	ldr	x9, [sp, #0xe0]
100774b10:     	ldr	q0, [x9, #0x60]
100774b14:     	stur	q0, [x29, #-0xc0]
100774b18:     	ldr	x8, [x9, #0x70]
100774b1c:     	stur	x8, [x29, #-0xb0]
100774b20:     	stp	xzr, xzr, [x9, #0x68]
100774b24:     	str	xzr, [x9, #0x60]
100774b28:     	ldr	x8, [x22]
100774b2c:     	subs	x8, x8, #0x1
100774b30:     	str	x8, [x22]
100774b34:     	b.ne	0x100774b48 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2824>
100774b38:     	ldr	x8, [x22, #0x8]
100774b3c:     	ldr	x8, [x8, #0x30]
100774b40:     	mov	x0, x22
100774b44:     	blr	x8
100774b48:     	mov	x22, #0x0               ; =0
100774b4c:     	mov	x25, #0x0               ; =0
100774b50:     	mov	w1, #0xb2               ; =178
100774b54:     	ldr	x9, [sp, #0xa0]
100774b58:     	ldp	x20, x27, [sp, #0x80]
100774b5c:     	ldr	x21, [sp, #0x78]
100774b60:     	ldp	x12, x19, [sp, #0xd0]
100774b64:     	ldr	x23, [sp, #0xe0]
100774b68:     	b	0x100774bd8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x28b4>
100774b6c:     	ldr	x8, [x22, #0x8]
100774b70:     	ldr	x8, [x8, #0x30]
100774b74:     	mov	x0, x22
100774b78:     	blr	x8
100774b7c:     	ldr	x8, [x20]
100774b80:     	subs	x8, x8, #0x1
100774b84:     	str	x8, [x20]
100774b88:     	b.ne	0x100774968 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2644>
100774b8c:     	ldr	x8, [x20, #0x8]
100774b90:     	ldr	x8, [x8, #0x30]
100774b94:     	mov	x0, x20
100774b98:     	blr	x8
100774b9c:     	tbnz	w21, #0x0, 0x10077496c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2648>
100774ba0:     	mov	x22, #0x0               ; =0
100774ba4:     	mov	x25, #0x0               ; =0
100774ba8:     	ldr	x23, [sp, #0xe0]
100774bac:     	ldr	q0, [x23, #0x60]
100774bb0:     	stur	q0, [x29, #-0xc0]
100774bb4:     	ldr	x8, [x23, #0x70]
100774bb8:     	stur	x8, [x29, #-0xb0]
100774bbc:     	stp	xzr, xzr, [x23, #0x68]
100774bc0:     	str	xzr, [x23, #0x60]
100774bc4:     	mov	w1, #0xb2               ; =178
100774bc8:     	ldr	x9, [sp, #0xa0]
100774bcc:     	ldp	x20, x27, [sp, #0x80]
100774bd0:     	ldr	x21, [sp, #0x78]
100774bd4:     	ldp	x12, x19, [sp, #0xd0]
100774bd8:     	ldr	x24, [sp, #0x98]
100774bdc:     	ldr	x10, [sp, #0xb0]
100774be0:     	b	0x1007732e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfc0>
100774be4:     	mov	x22, #0x0               ; =0
100774be8:     	mov	x25, #0x0               ; =0
100774bec:     	ldr	x23, [sp, #0xe0]
100774bf0:     	ldr	q0, [x23, #0x60]
100774bf4:     	stur	q0, [x29, #-0xc0]
100774bf8:     	ldr	x8, [x23, #0x70]
100774bfc:     	stur	x8, [x29, #-0xb0]
100774c00:     	stp	xzr, xzr, [x23, #0x68]
100774c04:     	str	xzr, [x23, #0x60]
100774c08:     	mov	w1, #0xb3               ; =179
100774c0c:     	b	0x100774bc8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x28a4>
100774c10:     	ldr	x0, [sp, #0xe0]
100774c14:     	bl	0x10076c2a0 <_CONSIDER_THREADING>
100774c18:     	ldr	x22, [sp, #0x70]
100774c1c:     	tbz	w0, #0x0, 0x10077511c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2df8>
100774c20:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100774c24:     	ldr	x2, [x8, #0x120]
100774c28:     	ldr	x0, [sp, #0xe0]
100774c2c:     	ldr	x1, [sp, #0xb0]
100774c30:     	bl	0x10256bf8c <_DICT_GET_ITEM_WITH_ERROR>
100774c34:     	cbz	x0, 0x100774f20 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2bfc>
100774c38:     	mov	x21, x0
100774c3c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100774c40:     	ldr	x1, [x8, #0x170]
100774c44:     	bl	0x10243c8a8 <_RICH_COMPARE_NE_OBJECT_OBJECT_UNICODE>
100774c48:     	mov	x20, x0
100774c4c:     	ldr	x8, [x21]
100774c50:     	subs	x8, x8, #0x1
100774c54:     	str	x8, [x21]
100774c58:     	b.ne	0x100774c6c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2948>
100774c5c:     	ldr	x8, [x21, #0x8]
100774c60:     	ldr	x8, [x8, #0x30]
100774c64:     	mov	x0, x21
100774c68:     	blr	x8
100774c6c:     	cbz	x20, 0x100774f20 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2bfc>
100774c70:     	mov	x0, x20
100774c74:     	bl	0x100768360 <_CHECK_IF_TRUE>
100774c78:     	cmp	w0, #0x1
100774c7c:     	b.eq	0x100774c8c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2968>
100774c80:     	cmn	w0, #0x1
100774c84:     	b.ne	0x100774d04 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x29e0>
100774c88:     	b	0x100775200 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2edc>
100774c8c:     	ldr	x8, [x20]
100774c90:     	subs	x8, x8, #0x1
100774c94:     	str	x8, [x20]
100774c98:     	b.ne	0x100774cac <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2988>
100774c9c:     	ldr	x8, [x20, #0x8]
100774ca0:     	ldr	x8, [x8, #0x30]
100774ca4:     	mov	x0, x20
100774ca8:     	blr	x8
100774cac:     	ldr	x8, [sp, #0xe8]
100774cb0:     	cbz	x8, 0x100775258 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2f34>
100774cb4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100774cb8:     	ldr	x2, [x8, #0xf68]
100774cbc:     	ldp	x0, x1, [sp, #0xe0]
100774cc0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100774cc4:     	cbz	x0, 0x100774f20 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2bfc>
100774cc8:     	ldr	x8, [sp, #0xa0]
100774ccc:     	cmp	x0, x8
100774cd0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100774cd4:     	ldr	x8, [x8, #0x3a0]
100774cd8:     	csel	x20, x8, x25, eq
100774cdc:     	ldr	x8, [x0]
100774ce0:     	subs	x8, x8, #0x1
100774ce4:     	str	x8, [x0]
100774ce8:     	b.ne	0x100774cf8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x29d4>
100774cec:     	ldr	x8, [x0, #0x8]
100774cf0:     	ldr	x8, [x8, #0x30]
100774cf4:     	blr	x8
100774cf8:     	ldr	x8, [x20]
100774cfc:     	add	x8, x8, #0x1
100774d00:     	str	x8, [x20]
100774d04:     	mov	x0, x20
100774d08:     	bl	0x100768360 <_CHECK_IF_TRUE>
100774d0c:     	mov	x21, x0
100774d10:     	ldr	x8, [x20]
100774d14:     	subs	x8, x8, #0x1
100774d18:     	str	x8, [x20]
100774d1c:     	b.ne	0x100774d30 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2a0c>
100774d20:     	ldr	x8, [x20, #0x8]
100774d24:     	ldr	x8, [x8, #0x30]
100774d28:     	mov	x0, x20
100774d2c:     	blr	x8
100774d30:     	cbz	w21, 0x100774fb4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2c90>
100774d34:     	cmn	w21, #0x1
100774d38:     	b.eq	0x100774f20 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2bfc>
100774d3c:     	bl	0x100765bd4 <_module_var_accessor_backend$services$canvas_mcp_broker$time>
100774d40:     	cbz	x0, 0x1007752fc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2fd8>
100774d44:     	mov	x1, x0
100774d48:     	ldr	x8, [sp, #0x98]
100774d4c:     	mov	w9, #0xb6               ; =182
100774d50:     	str	w9, [x8, #0x28]
100774d54:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100774d58:     	ldr	x2, [x8, #0xe8]
100774d5c:     	ldr	x0, [sp, #0xe0]
100774d60:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100774d64:     	cbz	x0, 0x100774f6c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2c48>
100774d68:     	mov	x20, x0
100774d6c:     	ldr	x0, [sp, #0x68]
100774d70:     	mov	x1, x20
100774d74:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
100774d78:     	str	x0, [sp, #0x70]
100774d7c:     	ldr	x8, [x20]
100774d80:     	subs	x8, x8, #0x1
100774d84:     	str	x8, [x20]
100774d88:     	b.ne	0x100774d9c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2a78>
100774d8c:     	ldr	x8, [x20, #0x8]
100774d90:     	ldr	x8, [x8, #0x30]
100774d94:     	mov	x0, x20
100774d98:     	blr	x8
100774d9c:     	ldr	x8, [sp, #0x70]
100774da0:     	cbz	x8, 0x100774f6c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2c48>
100774da4:     	cbz	x22, 0x100774dc8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2aa4>
100774da8:     	ldr	x8, [x22]
100774dac:     	subs	x8, x8, #0x1
100774db0:     	str	x8, [x22]
100774db4:     	b.ne	0x100774dc8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2aa4>
100774db8:     	ldr	x8, [x22, #0x8]
100774dbc:     	ldr	x8, [x8, #0x30]
100774dc0:     	mov	x0, x22
100774dc4:     	blr	x8
100774dc8:     	ldr	x1, [x26, #0x10]
100774dcc:     	ldr	x0, [sp, #0x70]
100774dd0:     	bl	0x1025817cc <_RICH_COMPARE_LE_NBOOL_OBJECT_LONG>
100774dd4:     	cmp	w0, #0x1
100774dd8:     	b.eq	0x100774fb0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2c8c>
100774ddc:     	cmn	w0, #0x1
100774de0:     	b.eq	0x1007750f4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2dd0>
100774de4:     	ldr	x8, [sp, #0xe8]
100774de8:     	cbz	x8, 0x100775144 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2e20>
100774dec:     	ldr	x2, [x28, #0xf60]
100774df0:     	ldp	x0, x1, [sp, #0xe0]
100774df4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100774df8:     	cbz	x0, 0x100774f90 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2c6c>
100774dfc:     	mov	x20, x0
100774e00:     	ldr	x8, [sp, #0x98]
100774e04:     	mov	w9, #0xb9               ; =185
100774e08:     	str	w9, [x8, #0x28]
100774e0c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100774e10:     	ldr	x2, [x8, #0x148]
100774e14:     	ldr	x0, [sp, #0xe0]
100774e18:     	mov	x1, x20
100774e1c:     	ldr	x3, [sp, #0x70]
100774e20:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100774e24:     	mov	x22, x0
100774e28:     	ldr	x8, [x20]
100774e2c:     	subs	x8, x8, #0x1
100774e30:     	str	x8, [x20]
100774e34:     	b.ne	0x100774e48 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2b24>
100774e38:     	ldr	x8, [x20, #0x8]
100774e3c:     	ldr	x8, [x8, #0x30]
100774e40:     	mov	x0, x20
100774e44:     	blr	x8
100774e48:     	cbz	x22, 0x100774f90 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2c6c>
100774e4c:     	ldr	x8, [x22]
100774e50:     	subs	x8, x8, #0x1
100774e54:     	str	x8, [x22]
100774e58:     	b.ne	0x100774c10 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x28ec>
100774e5c:     	ldr	x8, [x22, #0x8]
100774e60:     	ldr	x8, [x8, #0x30]
100774e64:     	mov	x0, x22
100774e68:     	blr	x8
100774e6c:     	b	0x100774c10 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x28ec>
100774e70:     	ldr	x9, [sp, #0xe0]
100774e74:     	ldr	q0, [x9, #0x60]
100774e78:     	stur	q0, [x29, #-0xc0]
100774e7c:     	ldr	x8, [x9, #0x70]
100774e80:     	stur	x8, [x29, #-0xb0]
100774e84:     	stp	xzr, xzr, [x9, #0x68]
100774e88:     	str	xzr, [x9, #0x60]
100774e8c:     	ldr	x8, [x20]
100774e90:     	subs	x8, x8, #0x1
100774e94:     	str	x8, [x20]
100774e98:     	b.ne	0x100774eac <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2b88>
100774e9c:     	ldr	x8, [x20, #0x8]
100774ea0:     	ldr	x8, [x8, #0x30]
100774ea4:     	mov	x0, x20
100774ea8:     	blr	x8
100774eac:     	mov	x22, #0x0               ; =0
100774eb0:     	mov	x25, #0x0               ; =0
100774eb4:     	mov	w1, #0xb4               ; =180
100774eb8:     	b	0x100774b54 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2830>
100774ebc:     	ldr	x8, [x20, #0x8]
100774ec0:     	ldr	x8, [x8, #0x30]
100774ec4:     	mov	x0, x20
100774ec8:     	blr	x8
100774ecc:     	ldr	x8, [x22]
100774ed0:     	subs	x8, x8, #0x1
100774ed4:     	str	x8, [x22]
100774ed8:     	b.ne	0x100774a60 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x273c>
100774edc:     	ldr	x8, [x22, #0x8]
100774ee0:     	ldr	x8, [x8, #0x30]
100774ee4:     	mov	x0, x22
100774ee8:     	blr	x8
100774eec:     	ldr	x8, [sp, #0x68]
100774ef0:     	cbnz	x8, 0x100774a68 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2744>
100774ef4:     	mov	x22, #0x0               ; =0
100774ef8:     	mov	x25, #0x0               ; =0
100774efc:     	ldr	x23, [sp, #0xe0]
100774f00:     	ldr	q0, [x23, #0x60]
100774f04:     	stur	q0, [x29, #-0xc0]
100774f08:     	ldr	x8, [x23, #0x70]
100774f0c:     	stur	x8, [x29, #-0xb0]
100774f10:     	stp	xzr, xzr, [x23, #0x68]
100774f14:     	str	xzr, [x23, #0x60]
100774f18:     	mov	w1, #0xb4               ; =180
100774f1c:     	b	0x100774bc8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x28a4>
100774f20:     	ldr	x23, [sp, #0xe0]
100774f24:     	ldr	q0, [x23, #0x60]
100774f28:     	stur	q0, [x29, #-0xc0]
100774f2c:     	ldr	x8, [x23, #0x70]
100774f30:     	stur	x8, [x29, #-0xb0]
100774f34:     	stp	xzr, xzr, [x23, #0x68]
100774f38:     	str	xzr, [x23, #0x60]
100774f3c:     	mov	w1, #0xb5               ; =181
100774f40:     	b	0x10077539c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x3078>
100774f44:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100774f48:     	ldr	x2, [x8, #0xf70]
100774f4c:     	sub	x1, x29, #0xc0
100774f50:     	ldr	x23, [sp, #0xe0]
100774f54:     	mov	x0, x23
100774f58:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100774f5c:     	mov	x22, #0x0               ; =0
100774f60:     	mov	x25, #0x0               ; =0
100774f64:     	mov	x10, #0x0               ; =0
100774f68:     	b	0x100774a94 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2770>
100774f6c:     	ldr	x23, [sp, #0xe0]
100774f70:     	ldr	q0, [x23, #0x60]
100774f74:     	stur	q0, [x29, #-0xc0]
100774f78:     	ldr	x8, [x23, #0x70]
100774f7c:     	stur	x8, [x29, #-0xb0]
100774f80:     	stp	xzr, xzr, [x23, #0x68]
100774f84:     	str	xzr, [x23, #0x60]
100774f88:     	mov	w1, #0xb6               ; =182
100774f8c:     	b	0x10077539c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x3078>
100774f90:     	ldr	x23, [sp, #0xe0]
100774f94:     	ldr	q0, [x23, #0x60]
100774f98:     	stur	q0, [x29, #-0xc0]
100774f9c:     	ldr	x8, [x23, #0x70]
100774fa0:     	stur	x8, [x29, #-0xb0]
100774fa4:     	stp	xzr, xzr, [x23, #0x68]
100774fa8:     	str	xzr, [x23, #0x60]
100774fac:     	b	0x100775198 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2e74>
100774fb0:     	ldr	x22, [sp, #0x70]
100774fb4:     	ldr	x8, [sp, #0xe8]
100774fb8:     	cbz	x8, 0x1007751a4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2e80>
100774fbc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100774fc0:     	ldr	x2, [x8, #0xf68]
100774fc4:     	ldp	x0, x1, [sp, #0xe0]
100774fc8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100774fcc:     	cbz	x0, 0x1007752b4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2f90>
100774fd0:     	mov	x26, x0
100774fd4:     	ldr	x8, [x0]
100774fd8:     	subs	x8, x8, #0x1
100774fdc:     	str	x8, [x0]
100774fe0:     	b.ne	0x100774ff4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2cd0>
100774fe4:     	ldr	x8, [x26, #0x8]
100774fe8:     	ldr	x8, [x8, #0x30]
100774fec:     	mov	x0, x26
100774ff0:     	blr	x8
100774ff4:     	ldr	x8, [sp, #0xa0]
100774ff8:     	cmp	x26, x8
100774ffc:     	b.eq	0x10077531c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2ff8>
100775000:     	bl	0x1007753bc <_module_var_accessor_backend$services$canvas_mcp_broker$tool_result>
100775004:     	cbz	x0, 0x10077535c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x3038>
100775008:     	mov	x20, x0
10077500c:     	ldr	x23, [x23, #0x248]
100775010:     	ldr	x0, [sp, #0xe0]
100775014:     	ldr	x1, [sp, #0xb0]
100775018:     	mov	x2, x23
10077501c:     	bl	0x10256bf8c <_DICT_GET_ITEM_WITH_ERROR>
100775020:     	cbz	x0, 0x1007750d0 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2dac>
100775024:     	mov	x28, x0
100775028:     	mov	w0, #0x3                ; =3
10077502c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100775030:     	mov	x21, x0
100775034:     	mov	x1, x23
100775038:     	mov	x2, x28
10077503c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100775040:     	ldr	x8, [x28]
100775044:     	subs	x8, x8, #0x1
100775048:     	str	x8, [x28]
10077504c:     	b.ne	0x100775060 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2d3c>
100775050:     	ldr	x8, [x28, #0x8]
100775054:     	ldr	x8, [x8, #0x30]
100775058:     	mov	x0, x28
10077505c:     	blr	x8
100775060:     	ldr	x1, [x24]
100775064:     	ldr	x2, [x24, #0x140]
100775068:     	mov	x0, x21
10077506c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100775070:     	ldp	x1, x2, [x24, #0x148]
100775074:     	mov	x0, x21
100775078:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10077507c:     	mov	w8, #0xbb               ; =187
100775080:     	ldr	x9, [sp, #0x98]
100775084:     	str	w8, [x9, #0x28]
100775088:     	stur	x21, [x29, #-0x80]
10077508c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100775090:     	ldr	x8, [x8, #0x3a0]
100775094:     	stur	x8, [x29, #-0x78]
100775098:     	sub	x2, x29, #0x80
10077509c:     	ldr	x0, [sp, #0xe0]
1007750a0:     	mov	x1, x20
1007750a4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007750a8:     	mov	x28, x0
1007750ac:     	ldr	x8, [x21]
1007750b0:     	subs	x8, x8, #0x1
1007750b4:     	str	x8, [x21]
1007750b8:     	b.ne	0x1007750cc <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2da8>
1007750bc:     	ldr	x8, [x21, #0x8]
1007750c0:     	ldr	x8, [x8, #0x30]
1007750c4:     	mov	x0, x21
1007750c8:     	blr	x8
1007750cc:     	cbnz	x28, 0x100775344 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x3020>
1007750d0:     	ldr	x23, [sp, #0xe0]
1007750d4:     	ldr	q0, [x23, #0x60]
1007750d8:     	stur	q0, [x29, #-0xc0]
1007750dc:     	ldr	x8, [x23, #0x70]
1007750e0:     	stur	x8, [x29, #-0xb0]
1007750e4:     	stp	xzr, xzr, [x23, #0x68]
1007750e8:     	str	xzr, [x23, #0x60]
1007750ec:     	mov	w1, #0xbb               ; =187
1007750f0:     	b	0x10077539c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x3078>
1007750f4:     	ldr	x23, [sp, #0xe0]
1007750f8:     	ldr	q0, [x23, #0x60]
1007750fc:     	stur	q0, [x29, #-0xc0]
100775100:     	ldr	x8, [x23, #0x70]
100775104:     	stur	x8, [x29, #-0xb0]
100775108:     	stp	xzr, xzr, [x23, #0x68]
10077510c:     	str	xzr, [x23, #0x60]
100775110:     	mov	w1, #0xb7               ; =183
100775114:     	ldr	x22, [sp, #0x70]
100775118:     	b	0x10077539c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x3078>
10077511c:     	ldr	x23, [sp, #0xe0]
100775120:     	ldr	q0, [x23, #0x60]
100775124:     	stur	q0, [x29, #-0xc0]
100775128:     	ldr	x8, [x23, #0x70]
10077512c:     	stur	x8, [x29, #-0xb0]
100775130:     	stp	xzr, xzr, [x23, #0x68]
100775134:     	str	xzr, [x23, #0x60]
100775138:     	mov	w1, #0xb5               ; =181
10077513c:     	ldr	x22, [sp, #0x70]
100775140:     	b	0x10077539c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x3078>
100775144:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100775148:     	ldr	x2, [x8, #0xb0]
10077514c:     	sub	x1, x29, #0xc0
100775150:     	ldr	x0, [sp, #0xe0]
100775154:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100775158:     	ldur	x8, [x29, #-0xc0]
10077515c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100775160:     	ldr	x9, [x9, #0x388]
100775164:     	cmp	x8, x9
100775168:     	b.eq	0x100775188 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2e64>
10077516c:     	cbz	x8, 0x100775188 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2e64>
100775170:     	sub	x8, x29, #0xc0
100775174:     	sub	x1, x29, #0xc0
100775178:     	orr	x2, x8, #0x8
10077517c:     	add	x3, x8, #0x10
100775180:     	ldr	x0, [sp, #0xe0]
100775184:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100775188:     	ldur	x1, [x29, #-0xb8]
10077518c:     	ldr	x23, [sp, #0xe0]
100775190:     	ldr	x0, [x23, #0x140]
100775194:     	bl	0x10076c0ac <_CHAIN_EXCEPTION>
100775198:     	mov	w1, #0xb9               ; =185
10077519c:     	ldr	x22, [sp, #0x70]
1007751a0:     	b	0x10077539c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x3078>
1007751a4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007751a8:     	ldr	x2, [x8, #0xb0]
1007751ac:     	sub	x1, x29, #0xc0
1007751b0:     	ldr	x0, [sp, #0xe0]
1007751b4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007751b8:     	ldur	x8, [x29, #-0xc0]
1007751bc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007751c0:     	ldr	x9, [x9, #0x388]
1007751c4:     	cmp	x8, x9
1007751c8:     	b.eq	0x1007751e8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2ec4>
1007751cc:     	cbz	x8, 0x1007751e8 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2ec4>
1007751d0:     	sub	x8, x29, #0xc0
1007751d4:     	sub	x1, x29, #0xc0
1007751d8:     	orr	x2, x8, #0x8
1007751dc:     	add	x3, x8, #0x10
1007751e0:     	ldr	x0, [sp, #0xe0]
1007751e4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007751e8:     	ldur	x1, [x29, #-0xb8]
1007751ec:     	ldr	x23, [sp, #0xe0]
1007751f0:     	ldr	x0, [x23, #0x140]
1007751f4:     	bl	0x10076c0ac <_CHAIN_EXCEPTION>
1007751f8:     	mov	w1, #0xba               ; =186
1007751fc:     	b	0x10077539c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x3078>
100775200:     	ldr	x9, [sp, #0xe0]
100775204:     	ldr	q0, [x9, #0x60]
100775208:     	stur	q0, [x29, #-0xc0]
10077520c:     	ldr	x8, [x9, #0x70]
100775210:     	stur	x8, [x29, #-0xb0]
100775214:     	stp	xzr, xzr, [x9, #0x68]
100775218:     	str	xzr, [x9, #0x60]
10077521c:     	ldr	x8, [x20]
100775220:     	subs	x8, x8, #0x1
100775224:     	str	x8, [x20]
100775228:     	b.ne	0x10077523c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2f18>
10077522c:     	ldr	x8, [x20, #0x8]
100775230:     	ldr	x8, [x8, #0x30]
100775234:     	mov	x0, x20
100775238:     	blr	x8
10077523c:     	mov	w1, #0xb5               ; =181
100775240:     	ldr	x9, [sp, #0xa0]
100775244:     	ldp	x20, x27, [sp, #0x80]
100775248:     	ldr	x21, [sp, #0x78]
10077524c:     	ldp	x12, x19, [sp, #0xd0]
100775250:     	ldr	x23, [sp, #0xe0]
100775254:     	b	0x1007753ac <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x3088>
100775258:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077525c:     	ldr	x2, [x8, #0xb0]
100775260:     	sub	x1, x29, #0xc0
100775264:     	ldr	x0, [sp, #0xe0]
100775268:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10077526c:     	ldur	x8, [x29, #-0xc0]
100775270:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100775274:     	ldr	x9, [x9, #0x388]
100775278:     	cmp	x8, x9
10077527c:     	b.eq	0x10077529c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2f78>
100775280:     	cbz	x8, 0x10077529c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2f78>
100775284:     	sub	x8, x29, #0xc0
100775288:     	sub	x1, x29, #0xc0
10077528c:     	orr	x2, x8, #0x8
100775290:     	add	x3, x8, #0x10
100775294:     	ldr	x0, [sp, #0xe0]
100775298:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10077529c:     	ldur	x1, [x29, #-0xb8]
1007752a0:     	ldr	x23, [sp, #0xe0]
1007752a4:     	ldr	x0, [x23, #0x140]
1007752a8:     	bl	0x10076c0ac <_CHAIN_EXCEPTION>
1007752ac:     	mov	w1, #0xb5               ; =181
1007752b0:     	b	0x10077539c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x3078>
1007752b4:     	ldr	x23, [sp, #0xe0]
1007752b8:     	ldr	q0, [x23, #0x60]
1007752bc:     	stur	q0, [x29, #-0xc0]
1007752c0:     	ldr	x8, [x23, #0x70]
1007752c4:     	stur	x8, [x29, #-0xb0]
1007752c8:     	stp	xzr, xzr, [x23, #0x68]
1007752cc:     	str	xzr, [x23, #0x60]
1007752d0:     	mov	w1, #0xba               ; =186
1007752d4:     	b	0x10077539c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x3078>
1007752d8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007752dc:     	ldr	x2, [x8, #0xe0]
1007752e0:     	sub	x1, x29, #0xc0
1007752e4:     	ldr	x23, [sp, #0xe0]
1007752e8:     	mov	x0, x23
1007752ec:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007752f0:     	mov	x22, #0x0               ; =0
1007752f4:     	mov	x25, #0x0               ; =0
1007752f8:     	b	0x100774f18 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x2bf4>
1007752fc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100775300:     	ldr	x2, [x8, #0xe0]
100775304:     	sub	x1, x29, #0xc0
100775308:     	ldr	x23, [sp, #0xe0]
10077530c:     	mov	x0, x23
100775310:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100775314:     	mov	w1, #0xb6               ; =182
100775318:     	b	0x10077539c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x3078>
10077531c:     	mov	w8, #0xbc               ; =188
100775320:     	ldr	x9, [sp, #0x98]
100775324:     	str	w8, [x9, #0x28]
100775328:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077532c:     	ldr	x2, [x8, #0x1d0]
100775330:     	ldp	x0, x1, [sp, #0xe0]
100775334:     	ldr	x3, [sp, #0xb0]
100775338:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10077533c:     	cbz	x0, 0x10077537c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x3058>
100775340:     	mov	x28, x0
100775344:     	ldp	x20, x27, [sp, #0x80]
100775348:     	ldr	x21, [sp, #0x78]
10077534c:     	ldp	x19, x23, [sp, #0xd8]
100775350:     	ldr	x24, [sp, #0x98]
100775354:     	ldr	x25, [sp, #0x68]
100775358:     	b	0x100772e64 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xb40>
10077535c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100775360:     	ldr	x2, [x8, #0x1c0]
100775364:     	sub	x1, x29, #0xc0
100775368:     	ldr	x23, [sp, #0xe0]
10077536c:     	mov	x0, x23
100775370:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100775374:     	mov	w1, #0xbb               ; =187
100775378:     	b	0x10077539c <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0x3078>
10077537c:     	ldr	x23, [sp, #0xe0]
100775380:     	ldr	q0, [x23, #0x60]
100775384:     	stur	q0, [x29, #-0xc0]
100775388:     	ldr	x8, [x23, #0x70]
10077538c:     	stur	x8, [x29, #-0xb0]
100775390:     	stp	xzr, xzr, [x23, #0x68]
100775394:     	str	xzr, [x23, #0x60]
100775398:     	mov	w1, #0xbc               ; =188
10077539c:     	ldr	x9, [sp, #0xa0]
1007753a0:     	ldp	x20, x27, [sp, #0x80]
1007753a4:     	ldr	x21, [sp, #0x78]
1007753a8:     	ldp	x12, x19, [sp, #0xd0]
1007753ac:     	ldr	x24, [sp, #0x98]
1007753b0:     	ldr	x10, [sp, #0xb0]
1007753b4:     	ldr	x25, [sp, #0x68]
1007753b8:     	b	0x1007732e4 <_impl_backend$services$canvas_mcp_broker$$$function__12_call+0xfc0>

0000000100775bc4 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt>:
100775bc4:     	sub	sp, sp, #0xb0
100775bc8:     	stp	x28, x27, [sp, #0x50]
100775bcc:     	stp	x26, x25, [sp, #0x60]
100775bd0:     	stp	x24, x23, [sp, #0x70]
100775bd4:     	stp	x22, x21, [sp, #0x80]
100775bd8:     	stp	x20, x19, [sp, #0x90]
100775bdc:     	stp	x29, x30, [sp, #0xa0]
100775be0:     	add	x29, sp, #0xa0
100775be4:     	mov	x20, x0
100775be8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100775bec:     	ldr	x8, [x8, #0x10]
100775bf0:     	ldr	x8, [x8]
100775bf4:     	str	x8, [sp, #0x48]
100775bf8:     	ldr	x19, [x2]
100775bfc:     	stp	xzr, xzr, [sp, #0x10]
100775c00:     	str	xzr, [sp, #0x20]
100775c04:     	adrp	x27, 0x102600000 <__MergedGlobals.136+0xa38>
100775c08:     	ldr	x22, [x27, #0xec0]
100775c0c:     	cbz	x22, 0x100775c4c <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x88>
100775c10:     	ldr	x8, [x22]
100775c14:     	cmp	x8, #0x2
100775c18:     	b.lt	0x100775c28 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x64>
100775c1c:     	sub	x8, x8, #0x1
100775c20:     	str	x8, [x22]
100775c24:     	b	0x100775c4c <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x88>
100775c28:     	ldr	x9, [x22, #0x10]
100775c2c:     	cbz	x9, 0x100775c74 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0xb0>
100775c30:     	subs	x8, x8, #0x1
100775c34:     	str	x8, [x22]
100775c38:     	b.ne	0x100775c4c <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x88>
100775c3c:     	ldr	x8, [x22, #0x8]
100775c40:     	ldr	x8, [x8, #0x30]
100775c44:     	mov	x0, x22
100775c48:     	blr	x8
100775c4c:     	adrp	x21, 0x102600000 <__MergedGlobals.136+0xa38>
100775c50:     	add	x21, x21, #0xdb0
100775c54:     	ldr	x1, [x21]
100775c58:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100775c5c:     	ldr	x2, [x8, #0xa30]
100775c60:     	mov	x0, x20
100775c64:     	mov	w3, #0x10               ; =16
100775c68:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100775c6c:     	mov	x22, x0
100775c70:     	str	x0, [x21, #0x110]
100775c74:     	ldr	x9, [x20, #0x38]
100775c78:     	add	x10, x22, #0x58
100775c7c:     	ldr	x8, [x9, #0x8]
100775c80:     	str	x8, [x22, #0x88]
100775c84:     	str	x10, [x9, #0x8]
100775c88:     	cbz	x8, 0x100775cd4 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x110>
100775c8c:     	ldrb	w9, [x8, #0x45]
100775c90:     	cmp	w9, #0x1
100775c94:     	b.eq	0x100775cb4 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0xf0>
100775c98:     	ldr	x9, [x8, #0x38]
100775c9c:     	ldr	x10, [x8, #0x20]
100775ca0:     	ldrsw	x11, [x10, #0xa8]
100775ca4:     	add	x10, x10, x11, lsl #1
100775ca8:     	add	x10, x10, #0xb8
100775cac:     	cmp	x9, x10
100775cb0:     	b.lo	0x100775cd4 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x110>
100775cb4:     	ldr	x9, [x22, #0x80]
100775cb8:     	cbz	x9, 0x100775cd4 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x110>
100775cbc:     	ldr	x8, [x8, #0x28]
100775cc0:     	str	x8, [x9, #0x10]
100775cc4:     	cbz	x8, 0x100775cd4 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x110>
100775cc8:     	ldr	x9, [x8]
100775ccc:     	add	x9, x9, #0x1
100775cd0:     	str	x9, [x8]
100775cd4:     	str	wzr, [x22, #0x40]
100775cd8:     	ldr	x8, [x22]
100775cdc:     	add	x8, x8, #0x1
100775ce0:     	str	x8, [x22]
100775ce4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100775ce8:     	ldr	x24, [x8, #0x248]
100775cec:     	mov	x0, x20
100775cf0:     	mov	x1, x19
100775cf4:     	mov	x2, x24
100775cf8:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
100775cfc:     	cbz	x0, 0x100775d94 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x1d0>
100775d00:     	mov	x23, x0
100775d04:     	mov	w0, #0x2                ; =2
100775d08:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100775d0c:     	mov	x21, x0
100775d10:     	mov	x1, x24
100775d14:     	mov	x2, x23
100775d18:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100775d1c:     	ldr	x8, [x23]
100775d20:     	subs	x8, x8, #0x1
100775d24:     	str	x8, [x23]
100775d28:     	b.ne	0x100775d3c <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x178>
100775d2c:     	ldr	x8, [x23, #0x8]
100775d30:     	ldr	x8, [x8, #0x30]
100775d34:     	mov	x0, x23
100775d38:     	blr	x8
100775d3c:     	adrp	x25, 0x102601000 <__MergedGlobals.99+0x290>
100775d40:     	ldr	x24, [x25, #0x120]
100775d44:     	mov	x0, x20
100775d48:     	mov	x1, x19
100775d4c:     	mov	x2, x24
100775d50:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
100775d54:     	cbz	x0, 0x100775dbc <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x1f8>
100775d58:     	mov	x23, x0
100775d5c:     	mov	x0, x21
100775d60:     	mov	x1, x24
100775d64:     	mov	x2, x23
100775d68:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100775d6c:     	ldr	x8, [x23]
100775d70:     	subs	x8, x8, #0x1
100775d74:     	str	x8, [x23]
100775d78:     	b.eq	0x100775e04 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x240>
100775d7c:     	ldr	x2, [x25, #0x120]
100775d80:     	mov	x0, x20
100775d84:     	mov	x1, x19
100775d88:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
100775d8c:     	cbnz	x0, 0x100775e28 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x264>
100775d90:     	b	0x100775e5c <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x298>
100775d94:     	mov	x21, #0x0               ; =0
100775d98:     	ldr	q0, [x20, #0x60]
100775d9c:     	str	q0, [sp, #0x10]
100775da0:     	ldr	x23, [x20, #0x70]
100775da4:     	str	x23, [sp, #0x20]
100775da8:     	stp	xzr, xzr, [x20, #0x68]
100775dac:     	str	xzr, [x20, #0x60]
100775db0:     	mov	w1, #0xc0               ; =192
100775db4:     	cbnz	x23, 0x100776174 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x5b0>
100775db8:     	b	0x1007761c4 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x600>
100775dbc:     	ldr	q0, [x20, #0x60]
100775dc0:     	str	q0, [sp, #0x10]
100775dc4:     	ldr	x23, [x20, #0x70]
100775dc8:     	str	x23, [sp, #0x20]
100775dcc:     	stp	xzr, xzr, [x20, #0x68]
100775dd0:     	str	xzr, [x20, #0x60]
100775dd4:     	ldr	x8, [x21]
100775dd8:     	subs	x8, x8, #0x1
100775ddc:     	str	x8, [x21]
100775de0:     	b.ne	0x100775df4 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x230>
100775de4:     	ldr	x8, [x21, #0x8]
100775de8:     	ldr	x8, [x8, #0x30]
100775dec:     	mov	x0, x21
100775df0:     	blr	x8
100775df4:     	mov	x21, #0x0               ; =0
100775df8:     	mov	w1, #0xc0               ; =192
100775dfc:     	cbnz	x23, 0x100776174 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x5b0>
100775e00:     	b	0x1007761c4 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x600>
100775e04:     	ldr	x8, [x23, #0x8]
100775e08:     	ldr	x8, [x8, #0x30]
100775e0c:     	mov	x0, x23
100775e10:     	blr	x8
100775e14:     	ldr	x2, [x25, #0x120]
100775e18:     	mov	x0, x20
100775e1c:     	mov	x1, x19
100775e20:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
100775e24:     	cbz	x0, 0x100775e5c <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x298>
100775e28:     	mov	x23, x0
100775e2c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100775e30:     	ldr	x1, [x8, #0x170]
100775e34:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100775e38:     	mov	x24, x0
100775e3c:     	ldr	x8, [x23]
100775e40:     	subs	x8, x8, #0x1
100775e44:     	str	x8, [x23]
100775e48:     	b.eq	0x100775e80 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x2bc>
100775e4c:     	cmp	w24, #0x1
100775e50:     	b.eq	0x100775e98 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x2d4>
100775e54:     	cmn	w24, #0x1
100775e58:     	b.ne	0x100775ee8 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x324>
100775e5c:     	ldr	q0, [x20, #0x60]
100775e60:     	str	q0, [sp, #0x10]
100775e64:     	ldr	x23, [x20, #0x70]
100775e68:     	str	x23, [sp, #0x20]
100775e6c:     	stp	xzr, xzr, [x20, #0x68]
100775e70:     	str	xzr, [x20, #0x60]
100775e74:     	mov	w1, #0xc1               ; =193
100775e78:     	cbnz	x23, 0x100776174 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x5b0>
100775e7c:     	b	0x1007761c4 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x600>
100775e80:     	ldr	x8, [x23, #0x8]
100775e84:     	ldr	x8, [x8, #0x30]
100775e88:     	mov	x0, x23
100775e8c:     	blr	x8
100775e90:     	cmp	w24, #0x1
100775e94:     	b.ne	0x100775e54 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x290>
100775e98:     	adrp	x24, 0x102601000 <__MergedGlobals.99+0x290>
100775e9c:     	ldr	x2, [x24, #0x178]
100775ea0:     	mov	x0, x20
100775ea4:     	mov	x1, x19
100775ea8:     	bl	0x100768420 <_LOOKUP_SUBSCRIPT>
100775eac:     	cbz	x0, 0x100776154 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x590>
100775eb0:     	mov	x23, x0
100775eb4:     	ldr	x1, [x24, #0x178]
100775eb8:     	mov	x0, x21
100775ebc:     	mov	x2, x23
100775ec0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100775ec4:     	ldr	x8, [x23]
100775ec8:     	subs	x8, x8, #0x1
100775ecc:     	str	x8, [x23]
100775ed0:     	b.ne	0x100775efc <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x338>
100775ed4:     	ldr	x8, [x23, #0x8]
100775ed8:     	ldr	x8, [x8, #0x30]
100775edc:     	mov	x0, x23
100775ee0:     	blr	x8
100775ee4:     	b	0x100775efc <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x338>
100775ee8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100775eec:     	add	x8, x8, #0x280
100775ef0:     	ldp	x2, x1, [x8]
100775ef4:     	mov	x0, x21
100775ef8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100775efc:     	bl	0x1007753bc <_module_var_accessor_backend$services$canvas_mcp_broker$tool_result>
100775f00:     	cbz	x0, 0x1007761a4 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x5e0>
100775f04:     	mov	x23, x0
100775f08:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100775f0c:     	add	x28, x28, #0xf78
100775f10:     	ldr	x2, [x28, #0x160]
100775f14:     	mov	x0, x20
100775f18:     	mov	x1, x19
100775f1c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100775f20:     	cbz	x0, 0x100776130 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x56c>
100775f24:     	mov	x26, x0
100775f28:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100775f2c:     	ldr	x24, [x8, #0x178]
100775f30:     	mov	x0, x20
100775f34:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100775f38:     	mov	x25, x0
100775f3c:     	mov	w8, #0xc5               ; =197
100775f40:     	str	w8, [x22, #0x28]
100775f44:     	stp	x24, x0, [sp, #0x30]
100775f48:     	add	x2, sp, #0x30
100775f4c:     	mov	x0, x20
100775f50:     	mov	x1, x26
100775f54:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100775f58:     	mov	x24, x0
100775f5c:     	ldr	x8, [x26]
100775f60:     	subs	x8, x8, #0x1
100775f64:     	str	x8, [x26]
100775f68:     	b.eq	0x100775f84 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x3c0>
100775f6c:     	ldr	x8, [x25]
100775f70:     	subs	x8, x8, #0x1
100775f74:     	str	x8, [x25]
100775f78:     	b.eq	0x100775fa4 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x3e0>
100775f7c:     	cbnz	x24, 0x100775fb8 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x3f4>
100775f80:     	b	0x100776130 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x56c>
100775f84:     	ldr	x8, [x26, #0x8]
100775f88:     	ldr	x8, [x8, #0x30]
100775f8c:     	mov	x0, x26
100775f90:     	blr	x8
100775f94:     	ldr	x8, [x25]
100775f98:     	subs	x8, x8, #0x1
100775f9c:     	str	x8, [x25]
100775fa0:     	b.ne	0x100775f7c <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x3b8>
100775fa4:     	ldr	x8, [x25, #0x8]
100775fa8:     	ldr	x8, [x8, #0x30]
100775fac:     	mov	x0, x25
100775fb0:     	blr	x8
100775fb4:     	cbz	x24, 0x100776130 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x56c>
100775fb8:     	ldr	x2, [x28, #0x160]
100775fbc:     	mov	x0, x20
100775fc0:     	mov	x1, x24
100775fc4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100775fc8:     	mov	x25, x0
100775fcc:     	ldr	x8, [x24]
100775fd0:     	subs	x8, x8, #0x1
100775fd4:     	str	x8, [x24]
100775fd8:     	b.ne	0x100775fec <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x428>
100775fdc:     	ldr	x8, [x24, #0x8]
100775fe0:     	ldr	x8, [x8, #0x30]
100775fe4:     	mov	x0, x24
100775fe8:     	blr	x8
100775fec:     	cbz	x25, 0x100776130 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x56c>
100775ff0:     	mov	w8, #0xc5               ; =197
100775ff4:     	str	w8, [x22, #0x28]
100775ff8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100775ffc:     	ldr	x2, [x8, #0x290]
100776000:     	mov	x0, x20
100776004:     	mov	x1, x25
100776008:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10077600c:     	ldr	x8, [x25]
100776010:     	subs	x8, x8, #0x1
100776014:     	str	x8, [x25]
100776018:     	b.ne	0x100776034 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x470>
10077601c:     	ldr	x8, [x25, #0x8]
100776020:     	ldr	x8, [x8, #0x30]
100776024:     	mov	x24, x0
100776028:     	mov	x0, x25
10077602c:     	blr	x8
100776030:     	mov	x0, x24
100776034:     	cbz	x0, 0x100776130 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x56c>
100776038:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077603c:     	ldr	x8, [x8, #0x380]
100776040:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100776044:     	ldr	x9, [x9, #0x3a0]
100776048:     	cmp	x0, x8
10077604c:     	csel	x24, x9, x8, eq
100776050:     	ldr	x8, [x0]
100776054:     	subs	x8, x8, #0x1
100776058:     	str	x8, [x0]
10077605c:     	b.ne	0x10077606c <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x4a8>
100776060:     	ldr	x8, [x0, #0x8]
100776064:     	ldr	x8, [x8, #0x30]
100776068:     	blr	x8
10077606c:     	mov	w8, #0xc5               ; =197
100776070:     	str	w8, [x22, #0x28]
100776074:     	stp	x21, x24, [sp, #0x30]
100776078:     	add	x2, sp, #0x30
10077607c:     	mov	x0, x20
100776080:     	mov	x1, x23
100776084:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100776088:     	cbz	x0, 0x100776130 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x56c>
10077608c:     	ldr	x8, [x20, #0x38]
100776090:     	ldr	x9, [x8, #0x8]
100776094:     	ldp	x20, x9, [x9, #0x28]
100776098:     	str	x9, [x8, #0x8]
10077609c:     	mov	w8, #-0x1               ; =-1
1007760a0:     	str	w8, [x20, #0x40]
1007760a4:     	ldr	x8, [x20, #0x10]
1007760a8:     	cbz	x8, 0x1007760d8 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x514>
1007760ac:     	str	xzr, [x20, #0x10]
1007760b0:     	ldr	x9, [x8]
1007760b4:     	subs	x9, x9, #0x1
1007760b8:     	str	x9, [x8]
1007760bc:     	b.ne	0x1007760d8 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x514>
1007760c0:     	ldr	x9, [x8, #0x8]
1007760c4:     	ldr	x9, [x9, #0x30]
1007760c8:     	mov	x22, x0
1007760cc:     	mov	x0, x8
1007760d0:     	blr	x9
1007760d4:     	mov	x0, x22
1007760d8:     	ldr	x8, [x20]
1007760dc:     	subs	x8, x8, #0x1
1007760e0:     	str	x8, [x20]
1007760e4:     	b.ne	0x100776100 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x53c>
1007760e8:     	ldr	x8, [x20, #0x8]
1007760ec:     	ldr	x8, [x8, #0x30]
1007760f0:     	mov	x22, x0
1007760f4:     	mov	x0, x20
1007760f8:     	blr	x8
1007760fc:     	mov	x0, x22
100776100:     	str	xzr, [x20, #0x88]
100776104:     	ldr	x8, [x21]
100776108:     	subs	x8, x8, #0x1
10077610c:     	str	x8, [x21]
100776110:     	b.ne	0x100776368 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x7a4>
100776114:     	ldr	x8, [x21, #0x8]
100776118:     	ldr	x8, [x8, #0x30]
10077611c:     	mov	x20, x0
100776120:     	mov	x0, x21
100776124:     	blr	x8
100776128:     	mov	x0, x20
10077612c:     	b	0x100776368 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x7a4>
100776130:     	ldr	q0, [x20, #0x60]
100776134:     	str	q0, [sp, #0x10]
100776138:     	ldr	x23, [x20, #0x70]
10077613c:     	str	x23, [sp, #0x20]
100776140:     	stp	xzr, xzr, [x20, #0x68]
100776144:     	str	xzr, [x20, #0x60]
100776148:     	mov	w1, #0xc5               ; =197
10077614c:     	cbnz	x23, 0x100776174 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x5b0>
100776150:     	b	0x1007761c4 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x600>
100776154:     	ldr	q0, [x20, #0x60]
100776158:     	str	q0, [sp, #0x10]
10077615c:     	ldr	x23, [x20, #0x70]
100776160:     	str	x23, [sp, #0x20]
100776164:     	stp	xzr, xzr, [x20, #0x68]
100776168:     	str	xzr, [x20, #0x60]
10077616c:     	mov	w1, #0xc2               ; =194
100776170:     	cbz	x23, 0x1007761c4 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x600>
100776174:     	ldr	x8, [x23, #0x18]
100776178:     	cmp	x8, x22
10077617c:     	b.eq	0x100776200 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x63c>
100776180:     	mov	x0, x22
100776184:     	bl	0x102443930 <_MAKE_TRACEBACK>
100776188:     	str	x23, [x0, #0x10]
10077618c:     	ldr	x8, [x23]
100776190:     	add	x8, x8, #0x1
100776194:     	str	x8, [x23]
100776198:     	ldr	x8, [sp, #0x20]
10077619c:     	cbnz	x8, 0x1007761d4 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x610>
1007761a0:     	b	0x1007761fc <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x638>
1007761a4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007761a8:     	ldr	x2, [x8, #0x1c0]
1007761ac:     	add	x1, sp, #0x10
1007761b0:     	mov	x0, x20
1007761b4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007761b8:     	mov	w1, #0xc5               ; =197
1007761bc:     	ldr	x23, [sp, #0x20]
1007761c0:     	cbnz	x23, 0x100776174 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x5b0>
1007761c4:     	mov	x0, x22
1007761c8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007761cc:     	ldr	x8, [sp, #0x20]
1007761d0:     	cbz	x8, 0x1007761fc <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x638>
1007761d4:     	ldr	x9, [x8]
1007761d8:     	subs	x9, x9, #0x1
1007761dc:     	str	x9, [x8]
1007761e0:     	b.ne	0x1007761fc <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x638>
1007761e4:     	ldr	x9, [x8, #0x8]
1007761e8:     	ldr	x9, [x9, #0x30]
1007761ec:     	mov	x23, x0
1007761f0:     	mov	x0, x8
1007761f4:     	blr	x9
1007761f8:     	mov	x0, x23
1007761fc:     	str	x0, [sp, #0x20]
100776200:     	stp	x19, x21, [sp]
100776204:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100776208:     	add	x1, x1, #0x9e6
10077620c:     	mov	x0, x22
100776210:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100776214:     	ldr	x0, [x27, #0xec0]
100776218:     	cmp	x22, x0
10077621c:     	b.ne	0x100776240 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x67c>
100776220:     	ldr	x8, [x0]
100776224:     	subs	x8, x8, #0x1
100776228:     	str	x8, [x0]
10077622c:     	b.ne	0x10077623c <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x678>
100776230:     	ldr	x8, [x0, #0x8]
100776234:     	ldr	x8, [x8, #0x30]
100776238:     	blr	x8
10077623c:     	str	xzr, [x27, #0xec0]
100776240:     	ldr	x8, [x20, #0x38]
100776244:     	ldr	x9, [x8, #0x8]
100776248:     	ldp	x22, x9, [x9, #0x28]
10077624c:     	str	x9, [x8, #0x8]
100776250:     	mov	w8, #-0x1               ; =-1
100776254:     	str	w8, [x22, #0x40]
100776258:     	ldr	x0, [x22, #0x10]
10077625c:     	cbz	x0, 0x100776274 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x6b0>
100776260:     	str	xzr, [x22, #0x10]
100776264:     	ldr	x8, [x0]
100776268:     	subs	x8, x8, #0x1
10077626c:     	str	x8, [x0]
100776270:     	b.eq	0x1007763c8 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x804>
100776274:     	ldr	x8, [x22]
100776278:     	subs	x8, x8, #0x1
10077627c:     	str	x8, [x22]
100776280:     	b.ne	0x100776294 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x6d0>
100776284:     	ldr	x8, [x22, #0x8]
100776288:     	ldr	x8, [x8, #0x30]
10077628c:     	mov	x0, x22
100776290:     	blr	x8
100776294:     	str	xzr, [x22, #0x88]
100776298:     	ldr	q0, [sp, #0x10]
10077629c:     	str	q0, [sp, #0x30]
1007762a0:     	ldr	x8, [sp, #0x20]
1007762a4:     	str	x8, [sp, #0x40]
1007762a8:     	stp	xzr, xzr, [sp, #0x10]
1007762ac:     	str	xzr, [sp, #0x20]
1007762b0:     	cbz	x21, 0x1007762d4 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x710>
1007762b4:     	ldr	x8, [x21]
1007762b8:     	subs	x8, x8, #0x1
1007762bc:     	str	x8, [x21]
1007762c0:     	b.ne	0x1007762d4 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x710>
1007762c4:     	ldr	x8, [x21, #0x8]
1007762c8:     	ldr	x8, [x8, #0x30]
1007762cc:     	mov	x0, x21
1007762d0:     	blr	x8
1007762d4:     	ldr	q0, [sp, #0x30]
1007762d8:     	str	q0, [sp, #0x10]
1007762dc:     	ldr	x8, [sp, #0x40]
1007762e0:     	str	x8, [sp, #0x20]
1007762e4:     	ldr	x8, [x19]
1007762e8:     	subs	x8, x8, #0x1
1007762ec:     	str	x8, [x19]
1007762f0:     	b.ne	0x100776304 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x740>
1007762f4:     	ldr	x8, [x19, #0x8]
1007762f8:     	ldr	x8, [x8, #0x30]
1007762fc:     	mov	x0, x19
100776300:     	blr	x8
100776304:     	ldr	x8, [sp, #0x20]
100776308:     	ldp	x0, x21, [x20, #0x60]
10077630c:     	ldr	x19, [x20, #0x70]
100776310:     	ldr	q0, [sp, #0x10]
100776314:     	str	q0, [x20, #0x60]
100776318:     	str	x8, [x20, #0x70]
10077631c:     	cbz	x0, 0x10077633c <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x778>
100776320:     	ldr	x8, [x0]
100776324:     	subs	x8, x8, #0x1
100776328:     	str	x8, [x0]
10077632c:     	b.ne	0x10077633c <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x778>
100776330:     	ldr	x8, [x0, #0x8]
100776334:     	ldr	x8, [x8, #0x30]
100776338:     	blr	x8
10077633c:     	cbz	x21, 0x100776360 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x79c>
100776340:     	ldr	x8, [x21]
100776344:     	subs	x8, x8, #0x1
100776348:     	str	x8, [x21]
10077634c:     	b.ne	0x100776360 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x79c>
100776350:     	ldr	x8, [x21, #0x8]
100776354:     	ldr	x8, [x8, #0x30]
100776358:     	mov	x0, x21
10077635c:     	blr	x8
100776360:     	mov	x0, #0x0                ; =0
100776364:     	cbz	x19, 0x100776390 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x7cc>
100776368:     	ldr	x8, [x19]
10077636c:     	subs	x8, x8, #0x1
100776370:     	str	x8, [x19]
100776374:     	b.ne	0x100776390 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x7cc>
100776378:     	ldr	x8, [x19, #0x8]
10077637c:     	ldr	x8, [x8, #0x30]
100776380:     	mov	x20, x0
100776384:     	mov	x0, x19
100776388:     	blr	x8
10077638c:     	mov	x0, x20
100776390:     	ldr	x8, [sp, #0x48]
100776394:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100776398:     	ldr	x9, [x9, #0x10]
10077639c:     	ldr	x9, [x9]
1007763a0:     	cmp	x9, x8
1007763a4:     	b.ne	0x1007763e8 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x824>
1007763a8:     	ldp	x29, x30, [sp, #0xa0]
1007763ac:     	ldp	x20, x19, [sp, #0x90]
1007763b0:     	ldp	x22, x21, [sp, #0x80]
1007763b4:     	ldp	x24, x23, [sp, #0x70]
1007763b8:     	ldp	x26, x25, [sp, #0x60]
1007763bc:     	ldp	x28, x27, [sp, #0x50]
1007763c0:     	add	sp, sp, #0xb0
1007763c4:     	ret
1007763c8:     	ldr	x8, [x0, #0x8]
1007763cc:     	ldr	x8, [x8, #0x30]
1007763d0:     	blr	x8
1007763d4:     	ldr	x8, [x22]
1007763d8:     	subs	x8, x8, #0x1
1007763dc:     	str	x8, [x22]
1007763e0:     	b.ne	0x100776294 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x6d0>
1007763e4:     	b	0x100776284 <_impl_backend$services$canvas_mcp_broker$$$function__13__receipt+0x6c0>
1007763e8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

