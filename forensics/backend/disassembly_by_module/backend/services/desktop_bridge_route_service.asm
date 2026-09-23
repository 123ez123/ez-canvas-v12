; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.desktop_bridge_route_service
; NOT original source code.

0000000100a502e4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__>:
100a502e4:     	sub	sp, sp, #0xf0
100a502e8:     	stp	x28, x27, [sp, #0x90]
100a502ec:     	stp	x26, x25, [sp, #0xa0]
100a502f0:     	stp	x24, x23, [sp, #0xb0]
100a502f4:     	stp	x22, x21, [sp, #0xc0]
100a502f8:     	stp	x20, x19, [sp, #0xd0]
100a502fc:     	stp	x29, x30, [sp, #0xe0]
100a50300:     	add	x29, sp, #0xe0
100a50304:     	mov	x19, x2
100a50308:     	mov	x23, x0
100a5030c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a50310:     	ldr	x8, [x8, #0x10]
100a50314:     	ldr	x8, [x8]
100a50318:     	stur	x8, [x29, #-0x58]
100a5031c:     	ldr	x0, [x2]
100a50320:     	bl	0x102408a88 <_Nuitka_Cell_New1>
100a50324:     	mov	x28, x0
100a50328:     	ldp	x27, x26, [x19, #0x8]
100a5032c:     	ldp	x25, x24, [x19, #0x18]
100a50330:     	ldp	x9, x8, [x19, #0x28]
100a50334:     	stp	x8, x9, [sp, #0x68]
100a50338:     	ldp	x8, x19, [x19, #0x38]
100a5033c:     	str	x8, [sp, #0x60]
100a50340:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a50344:     	ldr	x20, [x8, #0xd80]
100a50348:     	cbz	x20, 0x100a50388 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xa4>
100a5034c:     	ldr	x8, [x20]
100a50350:     	cmp	x8, #0x2
100a50354:     	b.lt	0x100a50364 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x80>
100a50358:     	sub	x8, x8, #0x1
100a5035c:     	str	x8, [x20]
100a50360:     	b	0x100a50388 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xa4>
100a50364:     	ldr	x9, [x20, #0x10]
100a50368:     	cbz	x9, 0x100a503b0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xcc>
100a5036c:     	subs	x8, x8, #0x1
100a50370:     	str	x8, [x20]
100a50374:     	b.ne	0x100a50388 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xa4>
100a50378:     	ldr	x8, [x20, #0x8]
100a5037c:     	ldr	x8, [x8, #0x30]
100a50380:     	mov	x0, x20
100a50384:     	blr	x8
100a50388:     	adrp	x21, 0x10260f000 <__MergedGlobals.122+0x600>
100a5038c:     	add	x21, x21, #0xcf8
100a50390:     	ldr	x1, [x21]
100a50394:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a50398:     	ldr	x2, [x8, #0xc10]
100a5039c:     	mov	x0, x23
100a503a0:     	mov	w3, #0x48               ; =72
100a503a4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a503a8:     	mov	x20, x0
100a503ac:     	str	x0, [x21, #0x88]
100a503b0:     	ldr	x9, [x23, #0x38]
100a503b4:     	add	x10, x20, #0x58
100a503b8:     	ldr	x8, [x9, #0x8]
100a503bc:     	str	x8, [x20, #0x88]
100a503c0:     	str	x10, [x9, #0x8]
100a503c4:     	cbz	x8, 0x100a50410 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x12c>
100a503c8:     	ldrb	w9, [x8, #0x45]
100a503cc:     	cmp	w9, #0x1
100a503d0:     	b.eq	0x100a503f0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x10c>
100a503d4:     	ldr	x9, [x8, #0x38]
100a503d8:     	ldr	x10, [x8, #0x20]
100a503dc:     	ldrsw	x11, [x10, #0xa8]
100a503e0:     	add	x10, x10, x11, lsl #1
100a503e4:     	add	x10, x10, #0xb8
100a503e8:     	cmp	x9, x10
100a503ec:     	b.lo	0x100a50410 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x12c>
100a503f0:     	ldr	x9, [x20, #0x80]
100a503f4:     	cbz	x9, 0x100a50410 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x12c>
100a503f8:     	ldr	x8, [x8, #0x28]
100a503fc:     	str	x8, [x9, #0x10]
100a50400:     	cbz	x8, 0x100a50410 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x12c>
100a50404:     	ldr	x9, [x8]
100a50408:     	add	x9, x9, #0x1
100a5040c:     	str	x9, [x8]
100a50410:     	str	wzr, [x20, #0x40]
100a50414:     	ldr	x8, [x20]
100a50418:     	add	x8, x8, #0x1
100a5041c:     	str	x8, [x20]
100a50420:     	ldr	x1, [x28, #0x10]
100a50424:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a50428:     	ldr	x2, [x8, #0xe48]
100a5042c:     	mov	x0, x23
100a50430:     	mov	x3, x27
100a50434:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a50438:     	tbz	w0, #0x0, 0x100a504ac <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x1c8>
100a5043c:     	ldr	x1, [x28, #0x10]
100a50440:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a50444:     	ldr	x2, [x8, #0xe50]
100a50448:     	mov	x0, x23
100a5044c:     	mov	x3, x26
100a50450:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a50454:     	tbz	w0, #0x0, 0x100a504c4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x1e0>
100a50458:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5045c:     	ldr	x8, [x8, #0x3a0]
100a50460:     	cmp	x25, x8
100a50464:     	b.eq	0x100a50518 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x234>
100a50468:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5046c:     	ldr	x8, [x8, #0x380]
100a50470:     	cmp	x25, x8
100a50474:     	b.eq	0x100a50530 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x24c>
100a50478:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5047c:     	ldr	x8, [x8, #0x388]
100a50480:     	cmp	x25, x8
100a50484:     	b.eq	0x100a50530 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x24c>
100a50488:     	ldr	x8, [x25, #0x8]
100a5048c:     	ldr	x9, [x8, #0x60]
100a50490:     	cbz	x9, 0x100a504dc <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x1f8>
100a50494:     	ldr	x9, [x9, #0x48]
100a50498:     	cbz	x9, 0x100a504dc <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x1f8>
100a5049c:     	mov	x0, x25
100a504a0:     	blr	x9
100a504a4:     	sxtw	x0, w0
100a504a8:     	b	0x100a50510 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x22c>
100a504ac:     	ldr	q0, [x23, #0x60]
100a504b0:     	str	q0, [sp, #0x50]
100a504b4:     	ldr	x21, [x23, #0x70]
100a504b8:     	str	xzr, [x23, #0x70]
100a504bc:     	mov	w1, #0x36               ; =54
100a504c0:     	b	0x100a50950 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x66c>
100a504c4:     	ldr	q0, [x23, #0x60]
100a504c8:     	str	q0, [sp, #0x50]
100a504cc:     	ldr	x21, [x23, #0x70]
100a504d0:     	str	xzr, [x23, #0x70]
100a504d4:     	mov	w1, #0x37               ; =55
100a504d8:     	b	0x100a50950 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x66c>
100a504dc:     	ldr	x9, [x8, #0x70]
100a504e0:     	cbz	x9, 0x100a504f8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x214>
100a504e4:     	ldr	x9, [x9]
100a504e8:     	cbz	x9, 0x100a504f8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x214>
100a504ec:     	mov	x0, x25
100a504f0:     	blr	x9
100a504f4:     	b	0x100a50510 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x22c>
100a504f8:     	ldr	x8, [x8, #0x68]
100a504fc:     	cbz	x8, 0x100a50518 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x234>
100a50500:     	ldr	x8, [x8]
100a50504:     	cbz	x8, 0x100a50518 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x234>
100a50508:     	mov	x0, x25
100a5050c:     	blr	x8
100a50510:     	cmp	x0, #0x0
100a50514:     	b.le	0x100a5052c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x248>
100a50518:     	ldr	x8, [x25]
100a5051c:     	add	x8, x8, #0x1
100a50520:     	str	x8, [x25]
100a50524:     	mov	x21, x25
100a50528:     	b	0x100a50578 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x294>
100a5052c:     	cbnz	x0, 0x100a50610 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x32c>
100a50530:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a50534:     	add	x8, x8, #0xce0
100a50538:     	ldp	x1, x2, [x8, #0x178]
100a5053c:     	ldr	x3, [x8]
100a50540:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a50544:     	ldr	x7, [x8, #0xc10]
100a50548:     	movi.2d	v0, #0000000000000000
100a5054c:     	stp	q0, q0, [sp]
100a50550:     	mov	x0, #0x0                ; =0
100a50554:     	mov	x4, #0x0                ; =0
100a50558:     	mov	x5, #0x0                ; =0
100a5055c:     	mov	x6, #0x0                ; =0
100a50560:     	bl	0x102401f44 <_Nuitka_Function_New>
100a50564:     	mov	x21, x0
100a50568:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a5056c:     	add	x8, x8, #0xf78
100a50570:     	ldr	x1, [x8, #0x48]
100a50574:     	bl	0x102401eb8 <_Nuitka_Function_EnableConstReturnGeneric>
100a50578:     	ldr	x1, [x28, #0x10]
100a5057c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a50580:     	ldr	x2, [x8, #0xe68]
100a50584:     	mov	x0, x23
100a50588:     	mov	x3, x21
100a5058c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a50590:     	mov	x22, x0
100a50594:     	ldr	x8, [x21]
100a50598:     	subs	x8, x8, #0x1
100a5059c:     	str	x8, [x21]
100a505a0:     	b.eq	0x100a505fc <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x318>
100a505a4:     	tbz	w22, #0x0, 0x100a50610 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x32c>
100a505a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a505ac:     	ldr	x8, [x8, #0x3a0]
100a505b0:     	cmp	x24, x8
100a505b4:     	b.eq	0x100a50664 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x380>
100a505b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a505bc:     	ldr	x8, [x8, #0x380]
100a505c0:     	cmp	x24, x8
100a505c4:     	b.eq	0x100a5067c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x398>
100a505c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a505cc:     	ldr	x8, [x8, #0x388]
100a505d0:     	cmp	x24, x8
100a505d4:     	b.eq	0x100a5067c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x398>
100a505d8:     	ldr	x8, [x24, #0x8]
100a505dc:     	ldr	x9, [x8, #0x60]
100a505e0:     	cbz	x9, 0x100a50628 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x344>
100a505e4:     	ldr	x9, [x9, #0x48]
100a505e8:     	cbz	x9, 0x100a50628 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x344>
100a505ec:     	mov	x0, x24
100a505f0:     	blr	x9
100a505f4:     	sxtw	x0, w0
100a505f8:     	b	0x100a5065c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x378>
100a505fc:     	ldr	x8, [x21, #0x8]
100a50600:     	ldr	x8, [x8, #0x30]
100a50604:     	mov	x0, x21
100a50608:     	blr	x8
100a5060c:     	tbnz	w22, #0x0, 0x100a505a8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x2c4>
100a50610:     	ldr	q0, [x23, #0x60]
100a50614:     	str	q0, [sp, #0x50]
100a50618:     	ldr	x21, [x23, #0x70]
100a5061c:     	str	xzr, [x23, #0x70]
100a50620:     	mov	w1, #0x38               ; =56
100a50624:     	b	0x100a50950 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x66c>
100a50628:     	ldr	x9, [x8, #0x70]
100a5062c:     	cbz	x9, 0x100a50644 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x360>
100a50630:     	ldr	x9, [x9]
100a50634:     	cbz	x9, 0x100a50644 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x360>
100a50638:     	mov	x0, x24
100a5063c:     	blr	x9
100a50640:     	b	0x100a5065c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x378>
100a50644:     	ldr	x8, [x8, #0x68]
100a50648:     	cbz	x8, 0x100a50664 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x380>
100a5064c:     	ldr	x8, [x8]
100a50650:     	cbz	x8, 0x100a50664 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x380>
100a50654:     	mov	x0, x24
100a50658:     	blr	x8
100a5065c:     	cmp	x0, #0x0
100a50660:     	b.le	0x100a50678 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x394>
100a50664:     	ldr	x8, [x24]
100a50668:     	add	x8, x8, #0x1
100a5066c:     	str	x8, [x24]
100a50670:     	mov	x21, x24
100a50674:     	b	0x100a506c4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x3e0>
100a50678:     	cbnz	x0, 0x100a507d8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x4f4>
100a5067c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a50680:     	add	x8, x8, #0xce8
100a50684:     	ldp	x1, x2, [x8, #0x170]
100a50688:     	ldr	x3, [x8]
100a5068c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a50690:     	ldr	x7, [x8, #0xc10]
100a50694:     	movi.2d	v0, #0000000000000000
100a50698:     	stp	q0, q0, [sp]
100a5069c:     	mov	x0, #0x0                ; =0
100a506a0:     	mov	x4, #0x0                ; =0
100a506a4:     	mov	x5, #0x0                ; =0
100a506a8:     	mov	x6, #0x0                ; =0
100a506ac:     	bl	0x102401f44 <_Nuitka_Function_New>
100a506b0:     	mov	x21, x0
100a506b4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a506b8:     	add	x8, x8, #0xf78
100a506bc:     	ldr	x1, [x8, #0x48]
100a506c0:     	bl	0x102401eb8 <_Nuitka_Function_EnableConstReturnGeneric>
100a506c4:     	ldr	x1, [x28, #0x10]
100a506c8:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a506cc:     	ldr	x2, [x8, #0xe70]
100a506d0:     	mov	x0, x23
100a506d4:     	mov	x3, x21
100a506d8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a506dc:     	mov	x22, x0
100a506e0:     	ldr	x8, [x21]
100a506e4:     	subs	x8, x8, #0x1
100a506e8:     	str	x8, [x21]
100a506ec:     	b.eq	0x100a507c4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x4e0>
100a506f0:     	tbz	w22, #0x0, 0x100a507d8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x4f4>
100a506f4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a506f8:     	ldr	x21, [x8, #0xe78]
100a506fc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a50700:     	add	x8, x8, #0x390
100a50704:     	ldr	x22, [x8]
100a50708:     	ldr	x2, [x21, #0x18]
100a5070c:     	cmn	x2, #0x1
100a50710:     	b.ne	0x100a5072c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x448>
100a50714:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a50718:     	ldr	x8, [x8, #0x2c0]
100a5071c:     	ldr	x8, [x8, #0x78]
100a50720:     	mov	x0, x21
100a50724:     	blr	x8
100a50728:     	mov	x2, x0
100a5072c:     	ldr	x8, [x22, #0x20]
100a50730:     	ldrb	w8, [x8, #0xa]
100a50734:     	cbz	w8, 0x100a51238 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xf54>
100a50738:     	sub	x3, x29, #0x68
100a5073c:     	mov	x0, x22
100a50740:     	mov	x1, x21
100a50744:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100a50748:     	ldur	x8, [x29, #-0x68]
100a5074c:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a50750:     	ldr	x10, [x10, #0x3a0]
100a50754:     	cbz	x8, 0x100a51258 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xf74>
100a50758:     	ldr	x21, [x8]
100a5075c:     	cbz	x21, 0x100a51258 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xf74>
100a50760:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a50764:     	add	x8, x8, #0xf78
100a50768:     	ldr	x8, [x8, #0x18]
100a5076c:     	str	x8, [sp, #0x50]
100a50770:     	ldr	x9, [sp, #0x70]
100a50774:     	cmp	x9, x10
100a50778:     	b.eq	0x100a507f0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x50c>
100a5077c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a50780:     	ldr	x8, [x8, #0x380]
100a50784:     	cmp	x9, x8
100a50788:     	b.eq	0x100a50838 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x554>
100a5078c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a50790:     	ldr	x8, [x8, #0x388]
100a50794:     	cmp	x9, x8
100a50798:     	b.eq	0x100a50838 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x554>
100a5079c:     	ldr	x8, [x9, #0x8]
100a507a0:     	ldr	x9, [x8, #0x60]
100a507a4:     	cbz	x9, 0x100a507f8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x514>
100a507a8:     	ldr	x9, [x9, #0x48]
100a507ac:     	cbz	x9, 0x100a507f8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x514>
100a507b0:     	ldr	x22, [sp, #0x70]
100a507b4:     	mov	x0, x22
100a507b8:     	blr	x9
100a507bc:     	sxtw	x0, w0
100a507c0:     	b	0x100a5082c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x548>
100a507c4:     	ldr	x8, [x21, #0x8]
100a507c8:     	ldr	x8, [x8, #0x30]
100a507cc:     	mov	x0, x21
100a507d0:     	blr	x8
100a507d4:     	tbnz	w22, #0x0, 0x100a506f4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x410>
100a507d8:     	ldr	q0, [x23, #0x60]
100a507dc:     	str	q0, [sp, #0x50]
100a507e0:     	ldr	x21, [x23, #0x70]
100a507e4:     	str	xzr, [x23, #0x70]
100a507e8:     	mov	w1, #0x39               ; =57
100a507ec:     	b	0x100a50950 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x66c>
100a507f0:     	mov	x22, x10
100a507f4:     	b	0x100a50840 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x55c>
100a507f8:     	ldr	x9, [x8, #0x70]
100a507fc:     	cbz	x9, 0x100a50808 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x524>
100a50800:     	ldr	x9, [x9]
100a50804:     	cbnz	x9, 0x100a50820 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x53c>
100a50808:     	ldr	x9, [x8, #0x68]
100a5080c:     	ldr	x22, [sp, #0x70]
100a50810:     	cbz	x9, 0x100a50840 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x55c>
100a50814:     	ldr	x9, [x9]
100a50818:     	ldr	x22, [sp, #0x70]
100a5081c:     	cbz	x9, 0x100a50840 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x55c>
100a50820:     	ldr	x22, [sp, #0x70]
100a50824:     	mov	x0, x22
100a50828:     	blr	x9
100a5082c:     	cmp	x0, #0x0
100a50830:     	b.gt	0x100a50840 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x55c>
100a50834:     	cbnz	x0, 0x100a5093c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x658>
100a50838:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5083c:     	ldr	x22, [x8, #0xe80]
100a50840:     	mov	x0, x22
100a50844:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100a50848:     	cbz	x0, 0x100a5093c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x658>
100a5084c:     	mov	x22, x0
100a50850:     	mov	w8, #0x3a               ; =58
100a50854:     	str	w8, [x20, #0x28]
100a50858:     	ldr	x8, [sp, #0x50]
100a5085c:     	stp	x8, x0, [x29, #-0x68]
100a50860:     	sub	x2, x29, #0x68
100a50864:     	mov	x0, x23
100a50868:     	mov	x1, x21
100a5086c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a50870:     	mov	x21, x0
100a50874:     	ldr	x8, [x22]
100a50878:     	subs	x8, x8, #0x1
100a5087c:     	str	x8, [x22]
100a50880:     	b.ne	0x100a50894 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x5b0>
100a50884:     	ldr	x8, [x22, #0x8]
100a50888:     	ldr	x8, [x8, #0x30]
100a5088c:     	mov	x0, x22
100a50890:     	blr	x8
100a50894:     	cbz	x21, 0x100a5093c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x658>
100a50898:     	ldr	x1, [x28, #0x10]
100a5089c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a508a0:     	ldr	x2, [x8, #0xe88]
100a508a4:     	mov	x0, x23
100a508a8:     	mov	x3, x21
100a508ac:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a508b0:     	ldr	x8, [x21]
100a508b4:     	subs	x8, x8, #0x1
100a508b8:     	str	x8, [x21]
100a508bc:     	b.ne	0x100a508d8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x5f4>
100a508c0:     	ldr	x8, [x21, #0x8]
100a508c4:     	ldr	x8, [x8, #0x30]
100a508c8:     	mov	x22, x0
100a508cc:     	mov	x0, x21
100a508d0:     	blr	x8
100a508d4:     	mov	x0, x22
100a508d8:     	tbz	w0, #0x0, 0x100a5093c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x658>
100a508dc:     	ldr	x21, [sp, #0x68]
100a508e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a508e4:     	ldr	x8, [x8, #0x3a0]
100a508e8:     	cmp	x21, x8
100a508ec:     	b.eq	0x100a50d58 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xa74>
100a508f0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a508f4:     	ldr	x8, [x8, #0x380]
100a508f8:     	cmp	x21, x8
100a508fc:     	b.eq	0x100a50d6c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xa88>
100a50900:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a50904:     	ldr	x8, [x8, #0x388]
100a50908:     	ldr	x9, [sp, #0x68]
100a5090c:     	cmp	x9, x8
100a50910:     	b.eq	0x100a50d6c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xa88>
100a50914:     	ldr	x8, [sp, #0x68]
100a50918:     	ldr	x8, [x8, #0x8]
100a5091c:     	ldr	x9, [x8, #0x60]
100a50920:     	cbz	x9, 0x100a50d14 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xa30>
100a50924:     	ldr	x9, [x9, #0x48]
100a50928:     	cbz	x9, 0x100a50d14 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xa30>
100a5092c:     	ldr	x0, [sp, #0x68]
100a50930:     	blr	x9
100a50934:     	sxtw	x0, w0
100a50938:     	b	0x100a50d4c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xa68>
100a5093c:     	ldr	q0, [x23, #0x60]
100a50940:     	str	q0, [sp, #0x50]
100a50944:     	ldr	x21, [x23, #0x70]
100a50948:     	str	xzr, [x23, #0x70]
100a5094c:     	mov	w1, #0x3a               ; =58
100a50950:     	stp	xzr, xzr, [x23, #0x60]
100a50954:     	cbz	x21, 0x100a50990 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x6ac>
100a50958:     	ldr	x8, [x21, #0x18]
100a5095c:     	cmp	x8, x20
100a50960:     	b.eq	0x100a509a0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x6bc>
100a50964:     	mov	x0, x20
100a50968:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5096c:     	mov	x22, x0
100a50970:     	str	x21, [x0, #0x10]
100a50974:     	ldr	x8, [x21]
100a50978:     	cbnz	x8, 0x100a509a4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x6c0>
100a5097c:     	ldr	x8, [x21, #0x8]
100a50980:     	ldr	x8, [x8, #0x30]
100a50984:     	mov	x0, x21
100a50988:     	blr	x8
100a5098c:     	b	0x100a509a4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x6c0>
100a50990:     	mov	x0, x20
100a50994:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a50998:     	mov	x22, x0
100a5099c:     	b	0x100a509a4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x6c0>
100a509a0:     	mov	x22, x21
100a509a4:     	ldp	x21, x9, [sp, #0x60]
100a509a8:     	stp	x21, x19, [sp, #0x38]
100a509ac:     	ldr	x8, [sp, #0x70]
100a509b0:     	stp	x8, x9, [sp, #0x28]
100a509b4:     	stp	x25, x24, [sp, #0x18]
100a509b8:     	stp	x27, x26, [sp, #0x8]
100a509bc:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
100a509c0:     	add	x1, x1, #0x6e6
100a509c4:     	str	x28, [sp]
100a509c8:     	mov	x0, x20
100a509cc:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a509d0:     	adrp	x9, 0x10260f000 <__MergedGlobals.122+0x600>
100a509d4:     	ldr	x0, [x9, #0xd80]
100a509d8:     	cmp	x20, x0
100a509dc:     	b.ne	0x100a50a04 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x720>
100a509e0:     	ldr	x8, [x0]
100a509e4:     	subs	x8, x8, #0x1
100a509e8:     	str	x8, [x0]
100a509ec:     	b.ne	0x100a50a00 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x71c>
100a509f0:     	ldr	x8, [x0, #0x8]
100a509f4:     	ldr	x8, [x8, #0x30]
100a509f8:     	blr	x8
100a509fc:     	adrp	x9, 0x10260f000 <__MergedGlobals.122+0x600>
100a50a00:     	str	xzr, [x9, #0xd80]
100a50a04:     	ldr	x8, [x23, #0x38]
100a50a08:     	ldr	x9, [x8, #0x8]
100a50a0c:     	ldp	x20, x9, [x9, #0x28]
100a50a10:     	str	x9, [x8, #0x8]
100a50a14:     	mov	w8, #-0x1               ; =-1
100a50a18:     	str	w8, [x20, #0x40]
100a50a1c:     	ldr	x0, [x20, #0x10]
100a50a20:     	cbz	x0, 0x100a50a38 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x754>
100a50a24:     	str	xzr, [x20, #0x10]
100a50a28:     	ldr	x8, [x0]
100a50a2c:     	subs	x8, x8, #0x1
100a50a30:     	str	x8, [x0]
100a50a34:     	b.eq	0x100a50b00 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x81c>
100a50a38:     	ldr	x8, [x20]
100a50a3c:     	subs	x8, x8, #0x1
100a50a40:     	str	x8, [x20]
100a50a44:     	b.eq	0x100a50b1c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x838>
100a50a48:     	str	xzr, [x20, #0x88]
100a50a4c:     	ldr	x8, [x28]
100a50a50:     	subs	x8, x8, #0x1
100a50a54:     	str	x8, [x28]
100a50a58:     	b.eq	0x100a50b40 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x85c>
100a50a5c:     	ldr	x8, [x27]
100a50a60:     	subs	x8, x8, #0x1
100a50a64:     	str	x8, [x27]
100a50a68:     	ldr	x20, [sp, #0x68]
100a50a6c:     	b.eq	0x100a50b64 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x880>
100a50a70:     	ldr	x8, [x26]
100a50a74:     	subs	x8, x8, #0x1
100a50a78:     	str	x8, [x26]
100a50a7c:     	b.eq	0x100a50b84 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x8a0>
100a50a80:     	ldr	x8, [x25]
100a50a84:     	subs	x8, x8, #0x1
100a50a88:     	str	x8, [x25]
100a50a8c:     	b.eq	0x100a50ba4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x8c0>
100a50a90:     	ldr	x8, [x24]
100a50a94:     	subs	x8, x8, #0x1
100a50a98:     	str	x8, [x24]
100a50a9c:     	b.eq	0x100a50bc4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x8e0>
100a50aa0:     	ldr	x0, [sp, #0x70]
100a50aa4:     	ldr	x8, [x0]
100a50aa8:     	subs	x8, x8, #0x1
100a50aac:     	str	x8, [x0]
100a50ab0:     	b.eq	0x100a50be8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x904>
100a50ab4:     	ldr	x8, [x20]
100a50ab8:     	subs	x8, x8, #0x1
100a50abc:     	str	x8, [x20]
100a50ac0:     	b.eq	0x100a50c04 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x920>
100a50ac4:     	ldr	x8, [x21]
100a50ac8:     	subs	x8, x8, #0x1
100a50acc:     	str	x8, [x21]
100a50ad0:     	b.eq	0x100a50c24 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x940>
100a50ad4:     	ldr	x8, [x19]
100a50ad8:     	subs	x8, x8, #0x1
100a50adc:     	str	x8, [x19]
100a50ae0:     	b.eq	0x100a50c44 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x960>
100a50ae4:     	ldp	x0, x20, [x23, #0x60]
100a50ae8:     	ldr	x19, [x23, #0x70]
100a50aec:     	ldr	q0, [sp, #0x50]
100a50af0:     	str	q0, [x23, #0x60]
100a50af4:     	str	x22, [x23, #0x70]
100a50af8:     	cbnz	x0, 0x100a50c6c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x988>
100a50afc:     	b	0x100a50c88 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x9a4>
100a50b00:     	ldr	x8, [x0, #0x8]
100a50b04:     	ldr	x8, [x8, #0x30]
100a50b08:     	blr	x8
100a50b0c:     	ldr	x8, [x20]
100a50b10:     	subs	x8, x8, #0x1
100a50b14:     	str	x8, [x20]
100a50b18:     	b.ne	0x100a50a48 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x764>
100a50b1c:     	ldr	x8, [x20, #0x8]
100a50b20:     	ldr	x8, [x8, #0x30]
100a50b24:     	mov	x0, x20
100a50b28:     	blr	x8
100a50b2c:     	str	xzr, [x20, #0x88]
100a50b30:     	ldr	x8, [x28]
100a50b34:     	subs	x8, x8, #0x1
100a50b38:     	str	x8, [x28]
100a50b3c:     	b.ne	0x100a50a5c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x778>
100a50b40:     	ldr	x8, [x28, #0x8]
100a50b44:     	ldr	x8, [x8, #0x30]
100a50b48:     	mov	x0, x28
100a50b4c:     	blr	x8
100a50b50:     	ldr	x8, [x27]
100a50b54:     	subs	x8, x8, #0x1
100a50b58:     	str	x8, [x27]
100a50b5c:     	ldr	x20, [sp, #0x68]
100a50b60:     	b.ne	0x100a50a70 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x78c>
100a50b64:     	ldr	x8, [x27, #0x8]
100a50b68:     	ldr	x8, [x8, #0x30]
100a50b6c:     	mov	x0, x27
100a50b70:     	blr	x8
100a50b74:     	ldr	x8, [x26]
100a50b78:     	subs	x8, x8, #0x1
100a50b7c:     	str	x8, [x26]
100a50b80:     	b.ne	0x100a50a80 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x79c>
100a50b84:     	ldr	x8, [x26, #0x8]
100a50b88:     	ldr	x8, [x8, #0x30]
100a50b8c:     	mov	x0, x26
100a50b90:     	blr	x8
100a50b94:     	ldr	x8, [x25]
100a50b98:     	subs	x8, x8, #0x1
100a50b9c:     	str	x8, [x25]
100a50ba0:     	b.ne	0x100a50a90 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x7ac>
100a50ba4:     	ldr	x8, [x25, #0x8]
100a50ba8:     	ldr	x8, [x8, #0x30]
100a50bac:     	mov	x0, x25
100a50bb0:     	blr	x8
100a50bb4:     	ldr	x8, [x24]
100a50bb8:     	subs	x8, x8, #0x1
100a50bbc:     	str	x8, [x24]
100a50bc0:     	b.ne	0x100a50aa0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x7bc>
100a50bc4:     	ldr	x8, [x24, #0x8]
100a50bc8:     	ldr	x8, [x8, #0x30]
100a50bcc:     	mov	x0, x24
100a50bd0:     	blr	x8
100a50bd4:     	ldr	x0, [sp, #0x70]
100a50bd8:     	ldr	x8, [x0]
100a50bdc:     	subs	x8, x8, #0x1
100a50be0:     	str	x8, [x0]
100a50be4:     	b.ne	0x100a50ab4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x7d0>
100a50be8:     	ldr	x8, [x0, #0x8]
100a50bec:     	ldr	x8, [x8, #0x30]
100a50bf0:     	blr	x8
100a50bf4:     	ldr	x8, [x20]
100a50bf8:     	subs	x8, x8, #0x1
100a50bfc:     	str	x8, [x20]
100a50c00:     	b.ne	0x100a50ac4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x7e0>
100a50c04:     	ldr	x8, [x20, #0x8]
100a50c08:     	ldr	x8, [x8, #0x30]
100a50c0c:     	mov	x0, x20
100a50c10:     	blr	x8
100a50c14:     	ldr	x8, [x21]
100a50c18:     	subs	x8, x8, #0x1
100a50c1c:     	str	x8, [x21]
100a50c20:     	b.ne	0x100a50ad4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x7f0>
100a50c24:     	ldr	x8, [x21, #0x8]
100a50c28:     	ldr	x8, [x8, #0x30]
100a50c2c:     	mov	x0, x21
100a50c30:     	blr	x8
100a50c34:     	ldr	x8, [x19]
100a50c38:     	subs	x8, x8, #0x1
100a50c3c:     	str	x8, [x19]
100a50c40:     	b.ne	0x100a50ae4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x800>
100a50c44:     	ldr	x8, [x19, #0x8]
100a50c48:     	ldr	x8, [x8, #0x30]
100a50c4c:     	mov	x0, x19
100a50c50:     	blr	x8
100a50c54:     	ldp	x0, x20, [x23, #0x60]
100a50c58:     	ldr	x19, [x23, #0x70]
100a50c5c:     	ldr	q0, [sp, #0x50]
100a50c60:     	str	q0, [x23, #0x60]
100a50c64:     	str	x22, [x23, #0x70]
100a50c68:     	cbz	x0, 0x100a50c88 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x9a4>
100a50c6c:     	ldr	x8, [x0]
100a50c70:     	subs	x8, x8, #0x1
100a50c74:     	str	x8, [x0]
100a50c78:     	b.ne	0x100a50c88 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x9a4>
100a50c7c:     	ldr	x8, [x0, #0x8]
100a50c80:     	ldr	x8, [x8, #0x30]
100a50c84:     	blr	x8
100a50c88:     	cbz	x20, 0x100a50cac <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x9c8>
100a50c8c:     	ldr	x8, [x20]
100a50c90:     	subs	x8, x8, #0x1
100a50c94:     	str	x8, [x20]
100a50c98:     	b.ne	0x100a50cac <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x9c8>
100a50c9c:     	ldr	x8, [x20, #0x8]
100a50ca0:     	ldr	x8, [x8, #0x30]
100a50ca4:     	mov	x0, x20
100a50ca8:     	blr	x8
100a50cac:     	mov	x0, #0x0                ; =0
100a50cb0:     	cbz	x19, 0x100a50cdc <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x9f8>
100a50cb4:     	ldr	x8, [x19]
100a50cb8:     	subs	x8, x8, #0x1
100a50cbc:     	str	x8, [x19]
100a50cc0:     	b.ne	0x100a50cdc <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x9f8>
100a50cc4:     	ldr	x8, [x19, #0x8]
100a50cc8:     	ldr	x8, [x8, #0x30]
100a50ccc:     	mov	x20, x0
100a50cd0:     	mov	x0, x19
100a50cd4:     	blr	x8
100a50cd8:     	mov	x0, x20
100a50cdc:     	ldur	x8, [x29, #-0x58]
100a50ce0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a50ce4:     	ldr	x9, [x9, #0x10]
100a50ce8:     	ldr	x9, [x9]
100a50cec:     	cmp	x9, x8
100a50cf0:     	b.ne	0x100a51374 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x1090>
100a50cf4:     	ldp	x29, x30, [sp, #0xe0]
100a50cf8:     	ldp	x20, x19, [sp, #0xd0]
100a50cfc:     	ldp	x22, x21, [sp, #0xc0]
100a50d00:     	ldp	x24, x23, [sp, #0xb0]
100a50d04:     	ldp	x26, x25, [sp, #0xa0]
100a50d08:     	ldp	x28, x27, [sp, #0x90]
100a50d0c:     	add	sp, sp, #0xf0
100a50d10:     	ret
100a50d14:     	ldr	x9, [x8, #0x70]
100a50d18:     	cbz	x9, 0x100a50d30 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xa4c>
100a50d1c:     	ldr	x9, [x9]
100a50d20:     	cbz	x9, 0x100a50d30 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xa4c>
100a50d24:     	ldr	x0, [sp, #0x68]
100a50d28:     	blr	x9
100a50d2c:     	b	0x100a50d4c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xa68>
100a50d30:     	ldr	x8, [x8, #0x68]
100a50d34:     	ldr	x21, [sp, #0x68]
100a50d38:     	cbz	x8, 0x100a50d58 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xa74>
100a50d3c:     	ldr	x8, [x8]
100a50d40:     	cbz	x8, 0x100a50d58 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xa74>
100a50d44:     	mov	x0, x21
100a50d48:     	blr	x8
100a50d4c:     	cmp	x0, #0x0
100a50d50:     	ldr	x21, [sp, #0x68]
100a50d54:     	b.le	0x100a50d68 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xa84>
100a50d58:     	ldr	x8, [x21]
100a50d5c:     	add	x8, x8, #0x1
100a50d60:     	str	x8, [x21]
100a50d64:     	b	0x100a50d88 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xaa4>
100a50d68:     	cbnz	x0, 0x100a50e24 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xb40>
100a50d6c:     	stur	x28, [x29, #-0x68]
100a50d70:     	ldr	x8, [x28]
100a50d74:     	add	x8, x8, #0x1
100a50d78:     	str	x8, [x28]
100a50d7c:     	sub	x0, x29, #0x68
100a50d80:     	bl	0x100a514d4 <_MAKE_FUNCTION_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda>
100a50d84:     	mov	x21, x0
100a50d88:     	ldr	x1, [x28, #0x10]
100a50d8c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a50d90:     	ldr	x2, [x8, #0xe90]
100a50d94:     	mov	x0, x23
100a50d98:     	mov	x3, x21
100a50d9c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a50da0:     	mov	x22, x0
100a50da4:     	ldr	x8, [x21]
100a50da8:     	subs	x8, x8, #0x1
100a50dac:     	str	x8, [x21]
100a50db0:     	b.ne	0x100a50dc4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xae0>
100a50db4:     	ldr	x8, [x21, #0x8]
100a50db8:     	ldr	x8, [x8, #0x30]
100a50dbc:     	mov	x0, x21
100a50dc0:     	blr	x8
100a50dc4:     	tbz	w22, #0x0, 0x100a50e24 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xb40>
100a50dc8:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a50dcc:     	ldr	x0, [x8, #0xe78]
100a50dd0:     	bl	0x100a51438 <_LOOKUP_BUILTIN>
100a50dd4:     	mov	x22, x0
100a50dd8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a50ddc:     	add	x8, x8, #0xf78
100a50de0:     	ldr	x8, [x8, #0x18]
100a50de4:     	str	x8, [sp, #0x50]
100a50de8:     	ldr	x21, [sp, #0x60]
100a50dec:     	mov	x0, x21
100a50df0:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a50df4:     	cmp	w0, #0x1
100a50df8:     	b.eq	0x100a50e3c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xb58>
100a50dfc:     	cmn	w0, #0x1
100a50e00:     	b.eq	0x100a50f80 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xc9c>
100a50e04:     	ldr	x1, [x28, #0x10]
100a50e08:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a50e0c:     	ldr	x2, [x8, #0xe98]
100a50e10:     	mov	x0, x23
100a50e14:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a50e18:     	mov	x21, x0
100a50e1c:     	cbnz	x0, 0x100a50e48 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xb64>
100a50e20:     	b	0x100a50f80 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xc9c>
100a50e24:     	ldr	q0, [x23, #0x60]
100a50e28:     	str	q0, [sp, #0x50]
100a50e2c:     	ldr	x21, [x23, #0x70]
100a50e30:     	str	xzr, [x23, #0x70]
100a50e34:     	mov	w1, #0x3b               ; =59
100a50e38:     	b	0x100a50950 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x66c>
100a50e3c:     	ldr	x8, [x21]
100a50e40:     	add	x8, x8, #0x1
100a50e44:     	str	x8, [x21]
100a50e48:     	str	x22, [sp, #0x48]
100a50e4c:     	mov	x0, x21
100a50e50:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100a50e54:     	mov	x22, x0
100a50e58:     	ldr	x8, [x21]
100a50e5c:     	subs	x8, x8, #0x1
100a50e60:     	str	x8, [x21]
100a50e64:     	b.ne	0x100a50e78 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xb94>
100a50e68:     	ldr	x8, [x21, #0x8]
100a50e6c:     	ldr	x8, [x8, #0x30]
100a50e70:     	mov	x0, x21
100a50e74:     	blr	x8
100a50e78:     	cbz	x22, 0x100a50f80 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xc9c>
100a50e7c:     	mov	w8, #0x3e               ; =62
100a50e80:     	str	w8, [x20, #0x28]
100a50e84:     	ldp	x1, x8, [sp, #0x48]
100a50e88:     	stp	x8, x22, [x29, #-0x68]
100a50e8c:     	sub	x2, x29, #0x68
100a50e90:     	mov	x0, x23
100a50e94:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a50e98:     	mov	x21, x0
100a50e9c:     	ldr	x8, [x22]
100a50ea0:     	subs	x8, x8, #0x1
100a50ea4:     	str	x8, [x22]
100a50ea8:     	b.ne	0x100a50ebc <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xbd8>
100a50eac:     	ldr	x8, [x22, #0x8]
100a50eb0:     	ldr	x8, [x8, #0x30]
100a50eb4:     	mov	x0, x22
100a50eb8:     	blr	x8
100a50ebc:     	cbz	x21, 0x100a50f98 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xcb4>
100a50ec0:     	ldr	x1, [x28, #0x10]
100a50ec4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a50ec8:     	ldr	x2, [x8, #0xea0]
100a50ecc:     	mov	x0, x23
100a50ed0:     	mov	x3, x21
100a50ed4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a50ed8:     	mov	x22, x0
100a50edc:     	ldr	x8, [x21]
100a50ee0:     	subs	x8, x8, #0x1
100a50ee4:     	str	x8, [x21]
100a50ee8:     	b.ne	0x100a50efc <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xc18>
100a50eec:     	ldr	x8, [x21, #0x8]
100a50ef0:     	ldr	x8, [x8, #0x30]
100a50ef4:     	mov	x0, x21
100a50ef8:     	blr	x8
100a50efc:     	tbz	w22, #0x0, 0x100a50f98 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xcb4>
100a50f00:     	adrp	x21, 0x10260f000 <__MergedGlobals.122+0x600>
100a50f04:     	add	x21, x21, #0xe78
100a50f08:     	ldr	x0, [x21]
100a50f0c:     	bl	0x100a51438 <_LOOKUP_BUILTIN>
100a50f10:     	str	x0, [sp, #0x50]
100a50f14:     	ldr	x1, [x28, #0x10]
100a50f18:     	ldr	x2, [x21, #0x10]
100a50f1c:     	mov	x0, x23
100a50f20:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a50f24:     	cbz	x0, 0x100a50fb0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xccc>
100a50f28:     	mov	x22, x0
100a50f2c:     	mov	x0, x19
100a50f30:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a50f34:     	cmp	w0, #0x1
100a50f38:     	b.eq	0x100a50fc8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xce4>
100a50f3c:     	cmn	w0, #0x1
100a50f40:     	b.ne	0x100a50fdc <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xcf8>
100a50f44:     	ldr	q0, [x23, #0x60]
100a50f48:     	str	q0, [sp, #0x50]
100a50f4c:     	ldr	x21, [x23, #0x70]
100a50f50:     	stp	xzr, xzr, [x23, #0x68]
100a50f54:     	str	xzr, [x23, #0x60]
100a50f58:     	ldr	x8, [x22]
100a50f5c:     	subs	x8, x8, #0x1
100a50f60:     	str	x8, [x22]
100a50f64:     	b.ne	0x100a50f78 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xc94>
100a50f68:     	ldr	x8, [x22, #0x8]
100a50f6c:     	ldr	x8, [x8, #0x30]
100a50f70:     	mov	x0, x22
100a50f74:     	blr	x8
100a50f78:     	mov	w1, #0x45               ; =69
100a50f7c:     	b	0x100a50954 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x670>
100a50f80:     	ldr	q0, [x23, #0x60]
100a50f84:     	str	q0, [sp, #0x50]
100a50f88:     	ldr	x21, [x23, #0x70]
100a50f8c:     	str	xzr, [x23, #0x70]
100a50f90:     	mov	w1, #0x40               ; =64
100a50f94:     	b	0x100a50950 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x66c>
100a50f98:     	ldr	q0, [x23, #0x60]
100a50f9c:     	str	q0, [sp, #0x50]
100a50fa0:     	ldr	x21, [x23, #0x70]
100a50fa4:     	str	xzr, [x23, #0x70]
100a50fa8:     	mov	w1, #0x3e               ; =62
100a50fac:     	b	0x100a50950 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x66c>
100a50fb0:     	ldr	q0, [x23, #0x60]
100a50fb4:     	str	q0, [sp, #0x50]
100a50fb8:     	ldr	x21, [x23, #0x70]
100a50fbc:     	str	xzr, [x23, #0x70]
100a50fc0:     	mov	w1, #0x43               ; =67
100a50fc4:     	b	0x100a50950 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x66c>
100a50fc8:     	ldr	x8, [x19]
100a50fcc:     	add	x8, x8, #0x1
100a50fd0:     	str	x8, [x19]
100a50fd4:     	mov	x21, x19
100a50fd8:     	b	0x100a50ff8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xd14>
100a50fdc:     	ldr	x1, [x28, #0x10]
100a50fe0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a50fe4:     	ldr	x2, [x8, #0xea8]
100a50fe8:     	mov	x0, x23
100a50fec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a50ff0:     	mov	x21, x0
100a50ff4:     	cbz	x0, 0x100a5120c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xf28>
100a50ff8:     	mov	x0, x21
100a50ffc:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100a51000:     	ldr	x8, [x21]
100a51004:     	subs	x8, x8, #0x1
100a51008:     	str	x8, [x21]
100a5100c:     	b.ne	0x100a51028 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xd44>
100a51010:     	ldr	x8, [x21, #0x8]
100a51014:     	ldr	x8, [x8, #0x30]
100a51018:     	str	x0, [sp, #0x48]
100a5101c:     	mov	x0, x21
100a51020:     	blr	x8
100a51024:     	ldr	x0, [sp, #0x48]
100a51028:     	cbz	x0, 0x100a5107c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xd98>
100a5102c:     	mov	w8, #0x42               ; =66
100a51030:     	str	w8, [x20, #0x28]
100a51034:     	stp	x22, x0, [x29, #-0x68]
100a51038:     	mov	x21, x0
100a5103c:     	sub	x2, x29, #0x68
100a51040:     	mov	x0, x23
100a51044:     	ldr	x1, [sp, #0x50]
100a51048:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a5104c:     	str	x0, [sp, #0x50]
100a51050:     	ldr	x8, [x22]
100a51054:     	subs	x8, x8, #0x1
100a51058:     	str	x8, [x22]
100a5105c:     	b.eq	0x100a510b8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xdd4>
100a51060:     	ldr	x8, [x21]
100a51064:     	subs	x8, x8, #0x1
100a51068:     	str	x8, [x21]
100a5106c:     	b.eq	0x100a510d8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xdf4>
100a51070:     	ldr	x22, [sp, #0x50]
100a51074:     	cbnz	x22, 0x100a510f0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xe0c>
100a51078:     	b	0x100a511f4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xf10>
100a5107c:     	ldr	q0, [x23, #0x60]
100a51080:     	str	q0, [sp, #0x50]
100a51084:     	ldr	x21, [x23, #0x70]
100a51088:     	stp	xzr, xzr, [x23, #0x68]
100a5108c:     	str	xzr, [x23, #0x60]
100a51090:     	ldr	x8, [x22]
100a51094:     	subs	x8, x8, #0x1
100a51098:     	str	x8, [x22]
100a5109c:     	b.ne	0x100a510b0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xdcc>
100a510a0:     	ldr	x8, [x22, #0x8]
100a510a4:     	ldr	x8, [x8, #0x30]
100a510a8:     	mov	x0, x22
100a510ac:     	blr	x8
100a510b0:     	mov	w1, #0x44               ; =68
100a510b4:     	b	0x100a50954 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x670>
100a510b8:     	ldr	x8, [x22, #0x8]
100a510bc:     	ldr	x8, [x8, #0x30]
100a510c0:     	mov	x0, x22
100a510c4:     	blr	x8
100a510c8:     	ldr	x8, [x21]
100a510cc:     	subs	x8, x8, #0x1
100a510d0:     	str	x8, [x21]
100a510d4:     	b.ne	0x100a51070 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xd8c>
100a510d8:     	mov	x0, x21
100a510dc:     	ldr	x8, [x21, #0x8]
100a510e0:     	ldr	x8, [x8, #0x30]
100a510e4:     	blr	x8
100a510e8:     	ldr	x22, [sp, #0x50]
100a510ec:     	cbz	x22, 0x100a511f4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xf10>
100a510f0:     	ldr	x1, [x28, #0x10]
100a510f4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a510f8:     	ldr	x2, [x8, #0xeb0]
100a510fc:     	mov	x0, x23
100a51100:     	mov	x3, x22
100a51104:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a51108:     	mov	x21, x0
100a5110c:     	ldr	x8, [x22]
100a51110:     	subs	x8, x8, #0x1
100a51114:     	str	x8, [x22]
100a51118:     	b.ne	0x100a5112c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xe48>
100a5111c:     	ldr	x0, [sp, #0x50]
100a51120:     	ldr	x8, [x0, #0x8]
100a51124:     	ldr	x8, [x8, #0x30]
100a51128:     	blr	x8
100a5112c:     	tbz	w21, #0x0, 0x100a511f4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xf10>
100a51130:     	ldr	x0, [x23, #0x38]
100a51134:     	bl	0x100a4fbec <_popFrameStack>
100a51138:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5113c:     	ldr	x8, [x8, #0x388]
100a51140:     	ldr	x9, [x8]
100a51144:     	add	x9, x9, #0x1
100a51148:     	str	x9, [x8]
100a5114c:     	ldr	x8, [x28]
100a51150:     	subs	x8, x8, #0x1
100a51154:     	str	x8, [x28]
100a51158:     	b.eq	0x100a51274 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xf90>
100a5115c:     	ldr	x8, [x27]
100a51160:     	subs	x8, x8, #0x1
100a51164:     	str	x8, [x27]
100a51168:     	b.eq	0x100a51294 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xfb0>
100a5116c:     	ldr	x8, [x26]
100a51170:     	subs	x8, x8, #0x1
100a51174:     	str	x8, [x26]
100a51178:     	b.eq	0x100a512b4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xfd0>
100a5117c:     	ldr	x8, [x25]
100a51180:     	subs	x8, x8, #0x1
100a51184:     	str	x8, [x25]
100a51188:     	b.eq	0x100a512d4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xff0>
100a5118c:     	ldr	x8, [x24]
100a51190:     	subs	x8, x8, #0x1
100a51194:     	str	x8, [x24]
100a51198:     	b.eq	0x100a512f4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x1010>
100a5119c:     	ldr	x9, [sp, #0x70]
100a511a0:     	ldr	x8, [x9]
100a511a4:     	subs	x8, x8, #0x1
100a511a8:     	str	x8, [x9]
100a511ac:     	b.eq	0x100a51318 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x1034>
100a511b0:     	ldr	x9, [sp, #0x68]
100a511b4:     	ldr	x8, [x9]
100a511b8:     	subs	x8, x8, #0x1
100a511bc:     	str	x8, [x9]
100a511c0:     	b.eq	0x100a5133c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x1058>
100a511c4:     	ldr	x9, [sp, #0x60]
100a511c8:     	ldr	x8, [x9]
100a511cc:     	subs	x8, x8, #0x1
100a511d0:     	str	x8, [x9]
100a511d4:     	b.eq	0x100a51360 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x107c>
100a511d8:     	ldr	x8, [x19]
100a511dc:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a511e0:     	ldr	x0, [x0, #0x388]
100a511e4:     	subs	x8, x8, #0x1
100a511e8:     	str	x8, [x19]
100a511ec:     	b.ne	0x100a50cdc <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x9f8>
100a511f0:     	b	0x100a50cc4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x9e0>
100a511f4:     	ldr	q0, [x23, #0x60]
100a511f8:     	str	q0, [sp, #0x50]
100a511fc:     	ldr	x21, [x23, #0x70]
100a51200:     	str	xzr, [x23, #0x70]
100a51204:     	mov	w1, #0x42               ; =66
100a51208:     	b	0x100a50950 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x66c>
100a5120c:     	ldr	q0, [x23, #0x60]
100a51210:     	str	q0, [sp, #0x50]
100a51214:     	ldr	x21, [x23, #0x70]
100a51218:     	stp	xzr, xzr, [x23, #0x68]
100a5121c:     	str	xzr, [x23, #0x60]
100a51220:     	ldr	x8, [x22]
100a51224:     	subs	x8, x8, #0x1
100a51228:     	str	x8, [x22]
100a5122c:     	b.eq	0x100a5125c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xf78>
100a51230:     	mov	w1, #0x46               ; =70
100a51234:     	b	0x100a50954 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x670>
100a51238:     	sub	x3, x29, #0x68
100a5123c:     	mov	x0, x22
100a51240:     	mov	x1, x21
100a51244:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100a51248:     	ldur	x8, [x29, #-0x68]
100a5124c:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a51250:     	ldr	x10, [x10, #0x3a0]
100a51254:     	cbnz	x8, 0x100a50758 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x474>
100a51258:     	bl	0x1024b11d8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__.cold.1>
100a5125c:     	ldr	x8, [x22, #0x8]
100a51260:     	ldr	x8, [x8, #0x30]
100a51264:     	mov	x0, x22
100a51268:     	blr	x8
100a5126c:     	mov	w1, #0x46               ; =70
100a51270:     	b	0x100a50954 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0x670>
100a51274:     	ldr	x8, [x28, #0x8]
100a51278:     	ldr	x8, [x8, #0x30]
100a5127c:     	mov	x0, x28
100a51280:     	blr	x8
100a51284:     	ldr	x8, [x27]
100a51288:     	subs	x8, x8, #0x1
100a5128c:     	str	x8, [x27]
100a51290:     	b.ne	0x100a5116c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xe88>
100a51294:     	ldr	x8, [x27, #0x8]
100a51298:     	ldr	x8, [x8, #0x30]
100a5129c:     	mov	x0, x27
100a512a0:     	blr	x8
100a512a4:     	ldr	x8, [x26]
100a512a8:     	subs	x8, x8, #0x1
100a512ac:     	str	x8, [x26]
100a512b0:     	b.ne	0x100a5117c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xe98>
100a512b4:     	ldr	x8, [x26, #0x8]
100a512b8:     	ldr	x8, [x8, #0x30]
100a512bc:     	mov	x0, x26
100a512c0:     	blr	x8
100a512c4:     	ldr	x8, [x25]
100a512c8:     	subs	x8, x8, #0x1
100a512cc:     	str	x8, [x25]
100a512d0:     	b.ne	0x100a5118c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xea8>
100a512d4:     	ldr	x8, [x25, #0x8]
100a512d8:     	ldr	x8, [x8, #0x30]
100a512dc:     	mov	x0, x25
100a512e0:     	blr	x8
100a512e4:     	ldr	x8, [x24]
100a512e8:     	subs	x8, x8, #0x1
100a512ec:     	str	x8, [x24]
100a512f0:     	b.ne	0x100a5119c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xeb8>
100a512f4:     	ldr	x8, [x24, #0x8]
100a512f8:     	ldr	x8, [x8, #0x30]
100a512fc:     	mov	x0, x24
100a51300:     	blr	x8
100a51304:     	ldr	x9, [sp, #0x70]
100a51308:     	ldr	x8, [x9]
100a5130c:     	subs	x8, x8, #0x1
100a51310:     	str	x8, [x9]
100a51314:     	b.ne	0x100a511b0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xecc>
100a51318:     	ldr	x0, [sp, #0x70]
100a5131c:     	ldr	x8, [x0, #0x8]
100a51320:     	ldr	x8, [x8, #0x30]
100a51324:     	blr	x8
100a51328:     	ldr	x9, [sp, #0x68]
100a5132c:     	ldr	x8, [x9]
100a51330:     	subs	x8, x8, #0x1
100a51334:     	str	x8, [x9]
100a51338:     	b.ne	0x100a511c4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xee0>
100a5133c:     	ldr	x0, [sp, #0x68]
100a51340:     	ldr	x8, [x0, #0x8]
100a51344:     	ldr	x8, [x8, #0x30]
100a51348:     	blr	x8
100a5134c:     	ldr	x9, [sp, #0x60]
100a51350:     	ldr	x8, [x9]
100a51354:     	subs	x8, x8, #0x1
100a51358:     	str	x8, [x9]
100a5135c:     	b.ne	0x100a511d8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xef4>
100a51360:     	ldr	x0, [sp, #0x60]
100a51364:     	ldr	x8, [x0, #0x8]
100a51368:     	ldr	x8, [x8, #0x30]
100a5136c:     	blr	x8
100a51370:     	b	0x100a511d8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__+0xef4>
100a51374:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100a51528 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda>:
100a51528:     	sub	sp, sp, #0x90
100a5152c:     	stp	x26, x25, [sp, #0x40]
100a51530:     	stp	x24, x23, [sp, #0x50]
100a51534:     	stp	x22, x21, [sp, #0x60]
100a51538:     	stp	x20, x19, [sp, #0x70]
100a5153c:     	stp	x29, x30, [sp, #0x80]
100a51540:     	add	x29, sp, #0x80
100a51544:     	mov	x20, x1
100a51548:     	mov	x19, x0
100a5154c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a51550:     	ldr	x8, [x8, #0x10]
100a51554:     	ldr	x8, [x8]
100a51558:     	str	x8, [sp, #0x38]
100a5155c:     	stp	xzr, xzr, [sp, #0x10]
100a51560:     	str	xzr, [sp, #0x20]
100a51564:     	adrp	x25, 0x10260f000 <__MergedGlobals.122+0x600>
100a51568:     	ldr	x21, [x25, #0xd88]
100a5156c:     	cbz	x21, 0x100a515ac <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x84>
100a51570:     	ldr	x8, [x21]
100a51574:     	cmp	x8, #0x2
100a51578:     	b.lt	0x100a51588 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x60>
100a5157c:     	sub	x8, x8, #0x1
100a51580:     	str	x8, [x21]
100a51584:     	b	0x100a515ac <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x84>
100a51588:     	ldr	x9, [x21, #0x10]
100a5158c:     	cbz	x9, 0x100a515d4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0xac>
100a51590:     	subs	x8, x8, #0x1
100a51594:     	str	x8, [x21]
100a51598:     	b.ne	0x100a515ac <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x84>
100a5159c:     	ldr	x8, [x21, #0x8]
100a515a0:     	ldr	x8, [x8, #0x30]
100a515a4:     	mov	x0, x21
100a515a8:     	blr	x8
100a515ac:     	adrp	x22, 0x10260f000 <__MergedGlobals.122+0x600>
100a515b0:     	add	x22, x22, #0xcf0
100a515b4:     	ldr	x1, [x22]
100a515b8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a515bc:     	ldr	x2, [x8, #0xc10]
100a515c0:     	mov	x0, x19
100a515c4:     	mov	w3, #0x8                ; =8
100a515c8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a515cc:     	mov	x21, x0
100a515d0:     	str	x0, [x22, #0x98]
100a515d4:     	ldr	x9, [x19, #0x38]
100a515d8:     	add	x10, x21, #0x58
100a515dc:     	ldr	x8, [x9, #0x8]
100a515e0:     	str	x8, [x21, #0x88]
100a515e4:     	str	x10, [x9, #0x8]
100a515e8:     	cbz	x8, 0x100a51634 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x10c>
100a515ec:     	ldrb	w9, [x8, #0x45]
100a515f0:     	cmp	w9, #0x1
100a515f4:     	b.eq	0x100a51614 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0xec>
100a515f8:     	ldr	x9, [x8, #0x38]
100a515fc:     	ldr	x10, [x8, #0x20]
100a51600:     	ldrsw	x11, [x10, #0xa8]
100a51604:     	add	x10, x10, x11, lsl #1
100a51608:     	add	x10, x10, #0xb8
100a5160c:     	cmp	x9, x10
100a51610:     	b.lo	0x100a51634 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x10c>
100a51614:     	ldr	x9, [x21, #0x80]
100a51618:     	cbz	x9, 0x100a51634 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x10c>
100a5161c:     	ldr	x8, [x8, #0x28]
100a51620:     	str	x8, [x9, #0x10]
100a51624:     	cbz	x8, 0x100a51634 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x10c>
100a51628:     	ldr	x9, [x8]
100a5162c:     	add	x9, x9, #0x1
100a51630:     	str	x9, [x8]
100a51634:     	str	wzr, [x21, #0x40]
100a51638:     	ldr	x8, [x21]
100a5163c:     	add	x8, x8, #0x1
100a51640:     	str	x8, [x21]
100a51644:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
100a51648:     	mov	x1, x0
100a5164c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a51650:     	ldr	x2, [x8, #0xeb8]
100a51654:     	mov	x0, x19
100a51658:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5165c:     	cbz	x0, 0x100a51ac8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x5a0>
100a51660:     	mov	x22, x0
100a51664:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a51668:     	ldr	x0, [x8, #0xc18]
100a5166c:     	ldr	x23, [x0, #0x20]
100a51670:     	ldrb	w8, [x23, #0xa]
100a51674:     	cbz	w8, 0x100a51734 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x20c>
100a51678:     	ldr	w8, [x23, #0xc]
100a5167c:     	cbz	w8, 0x100a516a0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x178>
100a51680:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a51684:     	ldr	w10, [x9, #0xc98]
100a51688:     	cmp	w8, w10
100a5168c:     	b.ne	0x100a516c4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x19c>
100a51690:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a51694:     	ldr	x0, [x8, #0xd90]
100a51698:     	tbz	x0, #0x3f, 0x100a516e8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x1c0>
100a5169c:     	b	0x100a51748 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x220>
100a516a0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a516a4:     	ldr	w8, [x9, #0xc94]
100a516a8:     	add	w10, w8, #0x1
100a516ac:     	str	w10, [x9, #0xc94]
100a516b0:     	str	w8, [x23, #0xc]
100a516b4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a516b8:     	ldr	w10, [x9, #0xc98]
100a516bc:     	cmp	w8, w10
100a516c0:     	b.eq	0x100a51690 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x168>
100a516c4:     	str	w8, [x9, #0xc98]
100a516c8:     	adrp	x24, 0x10260f000 <__MergedGlobals.122+0x600>
100a516cc:     	add	x24, x24, #0xd90
100a516d0:     	ldr	x1, [x24, #0x130]
100a516d4:     	ldr	x2, [x1, #0x18]
100a516d8:     	mov	x0, x23
100a516dc:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a516e0:     	str	x0, [x24]
100a516e4:     	tbnz	x0, #0x3f, 0x100a51748 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x220>
100a516e8:     	ldrb	w8, [x23, #0x9]
100a516ec:     	mov	w9, #0x1                ; =1
100a516f0:     	lsl	x8, x9, x8
100a516f4:     	add	x8, x23, x8
100a516f8:     	add	x24, x8, #0x20
100a516fc:     	add	x8, x24, x0, lsl #4
100a51700:     	ldr	x1, [x8, #0x8]
100a51704:     	cbnz	x1, 0x100a517b4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x28c>
100a51708:     	adrp	x26, 0x10260f000 <__MergedGlobals.122+0x600>
100a5170c:     	add	x26, x26, #0xd90
100a51710:     	ldr	x1, [x26, #0x130]
100a51714:     	ldr	x2, [x1, #0x18]
100a51718:     	mov	x0, x23
100a5171c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a51720:     	str	x0, [x26]
100a51724:     	tbnz	x0, #0x3f, 0x100a51748 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x220>
100a51728:     	add	x8, x24, x0, lsl #4
100a5172c:     	ldr	x1, [x8, #0x8]
100a51730:     	b	0x100a51744 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x21c>
100a51734:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a51738:     	ldr	x1, [x8, #0xec0]
100a5173c:     	bl	0x100a4f8a4 <_GET_STRING_DICT_VALUE>
100a51740:     	mov	x1, x0
100a51744:     	cbnz	x1, 0x100a517b4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x28c>
100a51748:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a5174c:     	add	x8, x8, #0x390
100a51750:     	ldr	x0, [x8]
100a51754:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a51758:     	ldr	x1, [x8, #0xec0]
100a5175c:     	ldr	x2, [x1, #0x18]
100a51760:     	cmn	x2, #0x1
100a51764:     	b.ne	0x100a51790 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x268>
100a51768:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5176c:     	ldr	x8, [x8, #0x2c0]
100a51770:     	ldr	x8, [x8, #0x78]
100a51774:     	mov	x23, x0
100a51778:     	mov	x0, x1
100a5177c:     	mov	x24, x1
100a51780:     	blr	x8
100a51784:     	mov	x1, x24
100a51788:     	mov	x2, x0
100a5178c:     	mov	x0, x23
100a51790:     	ldr	x8, [x0, #0x20]
100a51794:     	ldrb	w8, [x8, #0xa]
100a51798:     	cbz	w8, 0x100a51b1c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x5f4>
100a5179c:     	add	x3, sp, #0x28
100a517a0:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100a517a4:     	ldr	x8, [sp, #0x28]
100a517a8:     	cbz	x8, 0x100a51b2c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x604>
100a517ac:     	ldr	x1, [x8]
100a517b0:     	cbz	x1, 0x100a51b2c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x604>
100a517b4:     	mov	w8, #0x3c               ; =60
100a517b8:     	str	w8, [x21, #0x28]
100a517bc:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a517c0:     	ldr	x2, [x8, #0xec8]
100a517c4:     	mov	x0, x19
100a517c8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a517cc:     	cbz	x0, 0x100a518c0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x398>
100a517d0:     	mov	x23, x0
100a517d4:     	ldr	x8, [x20, #0xd8]
100a517d8:     	ldr	x1, [x8, #0x10]
100a517dc:     	cbz	x1, 0x100a518f8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x3d0>
100a517e0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a517e4:     	ldr	x2, [x8, #0xed8]
100a517e8:     	mov	x0, x19
100a517ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a517f0:     	cbz	x0, 0x100a51a04 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x4dc>
100a517f4:     	mov	x24, x0
100a517f8:     	mov	w8, #0x3c               ; =60
100a517fc:     	str	w8, [x21, #0x28]
100a51800:     	stp	x23, x0, [sp, #0x28]
100a51804:     	add	x2, sp, #0x28
100a51808:     	mov	x0, x19
100a5180c:     	mov	x1, x22
100a51810:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a51814:     	ldr	x8, [x22]
100a51818:     	subs	x8, x8, #0x1
100a5181c:     	str	x8, [x22]
100a51820:     	mov	x26, x0
100a51824:     	b.eq	0x100a51a68 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x540>
100a51828:     	ldr	x8, [x23]
100a5182c:     	subs	x8, x8, #0x1
100a51830:     	str	x8, [x23]
100a51834:     	b.eq	0x100a51a8c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x564>
100a51838:     	ldr	x8, [x24]
100a5183c:     	subs	x8, x8, #0x1
100a51840:     	str	x8, [x24]
100a51844:     	b.eq	0x100a51ab0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x588>
100a51848:     	cbz	x0, 0x100a51ac8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x5a0>
100a5184c:     	ldr	x8, [x19, #0x38]
100a51850:     	ldr	x9, [x8, #0x8]
100a51854:     	ldp	x19, x9, [x9, #0x28]
100a51858:     	str	x9, [x8, #0x8]
100a5185c:     	mov	w8, #-0x1               ; =-1
100a51860:     	str	w8, [x19, #0x40]
100a51864:     	ldr	x8, [x19, #0x10]
100a51868:     	cbz	x8, 0x100a51894 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x36c>
100a5186c:     	str	xzr, [x19, #0x10]
100a51870:     	ldr	x9, [x8]
100a51874:     	subs	x9, x9, #0x1
100a51878:     	str	x9, [x8]
100a5187c:     	b.ne	0x100a51894 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x36c>
100a51880:     	ldr	x9, [x8, #0x8]
100a51884:     	ldr	x9, [x9, #0x30]
100a51888:     	mov	x0, x8
100a5188c:     	blr	x9
100a51890:     	mov	x0, x26
100a51894:     	ldr	x8, [x19]
100a51898:     	subs	x8, x8, #0x1
100a5189c:     	str	x8, [x19]
100a518a0:     	b.ne	0x100a518b8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x390>
100a518a4:     	ldr	x8, [x19, #0x8]
100a518a8:     	ldr	x8, [x8, #0x30]
100a518ac:     	mov	x0, x19
100a518b0:     	blr	x8
100a518b4:     	mov	x0, x26
100a518b8:     	str	xzr, [x19, #0x88]
100a518bc:     	b	0x100a51ca4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x77c>
100a518c0:     	ldr	q0, [x19, #0x60]
100a518c4:     	str	q0, [sp, #0x10]
100a518c8:     	ldr	x8, [x19, #0x70]
100a518cc:     	str	x8, [sp, #0x20]
100a518d0:     	stp	xzr, xzr, [x19, #0x68]
100a518d4:     	str	xzr, [x19, #0x60]
100a518d8:     	ldr	x8, [x22]
100a518dc:     	subs	x8, x8, #0x1
100a518e0:     	str	x8, [x22]
100a518e4:     	b.ne	0x100a51ae0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x5b8>
100a518e8:     	ldr	x8, [x22, #0x8]
100a518ec:     	ldr	x8, [x8, #0x30]
100a518f0:     	mov	x0, x22
100a518f4:     	b	0x100a51a58 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x530>
100a518f8:     	ldr	x8, [x22]
100a518fc:     	subs	x8, x8, #0x1
100a51900:     	str	x8, [x22]
100a51904:     	b.ne	0x100a51918 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x3f0>
100a51908:     	ldr	x8, [x22, #0x8]
100a5190c:     	ldr	x8, [x8, #0x30]
100a51910:     	mov	x0, x22
100a51914:     	blr	x8
100a51918:     	ldr	x8, [x23]
100a5191c:     	subs	x8, x8, #0x1
100a51920:     	str	x8, [x23]
100a51924:     	b.ne	0x100a51938 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x410>
100a51928:     	ldr	x8, [x23, #0x8]
100a5192c:     	ldr	x8, [x8, #0x30]
100a51930:     	mov	x0, x23
100a51934:     	blr	x8
100a51938:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5193c:     	ldr	x2, [x8, #0xed0]
100a51940:     	add	x1, sp, #0x10
100a51944:     	mov	x0, x19
100a51948:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100a5194c:     	ldr	x8, [sp, #0x10]
100a51950:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a51954:     	ldr	x24, [x24, #0x388]
100a51958:     	cmp	x8, x24
100a5195c:     	b.eq	0x100a5197c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x454>
100a51960:     	cbz	x8, 0x100a5197c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x454>
100a51964:     	add	x8, sp, #0x10
100a51968:     	add	x1, sp, #0x10
100a5196c:     	orr	x2, x8, #0x8
100a51970:     	add	x3, x8, #0x10
100a51974:     	mov	x0, x19
100a51978:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a5197c:     	ldr	x22, [sp, #0x18]
100a51980:     	ldr	x23, [x19, #0x140]
100a51984:     	cmp	x23, x22
100a51988:     	b.eq	0x100a51ae0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x5b8>
100a5198c:     	cbz	x23, 0x100a51ae0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x5b8>
100a51990:     	cmp	x23, x24
100a51994:     	b.eq	0x100a51ae0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x5b8>
100a51998:     	mov	x0, x23
100a5199c:     	mov	x8, x0
100a519a0:     	ldr	x0, [x0, #0x30]
100a519a4:     	cbz	x0, 0x100a519d0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x4a8>
100a519a8:     	cmp	x0, x22
100a519ac:     	b.ne	0x100a5199c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x474>
100a519b0:     	str	xzr, [x8, #0x30]
100a519b4:     	ldr	x8, [x0]
100a519b8:     	subs	x8, x8, #0x1
100a519bc:     	str	x8, [x0]
100a519c0:     	b.ne	0x100a519d0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x4a8>
100a519c4:     	ldr	x8, [x0, #0x8]
100a519c8:     	ldr	x8, [x8, #0x30]
100a519cc:     	blr	x8
100a519d0:     	ldr	x8, [x23]
100a519d4:     	add	x8, x8, #0x1
100a519d8:     	str	x8, [x23]
100a519dc:     	ldr	x0, [x22, #0x30]
100a519e0:     	str	x23, [x22, #0x30]
100a519e4:     	cbz	x0, 0x100a51ae0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x5b8>
100a519e8:     	ldr	x8, [x0]
100a519ec:     	subs	x8, x8, #0x1
100a519f0:     	str	x8, [x0]
100a519f4:     	b.ne	0x100a51ae0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x5b8>
100a519f8:     	ldr	x8, [x0, #0x8]
100a519fc:     	ldr	x8, [x8, #0x30]
100a51a00:     	b	0x100a51a58 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x530>
100a51a04:     	ldr	q0, [x19, #0x60]
100a51a08:     	str	q0, [sp, #0x10]
100a51a0c:     	ldr	x8, [x19, #0x70]
100a51a10:     	str	x8, [sp, #0x20]
100a51a14:     	stp	xzr, xzr, [x19, #0x68]
100a51a18:     	str	xzr, [x19, #0x60]
100a51a1c:     	ldr	x8, [x22]
100a51a20:     	subs	x8, x8, #0x1
100a51a24:     	str	x8, [x22]
100a51a28:     	b.ne	0x100a51a3c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x514>
100a51a2c:     	ldr	x8, [x22, #0x8]
100a51a30:     	ldr	x8, [x8, #0x30]
100a51a34:     	mov	x0, x22
100a51a38:     	blr	x8
100a51a3c:     	ldr	x8, [x23]
100a51a40:     	subs	x8, x8, #0x1
100a51a44:     	str	x8, [x23]
100a51a48:     	b.ne	0x100a51ae0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x5b8>
100a51a4c:     	ldr	x8, [x23, #0x8]
100a51a50:     	ldr	x8, [x8, #0x30]
100a51a54:     	mov	x0, x23
100a51a58:     	blr	x8
100a51a5c:     	ldr	x22, [sp, #0x20]
100a51a60:     	cbnz	x22, 0x100a51ae8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x5c0>
100a51a64:     	b	0x100a51b44 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x61c>
100a51a68:     	ldr	x8, [x22, #0x8]
100a51a6c:     	ldr	x8, [x8, #0x30]
100a51a70:     	mov	x0, x22
100a51a74:     	blr	x8
100a51a78:     	mov	x0, x26
100a51a7c:     	ldr	x8, [x23]
100a51a80:     	subs	x8, x8, #0x1
100a51a84:     	str	x8, [x23]
100a51a88:     	b.ne	0x100a51838 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x310>
100a51a8c:     	ldr	x8, [x23, #0x8]
100a51a90:     	ldr	x8, [x8, #0x30]
100a51a94:     	mov	x0, x23
100a51a98:     	blr	x8
100a51a9c:     	mov	x0, x26
100a51aa0:     	ldr	x8, [x24]
100a51aa4:     	subs	x8, x8, #0x1
100a51aa8:     	str	x8, [x24]
100a51aac:     	b.ne	0x100a51848 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x320>
100a51ab0:     	ldr	x8, [x24, #0x8]
100a51ab4:     	ldr	x8, [x8, #0x30]
100a51ab8:     	mov	x0, x24
100a51abc:     	blr	x8
100a51ac0:     	mov	x0, x26
100a51ac4:     	cbnz	x26, 0x100a5184c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x324>
100a51ac8:     	ldr	q0, [x19, #0x60]
100a51acc:     	str	q0, [sp, #0x10]
100a51ad0:     	ldr	x8, [x19, #0x70]
100a51ad4:     	str	x8, [sp, #0x20]
100a51ad8:     	stp	xzr, xzr, [x19, #0x68]
100a51adc:     	str	xzr, [x19, #0x60]
100a51ae0:     	ldr	x22, [sp, #0x20]
100a51ae4:     	cbz	x22, 0x100a51b44 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x61c>
100a51ae8:     	ldr	x8, [x22, #0x18]
100a51aec:     	cmp	x8, x21
100a51af0:     	b.eq	0x100a51b84 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x65c>
100a51af4:     	mov	x0, x21
100a51af8:     	mov	w1, #0x3c               ; =60
100a51afc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a51b00:     	str	x22, [x0, #0x10]
100a51b04:     	ldr	x8, [x22]
100a51b08:     	add	x8, x8, #0x1
100a51b0c:     	str	x8, [x22]
100a51b10:     	ldr	x8, [sp, #0x20]
100a51b14:     	cbnz	x8, 0x100a51b58 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x630>
100a51b18:     	b	0x100a51b80 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x658>
100a51b1c:     	add	x3, sp, #0x28
100a51b20:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100a51b24:     	ldr	x8, [sp, #0x28]
100a51b28:     	cbnz	x8, 0x100a517ac <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x284>
100a51b2c:     	add	x1, sp, #0x10
100a51b30:     	mov	x0, x19
100a51b34:     	mov	x2, x22
100a51b38:     	bl	0x1024b1200 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda.cold.1>
100a51b3c:     	ldr	x22, [sp, #0x20]
100a51b40:     	cbnz	x22, 0x100a51ae8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x5c0>
100a51b44:     	mov	x0, x21
100a51b48:     	mov	w1, #0x3c               ; =60
100a51b4c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a51b50:     	ldr	x8, [sp, #0x20]
100a51b54:     	cbz	x8, 0x100a51b80 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x658>
100a51b58:     	ldr	x9, [x8]
100a51b5c:     	subs	x9, x9, #0x1
100a51b60:     	str	x9, [x8]
100a51b64:     	b.ne	0x100a51b80 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x658>
100a51b68:     	ldr	x9, [x8, #0x8]
100a51b6c:     	ldr	x9, [x9, #0x30]
100a51b70:     	mov	x22, x0
100a51b74:     	mov	x0, x8
100a51b78:     	blr	x9
100a51b7c:     	mov	x0, x22
100a51b80:     	str	x0, [sp, #0x20]
100a51b84:     	ldr	x8, [x20, #0xd8]
100a51b88:     	str	x8, [sp]
100a51b8c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a51b90:     	add	x1, x1, #0x934
100a51b94:     	mov	x0, x21
100a51b98:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a51b9c:     	ldr	x0, [x25, #0xd88]
100a51ba0:     	cmp	x21, x0
100a51ba4:     	b.ne	0x100a51bc8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x6a0>
100a51ba8:     	ldr	x8, [x0]
100a51bac:     	subs	x8, x8, #0x1
100a51bb0:     	str	x8, [x0]
100a51bb4:     	b.ne	0x100a51bc4 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x69c>
100a51bb8:     	ldr	x8, [x0, #0x8]
100a51bbc:     	ldr	x8, [x8, #0x30]
100a51bc0:     	blr	x8
100a51bc4:     	str	xzr, [x25, #0xd88]
100a51bc8:     	ldr	x8, [x19, #0x38]
100a51bcc:     	ldr	x9, [x8, #0x8]
100a51bd0:     	ldp	x20, x9, [x9, #0x28]
100a51bd4:     	str	x9, [x8, #0x8]
100a51bd8:     	mov	w8, #-0x1               ; =-1
100a51bdc:     	str	w8, [x20, #0x40]
100a51be0:     	ldr	x0, [x20, #0x10]
100a51be4:     	cbz	x0, 0x100a51bfc <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x6d4>
100a51be8:     	str	xzr, [x20, #0x10]
100a51bec:     	ldr	x8, [x0]
100a51bf0:     	subs	x8, x8, #0x1
100a51bf4:     	str	x8, [x0]
100a51bf8:     	b.eq	0x100a51cd8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x7b0>
100a51bfc:     	ldr	x8, [x20]
100a51c00:     	subs	x8, x8, #0x1
100a51c04:     	str	x8, [x20]
100a51c08:     	b.ne	0x100a51c1c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x6f4>
100a51c0c:     	ldr	x8, [x20, #0x8]
100a51c10:     	ldr	x8, [x8, #0x30]
100a51c14:     	mov	x0, x20
100a51c18:     	blr	x8
100a51c1c:     	str	xzr, [x20, #0x88]
100a51c20:     	ldr	x8, [sp, #0x20]
100a51c24:     	ldp	x0, x21, [x19, #0x60]
100a51c28:     	ldr	x20, [x19, #0x70]
100a51c2c:     	ldr	q0, [sp, #0x10]
100a51c30:     	str	q0, [x19, #0x60]
100a51c34:     	str	x8, [x19, #0x70]
100a51c38:     	cbz	x0, 0x100a51c58 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x730>
100a51c3c:     	ldr	x8, [x0]
100a51c40:     	subs	x8, x8, #0x1
100a51c44:     	str	x8, [x0]
100a51c48:     	b.ne	0x100a51c58 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x730>
100a51c4c:     	ldr	x8, [x0, #0x8]
100a51c50:     	ldr	x8, [x8, #0x30]
100a51c54:     	blr	x8
100a51c58:     	cbz	x21, 0x100a51c7c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x754>
100a51c5c:     	ldr	x8, [x21]
100a51c60:     	subs	x8, x8, #0x1
100a51c64:     	str	x8, [x21]
100a51c68:     	b.ne	0x100a51c7c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x754>
100a51c6c:     	ldr	x8, [x21, #0x8]
100a51c70:     	ldr	x8, [x8, #0x30]
100a51c74:     	mov	x0, x21
100a51c78:     	blr	x8
100a51c7c:     	cbz	x20, 0x100a51ca0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x778>
100a51c80:     	ldr	x8, [x20]
100a51c84:     	subs	x8, x8, #0x1
100a51c88:     	str	x8, [x20]
100a51c8c:     	b.ne	0x100a51ca0 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x778>
100a51c90:     	ldr	x8, [x20, #0x8]
100a51c94:     	ldr	x8, [x8, #0x30]
100a51c98:     	mov	x0, x20
100a51c9c:     	blr	x8
100a51ca0:     	mov	x0, #0x0                ; =0
100a51ca4:     	ldr	x8, [sp, #0x38]
100a51ca8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a51cac:     	ldr	x9, [x9, #0x10]
100a51cb0:     	ldr	x9, [x9]
100a51cb4:     	cmp	x9, x8
100a51cb8:     	b.ne	0x100a51cf8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x7d0>
100a51cbc:     	ldp	x29, x30, [sp, #0x80]
100a51cc0:     	ldp	x20, x19, [sp, #0x70]
100a51cc4:     	ldp	x22, x21, [sp, #0x60]
100a51cc8:     	ldp	x24, x23, [sp, #0x50]
100a51ccc:     	ldp	x26, x25, [sp, #0x40]
100a51cd0:     	add	sp, sp, #0x90
100a51cd4:     	ret
100a51cd8:     	ldr	x8, [x0, #0x8]
100a51cdc:     	ldr	x8, [x8, #0x30]
100a51ce0:     	blr	x8
100a51ce4:     	ldr	x8, [x20]
100a51ce8:     	subs	x8, x8, #0x1
100a51cec:     	str	x8, [x20]
100a51cf0:     	b.ne	0x100a51c1c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x6f4>
100a51cf4:     	b	0x100a51c0c <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda+0x6e4>
100a51cf8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100a51dcc <_impl_backend$services$desktop_bridge_route_service$$$function__2__json_ok>:
100a51dcc:     	stp	x24, x23, [sp, #-0x40]!
100a51dd0:     	stp	x22, x21, [sp, #0x10]
100a51dd4:     	stp	x20, x19, [sp, #0x20]
100a51dd8:     	stp	x29, x30, [sp, #0x30]
100a51ddc:     	add	x29, sp, #0x30
100a51de0:     	ldr	x19, [x2]
100a51de4:     	adrp	x23, 0x10260f000 <__MergedGlobals.122+0x600>
100a51de8:     	add	x23, x23, #0xee0
100a51dec:     	ldp	x21, x22, [x23]
100a51df0:     	mov	w0, #0x2                ; =2
100a51df4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a51df8:     	mov	x20, x0
100a51dfc:     	mov	x1, x21
100a51e00:     	mov	x2, x22
100a51e04:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a51e08:     	ldr	x1, [x23, #0x10]
100a51e0c:     	mov	x0, x20
100a51e10:     	mov	x2, x19
100a51e14:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a51e18:     	ldr	x8, [x19]
100a51e1c:     	subs	x8, x8, #0x1
100a51e20:     	str	x8, [x19]
100a51e24:     	b.eq	0x100a51e40 <_impl_backend$services$desktop_bridge_route_service$$$function__2__json_ok+0x74>
100a51e28:     	mov	x0, x20
100a51e2c:     	ldp	x29, x30, [sp, #0x30]
100a51e30:     	ldp	x20, x19, [sp, #0x20]
100a51e34:     	ldp	x22, x21, [sp, #0x10]
100a51e38:     	ldp	x24, x23, [sp], #0x40
100a51e3c:     	ret
100a51e40:     	ldr	x8, [x19, #0x8]
100a51e44:     	ldr	x8, [x8, #0x30]
100a51e48:     	mov	x0, x19
100a51e4c:     	blr	x8
100a51e50:     	mov	x0, x20
100a51e54:     	ldp	x29, x30, [sp, #0x30]
100a51e58:     	ldp	x20, x19, [sp, #0x20]
100a51e5c:     	ldp	x22, x21, [sp, #0x10]
100a51e60:     	ldp	x24, x23, [sp], #0x40
100a51e64:     	ret

0000000100a51e68 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err>:
100a51e68:     	sub	sp, sp, #0x80
100a51e6c:     	stp	x28, x27, [sp, #0x20]
100a51e70:     	stp	x26, x25, [sp, #0x30]
100a51e74:     	stp	x24, x23, [sp, #0x40]
100a51e78:     	stp	x22, x21, [sp, #0x50]
100a51e7c:     	stp	x20, x19, [sp, #0x60]
100a51e80:     	stp	x29, x30, [sp, #0x70]
100a51e84:     	add	x29, sp, #0x70
100a51e88:     	mov	x21, x0
100a51e8c:     	ldp	x20, x19, [x2]
100a51e90:     	adrp	x26, 0x10260f000 <__MergedGlobals.122+0x600>
100a51e94:     	ldr	x22, [x26, #0xd98]
100a51e98:     	cbz	x22, 0x100a51ed8 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x70>
100a51e9c:     	ldr	x8, [x22]
100a51ea0:     	cmp	x8, #0x2
100a51ea4:     	b.lt	0x100a51eb4 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x4c>
100a51ea8:     	sub	x8, x8, #0x1
100a51eac:     	str	x8, [x22]
100a51eb0:     	b	0x100a51ed8 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x70>
100a51eb4:     	ldr	x9, [x22, #0x10]
100a51eb8:     	cbz	x9, 0x100a51f00 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x98>
100a51ebc:     	subs	x8, x8, #0x1
100a51ec0:     	str	x8, [x22]
100a51ec4:     	b.ne	0x100a51ed8 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x70>
100a51ec8:     	ldr	x8, [x22, #0x8]
100a51ecc:     	ldr	x8, [x8, #0x30]
100a51ed0:     	mov	x0, x22
100a51ed4:     	blr	x8
100a51ed8:     	adrp	x23, 0x10260f000 <__MergedGlobals.122+0x600>
100a51edc:     	add	x23, x23, #0xd38
100a51ee0:     	ldr	x1, [x23]
100a51ee4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a51ee8:     	ldr	x2, [x8, #0xc10]
100a51eec:     	mov	x0, x21
100a51ef0:     	mov	w3, #0x10               ; =16
100a51ef4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a51ef8:     	mov	x22, x0
100a51efc:     	str	x0, [x23, #0x60]
100a51f00:     	ldr	x9, [x21, #0x38]
100a51f04:     	add	x10, x22, #0x58
100a51f08:     	ldr	x8, [x9, #0x8]
100a51f0c:     	str	x8, [x22, #0x88]
100a51f10:     	str	x10, [x9, #0x8]
100a51f14:     	cbz	x8, 0x100a51f60 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0xf8>
100a51f18:     	ldrb	w9, [x8, #0x45]
100a51f1c:     	cmp	w9, #0x1
100a51f20:     	b.eq	0x100a51f40 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0xd8>
100a51f24:     	ldr	x9, [x8, #0x38]
100a51f28:     	ldr	x10, [x8, #0x20]
100a51f2c:     	ldrsw	x11, [x10, #0xa8]
100a51f30:     	add	x10, x10, x11, lsl #1
100a51f34:     	add	x10, x10, #0xb8
100a51f38:     	cmp	x9, x10
100a51f3c:     	b.lo	0x100a51f60 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0xf8>
100a51f40:     	ldr	x9, [x22, #0x80]
100a51f44:     	cbz	x9, 0x100a51f60 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0xf8>
100a51f48:     	ldr	x8, [x8, #0x28]
100a51f4c:     	str	x8, [x9, #0x10]
100a51f50:     	cbz	x8, 0x100a51f60 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0xf8>
100a51f54:     	ldr	x9, [x8]
100a51f58:     	add	x9, x9, #0x1
100a51f5c:     	str	x9, [x8]
100a51f60:     	str	wzr, [x22, #0x40]
100a51f64:     	ldr	x8, [x22]
100a51f68:     	add	x8, x8, #0x1
100a51f6c:     	str	x8, [x22]
100a51f70:     	adrp	x27, 0x10260f000 <__MergedGlobals.122+0x600>
100a51f74:     	add	x27, x27, #0xee0
100a51f78:     	ldr	x24, [x27]
100a51f7c:     	ldr	x25, [x27, #0x18]
100a51f80:     	mov	w0, #0x3                ; =3
100a51f84:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a51f88:     	mov	x23, x0
100a51f8c:     	mov	x1, x24
100a51f90:     	mov	x2, x25
100a51f94:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a51f98:     	ldr	x25, [x27, #0x20]
100a51f9c:     	mov	x0, x20
100a51fa0:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100a51fa4:     	cbz	x0, 0x100a51fe8 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x180>
100a51fa8:     	mov	x24, x0
100a51fac:     	mov	x0, x23
100a51fb0:     	mov	x1, x25
100a51fb4:     	mov	x2, x24
100a51fb8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a51fbc:     	ldr	x8, [x24]
100a51fc0:     	subs	x8, x8, #0x1
100a51fc4:     	str	x8, [x24]
100a51fc8:     	b.eq	0x100a51ff0 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x188>
100a51fcc:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a51fd0:     	ldr	x24, [x8, #0xf08]
100a51fd4:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a51fd8:     	ldr	x0, [x0, #0x3a0]
100a51fdc:     	cmp	x19, x0
100a51fe0:     	b.ne	0x100a52018 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x1b0>
100a51fe4:     	b	0x100a520d4 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x26c>
100a51fe8:     	mov	w24, #0x52              ; =82
100a51fec:     	b	0x100a52170 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x308>
100a51ff0:     	ldr	x8, [x24, #0x8]
100a51ff4:     	ldr	x8, [x8, #0x30]
100a51ff8:     	mov	x0, x24
100a51ffc:     	blr	x8
100a52000:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a52004:     	ldr	x24, [x8, #0xf08]
100a52008:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5200c:     	ldr	x0, [x0, #0x3a0]
100a52010:     	cmp	x19, x0
100a52014:     	b.eq	0x100a520d4 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x26c>
100a52018:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5201c:     	ldr	x8, [x8, #0x380]
100a52020:     	cmp	x19, x8
100a52024:     	b.eq	0x100a520c8 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x260>
100a52028:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5202c:     	ldr	x8, [x8, #0x388]
100a52030:     	cmp	x19, x8
100a52034:     	b.eq	0x100a520c8 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x260>
100a52038:     	ldr	x8, [x19, #0x8]
100a5203c:     	ldr	x9, [x8, #0x60]
100a52040:     	cbz	x9, 0x100a52068 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x200>
100a52044:     	ldr	x9, [x9, #0x48]
100a52048:     	cbz	x9, 0x100a52068 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x200>
100a5204c:     	mov	x0, x19
100a52050:     	blr	x9
100a52054:     	sxtw	x8, w0
100a52058:     	mov	x0, x19
100a5205c:     	cmp	x8, #0x0
100a52060:     	b.gt	0x100a520d4 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x26c>
100a52064:     	b	0x100a520c4 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x25c>
100a52068:     	ldr	x9, [x8, #0x70]
100a5206c:     	cbz	x9, 0x100a52094 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x22c>
100a52070:     	ldr	x9, [x9]
100a52074:     	cbz	x9, 0x100a52094 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x22c>
100a52078:     	mov	x0, x19
100a5207c:     	blr	x9
100a52080:     	mov	x8, x0
100a52084:     	mov	x0, x19
100a52088:     	cmp	x8, #0x0
100a5208c:     	b.gt	0x100a520d4 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x26c>
100a52090:     	b	0x100a520c4 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x25c>
100a52094:     	ldr	x8, [x8, #0x68]
100a52098:     	mov	x0, x19
100a5209c:     	cbz	x8, 0x100a520d4 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x26c>
100a520a0:     	ldr	x8, [x8]
100a520a4:     	mov	x0, x19
100a520a8:     	cbz	x8, 0x100a520d4 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x26c>
100a520ac:     	mov	x0, x19
100a520b0:     	blr	x8
100a520b4:     	mov	x8, x0
100a520b8:     	mov	x0, x19
100a520bc:     	cmp	x8, #0x0
100a520c0:     	b.gt	0x100a520d4 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x26c>
100a520c4:     	cbnz	x8, 0x100a5216c <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x304>
100a520c8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a520cc:     	add	x8, x8, #0xf78
100a520d0:     	ldr	x0, [x8, #0x48]
100a520d4:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a520d8:     	cbz	x0, 0x100a5216c <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x304>
100a520dc:     	mov	x25, x0
100a520e0:     	mov	x0, x23
100a520e4:     	mov	x1, x24
100a520e8:     	mov	x2, x25
100a520ec:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a520f0:     	ldr	x8, [x25]
100a520f4:     	subs	x8, x8, #0x1
100a520f8:     	str	x8, [x25]
100a520fc:     	b.ne	0x100a52110 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x2a8>
100a52100:     	ldr	x8, [x25, #0x8]
100a52104:     	ldr	x8, [x8, #0x30]
100a52108:     	mov	x0, x25
100a5210c:     	blr	x8
100a52110:     	ldr	x8, [x21, #0x38]
100a52114:     	ldr	x9, [x8, #0x8]
100a52118:     	ldp	x21, x9, [x9, #0x28]
100a5211c:     	str	x9, [x8, #0x8]
100a52120:     	mov	w8, #-0x1               ; =-1
100a52124:     	str	w8, [x21, #0x40]
100a52128:     	ldr	x0, [x21, #0x10]
100a5212c:     	cbz	x0, 0x100a52144 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x2dc>
100a52130:     	str	xzr, [x21, #0x10]
100a52134:     	ldr	x8, [x0]
100a52138:     	subs	x8, x8, #0x1
100a5213c:     	str	x8, [x0]
100a52140:     	b.eq	0x100a52398 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x530>
100a52144:     	ldr	x8, [x21]
100a52148:     	subs	x8, x8, #0x1
100a5214c:     	str	x8, [x21]
100a52150:     	b.eq	0x100a523b4 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x54c>
100a52154:     	str	xzr, [x21, #0x88]
100a52158:     	ldr	x8, [x20]
100a5215c:     	subs	x8, x8, #0x1
100a52160:     	str	x8, [x20]
100a52164:     	b.ne	0x100a523e8 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x580>
100a52168:     	b	0x100a523d8 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x570>
100a5216c:     	mov	w24, #0x53              ; =83
100a52170:     	ldr	q0, [x21, #0x60]
100a52174:     	str	q0, [sp, #0x10]
100a52178:     	ldr	x25, [x21, #0x70]
100a5217c:     	stp	xzr, xzr, [x21, #0x68]
100a52180:     	str	xzr, [x21, #0x60]
100a52184:     	ldr	x8, [x23]
100a52188:     	subs	x8, x8, #0x1
100a5218c:     	str	x8, [x23]
100a52190:     	b.eq	0x100a521d4 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x36c>
100a52194:     	cbz	x25, 0x100a521e8 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x380>
100a52198:     	ldr	x8, [x25, #0x18]
100a5219c:     	cmp	x8, x22
100a521a0:     	b.eq	0x100a521fc <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x394>
100a521a4:     	mov	x0, x22
100a521a8:     	mov	x1, x24
100a521ac:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a521b0:     	mov	x23, x0
100a521b4:     	str	x25, [x0, #0x10]
100a521b8:     	ldr	x8, [x25]
100a521bc:     	cbnz	x8, 0x100a52200 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x398>
100a521c0:     	ldr	x8, [x25, #0x8]
100a521c4:     	ldr	x8, [x8, #0x30]
100a521c8:     	mov	x0, x25
100a521cc:     	blr	x8
100a521d0:     	b	0x100a52200 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x398>
100a521d4:     	ldr	x8, [x23, #0x8]
100a521d8:     	ldr	x8, [x8, #0x30]
100a521dc:     	mov	x0, x23
100a521e0:     	blr	x8
100a521e4:     	cbnz	x25, 0x100a52198 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x330>
100a521e8:     	mov	x0, x22
100a521ec:     	mov	x1, x24
100a521f0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a521f4:     	mov	x23, x0
100a521f8:     	b	0x100a52200 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x398>
100a521fc:     	mov	x23, x25
100a52200:     	stp	x20, x19, [sp]
100a52204:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a52208:     	add	x1, x1, #0x9e6
100a5220c:     	mov	x0, x22
100a52210:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a52214:     	ldr	x0, [x26, #0xd98]
100a52218:     	cmp	x22, x0
100a5221c:     	b.ne	0x100a52240 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x3d8>
100a52220:     	ldr	x8, [x0]
100a52224:     	subs	x8, x8, #0x1
100a52228:     	str	x8, [x0]
100a5222c:     	b.ne	0x100a5223c <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x3d4>
100a52230:     	ldr	x8, [x0, #0x8]
100a52234:     	ldr	x8, [x8, #0x30]
100a52238:     	blr	x8
100a5223c:     	str	xzr, [x26, #0xd98]
100a52240:     	ldr	x8, [x21, #0x38]
100a52244:     	ldr	x9, [x8, #0x8]
100a52248:     	ldp	x22, x9, [x9, #0x28]
100a5224c:     	str	x9, [x8, #0x8]
100a52250:     	mov	w8, #-0x1               ; =-1
100a52254:     	str	w8, [x22, #0x40]
100a52258:     	ldr	x0, [x22, #0x10]
100a5225c:     	cbz	x0, 0x100a52274 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x40c>
100a52260:     	str	xzr, [x22, #0x10]
100a52264:     	ldr	x8, [x0]
100a52268:     	subs	x8, x8, #0x1
100a5226c:     	str	x8, [x0]
100a52270:     	b.eq	0x100a522c4 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x45c>
100a52274:     	ldr	x8, [x22]
100a52278:     	subs	x8, x8, #0x1
100a5227c:     	str	x8, [x22]
100a52280:     	b.eq	0x100a522e0 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x478>
100a52284:     	str	xzr, [x22, #0x88]
100a52288:     	ldr	x8, [x20]
100a5228c:     	subs	x8, x8, #0x1
100a52290:     	str	x8, [x20]
100a52294:     	b.eq	0x100a52304 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x49c>
100a52298:     	ldr	x8, [x19]
100a5229c:     	subs	x8, x8, #0x1
100a522a0:     	str	x8, [x19]
100a522a4:     	b.eq	0x100a52324 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x4bc>
100a522a8:     	ldp	x0, x20, [x21, #0x60]
100a522ac:     	ldr	x19, [x21, #0x70]
100a522b0:     	ldr	q0, [sp, #0x10]
100a522b4:     	str	q0, [x21, #0x60]
100a522b8:     	str	x23, [x21, #0x70]
100a522bc:     	cbnz	x0, 0x100a5234c <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x4e4>
100a522c0:     	b	0x100a52368 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x500>
100a522c4:     	ldr	x8, [x0, #0x8]
100a522c8:     	ldr	x8, [x8, #0x30]
100a522cc:     	blr	x8
100a522d0:     	ldr	x8, [x22]
100a522d4:     	subs	x8, x8, #0x1
100a522d8:     	str	x8, [x22]
100a522dc:     	b.ne	0x100a52284 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x41c>
100a522e0:     	ldr	x8, [x22, #0x8]
100a522e4:     	ldr	x8, [x8, #0x30]
100a522e8:     	mov	x0, x22
100a522ec:     	blr	x8
100a522f0:     	str	xzr, [x22, #0x88]
100a522f4:     	ldr	x8, [x20]
100a522f8:     	subs	x8, x8, #0x1
100a522fc:     	str	x8, [x20]
100a52300:     	b.ne	0x100a52298 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x430>
100a52304:     	ldr	x8, [x20, #0x8]
100a52308:     	ldr	x8, [x8, #0x30]
100a5230c:     	mov	x0, x20
100a52310:     	blr	x8
100a52314:     	ldr	x8, [x19]
100a52318:     	subs	x8, x8, #0x1
100a5231c:     	str	x8, [x19]
100a52320:     	b.ne	0x100a522a8 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x440>
100a52324:     	ldr	x8, [x19, #0x8]
100a52328:     	ldr	x8, [x8, #0x30]
100a5232c:     	mov	x0, x19
100a52330:     	blr	x8
100a52334:     	ldp	x0, x20, [x21, #0x60]
100a52338:     	ldr	x19, [x21, #0x70]
100a5233c:     	ldr	q0, [sp, #0x10]
100a52340:     	str	q0, [x21, #0x60]
100a52344:     	str	x23, [x21, #0x70]
100a52348:     	cbz	x0, 0x100a52368 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x500>
100a5234c:     	ldr	x8, [x0]
100a52350:     	subs	x8, x8, #0x1
100a52354:     	str	x8, [x0]
100a52358:     	b.ne	0x100a52368 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x500>
100a5235c:     	ldr	x8, [x0, #0x8]
100a52360:     	ldr	x8, [x8, #0x30]
100a52364:     	blr	x8
100a52368:     	cbz	x20, 0x100a5238c <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x524>
100a5236c:     	ldr	x8, [x20]
100a52370:     	subs	x8, x8, #0x1
100a52374:     	str	x8, [x20]
100a52378:     	b.ne	0x100a5238c <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x524>
100a5237c:     	ldr	x8, [x20, #0x8]
100a52380:     	ldr	x8, [x8, #0x30]
100a52384:     	mov	x0, x20
100a52388:     	blr	x8
100a5238c:     	mov	x23, #0x0               ; =0
100a52390:     	cbnz	x19, 0x100a523e8 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x580>
100a52394:     	b	0x100a52408 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x5a0>
100a52398:     	ldr	x8, [x0, #0x8]
100a5239c:     	ldr	x8, [x8, #0x30]
100a523a0:     	blr	x8
100a523a4:     	ldr	x8, [x21]
100a523a8:     	subs	x8, x8, #0x1
100a523ac:     	str	x8, [x21]
100a523b0:     	b.ne	0x100a52154 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x2ec>
100a523b4:     	ldr	x8, [x21, #0x8]
100a523b8:     	ldr	x8, [x8, #0x30]
100a523bc:     	mov	x0, x21
100a523c0:     	blr	x8
100a523c4:     	str	xzr, [x21, #0x88]
100a523c8:     	ldr	x8, [x20]
100a523cc:     	subs	x8, x8, #0x1
100a523d0:     	str	x8, [x20]
100a523d4:     	b.ne	0x100a523e8 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x580>
100a523d8:     	ldr	x8, [x20, #0x8]
100a523dc:     	ldr	x8, [x8, #0x30]
100a523e0:     	mov	x0, x20
100a523e4:     	blr	x8
100a523e8:     	ldr	x8, [x19]
100a523ec:     	subs	x8, x8, #0x1
100a523f0:     	str	x8, [x19]
100a523f4:     	b.ne	0x100a52408 <_impl_backend$services$desktop_bridge_route_service$$$function__3__json_err+0x5a0>
100a523f8:     	ldr	x8, [x19, #0x8]
100a523fc:     	ldr	x8, [x8, #0x30]
100a52400:     	mov	x0, x19
100a52404:     	blr	x8
100a52408:     	mov	x0, x23
100a5240c:     	ldp	x29, x30, [sp, #0x70]
100a52410:     	ldp	x20, x19, [sp, #0x60]
100a52414:     	ldp	x22, x21, [sp, #0x50]
100a52418:     	ldp	x24, x23, [sp, #0x40]
100a5241c:     	ldp	x26, x25, [sp, #0x30]
100a52420:     	ldp	x28, x27, [sp, #0x20]
100a52424:     	add	sp, sp, #0x80
100a52428:     	ret

0000000100a5242c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object>:
100a5242c:     	sub	sp, sp, #0x100
100a52430:     	stp	x28, x27, [sp, #0xa0]
100a52434:     	stp	x26, x25, [sp, #0xb0]
100a52438:     	stp	x24, x23, [sp, #0xc0]
100a5243c:     	stp	x22, x21, [sp, #0xd0]
100a52440:     	stp	x20, x19, [sp, #0xe0]
100a52444:     	stp	x29, x30, [sp, #0xf0]
100a52448:     	add	x29, sp, #0xf0
100a5244c:     	mov	x20, x0
100a52450:     	ldr	x19, [x2]
100a52454:     	stp	xzr, xzr, [x29, #-0x70]
100a52458:     	stur	xzr, [x29, #-0x60]
100a5245c:     	adrp	x26, 0x10260f000 <__MergedGlobals.122+0x600>
100a52460:     	ldr	x22, [x26, #0xda0]
100a52464:     	cbz	x22, 0x100a524a4 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x78>
100a52468:     	ldr	x8, [x22]
100a5246c:     	cmp	x8, #0x2
100a52470:     	b.lt	0x100a52480 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x54>
100a52474:     	sub	x8, x8, #0x1
100a52478:     	str	x8, [x22]
100a5247c:     	b	0x100a524a4 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x78>
100a52480:     	ldr	x9, [x22, #0x10]
100a52484:     	cbz	x9, 0x100a524cc <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0xa0>
100a52488:     	subs	x8, x8, #0x1
100a5248c:     	str	x8, [x22]
100a52490:     	b.ne	0x100a524a4 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x78>
100a52494:     	ldr	x8, [x22, #0x8]
100a52498:     	ldr	x8, [x8, #0x30]
100a5249c:     	mov	x0, x22
100a524a0:     	blr	x8
100a524a4:     	adrp	x21, 0x10260f000 <__MergedGlobals.122+0x600>
100a524a8:     	add	x21, x21, #0xd48
100a524ac:     	ldr	x1, [x21]
100a524b0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a524b4:     	ldr	x2, [x8, #0xc10]
100a524b8:     	mov	x0, x20
100a524bc:     	mov	w3, #0x18               ; =24
100a524c0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a524c4:     	mov	x22, x0
100a524c8:     	str	x0, [x21, #0x58]
100a524cc:     	ldr	x9, [x20, #0x38]
100a524d0:     	add	x10, x22, #0x58
100a524d4:     	ldr	x8, [x9, #0x8]
100a524d8:     	str	x8, [x22, #0x88]
100a524dc:     	str	x10, [x9, #0x8]
100a524e0:     	cbz	x8, 0x100a5252c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x100>
100a524e4:     	ldrb	w9, [x8, #0x45]
100a524e8:     	cmp	w9, #0x1
100a524ec:     	b.eq	0x100a5250c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0xe0>
100a524f0:     	ldr	x9, [x8, #0x38]
100a524f4:     	ldr	x10, [x8, #0x20]
100a524f8:     	ldrsw	x11, [x10, #0xa8]
100a524fc:     	add	x10, x10, x11, lsl #1
100a52500:     	add	x10, x10, #0xb8
100a52504:     	cmp	x9, x10
100a52508:     	b.lo	0x100a5252c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x100>
100a5250c:     	ldr	x9, [x22, #0x80]
100a52510:     	cbz	x9, 0x100a5252c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x100>
100a52514:     	ldr	x8, [x8, #0x28]
100a52518:     	str	x8, [x9, #0x10]
100a5251c:     	cbz	x8, 0x100a5252c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x100>
100a52520:     	ldr	x9, [x8]
100a52524:     	add	x9, x9, #0x1
100a52528:     	str	x9, [x8]
100a5252c:     	str	wzr, [x22, #0x40]
100a52530:     	ldr	x8, [x22]
100a52534:     	add	x8, x8, #0x1
100a52538:     	str	x8, [x22]
100a5253c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a52540:     	ldr	x1, [x8, #0xf10]
100a52544:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a52548:     	ldr	x2, [x8, #0xc18]
100a5254c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a52550:     	add	x8, x8, #0xf78
100a52554:     	ldr	x5, [x8, #0x10]
100a52558:     	mov	w8, #0x59               ; =89
100a5255c:     	str	w8, [x22, #0x28]
100a52560:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a52564:     	ldr	x24, [x24, #0x388]
100a52568:     	mov	x0, x20
100a5256c:     	mov	x3, x24
100a52570:     	mov	x4, x24
100a52574:     	bl	0x102410ab0 <_IMPORT_MODULE5>
100a52578:     	mov	x21, x0
100a5257c:     	cbz	x0, 0x100a525f4 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x1c8>
100a52580:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a52584:     	ldr	x2, [x8, #0xf18]
100a52588:     	mov	x0, x20
100a5258c:     	mov	x1, x21
100a52590:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a52594:     	cbz	x0, 0x100a52734 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x308>
100a52598:     	mov	x25, x0
100a5259c:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a525a0:     	ldr	x2, [x2, #0x3a0]
100a525a4:     	cmp	x19, x2
100a525a8:     	b.eq	0x100a526b0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x284>
100a525ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a525b0:     	ldr	x8, [x8, #0x380]
100a525b4:     	cmp	x19, x8
100a525b8:     	b.eq	0x100a526a8 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x27c>
100a525bc:     	cmp	x19, x24
100a525c0:     	b.eq	0x100a526a8 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x27c>
100a525c4:     	ldr	x8, [x19, #0x8]
100a525c8:     	ldr	x9, [x8, #0x60]
100a525cc:     	cbz	x9, 0x100a52614 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x1e8>
100a525d0:     	ldr	x9, [x9, #0x48]
100a525d4:     	cbz	x9, 0x100a52614 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x1e8>
100a525d8:     	mov	x0, x19
100a525dc:     	blr	x9
100a525e0:     	sxtw	x0, w0
100a525e4:     	mov	x2, x19
100a525e8:     	cmp	x0, #0x0
100a525ec:     	b.gt	0x100a526b0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x284>
100a525f0:     	b	0x100a52668 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x23c>
100a525f4:     	ldr	q0, [x20, #0x60]
100a525f8:     	stur	q0, [x29, #-0x70]
100a525fc:     	ldr	x8, [x20, #0x70]
100a52600:     	stur	x8, [x29, #-0x60]
100a52604:     	stp	xzr, xzr, [x20, #0x68]
100a52608:     	str	xzr, [x20, #0x60]
100a5260c:     	mov	w1, #0x59               ; =89
100a52610:     	b	0x100a52750 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x324>
100a52614:     	ldr	x9, [x8, #0x70]
100a52618:     	cbz	x9, 0x100a5263c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x210>
100a5261c:     	ldr	x9, [x9]
100a52620:     	cbz	x9, 0x100a5263c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x210>
100a52624:     	mov	x0, x19
100a52628:     	blr	x9
100a5262c:     	mov	x2, x19
100a52630:     	cmp	x0, #0x0
100a52634:     	b.gt	0x100a526b0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x284>
100a52638:     	b	0x100a52668 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x23c>
100a5263c:     	ldr	x8, [x8, #0x68]
100a52640:     	mov	x2, x19
100a52644:     	cbz	x8, 0x100a526b0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x284>
100a52648:     	ldr	x8, [x8]
100a5264c:     	mov	x2, x19
100a52650:     	cbz	x8, 0x100a526b0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x284>
100a52654:     	mov	x0, x19
100a52658:     	blr	x8
100a5265c:     	mov	x2, x19
100a52660:     	cmp	x0, #0x0
100a52664:     	b.gt	0x100a526b0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x284>
100a52668:     	cbz	x0, 0x100a526a8 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x27c>
100a5266c:     	ldr	q0, [x20, #0x60]
100a52670:     	stur	q0, [x29, #-0x70]
100a52674:     	ldr	x8, [x20, #0x70]
100a52678:     	stur	x8, [x29, #-0x60]
100a5267c:     	stp	xzr, xzr, [x20, #0x68]
100a52680:     	str	xzr, [x20, #0x60]
100a52684:     	ldr	x8, [x25]
100a52688:     	subs	x8, x8, #0x1
100a5268c:     	str	x8, [x25]
100a52690:     	b.ne	0x100a5274c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x320>
100a52694:     	ldr	x8, [x25, #0x8]
100a52698:     	ldr	x8, [x8, #0x30]
100a5269c:     	mov	x0, x25
100a526a0:     	blr	x8
100a526a4:     	b	0x100a5274c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x320>
100a526a8:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a526ac:     	ldr	x2, [x8, #0xf20]
100a526b0:     	mov	w8, #0x5b               ; =91
100a526b4:     	str	w8, [x22, #0x28]
100a526b8:     	mov	x0, x20
100a526bc:     	mov	x1, x25
100a526c0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a526c4:     	mov	x23, x0
100a526c8:     	ldr	x8, [x25]
100a526cc:     	subs	x8, x8, #0x1
100a526d0:     	str	x8, [x25]
100a526d4:     	b.eq	0x100a52720 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x2f4>
100a526d8:     	cbz	x23, 0x100a52734 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x308>
100a526dc:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a526e0:     	ldr	x1, [x1, #0x98]
100a526e4:     	mov	x0, x23
100a526e8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a526ec:     	cbz	w0, 0x100a52a28 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x5fc>
100a526f0:     	cmn	w0, #0x1
100a526f4:     	b.ne	0x100a52a80 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x654>
100a526f8:     	ldr	q0, [x20, #0x60]
100a526fc:     	stur	q0, [x29, #-0x70]
100a52700:     	ldr	x8, [x20, #0x70]
100a52704:     	stur	x8, [x29, #-0x60]
100a52708:     	stp	xzr, xzr, [x20, #0x68]
100a5270c:     	str	xzr, [x20, #0x60]
100a52710:     	mov	w1, #0x5e               ; =94
100a52714:     	mov	x24, x8
100a52718:     	cbnz	x8, 0x100a529d8 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x5ac>
100a5271c:     	b	0x100a52b68 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x73c>
100a52720:     	ldr	x8, [x25, #0x8]
100a52724:     	ldr	x8, [x8, #0x30]
100a52728:     	mov	x0, x25
100a5272c:     	blr	x8
100a52730:     	cbnz	x23, 0x100a526dc <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x2b0>
100a52734:     	ldr	q0, [x20, #0x60]
100a52738:     	stur	q0, [x29, #-0x70]
100a5273c:     	ldr	x8, [x20, #0x70]
100a52740:     	stur	x8, [x29, #-0x60]
100a52744:     	stp	xzr, xzr, [x20, #0x68]
100a52748:     	str	xzr, [x20, #0x60]
100a5274c:     	mov	w1, #0x5b               ; =91
100a52750:     	ldur	q0, [x29, #-0x70]
100a52754:     	str	q0, [sp, #0x60]
100a52758:     	ldur	x8, [x29, #-0x60]
100a5275c:     	str	x8, [sp, #0x70]
100a52760:     	stp	xzr, xzr, [x29, #-0x68]
100a52764:     	stur	xzr, [x29, #-0x70]
100a52768:     	ldr	x27, [x20, #0x140]
100a5276c:     	cbz	x27, 0x100a5277c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x350>
100a52770:     	ldr	x8, [x27]
100a52774:     	add	x8, x8, #0x1
100a52778:     	str	x8, [x27]
100a5277c:     	ldr	x23, [sp, #0x70]
100a52780:     	mov	x0, x22
100a52784:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a52788:     	cbz	x23, 0x100a527b0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x384>
100a5278c:     	str	x23, [x0, #0x10]
100a52790:     	ldr	x8, [x23]
100a52794:     	cbnz	x8, 0x100a527b0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x384>
100a52798:     	ldr	x8, [x23, #0x8]
100a5279c:     	ldr	x8, [x8, #0x30]
100a527a0:     	mov	x25, x0
100a527a4:     	mov	x0, x23
100a527a8:     	blr	x8
100a527ac:     	mov	x0, x25
100a527b0:     	str	x0, [sp, #0x70]
100a527b4:     	add	x1, sp, #0x60
100a527b8:     	mov	x0, x20
100a527bc:     	bl	0x100a52df8 <_PUBLISH_CURRENT_EXCEPTION>
100a527c0:     	ldr	x8, [x20, #0x140]
100a527c4:     	ldr	x1, [x8, #0x8]
100a527c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a527cc:     	ldr	x8, [x8, #0xe0]
100a527d0:     	ldr	x2, [x8]
100a527d4:     	mov	x0, x20
100a527d8:     	bl	0x100a52f38 <_EXCEPTION_MATCH_BOOL>
100a527dc:     	cbz	w0, 0x100a52904 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x4d8>
100a527e0:     	mov	x0, x20
100a527e4:     	mov	w1, #0x2                ; =2
100a527e8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a527ec:     	mov	x25, x0
100a527f0:     	ldr	x8, [x24]
100a527f4:     	add	x8, x8, #0x1
100a527f8:     	str	x8, [x24]
100a527fc:     	str	x24, [x0, #0x18]
100a52800:     	bl	0x100a5306c <_module_var_accessor_backend$services$desktop_bridge_route_service$DesktopBridgeRouteService>
100a52804:     	cbz	x0, 0x100a52d98 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x96c>
100a52808:     	mov	x1, x0
100a5280c:     	mov	w8, #0x5d               ; =93
100a52810:     	str	w8, [x22, #0x28]
100a52814:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a52818:     	add	x8, x8, #0xf30
100a5281c:     	ldp	x2, x8, [x8]
100a52820:     	add	x3, x8, #0x18
100a52824:     	mov	x0, x20
100a52828:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a5282c:     	cbz	x0, 0x100a52938 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x50c>
100a52830:     	str	x0, [x25, #0x20]
100a52834:     	ldr	x0, [x20, #0x140]
100a52838:     	str	x27, [x20, #0x140]
100a5283c:     	cbz	x0, 0x100a5285c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x430>
100a52840:     	ldr	x8, [x0]
100a52844:     	subs	x8, x8, #0x1
100a52848:     	str	x8, [x0]
100a5284c:     	b.ne	0x100a5285c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x430>
100a52850:     	ldr	x8, [x0, #0x8]
100a52854:     	ldr	x8, [x8, #0x30]
100a52858:     	blr	x8
100a5285c:     	mov	x23, #0x0               ; =0
100a52860:     	ldr	x8, [x20, #0x38]
100a52864:     	ldr	x9, [x8, #0x8]
100a52868:     	ldp	x20, x9, [x9, #0x28]
100a5286c:     	str	x9, [x8, #0x8]
100a52870:     	mov	w8, #-0x1               ; =-1
100a52874:     	str	w8, [x20, #0x40]
100a52878:     	ldr	x0, [x20, #0x10]
100a5287c:     	cbz	x0, 0x100a52894 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x468>
100a52880:     	str	xzr, [x20, #0x10]
100a52884:     	ldr	x8, [x0]
100a52888:     	subs	x8, x8, #0x1
100a5288c:     	str	x8, [x0]
100a52890:     	b.eq	0x100a52a08 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x5dc>
100a52894:     	ldr	x8, [x20]
100a52898:     	subs	x8, x8, #0x1
100a5289c:     	str	x8, [x20]
100a528a0:     	b.ne	0x100a528b4 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x488>
100a528a4:     	ldr	x8, [x20, #0x8]
100a528a8:     	ldr	x8, [x8, #0x30]
100a528ac:     	mov	x0, x20
100a528b0:     	blr	x8
100a528b4:     	str	xzr, [x20, #0x88]
100a528b8:     	cbz	x21, 0x100a528dc <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x4b0>
100a528bc:     	ldr	x8, [x21]
100a528c0:     	subs	x8, x8, #0x1
100a528c4:     	str	x8, [x21]
100a528c8:     	b.ne	0x100a528dc <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x4b0>
100a528cc:     	ldr	x8, [x21, #0x8]
100a528d0:     	ldr	x8, [x8, #0x30]
100a528d4:     	mov	x0, x21
100a528d8:     	blr	x8
100a528dc:     	cbz	x23, 0x100a52d34 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x908>
100a528e0:     	ldr	x8, [x23]
100a528e4:     	subs	x8, x8, #0x1
100a528e8:     	str	x8, [x23]
100a528ec:     	b.ne	0x100a52d34 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x908>
100a528f0:     	ldr	x8, [x23, #0x8]
100a528f4:     	ldr	x8, [x8, #0x30]
100a528f8:     	mov	x0, x23
100a528fc:     	blr	x8
100a52900:     	b	0x100a52d34 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x908>
100a52904:     	sub	x1, x29, #0x70
100a52908:     	mov	x0, x20
100a5290c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a52910:     	tbz	w0, #0x0, 0x100a52dc0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x994>
100a52914:     	mov	w1, #0x0                ; =0
100a52918:     	ldur	x8, [x29, #-0x60]
100a5291c:     	cbz	x8, 0x100a52974 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x548>
100a52920:     	ldr	x9, [x8, #0x18]
100a52924:     	cmp	x9, x22
100a52928:     	b.ne	0x100a52974 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x548>
100a5292c:     	ldr	w8, [x8, #0x24]
100a52930:     	str	w8, [x22, #0x28]
100a52934:     	b	0x100a52974 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x548>
100a52938:     	ldr	q0, [x20, #0x60]
100a5293c:     	stur	q0, [x29, #-0x70]
100a52940:     	ldr	x8, [x20, #0x70]
100a52944:     	stur	x8, [x29, #-0x60]
100a52948:     	stp	xzr, xzr, [x20, #0x68]
100a5294c:     	str	xzr, [x20, #0x60]
100a52950:     	ldr	x8, [x25]
100a52954:     	subs	x8, x8, #0x1
100a52958:     	str	x8, [x25]
100a5295c:     	b.ne	0x100a52970 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x544>
100a52960:     	ldr	x8, [x25, #0x8]
100a52964:     	ldr	x8, [x8, #0x30]
100a52968:     	mov	x0, x25
100a5296c:     	blr	x8
100a52970:     	mov	w1, #0x5d               ; =93
100a52974:     	ldur	q0, [x29, #-0x70]
100a52978:     	str	q0, [sp, #0x40]
100a5297c:     	ldur	x8, [x29, #-0x60]
100a52980:     	str	x8, [sp, #0x50]
100a52984:     	stp	xzr, xzr, [x29, #-0x68]
100a52988:     	stur	xzr, [x29, #-0x70]
100a5298c:     	ldr	x0, [x20, #0x140]
100a52990:     	str	x27, [x20, #0x140]
100a52994:     	cbz	x0, 0x100a529bc <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x590>
100a52998:     	ldr	x8, [x0]
100a5299c:     	subs	x8, x8, #0x1
100a529a0:     	str	x8, [x0]
100a529a4:     	b.ne	0x100a529bc <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x590>
100a529a8:     	ldr	x8, [x0, #0x8]
100a529ac:     	ldr	x8, [x8, #0x30]
100a529b0:     	mov	x23, x1
100a529b4:     	blr	x8
100a529b8:     	mov	x1, x23
100a529bc:     	mov	x23, #0x0               ; =0
100a529c0:     	ldr	q0, [sp, #0x40]
100a529c4:     	stur	q0, [x29, #-0x70]
100a529c8:     	ldr	x8, [sp, #0x50]
100a529cc:     	stur	x8, [x29, #-0x60]
100a529d0:     	mov	x24, x8
100a529d4:     	cbz	x8, 0x100a52b68 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x73c>
100a529d8:     	ldr	x8, [x24, #0x18]
100a529dc:     	cmp	x8, x22
100a529e0:     	b.eq	0x100a52ba4 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x778>
100a529e4:     	mov	x0, x22
100a529e8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a529ec:     	str	x24, [x0, #0x10]
100a529f0:     	ldr	x8, [x24]
100a529f4:     	add	x8, x8, #0x1
100a529f8:     	str	x8, [x24]
100a529fc:     	ldur	x8, [x29, #-0x60]
100a52a00:     	cbnz	x8, 0x100a52b78 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x74c>
100a52a04:     	b	0x100a52ba0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x774>
100a52a08:     	ldr	x8, [x0, #0x8]
100a52a0c:     	ldr	x8, [x8, #0x30]
100a52a10:     	blr	x8
100a52a14:     	ldr	x8, [x20]
100a52a18:     	subs	x8, x8, #0x1
100a52a1c:     	str	x8, [x20]
100a52a20:     	b.ne	0x100a528b4 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x488>
100a52a24:     	b	0x100a528a4 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x478>
100a52a28:     	mov	x0, x20
100a52a2c:     	mov	w1, #0x2                ; =2
100a52a30:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a52a34:     	mov	x25, x0
100a52a38:     	ldr	x8, [x24]
100a52a3c:     	add	x8, x8, #0x1
100a52a40:     	str	x8, [x24]
100a52a44:     	str	x24, [x0, #0x18]
100a52a48:     	bl	0x100a5306c <_module_var_accessor_backend$services$desktop_bridge_route_service$DesktopBridgeRouteService>
100a52a4c:     	cbz	x0, 0x100a52dd0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x9a4>
100a52a50:     	mov	x1, x0
100a52a54:     	mov	w8, #0x5f               ; =95
100a52a58:     	str	w8, [x22, #0x28]
100a52a5c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a52a60:     	add	x8, x8, #0xf30
100a52a64:     	ldp	x2, x8, [x8]
100a52a68:     	add	x3, x8, #0x18
100a52a6c:     	mov	x0, x20
100a52a70:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a52a74:     	cbz	x0, 0x100a52b24 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x6f8>
100a52a78:     	str	x0, [x25, #0x20]
100a52a7c:     	b	0x100a52860 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x434>
100a52a80:     	ldr	x8, [x20, #0x38]
100a52a84:     	ldr	x9, [x8, #0x8]
100a52a88:     	ldp	x22, x9, [x9, #0x28]
100a52a8c:     	str	x9, [x8, #0x8]
100a52a90:     	mov	w8, #-0x1               ; =-1
100a52a94:     	str	w8, [x22, #0x40]
100a52a98:     	ldr	x0, [x22, #0x10]
100a52a9c:     	cbz	x0, 0x100a52ac0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x694>
100a52aa0:     	str	xzr, [x22, #0x10]
100a52aa4:     	ldr	x8, [x0]
100a52aa8:     	subs	x8, x8, #0x1
100a52aac:     	str	x8, [x0]
100a52ab0:     	b.ne	0x100a52ac0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x694>
100a52ab4:     	ldr	x8, [x0, #0x8]
100a52ab8:     	ldr	x8, [x8, #0x30]
100a52abc:     	blr	x8
100a52ac0:     	ldr	x8, [x22]
100a52ac4:     	subs	x8, x8, #0x1
100a52ac8:     	str	x8, [x22]
100a52acc:     	b.ne	0x100a52ae0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x6b4>
100a52ad0:     	ldr	x8, [x22, #0x8]
100a52ad4:     	ldr	x8, [x8, #0x30]
100a52ad8:     	mov	x0, x22
100a52adc:     	blr	x8
100a52ae0:     	str	xzr, [x22, #0x88]
100a52ae4:     	mov	x0, x20
100a52ae8:     	mov	w1, #0x2                ; =2
100a52aec:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a52af0:     	mov	x25, x0
100a52af4:     	ldr	x8, [x23]
100a52af8:     	add	x8, x8, #0x1
100a52afc:     	str	x8, [x23]
100a52b00:     	ldr	x8, [x24]
100a52b04:     	add	x8, x8, #0x1
100a52b08:     	str	x8, [x24]
100a52b0c:     	stp	x23, x24, [x0, #0x18]
100a52b10:     	ldr	x8, [x21]
100a52b14:     	subs	x8, x8, #0x1
100a52b18:     	str	x8, [x21]
100a52b1c:     	b.ne	0x100a528dc <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x4b0>
100a52b20:     	b	0x100a528cc <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x4a0>
100a52b24:     	ldr	q0, [x20, #0x60]
100a52b28:     	stur	q0, [x29, #-0x70]
100a52b2c:     	ldr	x8, [x20, #0x70]
100a52b30:     	stur	x8, [x29, #-0x60]
100a52b34:     	stp	xzr, xzr, [x20, #0x68]
100a52b38:     	str	xzr, [x20, #0x60]
100a52b3c:     	ldr	x8, [x25]
100a52b40:     	subs	x8, x8, #0x1
100a52b44:     	str	x8, [x25]
100a52b48:     	b.ne	0x100a52b5c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x730>
100a52b4c:     	ldr	x8, [x25, #0x8]
100a52b50:     	ldr	x8, [x8, #0x30]
100a52b54:     	mov	x0, x25
100a52b58:     	blr	x8
100a52b5c:     	mov	w1, #0x5f               ; =95
100a52b60:     	ldur	x24, [x29, #-0x60]
100a52b64:     	cbnz	x24, 0x100a529d8 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x5ac>
100a52b68:     	mov	x0, x22
100a52b6c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a52b70:     	ldur	x8, [x29, #-0x60]
100a52b74:     	cbz	x8, 0x100a52ba0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x774>
100a52b78:     	ldr	x9, [x8]
100a52b7c:     	subs	x9, x9, #0x1
100a52b80:     	str	x9, [x8]
100a52b84:     	b.ne	0x100a52ba0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x774>
100a52b88:     	ldr	x9, [x8, #0x8]
100a52b8c:     	ldr	x9, [x9, #0x30]
100a52b90:     	mov	x24, x0
100a52b94:     	mov	x0, x8
100a52b98:     	blr	x9
100a52b9c:     	mov	x0, x24
100a52ba0:     	stur	x0, [x29, #-0x60]
100a52ba4:     	stp	x21, x23, [sp, #0x8]
100a52ba8:     	str	x19, [sp]
100a52bac:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a52bb0:     	add	x1, x1, #0x97d
100a52bb4:     	mov	x0, x22
100a52bb8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a52bbc:     	ldr	x0, [x26, #0xda0]
100a52bc0:     	cmp	x22, x0
100a52bc4:     	b.ne	0x100a52be8 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x7bc>
100a52bc8:     	ldr	x8, [x0]
100a52bcc:     	subs	x8, x8, #0x1
100a52bd0:     	str	x8, [x0]
100a52bd4:     	b.ne	0x100a52be4 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x7b8>
100a52bd8:     	ldr	x8, [x0, #0x8]
100a52bdc:     	ldr	x8, [x8, #0x30]
100a52be0:     	blr	x8
100a52be4:     	str	xzr, [x26, #0xda0]
100a52be8:     	ldr	x8, [x20, #0x38]
100a52bec:     	ldr	x9, [x8, #0x8]
100a52bf0:     	ldp	x22, x9, [x9, #0x28]
100a52bf4:     	str	x9, [x8, #0x8]
100a52bf8:     	mov	w8, #-0x1               ; =-1
100a52bfc:     	str	w8, [x22, #0x40]
100a52c00:     	ldr	x0, [x22, #0x10]
100a52c04:     	cbz	x0, 0x100a52c1c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x7f0>
100a52c08:     	str	xzr, [x22, #0x10]
100a52c0c:     	ldr	x8, [x0]
100a52c10:     	subs	x8, x8, #0x1
100a52c14:     	str	x8, [x0]
100a52c18:     	b.eq	0x100a52d78 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x94c>
100a52c1c:     	ldr	x8, [x22]
100a52c20:     	subs	x8, x8, #0x1
100a52c24:     	str	x8, [x22]
100a52c28:     	b.ne	0x100a52c3c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x810>
100a52c2c:     	ldr	x8, [x22, #0x8]
100a52c30:     	ldr	x8, [x8, #0x30]
100a52c34:     	mov	x0, x22
100a52c38:     	blr	x8
100a52c3c:     	str	xzr, [x22, #0x88]
100a52c40:     	ldur	q0, [x29, #-0x70]
100a52c44:     	str	q0, [sp, #0x20]
100a52c48:     	ldur	x8, [x29, #-0x60]
100a52c4c:     	str	x8, [sp, #0x30]
100a52c50:     	stp	xzr, xzr, [x29, #-0x70]
100a52c54:     	stur	xzr, [x29, #-0x60]
100a52c58:     	cbz	x21, 0x100a52c7c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x850>
100a52c5c:     	ldr	x8, [x21]
100a52c60:     	subs	x8, x8, #0x1
100a52c64:     	str	x8, [x21]
100a52c68:     	b.ne	0x100a52c7c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x850>
100a52c6c:     	ldr	x8, [x21, #0x8]
100a52c70:     	ldr	x8, [x8, #0x30]
100a52c74:     	mov	x0, x21
100a52c78:     	blr	x8
100a52c7c:     	cbz	x23, 0x100a52ca0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x874>
100a52c80:     	ldr	x8, [x23]
100a52c84:     	subs	x8, x8, #0x1
100a52c88:     	str	x8, [x23]
100a52c8c:     	b.ne	0x100a52ca0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x874>
100a52c90:     	ldr	x8, [x23, #0x8]
100a52c94:     	ldr	x8, [x8, #0x30]
100a52c98:     	mov	x0, x23
100a52c9c:     	blr	x8
100a52ca0:     	ldr	q0, [sp, #0x20]
100a52ca4:     	stur	q0, [x29, #-0x70]
100a52ca8:     	ldr	x8, [sp, #0x30]
100a52cac:     	stur	x8, [x29, #-0x60]
100a52cb0:     	ldr	x8, [x19]
100a52cb4:     	subs	x8, x8, #0x1
100a52cb8:     	str	x8, [x19]
100a52cbc:     	b.ne	0x100a52cd0 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x8a4>
100a52cc0:     	ldr	x8, [x19, #0x8]
100a52cc4:     	ldr	x8, [x8, #0x30]
100a52cc8:     	mov	x0, x19
100a52ccc:     	blr	x8
100a52cd0:     	ldur	x8, [x29, #-0x60]
100a52cd4:     	ldp	x0, x21, [x20, #0x60]
100a52cd8:     	ldr	x19, [x20, #0x70]
100a52cdc:     	ldur	q0, [x29, #-0x70]
100a52ce0:     	str	q0, [x20, #0x60]
100a52ce4:     	str	x8, [x20, #0x70]
100a52ce8:     	cbz	x0, 0x100a52d08 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x8dc>
100a52cec:     	ldr	x8, [x0]
100a52cf0:     	subs	x8, x8, #0x1
100a52cf4:     	str	x8, [x0]
100a52cf8:     	b.ne	0x100a52d08 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x8dc>
100a52cfc:     	ldr	x8, [x0, #0x8]
100a52d00:     	ldr	x8, [x8, #0x30]
100a52d04:     	blr	x8
100a52d08:     	cbz	x21, 0x100a52d2c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x900>
100a52d0c:     	ldr	x8, [x21]
100a52d10:     	subs	x8, x8, #0x1
100a52d14:     	str	x8, [x21]
100a52d18:     	b.ne	0x100a52d2c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x900>
100a52d1c:     	ldr	x8, [x21, #0x8]
100a52d20:     	ldr	x8, [x8, #0x30]
100a52d24:     	mov	x0, x21
100a52d28:     	blr	x8
100a52d2c:     	mov	x25, #0x0               ; =0
100a52d30:     	cbz	x19, 0x100a52d54 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x928>
100a52d34:     	ldr	x8, [x19]
100a52d38:     	subs	x8, x8, #0x1
100a52d3c:     	str	x8, [x19]
100a52d40:     	b.ne	0x100a52d54 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x928>
100a52d44:     	ldr	x8, [x19, #0x8]
100a52d48:     	ldr	x8, [x8, #0x30]
100a52d4c:     	mov	x0, x19
100a52d50:     	blr	x8
100a52d54:     	mov	x0, x25
100a52d58:     	ldp	x29, x30, [sp, #0xf0]
100a52d5c:     	ldp	x20, x19, [sp, #0xe0]
100a52d60:     	ldp	x22, x21, [sp, #0xd0]
100a52d64:     	ldp	x24, x23, [sp, #0xc0]
100a52d68:     	ldp	x26, x25, [sp, #0xb0]
100a52d6c:     	ldp	x28, x27, [sp, #0xa0]
100a52d70:     	add	sp, sp, #0x100
100a52d74:     	ret
100a52d78:     	ldr	x8, [x0, #0x8]
100a52d7c:     	ldr	x8, [x8, #0x30]
100a52d80:     	blr	x8
100a52d84:     	ldr	x8, [x22]
100a52d88:     	subs	x8, x8, #0x1
100a52d8c:     	str	x8, [x22]
100a52d90:     	b.ne	0x100a52c3c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x810>
100a52d94:     	b	0x100a52c2c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x800>
100a52d98:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a52d9c:     	ldr	x2, [x8, #0xf28]
100a52da0:     	sub	x1, x29, #0x70
100a52da4:     	mov	x0, x20
100a52da8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a52dac:     	ldr	x8, [x25]
100a52db0:     	subs	x8, x8, #0x1
100a52db4:     	str	x8, [x25]
100a52db8:     	b.ne	0x100a52970 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x544>
100a52dbc:     	b	0x100a52960 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x534>
100a52dc0:     	mov	w1, #0x58               ; =88
100a52dc4:     	ldur	x8, [x29, #-0x60]
100a52dc8:     	cbnz	x8, 0x100a52920 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x4f4>
100a52dcc:     	b	0x100a52974 <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x548>
100a52dd0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a52dd4:     	ldr	x2, [x8, #0xf28]
100a52dd8:     	sub	x1, x29, #0x70
100a52ddc:     	mov	x0, x20
100a52de0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a52de4:     	ldr	x8, [x25]
100a52de8:     	subs	x8, x8, #0x1
100a52dec:     	str	x8, [x25]
100a52df0:     	b.ne	0x100a52b5c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x730>
100a52df4:     	b	0x100a52b4c <_impl_backend$services$desktop_bridge_route_service$$$function__4__parse_json_object+0x720>

0000000100a5325c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type>:
100a5325c:     	sub	sp, sp, #0x110
100a53260:     	stp	x28, x27, [sp, #0xb0]
100a53264:     	stp	x26, x25, [sp, #0xc0]
100a53268:     	stp	x24, x23, [sp, #0xd0]
100a5326c:     	stp	x22, x21, [sp, #0xe0]
100a53270:     	stp	x20, x19, [sp, #0xf0]
100a53274:     	stp	x29, x30, [sp, #0x100]
100a53278:     	add	x29, sp, #0x100
100a5327c:     	mov	x21, x0
100a53280:     	ldp	x20, x19, [x2]
100a53284:     	stp	xzr, xzr, [x29, #-0x70]
100a53288:     	stur	xzr, [x29, #-0x60]
100a5328c:     	adrp	x26, 0x10260f000 <__MergedGlobals.122+0x600>
100a53290:     	ldr	x22, [x26, #0xdb0]
100a53294:     	cbz	x22, 0x100a532d4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x78>
100a53298:     	ldr	x8, [x22]
100a5329c:     	cmp	x8, #0x2
100a532a0:     	b.lt	0x100a532b0 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x54>
100a532a4:     	sub	x8, x8, #0x1
100a532a8:     	str	x8, [x22]
100a532ac:     	b	0x100a532d4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x78>
100a532b0:     	ldr	x9, [x22, #0x10]
100a532b4:     	cbz	x9, 0x100a532fc <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xa0>
100a532b8:     	subs	x8, x8, #0x1
100a532bc:     	str	x8, [x22]
100a532c0:     	b.ne	0x100a532d4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x78>
100a532c4:     	ldr	x8, [x22, #0x8]
100a532c8:     	ldr	x8, [x8, #0x30]
100a532cc:     	mov	x0, x22
100a532d0:     	blr	x8
100a532d4:     	adrp	x23, 0x10260f000 <__MergedGlobals.122+0x600>
100a532d8:     	add	x23, x23, #0xd10
100a532dc:     	ldr	x1, [x23]
100a532e0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a532e4:     	ldr	x2, [x8, #0xc10]
100a532e8:     	mov	x0, x21
100a532ec:     	mov	w3, #0x28               ; =40
100a532f0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a532f4:     	mov	x22, x0
100a532f8:     	str	x0, [x23, #0xa0]
100a532fc:     	ldr	x9, [x21, #0x38]
100a53300:     	add	x10, x22, #0x58
100a53304:     	ldr	x8, [x9, #0x8]
100a53308:     	str	x8, [x22, #0x88]
100a5330c:     	str	x10, [x9, #0x8]
100a53310:     	cbz	x8, 0x100a5335c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x100>
100a53314:     	ldrb	w9, [x8, #0x45]
100a53318:     	cmp	w9, #0x1
100a5331c:     	b.eq	0x100a5333c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xe0>
100a53320:     	ldr	x9, [x8, #0x38]
100a53324:     	ldr	x10, [x8, #0x20]
100a53328:     	ldrsw	x11, [x10, #0xa8]
100a5332c:     	add	x10, x10, x11, lsl #1
100a53330:     	add	x10, x10, #0xb8
100a53334:     	cmp	x9, x10
100a53338:     	b.lo	0x100a5335c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x100>
100a5333c:     	ldr	x9, [x22, #0x80]
100a53340:     	cbz	x9, 0x100a5335c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x100>
100a53344:     	ldr	x8, [x8, #0x28]
100a53348:     	str	x8, [x9, #0x10]
100a5334c:     	cbz	x8, 0x100a5335c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x100>
100a53350:     	ldr	x9, [x8]
100a53354:     	add	x9, x9, #0x1
100a53358:     	str	x9, [x8]
100a5335c:     	str	wzr, [x22, #0x40]
100a53360:     	ldr	x8, [x22]
100a53364:     	add	x8, x8, #0x1
100a53368:     	str	x8, [x22]
100a5336c:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a53370:     	ldr	x27, [x27, #0x3a0]
100a53374:     	cmp	x19, x27
100a53378:     	b.eq	0x100a533cc <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x170>
100a5337c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a53380:     	ldr	x8, [x8, #0x380]
100a53384:     	cmp	x19, x8
100a53388:     	b.eq	0x100a5341c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x1c0>
100a5338c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a53390:     	ldr	x8, [x8, #0x388]
100a53394:     	cmp	x19, x8
100a53398:     	b.eq	0x100a5341c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x1c0>
100a5339c:     	ldr	x8, [x19, #0x8]
100a533a0:     	ldr	x9, [x8, #0x60]
100a533a4:     	cbz	x9, 0x100a533d4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x178>
100a533a8:     	ldr	x9, [x9, #0x48]
100a533ac:     	cbz	x9, 0x100a533d4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x178>
100a533b0:     	mov	x0, x19
100a533b4:     	blr	x9
100a533b8:     	sxtw	x0, w0
100a533bc:     	mov	x8, x19
100a533c0:     	cmp	x0, #0x0
100a533c4:     	b.gt	0x100a53428 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x1cc>
100a533c8:     	b	0x100a53410 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x1b4>
100a533cc:     	mov	x8, x27
100a533d0:     	b	0x100a53428 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x1cc>
100a533d4:     	ldr	x9, [x8, #0x70]
100a533d8:     	cbz	x9, 0x100a533e4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x188>
100a533dc:     	ldr	x9, [x9]
100a533e0:     	cbnz	x9, 0x100a533fc <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x1a0>
100a533e4:     	ldr	x9, [x8, #0x68]
100a533e8:     	mov	x8, x19
100a533ec:     	cbz	x9, 0x100a53428 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x1cc>
100a533f0:     	ldr	x9, [x9]
100a533f4:     	mov	x8, x19
100a533f8:     	cbz	x9, 0x100a53428 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x1cc>
100a533fc:     	mov	x0, x19
100a53400:     	blr	x9
100a53404:     	mov	x8, x19
100a53408:     	cmp	x0, #0x0
100a5340c:     	b.gt	0x100a53428 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x1cc>
100a53410:     	cbz	x0, 0x100a5341c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x1c0>
100a53414:     	mov	x23, #0x0               ; =0
100a53418:     	b	0x100a535fc <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x3a0>
100a5341c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a53420:     	add	x8, x8, #0xf78
100a53424:     	ldr	x8, [x8, #0x48]
100a53428:     	mov	x0, x8
100a5342c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a53430:     	mov	x23, x0
100a53434:     	cbz	x0, 0x100a535fc <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x3a0>
100a53438:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5343c:     	ldr	x2, [x8, #0xf40]
100a53440:     	mov	x0, x21
100a53444:     	mov	x1, x23
100a53448:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5344c:     	mov	x24, x0
100a53450:     	ldr	x8, [x23]
100a53454:     	subs	x8, x8, #0x1
100a53458:     	str	x8, [x23]
100a5345c:     	b.eq	0x100a53468 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x20c>
100a53460:     	cbnz	x24, 0x100a5347c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x220>
100a53464:     	b	0x100a535e0 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x384>
100a53468:     	ldr	x8, [x23, #0x8]
100a5346c:     	ldr	x8, [x8, #0x30]
100a53470:     	mov	x0, x23
100a53474:     	blr	x8
100a53478:     	cbz	x24, 0x100a535e0 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x384>
100a5347c:     	mov	w8, #0x64               ; =100
100a53480:     	str	w8, [x22, #0x28]
100a53484:     	mov	x0, x21
100a53488:     	mov	x1, x24
100a5348c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a53490:     	mov	x23, x0
100a53494:     	ldr	x8, [x24]
100a53498:     	subs	x8, x8, #0x1
100a5349c:     	str	x8, [x24]
100a534a0:     	b.eq	0x100a534ac <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x250>
100a534a4:     	cbnz	x23, 0x100a534c0 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x264>
100a534a8:     	b	0x100a535fc <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x3a0>
100a534ac:     	ldr	x8, [x24, #0x8]
100a534b0:     	ldr	x8, [x8, #0x30]
100a534b4:     	mov	x0, x24
100a534b8:     	blr	x8
100a534bc:     	cbz	x23, 0x100a535fc <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x3a0>
100a534c0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a534c4:     	add	x8, x8, #0xf78
100a534c8:     	ldr	x2, [x8, #0x1b8]
100a534cc:     	mov	x0, x21
100a534d0:     	mov	x1, x23
100a534d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a534d8:     	mov	x24, x0
100a534dc:     	ldr	x8, [x23]
100a534e0:     	subs	x8, x8, #0x1
100a534e4:     	str	x8, [x23]
100a534e8:     	b.eq	0x100a535cc <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x370>
100a534ec:     	cbz	x24, 0x100a535e0 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x384>
100a534f0:     	mov	w8, #0x64               ; =100
100a534f4:     	str	w8, [x22, #0x28]
100a534f8:     	mov	x0, x21
100a534fc:     	mov	x1, x24
100a53500:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a53504:     	mov	x23, x0
100a53508:     	ldr	x8, [x24]
100a5350c:     	subs	x8, x8, #0x1
100a53510:     	str	x8, [x24]
100a53514:     	b.eq	0x100a535e8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x38c>
100a53518:     	cbz	x23, 0x100a535fc <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x3a0>
100a5351c:     	adrp	x28, 0x10260f000 <__MergedGlobals.122+0x600>
100a53520:     	ldr	x2, [x28, #0xf48]
100a53524:     	mov	x0, x21
100a53528:     	mov	x1, x23
100a5352c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a53530:     	mov	x25, x0
100a53534:     	cbz	x0, 0x100a538e4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x688>
100a53538:     	mov	w8, #0x66               ; =102
100a5353c:     	str	w8, [x22, #0x28]
100a53540:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a53544:     	ldr	x2, [x8, #0xf50]
100a53548:     	mov	x0, x21
100a5354c:     	mov	x1, x25
100a53550:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a53554:     	mov	x24, x0
100a53558:     	ldr	x8, [x25]
100a5355c:     	subs	x8, x8, #0x1
100a53560:     	str	x8, [x25]
100a53564:     	b.ne	0x100a53578 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x31c>
100a53568:     	ldr	x8, [x25, #0x8]
100a5356c:     	ldr	x8, [x8, #0x30]
100a53570:     	mov	x0, x25
100a53574:     	blr	x8
100a53578:     	cbz	x24, 0x100a538ec <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x690>
100a5357c:     	cmp	x24, x27
100a53580:     	b.eq	0x100a5394c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x6f0>
100a53584:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a53588:     	ldr	x8, [x8, #0x380]
100a5358c:     	mov	w25, #0x1               ; =1
100a53590:     	cmp	x24, x8
100a53594:     	b.eq	0x100a53950 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x6f4>
100a53598:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5359c:     	ldr	x8, [x8, #0x388]
100a535a0:     	cmp	x24, x8
100a535a4:     	b.eq	0x100a53950 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x6f4>
100a535a8:     	ldr	x8, [x24, #0x8]
100a535ac:     	ldr	x9, [x8, #0x60]
100a535b0:     	cbz	x9, 0x100a53910 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x6b4>
100a535b4:     	ldr	x9, [x9, #0x48]
100a535b8:     	cbz	x9, 0x100a53910 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x6b4>
100a535bc:     	mov	x0, x24
100a535c0:     	blr	x9
100a535c4:     	sxtw	x0, w0
100a535c8:     	b	0x100a53944 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x6e8>
100a535cc:     	ldr	x8, [x23, #0x8]
100a535d0:     	ldr	x8, [x8, #0x30]
100a535d4:     	mov	x0, x23
100a535d8:     	blr	x8
100a535dc:     	cbnz	x24, 0x100a534f0 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x294>
100a535e0:     	mov	x23, #0x0               ; =0
100a535e4:     	b	0x100a53600 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x3a4>
100a535e8:     	ldr	x8, [x24, #0x8]
100a535ec:     	ldr	x8, [x8, #0x30]
100a535f0:     	mov	x0, x24
100a535f4:     	blr	x8
100a535f8:     	cbnz	x23, 0x100a5351c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x2c0>
100a535fc:     	mov	x24, #0x0               ; =0
100a53600:     	mov	x25, #0x0               ; =0
100a53604:     	ldr	q0, [x21, #0x60]
100a53608:     	stur	q0, [x29, #-0x70]
100a5360c:     	ldr	x27, [x21, #0x70]
100a53610:     	stur	x27, [x29, #-0x60]
100a53614:     	stp	xzr, xzr, [x21, #0x68]
100a53618:     	str	xzr, [x21, #0x60]
100a5361c:     	mov	w1, #0x64               ; =100
100a53620:     	cbz	x27, 0x100a53654 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x3f8>
100a53624:     	ldr	x8, [x27, #0x18]
100a53628:     	cmp	x8, x22
100a5362c:     	b.eq	0x100a53690 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x434>
100a53630:     	mov	x0, x22
100a53634:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a53638:     	str	x27, [x0, #0x10]
100a5363c:     	ldr	x8, [x27]
100a53640:     	add	x8, x8, #0x1
100a53644:     	str	x8, [x27]
100a53648:     	ldur	x8, [x29, #-0x60]
100a5364c:     	cbnz	x8, 0x100a53664 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x408>
100a53650:     	b	0x100a5368c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x430>
100a53654:     	mov	x0, x22
100a53658:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5365c:     	ldur	x8, [x29, #-0x60]
100a53660:     	cbz	x8, 0x100a5368c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x430>
100a53664:     	ldr	x9, [x8]
100a53668:     	subs	x9, x9, #0x1
100a5366c:     	str	x9, [x8]
100a53670:     	b.ne	0x100a5368c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x430>
100a53674:     	ldr	x9, [x8, #0x8]
100a53678:     	ldr	x9, [x9, #0x30]
100a5367c:     	mov	x27, x0
100a53680:     	mov	x0, x8
100a53684:     	blr	x9
100a53688:     	mov	x0, x27
100a5368c:     	stur	x0, [x29, #-0x60]
100a53690:     	stp	x25, x24, [sp, #0x18]
100a53694:     	stp	x19, x23, [sp, #0x8]
100a53698:     	str	x20, [sp]
100a5369c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a536a0:     	add	x1, x1, #0xbcc
100a536a4:     	mov	x0, x22
100a536a8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a536ac:     	ldr	x0, [x26, #0xdb0]
100a536b0:     	cmp	x22, x0
100a536b4:     	b.ne	0x100a536d8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x47c>
100a536b8:     	ldr	x8, [x0]
100a536bc:     	subs	x8, x8, #0x1
100a536c0:     	str	x8, [x0]
100a536c4:     	b.ne	0x100a536d4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x478>
100a536c8:     	ldr	x8, [x0, #0x8]
100a536cc:     	ldr	x8, [x8, #0x30]
100a536d0:     	blr	x8
100a536d4:     	str	xzr, [x26, #0xdb0]
100a536d8:     	ldr	x8, [x21, #0x38]
100a536dc:     	ldr	x9, [x8, #0x8]
100a536e0:     	ldp	x22, x9, [x9, #0x28]
100a536e4:     	str	x9, [x8, #0x8]
100a536e8:     	mov	w8, #-0x1               ; =-1
100a536ec:     	str	w8, [x22, #0x40]
100a536f0:     	ldr	x0, [x22, #0x10]
100a536f4:     	cbz	x0, 0x100a5370c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x4b0>
100a536f8:     	str	xzr, [x22, #0x10]
100a536fc:     	ldr	x8, [x0]
100a53700:     	subs	x8, x8, #0x1
100a53704:     	str	x8, [x0]
100a53708:     	b.eq	0x100a538c4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x668>
100a5370c:     	ldr	x8, [x22]
100a53710:     	subs	x8, x8, #0x1
100a53714:     	str	x8, [x22]
100a53718:     	b.ne	0x100a5372c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x4d0>
100a5371c:     	ldr	x8, [x22, #0x8]
100a53720:     	ldr	x8, [x8, #0x30]
100a53724:     	mov	x0, x22
100a53728:     	blr	x8
100a5372c:     	str	xzr, [x22, #0x88]
100a53730:     	ldur	q0, [x29, #-0x70]
100a53734:     	str	q0, [sp, #0x30]
100a53738:     	ldur	x8, [x29, #-0x60]
100a5373c:     	str	x8, [sp, #0x40]
100a53740:     	stp	xzr, xzr, [x29, #-0x70]
100a53744:     	stur	xzr, [x29, #-0x60]
100a53748:     	cbz	x23, 0x100a5376c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x510>
100a5374c:     	ldr	x8, [x23]
100a53750:     	subs	x8, x8, #0x1
100a53754:     	str	x8, [x23]
100a53758:     	b.ne	0x100a5376c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x510>
100a5375c:     	ldr	x8, [x23, #0x8]
100a53760:     	ldr	x8, [x8, #0x30]
100a53764:     	mov	x0, x23
100a53768:     	blr	x8
100a5376c:     	cbz	x25, 0x100a53790 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x534>
100a53770:     	ldr	x8, [x25]
100a53774:     	subs	x8, x8, #0x1
100a53778:     	str	x8, [x25]
100a5377c:     	b.ne	0x100a53790 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x534>
100a53780:     	ldr	x8, [x25, #0x8]
100a53784:     	ldr	x8, [x8, #0x30]
100a53788:     	mov	x0, x25
100a5378c:     	blr	x8
100a53790:     	cbz	x24, 0x100a537b4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x558>
100a53794:     	ldr	x8, [x24]
100a53798:     	subs	x8, x8, #0x1
100a5379c:     	str	x8, [x24]
100a537a0:     	b.ne	0x100a537b4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x558>
100a537a4:     	ldr	x8, [x24, #0x8]
100a537a8:     	ldr	x8, [x8, #0x30]
100a537ac:     	mov	x0, x24
100a537b0:     	blr	x8
100a537b4:     	ldr	q0, [sp, #0x30]
100a537b8:     	stur	q0, [x29, #-0x70]
100a537bc:     	ldr	x8, [sp, #0x40]
100a537c0:     	stur	x8, [x29, #-0x60]
100a537c4:     	ldr	x8, [x20]
100a537c8:     	subs	x8, x8, #0x1
100a537cc:     	str	x8, [x20]
100a537d0:     	b.eq	0x100a53890 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x634>
100a537d4:     	ldr	x8, [x19]
100a537d8:     	subs	x8, x8, #0x1
100a537dc:     	str	x8, [x19]
100a537e0:     	b.eq	0x100a538b0 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x654>
100a537e4:     	ldur	x8, [x29, #-0x60]
100a537e8:     	ldp	x0, x20, [x21, #0x60]
100a537ec:     	ldr	x19, [x21, #0x70]
100a537f0:     	ldur	q0, [x29, #-0x70]
100a537f4:     	str	q0, [x21, #0x60]
100a537f8:     	str	x8, [x21, #0x70]
100a537fc:     	cbz	x0, 0x100a5381c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x5c0>
100a53800:     	ldr	x8, [x0]
100a53804:     	subs	x8, x8, #0x1
100a53808:     	str	x8, [x0]
100a5380c:     	b.ne	0x100a5381c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x5c0>
100a53810:     	ldr	x8, [x0, #0x8]
100a53814:     	ldr	x8, [x8, #0x30]
100a53818:     	blr	x8
100a5381c:     	cbz	x20, 0x100a53840 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x5e4>
100a53820:     	ldr	x8, [x20]
100a53824:     	subs	x8, x8, #0x1
100a53828:     	str	x8, [x20]
100a5382c:     	b.ne	0x100a53840 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x5e4>
100a53830:     	ldr	x8, [x20, #0x8]
100a53834:     	ldr	x8, [x8, #0x30]
100a53838:     	mov	x0, x20
100a5383c:     	blr	x8
100a53840:     	mov	x0, #0x0                ; =0
100a53844:     	cbz	x19, 0x100a53870 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x614>
100a53848:     	ldr	x8, [x19]
100a5384c:     	subs	x8, x8, #0x1
100a53850:     	str	x8, [x19]
100a53854:     	b.ne	0x100a53870 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x614>
100a53858:     	ldr	x8, [x19, #0x8]
100a5385c:     	ldr	x8, [x8, #0x30]
100a53860:     	mov	x20, x0
100a53864:     	mov	x0, x19
100a53868:     	blr	x8
100a5386c:     	mov	x0, x20
100a53870:     	ldp	x29, x30, [sp, #0x100]
100a53874:     	ldp	x20, x19, [sp, #0xf0]
100a53878:     	ldp	x22, x21, [sp, #0xe0]
100a5387c:     	ldp	x24, x23, [sp, #0xd0]
100a53880:     	ldp	x26, x25, [sp, #0xc0]
100a53884:     	ldp	x28, x27, [sp, #0xb0]
100a53888:     	add	sp, sp, #0x110
100a5388c:     	ret
100a53890:     	ldr	x8, [x20, #0x8]
100a53894:     	ldr	x8, [x8, #0x30]
100a53898:     	mov	x0, x20
100a5389c:     	blr	x8
100a538a0:     	ldr	x8, [x19]
100a538a4:     	subs	x8, x8, #0x1
100a538a8:     	str	x8, [x19]
100a538ac:     	b.ne	0x100a537e4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x588>
100a538b0:     	ldr	x8, [x19, #0x8]
100a538b4:     	ldr	x8, [x8, #0x30]
100a538b8:     	mov	x0, x19
100a538bc:     	blr	x8
100a538c0:     	b	0x100a537e4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x588>
100a538c4:     	ldr	x8, [x0, #0x8]
100a538c8:     	ldr	x8, [x8, #0x30]
100a538cc:     	blr	x8
100a538d0:     	ldr	x8, [x22]
100a538d4:     	subs	x8, x8, #0x1
100a538d8:     	str	x8, [x22]
100a538dc:     	b.ne	0x100a5372c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x4d0>
100a538e0:     	b	0x100a5371c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x4c0>
100a538e4:     	mov	x24, #0x0               ; =0
100a538e8:     	b	0x100a538f0 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x694>
100a538ec:     	mov	x25, #0x0               ; =0
100a538f0:     	ldr	q0, [x21, #0x60]
100a538f4:     	stur	q0, [x29, #-0x70]
100a538f8:     	ldr	x27, [x21, #0x70]
100a538fc:     	stur	x27, [x29, #-0x60]
100a53900:     	stp	xzr, xzr, [x21, #0x68]
100a53904:     	str	xzr, [x21, #0x60]
100a53908:     	mov	w1, #0x66               ; =102
100a5390c:     	b	0x100a53620 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x3c4>
100a53910:     	ldr	x9, [x8, #0x70]
100a53914:     	cbz	x9, 0x100a5392c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x6d0>
100a53918:     	ldr	x9, [x9]
100a5391c:     	cbz	x9, 0x100a5392c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x6d0>
100a53920:     	mov	x0, x24
100a53924:     	blr	x9
100a53928:     	b	0x100a53944 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x6e8>
100a5392c:     	ldr	x8, [x8, #0x68]
100a53930:     	cbz	x8, 0x100a5394c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x6f0>
100a53934:     	ldr	x8, [x8]
100a53938:     	cbz	x8, 0x100a5394c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x6f0>
100a5393c:     	mov	x0, x24
100a53940:     	blr	x8
100a53944:     	cmp	x0, #0x0
100a53948:     	b.le	0x100a53b7c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x920>
100a5394c:     	mov	w25, #0x0               ; =0
100a53950:     	ldr	x8, [x24]
100a53954:     	subs	x8, x8, #0x1
100a53958:     	str	x8, [x24]
100a5395c:     	b.ne	0x100a53970 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x714>
100a53960:     	ldr	x8, [x24, #0x8]
100a53964:     	ldr	x8, [x8, #0x30]
100a53968:     	mov	x0, x24
100a5396c:     	blr	x8
100a53970:     	cbz	w25, 0x100a53a0c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x7b0>
100a53974:     	ldr	x2, [x28, #0xf48]
100a53978:     	mov	x0, x21
100a5397c:     	mov	x1, x23
100a53980:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a53984:     	mov	x25, x0
100a53988:     	cbz	x0, 0x100a53b50 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x8f4>
100a5398c:     	mov	w8, #0x67               ; =103
100a53990:     	str	w8, [x22, #0x28]
100a53994:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a53998:     	ldr	x2, [x8, #0xf58]
100a5399c:     	mov	x0, x21
100a539a0:     	mov	x1, x25
100a539a4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a539a8:     	mov	x24, x0
100a539ac:     	ldr	x8, [x25]
100a539b0:     	subs	x8, x8, #0x1
100a539b4:     	str	x8, [x25]
100a539b8:     	b.ne	0x100a539cc <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x770>
100a539bc:     	ldr	x8, [x25, #0x8]
100a539c0:     	ldr	x8, [x8, #0x30]
100a539c4:     	mov	x0, x25
100a539c8:     	blr	x8
100a539cc:     	cbz	x24, 0x100a53b58 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x8fc>
100a539d0:     	mov	x0, x24
100a539d4:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a539d8:     	cmn	w0, #0x1
100a539dc:     	b.eq	0x100a53bc8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x96c>
100a539e0:     	ldr	x8, [x24]
100a539e4:     	subs	x8, x8, #0x1
100a539e8:     	str	x8, [x24]
100a539ec:     	b.ne	0x100a53a08 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x7ac>
100a539f0:     	ldr	x8, [x24, #0x8]
100a539f4:     	ldr	x8, [x8, #0x30]
100a539f8:     	mov	x25, x0
100a539fc:     	mov	x0, x24
100a53a00:     	blr	x8
100a53a04:     	mov	x0, x25
100a53a08:     	cbz	w0, 0x100a53c10 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x9b4>
100a53a0c:     	mov	x24, #0x0               ; =0
100a53a10:     	mov	x25, #0x0               ; =0
100a53a14:     	mov	x0, x23
100a53a18:     	ldr	x8, [x0]
100a53a1c:     	add	x8, x8, #0x1
100a53a20:     	str	x8, [x0]
100a53a24:     	ldr	x8, [x21, #0x38]
100a53a28:     	ldr	x9, [x8, #0x8]
100a53a2c:     	ldp	x21, x9, [x9, #0x28]
100a53a30:     	str	x9, [x8, #0x8]
100a53a34:     	mov	w8, #-0x1               ; =-1
100a53a38:     	str	w8, [x21, #0x40]
100a53a3c:     	ldr	x8, [x21, #0x10]
100a53a40:     	mov	x22, x0
100a53a44:     	cbz	x8, 0x100a53a70 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x814>
100a53a48:     	str	xzr, [x21, #0x10]
100a53a4c:     	ldr	x9, [x8]
100a53a50:     	subs	x9, x9, #0x1
100a53a54:     	str	x9, [x8]
100a53a58:     	b.ne	0x100a53a70 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x814>
100a53a5c:     	ldr	x9, [x8, #0x8]
100a53a60:     	ldr	x9, [x9, #0x30]
100a53a64:     	mov	x0, x8
100a53a68:     	blr	x9
100a53a6c:     	mov	x0, x22
100a53a70:     	ldr	x8, [x21]
100a53a74:     	subs	x8, x8, #0x1
100a53a78:     	str	x8, [x21]
100a53a7c:     	b.eq	0x100a53a9c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x840>
100a53a80:     	str	xzr, [x21, #0x88]
100a53a84:     	ldr	x8, [x23]
100a53a88:     	subs	x8, x8, #0x1
100a53a8c:     	str	x8, [x23]
100a53a90:     	b.eq	0x100a53ac4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x868>
100a53a94:     	cbnz	x25, 0x100a53adc <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x880>
100a53a98:     	b	0x100a53b00 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x8a4>
100a53a9c:     	ldr	x8, [x21, #0x8]
100a53aa0:     	ldr	x8, [x8, #0x30]
100a53aa4:     	mov	x0, x21
100a53aa8:     	blr	x8
100a53aac:     	mov	x0, x22
100a53ab0:     	str	xzr, [x21, #0x88]
100a53ab4:     	ldr	x8, [x23]
100a53ab8:     	subs	x8, x8, #0x1
100a53abc:     	str	x8, [x23]
100a53ac0:     	b.ne	0x100a53a94 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x838>
100a53ac4:     	ldr	x8, [x23, #0x8]
100a53ac8:     	ldr	x8, [x8, #0x30]
100a53acc:     	mov	x0, x23
100a53ad0:     	blr	x8
100a53ad4:     	mov	x0, x22
100a53ad8:     	cbz	x25, 0x100a53b00 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x8a4>
100a53adc:     	ldr	x8, [x25]
100a53ae0:     	subs	x8, x8, #0x1
100a53ae4:     	str	x8, [x25]
100a53ae8:     	b.ne	0x100a53b00 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x8a4>
100a53aec:     	ldr	x8, [x25, #0x8]
100a53af0:     	ldr	x8, [x8, #0x30]
100a53af4:     	mov	x0, x25
100a53af8:     	blr	x8
100a53afc:     	mov	x0, x22
100a53b00:     	cbz	x24, 0x100a53b28 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x8cc>
100a53b04:     	ldr	x8, [x24]
100a53b08:     	subs	x8, x8, #0x1
100a53b0c:     	str	x8, [x24]
100a53b10:     	b.ne	0x100a53b28 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x8cc>
100a53b14:     	ldr	x8, [x24, #0x8]
100a53b18:     	ldr	x8, [x8, #0x30]
100a53b1c:     	mov	x0, x24
100a53b20:     	blr	x8
100a53b24:     	mov	x0, x22
100a53b28:     	ldr	x8, [x20]
100a53b2c:     	subs	x8, x8, #0x1
100a53b30:     	str	x8, [x20]
100a53b34:     	b.ne	0x100a53848 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x5ec>
100a53b38:     	ldr	x8, [x20, #0x8]
100a53b3c:     	ldr	x8, [x8, #0x30]
100a53b40:     	mov	x0, x20
100a53b44:     	blr	x8
100a53b48:     	mov	x0, x22
100a53b4c:     	b	0x100a53848 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x5ec>
100a53b50:     	mov	x24, #0x0               ; =0
100a53b54:     	b	0x100a53b5c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x900>
100a53b58:     	mov	x25, #0x0               ; =0
100a53b5c:     	ldr	q0, [x21, #0x60]
100a53b60:     	stur	q0, [x29, #-0x70]
100a53b64:     	ldr	x27, [x21, #0x70]
100a53b68:     	stur	x27, [x29, #-0x60]
100a53b6c:     	stp	xzr, xzr, [x21, #0x68]
100a53b70:     	str	xzr, [x21, #0x60]
100a53b74:     	mov	w1, #0x67               ; =103
100a53b78:     	b	0x100a53620 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x3c4>
100a53b7c:     	cbz	x0, 0x100a53950 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x6f4>
100a53b80:     	ldr	q0, [x21, #0x60]
100a53b84:     	stur	q0, [x29, #-0x70]
100a53b88:     	ldr	x27, [x21, #0x70]
100a53b8c:     	stur	x27, [x29, #-0x60]
100a53b90:     	stp	xzr, xzr, [x21, #0x68]
100a53b94:     	str	xzr, [x21, #0x60]
100a53b98:     	ldr	x8, [x24]
100a53b9c:     	subs	x8, x8, #0x1
100a53ba0:     	str	x8, [x24]
100a53ba4:     	b.ne	0x100a53bb8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x95c>
100a53ba8:     	ldr	x8, [x24, #0x8]
100a53bac:     	ldr	x8, [x8, #0x30]
100a53bb0:     	mov	x0, x24
100a53bb4:     	blr	x8
100a53bb8:     	mov	x24, #0x0               ; =0
100a53bbc:     	mov	x25, #0x0               ; =0
100a53bc0:     	mov	w1, #0x66               ; =102
100a53bc4:     	b	0x100a53620 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x3c4>
100a53bc8:     	ldr	q0, [x21, #0x60]
100a53bcc:     	stur	q0, [x29, #-0x70]
100a53bd0:     	ldr	x27, [x21, #0x70]
100a53bd4:     	stur	x27, [x29, #-0x60]
100a53bd8:     	stp	xzr, xzr, [x21, #0x68]
100a53bdc:     	str	xzr, [x21, #0x60]
100a53be0:     	ldr	x8, [x24]
100a53be4:     	subs	x8, x8, #0x1
100a53be8:     	str	x8, [x24]
100a53bec:     	b.ne	0x100a53c00 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x9a4>
100a53bf0:     	ldr	x8, [x24, #0x8]
100a53bf4:     	ldr	x8, [x8, #0x30]
100a53bf8:     	mov	x0, x24
100a53bfc:     	blr	x8
100a53c00:     	mov	x24, #0x0               ; =0
100a53c04:     	mov	x25, #0x0               ; =0
100a53c08:     	mov	w1, #0x67               ; =103
100a53c0c:     	b	0x100a53620 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x3c4>
100a53c10:     	ldr	x2, [x28, #0xf48]
100a53c14:     	mov	x0, x21
100a53c18:     	mov	x1, x23
100a53c1c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a53c20:     	mov	x25, x0
100a53c24:     	cbz	x0, 0x100a53cf4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xa98>
100a53c28:     	mov	w8, #0x68               ; =104
100a53c2c:     	str	w8, [x22, #0x28]
100a53c30:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a53c34:     	ldr	x2, [x8, #0xf60]
100a53c38:     	mov	x0, x21
100a53c3c:     	mov	x1, x25
100a53c40:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a53c44:     	mov	x24, x0
100a53c48:     	ldr	x8, [x25]
100a53c4c:     	subs	x8, x8, #0x1
100a53c50:     	str	x8, [x25]
100a53c54:     	b.ne	0x100a53c68 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xa0c>
100a53c58:     	ldr	x8, [x25, #0x8]
100a53c5c:     	ldr	x8, [x8, #0x30]
100a53c60:     	mov	x0, x25
100a53c64:     	blr	x8
100a53c68:     	cbz	x24, 0x100a53cfc <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xaa0>
100a53c6c:     	mov	x0, x24
100a53c70:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a53c74:     	cmn	w0, #0x1
100a53c78:     	b.eq	0x100a53d20 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xac4>
100a53c7c:     	ldr	x8, [x24]
100a53c80:     	subs	x8, x8, #0x1
100a53c84:     	str	x8, [x24]
100a53c88:     	b.ne	0x100a53ca4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xa48>
100a53c8c:     	ldr	x8, [x24, #0x8]
100a53c90:     	ldr	x8, [x8, #0x30]
100a53c94:     	mov	x25, x0
100a53c98:     	mov	x0, x24
100a53c9c:     	blr	x8
100a53ca0:     	mov	x0, x25
100a53ca4:     	cbnz	w0, 0x100a53a0c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x7b0>
100a53ca8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a53cac:     	ldr	x0, [x8, #0xc18]
100a53cb0:     	ldr	x24, [x0, #0x20]
100a53cb4:     	ldrb	w8, [x24, #0xa]
100a53cb8:     	cbz	w8, 0x100a53f68 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xd0c>
100a53cbc:     	ldr	w8, [x24, #0xc]
100a53cc0:     	cbnz	w8, 0x100a53cd8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xa7c>
100a53cc4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a53cc8:     	ldr	w8, [x9, #0xc94]
100a53ccc:     	add	w10, w8, #0x1
100a53cd0:     	str	w10, [x9, #0xc94]
100a53cd4:     	str	w8, [x24, #0xc]
100a53cd8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a53cdc:     	ldr	w10, [x9, #0xca0]
100a53ce0:     	cmp	w8, w10
100a53ce4:     	b.ne	0x100a53d68 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xb0c>
100a53ce8:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a53cec:     	ldr	x0, [x8, #0xdb8]
100a53cf0:     	b	0x100a53d88 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xb2c>
100a53cf4:     	mov	x24, #0x0               ; =0
100a53cf8:     	b	0x100a53d00 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xaa4>
100a53cfc:     	mov	x25, #0x0               ; =0
100a53d00:     	ldr	q0, [x21, #0x60]
100a53d04:     	stur	q0, [x29, #-0x70]
100a53d08:     	ldr	x27, [x21, #0x70]
100a53d0c:     	stur	x27, [x29, #-0x60]
100a53d10:     	stp	xzr, xzr, [x21, #0x68]
100a53d14:     	str	xzr, [x21, #0x60]
100a53d18:     	mov	w1, #0x68               ; =104
100a53d1c:     	b	0x100a53620 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x3c4>
100a53d20:     	ldr	q0, [x21, #0x60]
100a53d24:     	stur	q0, [x29, #-0x70]
100a53d28:     	ldr	x27, [x21, #0x70]
100a53d2c:     	stur	x27, [x29, #-0x60]
100a53d30:     	stp	xzr, xzr, [x21, #0x68]
100a53d34:     	str	xzr, [x21, #0x60]
100a53d38:     	ldr	x8, [x24]
100a53d3c:     	subs	x8, x8, #0x1
100a53d40:     	str	x8, [x24]
100a53d44:     	b.ne	0x100a53d58 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xafc>
100a53d48:     	ldr	x8, [x24, #0x8]
100a53d4c:     	ldr	x8, [x8, #0x30]
100a53d50:     	mov	x0, x24
100a53d54:     	blr	x8
100a53d58:     	mov	x24, #0x0               ; =0
100a53d5c:     	mov	x25, #0x0               ; =0
100a53d60:     	mov	w1, #0x68               ; =104
100a53d64:     	b	0x100a53620 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x3c4>
100a53d68:     	str	w8, [x9, #0xca0]
100a53d6c:     	adrp	x25, 0x10260f000 <__MergedGlobals.122+0x600>
100a53d70:     	add	x25, x25, #0xdb8
100a53d74:     	ldr	x1, [x25, #0x1b0]
100a53d78:     	ldr	x2, [x1, #0x18]
100a53d7c:     	mov	x0, x24
100a53d80:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a53d84:     	str	x0, [x25]
100a53d88:     	tbnz	x0, #0x3f, 0x100a53fa8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xd4c>
100a53d8c:     	ldrb	w8, [x24, #0x9]
100a53d90:     	mov	w9, #0x1                ; =1
100a53d94:     	lsl	x8, x9, x8
100a53d98:     	add	x8, x24, x8
100a53d9c:     	add	x25, x8, #0x20
100a53da0:     	add	x8, x25, x0, lsl #4
100a53da4:     	ldr	x1, [x8, #0x8]
100a53da8:     	cbz	x1, 0x100a53f7c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xd20>
100a53dac:     	mov	w8, #0x6b               ; =107
100a53db0:     	str	w8, [x22, #0x28]
100a53db4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a53db8:     	ldr	x2, [x8, #0xf70]
100a53dbc:     	mov	x0, x21
100a53dc0:     	mov	x3, x20
100a53dc4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a53dc8:     	cbnz	x0, 0x100a53e18 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xbbc>
100a53dcc:     	mov	x8, x21
100a53dd0:     	ldr	q0, [x8, #0x60]!
100a53dd4:     	stur	q0, [x29, #-0x70]
100a53dd8:     	ldr	x9, [x21, #0x70]
100a53ddc:     	stur	x9, [x29, #-0x60]
100a53de0:     	stp	xzr, xzr, [x8]
100a53de4:     	str	xzr, [x8, #0x10]
100a53de8:     	ldur	q0, [x29, #-0x70]
100a53dec:     	str	q0, [sp, #0x50]
100a53df0:     	ldur	x8, [x29, #-0x60]
100a53df4:     	str	x8, [sp, #0x60]
100a53df8:     	mov	x24, #0x0               ; =0
100a53dfc:     	mov	x25, #0x0               ; =0
100a53e00:     	ldr	q0, [sp, #0x50]
100a53e04:     	stur	q0, [x29, #-0x70]
100a53e08:     	ldr	x27, [sp, #0x60]
100a53e0c:     	stur	x27, [x29, #-0x60]
100a53e10:     	mov	w1, #0x6b               ; =107
100a53e14:     	b	0x100a53620 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x3c4>
100a53e18:     	mov	x28, x26
100a53e1c:     	mov	x24, x0
100a53e20:     	bl	0x1024b0e04 <_MAKE_UNPACK_ITERATOR>
100a53e24:     	mov	x26, x0
100a53e28:     	ldr	x8, [x24]
100a53e2c:     	subs	x8, x8, #0x1
100a53e30:     	str	x8, [x24]
100a53e34:     	b.ne	0x100a53e48 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xbec>
100a53e38:     	mov	x0, x24
100a53e3c:     	ldr	x8, [x24, #0x8]
100a53e40:     	ldr	x8, [x8, #0x30]
100a53e44:     	blr	x8
100a53e48:     	cbz	x26, 0x100a53ed4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xc78>
100a53e4c:     	ldr	x8, [x26, #0x8]
100a53e50:     	ldr	x8, [x8, #0xe0]
100a53e54:     	mov	x0, x26
100a53e58:     	blr	x8
100a53e5c:     	mov	x25, x0
100a53e60:     	cbz	x0, 0x100a53fc4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xd68>
100a53e64:     	ldr	x8, [x26, #0x8]
100a53e68:     	ldr	x8, [x8, #0xe0]
100a53e6c:     	mov	x0, x26
100a53e70:     	blr	x8
100a53e74:     	cbz	x0, 0x100a53fd8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xd7c>
100a53e78:     	mov	x24, x0
100a53e7c:     	sub	x1, x29, #0x70
100a53e80:     	mov	x0, x21
100a53e84:     	mov	x2, x26
100a53e88:     	mov	w3, #0x2                ; =2
100a53e8c:     	bl	0x100a54108 <_UNPACK_ITERATOR_CHECK>
100a53e90:     	tbz	w0, #0x0, 0x100a53fec <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xd90>
100a53e94:     	ldr	x8, [x26]
100a53e98:     	subs	x8, x8, #0x1
100a53e9c:     	str	x8, [x26]
100a53ea0:     	b.eq	0x100a53ee8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xc8c>
100a53ea4:     	ldr	x8, [x25]
100a53ea8:     	cbz	x8, 0x100a53f00 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xca4>
100a53eac:     	ldr	x8, [x24]
100a53eb0:     	cbz	x8, 0x100a53f18 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xcbc>
100a53eb4:     	mov	x0, x25
100a53eb8:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a53ebc:     	cmn	w0, #0x1
100a53ec0:     	b.eq	0x100a53f38 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xcdc>
100a53ec4:     	cmp	w0, #0x1
100a53ec8:     	b.ne	0x100a53f5c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xd00>
100a53ecc:     	mov	x0, x25
100a53ed0:     	b	0x100a53a18 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x7bc>
100a53ed4:     	mov	x8, x21
100a53ed8:     	ldr	q0, [x8, #0x60]!
100a53edc:     	stur	q0, [x29, #-0x70]
100a53ee0:     	mov	x26, x28
100a53ee4:     	b	0x100a53dd8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xb7c>
100a53ee8:     	ldr	x8, [x26, #0x8]
100a53eec:     	ldr	x8, [x8, #0x30]
100a53ef0:     	mov	x0, x26
100a53ef4:     	blr	x8
100a53ef8:     	ldr	x8, [x25]
100a53efc:     	cbnz	x8, 0x100a53eac <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xc50>
100a53f00:     	ldr	x8, [x25, #0x8]
100a53f04:     	ldr	x8, [x8, #0x30]
100a53f08:     	mov	x0, x25
100a53f0c:     	blr	x8
100a53f10:     	ldr	x8, [x24]
100a53f14:     	cbnz	x8, 0x100a53eb4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xc58>
100a53f18:     	ldr	x8, [x24, #0x8]
100a53f1c:     	ldr	x8, [x8, #0x30]
100a53f20:     	mov	x0, x24
100a53f24:     	blr	x8
100a53f28:     	mov	x0, x25
100a53f2c:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a53f30:     	cmn	w0, #0x1
100a53f34:     	b.ne	0x100a53ec4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xc68>
100a53f38:     	ldr	q0, [x21, #0x60]
100a53f3c:     	stur	q0, [x29, #-0x70]
100a53f40:     	ldr	x27, [x21, #0x70]
100a53f44:     	stur	x27, [x29, #-0x60]
100a53f48:     	stp	xzr, xzr, [x21, #0x68]
100a53f4c:     	str	xzr, [x21, #0x60]
100a53f50:     	mov	w1, #0x6c               ; =108
100a53f54:     	mov	x26, x28
100a53f58:     	b	0x100a53620 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x3c4>
100a53f5c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a53f60:     	ldr	x0, [x8, #0xf78]
100a53f64:     	b	0x100a53a18 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0x7bc>
100a53f68:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a53f6c:     	ldr	x1, [x8, #0xf68]
100a53f70:     	bl	0x100a4f8a4 <_GET_STRING_DICT_VALUE>
100a53f74:     	mov	x1, x0
100a53f78:     	b	0x100a53fa4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xd48>
100a53f7c:     	adrp	x27, 0x10260f000 <__MergedGlobals.122+0x600>
100a53f80:     	add	x27, x27, #0xdb8
100a53f84:     	ldr	x1, [x27, #0x1b0]
100a53f88:     	ldr	x2, [x1, #0x18]
100a53f8c:     	mov	x0, x24
100a53f90:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a53f94:     	str	x0, [x27]
100a53f98:     	tbnz	x0, #0x3f, 0x100a53fa8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xd4c>
100a53f9c:     	add	x8, x25, x0, lsl #4
100a53fa0:     	ldr	x1, [x8, #0x8]
100a53fa4:     	cbnz	x1, 0x100a53dac <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xb50>
100a53fa8:     	sub	x1, x29, #0x70
100a53fac:     	add	x2, sp, #0x70
100a53fb0:     	mov	x0, x21
100a53fb4:     	bl	0x1024b126c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.1>
100a53fb8:     	tbnz	w0, #0x0, 0x100a53de8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xb8c>
100a53fbc:     	ldr	x1, [sp, #0x70]
100a53fc0:     	b	0x100a53dac <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xb50>
100a53fc4:     	sub	x1, x29, #0x70
100a53fc8:     	add	x2, sp, #0x70
100a53fcc:     	mov	x0, x21
100a53fd0:     	bl	0x1024b1380 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.3>
100a53fd4:     	b	0x100a53fe8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xd8c>
100a53fd8:     	sub	x1, x29, #0x70
100a53fdc:     	add	x2, sp, #0x70
100a53fe0:     	mov	x0, x21
100a53fe4:     	bl	0x1024b1318 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.2>
100a53fe8:     	ldr	x24, [sp, #0x70]
100a53fec:     	ldur	q0, [x29, #-0x70]
100a53ff0:     	str	q0, [sp, #0x70]
100a53ff4:     	ldur	x8, [x29, #-0x60]
100a53ff8:     	str	x8, [sp, #0x80]
100a53ffc:     	stp	xzr, xzr, [x29, #-0x68]
100a54000:     	stur	xzr, [x29, #-0x70]
100a54004:     	ldr	x8, [x26]
100a54008:     	subs	x8, x8, #0x1
100a5400c:     	str	x8, [x26]
100a54010:     	b.ne	0x100a54024 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xdc8>
100a54014:     	ldr	x8, [x26, #0x8]
100a54018:     	ldr	x8, [x8, #0x30]
100a5401c:     	mov	x0, x26
100a54020:     	blr	x8
100a54024:     	ldr	q0, [sp, #0x70]
100a54028:     	str	q0, [sp, #0x50]
100a5402c:     	ldr	x8, [sp, #0x80]
100a54030:     	str	x8, [sp, #0x60]
100a54034:     	stp	xzr, xzr, [x29, #-0x68]
100a54038:     	stur	xzr, [x29, #-0x70]
100a5403c:     	cbz	x25, 0x100a54060 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xe04>
100a54040:     	ldr	x8, [x25]
100a54044:     	subs	x8, x8, #0x1
100a54048:     	str	x8, [x25]
100a5404c:     	b.ne	0x100a54060 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xe04>
100a54050:     	ldr	x8, [x25, #0x8]
100a54054:     	ldr	x8, [x8, #0x30]
100a54058:     	mov	x0, x25
100a5405c:     	blr	x8
100a54060:     	mov	x26, x28
100a54064:     	cbz	x24, 0x100a53df8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xb9c>
100a54068:     	ldr	x8, [x24]
100a5406c:     	subs	x8, x8, #0x1
100a54070:     	str	x8, [x24]
100a54074:     	b.ne	0x100a53df8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xb9c>
100a54078:     	ldr	x8, [x24, #0x8]
100a5407c:     	ldr	x8, [x8, #0x30]
100a54080:     	mov	x0, x24
100a54084:     	blr	x8
100a54088:     	b	0x100a53df8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type+0xb9c>

0000000100a54380 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path>:
100a54380:     	sub	sp, sp, #0xa0
100a54384:     	stp	x26, x25, [sp, #0x50]
100a54388:     	stp	x24, x23, [sp, #0x60]
100a5438c:     	stp	x22, x21, [sp, #0x70]
100a54390:     	stp	x20, x19, [sp, #0x80]
100a54394:     	stp	x29, x30, [sp, #0x90]
100a54398:     	add	x29, sp, #0x90
100a5439c:     	mov	x20, x0
100a543a0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a543a4:     	ldr	x8, [x8, #0x10]
100a543a8:     	ldr	x8, [x8]
100a543ac:     	str	x8, [sp, #0x48]
100a543b0:     	ldr	x19, [x2]
100a543b4:     	stp	xzr, xzr, [sp, #0x10]
100a543b8:     	str	xzr, [sp, #0x20]
100a543bc:     	adrp	x26, 0x10260f000 <__MergedGlobals.122+0x600>
100a543c0:     	ldr	x21, [x26, #0xdc0]
100a543c4:     	cbz	x21, 0x100a54404 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x84>
100a543c8:     	ldr	x8, [x21]
100a543cc:     	cmp	x8, #0x2
100a543d0:     	b.lt	0x100a543e0 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x60>
100a543d4:     	sub	x8, x8, #0x1
100a543d8:     	str	x8, [x21]
100a543dc:     	b	0x100a54404 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x84>
100a543e0:     	ldr	x9, [x21, #0x10]
100a543e4:     	cbz	x9, 0x100a5442c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0xac>
100a543e8:     	subs	x8, x8, #0x1
100a543ec:     	str	x8, [x21]
100a543f0:     	b.ne	0x100a54404 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x84>
100a543f4:     	ldr	x8, [x21, #0x8]
100a543f8:     	ldr	x8, [x8, #0x30]
100a543fc:     	mov	x0, x21
100a54400:     	blr	x8
100a54404:     	adrp	x22, 0x10260f000 <__MergedGlobals.122+0x600>
100a54408:     	add	x22, x22, #0xd60
100a5440c:     	ldr	x1, [x22]
100a54410:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a54414:     	ldr	x2, [x8, #0xc10]
100a54418:     	mov	x0, x20
100a5441c:     	mov	w3, #0x10               ; =16
100a54420:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a54424:     	mov	x21, x0
100a54428:     	str	x0, [x22, #0x60]
100a5442c:     	ldr	x9, [x20, #0x38]
100a54430:     	add	x10, x21, #0x58
100a54434:     	ldr	x8, [x9, #0x8]
100a54438:     	str	x8, [x21, #0x88]
100a5443c:     	str	x10, [x9, #0x8]
100a54440:     	cbz	x8, 0x100a5448c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x10c>
100a54444:     	ldrb	w9, [x8, #0x45]
100a54448:     	cmp	w9, #0x1
100a5444c:     	b.eq	0x100a5446c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0xec>
100a54450:     	ldr	x9, [x8, #0x38]
100a54454:     	ldr	x10, [x8, #0x20]
100a54458:     	ldrsw	x11, [x10, #0xa8]
100a5445c:     	add	x10, x10, x11, lsl #1
100a54460:     	add	x10, x10, #0xb8
100a54464:     	cmp	x9, x10
100a54468:     	b.lo	0x100a5448c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x10c>
100a5446c:     	ldr	x9, [x21, #0x80]
100a54470:     	cbz	x9, 0x100a5448c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x10c>
100a54474:     	ldr	x8, [x8, #0x28]
100a54478:     	str	x8, [x9, #0x10]
100a5447c:     	cbz	x8, 0x100a5448c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x10c>
100a54480:     	ldr	x9, [x8]
100a54484:     	add	x9, x9, #0x1
100a54488:     	str	x9, [x8]
100a5448c:     	str	wzr, [x21, #0x40]
100a54490:     	ldr	x8, [x21]
100a54494:     	add	x8, x8, #0x1
100a54498:     	str	x8, [x21]
100a5449c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a544a0:     	ldr	x0, [x0, #0x3a0]
100a544a4:     	cmp	x19, x0
100a544a8:     	b.eq	0x100a54568 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x1e8>
100a544ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a544b0:     	ldr	x8, [x8, #0x380]
100a544b4:     	cmp	x19, x8
100a544b8:     	b.eq	0x100a5455c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x1dc>
100a544bc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a544c0:     	ldr	x8, [x8, #0x388]
100a544c4:     	cmp	x19, x8
100a544c8:     	b.eq	0x100a5455c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x1dc>
100a544cc:     	ldr	x8, [x19, #0x8]
100a544d0:     	ldr	x9, [x8, #0x60]
100a544d4:     	cbz	x9, 0x100a544fc <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x17c>
100a544d8:     	ldr	x9, [x9, #0x48]
100a544dc:     	cbz	x9, 0x100a544fc <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x17c>
100a544e0:     	mov	x0, x19
100a544e4:     	blr	x9
100a544e8:     	sxtw	x8, w0
100a544ec:     	mov	x0, x19
100a544f0:     	cmp	x8, #0x0
100a544f4:     	b.gt	0x100a54568 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x1e8>
100a544f8:     	b	0x100a54558 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x1d8>
100a544fc:     	ldr	x9, [x8, #0x70]
100a54500:     	cbz	x9, 0x100a54528 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x1a8>
100a54504:     	ldr	x9, [x9]
100a54508:     	cbz	x9, 0x100a54528 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x1a8>
100a5450c:     	mov	x0, x19
100a54510:     	blr	x9
100a54514:     	mov	x8, x0
100a54518:     	mov	x0, x19
100a5451c:     	cmp	x8, #0x0
100a54520:     	b.gt	0x100a54568 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x1e8>
100a54524:     	b	0x100a54558 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x1d8>
100a54528:     	ldr	x8, [x8, #0x68]
100a5452c:     	mov	x0, x19
100a54530:     	cbz	x8, 0x100a54568 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x1e8>
100a54534:     	ldr	x8, [x8]
100a54538:     	mov	x0, x19
100a5453c:     	cbz	x8, 0x100a54568 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x1e8>
100a54540:     	mov	x0, x19
100a54544:     	blr	x8
100a54548:     	mov	x8, x0
100a5454c:     	mov	x0, x19
100a54550:     	cmp	x8, #0x0
100a54554:     	b.gt	0x100a54568 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x1e8>
100a54558:     	cbnz	x8, 0x100a5467c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x2fc>
100a5455c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a54560:     	add	x8, x8, #0xf78
100a54564:     	ldr	x0, [x8, #0x48]
100a54568:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a5456c:     	cbz	x0, 0x100a5467c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x2fc>
100a54570:     	mov	x23, x0
100a54574:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a54578:     	ldr	x2, [x8, #0xf80]
100a5457c:     	mov	x0, x20
100a54580:     	mov	x1, x23
100a54584:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a54588:     	mov	x22, x0
100a5458c:     	ldr	x8, [x23]
100a54590:     	subs	x8, x8, #0x1
100a54594:     	str	x8, [x23]
100a54598:     	b.eq	0x100a545a4 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x224>
100a5459c:     	cbnz	x22, 0x100a545b8 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x238>
100a545a0:     	b	0x100a54680 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x300>
100a545a4:     	ldr	x8, [x23, #0x8]
100a545a8:     	ldr	x8, [x8, #0x30]
100a545ac:     	mov	x0, x23
100a545b0:     	blr	x8
100a545b4:     	cbz	x22, 0x100a54680 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x300>
100a545b8:     	mov	w8, #0x70               ; =112
100a545bc:     	str	w8, [x21, #0x28]
100a545c0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a545c4:     	ldr	x2, [x8, #0xf88]
100a545c8:     	mov	x0, x20
100a545cc:     	mov	x1, x22
100a545d0:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100a545d4:     	mov	x24, x0
100a545d8:     	ldr	x8, [x22]
100a545dc:     	subs	x8, x8, #0x1
100a545e0:     	str	x8, [x22]
100a545e4:     	b.eq	0x100a545f0 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x270>
100a545e8:     	cbnz	x24, 0x100a54604 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x284>
100a545ec:     	b	0x100a5467c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x2fc>
100a545f0:     	ldr	x8, [x22, #0x8]
100a545f4:     	ldr	x8, [x8, #0x30]
100a545f8:     	mov	x0, x22
100a545fc:     	blr	x8
100a54600:     	cbz	x24, 0x100a5467c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x2fc>
100a54604:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a54608:     	ldr	x2, [x8, #0xf40]
100a5460c:     	mov	x0, x20
100a54610:     	mov	x1, x24
100a54614:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a54618:     	mov	x23, x0
100a5461c:     	ldr	x8, [x24]
100a54620:     	subs	x8, x8, #0x1
100a54624:     	str	x8, [x24]
100a54628:     	b.eq	0x100a54668 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x2e8>
100a5462c:     	cbz	x23, 0x100a5467c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x2fc>
100a54630:     	mov	w8, #0x70               ; =112
100a54634:     	str	w8, [x21, #0x28]
100a54638:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5463c:     	ldr	x2, [x8, #0xf90]
100a54640:     	mov	x0, x20
100a54644:     	mov	x1, x23
100a54648:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a5464c:     	mov	x22, x0
100a54650:     	ldr	x8, [x23]
100a54654:     	subs	x8, x8, #0x1
100a54658:     	str	x8, [x23]
100a5465c:     	b.eq	0x100a548f0 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x570>
100a54660:     	cbnz	x22, 0x100a54904 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x584>
100a54664:     	b	0x100a54680 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x300>
100a54668:     	ldr	x8, [x24, #0x8]
100a5466c:     	ldr	x8, [x8, #0x30]
100a54670:     	mov	x0, x24
100a54674:     	blr	x8
100a54678:     	cbnz	x23, 0x100a54630 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x2b0>
100a5467c:     	mov	x22, #0x0               ; =0
100a54680:     	ldr	q0, [x20, #0x60]
100a54684:     	str	q0, [sp, #0x10]
100a54688:     	ldr	x23, [x20, #0x70]
100a5468c:     	str	x23, [sp, #0x20]
100a54690:     	stp	xzr, xzr, [x20, #0x68]
100a54694:     	str	xzr, [x20, #0x60]
100a54698:     	mov	w1, #0x70               ; =112
100a5469c:     	cbz	x23, 0x100a546d0 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x350>
100a546a0:     	ldr	x8, [x23, #0x18]
100a546a4:     	cmp	x8, x21
100a546a8:     	b.eq	0x100a5470c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x38c>
100a546ac:     	mov	x0, x21
100a546b0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a546b4:     	str	x23, [x0, #0x10]
100a546b8:     	ldr	x8, [x23]
100a546bc:     	add	x8, x8, #0x1
100a546c0:     	str	x8, [x23]
100a546c4:     	ldr	x8, [sp, #0x20]
100a546c8:     	cbnz	x8, 0x100a546e0 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x360>
100a546cc:     	b	0x100a54708 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x388>
100a546d0:     	mov	x0, x21
100a546d4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a546d8:     	ldr	x8, [sp, #0x20]
100a546dc:     	cbz	x8, 0x100a54708 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x388>
100a546e0:     	ldr	x9, [x8]
100a546e4:     	subs	x9, x9, #0x1
100a546e8:     	str	x9, [x8]
100a546ec:     	b.ne	0x100a54708 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x388>
100a546f0:     	ldr	x9, [x8, #0x8]
100a546f4:     	ldr	x9, [x9, #0x30]
100a546f8:     	mov	x23, x0
100a546fc:     	mov	x0, x8
100a54700:     	blr	x9
100a54704:     	mov	x0, x23
100a54708:     	str	x0, [sp, #0x20]
100a5470c:     	stp	x19, x22, [sp]
100a54710:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a54714:     	add	x1, x1, #0x9e6
100a54718:     	mov	x0, x21
100a5471c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a54720:     	ldr	x0, [x26, #0xdc0]
100a54724:     	cmp	x21, x0
100a54728:     	b.ne	0x100a5474c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x3cc>
100a5472c:     	ldr	x8, [x0]
100a54730:     	subs	x8, x8, #0x1
100a54734:     	str	x8, [x0]
100a54738:     	b.ne	0x100a54748 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x3c8>
100a5473c:     	ldr	x8, [x0, #0x8]
100a54740:     	ldr	x8, [x8, #0x30]
100a54744:     	blr	x8
100a54748:     	str	xzr, [x26, #0xdc0]
100a5474c:     	ldr	x8, [x20, #0x38]
100a54750:     	ldr	x9, [x8, #0x8]
100a54754:     	ldp	x21, x9, [x9, #0x28]
100a54758:     	str	x9, [x8, #0x8]
100a5475c:     	mov	w8, #-0x1               ; =-1
100a54760:     	str	w8, [x21, #0x40]
100a54764:     	ldr	x0, [x21, #0x10]
100a54768:     	cbz	x0, 0x100a54780 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x400>
100a5476c:     	str	xzr, [x21, #0x10]
100a54770:     	ldr	x8, [x0]
100a54774:     	subs	x8, x8, #0x1
100a54778:     	str	x8, [x0]
100a5477c:     	b.eq	0x100a548d0 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x550>
100a54780:     	ldr	x8, [x21]
100a54784:     	subs	x8, x8, #0x1
100a54788:     	str	x8, [x21]
100a5478c:     	b.ne	0x100a547a0 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x420>
100a54790:     	ldr	x8, [x21, #0x8]
100a54794:     	ldr	x8, [x8, #0x30]
100a54798:     	mov	x0, x21
100a5479c:     	blr	x8
100a547a0:     	str	xzr, [x21, #0x88]
100a547a4:     	ldr	q0, [sp, #0x10]
100a547a8:     	str	q0, [sp, #0x30]
100a547ac:     	ldr	x8, [sp, #0x20]
100a547b0:     	str	x8, [sp, #0x40]
100a547b4:     	stp	xzr, xzr, [sp, #0x10]
100a547b8:     	str	xzr, [sp, #0x20]
100a547bc:     	cbz	x22, 0x100a547e0 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x460>
100a547c0:     	ldr	x8, [x22]
100a547c4:     	subs	x8, x8, #0x1
100a547c8:     	str	x8, [x22]
100a547cc:     	b.ne	0x100a547e0 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x460>
100a547d0:     	ldr	x8, [x22, #0x8]
100a547d4:     	ldr	x8, [x8, #0x30]
100a547d8:     	mov	x0, x22
100a547dc:     	blr	x8
100a547e0:     	ldr	q0, [sp, #0x30]
100a547e4:     	str	q0, [sp, #0x10]
100a547e8:     	ldr	x8, [sp, #0x40]
100a547ec:     	str	x8, [sp, #0x20]
100a547f0:     	ldr	x8, [x19]
100a547f4:     	subs	x8, x8, #0x1
100a547f8:     	str	x8, [x19]
100a547fc:     	b.ne	0x100a54810 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x490>
100a54800:     	ldr	x8, [x19, #0x8]
100a54804:     	ldr	x8, [x8, #0x30]
100a54808:     	mov	x0, x19
100a5480c:     	blr	x8
100a54810:     	ldr	x8, [sp, #0x20]
100a54814:     	ldp	x0, x21, [x20, #0x60]
100a54818:     	ldr	x19, [x20, #0x70]
100a5481c:     	ldr	q0, [sp, #0x10]
100a54820:     	str	q0, [x20, #0x60]
100a54824:     	str	x8, [x20, #0x70]
100a54828:     	cbz	x0, 0x100a54848 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x4c8>
100a5482c:     	ldr	x8, [x0]
100a54830:     	subs	x8, x8, #0x1
100a54834:     	str	x8, [x0]
100a54838:     	b.ne	0x100a54848 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x4c8>
100a5483c:     	ldr	x8, [x0, #0x8]
100a54840:     	ldr	x8, [x8, #0x30]
100a54844:     	blr	x8
100a54848:     	cbz	x21, 0x100a5486c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x4ec>
100a5484c:     	ldr	x8, [x21]
100a54850:     	subs	x8, x8, #0x1
100a54854:     	str	x8, [x21]
100a54858:     	b.ne	0x100a5486c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x4ec>
100a5485c:     	ldr	x8, [x21, #0x8]
100a54860:     	ldr	x8, [x8, #0x30]
100a54864:     	mov	x0, x21
100a54868:     	blr	x8
100a5486c:     	mov	x0, #0x0                ; =0
100a54870:     	cbz	x19, 0x100a5489c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x51c>
100a54874:     	ldr	x8, [x19]
100a54878:     	subs	x8, x8, #0x1
100a5487c:     	str	x8, [x19]
100a54880:     	b.ne	0x100a5489c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x51c>
100a54884:     	ldr	x8, [x19, #0x8]
100a54888:     	ldr	x8, [x8, #0x30]
100a5488c:     	mov	x20, x0
100a54890:     	mov	x0, x19
100a54894:     	blr	x8
100a54898:     	mov	x0, x20
100a5489c:     	ldr	x8, [sp, #0x48]
100a548a0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a548a4:     	ldr	x9, [x9, #0x10]
100a548a8:     	ldr	x9, [x9]
100a548ac:     	cmp	x9, x8
100a548b0:     	b.ne	0x100a54ae0 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x760>
100a548b4:     	ldp	x29, x30, [sp, #0x90]
100a548b8:     	ldp	x20, x19, [sp, #0x80]
100a548bc:     	ldp	x22, x21, [sp, #0x70]
100a548c0:     	ldp	x24, x23, [sp, #0x60]
100a548c4:     	ldp	x26, x25, [sp, #0x50]
100a548c8:     	add	sp, sp, #0xa0
100a548cc:     	ret
100a548d0:     	ldr	x8, [x0, #0x8]
100a548d4:     	ldr	x8, [x8, #0x30]
100a548d8:     	blr	x8
100a548dc:     	ldr	x8, [x21]
100a548e0:     	subs	x8, x8, #0x1
100a548e4:     	str	x8, [x21]
100a548e8:     	b.ne	0x100a547a0 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x420>
100a548ec:     	b	0x100a54790 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x410>
100a548f0:     	ldr	x8, [x23, #0x8]
100a548f4:     	ldr	x8, [x8, #0x30]
100a548f8:     	mov	x0, x23
100a548fc:     	blr	x8
100a54900:     	cbz	x22, 0x100a54680 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x300>
100a54904:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a54908:     	add	x8, x8, #0xf78
100a5490c:     	ldr	x23, [x8, #0x1c0]
100a54910:     	bl	0x100a54ae4 <_module_var_accessor_backend$services$desktop_bridge_route_service$urllib>
100a54914:     	cbz	x0, 0x100a54ac0 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x740>
100a54918:     	mov	x1, x0
100a5491c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a54920:     	ldr	x2, [x8, #0xfa0]
100a54924:     	mov	x0, x20
100a54928:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5492c:     	cbz	x0, 0x100a54aa0 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x720>
100a54930:     	mov	x25, x0
100a54934:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a54938:     	ldr	x2, [x8, #0xfa8]
100a5493c:     	mov	x0, x20
100a54940:     	mov	x1, x25
100a54944:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a54948:     	mov	x24, x0
100a5494c:     	ldr	x8, [x25]
100a54950:     	subs	x8, x8, #0x1
100a54954:     	str	x8, [x25]
100a54958:     	b.ne	0x100a5496c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x5ec>
100a5495c:     	ldr	x8, [x25, #0x8]
100a54960:     	ldr	x8, [x8, #0x30]
100a54964:     	mov	x0, x25
100a54968:     	blr	x8
100a5496c:     	cbz	x24, 0x100a54aa0 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x720>
100a54970:     	mov	w8, #0x71               ; =113
100a54974:     	str	w8, [x21, #0x28]
100a54978:     	str	x22, [sp, #0x30]
100a5497c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a54980:     	add	x8, x8, #0xfb0
100a54984:     	ldp	x9, x4, [x8]
100a54988:     	add	x2, sp, #0x30
100a5498c:     	add	x3, x9, #0x18
100a54990:     	mov	x0, x20
100a54994:     	mov	x1, x24
100a54998:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100a5499c:     	mov	x25, x0
100a549a0:     	ldr	x8, [x24]
100a549a4:     	subs	x8, x8, #0x1
100a549a8:     	str	x8, [x24]
100a549ac:     	b.ne	0x100a549c0 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x640>
100a549b0:     	ldr	x8, [x24, #0x8]
100a549b4:     	ldr	x8, [x8, #0x30]
100a549b8:     	mov	x0, x24
100a549bc:     	blr	x8
100a549c0:     	cbz	x25, 0x100a54aa0 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x720>
100a549c4:     	mov	x0, x23
100a549c8:     	mov	x1, x25
100a549cc:     	bl	0x102423708 <_BINARY_OPERATION_ADD_OBJECT_UNICODE_OBJECT>
100a549d0:     	ldr	x8, [x25]
100a549d4:     	subs	x8, x8, #0x1
100a549d8:     	str	x8, [x25]
100a549dc:     	b.ne	0x100a549f8 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x678>
100a549e0:     	ldr	x8, [x25, #0x8]
100a549e4:     	ldr	x8, [x8, #0x30]
100a549e8:     	mov	x23, x0
100a549ec:     	mov	x0, x25
100a549f0:     	blr	x8
100a549f4:     	mov	x0, x23
100a549f8:     	cbz	x0, 0x100a54aa0 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x720>
100a549fc:     	ldr	x8, [x20, #0x38]
100a54a00:     	ldr	x9, [x8, #0x8]
100a54a04:     	ldp	x20, x9, [x9, #0x28]
100a54a08:     	str	x9, [x8, #0x8]
100a54a0c:     	mov	w8, #-0x1               ; =-1
100a54a10:     	str	w8, [x20, #0x40]
100a54a14:     	ldr	x8, [x20, #0x10]
100a54a18:     	cbz	x8, 0x100a54a48 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x6c8>
100a54a1c:     	str	xzr, [x20, #0x10]
100a54a20:     	ldr	x9, [x8]
100a54a24:     	subs	x9, x9, #0x1
100a54a28:     	str	x9, [x8]
100a54a2c:     	b.ne	0x100a54a48 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x6c8>
100a54a30:     	ldr	x9, [x8, #0x8]
100a54a34:     	ldr	x9, [x9, #0x30]
100a54a38:     	mov	x21, x0
100a54a3c:     	mov	x0, x8
100a54a40:     	blr	x9
100a54a44:     	mov	x0, x21
100a54a48:     	ldr	x8, [x20]
100a54a4c:     	subs	x8, x8, #0x1
100a54a50:     	str	x8, [x20]
100a54a54:     	b.ne	0x100a54a70 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x6f0>
100a54a58:     	ldr	x8, [x20, #0x8]
100a54a5c:     	ldr	x8, [x8, #0x30]
100a54a60:     	mov	x21, x0
100a54a64:     	mov	x0, x20
100a54a68:     	blr	x8
100a54a6c:     	mov	x0, x21
100a54a70:     	str	xzr, [x20, #0x88]
100a54a74:     	ldr	x8, [x22]
100a54a78:     	subs	x8, x8, #0x1
100a54a7c:     	str	x8, [x22]
100a54a80:     	b.ne	0x100a54874 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x4f4>
100a54a84:     	ldr	x8, [x22, #0x8]
100a54a88:     	ldr	x8, [x8, #0x30]
100a54a8c:     	mov	x20, x0
100a54a90:     	mov	x0, x22
100a54a94:     	blr	x8
100a54a98:     	mov	x0, x20
100a54a9c:     	b	0x100a54874 <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x4f4>
100a54aa0:     	ldr	q0, [x20, #0x60]
100a54aa4:     	str	q0, [sp, #0x10]
100a54aa8:     	ldr	x23, [x20, #0x70]
100a54aac:     	str	x23, [sp, #0x20]
100a54ab0:     	stp	xzr, xzr, [x20, #0x68]
100a54ab4:     	str	xzr, [x20, #0x60]
100a54ab8:     	mov	w1, #0x71               ; =113
100a54abc:     	b	0x100a5469c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x31c>
100a54ac0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a54ac4:     	ldr	x2, [x8, #0xf98]
100a54ac8:     	add	x1, sp, #0x10
100a54acc:     	mov	x0, x20
100a54ad0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a54ad4:     	mov	w1, #0x71               ; =113
100a54ad8:     	ldr	x23, [sp, #0x20]
100a54adc:     	b	0x100a5469c <_impl_backend$services$desktop_bridge_route_service$$$function__6__quote_local_url_path+0x31c>
100a54ae0:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100a54c08 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic>:
100a54c08:     	sub	sp, sp, #0x100
100a54c0c:     	stp	x28, x27, [sp, #0xa0]
100a54c10:     	stp	x26, x25, [sp, #0xb0]
100a54c14:     	stp	x24, x23, [sp, #0xc0]
100a54c18:     	stp	x22, x21, [sp, #0xd0]
100a54c1c:     	stp	x20, x19, [sp, #0xe0]
100a54c20:     	stp	x29, x30, [sp, #0xf0]
100a54c24:     	add	x29, sp, #0xf0
100a54c28:     	mov	x22, x0
100a54c2c:     	ldp	x21, x20, [x2]
100a54c30:     	ldr	x19, [x2, #0x10]
100a54c34:     	stp	xzr, xzr, [x29, #-0x70]
100a54c38:     	stur	xzr, [x29, #-0x60]
100a54c3c:     	adrp	x28, 0x10260f000 <__MergedGlobals.122+0x600>
100a54c40:     	ldr	x23, [x28, #0xdd0]
100a54c44:     	cbz	x23, 0x100a54c84 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x7c>
100a54c48:     	ldr	x8, [x23]
100a54c4c:     	cmp	x8, #0x2
100a54c50:     	b.lt	0x100a54c60 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x58>
100a54c54:     	sub	x8, x8, #0x1
100a54c58:     	str	x8, [x23]
100a54c5c:     	b	0x100a54c84 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x7c>
100a54c60:     	ldr	x9, [x23, #0x10]
100a54c64:     	cbz	x9, 0x100a54cac <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0xa4>
100a54c68:     	subs	x8, x8, #0x1
100a54c6c:     	str	x8, [x23]
100a54c70:     	b.ne	0x100a54c84 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x7c>
100a54c74:     	ldr	x8, [x23, #0x8]
100a54c78:     	ldr	x8, [x8, #0x30]
100a54c7c:     	mov	x0, x23
100a54c80:     	blr	x8
100a54c84:     	adrp	x24, 0x10260f000 <__MergedGlobals.122+0x600>
100a54c88:     	add	x24, x24, #0xd30
100a54c8c:     	ldr	x1, [x24]
100a54c90:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a54c94:     	ldr	x2, [x8, #0xc10]
100a54c98:     	mov	x0, x22
100a54c9c:     	mov	w3, #0x20               ; =32
100a54ca0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a54ca4:     	mov	x23, x0
100a54ca8:     	str	x0, [x24, #0xa0]
100a54cac:     	ldr	x9, [x22, #0x38]
100a54cb0:     	add	x10, x23, #0x58
100a54cb4:     	ldr	x8, [x9, #0x8]
100a54cb8:     	str	x8, [x23, #0x88]
100a54cbc:     	str	x10, [x9, #0x8]
100a54cc0:     	cbz	x8, 0x100a54d0c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x104>
100a54cc4:     	ldrb	w9, [x8, #0x45]
100a54cc8:     	cmp	w9, #0x1
100a54ccc:     	b.eq	0x100a54cec <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0xe4>
100a54cd0:     	ldr	x9, [x8, #0x38]
100a54cd4:     	ldr	x10, [x8, #0x20]
100a54cd8:     	ldrsw	x11, [x10, #0xa8]
100a54cdc:     	add	x10, x10, x11, lsl #1
100a54ce0:     	add	x10, x10, #0xb8
100a54ce4:     	cmp	x9, x10
100a54ce8:     	b.lo	0x100a54d0c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x104>
100a54cec:     	ldr	x9, [x23, #0x80]
100a54cf0:     	cbz	x9, 0x100a54d0c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x104>
100a54cf4:     	ldr	x8, [x8, #0x28]
100a54cf8:     	str	x8, [x9, #0x10]
100a54cfc:     	cbz	x8, 0x100a54d0c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x104>
100a54d00:     	ldr	x9, [x8]
100a54d04:     	add	x9, x9, #0x1
100a54d08:     	str	x9, [x8]
100a54d0c:     	str	wzr, [x23, #0x40]
100a54d10:     	ldr	x8, [x23]
100a54d14:     	add	x8, x8, #0x1
100a54d18:     	str	x8, [x23]
100a54d1c:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a54d20:     	ldr	x24, [x24, #0x3a0]
100a54d24:     	cmp	x20, x24
100a54d28:     	b.eq	0x100a54d7c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x174>
100a54d2c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a54d30:     	ldr	x8, [x8, #0x380]
100a54d34:     	cmp	x20, x8
100a54d38:     	b.eq	0x100a54dc4 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x1bc>
100a54d3c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a54d40:     	ldr	x8, [x8, #0x388]
100a54d44:     	cmp	x20, x8
100a54d48:     	b.eq	0x100a54dc4 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x1bc>
100a54d4c:     	ldr	x8, [x20, #0x8]
100a54d50:     	ldr	x9, [x8, #0x60]
100a54d54:     	cbz	x9, 0x100a54d84 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x17c>
100a54d58:     	ldr	x9, [x9, #0x48]
100a54d5c:     	cbz	x9, 0x100a54d84 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x17c>
100a54d60:     	mov	x0, x20
100a54d64:     	blr	x9
100a54d68:     	sxtw	x0, w0
100a54d6c:     	mov	x8, x20
100a54d70:     	cmp	x0, #0x0
100a54d74:     	b.gt	0x100a54dd0 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x1c8>
100a54d78:     	b	0x100a54dc0 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x1b8>
100a54d7c:     	mov	x8, x24
100a54d80:     	b	0x100a54dd0 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x1c8>
100a54d84:     	ldr	x9, [x8, #0x70]
100a54d88:     	cbz	x9, 0x100a54d94 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x18c>
100a54d8c:     	ldr	x9, [x9]
100a54d90:     	cbnz	x9, 0x100a54dac <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x1a4>
100a54d94:     	ldr	x9, [x8, #0x68]
100a54d98:     	mov	x8, x20
100a54d9c:     	cbz	x9, 0x100a54dd0 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x1c8>
100a54da0:     	ldr	x9, [x9]
100a54da4:     	mov	x8, x20
100a54da8:     	cbz	x9, 0x100a54dd0 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x1c8>
100a54dac:     	mov	x0, x20
100a54db0:     	blr	x9
100a54db4:     	mov	x8, x20
100a54db8:     	cmp	x0, #0x0
100a54dbc:     	b.gt	0x100a54dd0 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x1c8>
100a54dc0:     	cbnz	x0, 0x100a54e3c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x234>
100a54dc4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a54dc8:     	add	x8, x8, #0xf78
100a54dcc:     	ldr	x8, [x8, #0x48]
100a54dd0:     	mov	x0, x8
100a54dd4:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a54dd8:     	cbz	x0, 0x100a54e3c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x234>
100a54ddc:     	mov	x25, x0
100a54de0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a54de4:     	ldr	x2, [x8, #0xfc0]
100a54de8:     	mov	x0, x22
100a54dec:     	mov	x1, x21
100a54df0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a54df4:     	cbz	x0, 0x100a54e5c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x254>
100a54df8:     	mov	x26, x0
100a54dfc:     	mov	x0, x25
100a54e00:     	mov	x1, x26
100a54e04:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
100a54e08:     	mov	x27, x0
100a54e0c:     	ldr	x8, [x25]
100a54e10:     	subs	x8, x8, #0x1
100a54e14:     	str	x8, [x25]
100a54e18:     	b.eq	0x100a55140 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x538>
100a54e1c:     	ldr	x8, [x26]
100a54e20:     	subs	x8, x8, #0x1
100a54e24:     	str	x8, [x26]
100a54e28:     	b.eq	0x100a55160 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x558>
100a54e2c:     	cmp	w27, #0x1
100a54e30:     	b.eq	0x100a55178 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x570>
100a54e34:     	cmn	w27, #0x1
100a54e38:     	b.ne	0x100a55194 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x58c>
100a54e3c:     	mov	x24, #0x0               ; =0
100a54e40:     	ldr	q0, [x22, #0x60]
100a54e44:     	stur	q0, [x29, #-0x70]
100a54e48:     	ldr	x27, [x22, #0x70]
100a54e4c:     	stur	x27, [x29, #-0x60]
100a54e50:     	stp	xzr, xzr, [x22, #0x68]
100a54e54:     	str	xzr, [x22, #0x60]
100a54e58:     	b	0x100a54e98 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x290>
100a54e5c:     	ldr	q0, [x22, #0x60]
100a54e60:     	stur	q0, [x29, #-0x70]
100a54e64:     	ldr	x27, [x22, #0x70]
100a54e68:     	stur	x27, [x29, #-0x60]
100a54e6c:     	stp	xzr, xzr, [x22, #0x68]
100a54e70:     	str	xzr, [x22, #0x60]
100a54e74:     	ldr	x8, [x25]
100a54e78:     	subs	x8, x8, #0x1
100a54e7c:     	str	x8, [x25]
100a54e80:     	b.ne	0x100a54e94 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x28c>
100a54e84:     	ldr	x8, [x25, #0x8]
100a54e88:     	ldr	x8, [x8, #0x30]
100a54e8c:     	mov	x0, x25
100a54e90:     	blr	x8
100a54e94:     	mov	x24, #0x0               ; =0
100a54e98:     	mov	w1, #0x75               ; =117
100a54e9c:     	cbz	x27, 0x100a54ed0 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x2c8>
100a54ea0:     	ldr	x8, [x27, #0x18]
100a54ea4:     	cmp	x8, x23
100a54ea8:     	b.eq	0x100a54f0c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x304>
100a54eac:     	mov	x0, x23
100a54eb0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a54eb4:     	str	x27, [x0, #0x10]
100a54eb8:     	ldr	x8, [x27]
100a54ebc:     	add	x8, x8, #0x1
100a54ec0:     	str	x8, [x27]
100a54ec4:     	ldur	x8, [x29, #-0x60]
100a54ec8:     	cbnz	x8, 0x100a54ee0 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x2d8>
100a54ecc:     	b	0x100a54f08 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x300>
100a54ed0:     	mov	x0, x23
100a54ed4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a54ed8:     	ldur	x8, [x29, #-0x60]
100a54edc:     	cbz	x8, 0x100a54f08 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x300>
100a54ee0:     	ldr	x9, [x8]
100a54ee4:     	subs	x9, x9, #0x1
100a54ee8:     	str	x9, [x8]
100a54eec:     	b.ne	0x100a54f08 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x300>
100a54ef0:     	ldr	x9, [x8, #0x8]
100a54ef4:     	ldr	x9, [x9, #0x30]
100a54ef8:     	mov	x25, x0
100a54efc:     	mov	x0, x8
100a54f00:     	blr	x9
100a54f04:     	mov	x0, x25
100a54f08:     	stur	x0, [x29, #-0x60]
100a54f0c:     	stp	x19, x24, [sp, #0x10]
100a54f10:     	stp	x21, x20, [sp]
100a54f14:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a54f18:     	add	x1, x1, #0xc2b
100a54f1c:     	mov	x0, x23
100a54f20:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a54f24:     	ldr	x0, [x28, #0xdd0]
100a54f28:     	cmp	x23, x0
100a54f2c:     	b.ne	0x100a54f50 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x348>
100a54f30:     	ldr	x8, [x0]
100a54f34:     	subs	x8, x8, #0x1
100a54f38:     	str	x8, [x0]
100a54f3c:     	b.ne	0x100a54f4c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x344>
100a54f40:     	ldr	x8, [x0, #0x8]
100a54f44:     	ldr	x8, [x8, #0x30]
100a54f48:     	blr	x8
100a54f4c:     	str	xzr, [x28, #0xdd0]
100a54f50:     	ldr	x8, [x22, #0x38]
100a54f54:     	ldr	x9, [x8, #0x8]
100a54f58:     	ldp	x23, x9, [x9, #0x28]
100a54f5c:     	str	x9, [x8, #0x8]
100a54f60:     	mov	w8, #-0x1               ; =-1
100a54f64:     	str	w8, [x23, #0x40]
100a54f68:     	ldr	x0, [x23, #0x10]
100a54f6c:     	cbz	x0, 0x100a54f84 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x37c>
100a54f70:     	str	xzr, [x23, #0x10]
100a54f74:     	ldr	x8, [x0]
100a54f78:     	subs	x8, x8, #0x1
100a54f7c:     	str	x8, [x0]
100a54f80:     	b.eq	0x100a55120 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x518>
100a54f84:     	ldr	x8, [x23]
100a54f88:     	subs	x8, x8, #0x1
100a54f8c:     	str	x8, [x23]
100a54f90:     	b.ne	0x100a54fa4 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x39c>
100a54f94:     	ldr	x8, [x23, #0x8]
100a54f98:     	ldr	x8, [x8, #0x30]
100a54f9c:     	mov	x0, x23
100a54fa0:     	blr	x8
100a54fa4:     	str	xzr, [x23, #0x88]
100a54fa8:     	ldur	q0, [x29, #-0x70]
100a54fac:     	str	q0, [sp, #0x20]
100a54fb0:     	ldur	x8, [x29, #-0x60]
100a54fb4:     	str	x8, [sp, #0x30]
100a54fb8:     	stp	xzr, xzr, [x29, #-0x70]
100a54fbc:     	stur	xzr, [x29, #-0x60]
100a54fc0:     	cbz	x24, 0x100a54fe4 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x3dc>
100a54fc4:     	ldr	x8, [x24]
100a54fc8:     	subs	x8, x8, #0x1
100a54fcc:     	str	x8, [x24]
100a54fd0:     	b.ne	0x100a54fe4 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x3dc>
100a54fd4:     	ldr	x8, [x24, #0x8]
100a54fd8:     	ldr	x8, [x8, #0x30]
100a54fdc:     	mov	x0, x24
100a54fe0:     	blr	x8
100a54fe4:     	ldr	q0, [sp, #0x20]
100a54fe8:     	stur	q0, [x29, #-0x70]
100a54fec:     	ldr	x8, [sp, #0x30]
100a54ff0:     	stur	x8, [x29, #-0x60]
100a54ff4:     	ldr	x8, [x21]
100a54ff8:     	subs	x8, x8, #0x1
100a54ffc:     	str	x8, [x21]
100a55000:     	b.eq	0x100a550cc <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x4c4>
100a55004:     	ldr	x8, [x20]
100a55008:     	subs	x8, x8, #0x1
100a5500c:     	str	x8, [x20]
100a55010:     	b.eq	0x100a550ec <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x4e4>
100a55014:     	ldr	x8, [x19]
100a55018:     	subs	x8, x8, #0x1
100a5501c:     	str	x8, [x19]
100a55020:     	b.eq	0x100a5510c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x504>
100a55024:     	ldur	x8, [x29, #-0x60]
100a55028:     	ldp	x0, x20, [x22, #0x60]
100a5502c:     	ldr	x19, [x22, #0x70]
100a55030:     	ldur	q0, [x29, #-0x70]
100a55034:     	str	q0, [x22, #0x60]
100a55038:     	str	x8, [x22, #0x70]
100a5503c:     	cbz	x0, 0x100a5505c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x454>
100a55040:     	ldr	x8, [x0]
100a55044:     	subs	x8, x8, #0x1
100a55048:     	str	x8, [x0]
100a5504c:     	b.ne	0x100a5505c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x454>
100a55050:     	ldr	x8, [x0, #0x8]
100a55054:     	ldr	x8, [x8, #0x30]
100a55058:     	blr	x8
100a5505c:     	cbz	x20, 0x100a55080 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x478>
100a55060:     	ldr	x8, [x20]
100a55064:     	subs	x8, x8, #0x1
100a55068:     	str	x8, [x20]
100a5506c:     	b.ne	0x100a55080 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x478>
100a55070:     	ldr	x8, [x20, #0x8]
100a55074:     	ldr	x8, [x8, #0x30]
100a55078:     	mov	x0, x20
100a5507c:     	blr	x8
100a55080:     	mov	x25, #0x0               ; =0
100a55084:     	cbz	x19, 0x100a550a8 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x4a0>
100a55088:     	ldr	x8, [x19]
100a5508c:     	subs	x8, x8, #0x1
100a55090:     	str	x8, [x19]
100a55094:     	b.ne	0x100a550a8 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x4a0>
100a55098:     	ldr	x8, [x19, #0x8]
100a5509c:     	ldr	x8, [x8, #0x30]
100a550a0:     	mov	x0, x19
100a550a4:     	blr	x8
100a550a8:     	mov	x0, x25
100a550ac:     	ldp	x29, x30, [sp, #0xf0]
100a550b0:     	ldp	x20, x19, [sp, #0xe0]
100a550b4:     	ldp	x22, x21, [sp, #0xd0]
100a550b8:     	ldp	x24, x23, [sp, #0xc0]
100a550bc:     	ldp	x26, x25, [sp, #0xb0]
100a550c0:     	ldp	x28, x27, [sp, #0xa0]
100a550c4:     	add	sp, sp, #0x100
100a550c8:     	ret
100a550cc:     	ldr	x8, [x21, #0x8]
100a550d0:     	ldr	x8, [x8, #0x30]
100a550d4:     	mov	x0, x21
100a550d8:     	blr	x8
100a550dc:     	ldr	x8, [x20]
100a550e0:     	subs	x8, x8, #0x1
100a550e4:     	str	x8, [x20]
100a550e8:     	b.ne	0x100a55014 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x40c>
100a550ec:     	ldr	x8, [x20, #0x8]
100a550f0:     	ldr	x8, [x8, #0x30]
100a550f4:     	mov	x0, x20
100a550f8:     	blr	x8
100a550fc:     	ldr	x8, [x19]
100a55100:     	subs	x8, x8, #0x1
100a55104:     	str	x8, [x19]
100a55108:     	b.ne	0x100a55024 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x41c>
100a5510c:     	ldr	x8, [x19, #0x8]
100a55110:     	ldr	x8, [x8, #0x30]
100a55114:     	mov	x0, x19
100a55118:     	blr	x8
100a5511c:     	b	0x100a55024 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x41c>
100a55120:     	ldr	x8, [x0, #0x8]
100a55124:     	ldr	x8, [x8, #0x30]
100a55128:     	blr	x8
100a5512c:     	ldr	x8, [x23]
100a55130:     	subs	x8, x8, #0x1
100a55134:     	str	x8, [x23]
100a55138:     	b.ne	0x100a54fa4 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x39c>
100a5513c:     	b	0x100a54f94 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x38c>
100a55140:     	ldr	x8, [x25, #0x8]
100a55144:     	ldr	x8, [x8, #0x30]
100a55148:     	mov	x0, x25
100a5514c:     	blr	x8
100a55150:     	ldr	x8, [x26]
100a55154:     	subs	x8, x8, #0x1
100a55158:     	str	x8, [x26]
100a5515c:     	b.ne	0x100a54e2c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x224>
100a55160:     	ldr	x8, [x26, #0x8]
100a55164:     	ldr	x8, [x8, #0x30]
100a55168:     	mov	x0, x26
100a5516c:     	blr	x8
100a55170:     	cmp	w27, #0x1
100a55174:     	b.ne	0x100a54e34 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x22c>
100a55178:     	mov	x24, #0x0               ; =0
100a5517c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a55180:     	ldr	x25, [x25, #0x380]
100a55184:     	ldr	x8, [x25]
100a55188:     	add	x8, x8, #0x1
100a5518c:     	str	x8, [x25]
100a55190:     	b	0x100a55568 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x960>
100a55194:     	bl	0x100a55704 <_module_var_accessor_backend$services$desktop_bridge_route_service$json>
100a55198:     	cbz	x0, 0x100a556dc <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0xad4>
100a5519c:     	mov	x1, x0
100a551a0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a551a4:     	ldr	x2, [x8, #0xf18]
100a551a8:     	mov	x0, x22
100a551ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a551b0:     	cbz	x0, 0x100a55310 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x708>
100a551b4:     	mov	x25, x0
100a551b8:     	cmp	x19, x24
100a551bc:     	b.eq	0x100a55294 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x68c>
100a551c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a551c4:     	ldr	x8, [x8, #0x380]
100a551c8:     	cmp	x19, x8
100a551cc:     	b.eq	0x100a5528c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x684>
100a551d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a551d4:     	ldr	x8, [x8, #0x388]
100a551d8:     	cmp	x19, x8
100a551dc:     	b.eq	0x100a5528c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x684>
100a551e0:     	ldr	x8, [x19, #0x8]
100a551e4:     	ldr	x9, [x8, #0x60]
100a551e8:     	cbz	x9, 0x100a55204 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x5fc>
100a551ec:     	ldr	x9, [x9, #0x48]
100a551f0:     	cbz	x9, 0x100a55204 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x5fc>
100a551f4:     	mov	x0, x19
100a551f8:     	blr	x9
100a551fc:     	sxtw	x0, w0
100a55200:     	b	0x100a55240 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x638>
100a55204:     	ldr	x9, [x8, #0x70]
100a55208:     	cbz	x9, 0x100a55220 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x618>
100a5520c:     	ldr	x9, [x9]
100a55210:     	cbz	x9, 0x100a55220 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x618>
100a55214:     	mov	x0, x19
100a55218:     	blr	x9
100a5521c:     	b	0x100a55240 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x638>
100a55220:     	ldr	x8, [x8, #0x68]
100a55224:     	mov	x24, x19
100a55228:     	cbz	x8, 0x100a55294 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x68c>
100a5522c:     	ldr	x8, [x8]
100a55230:     	mov	x24, x19
100a55234:     	cbz	x8, 0x100a55294 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x68c>
100a55238:     	mov	x0, x19
100a5523c:     	blr	x8
100a55240:     	mov	x24, x19
100a55244:     	cmp	x0, #0x0
100a55248:     	b.gt	0x100a55294 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x68c>
100a5524c:     	cbz	x0, 0x100a5528c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x684>
100a55250:     	ldr	q0, [x22, #0x60]
100a55254:     	stur	q0, [x29, #-0x70]
100a55258:     	ldr	x8, [x22, #0x70]
100a5525c:     	stur	x8, [x29, #-0x60]
100a55260:     	stp	xzr, xzr, [x22, #0x68]
100a55264:     	str	xzr, [x22, #0x60]
100a55268:     	ldr	x8, [x25]
100a5526c:     	subs	x8, x8, #0x1
100a55270:     	str	x8, [x25]
100a55274:     	b.ne	0x100a55328 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x720>
100a55278:     	ldr	x8, [x25, #0x8]
100a5527c:     	ldr	x8, [x8, #0x30]
100a55280:     	mov	x0, x25
100a55284:     	blr	x8
100a55288:     	b	0x100a55328 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x720>
100a5528c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a55290:     	ldr	x24, [x8, #0xf20]
100a55294:     	mov	w8, #0x78               ; =120
100a55298:     	str	w8, [x23, #0x28]
100a5529c:     	mov	x0, x22
100a552a0:     	mov	x1, x25
100a552a4:     	mov	x2, x24
100a552a8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a552ac:     	mov	x24, x0
100a552b0:     	ldr	x8, [x25]
100a552b4:     	subs	x8, x8, #0x1
100a552b8:     	str	x8, [x25]
100a552bc:     	b.ne	0x100a552d0 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x6c8>
100a552c0:     	ldr	x8, [x25, #0x8]
100a552c4:     	ldr	x8, [x8, #0x30]
100a552c8:     	mov	x0, x25
100a552cc:     	blr	x8
100a552d0:     	cbz	x24, 0x100a55310 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x708>
100a552d4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a552d8:     	ldr	x1, [x1, #0x98]
100a552dc:     	mov	x0, x24
100a552e0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a552e4:     	cbz	w0, 0x100a5517c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x574>
100a552e8:     	cmn	w0, #0x1
100a552ec:     	b.ne	0x100a554a0 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x898>
100a552f0:     	ldr	q0, [x22, #0x60]
100a552f4:     	stur	q0, [x29, #-0x70]
100a552f8:     	ldr	x27, [x22, #0x70]
100a552fc:     	stur	x27, [x29, #-0x60]
100a55300:     	stp	xzr, xzr, [x22, #0x68]
100a55304:     	str	xzr, [x22, #0x60]
100a55308:     	mov	w1, #0x7c               ; =124
100a5530c:     	b	0x100a54e9c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x294>
100a55310:     	ldr	q0, [x22, #0x60]
100a55314:     	stur	q0, [x29, #-0x70]
100a55318:     	ldr	x8, [x22, #0x70]
100a5531c:     	stur	x8, [x29, #-0x60]
100a55320:     	stp	xzr, xzr, [x22, #0x68]
100a55324:     	str	xzr, [x22, #0x60]
100a55328:     	ldur	q0, [x29, #-0x70]
100a5532c:     	str	q0, [sp, #0x60]
100a55330:     	ldur	x8, [x29, #-0x60]
100a55334:     	str	x8, [sp, #0x70]
100a55338:     	stp	xzr, xzr, [x29, #-0x68]
100a5533c:     	stur	xzr, [x29, #-0x70]
100a55340:     	ldr	x24, [x22, #0x140]
100a55344:     	cbz	x24, 0x100a55354 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x74c>
100a55348:     	ldr	x8, [x24]
100a5534c:     	add	x8, x8, #0x1
100a55350:     	str	x8, [x24]
100a55354:     	ldr	x25, [sp, #0x70]
100a55358:     	mov	x0, x23
100a5535c:     	mov	w1, #0x78               ; =120
100a55360:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a55364:     	cbz	x25, 0x100a55378 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x770>
100a55368:     	str	x25, [x0, #0x10]
100a5536c:     	ldr	x8, [x25]
100a55370:     	add	x8, x8, #0x1
100a55374:     	str	x8, [x25]
100a55378:     	ldr	x8, [sp, #0x70]
100a5537c:     	cbz	x8, 0x100a553a8 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x7a0>
100a55380:     	ldr	x9, [x8]
100a55384:     	subs	x9, x9, #0x1
100a55388:     	str	x9, [x8]
100a5538c:     	b.ne	0x100a553a8 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x7a0>
100a55390:     	ldr	x9, [x8, #0x8]
100a55394:     	ldr	x9, [x9, #0x30]
100a55398:     	mov	x25, x0
100a5539c:     	mov	x0, x8
100a553a0:     	blr	x9
100a553a4:     	mov	x0, x25
100a553a8:     	str	x0, [sp, #0x70]
100a553ac:     	add	x1, sp, #0x60
100a553b0:     	mov	x0, x22
100a553b4:     	bl	0x100a52df8 <_PUBLISH_CURRENT_EXCEPTION>
100a553b8:     	ldr	x8, [x22, #0x140]
100a553bc:     	ldr	x1, [x8, #0x8]
100a553c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a553c4:     	ldr	x8, [x8, #0xe0]
100a553c8:     	ldr	x2, [x8]
100a553cc:     	mov	x0, x22
100a553d0:     	bl	0x100a52f38 <_EXCEPTION_MATCH_BOOL>
100a553d4:     	cbz	w0, 0x100a55410 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x808>
100a553d8:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a553dc:     	ldr	x25, [x25, #0x380]
100a553e0:     	ldr	x8, [x25]
100a553e4:     	add	x8, x8, #0x1
100a553e8:     	str	x8, [x25]
100a553ec:     	ldr	x0, [x22, #0x140]
100a553f0:     	str	x24, [x22, #0x140]
100a553f4:     	cbz	x0, 0x100a55408 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x800>
100a553f8:     	ldr	x8, [x0]
100a553fc:     	subs	x8, x8, #0x1
100a55400:     	str	x8, [x0]
100a55404:     	b.eq	0x100a55558 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x950>
100a55408:     	mov	x24, #0x0               ; =0
100a5540c:     	b	0x100a55568 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x960>
100a55410:     	sub	x1, x29, #0x70
100a55414:     	mov	x0, x22
100a55418:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a5541c:     	tbz	w0, #0x0, 0x100a556f4 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0xaec>
100a55420:     	mov	w1, #0x0                ; =0
100a55424:     	ldur	x8, [x29, #-0x60]
100a55428:     	cbz	x8, 0x100a55440 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x838>
100a5542c:     	ldr	x9, [x8, #0x18]
100a55430:     	cmp	x9, x23
100a55434:     	b.ne	0x100a55440 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x838>
100a55438:     	ldr	w8, [x8, #0x24]
100a5543c:     	str	w8, [x23, #0x28]
100a55440:     	ldur	q0, [x29, #-0x70]
100a55444:     	str	q0, [sp, #0x40]
100a55448:     	ldur	x8, [x29, #-0x60]
100a5544c:     	str	x8, [sp, #0x50]
100a55450:     	stp	xzr, xzr, [x29, #-0x68]
100a55454:     	stur	xzr, [x29, #-0x70]
100a55458:     	ldr	x0, [x22, #0x140]
100a5545c:     	str	x24, [x22, #0x140]
100a55460:     	cbz	x0, 0x100a55488 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x880>
100a55464:     	ldr	x8, [x0]
100a55468:     	subs	x8, x8, #0x1
100a5546c:     	str	x8, [x0]
100a55470:     	b.ne	0x100a55488 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x880>
100a55474:     	ldr	x8, [x0, #0x8]
100a55478:     	ldr	x8, [x8, #0x30]
100a5547c:     	mov	x24, x1
100a55480:     	blr	x8
100a55484:     	mov	x1, x24
100a55488:     	mov	x24, #0x0               ; =0
100a5548c:     	ldr	q0, [sp, #0x40]
100a55490:     	stur	q0, [x29, #-0x70]
100a55494:     	ldr	x27, [sp, #0x50]
100a55498:     	stur	x27, [x29, #-0x60]
100a5549c:     	b	0x100a54e9c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x294>
100a554a0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a554a4:     	add	x8, x8, #0xf78
100a554a8:     	ldr	x2, [x8, #0x160]
100a554ac:     	mov	x0, x22
100a554b0:     	mov	x1, x24
100a554b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a554b8:     	cbz	x0, 0x100a556bc <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0xab4>
100a554bc:     	mov	x25, x0
100a554c0:     	mov	w8, #0x7d               ; =125
100a554c4:     	str	w8, [x23, #0x28]
100a554c8:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a554cc:     	ldr	x2, [x8, #0xfc8]
100a554d0:     	mov	x0, x22
100a554d4:     	mov	x1, x25
100a554d8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a554dc:     	mov	x26, x0
100a554e0:     	ldr	x8, [x25]
100a554e4:     	subs	x8, x8, #0x1
100a554e8:     	str	x8, [x25]
100a554ec:     	b.ne	0x100a55500 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x8f8>
100a554f0:     	ldr	x8, [x25, #0x8]
100a554f4:     	ldr	x8, [x8, #0x30]
100a554f8:     	mov	x0, x25
100a554fc:     	blr	x8
100a55500:     	cbz	x26, 0x100a556bc <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0xab4>
100a55504:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a55508:     	ldr	x2, [x8, #0xfd0]
100a5550c:     	mov	x0, x22
100a55510:     	mov	x1, x21
100a55514:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a55518:     	cbz	x0, 0x100a55648 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0xa40>
100a5551c:     	mov	x27, x0
100a55520:     	mov	x0, x26
100a55524:     	mov	x1, x27
100a55528:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
100a5552c:     	mov	x25, x0
100a55530:     	ldr	x8, [x26]
100a55534:     	subs	x8, x8, #0x1
100a55538:     	str	x8, [x26]
100a5553c:     	b.eq	0x100a55688 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0xa80>
100a55540:     	ldr	x8, [x27]
100a55544:     	subs	x8, x8, #0x1
100a55548:     	str	x8, [x27]
100a5554c:     	b.eq	0x100a556a8 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0xaa0>
100a55550:     	cbnz	x25, 0x100a55568 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x960>
100a55554:     	b	0x100a556bc <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0xab4>
100a55558:     	ldr	x8, [x0, #0x8]
100a5555c:     	ldr	x8, [x8, #0x30]
100a55560:     	blr	x8
100a55564:     	mov	x24, #0x0               ; =0
100a55568:     	ldr	x8, [x22, #0x38]
100a5556c:     	ldr	x9, [x8, #0x8]
100a55570:     	ldp	x22, x9, [x9, #0x28]
100a55574:     	str	x9, [x8, #0x8]
100a55578:     	mov	w8, #-0x1               ; =-1
100a5557c:     	str	w8, [x22, #0x40]
100a55580:     	ldr	x0, [x22, #0x10]
100a55584:     	cbz	x0, 0x100a555a8 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x9a0>
100a55588:     	str	xzr, [x22, #0x10]
100a5558c:     	ldr	x8, [x0]
100a55590:     	subs	x8, x8, #0x1
100a55594:     	str	x8, [x0]
100a55598:     	b.ne	0x100a555a8 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x9a0>
100a5559c:     	ldr	x8, [x0, #0x8]
100a555a0:     	ldr	x8, [x8, #0x30]
100a555a4:     	blr	x8
100a555a8:     	ldr	x8, [x22]
100a555ac:     	subs	x8, x8, #0x1
100a555b0:     	str	x8, [x22]
100a555b4:     	b.ne	0x100a555c8 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x9c0>
100a555b8:     	ldr	x8, [x22, #0x8]
100a555bc:     	ldr	x8, [x8, #0x30]
100a555c0:     	mov	x0, x22
100a555c4:     	blr	x8
100a555c8:     	str	xzr, [x22, #0x88]
100a555cc:     	cbz	x24, 0x100a555f0 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x9e8>
100a555d0:     	ldr	x8, [x24]
100a555d4:     	subs	x8, x8, #0x1
100a555d8:     	str	x8, [x24]
100a555dc:     	b.ne	0x100a555f0 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x9e8>
100a555e0:     	ldr	x8, [x24, #0x8]
100a555e4:     	ldr	x8, [x8, #0x30]
100a555e8:     	mov	x0, x24
100a555ec:     	blr	x8
100a555f0:     	ldr	x8, [x21]
100a555f4:     	subs	x8, x8, #0x1
100a555f8:     	str	x8, [x21]
100a555fc:     	b.eq	0x100a55614 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0xa0c>
100a55600:     	ldr	x8, [x20]
100a55604:     	subs	x8, x8, #0x1
100a55608:     	str	x8, [x20]
100a5560c:     	b.ne	0x100a55088 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x480>
100a55610:     	b	0x100a55634 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0xa2c>
100a55614:     	ldr	x8, [x21, #0x8]
100a55618:     	ldr	x8, [x8, #0x30]
100a5561c:     	mov	x0, x21
100a55620:     	blr	x8
100a55624:     	ldr	x8, [x20]
100a55628:     	subs	x8, x8, #0x1
100a5562c:     	str	x8, [x20]
100a55630:     	b.ne	0x100a55088 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x480>
100a55634:     	ldr	x8, [x20, #0x8]
100a55638:     	ldr	x8, [x8, #0x30]
100a5563c:     	mov	x0, x20
100a55640:     	blr	x8
100a55644:     	b	0x100a55088 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x480>
100a55648:     	ldr	q0, [x22, #0x60]
100a5564c:     	stur	q0, [x29, #-0x70]
100a55650:     	ldr	x27, [x22, #0x70]
100a55654:     	stur	x27, [x29, #-0x60]
100a55658:     	stp	xzr, xzr, [x22, #0x68]
100a5565c:     	str	xzr, [x22, #0x60]
100a55660:     	ldr	x8, [x26]
100a55664:     	subs	x8, x8, #0x1
100a55668:     	str	x8, [x26]
100a5566c:     	b.ne	0x100a55680 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0xa78>
100a55670:     	ldr	x8, [x26, #0x8]
100a55674:     	ldr	x8, [x8, #0x30]
100a55678:     	mov	x0, x26
100a5567c:     	blr	x8
100a55680:     	mov	w1, #0x7d               ; =125
100a55684:     	b	0x100a54e9c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x294>
100a55688:     	ldr	x8, [x26, #0x8]
100a5568c:     	ldr	x8, [x8, #0x30]
100a55690:     	mov	x0, x26
100a55694:     	blr	x8
100a55698:     	ldr	x8, [x27]
100a5569c:     	subs	x8, x8, #0x1
100a556a0:     	str	x8, [x27]
100a556a4:     	b.ne	0x100a55550 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x948>
100a556a8:     	ldr	x8, [x27, #0x8]
100a556ac:     	ldr	x8, [x8, #0x30]
100a556b0:     	mov	x0, x27
100a556b4:     	blr	x8
100a556b8:     	cbnz	x25, 0x100a55568 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x960>
100a556bc:     	ldr	q0, [x22, #0x60]
100a556c0:     	stur	q0, [x29, #-0x70]
100a556c4:     	ldr	x27, [x22, #0x70]
100a556c8:     	stur	x27, [x29, #-0x60]
100a556cc:     	stp	xzr, xzr, [x22, #0x68]
100a556d0:     	str	xzr, [x22, #0x60]
100a556d4:     	mov	w1, #0x7d               ; =125
100a556d8:     	b	0x100a54e9c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x294>
100a556dc:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a556e0:     	ldr	x2, [x8, #0xf10]
100a556e4:     	sub	x1, x29, #0x70
100a556e8:     	mov	x0, x22
100a556ec:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a556f0:     	b	0x100a55328 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x720>
100a556f4:     	mov	w1, #0x77               ; =119
100a556f8:     	ldur	x8, [x29, #-0x60]
100a556fc:     	cbnz	x8, 0x100a5542c <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x824>
100a55700:     	b	0x100a55440 <_impl_backend$services$desktop_bridge_route_service$$$function__7__is_chrome_shell_startup_ready_diagnostic+0x838>

0000000100a55828 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds>:
100a55828:     	sub	sp, sp, #0xb0
100a5582c:     	stp	x28, x27, [sp, #0x50]
100a55830:     	stp	x26, x25, [sp, #0x60]
100a55834:     	stp	x24, x23, [sp, #0x70]
100a55838:     	stp	x22, x21, [sp, #0x80]
100a5583c:     	stp	x20, x19, [sp, #0x90]
100a55840:     	stp	x29, x30, [sp, #0xa0]
100a55844:     	add	x29, sp, #0xa0
100a55848:     	mov	x22, x0
100a5584c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a55850:     	ldr	x8, [x8, #0x10]
100a55854:     	ldr	x8, [x8]
100a55858:     	str	x8, [sp, #0x48]
100a5585c:     	ldp	x21, x20, [x2]
100a55860:     	ldr	x19, [x2, #0x10]
100a55864:     	adrp	x27, 0x10260f000 <__MergedGlobals.122+0x600>
100a55868:     	ldr	x23, [x27, #0xde0]
100a5586c:     	cbz	x23, 0x100a558ac <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x84>
100a55870:     	ldr	x8, [x23]
100a55874:     	cmp	x8, #0x2
100a55878:     	b.lt	0x100a55888 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x60>
100a5587c:     	sub	x8, x8, #0x1
100a55880:     	str	x8, [x23]
100a55884:     	b	0x100a558ac <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x84>
100a55888:     	ldr	x9, [x23, #0x10]
100a5588c:     	cbz	x9, 0x100a558d4 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0xac>
100a55890:     	subs	x8, x8, #0x1
100a55894:     	str	x8, [x23]
100a55898:     	b.ne	0x100a558ac <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x84>
100a5589c:     	ldr	x8, [x23, #0x8]
100a558a0:     	ldr	x8, [x8, #0x30]
100a558a4:     	mov	x0, x23
100a558a8:     	blr	x8
100a558ac:     	adrp	x24, 0x10260f000 <__MergedGlobals.122+0x600>
100a558b0:     	add	x24, x24, #0xd68
100a558b4:     	ldr	x1, [x24]
100a558b8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a558bc:     	ldr	x2, [x8, #0xc10]
100a558c0:     	mov	x0, x22
100a558c4:     	mov	w3, #0x18               ; =24
100a558c8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a558cc:     	mov	x23, x0
100a558d0:     	str	x0, [x24, #0x78]
100a558d4:     	ldr	x9, [x22, #0x38]
100a558d8:     	add	x10, x23, #0x58
100a558dc:     	ldr	x8, [x9, #0x8]
100a558e0:     	str	x8, [x23, #0x88]
100a558e4:     	str	x10, [x9, #0x8]
100a558e8:     	cbz	x8, 0x100a55934 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x10c>
100a558ec:     	ldrb	w9, [x8, #0x45]
100a558f0:     	cmp	w9, #0x1
100a558f4:     	b.eq	0x100a55914 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0xec>
100a558f8:     	ldr	x9, [x8, #0x38]
100a558fc:     	ldr	x10, [x8, #0x20]
100a55900:     	ldrsw	x11, [x10, #0xa8]
100a55904:     	add	x10, x10, x11, lsl #1
100a55908:     	add	x10, x10, #0xb8
100a5590c:     	cmp	x9, x10
100a55910:     	b.lo	0x100a55934 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x10c>
100a55914:     	ldr	x9, [x23, #0x80]
100a55918:     	cbz	x9, 0x100a55934 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x10c>
100a5591c:     	ldr	x8, [x8, #0x28]
100a55920:     	str	x8, [x9, #0x10]
100a55924:     	cbz	x8, 0x100a55934 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x10c>
100a55928:     	ldr	x9, [x8]
100a5592c:     	add	x9, x9, #0x1
100a55930:     	str	x9, [x8]
100a55934:     	str	wzr, [x23, #0x40]
100a55938:     	ldr	x8, [x23]
100a5593c:     	add	x8, x8, #0x1
100a55940:     	str	x8, [x23]
100a55944:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a55948:     	ldr	x28, [x28, #0x3a0]
100a5594c:     	cmp	x20, x28
100a55950:     	b.eq	0x100a559a4 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x17c>
100a55954:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a55958:     	ldr	x8, [x8, #0x380]
100a5595c:     	cmp	x20, x8
100a55960:     	b.eq	0x100a559ec <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x1c4>
100a55964:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a55968:     	ldr	x8, [x8, #0x388]
100a5596c:     	cmp	x20, x8
100a55970:     	b.eq	0x100a559ec <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x1c4>
100a55974:     	ldr	x8, [x20, #0x8]
100a55978:     	ldr	x9, [x8, #0x60]
100a5597c:     	cbz	x9, 0x100a559ac <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x184>
100a55980:     	ldr	x9, [x9, #0x48]
100a55984:     	cbz	x9, 0x100a559ac <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x184>
100a55988:     	mov	x0, x20
100a5598c:     	blr	x9
100a55990:     	sxtw	x0, w0
100a55994:     	mov	x8, x20
100a55998:     	cmp	x0, #0x0
100a5599c:     	b.gt	0x100a559f8 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x1d0>
100a559a0:     	b	0x100a559e8 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x1c0>
100a559a4:     	mov	x8, x28
100a559a8:     	b	0x100a559f8 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x1d0>
100a559ac:     	ldr	x9, [x8, #0x70]
100a559b0:     	cbz	x9, 0x100a559bc <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x194>
100a559b4:     	ldr	x9, [x9]
100a559b8:     	cbnz	x9, 0x100a559d4 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x1ac>
100a559bc:     	ldr	x9, [x8, #0x68]
100a559c0:     	mov	x8, x20
100a559c4:     	cbz	x9, 0x100a559f8 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x1d0>
100a559c8:     	ldr	x9, [x9]
100a559cc:     	mov	x8, x20
100a559d0:     	cbz	x9, 0x100a559f8 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x1d0>
100a559d4:     	mov	x0, x20
100a559d8:     	blr	x9
100a559dc:     	mov	x8, x20
100a559e0:     	cmp	x0, #0x0
100a559e4:     	b.gt	0x100a559f8 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x1d0>
100a559e8:     	cbnz	x0, 0x100a55a60 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x238>
100a559ec:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a559f0:     	add	x8, x8, #0xf78
100a559f4:     	ldr	x8, [x8, #0x48]
100a559f8:     	mov	x0, x8
100a559fc:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a55a00:     	cbz	x0, 0x100a55a60 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x238>
100a55a04:     	mov	x25, x0
100a55a08:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a55a0c:     	ldr	x2, [x8, #0xfd8]
100a55a10:     	mov	x0, x22
100a55a14:     	mov	x1, x21
100a55a18:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a55a1c:     	cbz	x0, 0x100a55a80 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x258>
100a55a20:     	mov	x24, x0
100a55a24:     	mov	x1, x25
100a55a28:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100a55a2c:     	mov	x26, x0
100a55a30:     	ldr	x8, [x25]
100a55a34:     	subs	x8, x8, #0x1
100a55a38:     	str	x8, [x25]
100a55a3c:     	b.eq	0x100a55afc <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x2d4>
100a55a40:     	ldr	x8, [x24]
100a55a44:     	subs	x8, x8, #0x1
100a55a48:     	str	x8, [x24]
100a55a4c:     	b.eq	0x100a55b1c <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x2f4>
100a55a50:     	cmp	w26, #0x1
100a55a54:     	b.eq	0x100a55b34 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x30c>
100a55a58:     	cmn	w26, #0x1
100a55a5c:     	b.ne	0x100a55b64 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x33c>
100a55a60:     	ldr	q0, [x22, #0x60]
100a55a64:     	str	q0, [sp, #0x20]
100a55a68:     	ldr	x24, [x22, #0x70]
100a55a6c:     	str	xzr, [x22, #0x70]
100a55a70:     	mov	w1, #0x81               ; =129
100a55a74:     	stp	xzr, xzr, [x22, #0x60]
100a55a78:     	cbnz	x24, 0x100a55abc <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x294>
100a55a7c:     	b	0x100a55df8 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x5d0>
100a55a80:     	ldr	q0, [x22, #0x60]
100a55a84:     	str	q0, [sp, #0x20]
100a55a88:     	ldr	x24, [x22, #0x70]
100a55a8c:     	stp	xzr, xzr, [x22, #0x68]
100a55a90:     	str	xzr, [x22, #0x60]
100a55a94:     	ldr	x8, [x25]
100a55a98:     	subs	x8, x8, #0x1
100a55a9c:     	str	x8, [x25]
100a55aa0:     	b.ne	0x100a55ab4 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x28c>
100a55aa4:     	ldr	x8, [x25, #0x8]
100a55aa8:     	ldr	x8, [x8, #0x30]
100a55aac:     	mov	x0, x25
100a55ab0:     	blr	x8
100a55ab4:     	mov	w1, #0x81               ; =129
100a55ab8:     	cbz	x24, 0x100a55df8 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x5d0>
100a55abc:     	ldr	x8, [x24, #0x18]
100a55ac0:     	cmp	x8, x23
100a55ac4:     	b.eq	0x100a55af4 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x2cc>
100a55ac8:     	mov	x0, x23
100a55acc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a55ad0:     	mov	x25, x0
100a55ad4:     	str	x24, [x0, #0x10]
100a55ad8:     	ldr	x8, [x24]
100a55adc:     	cbnz	x8, 0x100a55e04 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x5dc>
100a55ae0:     	ldr	x8, [x24, #0x8]
100a55ae4:     	ldr	x8, [x8, #0x30]
100a55ae8:     	mov	x0, x24
100a55aec:     	blr	x8
100a55af0:     	b	0x100a55e04 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x5dc>
100a55af4:     	mov	x25, x24
100a55af8:     	b	0x100a55e04 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x5dc>
100a55afc:     	ldr	x8, [x25, #0x8]
100a55b00:     	ldr	x8, [x8, #0x30]
100a55b04:     	mov	x0, x25
100a55b08:     	blr	x8
100a55b0c:     	ldr	x8, [x24]
100a55b10:     	subs	x8, x8, #0x1
100a55b14:     	str	x8, [x24]
100a55b18:     	b.ne	0x100a55a50 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x228>
100a55b1c:     	ldr	x8, [x24, #0x8]
100a55b20:     	ldr	x8, [x8, #0x30]
100a55b24:     	mov	x0, x24
100a55b28:     	blr	x8
100a55b2c:     	cmp	w26, #0x1
100a55b30:     	b.ne	0x100a55a58 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x230>
100a55b34:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a55b38:     	ldr	x2, [x8, #0xeb0]
100a55b3c:     	mov	x0, x22
100a55b40:     	mov	x1, x21
100a55b44:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a55b48:     	cbnz	x0, 0x100a55cac <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x484>
100a55b4c:     	ldr	q0, [x22, #0x60]
100a55b50:     	str	q0, [sp, #0x20]
100a55b54:     	ldr	x24, [x22, #0x70]
100a55b58:     	str	xzr, [x22, #0x70]
100a55b5c:     	mov	w1, #0x82               ; =130
100a55b60:     	b	0x100a55a74 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x24c>
100a55b64:     	mov	w8, #0x83               ; =131
100a55b68:     	str	w8, [x23, #0x28]
100a55b6c:     	stp	x20, x19, [sp, #0x38]
100a55b70:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a55b74:     	ldr	x2, [x8, #0xfe0]
100a55b78:     	add	x3, sp, #0x38
100a55b7c:     	mov	x0, x22
100a55b80:     	mov	x1, x21
100a55b84:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a55b88:     	cbz	x0, 0x100a55bdc <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x3b4>
100a55b8c:     	cmp	x0, x28
100a55b90:     	b.eq	0x100a55c40 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x418>
100a55b94:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a55b98:     	ldr	x8, [x8, #0x380]
100a55b9c:     	mov	w24, #0x1               ; =1
100a55ba0:     	cmp	x0, x8
100a55ba4:     	b.eq	0x100a55c44 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x41c>
100a55ba8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a55bac:     	ldr	x8, [x8, #0x388]
100a55bb0:     	cmp	x0, x8
100a55bb4:     	b.eq	0x100a55c44 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x41c>
100a55bb8:     	ldr	x8, [x0, #0x8]
100a55bbc:     	ldr	x9, [x8, #0x60]
100a55bc0:     	cbz	x9, 0x100a55bf4 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x3cc>
100a55bc4:     	ldr	x9, [x9, #0x48]
100a55bc8:     	cbz	x9, 0x100a55bf4 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x3cc>
100a55bcc:     	mov	x25, x0
100a55bd0:     	blr	x9
100a55bd4:     	sxtw	x8, w0
100a55bd8:     	b	0x100a55c2c <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x404>
100a55bdc:     	ldr	q0, [x22, #0x60]
100a55be0:     	str	q0, [sp, #0x20]
100a55be4:     	ldr	x24, [x22, #0x70]
100a55be8:     	str	xzr, [x22, #0x70]
100a55bec:     	mov	w1, #0x83               ; =131
100a55bf0:     	b	0x100a55a74 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x24c>
100a55bf4:     	ldr	x9, [x8, #0x70]
100a55bf8:     	cbz	x9, 0x100a55c10 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x3e8>
100a55bfc:     	ldr	x9, [x9]
100a55c00:     	cbz	x9, 0x100a55c10 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x3e8>
100a55c04:     	mov	x25, x0
100a55c08:     	blr	x9
100a55c0c:     	b	0x100a55c28 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x400>
100a55c10:     	ldr	x8, [x8, #0x68]
100a55c14:     	cbz	x8, 0x100a55c40 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x418>
100a55c18:     	ldr	x8, [x8]
100a55c1c:     	cbz	x8, 0x100a55c40 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x418>
100a55c20:     	mov	x25, x0
100a55c24:     	blr	x8
100a55c28:     	mov	x8, x0
100a55c2c:     	cmp	x8, #0x0
100a55c30:     	b.le	0x100a55db8 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x590>
100a55c34:     	mov	w24, #0x0               ; =0
100a55c38:     	mov	x0, x25
100a55c3c:     	b	0x100a55c44 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x41c>
100a55c40:     	mov	w24, #0x0               ; =0
100a55c44:     	ldr	x8, [x0]
100a55c48:     	subs	x8, x8, #0x1
100a55c4c:     	str	x8, [x0]
100a55c50:     	b.ne	0x100a55c60 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x438>
100a55c54:     	ldr	x8, [x0, #0x8]
100a55c58:     	ldr	x8, [x8, #0x30]
100a55c5c:     	blr	x8
100a55c60:     	tbz	w24, #0x0, 0x100a55c94 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x46c>
100a55c64:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a55c68:     	ldr	x2, [x8, #0xe88]
100a55c6c:     	mov	x0, x22
100a55c70:     	mov	x1, x21
100a55c74:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a55c78:     	cbnz	x0, 0x100a55cac <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x484>
100a55c7c:     	ldr	q0, [x22, #0x60]
100a55c80:     	str	q0, [sp, #0x20]
100a55c84:     	ldr	x24, [x22, #0x70]
100a55c88:     	str	xzr, [x22, #0x70]
100a55c8c:     	mov	w1, #0x85               ; =133
100a55c90:     	b	0x100a55a74 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x24c>
100a55c94:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a55c98:     	ldr	x2, [x8, #0xfe8]
100a55c9c:     	mov	x0, x22
100a55ca0:     	mov	x1, x21
100a55ca4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a55ca8:     	cbz	x0, 0x100a55da0 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x578>
100a55cac:     	ldr	x8, [x22, #0x38]
100a55cb0:     	ldr	x9, [x8, #0x8]
100a55cb4:     	ldp	x22, x9, [x9, #0x28]
100a55cb8:     	str	x9, [x8, #0x8]
100a55cbc:     	mov	w8, #-0x1               ; =-1
100a55cc0:     	str	w8, [x22, #0x40]
100a55cc4:     	ldr	x8, [x22, #0x10]
100a55cc8:     	cbz	x8, 0x100a55cf8 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x4d0>
100a55ccc:     	str	xzr, [x22, #0x10]
100a55cd0:     	ldr	x9, [x8]
100a55cd4:     	subs	x9, x9, #0x1
100a55cd8:     	str	x9, [x8]
100a55cdc:     	b.ne	0x100a55cf8 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x4d0>
100a55ce0:     	ldr	x9, [x8, #0x8]
100a55ce4:     	ldr	x9, [x9, #0x30]
100a55ce8:     	mov	x23, x0
100a55cec:     	mov	x0, x8
100a55cf0:     	blr	x9
100a55cf4:     	mov	x0, x23
100a55cf8:     	ldr	x8, [x22]
100a55cfc:     	subs	x8, x8, #0x1
100a55d00:     	str	x8, [x22]
100a55d04:     	b.eq	0x100a55d30 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x508>
100a55d08:     	str	xzr, [x22, #0x88]
100a55d0c:     	ldr	x8, [x21]
100a55d10:     	subs	x8, x8, #0x1
100a55d14:     	str	x8, [x21]
100a55d18:     	b.eq	0x100a55d5c <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x534>
100a55d1c:     	ldr	x8, [x20]
100a55d20:     	subs	x8, x8, #0x1
100a55d24:     	str	x8, [x20]
100a55d28:     	b.ne	0x100a55fcc <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x7a4>
100a55d2c:     	b	0x100a55d84 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x55c>
100a55d30:     	ldr	x8, [x22, #0x8]
100a55d34:     	ldr	x8, [x8, #0x30]
100a55d38:     	mov	x23, x0
100a55d3c:     	mov	x0, x22
100a55d40:     	blr	x8
100a55d44:     	mov	x0, x23
100a55d48:     	str	xzr, [x22, #0x88]
100a55d4c:     	ldr	x8, [x21]
100a55d50:     	subs	x8, x8, #0x1
100a55d54:     	str	x8, [x21]
100a55d58:     	b.ne	0x100a55d1c <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x4f4>
100a55d5c:     	ldr	x8, [x21, #0x8]
100a55d60:     	ldr	x8, [x8, #0x30]
100a55d64:     	mov	x22, x0
100a55d68:     	mov	x0, x21
100a55d6c:     	blr	x8
100a55d70:     	mov	x0, x22
100a55d74:     	ldr	x8, [x20]
100a55d78:     	subs	x8, x8, #0x1
100a55d7c:     	str	x8, [x20]
100a55d80:     	b.ne	0x100a55fcc <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x7a4>
100a55d84:     	ldr	x8, [x20, #0x8]
100a55d88:     	ldr	x8, [x8, #0x30]
100a55d8c:     	mov	x21, x0
100a55d90:     	mov	x0, x20
100a55d94:     	blr	x8
100a55d98:     	mov	x0, x21
100a55d9c:     	b	0x100a55fcc <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x7a4>
100a55da0:     	ldr	q0, [x22, #0x60]
100a55da4:     	str	q0, [sp, #0x20]
100a55da8:     	ldr	x24, [x22, #0x70]
100a55dac:     	str	xzr, [x22, #0x70]
100a55db0:     	mov	w1, #0x84               ; =132
100a55db4:     	b	0x100a55a74 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x24c>
100a55db8:     	mov	x0, x25
100a55dbc:     	cbz	x8, 0x100a55c44 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x41c>
100a55dc0:     	ldr	q0, [x22, #0x60]
100a55dc4:     	str	q0, [sp, #0x20]
100a55dc8:     	ldr	x24, [x22, #0x70]
100a55dcc:     	stp	xzr, xzr, [x22, #0x68]
100a55dd0:     	str	xzr, [x22, #0x60]
100a55dd4:     	ldr	x8, [x0]
100a55dd8:     	subs	x8, x8, #0x1
100a55ddc:     	str	x8, [x0]
100a55de0:     	b.ne	0x100a55df0 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x5c8>
100a55de4:     	ldr	x8, [x0, #0x8]
100a55de8:     	ldr	x8, [x8, #0x30]
100a55dec:     	blr	x8
100a55df0:     	mov	w1, #0x83               ; =131
100a55df4:     	cbnz	x24, 0x100a55abc <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x294>
100a55df8:     	mov	x0, x23
100a55dfc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a55e00:     	mov	x25, x0
100a55e04:     	stp	x20, x19, [sp, #0x8]
100a55e08:     	str	x21, [sp]
100a55e0c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a55e10:     	add	x1, x1, #0x97d
100a55e14:     	mov	x0, x23
100a55e18:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a55e1c:     	ldr	x0, [x27, #0xde0]
100a55e20:     	cmp	x23, x0
100a55e24:     	b.ne	0x100a55e48 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x620>
100a55e28:     	ldr	x8, [x0]
100a55e2c:     	subs	x8, x8, #0x1
100a55e30:     	str	x8, [x0]
100a55e34:     	b.ne	0x100a55e44 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x61c>
100a55e38:     	ldr	x8, [x0, #0x8]
100a55e3c:     	ldr	x8, [x8, #0x30]
100a55e40:     	blr	x8
100a55e44:     	str	xzr, [x27, #0xde0]
100a55e48:     	ldr	x8, [x22, #0x38]
100a55e4c:     	ldr	x9, [x8, #0x8]
100a55e50:     	ldp	x23, x9, [x9, #0x28]
100a55e54:     	str	x9, [x8, #0x8]
100a55e58:     	mov	w8, #-0x1               ; =-1
100a55e5c:     	str	w8, [x23, #0x40]
100a55e60:     	ldr	x0, [x23, #0x10]
100a55e64:     	cbz	x0, 0x100a55e7c <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x654>
100a55e68:     	str	xzr, [x23, #0x10]
100a55e6c:     	ldr	x8, [x0]
100a55e70:     	subs	x8, x8, #0x1
100a55e74:     	str	x8, [x0]
100a55e78:     	b.eq	0x100a55edc <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x6b4>
100a55e7c:     	ldr	x8, [x23]
100a55e80:     	subs	x8, x8, #0x1
100a55e84:     	str	x8, [x23]
100a55e88:     	b.eq	0x100a55ef8 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x6d0>
100a55e8c:     	str	xzr, [x23, #0x88]
100a55e90:     	ldr	x8, [x21]
100a55e94:     	subs	x8, x8, #0x1
100a55e98:     	str	x8, [x21]
100a55e9c:     	b.eq	0x100a55f1c <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x6f4>
100a55ea0:     	ldr	x8, [x20]
100a55ea4:     	subs	x8, x8, #0x1
100a55ea8:     	str	x8, [x20]
100a55eac:     	b.eq	0x100a55f3c <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x714>
100a55eb0:     	ldr	x8, [x19]
100a55eb4:     	subs	x8, x8, #0x1
100a55eb8:     	str	x8, [x19]
100a55ebc:     	b.eq	0x100a55f5c <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x734>
100a55ec0:     	ldp	x0, x20, [x22, #0x60]
100a55ec4:     	ldr	x19, [x22, #0x70]
100a55ec8:     	ldr	q0, [sp, #0x20]
100a55ecc:     	str	q0, [x22, #0x60]
100a55ed0:     	str	x25, [x22, #0x70]
100a55ed4:     	cbnz	x0, 0x100a55f84 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x75c>
100a55ed8:     	b	0x100a55fa0 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x778>
100a55edc:     	ldr	x8, [x0, #0x8]
100a55ee0:     	ldr	x8, [x8, #0x30]
100a55ee4:     	blr	x8
100a55ee8:     	ldr	x8, [x23]
100a55eec:     	subs	x8, x8, #0x1
100a55ef0:     	str	x8, [x23]
100a55ef4:     	b.ne	0x100a55e8c <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x664>
100a55ef8:     	ldr	x8, [x23, #0x8]
100a55efc:     	ldr	x8, [x8, #0x30]
100a55f00:     	mov	x0, x23
100a55f04:     	blr	x8
100a55f08:     	str	xzr, [x23, #0x88]
100a55f0c:     	ldr	x8, [x21]
100a55f10:     	subs	x8, x8, #0x1
100a55f14:     	str	x8, [x21]
100a55f18:     	b.ne	0x100a55ea0 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x678>
100a55f1c:     	ldr	x8, [x21, #0x8]
100a55f20:     	ldr	x8, [x8, #0x30]
100a55f24:     	mov	x0, x21
100a55f28:     	blr	x8
100a55f2c:     	ldr	x8, [x20]
100a55f30:     	subs	x8, x8, #0x1
100a55f34:     	str	x8, [x20]
100a55f38:     	b.ne	0x100a55eb0 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x688>
100a55f3c:     	ldr	x8, [x20, #0x8]
100a55f40:     	ldr	x8, [x8, #0x30]
100a55f44:     	mov	x0, x20
100a55f48:     	blr	x8
100a55f4c:     	ldr	x8, [x19]
100a55f50:     	subs	x8, x8, #0x1
100a55f54:     	str	x8, [x19]
100a55f58:     	b.ne	0x100a55ec0 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x698>
100a55f5c:     	ldr	x8, [x19, #0x8]
100a55f60:     	ldr	x8, [x8, #0x30]
100a55f64:     	mov	x0, x19
100a55f68:     	blr	x8
100a55f6c:     	ldp	x0, x20, [x22, #0x60]
100a55f70:     	ldr	x19, [x22, #0x70]
100a55f74:     	ldr	q0, [sp, #0x20]
100a55f78:     	str	q0, [x22, #0x60]
100a55f7c:     	str	x25, [x22, #0x70]
100a55f80:     	cbz	x0, 0x100a55fa0 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x778>
100a55f84:     	ldr	x8, [x0]
100a55f88:     	subs	x8, x8, #0x1
100a55f8c:     	str	x8, [x0]
100a55f90:     	b.ne	0x100a55fa0 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x778>
100a55f94:     	ldr	x8, [x0, #0x8]
100a55f98:     	ldr	x8, [x8, #0x30]
100a55f9c:     	blr	x8
100a55fa0:     	cbz	x20, 0x100a55fc4 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x79c>
100a55fa4:     	ldr	x8, [x20]
100a55fa8:     	subs	x8, x8, #0x1
100a55fac:     	str	x8, [x20]
100a55fb0:     	b.ne	0x100a55fc4 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x79c>
100a55fb4:     	ldr	x8, [x20, #0x8]
100a55fb8:     	ldr	x8, [x8, #0x30]
100a55fbc:     	mov	x0, x20
100a55fc0:     	blr	x8
100a55fc4:     	mov	x0, #0x0                ; =0
100a55fc8:     	cbz	x19, 0x100a55ff4 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x7cc>
100a55fcc:     	ldr	x8, [x19]
100a55fd0:     	subs	x8, x8, #0x1
100a55fd4:     	str	x8, [x19]
100a55fd8:     	b.ne	0x100a55ff4 <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x7cc>
100a55fdc:     	ldr	x8, [x19, #0x8]
100a55fe0:     	ldr	x8, [x8, #0x30]
100a55fe4:     	mov	x20, x0
100a55fe8:     	mov	x0, x19
100a55fec:     	blr	x8
100a55ff0:     	mov	x0, x20
100a55ff4:     	ldr	x8, [sp, #0x48]
100a55ff8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a55ffc:     	ldr	x9, [x9, #0x10]
100a56000:     	ldr	x9, [x9]
100a56004:     	cmp	x9, x8
100a56008:     	b.ne	0x100a5602c <_impl_backend$services$desktop_bridge_route_service$$$function__8__resolve_proxy_timeout_seconds+0x804>
100a5600c:     	ldp	x29, x30, [sp, #0xa0]
100a56010:     	ldp	x20, x19, [sp, #0x90]
100a56014:     	ldp	x22, x21, [sp, #0x80]
100a56018:     	ldp	x24, x23, [sp, #0x70]
100a5601c:     	ldp	x26, x25, [sp, #0x60]
100a56020:     	ldp	x28, x27, [sp, #0x50]
100a56024:     	add	sp, sp, #0xb0
100a56028:     	ret
100a5602c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100a56030 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge>:
100a56030:     	stp	x28, x27, [sp, #-0x60]!
100a56034:     	stp	x26, x25, [sp, #0x10]
100a56038:     	stp	x24, x23, [sp, #0x20]
100a5603c:     	stp	x22, x21, [sp, #0x30]
100a56040:     	stp	x20, x19, [sp, #0x40]
100a56044:     	stp	x29, x30, [sp, #0x50]
100a56048:     	add	x29, sp, #0x50
100a5604c:     	sub	sp, sp, #0x230
100a56050:     	mov	x22, x0
100a56054:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a56058:     	ldr	x8, [x8, #0x10]
100a5605c:     	ldr	x8, [x8]
100a56060:     	stur	x8, [x29, #-0x60]
100a56064:     	ldp	x25, x21, [x2]
100a56068:     	ldr	x19, [x2, #0x10]
100a5606c:     	stp	xzr, xzr, [x29, #-0x100]
100a56070:     	stur	xzr, [x29, #-0xf0]
100a56074:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a56078:     	ldr	x23, [x8, #0xde8]
100a5607c:     	cbz	x23, 0x100a560bc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x8c>
100a56080:     	ldr	x8, [x23]
100a56084:     	cmp	x8, #0x2
100a56088:     	b.lt	0x100a56098 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x68>
100a5608c:     	sub	x8, x8, #0x1
100a56090:     	str	x8, [x23]
100a56094:     	b	0x100a560bc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x8c>
100a56098:     	ldr	x9, [x23, #0x10]
100a5609c:     	cbz	x9, 0x100a560e4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xb4>
100a560a0:     	subs	x8, x8, #0x1
100a560a4:     	str	x8, [x23]
100a560a8:     	b.ne	0x100a560bc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x8c>
100a560ac:     	ldr	x8, [x23, #0x8]
100a560b0:     	ldr	x8, [x8, #0x30]
100a560b4:     	mov	x0, x23
100a560b8:     	blr	x8
100a560bc:     	adrp	x20, 0x10260f000 <__MergedGlobals.122+0x600>
100a560c0:     	add	x20, x20, #0xd58
100a560c4:     	ldr	x1, [x20]
100a560c8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a560cc:     	ldr	x2, [x8, #0xc10]
100a560d0:     	mov	x0, x22
100a560d4:     	mov	w3, #0x60               ; =96
100a560d8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a560dc:     	mov	x23, x0
100a560e0:     	str	x0, [x20, #0x90]
100a560e4:     	ldr	x9, [x22, #0x38]
100a560e8:     	add	x10, x23, #0x58
100a560ec:     	ldr	x8, [x9, #0x8]
100a560f0:     	str	x8, [x23, #0x88]
100a560f4:     	str	x10, [x9, #0x8]
100a560f8:     	cbz	x8, 0x100a56144 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x114>
100a560fc:     	ldrb	w9, [x8, #0x45]
100a56100:     	cmp	w9, #0x1
100a56104:     	b.eq	0x100a56124 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xf4>
100a56108:     	ldr	x9, [x8, #0x38]
100a5610c:     	ldr	x10, [x8, #0x20]
100a56110:     	ldrsw	x11, [x10, #0xa8]
100a56114:     	add	x10, x10, x11, lsl #1
100a56118:     	add	x10, x10, #0xb8
100a5611c:     	cmp	x9, x10
100a56120:     	b.lo	0x100a56144 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x114>
100a56124:     	ldr	x9, [x23, #0x80]
100a56128:     	cbz	x9, 0x100a56144 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x114>
100a5612c:     	ldr	x8, [x8, #0x28]
100a56130:     	str	x8, [x9, #0x10]
100a56134:     	cbz	x8, 0x100a56144 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x114>
100a56138:     	ldr	x9, [x8]
100a5613c:     	add	x9, x9, #0x1
100a56140:     	str	x9, [x8]
100a56144:     	str	x21, [sp, #0x98]
100a56148:     	str	wzr, [x23, #0x40]
100a5614c:     	ldr	x8, [x23]
100a56150:     	add	x8, x8, #0x1
100a56154:     	str	x8, [x23]
100a56158:     	mov	w8, #0x88               ; =136
100a5615c:     	str	w8, [x23, #0x28]
100a56160:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a56164:     	ldr	x2, [x8, #0xe68]
100a56168:     	mov	x0, x22
100a5616c:     	mov	x1, x25
100a56170:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a56174:     	stp	x22, x25, [sp, #0xb0]
100a56178:     	str	x23, [sp, #0xa0]
100a5617c:     	cbz	x0, 0x100a56484 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x454>
100a56180:     	mov	x20, x0
100a56184:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a56188:     	ldr	x28, [x28, #0x3a0]
100a5618c:     	cmp	x0, x28
100a56190:     	b.eq	0x100a561e0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1b0>
100a56194:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a56198:     	ldr	x8, [x8, #0x380]
100a5619c:     	cmp	x20, x8
100a561a0:     	b.eq	0x100a5628c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x25c>
100a561a4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a561a8:     	ldr	x8, [x8, #0x388]
100a561ac:     	cmp	x20, x8
100a561b0:     	b.eq	0x100a5628c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x25c>
100a561b4:     	ldr	x8, [x20, #0x8]
100a561b8:     	ldr	x9, [x8, #0x60]
100a561bc:     	cbz	x9, 0x100a561e8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1b8>
100a561c0:     	ldr	x9, [x9, #0x48]
100a561c4:     	cbz	x9, 0x100a561e8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1b8>
100a561c8:     	mov	x0, x20
100a561cc:     	blr	x9
100a561d0:     	sxtw	x0, w0
100a561d4:     	cmp	x0, #0x0
100a561d8:     	b.gt	0x100a562c4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x294>
100a561dc:     	b	0x100a5622c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1fc>
100a561e0:     	mov	x20, x28
100a561e4:     	b	0x100a562c4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x294>
100a561e8:     	ldr	x9, [x8, #0x70]
100a561ec:     	cbz	x9, 0x100a5620c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1dc>
100a561f0:     	ldr	x9, [x9]
100a561f4:     	cbz	x9, 0x100a5620c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1dc>
100a561f8:     	mov	x0, x20
100a561fc:     	blr	x9
100a56200:     	cmp	x0, #0x0
100a56204:     	b.gt	0x100a562c4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x294>
100a56208:     	b	0x100a5622c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1fc>
100a5620c:     	ldr	x8, [x8, #0x68]
100a56210:     	cbz	x8, 0x100a562c4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x294>
100a56214:     	ldr	x8, [x8]
100a56218:     	cbz	x8, 0x100a562c4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x294>
100a5621c:     	mov	x0, x20
100a56220:     	blr	x8
100a56224:     	cmp	x0, #0x0
100a56228:     	b.gt	0x100a562c4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x294>
100a5622c:     	cbz	x0, 0x100a5628c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x25c>
100a56230:     	ldr	q0, [x22, #0x60]
100a56234:     	stur	q0, [x29, #-0x100]
100a56238:     	ldr	x8, [x22, #0x70]
100a5623c:     	stur	x8, [x29, #-0xf0]
100a56240:     	stp	xzr, xzr, [x22, #0x68]
100a56244:     	str	xzr, [x22, #0x60]
100a56248:     	ldr	x8, [x20]
100a5624c:     	subs	x8, x8, #0x1
100a56250:     	str	x8, [x20]
100a56254:     	b.ne	0x100a56268 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x238>
100a56258:     	ldr	x8, [x20, #0x8]
100a5625c:     	ldr	x8, [x8, #0x30]
100a56260:     	mov	x0, x20
100a56264:     	blr	x8
100a56268:     	mov	x9, #0x0                ; =0
100a5626c:     	mov	x21, #0x0               ; =0
100a56270:     	mov	x23, #0x0               ; =0
100a56274:     	mov	x12, #0x0               ; =0
100a56278:     	mov	x11, #0x0               ; =0
100a5627c:     	mov	x10, #0x0               ; =0
100a56280:     	mov	x28, #0x0               ; =0
100a56284:     	mov	x27, #0x0               ; =0
100a56288:     	b	0x100a564bc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x48c>
100a5628c:     	ldr	x8, [x20]
100a56290:     	subs	x8, x8, #0x1
100a56294:     	str	x8, [x20]
100a56298:     	b.ne	0x100a562ac <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x27c>
100a5629c:     	ldr	x8, [x20, #0x8]
100a562a0:     	ldr	x8, [x8, #0x30]
100a562a4:     	mov	x0, x20
100a562a8:     	blr	x8
100a562ac:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a562b0:     	add	x8, x8, #0xf78
100a562b4:     	ldr	x20, [x8, #0x48]
100a562b8:     	ldr	x8, [x20]
100a562bc:     	add	x8, x8, #0x1
100a562c0:     	str	x8, [x20]
100a562c4:     	mov	x0, x20
100a562c8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a562cc:     	mov	x21, x0
100a562d0:     	ldr	x8, [x20]
100a562d4:     	subs	x8, x8, #0x1
100a562d8:     	str	x8, [x20]
100a562dc:     	b.eq	0x100a562e8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2b8>
100a562e0:     	cbnz	x21, 0x100a562fc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2cc>
100a562e4:     	b	0x100a563b0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x380>
100a562e8:     	ldr	x8, [x20, #0x8]
100a562ec:     	ldr	x8, [x8, #0x30]
100a562f0:     	mov	x0, x20
100a562f4:     	blr	x8
100a562f8:     	cbz	x21, 0x100a563b0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x380>
100a562fc:     	adrp	x24, 0x10260f000 <__MergedGlobals.122+0x600>
100a56300:     	ldr	x2, [x24, #0xf40]
100a56304:     	mov	x0, x22
100a56308:     	mov	x1, x21
100a5630c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a56310:     	mov	x20, x0
100a56314:     	ldr	x8, [x21]
100a56318:     	subs	x8, x8, #0x1
100a5631c:     	str	x8, [x21]
100a56320:     	b.eq	0x100a5632c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2fc>
100a56324:     	cbnz	x20, 0x100a56340 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x310>
100a56328:     	b	0x100a56484 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x454>
100a5632c:     	ldr	x8, [x21, #0x8]
100a56330:     	ldr	x8, [x8, #0x30]
100a56334:     	mov	x0, x21
100a56338:     	blr	x8
100a5633c:     	cbz	x20, 0x100a56484 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x454>
100a56340:     	mov	w8, #0x88               ; =136
100a56344:     	str	w8, [x23, #0x28]
100a56348:     	mov	x0, x22
100a5634c:     	mov	x1, x20
100a56350:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a56354:     	mov	x21, x0
100a56358:     	ldr	x8, [x20]
100a5635c:     	subs	x8, x8, #0x1
100a56360:     	str	x8, [x20]
100a56364:     	b.eq	0x100a5639c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x36c>
100a56368:     	cbz	x21, 0x100a563b0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x380>
100a5636c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a56370:     	ldr	x2, [x8, #0xff0]
100a56374:     	mov	x0, x22
100a56378:     	mov	x1, x21
100a5637c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a56380:     	mov	x20, x0
100a56384:     	ldr	x8, [x21]
100a56388:     	subs	x8, x8, #0x1
100a5638c:     	str	x8, [x21]
100a56390:     	b.eq	0x100a563b8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x388>
100a56394:     	cbnz	x20, 0x100a563cc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x39c>
100a56398:     	b	0x100a56484 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x454>
100a5639c:     	ldr	x8, [x20, #0x8]
100a563a0:     	ldr	x8, [x8, #0x30]
100a563a4:     	mov	x0, x20
100a563a8:     	blr	x8
100a563ac:     	cbnz	x21, 0x100a5636c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x33c>
100a563b0:     	mov	x9, #0x0                ; =0
100a563b4:     	b	0x100a5648c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x45c>
100a563b8:     	ldr	x8, [x21, #0x8]
100a563bc:     	ldr	x8, [x8, #0x30]
100a563c0:     	mov	x0, x21
100a563c4:     	blr	x8
100a563c8:     	cbz	x20, 0x100a56484 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x454>
100a563cc:     	mov	w8, #0x88               ; =136
100a563d0:     	str	w8, [x23, #0x28]
100a563d4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a563d8:     	ldr	x2, [x8, #0xf90]
100a563dc:     	mov	x0, x22
100a563e0:     	mov	x1, x20
100a563e4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a563e8:     	ldr	x8, [x20]
100a563ec:     	subs	x8, x8, #0x1
100a563f0:     	str	x8, [x20]
100a563f4:     	mov	x26, x0
100a563f8:     	b.ne	0x100a56410 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x3e0>
100a563fc:     	ldr	x8, [x20, #0x8]
100a56400:     	ldr	x8, [x8, #0x30]
100a56404:     	mov	x0, x20
100a56408:     	blr	x8
100a5640c:     	mov	x0, x26
100a56410:     	cbz	x0, 0x100a56484 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x454>
100a56414:     	mov	w8, #0x89               ; =137
100a56418:     	str	w8, [x23, #0x28]
100a5641c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a56420:     	ldr	x2, [x8, #0xe70]
100a56424:     	mov	x0, x22
100a56428:     	mov	x1, x25
100a5642c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a56430:     	cbz	x0, 0x100a56aec <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xabc>
100a56434:     	mov	x20, x0
100a56438:     	cmp	x0, x28
100a5643c:     	b.eq	0x100a5691c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x8ec>
100a56440:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a56444:     	ldr	x8, [x8, #0x380]
100a56448:     	cmp	x20, x8
100a5644c:     	b.eq	0x100a569bc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x98c>
100a56450:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a56454:     	ldr	x8, [x8, #0x388]
100a56458:     	cmp	x20, x8
100a5645c:     	b.eq	0x100a569bc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x98c>
100a56460:     	ldr	x8, [x20, #0x8]
100a56464:     	ldr	x9, [x8, #0x60]
100a56468:     	cbz	x9, 0x100a56924 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x8f4>
100a5646c:     	ldr	x9, [x9, #0x48]
100a56470:     	cbz	x9, 0x100a56924 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x8f4>
100a56474:     	mov	x0, x20
100a56478:     	blr	x9
100a5647c:     	sxtw	x0, w0
100a56480:     	b	0x100a56958 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x928>
100a56484:     	mov	x9, #0x0                ; =0
100a56488:     	mov	x21, #0x0               ; =0
100a5648c:     	mov	x23, #0x0               ; =0
100a56490:     	mov	x12, #0x0               ; =0
100a56494:     	mov	x11, #0x0               ; =0
100a56498:     	mov	x10, #0x0               ; =0
100a5649c:     	mov	x28, #0x0               ; =0
100a564a0:     	mov	x27, #0x0               ; =0
100a564a4:     	ldr	q0, [x22, #0x60]
100a564a8:     	stur	q0, [x29, #-0x100]
100a564ac:     	ldr	x8, [x22, #0x70]
100a564b0:     	stur	x8, [x29, #-0xf0]
100a564b4:     	stp	xzr, xzr, [x22, #0x68]
100a564b8:     	str	xzr, [x22, #0x60]
100a564bc:     	mov	w1, #0x88               ; =136
100a564c0:     	str	x19, [sp, #0xa8]
100a564c4:     	ldur	x26, [x29, #-0xf0]
100a564c8:     	cbz	x26, 0x100a56518 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x4e8>
100a564cc:     	ldr	x8, [x26, #0x18]
100a564d0:     	ldr	x25, [sp, #0xa0]
100a564d4:     	cmp	x8, x25
100a564d8:     	b.eq	0x100a56588 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x558>
100a564dc:     	mov	x22, x12
100a564e0:     	mov	x19, x11
100a564e4:     	mov	x24, x10
100a564e8:     	mov	x20, x28
100a564ec:     	mov	x28, x27
100a564f0:     	mov	x27, x9
100a564f4:     	mov	x0, x25
100a564f8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a564fc:     	str	x26, [x0, #0x10]
100a56500:     	ldr	x8, [x26]
100a56504:     	add	x8, x8, #0x1
100a56508:     	str	x8, [x26]
100a5650c:     	ldur	x8, [x29, #-0xf0]
100a56510:     	cbnz	x8, 0x100a56540 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x510>
100a56514:     	b	0x100a56568 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x538>
100a56518:     	mov	x22, x12
100a5651c:     	mov	x19, x11
100a56520:     	mov	x24, x10
100a56524:     	mov	x20, x28
100a56528:     	mov	x28, x27
100a5652c:     	mov	x27, x9
100a56530:     	ldr	x0, [sp, #0xa0]
100a56534:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a56538:     	ldur	x8, [x29, #-0xf0]
100a5653c:     	cbz	x8, 0x100a56568 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x538>
100a56540:     	ldr	x9, [x8]
100a56544:     	subs	x9, x9, #0x1
100a56548:     	str	x9, [x8]
100a5654c:     	b.ne	0x100a56568 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x538>
100a56550:     	ldr	x9, [x8, #0x8]
100a56554:     	ldr	x9, [x9, #0x30]
100a56558:     	mov	x25, x0
100a5655c:     	mov	x0, x8
100a56560:     	blr	x9
100a56564:     	mov	x0, x25
100a56568:     	stur	x0, [x29, #-0xf0]
100a5656c:     	mov	x9, x27
100a56570:     	mov	x27, x28
100a56574:     	mov	x28, x20
100a56578:     	mov	x10, x24
100a5657c:     	mov	x11, x19
100a56580:     	mov	x12, x22
100a56584:     	ldr	x25, [sp, #0xa0]
100a56588:     	stp	x23, x21, [sp, #0x88]
100a5658c:     	stp	xzr, x21, [sp, #0x50]
100a56590:     	stp	x12, x23, [sp, #0x40]
100a56594:     	mov	x22, x12
100a56598:     	mov	x19, x11
100a5659c:     	stp	x10, x11, [sp, #0x30]
100a565a0:     	mov	x24, x10
100a565a4:     	mov	x20, x28
100a565a8:     	stp	x27, x28, [sp, #0x20]
100a565ac:     	mov	x28, x27
100a565b0:     	mov	x27, x9
100a565b4:     	ldr	x8, [sp, #0xa8]
100a565b8:     	stp	x8, x9, [sp, #0x10]
100a565bc:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a565c0:     	add	x1, x1, #0xd3d
100a565c4:     	ldr	x26, [sp, #0x98]
100a565c8:     	ldr	x8, [sp, #0xb8]
100a565cc:     	stp	x8, x26, [sp]
100a565d0:     	mov	x0, x25
100a565d4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a565d8:     	adrp	x21, 0x10260f000 <__MergedGlobals.122+0x600>
100a565dc:     	ldr	x0, [x21, #0xde8]
100a565e0:     	cmp	x25, x0
100a565e4:     	b.ne	0x100a56608 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x5d8>
100a565e8:     	ldr	x8, [x0]
100a565ec:     	subs	x8, x8, #0x1
100a565f0:     	str	x8, [x0]
100a565f4:     	b.ne	0x100a56604 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x5d4>
100a565f8:     	ldr	x8, [x0, #0x8]
100a565fc:     	ldr	x8, [x8, #0x30]
100a56600:     	blr	x8
100a56604:     	str	xzr, [x21, #0xde8]
100a56608:     	ldr	x8, [sp, #0xb0]
100a5660c:     	ldr	x8, [x8, #0x38]
100a56610:     	ldr	x9, [x8, #0x8]
100a56614:     	ldp	x21, x9, [x9, #0x28]
100a56618:     	str	x9, [x8, #0x8]
100a5661c:     	mov	w8, #-0x1               ; =-1
100a56620:     	str	w8, [x21, #0x40]
100a56624:     	ldr	x0, [x21, #0x10]
100a56628:     	cbz	x0, 0x100a56640 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x610>
100a5662c:     	str	xzr, [x21, #0x10]
100a56630:     	ldr	x8, [x0]
100a56634:     	subs	x8, x8, #0x1
100a56638:     	str	x8, [x0]
100a5663c:     	b.eq	0x100a568fc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x8cc>
100a56640:     	ldr	x8, [x21]
100a56644:     	subs	x8, x8, #0x1
100a56648:     	str	x8, [x21]
100a5664c:     	b.ne	0x100a56660 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x630>
100a56650:     	ldr	x8, [x21, #0x8]
100a56654:     	ldr	x8, [x8, #0x30]
100a56658:     	mov	x0, x21
100a5665c:     	blr	x8
100a56660:     	str	xzr, [x21, #0x88]
100a56664:     	ldur	q0, [x29, #-0x100]
100a56668:     	str	q0, [sp, #0xc0]
100a5666c:     	ldur	x8, [x29, #-0xf0]
100a56670:     	str	x8, [sp, #0xd0]
100a56674:     	stp	xzr, xzr, [x29, #-0x100]
100a56678:     	stur	xzr, [x29, #-0xf0]
100a5667c:     	cbz	x27, 0x100a566a0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x670>
100a56680:     	ldr	x8, [x27]
100a56684:     	subs	x8, x8, #0x1
100a56688:     	str	x8, [x27]
100a5668c:     	b.ne	0x100a566a0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x670>
100a56690:     	ldr	x8, [x27, #0x8]
100a56694:     	ldr	x8, [x8, #0x30]
100a56698:     	mov	x0, x27
100a5669c:     	blr	x8
100a566a0:     	cbz	x28, 0x100a566c4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x694>
100a566a4:     	ldr	x8, [x28]
100a566a8:     	subs	x8, x8, #0x1
100a566ac:     	str	x8, [x28]
100a566b0:     	b.ne	0x100a566c4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x694>
100a566b4:     	ldr	x8, [x28, #0x8]
100a566b8:     	ldr	x8, [x8, #0x30]
100a566bc:     	mov	x0, x28
100a566c0:     	blr	x8
100a566c4:     	cbz	x20, 0x100a566e8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x6b8>
100a566c8:     	ldr	x8, [x20]
100a566cc:     	subs	x8, x8, #0x1
100a566d0:     	str	x8, [x20]
100a566d4:     	b.ne	0x100a566e8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x6b8>
100a566d8:     	ldr	x8, [x20, #0x8]
100a566dc:     	ldr	x8, [x8, #0x30]
100a566e0:     	mov	x0, x20
100a566e4:     	blr	x8
100a566e8:     	cbz	x24, 0x100a5670c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x6dc>
100a566ec:     	ldr	x8, [x24]
100a566f0:     	subs	x8, x8, #0x1
100a566f4:     	str	x8, [x24]
100a566f8:     	b.ne	0x100a5670c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x6dc>
100a566fc:     	ldr	x8, [x24, #0x8]
100a56700:     	ldr	x8, [x8, #0x30]
100a56704:     	mov	x0, x24
100a56708:     	blr	x8
100a5670c:     	ldr	x23, [sp, #0xb0]
100a56710:     	cbz	x19, 0x100a56734 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x704>
100a56714:     	ldr	x8, [x19]
100a56718:     	subs	x8, x8, #0x1
100a5671c:     	str	x8, [x19]
100a56720:     	b.ne	0x100a56734 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x704>
100a56724:     	ldr	x8, [x19, #0x8]
100a56728:     	ldr	x8, [x8, #0x30]
100a5672c:     	mov	x0, x19
100a56730:     	blr	x8
100a56734:     	ldr	x19, [sp, #0xa8]
100a56738:     	cbz	x22, 0x100a5675c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x72c>
100a5673c:     	ldr	x8, [x22]
100a56740:     	subs	x8, x8, #0x1
100a56744:     	str	x8, [x22]
100a56748:     	b.ne	0x100a5675c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x72c>
100a5674c:     	ldr	x8, [x22, #0x8]
100a56750:     	ldr	x8, [x8, #0x30]
100a56754:     	mov	x0, x22
100a56758:     	blr	x8
100a5675c:     	ldr	x0, [sp, #0x88]
100a56760:     	cbz	x0, 0x100a56780 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x750>
100a56764:     	ldr	x8, [x0]
100a56768:     	subs	x8, x8, #0x1
100a5676c:     	str	x8, [x0]
100a56770:     	b.ne	0x100a56780 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x750>
100a56774:     	ldr	x8, [x0, #0x8]
100a56778:     	ldr	x8, [x8, #0x30]
100a5677c:     	blr	x8
100a56780:     	ldr	x0, [sp, #0x90]
100a56784:     	cbz	x0, 0x100a567a4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x774>
100a56788:     	ldr	x8, [x0]
100a5678c:     	subs	x8, x8, #0x1
100a56790:     	str	x8, [x0]
100a56794:     	b.ne	0x100a567a4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x774>
100a56798:     	ldr	x8, [x0, #0x8]
100a5679c:     	ldr	x8, [x8, #0x30]
100a567a0:     	blr	x8
100a567a4:     	ldr	q0, [sp, #0xc0]
100a567a8:     	stur	q0, [x29, #-0x100]
100a567ac:     	ldr	x8, [sp, #0xd0]
100a567b0:     	stur	x8, [x29, #-0xf0]
100a567b4:     	ldr	x0, [sp, #0xb8]
100a567b8:     	ldr	x8, [x0]
100a567bc:     	subs	x8, x8, #0x1
100a567c0:     	str	x8, [x0]
100a567c4:     	b.eq	0x100a568ac <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x87c>
100a567c8:     	ldr	x8, [x26]
100a567cc:     	subs	x8, x8, #0x1
100a567d0:     	str	x8, [x26]
100a567d4:     	b.eq	0x100a568c8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x898>
100a567d8:     	ldr	x8, [x19]
100a567dc:     	subs	x8, x8, #0x1
100a567e0:     	str	x8, [x19]
100a567e4:     	b.eq	0x100a568e8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x8b8>
100a567e8:     	ldur	x8, [x29, #-0xf0]
100a567ec:     	ldp	x0, x20, [x23, #0x60]
100a567f0:     	ldr	x19, [x23, #0x70]
100a567f4:     	ldur	q0, [x29, #-0x100]
100a567f8:     	str	q0, [x23, #0x60]
100a567fc:     	str	x8, [x23, #0x70]
100a56800:     	cbz	x0, 0x100a56820 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x7f0>
100a56804:     	ldr	x8, [x0]
100a56808:     	subs	x8, x8, #0x1
100a5680c:     	str	x8, [x0]
100a56810:     	b.ne	0x100a56820 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x7f0>
100a56814:     	ldr	x8, [x0, #0x8]
100a56818:     	ldr	x8, [x8, #0x30]
100a5681c:     	blr	x8
100a56820:     	cbz	x20, 0x100a56844 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x814>
100a56824:     	ldr	x8, [x20]
100a56828:     	subs	x8, x8, #0x1
100a5682c:     	str	x8, [x20]
100a56830:     	b.ne	0x100a56844 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x814>
100a56834:     	ldr	x8, [x20, #0x8]
100a56838:     	ldr	x8, [x8, #0x30]
100a5683c:     	mov	x0, x20
100a56840:     	blr	x8
100a56844:     	mov	x0, #0x0                ; =0
100a56848:     	cbz	x19, 0x100a56874 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x844>
100a5684c:     	ldr	x8, [x19]
100a56850:     	subs	x8, x8, #0x1
100a56854:     	str	x8, [x19]
100a56858:     	b.ne	0x100a56874 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x844>
100a5685c:     	ldr	x8, [x19, #0x8]
100a56860:     	ldr	x8, [x8, #0x30]
100a56864:     	mov	x20, x0
100a56868:     	mov	x0, x19
100a5686c:     	blr	x8
100a56870:     	mov	x0, x20
100a56874:     	ldur	x8, [x29, #-0x60]
100a56878:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5687c:     	ldr	x9, [x9, #0x10]
100a56880:     	ldr	x9, [x9]
100a56884:     	cmp	x9, x8
100a56888:     	b.ne	0x100a57dc4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1d94>
100a5688c:     	add	sp, sp, #0x230
100a56890:     	ldp	x29, x30, [sp, #0x50]
100a56894:     	ldp	x20, x19, [sp, #0x40]
100a56898:     	ldp	x22, x21, [sp, #0x30]
100a5689c:     	ldp	x24, x23, [sp, #0x20]
100a568a0:     	ldp	x26, x25, [sp, #0x10]
100a568a4:     	ldp	x28, x27, [sp], #0x60
100a568a8:     	ret
100a568ac:     	ldr	x8, [x0, #0x8]
100a568b0:     	ldr	x8, [x8, #0x30]
100a568b4:     	blr	x8
100a568b8:     	ldr	x8, [x26]
100a568bc:     	subs	x8, x8, #0x1
100a568c0:     	str	x8, [x26]
100a568c4:     	b.ne	0x100a567d8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x7a8>
100a568c8:     	ldr	x8, [x26, #0x8]
100a568cc:     	ldr	x8, [x8, #0x30]
100a568d0:     	mov	x0, x26
100a568d4:     	blr	x8
100a568d8:     	ldr	x8, [x19]
100a568dc:     	subs	x8, x8, #0x1
100a568e0:     	str	x8, [x19]
100a568e4:     	b.ne	0x100a567e8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x7b8>
100a568e8:     	ldr	x8, [x19, #0x8]
100a568ec:     	ldr	x8, [x8, #0x30]
100a568f0:     	mov	x0, x19
100a568f4:     	blr	x8
100a568f8:     	b	0x100a567e8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x7b8>
100a568fc:     	ldr	x8, [x0, #0x8]
100a56900:     	ldr	x8, [x8, #0x30]
100a56904:     	blr	x8
100a56908:     	ldr	x8, [x21]
100a5690c:     	subs	x8, x8, #0x1
100a56910:     	str	x8, [x21]
100a56914:     	b.ne	0x100a56660 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x630>
100a56918:     	b	0x100a56650 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x620>
100a5691c:     	mov	x20, x28
100a56920:     	b	0x100a569f4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x9c4>
100a56924:     	ldr	x9, [x8, #0x70]
100a56928:     	cbz	x9, 0x100a56940 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x910>
100a5692c:     	ldr	x9, [x9]
100a56930:     	cbz	x9, 0x100a56940 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x910>
100a56934:     	mov	x0, x20
100a56938:     	blr	x9
100a5693c:     	b	0x100a56958 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x928>
100a56940:     	ldr	x8, [x8, #0x68]
100a56944:     	cbz	x8, 0x100a569f4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x9c4>
100a56948:     	ldr	x8, [x8]
100a5694c:     	cbz	x8, 0x100a569f4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x9c4>
100a56950:     	mov	x0, x20
100a56954:     	blr	x8
100a56958:     	cmp	x0, #0x0
100a5695c:     	b.gt	0x100a569f4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x9c4>
100a56960:     	cbz	x0, 0x100a569bc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x98c>
100a56964:     	ldr	q0, [x22, #0x60]
100a56968:     	stur	q0, [x29, #-0x100]
100a5696c:     	ldr	x8, [x22, #0x70]
100a56970:     	stur	x8, [x29, #-0xf0]
100a56974:     	stp	xzr, xzr, [x22, #0x68]
100a56978:     	str	xzr, [x22, #0x60]
100a5697c:     	ldr	x8, [x20]
100a56980:     	subs	x8, x8, #0x1
100a56984:     	str	x8, [x20]
100a56988:     	b.ne	0x100a5699c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x96c>
100a5698c:     	ldr	x8, [x20, #0x8]
100a56990:     	ldr	x8, [x8, #0x30]
100a56994:     	mov	x0, x20
100a56998:     	blr	x8
100a5699c:     	mov	x21, #0x0               ; =0
100a569a0:     	mov	x23, #0x0               ; =0
100a569a4:     	mov	x12, #0x0               ; =0
100a569a8:     	mov	x11, #0x0               ; =0
100a569ac:     	mov	x10, #0x0               ; =0
100a569b0:     	mov	x28, #0x0               ; =0
100a569b4:     	mov	x27, #0x0               ; =0
100a569b8:     	b	0x100a56b20 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xaf0>
100a569bc:     	ldr	x8, [x20]
100a569c0:     	subs	x8, x8, #0x1
100a569c4:     	str	x8, [x20]
100a569c8:     	b.ne	0x100a569dc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x9ac>
100a569cc:     	ldr	x8, [x20, #0x8]
100a569d0:     	ldr	x8, [x8, #0x30]
100a569d4:     	mov	x0, x20
100a569d8:     	blr	x8
100a569dc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a569e0:     	add	x8, x8, #0xf78
100a569e4:     	ldr	x20, [x8, #0x48]
100a569e8:     	ldr	x8, [x20]
100a569ec:     	add	x8, x8, #0x1
100a569f0:     	str	x8, [x20]
100a569f4:     	mov	x0, x20
100a569f8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a569fc:     	mov	x21, x0
100a56a00:     	ldr	x8, [x20]
100a56a04:     	subs	x8, x8, #0x1
100a56a08:     	str	x8, [x20]
100a56a0c:     	b.ne	0x100a56a20 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x9f0>
100a56a10:     	ldr	x8, [x20, #0x8]
100a56a14:     	ldr	x8, [x8, #0x30]
100a56a18:     	mov	x0, x20
100a56a1c:     	blr	x8
100a56a20:     	cbz	x21, 0x100a56af0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xac0>
100a56a24:     	ldr	x2, [x24, #0xf40]
100a56a28:     	mov	x0, x22
100a56a2c:     	mov	x1, x21
100a56a30:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a56a34:     	mov	x20, x0
100a56a38:     	ldr	x8, [x21]
100a56a3c:     	subs	x8, x8, #0x1
100a56a40:     	str	x8, [x21]
100a56a44:     	b.ne	0x100a56a58 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xa28>
100a56a48:     	ldr	x8, [x21, #0x8]
100a56a4c:     	ldr	x8, [x8, #0x30]
100a56a50:     	mov	x0, x21
100a56a54:     	blr	x8
100a56a58:     	cbz	x20, 0x100a56aec <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xabc>
100a56a5c:     	mov	w8, #0x89               ; =137
100a56a60:     	str	w8, [x23, #0x28]
100a56a64:     	mov	x0, x22
100a56a68:     	mov	x1, x20
100a56a6c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a56a70:     	mov	x27, x0
100a56a74:     	ldr	x8, [x20]
100a56a78:     	subs	x8, x8, #0x1
100a56a7c:     	str	x8, [x20]
100a56a80:     	b.ne	0x100a56a94 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xa64>
100a56a84:     	ldr	x8, [x20, #0x8]
100a56a88:     	ldr	x8, [x8, #0x30]
100a56a8c:     	mov	x0, x20
100a56a90:     	blr	x8
100a56a94:     	cbz	x27, 0x100a56b2c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xafc>
100a56a98:     	cmp	x26, x28
100a56a9c:     	ldr	x24, [sp, #0x98]
100a56aa0:     	b.eq	0x100a56b84 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xb54>
100a56aa4:     	mov	x9, x26
100a56aa8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a56aac:     	ldr	x8, [x8, #0x380]
100a56ab0:     	cmp	x26, x8
100a56ab4:     	b.eq	0x100a56e1c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xdec>
100a56ab8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a56abc:     	ldr	x8, [x8, #0x388]
100a56ac0:     	cmp	x9, x8
100a56ac4:     	b.eq	0x100a56e1c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xdec>
100a56ac8:     	ldr	x8, [x9, #0x8]
100a56acc:     	ldr	x9, [x8, #0x60]
100a56ad0:     	cbz	x9, 0x100a56b48 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xb18>
100a56ad4:     	ldr	x9, [x9, #0x48]
100a56ad8:     	cbz	x9, 0x100a56b48 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xb18>
100a56adc:     	mov	x0, x26
100a56ae0:     	blr	x9
100a56ae4:     	sxtw	x0, w0
100a56ae8:     	b	0x100a56b7c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xb4c>
100a56aec:     	mov	x21, #0x0               ; =0
100a56af0:     	mov	x23, #0x0               ; =0
100a56af4:     	mov	x12, #0x0               ; =0
100a56af8:     	mov	x11, #0x0               ; =0
100a56afc:     	mov	x10, #0x0               ; =0
100a56b00:     	mov	x28, #0x0               ; =0
100a56b04:     	mov	x27, #0x0               ; =0
100a56b08:     	ldr	q0, [x22, #0x60]
100a56b0c:     	stur	q0, [x29, #-0x100]
100a56b10:     	ldr	x8, [x22, #0x70]
100a56b14:     	stur	x8, [x29, #-0xf0]
100a56b18:     	stp	xzr, xzr, [x22, #0x68]
100a56b1c:     	str	xzr, [x22, #0x60]
100a56b20:     	mov	w1, #0x89               ; =137
100a56b24:     	mov	x9, x26
100a56b28:     	b	0x100a564c0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x490>
100a56b2c:     	mov	x21, #0x0               ; =0
100a56b30:     	mov	x23, #0x0               ; =0
100a56b34:     	mov	x12, #0x0               ; =0
100a56b38:     	mov	x11, #0x0               ; =0
100a56b3c:     	mov	x10, #0x0               ; =0
100a56b40:     	mov	x28, #0x0               ; =0
100a56b44:     	b	0x100a56b08 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xad8>
100a56b48:     	ldr	x9, [x8, #0x70]
100a56b4c:     	cbz	x9, 0x100a56b64 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xb34>
100a56b50:     	ldr	x9, [x9]
100a56b54:     	cbz	x9, 0x100a56b64 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xb34>
100a56b58:     	mov	x0, x26
100a56b5c:     	blr	x9
100a56b60:     	b	0x100a56b7c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xb4c>
100a56b64:     	ldr	x8, [x8, #0x68]
100a56b68:     	cbz	x8, 0x100a56b84 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xb54>
100a56b6c:     	ldr	x8, [x8]
100a56b70:     	cbz	x8, 0x100a56b84 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xb54>
100a56b74:     	mov	x0, x26
100a56b78:     	blr	x8
100a56b7c:     	cmp	x0, #0x0
100a56b80:     	b.le	0x100a56bec <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xbbc>
100a56b84:     	cmp	x27, x28
100a56b88:     	b.eq	0x100a56c4c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xc1c>
100a56b8c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a56b90:     	ldr	x8, [x8, #0x380]
100a56b94:     	cmp	x27, x8
100a56b98:     	b.eq	0x100a56e1c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xdec>
100a56b9c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a56ba0:     	ldr	x8, [x8, #0x388]
100a56ba4:     	cmp	x27, x8
100a56ba8:     	b.eq	0x100a56e1c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xdec>
100a56bac:     	ldr	x8, [x27, #0x8]
100a56bb0:     	ldr	x9, [x8, #0x60]
100a56bb4:     	cbz	x9, 0x100a56bd0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xba0>
100a56bb8:     	ldr	x9, [x9, #0x48]
100a56bbc:     	cbz	x9, 0x100a56bd0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xba0>
100a56bc0:     	mov	x0, x27
100a56bc4:     	blr	x9
100a56bc8:     	sxtw	x0, w0
100a56bcc:     	b	0x100a56c44 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xc14>
100a56bd0:     	ldr	x9, [x8, #0x70]
100a56bd4:     	cbz	x9, 0x100a56c2c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xbfc>
100a56bd8:     	ldr	x9, [x9]
100a56bdc:     	cbz	x9, 0x100a56c2c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xbfc>
100a56be0:     	mov	x0, x27
100a56be4:     	blr	x9
100a56be8:     	b	0x100a56c44 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xc14>
100a56bec:     	cbz	x0, 0x100a56e1c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xdec>
100a56bf0:     	mov	x9, x26
100a56bf4:     	mov	x21, #0x0               ; =0
100a56bf8:     	mov	x23, #0x0               ; =0
100a56bfc:     	mov	x12, #0x0               ; =0
100a56c00:     	mov	x11, #0x0               ; =0
100a56c04:     	mov	x10, #0x0               ; =0
100a56c08:     	mov	x28, #0x0               ; =0
100a56c0c:     	ldr	q0, [x22, #0x60]
100a56c10:     	stur	q0, [x29, #-0x100]
100a56c14:     	ldr	x8, [x22, #0x70]
100a56c18:     	stur	x8, [x29, #-0xf0]
100a56c1c:     	stp	xzr, xzr, [x22, #0x68]
100a56c20:     	str	xzr, [x22, #0x60]
100a56c24:     	mov	w1, #0x8b               ; =139
100a56c28:     	b	0x100a564c0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x490>
100a56c2c:     	ldr	x8, [x8, #0x68]
100a56c30:     	cbz	x8, 0x100a56c4c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xc1c>
100a56c34:     	ldr	x8, [x8]
100a56c38:     	cbz	x8, 0x100a56c4c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xc1c>
100a56c3c:     	mov	x0, x27
100a56c40:     	blr	x8
100a56c44:     	cmp	x0, #0x0
100a56c48:     	b.le	0x100a56d14 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xce4>
100a56c4c:     	bl	0x100a58e08 <_module_var_accessor_backend$services$desktop_bridge_route_service$outbound_http_transport>
100a56c50:     	cbz	x0, 0x100a577d0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x17a0>
100a56c54:     	mov	x1, x0
100a56c58:     	mov	w8, #0x8d               ; =141
100a56c5c:     	str	w8, [x23, #0x28]
100a56c60:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a56c64:     	ldr	x2, [x8]
100a56c68:     	mov	x0, x22
100a56c6c:     	mov	x3, x26
100a56c70:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a56c74:     	cbz	x0, 0x100a56cd0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xca0>
100a56c78:     	cmp	x0, x28
100a56c7c:     	mov	x9, x26
100a56c80:     	b.eq	0x100a56d08 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xcd8>
100a56c84:     	mov	w20, #0x0               ; =0
100a56c88:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a56c8c:     	ldr	x8, [x8, #0x380]
100a56c90:     	cmp	x0, x8
100a56c94:     	b.eq	0x100a56d70 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xd40>
100a56c98:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a56c9c:     	ldr	x8, [x8, #0x388]
100a56ca0:     	cmp	x0, x8
100a56ca4:     	ldr	x24, [sp, #0x98]
100a56ca8:     	b.eq	0x100a56db8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xd88>
100a56cac:     	ldr	x8, [x0, #0x8]
100a56cb0:     	ldr	x9, [x8, #0x60]
100a56cb4:     	cbz	x9, 0x100a56d54 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xd24>
100a56cb8:     	ldr	x9, [x9, #0x48]
100a56cbc:     	cbz	x9, 0x100a56d54 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xd24>
100a56cc0:     	mov	x21, x0
100a56cc4:     	blr	x9
100a56cc8:     	sxtw	x0, w0
100a56ccc:     	b	0x100a56d90 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xd60>
100a56cd0:     	mov	x21, #0x0               ; =0
100a56cd4:     	mov	x23, #0x0               ; =0
100a56cd8:     	mov	x12, #0x0               ; =0
100a56cdc:     	mov	x11, #0x0               ; =0
100a56ce0:     	mov	x10, #0x0               ; =0
100a56ce4:     	mov	x28, #0x0               ; =0
100a56ce8:     	ldr	q0, [x22, #0x60]
100a56cec:     	stur	q0, [x29, #-0x100]
100a56cf0:     	ldr	x8, [x22, #0x70]
100a56cf4:     	stur	x8, [x29, #-0xf0]
100a56cf8:     	stp	xzr, xzr, [x22, #0x68]
100a56cfc:     	str	xzr, [x22, #0x60]
100a56d00:     	mov	w1, #0x8d               ; =141
100a56d04:     	b	0x100a56b24 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xaf4>
100a56d08:     	mov	w20, #0x1               ; =1
100a56d0c:     	ldr	x24, [sp, #0x98]
100a56d10:     	b	0x100a56db8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xd88>
100a56d14:     	cbz	x0, 0x100a56e1c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xdec>
100a56d18:     	mov	x9, x26
100a56d1c:     	mov	x21, #0x0               ; =0
100a56d20:     	mov	x23, #0x0               ; =0
100a56d24:     	mov	x12, #0x0               ; =0
100a56d28:     	mov	x11, #0x0               ; =0
100a56d2c:     	mov	x10, #0x0               ; =0
100a56d30:     	mov	x28, #0x0               ; =0
100a56d34:     	ldr	q0, [x22, #0x60]
100a56d38:     	stur	q0, [x29, #-0x100]
100a56d3c:     	ldr	x8, [x22, #0x70]
100a56d40:     	stur	x8, [x29, #-0xf0]
100a56d44:     	stp	xzr, xzr, [x22, #0x68]
100a56d48:     	str	xzr, [x22, #0x60]
100a56d4c:     	mov	w1, #0x8c               ; =140
100a56d50:     	b	0x100a564c0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x490>
100a56d54:     	ldr	x9, [x8, #0x70]
100a56d58:     	cbz	x9, 0x100a56d78 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xd48>
100a56d5c:     	ldr	x9, [x9]
100a56d60:     	cbz	x9, 0x100a56d78 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xd48>
100a56d64:     	mov	x21, x0
100a56d68:     	blr	x9
100a56d6c:     	b	0x100a56d90 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xd60>
100a56d70:     	ldr	x24, [sp, #0x98]
100a56d74:     	b	0x100a56db8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xd88>
100a56d78:     	ldr	x8, [x8, #0x68]
100a56d7c:     	cbz	x8, 0x100a56db0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xd80>
100a56d80:     	ldr	x8, [x8]
100a56d84:     	cbz	x8, 0x100a56db0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xd80>
100a56d88:     	mov	x21, x0
100a56d8c:     	blr	x8
100a56d90:     	cmp	x0, #0x0
100a56d94:     	mov	x9, x26
100a56d98:     	b.le	0x100a56da4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xd74>
100a56d9c:     	mov	w20, #0x1               ; =1
100a56da0:     	b	0x100a56da8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xd78>
100a56da4:     	csetm	w20, ne
100a56da8:     	mov	x0, x21
100a56dac:     	b	0x100a56db8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xd88>
100a56db0:     	mov	w20, #0x1               ; =1
100a56db4:     	mov	x9, x26
100a56db8:     	ldr	x8, [x0]
100a56dbc:     	subs	x8, x8, #0x1
100a56dc0:     	str	x8, [x0]
100a56dc4:     	b.ne	0x100a56dd8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xda8>
100a56dc8:     	ldr	x8, [x0, #0x8]
100a56dcc:     	ldr	x8, [x8, #0x30]
100a56dd0:     	blr	x8
100a56dd4:     	mov	x9, x26
100a56dd8:     	cbz	w20, 0x100a56e1c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xdec>
100a56ddc:     	cmn	w20, #0x1
100a56de0:     	b.ne	0x100a570c8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1098>
100a56de4:     	mov	x21, #0x0               ; =0
100a56de8:     	mov	x23, #0x0               ; =0
100a56dec:     	mov	x12, #0x0               ; =0
100a56df0:     	mov	x11, #0x0               ; =0
100a56df4:     	mov	x10, #0x0               ; =0
100a56df8:     	mov	x28, #0x0               ; =0
100a56dfc:     	ldr	q0, [x22, #0x60]
100a56e00:     	stur	q0, [x29, #-0x100]
100a56e04:     	ldr	x8, [x22, #0x70]
100a56e08:     	stur	x8, [x29, #-0xf0]
100a56e0c:     	stp	xzr, xzr, [x22, #0x68]
100a56e10:     	str	xzr, [x22, #0x60]
100a56e14:     	mov	w1, #0x8d               ; =141
100a56e18:     	b	0x100a564c0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x490>
100a56e1c:     	mov	w8, #0x8f               ; =143
100a56e20:     	str	w8, [x23, #0x28]
100a56e24:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a56e28:     	add	x8, x8, #0xf30
100a56e2c:     	ldr	x2, [x8]
100a56e30:     	ldr	x8, [x8, #0xd8]
100a56e34:     	add	x3, x8, #0x18
100a56e38:     	mov	x0, x22
100a56e3c:     	mov	x1, x25
100a56e40:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a56e44:     	cbz	x0, 0x100a56ee8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xeb8>
100a56e48:     	mov	x28, x24
100a56e4c:     	stp	xzr, xzr, [sp, #0x88]
100a56e50:     	mov	x25, #0x0               ; =0
100a56e54:     	mov	x24, #0x0               ; =0
100a56e58:     	mov	x20, #0x0               ; =0
100a56e5c:     	mov	x23, #0x0               ; =0
100a56e60:     	ldr	x8, [x22, #0x38]
100a56e64:     	ldr	x9, [x8, #0x8]
100a56e68:     	ldp	x21, x9, [x9, #0x28]
100a56e6c:     	str	x9, [x8, #0x8]
100a56e70:     	mov	w8, #-0x1               ; =-1
100a56e74:     	str	w8, [x21, #0x40]
100a56e78:     	ldr	x8, [x21, #0x10]
100a56e7c:     	mov	x22, x0
100a56e80:     	cbz	x8, 0x100a56eac <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xe7c>
100a56e84:     	str	xzr, [x21, #0x10]
100a56e88:     	ldr	x9, [x8]
100a56e8c:     	subs	x9, x9, #0x1
100a56e90:     	str	x9, [x8]
100a56e94:     	b.ne	0x100a56eac <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xe7c>
100a56e98:     	ldr	x9, [x8, #0x8]
100a56e9c:     	ldr	x9, [x9, #0x30]
100a56ea0:     	mov	x0, x8
100a56ea4:     	blr	x9
100a56ea8:     	mov	x0, x22
100a56eac:     	ldr	x8, [x21]
100a56eb0:     	subs	x8, x8, #0x1
100a56eb4:     	str	x8, [x21]
100a56eb8:     	b.eq	0x100a56f20 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xef0>
100a56ebc:     	str	xzr, [x21, #0x88]
100a56ec0:     	ldr	x8, [x26]
100a56ec4:     	subs	x8, x8, #0x1
100a56ec8:     	str	x8, [x26]
100a56ecc:     	b.eq	0x100a56f48 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xf18>
100a56ed0:     	ldr	x8, [x27]
100a56ed4:     	subs	x8, x8, #0x1
100a56ed8:     	str	x8, [x27]
100a56edc:     	b.eq	0x100a56f6c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xf3c>
100a56ee0:     	cbnz	x23, 0x100a56f84 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xf54>
100a56ee4:     	b	0x100a56fa8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xf78>
100a56ee8:     	mov	x21, #0x0               ; =0
100a56eec:     	mov	x23, #0x0               ; =0
100a56ef0:     	mov	x12, #0x0               ; =0
100a56ef4:     	mov	x11, #0x0               ; =0
100a56ef8:     	mov	x10, #0x0               ; =0
100a56efc:     	mov	x28, #0x0               ; =0
100a56f00:     	ldr	q0, [x22, #0x60]
100a56f04:     	stur	q0, [x29, #-0x100]
100a56f08:     	ldr	x8, [x22, #0x70]
100a56f0c:     	stur	x8, [x29, #-0xf0]
100a56f10:     	stp	xzr, xzr, [x22, #0x68]
100a56f14:     	str	xzr, [x22, #0x60]
100a56f18:     	mov	w1, #0x8f               ; =143
100a56f1c:     	b	0x100a56b24 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xaf4>
100a56f20:     	ldr	x8, [x21, #0x8]
100a56f24:     	ldr	x8, [x8, #0x30]
100a56f28:     	mov	x0, x21
100a56f2c:     	blr	x8
100a56f30:     	mov	x0, x22
100a56f34:     	str	xzr, [x21, #0x88]
100a56f38:     	ldr	x8, [x26]
100a56f3c:     	subs	x8, x8, #0x1
100a56f40:     	str	x8, [x26]
100a56f44:     	b.ne	0x100a56ed0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xea0>
100a56f48:     	ldr	x8, [x26, #0x8]
100a56f4c:     	ldr	x8, [x8, #0x30]
100a56f50:     	mov	x0, x26
100a56f54:     	blr	x8
100a56f58:     	mov	x0, x22
100a56f5c:     	ldr	x8, [x27]
100a56f60:     	subs	x8, x8, #0x1
100a56f64:     	str	x8, [x27]
100a56f68:     	b.ne	0x100a56ee0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xeb0>
100a56f6c:     	ldr	x8, [x27, #0x8]
100a56f70:     	ldr	x8, [x8, #0x30]
100a56f74:     	mov	x0, x27
100a56f78:     	blr	x8
100a56f7c:     	mov	x0, x22
100a56f80:     	cbz	x23, 0x100a56fa8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xf78>
100a56f84:     	ldr	x8, [x23]
100a56f88:     	subs	x8, x8, #0x1
100a56f8c:     	str	x8, [x23]
100a56f90:     	b.ne	0x100a56fa8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xf78>
100a56f94:     	ldr	x8, [x23, #0x8]
100a56f98:     	ldr	x8, [x8, #0x30]
100a56f9c:     	mov	x0, x23
100a56fa0:     	blr	x8
100a56fa4:     	mov	x0, x22
100a56fa8:     	cbz	x20, 0x100a56fd0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xfa0>
100a56fac:     	ldr	x8, [x20]
100a56fb0:     	subs	x8, x8, #0x1
100a56fb4:     	str	x8, [x20]
100a56fb8:     	b.ne	0x100a56fd0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xfa0>
100a56fbc:     	ldr	x8, [x20, #0x8]
100a56fc0:     	ldr	x8, [x8, #0x30]
100a56fc4:     	mov	x0, x20
100a56fc8:     	blr	x8
100a56fcc:     	mov	x0, x22
100a56fd0:     	cbz	x24, 0x100a56ff8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xfc8>
100a56fd4:     	ldr	x8, [x24]
100a56fd8:     	subs	x8, x8, #0x1
100a56fdc:     	str	x8, [x24]
100a56fe0:     	b.ne	0x100a56ff8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xfc8>
100a56fe4:     	ldr	x8, [x24, #0x8]
100a56fe8:     	ldr	x8, [x8, #0x30]
100a56fec:     	mov	x0, x24
100a56ff0:     	blr	x8
100a56ff4:     	mov	x0, x22
100a56ff8:     	ldp	x9, x20, [sp, #0x88]
100a56ffc:     	cbz	x9, 0x100a57024 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xff4>
100a57000:     	ldr	x8, [x9]
100a57004:     	subs	x8, x8, #0x1
100a57008:     	str	x8, [x9]
100a5700c:     	b.ne	0x100a57024 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xff4>
100a57010:     	ldr	x8, [x9, #0x8]
100a57014:     	ldr	x8, [x8, #0x30]
100a57018:     	mov	x0, x9
100a5701c:     	blr	x8
100a57020:     	mov	x0, x22
100a57024:     	mov	x21, x28
100a57028:     	cbz	x25, 0x100a57050 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1020>
100a5702c:     	ldr	x8, [x25]
100a57030:     	subs	x8, x8, #0x1
100a57034:     	str	x8, [x25]
100a57038:     	b.ne	0x100a57050 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1020>
100a5703c:     	ldr	x8, [x25, #0x8]
100a57040:     	ldr	x8, [x8, #0x30]
100a57044:     	mov	x0, x25
100a57048:     	blr	x8
100a5704c:     	mov	x0, x22
100a57050:     	cbz	x20, 0x100a57078 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1048>
100a57054:     	ldr	x8, [x20]
100a57058:     	subs	x8, x8, #0x1
100a5705c:     	str	x8, [x20]
100a57060:     	b.ne	0x100a57078 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1048>
100a57064:     	ldr	x8, [x20, #0x8]
100a57068:     	ldr	x8, [x8, #0x30]
100a5706c:     	mov	x0, x20
100a57070:     	blr	x8
100a57074:     	mov	x0, x22
100a57078:     	ldr	x9, [sp, #0xb8]
100a5707c:     	ldr	x8, [x9]
100a57080:     	subs	x8, x8, #0x1
100a57084:     	str	x8, [x9]
100a57088:     	b.ne	0x100a570a0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1070>
100a5708c:     	ldr	x8, [x9, #0x8]
100a57090:     	ldr	x8, [x8, #0x30]
100a57094:     	mov	x0, x9
100a57098:     	blr	x8
100a5709c:     	mov	x0, x22
100a570a0:     	ldr	x8, [x21]
100a570a4:     	subs	x8, x8, #0x1
100a570a8:     	str	x8, [x21]
100a570ac:     	b.ne	0x100a5684c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x81c>
100a570b0:     	ldr	x8, [x21, #0x8]
100a570b4:     	ldr	x8, [x8, #0x30]
100a570b8:     	mov	x0, x21
100a570bc:     	blr	x8
100a570c0:     	mov	x0, x22
100a570c4:     	b	0x100a5684c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x81c>
100a570c8:     	mov	w8, #0x91               ; =145
100a570cc:     	str	w8, [x23, #0x28]
100a570d0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a570d4:     	ldr	x2, [x8, #0xe50]
100a570d8:     	mov	x0, x22
100a570dc:     	mov	x1, x25
100a570e0:     	mov	x3, x24
100a570e4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a570e8:     	mov	x28, x0
100a570ec:     	cbz	x0, 0x100a57244 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1214>
100a570f0:     	adrp	x24, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a570f4:     	add	x24, x24, #0xf78
100a570f8:     	ldr	x2, [x24, #0x48]
100a570fc:     	mov	x0, x22
100a57100:     	mov	x1, x26
100a57104:     	bl	0x10241882c <_BUILTIN_FORMAT>
100a57108:     	mov	x21, x0
100a5710c:     	cbz	x0, 0x100a57278 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1248>
100a57110:     	mov	x0, x22
100a57114:     	mov	w1, #0x2                ; =2
100a57118:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a5711c:     	mov	x20, x0
100a57120:     	str	x21, [x0, #0x18]
100a57124:     	ldr	x2, [x24, #0x48]
100a57128:     	mov	x0, x22
100a5712c:     	mov	x1, x19
100a57130:     	bl	0x10241882c <_BUILTIN_FORMAT>
100a57134:     	cbz	x0, 0x100a572a8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1278>
100a57138:     	str	x0, [x20, #0x20]
100a5713c:     	ldr	x0, [x24, #0x48]
100a57140:     	mov	x1, x20
100a57144:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100a57148:     	str	x0, [sp, #0x80]
100a5714c:     	ldr	x8, [x20]
100a57150:     	subs	x8, x8, #0x1
100a57154:     	str	x8, [x20]
100a57158:     	b.ne	0x100a5716c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x113c>
100a5715c:     	ldr	x8, [x20, #0x8]
100a57160:     	ldr	x8, [x8, #0x30]
100a57164:     	mov	x0, x20
100a57168:     	blr	x8
100a5716c:     	bl	0x100a54ae4 <_module_var_accessor_backend$services$desktop_bridge_route_service$urllib>
100a57170:     	cbz	x0, 0x100a58770 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2740>
100a57174:     	mov	x1, x0
100a57178:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5717c:     	ldr	x2, [x8, #0x10]
100a57180:     	mov	x0, x22
100a57184:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a57188:     	mov	x21, x0
100a5718c:     	cbz	x0, 0x100a572fc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x12cc>
100a57190:     	mov	x23, x24
100a57194:     	stp	x27, x28, [sp, #0x70]
100a57198:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5719c:     	ldr	x2, [x8, #0x18]
100a571a0:     	mov	x0, x22
100a571a4:     	mov	x1, x21
100a571a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a571ac:     	mov	x20, x0
100a571b0:     	ldr	x8, [x21]
100a571b4:     	subs	x8, x8, #0x1
100a571b8:     	str	x8, [x21]
100a571bc:     	b.ne	0x100a571d0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x11a0>
100a571c0:     	ldr	x8, [x21, #0x8]
100a571c4:     	ldr	x8, [x8, #0x30]
100a571c8:     	mov	x0, x21
100a571cc:     	blr	x8
100a571d0:     	cbz	x20, 0x100a576dc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x16ac>
100a571d4:     	ldr	x28, [sp, #0x78]
100a571d8:     	mov	x0, x28
100a571dc:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a571e0:     	cmp	w0, #0x1
100a571e4:     	b.eq	0x100a57338 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1308>
100a571e8:     	cmn	w0, #0x1
100a571ec:     	b.ne	0x100a57330 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1300>
100a571f0:     	ldr	x9, [sp, #0xb0]
100a571f4:     	ldr	q0, [x9, #0x60]
100a571f8:     	stur	q0, [x29, #-0x100]
100a571fc:     	ldr	x8, [x9, #0x70]
100a57200:     	stur	x8, [x29, #-0xf0]
100a57204:     	stp	xzr, xzr, [x9, #0x68]
100a57208:     	str	xzr, [x9, #0x60]
100a5720c:     	ldr	x8, [x20]
100a57210:     	subs	x8, x8, #0x1
100a57214:     	str	x8, [x20]
100a57218:     	b.ne	0x100a5722c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x11fc>
100a5721c:     	ldr	x8, [x20, #0x8]
100a57220:     	ldr	x8, [x8, #0x30]
100a57224:     	mov	x0, x20
100a57228:     	blr	x8
100a5722c:     	mov	x21, #0x0               ; =0
100a57230:     	mov	x23, #0x0               ; =0
100a57234:     	mov	x12, #0x0               ; =0
100a57238:     	mov	x11, #0x0               ; =0
100a5723c:     	mov	w1, #0x95               ; =149
100a57240:     	b	0x100a5770c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x16dc>
100a57244:     	mov	x21, #0x0               ; =0
100a57248:     	mov	x23, #0x0               ; =0
100a5724c:     	mov	x12, #0x0               ; =0
100a57250:     	mov	x11, #0x0               ; =0
100a57254:     	mov	x10, #0x0               ; =0
100a57258:     	ldr	q0, [x22, #0x60]
100a5725c:     	stur	q0, [x29, #-0x100]
100a57260:     	ldr	x8, [x22, #0x70]
100a57264:     	stur	x8, [x29, #-0xf0]
100a57268:     	stp	xzr, xzr, [x22, #0x68]
100a5726c:     	str	xzr, [x22, #0x60]
100a57270:     	mov	w1, #0x91               ; =145
100a57274:     	b	0x100a56b24 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xaf4>
100a57278:     	mov	x23, #0x0               ; =0
100a5727c:     	mov	x12, #0x0               ; =0
100a57280:     	mov	x11, #0x0               ; =0
100a57284:     	mov	x10, #0x0               ; =0
100a57288:     	ldr	q0, [x22, #0x60]
100a5728c:     	stur	q0, [x29, #-0x100]
100a57290:     	ldr	x8, [x22, #0x70]
100a57294:     	stur	x8, [x29, #-0xf0]
100a57298:     	stp	xzr, xzr, [x22, #0x68]
100a5729c:     	str	xzr, [x22, #0x60]
100a572a0:     	mov	w1, #0x92               ; =146
100a572a4:     	b	0x100a56b24 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xaf4>
100a572a8:     	ldr	q0, [x22, #0x60]
100a572ac:     	stur	q0, [x29, #-0x100]
100a572b0:     	ldr	x8, [x22, #0x70]
100a572b4:     	stur	x8, [x29, #-0xf0]
100a572b8:     	stp	xzr, xzr, [x22, #0x68]
100a572bc:     	str	xzr, [x22, #0x60]
100a572c0:     	ldr	x8, [x20]
100a572c4:     	subs	x8, x8, #0x1
100a572c8:     	str	x8, [x20]
100a572cc:     	b.ne	0x100a572e0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x12b0>
100a572d0:     	ldr	x8, [x20, #0x8]
100a572d4:     	ldr	x8, [x8, #0x30]
100a572d8:     	mov	x0, x20
100a572dc:     	blr	x8
100a572e0:     	mov	x21, #0x0               ; =0
100a572e4:     	mov	x23, #0x0               ; =0
100a572e8:     	mov	x12, #0x0               ; =0
100a572ec:     	mov	x11, #0x0               ; =0
100a572f0:     	mov	x10, #0x0               ; =0
100a572f4:     	mov	w1, #0x92               ; =146
100a572f8:     	b	0x100a56b24 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xaf4>
100a572fc:     	mov	x23, #0x0               ; =0
100a57300:     	mov	x12, #0x0               ; =0
100a57304:     	mov	x11, #0x0               ; =0
100a57308:     	ldr	q0, [x22, #0x60]
100a5730c:     	stur	q0, [x29, #-0x100]
100a57310:     	ldr	x8, [x22, #0x70]
100a57314:     	stur	x8, [x29, #-0xf0]
100a57318:     	stp	xzr, xzr, [x22, #0x68]
100a5731c:     	str	xzr, [x22, #0x60]
100a57320:     	mov	w1, #0x93               ; =147
100a57324:     	mov	x9, x26
100a57328:     	ldr	x10, [sp, #0x80]
100a5732c:     	b	0x100a564c0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x490>
100a57330:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a57334:     	ldr	x28, [x8, #0xf20]
100a57338:     	adrp	x27, 0x102610000 <__MergedGlobals.103+0x340>
100a5733c:     	add	x27, x27, #0x20
100a57340:     	ldp	x22, x24, [x27]
100a57344:     	ldr	x25, [x27, #0x10]
100a57348:     	mov	w0, #0x2                ; =2
100a5734c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a57350:     	mov	x21, x0
100a57354:     	mov	x1, x24
100a57358:     	mov	x2, x25
100a5735c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a57360:     	ldr	x1, [x27, #0x18]
100a57364:     	mov	x0, x21
100a57368:     	ldr	x2, [sp, #0x70]
100a5736c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a57370:     	mov	w8, #0x93               ; =147
100a57374:     	ldr	x9, [sp, #0xa0]
100a57378:     	str	w8, [x9, #0x28]
100a5737c:     	ldr	x8, [sp, #0x80]
100a57380:     	stur	x8, [x29, #-0xa0]
100a57384:     	stp	x28, x22, [x29, #-0x80]
100a57388:     	stur	x21, [x29, #-0x70]
100a5738c:     	ldr	x4, [x27, #0x20]
100a57390:     	sub	x2, x29, #0xa0
100a57394:     	sub	x3, x29, #0x80
100a57398:     	ldr	x0, [sp, #0xb0]
100a5739c:     	mov	x1, x20
100a573a0:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100a573a4:     	str	x0, [sp, #0x68]
100a573a8:     	ldr	x8, [x20]
100a573ac:     	subs	x8, x8, #0x1
100a573b0:     	str	x8, [x20]
100a573b4:     	b.eq	0x100a576a4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1674>
100a573b8:     	ldr	x8, [x21]
100a573bc:     	subs	x8, x8, #0x1
100a573c0:     	str	x8, [x21]
100a573c4:     	b.eq	0x100a576c4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1694>
100a573c8:     	ldr	x8, [sp, #0x68]
100a573cc:     	cbz	x8, 0x100a576dc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x16ac>
100a573d0:     	bl	0x100a58e08 <_module_var_accessor_backend$services$desktop_bridge_route_service$outbound_http_transport>
100a573d4:     	cbz	x0, 0x100a58c94 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2c64>
100a573d8:     	mov	x1, x0
100a573dc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a573e0:     	ldr	x2, [x8, #0x48]
100a573e4:     	ldr	x0, [sp, #0xb0]
100a573e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a573ec:     	cbz	x0, 0x100a57794 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1764>
100a573f0:     	mov	x20, x0
100a573f4:     	mov	w8, #0x9f               ; =159
100a573f8:     	ldr	x9, [sp, #0xa0]
100a573fc:     	str	w8, [x9, #0x28]
100a57400:     	ldr	x8, [sp, #0x78]
100a57404:     	stp	x19, x8, [x29, #-0x80]
100a57408:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5740c:     	ldr	x2, [x8, #0x50]
100a57410:     	sub	x3, x29, #0x80
100a57414:     	ldp	x0, x1, [sp, #0xb0]
100a57418:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a5741c:     	cbz	x0, 0x100a5771c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x16ec>
100a57420:     	mov	x24, x0
100a57424:     	mov	w8, #0x9d               ; =157
100a57428:     	ldr	x9, [sp, #0xa0]
100a5742c:     	str	w8, [x9, #0x28]
100a57430:     	ldr	x8, [sp, #0x68]
100a57434:     	stur	x8, [x29, #-0x80]
100a57438:     	stur	x0, [x29, #-0xa0]
100a5743c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a57440:     	ldr	x4, [x8, #0x58]
100a57444:     	sub	x2, x29, #0x80
100a57448:     	sub	x3, x29, #0xa0
100a5744c:     	ldr	x0, [sp, #0xb0]
100a57450:     	mov	x1, x20
100a57454:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100a57458:     	mov	x22, x0
100a5745c:     	ldr	x8, [x20]
100a57460:     	subs	x8, x8, #0x1
100a57464:     	str	x8, [x20]
100a57468:     	b.eq	0x100a57760 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1730>
100a5746c:     	ldr	x8, [x24]
100a57470:     	subs	x8, x8, #0x1
100a57474:     	str	x8, [x24]
100a57478:     	b.eq	0x100a57780 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1750>
100a5747c:     	cbz	x22, 0x100a57794 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1764>
100a57480:     	ldr	x2, [x23, #0xb0]
100a57484:     	ldr	x0, [sp, #0xb0]
100a57488:     	mov	x1, x22
100a5748c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100a57490:     	mov	x24, x0
100a57494:     	cbz	x0, 0x100a57808 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x17d8>
100a57498:     	mov	w8, #0x9d               ; =157
100a5749c:     	ldr	x9, [sp, #0xa0]
100a574a0:     	str	w8, [x9, #0x28]
100a574a4:     	ldr	x0, [sp, #0xb0]
100a574a8:     	mov	x1, x24
100a574ac:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a574b0:     	str	x0, [sp, #0x88]
100a574b4:     	ldr	x8, [x24]
100a574b8:     	subs	x8, x8, #0x1
100a574bc:     	str	x8, [x24]
100a574c0:     	b.ne	0x100a574d4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x14a4>
100a574c4:     	ldr	x8, [x24, #0x8]
100a574c8:     	ldr	x8, [x8, #0x30]
100a574cc:     	mov	x0, x24
100a574d0:     	blr	x8
100a574d4:     	ldr	x8, [sp, #0x88]
100a574d8:     	cbz	x8, 0x100a57804 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x17d4>
100a574dc:     	ldr	x2, [x23, #0xb8]
100a574e0:     	ldr	x0, [sp, #0xb0]
100a574e4:     	mov	x1, x22
100a574e8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100a574ec:     	mov	x24, x0
100a574f0:     	cbz	x0, 0x100a5780c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x17dc>
100a574f4:     	ldr	x1, [sp, #0x88]
100a574f8:     	ldr	x8, [x1]
100a574fc:     	add	x8, x8, #0x1
100a57500:     	str	x8, [x1]
100a57504:     	mov	w8, #0xa1               ; =161
100a57508:     	ldr	x9, [sp, #0xa0]
100a5750c:     	str	w8, [x9, #0x28]
100a57510:     	ldr	x2, [x23, #0x190]
100a57514:     	ldr	x0, [sp, #0xb0]
100a57518:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a5751c:     	mov	x25, x0
100a57520:     	cbz	x0, 0x100a57e08 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1dd8>
100a57524:     	mov	w8, #0x9d               ; =157
100a57528:     	ldr	x9, [sp, #0xa0]
100a5752c:     	str	w8, [x9, #0x28]
100a57530:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a57534:     	ldr	x2, [x8, #0x60]
100a57538:     	ldr	x0, [sp, #0xb0]
100a5753c:     	mov	x1, x24
100a57540:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100a57544:     	cbz	x0, 0x100a57fd4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1fa4>
100a57548:     	ldr	x8, [x0]
100a5754c:     	subs	x8, x8, #0x1
100a57550:     	str	x8, [x0]
100a57554:     	b.ne	0x100a57564 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1534>
100a57558:     	ldr	x8, [x0, #0x8]
100a5755c:     	ldr	x8, [x8, #0x30]
100a57560:     	blr	x8
100a57564:     	ldr	x8, [x22]
100a57568:     	subs	x8, x8, #0x1
100a5756c:     	str	x8, [x22]
100a57570:     	b.eq	0x100a58168 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2138>
100a57574:     	ldr	x9, [sp, #0x88]
100a57578:     	ldr	x8, [x9]
100a5757c:     	subs	x8, x8, #0x1
100a57580:     	str	x8, [x9]
100a57584:     	b.eq	0x100a5818c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x215c>
100a57588:     	ldr	x8, [x24]
100a5758c:     	subs	x8, x8, #0x1
100a57590:     	str	x8, [x24]
100a57594:     	b.eq	0x100a581ac <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x217c>
100a57598:     	bl	0x100a55704 <_module_var_accessor_backend$services$desktop_bridge_route_service$json>
100a5759c:     	cbz	x0, 0x100a581c4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2194>
100a575a0:     	mov	x1, x0
100a575a4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a575a8:     	ldr	x2, [x8, #0xf18]
100a575ac:     	ldr	x0, [sp, #0xb0]
100a575b0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a575b4:     	cbz	x0, 0x100a589b0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2980>
100a575b8:     	mov	x21, x0
100a575bc:     	cbz	x25, 0x100a582e0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x22b0>
100a575c0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a575c4:     	ldr	x2, [x8, #0x78]
100a575c8:     	ldr	x0, [sp, #0xb0]
100a575cc:     	mov	x1, x25
100a575d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a575d4:     	cbz	x0, 0x100a582a0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2270>
100a575d8:     	mov	x20, x0
100a575dc:     	mov	w8, #0xad               ; =173
100a575e0:     	ldr	x9, [sp, #0xa0]
100a575e4:     	str	w8, [x9, #0x28]
100a575e8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a575ec:     	add	x8, x8, #0x80
100a575f0:     	ldp	x9, x3, [x8]
100a575f4:     	add	x2, x9, #0x18
100a575f8:     	ldr	x0, [sp, #0xb0]
100a575fc:     	mov	x1, x20
100a57600:     	bl	0x10241b5fc <_CALL_FUNCTION_WITH_ARGS1_VECTORCALL>
100a57604:     	mov	x22, x0
100a57608:     	ldr	x8, [x20]
100a5760c:     	subs	x8, x8, #0x1
100a57610:     	str	x8, [x20]
100a57614:     	b.ne	0x100a57628 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x15f8>
100a57618:     	ldr	x8, [x20, #0x8]
100a5761c:     	ldr	x8, [x8, #0x30]
100a57620:     	mov	x0, x20
100a57624:     	blr	x8
100a57628:     	cbz	x22, 0x100a582a0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2270>
100a5762c:     	mov	x0, x22
100a57630:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a57634:     	cmp	w0, #0x1
100a57638:     	b.eq	0x100a58810 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x27e0>
100a5763c:     	cmn	w0, #0x1
100a57640:     	b.ne	0x100a587dc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x27ac>
100a57644:     	ldr	x9, [sp, #0xb0]
100a57648:     	ldr	q0, [x9, #0x60]
100a5764c:     	stur	q0, [x29, #-0x100]
100a57650:     	ldr	x8, [x9, #0x70]
100a57654:     	stur	x8, [x29, #-0xf0]
100a57658:     	stp	xzr, xzr, [x9, #0x68]
100a5765c:     	str	xzr, [x9, #0x60]
100a57660:     	ldr	x8, [x21]
100a57664:     	subs	x8, x8, #0x1
100a57668:     	str	x8, [x21]
100a5766c:     	b.ne	0x100a57680 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1650>
100a57670:     	ldr	x8, [x21, #0x8]
100a57674:     	ldr	x8, [x8, #0x30]
100a57678:     	mov	x0, x21
100a5767c:     	blr	x8
100a57680:     	ldr	x8, [x22]
100a57684:     	subs	x8, x8, #0x1
100a57688:     	str	x8, [x22]
100a5768c:     	b.ne	0x100a589cc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x299c>
100a57690:     	ldr	x8, [x22, #0x8]
100a57694:     	ldr	x8, [x8, #0x30]
100a57698:     	mov	x0, x22
100a5769c:     	blr	x8
100a576a0:     	b	0x100a589cc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x299c>
100a576a4:     	ldr	x8, [x20, #0x8]
100a576a8:     	ldr	x8, [x8, #0x30]
100a576ac:     	mov	x0, x20
100a576b0:     	blr	x8
100a576b4:     	ldr	x8, [x21]
100a576b8:     	subs	x8, x8, #0x1
100a576bc:     	str	x8, [x21]
100a576c0:     	b.ne	0x100a573c8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1398>
100a576c4:     	ldr	x8, [x21, #0x8]
100a576c8:     	ldr	x8, [x8, #0x30]
100a576cc:     	mov	x0, x21
100a576d0:     	blr	x8
100a576d4:     	ldr	x8, [sp, #0x68]
100a576d8:     	cbnz	x8, 0x100a573d0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x13a0>
100a576dc:     	mov	x21, #0x0               ; =0
100a576e0:     	mov	x23, #0x0               ; =0
100a576e4:     	mov	x12, #0x0               ; =0
100a576e8:     	mov	x11, #0x0               ; =0
100a576ec:     	ldr	x22, [sp, #0xb0]
100a576f0:     	ldr	q0, [x22, #0x60]
100a576f4:     	stur	q0, [x29, #-0x100]
100a576f8:     	ldr	x8, [x22, #0x70]
100a576fc:     	stur	x8, [x29, #-0xf0]
100a57700:     	stp	xzr, xzr, [x22, #0x68]
100a57704:     	str	xzr, [x22, #0x60]
100a57708:     	mov	w1, #0x93               ; =147
100a5770c:     	mov	x9, x26
100a57710:     	ldp	x27, x28, [sp, #0x70]
100a57714:     	ldr	x10, [sp, #0x80]
100a57718:     	b	0x100a564c0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x490>
100a5771c:     	ldr	x9, [sp, #0xb0]
100a57720:     	ldr	q0, [x9, #0x60]
100a57724:     	stur	q0, [x29, #-0x100]
100a57728:     	ldr	x8, [x9, #0x70]
100a5772c:     	stur	x8, [x29, #-0xf0]
100a57730:     	stp	xzr, xzr, [x9, #0x68]
100a57734:     	str	xzr, [x9, #0x60]
100a57738:     	ldr	x8, [x20]
100a5773c:     	subs	x8, x8, #0x1
100a57740:     	str	x8, [x20]
100a57744:     	b.ne	0x100a57758 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1728>
100a57748:     	ldr	x8, [x20, #0x8]
100a5774c:     	ldr	x8, [x8, #0x30]
100a57750:     	mov	x0, x20
100a57754:     	blr	x8
100a57758:     	mov	w20, #0x9f              ; =159
100a5775c:     	b	0x100a577b4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1784>
100a57760:     	ldr	x8, [x20, #0x8]
100a57764:     	ldr	x8, [x8, #0x30]
100a57768:     	mov	x0, x20
100a5776c:     	blr	x8
100a57770:     	ldr	x8, [x24]
100a57774:     	subs	x8, x8, #0x1
100a57778:     	str	x8, [x24]
100a5777c:     	b.ne	0x100a5747c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x144c>
100a57780:     	ldr	x8, [x24, #0x8]
100a57784:     	ldr	x8, [x8, #0x30]
100a57788:     	mov	x0, x24
100a5778c:     	blr	x8
100a57790:     	cbnz	x22, 0x100a57480 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1450>
100a57794:     	ldr	x9, [sp, #0xb0]
100a57798:     	ldr	q0, [x9, #0x60]
100a5779c:     	stur	q0, [x29, #-0x100]
100a577a0:     	ldr	x8, [x9, #0x70]
100a577a4:     	stur	x8, [x29, #-0xf0]
100a577a8:     	stp	xzr, xzr, [x9, #0x68]
100a577ac:     	str	xzr, [x9, #0x60]
100a577b0:     	mov	w20, #0x9d              ; =157
100a577b4:     	str	xzr, [sp, #0x88]
100a577b8:     	mov	x28, #0x0               ; =0
100a577bc:     	ldur	q0, [x29, #-0x100]
100a577c0:     	str	q0, [sp, #0x140]
100a577c4:     	ldur	x8, [x29, #-0xf0]
100a577c8:     	str	x8, [sp, #0x150]
100a577cc:     	b	0x100a578c4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1894>
100a577d0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a577d4:     	ldr	x2, [x8, #0xff8]
100a577d8:     	sub	x1, x29, #0x100
100a577dc:     	mov	x0, x22
100a577e0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a577e4:     	mov	x21, #0x0               ; =0
100a577e8:     	mov	x23, #0x0               ; =0
100a577ec:     	mov	x12, #0x0               ; =0
100a577f0:     	mov	x11, #0x0               ; =0
100a577f4:     	mov	x10, #0x0               ; =0
100a577f8:     	mov	x28, #0x0               ; =0
100a577fc:     	mov	w1, #0x8d               ; =141
100a57800:     	b	0x100a56b24 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xaf4>
100a57804:     	mov	x24, #0x0               ; =0
100a57808:     	str	xzr, [sp, #0x88]
100a5780c:     	mov	x25, #0x0               ; =0
100a57810:     	mov	x21, #0x0               ; =0
100a57814:     	ldr	x9, [sp, #0xb0]
100a57818:     	ldr	q0, [x9, #0x60]
100a5781c:     	stur	q0, [x29, #-0x100]
100a57820:     	ldr	x8, [x9, #0x70]
100a57824:     	stur	x8, [x29, #-0xf0]
100a57828:     	stp	xzr, xzr, [x9, #0x68]
100a5782c:     	str	xzr, [x9, #0x60]
100a57830:     	mov	w20, #0x9d              ; =157
100a57834:     	ldur	q0, [x29, #-0x100]
100a57838:     	str	q0, [sp, #0x140]
100a5783c:     	ldur	x8, [x29, #-0xf0]
100a57840:     	str	x8, [sp, #0x150]
100a57844:     	stp	xzr, xzr, [x29, #-0xf8]
100a57848:     	stur	xzr, [x29, #-0x100]
100a5784c:     	ldr	x8, [x22]
100a57850:     	subs	x8, x8, #0x1
100a57854:     	str	x8, [x22]
100a57858:     	b.ne	0x100a5786c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x183c>
100a5785c:     	ldr	x8, [x22, #0x8]
100a57860:     	ldr	x8, [x8, #0x30]
100a57864:     	mov	x0, x22
100a57868:     	blr	x8
100a5786c:     	ldr	x8, [sp, #0x88]
100a57870:     	cbz	x8, 0x100a57898 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1868>
100a57874:     	ldr	x9, [sp, #0x88]
100a57878:     	ldr	x8, [x9]
100a5787c:     	subs	x8, x8, #0x1
100a57880:     	str	x8, [x9]
100a57884:     	b.ne	0x100a57898 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1868>
100a57888:     	ldr	x0, [sp, #0x88]
100a5788c:     	ldr	x8, [x0, #0x8]
100a57890:     	ldr	x8, [x8, #0x30]
100a57894:     	blr	x8
100a57898:     	cbz	x24, 0x100a578bc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x188c>
100a5789c:     	ldr	x8, [x24]
100a578a0:     	subs	x8, x8, #0x1
100a578a4:     	str	x8, [x24]
100a578a8:     	b.ne	0x100a578bc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x188c>
100a578ac:     	ldr	x8, [x24, #0x8]
100a578b0:     	ldr	x8, [x8, #0x30]
100a578b4:     	mov	x0, x24
100a578b8:     	blr	x8
100a578bc:     	str	x21, [sp, #0x88]
100a578c0:     	mov	x28, x25
100a578c4:     	ldr	q0, [sp, #0x140]
100a578c8:     	str	q0, [sp, #0x120]
100a578cc:     	ldr	x8, [sp, #0x150]
100a578d0:     	str	x8, [sp, #0x130]
100a578d4:     	stp	xzr, xzr, [x29, #-0xf8]
100a578d8:     	stur	xzr, [x29, #-0x100]
100a578dc:     	ldr	x8, [sp, #0xb0]
100a578e0:     	ldr	x22, [x8, #0x140]
100a578e4:     	cbz	x22, 0x100a578f4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x18c4>
100a578e8:     	ldr	x8, [x22]
100a578ec:     	add	x8, x8, #0x1
100a578f0:     	str	x8, [x22]
100a578f4:     	ldr	x24, [sp, #0x130]
100a578f8:     	cbz	x24, 0x100a57924 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x18f4>
100a578fc:     	cbz	w20, 0x100a5795c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x192c>
100a57900:     	ldr	x0, [sp, #0xa0]
100a57904:     	mov	x1, x20
100a57908:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5790c:     	mov	x21, x0
100a57910:     	str	x24, [x0, #0x10]
100a57914:     	ldr	x8, [x24]
100a57918:     	add	x8, x8, #0x1
100a5791c:     	str	x8, [x24]
100a57920:     	b	0x100a57934 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1904>
100a57924:     	ldr	x0, [sp, #0xa0]
100a57928:     	mov	x1, x20
100a5792c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a57930:     	mov	x21, x0
100a57934:     	ldr	x0, [sp, #0x130]
100a57938:     	cbz	x0, 0x100a57958 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1928>
100a5793c:     	ldr	x8, [x0]
100a57940:     	subs	x8, x8, #0x1
100a57944:     	str	x8, [x0]
100a57948:     	b.ne	0x100a57958 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1928>
100a5794c:     	ldr	x8, [x0, #0x8]
100a57950:     	ldr	x8, [x8, #0x30]
100a57954:     	blr	x8
100a57958:     	str	x21, [sp, #0x130]
100a5795c:     	add	x1, sp, #0x120
100a57960:     	ldr	x20, [sp, #0xb0]
100a57964:     	mov	x0, x20
100a57968:     	bl	0x100a52df8 <_PUBLISH_CURRENT_EXCEPTION>
100a5796c:     	ldr	x8, [x20, #0x140]
100a57970:     	ldr	x21, [x8, #0x8]
100a57974:     	bl	0x100a54ae4 <_module_var_accessor_backend$services$desktop_bridge_route_service$urllib>
100a57978:     	cbz	x0, 0x100a58cac <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2c7c>
100a5797c:     	mov	x1, x0
100a57980:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a57984:     	ldr	x2, [x8, #0x68]
100a57988:     	ldr	x0, [sp, #0xb0]
100a5798c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a57990:     	cbz	x0, 0x100a57a14 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x19e4>
100a57994:     	mov	x25, x0
100a57998:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5799c:     	ldr	x2, [x8, #0x70]
100a579a0:     	ldr	x0, [sp, #0xb0]
100a579a4:     	mov	x1, x25
100a579a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a579ac:     	mov	x24, x0
100a579b0:     	ldr	x8, [x25]
100a579b4:     	subs	x8, x8, #0x1
100a579b8:     	str	x8, [x25]
100a579bc:     	b.ne	0x100a579d0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x19a0>
100a579c0:     	ldr	x8, [x25, #0x8]
100a579c4:     	ldr	x8, [x8, #0x30]
100a579c8:     	mov	x0, x25
100a579cc:     	blr	x8
100a579d0:     	cbz	x24, 0x100a57a14 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x19e4>
100a579d4:     	ldr	x0, [sp, #0xb0]
100a579d8:     	mov	x1, x21
100a579dc:     	mov	x2, x24
100a579e0:     	bl	0x100a52f38 <_EXCEPTION_MATCH_BOOL>
100a579e4:     	mov	x21, x0
100a579e8:     	ldr	x8, [x24]
100a579ec:     	subs	x8, x8, #0x1
100a579f0:     	str	x8, [x24]
100a579f4:     	b.ne	0x100a57a08 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x19d8>
100a579f8:     	ldr	x8, [x24, #0x8]
100a579fc:     	ldr	x8, [x8, #0x30]
100a57a00:     	mov	x0, x24
100a57a04:     	blr	x8
100a57a08:     	cbz	w21, 0x100a57ab0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1a80>
100a57a0c:     	cmn	w21, #0x1
100a57a10:     	b.ne	0x100a57c04 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1bd4>
100a57a14:     	str	xzr, [sp, #0x90]
100a57a18:     	ldr	x9, [sp, #0xb0]
100a57a1c:     	ldr	q0, [x9, #0x60]
100a57a20:     	stur	q0, [x29, #-0x100]
100a57a24:     	ldr	x8, [x9, #0x70]
100a57a28:     	stur	x8, [x29, #-0xf0]
100a57a2c:     	stp	xzr, xzr, [x9, #0x68]
100a57a30:     	str	xzr, [x9, #0x60]
100a57a34:     	mov	w20, #0xa2              ; =162
100a57a38:     	mov	x25, x28
100a57a3c:     	ldur	q0, [x29, #-0x100]
100a57a40:     	str	q0, [sp, #0xe0]
100a57a44:     	ldur	x8, [x29, #-0xf0]
100a57a48:     	str	x8, [sp, #0xf0]
100a57a4c:     	stp	xzr, xzr, [x29, #-0xf8]
100a57a50:     	stur	xzr, [x29, #-0x100]
100a57a54:     	ldr	x8, [sp, #0xb0]
100a57a58:     	ldr	x0, [x8, #0x140]
100a57a5c:     	str	x22, [x8, #0x140]
100a57a60:     	cbz	x0, 0x100a57a80 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1a50>
100a57a64:     	ldr	x8, [x0]
100a57a68:     	subs	x8, x8, #0x1
100a57a6c:     	str	x8, [x0]
100a57a70:     	b.ne	0x100a57a80 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1a50>
100a57a74:     	ldr	x8, [x0, #0x8]
100a57a78:     	ldr	x8, [x8, #0x30]
100a57a7c:     	blr	x8
100a57a80:     	ldr	q0, [sp, #0xe0]
100a57a84:     	stur	q0, [x29, #-0x100]
100a57a88:     	ldr	x8, [sp, #0xf0]
100a57a8c:     	stur	x8, [x29, #-0xf0]
100a57a90:     	mov	x9, x26
100a57a94:     	ldp	x27, x28, [sp, #0x70]
100a57a98:     	ldp	x10, x12, [sp, #0x80]
100a57a9c:     	ldr	x11, [sp, #0x68]
100a57aa0:     	mov	x23, x25
100a57aa4:     	ldr	x21, [sp, #0x90]
100a57aa8:     	mov	x1, x20
100a57aac:     	b	0x100a564c0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x490>
100a57ab0:     	ldr	x0, [sp, #0xb0]
100a57ab4:     	ldr	x8, [x0, #0x140]
100a57ab8:     	ldr	x1, [x8, #0x8]
100a57abc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a57ac0:     	ldr	x8, [x8, #0xe0]
100a57ac4:     	ldr	x2, [x8]
100a57ac8:     	bl	0x100a52f38 <_EXCEPTION_MATCH_BOOL>
100a57acc:     	cbz	w0, 0x100a57d64 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1d34>
100a57ad0:     	ldp	x0, x1, [sp, #0xb0]
100a57ad4:     	ldr	x27, [x0, #0x140]
100a57ad8:     	ldr	x8, [x27]
100a57adc:     	add	x8, x8, #0x1
100a57ae0:     	str	x8, [x27]
100a57ae4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a57ae8:     	ldr	x2, [x8, #0xf30]
100a57aec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a57af0:     	cbz	x0, 0x100a58030 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2000>
100a57af4:     	mov	x21, x0
100a57af8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a57afc:     	add	x8, x8, #0x98
100a57b00:     	ldr	x9, [x8]
100a57b04:     	str	x9, [sp, #0x90]
100a57b08:     	ldr	x25, [x8, #0x18]
100a57b0c:     	ldr	x20, [sp, #0xb0]
100a57b10:     	mov	x0, x20
100a57b14:     	mov	w1, #0x2                ; =2
100a57b18:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a57b1c:     	mov	x24, x0
100a57b20:     	ldr	x8, [x25]
100a57b24:     	add	x8, x8, #0x1
100a57b28:     	str	x8, [x25]
100a57b2c:     	str	x25, [x0, #0x18]
100a57b30:     	ldr	x2, [x23, #0x48]
100a57b34:     	mov	x0, x20
100a57b38:     	mov	x1, x27
100a57b3c:     	bl	0x10241882c <_BUILTIN_FORMAT>
100a57b40:     	cbz	x0, 0x100a57f74 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1f44>
100a57b44:     	str	x0, [x24, #0x20]
100a57b48:     	ldr	x0, [x23, #0x48]
100a57b4c:     	mov	x1, x24
100a57b50:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100a57b54:     	mov	x25, x0
100a57b58:     	ldr	x8, [x24]
100a57b5c:     	subs	x8, x8, #0x1
100a57b60:     	str	x8, [x24]
100a57b64:     	b.ne	0x100a57b78 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1b48>
100a57b68:     	ldr	x8, [x24, #0x8]
100a57b6c:     	ldr	x8, [x8, #0x30]
100a57b70:     	mov	x0, x24
100a57b74:     	blr	x8
100a57b78:     	mov	w8, #0xaa               ; =170
100a57b7c:     	ldr	x9, [sp, #0xa0]
100a57b80:     	str	w8, [x9, #0x28]
100a57b84:     	ldr	x8, [sp, #0x90]
100a57b88:     	stp	x8, x25, [x29, #-0xc0]
100a57b8c:     	sub	x2, x29, #0xc0
100a57b90:     	ldr	x0, [sp, #0xb0]
100a57b94:     	mov	x1, x21
100a57b98:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a57b9c:     	str	x0, [sp, #0x60]
100a57ba0:     	ldr	x8, [x21]
100a57ba4:     	subs	x8, x8, #0x1
100a57ba8:     	str	x8, [x21]
100a57bac:     	b.eq	0x100a57ff8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1fc8>
100a57bb0:     	ldr	x8, [x25]
100a57bb4:     	subs	x8, x8, #0x1
100a57bb8:     	str	x8, [x25]
100a57bbc:     	b.eq	0x100a58018 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1fe8>
100a57bc0:     	ldr	x8, [sp, #0x60]
100a57bc4:     	cbz	x8, 0x100a58030 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2000>
100a57bc8:     	str	xzr, [sp, #0x90]
100a57bcc:     	ldr	x8, [x27]
100a57bd0:     	mov	x25, x28
100a57bd4:     	subs	x8, x8, #0x1
100a57bd8:     	str	x8, [x27]
100a57bdc:     	b.ne	0x100a57bf0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1bc0>
100a57be0:     	ldr	x8, [x27, #0x8]
100a57be4:     	ldr	x8, [x8, #0x30]
100a57be8:     	mov	x0, x27
100a57bec:     	blr	x8
100a57bf0:     	ldr	x8, [sp, #0xb0]
100a57bf4:     	ldr	x0, [x8, #0x140]
100a57bf8:     	str	x22, [x8, #0x140]
100a57bfc:     	cbnz	x0, 0x100a58ac0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2a90>
100a57c00:     	b	0x100a58bb4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2b84>
100a57c04:     	ldr	x0, [sp, #0xb0]
100a57c08:     	ldr	x27, [x0, #0x140]
100a57c0c:     	ldr	x8, [x27]
100a57c10:     	add	x8, x8, #0x1
100a57c14:     	str	x8, [x27]
100a57c18:     	mov	w8, #0xa3               ; =163
100a57c1c:     	ldr	x9, [sp, #0xa0]
100a57c20:     	str	w8, [x9, #0x28]
100a57c24:     	ldr	x2, [x23, #0x190]
100a57c28:     	mov	x1, x27
100a57c2c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a57c30:     	cbz	x0, 0x100a57d98 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1d68>
100a57c34:     	mov	x25, x0
100a57c38:     	cbz	x28, 0x100a57c5c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1c2c>
100a57c3c:     	ldr	x8, [x28]
100a57c40:     	subs	x8, x8, #0x1
100a57c44:     	str	x8, [x28]
100a57c48:     	b.ne	0x100a57c5c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1c2c>
100a57c4c:     	ldr	x8, [x28, #0x8]
100a57c50:     	ldr	x8, [x8, #0x30]
100a57c54:     	mov	x0, x28
100a57c58:     	blr	x8
100a57c5c:     	bl	0x100a55704 <_module_var_accessor_backend$services$desktop_bridge_route_service$json>
100a57c60:     	cbz	x0, 0x100a58db0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2d80>
100a57c64:     	mov	x1, x0
100a57c68:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a57c6c:     	ldr	x2, [x8, #0xf18]
100a57c70:     	ldr	x0, [sp, #0xb0]
100a57c74:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a57c78:     	cbz	x0, 0x100a58390 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2360>
100a57c7c:     	mov	x21, x0
100a57c80:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a57c84:     	ldr	x2, [x8, #0x78]
100a57c88:     	ldr	x0, [sp, #0xb0]
100a57c8c:     	mov	x1, x25
100a57c90:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a57c94:     	cbz	x0, 0x100a57dc8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1d98>
100a57c98:     	mov	x20, x0
100a57c9c:     	mov	w8, #0xa5               ; =165
100a57ca0:     	ldr	x9, [sp, #0xa0]
100a57ca4:     	str	w8, [x9, #0x28]
100a57ca8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a57cac:     	add	x8, x8, #0x80
100a57cb0:     	ldp	x9, x3, [x8]
100a57cb4:     	add	x2, x9, #0x18
100a57cb8:     	ldr	x0, [sp, #0xb0]
100a57cbc:     	mov	x1, x20
100a57cc0:     	bl	0x10241b5fc <_CALL_FUNCTION_WITH_ARGS1_VECTORCALL>
100a57cc4:     	mov	x24, x0
100a57cc8:     	ldr	x8, [x20]
100a57ccc:     	subs	x8, x8, #0x1
100a57cd0:     	str	x8, [x20]
100a57cd4:     	b.ne	0x100a57ce8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1cb8>
100a57cd8:     	ldr	x8, [x20, #0x8]
100a57cdc:     	ldr	x8, [x8, #0x30]
100a57ce0:     	mov	x0, x20
100a57ce4:     	blr	x8
100a57ce8:     	cbz	x24, 0x100a57dc8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1d98>
100a57cec:     	mov	x0, x24
100a57cf0:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a57cf4:     	cmp	w0, #0x1
100a57cf8:     	b.eq	0x100a58254 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2224>
100a57cfc:     	cmn	w0, #0x1
100a57d00:     	b.ne	0x100a58220 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x21f0>
100a57d04:     	ldr	x9, [sp, #0xb0]
100a57d08:     	ldr	q0, [x9, #0x60]
100a57d0c:     	stur	q0, [x29, #-0x100]
100a57d10:     	ldr	x8, [x9, #0x70]
100a57d14:     	stur	x8, [x29, #-0xf0]
100a57d18:     	stp	xzr, xzr, [x9, #0x68]
100a57d1c:     	str	xzr, [x9, #0x60]
100a57d20:     	ldr	x8, [x21]
100a57d24:     	subs	x8, x8, #0x1
100a57d28:     	str	x8, [x21]
100a57d2c:     	b.ne	0x100a57d40 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1d10>
100a57d30:     	ldr	x8, [x21, #0x8]
100a57d34:     	ldr	x8, [x8, #0x30]
100a57d38:     	mov	x0, x21
100a57d3c:     	blr	x8
100a57d40:     	ldr	x8, [x24]
100a57d44:     	subs	x8, x8, #0x1
100a57d48:     	str	x8, [x24]
100a57d4c:     	b.ne	0x100a583ac <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x237c>
100a57d50:     	ldr	x8, [x24, #0x8]
100a57d54:     	ldr	x8, [x8, #0x30]
100a57d58:     	mov	x0, x24
100a57d5c:     	blr	x8
100a57d60:     	b	0x100a583ac <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x237c>
100a57d64:     	sub	x1, x29, #0x100
100a57d68:     	ldr	x0, [sp, #0xb0]
100a57d6c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a57d70:     	tbz	w0, #0x0, 0x100a58dc8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2d98>
100a57d74:     	mov	w20, #0x0               ; =0
100a57d78:     	ldur	x8, [x29, #-0xf0]
100a57d7c:     	cbz	x8, 0x100a57d90 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1d60>
100a57d80:     	ldr	x9, [x8, #0x18]
100a57d84:     	ldr	x10, [sp, #0xa0]
100a57d88:     	cmp	x9, x10
100a57d8c:     	b.eq	0x100a58154 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2124>
100a57d90:     	str	xzr, [sp, #0x90]
100a57d94:     	b	0x100a57a38 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1a08>
100a57d98:     	str	xzr, [sp, #0x90]
100a57d9c:     	ldr	x9, [sp, #0xb0]
100a57da0:     	ldr	q0, [x9, #0x60]
100a57da4:     	stur	q0, [x29, #-0x100]
100a57da8:     	ldr	x8, [x9, #0x70]
100a57dac:     	stur	x8, [x29, #-0xf0]
100a57db0:     	stp	xzr, xzr, [x9, #0x68]
100a57db4:     	str	xzr, [x9, #0x60]
100a57db8:     	mov	w20, #0xa3              ; =163
100a57dbc:     	mov	x25, x28
100a57dc0:     	b	0x100a58c48 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2c18>
100a57dc4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100a57dc8:     	ldr	x9, [sp, #0xb0]
100a57dcc:     	ldr	q0, [x9, #0x60]
100a57dd0:     	stur	q0, [x29, #-0x100]
100a57dd4:     	ldr	x8, [x9, #0x70]
100a57dd8:     	stur	x8, [x29, #-0xf0]
100a57ddc:     	stp	xzr, xzr, [x9, #0x68]
100a57de0:     	str	xzr, [x9, #0x60]
100a57de4:     	ldr	x8, [x21]
100a57de8:     	subs	x8, x8, #0x1
100a57dec:     	str	x8, [x21]
100a57df0:     	b.ne	0x100a583ac <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x237c>
100a57df4:     	ldr	x8, [x21, #0x8]
100a57df8:     	ldr	x8, [x8, #0x30]
100a57dfc:     	mov	x0, x21
100a57e00:     	blr	x8
100a57e04:     	b	0x100a583ac <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x237c>
100a57e08:     	ldr	x27, [sp, #0xb0]
100a57e0c:     	ldr	q0, [x27, #0x60]!
100a57e10:     	stur	q0, [x29, #-0x100]
100a57e14:     	ldr	x8, [x27, #0x10]
100a57e18:     	stp	xzr, xzr, [x27]
100a57e1c:     	str	xzr, [x27, #0x10]
100a57e20:     	stur	x8, [x29, #-0x70]
100a57e24:     	ldur	q0, [x29, #-0x100]
100a57e28:     	stur	q0, [x29, #-0x80]
100a57e2c:     	stp	xzr, xzr, [x29, #-0xf8]
100a57e30:     	stur	xzr, [x29, #-0x100]
100a57e34:     	ldr	x28, [x27, #0xe0]
100a57e38:     	cbz	x28, 0x100a57e48 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1e18>
100a57e3c:     	ldr	x8, [x28]
100a57e40:     	add	x8, x8, #0x1
100a57e44:     	str	x8, [x28]
100a57e48:     	ldur	x21, [x29, #-0x70]
100a57e4c:     	ldr	x0, [sp, #0xa0]
100a57e50:     	mov	w1, #0xa1               ; =161
100a57e54:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a57e58:     	mov	x20, x0
100a57e5c:     	cbz	x21, 0x100a57e70 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1e40>
100a57e60:     	str	x21, [x20, #0x10]
100a57e64:     	ldr	x8, [x21]
100a57e68:     	add	x8, x8, #0x1
100a57e6c:     	str	x8, [x21]
100a57e70:     	ldur	x0, [x29, #-0x70]
100a57e74:     	cbz	x0, 0x100a57e94 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1e64>
100a57e78:     	ldr	x8, [x0]
100a57e7c:     	subs	x8, x8, #0x1
100a57e80:     	str	x8, [x0]
100a57e84:     	b.ne	0x100a57e94 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1e64>
100a57e88:     	ldr	x8, [x0, #0x8]
100a57e8c:     	ldr	x8, [x8, #0x30]
100a57e90:     	blr	x8
100a57e94:     	stur	x20, [x29, #-0x70]
100a57e98:     	sub	x1, x29, #0x80
100a57e9c:     	ldr	x20, [sp, #0xb0]
100a57ea0:     	mov	x0, x20
100a57ea4:     	bl	0x100a52df8 <_PUBLISH_CURRENT_EXCEPTION>
100a57ea8:     	ldr	x8, [x20, #0x140]
100a57eac:     	ldr	x1, [x8, #0x8]
100a57eb0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a57eb4:     	ldr	x8, [x8, #0xc0]
100a57eb8:     	ldr	x2, [x8]
100a57ebc:     	mov	x0, x20
100a57ec0:     	bl	0x100a52f38 <_EXCEPTION_MATCH_BOOL>
100a57ec4:     	mov	x21, x0
100a57ec8:     	cbz	w0, 0x100a580a0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2070>
100a57ecc:     	ldr	x0, [sp, #0xb0]
100a57ed0:     	ldr	x8, [x0, #0x140]
100a57ed4:     	ldr	x9, [x8, #0x8]
100a57ed8:     	ldr	x10, [x8, #0x28]
100a57edc:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a57ee0:     	ldr	x11, [x11, #0x388]
100a57ee4:     	cmp	x10, #0x0
100a57ee8:     	csel	x10, x11, x10, eq
100a57eec:     	mov	w11, #0x9d              ; =157
100a57ef0:     	ldr	x12, [sp, #0xa0]
100a57ef4:     	str	w11, [x12, #0x28]
100a57ef8:     	stp	x9, x8, [x29, #-0xa0]
100a57efc:     	stur	x10, [x29, #-0x90]
100a57f00:     	sub	x2, x29, #0xa0
100a57f04:     	mov	x1, x24
100a57f08:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100a57f0c:     	cbz	x0, 0x100a57f50 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1f20>
100a57f10:     	mov	x20, x0
100a57f14:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a57f18:     	str	w0, [sp, #0x90]
100a57f1c:     	ldr	x8, [x20]
100a57f20:     	subs	x8, x8, #0x1
100a57f24:     	str	x8, [x20]
100a57f28:     	b.ne	0x100a57f3c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1f0c>
100a57f2c:     	ldr	x8, [x20, #0x8]
100a57f30:     	ldr	x8, [x8, #0x30]
100a57f34:     	mov	x0, x20
100a57f38:     	blr	x8
100a57f3c:     	ldr	w8, [sp, #0x90]
100a57f40:     	cbz	w8, 0x100a580a0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2070>
100a57f44:     	ldr	w8, [sp, #0x90]
100a57f48:     	cmn	w8, #0x1
100a57f4c:     	b.ne	0x100a58798 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2768>
100a57f50:     	ldr	x8, [sp, #0xb0]
100a57f54:     	ldr	q0, [x8, #0x60]
100a57f58:     	stur	q0, [x29, #-0x100]
100a57f5c:     	ldr	x8, [x8, #0x70]
100a57f60:     	stur	x8, [x29, #-0xf0]
100a57f64:     	stp	xzr, xzr, [x27, #0x8]
100a57f68:     	str	xzr, [x27]
100a57f6c:     	mov	w20, #0x9d              ; =157
100a57f70:     	b	0x100a580d8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x20a8>
100a57f74:     	ldr	x9, [sp, #0xb0]
100a57f78:     	ldr	q0, [x9, #0x60]
100a57f7c:     	stur	q0, [x29, #-0x100]
100a57f80:     	ldr	x8, [x9, #0x70]
100a57f84:     	stur	x8, [x29, #-0xf0]
100a57f88:     	stp	xzr, xzr, [x9, #0x68]
100a57f8c:     	str	xzr, [x9, #0x60]
100a57f90:     	ldr	x8, [x21]
100a57f94:     	subs	x8, x8, #0x1
100a57f98:     	str	x8, [x21]
100a57f9c:     	b.ne	0x100a57fb0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1f80>
100a57fa0:     	ldr	x8, [x21, #0x8]
100a57fa4:     	ldr	x8, [x8, #0x30]
100a57fa8:     	mov	x0, x21
100a57fac:     	blr	x8
100a57fb0:     	ldr	x8, [x24]
100a57fb4:     	subs	x8, x8, #0x1
100a57fb8:     	str	x8, [x24]
100a57fbc:     	b.ne	0x100a5804c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x201c>
100a57fc0:     	ldr	x8, [x24, #0x8]
100a57fc4:     	ldr	x8, [x8, #0x30]
100a57fc8:     	mov	x0, x24
100a57fcc:     	blr	x8
100a57fd0:     	b	0x100a5804c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x201c>
100a57fd4:     	ldr	x9, [sp, #0xb0]
100a57fd8:     	ldr	q0, [x9, #0x60]
100a57fdc:     	stur	q0, [x29, #-0x100]
100a57fe0:     	ldr	x8, [x9, #0x70]
100a57fe4:     	stur	x8, [x29, #-0xf0]
100a57fe8:     	stp	xzr, xzr, [x9, #0x68]
100a57fec:     	str	xzr, [x9, #0x60]
100a57ff0:     	mov	w20, #0x9d              ; =157
100a57ff4:     	b	0x100a5814c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x211c>
100a57ff8:     	ldr	x8, [x21, #0x8]
100a57ffc:     	ldr	x8, [x8, #0x30]
100a58000:     	mov	x0, x21
100a58004:     	blr	x8
100a58008:     	ldr	x8, [x25]
100a5800c:     	subs	x8, x8, #0x1
100a58010:     	str	x8, [x25]
100a58014:     	b.ne	0x100a57bc0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1b90>
100a58018:     	ldr	x8, [x25, #0x8]
100a5801c:     	ldr	x8, [x8, #0x30]
100a58020:     	mov	x0, x25
100a58024:     	blr	x8
100a58028:     	ldr	x8, [sp, #0x60]
100a5802c:     	cbnz	x8, 0x100a57bc8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1b98>
100a58030:     	ldr	x9, [sp, #0xb0]
100a58034:     	ldr	q0, [x9, #0x60]
100a58038:     	stur	q0, [x29, #-0x100]
100a5803c:     	ldr	x8, [x9, #0x70]
100a58040:     	stur	x8, [x29, #-0xf0]
100a58044:     	stp	xzr, xzr, [x9, #0x68]
100a58048:     	str	xzr, [x9, #0x60]
100a5804c:     	ldur	q0, [x29, #-0x100]
100a58050:     	stur	q0, [x29, #-0xc0]
100a58054:     	ldur	x8, [x29, #-0xf0]
100a58058:     	stur	x8, [x29, #-0xb0]
100a5805c:     	stp	xzr, xzr, [x29, #-0xf8]
100a58060:     	stur	xzr, [x29, #-0x100]
100a58064:     	ldr	x8, [x27]
100a58068:     	subs	x8, x8, #0x1
100a5806c:     	str	x8, [x27]
100a58070:     	b.ne	0x100a58084 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2054>
100a58074:     	ldr	x8, [x27, #0x8]
100a58078:     	ldr	x8, [x8, #0x30]
100a5807c:     	mov	x0, x27
100a58080:     	blr	x8
100a58084:     	str	xzr, [sp, #0x90]
100a58088:     	ldur	q0, [x29, #-0xc0]
100a5808c:     	stur	q0, [x29, #-0x100]
100a58090:     	ldur	x8, [x29, #-0xb0]
100a58094:     	stur	x8, [x29, #-0xf0]
100a58098:     	mov	w20, #0xaa              ; =170
100a5809c:     	b	0x100a57a38 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1a08>
100a580a0:     	sub	x1, x29, #0x100
100a580a4:     	ldr	x0, [sp, #0xb0]
100a580a8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a580ac:     	tbz	w0, #0x0, 0x100a58de8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2db8>
100a580b0:     	mov	w20, #0x0               ; =0
100a580b4:     	ldur	x8, [x29, #-0xf0]
100a580b8:     	cbz	x8, 0x100a580d8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x20a8>
100a580bc:     	ldr	x9, [x8, #0x18]
100a580c0:     	ldr	x10, [sp, #0xa0]
100a580c4:     	cmp	x9, x10
100a580c8:     	b.ne	0x100a580d8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x20a8>
100a580cc:     	ldr	w8, [x8, #0x24]
100a580d0:     	ldr	x9, [sp, #0xa0]
100a580d4:     	str	w8, [x9, #0x28]
100a580d8:     	ldur	q0, [x29, #-0x100]
100a580dc:     	stur	q0, [x29, #-0xa0]
100a580e0:     	ldur	x8, [x29, #-0xf0]
100a580e4:     	stur	x8, [x29, #-0x90]
100a580e8:     	stp	xzr, xzr, [x29, #-0xf8]
100a580ec:     	stur	xzr, [x29, #-0x100]
100a580f0:     	ldr	x8, [sp, #0xb0]
100a580f4:     	ldr	x0, [x8, #0x140]
100a580f8:     	str	x28, [x8, #0x140]
100a580fc:     	cbz	x0, 0x100a5811c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x20ec>
100a58100:     	ldr	x8, [x0]
100a58104:     	subs	x8, x8, #0x1
100a58108:     	str	x8, [x0]
100a5810c:     	b.ne	0x100a5811c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x20ec>
100a58110:     	ldr	x8, [x0, #0x8]
100a58114:     	ldr	x8, [x8, #0x30]
100a58118:     	blr	x8
100a5811c:     	ldur	q0, [x29, #-0xa0]
100a58120:     	str	q0, [sp, #0x160]
100a58124:     	ldur	x8, [x29, #-0x90]
100a58128:     	str	x8, [sp, #0x170]
100a5812c:     	stp	xzr, xzr, [x29, #-0xf8]
100a58130:     	stur	xzr, [x29, #-0x100]
100a58134:     	cbz	w21, 0x100a581dc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x21ac>
100a58138:     	mov	x25, #0x0               ; =0
100a5813c:     	ldur	q0, [x29, #-0xa0]
100a58140:     	stur	q0, [x29, #-0x100]
100a58144:     	ldur	x8, [x29, #-0x90]
100a58148:     	stur	x8, [x29, #-0xf0]
100a5814c:     	ldr	x21, [sp, #0x88]
100a58150:     	b	0x100a57834 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1804>
100a58154:     	str	xzr, [sp, #0x90]
100a58158:     	ldr	w8, [x8, #0x24]
100a5815c:     	ldr	x9, [sp, #0xa0]
100a58160:     	str	w8, [x9, #0x28]
100a58164:     	b	0x100a57a38 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1a08>
100a58168:     	ldr	x8, [x22, #0x8]
100a5816c:     	ldr	x8, [x8, #0x30]
100a58170:     	mov	x0, x22
100a58174:     	blr	x8
100a58178:     	ldr	x9, [sp, #0x88]
100a5817c:     	ldr	x8, [x9]
100a58180:     	subs	x8, x8, #0x1
100a58184:     	str	x8, [x9]
100a58188:     	b.ne	0x100a57588 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1558>
100a5818c:     	ldr	x0, [sp, #0x88]
100a58190:     	ldr	x8, [x0, #0x8]
100a58194:     	ldr	x8, [x8, #0x30]
100a58198:     	blr	x8
100a5819c:     	ldr	x8, [x24]
100a581a0:     	subs	x8, x8, #0x1
100a581a4:     	str	x8, [x24]
100a581a8:     	b.ne	0x100a57598 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1568>
100a581ac:     	ldr	x8, [x24, #0x8]
100a581b0:     	ldr	x8, [x8, #0x30]
100a581b4:     	mov	x0, x24
100a581b8:     	blr	x8
100a581bc:     	bl	0x100a55704 <_module_var_accessor_backend$services$desktop_bridge_route_service$json>
100a581c0:     	cbnz	x0, 0x100a575a0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1570>
100a581c4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a581c8:     	ldr	x2, [x8, #0xf10]
100a581cc:     	sub	x1, x29, #0x100
100a581d0:     	ldr	x0, [sp, #0xb0]
100a581d4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a581d8:     	b	0x100a589cc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x299c>
100a581dc:     	mov	w8, #0x9d               ; =157
100a581e0:     	ldr	x9, [sp, #0xa0]
100a581e4:     	str	w8, [x9, #0x28]
100a581e8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a581ec:     	ldr	x2, [x8, #0x60]
100a581f0:     	ldr	x0, [sp, #0xb0]
100a581f4:     	mov	x1, x24
100a581f8:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100a581fc:     	cbz	x0, 0x100a587ac <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x277c>
100a58200:     	ldr	x8, [x0]
100a58204:     	subs	x8, x8, #0x1
100a58208:     	str	x8, [x0]
100a5820c:     	b.ne	0x100a58138 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2108>
100a58210:     	ldr	x8, [x0, #0x8]
100a58214:     	ldr	x8, [x8, #0x30]
100a58218:     	blr	x8
100a5821c:     	b	0x100a58138 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2108>
100a58220:     	ldr	x8, [x24]
100a58224:     	subs	x8, x8, #0x1
100a58228:     	str	x8, [x24]
100a5822c:     	b.ne	0x100a58240 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2210>
100a58230:     	ldr	x8, [x24, #0x8]
100a58234:     	ldr	x8, [x8, #0x30]
100a58238:     	mov	x0, x24
100a5823c:     	blr	x8
100a58240:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a58244:     	ldr	x24, [x8, #0x90]
100a58248:     	ldr	x8, [x24]
100a5824c:     	add	x8, x8, #0x1
100a58250:     	str	x8, [x24]
100a58254:     	mov	w8, #0xa5               ; =165
100a58258:     	ldr	x9, [sp, #0xa0]
100a5825c:     	str	w8, [x9, #0x28]
100a58260:     	ldr	x0, [sp, #0xb0]
100a58264:     	mov	x1, x21
100a58268:     	mov	x2, x24
100a5826c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a58270:     	str	x0, [sp, #0x90]
100a58274:     	ldr	x8, [x21]
100a58278:     	subs	x8, x8, #0x1
100a5827c:     	str	x8, [x21]
100a58280:     	b.eq	0x100a58358 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2328>
100a58284:     	ldr	x8, [x24]
100a58288:     	subs	x8, x8, #0x1
100a5828c:     	str	x8, [x24]
100a58290:     	b.eq	0x100a58378 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2348>
100a58294:     	ldr	x8, [sp, #0x90]
100a58298:     	cbnz	x8, 0x100a584d8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x24a8>
100a5829c:     	b	0x100a58390 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2360>
100a582a0:     	ldr	x9, [sp, #0xb0]
100a582a4:     	ldr	q0, [x9, #0x60]
100a582a8:     	stur	q0, [x29, #-0x100]
100a582ac:     	ldr	x8, [x9, #0x70]
100a582b0:     	stur	x8, [x29, #-0xf0]
100a582b4:     	stp	xzr, xzr, [x9, #0x68]
100a582b8:     	str	xzr, [x9, #0x60]
100a582bc:     	ldr	x8, [x21]
100a582c0:     	subs	x8, x8, #0x1
100a582c4:     	str	x8, [x21]
100a582c8:     	b.ne	0x100a589cc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x299c>
100a582cc:     	ldr	x8, [x21, #0x8]
100a582d0:     	ldr	x8, [x8, #0x30]
100a582d4:     	mov	x0, x21
100a582d8:     	blr	x8
100a582dc:     	b	0x100a589cc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x299c>
100a582e0:     	ldr	x8, [x21]
100a582e4:     	subs	x8, x8, #0x1
100a582e8:     	str	x8, [x21]
100a582ec:     	b.ne	0x100a58300 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x22d0>
100a582f0:     	ldr	x8, [x21, #0x8]
100a582f4:     	ldr	x8, [x8, #0x30]
100a582f8:     	mov	x0, x21
100a582fc:     	blr	x8
100a58300:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a58304:     	ldr	x2, [x8, #0xb8]
100a58308:     	sub	x1, x29, #0x100
100a5830c:     	ldr	x0, [sp, #0xb0]
100a58310:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a58314:     	ldur	x8, [x29, #-0x100]
100a58318:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5831c:     	ldr	x9, [x9, #0x388]
100a58320:     	cmp	x8, x9
100a58324:     	b.eq	0x100a58344 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2314>
100a58328:     	cbz	x8, 0x100a58344 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2314>
100a5832c:     	sub	x8, x29, #0x100
100a58330:     	sub	x1, x29, #0x100
100a58334:     	orr	x2, x8, #0x8
100a58338:     	add	x3, x8, #0x10
100a5833c:     	ldr	x0, [sp, #0xb0]
100a58340:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a58344:     	ldur	x1, [x29, #-0xf8]
100a58348:     	ldr	x8, [sp, #0xb0]
100a5834c:     	ldr	x0, [x8, #0x140]
100a58350:     	bl	0x100a51cfc <_CHAIN_EXCEPTION>
100a58354:     	b	0x100a589cc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x299c>
100a58358:     	ldr	x8, [x21, #0x8]
100a5835c:     	ldr	x8, [x8, #0x30]
100a58360:     	mov	x0, x21
100a58364:     	blr	x8
100a58368:     	ldr	x8, [x24]
100a5836c:     	subs	x8, x8, #0x1
100a58370:     	str	x8, [x24]
100a58374:     	b.ne	0x100a58294 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2264>
100a58378:     	ldr	x8, [x24, #0x8]
100a5837c:     	ldr	x8, [x8, #0x30]
100a58380:     	mov	x0, x24
100a58384:     	blr	x8
100a58388:     	ldr	x8, [sp, #0x90]
100a5838c:     	cbnz	x8, 0x100a584d8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x24a8>
100a58390:     	ldr	x9, [sp, #0xb0]
100a58394:     	ldr	q0, [x9, #0x60]
100a58398:     	stur	q0, [x29, #-0x100]
100a5839c:     	ldr	x8, [x9, #0x70]
100a583a0:     	stur	x8, [x29, #-0xf0]
100a583a4:     	stp	xzr, xzr, [x9, #0x68]
100a583a8:     	str	xzr, [x9, #0x60]
100a583ac:     	ldur	q0, [x29, #-0x100]
100a583b0:     	stur	q0, [x29, #-0xc0]
100a583b4:     	ldur	x8, [x29, #-0xf0]
100a583b8:     	stur	x8, [x29, #-0xb0]
100a583bc:     	stp	xzr, xzr, [x29, #-0xf8]
100a583c0:     	stur	xzr, [x29, #-0x100]
100a583c4:     	ldr	x8, [sp, #0xb0]
100a583c8:     	ldr	x24, [x8, #0x140]
100a583cc:     	cbz	x24, 0x100a583dc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x23ac>
100a583d0:     	ldr	x8, [x24]
100a583d4:     	add	x8, x8, #0x1
100a583d8:     	str	x8, [x24]
100a583dc:     	ldur	x20, [x29, #-0xb0]
100a583e0:     	ldr	x0, [sp, #0xa0]
100a583e4:     	mov	w1, #0xa5               ; =165
100a583e8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a583ec:     	mov	x21, x0
100a583f0:     	cbz	x20, 0x100a58404 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x23d4>
100a583f4:     	str	x20, [x21, #0x10]
100a583f8:     	ldr	x8, [x20]
100a583fc:     	add	x8, x8, #0x1
100a58400:     	str	x8, [x20]
100a58404:     	ldur	x0, [x29, #-0xb0]
100a58408:     	cbz	x0, 0x100a58428 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x23f8>
100a5840c:     	ldr	x8, [x0]
100a58410:     	subs	x8, x8, #0x1
100a58414:     	str	x8, [x0]
100a58418:     	b.ne	0x100a58428 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x23f8>
100a5841c:     	ldr	x8, [x0, #0x8]
100a58420:     	ldr	x8, [x8, #0x30]
100a58424:     	blr	x8
100a58428:     	stur	x21, [x29, #-0xb0]
100a5842c:     	sub	x1, x29, #0xc0
100a58430:     	ldr	x20, [sp, #0xb0]
100a58434:     	mov	x0, x20
100a58438:     	bl	0x100a52df8 <_PUBLISH_CURRENT_EXCEPTION>
100a5843c:     	ldr	x8, [x20, #0x140]
100a58440:     	ldr	x1, [x8, #0x8]
100a58444:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a58448:     	ldr	x8, [x8, #0xe0]
100a5844c:     	ldr	x2, [x8]
100a58450:     	mov	x0, x20
100a58454:     	bl	0x100a52f38 <_EXCEPTION_MATCH_BOOL>
100a58458:     	cbz	w0, 0x100a5861c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x25ec>
100a5845c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a58460:     	ldr	x20, [x8, #0x68]
100a58464:     	mov	x0, x27
100a58468:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a5846c:     	cbz	x0, 0x100a58658 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2628>
100a58470:     	mov	x21, x0
100a58474:     	mov	w0, #0x1                ; =1
100a58478:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a5847c:     	str	x0, [sp, #0x90]
100a58480:     	mov	x1, x20
100a58484:     	mov	x2, x21
100a58488:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a5848c:     	ldr	x8, [x21]
100a58490:     	subs	x8, x8, #0x1
100a58494:     	str	x8, [x21]
100a58498:     	b.ne	0x100a584ac <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x247c>
100a5849c:     	ldr	x8, [x21, #0x8]
100a584a0:     	ldr	x8, [x8, #0x30]
100a584a4:     	mov	x0, x21
100a584a8:     	blr	x8
100a584ac:     	ldr	x8, [sp, #0xb0]
100a584b0:     	ldr	x0, [x8, #0x140]
100a584b4:     	str	x24, [x8, #0x140]
100a584b8:     	cbz	x0, 0x100a584d8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x24a8>
100a584bc:     	ldr	x8, [x0]
100a584c0:     	subs	x8, x8, #0x1
100a584c4:     	str	x8, [x0]
100a584c8:     	b.ne	0x100a584d8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x24a8>
100a584cc:     	ldr	x8, [x0, #0x8]
100a584d0:     	ldr	x8, [x8, #0x30]
100a584d4:     	blr	x8
100a584d8:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a584dc:     	ldr	x2, [x8, #0xf30]
100a584e0:     	ldp	x0, x1, [sp, #0xb0]
100a584e4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a584e8:     	cbz	x0, 0x100a58c28 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2bf8>
100a584ec:     	mov	x24, x0
100a584f0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a584f4:     	ldr	x2, [x8, #0xf00]
100a584f8:     	ldr	x0, [sp, #0xb0]
100a584fc:     	mov	x1, x27
100a58500:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a58504:     	cbz	x0, 0x100a58730 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2700>
100a58508:     	mov	x20, x0
100a5850c:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a58510:     	cmp	w0, #0x1
100a58514:     	b.eq	0x100a58554 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2524>
100a58518:     	cmn	w0, #0x1
100a5851c:     	b.eq	0x100a586d4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x26a4>
100a58520:     	ldr	x8, [x20]
100a58524:     	subs	x8, x8, #0x1
100a58528:     	str	x8, [x20]
100a5852c:     	b.ne	0x100a58540 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2510>
100a58530:     	ldr	x8, [x20, #0x8]
100a58534:     	ldr	x8, [x8, #0x30]
100a58538:     	mov	x0, x20
100a5853c:     	blr	x8
100a58540:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a58544:     	ldr	x20, [x8, #0x98]
100a58548:     	ldr	x8, [x20]
100a5854c:     	add	x8, x8, #0x1
100a58550:     	str	x8, [x20]
100a58554:     	ldr	x2, [x23, #0x160]
100a58558:     	ldr	x0, [sp, #0xb0]
100a5855c:     	ldr	x1, [sp, #0x90]
100a58560:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a58564:     	cbz	x0, 0x100a586d4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x26a4>
100a58568:     	mov	x21, x0
100a5856c:     	mov	w8, #0xa8               ; =168
100a58570:     	ldr	x9, [sp, #0xa0]
100a58574:     	str	w8, [x9, #0x28]
100a58578:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5857c:     	ldr	x2, [x8, #0xa0]
100a58580:     	ldr	x0, [sp, #0xb0]
100a58584:     	mov	x1, x21
100a58588:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a5858c:     	mov	x23, x0
100a58590:     	ldr	x8, [x21]
100a58594:     	subs	x8, x8, #0x1
100a58598:     	str	x8, [x21]
100a5859c:     	b.ne	0x100a585b0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2580>
100a585a0:     	ldr	x8, [x21, #0x8]
100a585a4:     	ldr	x8, [x8, #0x30]
100a585a8:     	mov	x0, x21
100a585ac:     	blr	x8
100a585b0:     	cbz	x23, 0x100a586d4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x26a4>
100a585b4:     	mov	x0, x23
100a585b8:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a585bc:     	cmp	w0, #0x1
100a585c0:     	b.eq	0x100a58908 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x28d8>
100a585c4:     	cmn	w0, #0x1
100a585c8:     	b.ne	0x100a588d4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x28a4>
100a585cc:     	ldr	x9, [sp, #0xb0]
100a585d0:     	ldr	q0, [x9, #0x60]
100a585d4:     	stur	q0, [x29, #-0x100]
100a585d8:     	ldr	x8, [x9, #0x70]
100a585dc:     	stur	x8, [x29, #-0xf0]
100a585e0:     	stp	xzr, xzr, [x9, #0x68]
100a585e4:     	str	xzr, [x9, #0x60]
100a585e8:     	ldr	x8, [x24]
100a585ec:     	subs	x8, x8, #0x1
100a585f0:     	str	x8, [x24]
100a585f4:     	b.eq	0x100a58cc8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2c98>
100a585f8:     	ldr	x8, [x20]
100a585fc:     	subs	x8, x8, #0x1
100a58600:     	str	x8, [x20]
100a58604:     	b.eq	0x100a58ce8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2cb8>
100a58608:     	ldr	x8, [x23]
100a5860c:     	subs	x8, x8, #0x1
100a58610:     	str	x8, [x23]
100a58614:     	b.ne	0x100a58c44 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2c14>
100a58618:     	b	0x100a58d08 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2cd8>
100a5861c:     	sub	x1, x29, #0x100
100a58620:     	ldr	x0, [sp, #0xb0]
100a58624:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a58628:     	tbz	w0, #0x0, 0x100a58dd8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2da8>
100a5862c:     	mov	w20, #0x0               ; =0
100a58630:     	ldur	x8, [x29, #-0xf0]
100a58634:     	cbz	x8, 0x100a58678 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2648>
100a58638:     	ldr	x9, [x8, #0x18]
100a5863c:     	ldr	x10, [sp, #0xa0]
100a58640:     	cmp	x9, x10
100a58644:     	b.ne	0x100a58678 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2648>
100a58648:     	ldr	w8, [x8, #0x24]
100a5864c:     	ldr	x9, [sp, #0xa0]
100a58650:     	str	w8, [x9, #0x28]
100a58654:     	b	0x100a58678 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2648>
100a58658:     	ldr	x9, [sp, #0xb0]
100a5865c:     	ldr	q0, [x9, #0x60]
100a58660:     	stur	q0, [x29, #-0x100]
100a58664:     	ldr	x8, [x9, #0x70]
100a58668:     	stur	x8, [x29, #-0xf0]
100a5866c:     	stp	xzr, xzr, [x9, #0x68]
100a58670:     	str	xzr, [x9, #0x60]
100a58674:     	mov	w20, #0xa7              ; =167
100a58678:     	ldur	q0, [x29, #-0x100]
100a5867c:     	stur	q0, [x29, #-0xe0]
100a58680:     	ldur	x8, [x29, #-0xf0]
100a58684:     	stur	x8, [x29, #-0xd0]
100a58688:     	stp	xzr, xzr, [x29, #-0xf8]
100a5868c:     	stur	xzr, [x29, #-0x100]
100a58690:     	ldr	x8, [sp, #0xb0]
100a58694:     	ldr	x0, [x8, #0x140]
100a58698:     	str	x24, [x8, #0x140]
100a5869c:     	cbz	x0, 0x100a586bc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x268c>
100a586a0:     	ldr	x8, [x0]
100a586a4:     	subs	x8, x8, #0x1
100a586a8:     	str	x8, [x0]
100a586ac:     	b.ne	0x100a586bc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x268c>
100a586b0:     	ldr	x8, [x0, #0x8]
100a586b4:     	ldr	x8, [x8, #0x30]
100a586b8:     	blr	x8
100a586bc:     	str	xzr, [sp, #0x90]
100a586c0:     	ldur	q0, [x29, #-0xe0]
100a586c4:     	stur	q0, [x29, #-0x100]
100a586c8:     	ldur	x8, [x29, #-0xd0]
100a586cc:     	stur	x8, [x29, #-0xf0]
100a586d0:     	b	0x100a58c48 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2c18>
100a586d4:     	ldr	x9, [sp, #0xb0]
100a586d8:     	ldr	q0, [x9, #0x60]
100a586dc:     	stur	q0, [x29, #-0x100]
100a586e0:     	ldr	x8, [x9, #0x70]
100a586e4:     	stur	x8, [x29, #-0xf0]
100a586e8:     	stp	xzr, xzr, [x9, #0x68]
100a586ec:     	str	xzr, [x9, #0x60]
100a586f0:     	ldr	x8, [x24]
100a586f4:     	subs	x8, x8, #0x1
100a586f8:     	str	x8, [x24]
100a586fc:     	b.ne	0x100a58710 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x26e0>
100a58700:     	ldr	x8, [x24, #0x8]
100a58704:     	ldr	x8, [x8, #0x30]
100a58708:     	mov	x0, x24
100a5870c:     	blr	x8
100a58710:     	ldr	x8, [x20]
100a58714:     	subs	x8, x8, #0x1
100a58718:     	str	x8, [x20]
100a5871c:     	b.ne	0x100a58c44 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2c14>
100a58720:     	ldr	x8, [x20, #0x8]
100a58724:     	ldr	x8, [x8, #0x30]
100a58728:     	mov	x0, x20
100a5872c:     	b	0x100a58768 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2738>
100a58730:     	ldr	x9, [sp, #0xb0]
100a58734:     	ldr	q0, [x9, #0x60]
100a58738:     	stur	q0, [x29, #-0x100]
100a5873c:     	ldr	x8, [x9, #0x70]
100a58740:     	stur	x8, [x29, #-0xf0]
100a58744:     	stp	xzr, xzr, [x9, #0x68]
100a58748:     	str	xzr, [x9, #0x60]
100a5874c:     	ldr	x8, [x24]
100a58750:     	subs	x8, x8, #0x1
100a58754:     	str	x8, [x24]
100a58758:     	b.ne	0x100a58c44 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2c14>
100a5875c:     	ldr	x8, [x24, #0x8]
100a58760:     	ldr	x8, [x8, #0x30]
100a58764:     	mov	x0, x24
100a58768:     	blr	x8
100a5876c:     	b	0x100a58c44 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2c14>
100a58770:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a58774:     	ldr	x2, [x8, #0xf98]
100a58778:     	sub	x1, x29, #0x100
100a5877c:     	mov	x0, x22
100a58780:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a58784:     	mov	x21, #0x0               ; =0
100a58788:     	mov	x23, #0x0               ; =0
100a5878c:     	mov	x12, #0x0               ; =0
100a58790:     	mov	x11, #0x0               ; =0
100a58794:     	b	0x100a57320 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x12f0>
100a58798:     	ldr	x8, [sp, #0xb0]
100a5879c:     	ldr	x0, [x8, #0x140]
100a587a0:     	str	x28, [x8, #0x140]
100a587a4:     	cbnz	x0, 0x100a57548 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1518>
100a587a8:     	b	0x100a57564 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1534>
100a587ac:     	ldr	x8, [sp, #0xb0]
100a587b0:     	ldr	q0, [x8, #0x60]
100a587b4:     	stur	q0, [x29, #-0x100]
100a587b8:     	ldr	x8, [x8, #0x70]
100a587bc:     	stur	x8, [x29, #-0xf0]
100a587c0:     	stp	xzr, xzr, [x27, #0x8]
100a587c4:     	str	xzr, [x27]
100a587c8:     	add	x0, sp, #0x160
100a587cc:     	bl	0x100a58f2c <_RELEASE_ERROR_OCCURRED_STATE>
100a587d0:     	mov	x25, #0x0               ; =0
100a587d4:     	mov	w20, #0x9d              ; =157
100a587d8:     	b	0x100a5814c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x211c>
100a587dc:     	ldr	x8, [x22]
100a587e0:     	subs	x8, x8, #0x1
100a587e4:     	str	x8, [x22]
100a587e8:     	b.ne	0x100a587fc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x27cc>
100a587ec:     	ldr	x8, [x22, #0x8]
100a587f0:     	ldr	x8, [x8, #0x30]
100a587f4:     	mov	x0, x22
100a587f8:     	blr	x8
100a587fc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a58800:     	ldr	x22, [x8, #0x90]
100a58804:     	ldr	x8, [x22]
100a58808:     	add	x8, x8, #0x1
100a5880c:     	str	x8, [x22]
100a58810:     	mov	w8, #0xad               ; =173
100a58814:     	ldr	x9, [sp, #0xa0]
100a58818:     	str	w8, [x9, #0x28]
100a5881c:     	ldr	x0, [sp, #0xb0]
100a58820:     	mov	x1, x21
100a58824:     	mov	x2, x22
100a58828:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a5882c:     	str	x0, [sp, #0x90]
100a58830:     	ldr	x8, [x21]
100a58834:     	subs	x8, x8, #0x1
100a58838:     	str	x8, [x21]
100a5883c:     	b.eq	0x100a58978 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2948>
100a58840:     	ldr	x8, [x22]
100a58844:     	subs	x8, x8, #0x1
100a58848:     	str	x8, [x22]
100a5884c:     	b.eq	0x100a58998 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2968>
100a58850:     	ldr	x8, [sp, #0x90]
100a58854:     	cbz	x8, 0x100a589b0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2980>
100a58858:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5885c:     	ldr	x1, [x1, #0x98]
100a58860:     	ldr	x0, [sp, #0x90]
100a58864:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a58868:     	cmn	w0, #0x1
100a5886c:     	b.eq	0x100a58898 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2868>
100a58870:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a58874:     	ldr	x8, [x8, #0x380]
100a58878:     	cmp	w0, #0x0
100a5887c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a58880:     	ldr	x9, [x9, #0x3a0]
100a58884:     	csel	x0, x8, x9, eq
100a58888:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a5888c:     	cbz	w0, 0x100a58d18 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2ce8>
100a58890:     	cmn	w0, #0x1
100a58894:     	b.ne	0x100a58d68 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2d38>
100a58898:     	ldr	x22, [sp, #0xb0]
100a5889c:     	ldr	q0, [x22, #0x60]
100a588a0:     	stur	q0, [x29, #-0x100]
100a588a4:     	ldr	x8, [x22, #0x70]
100a588a8:     	stur	x8, [x29, #-0xf0]
100a588ac:     	stp	xzr, xzr, [x22, #0x68]
100a588b0:     	str	xzr, [x22, #0x60]
100a588b4:     	mov	w1, #0xb0               ; =176
100a588b8:     	mov	x9, x26
100a588bc:     	ldp	x27, x28, [sp, #0x70]
100a588c0:     	ldp	x10, x12, [sp, #0x80]
100a588c4:     	ldr	x11, [sp, #0x68]
100a588c8:     	mov	x23, x25
100a588cc:     	ldr	x21, [sp, #0x90]
100a588d0:     	b	0x100a564c0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x490>
100a588d4:     	ldr	x8, [x23]
100a588d8:     	subs	x8, x8, #0x1
100a588dc:     	str	x8, [x23]
100a588e0:     	b.ne	0x100a588f4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x28c4>
100a588e4:     	ldr	x8, [x23, #0x8]
100a588e8:     	ldr	x8, [x8, #0x30]
100a588ec:     	mov	x0, x23
100a588f0:     	blr	x8
100a588f4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a588f8:     	ldr	x23, [x8, #0xa8]
100a588fc:     	ldr	x8, [x23]
100a58900:     	add	x8, x8, #0x1
100a58904:     	str	x8, [x23]
100a58908:     	mov	w8, #0xa8               ; =168
100a5890c:     	ldr	x9, [sp, #0xa0]
100a58910:     	str	w8, [x9, #0x28]
100a58914:     	stp	x20, x23, [x29, #-0xe0]
100a58918:     	sub	x2, x29, #0xe0
100a5891c:     	ldr	x0, [sp, #0xb0]
100a58920:     	mov	x1, x24
100a58924:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a58928:     	str	x0, [sp, #0x60]
100a5892c:     	ldr	x8, [x24]
100a58930:     	subs	x8, x8, #0x1
100a58934:     	str	x8, [x24]
100a58938:     	b.eq	0x100a58bd0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2ba0>
100a5893c:     	ldr	x8, [x20]
100a58940:     	subs	x8, x8, #0x1
100a58944:     	str	x8, [x20]
100a58948:     	b.eq	0x100a58bf0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2bc0>
100a5894c:     	ldr	x8, [x23]
100a58950:     	subs	x8, x8, #0x1
100a58954:     	str	x8, [x23]
100a58958:     	b.eq	0x100a58c10 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2be0>
100a5895c:     	ldr	x8, [sp, #0x60]
100a58960:     	cbz	x8, 0x100a58c28 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2bf8>
100a58964:     	ldr	x8, [x27]
100a58968:     	subs	x8, x8, #0x1
100a5896c:     	str	x8, [x27]
100a58970:     	b.ne	0x100a57bf0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1bc0>
100a58974:     	b	0x100a57be0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1bb0>
100a58978:     	ldr	x8, [x21, #0x8]
100a5897c:     	ldr	x8, [x8, #0x30]
100a58980:     	mov	x0, x21
100a58984:     	blr	x8
100a58988:     	ldr	x8, [x22]
100a5898c:     	subs	x8, x8, #0x1
100a58990:     	str	x8, [x22]
100a58994:     	b.ne	0x100a58850 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2820>
100a58998:     	ldr	x8, [x22, #0x8]
100a5899c:     	ldr	x8, [x8, #0x30]
100a589a0:     	mov	x0, x22
100a589a4:     	blr	x8
100a589a8:     	ldr	x8, [sp, #0x90]
100a589ac:     	cbnz	x8, 0x100a58858 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2828>
100a589b0:     	ldr	x9, [sp, #0xb0]
100a589b4:     	ldr	q0, [x9, #0x60]
100a589b8:     	stur	q0, [x29, #-0x100]
100a589bc:     	ldr	x8, [x9, #0x70]
100a589c0:     	stur	x8, [x29, #-0xf0]
100a589c4:     	stp	xzr, xzr, [x9, #0x68]
100a589c8:     	str	xzr, [x9, #0x60]
100a589cc:     	ldur	q0, [x29, #-0x100]
100a589d0:     	stur	q0, [x29, #-0xa0]
100a589d4:     	ldur	x8, [x29, #-0xf0]
100a589d8:     	stur	x8, [x29, #-0x90]
100a589dc:     	stp	xzr, xzr, [x29, #-0xf8]
100a589e0:     	stur	xzr, [x29, #-0x100]
100a589e4:     	ldr	x8, [sp, #0xb0]
100a589e8:     	ldr	x22, [x8, #0x140]
100a589ec:     	cbz	x22, 0x100a589fc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x29cc>
100a589f0:     	ldr	x8, [x22]
100a589f4:     	add	x8, x8, #0x1
100a589f8:     	str	x8, [x22]
100a589fc:     	ldur	x27, [x29, #-0x90]
100a58a00:     	ldr	x0, [sp, #0xa0]
100a58a04:     	mov	w1, #0xad               ; =173
100a58a08:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a58a0c:     	mov	x21, x0
100a58a10:     	cbz	x27, 0x100a58a24 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x29f4>
100a58a14:     	str	x27, [x21, #0x10]
100a58a18:     	ldr	x8, [x27]
100a58a1c:     	add	x8, x8, #0x1
100a58a20:     	str	x8, [x27]
100a58a24:     	ldur	x0, [x29, #-0x90]
100a58a28:     	cbz	x0, 0x100a58a48 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2a18>
100a58a2c:     	ldr	x8, [x0]
100a58a30:     	subs	x8, x8, #0x1
100a58a34:     	str	x8, [x0]
100a58a38:     	b.ne	0x100a58a48 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2a18>
100a58a3c:     	ldr	x8, [x0, #0x8]
100a58a40:     	ldr	x8, [x8, #0x30]
100a58a44:     	blr	x8
100a58a48:     	stur	x21, [x29, #-0x90]
100a58a4c:     	sub	x1, x29, #0xa0
100a58a50:     	ldr	x20, [sp, #0xb0]
100a58a54:     	mov	x0, x20
100a58a58:     	bl	0x100a52df8 <_PUBLISH_CURRENT_EXCEPTION>
100a58a5c:     	ldr	x8, [x20, #0x140]
100a58a60:     	ldr	x1, [x8, #0x8]
100a58a64:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a58a68:     	ldr	x8, [x8, #0xe0]
100a58a6c:     	ldr	x2, [x8]
100a58a70:     	mov	x0, x20
100a58a74:     	bl	0x100a52f38 <_EXCEPTION_MATCH_BOOL>
100a58a78:     	cbz	w0, 0x100a58ae0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2ab0>
100a58a7c:     	mov	w8, #0xaf               ; =175
100a58a80:     	ldr	x9, [sp, #0xa0]
100a58a84:     	str	w8, [x9, #0x28]
100a58a88:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a58a8c:     	add	x8, x8, #0xf30
100a58a90:     	ldr	x2, [x8]
100a58a94:     	ldr	x8, [x8, #0x190]
100a58a98:     	add	x3, x8, #0x18
100a58a9c:     	ldp	x0, x1, [sp, #0xb0]
100a58aa0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a58aa4:     	str	x0, [sp, #0x60]
100a58aa8:     	cbz	x0, 0x100a58b1c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2aec>
100a58aac:     	ldr	x8, [sp, #0xb0]
100a58ab0:     	ldr	x0, [x8, #0x140]
100a58ab4:     	str	x22, [x8, #0x140]
100a58ab8:     	cbz	x0, 0x100a58bb0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2b80>
100a58abc:     	str	xzr, [sp, #0x90]
100a58ac0:     	ldr	x8, [x0]
100a58ac4:     	subs	x8, x8, #0x1
100a58ac8:     	str	x8, [x0]
100a58acc:     	b.ne	0x100a58bb4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2b84>
100a58ad0:     	ldr	x8, [x0, #0x8]
100a58ad4:     	ldr	x8, [x8, #0x30]
100a58ad8:     	blr	x8
100a58adc:     	b	0x100a58bb4 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2b84>
100a58ae0:     	sub	x1, x29, #0x100
100a58ae4:     	ldr	x0, [sp, #0xb0]
100a58ae8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a58aec:     	tbz	w0, #0x0, 0x100a58df8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2dc8>
100a58af0:     	mov	w20, #0x0               ; =0
100a58af4:     	ldur	x8, [x29, #-0xf0]
100a58af8:     	cbz	x8, 0x100a58b3c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2b0c>
100a58afc:     	ldr	x9, [x8, #0x18]
100a58b00:     	ldr	x10, [sp, #0xa0]
100a58b04:     	cmp	x9, x10
100a58b08:     	b.ne	0x100a58b3c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2b0c>
100a58b0c:     	ldr	w8, [x8, #0x24]
100a58b10:     	ldr	x9, [sp, #0xa0]
100a58b14:     	str	w8, [x9, #0x28]
100a58b18:     	b	0x100a58b3c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2b0c>
100a58b1c:     	ldr	x9, [sp, #0xb0]
100a58b20:     	ldr	q0, [x9, #0x60]
100a58b24:     	stur	q0, [x29, #-0x100]
100a58b28:     	ldr	x8, [x9, #0x70]
100a58b2c:     	stur	x8, [x29, #-0xf0]
100a58b30:     	stp	xzr, xzr, [x9, #0x68]
100a58b34:     	str	xzr, [x9, #0x60]
100a58b38:     	mov	w20, #0xaf              ; =175
100a58b3c:     	ldur	q0, [x29, #-0x100]
100a58b40:     	str	q0, [sp, #0x160]
100a58b44:     	ldur	x8, [x29, #-0xf0]
100a58b48:     	str	x8, [sp, #0x170]
100a58b4c:     	stp	xzr, xzr, [x29, #-0xf8]
100a58b50:     	stur	xzr, [x29, #-0x100]
100a58b54:     	ldr	x8, [sp, #0xb0]
100a58b58:     	ldr	x0, [x8, #0x140]
100a58b5c:     	str	x22, [x8, #0x140]
100a58b60:     	cbz	x0, 0x100a58b80 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2b50>
100a58b64:     	ldr	x8, [x0]
100a58b68:     	subs	x8, x8, #0x1
100a58b6c:     	str	x8, [x0]
100a58b70:     	b.ne	0x100a58b80 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2b50>
100a58b74:     	ldr	x8, [x0, #0x8]
100a58b78:     	ldr	x8, [x8, #0x30]
100a58b7c:     	blr	x8
100a58b80:     	mov	x21, #0x0               ; =0
100a58b84:     	ldr	q0, [sp, #0x160]
100a58b88:     	stur	q0, [x29, #-0x100]
100a58b8c:     	ldr	x8, [sp, #0x170]
100a58b90:     	stur	x8, [x29, #-0xf0]
100a58b94:     	mov	x9, x26
100a58b98:     	ldp	x27, x28, [sp, #0x70]
100a58b9c:     	ldp	x10, x12, [sp, #0x80]
100a58ba0:     	ldr	x11, [sp, #0x68]
100a58ba4:     	mov	x23, x25
100a58ba8:     	mov	x1, x20
100a58bac:     	b	0x100a564c0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x490>
100a58bb0:     	str	xzr, [sp, #0x90]
100a58bb4:     	ldr	x0, [sp, #0x60]
100a58bb8:     	ldr	x28, [sp, #0x98]
100a58bbc:     	ldp	x27, x23, [sp, #0x70]
100a58bc0:     	ldr	x20, [sp, #0x80]
100a58bc4:     	ldr	x24, [sp, #0x68]
100a58bc8:     	ldr	x22, [sp, #0xb0]
100a58bcc:     	b	0x100a56e60 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0xe30>
100a58bd0:     	ldr	x8, [x24, #0x8]
100a58bd4:     	ldr	x8, [x8, #0x30]
100a58bd8:     	mov	x0, x24
100a58bdc:     	blr	x8
100a58be0:     	ldr	x8, [x20]
100a58be4:     	subs	x8, x8, #0x1
100a58be8:     	str	x8, [x20]
100a58bec:     	b.ne	0x100a5894c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x291c>
100a58bf0:     	ldr	x8, [x20, #0x8]
100a58bf4:     	ldr	x8, [x8, #0x30]
100a58bf8:     	mov	x0, x20
100a58bfc:     	blr	x8
100a58c00:     	ldr	x8, [x23]
100a58c04:     	subs	x8, x8, #0x1
100a58c08:     	str	x8, [x23]
100a58c0c:     	b.ne	0x100a5895c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x292c>
100a58c10:     	ldr	x8, [x23, #0x8]
100a58c14:     	ldr	x8, [x8, #0x30]
100a58c18:     	mov	x0, x23
100a58c1c:     	blr	x8
100a58c20:     	ldr	x8, [sp, #0x60]
100a58c24:     	cbnz	x8, 0x100a58964 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2934>
100a58c28:     	ldr	x9, [sp, #0xb0]
100a58c2c:     	ldr	q0, [x9, #0x60]
100a58c30:     	stur	q0, [x29, #-0x100]
100a58c34:     	ldr	x8, [x9, #0x70]
100a58c38:     	stur	x8, [x29, #-0xf0]
100a58c3c:     	stp	xzr, xzr, [x9, #0x68]
100a58c40:     	str	xzr, [x9, #0x60]
100a58c44:     	mov	w20, #0xa8              ; =168
100a58c48:     	ldur	q0, [x29, #-0x100]
100a58c4c:     	str	q0, [sp, #0x100]
100a58c50:     	ldur	x8, [x29, #-0xf0]
100a58c54:     	str	x8, [sp, #0x110]
100a58c58:     	stp	xzr, xzr, [x29, #-0xf8]
100a58c5c:     	stur	xzr, [x29, #-0x100]
100a58c60:     	ldr	x8, [x27]
100a58c64:     	subs	x8, x8, #0x1
100a58c68:     	str	x8, [x27]
100a58c6c:     	b.ne	0x100a58c80 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2c50>
100a58c70:     	ldr	x8, [x27, #0x8]
100a58c74:     	ldr	x8, [x8, #0x30]
100a58c78:     	mov	x0, x27
100a58c7c:     	blr	x8
100a58c80:     	ldr	q0, [sp, #0x100]
100a58c84:     	stur	q0, [x29, #-0x100]
100a58c88:     	ldr	x8, [sp, #0x110]
100a58c8c:     	stur	x8, [x29, #-0xf0]
100a58c90:     	b	0x100a57a3c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1a0c>
100a58c94:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a58c98:     	ldr	x2, [x8, #0xff8]
100a58c9c:     	sub	x1, x29, #0x100
100a58ca0:     	ldr	x0, [sp, #0xb0]
100a58ca4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a58ca8:     	b	0x100a577b0 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1780>
100a58cac:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a58cb0:     	ldr	x2, [x8, #0xf98]
100a58cb4:     	sub	x1, x29, #0x100
100a58cb8:     	ldr	x0, [sp, #0xb0]
100a58cbc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a58cc0:     	str	xzr, [sp, #0x90]
100a58cc4:     	b	0x100a57a34 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1a04>
100a58cc8:     	ldr	x8, [x24, #0x8]
100a58ccc:     	ldr	x8, [x8, #0x30]
100a58cd0:     	mov	x0, x24
100a58cd4:     	blr	x8
100a58cd8:     	ldr	x8, [x20]
100a58cdc:     	subs	x8, x8, #0x1
100a58ce0:     	str	x8, [x20]
100a58ce4:     	b.ne	0x100a58608 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x25d8>
100a58ce8:     	ldr	x8, [x20, #0x8]
100a58cec:     	ldr	x8, [x8, #0x30]
100a58cf0:     	mov	x0, x20
100a58cf4:     	blr	x8
100a58cf8:     	ldr	x8, [x23]
100a58cfc:     	subs	x8, x8, #0x1
100a58d00:     	str	x8, [x23]
100a58d04:     	b.ne	0x100a58c44 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2c14>
100a58d08:     	ldr	x8, [x23, #0x8]
100a58d0c:     	ldr	x8, [x8, #0x30]
100a58d10:     	mov	x0, x23
100a58d14:     	b	0x100a58768 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2738>
100a58d18:     	mov	w8, #0xb1               ; =177
100a58d1c:     	ldr	x9, [sp, #0xa0]
100a58d20:     	str	w8, [x9, #0x28]
100a58d24:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a58d28:     	add	x8, x8, #0xf30
100a58d2c:     	ldr	x2, [x8]
100a58d30:     	ldr	x8, [x8, #0x190]
100a58d34:     	add	x3, x8, #0x18
100a58d38:     	ldp	x0, x1, [sp, #0xb0]
100a58d3c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a58d40:     	cbnz	x0, 0x100a58bb8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2b88>
100a58d44:     	ldr	x22, [sp, #0xb0]
100a58d48:     	ldr	q0, [x22, #0x60]
100a58d4c:     	stur	q0, [x29, #-0x100]
100a58d50:     	ldr	x8, [x22, #0x70]
100a58d54:     	stur	x8, [x29, #-0xf0]
100a58d58:     	stp	xzr, xzr, [x22, #0x68]
100a58d5c:     	str	xzr, [x22, #0x60]
100a58d60:     	mov	w1, #0xb1               ; =177
100a58d64:     	b	0x100a588b8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2888>
100a58d68:     	mov	w8, #0xb2               ; =178
100a58d6c:     	ldr	x9, [sp, #0xa0]
100a58d70:     	str	w8, [x9, #0x28]
100a58d74:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a58d78:     	ldr	x2, [x8, #0xc8]
100a58d7c:     	ldp	x0, x1, [sp, #0xb0]
100a58d80:     	ldr	x3, [sp, #0x90]
100a58d84:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a58d88:     	cbnz	x0, 0x100a58bb8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2b88>
100a58d8c:     	ldr	x22, [sp, #0xb0]
100a58d90:     	ldr	q0, [x22, #0x60]
100a58d94:     	stur	q0, [x29, #-0x100]
100a58d98:     	ldr	x8, [x22, #0x70]
100a58d9c:     	stur	x8, [x29, #-0xf0]
100a58da0:     	stp	xzr, xzr, [x22, #0x68]
100a58da4:     	str	xzr, [x22, #0x60]
100a58da8:     	mov	w1, #0xb2               ; =178
100a58dac:     	b	0x100a588b8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2888>
100a58db0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a58db4:     	ldr	x2, [x8, #0xf10]
100a58db8:     	sub	x1, x29, #0x100
100a58dbc:     	ldr	x0, [sp, #0xb0]
100a58dc0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a58dc4:     	b	0x100a583ac <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x237c>
100a58dc8:     	mov	w20, #0x9c              ; =156
100a58dcc:     	ldur	x8, [x29, #-0xf0]
100a58dd0:     	cbnz	x8, 0x100a57d80 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1d50>
100a58dd4:     	b	0x100a57d90 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x1d60>
100a58dd8:     	mov	w20, #0xa4              ; =164
100a58ddc:     	ldur	x8, [x29, #-0xf0]
100a58de0:     	cbnz	x8, 0x100a58638 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2608>
100a58de4:     	b	0x100a58678 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2648>
100a58de8:     	mov	w20, #0x9d              ; =157
100a58dec:     	ldur	x8, [x29, #-0xf0]
100a58df0:     	cbnz	x8, 0x100a580bc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x208c>
100a58df4:     	b	0x100a580d8 <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x20a8>
100a58df8:     	mov	w20, #0xac              ; =172
100a58dfc:     	ldur	x8, [x29, #-0xf0]
100a58e00:     	cbnz	x8, 0x100a58afc <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2acc>
100a58e04:     	b	0x100a58b3c <_impl_backend$services$desktop_bridge_route_service$$$function__9__proxy_to_desktop_bridge+0x2b0c>

0000000100a58fc4 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir>:
100a58fc4:     	sub	sp, sp, #0x70
100a58fc8:     	stp	x26, x25, [sp, #0x20]
100a58fcc:     	stp	x24, x23, [sp, #0x30]
100a58fd0:     	stp	x22, x21, [sp, #0x40]
100a58fd4:     	stp	x20, x19, [sp, #0x50]
100a58fd8:     	stp	x29, x30, [sp, #0x60]
100a58fdc:     	add	x29, sp, #0x60
100a58fe0:     	mov	x20, x0
100a58fe4:     	ldr	x19, [x2]
100a58fe8:     	adrp	x25, 0x10260f000 <__MergedGlobals.122+0x600>
100a58fec:     	ldr	x21, [x25, #0xdf8]
100a58ff0:     	cbz	x21, 0x100a59030 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x6c>
100a58ff4:     	ldr	x8, [x21]
100a58ff8:     	cmp	x8, #0x2
100a58ffc:     	b.lt	0x100a5900c <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x48>
100a59000:     	sub	x8, x8, #0x1
100a59004:     	str	x8, [x21]
100a59008:     	b	0x100a59030 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x6c>
100a5900c:     	ldr	x9, [x21, #0x10]
100a59010:     	cbz	x9, 0x100a59058 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x94>
100a59014:     	subs	x8, x8, #0x1
100a59018:     	str	x8, [x21]
100a5901c:     	b.ne	0x100a59030 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x6c>
100a59020:     	ldr	x8, [x21, #0x8]
100a59024:     	ldr	x8, [x8, #0x30]
100a59028:     	mov	x0, x21
100a5902c:     	blr	x8
100a59030:     	adrp	x22, 0x10260f000 <__MergedGlobals.122+0x600>
100a59034:     	add	x22, x22, #0xd50
100a59038:     	ldr	x1, [x22]
100a5903c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a59040:     	ldr	x2, [x8, #0xc10]
100a59044:     	mov	x0, x20
100a59048:     	mov	w3, #0x10               ; =16
100a5904c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a59050:     	mov	x21, x0
100a59054:     	str	x0, [x22, #0xa8]
100a59058:     	ldr	x9, [x20, #0x38]
100a5905c:     	add	x10, x21, #0x58
100a59060:     	ldr	x8, [x9, #0x8]
100a59064:     	str	x8, [x21, #0x88]
100a59068:     	str	x10, [x9, #0x8]
100a5906c:     	cbz	x8, 0x100a590b8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0xf4>
100a59070:     	ldrb	w9, [x8, #0x45]
100a59074:     	cmp	w9, #0x1
100a59078:     	b.eq	0x100a59098 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0xd4>
100a5907c:     	ldr	x9, [x8, #0x38]
100a59080:     	ldr	x10, [x8, #0x20]
100a59084:     	ldrsw	x11, [x10, #0xa8]
100a59088:     	add	x10, x10, x11, lsl #1
100a5908c:     	add	x10, x10, #0xb8
100a59090:     	cmp	x9, x10
100a59094:     	b.lo	0x100a590b8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0xf4>
100a59098:     	ldr	x9, [x21, #0x80]
100a5909c:     	cbz	x9, 0x100a590b8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0xf4>
100a590a0:     	ldr	x8, [x8, #0x28]
100a590a4:     	str	x8, [x9, #0x10]
100a590a8:     	cbz	x8, 0x100a590b8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0xf4>
100a590ac:     	ldr	x9, [x8]
100a590b0:     	add	x9, x9, #0x1
100a590b4:     	str	x9, [x8]
100a590b8:     	str	wzr, [x21, #0x40]
100a590bc:     	ldr	x8, [x21]
100a590c0:     	add	x8, x8, #0x1
100a590c4:     	str	x8, [x21]
100a590c8:     	mov	w8, #0xb5               ; =181
100a590cc:     	str	w8, [x21, #0x28]
100a590d0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a590d4:     	ldr	x2, [x8, #0xe90]
100a590d8:     	mov	x0, x20
100a590dc:     	mov	x1, x19
100a590e0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a590e4:     	mov	x22, x0
100a590e8:     	cbz	x0, 0x100a592cc <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x308>
100a590ec:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a590f0:     	ldr	x26, [x26, #0x3a0]
100a590f4:     	cmp	x22, x26
100a590f8:     	b.eq	0x100a59148 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x184>
100a590fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a59100:     	ldr	x8, [x8, #0x380]
100a59104:     	cmp	x22, x8
100a59108:     	b.eq	0x100a591e8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x224>
100a5910c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a59110:     	ldr	x8, [x8, #0x388]
100a59114:     	cmp	x22, x8
100a59118:     	b.eq	0x100a591e8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x224>
100a5911c:     	ldr	x8, [x22, #0x8]
100a59120:     	ldr	x9, [x8, #0x60]
100a59124:     	cbz	x9, 0x100a59150 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x18c>
100a59128:     	ldr	x9, [x9, #0x48]
100a5912c:     	cbz	x9, 0x100a59150 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x18c>
100a59130:     	mov	x0, x22
100a59134:     	blr	x9
100a59138:     	sxtw	x0, w0
100a5913c:     	cmp	x0, #0x0
100a59140:     	b.gt	0x100a59220 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x25c>
100a59144:     	b	0x100a59194 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x1d0>
100a59148:     	mov	x22, x26
100a5914c:     	b	0x100a59220 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x25c>
100a59150:     	ldr	x9, [x8, #0x70]
100a59154:     	cbz	x9, 0x100a59174 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x1b0>
100a59158:     	ldr	x9, [x9]
100a5915c:     	cbz	x9, 0x100a59174 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x1b0>
100a59160:     	mov	x0, x22
100a59164:     	blr	x9
100a59168:     	cmp	x0, #0x0
100a5916c:     	b.gt	0x100a59220 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x25c>
100a59170:     	b	0x100a59194 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x1d0>
100a59174:     	ldr	x8, [x8, #0x68]
100a59178:     	cbz	x8, 0x100a59220 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x25c>
100a5917c:     	ldr	x8, [x8]
100a59180:     	cbz	x8, 0x100a59220 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x25c>
100a59184:     	mov	x0, x22
100a59188:     	blr	x8
100a5918c:     	cmp	x0, #0x0
100a59190:     	b.gt	0x100a59220 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x25c>
100a59194:     	cbz	x0, 0x100a591e8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x224>
100a59198:     	ldr	q0, [x20, #0x60]
100a5919c:     	str	q0, [sp, #0x10]
100a591a0:     	ldr	x23, [x20, #0x70]
100a591a4:     	stp	xzr, xzr, [x20, #0x68]
100a591a8:     	str	xzr, [x20, #0x60]
100a591ac:     	ldr	x8, [x22]
100a591b0:     	subs	x8, x8, #0x1
100a591b4:     	str	x8, [x22]
100a591b8:     	b.ne	0x100a591cc <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x208>
100a591bc:     	ldr	x8, [x22, #0x8]
100a591c0:     	ldr	x8, [x8, #0x30]
100a591c4:     	mov	x0, x22
100a591c8:     	blr	x8
100a591cc:     	mov	x22, #0x0               ; =0
100a591d0:     	mov	w1, #0xb5               ; =181
100a591d4:     	cbnz	x23, 0x100a592e8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x324>
100a591d8:     	mov	x0, x21
100a591dc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a591e0:     	mov	x24, x0
100a591e4:     	b	0x100a59324 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x360>
100a591e8:     	ldr	x8, [x22]
100a591ec:     	subs	x8, x8, #0x1
100a591f0:     	str	x8, [x22]
100a591f4:     	b.ne	0x100a59208 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x244>
100a591f8:     	ldr	x8, [x22, #0x8]
100a591fc:     	ldr	x8, [x8, #0x30]
100a59200:     	mov	x0, x22
100a59204:     	blr	x8
100a59208:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a5920c:     	add	x8, x8, #0xf78
100a59210:     	ldr	x22, [x8, #0x48]
100a59214:     	ldr	x8, [x22]
100a59218:     	add	x8, x8, #0x1
100a5921c:     	str	x8, [x22]
100a59220:     	mov	x0, x22
100a59224:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a59228:     	mov	x23, x0
100a5922c:     	ldr	x8, [x22]
100a59230:     	subs	x8, x8, #0x1
100a59234:     	str	x8, [x22]
100a59238:     	b.eq	0x100a59244 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x280>
100a5923c:     	cbnz	x23, 0x100a59258 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x294>
100a59240:     	b	0x100a592c8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x304>
100a59244:     	ldr	x8, [x22, #0x8]
100a59248:     	ldr	x8, [x8, #0x30]
100a5924c:     	mov	x0, x22
100a59250:     	blr	x8
100a59254:     	cbz	x23, 0x100a592c8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x304>
100a59258:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5925c:     	ldr	x2, [x8, #0xf40]
100a59260:     	mov	x0, x20
100a59264:     	mov	x1, x23
100a59268:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5926c:     	mov	x24, x0
100a59270:     	ldr	x8, [x23]
100a59274:     	subs	x8, x8, #0x1
100a59278:     	str	x8, [x23]
100a5927c:     	b.eq	0x100a592b4 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x2f0>
100a59280:     	cbz	x24, 0x100a592c8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x304>
100a59284:     	mov	w8, #0xb5               ; =181
100a59288:     	str	w8, [x21, #0x28]
100a5928c:     	mov	x0, x20
100a59290:     	mov	x1, x24
100a59294:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a59298:     	mov	x22, x0
100a5929c:     	ldr	x8, [x24]
100a592a0:     	subs	x8, x8, #0x1
100a592a4:     	str	x8, [x24]
100a592a8:     	b.eq	0x100a594d8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x514>
100a592ac:     	cbnz	x22, 0x100a594ec <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x528>
100a592b0:     	b	0x100a592cc <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x308>
100a592b4:     	ldr	x8, [x23, #0x8]
100a592b8:     	ldr	x8, [x8, #0x30]
100a592bc:     	mov	x0, x23
100a592c0:     	blr	x8
100a592c4:     	cbnz	x24, 0x100a59284 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x2c0>
100a592c8:     	mov	x22, #0x0               ; =0
100a592cc:     	ldr	q0, [x20, #0x60]
100a592d0:     	str	q0, [sp, #0x10]
100a592d4:     	ldr	x23, [x20, #0x70]
100a592d8:     	str	xzr, [x20, #0x70]
100a592dc:     	mov	w1, #0xb5               ; =181
100a592e0:     	stp	xzr, xzr, [x20, #0x60]
100a592e4:     	cbz	x23, 0x100a591d8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x214>
100a592e8:     	ldr	x8, [x23, #0x18]
100a592ec:     	cmp	x8, x21
100a592f0:     	b.eq	0x100a59320 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x35c>
100a592f4:     	mov	x0, x21
100a592f8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a592fc:     	mov	x24, x0
100a59300:     	str	x23, [x0, #0x10]
100a59304:     	ldr	x8, [x23]
100a59308:     	cbnz	x8, 0x100a59324 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x360>
100a5930c:     	ldr	x8, [x23, #0x8]
100a59310:     	ldr	x8, [x8, #0x30]
100a59314:     	mov	x0, x23
100a59318:     	blr	x8
100a5931c:     	b	0x100a59324 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x360>
100a59320:     	mov	x24, x23
100a59324:     	stp	x19, x22, [sp]
100a59328:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a5932c:     	add	x1, x1, #0x9e6
100a59330:     	mov	x0, x21
100a59334:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a59338:     	ldr	x0, [x25, #0xdf8]
100a5933c:     	cmp	x21, x0
100a59340:     	b.ne	0x100a59364 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x3a0>
100a59344:     	ldr	x8, [x0]
100a59348:     	subs	x8, x8, #0x1
100a5934c:     	str	x8, [x0]
100a59350:     	b.ne	0x100a59360 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x39c>
100a59354:     	ldr	x8, [x0, #0x8]
100a59358:     	ldr	x8, [x8, #0x30]
100a5935c:     	blr	x8
100a59360:     	str	xzr, [x25, #0xdf8]
100a59364:     	ldr	x8, [x20, #0x38]
100a59368:     	ldr	x9, [x8, #0x8]
100a5936c:     	ldp	x21, x9, [x9, #0x28]
100a59370:     	str	x9, [x8, #0x8]
100a59374:     	mov	w8, #-0x1               ; =-1
100a59378:     	str	w8, [x21, #0x40]
100a5937c:     	ldr	x0, [x21, #0x10]
100a59380:     	cbz	x0, 0x100a59398 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x3d4>
100a59384:     	str	xzr, [x21, #0x10]
100a59388:     	ldr	x8, [x0]
100a5938c:     	subs	x8, x8, #0x1
100a59390:     	str	x8, [x0]
100a59394:     	b.eq	0x100a59494 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x4d0>
100a59398:     	ldr	x8, [x21]
100a5939c:     	subs	x8, x8, #0x1
100a593a0:     	str	x8, [x21]
100a593a4:     	b.ne	0x100a593b8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x3f4>
100a593a8:     	ldr	x8, [x21, #0x8]
100a593ac:     	ldr	x8, [x8, #0x30]
100a593b0:     	mov	x0, x21
100a593b4:     	blr	x8
100a593b8:     	str	xzr, [x21, #0x88]
100a593bc:     	cbz	x22, 0x100a593d0 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x40c>
100a593c0:     	ldr	x8, [x22]
100a593c4:     	subs	x8, x8, #0x1
100a593c8:     	str	x8, [x22]
100a593cc:     	b.eq	0x100a594b4 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x4f0>
100a593d0:     	ldr	x8, [x19]
100a593d4:     	subs	x8, x8, #0x1
100a593d8:     	str	x8, [x19]
100a593dc:     	b.ne	0x100a593f0 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x42c>
100a593e0:     	ldr	x8, [x19, #0x8]
100a593e4:     	ldr	x8, [x8, #0x30]
100a593e8:     	mov	x0, x19
100a593ec:     	blr	x8
100a593f0:     	ldp	x0, x21, [x20, #0x60]
100a593f4:     	ldr	x19, [x20, #0x70]
100a593f8:     	ldr	q0, [sp, #0x10]
100a593fc:     	str	q0, [x20, #0x60]
100a59400:     	str	x24, [x20, #0x70]
100a59404:     	cbz	x0, 0x100a59424 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x460>
100a59408:     	ldr	x8, [x0]
100a5940c:     	subs	x8, x8, #0x1
100a59410:     	str	x8, [x0]
100a59414:     	b.ne	0x100a59424 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x460>
100a59418:     	ldr	x8, [x0, #0x8]
100a5941c:     	ldr	x8, [x8, #0x30]
100a59420:     	blr	x8
100a59424:     	cbz	x21, 0x100a59448 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x484>
100a59428:     	ldr	x8, [x21]
100a5942c:     	subs	x8, x8, #0x1
100a59430:     	str	x8, [x21]
100a59434:     	b.ne	0x100a59448 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x484>
100a59438:     	ldr	x8, [x21, #0x8]
100a5943c:     	ldr	x8, [x8, #0x30]
100a59440:     	mov	x0, x21
100a59444:     	blr	x8
100a59448:     	mov	x0, #0x0                ; =0
100a5944c:     	cbz	x19, 0x100a59478 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x4b4>
100a59450:     	ldr	x8, [x19]
100a59454:     	subs	x8, x8, #0x1
100a59458:     	str	x8, [x19]
100a5945c:     	b.ne	0x100a59478 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x4b4>
100a59460:     	ldr	x8, [x19, #0x8]
100a59464:     	ldr	x8, [x8, #0x30]
100a59468:     	mov	x20, x0
100a5946c:     	mov	x0, x19
100a59470:     	blr	x8
100a59474:     	mov	x0, x20
100a59478:     	ldp	x29, x30, [sp, #0x60]
100a5947c:     	ldp	x20, x19, [sp, #0x50]
100a59480:     	ldp	x22, x21, [sp, #0x40]
100a59484:     	ldp	x24, x23, [sp, #0x30]
100a59488:     	ldp	x26, x25, [sp, #0x20]
100a5948c:     	add	sp, sp, #0x70
100a59490:     	ret
100a59494:     	ldr	x8, [x0, #0x8]
100a59498:     	ldr	x8, [x8, #0x30]
100a5949c:     	blr	x8
100a594a0:     	ldr	x8, [x21]
100a594a4:     	subs	x8, x8, #0x1
100a594a8:     	str	x8, [x21]
100a594ac:     	b.ne	0x100a593b8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x3f4>
100a594b0:     	b	0x100a593a8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x3e4>
100a594b4:     	ldr	x8, [x22, #0x8]
100a594b8:     	ldr	x8, [x8, #0x30]
100a594bc:     	mov	x0, x22
100a594c0:     	blr	x8
100a594c4:     	ldr	x8, [x19]
100a594c8:     	subs	x8, x8, #0x1
100a594cc:     	str	x8, [x19]
100a594d0:     	b.ne	0x100a593f0 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x42c>
100a594d4:     	b	0x100a593e0 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x41c>
100a594d8:     	ldr	x8, [x24, #0x8]
100a594dc:     	ldr	x8, [x8, #0x30]
100a594e0:     	mov	x0, x24
100a594e4:     	blr	x8
100a594e8:     	cbz	x22, 0x100a592cc <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x308>
100a594ec:     	cmp	x22, x26
100a594f0:     	b.eq	0x100a59574 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x5b0>
100a594f4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a594f8:     	ldr	x8, [x8, #0x380]
100a594fc:     	cmp	x22, x8
100a59500:     	b.eq	0x100a595ac <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x5e8>
100a59504:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a59508:     	ldr	x8, [x8, #0x388]
100a5950c:     	cmp	x22, x8
100a59510:     	b.eq	0x100a595ac <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x5e8>
100a59514:     	ldr	x8, [x22, #0x8]
100a59518:     	ldr	x9, [x8, #0x60]
100a5951c:     	cbz	x9, 0x100a59538 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x574>
100a59520:     	ldr	x9, [x9, #0x48]
100a59524:     	cbz	x9, 0x100a59538 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x574>
100a59528:     	mov	x0, x22
100a5952c:     	blr	x9
100a59530:     	sxtw	x0, w0
100a59534:     	b	0x100a5956c <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x5a8>
100a59538:     	ldr	x9, [x8, #0x70]
100a5953c:     	cbz	x9, 0x100a59554 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x590>
100a59540:     	ldr	x9, [x9]
100a59544:     	cbz	x9, 0x100a59554 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x590>
100a59548:     	mov	x0, x22
100a5954c:     	blr	x9
100a59550:     	b	0x100a5956c <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x5a8>
100a59554:     	ldr	x8, [x8, #0x68]
100a59558:     	cbz	x8, 0x100a59574 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x5b0>
100a5955c:     	ldr	x8, [x8]
100a59560:     	cbz	x8, 0x100a59574 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x5b0>
100a59564:     	mov	x0, x22
100a59568:     	blr	x8
100a5956c:     	cmp	x0, #0x0
100a59570:     	b.le	0x100a59588 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x5c4>
100a59574:     	mov	x0, x20
100a59578:     	mov	x1, x22
100a5957c:     	bl	0x10256cb54 <_OS_PATH_ABSPATH>
100a59580:     	cbnz	x0, 0x100a595c4 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x600>
100a59584:     	b	0x100a5958c <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x5c8>
100a59588:     	cbz	x0, 0x100a595ac <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x5e8>
100a5958c:     	ldr	q0, [x20, #0x60]
100a59590:     	str	q0, [sp, #0x10]
100a59594:     	ldr	x23, [x20, #0x70]
100a59598:     	str	xzr, [x20, #0x70]
100a5959c:     	mov	w1, #0xb6               ; =182
100a595a0:     	stp	xzr, xzr, [x20, #0x60]
100a595a4:     	cbnz	x23, 0x100a592e8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x324>
100a595a8:     	b	0x100a591d8 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x214>
100a595ac:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a595b0:     	add	x8, x8, #0xf78
100a595b4:     	ldr	x0, [x8, #0x48]
100a595b8:     	ldr	x8, [x0]
100a595bc:     	add	x8, x8, #0x1
100a595c0:     	str	x8, [x0]
100a595c4:     	ldr	x8, [x20, #0x38]
100a595c8:     	ldr	x9, [x8, #0x8]
100a595cc:     	ldp	x20, x9, [x9, #0x28]
100a595d0:     	str	x9, [x8, #0x8]
100a595d4:     	mov	w8, #-0x1               ; =-1
100a595d8:     	str	w8, [x20, #0x40]
100a595dc:     	ldr	x8, [x20, #0x10]
100a595e0:     	cbz	x8, 0x100a59610 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x64c>
100a595e4:     	str	xzr, [x20, #0x10]
100a595e8:     	ldr	x9, [x8]
100a595ec:     	subs	x9, x9, #0x1
100a595f0:     	str	x9, [x8]
100a595f4:     	b.ne	0x100a59610 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x64c>
100a595f8:     	ldr	x9, [x8, #0x8]
100a595fc:     	ldr	x9, [x9, #0x30]
100a59600:     	mov	x21, x0
100a59604:     	mov	x0, x8
100a59608:     	blr	x9
100a5960c:     	mov	x0, x21
100a59610:     	ldr	x8, [x20]
100a59614:     	subs	x8, x8, #0x1
100a59618:     	str	x8, [x20]
100a5961c:     	b.ne	0x100a59638 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x674>
100a59620:     	ldr	x8, [x20, #0x8]
100a59624:     	ldr	x8, [x8, #0x30]
100a59628:     	mov	x21, x0
100a5962c:     	mov	x0, x20
100a59630:     	blr	x8
100a59634:     	mov	x0, x21
100a59638:     	str	xzr, [x20, #0x88]
100a5963c:     	ldr	x8, [x22]
100a59640:     	subs	x8, x8, #0x1
100a59644:     	str	x8, [x22]
100a59648:     	b.ne	0x100a59450 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x48c>
100a5964c:     	ldr	x8, [x22, #0x8]
100a59650:     	ldr	x8, [x8, #0x30]
100a59654:     	mov	x20, x0
100a59658:     	mov	x0, x22
100a5965c:     	blr	x8
100a59660:     	mov	x0, x20
100a59664:     	b	0x100a59450 <_impl_backend$services$desktop_bridge_route_service$$$function__10__project_package_staging_dir+0x48c>

0000000100a59668 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages>:
100a59668:     	sub	sp, sp, #0x150
100a5966c:     	stp	x28, x27, [sp, #0xf0]
100a59670:     	stp	x26, x25, [sp, #0x100]
100a59674:     	stp	x24, x23, [sp, #0x110]
100a59678:     	stp	x22, x21, [sp, #0x120]
100a5967c:     	stp	x20, x19, [sp, #0x130]
100a59680:     	stp	x29, x30, [sp, #0x140]
100a59684:     	add	x29, sp, #0x140
100a59688:     	mov	x20, x0
100a5968c:     	ldr	x19, [x2]
100a59690:     	stp	xzr, xzr, [x29, #-0x80]
100a59694:     	stur	xzr, [x29, #-0x70]
100a59698:     	adrp	x26, 0x10260f000 <__MergedGlobals.122+0x600>
100a5969c:     	ldr	x22, [x26, #0xe00]
100a596a0:     	cbz	x22, 0x100a596e0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x78>
100a596a4:     	ldr	x8, [x22]
100a596a8:     	cmp	x8, #0x2
100a596ac:     	b.lt	0x100a596bc <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x54>
100a596b0:     	sub	x8, x8, #0x1
100a596b4:     	str	x8, [x22]
100a596b8:     	b	0x100a596e0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x78>
100a596bc:     	ldr	x9, [x22, #0x10]
100a596c0:     	cbz	x9, 0x100a59708 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xa0>
100a596c4:     	subs	x8, x8, #0x1
100a596c8:     	str	x8, [x22]
100a596cc:     	b.ne	0x100a596e0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x78>
100a596d0:     	ldr	x8, [x22, #0x8]
100a596d4:     	ldr	x8, [x8, #0x30]
100a596d8:     	mov	x0, x22
100a596dc:     	blr	x8
100a596e0:     	adrp	x21, 0x10260f000 <__MergedGlobals.122+0x600>
100a596e4:     	add	x21, x21, #0xd00
100a596e8:     	ldr	x1, [x21]
100a596ec:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a596f0:     	ldr	x2, [x8, #0xc10]
100a596f4:     	mov	x0, x20
100a596f8:     	mov	w3, #0x28               ; =40
100a596fc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a59700:     	mov	x22, x0
100a59704:     	str	x0, [x21, #0x100]
100a59708:     	ldr	x9, [x20, #0x38]
100a5970c:     	add	x10, x22, #0x58
100a59710:     	ldr	x8, [x9, #0x8]
100a59714:     	str	x8, [x22, #0x88]
100a59718:     	str	x10, [x9, #0x8]
100a5971c:     	cbz	x8, 0x100a59768 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x100>
100a59720:     	ldrb	w9, [x8, #0x45]
100a59724:     	cmp	w9, #0x1
100a59728:     	b.eq	0x100a59748 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xe0>
100a5972c:     	ldr	x9, [x8, #0x38]
100a59730:     	ldr	x10, [x8, #0x20]
100a59734:     	ldrsw	x11, [x10, #0xa8]
100a59738:     	add	x10, x10, x11, lsl #1
100a5973c:     	add	x10, x10, #0xb8
100a59740:     	cmp	x9, x10
100a59744:     	b.lo	0x100a59768 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x100>
100a59748:     	ldr	x9, [x22, #0x80]
100a5974c:     	cbz	x9, 0x100a59768 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x100>
100a59750:     	ldr	x8, [x8, #0x28]
100a59754:     	str	x8, [x9, #0x10]
100a59758:     	cbz	x8, 0x100a59768 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x100>
100a5975c:     	ldr	x9, [x8]
100a59760:     	add	x9, x9, #0x1
100a59764:     	str	x9, [x8]
100a59768:     	str	wzr, [x22, #0x40]
100a5976c:     	ldr	x8, [x22]
100a59770:     	add	x8, x8, #0x1
100a59774:     	str	x8, [x22]
100a59778:     	mov	w8, #0xb9               ; =185
100a5977c:     	str	w8, [x22, #0x28]
100a59780:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a59784:     	ldr	x2, [x8, #0xd0]
100a59788:     	mov	x0, x20
100a5978c:     	mov	x1, x19
100a59790:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a59794:     	mov	x21, x0
100a59798:     	cbz	x0, 0x100a597f8 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x190>
100a5979c:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a597a0:     	ldr	x23, [x23, #0x3a0]
100a597a4:     	cmp	x21, x23
100a597a8:     	b.eq	0x100a59868 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x200>
100a597ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a597b0:     	ldr	x8, [x8, #0x380]
100a597b4:     	cmp	x21, x8
100a597b8:     	b.eq	0x100a59c38 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x5d0>
100a597bc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a597c0:     	ldr	x8, [x8, #0x388]
100a597c4:     	cmp	x21, x8
100a597c8:     	b.eq	0x100a59c38 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x5d0>
100a597cc:     	ldr	x8, [x21, #0x8]
100a597d0:     	ldr	x9, [x8, #0x60]
100a597d4:     	cbz	x9, 0x100a59824 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1bc>
100a597d8:     	ldr	x9, [x9, #0x48]
100a597dc:     	cbz	x9, 0x100a59824 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1bc>
100a597e0:     	mov	x0, x21
100a597e4:     	blr	x9
100a597e8:     	sxtw	x0, w0
100a597ec:     	cmp	x0, #0x0
100a597f0:     	b.gt	0x100a59868 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x200>
100a597f4:     	b	0x100a598c8 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x260>
100a597f8:     	mov	x25, #0x0               ; =0
100a597fc:     	mov	x24, #0x0               ; =0
100a59800:     	mov	x23, #0x0               ; =0
100a59804:     	ldr	q0, [x20, #0x60]
100a59808:     	stur	q0, [x29, #-0x80]
100a5980c:     	ldr	x8, [x20, #0x70]
100a59810:     	stur	x8, [x29, #-0x70]
100a59814:     	stp	xzr, xzr, [x20, #0x68]
100a59818:     	str	xzr, [x20, #0x60]
100a5981c:     	mov	w1, #0xb9               ; =185
100a59820:     	b	0x100a5995c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x2f4>
100a59824:     	ldr	x9, [x8, #0x70]
100a59828:     	cbz	x9, 0x100a59848 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1e0>
100a5982c:     	ldr	x9, [x9]
100a59830:     	cbz	x9, 0x100a59848 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1e0>
100a59834:     	mov	x0, x21
100a59838:     	blr	x9
100a5983c:     	cmp	x0, #0x0
100a59840:     	b.gt	0x100a59868 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x200>
100a59844:     	b	0x100a598c8 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x260>
100a59848:     	ldr	x8, [x8, #0x68]
100a5984c:     	cbz	x8, 0x100a59868 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x200>
100a59850:     	ldr	x8, [x8]
100a59854:     	cbz	x8, 0x100a59868 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x200>
100a59858:     	mov	x0, x21
100a5985c:     	blr	x8
100a59860:     	cmp	x0, #0x0
100a59864:     	b.le	0x100a598c8 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x260>
100a59868:     	mov	x0, x20
100a5986c:     	mov	x1, x21
100a59870:     	bl	0x10256c95c <_OS_PATH_FILE_ISDIR>
100a59874:     	cbz	x0, 0x100a59934 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x2cc>
100a59878:     	cmp	x0, x23
100a5987c:     	b.eq	0x100a59c14 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x5ac>
100a59880:     	mov	w23, #0x0               ; =0
100a59884:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a59888:     	ldr	x8, [x8, #0x380]
100a5988c:     	cmp	x0, x8
100a59890:     	b.eq	0x100a59918 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x2b0>
100a59894:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a59898:     	ldr	x8, [x8, #0x388]
100a5989c:     	cmp	x0, x8
100a598a0:     	b.eq	0x100a59918 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x2b0>
100a598a4:     	ldr	x8, [x0, #0x8]
100a598a8:     	ldr	x9, [x8, #0x60]
100a598ac:     	cbz	x9, 0x100a598d0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x268>
100a598b0:     	ldr	x9, [x9, #0x48]
100a598b4:     	cbz	x9, 0x100a598d0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x268>
100a598b8:     	mov	x24, x0
100a598bc:     	blr	x9
100a598c0:     	sxtw	x0, w0
100a598c4:     	b	0x100a59904 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x29c>
100a598c8:     	cbnz	x0, 0x100a59934 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x2cc>
100a598cc:     	b	0x100a59c38 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x5d0>
100a598d0:     	ldr	x9, [x8, #0x70]
100a598d4:     	cbz	x9, 0x100a598ec <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x284>
100a598d8:     	ldr	x9, [x9]
100a598dc:     	cbz	x9, 0x100a598ec <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x284>
100a598e0:     	mov	x24, x0
100a598e4:     	blr	x9
100a598e8:     	b	0x100a59904 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x29c>
100a598ec:     	ldr	x8, [x8, #0x68]
100a598f0:     	cbz	x8, 0x100a59c14 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x5ac>
100a598f4:     	ldr	x8, [x8]
100a598f8:     	cbz	x8, 0x100a59c14 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x5ac>
100a598fc:     	mov	x24, x0
100a59900:     	blr	x8
100a59904:     	mov	w8, #0x1                ; =1
100a59908:     	cmp	x0, #0x0
100a5990c:     	csetm	w9, ne
100a59910:     	csel	w23, w8, w9, gt
100a59914:     	mov	x0, x24
100a59918:     	ldr	x8, [x0]
100a5991c:     	subs	x8, x8, #0x1
100a59920:     	str	x8, [x0]
100a59924:     	b.eq	0x100a59c28 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x5c0>
100a59928:     	cbz	w23, 0x100a59c38 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x5d0>
100a5992c:     	cmn	w23, #0x1
100a59930:     	b.ne	0x100a59d58 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x6f0>
100a59934:     	mov	x25, #0x0               ; =0
100a59938:     	mov	x24, #0x0               ; =0
100a5993c:     	mov	x23, #0x0               ; =0
100a59940:     	ldr	q0, [x20, #0x60]
100a59944:     	stur	q0, [x29, #-0x80]
100a59948:     	ldr	x8, [x20, #0x70]
100a5994c:     	stur	x8, [x29, #-0x70]
100a59950:     	stp	xzr, xzr, [x20, #0x68]
100a59954:     	str	xzr, [x20, #0x60]
100a59958:     	mov	w1, #0xba               ; =186
100a5995c:     	ldur	x27, [x29, #-0x70]
100a59960:     	cbz	x27, 0x100a59994 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x32c>
100a59964:     	ldr	x8, [x27, #0x18]
100a59968:     	cmp	x8, x22
100a5996c:     	b.eq	0x100a599d0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x368>
100a59970:     	mov	x0, x22
100a59974:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a59978:     	str	x27, [x0, #0x10]
100a5997c:     	ldr	x8, [x27]
100a59980:     	add	x8, x8, #0x1
100a59984:     	str	x8, [x27]
100a59988:     	ldur	x8, [x29, #-0x70]
100a5998c:     	cbnz	x8, 0x100a599a4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x33c>
100a59990:     	b	0x100a599cc <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x364>
100a59994:     	mov	x0, x22
100a59998:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5999c:     	ldur	x8, [x29, #-0x70]
100a599a0:     	cbz	x8, 0x100a599cc <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x364>
100a599a4:     	ldr	x9, [x8]
100a599a8:     	subs	x9, x9, #0x1
100a599ac:     	str	x9, [x8]
100a599b0:     	b.ne	0x100a599cc <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x364>
100a599b4:     	ldr	x9, [x8, #0x8]
100a599b8:     	ldr	x9, [x9, #0x30]
100a599bc:     	mov	x27, x0
100a599c0:     	mov	x0, x8
100a599c4:     	blr	x9
100a599c8:     	mov	x0, x27
100a599cc:     	stur	x0, [x29, #-0x70]
100a599d0:     	stp	x24, x25, [sp, #0x18]
100a599d4:     	stp	x21, x23, [sp, #0x8]
100a599d8:     	str	x19, [sp]
100a599dc:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a599e0:     	add	x1, x1, #0xbcc
100a599e4:     	mov	x0, x22
100a599e8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a599ec:     	ldr	x0, [x26, #0xe00]
100a599f0:     	cmp	x22, x0
100a599f4:     	b.ne	0x100a59a18 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x3b0>
100a599f8:     	ldr	x8, [x0]
100a599fc:     	subs	x8, x8, #0x1
100a59a00:     	str	x8, [x0]
100a59a04:     	b.ne	0x100a59a14 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x3ac>
100a59a08:     	ldr	x8, [x0, #0x8]
100a59a0c:     	ldr	x8, [x8, #0x30]
100a59a10:     	blr	x8
100a59a14:     	str	xzr, [x26, #0xe00]
100a59a18:     	ldr	x8, [x20, #0x38]
100a59a1c:     	ldr	x9, [x8, #0x8]
100a59a20:     	ldp	x22, x9, [x9, #0x28]
100a59a24:     	str	x9, [x8, #0x8]
100a59a28:     	mov	w8, #-0x1               ; =-1
100a59a2c:     	str	w8, [x22, #0x40]
100a59a30:     	ldr	x0, [x22, #0x10]
100a59a34:     	cbz	x0, 0x100a59a4c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x3e4>
100a59a38:     	str	xzr, [x22, #0x10]
100a59a3c:     	ldr	x8, [x0]
100a59a40:     	subs	x8, x8, #0x1
100a59a44:     	str	x8, [x0]
100a59a48:     	b.eq	0x100a59bf4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x58c>
100a59a4c:     	ldr	x8, [x22]
100a59a50:     	subs	x8, x8, #0x1
100a59a54:     	str	x8, [x22]
100a59a58:     	b.ne	0x100a59a6c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x404>
100a59a5c:     	ldr	x8, [x22, #0x8]
100a59a60:     	ldr	x8, [x8, #0x30]
100a59a64:     	mov	x0, x22
100a59a68:     	blr	x8
100a59a6c:     	str	xzr, [x22, #0x88]
100a59a70:     	ldur	q0, [x29, #-0x80]
100a59a74:     	str	q0, [sp, #0x40]
100a59a78:     	ldur	x8, [x29, #-0x70]
100a59a7c:     	str	x8, [sp, #0x50]
100a59a80:     	stp	xzr, xzr, [x29, #-0x80]
100a59a84:     	stur	xzr, [x29, #-0x70]
100a59a88:     	cbz	x21, 0x100a59aac <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x444>
100a59a8c:     	ldr	x8, [x21]
100a59a90:     	subs	x8, x8, #0x1
100a59a94:     	str	x8, [x21]
100a59a98:     	b.ne	0x100a59aac <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x444>
100a59a9c:     	ldr	x8, [x21, #0x8]
100a59aa0:     	ldr	x8, [x8, #0x30]
100a59aa4:     	mov	x0, x21
100a59aa8:     	blr	x8
100a59aac:     	cbz	x23, 0x100a59ad0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x468>
100a59ab0:     	ldr	x8, [x23]
100a59ab4:     	subs	x8, x8, #0x1
100a59ab8:     	str	x8, [x23]
100a59abc:     	b.ne	0x100a59ad0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x468>
100a59ac0:     	ldr	x8, [x23, #0x8]
100a59ac4:     	ldr	x8, [x8, #0x30]
100a59ac8:     	mov	x0, x23
100a59acc:     	blr	x8
100a59ad0:     	cbz	x24, 0x100a59af4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x48c>
100a59ad4:     	ldr	x8, [x24]
100a59ad8:     	subs	x8, x8, #0x1
100a59adc:     	str	x8, [x24]
100a59ae0:     	b.ne	0x100a59af4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x48c>
100a59ae4:     	ldr	x8, [x24, #0x8]
100a59ae8:     	ldr	x8, [x8, #0x30]
100a59aec:     	mov	x0, x24
100a59af0:     	blr	x8
100a59af4:     	cbz	x25, 0x100a59b18 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x4b0>
100a59af8:     	ldr	x8, [x25]
100a59afc:     	subs	x8, x8, #0x1
100a59b00:     	str	x8, [x25]
100a59b04:     	b.ne	0x100a59b18 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x4b0>
100a59b08:     	ldr	x8, [x25, #0x8]
100a59b0c:     	ldr	x8, [x8, #0x30]
100a59b10:     	mov	x0, x25
100a59b14:     	blr	x8
100a59b18:     	ldr	q0, [sp, #0x40]
100a59b1c:     	stur	q0, [x29, #-0x80]
100a59b20:     	ldr	x8, [sp, #0x50]
100a59b24:     	stur	x8, [x29, #-0x70]
100a59b28:     	ldr	x8, [x19]
100a59b2c:     	subs	x8, x8, #0x1
100a59b30:     	str	x8, [x19]
100a59b34:     	b.ne	0x100a59b48 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x4e0>
100a59b38:     	ldr	x8, [x19, #0x8]
100a59b3c:     	ldr	x8, [x8, #0x30]
100a59b40:     	mov	x0, x19
100a59b44:     	blr	x8
100a59b48:     	ldur	x8, [x29, #-0x70]
100a59b4c:     	ldp	x0, x21, [x20, #0x60]
100a59b50:     	ldr	x19, [x20, #0x70]
100a59b54:     	ldur	q0, [x29, #-0x80]
100a59b58:     	str	q0, [x20, #0x60]
100a59b5c:     	str	x8, [x20, #0x70]
100a59b60:     	cbz	x0, 0x100a59b80 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x518>
100a59b64:     	ldr	x8, [x0]
100a59b68:     	subs	x8, x8, #0x1
100a59b6c:     	str	x8, [x0]
100a59b70:     	b.ne	0x100a59b80 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x518>
100a59b74:     	ldr	x8, [x0, #0x8]
100a59b78:     	ldr	x8, [x8, #0x30]
100a59b7c:     	blr	x8
100a59b80:     	cbz	x21, 0x100a59ba4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x53c>
100a59b84:     	ldr	x8, [x21]
100a59b88:     	subs	x8, x8, #0x1
100a59b8c:     	str	x8, [x21]
100a59b90:     	b.ne	0x100a59ba4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x53c>
100a59b94:     	ldr	x8, [x21, #0x8]
100a59b98:     	ldr	x8, [x8, #0x30]
100a59b9c:     	mov	x0, x21
100a59ba0:     	blr	x8
100a59ba4:     	mov	x0, #0x0                ; =0
100a59ba8:     	cbz	x19, 0x100a59bd4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x56c>
100a59bac:     	ldr	x8, [x19]
100a59bb0:     	subs	x8, x8, #0x1
100a59bb4:     	str	x8, [x19]
100a59bb8:     	b.ne	0x100a59bd4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x56c>
100a59bbc:     	ldr	x8, [x19, #0x8]
100a59bc0:     	ldr	x8, [x8, #0x30]
100a59bc4:     	mov	x20, x0
100a59bc8:     	mov	x0, x19
100a59bcc:     	blr	x8
100a59bd0:     	mov	x0, x20
100a59bd4:     	ldp	x29, x30, [sp, #0x140]
100a59bd8:     	ldp	x20, x19, [sp, #0x130]
100a59bdc:     	ldp	x22, x21, [sp, #0x120]
100a59be0:     	ldp	x24, x23, [sp, #0x110]
100a59be4:     	ldp	x26, x25, [sp, #0x100]
100a59be8:     	ldp	x28, x27, [sp, #0xf0]
100a59bec:     	add	sp, sp, #0x150
100a59bf0:     	ret
100a59bf4:     	ldr	x8, [x0, #0x8]
100a59bf8:     	ldr	x8, [x8, #0x30]
100a59bfc:     	blr	x8
100a59c00:     	ldr	x8, [x22]
100a59c04:     	subs	x8, x8, #0x1
100a59c08:     	str	x8, [x22]
100a59c0c:     	b.ne	0x100a59a6c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x404>
100a59c10:     	b	0x100a59a5c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x3f4>
100a59c14:     	mov	w23, #0x1               ; =1
100a59c18:     	ldr	x8, [x0]
100a59c1c:     	subs	x8, x8, #0x1
100a59c20:     	str	x8, [x0]
100a59c24:     	b.ne	0x100a59928 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x2c0>
100a59c28:     	ldr	x8, [x0, #0x8]
100a59c2c:     	ldr	x8, [x8, #0x30]
100a59c30:     	blr	x8
100a59c34:     	cbnz	w23, 0x100a5992c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x2c4>
100a59c38:     	mov	x23, #0x0               ; =0
100a59c3c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a59c40:     	ldr	x8, [x8, #0x388]
100a59c44:     	ldr	x9, [x8]
100a59c48:     	add	x9, x9, #0x1
100a59c4c:     	str	x9, [x8]
100a59c50:     	ldr	x8, [x20, #0x38]
100a59c54:     	ldr	x9, [x8, #0x8]
100a59c58:     	ldp	x20, x9, [x9, #0x28]
100a59c5c:     	str	x9, [x8, #0x8]
100a59c60:     	mov	w8, #-0x1               ; =-1
100a59c64:     	str	w8, [x20, #0x40]
100a59c68:     	ldr	x0, [x20, #0x10]
100a59c6c:     	cbz	x0, 0x100a59c84 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x61c>
100a59c70:     	str	xzr, [x20, #0x10]
100a59c74:     	ldr	x8, [x0]
100a59c78:     	subs	x8, x8, #0x1
100a59c7c:     	str	x8, [x0]
100a59c80:     	b.eq	0x100a59da4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x73c>
100a59c84:     	ldr	x8, [x20]
100a59c88:     	subs	x8, x8, #0x1
100a59c8c:     	str	x8, [x20]
100a59c90:     	b.ne	0x100a59ca4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x63c>
100a59c94:     	ldr	x8, [x20, #0x8]
100a59c98:     	ldr	x8, [x8, #0x30]
100a59c9c:     	mov	x0, x20
100a59ca0:     	blr	x8
100a59ca4:     	mov	x25, #0x0               ; =0
100a59ca8:     	mov	x24, #0x0               ; =0
100a59cac:     	str	xzr, [x20, #0x88]
100a59cb0:     	ldr	x8, [x21]
100a59cb4:     	subs	x8, x8, #0x1
100a59cb8:     	str	x8, [x21]
100a59cbc:     	b.ne	0x100a59cd0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x668>
100a59cc0:     	ldr	x8, [x21, #0x8]
100a59cc4:     	ldr	x8, [x8, #0x30]
100a59cc8:     	mov	x0, x21
100a59ccc:     	blr	x8
100a59cd0:     	cbz	x23, 0x100a59cf4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x68c>
100a59cd4:     	ldr	x8, [x23]
100a59cd8:     	subs	x8, x8, #0x1
100a59cdc:     	str	x8, [x23]
100a59ce0:     	b.ne	0x100a59cf4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x68c>
100a59ce4:     	ldr	x8, [x23, #0x8]
100a59ce8:     	ldr	x8, [x8, #0x30]
100a59cec:     	mov	x0, x23
100a59cf0:     	blr	x8
100a59cf4:     	cbz	x24, 0x100a59d18 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x6b0>
100a59cf8:     	ldr	x8, [x24]
100a59cfc:     	subs	x8, x8, #0x1
100a59d00:     	str	x8, [x24]
100a59d04:     	b.ne	0x100a59d18 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x6b0>
100a59d08:     	ldr	x8, [x24, #0x8]
100a59d0c:     	ldr	x8, [x8, #0x30]
100a59d10:     	mov	x0, x24
100a59d14:     	blr	x8
100a59d18:     	cbz	x25, 0x100a59d3c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x6d4>
100a59d1c:     	ldr	x8, [x25]
100a59d20:     	subs	x8, x8, #0x1
100a59d24:     	str	x8, [x25]
100a59d28:     	b.ne	0x100a59d3c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x6d4>
100a59d2c:     	ldr	x8, [x25, #0x8]
100a59d30:     	ldr	x8, [x8, #0x30]
100a59d34:     	mov	x0, x25
100a59d38:     	blr	x8
100a59d3c:     	ldr	x8, [x19]
100a59d40:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a59d44:     	ldr	x0, [x0, #0x388]
100a59d48:     	subs	x8, x8, #0x1
100a59d4c:     	str	x8, [x19]
100a59d50:     	b.ne	0x100a59bd4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x56c>
100a59d54:     	b	0x100a59bbc <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x554>
100a59d58:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a59d5c:     	ldr	x0, [x8, #0xc18]
100a59d60:     	ldr	x23, [x0, #0x20]
100a59d64:     	ldrb	w8, [x23, #0xa]
100a59d68:     	cbz	w8, 0x100a5acd8 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1670>
100a59d6c:     	ldr	w8, [x23, #0xc]
100a59d70:     	cbnz	w8, 0x100a59d88 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x720>
100a59d74:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a59d78:     	ldr	w8, [x9, #0xc94]
100a59d7c:     	add	w10, w8, #0x1
100a59d80:     	str	w10, [x9, #0xc94]
100a59d84:     	str	w8, [x23, #0xc]
100a59d88:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a59d8c:     	ldr	w10, [x9, #0xcb0]
100a59d90:     	cmp	w8, w10
100a59d94:     	b.ne	0x100a59dc4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x75c>
100a59d98:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a59d9c:     	ldr	x0, [x8, #0xe08]
100a59da0:     	b	0x100a59de4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x77c>
100a59da4:     	ldr	x8, [x0, #0x8]
100a59da8:     	ldr	x8, [x8, #0x30]
100a59dac:     	blr	x8
100a59db0:     	ldr	x8, [x20]
100a59db4:     	subs	x8, x8, #0x1
100a59db8:     	str	x8, [x20]
100a59dbc:     	b.ne	0x100a59ca4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x63c>
100a59dc0:     	b	0x100a59c94 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x62c>
100a59dc4:     	str	w8, [x9, #0xcb0]
100a59dc8:     	adrp	x24, 0x10260f000 <__MergedGlobals.122+0x600>
100a59dcc:     	add	x24, x24, #0xe08
100a59dd0:     	ldr	x1, [x24, #0x2d0]
100a59dd4:     	ldr	x2, [x1, #0x18]
100a59dd8:     	mov	x0, x23
100a59ddc:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a59de0:     	str	x0, [x24]
100a59de4:     	tbnz	x0, #0x3f, 0x100a5ad18 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x16b0>
100a59de8:     	ldrb	w8, [x23, #0x9]
100a59dec:     	mov	w9, #0x1                ; =1
100a59df0:     	lsl	x8, x9, x8
100a59df4:     	add	x8, x23, x8
100a59df8:     	add	x24, x8, #0x20
100a59dfc:     	add	x8, x24, x0, lsl #4
100a59e00:     	ldr	x1, [x8, #0x8]
100a59e04:     	cbz	x1, 0x100a5acec <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1684>
100a59e08:     	mov	w8, #0xbc               ; =188
100a59e0c:     	str	w8, [x22, #0x28]
100a59e10:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a59e14:     	ldr	x2, [x8, #0xd8]
100a59e18:     	mov	x0, x20
100a59e1c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a59e20:     	mov	x24, x0
100a59e24:     	cbz	x0, 0x100a59f1c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x8b4>
100a59e28:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a59e2c:     	ldr	x2, [x8, #0xe0]
100a59e30:     	mov	x0, x20
100a59e34:     	mov	x1, x19
100a59e38:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a59e3c:     	cbz	x0, 0x100a59f28 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x8c0>
100a59e40:     	mov	x25, x0
100a59e44:     	mov	x0, x24
100a59e48:     	mov	x1, x25
100a59e4c:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
100a59e50:     	mov	x23, x0
100a59e54:     	ldr	x8, [x24]
100a59e58:     	subs	x8, x8, #0x1
100a59e5c:     	str	x8, [x24]
100a59e60:     	b.eq	0x100a5a064 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x9fc>
100a59e64:     	ldr	x8, [x25]
100a59e68:     	subs	x8, x8, #0x1
100a59e6c:     	str	x8, [x25]
100a59e70:     	b.eq	0x100a5a084 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xa1c>
100a59e74:     	cbz	x23, 0x100a5a098 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xa30>
100a59e78:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100a59e7c:     	mov	x1, x0
100a59e80:     	mov	w8, #0xbe               ; =190
100a59e84:     	str	w8, [x22, #0x28]
100a59e88:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a59e8c:     	ldr	x2, [x8, #0xe8]
100a59e90:     	mov	x0, x20
100a59e94:     	mov	x3, x21
100a59e98:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a59e9c:     	cbz	x0, 0x100a59f64 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x8fc>
100a59ea0:     	mov	x25, x0
100a59ea4:     	mov	x0, x20
100a59ea8:     	mov	x1, x25
100a59eac:     	bl	0x102412794 <_MAKE_LIST>
100a59eb0:     	mov	x24, x0
100a59eb4:     	ldr	x8, [x25]
100a59eb8:     	subs	x8, x8, #0x1
100a59ebc:     	str	x8, [x25]
100a59ec0:     	b.ne	0x100a59ed4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x86c>
100a59ec4:     	ldr	x8, [x25, #0x8]
100a59ec8:     	ldr	x8, [x8, #0x30]
100a59ecc:     	mov	x0, x25
100a59ed0:     	blr	x8
100a59ed4:     	cbz	x24, 0x100a59f64 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x8fc>
100a59ed8:     	ldr	x8, [x24, #0x8]
100a59edc:     	ldr	x8, [x8, #0xd8]
100a59ee0:     	cbz	x8, 0x100a5a154 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xaec>
100a59ee4:     	mov	x0, x24
100a59ee8:     	blr	x8
100a59eec:     	cbz	x0, 0x100a5abe4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x157c>
100a59ef0:     	ldr	x8, [x0, #0x8]
100a59ef4:     	ldr	x8, [x8, #0xe0]
100a59ef8:     	cbz	x8, 0x100a59f10 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x8a8>
100a59efc:     	adrp	x9, 0x1025d3000 <_module_requests$packages>
100a59f00:     	add	x9, x9, #0x498
100a59f04:     	ldr	x9, [x9]
100a59f08:     	cmp	x9, x8
100a59f0c:     	b.ne	0x100a5a218 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xbb0>
100a59f10:     	add	x1, x0, #0x8
100a59f14:     	bl	0x1024b15a8 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages.cold.2>
100a59f18:     	b	0x100a5abe4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x157c>
100a59f1c:     	mov	x25, #0x0               ; =0
100a59f20:     	mov	x23, #0x0               ; =0
100a59f24:     	b	0x100a5a0a0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xa38>
100a59f28:     	ldr	q0, [x20, #0x60]
100a59f2c:     	stur	q0, [x29, #-0x80]
100a59f30:     	ldr	x8, [x20, #0x70]
100a59f34:     	stur	x8, [x29, #-0x70]
100a59f38:     	stp	xzr, xzr, [x20, #0x68]
100a59f3c:     	str	xzr, [x20, #0x60]
100a59f40:     	ldr	x8, [x24]
100a59f44:     	subs	x8, x8, #0x1
100a59f48:     	str	x8, [x24]
100a59f4c:     	b.ne	0x100a5ad2c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x16c4>
100a59f50:     	ldr	x8, [x24, #0x8]
100a59f54:     	ldr	x8, [x8, #0x30]
100a59f58:     	mov	x0, x24
100a59f5c:     	blr	x8
100a59f60:     	b	0x100a5ad2c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x16c4>
100a59f64:     	ldr	q0, [x20, #0x60]
100a59f68:     	stur	q0, [x29, #-0x80]
100a59f6c:     	ldr	x8, [x20, #0x70]
100a59f70:     	stp	xzr, xzr, [x20, #0x68]
100a59f74:     	str	xzr, [x20, #0x60]
100a59f78:     	str	x8, [sp, #0xb0]
100a59f7c:     	ldur	q0, [x29, #-0x80]
100a59f80:     	str	q0, [sp, #0xa0]
100a59f84:     	stp	xzr, xzr, [x29, #-0x78]
100a59f88:     	stur	xzr, [x29, #-0x80]
100a59f8c:     	ldr	x24, [x20, #0x140]
100a59f90:     	cbz	x24, 0x100a59fa0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x938>
100a59f94:     	ldr	x8, [x24]
100a59f98:     	add	x8, x8, #0x1
100a59f9c:     	str	x8, [x24]
100a59fa0:     	ldr	x25, [sp, #0xb0]
100a59fa4:     	mov	x0, x22
100a59fa8:     	mov	w1, #0xbe               ; =190
100a59fac:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a59fb0:     	cbz	x25, 0x100a59fc4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x95c>
100a59fb4:     	str	x25, [x0, #0x10]
100a59fb8:     	ldr	x8, [x25]
100a59fbc:     	add	x8, x8, #0x1
100a59fc0:     	str	x8, [x25]
100a59fc4:     	ldr	x8, [sp, #0xb0]
100a59fc8:     	cbz	x8, 0x100a59ff4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x98c>
100a59fcc:     	ldr	x9, [x8]
100a59fd0:     	subs	x9, x9, #0x1
100a59fd4:     	str	x9, [x8]
100a59fd8:     	b.ne	0x100a59ff4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x98c>
100a59fdc:     	ldr	x9, [x8, #0x8]
100a59fe0:     	ldr	x9, [x9, #0x30]
100a59fe4:     	mov	x25, x0
100a59fe8:     	mov	x0, x8
100a59fec:     	blr	x9
100a59ff0:     	mov	x0, x25
100a59ff4:     	str	x0, [sp, #0xb0]
100a59ff8:     	add	x1, sp, #0xa0
100a59ffc:     	mov	x0, x20
100a5a000:     	bl	0x100a52df8 <_PUBLISH_CURRENT_EXCEPTION>
100a5a004:     	ldr	x8, [x20, #0x140]
100a5a008:     	ldr	x1, [x8, #0x8]
100a5a00c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5a010:     	ldr	x8, [x8, #0x160]
100a5a014:     	ldr	x2, [x8]
100a5a018:     	mov	x0, x20
100a5a01c:     	bl	0x100a52f38 <_EXCEPTION_MATCH_BOOL>
100a5a020:     	cbz	w0, 0x100a5a0c0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xa58>
100a5a024:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5a028:     	ldr	x8, [x8, #0x388]
100a5a02c:     	ldr	x9, [x8]
100a5a030:     	add	x9, x9, #0x1
100a5a034:     	str	x9, [x8]
100a5a038:     	ldr	x0, [x20, #0x140]
100a5a03c:     	str	x24, [x20, #0x140]
100a5a040:     	cbz	x0, 0x100a59c50 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x5e8>
100a5a044:     	ldr	x8, [x0]
100a5a048:     	subs	x8, x8, #0x1
100a5a04c:     	str	x8, [x0]
100a5a050:     	b.ne	0x100a59c50 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x5e8>
100a5a054:     	ldr	x8, [x0, #0x8]
100a5a058:     	ldr	x8, [x8, #0x30]
100a5a05c:     	blr	x8
100a5a060:     	b	0x100a59c50 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x5e8>
100a5a064:     	ldr	x8, [x24, #0x8]
100a5a068:     	ldr	x8, [x8, #0x30]
100a5a06c:     	mov	x0, x24
100a5a070:     	blr	x8
100a5a074:     	ldr	x8, [x25]
100a5a078:     	subs	x8, x8, #0x1
100a5a07c:     	str	x8, [x25]
100a5a080:     	b.ne	0x100a59e74 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x80c>
100a5a084:     	ldr	x8, [x25, #0x8]
100a5a088:     	ldr	x8, [x8, #0x30]
100a5a08c:     	mov	x0, x25
100a5a090:     	blr	x8
100a5a094:     	cbnz	x23, 0x100a59e78 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x810>
100a5a098:     	mov	x25, #0x0               ; =0
100a5a09c:     	mov	x24, #0x0               ; =0
100a5a0a0:     	ldr	q0, [x20, #0x60]
100a5a0a4:     	stur	q0, [x29, #-0x80]
100a5a0a8:     	ldr	x8, [x20, #0x70]
100a5a0ac:     	stur	x8, [x29, #-0x70]
100a5a0b0:     	stp	xzr, xzr, [x20, #0x68]
100a5a0b4:     	str	xzr, [x20, #0x60]
100a5a0b8:     	mov	w1, #0xbc               ; =188
100a5a0bc:     	b	0x100a5995c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x2f4>
100a5a0c0:     	sub	x1, x29, #0x80
100a5a0c4:     	mov	x0, x20
100a5a0c8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a5a0cc:     	tbz	w0, #0x0, 0x100a5ad5c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x16f4>
100a5a0d0:     	mov	w1, #0x0                ; =0
100a5a0d4:     	ldur	x8, [x29, #-0x70]
100a5a0d8:     	cbz	x8, 0x100a5a0f0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xa88>
100a5a0dc:     	ldr	x9, [x8, #0x18]
100a5a0e0:     	cmp	x9, x22
100a5a0e4:     	b.ne	0x100a5a0f0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xa88>
100a5a0e8:     	ldr	w8, [x8, #0x24]
100a5a0ec:     	str	w8, [x22, #0x28]
100a5a0f0:     	ldur	q0, [x29, #-0x80]
100a5a0f4:     	str	q0, [sp, #0x80]
100a5a0f8:     	ldur	x8, [x29, #-0x70]
100a5a0fc:     	str	x8, [sp, #0x90]
100a5a100:     	stp	xzr, xzr, [x29, #-0x78]
100a5a104:     	stur	xzr, [x29, #-0x80]
100a5a108:     	ldr	x0, [x20, #0x140]
100a5a10c:     	str	x24, [x20, #0x140]
100a5a110:     	cbz	x0, 0x100a5a138 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xad0>
100a5a114:     	ldr	x8, [x0]
100a5a118:     	subs	x8, x8, #0x1
100a5a11c:     	str	x8, [x0]
100a5a120:     	b.ne	0x100a5a138 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xad0>
100a5a124:     	ldr	x8, [x0, #0x8]
100a5a128:     	ldr	x8, [x8, #0x30]
100a5a12c:     	mov	x24, x1
100a5a130:     	blr	x8
100a5a134:     	mov	x1, x24
100a5a138:     	mov	x25, #0x0               ; =0
100a5a13c:     	mov	x24, #0x0               ; =0
100a5a140:     	ldr	q0, [sp, #0x80]
100a5a144:     	stur	q0, [x29, #-0x80]
100a5a148:     	ldr	x8, [sp, #0x90]
100a5a14c:     	stur	x8, [x29, #-0x70]
100a5a150:     	b	0x100a5995c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x2f4>
100a5a154:     	mov	x0, x24
100a5a158:     	bl	0x102592d54 <dyld_stub_binder+0x102592d54>
100a5a15c:     	cbz	w0, 0x100a5abd4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x156c>
100a5a160:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5a164:     	ldr	x25, [x25, #0x288]
100a5a168:     	ldr	x8, [x25, #0xa8]
100a5a16c:     	lsr	x9, x8, #10
100a5a170:     	and	x9, x9, #0x10
100a5a174:     	and	x8, x8, #0x10
100a5a178:     	add	x27, x9, x8
100a5a17c:     	ldr	x8, [x25, #0x20]
100a5a180:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
100a5a184:     	add	x9, x9, #0x308
100a5a188:     	ldr	x9, [x9]
100a5a18c:     	add	x1, x27, x8
100a5a190:     	mov	x0, #0x0                ; =0
100a5a194:     	blr	x9
100a5a198:     	add	x27, x0, x27
100a5a19c:     	stp	xzr, xzr, [x0]
100a5a1a0:     	mov	x0, x27
100a5a1a4:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
100a5a1a8:     	mov	x0, x27
100a5a1ac:     	str	x25, [x27, #0x8]
100a5a1b0:     	ldrb	w8, [x25, #0xa9]
100a5a1b4:     	tbz	w8, #0x1, 0x100a5a1c4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xb5c>
100a5a1b8:     	ldr	x8, [x25]
100a5a1bc:     	add	x8, x8, #0x1
100a5a1c0:     	str	x8, [x25]
100a5a1c4:     	mov	w8, #0x1                ; =1
100a5a1c8:     	str	x8, [x0]
100a5a1cc:     	str	xzr, [x0, #0x10]
100a5a1d0:     	ldr	x8, [x24]
100a5a1d4:     	add	x8, x8, #0x1
100a5a1d8:     	str	x8, [x24]
100a5a1dc:     	str	x24, [x0, #0x18]
100a5a1e0:     	sub	x8, x0, #0x10
100a5a1e4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5a1e8:     	ldr	x9, [x9, #0x358]
100a5a1ec:     	ldr	x9, [x9, #0x270]
100a5a1f0:     	ldr	x9, [x9, #0x10]
100a5a1f4:     	ldr	x9, [x9, #0x2e8]
100a5a1f8:     	ldr	x10, [x9, #0x8]
100a5a1fc:     	str	x8, [x10]
100a5a200:     	ldur	x11, [x0, #-0x8]
100a5a204:     	and	x11, x11, #0x3
100a5a208:     	orr	x10, x11, x10
100a5a20c:     	stp	x9, x10, [x0, #-0x10]
100a5a210:     	str	x8, [x9, #0x8]
100a5a214:     	ldr	x8, [x25, #0xe0]
100a5a218:     	str	x0, [sp, #0x38]
100a5a21c:     	blr	x8
100a5a220:     	mov	x25, #0x0               ; =0
100a5a224:     	cbnz	x0, 0x100a5a374 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xd0c>
100a5a228:     	mov	x28, x20
100a5a22c:     	ldr	x27, [x28, #0x60]!
100a5a230:     	cbz	x27, 0x100a5a2e4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xc7c>
100a5a234:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5a238:     	ldr	x8, [x8, #0x198]
100a5a23c:     	ldr	x1, [x8]
100a5a240:     	ldr	x8, [x27, #0x8]
100a5a244:     	ldrb	w9, [x8, #0xab]
100a5a248:     	tst	w9, #0x40
100a5a24c:     	csel	x0, x27, x8, eq
100a5a250:     	cmp	x0, x1
100a5a254:     	b.eq	0x100a5a274 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xc0c>
100a5a258:     	ldr	x8, [x0, #0x8]
100a5a25c:     	ldrb	w8, [x8, #0xab]
100a5a260:     	tbz	w8, #0x7, 0x100a5ac0c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x15a4>
100a5a264:     	ldrb	w8, [x0, #0xab]
100a5a268:     	tbz	w8, #0x6, 0x100a5ac0c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x15a4>
100a5a26c:     	bl	0x10240d00c <_Nuitka_Type_IsSubtype>
100a5a270:     	tbz	w0, #0x0, 0x100a5ac08 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x15a0>
100a5a274:     	ldr	x8, [x27]
100a5a278:     	subs	x8, x8, #0x1
100a5a27c:     	str	x8, [x27]
100a5a280:     	b.ne	0x100a5a294 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xc2c>
100a5a284:     	ldr	x8, [x27, #0x8]
100a5a288:     	ldr	x8, [x8, #0x30]
100a5a28c:     	mov	x0, x27
100a5a290:     	blr	x8
100a5a294:     	ldp	x0, x22, [x20, #0x68]
100a5a298:     	stp	xzr, xzr, [x20, #0x60]
100a5a29c:     	str	xzr, [x20, #0x70]
100a5a2a0:     	cbz	x0, 0x100a5a2c0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xc58>
100a5a2a4:     	ldr	x8, [x0]
100a5a2a8:     	subs	x8, x8, #0x1
100a5a2ac:     	str	x8, [x0]
100a5a2b0:     	b.ne	0x100a5a2c0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xc58>
100a5a2b4:     	ldr	x8, [x0, #0x8]
100a5a2b8:     	ldr	x8, [x8, #0x30]
100a5a2bc:     	blr	x8
100a5a2c0:     	cbz	x22, 0x100a5a2e4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xc7c>
100a5a2c4:     	ldr	x8, [x22]
100a5a2c8:     	subs	x8, x8, #0x1
100a5a2cc:     	str	x8, [x22]
100a5a2d0:     	b.ne	0x100a5a2e4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xc7c>
100a5a2d4:     	ldr	x8, [x22, #0x8]
100a5a2d8:     	ldr	x8, [x8, #0x30]
100a5a2dc:     	mov	x0, x22
100a5a2e0:     	blr	x8
100a5a2e4:     	ldr	x0, [x20, #0x38]
100a5a2e8:     	bl	0x100a4fbec <_popFrameStack>
100a5a2ec:     	cbz	x25, 0x100a5a310 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xca8>
100a5a2f0:     	ldr	x8, [x25]
100a5a2f4:     	subs	x8, x8, #0x1
100a5a2f8:     	str	x8, [x25]
100a5a2fc:     	b.ne	0x100a5a310 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xca8>
100a5a300:     	ldr	x8, [x25, #0x8]
100a5a304:     	ldr	x8, [x8, #0x30]
100a5a308:     	mov	x0, x25
100a5a30c:     	blr	x8
100a5a310:     	ldr	x0, [sp, #0x38]
100a5a314:     	ldr	x8, [x0]
100a5a318:     	subs	x8, x8, #0x1
100a5a31c:     	str	x8, [x0]
100a5a320:     	b.ne	0x100a5a330 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xcc8>
100a5a324:     	ldr	x8, [x0, #0x8]
100a5a328:     	ldr	x8, [x8, #0x30]
100a5a32c:     	blr	x8
100a5a330:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5a334:     	ldr	x8, [x8, #0x388]
100a5a338:     	ldr	x9, [x8]
100a5a33c:     	add	x9, x9, #0x1
100a5a340:     	str	x9, [x8]
100a5a344:     	ldr	x8, [x21]
100a5a348:     	subs	x8, x8, #0x1
100a5a34c:     	str	x8, [x21]
100a5a350:     	b.ne	0x100a59cd0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x668>
100a5a354:     	b	0x100a59cc0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x658>
100a5a358:     	ldr	x1, [x20, #0x90]
100a5a35c:     	cbnz	x1, 0x100a5ad48 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x16e0>
100a5a360:     	ldr	x8, [x28, #0x8]
100a5a364:     	ldr	x8, [x8, #0xe0]
100a5a368:     	mov	x0, x28
100a5a36c:     	blr	x8
100a5a370:     	cbz	x0, 0x100a5a228 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xbc0>
100a5a374:     	mov	x27, x25
100a5a378:     	mov	x25, x0
100a5a37c:     	cbz	x27, 0x100a5a3d0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xd68>
100a5a380:     	ldr	x8, [x27]
100a5a384:     	subs	x8, x8, #0x1
100a5a388:     	str	x8, [x27]
100a5a38c:     	b.ne	0x100a5a3a0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xd38>
100a5a390:     	ldr	x8, [x27, #0x8]
100a5a394:     	ldr	x8, [x8, #0x30]
100a5a398:     	mov	x0, x27
100a5a39c:     	blr	x8
100a5a3a0:     	ldr	x8, [x25]
100a5a3a4:     	add	x8, x8, #0x1
100a5a3a8:     	str	x8, [x25]
100a5a3ac:     	ldr	x8, [x27]
100a5a3b0:     	subs	x8, x8, #0x1
100a5a3b4:     	str	x8, [x27]
100a5a3b8:     	b.ne	0x100a5a3dc <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xd74>
100a5a3bc:     	ldr	x8, [x27, #0x8]
100a5a3c0:     	ldr	x8, [x8, #0x30]
100a5a3c4:     	mov	x0, x27
100a5a3c8:     	blr	x8
100a5a3cc:     	b	0x100a5a3dc <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xd74>
100a5a3d0:     	ldr	x8, [x25]
100a5a3d4:     	add	x8, x8, #0x1
100a5a3d8:     	str	x8, [x25]
100a5a3dc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5a3e0:     	ldr	x2, [x8, #0xf0]
100a5a3e4:     	mov	x0, x20
100a5a3e8:     	mov	x1, x25
100a5a3ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5a3f0:     	cbz	x0, 0x100a5a488 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xe20>
100a5a3f4:     	mov	x28, x0
100a5a3f8:     	mov	w8, #0xc4               ; =196
100a5a3fc:     	str	w8, [x22, #0x28]
100a5a400:     	adrp	x9, 0x102610000 <__MergedGlobals.103+0x340>
100a5a404:     	add	x9, x9, #0xf8
100a5a408:     	ldp	x8, x3, [x9]
100a5a40c:     	add	x2, x8, #0x18
100a5a410:     	mov	x0, x20
100a5a414:     	mov	x1, x28
100a5a418:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100a5a41c:     	mov	x27, x0
100a5a420:     	ldr	x8, [x28]
100a5a424:     	subs	x8, x8, #0x1
100a5a428:     	str	x8, [x28]
100a5a42c:     	b.ne	0x100a5a440 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xdd8>
100a5a430:     	ldr	x8, [x28, #0x8]
100a5a434:     	ldr	x8, [x8, #0x30]
100a5a438:     	mov	x0, x28
100a5a43c:     	blr	x8
100a5a440:     	cbz	x27, 0x100a5a488 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xe20>
100a5a444:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5a448:     	ldr	x8, [x8, #0x3a0]
100a5a44c:     	cmp	x27, x8
100a5a450:     	b.eq	0x100a5a5e0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xf78>
100a5a454:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5a458:     	ldr	x8, [x8, #0x380]
100a5a45c:     	cmp	x27, x8
100a5a460:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5a464:     	ldr	x8, [x8, #0x388]
100a5a468:     	ccmp	x27, x8, #0x4, ne
100a5a46c:     	b.ne	0x100a5a580 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xf18>
100a5a470:     	mov	w28, #0x1               ; =1
100a5a474:     	ldr	x8, [x27]
100a5a478:     	subs	x8, x8, #0x1
100a5a47c:     	str	x8, [x27]
100a5a480:     	b.ne	0x100a5a604 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xf9c>
100a5a484:     	b	0x100a5a5f4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xf8c>
100a5a488:     	ldr	q0, [x20, #0x60]
100a5a48c:     	stur	q0, [x29, #-0x80]
100a5a490:     	ldr	x8, [x20, #0x70]
100a5a494:     	stur	x8, [x29, #-0x70]
100a5a498:     	stp	xzr, xzr, [x20, #0x68]
100a5a49c:     	stur	xzr, [x20, #0x60]
100a5a4a0:     	mov	w1, #0xc4               ; =196
100a5a4a4:     	ldur	q0, [x29, #-0x80]
100a5a4a8:     	str	q0, [sp, #0xa0]
100a5a4ac:     	ldur	x8, [x29, #-0x70]
100a5a4b0:     	str	x8, [sp, #0xb0]
100a5a4b4:     	stp	xzr, xzr, [x29, #-0x78]
100a5a4b8:     	stur	xzr, [x29, #-0x80]
100a5a4bc:     	ldr	x27, [x20, #0x140]
100a5a4c0:     	cbz	x27, 0x100a5a4d0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xe68>
100a5a4c4:     	ldr	x8, [x27]
100a5a4c8:     	add	x8, x8, #0x1
100a5a4cc:     	str	x8, [x27]
100a5a4d0:     	ldr	x28, [sp, #0xb0]
100a5a4d4:     	mov	x0, x22
100a5a4d8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5a4dc:     	cbz	x28, 0x100a5a4f0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xe88>
100a5a4e0:     	str	x28, [x0, #0x10]
100a5a4e4:     	ldr	x8, [x28]
100a5a4e8:     	add	x8, x8, #0x1
100a5a4ec:     	str	x8, [x28]
100a5a4f0:     	ldr	x8, [sp, #0xb0]
100a5a4f4:     	cbz	x8, 0x100a5a520 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xeb8>
100a5a4f8:     	ldr	x9, [x8]
100a5a4fc:     	subs	x9, x9, #0x1
100a5a500:     	str	x9, [x8]
100a5a504:     	b.ne	0x100a5a520 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xeb8>
100a5a508:     	ldr	x9, [x8, #0x8]
100a5a50c:     	ldr	x9, [x9, #0x30]
100a5a510:     	mov	x28, x0
100a5a514:     	mov	x0, x8
100a5a518:     	blr	x9
100a5a51c:     	mov	x0, x28
100a5a520:     	str	x0, [sp, #0xb0]
100a5a524:     	add	x1, sp, #0xa0
100a5a528:     	mov	x0, x20
100a5a52c:     	bl	0x100a52df8 <_PUBLISH_CURRENT_EXCEPTION>
100a5a530:     	ldr	x8, [x20, #0x140]
100a5a534:     	ldr	x1, [x8, #0x8]
100a5a538:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5a53c:     	ldr	x8, [x8, #0x160]
100a5a540:     	ldr	x2, [x8]
100a5a544:     	mov	x0, x20
100a5a548:     	bl	0x100a52f38 <_EXCEPTION_MATCH_BOOL>
100a5a54c:     	cbz	w0, 0x100a5ab2c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x14c4>
100a5a550:     	ldr	x0, [x20, #0x140]
100a5a554:     	str	x27, [x20, #0x140]
100a5a558:     	ldr	x28, [sp, #0x38]
100a5a55c:     	cbz	x0, 0x100a5a360 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xcf8>
100a5a560:     	ldr	x8, [x0]
100a5a564:     	subs	x8, x8, #0x1
100a5a568:     	str	x8, [x0]
100a5a56c:     	b.ne	0x100a5a360 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xcf8>
100a5a570:     	ldr	x8, [x0, #0x8]
100a5a574:     	ldr	x8, [x8, #0x30]
100a5a578:     	blr	x8
100a5a57c:     	b	0x100a5a360 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xcf8>
100a5a580:     	ldr	x8, [x27, #0x8]
100a5a584:     	ldr	x9, [x8, #0x60]
100a5a588:     	cbz	x9, 0x100a5a5a4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xf3c>
100a5a58c:     	ldr	x9, [x9, #0x48]
100a5a590:     	cbz	x9, 0x100a5a5a4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xf3c>
100a5a594:     	mov	x0, x27
100a5a598:     	blr	x9
100a5a59c:     	sxtw	x0, w0
100a5a5a0:     	b	0x100a5a5d8 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xf70>
100a5a5a4:     	ldr	x9, [x8, #0x70]
100a5a5a8:     	cbz	x9, 0x100a5a5c0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xf58>
100a5a5ac:     	ldr	x9, [x9]
100a5a5b0:     	cbz	x9, 0x100a5a5c0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xf58>
100a5a5b4:     	mov	x0, x27
100a5a5b8:     	blr	x9
100a5a5bc:     	b	0x100a5a5d8 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xf70>
100a5a5c0:     	ldr	x8, [x8, #0x68]
100a5a5c4:     	cbz	x8, 0x100a5a5e0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xf78>
100a5a5c8:     	ldr	x8, [x8]
100a5a5cc:     	cbz	x8, 0x100a5a5e0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xf78>
100a5a5d0:     	mov	x0, x27
100a5a5d4:     	blr	x8
100a5a5d8:     	cmp	x0, #0x0
100a5a5dc:     	b.le	0x100a5a85c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x11f4>
100a5a5e0:     	mov	w28, #0x0               ; =0
100a5a5e4:     	ldr	x8, [x27]
100a5a5e8:     	subs	x8, x8, #0x1
100a5a5ec:     	str	x8, [x27]
100a5a5f0:     	b.ne	0x100a5a604 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xf9c>
100a5a5f4:     	ldr	x8, [x27, #0x8]
100a5a5f8:     	ldr	x8, [x8, #0x30]
100a5a5fc:     	mov	x0, x27
100a5a600:     	blr	x8
100a5a604:     	tbz	w28, #0x0, 0x100a5a658 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xff0>
100a5a608:     	ldr	x27, [x20, #0x10]
100a5a60c:     	ldr	x8, [x27, #0x28]
100a5a610:     	add	x8, x8, #0x160
100a5a614:     	ldar	w8, [x8]
100a5a618:     	cbnz	w8, 0x100a5a628 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xfc0>
100a5a61c:     	add	x8, x27, #0x78
100a5a620:     	ldar	w8, [x8]
100a5a624:     	cbz	w8, 0x100a5a638 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xfd0>
100a5a628:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100a5a62c:     	tbz	w0, #0x1f, 0x100a5a638 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xfd0>
100a5a630:     	ldur	x8, [x20, #0x60]
100a5a634:     	cbnz	x8, 0x100a5acb4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x164c>
100a5a638:     	add	x8, x27, #0x68
100a5a63c:     	ldar	w8, [x8]
100a5a640:     	ldr	x28, [sp, #0x38]
100a5a644:     	cbz	w8, 0x100a5a358 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xcf0>
100a5a648:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100a5a64c:     	mov	x0, x20
100a5a650:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100a5a654:     	b	0x100a5a358 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xcf0>
100a5a658:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a5a65c:     	add	x8, x8, #0xf78
100a5a660:     	ldr	x2, [x8, #0x168]
100a5a664:     	mov	x0, x20
100a5a668:     	mov	x1, x25
100a5a66c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5a670:     	cbz	x0, 0x100a5a984 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x131c>
100a5a674:     	mov	x28, x0
100a5a678:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5a67c:     	ldr	x2, [x8, #0x108]
100a5a680:     	mov	x0, x20
100a5a684:     	mov	x1, x28
100a5a688:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5a68c:     	mov	x27, x0
100a5a690:     	ldr	x8, [x28]
100a5a694:     	subs	x8, x8, #0x1
100a5a698:     	str	x8, [x28]
100a5a69c:     	b.ne	0x100a5a6b0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1048>
100a5a6a0:     	ldr	x8, [x28, #0x8]
100a5a6a4:     	ldr	x8, [x8, #0x30]
100a5a6a8:     	mov	x0, x28
100a5a6ac:     	blr	x8
100a5a6b0:     	cbz	x27, 0x100a5a984 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x131c>
100a5a6b4:     	cbz	x19, 0x100a5a89c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1234>
100a5a6b8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5a6bc:     	ldr	x2, [x8, #0x110]
100a5a6c0:     	mov	x0, x20
100a5a6c4:     	mov	x1, x19
100a5a6c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5a6cc:     	cbz	x0, 0x100a5a914 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x12ac>
100a5a6d0:     	mov	x28, x0
100a5a6d4:     	mov	w8, #0xc5               ; =197
100a5a6d8:     	str	w8, [x22, #0x28]
100a5a6dc:     	mov	x0, x20
100a5a6e0:     	mov	x1, x27
100a5a6e4:     	mov	x2, x28
100a5a6e8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a5a6ec:     	str	x0, [sp, #0x30]
100a5a6f0:     	ldr	x8, [x27]
100a5a6f4:     	subs	x8, x8, #0x1
100a5a6f8:     	str	x8, [x27]
100a5a6fc:     	b.eq	0x100a5a94c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x12e4>
100a5a700:     	ldr	x8, [x28]
100a5a704:     	subs	x8, x8, #0x1
100a5a708:     	str	x8, [x28]
100a5a70c:     	b.eq	0x100a5a96c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1304>
100a5a710:     	ldr	x28, [sp, #0x30]
100a5a714:     	cbz	x28, 0x100a5a984 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x131c>
100a5a718:     	mov	x0, x28
100a5a71c:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a5a720:     	cmn	w0, #0x1
100a5a724:     	b.eq	0x100a5a9a4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x133c>
100a5a728:     	ldr	x8, [x28]
100a5a72c:     	subs	x8, x8, #0x1
100a5a730:     	str	x8, [x28]
100a5a734:     	b.ne	0x100a5a750 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x10e8>
100a5a738:     	ldr	x8, [x28, #0x8]
100a5a73c:     	ldr	x8, [x8, #0x30]
100a5a740:     	mov	x27, x0
100a5a744:     	mov	x0, x28
100a5a748:     	blr	x8
100a5a74c:     	mov	x0, x27
100a5a750:     	cbz	w0, 0x100a5a608 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xfa0>
100a5a754:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a5a758:     	add	x8, x8, #0xf78
100a5a75c:     	ldr	x2, [x8, #0x220]
100a5a760:     	mov	x0, x20
100a5a764:     	mov	x1, x25
100a5a768:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5a76c:     	cbz	x0, 0x100a5a83c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x11d4>
100a5a770:     	mov	x28, x0
100a5a774:     	mov	w8, #0xc6               ; =198
100a5a778:     	str	w8, [x22, #0x28]
100a5a77c:     	adrp	x9, 0x102610000 <__MergedGlobals.103+0x340>
100a5a780:     	add	x9, x9, #0xf8
100a5a784:     	ldp	x8, x3, [x9]
100a5a788:     	add	x2, x8, #0x18
100a5a78c:     	mov	x0, x20
100a5a790:     	mov	x1, x28
100a5a794:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100a5a798:     	mov	x27, x0
100a5a79c:     	ldr	x8, [x28]
100a5a7a0:     	subs	x8, x8, #0x1
100a5a7a4:     	str	x8, [x28]
100a5a7a8:     	b.ne	0x100a5a7bc <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1154>
100a5a7ac:     	ldr	x8, [x28, #0x8]
100a5a7b0:     	ldr	x8, [x8, #0x30]
100a5a7b4:     	mov	x0, x28
100a5a7b8:     	blr	x8
100a5a7bc:     	cbz	x27, 0x100a5a83c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x11d4>
100a5a7c0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5a7c4:     	ldr	x2, [x8, #0x118]
100a5a7c8:     	mov	x0, x20
100a5a7cc:     	mov	x1, x27
100a5a7d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5a7d4:     	mov	x28, x0
100a5a7d8:     	ldr	x8, [x27]
100a5a7dc:     	subs	x8, x8, #0x1
100a5a7e0:     	str	x8, [x27]
100a5a7e4:     	b.ne	0x100a5a7f8 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1190>
100a5a7e8:     	ldr	x8, [x27, #0x8]
100a5a7ec:     	ldr	x8, [x8, #0x30]
100a5a7f0:     	mov	x0, x27
100a5a7f4:     	blr	x8
100a5a7f8:     	cbz	x28, 0x100a5a83c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x11d4>
100a5a7fc:     	mov	x0, x28
100a5a800:     	mov	x1, x23
100a5a804:     	bl	0x102582db4 <_RICH_COMPARE_LT_NBOOL_OBJECT_OBJECT>
100a5a808:     	mov	x27, x0
100a5a80c:     	ldr	x8, [x28]
100a5a810:     	subs	x8, x8, #0x1
100a5a814:     	str	x8, [x28]
100a5a818:     	b.ne	0x100a5a82c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x11c4>
100a5a81c:     	ldr	x8, [x28, #0x8]
100a5a820:     	ldr	x8, [x8, #0x30]
100a5a824:     	mov	x0, x28
100a5a828:     	blr	x8
100a5a82c:     	cmp	w27, #0x1
100a5a830:     	b.eq	0x100a5a9ec <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1384>
100a5a834:     	cmn	w27, #0x1
100a5a838:     	b.ne	0x100a5a608 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xfa0>
100a5a83c:     	ldr	q0, [x20, #0x60]
100a5a840:     	stur	q0, [x29, #-0x80]
100a5a844:     	ldr	x8, [x20, #0x70]
100a5a848:     	stur	x8, [x29, #-0x70]
100a5a84c:     	stp	xzr, xzr, [x20, #0x68]
100a5a850:     	stur	xzr, [x20, #0x60]
100a5a854:     	mov	w1, #0xc6               ; =198
100a5a858:     	b	0x100a5a4a4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xe3c>
100a5a85c:     	cbz	x0, 0x100a5a470 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xe08>
100a5a860:     	ldr	q0, [x20, #0x60]
100a5a864:     	stur	q0, [x29, #-0x80]
100a5a868:     	ldr	x8, [x20, #0x70]
100a5a86c:     	stur	x8, [x29, #-0x70]
100a5a870:     	stp	xzr, xzr, [x20, #0x68]
100a5a874:     	stur	xzr, [x20, #0x60]
100a5a878:     	ldr	x8, [x27]
100a5a87c:     	subs	x8, x8, #0x1
100a5a880:     	str	x8, [x27]
100a5a884:     	b.ne	0x100a5a4a0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xe38>
100a5a888:     	ldr	x8, [x27, #0x8]
100a5a88c:     	ldr	x8, [x8, #0x30]
100a5a890:     	mov	x0, x27
100a5a894:     	blr	x8
100a5a898:     	b	0x100a5a4a0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xe38>
100a5a89c:     	ldr	x8, [x27]
100a5a8a0:     	subs	x8, x8, #0x1
100a5a8a4:     	str	x8, [x27]
100a5a8a8:     	b.ne	0x100a5a8bc <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1254>
100a5a8ac:     	ldr	x8, [x27, #0x8]
100a5a8b0:     	ldr	x8, [x8, #0x30]
100a5a8b4:     	mov	x0, x27
100a5a8b8:     	blr	x8
100a5a8bc:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5a8c0:     	ldr	x2, [x8, #0xed0]
100a5a8c4:     	sub	x1, x29, #0x80
100a5a8c8:     	mov	x0, x20
100a5a8cc:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a5a8d0:     	ldur	x8, [x29, #-0x80]
100a5a8d4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5a8d8:     	ldr	x9, [x9, #0x388]
100a5a8dc:     	cmp	x8, x9
100a5a8e0:     	b.eq	0x100a5a900 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1298>
100a5a8e4:     	cbz	x8, 0x100a5a900 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1298>
100a5a8e8:     	sub	x1, x29, #0x80
100a5a8ec:     	sub	x8, x29, #0x80
100a5a8f0:     	orr	x2, x8, #0x8
100a5a8f4:     	add	x3, x8, #0x10
100a5a8f8:     	mov	x0, x20
100a5a8fc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a5a900:     	ldur	x1, [x29, #-0x78]
100a5a904:     	ldr	x0, [x20, #0x140]
100a5a908:     	bl	0x100a51cfc <_CHAIN_EXCEPTION>
100a5a90c:     	mov	w1, #0xc5               ; =197
100a5a910:     	b	0x100a5a4a4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xe3c>
100a5a914:     	ldr	q0, [x20, #0x60]
100a5a918:     	stur	q0, [x29, #-0x80]
100a5a91c:     	ldr	x8, [x20, #0x70]
100a5a920:     	stur	x8, [x29, #-0x70]
100a5a924:     	stp	xzr, xzr, [x20, #0x68]
100a5a928:     	stur	xzr, [x20, #0x60]
100a5a92c:     	ldr	x8, [x27]
100a5a930:     	subs	x8, x8, #0x1
100a5a934:     	str	x8, [x27]
100a5a938:     	b.ne	0x100a5a9cc <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1364>
100a5a93c:     	ldr	x8, [x27, #0x8]
100a5a940:     	ldr	x8, [x8, #0x30]
100a5a944:     	mov	x0, x27
100a5a948:     	b	0x100a5a9e0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1378>
100a5a94c:     	ldr	x8, [x27, #0x8]
100a5a950:     	ldr	x8, [x8, #0x30]
100a5a954:     	mov	x0, x27
100a5a958:     	blr	x8
100a5a95c:     	ldr	x8, [x28]
100a5a960:     	subs	x8, x8, #0x1
100a5a964:     	str	x8, [x28]
100a5a968:     	b.ne	0x100a5a710 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x10a8>
100a5a96c:     	ldr	x8, [x28, #0x8]
100a5a970:     	ldr	x8, [x8, #0x30]
100a5a974:     	mov	x0, x28
100a5a978:     	blr	x8
100a5a97c:     	ldr	x28, [sp, #0x30]
100a5a980:     	cbnz	x28, 0x100a5a718 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x10b0>
100a5a984:     	ldr	q0, [x20, #0x60]
100a5a988:     	stur	q0, [x29, #-0x80]
100a5a98c:     	ldr	x8, [x20, #0x70]
100a5a990:     	stur	x8, [x29, #-0x70]
100a5a994:     	stp	xzr, xzr, [x20, #0x68]
100a5a998:     	stur	xzr, [x20, #0x60]
100a5a99c:     	mov	w1, #0xc5               ; =197
100a5a9a0:     	b	0x100a5a4a4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xe3c>
100a5a9a4:     	ldr	q0, [x20, #0x60]
100a5a9a8:     	stur	q0, [x29, #-0x80]
100a5a9ac:     	ldr	x8, [x20, #0x70]
100a5a9b0:     	stur	x8, [x29, #-0x70]
100a5a9b4:     	stp	xzr, xzr, [x20, #0x68]
100a5a9b8:     	stur	xzr, [x20, #0x60]
100a5a9bc:     	ldr	x8, [x28]
100a5a9c0:     	subs	x8, x8, #0x1
100a5a9c4:     	str	x8, [x28]
100a5a9c8:     	b.eq	0x100a5a9d4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x136c>
100a5a9cc:     	mov	w1, #0xc5               ; =197
100a5a9d0:     	b	0x100a5a4a4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xe3c>
100a5a9d4:     	ldr	x8, [x28, #0x8]
100a5a9d8:     	ldr	x8, [x8, #0x30]
100a5a9dc:     	mov	x0, x28
100a5a9e0:     	blr	x8
100a5a9e4:     	mov	w1, #0xc5               ; =197
100a5a9e8:     	b	0x100a5a4a4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xe3c>
100a5a9ec:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100a5a9f0:     	mov	x1, x0
100a5a9f4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5a9f8:     	ldr	x2, [x8, #0x120]
100a5a9fc:     	mov	x0, x20
100a5aa00:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5aa04:     	cbz	x0, 0x100a5ab0c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x14a4>
100a5aa08:     	mov	x27, x0
100a5aa0c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a5aa10:     	add	x8, x8, #0xf78
100a5aa14:     	ldr	x2, [x8, #0x1d0]
100a5aa18:     	mov	x0, x20
100a5aa1c:     	mov	x1, x25
100a5aa20:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5aa24:     	cbz	x0, 0x100a5aa98 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1430>
100a5aa28:     	mov	x28, x0
100a5aa2c:     	mov	w8, #0xc8               ; =200
100a5aa30:     	str	w8, [x22, #0x28]
100a5aa34:     	mov	x0, x20
100a5aa38:     	mov	x1, x27
100a5aa3c:     	mov	x2, x28
100a5aa40:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a5aa44:     	str	x0, [sp, #0x30]
100a5aa48:     	ldr	x8, [x27]
100a5aa4c:     	subs	x8, x8, #0x1
100a5aa50:     	str	x8, [x27]
100a5aa54:     	b.eq	0x100a5aad4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x146c>
100a5aa58:     	ldr	x8, [x28]
100a5aa5c:     	subs	x8, x8, #0x1
100a5aa60:     	str	x8, [x28]
100a5aa64:     	b.eq	0x100a5aaf4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x148c>
100a5aa68:     	ldr	x8, [sp, #0x30]
100a5aa6c:     	cbz	x8, 0x100a5ab0c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x14a4>
100a5aa70:     	ldr	x9, [sp, #0x30]
100a5aa74:     	ldr	x8, [x9]
100a5aa78:     	subs	x8, x8, #0x1
100a5aa7c:     	str	x8, [x9]
100a5aa80:     	b.ne	0x100a5a608 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xfa0>
100a5aa84:     	ldr	x0, [sp, #0x30]
100a5aa88:     	ldr	x8, [x0, #0x8]
100a5aa8c:     	ldr	x8, [x8, #0x30]
100a5aa90:     	blr	x8
100a5aa94:     	b	0x100a5a608 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xfa0>
100a5aa98:     	ldr	q0, [x20, #0x60]
100a5aa9c:     	stur	q0, [x29, #-0x80]
100a5aaa0:     	ldr	x8, [x20, #0x70]
100a5aaa4:     	stur	x8, [x29, #-0x70]
100a5aaa8:     	stp	xzr, xzr, [x20, #0x68]
100a5aaac:     	stur	xzr, [x20, #0x60]
100a5aab0:     	ldr	x8, [x27]
100a5aab4:     	subs	x8, x8, #0x1
100a5aab8:     	str	x8, [x27]
100a5aabc:     	b.ne	0x100a5ab24 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x14bc>
100a5aac0:     	ldr	x8, [x27, #0x8]
100a5aac4:     	ldr	x8, [x8, #0x30]
100a5aac8:     	mov	x0, x27
100a5aacc:     	blr	x8
100a5aad0:     	b	0x100a5ab24 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x14bc>
100a5aad4:     	ldr	x8, [x27, #0x8]
100a5aad8:     	ldr	x8, [x8, #0x30]
100a5aadc:     	mov	x0, x27
100a5aae0:     	blr	x8
100a5aae4:     	ldr	x8, [x28]
100a5aae8:     	subs	x8, x8, #0x1
100a5aaec:     	str	x8, [x28]
100a5aaf0:     	b.ne	0x100a5aa68 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1400>
100a5aaf4:     	ldr	x8, [x28, #0x8]
100a5aaf8:     	ldr	x8, [x8, #0x30]
100a5aafc:     	mov	x0, x28
100a5ab00:     	blr	x8
100a5ab04:     	ldr	x8, [sp, #0x30]
100a5ab08:     	cbnz	x8, 0x100a5aa70 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1408>
100a5ab0c:     	ldr	q0, [x20, #0x60]
100a5ab10:     	stur	q0, [x29, #-0x80]
100a5ab14:     	ldr	x8, [x20, #0x70]
100a5ab18:     	stur	x8, [x29, #-0x70]
100a5ab1c:     	stp	xzr, xzr, [x20, #0x68]
100a5ab20:     	stur	xzr, [x20, #0x60]
100a5ab24:     	mov	w1, #0xc8               ; =200
100a5ab28:     	b	0x100a5a4a4 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xe3c>
100a5ab2c:     	sub	x1, x29, #0x80
100a5ab30:     	mov	x0, x20
100a5ab34:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a5ab38:     	ldr	x28, [sp, #0x38]
100a5ab3c:     	tbz	w0, #0x0, 0x100a5ad6c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1704>
100a5ab40:     	mov	w1, #0x0                ; =0
100a5ab44:     	ldur	x8, [x29, #-0x70]
100a5ab48:     	cbz	x8, 0x100a5ab60 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x14f8>
100a5ab4c:     	ldr	x9, [x8, #0x18]
100a5ab50:     	cmp	x9, x22
100a5ab54:     	b.ne	0x100a5ab60 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x14f8>
100a5ab58:     	ldr	w8, [x8, #0x24]
100a5ab5c:     	str	w8, [x22, #0x28]
100a5ab60:     	ldur	q0, [x29, #-0x80]
100a5ab64:     	str	q0, [sp, #0x80]
100a5ab68:     	ldur	x8, [x29, #-0x70]
100a5ab6c:     	str	x8, [sp, #0x90]
100a5ab70:     	stp	xzr, xzr, [x29, #-0x78]
100a5ab74:     	stur	xzr, [x29, #-0x80]
100a5ab78:     	ldr	x0, [x20, #0x140]
100a5ab7c:     	str	x27, [x20, #0x140]
100a5ab80:     	cbz	x0, 0x100a5aba8 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1540>
100a5ab84:     	ldr	x8, [x0]
100a5ab88:     	subs	x8, x8, #0x1
100a5ab8c:     	str	x8, [x0]
100a5ab90:     	b.ne	0x100a5aba8 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1540>
100a5ab94:     	ldr	x8, [x0, #0x8]
100a5ab98:     	ldr	x8, [x8, #0x30]
100a5ab9c:     	mov	x27, x1
100a5aba0:     	blr	x8
100a5aba4:     	mov	x1, x27
100a5aba8:     	ldr	q0, [sp, #0x80]
100a5abac:     	stur	q0, [x29, #-0x80]
100a5abb0:     	ldr	x8, [sp, #0x90]
100a5abb4:     	stur	x8, [x29, #-0x70]
100a5abb8:     	ldur	q0, [x29, #-0x80]
100a5abbc:     	str	q0, [sp, #0x60]
100a5abc0:     	ldur	x8, [x29, #-0x70]
100a5abc4:     	str	x8, [sp, #0x70]
100a5abc8:     	stp	xzr, xzr, [x29, #-0x78]
100a5abcc:     	stur	xzr, [x29, #-0x80]
100a5abd0:     	b	0x100a5ac48 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x15e0>
100a5abd4:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100a5abd8:     	add	x0, x0, #0x9ab
100a5abdc:     	mov	x1, x24
100a5abe0:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100a5abe4:     	mov	x25, #0x0               ; =0
100a5abe8:     	ldr	q0, [x20, #0x60]
100a5abec:     	stur	q0, [x29, #-0x80]
100a5abf0:     	ldr	x8, [x20, #0x70]
100a5abf4:     	stur	x8, [x29, #-0x70]
100a5abf8:     	stp	xzr, xzr, [x20, #0x68]
100a5abfc:     	str	xzr, [x20, #0x60]
100a5ac00:     	mov	w1, #0xc1               ; =193
100a5ac04:     	b	0x100a5995c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x2f4>
100a5ac08:     	ldr	x27, [x28]
100a5ac0c:     	ldur	q0, [x20, #0x68]
100a5ac10:     	sub	x8, x29, #0x80
100a5ac14:     	stur	q0, [x8, #0x8]
100a5ac18:     	ldur	x8, [x29, #-0x70]
100a5ac1c:     	stur	x27, [x29, #-0x80]
100a5ac20:     	stp	xzr, xzr, [x28]
100a5ac24:     	str	xzr, [x28, #0x10]
100a5ac28:     	ldur	q0, [x29, #-0x80]
100a5ac2c:     	str	q0, [sp, #0x60]
100a5ac30:     	str	x8, [sp, #0x70]
100a5ac34:     	stp	xzr, xzr, [x29, #-0x80]
100a5ac38:     	stur	xzr, [x29, #-0x70]
100a5ac3c:     	mov	w1, #0xc1               ; =193
100a5ac40:     	cbz	x25, 0x100a5ac74 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x160c>
100a5ac44:     	ldr	x28, [sp, #0x38]
100a5ac48:     	ldr	x8, [x25]
100a5ac4c:     	subs	x8, x8, #0x1
100a5ac50:     	str	x8, [x25]
100a5ac54:     	b.ne	0x100a5ac78 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1610>
100a5ac58:     	ldr	x8, [x25, #0x8]
100a5ac5c:     	ldr	x8, [x8, #0x30]
100a5ac60:     	mov	x0, x25
100a5ac64:     	mov	x27, x1
100a5ac68:     	blr	x8
100a5ac6c:     	mov	x1, x27
100a5ac70:     	b	0x100a5ac78 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1610>
100a5ac74:     	ldr	x28, [sp, #0x38]
100a5ac78:     	ldr	x8, [x28]
100a5ac7c:     	subs	x8, x8, #0x1
100a5ac80:     	str	x8, [x28]
100a5ac84:     	b.ne	0x100a5aca0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1638>
100a5ac88:     	ldr	x8, [x28, #0x8]
100a5ac8c:     	ldr	x8, [x8, #0x30]
100a5ac90:     	mov	x0, x28
100a5ac94:     	mov	x27, x1
100a5ac98:     	blr	x8
100a5ac9c:     	mov	x1, x27
100a5aca0:     	ldr	q0, [sp, #0x60]
100a5aca4:     	stur	q0, [x29, #-0x80]
100a5aca8:     	ldr	x8, [sp, #0x70]
100a5acac:     	stur	x8, [x29, #-0x70]
100a5acb0:     	b	0x100a5995c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x2f4>
100a5acb4:     	ldr	x28, [sp, #0x38]
100a5acb8:     	stur	x8, [x29, #-0x80]
100a5acbc:     	ldur	q0, [x20, #0x68]
100a5acc0:     	sub	x8, x29, #0x80
100a5acc4:     	stur	q0, [x8, #0x8]
100a5acc8:     	stp	xzr, xzr, [x20, #0x60]
100a5accc:     	stur	xzr, [x20, #0x70]
100a5acd0:     	mov	w1, #0xc1               ; =193
100a5acd4:     	b	0x100a5abb8 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1550>
100a5acd8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5acdc:     	ldr	x1, [x8, #0xd8]
100a5ace0:     	bl	0x100a4f8a4 <_GET_STRING_DICT_VALUE>
100a5ace4:     	mov	x1, x0
100a5ace8:     	b	0x100a5ad14 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x16ac>
100a5acec:     	adrp	x25, 0x10260f000 <__MergedGlobals.122+0x600>
100a5acf0:     	add	x25, x25, #0xe08
100a5acf4:     	ldr	x1, [x25, #0x2d0]
100a5acf8:     	ldr	x2, [x1, #0x18]
100a5acfc:     	mov	x0, x23
100a5ad00:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a5ad04:     	str	x0, [x25]
100a5ad08:     	tbnz	x0, #0x3f, 0x100a5ad18 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x16b0>
100a5ad0c:     	add	x8, x24, x0, lsl #4
100a5ad10:     	ldr	x1, [x8, #0x8]
100a5ad14:     	cbnz	x1, 0x100a59e08 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x7a0>
100a5ad18:     	sub	x1, x29, #0x80
100a5ad1c:     	add	x2, sp, #0xa0
100a5ad20:     	mov	x0, x20
100a5ad24:     	bl	0x1024b14fc <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages.cold.1>
100a5ad28:     	tbz	w0, #0x0, 0x100a5ad40 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x16d8>
100a5ad2c:     	mov	x25, #0x0               ; =0
100a5ad30:     	mov	x24, #0x0               ; =0
100a5ad34:     	mov	x23, #0x0               ; =0
100a5ad38:     	mov	w1, #0xbc               ; =188
100a5ad3c:     	b	0x100a5995c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x2f4>
100a5ad40:     	ldr	x1, [sp, #0xa0]
100a5ad44:     	b	0x100a59e08 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x7a0>
100a5ad48:     	str	xzr, [x20, #0x90]
100a5ad4c:     	mov	x0, x20
100a5ad50:     	bl	0x100a5ad7c <_SET_CURRENT_EXCEPTION_TYPE0>
100a5ad54:     	ldr	x8, [x20, #0x60]
100a5ad58:     	b	0x100a5acb8 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x1650>
100a5ad5c:     	mov	w1, #0xbd               ; =189
100a5ad60:     	ldur	x8, [x29, #-0x70]
100a5ad64:     	cbnz	x8, 0x100a5a0dc <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xa74>
100a5ad68:     	b	0x100a5a0f0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0xa88>
100a5ad6c:     	mov	w1, #0xc2               ; =194
100a5ad70:     	ldur	x8, [x29, #-0x70]
100a5ad74:     	cbnz	x8, 0x100a5ab4c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x14e4>
100a5ad78:     	b	0x100a5ab60 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages+0x14f8>

0000000100a5ae2c <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file>:
100a5ae2c:     	sub	sp, sp, #0xd0
100a5ae30:     	stp	x28, x27, [sp, #0x70]
100a5ae34:     	stp	x26, x25, [sp, #0x80]
100a5ae38:     	stp	x24, x23, [sp, #0x90]
100a5ae3c:     	stp	x22, x21, [sp, #0xa0]
100a5ae40:     	stp	x20, x19, [sp, #0xb0]
100a5ae44:     	stp	x29, x30, [sp, #0xc0]
100a5ae48:     	add	x29, sp, #0xc0
100a5ae4c:     	mov	x22, x0
100a5ae50:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5ae54:     	ldr	x8, [x8, #0x10]
100a5ae58:     	ldr	x8, [x8]
100a5ae5c:     	stur	x8, [x29, #-0x58]
100a5ae60:     	ldp	x23, x21, [x2]
100a5ae64:     	ldp	x20, x19, [x2, #0x10]
100a5ae68:     	stp	xzr, xzr, [sp, #0x20]
100a5ae6c:     	str	xzr, [sp, #0x30]
100a5ae70:     	adrp	x28, 0x10260f000 <__MergedGlobals.122+0x600>
100a5ae74:     	ldr	x24, [x28, #0xe10]
100a5ae78:     	cbz	x24, 0x100a5aeb8 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x8c>
100a5ae7c:     	ldr	x8, [x24]
100a5ae80:     	cmp	x8, #0x2
100a5ae84:     	b.lt	0x100a5ae94 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x68>
100a5ae88:     	sub	x8, x8, #0x1
100a5ae8c:     	str	x8, [x24]
100a5ae90:     	b	0x100a5aeb8 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x8c>
100a5ae94:     	ldr	x9, [x24, #0x10]
100a5ae98:     	cbz	x9, 0x100a5aee0 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0xb4>
100a5ae9c:     	subs	x8, x8, #0x1
100a5aea0:     	str	x8, [x24]
100a5aea4:     	b.ne	0x100a5aeb8 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x8c>
100a5aea8:     	ldr	x8, [x24, #0x8]
100a5aeac:     	ldr	x8, [x8, #0x30]
100a5aeb0:     	mov	x0, x24
100a5aeb4:     	blr	x8
100a5aeb8:     	adrp	x25, 0x10260f000 <__MergedGlobals.122+0x600>
100a5aebc:     	add	x25, x25, #0xd08
100a5aec0:     	ldr	x1, [x25]
100a5aec4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a5aec8:     	ldr	x2, [x8, #0xc10]
100a5aecc:     	mov	x0, x22
100a5aed0:     	mov	w3, #0x20               ; =32
100a5aed4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a5aed8:     	mov	x24, x0
100a5aedc:     	str	x0, [x25, #0x108]
100a5aee0:     	ldr	x9, [x22, #0x38]
100a5aee4:     	add	x10, x24, #0x58
100a5aee8:     	ldr	x8, [x9, #0x8]
100a5aeec:     	str	x8, [x24, #0x88]
100a5aef0:     	str	x10, [x9, #0x8]
100a5aef4:     	cbz	x8, 0x100a5af40 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x114>
100a5aef8:     	ldrb	w9, [x8, #0x45]
100a5aefc:     	cmp	w9, #0x1
100a5af00:     	b.eq	0x100a5af20 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0xf4>
100a5af04:     	ldr	x9, [x8, #0x38]
100a5af08:     	ldr	x10, [x8, #0x20]
100a5af0c:     	ldrsw	x11, [x10, #0xa8]
100a5af10:     	add	x10, x10, x11, lsl #1
100a5af14:     	add	x10, x10, #0xb8
100a5af18:     	cmp	x9, x10
100a5af1c:     	b.lo	0x100a5af40 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x114>
100a5af20:     	ldr	x9, [x24, #0x80]
100a5af24:     	cbz	x9, 0x100a5af40 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x114>
100a5af28:     	ldr	x8, [x8, #0x28]
100a5af2c:     	str	x8, [x9, #0x10]
100a5af30:     	cbz	x8, 0x100a5af40 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x114>
100a5af34:     	ldr	x9, [x8]
100a5af38:     	add	x9, x9, #0x1
100a5af3c:     	str	x9, [x8]
100a5af40:     	str	wzr, [x24, #0x40]
100a5af44:     	ldr	x8, [x24]
100a5af48:     	add	x8, x8, #0x1
100a5af4c:     	str	x8, [x24]
100a5af50:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a5af54:     	ldr	x0, [x8, #0xc18]
100a5af58:     	ldr	x25, [x0, #0x20]
100a5af5c:     	ldrb	w8, [x25, #0xa]
100a5af60:     	cbz	w8, 0x100a5b020 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x1f4>
100a5af64:     	ldr	w8, [x25, #0xc]
100a5af68:     	cbz	w8, 0x100a5af8c <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x160>
100a5af6c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a5af70:     	ldr	w10, [x9, #0xcb4]
100a5af74:     	cmp	w8, w10
100a5af78:     	b.ne	0x100a5afb0 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x184>
100a5af7c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5af80:     	ldr	x0, [x8, #0xe18]
100a5af84:     	tbz	x0, #0x3f, 0x100a5afd4 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x1a8>
100a5af88:     	b	0x100a5b034 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x208>
100a5af8c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a5af90:     	ldr	w8, [x9, #0xc94]
100a5af94:     	add	w10, w8, #0x1
100a5af98:     	str	w10, [x9, #0xc94]
100a5af9c:     	str	w8, [x25, #0xc]
100a5afa0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a5afa4:     	ldr	w10, [x9, #0xcb4]
100a5afa8:     	cmp	w8, w10
100a5afac:     	b.eq	0x100a5af7c <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x150>
100a5afb0:     	str	w8, [x9, #0xcb4]
100a5afb4:     	adrp	x26, 0x10260f000 <__MergedGlobals.122+0x600>
100a5afb8:     	add	x26, x26, #0xe18
100a5afbc:     	ldr	x1, [x26, #0x310]
100a5afc0:     	ldr	x2, [x1, #0x18]
100a5afc4:     	mov	x0, x25
100a5afc8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a5afcc:     	str	x0, [x26]
100a5afd0:     	tbnz	x0, #0x3f, 0x100a5b034 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x208>
100a5afd4:     	ldrb	w8, [x25, #0x9]
100a5afd8:     	mov	w9, #0x1                ; =1
100a5afdc:     	lsl	x8, x9, x8
100a5afe0:     	add	x8, x25, x8
100a5afe4:     	add	x27, x8, #0x20
100a5afe8:     	add	x8, x27, x0, lsl #4
100a5afec:     	ldr	x26, [x8, #0x8]
100a5aff0:     	cbnz	x26, 0x100a5b098 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x26c>
100a5aff4:     	adrp	x26, 0x10260f000 <__MergedGlobals.122+0x600>
100a5aff8:     	add	x26, x26, #0xe18
100a5affc:     	ldr	x1, [x26, #0x310]
100a5b000:     	ldr	x2, [x1, #0x18]
100a5b004:     	mov	x0, x25
100a5b008:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a5b00c:     	str	x0, [x26]
100a5b010:     	tbnz	x0, #0x3f, 0x100a5b034 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x208>
100a5b014:     	add	x8, x27, x0, lsl #4
100a5b018:     	ldr	x26, [x8, #0x8]
100a5b01c:     	b	0x100a5b030 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x204>
100a5b020:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5b024:     	ldr	x1, [x8, #0x128]
100a5b028:     	bl	0x100a4f8a4 <_GET_STRING_DICT_VALUE>
100a5b02c:     	mov	x26, x0
100a5b030:     	cbnz	x26, 0x100a5b098 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x26c>
100a5b034:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a5b038:     	add	x8, x8, #0x390
100a5b03c:     	ldr	x25, [x8]
100a5b040:     	adrp	x27, 0x102610000 <__MergedGlobals.103+0x340>
100a5b044:     	ldr	x26, [x27, #0x128]
100a5b048:     	ldr	x2, [x26, #0x18]
100a5b04c:     	cmn	x2, #0x1
100a5b050:     	b.ne	0x100a5b06c <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x240>
100a5b054:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5b058:     	ldr	x8, [x8, #0x2c0]
100a5b05c:     	ldr	x8, [x8, #0x78]
100a5b060:     	mov	x0, x26
100a5b064:     	blr	x8
100a5b068:     	mov	x2, x0
100a5b06c:     	ldr	x8, [x25, #0x20]
100a5b070:     	ldrb	w8, [x8, #0xa]
100a5b074:     	cbz	w8, 0x100a5b298 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x46c>
100a5b078:     	add	x3, sp, #0x50
100a5b07c:     	mov	x0, x25
100a5b080:     	mov	x1, x26
100a5b084:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100a5b088:     	ldr	x8, [sp, #0x50]
100a5b08c:     	cbz	x8, 0x100a5b2b0 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x484>
100a5b090:     	ldr	x26, [x8]
100a5b094:     	cbz	x26, 0x100a5b2b0 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x484>
100a5b098:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5b09c:     	add	x8, x8, #0x130
100a5b0a0:     	ldp	x25, x2, [x8]
100a5b0a4:     	mov	x0, x22
100a5b0a8:     	mov	x1, x23
100a5b0ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5b0b0:     	cbz	x0, 0x100a5b17c <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x350>
100a5b0b4:     	mov	x27, x0
100a5b0b8:     	mov	w8, #0xce               ; =206
100a5b0bc:     	str	w8, [x24, #0x28]
100a5b0c0:     	stp	x21, x20, [sp, #0x50]
100a5b0c4:     	str	x19, [sp, #0x60]
100a5b0c8:     	stp	x25, x0, [sp, #0x40]
100a5b0cc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5b0d0:     	ldr	x4, [x8, #0x140]
100a5b0d4:     	add	x2, sp, #0x50
100a5b0d8:     	add	x3, sp, #0x40
100a5b0dc:     	mov	x0, x22
100a5b0e0:     	mov	x1, x26
100a5b0e4:     	bl	0x10241c73c <_CALL_FUNCTION_WITH_ARGS3_KW_SPLIT>
100a5b0e8:     	mov	x25, x0
100a5b0ec:     	ldr	x8, [x27]
100a5b0f0:     	subs	x8, x8, #0x1
100a5b0f4:     	str	x8, [x27]
100a5b0f8:     	b.eq	0x100a5b1a0 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x374>
100a5b0fc:     	cbz	x25, 0x100a5b1b4 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x388>
100a5b100:     	ldr	x8, [x22, #0x38]
100a5b104:     	ldr	x9, [x8, #0x8]
100a5b108:     	ldp	x22, x9, [x9, #0x28]
100a5b10c:     	str	x9, [x8, #0x8]
100a5b110:     	mov	w8, #-0x1               ; =-1
100a5b114:     	str	w8, [x22, #0x40]
100a5b118:     	ldr	x0, [x22, #0x10]
100a5b11c:     	cbz	x0, 0x100a5b134 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x308>
100a5b120:     	str	xzr, [x22, #0x10]
100a5b124:     	ldr	x8, [x0]
100a5b128:     	subs	x8, x8, #0x1
100a5b12c:     	str	x8, [x0]
100a5b130:     	b.eq	0x100a5b204 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x3d8>
100a5b134:     	ldr	x8, [x22]
100a5b138:     	subs	x8, x8, #0x1
100a5b13c:     	str	x8, [x22]
100a5b140:     	b.eq	0x100a5b220 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x3f4>
100a5b144:     	str	xzr, [x22, #0x88]
100a5b148:     	ldr	x8, [x23]
100a5b14c:     	subs	x8, x8, #0x1
100a5b150:     	str	x8, [x23]
100a5b154:     	b.eq	0x100a5b244 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x418>
100a5b158:     	ldr	x8, [x21]
100a5b15c:     	subs	x8, x8, #0x1
100a5b160:     	str	x8, [x21]
100a5b164:     	b.eq	0x100a5b264 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x438>
100a5b168:     	ldr	x8, [x20]
100a5b16c:     	subs	x8, x8, #0x1
100a5b170:     	str	x8, [x20]
100a5b174:     	b.ne	0x100a5b438 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x60c>
100a5b178:     	b	0x100a5b284 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x458>
100a5b17c:     	ldr	q0, [x22, #0x60]
100a5b180:     	str	q0, [sp, #0x20]
100a5b184:     	ldr	x25, [x22, #0x70]
100a5b188:     	str	x25, [sp, #0x30]
100a5b18c:     	stp	xzr, xzr, [x22, #0x68]
100a5b190:     	str	xzr, [x22, #0x60]
100a5b194:     	mov	w1, #0xd3               ; =211
100a5b198:     	cbnz	x25, 0x100a5b1d4 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x3a8>
100a5b19c:     	b	0x100a5b2cc <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x4a0>
100a5b1a0:     	ldr	x8, [x27, #0x8]
100a5b1a4:     	ldr	x8, [x8, #0x30]
100a5b1a8:     	mov	x0, x27
100a5b1ac:     	blr	x8
100a5b1b0:     	cbnz	x25, 0x100a5b100 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x2d4>
100a5b1b4:     	ldr	q0, [x22, #0x60]
100a5b1b8:     	str	q0, [sp, #0x20]
100a5b1bc:     	ldr	x25, [x22, #0x70]
100a5b1c0:     	str	x25, [sp, #0x30]
100a5b1c4:     	stp	xzr, xzr, [x22, #0x68]
100a5b1c8:     	str	xzr, [x22, #0x60]
100a5b1cc:     	mov	w1, #0xce               ; =206
100a5b1d0:     	cbz	x25, 0x100a5b2cc <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x4a0>
100a5b1d4:     	ldr	x8, [x25, #0x18]
100a5b1d8:     	cmp	x8, x24
100a5b1dc:     	b.eq	0x100a5b308 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x4dc>
100a5b1e0:     	mov	x0, x24
100a5b1e4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5b1e8:     	str	x25, [x0, #0x10]
100a5b1ec:     	ldr	x8, [x25]
100a5b1f0:     	add	x8, x8, #0x1
100a5b1f4:     	str	x8, [x25]
100a5b1f8:     	ldr	x8, [sp, #0x30]
100a5b1fc:     	cbnz	x8, 0x100a5b2dc <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x4b0>
100a5b200:     	b	0x100a5b304 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x4d8>
100a5b204:     	ldr	x8, [x0, #0x8]
100a5b208:     	ldr	x8, [x8, #0x30]
100a5b20c:     	blr	x8
100a5b210:     	ldr	x8, [x22]
100a5b214:     	subs	x8, x8, #0x1
100a5b218:     	str	x8, [x22]
100a5b21c:     	b.ne	0x100a5b144 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x318>
100a5b220:     	ldr	x8, [x22, #0x8]
100a5b224:     	ldr	x8, [x8, #0x30]
100a5b228:     	mov	x0, x22
100a5b22c:     	blr	x8
100a5b230:     	str	xzr, [x22, #0x88]
100a5b234:     	ldr	x8, [x23]
100a5b238:     	subs	x8, x8, #0x1
100a5b23c:     	str	x8, [x23]
100a5b240:     	b.ne	0x100a5b158 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x32c>
100a5b244:     	ldr	x8, [x23, #0x8]
100a5b248:     	ldr	x8, [x8, #0x30]
100a5b24c:     	mov	x0, x23
100a5b250:     	blr	x8
100a5b254:     	ldr	x8, [x21]
100a5b258:     	subs	x8, x8, #0x1
100a5b25c:     	str	x8, [x21]
100a5b260:     	b.ne	0x100a5b168 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x33c>
100a5b264:     	ldr	x8, [x21, #0x8]
100a5b268:     	ldr	x8, [x8, #0x30]
100a5b26c:     	mov	x0, x21
100a5b270:     	blr	x8
100a5b274:     	ldr	x8, [x20]
100a5b278:     	subs	x8, x8, #0x1
100a5b27c:     	str	x8, [x20]
100a5b280:     	b.ne	0x100a5b438 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x60c>
100a5b284:     	ldr	x8, [x20, #0x8]
100a5b288:     	ldr	x8, [x8, #0x30]
100a5b28c:     	mov	x0, x20
100a5b290:     	blr	x8
100a5b294:     	b	0x100a5b438 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x60c>
100a5b298:     	add	x3, sp, #0x50
100a5b29c:     	mov	x0, x25
100a5b2a0:     	mov	x1, x26
100a5b2a4:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100a5b2a8:     	ldr	x8, [sp, #0x50]
100a5b2ac:     	cbnz	x8, 0x100a5b090 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x264>
100a5b2b0:     	ldr	x2, [x27, #0x128]
100a5b2b4:     	add	x1, sp, #0x20
100a5b2b8:     	mov	x0, x22
100a5b2bc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a5b2c0:     	mov	w1, #0xce               ; =206
100a5b2c4:     	ldr	x25, [sp, #0x30]
100a5b2c8:     	cbnz	x25, 0x100a5b1d4 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x3a8>
100a5b2cc:     	mov	x0, x24
100a5b2d0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5b2d4:     	ldr	x8, [sp, #0x30]
100a5b2d8:     	cbz	x8, 0x100a5b304 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x4d8>
100a5b2dc:     	ldr	x9, [x8]
100a5b2e0:     	subs	x9, x9, #0x1
100a5b2e4:     	str	x9, [x8]
100a5b2e8:     	b.ne	0x100a5b304 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x4d8>
100a5b2ec:     	ldr	x9, [x8, #0x8]
100a5b2f0:     	ldr	x9, [x9, #0x30]
100a5b2f4:     	mov	x25, x0
100a5b2f8:     	mov	x0, x8
100a5b2fc:     	blr	x9
100a5b300:     	mov	x0, x25
100a5b304:     	str	x0, [sp, #0x30]
100a5b308:     	stp	x20, x19, [sp, #0x10]
100a5b30c:     	stp	x23, x21, [sp]
100a5b310:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a5b314:     	add	x1, x1, #0xc2b
100a5b318:     	mov	x0, x24
100a5b31c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a5b320:     	ldr	x0, [x28, #0xe10]
100a5b324:     	cmp	x24, x0
100a5b328:     	b.ne	0x100a5b34c <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x520>
100a5b32c:     	ldr	x8, [x0]
100a5b330:     	subs	x8, x8, #0x1
100a5b334:     	str	x8, [x0]
100a5b338:     	b.ne	0x100a5b348 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x51c>
100a5b33c:     	ldr	x8, [x0, #0x8]
100a5b340:     	ldr	x8, [x8, #0x30]
100a5b344:     	blr	x8
100a5b348:     	str	xzr, [x28, #0xe10]
100a5b34c:     	ldr	x8, [x22, #0x38]
100a5b350:     	ldr	x9, [x8, #0x8]
100a5b354:     	ldp	x24, x9, [x9, #0x28]
100a5b358:     	str	x9, [x8, #0x8]
100a5b35c:     	mov	w8, #-0x1               ; =-1
100a5b360:     	str	w8, [x24, #0x40]
100a5b364:     	ldr	x0, [x24, #0x10]
100a5b368:     	cbz	x0, 0x100a5b380 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x554>
100a5b36c:     	str	xzr, [x24, #0x10]
100a5b370:     	ldr	x8, [x0]
100a5b374:     	subs	x8, x8, #0x1
100a5b378:     	str	x8, [x0]
100a5b37c:     	b.eq	0x100a5b494 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x668>
100a5b380:     	ldr	x8, [x24]
100a5b384:     	subs	x8, x8, #0x1
100a5b388:     	str	x8, [x24]
100a5b38c:     	b.eq	0x100a5b4b0 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x684>
100a5b390:     	str	xzr, [x24, #0x88]
100a5b394:     	ldr	x8, [x23]
100a5b398:     	subs	x8, x8, #0x1
100a5b39c:     	str	x8, [x23]
100a5b3a0:     	b.eq	0x100a5b4d4 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x6a8>
100a5b3a4:     	ldr	x8, [x21]
100a5b3a8:     	subs	x8, x8, #0x1
100a5b3ac:     	str	x8, [x21]
100a5b3b0:     	b.eq	0x100a5b4f4 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x6c8>
100a5b3b4:     	ldr	x8, [x20]
100a5b3b8:     	subs	x8, x8, #0x1
100a5b3bc:     	str	x8, [x20]
100a5b3c0:     	b.eq	0x100a5b514 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x6e8>
100a5b3c4:     	ldr	x8, [x19]
100a5b3c8:     	subs	x8, x8, #0x1
100a5b3cc:     	str	x8, [x19]
100a5b3d0:     	b.eq	0x100a5b534 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x708>
100a5b3d4:     	ldr	x8, [sp, #0x30]
100a5b3d8:     	ldp	x0, x20, [x22, #0x60]
100a5b3dc:     	ldr	x19, [x22, #0x70]
100a5b3e0:     	ldr	q0, [sp, #0x20]
100a5b3e4:     	str	q0, [x22, #0x60]
100a5b3e8:     	str	x8, [x22, #0x70]
100a5b3ec:     	cbz	x0, 0x100a5b40c <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x5e0>
100a5b3f0:     	ldr	x8, [x0]
100a5b3f4:     	subs	x8, x8, #0x1
100a5b3f8:     	str	x8, [x0]
100a5b3fc:     	b.ne	0x100a5b40c <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x5e0>
100a5b400:     	ldr	x8, [x0, #0x8]
100a5b404:     	ldr	x8, [x8, #0x30]
100a5b408:     	blr	x8
100a5b40c:     	cbz	x20, 0x100a5b430 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x604>
100a5b410:     	ldr	x8, [x20]
100a5b414:     	subs	x8, x8, #0x1
100a5b418:     	str	x8, [x20]
100a5b41c:     	b.ne	0x100a5b430 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x604>
100a5b420:     	ldr	x8, [x20, #0x8]
100a5b424:     	ldr	x8, [x8, #0x30]
100a5b428:     	mov	x0, x20
100a5b42c:     	blr	x8
100a5b430:     	mov	x25, #0x0               ; =0
100a5b434:     	cbz	x19, 0x100a5b458 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x62c>
100a5b438:     	ldr	x8, [x19]
100a5b43c:     	subs	x8, x8, #0x1
100a5b440:     	str	x8, [x19]
100a5b444:     	b.ne	0x100a5b458 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x62c>
100a5b448:     	ldr	x8, [x19, #0x8]
100a5b44c:     	ldr	x8, [x8, #0x30]
100a5b450:     	mov	x0, x19
100a5b454:     	blr	x8
100a5b458:     	ldur	x8, [x29, #-0x58]
100a5b45c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5b460:     	ldr	x9, [x9, #0x10]
100a5b464:     	ldr	x9, [x9]
100a5b468:     	cmp	x9, x8
100a5b46c:     	b.ne	0x100a5b548 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x71c>
100a5b470:     	mov	x0, x25
100a5b474:     	ldp	x29, x30, [sp, #0xc0]
100a5b478:     	ldp	x20, x19, [sp, #0xb0]
100a5b47c:     	ldp	x22, x21, [sp, #0xa0]
100a5b480:     	ldp	x24, x23, [sp, #0x90]
100a5b484:     	ldp	x26, x25, [sp, #0x80]
100a5b488:     	ldp	x28, x27, [sp, #0x70]
100a5b48c:     	add	sp, sp, #0xd0
100a5b490:     	ret
100a5b494:     	ldr	x8, [x0, #0x8]
100a5b498:     	ldr	x8, [x8, #0x30]
100a5b49c:     	blr	x8
100a5b4a0:     	ldr	x8, [x24]
100a5b4a4:     	subs	x8, x8, #0x1
100a5b4a8:     	str	x8, [x24]
100a5b4ac:     	b.ne	0x100a5b390 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x564>
100a5b4b0:     	ldr	x8, [x24, #0x8]
100a5b4b4:     	ldr	x8, [x8, #0x30]
100a5b4b8:     	mov	x0, x24
100a5b4bc:     	blr	x8
100a5b4c0:     	str	xzr, [x24, #0x88]
100a5b4c4:     	ldr	x8, [x23]
100a5b4c8:     	subs	x8, x8, #0x1
100a5b4cc:     	str	x8, [x23]
100a5b4d0:     	b.ne	0x100a5b3a4 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x578>
100a5b4d4:     	ldr	x8, [x23, #0x8]
100a5b4d8:     	ldr	x8, [x8, #0x30]
100a5b4dc:     	mov	x0, x23
100a5b4e0:     	blr	x8
100a5b4e4:     	ldr	x8, [x21]
100a5b4e8:     	subs	x8, x8, #0x1
100a5b4ec:     	str	x8, [x21]
100a5b4f0:     	b.ne	0x100a5b3b4 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x588>
100a5b4f4:     	ldr	x8, [x21, #0x8]
100a5b4f8:     	ldr	x8, [x8, #0x30]
100a5b4fc:     	mov	x0, x21
100a5b500:     	blr	x8
100a5b504:     	ldr	x8, [x20]
100a5b508:     	subs	x8, x8, #0x1
100a5b50c:     	str	x8, [x20]
100a5b510:     	b.ne	0x100a5b3c4 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x598>
100a5b514:     	ldr	x8, [x20, #0x8]
100a5b518:     	ldr	x8, [x8, #0x30]
100a5b51c:     	mov	x0, x20
100a5b520:     	blr	x8
100a5b524:     	ldr	x8, [x19]
100a5b528:     	subs	x8, x8, #0x1
100a5b52c:     	str	x8, [x19]
100a5b530:     	b.ne	0x100a5b3d4 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x5a8>
100a5b534:     	ldr	x8, [x19, #0x8]
100a5b538:     	ldr	x8, [x8, #0x30]
100a5b53c:     	mov	x0, x19
100a5b540:     	blr	x8
100a5b544:     	b	0x100a5b3d4 <_impl_backend$services$desktop_bridge_route_service$$$function__12__copy_request_body_to_file+0x5a8>
100a5b548:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100a5b54c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package>:
100a5b54c:     	stp	x28, x27, [sp, #-0x60]!
100a5b550:     	stp	x26, x25, [sp, #0x10]
100a5b554:     	stp	x24, x23, [sp, #0x20]
100a5b558:     	stp	x22, x21, [sp, #0x30]
100a5b55c:     	stp	x20, x19, [sp, #0x40]
100a5b560:     	stp	x29, x30, [sp, #0x50]
100a5b564:     	add	x29, sp, #0x50
100a5b568:     	sub	sp, sp, #0x220
100a5b56c:     	mov	x21, x0
100a5b570:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5b574:     	ldr	x8, [x8, #0x10]
100a5b578:     	ldr	x8, [x8]
100a5b57c:     	stur	x8, [x29, #-0x60]
100a5b580:     	ldp	x25, x19, [x2]
100a5b584:     	stp	xzr, xzr, [x29, #-0xe0]
100a5b588:     	stur	xzr, [x29, #-0xd0]
100a5b58c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5b590:     	ldr	x22, [x8, #0xe20]
100a5b594:     	cbz	x22, 0x100a5b5d4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x88>
100a5b598:     	ldr	x8, [x22]
100a5b59c:     	cmp	x8, #0x2
100a5b5a0:     	b.lt	0x100a5b5b0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x64>
100a5b5a4:     	sub	x8, x8, #0x1
100a5b5a8:     	str	x8, [x22]
100a5b5ac:     	b	0x100a5b5d4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x88>
100a5b5b0:     	ldr	x9, [x22, #0x10]
100a5b5b4:     	cbz	x9, 0x100a5b5fc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xb0>
100a5b5b8:     	subs	x8, x8, #0x1
100a5b5bc:     	str	x8, [x22]
100a5b5c0:     	b.ne	0x100a5b5d4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x88>
100a5b5c4:     	ldr	x8, [x22, #0x8]
100a5b5c8:     	ldr	x8, [x8, #0x30]
100a5b5cc:     	mov	x0, x22
100a5b5d0:     	blr	x8
100a5b5d4:     	adrp	x20, 0x10260f000 <__MergedGlobals.122+0x600>
100a5b5d8:     	add	x20, x20, #0xd28
100a5b5dc:     	ldr	x1, [x20]
100a5b5e0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a5b5e4:     	ldr	x2, [x8, #0xc10]
100a5b5e8:     	mov	x0, x21
100a5b5ec:     	mov	w3, #0x58               ; =88
100a5b5f0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a5b5f4:     	mov	x22, x0
100a5b5f8:     	str	x0, [x20, #0xf8]
100a5b5fc:     	ldr	x9, [x21, #0x38]
100a5b600:     	add	x10, x22, #0x58
100a5b604:     	ldr	x8, [x9, #0x8]
100a5b608:     	str	x8, [x22, #0x88]
100a5b60c:     	str	x10, [x9, #0x8]
100a5b610:     	cbz	x8, 0x100a5b65c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x110>
100a5b614:     	ldrb	w9, [x8, #0x45]
100a5b618:     	cmp	w9, #0x1
100a5b61c:     	b.eq	0x100a5b63c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xf0>
100a5b620:     	ldr	x9, [x8, #0x38]
100a5b624:     	ldr	x10, [x8, #0x20]
100a5b628:     	ldrsw	x11, [x10, #0xa8]
100a5b62c:     	add	x10, x10, x11, lsl #1
100a5b630:     	add	x10, x10, #0xb8
100a5b634:     	cmp	x9, x10
100a5b638:     	b.lo	0x100a5b65c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x110>
100a5b63c:     	ldr	x9, [x22, #0x80]
100a5b640:     	cbz	x9, 0x100a5b65c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x110>
100a5b644:     	ldr	x8, [x8, #0x28]
100a5b648:     	str	x8, [x9, #0x10]
100a5b64c:     	cbz	x8, 0x100a5b65c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x110>
100a5b650:     	ldr	x9, [x8]
100a5b654:     	add	x9, x9, #0x1
100a5b658:     	str	x9, [x8]
100a5b65c:     	str	wzr, [x22, #0x40]
100a5b660:     	ldr	x8, [x22]
100a5b664:     	add	x8, x8, #0x1
100a5b668:     	str	x8, [x22]
100a5b66c:     	bl	0x100a54ae4 <_module_var_accessor_backend$services$desktop_bridge_route_service$urllib>
100a5b670:     	stp	x19, x21, [sp, #0xa0]
100a5b674:     	str	x25, [sp, #0x98]
100a5b678:     	cbz	x0, 0x100a5c3e0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xe94>
100a5b67c:     	mov	x1, x0
100a5b680:     	adrp	x24, 0x10260f000 <__MergedGlobals.122+0x600>
100a5b684:     	ldr	x2, [x24, #0xfa0]
100a5b688:     	mov	x0, x21
100a5b68c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5b690:     	mov	x23, x0
100a5b694:     	cbz	x0, 0x100a5b714 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1c8>
100a5b698:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5b69c:     	ldr	x2, [x8, #0x148]
100a5b6a0:     	mov	x0, x21
100a5b6a4:     	mov	x1, x23
100a5b6a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5b6ac:     	mov	x20, x0
100a5b6b0:     	ldr	x8, [x23]
100a5b6b4:     	subs	x8, x8, #0x1
100a5b6b8:     	str	x8, [x23]
100a5b6bc:     	b.eq	0x100a5b728 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1dc>
100a5b6c0:     	cbz	x20, 0x100a5b73c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1f0>
100a5b6c4:     	bl	0x100a54ae4 <_module_var_accessor_backend$services$desktop_bridge_route_service$urllib>
100a5b6c8:     	cbz	x0, 0x100a5c430 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xee4>
100a5b6cc:     	mov	x1, x0
100a5b6d0:     	ldr	x2, [x24, #0xfa0]
100a5b6d4:     	mov	x0, x21
100a5b6d8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5b6dc:     	cbz	x0, 0x100a5b9a4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x458>
100a5b6e0:     	mov	x24, x0
100a5b6e4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5b6e8:     	ldr	x2, [x8, #0x150]
100a5b6ec:     	mov	x0, x21
100a5b6f0:     	mov	x1, x24
100a5b6f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5b6f8:     	mov	x23, x0
100a5b6fc:     	ldr	x8, [x24]
100a5b700:     	subs	x8, x8, #0x1
100a5b704:     	str	x8, [x24]
100a5b708:     	b.eq	0x100a5b774 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x228>
100a5b70c:     	cbnz	x23, 0x100a5b788 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x23c>
100a5b710:     	b	0x100a5b9a4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x458>
100a5b714:     	mov	x9, #0x0                ; =0
100a5b718:     	mov	x24, #0x0               ; =0
100a5b71c:     	mov	x19, #0x0               ; =0
100a5b720:     	mov	x20, #0x0               ; =0
100a5b724:     	b	0x100a5b74c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x200>
100a5b728:     	ldr	x8, [x23, #0x8]
100a5b72c:     	ldr	x8, [x8, #0x30]
100a5b730:     	mov	x0, x23
100a5b734:     	blr	x8
100a5b738:     	cbnz	x20, 0x100a5b6c4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x178>
100a5b73c:     	mov	x9, #0x0                ; =0
100a5b740:     	mov	x23, #0x0               ; =0
100a5b744:     	mov	x24, #0x0               ; =0
100a5b748:     	mov	x19, #0x0               ; =0
100a5b74c:     	mov	x10, #0x0               ; =0
100a5b750:     	mov	x27, #0x0               ; =0
100a5b754:     	mov	x26, #0x0               ; =0
100a5b758:     	ldr	q0, [x21, #0x60]
100a5b75c:     	stur	q0, [x29, #-0xe0]
100a5b760:     	ldr	x8, [x21, #0x70]
100a5b764:     	stur	x8, [x29, #-0xd0]
100a5b768:     	stp	xzr, xzr, [x21, #0x68]
100a5b76c:     	str	xzr, [x21, #0x60]
100a5b770:     	b	0x100a5b9fc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x4b0>
100a5b774:     	ldr	x8, [x24, #0x8]
100a5b778:     	ldr	x8, [x8, #0x30]
100a5b77c:     	mov	x0, x24
100a5b780:     	blr	x8
100a5b784:     	cbz	x23, 0x100a5b9a4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x458>
100a5b788:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a5b78c:     	add	x28, x28, #0xf78
100a5b790:     	ldr	x2, [x28, #0x1d0]
100a5b794:     	mov	x0, x21
100a5b798:     	mov	x1, x19
100a5b79c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5b7a0:     	cbz	x0, 0x100a5b7ec <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2a0>
100a5b7a4:     	mov	x25, x0
100a5b7a8:     	mov	w8, #0xd7               ; =215
100a5b7ac:     	str	w8, [x22, #0x28]
100a5b7b0:     	mov	x0, x21
100a5b7b4:     	mov	x1, x23
100a5b7b8:     	mov	x2, x25
100a5b7bc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a5b7c0:     	mov	x24, x0
100a5b7c4:     	ldr	x8, [x23]
100a5b7c8:     	subs	x8, x8, #0x1
100a5b7cc:     	str	x8, [x23]
100a5b7d0:     	b.eq	0x100a5b844 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2f8>
100a5b7d4:     	ldr	x8, [x25]
100a5b7d8:     	subs	x8, x8, #0x1
100a5b7dc:     	str	x8, [x25]
100a5b7e0:     	b.eq	0x100a5b864 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x318>
100a5b7e4:     	cbnz	x24, 0x100a5b878 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x32c>
100a5b7e8:     	b	0x100a5b9a4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x458>
100a5b7ec:     	ldr	q0, [x21, #0x60]
100a5b7f0:     	stur	q0, [x29, #-0xe0]
100a5b7f4:     	ldr	x8, [x21, #0x70]
100a5b7f8:     	stur	x8, [x29, #-0xd0]
100a5b7fc:     	stp	xzr, xzr, [x21, #0x68]
100a5b800:     	str	xzr, [x21, #0x60]
100a5b804:     	ldr	x8, [x20]
100a5b808:     	subs	x8, x8, #0x1
100a5b80c:     	str	x8, [x20]
100a5b810:     	b.ne	0x100a5b824 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2d8>
100a5b814:     	ldr	x8, [x20, #0x8]
100a5b818:     	ldr	x8, [x8, #0x30]
100a5b81c:     	mov	x0, x20
100a5b820:     	blr	x8
100a5b824:     	ldr	x8, [x23]
100a5b828:     	subs	x8, x8, #0x1
100a5b82c:     	str	x8, [x23]
100a5b830:     	b.ne	0x100a5b9dc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x490>
100a5b834:     	ldr	x8, [x23, #0x8]
100a5b838:     	ldr	x8, [x8, #0x30]
100a5b83c:     	mov	x0, x23
100a5b840:     	b	0x100a5b9d8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x48c>
100a5b844:     	ldr	x8, [x23, #0x8]
100a5b848:     	ldr	x8, [x8, #0x30]
100a5b84c:     	mov	x0, x23
100a5b850:     	blr	x8
100a5b854:     	ldr	x8, [x25]
100a5b858:     	subs	x8, x8, #0x1
100a5b85c:     	str	x8, [x25]
100a5b860:     	b.ne	0x100a5b7e4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x298>
100a5b864:     	ldr	x8, [x25, #0x8]
100a5b868:     	ldr	x8, [x8, #0x30]
100a5b86c:     	mov	x0, x25
100a5b870:     	blr	x8
100a5b874:     	cbz	x24, 0x100a5b9a4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x458>
100a5b878:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5b87c:     	ldr	x2, [x8, #0x158]
100a5b880:     	mov	x0, x21
100a5b884:     	mov	x1, x24
100a5b888:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5b88c:     	mov	x23, x0
100a5b890:     	ldr	x8, [x24]
100a5b894:     	subs	x8, x8, #0x1
100a5b898:     	str	x8, [x24]
100a5b89c:     	b.ne	0x100a5b8b0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x364>
100a5b8a0:     	ldr	x8, [x24, #0x8]
100a5b8a4:     	ldr	x8, [x8, #0x30]
100a5b8a8:     	mov	x0, x24
100a5b8ac:     	blr	x8
100a5b8b0:     	cbz	x23, 0x100a5b9a4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x458>
100a5b8b4:     	mov	w8, #0xd7               ; =215
100a5b8b8:     	str	w8, [x22, #0x28]
100a5b8bc:     	mov	x0, x21
100a5b8c0:     	mov	x1, x20
100a5b8c4:     	mov	x2, x23
100a5b8c8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a5b8cc:     	mov	x1, x0
100a5b8d0:     	ldr	x8, [x20]
100a5b8d4:     	subs	x8, x8, #0x1
100a5b8d8:     	str	x8, [x20]
100a5b8dc:     	b.eq	0x100a5be28 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x8dc>
100a5b8e0:     	ldr	x8, [x23]
100a5b8e4:     	subs	x8, x8, #0x1
100a5b8e8:     	str	x8, [x23]
100a5b8ec:     	b.eq	0x100a5be50 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x904>
100a5b8f0:     	cbz	x1, 0x100a5be6c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x920>
100a5b8f4:     	ldr	x2, [x28, #0x160]
100a5b8f8:     	mov	x0, x21
100a5b8fc:     	mov	x25, x1
100a5b900:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5b904:     	mov	x23, x0
100a5b908:     	cbz	x0, 0x100a5c368 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xe1c>
100a5b90c:     	mov	w8, #0xd8               ; =216
100a5b910:     	str	w8, [x22, #0x28]
100a5b914:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5b918:     	ldr	x2, [x8, #0x160]
100a5b91c:     	mov	x0, x21
100a5b920:     	mov	x1, x23
100a5b924:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a5b928:     	mov	x20, x0
100a5b92c:     	ldr	x8, [x23]
100a5b930:     	subs	x8, x8, #0x1
100a5b934:     	str	x8, [x23]
100a5b938:     	b.ne	0x100a5b94c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x400>
100a5b93c:     	ldr	x8, [x23, #0x8]
100a5b940:     	ldr	x8, [x8, #0x30]
100a5b944:     	mov	x0, x23
100a5b948:     	blr	x8
100a5b94c:     	cbz	x20, 0x100a5c378 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xe2c>
100a5b950:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5b954:     	ldr	x24, [x24, #0x3a0]
100a5b958:     	cmp	x20, x24
100a5b95c:     	b.eq	0x100a5be78 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x92c>
100a5b960:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5b964:     	ldr	x8, [x8, #0x380]
100a5b968:     	cmp	x20, x8
100a5b96c:     	b.eq	0x100a5bf18 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x9cc>
100a5b970:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5b974:     	ldr	x8, [x8, #0x388]
100a5b978:     	cmp	x20, x8
100a5b97c:     	b.eq	0x100a5bf18 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x9cc>
100a5b980:     	ldr	x8, [x20, #0x8]
100a5b984:     	ldr	x9, [x8, #0x60]
100a5b988:     	cbz	x9, 0x100a5be80 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x934>
100a5b98c:     	ldr	x9, [x9, #0x48]
100a5b990:     	cbz	x9, 0x100a5be80 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x934>
100a5b994:     	mov	x0, x20
100a5b998:     	blr	x9
100a5b99c:     	sxtw	x0, w0
100a5b9a0:     	b	0x100a5beb4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x968>
100a5b9a4:     	ldr	q0, [x21, #0x60]
100a5b9a8:     	stur	q0, [x29, #-0xe0]
100a5b9ac:     	ldr	x8, [x21, #0x70]
100a5b9b0:     	stur	x8, [x29, #-0xd0]
100a5b9b4:     	stp	xzr, xzr, [x21, #0x68]
100a5b9b8:     	str	xzr, [x21, #0x60]
100a5b9bc:     	ldr	x8, [x20]
100a5b9c0:     	subs	x8, x8, #0x1
100a5b9c4:     	str	x8, [x20]
100a5b9c8:     	b.ne	0x100a5b9dc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x490>
100a5b9cc:     	ldr	x8, [x20, #0x8]
100a5b9d0:     	ldr	x8, [x8, #0x30]
100a5b9d4:     	mov	x0, x20
100a5b9d8:     	blr	x8
100a5b9dc:     	mov	x9, #0x0                ; =0
100a5b9e0:     	mov	x23, #0x0               ; =0
100a5b9e4:     	mov	x24, #0x0               ; =0
100a5b9e8:     	mov	x19, #0x0               ; =0
100a5b9ec:     	mov	x20, #0x0               ; =0
100a5b9f0:     	mov	x10, #0x0               ; =0
100a5b9f4:     	mov	x27, #0x0               ; =0
100a5b9f8:     	mov	x26, #0x0               ; =0
100a5b9fc:     	mov	w1, #0xd7               ; =215
100a5ba00:     	ldur	x25, [x29, #-0xd0]
100a5ba04:     	cbz	x25, 0x100a5ba54 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x508>
100a5ba08:     	ldr	x8, [x25, #0x18]
100a5ba0c:     	cmp	x8, x22
100a5ba10:     	b.eq	0x100a5bac8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x57c>
100a5ba14:     	mov	x0, x22
100a5ba18:     	mov	x21, x23
100a5ba1c:     	mov	x23, x19
100a5ba20:     	mov	x19, x20
100a5ba24:     	mov	x20, x10
100a5ba28:     	mov	x28, x27
100a5ba2c:     	mov	x27, x26
100a5ba30:     	mov	x26, x9
100a5ba34:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5ba38:     	str	x25, [x0, #0x10]
100a5ba3c:     	ldr	x8, [x25]
100a5ba40:     	add	x8, x8, #0x1
100a5ba44:     	str	x8, [x25]
100a5ba48:     	ldur	x8, [x29, #-0xd0]
100a5ba4c:     	cbnz	x8, 0x100a5ba80 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x534>
100a5ba50:     	b	0x100a5baa8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x55c>
100a5ba54:     	mov	x0, x22
100a5ba58:     	mov	x21, x23
100a5ba5c:     	mov	x23, x19
100a5ba60:     	mov	x19, x20
100a5ba64:     	mov	x20, x10
100a5ba68:     	mov	x28, x27
100a5ba6c:     	mov	x27, x26
100a5ba70:     	mov	x26, x9
100a5ba74:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5ba78:     	ldur	x8, [x29, #-0xd0]
100a5ba7c:     	cbz	x8, 0x100a5baa8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x55c>
100a5ba80:     	ldr	x9, [x8]
100a5ba84:     	subs	x9, x9, #0x1
100a5ba88:     	str	x9, [x8]
100a5ba8c:     	b.ne	0x100a5baa8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x55c>
100a5ba90:     	ldr	x9, [x8, #0x8]
100a5ba94:     	ldr	x9, [x9, #0x30]
100a5ba98:     	mov	x25, x0
100a5ba9c:     	mov	x0, x8
100a5baa0:     	blr	x9
100a5baa4:     	mov	x0, x25
100a5baa8:     	stur	x0, [x29, #-0xd0]
100a5baac:     	mov	x9, x26
100a5bab0:     	mov	x26, x27
100a5bab4:     	mov	x27, x28
100a5bab8:     	mov	x10, x20
100a5babc:     	mov	x20, x19
100a5bac0:     	mov	x19, x23
100a5bac4:     	mov	x23, x21
100a5bac8:     	stp	x23, xzr, [sp, #0x48]
100a5bacc:     	str	x23, [sp, #0x90]
100a5bad0:     	mov	x21, x24
100a5bad4:     	stp	x19, x24, [sp, #0x38]
100a5bad8:     	mov	x23, x19
100a5badc:     	mov	x19, x20
100a5bae0:     	stp	x10, x20, [sp, #0x28]
100a5bae4:     	mov	x20, x10
100a5bae8:     	mov	x28, x27
100a5baec:     	stp	x26, x27, [sp, #0x18]
100a5baf0:     	mov	x27, x26
100a5baf4:     	mov	x26, x9
100a5baf8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a5bafc:     	add	x1, x1, #0xbc0
100a5bb00:     	ldp	x24, x8, [sp, #0x98]
100a5bb04:     	stp	x8, x9, [sp, #0x8]
100a5bb08:     	str	x24, [sp]
100a5bb0c:     	mov	x0, x22
100a5bb10:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a5bb14:     	adrp	x25, 0x10260f000 <__MergedGlobals.122+0x600>
100a5bb18:     	ldr	x0, [x25, #0xe20]
100a5bb1c:     	cmp	x22, x0
100a5bb20:     	b.ne	0x100a5bb44 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x5f8>
100a5bb24:     	ldr	x8, [x0]
100a5bb28:     	subs	x8, x8, #0x1
100a5bb2c:     	str	x8, [x0]
100a5bb30:     	b.ne	0x100a5bb40 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x5f4>
100a5bb34:     	ldr	x8, [x0, #0x8]
100a5bb38:     	ldr	x8, [x8, #0x30]
100a5bb3c:     	blr	x8
100a5bb40:     	str	xzr, [x25, #0xe20]
100a5bb44:     	ldr	x8, [sp, #0xa8]
100a5bb48:     	ldr	x8, [x8, #0x38]
100a5bb4c:     	ldr	x9, [x8, #0x8]
100a5bb50:     	ldp	x22, x9, [x9, #0x28]
100a5bb54:     	str	x9, [x8, #0x8]
100a5bb58:     	mov	w8, #-0x1               ; =-1
100a5bb5c:     	str	w8, [x22, #0x40]
100a5bb60:     	ldr	x0, [x22, #0x10]
100a5bb64:     	cbz	x0, 0x100a5bb7c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x630>
100a5bb68:     	str	xzr, [x22, #0x10]
100a5bb6c:     	ldr	x8, [x0]
100a5bb70:     	subs	x8, x8, #0x1
100a5bb74:     	str	x8, [x0]
100a5bb78:     	b.eq	0x100a5be08 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x8bc>
100a5bb7c:     	ldr	x8, [x22]
100a5bb80:     	subs	x8, x8, #0x1
100a5bb84:     	str	x8, [x22]
100a5bb88:     	b.ne	0x100a5bb9c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x650>
100a5bb8c:     	ldr	x8, [x22, #0x8]
100a5bb90:     	ldr	x8, [x8, #0x30]
100a5bb94:     	mov	x0, x22
100a5bb98:     	blr	x8
100a5bb9c:     	str	xzr, [x22, #0x88]
100a5bba0:     	ldur	q0, [x29, #-0xe0]
100a5bba4:     	str	q0, [sp, #0xb0]
100a5bba8:     	ldur	x8, [x29, #-0xd0]
100a5bbac:     	str	x8, [sp, #0xc0]
100a5bbb0:     	stp	xzr, xzr, [x29, #-0xe0]
100a5bbb4:     	stur	xzr, [x29, #-0xd0]
100a5bbb8:     	cbz	x26, 0x100a5bbdc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x690>
100a5bbbc:     	ldr	x8, [x26]
100a5bbc0:     	subs	x8, x8, #0x1
100a5bbc4:     	str	x8, [x26]
100a5bbc8:     	b.ne	0x100a5bbdc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x690>
100a5bbcc:     	ldr	x8, [x26, #0x8]
100a5bbd0:     	ldr	x8, [x8, #0x30]
100a5bbd4:     	mov	x0, x26
100a5bbd8:     	blr	x8
100a5bbdc:     	cbz	x27, 0x100a5bc00 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x6b4>
100a5bbe0:     	ldr	x8, [x27]
100a5bbe4:     	subs	x8, x8, #0x1
100a5bbe8:     	str	x8, [x27]
100a5bbec:     	b.ne	0x100a5bc00 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x6b4>
100a5bbf0:     	ldr	x8, [x27, #0x8]
100a5bbf4:     	ldr	x8, [x8, #0x30]
100a5bbf8:     	mov	x0, x27
100a5bbfc:     	blr	x8
100a5bc00:     	ldr	x22, [sp, #0xa0]
100a5bc04:     	cbz	x28, 0x100a5bc28 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x6dc>
100a5bc08:     	ldr	x8, [x28]
100a5bc0c:     	subs	x8, x8, #0x1
100a5bc10:     	str	x8, [x28]
100a5bc14:     	b.ne	0x100a5bc28 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x6dc>
100a5bc18:     	ldr	x8, [x28, #0x8]
100a5bc1c:     	ldr	x8, [x8, #0x30]
100a5bc20:     	mov	x0, x28
100a5bc24:     	blr	x8
100a5bc28:     	cbz	x20, 0x100a5bc4c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x700>
100a5bc2c:     	ldr	x8, [x20]
100a5bc30:     	subs	x8, x8, #0x1
100a5bc34:     	str	x8, [x20]
100a5bc38:     	b.ne	0x100a5bc4c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x700>
100a5bc3c:     	ldr	x8, [x20, #0x8]
100a5bc40:     	ldr	x8, [x8, #0x30]
100a5bc44:     	mov	x0, x20
100a5bc48:     	blr	x8
100a5bc4c:     	cbz	x19, 0x100a5bc70 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x724>
100a5bc50:     	ldr	x8, [x19]
100a5bc54:     	subs	x8, x8, #0x1
100a5bc58:     	str	x8, [x19]
100a5bc5c:     	b.ne	0x100a5bc70 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x724>
100a5bc60:     	ldr	x8, [x19, #0x8]
100a5bc64:     	ldr	x8, [x8, #0x30]
100a5bc68:     	mov	x0, x19
100a5bc6c:     	blr	x8
100a5bc70:     	cbz	x23, 0x100a5bc94 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x748>
100a5bc74:     	ldr	x8, [x23]
100a5bc78:     	subs	x8, x8, #0x1
100a5bc7c:     	str	x8, [x23]
100a5bc80:     	b.ne	0x100a5bc94 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x748>
100a5bc84:     	ldr	x8, [x23, #0x8]
100a5bc88:     	ldr	x8, [x8, #0x30]
100a5bc8c:     	mov	x0, x23
100a5bc90:     	blr	x8
100a5bc94:     	cbz	x21, 0x100a5bcb8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x76c>
100a5bc98:     	ldr	x8, [x21]
100a5bc9c:     	subs	x8, x8, #0x1
100a5bca0:     	str	x8, [x21]
100a5bca4:     	b.ne	0x100a5bcb8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x76c>
100a5bca8:     	ldr	x8, [x21, #0x8]
100a5bcac:     	ldr	x8, [x8, #0x30]
100a5bcb0:     	mov	x0, x21
100a5bcb4:     	blr	x8
100a5bcb8:     	ldr	x0, [sp, #0x90]
100a5bcbc:     	cbz	x0, 0x100a5bcdc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x790>
100a5bcc0:     	ldr	x8, [x0]
100a5bcc4:     	subs	x8, x8, #0x1
100a5bcc8:     	str	x8, [x0]
100a5bccc:     	b.ne	0x100a5bcdc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x790>
100a5bcd0:     	ldr	x8, [x0, #0x8]
100a5bcd4:     	ldr	x8, [x8, #0x30]
100a5bcd8:     	blr	x8
100a5bcdc:     	ldr	q0, [sp, #0xb0]
100a5bce0:     	stur	q0, [x29, #-0xe0]
100a5bce4:     	ldr	x8, [sp, #0xc0]
100a5bce8:     	stur	x8, [x29, #-0xd0]
100a5bcec:     	ldr	x8, [x24]
100a5bcf0:     	subs	x8, x8, #0x1
100a5bcf4:     	str	x8, [x24]
100a5bcf8:     	ldr	x21, [sp, #0xa8]
100a5bcfc:     	b.eq	0x100a5bdd4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x888>
100a5bd00:     	ldr	x8, [x22]
100a5bd04:     	subs	x8, x8, #0x1
100a5bd08:     	str	x8, [x22]
100a5bd0c:     	b.eq	0x100a5bdf4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x8a8>
100a5bd10:     	ldur	x8, [x29, #-0xd0]
100a5bd14:     	ldp	x0, x20, [x21, #0x60]
100a5bd18:     	ldr	x19, [x21, #0x70]
100a5bd1c:     	ldur	q0, [x29, #-0xe0]
100a5bd20:     	str	q0, [x21, #0x60]
100a5bd24:     	str	x8, [x21, #0x70]
100a5bd28:     	cbz	x0, 0x100a5bd48 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x7fc>
100a5bd2c:     	ldr	x8, [x0]
100a5bd30:     	subs	x8, x8, #0x1
100a5bd34:     	str	x8, [x0]
100a5bd38:     	b.ne	0x100a5bd48 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x7fc>
100a5bd3c:     	ldr	x8, [x0, #0x8]
100a5bd40:     	ldr	x8, [x8, #0x30]
100a5bd44:     	blr	x8
100a5bd48:     	cbz	x20, 0x100a5bd6c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x820>
100a5bd4c:     	ldr	x8, [x20]
100a5bd50:     	subs	x8, x8, #0x1
100a5bd54:     	str	x8, [x20]
100a5bd58:     	b.ne	0x100a5bd6c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x820>
100a5bd5c:     	ldr	x8, [x20, #0x8]
100a5bd60:     	ldr	x8, [x8, #0x30]
100a5bd64:     	mov	x0, x20
100a5bd68:     	blr	x8
100a5bd6c:     	mov	x0, #0x0                ; =0
100a5bd70:     	cbz	x19, 0x100a5bd9c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x850>
100a5bd74:     	ldr	x8, [x19]
100a5bd78:     	subs	x8, x8, #0x1
100a5bd7c:     	str	x8, [x19]
100a5bd80:     	b.ne	0x100a5bd9c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x850>
100a5bd84:     	ldr	x8, [x19, #0x8]
100a5bd88:     	ldr	x8, [x8, #0x30]
100a5bd8c:     	mov	x20, x0
100a5bd90:     	mov	x0, x19
100a5bd94:     	blr	x8
100a5bd98:     	mov	x0, x20
100a5bd9c:     	ldur	x8, [x29, #-0x60]
100a5bda0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5bda4:     	ldr	x9, [x9, #0x10]
100a5bda8:     	ldr	x9, [x9]
100a5bdac:     	cmp	x9, x8
100a5bdb0:     	b.ne	0x100a5c860 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1314>
100a5bdb4:     	add	sp, sp, #0x220
100a5bdb8:     	ldp	x29, x30, [sp, #0x50]
100a5bdbc:     	ldp	x20, x19, [sp, #0x40]
100a5bdc0:     	ldp	x22, x21, [sp, #0x30]
100a5bdc4:     	ldp	x24, x23, [sp, #0x20]
100a5bdc8:     	ldp	x26, x25, [sp, #0x10]
100a5bdcc:     	ldp	x28, x27, [sp], #0x60
100a5bdd0:     	ret
100a5bdd4:     	ldr	x8, [x24, #0x8]
100a5bdd8:     	ldr	x8, [x8, #0x30]
100a5bddc:     	mov	x0, x24
100a5bde0:     	blr	x8
100a5bde4:     	ldr	x8, [x22]
100a5bde8:     	subs	x8, x8, #0x1
100a5bdec:     	str	x8, [x22]
100a5bdf0:     	b.ne	0x100a5bd10 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x7c4>
100a5bdf4:     	ldr	x8, [x22, #0x8]
100a5bdf8:     	ldr	x8, [x8, #0x30]
100a5bdfc:     	mov	x0, x22
100a5be00:     	blr	x8
100a5be04:     	b	0x100a5bd10 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x7c4>
100a5be08:     	ldr	x8, [x0, #0x8]
100a5be0c:     	ldr	x8, [x8, #0x30]
100a5be10:     	blr	x8
100a5be14:     	ldr	x8, [x22]
100a5be18:     	subs	x8, x8, #0x1
100a5be1c:     	str	x8, [x22]
100a5be20:     	b.ne	0x100a5bb9c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x650>
100a5be24:     	b	0x100a5bb8c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x640>
100a5be28:     	ldr	x8, [x20, #0x8]
100a5be2c:     	ldr	x8, [x8, #0x30]
100a5be30:     	mov	x0, x20
100a5be34:     	mov	x20, x1
100a5be38:     	blr	x8
100a5be3c:     	mov	x1, x20
100a5be40:     	ldr	x8, [x23]
100a5be44:     	subs	x8, x8, #0x1
100a5be48:     	str	x8, [x23]
100a5be4c:     	b.ne	0x100a5b8f0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x3a4>
100a5be50:     	ldr	x8, [x23, #0x8]
100a5be54:     	ldr	x8, [x8, #0x30]
100a5be58:     	mov	x0, x23
100a5be5c:     	mov	x20, x1
100a5be60:     	blr	x8
100a5be64:     	mov	x1, x20
100a5be68:     	cbnz	x20, 0x100a5b8f4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x3a8>
100a5be6c:     	mov	x9, #0x0                ; =0
100a5be70:     	mov	x23, #0x0               ; =0
100a5be74:     	b	0x100a5b718 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1cc>
100a5be78:     	mov	x20, x24
100a5be7c:     	b	0x100a5bf48 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x9fc>
100a5be80:     	ldr	x9, [x8, #0x70]
100a5be84:     	cbz	x9, 0x100a5be9c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x950>
100a5be88:     	ldr	x9, [x9]
100a5be8c:     	cbz	x9, 0x100a5be9c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x950>
100a5be90:     	mov	x0, x20
100a5be94:     	blr	x9
100a5be98:     	b	0x100a5beb4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x968>
100a5be9c:     	ldr	x8, [x8, #0x68]
100a5bea0:     	cbz	x8, 0x100a5bf48 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x9fc>
100a5bea4:     	ldr	x8, [x8]
100a5bea8:     	cbz	x8, 0x100a5bf48 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x9fc>
100a5beac:     	mov	x0, x20
100a5beb0:     	blr	x8
100a5beb4:     	cmp	x0, #0x0
100a5beb8:     	b.gt	0x100a5bf48 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x9fc>
100a5bebc:     	cbz	x0, 0x100a5bf18 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x9cc>
100a5bec0:     	ldr	q0, [x21, #0x60]
100a5bec4:     	stur	q0, [x29, #-0xe0]
100a5bec8:     	ldr	x8, [x21, #0x70]
100a5becc:     	stur	x8, [x29, #-0xd0]
100a5bed0:     	stp	xzr, xzr, [x21, #0x68]
100a5bed4:     	str	xzr, [x21, #0x60]
100a5bed8:     	ldr	x8, [x20]
100a5bedc:     	subs	x8, x8, #0x1
100a5bee0:     	str	x8, [x20]
100a5bee4:     	b.ne	0x100a5bef8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x9ac>
100a5bee8:     	ldr	x8, [x20, #0x8]
100a5beec:     	ldr	x8, [x8, #0x30]
100a5bef0:     	mov	x0, x20
100a5bef4:     	blr	x8
100a5bef8:     	mov	x23, #0x0               ; =0
100a5befc:     	mov	x24, #0x0               ; =0
100a5bf00:     	mov	x19, #0x0               ; =0
100a5bf04:     	mov	x20, #0x0               ; =0
100a5bf08:     	mov	x10, #0x0               ; =0
100a5bf0c:     	mov	x27, #0x0               ; =0
100a5bf10:     	mov	x26, #0x0               ; =0
100a5bf14:     	b	0x100a5c3a8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xe5c>
100a5bf18:     	ldr	x8, [x20]
100a5bf1c:     	subs	x8, x8, #0x1
100a5bf20:     	str	x8, [x20]
100a5bf24:     	b.ne	0x100a5bf38 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x9ec>
100a5bf28:     	ldr	x8, [x20, #0x8]
100a5bf2c:     	ldr	x8, [x8, #0x30]
100a5bf30:     	mov	x0, x20
100a5bf34:     	blr	x8
100a5bf38:     	ldr	x1, [x28, #0x48]
100a5bf3c:     	mov	x0, x21
100a5bf40:     	bl	0x1024129d4 <_MAKE_LIST1>
100a5bf44:     	mov	x20, x0
100a5bf48:     	ldr	x2, [x28, #0x10]
100a5bf4c:     	mov	x0, x21
100a5bf50:     	mov	x1, x20
100a5bf54:     	mov	x3, #0x0                ; =0
100a5bf58:     	bl	0x100a5def8 <_LOOKUP_SUBSCRIPT_CONST>
100a5bf5c:     	mov	x23, x0
100a5bf60:     	ldr	x8, [x20]
100a5bf64:     	subs	x8, x8, #0x1
100a5bf68:     	str	x8, [x20]
100a5bf6c:     	b.ne	0x100a5bf80 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xa34>
100a5bf70:     	ldr	x8, [x20, #0x8]
100a5bf74:     	ldr	x8, [x8, #0x30]
100a5bf78:     	mov	x0, x20
100a5bf7c:     	blr	x8
100a5bf80:     	cbz	x23, 0x100a5c368 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xe1c>
100a5bf84:     	cmp	x23, x24
100a5bf88:     	b.eq	0x100a5bfd0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xa84>
100a5bf8c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5bf90:     	ldr	x8, [x8, #0x380]
100a5bf94:     	cmp	x23, x8
100a5bf98:     	b.eq	0x100a5c078 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xb2c>
100a5bf9c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5bfa0:     	ldr	x8, [x8, #0x388]
100a5bfa4:     	cmp	x23, x8
100a5bfa8:     	b.eq	0x100a5c078 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xb2c>
100a5bfac:     	ldr	x8, [x23, #0x8]
100a5bfb0:     	ldr	x9, [x8, #0x60]
100a5bfb4:     	cbz	x9, 0x100a5bfd8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xa8c>
100a5bfb8:     	ldr	x9, [x9, #0x48]
100a5bfbc:     	cbz	x9, 0x100a5bfd8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xa8c>
100a5bfc0:     	mov	x0, x23
100a5bfc4:     	blr	x9
100a5bfc8:     	sxtw	x0, w0
100a5bfcc:     	b	0x100a5c00c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xac0>
100a5bfd0:     	mov	x23, x24
100a5bfd4:     	b	0x100a5c0a8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xb5c>
100a5bfd8:     	ldr	x9, [x8, #0x70]
100a5bfdc:     	cbz	x9, 0x100a5bff4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xaa8>
100a5bfe0:     	ldr	x9, [x9]
100a5bfe4:     	cbz	x9, 0x100a5bff4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xaa8>
100a5bfe8:     	mov	x0, x23
100a5bfec:     	blr	x9
100a5bff0:     	b	0x100a5c00c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xac0>
100a5bff4:     	ldr	x8, [x8, #0x68]
100a5bff8:     	cbz	x8, 0x100a5c0a8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xb5c>
100a5bffc:     	ldr	x8, [x8]
100a5c000:     	cbz	x8, 0x100a5c0a8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xb5c>
100a5c004:     	mov	x0, x23
100a5c008:     	blr	x8
100a5c00c:     	cmp	x0, #0x0
100a5c010:     	b.gt	0x100a5c0a8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xb5c>
100a5c014:     	cbz	x0, 0x100a5c078 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xb2c>
100a5c018:     	ldr	q0, [x21, #0x60]
100a5c01c:     	stur	q0, [x29, #-0xe0]
100a5c020:     	ldr	x8, [x21, #0x70]
100a5c024:     	stur	x8, [x29, #-0xd0]
100a5c028:     	stp	xzr, xzr, [x21, #0x68]
100a5c02c:     	str	xzr, [x21, #0x60]
100a5c030:     	ldr	x8, [x23]
100a5c034:     	subs	x8, x8, #0x1
100a5c038:     	str	x8, [x23]
100a5c03c:     	b.ne	0x100a5c050 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xb04>
100a5c040:     	ldr	x8, [x23, #0x8]
100a5c044:     	ldr	x8, [x8, #0x30]
100a5c048:     	mov	x0, x23
100a5c04c:     	blr	x8
100a5c050:     	mov	x9, x25
100a5c054:     	mov	x23, #0x0               ; =0
100a5c058:     	mov	x24, #0x0               ; =0
100a5c05c:     	mov	x19, #0x0               ; =0
100a5c060:     	mov	x20, #0x0               ; =0
100a5c064:     	mov	x10, #0x0               ; =0
100a5c068:     	mov	x27, #0x0               ; =0
100a5c06c:     	mov	x26, #0x0               ; =0
100a5c070:     	mov	w1, #0xd8               ; =216
100a5c074:     	b	0x100a5ba00 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x4b4>
100a5c078:     	ldr	x8, [x23]
100a5c07c:     	subs	x8, x8, #0x1
100a5c080:     	str	x8, [x23]
100a5c084:     	b.ne	0x100a5c098 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xb4c>
100a5c088:     	ldr	x8, [x23, #0x8]
100a5c08c:     	ldr	x8, [x8, #0x30]
100a5c090:     	mov	x0, x23
100a5c094:     	blr	x8
100a5c098:     	ldr	x23, [x28, #0x48]
100a5c09c:     	ldr	x8, [x23]
100a5c0a0:     	add	x8, x8, #0x1
100a5c0a4:     	str	x8, [x23]
100a5c0a8:     	mov	x0, x23
100a5c0ac:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a5c0b0:     	mov	x20, x0
100a5c0b4:     	ldr	x8, [x23]
100a5c0b8:     	subs	x8, x8, #0x1
100a5c0bc:     	str	x8, [x23]
100a5c0c0:     	b.ne	0x100a5c0d4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xb88>
100a5c0c4:     	ldr	x8, [x23, #0x8]
100a5c0c8:     	ldr	x8, [x8, #0x30]
100a5c0cc:     	mov	x0, x23
100a5c0d0:     	blr	x8
100a5c0d4:     	cbz	x20, 0x100a5c378 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xe2c>
100a5c0d8:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5c0dc:     	ldr	x2, [x8, #0xf40]
100a5c0e0:     	mov	x0, x21
100a5c0e4:     	mov	x1, x20
100a5c0e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5c0ec:     	mov	x23, x0
100a5c0f0:     	ldr	x8, [x20]
100a5c0f4:     	subs	x8, x8, #0x1
100a5c0f8:     	str	x8, [x20]
100a5c0fc:     	b.ne	0x100a5c110 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xbc4>
100a5c100:     	ldr	x8, [x20, #0x8]
100a5c104:     	ldr	x8, [x8, #0x30]
100a5c108:     	mov	x0, x20
100a5c10c:     	blr	x8
100a5c110:     	cbz	x23, 0x100a5c368 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xe1c>
100a5c114:     	mov	w8, #0xd8               ; =216
100a5c118:     	str	w8, [x22, #0x28]
100a5c11c:     	mov	x0, x21
100a5c120:     	mov	x1, x23
100a5c124:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a5c128:     	mov	x26, x0
100a5c12c:     	ldr	x8, [x23]
100a5c130:     	subs	x8, x8, #0x1
100a5c134:     	str	x8, [x23]
100a5c138:     	b.ne	0x100a5c14c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xc00>
100a5c13c:     	ldr	x8, [x23, #0x8]
100a5c140:     	ldr	x8, [x8, #0x30]
100a5c144:     	mov	x0, x23
100a5c148:     	blr	x8
100a5c14c:     	cbz	x26, 0x100a5c3b4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xe68>
100a5c150:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5c154:     	ldr	x2, [x8, #0xf80]
100a5c158:     	mov	x0, x21
100a5c15c:     	mov	x1, x26
100a5c160:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5c164:     	mov	x20, x0
100a5c168:     	cbz	x0, 0x100a5c3d0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xe84>
100a5c16c:     	mov	w8, #0xd9               ; =217
100a5c170:     	str	w8, [x22, #0x28]
100a5c174:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5c178:     	ldr	x2, [x8, #0xf88]
100a5c17c:     	mov	x0, x21
100a5c180:     	mov	x1, x20
100a5c184:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100a5c188:     	mov	x23, x0
100a5c18c:     	ldr	x8, [x20]
100a5c190:     	subs	x8, x8, #0x1
100a5c194:     	str	x8, [x20]
100a5c198:     	b.ne	0x100a5c1ac <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xc60>
100a5c19c:     	ldr	x8, [x20, #0x8]
100a5c1a0:     	ldr	x8, [x8, #0x30]
100a5c1a4:     	mov	x0, x20
100a5c1a8:     	blr	x8
100a5c1ac:     	cbz	x23, 0x100a5c3f8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xeac>
100a5c1b0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5c1b4:     	ldr	x2, [x8, #0x168]
100a5c1b8:     	mov	x0, x21
100a5c1bc:     	mov	x1, x23
100a5c1c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5c1c4:     	mov	x20, x0
100a5c1c8:     	ldr	x8, [x23]
100a5c1cc:     	subs	x8, x8, #0x1
100a5c1d0:     	str	x8, [x23]
100a5c1d4:     	b.ne	0x100a5c1e8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xc9c>
100a5c1d8:     	ldr	x8, [x23, #0x8]
100a5c1dc:     	ldr	x8, [x8, #0x30]
100a5c1e0:     	mov	x0, x23
100a5c1e4:     	blr	x8
100a5c1e8:     	cbz	x20, 0x100a5c3d0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xe84>
100a5c1ec:     	mov	w8, #0xd9               ; =217
100a5c1f0:     	str	w8, [x22, #0x28]
100a5c1f4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5c1f8:     	ldr	x2, [x8, #0x170]
100a5c1fc:     	mov	x0, x21
100a5c200:     	mov	x1, x20
100a5c204:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100a5c208:     	mov	x23, x0
100a5c20c:     	ldr	x8, [x20]
100a5c210:     	subs	x8, x8, #0x1
100a5c214:     	str	x8, [x20]
100a5c218:     	b.ne	0x100a5c22c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xce0>
100a5c21c:     	ldr	x8, [x20, #0x8]
100a5c220:     	ldr	x8, [x8, #0x30]
100a5c224:     	mov	x0, x20
100a5c228:     	blr	x8
100a5c22c:     	cbz	x23, 0x100a5c3f8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xeac>
100a5c230:     	ldr	x2, [x28, #0x20]
100a5c234:     	mov	x0, x21
100a5c238:     	mov	x1, x23
100a5c23c:     	mov	x3, #-0x1               ; =-1
100a5c240:     	bl	0x100a5def8 <_LOOKUP_SUBSCRIPT_CONST>
100a5c244:     	mov	x27, x0
100a5c248:     	ldr	x8, [x23]
100a5c24c:     	subs	x8, x8, #0x1
100a5c250:     	str	x8, [x23]
100a5c254:     	b.ne	0x100a5c268 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xd1c>
100a5c258:     	ldr	x8, [x23, #0x8]
100a5c25c:     	ldr	x8, [x8, #0x30]
100a5c260:     	mov	x0, x23
100a5c264:     	blr	x8
100a5c268:     	cbz	x27, 0x100a5c458 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xf0c>
100a5c26c:     	mov	x19, x28
100a5c270:     	ldr	x2, [x28, #0x1b8]
100a5c274:     	mov	x0, x21
100a5c278:     	mov	x1, x27
100a5c27c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5c280:     	mov	x20, x0
100a5c284:     	cbz	x0, 0x100a5c470 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xf24>
100a5c288:     	mov	w8, #0xda               ; =218
100a5c28c:     	str	x22, [sp, #0x90]
100a5c290:     	str	w8, [x22, #0x28]
100a5c294:     	mov	x0, x21
100a5c298:     	mov	x1, x20
100a5c29c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a5c2a0:     	mov	x23, x0
100a5c2a4:     	ldr	x8, [x20]
100a5c2a8:     	subs	x8, x8, #0x1
100a5c2ac:     	str	x8, [x20]
100a5c2b0:     	b.ne	0x100a5c2c4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xd78>
100a5c2b4:     	ldr	x8, [x20, #0x8]
100a5c2b8:     	ldr	x8, [x8, #0x30]
100a5c2bc:     	mov	x0, x20
100a5c2c0:     	blr	x8
100a5c2c4:     	cbz	x23, 0x100a5c578 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x102c>
100a5c2c8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5c2cc:     	ldr	x2, [x8, #0x108]
100a5c2d0:     	ldr	x0, [sp, #0xa8]
100a5c2d4:     	mov	x1, x23
100a5c2d8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5c2dc:     	mov	x20, x0
100a5c2e0:     	ldr	x8, [x23]
100a5c2e4:     	subs	x8, x8, #0x1
100a5c2e8:     	str	x8, [x23]
100a5c2ec:     	b.ne	0x100a5c300 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xdb4>
100a5c2f0:     	ldr	x8, [x23, #0x8]
100a5c2f4:     	ldr	x8, [x8, #0x30]
100a5c2f8:     	mov	x0, x23
100a5c2fc:     	blr	x8
100a5c300:     	cbz	x20, 0x100a5c4a4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xf58>
100a5c304:     	adrp	x28, 0x102610000 <__MergedGlobals.103+0x340>
100a5c308:     	ldr	x2, [x28, #0x110]
100a5c30c:     	ldr	x0, [sp, #0xa8]
100a5c310:     	ldr	x1, [sp, #0x98]
100a5c314:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5c318:     	cbz	x0, 0x100a5c4b4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xf68>
100a5c31c:     	mov	x24, x0
100a5c320:     	mov	w8, #0xda               ; =218
100a5c324:     	ldr	x9, [sp, #0x90]
100a5c328:     	str	w8, [x9, #0x28]
100a5c32c:     	ldr	x0, [sp, #0xa8]
100a5c330:     	mov	x1, x20
100a5c334:     	mov	x2, x24
100a5c338:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a5c33c:     	mov	x23, x0
100a5c340:     	ldr	x8, [x20]
100a5c344:     	subs	x8, x8, #0x1
100a5c348:     	str	x8, [x20]
100a5c34c:     	b.eq	0x100a5c508 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xfbc>
100a5c350:     	ldr	x8, [x24]
100a5c354:     	subs	x8, x8, #0x1
100a5c358:     	str	x8, [x24]
100a5c35c:     	b.eq	0x100a5c528 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xfdc>
100a5c360:     	cbnz	x23, 0x100a5c53c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xff0>
100a5c364:     	b	0x100a5c578 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x102c>
100a5c368:     	mov	x24, #0x0               ; =0
100a5c36c:     	mov	x19, #0x0               ; =0
100a5c370:     	mov	x20, #0x0               ; =0
100a5c374:     	b	0x100a5c384 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xe38>
100a5c378:     	mov	x23, #0x0               ; =0
100a5c37c:     	mov	x24, #0x0               ; =0
100a5c380:     	mov	x19, #0x0               ; =0
100a5c384:     	mov	x10, #0x0               ; =0
100a5c388:     	mov	x27, #0x0               ; =0
100a5c38c:     	mov	x26, #0x0               ; =0
100a5c390:     	ldr	q0, [x21, #0x60]
100a5c394:     	stur	q0, [x29, #-0xe0]
100a5c398:     	ldr	x8, [x21, #0x70]
100a5c39c:     	stur	x8, [x29, #-0xd0]
100a5c3a0:     	stp	xzr, xzr, [x21, #0x68]
100a5c3a4:     	str	xzr, [x21, #0x60]
100a5c3a8:     	mov	w1, #0xd8               ; =216
100a5c3ac:     	mov	x9, x25
100a5c3b0:     	b	0x100a5ba00 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x4b4>
100a5c3b4:     	mov	x23, #0x0               ; =0
100a5c3b8:     	mov	x24, #0x0               ; =0
100a5c3bc:     	mov	x19, #0x0               ; =0
100a5c3c0:     	mov	x20, #0x0               ; =0
100a5c3c4:     	mov	x10, #0x0               ; =0
100a5c3c8:     	mov	x27, #0x0               ; =0
100a5c3cc:     	b	0x100a5c390 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xe44>
100a5c3d0:     	mov	x23, #0x0               ; =0
100a5c3d4:     	mov	x24, #0x0               ; =0
100a5c3d8:     	mov	x19, #0x0               ; =0
100a5c3dc:     	b	0x100a5c404 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xeb8>
100a5c3e0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5c3e4:     	ldr	x2, [x8, #0xf98]
100a5c3e8:     	sub	x1, x29, #0xe0
100a5c3ec:     	mov	x0, x21
100a5c3f0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a5c3f4:     	b	0x100a5b9dc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x490>
100a5c3f8:     	mov	x24, #0x0               ; =0
100a5c3fc:     	mov	x19, #0x0               ; =0
100a5c400:     	mov	x20, #0x0               ; =0
100a5c404:     	mov	x10, #0x0               ; =0
100a5c408:     	mov	x27, #0x0               ; =0
100a5c40c:     	ldr	q0, [x21, #0x60]
100a5c410:     	stur	q0, [x29, #-0xe0]
100a5c414:     	ldr	x8, [x21, #0x70]
100a5c418:     	stur	x8, [x29, #-0xd0]
100a5c41c:     	stp	xzr, xzr, [x21, #0x68]
100a5c420:     	str	xzr, [x21, #0x60]
100a5c424:     	mov	w1, #0xd9               ; =217
100a5c428:     	mov	x9, x25
100a5c42c:     	b	0x100a5ba00 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x4b4>
100a5c430:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5c434:     	ldr	x2, [x8, #0xf98]
100a5c438:     	sub	x1, x29, #0xe0
100a5c43c:     	mov	x0, x21
100a5c440:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a5c444:     	ldr	x8, [x20]
100a5c448:     	subs	x8, x8, #0x1
100a5c44c:     	str	x8, [x20]
100a5c450:     	b.ne	0x100a5b9dc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x490>
100a5c454:     	b	0x100a5b9cc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x480>
100a5c458:     	mov	x23, #0x0               ; =0
100a5c45c:     	mov	x24, #0x0               ; =0
100a5c460:     	mov	x19, #0x0               ; =0
100a5c464:     	mov	x20, #0x0               ; =0
100a5c468:     	mov	x10, #0x0               ; =0
100a5c46c:     	b	0x100a5c40c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xec0>
100a5c470:     	mov	x23, #0x0               ; =0
100a5c474:     	mov	x24, #0x0               ; =0
100a5c478:     	mov	x19, #0x0               ; =0
100a5c47c:     	mov	x10, #0x0               ; =0
100a5c480:     	ldr	q0, [x21, #0x60]
100a5c484:     	stur	q0, [x29, #-0xe0]
100a5c488:     	ldr	x8, [x21, #0x70]
100a5c48c:     	stur	x8, [x29, #-0xd0]
100a5c490:     	stp	xzr, xzr, [x21, #0x68]
100a5c494:     	str	xzr, [x21, #0x60]
100a5c498:     	mov	w1, #0xda               ; =218
100a5c49c:     	mov	x9, x25
100a5c4a0:     	b	0x100a5ba00 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x4b4>
100a5c4a4:     	mov	x23, #0x0               ; =0
100a5c4a8:     	mov	x24, #0x0               ; =0
100a5c4ac:     	mov	x19, #0x0               ; =0
100a5c4b0:     	b	0x100a5c584 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1038>
100a5c4b4:     	ldr	x9, [sp, #0xa8]
100a5c4b8:     	ldr	q0, [x9, #0x60]
100a5c4bc:     	stur	q0, [x29, #-0xe0]
100a5c4c0:     	ldr	x8, [x9, #0x70]
100a5c4c4:     	stur	x8, [x29, #-0xd0]
100a5c4c8:     	stp	xzr, xzr, [x9, #0x68]
100a5c4cc:     	str	xzr, [x9, #0x60]
100a5c4d0:     	ldr	x8, [x20]
100a5c4d4:     	subs	x8, x8, #0x1
100a5c4d8:     	str	x8, [x20]
100a5c4dc:     	b.ne	0x100a5c4f0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xfa4>
100a5c4e0:     	ldr	x8, [x20, #0x8]
100a5c4e4:     	ldr	x8, [x8, #0x30]
100a5c4e8:     	mov	x0, x20
100a5c4ec:     	blr	x8
100a5c4f0:     	mov	x23, #0x0               ; =0
100a5c4f4:     	mov	x24, #0x0               ; =0
100a5c4f8:     	mov	x19, #0x0               ; =0
100a5c4fc:     	mov	x20, #0x0               ; =0
100a5c500:     	mov	x10, #0x0               ; =0
100a5c504:     	b	0x100a5c5a4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1058>
100a5c508:     	ldr	x8, [x20, #0x8]
100a5c50c:     	ldr	x8, [x8, #0x30]
100a5c510:     	mov	x0, x20
100a5c514:     	blr	x8
100a5c518:     	ldr	x8, [x24]
100a5c51c:     	subs	x8, x8, #0x1
100a5c520:     	str	x8, [x24]
100a5c524:     	b.ne	0x100a5c360 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0xe14>
100a5c528:     	ldr	x8, [x24, #0x8]
100a5c52c:     	ldr	x8, [x8, #0x30]
100a5c530:     	mov	x0, x24
100a5c534:     	blr	x8
100a5c538:     	cbz	x23, 0x100a5c578 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x102c>
100a5c53c:     	mov	x0, x23
100a5c540:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a5c544:     	mov	x20, x0
100a5c548:     	ldr	x8, [x23]
100a5c54c:     	subs	x8, x8, #0x1
100a5c550:     	str	x8, [x23]
100a5c554:     	b.ne	0x100a5c568 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x101c>
100a5c558:     	ldr	x8, [x23, #0x8]
100a5c55c:     	ldr	x8, [x8, #0x30]
100a5c560:     	mov	x0, x23
100a5c564:     	blr	x8
100a5c568:     	cbz	w20, 0x100a5c5b4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1068>
100a5c56c:     	cmn	w20, #0x1
100a5c570:     	b.ne	0x100a5c640 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x10f4>
100a5c574:     	mov	x23, #0x0               ; =0
100a5c578:     	mov	x24, #0x0               ; =0
100a5c57c:     	mov	x19, #0x0               ; =0
100a5c580:     	mov	x20, #0x0               ; =0
100a5c584:     	mov	x10, #0x0               ; =0
100a5c588:     	ldr	x9, [sp, #0xa8]
100a5c58c:     	ldr	q0, [x9, #0x60]
100a5c590:     	stur	q0, [x29, #-0xe0]
100a5c594:     	ldr	x8, [x9, #0x70]
100a5c598:     	stur	x8, [x29, #-0xd0]
100a5c59c:     	stp	xzr, xzr, [x9, #0x68]
100a5c5a0:     	str	xzr, [x9, #0x60]
100a5c5a4:     	mov	w1, #0xda               ; =218
100a5c5a8:     	mov	x9, x25
100a5c5ac:     	ldr	x22, [sp, #0x90]
100a5c5b0:     	b	0x100a5ba00 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x4b4>
100a5c5b4:     	mov	w8, #0xdb               ; =219
100a5c5b8:     	ldp	x9, x1, [sp, #0x90]
100a5c5bc:     	str	w8, [x9, #0x28]
100a5c5c0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5c5c4:     	add	x8, x8, #0xf30
100a5c5c8:     	ldr	x2, [x8]
100a5c5cc:     	ldr	x8, [x8, #0x248]
100a5c5d0:     	add	x3, x8, #0x18
100a5c5d4:     	ldr	x0, [sp, #0xa8]
100a5c5d8:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a5c5dc:     	mov	x24, x0
100a5c5e0:     	mov	x23, #0x0               ; =0
100a5c5e4:     	cbz	x0, 0x100a5c6ac <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1160>
100a5c5e8:     	mov	x28, #0x0               ; =0
100a5c5ec:     	mov	x22, #0x0               ; =0
100a5c5f0:     	mov	x20, #0x0               ; =0
100a5c5f4:     	str	xzr, [sp, #0x88]
100a5c5f8:     	ldr	x8, [sp, #0xa8]
100a5c5fc:     	ldr	x0, [x8, #0x38]
100a5c600:     	bl	0x100a4fbec <_popFrameStack>
100a5c604:     	ldr	x8, [x25]
100a5c608:     	subs	x8, x8, #0x1
100a5c60c:     	str	x8, [x25]
100a5c610:     	b.eq	0x100a5c714 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x11c8>
100a5c614:     	ldr	x8, [x26]
100a5c618:     	subs	x8, x8, #0x1
100a5c61c:     	str	x8, [x26]
100a5c620:     	b.eq	0x100a5c734 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x11e8>
100a5c624:     	ldr	x8, [x27]
100a5c628:     	subs	x8, x8, #0x1
100a5c62c:     	str	x8, [x27]
100a5c630:     	b.eq	0x100a5c754 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1208>
100a5c634:     	ldr	x8, [sp, #0x88]
100a5c638:     	cbnz	x8, 0x100a5c76c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1220>
100a5c63c:     	b	0x100a5c790 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1244>
100a5c640:     	mov	w8, #0xdd               ; =221
100a5c644:     	ldp	x9, x1, [sp, #0x90]
100a5c648:     	str	w8, [x9, #0x28]
100a5c64c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5c650:     	ldr	x2, [x8, #0xd0]
100a5c654:     	ldr	x0, [sp, #0xa8]
100a5c658:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a5c65c:     	str	x0, [sp, #0x88]
100a5c660:     	cbz	x0, 0x100a5c6dc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1190>
100a5c664:     	ldr	x0, [sp, #0x88]
100a5c668:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a5c66c:     	cbz	w0, 0x100a5c864 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1318>
100a5c670:     	cmn	w0, #0x1
100a5c674:     	b.ne	0x100a5c8a8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x135c>
100a5c678:     	mov	x23, #0x0               ; =0
100a5c67c:     	mov	x24, #0x0               ; =0
100a5c680:     	mov	x19, #0x0               ; =0
100a5c684:     	mov	x20, #0x0               ; =0
100a5c688:     	ldr	x9, [sp, #0xa8]
100a5c68c:     	ldr	q0, [x9, #0x60]
100a5c690:     	stur	q0, [x29, #-0xe0]
100a5c694:     	ldr	x8, [x9, #0x70]
100a5c698:     	stur	x8, [x29, #-0xd0]
100a5c69c:     	stp	xzr, xzr, [x9, #0x68]
100a5c6a0:     	str	xzr, [x9, #0x60]
100a5c6a4:     	mov	w1, #0xde               ; =222
100a5c6a8:     	b	0x100a5ccc8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x177c>
100a5c6ac:     	mov	x19, #0x0               ; =0
100a5c6b0:     	mov	x20, #0x0               ; =0
100a5c6b4:     	mov	x10, #0x0               ; =0
100a5c6b8:     	ldr	x9, [sp, #0xa8]
100a5c6bc:     	ldr	q0, [x9, #0x60]
100a5c6c0:     	stur	q0, [x29, #-0xe0]
100a5c6c4:     	ldr	x8, [x9, #0x70]
100a5c6c8:     	stur	x8, [x29, #-0xd0]
100a5c6cc:     	stp	xzr, xzr, [x9, #0x68]
100a5c6d0:     	str	xzr, [x9, #0x60]
100a5c6d4:     	mov	w1, #0xdb               ; =219
100a5c6d8:     	b	0x100a5c5a8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x105c>
100a5c6dc:     	mov	x23, #0x0               ; =0
100a5c6e0:     	mov	x24, #0x0               ; =0
100a5c6e4:     	mov	x19, #0x0               ; =0
100a5c6e8:     	mov	x20, #0x0               ; =0
100a5c6ec:     	mov	x10, #0x0               ; =0
100a5c6f0:     	ldr	x9, [sp, #0xa8]
100a5c6f4:     	ldr	q0, [x9, #0x60]
100a5c6f8:     	stur	q0, [x29, #-0xe0]
100a5c6fc:     	ldr	x8, [x9, #0x70]
100a5c700:     	stur	x8, [x29, #-0xd0]
100a5c704:     	stp	xzr, xzr, [x9, #0x68]
100a5c708:     	str	xzr, [x9, #0x60]
100a5c70c:     	mov	w1, #0xdd               ; =221
100a5c710:     	b	0x100a5c5a8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x105c>
100a5c714:     	ldr	x8, [x25, #0x8]
100a5c718:     	ldr	x8, [x8, #0x30]
100a5c71c:     	mov	x0, x25
100a5c720:     	blr	x8
100a5c724:     	ldr	x8, [x26]
100a5c728:     	subs	x8, x8, #0x1
100a5c72c:     	str	x8, [x26]
100a5c730:     	b.ne	0x100a5c624 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x10d8>
100a5c734:     	ldr	x8, [x26, #0x8]
100a5c738:     	ldr	x8, [x8, #0x30]
100a5c73c:     	mov	x0, x26
100a5c740:     	blr	x8
100a5c744:     	ldr	x8, [x27]
100a5c748:     	subs	x8, x8, #0x1
100a5c74c:     	str	x8, [x27]
100a5c750:     	b.ne	0x100a5c634 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x10e8>
100a5c754:     	ldr	x8, [x27, #0x8]
100a5c758:     	ldr	x8, [x8, #0x30]
100a5c75c:     	mov	x0, x27
100a5c760:     	blr	x8
100a5c764:     	ldr	x8, [sp, #0x88]
100a5c768:     	cbz	x8, 0x100a5c790 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1244>
100a5c76c:     	ldr	x9, [sp, #0x88]
100a5c770:     	ldr	x8, [x9]
100a5c774:     	subs	x8, x8, #0x1
100a5c778:     	str	x8, [x9]
100a5c77c:     	b.ne	0x100a5c790 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1244>
100a5c780:     	ldr	x0, [sp, #0x88]
100a5c784:     	ldr	x8, [x0, #0x8]
100a5c788:     	ldr	x8, [x8, #0x30]
100a5c78c:     	blr	x8
100a5c790:     	cbz	x20, 0x100a5c7b4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1268>
100a5c794:     	ldr	x8, [x20]
100a5c798:     	subs	x8, x8, #0x1
100a5c79c:     	str	x8, [x20]
100a5c7a0:     	b.ne	0x100a5c7b4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1268>
100a5c7a4:     	ldr	x8, [x20, #0x8]
100a5c7a8:     	ldr	x8, [x8, #0x30]
100a5c7ac:     	mov	x0, x20
100a5c7b0:     	blr	x8
100a5c7b4:     	cbz	x22, 0x100a5c7d8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x128c>
100a5c7b8:     	ldr	x8, [x22]
100a5c7bc:     	subs	x8, x8, #0x1
100a5c7c0:     	str	x8, [x22]
100a5c7c4:     	b.ne	0x100a5c7d8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x128c>
100a5c7c8:     	ldr	x8, [x22, #0x8]
100a5c7cc:     	ldr	x8, [x8, #0x30]
100a5c7d0:     	mov	x0, x22
100a5c7d4:     	blr	x8
100a5c7d8:     	cbz	x28, 0x100a5c7fc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x12b0>
100a5c7dc:     	ldr	x8, [x28]
100a5c7e0:     	subs	x8, x8, #0x1
100a5c7e4:     	str	x8, [x28]
100a5c7e8:     	b.ne	0x100a5c7fc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x12b0>
100a5c7ec:     	ldr	x8, [x28, #0x8]
100a5c7f0:     	ldr	x8, [x8, #0x30]
100a5c7f4:     	mov	x0, x28
100a5c7f8:     	blr	x8
100a5c7fc:     	cbz	x23, 0x100a5c820 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x12d4>
100a5c800:     	ldr	x8, [x23]
100a5c804:     	subs	x8, x8, #0x1
100a5c808:     	str	x8, [x23]
100a5c80c:     	b.ne	0x100a5c820 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x12d4>
100a5c810:     	ldr	x8, [x23, #0x8]
100a5c814:     	ldr	x8, [x8, #0x30]
100a5c818:     	mov	x0, x23
100a5c81c:     	blr	x8
100a5c820:     	ldr	x9, [sp, #0x98]
100a5c824:     	ldr	x8, [x9]
100a5c828:     	subs	x8, x8, #0x1
100a5c82c:     	str	x8, [x9]
100a5c830:     	b.ne	0x100a5c844 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x12f8>
100a5c834:     	ldr	x0, [sp, #0x98]
100a5c838:     	ldr	x8, [x0, #0x8]
100a5c83c:     	ldr	x8, [x8, #0x30]
100a5c840:     	blr	x8
100a5c844:     	ldr	x19, [sp, #0xa0]
100a5c848:     	ldr	x8, [x19]
100a5c84c:     	subs	x8, x8, #0x1
100a5c850:     	str	x8, [x19]
100a5c854:     	mov	x0, x24
100a5c858:     	b.ne	0x100a5bd9c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x850>
100a5c85c:     	b	0x100a5bd84 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x838>
100a5c860:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100a5c864:     	mov	w8, #0xdf               ; =223
100a5c868:     	ldp	x9, x1, [sp, #0x90]
100a5c86c:     	str	w8, [x9, #0x28]
100a5c870:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5c874:     	add	x8, x8, #0xf30
100a5c878:     	ldr	x2, [x8]
100a5c87c:     	ldr	x8, [x8, #0x250]
100a5c880:     	add	x3, x8, #0x18
100a5c884:     	ldr	x0, [sp, #0xa8]
100a5c888:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a5c88c:     	mov	x24, x0
100a5c890:     	mov	x23, #0x0               ; =0
100a5c894:     	cbz	x0, 0x100a5cc60 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1714>
100a5c898:     	mov	x28, #0x0               ; =0
100a5c89c:     	mov	x22, #0x0               ; =0
100a5c8a0:     	mov	x20, #0x0               ; =0
100a5c8a4:     	b	0x100a5c5f8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x10ac>
100a5c8a8:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100a5c8ac:     	mov	x1, x0
100a5c8b0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5c8b4:     	ldr	x2, [x8, #0x188]
100a5c8b8:     	ldr	x0, [sp, #0xa8]
100a5c8bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5c8c0:     	mov	x20, x0
100a5c8c4:     	cbz	x0, 0x100a5cc8c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1740>
100a5c8c8:     	mov	w8, #0xe0               ; =224
100a5c8cc:     	ldr	x9, [sp, #0x90]
100a5c8d0:     	str	w8, [x9, #0x28]
100a5c8d4:     	ldr	x8, [sp, #0x88]
100a5c8d8:     	stur	x8, [x29, #-0x80]
100a5c8dc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5c8e0:     	add	x8, x8, #0x190
100a5c8e4:     	ldp	x9, x4, [x8]
100a5c8e8:     	sub	x2, x29, #0x80
100a5c8ec:     	add	x3, x9, #0x18
100a5c8f0:     	ldr	x0, [sp, #0xa8]
100a5c8f4:     	mov	x1, x20
100a5c8f8:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100a5c8fc:     	mov	x23, x0
100a5c900:     	ldr	x8, [x20]
100a5c904:     	subs	x8, x8, #0x1
100a5c908:     	str	x8, [x20]
100a5c90c:     	b.ne	0x100a5c920 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x13d4>
100a5c910:     	ldr	x8, [x20, #0x8]
100a5c914:     	ldr	x8, [x8, #0x30]
100a5c918:     	mov	x0, x20
100a5c91c:     	blr	x8
100a5c920:     	cbz	x23, 0x100a5cc9c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1750>
100a5c924:     	ldr	x8, [x23]
100a5c928:     	subs	x8, x8, #0x1
100a5c92c:     	str	x8, [x23]
100a5c930:     	b.ne	0x100a5c944 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x13f8>
100a5c934:     	ldr	x8, [x23, #0x8]
100a5c938:     	ldr	x8, [x8, #0x30]
100a5c93c:     	mov	x0, x23
100a5c940:     	blr	x8
100a5c944:     	mov	w8, #0xe1               ; =225
100a5c948:     	ldp	x9, x1, [sp, #0x90]
100a5c94c:     	str	w8, [x9, #0x28]
100a5c950:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5c954:     	ldr	x2, [x8, #0x1a0]
100a5c958:     	ldr	x0, [sp, #0xa8]
100a5c95c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a5c960:     	cbz	x0, 0x100a5ccd4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1788>
100a5c964:     	ldr	x8, [x0]
100a5c968:     	subs	x8, x8, #0x1
100a5c96c:     	str	x8, [x0]
100a5c970:     	b.ne	0x100a5c980 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1434>
100a5c974:     	ldr	x8, [x0, #0x8]
100a5c978:     	ldr	x8, [x8, #0x30]
100a5c97c:     	blr	x8
100a5c980:     	bl	0x100a5e22c <_module_var_accessor_backend$services$desktop_bridge_route_service$secrets>
100a5c984:     	cbz	x0, 0x100a5dd78 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x282c>
100a5c988:     	mov	x1, x0
100a5c98c:     	mov	w8, #0xe2               ; =226
100a5c990:     	ldr	x9, [sp, #0x90]
100a5c994:     	str	w8, [x9, #0x28]
100a5c998:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5c99c:     	add	x8, x8, #0x1b0
100a5c9a0:     	ldp	x2, x8, [x8]
100a5c9a4:     	ldr	x3, [x8, #0x18]
100a5c9a8:     	ldr	x0, [sp, #0xa8]
100a5c9ac:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a5c9b0:     	mov	x20, x0
100a5c9b4:     	cbz	x0, 0x100a5cd08 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x17bc>
100a5c9b8:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
100a5c9bc:     	mov	x1, x0
100a5c9c0:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5c9c4:     	ldr	x2, [x8, #0xeb8]
100a5c9c8:     	ldr	x0, [sp, #0xa8]
100a5c9cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5c9d0:     	mov	x23, x0
100a5c9d4:     	cbz	x0, 0x100a5ce1c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x18d0>
100a5c9d8:     	ldr	x2, [x19, #0x48]
100a5c9dc:     	ldr	x0, [sp, #0xa8]
100a5c9e0:     	mov	x1, x20
100a5c9e4:     	bl	0x10241882c <_BUILTIN_FORMAT>
100a5c9e8:     	cbz	x0, 0x100a5cd94 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1848>
100a5c9ec:     	mov	x24, x0
100a5c9f0:     	ldr	x21, [sp, #0xa8]
100a5c9f4:     	mov	x0, x21
100a5c9f8:     	mov	w1, #0x2                ; =2
100a5c9fc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a5ca00:     	mov	x22, x0
100a5ca04:     	str	x24, [x0, #0x18]
100a5ca08:     	ldr	x2, [x28, #0x110]
100a5ca0c:     	mov	x0, x21
100a5ca10:     	ldr	x1, [sp, #0x98]
100a5ca14:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5ca18:     	cbz	x0, 0x100a5cd38 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x17ec>
100a5ca1c:     	mov	x24, x0
100a5ca20:     	ldr	x2, [x19, #0x48]
100a5ca24:     	ldr	x0, [sp, #0xa8]
100a5ca28:     	mov	x1, x24
100a5ca2c:     	bl	0x10241882c <_BUILTIN_FORMAT>
100a5ca30:     	mov	x28, x0
100a5ca34:     	ldr	x8, [x24]
100a5ca38:     	subs	x8, x8, #0x1
100a5ca3c:     	str	x8, [x24]
100a5ca40:     	b.ne	0x100a5ca54 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1508>
100a5ca44:     	ldr	x8, [x24, #0x8]
100a5ca48:     	ldr	x8, [x8, #0x30]
100a5ca4c:     	mov	x0, x24
100a5ca50:     	blr	x8
100a5ca54:     	cbz	x28, 0x100a5cd38 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x17ec>
100a5ca58:     	str	x28, [x22, #0x20]
100a5ca5c:     	ldr	x0, [x19, #0x48]
100a5ca60:     	mov	x1, x22
100a5ca64:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100a5ca68:     	mov	x24, x0
100a5ca6c:     	ldr	x8, [x22]
100a5ca70:     	subs	x8, x8, #0x1
100a5ca74:     	str	x8, [x22]
100a5ca78:     	b.ne	0x100a5ca8c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1540>
100a5ca7c:     	ldr	x8, [x22, #0x8]
100a5ca80:     	ldr	x8, [x8, #0x30]
100a5ca84:     	mov	x0, x22
100a5ca88:     	blr	x8
100a5ca8c:     	mov	w8, #0xe3               ; =227
100a5ca90:     	ldr	x9, [sp, #0x90]
100a5ca94:     	str	w8, [x9, #0x28]
100a5ca98:     	ldr	x8, [sp, #0x88]
100a5ca9c:     	stp	x8, x24, [x29, #-0x80]
100a5caa0:     	sub	x2, x29, #0x80
100a5caa4:     	ldr	x0, [sp, #0xa8]
100a5caa8:     	mov	x1, x23
100a5caac:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a5cab0:     	mov	x22, x0
100a5cab4:     	ldr	x8, [x23]
100a5cab8:     	subs	x8, x8, #0x1
100a5cabc:     	str	x8, [x23]
100a5cac0:     	b.eq	0x100a5cde4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1898>
100a5cac4:     	ldr	x8, [x24]
100a5cac8:     	subs	x8, x8, #0x1
100a5cacc:     	str	x8, [x24]
100a5cad0:     	b.eq	0x100a5ce04 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x18b8>
100a5cad4:     	cbz	x22, 0x100a5ce18 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x18cc>
100a5cad8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5cadc:     	ldr	x2, [x8, #0x1c0]
100a5cae0:     	str	xzr, [sp]
100a5cae4:     	ldr	x0, [sp, #0xa8]
100a5cae8:     	mov	x1, x22
100a5caec:     	mov	x3, #0x0                ; =0
100a5caf0:     	mov	x4, #0x0                ; =0
100a5caf4:     	mov	x5, #0x0                ; =0
100a5caf8:     	mov	x6, #0x0                ; =0
100a5cafc:     	mov	x7, #0x0                ; =0
100a5cb00:     	bl	0x10240c868 <_BUILTIN_OPEN>
100a5cb04:     	str	x0, [sp, #0x80]
100a5cb08:     	cbz	x0, 0x100a5ce48 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x18fc>
100a5cb0c:     	ldr	x2, [x19, #0xb0]
100a5cb10:     	ldr	x0, [sp, #0xa8]
100a5cb14:     	ldr	x1, [sp, #0x80]
100a5cb18:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100a5cb1c:     	mov	x23, x0
100a5cb20:     	cbz	x0, 0x100a5ce80 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1934>
100a5cb24:     	mov	w8, #0xe5               ; =229
100a5cb28:     	ldr	x9, [sp, #0x90]
100a5cb2c:     	str	w8, [x9, #0x28]
100a5cb30:     	ldr	x0, [sp, #0xa8]
100a5cb34:     	mov	x1, x23
100a5cb38:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a5cb3c:     	str	x0, [sp, #0x78]
100a5cb40:     	ldr	x8, [x23]
100a5cb44:     	subs	x8, x8, #0x1
100a5cb48:     	str	x8, [x23]
100a5cb4c:     	b.ne	0x100a5cb60 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1614>
100a5cb50:     	ldr	x8, [x23, #0x8]
100a5cb54:     	ldr	x8, [x8, #0x30]
100a5cb58:     	mov	x0, x23
100a5cb5c:     	blr	x8
100a5cb60:     	ldr	x8, [sp, #0x78]
100a5cb64:     	cbz	x8, 0x100a5ce88 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x193c>
100a5cb68:     	ldr	x2, [x19, #0xb8]
100a5cb6c:     	ldr	x0, [sp, #0xa8]
100a5cb70:     	ldr	x1, [sp, #0x80]
100a5cb74:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100a5cb78:     	str	x0, [sp, #0x70]
100a5cb7c:     	cbz	x0, 0x100a5ce90 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1944>
100a5cb80:     	ldr	x9, [sp, #0x78]
100a5cb84:     	ldr	x8, [x9]
100a5cb88:     	add	x8, x8, #0x1
100a5cb8c:     	str	x8, [x9]
100a5cb90:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5cb94:     	ldr	x2, [x8, #0x1c8]
100a5cb98:     	ldr	x0, [sp, #0xa8]
100a5cb9c:     	ldr	x1, [sp, #0x98]
100a5cba0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5cba4:     	cbz	x0, 0x100a5d8a4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2358>
100a5cba8:     	mov	x28, x0
100a5cbac:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5cbb0:     	ldr	x2, [x8, #0xea0]
100a5cbb4:     	ldr	x0, [sp, #0xa8]
100a5cbb8:     	ldr	x1, [sp, #0x98]
100a5cbbc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5cbc0:     	cbz	x0, 0x100a5d724 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x21d8>
100a5cbc4:     	mov	x24, x0
100a5cbc8:     	mov	w8, #0xe6               ; =230
100a5cbcc:     	ldr	x9, [sp, #0x90]
100a5cbd0:     	str	w8, [x9, #0x28]
100a5cbd4:     	ldr	x9, [sp, #0xa0]
100a5cbd8:     	ldr	x8, [sp, #0x78]
100a5cbdc:     	stp	x9, x8, [x29, #-0x80]
100a5cbe0:     	stur	x0, [x29, #-0x70]
100a5cbe4:     	sub	x2, x29, #0x80
100a5cbe8:     	ldr	x0, [sp, #0xa8]
100a5cbec:     	mov	x1, x28
100a5cbf0:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100a5cbf4:     	mov	x23, x0
100a5cbf8:     	ldr	x8, [x28]
100a5cbfc:     	subs	x8, x8, #0x1
100a5cc00:     	str	x8, [x28]
100a5cc04:     	b.eq	0x100a5d870 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2324>
100a5cc08:     	ldr	x8, [x24]
100a5cc0c:     	subs	x8, x8, #0x1
100a5cc10:     	str	x8, [x24]
100a5cc14:     	b.eq	0x100a5d890 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2344>
100a5cc18:     	cbz	x23, 0x100a5d8a4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2358>
100a5cc1c:     	mov	w8, #0xe5               ; =229
100a5cc20:     	ldr	x9, [sp, #0x90]
100a5cc24:     	str	w8, [x9, #0x28]
100a5cc28:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5cc2c:     	ldr	x2, [x8, #0x60]
100a5cc30:     	ldr	x0, [sp, #0xa8]
100a5cc34:     	ldr	x1, [sp, #0x70]
100a5cc38:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100a5cc3c:     	cbnz	x0, 0x100a5db2c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x25e0>
100a5cc40:     	ldr	x9, [sp, #0xa8]
100a5cc44:     	ldr	q0, [x9, #0x60]
100a5cc48:     	stur	q0, [x29, #-0xe0]
100a5cc4c:     	ldr	x8, [x9, #0x70]
100a5cc50:     	stur	x8, [x29, #-0xd0]
100a5cc54:     	stp	xzr, xzr, [x9, #0x68]
100a5cc58:     	str	xzr, [x9, #0x60]
100a5cc5c:     	b	0x100a5dd30 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x27e4>
100a5cc60:     	mov	x19, #0x0               ; =0
100a5cc64:     	mov	x20, #0x0               ; =0
100a5cc68:     	ldr	x9, [sp, #0xa8]
100a5cc6c:     	ldr	q0, [x9, #0x60]
100a5cc70:     	stur	q0, [x29, #-0xe0]
100a5cc74:     	ldr	x8, [x9, #0x70]
100a5cc78:     	stur	x8, [x29, #-0xd0]
100a5cc7c:     	stp	xzr, xzr, [x9, #0x68]
100a5cc80:     	str	xzr, [x9, #0x60]
100a5cc84:     	mov	w1, #0xdf               ; =223
100a5cc88:     	b	0x100a5ccc8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x177c>
100a5cc8c:     	mov	x23, #0x0               ; =0
100a5cc90:     	mov	x24, #0x0               ; =0
100a5cc94:     	mov	x19, #0x0               ; =0
100a5cc98:     	b	0x100a5cca8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x175c>
100a5cc9c:     	mov	x24, #0x0               ; =0
100a5cca0:     	mov	x19, #0x0               ; =0
100a5cca4:     	mov	x20, #0x0               ; =0
100a5cca8:     	ldr	x9, [sp, #0xa8]
100a5ccac:     	ldr	q0, [x9, #0x60]
100a5ccb0:     	stur	q0, [x29, #-0xe0]
100a5ccb4:     	ldr	x8, [x9, #0x70]
100a5ccb8:     	stur	x8, [x29, #-0xd0]
100a5ccbc:     	stp	xzr, xzr, [x9, #0x68]
100a5ccc0:     	str	xzr, [x9, #0x60]
100a5ccc4:     	mov	w1, #0xe0               ; =224
100a5ccc8:     	mov	x9, x25
100a5cccc:     	ldr	x10, [sp, #0x88]
100a5ccd0:     	b	0x100a5c5ac <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1060>
100a5ccd4:     	mov	x23, #0x0               ; =0
100a5ccd8:     	mov	x24, #0x0               ; =0
100a5ccdc:     	mov	x19, #0x0               ; =0
100a5cce0:     	mov	x20, #0x0               ; =0
100a5cce4:     	ldr	x9, [sp, #0xa8]
100a5cce8:     	ldr	q0, [x9, #0x60]
100a5ccec:     	stur	q0, [x29, #-0xe0]
100a5ccf0:     	ldr	x8, [x9, #0x70]
100a5ccf4:     	stur	x8, [x29, #-0xd0]
100a5ccf8:     	stp	xzr, xzr, [x9, #0x68]
100a5ccfc:     	str	xzr, [x9, #0x60]
100a5cd00:     	mov	w1, #0xe1               ; =225
100a5cd04:     	b	0x100a5ccc8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x177c>
100a5cd08:     	mov	x23, #0x0               ; =0
100a5cd0c:     	mov	x24, #0x0               ; =0
100a5cd10:     	mov	x19, #0x0               ; =0
100a5cd14:     	ldr	x9, [sp, #0xa8]
100a5cd18:     	ldr	q0, [x9, #0x60]
100a5cd1c:     	stur	q0, [x29, #-0xe0]
100a5cd20:     	ldr	x8, [x9, #0x70]
100a5cd24:     	stur	x8, [x29, #-0xd0]
100a5cd28:     	stp	xzr, xzr, [x9, #0x68]
100a5cd2c:     	str	xzr, [x9, #0x60]
100a5cd30:     	mov	w1, #0xe2               ; =226
100a5cd34:     	b	0x100a5ccc8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x177c>
100a5cd38:     	ldr	x9, [sp, #0xa8]
100a5cd3c:     	ldr	q0, [x9, #0x60]
100a5cd40:     	stur	q0, [x29, #-0xe0]
100a5cd44:     	ldr	x8, [x9, #0x70]
100a5cd48:     	stur	x8, [x29, #-0xd0]
100a5cd4c:     	stp	xzr, xzr, [x9, #0x68]
100a5cd50:     	str	xzr, [x9, #0x60]
100a5cd54:     	ldr	x8, [x23]
100a5cd58:     	subs	x8, x8, #0x1
100a5cd5c:     	str	x8, [x23]
100a5cd60:     	b.ne	0x100a5cd74 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1828>
100a5cd64:     	ldr	x8, [x23, #0x8]
100a5cd68:     	ldr	x8, [x8, #0x30]
100a5cd6c:     	mov	x0, x23
100a5cd70:     	blr	x8
100a5cd74:     	ldr	x8, [x22]
100a5cd78:     	subs	x8, x8, #0x1
100a5cd7c:     	str	x8, [x22]
100a5cd80:     	b.ne	0x100a5cdd0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1884>
100a5cd84:     	ldr	x8, [x22, #0x8]
100a5cd88:     	ldr	x8, [x8, #0x30]
100a5cd8c:     	mov	x0, x22
100a5cd90:     	b	0x100a5cdcc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1880>
100a5cd94:     	ldr	x9, [sp, #0xa8]
100a5cd98:     	ldr	q0, [x9, #0x60]
100a5cd9c:     	stur	q0, [x29, #-0xe0]
100a5cda0:     	ldr	x8, [x9, #0x70]
100a5cda4:     	stur	x8, [x29, #-0xd0]
100a5cda8:     	stp	xzr, xzr, [x9, #0x68]
100a5cdac:     	str	xzr, [x9, #0x60]
100a5cdb0:     	ldr	x8, [x23]
100a5cdb4:     	subs	x8, x8, #0x1
100a5cdb8:     	str	x8, [x23]
100a5cdbc:     	b.ne	0x100a5cdd0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1884>
100a5cdc0:     	ldr	x8, [x23, #0x8]
100a5cdc4:     	ldr	x8, [x8, #0x30]
100a5cdc8:     	mov	x0, x23
100a5cdcc:     	blr	x8
100a5cdd0:     	mov	x23, #0x0               ; =0
100a5cdd4:     	mov	x24, #0x0               ; =0
100a5cdd8:     	mov	x19, #0x0               ; =0
100a5cddc:     	mov	w1, #0xe3               ; =227
100a5cde0:     	b	0x100a5ccc8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x177c>
100a5cde4:     	ldr	x8, [x23, #0x8]
100a5cde8:     	ldr	x8, [x8, #0x30]
100a5cdec:     	mov	x0, x23
100a5cdf0:     	blr	x8
100a5cdf4:     	ldr	x8, [x24]
100a5cdf8:     	subs	x8, x8, #0x1
100a5cdfc:     	str	x8, [x24]
100a5ce00:     	b.ne	0x100a5cad4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1588>
100a5ce04:     	ldr	x8, [x24, #0x8]
100a5ce08:     	ldr	x8, [x8, #0x30]
100a5ce0c:     	mov	x0, x24
100a5ce10:     	blr	x8
100a5ce14:     	cbnz	x22, 0x100a5cad8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x158c>
100a5ce18:     	mov	x23, #0x0               ; =0
100a5ce1c:     	mov	x24, #0x0               ; =0
100a5ce20:     	mov	x19, #0x0               ; =0
100a5ce24:     	ldr	x9, [sp, #0xa8]
100a5ce28:     	ldr	q0, [x9, #0x60]
100a5ce2c:     	stur	q0, [x29, #-0xe0]
100a5ce30:     	ldr	x8, [x9, #0x70]
100a5ce34:     	stur	x8, [x29, #-0xd0]
100a5ce38:     	stp	xzr, xzr, [x9, #0x68]
100a5ce3c:     	str	xzr, [x9, #0x60]
100a5ce40:     	mov	w1, #0xe3               ; =227
100a5ce44:     	b	0x100a5ccc8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x177c>
100a5ce48:     	mov	x28, #0x0               ; =0
100a5ce4c:     	mov	x23, #0x0               ; =0
100a5ce50:     	ldr	x9, [sp, #0xa8]
100a5ce54:     	ldr	q0, [x9, #0x60]
100a5ce58:     	stur	q0, [x29, #-0xe0]
100a5ce5c:     	ldr	x8, [x9, #0x70]
100a5ce60:     	stur	x8, [x29, #-0xd0]
100a5ce64:     	stp	xzr, xzr, [x9, #0x68]
100a5ce68:     	str	xzr, [x9, #0x60]
100a5ce6c:     	str	x8, [sp, #0x160]
100a5ce70:     	ldur	q0, [x29, #-0xe0]
100a5ce74:     	str	q0, [sp, #0x150]
100a5ce78:     	mov	w24, #0xe5              ; =229
100a5ce7c:     	b	0x100a5cf50 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1a04>
100a5ce80:     	stp	xzr, xzr, [sp, #0x70]
100a5ce84:     	b	0x100a5ce98 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x194c>
100a5ce88:     	stp	xzr, xzr, [sp, #0x70]
100a5ce8c:     	b	0x100a5ce94 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1948>
100a5ce90:     	str	xzr, [sp, #0x70]
100a5ce94:     	mov	x23, #0x0               ; =0
100a5ce98:     	mov	x28, #0x0               ; =0
100a5ce9c:     	ldr	x9, [sp, #0xa8]
100a5cea0:     	ldr	q0, [x9, #0x60]
100a5cea4:     	stur	q0, [x29, #-0xe0]
100a5cea8:     	ldr	x8, [x9, #0x70]
100a5ceac:     	stur	x8, [x29, #-0xd0]
100a5ceb0:     	stp	xzr, xzr, [x9, #0x68]
100a5ceb4:     	str	xzr, [x9, #0x60]
100a5ceb8:     	mov	w24, #0xe5              ; =229
100a5cebc:     	ldur	q0, [x29, #-0xe0]
100a5cec0:     	str	q0, [sp, #0x150]
100a5cec4:     	ldur	x8, [x29, #-0xd0]
100a5cec8:     	str	x8, [sp, #0x160]
100a5cecc:     	stp	xzr, xzr, [x29, #-0xd8]
100a5ced0:     	stur	xzr, [x29, #-0xe0]
100a5ced4:     	ldr	x9, [sp, #0x80]
100a5ced8:     	ldr	x8, [x9]
100a5cedc:     	subs	x8, x8, #0x1
100a5cee0:     	str	x8, [x9]
100a5cee4:     	b.ne	0x100a5cef8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x19ac>
100a5cee8:     	ldr	x0, [sp, #0x80]
100a5ceec:     	ldr	x8, [x0, #0x8]
100a5cef0:     	ldr	x8, [x8, #0x30]
100a5cef4:     	blr	x8
100a5cef8:     	ldr	x8, [sp, #0x78]
100a5cefc:     	cbz	x8, 0x100a5cf24 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x19d8>
100a5cf00:     	ldr	x9, [sp, #0x78]
100a5cf04:     	ldr	x8, [x9]
100a5cf08:     	subs	x8, x8, #0x1
100a5cf0c:     	str	x8, [x9]
100a5cf10:     	b.ne	0x100a5cf24 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x19d8>
100a5cf14:     	ldr	x0, [sp, #0x78]
100a5cf18:     	ldr	x8, [x0, #0x8]
100a5cf1c:     	ldr	x8, [x8, #0x30]
100a5cf20:     	blr	x8
100a5cf24:     	ldr	x8, [sp, #0x70]
100a5cf28:     	cbz	x8, 0x100a5cf50 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1a04>
100a5cf2c:     	ldr	x9, [sp, #0x70]
100a5cf30:     	ldr	x8, [x9]
100a5cf34:     	subs	x8, x8, #0x1
100a5cf38:     	str	x8, [x9]
100a5cf3c:     	b.ne	0x100a5cf50 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1a04>
100a5cf40:     	ldr	x0, [sp, #0x70]
100a5cf44:     	ldr	x8, [x0, #0x8]
100a5cf48:     	ldr	x8, [x8, #0x30]
100a5cf4c:     	blr	x8
100a5cf50:     	ldr	q0, [sp, #0x150]
100a5cf54:     	str	q0, [sp, #0x130]
100a5cf58:     	ldr	x8, [sp, #0x160]
100a5cf5c:     	str	x8, [sp, #0x140]
100a5cf60:     	stp	xzr, xzr, [x29, #-0xd8]
100a5cf64:     	stur	xzr, [x29, #-0xe0]
100a5cf68:     	ldr	x8, [sp, #0xa8]
100a5cf6c:     	ldr	x8, [x8, #0x140]
100a5cf70:     	str	x8, [sp, #0x78]
100a5cf74:     	cbz	x8, 0x100a5cf88 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1a3c>
100a5cf78:     	ldr	x9, [sp, #0x78]
100a5cf7c:     	ldr	x8, [x9]
100a5cf80:     	add	x8, x8, #0x1
100a5cf84:     	str	x8, [x9]
100a5cf88:     	ldr	x21, [sp, #0x140]
100a5cf8c:     	cbz	x21, 0x100a5cfb8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1a6c>
100a5cf90:     	cbz	w24, 0x100a5cff0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1aa4>
100a5cf94:     	ldr	x0, [sp, #0x90]
100a5cf98:     	mov	x1, x24
100a5cf9c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5cfa0:     	mov	x24, x0
100a5cfa4:     	str	x21, [x0, #0x10]
100a5cfa8:     	ldr	x8, [x21]
100a5cfac:     	add	x8, x8, #0x1
100a5cfb0:     	str	x8, [x21]
100a5cfb4:     	b	0x100a5cfc8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1a7c>
100a5cfb8:     	ldr	x0, [sp, #0x90]
100a5cfbc:     	mov	x1, x24
100a5cfc0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5cfc4:     	mov	x24, x0
100a5cfc8:     	ldr	x0, [sp, #0x140]
100a5cfcc:     	cbz	x0, 0x100a5cfec <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1aa0>
100a5cfd0:     	ldr	x8, [x0]
100a5cfd4:     	subs	x8, x8, #0x1
100a5cfd8:     	str	x8, [x0]
100a5cfdc:     	b.ne	0x100a5cfec <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1aa0>
100a5cfe0:     	ldr	x8, [x0, #0x8]
100a5cfe4:     	ldr	x8, [x8, #0x30]
100a5cfe8:     	blr	x8
100a5cfec:     	str	x24, [sp, #0x140]
100a5cff0:     	add	x1, sp, #0x130
100a5cff4:     	ldr	x21, [sp, #0xa8]
100a5cff8:     	mov	x0, x21
100a5cffc:     	bl	0x100a52df8 <_PUBLISH_CURRENT_EXCEPTION>
100a5d000:     	ldr	x8, [x21, #0x140]
100a5d004:     	ldr	x1, [x8, #0x8]
100a5d008:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5d00c:     	ldr	x8, [x8, #0x1e8]
100a5d010:     	ldr	x2, [x8]
100a5d014:     	mov	x0, x21
100a5d018:     	bl	0x100a52f38 <_EXCEPTION_MATCH_BOOL>
100a5d01c:     	ldr	x8, [x21, #0x140]
100a5d020:     	str	x8, [sp, #0x80]
100a5d024:     	cbz	w0, 0x100a5d200 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1cb4>
100a5d028:     	ldr	x9, [sp, #0x80]
100a5d02c:     	ldr	x8, [x9]
100a5d030:     	add	x8, x8, #0x1
100a5d034:     	str	x8, [x9]
100a5d038:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100a5d03c:     	mov	x1, x0
100a5d040:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5d044:     	ldr	x2, [x8, #0x120]
100a5d048:     	ldr	x0, [sp, #0xa8]
100a5d04c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5d050:     	cbz	x0, 0x100a5d09c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1b50>
100a5d054:     	mov	x24, x0
100a5d058:     	mov	w8, #0xed               ; =237
100a5d05c:     	ldr	x9, [sp, #0x90]
100a5d060:     	str	w8, [x9, #0x28]
100a5d064:     	ldr	x0, [sp, #0xa8]
100a5d068:     	mov	x1, x24
100a5d06c:     	mov	x2, x22
100a5d070:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a5d074:     	mov	x21, x0
100a5d078:     	ldr	x8, [x24]
100a5d07c:     	subs	x8, x8, #0x1
100a5d080:     	str	x8, [x24]
100a5d084:     	b.ne	0x100a5d098 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1b4c>
100a5d088:     	ldr	x8, [x24, #0x8]
100a5d08c:     	ldr	x8, [x8, #0x30]
100a5d090:     	mov	x0, x24
100a5d094:     	blr	x8
100a5d098:     	cbnz	x21, 0x100a5d16c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1c20>
100a5d09c:     	ldr	x9, [sp, #0xa8]
100a5d0a0:     	ldr	q0, [x9, #0x60]
100a5d0a4:     	stur	q0, [x29, #-0xe0]
100a5d0a8:     	ldr	x8, [x9, #0x70]
100a5d0ac:     	stp	xzr, xzr, [x9, #0x68]
100a5d0b0:     	str	xzr, [x9, #0x60]
100a5d0b4:     	str	x8, [sp, #0x120]
100a5d0b8:     	ldur	q0, [x29, #-0xe0]
100a5d0bc:     	str	q0, [sp, #0x110]
100a5d0c0:     	stp	xzr, xzr, [x29, #-0xd8]
100a5d0c4:     	stur	xzr, [x29, #-0xe0]
100a5d0c8:     	ldr	x19, [x9, #0x140]
100a5d0cc:     	cbz	x19, 0x100a5d0dc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1b90>
100a5d0d0:     	ldr	x8, [x19]
100a5d0d4:     	add	x8, x8, #0x1
100a5d0d8:     	str	x8, [x19]
100a5d0dc:     	ldr	x21, [sp, #0x120]
100a5d0e0:     	ldr	x0, [sp, #0x90]
100a5d0e4:     	mov	w1, #0xed               ; =237
100a5d0e8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5d0ec:     	mov	x24, x0
100a5d0f0:     	cbz	x21, 0x100a5d104 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1bb8>
100a5d0f4:     	str	x21, [x24, #0x10]
100a5d0f8:     	ldr	x8, [x21]
100a5d0fc:     	add	x8, x8, #0x1
100a5d100:     	str	x8, [x21]
100a5d104:     	ldr	x0, [sp, #0x120]
100a5d108:     	cbz	x0, 0x100a5d128 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1bdc>
100a5d10c:     	ldr	x8, [x0]
100a5d110:     	subs	x8, x8, #0x1
100a5d114:     	str	x8, [x0]
100a5d118:     	b.ne	0x100a5d128 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1bdc>
100a5d11c:     	ldr	x8, [x0, #0x8]
100a5d120:     	ldr	x8, [x8, #0x30]
100a5d124:     	blr	x8
100a5d128:     	str	x24, [sp, #0x120]
100a5d12c:     	add	x1, sp, #0x110
100a5d130:     	ldr	x21, [sp, #0xa8]
100a5d134:     	mov	x0, x21
100a5d138:     	bl	0x100a52df8 <_PUBLISH_CURRENT_EXCEPTION>
100a5d13c:     	ldr	x8, [x21, #0x140]
100a5d140:     	ldr	x1, [x8, #0x8]
100a5d144:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5d148:     	ldr	x8, [x8, #0x160]
100a5d14c:     	ldr	x2, [x8]
100a5d150:     	mov	x0, x21
100a5d154:     	bl	0x100a52f38 <_EXCEPTION_MATCH_BOOL>
100a5d158:     	cbz	w0, 0x100a5d48c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1f40>
100a5d15c:     	ldr	x8, [sp, #0xa8]
100a5d160:     	ldr	x21, [x8, #0x140]
100a5d164:     	str	x19, [x8, #0x140]
100a5d168:     	cbz	x21, 0x100a5d18c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1c40>
100a5d16c:     	ldr	x8, [x21]
100a5d170:     	subs	x8, x8, #0x1
100a5d174:     	str	x8, [x21]
100a5d178:     	b.ne	0x100a5d18c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1c40>
100a5d17c:     	ldr	x8, [x21, #0x8]
100a5d180:     	ldr	x8, [x8, #0x30]
100a5d184:     	mov	x0, x21
100a5d188:     	blr	x8
100a5d18c:     	ldr	x0, [sp, #0x80]
100a5d190:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a5d194:     	cbz	x0, 0x100a5d1dc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1c90>
100a5d198:     	mov	x24, x0
100a5d19c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5d1a0:     	ldr	x1, [x8, #0x1d0]
100a5d1a4:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100a5d1a8:     	mov	x19, x0
100a5d1ac:     	ldr	x8, [x24]
100a5d1b0:     	subs	x8, x8, #0x1
100a5d1b4:     	str	x8, [x24]
100a5d1b8:     	b.ne	0x100a5d1cc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1c80>
100a5d1bc:     	ldr	x8, [x24, #0x8]
100a5d1c0:     	ldr	x8, [x8, #0x30]
100a5d1c4:     	mov	x0, x24
100a5d1c8:     	blr	x8
100a5d1cc:     	cmp	w19, #0x1
100a5d1d0:     	b.eq	0x100a5d52c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1fe0>
100a5d1d4:     	cmn	w19, #0x1
100a5d1d8:     	b.ne	0x100a5d57c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2030>
100a5d1dc:     	ldr	x9, [sp, #0xa8]
100a5d1e0:     	ldr	q0, [x9, #0x60]
100a5d1e4:     	stur	q0, [x29, #-0xe0]
100a5d1e8:     	ldr	x8, [x9, #0x70]
100a5d1ec:     	stur	x8, [x29, #-0xd0]
100a5d1f0:     	stp	xzr, xzr, [x9, #0x68]
100a5d1f4:     	str	xzr, [x9, #0x60]
100a5d1f8:     	mov	w21, #0xf0              ; =240
100a5d1fc:     	b	0x100a5d7b0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2264>
100a5d200:     	ldr	x8, [sp, #0x80]
100a5d204:     	ldr	x1, [x8, #0x8]
100a5d208:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5d20c:     	ldr	x8, [x8, #0xe0]
100a5d210:     	ldr	x2, [x8]
100a5d214:     	ldr	x0, [sp, #0xa8]
100a5d218:     	bl	0x100a52f38 <_EXCEPTION_MATCH_BOOL>
100a5d21c:     	cbz	w0, 0x100a5d4f0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1fa4>
100a5d220:     	ldr	x21, [sp, #0xa8]
100a5d224:     	ldr	x9, [x21, #0x140]
100a5d228:     	ldr	x8, [x9]
100a5d22c:     	add	x8, x8, #0x1
100a5d230:     	str	x9, [sp, #0x80]
100a5d234:     	str	x8, [x9]
100a5d238:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100a5d23c:     	mov	x1, x0
100a5d240:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5d244:     	ldr	x2, [x8, #0x120]
100a5d248:     	mov	x0, x21
100a5d24c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5d250:     	cbz	x0, 0x100a5d29c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1d50>
100a5d254:     	mov	x24, x0
100a5d258:     	mov	w8, #0xf5               ; =245
100a5d25c:     	ldr	x9, [sp, #0x90]
100a5d260:     	str	w8, [x9, #0x28]
100a5d264:     	ldr	x0, [sp, #0xa8]
100a5d268:     	mov	x1, x24
100a5d26c:     	mov	x2, x22
100a5d270:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a5d274:     	mov	x21, x0
100a5d278:     	ldr	x8, [x24]
100a5d27c:     	subs	x8, x8, #0x1
100a5d280:     	str	x8, [x24]
100a5d284:     	b.ne	0x100a5d298 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1d4c>
100a5d288:     	ldr	x8, [x24, #0x8]
100a5d28c:     	ldr	x8, [x8, #0x30]
100a5d290:     	mov	x0, x24
100a5d294:     	blr	x8
100a5d298:     	cbnz	x21, 0x100a5d378 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1e2c>
100a5d29c:     	ldr	x9, [sp, #0xa8]
100a5d2a0:     	ldr	q0, [x9, #0x60]
100a5d2a4:     	stur	q0, [x29, #-0xe0]
100a5d2a8:     	ldr	x8, [x9, #0x70]
100a5d2ac:     	stp	xzr, xzr, [x9, #0x68]
100a5d2b0:     	str	xzr, [x9, #0x60]
100a5d2b4:     	str	x8, [sp, #0x120]
100a5d2b8:     	ldur	q0, [x29, #-0xe0]
100a5d2bc:     	str	q0, [sp, #0x110]
100a5d2c0:     	stp	xzr, xzr, [x29, #-0xd8]
100a5d2c4:     	stur	xzr, [x29, #-0xe0]
100a5d2c8:     	ldr	x8, [x9, #0x140]
100a5d2cc:     	str	x8, [sp, #0x70]
100a5d2d0:     	cbz	x8, 0x100a5d2e4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1d98>
100a5d2d4:     	ldr	x9, [sp, #0x70]
100a5d2d8:     	ldr	x8, [x9]
100a5d2dc:     	add	x8, x8, #0x1
100a5d2e0:     	str	x8, [x9]
100a5d2e4:     	ldr	x21, [sp, #0x120]
100a5d2e8:     	ldr	x0, [sp, #0x90]
100a5d2ec:     	mov	w1, #0xf5               ; =245
100a5d2f0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5d2f4:     	mov	x24, x0
100a5d2f8:     	cbz	x21, 0x100a5d30c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1dc0>
100a5d2fc:     	str	x21, [x24, #0x10]
100a5d300:     	ldr	x8, [x21]
100a5d304:     	add	x8, x8, #0x1
100a5d308:     	str	x8, [x21]
100a5d30c:     	ldr	x0, [sp, #0x120]
100a5d310:     	cbz	x0, 0x100a5d330 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1de4>
100a5d314:     	ldr	x8, [x0]
100a5d318:     	subs	x8, x8, #0x1
100a5d31c:     	str	x8, [x0]
100a5d320:     	b.ne	0x100a5d330 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1de4>
100a5d324:     	ldr	x8, [x0, #0x8]
100a5d328:     	ldr	x8, [x8, #0x30]
100a5d32c:     	blr	x8
100a5d330:     	str	x24, [sp, #0x120]
100a5d334:     	add	x1, sp, #0x110
100a5d338:     	ldr	x21, [sp, #0xa8]
100a5d33c:     	mov	x0, x21
100a5d340:     	bl	0x100a52df8 <_PUBLISH_CURRENT_EXCEPTION>
100a5d344:     	ldr	x8, [x21, #0x140]
100a5d348:     	ldr	x1, [x8, #0x8]
100a5d34c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5d350:     	ldr	x8, [x8, #0x160]
100a5d354:     	ldr	x2, [x8]
100a5d358:     	mov	x0, x21
100a5d35c:     	bl	0x100a52f38 <_EXCEPTION_MATCH_BOOL>
100a5d360:     	cbz	w0, 0x100a5d604 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x20b8>
100a5d364:     	ldr	x8, [sp, #0xa8]
100a5d368:     	ldr	x21, [x8, #0x140]
100a5d36c:     	ldr	x9, [sp, #0x70]
100a5d370:     	str	x9, [x8, #0x140]
100a5d374:     	cbz	x21, 0x100a5d398 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1e4c>
100a5d378:     	ldr	x8, [x21]
100a5d37c:     	subs	x8, x8, #0x1
100a5d380:     	str	x8, [x21]
100a5d384:     	b.ne	0x100a5d398 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1e4c>
100a5d388:     	ldr	x8, [x21, #0x8]
100a5d38c:     	ldr	x8, [x8, #0x30]
100a5d390:     	mov	x0, x21
100a5d394:     	blr	x8
100a5d398:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5d39c:     	ldr	x2, [x8, #0xf30]
100a5d3a0:     	ldr	x0, [sp, #0xa8]
100a5d3a4:     	ldr	x1, [sp, #0x98]
100a5d3a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5d3ac:     	str	x0, [sp, #0x70]
100a5d3b0:     	cbz	x0, 0x100a5d790 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2244>
100a5d3b4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5d3b8:     	add	x8, x8, #0x1e8
100a5d3bc:     	ldp	x9, x24, [x8]
100a5d3c0:     	str	x9, [sp, #0x58]
100a5d3c4:     	ldr	x21, [sp, #0xa8]
100a5d3c8:     	mov	x0, x21
100a5d3cc:     	mov	w1, #0x2                ; =2
100a5d3d0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a5d3d4:     	ldr	x8, [x24]
100a5d3d8:     	add	x8, x8, #0x1
100a5d3dc:     	str	x8, [x24]
100a5d3e0:     	str	x0, [sp, #0x68]
100a5d3e4:     	str	x24, [x0, #0x18]
100a5d3e8:     	ldr	x2, [x19, #0x48]
100a5d3ec:     	mov	x0, x21
100a5d3f0:     	ldr	x1, [sp, #0x80]
100a5d3f4:     	bl	0x10241882c <_BUILTIN_FORMAT>
100a5d3f8:     	cbz	x0, 0x100a5d698 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x214c>
100a5d3fc:     	ldr	x21, [sp, #0x68]
100a5d400:     	str	x0, [x21, #0x20]
100a5d404:     	ldr	x0, [x19, #0x48]
100a5d408:     	mov	x1, x21
100a5d40c:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100a5d410:     	str	x0, [sp, #0x60]
100a5d414:     	ldr	x8, [x21]
100a5d418:     	subs	x8, x8, #0x1
100a5d41c:     	str	x8, [x21]
100a5d420:     	b.ne	0x100a5d434 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1ee8>
100a5d424:     	ldr	x0, [sp, #0x68]
100a5d428:     	ldr	x8, [x0, #0x8]
100a5d42c:     	ldr	x8, [x8, #0x30]
100a5d430:     	blr	x8
100a5d434:     	mov	w8, #0xf8               ; =248
100a5d438:     	ldr	x9, [sp, #0x90]
100a5d43c:     	str	w8, [x9, #0x28]
100a5d440:     	ldp	x9, x8, [sp, #0x58]
100a5d444:     	stp	x9, x8, [x29, #-0xc0]
100a5d448:     	sub	x2, x29, #0xc0
100a5d44c:     	ldr	x0, [sp, #0xa8]
100a5d450:     	ldr	x19, [sp, #0x70]
100a5d454:     	mov	x1, x19
100a5d458:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a5d45c:     	mov	x24, x0
100a5d460:     	ldr	x8, [x19]
100a5d464:     	subs	x8, x8, #0x1
100a5d468:     	str	x8, [x19]
100a5d46c:     	b.eq	0x100a5d758 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x220c>
100a5d470:     	ldr	x9, [sp, #0x60]
100a5d474:     	ldr	x8, [x9]
100a5d478:     	subs	x8, x8, #0x1
100a5d47c:     	str	x8, [x9]
100a5d480:     	b.eq	0x100a5d77c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2230>
100a5d484:     	cbnz	x24, 0x100a5d5ac <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2060>
100a5d488:     	b	0x100a5d790 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2244>
100a5d48c:     	sub	x1, x29, #0xe0
100a5d490:     	ldr	x0, [sp, #0xa8]
100a5d494:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a5d498:     	tbz	w0, #0x0, 0x100a5deb8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x296c>
100a5d49c:     	mov	w21, #0x0               ; =0
100a5d4a0:     	ldur	x8, [x29, #-0xd0]
100a5d4a4:     	cbz	x8, 0x100a5d4c4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1f78>
100a5d4a8:     	ldr	x9, [x8, #0x18]
100a5d4ac:     	ldr	x10, [sp, #0x90]
100a5d4b0:     	cmp	x9, x10
100a5d4b4:     	b.ne	0x100a5d4c4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1f78>
100a5d4b8:     	ldr	w8, [x8, #0x24]
100a5d4bc:     	ldr	x9, [sp, #0x90]
100a5d4c0:     	str	w8, [x9, #0x28]
100a5d4c4:     	ldur	q0, [x29, #-0xe0]
100a5d4c8:     	stur	q0, [x29, #-0xc0]
100a5d4cc:     	ldur	x8, [x29, #-0xd0]
100a5d4d0:     	stur	x8, [x29, #-0xb0]
100a5d4d4:     	stp	xzr, xzr, [x29, #-0xd8]
100a5d4d8:     	stur	xzr, [x29, #-0xe0]
100a5d4dc:     	ldr	x8, [sp, #0xa8]
100a5d4e0:     	ldr	x0, [x8, #0x140]
100a5d4e4:     	str	x19, [x8, #0x140]
100a5d4e8:     	cbnz	x0, 0x100a5d668 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x211c>
100a5d4ec:     	b	0x100a5d684 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2138>
100a5d4f0:     	sub	x1, x29, #0xe0
100a5d4f4:     	ldr	x0, [sp, #0xa8]
100a5d4f8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a5d4fc:     	tbz	w0, #0x0, 0x100a5dec8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x297c>
100a5d500:     	mov	w21, #0x0               ; =0
100a5d504:     	ldur	x8, [x29, #-0xd0]
100a5d508:     	cbz	x8, 0x100a5d7fc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x22b0>
100a5d50c:     	ldr	x9, [x8, #0x18]
100a5d510:     	ldr	x10, [sp, #0x90]
100a5d514:     	cmp	x9, x10
100a5d518:     	b.ne	0x100a5d7fc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x22b0>
100a5d51c:     	ldr	w8, [x8, #0x24]
100a5d520:     	ldr	x9, [sp, #0x90]
100a5d524:     	str	w8, [x9, #0x28]
100a5d528:     	b	0x100a5d7fc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x22b0>
100a5d52c:     	mov	w8, #0xf1               ; =241
100a5d530:     	ldp	x9, x1, [sp, #0x90]
100a5d534:     	str	w8, [x9, #0x28]
100a5d538:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5d53c:     	add	x8, x8, #0xf30
100a5d540:     	ldr	x2, [x8]
100a5d544:     	ldr	x8, [x8, #0x2a8]
100a5d548:     	add	x3, x8, #0x18
100a5d54c:     	ldr	x0, [sp, #0xa8]
100a5d550:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a5d554:     	cbnz	x0, 0x100a5d5a8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x205c>
100a5d558:     	ldr	x9, [sp, #0xa8]
100a5d55c:     	ldr	q0, [x9, #0x60]
100a5d560:     	stur	q0, [x29, #-0xe0]
100a5d564:     	ldr	x8, [x9, #0x70]
100a5d568:     	stur	x8, [x29, #-0xd0]
100a5d56c:     	stp	xzr, xzr, [x9, #0x68]
100a5d570:     	str	xzr, [x9, #0x60]
100a5d574:     	mov	w21, #0xf1              ; =241
100a5d578:     	b	0x100a5d7b0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2264>
100a5d57c:     	mov	w8, #0xf2               ; =242
100a5d580:     	ldp	x9, x1, [sp, #0x90]
100a5d584:     	str	w8, [x9, #0x28]
100a5d588:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5d58c:     	add	x8, x8, #0xf30
100a5d590:     	ldr	x2, [x8]
100a5d594:     	ldr	x8, [x8, #0x2b0]
100a5d598:     	add	x3, x8, #0x18
100a5d59c:     	ldr	x0, [sp, #0xa8]
100a5d5a0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a5d5a4:     	cbz	x0, 0x100a5d700 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x21b4>
100a5d5a8:     	mov	x24, x0
100a5d5ac:     	ldr	x9, [sp, #0x80]
100a5d5b0:     	ldr	x8, [x9]
100a5d5b4:     	subs	x8, x8, #0x1
100a5d5b8:     	str	x8, [x9]
100a5d5bc:     	b.ne	0x100a5d5d0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2084>
100a5d5c0:     	ldr	x0, [sp, #0x80]
100a5d5c4:     	ldr	x8, [x0, #0x8]
100a5d5c8:     	ldr	x8, [x8, #0x30]
100a5d5cc:     	blr	x8
100a5d5d0:     	ldr	x8, [sp, #0xa8]
100a5d5d4:     	ldr	x0, [x8, #0x140]
100a5d5d8:     	ldr	x9, [sp, #0x78]
100a5d5dc:     	str	x9, [x8, #0x140]
100a5d5e0:     	cbz	x0, 0x100a5c5f8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x10ac>
100a5d5e4:     	ldr	x8, [x0]
100a5d5e8:     	subs	x8, x8, #0x1
100a5d5ec:     	str	x8, [x0]
100a5d5f0:     	b.ne	0x100a5c5f8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x10ac>
100a5d5f4:     	ldr	x8, [x0, #0x8]
100a5d5f8:     	ldr	x8, [x8, #0x30]
100a5d5fc:     	blr	x8
100a5d600:     	b	0x100a5c5f8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x10ac>
100a5d604:     	sub	x1, x29, #0xe0
100a5d608:     	ldr	x0, [sp, #0xa8]
100a5d60c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a5d610:     	tbz	w0, #0x0, 0x100a5dee8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x299c>
100a5d614:     	mov	w21, #0x0               ; =0
100a5d618:     	ldur	x8, [x29, #-0xd0]
100a5d61c:     	cbz	x8, 0x100a5d63c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x20f0>
100a5d620:     	ldr	x9, [x8, #0x18]
100a5d624:     	ldr	x10, [sp, #0x90]
100a5d628:     	cmp	x9, x10
100a5d62c:     	b.ne	0x100a5d63c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x20f0>
100a5d630:     	ldr	w8, [x8, #0x24]
100a5d634:     	ldr	x9, [sp, #0x90]
100a5d638:     	str	w8, [x9, #0x28]
100a5d63c:     	ldur	q0, [x29, #-0xe0]
100a5d640:     	stur	q0, [x29, #-0xc0]
100a5d644:     	ldur	x8, [x29, #-0xd0]
100a5d648:     	stur	x8, [x29, #-0xb0]
100a5d64c:     	stp	xzr, xzr, [x29, #-0xd8]
100a5d650:     	stur	xzr, [x29, #-0xe0]
100a5d654:     	ldr	x8, [sp, #0xa8]
100a5d658:     	ldr	x0, [x8, #0x140]
100a5d65c:     	ldr	x9, [sp, #0x70]
100a5d660:     	str	x9, [x8, #0x140]
100a5d664:     	cbz	x0, 0x100a5d684 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2138>
100a5d668:     	ldr	x8, [x0]
100a5d66c:     	subs	x8, x8, #0x1
100a5d670:     	str	x8, [x0]
100a5d674:     	b.ne	0x100a5d684 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2138>
100a5d678:     	ldr	x8, [x0, #0x8]
100a5d67c:     	ldr	x8, [x8, #0x30]
100a5d680:     	blr	x8
100a5d684:     	ldur	q0, [x29, #-0xc0]
100a5d688:     	stur	q0, [x29, #-0xe0]
100a5d68c:     	ldur	x8, [x29, #-0xb0]
100a5d690:     	stur	x8, [x29, #-0xd0]
100a5d694:     	b	0x100a5d7b0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2264>
100a5d698:     	ldr	x9, [sp, #0xa8]
100a5d69c:     	ldr	q0, [x9, #0x60]
100a5d6a0:     	stur	q0, [x29, #-0xe0]
100a5d6a4:     	ldr	x8, [x9, #0x70]
100a5d6a8:     	stur	x8, [x29, #-0xd0]
100a5d6ac:     	stp	xzr, xzr, [x9, #0x68]
100a5d6b0:     	str	xzr, [x9, #0x60]
100a5d6b4:     	ldr	x9, [sp, #0x70]
100a5d6b8:     	ldr	x8, [x9]
100a5d6bc:     	subs	x8, x8, #0x1
100a5d6c0:     	str	x8, [x9]
100a5d6c4:     	b.ne	0x100a5d6d8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x218c>
100a5d6c8:     	ldr	x0, [sp, #0x70]
100a5d6cc:     	ldr	x8, [x0, #0x8]
100a5d6d0:     	ldr	x8, [x8, #0x30]
100a5d6d4:     	blr	x8
100a5d6d8:     	ldr	x9, [sp, #0x68]
100a5d6dc:     	ldr	x8, [x9]
100a5d6e0:     	subs	x8, x8, #0x1
100a5d6e4:     	str	x8, [x9]
100a5d6e8:     	b.ne	0x100a5d7ac <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2260>
100a5d6ec:     	ldr	x0, [sp, #0x68]
100a5d6f0:     	ldr	x8, [x0, #0x8]
100a5d6f4:     	ldr	x8, [x8, #0x30]
100a5d6f8:     	blr	x8
100a5d6fc:     	b	0x100a5d7ac <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2260>
100a5d700:     	ldr	x9, [sp, #0xa8]
100a5d704:     	ldr	q0, [x9, #0x60]
100a5d708:     	stur	q0, [x29, #-0xe0]
100a5d70c:     	ldr	x8, [x9, #0x70]
100a5d710:     	stur	x8, [x29, #-0xd0]
100a5d714:     	stp	xzr, xzr, [x9, #0x68]
100a5d718:     	str	xzr, [x9, #0x60]
100a5d71c:     	mov	w21, #0xf2              ; =242
100a5d720:     	b	0x100a5d7b0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2264>
100a5d724:     	ldr	x9, [sp, #0xa8]
100a5d728:     	ldr	q0, [x9, #0x60]
100a5d72c:     	stur	q0, [x29, #-0xe0]
100a5d730:     	ldr	x8, [x9, #0x70]
100a5d734:     	stur	x8, [x29, #-0xd0]
100a5d738:     	stp	xzr, xzr, [x9, #0x68]
100a5d73c:     	str	xzr, [x9, #0x60]
100a5d740:     	ldr	x8, [x28]
100a5d744:     	subs	x8, x8, #0x1
100a5d748:     	str	x8, [x28]
100a5d74c:     	b.eq	0x100a5dd3c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x27f0>
100a5d750:     	mov	w1, #0xe9               ; =233
100a5d754:     	b	0x100a5d8c4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2378>
100a5d758:     	ldr	x0, [sp, #0x70]
100a5d75c:     	ldr	x8, [x0, #0x8]
100a5d760:     	ldr	x8, [x8, #0x30]
100a5d764:     	blr	x8
100a5d768:     	ldr	x9, [sp, #0x60]
100a5d76c:     	ldr	x8, [x9]
100a5d770:     	subs	x8, x8, #0x1
100a5d774:     	str	x8, [x9]
100a5d778:     	b.ne	0x100a5d484 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1f38>
100a5d77c:     	ldr	x0, [sp, #0x60]
100a5d780:     	ldr	x8, [x0, #0x8]
100a5d784:     	ldr	x8, [x8, #0x30]
100a5d788:     	blr	x8
100a5d78c:     	cbnz	x24, 0x100a5d5ac <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2060>
100a5d790:     	ldr	x9, [sp, #0xa8]
100a5d794:     	ldr	q0, [x9, #0x60]
100a5d798:     	stur	q0, [x29, #-0xe0]
100a5d79c:     	ldr	x8, [x9, #0x70]
100a5d7a0:     	stur	x8, [x29, #-0xd0]
100a5d7a4:     	stp	xzr, xzr, [x9, #0x68]
100a5d7a8:     	str	xzr, [x9, #0x60]
100a5d7ac:     	mov	w21, #0xf8              ; =248
100a5d7b0:     	ldur	q0, [x29, #-0xe0]
100a5d7b4:     	str	q0, [sp, #0xf0]
100a5d7b8:     	ldur	x8, [x29, #-0xd0]
100a5d7bc:     	str	x8, [sp, #0x100]
100a5d7c0:     	stp	xzr, xzr, [x29, #-0xd8]
100a5d7c4:     	stur	xzr, [x29, #-0xe0]
100a5d7c8:     	ldr	x9, [sp, #0x80]
100a5d7cc:     	ldr	x8, [x9]
100a5d7d0:     	subs	x8, x8, #0x1
100a5d7d4:     	str	x8, [x9]
100a5d7d8:     	b.ne	0x100a5d7ec <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x22a0>
100a5d7dc:     	ldr	x0, [sp, #0x80]
100a5d7e0:     	ldr	x8, [x0, #0x8]
100a5d7e4:     	ldr	x8, [x8, #0x30]
100a5d7e8:     	blr	x8
100a5d7ec:     	ldr	q0, [sp, #0xf0]
100a5d7f0:     	stur	q0, [x29, #-0xe0]
100a5d7f4:     	ldr	x8, [sp, #0x100]
100a5d7f8:     	stur	x8, [x29, #-0xd0]
100a5d7fc:     	ldur	q0, [x29, #-0xe0]
100a5d800:     	str	q0, [sp, #0xd0]
100a5d804:     	ldur	x8, [x29, #-0xd0]
100a5d808:     	str	x8, [sp, #0xe0]
100a5d80c:     	stp	xzr, xzr, [x29, #-0xd8]
100a5d810:     	stur	xzr, [x29, #-0xe0]
100a5d814:     	ldr	x8, [sp, #0xa8]
100a5d818:     	ldr	x0, [x8, #0x140]
100a5d81c:     	ldr	x9, [sp, #0x78]
100a5d820:     	str	x9, [x8, #0x140]
100a5d824:     	cbz	x0, 0x100a5d844 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x22f8>
100a5d828:     	ldr	x8, [x0]
100a5d82c:     	subs	x8, x8, #0x1
100a5d830:     	str	x8, [x0]
100a5d834:     	b.ne	0x100a5d844 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x22f8>
100a5d838:     	ldr	x8, [x0, #0x8]
100a5d83c:     	ldr	x8, [x8, #0x30]
100a5d840:     	blr	x8
100a5d844:     	ldr	q0, [sp, #0xd0]
100a5d848:     	stur	q0, [x29, #-0xe0]
100a5d84c:     	ldr	x8, [sp, #0xe0]
100a5d850:     	stur	x8, [x29, #-0xd0]
100a5d854:     	mov	x9, x25
100a5d858:     	ldr	x10, [sp, #0x88]
100a5d85c:     	mov	x19, x22
100a5d860:     	mov	x24, x28
100a5d864:     	ldr	x22, [sp, #0x90]
100a5d868:     	mov	x1, x21
100a5d86c:     	b	0x100a5ba00 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x4b4>
100a5d870:     	ldr	x8, [x28, #0x8]
100a5d874:     	ldr	x8, [x8, #0x30]
100a5d878:     	mov	x0, x28
100a5d87c:     	blr	x8
100a5d880:     	ldr	x8, [x24]
100a5d884:     	subs	x8, x8, #0x1
100a5d888:     	str	x8, [x24]
100a5d88c:     	b.ne	0x100a5cc18 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x16cc>
100a5d890:     	ldr	x8, [x24, #0x8]
100a5d894:     	ldr	x8, [x8, #0x30]
100a5d898:     	mov	x0, x24
100a5d89c:     	blr	x8
100a5d8a0:     	cbnz	x23, 0x100a5cc1c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x16d0>
100a5d8a4:     	ldr	x9, [sp, #0xa8]
100a5d8a8:     	ldr	q0, [x9, #0x60]
100a5d8ac:     	stur	q0, [x29, #-0xe0]
100a5d8b0:     	ldr	x8, [x9, #0x70]
100a5d8b4:     	stur	x8, [x29, #-0xd0]
100a5d8b8:     	stp	xzr, xzr, [x9, #0x68]
100a5d8bc:     	str	xzr, [x9, #0x60]
100a5d8c0:     	mov	w1, #0xe6               ; =230
100a5d8c4:     	ldur	q0, [x29, #-0xe0]
100a5d8c8:     	stur	q0, [x29, #-0x80]
100a5d8cc:     	ldur	x8, [x29, #-0xd0]
100a5d8d0:     	stur	x8, [x29, #-0x70]
100a5d8d4:     	stp	xzr, xzr, [x29, #-0xd8]
100a5d8d8:     	stur	xzr, [x29, #-0xe0]
100a5d8dc:     	ldr	x8, [sp, #0xa8]
100a5d8e0:     	ldr	x8, [x8, #0x140]
100a5d8e4:     	str	x8, [sp, #0x68]
100a5d8e8:     	cbz	x8, 0x100a5d8fc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x23b0>
100a5d8ec:     	ldr	x9, [sp, #0x68]
100a5d8f0:     	ldr	x8, [x9]
100a5d8f4:     	add	x8, x8, #0x1
100a5d8f8:     	str	x8, [x9]
100a5d8fc:     	ldur	x23, [x29, #-0x70]
100a5d900:     	ldr	x0, [sp, #0x90]
100a5d904:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5d908:     	mov	x24, x0
100a5d90c:     	cbz	x23, 0x100a5d920 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x23d4>
100a5d910:     	str	x23, [x24, #0x10]
100a5d914:     	ldr	x8, [x23]
100a5d918:     	add	x8, x8, #0x1
100a5d91c:     	str	x8, [x23]
100a5d920:     	ldur	x0, [x29, #-0x70]
100a5d924:     	cbz	x0, 0x100a5d944 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x23f8>
100a5d928:     	ldr	x8, [x0]
100a5d92c:     	subs	x8, x8, #0x1
100a5d930:     	str	x8, [x0]
100a5d934:     	b.ne	0x100a5d944 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x23f8>
100a5d938:     	ldr	x8, [x0, #0x8]
100a5d93c:     	ldr	x8, [x8, #0x30]
100a5d940:     	blr	x8
100a5d944:     	stur	x24, [x29, #-0x70]
100a5d948:     	sub	x1, x29, #0x80
100a5d94c:     	ldr	x21, [sp, #0xa8]
100a5d950:     	mov	x0, x21
100a5d954:     	bl	0x100a52df8 <_PUBLISH_CURRENT_EXCEPTION>
100a5d958:     	ldr	x8, [x21, #0x140]
100a5d95c:     	ldr	x1, [x8, #0x8]
100a5d960:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5d964:     	ldr	x8, [x8, #0xc0]
100a5d968:     	ldr	x2, [x8]
100a5d96c:     	mov	x0, x21
100a5d970:     	bl	0x100a52f38 <_EXCEPTION_MATCH_BOOL>
100a5d974:     	mov	x28, x0
100a5d978:     	cbz	w0, 0x100a5da1c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x24d0>
100a5d97c:     	ldr	x0, [sp, #0xa8]
100a5d980:     	ldr	x8, [x0, #0x140]
100a5d984:     	ldr	x9, [x8, #0x8]
100a5d988:     	ldr	x10, [x8, #0x28]
100a5d98c:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5d990:     	ldr	x11, [x11, #0x388]
100a5d994:     	cmp	x10, #0x0
100a5d998:     	csel	x10, x11, x10, eq
100a5d99c:     	mov	w11, #0xe5              ; =229
100a5d9a0:     	ldr	x12, [sp, #0x90]
100a5d9a4:     	str	w11, [x12, #0x28]
100a5d9a8:     	stp	x9, x8, [x29, #-0xa0]
100a5d9ac:     	stur	x10, [x29, #-0x90]
100a5d9b0:     	sub	x2, x29, #0xa0
100a5d9b4:     	ldr	x1, [sp, #0x70]
100a5d9b8:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100a5d9bc:     	cbz	x0, 0x100a5d9f8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x24ac>
100a5d9c0:     	mov	x23, x0
100a5d9c4:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a5d9c8:     	mov	x24, x0
100a5d9cc:     	ldr	x8, [x23]
100a5d9d0:     	subs	x8, x8, #0x1
100a5d9d4:     	str	x8, [x23]
100a5d9d8:     	b.ne	0x100a5d9ec <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x24a0>
100a5d9dc:     	ldr	x8, [x23, #0x8]
100a5d9e0:     	ldr	x8, [x8, #0x30]
100a5d9e4:     	mov	x0, x23
100a5d9e8:     	blr	x8
100a5d9ec:     	cbz	w24, 0x100a5da1c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x24d0>
100a5d9f0:     	cmn	w24, #0x1
100a5d9f4:     	b.ne	0x100a5db14 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x25c8>
100a5d9f8:     	ldr	x9, [sp, #0xa8]
100a5d9fc:     	ldr	q0, [x9, #0x60]
100a5da00:     	stur	q0, [x29, #-0xe0]
100a5da04:     	ldr	x8, [x9, #0x70]
100a5da08:     	stur	x8, [x29, #-0xd0]
100a5da0c:     	stp	xzr, xzr, [x9, #0x68]
100a5da10:     	str	xzr, [x9, #0x60]
100a5da14:     	mov	w24, #0xe5              ; =229
100a5da18:     	b	0x100a5da54 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2508>
100a5da1c:     	sub	x1, x29, #0xe0
100a5da20:     	ldr	x0, [sp, #0xa8]
100a5da24:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a5da28:     	tbz	w0, #0x0, 0x100a5ded8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x298c>
100a5da2c:     	mov	w24, #0x0               ; =0
100a5da30:     	ldur	x8, [x29, #-0xd0]
100a5da34:     	cbz	x8, 0x100a5da54 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2508>
100a5da38:     	ldr	x9, [x8, #0x18]
100a5da3c:     	ldr	x10, [sp, #0x90]
100a5da40:     	cmp	x9, x10
100a5da44:     	b.ne	0x100a5da54 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2508>
100a5da48:     	ldr	w8, [x8, #0x24]
100a5da4c:     	ldr	x9, [sp, #0x90]
100a5da50:     	str	w8, [x9, #0x28]
100a5da54:     	ldur	q0, [x29, #-0xe0]
100a5da58:     	stur	q0, [x29, #-0xa0]
100a5da5c:     	ldur	x8, [x29, #-0xd0]
100a5da60:     	stur	x8, [x29, #-0x90]
100a5da64:     	stp	xzr, xzr, [x29, #-0xd8]
100a5da68:     	stur	xzr, [x29, #-0xe0]
100a5da6c:     	ldr	x8, [sp, #0xa8]
100a5da70:     	ldr	x0, [x8, #0x140]
100a5da74:     	ldr	x9, [sp, #0x68]
100a5da78:     	str	x9, [x8, #0x140]
100a5da7c:     	cbz	x0, 0x100a5da9c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2550>
100a5da80:     	ldr	x8, [x0]
100a5da84:     	subs	x8, x8, #0x1
100a5da88:     	str	x8, [x0]
100a5da8c:     	b.ne	0x100a5da9c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2550>
100a5da90:     	ldr	x8, [x0, #0x8]
100a5da94:     	ldr	x8, [x8, #0x30]
100a5da98:     	blr	x8
100a5da9c:     	ldur	q0, [x29, #-0xa0]
100a5daa0:     	stur	q0, [x29, #-0x100]
100a5daa4:     	ldur	x8, [x29, #-0x90]
100a5daa8:     	stur	x8, [x29, #-0xf0]
100a5daac:     	stp	xzr, xzr, [x29, #-0xd8]
100a5dab0:     	stur	xzr, [x29, #-0xe0]
100a5dab4:     	cbz	w28, 0x100a5dad0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2584>
100a5dab8:     	mov	x23, #0x0               ; =0
100a5dabc:     	ldur	q0, [x29, #-0xa0]
100a5dac0:     	stur	q0, [x29, #-0xe0]
100a5dac4:     	ldur	x8, [x29, #-0x90]
100a5dac8:     	stur	x8, [x29, #-0xd0]
100a5dacc:     	b	0x100a5dd34 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x27e8>
100a5dad0:     	mov	w8, #0xe5               ; =229
100a5dad4:     	ldr	x9, [sp, #0x90]
100a5dad8:     	str	w8, [x9, #0x28]
100a5dadc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5dae0:     	ldr	x2, [x8, #0x60]
100a5dae4:     	ldr	x0, [sp, #0xa8]
100a5dae8:     	ldr	x1, [sp, #0x70]
100a5daec:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100a5daf0:     	cbz	x0, 0x100a5dd08 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x27bc>
100a5daf4:     	ldr	x8, [x0]
100a5daf8:     	subs	x8, x8, #0x1
100a5dafc:     	str	x8, [x0]
100a5db00:     	b.ne	0x100a5dab8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x256c>
100a5db04:     	ldr	x8, [x0, #0x8]
100a5db08:     	ldr	x8, [x8, #0x30]
100a5db0c:     	blr	x8
100a5db10:     	b	0x100a5dab8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x256c>
100a5db14:     	ldr	x8, [sp, #0xa8]
100a5db18:     	ldr	x0, [x8, #0x140]
100a5db1c:     	ldr	x9, [sp, #0x68]
100a5db20:     	str	x9, [x8, #0x140]
100a5db24:     	mov	x23, #0x0               ; =0
100a5db28:     	cbz	x0, 0x100a5db48 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x25fc>
100a5db2c:     	ldr	x8, [x0]
100a5db30:     	subs	x8, x8, #0x1
100a5db34:     	str	x8, [x0]
100a5db38:     	b.ne	0x100a5db48 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x25fc>
100a5db3c:     	ldr	x8, [x0, #0x8]
100a5db40:     	ldr	x8, [x8, #0x30]
100a5db44:     	blr	x8
100a5db48:     	ldr	x9, [sp, #0x80]
100a5db4c:     	ldr	x8, [x9]
100a5db50:     	subs	x8, x8, #0x1
100a5db54:     	str	x8, [x9]
100a5db58:     	b.eq	0x100a5dcac <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2760>
100a5db5c:     	ldr	x9, [sp, #0x78]
100a5db60:     	ldr	x8, [x9]
100a5db64:     	subs	x8, x8, #0x1
100a5db68:     	str	x8, [x9]
100a5db6c:     	b.eq	0x100a5dcd0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2784>
100a5db70:     	ldr	x9, [sp, #0x70]
100a5db74:     	ldr	x8, [x9]
100a5db78:     	subs	x8, x8, #0x1
100a5db7c:     	str	x8, [x9]
100a5db80:     	b.eq	0x100a5dcf4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x27a8>
100a5db84:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5db88:     	ldr	x2, [x8, #0xc8]
100a5db8c:     	ldr	x0, [sp, #0xa8]
100a5db90:     	ldr	x1, [sp, #0x98]
100a5db94:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5db98:     	str	x0, [sp, #0x70]
100a5db9c:     	cbz	x0, 0x100a5de84 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2938>
100a5dba0:     	adrp	x24, 0x102610000 <__MergedGlobals.103+0x340>
100a5dba4:     	add	x24, x24, #0x1f8
100a5dba8:     	ldr	x28, [x24]
100a5dbac:     	mov	w0, #0x5                ; =5
100a5dbb0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a5dbb4:     	mov	x21, x0
100a5dbb8:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5dbbc:     	ldr	x2, [x2, #0x3a0]
100a5dbc0:     	mov	x1, x28
100a5dbc4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a5dbc8:     	ldr	x1, [x24, #0x8]
100a5dbcc:     	str	x21, [sp, #0x80]
100a5dbd0:     	mov	x0, x21
100a5dbd4:     	mov	x2, x20
100a5dbd8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a5dbdc:     	ldr	x28, [x19, #0x1d0]
100a5dbe0:     	ldr	x0, [sp, #0xa8]
100a5dbe4:     	mov	x1, x22
100a5dbe8:     	bl	0x10256cb54 <_OS_PATH_ABSPATH>
100a5dbec:     	cbz	x0, 0x100a5dd54 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2808>
100a5dbf0:     	mov	x24, x0
100a5dbf4:     	ldr	x0, [sp, #0x80]
100a5dbf8:     	mov	x1, x28
100a5dbfc:     	mov	x2, x24
100a5dc00:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a5dc04:     	ldr	x8, [x24]
100a5dc08:     	subs	x8, x8, #0x1
100a5dc0c:     	str	x8, [x24]
100a5dc10:     	b.ne	0x100a5dc24 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x26d8>
100a5dc14:     	ldr	x8, [x24, #0x8]
100a5dc18:     	ldr	x8, [x8, #0x30]
100a5dc1c:     	mov	x0, x24
100a5dc20:     	blr	x8
100a5dc24:     	adrp	x21, 0x102610000 <__MergedGlobals.103+0x340>
100a5dc28:     	add	x21, x21, #0x208
100a5dc2c:     	ldr	x1, [x21]
100a5dc30:     	ldr	x0, [sp, #0x80]
100a5dc34:     	mov	x2, x27
100a5dc38:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a5dc3c:     	ldr	x2, [x21, #0x8]
100a5dc40:     	cbz	x23, 0x100a5dda0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2854>
100a5dc44:     	ldr	x19, [sp, #0x80]
100a5dc48:     	mov	x0, x19
100a5dc4c:     	mov	x1, x2
100a5dc50:     	mov	x2, x23
100a5dc54:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a5dc58:     	mov	w8, #0xfa               ; =250
100a5dc5c:     	ldr	x9, [sp, #0x90]
100a5dc60:     	str	w8, [x9, #0x28]
100a5dc64:     	ldr	x0, [sp, #0xa8]
100a5dc68:     	ldr	x21, [sp, #0x70]
100a5dc6c:     	mov	x1, x21
100a5dc70:     	mov	x2, x19
100a5dc74:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a5dc78:     	mov	x24, x0
100a5dc7c:     	ldr	x8, [x21]
100a5dc80:     	subs	x8, x8, #0x1
100a5dc84:     	str	x8, [x21]
100a5dc88:     	b.eq	0x100a5de4c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2900>
100a5dc8c:     	ldr	x9, [sp, #0x80]
100a5dc90:     	ldr	x8, [x9]
100a5dc94:     	subs	x8, x8, #0x1
100a5dc98:     	str	x8, [x9]
100a5dc9c:     	b.eq	0x100a5de70 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2924>
100a5dca0:     	cbz	x24, 0x100a5de84 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2938>
100a5dca4:     	ldr	x28, [sp, #0x78]
100a5dca8:     	b	0x100a5c5f8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x10ac>
100a5dcac:     	ldr	x0, [sp, #0x80]
100a5dcb0:     	ldr	x8, [x0, #0x8]
100a5dcb4:     	ldr	x8, [x8, #0x30]
100a5dcb8:     	blr	x8
100a5dcbc:     	ldr	x9, [sp, #0x78]
100a5dcc0:     	ldr	x8, [x9]
100a5dcc4:     	subs	x8, x8, #0x1
100a5dcc8:     	str	x8, [x9]
100a5dccc:     	b.ne	0x100a5db70 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2624>
100a5dcd0:     	ldr	x0, [sp, #0x78]
100a5dcd4:     	ldr	x8, [x0, #0x8]
100a5dcd8:     	ldr	x8, [x8, #0x30]
100a5dcdc:     	blr	x8
100a5dce0:     	ldr	x9, [sp, #0x70]
100a5dce4:     	ldr	x8, [x9]
100a5dce8:     	subs	x8, x8, #0x1
100a5dcec:     	str	x8, [x9]
100a5dcf0:     	b.ne	0x100a5db84 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2638>
100a5dcf4:     	ldr	x0, [sp, #0x70]
100a5dcf8:     	ldr	x8, [x0, #0x8]
100a5dcfc:     	ldr	x8, [x8, #0x30]
100a5dd00:     	blr	x8
100a5dd04:     	b	0x100a5db84 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2638>
100a5dd08:     	ldr	x9, [sp, #0xa8]
100a5dd0c:     	ldr	q0, [x9, #0x60]
100a5dd10:     	stur	q0, [x29, #-0xe0]
100a5dd14:     	ldr	x8, [x9, #0x70]
100a5dd18:     	stur	x8, [x29, #-0xd0]
100a5dd1c:     	stp	xzr, xzr, [x9, #0x68]
100a5dd20:     	str	xzr, [x9, #0x60]
100a5dd24:     	sub	x0, x29, #0x100
100a5dd28:     	bl	0x100a58f2c <_RELEASE_ERROR_OCCURRED_STATE>
100a5dd2c:     	mov	x23, #0x0               ; =0
100a5dd30:     	mov	w24, #0xe5              ; =229
100a5dd34:     	ldr	x28, [sp, #0x78]
100a5dd38:     	b	0x100a5cebc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1970>
100a5dd3c:     	ldr	x8, [x28, #0x8]
100a5dd40:     	ldr	x8, [x8, #0x30]
100a5dd44:     	mov	x0, x28
100a5dd48:     	blr	x8
100a5dd4c:     	mov	w1, #0xe9               ; =233
100a5dd50:     	b	0x100a5d8c4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2378>
100a5dd54:     	ldr	x9, [sp, #0xa8]
100a5dd58:     	ldr	q0, [x9, #0x60]
100a5dd5c:     	stur	q0, [x29, #-0xe0]
100a5dd60:     	ldr	x8, [x9, #0x70]
100a5dd64:     	stur	x8, [x29, #-0xd0]
100a5dd68:     	stp	xzr, xzr, [x9, #0x68]
100a5dd6c:     	str	xzr, [x9, #0x60]
100a5dd70:     	mov	w21, #0xfe              ; =254
100a5dd74:     	b	0x100a5ddf0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x28a4>
100a5dd78:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5dd7c:     	ldr	x2, [x8, #0x1a8]
100a5dd80:     	sub	x1, x29, #0xe0
100a5dd84:     	ldr	x0, [sp, #0xa8]
100a5dd88:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a5dd8c:     	mov	x23, #0x0               ; =0
100a5dd90:     	mov	x24, #0x0               ; =0
100a5dd94:     	mov	x19, #0x0               ; =0
100a5dd98:     	mov	x20, #0x0               ; =0
100a5dd9c:     	b	0x100a5cd30 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x17e4>
100a5dda0:     	sub	x1, x29, #0xe0
100a5dda4:     	ldr	x0, [sp, #0xa8]
100a5dda8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a5ddac:     	ldur	x8, [x29, #-0xe0]
100a5ddb0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5ddb4:     	ldr	x9, [x9, #0x388]
100a5ddb8:     	cmp	x8, x9
100a5ddbc:     	b.eq	0x100a5dddc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2890>
100a5ddc0:     	cbz	x8, 0x100a5dddc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2890>
100a5ddc4:     	sub	x8, x29, #0xe0
100a5ddc8:     	sub	x1, x29, #0xe0
100a5ddcc:     	orr	x2, x8, #0x8
100a5ddd0:     	add	x3, x8, #0x10
100a5ddd4:     	ldr	x0, [sp, #0xa8]
100a5ddd8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a5dddc:     	ldur	x1, [x29, #-0xd8]
100a5dde0:     	ldr	x8, [sp, #0xa8]
100a5dde4:     	ldr	x0, [x8, #0x140]
100a5dde8:     	bl	0x100a51cfc <_CHAIN_EXCEPTION>
100a5ddec:     	mov	w21, #0x100             ; =256
100a5ddf0:     	ldr	x9, [sp, #0x70]
100a5ddf4:     	ldr	x8, [x9]
100a5ddf8:     	subs	x8, x8, #0x1
100a5ddfc:     	str	x8, [x9]
100a5de00:     	b.ne	0x100a5de14 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x28c8>
100a5de04:     	ldr	x0, [sp, #0x70]
100a5de08:     	ldr	x8, [x0, #0x8]
100a5de0c:     	ldr	x8, [x8, #0x30]
100a5de10:     	blr	x8
100a5de14:     	ldr	x9, [sp, #0x80]
100a5de18:     	ldr	x8, [x9]
100a5de1c:     	subs	x8, x8, #0x1
100a5de20:     	str	x8, [x9]
100a5de24:     	b.ne	0x100a5de38 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x28ec>
100a5de28:     	ldr	x0, [sp, #0x80]
100a5de2c:     	ldr	x8, [x0, #0x8]
100a5de30:     	ldr	x8, [x8, #0x30]
100a5de34:     	blr	x8
100a5de38:     	ldr	x24, [sp, #0x78]
100a5de3c:     	mov	x9, x25
100a5de40:     	ldr	x10, [sp, #0x88]
100a5de44:     	mov	x19, x22
100a5de48:     	b	0x100a5d864 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2318>
100a5de4c:     	ldr	x0, [sp, #0x70]
100a5de50:     	ldr	x8, [x0, #0x8]
100a5de54:     	ldr	x8, [x8, #0x30]
100a5de58:     	blr	x8
100a5de5c:     	ldr	x9, [sp, #0x80]
100a5de60:     	ldr	x8, [x9]
100a5de64:     	subs	x8, x8, #0x1
100a5de68:     	str	x8, [x9]
100a5de6c:     	b.ne	0x100a5dca0 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2754>
100a5de70:     	ldr	x0, [sp, #0x80]
100a5de74:     	ldr	x8, [x0, #0x8]
100a5de78:     	ldr	x8, [x8, #0x30]
100a5de7c:     	blr	x8
100a5de80:     	cbnz	x24, 0x100a5dca4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2758>
100a5de84:     	ldr	x9, [sp, #0xa8]
100a5de88:     	ldr	q0, [x9, #0x60]
100a5de8c:     	stur	q0, [x29, #-0xe0]
100a5de90:     	ldr	x8, [x9, #0x70]
100a5de94:     	stur	x8, [x29, #-0xd0]
100a5de98:     	stp	xzr, xzr, [x9, #0x68]
100a5de9c:     	str	xzr, [x9, #0x60]
100a5dea0:     	mov	w1, #0xfa               ; =250
100a5dea4:     	ldr	x24, [sp, #0x78]
100a5dea8:     	mov	x9, x25
100a5deac:     	ldr	x10, [sp, #0x88]
100a5deb0:     	mov	x19, x22
100a5deb4:     	b	0x100a5c5ac <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1060>
100a5deb8:     	mov	w21, #0xec              ; =236
100a5debc:     	ldur	x8, [x29, #-0xd0]
100a5dec0:     	cbnz	x8, 0x100a5d4a8 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1f5c>
100a5dec4:     	b	0x100a5d4c4 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1f78>
100a5dec8:     	mov	w21, #0xe4              ; =228
100a5decc:     	ldur	x8, [x29, #-0xd0]
100a5ded0:     	cbnz	x8, 0x100a5d50c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x1fc0>
100a5ded4:     	b	0x100a5d7fc <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x22b0>
100a5ded8:     	mov	w24, #0xe5              ; =229
100a5dedc:     	ldur	x8, [x29, #-0xd0]
100a5dee0:     	cbnz	x8, 0x100a5da38 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x24ec>
100a5dee4:     	b	0x100a5da54 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x2508>
100a5dee8:     	mov	w21, #0xf4              ; =244
100a5deec:     	ldur	x8, [x29, #-0xd0]
100a5def0:     	cbnz	x8, 0x100a5d620 <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x20d4>
100a5def4:     	b	0x100a5d63c <_impl_backend$services$desktop_bridge_route_service$$$function__13__handle_stage_project_package+0x20f0>

0000000100a5e350 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package>:
100a5e350:     	sub	sp, sp, #0x170
100a5e354:     	stp	x28, x27, [sp, #0x110]
100a5e358:     	stp	x26, x25, [sp, #0x120]
100a5e35c:     	stp	x24, x23, [sp, #0x130]
100a5e360:     	stp	x22, x21, [sp, #0x140]
100a5e364:     	stp	x20, x19, [sp, #0x150]
100a5e368:     	stp	x29, x30, [sp, #0x160]
100a5e36c:     	add	x29, sp, #0x160
100a5e370:     	mov	x21, x0
100a5e374:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5e378:     	ldr	x8, [x8, #0x10]
100a5e37c:     	ldr	x8, [x8]
100a5e380:     	stur	x8, [x29, #-0x60]
100a5e384:     	ldp	x20, x19, [x2]
100a5e388:     	stp	xzr, xzr, [sp, #0xa0]
100a5e38c:     	str	xzr, [sp, #0xb0]
100a5e390:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5e394:     	ldr	x22, [x8, #0xe30]
100a5e398:     	cbz	x22, 0x100a5e3d8 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x88>
100a5e39c:     	ldr	x8, [x22]
100a5e3a0:     	cmp	x8, #0x2
100a5e3a4:     	b.lt	0x100a5e3b4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x64>
100a5e3a8:     	sub	x8, x8, #0x1
100a5e3ac:     	str	x8, [x22]
100a5e3b0:     	b	0x100a5e3d8 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x88>
100a5e3b4:     	ldr	x9, [x22, #0x10]
100a5e3b8:     	cbz	x9, 0x100a5e400 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xb0>
100a5e3bc:     	subs	x8, x8, #0x1
100a5e3c0:     	str	x8, [x22]
100a5e3c4:     	b.ne	0x100a5e3d8 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x88>
100a5e3c8:     	ldr	x8, [x22, #0x8]
100a5e3cc:     	ldr	x8, [x8, #0x30]
100a5e3d0:     	mov	x0, x22
100a5e3d4:     	blr	x8
100a5e3d8:     	adrp	x23, 0x10260f000 <__MergedGlobals.122+0x600>
100a5e3dc:     	add	x23, x23, #0xd18
100a5e3e0:     	ldr	x1, [x23]
100a5e3e4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a5e3e8:     	ldr	x2, [x8, #0xc10]
100a5e3ec:     	mov	x0, x21
100a5e3f0:     	mov	w3, #0x38               ; =56
100a5e3f4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a5e3f8:     	mov	x22, x0
100a5e3fc:     	str	x0, [x23, #0x118]
100a5e400:     	ldr	x9, [x21, #0x38]
100a5e404:     	add	x10, x22, #0x58
100a5e408:     	ldr	x8, [x9, #0x8]
100a5e40c:     	str	x8, [x22, #0x88]
100a5e410:     	str	x10, [x9, #0x8]
100a5e414:     	cbz	x8, 0x100a5e460 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x110>
100a5e418:     	ldrb	w9, [x8, #0x45]
100a5e41c:     	cmp	w9, #0x1
100a5e420:     	b.eq	0x100a5e440 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xf0>
100a5e424:     	ldr	x9, [x8, #0x38]
100a5e428:     	ldr	x10, [x8, #0x20]
100a5e42c:     	ldrsw	x11, [x10, #0xa8]
100a5e430:     	add	x10, x10, x11, lsl #1
100a5e434:     	add	x10, x10, #0xb8
100a5e438:     	cmp	x9, x10
100a5e43c:     	b.lo	0x100a5e460 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x110>
100a5e440:     	ldr	x9, [x22, #0x80]
100a5e444:     	cbz	x9, 0x100a5e460 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x110>
100a5e448:     	ldr	x8, [x8, #0x28]
100a5e44c:     	str	x8, [x9, #0x10]
100a5e450:     	cbz	x8, 0x100a5e460 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x110>
100a5e454:     	ldr	x9, [x8]
100a5e458:     	add	x9, x9, #0x1
100a5e45c:     	str	x9, [x8]
100a5e460:     	str	wzr, [x22, #0x40]
100a5e464:     	ldr	x8, [x22]
100a5e468:     	add	x8, x8, #0x1
100a5e46c:     	str	x8, [x22]
100a5e470:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5e474:     	ldr	x2, [x8, #0x218]
100a5e478:     	mov	x0, x21
100a5e47c:     	mov	x1, x20
100a5e480:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5e484:     	cbz	x0, 0x100a5e564 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x214>
100a5e488:     	mov	x23, x0
100a5e48c:     	mov	w25, #0x105             ; =261
100a5e490:     	str	w25, [x22, #0x28]
100a5e494:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5e498:     	ldr	x2, [x8, #0xe50]
100a5e49c:     	mov	x0, x21
100a5e4a0:     	mov	x1, x20
100a5e4a4:     	mov	x3, x19
100a5e4a8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a5e4ac:     	cbz	x0, 0x100a5e4f4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1a4>
100a5e4b0:     	mov	x24, x0
100a5e4b4:     	str	w25, [x22, #0x28]
100a5e4b8:     	mov	x0, x21
100a5e4bc:     	mov	x1, x23
100a5e4c0:     	mov	x2, x24
100a5e4c4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a5e4c8:     	mov	x25, x0
100a5e4cc:     	ldr	x8, [x23]
100a5e4d0:     	subs	x8, x8, #0x1
100a5e4d4:     	str	x8, [x23]
100a5e4d8:     	b.eq	0x100a5e530 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1e0>
100a5e4dc:     	ldr	x8, [x24]
100a5e4e0:     	subs	x8, x8, #0x1
100a5e4e4:     	str	x8, [x24]
100a5e4e8:     	b.eq	0x100a5e550 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x200>
100a5e4ec:     	cbz	x25, 0x100a5e564 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x214>
100a5e4f0:     	b	0x100a5e8e4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x594>
100a5e4f4:     	ldr	q0, [x21, #0x60]
100a5e4f8:     	str	q0, [sp, #0xa0]
100a5e4fc:     	ldr	x8, [x21, #0x70]
100a5e500:     	str	x8, [sp, #0xb0]
100a5e504:     	stp	xzr, xzr, [x21, #0x68]
100a5e508:     	str	xzr, [x21, #0x60]
100a5e50c:     	ldr	x8, [x23]
100a5e510:     	subs	x8, x8, #0x1
100a5e514:     	str	x8, [x23]
100a5e518:     	b.ne	0x100a5e57c <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x22c>
100a5e51c:     	ldr	x8, [x23, #0x8]
100a5e520:     	ldr	x8, [x8, #0x30]
100a5e524:     	mov	x0, x23
100a5e528:     	blr	x8
100a5e52c:     	b	0x100a5e57c <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x22c>
100a5e530:     	ldr	x8, [x23, #0x8]
100a5e534:     	ldr	x8, [x8, #0x30]
100a5e538:     	mov	x0, x23
100a5e53c:     	blr	x8
100a5e540:     	ldr	x8, [x24]
100a5e544:     	subs	x8, x8, #0x1
100a5e548:     	str	x8, [x24]
100a5e54c:     	b.ne	0x100a5e4ec <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x19c>
100a5e550:     	ldr	x8, [x24, #0x8]
100a5e554:     	ldr	x8, [x8, #0x30]
100a5e558:     	mov	x0, x24
100a5e55c:     	blr	x8
100a5e560:     	cbnz	x25, 0x100a5e8e4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x594>
100a5e564:     	ldr	q0, [x21, #0x60]
100a5e568:     	str	q0, [sp, #0xa0]
100a5e56c:     	ldr	x8, [x21, #0x70]
100a5e570:     	str	x8, [sp, #0xb0]
100a5e574:     	stp	xzr, xzr, [x21, #0x68]
100a5e578:     	str	xzr, [x21, #0x60]
100a5e57c:     	ldr	q0, [sp, #0xa0]
100a5e580:     	stur	q0, [x29, #-0xa0]
100a5e584:     	ldr	x8, [sp, #0xb0]
100a5e588:     	stur	x8, [x29, #-0x90]
100a5e58c:     	mov	x26, #0x0               ; =0
100a5e590:     	mov	x25, #0x0               ; =0
100a5e594:     	mov	x24, #0x0               ; =0
100a5e598:     	mov	x27, #0x0               ; =0
100a5e59c:     	mov	x23, #0x0               ; =0
100a5e5a0:     	ldur	q0, [x29, #-0xa0]
100a5e5a4:     	str	q0, [sp, #0xa0]
100a5e5a8:     	ldur	x8, [x29, #-0x90]
100a5e5ac:     	str	x8, [sp, #0xb0]
100a5e5b0:     	mov	w1, #0x105              ; =261
100a5e5b4:     	ldr	x28, [sp, #0xb0]
100a5e5b8:     	cbz	x28, 0x100a5e5ec <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x29c>
100a5e5bc:     	ldr	x8, [x28, #0x18]
100a5e5c0:     	cmp	x8, x22
100a5e5c4:     	b.eq	0x100a5e628 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x2d8>
100a5e5c8:     	mov	x0, x22
100a5e5cc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5e5d0:     	str	x28, [x0, #0x10]
100a5e5d4:     	ldr	x8, [x28]
100a5e5d8:     	add	x8, x8, #0x1
100a5e5dc:     	str	x8, [x28]
100a5e5e0:     	ldr	x8, [sp, #0xb0]
100a5e5e4:     	cbnz	x8, 0x100a5e5fc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x2ac>
100a5e5e8:     	b	0x100a5e624 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x2d4>
100a5e5ec:     	mov	x0, x22
100a5e5f0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5e5f4:     	ldr	x8, [sp, #0xb0]
100a5e5f8:     	cbz	x8, 0x100a5e624 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x2d4>
100a5e5fc:     	ldr	x9, [x8]
100a5e600:     	subs	x9, x9, #0x1
100a5e604:     	str	x9, [x8]
100a5e608:     	b.ne	0x100a5e624 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x2d4>
100a5e60c:     	ldr	x9, [x8, #0x8]
100a5e610:     	ldr	x9, [x9, #0x30]
100a5e614:     	mov	x28, x0
100a5e618:     	mov	x0, x8
100a5e61c:     	blr	x9
100a5e620:     	mov	x0, x28
100a5e624:     	str	x0, [sp, #0xb0]
100a5e628:     	stp	x25, x26, [sp, #0x28]
100a5e62c:     	stp	x27, x24, [sp, #0x18]
100a5e630:     	stp	x19, x23, [sp, #0x8]
100a5e634:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a5e638:     	add	x1, x1, #0xbb8
100a5e63c:     	str	x20, [sp]
100a5e640:     	mov	x0, x22
100a5e644:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a5e648:     	adrp	x28, 0x10260f000 <__MergedGlobals.122+0x600>
100a5e64c:     	ldr	x0, [x28, #0xe30]
100a5e650:     	cmp	x22, x0
100a5e654:     	b.ne	0x100a5e678 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x328>
100a5e658:     	ldr	x8, [x0]
100a5e65c:     	subs	x8, x8, #0x1
100a5e660:     	str	x8, [x0]
100a5e664:     	b.ne	0x100a5e674 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x324>
100a5e668:     	ldr	x8, [x0, #0x8]
100a5e66c:     	ldr	x8, [x8, #0x30]
100a5e670:     	blr	x8
100a5e674:     	str	xzr, [x28, #0xe30]
100a5e678:     	ldr	x8, [x21, #0x38]
100a5e67c:     	ldr	x9, [x8, #0x8]
100a5e680:     	ldp	x22, x9, [x9, #0x28]
100a5e684:     	str	x9, [x8, #0x8]
100a5e688:     	mov	w8, #-0x1               ; =-1
100a5e68c:     	str	w8, [x22, #0x40]
100a5e690:     	ldr	x0, [x22, #0x10]
100a5e694:     	cbz	x0, 0x100a5e6ac <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x35c>
100a5e698:     	str	xzr, [x22, #0x10]
100a5e69c:     	ldr	x8, [x0]
100a5e6a0:     	subs	x8, x8, #0x1
100a5e6a4:     	str	x8, [x0]
100a5e6a8:     	b.eq	0x100a5e8c4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x574>
100a5e6ac:     	ldr	x8, [x22]
100a5e6b0:     	subs	x8, x8, #0x1
100a5e6b4:     	str	x8, [x22]
100a5e6b8:     	b.ne	0x100a5e6cc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x37c>
100a5e6bc:     	ldr	x8, [x22, #0x8]
100a5e6c0:     	ldr	x8, [x8, #0x30]
100a5e6c4:     	mov	x0, x22
100a5e6c8:     	blr	x8
100a5e6cc:     	str	xzr, [x22, #0x88]
100a5e6d0:     	ldr	q0, [sp, #0xa0]
100a5e6d4:     	str	q0, [sp, #0x60]
100a5e6d8:     	ldr	x8, [sp, #0xb0]
100a5e6dc:     	str	x8, [sp, #0x70]
100a5e6e0:     	stp	xzr, xzr, [sp, #0xa0]
100a5e6e4:     	str	xzr, [sp, #0xb0]
100a5e6e8:     	cbz	x23, 0x100a5e70c <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x3bc>
100a5e6ec:     	ldr	x8, [x23]
100a5e6f0:     	subs	x8, x8, #0x1
100a5e6f4:     	str	x8, [x23]
100a5e6f8:     	b.ne	0x100a5e70c <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x3bc>
100a5e6fc:     	ldr	x8, [x23, #0x8]
100a5e700:     	ldr	x8, [x8, #0x30]
100a5e704:     	mov	x0, x23
100a5e708:     	blr	x8
100a5e70c:     	cbz	x27, 0x100a5e730 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x3e0>
100a5e710:     	ldr	x8, [x27]
100a5e714:     	subs	x8, x8, #0x1
100a5e718:     	str	x8, [x27]
100a5e71c:     	b.ne	0x100a5e730 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x3e0>
100a5e720:     	ldr	x8, [x27, #0x8]
100a5e724:     	ldr	x8, [x8, #0x30]
100a5e728:     	mov	x0, x27
100a5e72c:     	blr	x8
100a5e730:     	cbz	x24, 0x100a5e754 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x404>
100a5e734:     	ldr	x8, [x24]
100a5e738:     	subs	x8, x8, #0x1
100a5e73c:     	str	x8, [x24]
100a5e740:     	b.ne	0x100a5e754 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x404>
100a5e744:     	ldr	x8, [x24, #0x8]
100a5e748:     	ldr	x8, [x8, #0x30]
100a5e74c:     	mov	x0, x24
100a5e750:     	blr	x8
100a5e754:     	cbz	x25, 0x100a5e778 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x428>
100a5e758:     	ldr	x8, [x25]
100a5e75c:     	subs	x8, x8, #0x1
100a5e760:     	str	x8, [x25]
100a5e764:     	b.ne	0x100a5e778 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x428>
100a5e768:     	ldr	x8, [x25, #0x8]
100a5e76c:     	ldr	x8, [x8, #0x30]
100a5e770:     	mov	x0, x25
100a5e774:     	blr	x8
100a5e778:     	cbz	x26, 0x100a5e79c <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x44c>
100a5e77c:     	ldr	x8, [x26]
100a5e780:     	subs	x8, x8, #0x1
100a5e784:     	str	x8, [x26]
100a5e788:     	b.ne	0x100a5e79c <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x44c>
100a5e78c:     	ldr	x8, [x26, #0x8]
100a5e790:     	ldr	x8, [x8, #0x30]
100a5e794:     	mov	x0, x26
100a5e798:     	blr	x8
100a5e79c:     	ldr	q0, [sp, #0x60]
100a5e7a0:     	str	q0, [sp, #0xa0]
100a5e7a4:     	ldr	x8, [sp, #0x70]
100a5e7a8:     	str	x8, [sp, #0xb0]
100a5e7ac:     	ldr	x8, [x20]
100a5e7b0:     	subs	x8, x8, #0x1
100a5e7b4:     	str	x8, [x20]
100a5e7b8:     	b.eq	0x100a5e890 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x540>
100a5e7bc:     	ldr	x8, [x19]
100a5e7c0:     	subs	x8, x8, #0x1
100a5e7c4:     	str	x8, [x19]
100a5e7c8:     	b.eq	0x100a5e8b0 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x560>
100a5e7cc:     	ldr	x8, [sp, #0xb0]
100a5e7d0:     	ldp	x0, x20, [x21, #0x60]
100a5e7d4:     	ldr	x19, [x21, #0x70]
100a5e7d8:     	ldr	q0, [sp, #0xa0]
100a5e7dc:     	str	q0, [x21, #0x60]
100a5e7e0:     	str	x8, [x21, #0x70]
100a5e7e4:     	cbz	x0, 0x100a5e804 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x4b4>
100a5e7e8:     	ldr	x8, [x0]
100a5e7ec:     	subs	x8, x8, #0x1
100a5e7f0:     	str	x8, [x0]
100a5e7f4:     	b.ne	0x100a5e804 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x4b4>
100a5e7f8:     	ldr	x8, [x0, #0x8]
100a5e7fc:     	ldr	x8, [x8, #0x30]
100a5e800:     	blr	x8
100a5e804:     	cbz	x20, 0x100a5e828 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x4d8>
100a5e808:     	ldr	x8, [x20]
100a5e80c:     	subs	x8, x8, #0x1
100a5e810:     	str	x8, [x20]
100a5e814:     	b.ne	0x100a5e828 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x4d8>
100a5e818:     	ldr	x8, [x20, #0x8]
100a5e81c:     	ldr	x8, [x8, #0x30]
100a5e820:     	mov	x0, x20
100a5e824:     	blr	x8
100a5e828:     	mov	x0, #0x0                ; =0
100a5e82c:     	cbz	x19, 0x100a5e858 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x508>
100a5e830:     	ldr	x8, [x19]
100a5e834:     	subs	x8, x8, #0x1
100a5e838:     	str	x8, [x19]
100a5e83c:     	b.ne	0x100a5e858 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x508>
100a5e840:     	ldr	x8, [x19, #0x8]
100a5e844:     	ldr	x8, [x8, #0x30]
100a5e848:     	mov	x20, x0
100a5e84c:     	mov	x0, x19
100a5e850:     	blr	x8
100a5e854:     	mov	x0, x20
100a5e858:     	ldur	x8, [x29, #-0x60]
100a5e85c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5e860:     	ldr	x9, [x9, #0x10]
100a5e864:     	ldr	x9, [x9]
100a5e868:     	cmp	x9, x8
100a5e86c:     	b.ne	0x100a5f31c <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xfcc>
100a5e870:     	ldp	x29, x30, [sp, #0x160]
100a5e874:     	ldp	x20, x19, [sp, #0x150]
100a5e878:     	ldp	x22, x21, [sp, #0x140]
100a5e87c:     	ldp	x24, x23, [sp, #0x130]
100a5e880:     	ldp	x26, x25, [sp, #0x120]
100a5e884:     	ldp	x28, x27, [sp, #0x110]
100a5e888:     	add	sp, sp, #0x170
100a5e88c:     	ret
100a5e890:     	ldr	x8, [x20, #0x8]
100a5e894:     	ldr	x8, [x8, #0x30]
100a5e898:     	mov	x0, x20
100a5e89c:     	blr	x8
100a5e8a0:     	ldr	x8, [x19]
100a5e8a4:     	subs	x8, x8, #0x1
100a5e8a8:     	str	x8, [x19]
100a5e8ac:     	b.ne	0x100a5e7cc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x47c>
100a5e8b0:     	ldr	x8, [x19, #0x8]
100a5e8b4:     	ldr	x8, [x8, #0x30]
100a5e8b8:     	mov	x0, x19
100a5e8bc:     	blr	x8
100a5e8c0:     	b	0x100a5e7cc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x47c>
100a5e8c4:     	ldr	x8, [x0, #0x8]
100a5e8c8:     	ldr	x8, [x8, #0x30]
100a5e8cc:     	blr	x8
100a5e8d0:     	ldr	x8, [x22]
100a5e8d4:     	subs	x8, x8, #0x1
100a5e8d8:     	str	x8, [x22]
100a5e8dc:     	b.ne	0x100a5e6cc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x37c>
100a5e8e0:     	b	0x100a5e6bc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x36c>
100a5e8e4:     	mov	x0, x25
100a5e8e8:     	bl	0x1024b0e04 <_MAKE_UNPACK_ITERATOR>
100a5e8ec:     	mov	x24, x0
100a5e8f0:     	ldr	x8, [x25]
100a5e8f4:     	subs	x8, x8, #0x1
100a5e8f8:     	str	x8, [x25]
100a5e8fc:     	b.ne	0x100a5e910 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x5c0>
100a5e900:     	ldr	x8, [x25, #0x8]
100a5e904:     	ldr	x8, [x8, #0x30]
100a5e908:     	mov	x0, x25
100a5e90c:     	blr	x8
100a5e910:     	cbz	x24, 0x100a5e564 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x214>
100a5e914:     	ldr	x8, [x24, #0x8]
100a5e918:     	ldr	x8, [x8, #0xe0]
100a5e91c:     	mov	x0, x24
100a5e920:     	blr	x8
100a5e924:     	mov	x23, x0
100a5e928:     	cbz	x0, 0x100a5f0f8 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xda8>
100a5e92c:     	ldr	x8, [x24, #0x8]
100a5e930:     	ldr	x8, [x8, #0xe0]
100a5e934:     	mov	x0, x24
100a5e938:     	blr	x8
100a5e93c:     	cbz	x0, 0x100a5f10c <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xdbc>
100a5e940:     	mov	x27, x0
100a5e944:     	add	x1, sp, #0xa0
100a5e948:     	mov	x0, x21
100a5e94c:     	mov	x2, x24
100a5e950:     	mov	w3, #0x2                ; =2
100a5e954:     	bl	0x100a54108 <_UNPACK_ITERATOR_CHECK>
100a5e958:     	tbz	w0, #0x0, 0x100a5f120 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xdd0>
100a5e95c:     	ldr	x8, [x24]
100a5e960:     	subs	x8, x8, #0x1
100a5e964:     	str	x8, [x24]
100a5e968:     	b.eq	0x100a5eaa0 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x750>
100a5e96c:     	ldr	x8, [x23]
100a5e970:     	cbz	x8, 0x100a5eab8 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x768>
100a5e974:     	mov	x8, x27
100a5e978:     	ldr	x9, [x27]
100a5e97c:     	cbz	x9, 0x100a5ead4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x784>
100a5e980:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5e984:     	ldr	x26, [x26, #0x388]
100a5e988:     	cmp	x8, x26
100a5e98c:     	b.eq	0x100a5eaf8 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x7a8>
100a5e990:     	mov	x26, #0x0               ; =0
100a5e994:     	mov	x25, #0x0               ; =0
100a5e998:     	mov	x24, #0x0               ; =0
100a5e99c:     	ldr	x9, [x8]
100a5e9a0:     	add	x9, x9, #0x1
100a5e9a4:     	str	x9, [x8]
100a5e9a8:     	mov	x22, x8
100a5e9ac:     	ldr	x0, [x21, #0x38]
100a5e9b0:     	bl	0x100a4fbec <_popFrameStack>
100a5e9b4:     	ldr	x8, [x23]
100a5e9b8:     	subs	x8, x8, #0x1
100a5e9bc:     	str	x8, [x23]
100a5e9c0:     	b.ne	0x100a5e9d4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x684>
100a5e9c4:     	ldr	x8, [x23, #0x8]
100a5e9c8:     	ldr	x8, [x8, #0x30]
100a5e9cc:     	mov	x0, x23
100a5e9d0:     	blr	x8
100a5e9d4:     	mov	x0, x27
100a5e9d8:     	cbz	x22, 0x100a5ea00 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x6b0>
100a5e9dc:     	ldr	x8, [x22]
100a5e9e0:     	subs	x8, x8, #0x1
100a5e9e4:     	str	x8, [x22]
100a5e9e8:     	b.ne	0x100a5ea00 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x6b0>
100a5e9ec:     	ldr	x8, [x22, #0x8]
100a5e9f0:     	ldr	x8, [x8, #0x30]
100a5e9f4:     	mov	x0, x22
100a5e9f8:     	blr	x8
100a5e9fc:     	mov	x0, x27
100a5ea00:     	cbz	x24, 0x100a5ea28 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x6d8>
100a5ea04:     	ldr	x8, [x24]
100a5ea08:     	subs	x8, x8, #0x1
100a5ea0c:     	str	x8, [x24]
100a5ea10:     	b.ne	0x100a5ea28 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x6d8>
100a5ea14:     	ldr	x8, [x24, #0x8]
100a5ea18:     	ldr	x8, [x8, #0x30]
100a5ea1c:     	mov	x0, x24
100a5ea20:     	blr	x8
100a5ea24:     	mov	x0, x27
100a5ea28:     	cbz	x25, 0x100a5ea50 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x700>
100a5ea2c:     	ldr	x8, [x25]
100a5ea30:     	subs	x8, x8, #0x1
100a5ea34:     	str	x8, [x25]
100a5ea38:     	b.ne	0x100a5ea50 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x700>
100a5ea3c:     	ldr	x8, [x25, #0x8]
100a5ea40:     	ldr	x8, [x8, #0x30]
100a5ea44:     	mov	x0, x25
100a5ea48:     	blr	x8
100a5ea4c:     	mov	x0, x27
100a5ea50:     	cbz	x26, 0x100a5ea78 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x728>
100a5ea54:     	ldr	x8, [x26]
100a5ea58:     	subs	x8, x8, #0x1
100a5ea5c:     	str	x8, [x26]
100a5ea60:     	b.ne	0x100a5ea78 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x728>
100a5ea64:     	ldr	x8, [x26, #0x8]
100a5ea68:     	ldr	x8, [x8, #0x30]
100a5ea6c:     	mov	x0, x26
100a5ea70:     	blr	x8
100a5ea74:     	mov	x0, x27
100a5ea78:     	ldr	x8, [x20]
100a5ea7c:     	subs	x8, x8, #0x1
100a5ea80:     	str	x8, [x20]
100a5ea84:     	b.ne	0x100a5e830 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x4e0>
100a5ea88:     	ldr	x8, [x20, #0x8]
100a5ea8c:     	ldr	x8, [x8, #0x30]
100a5ea90:     	mov	x0, x20
100a5ea94:     	blr	x8
100a5ea98:     	mov	x0, x27
100a5ea9c:     	b	0x100a5e830 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x4e0>
100a5eaa0:     	ldr	x8, [x24, #0x8]
100a5eaa4:     	ldr	x8, [x8, #0x30]
100a5eaa8:     	mov	x0, x24
100a5eaac:     	blr	x8
100a5eab0:     	ldr	x8, [x23]
100a5eab4:     	cbnz	x8, 0x100a5e974 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x624>
100a5eab8:     	ldr	x8, [x23, #0x8]
100a5eabc:     	ldr	x8, [x8, #0x30]
100a5eac0:     	mov	x0, x23
100a5eac4:     	blr	x8
100a5eac8:     	mov	x8, x27
100a5eacc:     	ldr	x9, [x27]
100a5ead0:     	cbnz	x9, 0x100a5e980 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x630>
100a5ead4:     	ldr	x8, [x8, #0x8]
100a5ead8:     	ldr	x8, [x8, #0x30]
100a5eadc:     	mov	x0, x27
100a5eae0:     	blr	x8
100a5eae4:     	mov	x8, x27
100a5eae8:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5eaec:     	ldr	x26, [x26, #0x388]
100a5eaf0:     	cmp	x27, x26
100a5eaf4:     	b.ne	0x100a5e990 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x640>
100a5eaf8:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a5eafc:     	add	x28, x28, #0xf78
100a5eb00:     	ldr	x2, [x28, #0x160]
100a5eb04:     	mov	x0, x21
100a5eb08:     	mov	x1, x23
100a5eb0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5eb10:     	mov	x25, x0
100a5eb14:     	cbz	x0, 0x100a5edb0 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xa60>
100a5eb18:     	mov	w8, #0x108              ; =264
100a5eb1c:     	str	w8, [x22, #0x28]
100a5eb20:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5eb24:     	ldr	x2, [x8, #0x220]
100a5eb28:     	mov	x0, x21
100a5eb2c:     	mov	x1, x25
100a5eb30:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a5eb34:     	mov	x24, x0
100a5eb38:     	ldr	x8, [x25]
100a5eb3c:     	subs	x8, x8, #0x1
100a5eb40:     	str	x8, [x25]
100a5eb44:     	b.ne	0x100a5eb58 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x808>
100a5eb48:     	ldr	x8, [x25, #0x8]
100a5eb4c:     	ldr	x8, [x8, #0x30]
100a5eb50:     	mov	x0, x25
100a5eb54:     	blr	x8
100a5eb58:     	cbz	x24, 0x100a5edbc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xa6c>
100a5eb5c:     	mov	x0, x24
100a5eb60:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a5eb64:     	cmp	w0, #0x1
100a5eb68:     	b.eq	0x100a5ebec <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x89c>
100a5eb6c:     	cmn	w0, #0x1
100a5eb70:     	b.ne	0x100a5ebbc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x86c>
100a5eb74:     	ldr	q0, [x21, #0x60]
100a5eb78:     	str	q0, [sp, #0xa0]
100a5eb7c:     	ldr	x8, [x21, #0x70]
100a5eb80:     	str	x8, [sp, #0xb0]
100a5eb84:     	stp	xzr, xzr, [x21, #0x68]
100a5eb88:     	str	xzr, [x21, #0x60]
100a5eb8c:     	ldr	x8, [x24]
100a5eb90:     	subs	x8, x8, #0x1
100a5eb94:     	str	x8, [x24]
100a5eb98:     	b.ne	0x100a5ebac <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x85c>
100a5eb9c:     	ldr	x8, [x24, #0x8]
100a5eba0:     	ldr	x8, [x8, #0x30]
100a5eba4:     	mov	x0, x24
100a5eba8:     	blr	x8
100a5ebac:     	mov	x26, #0x0               ; =0
100a5ebb0:     	mov	x25, #0x0               ; =0
100a5ebb4:     	mov	x24, #0x0               ; =0
100a5ebb8:     	b	0x100a5eddc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xa8c>
100a5ebbc:     	ldr	x8, [x24]
100a5ebc0:     	subs	x8, x8, #0x1
100a5ebc4:     	str	x8, [x24]
100a5ebc8:     	b.ne	0x100a5ebdc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x88c>
100a5ebcc:     	ldr	x8, [x24, #0x8]
100a5ebd0:     	ldr	x8, [x8, #0x30]
100a5ebd4:     	mov	x0, x24
100a5ebd8:     	blr	x8
100a5ebdc:     	ldr	x24, [x28, #0x48]
100a5ebe0:     	ldr	x8, [x24]
100a5ebe4:     	add	x8, x8, #0x1
100a5ebe8:     	str	x8, [x24]
100a5ebec:     	mov	x0, x24
100a5ebf0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a5ebf4:     	mov	x25, x0
100a5ebf8:     	ldr	x8, [x24]
100a5ebfc:     	subs	x8, x8, #0x1
100a5ec00:     	str	x8, [x24]
100a5ec04:     	b.ne	0x100a5ec18 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x8c8>
100a5ec08:     	ldr	x8, [x24, #0x8]
100a5ec0c:     	ldr	x8, [x8, #0x30]
100a5ec10:     	mov	x0, x24
100a5ec14:     	blr	x8
100a5ec18:     	cbz	x25, 0x100a5edb0 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xa60>
100a5ec1c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5ec20:     	ldr	x2, [x8, #0xf40]
100a5ec24:     	mov	x0, x21
100a5ec28:     	mov	x1, x25
100a5ec2c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5ec30:     	mov	x24, x0
100a5ec34:     	ldr	x8, [x25]
100a5ec38:     	subs	x8, x8, #0x1
100a5ec3c:     	str	x8, [x25]
100a5ec40:     	b.ne	0x100a5ec54 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x904>
100a5ec44:     	ldr	x8, [x25, #0x8]
100a5ec48:     	ldr	x8, [x8, #0x30]
100a5ec4c:     	mov	x0, x25
100a5ec50:     	blr	x8
100a5ec54:     	cbz	x24, 0x100a5edbc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xa6c>
100a5ec58:     	mov	w8, #0x108              ; =264
100a5ec5c:     	str	w8, [x22, #0x28]
100a5ec60:     	mov	x0, x21
100a5ec64:     	mov	x1, x24
100a5ec68:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a5ec6c:     	mov	x25, x0
100a5ec70:     	ldr	x8, [x24]
100a5ec74:     	subs	x8, x8, #0x1
100a5ec78:     	str	x8, [x24]
100a5ec7c:     	b.ne	0x100a5ec90 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x940>
100a5ec80:     	ldr	x8, [x24, #0x8]
100a5ec84:     	ldr	x8, [x8, #0x30]
100a5ec88:     	mov	x0, x24
100a5ec8c:     	blr	x8
100a5ec90:     	cbz	x25, 0x100a5edb0 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xa60>
100a5ec94:     	ldr	x2, [x28, #0x1b8]
100a5ec98:     	mov	x0, x21
100a5ec9c:     	mov	x1, x25
100a5eca0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5eca4:     	mov	x27, x0
100a5eca8:     	ldr	x8, [x25]
100a5ecac:     	subs	x8, x8, #0x1
100a5ecb0:     	str	x8, [x25]
100a5ecb4:     	b.ne	0x100a5ecc8 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x978>
100a5ecb8:     	ldr	x8, [x25, #0x8]
100a5ecbc:     	ldr	x8, [x8, #0x30]
100a5ecc0:     	mov	x0, x25
100a5ecc4:     	blr	x8
100a5ecc8:     	cbz	x27, 0x100a5edec <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xa9c>
100a5eccc:     	mov	w8, #0x108              ; =264
100a5ecd0:     	str	w8, [x22, #0x28]
100a5ecd4:     	mov	x0, x21
100a5ecd8:     	mov	x1, x27
100a5ecdc:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a5ece0:     	mov	x24, x0
100a5ece4:     	ldr	x8, [x27]
100a5ece8:     	subs	x8, x8, #0x1
100a5ecec:     	str	x8, [x27]
100a5ecf0:     	b.ne	0x100a5ed04 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x9b4>
100a5ecf4:     	ldr	x8, [x27, #0x8]
100a5ecf8:     	ldr	x8, [x8, #0x30]
100a5ecfc:     	mov	x0, x27
100a5ed00:     	blr	x8
100a5ed04:     	cbz	x24, 0x100a5edbc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xa6c>
100a5ed08:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5ed0c:     	ldr	x2, [x8, #0x228]
100a5ed10:     	mov	x0, x21
100a5ed14:     	mov	x1, x20
100a5ed18:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5ed1c:     	cbz	x0, 0x100a5eda4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xa54>
100a5ed20:     	mov	x27, x0
100a5ed24:     	mov	w8, #0x109              ; =265
100a5ed28:     	str	w8, [x22, #0x28]
100a5ed2c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5ed30:     	ldr	x2, [x8, #0x230]
100a5ed34:     	mov	x0, x21
100a5ed38:     	mov	x1, x27
100a5ed3c:     	mov	x3, x24
100a5ed40:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a5ed44:     	mov	x25, x0
100a5ed48:     	ldr	x8, [x27]
100a5ed4c:     	subs	x8, x8, #0x1
100a5ed50:     	str	x8, [x27]
100a5ed54:     	b.ne	0x100a5ed68 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xa18>
100a5ed58:     	ldr	x8, [x27, #0x8]
100a5ed5c:     	ldr	x8, [x8, #0x30]
100a5ed60:     	mov	x0, x27
100a5ed64:     	blr	x8
100a5ed68:     	cbz	x25, 0x100a5edf8 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xaa8>
100a5ed6c:     	mov	x0, x25
100a5ed70:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a5ed74:     	mov	x27, x0
100a5ed78:     	ldr	x8, [x25]
100a5ed7c:     	subs	x8, x8, #0x1
100a5ed80:     	str	x8, [x25]
100a5ed84:     	b.ne	0x100a5ed98 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xa48>
100a5ed88:     	ldr	x8, [x25, #0x8]
100a5ed8c:     	ldr	x8, [x8, #0x30]
100a5ed90:     	mov	x0, x25
100a5ed94:     	blr	x8
100a5ed98:     	cbz	w27, 0x100a5ee24 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xad4>
100a5ed9c:     	cmn	w27, #0x1
100a5eda0:     	b.ne	0x100a5ee68 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xb18>
100a5eda4:     	mov	x26, #0x0               ; =0
100a5eda8:     	mov	x25, #0x0               ; =0
100a5edac:     	b	0x100a5edfc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xaac>
100a5edb0:     	mov	x26, #0x0               ; =0
100a5edb4:     	mov	x24, #0x0               ; =0
100a5edb8:     	b	0x100a5edc4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xa74>
100a5edbc:     	mov	x26, #0x0               ; =0
100a5edc0:     	mov	x25, #0x0               ; =0
100a5edc4:     	ldr	q0, [x21, #0x60]
100a5edc8:     	str	q0, [sp, #0xa0]
100a5edcc:     	ldr	x8, [x21, #0x70]
100a5edd0:     	str	x8, [sp, #0xb0]
100a5edd4:     	stp	xzr, xzr, [x21, #0x68]
100a5edd8:     	str	xzr, [x21, #0x60]
100a5eddc:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5ede0:     	ldr	x27, [x27, #0x388]
100a5ede4:     	mov	w1, #0x108              ; =264
100a5ede8:     	b	0x100a5e5b4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x264>
100a5edec:     	mov	x26, #0x0               ; =0
100a5edf0:     	mov	x25, #0x0               ; =0
100a5edf4:     	b	0x100a5edb4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xa64>
100a5edf8:     	mov	x26, #0x0               ; =0
100a5edfc:     	ldr	q0, [x21, #0x60]
100a5ee00:     	str	q0, [sp, #0xa0]
100a5ee04:     	ldr	x8, [x21, #0x70]
100a5ee08:     	str	x8, [sp, #0xb0]
100a5ee0c:     	stp	xzr, xzr, [x21, #0x68]
100a5ee10:     	str	xzr, [x21, #0x60]
100a5ee14:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5ee18:     	ldr	x27, [x27, #0x388]
100a5ee1c:     	mov	w1, #0x109              ; =265
100a5ee20:     	b	0x100a5e5b4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x264>
100a5ee24:     	mov	w8, #0x10a              ; =266
100a5ee28:     	str	w8, [x22, #0x28]
100a5ee2c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5ee30:     	add	x8, x8, #0xf30
100a5ee34:     	ldr	x2, [x8]
100a5ee38:     	ldr	x8, [x8, #0x308]
100a5ee3c:     	add	x3, x8, #0x18
100a5ee40:     	mov	x0, x21
100a5ee44:     	mov	x1, x20
100a5ee48:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a5ee4c:     	cbz	x0, 0x100a5f1c4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xe74>
100a5ee50:     	mov	x27, x0
100a5ee54:     	mov	x26, #0x0               ; =0
100a5ee58:     	mov	x25, #0x0               ; =0
100a5ee5c:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5ee60:     	ldr	x22, [x22, #0x388]
100a5ee64:     	b	0x100a5e9ac <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x65c>
100a5ee68:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
100a5ee6c:     	mov	x1, x0
100a5ee70:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5ee74:     	ldr	x2, [x8, #0xeb8]
100a5ee78:     	mov	x0, x21
100a5ee7c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5ee80:     	cbz	x0, 0x100a5f1f4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xea4>
100a5ee84:     	mov	x27, x0
100a5ee88:     	mov	w8, #0x10c              ; =268
100a5ee8c:     	str	w8, [x22, #0x28]
100a5ee90:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5ee94:     	ldr	x2, [x8, #0xd0]
100a5ee98:     	mov	x0, x21
100a5ee9c:     	mov	x1, x20
100a5eea0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a5eea4:     	str	x0, [sp, #0x58]
100a5eea8:     	cbz	x0, 0x100a5f224 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xed4>
100a5eeac:     	ldr	x2, [x28, #0x48]
100a5eeb0:     	mov	x0, x21
100a5eeb4:     	mov	x1, x24
100a5eeb8:     	bl	0x10241882c <_BUILTIN_FORMAT>
100a5eebc:     	cbz	x0, 0x100a5f2c8 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xf78>
100a5eec0:     	mov	x25, x0
100a5eec4:     	mov	x0, x21
100a5eec8:     	mov	w1, #0x2                ; =2
100a5eecc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a5eed0:     	str	x0, [sp, #0x50]
100a5eed4:     	str	x25, [x0, #0x18]
100a5eed8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5eedc:     	ldr	x2, [x8, #0x110]
100a5eee0:     	mov	x0, x21
100a5eee4:     	mov	x1, x20
100a5eee8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5eeec:     	cbz	x0, 0x100a5f274 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xf24>
100a5eef0:     	mov	x25, x0
100a5eef4:     	ldr	x2, [x28, #0x48]
100a5eef8:     	mov	x0, x21
100a5eefc:     	mov	x1, x25
100a5ef00:     	bl	0x10241882c <_BUILTIN_FORMAT>
100a5ef04:     	str	x0, [sp, #0x48]
100a5ef08:     	ldr	x8, [x25]
100a5ef0c:     	subs	x8, x8, #0x1
100a5ef10:     	str	x8, [x25]
100a5ef14:     	b.ne	0x100a5ef28 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xbd8>
100a5ef18:     	ldr	x8, [x25, #0x8]
100a5ef1c:     	ldr	x8, [x8, #0x30]
100a5ef20:     	mov	x0, x25
100a5ef24:     	blr	x8
100a5ef28:     	ldr	x8, [sp, #0x48]
100a5ef2c:     	cbz	x8, 0x100a5f274 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xf24>
100a5ef30:     	ldp	x8, x25, [sp, #0x48]
100a5ef34:     	str	x8, [x25, #0x20]
100a5ef38:     	ldr	x0, [x28, #0x48]
100a5ef3c:     	mov	x1, x25
100a5ef40:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100a5ef44:     	str	x0, [sp, #0x48]
100a5ef48:     	ldr	x8, [x25]
100a5ef4c:     	subs	x8, x8, #0x1
100a5ef50:     	str	x8, [x25]
100a5ef54:     	b.ne	0x100a5ef68 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xc18>
100a5ef58:     	ldr	x0, [sp, #0x50]
100a5ef5c:     	ldr	x8, [x0, #0x8]
100a5ef60:     	ldr	x8, [x8, #0x30]
100a5ef64:     	blr	x8
100a5ef68:     	mov	w8, #0x10b              ; =267
100a5ef6c:     	str	w8, [x22, #0x28]
100a5ef70:     	ldr	x9, [sp, #0x58]
100a5ef74:     	ldr	x8, [sp, #0x48]
100a5ef78:     	stp	x9, x8, [x29, #-0x80]
100a5ef7c:     	sub	x2, x29, #0x80
100a5ef80:     	mov	x0, x21
100a5ef84:     	mov	x1, x27
100a5ef88:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a5ef8c:     	mov	x25, x0
100a5ef90:     	ldr	x8, [x27]
100a5ef94:     	subs	x8, x8, #0x1
100a5ef98:     	str	x8, [x27]
100a5ef9c:     	b.eq	0x100a5f390 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1040>
100a5efa0:     	ldr	x9, [sp, #0x58]
100a5efa4:     	ldr	x8, [x9]
100a5efa8:     	subs	x8, x8, #0x1
100a5efac:     	str	x8, [x9]
100a5efb0:     	b.eq	0x100a5f3b4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1064>
100a5efb4:     	ldr	x9, [sp, #0x48]
100a5efb8:     	ldr	x8, [x9]
100a5efbc:     	subs	x8, x8, #0x1
100a5efc0:     	str	x8, [x9]
100a5efc4:     	b.eq	0x100a5f3d8 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1088>
100a5efc8:     	cbz	x25, 0x100a5f3ec <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x109c>
100a5efcc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5efd0:     	ldr	x8, [x8, #0x380]
100a5efd4:     	ldr	x9, [x8]
100a5efd8:     	add	x9, x9, #0x1
100a5efdc:     	str	x9, [x8]
100a5efe0:     	mov	x0, x21
100a5efe4:     	mov	x1, x25
100a5efe8:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100a5efec:     	cbz	x0, 0x100a5f3f4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x10a4>
100a5eff0:     	mov	x27, x0
100a5eff4:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a5eff8:     	str	w0, [sp, #0x58]
100a5effc:     	cmn	w0, #0x1
100a5f000:     	b.eq	0x100a5f414 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x10c4>
100a5f004:     	ldr	x8, [x27]
100a5f008:     	subs	x8, x8, #0x1
100a5f00c:     	str	x8, [x27]
100a5f010:     	b.ne	0x100a5f024 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xcd4>
100a5f014:     	ldr	x8, [x27, #0x8]
100a5f018:     	ldr	x8, [x8, #0x30]
100a5f01c:     	mov	x0, x27
100a5f020:     	blr	x8
100a5f024:     	ldr	w8, [sp, #0x58]
100a5f028:     	cbz	w8, 0x100a5f6d4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1384>
100a5f02c:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100a5f030:     	mov	x1, x0
100a5f034:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5f038:     	ldr	x2, [x8, #0x120]
100a5f03c:     	mov	x0, x21
100a5f040:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5f044:     	cbz	x0, 0x100a5f454 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1104>
100a5f048:     	mov	x27, x0
100a5f04c:     	mov	w8, #0x112              ; =274
100a5f050:     	str	w8, [x22, #0x28]
100a5f054:     	mov	x0, x21
100a5f058:     	mov	x1, x27
100a5f05c:     	mov	x2, x25
100a5f060:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a5f064:     	str	x0, [sp, #0x58]
100a5f068:     	ldr	x8, [x27]
100a5f06c:     	subs	x8, x8, #0x1
100a5f070:     	str	x8, [x27]
100a5f074:     	b.ne	0x100a5f088 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xd38>
100a5f078:     	ldr	x8, [x27, #0x8]
100a5f07c:     	ldr	x8, [x8, #0x30]
100a5f080:     	mov	x0, x27
100a5f084:     	blr	x8
100a5f088:     	ldr	x8, [sp, #0x58]
100a5f08c:     	cbz	x8, 0x100a5f454 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1104>
100a5f090:     	ldr	x9, [sp, #0x58]
100a5f094:     	ldr	x8, [x9]
100a5f098:     	subs	x8, x8, #0x1
100a5f09c:     	str	x8, [x9]
100a5f0a0:     	b.ne	0x100a5f0b4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xd64>
100a5f0a4:     	ldr	x0, [sp, #0x58]
100a5f0a8:     	ldr	x8, [x0, #0x8]
100a5f0ac:     	ldr	x8, [x8, #0x30]
100a5f0b0:     	blr	x8
100a5f0b4:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5f0b8:     	ldr	x26, [x26, #0x3a0]
100a5f0bc:     	ldr	x8, [x26]
100a5f0c0:     	add	x8, x8, #0x1
100a5f0c4:     	str	x8, [x26]
100a5f0c8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5f0cc:     	ldr	x9, [x9, #0x380]
100a5f0d0:     	ldr	x8, [x9]
100a5f0d4:     	subs	x8, x8, #0x1
100a5f0d8:     	str	x8, [x9]
100a5f0dc:     	b.ne	0x100a5f6dc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x138c>
100a5f0e0:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5f0e4:     	ldr	x0, [x0, #0x380]
100a5f0e8:     	ldr	x8, [x0, #0x8]
100a5f0ec:     	ldr	x8, [x8, #0x30]
100a5f0f0:     	blr	x8
100a5f0f4:     	b	0x100a5f6dc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x138c>
100a5f0f8:     	add	x1, sp, #0xa0
100a5f0fc:     	sub	x2, x29, #0x80
100a5f100:     	mov	x0, x21
100a5f104:     	bl	0x1024b1654 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package.cold.2>
100a5f108:     	b	0x100a5f11c <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xdcc>
100a5f10c:     	add	x1, sp, #0xa0
100a5f110:     	sub	x2, x29, #0x80
100a5f114:     	mov	x0, x21
100a5f118:     	bl	0x1024b15ec <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package.cold.1>
100a5f11c:     	ldur	x27, [x29, #-0x80]
100a5f120:     	ldr	q0, [sp, #0xa0]
100a5f124:     	stur	q0, [x29, #-0x80]
100a5f128:     	ldr	x8, [sp, #0xb0]
100a5f12c:     	stur	x8, [x29, #-0x70]
100a5f130:     	stp	xzr, xzr, [sp, #0xa8]
100a5f134:     	str	xzr, [sp, #0xa0]
100a5f138:     	ldr	x8, [x24]
100a5f13c:     	subs	x8, x8, #0x1
100a5f140:     	str	x8, [x24]
100a5f144:     	mov	x0, x27
100a5f148:     	b.ne	0x100a5f160 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xe10>
100a5f14c:     	ldr	x8, [x24, #0x8]
100a5f150:     	ldr	x8, [x8, #0x30]
100a5f154:     	mov	x0, x24
100a5f158:     	blr	x8
100a5f15c:     	mov	x0, x27
100a5f160:     	ldur	q0, [x29, #-0x80]
100a5f164:     	stur	q0, [x29, #-0xa0]
100a5f168:     	ldur	x8, [x29, #-0x70]
100a5f16c:     	stur	x8, [x29, #-0x90]
100a5f170:     	stp	xzr, xzr, [sp, #0xa8]
100a5f174:     	str	xzr, [sp, #0xa0]
100a5f178:     	cbz	x23, 0x100a5f1a0 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xe50>
100a5f17c:     	ldr	x8, [x23]
100a5f180:     	subs	x8, x8, #0x1
100a5f184:     	str	x8, [x23]
100a5f188:     	b.ne	0x100a5f1a0 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xe50>
100a5f18c:     	ldr	x8, [x23, #0x8]
100a5f190:     	ldr	x8, [x8, #0x30]
100a5f194:     	mov	x0, x23
100a5f198:     	blr	x8
100a5f19c:     	mov	x0, x27
100a5f1a0:     	cbz	x0, 0x100a5e58c <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x23c>
100a5f1a4:     	ldr	x8, [x0]
100a5f1a8:     	subs	x8, x8, #0x1
100a5f1ac:     	str	x8, [x0]
100a5f1b0:     	b.ne	0x100a5e58c <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x23c>
100a5f1b4:     	ldr	x8, [x0, #0x8]
100a5f1b8:     	ldr	x8, [x8, #0x30]
100a5f1bc:     	blr	x8
100a5f1c0:     	b	0x100a5e58c <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x23c>
100a5f1c4:     	mov	x26, #0x0               ; =0
100a5f1c8:     	mov	x25, #0x0               ; =0
100a5f1cc:     	ldr	q0, [x21, #0x60]
100a5f1d0:     	str	q0, [sp, #0xa0]
100a5f1d4:     	ldr	x8, [x21, #0x70]
100a5f1d8:     	str	x8, [sp, #0xb0]
100a5f1dc:     	stp	xzr, xzr, [x21, #0x68]
100a5f1e0:     	str	xzr, [x21, #0x60]
100a5f1e4:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5f1e8:     	ldr	x27, [x27, #0x388]
100a5f1ec:     	mov	w1, #0x10a              ; =266
100a5f1f0:     	b	0x100a5e5b4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x264>
100a5f1f4:     	mov	x26, #0x0               ; =0
100a5f1f8:     	mov	x25, #0x0               ; =0
100a5f1fc:     	ldr	q0, [x21, #0x60]
100a5f200:     	str	q0, [sp, #0xa0]
100a5f204:     	ldr	x8, [x21, #0x70]
100a5f208:     	str	x8, [sp, #0xb0]
100a5f20c:     	stp	xzr, xzr, [x21, #0x68]
100a5f210:     	str	xzr, [x21, #0x60]
100a5f214:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5f218:     	ldr	x27, [x27, #0x388]
100a5f21c:     	mov	w1, #0x10b              ; =267
100a5f220:     	b	0x100a5e5b4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x264>
100a5f224:     	ldr	q0, [x21, #0x60]
100a5f228:     	str	q0, [sp, #0xa0]
100a5f22c:     	ldr	x8, [x21, #0x70]
100a5f230:     	str	x8, [sp, #0xb0]
100a5f234:     	stp	xzr, xzr, [x21, #0x68]
100a5f238:     	str	xzr, [x21, #0x60]
100a5f23c:     	ldr	x8, [x27]
100a5f240:     	subs	x8, x8, #0x1
100a5f244:     	str	x8, [x27]
100a5f248:     	b.ne	0x100a5f25c <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xf0c>
100a5f24c:     	ldr	x8, [x27, #0x8]
100a5f250:     	ldr	x8, [x8, #0x30]
100a5f254:     	mov	x0, x27
100a5f258:     	blr	x8
100a5f25c:     	mov	x26, #0x0               ; =0
100a5f260:     	mov	x25, #0x0               ; =0
100a5f264:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5f268:     	ldr	x27, [x27, #0x388]
100a5f26c:     	mov	w1, #0x10c              ; =268
100a5f270:     	b	0x100a5e5b4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x264>
100a5f274:     	ldr	q0, [x21, #0x60]
100a5f278:     	str	q0, [sp, #0xa0]
100a5f27c:     	ldr	x8, [x21, #0x70]
100a5f280:     	str	x8, [sp, #0xb0]
100a5f284:     	stp	xzr, xzr, [x21, #0x68]
100a5f288:     	str	xzr, [x21, #0x60]
100a5f28c:     	ldr	x8, [x27]
100a5f290:     	subs	x8, x8, #0x1
100a5f294:     	str	x8, [x27]
100a5f298:     	b.eq	0x100a5f320 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xfd0>
100a5f29c:     	ldr	x9, [sp, #0x58]
100a5f2a0:     	ldr	x8, [x9]
100a5f2a4:     	subs	x8, x8, #0x1
100a5f2a8:     	str	x8, [x9]
100a5f2ac:     	b.eq	0x100a5f344 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xff4>
100a5f2b0:     	ldr	x9, [sp, #0x50]
100a5f2b4:     	ldr	x8, [x9]
100a5f2b8:     	subs	x8, x8, #0x1
100a5f2bc:     	str	x8, [x9]
100a5f2c0:     	b.ne	0x100a5f378 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1028>
100a5f2c4:     	b	0x100a5f368 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1018>
100a5f2c8:     	ldr	q0, [x21, #0x60]
100a5f2cc:     	str	q0, [sp, #0xa0]
100a5f2d0:     	ldr	x8, [x21, #0x70]
100a5f2d4:     	str	x8, [sp, #0xb0]
100a5f2d8:     	stp	xzr, xzr, [x21, #0x68]
100a5f2dc:     	str	xzr, [x21, #0x60]
100a5f2e0:     	ldr	x8, [x27]
100a5f2e4:     	subs	x8, x8, #0x1
100a5f2e8:     	str	x8, [x27]
100a5f2ec:     	b.ne	0x100a5f300 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xfb0>
100a5f2f0:     	ldr	x8, [x27, #0x8]
100a5f2f4:     	ldr	x8, [x8, #0x30]
100a5f2f8:     	mov	x0, x27
100a5f2fc:     	blr	x8
100a5f300:     	ldr	x9, [sp, #0x58]
100a5f304:     	ldr	x8, [x9]
100a5f308:     	subs	x8, x8, #0x1
100a5f30c:     	str	x8, [x9]
100a5f310:     	b.ne	0x100a5f378 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1028>
100a5f314:     	ldr	x0, [sp, #0x58]
100a5f318:     	b	0x100a5f36c <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x101c>
100a5f31c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100a5f320:     	ldr	x8, [x27, #0x8]
100a5f324:     	ldr	x8, [x8, #0x30]
100a5f328:     	mov	x0, x27
100a5f32c:     	blr	x8
100a5f330:     	ldr	x9, [sp, #0x58]
100a5f334:     	ldr	x8, [x9]
100a5f338:     	subs	x8, x8, #0x1
100a5f33c:     	str	x8, [x9]
100a5f340:     	b.ne	0x100a5f2b0 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xf60>
100a5f344:     	ldr	x0, [sp, #0x58]
100a5f348:     	ldr	x8, [x0, #0x8]
100a5f34c:     	ldr	x8, [x8, #0x30]
100a5f350:     	blr	x8
100a5f354:     	ldr	x9, [sp, #0x50]
100a5f358:     	ldr	x8, [x9]
100a5f35c:     	subs	x8, x8, #0x1
100a5f360:     	str	x8, [x9]
100a5f364:     	b.ne	0x100a5f378 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1028>
100a5f368:     	ldr	x0, [sp, #0x50]
100a5f36c:     	ldr	x8, [x0, #0x8]
100a5f370:     	ldr	x8, [x8, #0x30]
100a5f374:     	blr	x8
100a5f378:     	mov	x26, #0x0               ; =0
100a5f37c:     	mov	x25, #0x0               ; =0
100a5f380:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5f384:     	ldr	x27, [x27, #0x388]
100a5f388:     	mov	w1, #0x10d              ; =269
100a5f38c:     	b	0x100a5e5b4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x264>
100a5f390:     	ldr	x8, [x27, #0x8]
100a5f394:     	ldr	x8, [x8, #0x30]
100a5f398:     	mov	x0, x27
100a5f39c:     	blr	x8
100a5f3a0:     	ldr	x9, [sp, #0x58]
100a5f3a4:     	ldr	x8, [x9]
100a5f3a8:     	subs	x8, x8, #0x1
100a5f3ac:     	str	x8, [x9]
100a5f3b0:     	b.ne	0x100a5efb4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xc64>
100a5f3b4:     	ldr	x0, [sp, #0x58]
100a5f3b8:     	ldr	x8, [x0, #0x8]
100a5f3bc:     	ldr	x8, [x8, #0x30]
100a5f3c0:     	blr	x8
100a5f3c4:     	ldr	x9, [sp, #0x48]
100a5f3c8:     	ldr	x8, [x9]
100a5f3cc:     	subs	x8, x8, #0x1
100a5f3d0:     	str	x8, [x9]
100a5f3d4:     	b.ne	0x100a5efc8 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xc78>
100a5f3d8:     	ldr	x0, [sp, #0x48]
100a5f3dc:     	ldr	x8, [x0, #0x8]
100a5f3e0:     	ldr	x8, [x8, #0x30]
100a5f3e4:     	blr	x8
100a5f3e8:     	cbnz	x25, 0x100a5efcc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xc7c>
100a5f3ec:     	mov	x26, #0x0               ; =0
100a5f3f0:     	b	0x100a5f1fc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0xeac>
100a5f3f4:     	ldr	q0, [x21, #0x60]
100a5f3f8:     	str	q0, [sp, #0xa0]
100a5f3fc:     	ldr	x8, [x21, #0x70]
100a5f400:     	str	x8, [sp, #0xb0]
100a5f404:     	stp	xzr, xzr, [x21, #0x68]
100a5f408:     	str	xzr, [x21, #0x60]
100a5f40c:     	mov	w1, #0x111              ; =273
100a5f410:     	b	0x100a5f470 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1120>
100a5f414:     	ldr	q0, [x21, #0x60]
100a5f418:     	str	q0, [sp, #0xa0]
100a5f41c:     	ldr	x8, [x21, #0x70]
100a5f420:     	str	x8, [sp, #0xb0]
100a5f424:     	stp	xzr, xzr, [x21, #0x68]
100a5f428:     	str	xzr, [x21, #0x60]
100a5f42c:     	ldr	x8, [x27]
100a5f430:     	subs	x8, x8, #0x1
100a5f434:     	str	x8, [x27]
100a5f438:     	b.ne	0x100a5f44c <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x10fc>
100a5f43c:     	ldr	x8, [x27, #0x8]
100a5f440:     	ldr	x8, [x8, #0x30]
100a5f444:     	mov	x0, x27
100a5f448:     	blr	x8
100a5f44c:     	mov	w1, #0x111              ; =273
100a5f450:     	b	0x100a5f470 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1120>
100a5f454:     	ldr	q0, [x21, #0x60]
100a5f458:     	str	q0, [sp, #0xa0]
100a5f45c:     	ldr	x8, [x21, #0x70]
100a5f460:     	str	x8, [sp, #0xb0]
100a5f464:     	stp	xzr, xzr, [x21, #0x68]
100a5f468:     	str	xzr, [x21, #0x60]
100a5f46c:     	mov	w1, #0x112              ; =274
100a5f470:     	ldr	q0, [sp, #0xa0]
100a5f474:     	stur	q0, [x29, #-0x80]
100a5f478:     	ldr	x8, [sp, #0xb0]
100a5f47c:     	stur	x8, [x29, #-0x70]
100a5f480:     	stp	xzr, xzr, [sp, #0xa8]
100a5f484:     	str	xzr, [sp, #0xa0]
100a5f488:     	ldr	x8, [x21, #0x140]
100a5f48c:     	str	x8, [sp, #0x58]
100a5f490:     	cbz	x8, 0x100a5f4a4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1154>
100a5f494:     	ldr	x9, [sp, #0x58]
100a5f498:     	ldr	x8, [x9]
100a5f49c:     	add	x8, x8, #0x1
100a5f4a0:     	str	x8, [x9]
100a5f4a4:     	ldur	x27, [x29, #-0x70]
100a5f4a8:     	mov	x0, x22
100a5f4ac:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5f4b0:     	str	x0, [sp, #0x50]
100a5f4b4:     	cbz	x27, 0x100a5f4cc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x117c>
100a5f4b8:     	ldr	x8, [sp, #0x50]
100a5f4bc:     	str	x27, [x8, #0x10]
100a5f4c0:     	ldr	x8, [x27]
100a5f4c4:     	add	x8, x8, #0x1
100a5f4c8:     	str	x8, [x27]
100a5f4cc:     	ldur	x0, [x29, #-0x70]
100a5f4d0:     	cbz	x0, 0x100a5f4f0 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x11a0>
100a5f4d4:     	ldr	x8, [x0]
100a5f4d8:     	subs	x8, x8, #0x1
100a5f4dc:     	str	x8, [x0]
100a5f4e0:     	b.ne	0x100a5f4f0 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x11a0>
100a5f4e4:     	ldr	x8, [x0, #0x8]
100a5f4e8:     	ldr	x8, [x8, #0x30]
100a5f4ec:     	blr	x8
100a5f4f0:     	ldr	x8, [sp, #0x50]
100a5f4f4:     	stur	x8, [x29, #-0x70]
100a5f4f8:     	sub	x1, x29, #0x80
100a5f4fc:     	mov	x0, x21
100a5f500:     	bl	0x100a52df8 <_PUBLISH_CURRENT_EXCEPTION>
100a5f504:     	ldr	x8, [x21, #0x140]
100a5f508:     	ldr	x1, [x8, #0x8]
100a5f50c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5f510:     	ldr	x8, [x8, #0x160]
100a5f514:     	ldr	x2, [x8]
100a5f518:     	mov	x0, x21
100a5f51c:     	bl	0x100a52f38 <_EXCEPTION_MATCH_BOOL>
100a5f520:     	cbz	w0, 0x100a5f698 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1348>
100a5f524:     	ldr	x9, [x21, #0x140]
100a5f528:     	ldr	x8, [x9]
100a5f52c:     	add	x8, x8, #0x1
100a5f530:     	str	x9, [sp, #0x50]
100a5f534:     	str	x8, [x9]
100a5f538:     	ldr	x8, [x26]
100a5f53c:     	subs	x8, x8, #0x1
100a5f540:     	str	x8, [x26]
100a5f544:     	b.ne	0x100a5f558 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1208>
100a5f548:     	ldr	x8, [x26, #0x8]
100a5f54c:     	ldr	x8, [x8, #0x30]
100a5f550:     	mov	x0, x26
100a5f554:     	blr	x8
100a5f558:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5f55c:     	ldr	x2, [x8, #0xf30]
100a5f560:     	mov	x0, x21
100a5f564:     	mov	x1, x20
100a5f568:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5f56c:     	str	x0, [sp, #0x48]
100a5f570:     	cbz	x0, 0x100a5f830 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x14e0>
100a5f574:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5f578:     	add	x8, x8, #0x1e8
100a5f57c:     	ldr	x9, [x8]
100a5f580:     	str	x9, [sp, #0x40]
100a5f584:     	ldr	x26, [x8, #0x58]
100a5f588:     	mov	x0, x21
100a5f58c:     	mov	w1, #0x2                ; =2
100a5f590:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a5f594:     	mov	x27, x0
100a5f598:     	ldr	x8, [x26]
100a5f59c:     	add	x8, x8, #0x1
100a5f5a0:     	str	x8, [x26]
100a5f5a4:     	str	x26, [x0, #0x18]
100a5f5a8:     	ldr	x2, [x28, #0x48]
100a5f5ac:     	mov	x0, x21
100a5f5b0:     	ldr	x1, [sp, #0x50]
100a5f5b4:     	bl	0x10241882c <_BUILTIN_FORMAT>
100a5f5b8:     	cbz	x0, 0x100a5f774 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1424>
100a5f5bc:     	str	x0, [x27, #0x20]
100a5f5c0:     	ldr	x0, [x28, #0x48]
100a5f5c4:     	mov	x1, x27
100a5f5c8:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100a5f5cc:     	mov	x28, x0
100a5f5d0:     	ldr	x8, [x27]
100a5f5d4:     	subs	x8, x8, #0x1
100a5f5d8:     	str	x8, [x27]
100a5f5dc:     	b.ne	0x100a5f5f0 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x12a0>
100a5f5e0:     	ldr	x8, [x27, #0x8]
100a5f5e4:     	ldr	x8, [x8, #0x30]
100a5f5e8:     	mov	x0, x27
100a5f5ec:     	blr	x8
100a5f5f0:     	mov	w8, #0x115              ; =277
100a5f5f4:     	str	w8, [x22, #0x28]
100a5f5f8:     	ldp	x8, x26, [sp, #0x40]
100a5f5fc:     	stp	x8, x28, [x29, #-0xa0]
100a5f600:     	sub	x2, x29, #0xa0
100a5f604:     	mov	x0, x21
100a5f608:     	mov	x1, x26
100a5f60c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a5f610:     	mov	x27, x0
100a5f614:     	ldr	x8, [x26]
100a5f618:     	subs	x8, x8, #0x1
100a5f61c:     	str	x8, [x26]
100a5f620:     	b.eq	0x100a5f7fc <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x14ac>
100a5f624:     	ldr	x8, [x28]
100a5f628:     	subs	x8, x8, #0x1
100a5f62c:     	str	x8, [x28]
100a5f630:     	b.eq	0x100a5f81c <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x14cc>
100a5f634:     	cbz	x27, 0x100a5f830 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x14e0>
100a5f638:     	ldr	x9, [sp, #0x50]
100a5f63c:     	ldr	x8, [x9]
100a5f640:     	subs	x8, x8, #0x1
100a5f644:     	str	x8, [x9]
100a5f648:     	b.ne	0x100a5f65c <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x130c>
100a5f64c:     	ldr	x0, [sp, #0x50]
100a5f650:     	ldr	x8, [x0, #0x8]
100a5f654:     	ldr	x8, [x8, #0x30]
100a5f658:     	blr	x8
100a5f65c:     	ldr	x0, [x21, #0x140]
100a5f660:     	ldr	x8, [sp, #0x58]
100a5f664:     	str	x8, [x21, #0x140]
100a5f668:     	cbz	x0, 0x100a5f688 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1338>
100a5f66c:     	ldr	x8, [x0]
100a5f670:     	subs	x8, x8, #0x1
100a5f674:     	str	x8, [x0]
100a5f678:     	b.ne	0x100a5f688 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1338>
100a5f67c:     	ldr	x8, [x0, #0x8]
100a5f680:     	ldr	x8, [x8, #0x30]
100a5f684:     	blr	x8
100a5f688:     	mov	x22, #0x0               ; =0
100a5f68c:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5f690:     	ldr	x26, [x26, #0x380]
100a5f694:     	b	0x100a5e9ac <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x65c>
100a5f698:     	add	x1, sp, #0xa0
100a5f69c:     	mov	x0, x21
100a5f6a0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a5f6a4:     	tbz	w0, #0x0, 0x100a5f904 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x15b4>
100a5f6a8:     	str	wzr, [sp, #0x50]
100a5f6ac:     	ldr	x8, [sp, #0xb0]
100a5f6b0:     	cbz	x8, 0x100a5f6c8 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1378>
100a5f6b4:     	ldr	x9, [x8, #0x18]
100a5f6b8:     	cmp	x9, x22
100a5f6bc:     	b.ne	0x100a5f6c8 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1378>
100a5f6c0:     	ldr	w8, [x8, #0x24]
100a5f6c4:     	str	w8, [x22, #0x28]
100a5f6c8:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5f6cc:     	ldr	x27, [x27, #0x388]
100a5f6d0:     	b	0x100a5f8a0 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1550>
100a5f6d4:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5f6d8:     	ldr	x26, [x26, #0x380]
100a5f6dc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5f6e0:     	add	x8, x8, #0xc8
100a5f6e4:     	ldr	x27, [x8, #0x130]
100a5f6e8:     	mov	w0, #0x2                ; =2
100a5f6ec:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a5f6f0:     	mov	x28, x0
100a5f6f4:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5f6f8:     	ldr	x2, [x2, #0x3a0]
100a5f6fc:     	mov	x1, x27
100a5f700:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a5f704:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5f708:     	add	x8, x8, #0xc8
100a5f70c:     	ldr	x1, [x8, #0x180]
100a5f710:     	mov	x0, x28
100a5f714:     	mov	x2, x26
100a5f718:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a5f71c:     	mov	w8, #0x116              ; =278
100a5f720:     	str	w8, [x22, #0x28]
100a5f724:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5f728:     	add	x8, x8, #0xc8
100a5f72c:     	ldr	x2, [x8]
100a5f730:     	mov	x0, x21
100a5f734:     	mov	x1, x20
100a5f738:     	mov	x3, x28
100a5f73c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a5f740:     	mov	x27, x0
100a5f744:     	ldr	x8, [x28]
100a5f748:     	subs	x8, x8, #0x1
100a5f74c:     	str	x8, [x28]
100a5f750:     	b.ne	0x100a5f764 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1414>
100a5f754:     	mov	x0, x28
100a5f758:     	ldr	x8, [x28, #0x8]
100a5f75c:     	ldr	x8, [x8, #0x30]
100a5f760:     	blr	x8
100a5f764:     	cbz	x27, 0x100a5f7d4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1484>
100a5f768:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5f76c:     	ldr	x22, [x22, #0x388]
100a5f770:     	b	0x100a5e9ac <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x65c>
100a5f774:     	ldr	q0, [x21, #0x60]
100a5f778:     	str	q0, [sp, #0xa0]
100a5f77c:     	ldr	x8, [x21, #0x70]
100a5f780:     	str	x8, [sp, #0xb0]
100a5f784:     	stp	xzr, xzr, [x21, #0x68]
100a5f788:     	str	xzr, [x21, #0x60]
100a5f78c:     	ldr	x9, [sp, #0x48]
100a5f790:     	ldr	x8, [x9]
100a5f794:     	subs	x8, x8, #0x1
100a5f798:     	str	x8, [x9]
100a5f79c:     	b.ne	0x100a5f7b0 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1460>
100a5f7a0:     	ldr	x0, [sp, #0x48]
100a5f7a4:     	ldr	x8, [x0, #0x8]
100a5f7a8:     	ldr	x8, [x8, #0x30]
100a5f7ac:     	blr	x8
100a5f7b0:     	ldr	x8, [x27]
100a5f7b4:     	subs	x8, x8, #0x1
100a5f7b8:     	str	x8, [x27]
100a5f7bc:     	b.ne	0x100a5f848 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x14f8>
100a5f7c0:     	ldr	x8, [x27, #0x8]
100a5f7c4:     	ldr	x8, [x8, #0x30]
100a5f7c8:     	mov	x0, x27
100a5f7cc:     	blr	x8
100a5f7d0:     	b	0x100a5f848 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x14f8>
100a5f7d4:     	ldr	q0, [x21, #0x60]
100a5f7d8:     	str	q0, [sp, #0xa0]
100a5f7dc:     	ldr	x8, [x21, #0x70]
100a5f7e0:     	str	x8, [sp, #0xb0]
100a5f7e4:     	stp	xzr, xzr, [x21, #0x68]
100a5f7e8:     	str	xzr, [x21, #0x60]
100a5f7ec:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5f7f0:     	ldr	x27, [x27, #0x388]
100a5f7f4:     	mov	w1, #0x116              ; =278
100a5f7f8:     	b	0x100a5e5b4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x264>
100a5f7fc:     	ldr	x0, [sp, #0x48]
100a5f800:     	ldr	x8, [x0, #0x8]
100a5f804:     	ldr	x8, [x8, #0x30]
100a5f808:     	blr	x8
100a5f80c:     	ldr	x8, [x28]
100a5f810:     	subs	x8, x8, #0x1
100a5f814:     	str	x8, [x28]
100a5f818:     	b.ne	0x100a5f634 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x12e4>
100a5f81c:     	ldr	x8, [x28, #0x8]
100a5f820:     	ldr	x8, [x8, #0x30]
100a5f824:     	mov	x0, x28
100a5f828:     	blr	x8
100a5f82c:     	cbnz	x27, 0x100a5f638 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x12e8>
100a5f830:     	ldr	q0, [x21, #0x60]
100a5f834:     	str	q0, [sp, #0xa0]
100a5f838:     	ldr	x8, [x21, #0x70]
100a5f83c:     	str	x8, [sp, #0xb0]
100a5f840:     	stp	xzr, xzr, [x21, #0x68]
100a5f844:     	str	xzr, [x21, #0x60]
100a5f848:     	ldr	q0, [sp, #0xa0]
100a5f84c:     	stur	q0, [x29, #-0xa0]
100a5f850:     	ldr	x8, [sp, #0xb0]
100a5f854:     	stur	x8, [x29, #-0x90]
100a5f858:     	stp	xzr, xzr, [sp, #0xa8]
100a5f85c:     	str	xzr, [sp, #0xa0]
100a5f860:     	ldr	x9, [sp, #0x50]
100a5f864:     	ldr	x8, [x9]
100a5f868:     	subs	x8, x8, #0x1
100a5f86c:     	str	x8, [x9]
100a5f870:     	b.ne	0x100a5f884 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1534>
100a5f874:     	ldr	x0, [sp, #0x50]
100a5f878:     	ldr	x8, [x0, #0x8]
100a5f87c:     	ldr	x8, [x8, #0x30]
100a5f880:     	blr	x8
100a5f884:     	mov	x27, #0x0               ; =0
100a5f888:     	ldur	q0, [x29, #-0xa0]
100a5f88c:     	str	q0, [sp, #0xa0]
100a5f890:     	ldur	x8, [x29, #-0x90]
100a5f894:     	str	x8, [sp, #0xb0]
100a5f898:     	mov	w8, #0x115              ; =277
100a5f89c:     	str	w8, [sp, #0x50]
100a5f8a0:     	ldr	q0, [sp, #0xa0]
100a5f8a4:     	str	q0, [sp, #0x80]
100a5f8a8:     	ldr	x8, [sp, #0xb0]
100a5f8ac:     	str	x8, [sp, #0x90]
100a5f8b0:     	stp	xzr, xzr, [sp, #0xa8]
100a5f8b4:     	str	xzr, [sp, #0xa0]
100a5f8b8:     	ldr	x0, [x21, #0x140]
100a5f8bc:     	ldr	x8, [sp, #0x58]
100a5f8c0:     	str	x8, [x21, #0x140]
100a5f8c4:     	cbz	x0, 0x100a5f8e4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1594>
100a5f8c8:     	ldr	x8, [x0]
100a5f8cc:     	subs	x8, x8, #0x1
100a5f8d0:     	str	x8, [x0]
100a5f8d4:     	b.ne	0x100a5f8e4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1594>
100a5f8d8:     	ldr	x8, [x0, #0x8]
100a5f8dc:     	ldr	x8, [x8, #0x30]
100a5f8e0:     	blr	x8
100a5f8e4:     	ldr	q0, [sp, #0x80]
100a5f8e8:     	str	q0, [sp, #0xa0]
100a5f8ec:     	ldr	x8, [sp, #0x90]
100a5f8f0:     	str	x8, [sp, #0xb0]
100a5f8f4:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5f8f8:     	ldr	x26, [x26, #0x380]
100a5f8fc:     	ldr	w1, [sp, #0x50]
100a5f900:     	b	0x100a5e5b4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x264>
100a5f904:     	mov	w8, #0x110              ; =272
100a5f908:     	str	w8, [sp, #0x50]
100a5f90c:     	ldr	x8, [sp, #0xb0]
100a5f910:     	cbnz	x8, 0x100a5f6b4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1364>
100a5f914:     	b	0x100a5f6c8 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package+0x1378>

0000000100a5f918 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview>:
100a5f918:     	sub	sp, sp, #0x1d0
100a5f91c:     	stp	x28, x27, [sp, #0x170]
100a5f920:     	stp	x26, x25, [sp, #0x180]
100a5f924:     	stp	x24, x23, [sp, #0x190]
100a5f928:     	stp	x22, x21, [sp, #0x1a0]
100a5f92c:     	stp	x20, x19, [sp, #0x1b0]
100a5f930:     	stp	x29, x30, [sp, #0x1c0]
100a5f934:     	add	x29, sp, #0x1c0
100a5f938:     	mov	x21, x0
100a5f93c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a5f940:     	ldr	x8, [x8, #0x10]
100a5f944:     	ldr	x8, [x8]
100a5f948:     	stur	x8, [x29, #-0x60]
100a5f94c:     	ldp	x23, x19, [x2]
100a5f950:     	stp	xzr, xzr, [x29, #-0xa0]
100a5f954:     	stur	xzr, [x29, #-0x90]
100a5f958:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5f95c:     	ldr	x27, [x8, #0xe38]
100a5f960:     	cbz	x27, 0x100a5f9a0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x88>
100a5f964:     	ldr	x8, [x27]
100a5f968:     	cmp	x8, #0x2
100a5f96c:     	b.lt	0x100a5f97c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x64>
100a5f970:     	sub	x8, x8, #0x1
100a5f974:     	str	x8, [x27]
100a5f978:     	b	0x100a5f9a0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x88>
100a5f97c:     	ldr	x9, [x27, #0x10]
100a5f980:     	cbz	x9, 0x100a5f9c8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xb0>
100a5f984:     	subs	x8, x8, #0x1
100a5f988:     	str	x8, [x27]
100a5f98c:     	b.ne	0x100a5f9a0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x88>
100a5f990:     	ldr	x8, [x27, #0x8]
100a5f994:     	ldr	x8, [x8, #0x30]
100a5f998:     	mov	x0, x27
100a5f99c:     	blr	x8
100a5f9a0:     	adrp	x20, 0x10260f000 <__MergedGlobals.122+0x600>
100a5f9a4:     	add	x20, x20, #0xd20
100a5f9a8:     	ldr	x1, [x20]
100a5f9ac:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a5f9b0:     	ldr	x2, [x8, #0xc10]
100a5f9b4:     	mov	x0, x21
100a5f9b8:     	mov	w3, #0x68               ; =104
100a5f9bc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a5f9c0:     	mov	x27, x0
100a5f9c4:     	str	x0, [x20, #0x118]
100a5f9c8:     	ldr	x9, [x21, #0x38]
100a5f9cc:     	add	x10, x27, #0x58
100a5f9d0:     	ldr	x8, [x9, #0x8]
100a5f9d4:     	str	x8, [x27, #0x88]
100a5f9d8:     	str	x10, [x9, #0x8]
100a5f9dc:     	cbz	x8, 0x100a5fa28 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x110>
100a5f9e0:     	ldrb	w9, [x8, #0x45]
100a5f9e4:     	cmp	w9, #0x1
100a5f9e8:     	b.eq	0x100a5fa08 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xf0>
100a5f9ec:     	ldr	x9, [x8, #0x38]
100a5f9f0:     	ldr	x10, [x8, #0x20]
100a5f9f4:     	ldrsw	x11, [x10, #0xa8]
100a5f9f8:     	add	x10, x10, x11, lsl #1
100a5f9fc:     	add	x10, x10, #0xb8
100a5fa00:     	cmp	x9, x10
100a5fa04:     	b.lo	0x100a5fa28 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x110>
100a5fa08:     	ldr	x9, [x27, #0x80]
100a5fa0c:     	cbz	x9, 0x100a5fa28 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x110>
100a5fa10:     	ldr	x8, [x8, #0x28]
100a5fa14:     	str	x8, [x9, #0x10]
100a5fa18:     	cbz	x8, 0x100a5fa28 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x110>
100a5fa1c:     	ldr	x9, [x8]
100a5fa20:     	add	x9, x9, #0x1
100a5fa24:     	str	x9, [x8]
100a5fa28:     	str	wzr, [x27, #0x40]
100a5fa2c:     	ldr	x8, [x27]
100a5fa30:     	add	x8, x8, #0x1
100a5fa34:     	str	x8, [x27]
100a5fa38:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a5fa3c:     	ldr	x2, [x8, #0x218]
100a5fa40:     	mov	x0, x21
100a5fa44:     	mov	x1, x23
100a5fa48:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a5fa4c:     	str	x21, [sp, #0xd8]
100a5fa50:     	cbz	x0, 0x100a5fac4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1ac>
100a5fa54:     	mov	x20, x0
100a5fa58:     	mov	x1, x23
100a5fa5c:     	mov	w23, #0x119             ; =281
100a5fa60:     	str	w23, [x27, #0x28]
100a5fa64:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a5fa68:     	ldr	x2, [x8, #0xe50]
100a5fa6c:     	mov	x0, x21
100a5fa70:     	mov	x22, x1
100a5fa74:     	mov	x3, x19
100a5fa78:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a5fa7c:     	cbz	x0, 0x100a5fae0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1c8>
100a5fa80:     	mov	x24, x0
100a5fa84:     	str	w23, [x27, #0x28]
100a5fa88:     	mov	x0, x21
100a5fa8c:     	mov	x1, x20
100a5fa90:     	mov	x2, x24
100a5fa94:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a5fa98:     	mov	x23, x0
100a5fa9c:     	ldr	x8, [x20]
100a5faa0:     	subs	x8, x8, #0x1
100a5faa4:     	str	x8, [x20]
100a5faa8:     	b.eq	0x100a5fb20 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x208>
100a5faac:     	ldr	x8, [x24]
100a5fab0:     	subs	x8, x8, #0x1
100a5fab4:     	str	x8, [x24]
100a5fab8:     	b.eq	0x100a5fb40 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x228>
100a5fabc:     	cbz	x23, 0x100a5fb54 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x23c>
100a5fac0:     	b	0x100a6008c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x774>
100a5fac4:     	ldr	q0, [x21, #0x60]
100a5fac8:     	stur	q0, [x29, #-0xa0]
100a5facc:     	ldr	x8, [x21, #0x70]
100a5fad0:     	stur	x8, [x29, #-0x90]
100a5fad4:     	stp	xzr, xzr, [x21, #0x68]
100a5fad8:     	str	xzr, [x21, #0x60]
100a5fadc:     	b	0x100a5fb70 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x258>
100a5fae0:     	ldr	q0, [x21, #0x60]
100a5fae4:     	stur	q0, [x29, #-0xa0]
100a5fae8:     	ldr	x8, [x21, #0x70]
100a5faec:     	stur	x8, [x29, #-0x90]
100a5faf0:     	stp	xzr, xzr, [x21, #0x68]
100a5faf4:     	str	xzr, [x21, #0x60]
100a5faf8:     	ldr	x8, [x20]
100a5fafc:     	subs	x8, x8, #0x1
100a5fb00:     	str	x8, [x20]
100a5fb04:     	mov	x23, x22
100a5fb08:     	b.ne	0x100a5fb70 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x258>
100a5fb0c:     	ldr	x8, [x20, #0x8]
100a5fb10:     	ldr	x8, [x8, #0x30]
100a5fb14:     	mov	x0, x20
100a5fb18:     	blr	x8
100a5fb1c:     	b	0x100a5fb70 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x258>
100a5fb20:     	ldr	x8, [x20, #0x8]
100a5fb24:     	ldr	x8, [x8, #0x30]
100a5fb28:     	mov	x0, x20
100a5fb2c:     	blr	x8
100a5fb30:     	ldr	x8, [x24]
100a5fb34:     	subs	x8, x8, #0x1
100a5fb38:     	str	x8, [x24]
100a5fb3c:     	b.ne	0x100a5fabc <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1a4>
100a5fb40:     	ldr	x8, [x24, #0x8]
100a5fb44:     	ldr	x8, [x8, #0x30]
100a5fb48:     	mov	x0, x24
100a5fb4c:     	blr	x8
100a5fb50:     	cbnz	x23, 0x100a6008c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x774>
100a5fb54:     	ldr	q0, [x21, #0x60]
100a5fb58:     	stur	q0, [x29, #-0xa0]
100a5fb5c:     	ldr	x8, [x21, #0x70]
100a5fb60:     	stur	x8, [x29, #-0x90]
100a5fb64:     	stp	xzr, xzr, [x21, #0x68]
100a5fb68:     	str	xzr, [x21, #0x60]
100a5fb6c:     	mov	x23, x22
100a5fb70:     	ldur	q0, [x29, #-0xa0]
100a5fb74:     	stur	q0, [x29, #-0xc0]
100a5fb78:     	ldur	x8, [x29, #-0x90]
100a5fb7c:     	stur	x8, [x29, #-0xb0]
100a5fb80:     	mov	x15, #0x0               ; =0
100a5fb84:     	mov	x14, #0x0               ; =0
100a5fb88:     	mov	x11, #0x0               ; =0
100a5fb8c:     	mov	x22, #0x0               ; =0
100a5fb90:     	mov	x16, #0x0               ; =0
100a5fb94:     	mov	x24, #0x0               ; =0
100a5fb98:     	mov	x10, #0x0               ; =0
100a5fb9c:     	mov	x12, #0x0               ; =0
100a5fba0:     	mov	x9, #0x0                ; =0
100a5fba4:     	str	xzr, [sp, #0xb0]
100a5fba8:     	str	xzr, [sp, #0xa0]
100a5fbac:     	ldur	q0, [x29, #-0xc0]
100a5fbb0:     	stur	q0, [x29, #-0xa0]
100a5fbb4:     	ldur	x8, [x29, #-0xb0]
100a5fbb8:     	stur	x8, [x29, #-0x90]
100a5fbbc:     	mov	w8, #0x1                ; =1
100a5fbc0:     	str	w8, [sp, #0x9c]
100a5fbc4:     	mov	w1, #0x119              ; =281
100a5fbc8:     	stp	x16, x19, [sp, #0xc8]
100a5fbcc:     	ldur	x28, [x29, #-0x90]
100a5fbd0:     	stp	x15, x14, [sp, #0xb8]
100a5fbd4:     	cbz	x28, 0x100a5fc24 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x30c>
100a5fbd8:     	ldr	x8, [x28, #0x18]
100a5fbdc:     	cmp	x8, x27
100a5fbe0:     	b.eq	0x100a5fc90 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x378>
100a5fbe4:     	mov	x21, x12
100a5fbe8:     	mov	x19, x11
100a5fbec:     	mov	x25, x24
100a5fbf0:     	mov	x24, x10
100a5fbf4:     	mov	x20, x9
100a5fbf8:     	mov	x26, x27
100a5fbfc:     	mov	x0, x27
100a5fc00:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5fc04:     	mov	x27, x0
100a5fc08:     	str	x28, [x0, #0x10]
100a5fc0c:     	ldr	x8, [x28]
100a5fc10:     	add	x8, x8, #0x1
100a5fc14:     	str	x8, [x28]
100a5fc18:     	ldur	x0, [x29, #-0x90]
100a5fc1c:     	cbnz	x0, 0x100a5fc50 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x338>
100a5fc20:     	b	0x100a5fc6c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x354>
100a5fc24:     	mov	x21, x12
100a5fc28:     	mov	x19, x11
100a5fc2c:     	mov	x25, x24
100a5fc30:     	mov	x24, x10
100a5fc34:     	mov	x20, x9
100a5fc38:     	mov	x26, x27
100a5fc3c:     	mov	x0, x27
100a5fc40:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a5fc44:     	mov	x27, x0
100a5fc48:     	ldur	x0, [x29, #-0x90]
100a5fc4c:     	cbz	x0, 0x100a5fc6c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x354>
100a5fc50:     	ldr	x8, [x0]
100a5fc54:     	subs	x8, x8, #0x1
100a5fc58:     	str	x8, [x0]
100a5fc5c:     	b.ne	0x100a5fc6c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x354>
100a5fc60:     	ldr	x8, [x0, #0x8]
100a5fc64:     	ldr	x8, [x8, #0x30]
100a5fc68:     	blr	x8
100a5fc6c:     	stur	x27, [x29, #-0x90]
100a5fc70:     	mov	x9, x20
100a5fc74:     	mov	x10, x24
100a5fc78:     	mov	x24, x25
100a5fc7c:     	mov	x11, x19
100a5fc80:     	mov	x12, x21
100a5fc84:     	mov	x27, x26
100a5fc88:     	ldp	x14, x16, [sp, #0xc0]
100a5fc8c:     	ldr	x15, [sp, #0xb8]
100a5fc90:     	stp	x14, x15, [sp, #0x58]
100a5fc94:     	mov	x19, x11
100a5fc98:     	stp	x22, x11, [sp, #0x48]
100a5fc9c:     	str	x22, [sp, #0xa8]
100a5fca0:     	stp	x24, x16, [sp, #0x38]
100a5fca4:     	mov	x25, x24
100a5fca8:     	mov	x24, x10
100a5fcac:     	stp	x12, x10, [sp, #0x28]
100a5fcb0:     	mov	x21, x12
100a5fcb4:     	mov	x20, x9
100a5fcb8:     	ldr	x8, [sp, #0xb0]
100a5fcbc:     	stp	x8, x9, [sp, #0x18]
100a5fcc0:     	ldr	x28, [sp, #0xa0]
100a5fcc4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a5fcc8:     	add	x1, x1, #0xef2
100a5fccc:     	ldr	x8, [sp, #0xd0]
100a5fcd0:     	stp	x8, x28, [sp, #0x8]
100a5fcd4:     	mov	x26, x23
100a5fcd8:     	str	x23, [sp]
100a5fcdc:     	mov	x0, x27
100a5fce0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a5fce4:     	adrp	x23, 0x10260f000 <__MergedGlobals.122+0x600>
100a5fce8:     	ldr	x0, [x23, #0xe38]
100a5fcec:     	cmp	x27, x0
100a5fcf0:     	b.ne	0x100a5fd14 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x3fc>
100a5fcf4:     	ldr	x8, [x0]
100a5fcf8:     	subs	x8, x8, #0x1
100a5fcfc:     	str	x8, [x0]
100a5fd00:     	b.ne	0x100a5fd10 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x3f8>
100a5fd04:     	ldr	x8, [x0, #0x8]
100a5fd08:     	ldr	x8, [x8, #0x30]
100a5fd0c:     	blr	x8
100a5fd10:     	str	xzr, [x23, #0xe38]
100a5fd14:     	ldr	x8, [sp, #0xd8]
100a5fd18:     	ldr	x8, [x8, #0x38]
100a5fd1c:     	ldr	x9, [x8, #0x8]
100a5fd20:     	ldp	x22, x9, [x9, #0x28]
100a5fd24:     	str	x9, [x8, #0x8]
100a5fd28:     	mov	w8, #-0x1               ; =-1
100a5fd2c:     	str	w8, [x22, #0x40]
100a5fd30:     	ldr	x0, [x22, #0x10]
100a5fd34:     	cbz	x0, 0x100a5fd4c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x434>
100a5fd38:     	str	xzr, [x22, #0x10]
100a5fd3c:     	ldr	x8, [x0]
100a5fd40:     	subs	x8, x8, #0x1
100a5fd44:     	str	x8, [x0]
100a5fd48:     	b.eq	0x100a5fdd4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x4bc>
100a5fd4c:     	ldr	x8, [x22]
100a5fd50:     	subs	x8, x8, #0x1
100a5fd54:     	str	x8, [x22]
100a5fd58:     	mov	x23, x20
100a5fd5c:     	b.ne	0x100a5fd70 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x458>
100a5fd60:     	ldr	x8, [x22, #0x8]
100a5fd64:     	ldr	x8, [x8, #0x30]
100a5fd68:     	mov	x0, x22
100a5fd6c:     	blr	x8
100a5fd70:     	str	xzr, [x22, #0x88]
100a5fd74:     	ldur	q0, [x29, #-0xa0]
100a5fd78:     	str	q0, [sp, #0xe0]
100a5fd7c:     	ldur	x8, [x29, #-0x90]
100a5fd80:     	str	x8, [sp, #0xf0]
100a5fd84:     	stp	xzr, xzr, [x29, #-0xa0]
100a5fd88:     	stur	xzr, [x29, #-0x90]
100a5fd8c:     	mov	x20, x24
100a5fd90:     	cbz	x28, 0x100a5fda4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x48c>
100a5fd94:     	ldr	x8, [x28]
100a5fd98:     	subs	x8, x8, #0x1
100a5fd9c:     	str	x8, [x28]
100a5fda0:     	b.eq	0x100a5fdf8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x4e0>
100a5fda4:     	ldr	w8, [sp, #0x9c]
100a5fda8:     	tbnz	w8, #0x0, 0x100a5fe10 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x4f8>
100a5fdac:     	ldr	x9, [sp, #0xb0]
100a5fdb0:     	ldr	x8, [x9]
100a5fdb4:     	subs	x8, x8, #0x1
100a5fdb8:     	str	x8, [x9]
100a5fdbc:     	b.ne	0x100a5fe10 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x4f8>
100a5fdc0:     	ldr	x0, [sp, #0xb0]
100a5fdc4:     	ldr	x8, [x0, #0x8]
100a5fdc8:     	ldr	x8, [x8, #0x30]
100a5fdcc:     	blr	x8
100a5fdd0:     	b	0x100a5fe10 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x4f8>
100a5fdd4:     	ldr	x8, [x0, #0x8]
100a5fdd8:     	ldr	x8, [x8, #0x30]
100a5fddc:     	blr	x8
100a5fde0:     	ldr	x8, [x22]
100a5fde4:     	subs	x8, x8, #0x1
100a5fde8:     	str	x8, [x22]
100a5fdec:     	mov	x23, x20
100a5fdf0:     	b.ne	0x100a5fd70 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x458>
100a5fdf4:     	b	0x100a5fd60 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x448>
100a5fdf8:     	ldr	x8, [x28, #0x8]
100a5fdfc:     	ldr	x8, [x8, #0x30]
100a5fe00:     	mov	x0, x28
100a5fe04:     	blr	x8
100a5fe08:     	ldr	w8, [sp, #0x9c]
100a5fe0c:     	tbz	w8, #0x0, 0x100a5fdac <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x494>
100a5fe10:     	mov	x24, x19
100a5fe14:     	cbz	x23, 0x100a5fe38 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x520>
100a5fe18:     	ldr	x8, [x23]
100a5fe1c:     	subs	x8, x8, #0x1
100a5fe20:     	str	x8, [x23]
100a5fe24:     	b.ne	0x100a5fe38 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x520>
100a5fe28:     	ldr	x8, [x23, #0x8]
100a5fe2c:     	ldr	x8, [x8, #0x30]
100a5fe30:     	mov	x0, x23
100a5fe34:     	blr	x8
100a5fe38:     	ldr	x19, [sp, #0xd0]
100a5fe3c:     	cbz	x21, 0x100a5fe60 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x548>
100a5fe40:     	ldr	x8, [x21]
100a5fe44:     	subs	x8, x8, #0x1
100a5fe48:     	str	x8, [x21]
100a5fe4c:     	b.ne	0x100a5fe60 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x548>
100a5fe50:     	ldr	x8, [x21, #0x8]
100a5fe54:     	ldr	x8, [x8, #0x30]
100a5fe58:     	mov	x0, x21
100a5fe5c:     	blr	x8
100a5fe60:     	ldr	x21, [sp, #0xd8]
100a5fe64:     	cbz	x20, 0x100a5fe88 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x570>
100a5fe68:     	ldr	x8, [x20]
100a5fe6c:     	subs	x8, x8, #0x1
100a5fe70:     	str	x8, [x20]
100a5fe74:     	b.ne	0x100a5fe88 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x570>
100a5fe78:     	ldr	x8, [x20, #0x8]
100a5fe7c:     	ldr	x8, [x8, #0x30]
100a5fe80:     	mov	x0, x20
100a5fe84:     	blr	x8
100a5fe88:     	cbz	x25, 0x100a5feac <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x594>
100a5fe8c:     	ldr	x8, [x25]
100a5fe90:     	subs	x8, x8, #0x1
100a5fe94:     	str	x8, [x25]
100a5fe98:     	b.ne	0x100a5feac <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x594>
100a5fe9c:     	ldr	x8, [x25, #0x8]
100a5fea0:     	ldr	x8, [x8, #0x30]
100a5fea4:     	mov	x0, x25
100a5fea8:     	blr	x8
100a5feac:     	ldr	x20, [sp, #0xa8]
100a5feb0:     	ldr	x0, [sp, #0xc8]
100a5feb4:     	cbz	x0, 0x100a5fed4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x5bc>
100a5feb8:     	ldr	x8, [x0]
100a5febc:     	subs	x8, x8, #0x1
100a5fec0:     	str	x8, [x0]
100a5fec4:     	b.ne	0x100a5fed4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x5bc>
100a5fec8:     	ldr	x8, [x0, #0x8]
100a5fecc:     	ldr	x8, [x8, #0x30]
100a5fed0:     	blr	x8
100a5fed4:     	cbz	x20, 0x100a5fef8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x5e0>
100a5fed8:     	ldr	x8, [x20]
100a5fedc:     	subs	x8, x8, #0x1
100a5fee0:     	str	x8, [x20]
100a5fee4:     	b.ne	0x100a5fef8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x5e0>
100a5fee8:     	ldr	x8, [x20, #0x8]
100a5feec:     	ldr	x8, [x8, #0x30]
100a5fef0:     	mov	x0, x20
100a5fef4:     	blr	x8
100a5fef8:     	cbz	x24, 0x100a5ff1c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x604>
100a5fefc:     	ldr	x8, [x24]
100a5ff00:     	subs	x8, x8, #0x1
100a5ff04:     	str	x8, [x24]
100a5ff08:     	b.ne	0x100a5ff1c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x604>
100a5ff0c:     	ldr	x8, [x24, #0x8]
100a5ff10:     	ldr	x8, [x8, #0x30]
100a5ff14:     	mov	x0, x24
100a5ff18:     	blr	x8
100a5ff1c:     	ldp	x20, x0, [sp, #0xb8]
100a5ff20:     	cbz	x0, 0x100a5ff40 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x628>
100a5ff24:     	ldr	x8, [x0]
100a5ff28:     	subs	x8, x8, #0x1
100a5ff2c:     	str	x8, [x0]
100a5ff30:     	b.ne	0x100a5ff40 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x628>
100a5ff34:     	ldr	x8, [x0, #0x8]
100a5ff38:     	ldr	x8, [x8, #0x30]
100a5ff3c:     	blr	x8
100a5ff40:     	cbz	x20, 0x100a5ff64 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x64c>
100a5ff44:     	ldr	x8, [x20]
100a5ff48:     	subs	x8, x8, #0x1
100a5ff4c:     	str	x8, [x20]
100a5ff50:     	b.ne	0x100a5ff64 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x64c>
100a5ff54:     	ldr	x8, [x20, #0x8]
100a5ff58:     	ldr	x8, [x8, #0x30]
100a5ff5c:     	mov	x0, x20
100a5ff60:     	blr	x8
100a5ff64:     	ldr	q0, [sp, #0xe0]
100a5ff68:     	stur	q0, [x29, #-0xa0]
100a5ff6c:     	ldr	x8, [sp, #0xf0]
100a5ff70:     	stur	x8, [x29, #-0x90]
100a5ff74:     	ldr	x8, [x26]
100a5ff78:     	subs	x8, x8, #0x1
100a5ff7c:     	str	x8, [x26]
100a5ff80:     	b.eq	0x100a60058 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x740>
100a5ff84:     	ldr	x8, [x19]
100a5ff88:     	subs	x8, x8, #0x1
100a5ff8c:     	str	x8, [x19]
100a5ff90:     	b.eq	0x100a60078 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x760>
100a5ff94:     	ldur	x8, [x29, #-0x90]
100a5ff98:     	ldp	x0, x20, [x21, #0x60]
100a5ff9c:     	ldr	x19, [x21, #0x70]
100a5ffa0:     	ldur	q0, [x29, #-0xa0]
100a5ffa4:     	str	q0, [x21, #0x60]
100a5ffa8:     	str	x8, [x21, #0x70]
100a5ffac:     	cbz	x0, 0x100a5ffcc <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x6b4>
100a5ffb0:     	ldr	x8, [x0]
100a5ffb4:     	subs	x8, x8, #0x1
100a5ffb8:     	str	x8, [x0]
100a5ffbc:     	b.ne	0x100a5ffcc <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x6b4>
100a5ffc0:     	ldr	x8, [x0, #0x8]
100a5ffc4:     	ldr	x8, [x8, #0x30]
100a5ffc8:     	blr	x8
100a5ffcc:     	cbz	x20, 0x100a5fff0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x6d8>
100a5ffd0:     	ldr	x8, [x20]
100a5ffd4:     	subs	x8, x8, #0x1
100a5ffd8:     	str	x8, [x20]
100a5ffdc:     	b.ne	0x100a5fff0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x6d8>
100a5ffe0:     	ldr	x8, [x20, #0x8]
100a5ffe4:     	ldr	x8, [x8, #0x30]
100a5ffe8:     	mov	x0, x20
100a5ffec:     	blr	x8
100a5fff0:     	mov	x0, #0x0                ; =0
100a5fff4:     	cbz	x19, 0x100a60020 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x708>
100a5fff8:     	ldr	x8, [x19]
100a5fffc:     	subs	x8, x8, #0x1
100a60000:     	str	x8, [x19]
100a60004:     	b.ne	0x100a60020 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x708>
100a60008:     	ldr	x8, [x19, #0x8]
100a6000c:     	ldr	x8, [x8, #0x30]
100a60010:     	mov	x20, x0
100a60014:     	mov	x0, x19
100a60018:     	blr	x8
100a6001c:     	mov	x0, x20
100a60020:     	ldur	x8, [x29, #-0x60]
100a60024:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a60028:     	ldr	x9, [x9, #0x10]
100a6002c:     	ldr	x9, [x9]
100a60030:     	cmp	x9, x8
100a60034:     	b.ne	0x100a60d5c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1444>
100a60038:     	ldp	x29, x30, [sp, #0x1c0]
100a6003c:     	ldp	x20, x19, [sp, #0x1b0]
100a60040:     	ldp	x22, x21, [sp, #0x1a0]
100a60044:     	ldp	x24, x23, [sp, #0x190]
100a60048:     	ldp	x26, x25, [sp, #0x180]
100a6004c:     	ldp	x28, x27, [sp, #0x170]
100a60050:     	add	sp, sp, #0x1d0
100a60054:     	ret
100a60058:     	ldr	x8, [x26, #0x8]
100a6005c:     	ldr	x8, [x8, #0x30]
100a60060:     	mov	x0, x26
100a60064:     	blr	x8
100a60068:     	ldr	x8, [x19]
100a6006c:     	subs	x8, x8, #0x1
100a60070:     	str	x8, [x19]
100a60074:     	b.ne	0x100a5ff94 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x67c>
100a60078:     	ldr	x8, [x19, #0x8]
100a6007c:     	ldr	x8, [x8, #0x30]
100a60080:     	mov	x0, x19
100a60084:     	blr	x8
100a60088:     	b	0x100a5ff94 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x67c>
100a6008c:     	mov	x0, x23
100a60090:     	bl	0x1024b0e04 <_MAKE_UNPACK_ITERATOR>
100a60094:     	mov	x20, x0
100a60098:     	ldr	x8, [x23]
100a6009c:     	subs	x8, x8, #0x1
100a600a0:     	str	x8, [x23]
100a600a4:     	b.ne	0x100a600b8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x7a0>
100a600a8:     	ldr	x8, [x23, #0x8]
100a600ac:     	ldr	x8, [x8, #0x30]
100a600b0:     	mov	x0, x23
100a600b4:     	blr	x8
100a600b8:     	cbz	x20, 0x100a5fb54 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x23c>
100a600bc:     	ldr	x8, [x20, #0x8]
100a600c0:     	ldr	x8, [x8, #0xe0]
100a600c4:     	mov	x0, x20
100a600c8:     	blr	x8
100a600cc:     	mov	x23, x0
100a600d0:     	cbz	x0, 0x100a60a7c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1164>
100a600d4:     	ldr	x8, [x20, #0x8]
100a600d8:     	ldr	x8, [x8, #0xe0]
100a600dc:     	mov	x0, x20
100a600e0:     	blr	x8
100a600e4:     	cbz	x0, 0x100a60a90 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1178>
100a600e8:     	mov	x26, x0
100a600ec:     	sub	x1, x29, #0xa0
100a600f0:     	mov	x0, x21
100a600f4:     	mov	x2, x20
100a600f8:     	mov	w3, #0x2                ; =2
100a600fc:     	bl	0x100a54108 <_UNPACK_ITERATOR_CHECK>
100a60100:     	tbz	w0, #0x0, 0x100a60aa4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x118c>
100a60104:     	ldr	x8, [x20]
100a60108:     	subs	x8, x8, #0x1
100a6010c:     	str	x8, [x20]
100a60110:     	b.eq	0x100a6019c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x884>
100a60114:     	ldr	x8, [x23]
100a60118:     	cbz	x8, 0x100a601b4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x89c>
100a6011c:     	ldr	x8, [x26]
100a60120:     	cbz	x8, 0x100a601cc <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x8b4>
100a60124:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a60128:     	ldr	x8, [x8, #0x388]
100a6012c:     	cmp	x26, x8
100a60130:     	b.eq	0x100a601ec <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x8d4>
100a60134:     	stp	xzr, xzr, [sp, #0xb8]
100a60138:     	mov	x27, #0x0               ; =0
100a6013c:     	str	xzr, [sp, #0xa8]
100a60140:     	str	xzr, [sp, #0xc8]
100a60144:     	mov	x24, #0x0               ; =0
100a60148:     	mov	x20, #0x0               ; =0
100a6014c:     	mov	x25, #0x0               ; =0
100a60150:     	str	xzr, [sp, #0x90]
100a60154:     	ldr	x8, [x26]
100a60158:     	add	x8, x8, #0x1
100a6015c:     	str	x8, [x26]
100a60160:     	mov	x28, x26
100a60164:     	ldr	x0, [x21, #0x38]
100a60168:     	bl	0x100a4fbec <_popFrameStack>
100a6016c:     	ldr	x8, [x23]
100a60170:     	subs	x8, x8, #0x1
100a60174:     	str	x8, [x23]
100a60178:     	b.eq	0x100a602d8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x9c0>
100a6017c:     	ldr	x8, [x28]
100a60180:     	subs	x8, x8, #0x1
100a60184:     	str	x8, [x28]
100a60188:     	mov	x0, x26
100a6018c:     	b.eq	0x100a602fc <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x9e4>
100a60190:     	ldr	x28, [sp, #0x90]
100a60194:     	cbnz	x28, 0x100a60318 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xa00>
100a60198:     	b	0x100a6033c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xa24>
100a6019c:     	ldr	x8, [x20, #0x8]
100a601a0:     	ldr	x8, [x8, #0x30]
100a601a4:     	mov	x0, x20
100a601a8:     	blr	x8
100a601ac:     	ldr	x8, [x23]
100a601b0:     	cbnz	x8, 0x100a6011c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x804>
100a601b4:     	ldr	x8, [x23, #0x8]
100a601b8:     	ldr	x8, [x8, #0x30]
100a601bc:     	mov	x0, x23
100a601c0:     	blr	x8
100a601c4:     	ldr	x8, [x26]
100a601c8:     	cbnz	x8, 0x100a60124 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x80c>
100a601cc:     	ldr	x8, [x26, #0x8]
100a601d0:     	ldr	x8, [x8, #0x30]
100a601d4:     	mov	x0, x26
100a601d8:     	blr	x8
100a601dc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a601e0:     	ldr	x8, [x8, #0x388]
100a601e4:     	cmp	x26, x8
100a601e8:     	b.ne	0x100a60134 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x81c>
100a601ec:     	stp	x22, x27, [sp, #0x80]
100a601f0:     	adrp	x24, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a601f4:     	add	x24, x24, #0xf78
100a601f8:     	ldr	x2, [x24, #0x160]
100a601fc:     	mov	x0, x21
100a60200:     	str	x23, [sp, #0xa0]
100a60204:     	mov	x1, x23
100a60208:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6020c:     	cbz	x0, 0x100a607c0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xea8>
100a60210:     	mov	x23, x0
100a60214:     	mov	w8, #0x11e              ; =286
100a60218:     	ldr	x9, [sp, #0x88]
100a6021c:     	str	w8, [x9, #0x28]
100a60220:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a60224:     	ldr	x2, [x8, #0x250]
100a60228:     	mov	x0, x21
100a6022c:     	mov	x1, x23
100a60230:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a60234:     	mov	x20, x0
100a60238:     	ldr	x8, [x23]
100a6023c:     	subs	x8, x8, #0x1
100a60240:     	str	x8, [x23]
100a60244:     	b.ne	0x100a60258 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x940>
100a60248:     	ldr	x8, [x23, #0x8]
100a6024c:     	ldr	x8, [x8, #0x30]
100a60250:     	mov	x0, x23
100a60254:     	blr	x8
100a60258:     	cbz	x20, 0x100a607c0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xea8>
100a6025c:     	mov	x0, x20
100a60260:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a60264:     	cmp	w0, #0x1
100a60268:     	b.eq	0x100a606a8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xd90>
100a6026c:     	cmn	w0, #0x1
100a60270:     	b.ne	0x100a604b0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xb98>
100a60274:     	ldr	q0, [x21, #0x60]
100a60278:     	stur	q0, [x29, #-0xa0]
100a6027c:     	ldr	x8, [x21, #0x70]
100a60280:     	stur	x8, [x29, #-0x90]
100a60284:     	stp	xzr, xzr, [x21, #0x68]
100a60288:     	str	xzr, [x21, #0x60]
100a6028c:     	ldr	x8, [x20]
100a60290:     	subs	x8, x8, #0x1
100a60294:     	str	x8, [x20]
100a60298:     	b.ne	0x100a602ac <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x994>
100a6029c:     	ldr	x8, [x20, #0x8]
100a602a0:     	ldr	x8, [x8, #0x30]
100a602a4:     	mov	x0, x20
100a602a8:     	blr	x8
100a602ac:     	mov	x15, #0x0               ; =0
100a602b0:     	mov	x14, #0x0               ; =0
100a602b4:     	mov	x11, #0x0               ; =0
100a602b8:     	mov	x22, #0x0               ; =0
100a602bc:     	mov	x16, #0x0               ; =0
100a602c0:     	mov	x24, #0x0               ; =0
100a602c4:     	mov	x10, #0x0               ; =0
100a602c8:     	mov	x12, #0x0               ; =0
100a602cc:     	mov	x9, #0x0                ; =0
100a602d0:     	str	wzr, [sp, #0x9c]
100a602d4:     	b	0x100a60800 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xee8>
100a602d8:     	ldr	x8, [x23, #0x8]
100a602dc:     	ldr	x8, [x8, #0x30]
100a602e0:     	mov	x0, x23
100a602e4:     	blr	x8
100a602e8:     	ldr	x8, [x28]
100a602ec:     	subs	x8, x8, #0x1
100a602f0:     	str	x8, [x28]
100a602f4:     	mov	x0, x26
100a602f8:     	b.ne	0x100a60190 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x878>
100a602fc:     	ldr	x8, [x28, #0x8]
100a60300:     	ldr	x8, [x8, #0x30]
100a60304:     	mov	x0, x28
100a60308:     	blr	x8
100a6030c:     	mov	x0, x26
100a60310:     	ldr	x28, [sp, #0x90]
100a60314:     	cbz	x28, 0x100a6033c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xa24>
100a60318:     	ldr	x8, [x28]
100a6031c:     	subs	x8, x8, #0x1
100a60320:     	str	x8, [x28]
100a60324:     	b.ne	0x100a6033c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xa24>
100a60328:     	ldr	x8, [x28, #0x8]
100a6032c:     	ldr	x8, [x8, #0x30]
100a60330:     	mov	x0, x28
100a60334:     	blr	x8
100a60338:     	mov	x0, x26
100a6033c:     	cbz	x25, 0x100a60364 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xa4c>
100a60340:     	ldr	x8, [x25]
100a60344:     	subs	x8, x8, #0x1
100a60348:     	str	x8, [x25]
100a6034c:     	b.ne	0x100a60364 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xa4c>
100a60350:     	ldr	x8, [x25, #0x8]
100a60354:     	ldr	x8, [x8, #0x30]
100a60358:     	mov	x0, x25
100a6035c:     	blr	x8
100a60360:     	mov	x0, x26
100a60364:     	cbz	x20, 0x100a6038c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xa74>
100a60368:     	ldr	x8, [x20]
100a6036c:     	subs	x8, x8, #0x1
100a60370:     	str	x8, [x20]
100a60374:     	b.ne	0x100a6038c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xa74>
100a60378:     	ldr	x8, [x20, #0x8]
100a6037c:     	ldr	x8, [x8, #0x30]
100a60380:     	mov	x0, x20
100a60384:     	blr	x8
100a60388:     	mov	x0, x26
100a6038c:     	cbz	x24, 0x100a603b4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xa9c>
100a60390:     	ldr	x8, [x24]
100a60394:     	subs	x8, x8, #0x1
100a60398:     	str	x8, [x24]
100a6039c:     	b.ne	0x100a603b4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xa9c>
100a603a0:     	ldr	x8, [x24, #0x8]
100a603a4:     	ldr	x8, [x8, #0x30]
100a603a8:     	mov	x0, x24
100a603ac:     	blr	x8
100a603b0:     	mov	x0, x26
100a603b4:     	ldr	x20, [sp, #0xa8]
100a603b8:     	ldr	x9, [sp, #0xc8]
100a603bc:     	cbz	x9, 0x100a603e4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xacc>
100a603c0:     	ldr	x8, [x9]
100a603c4:     	subs	x8, x8, #0x1
100a603c8:     	str	x8, [x9]
100a603cc:     	b.ne	0x100a603e4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xacc>
100a603d0:     	ldr	x8, [x9, #0x8]
100a603d4:     	ldr	x8, [x8, #0x30]
100a603d8:     	mov	x0, x9
100a603dc:     	blr	x8
100a603e0:     	mov	x0, x26
100a603e4:     	cbz	x20, 0x100a6040c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xaf4>
100a603e8:     	ldr	x8, [x20]
100a603ec:     	subs	x8, x8, #0x1
100a603f0:     	str	x8, [x20]
100a603f4:     	b.ne	0x100a6040c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xaf4>
100a603f8:     	ldr	x8, [x20, #0x8]
100a603fc:     	ldr	x8, [x8, #0x30]
100a60400:     	mov	x0, x20
100a60404:     	blr	x8
100a60408:     	mov	x0, x26
100a6040c:     	cbz	x27, 0x100a60434 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xb1c>
100a60410:     	ldr	x8, [x27]
100a60414:     	subs	x8, x8, #0x1
100a60418:     	str	x8, [x27]
100a6041c:     	b.ne	0x100a60434 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xb1c>
100a60420:     	ldr	x8, [x27, #0x8]
100a60424:     	ldr	x8, [x8, #0x30]
100a60428:     	mov	x0, x27
100a6042c:     	blr	x8
100a60430:     	mov	x0, x26
100a60434:     	ldp	x20, x9, [sp, #0xb8]
100a60438:     	cbz	x9, 0x100a60460 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xb48>
100a6043c:     	ldr	x8, [x9]
100a60440:     	subs	x8, x8, #0x1
100a60444:     	str	x8, [x9]
100a60448:     	b.ne	0x100a60460 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xb48>
100a6044c:     	ldr	x8, [x9, #0x8]
100a60450:     	ldr	x8, [x8, #0x30]
100a60454:     	mov	x0, x9
100a60458:     	blr	x8
100a6045c:     	mov	x0, x26
100a60460:     	cbz	x20, 0x100a60488 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xb70>
100a60464:     	ldr	x8, [x20]
100a60468:     	subs	x8, x8, #0x1
100a6046c:     	str	x8, [x20]
100a60470:     	b.ne	0x100a60488 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xb70>
100a60474:     	ldr	x8, [x20, #0x8]
100a60478:     	ldr	x8, [x8, #0x30]
100a6047c:     	mov	x0, x20
100a60480:     	blr	x8
100a60484:     	mov	x0, x26
100a60488:     	ldr	x8, [x22]
100a6048c:     	subs	x8, x8, #0x1
100a60490:     	str	x8, [x22]
100a60494:     	b.ne	0x100a5fff8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x6e0>
100a60498:     	ldr	x8, [x22, #0x8]
100a6049c:     	ldr	x8, [x8, #0x30]
100a604a0:     	mov	x0, x22
100a604a4:     	blr	x8
100a604a8:     	mov	x0, x26
100a604ac:     	b	0x100a5fff8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x6e0>
100a604b0:     	ldr	x8, [x20]
100a604b4:     	subs	x8, x8, #0x1
100a604b8:     	str	x8, [x20]
100a604bc:     	b.ne	0x100a604d0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xbb8>
100a604c0:     	ldr	x8, [x20, #0x8]
100a604c4:     	ldr	x8, [x8, #0x30]
100a604c8:     	mov	x0, x20
100a604cc:     	blr	x8
100a604d0:     	ldr	x2, [x24, #0x160]
100a604d4:     	mov	x0, x21
100a604d8:     	ldr	x1, [sp, #0xa0]
100a604dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a604e0:     	cbz	x0, 0x100a607c0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xea8>
100a604e4:     	mov	x23, x0
100a604e8:     	mov	w8, #0x11e              ; =286
100a604ec:     	ldr	x9, [sp, #0x88]
100a604f0:     	str	w8, [x9, #0x28]
100a604f4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a604f8:     	ldr	x2, [x8, #0x258]
100a604fc:     	mov	x0, x21
100a60500:     	mov	x1, x23
100a60504:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a60508:     	mov	x20, x0
100a6050c:     	ldr	x8, [x23]
100a60510:     	subs	x8, x8, #0x1
100a60514:     	str	x8, [x23]
100a60518:     	b.ne	0x100a6052c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xc14>
100a6051c:     	ldr	x8, [x23, #0x8]
100a60520:     	ldr	x8, [x8, #0x30]
100a60524:     	mov	x0, x23
100a60528:     	blr	x8
100a6052c:     	cbz	x20, 0x100a607c0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xea8>
100a60530:     	mov	x0, x20
100a60534:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a60538:     	cmp	w0, #0x1
100a6053c:     	b.eq	0x100a606a8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xd90>
100a60540:     	cmn	w0, #0x1
100a60544:     	b.eq	0x100a60274 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x95c>
100a60548:     	ldr	x8, [x20]
100a6054c:     	subs	x8, x8, #0x1
100a60550:     	str	x8, [x20]
100a60554:     	b.ne	0x100a60568 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xc50>
100a60558:     	ldr	x8, [x20, #0x8]
100a6055c:     	ldr	x8, [x8, #0x30]
100a60560:     	mov	x0, x20
100a60564:     	blr	x8
100a60568:     	ldr	x2, [x24, #0x160]
100a6056c:     	mov	x0, x21
100a60570:     	ldr	x1, [sp, #0xa0]
100a60574:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a60578:     	cbz	x0, 0x100a607c0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xea8>
100a6057c:     	mov	x23, x0
100a60580:     	mov	w8, #0x11e              ; =286
100a60584:     	ldr	x9, [sp, #0x88]
100a60588:     	str	w8, [x9, #0x28]
100a6058c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a60590:     	ldr	x2, [x8, #0x260]
100a60594:     	mov	x0, x21
100a60598:     	mov	x1, x23
100a6059c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a605a0:     	mov	x20, x0
100a605a4:     	ldr	x8, [x23]
100a605a8:     	subs	x8, x8, #0x1
100a605ac:     	str	x8, [x23]
100a605b0:     	b.ne	0x100a605c4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xcac>
100a605b4:     	ldr	x8, [x23, #0x8]
100a605b8:     	ldr	x8, [x8, #0x30]
100a605bc:     	mov	x0, x23
100a605c0:     	blr	x8
100a605c4:     	cbz	x20, 0x100a607c0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xea8>
100a605c8:     	mov	x0, x20
100a605cc:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a605d0:     	cmp	w0, #0x1
100a605d4:     	b.eq	0x100a606a8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xd90>
100a605d8:     	cmn	w0, #0x1
100a605dc:     	b.eq	0x100a60274 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x95c>
100a605e0:     	ldr	x8, [x20]
100a605e4:     	subs	x8, x8, #0x1
100a605e8:     	str	x8, [x20]
100a605ec:     	b.ne	0x100a60600 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xce8>
100a605f0:     	ldr	x8, [x20, #0x8]
100a605f4:     	ldr	x8, [x8, #0x30]
100a605f8:     	mov	x0, x20
100a605fc:     	blr	x8
100a60600:     	ldr	x2, [x24, #0x160]
100a60604:     	mov	x0, x21
100a60608:     	ldr	x1, [sp, #0xa0]
100a6060c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a60610:     	cbz	x0, 0x100a607c0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xea8>
100a60614:     	mov	x23, x0
100a60618:     	mov	w8, #0x11e              ; =286
100a6061c:     	ldr	x9, [sp, #0x88]
100a60620:     	str	w8, [x9, #0x28]
100a60624:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a60628:     	ldr	x2, [x8, #0x268]
100a6062c:     	mov	x0, x21
100a60630:     	mov	x1, x23
100a60634:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a60638:     	mov	x20, x0
100a6063c:     	ldr	x8, [x23]
100a60640:     	subs	x8, x8, #0x1
100a60644:     	str	x8, [x23]
100a60648:     	b.ne	0x100a6065c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xd44>
100a6064c:     	ldr	x8, [x23, #0x8]
100a60650:     	ldr	x8, [x8, #0x30]
100a60654:     	mov	x0, x23
100a60658:     	blr	x8
100a6065c:     	cbz	x20, 0x100a607c0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xea8>
100a60660:     	mov	x0, x20
100a60664:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a60668:     	cmp	w0, #0x1
100a6066c:     	b.eq	0x100a606a8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xd90>
100a60670:     	cmn	w0, #0x1
100a60674:     	b.eq	0x100a60274 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x95c>
100a60678:     	ldr	x8, [x20]
100a6067c:     	subs	x8, x8, #0x1
100a60680:     	str	x8, [x20]
100a60684:     	b.ne	0x100a60698 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xd80>
100a60688:     	ldr	x8, [x20, #0x8]
100a6068c:     	ldr	x8, [x8, #0x30]
100a60690:     	mov	x0, x20
100a60694:     	blr	x8
100a60698:     	ldr	x20, [x24, #0x48]
100a6069c:     	ldr	x8, [x20]
100a606a0:     	add	x8, x8, #0x1
100a606a4:     	str	x8, [x20]
100a606a8:     	mov	x0, x20
100a606ac:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a606b0:     	mov	x23, x0
100a606b4:     	ldr	x8, [x20]
100a606b8:     	subs	x8, x8, #0x1
100a606bc:     	str	x8, [x20]
100a606c0:     	b.ne	0x100a606d4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xdbc>
100a606c4:     	ldr	x8, [x20, #0x8]
100a606c8:     	ldr	x8, [x8, #0x30]
100a606cc:     	mov	x0, x20
100a606d0:     	blr	x8
100a606d4:     	cbz	x23, 0x100a60818 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xf00>
100a606d8:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a606dc:     	ldr	x2, [x8, #0xf40]
100a606e0:     	mov	x0, x21
100a606e4:     	mov	x1, x23
100a606e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a606ec:     	mov	x20, x0
100a606f0:     	ldr	x8, [x23]
100a606f4:     	subs	x8, x8, #0x1
100a606f8:     	str	x8, [x23]
100a606fc:     	b.ne	0x100a60710 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xdf8>
100a60700:     	ldr	x8, [x23, #0x8]
100a60704:     	ldr	x8, [x8, #0x30]
100a60708:     	mov	x0, x23
100a6070c:     	blr	x8
100a60710:     	cbz	x20, 0x100a60818 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xf00>
100a60714:     	mov	w8, #0x11d              ; =285
100a60718:     	ldr	x9, [sp, #0x88]
100a6071c:     	str	w8, [x9, #0x28]
100a60720:     	mov	x0, x21
100a60724:     	mov	x1, x20
100a60728:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a6072c:     	ldr	x8, [x20]
100a60730:     	subs	x8, x8, #0x1
100a60734:     	str	x8, [x20]
100a60738:     	b.ne	0x100a60754 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xe3c>
100a6073c:     	ldr	x8, [x20, #0x8]
100a60740:     	ldr	x8, [x8, #0x30]
100a60744:     	mov	x23, x0
100a60748:     	mov	x0, x20
100a6074c:     	blr	x8
100a60750:     	mov	x0, x23
100a60754:     	cbz	x0, 0x100a60818 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xf00>
100a60758:     	mov	x28, x26
100a6075c:     	str	x0, [sp, #0x90]
100a60760:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a60764:     	cbz	w0, 0x100a6086c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xf54>
100a60768:     	cmn	w0, #0x1
100a6076c:     	b.ne	0x100a608c8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xfb0>
100a60770:     	mov	x15, #0x0               ; =0
100a60774:     	mov	x14, #0x0               ; =0
100a60778:     	mov	x11, #0x0               ; =0
100a6077c:     	mov	x22, #0x0               ; =0
100a60780:     	mov	x16, #0x0               ; =0
100a60784:     	mov	x24, #0x0               ; =0
100a60788:     	mov	x10, #0x0               ; =0
100a6078c:     	mov	x12, #0x0               ; =0
100a60790:     	str	wzr, [sp, #0x9c]
100a60794:     	ldr	q0, [x21, #0x60]
100a60798:     	stur	q0, [x29, #-0xa0]
100a6079c:     	ldr	x8, [x21, #0x70]
100a607a0:     	stur	x8, [x29, #-0x90]
100a607a4:     	stp	xzr, xzr, [x21, #0x68]
100a607a8:     	str	xzr, [x21, #0x60]
100a607ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a607b0:     	ldr	x8, [x8, #0x388]
100a607b4:     	str	x8, [sp, #0xb0]
100a607b8:     	mov	w1, #0x120              ; =288
100a607bc:     	b	0x100a60a18 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1100>
100a607c0:     	mov	x15, #0x0               ; =0
100a607c4:     	mov	x14, #0x0               ; =0
100a607c8:     	mov	x11, #0x0               ; =0
100a607cc:     	mov	x22, #0x0               ; =0
100a607d0:     	mov	x16, #0x0               ; =0
100a607d4:     	mov	x24, #0x0               ; =0
100a607d8:     	mov	x10, #0x0               ; =0
100a607dc:     	mov	x12, #0x0               ; =0
100a607e0:     	mov	x9, #0x0                ; =0
100a607e4:     	str	wzr, [sp, #0x9c]
100a607e8:     	ldr	q0, [x21, #0x60]
100a607ec:     	stur	q0, [x29, #-0xa0]
100a607f0:     	ldr	x8, [x21, #0x70]
100a607f4:     	stur	x8, [x29, #-0x90]
100a607f8:     	stp	xzr, xzr, [x21, #0x68]
100a607fc:     	str	xzr, [x21, #0x60]
100a60800:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a60804:     	ldr	x8, [x8, #0x388]
100a60808:     	str	x8, [sp, #0xb0]
100a6080c:     	mov	w1, #0x11e              ; =286
100a60810:     	ldp	x23, x27, [sp, #0x80]
100a60814:     	b	0x100a5fbc8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x2b0>
100a60818:     	mov	x15, #0x0               ; =0
100a6081c:     	mov	x14, #0x0               ; =0
100a60820:     	mov	x11, #0x0               ; =0
100a60824:     	mov	x22, #0x0               ; =0
100a60828:     	mov	x16, #0x0               ; =0
100a6082c:     	mov	x24, #0x0               ; =0
100a60830:     	mov	x10, #0x0               ; =0
100a60834:     	mov	x12, #0x0               ; =0
100a60838:     	mov	x9, #0x0                ; =0
100a6083c:     	str	wzr, [sp, #0x9c]
100a60840:     	ldr	q0, [x21, #0x60]
100a60844:     	stur	q0, [x29, #-0xa0]
100a60848:     	ldr	x8, [x21, #0x70]
100a6084c:     	stur	x8, [x29, #-0x90]
100a60850:     	stp	xzr, xzr, [x21, #0x68]
100a60854:     	str	xzr, [x21, #0x60]
100a60858:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6085c:     	ldr	x8, [x8, #0x388]
100a60860:     	str	x8, [sp, #0xb0]
100a60864:     	mov	w1, #0x11d              ; =285
100a60868:     	b	0x100a60810 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0xef8>
100a6086c:     	mov	w8, #0x121              ; =289
100a60870:     	ldp	x1, x9, [sp, #0x80]
100a60874:     	str	w8, [x9, #0x28]
100a60878:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a6087c:     	add	x8, x8, #0xf30
100a60880:     	ldr	x2, [x8]
100a60884:     	ldr	x8, [x8, #0x340]
100a60888:     	add	x3, x8, #0x18
100a6088c:     	mov	x0, x21
100a60890:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a60894:     	cbz	x0, 0x100a60974 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x105c>
100a60898:     	mov	x26, x0
100a6089c:     	stp	xzr, xzr, [sp, #0xb8]
100a608a0:     	mov	x27, #0x0               ; =0
100a608a4:     	str	xzr, [sp, #0xa8]
100a608a8:     	str	xzr, [sp, #0xc8]
100a608ac:     	mov	x24, #0x0               ; =0
100a608b0:     	mov	x20, #0x0               ; =0
100a608b4:     	mov	x25, #0x0               ; =0
100a608b8:     	ldr	x22, [sp, #0x80]
100a608bc:     	ldr	x23, [sp, #0xa0]
100a608c0:     	ldr	x21, [sp, #0xd8]
100a608c4:     	b	0x100a60164 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x84c>
100a608c8:     	mov	w8, #0x123              ; =291
100a608cc:     	ldp	x1, x9, [sp, #0x80]
100a608d0:     	str	w8, [x9, #0x28]
100a608d4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a608d8:     	ldr	x2, [x8, #0xe48]
100a608dc:     	mov	x0, x21
100a608e0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a608e4:     	cbz	x0, 0x100a609c8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x10b0>
100a608e8:     	mov	x25, x0
100a608ec:     	mov	w8, #0x124              ; =292
100a608f0:     	ldp	x9, x3, [sp, #0x88]
100a608f4:     	str	w8, [x9, #0x28]
100a608f8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a608fc:     	ldr	x2, [x8, #0x278]
100a60900:     	ldr	x0, [sp, #0xd8]
100a60904:     	mov	x1, x25
100a60908:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a6090c:     	str	x0, [sp, #0x78]
100a60910:     	cbz	x0, 0x100a60a24 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x110c>
100a60914:     	ldr	x0, [sp, #0x78]
100a60918:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a6091c:     	cbz	w0, 0x100a60b44 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x122c>
100a60920:     	cmn	w0, #0x1
100a60924:     	b.ne	0x100a60b98 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1280>
100a60928:     	mov	x15, #0x0               ; =0
100a6092c:     	mov	x14, #0x0               ; =0
100a60930:     	mov	x11, #0x0               ; =0
100a60934:     	mov	x22, #0x0               ; =0
100a60938:     	mov	x16, #0x0               ; =0
100a6093c:     	mov	x24, #0x0               ; =0
100a60940:     	str	wzr, [sp, #0x9c]
100a60944:     	ldr	x21, [sp, #0xd8]
100a60948:     	ldr	q0, [x21, #0x60]
100a6094c:     	stur	q0, [x29, #-0xa0]
100a60950:     	ldr	x8, [x21, #0x70]
100a60954:     	stur	x8, [x29, #-0x90]
100a60958:     	stp	xzr, xzr, [x21, #0x68]
100a6095c:     	str	xzr, [x21, #0x60]
100a60960:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a60964:     	ldr	x8, [x8, #0x388]
100a60968:     	str	x8, [sp, #0xb0]
100a6096c:     	mov	w1, #0x125              ; =293
100a60970:     	b	0x100a60cfc <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x13e4>
100a60974:     	mov	x15, #0x0               ; =0
100a60978:     	mov	x14, #0x0               ; =0
100a6097c:     	mov	x11, #0x0               ; =0
100a60980:     	mov	x22, #0x0               ; =0
100a60984:     	mov	x16, #0x0               ; =0
100a60988:     	mov	x24, #0x0               ; =0
100a6098c:     	mov	x10, #0x0               ; =0
100a60990:     	mov	x12, #0x0               ; =0
100a60994:     	str	wzr, [sp, #0x9c]
100a60998:     	ldr	x21, [sp, #0xd8]
100a6099c:     	ldr	q0, [x21, #0x60]
100a609a0:     	stur	q0, [x29, #-0xa0]
100a609a4:     	ldr	x8, [x21, #0x70]
100a609a8:     	stur	x8, [x29, #-0x90]
100a609ac:     	stp	xzr, xzr, [x21, #0x68]
100a609b0:     	str	xzr, [x21, #0x60]
100a609b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a609b8:     	ldr	x8, [x8, #0x388]
100a609bc:     	str	x8, [sp, #0xb0]
100a609c0:     	mov	w1, #0x121              ; =289
100a609c4:     	b	0x100a60a18 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1100>
100a609c8:     	mov	x15, #0x0               ; =0
100a609cc:     	mov	x14, #0x0               ; =0
100a609d0:     	mov	x11, #0x0               ; =0
100a609d4:     	mov	x22, #0x0               ; =0
100a609d8:     	mov	x16, #0x0               ; =0
100a609dc:     	mov	x24, #0x0               ; =0
100a609e0:     	mov	x10, #0x0               ; =0
100a609e4:     	mov	x12, #0x0               ; =0
100a609e8:     	str	wzr, [sp, #0x9c]
100a609ec:     	ldr	x21, [sp, #0xd8]
100a609f0:     	ldr	q0, [x21, #0x60]
100a609f4:     	stur	q0, [x29, #-0xa0]
100a609f8:     	ldr	x8, [x21, #0x70]
100a609fc:     	stur	x8, [x29, #-0x90]
100a60a00:     	stp	xzr, xzr, [x21, #0x68]
100a60a04:     	str	xzr, [x21, #0x60]
100a60a08:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a60a0c:     	ldr	x8, [x8, #0x388]
100a60a10:     	str	x8, [sp, #0xb0]
100a60a14:     	mov	w1, #0x123              ; =291
100a60a18:     	ldp	x23, x27, [sp, #0x80]
100a60a1c:     	ldr	x9, [sp, #0x90]
100a60a20:     	b	0x100a5fbc8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x2b0>
100a60a24:     	mov	x15, #0x0               ; =0
100a60a28:     	mov	x14, #0x0               ; =0
100a60a2c:     	mov	x11, #0x0               ; =0
100a60a30:     	mov	x22, #0x0               ; =0
100a60a34:     	mov	x16, #0x0               ; =0
100a60a38:     	mov	x24, #0x0               ; =0
100a60a3c:     	mov	x10, #0x0               ; =0
100a60a40:     	str	wzr, [sp, #0x9c]
100a60a44:     	ldr	x21, [sp, #0xd8]
100a60a48:     	ldr	q0, [x21, #0x60]
100a60a4c:     	stur	q0, [x29, #-0xa0]
100a60a50:     	ldr	x8, [x21, #0x70]
100a60a54:     	stur	x8, [x29, #-0x90]
100a60a58:     	stp	xzr, xzr, [x21, #0x68]
100a60a5c:     	str	xzr, [x21, #0x60]
100a60a60:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a60a64:     	ldr	x8, [x8, #0x388]
100a60a68:     	str	x8, [sp, #0xb0]
100a60a6c:     	mov	w1, #0x124              ; =292
100a60a70:     	ldr	x23, [sp, #0x80]
100a60a74:     	ldr	x9, [sp, #0x90]
100a60a78:     	b	0x100a60e44 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x152c>
100a60a7c:     	sub	x1, x29, #0xa0
100a60a80:     	sub	x2, x29, #0x80
100a60a84:     	mov	x0, x21
100a60a88:     	bl	0x1024b1728 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview.cold.2>
100a60a8c:     	b	0x100a60aa0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1188>
100a60a90:     	sub	x1, x29, #0xa0
100a60a94:     	sub	x2, x29, #0x80
100a60a98:     	mov	x0, x21
100a60a9c:     	bl	0x1024b16c0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview.cold.1>
100a60aa0:     	ldur	x26, [x29, #-0x80]
100a60aa4:     	ldur	q0, [x29, #-0xa0]
100a60aa8:     	stur	q0, [x29, #-0x80]
100a60aac:     	ldur	x8, [x29, #-0x90]
100a60ab0:     	stur	x8, [x29, #-0x70]
100a60ab4:     	stp	xzr, xzr, [x29, #-0x98]
100a60ab8:     	stur	xzr, [x29, #-0xa0]
100a60abc:     	ldr	x8, [x20]
100a60ac0:     	subs	x8, x8, #0x1
100a60ac4:     	str	x8, [x20]
100a60ac8:     	b.ne	0x100a60adc <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x11c4>
100a60acc:     	ldr	x8, [x20, #0x8]
100a60ad0:     	ldr	x8, [x8, #0x30]
100a60ad4:     	mov	x0, x20
100a60ad8:     	blr	x8
100a60adc:     	ldur	q0, [x29, #-0x80]
100a60ae0:     	stur	q0, [x29, #-0xc0]
100a60ae4:     	ldur	x8, [x29, #-0x70]
100a60ae8:     	stur	x8, [x29, #-0xb0]
100a60aec:     	stp	xzr, xzr, [x29, #-0x98]
100a60af0:     	stur	xzr, [x29, #-0xa0]
100a60af4:     	cbz	x23, 0x100a60b18 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1200>
100a60af8:     	ldr	x8, [x23]
100a60afc:     	subs	x8, x8, #0x1
100a60b00:     	str	x8, [x23]
100a60b04:     	b.ne	0x100a60b18 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1200>
100a60b08:     	ldr	x8, [x23, #0x8]
100a60b0c:     	ldr	x8, [x8, #0x30]
100a60b10:     	mov	x0, x23
100a60b14:     	blr	x8
100a60b18:     	mov	x23, x22
100a60b1c:     	cbz	x26, 0x100a5fb80 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x268>
100a60b20:     	ldr	x8, [x26]
100a60b24:     	subs	x8, x8, #0x1
100a60b28:     	str	x8, [x26]
100a60b2c:     	b.ne	0x100a5fb80 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x268>
100a60b30:     	ldr	x8, [x26, #0x8]
100a60b34:     	ldr	x8, [x8, #0x30]
100a60b38:     	mov	x0, x26
100a60b3c:     	blr	x8
100a60b40:     	b	0x100a5fb80 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x268>
100a60b44:     	mov	w8, #0x126              ; =294
100a60b48:     	ldp	x1, x9, [sp, #0x80]
100a60b4c:     	str	w8, [x9, #0x28]
100a60b50:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a60b54:     	add	x8, x8, #0xf30
100a60b58:     	ldr	x2, [x8]
100a60b5c:     	ldr	x8, [x8, #0x350]
100a60b60:     	add	x3, x8, #0x18
100a60b64:     	ldr	x0, [sp, #0xd8]
100a60b68:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a60b6c:     	cbz	x0, 0x100a60c68 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1350>
100a60b70:     	mov	x26, x0
100a60b74:     	stp	xzr, xzr, [sp, #0xb8]
100a60b78:     	mov	x27, #0x0               ; =0
100a60b7c:     	str	xzr, [sp, #0xa8]
100a60b80:     	str	xzr, [sp, #0xc8]
100a60b84:     	mov	x24, #0x0               ; =0
100a60b88:     	ldp	x20, x22, [sp, #0x78]
100a60b8c:     	ldr	x23, [sp, #0xa0]
100a60b90:     	ldr	x21, [sp, #0xd8]
100a60b94:     	b	0x100a60164 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x84c>
100a60b98:     	mov	w8, #0x128              ; =296
100a60b9c:     	ldr	x9, [sp, #0x88]
100a60ba0:     	str	w8, [x9, #0x28]
100a60ba4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a60ba8:     	ldr	x2, [x8, #0x288]
100a60bac:     	ldr	x0, [sp, #0xd8]
100a60bb0:     	mov	x1, x25
100a60bb4:     	ldr	x3, [sp, #0x78]
100a60bb8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a60bbc:     	str	x0, [sp, #0x70]
100a60bc0:     	cbz	x0, 0x100a60cb4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x139c>
100a60bc4:     	ldr	x0, [sp, #0x70]
100a60bc8:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a60bcc:     	cbz	w0, 0x100a60d08 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x13f0>
100a60bd0:     	cmn	w0, #0x1
100a60bd4:     	b.eq	0x100a60c20 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1308>
100a60bd8:     	ldr	x0, [sp, #0xd8]
100a60bdc:     	ldr	x1, [sp, #0x70]
100a60be0:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100a60be4:     	cbz	x0, 0x100a60c20 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1308>
100a60be8:     	mov	x20, x0
100a60bec:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a60bf0:     	mov	x23, x0
100a60bf4:     	ldr	x8, [x20]
100a60bf8:     	subs	x8, x8, #0x1
100a60bfc:     	str	x8, [x20]
100a60c00:     	b.ne	0x100a60c14 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x12fc>
100a60c04:     	ldr	x8, [x20, #0x8]
100a60c08:     	ldr	x8, [x8, #0x30]
100a60c0c:     	mov	x0, x20
100a60c10:     	blr	x8
100a60c14:     	cbz	w23, 0x100a60d08 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x13f0>
100a60c18:     	cmn	w23, #0x1
100a60c1c:     	b.ne	0x100a60da8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1490>
100a60c20:     	mov	x15, #0x0               ; =0
100a60c24:     	mov	x14, #0x0               ; =0
100a60c28:     	mov	x11, #0x0               ; =0
100a60c2c:     	mov	x22, #0x0               ; =0
100a60c30:     	mov	x16, #0x0               ; =0
100a60c34:     	str	wzr, [sp, #0x9c]
100a60c38:     	ldr	x21, [sp, #0xd8]
100a60c3c:     	ldr	q0, [x21, #0x60]
100a60c40:     	stur	q0, [x29, #-0xa0]
100a60c44:     	ldr	x8, [x21, #0x70]
100a60c48:     	stur	x8, [x29, #-0x90]
100a60c4c:     	stp	xzr, xzr, [x21, #0x68]
100a60c50:     	str	xzr, [x21, #0x60]
100a60c54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a60c58:     	ldr	x8, [x8, #0x388]
100a60c5c:     	str	x8, [sp, #0xb0]
100a60c60:     	mov	w1, #0x129              ; =297
100a60c64:     	b	0x100a60e38 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1520>
100a60c68:     	mov	x15, #0x0               ; =0
100a60c6c:     	mov	x14, #0x0               ; =0
100a60c70:     	mov	x11, #0x0               ; =0
100a60c74:     	mov	x22, #0x0               ; =0
100a60c78:     	mov	x16, #0x0               ; =0
100a60c7c:     	mov	x24, #0x0               ; =0
100a60c80:     	str	wzr, [sp, #0x9c]
100a60c84:     	ldr	x21, [sp, #0xd8]
100a60c88:     	ldr	q0, [x21, #0x60]
100a60c8c:     	stur	q0, [x29, #-0xa0]
100a60c90:     	ldr	x8, [x21, #0x70]
100a60c94:     	stur	x8, [x29, #-0x90]
100a60c98:     	stp	xzr, xzr, [x21, #0x68]
100a60c9c:     	str	xzr, [x21, #0x60]
100a60ca0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a60ca4:     	ldr	x8, [x8, #0x388]
100a60ca8:     	str	x8, [sp, #0xb0]
100a60cac:     	mov	w1, #0x126              ; =294
100a60cb0:     	b	0x100a60cfc <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x13e4>
100a60cb4:     	mov	x15, #0x0               ; =0
100a60cb8:     	mov	x14, #0x0               ; =0
100a60cbc:     	mov	x11, #0x0               ; =0
100a60cc0:     	mov	x22, #0x0               ; =0
100a60cc4:     	mov	x16, #0x0               ; =0
100a60cc8:     	mov	x24, #0x0               ; =0
100a60ccc:     	str	wzr, [sp, #0x9c]
100a60cd0:     	ldr	x21, [sp, #0xd8]
100a60cd4:     	ldr	q0, [x21, #0x60]
100a60cd8:     	stur	q0, [x29, #-0xa0]
100a60cdc:     	ldr	x8, [x21, #0x70]
100a60ce0:     	stur	x8, [x29, #-0x90]
100a60ce4:     	stp	xzr, xzr, [x21, #0x68]
100a60ce8:     	str	xzr, [x21, #0x60]
100a60cec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a60cf0:     	ldr	x8, [x8, #0x388]
100a60cf4:     	str	x8, [sp, #0xb0]
100a60cf8:     	mov	w1, #0x128              ; =296
100a60cfc:     	ldp	x10, x23, [sp, #0x78]
100a60d00:     	ldr	x9, [sp, #0x90]
100a60d04:     	b	0x100a60e44 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x152c>
100a60d08:     	mov	w8, #0x12a              ; =298
100a60d0c:     	ldp	x1, x9, [sp, #0x80]
100a60d10:     	str	w8, [x9, #0x28]
100a60d14:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a60d18:     	add	x8, x8, #0xf30
100a60d1c:     	ldr	x2, [x8]
100a60d20:     	ldr	x8, [x8, #0x360]
100a60d24:     	add	x3, x8, #0x18
100a60d28:     	ldr	x0, [sp, #0xd8]
100a60d2c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a60d30:     	cbz	x0, 0x100a60d60 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1448>
100a60d34:     	mov	x26, x0
100a60d38:     	stp	xzr, xzr, [sp, #0xb8]
100a60d3c:     	mov	x27, #0x0               ; =0
100a60d40:     	str	xzr, [sp, #0xa8]
100a60d44:     	str	xzr, [sp, #0xc8]
100a60d48:     	ldp	x20, x22, [sp, #0x78]
100a60d4c:     	ldr	x23, [sp, #0xa0]
100a60d50:     	ldr	x24, [sp, #0x70]
100a60d54:     	ldr	x21, [sp, #0xd8]
100a60d58:     	b	0x100a60164 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x84c>
100a60d5c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100a60d60:     	mov	x15, #0x0               ; =0
100a60d64:     	mov	x14, #0x0               ; =0
100a60d68:     	mov	x11, #0x0               ; =0
100a60d6c:     	mov	x22, #0x0               ; =0
100a60d70:     	mov	x16, #0x0               ; =0
100a60d74:     	str	wzr, [sp, #0x9c]
100a60d78:     	ldr	x21, [sp, #0xd8]
100a60d7c:     	ldr	q0, [x21, #0x60]
100a60d80:     	stur	q0, [x29, #-0xa0]
100a60d84:     	ldr	x8, [x21, #0x70]
100a60d88:     	stur	x8, [x29, #-0x90]
100a60d8c:     	stp	xzr, xzr, [x21, #0x68]
100a60d90:     	str	xzr, [x21, #0x60]
100a60d94:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a60d98:     	ldr	x8, [x8, #0x388]
100a60d9c:     	str	x8, [sp, #0xb0]
100a60da0:     	mov	w1, #0x12a              ; =298
100a60da4:     	b	0x100a60e38 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1520>
100a60da8:     	mov	w8, #0x12c              ; =300
100a60dac:     	ldr	x9, [sp, #0x88]
100a60db0:     	str	w8, [x9, #0x28]
100a60db4:     	ldp	x8, x9, [sp, #0x70]
100a60db8:     	stp	x9, x8, [x29, #-0x80]
100a60dbc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a60dc0:     	ldr	x2, [x8, #0x298]
100a60dc4:     	sub	x3, x29, #0x80
100a60dc8:     	ldr	x0, [sp, #0xd8]
100a60dcc:     	mov	x1, x25
100a60dd0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a60dd4:     	cbnz	x0, 0x100a60e50 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1538>
100a60dd8:     	ldr	x9, [sp, #0xd8]
100a60ddc:     	ldr	q0, [x9, #0x60]
100a60de0:     	stur	q0, [x29, #-0xa0]
100a60de4:     	ldr	x8, [x9, #0x70]
100a60de8:     	stur	x8, [x29, #-0x90]
100a60dec:     	stp	xzr, xzr, [x9, #0x68]
100a60df0:     	str	xzr, [x9, #0x60]
100a60df4:     	stur	x8, [x29, #-0xb0]
100a60df8:     	ldur	q0, [x29, #-0xa0]
100a60dfc:     	stur	q0, [x29, #-0xc0]
100a60e00:     	mov	x15, #0x0               ; =0
100a60e04:     	mov	x14, #0x0               ; =0
100a60e08:     	mov	x11, #0x0               ; =0
100a60e0c:     	mov	x22, #0x0               ; =0
100a60e10:     	mov	x16, #0x0               ; =0
100a60e14:     	str	wzr, [sp, #0x9c]
100a60e18:     	ldur	q0, [x29, #-0xc0]
100a60e1c:     	stur	q0, [x29, #-0xa0]
100a60e20:     	ldur	x8, [x29, #-0xb0]
100a60e24:     	stur	x8, [x29, #-0x90]
100a60e28:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a60e2c:     	ldr	x8, [x8, #0x388]
100a60e30:     	str	x8, [sp, #0xb0]
100a60e34:     	mov	w1, #0x12c              ; =300
100a60e38:     	ldp	x10, x23, [sp, #0x78]
100a60e3c:     	ldr	x9, [sp, #0x90]
100a60e40:     	ldr	x24, [sp, #0x70]
100a60e44:     	mov	x12, x25
100a60e48:     	ldr	x27, [sp, #0x88]
100a60e4c:     	b	0x100a5fbc8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x2b0>
100a60e50:     	mov	x20, x0
100a60e54:     	bl	0x1024b0e04 <_MAKE_UNPACK_ITERATOR>
100a60e58:     	mov	x23, x0
100a60e5c:     	ldr	x8, [x20]
100a60e60:     	subs	x8, x8, #0x1
100a60e64:     	str	x8, [x20]
100a60e68:     	b.ne	0x100a60e7c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1564>
100a60e6c:     	ldr	x8, [x20, #0x8]
100a60e70:     	ldr	x8, [x8, #0x30]
100a60e74:     	mov	x0, x20
100a60e78:     	blr	x8
100a60e7c:     	cbz	x23, 0x100a60dd8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x14c0>
100a60e80:     	sub	x1, x29, #0xa0
100a60e84:     	ldr	x0, [sp, #0xd8]
100a60e88:     	mov	x2, x23
100a60e8c:     	mov	w3, #0x0                ; =0
100a60e90:     	mov	w4, #0x3                ; =3
100a60e94:     	bl	0x100a5408c <_UNPACK_NEXT>
100a60e98:     	str	x0, [sp, #0xc8]
100a60e9c:     	cbz	x0, 0x100a60f48 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1630>
100a60ea0:     	sub	x1, x29, #0xa0
100a60ea4:     	ldr	x0, [sp, #0xd8]
100a60ea8:     	mov	x2, x23
100a60eac:     	mov	w3, #0x1                ; =1
100a60eb0:     	mov	w4, #0x3                ; =3
100a60eb4:     	bl	0x100a5408c <_UNPACK_NEXT>
100a60eb8:     	str	x0, [sp, #0xa8]
100a60ebc:     	cbz	x0, 0x100a60f48 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1630>
100a60ec0:     	sub	x1, x29, #0xa0
100a60ec4:     	ldr	x0, [sp, #0xd8]
100a60ec8:     	mov	x2, x23
100a60ecc:     	mov	w3, #0x2                ; =2
100a60ed0:     	mov	w4, #0x3                ; =3
100a60ed4:     	bl	0x100a5408c <_UNPACK_NEXT>
100a60ed8:     	str	x0, [sp, #0x68]
100a60edc:     	cbz	x0, 0x100a61028 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1710>
100a60ee0:     	sub	x1, x29, #0xa0
100a60ee4:     	ldr	x0, [sp, #0xd8]
100a60ee8:     	mov	x2, x23
100a60eec:     	mov	w3, #0x3                ; =3
100a60ef0:     	bl	0x100a54108 <_UNPACK_ITERATOR_CHECK>
100a60ef4:     	tbz	w0, #0x0, 0x100a60f50 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1638>
100a60ef8:     	ldr	x8, [x23]
100a60efc:     	subs	x8, x8, #0x1
100a60f00:     	str	x8, [x23]
100a60f04:     	b.eq	0x100a61030 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1718>
100a60f08:     	ldr	x8, [sp, #0xc8]
100a60f0c:     	ldr	x8, [x8]
100a60f10:     	cbz	x8, 0x100a6104c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1734>
100a60f14:     	ldr	x8, [sp, #0xa8]
100a60f18:     	ldr	x8, [x8]
100a60f1c:     	cbz	x8, 0x100a61068 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1750>
100a60f20:     	ldr	x8, [sp, #0x68]
100a60f24:     	ldr	x8, [x8]
100a60f28:     	cbz	x8, 0x100a61084 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x176c>
100a60f2c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a60f30:     	ldr	x2, [x8, #0x2a0]
100a60f34:     	ldr	x0, [sp, #0xd8]
100a60f38:     	ldr	x1, [sp, #0x80]
100a60f3c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a60f40:     	cbnz	x0, 0x100a610ac <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1794>
100a60f44:     	b	0x100a610e8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x17d0>
100a60f48:     	str	xzr, [sp, #0x68]
100a60f4c:     	str	xzr, [sp, #0xa8]
100a60f50:     	ldur	q0, [x29, #-0xa0]
100a60f54:     	stur	q0, [x29, #-0x80]
100a60f58:     	ldur	x8, [x29, #-0x90]
100a60f5c:     	stur	x8, [x29, #-0x70]
100a60f60:     	stp	xzr, xzr, [x29, #-0x98]
100a60f64:     	stur	xzr, [x29, #-0xa0]
100a60f68:     	ldr	x8, [x23]
100a60f6c:     	subs	x8, x8, #0x1
100a60f70:     	str	x8, [x23]
100a60f74:     	b.ne	0x100a60f88 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1670>
100a60f78:     	ldr	x8, [x23, #0x8]
100a60f7c:     	ldr	x8, [x8, #0x30]
100a60f80:     	mov	x0, x23
100a60f84:     	blr	x8
100a60f88:     	ldur	q0, [x29, #-0x80]
100a60f8c:     	stur	q0, [x29, #-0xc0]
100a60f90:     	ldur	x8, [x29, #-0x70]
100a60f94:     	stur	x8, [x29, #-0xb0]
100a60f98:     	stp	xzr, xzr, [x29, #-0x98]
100a60f9c:     	stur	xzr, [x29, #-0xa0]
100a60fa0:     	ldr	x8, [sp, #0xc8]
100a60fa4:     	cbz	x8, 0x100a60fcc <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x16b4>
100a60fa8:     	ldr	x9, [sp, #0xc8]
100a60fac:     	ldr	x8, [x9]
100a60fb0:     	subs	x8, x8, #0x1
100a60fb4:     	str	x8, [x9]
100a60fb8:     	b.ne	0x100a60fcc <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x16b4>
100a60fbc:     	ldr	x0, [sp, #0xc8]
100a60fc0:     	ldr	x8, [x0, #0x8]
100a60fc4:     	ldr	x8, [x8, #0x30]
100a60fc8:     	blr	x8
100a60fcc:     	ldr	x8, [sp, #0xa8]
100a60fd0:     	cbz	x8, 0x100a60ff8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x16e0>
100a60fd4:     	ldr	x9, [sp, #0xa8]
100a60fd8:     	ldr	x8, [x9]
100a60fdc:     	subs	x8, x8, #0x1
100a60fe0:     	str	x8, [x9]
100a60fe4:     	b.ne	0x100a60ff8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x16e0>
100a60fe8:     	ldr	x0, [sp, #0xa8]
100a60fec:     	ldr	x8, [x0, #0x8]
100a60ff0:     	ldr	x8, [x8, #0x30]
100a60ff4:     	blr	x8
100a60ff8:     	ldr	x8, [sp, #0x68]
100a60ffc:     	cbz	x8, 0x100a60e00 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x14e8>
100a61000:     	ldr	x9, [sp, #0x68]
100a61004:     	ldr	x8, [x9]
100a61008:     	subs	x8, x8, #0x1
100a6100c:     	str	x8, [x9]
100a61010:     	b.ne	0x100a60e00 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x14e8>
100a61014:     	ldr	x0, [sp, #0x68]
100a61018:     	ldr	x8, [x0, #0x8]
100a6101c:     	ldr	x8, [x8, #0x30]
100a61020:     	blr	x8
100a61024:     	b	0x100a60e00 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x14e8>
100a61028:     	str	xzr, [sp, #0x68]
100a6102c:     	b	0x100a60f50 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1638>
100a61030:     	ldr	x8, [x23, #0x8]
100a61034:     	ldr	x8, [x8, #0x30]
100a61038:     	mov	x0, x23
100a6103c:     	blr	x8
100a61040:     	ldr	x8, [sp, #0xc8]
100a61044:     	ldr	x8, [x8]
100a61048:     	cbnz	x8, 0x100a60f14 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x15fc>
100a6104c:     	ldr	x0, [sp, #0xc8]
100a61050:     	ldr	x8, [x0, #0x8]
100a61054:     	ldr	x8, [x8, #0x30]
100a61058:     	blr	x8
100a6105c:     	ldr	x8, [sp, #0xa8]
100a61060:     	ldr	x8, [x8]
100a61064:     	cbnz	x8, 0x100a60f20 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1608>
100a61068:     	ldr	x0, [sp, #0xa8]
100a6106c:     	ldr	x8, [x0, #0x8]
100a61070:     	ldr	x8, [x8, #0x30]
100a61074:     	blr	x8
100a61078:     	ldr	x8, [sp, #0x68]
100a6107c:     	ldr	x8, [x8]
100a61080:     	cbnz	x8, 0x100a60f2c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1614>
100a61084:     	ldr	x0, [sp, #0x68]
100a61088:     	ldr	x8, [x0, #0x8]
100a6108c:     	ldr	x8, [x8, #0x30]
100a61090:     	blr	x8
100a61094:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a61098:     	ldr	x2, [x8, #0x2a0]
100a6109c:     	ldr	x0, [sp, #0xd8]
100a610a0:     	ldr	x1, [sp, #0x80]
100a610a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a610a8:     	cbz	x0, 0x100a610e8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x17d0>
100a610ac:     	mov	x20, x0
100a610b0:     	ldr	x1, [sp, #0xa8]
100a610b4:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100a610b8:     	mov	x23, x0
100a610bc:     	ldr	x8, [x20]
100a610c0:     	subs	x8, x8, #0x1
100a610c4:     	str	x8, [x20]
100a610c8:     	b.ne	0x100a610dc <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x17c4>
100a610cc:     	ldr	x8, [x20, #0x8]
100a610d0:     	ldr	x8, [x8, #0x30]
100a610d4:     	mov	x0, x20
100a610d8:     	blr	x8
100a610dc:     	cbz	w23, 0x100a6113c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1824>
100a610e0:     	cmn	w23, #0x1
100a610e4:     	b.ne	0x100a611a4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x188c>
100a610e8:     	mov	x15, #0x0               ; =0
100a610ec:     	mov	x14, #0x0               ; =0
100a610f0:     	str	wzr, [sp, #0x9c]
100a610f4:     	ldr	x21, [sp, #0xd8]
100a610f8:     	ldr	q0, [x21, #0x60]
100a610fc:     	stur	q0, [x29, #-0xa0]
100a61100:     	ldr	x8, [x21, #0x70]
100a61104:     	stur	x8, [x29, #-0x90]
100a61108:     	stp	xzr, xzr, [x21, #0x68]
100a6110c:     	str	xzr, [x21, #0x60]
100a61110:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a61114:     	ldr	x8, [x8, #0x388]
100a61118:     	str	x8, [sp, #0xb0]
100a6111c:     	mov	w1, #0x130              ; =304
100a61120:     	ldp	x10, x23, [sp, #0x78]
100a61124:     	ldp	x27, x9, [sp, #0x88]
100a61128:     	ldp	x11, x24, [sp, #0x68]
100a6112c:     	mov	x12, x25
100a61130:     	ldr	x22, [sp, #0xa8]
100a61134:     	ldr	x16, [sp, #0xc8]
100a61138:     	b	0x100a5fbc8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x2b0>
100a6113c:     	mov	w8, #0x131              ; =305
100a61140:     	ldp	x1, x9, [sp, #0x80]
100a61144:     	str	w8, [x9, #0x28]
100a61148:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a6114c:     	add	x8, x8, #0xf30
100a61150:     	ldr	x2, [x8]
100a61154:     	ldr	x8, [x8, #0x378]
100a61158:     	add	x3, x8, #0x18
100a6115c:     	ldr	x0, [sp, #0xd8]
100a61160:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a61164:     	cbnz	x0, 0x100a6128c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1974>
100a61168:     	mov	x15, #0x0               ; =0
100a6116c:     	mov	x14, #0x0               ; =0
100a61170:     	str	wzr, [sp, #0x9c]
100a61174:     	ldr	x21, [sp, #0xd8]
100a61178:     	ldr	q0, [x21, #0x60]
100a6117c:     	stur	q0, [x29, #-0xa0]
100a61180:     	ldr	x8, [x21, #0x70]
100a61184:     	stur	x8, [x29, #-0x90]
100a61188:     	stp	xzr, xzr, [x21, #0x68]
100a6118c:     	str	xzr, [x21, #0x60]
100a61190:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a61194:     	ldr	x8, [x8, #0x388]
100a61198:     	str	x8, [sp, #0xb0]
100a6119c:     	mov	w1, #0x131              ; =305
100a611a0:     	b	0x100a61120 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1808>
100a611a4:     	ldr	x0, [sp, #0xc8]
100a611a8:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a611ac:     	cbz	w0, 0x100a61260 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1948>
100a611b0:     	cmn	w0, #0x1
100a611b4:     	b.eq	0x100a61224 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x190c>
100a611b8:     	mov	w8, #0x132              ; =306
100a611bc:     	ldr	x9, [sp, #0x88]
100a611c0:     	str	w8, [x9, #0x28]
100a611c4:     	ldr	x9, [sp, #0x70]
100a611c8:     	ldr	x8, [sp, #0xc8]
100a611cc:     	stp	x9, x8, [x29, #-0x80]
100a611d0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a611d4:     	ldr	x2, [x8, #0x2b0]
100a611d8:     	sub	x3, x29, #0x80
100a611dc:     	ldr	x0, [sp, #0xd8]
100a611e0:     	mov	x1, x25
100a611e4:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a611e8:     	cbz	x0, 0x100a61224 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x190c>
100a611ec:     	mov	x20, x0
100a611f0:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a611f4:     	mov	x23, x0
100a611f8:     	ldr	x8, [x20]
100a611fc:     	subs	x8, x8, #0x1
100a61200:     	str	x8, [x20]
100a61204:     	b.ne	0x100a61218 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1900>
100a61208:     	ldr	x8, [x20, #0x8]
100a6120c:     	ldr	x8, [x8, #0x30]
100a61210:     	mov	x0, x20
100a61214:     	blr	x8
100a61218:     	cbz	w23, 0x100a61260 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1948>
100a6121c:     	cmn	w23, #0x1
100a61220:     	b.ne	0x100a612e4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x19cc>
100a61224:     	mov	x15, #0x0               ; =0
100a61228:     	mov	x14, #0x0               ; =0
100a6122c:     	str	wzr, [sp, #0x9c]
100a61230:     	ldr	x21, [sp, #0xd8]
100a61234:     	ldr	q0, [x21, #0x60]
100a61238:     	stur	q0, [x29, #-0xa0]
100a6123c:     	ldr	x8, [x21, #0x70]
100a61240:     	stur	x8, [x29, #-0x90]
100a61244:     	stp	xzr, xzr, [x21, #0x68]
100a61248:     	str	xzr, [x21, #0x60]
100a6124c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a61250:     	ldr	x8, [x8, #0x388]
100a61254:     	str	x8, [sp, #0xb0]
100a61258:     	mov	w1, #0x132              ; =306
100a6125c:     	b	0x100a61120 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1808>
100a61260:     	mov	w8, #0x133              ; =307
100a61264:     	ldp	x1, x9, [sp, #0x80]
100a61268:     	str	w8, [x9, #0x28]
100a6126c:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a61270:     	add	x8, x8, #0xf30
100a61274:     	ldr	x2, [x8]
100a61278:     	ldr	x8, [x8, #0x378]
100a6127c:     	add	x3, x8, #0x18
100a61280:     	ldr	x0, [sp, #0xd8]
100a61284:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a61288:     	cbz	x0, 0x100a612a8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1990>
100a6128c:     	mov	x26, x0
100a61290:     	stp	xzr, xzr, [sp, #0xb8]
100a61294:     	ldp	x20, x22, [sp, #0x78]
100a61298:     	ldr	x23, [sp, #0xa0]
100a6129c:     	ldp	x27, x24, [sp, #0x68]
100a612a0:     	ldr	x21, [sp, #0xd8]
100a612a4:     	b	0x100a60164 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x84c>
100a612a8:     	mov	x15, #0x0               ; =0
100a612ac:     	mov	x14, #0x0               ; =0
100a612b0:     	str	wzr, [sp, #0x9c]
100a612b4:     	ldr	x21, [sp, #0xd8]
100a612b8:     	ldr	q0, [x21, #0x60]
100a612bc:     	stur	q0, [x29, #-0xa0]
100a612c0:     	ldr	x8, [x21, #0x70]
100a612c4:     	stur	x8, [x29, #-0x90]
100a612c8:     	stp	xzr, xzr, [x21, #0x68]
100a612cc:     	str	xzr, [x21, #0x60]
100a612d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a612d4:     	ldr	x8, [x8, #0x388]
100a612d8:     	str	x8, [sp, #0xb0]
100a612dc:     	mov	w1, #0x133              ; =307
100a612e0:     	b	0x100a61120 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1808>
100a612e4:     	mov	w8, #0x135              ; =309
100a612e8:     	ldr	x9, [sp, #0x88]
100a612ec:     	str	w8, [x9, #0x28]
100a612f0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a612f4:     	ldr	x2, [x8, #0x2b8]
100a612f8:     	ldr	x0, [sp, #0xd8]
100a612fc:     	mov	x1, x25
100a61300:     	ldr	x3, [sp, #0x70]
100a61304:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a61308:     	str	x0, [sp, #0xc0]
100a6130c:     	cbz	x0, 0x100a6139c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1a84>
100a61310:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a61314:     	ldr	x2, [x8, #0x2c0]
100a61318:     	ldr	x0, [sp, #0xd8]
100a6131c:     	ldr	x1, [sp, #0x80]
100a61320:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a61324:     	cbz	x0, 0x100a61364 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1a4c>
100a61328:     	mov	x20, x0
100a6132c:     	ldr	x1, [sp, #0xc0]
100a61330:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100a61334:     	mov	x26, x0
100a61338:     	ldr	x8, [x20]
100a6133c:     	subs	x8, x8, #0x1
100a61340:     	str	x8, [x20]
100a61344:     	b.ne	0x100a61358 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1a40>
100a61348:     	ldr	x8, [x20, #0x8]
100a6134c:     	ldr	x8, [x8, #0x30]
100a61350:     	mov	x0, x20
100a61354:     	blr	x8
100a61358:     	cbz	w26, 0x100a613d8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1ac0>
100a6135c:     	cmn	w26, #0x1
100a61360:     	b.ne	0x100a61410 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1af8>
100a61364:     	mov	x15, #0x0               ; =0
100a61368:     	str	wzr, [sp, #0x9c]
100a6136c:     	ldr	x21, [sp, #0xd8]
100a61370:     	ldr	q0, [x21, #0x60]
100a61374:     	stur	q0, [x29, #-0xa0]
100a61378:     	ldr	x8, [x21, #0x70]
100a6137c:     	stur	x8, [x29, #-0x90]
100a61380:     	stp	xzr, xzr, [x21, #0x68]
100a61384:     	str	xzr, [x21, #0x60]
100a61388:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6138c:     	ldr	x8, [x8, #0x388]
100a61390:     	str	x8, [sp, #0xb0]
100a61394:     	mov	w1, #0x136              ; =310
100a61398:     	b	0x100a616e0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1dc8>
100a6139c:     	mov	x15, #0x0               ; =0
100a613a0:     	mov	x14, #0x0               ; =0
100a613a4:     	str	wzr, [sp, #0x9c]
100a613a8:     	ldr	x21, [sp, #0xd8]
100a613ac:     	ldr	q0, [x21, #0x60]
100a613b0:     	stur	q0, [x29, #-0xa0]
100a613b4:     	ldr	x8, [x21, #0x70]
100a613b8:     	stur	x8, [x29, #-0x90]
100a613bc:     	stp	xzr, xzr, [x21, #0x68]
100a613c0:     	str	xzr, [x21, #0x60]
100a613c4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a613c8:     	ldr	x8, [x8, #0x388]
100a613cc:     	str	x8, [sp, #0xb0]
100a613d0:     	mov	w1, #0x135              ; =309
100a613d4:     	b	0x100a61120 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1808>
100a613d8:     	mov	w8, #0x137              ; =311
100a613dc:     	ldp	x1, x9, [sp, #0x80]
100a613e0:     	str	w8, [x9, #0x28]
100a613e4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a613e8:     	add	x8, x8, #0xf30
100a613ec:     	ldr	x2, [x8]
100a613f0:     	ldr	x8, [x8, #0x398]
100a613f4:     	add	x3, x8, #0x18
100a613f8:     	ldr	x0, [sp, #0xd8]
100a613fc:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a61400:     	cbz	x0, 0x100a6163c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1d24>
100a61404:     	mov	x26, x0
100a61408:     	str	xzr, [sp, #0xb8]
100a6140c:     	b	0x100a61294 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x197c>
100a61410:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a61414:     	ldr	x2, [x8, #0x2d0]
100a61418:     	ldr	x0, [sp, #0xd8]
100a6141c:     	ldr	x1, [sp, #0x80]
100a61420:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a61424:     	cbz	x0, 0x100a616ac <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1d94>
100a61428:     	mov	x26, x0
100a6142c:     	ldr	x2, [x24, #0x160]
100a61430:     	ldr	x0, [sp, #0xd8]
100a61434:     	ldr	x1, [sp, #0xa0]
100a61438:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6143c:     	cbz	x0, 0x100a615f4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1cdc>
100a61440:     	mov	x20, x0
100a61444:     	mov	w8, #0x139              ; =313
100a61448:     	ldr	x9, [sp, #0x88]
100a6144c:     	str	w8, [x9, #0x28]
100a61450:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a61454:     	ldr	x2, [x8, #0xfc8]
100a61458:     	ldr	x0, [sp, #0xd8]
100a6145c:     	mov	x1, x20
100a61460:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a61464:     	mov	x21, x0
100a61468:     	ldr	x8, [x20]
100a6146c:     	subs	x8, x8, #0x1
100a61470:     	str	x8, [x20]
100a61474:     	b.ne	0x100a61488 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1b70>
100a61478:     	ldr	x8, [x20, #0x8]
100a6147c:     	ldr	x8, [x8, #0x30]
100a61480:     	mov	x0, x20
100a61484:     	blr	x8
100a61488:     	cbz	x21, 0x100a615f4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1cdc>
100a6148c:     	mov	w8, #0x139              ; =313
100a61490:     	ldr	x9, [sp, #0x88]
100a61494:     	str	w8, [x9, #0x28]
100a61498:     	ldr	x8, [sp, #0x70]
100a6149c:     	stp	x8, x21, [x29, #-0x80]
100a614a0:     	sub	x2, x29, #0x80
100a614a4:     	ldr	x0, [sp, #0xd8]
100a614a8:     	mov	x1, x26
100a614ac:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a614b0:     	str	x0, [sp, #0xb8]
100a614b4:     	ldr	x8, [x26]
100a614b8:     	subs	x8, x8, #0x1
100a614bc:     	str	x8, [x26]
100a614c0:     	b.eq	0x100a61674 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1d5c>
100a614c4:     	ldr	x8, [x21]
100a614c8:     	subs	x8, x8, #0x1
100a614cc:     	str	x8, [x21]
100a614d0:     	b.eq	0x100a61694 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1d7c>
100a614d4:     	ldr	x8, [sp, #0xb8]
100a614d8:     	cbz	x8, 0x100a616ac <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1d94>
100a614dc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a614e0:     	ldr	x2, [x8, #0xc8]
100a614e4:     	ldr	x0, [sp, #0xd8]
100a614e8:     	ldr	x1, [sp, #0x80]
100a614ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a614f0:     	cbz	x0, 0x100a617a4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1e8c>
100a614f4:     	mov	x21, x0
100a614f8:     	adrp	x23, 0x102610000 <__MergedGlobals.103+0x340>
100a614fc:     	add	x23, x23, #0x1f8
100a61500:     	ldr	x26, [x23]
100a61504:     	mov	w0, #0x5                ; =5
100a61508:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a6150c:     	mov	x20, x0
100a61510:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a61514:     	ldr	x2, [x2, #0x3a0]
100a61518:     	mov	x1, x26
100a6151c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a61520:     	ldr	x22, [x23, #0xe0]
100a61524:     	mov	w8, #0x13d              ; =317
100a61528:     	ldp	x1, x9, [sp, #0x80]
100a6152c:     	str	w8, [x9, #0x28]
100a61530:     	ldr	x2, [x23, #0xe8]
100a61534:     	ldr	x0, [sp, #0xd8]
100a61538:     	ldr	x3, [sp, #0x78]
100a6153c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a61540:     	cbz	x0, 0x100a616fc <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1de4>
100a61544:     	mov	x26, x0
100a61548:     	mov	x0, x20
100a6154c:     	mov	x1, x22
100a61550:     	mov	x2, x26
100a61554:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a61558:     	ldr	x8, [x26]
100a6155c:     	subs	x8, x8, #0x1
100a61560:     	str	x8, [x26]
100a61564:     	b.ne	0x100a61578 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1c60>
100a61568:     	ldr	x8, [x26, #0x8]
100a6156c:     	ldr	x8, [x8, #0x30]
100a61570:     	mov	x0, x26
100a61574:     	blr	x8
100a61578:     	adrp	x26, 0x102610000 <__MergedGlobals.103+0x340>
100a6157c:     	add	x26, x26, #0x2e8
100a61580:     	ldr	x1, [x26]
100a61584:     	mov	x0, x20
100a61588:     	ldr	x2, [sp, #0x78]
100a6158c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a61590:     	ldr	x1, [x24, #0x298]
100a61594:     	mov	x0, x20
100a61598:     	ldr	x2, [sp, #0xb8]
100a6159c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a615a0:     	ldp	x1, x2, [x26, #0x8]
100a615a4:     	mov	x0, x20
100a615a8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a615ac:     	mov	w8, #0x13a              ; =314
100a615b0:     	ldr	x9, [sp, #0x88]
100a615b4:     	str	w8, [x9, #0x28]
100a615b8:     	ldr	x0, [sp, #0xd8]
100a615bc:     	mov	x1, x21
100a615c0:     	mov	x2, x20
100a615c4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a615c8:     	mov	x26, x0
100a615cc:     	ldr	x8, [x21]
100a615d0:     	subs	x8, x8, #0x1
100a615d4:     	str	x8, [x21]
100a615d8:     	b.eq	0x100a61770 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1e58>
100a615dc:     	ldr	x8, [x20]
100a615e0:     	subs	x8, x8, #0x1
100a615e4:     	str	x8, [x20]
100a615e8:     	b.eq	0x100a61790 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1e78>
100a615ec:     	cbnz	x26, 0x100a61294 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x197c>
100a615f0:     	b	0x100a617a4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1e8c>
100a615f4:     	ldr	x9, [sp, #0xd8]
100a615f8:     	ldr	q0, [x9, #0x60]
100a615fc:     	stur	q0, [x29, #-0xa0]
100a61600:     	ldr	x8, [x9, #0x70]
100a61604:     	stur	x8, [x29, #-0x90]
100a61608:     	stp	xzr, xzr, [x9, #0x68]
100a6160c:     	str	xzr, [x9, #0x60]
100a61610:     	ldr	x8, [x26]
100a61614:     	subs	x8, x8, #0x1
100a61618:     	str	x8, [x26]
100a6161c:     	b.ne	0x100a61630 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1d18>
100a61620:     	ldr	x8, [x26, #0x8]
100a61624:     	ldr	x8, [x8, #0x30]
100a61628:     	mov	x0, x26
100a6162c:     	blr	x8
100a61630:     	mov	x15, #0x0               ; =0
100a61634:     	str	wzr, [sp, #0x9c]
100a61638:     	b	0x100a616d0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1db8>
100a6163c:     	mov	x15, #0x0               ; =0
100a61640:     	str	wzr, [sp, #0x9c]
100a61644:     	ldr	x21, [sp, #0xd8]
100a61648:     	ldr	q0, [x21, #0x60]
100a6164c:     	stur	q0, [x29, #-0xa0]
100a61650:     	ldr	x8, [x21, #0x70]
100a61654:     	stur	x8, [x29, #-0x90]
100a61658:     	stp	xzr, xzr, [x21, #0x68]
100a6165c:     	str	xzr, [x21, #0x60]
100a61660:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a61664:     	ldr	x8, [x8, #0x388]
100a61668:     	str	x8, [sp, #0xb0]
100a6166c:     	mov	w1, #0x137              ; =311
100a61670:     	b	0x100a616e0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1dc8>
100a61674:     	ldr	x8, [x26, #0x8]
100a61678:     	ldr	x8, [x8, #0x30]
100a6167c:     	mov	x0, x26
100a61680:     	blr	x8
100a61684:     	ldr	x8, [x21]
100a61688:     	subs	x8, x8, #0x1
100a6168c:     	str	x8, [x21]
100a61690:     	b.ne	0x100a614d4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1bbc>
100a61694:     	ldr	x8, [x21, #0x8]
100a61698:     	ldr	x8, [x8, #0x30]
100a6169c:     	mov	x0, x21
100a616a0:     	blr	x8
100a616a4:     	ldr	x8, [sp, #0xb8]
100a616a8:     	cbnz	x8, 0x100a614dc <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1bc4>
100a616ac:     	mov	x15, #0x0               ; =0
100a616b0:     	str	wzr, [sp, #0x9c]
100a616b4:     	ldr	x21, [sp, #0xd8]
100a616b8:     	ldr	q0, [x21, #0x60]
100a616bc:     	stur	q0, [x29, #-0xa0]
100a616c0:     	ldr	x8, [x21, #0x70]
100a616c4:     	stur	x8, [x29, #-0x90]
100a616c8:     	stp	xzr, xzr, [x21, #0x68]
100a616cc:     	str	xzr, [x21, #0x60]
100a616d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a616d4:     	ldr	x8, [x8, #0x388]
100a616d8:     	str	x8, [sp, #0xb0]
100a616dc:     	mov	w1, #0x139              ; =313
100a616e0:     	ldp	x10, x23, [sp, #0x78]
100a616e4:     	ldp	x27, x9, [sp, #0x88]
100a616e8:     	ldp	x11, x24, [sp, #0x68]
100a616ec:     	mov	x12, x25
100a616f0:     	ldr	x22, [sp, #0xa8]
100a616f4:     	ldp	x14, x16, [sp, #0xc0]
100a616f8:     	b	0x100a5fbc8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x2b0>
100a616fc:     	ldr	x9, [sp, #0xd8]
100a61700:     	ldr	q0, [x9, #0x60]
100a61704:     	stur	q0, [x29, #-0xa0]
100a61708:     	ldr	x8, [x9, #0x70]
100a6170c:     	stur	x8, [x29, #-0x90]
100a61710:     	stp	xzr, xzr, [x9, #0x68]
100a61714:     	str	xzr, [x9, #0x60]
100a61718:     	ldr	x8, [x21]
100a6171c:     	subs	x8, x8, #0x1
100a61720:     	str	x8, [x21]
100a61724:     	b.ne	0x100a61738 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1e20>
100a61728:     	ldr	x8, [x21, #0x8]
100a6172c:     	ldr	x8, [x8, #0x30]
100a61730:     	mov	x0, x21
100a61734:     	blr	x8
100a61738:     	ldr	x8, [x20]
100a6173c:     	subs	x8, x8, #0x1
100a61740:     	str	x8, [x20]
100a61744:     	b.ne	0x100a61758 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1e40>
100a61748:     	ldr	x8, [x20, #0x8]
100a6174c:     	ldr	x8, [x8, #0x30]
100a61750:     	mov	x0, x20
100a61754:     	blr	x8
100a61758:     	str	wzr, [sp, #0x9c]
100a6175c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a61760:     	ldr	x8, [x8, #0x388]
100a61764:     	str	x8, [sp, #0xb0]
100a61768:     	mov	w1, #0x13d              ; =317
100a6176c:     	b	0x100a617d4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1ebc>
100a61770:     	ldr	x8, [x21, #0x8]
100a61774:     	ldr	x8, [x8, #0x30]
100a61778:     	mov	x0, x21
100a6177c:     	blr	x8
100a61780:     	ldr	x8, [x20]
100a61784:     	subs	x8, x8, #0x1
100a61788:     	str	x8, [x20]
100a6178c:     	b.ne	0x100a615ec <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x1cd4>
100a61790:     	ldr	x8, [x20, #0x8]
100a61794:     	ldr	x8, [x8, #0x30]
100a61798:     	mov	x0, x20
100a6179c:     	blr	x8
100a617a0:     	cbnz	x26, 0x100a61294 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x197c>
100a617a4:     	str	wzr, [sp, #0x9c]
100a617a8:     	ldr	x21, [sp, #0xd8]
100a617ac:     	ldr	q0, [x21, #0x60]
100a617b0:     	stur	q0, [x29, #-0xa0]
100a617b4:     	ldr	x8, [x21, #0x70]
100a617b8:     	stur	x8, [x29, #-0x90]
100a617bc:     	stp	xzr, xzr, [x21, #0x68]
100a617c0:     	str	xzr, [x21, #0x60]
100a617c4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a617c8:     	ldr	x8, [x8, #0x388]
100a617cc:     	str	x8, [sp, #0xb0]
100a617d0:     	mov	w1, #0x13a              ; =314
100a617d4:     	ldp	x10, x23, [sp, #0x78]
100a617d8:     	ldp	x27, x9, [sp, #0x88]
100a617dc:     	ldp	x11, x24, [sp, #0x68]
100a617e0:     	mov	x12, x25
100a617e4:     	ldr	x22, [sp, #0xa8]
100a617e8:     	ldp	x14, x16, [sp, #0xc0]
100a617ec:     	ldr	x15, [sp, #0xb8]
100a617f0:     	b	0x100a5fbc8 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview+0x2b0>

0000000100a617f4 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post>:
100a617f4:     	sub	sp, sp, #0xa0
100a617f8:     	stp	x26, x25, [sp, #0x50]
100a617fc:     	stp	x24, x23, [sp, #0x60]
100a61800:     	stp	x22, x21, [sp, #0x70]
100a61804:     	stp	x20, x19, [sp, #0x80]
100a61808:     	stp	x29, x30, [sp, #0x90]
100a6180c:     	add	x29, sp, #0x90
100a61810:     	mov	x22, x0
100a61814:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a61818:     	ldr	x8, [x8, #0x10]
100a6181c:     	ldr	x8, [x8]
100a61820:     	str	x8, [sp, #0x48]
100a61824:     	ldp	x21, x20, [x2]
100a61828:     	ldr	x19, [x2, #0x10]
100a6182c:     	adrp	x26, 0x10260f000 <__MergedGlobals.122+0x600>
100a61830:     	ldr	x23, [x26, #0xe40]
100a61834:     	cbz	x23, 0x100a61874 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x80>
100a61838:     	ldr	x8, [x23]
100a6183c:     	cmp	x8, #0x2
100a61840:     	b.lt	0x100a61850 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x5c>
100a61844:     	sub	x8, x8, #0x1
100a61848:     	str	x8, [x23]
100a6184c:     	b	0x100a61874 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x80>
100a61850:     	ldr	x9, [x23, #0x10]
100a61854:     	cbz	x9, 0x100a6189c <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0xa8>
100a61858:     	subs	x8, x8, #0x1
100a6185c:     	str	x8, [x23]
100a61860:     	b.ne	0x100a61874 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x80>
100a61864:     	ldr	x8, [x23, #0x8]
100a61868:     	ldr	x8, [x8, #0x30]
100a6186c:     	mov	x0, x23
100a61870:     	blr	x8
100a61874:     	adrp	x24, 0x10260f000 <__MergedGlobals.122+0x600>
100a61878:     	add	x24, x24, #0xd70
100a6187c:     	ldr	x1, [x24]
100a61880:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a61884:     	ldr	x2, [x8, #0xc10]
100a61888:     	mov	x0, x22
100a6188c:     	mov	w3, #0x18               ; =24
100a61890:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a61894:     	mov	x23, x0
100a61898:     	str	x0, [x24, #0xd0]
100a6189c:     	ldr	x9, [x22, #0x38]
100a618a0:     	add	x10, x23, #0x58
100a618a4:     	ldr	x8, [x9, #0x8]
100a618a8:     	str	x8, [x23, #0x88]
100a618ac:     	str	x10, [x9, #0x8]
100a618b0:     	cbz	x8, 0x100a618fc <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x108>
100a618b4:     	ldrb	w9, [x8, #0x45]
100a618b8:     	cmp	w9, #0x1
100a618bc:     	b.eq	0x100a618dc <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0xe8>
100a618c0:     	ldr	x9, [x8, #0x38]
100a618c4:     	ldr	x10, [x8, #0x20]
100a618c8:     	ldrsw	x11, [x10, #0xa8]
100a618cc:     	add	x10, x10, x11, lsl #1
100a618d0:     	add	x10, x10, #0xb8
100a618d4:     	cmp	x9, x10
100a618d8:     	b.lo	0x100a618fc <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x108>
100a618dc:     	ldr	x9, [x23, #0x80]
100a618e0:     	cbz	x9, 0x100a618fc <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x108>
100a618e4:     	ldr	x8, [x8, #0x28]
100a618e8:     	str	x8, [x9, #0x10]
100a618ec:     	cbz	x8, 0x100a618fc <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x108>
100a618f0:     	ldr	x9, [x8]
100a618f4:     	add	x9, x9, #0x1
100a618f8:     	str	x9, [x8]
100a618fc:     	str	wzr, [x23, #0x40]
100a61900:     	ldr	x8, [x23]
100a61904:     	add	x8, x8, #0x1
100a61908:     	str	x8, [x23]
100a6190c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a61910:     	ldr	x1, [x8, #0x300]
100a61914:     	mov	x0, x19
100a61918:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100a6191c:     	cmp	w0, #0x1
100a61920:     	b.eq	0x100a6194c <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x158>
100a61924:     	cmn	w0, #0x1
100a61928:     	b.ne	0x100a61990 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x19c>
100a6192c:     	ldr	q0, [x22, #0x60]
100a61930:     	str	q0, [sp, #0x20]
100a61934:     	ldr	x24, [x22, #0x70]
100a61938:     	str	xzr, [x22, #0x70]
100a6193c:     	mov	w1, #0x145              ; =325
100a61940:     	stp	xzr, xzr, [x22, #0x60]
100a61944:     	cbnz	x24, 0x100a61d14 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x520>
100a61948:     	b	0x100a61d90 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x59c>
100a6194c:     	mov	w8, #0x146              ; =326
100a61950:     	str	w8, [x23, #0x28]
100a61954:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a61958:     	ldr	x2, [x8, #0x308]
100a6195c:     	mov	x0, x22
100a61960:     	mov	x1, x21
100a61964:     	mov	x3, x20
100a61968:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a6196c:     	cbnz	x0, 0x100a61a78 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x284>
100a61970:     	ldr	q0, [x22, #0x60]
100a61974:     	str	q0, [sp, #0x20]
100a61978:     	ldr	x24, [x22, #0x70]
100a6197c:     	str	xzr, [x22, #0x70]
100a61980:     	mov	w1, #0x146              ; =326
100a61984:     	stp	xzr, xzr, [x22, #0x60]
100a61988:     	cbnz	x24, 0x100a61d14 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x520>
100a6198c:     	b	0x100a61d90 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x59c>
100a61990:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a61994:     	ldr	x1, [x8, #0x310]
100a61998:     	mov	x0, x19
100a6199c:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100a619a0:     	cmp	w0, #0x1
100a619a4:     	b.eq	0x100a619d0 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x1dc>
100a619a8:     	cmn	w0, #0x1
100a619ac:     	b.ne	0x100a61a14 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x220>
100a619b0:     	ldr	q0, [x22, #0x60]
100a619b4:     	str	q0, [sp, #0x20]
100a619b8:     	ldr	x24, [x22, #0x70]
100a619bc:     	str	xzr, [x22, #0x70]
100a619c0:     	mov	w1, #0x147              ; =327
100a619c4:     	stp	xzr, xzr, [x22, #0x60]
100a619c8:     	cbnz	x24, 0x100a61d14 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x520>
100a619cc:     	b	0x100a61d90 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x59c>
100a619d0:     	mov	w8, #0x148              ; =328
100a619d4:     	str	w8, [x23, #0x28]
100a619d8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a619dc:     	ldr	x2, [x8, #0x318]
100a619e0:     	mov	x0, x22
100a619e4:     	mov	x1, x21
100a619e8:     	mov	x3, x20
100a619ec:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a619f0:     	cbnz	x0, 0x100a61a78 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x284>
100a619f4:     	ldr	q0, [x22, #0x60]
100a619f8:     	str	q0, [sp, #0x20]
100a619fc:     	ldr	x24, [x22, #0x70]
100a61a00:     	str	xzr, [x22, #0x70]
100a61a04:     	mov	w1, #0x148              ; =328
100a61a08:     	stp	xzr, xzr, [x22, #0x60]
100a61a0c:     	cbnz	x24, 0x100a61d14 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x520>
100a61a10:     	b	0x100a61d90 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x59c>
100a61a14:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a61a18:     	ldr	x1, [x8, #0x320]
100a61a1c:     	mov	x0, x19
100a61a20:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100a61a24:     	cmp	w0, #0x1
100a61a28:     	b.eq	0x100a61a54 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x260>
100a61a2c:     	cmn	w0, #0x1
100a61a30:     	b.ne	0x100a61b18 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x324>
100a61a34:     	ldr	q0, [x22, #0x60]
100a61a38:     	str	q0, [sp, #0x20]
100a61a3c:     	ldr	x24, [x22, #0x70]
100a61a40:     	str	xzr, [x22, #0x70]
100a61a44:     	mov	w1, #0x149              ; =329
100a61a48:     	stp	xzr, xzr, [x22, #0x60]
100a61a4c:     	cbnz	x24, 0x100a61d14 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x520>
100a61a50:     	b	0x100a61d90 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x59c>
100a61a54:     	mov	w8, #0x14a              ; =330
100a61a58:     	str	w8, [x23, #0x28]
100a61a5c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a61a60:     	ldr	x2, [x8, #0x328]
100a61a64:     	mov	x0, x22
100a61a68:     	mov	x1, x21
100a61a6c:     	mov	x3, x20
100a61a70:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a61a74:     	cbz	x0, 0x100a61b6c <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x378>
100a61a78:     	mov	x24, x0
100a61a7c:     	ldr	x8, [x22, #0x38]
100a61a80:     	ldr	x9, [x8, #0x8]
100a61a84:     	ldp	x22, x9, [x9, #0x28]
100a61a88:     	str	x9, [x8, #0x8]
100a61a8c:     	mov	w8, #-0x1               ; =-1
100a61a90:     	str	w8, [x22, #0x40]
100a61a94:     	ldr	x0, [x22, #0x10]
100a61a98:     	cbz	x0, 0x100a61ab0 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x2bc>
100a61a9c:     	str	xzr, [x22, #0x10]
100a61aa0:     	ldr	x8, [x0]
100a61aa4:     	subs	x8, x8, #0x1
100a61aa8:     	str	x8, [x0]
100a61aac:     	b.eq	0x100a61af8 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x304>
100a61ab0:     	ldr	x8, [x22]
100a61ab4:     	subs	x8, x8, #0x1
100a61ab8:     	str	x8, [x22]
100a61abc:     	b.ne	0x100a61ad0 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x2dc>
100a61ac0:     	ldr	x8, [x22, #0x8]
100a61ac4:     	ldr	x8, [x8, #0x30]
100a61ac8:     	mov	x0, x22
100a61acc:     	blr	x8
100a61ad0:     	str	xzr, [x22, #0x88]
100a61ad4:     	ldr	x8, [x21]
100a61ad8:     	subs	x8, x8, #0x1
100a61adc:     	str	x8, [x21]
100a61ae0:     	b.eq	0x100a61f94 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x7a0>
100a61ae4:     	ldr	x8, [x20]
100a61ae8:     	subs	x8, x8, #0x1
100a61aec:     	str	x8, [x20]
100a61af0:     	b.ne	0x100a61fc4 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x7d0>
100a61af4:     	b	0x100a61fb4 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x7c0>
100a61af8:     	ldr	x8, [x0, #0x8]
100a61afc:     	ldr	x8, [x8, #0x30]
100a61b00:     	blr	x8
100a61b04:     	ldr	x8, [x22]
100a61b08:     	subs	x8, x8, #0x1
100a61b0c:     	str	x8, [x22]
100a61b10:     	b.ne	0x100a61ad0 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x2dc>
100a61b14:     	b	0x100a61ac0 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x2cc>
100a61b18:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a61b1c:     	ldr	x0, [x0, #0x3a0]
100a61b20:     	cmp	x19, x0
100a61b24:     	b.eq	0x100a61be8 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x3f4>
100a61b28:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a61b2c:     	ldr	x8, [x8, #0x380]
100a61b30:     	cmp	x19, x8
100a61b34:     	b.eq	0x100a61bdc <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x3e8>
100a61b38:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a61b3c:     	ldr	x8, [x8, #0x388]
100a61b40:     	cmp	x19, x8
100a61b44:     	b.eq	0x100a61bdc <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x3e8>
100a61b48:     	ldr	x8, [x19, #0x8]
100a61b4c:     	ldr	x9, [x8, #0x60]
100a61b50:     	cbz	x9, 0x100a61b8c <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x398>
100a61b54:     	ldr	x9, [x9, #0x48]
100a61b58:     	cbz	x9, 0x100a61b8c <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x398>
100a61b5c:     	mov	x0, x19
100a61b60:     	blr	x9
100a61b64:     	sxtw	x8, w0
100a61b68:     	b	0x100a61bcc <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x3d8>
100a61b6c:     	ldr	q0, [x22, #0x60]
100a61b70:     	str	q0, [sp, #0x20]
100a61b74:     	ldr	x24, [x22, #0x70]
100a61b78:     	str	xzr, [x22, #0x70]
100a61b7c:     	mov	w1, #0x14a              ; =330
100a61b80:     	stp	xzr, xzr, [x22, #0x60]
100a61b84:     	cbnz	x24, 0x100a61d14 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x520>
100a61b88:     	b	0x100a61d90 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x59c>
100a61b8c:     	ldr	x9, [x8, #0x70]
100a61b90:     	cbz	x9, 0x100a61ba8 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x3b4>
100a61b94:     	ldr	x9, [x9]
100a61b98:     	cbz	x9, 0x100a61ba8 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x3b4>
100a61b9c:     	mov	x0, x19
100a61ba0:     	blr	x9
100a61ba4:     	b	0x100a61bc8 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x3d4>
100a61ba8:     	ldr	x8, [x8, #0x68]
100a61bac:     	mov	x0, x19
100a61bb0:     	cbz	x8, 0x100a61be8 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x3f4>
100a61bb4:     	ldr	x8, [x8]
100a61bb8:     	mov	x0, x19
100a61bbc:     	cbz	x8, 0x100a61be8 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x3f4>
100a61bc0:     	mov	x0, x19
100a61bc4:     	blr	x8
100a61bc8:     	mov	x8, x0
100a61bcc:     	mov	x0, x19
100a61bd0:     	cmp	x8, #0x0
100a61bd4:     	b.gt	0x100a61be8 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x3f4>
100a61bd8:     	cbnz	x8, 0x100a61cf8 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x504>
100a61bdc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a61be0:     	add	x8, x8, #0xf78
100a61be4:     	ldr	x0, [x8, #0x48]
100a61be8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a61bec:     	cbz	x0, 0x100a61cf8 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x504>
100a61bf0:     	mov	x25, x0
100a61bf4:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
100a61bf8:     	ldr	x2, [x8, #0xf48]
100a61bfc:     	mov	x0, x22
100a61c00:     	mov	x1, x25
100a61c04:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a61c08:     	mov	x24, x0
100a61c0c:     	ldr	x8, [x25]
100a61c10:     	subs	x8, x8, #0x1
100a61c14:     	str	x8, [x25]
100a61c18:     	b.ne	0x100a61c2c <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x438>
100a61c1c:     	ldr	x8, [x25, #0x8]
100a61c20:     	ldr	x8, [x8, #0x30]
100a61c24:     	mov	x0, x25
100a61c28:     	blr	x8
100a61c2c:     	cbz	x24, 0x100a61cf8 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x504>
100a61c30:     	mov	w8, #0x14b              ; =331
100a61c34:     	str	w8, [x23, #0x28]
100a61c38:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a61c3c:     	ldr	x2, [x8, #0x330]
100a61c40:     	mov	x0, x22
100a61c44:     	mov	x1, x24
100a61c48:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a61c4c:     	mov	x25, x0
100a61c50:     	ldr	x8, [x24]
100a61c54:     	subs	x8, x8, #0x1
100a61c58:     	str	x8, [x24]
100a61c5c:     	b.ne	0x100a61c70 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x47c>
100a61c60:     	ldr	x8, [x24, #0x8]
100a61c64:     	ldr	x8, [x8, #0x30]
100a61c68:     	mov	x0, x24
100a61c6c:     	blr	x8
100a61c70:     	cbz	x25, 0x100a61cf8 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x504>
100a61c74:     	mov	x0, x25
100a61c78:     	bl	0x100a51378 <_CHECK_IF_TRUE>
100a61c7c:     	cmn	w0, #0x1
100a61c80:     	b.eq	0x100a61d54 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x560>
100a61c84:     	ldr	x8, [x25]
100a61c88:     	subs	x8, x8, #0x1
100a61c8c:     	str	x8, [x25]
100a61c90:     	b.ne	0x100a61cac <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x4b8>
100a61c94:     	ldr	x8, [x25, #0x8]
100a61c98:     	ldr	x8, [x8, #0x30]
100a61c9c:     	mov	x24, x0
100a61ca0:     	mov	x0, x25
100a61ca4:     	blr	x8
100a61ca8:     	mov	x0, x24
100a61cac:     	cbz	w0, 0x100a61f68 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x774>
100a61cb0:     	mov	w8, #0x14c              ; =332
100a61cb4:     	str	w8, [x23, #0x28]
100a61cb8:     	stp	x20, x19, [sp, #0x38]
100a61cbc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a61cc0:     	ldr	x2, [x8, #0x338]
100a61cc4:     	add	x3, sp, #0x38
100a61cc8:     	mov	x0, x22
100a61ccc:     	mov	x1, x21
100a61cd0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a61cd4:     	cbnz	x0, 0x100a61a78 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x284>
100a61cd8:     	ldr	q0, [x22, #0x60]
100a61cdc:     	str	q0, [sp, #0x20]
100a61ce0:     	ldr	x24, [x22, #0x70]
100a61ce4:     	str	xzr, [x22, #0x70]
100a61ce8:     	mov	w1, #0x14c              ; =332
100a61cec:     	stp	xzr, xzr, [x22, #0x60]
100a61cf0:     	cbnz	x24, 0x100a61d14 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x520>
100a61cf4:     	b	0x100a61d90 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x59c>
100a61cf8:     	ldr	q0, [x22, #0x60]
100a61cfc:     	str	q0, [sp, #0x20]
100a61d00:     	ldr	x24, [x22, #0x70]
100a61d04:     	str	xzr, [x22, #0x70]
100a61d08:     	mov	w1, #0x14b              ; =331
100a61d0c:     	stp	xzr, xzr, [x22, #0x60]
100a61d10:     	cbz	x24, 0x100a61d90 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x59c>
100a61d14:     	ldr	x8, [x24, #0x18]
100a61d18:     	cmp	x8, x23
100a61d1c:     	b.eq	0x100a61d4c <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x558>
100a61d20:     	mov	x0, x23
100a61d24:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a61d28:     	mov	x25, x0
100a61d2c:     	str	x24, [x0, #0x10]
100a61d30:     	ldr	x8, [x24]
100a61d34:     	cbnz	x8, 0x100a61d9c <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x5a8>
100a61d38:     	ldr	x8, [x24, #0x8]
100a61d3c:     	ldr	x8, [x8, #0x30]
100a61d40:     	mov	x0, x24
100a61d44:     	blr	x8
100a61d48:     	b	0x100a61d9c <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x5a8>
100a61d4c:     	mov	x25, x24
100a61d50:     	b	0x100a61d9c <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x5a8>
100a61d54:     	ldr	q0, [x22, #0x60]
100a61d58:     	str	q0, [sp, #0x20]
100a61d5c:     	ldr	x24, [x22, #0x70]
100a61d60:     	stp	xzr, xzr, [x22, #0x68]
100a61d64:     	str	xzr, [x22, #0x60]
100a61d68:     	ldr	x8, [x25]
100a61d6c:     	subs	x8, x8, #0x1
100a61d70:     	str	x8, [x25]
100a61d74:     	b.ne	0x100a61d88 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x594>
100a61d78:     	ldr	x8, [x25, #0x8]
100a61d7c:     	ldr	x8, [x8, #0x30]
100a61d80:     	mov	x0, x25
100a61d84:     	blr	x8
100a61d88:     	mov	w1, #0x14b              ; =331
100a61d8c:     	cbnz	x24, 0x100a61d14 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x520>
100a61d90:     	mov	x0, x23
100a61d94:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a61d98:     	mov	x25, x0
100a61d9c:     	stp	x20, x19, [sp, #0x8]
100a61da0:     	str	x21, [sp]
100a61da4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a61da8:     	add	x1, x1, #0x97d
100a61dac:     	mov	x0, x23
100a61db0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a61db4:     	ldr	x0, [x26, #0xe40]
100a61db8:     	cmp	x23, x0
100a61dbc:     	b.ne	0x100a61de0 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x5ec>
100a61dc0:     	ldr	x8, [x0]
100a61dc4:     	subs	x8, x8, #0x1
100a61dc8:     	str	x8, [x0]
100a61dcc:     	b.ne	0x100a61ddc <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x5e8>
100a61dd0:     	ldr	x8, [x0, #0x8]
100a61dd4:     	ldr	x8, [x8, #0x30]
100a61dd8:     	blr	x8
100a61ddc:     	str	xzr, [x26, #0xe40]
100a61de0:     	ldr	x8, [x22, #0x38]
100a61de4:     	ldr	x9, [x8, #0x8]
100a61de8:     	ldp	x23, x9, [x9, #0x28]
100a61dec:     	str	x9, [x8, #0x8]
100a61df0:     	mov	w8, #-0x1               ; =-1
100a61df4:     	str	w8, [x23, #0x40]
100a61df8:     	ldr	x0, [x23, #0x10]
100a61dfc:     	cbz	x0, 0x100a61e14 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x620>
100a61e00:     	str	xzr, [x23, #0x10]
100a61e04:     	ldr	x8, [x0]
100a61e08:     	subs	x8, x8, #0x1
100a61e0c:     	str	x8, [x0]
100a61e10:     	b.eq	0x100a61e74 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x680>
100a61e14:     	ldr	x8, [x23]
100a61e18:     	subs	x8, x8, #0x1
100a61e1c:     	str	x8, [x23]
100a61e20:     	b.eq	0x100a61e90 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x69c>
100a61e24:     	str	xzr, [x23, #0x88]
100a61e28:     	ldr	x8, [x21]
100a61e2c:     	subs	x8, x8, #0x1
100a61e30:     	str	x8, [x21]
100a61e34:     	b.eq	0x100a61eb4 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x6c0>
100a61e38:     	ldr	x8, [x20]
100a61e3c:     	subs	x8, x8, #0x1
100a61e40:     	str	x8, [x20]
100a61e44:     	b.eq	0x100a61ed4 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x6e0>
100a61e48:     	ldr	x8, [x19]
100a61e4c:     	subs	x8, x8, #0x1
100a61e50:     	str	x8, [x19]
100a61e54:     	b.eq	0x100a61ef4 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x700>
100a61e58:     	ldp	x0, x20, [x22, #0x60]
100a61e5c:     	ldr	x19, [x22, #0x70]
100a61e60:     	ldr	q0, [sp, #0x20]
100a61e64:     	str	q0, [x22, #0x60]
100a61e68:     	str	x25, [x22, #0x70]
100a61e6c:     	cbnz	x0, 0x100a61f1c <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x728>
100a61e70:     	b	0x100a61f38 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x744>
100a61e74:     	ldr	x8, [x0, #0x8]
100a61e78:     	ldr	x8, [x8, #0x30]
100a61e7c:     	blr	x8
100a61e80:     	ldr	x8, [x23]
100a61e84:     	subs	x8, x8, #0x1
100a61e88:     	str	x8, [x23]
100a61e8c:     	b.ne	0x100a61e24 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x630>
100a61e90:     	ldr	x8, [x23, #0x8]
100a61e94:     	ldr	x8, [x8, #0x30]
100a61e98:     	mov	x0, x23
100a61e9c:     	blr	x8
100a61ea0:     	str	xzr, [x23, #0x88]
100a61ea4:     	ldr	x8, [x21]
100a61ea8:     	subs	x8, x8, #0x1
100a61eac:     	str	x8, [x21]
100a61eb0:     	b.ne	0x100a61e38 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x644>
100a61eb4:     	ldr	x8, [x21, #0x8]
100a61eb8:     	ldr	x8, [x8, #0x30]
100a61ebc:     	mov	x0, x21
100a61ec0:     	blr	x8
100a61ec4:     	ldr	x8, [x20]
100a61ec8:     	subs	x8, x8, #0x1
100a61ecc:     	str	x8, [x20]
100a61ed0:     	b.ne	0x100a61e48 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x654>
100a61ed4:     	ldr	x8, [x20, #0x8]
100a61ed8:     	ldr	x8, [x8, #0x30]
100a61edc:     	mov	x0, x20
100a61ee0:     	blr	x8
100a61ee4:     	ldr	x8, [x19]
100a61ee8:     	subs	x8, x8, #0x1
100a61eec:     	str	x8, [x19]
100a61ef0:     	b.ne	0x100a61e58 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x664>
100a61ef4:     	ldr	x8, [x19, #0x8]
100a61ef8:     	ldr	x8, [x8, #0x30]
100a61efc:     	mov	x0, x19
100a61f00:     	blr	x8
100a61f04:     	ldp	x0, x20, [x22, #0x60]
100a61f08:     	ldr	x19, [x22, #0x70]
100a61f0c:     	ldr	q0, [sp, #0x20]
100a61f10:     	str	q0, [x22, #0x60]
100a61f14:     	str	x25, [x22, #0x70]
100a61f18:     	cbz	x0, 0x100a61f38 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x744>
100a61f1c:     	ldr	x8, [x0]
100a61f20:     	subs	x8, x8, #0x1
100a61f24:     	str	x8, [x0]
100a61f28:     	b.ne	0x100a61f38 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x744>
100a61f2c:     	ldr	x8, [x0, #0x8]
100a61f30:     	ldr	x8, [x8, #0x30]
100a61f34:     	blr	x8
100a61f38:     	cbz	x20, 0x100a61f5c <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x768>
100a61f3c:     	ldr	x8, [x20]
100a61f40:     	subs	x8, x8, #0x1
100a61f44:     	str	x8, [x20]
100a61f48:     	b.ne	0x100a61f5c <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x768>
100a61f4c:     	ldr	x8, [x20, #0x8]
100a61f50:     	ldr	x8, [x8, #0x30]
100a61f54:     	mov	x0, x20
100a61f58:     	blr	x8
100a61f5c:     	mov	x24, #0x0               ; =0
100a61f60:     	cbnz	x19, 0x100a61fc4 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x7d0>
100a61f64:     	b	0x100a61fe4 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x7f0>
100a61f68:     	ldr	x0, [x22, #0x38]
100a61f6c:     	bl	0x100a4fbec <_popFrameStack>
100a61f70:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a61f74:     	ldr	x24, [x24, #0x388]
100a61f78:     	ldr	x8, [x24]
100a61f7c:     	add	x8, x8, #0x1
100a61f80:     	str	x8, [x24]
100a61f84:     	ldr	x8, [x21]
100a61f88:     	subs	x8, x8, #0x1
100a61f8c:     	str	x8, [x21]
100a61f90:     	b.ne	0x100a61ae4 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x2f0>
100a61f94:     	ldr	x8, [x21, #0x8]
100a61f98:     	ldr	x8, [x8, #0x30]
100a61f9c:     	mov	x0, x21
100a61fa0:     	blr	x8
100a61fa4:     	ldr	x8, [x20]
100a61fa8:     	subs	x8, x8, #0x1
100a61fac:     	str	x8, [x20]
100a61fb0:     	b.ne	0x100a61fc4 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x7d0>
100a61fb4:     	ldr	x8, [x20, #0x8]
100a61fb8:     	ldr	x8, [x8, #0x30]
100a61fbc:     	mov	x0, x20
100a61fc0:     	blr	x8
100a61fc4:     	ldr	x8, [x19]
100a61fc8:     	subs	x8, x8, #0x1
100a61fcc:     	str	x8, [x19]
100a61fd0:     	b.ne	0x100a61fe4 <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x7f0>
100a61fd4:     	ldr	x8, [x19, #0x8]
100a61fd8:     	ldr	x8, [x8, #0x30]
100a61fdc:     	mov	x0, x19
100a61fe0:     	blr	x8
100a61fe4:     	ldr	x8, [sp, #0x48]
100a61fe8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a61fec:     	ldr	x9, [x9, #0x10]
100a61ff0:     	ldr	x9, [x9]
100a61ff4:     	cmp	x9, x8
100a61ff8:     	b.ne	0x100a6201c <_impl_backend$services$desktop_bridge_route_service$$$function__16_handle_post+0x828>
100a61ffc:     	mov	x0, x24
100a62000:     	ldp	x29, x30, [sp, #0x90]
100a62004:     	ldp	x20, x19, [sp, #0x80]
100a62008:     	ldp	x22, x21, [sp, #0x70]
100a6200c:     	ldp	x24, x23, [sp, #0x60]
100a62010:     	ldp	x26, x25, [sp, #0x50]
100a62014:     	add	sp, sp, #0xa0
100a62018:     	ret
100a6201c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001024b11d8 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__.cold.1>:
1024b11d8:     	stp	x29, x30, [sp, #-0x10]!
1024b11dc:     	mov	x29, sp
1024b11e0:     	bl	0x100a620ec <_OUTLINED_FUNCTION_11>
1024b11e4:     	mov	w0, #0x1                ; =1
1024b11e8:     	bl	0x102592f4c <dyld_stub_binder+0x102592f4c>

00000001024b1200 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda.cold.1>:
1024b1200:     	stp	x20, x19, [sp, #-0x20]!
1024b1204:     	stp	x29, x30, [sp, #0x10]
1024b1208:     	add	x29, sp, #0x10
1024b120c:     	mov	x19, x2
1024b1210:     	adrp	x8, 0x10260f000 <__MergedGlobals.122+0x600>
1024b1214:     	ldr	x2, [x8, #0xec0]
1024b1218:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1024b121c:     	bl	0x100a62100 <_OUTLINED_FUNCTION_13>
1024b1220:     	str	x8, [x19]
1024b1224:     	b.ne	0x1024b1230 <_impl_backend$services$desktop_bridge_route_service$$$function__1___init__$$$function__3_lambda.cold.1+0x30>
1024b1228:     	ldr	x8, [x19, #0x8]
1024b122c:     	bl	0x100a6207c <_OUTLINED_FUNCTION_4>
1024b1230:     	ldp	x29, x30, [sp, #0x10]
1024b1234:     	ldp	x20, x19, [sp], #0x20
1024b1238:     	ret

00000001024b126c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.1>:
1024b126c:     	sub	sp, sp, #0x50
1024b1270:     	stp	x24, x23, [sp, #0x10]
1024b1274:     	stp	x22, x21, [sp, #0x20]
1024b1278:     	stp	x20, x19, [sp, #0x30]
1024b127c:     	stp	x29, x30, [sp, #0x40]
1024b1280:     	add	x29, sp, #0x40
1024b1284:     	mov	x21, x2
1024b1288:     	mov	x19, x1
1024b128c:     	mov	x20, x0
1024b1290:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024b1294:     	add	x8, x8, #0x390
1024b1298:     	ldr	x22, [x8]
1024b129c:     	adrp	x24, 0x10260f000 <__MergedGlobals.122+0x600>
1024b12a0:     	ldr	x23, [x24, #0xf68]
1024b12a4:     	ldr	x2, [x23, #0x18]
1024b12a8:     	cmn	x2, #0x1
1024b12ac:     	b.ne	0x1024b12c8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.1+0x5c>
1024b12b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b12b4:     	ldr	x8, [x8, #0x2c0]
1024b12b8:     	ldr	x8, [x8, #0x78]
1024b12bc:     	mov	x0, x23
1024b12c0:     	blr	x8
1024b12c4:     	mov	x2, x0
1024b12c8:     	ldr	x8, [x22, #0x20]
1024b12cc:     	ldrb	w8, [x8, #0xa]
1024b12d0:     	cbz	w8, 0x1024b130c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.1+0xa0>
1024b12d4:     	bl	0x100a62090 <_OUTLINED_FUNCTION_6>
1024b12d8:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024b12dc:     	ldr	x8, [sp, #0x8]
1024b12e0:     	cbz	x8, 0x1024b12f8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.1+0x8c>
1024b12e4:     	ldr	x8, [x8]
1024b12e8:     	str	x8, [x21]
1024b12ec:     	cbz	x8, 0x1024b12f8 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.1+0x8c>
1024b12f0:     	mov	w0, #0x0                ; =0
1024b12f4:     	b	0x1024b1304 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.1+0x98>
1024b12f8:     	ldr	x2, [x24, #0xf68]
1024b12fc:     	bl	0x100a620f4 <_OUTLINED_FUNCTION_12>
1024b1300:     	mov	w0, #0x1                ; =1
1024b1304:     	ldp	x29, x30, [sp, #0x40]
1024b1308:     	b	0x100a620b0 <_OUTLINED_FUNCTION_8>
1024b130c:     	bl	0x100a62090 <_OUTLINED_FUNCTION_6>
1024b1310:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024b1314:     	b	0x1024b12dc <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.1+0x70>

00000001024b1318 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.2>:
1024b1318:     	sub	sp, sp, #0x40
1024b131c:     	stp	x22, x21, [sp, #0x10]
1024b1320:     	stp	x20, x19, [sp, #0x20]
1024b1324:     	stp	x29, x30, [sp, #0x30]
1024b1328:     	add	x29, sp, #0x30
1024b132c:     	bl	0x100a6204c <_OUTLINED_FUNCTION_2>
1024b1330:     	cbz	x0, 0x1024b134c <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.2+0x34>
1024b1334:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b1338:     	ldr	x8, [x8, #0x198]
1024b133c:     	ldr	x1, [x8]
1024b1340:     	bl	0x100a5429c <_EXCEPTION_MATCH_BOOL_SINGLE>
1024b1344:     	cbz	w0, 0x1024b1370 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.2+0x58>
1024b1348:     	bl	0x100a62088 <_OUTLINED_FUNCTION_5>
1024b134c:     	bl	0x100a620c4 <_OUTLINED_FUNCTION_9>
1024b1350:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024b1354:     	add	x0, x0, #0xa98
1024b1358:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024b135c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b1360:     	ldr	x8, [x8, #0x1e8]
1024b1364:     	ldr	x8, [x8]
1024b1368:     	bl	0x100a62064 <_OUTLINED_FUNCTION_3>
1024b136c:     	b	0x1024b1374 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.2+0x5c>
1024b1370:     	bl	0x100a62020 <_OUTLINED_FUNCTION_0>
1024b1374:     	str	xzr, [x19]
1024b1378:     	ldp	x29, x30, [sp, #0x30]
1024b137c:     	b	0x100a6203c <_OUTLINED_FUNCTION_1>

00000001024b1380 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.3>:
1024b1380:     	sub	sp, sp, #0x40
1024b1384:     	stp	x22, x21, [sp, #0x10]
1024b1388:     	stp	x20, x19, [sp, #0x20]
1024b138c:     	stp	x29, x30, [sp, #0x30]
1024b1390:     	add	x29, sp, #0x30
1024b1394:     	bl	0x100a6204c <_OUTLINED_FUNCTION_2>
1024b1398:     	cbz	x0, 0x1024b13b4 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.3+0x34>
1024b139c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b13a0:     	ldr	x8, [x8, #0x198]
1024b13a4:     	ldr	x1, [x8]
1024b13a8:     	bl	0x100a5429c <_EXCEPTION_MATCH_BOOL_SINGLE>
1024b13ac:     	cbz	w0, 0x1024b13dc <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.3+0x5c>
1024b13b0:     	bl	0x100a62088 <_OUTLINED_FUNCTION_5>
1024b13b4:     	mov	w8, #0x2                ; =2
1024b13b8:     	stp	x8, xzr, [sp]
1024b13bc:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024b13c0:     	add	x0, x0, #0xa98
1024b13c4:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024b13c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b13cc:     	ldr	x8, [x8, #0x1e8]
1024b13d0:     	ldr	x8, [x8]
1024b13d4:     	bl	0x100a62064 <_OUTLINED_FUNCTION_3>
1024b13d8:     	b	0x1024b13e0 <_impl_backend$services$desktop_bridge_route_service$$$function__5__guess_mime_type.cold.3+0x60>
1024b13dc:     	bl	0x100a62020 <_OUTLINED_FUNCTION_0>
1024b13e0:     	str	xzr, [x19]
1024b13e4:     	ldp	x29, x30, [sp, #0x30]
1024b13e8:     	b	0x100a6203c <_OUTLINED_FUNCTION_1>

00000001024b14fc <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages.cold.1>:
1024b14fc:     	sub	sp, sp, #0x50
1024b1500:     	stp	x24, x23, [sp, #0x10]
1024b1504:     	stp	x22, x21, [sp, #0x20]
1024b1508:     	stp	x20, x19, [sp, #0x30]
1024b150c:     	stp	x29, x30, [sp, #0x40]
1024b1510:     	add	x29, sp, #0x40
1024b1514:     	mov	x21, x2
1024b1518:     	mov	x19, x1
1024b151c:     	mov	x20, x0
1024b1520:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024b1524:     	add	x8, x8, #0x390
1024b1528:     	ldr	x22, [x8]
1024b152c:     	adrp	x24, 0x102610000 <__MergedGlobals.103+0x340>
1024b1530:     	ldr	x23, [x24, #0xd8]
1024b1534:     	ldr	x2, [x23, #0x18]
1024b1538:     	cmn	x2, #0x1
1024b153c:     	b.ne	0x1024b1558 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages.cold.1+0x5c>
1024b1540:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b1544:     	ldr	x8, [x8, #0x2c0]
1024b1548:     	ldr	x8, [x8, #0x78]
1024b154c:     	mov	x0, x23
1024b1550:     	blr	x8
1024b1554:     	mov	x2, x0
1024b1558:     	ldr	x8, [x22, #0x20]
1024b155c:     	ldrb	w8, [x8, #0xa]
1024b1560:     	cbz	w8, 0x1024b159c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages.cold.1+0xa0>
1024b1564:     	bl	0x100a62090 <_OUTLINED_FUNCTION_6>
1024b1568:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024b156c:     	ldr	x8, [sp, #0x8]
1024b1570:     	cbz	x8, 0x1024b1588 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages.cold.1+0x8c>
1024b1574:     	ldr	x8, [x8]
1024b1578:     	str	x8, [x21]
1024b157c:     	cbz	x8, 0x1024b1588 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages.cold.1+0x8c>
1024b1580:     	mov	w0, #0x0                ; =0
1024b1584:     	b	0x1024b1594 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages.cold.1+0x98>
1024b1588:     	ldr	x2, [x24, #0xd8]
1024b158c:     	bl	0x100a620f4 <_OUTLINED_FUNCTION_12>
1024b1590:     	mov	w0, #0x1                ; =1
1024b1594:     	ldp	x29, x30, [sp, #0x40]
1024b1598:     	b	0x100a620b0 <_OUTLINED_FUNCTION_8>
1024b159c:     	bl	0x100a62090 <_OUTLINED_FUNCTION_6>
1024b15a0:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024b15a4:     	b	0x1024b156c <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages.cold.1+0x70>

00000001024b15a8 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages.cold.2>:
1024b15a8:     	stp	x20, x19, [sp, #-0x20]!
1024b15ac:     	stp	x29, x30, [sp, #0x10]
1024b15b0:     	add	x29, sp, #0x10
1024b15b4:     	mov	x20, x1
1024b15b8:     	mov	x19, x0
1024b15bc:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024b15c0:     	add	x0, x0, #0x981
1024b15c4:     	mov	x1, x19
1024b15c8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1024b15cc:     	bl	0x100a62100 <_OUTLINED_FUNCTION_13>
1024b15d0:     	str	x8, [x19]
1024b15d4:     	b.ne	0x1024b15e0 <_impl_backend$services$desktop_bridge_route_service$$$function__11__cleanup_stale_project_packages.cold.2+0x38>
1024b15d8:     	ldr	x8, [x20]
1024b15dc:     	bl	0x100a6207c <_OUTLINED_FUNCTION_4>
1024b15e0:     	ldp	x29, x30, [sp, #0x10]
1024b15e4:     	ldp	x20, x19, [sp], #0x20
1024b15e8:     	ret

00000001024b15ec <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package.cold.1>:
1024b15ec:     	sub	sp, sp, #0x40
1024b15f0:     	stp	x22, x21, [sp, #0x10]
1024b15f4:     	stp	x20, x19, [sp, #0x20]
1024b15f8:     	stp	x29, x30, [sp, #0x30]
1024b15fc:     	add	x29, sp, #0x30
1024b1600:     	bl	0x100a6204c <_OUTLINED_FUNCTION_2>
1024b1604:     	cbz	x0, 0x1024b1620 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package.cold.1+0x34>
1024b1608:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b160c:     	ldr	x8, [x8, #0x198]
1024b1610:     	ldr	x1, [x8]
1024b1614:     	bl	0x100a5429c <_EXCEPTION_MATCH_BOOL_SINGLE>
1024b1618:     	cbz	w0, 0x1024b1644 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package.cold.1+0x58>
1024b161c:     	bl	0x100a62088 <_OUTLINED_FUNCTION_5>
1024b1620:     	bl	0x100a620c4 <_OUTLINED_FUNCTION_9>
1024b1624:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024b1628:     	add	x0, x0, #0xa98
1024b162c:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024b1630:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b1634:     	ldr	x8, [x8, #0x1e8]
1024b1638:     	ldr	x8, [x8]
1024b163c:     	bl	0x100a62064 <_OUTLINED_FUNCTION_3>
1024b1640:     	b	0x1024b1648 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package.cold.1+0x5c>
1024b1644:     	bl	0x100a62020 <_OUTLINED_FUNCTION_0>
1024b1648:     	str	xzr, [x19]
1024b164c:     	ldp	x29, x30, [sp, #0x30]
1024b1650:     	b	0x100a6203c <_OUTLINED_FUNCTION_1>

00000001024b1654 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package.cold.2>:
1024b1654:     	sub	sp, sp, #0x40
1024b1658:     	stp	x22, x21, [sp, #0x10]
1024b165c:     	stp	x20, x19, [sp, #0x20]
1024b1660:     	stp	x29, x30, [sp, #0x30]
1024b1664:     	add	x29, sp, #0x30
1024b1668:     	bl	0x100a6204c <_OUTLINED_FUNCTION_2>
1024b166c:     	cbz	x0, 0x1024b1688 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package.cold.2+0x34>
1024b1670:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b1674:     	ldr	x8, [x8, #0x198]
1024b1678:     	ldr	x1, [x8]
1024b167c:     	bl	0x100a5429c <_EXCEPTION_MATCH_BOOL_SINGLE>
1024b1680:     	cbz	w0, 0x1024b16b0 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package.cold.2+0x5c>
1024b1684:     	bl	0x100a62088 <_OUTLINED_FUNCTION_5>
1024b1688:     	mov	w8, #0x2                ; =2
1024b168c:     	stp	x8, xzr, [sp]
1024b1690:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024b1694:     	add	x0, x0, #0xa98
1024b1698:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024b169c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b16a0:     	ldr	x8, [x8, #0x1e8]
1024b16a4:     	ldr	x8, [x8]
1024b16a8:     	bl	0x100a62064 <_OUTLINED_FUNCTION_3>
1024b16ac:     	b	0x1024b16b4 <_impl_backend$services$desktop_bridge_route_service$$$function__14__handle_discard_staged_project_package.cold.2+0x60>
1024b16b0:     	bl	0x100a62020 <_OUTLINED_FUNCTION_0>
1024b16b4:     	str	xzr, [x19]
1024b16b8:     	ldp	x29, x30, [sp, #0x30]
1024b16bc:     	b	0x100a6203c <_OUTLINED_FUNCTION_1>

00000001024b16c0 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview.cold.1>:
1024b16c0:     	sub	sp, sp, #0x40
1024b16c4:     	stp	x22, x21, [sp, #0x10]
1024b16c8:     	stp	x20, x19, [sp, #0x20]
1024b16cc:     	stp	x29, x30, [sp, #0x30]
1024b16d0:     	add	x29, sp, #0x30
1024b16d4:     	bl	0x100a6204c <_OUTLINED_FUNCTION_2>
1024b16d8:     	cbz	x0, 0x1024b16f4 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview.cold.1+0x34>
1024b16dc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b16e0:     	ldr	x8, [x8, #0x198]
1024b16e4:     	ldr	x1, [x8]
1024b16e8:     	bl	0x100a5429c <_EXCEPTION_MATCH_BOOL_SINGLE>
1024b16ec:     	cbz	w0, 0x1024b1718 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview.cold.1+0x58>
1024b16f0:     	bl	0x100a62088 <_OUTLINED_FUNCTION_5>
1024b16f4:     	bl	0x100a620c4 <_OUTLINED_FUNCTION_9>
1024b16f8:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024b16fc:     	add	x0, x0, #0xa98
1024b1700:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024b1704:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b1708:     	ldr	x8, [x8, #0x1e8]
1024b170c:     	ldr	x8, [x8]
1024b1710:     	bl	0x100a62064 <_OUTLINED_FUNCTION_3>
1024b1714:     	b	0x1024b171c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview.cold.1+0x5c>
1024b1718:     	bl	0x100a62020 <_OUTLINED_FUNCTION_0>
1024b171c:     	str	xzr, [x19]
1024b1720:     	ldp	x29, x30, [sp, #0x30]
1024b1724:     	b	0x100a6203c <_OUTLINED_FUNCTION_1>

00000001024b1728 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview.cold.2>:
1024b1728:     	sub	sp, sp, #0x40
1024b172c:     	stp	x22, x21, [sp, #0x10]
1024b1730:     	stp	x20, x19, [sp, #0x20]
1024b1734:     	stp	x29, x30, [sp, #0x30]
1024b1738:     	add	x29, sp, #0x30
1024b173c:     	bl	0x100a6204c <_OUTLINED_FUNCTION_2>
1024b1740:     	cbz	x0, 0x1024b175c <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview.cold.2+0x34>
1024b1744:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b1748:     	ldr	x8, [x8, #0x198]
1024b174c:     	ldr	x1, [x8]
1024b1750:     	bl	0x100a5429c <_EXCEPTION_MATCH_BOOL_SINGLE>
1024b1754:     	cbz	w0, 0x1024b1784 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview.cold.2+0x5c>
1024b1758:     	bl	0x100a62088 <_OUTLINED_FUNCTION_5>
1024b175c:     	mov	w8, #0x2                ; =2
1024b1760:     	stp	x8, xzr, [sp]
1024b1764:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024b1768:     	add	x0, x0, #0xa98
1024b176c:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024b1770:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b1774:     	ldr	x8, [x8, #0x1e8]
1024b1778:     	ldr	x8, [x8]
1024b177c:     	bl	0x100a62064 <_OUTLINED_FUNCTION_3>
1024b1780:     	b	0x1024b1788 <_impl_backend$services$desktop_bridge_route_service$$$function__15__handle_local_preview.cold.2+0x60>
1024b1784:     	bl	0x100a62020 <_OUTLINED_FUNCTION_0>
1024b1788:     	str	xzr, [x19]
1024b178c:     	ldp	x29, x30, [sp, #0x30]
1024b1790:     	b	0x100a6203c <_OUTLINED_FUNCTION_1>

