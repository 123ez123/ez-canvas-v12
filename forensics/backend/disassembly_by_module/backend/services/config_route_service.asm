; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.config_route_service
; NOT original source code.

000000010083423c <_impl_backend$services$config_route_service$$$function__1___init__>:
10083423c:     	sub	sp, sp, #0x70
100834240:     	stp	x26, x25, [sp, #0x20]
100834244:     	stp	x24, x23, [sp, #0x30]
100834248:     	stp	x22, x21, [sp, #0x40]
10083424c:     	stp	x20, x19, [sp, #0x50]
100834250:     	stp	x29, x30, [sp, #0x60]
100834254:     	add	x29, sp, #0x60
100834258:     	mov	x21, x0
10083425c:     	ldp	x20, x19, [x2]
100834260:     	adrp	x25, 0x102605000 <__MergedGlobals.78+0xd8>
100834264:     	ldr	x22, [x25, #0xdf8]
100834268:     	cbz	x22, 0x1008342a8 <_impl_backend$services$config_route_service$$$function__1___init__+0x6c>
10083426c:     	ldr	x8, [x22]
100834270:     	cmp	x8, #0x2
100834274:     	b.lt	0x100834284 <_impl_backend$services$config_route_service$$$function__1___init__+0x48>
100834278:     	sub	x8, x8, #0x1
10083427c:     	str	x8, [x22]
100834280:     	b	0x1008342a8 <_impl_backend$services$config_route_service$$$function__1___init__+0x6c>
100834284:     	ldr	x9, [x22, #0x10]
100834288:     	cbz	x9, 0x1008342d0 <_impl_backend$services$config_route_service$$$function__1___init__+0x94>
10083428c:     	subs	x8, x8, #0x1
100834290:     	str	x8, [x22]
100834294:     	b.ne	0x1008342a8 <_impl_backend$services$config_route_service$$$function__1___init__+0x6c>
100834298:     	ldr	x8, [x22, #0x8]
10083429c:     	ldr	x8, [x8, #0x30]
1008342a0:     	mov	x0, x22
1008342a4:     	blr	x8
1008342a8:     	adrp	x23, 0x102605000 <__MergedGlobals.78+0xd8>
1008342ac:     	add	x23, x23, #0xd90
1008342b0:     	ldr	x1, [x23]
1008342b4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1008342b8:     	ldr	x2, [x8, #0xb10]
1008342bc:     	mov	x0, x21
1008342c0:     	mov	w3, #0x10               ; =16
1008342c4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1008342c8:     	mov	x22, x0
1008342cc:     	str	x0, [x23, #0x68]
1008342d0:     	ldr	x9, [x21, #0x38]
1008342d4:     	add	x10, x22, #0x58
1008342d8:     	ldr	x8, [x9, #0x8]
1008342dc:     	str	x8, [x22, #0x88]
1008342e0:     	str	x10, [x9, #0x8]
1008342e4:     	cbz	x8, 0x100834330 <_impl_backend$services$config_route_service$$$function__1___init__+0xf4>
1008342e8:     	ldrb	w9, [x8, #0x45]
1008342ec:     	cmp	w9, #0x1
1008342f0:     	b.eq	0x100834310 <_impl_backend$services$config_route_service$$$function__1___init__+0xd4>
1008342f4:     	ldr	x9, [x8, #0x38]
1008342f8:     	ldr	x10, [x8, #0x20]
1008342fc:     	ldrsw	x11, [x10, #0xa8]
100834300:     	add	x10, x10, x11, lsl #1
100834304:     	add	x10, x10, #0xb8
100834308:     	cmp	x9, x10
10083430c:     	b.lo	0x100834330 <_impl_backend$services$config_route_service$$$function__1___init__+0xf4>
100834310:     	ldr	x9, [x22, #0x80]
100834314:     	cbz	x9, 0x100834330 <_impl_backend$services$config_route_service$$$function__1___init__+0xf4>
100834318:     	ldr	x8, [x8, #0x28]
10083431c:     	str	x8, [x9, #0x10]
100834320:     	cbz	x8, 0x100834330 <_impl_backend$services$config_route_service$$$function__1___init__+0xf4>
100834324:     	ldr	x9, [x8]
100834328:     	add	x9, x9, #0x1
10083432c:     	str	x9, [x8]
100834330:     	str	wzr, [x22, #0x40]
100834334:     	ldr	x8, [x22]
100834338:     	add	x8, x8, #0x1
10083433c:     	str	x8, [x22]
100834340:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100834344:     	ldr	x2, [x8, #0xe68]
100834348:     	mov	x0, x21
10083434c:     	mov	x1, x20
100834350:     	mov	x3, x19
100834354:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100834358:     	cbz	w0, 0x100834404 <_impl_backend$services$config_route_service$$$function__1___init__+0x1c8>
10083435c:     	ldr	x8, [x21, #0x38]
100834360:     	ldr	x9, [x8, #0x8]
100834364:     	ldp	x21, x9, [x9, #0x28]
100834368:     	str	x9, [x8, #0x8]
10083436c:     	mov	w8, #-0x1               ; =-1
100834370:     	str	w8, [x21, #0x40]
100834374:     	ldr	x0, [x21, #0x10]
100834378:     	cbz	x0, 0x100834390 <_impl_backend$services$config_route_service$$$function__1___init__+0x154>
10083437c:     	str	xzr, [x21, #0x10]
100834380:     	ldr	x8, [x0]
100834384:     	subs	x8, x8, #0x1
100834388:     	str	x8, [x0]
10083438c:     	b.eq	0x10083446c <_impl_backend$services$config_route_service$$$function__1___init__+0x230>
100834390:     	ldr	x8, [x21]
100834394:     	subs	x8, x8, #0x1
100834398:     	str	x8, [x21]
10083439c:     	b.ne	0x1008343b0 <_impl_backend$services$config_route_service$$$function__1___init__+0x174>
1008343a0:     	ldr	x8, [x21, #0x8]
1008343a4:     	ldr	x8, [x8, #0x30]
1008343a8:     	mov	x0, x21
1008343ac:     	blr	x8
1008343b0:     	str	xzr, [x21, #0x88]
1008343b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008343b8:     	ldr	x8, [x8, #0x388]
1008343bc:     	ldr	x9, [x8]
1008343c0:     	add	x9, x9, #0x1
1008343c4:     	str	x9, [x8]
1008343c8:     	ldr	x8, [x20]
1008343cc:     	subs	x8, x8, #0x1
1008343d0:     	str	x8, [x20]
1008343d4:     	b.ne	0x1008343e8 <_impl_backend$services$config_route_service$$$function__1___init__+0x1ac>
1008343d8:     	ldr	x8, [x20, #0x8]
1008343dc:     	ldr	x8, [x8, #0x30]
1008343e0:     	mov	x0, x20
1008343e4:     	blr	x8
1008343e8:     	ldr	x8, [x19]
1008343ec:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008343f0:     	ldr	x0, [x0, #0x388]
1008343f4:     	subs	x8, x8, #0x1
1008343f8:     	str	x8, [x19]
1008343fc:     	b.ne	0x10083464c <_impl_backend$services$config_route_service$$$function__1___init__+0x410>
100834400:     	b	0x100834634 <_impl_backend$services$config_route_service$$$function__1___init__+0x3f8>
100834404:     	ldr	q0, [x21, #0x60]
100834408:     	str	q0, [sp, #0x10]
10083440c:     	ldr	x24, [x21, #0x70]
100834410:     	stp	xzr, xzr, [x21, #0x68]
100834414:     	str	xzr, [x21, #0x60]
100834418:     	cbz	x24, 0x100834458 <_impl_backend$services$config_route_service$$$function__1___init__+0x21c>
10083441c:     	ldr	x8, [x24, #0x18]
100834420:     	cmp	x8, x22
100834424:     	b.eq	0x10083448c <_impl_backend$services$config_route_service$$$function__1___init__+0x250>
100834428:     	mov	x0, x22
10083442c:     	mov	w1, #0x7                ; =7
100834430:     	bl	0x102443930 <_MAKE_TRACEBACK>
100834434:     	mov	x23, x0
100834438:     	str	x24, [x0, #0x10]
10083443c:     	ldr	x8, [x24]
100834440:     	cbnz	x8, 0x100834490 <_impl_backend$services$config_route_service$$$function__1___init__+0x254>
100834444:     	ldr	x8, [x24, #0x8]
100834448:     	ldr	x8, [x8, #0x30]
10083444c:     	mov	x0, x24
100834450:     	blr	x8
100834454:     	b	0x100834490 <_impl_backend$services$config_route_service$$$function__1___init__+0x254>
100834458:     	mov	x0, x22
10083445c:     	mov	w1, #0x7                ; =7
100834460:     	bl	0x102443930 <_MAKE_TRACEBACK>
100834464:     	mov	x23, x0
100834468:     	b	0x100834490 <_impl_backend$services$config_route_service$$$function__1___init__+0x254>
10083446c:     	ldr	x8, [x0, #0x8]
100834470:     	ldr	x8, [x8, #0x30]
100834474:     	blr	x8
100834478:     	ldr	x8, [x21]
10083447c:     	subs	x8, x8, #0x1
100834480:     	str	x8, [x21]
100834484:     	b.ne	0x1008343b0 <_impl_backend$services$config_route_service$$$function__1___init__+0x174>
100834488:     	b	0x1008343a0 <_impl_backend$services$config_route_service$$$function__1___init__+0x164>
10083448c:     	mov	x23, x24
100834490:     	stp	x20, x19, [sp]
100834494:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100834498:     	add	x1, x1, #0x9e6
10083449c:     	mov	x0, x22
1008344a0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1008344a4:     	ldr	x0, [x25, #0xdf8]
1008344a8:     	cmp	x22, x0
1008344ac:     	b.ne	0x1008344d0 <_impl_backend$services$config_route_service$$$function__1___init__+0x294>
1008344b0:     	ldr	x8, [x0]
1008344b4:     	subs	x8, x8, #0x1
1008344b8:     	str	x8, [x0]
1008344bc:     	b.ne	0x1008344cc <_impl_backend$services$config_route_service$$$function__1___init__+0x290>
1008344c0:     	ldr	x8, [x0, #0x8]
1008344c4:     	ldr	x8, [x8, #0x30]
1008344c8:     	blr	x8
1008344cc:     	str	xzr, [x25, #0xdf8]
1008344d0:     	ldr	x8, [x21, #0x38]
1008344d4:     	ldr	x9, [x8, #0x8]
1008344d8:     	ldp	x22, x9, [x9, #0x28]
1008344dc:     	str	x9, [x8, #0x8]
1008344e0:     	mov	w8, #-0x1               ; =-1
1008344e4:     	str	w8, [x22, #0x40]
1008344e8:     	ldr	x0, [x22, #0x10]
1008344ec:     	cbz	x0, 0x100834504 <_impl_backend$services$config_route_service$$$function__1___init__+0x2c8>
1008344f0:     	str	xzr, [x22, #0x10]
1008344f4:     	ldr	x8, [x0]
1008344f8:     	subs	x8, x8, #0x1
1008344fc:     	str	x8, [x0]
100834500:     	b.eq	0x100834554 <_impl_backend$services$config_route_service$$$function__1___init__+0x318>
100834504:     	ldr	x8, [x22]
100834508:     	subs	x8, x8, #0x1
10083450c:     	str	x8, [x22]
100834510:     	b.eq	0x100834570 <_impl_backend$services$config_route_service$$$function__1___init__+0x334>
100834514:     	str	xzr, [x22, #0x88]
100834518:     	ldr	x8, [x20]
10083451c:     	subs	x8, x8, #0x1
100834520:     	str	x8, [x20]
100834524:     	b.eq	0x100834594 <_impl_backend$services$config_route_service$$$function__1___init__+0x358>
100834528:     	ldr	x8, [x19]
10083452c:     	subs	x8, x8, #0x1
100834530:     	str	x8, [x19]
100834534:     	b.eq	0x1008345b4 <_impl_backend$services$config_route_service$$$function__1___init__+0x378>
100834538:     	ldp	x0, x20, [x21, #0x60]
10083453c:     	ldr	x19, [x21, #0x70]
100834540:     	ldr	q0, [sp, #0x10]
100834544:     	str	q0, [x21, #0x60]
100834548:     	str	x23, [x21, #0x70]
10083454c:     	cbnz	x0, 0x1008345dc <_impl_backend$services$config_route_service$$$function__1___init__+0x3a0>
100834550:     	b	0x1008345f8 <_impl_backend$services$config_route_service$$$function__1___init__+0x3bc>
100834554:     	ldr	x8, [x0, #0x8]
100834558:     	ldr	x8, [x8, #0x30]
10083455c:     	blr	x8
100834560:     	ldr	x8, [x22]
100834564:     	subs	x8, x8, #0x1
100834568:     	str	x8, [x22]
10083456c:     	b.ne	0x100834514 <_impl_backend$services$config_route_service$$$function__1___init__+0x2d8>
100834570:     	ldr	x8, [x22, #0x8]
100834574:     	ldr	x8, [x8, #0x30]
100834578:     	mov	x0, x22
10083457c:     	blr	x8
100834580:     	str	xzr, [x22, #0x88]
100834584:     	ldr	x8, [x20]
100834588:     	subs	x8, x8, #0x1
10083458c:     	str	x8, [x20]
100834590:     	b.ne	0x100834528 <_impl_backend$services$config_route_service$$$function__1___init__+0x2ec>
100834594:     	ldr	x8, [x20, #0x8]
100834598:     	ldr	x8, [x8, #0x30]
10083459c:     	mov	x0, x20
1008345a0:     	blr	x8
1008345a4:     	ldr	x8, [x19]
1008345a8:     	subs	x8, x8, #0x1
1008345ac:     	str	x8, [x19]
1008345b0:     	b.ne	0x100834538 <_impl_backend$services$config_route_service$$$function__1___init__+0x2fc>
1008345b4:     	ldr	x8, [x19, #0x8]
1008345b8:     	ldr	x8, [x8, #0x30]
1008345bc:     	mov	x0, x19
1008345c0:     	blr	x8
1008345c4:     	ldp	x0, x20, [x21, #0x60]
1008345c8:     	ldr	x19, [x21, #0x70]
1008345cc:     	ldr	q0, [sp, #0x10]
1008345d0:     	str	q0, [x21, #0x60]
1008345d4:     	str	x23, [x21, #0x70]
1008345d8:     	cbz	x0, 0x1008345f8 <_impl_backend$services$config_route_service$$$function__1___init__+0x3bc>
1008345dc:     	ldr	x8, [x0]
1008345e0:     	subs	x8, x8, #0x1
1008345e4:     	str	x8, [x0]
1008345e8:     	b.ne	0x1008345f8 <_impl_backend$services$config_route_service$$$function__1___init__+0x3bc>
1008345ec:     	ldr	x8, [x0, #0x8]
1008345f0:     	ldr	x8, [x8, #0x30]
1008345f4:     	blr	x8
1008345f8:     	cbz	x20, 0x10083461c <_impl_backend$services$config_route_service$$$function__1___init__+0x3e0>
1008345fc:     	ldr	x8, [x20]
100834600:     	subs	x8, x8, #0x1
100834604:     	str	x8, [x20]
100834608:     	b.ne	0x10083461c <_impl_backend$services$config_route_service$$$function__1___init__+0x3e0>
10083460c:     	ldr	x8, [x20, #0x8]
100834610:     	ldr	x8, [x8, #0x30]
100834614:     	mov	x0, x20
100834618:     	blr	x8
10083461c:     	mov	x0, #0x0                ; =0
100834620:     	cbz	x19, 0x10083464c <_impl_backend$services$config_route_service$$$function__1___init__+0x410>
100834624:     	ldr	x8, [x19]
100834628:     	subs	x8, x8, #0x1
10083462c:     	str	x8, [x19]
100834630:     	b.ne	0x10083464c <_impl_backend$services$config_route_service$$$function__1___init__+0x410>
100834634:     	ldr	x8, [x19, #0x8]
100834638:     	ldr	x8, [x8, #0x30]
10083463c:     	mov	x20, x0
100834640:     	mov	x0, x19
100834644:     	blr	x8
100834648:     	mov	x0, x20
10083464c:     	ldp	x29, x30, [sp, #0x60]
100834650:     	ldp	x20, x19, [sp, #0x50]
100834654:     	ldp	x22, x21, [sp, #0x40]
100834658:     	ldp	x24, x23, [sp, #0x30]
10083465c:     	ldp	x26, x25, [sp, #0x20]
100834660:     	add	sp, sp, #0x70
100834664:     	ret

0000000100834668 <_impl_backend$services$config_route_service$$$function__2__json_ok>:
100834668:     	stp	x24, x23, [sp, #-0x40]!
10083466c:     	stp	x22, x21, [sp, #0x10]
100834670:     	stp	x20, x19, [sp, #0x20]
100834674:     	stp	x29, x30, [sp, #0x30]
100834678:     	add	x29, sp, #0x30
10083467c:     	ldr	x19, [x2]
100834680:     	adrp	x23, 0x102605000 <__MergedGlobals.78+0xd8>
100834684:     	add	x23, x23, #0xe70
100834688:     	ldp	x21, x22, [x23]
10083468c:     	mov	w0, #0x2                ; =2
100834690:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100834694:     	mov	x20, x0
100834698:     	mov	x1, x21
10083469c:     	mov	x2, x22
1008346a0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1008346a4:     	ldr	x1, [x23, #0x10]
1008346a8:     	mov	x0, x20
1008346ac:     	mov	x2, x19
1008346b0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1008346b4:     	ldr	x8, [x19]
1008346b8:     	subs	x8, x8, #0x1
1008346bc:     	str	x8, [x19]
1008346c0:     	b.eq	0x1008346dc <_impl_backend$services$config_route_service$$$function__2__json_ok+0x74>
1008346c4:     	mov	x0, x20
1008346c8:     	ldp	x29, x30, [sp, #0x30]
1008346cc:     	ldp	x20, x19, [sp, #0x20]
1008346d0:     	ldp	x22, x21, [sp, #0x10]
1008346d4:     	ldp	x24, x23, [sp], #0x40
1008346d8:     	ret
1008346dc:     	ldr	x8, [x19, #0x8]
1008346e0:     	ldr	x8, [x8, #0x30]
1008346e4:     	mov	x0, x19
1008346e8:     	blr	x8
1008346ec:     	mov	x0, x20
1008346f0:     	ldp	x29, x30, [sp, #0x30]
1008346f4:     	ldp	x20, x19, [sp, #0x20]
1008346f8:     	ldp	x22, x21, [sp, #0x10]
1008346fc:     	ldp	x24, x23, [sp], #0x40
100834700:     	ret

0000000100834704 <_impl_backend$services$config_route_service$$$function__3__json_err>:
100834704:     	sub	sp, sp, #0x80
100834708:     	stp	x28, x27, [sp, #0x20]
10083470c:     	stp	x26, x25, [sp, #0x30]
100834710:     	stp	x24, x23, [sp, #0x40]
100834714:     	stp	x22, x21, [sp, #0x50]
100834718:     	stp	x20, x19, [sp, #0x60]
10083471c:     	stp	x29, x30, [sp, #0x70]
100834720:     	add	x29, sp, #0x70
100834724:     	mov	x21, x0
100834728:     	ldp	x20, x19, [x2]
10083472c:     	adrp	x26, 0x102605000 <__MergedGlobals.78+0xd8>
100834730:     	ldr	x22, [x26, #0xe00]
100834734:     	cbz	x22, 0x100834774 <_impl_backend$services$config_route_service$$$function__3__json_err+0x70>
100834738:     	ldr	x8, [x22]
10083473c:     	cmp	x8, #0x2
100834740:     	b.lt	0x100834750 <_impl_backend$services$config_route_service$$$function__3__json_err+0x4c>
100834744:     	sub	x8, x8, #0x1
100834748:     	str	x8, [x22]
10083474c:     	b	0x100834774 <_impl_backend$services$config_route_service$$$function__3__json_err+0x70>
100834750:     	ldr	x9, [x22, #0x10]
100834754:     	cbz	x9, 0x10083479c <_impl_backend$services$config_route_service$$$function__3__json_err+0x98>
100834758:     	subs	x8, x8, #0x1
10083475c:     	str	x8, [x22]
100834760:     	b.ne	0x100834774 <_impl_backend$services$config_route_service$$$function__3__json_err+0x70>
100834764:     	ldr	x8, [x22, #0x8]
100834768:     	ldr	x8, [x8, #0x30]
10083476c:     	mov	x0, x22
100834770:     	blr	x8
100834774:     	adrp	x23, 0x102605000 <__MergedGlobals.78+0xd8>
100834778:     	add	x23, x23, #0xda0
10083477c:     	ldr	x1, [x23]
100834780:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100834784:     	ldr	x2, [x8, #0xb10]
100834788:     	mov	x0, x21
10083478c:     	mov	w3, #0x10               ; =16
100834790:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100834794:     	mov	x22, x0
100834798:     	str	x0, [x23, #0x60]
10083479c:     	ldr	x9, [x21, #0x38]
1008347a0:     	add	x10, x22, #0x58
1008347a4:     	ldr	x8, [x9, #0x8]
1008347a8:     	str	x8, [x22, #0x88]
1008347ac:     	str	x10, [x9, #0x8]
1008347b0:     	cbz	x8, 0x1008347fc <_impl_backend$services$config_route_service$$$function__3__json_err+0xf8>
1008347b4:     	ldrb	w9, [x8, #0x45]
1008347b8:     	cmp	w9, #0x1
1008347bc:     	b.eq	0x1008347dc <_impl_backend$services$config_route_service$$$function__3__json_err+0xd8>
1008347c0:     	ldr	x9, [x8, #0x38]
1008347c4:     	ldr	x10, [x8, #0x20]
1008347c8:     	ldrsw	x11, [x10, #0xa8]
1008347cc:     	add	x10, x10, x11, lsl #1
1008347d0:     	add	x10, x10, #0xb8
1008347d4:     	cmp	x9, x10
1008347d8:     	b.lo	0x1008347fc <_impl_backend$services$config_route_service$$$function__3__json_err+0xf8>
1008347dc:     	ldr	x9, [x22, #0x80]
1008347e0:     	cbz	x9, 0x1008347fc <_impl_backend$services$config_route_service$$$function__3__json_err+0xf8>
1008347e4:     	ldr	x8, [x8, #0x28]
1008347e8:     	str	x8, [x9, #0x10]
1008347ec:     	cbz	x8, 0x1008347fc <_impl_backend$services$config_route_service$$$function__3__json_err+0xf8>
1008347f0:     	ldr	x9, [x8]
1008347f4:     	add	x9, x9, #0x1
1008347f8:     	str	x9, [x8]
1008347fc:     	str	wzr, [x22, #0x40]
100834800:     	ldr	x8, [x22]
100834804:     	add	x8, x8, #0x1
100834808:     	str	x8, [x22]
10083480c:     	adrp	x27, 0x102605000 <__MergedGlobals.78+0xd8>
100834810:     	add	x27, x27, #0xe70
100834814:     	ldr	x24, [x27]
100834818:     	ldr	x25, [x27, #0x18]
10083481c:     	mov	w0, #0x3                ; =3
100834820:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100834824:     	mov	x23, x0
100834828:     	mov	x1, x24
10083482c:     	mov	x2, x25
100834830:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100834834:     	ldr	x25, [x27, #0x20]
100834838:     	mov	x0, x20
10083483c:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100834840:     	cbz	x0, 0x100834884 <_impl_backend$services$config_route_service$$$function__3__json_err+0x180>
100834844:     	mov	x24, x0
100834848:     	mov	x0, x23
10083484c:     	mov	x1, x25
100834850:     	mov	x2, x24
100834854:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100834858:     	ldr	x8, [x24]
10083485c:     	subs	x8, x8, #0x1
100834860:     	str	x8, [x24]
100834864:     	b.eq	0x10083488c <_impl_backend$services$config_route_service$$$function__3__json_err+0x188>
100834868:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083486c:     	ldr	x24, [x8, #0xe98]
100834870:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100834874:     	ldr	x0, [x0, #0x3a0]
100834878:     	cmp	x19, x0
10083487c:     	b.ne	0x1008348b4 <_impl_backend$services$config_route_service$$$function__3__json_err+0x1b0>
100834880:     	b	0x100834970 <_impl_backend$services$config_route_service$$$function__3__json_err+0x26c>
100834884:     	mov	w24, #0x11              ; =17
100834888:     	b	0x100834a0c <_impl_backend$services$config_route_service$$$function__3__json_err+0x308>
10083488c:     	ldr	x8, [x24, #0x8]
100834890:     	ldr	x8, [x8, #0x30]
100834894:     	mov	x0, x24
100834898:     	blr	x8
10083489c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008348a0:     	ldr	x24, [x8, #0xe98]
1008348a4:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008348a8:     	ldr	x0, [x0, #0x3a0]
1008348ac:     	cmp	x19, x0
1008348b0:     	b.eq	0x100834970 <_impl_backend$services$config_route_service$$$function__3__json_err+0x26c>
1008348b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008348b8:     	ldr	x8, [x8, #0x380]
1008348bc:     	cmp	x19, x8
1008348c0:     	b.eq	0x100834964 <_impl_backend$services$config_route_service$$$function__3__json_err+0x260>
1008348c4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008348c8:     	ldr	x8, [x8, #0x388]
1008348cc:     	cmp	x19, x8
1008348d0:     	b.eq	0x100834964 <_impl_backend$services$config_route_service$$$function__3__json_err+0x260>
1008348d4:     	ldr	x8, [x19, #0x8]
1008348d8:     	ldr	x9, [x8, #0x60]
1008348dc:     	cbz	x9, 0x100834904 <_impl_backend$services$config_route_service$$$function__3__json_err+0x200>
1008348e0:     	ldr	x9, [x9, #0x48]
1008348e4:     	cbz	x9, 0x100834904 <_impl_backend$services$config_route_service$$$function__3__json_err+0x200>
1008348e8:     	mov	x0, x19
1008348ec:     	blr	x9
1008348f0:     	sxtw	x8, w0
1008348f4:     	mov	x0, x19
1008348f8:     	cmp	x8, #0x0
1008348fc:     	b.gt	0x100834970 <_impl_backend$services$config_route_service$$$function__3__json_err+0x26c>
100834900:     	b	0x100834960 <_impl_backend$services$config_route_service$$$function__3__json_err+0x25c>
100834904:     	ldr	x9, [x8, #0x70]
100834908:     	cbz	x9, 0x100834930 <_impl_backend$services$config_route_service$$$function__3__json_err+0x22c>
10083490c:     	ldr	x9, [x9]
100834910:     	cbz	x9, 0x100834930 <_impl_backend$services$config_route_service$$$function__3__json_err+0x22c>
100834914:     	mov	x0, x19
100834918:     	blr	x9
10083491c:     	mov	x8, x0
100834920:     	mov	x0, x19
100834924:     	cmp	x8, #0x0
100834928:     	b.gt	0x100834970 <_impl_backend$services$config_route_service$$$function__3__json_err+0x26c>
10083492c:     	b	0x100834960 <_impl_backend$services$config_route_service$$$function__3__json_err+0x25c>
100834930:     	ldr	x8, [x8, #0x68]
100834934:     	mov	x0, x19
100834938:     	cbz	x8, 0x100834970 <_impl_backend$services$config_route_service$$$function__3__json_err+0x26c>
10083493c:     	ldr	x8, [x8]
100834940:     	mov	x0, x19
100834944:     	cbz	x8, 0x100834970 <_impl_backend$services$config_route_service$$$function__3__json_err+0x26c>
100834948:     	mov	x0, x19
10083494c:     	blr	x8
100834950:     	mov	x8, x0
100834954:     	mov	x0, x19
100834958:     	cmp	x8, #0x0
10083495c:     	b.gt	0x100834970 <_impl_backend$services$config_route_service$$$function__3__json_err+0x26c>
100834960:     	cbnz	x8, 0x100834a08 <_impl_backend$services$config_route_service$$$function__3__json_err+0x304>
100834964:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100834968:     	add	x8, x8, #0xf78
10083496c:     	ldr	x0, [x8, #0x48]
100834970:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100834974:     	cbz	x0, 0x100834a08 <_impl_backend$services$config_route_service$$$function__3__json_err+0x304>
100834978:     	mov	x25, x0
10083497c:     	mov	x0, x23
100834980:     	mov	x1, x24
100834984:     	mov	x2, x25
100834988:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10083498c:     	ldr	x8, [x25]
100834990:     	subs	x8, x8, #0x1
100834994:     	str	x8, [x25]
100834998:     	b.ne	0x1008349ac <_impl_backend$services$config_route_service$$$function__3__json_err+0x2a8>
10083499c:     	ldr	x8, [x25, #0x8]
1008349a0:     	ldr	x8, [x8, #0x30]
1008349a4:     	mov	x0, x25
1008349a8:     	blr	x8
1008349ac:     	ldr	x8, [x21, #0x38]
1008349b0:     	ldr	x9, [x8, #0x8]
1008349b4:     	ldp	x21, x9, [x9, #0x28]
1008349b8:     	str	x9, [x8, #0x8]
1008349bc:     	mov	w8, #-0x1               ; =-1
1008349c0:     	str	w8, [x21, #0x40]
1008349c4:     	ldr	x0, [x21, #0x10]
1008349c8:     	cbz	x0, 0x1008349e0 <_impl_backend$services$config_route_service$$$function__3__json_err+0x2dc>
1008349cc:     	str	xzr, [x21, #0x10]
1008349d0:     	ldr	x8, [x0]
1008349d4:     	subs	x8, x8, #0x1
1008349d8:     	str	x8, [x0]
1008349dc:     	b.eq	0x100834c34 <_impl_backend$services$config_route_service$$$function__3__json_err+0x530>
1008349e0:     	ldr	x8, [x21]
1008349e4:     	subs	x8, x8, #0x1
1008349e8:     	str	x8, [x21]
1008349ec:     	b.eq	0x100834c50 <_impl_backend$services$config_route_service$$$function__3__json_err+0x54c>
1008349f0:     	str	xzr, [x21, #0x88]
1008349f4:     	ldr	x8, [x20]
1008349f8:     	subs	x8, x8, #0x1
1008349fc:     	str	x8, [x20]
100834a00:     	b.ne	0x100834c84 <_impl_backend$services$config_route_service$$$function__3__json_err+0x580>
100834a04:     	b	0x100834c74 <_impl_backend$services$config_route_service$$$function__3__json_err+0x570>
100834a08:     	mov	w24, #0x12              ; =18
100834a0c:     	ldr	q0, [x21, #0x60]
100834a10:     	str	q0, [sp, #0x10]
100834a14:     	ldr	x25, [x21, #0x70]
100834a18:     	stp	xzr, xzr, [x21, #0x68]
100834a1c:     	str	xzr, [x21, #0x60]
100834a20:     	ldr	x8, [x23]
100834a24:     	subs	x8, x8, #0x1
100834a28:     	str	x8, [x23]
100834a2c:     	b.eq	0x100834a70 <_impl_backend$services$config_route_service$$$function__3__json_err+0x36c>
100834a30:     	cbz	x25, 0x100834a84 <_impl_backend$services$config_route_service$$$function__3__json_err+0x380>
100834a34:     	ldr	x8, [x25, #0x18]
100834a38:     	cmp	x8, x22
100834a3c:     	b.eq	0x100834a98 <_impl_backend$services$config_route_service$$$function__3__json_err+0x394>
100834a40:     	mov	x0, x22
100834a44:     	mov	x1, x24
100834a48:     	bl	0x102443930 <_MAKE_TRACEBACK>
100834a4c:     	mov	x23, x0
100834a50:     	str	x25, [x0, #0x10]
100834a54:     	ldr	x8, [x25]
100834a58:     	cbnz	x8, 0x100834a9c <_impl_backend$services$config_route_service$$$function__3__json_err+0x398>
100834a5c:     	ldr	x8, [x25, #0x8]
100834a60:     	ldr	x8, [x8, #0x30]
100834a64:     	mov	x0, x25
100834a68:     	blr	x8
100834a6c:     	b	0x100834a9c <_impl_backend$services$config_route_service$$$function__3__json_err+0x398>
100834a70:     	ldr	x8, [x23, #0x8]
100834a74:     	ldr	x8, [x8, #0x30]
100834a78:     	mov	x0, x23
100834a7c:     	blr	x8
100834a80:     	cbnz	x25, 0x100834a34 <_impl_backend$services$config_route_service$$$function__3__json_err+0x330>
100834a84:     	mov	x0, x22
100834a88:     	mov	x1, x24
100834a8c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100834a90:     	mov	x23, x0
100834a94:     	b	0x100834a9c <_impl_backend$services$config_route_service$$$function__3__json_err+0x398>
100834a98:     	mov	x23, x25
100834a9c:     	stp	x20, x19, [sp]
100834aa0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100834aa4:     	add	x1, x1, #0x9e6
100834aa8:     	mov	x0, x22
100834aac:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100834ab0:     	ldr	x0, [x26, #0xe00]
100834ab4:     	cmp	x22, x0
100834ab8:     	b.ne	0x100834adc <_impl_backend$services$config_route_service$$$function__3__json_err+0x3d8>
100834abc:     	ldr	x8, [x0]
100834ac0:     	subs	x8, x8, #0x1
100834ac4:     	str	x8, [x0]
100834ac8:     	b.ne	0x100834ad8 <_impl_backend$services$config_route_service$$$function__3__json_err+0x3d4>
100834acc:     	ldr	x8, [x0, #0x8]
100834ad0:     	ldr	x8, [x8, #0x30]
100834ad4:     	blr	x8
100834ad8:     	str	xzr, [x26, #0xe00]
100834adc:     	ldr	x8, [x21, #0x38]
100834ae0:     	ldr	x9, [x8, #0x8]
100834ae4:     	ldp	x22, x9, [x9, #0x28]
100834ae8:     	str	x9, [x8, #0x8]
100834aec:     	mov	w8, #-0x1               ; =-1
100834af0:     	str	w8, [x22, #0x40]
100834af4:     	ldr	x0, [x22, #0x10]
100834af8:     	cbz	x0, 0x100834b10 <_impl_backend$services$config_route_service$$$function__3__json_err+0x40c>
100834afc:     	str	xzr, [x22, #0x10]
100834b00:     	ldr	x8, [x0]
100834b04:     	subs	x8, x8, #0x1
100834b08:     	str	x8, [x0]
100834b0c:     	b.eq	0x100834b60 <_impl_backend$services$config_route_service$$$function__3__json_err+0x45c>
100834b10:     	ldr	x8, [x22]
100834b14:     	subs	x8, x8, #0x1
100834b18:     	str	x8, [x22]
100834b1c:     	b.eq	0x100834b7c <_impl_backend$services$config_route_service$$$function__3__json_err+0x478>
100834b20:     	str	xzr, [x22, #0x88]
100834b24:     	ldr	x8, [x20]
100834b28:     	subs	x8, x8, #0x1
100834b2c:     	str	x8, [x20]
100834b30:     	b.eq	0x100834ba0 <_impl_backend$services$config_route_service$$$function__3__json_err+0x49c>
100834b34:     	ldr	x8, [x19]
100834b38:     	subs	x8, x8, #0x1
100834b3c:     	str	x8, [x19]
100834b40:     	b.eq	0x100834bc0 <_impl_backend$services$config_route_service$$$function__3__json_err+0x4bc>
100834b44:     	ldp	x0, x20, [x21, #0x60]
100834b48:     	ldr	x19, [x21, #0x70]
100834b4c:     	ldr	q0, [sp, #0x10]
100834b50:     	str	q0, [x21, #0x60]
100834b54:     	str	x23, [x21, #0x70]
100834b58:     	cbnz	x0, 0x100834be8 <_impl_backend$services$config_route_service$$$function__3__json_err+0x4e4>
100834b5c:     	b	0x100834c04 <_impl_backend$services$config_route_service$$$function__3__json_err+0x500>
100834b60:     	ldr	x8, [x0, #0x8]
100834b64:     	ldr	x8, [x8, #0x30]
100834b68:     	blr	x8
100834b6c:     	ldr	x8, [x22]
100834b70:     	subs	x8, x8, #0x1
100834b74:     	str	x8, [x22]
100834b78:     	b.ne	0x100834b20 <_impl_backend$services$config_route_service$$$function__3__json_err+0x41c>
100834b7c:     	ldr	x8, [x22, #0x8]
100834b80:     	ldr	x8, [x8, #0x30]
100834b84:     	mov	x0, x22
100834b88:     	blr	x8
100834b8c:     	str	xzr, [x22, #0x88]
100834b90:     	ldr	x8, [x20]
100834b94:     	subs	x8, x8, #0x1
100834b98:     	str	x8, [x20]
100834b9c:     	b.ne	0x100834b34 <_impl_backend$services$config_route_service$$$function__3__json_err+0x430>
100834ba0:     	ldr	x8, [x20, #0x8]
100834ba4:     	ldr	x8, [x8, #0x30]
100834ba8:     	mov	x0, x20
100834bac:     	blr	x8
100834bb0:     	ldr	x8, [x19]
100834bb4:     	subs	x8, x8, #0x1
100834bb8:     	str	x8, [x19]
100834bbc:     	b.ne	0x100834b44 <_impl_backend$services$config_route_service$$$function__3__json_err+0x440>
100834bc0:     	ldr	x8, [x19, #0x8]
100834bc4:     	ldr	x8, [x8, #0x30]
100834bc8:     	mov	x0, x19
100834bcc:     	blr	x8
100834bd0:     	ldp	x0, x20, [x21, #0x60]
100834bd4:     	ldr	x19, [x21, #0x70]
100834bd8:     	ldr	q0, [sp, #0x10]
100834bdc:     	str	q0, [x21, #0x60]
100834be0:     	str	x23, [x21, #0x70]
100834be4:     	cbz	x0, 0x100834c04 <_impl_backend$services$config_route_service$$$function__3__json_err+0x500>
100834be8:     	ldr	x8, [x0]
100834bec:     	subs	x8, x8, #0x1
100834bf0:     	str	x8, [x0]
100834bf4:     	b.ne	0x100834c04 <_impl_backend$services$config_route_service$$$function__3__json_err+0x500>
100834bf8:     	ldr	x8, [x0, #0x8]
100834bfc:     	ldr	x8, [x8, #0x30]
100834c00:     	blr	x8
100834c04:     	cbz	x20, 0x100834c28 <_impl_backend$services$config_route_service$$$function__3__json_err+0x524>
100834c08:     	ldr	x8, [x20]
100834c0c:     	subs	x8, x8, #0x1
100834c10:     	str	x8, [x20]
100834c14:     	b.ne	0x100834c28 <_impl_backend$services$config_route_service$$$function__3__json_err+0x524>
100834c18:     	ldr	x8, [x20, #0x8]
100834c1c:     	ldr	x8, [x8, #0x30]
100834c20:     	mov	x0, x20
100834c24:     	blr	x8
100834c28:     	mov	x23, #0x0               ; =0
100834c2c:     	cbnz	x19, 0x100834c84 <_impl_backend$services$config_route_service$$$function__3__json_err+0x580>
100834c30:     	b	0x100834ca4 <_impl_backend$services$config_route_service$$$function__3__json_err+0x5a0>
100834c34:     	ldr	x8, [x0, #0x8]
100834c38:     	ldr	x8, [x8, #0x30]
100834c3c:     	blr	x8
100834c40:     	ldr	x8, [x21]
100834c44:     	subs	x8, x8, #0x1
100834c48:     	str	x8, [x21]
100834c4c:     	b.ne	0x1008349f0 <_impl_backend$services$config_route_service$$$function__3__json_err+0x2ec>
100834c50:     	ldr	x8, [x21, #0x8]
100834c54:     	ldr	x8, [x8, #0x30]
100834c58:     	mov	x0, x21
100834c5c:     	blr	x8
100834c60:     	str	xzr, [x21, #0x88]
100834c64:     	ldr	x8, [x20]
100834c68:     	subs	x8, x8, #0x1
100834c6c:     	str	x8, [x20]
100834c70:     	b.ne	0x100834c84 <_impl_backend$services$config_route_service$$$function__3__json_err+0x580>
100834c74:     	ldr	x8, [x20, #0x8]
100834c78:     	ldr	x8, [x8, #0x30]
100834c7c:     	mov	x0, x20
100834c80:     	blr	x8
100834c84:     	ldr	x8, [x19]
100834c88:     	subs	x8, x8, #0x1
100834c8c:     	str	x8, [x19]
100834c90:     	b.ne	0x100834ca4 <_impl_backend$services$config_route_service$$$function__3__json_err+0x5a0>
100834c94:     	ldr	x8, [x19, #0x8]
100834c98:     	ldr	x8, [x8, #0x30]
100834c9c:     	mov	x0, x19
100834ca0:     	blr	x8
100834ca4:     	mov	x0, x23
100834ca8:     	ldp	x29, x30, [sp, #0x70]
100834cac:     	ldp	x20, x19, [sp, #0x60]
100834cb0:     	ldp	x22, x21, [sp, #0x50]
100834cb4:     	ldp	x24, x23, [sp, #0x40]
100834cb8:     	ldp	x26, x25, [sp, #0x30]
100834cbc:     	ldp	x28, x27, [sp, #0x20]
100834cc0:     	add	sp, sp, #0x80
100834cc4:     	ret

0000000100834d88 <_impl_backend$services$config_route_service$$$function__4__parse_json_object>:
100834d88:     	sub	sp, sp, #0xe0
100834d8c:     	stp	x26, x25, [sp, #0x90]
100834d90:     	stp	x24, x23, [sp, #0xa0]
100834d94:     	stp	x22, x21, [sp, #0xb0]
100834d98:     	stp	x20, x19, [sp, #0xc0]
100834d9c:     	stp	x29, x30, [sp, #0xd0]
100834da0:     	add	x29, sp, #0xd0
100834da4:     	mov	x20, x0
100834da8:     	ldr	x19, [x2]
100834dac:     	stp	xzr, xzr, [x29, #-0x60]
100834db0:     	stur	xzr, [x29, #-0x50]
100834db4:     	adrp	x24, 0x102605000 <__MergedGlobals.78+0xd8>
100834db8:     	ldr	x21, [x24, #0xe08]
100834dbc:     	cbz	x21, 0x100834dfc <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x74>
100834dc0:     	ldr	x8, [x21]
100834dc4:     	cmp	x8, #0x2
100834dc8:     	b.lt	0x100834dd8 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x50>
100834dcc:     	sub	x8, x8, #0x1
100834dd0:     	str	x8, [x21]
100834dd4:     	b	0x100834dfc <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x74>
100834dd8:     	ldr	x9, [x21, #0x10]
100834ddc:     	cbz	x9, 0x100834e24 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x9c>
100834de0:     	subs	x8, x8, #0x1
100834de4:     	str	x8, [x21]
100834de8:     	b.ne	0x100834dfc <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x74>
100834dec:     	ldr	x8, [x21, #0x8]
100834df0:     	ldr	x8, [x8, #0x30]
100834df4:     	mov	x0, x21
100834df8:     	blr	x8
100834dfc:     	adrp	x22, 0x102605000 <__MergedGlobals.78+0xd8>
100834e00:     	add	x22, x22, #0xdb8
100834e04:     	ldr	x1, [x22]
100834e08:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100834e0c:     	ldr	x2, [x8, #0xb10]
100834e10:     	mov	x0, x20
100834e14:     	mov	w3, #0x10               ; =16
100834e18:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100834e1c:     	mov	x21, x0
100834e20:     	str	x0, [x22, #0x50]
100834e24:     	ldr	x9, [x20, #0x38]
100834e28:     	add	x10, x21, #0x58
100834e2c:     	ldr	x8, [x9, #0x8]
100834e30:     	str	x8, [x21, #0x88]
100834e34:     	str	x10, [x9, #0x8]
100834e38:     	cbz	x8, 0x100834e84 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0xfc>
100834e3c:     	ldrb	w9, [x8, #0x45]
100834e40:     	cmp	w9, #0x1
100834e44:     	b.eq	0x100834e64 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0xdc>
100834e48:     	ldr	x9, [x8, #0x38]
100834e4c:     	ldr	x10, [x8, #0x20]
100834e50:     	ldrsw	x11, [x10, #0xa8]
100834e54:     	add	x10, x10, x11, lsl #1
100834e58:     	add	x10, x10, #0xb8
100834e5c:     	cmp	x9, x10
100834e60:     	b.lo	0x100834e84 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0xfc>
100834e64:     	ldr	x9, [x21, #0x80]
100834e68:     	cbz	x9, 0x100834e84 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0xfc>
100834e6c:     	ldr	x8, [x8, #0x28]
100834e70:     	str	x8, [x9, #0x10]
100834e74:     	cbz	x8, 0x100834e84 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0xfc>
100834e78:     	ldr	x9, [x8]
100834e7c:     	add	x9, x9, #0x1
100834e80:     	str	x9, [x8]
100834e84:     	str	wzr, [x21, #0x40]
100834e88:     	ldr	x8, [x21]
100834e8c:     	add	x8, x8, #0x1
100834e90:     	str	x8, [x21]
100834e94:     	bl	0x100835640 <_module_var_accessor_backend$services$config_route_service$json>
100834e98:     	cbz	x0, 0x1008355b0 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x828>
100834e9c:     	mov	x1, x0
100834ea0:     	mov	w8, #0x18               ; =24
100834ea4:     	str	w8, [x21, #0x28]
100834ea8:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100834eac:     	ldr	x2, [x8, #0xea8]
100834eb0:     	mov	x0, x20
100834eb4:     	mov	x3, x19
100834eb8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100834ebc:     	cbz	x0, 0x100834f14 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x18c>
100834ec0:     	mov	x22, x0
100834ec4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100834ec8:     	ldr	x1, [x1, #0x98]
100834ecc:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100834ed0:     	cbz	w0, 0x100835258 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x4d0>
100834ed4:     	cmn	w0, #0x1
100834ed8:     	b.ne	0x1008352b8 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x530>
100834edc:     	ldr	q0, [x20, #0x60]
100834ee0:     	stur	q0, [x29, #-0x60]
100834ee4:     	ldr	x8, [x20, #0x70]
100834ee8:     	stur	x8, [x29, #-0x50]
100834eec:     	stp	xzr, xzr, [x20, #0x68]
100834ef0:     	str	xzr, [x20, #0x60]
100834ef4:     	mov	w1, #0x1b               ; =27
100834ef8:     	mov	x23, x8
100834efc:     	cbnz	x8, 0x100835094 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x30c>
100834f00:     	mov	x0, x21
100834f04:     	bl	0x102443930 <_MAKE_TRACEBACK>
100834f08:     	ldur	x8, [x29, #-0x50]
100834f0c:     	cbnz	x8, 0x1008350c0 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x338>
100834f10:     	b	0x1008350e8 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x360>
100834f14:     	ldr	q0, [x20, #0x60]
100834f18:     	stur	q0, [x29, #-0x60]
100834f1c:     	ldr	x8, [x20, #0x70]
100834f20:     	stur	x8, [x29, #-0x50]
100834f24:     	stp	xzr, xzr, [x20, #0x68]
100834f28:     	str	xzr, [x20, #0x60]
100834f2c:     	ldur	q0, [x29, #-0x60]
100834f30:     	str	q0, [sp, #0x50]
100834f34:     	ldur	x8, [x29, #-0x50]
100834f38:     	str	x8, [sp, #0x60]
100834f3c:     	stp	xzr, xzr, [x29, #-0x58]
100834f40:     	stur	xzr, [x29, #-0x60]
100834f44:     	ldr	x25, [x20, #0x140]
100834f48:     	cbz	x25, 0x100834f58 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x1d0>
100834f4c:     	ldr	x8, [x25]
100834f50:     	add	x8, x8, #0x1
100834f54:     	str	x8, [x25]
100834f58:     	ldr	x22, [sp, #0x60]
100834f5c:     	mov	x0, x21
100834f60:     	mov	w1, #0x18               ; =24
100834f64:     	bl	0x102443930 <_MAKE_TRACEBACK>
100834f68:     	cbz	x22, 0x100834f7c <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x1f4>
100834f6c:     	str	x22, [x0, #0x10]
100834f70:     	ldr	x8, [x22]
100834f74:     	add	x8, x8, #0x1
100834f78:     	str	x8, [x22]
100834f7c:     	ldr	x8, [sp, #0x60]
100834f80:     	cbz	x8, 0x100834fac <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x224>
100834f84:     	ldr	x9, [x8]
100834f88:     	subs	x9, x9, #0x1
100834f8c:     	str	x9, [x8]
100834f90:     	b.ne	0x100834fac <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x224>
100834f94:     	ldr	x9, [x8, #0x8]
100834f98:     	ldr	x9, [x9, #0x30]
100834f9c:     	mov	x22, x0
100834fa0:     	mov	x0, x8
100834fa4:     	blr	x9
100834fa8:     	mov	x0, x22
100834fac:     	str	x0, [sp, #0x60]
100834fb0:     	add	x1, sp, #0x50
100834fb4:     	mov	x0, x20
100834fb8:     	bl	0x100835764 <_PUBLISH_CURRENT_EXCEPTION>
100834fbc:     	ldr	x8, [x20, #0x140]
100834fc0:     	ldr	x22, [x8, #0x8]
100834fc4:     	bl	0x100835640 <_module_var_accessor_backend$services$config_route_service$json>
100834fc8:     	cbz	x0, 0x1008355c8 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x840>
100834fcc:     	mov	x1, x0
100834fd0:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100834fd4:     	ldr	x2, [x8, #0xeb0]
100834fd8:     	mov	x0, x20
100834fdc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100834fe0:     	cbz	x0, 0x100835014 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x28c>
100834fe4:     	mov	x23, x0
100834fe8:     	mov	x0, x20
100834fec:     	mov	x1, x22
100834ff0:     	mov	x2, x23
100834ff4:     	bl	0x1008358a4 <_EXCEPTION_MATCH_BOOL>
100834ff8:     	ldr	x8, [x23]
100834ffc:     	subs	x8, x8, #0x1
100835000:     	str	x8, [x23]
100835004:     	b.eq	0x100835374 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x5ec>
100835008:     	cbz	w0, 0x100835390 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x608>
10083500c:     	cmn	w0, #0x1
100835010:     	b.ne	0x1008353c4 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x63c>
100835014:     	ldr	q0, [x20, #0x60]
100835018:     	stur	q0, [x29, #-0x60]
10083501c:     	ldr	x8, [x20, #0x70]
100835020:     	stur	x8, [x29, #-0x50]
100835024:     	stp	xzr, xzr, [x20, #0x68]
100835028:     	str	xzr, [x20, #0x60]
10083502c:     	mov	w1, #0x19               ; =25
100835030:     	ldur	q0, [x29, #-0x60]
100835034:     	str	q0, [sp, #0x30]
100835038:     	ldur	x8, [x29, #-0x50]
10083503c:     	str	x8, [sp, #0x40]
100835040:     	stp	xzr, xzr, [x29, #-0x58]
100835044:     	stur	xzr, [x29, #-0x60]
100835048:     	ldr	x0, [x20, #0x140]
10083504c:     	str	x25, [x20, #0x140]
100835050:     	cbz	x0, 0x100835078 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x2f0>
100835054:     	ldr	x8, [x0]
100835058:     	subs	x8, x8, #0x1
10083505c:     	str	x8, [x0]
100835060:     	b.ne	0x100835078 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x2f0>
100835064:     	ldr	x8, [x0, #0x8]
100835068:     	ldr	x8, [x8, #0x30]
10083506c:     	mov	x22, x1
100835070:     	blr	x8
100835074:     	mov	x1, x22
100835078:     	mov	x22, #0x0               ; =0
10083507c:     	ldr	q0, [sp, #0x30]
100835080:     	stur	q0, [x29, #-0x60]
100835084:     	ldr	x8, [sp, #0x40]
100835088:     	stur	x8, [x29, #-0x50]
10083508c:     	mov	x23, x8
100835090:     	cbz	x8, 0x100834f00 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x178>
100835094:     	ldr	x8, [x23, #0x18]
100835098:     	cmp	x8, x21
10083509c:     	b.eq	0x1008350ec <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x364>
1008350a0:     	mov	x0, x21
1008350a4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1008350a8:     	str	x23, [x0, #0x10]
1008350ac:     	ldr	x8, [x23]
1008350b0:     	add	x8, x8, #0x1
1008350b4:     	str	x8, [x23]
1008350b8:     	ldur	x8, [x29, #-0x50]
1008350bc:     	cbz	x8, 0x1008350e8 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x360>
1008350c0:     	ldr	x9, [x8]
1008350c4:     	subs	x9, x9, #0x1
1008350c8:     	str	x9, [x8]
1008350cc:     	b.ne	0x1008350e8 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x360>
1008350d0:     	ldr	x9, [x8, #0x8]
1008350d4:     	ldr	x9, [x9, #0x30]
1008350d8:     	mov	x23, x0
1008350dc:     	mov	x0, x8
1008350e0:     	blr	x9
1008350e4:     	mov	x0, x23
1008350e8:     	stur	x0, [x29, #-0x50]
1008350ec:     	stp	x19, x22, [sp]
1008350f0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1008350f4:     	add	x1, x1, #0x9e6
1008350f8:     	mov	x0, x21
1008350fc:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100835100:     	ldr	x0, [x24, #0xe08]
100835104:     	cmp	x21, x0
100835108:     	b.ne	0x10083512c <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x3a4>
10083510c:     	ldr	x8, [x0]
100835110:     	subs	x8, x8, #0x1
100835114:     	str	x8, [x0]
100835118:     	b.ne	0x100835128 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x3a0>
10083511c:     	ldr	x8, [x0, #0x8]
100835120:     	ldr	x8, [x8, #0x30]
100835124:     	blr	x8
100835128:     	str	xzr, [x24, #0xe08]
10083512c:     	ldr	x8, [x20, #0x38]
100835130:     	ldr	x9, [x8, #0x8]
100835134:     	ldp	x21, x9, [x9, #0x28]
100835138:     	str	x9, [x8, #0x8]
10083513c:     	mov	w8, #-0x1               ; =-1
100835140:     	str	w8, [x21, #0x40]
100835144:     	ldr	x0, [x21, #0x10]
100835148:     	cbz	x0, 0x100835160 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x3d8>
10083514c:     	str	xzr, [x21, #0x10]
100835150:     	ldr	x8, [x0]
100835154:     	subs	x8, x8, #0x1
100835158:     	str	x8, [x0]
10083515c:     	b.eq	0x100835354 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x5cc>
100835160:     	ldr	x8, [x21]
100835164:     	subs	x8, x8, #0x1
100835168:     	str	x8, [x21]
10083516c:     	b.ne	0x100835180 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x3f8>
100835170:     	ldr	x8, [x21, #0x8]
100835174:     	ldr	x8, [x8, #0x30]
100835178:     	mov	x0, x21
10083517c:     	blr	x8
100835180:     	str	xzr, [x21, #0x88]
100835184:     	ldur	q0, [x29, #-0x60]
100835188:     	str	q0, [sp, #0x10]
10083518c:     	ldur	x8, [x29, #-0x50]
100835190:     	str	x8, [sp, #0x20]
100835194:     	stp	xzr, xzr, [x29, #-0x60]
100835198:     	stur	xzr, [x29, #-0x50]
10083519c:     	cbz	x22, 0x1008351c0 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x438>
1008351a0:     	ldr	x8, [x22]
1008351a4:     	subs	x8, x8, #0x1
1008351a8:     	str	x8, [x22]
1008351ac:     	b.ne	0x1008351c0 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x438>
1008351b0:     	ldr	x8, [x22, #0x8]
1008351b4:     	ldr	x8, [x8, #0x30]
1008351b8:     	mov	x0, x22
1008351bc:     	blr	x8
1008351c0:     	ldr	q0, [sp, #0x10]
1008351c4:     	stur	q0, [x29, #-0x60]
1008351c8:     	ldr	x8, [sp, #0x20]
1008351cc:     	stur	x8, [x29, #-0x50]
1008351d0:     	ldr	x8, [x19]
1008351d4:     	subs	x8, x8, #0x1
1008351d8:     	str	x8, [x19]
1008351dc:     	b.ne	0x1008351f0 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x468>
1008351e0:     	ldr	x8, [x19, #0x8]
1008351e4:     	ldr	x8, [x8, #0x30]
1008351e8:     	mov	x0, x19
1008351ec:     	blr	x8
1008351f0:     	ldur	x8, [x29, #-0x50]
1008351f4:     	ldp	x0, x21, [x20, #0x60]
1008351f8:     	ldr	x19, [x20, #0x70]
1008351fc:     	ldur	q0, [x29, #-0x60]
100835200:     	str	q0, [x20, #0x60]
100835204:     	str	x8, [x20, #0x70]
100835208:     	cbz	x0, 0x100835228 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x4a0>
10083520c:     	ldr	x8, [x0]
100835210:     	subs	x8, x8, #0x1
100835214:     	str	x8, [x0]
100835218:     	b.ne	0x100835228 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x4a0>
10083521c:     	ldr	x8, [x0, #0x8]
100835220:     	ldr	x8, [x8, #0x30]
100835224:     	blr	x8
100835228:     	cbz	x21, 0x10083524c <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x4c4>
10083522c:     	ldr	x8, [x21]
100835230:     	subs	x8, x8, #0x1
100835234:     	str	x8, [x21]
100835238:     	b.ne	0x10083524c <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x4c4>
10083523c:     	ldr	x8, [x21, #0x8]
100835240:     	ldr	x8, [x8, #0x30]
100835244:     	mov	x0, x21
100835248:     	blr	x8
10083524c:     	mov	x23, #0x0               ; =0
100835250:     	cbnz	x19, 0x1008354c4 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x73c>
100835254:     	b	0x1008354e4 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x75c>
100835258:     	mov	x0, x20
10083525c:     	mov	w1, #0x2                ; =2
100835260:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100835264:     	mov	x23, x0
100835268:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083526c:     	ldr	x8, [x8, #0x388]
100835270:     	ldr	x9, [x8]
100835274:     	add	x9, x9, #0x1
100835278:     	str	x9, [x8]
10083527c:     	str	x8, [x0, #0x18]
100835280:     	bl	0x1008359c8 <_module_var_accessor_backend$services$config_route_service$ConfigRouteService>
100835284:     	cbz	x0, 0x1008355e0 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x858>
100835288:     	mov	x1, x0
10083528c:     	mov	w8, #0x1c               ; =28
100835290:     	str	w8, [x21, #0x28]
100835294:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100835298:     	add	x8, x8, #0xec0
10083529c:     	ldp	x2, x8, [x8]
1008352a0:     	add	x3, x8, #0x18
1008352a4:     	mov	x0, x20
1008352a8:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1008352ac:     	cbz	x0, 0x100835528 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x7a0>
1008352b0:     	str	x0, [x23, #0x20]
1008352b4:     	b	0x10083544c <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x6c4>
1008352b8:     	ldr	x8, [x20, #0x38]
1008352bc:     	ldr	x9, [x8, #0x8]
1008352c0:     	ldp	x21, x9, [x9, #0x28]
1008352c4:     	str	x9, [x8, #0x8]
1008352c8:     	mov	w8, #-0x1               ; =-1
1008352cc:     	str	w8, [x21, #0x40]
1008352d0:     	ldr	x0, [x21, #0x10]
1008352d4:     	cbz	x0, 0x1008352f8 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x570>
1008352d8:     	str	xzr, [x21, #0x10]
1008352dc:     	ldr	x8, [x0]
1008352e0:     	subs	x8, x8, #0x1
1008352e4:     	str	x8, [x0]
1008352e8:     	b.ne	0x1008352f8 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x570>
1008352ec:     	ldr	x8, [x0, #0x8]
1008352f0:     	ldr	x8, [x8, #0x30]
1008352f4:     	blr	x8
1008352f8:     	ldr	x8, [x21]
1008352fc:     	subs	x8, x8, #0x1
100835300:     	str	x8, [x21]
100835304:     	b.ne	0x100835318 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x590>
100835308:     	ldr	x8, [x21, #0x8]
10083530c:     	ldr	x8, [x8, #0x30]
100835310:     	mov	x0, x21
100835314:     	blr	x8
100835318:     	str	xzr, [x21, #0x88]
10083531c:     	mov	x0, x20
100835320:     	mov	w1, #0x2                ; =2
100835324:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100835328:     	mov	x23, x0
10083532c:     	ldr	x8, [x22]
100835330:     	add	x8, x8, #0x1
100835334:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100835338:     	ldr	x9, [x9, #0x388]
10083533c:     	str	x8, [x22]
100835340:     	ldr	x8, [x9]
100835344:     	add	x8, x8, #0x1
100835348:     	str	x8, [x9]
10083534c:     	stp	x22, x9, [x0, #0x18]
100835350:     	b	0x1008354b4 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x72c>
100835354:     	ldr	x8, [x0, #0x8]
100835358:     	ldr	x8, [x8, #0x30]
10083535c:     	blr	x8
100835360:     	ldr	x8, [x21]
100835364:     	subs	x8, x8, #0x1
100835368:     	str	x8, [x21]
10083536c:     	b.ne	0x100835180 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x3f8>
100835370:     	b	0x100835170 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x3e8>
100835374:     	ldr	x8, [x23, #0x8]
100835378:     	ldr	x8, [x8, #0x30]
10083537c:     	mov	x22, x0
100835380:     	mov	x0, x23
100835384:     	blr	x8
100835388:     	mov	x0, x22
10083538c:     	cbnz	w0, 0x10083500c <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x284>
100835390:     	sub	x1, x29, #0x60
100835394:     	mov	x0, x20
100835398:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10083539c:     	tbz	w0, #0x0, 0x100835608 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x880>
1008353a0:     	mov	w1, #0x0                ; =0
1008353a4:     	ldur	x8, [x29, #-0x50]
1008353a8:     	cbz	x8, 0x100835030 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x2a8>
1008353ac:     	ldr	x9, [x8, #0x18]
1008353b0:     	cmp	x9, x21
1008353b4:     	b.ne	0x100835030 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x2a8>
1008353b8:     	ldr	w8, [x8, #0x24]
1008353bc:     	str	w8, [x21, #0x28]
1008353c0:     	b	0x100835030 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x2a8>
1008353c4:     	mov	x0, x20
1008353c8:     	mov	w1, #0x2                ; =2
1008353cc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1008353d0:     	mov	x23, x0
1008353d4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008353d8:     	ldr	x8, [x8, #0x388]
1008353dc:     	ldr	x9, [x8]
1008353e0:     	add	x9, x9, #0x1
1008353e4:     	str	x9, [x8]
1008353e8:     	str	x8, [x0, #0x18]
1008353ec:     	bl	0x1008359c8 <_module_var_accessor_backend$services$config_route_service$ConfigRouteService>
1008353f0:     	cbz	x0, 0x100835618 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x890>
1008353f4:     	mov	x1, x0
1008353f8:     	mov	w8, #0x1a               ; =26
1008353fc:     	str	w8, [x21, #0x28]
100835400:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100835404:     	add	x8, x8, #0xec0
100835408:     	ldp	x2, x8, [x8]
10083540c:     	add	x3, x8, #0x18
100835410:     	mov	x0, x20
100835414:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100835418:     	cbz	x0, 0x100835570 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x7e8>
10083541c:     	str	x0, [x23, #0x20]
100835420:     	ldr	x0, [x20, #0x140]
100835424:     	str	x25, [x20, #0x140]
100835428:     	cbz	x0, 0x100835448 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x6c0>
10083542c:     	ldr	x8, [x0]
100835430:     	subs	x8, x8, #0x1
100835434:     	str	x8, [x0]
100835438:     	b.ne	0x100835448 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x6c0>
10083543c:     	ldr	x8, [x0, #0x8]
100835440:     	ldr	x8, [x8, #0x30]
100835444:     	blr	x8
100835448:     	mov	x22, #0x0               ; =0
10083544c:     	ldr	x8, [x20, #0x38]
100835450:     	ldr	x9, [x8, #0x8]
100835454:     	ldp	x20, x9, [x9, #0x28]
100835458:     	str	x9, [x8, #0x8]
10083545c:     	mov	w8, #-0x1               ; =-1
100835460:     	str	w8, [x20, #0x40]
100835464:     	ldr	x0, [x20, #0x10]
100835468:     	cbz	x0, 0x10083548c <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x704>
10083546c:     	str	xzr, [x20, #0x10]
100835470:     	ldr	x8, [x0]
100835474:     	subs	x8, x8, #0x1
100835478:     	str	x8, [x0]
10083547c:     	b.ne	0x10083548c <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x704>
100835480:     	ldr	x8, [x0, #0x8]
100835484:     	ldr	x8, [x8, #0x30]
100835488:     	blr	x8
10083548c:     	ldr	x8, [x20]
100835490:     	subs	x8, x8, #0x1
100835494:     	str	x8, [x20]
100835498:     	b.ne	0x1008354ac <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x724>
10083549c:     	ldr	x8, [x20, #0x8]
1008354a0:     	ldr	x8, [x8, #0x30]
1008354a4:     	mov	x0, x20
1008354a8:     	blr	x8
1008354ac:     	str	xzr, [x20, #0x88]
1008354b0:     	cbz	x22, 0x1008354c4 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x73c>
1008354b4:     	ldr	x8, [x22]
1008354b8:     	subs	x8, x8, #0x1
1008354bc:     	str	x8, [x22]
1008354c0:     	b.eq	0x100835504 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x77c>
1008354c4:     	ldr	x8, [x19]
1008354c8:     	subs	x8, x8, #0x1
1008354cc:     	str	x8, [x19]
1008354d0:     	b.ne	0x1008354e4 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x75c>
1008354d4:     	ldr	x8, [x19, #0x8]
1008354d8:     	ldr	x8, [x8, #0x30]
1008354dc:     	mov	x0, x19
1008354e0:     	blr	x8
1008354e4:     	mov	x0, x23
1008354e8:     	ldp	x29, x30, [sp, #0xd0]
1008354ec:     	ldp	x20, x19, [sp, #0xc0]
1008354f0:     	ldp	x22, x21, [sp, #0xb0]
1008354f4:     	ldp	x24, x23, [sp, #0xa0]
1008354f8:     	ldp	x26, x25, [sp, #0x90]
1008354fc:     	add	sp, sp, #0xe0
100835500:     	ret
100835504:     	ldr	x8, [x22, #0x8]
100835508:     	ldr	x8, [x8, #0x30]
10083550c:     	mov	x0, x22
100835510:     	blr	x8
100835514:     	ldr	x8, [x19]
100835518:     	subs	x8, x8, #0x1
10083551c:     	str	x8, [x19]
100835520:     	b.ne	0x1008354e4 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x75c>
100835524:     	b	0x1008354d4 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x74c>
100835528:     	ldr	q0, [x20, #0x60]
10083552c:     	stur	q0, [x29, #-0x60]
100835530:     	ldr	x8, [x20, #0x70]
100835534:     	stur	x8, [x29, #-0x50]
100835538:     	stp	xzr, xzr, [x20, #0x68]
10083553c:     	str	xzr, [x20, #0x60]
100835540:     	ldr	x8, [x23]
100835544:     	subs	x8, x8, #0x1
100835548:     	str	x8, [x23]
10083554c:     	b.ne	0x100835560 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x7d8>
100835550:     	ldr	x8, [x23, #0x8]
100835554:     	ldr	x8, [x8, #0x30]
100835558:     	mov	x0, x23
10083555c:     	blr	x8
100835560:     	mov	w1, #0x1c               ; =28
100835564:     	ldur	x23, [x29, #-0x50]
100835568:     	cbnz	x23, 0x100835094 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x30c>
10083556c:     	b	0x100834f00 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x178>
100835570:     	ldr	q0, [x20, #0x60]
100835574:     	stur	q0, [x29, #-0x60]
100835578:     	ldr	x8, [x20, #0x70]
10083557c:     	stur	x8, [x29, #-0x50]
100835580:     	stp	xzr, xzr, [x20, #0x68]
100835584:     	str	xzr, [x20, #0x60]
100835588:     	ldr	x8, [x23]
10083558c:     	subs	x8, x8, #0x1
100835590:     	str	x8, [x23]
100835594:     	b.ne	0x1008355a8 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x820>
100835598:     	ldr	x8, [x23, #0x8]
10083559c:     	ldr	x8, [x8, #0x30]
1008355a0:     	mov	x0, x23
1008355a4:     	blr	x8
1008355a8:     	mov	w1, #0x1a               ; =26
1008355ac:     	b	0x100835030 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x2a8>
1008355b0:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008355b4:     	ldr	x2, [x8, #0xea0]
1008355b8:     	sub	x1, x29, #0x60
1008355bc:     	mov	x0, x20
1008355c0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1008355c4:     	b	0x100834f2c <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x1a4>
1008355c8:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008355cc:     	ldr	x2, [x8, #0xea0]
1008355d0:     	sub	x1, x29, #0x60
1008355d4:     	mov	x0, x20
1008355d8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1008355dc:     	b	0x10083502c <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x2a4>
1008355e0:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008355e4:     	ldr	x2, [x8, #0xeb8]
1008355e8:     	sub	x1, x29, #0x60
1008355ec:     	mov	x0, x20
1008355f0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1008355f4:     	ldr	x8, [x23]
1008355f8:     	subs	x8, x8, #0x1
1008355fc:     	str	x8, [x23]
100835600:     	b.ne	0x100835560 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x7d8>
100835604:     	b	0x100835550 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x7c8>
100835608:     	mov	w1, #0x17               ; =23
10083560c:     	ldur	x8, [x29, #-0x50]
100835610:     	cbnz	x8, 0x1008353ac <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x624>
100835614:     	b	0x100835030 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x2a8>
100835618:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083561c:     	ldr	x2, [x8, #0xeb8]
100835620:     	sub	x1, x29, #0x60
100835624:     	mov	x0, x20
100835628:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10083562c:     	ldr	x8, [x23]
100835630:     	subs	x8, x8, #0x1
100835634:     	str	x8, [x23]
100835638:     	b.ne	0x1008355a8 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x820>
10083563c:     	b	0x100835598 <_impl_backend$services$config_route_service$$$function__4__parse_json_object+0x810>

0000000100835bbc <_impl_backend$services$config_route_service$$$function__5__config_file>:
100835bbc:     	sub	sp, sp, #0x60
100835bc0:     	stp	x24, x23, [sp, #0x20]
100835bc4:     	stp	x22, x21, [sp, #0x30]
100835bc8:     	stp	x20, x19, [sp, #0x40]
100835bcc:     	stp	x29, x30, [sp, #0x50]
100835bd0:     	add	x29, sp, #0x50
100835bd4:     	mov	x20, x0
100835bd8:     	ldr	x19, [x2]
100835bdc:     	adrp	x24, 0x102605000 <__MergedGlobals.78+0xd8>
100835be0:     	ldr	x21, [x24, #0xe20]
100835be4:     	cbz	x21, 0x100835c24 <_impl_backend$services$config_route_service$$$function__5__config_file+0x68>
100835be8:     	ldr	x8, [x21]
100835bec:     	cmp	x8, #0x2
100835bf0:     	b.lt	0x100835c00 <_impl_backend$services$config_route_service$$$function__5__config_file+0x44>
100835bf4:     	sub	x8, x8, #0x1
100835bf8:     	str	x8, [x21]
100835bfc:     	b	0x100835c24 <_impl_backend$services$config_route_service$$$function__5__config_file+0x68>
100835c00:     	ldr	x9, [x21, #0x10]
100835c04:     	cbz	x9, 0x100835c4c <_impl_backend$services$config_route_service$$$function__5__config_file+0x90>
100835c08:     	subs	x8, x8, #0x1
100835c0c:     	str	x8, [x21]
100835c10:     	b.ne	0x100835c24 <_impl_backend$services$config_route_service$$$function__5__config_file+0x68>
100835c14:     	ldr	x8, [x21, #0x8]
100835c18:     	ldr	x8, [x8, #0x30]
100835c1c:     	mov	x0, x21
100835c20:     	blr	x8
100835c24:     	adrp	x22, 0x102605000 <__MergedGlobals.78+0xd8>
100835c28:     	add	x22, x22, #0xd98
100835c2c:     	ldr	x1, [x22]
100835c30:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100835c34:     	ldr	x2, [x8, #0xb10]
100835c38:     	mov	x0, x20
100835c3c:     	mov	w3, #0x8                ; =8
100835c40:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100835c44:     	mov	x21, x0
100835c48:     	str	x0, [x22, #0x88]
100835c4c:     	ldr	x9, [x20, #0x38]
100835c50:     	add	x10, x21, #0x58
100835c54:     	ldr	x8, [x9, #0x8]
100835c58:     	str	x8, [x21, #0x88]
100835c5c:     	str	x10, [x9, #0x8]
100835c60:     	cbz	x8, 0x100835cac <_impl_backend$services$config_route_service$$$function__5__config_file+0xf0>
100835c64:     	ldrb	w9, [x8, #0x45]
100835c68:     	cmp	w9, #0x1
100835c6c:     	b.eq	0x100835c8c <_impl_backend$services$config_route_service$$$function__5__config_file+0xd0>
100835c70:     	ldr	x9, [x8, #0x38]
100835c74:     	ldr	x10, [x8, #0x20]
100835c78:     	ldrsw	x11, [x10, #0xa8]
100835c7c:     	add	x10, x10, x11, lsl #1
100835c80:     	add	x10, x10, #0xb8
100835c84:     	cmp	x9, x10
100835c88:     	b.lo	0x100835cac <_impl_backend$services$config_route_service$$$function__5__config_file+0xf0>
100835c8c:     	ldr	x9, [x21, #0x80]
100835c90:     	cbz	x9, 0x100835cac <_impl_backend$services$config_route_service$$$function__5__config_file+0xf0>
100835c94:     	ldr	x8, [x8, #0x28]
100835c98:     	str	x8, [x9, #0x10]
100835c9c:     	cbz	x8, 0x100835cac <_impl_backend$services$config_route_service$$$function__5__config_file+0xf0>
100835ca0:     	ldr	x9, [x8]
100835ca4:     	add	x9, x9, #0x1
100835ca8:     	str	x9, [x8]
100835cac:     	str	wzr, [x21, #0x40]
100835cb0:     	ldr	x8, [x21]
100835cb4:     	add	x8, x8, #0x1
100835cb8:     	str	x8, [x21]
100835cbc:     	mov	w8, #0x20               ; =32
100835cc0:     	str	w8, [x21, #0x28]
100835cc4:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100835cc8:     	ldr	x2, [x8, #0xe68]
100835ccc:     	mov	x0, x20
100835cd0:     	mov	x1, x19
100835cd4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100835cd8:     	cbz	x0, 0x100835d74 <_impl_backend$services$config_route_service$$$function__5__config_file+0x1b8>
100835cdc:     	mov	x23, x0
100835ce0:     	mov	x0, x20
100835ce4:     	mov	x1, x23
100835ce8:     	bl	0x10256cb54 <_OS_PATH_ABSPATH>
100835cec:     	mov	x22, x0
100835cf0:     	ldr	x8, [x23]
100835cf4:     	subs	x8, x8, #0x1
100835cf8:     	str	x8, [x23]
100835cfc:     	b.eq	0x100835d60 <_impl_backend$services$config_route_service$$$function__5__config_file+0x1a4>
100835d00:     	cbz	x22, 0x100835d74 <_impl_backend$services$config_route_service$$$function__5__config_file+0x1b8>
100835d04:     	ldr	x8, [x20, #0x38]
100835d08:     	ldr	x9, [x8, #0x8]
100835d0c:     	ldp	x20, x9, [x9, #0x28]
100835d10:     	str	x9, [x8, #0x8]
100835d14:     	mov	w8, #-0x1               ; =-1
100835d18:     	str	w8, [x20, #0x40]
100835d1c:     	ldr	x0, [x20, #0x10]
100835d20:     	cbz	x0, 0x100835d38 <_impl_backend$services$config_route_service$$$function__5__config_file+0x17c>
100835d24:     	str	xzr, [x20, #0x10]
100835d28:     	ldr	x8, [x0]
100835d2c:     	subs	x8, x8, #0x1
100835d30:     	str	x8, [x0]
100835d34:     	b.eq	0x100835f80 <_impl_backend$services$config_route_service$$$function__5__config_file+0x3c4>
100835d38:     	ldr	x8, [x20]
100835d3c:     	subs	x8, x8, #0x1
100835d40:     	str	x8, [x20]
100835d44:     	b.ne	0x100835d58 <_impl_backend$services$config_route_service$$$function__5__config_file+0x19c>
100835d48:     	ldr	x8, [x20, #0x8]
100835d4c:     	ldr	x8, [x8, #0x30]
100835d50:     	mov	x0, x20
100835d54:     	blr	x8
100835d58:     	str	xzr, [x20, #0x88]
100835d5c:     	b	0x100835f44 <_impl_backend$services$config_route_service$$$function__5__config_file+0x388>
100835d60:     	ldr	x8, [x23, #0x8]
100835d64:     	ldr	x8, [x8, #0x30]
100835d68:     	mov	x0, x23
100835d6c:     	blr	x8
100835d70:     	cbnz	x22, 0x100835d04 <_impl_backend$services$config_route_service$$$function__5__config_file+0x148>
100835d74:     	ldr	q0, [x20, #0x60]
100835d78:     	str	q0, [sp, #0x10]
100835d7c:     	ldr	x23, [x20, #0x70]
100835d80:     	stp	xzr, xzr, [x20, #0x68]
100835d84:     	str	xzr, [x20, #0x60]
100835d88:     	cbz	x23, 0x100835dc8 <_impl_backend$services$config_route_service$$$function__5__config_file+0x20c>
100835d8c:     	ldr	x8, [x23, #0x18]
100835d90:     	cmp	x8, x21
100835d94:     	b.eq	0x100835ddc <_impl_backend$services$config_route_service$$$function__5__config_file+0x220>
100835d98:     	mov	x0, x21
100835d9c:     	mov	w1, #0x20               ; =32
100835da0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100835da4:     	mov	x22, x0
100835da8:     	str	x23, [x0, #0x10]
100835dac:     	ldr	x8, [x23]
100835db0:     	cbnz	x8, 0x100835de0 <_impl_backend$services$config_route_service$$$function__5__config_file+0x224>
100835db4:     	ldr	x8, [x23, #0x8]
100835db8:     	ldr	x8, [x8, #0x30]
100835dbc:     	mov	x0, x23
100835dc0:     	blr	x8
100835dc4:     	b	0x100835de0 <_impl_backend$services$config_route_service$$$function__5__config_file+0x224>
100835dc8:     	mov	x0, x21
100835dcc:     	mov	w1, #0x20               ; =32
100835dd0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100835dd4:     	mov	x22, x0
100835dd8:     	b	0x100835de0 <_impl_backend$services$config_route_service$$$function__5__config_file+0x224>
100835ddc:     	mov	x22, x23
100835de0:     	str	x19, [sp]
100835de4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100835de8:     	add	x1, x1, #0xb26
100835dec:     	mov	x0, x21
100835df0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100835df4:     	ldr	x0, [x24, #0xe20]
100835df8:     	cmp	x21, x0
100835dfc:     	b.ne	0x100835e20 <_impl_backend$services$config_route_service$$$function__5__config_file+0x264>
100835e00:     	ldr	x8, [x0]
100835e04:     	subs	x8, x8, #0x1
100835e08:     	str	x8, [x0]
100835e0c:     	b.ne	0x100835e1c <_impl_backend$services$config_route_service$$$function__5__config_file+0x260>
100835e10:     	ldr	x8, [x0, #0x8]
100835e14:     	ldr	x8, [x8, #0x30]
100835e18:     	blr	x8
100835e1c:     	str	xzr, [x24, #0xe20]
100835e20:     	ldr	x8, [x20, #0x38]
100835e24:     	ldr	x9, [x8, #0x8]
100835e28:     	ldp	x21, x9, [x9, #0x28]
100835e2c:     	str	x9, [x8, #0x8]
100835e30:     	mov	w8, #-0x1               ; =-1
100835e34:     	str	w8, [x21, #0x40]
100835e38:     	ldr	x0, [x21, #0x10]
100835e3c:     	cbz	x0, 0x100835e54 <_impl_backend$services$config_route_service$$$function__5__config_file+0x298>
100835e40:     	str	xzr, [x21, #0x10]
100835e44:     	ldr	x8, [x0]
100835e48:     	subs	x8, x8, #0x1
100835e4c:     	str	x8, [x0]
100835e50:     	b.eq	0x100835e94 <_impl_backend$services$config_route_service$$$function__5__config_file+0x2d8>
100835e54:     	ldr	x8, [x21]
100835e58:     	subs	x8, x8, #0x1
100835e5c:     	str	x8, [x21]
100835e60:     	b.eq	0x100835eb0 <_impl_backend$services$config_route_service$$$function__5__config_file+0x2f4>
100835e64:     	str	xzr, [x21, #0x88]
100835e68:     	ldr	x8, [x19]
100835e6c:     	subs	x8, x8, #0x1
100835e70:     	str	x8, [x19]
100835e74:     	b.eq	0x100835ed4 <_impl_backend$services$config_route_service$$$function__5__config_file+0x318>
100835e78:     	ldp	x0, x21, [x20, #0x60]
100835e7c:     	ldr	x19, [x20, #0x70]
100835e80:     	ldr	q0, [sp, #0x10]
100835e84:     	str	q0, [x20, #0x60]
100835e88:     	str	x22, [x20, #0x70]
100835e8c:     	cbnz	x0, 0x100835efc <_impl_backend$services$config_route_service$$$function__5__config_file+0x340>
100835e90:     	b	0x100835f18 <_impl_backend$services$config_route_service$$$function__5__config_file+0x35c>
100835e94:     	ldr	x8, [x0, #0x8]
100835e98:     	ldr	x8, [x8, #0x30]
100835e9c:     	blr	x8
100835ea0:     	ldr	x8, [x21]
100835ea4:     	subs	x8, x8, #0x1
100835ea8:     	str	x8, [x21]
100835eac:     	b.ne	0x100835e64 <_impl_backend$services$config_route_service$$$function__5__config_file+0x2a8>
100835eb0:     	ldr	x8, [x21, #0x8]
100835eb4:     	ldr	x8, [x8, #0x30]
100835eb8:     	mov	x0, x21
100835ebc:     	blr	x8
100835ec0:     	str	xzr, [x21, #0x88]
100835ec4:     	ldr	x8, [x19]
100835ec8:     	subs	x8, x8, #0x1
100835ecc:     	str	x8, [x19]
100835ed0:     	b.ne	0x100835e78 <_impl_backend$services$config_route_service$$$function__5__config_file+0x2bc>
100835ed4:     	ldr	x8, [x19, #0x8]
100835ed8:     	ldr	x8, [x8, #0x30]
100835edc:     	mov	x0, x19
100835ee0:     	blr	x8
100835ee4:     	ldp	x0, x21, [x20, #0x60]
100835ee8:     	ldr	x19, [x20, #0x70]
100835eec:     	ldr	q0, [sp, #0x10]
100835ef0:     	str	q0, [x20, #0x60]
100835ef4:     	str	x22, [x20, #0x70]
100835ef8:     	cbz	x0, 0x100835f18 <_impl_backend$services$config_route_service$$$function__5__config_file+0x35c>
100835efc:     	ldr	x8, [x0]
100835f00:     	subs	x8, x8, #0x1
100835f04:     	str	x8, [x0]
100835f08:     	b.ne	0x100835f18 <_impl_backend$services$config_route_service$$$function__5__config_file+0x35c>
100835f0c:     	ldr	x8, [x0, #0x8]
100835f10:     	ldr	x8, [x8, #0x30]
100835f14:     	blr	x8
100835f18:     	cbz	x21, 0x100835f3c <_impl_backend$services$config_route_service$$$function__5__config_file+0x380>
100835f1c:     	ldr	x8, [x21]
100835f20:     	subs	x8, x8, #0x1
100835f24:     	str	x8, [x21]
100835f28:     	b.ne	0x100835f3c <_impl_backend$services$config_route_service$$$function__5__config_file+0x380>
100835f2c:     	ldr	x8, [x21, #0x8]
100835f30:     	ldr	x8, [x8, #0x30]
100835f34:     	mov	x0, x21
100835f38:     	blr	x8
100835f3c:     	mov	x22, #0x0               ; =0
100835f40:     	cbz	x19, 0x100835f64 <_impl_backend$services$config_route_service$$$function__5__config_file+0x3a8>
100835f44:     	ldr	x8, [x19]
100835f48:     	subs	x8, x8, #0x1
100835f4c:     	str	x8, [x19]
100835f50:     	b.ne	0x100835f64 <_impl_backend$services$config_route_service$$$function__5__config_file+0x3a8>
100835f54:     	ldr	x8, [x19, #0x8]
100835f58:     	ldr	x8, [x8, #0x30]
100835f5c:     	mov	x0, x19
100835f60:     	blr	x8
100835f64:     	mov	x0, x22
100835f68:     	ldp	x29, x30, [sp, #0x50]
100835f6c:     	ldp	x20, x19, [sp, #0x40]
100835f70:     	ldp	x22, x21, [sp, #0x30]
100835f74:     	ldp	x24, x23, [sp, #0x20]
100835f78:     	add	sp, sp, #0x60
100835f7c:     	ret
100835f80:     	ldr	x8, [x0, #0x8]
100835f84:     	ldr	x8, [x8, #0x30]
100835f88:     	blr	x8
100835f8c:     	ldr	x8, [x20]
100835f90:     	subs	x8, x8, #0x1
100835f94:     	str	x8, [x20]
100835f98:     	b.ne	0x100835d58 <_impl_backend$services$config_route_service$$$function__5__config_file+0x19c>
100835f9c:     	b	0x100835d48 <_impl_backend$services$config_route_service$$$function__5__config_file+0x18c>

0000000100835fa0 <_impl_backend$services$config_route_service$$$function__6__read_config>:
100835fa0:     	sub	sp, sp, #0x1a0
100835fa4:     	stp	x28, x27, [sp, #0x140]
100835fa8:     	stp	x26, x25, [sp, #0x150]
100835fac:     	stp	x24, x23, [sp, #0x160]
100835fb0:     	stp	x22, x21, [sp, #0x170]
100835fb4:     	stp	x20, x19, [sp, #0x180]
100835fb8:     	stp	x29, x30, [sp, #0x190]
100835fbc:     	add	x29, sp, #0x190
100835fc0:     	mov	x20, x0
100835fc4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100835fc8:     	ldr	x8, [x8, #0x10]
100835fcc:     	ldr	x8, [x8]
100835fd0:     	stur	x8, [x29, #-0x60]
100835fd4:     	ldr	x19, [x2]
100835fd8:     	stp	xzr, xzr, [x29, #-0xa0]
100835fdc:     	stur	xzr, [x29, #-0x90]
100835fe0:     	adrp	x28, 0x102605000 <__MergedGlobals.78+0xd8>
100835fe4:     	ldr	x22, [x28, #0xe28]
100835fe8:     	cbz	x22, 0x100836028 <_impl_backend$services$config_route_service$$$function__6__read_config+0x88>
100835fec:     	ldr	x8, [x22]
100835ff0:     	cmp	x8, #0x2
100835ff4:     	b.lt	0x100836004 <_impl_backend$services$config_route_service$$$function__6__read_config+0x64>
100835ff8:     	sub	x8, x8, #0x1
100835ffc:     	str	x8, [x22]
100836000:     	b	0x100836028 <_impl_backend$services$config_route_service$$$function__6__read_config+0x88>
100836004:     	ldr	x9, [x22, #0x10]
100836008:     	cbz	x9, 0x100836050 <_impl_backend$services$config_route_service$$$function__6__read_config+0xb0>
10083600c:     	subs	x8, x8, #0x1
100836010:     	str	x8, [x22]
100836014:     	b.ne	0x100836028 <_impl_backend$services$config_route_service$$$function__6__read_config+0x88>
100836018:     	ldr	x8, [x22, #0x8]
10083601c:     	ldr	x8, [x8, #0x30]
100836020:     	mov	x0, x22
100836024:     	blr	x8
100836028:     	adrp	x21, 0x102605000 <__MergedGlobals.78+0xd8>
10083602c:     	add	x21, x21, #0xdc0
100836030:     	ldr	x1, [x21]
100836034:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100836038:     	ldr	x2, [x8, #0xb10]
10083603c:     	mov	x0, x20
100836040:     	mov	w3, #0x20               ; =32
100836044:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100836048:     	mov	x22, x0
10083604c:     	str	x0, [x21, #0x68]
100836050:     	ldr	x9, [x20, #0x38]
100836054:     	add	x10, x22, #0x58
100836058:     	ldr	x8, [x9, #0x8]
10083605c:     	str	x8, [x22, #0x88]
100836060:     	str	x10, [x9, #0x8]
100836064:     	cbz	x8, 0x1008360b0 <_impl_backend$services$config_route_service$$$function__6__read_config+0x110>
100836068:     	ldrb	w9, [x8, #0x45]
10083606c:     	cmp	w9, #0x1
100836070:     	b.eq	0x100836090 <_impl_backend$services$config_route_service$$$function__6__read_config+0xf0>
100836074:     	ldr	x9, [x8, #0x38]
100836078:     	ldr	x10, [x8, #0x20]
10083607c:     	ldrsw	x11, [x10, #0xa8]
100836080:     	add	x10, x10, x11, lsl #1
100836084:     	add	x10, x10, #0xb8
100836088:     	cmp	x9, x10
10083608c:     	b.lo	0x1008360b0 <_impl_backend$services$config_route_service$$$function__6__read_config+0x110>
100836090:     	ldr	x9, [x22, #0x80]
100836094:     	cbz	x9, 0x1008360b0 <_impl_backend$services$config_route_service$$$function__6__read_config+0x110>
100836098:     	ldr	x8, [x8, #0x28]
10083609c:     	str	x8, [x9, #0x10]
1008360a0:     	cbz	x8, 0x1008360b0 <_impl_backend$services$config_route_service$$$function__6__read_config+0x110>
1008360a4:     	ldr	x9, [x8]
1008360a8:     	add	x9, x9, #0x1
1008360ac:     	str	x9, [x8]
1008360b0:     	str	wzr, [x22, #0x40]
1008360b4:     	ldr	x8, [x22]
1008360b8:     	add	x8, x8, #0x1
1008360bc:     	str	x8, [x22]
1008360c0:     	mov	w8, #0x23               ; =35
1008360c4:     	str	w8, [x22, #0x28]
1008360c8:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008360cc:     	ldr	x2, [x8, #0xed0]
1008360d0:     	mov	x0, x20
1008360d4:     	mov	x1, x19
1008360d8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1008360dc:     	mov	x21, x0
1008360e0:     	cbz	x0, 0x100836158 <_impl_backend$services$config_route_service$$$function__6__read_config+0x1b8>
1008360e4:     	mov	x0, x20
1008360e8:     	mov	x1, x21
1008360ec:     	bl	0x10256c80c <_OS_PATH_FILE_EXISTS>
1008360f0:     	cbz	x0, 0x1008361f8 <_impl_backend$services$config_route_service$$$function__6__read_config+0x258>
1008360f4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008360f8:     	ldr	x8, [x8, #0x3a0]
1008360fc:     	cmp	x0, x8
100836100:     	b.eq	0x100836668 <_impl_backend$services$config_route_service$$$function__6__read_config+0x6c8>
100836104:     	mov	w23, #0x0               ; =0
100836108:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083610c:     	ldr	x8, [x8, #0x380]
100836110:     	cmp	x0, x8
100836114:     	b.eq	0x1008361dc <_impl_backend$services$config_route_service$$$function__6__read_config+0x23c>
100836118:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083611c:     	ldr	x8, [x8, #0x388]
100836120:     	cmp	x0, x8
100836124:     	b.eq	0x1008361dc <_impl_backend$services$config_route_service$$$function__6__read_config+0x23c>
100836128:     	ldr	x8, [x0, #0x8]
10083612c:     	ldr	x9, [x8, #0x60]
100836130:     	cbz	x9, 0x1008361b4 <_impl_backend$services$config_route_service$$$function__6__read_config+0x214>
100836134:     	ldr	x9, [x9, #0x48]
100836138:     	cbz	x9, 0x1008361b4 <_impl_backend$services$config_route_service$$$function__6__read_config+0x214>
10083613c:     	mov	x24, x0
100836140:     	blr	x9
100836144:     	sxtw	x0, w0
100836148:     	cmp	x0, #0x0
10083614c:     	b.le	0x1008361d4 <_impl_backend$services$config_route_service$$$function__6__read_config+0x234>
100836150:     	mov	w23, #0x1               ; =1
100836154:     	b	0x1008361d8 <_impl_backend$services$config_route_service$$$function__6__read_config+0x238>
100836158:     	mov	x26, #0x0               ; =0
10083615c:     	mov	x23, #0x0               ; =0
100836160:     	ldr	q0, [x20, #0x60]
100836164:     	stur	q0, [x29, #-0xa0]
100836168:     	ldr	x8, [x20, #0x70]
10083616c:     	stur	x8, [x29, #-0x90]
100836170:     	stp	xzr, xzr, [x20, #0x68]
100836174:     	str	xzr, [x20, #0x60]
100836178:     	mov	w1, #0x23               ; =35
10083617c:     	mov	x24, x8
100836180:     	cbz	x8, 0x100836224 <_impl_backend$services$config_route_service$$$function__6__read_config+0x284>
100836184:     	ldr	x8, [x24, #0x18]
100836188:     	cmp	x8, x22
10083618c:     	b.eq	0x100836260 <_impl_backend$services$config_route_service$$$function__6__read_config+0x2c0>
100836190:     	mov	x0, x22
100836194:     	bl	0x102443930 <_MAKE_TRACEBACK>
100836198:     	str	x24, [x0, #0x10]
10083619c:     	ldr	x8, [x24]
1008361a0:     	add	x8, x8, #0x1
1008361a4:     	str	x8, [x24]
1008361a8:     	ldur	x8, [x29, #-0x90]
1008361ac:     	cbnz	x8, 0x100836234 <_impl_backend$services$config_route_service$$$function__6__read_config+0x294>
1008361b0:     	b	0x10083625c <_impl_backend$services$config_route_service$$$function__6__read_config+0x2bc>
1008361b4:     	ldr	x9, [x8, #0x70]
1008361b8:     	cbz	x9, 0x100836644 <_impl_backend$services$config_route_service$$$function__6__read_config+0x6a4>
1008361bc:     	ldr	x9, [x9]
1008361c0:     	cbz	x9, 0x100836644 <_impl_backend$services$config_route_service$$$function__6__read_config+0x6a4>
1008361c4:     	mov	x24, x0
1008361c8:     	blr	x9
1008361cc:     	cmp	x0, #0x0
1008361d0:     	b.gt	0x100836150 <_impl_backend$services$config_route_service$$$function__6__read_config+0x1b0>
1008361d4:     	csetm	w23, ne
1008361d8:     	mov	x0, x24
1008361dc:     	ldr	x8, [x0]
1008361e0:     	subs	x8, x8, #0x1
1008361e4:     	str	x8, [x0]
1008361e8:     	b.eq	0x10083667c <_impl_backend$services$config_route_service$$$function__6__read_config+0x6dc>
1008361ec:     	cbz	w23, 0x10083668c <_impl_backend$services$config_route_service$$$function__6__read_config+0x6ec>
1008361f0:     	cmn	w23, #0x1
1008361f4:     	b.ne	0x100836490 <_impl_backend$services$config_route_service$$$function__6__read_config+0x4f0>
1008361f8:     	mov	x26, #0x0               ; =0
1008361fc:     	mov	x23, #0x0               ; =0
100836200:     	ldr	q0, [x20, #0x60]
100836204:     	stur	q0, [x29, #-0xa0]
100836208:     	ldr	x8, [x20, #0x70]
10083620c:     	stur	x8, [x29, #-0x90]
100836210:     	stp	xzr, xzr, [x20, #0x68]
100836214:     	str	xzr, [x20, #0x60]
100836218:     	mov	w1, #0x24               ; =36
10083621c:     	mov	x24, x8
100836220:     	cbnz	x8, 0x100836184 <_impl_backend$services$config_route_service$$$function__6__read_config+0x1e4>
100836224:     	mov	x0, x22
100836228:     	bl	0x102443930 <_MAKE_TRACEBACK>
10083622c:     	ldur	x8, [x29, #-0x90]
100836230:     	cbz	x8, 0x10083625c <_impl_backend$services$config_route_service$$$function__6__read_config+0x2bc>
100836234:     	ldr	x9, [x8]
100836238:     	subs	x9, x9, #0x1
10083623c:     	str	x9, [x8]
100836240:     	b.ne	0x10083625c <_impl_backend$services$config_route_service$$$function__6__read_config+0x2bc>
100836244:     	ldr	x9, [x8, #0x8]
100836248:     	ldr	x9, [x9, #0x30]
10083624c:     	mov	x24, x0
100836250:     	mov	x0, x8
100836254:     	blr	x9
100836258:     	mov	x0, x24
10083625c:     	stur	x0, [x29, #-0x90]
100836260:     	stp	x23, x26, [sp, #0x10]
100836264:     	stp	x19, x21, [sp]
100836268:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10083626c:     	add	x1, x1, #0xc2b
100836270:     	mov	x0, x22
100836274:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100836278:     	ldr	x0, [x28, #0xe28]
10083627c:     	cmp	x22, x0
100836280:     	b.ne	0x1008362a4 <_impl_backend$services$config_route_service$$$function__6__read_config+0x304>
100836284:     	ldr	x8, [x0]
100836288:     	subs	x8, x8, #0x1
10083628c:     	str	x8, [x0]
100836290:     	b.ne	0x1008362a0 <_impl_backend$services$config_route_service$$$function__6__read_config+0x300>
100836294:     	ldr	x8, [x0, #0x8]
100836298:     	ldr	x8, [x8, #0x30]
10083629c:     	blr	x8
1008362a0:     	str	xzr, [x28, #0xe28]
1008362a4:     	ldr	x8, [x20, #0x38]
1008362a8:     	ldr	x9, [x8, #0x8]
1008362ac:     	ldp	x22, x9, [x9, #0x28]
1008362b0:     	str	x9, [x8, #0x8]
1008362b4:     	mov	w8, #-0x1               ; =-1
1008362b8:     	str	w8, [x22, #0x40]
1008362bc:     	ldr	x0, [x22, #0x10]
1008362c0:     	cbz	x0, 0x1008362d8 <_impl_backend$services$config_route_service$$$function__6__read_config+0x338>
1008362c4:     	str	xzr, [x22, #0x10]
1008362c8:     	ldr	x8, [x0]
1008362cc:     	subs	x8, x8, #0x1
1008362d0:     	str	x8, [x0]
1008362d4:     	b.eq	0x100836470 <_impl_backend$services$config_route_service$$$function__6__read_config+0x4d0>
1008362d8:     	ldr	x8, [x22]
1008362dc:     	subs	x8, x8, #0x1
1008362e0:     	str	x8, [x22]
1008362e4:     	b.ne	0x1008362f8 <_impl_backend$services$config_route_service$$$function__6__read_config+0x358>
1008362e8:     	ldr	x8, [x22, #0x8]
1008362ec:     	ldr	x8, [x8, #0x30]
1008362f0:     	mov	x0, x22
1008362f4:     	blr	x8
1008362f8:     	str	xzr, [x22, #0x88]
1008362fc:     	ldur	q0, [x29, #-0xa0]
100836300:     	str	q0, [sp, #0x30]
100836304:     	ldur	x8, [x29, #-0x90]
100836308:     	str	x8, [sp, #0x40]
10083630c:     	stp	xzr, xzr, [x29, #-0xa0]
100836310:     	stur	xzr, [x29, #-0x90]
100836314:     	cbz	x21, 0x100836338 <_impl_backend$services$config_route_service$$$function__6__read_config+0x398>
100836318:     	ldr	x8, [x21]
10083631c:     	subs	x8, x8, #0x1
100836320:     	str	x8, [x21]
100836324:     	b.ne	0x100836338 <_impl_backend$services$config_route_service$$$function__6__read_config+0x398>
100836328:     	ldr	x8, [x21, #0x8]
10083632c:     	ldr	x8, [x8, #0x30]
100836330:     	mov	x0, x21
100836334:     	blr	x8
100836338:     	cbz	x23, 0x10083635c <_impl_backend$services$config_route_service$$$function__6__read_config+0x3bc>
10083633c:     	ldr	x8, [x23]
100836340:     	subs	x8, x8, #0x1
100836344:     	str	x8, [x23]
100836348:     	b.ne	0x10083635c <_impl_backend$services$config_route_service$$$function__6__read_config+0x3bc>
10083634c:     	ldr	x8, [x23, #0x8]
100836350:     	ldr	x8, [x8, #0x30]
100836354:     	mov	x0, x23
100836358:     	blr	x8
10083635c:     	cbz	x26, 0x100836380 <_impl_backend$services$config_route_service$$$function__6__read_config+0x3e0>
100836360:     	ldr	x8, [x26]
100836364:     	subs	x8, x8, #0x1
100836368:     	str	x8, [x26]
10083636c:     	b.ne	0x100836380 <_impl_backend$services$config_route_service$$$function__6__read_config+0x3e0>
100836370:     	ldr	x8, [x26, #0x8]
100836374:     	ldr	x8, [x8, #0x30]
100836378:     	mov	x0, x26
10083637c:     	blr	x8
100836380:     	ldr	q0, [sp, #0x30]
100836384:     	stur	q0, [x29, #-0xa0]
100836388:     	ldr	x8, [sp, #0x40]
10083638c:     	stur	x8, [x29, #-0x90]
100836390:     	ldr	x8, [x19]
100836394:     	subs	x8, x8, #0x1
100836398:     	str	x8, [x19]
10083639c:     	b.ne	0x1008363b0 <_impl_backend$services$config_route_service$$$function__6__read_config+0x410>
1008363a0:     	ldr	x8, [x19, #0x8]
1008363a4:     	ldr	x8, [x8, #0x30]
1008363a8:     	mov	x0, x19
1008363ac:     	blr	x8
1008363b0:     	ldur	x8, [x29, #-0x90]
1008363b4:     	ldp	x0, x21, [x20, #0x60]
1008363b8:     	ldr	x19, [x20, #0x70]
1008363bc:     	ldur	q0, [x29, #-0xa0]
1008363c0:     	str	q0, [x20, #0x60]
1008363c4:     	str	x8, [x20, #0x70]
1008363c8:     	cbz	x0, 0x1008363e8 <_impl_backend$services$config_route_service$$$function__6__read_config+0x448>
1008363cc:     	ldr	x8, [x0]
1008363d0:     	subs	x8, x8, #0x1
1008363d4:     	str	x8, [x0]
1008363d8:     	b.ne	0x1008363e8 <_impl_backend$services$config_route_service$$$function__6__read_config+0x448>
1008363dc:     	ldr	x8, [x0, #0x8]
1008363e0:     	ldr	x8, [x8, #0x30]
1008363e4:     	blr	x8
1008363e8:     	cbz	x21, 0x10083640c <_impl_backend$services$config_route_service$$$function__6__read_config+0x46c>
1008363ec:     	ldr	x8, [x21]
1008363f0:     	subs	x8, x8, #0x1
1008363f4:     	str	x8, [x21]
1008363f8:     	b.ne	0x10083640c <_impl_backend$services$config_route_service$$$function__6__read_config+0x46c>
1008363fc:     	ldr	x8, [x21, #0x8]
100836400:     	ldr	x8, [x8, #0x30]
100836404:     	mov	x0, x21
100836408:     	blr	x8
10083640c:     	mov	x27, #0x0               ; =0
100836410:     	cbz	x19, 0x100836434 <_impl_backend$services$config_route_service$$$function__6__read_config+0x494>
100836414:     	ldr	x8, [x19]
100836418:     	subs	x8, x8, #0x1
10083641c:     	str	x8, [x19]
100836420:     	b.ne	0x100836434 <_impl_backend$services$config_route_service$$$function__6__read_config+0x494>
100836424:     	ldr	x8, [x19, #0x8]
100836428:     	ldr	x8, [x8, #0x30]
10083642c:     	mov	x0, x19
100836430:     	blr	x8
100836434:     	ldur	x8, [x29, #-0x60]
100836438:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083643c:     	ldr	x9, [x9, #0x10]
100836440:     	ldr	x9, [x9]
100836444:     	cmp	x9, x8
100836448:     	b.ne	0x100836fa8 <_impl_backend$services$config_route_service$$$function__6__read_config+0x1008>
10083644c:     	mov	x0, x27
100836450:     	ldp	x29, x30, [sp, #0x190]
100836454:     	ldp	x20, x19, [sp, #0x180]
100836458:     	ldp	x22, x21, [sp, #0x170]
10083645c:     	ldp	x24, x23, [sp, #0x160]
100836460:     	ldp	x26, x25, [sp, #0x150]
100836464:     	ldp	x28, x27, [sp, #0x140]
100836468:     	add	sp, sp, #0x1a0
10083646c:     	ret
100836470:     	ldr	x8, [x0, #0x8]
100836474:     	ldr	x8, [x8, #0x30]
100836478:     	blr	x8
10083647c:     	ldr	x8, [x22]
100836480:     	subs	x8, x8, #0x1
100836484:     	str	x8, [x22]
100836488:     	b.ne	0x1008362f8 <_impl_backend$services$config_route_service$$$function__6__read_config+0x358>
10083648c:     	b	0x1008362e8 <_impl_backend$services$config_route_service$$$function__6__read_config+0x348>
100836490:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100836494:     	add	x26, x26, #0xf78
100836498:     	ldr	x2, [x26, #0x1a0]
10083649c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008364a0:     	ldr	x4, [x8, #0xed8]
1008364a4:     	str	xzr, [sp]
1008364a8:     	mov	x0, x20
1008364ac:     	mov	x1, x21
1008364b0:     	mov	x3, #0x0                ; =0
1008364b4:     	mov	x5, #0x0                ; =0
1008364b8:     	mov	x6, #0x0                ; =0
1008364bc:     	mov	x7, #0x0                ; =0
1008364c0:     	bl	0x10240c868 <_BUILTIN_OPEN>
1008364c4:     	cbz	x0, 0x100836610 <_impl_backend$services$config_route_service$$$function__6__read_config+0x670>
1008364c8:     	mov	x25, x0
1008364cc:     	ldr	x2, [x26, #0xb0]
1008364d0:     	mov	x0, x20
1008364d4:     	mov	x1, x25
1008364d8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1008364dc:     	mov	x24, x0
1008364e0:     	cbz	x0, 0x10083678c <_impl_backend$services$config_route_service$$$function__6__read_config+0x7ec>
1008364e4:     	mov	w8, #0x26               ; =38
1008364e8:     	str	w8, [x22, #0x28]
1008364ec:     	mov	x0, x20
1008364f0:     	mov	x1, x24
1008364f4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1008364f8:     	mov	x23, x0
1008364fc:     	ldr	x8, [x24]
100836500:     	subs	x8, x8, #0x1
100836504:     	str	x8, [x24]
100836508:     	b.ne	0x10083651c <_impl_backend$services$config_route_service$$$function__6__read_config+0x57c>
10083650c:     	ldr	x8, [x24, #0x8]
100836510:     	ldr	x8, [x8, #0x30]
100836514:     	mov	x0, x24
100836518:     	blr	x8
10083651c:     	cbz	x23, 0x100836794 <_impl_backend$services$config_route_service$$$function__6__read_config+0x7f4>
100836520:     	ldr	x2, [x26, #0xb8]
100836524:     	mov	x0, x20
100836528:     	mov	x1, x25
10083652c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100836530:     	mov	x24, x0
100836534:     	cbz	x0, 0x100836798 <_impl_backend$services$config_route_service$$$function__6__read_config+0x7f8>
100836538:     	ldr	x8, [x23]
10083653c:     	add	x8, x8, #0x1
100836540:     	str	x8, [x23]
100836544:     	bl	0x100835640 <_module_var_accessor_backend$services$config_route_service$json>
100836548:     	cbz	x0, 0x100836f78 <_impl_backend$services$config_route_service$$$function__6__read_config+0xfd8>
10083654c:     	mov	x1, x0
100836550:     	mov	w8, #0x28               ; =40
100836554:     	str	w8, [x22, #0x28]
100836558:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083655c:     	ldr	x2, [x8, #0xee0]
100836560:     	mov	x0, x20
100836564:     	mov	x3, x23
100836568:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10083656c:     	cbz	x0, 0x100836874 <_impl_backend$services$config_route_service$$$function__6__read_config+0x8d4>
100836570:     	mov	x26, x0
100836574:     	mov	w8, #0x26               ; =38
100836578:     	str	w8, [x22, #0x28]
10083657c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100836580:     	ldr	x2, [x8, #0xee8]
100836584:     	mov	x0, x20
100836588:     	mov	x1, x24
10083658c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100836590:     	cbz	x0, 0x100836ee0 <_impl_backend$services$config_route_service$$$function__6__read_config+0xf40>
100836594:     	ldr	x8, [x0]
100836598:     	subs	x8, x8, #0x1
10083659c:     	str	x8, [x0]
1008365a0:     	b.eq	0x100836a48 <_impl_backend$services$config_route_service$$$function__6__read_config+0xaa8>
1008365a4:     	ldr	x8, [x25]
1008365a8:     	subs	x8, x8, #0x1
1008365ac:     	str	x8, [x25]
1008365b0:     	b.eq	0x100836a64 <_impl_backend$services$config_route_service$$$function__6__read_config+0xac4>
1008365b4:     	ldr	x8, [x23]
1008365b8:     	subs	x8, x8, #0x1
1008365bc:     	str	x8, [x23]
1008365c0:     	b.eq	0x100836a84 <_impl_backend$services$config_route_service$$$function__6__read_config+0xae4>
1008365c4:     	ldr	x8, [x24]
1008365c8:     	subs	x8, x8, #0x1
1008365cc:     	str	x8, [x24]
1008365d0:     	b.eq	0x100836aa4 <_impl_backend$services$config_route_service$$$function__6__read_config+0xb04>
1008365d4:     	cbz	x26, 0x100836ab8 <_impl_backend$services$config_route_service$$$function__6__read_config+0xb18>
1008365d8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008365dc:     	ldr	x1, [x1, #0x98]
1008365e0:     	mov	x0, x26
1008365e4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1008365e8:     	cbz	w0, 0x100836c68 <_impl_backend$services$config_route_service$$$function__6__read_config+0xcc8>
1008365ec:     	cmn	w0, #0x1
1008365f0:     	b.ne	0x100836c78 <_impl_backend$services$config_route_service$$$function__6__read_config+0xcd8>
1008365f4:     	ldr	q0, [x20, #0x60]
1008365f8:     	stur	q0, [x29, #-0xa0]
1008365fc:     	ldr	x8, [x20, #0x70]
100836600:     	stur	x8, [x29, #-0x90]
100836604:     	stp	xzr, xzr, [x20, #0x68]
100836608:     	str	xzr, [x20, #0x60]
10083660c:     	b	0x100836b0c <_impl_backend$services$config_route_service$$$function__6__read_config+0xb6c>
100836610:     	mov	x27, #0x0               ; =0
100836614:     	mov	x26, #0x0               ; =0
100836618:     	ldr	q0, [x20, #0x60]
10083661c:     	stur	q0, [x29, #-0xa0]
100836620:     	ldr	x8, [x20, #0x70]
100836624:     	stur	x8, [x29, #-0x90]
100836628:     	stp	xzr, xzr, [x20, #0x68]
10083662c:     	str	xzr, [x20, #0x60]
100836630:     	str	x8, [sp, #0x60]
100836634:     	ldur	q0, [x29, #-0xa0]
100836638:     	str	q0, [sp, #0x50]
10083663c:     	mov	w1, #0x26               ; =38
100836640:     	b	0x100836854 <_impl_backend$services$config_route_service$$$function__6__read_config+0x8b4>
100836644:     	ldr	x8, [x8, #0x68]
100836648:     	cbz	x8, 0x100836668 <_impl_backend$services$config_route_service$$$function__6__read_config+0x6c8>
10083664c:     	ldr	x8, [x8]
100836650:     	cbz	x8, 0x100836668 <_impl_backend$services$config_route_service$$$function__6__read_config+0x6c8>
100836654:     	mov	x24, x0
100836658:     	blr	x8
10083665c:     	cmp	x0, #0x0
100836660:     	b.gt	0x100836150 <_impl_backend$services$config_route_service$$$function__6__read_config+0x1b0>
100836664:     	b	0x1008361d4 <_impl_backend$services$config_route_service$$$function__6__read_config+0x234>
100836668:     	mov	w23, #0x1               ; =1
10083666c:     	ldr	x8, [x0]
100836670:     	subs	x8, x8, #0x1
100836674:     	str	x8, [x0]
100836678:     	b.ne	0x1008361ec <_impl_backend$services$config_route_service$$$function__6__read_config+0x24c>
10083667c:     	ldr	x8, [x0, #0x8]
100836680:     	ldr	x8, [x8, #0x30]
100836684:     	blr	x8
100836688:     	cbnz	w23, 0x1008361f0 <_impl_backend$services$config_route_service$$$function__6__read_config+0x250>
10083668c:     	mov	x0, x20
100836690:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100836694:     	mov	x27, x0
100836698:     	mov	x26, #0x0               ; =0
10083669c:     	mov	x23, #0x0               ; =0
1008366a0:     	ldr	x8, [x20, #0x38]
1008366a4:     	ldr	x9, [x8, #0x8]
1008366a8:     	ldp	x20, x9, [x9, #0x28]
1008366ac:     	str	x9, [x8, #0x8]
1008366b0:     	mov	w8, #-0x1               ; =-1
1008366b4:     	str	w8, [x20, #0x40]
1008366b8:     	ldr	x0, [x20, #0x10]
1008366bc:     	cbz	x0, 0x1008366e0 <_impl_backend$services$config_route_service$$$function__6__read_config+0x740>
1008366c0:     	str	xzr, [x20, #0x10]
1008366c4:     	ldr	x8, [x0]
1008366c8:     	subs	x8, x8, #0x1
1008366cc:     	str	x8, [x0]
1008366d0:     	b.ne	0x1008366e0 <_impl_backend$services$config_route_service$$$function__6__read_config+0x740>
1008366d4:     	ldr	x8, [x0, #0x8]
1008366d8:     	ldr	x8, [x8, #0x30]
1008366dc:     	blr	x8
1008366e0:     	ldr	x8, [x20]
1008366e4:     	subs	x8, x8, #0x1
1008366e8:     	str	x8, [x20]
1008366ec:     	b.eq	0x10083670c <_impl_backend$services$config_route_service$$$function__6__read_config+0x76c>
1008366f0:     	str	xzr, [x20, #0x88]
1008366f4:     	ldr	x8, [x21]
1008366f8:     	subs	x8, x8, #0x1
1008366fc:     	str	x8, [x21]
100836700:     	b.eq	0x100836730 <_impl_backend$services$config_route_service$$$function__6__read_config+0x790>
100836704:     	cbnz	x23, 0x100836744 <_impl_backend$services$config_route_service$$$function__6__read_config+0x7a4>
100836708:     	b	0x100836764 <_impl_backend$services$config_route_service$$$function__6__read_config+0x7c4>
10083670c:     	ldr	x8, [x20, #0x8]
100836710:     	ldr	x8, [x8, #0x30]
100836714:     	mov	x0, x20
100836718:     	blr	x8
10083671c:     	str	xzr, [x20, #0x88]
100836720:     	ldr	x8, [x21]
100836724:     	subs	x8, x8, #0x1
100836728:     	str	x8, [x21]
10083672c:     	b.ne	0x100836704 <_impl_backend$services$config_route_service$$$function__6__read_config+0x764>
100836730:     	ldr	x8, [x21, #0x8]
100836734:     	ldr	x8, [x8, #0x30]
100836738:     	mov	x0, x21
10083673c:     	blr	x8
100836740:     	cbz	x23, 0x100836764 <_impl_backend$services$config_route_service$$$function__6__read_config+0x7c4>
100836744:     	ldr	x8, [x23]
100836748:     	subs	x8, x8, #0x1
10083674c:     	str	x8, [x23]
100836750:     	b.ne	0x100836764 <_impl_backend$services$config_route_service$$$function__6__read_config+0x7c4>
100836754:     	ldr	x8, [x23, #0x8]
100836758:     	ldr	x8, [x8, #0x30]
10083675c:     	mov	x0, x23
100836760:     	blr	x8
100836764:     	cbz	x26, 0x100836414 <_impl_backend$services$config_route_service$$$function__6__read_config+0x474>
100836768:     	ldr	x8, [x26]
10083676c:     	subs	x8, x8, #0x1
100836770:     	str	x8, [x26]
100836774:     	b.ne	0x100836414 <_impl_backend$services$config_route_service$$$function__6__read_config+0x474>
100836778:     	ldr	x8, [x26, #0x8]
10083677c:     	ldr	x8, [x8, #0x30]
100836780:     	mov	x0, x26
100836784:     	blr	x8
100836788:     	b	0x100836414 <_impl_backend$services$config_route_service$$$function__6__read_config+0x474>
10083678c:     	mov	x23, #0x0               ; =0
100836790:     	b	0x100836798 <_impl_backend$services$config_route_service$$$function__6__read_config+0x7f8>
100836794:     	mov	x24, #0x0               ; =0
100836798:     	mov	x26, #0x0               ; =0
10083679c:     	mov	x27, #0x0               ; =0
1008367a0:     	ldr	q0, [x20, #0x60]
1008367a4:     	stur	q0, [x29, #-0xa0]
1008367a8:     	ldr	x8, [x20, #0x70]
1008367ac:     	stur	x8, [x29, #-0x90]
1008367b0:     	stp	xzr, xzr, [x20, #0x68]
1008367b4:     	str	xzr, [x20, #0x60]
1008367b8:     	mov	w1, #0x26               ; =38
1008367bc:     	ldur	q0, [x29, #-0xa0]
1008367c0:     	str	q0, [sp, #0x50]
1008367c4:     	ldur	x8, [x29, #-0x90]
1008367c8:     	str	x8, [sp, #0x60]
1008367cc:     	stp	xzr, xzr, [x29, #-0x98]
1008367d0:     	stur	xzr, [x29, #-0xa0]
1008367d4:     	ldr	x8, [x25]
1008367d8:     	subs	x8, x8, #0x1
1008367dc:     	str	x8, [x25]
1008367e0:     	b.ne	0x1008367fc <_impl_backend$services$config_route_service$$$function__6__read_config+0x85c>
1008367e4:     	ldr	x8, [x25, #0x8]
1008367e8:     	ldr	x8, [x8, #0x30]
1008367ec:     	mov	x0, x25
1008367f0:     	mov	x25, x1
1008367f4:     	blr	x8
1008367f8:     	mov	x1, x25
1008367fc:     	cbz	x23, 0x100836828 <_impl_backend$services$config_route_service$$$function__6__read_config+0x888>
100836800:     	ldr	x8, [x23]
100836804:     	subs	x8, x8, #0x1
100836808:     	str	x8, [x23]
10083680c:     	b.ne	0x100836828 <_impl_backend$services$config_route_service$$$function__6__read_config+0x888>
100836810:     	ldr	x8, [x23, #0x8]
100836814:     	ldr	x8, [x8, #0x30]
100836818:     	mov	x0, x23
10083681c:     	mov	x23, x1
100836820:     	blr	x8
100836824:     	mov	x1, x23
100836828:     	cbz	x24, 0x100836854 <_impl_backend$services$config_route_service$$$function__6__read_config+0x8b4>
10083682c:     	ldr	x8, [x24]
100836830:     	subs	x8, x8, #0x1
100836834:     	str	x8, [x24]
100836838:     	b.ne	0x100836854 <_impl_backend$services$config_route_service$$$function__6__read_config+0x8b4>
10083683c:     	ldr	x8, [x24, #0x8]
100836840:     	ldr	x8, [x8, #0x30]
100836844:     	mov	x0, x24
100836848:     	mov	x23, x1
10083684c:     	blr	x8
100836850:     	mov	x1, x23
100836854:     	ldr	q0, [sp, #0x50]
100836858:     	stur	q0, [x29, #-0xa0]
10083685c:     	ldr	x8, [sp, #0x60]
100836860:     	stur	x8, [x29, #-0x90]
100836864:     	mov	x23, x27
100836868:     	mov	x24, x8
10083686c:     	cbnz	x8, 0x100836184 <_impl_backend$services$config_route_service$$$function__6__read_config+0x1e4>
100836870:     	b	0x100836224 <_impl_backend$services$config_route_service$$$function__6__read_config+0x284>
100836874:     	ldr	q0, [x20, #0x60]
100836878:     	stur	q0, [x29, #-0xa0]
10083687c:     	ldr	x8, [x20, #0x70]
100836880:     	stur	x8, [x29, #-0x90]
100836884:     	stp	xzr, xzr, [x20, #0x68]
100836888:     	str	xzr, [x20, #0x60]
10083688c:     	ldur	q0, [x29, #-0xa0]
100836890:     	stur	q0, [x29, #-0xc0]
100836894:     	ldur	x8, [x29, #-0x90]
100836898:     	stur	x8, [x29, #-0xb0]
10083689c:     	stp	xzr, xzr, [x29, #-0x98]
1008368a0:     	stur	xzr, [x29, #-0xa0]
1008368a4:     	ldr	x27, [x20, #0x140]
1008368a8:     	cbz	x27, 0x1008368b8 <_impl_backend$services$config_route_service$$$function__6__read_config+0x918>
1008368ac:     	ldr	x8, [x27]
1008368b0:     	add	x8, x8, #0x1
1008368b4:     	str	x8, [x27]
1008368b8:     	ldur	x26, [x29, #-0xb0]
1008368bc:     	mov	x0, x22
1008368c0:     	mov	w1, #0x28               ; =40
1008368c4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1008368c8:     	cbz	x26, 0x1008368dc <_impl_backend$services$config_route_service$$$function__6__read_config+0x93c>
1008368cc:     	str	x26, [x0, #0x10]
1008368d0:     	ldr	x8, [x26]
1008368d4:     	add	x8, x8, #0x1
1008368d8:     	str	x8, [x26]
1008368dc:     	ldur	x8, [x29, #-0xb0]
1008368e0:     	cbz	x8, 0x10083690c <_impl_backend$services$config_route_service$$$function__6__read_config+0x96c>
1008368e4:     	ldr	x9, [x8]
1008368e8:     	subs	x9, x9, #0x1
1008368ec:     	str	x9, [x8]
1008368f0:     	b.ne	0x10083690c <_impl_backend$services$config_route_service$$$function__6__read_config+0x96c>
1008368f4:     	ldr	x9, [x8, #0x8]
1008368f8:     	ldr	x9, [x9, #0x30]
1008368fc:     	mov	x26, x0
100836900:     	mov	x0, x8
100836904:     	blr	x9
100836908:     	mov	x0, x26
10083690c:     	str	x27, [sp, #0x28]
100836910:     	stur	x0, [x29, #-0xb0]
100836914:     	sub	x1, x29, #0xc0
100836918:     	mov	x0, x20
10083691c:     	bl	0x100835764 <_PUBLISH_CURRENT_EXCEPTION>
100836920:     	ldr	x8, [x20, #0x140]
100836924:     	ldr	x26, [x8, #0x8]
100836928:     	bl	0x100835640 <_module_var_accessor_backend$services$config_route_service$json>
10083692c:     	cbz	x0, 0x100836f90 <_impl_backend$services$config_route_service$$$function__6__read_config+0xff0>
100836930:     	mov	x1, x0
100836934:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100836938:     	ldr	x2, [x8, #0xeb0]
10083693c:     	mov	x0, x20
100836940:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100836944:     	cbz	x0, 0x10083698c <_impl_backend$services$config_route_service$$$function__6__read_config+0x9ec>
100836948:     	mov	x27, x0
10083694c:     	mov	x0, x20
100836950:     	mov	x1, x26
100836954:     	mov	x2, x27
100836958:     	bl	0x1008358a4 <_EXCEPTION_MATCH_BOOL>
10083695c:     	mov	x26, x0
100836960:     	ldr	x8, [x27]
100836964:     	subs	x8, x8, #0x1
100836968:     	str	x8, [x27]
10083696c:     	b.ne	0x100836980 <_impl_backend$services$config_route_service$$$function__6__read_config+0x9e0>
100836970:     	ldr	x8, [x27, #0x8]
100836974:     	ldr	x8, [x8, #0x30]
100836978:     	mov	x0, x27
10083697c:     	blr	x8
100836980:     	cbz	w26, 0x100836c8c <_impl_backend$services$config_route_service$$$function__6__read_config+0xcec>
100836984:     	cmn	w26, #0x1
100836988:     	b.ne	0x100836cc4 <_impl_backend$services$config_route_service$$$function__6__read_config+0xd24>
10083698c:     	ldr	q0, [x20, #0x60]
100836990:     	stur	q0, [x29, #-0xa0]
100836994:     	ldr	x8, [x20, #0x70]
100836998:     	stur	x8, [x29, #-0x90]
10083699c:     	stp	xzr, xzr, [x20, #0x68]
1008369a0:     	str	xzr, [x20, #0x60]
1008369a4:     	mov	w1, #0x29               ; =41
1008369a8:     	ldr	x27, [sp, #0x28]
1008369ac:     	ldur	q0, [x29, #-0xa0]
1008369b0:     	str	q0, [sp, #0xb0]
1008369b4:     	ldur	x8, [x29, #-0x90]
1008369b8:     	str	x8, [sp, #0xc0]
1008369bc:     	stp	xzr, xzr, [x29, #-0x98]
1008369c0:     	stur	xzr, [x29, #-0xa0]
1008369c4:     	ldr	x0, [x20, #0x140]
1008369c8:     	str	x27, [x20, #0x140]
1008369cc:     	cbz	x0, 0x1008369f8 <_impl_backend$services$config_route_service$$$function__6__read_config+0xa58>
1008369d0:     	ldr	x8, [x0]
1008369d4:     	subs	x8, x8, #0x1
1008369d8:     	str	x8, [x0]
1008369dc:     	b.ne	0x1008369f8 <_impl_backend$services$config_route_service$$$function__6__read_config+0xa58>
1008369e0:     	ldr	x8, [x0, #0x8]
1008369e4:     	ldr	x8, [x8, #0x30]
1008369e8:     	mov	x26, x1
1008369ec:     	blr	x8
1008369f0:     	mov	x1, x26
1008369f4:     	ldr	x27, [x20, #0x140]
1008369f8:     	ldr	q0, [sp, #0xb0]
1008369fc:     	str	q0, [sp, #0x90]
100836a00:     	ldr	x8, [sp, #0xc0]
100836a04:     	str	x8, [sp, #0xa0]
100836a08:     	stp	xzr, xzr, [x29, #-0x98]
100836a0c:     	stur	xzr, [x29, #-0xa0]
100836a10:     	cbz	x27, 0x100836a20 <_impl_backend$services$config_route_service$$$function__6__read_config+0xa80>
100836a14:     	ldr	x8, [x27]
100836a18:     	add	x8, x8, #0x1
100836a1c:     	str	x8, [x27]
100836a20:     	ldr	x26, [sp, #0xa0]
100836a24:     	cbz	x26, 0x100836b1c <_impl_backend$services$config_route_service$$$function__6__read_config+0xb7c>
100836a28:     	cbz	w1, 0x100836b58 <_impl_backend$services$config_route_service$$$function__6__read_config+0xbb8>
100836a2c:     	mov	x0, x22
100836a30:     	bl	0x102443930 <_MAKE_TRACEBACK>
100836a34:     	str	x26, [x0, #0x10]
100836a38:     	ldr	x8, [x26]
100836a3c:     	add	x8, x8, #0x1
100836a40:     	str	x8, [x26]
100836a44:     	b	0x100836b24 <_impl_backend$services$config_route_service$$$function__6__read_config+0xb84>
100836a48:     	ldr	x8, [x0, #0x8]
100836a4c:     	ldr	x8, [x8, #0x30]
100836a50:     	blr	x8
100836a54:     	ldr	x8, [x25]
100836a58:     	subs	x8, x8, #0x1
100836a5c:     	str	x8, [x25]
100836a60:     	b.ne	0x1008365b4 <_impl_backend$services$config_route_service$$$function__6__read_config+0x614>
100836a64:     	ldr	x8, [x25, #0x8]
100836a68:     	ldr	x8, [x8, #0x30]
100836a6c:     	mov	x0, x25
100836a70:     	blr	x8
100836a74:     	ldr	x8, [x23]
100836a78:     	subs	x8, x8, #0x1
100836a7c:     	str	x8, [x23]
100836a80:     	b.ne	0x1008365c4 <_impl_backend$services$config_route_service$$$function__6__read_config+0x624>
100836a84:     	ldr	x8, [x23, #0x8]
100836a88:     	ldr	x8, [x8, #0x30]
100836a8c:     	mov	x0, x23
100836a90:     	blr	x8
100836a94:     	ldr	x8, [x24]
100836a98:     	subs	x8, x8, #0x1
100836a9c:     	str	x8, [x24]
100836aa0:     	b.ne	0x1008365d4 <_impl_backend$services$config_route_service$$$function__6__read_config+0x634>
100836aa4:     	ldr	x8, [x24, #0x8]
100836aa8:     	ldr	x8, [x8, #0x30]
100836aac:     	mov	x0, x24
100836ab0:     	blr	x8
100836ab4:     	cbnz	x26, 0x1008365d8 <_impl_backend$services$config_route_service$$$function__6__read_config+0x638>
100836ab8:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100836abc:     	ldr	x2, [x8, #0xe80]
100836ac0:     	sub	x1, x29, #0xa0
100836ac4:     	mov	x0, x20
100836ac8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100836acc:     	ldur	x8, [x29, #-0xa0]
100836ad0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100836ad4:     	ldr	x9, [x9, #0x388]
100836ad8:     	cmp	x8, x9
100836adc:     	b.eq	0x100836afc <_impl_backend$services$config_route_service$$$function__6__read_config+0xb5c>
100836ae0:     	cbz	x8, 0x100836afc <_impl_backend$services$config_route_service$$$function__6__read_config+0xb5c>
100836ae4:     	sub	x8, x29, #0xa0
100836ae8:     	sub	x1, x29, #0xa0
100836aec:     	orr	x2, x8, #0x8
100836af0:     	add	x3, x8, #0x10
100836af4:     	mov	x0, x20
100836af8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100836afc:     	ldur	x1, [x29, #-0x98]
100836b00:     	ldr	x0, [x20, #0x140]
100836b04:     	bl	0x100837054 <_CHAIN_EXCEPTION>
100836b08:     	mov	x26, #0x0               ; =0
100836b0c:     	mov	w1, #0x2b               ; =43
100836b10:     	ldur	x24, [x29, #-0x90]
100836b14:     	cbnz	x24, 0x100836184 <_impl_backend$services$config_route_service$$$function__6__read_config+0x1e4>
100836b18:     	b	0x100836224 <_impl_backend$services$config_route_service$$$function__6__read_config+0x284>
100836b1c:     	mov	x0, x22
100836b20:     	bl	0x102443930 <_MAKE_TRACEBACK>
100836b24:     	ldr	x8, [sp, #0xa0]
100836b28:     	cbz	x8, 0x100836b54 <_impl_backend$services$config_route_service$$$function__6__read_config+0xbb4>
100836b2c:     	ldr	x9, [x8]
100836b30:     	subs	x9, x9, #0x1
100836b34:     	str	x9, [x8]
100836b38:     	b.ne	0x100836b54 <_impl_backend$services$config_route_service$$$function__6__read_config+0xbb4>
100836b3c:     	ldr	x9, [x8, #0x8]
100836b40:     	ldr	x9, [x9, #0x30]
100836b44:     	mov	x26, x0
100836b48:     	mov	x0, x8
100836b4c:     	blr	x9
100836b50:     	mov	x0, x26
100836b54:     	str	x0, [sp, #0xa0]
100836b58:     	add	x1, sp, #0x90
100836b5c:     	mov	x0, x20
100836b60:     	bl	0x100835764 <_PUBLISH_CURRENT_EXCEPTION>
100836b64:     	ldr	x8, [x20, #0x140]
100836b68:     	ldr	x1, [x8, #0x8]
100836b6c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100836b70:     	ldr	x8, [x8, #0xc0]
100836b74:     	ldr	x2, [x8]
100836b78:     	mov	x0, x20
100836b7c:     	bl	0x1008358a4 <_EXCEPTION_MATCH_BOOL>
100836b80:     	mov	x26, x0
100836b84:     	cbz	w0, 0x100836c34 <_impl_backend$services$config_route_service$$$function__6__read_config+0xc94>
100836b88:     	str	w26, [sp, #0x28]
100836b8c:     	mov	x26, x27
100836b90:     	ldr	x8, [x20, #0x140]
100836b94:     	ldr	x9, [x8, #0x8]
100836b98:     	ldr	x10, [x8, #0x28]
100836b9c:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100836ba0:     	ldr	x11, [x11, #0x388]
100836ba4:     	cmp	x10, #0x0
100836ba8:     	csel	x10, x11, x10, eq
100836bac:     	mov	w11, #0x26              ; =38
100836bb0:     	str	w11, [x22, #0x28]
100836bb4:     	stp	x9, x8, [x29, #-0x80]
100836bb8:     	stur	x10, [x29, #-0x70]
100836bbc:     	sub	x2, x29, #0x80
100836bc0:     	mov	x0, x20
100836bc4:     	mov	x1, x24
100836bc8:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100836bcc:     	cbz	x0, 0x100836d64 <_impl_backend$services$config_route_service$$$function__6__read_config+0xdc4>
100836bd0:     	mov	x27, x0
100836bd4:     	bl	0x100834cc8 <_CHECK_IF_TRUE>
100836bd8:     	ldr	x8, [x27]
100836bdc:     	subs	x8, x8, #0x1
100836be0:     	str	x8, [x27]
100836be4:     	b.ne	0x100836c00 <_impl_backend$services$config_route_service$$$function__6__read_config+0xc60>
100836be8:     	ldr	x8, [x27, #0x8]
100836bec:     	ldr	x8, [x8, #0x30]
100836bf0:     	str	w0, [sp, #0x24]
100836bf4:     	mov	x0, x27
100836bf8:     	blr	x8
100836bfc:     	ldr	w0, [sp, #0x24]
100836c00:     	mov	x27, x26
100836c04:     	cbz	w0, 0x100836e50 <_impl_backend$services$config_route_service$$$function__6__read_config+0xeb0>
100836c08:     	cmn	w0, #0x1
100836c0c:     	ldr	w26, [sp, #0x28]
100836c10:     	b.ne	0x100836e74 <_impl_backend$services$config_route_service$$$function__6__read_config+0xed4>
100836c14:     	ldr	q0, [x20, #0x60]
100836c18:     	stur	q0, [x29, #-0xa0]
100836c1c:     	ldr	x8, [x20, #0x70]
100836c20:     	stur	x8, [x29, #-0x90]
100836c24:     	stp	xzr, xzr, [x20, #0x68]
100836c28:     	str	xzr, [x20, #0x60]
100836c2c:     	mov	w1, #0x26               ; =38
100836c30:     	b	0x100836d88 <_impl_backend$services$config_route_service$$$function__6__read_config+0xde8>
100836c34:     	sub	x1, x29, #0xa0
100836c38:     	mov	x0, x20
100836c3c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100836c40:     	tbz	w0, #0x0, 0x100836e64 <_impl_backend$services$config_route_service$$$function__6__read_config+0xec4>
100836c44:     	mov	w1, #0x0                ; =0
100836c48:     	ldur	x8, [x29, #-0x90]
100836c4c:     	cbz	x8, 0x100836d88 <_impl_backend$services$config_route_service$$$function__6__read_config+0xde8>
100836c50:     	ldr	x9, [x8, #0x18]
100836c54:     	cmp	x9, x22
100836c58:     	b.ne	0x100836d88 <_impl_backend$services$config_route_service$$$function__6__read_config+0xde8>
100836c5c:     	ldr	w8, [x8, #0x24]
100836c60:     	str	w8, [x22, #0x28]
100836c64:     	b	0x100836d88 <_impl_backend$services$config_route_service$$$function__6__read_config+0xde8>
100836c68:     	mov	x0, x20
100836c6c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100836c70:     	mov	x27, x0
100836c74:     	b	0x1008366a0 <_impl_backend$services$config_route_service$$$function__6__read_config+0x700>
100836c78:     	ldr	x8, [x26]
100836c7c:     	add	x8, x8, #0x1
100836c80:     	str	x8, [x26]
100836c84:     	mov	x27, x26
100836c88:     	b	0x1008366a0 <_impl_backend$services$config_route_service$$$function__6__read_config+0x700>
100836c8c:     	sub	x1, x29, #0xa0
100836c90:     	mov	x0, x20
100836c94:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100836c98:     	ldr	x27, [sp, #0x28]
100836c9c:     	tbz	w0, #0x0, 0x100836fac <_impl_backend$services$config_route_service$$$function__6__read_config+0x100c>
100836ca0:     	mov	w1, #0x0                ; =0
100836ca4:     	ldur	x8, [x29, #-0x90]
100836ca8:     	cbz	x8, 0x1008369ac <_impl_backend$services$config_route_service$$$function__6__read_config+0xa0c>
100836cac:     	ldr	x9, [x8, #0x18]
100836cb0:     	cmp	x9, x22
100836cb4:     	b.ne	0x1008369ac <_impl_backend$services$config_route_service$$$function__6__read_config+0xa0c>
100836cb8:     	ldr	w8, [x8, #0x24]
100836cbc:     	str	w8, [x22, #0x28]
100836cc0:     	b	0x1008369ac <_impl_backend$services$config_route_service$$$function__6__read_config+0xa0c>
100836cc4:     	mov	x0, x20
100836cc8:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100836ccc:     	mov	x27, x0
100836cd0:     	ldr	x0, [x20, #0x140]
100836cd4:     	ldr	x8, [sp, #0x28]
100836cd8:     	str	x8, [x20, #0x140]
100836cdc:     	cbz	x0, 0x100836cfc <_impl_backend$services$config_route_service$$$function__6__read_config+0xd5c>
100836ce0:     	ldr	x8, [x0]
100836ce4:     	subs	x8, x8, #0x1
100836ce8:     	str	x8, [x0]
100836cec:     	b.ne	0x100836cfc <_impl_backend$services$config_route_service$$$function__6__read_config+0xd5c>
100836cf0:     	ldr	x8, [x0, #0x8]
100836cf4:     	ldr	x8, [x8, #0x30]
100836cf8:     	blr	x8
100836cfc:     	mov	w8, #0x26               ; =38
100836d00:     	str	w8, [x22, #0x28]
100836d04:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100836d08:     	ldr	x2, [x8, #0xee8]
100836d0c:     	mov	x0, x20
100836d10:     	mov	x1, x24
100836d14:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100836d18:     	cbz	x0, 0x100836edc <_impl_backend$services$config_route_service$$$function__6__read_config+0xf3c>
100836d1c:     	ldr	x8, [x0]
100836d20:     	subs	x8, x8, #0x1
100836d24:     	str	x8, [x0]
100836d28:     	b.eq	0x100836f04 <_impl_backend$services$config_route_service$$$function__6__read_config+0xf64>
100836d2c:     	ldr	x8, [x25]
100836d30:     	subs	x8, x8, #0x1
100836d34:     	str	x8, [x25]
100836d38:     	b.eq	0x100836f20 <_impl_backend$services$config_route_service$$$function__6__read_config+0xf80>
100836d3c:     	ldr	x8, [x23]
100836d40:     	subs	x8, x8, #0x1
100836d44:     	str	x8, [x23]
100836d48:     	b.eq	0x100836f40 <_impl_backend$services$config_route_service$$$function__6__read_config+0xfa0>
100836d4c:     	ldr	x8, [x24]
100836d50:     	subs	x8, x8, #0x1
100836d54:     	str	x8, [x24]
100836d58:     	b.eq	0x100836f60 <_impl_backend$services$config_route_service$$$function__6__read_config+0xfc0>
100836d5c:     	mov	x26, #0x0               ; =0
100836d60:     	b	0x1008366a0 <_impl_backend$services$config_route_service$$$function__6__read_config+0x700>
100836d64:     	ldr	q0, [x20, #0x60]
100836d68:     	stur	q0, [x29, #-0xa0]
100836d6c:     	ldr	x8, [x20, #0x70]
100836d70:     	stur	x8, [x29, #-0x90]
100836d74:     	stp	xzr, xzr, [x20, #0x68]
100836d78:     	str	xzr, [x20, #0x60]
100836d7c:     	mov	w1, #0x26               ; =38
100836d80:     	mov	x27, x26
100836d84:     	ldr	w26, [sp, #0x28]
100836d88:     	ldur	q0, [x29, #-0xa0]
100836d8c:     	stur	q0, [x29, #-0x80]
100836d90:     	ldur	x8, [x29, #-0x90]
100836d94:     	stur	x8, [x29, #-0x70]
100836d98:     	stp	xzr, xzr, [x29, #-0x98]
100836d9c:     	stur	xzr, [x29, #-0xa0]
100836da0:     	ldr	x0, [x20, #0x140]
100836da4:     	str	x27, [x20, #0x140]
100836da8:     	cbz	x0, 0x100836dd0 <_impl_backend$services$config_route_service$$$function__6__read_config+0xe30>
100836dac:     	ldr	x8, [x0]
100836db0:     	subs	x8, x8, #0x1
100836db4:     	str	x8, [x0]
100836db8:     	b.ne	0x100836dd0 <_impl_backend$services$config_route_service$$$function__6__read_config+0xe30>
100836dbc:     	ldr	x8, [x0, #0x8]
100836dc0:     	ldr	x8, [x8, #0x30]
100836dc4:     	mov	x27, x1
100836dc8:     	blr	x8
100836dcc:     	mov	x1, x27
100836dd0:     	ldur	q0, [x29, #-0x80]
100836dd4:     	str	q0, [sp, #0x70]
100836dd8:     	ldur	x8, [x29, #-0x70]
100836ddc:     	str	x8, [sp, #0x80]
100836de0:     	stp	xzr, xzr, [x29, #-0x98]
100836de4:     	stur	xzr, [x29, #-0xa0]
100836de8:     	cbz	w26, 0x100836e04 <_impl_backend$services$config_route_service$$$function__6__read_config+0xe64>
100836dec:     	mov	x26, #0x0               ; =0
100836df0:     	ldur	q0, [x29, #-0x80]
100836df4:     	stur	q0, [x29, #-0xa0]
100836df8:     	ldur	x8, [x29, #-0x70]
100836dfc:     	stur	x8, [x29, #-0x90]
100836e00:     	b	0x100836efc <_impl_backend$services$config_route_service$$$function__6__read_config+0xf5c>
100836e04:     	mov	x26, x1
100836e08:     	mov	w8, #0x26               ; =38
100836e0c:     	str	w8, [x22, #0x28]
100836e10:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100836e14:     	ldr	x2, [x8, #0xee8]
100836e18:     	mov	x0, x20
100836e1c:     	mov	x1, x24
100836e20:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100836e24:     	cbz	x0, 0x100836eb4 <_impl_backend$services$config_route_service$$$function__6__read_config+0xf14>
100836e28:     	ldr	x8, [x0]
100836e2c:     	subs	x8, x8, #0x1
100836e30:     	str	x8, [x0]
100836e34:     	mov	x1, x26
100836e38:     	b.ne	0x100836dec <_impl_backend$services$config_route_service$$$function__6__read_config+0xe4c>
100836e3c:     	ldr	x8, [x0, #0x8]
100836e40:     	ldr	x8, [x8, #0x30]
100836e44:     	blr	x8
100836e48:     	mov	x1, x26
100836e4c:     	b	0x100836dec <_impl_backend$services$config_route_service$$$function__6__read_config+0xe4c>
100836e50:     	sub	x1, x29, #0xa0
100836e54:     	mov	x0, x20
100836e58:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100836e5c:     	ldr	w26, [sp, #0x28]
100836e60:     	tbnz	w0, #0x0, 0x100836c44 <_impl_backend$services$config_route_service$$$function__6__read_config+0xca4>
100836e64:     	mov	w1, #0x26               ; =38
100836e68:     	ldur	x8, [x29, #-0x90]
100836e6c:     	cbnz	x8, 0x100836c50 <_impl_backend$services$config_route_service$$$function__6__read_config+0xcb0>
100836e70:     	b	0x100836d88 <_impl_backend$services$config_route_service$$$function__6__read_config+0xde8>
100836e74:     	ldr	x0, [x20, #0x140]
100836e78:     	str	x27, [x20, #0x140]
100836e7c:     	cbz	x0, 0x100836e9c <_impl_backend$services$config_route_service$$$function__6__read_config+0xefc>
100836e80:     	ldr	x8, [x0]
100836e84:     	subs	x8, x8, #0x1
100836e88:     	str	x8, [x0]
100836e8c:     	b.ne	0x100836e9c <_impl_backend$services$config_route_service$$$function__6__read_config+0xefc>
100836e90:     	ldr	x8, [x0, #0x8]
100836e94:     	ldr	x8, [x8, #0x30]
100836e98:     	blr	x8
100836e9c:     	mov	x26, #0x0               ; =0
100836ea0:     	ldr	x8, [x25]
100836ea4:     	subs	x8, x8, #0x1
100836ea8:     	str	x8, [x25]
100836eac:     	b.ne	0x1008365b4 <_impl_backend$services$config_route_service$$$function__6__read_config+0x614>
100836eb0:     	b	0x100836a64 <_impl_backend$services$config_route_service$$$function__6__read_config+0xac4>
100836eb4:     	ldr	q0, [x20, #0x60]
100836eb8:     	stur	q0, [x29, #-0xa0]
100836ebc:     	ldr	x8, [x20, #0x70]
100836ec0:     	stur	x8, [x29, #-0x90]
100836ec4:     	stp	xzr, xzr, [x20, #0x68]
100836ec8:     	str	xzr, [x20, #0x60]
100836ecc:     	add	x0, sp, #0x70
100836ed0:     	bl	0x100836fbc <_RELEASE_ERROR_OCCURRED_STATE>
100836ed4:     	mov	x26, #0x0               ; =0
100836ed8:     	b	0x100836ef8 <_impl_backend$services$config_route_service$$$function__6__read_config+0xf58>
100836edc:     	mov	x26, #0x0               ; =0
100836ee0:     	ldr	q0, [x20, #0x60]
100836ee4:     	stur	q0, [x29, #-0xa0]
100836ee8:     	ldr	x8, [x20, #0x70]
100836eec:     	stur	x8, [x29, #-0x90]
100836ef0:     	stp	xzr, xzr, [x20, #0x68]
100836ef4:     	str	xzr, [x20, #0x60]
100836ef8:     	mov	w1, #0x26               ; =38
100836efc:     	mov	x27, x23
100836f00:     	b	0x1008367bc <_impl_backend$services$config_route_service$$$function__6__read_config+0x81c>
100836f04:     	ldr	x8, [x0, #0x8]
100836f08:     	ldr	x8, [x8, #0x30]
100836f0c:     	blr	x8
100836f10:     	ldr	x8, [x25]
100836f14:     	subs	x8, x8, #0x1
100836f18:     	str	x8, [x25]
100836f1c:     	b.ne	0x100836d3c <_impl_backend$services$config_route_service$$$function__6__read_config+0xd9c>
100836f20:     	ldr	x8, [x25, #0x8]
100836f24:     	ldr	x8, [x8, #0x30]
100836f28:     	mov	x0, x25
100836f2c:     	blr	x8
100836f30:     	ldr	x8, [x23]
100836f34:     	subs	x8, x8, #0x1
100836f38:     	str	x8, [x23]
100836f3c:     	b.ne	0x100836d4c <_impl_backend$services$config_route_service$$$function__6__read_config+0xdac>
100836f40:     	ldr	x8, [x23, #0x8]
100836f44:     	ldr	x8, [x8, #0x30]
100836f48:     	mov	x0, x23
100836f4c:     	blr	x8
100836f50:     	ldr	x8, [x24]
100836f54:     	subs	x8, x8, #0x1
100836f58:     	str	x8, [x24]
100836f5c:     	b.ne	0x100836d5c <_impl_backend$services$config_route_service$$$function__6__read_config+0xdbc>
100836f60:     	ldr	x8, [x24, #0x8]
100836f64:     	ldr	x8, [x8, #0x30]
100836f68:     	mov	x0, x24
100836f6c:     	blr	x8
100836f70:     	mov	x26, #0x0               ; =0
100836f74:     	b	0x1008366a0 <_impl_backend$services$config_route_service$$$function__6__read_config+0x700>
100836f78:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100836f7c:     	ldr	x2, [x8, #0xea0]
100836f80:     	sub	x1, x29, #0xa0
100836f84:     	mov	x0, x20
100836f88:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100836f8c:     	b	0x10083688c <_impl_backend$services$config_route_service$$$function__6__read_config+0x8ec>
100836f90:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100836f94:     	ldr	x2, [x8, #0xea0]
100836f98:     	sub	x1, x29, #0xa0
100836f9c:     	mov	x0, x20
100836fa0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100836fa4:     	b	0x1008369a4 <_impl_backend$services$config_route_service$$$function__6__read_config+0xa04>
100836fa8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100836fac:     	mov	w1, #0x27               ; =39
100836fb0:     	ldur	x8, [x29, #-0x90]
100836fb4:     	cbnz	x8, 0x100836cac <_impl_backend$services$config_route_service$$$function__6__read_config+0xd0c>
100836fb8:     	b	0x1008369ac <_impl_backend$services$config_route_service$$$function__6__read_config+0xa0c>

0000000100837124 <_impl_backend$services$config_route_service$$$function__7__write_config>:
100837124:     	sub	sp, sp, #0x160
100837128:     	stp	x28, x27, [sp, #0x100]
10083712c:     	stp	x26, x25, [sp, #0x110]
100837130:     	stp	x24, x23, [sp, #0x120]
100837134:     	stp	x22, x21, [sp, #0x130]
100837138:     	stp	x20, x19, [sp, #0x140]
10083713c:     	stp	x29, x30, [sp, #0x150]
100837140:     	add	x29, sp, #0x150
100837144:     	mov	x21, x0
100837148:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083714c:     	ldr	x8, [x8, #0x10]
100837150:     	ldr	x8, [x8]
100837154:     	stur	x8, [x29, #-0x60]
100837158:     	ldp	x20, x19, [x2]
10083715c:     	stp	xzr, xzr, [sp, #0x90]
100837160:     	str	xzr, [sp, #0xa0]
100837164:     	adrp	x28, 0x102605000 <__MergedGlobals.78+0xd8>
100837168:     	ldr	x23, [x28, #0xe30]
10083716c:     	cbz	x23, 0x1008371ac <_impl_backend$services$config_route_service$$$function__7__write_config+0x88>
100837170:     	ldr	x8, [x23]
100837174:     	cmp	x8, #0x2
100837178:     	b.lt	0x100837188 <_impl_backend$services$config_route_service$$$function__7__write_config+0x64>
10083717c:     	sub	x8, x8, #0x1
100837180:     	str	x8, [x23]
100837184:     	b	0x1008371ac <_impl_backend$services$config_route_service$$$function__7__write_config+0x88>
100837188:     	ldr	x9, [x23, #0x10]
10083718c:     	cbz	x9, 0x1008371d4 <_impl_backend$services$config_route_service$$$function__7__write_config+0xb0>
100837190:     	subs	x8, x8, #0x1
100837194:     	str	x8, [x23]
100837198:     	b.ne	0x1008371ac <_impl_backend$services$config_route_service$$$function__7__write_config+0x88>
10083719c:     	ldr	x8, [x23, #0x8]
1008371a0:     	ldr	x8, [x8, #0x30]
1008371a4:     	mov	x0, x23
1008371a8:     	blr	x8
1008371ac:     	adrp	x22, 0x102605000 <__MergedGlobals.78+0xd8>
1008371b0:     	add	x22, x22, #0xdd8
1008371b4:     	ldr	x1, [x22]
1008371b8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1008371bc:     	ldr	x2, [x8, #0xb10]
1008371c0:     	mov	x0, x21
1008371c4:     	mov	w3, #0x20               ; =32
1008371c8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1008371cc:     	mov	x23, x0
1008371d0:     	str	x0, [x22, #0x58]
1008371d4:     	ldr	x9, [x21, #0x38]
1008371d8:     	add	x10, x23, #0x58
1008371dc:     	ldr	x8, [x9, #0x8]
1008371e0:     	str	x8, [x23, #0x88]
1008371e4:     	str	x10, [x9, #0x8]
1008371e8:     	cbz	x8, 0x100837234 <_impl_backend$services$config_route_service$$$function__7__write_config+0x110>
1008371ec:     	ldrb	w9, [x8, #0x45]
1008371f0:     	cmp	w9, #0x1
1008371f4:     	b.eq	0x100837214 <_impl_backend$services$config_route_service$$$function__7__write_config+0xf0>
1008371f8:     	ldr	x9, [x8, #0x38]
1008371fc:     	ldr	x10, [x8, #0x20]
100837200:     	ldrsw	x11, [x10, #0xa8]
100837204:     	add	x10, x10, x11, lsl #1
100837208:     	add	x10, x10, #0xb8
10083720c:     	cmp	x9, x10
100837210:     	b.lo	0x100837234 <_impl_backend$services$config_route_service$$$function__7__write_config+0x110>
100837214:     	ldr	x9, [x23, #0x80]
100837218:     	cbz	x9, 0x100837234 <_impl_backend$services$config_route_service$$$function__7__write_config+0x110>
10083721c:     	ldr	x8, [x8, #0x28]
100837220:     	str	x8, [x9, #0x10]
100837224:     	cbz	x8, 0x100837234 <_impl_backend$services$config_route_service$$$function__7__write_config+0x110>
100837228:     	ldr	x9, [x8]
10083722c:     	add	x9, x9, #0x1
100837230:     	str	x9, [x8]
100837234:     	str	wzr, [x23, #0x40]
100837238:     	ldr	x8, [x23]
10083723c:     	add	x8, x8, #0x1
100837240:     	str	x8, [x23]
100837244:     	mov	w8, #0x2e               ; =46
100837248:     	str	w8, [x23, #0x28]
10083724c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100837250:     	ldr	x2, [x8, #0xed0]
100837254:     	mov	x0, x21
100837258:     	mov	x1, x20
10083725c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100837260:     	mov	x22, x0
100837264:     	cbz	x0, 0x10083749c <_impl_backend$services$config_route_service$$$function__7__write_config+0x378>
100837268:     	bl	0x1024101dc <_IMPORT_HARD_OS>
10083726c:     	mov	x1, x0
100837270:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100837274:     	ldr	x2, [x8, #0xef0]
100837278:     	mov	x0, x21
10083727c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100837280:     	cbz	x0, 0x100837540 <_impl_backend$services$config_route_service$$$function__7__write_config+0x41c>
100837284:     	mov	x24, x0
100837288:     	mov	x0, x21
10083728c:     	mov	x1, x22
100837290:     	bl	0x10256caac <_OS_PATH_DIRNAME>
100837294:     	cbz	x0, 0x1008374c4 <_impl_backend$services$config_route_service$$$function__7__write_config+0x3a0>
100837298:     	mov	x25, x0
10083729c:     	mov	w8, #0x2f               ; =47
1008372a0:     	str	w8, [x23, #0x28]
1008372a4:     	stur	x0, [x29, #-0x80]
1008372a8:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008372ac:     	add	x8, x8, #0xef8
1008372b0:     	ldp	x9, x4, [x8]
1008372b4:     	sub	x2, x29, #0x80
1008372b8:     	add	x3, x9, #0x18
1008372bc:     	mov	x0, x21
1008372c0:     	mov	x1, x24
1008372c4:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
1008372c8:     	mov	x26, x0
1008372cc:     	ldr	x8, [x24]
1008372d0:     	subs	x8, x8, #0x1
1008372d4:     	str	x8, [x24]
1008372d8:     	b.eq	0x10083750c <_impl_backend$services$config_route_service$$$function__7__write_config+0x3e8>
1008372dc:     	ldr	x8, [x25]
1008372e0:     	subs	x8, x8, #0x1
1008372e4:     	str	x8, [x25]
1008372e8:     	b.eq	0x10083752c <_impl_backend$services$config_route_service$$$function__7__write_config+0x408>
1008372ec:     	cbz	x26, 0x100837540 <_impl_backend$services$config_route_service$$$function__7__write_config+0x41c>
1008372f0:     	ldr	x8, [x26]
1008372f4:     	subs	x8, x8, #0x1
1008372f8:     	str	x8, [x26]
1008372fc:     	b.ne	0x100837310 <_impl_backend$services$config_route_service$$$function__7__write_config+0x1ec>
100837300:     	ldr	x8, [x26, #0x8]
100837304:     	ldr	x8, [x8, #0x30]
100837308:     	mov	x0, x26
10083730c:     	blr	x8
100837310:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100837314:     	add	x27, x27, #0xf78
100837318:     	ldr	x2, [x27, #0x1a8]
10083731c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100837320:     	ldr	x4, [x8, #0xf08]
100837324:     	str	xzr, [sp]
100837328:     	mov	x0, x21
10083732c:     	mov	x1, x22
100837330:     	mov	x3, #0x0                ; =0
100837334:     	mov	x5, #0x0                ; =0
100837338:     	mov	x6, #0x0                ; =0
10083733c:     	mov	x7, #0x0                ; =0
100837340:     	bl	0x10240c868 <_BUILTIN_OPEN>
100837344:     	cbz	x0, 0x100837594 <_impl_backend$services$config_route_service$$$function__7__write_config+0x470>
100837348:     	mov	x26, x0
10083734c:     	ldr	x2, [x27, #0xb0]
100837350:     	mov	x0, x21
100837354:     	mov	x1, x26
100837358:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10083735c:     	mov	x25, x0
100837360:     	cbz	x0, 0x1008375c4 <_impl_backend$services$config_route_service$$$function__7__write_config+0x4a0>
100837364:     	mov	w8, #0x30               ; =48
100837368:     	str	w8, [x23, #0x28]
10083736c:     	mov	x0, x21
100837370:     	mov	x1, x25
100837374:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100837378:     	mov	x24, x0
10083737c:     	ldr	x8, [x25]
100837380:     	subs	x8, x8, #0x1
100837384:     	str	x8, [x25]
100837388:     	b.ne	0x10083739c <_impl_backend$services$config_route_service$$$function__7__write_config+0x278>
10083738c:     	ldr	x8, [x25, #0x8]
100837390:     	ldr	x8, [x8, #0x30]
100837394:     	mov	x0, x25
100837398:     	blr	x8
10083739c:     	cbz	x24, 0x1008375cc <_impl_backend$services$config_route_service$$$function__7__write_config+0x4a8>
1008373a0:     	ldr	x2, [x27, #0xb8]
1008373a4:     	mov	x0, x21
1008373a8:     	mov	x1, x26
1008373ac:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1008373b0:     	mov	x25, x0
1008373b4:     	cbz	x0, 0x1008375d0 <_impl_backend$services$config_route_service$$$function__7__write_config+0x4ac>
1008373b8:     	ldr	x8, [x24]
1008373bc:     	add	x8, x8, #0x1
1008373c0:     	str	x8, [x24]
1008373c4:     	bl	0x100835640 <_module_var_accessor_backend$services$config_route_service$json>
1008373c8:     	cbz	x0, 0x100837d60 <_impl_backend$services$config_route_service$$$function__7__write_config+0xc3c>
1008373cc:     	mov	x1, x0
1008373d0:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008373d4:     	ldr	x2, [x8, #0xf10]
1008373d8:     	mov	x0, x21
1008373dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008373e0:     	cbz	x0, 0x10083791c <_impl_backend$services$config_route_service$$$function__7__write_config+0x7f8>
1008373e4:     	mov	x27, x0
1008373e8:     	mov	w8, #0x31               ; =49
1008373ec:     	str	w8, [x23, #0x28]
1008373f0:     	stp	x19, x24, [x29, #-0x80]
1008373f4:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008373f8:     	add	x8, x8, #0xf18
1008373fc:     	ldp	x9, x4, [x8]
100837400:     	sub	x2, x29, #0x80
100837404:     	add	x3, x9, #0x18
100837408:     	mov	x0, x21
10083740c:     	mov	x1, x27
100837410:     	bl	0x10241bfa0 <_CALL_FUNCTION_WITH_ARGS2_KW_SPLIT>
100837414:     	ldr	x8, [x27]
100837418:     	subs	x8, x8, #0x1
10083741c:     	str	x8, [x27]
100837420:     	b.ne	0x10083743c <_impl_backend$services$config_route_service$$$function__7__write_config+0x318>
100837424:     	ldr	x8, [x27, #0x8]
100837428:     	ldr	x8, [x8, #0x30]
10083742c:     	str	x0, [sp, #0x28]
100837430:     	mov	x0, x27
100837434:     	blr	x8
100837438:     	ldr	x0, [sp, #0x28]
10083743c:     	cbz	x0, 0x10083791c <_impl_backend$services$config_route_service$$$function__7__write_config+0x7f8>
100837440:     	ldr	x8, [x0]
100837444:     	subs	x8, x8, #0x1
100837448:     	str	x8, [x0]
10083744c:     	b.ne	0x10083745c <_impl_backend$services$config_route_service$$$function__7__write_config+0x338>
100837450:     	ldr	x8, [x0, #0x8]
100837454:     	ldr	x8, [x8, #0x30]
100837458:     	blr	x8
10083745c:     	mov	w8, #0x30               ; =48
100837460:     	str	w8, [x23, #0x28]
100837464:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100837468:     	ldr	x2, [x8, #0xee8]
10083746c:     	mov	x0, x21
100837470:     	mov	x1, x25
100837474:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100837478:     	cbz	x0, 0x100837ab0 <_impl_backend$services$config_route_service$$$function__7__write_config+0x98c>
10083747c:     	ldr	x8, [x0]
100837480:     	subs	x8, x8, #0x1
100837484:     	str	x8, [x0]
100837488:     	b.ne	0x100837bf4 <_impl_backend$services$config_route_service$$$function__7__write_config+0xad0>
10083748c:     	ldr	x8, [x0, #0x8]
100837490:     	ldr	x8, [x8, #0x30]
100837494:     	blr	x8
100837498:     	b	0x100837bf4 <_impl_backend$services$config_route_service$$$function__7__write_config+0xad0>
10083749c:     	mov	x27, #0x0               ; =0
1008374a0:     	ldr	q0, [x21, #0x60]
1008374a4:     	str	q0, [sp, #0x90]
1008374a8:     	ldr	x25, [x21, #0x70]
1008374ac:     	str	x25, [sp, #0xa0]
1008374b0:     	stp	xzr, xzr, [x21, #0x68]
1008374b4:     	str	xzr, [x21, #0x60]
1008374b8:     	mov	w1, #0x2e               ; =46
1008374bc:     	cbnz	x25, 0x100837564 <_impl_backend$services$config_route_service$$$function__7__write_config+0x440>
1008374c0:     	b	0x10083769c <_impl_backend$services$config_route_service$$$function__7__write_config+0x578>
1008374c4:     	ldr	q0, [x21, #0x60]
1008374c8:     	str	q0, [sp, #0x90]
1008374cc:     	ldr	x25, [x21, #0x70]
1008374d0:     	str	x25, [sp, #0xa0]
1008374d4:     	stp	xzr, xzr, [x21, #0x68]
1008374d8:     	str	xzr, [x21, #0x60]
1008374dc:     	ldr	x8, [x24]
1008374e0:     	subs	x8, x8, #0x1
1008374e4:     	str	x8, [x24]
1008374e8:     	b.ne	0x1008374fc <_impl_backend$services$config_route_service$$$function__7__write_config+0x3d8>
1008374ec:     	ldr	x8, [x24, #0x8]
1008374f0:     	ldr	x8, [x8, #0x30]
1008374f4:     	mov	x0, x24
1008374f8:     	blr	x8
1008374fc:     	mov	x27, #0x0               ; =0
100837500:     	mov	w1, #0x2f               ; =47
100837504:     	cbnz	x25, 0x100837564 <_impl_backend$services$config_route_service$$$function__7__write_config+0x440>
100837508:     	b	0x10083769c <_impl_backend$services$config_route_service$$$function__7__write_config+0x578>
10083750c:     	ldr	x8, [x24, #0x8]
100837510:     	ldr	x8, [x8, #0x30]
100837514:     	mov	x0, x24
100837518:     	blr	x8
10083751c:     	ldr	x8, [x25]
100837520:     	subs	x8, x8, #0x1
100837524:     	str	x8, [x25]
100837528:     	b.ne	0x1008372ec <_impl_backend$services$config_route_service$$$function__7__write_config+0x1c8>
10083752c:     	ldr	x8, [x25, #0x8]
100837530:     	ldr	x8, [x8, #0x30]
100837534:     	mov	x0, x25
100837538:     	blr	x8
10083753c:     	cbnz	x26, 0x1008372f0 <_impl_backend$services$config_route_service$$$function__7__write_config+0x1cc>
100837540:     	mov	x27, #0x0               ; =0
100837544:     	ldr	q0, [x21, #0x60]
100837548:     	str	q0, [sp, #0x90]
10083754c:     	ldr	x25, [x21, #0x70]
100837550:     	str	x25, [sp, #0xa0]
100837554:     	stp	xzr, xzr, [x21, #0x68]
100837558:     	str	xzr, [x21, #0x60]
10083755c:     	mov	w1, #0x2f               ; =47
100837560:     	cbz	x25, 0x10083769c <_impl_backend$services$config_route_service$$$function__7__write_config+0x578>
100837564:     	ldr	x8, [x25, #0x18]
100837568:     	cmp	x8, x23
10083756c:     	b.eq	0x1008376d8 <_impl_backend$services$config_route_service$$$function__7__write_config+0x5b4>
100837570:     	mov	x0, x23
100837574:     	bl	0x102443930 <_MAKE_TRACEBACK>
100837578:     	str	x25, [x0, #0x10]
10083757c:     	ldr	x8, [x25]
100837580:     	add	x8, x8, #0x1
100837584:     	str	x8, [x25]
100837588:     	ldr	x8, [sp, #0xa0]
10083758c:     	cbnz	x8, 0x1008376ac <_impl_backend$services$config_route_service$$$function__7__write_config+0x588>
100837590:     	b	0x1008376d4 <_impl_backend$services$config_route_service$$$function__7__write_config+0x5b0>
100837594:     	mov	x27, #0x0               ; =0
100837598:     	ldr	q0, [x21, #0x60]
10083759c:     	str	q0, [sp, #0x90]
1008375a0:     	ldr	x8, [x21, #0x70]
1008375a4:     	str	x8, [sp, #0xa0]
1008375a8:     	stp	xzr, xzr, [x21, #0x68]
1008375ac:     	str	xzr, [x21, #0x60]
1008375b0:     	str	x8, [sp, #0x60]
1008375b4:     	ldr	q0, [sp, #0x90]
1008375b8:     	str	q0, [sp, #0x50]
1008375bc:     	mov	w1, #0x30               ; =48
1008375c0:     	b	0x100837688 <_impl_backend$services$config_route_service$$$function__7__write_config+0x564>
1008375c4:     	mov	x24, #0x0               ; =0
1008375c8:     	b	0x1008375d0 <_impl_backend$services$config_route_service$$$function__7__write_config+0x4ac>
1008375cc:     	mov	x25, #0x0               ; =0
1008375d0:     	mov	x27, #0x0               ; =0
1008375d4:     	ldr	q0, [x21, #0x60]
1008375d8:     	str	q0, [sp, #0x90]
1008375dc:     	ldr	x8, [x21, #0x70]
1008375e0:     	str	x8, [sp, #0xa0]
1008375e4:     	stp	xzr, xzr, [x21, #0x68]
1008375e8:     	str	xzr, [x21, #0x60]
1008375ec:     	mov	w1, #0x30               ; =48
1008375f0:     	ldr	q0, [sp, #0x90]
1008375f4:     	str	q0, [sp, #0x50]
1008375f8:     	ldr	x8, [sp, #0xa0]
1008375fc:     	str	x8, [sp, #0x60]
100837600:     	stp	xzr, xzr, [sp, #0x98]
100837604:     	str	xzr, [sp, #0x90]
100837608:     	ldr	x8, [x26]
10083760c:     	subs	x8, x8, #0x1
100837610:     	str	x8, [x26]
100837614:     	b.ne	0x100837630 <_impl_backend$services$config_route_service$$$function__7__write_config+0x50c>
100837618:     	ldr	x8, [x26, #0x8]
10083761c:     	ldr	x8, [x8, #0x30]
100837620:     	mov	x0, x26
100837624:     	mov	x26, x1
100837628:     	blr	x8
10083762c:     	mov	x1, x26
100837630:     	cbz	x24, 0x10083765c <_impl_backend$services$config_route_service$$$function__7__write_config+0x538>
100837634:     	ldr	x8, [x24]
100837638:     	subs	x8, x8, #0x1
10083763c:     	str	x8, [x24]
100837640:     	b.ne	0x10083765c <_impl_backend$services$config_route_service$$$function__7__write_config+0x538>
100837644:     	ldr	x8, [x24, #0x8]
100837648:     	ldr	x8, [x8, #0x30]
10083764c:     	mov	x0, x24
100837650:     	mov	x24, x1
100837654:     	blr	x8
100837658:     	mov	x1, x24
10083765c:     	cbz	x25, 0x100837688 <_impl_backend$services$config_route_service$$$function__7__write_config+0x564>
100837660:     	ldr	x8, [x25]
100837664:     	subs	x8, x8, #0x1
100837668:     	str	x8, [x25]
10083766c:     	b.ne	0x100837688 <_impl_backend$services$config_route_service$$$function__7__write_config+0x564>
100837670:     	ldr	x8, [x25, #0x8]
100837674:     	ldr	x8, [x8, #0x30]
100837678:     	mov	x0, x25
10083767c:     	mov	x24, x1
100837680:     	blr	x8
100837684:     	mov	x1, x24
100837688:     	ldr	q0, [sp, #0x50]
10083768c:     	str	q0, [sp, #0x90]
100837690:     	ldr	x25, [sp, #0x60]
100837694:     	str	x25, [sp, #0xa0]
100837698:     	cbnz	x25, 0x100837564 <_impl_backend$services$config_route_service$$$function__7__write_config+0x440>
10083769c:     	mov	x0, x23
1008376a0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1008376a4:     	ldr	x8, [sp, #0xa0]
1008376a8:     	cbz	x8, 0x1008376d4 <_impl_backend$services$config_route_service$$$function__7__write_config+0x5b0>
1008376ac:     	ldr	x9, [x8]
1008376b0:     	subs	x9, x9, #0x1
1008376b4:     	str	x9, [x8]
1008376b8:     	b.ne	0x1008376d4 <_impl_backend$services$config_route_service$$$function__7__write_config+0x5b0>
1008376bc:     	ldr	x9, [x8, #0x8]
1008376c0:     	ldr	x9, [x9, #0x30]
1008376c4:     	mov	x24, x0
1008376c8:     	mov	x0, x8
1008376cc:     	blr	x9
1008376d0:     	mov	x0, x24
1008376d4:     	str	x0, [sp, #0xa0]
1008376d8:     	stp	x22, x27, [sp, #0x10]
1008376dc:     	stp	x20, x19, [sp]
1008376e0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1008376e4:     	add	x1, x1, #0xc2b
1008376e8:     	mov	x0, x23
1008376ec:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1008376f0:     	ldr	x0, [x28, #0xe30]
1008376f4:     	cmp	x23, x0
1008376f8:     	b.ne	0x10083771c <_impl_backend$services$config_route_service$$$function__7__write_config+0x5f8>
1008376fc:     	ldr	x8, [x0]
100837700:     	subs	x8, x8, #0x1
100837704:     	str	x8, [x0]
100837708:     	b.ne	0x100837718 <_impl_backend$services$config_route_service$$$function__7__write_config+0x5f4>
10083770c:     	ldr	x8, [x0, #0x8]
100837710:     	ldr	x8, [x8, #0x30]
100837714:     	blr	x8
100837718:     	str	xzr, [x28, #0xe30]
10083771c:     	ldr	x8, [x21, #0x38]
100837720:     	ldr	x9, [x8, #0x8]
100837724:     	ldp	x23, x9, [x9, #0x28]
100837728:     	str	x9, [x8, #0x8]
10083772c:     	mov	w8, #-0x1               ; =-1
100837730:     	str	w8, [x23, #0x40]
100837734:     	ldr	x0, [x23, #0x10]
100837738:     	cbz	x0, 0x100837750 <_impl_backend$services$config_route_service$$$function__7__write_config+0x62c>
10083773c:     	str	xzr, [x23, #0x10]
100837740:     	ldr	x8, [x0]
100837744:     	subs	x8, x8, #0x1
100837748:     	str	x8, [x0]
10083774c:     	b.eq	0x1008378fc <_impl_backend$services$config_route_service$$$function__7__write_config+0x7d8>
100837750:     	ldr	x8, [x23]
100837754:     	subs	x8, x8, #0x1
100837758:     	str	x8, [x23]
10083775c:     	b.ne	0x100837770 <_impl_backend$services$config_route_service$$$function__7__write_config+0x64c>
100837760:     	ldr	x8, [x23, #0x8]
100837764:     	ldr	x8, [x8, #0x30]
100837768:     	mov	x0, x23
10083776c:     	blr	x8
100837770:     	str	xzr, [x23, #0x88]
100837774:     	ldr	q0, [sp, #0x90]
100837778:     	str	q0, [sp, #0x30]
10083777c:     	ldr	x8, [sp, #0xa0]
100837780:     	str	x8, [sp, #0x40]
100837784:     	stp	xzr, xzr, [sp, #0x90]
100837788:     	str	xzr, [sp, #0xa0]
10083778c:     	cbz	x22, 0x1008377b0 <_impl_backend$services$config_route_service$$$function__7__write_config+0x68c>
100837790:     	ldr	x8, [x22]
100837794:     	subs	x8, x8, #0x1
100837798:     	str	x8, [x22]
10083779c:     	b.ne	0x1008377b0 <_impl_backend$services$config_route_service$$$function__7__write_config+0x68c>
1008377a0:     	ldr	x8, [x22, #0x8]
1008377a4:     	ldr	x8, [x8, #0x30]
1008377a8:     	mov	x0, x22
1008377ac:     	blr	x8
1008377b0:     	cbz	x27, 0x1008377d4 <_impl_backend$services$config_route_service$$$function__7__write_config+0x6b0>
1008377b4:     	ldr	x8, [x27]
1008377b8:     	subs	x8, x8, #0x1
1008377bc:     	str	x8, [x27]
1008377c0:     	b.ne	0x1008377d4 <_impl_backend$services$config_route_service$$$function__7__write_config+0x6b0>
1008377c4:     	ldr	x8, [x27, #0x8]
1008377c8:     	ldr	x8, [x8, #0x30]
1008377cc:     	mov	x0, x27
1008377d0:     	blr	x8
1008377d4:     	ldr	q0, [sp, #0x30]
1008377d8:     	str	q0, [sp, #0x90]
1008377dc:     	ldr	x8, [sp, #0x40]
1008377e0:     	str	x8, [sp, #0xa0]
1008377e4:     	ldr	x8, [x20]
1008377e8:     	subs	x8, x8, #0x1
1008377ec:     	str	x8, [x20]
1008377f0:     	b.eq	0x1008378c8 <_impl_backend$services$config_route_service$$$function__7__write_config+0x7a4>
1008377f4:     	ldr	x8, [x19]
1008377f8:     	subs	x8, x8, #0x1
1008377fc:     	str	x8, [x19]
100837800:     	b.eq	0x1008378e8 <_impl_backend$services$config_route_service$$$function__7__write_config+0x7c4>
100837804:     	ldr	x8, [sp, #0xa0]
100837808:     	ldp	x0, x20, [x21, #0x60]
10083780c:     	ldr	x19, [x21, #0x70]
100837810:     	ldr	q0, [sp, #0x90]
100837814:     	str	q0, [x21, #0x60]
100837818:     	str	x8, [x21, #0x70]
10083781c:     	cbz	x0, 0x10083783c <_impl_backend$services$config_route_service$$$function__7__write_config+0x718>
100837820:     	ldr	x8, [x0]
100837824:     	subs	x8, x8, #0x1
100837828:     	str	x8, [x0]
10083782c:     	b.ne	0x10083783c <_impl_backend$services$config_route_service$$$function__7__write_config+0x718>
100837830:     	ldr	x8, [x0, #0x8]
100837834:     	ldr	x8, [x8, #0x30]
100837838:     	blr	x8
10083783c:     	cbz	x20, 0x100837860 <_impl_backend$services$config_route_service$$$function__7__write_config+0x73c>
100837840:     	ldr	x8, [x20]
100837844:     	subs	x8, x8, #0x1
100837848:     	str	x8, [x20]
10083784c:     	b.ne	0x100837860 <_impl_backend$services$config_route_service$$$function__7__write_config+0x73c>
100837850:     	ldr	x8, [x20, #0x8]
100837854:     	ldr	x8, [x8, #0x30]
100837858:     	mov	x0, x20
10083785c:     	blr	x8
100837860:     	mov	x0, #0x0                ; =0
100837864:     	cbz	x19, 0x100837890 <_impl_backend$services$config_route_service$$$function__7__write_config+0x76c>
100837868:     	ldr	x8, [x19]
10083786c:     	subs	x8, x8, #0x1
100837870:     	str	x8, [x19]
100837874:     	b.ne	0x100837890 <_impl_backend$services$config_route_service$$$function__7__write_config+0x76c>
100837878:     	ldr	x8, [x19, #0x8]
10083787c:     	ldr	x8, [x8, #0x30]
100837880:     	mov	x20, x0
100837884:     	mov	x0, x19
100837888:     	blr	x8
10083788c:     	mov	x0, x20
100837890:     	ldur	x8, [x29, #-0x60]
100837894:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100837898:     	ldr	x9, [x9, #0x10]
10083789c:     	ldr	x9, [x9]
1008378a0:     	cmp	x9, x8
1008378a4:     	b.ne	0x100837d80 <_impl_backend$services$config_route_service$$$function__7__write_config+0xc5c>
1008378a8:     	ldp	x29, x30, [sp, #0x150]
1008378ac:     	ldp	x20, x19, [sp, #0x140]
1008378b0:     	ldp	x22, x21, [sp, #0x130]
1008378b4:     	ldp	x24, x23, [sp, #0x120]
1008378b8:     	ldp	x26, x25, [sp, #0x110]
1008378bc:     	ldp	x28, x27, [sp, #0x100]
1008378c0:     	add	sp, sp, #0x160
1008378c4:     	ret
1008378c8:     	ldr	x8, [x20, #0x8]
1008378cc:     	ldr	x8, [x8, #0x30]
1008378d0:     	mov	x0, x20
1008378d4:     	blr	x8
1008378d8:     	ldr	x8, [x19]
1008378dc:     	subs	x8, x8, #0x1
1008378e0:     	str	x8, [x19]
1008378e4:     	b.ne	0x100837804 <_impl_backend$services$config_route_service$$$function__7__write_config+0x6e0>
1008378e8:     	ldr	x8, [x19, #0x8]
1008378ec:     	ldr	x8, [x8, #0x30]
1008378f0:     	mov	x0, x19
1008378f4:     	blr	x8
1008378f8:     	b	0x100837804 <_impl_backend$services$config_route_service$$$function__7__write_config+0x6e0>
1008378fc:     	ldr	x8, [x0, #0x8]
100837900:     	ldr	x8, [x8, #0x30]
100837904:     	blr	x8
100837908:     	ldr	x8, [x23]
10083790c:     	subs	x8, x8, #0x1
100837910:     	str	x8, [x23]
100837914:     	b.ne	0x100837770 <_impl_backend$services$config_route_service$$$function__7__write_config+0x64c>
100837918:     	b	0x100837760 <_impl_backend$services$config_route_service$$$function__7__write_config+0x63c>
10083791c:     	ldr	q0, [x21, #0x60]
100837920:     	str	q0, [sp, #0x90]
100837924:     	ldr	x8, [x21, #0x70]
100837928:     	str	x8, [sp, #0xa0]
10083792c:     	stp	xzr, xzr, [x21, #0x68]
100837930:     	str	xzr, [x21, #0x60]
100837934:     	ldr	q0, [sp, #0x90]
100837938:     	stur	q0, [x29, #-0x80]
10083793c:     	ldr	x8, [sp, #0xa0]
100837940:     	stur	x8, [x29, #-0x70]
100837944:     	stp	xzr, xzr, [sp, #0x98]
100837948:     	str	xzr, [sp, #0x90]
10083794c:     	ldr	x9, [x21, #0x140]
100837950:     	cbz	x9, 0x100837960 <_impl_backend$services$config_route_service$$$function__7__write_config+0x83c>
100837954:     	ldr	x8, [x9]
100837958:     	add	x8, x8, #0x1
10083795c:     	str	x8, [x9]
100837960:     	str	x9, [sp, #0x28]
100837964:     	ldur	x27, [x29, #-0x70]
100837968:     	mov	x0, x23
10083796c:     	mov	w1, #0x31               ; =49
100837970:     	bl	0x102443930 <_MAKE_TRACEBACK>
100837974:     	cbz	x27, 0x100837988 <_impl_backend$services$config_route_service$$$function__7__write_config+0x864>
100837978:     	str	x27, [x0, #0x10]
10083797c:     	ldr	x8, [x27]
100837980:     	add	x8, x8, #0x1
100837984:     	str	x8, [x27]
100837988:     	ldur	x8, [x29, #-0x70]
10083798c:     	cbz	x8, 0x1008379b8 <_impl_backend$services$config_route_service$$$function__7__write_config+0x894>
100837990:     	ldr	x9, [x8]
100837994:     	subs	x9, x9, #0x1
100837998:     	str	x9, [x8]
10083799c:     	b.ne	0x1008379b8 <_impl_backend$services$config_route_service$$$function__7__write_config+0x894>
1008379a0:     	ldr	x9, [x8, #0x8]
1008379a4:     	ldr	x9, [x9, #0x30]
1008379a8:     	mov	x27, x0
1008379ac:     	mov	x0, x8
1008379b0:     	blr	x9
1008379b4:     	mov	x0, x27
1008379b8:     	stur	x0, [x29, #-0x70]
1008379bc:     	sub	x1, x29, #0x80
1008379c0:     	mov	x0, x21
1008379c4:     	bl	0x100835764 <_PUBLISH_CURRENT_EXCEPTION>
1008379c8:     	ldr	x8, [x21, #0x140]
1008379cc:     	ldr	x1, [x8, #0x8]
1008379d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008379d4:     	ldr	x8, [x8, #0xc0]
1008379d8:     	ldr	x2, [x8]
1008379dc:     	mov	x0, x21
1008379e0:     	bl	0x1008358a4 <_EXCEPTION_MATCH_BOOL>
1008379e4:     	str	w0, [sp, #0x24]
1008379e8:     	cbz	w0, 0x100837a8c <_impl_backend$services$config_route_service$$$function__7__write_config+0x968>
1008379ec:     	ldr	x8, [x21, #0x140]
1008379f0:     	ldr	x9, [x8, #0x8]
1008379f4:     	ldr	x10, [x8, #0x28]
1008379f8:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008379fc:     	ldr	x11, [x11, #0x388]
100837a00:     	cmp	x10, #0x0
100837a04:     	csel	x10, x11, x10, eq
100837a08:     	mov	w11, #0x30              ; =48
100837a0c:     	str	w11, [x23, #0x28]
100837a10:     	stp	x9, x8, [x29, #-0xa0]
100837a14:     	stur	x10, [x29, #-0x90]
100837a18:     	sub	x2, x29, #0xa0
100837a1c:     	mov	x0, x21
100837a20:     	mov	x1, x25
100837a24:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100837a28:     	cbz	x0, 0x100837acc <_impl_backend$services$config_route_service$$$function__7__write_config+0x9a8>
100837a2c:     	mov	x27, x0
100837a30:     	bl	0x100834cc8 <_CHECK_IF_TRUE>
100837a34:     	ldr	x8, [x27]
100837a38:     	subs	x8, x8, #0x1
100837a3c:     	str	x8, [x27]
100837a40:     	b.ne	0x100837a5c <_impl_backend$services$config_route_service$$$function__7__write_config+0x938>
100837a44:     	ldr	x8, [x27, #0x8]
100837a48:     	ldr	x8, [x8, #0x30]
100837a4c:     	str	w0, [sp, #0x20]
100837a50:     	mov	x0, x27
100837a54:     	blr	x8
100837a58:     	ldr	w0, [sp, #0x20]
100837a5c:     	ldr	x27, [sp, #0x28]
100837a60:     	cbz	w0, 0x100837af0 <_impl_backend$services$config_route_service$$$function__7__write_config+0x9cc>
100837a64:     	cmn	w0, #0x1
100837a68:     	b.ne	0x100837be8 <_impl_backend$services$config_route_service$$$function__7__write_config+0xac4>
100837a6c:     	ldr	q0, [x21, #0x60]
100837a70:     	str	q0, [sp, #0x90]
100837a74:     	ldr	x8, [x21, #0x70]
100837a78:     	str	x8, [sp, #0xa0]
100837a7c:     	stp	xzr, xzr, [x21, #0x68]
100837a80:     	str	xzr, [x21, #0x60]
100837a84:     	mov	w1, #0x30               ; =48
100837a88:     	b	0x100837b20 <_impl_backend$services$config_route_service$$$function__7__write_config+0x9fc>
100837a8c:     	add	x1, sp, #0x90
100837a90:     	mov	x0, x21
100837a94:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100837a98:     	tbz	w0, #0x0, 0x100837d78 <_impl_backend$services$config_route_service$$$function__7__write_config+0xc54>
100837a9c:     	mov	w1, #0x0                ; =0
100837aa0:     	ldr	x27, [sp, #0x28]
100837aa4:     	ldr	x8, [sp, #0xa0]
100837aa8:     	cbnz	x8, 0x100837b0c <_impl_backend$services$config_route_service$$$function__7__write_config+0x9e8>
100837aac:     	b	0x100837b20 <_impl_backend$services$config_route_service$$$function__7__write_config+0x9fc>
100837ab0:     	ldr	q0, [x21, #0x60]
100837ab4:     	str	q0, [sp, #0x90]
100837ab8:     	ldr	x8, [x21, #0x70]
100837abc:     	str	x8, [sp, #0xa0]
100837ac0:     	stp	xzr, xzr, [x21, #0x68]
100837ac4:     	str	xzr, [x21, #0x60]
100837ac8:     	b	0x100837d54 <_impl_backend$services$config_route_service$$$function__7__write_config+0xc30>
100837acc:     	ldr	q0, [x21, #0x60]
100837ad0:     	str	q0, [sp, #0x90]
100837ad4:     	ldr	x8, [x21, #0x70]
100837ad8:     	str	x8, [sp, #0xa0]
100837adc:     	stp	xzr, xzr, [x21, #0x68]
100837ae0:     	str	xzr, [x21, #0x60]
100837ae4:     	mov	w1, #0x30               ; =48
100837ae8:     	ldr	x27, [sp, #0x28]
100837aec:     	b	0x100837b20 <_impl_backend$services$config_route_service$$$function__7__write_config+0x9fc>
100837af0:     	add	x1, sp, #0x90
100837af4:     	mov	x0, x21
100837af8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100837afc:     	tbz	w0, #0x0, 0x100837d84 <_impl_backend$services$config_route_service$$$function__7__write_config+0xc60>
100837b00:     	mov	w1, #0x0                ; =0
100837b04:     	ldr	x8, [sp, #0xa0]
100837b08:     	cbz	x8, 0x100837b20 <_impl_backend$services$config_route_service$$$function__7__write_config+0x9fc>
100837b0c:     	ldr	x9, [x8, #0x18]
100837b10:     	cmp	x9, x23
100837b14:     	b.ne	0x100837b20 <_impl_backend$services$config_route_service$$$function__7__write_config+0x9fc>
100837b18:     	ldr	w8, [x8, #0x24]
100837b1c:     	str	w8, [x23, #0x28]
100837b20:     	ldr	q0, [sp, #0x90]
100837b24:     	stur	q0, [x29, #-0xa0]
100837b28:     	ldr	x8, [sp, #0xa0]
100837b2c:     	stur	x8, [x29, #-0x90]
100837b30:     	stp	xzr, xzr, [sp, #0x98]
100837b34:     	str	xzr, [sp, #0x90]
100837b38:     	ldr	x0, [x21, #0x140]
100837b3c:     	str	x27, [x21, #0x140]
100837b40:     	cbz	x0, 0x100837b68 <_impl_backend$services$config_route_service$$$function__7__write_config+0xa44>
100837b44:     	ldr	x8, [x0]
100837b48:     	subs	x8, x8, #0x1
100837b4c:     	str	x8, [x0]
100837b50:     	b.ne	0x100837b68 <_impl_backend$services$config_route_service$$$function__7__write_config+0xa44>
100837b54:     	ldr	x8, [x0, #0x8]
100837b58:     	ldr	x8, [x8, #0x30]
100837b5c:     	mov	x27, x1
100837b60:     	blr	x8
100837b64:     	mov	x1, x27
100837b68:     	ldur	q0, [x29, #-0xa0]
100837b6c:     	str	q0, [sp, #0x70]
100837b70:     	ldur	x8, [x29, #-0x90]
100837b74:     	str	x8, [sp, #0x80]
100837b78:     	stp	xzr, xzr, [sp, #0x98]
100837b7c:     	str	xzr, [sp, #0x90]
100837b80:     	ldr	w8, [sp, #0x24]
100837b84:     	cbz	w8, 0x100837b9c <_impl_backend$services$config_route_service$$$function__7__write_config+0xa78>
100837b88:     	ldur	q0, [x29, #-0xa0]
100837b8c:     	str	q0, [sp, #0x90]
100837b90:     	ldur	x8, [x29, #-0x90]
100837b94:     	str	x8, [sp, #0xa0]
100837b98:     	b	0x100837d58 <_impl_backend$services$config_route_service$$$function__7__write_config+0xc34>
100837b9c:     	mov	x27, x1
100837ba0:     	mov	w8, #0x30               ; =48
100837ba4:     	str	w8, [x23, #0x28]
100837ba8:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100837bac:     	ldr	x2, [x8, #0xee8]
100837bb0:     	mov	x0, x21
100837bb4:     	mov	x1, x25
100837bb8:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100837bbc:     	cbz	x0, 0x100837d34 <_impl_backend$services$config_route_service$$$function__7__write_config+0xc10>
100837bc0:     	ldr	x8, [x0]
100837bc4:     	subs	x8, x8, #0x1
100837bc8:     	str	x8, [x0]
100837bcc:     	mov	x1, x27
100837bd0:     	b.ne	0x100837b88 <_impl_backend$services$config_route_service$$$function__7__write_config+0xa64>
100837bd4:     	ldr	x8, [x0, #0x8]
100837bd8:     	ldr	x8, [x8, #0x30]
100837bdc:     	blr	x8
100837be0:     	mov	x1, x27
100837be4:     	b	0x100837b88 <_impl_backend$services$config_route_service$$$function__7__write_config+0xa64>
100837be8:     	ldr	x0, [x21, #0x140]
100837bec:     	str	x27, [x21, #0x140]
100837bf0:     	cbnz	x0, 0x10083747c <_impl_backend$services$config_route_service$$$function__7__write_config+0x358>
100837bf4:     	ldr	x0, [x21, #0x38]
100837bf8:     	bl	0x1008341a4 <_popFrameStack>
100837bfc:     	ldr	x8, [x26]
100837c00:     	subs	x8, x8, #0x1
100837c04:     	str	x8, [x26]
100837c08:     	b.eq	0x100837c8c <_impl_backend$services$config_route_service$$$function__7__write_config+0xb68>
100837c0c:     	ldr	x8, [x24]
100837c10:     	subs	x8, x8, #0x1
100837c14:     	str	x8, [x24]
100837c18:     	b.eq	0x100837cac <_impl_backend$services$config_route_service$$$function__7__write_config+0xb88>
100837c1c:     	ldr	x8, [x25]
100837c20:     	subs	x8, x8, #0x1
100837c24:     	str	x8, [x25]
100837c28:     	b.eq	0x100837ccc <_impl_backend$services$config_route_service$$$function__7__write_config+0xba8>
100837c2c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100837c30:     	ldr	x8, [x8, #0x388]
100837c34:     	ldr	x9, [x8]
100837c38:     	add	x9, x9, #0x1
100837c3c:     	str	x9, [x8]
100837c40:     	ldr	x8, [x22]
100837c44:     	subs	x8, x8, #0x1
100837c48:     	str	x8, [x22]
100837c4c:     	b.eq	0x100837ce0 <_impl_backend$services$config_route_service$$$function__7__write_config+0xbbc>
100837c50:     	ldr	x8, [x24]
100837c54:     	subs	x8, x8, #0x1
100837c58:     	str	x8, [x24]
100837c5c:     	b.eq	0x100837d00 <_impl_backend$services$config_route_service$$$function__7__write_config+0xbdc>
100837c60:     	ldr	x8, [x20]
100837c64:     	subs	x8, x8, #0x1
100837c68:     	str	x8, [x20]
100837c6c:     	b.eq	0x100837d20 <_impl_backend$services$config_route_service$$$function__7__write_config+0xbfc>
100837c70:     	ldr	x8, [x19]
100837c74:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100837c78:     	ldr	x0, [x0, #0x388]
100837c7c:     	subs	x8, x8, #0x1
100837c80:     	str	x8, [x19]
100837c84:     	b.ne	0x100837890 <_impl_backend$services$config_route_service$$$function__7__write_config+0x76c>
100837c88:     	b	0x100837878 <_impl_backend$services$config_route_service$$$function__7__write_config+0x754>
100837c8c:     	ldr	x8, [x26, #0x8]
100837c90:     	ldr	x8, [x8, #0x30]
100837c94:     	mov	x0, x26
100837c98:     	blr	x8
100837c9c:     	ldr	x8, [x24]
100837ca0:     	subs	x8, x8, #0x1
100837ca4:     	str	x8, [x24]
100837ca8:     	b.ne	0x100837c1c <_impl_backend$services$config_route_service$$$function__7__write_config+0xaf8>
100837cac:     	ldr	x8, [x24, #0x8]
100837cb0:     	ldr	x8, [x8, #0x30]
100837cb4:     	mov	x0, x24
100837cb8:     	blr	x8
100837cbc:     	ldr	x8, [x25]
100837cc0:     	subs	x8, x8, #0x1
100837cc4:     	str	x8, [x25]
100837cc8:     	b.ne	0x100837c2c <_impl_backend$services$config_route_service$$$function__7__write_config+0xb08>
100837ccc:     	ldr	x8, [x25, #0x8]
100837cd0:     	ldr	x8, [x8, #0x30]
100837cd4:     	mov	x0, x25
100837cd8:     	blr	x8
100837cdc:     	b	0x100837c2c <_impl_backend$services$config_route_service$$$function__7__write_config+0xb08>
100837ce0:     	ldr	x8, [x22, #0x8]
100837ce4:     	ldr	x8, [x8, #0x30]
100837ce8:     	mov	x0, x22
100837cec:     	blr	x8
100837cf0:     	ldr	x8, [x24]
100837cf4:     	subs	x8, x8, #0x1
100837cf8:     	str	x8, [x24]
100837cfc:     	b.ne	0x100837c60 <_impl_backend$services$config_route_service$$$function__7__write_config+0xb3c>
100837d00:     	ldr	x8, [x24, #0x8]
100837d04:     	ldr	x8, [x8, #0x30]
100837d08:     	mov	x0, x24
100837d0c:     	blr	x8
100837d10:     	ldr	x8, [x20]
100837d14:     	subs	x8, x8, #0x1
100837d18:     	str	x8, [x20]
100837d1c:     	b.ne	0x100837c70 <_impl_backend$services$config_route_service$$$function__7__write_config+0xb4c>
100837d20:     	ldr	x8, [x20, #0x8]
100837d24:     	ldr	x8, [x8, #0x30]
100837d28:     	mov	x0, x20
100837d2c:     	blr	x8
100837d30:     	b	0x100837c70 <_impl_backend$services$config_route_service$$$function__7__write_config+0xb4c>
100837d34:     	ldr	q0, [x21, #0x60]
100837d38:     	str	q0, [sp, #0x90]
100837d3c:     	ldr	x8, [x21, #0x70]
100837d40:     	str	x8, [sp, #0xa0]
100837d44:     	stp	xzr, xzr, [x21, #0x68]
100837d48:     	str	xzr, [x21, #0x60]
100837d4c:     	add	x0, sp, #0x70
100837d50:     	bl	0x100836fbc <_RELEASE_ERROR_OCCURRED_STATE>
100837d54:     	mov	w1, #0x30               ; =48
100837d58:     	mov	x27, x24
100837d5c:     	b	0x1008375f0 <_impl_backend$services$config_route_service$$$function__7__write_config+0x4cc>
100837d60:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100837d64:     	ldr	x2, [x8, #0xea0]
100837d68:     	add	x1, sp, #0x90
100837d6c:     	mov	x0, x21
100837d70:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100837d74:     	b	0x100837934 <_impl_backend$services$config_route_service$$$function__7__write_config+0x810>
100837d78:     	mov	w1, #0x30               ; =48
100837d7c:     	b	0x100837aa0 <_impl_backend$services$config_route_service$$$function__7__write_config+0x97c>
100837d80:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100837d84:     	mov	w1, #0x30               ; =48
100837d88:     	ldr	x8, [sp, #0xa0]
100837d8c:     	cbnz	x8, 0x100837b0c <_impl_backend$services$config_route_service$$$function__7__write_config+0x9e8>
100837d90:     	b	0x100837b20 <_impl_backend$services$config_route_service$$$function__7__write_config+0x9fc>

0000000100837d94 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config>:
100837d94:     	sub	sp, sp, #0x140
100837d98:     	stp	x28, x27, [sp, #0xe0]
100837d9c:     	stp	x26, x25, [sp, #0xf0]
100837da0:     	stp	x24, x23, [sp, #0x100]
100837da4:     	stp	x22, x21, [sp, #0x110]
100837da8:     	stp	x20, x19, [sp, #0x120]
100837dac:     	stp	x29, x30, [sp, #0x130]
100837db0:     	add	x29, sp, #0x130
100837db4:     	mov	x20, x0
100837db8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100837dbc:     	ldr	x8, [x8, #0x10]
100837dc0:     	ldr	x8, [x8]
100837dc4:     	stur	x8, [x29, #-0x60]
100837dc8:     	ldr	x19, [x2]
100837dcc:     	stp	xzr, xzr, [sp, #0x90]
100837dd0:     	str	xzr, [sp, #0xa0]
100837dd4:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100837dd8:     	ldr	x21, [x8, #0xe38]
100837ddc:     	cbz	x21, 0x100837e1c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x88>
100837de0:     	ldr	x8, [x21]
100837de4:     	cmp	x8, #0x2
100837de8:     	b.lt	0x100837df8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x64>
100837dec:     	sub	x8, x8, #0x1
100837df0:     	str	x8, [x21]
100837df4:     	b	0x100837e1c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x88>
100837df8:     	ldr	x9, [x21, #0x10]
100837dfc:     	cbz	x9, 0x100837e44 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xb0>
100837e00:     	subs	x8, x8, #0x1
100837e04:     	str	x8, [x21]
100837e08:     	b.ne	0x100837e1c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x88>
100837e0c:     	ldr	x8, [x21, #0x8]
100837e10:     	ldr	x8, [x8, #0x30]
100837e14:     	mov	x0, x21
100837e18:     	blr	x8
100837e1c:     	adrp	x22, 0x102605000 <__MergedGlobals.78+0xd8>
100837e20:     	add	x22, x22, #0xde0
100837e24:     	ldr	x1, [x22]
100837e28:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100837e2c:     	ldr	x2, [x8, #0xb10]
100837e30:     	mov	x0, x20
100837e34:     	mov	w3, #0x38               ; =56
100837e38:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100837e3c:     	mov	x21, x0
100837e40:     	str	x0, [x22, #0x58]
100837e44:     	ldr	x9, [x20, #0x38]
100837e48:     	add	x10, x21, #0x58
100837e4c:     	ldr	x8, [x9, #0x8]
100837e50:     	str	x8, [x21, #0x88]
100837e54:     	str	x10, [x9, #0x8]
100837e58:     	cbz	x8, 0x100837ea4 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x110>
100837e5c:     	ldrb	w9, [x8, #0x45]
100837e60:     	cmp	w9, #0x1
100837e64:     	b.eq	0x100837e84 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xf0>
100837e68:     	ldr	x9, [x8, #0x38]
100837e6c:     	ldr	x10, [x8, #0x20]
100837e70:     	ldrsw	x11, [x10, #0xa8]
100837e74:     	add	x10, x10, x11, lsl #1
100837e78:     	add	x10, x10, #0xb8
100837e7c:     	cmp	x9, x10
100837e80:     	b.lo	0x100837ea4 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x110>
100837e84:     	ldr	x9, [x21, #0x80]
100837e88:     	cbz	x9, 0x100837ea4 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x110>
100837e8c:     	ldr	x8, [x8, #0x28]
100837e90:     	str	x8, [x9, #0x10]
100837e94:     	cbz	x8, 0x100837ea4 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x110>
100837e98:     	ldr	x9, [x8]
100837e9c:     	add	x9, x9, #0x1
100837ea0:     	str	x9, [x8]
100837ea4:     	str	wzr, [x21, #0x40]
100837ea8:     	ldr	x8, [x21]
100837eac:     	add	x8, x8, #0x1
100837eb0:     	str	x8, [x21]
100837eb4:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100837eb8:     	mov	x1, x0
100837ebc:     	adrp	x25, 0x102605000 <__MergedGlobals.78+0xd8>
100837ec0:     	ldr	x2, [x25, #0xf28]
100837ec4:     	mov	x0, x20
100837ec8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100837ecc:     	mov	x23, x0
100837ed0:     	cbz	x0, 0x100838190 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x3fc>
100837ed4:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100837ed8:     	add	x28, x28, #0xf78
100837edc:     	ldr	x2, [x28, #0x160]
100837ee0:     	mov	x0, x20
100837ee4:     	mov	x1, x23
100837ee8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100837eec:     	mov	x22, x0
100837ef0:     	ldr	x8, [x23]
100837ef4:     	subs	x8, x8, #0x1
100837ef8:     	str	x8, [x23]
100837efc:     	b.eq	0x100837f08 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x174>
100837f00:     	cbnz	x22, 0x100837f1c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x188>
100837f04:     	b	0x1008381cc <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x438>
100837f08:     	ldr	x8, [x23, #0x8]
100837f0c:     	ldr	x8, [x8, #0x30]
100837f10:     	mov	x0, x23
100837f14:     	blr	x8
100837f18:     	cbz	x22, 0x1008381cc <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x438>
100837f1c:     	mov	w8, #0x34               ; =52
100837f20:     	str	w8, [x21, #0x28]
100837f24:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100837f28:     	ldr	x2, [x8, #0xf30]
100837f2c:     	mov	x0, x20
100837f30:     	mov	x1, x22
100837f34:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100837f38:     	mov	x23, x0
100837f3c:     	ldr	x8, [x22]
100837f40:     	subs	x8, x8, #0x1
100837f44:     	str	x8, [x22]
100837f48:     	b.eq	0x10083817c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x3e8>
100837f4c:     	cbz	x23, 0x100838190 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x3fc>
100837f50:     	adrp	x26, 0x102605000 <__MergedGlobals.78+0xd8>
100837f54:     	ldr	x2, [x26, #0xf38]
100837f58:     	mov	x0, x20
100837f5c:     	mov	x1, x23
100837f60:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100837f64:     	mov	x24, x0
100837f68:     	ldr	x8, [x23]
100837f6c:     	subs	x8, x8, #0x1
100837f70:     	str	x8, [x23]
100837f74:     	b.eq	0x10083819c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x408>
100837f78:     	cbz	x24, 0x1008381b0 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x41c>
100837f7c:     	mov	w8, #0x34               ; =52
100837f80:     	str	w8, [x21, #0x28]
100837f84:     	mov	x0, x20
100837f88:     	mov	x1, x24
100837f8c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100837f90:     	mov	x22, x0
100837f94:     	ldr	x8, [x24]
100837f98:     	subs	x8, x8, #0x1
100837f9c:     	str	x8, [x24]
100837fa0:     	b.eq	0x1008381b8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x424>
100837fa4:     	cbz	x22, 0x1008381cc <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x438>
100837fa8:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100837fac:     	mov	x1, x0
100837fb0:     	ldr	x2, [x25, #0xf28]
100837fb4:     	mov	x0, x20
100837fb8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100837fbc:     	mov	x24, x0
100837fc0:     	cbz	x0, 0x10083851c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x788>
100837fc4:     	ldr	x2, [x28, #0x160]
100837fc8:     	mov	x0, x20
100837fcc:     	mov	x1, x24
100837fd0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100837fd4:     	mov	x23, x0
100837fd8:     	ldr	x8, [x24]
100837fdc:     	subs	x8, x8, #0x1
100837fe0:     	str	x8, [x24]
100837fe4:     	b.ne	0x100837ff8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x264>
100837fe8:     	ldr	x8, [x24, #0x8]
100837fec:     	ldr	x8, [x8, #0x30]
100837ff0:     	mov	x0, x24
100837ff4:     	blr	x8
100837ff8:     	cbz	x23, 0x100838524 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x790>
100837ffc:     	mov	w8, #0x35               ; =53
100838000:     	str	w8, [x21, #0x28]
100838004:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100838008:     	ldr	x2, [x8, #0xf40]
10083800c:     	mov	x0, x20
100838010:     	mov	x1, x23
100838014:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100838018:     	mov	x24, x0
10083801c:     	ldr	x8, [x23]
100838020:     	subs	x8, x8, #0x1
100838024:     	str	x8, [x23]
100838028:     	b.ne	0x10083803c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x2a8>
10083802c:     	ldr	x8, [x23, #0x8]
100838030:     	ldr	x8, [x8, #0x30]
100838034:     	mov	x0, x23
100838038:     	blr	x8
10083803c:     	cbz	x24, 0x10083851c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x788>
100838040:     	ldr	x2, [x26, #0xf38]
100838044:     	mov	x0, x20
100838048:     	mov	x1, x24
10083804c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100838050:     	mov	x23, x0
100838054:     	ldr	x8, [x24]
100838058:     	subs	x8, x8, #0x1
10083805c:     	str	x8, [x24]
100838060:     	b.ne	0x100838074 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x2e0>
100838064:     	ldr	x8, [x24, #0x8]
100838068:     	ldr	x8, [x8, #0x30]
10083806c:     	mov	x0, x24
100838070:     	blr	x8
100838074:     	cbz	x23, 0x100838524 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x790>
100838078:     	mov	w8, #0x35               ; =53
10083807c:     	str	w8, [x21, #0x28]
100838080:     	mov	x0, x20
100838084:     	mov	x1, x23
100838088:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10083808c:     	mov	x26, x0
100838090:     	ldr	x8, [x23]
100838094:     	subs	x8, x8, #0x1
100838098:     	str	x8, [x23]
10083809c:     	b.ne	0x1008380b0 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x31c>
1008380a0:     	ldr	x8, [x23, #0x8]
1008380a4:     	ldr	x8, [x8, #0x30]
1008380a8:     	mov	x0, x23
1008380ac:     	blr	x8
1008380b0:     	cbz	x26, 0x100838554 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x7c0>
1008380b4:     	ldr	x25, [x28, #0x48]
1008380b8:     	ldr	x8, [x25]
1008380bc:     	add	x8, x8, #0x2
1008380c0:     	str	x8, [x25]
1008380c4:     	mov	w8, #0x3a               ; =58
1008380c8:     	str	w8, [x21, #0x28]
1008380cc:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008380d0:     	ldr	x2, [x8, #0xf48]
1008380d4:     	mov	x0, x20
1008380d8:     	mov	x1, x19
1008380dc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1008380e0:     	mov	x23, x0
1008380e4:     	cbz	x0, 0x100838568 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x7d4>
1008380e8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008380ec:     	ldr	x1, [x1, #0x98]
1008380f0:     	mov	x0, x23
1008380f4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1008380f8:     	cbz	w0, 0x1008385b0 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x81c>
1008380fc:     	cmn	w0, #0x1
100838100:     	b.eq	0x10083858c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x7f8>
100838104:     	ldr	x2, [x28, #0x160]
100838108:     	mov	x0, x20
10083810c:     	mov	x1, x23
100838110:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100838114:     	cbz	x0, 0x10083858c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x7f8>
100838118:     	mov	x27, x0
10083811c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100838120:     	ldr	x24, [x8, #0xf50]
100838124:     	mov	x0, x20
100838128:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10083812c:     	mov	w8, #0x3b               ; =59
100838130:     	str	w8, [x21, #0x28]
100838134:     	stp	x24, x0, [x29, #-0x80]
100838138:     	str	x0, [sp, #0x48]
10083813c:     	sub	x2, x29, #0x80
100838140:     	mov	x0, x20
100838144:     	mov	x1, x27
100838148:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10083814c:     	mov	x24, x0
100838150:     	ldr	x8, [x27]
100838154:     	subs	x8, x8, #0x1
100838158:     	str	x8, [x27]
10083815c:     	b.eq	0x100838670 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x8dc>
100838160:     	ldr	x0, [sp, #0x48]
100838164:     	ldr	x8, [x0]
100838168:     	subs	x8, x8, #0x1
10083816c:     	str	x8, [x0]
100838170:     	b.eq	0x100838694 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x900>
100838174:     	cbnz	x24, 0x1008385bc <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x828>
100838178:     	b	0x100838590 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x7fc>
10083817c:     	ldr	x8, [x22, #0x8]
100838180:     	ldr	x8, [x8, #0x30]
100838184:     	mov	x0, x22
100838188:     	blr	x8
10083818c:     	cbnz	x23, 0x100837f50 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x1bc>
100838190:     	mov	x22, #0x0               ; =0
100838194:     	mov	x24, #0x0               ; =0
100838198:     	b	0x1008381d4 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x440>
10083819c:     	ldr	x8, [x23, #0x8]
1008381a0:     	ldr	x8, [x8, #0x30]
1008381a4:     	mov	x0, x23
1008381a8:     	blr	x8
1008381ac:     	cbnz	x24, 0x100837f7c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x1e8>
1008381b0:     	mov	x22, #0x0               ; =0
1008381b4:     	b	0x1008381d0 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x43c>
1008381b8:     	ldr	x8, [x24, #0x8]
1008381bc:     	ldr	x8, [x8, #0x30]
1008381c0:     	mov	x0, x24
1008381c4:     	blr	x8
1008381c8:     	cbnz	x22, 0x100837fa8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x214>
1008381cc:     	mov	x24, #0x0               ; =0
1008381d0:     	mov	x23, #0x0               ; =0
1008381d4:     	mov	x25, #0x0               ; =0
1008381d8:     	mov	x27, #0x0               ; =0
1008381dc:     	mov	x26, #0x0               ; =0
1008381e0:     	ldr	q0, [x20, #0x60]
1008381e4:     	str	q0, [sp, #0x90]
1008381e8:     	ldr	x8, [x20, #0x70]
1008381ec:     	str	x8, [sp, #0xa0]
1008381f0:     	stp	xzr, xzr, [x20, #0x68]
1008381f4:     	str	xzr, [x20, #0x60]
1008381f8:     	mov	w1, #0x34               ; =52
1008381fc:     	ldr	x28, [sp, #0xa0]
100838200:     	cbz	x28, 0x100838234 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x4a0>
100838204:     	ldr	x8, [x28, #0x18]
100838208:     	cmp	x8, x21
10083820c:     	b.eq	0x100838270 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x4dc>
100838210:     	mov	x0, x21
100838214:     	bl	0x102443930 <_MAKE_TRACEBACK>
100838218:     	str	x28, [x0, #0x10]
10083821c:     	ldr	x8, [x28]
100838220:     	add	x8, x8, #0x1
100838224:     	str	x8, [x28]
100838228:     	ldr	x8, [sp, #0xa0]
10083822c:     	cbnz	x8, 0x100838244 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x4b0>
100838230:     	b	0x10083826c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x4d8>
100838234:     	mov	x0, x21
100838238:     	bl	0x102443930 <_MAKE_TRACEBACK>
10083823c:     	ldr	x8, [sp, #0xa0]
100838240:     	cbz	x8, 0x10083826c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x4d8>
100838244:     	ldr	x9, [x8]
100838248:     	subs	x9, x9, #0x1
10083824c:     	str	x9, [x8]
100838250:     	b.ne	0x10083826c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x4d8>
100838254:     	ldr	x9, [x8, #0x8]
100838258:     	ldr	x9, [x9, #0x30]
10083825c:     	mov	x28, x0
100838260:     	mov	x0, x8
100838264:     	blr	x9
100838268:     	mov	x0, x28
10083826c:     	str	x0, [sp, #0xa0]
100838270:     	stp	x23, x24, [sp, #0x28]
100838274:     	stp	x27, x25, [sp, #0x18]
100838278:     	stp	x22, x26, [sp, #0x8]
10083827c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100838280:     	add	x1, x1, #0xbb8
100838284:     	str	x19, [sp]
100838288:     	mov	x0, x21
10083828c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100838290:     	adrp	x28, 0x102605000 <__MergedGlobals.78+0xd8>
100838294:     	ldr	x0, [x28, #0xe38]
100838298:     	cmp	x21, x0
10083829c:     	b.ne	0x1008382c0 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x52c>
1008382a0:     	ldr	x8, [x0]
1008382a4:     	subs	x8, x8, #0x1
1008382a8:     	str	x8, [x0]
1008382ac:     	b.ne	0x1008382bc <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x528>
1008382b0:     	ldr	x8, [x0, #0x8]
1008382b4:     	ldr	x8, [x8, #0x30]
1008382b8:     	blr	x8
1008382bc:     	str	xzr, [x28, #0xe38]
1008382c0:     	ldr	x8, [x20, #0x38]
1008382c4:     	ldr	x9, [x8, #0x8]
1008382c8:     	ldp	x21, x9, [x9, #0x28]
1008382cc:     	str	x9, [x8, #0x8]
1008382d0:     	mov	w8, #-0x1               ; =-1
1008382d4:     	str	w8, [x21, #0x40]
1008382d8:     	ldr	x0, [x21, #0x10]
1008382dc:     	cbz	x0, 0x1008382f4 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x560>
1008382e0:     	str	xzr, [x21, #0x10]
1008382e4:     	ldr	x8, [x0]
1008382e8:     	subs	x8, x8, #0x1
1008382ec:     	str	x8, [x0]
1008382f0:     	b.eq	0x1008384fc <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x768>
1008382f4:     	ldr	x8, [x21]
1008382f8:     	subs	x8, x8, #0x1
1008382fc:     	str	x8, [x21]
100838300:     	b.ne	0x100838314 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x580>
100838304:     	ldr	x8, [x21, #0x8]
100838308:     	ldr	x8, [x8, #0x30]
10083830c:     	mov	x0, x21
100838310:     	blr	x8
100838314:     	str	xzr, [x21, #0x88]
100838318:     	ldr	q0, [sp, #0x90]
10083831c:     	str	q0, [sp, #0x50]
100838320:     	ldr	x8, [sp, #0xa0]
100838324:     	str	x8, [sp, #0x60]
100838328:     	stp	xzr, xzr, [sp, #0x90]
10083832c:     	str	xzr, [sp, #0xa0]
100838330:     	cbz	x22, 0x100838354 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x5c0>
100838334:     	ldr	x8, [x22]
100838338:     	subs	x8, x8, #0x1
10083833c:     	str	x8, [x22]
100838340:     	b.ne	0x100838354 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x5c0>
100838344:     	ldr	x8, [x22, #0x8]
100838348:     	ldr	x8, [x8, #0x30]
10083834c:     	mov	x0, x22
100838350:     	blr	x8
100838354:     	cbz	x26, 0x100838378 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x5e4>
100838358:     	ldr	x8, [x26]
10083835c:     	subs	x8, x8, #0x1
100838360:     	str	x8, [x26]
100838364:     	b.ne	0x100838378 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x5e4>
100838368:     	ldr	x8, [x26, #0x8]
10083836c:     	ldr	x8, [x8, #0x30]
100838370:     	mov	x0, x26
100838374:     	blr	x8
100838378:     	cbz	x27, 0x10083839c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x608>
10083837c:     	ldr	x8, [x27]
100838380:     	subs	x8, x8, #0x1
100838384:     	str	x8, [x27]
100838388:     	b.ne	0x10083839c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x608>
10083838c:     	ldr	x8, [x27, #0x8]
100838390:     	ldr	x8, [x8, #0x30]
100838394:     	mov	x0, x27
100838398:     	blr	x8
10083839c:     	cbz	x25, 0x1008383c0 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x62c>
1008383a0:     	ldr	x8, [x25]
1008383a4:     	subs	x8, x8, #0x1
1008383a8:     	str	x8, [x25]
1008383ac:     	b.ne	0x1008383c0 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x62c>
1008383b0:     	ldr	x8, [x25, #0x8]
1008383b4:     	ldr	x8, [x8, #0x30]
1008383b8:     	mov	x0, x25
1008383bc:     	blr	x8
1008383c0:     	cbz	x23, 0x1008383e4 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x650>
1008383c4:     	ldr	x8, [x23]
1008383c8:     	subs	x8, x8, #0x1
1008383cc:     	str	x8, [x23]
1008383d0:     	b.ne	0x1008383e4 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x650>
1008383d4:     	ldr	x8, [x23, #0x8]
1008383d8:     	ldr	x8, [x8, #0x30]
1008383dc:     	mov	x0, x23
1008383e0:     	blr	x8
1008383e4:     	cbz	x24, 0x100838408 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x674>
1008383e8:     	ldr	x8, [x24]
1008383ec:     	subs	x8, x8, #0x1
1008383f0:     	str	x8, [x24]
1008383f4:     	b.ne	0x100838408 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x674>
1008383f8:     	ldr	x8, [x24, #0x8]
1008383fc:     	ldr	x8, [x8, #0x30]
100838400:     	mov	x0, x24
100838404:     	blr	x8
100838408:     	ldr	q0, [sp, #0x50]
10083840c:     	str	q0, [sp, #0x90]
100838410:     	ldr	x8, [sp, #0x60]
100838414:     	str	x8, [sp, #0xa0]
100838418:     	ldr	x8, [x19]
10083841c:     	subs	x8, x8, #0x1
100838420:     	str	x8, [x19]
100838424:     	b.ne	0x100838438 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x6a4>
100838428:     	ldr	x8, [x19, #0x8]
10083842c:     	ldr	x8, [x8, #0x30]
100838430:     	mov	x0, x19
100838434:     	blr	x8
100838438:     	ldr	x8, [sp, #0xa0]
10083843c:     	ldp	x0, x21, [x20, #0x60]
100838440:     	ldr	x19, [x20, #0x70]
100838444:     	ldr	q0, [sp, #0x90]
100838448:     	str	q0, [x20, #0x60]
10083844c:     	str	x8, [x20, #0x70]
100838450:     	cbz	x0, 0x100838470 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x6dc>
100838454:     	ldr	x8, [x0]
100838458:     	subs	x8, x8, #0x1
10083845c:     	str	x8, [x0]
100838460:     	b.ne	0x100838470 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x6dc>
100838464:     	ldr	x8, [x0, #0x8]
100838468:     	ldr	x8, [x8, #0x30]
10083846c:     	blr	x8
100838470:     	cbz	x21, 0x100838494 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x700>
100838474:     	ldr	x8, [x21]
100838478:     	subs	x8, x8, #0x1
10083847c:     	str	x8, [x21]
100838480:     	b.ne	0x100838494 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x700>
100838484:     	ldr	x8, [x21, #0x8]
100838488:     	ldr	x8, [x8, #0x30]
10083848c:     	mov	x0, x21
100838490:     	blr	x8
100838494:     	mov	x0, #0x0                ; =0
100838498:     	cbz	x19, 0x1008384c4 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x730>
10083849c:     	ldr	x8, [x19]
1008384a0:     	subs	x8, x8, #0x1
1008384a4:     	str	x8, [x19]
1008384a8:     	b.ne	0x1008384c4 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x730>
1008384ac:     	ldr	x8, [x19, #0x8]
1008384b0:     	ldr	x8, [x8, #0x30]
1008384b4:     	mov	x20, x0
1008384b8:     	mov	x0, x19
1008384bc:     	blr	x8
1008384c0:     	mov	x0, x20
1008384c4:     	ldur	x8, [x29, #-0x60]
1008384c8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008384cc:     	ldr	x9, [x9, #0x10]
1008384d0:     	ldr	x9, [x9]
1008384d4:     	cmp	x9, x8
1008384d8:     	b.ne	0x100838f30 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x119c>
1008384dc:     	ldp	x29, x30, [sp, #0x130]
1008384e0:     	ldp	x20, x19, [sp, #0x120]
1008384e4:     	ldp	x22, x21, [sp, #0x110]
1008384e8:     	ldp	x24, x23, [sp, #0x100]
1008384ec:     	ldp	x26, x25, [sp, #0xf0]
1008384f0:     	ldp	x28, x27, [sp, #0xe0]
1008384f4:     	add	sp, sp, #0x140
1008384f8:     	ret
1008384fc:     	ldr	x8, [x0, #0x8]
100838500:     	ldr	x8, [x8, #0x30]
100838504:     	blr	x8
100838508:     	ldr	x8, [x21]
10083850c:     	subs	x8, x8, #0x1
100838510:     	str	x8, [x21]
100838514:     	b.ne	0x100838314 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x580>
100838518:     	b	0x100838304 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x570>
10083851c:     	mov	x23, #0x0               ; =0
100838520:     	b	0x100838528 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x794>
100838524:     	mov	x24, #0x0               ; =0
100838528:     	mov	x25, #0x0               ; =0
10083852c:     	mov	x27, #0x0               ; =0
100838530:     	mov	x26, #0x0               ; =0
100838534:     	ldr	q0, [x20, #0x60]
100838538:     	str	q0, [sp, #0x90]
10083853c:     	ldr	x8, [x20, #0x70]
100838540:     	str	x8, [sp, #0xa0]
100838544:     	stp	xzr, xzr, [x20, #0x68]
100838548:     	str	xzr, [x20, #0x60]
10083854c:     	mov	w1, #0x35               ; =53
100838550:     	b	0x1008381fc <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x468>
100838554:     	mov	x24, #0x0               ; =0
100838558:     	mov	x23, #0x0               ; =0
10083855c:     	mov	x25, #0x0               ; =0
100838560:     	mov	x27, #0x0               ; =0
100838564:     	b	0x100838534 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x7a0>
100838568:     	mov	x24, #0x0               ; =0
10083856c:     	ldr	q0, [x20, #0x60]
100838570:     	str	q0, [sp, #0x90]
100838574:     	ldr	x8, [x20, #0x70]
100838578:     	str	x8, [sp, #0xa0]
10083857c:     	stp	xzr, xzr, [x20, #0x68]
100838580:     	str	xzr, [x20, #0x60]
100838584:     	mov	w1, #0x3a               ; =58
100838588:     	b	0x100838824 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xa90>
10083858c:     	mov	x24, #0x0               ; =0
100838590:     	ldr	q0, [x20, #0x60]
100838594:     	str	q0, [sp, #0x90]
100838598:     	ldr	x8, [x20, #0x70]
10083859c:     	str	x8, [sp, #0xa0]
1008385a0:     	stp	xzr, xzr, [x20, #0x68]
1008385a4:     	str	xzr, [x20, #0x60]
1008385a8:     	mov	w1, #0x3b               ; =59
1008385ac:     	b	0x100838824 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xa90>
1008385b0:     	mov	x0, x20
1008385b4:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1008385b8:     	mov	x24, x0
1008385bc:     	ldr	x2, [x28, #0x160]
1008385c0:     	mov	x0, x20
1008385c4:     	mov	x1, x24
1008385c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008385cc:     	cbz	x0, 0x100838808 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xa74>
1008385d0:     	mov	x27, x0
1008385d4:     	mov	w8, #0x3c               ; =60
1008385d8:     	str	w8, [x21, #0x28]
1008385dc:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008385e0:     	ldr	x2, [x8, #0xf58]
1008385e4:     	mov	x0, x20
1008385e8:     	mov	x1, x27
1008385ec:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1008385f0:     	mov	x9, x27
1008385f4:     	mov	x27, x0
1008385f8:     	ldr	x8, [x9]
1008385fc:     	subs	x8, x8, #0x1
100838600:     	str	x8, [x9]
100838604:     	b.ne	0x100838618 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x884>
100838608:     	ldr	x8, [x9, #0x8]
10083860c:     	ldr	x8, [x8, #0x30]
100838610:     	mov	x0, x9
100838614:     	blr	x8
100838618:     	cbz	x27, 0x100838808 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xa74>
10083861c:     	mov	x0, x27
100838620:     	bl	0x100834cc8 <_CHECK_IF_TRUE>
100838624:     	cmp	w0, #0x1
100838628:     	b.eq	0x100838728 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x994>
10083862c:     	cmn	w0, #0x1
100838630:     	b.ne	0x1008386a8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x914>
100838634:     	ldr	q0, [x20, #0x60]
100838638:     	str	q0, [sp, #0x90]
10083863c:     	ldr	x8, [x20, #0x70]
100838640:     	str	x8, [sp, #0xa0]
100838644:     	stp	xzr, xzr, [x20, #0x68]
100838648:     	str	xzr, [x20, #0x60]
10083864c:     	ldr	x8, [x27]
100838650:     	subs	x8, x8, #0x1
100838654:     	str	x8, [x27]
100838658:     	b.ne	0x100838820 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xa8c>
10083865c:     	ldr	x8, [x27, #0x8]
100838660:     	ldr	x8, [x8, #0x30]
100838664:     	mov	x0, x27
100838668:     	blr	x8
10083866c:     	b	0x100838820 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xa8c>
100838670:     	ldr	x8, [x27, #0x8]
100838674:     	ldr	x8, [x8, #0x30]
100838678:     	mov	x0, x27
10083867c:     	blr	x8
100838680:     	ldr	x0, [sp, #0x48]
100838684:     	ldr	x8, [x0]
100838688:     	subs	x8, x8, #0x1
10083868c:     	str	x8, [x0]
100838690:     	b.ne	0x100838174 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x3e0>
100838694:     	ldr	x8, [x0, #0x8]
100838698:     	ldr	x8, [x8, #0x30]
10083869c:     	blr	x8
1008386a0:     	cbnz	x24, 0x1008385bc <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x828>
1008386a4:     	b	0x100838590 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x7fc>
1008386a8:     	ldr	x8, [x27]
1008386ac:     	subs	x8, x8, #0x1
1008386b0:     	str	x8, [x27]
1008386b4:     	b.ne	0x1008386c8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x934>
1008386b8:     	ldr	x8, [x27, #0x8]
1008386bc:     	ldr	x8, [x8, #0x30]
1008386c0:     	mov	x0, x27
1008386c4:     	blr	x8
1008386c8:     	ldr	x2, [x28, #0x160]
1008386cc:     	mov	x0, x20
1008386d0:     	mov	x1, x23
1008386d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008386d8:     	cbz	x0, 0x100838808 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xa74>
1008386dc:     	mov	x27, x0
1008386e0:     	mov	w8, #0x3c               ; =60
1008386e4:     	str	w8, [x21, #0x28]
1008386e8:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008386ec:     	ldr	x2, [x8, #0xf60]
1008386f0:     	mov	x0, x20
1008386f4:     	mov	x1, x27
1008386f8:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
1008386fc:     	mov	x9, x27
100838700:     	mov	x27, x0
100838704:     	ldr	x8, [x9]
100838708:     	subs	x8, x8, #0x1
10083870c:     	str	x8, [x9]
100838710:     	b.ne	0x100838724 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x990>
100838714:     	ldr	x8, [x9, #0x8]
100838718:     	ldr	x8, [x8, #0x30]
10083871c:     	mov	x0, x9
100838720:     	blr	x8
100838724:     	cbz	x27, 0x100838808 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xa74>
100838728:     	ldr	x8, [x25]
10083872c:     	subs	x8, x8, #0x1
100838730:     	str	x8, [x25]
100838734:     	b.ne	0x100838748 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x9b4>
100838738:     	ldr	x8, [x25, #0x8]
10083873c:     	ldr	x8, [x8, #0x30]
100838740:     	mov	x0, x25
100838744:     	blr	x8
100838748:     	ldr	x2, [x28, #0x160]
10083874c:     	mov	x0, x20
100838750:     	mov	x1, x24
100838754:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100838758:     	cbz	x0, 0x100838f00 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x116c>
10083875c:     	mov	x9, x0
100838760:     	mov	w8, #0x3d               ; =61
100838764:     	str	w8, [x21, #0x28]
100838768:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083876c:     	ldr	x2, [x8, #0xf68]
100838770:     	mov	x0, x20
100838774:     	str	x9, [sp, #0x48]
100838778:     	mov	x1, x9
10083877c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100838780:     	ldr	x9, [sp, #0x48]
100838784:     	ldr	x8, [x9]
100838788:     	subs	x8, x8, #0x1
10083878c:     	str	x8, [x9]
100838790:     	str	x0, [sp, #0x40]
100838794:     	b.ne	0x1008387ac <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xa18>
100838798:     	ldr	x8, [x9, #0x8]
10083879c:     	ldr	x8, [x8, #0x30]
1008387a0:     	mov	x0, x9
1008387a4:     	blr	x8
1008387a8:     	ldr	x0, [sp, #0x40]
1008387ac:     	cbz	x0, 0x100838f00 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x116c>
1008387b0:     	bl	0x100834cc8 <_CHECK_IF_TRUE>
1008387b4:     	cmp	w0, #0x1
1008387b8:     	b.eq	0x100838ee4 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x1150>
1008387bc:     	cmn	w0, #0x1
1008387c0:     	b.ne	0x100838e60 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x10cc>
1008387c4:     	ldr	q0, [x20, #0x60]
1008387c8:     	str	q0, [sp, #0x90]
1008387cc:     	ldr	x8, [x20, #0x70]
1008387d0:     	str	x8, [sp, #0xa0]
1008387d4:     	stp	xzr, xzr, [x20, #0x68]
1008387d8:     	str	xzr, [x20, #0x60]
1008387dc:     	ldr	x9, [sp, #0x40]
1008387e0:     	ldr	x8, [x9]
1008387e4:     	subs	x8, x8, #0x1
1008387e8:     	str	x8, [x9]
1008387ec:     	b.ne	0x100838800 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xa6c>
1008387f0:     	ldr	x0, [sp, #0x40]
1008387f4:     	ldr	x8, [x0, #0x8]
1008387f8:     	ldr	x8, [x8, #0x30]
1008387fc:     	blr	x8
100838800:     	mov	w1, #0x3d               ; =61
100838804:     	b	0x100838828 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xa94>
100838808:     	ldr	q0, [x20, #0x60]
10083880c:     	str	q0, [sp, #0x90]
100838810:     	ldr	x8, [x20, #0x70]
100838814:     	str	x8, [sp, #0xa0]
100838818:     	stp	xzr, xzr, [x20, #0x68]
10083881c:     	str	xzr, [x20, #0x60]
100838820:     	mov	w1, #0x3c               ; =60
100838824:     	mov	x27, x25
100838828:     	ldr	q0, [sp, #0x90]
10083882c:     	stur	q0, [x29, #-0x80]
100838830:     	ldr	x8, [sp, #0xa0]
100838834:     	stur	x8, [x29, #-0x70]
100838838:     	stp	xzr, xzr, [sp, #0x98]
10083883c:     	str	xzr, [sp, #0x90]
100838840:     	ldr	x9, [x20, #0x140]
100838844:     	cbz	x9, 0x100838854 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xac0>
100838848:     	ldr	x8, [x9]
10083884c:     	add	x8, x8, #0x1
100838850:     	str	x8, [x9]
100838854:     	str	x9, [sp, #0x48]
100838858:     	ldur	x28, [x29, #-0x70]
10083885c:     	mov	x0, x21
100838860:     	bl	0x102443930 <_MAKE_TRACEBACK>
100838864:     	cbz	x28, 0x100838878 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xae4>
100838868:     	str	x28, [x0, #0x10]
10083886c:     	ldr	x8, [x28]
100838870:     	add	x8, x8, #0x1
100838874:     	str	x8, [x28]
100838878:     	ldur	x8, [x29, #-0x70]
10083887c:     	cbz	x8, 0x1008388a8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xb14>
100838880:     	ldr	x9, [x8]
100838884:     	subs	x9, x9, #0x1
100838888:     	str	x9, [x8]
10083888c:     	b.ne	0x1008388a8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xb14>
100838890:     	ldr	x9, [x8, #0x8]
100838894:     	ldr	x9, [x9, #0x30]
100838898:     	mov	x28, x0
10083889c:     	mov	x0, x8
1008388a0:     	blr	x9
1008388a4:     	mov	x0, x28
1008388a8:     	stur	x0, [x29, #-0x70]
1008388ac:     	sub	x1, x29, #0x80
1008388b0:     	mov	x0, x20
1008388b4:     	bl	0x100835764 <_PUBLISH_CURRENT_EXCEPTION>
1008388b8:     	ldr	x8, [x20, #0x140]
1008388bc:     	ldr	x1, [x8, #0x8]
1008388c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008388c4:     	ldr	x8, [x8, #0xe0]
1008388c8:     	ldr	x2, [x8]
1008388cc:     	mov	x0, x20
1008388d0:     	bl	0x1008358a4 <_EXCEPTION_MATCH_BOOL>
1008388d4:     	cbz	w0, 0x10083896c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xbd8>
1008388d8:     	ldr	x0, [x20, #0x140]
1008388dc:     	ldr	x8, [sp, #0x48]
1008388e0:     	str	x8, [x20, #0x140]
1008388e4:     	cbz	x0, 0x100838904 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xb70>
1008388e8:     	ldr	x8, [x0]
1008388ec:     	subs	x8, x8, #0x1
1008388f0:     	str	x8, [x0]
1008388f4:     	b.ne	0x100838904 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xb70>
1008388f8:     	ldr	x8, [x0, #0x8]
1008388fc:     	ldr	x8, [x8, #0x30]
100838900:     	blr	x8
100838904:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100838908:     	ldr	x8, [x8, #0xf78]
10083890c:     	str	x8, [sp, #0x40]
100838910:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100838914:     	ldr	x28, [x28, #0x3a0]
100838918:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083891c:     	ldr	x8, [x8, #0x380]
100838920:     	cmp	x22, x28
100838924:     	b.eq	0x100838a44 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xcb0>
100838928:     	mov	x28, x27
10083892c:     	cmp	x22, x8
100838930:     	b.eq	0x100838a44 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xcb0>
100838934:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100838938:     	ldr	x8, [x8, #0x388]
10083893c:     	mov	x28, x27
100838940:     	cmp	x22, x8
100838944:     	b.eq	0x100838a44 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xcb0>
100838948:     	ldr	x8, [x22, #0x8]
10083894c:     	ldr	x9, [x8, #0x60]
100838950:     	cbz	x9, 0x1008389fc <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xc68>
100838954:     	ldr	x9, [x9, #0x48]
100838958:     	cbz	x9, 0x1008389fc <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xc68>
10083895c:     	mov	x0, x22
100838960:     	blr	x9
100838964:     	sxtw	x0, w0
100838968:     	b	0x100838a38 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xca4>
10083896c:     	add	x1, sp, #0x90
100838970:     	mov	x0, x20
100838974:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100838978:     	tbz	w0, #0x0, 0x100838f20 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x118c>
10083897c:     	mov	w1, #0x0                ; =0
100838980:     	ldr	x8, [sp, #0xa0]
100838984:     	cbz	x8, 0x10083899c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xc08>
100838988:     	ldr	x9, [x8, #0x18]
10083898c:     	cmp	x9, x21
100838990:     	b.ne	0x10083899c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xc08>
100838994:     	ldr	w8, [x8, #0x24]
100838998:     	str	w8, [x21, #0x28]
10083899c:     	ldr	q0, [sp, #0x90]
1008389a0:     	str	q0, [sp, #0x70]
1008389a4:     	ldr	x8, [sp, #0xa0]
1008389a8:     	str	x8, [sp, #0x80]
1008389ac:     	stp	xzr, xzr, [sp, #0x98]
1008389b0:     	str	xzr, [sp, #0x90]
1008389b4:     	ldr	x0, [x20, #0x140]
1008389b8:     	ldr	x8, [sp, #0x48]
1008389bc:     	str	x8, [x20, #0x140]
1008389c0:     	cbz	x0, 0x1008389e8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xc54>
1008389c4:     	ldr	x8, [x0]
1008389c8:     	subs	x8, x8, #0x1
1008389cc:     	str	x8, [x0]
1008389d0:     	b.ne	0x1008389e8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xc54>
1008389d4:     	ldr	x8, [x0, #0x8]
1008389d8:     	ldr	x8, [x8, #0x30]
1008389dc:     	mov	x28, x1
1008389e0:     	blr	x8
1008389e4:     	mov	x1, x28
1008389e8:     	ldr	q0, [sp, #0x70]
1008389ec:     	str	q0, [sp, #0x90]
1008389f0:     	ldr	x8, [sp, #0x80]
1008389f4:     	str	x8, [sp, #0xa0]
1008389f8:     	b	0x1008381fc <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x468>
1008389fc:     	ldr	x9, [x8, #0x70]
100838a00:     	cbz	x9, 0x100838a18 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xc84>
100838a04:     	ldr	x9, [x9]
100838a08:     	cbz	x9, 0x100838a18 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xc84>
100838a0c:     	mov	x0, x22
100838a10:     	blr	x9
100838a14:     	b	0x100838a38 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xca4>
100838a18:     	ldr	x8, [x8, #0x68]
100838a1c:     	mov	x28, x22
100838a20:     	cbz	x8, 0x100838a44 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xcb0>
100838a24:     	ldr	x8, [x8]
100838a28:     	mov	x28, x22
100838a2c:     	cbz	x8, 0x100838a44 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xcb0>
100838a30:     	mov	x0, x22
100838a34:     	blr	x8
100838a38:     	mov	x28, x22
100838a3c:     	cmp	x0, #0x0
100838a40:     	b.le	0x100838bec <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xe58>
100838a44:     	mov	w0, #0x3                ; =3
100838a48:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100838a4c:     	str	x0, [sp, #0x48]
100838a50:     	ldr	x1, [sp, #0x40]
100838a54:     	mov	x2, x28
100838a58:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100838a5c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100838a60:     	ldr	x1, [x8, #0xf80]
100838a64:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100838a68:     	ldr	x2, [x2, #0x3a0]
100838a6c:     	cmp	x26, x2
100838a70:     	b.eq	0x100838ac8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xd34>
100838a74:     	mov	x2, x25
100838a78:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100838a7c:     	ldr	x8, [x8, #0x380]
100838a80:     	cmp	x26, x8
100838a84:     	ldr	x0, [sp, #0x48]
100838a88:     	b.eq	0x100838b28 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xd94>
100838a8c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100838a90:     	ldr	x8, [x8, #0x388]
100838a94:     	mov	x2, x25
100838a98:     	cmp	x26, x8
100838a9c:     	b.eq	0x100838b28 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xd94>
100838aa0:     	ldr	x8, [x26, #0x8]
100838aa4:     	ldr	x9, [x8, #0x60]
100838aa8:     	cbz	x9, 0x100838ad0 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xd3c>
100838aac:     	ldr	x9, [x9, #0x48]
100838ab0:     	cbz	x9, 0x100838ad0 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xd3c>
100838ab4:     	str	x1, [sp, #0x40]
100838ab8:     	mov	x0, x26
100838abc:     	blr	x9
100838ac0:     	sxtw	x8, w0
100838ac4:     	b	0x100838b18 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xd84>
100838ac8:     	ldr	x0, [sp, #0x48]
100838acc:     	b	0x100838b28 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xd94>
100838ad0:     	ldr	x9, [x8, #0x70]
100838ad4:     	cbz	x9, 0x100838af0 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xd5c>
100838ad8:     	ldr	x9, [x9]
100838adc:     	cbz	x9, 0x100838af0 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xd5c>
100838ae0:     	str	x1, [sp, #0x40]
100838ae4:     	mov	x0, x26
100838ae8:     	blr	x9
100838aec:     	b	0x100838b14 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xd80>
100838af0:     	ldr	x8, [x8, #0x68]
100838af4:     	mov	x2, x26
100838af8:     	cbz	x8, 0x100838b28 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xd94>
100838afc:     	ldr	x8, [x8]
100838b00:     	mov	x2, x26
100838b04:     	cbz	x8, 0x100838b28 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xd94>
100838b08:     	str	x1, [sp, #0x40]
100838b0c:     	mov	x0, x26
100838b10:     	blr	x8
100838b14:     	mov	x8, x0
100838b18:     	mov	x2, x26
100838b1c:     	cmp	x8, #0x0
100838b20:     	ldp	x1, x0, [sp, #0x40]
100838b24:     	b.le	0x100838c14 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xe80>
100838b28:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100838b2c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100838b30:     	add	x8, x8, #0xf88
100838b34:     	ldr	x1, [x8], #0x8
100838b38:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100838b3c:     	ldr	x9, [x9, #0x3a0]
100838b40:     	cmp	x22, x9
100838b44:     	b.eq	0x100838b94 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xe00>
100838b48:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100838b4c:     	ldr	x8, [x8, #0x380]
100838b50:     	cmp	x22, x8
100838b54:     	ldr	x0, [sp, #0x48]
100838b58:     	str	x1, [sp, #0x40]
100838b5c:     	b.eq	0x100838c48 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xeb4>
100838b60:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100838b64:     	ldr	x8, [x8, #0x388]
100838b68:     	cmp	x22, x8
100838b6c:     	b.eq	0x100838c48 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xeb4>
100838b70:     	ldr	x8, [x22, #0x8]
100838b74:     	ldr	x9, [x8, #0x60]
100838b78:     	cbz	x9, 0x100838b9c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xe08>
100838b7c:     	ldr	x9, [x9, #0x48]
100838b80:     	cbz	x9, 0x100838b9c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xe08>
100838b84:     	mov	x0, x22
100838b88:     	blr	x9
100838b8c:     	sxtw	x8, w0
100838b90:     	b	0x100838bd4 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xe40>
100838b94:     	ldr	x0, [sp, #0x48]
100838b98:     	b	0x100838c70 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xedc>
100838b9c:     	ldr	x9, [x8, #0x70]
100838ba0:     	cbz	x9, 0x100838bb8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xe24>
100838ba4:     	ldr	x9, [x9]
100838ba8:     	cbz	x9, 0x100838bb8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xe24>
100838bac:     	mov	x0, x22
100838bb0:     	blr	x9
100838bb4:     	b	0x100838bd0 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xe3c>
100838bb8:     	ldr	x8, [x8, #0x68]
100838bbc:     	cbz	x8, 0x100838be0 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xe4c>
100838bc0:     	ldr	x8, [x8]
100838bc4:     	cbz	x8, 0x100838be0 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xe4c>
100838bc8:     	mov	x0, x22
100838bcc:     	blr	x8
100838bd0:     	mov	x8, x0
100838bd4:     	cmp	x8, #0x0
100838bd8:     	ldp	x1, x0, [sp, #0x40]
100838bdc:     	b.le	0x100838c30 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xe9c>
100838be0:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100838be4:     	add	x8, x8, #0xf90
100838be8:     	b	0x100838c70 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xedc>
100838bec:     	mov	x28, x27
100838bf0:     	cbz	x0, 0x100838a44 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xcb0>
100838bf4:     	ldr	q0, [x20, #0x60]
100838bf8:     	str	q0, [sp, #0x90]
100838bfc:     	ldr	x8, [x20, #0x70]
100838c00:     	str	x8, [sp, #0xa0]
100838c04:     	stp	xzr, xzr, [x20, #0x68]
100838c08:     	str	xzr, [x20, #0x60]
100838c0c:     	mov	w1, #0x42               ; =66
100838c10:     	b	0x1008381fc <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x468>
100838c14:     	mov	x2, x25
100838c18:     	cbz	x8, 0x100838b28 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xd94>
100838c1c:     	mov	x8, x20
100838c20:     	ldr	x9, [x8, #0x60]!
100838c24:     	str	x9, [sp, #0x90]
100838c28:     	mov	w1, #0x43               ; =67
100838c2c:     	b	0x100838e28 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x1094>
100838c30:     	cbz	x8, 0x100838c48 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xeb4>
100838c34:     	mov	x8, x20
100838c38:     	ldr	x9, [x8, #0x60]!
100838c3c:     	str	x9, [sp, #0x90]
100838c40:     	mov	w1, #0x44               ; =68
100838c44:     	b	0x100838e28 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x1094>
100838c48:     	mov	x0, x26
100838c4c:     	bl	0x100834cc8 <_CHECK_IF_TRUE>
100838c50:     	cmn	w0, #0x1
100838c54:     	b.eq	0x100838e14 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x1080>
100838c58:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100838c5c:     	add	x8, x8, #0xf90
100838c60:     	add	x9, x8, #0x8
100838c64:     	cmp	w0, #0x0
100838c68:     	csel	x8, x9, x8, eq
100838c6c:     	ldp	x1, x0, [sp, #0x40]
100838c70:     	ldr	x2, [x8]
100838c74:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100838c78:     	ldr	x8, [x20, #0x38]
100838c7c:     	ldr	x9, [x8, #0x8]
100838c80:     	ldp	x20, x9, [x9, #0x28]
100838c84:     	str	x9, [x8, #0x8]
100838c88:     	mov	w8, #-0x1               ; =-1
100838c8c:     	str	w8, [x20, #0x40]
100838c90:     	ldr	x0, [x20, #0x10]
100838c94:     	cbz	x0, 0x100838cb8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xf24>
100838c98:     	str	xzr, [x20, #0x10]
100838c9c:     	ldr	x8, [x0]
100838ca0:     	subs	x8, x8, #0x1
100838ca4:     	str	x8, [x0]
100838ca8:     	b.ne	0x100838cb8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xf24>
100838cac:     	ldr	x8, [x0, #0x8]
100838cb0:     	ldr	x8, [x8, #0x30]
100838cb4:     	blr	x8
100838cb8:     	ldr	x8, [x20]
100838cbc:     	subs	x8, x8, #0x1
100838cc0:     	str	x8, [x20]
100838cc4:     	ldr	x0, [sp, #0x48]
100838cc8:     	b.eq	0x100838d18 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xf84>
100838ccc:     	str	xzr, [x20, #0x88]
100838cd0:     	ldr	x8, [x22]
100838cd4:     	subs	x8, x8, #0x1
100838cd8:     	str	x8, [x22]
100838cdc:     	b.eq	0x100838d40 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xfac>
100838ce0:     	ldr	x8, [x26]
100838ce4:     	subs	x8, x8, #0x1
100838ce8:     	str	x8, [x26]
100838cec:     	b.eq	0x100838d64 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xfd0>
100838cf0:     	ldr	x8, [x27]
100838cf4:     	subs	x8, x8, #0x1
100838cf8:     	str	x8, [x27]
100838cfc:     	b.eq	0x100838d88 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xff4>
100838d00:     	ldr	x8, [x25]
100838d04:     	subs	x8, x8, #0x1
100838d08:     	str	x8, [x25]
100838d0c:     	b.eq	0x100838dac <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x1018>
100838d10:     	cbnz	x23, 0x100838dc4 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x1030>
100838d14:     	b	0x100838de8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x1054>
100838d18:     	ldr	x8, [x20, #0x8]
100838d1c:     	ldr	x8, [x8, #0x30]
100838d20:     	mov	x0, x20
100838d24:     	blr	x8
100838d28:     	ldr	x0, [sp, #0x48]
100838d2c:     	str	xzr, [x20, #0x88]
100838d30:     	ldr	x8, [x22]
100838d34:     	subs	x8, x8, #0x1
100838d38:     	str	x8, [x22]
100838d3c:     	b.ne	0x100838ce0 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xf4c>
100838d40:     	ldr	x8, [x22, #0x8]
100838d44:     	ldr	x8, [x8, #0x30]
100838d48:     	mov	x0, x22
100838d4c:     	blr	x8
100838d50:     	ldr	x0, [sp, #0x48]
100838d54:     	ldr	x8, [x26]
100838d58:     	subs	x8, x8, #0x1
100838d5c:     	str	x8, [x26]
100838d60:     	b.ne	0x100838cf0 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xf5c>
100838d64:     	ldr	x8, [x26, #0x8]
100838d68:     	ldr	x8, [x8, #0x30]
100838d6c:     	mov	x0, x26
100838d70:     	blr	x8
100838d74:     	ldr	x0, [sp, #0x48]
100838d78:     	ldr	x8, [x27]
100838d7c:     	subs	x8, x8, #0x1
100838d80:     	str	x8, [x27]
100838d84:     	b.ne	0x100838d00 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xf6c>
100838d88:     	ldr	x8, [x27, #0x8]
100838d8c:     	ldr	x8, [x8, #0x30]
100838d90:     	mov	x0, x27
100838d94:     	blr	x8
100838d98:     	ldr	x0, [sp, #0x48]
100838d9c:     	ldr	x8, [x25]
100838da0:     	subs	x8, x8, #0x1
100838da4:     	str	x8, [x25]
100838da8:     	b.ne	0x100838d10 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xf7c>
100838dac:     	ldr	x8, [x25, #0x8]
100838db0:     	ldr	x8, [x8, #0x30]
100838db4:     	mov	x0, x25
100838db8:     	blr	x8
100838dbc:     	ldr	x0, [sp, #0x48]
100838dc0:     	cbz	x23, 0x100838de8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x1054>
100838dc4:     	ldr	x8, [x23]
100838dc8:     	subs	x8, x8, #0x1
100838dcc:     	str	x8, [x23]
100838dd0:     	b.ne	0x100838de8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x1054>
100838dd4:     	ldr	x8, [x23, #0x8]
100838dd8:     	ldr	x8, [x8, #0x30]
100838ddc:     	mov	x0, x23
100838de0:     	blr	x8
100838de4:     	ldr	x0, [sp, #0x48]
100838de8:     	cbz	x24, 0x10083849c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x708>
100838dec:     	ldr	x8, [x24]
100838df0:     	subs	x8, x8, #0x1
100838df4:     	str	x8, [x24]
100838df8:     	b.ne	0x10083849c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x708>
100838dfc:     	ldr	x8, [x24, #0x8]
100838e00:     	ldr	x8, [x8, #0x30]
100838e04:     	mov	x0, x24
100838e08:     	blr	x8
100838e0c:     	ldr	x0, [sp, #0x48]
100838e10:     	b	0x10083849c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x708>
100838e14:     	mov	x8, x20
100838e18:     	ldr	x9, [x8, #0x60]!
100838e1c:     	str	x9, [sp, #0x90]
100838e20:     	mov	w1, #0x44               ; =68
100838e24:     	ldr	x0, [sp, #0x48]
100838e28:     	ldp	x9, x10, [x20, #0x68]
100838e2c:     	stp	x9, x10, [sp, #0x98]
100838e30:     	stp	xzr, xzr, [x8, #0x8]
100838e34:     	str	xzr, [x8]
100838e38:     	ldr	x8, [x0]
100838e3c:     	subs	x8, x8, #0x1
100838e40:     	str	x8, [x0]
100838e44:     	b.ne	0x1008381fc <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x468>
100838e48:     	ldr	x8, [x0, #0x8]
100838e4c:     	ldr	x8, [x8, #0x30]
100838e50:     	mov	x28, x1
100838e54:     	blr	x8
100838e58:     	mov	x1, x28
100838e5c:     	b	0x1008381fc <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x468>
100838e60:     	ldr	x9, [sp, #0x40]
100838e64:     	ldr	x8, [x9]
100838e68:     	subs	x8, x8, #0x1
100838e6c:     	str	x8, [x9]
100838e70:     	b.ne	0x100838e84 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x10f0>
100838e74:     	ldr	x0, [sp, #0x40]
100838e78:     	ldr	x8, [x0, #0x8]
100838e7c:     	ldr	x8, [x8, #0x30]
100838e80:     	blr	x8
100838e84:     	ldr	x2, [x28, #0x160]
100838e88:     	mov	x0, x20
100838e8c:     	mov	x1, x23
100838e90:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100838e94:     	cbz	x0, 0x100838f00 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x116c>
100838e98:     	mov	x28, x0
100838e9c:     	mov	w8, #0x3d               ; =61
100838ea0:     	str	w8, [x21, #0x28]
100838ea4:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100838ea8:     	ldr	x2, [x8, #0xf70]
100838eac:     	mov	x0, x20
100838eb0:     	mov	x1, x28
100838eb4:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100838eb8:     	str	x0, [sp, #0x40]
100838ebc:     	ldr	x8, [x28]
100838ec0:     	subs	x8, x8, #0x1
100838ec4:     	str	x8, [x28]
100838ec8:     	b.ne	0x100838edc <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x1148>
100838ecc:     	ldr	x8, [x28, #0x8]
100838ed0:     	ldr	x8, [x8, #0x30]
100838ed4:     	mov	x0, x28
100838ed8:     	blr	x8
100838edc:     	ldr	x8, [sp, #0x40]
100838ee0:     	cbz	x8, 0x100838f00 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0x116c>
100838ee4:     	ldr	x8, [x25]
100838ee8:     	subs	x8, x8, #0x1
100838eec:     	str	x8, [x25]
100838ef0:     	mov	x0, x25
100838ef4:     	ldr	x25, [sp, #0x40]
100838ef8:     	b.ne	0x100838904 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xb70>
100838efc:     	b	0x1008388f8 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xb64>
100838f00:     	ldr	q0, [x20, #0x60]
100838f04:     	str	q0, [sp, #0x90]
100838f08:     	ldr	x8, [x20, #0x70]
100838f0c:     	str	x8, [sp, #0xa0]
100838f10:     	stp	xzr, xzr, [x20, #0x68]
100838f14:     	str	xzr, [x20, #0x60]
100838f18:     	mov	w1, #0x3d               ; =61
100838f1c:     	b	0x100838828 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xa94>
100838f20:     	mov	w1, #0x39               ; =57
100838f24:     	ldr	x8, [sp, #0xa0]
100838f28:     	cbnz	x8, 0x100838988 <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xbf4>
100838f2c:     	b	0x10083899c <_impl_backend$services$config_route_service$$$function__8_get_custom_ai_config+0xc08>
100838f30:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100838f34 <_impl_backend$services$config_route_service$$$function__9__masked_key>:
100838f34:     	sub	sp, sp, #0x80
100838f38:     	stp	x28, x27, [sp, #0x20]
100838f3c:     	stp	x26, x25, [sp, #0x30]
100838f40:     	stp	x24, x23, [sp, #0x40]
100838f44:     	stp	x22, x21, [sp, #0x50]
100838f48:     	stp	x20, x19, [sp, #0x60]
100838f4c:     	stp	x29, x30, [sp, #0x70]
100838f50:     	add	x29, sp, #0x70
100838f54:     	mov	x20, x0
100838f58:     	ldr	x19, [x2]
100838f5c:     	adrp	x27, 0x102605000 <__MergedGlobals.78+0xd8>
100838f60:     	ldr	x21, [x27, #0xe40]
100838f64:     	cbz	x21, 0x100838fa4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x70>
100838f68:     	ldr	x8, [x21]
100838f6c:     	cmp	x8, #0x2
100838f70:     	b.lt	0x100838f80 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x4c>
100838f74:     	sub	x8, x8, #0x1
100838f78:     	str	x8, [x21]
100838f7c:     	b	0x100838fa4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x70>
100838f80:     	ldr	x9, [x21, #0x10]
100838f84:     	cbz	x9, 0x100838fcc <_impl_backend$services$config_route_service$$$function__9__masked_key+0x98>
100838f88:     	subs	x8, x8, #0x1
100838f8c:     	str	x8, [x21]
100838f90:     	b.ne	0x100838fa4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x70>
100838f94:     	ldr	x8, [x21, #0x8]
100838f98:     	ldr	x8, [x8, #0x30]
100838f9c:     	mov	x0, x21
100838fa0:     	blr	x8
100838fa4:     	adrp	x22, 0x102605000 <__MergedGlobals.78+0xd8>
100838fa8:     	add	x22, x22, #0xdb0
100838fac:     	ldr	x1, [x22]
100838fb0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100838fb4:     	ldr	x2, [x8, #0xb10]
100838fb8:     	mov	x0, x20
100838fbc:     	mov	w3, #0x10               ; =16
100838fc0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100838fc4:     	mov	x21, x0
100838fc8:     	str	x0, [x22, #0x90]
100838fcc:     	ldr	x9, [x20, #0x38]
100838fd0:     	add	x10, x21, #0x58
100838fd4:     	ldr	x8, [x9, #0x8]
100838fd8:     	str	x8, [x21, #0x88]
100838fdc:     	str	x10, [x9, #0x8]
100838fe0:     	cbz	x8, 0x10083902c <_impl_backend$services$config_route_service$$$function__9__masked_key+0xf8>
100838fe4:     	ldrb	w9, [x8, #0x45]
100838fe8:     	cmp	w9, #0x1
100838fec:     	b.eq	0x10083900c <_impl_backend$services$config_route_service$$$function__9__masked_key+0xd8>
100838ff0:     	ldr	x9, [x8, #0x38]
100838ff4:     	ldr	x10, [x8, #0x20]
100838ff8:     	ldrsw	x11, [x10, #0xa8]
100838ffc:     	add	x10, x10, x11, lsl #1
100839000:     	add	x10, x10, #0xb8
100839004:     	cmp	x9, x10
100839008:     	b.lo	0x10083902c <_impl_backend$services$config_route_service$$$function__9__masked_key+0xf8>
10083900c:     	ldr	x9, [x21, #0x80]
100839010:     	cbz	x9, 0x10083902c <_impl_backend$services$config_route_service$$$function__9__masked_key+0xf8>
100839014:     	ldr	x8, [x8, #0x28]
100839018:     	str	x8, [x9, #0x10]
10083901c:     	cbz	x8, 0x10083902c <_impl_backend$services$config_route_service$$$function__9__masked_key+0xf8>
100839020:     	ldr	x9, [x8]
100839024:     	add	x9, x9, #0x1
100839028:     	str	x9, [x8]
10083902c:     	str	wzr, [x21, #0x40]
100839030:     	ldr	x8, [x21]
100839034:     	add	x8, x8, #0x1
100839038:     	str	x8, [x21]
10083903c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100839040:     	ldr	x25, [x25, #0x3a0]
100839044:     	cmp	x19, x25
100839048:     	b.eq	0x10083909c <_impl_backend$services$config_route_service$$$function__9__masked_key+0x168>
10083904c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100839050:     	ldr	x8, [x8, #0x380]
100839054:     	cmp	x19, x8
100839058:     	b.eq	0x1008390ec <_impl_backend$services$config_route_service$$$function__9__masked_key+0x1b8>
10083905c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100839060:     	ldr	x8, [x8, #0x388]
100839064:     	cmp	x19, x8
100839068:     	b.eq	0x1008390ec <_impl_backend$services$config_route_service$$$function__9__masked_key+0x1b8>
10083906c:     	ldr	x8, [x19, #0x8]
100839070:     	ldr	x9, [x8, #0x60]
100839074:     	cbz	x9, 0x1008390a4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x170>
100839078:     	ldr	x9, [x9, #0x48]
10083907c:     	cbz	x9, 0x1008390a4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x170>
100839080:     	mov	x0, x19
100839084:     	blr	x9
100839088:     	sxtw	x0, w0
10083908c:     	mov	x8, x19
100839090:     	cmp	x0, #0x0
100839094:     	b.gt	0x1008390f8 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x1c4>
100839098:     	b	0x1008390e0 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x1ac>
10083909c:     	mov	x8, x25
1008390a0:     	b	0x1008390f8 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x1c4>
1008390a4:     	ldr	x9, [x8, #0x70]
1008390a8:     	cbz	x9, 0x1008390b4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x180>
1008390ac:     	ldr	x9, [x9]
1008390b0:     	cbnz	x9, 0x1008390cc <_impl_backend$services$config_route_service$$$function__9__masked_key+0x198>
1008390b4:     	ldr	x9, [x8, #0x68]
1008390b8:     	mov	x8, x19
1008390bc:     	cbz	x9, 0x1008390f8 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x1c4>
1008390c0:     	ldr	x9, [x9]
1008390c4:     	mov	x8, x19
1008390c8:     	cbz	x9, 0x1008390f8 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x1c4>
1008390cc:     	mov	x0, x19
1008390d0:     	blr	x9
1008390d4:     	mov	x8, x19
1008390d8:     	cmp	x0, #0x0
1008390dc:     	b.gt	0x1008390f8 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x1c4>
1008390e0:     	cbz	x0, 0x1008390ec <_impl_backend$services$config_route_service$$$function__9__masked_key+0x1b8>
1008390e4:     	mov	x22, #0x0               ; =0
1008390e8:     	b	0x100839208 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x2d4>
1008390ec:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008390f0:     	add	x8, x8, #0xf78
1008390f4:     	ldr	x8, [x8, #0x48]
1008390f8:     	mov	x0, x8
1008390fc:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100839100:     	mov	x22, x0
100839104:     	cbz	x0, 0x100839208 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x2d4>
100839108:     	mov	x0, x20
10083910c:     	mov	x1, x22
100839110:     	bl	0x10256fa2c <_BUILTIN_LEN>
100839114:     	cbz	x0, 0x100839228 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x2f4>
100839118:     	mov	x23, x0
10083911c:     	mov	w1, #0x4                ; =4
100839120:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
100839124:     	mov	x24, x0
100839128:     	ldr	x8, [x23]
10083912c:     	subs	x8, x8, #0x1
100839130:     	str	x8, [x23]
100839134:     	b.eq	0x100839248 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x314>
100839138:     	tbz	w24, #0x0, 0x10083925c <_impl_backend$services$config_route_service$$$function__9__masked_key+0x328>
10083913c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100839140:     	ldr	x2, [x8, #0xfa0]
100839144:     	mov	x0, x20
100839148:     	mov	x1, x22
10083914c:     	bl	0x100839684 <_LOOKUP_SUBSCRIPT>
100839150:     	cbz	x0, 0x100839344 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x410>
100839154:     	mov	x24, x0
100839158:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083915c:     	ldr	x23, [x8, #0xfa8]
100839160:     	mov	x0, x20
100839164:     	mov	x1, x22
100839168:     	bl	0x10256fa2c <_BUILTIN_LEN>
10083916c:     	cbz	x0, 0x1008392a8 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x374>
100839170:     	mov	x25, x0
100839174:     	mov	w1, #0x4                ; =4
100839178:     	bl	0x10242aab4 <_BINARY_OPERATION_SUB_OBJECT_LONG_DIGIT>
10083917c:     	mov	x26, x0
100839180:     	ldr	x8, [x25]
100839184:     	subs	x8, x8, #0x1
100839188:     	str	x8, [x25]
10083918c:     	b.ne	0x1008391a0 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x26c>
100839190:     	ldr	x8, [x25, #0x8]
100839194:     	ldr	x8, [x8, #0x30]
100839198:     	mov	x0, x25
10083919c:     	blr	x8
1008391a0:     	mov	x0, x23
1008391a4:     	mov	x1, x26
1008391a8:     	bl	0x1024270cc <_BINARY_OPERATION_MULT_OBJECT_UNICODE_LONG>
1008391ac:     	mov	x25, x0
1008391b0:     	ldr	x8, [x26]
1008391b4:     	subs	x8, x8, #0x1
1008391b8:     	str	x8, [x26]
1008391bc:     	b.ne	0x1008391d0 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x29c>
1008391c0:     	ldr	x8, [x26, #0x8]
1008391c4:     	ldr	x8, [x8, #0x30]
1008391c8:     	mov	x0, x26
1008391cc:     	blr	x8
1008391d0:     	mov	x0, x24
1008391d4:     	mov	x1, x25
1008391d8:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
1008391dc:     	mov	x23, x0
1008391e0:     	ldr	x8, [x24]
1008391e4:     	subs	x8, x8, #0x1
1008391e8:     	str	x8, [x24]
1008391ec:     	b.eq	0x100839310 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x3dc>
1008391f0:     	ldr	x8, [x25]
1008391f4:     	subs	x8, x8, #0x1
1008391f8:     	str	x8, [x25]
1008391fc:     	b.eq	0x100839330 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x3fc>
100839200:     	cbnz	x23, 0x1008395fc <_impl_backend$services$config_route_service$$$function__9__masked_key+0x6c8>
100839204:     	b	0x100839344 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x410>
100839208:     	ldr	q0, [x20, #0x60]
10083920c:     	str	q0, [sp, #0x10]
100839210:     	ldr	x23, [x20, #0x70]
100839214:     	str	xzr, [x20, #0x70]
100839218:     	mov	w1, #0x49               ; =73
10083921c:     	stp	xzr, xzr, [x20, #0x60]
100839220:     	cbnz	x23, 0x1008393f4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x4c0>
100839224:     	b	0x1008392e4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x3b0>
100839228:     	ldr	q0, [x20, #0x60]
10083922c:     	str	q0, [sp, #0x10]
100839230:     	ldr	x23, [x20, #0x70]
100839234:     	str	xzr, [x20, #0x70]
100839238:     	mov	w1, #0x4a               ; =74
10083923c:     	stp	xzr, xzr, [x20, #0x60]
100839240:     	cbnz	x23, 0x1008393f4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x4c0>
100839244:     	b	0x1008392e4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x3b0>
100839248:     	ldr	x8, [x23, #0x8]
10083924c:     	ldr	x8, [x8, #0x30]
100839250:     	mov	x0, x23
100839254:     	blr	x8
100839258:     	tbnz	w24, #0x0, 0x10083913c <_impl_backend$services$config_route_service$$$function__9__masked_key+0x208>
10083925c:     	cmp	x22, x25
100839260:     	b.eq	0x100839384 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x450>
100839264:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100839268:     	ldr	x8, [x8, #0x380]
10083926c:     	cmp	x22, x8
100839270:     	b.eq	0x1008395e4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x6b0>
100839274:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100839278:     	ldr	x8, [x8, #0x388]
10083927c:     	cmp	x22, x8
100839280:     	b.eq	0x1008395e4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x6b0>
100839284:     	ldr	x8, [x22, #0x8]
100839288:     	ldr	x9, [x8, #0x60]
10083928c:     	cbz	x9, 0x1008392f4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x3c0>
100839290:     	ldr	x9, [x9, #0x48]
100839294:     	cbz	x9, 0x1008392f4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x3c0>
100839298:     	mov	x0, x22
10083929c:     	blr	x9
1008392a0:     	sxtw	x0, w0
1008392a4:     	b	0x10083937c <_impl_backend$services$config_route_service$$$function__9__masked_key+0x448>
1008392a8:     	ldr	q0, [x20, #0x60]
1008392ac:     	str	q0, [sp, #0x10]
1008392b0:     	ldr	x23, [x20, #0x70]
1008392b4:     	stp	xzr, xzr, [x20, #0x68]
1008392b8:     	str	xzr, [x20, #0x60]
1008392bc:     	ldr	x8, [x24]
1008392c0:     	subs	x8, x8, #0x1
1008392c4:     	str	x8, [x24]
1008392c8:     	b.ne	0x1008392dc <_impl_backend$services$config_route_service$$$function__9__masked_key+0x3a8>
1008392cc:     	ldr	x8, [x24, #0x8]
1008392d0:     	ldr	x8, [x8, #0x30]
1008392d4:     	mov	x0, x24
1008392d8:     	blr	x8
1008392dc:     	mov	w1, #0x4b               ; =75
1008392e0:     	cbnz	x23, 0x1008393f4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x4c0>
1008392e4:     	mov	x0, x21
1008392e8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1008392ec:     	mov	x24, x0
1008392f0:     	b	0x100839430 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x4fc>
1008392f4:     	ldr	x9, [x8, #0x70]
1008392f8:     	cbz	x9, 0x100839364 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x430>
1008392fc:     	ldr	x9, [x9]
100839300:     	cbz	x9, 0x100839364 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x430>
100839304:     	mov	x0, x22
100839308:     	blr	x9
10083930c:     	b	0x10083937c <_impl_backend$services$config_route_service$$$function__9__masked_key+0x448>
100839310:     	ldr	x8, [x24, #0x8]
100839314:     	ldr	x8, [x8, #0x30]
100839318:     	mov	x0, x24
10083931c:     	blr	x8
100839320:     	ldr	x8, [x25]
100839324:     	subs	x8, x8, #0x1
100839328:     	str	x8, [x25]
10083932c:     	b.ne	0x100839200 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x2cc>
100839330:     	ldr	x8, [x25, #0x8]
100839334:     	ldr	x8, [x8, #0x30]
100839338:     	mov	x0, x25
10083933c:     	blr	x8
100839340:     	cbnz	x23, 0x1008395fc <_impl_backend$services$config_route_service$$$function__9__masked_key+0x6c8>
100839344:     	ldr	q0, [x20, #0x60]
100839348:     	str	q0, [sp, #0x10]
10083934c:     	ldr	x23, [x20, #0x70]
100839350:     	str	xzr, [x20, #0x70]
100839354:     	mov	w1, #0x4b               ; =75
100839358:     	stp	xzr, xzr, [x20, #0x60]
10083935c:     	cbnz	x23, 0x1008393f4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x4c0>
100839360:     	b	0x1008392e4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x3b0>
100839364:     	ldr	x8, [x8, #0x68]
100839368:     	cbz	x8, 0x100839384 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x450>
10083936c:     	ldr	x8, [x8]
100839370:     	cbz	x8, 0x100839384 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x450>
100839374:     	mov	x0, x22
100839378:     	blr	x8
10083937c:     	cmp	x0, #0x0
100839380:     	b.le	0x1008393d4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x4a0>
100839384:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100839388:     	ldr	x23, [x8, #0xfa8]
10083938c:     	mov	x0, x20
100839390:     	mov	x1, x22
100839394:     	bl	0x10256fa2c <_BUILTIN_LEN>
100839398:     	cbz	x0, 0x1008393d8 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x4a4>
10083939c:     	mov	x24, x0
1008393a0:     	mov	x0, x23
1008393a4:     	mov	x1, x24
1008393a8:     	bl	0x1024270cc <_BINARY_OPERATION_MULT_OBJECT_UNICODE_LONG>
1008393ac:     	mov	x23, x0
1008393b0:     	ldr	x8, [x24]
1008393b4:     	subs	x8, x8, #0x1
1008393b8:     	str	x8, [x24]
1008393bc:     	b.ne	0x1008395fc <_impl_backend$services$config_route_service$$$function__9__masked_key+0x6c8>
1008393c0:     	ldr	x8, [x24, #0x8]
1008393c4:     	ldr	x8, [x8, #0x30]
1008393c8:     	mov	x0, x24
1008393cc:     	blr	x8
1008393d0:     	b	0x1008395fc <_impl_backend$services$config_route_service$$$function__9__masked_key+0x6c8>
1008393d4:     	cbz	x0, 0x1008395e4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x6b0>
1008393d8:     	ldr	q0, [x20, #0x60]
1008393dc:     	str	q0, [sp, #0x10]
1008393e0:     	ldr	x23, [x20, #0x70]
1008393e4:     	str	xzr, [x20, #0x70]
1008393e8:     	mov	w1, #0x4c               ; =76
1008393ec:     	stp	xzr, xzr, [x20, #0x60]
1008393f0:     	cbz	x23, 0x1008392e4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x3b0>
1008393f4:     	ldr	x8, [x23, #0x18]
1008393f8:     	cmp	x8, x21
1008393fc:     	b.eq	0x10083942c <_impl_backend$services$config_route_service$$$function__9__masked_key+0x4f8>
100839400:     	mov	x0, x21
100839404:     	bl	0x102443930 <_MAKE_TRACEBACK>
100839408:     	mov	x24, x0
10083940c:     	str	x23, [x0, #0x10]
100839410:     	ldr	x8, [x23]
100839414:     	cbnz	x8, 0x100839430 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x4fc>
100839418:     	ldr	x8, [x23, #0x8]
10083941c:     	ldr	x8, [x8, #0x30]
100839420:     	mov	x0, x23
100839424:     	blr	x8
100839428:     	b	0x100839430 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x4fc>
10083942c:     	mov	x24, x23
100839430:     	stp	x19, x22, [sp]
100839434:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100839438:     	add	x1, x1, #0x9e6
10083943c:     	mov	x0, x21
100839440:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100839444:     	ldr	x0, [x27, #0xe40]
100839448:     	cmp	x21, x0
10083944c:     	b.ne	0x100839470 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x53c>
100839450:     	ldr	x8, [x0]
100839454:     	subs	x8, x8, #0x1
100839458:     	str	x8, [x0]
10083945c:     	b.ne	0x10083946c <_impl_backend$services$config_route_service$$$function__9__masked_key+0x538>
100839460:     	ldr	x8, [x0, #0x8]
100839464:     	ldr	x8, [x8, #0x30]
100839468:     	blr	x8
10083946c:     	str	xzr, [x27, #0xe40]
100839470:     	ldr	x8, [x20, #0x38]
100839474:     	ldr	x9, [x8, #0x8]
100839478:     	ldp	x21, x9, [x9, #0x28]
10083947c:     	str	x9, [x8, #0x8]
100839480:     	mov	w8, #-0x1               ; =-1
100839484:     	str	w8, [x21, #0x40]
100839488:     	ldr	x0, [x21, #0x10]
10083948c:     	cbz	x0, 0x1008394a4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x570>
100839490:     	str	xzr, [x21, #0x10]
100839494:     	ldr	x8, [x0]
100839498:     	subs	x8, x8, #0x1
10083949c:     	str	x8, [x0]
1008394a0:     	b.eq	0x1008395a0 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x66c>
1008394a4:     	ldr	x8, [x21]
1008394a8:     	subs	x8, x8, #0x1
1008394ac:     	str	x8, [x21]
1008394b0:     	b.ne	0x1008394c4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x590>
1008394b4:     	ldr	x8, [x21, #0x8]
1008394b8:     	ldr	x8, [x8, #0x30]
1008394bc:     	mov	x0, x21
1008394c0:     	blr	x8
1008394c4:     	str	xzr, [x21, #0x88]
1008394c8:     	cbz	x22, 0x1008394dc <_impl_backend$services$config_route_service$$$function__9__masked_key+0x5a8>
1008394cc:     	ldr	x8, [x22]
1008394d0:     	subs	x8, x8, #0x1
1008394d4:     	str	x8, [x22]
1008394d8:     	b.eq	0x1008395c0 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x68c>
1008394dc:     	ldr	x8, [x19]
1008394e0:     	subs	x8, x8, #0x1
1008394e4:     	str	x8, [x19]
1008394e8:     	b.ne	0x1008394fc <_impl_backend$services$config_route_service$$$function__9__masked_key+0x5c8>
1008394ec:     	ldr	x8, [x19, #0x8]
1008394f0:     	ldr	x8, [x8, #0x30]
1008394f4:     	mov	x0, x19
1008394f8:     	blr	x8
1008394fc:     	ldp	x0, x21, [x20, #0x60]
100839500:     	ldr	x19, [x20, #0x70]
100839504:     	ldr	q0, [sp, #0x10]
100839508:     	str	q0, [x20, #0x60]
10083950c:     	str	x24, [x20, #0x70]
100839510:     	cbz	x0, 0x100839530 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x5fc>
100839514:     	ldr	x8, [x0]
100839518:     	subs	x8, x8, #0x1
10083951c:     	str	x8, [x0]
100839520:     	b.ne	0x100839530 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x5fc>
100839524:     	ldr	x8, [x0, #0x8]
100839528:     	ldr	x8, [x8, #0x30]
10083952c:     	blr	x8
100839530:     	cbz	x21, 0x100839554 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x620>
100839534:     	ldr	x8, [x21]
100839538:     	subs	x8, x8, #0x1
10083953c:     	str	x8, [x21]
100839540:     	b.ne	0x100839554 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x620>
100839544:     	ldr	x8, [x21, #0x8]
100839548:     	ldr	x8, [x8, #0x30]
10083954c:     	mov	x0, x21
100839550:     	blr	x8
100839554:     	mov	x23, #0x0               ; =0
100839558:     	cbz	x19, 0x10083957c <_impl_backend$services$config_route_service$$$function__9__masked_key+0x648>
10083955c:     	ldr	x8, [x19]
100839560:     	subs	x8, x8, #0x1
100839564:     	str	x8, [x19]
100839568:     	b.ne	0x10083957c <_impl_backend$services$config_route_service$$$function__9__masked_key+0x648>
10083956c:     	ldr	x8, [x19, #0x8]
100839570:     	ldr	x8, [x8, #0x30]
100839574:     	mov	x0, x19
100839578:     	blr	x8
10083957c:     	mov	x0, x23
100839580:     	ldp	x29, x30, [sp, #0x70]
100839584:     	ldp	x20, x19, [sp, #0x60]
100839588:     	ldp	x22, x21, [sp, #0x50]
10083958c:     	ldp	x24, x23, [sp, #0x40]
100839590:     	ldp	x26, x25, [sp, #0x30]
100839594:     	ldp	x28, x27, [sp, #0x20]
100839598:     	add	sp, sp, #0x80
10083959c:     	ret
1008395a0:     	ldr	x8, [x0, #0x8]
1008395a4:     	ldr	x8, [x8, #0x30]
1008395a8:     	blr	x8
1008395ac:     	ldr	x8, [x21]
1008395b0:     	subs	x8, x8, #0x1
1008395b4:     	str	x8, [x21]
1008395b8:     	b.ne	0x1008394c4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x590>
1008395bc:     	b	0x1008394b4 <_impl_backend$services$config_route_service$$$function__9__masked_key+0x580>
1008395c0:     	ldr	x8, [x22, #0x8]
1008395c4:     	ldr	x8, [x8, #0x30]
1008395c8:     	mov	x0, x22
1008395cc:     	blr	x8
1008395d0:     	ldr	x8, [x19]
1008395d4:     	subs	x8, x8, #0x1
1008395d8:     	str	x8, [x19]
1008395dc:     	b.ne	0x1008394fc <_impl_backend$services$config_route_service$$$function__9__masked_key+0x5c8>
1008395e0:     	b	0x1008394ec <_impl_backend$services$config_route_service$$$function__9__masked_key+0x5b8>
1008395e4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008395e8:     	add	x8, x8, #0xf78
1008395ec:     	ldr	x23, [x8, #0x48]
1008395f0:     	ldr	x8, [x23]
1008395f4:     	add	x8, x8, #0x1
1008395f8:     	str	x8, [x23]
1008395fc:     	ldr	x8, [x20, #0x38]
100839600:     	ldr	x9, [x8, #0x8]
100839604:     	ldp	x20, x9, [x9, #0x28]
100839608:     	str	x9, [x8, #0x8]
10083960c:     	mov	w8, #-0x1               ; =-1
100839610:     	str	w8, [x20, #0x40]
100839614:     	ldr	x0, [x20, #0x10]
100839618:     	cbz	x0, 0x10083963c <_impl_backend$services$config_route_service$$$function__9__masked_key+0x708>
10083961c:     	str	xzr, [x20, #0x10]
100839620:     	ldr	x8, [x0]
100839624:     	subs	x8, x8, #0x1
100839628:     	str	x8, [x0]
10083962c:     	b.ne	0x10083963c <_impl_backend$services$config_route_service$$$function__9__masked_key+0x708>
100839630:     	ldr	x8, [x0, #0x8]
100839634:     	ldr	x8, [x8, #0x30]
100839638:     	blr	x8
10083963c:     	ldr	x8, [x20]
100839640:     	subs	x8, x8, #0x1
100839644:     	str	x8, [x20]
100839648:     	b.ne	0x10083965c <_impl_backend$services$config_route_service$$$function__9__masked_key+0x728>
10083964c:     	ldr	x8, [x20, #0x8]
100839650:     	ldr	x8, [x8, #0x30]
100839654:     	mov	x0, x20
100839658:     	blr	x8
10083965c:     	str	xzr, [x20, #0x88]
100839660:     	ldr	x8, [x22]
100839664:     	subs	x8, x8, #0x1
100839668:     	str	x8, [x22]
10083966c:     	b.ne	0x10083955c <_impl_backend$services$config_route_service$$$function__9__masked_key+0x628>
100839670:     	ldr	x8, [x22, #0x8]
100839674:     	ldr	x8, [x8, #0x30]
100839678:     	mov	x0, x22
10083967c:     	blr	x8
100839680:     	b	0x10083955c <_impl_backend$services$config_route_service$$$function__9__masked_key+0x628>

00000001008398ec <_impl_backend$services$config_route_service$$$function__10__read_public_config>:
1008398ec:     	sub	sp, sp, #0x110
1008398f0:     	stp	x28, x27, [sp, #0xb0]
1008398f4:     	stp	x26, x25, [sp, #0xc0]
1008398f8:     	stp	x24, x23, [sp, #0xd0]
1008398fc:     	stp	x22, x21, [sp, #0xe0]
100839900:     	stp	x20, x19, [sp, #0xf0]
100839904:     	stp	x29, x30, [sp, #0x100]
100839908:     	add	x29, sp, #0x100
10083990c:     	mov	x20, x0
100839910:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100839914:     	ldr	x8, [x8, #0x10]
100839918:     	ldr	x8, [x8]
10083991c:     	stur	x8, [x29, #-0x60]
100839920:     	ldr	x19, [x2]
100839924:     	stp	xzr, xzr, [sp, #0x60]
100839928:     	str	xzr, [sp, #0x70]
10083992c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100839930:     	ldr	x22, [x8, #0xe48]
100839934:     	cbz	x22, 0x100839974 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x88>
100839938:     	ldr	x8, [x22]
10083993c:     	cmp	x8, #0x2
100839940:     	b.lt	0x100839950 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x64>
100839944:     	sub	x8, x8, #0x1
100839948:     	str	x8, [x22]
10083994c:     	b	0x100839974 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x88>
100839950:     	ldr	x9, [x22, #0x10]
100839954:     	cbz	x9, 0x10083999c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xb0>
100839958:     	subs	x8, x8, #0x1
10083995c:     	str	x8, [x22]
100839960:     	b.ne	0x100839974 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x88>
100839964:     	ldr	x8, [x22, #0x8]
100839968:     	ldr	x8, [x8, #0x30]
10083996c:     	mov	x0, x22
100839970:     	blr	x8
100839974:     	adrp	x21, 0x102605000 <__MergedGlobals.78+0xd8>
100839978:     	add	x21, x21, #0xdd0
10083997c:     	ldr	x1, [x21]
100839980:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100839984:     	ldr	x2, [x8, #0xb10]
100839988:     	mov	x0, x20
10083998c:     	mov	w3, #0x40               ; =64
100839990:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100839994:     	mov	x22, x0
100839998:     	str	x0, [x21, #0x78]
10083999c:     	ldr	x9, [x20, #0x38]
1008399a0:     	add	x10, x22, #0x58
1008399a4:     	ldr	x8, [x9, #0x8]
1008399a8:     	str	x8, [x22, #0x88]
1008399ac:     	str	x10, [x9, #0x8]
1008399b0:     	cbz	x8, 0x1008399fc <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x110>
1008399b4:     	ldrb	w9, [x8, #0x45]
1008399b8:     	cmp	w9, #0x1
1008399bc:     	b.eq	0x1008399dc <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xf0>
1008399c0:     	ldr	x9, [x8, #0x38]
1008399c4:     	ldr	x10, [x8, #0x20]
1008399c8:     	ldrsw	x11, [x10, #0xa8]
1008399cc:     	add	x10, x10, x11, lsl #1
1008399d0:     	add	x10, x10, #0xb8
1008399d4:     	cmp	x9, x10
1008399d8:     	b.lo	0x1008399fc <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x110>
1008399dc:     	ldr	x9, [x22, #0x80]
1008399e0:     	cbz	x9, 0x1008399fc <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x110>
1008399e4:     	ldr	x8, [x8, #0x28]
1008399e8:     	str	x8, [x9, #0x10]
1008399ec:     	cbz	x8, 0x1008399fc <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x110>
1008399f0:     	ldr	x9, [x8]
1008399f4:     	add	x9, x9, #0x1
1008399f8:     	str	x9, [x8]
1008399fc:     	str	wzr, [x22, #0x40]
100839a00:     	ldr	x8, [x22]
100839a04:     	add	x8, x8, #0x1
100839a08:     	str	x8, [x22]
100839a0c:     	mov	w8, #0x4f               ; =79
100839a10:     	str	w8, [x22, #0x28]
100839a14:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100839a18:     	ldr	x2, [x8, #0xf48]
100839a1c:     	mov	x0, x20
100839a20:     	mov	x1, x19
100839a24:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100839a28:     	str	x0, [sp, #0x58]
100839a2c:     	cbz	x0, 0x100839a88 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x19c>
100839a30:     	mov	x21, x0
100839a34:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100839a38:     	mov	x1, x0
100839a3c:     	adrp	x28, 0x102605000 <__MergedGlobals.78+0xd8>
100839a40:     	ldr	x2, [x28, #0xf28]
100839a44:     	mov	x0, x20
100839a48:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100839a4c:     	cbz	x0, 0x100839bf4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x308>
100839a50:     	mov	x24, x0
100839a54:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100839a58:     	add	x26, x26, #0xf78
100839a5c:     	ldr	x2, [x26, #0x160]
100839a60:     	mov	x0, x20
100839a64:     	mov	x1, x24
100839a68:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100839a6c:     	mov	x23, x0
100839a70:     	ldr	x8, [x24]
100839a74:     	subs	x8, x8, #0x1
100839a78:     	str	x8, [x24]
100839a7c:     	b.eq	0x100839ac0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1d4>
100839a80:     	cbnz	x23, 0x100839ad4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1e8>
100839a84:     	b	0x100839c20 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x334>
100839a88:     	mov	x28, #0x0               ; =0
100839a8c:     	mov	x26, #0x0               ; =0
100839a90:     	mov	x25, #0x0               ; =0
100839a94:     	mov	x27, #0x0               ; =0
100839a98:     	mov	x23, #0x0               ; =0
100839a9c:     	str	xzr, [sp, #0x50]
100839aa0:     	ldr	q0, [x20, #0x60]
100839aa4:     	str	q0, [sp, #0x60]
100839aa8:     	ldr	x8, [x20, #0x70]
100839aac:     	str	x8, [sp, #0x70]
100839ab0:     	stp	xzr, xzr, [x20, #0x68]
100839ab4:     	str	xzr, [x20, #0x60]
100839ab8:     	mov	w1, #0x4f               ; =79
100839abc:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
100839ac0:     	ldr	x8, [x24, #0x8]
100839ac4:     	ldr	x8, [x8, #0x30]
100839ac8:     	mov	x0, x24
100839acc:     	blr	x8
100839ad0:     	cbz	x23, 0x100839c20 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x334>
100839ad4:     	mov	w8, #0x51               ; =81
100839ad8:     	str	w8, [x22, #0x28]
100839adc:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100839ae0:     	ldr	x2, [x8, #0xfb0]
100839ae4:     	mov	x0, x20
100839ae8:     	mov	x1, x23
100839aec:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100839af0:     	mov	x24, x0
100839af4:     	ldr	x8, [x23]
100839af8:     	subs	x8, x8, #0x1
100839afc:     	str	x8, [x23]
100839b00:     	b.eq	0x100839b0c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x220>
100839b04:     	cbnz	x24, 0x100839b20 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x234>
100839b08:     	b	0x100839bf4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x308>
100839b0c:     	ldr	x8, [x23, #0x8]
100839b10:     	ldr	x8, [x8, #0x30]
100839b14:     	mov	x0, x23
100839b18:     	blr	x8
100839b1c:     	cbz	x24, 0x100839bf4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x308>
100839b20:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100839b24:     	ldr	x2, [x8, #0xf38]
100839b28:     	mov	x0, x20
100839b2c:     	mov	x1, x24
100839b30:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100839b34:     	mov	x23, x0
100839b38:     	ldr	x8, [x24]
100839b3c:     	subs	x8, x8, #0x1
100839b40:     	str	x8, [x24]
100839b44:     	b.eq	0x100839c0c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x320>
100839b48:     	cbz	x23, 0x100839c20 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x334>
100839b4c:     	mov	w8, #0x51               ; =81
100839b50:     	str	w8, [x22, #0x28]
100839b54:     	mov	x0, x20
100839b58:     	mov	x1, x23
100839b5c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100839b60:     	mov	x24, x0
100839b64:     	ldr	x8, [x23]
100839b68:     	subs	x8, x8, #0x1
100839b6c:     	str	x8, [x23]
100839b70:     	b.ne	0x100839b84 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x298>
100839b74:     	ldr	x8, [x23, #0x8]
100839b78:     	ldr	x8, [x8, #0x30]
100839b7c:     	mov	x0, x23
100839b80:     	blr	x8
100839b84:     	cbz	x24, 0x100839bf4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x308>
100839b88:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100839b8c:     	ldr	x25, [x25, #0x3a0]
100839b90:     	cmp	x24, x25
100839b94:     	str	x24, [sp, #0x50]
100839b98:     	b.eq	0x10083a1b4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x8c8>
100839b9c:     	mov	x25, #0x0               ; =0
100839ba0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100839ba4:     	ldr	x8, [x8, #0x380]
100839ba8:     	cmp	x24, x8
100839bac:     	b.eq	0x100839fe8 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x6fc>
100839bb0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100839bb4:     	ldr	x8, [x8, #0x388]
100839bb8:     	mov	x27, x25
100839bbc:     	mov	x23, x25
100839bc0:     	cmp	x24, x8
100839bc4:     	b.eq	0x100839ff0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x704>
100839bc8:     	ldr	x8, [x24, #0x8]
100839bcc:     	ldr	x9, [x8, #0x60]
100839bd0:     	cbz	x9, 0x100839fc4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x6d8>
100839bd4:     	ldr	x9, [x9, #0x48]
100839bd8:     	cbz	x9, 0x100839fc4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x6d8>
100839bdc:     	mov	x0, x24
100839be0:     	blr	x9
100839be4:     	sxtw	x0, w0
100839be8:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100839bec:     	ldr	x25, [x25, #0x3a0]
100839bf0:     	b	0x10083a1ac <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x8c0>
100839bf4:     	mov	x28, #0x0               ; =0
100839bf8:     	mov	x26, #0x0               ; =0
100839bfc:     	mov	x25, #0x0               ; =0
100839c00:     	mov	x27, #0x0               ; =0
100839c04:     	mov	x23, #0x0               ; =0
100839c08:     	b	0x100839c30 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x344>
100839c0c:     	ldr	x8, [x24, #0x8]
100839c10:     	ldr	x8, [x8, #0x30]
100839c14:     	mov	x0, x24
100839c18:     	blr	x8
100839c1c:     	cbnz	x23, 0x100839b4c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x260>
100839c20:     	mov	x28, #0x0               ; =0
100839c24:     	mov	x26, #0x0               ; =0
100839c28:     	mov	x25, #0x0               ; =0
100839c2c:     	mov	x27, #0x0               ; =0
100839c30:     	str	xzr, [sp, #0x50]
100839c34:     	ldr	q0, [x20, #0x60]
100839c38:     	str	q0, [sp, #0x60]
100839c3c:     	ldr	x8, [x20, #0x70]
100839c40:     	str	x8, [sp, #0x70]
100839c44:     	stp	xzr, xzr, [x20, #0x68]
100839c48:     	str	xzr, [x20, #0x60]
100839c4c:     	mov	w1, #0x51               ; =81
100839c50:     	ldr	x24, [sp, #0x70]
100839c54:     	cbz	x24, 0x100839c98 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x3ac>
100839c58:     	ldr	x8, [x24, #0x18]
100839c5c:     	cmp	x8, x22
100839c60:     	b.eq	0x100839ce4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x3f8>
100839c64:     	mov	x21, x26
100839c68:     	mov	x26, x25
100839c6c:     	mov	x25, x23
100839c70:     	mov	x0, x22
100839c74:     	bl	0x102443930 <_MAKE_TRACEBACK>
100839c78:     	mov	x23, x0
100839c7c:     	str	x24, [x0, #0x10]
100839c80:     	ldr	x8, [x24]
100839c84:     	add	x8, x8, #0x1
100839c88:     	str	x8, [x24]
100839c8c:     	ldr	x0, [sp, #0x70]
100839c90:     	cbnz	x0, 0x100839cb8 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x3cc>
100839c94:     	b	0x100839cd4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x3e8>
100839c98:     	mov	x21, x26
100839c9c:     	mov	x26, x25
100839ca0:     	mov	x25, x23
100839ca4:     	mov	x0, x22
100839ca8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100839cac:     	mov	x23, x0
100839cb0:     	ldr	x0, [sp, #0x70]
100839cb4:     	cbz	x0, 0x100839cd4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x3e8>
100839cb8:     	ldr	x8, [x0]
100839cbc:     	subs	x8, x8, #0x1
100839cc0:     	str	x8, [x0]
100839cc4:     	b.ne	0x100839cd4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x3e8>
100839cc8:     	ldr	x8, [x0, #0x8]
100839ccc:     	ldr	x8, [x8, #0x30]
100839cd0:     	blr	x8
100839cd4:     	str	x23, [sp, #0x70]
100839cd8:     	mov	x23, x25
100839cdc:     	mov	x25, x26
100839ce0:     	mov	x26, x21
100839ce4:     	stp	x26, x28, [sp, #0x30]
100839ce8:     	mov	x21, x26
100839cec:     	mov	x26, x25
100839cf0:     	stp	x27, x25, [sp, #0x20]
100839cf4:     	mov	x25, x23
100839cf8:     	ldp	x24, x8, [sp, #0x50]
100839cfc:     	stp	x24, x23, [sp, #0x10]
100839d00:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100839d04:     	add	x1, x1, #0xbd2
100839d08:     	stp	x19, x8, [sp]
100839d0c:     	mov	x0, x22
100839d10:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100839d14:     	adrp	x23, 0x102605000 <__MergedGlobals.78+0xd8>
100839d18:     	ldr	x0, [x23, #0xe48]
100839d1c:     	cmp	x22, x0
100839d20:     	b.ne	0x100839d44 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x458>
100839d24:     	ldr	x8, [x0]
100839d28:     	subs	x8, x8, #0x1
100839d2c:     	str	x8, [x0]
100839d30:     	b.ne	0x100839d40 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x454>
100839d34:     	ldr	x8, [x0, #0x8]
100839d38:     	ldr	x8, [x8, #0x30]
100839d3c:     	blr	x8
100839d40:     	str	xzr, [x23, #0xe48]
100839d44:     	ldr	x8, [x20, #0x38]
100839d48:     	ldr	x9, [x8, #0x8]
100839d4c:     	ldp	x22, x9, [x9, #0x28]
100839d50:     	str	x9, [x8, #0x8]
100839d54:     	mov	w8, #-0x1               ; =-1
100839d58:     	str	w8, [x22, #0x40]
100839d5c:     	ldr	x0, [x22, #0x10]
100839d60:     	cbz	x0, 0x100839d78 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x48c>
100839d64:     	str	xzr, [x22, #0x10]
100839d68:     	ldr	x8, [x0]
100839d6c:     	subs	x8, x8, #0x1
100839d70:     	str	x8, [x0]
100839d74:     	b.eq	0x100839fa4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x6b8>
100839d78:     	ldr	x8, [x22]
100839d7c:     	subs	x8, x8, #0x1
100839d80:     	str	x8, [x22]
100839d84:     	b.ne	0x100839d98 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x4ac>
100839d88:     	ldr	x8, [x22, #0x8]
100839d8c:     	ldr	x8, [x8, #0x30]
100839d90:     	mov	x0, x22
100839d94:     	blr	x8
100839d98:     	str	xzr, [x22, #0x88]
100839d9c:     	ldr	q0, [sp, #0x60]
100839da0:     	str	q0, [sp, #0x80]
100839da4:     	ldr	x8, [sp, #0x70]
100839da8:     	str	x8, [sp, #0x90]
100839dac:     	stp	xzr, xzr, [sp, #0x60]
100839db0:     	str	xzr, [sp, #0x70]
100839db4:     	ldr	x0, [sp, #0x58]
100839db8:     	cbz	x0, 0x100839dd8 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x4ec>
100839dbc:     	ldr	x8, [x0]
100839dc0:     	subs	x8, x8, #0x1
100839dc4:     	str	x8, [x0]
100839dc8:     	b.ne	0x100839dd8 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x4ec>
100839dcc:     	ldr	x8, [x0, #0x8]
100839dd0:     	ldr	x8, [x8, #0x30]
100839dd4:     	blr	x8
100839dd8:     	cbz	x24, 0x100839dfc <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x510>
100839ddc:     	ldr	x8, [x24]
100839de0:     	subs	x8, x8, #0x1
100839de4:     	str	x8, [x24]
100839de8:     	b.ne	0x100839dfc <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x510>
100839dec:     	ldr	x8, [x24, #0x8]
100839df0:     	ldr	x8, [x8, #0x30]
100839df4:     	mov	x0, x24
100839df8:     	blr	x8
100839dfc:     	cbz	x25, 0x100839e20 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x534>
100839e00:     	ldr	x8, [x25]
100839e04:     	subs	x8, x8, #0x1
100839e08:     	str	x8, [x25]
100839e0c:     	b.ne	0x100839e20 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x534>
100839e10:     	ldr	x8, [x25, #0x8]
100839e14:     	ldr	x8, [x8, #0x30]
100839e18:     	mov	x0, x25
100839e1c:     	blr	x8
100839e20:     	cbz	x27, 0x100839e44 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x558>
100839e24:     	ldr	x8, [x27]
100839e28:     	subs	x8, x8, #0x1
100839e2c:     	str	x8, [x27]
100839e30:     	b.ne	0x100839e44 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x558>
100839e34:     	ldr	x8, [x27, #0x8]
100839e38:     	ldr	x8, [x8, #0x30]
100839e3c:     	mov	x0, x27
100839e40:     	blr	x8
100839e44:     	cbz	x26, 0x100839e68 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x57c>
100839e48:     	ldr	x8, [x26]
100839e4c:     	subs	x8, x8, #0x1
100839e50:     	str	x8, [x26]
100839e54:     	b.ne	0x100839e68 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x57c>
100839e58:     	ldr	x8, [x26, #0x8]
100839e5c:     	ldr	x8, [x8, #0x30]
100839e60:     	mov	x0, x26
100839e64:     	blr	x8
100839e68:     	cbz	x21, 0x100839e8c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x5a0>
100839e6c:     	ldr	x8, [x21]
100839e70:     	subs	x8, x8, #0x1
100839e74:     	str	x8, [x21]
100839e78:     	b.ne	0x100839e8c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x5a0>
100839e7c:     	ldr	x8, [x21, #0x8]
100839e80:     	ldr	x8, [x8, #0x30]
100839e84:     	mov	x0, x21
100839e88:     	blr	x8
100839e8c:     	cbz	x28, 0x100839eb0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x5c4>
100839e90:     	ldr	x8, [x28]
100839e94:     	subs	x8, x8, #0x1
100839e98:     	str	x8, [x28]
100839e9c:     	b.ne	0x100839eb0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x5c4>
100839ea0:     	ldr	x8, [x28, #0x8]
100839ea4:     	ldr	x8, [x8, #0x30]
100839ea8:     	mov	x0, x28
100839eac:     	blr	x8
100839eb0:     	ldr	q0, [sp, #0x80]
100839eb4:     	str	q0, [sp, #0x60]
100839eb8:     	ldr	x8, [sp, #0x90]
100839ebc:     	str	x8, [sp, #0x70]
100839ec0:     	ldr	x8, [x19]
100839ec4:     	subs	x8, x8, #0x1
100839ec8:     	str	x8, [x19]
100839ecc:     	b.ne	0x100839ee0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x5f4>
100839ed0:     	ldr	x8, [x19, #0x8]
100839ed4:     	ldr	x8, [x8, #0x30]
100839ed8:     	mov	x0, x19
100839edc:     	blr	x8
100839ee0:     	ldr	x8, [sp, #0x70]
100839ee4:     	ldp	x0, x21, [x20, #0x60]
100839ee8:     	ldr	x19, [x20, #0x70]
100839eec:     	ldr	q0, [sp, #0x60]
100839ef0:     	str	q0, [x20, #0x60]
100839ef4:     	str	x8, [x20, #0x70]
100839ef8:     	cbz	x0, 0x100839f18 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x62c>
100839efc:     	ldr	x8, [x0]
100839f00:     	subs	x8, x8, #0x1
100839f04:     	str	x8, [x0]
100839f08:     	b.ne	0x100839f18 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x62c>
100839f0c:     	ldr	x8, [x0, #0x8]
100839f10:     	ldr	x8, [x8, #0x30]
100839f14:     	blr	x8
100839f18:     	cbz	x21, 0x100839f3c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x650>
100839f1c:     	ldr	x8, [x21]
100839f20:     	subs	x8, x8, #0x1
100839f24:     	str	x8, [x21]
100839f28:     	b.ne	0x100839f3c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x650>
100839f2c:     	ldr	x8, [x21, #0x8]
100839f30:     	ldr	x8, [x8, #0x30]
100839f34:     	mov	x0, x21
100839f38:     	blr	x8
100839f3c:     	mov	x0, #0x0                ; =0
100839f40:     	cbz	x19, 0x100839f6c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x680>
100839f44:     	ldr	x8, [x19]
100839f48:     	subs	x8, x8, #0x1
100839f4c:     	str	x8, [x19]
100839f50:     	b.ne	0x100839f6c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x680>
100839f54:     	ldr	x8, [x19, #0x8]
100839f58:     	ldr	x8, [x8, #0x30]
100839f5c:     	mov	x20, x0
100839f60:     	mov	x0, x19
100839f64:     	blr	x8
100839f68:     	mov	x0, x20
100839f6c:     	ldur	x8, [x29, #-0x60]
100839f70:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100839f74:     	ldr	x9, [x9, #0x10]
100839f78:     	ldr	x9, [x9]
100839f7c:     	cmp	x9, x8
100839f80:     	b.ne	0x10083b040 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1754>
100839f84:     	ldp	x29, x30, [sp, #0x100]
100839f88:     	ldp	x20, x19, [sp, #0xf0]
100839f8c:     	ldp	x22, x21, [sp, #0xe0]
100839f90:     	ldp	x24, x23, [sp, #0xd0]
100839f94:     	ldp	x26, x25, [sp, #0xc0]
100839f98:     	ldp	x28, x27, [sp, #0xb0]
100839f9c:     	add	sp, sp, #0x110
100839fa0:     	ret
100839fa4:     	ldr	x8, [x0, #0x8]
100839fa8:     	ldr	x8, [x8, #0x30]
100839fac:     	blr	x8
100839fb0:     	ldr	x8, [x22]
100839fb4:     	subs	x8, x8, #0x1
100839fb8:     	str	x8, [x22]
100839fbc:     	b.ne	0x100839d98 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x4ac>
100839fc0:     	b	0x100839d88 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x49c>
100839fc4:     	ldr	x9, [x8, #0x70]
100839fc8:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100839fcc:     	ldr	x25, [x25, #0x3a0]
100839fd0:     	cbz	x9, 0x10083a194 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x8a8>
100839fd4:     	ldr	x9, [x9]
100839fd8:     	cbz	x9, 0x10083a194 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x8a8>
100839fdc:     	mov	x0, x24
100839fe0:     	blr	x9
100839fe4:     	b	0x10083a1ac <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x8c0>
100839fe8:     	mov	x27, x25
100839fec:     	mov	x23, x25
100839ff0:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100839ff4:     	mov	x1, x0
100839ff8:     	ldr	x2, [x28, #0xf28]
100839ffc:     	mov	x0, x20
10083a000:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083a004:     	mov	x26, x0
10083a008:     	cbz	x0, 0x10083a170 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x884>
10083a00c:     	str	x23, [sp, #0x48]
10083a010:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10083a014:     	add	x8, x8, #0xf78
10083a018:     	ldr	x2, [x8, #0x160]
10083a01c:     	mov	x0, x20
10083a020:     	mov	x1, x26
10083a024:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083a028:     	mov	x23, x0
10083a02c:     	ldr	x8, [x26]
10083a030:     	subs	x8, x8, #0x1
10083a034:     	str	x8, [x26]
10083a038:     	b.ne	0x10083a04c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x760>
10083a03c:     	ldr	x8, [x26, #0x8]
10083a040:     	ldr	x8, [x8, #0x30]
10083a044:     	mov	x0, x26
10083a048:     	blr	x8
10083a04c:     	cbz	x23, 0x10083a260 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x974>
10083a050:     	mov	w8, #0x5f               ; =95
10083a054:     	str	w8, [x22, #0x28]
10083a058:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083a05c:     	ldr	x2, [x8, #0xfd0]
10083a060:     	mov	x0, x20
10083a064:     	mov	x1, x23
10083a068:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10083a06c:     	mov	x26, x0
10083a070:     	ldr	x8, [x23]
10083a074:     	subs	x8, x8, #0x1
10083a078:     	str	x8, [x23]
10083a07c:     	b.ne	0x10083a090 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x7a4>
10083a080:     	ldr	x8, [x23, #0x8]
10083a084:     	ldr	x8, [x8, #0x30]
10083a088:     	mov	x0, x23
10083a08c:     	blr	x8
10083a090:     	cbz	x26, 0x10083a2ac <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x9c0>
10083a094:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083a098:     	ldr	x2, [x8, #0xf38]
10083a09c:     	mov	x0, x20
10083a0a0:     	mov	x1, x26
10083a0a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083a0a8:     	mov	x23, x0
10083a0ac:     	ldr	x8, [x26]
10083a0b0:     	subs	x8, x8, #0x1
10083a0b4:     	str	x8, [x26]
10083a0b8:     	b.ne	0x10083a0cc <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x7e0>
10083a0bc:     	ldr	x8, [x26, #0x8]
10083a0c0:     	ldr	x8, [x8, #0x30]
10083a0c4:     	mov	x0, x26
10083a0c8:     	blr	x8
10083a0cc:     	cbz	x23, 0x10083a260 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x974>
10083a0d0:     	mov	w8, #0x5f               ; =95
10083a0d4:     	str	w8, [x22, #0x28]
10083a0d8:     	mov	x0, x20
10083a0dc:     	mov	x1, x23
10083a0e0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10083a0e4:     	mov	x26, x0
10083a0e8:     	ldr	x8, [x23]
10083a0ec:     	subs	x8, x8, #0x1
10083a0f0:     	str	x8, [x23]
10083a0f4:     	b.ne	0x10083a108 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x81c>
10083a0f8:     	ldr	x8, [x23, #0x8]
10083a0fc:     	ldr	x8, [x8, #0x30]
10083a100:     	mov	x0, x23
10083a104:     	blr	x8
10083a108:     	ldr	x23, [sp, #0x48]
10083a10c:     	cbz	x26, 0x10083a170 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x884>
10083a110:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083a114:     	ldr	x8, [x8, #0x3a0]
10083a118:     	cmp	x26, x8
10083a11c:     	b.eq	0x10083a83c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xf50>
10083a120:     	mov	x21, #0x0               ; =0
10083a124:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083a128:     	ldr	x8, [x8, #0x380]
10083a12c:     	cmp	x26, x8
10083a130:     	b.eq	0x10083abb0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x12c4>
10083a134:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083a138:     	ldr	x8, [x8, #0x388]
10083a13c:     	cmp	x26, x8
10083a140:     	ldr	x23, [sp, #0x50]
10083a144:     	b.eq	0x10083abb4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x12c8>
10083a148:     	ldr	x8, [x26, #0x8]
10083a14c:     	ldr	x9, [x8, #0x60]
10083a150:     	cbz	x9, 0x10083a79c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xeb0>
10083a154:     	ldr	x9, [x9, #0x48]
10083a158:     	cbz	x9, 0x10083a79c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xeb0>
10083a15c:     	mov	x0, x26
10083a160:     	blr	x9
10083a164:     	sxtw	x0, w0
10083a168:     	ldr	x23, [sp, #0x48]
10083a16c:     	b	0x10083a834 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xf48>
10083a170:     	mov	x28, #0x0               ; =0
10083a174:     	ldr	q0, [x20, #0x60]
10083a178:     	str	q0, [sp, #0x60]
10083a17c:     	ldr	x8, [x20, #0x70]
10083a180:     	str	x8, [sp, #0x70]
10083a184:     	stp	xzr, xzr, [x20, #0x68]
10083a188:     	str	xzr, [x20, #0x60]
10083a18c:     	mov	w1, #0x5f               ; =95
10083a190:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083a194:     	ldr	x8, [x8, #0x68]
10083a198:     	cbz	x8, 0x10083a1b4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x8c8>
10083a19c:     	ldr	x8, [x8]
10083a1a0:     	cbz	x8, 0x10083a1b4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x8c8>
10083a1a4:     	mov	x0, x24
10083a1a8:     	blr	x8
10083a1ac:     	cmp	x0, #0x0
10083a1b0:     	b.le	0x10083a26c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x980>
10083a1b4:     	ldr	x2, [x26, #0x160]
10083a1b8:     	mov	x0, x20
10083a1bc:     	mov	x1, x21
10083a1c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083a1c4:     	mov	x23, x0
10083a1c8:     	cbz	x0, 0x10083a4e0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xbf4>
10083a1cc:     	mov	w8, #0x53               ; =83
10083a1d0:     	str	w8, [x22, #0x28]
10083a1d4:     	adrp	x27, 0x102605000 <__MergedGlobals.78+0xd8>
10083a1d8:     	ldr	x2, [x27, #0xf68]
10083a1dc:     	mov	x0, x20
10083a1e0:     	mov	x1, x23
10083a1e4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10083a1e8:     	mov	x24, x0
10083a1ec:     	ldr	x8, [x23]
10083a1f0:     	subs	x8, x8, #0x1
10083a1f4:     	str	x8, [x23]
10083a1f8:     	b.ne	0x10083a20c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x920>
10083a1fc:     	ldr	x8, [x23, #0x8]
10083a200:     	ldr	x8, [x8, #0x30]
10083a204:     	mov	x0, x23
10083a208:     	blr	x8
10083a20c:     	mov	x23, x24
10083a210:     	cbz	x24, 0x10083a4e0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xbf4>
10083a214:     	cmp	x23, x25
10083a218:     	b.eq	0x10083a2a4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x9b8>
10083a21c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083a220:     	ldr	x8, [x8, #0x380]
10083a224:     	cmp	x23, x8
10083a228:     	b.eq	0x10083a378 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xa8c>
10083a22c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083a230:     	ldr	x8, [x8, #0x388]
10083a234:     	cmp	x23, x8
10083a238:     	b.eq	0x10083a378 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xa8c>
10083a23c:     	ldr	x8, [x23, #0x8]
10083a240:     	ldr	x9, [x8, #0x60]
10083a244:     	cbz	x9, 0x10083a2d4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x9e8>
10083a248:     	ldr	x9, [x9, #0x48]
10083a24c:     	cbz	x9, 0x10083a2d4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x9e8>
10083a250:     	mov	x0, x23
10083a254:     	blr	x9
10083a258:     	sxtw	x0, w0
10083a25c:     	b	0x10083a318 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xa2c>
10083a260:     	mov	x28, #0x0               ; =0
10083a264:     	mov	x26, #0x0               ; =0
10083a268:     	b	0x10083a2b0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x9c4>
10083a26c:     	cbz	x0, 0x10083a2f0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xa04>
10083a270:     	mov	x28, #0x0               ; =0
10083a274:     	mov	x26, #0x0               ; =0
10083a278:     	mov	x25, #0x0               ; =0
10083a27c:     	mov	x27, #0x0               ; =0
10083a280:     	mov	x23, #0x0               ; =0
10083a284:     	ldr	q0, [x20, #0x60]
10083a288:     	str	q0, [sp, #0x60]
10083a28c:     	ldr	x8, [x20, #0x70]
10083a290:     	str	x8, [sp, #0x70]
10083a294:     	stp	xzr, xzr, [x20, #0x68]
10083a298:     	str	xzr, [x20, #0x60]
10083a29c:     	mov	w1, #0x52               ; =82
10083a2a0:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083a2a4:     	mov	x23, x25
10083a2a8:     	b	0x10083a3f8 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xb0c>
10083a2ac:     	mov	x28, #0x0               ; =0
10083a2b0:     	ldr	q0, [x20, #0x60]
10083a2b4:     	str	q0, [sp, #0x60]
10083a2b8:     	ldr	x8, [x20, #0x70]
10083a2bc:     	str	x8, [sp, #0x70]
10083a2c0:     	stp	xzr, xzr, [x20, #0x68]
10083a2c4:     	str	xzr, [x20, #0x60]
10083a2c8:     	mov	w1, #0x5f               ; =95
10083a2cc:     	ldr	x23, [sp, #0x48]
10083a2d0:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083a2d4:     	ldr	x9, [x8, #0x70]
10083a2d8:     	cbz	x9, 0x10083a300 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xa14>
10083a2dc:     	ldr	x9, [x9]
10083a2e0:     	cbz	x9, 0x10083a300 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xa14>
10083a2e4:     	mov	x0, x23
10083a2e8:     	blr	x9
10083a2ec:     	b	0x10083a318 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xa2c>
10083a2f0:     	mov	x25, #0x0               ; =0
10083a2f4:     	mov	x27, #0x0               ; =0
10083a2f8:     	mov	x23, #0x0               ; =0
10083a2fc:     	b	0x100839ff0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x704>
10083a300:     	ldr	x8, [x8, #0x68]
10083a304:     	cbz	x8, 0x10083a3f8 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xb0c>
10083a308:     	ldr	x8, [x8]
10083a30c:     	cbz	x8, 0x10083a3f8 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xb0c>
10083a310:     	mov	x0, x23
10083a314:     	blr	x8
10083a318:     	cmp	x0, #0x0
10083a31c:     	b.gt	0x10083a3f8 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xb0c>
10083a320:     	cbz	x0, 0x10083a378 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xa8c>
10083a324:     	ldr	q0, [x20, #0x60]
10083a328:     	str	q0, [sp, #0x60]
10083a32c:     	ldr	x8, [x20, #0x70]
10083a330:     	str	x8, [sp, #0x70]
10083a334:     	stp	xzr, xzr, [x20, #0x68]
10083a338:     	str	xzr, [x20, #0x60]
10083a33c:     	ldr	x8, [x23]
10083a340:     	subs	x8, x8, #0x1
10083a344:     	str	x8, [x23]
10083a348:     	b.ne	0x10083a35c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xa70>
10083a34c:     	ldr	x8, [x23, #0x8]
10083a350:     	ldr	x8, [x8, #0x30]
10083a354:     	mov	x0, x23
10083a358:     	blr	x8
10083a35c:     	mov	x28, #0x0               ; =0
10083a360:     	mov	x26, #0x0               ; =0
10083a364:     	mov	x25, #0x0               ; =0
10083a368:     	mov	x27, #0x0               ; =0
10083a36c:     	mov	x23, #0x0               ; =0
10083a370:     	mov	w1, #0x53               ; =83
10083a374:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083a378:     	ldr	x8, [x23]
10083a37c:     	subs	x8, x8, #0x1
10083a380:     	str	x8, [x23]
10083a384:     	b.ne	0x10083a398 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xaac>
10083a388:     	ldr	x8, [x23, #0x8]
10083a38c:     	ldr	x8, [x8, #0x30]
10083a390:     	mov	x0, x23
10083a394:     	blr	x8
10083a398:     	ldr	x2, [x26, #0x160]
10083a39c:     	mov	x0, x20
10083a3a0:     	mov	x1, x21
10083a3a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083a3a8:     	mov	x23, x0
10083a3ac:     	cbz	x0, 0x10083a4e0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xbf4>
10083a3b0:     	mov	w8, #0x53               ; =83
10083a3b4:     	str	w8, [x22, #0x28]
10083a3b8:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083a3bc:     	ldr	x2, [x8, #0xfb8]
10083a3c0:     	mov	x0, x20
10083a3c4:     	mov	x1, x23
10083a3c8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10083a3cc:     	mov	x24, x0
10083a3d0:     	ldr	x8, [x23]
10083a3d4:     	subs	x8, x8, #0x1
10083a3d8:     	str	x8, [x23]
10083a3dc:     	b.ne	0x10083a3f0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xb04>
10083a3e0:     	ldr	x8, [x23, #0x8]
10083a3e4:     	ldr	x8, [x8, #0x30]
10083a3e8:     	mov	x0, x23
10083a3ec:     	blr	x8
10083a3f0:     	mov	x23, x24
10083a3f4:     	cbz	x24, 0x10083a4e0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xbf4>
10083a3f8:     	ldr	x2, [x26, #0x160]
10083a3fc:     	mov	x0, x20
10083a400:     	mov	x1, x21
10083a404:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083a408:     	mov	x25, x0
10083a40c:     	cbz	x0, 0x10083a510 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xc24>
10083a410:     	mov	x21, x27
10083a414:     	str	x23, [sp, #0x48]
10083a418:     	adrp	x26, 0x102605000 <__MergedGlobals.78+0xd8>
10083a41c:     	ldr	x24, [x26, #0xfc0]
10083a420:     	mov	x0, x20
10083a424:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10083a428:     	mov	x23, x0
10083a42c:     	mov	w8, #0x54               ; =84
10083a430:     	str	w8, [x22, #0x28]
10083a434:     	stp	x24, x0, [sp, #0x80]
10083a438:     	add	x2, sp, #0x80
10083a43c:     	mov	x0, x20
10083a440:     	mov	x1, x25
10083a444:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10083a448:     	mov	x27, x0
10083a44c:     	ldr	x8, [x25]
10083a450:     	subs	x8, x8, #0x1
10083a454:     	str	x8, [x25]
10083a458:     	b.eq	0x10083a53c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xc50>
10083a45c:     	ldr	x8, [x23]
10083a460:     	subs	x8, x8, #0x1
10083a464:     	str	x8, [x23]
10083a468:     	b.eq	0x10083a55c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xc70>
10083a46c:     	cbz	x27, 0x10083a570 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xc84>
10083a470:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083a474:     	ldr	x1, [x1, #0x98]
10083a478:     	mov	x0, x27
10083a47c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10083a480:     	cmn	w0, #0x1
10083a484:     	ldr	x23, [sp, #0x48]
10083a488:     	b.eq	0x10083a4b4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xbc8>
10083a48c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083a490:     	ldr	x9, [x9, #0x380]
10083a494:     	cmp	w0, #0x0
10083a498:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083a49c:     	ldr	x8, [x8, #0x3a0]
10083a4a0:     	csel	x0, x9, x8, eq
10083a4a4:     	bl	0x100834cc8 <_CHECK_IF_TRUE>
10083a4a8:     	cbz	w0, 0x10083a5a0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xcb4>
10083a4ac:     	cmn	w0, #0x1
10083a4b0:     	b.ne	0x10083a64c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xd60>
10083a4b4:     	mov	x28, #0x0               ; =0
10083a4b8:     	mov	x26, #0x0               ; =0
10083a4bc:     	mov	x25, #0x0               ; =0
10083a4c0:     	ldr	q0, [x20, #0x60]
10083a4c4:     	str	q0, [sp, #0x60]
10083a4c8:     	ldr	x8, [x20, #0x70]
10083a4cc:     	str	x8, [sp, #0x70]
10083a4d0:     	stp	xzr, xzr, [x20, #0x68]
10083a4d4:     	str	xzr, [x20, #0x60]
10083a4d8:     	mov	w1, #0x55               ; =85
10083a4dc:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083a4e0:     	mov	x28, #0x0               ; =0
10083a4e4:     	mov	x26, #0x0               ; =0
10083a4e8:     	mov	x25, #0x0               ; =0
10083a4ec:     	mov	x27, #0x0               ; =0
10083a4f0:     	ldr	q0, [x20, #0x60]
10083a4f4:     	str	q0, [sp, #0x60]
10083a4f8:     	ldr	x8, [x20, #0x70]
10083a4fc:     	str	x8, [sp, #0x70]
10083a500:     	stp	xzr, xzr, [x20, #0x68]
10083a504:     	str	xzr, [x20, #0x60]
10083a508:     	mov	w1, #0x53               ; =83
10083a50c:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083a510:     	mov	x28, #0x0               ; =0
10083a514:     	mov	x26, #0x0               ; =0
10083a518:     	mov	x27, #0x0               ; =0
10083a51c:     	ldr	q0, [x20, #0x60]
10083a520:     	str	q0, [sp, #0x60]
10083a524:     	ldr	x8, [x20, #0x70]
10083a528:     	str	x8, [sp, #0x70]
10083a52c:     	stp	xzr, xzr, [x20, #0x68]
10083a530:     	str	xzr, [x20, #0x60]
10083a534:     	mov	w1, #0x54               ; =84
10083a538:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083a53c:     	ldr	x8, [x25, #0x8]
10083a540:     	ldr	x8, [x8, #0x30]
10083a544:     	mov	x0, x25
10083a548:     	blr	x8
10083a54c:     	ldr	x8, [x23]
10083a550:     	subs	x8, x8, #0x1
10083a554:     	str	x8, [x23]
10083a558:     	b.ne	0x10083a46c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xb80>
10083a55c:     	ldr	x8, [x23, #0x8]
10083a560:     	ldr	x8, [x8, #0x30]
10083a564:     	mov	x0, x23
10083a568:     	blr	x8
10083a56c:     	cbnz	x27, 0x10083a470 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xb84>
10083a570:     	mov	x28, #0x0               ; =0
10083a574:     	mov	x26, #0x0               ; =0
10083a578:     	mov	x25, #0x0               ; =0
10083a57c:     	ldr	q0, [x20, #0x60]
10083a580:     	str	q0, [sp, #0x60]
10083a584:     	ldr	x8, [x20, #0x70]
10083a588:     	str	x8, [sp, #0x70]
10083a58c:     	stp	xzr, xzr, [x20, #0x68]
10083a590:     	str	xzr, [x20, #0x60]
10083a594:     	mov	w1, #0x54               ; =84
10083a598:     	ldr	x23, [sp, #0x48]
10083a59c:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083a5a0:     	mov	x0, x20
10083a5a4:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10083a5a8:     	mov	x24, x0
10083a5ac:     	ldr	x8, [x27]
10083a5b0:     	subs	x8, x8, #0x1
10083a5b4:     	str	x8, [x27]
10083a5b8:     	b.ne	0x10083a5cc <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xce0>
10083a5bc:     	ldr	x8, [x27, #0x8]
10083a5c0:     	ldr	x8, [x8, #0x30]
10083a5c4:     	mov	x0, x27
10083a5c8:     	blr	x8
10083a5cc:     	ldr	x2, [x26, #0xfc0]
10083a5d0:     	mov	x0, x20
10083a5d4:     	ldr	x1, [sp, #0x58]
10083a5d8:     	mov	x3, x24
10083a5dc:     	bl	0x10083b044 <_SET_SUBSCRIPT>
10083a5e0:     	tbz	w0, #0x0, 0x10083a740 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xe54>
10083a5e4:     	cbnz	x24, 0x10083a650 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xd64>
10083a5e8:     	ldr	x2, [x26, #0xfc0]
10083a5ec:     	add	x1, sp, #0x60
10083a5f0:     	mov	x0, x20
10083a5f4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10083a5f8:     	ldr	x8, [sp, #0x60]
10083a5fc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083a600:     	ldr	x9, [x9, #0x388]
10083a604:     	cmp	x8, x9
10083a608:     	b.eq	0x10083a628 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xd3c>
10083a60c:     	cbz	x8, 0x10083a628 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xd3c>
10083a610:     	add	x8, sp, #0x60
10083a614:     	add	x1, sp, #0x60
10083a618:     	orr	x2, x8, #0x8
10083a61c:     	add	x3, x8, #0x10
10083a620:     	mov	x0, x20
10083a624:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10083a628:     	ldr	x1, [sp, #0x68]
10083a62c:     	ldr	x0, [x20, #0x140]
10083a630:     	bl	0x100837054 <_CHAIN_EXCEPTION>
10083a634:     	mov	x28, #0x0               ; =0
10083a638:     	mov	x26, #0x0               ; =0
10083a63c:     	mov	x25, #0x0               ; =0
10083a640:     	mov	x27, #0x0               ; =0
10083a644:     	mov	w1, #0x58               ; =88
10083a648:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083a64c:     	mov	x24, x27
10083a650:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10083a654:     	add	x8, x8, #0xf78
10083a658:     	ldr	x2, [x8, #0x160]
10083a65c:     	mov	x0, x20
10083a660:     	mov	x1, x24
10083a664:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083a668:     	mov	x26, x0
10083a66c:     	cbz	x0, 0x10083a770 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xe84>
10083a670:     	str	x24, [sp, #0x40]
10083a674:     	adrp	x27, 0x102605000 <__MergedGlobals.78+0xd8>
10083a678:     	ldr	x24, [x27, #0xfc8]
10083a67c:     	mov	x0, x20
10083a680:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10083a684:     	mov	x23, x0
10083a688:     	mov	w8, #0x58               ; =88
10083a68c:     	str	w8, [x22, #0x28]
10083a690:     	stp	x24, x0, [sp, #0x80]
10083a694:     	add	x2, sp, #0x80
10083a698:     	mov	x0, x20
10083a69c:     	mov	x1, x26
10083a6a0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10083a6a4:     	mov	x25, x0
10083a6a8:     	ldr	x8, [x26]
10083a6ac:     	subs	x8, x8, #0x1
10083a6b0:     	str	x8, [x26]
10083a6b4:     	b.eq	0x10083a7bc <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xed0>
10083a6b8:     	ldr	x8, [x23]
10083a6bc:     	subs	x8, x8, #0x1
10083a6c0:     	str	x8, [x23]
10083a6c4:     	b.eq	0x10083a7dc <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xef0>
10083a6c8:     	ldr	x24, [sp, #0x40]
10083a6cc:     	cbz	x25, 0x10083a7f4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xf08>
10083a6d0:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083a6d4:     	ldr	x1, [x1, #0x98]
10083a6d8:     	mov	x0, x25
10083a6dc:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10083a6e0:     	cmn	w0, #0x1
10083a6e4:     	ldr	x23, [sp, #0x48]
10083a6e8:     	b.eq	0x10083a714 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xe28>
10083a6ec:     	cmp	w0, #0x0
10083a6f0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083a6f4:     	ldr	x8, [x8, #0x3a0]
10083a6f8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083a6fc:     	ldr	x9, [x9, #0x380]
10083a700:     	csel	x0, x9, x8, eq
10083a704:     	bl	0x100834cc8 <_CHECK_IF_TRUE>
10083a708:     	cbz	w0, 0x10083ab0c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1220>
10083a70c:     	cmn	w0, #0x1
10083a710:     	b.ne	0x10083ab3c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1250>
10083a714:     	mov	x28, #0x0               ; =0
10083a718:     	mov	x26, #0x0               ; =0
10083a71c:     	ldr	q0, [x20, #0x60]
10083a720:     	str	q0, [sp, #0x60]
10083a724:     	ldr	x8, [x20, #0x70]
10083a728:     	str	x8, [sp, #0x70]
10083a72c:     	stp	xzr, xzr, [x20, #0x68]
10083a730:     	str	xzr, [x20, #0x60]
10083a734:     	mov	w1, #0x59               ; =89
10083a738:     	mov	x27, x24
10083a73c:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083a740:     	mov	x28, #0x0               ; =0
10083a744:     	mov	x26, #0x0               ; =0
10083a748:     	mov	x25, #0x0               ; =0
10083a74c:     	ldr	q0, [x20, #0x60]
10083a750:     	str	q0, [sp, #0x60]
10083a754:     	ldr	x8, [x20, #0x70]
10083a758:     	str	x8, [sp, #0x70]
10083a75c:     	stp	xzr, xzr, [x20, #0x68]
10083a760:     	str	xzr, [x20, #0x60]
10083a764:     	mov	w1, #0x57               ; =87
10083a768:     	mov	x27, x24
10083a76c:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083a770:     	mov	x28, #0x0               ; =0
10083a774:     	mov	x25, #0x0               ; =0
10083a778:     	ldr	q0, [x20, #0x60]
10083a77c:     	str	q0, [sp, #0x60]
10083a780:     	ldr	x8, [x20, #0x70]
10083a784:     	str	x8, [sp, #0x70]
10083a788:     	stp	xzr, xzr, [x20, #0x68]
10083a78c:     	str	xzr, [x20, #0x60]
10083a790:     	mov	w1, #0x58               ; =88
10083a794:     	mov	x27, x24
10083a798:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083a79c:     	ldr	x9, [x8, #0x70]
10083a7a0:     	ldr	x23, [sp, #0x48]
10083a7a4:     	cbz	x9, 0x10083a81c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xf30>
10083a7a8:     	ldr	x9, [x9]
10083a7ac:     	cbz	x9, 0x10083a81c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xf30>
10083a7b0:     	mov	x0, x26
10083a7b4:     	blr	x9
10083a7b8:     	b	0x10083a834 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xf48>
10083a7bc:     	ldr	x8, [x26, #0x8]
10083a7c0:     	ldr	x8, [x8, #0x30]
10083a7c4:     	mov	x0, x26
10083a7c8:     	blr	x8
10083a7cc:     	ldr	x8, [x23]
10083a7d0:     	subs	x8, x8, #0x1
10083a7d4:     	str	x8, [x23]
10083a7d8:     	b.ne	0x10083a6c8 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xddc>
10083a7dc:     	ldr	x8, [x23, #0x8]
10083a7e0:     	ldr	x8, [x8, #0x30]
10083a7e4:     	mov	x0, x23
10083a7e8:     	blr	x8
10083a7ec:     	ldr	x24, [sp, #0x40]
10083a7f0:     	cbnz	x25, 0x10083a6d0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xde4>
10083a7f4:     	mov	x28, #0x0               ; =0
10083a7f8:     	mov	x26, #0x0               ; =0
10083a7fc:     	ldr	q0, [x20, #0x60]
10083a800:     	str	q0, [sp, #0x60]
10083a804:     	ldr	x8, [x20, #0x70]
10083a808:     	str	x8, [sp, #0x70]
10083a80c:     	stp	xzr, xzr, [x20, #0x68]
10083a810:     	str	xzr, [x20, #0x60]
10083a814:     	mov	w1, #0x58               ; =88
10083a818:     	b	0x10083aba0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x12b4>
10083a81c:     	ldr	x8, [x8, #0x68]
10083a820:     	cbz	x8, 0x10083a83c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xf50>
10083a824:     	ldr	x8, [x8]
10083a828:     	cbz	x8, 0x10083a83c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xf50>
10083a82c:     	mov	x0, x26
10083a830:     	blr	x8
10083a834:     	cmp	x0, #0x0
10083a838:     	b.le	0x10083a9c4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x10d8>
10083a83c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10083a840:     	add	x8, x8, #0xf78
10083a844:     	ldr	x2, [x8, #0x160]
10083a848:     	mov	x0, x20
10083a84c:     	ldr	x1, [sp, #0x58]
10083a850:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083a854:     	mov	x28, x0
10083a858:     	cbz	x0, 0x10083a948 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x105c>
10083a85c:     	adrp	x21, 0x102605000 <__MergedGlobals.78+0xd8>
10083a860:     	ldr	x24, [x21, #0xfc0]
10083a864:     	mov	x0, x20
10083a868:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10083a86c:     	mov	x23, x0
10083a870:     	mov	w8, #0x61               ; =97
10083a874:     	str	w8, [x22, #0x28]
10083a878:     	stp	x24, x0, [sp, #0x80]
10083a87c:     	add	x2, sp, #0x80
10083a880:     	mov	x0, x20
10083a884:     	mov	x1, x28
10083a888:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10083a88c:     	mov	x24, x0
10083a890:     	ldr	x8, [x28]
10083a894:     	subs	x8, x8, #0x1
10083a898:     	str	x8, [x28]
10083a89c:     	b.eq	0x10083a968 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x107c>
10083a8a0:     	ldr	x8, [x23]
10083a8a4:     	subs	x8, x8, #0x1
10083a8a8:     	str	x8, [x23]
10083a8ac:     	b.eq	0x10083a988 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x109c>
10083a8b0:     	cbz	x24, 0x10083a99c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x10b0>
10083a8b4:     	ldr	x23, [sp, #0x48]
10083a8b8:     	cbz	x27, 0x10083a8dc <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xff0>
10083a8bc:     	ldr	x8, [x27]
10083a8c0:     	subs	x8, x8, #0x1
10083a8c4:     	str	x8, [x27]
10083a8c8:     	b.ne	0x10083a8dc <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xff0>
10083a8cc:     	ldr	x8, [x27, #0x8]
10083a8d0:     	ldr	x8, [x8, #0x30]
10083a8d4:     	mov	x0, x27
10083a8d8:     	blr	x8
10083a8dc:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083a8e0:     	ldr	x1, [x1, #0x98]
10083a8e4:     	mov	x0, x24
10083a8e8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10083a8ec:     	cmn	w0, #0x1
10083a8f0:     	b.eq	0x10083a920 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1034>
10083a8f4:     	mov	x28, x21
10083a8f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083a8fc:     	ldr	x8, [x8, #0x380]
10083a900:     	cmp	w0, #0x0
10083a904:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083a908:     	ldr	x21, [x21, #0x3a0]
10083a90c:     	csel	x0, x8, x21, eq
10083a910:     	bl	0x100834cc8 <_CHECK_IF_TRUE>
10083a914:     	cbz	w0, 0x10083a9ec <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1100>
10083a918:     	cmn	w0, #0x1
10083a91c:     	b.ne	0x10083aa8c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x11a0>
10083a920:     	mov	x28, #0x0               ; =0
10083a924:     	ldr	q0, [x20, #0x60]
10083a928:     	str	q0, [sp, #0x60]
10083a92c:     	ldr	x8, [x20, #0x70]
10083a930:     	str	x8, [sp, #0x70]
10083a934:     	stp	xzr, xzr, [x20, #0x68]
10083a938:     	str	xzr, [x20, #0x60]
10083a93c:     	mov	w1, #0x62               ; =98
10083a940:     	mov	x27, x24
10083a944:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083a948:     	ldr	q0, [x20, #0x60]
10083a94c:     	str	q0, [sp, #0x60]
10083a950:     	ldr	x8, [x20, #0x70]
10083a954:     	str	x8, [sp, #0x70]
10083a958:     	stp	xzr, xzr, [x20, #0x68]
10083a95c:     	str	xzr, [x20, #0x60]
10083a960:     	mov	w1, #0x61               ; =97
10083a964:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083a968:     	ldr	x8, [x28, #0x8]
10083a96c:     	ldr	x8, [x8, #0x30]
10083a970:     	mov	x0, x28
10083a974:     	blr	x8
10083a978:     	ldr	x8, [x23]
10083a97c:     	subs	x8, x8, #0x1
10083a980:     	str	x8, [x23]
10083a984:     	b.ne	0x10083a8b0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xfc4>
10083a988:     	ldr	x8, [x23, #0x8]
10083a98c:     	ldr	x8, [x8, #0x30]
10083a990:     	mov	x0, x23
10083a994:     	blr	x8
10083a998:     	cbnz	x24, 0x10083a8b4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0xfc8>
10083a99c:     	mov	x28, #0x0               ; =0
10083a9a0:     	ldr	q0, [x20, #0x60]
10083a9a4:     	str	q0, [sp, #0x60]
10083a9a8:     	ldr	x8, [x20, #0x70]
10083a9ac:     	str	x8, [sp, #0x70]
10083a9b0:     	stp	xzr, xzr, [x20, #0x68]
10083a9b4:     	str	xzr, [x20, #0x60]
10083a9b8:     	mov	w1, #0x61               ; =97
10083a9bc:     	ldr	x23, [sp, #0x48]
10083a9c0:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083a9c4:     	cbz	x0, 0x10083abac <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x12c0>
10083a9c8:     	mov	x28, #0x0               ; =0
10083a9cc:     	ldr	q0, [x20, #0x60]
10083a9d0:     	str	q0, [sp, #0x60]
10083a9d4:     	ldr	x8, [x20, #0x70]
10083a9d8:     	str	x8, [sp, #0x70]
10083a9dc:     	stp	xzr, xzr, [x20, #0x68]
10083a9e0:     	str	xzr, [x20, #0x60]
10083a9e4:     	mov	w1, #0x60               ; =96
10083a9e8:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083a9ec:     	mov	x0, x20
10083a9f0:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10083a9f4:     	mov	x27, x0
10083a9f8:     	ldr	x8, [x24]
10083a9fc:     	subs	x8, x8, #0x1
10083aa00:     	str	x8, [x24]
10083aa04:     	b.ne	0x10083aa18 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x112c>
10083aa08:     	ldr	x8, [x24, #0x8]
10083aa0c:     	ldr	x8, [x8, #0x30]
10083aa10:     	mov	x0, x24
10083aa14:     	blr	x8
10083aa18:     	ldr	x2, [x28, #0xfc0]
10083aa1c:     	mov	x0, x20
10083aa20:     	ldr	x1, [sp, #0x58]
10083aa24:     	mov	x3, x27
10083aa28:     	bl	0x10083b044 <_SET_SUBSCRIPT>
10083aa2c:     	tbz	w0, #0x0, 0x10083acdc <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x13f0>
10083aa30:     	cbnz	x27, 0x10083aa90 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x11a4>
10083aa34:     	ldr	x2, [x28, #0xfc0]
10083aa38:     	add	x1, sp, #0x60
10083aa3c:     	mov	x0, x20
10083aa40:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10083aa44:     	ldr	x8, [sp, #0x60]
10083aa48:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083aa4c:     	ldr	x9, [x9, #0x388]
10083aa50:     	cmp	x8, x9
10083aa54:     	b.eq	0x10083aa74 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1188>
10083aa58:     	cbz	x8, 0x10083aa74 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1188>
10083aa5c:     	add	x8, sp, #0x60
10083aa60:     	add	x1, sp, #0x60
10083aa64:     	orr	x2, x8, #0x8
10083aa68:     	add	x3, x8, #0x10
10083aa6c:     	mov	x0, x20
10083aa70:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10083aa74:     	ldr	x1, [sp, #0x68]
10083aa78:     	ldr	x0, [x20, #0x140]
10083aa7c:     	bl	0x100837054 <_CHAIN_EXCEPTION>
10083aa80:     	mov	x28, #0x0               ; =0
10083aa84:     	mov	x27, #0x0               ; =0
10083aa88:     	b	0x10083ad20 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1434>
10083aa8c:     	mov	x27, x24
10083aa90:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10083aa94:     	add	x8, x8, #0xf78
10083aa98:     	ldr	x2, [x8, #0x160]
10083aa9c:     	mov	x0, x20
10083aaa0:     	mov	x1, x27
10083aaa4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083aaa8:     	cbz	x0, 0x10083ad04 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1418>
10083aaac:     	mov	x23, x0
10083aab0:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083aab4:     	ldr	x24, [x8, #0xfd8]
10083aab8:     	mov	x0, x20
10083aabc:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10083aac0:     	mov	w8, #0x65               ; =101
10083aac4:     	str	w8, [x22, #0x28]
10083aac8:     	stp	x24, x0, [sp, #0x80]
10083aacc:     	mov	x24, x0
10083aad0:     	add	x2, sp, #0x80
10083aad4:     	mov	x0, x20
10083aad8:     	mov	x1, x23
10083aadc:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10083aae0:     	mov	x28, x0
10083aae4:     	ldr	x8, [x23]
10083aae8:     	subs	x8, x8, #0x1
10083aaec:     	str	x8, [x23]
10083aaf0:     	b.eq	0x10083adf4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1508>
10083aaf4:     	ldr	x8, [x24]
10083aaf8:     	subs	x8, x8, #0x1
10083aafc:     	str	x8, [x24]
10083ab00:     	b.eq	0x10083ae14 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1528>
10083ab04:     	cbnz	x28, 0x10083ae28 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x153c>
10083ab08:     	b	0x10083ad08 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x141c>
10083ab0c:     	mov	x0, x20
10083ab10:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10083ab14:     	mov	x23, x0
10083ab18:     	ldr	x8, [x25]
10083ab1c:     	subs	x8, x8, #0x1
10083ab20:     	str	x8, [x25]
10083ab24:     	b.ne	0x10083ab40 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1254>
10083ab28:     	mov	x0, x25
10083ab2c:     	ldr	x8, [x25, #0x8]
10083ab30:     	ldr	x8, [x8, #0x30]
10083ab34:     	blr	x8
10083ab38:     	b	0x10083ab40 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1254>
10083ab3c:     	mov	x23, x25
10083ab40:     	ldr	x2, [x27, #0xfc8]
10083ab44:     	mov	x0, x20
10083ab48:     	mov	x1, x24
10083ab4c:     	mov	x3, x23
10083ab50:     	bl	0x10083b044 <_SET_SUBSCRIPT>
10083ab54:     	tbz	w0, #0x0, 0x10083ab78 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x128c>
10083ab58:     	ldr	x0, [sp, #0x48]
10083ab5c:     	bl	0x100834cc8 <_CHECK_IF_TRUE>
10083ab60:     	cbz	w0, 0x10083ad2c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1440>
10083ab64:     	cmn	w0, #0x1
10083ab68:     	b.eq	0x10083adc4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x14d8>
10083ab6c:     	mov	x25, x23
10083ab70:     	ldp	x27, x23, [sp, #0x40]
10083ab74:     	b	0x100839ff0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x704>
10083ab78:     	mov	x28, #0x0               ; =0
10083ab7c:     	mov	x26, #0x0               ; =0
10083ab80:     	ldr	q0, [x20, #0x60]
10083ab84:     	str	q0, [sp, #0x60]
10083ab88:     	ldr	x8, [x20, #0x70]
10083ab8c:     	str	x8, [sp, #0x70]
10083ab90:     	stp	xzr, xzr, [x20, #0x68]
10083ab94:     	str	xzr, [x20, #0x60]
10083ab98:     	mov	w1, #0x5b               ; =91
10083ab9c:     	mov	x25, x23
10083aba0:     	mov	x27, x24
10083aba4:     	ldr	x23, [sp, #0x48]
10083aba8:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083abac:     	mov	x21, #0x0               ; =0
10083abb0:     	ldr	x23, [sp, #0x50]
10083abb4:     	ldr	x0, [x20, #0x38]
10083abb8:     	bl	0x1008341a4 <_popFrameStack>
10083abbc:     	ldr	x8, [sp, #0x58]
10083abc0:     	ldr	x8, [x8]
10083abc4:     	cbz	x8, 0x10083abe4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x12f8>
10083abc8:     	ldr	x8, [x23]
10083abcc:     	subs	x8, x8, #0x1
10083abd0:     	str	x8, [x23]
10083abd4:     	b.eq	0x10083ac04 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1318>
10083abd8:     	ldr	x0, [sp, #0x48]
10083abdc:     	cbnz	x0, 0x10083ac1c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1330>
10083abe0:     	b	0x10083ac38 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x134c>
10083abe4:     	ldr	x0, [sp, #0x58]
10083abe8:     	ldr	x8, [x0, #0x8]
10083abec:     	ldr	x8, [x8, #0x30]
10083abf0:     	blr	x8
10083abf4:     	ldr	x8, [x23]
10083abf8:     	subs	x8, x8, #0x1
10083abfc:     	str	x8, [x23]
10083ac00:     	b.ne	0x10083abd8 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x12ec>
10083ac04:     	ldr	x8, [x23, #0x8]
10083ac08:     	ldr	x8, [x8, #0x30]
10083ac0c:     	mov	x0, x23
10083ac10:     	blr	x8
10083ac14:     	ldr	x0, [sp, #0x48]
10083ac18:     	cbz	x0, 0x10083ac38 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x134c>
10083ac1c:     	ldr	x8, [x0]
10083ac20:     	subs	x8, x8, #0x1
10083ac24:     	str	x8, [x0]
10083ac28:     	b.ne	0x10083ac38 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x134c>
10083ac2c:     	ldr	x8, [x0, #0x8]
10083ac30:     	ldr	x8, [x8, #0x30]
10083ac34:     	blr	x8
10083ac38:     	cbz	x27, 0x10083ac5c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1370>
10083ac3c:     	ldr	x8, [x27]
10083ac40:     	subs	x8, x8, #0x1
10083ac44:     	str	x8, [x27]
10083ac48:     	b.ne	0x10083ac5c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1370>
10083ac4c:     	ldr	x8, [x27, #0x8]
10083ac50:     	ldr	x8, [x8, #0x30]
10083ac54:     	mov	x0, x27
10083ac58:     	blr	x8
10083ac5c:     	cbz	x25, 0x10083ac80 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1394>
10083ac60:     	ldr	x8, [x25]
10083ac64:     	subs	x8, x8, #0x1
10083ac68:     	str	x8, [x25]
10083ac6c:     	b.ne	0x10083ac80 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1394>
10083ac70:     	ldr	x8, [x25, #0x8]
10083ac74:     	ldr	x8, [x8, #0x30]
10083ac78:     	mov	x0, x25
10083ac7c:     	blr	x8
10083ac80:     	ldr	x8, [x26]
10083ac84:     	subs	x8, x8, #0x1
10083ac88:     	str	x8, [x26]
10083ac8c:     	b.ne	0x10083aca0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x13b4>
10083ac90:     	ldr	x8, [x26, #0x8]
10083ac94:     	ldr	x8, [x8, #0x30]
10083ac98:     	mov	x0, x26
10083ac9c:     	blr	x8
10083aca0:     	cbz	x21, 0x10083acc4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x13d8>
10083aca4:     	ldr	x8, [x21]
10083aca8:     	subs	x8, x8, #0x1
10083acac:     	str	x8, [x21]
10083acb0:     	b.ne	0x10083acc4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x13d8>
10083acb4:     	ldr	x8, [x21, #0x8]
10083acb8:     	ldr	x8, [x8, #0x30]
10083acbc:     	mov	x0, x21
10083acc0:     	blr	x8
10083acc4:     	ldr	x8, [x19]
10083acc8:     	subs	x8, x8, #0x1
10083accc:     	str	x8, [x19]
10083acd0:     	ldr	x0, [sp, #0x58]
10083acd4:     	b.ne	0x100839f6c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x680>
10083acd8:     	b	0x100839f54 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x668>
10083acdc:     	mov	x28, #0x0               ; =0
10083ace0:     	ldr	q0, [x20, #0x60]
10083ace4:     	str	q0, [sp, #0x60]
10083ace8:     	ldr	x8, [x20, #0x70]
10083acec:     	str	x8, [sp, #0x70]
10083acf0:     	stp	xzr, xzr, [x20, #0x68]
10083acf4:     	str	xzr, [x20, #0x60]
10083acf8:     	mov	w1, #0x64               ; =100
10083acfc:     	ldr	x23, [sp, #0x48]
10083ad00:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083ad04:     	mov	x28, #0x0               ; =0
10083ad08:     	ldr	q0, [x20, #0x60]
10083ad0c:     	str	q0, [sp, #0x60]
10083ad10:     	ldr	x8, [x20, #0x70]
10083ad14:     	str	x8, [sp, #0x70]
10083ad18:     	stp	xzr, xzr, [x20, #0x68]
10083ad1c:     	str	xzr, [x20, #0x60]
10083ad20:     	mov	w1, #0x65               ; =101
10083ad24:     	ldr	x23, [sp, #0x48]
10083ad28:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083ad2c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10083ad30:     	add	x8, x8, #0xf78
10083ad34:     	ldr	x2, [x8, #0x160]
10083ad38:     	mov	x0, x20
10083ad3c:     	mov	x1, x23
10083ad40:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083ad44:     	cbz	x0, 0x10083adc4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x14d8>
10083ad48:     	mov	x25, x0
10083ad4c:     	mov	w8, #0x5c               ; =92
10083ad50:     	str	w8, [x22, #0x28]
10083ad54:     	ldr	x2, [x21, #0xf68]
10083ad58:     	mov	x0, x20
10083ad5c:     	mov	x1, x25
10083ad60:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10083ad64:     	mov	x26, x0
10083ad68:     	ldr	x8, [x25]
10083ad6c:     	subs	x8, x8, #0x1
10083ad70:     	str	x8, [x25]
10083ad74:     	b.ne	0x10083ad88 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x149c>
10083ad78:     	ldr	x8, [x25, #0x8]
10083ad7c:     	ldr	x8, [x8, #0x30]
10083ad80:     	mov	x0, x25
10083ad84:     	blr	x8
10083ad88:     	cbz	x26, 0x10083afb8 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x16cc>
10083ad8c:     	mov	x0, x26
10083ad90:     	bl	0x100834cc8 <_CHECK_IF_TRUE>
10083ad94:     	mov	x25, x0
10083ad98:     	ldr	x8, [x26]
10083ad9c:     	subs	x8, x8, #0x1
10083ada0:     	str	x8, [x26]
10083ada4:     	b.ne	0x10083adb8 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x14cc>
10083ada8:     	ldr	x8, [x26, #0x8]
10083adac:     	ldr	x8, [x8, #0x30]
10083adb0:     	mov	x0, x26
10083adb4:     	blr	x8
10083adb8:     	cbz	w25, 0x10083afc0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x16d4>
10083adbc:     	cmn	w25, #0x1
10083adc0:     	b.ne	0x10083ab6c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1280>
10083adc4:     	mov	x28, #0x0               ; =0
10083adc8:     	mov	x26, #0x0               ; =0
10083adcc:     	ldr	q0, [x20, #0x60]
10083add0:     	str	q0, [sp, #0x60]
10083add4:     	ldr	x8, [x20, #0x70]
10083add8:     	str	x8, [sp, #0x70]
10083addc:     	stp	xzr, xzr, [x20, #0x68]
10083ade0:     	str	xzr, [x20, #0x60]
10083ade4:     	mov	w1, #0x5c               ; =92
10083ade8:     	mov	x25, x23
10083adec:     	ldp	x27, x23, [sp, #0x40]
10083adf0:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083adf4:     	ldr	x8, [x23, #0x8]
10083adf8:     	ldr	x8, [x8, #0x30]
10083adfc:     	mov	x0, x23
10083ae00:     	blr	x8
10083ae04:     	ldr	x8, [x24]
10083ae08:     	subs	x8, x8, #0x1
10083ae0c:     	str	x8, [x24]
10083ae10:     	b.ne	0x10083ab04 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1218>
10083ae14:     	mov	x0, x24
10083ae18:     	ldr	x8, [x24, #0x8]
10083ae1c:     	ldr	x8, [x8, #0x30]
10083ae20:     	blr	x8
10083ae24:     	cbz	x28, 0x10083ad08 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x141c>
10083ae28:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083ae2c:     	ldr	x1, [x1, #0x98]
10083ae30:     	mov	x0, x28
10083ae34:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10083ae38:     	cmn	w0, #0x1
10083ae3c:     	b.eq	0x10083ae60 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1574>
10083ae40:     	cmp	w0, #0x0
10083ae44:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083ae48:     	ldr	x8, [x8, #0x380]
10083ae4c:     	csel	x0, x8, x21, eq
10083ae50:     	bl	0x100834cc8 <_CHECK_IF_TRUE>
10083ae54:     	cbz	w0, 0x10083ae84 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1598>
10083ae58:     	cmn	w0, #0x1
10083ae5c:     	b.ne	0x10083aeb4 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x15c8>
10083ae60:     	ldr	q0, [x20, #0x60]
10083ae64:     	str	q0, [sp, #0x60]
10083ae68:     	ldr	x8, [x20, #0x70]
10083ae6c:     	str	x8, [sp, #0x70]
10083ae70:     	stp	xzr, xzr, [x20, #0x68]
10083ae74:     	str	xzr, [x20, #0x60]
10083ae78:     	mov	w1, #0x66               ; =102
10083ae7c:     	ldr	x23, [sp, #0x48]
10083ae80:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083ae84:     	mov	x0, x20
10083ae88:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10083ae8c:     	mov	x21, x0
10083ae90:     	ldr	x8, [x28]
10083ae94:     	subs	x8, x8, #0x1
10083ae98:     	str	x8, [x28]
10083ae9c:     	b.ne	0x10083aeb8 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x15cc>
10083aea0:     	ldr	x8, [x28, #0x8]
10083aea4:     	ldr	x8, [x8, #0x30]
10083aea8:     	mov	x0, x28
10083aeac:     	blr	x8
10083aeb0:     	b	0x10083aeb8 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x15cc>
10083aeb4:     	mov	x21, x28
10083aeb8:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083aebc:     	ldr	x2, [x8, #0xfd8]
10083aec0:     	mov	x0, x20
10083aec4:     	mov	x1, x27
10083aec8:     	mov	x3, x21
10083aecc:     	bl	0x10083b044 <_SET_SUBSCRIPT>
10083aed0:     	tbz	w0, #0x0, 0x10083af90 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x16a4>
10083aed4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10083aed8:     	add	x8, x8, #0xf78
10083aedc:     	ldr	x2, [x8, #0x160]
10083aee0:     	mov	x0, x20
10083aee4:     	mov	x1, x21
10083aee8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083aeec:     	cbz	x0, 0x10083af70 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1684>
10083aef0:     	mov	x28, x0
10083aef4:     	mov	w8, #0x69               ; =105
10083aef8:     	str	w8, [x22, #0x28]
10083aefc:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083af00:     	ldr	x2, [x8, #0xf68]
10083af04:     	mov	x0, x20
10083af08:     	mov	x1, x28
10083af0c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10083af10:     	mov	x23, x0
10083af14:     	ldr	x8, [x28]
10083af18:     	subs	x8, x8, #0x1
10083af1c:     	str	x8, [x28]
10083af20:     	b.ne	0x10083af34 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1648>
10083af24:     	ldr	x8, [x28, #0x8]
10083af28:     	ldr	x8, [x8, #0x30]
10083af2c:     	mov	x0, x28
10083af30:     	blr	x8
10083af34:     	cbz	x23, 0x10083af70 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1684>
10083af38:     	mov	x0, x23
10083af3c:     	bl	0x100834cc8 <_CHECK_IF_TRUE>
10083af40:     	mov	x28, x0
10083af44:     	ldr	x8, [x23]
10083af48:     	subs	x8, x8, #0x1
10083af4c:     	str	x8, [x23]
10083af50:     	b.ne	0x10083af64 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1678>
10083af54:     	ldr	x8, [x23, #0x8]
10083af58:     	ldr	x8, [x8, #0x30]
10083af5c:     	mov	x0, x23
10083af60:     	blr	x8
10083af64:     	cbz	w28, 0x10083b004 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1718>
10083af68:     	cmn	w28, #0x1
10083af6c:     	b.ne	0x10083abb0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x12c4>
10083af70:     	ldr	q0, [x20, #0x60]
10083af74:     	str	q0, [sp, #0x60]
10083af78:     	ldr	x8, [x20, #0x70]
10083af7c:     	str	x8, [sp, #0x70]
10083af80:     	stp	xzr, xzr, [x20, #0x68]
10083af84:     	str	xzr, [x20, #0x60]
10083af88:     	mov	w1, #0x69               ; =105
10083af8c:     	b	0x10083afac <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x16c0>
10083af90:     	ldr	q0, [x20, #0x60]
10083af94:     	str	q0, [sp, #0x60]
10083af98:     	ldr	x8, [x20, #0x70]
10083af9c:     	str	x8, [sp, #0x70]
10083afa0:     	stp	xzr, xzr, [x20, #0x68]
10083afa4:     	str	xzr, [x20, #0x60]
10083afa8:     	mov	w1, #0x68               ; =104
10083afac:     	mov	x28, x21
10083afb0:     	ldr	x23, [sp, #0x48]
10083afb4:     	b	0x100839c50 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x364>
10083afb8:     	mov	x28, #0x0               ; =0
10083afbc:     	b	0x10083adcc <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x14e0>
10083afc0:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083afc4:     	ldr	x2, [x8, #0xf80]
10083afc8:     	mov	x0, x20
10083afcc:     	mov	x1, x23
10083afd0:     	ldr	x3, [sp, #0x50]
10083afd4:     	bl	0x10083b044 <_SET_SUBSCRIPT>
10083afd8:     	tbnz	w0, #0x0, 0x10083ab6c <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x1280>
10083afdc:     	mov	x28, #0x0               ; =0
10083afe0:     	mov	x26, #0x0               ; =0
10083afe4:     	ldr	q0, [x20, #0x60]
10083afe8:     	str	q0, [sp, #0x60]
10083afec:     	ldr	x8, [x20, #0x70]
10083aff0:     	str	x8, [sp, #0x70]
10083aff4:     	stp	xzr, xzr, [x20, #0x68]
10083aff8:     	str	xzr, [x20, #0x60]
10083affc:     	mov	w1, #0x5d               ; =93
10083b000:     	b	0x10083ade8 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x14fc>
10083b004:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083b008:     	ldr	x2, [x8, #0xf80]
10083b00c:     	mov	x0, x20
10083b010:     	mov	x1, x21
10083b014:     	mov	x3, x26
10083b018:     	bl	0x10083b044 <_SET_SUBSCRIPT>
10083b01c:     	tbnz	w0, #0x0, 0x10083abb0 <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x12c4>
10083b020:     	ldr	q0, [x20, #0x60]
10083b024:     	str	q0, [sp, #0x60]
10083b028:     	ldr	x8, [x20, #0x70]
10083b02c:     	str	x8, [sp, #0x70]
10083b030:     	stp	xzr, xzr, [x20, #0x68]
10083b034:     	str	xzr, [x20, #0x60]
10083b038:     	mov	w1, #0x6a               ; =106
10083b03c:     	b	0x10083afac <_impl_backend$services$config_route_service$$$function__10__read_public_config+0x16c0>
10083b040:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

000000010083b168 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config>:
10083b168:     	sub	sp, sp, #0x90
10083b16c:     	stp	x28, x27, [sp, #0x30]
10083b170:     	stp	x26, x25, [sp, #0x40]
10083b174:     	stp	x24, x23, [sp, #0x50]
10083b178:     	stp	x22, x21, [sp, #0x60]
10083b17c:     	stp	x20, x19, [sp, #0x70]
10083b180:     	stp	x29, x30, [sp, #0x80]
10083b184:     	add	x29, sp, #0x80
10083b188:     	mov	x20, x0
10083b18c:     	ldr	x19, [x2]
10083b190:     	adrp	x27, 0x102605000 <__MergedGlobals.78+0xd8>
10083b194:     	ldr	x23, [x27, #0xe50]
10083b198:     	cbz	x23, 0x10083b1d8 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x70>
10083b19c:     	ldr	x8, [x23]
10083b1a0:     	cmp	x8, #0x2
10083b1a4:     	b.lt	0x10083b1b4 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x4c>
10083b1a8:     	sub	x8, x8, #0x1
10083b1ac:     	str	x8, [x23]
10083b1b0:     	b	0x10083b1d8 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x70>
10083b1b4:     	ldr	x9, [x23, #0x10]
10083b1b8:     	cbz	x9, 0x10083b200 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x98>
10083b1bc:     	subs	x8, x8, #0x1
10083b1c0:     	str	x8, [x23]
10083b1c4:     	b.ne	0x10083b1d8 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x70>
10083b1c8:     	ldr	x8, [x23, #0x8]
10083b1cc:     	ldr	x8, [x8, #0x30]
10083b1d0:     	mov	x0, x23
10083b1d4:     	blr	x8
10083b1d8:     	adrp	x21, 0x102605000 <__MergedGlobals.78+0xd8>
10083b1dc:     	add	x21, x21, #0xdc8
10083b1e0:     	ldr	x1, [x21]
10083b1e4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10083b1e8:     	ldr	x2, [x8, #0xb10]
10083b1ec:     	mov	x0, x20
10083b1f0:     	mov	w3, #0x18               ; =24
10083b1f4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10083b1f8:     	mov	x23, x0
10083b1fc:     	str	x0, [x21, #0x88]
10083b200:     	ldr	x9, [x20, #0x38]
10083b204:     	add	x10, x23, #0x58
10083b208:     	ldr	x8, [x9, #0x8]
10083b20c:     	str	x8, [x23, #0x88]
10083b210:     	str	x10, [x9, #0x8]
10083b214:     	cbz	x8, 0x10083b260 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0xf8>
10083b218:     	ldrb	w9, [x8, #0x45]
10083b21c:     	cmp	w9, #0x1
10083b220:     	b.eq	0x10083b240 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0xd8>
10083b224:     	ldr	x9, [x8, #0x38]
10083b228:     	ldr	x10, [x8, #0x20]
10083b22c:     	ldrsw	x11, [x10, #0xa8]
10083b230:     	add	x10, x10, x11, lsl #1
10083b234:     	add	x10, x10, #0xb8
10083b238:     	cmp	x9, x10
10083b23c:     	b.lo	0x10083b260 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0xf8>
10083b240:     	ldr	x9, [x23, #0x80]
10083b244:     	cbz	x9, 0x10083b260 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0xf8>
10083b248:     	ldr	x8, [x8, #0x28]
10083b24c:     	str	x8, [x9, #0x10]
10083b250:     	cbz	x8, 0x10083b260 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0xf8>
10083b254:     	ldr	x9, [x8]
10083b258:     	add	x9, x9, #0x1
10083b25c:     	str	x9, [x8]
10083b260:     	str	wzr, [x23, #0x40]
10083b264:     	ldr	x8, [x23]
10083b268:     	add	x8, x8, #0x1
10083b26c:     	str	x8, [x23]
10083b270:     	mov	w8, #0x6f               ; =111
10083b274:     	str	w8, [x23, #0x28]
10083b278:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083b27c:     	ldr	x2, [x8, #0xfe0]
10083b280:     	mov	x0, x20
10083b284:     	mov	x1, x19
10083b288:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10083b28c:     	mov	x22, x0
10083b290:     	cbz	x0, 0x10083b370 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x208>
10083b294:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083b298:     	ldr	x2, [x8, #0xf80]
10083b29c:     	mov	x0, x20
10083b2a0:     	mov	x1, x22
10083b2a4:     	bl	0x100839684 <_LOOKUP_SUBSCRIPT>
10083b2a8:     	mov	x21, x0
10083b2ac:     	cbz	x0, 0x10083b38c <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x224>
10083b2b0:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083b2b4:     	ldr	x26, [x8, #0xf78]
10083b2b8:     	mov	x0, x20
10083b2bc:     	mov	x1, x22
10083b2c0:     	mov	x2, x26
10083b2c4:     	bl	0x100839684 <_LOOKUP_SUBSCRIPT>
10083b2c8:     	cbz	x0, 0x10083b3a4 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x23c>
10083b2cc:     	mov	x25, x0
10083b2d0:     	mov	w0, #0x4                ; =4
10083b2d4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10083b2d8:     	mov	x24, x0
10083b2dc:     	mov	x1, x26
10083b2e0:     	mov	x2, x25
10083b2e4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10083b2e8:     	ldr	x8, [x25]
10083b2ec:     	subs	x8, x8, #0x1
10083b2f0:     	str	x8, [x25]
10083b2f4:     	b.ne	0x10083b308 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x1a0>
10083b2f8:     	ldr	x8, [x25, #0x8]
10083b2fc:     	ldr	x8, [x8, #0x30]
10083b300:     	mov	x0, x25
10083b304:     	blr	x8
10083b308:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083b30c:     	add	x8, x8, #0xfe8
10083b310:     	mov	w9, #0x73               ; =115
10083b314:     	str	w9, [x23, #0x28]
10083b318:     	ldp	x26, x2, [x8]
10083b31c:     	mov	x0, x20
10083b320:     	mov	x1, x19
10083b324:     	mov	x3, x21
10083b328:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10083b32c:     	cbz	x0, 0x10083b5f0 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x488>
10083b330:     	mov	x25, x0
10083b334:     	mov	x0, x24
10083b338:     	mov	x1, x26
10083b33c:     	mov	x2, x25
10083b340:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10083b344:     	ldr	x8, [x25]
10083b348:     	subs	x8, x8, #0x1
10083b34c:     	str	x8, [x25]
10083b350:     	b.eq	0x10083b5f8 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x490>
10083b354:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083b358:     	ldr	x1, [x8, #0xff8]
10083b35c:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083b360:     	ldr	x2, [x2, #0x3a0]
10083b364:     	cmp	x21, x2
10083b368:     	b.ne	0x10083b620 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x4b8>
10083b36c:     	b	0x10083b6b8 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x550>
10083b370:     	mov	x21, #0x0               ; =0
10083b374:     	ldr	q0, [x20, #0x60]
10083b378:     	str	q0, [sp, #0x20]
10083b37c:     	ldr	x25, [x20, #0x70]
10083b380:     	str	xzr, [x20, #0x70]
10083b384:     	mov	w1, #0x6f               ; =111
10083b388:     	b	0x10083b3b8 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x250>
10083b38c:     	ldr	q0, [x20, #0x60]
10083b390:     	str	q0, [sp, #0x20]
10083b394:     	ldr	x25, [x20, #0x70]
10083b398:     	str	xzr, [x20, #0x70]
10083b39c:     	mov	w1, #0x70               ; =112
10083b3a0:     	b	0x10083b3b8 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x250>
10083b3a4:     	ldr	q0, [x20, #0x60]
10083b3a8:     	str	q0, [sp, #0x20]
10083b3ac:     	ldr	x25, [x20, #0x70]
10083b3b0:     	str	xzr, [x20, #0x70]
10083b3b4:     	mov	w1, #0x72               ; =114
10083b3b8:     	stp	xzr, xzr, [x20, #0x60]
10083b3bc:     	cbz	x25, 0x10083b3f8 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x290>
10083b3c0:     	ldr	x8, [x25, #0x18]
10083b3c4:     	cmp	x8, x23
10083b3c8:     	b.eq	0x10083b408 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x2a0>
10083b3cc:     	mov	x0, x23
10083b3d0:     	bl	0x102443930 <_MAKE_TRACEBACK>
10083b3d4:     	mov	x24, x0
10083b3d8:     	str	x25, [x0, #0x10]
10083b3dc:     	ldr	x8, [x25]
10083b3e0:     	cbnz	x8, 0x10083b40c <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x2a4>
10083b3e4:     	ldr	x8, [x25, #0x8]
10083b3e8:     	ldr	x8, [x8, #0x30]
10083b3ec:     	mov	x0, x25
10083b3f0:     	blr	x8
10083b3f4:     	b	0x10083b40c <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x2a4>
10083b3f8:     	mov	x0, x23
10083b3fc:     	bl	0x102443930 <_MAKE_TRACEBACK>
10083b400:     	mov	x24, x0
10083b404:     	b	0x10083b40c <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x2a4>
10083b408:     	mov	x24, x25
10083b40c:     	stp	x22, x21, [sp, #0x8]
10083b410:     	str	x19, [sp]
10083b414:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10083b418:     	add	x1, x1, #0x97d
10083b41c:     	mov	x0, x23
10083b420:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10083b424:     	ldr	x0, [x27, #0xe50]
10083b428:     	cmp	x23, x0
10083b42c:     	b.ne	0x10083b450 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x2e8>
10083b430:     	ldr	x8, [x0]
10083b434:     	subs	x8, x8, #0x1
10083b438:     	str	x8, [x0]
10083b43c:     	b.ne	0x10083b44c <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x2e4>
10083b440:     	ldr	x8, [x0, #0x8]
10083b444:     	ldr	x8, [x8, #0x30]
10083b448:     	blr	x8
10083b44c:     	str	xzr, [x27, #0xe50]
10083b450:     	ldr	x8, [x20, #0x38]
10083b454:     	ldr	x9, [x8, #0x8]
10083b458:     	ldp	x23, x9, [x9, #0x28]
10083b45c:     	str	x9, [x8, #0x8]
10083b460:     	mov	w8, #-0x1               ; =-1
10083b464:     	str	w8, [x23, #0x40]
10083b468:     	ldr	x0, [x23, #0x10]
10083b46c:     	cbz	x0, 0x10083b484 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x31c>
10083b470:     	str	xzr, [x23, #0x10]
10083b474:     	ldr	x8, [x0]
10083b478:     	subs	x8, x8, #0x1
10083b47c:     	str	x8, [x0]
10083b480:     	b.eq	0x10083b594 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x42c>
10083b484:     	ldr	x8, [x23]
10083b488:     	subs	x8, x8, #0x1
10083b48c:     	str	x8, [x23]
10083b490:     	b.ne	0x10083b4a4 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x33c>
10083b494:     	ldr	x8, [x23, #0x8]
10083b498:     	ldr	x8, [x8, #0x30]
10083b49c:     	mov	x0, x23
10083b4a0:     	blr	x8
10083b4a4:     	str	xzr, [x23, #0x88]
10083b4a8:     	cbz	x22, 0x10083b4bc <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x354>
10083b4ac:     	ldr	x8, [x22]
10083b4b0:     	subs	x8, x8, #0x1
10083b4b4:     	str	x8, [x22]
10083b4b8:     	b.eq	0x10083b5b4 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x44c>
10083b4bc:     	cbz	x21, 0x10083b4d0 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x368>
10083b4c0:     	ldr	x8, [x21]
10083b4c4:     	subs	x8, x8, #0x1
10083b4c8:     	str	x8, [x21]
10083b4cc:     	b.eq	0x10083b5cc <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x464>
10083b4d0:     	ldr	x8, [x19]
10083b4d4:     	subs	x8, x8, #0x1
10083b4d8:     	str	x8, [x19]
10083b4dc:     	b.ne	0x10083b4f0 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x388>
10083b4e0:     	ldr	x8, [x19, #0x8]
10083b4e4:     	ldr	x8, [x8, #0x30]
10083b4e8:     	mov	x0, x19
10083b4ec:     	blr	x8
10083b4f0:     	ldp	x0, x21, [x20, #0x60]
10083b4f4:     	ldr	x19, [x20, #0x70]
10083b4f8:     	ldr	q0, [sp, #0x20]
10083b4fc:     	str	q0, [x20, #0x60]
10083b500:     	str	x24, [x20, #0x70]
10083b504:     	cbz	x0, 0x10083b524 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x3bc>
10083b508:     	ldr	x8, [x0]
10083b50c:     	subs	x8, x8, #0x1
10083b510:     	str	x8, [x0]
10083b514:     	b.ne	0x10083b524 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x3bc>
10083b518:     	ldr	x8, [x0, #0x8]
10083b51c:     	ldr	x8, [x8, #0x30]
10083b520:     	blr	x8
10083b524:     	cbz	x21, 0x10083b548 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x3e0>
10083b528:     	ldr	x8, [x21]
10083b52c:     	subs	x8, x8, #0x1
10083b530:     	str	x8, [x21]
10083b534:     	b.ne	0x10083b548 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x3e0>
10083b538:     	ldr	x8, [x21, #0x8]
10083b53c:     	ldr	x8, [x8, #0x30]
10083b540:     	mov	x0, x21
10083b544:     	blr	x8
10083b548:     	mov	x24, #0x0               ; =0
10083b54c:     	cbz	x19, 0x10083b570 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x408>
10083b550:     	ldr	x8, [x19]
10083b554:     	subs	x8, x8, #0x1
10083b558:     	str	x8, [x19]
10083b55c:     	b.ne	0x10083b570 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x408>
10083b560:     	ldr	x8, [x19, #0x8]
10083b564:     	ldr	x8, [x8, #0x30]
10083b568:     	mov	x0, x19
10083b56c:     	blr	x8
10083b570:     	mov	x0, x24
10083b574:     	ldp	x29, x30, [sp, #0x80]
10083b578:     	ldp	x20, x19, [sp, #0x70]
10083b57c:     	ldp	x22, x21, [sp, #0x60]
10083b580:     	ldp	x24, x23, [sp, #0x50]
10083b584:     	ldp	x26, x25, [sp, #0x40]
10083b588:     	ldp	x28, x27, [sp, #0x30]
10083b58c:     	add	sp, sp, #0x90
10083b590:     	ret
10083b594:     	ldr	x8, [x0, #0x8]
10083b598:     	ldr	x8, [x8, #0x30]
10083b59c:     	blr	x8
10083b5a0:     	ldr	x8, [x23]
10083b5a4:     	subs	x8, x8, #0x1
10083b5a8:     	str	x8, [x23]
10083b5ac:     	b.ne	0x10083b4a4 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x33c>
10083b5b0:     	b	0x10083b494 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x32c>
10083b5b4:     	ldr	x8, [x22, #0x8]
10083b5b8:     	ldr	x8, [x8, #0x30]
10083b5bc:     	mov	x0, x22
10083b5c0:     	blr	x8
10083b5c4:     	cbnz	x21, 0x10083b4c0 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x358>
10083b5c8:     	b	0x10083b4d0 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x368>
10083b5cc:     	ldr	x8, [x21, #0x8]
10083b5d0:     	ldr	x8, [x8, #0x30]
10083b5d4:     	mov	x0, x21
10083b5d8:     	blr	x8
10083b5dc:     	ldr	x8, [x19]
10083b5e0:     	subs	x8, x8, #0x1
10083b5e4:     	str	x8, [x19]
10083b5e8:     	b.ne	0x10083b4f0 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x388>
10083b5ec:     	b	0x10083b4e0 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x378>
10083b5f0:     	mov	w1, #0x73               ; =115
10083b5f4:     	b	0x10083b78c <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x624>
10083b5f8:     	ldr	x8, [x25, #0x8]
10083b5fc:     	ldr	x8, [x8, #0x30]
10083b600:     	mov	x0, x25
10083b604:     	blr	x8
10083b608:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083b60c:     	ldr	x1, [x8, #0xff8]
10083b610:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083b614:     	ldr	x2, [x2, #0x3a0]
10083b618:     	cmp	x21, x2
10083b61c:     	b.eq	0x10083b6b8 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x550>
10083b620:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083b624:     	ldr	x2, [x2, #0x380]
10083b628:     	cmp	x21, x2
10083b62c:     	b.eq	0x10083b6b8 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x550>
10083b630:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083b634:     	ldr	x8, [x8, #0x388]
10083b638:     	cmp	x21, x8
10083b63c:     	b.eq	0x10083b6b8 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x550>
10083b640:     	ldr	x8, [x21, #0x8]
10083b644:     	ldr	x9, [x8, #0x60]
10083b648:     	cbz	x9, 0x10083b668 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x500>
10083b64c:     	ldr	x9, [x9, #0x48]
10083b650:     	cbz	x9, 0x10083b668 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x500>
10083b654:     	mov	x25, x1
10083b658:     	mov	x0, x21
10083b65c:     	blr	x9
10083b660:     	sxtw	x0, w0
10083b664:     	b	0x10083b6a4 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x53c>
10083b668:     	ldr	x9, [x8, #0x70]
10083b66c:     	cbz	x9, 0x10083b688 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x520>
10083b670:     	ldr	x9, [x9]
10083b674:     	cbz	x9, 0x10083b688 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x520>
10083b678:     	mov	x25, x1
10083b67c:     	mov	x0, x21
10083b680:     	blr	x9
10083b684:     	b	0x10083b6a4 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x53c>
10083b688:     	ldr	x8, [x8, #0x68]
10083b68c:     	cbz	x8, 0x10083b6b0 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x548>
10083b690:     	ldr	x8, [x8]
10083b694:     	cbz	x8, 0x10083b6b0 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x548>
10083b698:     	mov	x25, x1
10083b69c:     	mov	x0, x21
10083b6a0:     	blr	x8
10083b6a4:     	cmp	x0, #0x0
10083b6a8:     	mov	x1, x25
10083b6ac:     	b.le	0x10083b824 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x6bc>
10083b6b0:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083b6b4:     	ldr	x2, [x2, #0x3a0]
10083b6b8:     	mov	x0, x24
10083b6bc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10083b6c0:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083b6c4:     	ldr	x26, [x8, #0xf88]
10083b6c8:     	mov	x0, x20
10083b6cc:     	mov	x1, x22
10083b6d0:     	mov	x2, x26
10083b6d4:     	bl	0x100839684 <_LOOKUP_SUBSCRIPT>
10083b6d8:     	cbz	x0, 0x10083b788 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x620>
10083b6dc:     	mov	x25, x0
10083b6e0:     	mov	x0, x24
10083b6e4:     	mov	x1, x26
10083b6e8:     	mov	x2, x25
10083b6ec:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10083b6f0:     	ldr	x8, [x25]
10083b6f4:     	subs	x8, x8, #0x1
10083b6f8:     	str	x8, [x25]
10083b6fc:     	b.ne	0x10083b710 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x5a8>
10083b700:     	ldr	x8, [x25, #0x8]
10083b704:     	ldr	x8, [x8, #0x30]
10083b708:     	mov	x0, x25
10083b70c:     	blr	x8
10083b710:     	ldr	x8, [x20, #0x38]
10083b714:     	ldr	x9, [x8, #0x8]
10083b718:     	ldp	x20, x9, [x9, #0x28]
10083b71c:     	str	x9, [x8, #0x8]
10083b720:     	mov	w8, #-0x1               ; =-1
10083b724:     	str	w8, [x20, #0x40]
10083b728:     	ldr	x0, [x20, #0x10]
10083b72c:     	cbz	x0, 0x10083b750 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x5e8>
10083b730:     	str	xzr, [x20, #0x10]
10083b734:     	ldr	x8, [x0]
10083b738:     	subs	x8, x8, #0x1
10083b73c:     	str	x8, [x0]
10083b740:     	b.ne	0x10083b750 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x5e8>
10083b744:     	ldr	x8, [x0, #0x8]
10083b748:     	ldr	x8, [x8, #0x30]
10083b74c:     	blr	x8
10083b750:     	ldr	x8, [x20]
10083b754:     	subs	x8, x8, #0x1
10083b758:     	str	x8, [x20]
10083b75c:     	b.eq	0x10083b7cc <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x664>
10083b760:     	str	xzr, [x20, #0x88]
10083b764:     	ldr	x8, [x22]
10083b768:     	subs	x8, x8, #0x1
10083b76c:     	str	x8, [x22]
10083b770:     	b.eq	0x10083b7f0 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x688>
10083b774:     	ldr	x8, [x21]
10083b778:     	subs	x8, x8, #0x1
10083b77c:     	str	x8, [x21]
10083b780:     	b.ne	0x10083b550 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x3e8>
10083b784:     	b	0x10083b810 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x6a8>
10083b788:     	mov	w1, #0x75               ; =117
10083b78c:     	ldr	q0, [x20, #0x60]
10083b790:     	str	q0, [sp, #0x20]
10083b794:     	ldr	x25, [x20, #0x70]
10083b798:     	stp	xzr, xzr, [x20, #0x68]
10083b79c:     	str	xzr, [x20, #0x60]
10083b7a0:     	ldr	x8, [x24]
10083b7a4:     	subs	x8, x8, #0x1
10083b7a8:     	str	x8, [x24]
10083b7ac:     	b.ne	0x10083b3bc <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x254>
10083b7b0:     	ldr	x8, [x24, #0x8]
10083b7b4:     	ldr	x8, [x8, #0x30]
10083b7b8:     	mov	x0, x24
10083b7bc:     	mov	x24, x1
10083b7c0:     	blr	x8
10083b7c4:     	mov	x1, x24
10083b7c8:     	b	0x10083b3bc <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x254>
10083b7cc:     	ldr	x8, [x20, #0x8]
10083b7d0:     	ldr	x8, [x8, #0x30]
10083b7d4:     	mov	x0, x20
10083b7d8:     	blr	x8
10083b7dc:     	str	xzr, [x20, #0x88]
10083b7e0:     	ldr	x8, [x22]
10083b7e4:     	subs	x8, x8, #0x1
10083b7e8:     	str	x8, [x22]
10083b7ec:     	b.ne	0x10083b774 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x60c>
10083b7f0:     	ldr	x8, [x22, #0x8]
10083b7f4:     	ldr	x8, [x8, #0x30]
10083b7f8:     	mov	x0, x22
10083b7fc:     	blr	x8
10083b800:     	ldr	x8, [x21]
10083b804:     	subs	x8, x8, #0x1
10083b808:     	str	x8, [x21]
10083b80c:     	b.ne	0x10083b550 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x3e8>
10083b810:     	ldr	x8, [x21, #0x8]
10083b814:     	ldr	x8, [x8, #0x30]
10083b818:     	mov	x0, x21
10083b81c:     	blr	x8
10083b820:     	b	0x10083b550 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x3e8>
10083b824:     	cbz	x0, 0x10083b830 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x6c8>
10083b828:     	mov	w1, #0x74               ; =116
10083b82c:     	b	0x10083b78c <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x624>
10083b830:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083b834:     	ldr	x2, [x2, #0x380]
10083b838:     	b	0x10083b6b8 <_impl_backend$services$config_route_service$$$function__11__read_custom_ai_public_config+0x550>

000000010083b83c <_impl_backend$services$config_route_service$$$function__12_handle_get>:
10083b83c:     	sub	sp, sp, #0x90
10083b840:     	stp	x28, x27, [sp, #0x30]
10083b844:     	stp	x26, x25, [sp, #0x40]
10083b848:     	stp	x24, x23, [sp, #0x50]
10083b84c:     	stp	x22, x21, [sp, #0x60]
10083b850:     	stp	x20, x19, [sp, #0x70]
10083b854:     	stp	x29, x30, [sp, #0x80]
10083b858:     	add	x29, sp, #0x80
10083b85c:     	mov	x22, x0
10083b860:     	ldp	x21, x20, [x2]
10083b864:     	ldr	x19, [x2, #0x10]
10083b868:     	adrp	x27, 0x102605000 <__MergedGlobals.78+0xd8>
10083b86c:     	ldr	x23, [x27, #0xe58]
10083b870:     	cbz	x23, 0x10083b8b0 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x74>
10083b874:     	ldr	x8, [x23]
10083b878:     	cmp	x8, #0x2
10083b87c:     	b.lt	0x10083b88c <_impl_backend$services$config_route_service$$$function__12_handle_get+0x50>
10083b880:     	sub	x8, x8, #0x1
10083b884:     	str	x8, [x23]
10083b888:     	b	0x10083b8b0 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x74>
10083b88c:     	ldr	x9, [x23, #0x10]
10083b890:     	cbz	x9, 0x10083b8d8 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x9c>
10083b894:     	subs	x8, x8, #0x1
10083b898:     	str	x8, [x23]
10083b89c:     	b.ne	0x10083b8b0 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x74>
10083b8a0:     	ldr	x8, [x23, #0x8]
10083b8a4:     	ldr	x8, [x8, #0x30]
10083b8a8:     	mov	x0, x23
10083b8ac:     	blr	x8
10083b8b0:     	adrp	x24, 0x102605000 <__MergedGlobals.78+0xd8>
10083b8b4:     	add	x24, x24, #0xde8
10083b8b8:     	ldr	x1, [x24]
10083b8bc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10083b8c0:     	ldr	x2, [x8, #0xb10]
10083b8c4:     	mov	x0, x22
10083b8c8:     	mov	w3, #0x18               ; =24
10083b8cc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10083b8d0:     	mov	x23, x0
10083b8d4:     	str	x0, [x24, #0x70]
10083b8d8:     	ldr	x9, [x22, #0x38]
10083b8dc:     	add	x10, x23, #0x58
10083b8e0:     	ldr	x8, [x9, #0x8]
10083b8e4:     	str	x8, [x23, #0x88]
10083b8e8:     	str	x10, [x9, #0x8]
10083b8ec:     	cbz	x8, 0x10083b938 <_impl_backend$services$config_route_service$$$function__12_handle_get+0xfc>
10083b8f0:     	ldrb	w9, [x8, #0x45]
10083b8f4:     	cmp	w9, #0x1
10083b8f8:     	b.eq	0x10083b918 <_impl_backend$services$config_route_service$$$function__12_handle_get+0xdc>
10083b8fc:     	ldr	x9, [x8, #0x38]
10083b900:     	ldr	x10, [x8, #0x20]
10083b904:     	ldrsw	x11, [x10, #0xa8]
10083b908:     	add	x10, x10, x11, lsl #1
10083b90c:     	add	x10, x10, #0xb8
10083b910:     	cmp	x9, x10
10083b914:     	b.lo	0x10083b938 <_impl_backend$services$config_route_service$$$function__12_handle_get+0xfc>
10083b918:     	ldr	x9, [x23, #0x80]
10083b91c:     	cbz	x9, 0x10083b938 <_impl_backend$services$config_route_service$$$function__12_handle_get+0xfc>
10083b920:     	ldr	x8, [x8, #0x28]
10083b924:     	str	x8, [x9, #0x10]
10083b928:     	cbz	x8, 0x10083b938 <_impl_backend$services$config_route_service$$$function__12_handle_get+0xfc>
10083b92c:     	ldr	x9, [x8]
10083b930:     	add	x9, x9, #0x1
10083b934:     	str	x9, [x8]
10083b938:     	str	wzr, [x23, #0x40]
10083b93c:     	ldr	x8, [x23]
10083b940:     	add	x8, x8, #0x1
10083b944:     	str	x8, [x23]
10083b948:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083b94c:     	ldr	x1, [x8]
10083b950:     	mov	x0, x19
10083b954:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10083b958:     	cmp	w0, #0x1
10083b95c:     	b.eq	0x10083b980 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x144>
10083b960:     	cmn	w0, #0x1
10083b964:     	b.ne	0x10083ba00 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x1c4>
10083b968:     	ldr	q0, [x22, #0x60]
10083b96c:     	str	q0, [sp, #0x20]
10083b970:     	ldr	x24, [x22, #0x70]
10083b974:     	str	xzr, [x22, #0x70]
10083b978:     	mov	w1, #0x79               ; =121
10083b97c:     	b	0x10083bce8 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x4ac>
10083b980:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083b984:     	ldr	x2, [x8, #0x8]
10083b988:     	mov	x0, x22
10083b98c:     	mov	x1, x21
10083b990:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083b994:     	cbz	x0, 0x10083bbe4 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x3a8>
10083b998:     	mov	x25, x0
10083b99c:     	mov	w24, #0x7a              ; =122
10083b9a0:     	str	w24, [x23, #0x28]
10083b9a4:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083b9a8:     	ldr	x2, [x8, #0x10]
10083b9ac:     	mov	x0, x22
10083b9b0:     	mov	x1, x21
10083b9b4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10083b9b8:     	cbz	x0, 0x10083bb74 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x338>
10083b9bc:     	mov	x26, x0
10083b9c0:     	str	w24, [x23, #0x28]
10083b9c4:     	mov	x0, x22
10083b9c8:     	mov	x1, x25
10083b9cc:     	mov	x2, x26
10083b9d0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10083b9d4:     	mov	x24, x0
10083b9d8:     	ldr	x8, [x25]
10083b9dc:     	subs	x8, x8, #0x1
10083b9e0:     	str	x8, [x25]
10083b9e4:     	b.eq	0x10083bbb0 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x374>
10083b9e8:     	ldr	x8, [x26]
10083b9ec:     	subs	x8, x8, #0x1
10083b9f0:     	str	x8, [x26]
10083b9f4:     	b.eq	0x10083bbd0 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x394>
10083b9f8:     	cbnz	x24, 0x10083bc6c <_impl_backend$services$config_route_service$$$function__12_handle_get+0x430>
10083b9fc:     	b	0x10083bbe4 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x3a8>
10083ba00:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083ba04:     	ldr	x1, [x8, #0x18]
10083ba08:     	mov	x0, x19
10083ba0c:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10083ba10:     	cmp	w0, #0x1
10083ba14:     	b.eq	0x10083ba38 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x1fc>
10083ba18:     	cmn	w0, #0x1
10083ba1c:     	b.ne	0x10083bab8 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x27c>
10083ba20:     	ldr	q0, [x22, #0x60]
10083ba24:     	str	q0, [sp, #0x20]
10083ba28:     	ldr	x24, [x22, #0x70]
10083ba2c:     	str	xzr, [x22, #0x70]
10083ba30:     	mov	w1, #0x7c               ; =124
10083ba34:     	b	0x10083bce8 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x4ac>
10083ba38:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083ba3c:     	ldr	x2, [x8, #0x8]
10083ba40:     	mov	x0, x22
10083ba44:     	mov	x1, x21
10083ba48:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083ba4c:     	cbz	x0, 0x10083bcd4 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x498>
10083ba50:     	mov	x25, x0
10083ba54:     	mov	w24, #0x7d              ; =125
10083ba58:     	str	w24, [x23, #0x28]
10083ba5c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083ba60:     	ldr	x2, [x8, #0x20]
10083ba64:     	mov	x0, x22
10083ba68:     	mov	x1, x21
10083ba6c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10083ba70:     	cbz	x0, 0x10083bbfc <_impl_backend$services$config_route_service$$$function__12_handle_get+0x3c0>
10083ba74:     	mov	x26, x0
10083ba78:     	str	w24, [x23, #0x28]
10083ba7c:     	mov	x0, x22
10083ba80:     	mov	x1, x25
10083ba84:     	mov	x2, x26
10083ba88:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10083ba8c:     	mov	x24, x0
10083ba90:     	ldr	x8, [x25]
10083ba94:     	subs	x8, x8, #0x1
10083ba98:     	str	x8, [x25]
10083ba9c:     	b.eq	0x10083bc38 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x3fc>
10083baa0:     	ldr	x8, [x26]
10083baa4:     	subs	x8, x8, #0x1
10083baa8:     	str	x8, [x26]
10083baac:     	b.eq	0x10083bc58 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x41c>
10083bab0:     	cbnz	x24, 0x10083bc6c <_impl_backend$services$config_route_service$$$function__12_handle_get+0x430>
10083bab4:     	b	0x10083bcd4 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x498>
10083bab8:     	ldr	x8, [x22, #0x38]
10083babc:     	ldr	x9, [x8, #0x8]
10083bac0:     	ldp	x22, x9, [x9, #0x28]
10083bac4:     	str	x9, [x8, #0x8]
10083bac8:     	mov	w8, #-0x1               ; =-1
10083bacc:     	str	w8, [x22, #0x40]
10083bad0:     	ldr	x0, [x22, #0x10]
10083bad4:     	cbz	x0, 0x10083baf8 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x2bc>
10083bad8:     	str	xzr, [x22, #0x10]
10083badc:     	ldr	x8, [x0]
10083bae0:     	subs	x8, x8, #0x1
10083bae4:     	str	x8, [x0]
10083bae8:     	b.ne	0x10083baf8 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x2bc>
10083baec:     	ldr	x8, [x0, #0x8]
10083baf0:     	ldr	x8, [x8, #0x30]
10083baf4:     	blr	x8
10083baf8:     	ldr	x8, [x22]
10083bafc:     	subs	x8, x8, #0x1
10083bb00:     	str	x8, [x22]
10083bb04:     	b.ne	0x10083bb18 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x2dc>
10083bb08:     	ldr	x8, [x22, #0x8]
10083bb0c:     	ldr	x8, [x8, #0x30]
10083bb10:     	mov	x0, x22
10083bb14:     	blr	x8
10083bb18:     	str	xzr, [x22, #0x88]
10083bb1c:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083bb20:     	ldr	x24, [x24, #0x388]
10083bb24:     	ldr	x8, [x24]
10083bb28:     	add	x8, x8, #0x1
10083bb2c:     	str	x8, [x24]
10083bb30:     	ldr	x8, [x21]
10083bb34:     	subs	x8, x8, #0x1
10083bb38:     	str	x8, [x21]
10083bb3c:     	b.ne	0x10083bb50 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x314>
10083bb40:     	ldr	x8, [x21, #0x8]
10083bb44:     	ldr	x8, [x8, #0x30]
10083bb48:     	mov	x0, x21
10083bb4c:     	blr	x8
10083bb50:     	ldr	x8, [x20]
10083bb54:     	subs	x8, x8, #0x1
10083bb58:     	str	x8, [x20]
10083bb5c:     	b.ne	0x10083bf04 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x6c8>
10083bb60:     	ldr	x8, [x20, #0x8]
10083bb64:     	ldr	x8, [x8, #0x30]
10083bb68:     	mov	x0, x20
10083bb6c:     	blr	x8
10083bb70:     	b	0x10083bf04 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x6c8>
10083bb74:     	ldr	q0, [x22, #0x60]
10083bb78:     	str	q0, [sp, #0x20]
10083bb7c:     	ldr	x24, [x22, #0x70]
10083bb80:     	stp	xzr, xzr, [x22, #0x68]
10083bb84:     	str	xzr, [x22, #0x60]
10083bb88:     	ldr	x8, [x25]
10083bb8c:     	subs	x8, x8, #0x1
10083bb90:     	str	x8, [x25]
10083bb94:     	b.ne	0x10083bba8 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x36c>
10083bb98:     	ldr	x8, [x25, #0x8]
10083bb9c:     	ldr	x8, [x8, #0x30]
10083bba0:     	mov	x0, x25
10083bba4:     	blr	x8
10083bba8:     	mov	w1, #0x7a               ; =122
10083bbac:     	b	0x10083bcec <_impl_backend$services$config_route_service$$$function__12_handle_get+0x4b0>
10083bbb0:     	ldr	x8, [x25, #0x8]
10083bbb4:     	ldr	x8, [x8, #0x30]
10083bbb8:     	mov	x0, x25
10083bbbc:     	blr	x8
10083bbc0:     	ldr	x8, [x26]
10083bbc4:     	subs	x8, x8, #0x1
10083bbc8:     	str	x8, [x26]
10083bbcc:     	b.ne	0x10083b9f8 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x1bc>
10083bbd0:     	ldr	x8, [x26, #0x8]
10083bbd4:     	ldr	x8, [x8, #0x30]
10083bbd8:     	mov	x0, x26
10083bbdc:     	blr	x8
10083bbe0:     	cbnz	x24, 0x10083bc6c <_impl_backend$services$config_route_service$$$function__12_handle_get+0x430>
10083bbe4:     	ldr	q0, [x22, #0x60]
10083bbe8:     	str	q0, [sp, #0x20]
10083bbec:     	ldr	x24, [x22, #0x70]
10083bbf0:     	str	xzr, [x22, #0x70]
10083bbf4:     	mov	w1, #0x7a               ; =122
10083bbf8:     	b	0x10083bce8 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x4ac>
10083bbfc:     	ldr	q0, [x22, #0x60]
10083bc00:     	str	q0, [sp, #0x20]
10083bc04:     	ldr	x24, [x22, #0x70]
10083bc08:     	stp	xzr, xzr, [x22, #0x68]
10083bc0c:     	str	xzr, [x22, #0x60]
10083bc10:     	ldr	x8, [x25]
10083bc14:     	subs	x8, x8, #0x1
10083bc18:     	str	x8, [x25]
10083bc1c:     	b.ne	0x10083bc30 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x3f4>
10083bc20:     	ldr	x8, [x25, #0x8]
10083bc24:     	ldr	x8, [x8, #0x30]
10083bc28:     	mov	x0, x25
10083bc2c:     	blr	x8
10083bc30:     	mov	w1, #0x7d               ; =125
10083bc34:     	b	0x10083bcec <_impl_backend$services$config_route_service$$$function__12_handle_get+0x4b0>
10083bc38:     	ldr	x8, [x25, #0x8]
10083bc3c:     	ldr	x8, [x8, #0x30]
10083bc40:     	mov	x0, x25
10083bc44:     	blr	x8
10083bc48:     	ldr	x8, [x26]
10083bc4c:     	subs	x8, x8, #0x1
10083bc50:     	str	x8, [x26]
10083bc54:     	b.ne	0x10083bab0 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x274>
10083bc58:     	ldr	x8, [x26, #0x8]
10083bc5c:     	ldr	x8, [x8, #0x30]
10083bc60:     	mov	x0, x26
10083bc64:     	blr	x8
10083bc68:     	cbz	x24, 0x10083bcd4 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x498>
10083bc6c:     	ldr	x8, [x22, #0x38]
10083bc70:     	ldr	x9, [x8, #0x8]
10083bc74:     	ldp	x22, x9, [x9, #0x28]
10083bc78:     	str	x9, [x8, #0x8]
10083bc7c:     	mov	w8, #-0x1               ; =-1
10083bc80:     	str	w8, [x22, #0x40]
10083bc84:     	ldr	x0, [x22, #0x10]
10083bc88:     	cbz	x0, 0x10083bcac <_impl_backend$services$config_route_service$$$function__12_handle_get+0x470>
10083bc8c:     	str	xzr, [x22, #0x10]
10083bc90:     	ldr	x8, [x0]
10083bc94:     	subs	x8, x8, #0x1
10083bc98:     	str	x8, [x0]
10083bc9c:     	b.ne	0x10083bcac <_impl_backend$services$config_route_service$$$function__12_handle_get+0x470>
10083bca0:     	ldr	x8, [x0, #0x8]
10083bca4:     	ldr	x8, [x8, #0x30]
10083bca8:     	blr	x8
10083bcac:     	ldr	x8, [x22]
10083bcb0:     	subs	x8, x8, #0x1
10083bcb4:     	str	x8, [x22]
10083bcb8:     	b.eq	0x10083bf48 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x70c>
10083bcbc:     	str	xzr, [x22, #0x88]
10083bcc0:     	ldr	x8, [x21]
10083bcc4:     	subs	x8, x8, #0x1
10083bcc8:     	str	x8, [x21]
10083bccc:     	b.ne	0x10083bb50 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x314>
10083bcd0:     	b	0x10083bb40 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x304>
10083bcd4:     	ldr	q0, [x22, #0x60]
10083bcd8:     	str	q0, [sp, #0x20]
10083bcdc:     	ldr	x24, [x22, #0x70]
10083bce0:     	str	xzr, [x22, #0x70]
10083bce4:     	mov	w1, #0x7d               ; =125
10083bce8:     	stp	xzr, xzr, [x22, #0x60]
10083bcec:     	cbz	x24, 0x10083bd28 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x4ec>
10083bcf0:     	ldr	x8, [x24, #0x18]
10083bcf4:     	cmp	x8, x23
10083bcf8:     	b.eq	0x10083bd38 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x4fc>
10083bcfc:     	mov	x0, x23
10083bd00:     	bl	0x102443930 <_MAKE_TRACEBACK>
10083bd04:     	mov	x25, x0
10083bd08:     	str	x24, [x0, #0x10]
10083bd0c:     	ldr	x8, [x24]
10083bd10:     	cbnz	x8, 0x10083bd3c <_impl_backend$services$config_route_service$$$function__12_handle_get+0x500>
10083bd14:     	ldr	x8, [x24, #0x8]
10083bd18:     	ldr	x8, [x8, #0x30]
10083bd1c:     	mov	x0, x24
10083bd20:     	blr	x8
10083bd24:     	b	0x10083bd3c <_impl_backend$services$config_route_service$$$function__12_handle_get+0x500>
10083bd28:     	mov	x0, x23
10083bd2c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10083bd30:     	mov	x25, x0
10083bd34:     	b	0x10083bd3c <_impl_backend$services$config_route_service$$$function__12_handle_get+0x500>
10083bd38:     	mov	x25, x24
10083bd3c:     	stp	x20, x19, [sp, #0x8]
10083bd40:     	str	x21, [sp]
10083bd44:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10083bd48:     	add	x1, x1, #0x97d
10083bd4c:     	mov	x0, x23
10083bd50:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10083bd54:     	ldr	x0, [x27, #0xe58]
10083bd58:     	cmp	x23, x0
10083bd5c:     	b.ne	0x10083bd80 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x544>
10083bd60:     	ldr	x8, [x0]
10083bd64:     	subs	x8, x8, #0x1
10083bd68:     	str	x8, [x0]
10083bd6c:     	b.ne	0x10083bd7c <_impl_backend$services$config_route_service$$$function__12_handle_get+0x540>
10083bd70:     	ldr	x8, [x0, #0x8]
10083bd74:     	ldr	x8, [x8, #0x30]
10083bd78:     	blr	x8
10083bd7c:     	str	xzr, [x27, #0xe58]
10083bd80:     	ldr	x8, [x22, #0x38]
10083bd84:     	ldr	x9, [x8, #0x8]
10083bd88:     	ldp	x23, x9, [x9, #0x28]
10083bd8c:     	str	x9, [x8, #0x8]
10083bd90:     	mov	w8, #-0x1               ; =-1
10083bd94:     	str	w8, [x23, #0x40]
10083bd98:     	ldr	x0, [x23, #0x10]
10083bd9c:     	cbz	x0, 0x10083bdb4 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x578>
10083bda0:     	str	xzr, [x23, #0x10]
10083bda4:     	ldr	x8, [x0]
10083bda8:     	subs	x8, x8, #0x1
10083bdac:     	str	x8, [x0]
10083bdb0:     	b.eq	0x10083be14 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x5d8>
10083bdb4:     	ldr	x8, [x23]
10083bdb8:     	subs	x8, x8, #0x1
10083bdbc:     	str	x8, [x23]
10083bdc0:     	b.eq	0x10083be30 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x5f4>
10083bdc4:     	str	xzr, [x23, #0x88]
10083bdc8:     	ldr	x8, [x21]
10083bdcc:     	subs	x8, x8, #0x1
10083bdd0:     	str	x8, [x21]
10083bdd4:     	b.eq	0x10083be54 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x618>
10083bdd8:     	ldr	x8, [x20]
10083bddc:     	subs	x8, x8, #0x1
10083bde0:     	str	x8, [x20]
10083bde4:     	b.eq	0x10083be74 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x638>
10083bde8:     	ldr	x8, [x19]
10083bdec:     	subs	x8, x8, #0x1
10083bdf0:     	str	x8, [x19]
10083bdf4:     	b.eq	0x10083be94 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x658>
10083bdf8:     	ldp	x0, x20, [x22, #0x60]
10083bdfc:     	ldr	x19, [x22, #0x70]
10083be00:     	ldr	q0, [sp, #0x20]
10083be04:     	str	q0, [x22, #0x60]
10083be08:     	str	x25, [x22, #0x70]
10083be0c:     	cbnz	x0, 0x10083bebc <_impl_backend$services$config_route_service$$$function__12_handle_get+0x680>
10083be10:     	b	0x10083bed8 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x69c>
10083be14:     	ldr	x8, [x0, #0x8]
10083be18:     	ldr	x8, [x8, #0x30]
10083be1c:     	blr	x8
10083be20:     	ldr	x8, [x23]
10083be24:     	subs	x8, x8, #0x1
10083be28:     	str	x8, [x23]
10083be2c:     	b.ne	0x10083bdc4 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x588>
10083be30:     	ldr	x8, [x23, #0x8]
10083be34:     	ldr	x8, [x8, #0x30]
10083be38:     	mov	x0, x23
10083be3c:     	blr	x8
10083be40:     	str	xzr, [x23, #0x88]
10083be44:     	ldr	x8, [x21]
10083be48:     	subs	x8, x8, #0x1
10083be4c:     	str	x8, [x21]
10083be50:     	b.ne	0x10083bdd8 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x59c>
10083be54:     	ldr	x8, [x21, #0x8]
10083be58:     	ldr	x8, [x8, #0x30]
10083be5c:     	mov	x0, x21
10083be60:     	blr	x8
10083be64:     	ldr	x8, [x20]
10083be68:     	subs	x8, x8, #0x1
10083be6c:     	str	x8, [x20]
10083be70:     	b.ne	0x10083bde8 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x5ac>
10083be74:     	ldr	x8, [x20, #0x8]
10083be78:     	ldr	x8, [x8, #0x30]
10083be7c:     	mov	x0, x20
10083be80:     	blr	x8
10083be84:     	ldr	x8, [x19]
10083be88:     	subs	x8, x8, #0x1
10083be8c:     	str	x8, [x19]
10083be90:     	b.ne	0x10083bdf8 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x5bc>
10083be94:     	ldr	x8, [x19, #0x8]
10083be98:     	ldr	x8, [x8, #0x30]
10083be9c:     	mov	x0, x19
10083bea0:     	blr	x8
10083bea4:     	ldp	x0, x20, [x22, #0x60]
10083bea8:     	ldr	x19, [x22, #0x70]
10083beac:     	ldr	q0, [sp, #0x20]
10083beb0:     	str	q0, [x22, #0x60]
10083beb4:     	str	x25, [x22, #0x70]
10083beb8:     	cbz	x0, 0x10083bed8 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x69c>
10083bebc:     	ldr	x8, [x0]
10083bec0:     	subs	x8, x8, #0x1
10083bec4:     	str	x8, [x0]
10083bec8:     	b.ne	0x10083bed8 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x69c>
10083becc:     	ldr	x8, [x0, #0x8]
10083bed0:     	ldr	x8, [x8, #0x30]
10083bed4:     	blr	x8
10083bed8:     	cbz	x20, 0x10083befc <_impl_backend$services$config_route_service$$$function__12_handle_get+0x6c0>
10083bedc:     	ldr	x8, [x20]
10083bee0:     	subs	x8, x8, #0x1
10083bee4:     	str	x8, [x20]
10083bee8:     	b.ne	0x10083befc <_impl_backend$services$config_route_service$$$function__12_handle_get+0x6c0>
10083beec:     	ldr	x8, [x20, #0x8]
10083bef0:     	ldr	x8, [x8, #0x30]
10083bef4:     	mov	x0, x20
10083bef8:     	blr	x8
10083befc:     	mov	x24, #0x0               ; =0
10083bf00:     	cbz	x19, 0x10083bf24 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x6e8>
10083bf04:     	ldr	x8, [x19]
10083bf08:     	subs	x8, x8, #0x1
10083bf0c:     	str	x8, [x19]
10083bf10:     	b.ne	0x10083bf24 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x6e8>
10083bf14:     	ldr	x8, [x19, #0x8]
10083bf18:     	ldr	x8, [x8, #0x30]
10083bf1c:     	mov	x0, x19
10083bf20:     	blr	x8
10083bf24:     	mov	x0, x24
10083bf28:     	ldp	x29, x30, [sp, #0x80]
10083bf2c:     	ldp	x20, x19, [sp, #0x70]
10083bf30:     	ldp	x22, x21, [sp, #0x60]
10083bf34:     	ldp	x24, x23, [sp, #0x50]
10083bf38:     	ldp	x26, x25, [sp, #0x40]
10083bf3c:     	ldp	x28, x27, [sp, #0x30]
10083bf40:     	add	sp, sp, #0x90
10083bf44:     	ret
10083bf48:     	ldr	x8, [x22, #0x8]
10083bf4c:     	ldr	x8, [x8, #0x30]
10083bf50:     	mov	x0, x22
10083bf54:     	blr	x8
10083bf58:     	str	xzr, [x22, #0x88]
10083bf5c:     	ldr	x8, [x21]
10083bf60:     	subs	x8, x8, #0x1
10083bf64:     	str	x8, [x21]
10083bf68:     	b.ne	0x10083bb50 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x314>
10083bf6c:     	b	0x10083bb40 <_impl_backend$services$config_route_service$$$function__12_handle_get+0x304>

000000010083bf70 <_impl_backend$services$config_route_service$$$function__13_handle_post>:
10083bf70:     	sub	sp, sp, #0x170
10083bf74:     	stp	x28, x27, [sp, #0x110]
10083bf78:     	stp	x26, x25, [sp, #0x120]
10083bf7c:     	stp	x24, x23, [sp, #0x130]
10083bf80:     	stp	x22, x21, [sp, #0x140]
10083bf84:     	stp	x20, x19, [sp, #0x150]
10083bf88:     	stp	x29, x30, [sp, #0x160]
10083bf8c:     	add	x29, sp, #0x160
10083bf90:     	mov	x23, x0
10083bf94:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083bf98:     	ldr	x8, [x8, #0x10]
10083bf9c:     	ldr	x8, [x8]
10083bfa0:     	stur	x8, [x29, #-0x60]
10083bfa4:     	ldp	x22, x21, [x2]
10083bfa8:     	ldp	x20, x19, [x2, #0x10]
10083bfac:     	stp	xzr, xzr, [x29, #-0xa0]
10083bfb0:     	stur	xzr, [x29, #-0x90]
10083bfb4:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083bfb8:     	ldr	x24, [x8, #0xe60]
10083bfbc:     	str	x21, [sp, #0x58]
10083bfc0:     	cbz	x24, 0x10083c000 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x90>
10083bfc4:     	ldr	x8, [x24]
10083bfc8:     	cmp	x8, #0x2
10083bfcc:     	b.lt	0x10083bfdc <_impl_backend$services$config_route_service$$$function__13_handle_post+0x6c>
10083bfd0:     	sub	x8, x8, #0x1
10083bfd4:     	str	x8, [x24]
10083bfd8:     	b	0x10083c000 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x90>
10083bfdc:     	ldr	x9, [x24, #0x10]
10083bfe0:     	cbz	x9, 0x10083c028 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xb8>
10083bfe4:     	subs	x8, x8, #0x1
10083bfe8:     	str	x8, [x24]
10083bfec:     	b.ne	0x10083c000 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x90>
10083bff0:     	ldr	x8, [x24, #0x8]
10083bff4:     	ldr	x8, [x8, #0x30]
10083bff8:     	mov	x0, x24
10083bffc:     	blr	x8
10083c000:     	adrp	x21, 0x102605000 <__MergedGlobals.78+0xd8>
10083c004:     	add	x21, x21, #0xdf0
10083c008:     	ldr	x1, [x21]
10083c00c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10083c010:     	ldr	x2, [x8, #0xb10]
10083c014:     	mov	x0, x23
10083c018:     	mov	w3, #0x40               ; =64
10083c01c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10083c020:     	mov	x24, x0
10083c024:     	str	x0, [x21, #0x70]
10083c028:     	ldr	x9, [x23, #0x38]
10083c02c:     	add	x10, x24, #0x58
10083c030:     	ldr	x8, [x9, #0x8]
10083c034:     	str	x8, [x24, #0x88]
10083c038:     	str	x10, [x9, #0x8]
10083c03c:     	cbz	x8, 0x10083c088 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x118>
10083c040:     	ldrb	w9, [x8, #0x45]
10083c044:     	cmp	w9, #0x1
10083c048:     	b.eq	0x10083c068 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xf8>
10083c04c:     	ldr	x9, [x8, #0x38]
10083c050:     	ldr	x10, [x8, #0x20]
10083c054:     	ldrsw	x11, [x10, #0xa8]
10083c058:     	add	x10, x10, x11, lsl #1
10083c05c:     	add	x10, x10, #0xb8
10083c060:     	cmp	x9, x10
10083c064:     	b.lo	0x10083c088 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x118>
10083c068:     	ldr	x9, [x24, #0x80]
10083c06c:     	cbz	x9, 0x10083c088 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x118>
10083c070:     	ldr	x8, [x8, #0x28]
10083c074:     	str	x8, [x9, #0x10]
10083c078:     	cbz	x8, 0x10083c088 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x118>
10083c07c:     	ldr	x9, [x8]
10083c080:     	add	x9, x9, #0x1
10083c084:     	str	x9, [x8]
10083c088:     	str	wzr, [x24, #0x40]
10083c08c:     	ldr	x8, [x24]
10083c090:     	add	x8, x8, #0x1
10083c094:     	str	x8, [x24]
10083c098:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083c09c:     	ldr	x1, [x8]
10083c0a0:     	mov	x0, x20
10083c0a4:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10083c0a8:     	cmp	w0, #0x1
10083c0ac:     	b.eq	0x10083c0e8 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x178>
10083c0b0:     	cmn	w0, #0x1
10083c0b4:     	b.ne	0x10083c158 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1e8>
10083c0b8:     	mov	x26, #0x0               ; =0
10083c0bc:     	mov	x27, #0x0               ; =0
10083c0c0:     	mov	x25, #0x0               ; =0
10083c0c4:     	ldr	q0, [x23, #0x60]
10083c0c8:     	stur	q0, [x29, #-0xa0]
10083c0cc:     	ldr	x8, [x23, #0x70]
10083c0d0:     	stur	x8, [x29, #-0x90]
10083c0d4:     	stp	xzr, xzr, [x23, #0x68]
10083c0d8:     	str	xzr, [x23, #0x60]
10083c0dc:     	mov	w28, #0x1               ; =1
10083c0e0:     	mov	w1, #0x82               ; =130
10083c0e4:     	b	0x10083c218 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x2a8>
10083c0e8:     	mov	w8, #0x83               ; =131
10083c0ec:     	str	w8, [x24, #0x28]
10083c0f0:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083c0f4:     	ldr	x2, [x8, #0x28]
10083c0f8:     	mov	x0, x23
10083c0fc:     	mov	x1, x22
10083c100:     	mov	x3, x19
10083c104:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10083c108:     	cbnz	x0, 0x10083c66c <_impl_backend$services$config_route_service$$$function__13_handle_post+0x6fc>
10083c10c:     	ldr	q0, [x23, #0x60]
10083c110:     	stur	q0, [x29, #-0xa0]
10083c114:     	ldr	x8, [x23, #0x70]
10083c118:     	stur	x8, [x29, #-0x90]
10083c11c:     	stp	xzr, xzr, [x23, #0x68]
10083c120:     	str	xzr, [x23, #0x60]
10083c124:     	stur	x8, [x29, #-0x70]
10083c128:     	ldur	q0, [x29, #-0xa0]
10083c12c:     	stur	q0, [x29, #-0x80]
10083c130:     	mov	x26, #0x0               ; =0
10083c134:     	mov	x27, #0x0               ; =0
10083c138:     	mov	x25, #0x0               ; =0
10083c13c:     	ldur	q0, [x29, #-0x80]
10083c140:     	stur	q0, [x29, #-0xa0]
10083c144:     	ldur	x8, [x29, #-0x70]
10083c148:     	stur	x8, [x29, #-0x90]
10083c14c:     	mov	w28, #0x1               ; =1
10083c150:     	mov	w1, #0x83               ; =131
10083c154:     	b	0x10083c218 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x2a8>
10083c158:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083c15c:     	ldr	x1, [x8, #0x18]
10083c160:     	mov	x0, x20
10083c164:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10083c168:     	cmp	w0, #0x1
10083c16c:     	ldr	x21, [sp, #0x58]
10083c170:     	b.eq	0x10083c1ac <_impl_backend$services$config_route_service$$$function__13_handle_post+0x23c>
10083c174:     	cmn	w0, #0x1
10083c178:     	b.ne	0x10083c56c <_impl_backend$services$config_route_service$$$function__13_handle_post+0x5fc>
10083c17c:     	mov	x26, #0x0               ; =0
10083c180:     	mov	x27, #0x0               ; =0
10083c184:     	mov	x25, #0x0               ; =0
10083c188:     	ldr	q0, [x23, #0x60]
10083c18c:     	stur	q0, [x29, #-0xa0]
10083c190:     	ldr	x8, [x23, #0x70]
10083c194:     	stur	x8, [x29, #-0x90]
10083c198:     	stp	xzr, xzr, [x23, #0x68]
10083c19c:     	str	xzr, [x23, #0x60]
10083c1a0:     	mov	w28, #0x1               ; =1
10083c1a4:     	mov	w1, #0x89               ; =137
10083c1a8:     	b	0x10083c218 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x2a8>
10083c1ac:     	mov	w8, #0x8a               ; =138
10083c1b0:     	str	w8, [x24, #0x28]
10083c1b4:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083c1b8:     	ldr	x2, [x8, #0x28]
10083c1bc:     	mov	x0, x23
10083c1c0:     	mov	x1, x22
10083c1c4:     	mov	x3, x19
10083c1c8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10083c1cc:     	cbnz	x0, 0x10083c718 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x7a8>
10083c1d0:     	ldr	q0, [x23, #0x60]
10083c1d4:     	stur	q0, [x29, #-0xa0]
10083c1d8:     	ldr	x8, [x23, #0x70]
10083c1dc:     	stur	x8, [x29, #-0x90]
10083c1e0:     	stp	xzr, xzr, [x23, #0x68]
10083c1e4:     	str	xzr, [x23, #0x60]
10083c1e8:     	stur	x8, [x29, #-0x70]
10083c1ec:     	ldur	q0, [x29, #-0xa0]
10083c1f0:     	stur	q0, [x29, #-0x80]
10083c1f4:     	mov	x26, #0x0               ; =0
10083c1f8:     	mov	x27, #0x0               ; =0
10083c1fc:     	mov	x25, #0x0               ; =0
10083c200:     	ldur	q0, [x29, #-0x80]
10083c204:     	stur	q0, [x29, #-0xa0]
10083c208:     	ldur	x8, [x29, #-0x70]
10083c20c:     	stur	x8, [x29, #-0x90]
10083c210:     	mov	w28, #0x1               ; =1
10083c214:     	mov	w1, #0x8a               ; =138
10083c218:     	ldur	x21, [x29, #-0x90]
10083c21c:     	cbz	x21, 0x10083c250 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x2e0>
10083c220:     	ldr	x8, [x21, #0x18]
10083c224:     	cmp	x8, x24
10083c228:     	b.eq	0x10083c28c <_impl_backend$services$config_route_service$$$function__13_handle_post+0x31c>
10083c22c:     	mov	x0, x24
10083c230:     	bl	0x102443930 <_MAKE_TRACEBACK>
10083c234:     	str	x21, [x0, #0x10]
10083c238:     	ldr	x8, [x21]
10083c23c:     	add	x8, x8, #0x1
10083c240:     	str	x8, [x21]
10083c244:     	ldur	x8, [x29, #-0x90]
10083c248:     	cbnz	x8, 0x10083c260 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x2f0>
10083c24c:     	b	0x10083c288 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x318>
10083c250:     	mov	x0, x24
10083c254:     	bl	0x102443930 <_MAKE_TRACEBACK>
10083c258:     	ldur	x8, [x29, #-0x90]
10083c25c:     	cbz	x8, 0x10083c288 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x318>
10083c260:     	ldr	x9, [x8]
10083c264:     	subs	x9, x9, #0x1
10083c268:     	str	x9, [x8]
10083c26c:     	b.ne	0x10083c288 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x318>
10083c270:     	ldr	x9, [x8, #0x8]
10083c274:     	ldr	x9, [x9, #0x30]
10083c278:     	mov	x21, x0
10083c27c:     	mov	x0, x8
10083c280:     	blr	x9
10083c284:     	mov	x0, x21
10083c288:     	stur	x0, [x29, #-0x90]
10083c28c:     	stp	x26, xzr, [sp, #0x30]
10083c290:     	stp	x25, x27, [sp, #0x20]
10083c294:     	stp	x20, x19, [sp, #0x10]
10083c298:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10083c29c:     	add	x1, x1, #0xbd2
10083c2a0:     	ldr	x21, [sp, #0x58]
10083c2a4:     	stp	x22, x21, [sp]
10083c2a8:     	mov	x0, x24
10083c2ac:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10083c2b0:     	adrp	x9, 0x102605000 <__MergedGlobals.78+0xd8>
10083c2b4:     	ldr	x0, [x9, #0xe60]
10083c2b8:     	cmp	x24, x0
10083c2bc:     	b.ne	0x10083c2e4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x374>
10083c2c0:     	ldr	x8, [x0]
10083c2c4:     	subs	x8, x8, #0x1
10083c2c8:     	str	x8, [x0]
10083c2cc:     	b.ne	0x10083c2e0 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x370>
10083c2d0:     	ldr	x8, [x0, #0x8]
10083c2d4:     	ldr	x8, [x8, #0x30]
10083c2d8:     	blr	x8
10083c2dc:     	adrp	x9, 0x102605000 <__MergedGlobals.78+0xd8>
10083c2e0:     	str	xzr, [x9, #0xe60]
10083c2e4:     	ldr	x8, [x23, #0x38]
10083c2e8:     	ldr	x9, [x8, #0x8]
10083c2ec:     	ldp	x24, x9, [x9, #0x28]
10083c2f0:     	str	x9, [x8, #0x8]
10083c2f4:     	mov	w8, #-0x1               ; =-1
10083c2f8:     	str	w8, [x24, #0x40]
10083c2fc:     	ldr	x0, [x24, #0x10]
10083c300:     	cbz	x0, 0x10083c318 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x3a8>
10083c304:     	str	xzr, [x24, #0x10]
10083c308:     	ldr	x8, [x0]
10083c30c:     	subs	x8, x8, #0x1
10083c310:     	str	x8, [x0]
10083c314:     	b.eq	0x10083c390 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x420>
10083c318:     	ldr	x8, [x24]
10083c31c:     	subs	x8, x8, #0x1
10083c320:     	str	x8, [x24]
10083c324:     	b.ne	0x10083c338 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x3c8>
10083c328:     	ldr	x8, [x24, #0x8]
10083c32c:     	ldr	x8, [x8, #0x30]
10083c330:     	mov	x0, x24
10083c334:     	blr	x8
10083c338:     	str	xzr, [x24, #0x88]
10083c33c:     	ldur	q0, [x29, #-0xa0]
10083c340:     	str	q0, [sp, #0x60]
10083c344:     	ldur	x8, [x29, #-0x90]
10083c348:     	str	x8, [sp, #0x70]
10083c34c:     	stp	xzr, xzr, [x29, #-0xa0]
10083c350:     	stur	xzr, [x29, #-0x90]
10083c354:     	cbz	x25, 0x10083c368 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x3f8>
10083c358:     	ldr	x8, [x25]
10083c35c:     	subs	x8, x8, #0x1
10083c360:     	str	x8, [x25]
10083c364:     	b.eq	0x10083c3b0 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x440>
10083c368:     	tbnz	w28, #0x0, 0x10083c3c4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x454>
10083c36c:     	ldr	x8, [x27]
10083c370:     	subs	x8, x8, #0x1
10083c374:     	str	x8, [x27]
10083c378:     	b.ne	0x10083c3c4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x454>
10083c37c:     	ldr	x8, [x27, #0x8]
10083c380:     	ldr	x8, [x8, #0x30]
10083c384:     	mov	x0, x27
10083c388:     	blr	x8
10083c38c:     	b	0x10083c3c4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x454>
10083c390:     	ldr	x8, [x0, #0x8]
10083c394:     	ldr	x8, [x8, #0x30]
10083c398:     	blr	x8
10083c39c:     	ldr	x8, [x24]
10083c3a0:     	subs	x8, x8, #0x1
10083c3a4:     	str	x8, [x24]
10083c3a8:     	b.ne	0x10083c338 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x3c8>
10083c3ac:     	b	0x10083c328 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x3b8>
10083c3b0:     	ldr	x8, [x25, #0x8]
10083c3b4:     	ldr	x8, [x8, #0x30]
10083c3b8:     	mov	x0, x25
10083c3bc:     	blr	x8
10083c3c0:     	tbz	w28, #0x0, 0x10083c36c <_impl_backend$services$config_route_service$$$function__13_handle_post+0x3fc>
10083c3c4:     	cbz	x26, 0x10083c3e8 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x478>
10083c3c8:     	ldr	x8, [x26]
10083c3cc:     	subs	x8, x8, #0x1
10083c3d0:     	str	x8, [x26]
10083c3d4:     	b.ne	0x10083c3e8 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x478>
10083c3d8:     	ldr	x8, [x26, #0x8]
10083c3dc:     	ldr	x8, [x8, #0x30]
10083c3e0:     	mov	x0, x26
10083c3e4:     	blr	x8
10083c3e8:     	ldr	q0, [sp, #0x60]
10083c3ec:     	stur	q0, [x29, #-0xa0]
10083c3f0:     	ldr	x8, [sp, #0x70]
10083c3f4:     	stur	x8, [x29, #-0x90]
10083c3f8:     	ldr	x8, [x22]
10083c3fc:     	subs	x8, x8, #0x1
10083c400:     	str	x8, [x22]
10083c404:     	b.eq	0x10083c4f8 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x588>
10083c408:     	ldr	x8, [x21]
10083c40c:     	subs	x8, x8, #0x1
10083c410:     	str	x8, [x21]
10083c414:     	b.eq	0x10083c518 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x5a8>
10083c418:     	ldr	x8, [x20]
10083c41c:     	subs	x8, x8, #0x1
10083c420:     	str	x8, [x20]
10083c424:     	b.eq	0x10083c538 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x5c8>
10083c428:     	ldr	x8, [x19]
10083c42c:     	subs	x8, x8, #0x1
10083c430:     	str	x8, [x19]
10083c434:     	b.eq	0x10083c558 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x5e8>
10083c438:     	ldur	x8, [x29, #-0x90]
10083c43c:     	ldp	x0, x20, [x23, #0x60]
10083c440:     	ldr	x19, [x23, #0x70]
10083c444:     	ldur	q0, [x29, #-0xa0]
10083c448:     	str	q0, [x23, #0x60]
10083c44c:     	str	x8, [x23, #0x70]
10083c450:     	cbz	x0, 0x10083c470 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x500>
10083c454:     	ldr	x8, [x0]
10083c458:     	subs	x8, x8, #0x1
10083c45c:     	str	x8, [x0]
10083c460:     	b.ne	0x10083c470 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x500>
10083c464:     	ldr	x8, [x0, #0x8]
10083c468:     	ldr	x8, [x8, #0x30]
10083c46c:     	blr	x8
10083c470:     	cbz	x20, 0x10083c494 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x524>
10083c474:     	ldr	x8, [x20]
10083c478:     	subs	x8, x8, #0x1
10083c47c:     	str	x8, [x20]
10083c480:     	b.ne	0x10083c494 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x524>
10083c484:     	ldr	x8, [x20, #0x8]
10083c488:     	ldr	x8, [x8, #0x30]
10083c48c:     	mov	x0, x20
10083c490:     	blr	x8
10083c494:     	mov	x27, #0x0               ; =0
10083c498:     	cbz	x19, 0x10083c4bc <_impl_backend$services$config_route_service$$$function__13_handle_post+0x54c>
10083c49c:     	ldr	x8, [x19]
10083c4a0:     	subs	x8, x8, #0x1
10083c4a4:     	str	x8, [x19]
10083c4a8:     	b.ne	0x10083c4bc <_impl_backend$services$config_route_service$$$function__13_handle_post+0x54c>
10083c4ac:     	ldr	x8, [x19, #0x8]
10083c4b0:     	ldr	x8, [x8, #0x30]
10083c4b4:     	mov	x0, x19
10083c4b8:     	blr	x8
10083c4bc:     	ldur	x8, [x29, #-0x60]
10083c4c0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083c4c4:     	ldr	x9, [x9, #0x10]
10083c4c8:     	ldr	x9, [x9]
10083c4cc:     	cmp	x9, x8
10083c4d0:     	b.ne	0x10083d2f4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1384>
10083c4d4:     	mov	x0, x27
10083c4d8:     	ldp	x29, x30, [sp, #0x160]
10083c4dc:     	ldp	x20, x19, [sp, #0x150]
10083c4e0:     	ldp	x22, x21, [sp, #0x140]
10083c4e4:     	ldp	x24, x23, [sp, #0x130]
10083c4e8:     	ldp	x26, x25, [sp, #0x120]
10083c4ec:     	ldp	x28, x27, [sp, #0x110]
10083c4f0:     	add	sp, sp, #0x170
10083c4f4:     	ret
10083c4f8:     	ldr	x8, [x22, #0x8]
10083c4fc:     	ldr	x8, [x8, #0x30]
10083c500:     	mov	x0, x22
10083c504:     	blr	x8
10083c508:     	ldr	x8, [x21]
10083c50c:     	subs	x8, x8, #0x1
10083c510:     	str	x8, [x21]
10083c514:     	b.ne	0x10083c418 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x4a8>
10083c518:     	ldr	x8, [x21, #0x8]
10083c51c:     	ldr	x8, [x8, #0x30]
10083c520:     	mov	x0, x21
10083c524:     	blr	x8
10083c528:     	ldr	x8, [x20]
10083c52c:     	subs	x8, x8, #0x1
10083c530:     	str	x8, [x20]
10083c534:     	b.ne	0x10083c428 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x4b8>
10083c538:     	ldr	x8, [x20, #0x8]
10083c53c:     	ldr	x8, [x8, #0x30]
10083c540:     	mov	x0, x20
10083c544:     	blr	x8
10083c548:     	ldr	x8, [x19]
10083c54c:     	subs	x8, x8, #0x1
10083c550:     	str	x8, [x19]
10083c554:     	b.ne	0x10083c438 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x4c8>
10083c558:     	ldr	x8, [x19, #0x8]
10083c55c:     	ldr	x8, [x8, #0x30]
10083c560:     	mov	x0, x19
10083c564:     	blr	x8
10083c568:     	b	0x10083c438 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x4c8>
10083c56c:     	ldr	x8, [x23, #0x38]
10083c570:     	ldr	x9, [x8, #0x8]
10083c574:     	ldp	x23, x9, [x9, #0x28]
10083c578:     	str	x9, [x8, #0x8]
10083c57c:     	mov	w8, #-0x1               ; =-1
10083c580:     	str	w8, [x23, #0x40]
10083c584:     	ldr	x0, [x23, #0x10]
10083c588:     	cbz	x0, 0x10083c5ac <_impl_backend$services$config_route_service$$$function__13_handle_post+0x63c>
10083c58c:     	str	xzr, [x23, #0x10]
10083c590:     	ldr	x8, [x0]
10083c594:     	subs	x8, x8, #0x1
10083c598:     	str	x8, [x0]
10083c59c:     	b.ne	0x10083c5ac <_impl_backend$services$config_route_service$$$function__13_handle_post+0x63c>
10083c5a0:     	ldr	x8, [x0, #0x8]
10083c5a4:     	ldr	x8, [x8, #0x30]
10083c5a8:     	blr	x8
10083c5ac:     	ldr	x8, [x23]
10083c5b0:     	subs	x8, x8, #0x1
10083c5b4:     	str	x8, [x23]
10083c5b8:     	b.ne	0x10083c5cc <_impl_backend$services$config_route_service$$$function__13_handle_post+0x65c>
10083c5bc:     	ldr	x8, [x23, #0x8]
10083c5c0:     	ldr	x8, [x8, #0x30]
10083c5c4:     	mov	x0, x23
10083c5c8:     	blr	x8
10083c5cc:     	str	xzr, [x23, #0x88]
10083c5d0:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083c5d4:     	ldr	x27, [x27, #0x388]
10083c5d8:     	ldr	x8, [x27]
10083c5dc:     	add	x8, x8, #0x1
10083c5e0:     	str	x8, [x27]
10083c5e4:     	ldr	x8, [x22]
10083c5e8:     	subs	x8, x8, #0x1
10083c5ec:     	str	x8, [x22]
10083c5f0:     	b.eq	0x10083c618 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x6a8>
10083c5f4:     	ldr	x8, [x21]
10083c5f8:     	subs	x8, x8, #0x1
10083c5fc:     	str	x8, [x21]
10083c600:     	b.eq	0x10083c638 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x6c8>
10083c604:     	ldr	x8, [x20]
10083c608:     	subs	x8, x8, #0x1
10083c60c:     	str	x8, [x20]
10083c610:     	b.ne	0x10083c49c <_impl_backend$services$config_route_service$$$function__13_handle_post+0x52c>
10083c614:     	b	0x10083c658 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x6e8>
10083c618:     	ldr	x8, [x22, #0x8]
10083c61c:     	ldr	x8, [x8, #0x30]
10083c620:     	mov	x0, x22
10083c624:     	blr	x8
10083c628:     	ldr	x8, [x21]
10083c62c:     	subs	x8, x8, #0x1
10083c630:     	str	x8, [x21]
10083c634:     	b.ne	0x10083c604 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x694>
10083c638:     	ldr	x8, [x21, #0x8]
10083c63c:     	ldr	x8, [x8, #0x30]
10083c640:     	mov	x0, x21
10083c644:     	blr	x8
10083c648:     	ldr	x8, [x20]
10083c64c:     	subs	x8, x8, #0x1
10083c650:     	str	x8, [x20]
10083c654:     	b.ne	0x10083c49c <_impl_backend$services$config_route_service$$$function__13_handle_post+0x52c>
10083c658:     	ldr	x8, [x20, #0x8]
10083c65c:     	ldr	x8, [x8, #0x30]
10083c660:     	mov	x0, x20
10083c664:     	blr	x8
10083c668:     	b	0x10083c49c <_impl_backend$services$config_route_service$$$function__13_handle_post+0x52c>
10083c66c:     	mov	x25, x0
10083c670:     	bl	0x1024a0824 <_MAKE_UNPACK_ITERATOR>
10083c674:     	mov	x26, x0
10083c678:     	ldr	x8, [x25]
10083c67c:     	subs	x8, x8, #0x1
10083c680:     	str	x8, [x25]
10083c684:     	b.ne	0x10083c698 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x728>
10083c688:     	ldr	x8, [x25, #0x8]
10083c68c:     	ldr	x8, [x8, #0x30]
10083c690:     	mov	x0, x25
10083c694:     	blr	x8
10083c698:     	cbz	x26, 0x10083c10c <_impl_backend$services$config_route_service$$$function__13_handle_post+0x19c>
10083c69c:     	ldr	x8, [x26, #0x8]
10083c6a0:     	ldr	x8, [x8, #0xe0]
10083c6a4:     	mov	x0, x26
10083c6a8:     	blr	x8
10083c6ac:     	mov	x25, x0
10083c6b0:     	cbz	x0, 0x10083cc9c <_impl_backend$services$config_route_service$$$function__13_handle_post+0xd2c>
10083c6b4:     	ldr	x8, [x26, #0x8]
10083c6b8:     	ldr	x8, [x8, #0xe0]
10083c6bc:     	mov	x0, x26
10083c6c0:     	blr	x8
10083c6c4:     	ldr	x21, [sp, #0x58]
10083c6c8:     	cbz	x0, 0x10083ccb0 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xd40>
10083c6cc:     	mov	x27, x0
10083c6d0:     	sub	x1, x29, #0xa0
10083c6d4:     	mov	x0, x23
10083c6d8:     	mov	x2, x26
10083c6dc:     	bl	0x10083d608 <_UNPACK_ITERATOR_CHECK>
10083c6e0:     	tbz	w0, #0x0, 0x10083ccc4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xd54>
10083c6e4:     	ldr	x8, [x26]
10083c6e8:     	subs	x8, x8, #0x1
10083c6ec:     	str	x8, [x26]
10083c6f0:     	b.eq	0x10083c7c4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x854>
10083c6f4:     	ldr	x8, [x25]
10083c6f8:     	cbz	x8, 0x10083c7dc <_impl_backend$services$config_route_service$$$function__13_handle_post+0x86c>
10083c6fc:     	ldr	x8, [x27]
10083c700:     	cbz	x8, 0x10083c7f4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x884>
10083c704:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083c708:     	ldr	x8, [x8, #0x388]
10083c70c:     	cmp	x27, x8
10083c710:     	b.ne	0x10083c814 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x8a4>
10083c714:     	b	0x10083c858 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x8e8>
10083c718:     	mov	x25, x0
10083c71c:     	bl	0x1024a0824 <_MAKE_UNPACK_ITERATOR>
10083c720:     	mov	x26, x0
10083c724:     	ldr	x8, [x25]
10083c728:     	subs	x8, x8, #0x1
10083c72c:     	str	x8, [x25]
10083c730:     	b.ne	0x10083c744 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x7d4>
10083c734:     	ldr	x8, [x25, #0x8]
10083c738:     	ldr	x8, [x8, #0x30]
10083c73c:     	mov	x0, x25
10083c740:     	blr	x8
10083c744:     	cbz	x26, 0x10083c1d0 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x260>
10083c748:     	ldr	x8, [x26, #0x8]
10083c74c:     	ldr	x8, [x8, #0xe0]
10083c750:     	mov	x0, x26
10083c754:     	blr	x8
10083c758:     	mov	x25, x0
10083c75c:     	sub	x1, x29, #0xa0
10083c760:     	cbz	x0, 0x10083d248 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x12d8>
10083c764:     	mov	x0, x23
10083c768:     	mov	x2, x26
10083c76c:     	mov	w3, #0x1                ; =1
10083c770:     	bl	0x10083d5a0 <_UNPACK_NEXT>
10083c774:     	mov	x27, x0
10083c778:     	cbz	x0, 0x10083d258 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x12e8>
10083c77c:     	sub	x1, x29, #0xa0
10083c780:     	mov	x0, x23
10083c784:     	mov	x2, x26
10083c788:     	bl	0x10083d608 <_UNPACK_ITERATOR_CHECK>
10083c78c:     	tbz	w0, #0x0, 0x10083d258 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x12e8>
10083c790:     	ldr	x8, [x26]
10083c794:     	subs	x8, x8, #0x1
10083c798:     	str	x8, [x26]
10083c79c:     	b.eq	0x10083c9bc <_impl_backend$services$config_route_service$$$function__13_handle_post+0xa4c>
10083c7a0:     	ldr	x8, [x25]
10083c7a4:     	cbz	x8, 0x10083c9d4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xa64>
10083c7a8:     	ldr	x8, [x27]
10083c7ac:     	cbz	x8, 0x10083c9ec <_impl_backend$services$config_route_service$$$function__13_handle_post+0xa7c>
10083c7b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083c7b4:     	ldr	x8, [x8, #0x388]
10083c7b8:     	cmp	x27, x8
10083c7bc:     	b.ne	0x10083c814 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x8a4>
10083c7c0:     	b	0x10083ca0c <_impl_backend$services$config_route_service$$$function__13_handle_post+0xa9c>
10083c7c4:     	ldr	x8, [x26, #0x8]
10083c7c8:     	ldr	x8, [x8, #0x30]
10083c7cc:     	mov	x0, x26
10083c7d0:     	blr	x8
10083c7d4:     	ldr	x8, [x25]
10083c7d8:     	cbnz	x8, 0x10083c6fc <_impl_backend$services$config_route_service$$$function__13_handle_post+0x78c>
10083c7dc:     	ldr	x8, [x25, #0x8]
10083c7e0:     	ldr	x8, [x8, #0x30]
10083c7e4:     	mov	x0, x25
10083c7e8:     	blr	x8
10083c7ec:     	ldr	x8, [x27]
10083c7f0:     	cbnz	x8, 0x10083c704 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x794>
10083c7f4:     	ldr	x8, [x27, #0x8]
10083c7f8:     	ldr	x8, [x8, #0x30]
10083c7fc:     	mov	x0, x27
10083c800:     	blr	x8
10083c804:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083c808:     	ldr	x8, [x8, #0x388]
10083c80c:     	cmp	x27, x8
10083c810:     	b.eq	0x10083c858 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x8e8>
10083c814:     	mov	x26, #0x0               ; =0
10083c818:     	ldr	x8, [x27]
10083c81c:     	add	x8, x8, #0x1
10083c820:     	str	x8, [x27]
10083c824:     	mov	x24, x27
10083c828:     	ldr	x0, [x23, #0x38]
10083c82c:     	bl	0x1008341a4 <_popFrameStack>
10083c830:     	ldr	x8, [x25]
10083c834:     	subs	x8, x8, #0x1
10083c838:     	str	x8, [x25]
10083c83c:     	b.eq	0x10083c908 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x998>
10083c840:     	ldr	x8, [x24]
10083c844:     	subs	x8, x8, #0x1
10083c848:     	str	x8, [x24]
10083c84c:     	b.eq	0x10083c928 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x9b8>
10083c850:     	cbnz	x26, 0x10083c93c <_impl_backend$services$config_route_service$$$function__13_handle_post+0x9cc>
10083c854:     	b	0x10083c5e4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x674>
10083c858:     	mov	w8, #0x86               ; =134
10083c85c:     	str	w8, [x24, #0x28]
10083c860:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083c864:     	ldr	x2, [x8, #0x30]
10083c868:     	mov	x0, x23
10083c86c:     	mov	x1, x22
10083c870:     	mov	x3, x25
10083c874:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10083c878:     	cbz	x0, 0x10083c960 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x9f0>
10083c87c:     	ldr	x8, [x0]
10083c880:     	subs	x8, x8, #0x1
10083c884:     	str	x8, [x0]
10083c888:     	b.ne	0x10083c898 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x928>
10083c88c:     	ldr	x8, [x0, #0x8]
10083c890:     	ldr	x8, [x8, #0x30]
10083c894:     	blr	x8
10083c898:     	adrp	x21, 0x102606000 <__MergedGlobals.82+0x288>
10083c89c:     	add	x21, x21, #0x8
10083c8a0:     	ldr	x1, [x21, #0x30]
10083c8a4:     	mov	x0, x23
10083c8a8:     	bl	0x10240e0dc <_DICT_COPY>
10083c8ac:     	mov	x26, x0
10083c8b0:     	mov	w8, #0x87               ; =135
10083c8b4:     	str	w8, [x24, #0x28]
10083c8b8:     	ldr	x2, [x21]
10083c8bc:     	mov	x0, x23
10083c8c0:     	mov	x1, x22
10083c8c4:     	mov	x3, x26
10083c8c8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10083c8cc:     	mov	x27, x0
10083c8d0:     	ldr	x8, [x26]
10083c8d4:     	subs	x8, x8, #0x1
10083c8d8:     	str	x8, [x26]
10083c8dc:     	b.ne	0x10083c8f0 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x980>
10083c8e0:     	ldr	x8, [x26, #0x8]
10083c8e4:     	ldr	x8, [x8, #0x30]
10083c8e8:     	mov	x0, x26
10083c8ec:     	blr	x8
10083c8f0:     	ldr	x21, [sp, #0x58]
10083c8f4:     	mov	x26, #0x0               ; =0
10083c8f8:     	cbz	x27, 0x10083c990 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xa20>
10083c8fc:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083c900:     	ldr	x24, [x24, #0x388]
10083c904:     	b	0x10083c828 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x8b8>
10083c908:     	ldr	x8, [x25, #0x8]
10083c90c:     	ldr	x8, [x8, #0x30]
10083c910:     	mov	x0, x25
10083c914:     	blr	x8
10083c918:     	ldr	x8, [x24]
10083c91c:     	subs	x8, x8, #0x1
10083c920:     	str	x8, [x24]
10083c924:     	b.ne	0x10083c850 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x8e0>
10083c928:     	ldr	x8, [x24, #0x8]
10083c92c:     	ldr	x8, [x8, #0x30]
10083c930:     	mov	x0, x24
10083c934:     	blr	x8
10083c938:     	cbz	x26, 0x10083c5e4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x674>
10083c93c:     	ldr	x8, [x26]
10083c940:     	subs	x8, x8, #0x1
10083c944:     	str	x8, [x26]
10083c948:     	b.ne	0x10083c5e4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x674>
10083c94c:     	ldr	x8, [x26, #0x8]
10083c950:     	ldr	x8, [x8, #0x30]
10083c954:     	mov	x0, x26
10083c958:     	blr	x8
10083c95c:     	b	0x10083c5e4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x674>
10083c960:     	mov	x26, #0x0               ; =0
10083c964:     	mov	w28, #0x0               ; =0
10083c968:     	ldr	q0, [x23, #0x60]
10083c96c:     	stur	q0, [x29, #-0xa0]
10083c970:     	ldr	x8, [x23, #0x70]
10083c974:     	stur	x8, [x29, #-0x90]
10083c978:     	stp	xzr, xzr, [x23, #0x68]
10083c97c:     	str	xzr, [x23, #0x60]
10083c980:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083c984:     	ldr	x27, [x27, #0x388]
10083c988:     	mov	w1, #0x86               ; =134
10083c98c:     	b	0x10083c218 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x2a8>
10083c990:     	mov	w28, #0x0               ; =0
10083c994:     	ldr	q0, [x23, #0x60]
10083c998:     	stur	q0, [x29, #-0xa0]
10083c99c:     	ldr	x8, [x23, #0x70]
10083c9a0:     	stur	x8, [x29, #-0x90]
10083c9a4:     	stp	xzr, xzr, [x23, #0x68]
10083c9a8:     	str	xzr, [x23, #0x60]
10083c9ac:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083c9b0:     	ldr	x27, [x27, #0x388]
10083c9b4:     	mov	w1, #0x87               ; =135
10083c9b8:     	b	0x10083c218 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x2a8>
10083c9bc:     	ldr	x8, [x26, #0x8]
10083c9c0:     	ldr	x8, [x8, #0x30]
10083c9c4:     	mov	x0, x26
10083c9c8:     	blr	x8
10083c9cc:     	ldr	x8, [x25]
10083c9d0:     	cbnz	x8, 0x10083c7a8 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x838>
10083c9d4:     	ldr	x8, [x25, #0x8]
10083c9d8:     	ldr	x8, [x8, #0x30]
10083c9dc:     	mov	x0, x25
10083c9e0:     	blr	x8
10083c9e4:     	ldr	x8, [x27]
10083c9e8:     	cbnz	x8, 0x10083c7b0 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x840>
10083c9ec:     	ldr	x8, [x27, #0x8]
10083c9f0:     	ldr	x8, [x8, #0x30]
10083c9f4:     	mov	x0, x27
10083c9f8:     	blr	x8
10083c9fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083ca00:     	ldr	x8, [x8, #0x388]
10083ca04:     	cmp	x27, x8
10083ca08:     	b.ne	0x10083c814 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x8a4>
10083ca0c:     	mov	w8, #0x8d               ; =141
10083ca10:     	str	w8, [x24, #0x28]
10083ca14:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083ca18:     	ldr	x2, [x8, #0xfe0]
10083ca1c:     	mov	x0, x23
10083ca20:     	mov	x1, x22
10083ca24:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10083ca28:     	cbz	x0, 0x10083caf8 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xb88>
10083ca2c:     	mov	x27, x0
10083ca30:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10083ca34:     	add	x28, x28, #0xf78
10083ca38:     	ldr	x2, [x28, #0x160]
10083ca3c:     	mov	x0, x23
10083ca40:     	mov	x1, x27
10083ca44:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083ca48:     	mov	x26, x0
10083ca4c:     	ldr	x8, [x27]
10083ca50:     	subs	x8, x8, #0x1
10083ca54:     	str	x8, [x27]
10083ca58:     	b.ne	0x10083ca6c <_impl_backend$services$config_route_service$$$function__13_handle_post+0xafc>
10083ca5c:     	ldr	x8, [x27, #0x8]
10083ca60:     	ldr	x8, [x8, #0x30]
10083ca64:     	mov	x0, x27
10083ca68:     	blr	x8
10083ca6c:     	cbz	x26, 0x10083cafc <_impl_backend$services$config_route_service$$$function__13_handle_post+0xb8c>
10083ca70:     	mov	w8, #0x8d               ; =141
10083ca74:     	str	w8, [x24, #0x28]
10083ca78:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083ca7c:     	ldr	x2, [x8, #0x40]
10083ca80:     	mov	x0, x23
10083ca84:     	mov	x1, x26
10083ca88:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10083ca8c:     	mov	x27, x0
10083ca90:     	ldr	x8, [x26]
10083ca94:     	subs	x8, x8, #0x1
10083ca98:     	str	x8, [x26]
10083ca9c:     	b.ne	0x10083cab0 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xb40>
10083caa0:     	ldr	x8, [x26, #0x8]
10083caa4:     	ldr	x8, [x8, #0x30]
10083caa8:     	mov	x0, x26
10083caac:     	blr	x8
10083cab0:     	cbz	x27, 0x10083caf8 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xb88>
10083cab4:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083cab8:     	ldr	x1, [x8, #0xf90]
10083cabc:     	mov	x0, x27
10083cac0:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10083cac4:     	mov	x26, x0
10083cac8:     	ldr	x8, [x27]
10083cacc:     	subs	x8, x8, #0x1
10083cad0:     	str	x8, [x27]
10083cad4:     	b.ne	0x10083cae8 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xb78>
10083cad8:     	ldr	x8, [x27, #0x8]
10083cadc:     	ldr	x8, [x8, #0x30]
10083cae0:     	mov	x0, x27
10083cae4:     	blr	x8
10083cae8:     	cmp	w26, #0x1
10083caec:     	b.eq	0x10083cb28 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xbb8>
10083caf0:     	cmn	w26, #0x1
10083caf4:     	b.ne	0x10083cb6c <_impl_backend$services$config_route_service$$$function__13_handle_post+0xbfc>
10083caf8:     	mov	x26, #0x0               ; =0
10083cafc:     	mov	w28, #0x0               ; =0
10083cb00:     	ldr	q0, [x23, #0x60]
10083cb04:     	stur	q0, [x29, #-0xa0]
10083cb08:     	ldr	x8, [x23, #0x70]
10083cb0c:     	stur	x8, [x29, #-0x90]
10083cb10:     	stp	xzr, xzr, [x23, #0x68]
10083cb14:     	str	xzr, [x23, #0x60]
10083cb18:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083cb1c:     	ldr	x27, [x27, #0x388]
10083cb20:     	mov	w1, #0x8d               ; =141
10083cb24:     	b	0x10083c218 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x2a8>
10083cb28:     	mov	w8, #0x8e               ; =142
10083cb2c:     	str	w8, [x24, #0x28]
10083cb30:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083cb34:     	add	x8, x8, #0xec0
10083cb38:     	ldr	x2, [x8]
10083cb3c:     	ldr	x8, [x8, #0x188]
10083cb40:     	add	x3, x8, #0x18
10083cb44:     	mov	x0, x23
10083cb48:     	mov	x1, x22
10083cb4c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10083cb50:     	cbz	x0, 0x10083cc4c <_impl_backend$services$config_route_service$$$function__13_handle_post+0xcdc>
10083cb54:     	mov	x27, x0
10083cb58:     	mov	x26, #0x0               ; =0
10083cb5c:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083cb60:     	ldr	x24, [x24, #0x388]
10083cb64:     	ldr	x21, [sp, #0x58]
10083cb68:     	b	0x10083c828 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x8b8>
10083cb6c:     	mov	w8, #0x93               ; =147
10083cb70:     	str	w8, [x24, #0x28]
10083cb74:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083cb78:     	ldr	x2, [x8, #0xf48]
10083cb7c:     	mov	x0, x23
10083cb80:     	mov	x1, x22
10083cb84:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10083cb88:     	mov	x26, x0
10083cb8c:     	cbz	x0, 0x10083cc7c <_impl_backend$services$config_route_service$$$function__13_handle_post+0xd0c>
10083cb90:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083cb94:     	ldr	x8, [x8, #0xf78]
10083cb98:     	str	x8, [sp, #0x50]
10083cb9c:     	ldr	x2, [x28, #0x160]
10083cba0:     	mov	x0, x23
10083cba4:     	mov	x1, x25
10083cba8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083cbac:     	cbz	x0, 0x10083cf34 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xfc4>
10083cbb0:     	mov	x27, x0
10083cbb4:     	mov	w8, #0x95               ; =149
10083cbb8:     	str	w8, [x24, #0x28]
10083cbbc:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083cbc0:     	ldr	x2, [x8, #0xf58]
10083cbc4:     	mov	x0, x23
10083cbc8:     	mov	x1, x27
10083cbcc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10083cbd0:     	mov	x21, x0
10083cbd4:     	ldr	x8, [x27]
10083cbd8:     	subs	x8, x8, #0x1
10083cbdc:     	str	x8, [x27]
10083cbe0:     	b.ne	0x10083cbf4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xc84>
10083cbe4:     	ldr	x8, [x27, #0x8]
10083cbe8:     	ldr	x8, [x8, #0x30]
10083cbec:     	mov	x0, x27
10083cbf0:     	blr	x8
10083cbf4:     	cbz	x21, 0x10083cf34 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xfc4>
10083cbf8:     	mov	x0, x21
10083cbfc:     	bl	0x100834cc8 <_CHECK_IF_TRUE>
10083cc00:     	cmp	w0, #0x1
10083cc04:     	b.eq	0x10083cd90 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xe20>
10083cc08:     	cmn	w0, #0x1
10083cc0c:     	b.ne	0x10083cd60 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xdf0>
10083cc10:     	ldr	q0, [x23, #0x60]
10083cc14:     	stur	q0, [x29, #-0xa0]
10083cc18:     	ldr	x8, [x23, #0x70]
10083cc1c:     	stur	x8, [x29, #-0x90]
10083cc20:     	stp	xzr, xzr, [x23, #0x68]
10083cc24:     	str	xzr, [x23, #0x60]
10083cc28:     	ldr	x8, [x21]
10083cc2c:     	subs	x8, x8, #0x1
10083cc30:     	str	x8, [x21]
10083cc34:     	b.ne	0x10083cf4c <_impl_backend$services$config_route_service$$$function__13_handle_post+0xfdc>
10083cc38:     	ldr	x8, [x21, #0x8]
10083cc3c:     	ldr	x8, [x8, #0x30]
10083cc40:     	mov	x0, x21
10083cc44:     	blr	x8
10083cc48:     	b	0x10083cf4c <_impl_backend$services$config_route_service$$$function__13_handle_post+0xfdc>
10083cc4c:     	mov	x26, #0x0               ; =0
10083cc50:     	mov	w28, #0x0               ; =0
10083cc54:     	ldr	q0, [x23, #0x60]
10083cc58:     	stur	q0, [x29, #-0xa0]
10083cc5c:     	ldr	x8, [x23, #0x70]
10083cc60:     	stur	x8, [x29, #-0x90]
10083cc64:     	stp	xzr, xzr, [x23, #0x68]
10083cc68:     	str	xzr, [x23, #0x60]
10083cc6c:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083cc70:     	ldr	x27, [x27, #0x388]
10083cc74:     	mov	w1, #0x8e               ; =142
10083cc78:     	b	0x10083c218 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x2a8>
10083cc7c:     	ldr	q0, [x23, #0x60]
10083cc80:     	stur	q0, [x29, #-0xa0]
10083cc84:     	ldr	x8, [x23, #0x70]
10083cc88:     	stur	x8, [x29, #-0x90]
10083cc8c:     	stp	xzr, xzr, [x23, #0x68]
10083cc90:     	str	xzr, [x23, #0x60]
10083cc94:     	mov	w1, #0x93               ; =147
10083cc98:     	b	0x10083cf50 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xfe0>
10083cc9c:     	sub	x1, x29, #0xa0
10083cca0:     	add	x2, sp, #0xa0
10083cca4:     	mov	x0, x23
10083cca8:     	bl	0x1024a0c88 <_impl_backend$services$config_route_service$$$function__13_handle_post.cold.2>
10083ccac:     	b	0x10083ccc0 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xd50>
10083ccb0:     	sub	x1, x29, #0xa0
10083ccb4:     	add	x2, sp, #0xa0
10083ccb8:     	mov	x0, x23
10083ccbc:     	bl	0x1024a0c10 <_impl_backend$services$config_route_service$$$function__13_handle_post.cold.1>
10083ccc0:     	ldr	x27, [sp, #0xa0]
10083ccc4:     	ldur	q0, [x29, #-0xa0]
10083ccc8:     	str	q0, [sp, #0xa0]
10083cccc:     	ldur	x8, [x29, #-0x90]
10083ccd0:     	str	x8, [sp, #0xb0]
10083ccd4:     	stp	xzr, xzr, [x29, #-0x98]
10083ccd8:     	stur	xzr, [x29, #-0xa0]
10083ccdc:     	ldr	x8, [x26]
10083cce0:     	subs	x8, x8, #0x1
10083cce4:     	str	x8, [x26]
10083cce8:     	b.ne	0x10083ccfc <_impl_backend$services$config_route_service$$$function__13_handle_post+0xd8c>
10083ccec:     	ldr	x8, [x26, #0x8]
10083ccf0:     	ldr	x8, [x8, #0x30]
10083ccf4:     	mov	x0, x26
10083ccf8:     	blr	x8
10083ccfc:     	ldr	q0, [sp, #0xa0]
10083cd00:     	stur	q0, [x29, #-0x80]
10083cd04:     	ldr	x8, [sp, #0xb0]
10083cd08:     	stur	x8, [x29, #-0x70]
10083cd0c:     	stp	xzr, xzr, [x29, #-0x98]
10083cd10:     	stur	xzr, [x29, #-0xa0]
10083cd14:     	cbz	x25, 0x10083cd38 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xdc8>
10083cd18:     	ldr	x8, [x25]
10083cd1c:     	subs	x8, x8, #0x1
10083cd20:     	str	x8, [x25]
10083cd24:     	b.ne	0x10083cd38 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xdc8>
10083cd28:     	ldr	x8, [x25, #0x8]
10083cd2c:     	ldr	x8, [x8, #0x30]
10083cd30:     	mov	x0, x25
10083cd34:     	blr	x8
10083cd38:     	cbz	x27, 0x10083c130 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1c0>
10083cd3c:     	ldr	x8, [x27]
10083cd40:     	subs	x8, x8, #0x1
10083cd44:     	str	x8, [x27]
10083cd48:     	b.ne	0x10083c130 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1c0>
10083cd4c:     	ldr	x8, [x27, #0x8]
10083cd50:     	ldr	x8, [x8, #0x30]
10083cd54:     	mov	x0, x27
10083cd58:     	blr	x8
10083cd5c:     	b	0x10083c130 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1c0>
10083cd60:     	ldr	x8, [x21]
10083cd64:     	subs	x8, x8, #0x1
10083cd68:     	str	x8, [x21]
10083cd6c:     	b.ne	0x10083cd80 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xe10>
10083cd70:     	ldr	x8, [x21, #0x8]
10083cd74:     	ldr	x8, [x8, #0x30]
10083cd78:     	mov	x0, x21
10083cd7c:     	blr	x8
10083cd80:     	ldr	x21, [x28, #0x48]
10083cd84:     	ldr	x8, [x21]
10083cd88:     	add	x8, x8, #0x1
10083cd8c:     	str	x8, [x21]
10083cd90:     	mov	x0, x21
10083cd94:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10083cd98:     	str	x0, [sp, #0x48]
10083cd9c:     	ldr	x8, [x21]
10083cda0:     	subs	x8, x8, #0x1
10083cda4:     	str	x8, [x21]
10083cda8:     	b.ne	0x10083cdbc <_impl_backend$services$config_route_service$$$function__13_handle_post+0xe4c>
10083cdac:     	ldr	x8, [x21, #0x8]
10083cdb0:     	ldr	x8, [x8, #0x30]
10083cdb4:     	mov	x0, x21
10083cdb8:     	blr	x8
10083cdbc:     	ldr	x8, [sp, #0x48]
10083cdc0:     	cbz	x8, 0x10083cf34 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xfc4>
10083cdc4:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083cdc8:     	ldr	x2, [x8, #0xf38]
10083cdcc:     	mov	x0, x23
10083cdd0:     	ldr	x27, [sp, #0x48]
10083cdd4:     	mov	x1, x27
10083cdd8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083cddc:     	mov	x21, x0
10083cde0:     	ldr	x8, [x27]
10083cde4:     	subs	x8, x8, #0x1
10083cde8:     	str	x8, [x27]
10083cdec:     	b.ne	0x10083ce00 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xe90>
10083cdf0:     	ldr	x0, [sp, #0x48]
10083cdf4:     	ldr	x8, [x0, #0x8]
10083cdf8:     	ldr	x8, [x8, #0x30]
10083cdfc:     	blr	x8
10083ce00:     	cbz	x21, 0x10083cf34 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xfc4>
10083ce04:     	mov	w8, #0x95               ; =149
10083ce08:     	str	w8, [x24, #0x28]
10083ce0c:     	mov	x0, x23
10083ce10:     	mov	x1, x21
10083ce14:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10083ce18:     	mov	x27, x0
10083ce1c:     	ldr	x8, [x21]
10083ce20:     	subs	x8, x8, #0x1
10083ce24:     	str	x8, [x21]
10083ce28:     	b.ne	0x10083ce3c <_impl_backend$services$config_route_service$$$function__13_handle_post+0xecc>
10083ce2c:     	ldr	x8, [x21, #0x8]
10083ce30:     	ldr	x8, [x8, #0x30]
10083ce34:     	mov	x0, x21
10083ce38:     	blr	x8
10083ce3c:     	cbz	x27, 0x10083cf34 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xfc4>
10083ce40:     	mov	w0, #0x2                ; =2
10083ce44:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10083ce48:     	str	x0, [sp, #0x48]
10083ce4c:     	ldr	x1, [sp, #0x50]
10083ce50:     	mov	x2, x27
10083ce54:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10083ce58:     	ldr	x8, [x27]
10083ce5c:     	subs	x8, x8, #0x1
10083ce60:     	str	x8, [x27]
10083ce64:     	b.ne	0x10083ce78 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xf08>
10083ce68:     	ldr	x8, [x27, #0x8]
10083ce6c:     	ldr	x8, [x8, #0x30]
10083ce70:     	mov	x0, x27
10083ce74:     	blr	x8
10083ce78:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083ce7c:     	ldr	x8, [x8, #0xf80]
10083ce80:     	str	x8, [sp, #0x50]
10083ce84:     	ldr	x2, [x28, #0x160]
10083ce88:     	mov	x0, x23
10083ce8c:     	mov	x1, x25
10083ce90:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083ce94:     	cbz	x0, 0x10083d500 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1590>
10083ce98:     	mov	x27, x0
10083ce9c:     	mov	w8, #0x96               ; =150
10083cea0:     	str	w8, [x24, #0x28]
10083cea4:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083cea8:     	ldr	x2, [x8, #0xf68]
10083ceac:     	mov	x0, x23
10083ceb0:     	mov	x1, x27
10083ceb4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10083ceb8:     	mov	x21, x0
10083cebc:     	ldr	x8, [x27]
10083cec0:     	subs	x8, x8, #0x1
10083cec4:     	str	x8, [x27]
10083cec8:     	b.ne	0x10083cedc <_impl_backend$services$config_route_service$$$function__13_handle_post+0xf6c>
10083cecc:     	ldr	x8, [x27, #0x8]
10083ced0:     	ldr	x8, [x8, #0x30]
10083ced4:     	mov	x0, x27
10083ced8:     	blr	x8
10083cedc:     	cbz	x21, 0x10083d500 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1590>
10083cee0:     	mov	x0, x21
10083cee4:     	bl	0x100834cc8 <_CHECK_IF_TRUE>
10083cee8:     	cmp	w0, #0x1
10083ceec:     	b.eq	0x10083d32c <_impl_backend$services$config_route_service$$$function__13_handle_post+0x13bc>
10083cef0:     	cmn	w0, #0x1
10083cef4:     	b.ne	0x10083d2f8 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1388>
10083cef8:     	ldr	q0, [x23, #0x60]
10083cefc:     	stur	q0, [x29, #-0xa0]
10083cf00:     	ldr	x8, [x23, #0x70]
10083cf04:     	stur	x8, [x29, #-0x90]
10083cf08:     	stp	xzr, xzr, [x23, #0x68]
10083cf0c:     	str	xzr, [x23, #0x60]
10083cf10:     	ldr	x8, [x21]
10083cf14:     	subs	x8, x8, #0x1
10083cf18:     	str	x8, [x21]
10083cf1c:     	b.ne	0x10083d518 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x15a8>
10083cf20:     	ldr	x8, [x21, #0x8]
10083cf24:     	ldr	x8, [x8, #0x30]
10083cf28:     	mov	x0, x21
10083cf2c:     	blr	x8
10083cf30:     	b	0x10083d518 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x15a8>
10083cf34:     	ldr	q0, [x23, #0x60]
10083cf38:     	stur	q0, [x29, #-0xa0]
10083cf3c:     	ldr	x8, [x23, #0x70]
10083cf40:     	stur	x8, [x29, #-0x90]
10083cf44:     	stp	xzr, xzr, [x23, #0x68]
10083cf48:     	str	xzr, [x23, #0x60]
10083cf4c:     	mov	w1, #0x95               ; =149
10083cf50:     	ldur	q0, [x29, #-0xa0]
10083cf54:     	str	q0, [sp, #0xa0]
10083cf58:     	ldur	x8, [x29, #-0x90]
10083cf5c:     	str	x8, [sp, #0xb0]
10083cf60:     	stp	xzr, xzr, [x29, #-0x98]
10083cf64:     	stur	xzr, [x29, #-0xa0]
10083cf68:     	ldr	x8, [x23, #0x140]
10083cf6c:     	str	x8, [sp, #0x50]
10083cf70:     	cbz	x8, 0x10083cf84 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1014>
10083cf74:     	ldr	x9, [sp, #0x50]
10083cf78:     	ldr	x8, [x9]
10083cf7c:     	add	x8, x8, #0x1
10083cf80:     	str	x8, [x9]
10083cf84:     	ldr	x27, [sp, #0xb0]
10083cf88:     	mov	x0, x24
10083cf8c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10083cf90:     	mov	x21, x0
10083cf94:     	cbz	x27, 0x10083cfb4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1044>
10083cf98:     	str	x27, [x21, #0x10]
10083cf9c:     	ldr	x8, [x27]
10083cfa0:     	cbnz	x8, 0x10083cfb4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1044>
10083cfa4:     	ldr	x8, [x27, #0x8]
10083cfa8:     	ldr	x8, [x8, #0x30]
10083cfac:     	mov	x0, x27
10083cfb0:     	blr	x8
10083cfb4:     	str	x21, [sp, #0xb0]
10083cfb8:     	add	x1, sp, #0xa0
10083cfbc:     	mov	x0, x23
10083cfc0:     	bl	0x100835764 <_PUBLISH_CURRENT_EXCEPTION>
10083cfc4:     	ldr	x8, [x23, #0x140]
10083cfc8:     	ldr	x1, [x8, #0x8]
10083cfcc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083cfd0:     	ldr	x8, [x8, #0xe0]
10083cfd4:     	ldr	x2, [x8]
10083cfd8:     	mov	x0, x23
10083cfdc:     	bl	0x1008358a4 <_EXCEPTION_MATCH_BOOL>
10083cfe0:     	cbz	w0, 0x10083d0cc <_impl_backend$services$config_route_service$$$function__13_handle_post+0x115c>
10083cfe4:     	ldr	x9, [x23, #0x140]
10083cfe8:     	ldr	x8, [x9]
10083cfec:     	add	x8, x8, #0x1
10083cff0:     	str	x9, [sp, #0x48]
10083cff4:     	str	x8, [x9]
10083cff8:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083cffc:     	ldr	x2, [x8, #0xec0]
10083d000:     	mov	x0, x23
10083d004:     	mov	x1, x22
10083d008:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083d00c:     	cbz	x0, 0x10083d174 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1204>
10083d010:     	mov	x28, x0
10083d014:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083d018:     	ldr	x21, [x8, #0x50]
10083d01c:     	ldr	x0, [sp, #0x48]
10083d020:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10083d024:     	str	x0, [sp, #0x40]
10083d028:     	cbz	x0, 0x10083d100 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1190>
10083d02c:     	mov	w8, #0x9b               ; =155
10083d030:     	str	w8, [x24, #0x28]
10083d034:     	ldr	x8, [sp, #0x40]
10083d038:     	stp	x21, x8, [x29, #-0x80]
10083d03c:     	sub	x2, x29, #0x80
10083d040:     	mov	x0, x23
10083d044:     	mov	x1, x28
10083d048:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10083d04c:     	mov	x27, x0
10083d050:     	ldr	x8, [x28]
10083d054:     	subs	x8, x8, #0x1
10083d058:     	str	x8, [x28]
10083d05c:     	b.eq	0x10083d13c <_impl_backend$services$config_route_service$$$function__13_handle_post+0x11cc>
10083d060:     	ldr	x9, [sp, #0x40]
10083d064:     	ldr	x8, [x9]
10083d068:     	subs	x8, x8, #0x1
10083d06c:     	str	x8, [x9]
10083d070:     	b.eq	0x10083d160 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x11f0>
10083d074:     	cbz	x27, 0x10083d174 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1204>
10083d078:     	ldr	x9, [sp, #0x48]
10083d07c:     	ldr	x8, [x9]
10083d080:     	subs	x8, x8, #0x1
10083d084:     	str	x8, [x9]
10083d088:     	b.ne	0x10083d09c <_impl_backend$services$config_route_service$$$function__13_handle_post+0x112c>
10083d08c:     	ldr	x0, [sp, #0x48]
10083d090:     	ldr	x8, [x0, #0x8]
10083d094:     	ldr	x8, [x8, #0x30]
10083d098:     	blr	x8
10083d09c:     	ldr	x0, [x23, #0x140]
10083d0a0:     	ldr	x8, [sp, #0x50]
10083d0a4:     	str	x8, [x23, #0x140]
10083d0a8:     	cbz	x0, 0x10083cb5c <_impl_backend$services$config_route_service$$$function__13_handle_post+0xbec>
10083d0ac:     	ldr	x8, [x0]
10083d0b0:     	subs	x8, x8, #0x1
10083d0b4:     	str	x8, [x0]
10083d0b8:     	b.ne	0x10083cb5c <_impl_backend$services$config_route_service$$$function__13_handle_post+0xbec>
10083d0bc:     	ldr	x8, [x0, #0x8]
10083d0c0:     	ldr	x8, [x8, #0x30]
10083d0c4:     	blr	x8
10083d0c8:     	b	0x10083cb5c <_impl_backend$services$config_route_service$$$function__13_handle_post+0xbec>
10083d0cc:     	sub	x1, x29, #0xa0
10083d0d0:     	mov	x0, x23
10083d0d4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10083d0d8:     	tbz	w0, #0x0, 0x10083d58c <_impl_backend$services$config_route_service$$$function__13_handle_post+0x161c>
10083d0dc:     	str	wzr, [sp, #0x48]
10083d0e0:     	ldur	x8, [x29, #-0x90]
10083d0e4:     	cbz	x8, 0x10083d1e0 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1270>
10083d0e8:     	ldr	x9, [x8, #0x18]
10083d0ec:     	cmp	x9, x24
10083d0f0:     	b.ne	0x10083d1e0 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1270>
10083d0f4:     	ldr	w8, [x8, #0x24]
10083d0f8:     	str	w8, [x24, #0x28]
10083d0fc:     	b	0x10083d1e0 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1270>
10083d100:     	ldr	q0, [x23, #0x60]
10083d104:     	stur	q0, [x29, #-0xa0]
10083d108:     	ldr	x8, [x23, #0x70]
10083d10c:     	stur	x8, [x29, #-0x90]
10083d110:     	stp	xzr, xzr, [x23, #0x68]
10083d114:     	str	xzr, [x23, #0x60]
10083d118:     	ldr	x8, [x28]
10083d11c:     	subs	x8, x8, #0x1
10083d120:     	str	x8, [x28]
10083d124:     	b.ne	0x10083d18c <_impl_backend$services$config_route_service$$$function__13_handle_post+0x121c>
10083d128:     	ldr	x8, [x28, #0x8]
10083d12c:     	ldr	x8, [x8, #0x30]
10083d130:     	mov	x0, x28
10083d134:     	blr	x8
10083d138:     	b	0x10083d18c <_impl_backend$services$config_route_service$$$function__13_handle_post+0x121c>
10083d13c:     	ldr	x8, [x28, #0x8]
10083d140:     	ldr	x8, [x8, #0x30]
10083d144:     	mov	x0, x28
10083d148:     	blr	x8
10083d14c:     	ldr	x9, [sp, #0x40]
10083d150:     	ldr	x8, [x9]
10083d154:     	subs	x8, x8, #0x1
10083d158:     	str	x8, [x9]
10083d15c:     	b.ne	0x10083d074 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1104>
10083d160:     	ldr	x0, [sp, #0x40]
10083d164:     	ldr	x8, [x0, #0x8]
10083d168:     	ldr	x8, [x8, #0x30]
10083d16c:     	blr	x8
10083d170:     	cbnz	x27, 0x10083d078 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1108>
10083d174:     	ldr	q0, [x23, #0x60]
10083d178:     	stur	q0, [x29, #-0xa0]
10083d17c:     	ldr	x8, [x23, #0x70]
10083d180:     	stur	x8, [x29, #-0x90]
10083d184:     	stp	xzr, xzr, [x23, #0x68]
10083d188:     	str	xzr, [x23, #0x60]
10083d18c:     	ldur	q0, [x29, #-0xa0]
10083d190:     	stur	q0, [x29, #-0x80]
10083d194:     	ldur	x8, [x29, #-0x90]
10083d198:     	stur	x8, [x29, #-0x70]
10083d19c:     	stp	xzr, xzr, [x29, #-0x98]
10083d1a0:     	stur	xzr, [x29, #-0xa0]
10083d1a4:     	ldr	x9, [sp, #0x48]
10083d1a8:     	ldr	x8, [x9]
10083d1ac:     	subs	x8, x8, #0x1
10083d1b0:     	str	x8, [x9]
10083d1b4:     	b.ne	0x10083d1c8 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1258>
10083d1b8:     	ldr	x0, [sp, #0x48]
10083d1bc:     	ldr	x8, [x0, #0x8]
10083d1c0:     	ldr	x8, [x8, #0x30]
10083d1c4:     	blr	x8
10083d1c8:     	ldur	q0, [x29, #-0x80]
10083d1cc:     	stur	q0, [x29, #-0xa0]
10083d1d0:     	ldur	x8, [x29, #-0x70]
10083d1d4:     	stur	x8, [x29, #-0x90]
10083d1d8:     	mov	w8, #0x9b               ; =155
10083d1dc:     	str	w8, [sp, #0x48]
10083d1e0:     	ldur	q0, [x29, #-0xa0]
10083d1e4:     	str	q0, [sp, #0x80]
10083d1e8:     	ldur	x8, [x29, #-0x90]
10083d1ec:     	str	x8, [sp, #0x90]
10083d1f0:     	stp	xzr, xzr, [x29, #-0x98]
10083d1f4:     	stur	xzr, [x29, #-0xa0]
10083d1f8:     	ldr	x0, [x23, #0x140]
10083d1fc:     	ldr	x8, [sp, #0x50]
10083d200:     	str	x8, [x23, #0x140]
10083d204:     	cbz	x0, 0x10083d224 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x12b4>
10083d208:     	ldr	x8, [x0]
10083d20c:     	subs	x8, x8, #0x1
10083d210:     	str	x8, [x0]
10083d214:     	b.ne	0x10083d224 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x12b4>
10083d218:     	ldr	x8, [x0, #0x8]
10083d21c:     	ldr	x8, [x8, #0x30]
10083d220:     	blr	x8
10083d224:     	mov	w28, #0x0               ; =0
10083d228:     	ldr	q0, [sp, #0x80]
10083d22c:     	stur	q0, [x29, #-0xa0]
10083d230:     	ldr	x8, [sp, #0x90]
10083d234:     	stur	x8, [x29, #-0x90]
10083d238:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10083d23c:     	ldr	x27, [x27, #0x388]
10083d240:     	ldr	w1, [sp, #0x48]
10083d244:     	b	0x10083c218 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x2a8>
10083d248:     	add	x2, sp, #0xa0
10083d24c:     	mov	x0, x23
10083d250:     	bl	0x1024a0cfc <_impl_backend$services$config_route_service$$$function__13_handle_post.cold.3>
10083d254:     	ldr	x27, [sp, #0xa0]
10083d258:     	ldur	q0, [x29, #-0xa0]
10083d25c:     	str	q0, [sp, #0xa0]
10083d260:     	ldur	x8, [x29, #-0x90]
10083d264:     	str	x8, [sp, #0xb0]
10083d268:     	stp	xzr, xzr, [x29, #-0x98]
10083d26c:     	stur	xzr, [x29, #-0xa0]
10083d270:     	ldr	x8, [x26]
10083d274:     	subs	x8, x8, #0x1
10083d278:     	str	x8, [x26]
10083d27c:     	b.ne	0x10083d290 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1320>
10083d280:     	ldr	x8, [x26, #0x8]
10083d284:     	ldr	x8, [x8, #0x30]
10083d288:     	mov	x0, x26
10083d28c:     	blr	x8
10083d290:     	ldr	q0, [sp, #0xa0]
10083d294:     	stur	q0, [x29, #-0x80]
10083d298:     	ldr	x8, [sp, #0xb0]
10083d29c:     	stur	x8, [x29, #-0x70]
10083d2a0:     	stp	xzr, xzr, [x29, #-0x98]
10083d2a4:     	stur	xzr, [x29, #-0xa0]
10083d2a8:     	cbz	x25, 0x10083d2cc <_impl_backend$services$config_route_service$$$function__13_handle_post+0x135c>
10083d2ac:     	ldr	x8, [x25]
10083d2b0:     	subs	x8, x8, #0x1
10083d2b4:     	str	x8, [x25]
10083d2b8:     	b.ne	0x10083d2cc <_impl_backend$services$config_route_service$$$function__13_handle_post+0x135c>
10083d2bc:     	ldr	x8, [x25, #0x8]
10083d2c0:     	ldr	x8, [x8, #0x30]
10083d2c4:     	mov	x0, x25
10083d2c8:     	blr	x8
10083d2cc:     	cbz	x27, 0x10083c1f4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x284>
10083d2d0:     	ldr	x8, [x27]
10083d2d4:     	subs	x8, x8, #0x1
10083d2d8:     	str	x8, [x27]
10083d2dc:     	b.ne	0x10083c1f4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x284>
10083d2e0:     	ldr	x8, [x27, #0x8]
10083d2e4:     	ldr	x8, [x8, #0x30]
10083d2e8:     	mov	x0, x27
10083d2ec:     	blr	x8
10083d2f0:     	b	0x10083c1f4 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x284>
10083d2f4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10083d2f8:     	ldr	x8, [x21]
10083d2fc:     	subs	x8, x8, #0x1
10083d300:     	str	x8, [x21]
10083d304:     	b.ne	0x10083d318 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x13a8>
10083d308:     	ldr	x8, [x21, #0x8]
10083d30c:     	ldr	x8, [x8, #0x30]
10083d310:     	mov	x0, x21
10083d314:     	blr	x8
10083d318:     	ldr	x9, [x28, #0x48]
10083d31c:     	ldr	x8, [x9]
10083d320:     	add	x8, x8, #0x1
10083d324:     	mov	x21, x9
10083d328:     	str	x8, [x9]
10083d32c:     	mov	x0, x21
10083d330:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10083d334:     	mov	x27, x0
10083d338:     	ldr	x8, [x21]
10083d33c:     	subs	x8, x8, #0x1
10083d340:     	str	x8, [x21]
10083d344:     	b.ne	0x10083d358 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x13e8>
10083d348:     	ldr	x8, [x21, #0x8]
10083d34c:     	ldr	x8, [x8, #0x30]
10083d350:     	mov	x0, x21
10083d354:     	blr	x8
10083d358:     	cbz	x27, 0x10083d500 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1590>
10083d35c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083d360:     	ldr	x2, [x8, #0xf38]
10083d364:     	mov	x0, x23
10083d368:     	mov	x1, x27
10083d36c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10083d370:     	mov	x21, x0
10083d374:     	ldr	x8, [x27]
10083d378:     	subs	x8, x8, #0x1
10083d37c:     	str	x8, [x27]
10083d380:     	b.ne	0x10083d394 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1424>
10083d384:     	ldr	x8, [x27, #0x8]
10083d388:     	ldr	x8, [x8, #0x30]
10083d38c:     	mov	x0, x27
10083d390:     	blr	x8
10083d394:     	cbz	x21, 0x10083d500 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1590>
10083d398:     	mov	w8, #0x96               ; =150
10083d39c:     	str	w8, [x24, #0x28]
10083d3a0:     	mov	x0, x23
10083d3a4:     	mov	x1, x21
10083d3a8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10083d3ac:     	mov	x27, x0
10083d3b0:     	ldr	x8, [x21]
10083d3b4:     	subs	x8, x8, #0x1
10083d3b8:     	str	x8, [x21]
10083d3bc:     	b.ne	0x10083d3d0 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1460>
10083d3c0:     	ldr	x8, [x21, #0x8]
10083d3c4:     	ldr	x8, [x8, #0x30]
10083d3c8:     	mov	x0, x21
10083d3cc:     	blr	x8
10083d3d0:     	cbz	x27, 0x10083d500 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1590>
10083d3d4:     	ldp	x0, x1, [sp, #0x48]
10083d3d8:     	mov	x2, x27
10083d3dc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10083d3e0:     	ldr	x8, [x27]
10083d3e4:     	subs	x8, x8, #0x1
10083d3e8:     	str	x8, [x27]
10083d3ec:     	b.ne	0x10083d400 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1490>
10083d3f0:     	ldr	x8, [x27, #0x8]
10083d3f4:     	ldr	x8, [x8, #0x30]
10083d3f8:     	mov	x0, x27
10083d3fc:     	blr	x8
10083d400:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10083d404:     	ldr	x2, [x8, #0xf50]
10083d408:     	mov	x0, x23
10083d40c:     	mov	x1, x26
10083d410:     	ldr	x21, [sp, #0x48]
10083d414:     	mov	x3, x21
10083d418:     	bl	0x10083b044 <_SET_SUBSCRIPT>
10083d41c:     	mov	x27, x0
10083d420:     	ldr	x8, [x21]
10083d424:     	subs	x8, x8, #0x1
10083d428:     	str	x8, [x21]
10083d42c:     	b.ne	0x10083d440 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x14d0>
10083d430:     	ldr	x0, [sp, #0x48]
10083d434:     	ldr	x8, [x0, #0x8]
10083d438:     	ldr	x8, [x8, #0x30]
10083d43c:     	blr	x8
10083d440:     	tbz	w27, #0x0, 0x10083d54c <_impl_backend$services$config_route_service$$$function__13_handle_post+0x15dc>
10083d444:     	mov	w8, #0x98               ; =152
10083d448:     	str	w8, [x24, #0x28]
10083d44c:     	adrp	x8, 0x102606000 <__MergedGlobals.82+0x288>
10083d450:     	ldr	x2, [x8, #0x30]
10083d454:     	mov	x0, x23
10083d458:     	mov	x1, x22
10083d45c:     	mov	x3, x26
10083d460:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10083d464:     	cbz	x0, 0x10083d56c <_impl_backend$services$config_route_service$$$function__13_handle_post+0x15fc>
10083d468:     	ldr	x8, [x0]
10083d46c:     	subs	x8, x8, #0x1
10083d470:     	str	x8, [x0]
10083d474:     	b.ne	0x10083d484 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1514>
10083d478:     	ldr	x8, [x0, #0x8]
10083d47c:     	ldr	x8, [x8, #0x30]
10083d480:     	blr	x8
10083d484:     	adrp	x21, 0x102606000 <__MergedGlobals.82+0x288>
10083d488:     	add	x21, x21, #0x8
10083d48c:     	ldr	x1, [x21, #0x30]
10083d490:     	mov	x0, x23
10083d494:     	bl	0x10240e0dc <_DICT_COPY>
10083d498:     	mov	x28, x0
10083d49c:     	mov	w8, #0x99               ; =153
10083d4a0:     	str	w8, [x24, #0x28]
10083d4a4:     	ldr	x2, [x21]
10083d4a8:     	mov	x0, x23
10083d4ac:     	mov	x1, x22
10083d4b0:     	mov	x3, x28
10083d4b4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10083d4b8:     	mov	x27, x0
10083d4bc:     	ldr	x8, [x28]
10083d4c0:     	subs	x8, x8, #0x1
10083d4c4:     	str	x8, [x28]
10083d4c8:     	b.ne	0x10083d4dc <_impl_backend$services$config_route_service$$$function__13_handle_post+0x156c>
10083d4cc:     	ldr	x8, [x28, #0x8]
10083d4d0:     	ldr	x8, [x8, #0x30]
10083d4d4:     	mov	x0, x28
10083d4d8:     	blr	x8
10083d4dc:     	cbnz	x27, 0x10083cb5c <_impl_backend$services$config_route_service$$$function__13_handle_post+0xbec>
10083d4e0:     	ldr	q0, [x23, #0x60]
10083d4e4:     	stur	q0, [x29, #-0xa0]
10083d4e8:     	ldr	x8, [x23, #0x70]
10083d4ec:     	stur	x8, [x29, #-0x90]
10083d4f0:     	stp	xzr, xzr, [x23, #0x68]
10083d4f4:     	str	xzr, [x23, #0x60]
10083d4f8:     	mov	w1, #0x99               ; =153
10083d4fc:     	b	0x10083cf50 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xfe0>
10083d500:     	ldr	q0, [x23, #0x60]
10083d504:     	stur	q0, [x29, #-0xa0]
10083d508:     	ldr	x8, [x23, #0x70]
10083d50c:     	stur	x8, [x29, #-0x90]
10083d510:     	stp	xzr, xzr, [x23, #0x68]
10083d514:     	str	xzr, [x23, #0x60]
10083d518:     	ldr	x9, [sp, #0x48]
10083d51c:     	ldr	x8, [x9]
10083d520:     	subs	x8, x8, #0x1
10083d524:     	str	x8, [x9]
10083d528:     	b.eq	0x10083d534 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x15c4>
10083d52c:     	mov	w1, #0x96               ; =150
10083d530:     	b	0x10083cf50 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xfe0>
10083d534:     	ldr	x0, [sp, #0x48]
10083d538:     	ldr	x8, [x0, #0x8]
10083d53c:     	ldr	x8, [x8, #0x30]
10083d540:     	blr	x8
10083d544:     	mov	w1, #0x96               ; =150
10083d548:     	b	0x10083cf50 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xfe0>
10083d54c:     	ldr	q0, [x23, #0x60]
10083d550:     	stur	q0, [x29, #-0xa0]
10083d554:     	ldr	x8, [x23, #0x70]
10083d558:     	stur	x8, [x29, #-0x90]
10083d55c:     	stp	xzr, xzr, [x23, #0x68]
10083d560:     	str	xzr, [x23, #0x60]
10083d564:     	mov	w1, #0x94               ; =148
10083d568:     	b	0x10083cf50 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xfe0>
10083d56c:     	ldr	q0, [x23, #0x60]
10083d570:     	stur	q0, [x29, #-0xa0]
10083d574:     	ldr	x8, [x23, #0x70]
10083d578:     	stur	x8, [x29, #-0x90]
10083d57c:     	stp	xzr, xzr, [x23, #0x68]
10083d580:     	str	xzr, [x23, #0x60]
10083d584:     	mov	w1, #0x98               ; =152
10083d588:     	b	0x10083cf50 <_impl_backend$services$config_route_service$$$function__13_handle_post+0xfe0>
10083d58c:     	mov	w8, #0x92               ; =146
10083d590:     	str	w8, [sp, #0x48]
10083d594:     	ldur	x8, [x29, #-0x90]
10083d598:     	cbnz	x8, 0x10083d0e8 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1178>
10083d59c:     	b	0x10083d1e0 <_impl_backend$services$config_route_service$$$function__13_handle_post+0x1270>

