; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.cli_provider_route_service
; NOT original source code.

00000001007a52c0 <_impl_backend$services$cli_provider_route_service$$$function__1___init__>:
1007a52c0:     	sub	sp, sp, #0x70
1007a52c4:     	stp	x26, x25, [sp, #0x20]
1007a52c8:     	stp	x24, x23, [sp, #0x30]
1007a52cc:     	stp	x22, x21, [sp, #0x40]
1007a52d0:     	stp	x20, x19, [sp, #0x50]
1007a52d4:     	stp	x29, x30, [sp, #0x60]
1007a52d8:     	add	x29, sp, #0x60
1007a52dc:     	mov	x21, x0
1007a52e0:     	ldp	x20, x19, [x2]
1007a52e4:     	adrp	x25, 0x102602000 <__MergedGlobals.79>
1007a52e8:     	ldr	x22, [x25, #0x850]
1007a52ec:     	cbz	x22, 0x1007a532c <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x6c>
1007a52f0:     	ldr	x8, [x22]
1007a52f4:     	cmp	x8, #0x2
1007a52f8:     	b.lt	0x1007a5308 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x48>
1007a52fc:     	sub	x8, x8, #0x1
1007a5300:     	str	x8, [x22]
1007a5304:     	b	0x1007a532c <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x6c>
1007a5308:     	ldr	x9, [x22, #0x10]
1007a530c:     	cbz	x9, 0x1007a5354 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x94>
1007a5310:     	subs	x8, x8, #0x1
1007a5314:     	str	x8, [x22]
1007a5318:     	b.ne	0x1007a532c <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x6c>
1007a531c:     	ldr	x8, [x22, #0x8]
1007a5320:     	ldr	x8, [x8, #0x30]
1007a5324:     	mov	x0, x22
1007a5328:     	blr	x8
1007a532c:     	adrp	x23, 0x102602000 <__MergedGlobals.79>
1007a5330:     	add	x23, x23, #0x818
1007a5334:     	ldr	x1, [x23]
1007a5338:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007a533c:     	ldr	x2, [x8, #0xa80]
1007a5340:     	mov	x0, x21
1007a5344:     	mov	w3, #0x10               ; =16
1007a5348:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007a534c:     	mov	x22, x0
1007a5350:     	str	x0, [x23, #0x38]
1007a5354:     	ldr	x9, [x21, #0x38]
1007a5358:     	add	x10, x22, #0x58
1007a535c:     	ldr	x8, [x9, #0x8]
1007a5360:     	str	x8, [x22, #0x88]
1007a5364:     	str	x10, [x9, #0x8]
1007a5368:     	cbz	x8, 0x1007a53b4 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0xf4>
1007a536c:     	ldrb	w9, [x8, #0x45]
1007a5370:     	cmp	w9, #0x1
1007a5374:     	b.eq	0x1007a5394 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0xd4>
1007a5378:     	ldr	x9, [x8, #0x38]
1007a537c:     	ldr	x10, [x8, #0x20]
1007a5380:     	ldrsw	x11, [x10, #0xa8]
1007a5384:     	add	x10, x10, x11, lsl #1
1007a5388:     	add	x10, x10, #0xb8
1007a538c:     	cmp	x9, x10
1007a5390:     	b.lo	0x1007a53b4 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0xf4>
1007a5394:     	ldr	x9, [x22, #0x80]
1007a5398:     	cbz	x9, 0x1007a53b4 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0xf4>
1007a539c:     	ldr	x8, [x8, #0x28]
1007a53a0:     	str	x8, [x9, #0x10]
1007a53a4:     	cbz	x8, 0x1007a53b4 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0xf4>
1007a53a8:     	ldr	x9, [x8]
1007a53ac:     	add	x9, x9, #0x1
1007a53b0:     	str	x9, [x8]
1007a53b4:     	str	wzr, [x22, #0x40]
1007a53b8:     	ldr	x8, [x22]
1007a53bc:     	add	x8, x8, #0x1
1007a53c0:     	str	x8, [x22]
1007a53c4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a53c8:     	ldr	x2, [x8, #0x888]
1007a53cc:     	mov	x0, x21
1007a53d0:     	mov	x1, x20
1007a53d4:     	mov	x3, x19
1007a53d8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1007a53dc:     	cbz	w0, 0x1007a5488 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x1c8>
1007a53e0:     	ldr	x8, [x21, #0x38]
1007a53e4:     	ldr	x9, [x8, #0x8]
1007a53e8:     	ldp	x21, x9, [x9, #0x28]
1007a53ec:     	str	x9, [x8, #0x8]
1007a53f0:     	mov	w8, #-0x1               ; =-1
1007a53f4:     	str	w8, [x21, #0x40]
1007a53f8:     	ldr	x0, [x21, #0x10]
1007a53fc:     	cbz	x0, 0x1007a5414 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x154>
1007a5400:     	str	xzr, [x21, #0x10]
1007a5404:     	ldr	x8, [x0]
1007a5408:     	subs	x8, x8, #0x1
1007a540c:     	str	x8, [x0]
1007a5410:     	b.eq	0x1007a54f0 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x230>
1007a5414:     	ldr	x8, [x21]
1007a5418:     	subs	x8, x8, #0x1
1007a541c:     	str	x8, [x21]
1007a5420:     	b.ne	0x1007a5434 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x174>
1007a5424:     	ldr	x8, [x21, #0x8]
1007a5428:     	ldr	x8, [x8, #0x30]
1007a542c:     	mov	x0, x21
1007a5430:     	blr	x8
1007a5434:     	str	xzr, [x21, #0x88]
1007a5438:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a543c:     	ldr	x8, [x8, #0x388]
1007a5440:     	ldr	x9, [x8]
1007a5444:     	add	x9, x9, #0x1
1007a5448:     	str	x9, [x8]
1007a544c:     	ldr	x8, [x20]
1007a5450:     	subs	x8, x8, #0x1
1007a5454:     	str	x8, [x20]
1007a5458:     	b.ne	0x1007a546c <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x1ac>
1007a545c:     	ldr	x8, [x20, #0x8]
1007a5460:     	ldr	x8, [x8, #0x30]
1007a5464:     	mov	x0, x20
1007a5468:     	blr	x8
1007a546c:     	ldr	x8, [x19]
1007a5470:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a5474:     	ldr	x0, [x0, #0x388]
1007a5478:     	subs	x8, x8, #0x1
1007a547c:     	str	x8, [x19]
1007a5480:     	b.ne	0x1007a56d0 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x410>
1007a5484:     	b	0x1007a56b8 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x3f8>
1007a5488:     	ldr	q0, [x21, #0x60]
1007a548c:     	str	q0, [sp, #0x10]
1007a5490:     	ldr	x24, [x21, #0x70]
1007a5494:     	stp	xzr, xzr, [x21, #0x68]
1007a5498:     	str	xzr, [x21, #0x60]
1007a549c:     	cbz	x24, 0x1007a54dc <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x21c>
1007a54a0:     	ldr	x8, [x24, #0x18]
1007a54a4:     	cmp	x8, x22
1007a54a8:     	b.eq	0x1007a5510 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x250>
1007a54ac:     	mov	x0, x22
1007a54b0:     	mov	w1, #0x8                ; =8
1007a54b4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a54b8:     	mov	x23, x0
1007a54bc:     	str	x24, [x0, #0x10]
1007a54c0:     	ldr	x8, [x24]
1007a54c4:     	cbnz	x8, 0x1007a5514 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x254>
1007a54c8:     	ldr	x8, [x24, #0x8]
1007a54cc:     	ldr	x8, [x8, #0x30]
1007a54d0:     	mov	x0, x24
1007a54d4:     	blr	x8
1007a54d8:     	b	0x1007a5514 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x254>
1007a54dc:     	mov	x0, x22
1007a54e0:     	mov	w1, #0x8                ; =8
1007a54e4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a54e8:     	mov	x23, x0
1007a54ec:     	b	0x1007a5514 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x254>
1007a54f0:     	ldr	x8, [x0, #0x8]
1007a54f4:     	ldr	x8, [x8, #0x30]
1007a54f8:     	blr	x8
1007a54fc:     	ldr	x8, [x21]
1007a5500:     	subs	x8, x8, #0x1
1007a5504:     	str	x8, [x21]
1007a5508:     	b.ne	0x1007a5434 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x174>
1007a550c:     	b	0x1007a5424 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x164>
1007a5510:     	mov	x23, x24
1007a5514:     	stp	x20, x19, [sp]
1007a5518:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007a551c:     	add	x1, x1, #0x9e6
1007a5520:     	mov	x0, x22
1007a5524:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007a5528:     	ldr	x0, [x25, #0x850]
1007a552c:     	cmp	x22, x0
1007a5530:     	b.ne	0x1007a5554 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x294>
1007a5534:     	ldr	x8, [x0]
1007a5538:     	subs	x8, x8, #0x1
1007a553c:     	str	x8, [x0]
1007a5540:     	b.ne	0x1007a5550 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x290>
1007a5544:     	ldr	x8, [x0, #0x8]
1007a5548:     	ldr	x8, [x8, #0x30]
1007a554c:     	blr	x8
1007a5550:     	str	xzr, [x25, #0x850]
1007a5554:     	ldr	x8, [x21, #0x38]
1007a5558:     	ldr	x9, [x8, #0x8]
1007a555c:     	ldp	x22, x9, [x9, #0x28]
1007a5560:     	str	x9, [x8, #0x8]
1007a5564:     	mov	w8, #-0x1               ; =-1
1007a5568:     	str	w8, [x22, #0x40]
1007a556c:     	ldr	x0, [x22, #0x10]
1007a5570:     	cbz	x0, 0x1007a5588 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x2c8>
1007a5574:     	str	xzr, [x22, #0x10]
1007a5578:     	ldr	x8, [x0]
1007a557c:     	subs	x8, x8, #0x1
1007a5580:     	str	x8, [x0]
1007a5584:     	b.eq	0x1007a55d8 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x318>
1007a5588:     	ldr	x8, [x22]
1007a558c:     	subs	x8, x8, #0x1
1007a5590:     	str	x8, [x22]
1007a5594:     	b.eq	0x1007a55f4 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x334>
1007a5598:     	str	xzr, [x22, #0x88]
1007a559c:     	ldr	x8, [x20]
1007a55a0:     	subs	x8, x8, #0x1
1007a55a4:     	str	x8, [x20]
1007a55a8:     	b.eq	0x1007a5618 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x358>
1007a55ac:     	ldr	x8, [x19]
1007a55b0:     	subs	x8, x8, #0x1
1007a55b4:     	str	x8, [x19]
1007a55b8:     	b.eq	0x1007a5638 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x378>
1007a55bc:     	ldp	x0, x20, [x21, #0x60]
1007a55c0:     	ldr	x19, [x21, #0x70]
1007a55c4:     	ldr	q0, [sp, #0x10]
1007a55c8:     	str	q0, [x21, #0x60]
1007a55cc:     	str	x23, [x21, #0x70]
1007a55d0:     	cbnz	x0, 0x1007a5660 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x3a0>
1007a55d4:     	b	0x1007a567c <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x3bc>
1007a55d8:     	ldr	x8, [x0, #0x8]
1007a55dc:     	ldr	x8, [x8, #0x30]
1007a55e0:     	blr	x8
1007a55e4:     	ldr	x8, [x22]
1007a55e8:     	subs	x8, x8, #0x1
1007a55ec:     	str	x8, [x22]
1007a55f0:     	b.ne	0x1007a5598 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x2d8>
1007a55f4:     	ldr	x8, [x22, #0x8]
1007a55f8:     	ldr	x8, [x8, #0x30]
1007a55fc:     	mov	x0, x22
1007a5600:     	blr	x8
1007a5604:     	str	xzr, [x22, #0x88]
1007a5608:     	ldr	x8, [x20]
1007a560c:     	subs	x8, x8, #0x1
1007a5610:     	str	x8, [x20]
1007a5614:     	b.ne	0x1007a55ac <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x2ec>
1007a5618:     	ldr	x8, [x20, #0x8]
1007a561c:     	ldr	x8, [x8, #0x30]
1007a5620:     	mov	x0, x20
1007a5624:     	blr	x8
1007a5628:     	ldr	x8, [x19]
1007a562c:     	subs	x8, x8, #0x1
1007a5630:     	str	x8, [x19]
1007a5634:     	b.ne	0x1007a55bc <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x2fc>
1007a5638:     	ldr	x8, [x19, #0x8]
1007a563c:     	ldr	x8, [x8, #0x30]
1007a5640:     	mov	x0, x19
1007a5644:     	blr	x8
1007a5648:     	ldp	x0, x20, [x21, #0x60]
1007a564c:     	ldr	x19, [x21, #0x70]
1007a5650:     	ldr	q0, [sp, #0x10]
1007a5654:     	str	q0, [x21, #0x60]
1007a5658:     	str	x23, [x21, #0x70]
1007a565c:     	cbz	x0, 0x1007a567c <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x3bc>
1007a5660:     	ldr	x8, [x0]
1007a5664:     	subs	x8, x8, #0x1
1007a5668:     	str	x8, [x0]
1007a566c:     	b.ne	0x1007a567c <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x3bc>
1007a5670:     	ldr	x8, [x0, #0x8]
1007a5674:     	ldr	x8, [x8, #0x30]
1007a5678:     	blr	x8
1007a567c:     	cbz	x20, 0x1007a56a0 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x3e0>
1007a5680:     	ldr	x8, [x20]
1007a5684:     	subs	x8, x8, #0x1
1007a5688:     	str	x8, [x20]
1007a568c:     	b.ne	0x1007a56a0 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x3e0>
1007a5690:     	ldr	x8, [x20, #0x8]
1007a5694:     	ldr	x8, [x8, #0x30]
1007a5698:     	mov	x0, x20
1007a569c:     	blr	x8
1007a56a0:     	mov	x0, #0x0                ; =0
1007a56a4:     	cbz	x19, 0x1007a56d0 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x410>
1007a56a8:     	ldr	x8, [x19]
1007a56ac:     	subs	x8, x8, #0x1
1007a56b0:     	str	x8, [x19]
1007a56b4:     	b.ne	0x1007a56d0 <_impl_backend$services$cli_provider_route_service$$$function__1___init__+0x410>
1007a56b8:     	ldr	x8, [x19, #0x8]
1007a56bc:     	ldr	x8, [x8, #0x30]
1007a56c0:     	mov	x20, x0
1007a56c4:     	mov	x0, x19
1007a56c8:     	blr	x8
1007a56cc:     	mov	x0, x20
1007a56d0:     	ldp	x29, x30, [sp, #0x60]
1007a56d4:     	ldp	x20, x19, [sp, #0x50]
1007a56d8:     	ldp	x22, x21, [sp, #0x40]
1007a56dc:     	ldp	x24, x23, [sp, #0x30]
1007a56e0:     	ldp	x26, x25, [sp, #0x20]
1007a56e4:     	add	sp, sp, #0x70
1007a56e8:     	ret

00000001007a56ec <_impl_backend$services$cli_provider_route_service$$$function__2__json_ok>:
1007a56ec:     	stp	x24, x23, [sp, #-0x40]!
1007a56f0:     	stp	x22, x21, [sp, #0x10]
1007a56f4:     	stp	x20, x19, [sp, #0x20]
1007a56f8:     	stp	x29, x30, [sp, #0x30]
1007a56fc:     	add	x29, sp, #0x30
1007a5700:     	ldr	x19, [x2]
1007a5704:     	adrp	x23, 0x102602000 <__MergedGlobals.79>
1007a5708:     	add	x23, x23, #0x890
1007a570c:     	ldp	x21, x22, [x23]
1007a5710:     	mov	w0, #0x2                ; =2
1007a5714:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1007a5718:     	mov	x20, x0
1007a571c:     	mov	x1, x21
1007a5720:     	mov	x2, x22
1007a5724:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007a5728:     	ldr	x1, [x23, #0x10]
1007a572c:     	mov	x0, x20
1007a5730:     	mov	x2, x19
1007a5734:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007a5738:     	ldr	x8, [x19]
1007a573c:     	subs	x8, x8, #0x1
1007a5740:     	str	x8, [x19]
1007a5744:     	b.eq	0x1007a5760 <_impl_backend$services$cli_provider_route_service$$$function__2__json_ok+0x74>
1007a5748:     	mov	x0, x20
1007a574c:     	ldp	x29, x30, [sp, #0x30]
1007a5750:     	ldp	x20, x19, [sp, #0x20]
1007a5754:     	ldp	x22, x21, [sp, #0x10]
1007a5758:     	ldp	x24, x23, [sp], #0x40
1007a575c:     	ret
1007a5760:     	ldr	x8, [x19, #0x8]
1007a5764:     	ldr	x8, [x8, #0x30]
1007a5768:     	mov	x0, x19
1007a576c:     	blr	x8
1007a5770:     	mov	x0, x20
1007a5774:     	ldp	x29, x30, [sp, #0x30]
1007a5778:     	ldp	x20, x19, [sp, #0x20]
1007a577c:     	ldp	x22, x21, [sp, #0x10]
1007a5780:     	ldp	x24, x23, [sp], #0x40
1007a5784:     	ret

00000001007a5788 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err>:
1007a5788:     	sub	sp, sp, #0x80
1007a578c:     	stp	x28, x27, [sp, #0x20]
1007a5790:     	stp	x26, x25, [sp, #0x30]
1007a5794:     	stp	x24, x23, [sp, #0x40]
1007a5798:     	stp	x22, x21, [sp, #0x50]
1007a579c:     	stp	x20, x19, [sp, #0x60]
1007a57a0:     	stp	x29, x30, [sp, #0x70]
1007a57a4:     	add	x29, sp, #0x70
1007a57a8:     	mov	x21, x0
1007a57ac:     	ldp	x20, x19, [x2]
1007a57b0:     	adrp	x26, 0x102602000 <__MergedGlobals.79>
1007a57b4:     	ldr	x22, [x26, #0x858]
1007a57b8:     	cbz	x22, 0x1007a57f8 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x70>
1007a57bc:     	ldr	x8, [x22]
1007a57c0:     	cmp	x8, #0x2
1007a57c4:     	b.lt	0x1007a57d4 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x4c>
1007a57c8:     	sub	x8, x8, #0x1
1007a57cc:     	str	x8, [x22]
1007a57d0:     	b	0x1007a57f8 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x70>
1007a57d4:     	ldr	x9, [x22, #0x10]
1007a57d8:     	cbz	x9, 0x1007a5820 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x98>
1007a57dc:     	subs	x8, x8, #0x1
1007a57e0:     	str	x8, [x22]
1007a57e4:     	b.ne	0x1007a57f8 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x70>
1007a57e8:     	ldr	x8, [x22, #0x8]
1007a57ec:     	ldr	x8, [x8, #0x30]
1007a57f0:     	mov	x0, x22
1007a57f4:     	blr	x8
1007a57f8:     	adrp	x23, 0x102602000 <__MergedGlobals.79>
1007a57fc:     	add	x23, x23, #0x820
1007a5800:     	ldr	x1, [x23]
1007a5804:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007a5808:     	ldr	x2, [x8, #0xa80]
1007a580c:     	mov	x0, x21
1007a5810:     	mov	w3, #0x10               ; =16
1007a5814:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007a5818:     	mov	x22, x0
1007a581c:     	str	x0, [x23, #0x38]
1007a5820:     	ldr	x9, [x21, #0x38]
1007a5824:     	add	x10, x22, #0x58
1007a5828:     	ldr	x8, [x9, #0x8]
1007a582c:     	str	x8, [x22, #0x88]
1007a5830:     	str	x10, [x9, #0x8]
1007a5834:     	cbz	x8, 0x1007a5880 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0xf8>
1007a5838:     	ldrb	w9, [x8, #0x45]
1007a583c:     	cmp	w9, #0x1
1007a5840:     	b.eq	0x1007a5860 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0xd8>
1007a5844:     	ldr	x9, [x8, #0x38]
1007a5848:     	ldr	x10, [x8, #0x20]
1007a584c:     	ldrsw	x11, [x10, #0xa8]
1007a5850:     	add	x10, x10, x11, lsl #1
1007a5854:     	add	x10, x10, #0xb8
1007a5858:     	cmp	x9, x10
1007a585c:     	b.lo	0x1007a5880 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0xf8>
1007a5860:     	ldr	x9, [x22, #0x80]
1007a5864:     	cbz	x9, 0x1007a5880 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0xf8>
1007a5868:     	ldr	x8, [x8, #0x28]
1007a586c:     	str	x8, [x9, #0x10]
1007a5870:     	cbz	x8, 0x1007a5880 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0xf8>
1007a5874:     	ldr	x9, [x8]
1007a5878:     	add	x9, x9, #0x1
1007a587c:     	str	x9, [x8]
1007a5880:     	str	wzr, [x22, #0x40]
1007a5884:     	ldr	x8, [x22]
1007a5888:     	add	x8, x8, #0x1
1007a588c:     	str	x8, [x22]
1007a5890:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
1007a5894:     	add	x27, x27, #0x890
1007a5898:     	ldr	x24, [x27]
1007a589c:     	ldr	x25, [x27, #0x18]
1007a58a0:     	mov	w0, #0x3                ; =3
1007a58a4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1007a58a8:     	mov	x23, x0
1007a58ac:     	mov	x1, x24
1007a58b0:     	mov	x2, x25
1007a58b4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007a58b8:     	ldr	x25, [x27, #0x20]
1007a58bc:     	mov	x0, x20
1007a58c0:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
1007a58c4:     	cbz	x0, 0x1007a5908 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x180>
1007a58c8:     	mov	x24, x0
1007a58cc:     	mov	x0, x23
1007a58d0:     	mov	x1, x25
1007a58d4:     	mov	x2, x24
1007a58d8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007a58dc:     	ldr	x8, [x24]
1007a58e0:     	subs	x8, x8, #0x1
1007a58e4:     	str	x8, [x24]
1007a58e8:     	b.eq	0x1007a5910 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x188>
1007a58ec:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a58f0:     	ldr	x24, [x8, #0x8b8]
1007a58f4:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a58f8:     	ldr	x0, [x0, #0x3a0]
1007a58fc:     	cmp	x19, x0
1007a5900:     	b.ne	0x1007a5938 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x1b0>
1007a5904:     	b	0x1007a59f4 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x26c>
1007a5908:     	mov	w24, #0x12              ; =18
1007a590c:     	b	0x1007a5a90 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x308>
1007a5910:     	ldr	x8, [x24, #0x8]
1007a5914:     	ldr	x8, [x8, #0x30]
1007a5918:     	mov	x0, x24
1007a591c:     	blr	x8
1007a5920:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a5924:     	ldr	x24, [x8, #0x8b8]
1007a5928:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a592c:     	ldr	x0, [x0, #0x3a0]
1007a5930:     	cmp	x19, x0
1007a5934:     	b.eq	0x1007a59f4 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x26c>
1007a5938:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a593c:     	ldr	x8, [x8, #0x380]
1007a5940:     	cmp	x19, x8
1007a5944:     	b.eq	0x1007a59e8 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x260>
1007a5948:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a594c:     	ldr	x8, [x8, #0x388]
1007a5950:     	cmp	x19, x8
1007a5954:     	b.eq	0x1007a59e8 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x260>
1007a5958:     	ldr	x8, [x19, #0x8]
1007a595c:     	ldr	x9, [x8, #0x60]
1007a5960:     	cbz	x9, 0x1007a5988 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x200>
1007a5964:     	ldr	x9, [x9, #0x48]
1007a5968:     	cbz	x9, 0x1007a5988 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x200>
1007a596c:     	mov	x0, x19
1007a5970:     	blr	x9
1007a5974:     	sxtw	x8, w0
1007a5978:     	mov	x0, x19
1007a597c:     	cmp	x8, #0x0
1007a5980:     	b.gt	0x1007a59f4 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x26c>
1007a5984:     	b	0x1007a59e4 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x25c>
1007a5988:     	ldr	x9, [x8, #0x70]
1007a598c:     	cbz	x9, 0x1007a59b4 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x22c>
1007a5990:     	ldr	x9, [x9]
1007a5994:     	cbz	x9, 0x1007a59b4 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x22c>
1007a5998:     	mov	x0, x19
1007a599c:     	blr	x9
1007a59a0:     	mov	x8, x0
1007a59a4:     	mov	x0, x19
1007a59a8:     	cmp	x8, #0x0
1007a59ac:     	b.gt	0x1007a59f4 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x26c>
1007a59b0:     	b	0x1007a59e4 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x25c>
1007a59b4:     	ldr	x8, [x8, #0x68]
1007a59b8:     	mov	x0, x19
1007a59bc:     	cbz	x8, 0x1007a59f4 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x26c>
1007a59c0:     	ldr	x8, [x8]
1007a59c4:     	mov	x0, x19
1007a59c8:     	cbz	x8, 0x1007a59f4 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x26c>
1007a59cc:     	mov	x0, x19
1007a59d0:     	blr	x8
1007a59d4:     	mov	x8, x0
1007a59d8:     	mov	x0, x19
1007a59dc:     	cmp	x8, #0x0
1007a59e0:     	b.gt	0x1007a59f4 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x26c>
1007a59e4:     	cbnz	x8, 0x1007a5a8c <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x304>
1007a59e8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007a59ec:     	add	x8, x8, #0xf78
1007a59f0:     	ldr	x0, [x8, #0x48]
1007a59f4:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007a59f8:     	cbz	x0, 0x1007a5a8c <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x304>
1007a59fc:     	mov	x25, x0
1007a5a00:     	mov	x0, x23
1007a5a04:     	mov	x1, x24
1007a5a08:     	mov	x2, x25
1007a5a0c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007a5a10:     	ldr	x8, [x25]
1007a5a14:     	subs	x8, x8, #0x1
1007a5a18:     	str	x8, [x25]
1007a5a1c:     	b.ne	0x1007a5a30 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x2a8>
1007a5a20:     	ldr	x8, [x25, #0x8]
1007a5a24:     	ldr	x8, [x8, #0x30]
1007a5a28:     	mov	x0, x25
1007a5a2c:     	blr	x8
1007a5a30:     	ldr	x8, [x21, #0x38]
1007a5a34:     	ldr	x9, [x8, #0x8]
1007a5a38:     	ldp	x21, x9, [x9, #0x28]
1007a5a3c:     	str	x9, [x8, #0x8]
1007a5a40:     	mov	w8, #-0x1               ; =-1
1007a5a44:     	str	w8, [x21, #0x40]
1007a5a48:     	ldr	x0, [x21, #0x10]
1007a5a4c:     	cbz	x0, 0x1007a5a64 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x2dc>
1007a5a50:     	str	xzr, [x21, #0x10]
1007a5a54:     	ldr	x8, [x0]
1007a5a58:     	subs	x8, x8, #0x1
1007a5a5c:     	str	x8, [x0]
1007a5a60:     	b.eq	0x1007a5cb8 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x530>
1007a5a64:     	ldr	x8, [x21]
1007a5a68:     	subs	x8, x8, #0x1
1007a5a6c:     	str	x8, [x21]
1007a5a70:     	b.eq	0x1007a5cd4 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x54c>
1007a5a74:     	str	xzr, [x21, #0x88]
1007a5a78:     	ldr	x8, [x20]
1007a5a7c:     	subs	x8, x8, #0x1
1007a5a80:     	str	x8, [x20]
1007a5a84:     	b.ne	0x1007a5d08 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x580>
1007a5a88:     	b	0x1007a5cf8 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x570>
1007a5a8c:     	mov	w24, #0x13              ; =19
1007a5a90:     	ldr	q0, [x21, #0x60]
1007a5a94:     	str	q0, [sp, #0x10]
1007a5a98:     	ldr	x25, [x21, #0x70]
1007a5a9c:     	stp	xzr, xzr, [x21, #0x68]
1007a5aa0:     	str	xzr, [x21, #0x60]
1007a5aa4:     	ldr	x8, [x23]
1007a5aa8:     	subs	x8, x8, #0x1
1007a5aac:     	str	x8, [x23]
1007a5ab0:     	b.eq	0x1007a5af4 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x36c>
1007a5ab4:     	cbz	x25, 0x1007a5b08 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x380>
1007a5ab8:     	ldr	x8, [x25, #0x18]
1007a5abc:     	cmp	x8, x22
1007a5ac0:     	b.eq	0x1007a5b1c <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x394>
1007a5ac4:     	mov	x0, x22
1007a5ac8:     	mov	x1, x24
1007a5acc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a5ad0:     	mov	x23, x0
1007a5ad4:     	str	x25, [x0, #0x10]
1007a5ad8:     	ldr	x8, [x25]
1007a5adc:     	cbnz	x8, 0x1007a5b20 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x398>
1007a5ae0:     	ldr	x8, [x25, #0x8]
1007a5ae4:     	ldr	x8, [x8, #0x30]
1007a5ae8:     	mov	x0, x25
1007a5aec:     	blr	x8
1007a5af0:     	b	0x1007a5b20 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x398>
1007a5af4:     	ldr	x8, [x23, #0x8]
1007a5af8:     	ldr	x8, [x8, #0x30]
1007a5afc:     	mov	x0, x23
1007a5b00:     	blr	x8
1007a5b04:     	cbnz	x25, 0x1007a5ab8 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x330>
1007a5b08:     	mov	x0, x22
1007a5b0c:     	mov	x1, x24
1007a5b10:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a5b14:     	mov	x23, x0
1007a5b18:     	b	0x1007a5b20 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x398>
1007a5b1c:     	mov	x23, x25
1007a5b20:     	stp	x20, x19, [sp]
1007a5b24:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007a5b28:     	add	x1, x1, #0x9e6
1007a5b2c:     	mov	x0, x22
1007a5b30:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007a5b34:     	ldr	x0, [x26, #0x858]
1007a5b38:     	cmp	x22, x0
1007a5b3c:     	b.ne	0x1007a5b60 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x3d8>
1007a5b40:     	ldr	x8, [x0]
1007a5b44:     	subs	x8, x8, #0x1
1007a5b48:     	str	x8, [x0]
1007a5b4c:     	b.ne	0x1007a5b5c <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x3d4>
1007a5b50:     	ldr	x8, [x0, #0x8]
1007a5b54:     	ldr	x8, [x8, #0x30]
1007a5b58:     	blr	x8
1007a5b5c:     	str	xzr, [x26, #0x858]
1007a5b60:     	ldr	x8, [x21, #0x38]
1007a5b64:     	ldr	x9, [x8, #0x8]
1007a5b68:     	ldp	x22, x9, [x9, #0x28]
1007a5b6c:     	str	x9, [x8, #0x8]
1007a5b70:     	mov	w8, #-0x1               ; =-1
1007a5b74:     	str	w8, [x22, #0x40]
1007a5b78:     	ldr	x0, [x22, #0x10]
1007a5b7c:     	cbz	x0, 0x1007a5b94 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x40c>
1007a5b80:     	str	xzr, [x22, #0x10]
1007a5b84:     	ldr	x8, [x0]
1007a5b88:     	subs	x8, x8, #0x1
1007a5b8c:     	str	x8, [x0]
1007a5b90:     	b.eq	0x1007a5be4 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x45c>
1007a5b94:     	ldr	x8, [x22]
1007a5b98:     	subs	x8, x8, #0x1
1007a5b9c:     	str	x8, [x22]
1007a5ba0:     	b.eq	0x1007a5c00 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x478>
1007a5ba4:     	str	xzr, [x22, #0x88]
1007a5ba8:     	ldr	x8, [x20]
1007a5bac:     	subs	x8, x8, #0x1
1007a5bb0:     	str	x8, [x20]
1007a5bb4:     	b.eq	0x1007a5c24 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x49c>
1007a5bb8:     	ldr	x8, [x19]
1007a5bbc:     	subs	x8, x8, #0x1
1007a5bc0:     	str	x8, [x19]
1007a5bc4:     	b.eq	0x1007a5c44 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x4bc>
1007a5bc8:     	ldp	x0, x20, [x21, #0x60]
1007a5bcc:     	ldr	x19, [x21, #0x70]
1007a5bd0:     	ldr	q0, [sp, #0x10]
1007a5bd4:     	str	q0, [x21, #0x60]
1007a5bd8:     	str	x23, [x21, #0x70]
1007a5bdc:     	cbnz	x0, 0x1007a5c6c <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x4e4>
1007a5be0:     	b	0x1007a5c88 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x500>
1007a5be4:     	ldr	x8, [x0, #0x8]
1007a5be8:     	ldr	x8, [x8, #0x30]
1007a5bec:     	blr	x8
1007a5bf0:     	ldr	x8, [x22]
1007a5bf4:     	subs	x8, x8, #0x1
1007a5bf8:     	str	x8, [x22]
1007a5bfc:     	b.ne	0x1007a5ba4 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x41c>
1007a5c00:     	ldr	x8, [x22, #0x8]
1007a5c04:     	ldr	x8, [x8, #0x30]
1007a5c08:     	mov	x0, x22
1007a5c0c:     	blr	x8
1007a5c10:     	str	xzr, [x22, #0x88]
1007a5c14:     	ldr	x8, [x20]
1007a5c18:     	subs	x8, x8, #0x1
1007a5c1c:     	str	x8, [x20]
1007a5c20:     	b.ne	0x1007a5bb8 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x430>
1007a5c24:     	ldr	x8, [x20, #0x8]
1007a5c28:     	ldr	x8, [x8, #0x30]
1007a5c2c:     	mov	x0, x20
1007a5c30:     	blr	x8
1007a5c34:     	ldr	x8, [x19]
1007a5c38:     	subs	x8, x8, #0x1
1007a5c3c:     	str	x8, [x19]
1007a5c40:     	b.ne	0x1007a5bc8 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x440>
1007a5c44:     	ldr	x8, [x19, #0x8]
1007a5c48:     	ldr	x8, [x8, #0x30]
1007a5c4c:     	mov	x0, x19
1007a5c50:     	blr	x8
1007a5c54:     	ldp	x0, x20, [x21, #0x60]
1007a5c58:     	ldr	x19, [x21, #0x70]
1007a5c5c:     	ldr	q0, [sp, #0x10]
1007a5c60:     	str	q0, [x21, #0x60]
1007a5c64:     	str	x23, [x21, #0x70]
1007a5c68:     	cbz	x0, 0x1007a5c88 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x500>
1007a5c6c:     	ldr	x8, [x0]
1007a5c70:     	subs	x8, x8, #0x1
1007a5c74:     	str	x8, [x0]
1007a5c78:     	b.ne	0x1007a5c88 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x500>
1007a5c7c:     	ldr	x8, [x0, #0x8]
1007a5c80:     	ldr	x8, [x8, #0x30]
1007a5c84:     	blr	x8
1007a5c88:     	cbz	x20, 0x1007a5cac <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x524>
1007a5c8c:     	ldr	x8, [x20]
1007a5c90:     	subs	x8, x8, #0x1
1007a5c94:     	str	x8, [x20]
1007a5c98:     	b.ne	0x1007a5cac <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x524>
1007a5c9c:     	ldr	x8, [x20, #0x8]
1007a5ca0:     	ldr	x8, [x8, #0x30]
1007a5ca4:     	mov	x0, x20
1007a5ca8:     	blr	x8
1007a5cac:     	mov	x23, #0x0               ; =0
1007a5cb0:     	cbnz	x19, 0x1007a5d08 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x580>
1007a5cb4:     	b	0x1007a5d28 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x5a0>
1007a5cb8:     	ldr	x8, [x0, #0x8]
1007a5cbc:     	ldr	x8, [x8, #0x30]
1007a5cc0:     	blr	x8
1007a5cc4:     	ldr	x8, [x21]
1007a5cc8:     	subs	x8, x8, #0x1
1007a5ccc:     	str	x8, [x21]
1007a5cd0:     	b.ne	0x1007a5a74 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x2ec>
1007a5cd4:     	ldr	x8, [x21, #0x8]
1007a5cd8:     	ldr	x8, [x8, #0x30]
1007a5cdc:     	mov	x0, x21
1007a5ce0:     	blr	x8
1007a5ce4:     	str	xzr, [x21, #0x88]
1007a5ce8:     	ldr	x8, [x20]
1007a5cec:     	subs	x8, x8, #0x1
1007a5cf0:     	str	x8, [x20]
1007a5cf4:     	b.ne	0x1007a5d08 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x580>
1007a5cf8:     	ldr	x8, [x20, #0x8]
1007a5cfc:     	ldr	x8, [x8, #0x30]
1007a5d00:     	mov	x0, x20
1007a5d04:     	blr	x8
1007a5d08:     	ldr	x8, [x19]
1007a5d0c:     	subs	x8, x8, #0x1
1007a5d10:     	str	x8, [x19]
1007a5d14:     	b.ne	0x1007a5d28 <_impl_backend$services$cli_provider_route_service$$$function__3__json_err+0x5a0>
1007a5d18:     	ldr	x8, [x19, #0x8]
1007a5d1c:     	ldr	x8, [x8, #0x30]
1007a5d20:     	mov	x0, x19
1007a5d24:     	blr	x8
1007a5d28:     	mov	x0, x23
1007a5d2c:     	ldp	x29, x30, [sp, #0x70]
1007a5d30:     	ldp	x20, x19, [sp, #0x60]
1007a5d34:     	ldp	x22, x21, [sp, #0x50]
1007a5d38:     	ldp	x24, x23, [sp, #0x40]
1007a5d3c:     	ldp	x26, x25, [sp, #0x30]
1007a5d40:     	ldp	x28, x27, [sp, #0x20]
1007a5d44:     	add	sp, sp, #0x80
1007a5d48:     	ret

00000001007a5e0c <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object>:
1007a5e0c:     	sub	sp, sp, #0xf0
1007a5e10:     	stp	x26, x25, [sp, #0xa0]
1007a5e14:     	stp	x24, x23, [sp, #0xb0]
1007a5e18:     	stp	x22, x21, [sp, #0xc0]
1007a5e1c:     	stp	x20, x19, [sp, #0xd0]
1007a5e20:     	stp	x29, x30, [sp, #0xe0]
1007a5e24:     	add	x29, sp, #0xe0
1007a5e28:     	mov	x21, x0
1007a5e2c:     	ldp	x20, x19, [x2]
1007a5e30:     	stp	xzr, xzr, [x29, #-0x60]
1007a5e34:     	stur	xzr, [x29, #-0x50]
1007a5e38:     	adrp	x25, 0x102602000 <__MergedGlobals.79>
1007a5e3c:     	ldr	x22, [x25, #0x860]
1007a5e40:     	cbz	x22, 0x1007a5e80 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x74>
1007a5e44:     	ldr	x8, [x22]
1007a5e48:     	cmp	x8, #0x2
1007a5e4c:     	b.lt	0x1007a5e5c <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x50>
1007a5e50:     	sub	x8, x8, #0x1
1007a5e54:     	str	x8, [x22]
1007a5e58:     	b	0x1007a5e80 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x74>
1007a5e5c:     	ldr	x9, [x22, #0x10]
1007a5e60:     	cbz	x9, 0x1007a5ea8 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x9c>
1007a5e64:     	subs	x8, x8, #0x1
1007a5e68:     	str	x8, [x22]
1007a5e6c:     	b.ne	0x1007a5e80 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x74>
1007a5e70:     	ldr	x8, [x22, #0x8]
1007a5e74:     	ldr	x8, [x8, #0x30]
1007a5e78:     	mov	x0, x22
1007a5e7c:     	blr	x8
1007a5e80:     	adrp	x23, 0x102602000 <__MergedGlobals.79>
1007a5e84:     	add	x23, x23, #0x830
1007a5e88:     	ldr	x1, [x23]
1007a5e8c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007a5e90:     	ldr	x2, [x8, #0xa80]
1007a5e94:     	mov	x0, x21
1007a5e98:     	mov	w3, #0x18               ; =24
1007a5e9c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007a5ea0:     	mov	x22, x0
1007a5ea4:     	str	x0, [x23, #0x30]
1007a5ea8:     	ldr	x9, [x21, #0x38]
1007a5eac:     	add	x10, x22, #0x58
1007a5eb0:     	ldr	x8, [x9, #0x8]
1007a5eb4:     	str	x8, [x22, #0x88]
1007a5eb8:     	str	x10, [x9, #0x8]
1007a5ebc:     	cbz	x8, 0x1007a5f08 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0xfc>
1007a5ec0:     	ldrb	w9, [x8, #0x45]
1007a5ec4:     	cmp	w9, #0x1
1007a5ec8:     	b.eq	0x1007a5ee8 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0xdc>
1007a5ecc:     	ldr	x9, [x8, #0x38]
1007a5ed0:     	ldr	x10, [x8, #0x20]
1007a5ed4:     	ldrsw	x11, [x10, #0xa8]
1007a5ed8:     	add	x10, x10, x11, lsl #1
1007a5edc:     	add	x10, x10, #0xb8
1007a5ee0:     	cmp	x9, x10
1007a5ee4:     	b.lo	0x1007a5f08 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0xfc>
1007a5ee8:     	ldr	x9, [x22, #0x80]
1007a5eec:     	cbz	x9, 0x1007a5f08 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0xfc>
1007a5ef0:     	ldr	x8, [x8, #0x28]
1007a5ef4:     	str	x8, [x9, #0x10]
1007a5ef8:     	cbz	x8, 0x1007a5f08 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0xfc>
1007a5efc:     	ldr	x9, [x8]
1007a5f00:     	add	x9, x9, #0x1
1007a5f04:     	str	x9, [x8]
1007a5f08:     	str	wzr, [x22, #0x40]
1007a5f0c:     	ldr	x8, [x22]
1007a5f10:     	add	x8, x8, #0x1
1007a5f14:     	str	x8, [x22]
1007a5f18:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a5f1c:     	ldr	x8, [x8, #0x3a0]
1007a5f20:     	cmp	x19, x8
1007a5f24:     	b.eq	0x1007a5fb8 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x1ac>
1007a5f28:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a5f2c:     	ldr	x8, [x8, #0x380]
1007a5f30:     	cmp	x19, x8
1007a5f34:     	b.eq	0x1007a6420 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x614>
1007a5f38:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a5f3c:     	ldr	x8, [x8, #0x388]
1007a5f40:     	cmp	x19, x8
1007a5f44:     	b.eq	0x1007a6420 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x614>
1007a5f48:     	ldr	x8, [x19, #0x8]
1007a5f4c:     	ldr	x9, [x8, #0x60]
1007a5f50:     	cbz	x9, 0x1007a5f74 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x168>
1007a5f54:     	ldr	x9, [x9, #0x48]
1007a5f58:     	cbz	x9, 0x1007a5f74 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x168>
1007a5f5c:     	mov	x0, x19
1007a5f60:     	blr	x9
1007a5f64:     	sxtw	x0, w0
1007a5f68:     	cmp	x0, #0x0
1007a5f6c:     	b.gt	0x1007a5fb8 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x1ac>
1007a5f70:     	b	0x1007a60d4 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x2c8>
1007a5f74:     	ldr	x9, [x8, #0x70]
1007a5f78:     	cbz	x9, 0x1007a5f98 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x18c>
1007a5f7c:     	ldr	x9, [x9]
1007a5f80:     	cbz	x9, 0x1007a5f98 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x18c>
1007a5f84:     	mov	x0, x19
1007a5f88:     	blr	x9
1007a5f8c:     	cmp	x0, #0x0
1007a5f90:     	b.gt	0x1007a5fb8 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x1ac>
1007a5f94:     	b	0x1007a60d4 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x2c8>
1007a5f98:     	ldr	x8, [x8, #0x68]
1007a5f9c:     	cbz	x8, 0x1007a5fb8 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x1ac>
1007a5fa0:     	ldr	x8, [x8]
1007a5fa4:     	cbz	x8, 0x1007a5fb8 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x1ac>
1007a5fa8:     	mov	x0, x19
1007a5fac:     	blr	x8
1007a5fb0:     	cmp	x0, #0x0
1007a5fb4:     	b.le	0x1007a60d4 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x2c8>
1007a5fb8:     	bl	0x1007a6798 <_module_var_accessor_backend$services$cli_provider_route_service$json>
1007a5fbc:     	cbz	x0, 0x1007a6758 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x94c>
1007a5fc0:     	mov	x1, x0
1007a5fc4:     	mov	w8, #0x19               ; =25
1007a5fc8:     	str	w8, [x22, #0x28]
1007a5fcc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a5fd0:     	ldr	x2, [x8, #0x8c8]
1007a5fd4:     	mov	x0, x21
1007a5fd8:     	mov	x3, x19
1007a5fdc:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007a5fe0:     	mov	x23, x0
1007a5fe4:     	cbz	x0, 0x1007a60d8 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x2cc>
1007a5fe8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a5fec:     	ldr	x1, [x1, #0x98]
1007a5ff0:     	mov	x0, x23
1007a5ff4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007a5ff8:     	cbz	w0, 0x1007a643c <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x630>
1007a5ffc:     	cmn	w0, #0x1
1007a6000:     	b.ne	0x1007a6038 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x22c>
1007a6004:     	ldr	q0, [x21, #0x60]
1007a6008:     	stur	q0, [x29, #-0x60]
1007a600c:     	ldr	x26, [x21, #0x70]
1007a6010:     	stur	x26, [x29, #-0x50]
1007a6014:     	stp	xzr, xzr, [x21, #0x68]
1007a6018:     	str	xzr, [x21, #0x60]
1007a601c:     	mov	w1, #0x1c               ; =28
1007a6020:     	cbnz	x26, 0x1007a6258 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x44c>
1007a6024:     	mov	x0, x22
1007a6028:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a602c:     	ldur	x8, [x29, #-0x50]
1007a6030:     	cbnz	x8, 0x1007a6284 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x478>
1007a6034:     	b	0x1007a62ac <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x4a0>
1007a6038:     	ldr	x8, [x21, #0x38]
1007a603c:     	ldr	x9, [x8, #0x8]
1007a6040:     	ldp	x22, x9, [x9, #0x28]
1007a6044:     	str	x9, [x8, #0x8]
1007a6048:     	mov	w8, #-0x1               ; =-1
1007a604c:     	str	w8, [x22, #0x40]
1007a6050:     	ldr	x0, [x22, #0x10]
1007a6054:     	cbz	x0, 0x1007a6078 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x26c>
1007a6058:     	str	xzr, [x22, #0x10]
1007a605c:     	ldr	x8, [x0]
1007a6060:     	subs	x8, x8, #0x1
1007a6064:     	str	x8, [x0]
1007a6068:     	b.ne	0x1007a6078 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x26c>
1007a606c:     	ldr	x8, [x0, #0x8]
1007a6070:     	ldr	x8, [x8, #0x30]
1007a6074:     	blr	x8
1007a6078:     	ldr	x8, [x22]
1007a607c:     	subs	x8, x8, #0x1
1007a6080:     	str	x8, [x22]
1007a6084:     	b.ne	0x1007a6098 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x28c>
1007a6088:     	ldr	x8, [x22, #0x8]
1007a608c:     	ldr	x8, [x8, #0x30]
1007a6090:     	mov	x0, x22
1007a6094:     	blr	x8
1007a6098:     	str	xzr, [x22, #0x88]
1007a609c:     	mov	x0, x21
1007a60a0:     	mov	w1, #0x2                ; =2
1007a60a4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007a60a8:     	mov	x24, x0
1007a60ac:     	ldr	x8, [x23]
1007a60b0:     	add	x8, x8, #0x1
1007a60b4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a60b8:     	ldr	x9, [x9, #0x388]
1007a60bc:     	str	x8, [x23]
1007a60c0:     	ldr	x8, [x9]
1007a60c4:     	add	x8, x8, #0x1
1007a60c8:     	str	x8, [x9]
1007a60cc:     	stp	x23, x9, [x0, #0x18]
1007a60d0:     	b	0x1007a658c <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x780>
1007a60d4:     	cbz	x0, 0x1007a6420 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x614>
1007a60d8:     	ldr	q0, [x21, #0x60]
1007a60dc:     	stur	q0, [x29, #-0x60]
1007a60e0:     	ldr	x8, [x21, #0x70]
1007a60e4:     	stur	x8, [x29, #-0x50]
1007a60e8:     	stp	xzr, xzr, [x21, #0x68]
1007a60ec:     	str	xzr, [x21, #0x60]
1007a60f0:     	ldur	q0, [x29, #-0x60]
1007a60f4:     	str	q0, [sp, #0x60]
1007a60f8:     	ldur	x8, [x29, #-0x50]
1007a60fc:     	str	x8, [sp, #0x70]
1007a6100:     	stp	xzr, xzr, [x29, #-0x58]
1007a6104:     	stur	xzr, [x29, #-0x60]
1007a6108:     	ldr	x26, [x21, #0x140]
1007a610c:     	cbz	x26, 0x1007a611c <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x310>
1007a6110:     	ldr	x8, [x26]
1007a6114:     	add	x8, x8, #0x1
1007a6118:     	str	x8, [x26]
1007a611c:     	ldr	x23, [sp, #0x70]
1007a6120:     	mov	x0, x22
1007a6124:     	mov	w1, #0x19               ; =25
1007a6128:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a612c:     	cbz	x23, 0x1007a6140 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x334>
1007a6130:     	str	x23, [x0, #0x10]
1007a6134:     	ldr	x8, [x23]
1007a6138:     	add	x8, x8, #0x1
1007a613c:     	str	x8, [x23]
1007a6140:     	ldr	x8, [sp, #0x70]
1007a6144:     	cbz	x8, 0x1007a6170 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x364>
1007a6148:     	ldr	x9, [x8]
1007a614c:     	subs	x9, x9, #0x1
1007a6150:     	str	x9, [x8]
1007a6154:     	b.ne	0x1007a6170 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x364>
1007a6158:     	ldr	x9, [x8, #0x8]
1007a615c:     	ldr	x9, [x9, #0x30]
1007a6160:     	mov	x23, x0
1007a6164:     	mov	x0, x8
1007a6168:     	blr	x9
1007a616c:     	mov	x0, x23
1007a6170:     	str	x0, [sp, #0x70]
1007a6174:     	add	x1, sp, #0x60
1007a6178:     	mov	x0, x21
1007a617c:     	bl	0x1007a68bc <_PUBLISH_CURRENT_EXCEPTION>
1007a6180:     	ldr	x8, [x21, #0x140]
1007a6184:     	ldr	x23, [x8, #0x8]
1007a6188:     	bl	0x1007a6798 <_module_var_accessor_backend$services$cli_provider_route_service$json>
1007a618c:     	cbz	x0, 0x1007a6770 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x964>
1007a6190:     	mov	x1, x0
1007a6194:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a6198:     	ldr	x2, [x8, #0x8d0]
1007a619c:     	mov	x0, x21
1007a61a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a61a4:     	cbz	x0, 0x1007a61dc <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x3d0>
1007a61a8:     	mov	x24, x0
1007a61ac:     	mov	x0, x21
1007a61b0:     	mov	x1, x23
1007a61b4:     	mov	x2, x24
1007a61b8:     	bl	0x1007a69fc <_EXCEPTION_MATCH_BOOL>
1007a61bc:     	mov	x23, x0
1007a61c0:     	ldr	x8, [x24]
1007a61c4:     	subs	x8, x8, #0x1
1007a61c8:     	str	x8, [x24]
1007a61cc:     	b.eq	0x1007a6630 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x824>
1007a61d0:     	cbz	w23, 0x1007a6644 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x838>
1007a61d4:     	cmn	w23, #0x1
1007a61d8:     	b.ne	0x1007a6678 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x86c>
1007a61dc:     	ldr	q0, [x21, #0x60]
1007a61e0:     	stur	q0, [x29, #-0x60]
1007a61e4:     	ldr	x8, [x21, #0x70]
1007a61e8:     	stur	x8, [x29, #-0x50]
1007a61ec:     	stp	xzr, xzr, [x21, #0x68]
1007a61f0:     	str	xzr, [x21, #0x60]
1007a61f4:     	mov	w1, #0x1a               ; =26
1007a61f8:     	ldur	q0, [x29, #-0x60]
1007a61fc:     	str	q0, [sp, #0x40]
1007a6200:     	ldur	x8, [x29, #-0x50]
1007a6204:     	str	x8, [sp, #0x50]
1007a6208:     	stp	xzr, xzr, [x29, #-0x58]
1007a620c:     	stur	xzr, [x29, #-0x60]
1007a6210:     	ldr	x0, [x21, #0x140]
1007a6214:     	str	x26, [x21, #0x140]
1007a6218:     	cbz	x0, 0x1007a6240 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x434>
1007a621c:     	ldr	x8, [x0]
1007a6220:     	subs	x8, x8, #0x1
1007a6224:     	str	x8, [x0]
1007a6228:     	b.ne	0x1007a6240 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x434>
1007a622c:     	ldr	x8, [x0, #0x8]
1007a6230:     	ldr	x8, [x8, #0x30]
1007a6234:     	mov	x23, x1
1007a6238:     	blr	x8
1007a623c:     	mov	x1, x23
1007a6240:     	mov	x23, #0x0               ; =0
1007a6244:     	ldr	q0, [sp, #0x40]
1007a6248:     	stur	q0, [x29, #-0x60]
1007a624c:     	ldr	x26, [sp, #0x50]
1007a6250:     	stur	x26, [x29, #-0x50]
1007a6254:     	cbz	x26, 0x1007a6024 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x218>
1007a6258:     	ldr	x8, [x26, #0x18]
1007a625c:     	cmp	x8, x22
1007a6260:     	b.eq	0x1007a62b0 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x4a4>
1007a6264:     	mov	x0, x22
1007a6268:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a626c:     	str	x26, [x0, #0x10]
1007a6270:     	ldr	x8, [x26]
1007a6274:     	add	x8, x8, #0x1
1007a6278:     	str	x8, [x26]
1007a627c:     	ldur	x8, [x29, #-0x50]
1007a6280:     	cbz	x8, 0x1007a62ac <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x4a0>
1007a6284:     	ldr	x9, [x8]
1007a6288:     	subs	x9, x9, #0x1
1007a628c:     	str	x9, [x8]
1007a6290:     	b.ne	0x1007a62ac <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x4a0>
1007a6294:     	ldr	x9, [x8, #0x8]
1007a6298:     	ldr	x9, [x9, #0x30]
1007a629c:     	mov	x24, x0
1007a62a0:     	mov	x0, x8
1007a62a4:     	blr	x9
1007a62a8:     	mov	x0, x24
1007a62ac:     	stur	x0, [x29, #-0x50]
1007a62b0:     	stp	x19, x23, [sp, #0x8]
1007a62b4:     	str	x20, [sp]
1007a62b8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007a62bc:     	add	x1, x1, #0x97d
1007a62c0:     	mov	x0, x22
1007a62c4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007a62c8:     	ldr	x0, [x25, #0x860]
1007a62cc:     	cmp	x22, x0
1007a62d0:     	b.ne	0x1007a62f4 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x4e8>
1007a62d4:     	ldr	x8, [x0]
1007a62d8:     	subs	x8, x8, #0x1
1007a62dc:     	str	x8, [x0]
1007a62e0:     	b.ne	0x1007a62f0 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x4e4>
1007a62e4:     	ldr	x8, [x0, #0x8]
1007a62e8:     	ldr	x8, [x8, #0x30]
1007a62ec:     	blr	x8
1007a62f0:     	str	xzr, [x25, #0x860]
1007a62f4:     	ldr	x8, [x21, #0x38]
1007a62f8:     	ldr	x9, [x8, #0x8]
1007a62fc:     	ldp	x22, x9, [x9, #0x28]
1007a6300:     	str	x9, [x8, #0x8]
1007a6304:     	mov	w8, #-0x1               ; =-1
1007a6308:     	str	w8, [x22, #0x40]
1007a630c:     	ldr	x0, [x22, #0x10]
1007a6310:     	cbz	x0, 0x1007a6328 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x51c>
1007a6314:     	str	xzr, [x22, #0x10]
1007a6318:     	ldr	x8, [x0]
1007a631c:     	subs	x8, x8, #0x1
1007a6320:     	str	x8, [x0]
1007a6324:     	b.eq	0x1007a6520 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x714>
1007a6328:     	ldr	x8, [x22]
1007a632c:     	subs	x8, x8, #0x1
1007a6330:     	str	x8, [x22]
1007a6334:     	b.ne	0x1007a6348 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x53c>
1007a6338:     	ldr	x8, [x22, #0x8]
1007a633c:     	ldr	x8, [x8, #0x30]
1007a6340:     	mov	x0, x22
1007a6344:     	blr	x8
1007a6348:     	str	xzr, [x22, #0x88]
1007a634c:     	ldur	q0, [x29, #-0x60]
1007a6350:     	str	q0, [sp, #0x20]
1007a6354:     	ldur	x8, [x29, #-0x50]
1007a6358:     	str	x8, [sp, #0x30]
1007a635c:     	stp	xzr, xzr, [x29, #-0x60]
1007a6360:     	stur	xzr, [x29, #-0x50]
1007a6364:     	cbz	x23, 0x1007a6388 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x57c>
1007a6368:     	ldr	x8, [x23]
1007a636c:     	subs	x8, x8, #0x1
1007a6370:     	str	x8, [x23]
1007a6374:     	b.ne	0x1007a6388 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x57c>
1007a6378:     	ldr	x8, [x23, #0x8]
1007a637c:     	ldr	x8, [x8, #0x30]
1007a6380:     	mov	x0, x23
1007a6384:     	blr	x8
1007a6388:     	ldr	q0, [sp, #0x20]
1007a638c:     	stur	q0, [x29, #-0x60]
1007a6390:     	ldr	x8, [sp, #0x30]
1007a6394:     	stur	x8, [x29, #-0x50]
1007a6398:     	ldr	x8, [x20]
1007a639c:     	subs	x8, x8, #0x1
1007a63a0:     	str	x8, [x20]
1007a63a4:     	b.eq	0x1007a64ec <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x6e0>
1007a63a8:     	ldr	x8, [x19]
1007a63ac:     	subs	x8, x8, #0x1
1007a63b0:     	str	x8, [x19]
1007a63b4:     	b.eq	0x1007a650c <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x700>
1007a63b8:     	ldur	x8, [x29, #-0x50]
1007a63bc:     	ldp	x0, x20, [x21, #0x60]
1007a63c0:     	ldr	x19, [x21, #0x70]
1007a63c4:     	ldur	q0, [x29, #-0x60]
1007a63c8:     	str	q0, [x21, #0x60]
1007a63cc:     	str	x8, [x21, #0x70]
1007a63d0:     	cbz	x0, 0x1007a63f0 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x5e4>
1007a63d4:     	ldr	x8, [x0]
1007a63d8:     	subs	x8, x8, #0x1
1007a63dc:     	str	x8, [x0]
1007a63e0:     	b.ne	0x1007a63f0 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x5e4>
1007a63e4:     	ldr	x8, [x0, #0x8]
1007a63e8:     	ldr	x8, [x8, #0x30]
1007a63ec:     	blr	x8
1007a63f0:     	cbz	x20, 0x1007a6414 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x608>
1007a63f4:     	ldr	x8, [x20]
1007a63f8:     	subs	x8, x8, #0x1
1007a63fc:     	str	x8, [x20]
1007a6400:     	b.ne	0x1007a6414 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x608>
1007a6404:     	ldr	x8, [x20, #0x8]
1007a6408:     	ldr	x8, [x8, #0x30]
1007a640c:     	mov	x0, x20
1007a6410:     	blr	x8
1007a6414:     	mov	x24, #0x0               ; =0
1007a6418:     	cbnz	x19, 0x1007a65ac <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x7a0>
1007a641c:     	b	0x1007a65cc <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x7c0>
1007a6420:     	mov	x0, x21
1007a6424:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1007a6428:     	mov	x23, x0
1007a642c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a6430:     	ldr	x1, [x1, #0x98]
1007a6434:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007a6438:     	cbnz	w0, 0x1007a5ffc <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x1f0>
1007a643c:     	mov	x0, x21
1007a6440:     	mov	w1, #0x2                ; =2
1007a6444:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007a6448:     	mov	x24, x0
1007a644c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a6450:     	ldr	x8, [x8, #0x388]
1007a6454:     	ldr	x9, [x8]
1007a6458:     	add	x9, x9, #0x1
1007a645c:     	str	x9, [x8]
1007a6460:     	str	x8, [x0, #0x18]
1007a6464:     	mov	w8, #0x1d               ; =29
1007a6468:     	str	w8, [x22, #0x28]
1007a646c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a6470:     	add	x8, x8, #0x8d8
1007a6474:     	ldp	x2, x8, [x8]
1007a6478:     	add	x3, x8, #0x18
1007a647c:     	mov	x0, x21
1007a6480:     	mov	x1, x20
1007a6484:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1007a6488:     	cbz	x0, 0x1007a6540 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x734>
1007a648c:     	str	x0, [x24, #0x20]
1007a6490:     	ldr	x8, [x21, #0x38]
1007a6494:     	ldr	x9, [x8, #0x8]
1007a6498:     	ldp	x21, x9, [x9, #0x28]
1007a649c:     	str	x9, [x8, #0x8]
1007a64a0:     	mov	w8, #-0x1               ; =-1
1007a64a4:     	str	w8, [x21, #0x40]
1007a64a8:     	ldr	x0, [x21, #0x10]
1007a64ac:     	cbz	x0, 0x1007a64d0 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x6c4>
1007a64b0:     	str	xzr, [x21, #0x10]
1007a64b4:     	ldr	x8, [x0]
1007a64b8:     	subs	x8, x8, #0x1
1007a64bc:     	str	x8, [x0]
1007a64c0:     	b.ne	0x1007a64d0 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x6c4>
1007a64c4:     	ldr	x8, [x0, #0x8]
1007a64c8:     	ldr	x8, [x8, #0x30]
1007a64cc:     	blr	x8
1007a64d0:     	ldr	x8, [x21]
1007a64d4:     	subs	x8, x8, #0x1
1007a64d8:     	str	x8, [x21]
1007a64dc:     	b.eq	0x1007a6574 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x768>
1007a64e0:     	str	xzr, [x21, #0x88]
1007a64e4:     	cbnz	x23, 0x1007a658c <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x780>
1007a64e8:     	b	0x1007a659c <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x790>
1007a64ec:     	ldr	x8, [x20, #0x8]
1007a64f0:     	ldr	x8, [x8, #0x30]
1007a64f4:     	mov	x0, x20
1007a64f8:     	blr	x8
1007a64fc:     	ldr	x8, [x19]
1007a6500:     	subs	x8, x8, #0x1
1007a6504:     	str	x8, [x19]
1007a6508:     	b.ne	0x1007a63b8 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x5ac>
1007a650c:     	ldr	x8, [x19, #0x8]
1007a6510:     	ldr	x8, [x8, #0x30]
1007a6514:     	mov	x0, x19
1007a6518:     	blr	x8
1007a651c:     	b	0x1007a63b8 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x5ac>
1007a6520:     	ldr	x8, [x0, #0x8]
1007a6524:     	ldr	x8, [x8, #0x30]
1007a6528:     	blr	x8
1007a652c:     	ldr	x8, [x22]
1007a6530:     	subs	x8, x8, #0x1
1007a6534:     	str	x8, [x22]
1007a6538:     	b.ne	0x1007a6348 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x53c>
1007a653c:     	b	0x1007a6338 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x52c>
1007a6540:     	ldr	q0, [x21, #0x60]
1007a6544:     	stur	q0, [x29, #-0x60]
1007a6548:     	ldr	x26, [x21, #0x70]
1007a654c:     	stur	x26, [x29, #-0x50]
1007a6550:     	stp	xzr, xzr, [x21, #0x68]
1007a6554:     	str	xzr, [x21, #0x60]
1007a6558:     	ldr	x8, [x24]
1007a655c:     	subs	x8, x8, #0x1
1007a6560:     	str	x8, [x24]
1007a6564:     	b.eq	0x1007a66fc <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x8f0>
1007a6568:     	mov	w1, #0x1d               ; =29
1007a656c:     	cbnz	x26, 0x1007a6258 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x44c>
1007a6570:     	b	0x1007a6024 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x218>
1007a6574:     	ldr	x8, [x21, #0x8]
1007a6578:     	ldr	x8, [x8, #0x30]
1007a657c:     	mov	x0, x21
1007a6580:     	blr	x8
1007a6584:     	str	xzr, [x21, #0x88]
1007a6588:     	cbz	x23, 0x1007a659c <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x790>
1007a658c:     	ldr	x8, [x23]
1007a6590:     	subs	x8, x8, #0x1
1007a6594:     	str	x8, [x23]
1007a6598:     	b.eq	0x1007a65ec <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x7e0>
1007a659c:     	ldr	x8, [x20]
1007a65a0:     	subs	x8, x8, #0x1
1007a65a4:     	str	x8, [x20]
1007a65a8:     	b.eq	0x1007a660c <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x800>
1007a65ac:     	ldr	x8, [x19]
1007a65b0:     	subs	x8, x8, #0x1
1007a65b4:     	str	x8, [x19]
1007a65b8:     	b.ne	0x1007a65cc <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x7c0>
1007a65bc:     	ldr	x8, [x19, #0x8]
1007a65c0:     	ldr	x8, [x8, #0x30]
1007a65c4:     	mov	x0, x19
1007a65c8:     	blr	x8
1007a65cc:     	mov	x0, x24
1007a65d0:     	ldp	x29, x30, [sp, #0xe0]
1007a65d4:     	ldp	x20, x19, [sp, #0xd0]
1007a65d8:     	ldp	x22, x21, [sp, #0xc0]
1007a65dc:     	ldp	x24, x23, [sp, #0xb0]
1007a65e0:     	ldp	x26, x25, [sp, #0xa0]
1007a65e4:     	add	sp, sp, #0xf0
1007a65e8:     	ret
1007a65ec:     	ldr	x8, [x23, #0x8]
1007a65f0:     	ldr	x8, [x8, #0x30]
1007a65f4:     	mov	x0, x23
1007a65f8:     	blr	x8
1007a65fc:     	ldr	x8, [x20]
1007a6600:     	subs	x8, x8, #0x1
1007a6604:     	str	x8, [x20]
1007a6608:     	b.ne	0x1007a65ac <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x7a0>
1007a660c:     	ldr	x8, [x20, #0x8]
1007a6610:     	ldr	x8, [x8, #0x30]
1007a6614:     	mov	x0, x20
1007a6618:     	blr	x8
1007a661c:     	ldr	x8, [x19]
1007a6620:     	subs	x8, x8, #0x1
1007a6624:     	str	x8, [x19]
1007a6628:     	b.ne	0x1007a65cc <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x7c0>
1007a662c:     	b	0x1007a65bc <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x7b0>
1007a6630:     	ldr	x8, [x24, #0x8]
1007a6634:     	ldr	x8, [x8, #0x30]
1007a6638:     	mov	x0, x24
1007a663c:     	blr	x8
1007a6640:     	cbnz	w23, 0x1007a61d4 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x3c8>
1007a6644:     	sub	x1, x29, #0x60
1007a6648:     	mov	x0, x21
1007a664c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007a6650:     	tbz	w0, #0x0, 0x1007a6788 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x97c>
1007a6654:     	mov	w1, #0x0                ; =0
1007a6658:     	ldur	x8, [x29, #-0x50]
1007a665c:     	cbz	x8, 0x1007a61f8 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x3ec>
1007a6660:     	ldr	x9, [x8, #0x18]
1007a6664:     	cmp	x9, x22
1007a6668:     	b.ne	0x1007a61f8 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x3ec>
1007a666c:     	ldr	w8, [x8, #0x24]
1007a6670:     	str	w8, [x22, #0x28]
1007a6674:     	b	0x1007a61f8 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x3ec>
1007a6678:     	mov	x0, x21
1007a667c:     	mov	w1, #0x2                ; =2
1007a6680:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007a6684:     	mov	x24, x0
1007a6688:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a668c:     	ldr	x8, [x8, #0x388]
1007a6690:     	ldr	x9, [x8]
1007a6694:     	add	x9, x9, #0x1
1007a6698:     	str	x9, [x8]
1007a669c:     	str	x8, [x0, #0x18]
1007a66a0:     	mov	w8, #0x1b               ; =27
1007a66a4:     	str	w8, [x22, #0x28]
1007a66a8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a66ac:     	add	x8, x8, #0x8d8
1007a66b0:     	ldp	x2, x8, [x8]
1007a66b4:     	add	x3, x8, #0x18
1007a66b8:     	mov	x0, x21
1007a66bc:     	mov	x1, x20
1007a66c0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1007a66c4:     	cbz	x0, 0x1007a6718 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x90c>
1007a66c8:     	str	x0, [x24, #0x20]
1007a66cc:     	ldr	x0, [x21, #0x140]
1007a66d0:     	str	x26, [x21, #0x140]
1007a66d4:     	cbz	x0, 0x1007a66f4 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x8e8>
1007a66d8:     	ldr	x8, [x0]
1007a66dc:     	subs	x8, x8, #0x1
1007a66e0:     	str	x8, [x0]
1007a66e4:     	b.ne	0x1007a66f4 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x8e8>
1007a66e8:     	ldr	x8, [x0, #0x8]
1007a66ec:     	ldr	x8, [x8, #0x30]
1007a66f0:     	blr	x8
1007a66f4:     	mov	x23, #0x0               ; =0
1007a66f8:     	b	0x1007a6490 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x684>
1007a66fc:     	ldr	x8, [x24, #0x8]
1007a6700:     	ldr	x8, [x8, #0x30]
1007a6704:     	mov	x0, x24
1007a6708:     	blr	x8
1007a670c:     	mov	w1, #0x1d               ; =29
1007a6710:     	cbnz	x26, 0x1007a6258 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x44c>
1007a6714:     	b	0x1007a6024 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x218>
1007a6718:     	ldr	q0, [x21, #0x60]
1007a671c:     	stur	q0, [x29, #-0x60]
1007a6720:     	ldr	x8, [x21, #0x70]
1007a6724:     	stur	x8, [x29, #-0x50]
1007a6728:     	stp	xzr, xzr, [x21, #0x68]
1007a672c:     	str	xzr, [x21, #0x60]
1007a6730:     	ldr	x8, [x24]
1007a6734:     	subs	x8, x8, #0x1
1007a6738:     	str	x8, [x24]
1007a673c:     	b.ne	0x1007a6750 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x944>
1007a6740:     	ldr	x8, [x24, #0x8]
1007a6744:     	ldr	x8, [x8, #0x30]
1007a6748:     	mov	x0, x24
1007a674c:     	blr	x8
1007a6750:     	mov	w1, #0x1b               ; =27
1007a6754:     	b	0x1007a61f8 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x3ec>
1007a6758:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a675c:     	ldr	x2, [x8, #0x8c0]
1007a6760:     	sub	x1, x29, #0x60
1007a6764:     	mov	x0, x21
1007a6768:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007a676c:     	b	0x1007a60f0 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x2e4>
1007a6770:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a6774:     	ldr	x2, [x8, #0x8c0]
1007a6778:     	sub	x1, x29, #0x60
1007a677c:     	mov	x0, x21
1007a6780:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007a6784:     	b	0x1007a61f4 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x3e8>
1007a6788:     	mov	w1, #0x18               ; =24
1007a678c:     	ldur	x8, [x29, #-0x50]
1007a6790:     	cbnz	x8, 0x1007a6660 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x854>
1007a6794:     	b	0x1007a61f8 <_impl_backend$services$cli_provider_route_service$$$function__4__parse_json_object+0x3ec>

00000001007a6bfc <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action>:
1007a6bfc:     	sub	sp, sp, #0xa0
1007a6c00:     	stp	x28, x27, [sp, #0x40]
1007a6c04:     	stp	x26, x25, [sp, #0x50]
1007a6c08:     	stp	x24, x23, [sp, #0x60]
1007a6c0c:     	stp	x22, x21, [sp, #0x70]
1007a6c10:     	stp	x20, x19, [sp, #0x80]
1007a6c14:     	stp	x29, x30, [sp, #0x90]
1007a6c18:     	add	x29, sp, #0x90
1007a6c1c:     	mov	x21, x0
1007a6c20:     	ldp	x20, x19, [x2]
1007a6c24:     	adrp	x28, 0x102602000 <__MergedGlobals.79>
1007a6c28:     	ldr	x23, [x28, #0x870]
1007a6c2c:     	cbz	x23, 0x1007a6c6c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x70>
1007a6c30:     	ldr	x8, [x23]
1007a6c34:     	cmp	x8, #0x2
1007a6c38:     	b.lt	0x1007a6c48 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x4c>
1007a6c3c:     	sub	x8, x8, #0x1
1007a6c40:     	str	x8, [x23]
1007a6c44:     	b	0x1007a6c6c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x70>
1007a6c48:     	ldr	x9, [x23, #0x10]
1007a6c4c:     	cbz	x9, 0x1007a6c94 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x98>
1007a6c50:     	subs	x8, x8, #0x1
1007a6c54:     	str	x8, [x23]
1007a6c58:     	b.ne	0x1007a6c6c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x70>
1007a6c5c:     	ldr	x8, [x23, #0x8]
1007a6c60:     	ldr	x8, [x8, #0x30]
1007a6c64:     	mov	x0, x23
1007a6c68:     	blr	x8
1007a6c6c:     	adrp	x22, 0x102602000 <__MergedGlobals.79>
1007a6c70:     	add	x22, x22, #0x838
1007a6c74:     	ldr	x1, [x22]
1007a6c78:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007a6c7c:     	ldr	x2, [x8, #0xa80]
1007a6c80:     	mov	x0, x21
1007a6c84:     	mov	w3, #0x20               ; =32
1007a6c88:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007a6c8c:     	mov	x23, x0
1007a6c90:     	str	x0, [x22, #0x38]
1007a6c94:     	ldr	x9, [x21, #0x38]
1007a6c98:     	add	x10, x23, #0x58
1007a6c9c:     	ldr	x8, [x9, #0x8]
1007a6ca0:     	str	x8, [x23, #0x88]
1007a6ca4:     	str	x10, [x9, #0x8]
1007a6ca8:     	cbz	x8, 0x1007a6cf4 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xf8>
1007a6cac:     	ldrb	w9, [x8, #0x45]
1007a6cb0:     	cmp	w9, #0x1
1007a6cb4:     	b.eq	0x1007a6cd4 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xd8>
1007a6cb8:     	ldr	x9, [x8, #0x38]
1007a6cbc:     	ldr	x10, [x8, #0x20]
1007a6cc0:     	ldrsw	x11, [x10, #0xa8]
1007a6cc4:     	add	x10, x10, x11, lsl #1
1007a6cc8:     	add	x10, x10, #0xb8
1007a6ccc:     	cmp	x9, x10
1007a6cd0:     	b.lo	0x1007a6cf4 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xf8>
1007a6cd4:     	ldr	x9, [x23, #0x80]
1007a6cd8:     	cbz	x9, 0x1007a6cf4 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xf8>
1007a6cdc:     	ldr	x8, [x8, #0x28]
1007a6ce0:     	str	x8, [x9, #0x10]
1007a6ce4:     	cbz	x8, 0x1007a6cf4 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xf8>
1007a6ce8:     	ldr	x9, [x8]
1007a6cec:     	add	x9, x9, #0x1
1007a6cf0:     	str	x9, [x8]
1007a6cf4:     	str	wzr, [x23, #0x40]
1007a6cf8:     	ldr	x8, [x23]
1007a6cfc:     	add	x8, x8, #0x1
1007a6d00:     	str	x8, [x23]
1007a6d04:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a6d08:     	ldr	x2, [x8, #0x8e8]
1007a6d0c:     	mov	x0, x21
1007a6d10:     	mov	x1, x20
1007a6d14:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a6d18:     	mov	x24, x0
1007a6d1c:     	cbz	x0, 0x1007a6df8 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x1fc>
1007a6d20:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007a6d24:     	add	x27, x27, #0xf78
1007a6d28:     	ldr	x2, [x27, #0x48]
1007a6d2c:     	mov	x0, x21
1007a6d30:     	mov	x1, x24
1007a6d34:     	bl	0x10241882c <_BUILTIN_FORMAT>
1007a6d38:     	mov	x22, x0
1007a6d3c:     	ldr	x8, [x24]
1007a6d40:     	subs	x8, x8, #0x1
1007a6d44:     	str	x8, [x24]
1007a6d48:     	b.eq	0x1007a6e00 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x204>
1007a6d4c:     	cbz	x22, 0x1007a6e14 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x218>
1007a6d50:     	mov	x0, x21
1007a6d54:     	mov	w1, #0x2                ; =2
1007a6d58:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007a6d5c:     	mov	x24, x0
1007a6d60:     	str	x22, [x0, #0x18]
1007a6d64:     	ldr	x8, [x27, #0x1c0]
1007a6d68:     	ldr	x9, [x8]
1007a6d6c:     	add	x9, x9, #0x1
1007a6d70:     	str	x9, [x8]
1007a6d74:     	str	x8, [x0, #0x20]
1007a6d78:     	ldr	x0, [x27, #0x48]
1007a6d7c:     	mov	x1, x24
1007a6d80:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
1007a6d84:     	mov	x22, x0
1007a6d88:     	ldr	x8, [x24]
1007a6d8c:     	subs	x8, x8, #0x1
1007a6d90:     	str	x8, [x24]
1007a6d94:     	b.eq	0x1007a6e74 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x278>
1007a6d98:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a6d9c:     	ldr	x26, [x26, #0x3a0]
1007a6da0:     	cmp	x19, x26
1007a6da4:     	b.eq	0x1007a6e94 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x298>
1007a6da8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a6dac:     	ldr	x8, [x8, #0x380]
1007a6db0:     	cmp	x19, x8
1007a6db4:     	b.eq	0x1007a6edc <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x2e0>
1007a6db8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a6dbc:     	ldr	x8, [x8, #0x388]
1007a6dc0:     	cmp	x19, x8
1007a6dc4:     	b.eq	0x1007a6edc <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x2e0>
1007a6dc8:     	ldr	x8, [x19, #0x8]
1007a6dcc:     	ldr	x9, [x8, #0x60]
1007a6dd0:     	cbz	x9, 0x1007a6e9c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x2a0>
1007a6dd4:     	ldr	x9, [x9, #0x48]
1007a6dd8:     	cbz	x9, 0x1007a6e9c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x2a0>
1007a6ddc:     	mov	x0, x19
1007a6de0:     	blr	x9
1007a6de4:     	sxtw	x0, w0
1007a6de8:     	mov	x8, x19
1007a6dec:     	cmp	x0, #0x0
1007a6df0:     	b.gt	0x1007a6ee0 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x2e4>
1007a6df4:     	b	0x1007a6ed8 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x2dc>
1007a6df8:     	mov	x22, #0x0               ; =0
1007a6dfc:     	b	0x1007a6e18 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x21c>
1007a6e00:     	ldr	x8, [x24, #0x8]
1007a6e04:     	ldr	x8, [x8, #0x30]
1007a6e08:     	mov	x0, x24
1007a6e0c:     	blr	x8
1007a6e10:     	cbnz	x22, 0x1007a6d50 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x154>
1007a6e14:     	mov	x24, #0x0               ; =0
1007a6e18:     	ldr	q0, [x21, #0x60]
1007a6e1c:     	str	q0, [sp, #0x30]
1007a6e20:     	ldr	x25, [x21, #0x70]
1007a6e24:     	str	xzr, [x21, #0x70]
1007a6e28:     	mov	w1, #0x22               ; =34
1007a6e2c:     	stp	xzr, xzr, [x21, #0x60]
1007a6e30:     	cbz	x25, 0x1007a7058 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x45c>
1007a6e34:     	ldr	x8, [x25, #0x18]
1007a6e38:     	cmp	x8, x23
1007a6e3c:     	b.eq	0x1007a6e6c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x270>
1007a6e40:     	mov	x0, x23
1007a6e44:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a6e48:     	mov	x26, x0
1007a6e4c:     	str	x25, [x0, #0x10]
1007a6e50:     	ldr	x8, [x25]
1007a6e54:     	cbnz	x8, 0x1007a7064 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x468>
1007a6e58:     	ldr	x8, [x25, #0x8]
1007a6e5c:     	ldr	x8, [x8, #0x30]
1007a6e60:     	mov	x0, x25
1007a6e64:     	blr	x8
1007a6e68:     	b	0x1007a7064 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x468>
1007a6e6c:     	mov	x26, x25
1007a6e70:     	b	0x1007a7064 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x468>
1007a6e74:     	ldr	x8, [x24, #0x8]
1007a6e78:     	ldr	x8, [x8, #0x30]
1007a6e7c:     	mov	x0, x24
1007a6e80:     	blr	x8
1007a6e84:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a6e88:     	ldr	x26, [x26, #0x3a0]
1007a6e8c:     	cmp	x19, x26
1007a6e90:     	b.ne	0x1007a6da8 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x1ac>
1007a6e94:     	mov	x8, x26
1007a6e98:     	b	0x1007a6ee0 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x2e4>
1007a6e9c:     	ldr	x9, [x8, #0x70]
1007a6ea0:     	cbz	x9, 0x1007a6eac <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x2b0>
1007a6ea4:     	ldr	x9, [x9]
1007a6ea8:     	cbnz	x9, 0x1007a6ec4 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x2c8>
1007a6eac:     	ldr	x9, [x8, #0x68]
1007a6eb0:     	mov	x8, x19
1007a6eb4:     	cbz	x9, 0x1007a6ee0 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x2e4>
1007a6eb8:     	ldr	x9, [x9]
1007a6ebc:     	mov	x8, x19
1007a6ec0:     	cbz	x9, 0x1007a6ee0 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x2e4>
1007a6ec4:     	mov	x0, x19
1007a6ec8:     	blr	x9
1007a6ecc:     	mov	x8, x19
1007a6ed0:     	cmp	x0, #0x0
1007a6ed4:     	b.gt	0x1007a6ee0 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x2e4>
1007a6ed8:     	cbnz	x0, 0x1007a7038 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x43c>
1007a6edc:     	ldr	x8, [x27, #0x48]
1007a6ee0:     	mov	x0, x8
1007a6ee4:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007a6ee8:     	mov	x24, x0
1007a6eec:     	cbz	x0, 0x1007a703c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x440>
1007a6ef0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a6ef4:     	ldr	x2, [x8, #0x8f0]
1007a6ef8:     	mov	x0, x21
1007a6efc:     	mov	x1, x24
1007a6f00:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a6f04:     	mov	x25, x0
1007a6f08:     	ldr	x8, [x24]
1007a6f0c:     	subs	x8, x8, #0x1
1007a6f10:     	str	x8, [x24]
1007a6f14:     	b.eq	0x1007a6f20 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x324>
1007a6f18:     	cbnz	x25, 0x1007a6f34 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x338>
1007a6f1c:     	b	0x1007a7038 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x43c>
1007a6f20:     	ldr	x8, [x24, #0x8]
1007a6f24:     	ldr	x8, [x8, #0x30]
1007a6f28:     	mov	x0, x24
1007a6f2c:     	blr	x8
1007a6f30:     	cbz	x25, 0x1007a7038 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x43c>
1007a6f34:     	mov	w8, #0x23               ; =35
1007a6f38:     	str	w8, [x23, #0x28]
1007a6f3c:     	mov	x0, x21
1007a6f40:     	mov	x1, x25
1007a6f44:     	mov	x2, x22
1007a6f48:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007a6f4c:     	mov	x24, x0
1007a6f50:     	ldr	x8, [x25]
1007a6f54:     	subs	x8, x8, #0x1
1007a6f58:     	str	x8, [x25]
1007a6f5c:     	b.eq	0x1007a6f68 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x36c>
1007a6f60:     	cbnz	x24, 0x1007a6f7c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x380>
1007a6f64:     	b	0x1007a703c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x440>
1007a6f68:     	ldr	x8, [x25, #0x8]
1007a6f6c:     	ldr	x8, [x8, #0x30]
1007a6f70:     	mov	x0, x25
1007a6f74:     	blr	x8
1007a6f78:     	cbz	x24, 0x1007a703c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x440>
1007a6f7c:     	cmp	x24, x26
1007a6f80:     	b.eq	0x1007a7008 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x40c>
1007a6f84:     	mov	w25, #0x0               ; =0
1007a6f88:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a6f8c:     	ldr	x8, [x8, #0x380]
1007a6f90:     	cmp	x24, x8
1007a6f94:     	b.eq	0x1007a700c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x410>
1007a6f98:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a6f9c:     	ldr	x8, [x8, #0x388]
1007a6fa0:     	cmp	x24, x8
1007a6fa4:     	b.eq	0x1007a700c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x410>
1007a6fa8:     	ldr	x8, [x24, #0x8]
1007a6fac:     	ldr	x9, [x8, #0x60]
1007a6fb0:     	cbz	x9, 0x1007a6fcc <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x3d0>
1007a6fb4:     	ldr	x9, [x9, #0x48]
1007a6fb8:     	cbz	x9, 0x1007a6fcc <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x3d0>
1007a6fbc:     	mov	x0, x24
1007a6fc0:     	blr	x9
1007a6fc4:     	sxtw	x0, w0
1007a6fc8:     	b	0x1007a7000 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x404>
1007a6fcc:     	ldr	x9, [x8, #0x70]
1007a6fd0:     	cbz	x9, 0x1007a6fe8 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x3ec>
1007a6fd4:     	ldr	x9, [x9]
1007a6fd8:     	cbz	x9, 0x1007a6fe8 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x3ec>
1007a6fdc:     	mov	x0, x24
1007a6fe0:     	blr	x9
1007a6fe4:     	b	0x1007a7000 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x404>
1007a6fe8:     	ldr	x8, [x8, #0x68]
1007a6fec:     	cbz	x8, 0x1007a7008 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x40c>
1007a6ff0:     	ldr	x8, [x8]
1007a6ff4:     	cbz	x8, 0x1007a7008 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x40c>
1007a6ff8:     	mov	x0, x24
1007a6ffc:     	blr	x8
1007a7000:     	cmp	x0, #0x0
1007a7004:     	b.le	0x1007a74e8 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x8ec>
1007a7008:     	mov	w25, #0x1               ; =1
1007a700c:     	ldr	x8, [x24]
1007a7010:     	subs	x8, x8, #0x1
1007a7014:     	str	x8, [x24]
1007a7018:     	b.ne	0x1007a702c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x430>
1007a701c:     	ldr	x8, [x24, #0x8]
1007a7020:     	ldr	x8, [x8, #0x30]
1007a7024:     	mov	x0, x24
1007a7028:     	blr	x8
1007a702c:     	cbz	w25, 0x1007a7294 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x698>
1007a7030:     	cmn	w25, #0x1
1007a7034:     	b.ne	0x1007a7324 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x728>
1007a7038:     	mov	x24, #0x0               ; =0
1007a703c:     	ldr	q0, [x21, #0x60]
1007a7040:     	str	q0, [sp, #0x30]
1007a7044:     	ldr	x25, [x21, #0x70]
1007a7048:     	str	xzr, [x21, #0x70]
1007a704c:     	mov	w1, #0x23               ; =35
1007a7050:     	stp	xzr, xzr, [x21, #0x60]
1007a7054:     	cbnz	x25, 0x1007a6e34 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x238>
1007a7058:     	mov	x0, x23
1007a705c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a7060:     	mov	x26, x0
1007a7064:     	stp	x22, x24, [sp, #0x10]
1007a7068:     	stp	x20, x19, [sp]
1007a706c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007a7070:     	add	x1, x1, #0xc2b
1007a7074:     	mov	x0, x23
1007a7078:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007a707c:     	ldr	x0, [x28, #0x870]
1007a7080:     	cmp	x23, x0
1007a7084:     	b.ne	0x1007a70a8 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x4ac>
1007a7088:     	ldr	x8, [x0]
1007a708c:     	subs	x8, x8, #0x1
1007a7090:     	str	x8, [x0]
1007a7094:     	b.ne	0x1007a70a4 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x4a8>
1007a7098:     	ldr	x8, [x0, #0x8]
1007a709c:     	ldr	x8, [x8, #0x30]
1007a70a0:     	blr	x8
1007a70a4:     	str	xzr, [x28, #0x870]
1007a70a8:     	ldr	x8, [x21, #0x38]
1007a70ac:     	ldr	x9, [x8, #0x8]
1007a70b0:     	ldp	x23, x9, [x9, #0x28]
1007a70b4:     	str	x9, [x8, #0x8]
1007a70b8:     	mov	w8, #-0x1               ; =-1
1007a70bc:     	str	w8, [x23, #0x40]
1007a70c0:     	ldr	x0, [x23, #0x10]
1007a70c4:     	cbz	x0, 0x1007a70dc <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x4e0>
1007a70c8:     	str	xzr, [x23, #0x10]
1007a70cc:     	ldr	x8, [x0]
1007a70d0:     	subs	x8, x8, #0x1
1007a70d4:     	str	x8, [x0]
1007a70d8:     	b.eq	0x1007a7164 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x568>
1007a70dc:     	ldr	x8, [x23]
1007a70e0:     	subs	x8, x8, #0x1
1007a70e4:     	str	x8, [x23]
1007a70e8:     	b.ne	0x1007a70fc <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x500>
1007a70ec:     	ldr	x8, [x23, #0x8]
1007a70f0:     	ldr	x8, [x8, #0x30]
1007a70f4:     	mov	x0, x23
1007a70f8:     	blr	x8
1007a70fc:     	str	xzr, [x23, #0x88]
1007a7100:     	cbz	x22, 0x1007a7114 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x518>
1007a7104:     	ldr	x8, [x22]
1007a7108:     	subs	x8, x8, #0x1
1007a710c:     	str	x8, [x22]
1007a7110:     	b.eq	0x1007a7184 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x588>
1007a7114:     	cbz	x24, 0x1007a7128 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x52c>
1007a7118:     	ldr	x8, [x24]
1007a711c:     	subs	x8, x8, #0x1
1007a7120:     	str	x8, [x24]
1007a7124:     	b.eq	0x1007a719c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x5a0>
1007a7128:     	ldr	x8, [x20]
1007a712c:     	subs	x8, x8, #0x1
1007a7130:     	str	x8, [x20]
1007a7134:     	b.eq	0x1007a71bc <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x5c0>
1007a7138:     	ldr	x8, [x19]
1007a713c:     	subs	x8, x8, #0x1
1007a7140:     	str	x8, [x19]
1007a7144:     	b.eq	0x1007a71dc <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x5e0>
1007a7148:     	ldp	x0, x20, [x21, #0x60]
1007a714c:     	ldr	x19, [x21, #0x70]
1007a7150:     	ldr	q0, [sp, #0x30]
1007a7154:     	str	q0, [x21, #0x60]
1007a7158:     	str	x26, [x21, #0x70]
1007a715c:     	cbnz	x0, 0x1007a7204 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x608>
1007a7160:     	b	0x1007a7220 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x624>
1007a7164:     	ldr	x8, [x0, #0x8]
1007a7168:     	ldr	x8, [x8, #0x30]
1007a716c:     	blr	x8
1007a7170:     	ldr	x8, [x23]
1007a7174:     	subs	x8, x8, #0x1
1007a7178:     	str	x8, [x23]
1007a717c:     	b.ne	0x1007a70fc <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x500>
1007a7180:     	b	0x1007a70ec <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x4f0>
1007a7184:     	ldr	x8, [x22, #0x8]
1007a7188:     	ldr	x8, [x8, #0x30]
1007a718c:     	mov	x0, x22
1007a7190:     	blr	x8
1007a7194:     	cbnz	x24, 0x1007a7118 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x51c>
1007a7198:     	b	0x1007a7128 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x52c>
1007a719c:     	ldr	x8, [x24, #0x8]
1007a71a0:     	ldr	x8, [x8, #0x30]
1007a71a4:     	mov	x0, x24
1007a71a8:     	blr	x8
1007a71ac:     	ldr	x8, [x20]
1007a71b0:     	subs	x8, x8, #0x1
1007a71b4:     	str	x8, [x20]
1007a71b8:     	b.ne	0x1007a7138 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x53c>
1007a71bc:     	ldr	x8, [x20, #0x8]
1007a71c0:     	ldr	x8, [x8, #0x30]
1007a71c4:     	mov	x0, x20
1007a71c8:     	blr	x8
1007a71cc:     	ldr	x8, [x19]
1007a71d0:     	subs	x8, x8, #0x1
1007a71d4:     	str	x8, [x19]
1007a71d8:     	b.ne	0x1007a7148 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x54c>
1007a71dc:     	ldr	x8, [x19, #0x8]
1007a71e0:     	ldr	x8, [x8, #0x30]
1007a71e4:     	mov	x0, x19
1007a71e8:     	blr	x8
1007a71ec:     	ldp	x0, x20, [x21, #0x60]
1007a71f0:     	ldr	x19, [x21, #0x70]
1007a71f4:     	ldr	q0, [sp, #0x30]
1007a71f8:     	str	q0, [x21, #0x60]
1007a71fc:     	str	x26, [x21, #0x70]
1007a7200:     	cbz	x0, 0x1007a7220 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x624>
1007a7204:     	ldr	x8, [x0]
1007a7208:     	subs	x8, x8, #0x1
1007a720c:     	str	x8, [x0]
1007a7210:     	b.ne	0x1007a7220 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x624>
1007a7214:     	ldr	x8, [x0, #0x8]
1007a7218:     	ldr	x8, [x8, #0x30]
1007a721c:     	blr	x8
1007a7220:     	cbz	x20, 0x1007a7244 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x648>
1007a7224:     	ldr	x8, [x20]
1007a7228:     	subs	x8, x8, #0x1
1007a722c:     	str	x8, [x20]
1007a7230:     	b.ne	0x1007a7244 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x648>
1007a7234:     	ldr	x8, [x20, #0x8]
1007a7238:     	ldr	x8, [x8, #0x30]
1007a723c:     	mov	x0, x20
1007a7240:     	blr	x8
1007a7244:     	mov	x0, #0x0                ; =0
1007a7248:     	cbz	x19, 0x1007a7274 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x678>
1007a724c:     	ldr	x8, [x19]
1007a7250:     	subs	x8, x8, #0x1
1007a7254:     	str	x8, [x19]
1007a7258:     	b.ne	0x1007a7274 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x678>
1007a725c:     	ldr	x8, [x19, #0x8]
1007a7260:     	ldr	x8, [x8, #0x30]
1007a7264:     	mov	x20, x0
1007a7268:     	mov	x0, x19
1007a726c:     	blr	x8
1007a7270:     	mov	x0, x20
1007a7274:     	ldp	x29, x30, [sp, #0x90]
1007a7278:     	ldp	x20, x19, [sp, #0x80]
1007a727c:     	ldp	x22, x21, [sp, #0x70]
1007a7280:     	ldp	x24, x23, [sp, #0x60]
1007a7284:     	ldp	x26, x25, [sp, #0x50]
1007a7288:     	ldp	x28, x27, [sp, #0x40]
1007a728c:     	add	sp, sp, #0xa0
1007a7290:     	ret
1007a7294:     	mov	x24, #0x0               ; =0
1007a7298:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a729c:     	ldr	x0, [x8, #0x8f8]
1007a72a0:     	ldr	x8, [x0]
1007a72a4:     	add	x8, x8, #0x1
1007a72a8:     	str	x8, [x0]
1007a72ac:     	ldr	x8, [x21, #0x38]
1007a72b0:     	ldr	x9, [x8, #0x8]
1007a72b4:     	ldp	x21, x9, [x9, #0x28]
1007a72b8:     	str	x9, [x8, #0x8]
1007a72bc:     	mov	w8, #-0x1               ; =-1
1007a72c0:     	str	w8, [x21, #0x40]
1007a72c4:     	ldr	x8, [x21, #0x10]
1007a72c8:     	mov	x23, x0
1007a72cc:     	cbz	x8, 0x1007a72f8 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x6fc>
1007a72d0:     	str	xzr, [x21, #0x10]
1007a72d4:     	ldr	x9, [x8]
1007a72d8:     	subs	x9, x9, #0x1
1007a72dc:     	str	x9, [x8]
1007a72e0:     	b.ne	0x1007a72f8 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x6fc>
1007a72e4:     	ldr	x9, [x8, #0x8]
1007a72e8:     	ldr	x9, [x9, #0x30]
1007a72ec:     	mov	x0, x8
1007a72f0:     	blr	x9
1007a72f4:     	mov	x0, x23
1007a72f8:     	ldr	x8, [x21]
1007a72fc:     	subs	x8, x8, #0x1
1007a7300:     	str	x8, [x21]
1007a7304:     	b.eq	0x1007a73ec <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x7f0>
1007a7308:     	str	xzr, [x21, #0x88]
1007a730c:     	ldr	x8, [x22]
1007a7310:     	subs	x8, x8, #0x1
1007a7314:     	str	x8, [x22]
1007a7318:     	b.eq	0x1007a7414 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x818>
1007a731c:     	cbnz	x24, 0x1007a742c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x830>
1007a7320:     	b	0x1007a7450 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x854>
1007a7324:     	mov	x0, x19
1007a7328:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007a732c:     	mov	x24, x0
1007a7330:     	cbz	x0, 0x1007a7908 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xd0c>
1007a7334:     	mov	x0, x21
1007a7338:     	mov	x1, x22
1007a733c:     	bl	0x10256fa2c <_BUILTIN_LEN>
1007a7340:     	mov	x26, x0
1007a7344:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a7348:     	ldr	x2, [x2, #0x388]
1007a734c:     	mov	x0, x21
1007a7350:     	mov	x1, x26
1007a7354:     	mov	x3, x2
1007a7358:     	bl	0x102414da4 <_Nuitka_Slice_New>
1007a735c:     	mov	x25, x0
1007a7360:     	ldr	x8, [x26]
1007a7364:     	subs	x8, x8, #0x1
1007a7368:     	str	x8, [x26]
1007a736c:     	b.ne	0x1007a7380 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x784>
1007a7370:     	ldr	x8, [x26, #0x8]
1007a7374:     	ldr	x8, [x8, #0x30]
1007a7378:     	mov	x0, x26
1007a737c:     	blr	x8
1007a7380:     	ldr	x8, [x24, #0x8]
1007a7384:     	ldr	x9, [x8, #0x70]
1007a7388:     	cbz	x9, 0x1007a7478 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x87c>
1007a738c:     	ldr	x9, [x9, #0x8]
1007a7390:     	cbz	x9, 0x1007a7478 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x87c>
1007a7394:     	mov	x0, x24
1007a7398:     	mov	x1, x25
1007a739c:     	blr	x9
1007a73a0:     	mov	x26, x0
1007a73a4:     	ldr	x8, [x24]
1007a73a8:     	subs	x8, x8, #0x1
1007a73ac:     	str	x8, [x24]
1007a73b0:     	b.ne	0x1007a757c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x980>
1007a73b4:     	ldr	x8, [x24, #0x8]
1007a73b8:     	ldr	x8, [x8, #0x30]
1007a73bc:     	mov	x0, x24
1007a73c0:     	blr	x8
1007a73c4:     	ldr	x8, [x25]
1007a73c8:     	subs	x8, x8, #0x1
1007a73cc:     	str	x8, [x25]
1007a73d0:     	b.ne	0x1007a758c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x990>
1007a73d4:     	ldr	x8, [x25, #0x8]
1007a73d8:     	ldr	x8, [x8, #0x30]
1007a73dc:     	mov	x0, x25
1007a73e0:     	blr	x8
1007a73e4:     	cbnz	x26, 0x1007a7590 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x994>
1007a73e8:     	b	0x1007a7904 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xd08>
1007a73ec:     	ldr	x8, [x21, #0x8]
1007a73f0:     	ldr	x8, [x8, #0x30]
1007a73f4:     	mov	x0, x21
1007a73f8:     	blr	x8
1007a73fc:     	mov	x0, x23
1007a7400:     	str	xzr, [x21, #0x88]
1007a7404:     	ldr	x8, [x22]
1007a7408:     	subs	x8, x8, #0x1
1007a740c:     	str	x8, [x22]
1007a7410:     	b.ne	0x1007a731c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x720>
1007a7414:     	ldr	x8, [x22, #0x8]
1007a7418:     	ldr	x8, [x8, #0x30]
1007a741c:     	mov	x0, x22
1007a7420:     	blr	x8
1007a7424:     	mov	x0, x23
1007a7428:     	cbz	x24, 0x1007a7450 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x854>
1007a742c:     	ldr	x8, [x24]
1007a7430:     	subs	x8, x8, #0x1
1007a7434:     	str	x8, [x24]
1007a7438:     	b.ne	0x1007a7450 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x854>
1007a743c:     	ldr	x8, [x24, #0x8]
1007a7440:     	ldr	x8, [x8, #0x30]
1007a7444:     	mov	x0, x24
1007a7448:     	blr	x8
1007a744c:     	mov	x0, x23
1007a7450:     	ldr	x8, [x20]
1007a7454:     	subs	x8, x8, #0x1
1007a7458:     	str	x8, [x20]
1007a745c:     	b.ne	0x1007a724c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x650>
1007a7460:     	ldr	x8, [x20, #0x8]
1007a7464:     	ldr	x8, [x8, #0x30]
1007a7468:     	mov	x0, x20
1007a746c:     	blr	x8
1007a7470:     	mov	x0, x23
1007a7474:     	b	0x1007a724c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x650>
1007a7478:     	ldr	x9, [x8, #0x68]
1007a747c:     	cbz	x9, 0x1007a7500 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x904>
1007a7480:     	ldr	x9, [x9, #0x18]
1007a7484:     	cbz	x9, 0x1007a7500 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x904>
1007a7488:     	ldr	x8, [x25, #0x8]
1007a748c:     	ldr	x9, [x8, #0x60]
1007a7490:     	cbz	x9, 0x1007a7928 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xd2c>
1007a7494:     	ldr	x9, [x9, #0x108]
1007a7498:     	cbz	x9, 0x1007a7928 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xd2c>
1007a749c:     	mov	x0, x25
1007a74a0:     	mov	x1, #0x0                ; =0
1007a74a4:     	bl	0x102592b68 <dyld_stub_binder+0x102592b68>
1007a74a8:     	cmn	x0, #0x1
1007a74ac:     	b.eq	0x1007a79d8 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xddc>
1007a74b0:     	mov	x26, x0
1007a74b4:     	ldr	x8, [x24, #0x8]
1007a74b8:     	ldr	x9, [x8, #0x68]
1007a74bc:     	tbnz	x0, #0x3f, 0x1007a7a48 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xe4c>
1007a74c0:     	ldr	x8, [x9, #0x18]
1007a74c4:     	mov	x0, x24
1007a74c8:     	mov	x1, x26
1007a74cc:     	blr	x8
1007a74d0:     	mov	x26, x0
1007a74d4:     	ldr	x8, [x24]
1007a74d8:     	subs	x8, x8, #0x1
1007a74dc:     	str	x8, [x24]
1007a74e0:     	b.ne	0x1007a757c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x980>
1007a74e4:     	b	0x1007a73b4 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x7b8>
1007a74e8:     	csetm	w25, ne
1007a74ec:     	ldr	x8, [x24]
1007a74f0:     	subs	x8, x8, #0x1
1007a74f4:     	str	x8, [x24]
1007a74f8:     	b.ne	0x1007a702c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x430>
1007a74fc:     	b	0x1007a701c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x420>
1007a7500:     	ldrb	w8, [x8, #0xab]
1007a7504:     	tbnz	w8, #0x7, 0x1007a751c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x920>
1007a7508:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1007a750c:     	add	x0, x0, #0xa31
1007a7510:     	mov	x1, x24
1007a7514:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1007a7518:     	b	0x1007a7948 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xd4c>
1007a751c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a7520:     	ldr	x8, [x8, #0x2b8]
1007a7524:     	cmp	x24, x8
1007a7528:     	b.eq	0x1007a7960 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xd64>
1007a752c:     	ldr	x2, [x27, #0x310]
1007a7530:     	mov	x0, x21
1007a7534:     	mov	x1, x24
1007a7538:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a753c:     	mov	x26, x0
1007a7540:     	cbz	x0, 0x1007a7988 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xd8c>
1007a7544:     	mov	x0, x21
1007a7548:     	mov	x1, x26
1007a754c:     	mov	x2, x25
1007a7550:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007a7554:     	mov	x9, x26
1007a7558:     	mov	x26, x0
1007a755c:     	ldr	x8, [x9]
1007a7560:     	subs	x8, x8, #0x1
1007a7564:     	str	x8, [x9]
1007a7568:     	b.eq	0x1007a7a04 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xe08>
1007a756c:     	ldr	x8, [x24]
1007a7570:     	subs	x8, x8, #0x1
1007a7574:     	str	x8, [x24]
1007a7578:     	b.eq	0x1007a73b4 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x7b8>
1007a757c:     	ldr	x8, [x25]
1007a7580:     	subs	x8, x8, #0x1
1007a7584:     	str	x8, [x25]
1007a7588:     	b.eq	0x1007a73d4 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x7d8>
1007a758c:     	cbz	x26, 0x1007a7904 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xd08>
1007a7590:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a7594:     	ldr	x2, [x8, #0x900]
1007a7598:     	mov	x0, x21
1007a759c:     	mov	x1, x26
1007a75a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a75a4:     	mov	x24, x0
1007a75a8:     	ldr	x8, [x26]
1007a75ac:     	subs	x8, x8, #0x1
1007a75b0:     	str	x8, [x26]
1007a75b4:     	b.ne	0x1007a75c8 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x9cc>
1007a75b8:     	ldr	x8, [x26, #0x8]
1007a75bc:     	ldr	x8, [x8, #0x30]
1007a75c0:     	mov	x0, x26
1007a75c4:     	blr	x8
1007a75c8:     	cbz	x24, 0x1007a7908 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xd0c>
1007a75cc:     	mov	w8, #0x25               ; =37
1007a75d0:     	str	w8, [x23, #0x28]
1007a75d4:     	adrp	x25, 0x102602000 <__MergedGlobals.79>
1007a75d8:     	ldr	x2, [x25, #0x908]
1007a75dc:     	mov	x0, x21
1007a75e0:     	mov	x1, x24
1007a75e4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007a75e8:     	mov	x26, x0
1007a75ec:     	ldr	x8, [x24]
1007a75f0:     	subs	x8, x8, #0x1
1007a75f4:     	str	x8, [x24]
1007a75f8:     	b.ne	0x1007a760c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xa10>
1007a75fc:     	ldr	x8, [x24, #0x8]
1007a7600:     	ldr	x8, [x8, #0x30]
1007a7604:     	mov	x0, x24
1007a7608:     	blr	x8
1007a760c:     	cbz	x26, 0x1007a7904 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xd08>
1007a7610:     	mov	x24, x25
1007a7614:     	ldr	x2, [x27, #0x348]
1007a7618:     	mov	x0, x21
1007a761c:     	mov	x1, x26
1007a7620:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a7624:     	mov	x25, x0
1007a7628:     	ldr	x8, [x26]
1007a762c:     	subs	x8, x8, #0x1
1007a7630:     	str	x8, [x26]
1007a7634:     	b.ne	0x1007a7648 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xa4c>
1007a7638:     	ldr	x8, [x26, #0x8]
1007a763c:     	ldr	x8, [x8, #0x30]
1007a7640:     	mov	x0, x26
1007a7644:     	blr	x8
1007a7648:     	cbz	x25, 0x1007a7904 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xd08>
1007a764c:     	mov	w8, #0x25               ; =37
1007a7650:     	str	w8, [x23, #0x28]
1007a7654:     	ldr	x2, [x24, #0x908]
1007a7658:     	mov	x0, x21
1007a765c:     	mov	x1, x25
1007a7660:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007a7664:     	mov	x24, x0
1007a7668:     	ldr	x8, [x25]
1007a766c:     	subs	x8, x8, #0x1
1007a7670:     	str	x8, [x25]
1007a7674:     	b.ne	0x1007a7688 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xa8c>
1007a7678:     	ldr	x8, [x25, #0x8]
1007a767c:     	ldr	x8, [x8, #0x30]
1007a7680:     	mov	x0, x25
1007a7684:     	blr	x8
1007a7688:     	cbz	x24, 0x1007a7908 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xd0c>
1007a768c:     	mov	x0, x21
1007a7690:     	mov	x1, x24
1007a7694:     	bl	0x10256fa2c <_BUILTIN_LEN>
1007a7698:     	cbz	x0, 0x1007a79b8 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xdbc>
1007a769c:     	mov	x25, x0
1007a76a0:     	mov	w1, #0x2                ; =2
1007a76a4:     	bl	0x10243e9b4 <_RICH_COMPARE_NE_CBOOL_LONG_DIGIT>
1007a76a8:     	ldr	x8, [x25]
1007a76ac:     	subs	x8, x8, #0x1
1007a76b0:     	str	x8, [x25]
1007a76b4:     	b.ne	0x1007a76d0 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xad4>
1007a76b8:     	ldr	x8, [x25, #0x8]
1007a76bc:     	ldr	x8, [x8, #0x30]
1007a76c0:     	mov	x26, x0
1007a76c4:     	mov	x0, x25
1007a76c8:     	blr	x8
1007a76cc:     	mov	x0, x26
1007a76d0:     	tbnz	w0, #0x0, 0x1007a7298 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x69c>
1007a76d4:     	ldr	x2, [x27, #0x10]
1007a76d8:     	mov	x0, x21
1007a76dc:     	mov	x1, x24
1007a76e0:     	mov	x3, #0x0                ; =0
1007a76e4:     	bl	0x1007a7ac0 <_LOOKUP_SUBSCRIPT_CONST>
1007a76e8:     	cbz	x0, 0x1007a7a28 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xe2c>
1007a76ec:     	mov	x26, x0
1007a76f0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a76f4:     	ldr	x2, [x8, #0x900]
1007a76f8:     	mov	x0, x21
1007a76fc:     	mov	x1, x26
1007a7700:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a7704:     	mov	x25, x0
1007a7708:     	ldr	x8, [x26]
1007a770c:     	subs	x8, x8, #0x1
1007a7710:     	str	x8, [x26]
1007a7714:     	b.ne	0x1007a7728 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xb2c>
1007a7718:     	ldr	x8, [x26, #0x8]
1007a771c:     	ldr	x8, [x8, #0x30]
1007a7720:     	mov	x0, x26
1007a7724:     	blr	x8
1007a7728:     	cbz	x25, 0x1007a7a28 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xe2c>
1007a772c:     	mov	w8, #0x28               ; =40
1007a7730:     	str	w8, [x23, #0x28]
1007a7734:     	mov	x0, x21
1007a7738:     	mov	x1, x25
1007a773c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007a7740:     	mov	x26, x0
1007a7744:     	ldr	x8, [x25]
1007a7748:     	subs	x8, x8, #0x1
1007a774c:     	str	x8, [x25]
1007a7750:     	b.ne	0x1007a7764 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xb68>
1007a7754:     	ldr	x8, [x25, #0x8]
1007a7758:     	ldr	x8, [x8, #0x30]
1007a775c:     	mov	x0, x25
1007a7760:     	blr	x8
1007a7764:     	cbz	x26, 0x1007a7a28 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xe2c>
1007a7768:     	ldr	x2, [x27, #0x1b8]
1007a776c:     	mov	x0, x21
1007a7770:     	mov	x1, x26
1007a7774:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a7778:     	mov	x25, x0
1007a777c:     	ldr	x8, [x26]
1007a7780:     	subs	x8, x8, #0x1
1007a7784:     	str	x8, [x26]
1007a7788:     	b.ne	0x1007a779c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xba0>
1007a778c:     	ldr	x8, [x26, #0x8]
1007a7790:     	ldr	x8, [x8, #0x30]
1007a7794:     	mov	x0, x26
1007a7798:     	blr	x8
1007a779c:     	cbz	x25, 0x1007a7a28 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xe2c>
1007a77a0:     	mov	w8, #0x28               ; =40
1007a77a4:     	str	w8, [x23, #0x28]
1007a77a8:     	mov	x0, x21
1007a77ac:     	mov	x1, x25
1007a77b0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007a77b4:     	mov	x26, x0
1007a77b8:     	ldr	x8, [x25]
1007a77bc:     	subs	x8, x8, #0x1
1007a77c0:     	str	x8, [x25]
1007a77c4:     	b.ne	0x1007a77d8 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xbdc>
1007a77c8:     	ldr	x8, [x25, #0x8]
1007a77cc:     	ldr	x8, [x8, #0x30]
1007a77d0:     	mov	x0, x25
1007a77d4:     	blr	x8
1007a77d8:     	cbz	x26, 0x1007a7a28 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xe2c>
1007a77dc:     	mov	x0, x21
1007a77e0:     	mov	w1, #0x2                ; =2
1007a77e4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007a77e8:     	str	x0, [sp, #0x28]
1007a77ec:     	str	x26, [x0, #0x18]
1007a77f0:     	ldr	x2, [x27, #0x18]
1007a77f4:     	mov	x0, x21
1007a77f8:     	mov	x1, x24
1007a77fc:     	mov	w3, #0x1                ; =1
1007a7800:     	bl	0x1007a7ac0 <_LOOKUP_SUBSCRIPT_CONST>
1007a7804:     	cbz	x0, 0x1007a7a7c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xe80>
1007a7808:     	mov	x26, x0
1007a780c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a7810:     	ldr	x2, [x8, #0x900]
1007a7814:     	mov	x0, x21
1007a7818:     	mov	x1, x26
1007a781c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a7820:     	mov	x25, x0
1007a7824:     	ldr	x8, [x26]
1007a7828:     	subs	x8, x8, #0x1
1007a782c:     	str	x8, [x26]
1007a7830:     	b.ne	0x1007a7844 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xc48>
1007a7834:     	ldr	x8, [x26, #0x8]
1007a7838:     	ldr	x8, [x8, #0x30]
1007a783c:     	mov	x0, x26
1007a7840:     	blr	x8
1007a7844:     	cbz	x25, 0x1007a7a7c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xe80>
1007a7848:     	mov	w8, #0x28               ; =40
1007a784c:     	str	w8, [x23, #0x28]
1007a7850:     	mov	x0, x21
1007a7854:     	mov	x1, x25
1007a7858:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007a785c:     	mov	x26, x0
1007a7860:     	ldr	x8, [x25]
1007a7864:     	subs	x8, x8, #0x1
1007a7868:     	str	x8, [x25]
1007a786c:     	b.ne	0x1007a7880 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xc84>
1007a7870:     	ldr	x8, [x25, #0x8]
1007a7874:     	ldr	x8, [x8, #0x30]
1007a7878:     	mov	x0, x25
1007a787c:     	blr	x8
1007a7880:     	cbz	x26, 0x1007a7a7c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xe80>
1007a7884:     	ldr	x2, [x27, #0x1b8]
1007a7888:     	mov	x0, x21
1007a788c:     	mov	x1, x26
1007a7890:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a7894:     	mov	x25, x0
1007a7898:     	ldr	x8, [x26]
1007a789c:     	subs	x8, x8, #0x1
1007a78a0:     	str	x8, [x26]
1007a78a4:     	b.ne	0x1007a78b8 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xcbc>
1007a78a8:     	ldr	x8, [x26, #0x8]
1007a78ac:     	ldr	x8, [x8, #0x30]
1007a78b0:     	mov	x0, x26
1007a78b4:     	blr	x8
1007a78b8:     	cbz	x25, 0x1007a7a7c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xe80>
1007a78bc:     	mov	w8, #0x28               ; =40
1007a78c0:     	str	w8, [x23, #0x28]
1007a78c4:     	mov	x0, x21
1007a78c8:     	mov	x1, x25
1007a78cc:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007a78d0:     	mov	x26, x0
1007a78d4:     	ldr	x8, [x25]
1007a78d8:     	subs	x8, x8, #0x1
1007a78dc:     	str	x8, [x25]
1007a78e0:     	b.ne	0x1007a78f4 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xcf8>
1007a78e4:     	ldr	x8, [x25, #0x8]
1007a78e8:     	ldr	x8, [x8, #0x30]
1007a78ec:     	mov	x0, x25
1007a78f0:     	blr	x8
1007a78f4:     	cbz	x26, 0x1007a7a7c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xe80>
1007a78f8:     	ldr	x0, [sp, #0x28]
1007a78fc:     	str	x26, [x0, #0x20]
1007a7900:     	b	0x1007a72ac <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x6b0>
1007a7904:     	mov	x24, #0x0               ; =0
1007a7908:     	ldr	q0, [x21, #0x60]
1007a790c:     	str	q0, [sp, #0x30]
1007a7910:     	ldr	x25, [x21, #0x70]
1007a7914:     	str	xzr, [x21, #0x70]
1007a7918:     	mov	w1, #0x25               ; =37
1007a791c:     	stp	xzr, xzr, [x21, #0x60]
1007a7920:     	cbnz	x25, 0x1007a6e34 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x238>
1007a7924:     	b	0x1007a7058 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x45c>
1007a7928:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a792c:     	ldr	x9, [x9, #0x1c0]
1007a7930:     	ldr	x0, [x9]
1007a7934:     	ldr	x8, [x8, #0x18]
1007a7938:     	str	x8, [sp]
1007a793c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007a7940:     	add	x1, x1, #0x9e9
1007a7944:     	bl	0x102592940 <dyld_stub_binder+0x102592940>
1007a7948:     	mov	x26, #0x0               ; =0
1007a794c:     	ldr	x8, [x24]
1007a7950:     	subs	x8, x8, #0x1
1007a7954:     	str	x8, [x24]
1007a7958:     	b.ne	0x1007a757c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x980>
1007a795c:     	b	0x1007a73b4 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x7b8>
1007a7960:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a7964:     	ldr	x0, [x0, #0x2b8]
1007a7968:     	mov	x1, x25
1007a796c:     	bl	0x102592f64 <dyld_stub_binder+0x102592f64>
1007a7970:     	mov	x26, x0
1007a7974:     	ldr	x8, [x24]
1007a7978:     	subs	x8, x8, #0x1
1007a797c:     	str	x8, [x24]
1007a7980:     	b.ne	0x1007a757c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x980>
1007a7984:     	b	0x1007a73b4 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x7b8>
1007a7988:     	ldr	x2, [x24, #0x18]
1007a798c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a7990:     	ldr	x8, [x8, #0x1c0]
1007a7994:     	ldr	x0, [x8]
1007a7998:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007a799c:     	add	x1, x1, #0xa12
1007a79a0:     	bl	0x10240f270 <_SET_CURRENT_EXCEPTION_TYPE0_FORMAT1>
1007a79a4:     	ldr	x8, [x24]
1007a79a8:     	subs	x8, x8, #0x1
1007a79ac:     	str	x8, [x24]
1007a79b0:     	b.ne	0x1007a757c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x980>
1007a79b4:     	b	0x1007a73b4 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x7b8>
1007a79b8:     	ldr	q0, [x21, #0x60]
1007a79bc:     	str	q0, [sp, #0x30]
1007a79c0:     	ldr	x25, [x21, #0x70]
1007a79c4:     	str	xzr, [x21, #0x70]
1007a79c8:     	mov	w1, #0x26               ; =38
1007a79cc:     	stp	xzr, xzr, [x21, #0x60]
1007a79d0:     	cbnz	x25, 0x1007a6e34 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x238>
1007a79d4:     	b	0x1007a7058 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x45c>
1007a79d8:     	ldr	x8, [x21, #0x60]
1007a79dc:     	cbnz	x8, 0x1007a7948 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xd4c>
1007a79e0:     	ldr	x8, [x24, #0x8]
1007a79e4:     	ldr	x26, [x8, #0x68]
1007a79e8:     	ldr	x8, [x26]
1007a79ec:     	cbz	x8, 0x1007a7a6c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xe70>
1007a79f0:     	mov	x0, x24
1007a79f4:     	blr	x8
1007a79f8:     	tbnz	x0, #0x3f, 0x1007a7948 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xd4c>
1007a79fc:     	sub	x1, x0, #0x1
1007a7a00:     	b	0x1007a7a70 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xe74>
1007a7a04:     	ldr	x8, [x9, #0x8]
1007a7a08:     	ldr	x8, [x8, #0x30]
1007a7a0c:     	mov	x0, x9
1007a7a10:     	blr	x8
1007a7a14:     	ldr	x8, [x24]
1007a7a18:     	subs	x8, x8, #0x1
1007a7a1c:     	str	x8, [x24]
1007a7a20:     	b.ne	0x1007a757c <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x980>
1007a7a24:     	b	0x1007a73b4 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x7b8>
1007a7a28:     	ldr	q0, [x21, #0x60]
1007a7a2c:     	str	q0, [sp, #0x30]
1007a7a30:     	ldr	x25, [x21, #0x70]
1007a7a34:     	str	xzr, [x21, #0x70]
1007a7a38:     	mov	w1, #0x28               ; =40
1007a7a3c:     	stp	xzr, xzr, [x21, #0x60]
1007a7a40:     	cbnz	x25, 0x1007a6e34 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x238>
1007a7a44:     	b	0x1007a7058 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x45c>
1007a7a48:     	ldr	x8, [x9]
1007a7a4c:     	cbz	x8, 0x1007a74c0 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x8c4>
1007a7a50:     	str	x9, [sp, #0x30]
1007a7a54:     	mov	x0, x24
1007a7a58:     	blr	x8
1007a7a5c:     	tbnz	x0, #0x3f, 0x1007a7948 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xd4c>
1007a7a60:     	add	x26, x0, x26
1007a7a64:     	ldr	x9, [sp, #0x30]
1007a7a68:     	b	0x1007a74c0 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x8c4>
1007a7a6c:     	mov	x1, #-0x1               ; =-1
1007a7a70:     	ldr	x8, [x26, #0x18]
1007a7a74:     	mov	x0, x24
1007a7a78:     	b	0x1007a74cc <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x8d0>
1007a7a7c:     	ldr	q0, [x21, #0x60]
1007a7a80:     	str	q0, [sp, #0x30]
1007a7a84:     	ldr	x25, [x21, #0x70]
1007a7a88:     	stp	xzr, xzr, [x21, #0x68]
1007a7a8c:     	str	xzr, [x21, #0x60]
1007a7a90:     	ldr	x8, [sp, #0x28]
1007a7a94:     	ldr	x9, [x8]
1007a7a98:     	subs	x9, x9, #0x1
1007a7a9c:     	str	x9, [x8]
1007a7aa0:     	b.ne	0x1007a7ab4 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0xeb8>
1007a7aa4:     	ldr	x0, [sp, #0x28]
1007a7aa8:     	ldr	x8, [x0, #0x8]
1007a7aac:     	ldr	x8, [x8, #0x30]
1007a7ab0:     	blr	x8
1007a7ab4:     	mov	w1, #0x28               ; =40
1007a7ab8:     	cbnz	x25, 0x1007a6e34 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x238>
1007a7abc:     	b	0x1007a7058 <_impl_backend$services$cli_provider_route_service$$$function__5__provider_action+0x45c>

00000001007a7d9c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get>:
1007a7d9c:     	sub	sp, sp, #0x150
1007a7da0:     	stp	x28, x27, [sp, #0xf0]
1007a7da4:     	stp	x26, x25, [sp, #0x100]
1007a7da8:     	stp	x24, x23, [sp, #0x110]
1007a7dac:     	stp	x22, x21, [sp, #0x120]
1007a7db0:     	stp	x20, x19, [sp, #0x130]
1007a7db4:     	stp	x29, x30, [sp, #0x140]
1007a7db8:     	add	x29, sp, #0x140
1007a7dbc:     	mov	x21, x0
1007a7dc0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a7dc4:     	ldr	x8, [x8, #0x10]
1007a7dc8:     	ldr	x8, [x8]
1007a7dcc:     	stur	x8, [x29, #-0x60]
1007a7dd0:     	ldp	x20, x0, [x2]
1007a7dd4:     	ldr	x19, [x2, #0x10]
1007a7dd8:     	stp	xzr, xzr, [sp, #0xa0]
1007a7ddc:     	str	xzr, [sp, #0xb0]
1007a7de0:     	ldr	x8, [x0]
1007a7de4:     	subs	x8, x8, #0x1
1007a7de8:     	str	x8, [x0]
1007a7dec:     	b.eq	0x1007a7e00 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x64>
1007a7df0:     	adrp	x28, 0x102602000 <__MergedGlobals.79>
1007a7df4:     	ldr	x22, [x28, #0x878]
1007a7df8:     	cbnz	x22, 0x1007a7e18 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x7c>
1007a7dfc:     	b	0x1007a7e54 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xb8>
1007a7e00:     	ldr	x8, [x0, #0x8]
1007a7e04:     	ldr	x8, [x8, #0x30]
1007a7e08:     	blr	x8
1007a7e0c:     	adrp	x28, 0x102602000 <__MergedGlobals.79>
1007a7e10:     	ldr	x22, [x28, #0x878]
1007a7e14:     	cbz	x22, 0x1007a7e54 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xb8>
1007a7e18:     	ldr	x8, [x22]
1007a7e1c:     	cmp	x8, #0x2
1007a7e20:     	b.lt	0x1007a7e30 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x94>
1007a7e24:     	sub	x8, x8, #0x1
1007a7e28:     	str	x8, [x22]
1007a7e2c:     	b	0x1007a7e54 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xb8>
1007a7e30:     	ldr	x9, [x22, #0x10]
1007a7e34:     	cbz	x9, 0x1007a7e7c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xe0>
1007a7e38:     	subs	x8, x8, #0x1
1007a7e3c:     	str	x8, [x22]
1007a7e40:     	b.ne	0x1007a7e54 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xb8>
1007a7e44:     	ldr	x8, [x22, #0x8]
1007a7e48:     	ldr	x8, [x8, #0x30]
1007a7e4c:     	mov	x0, x22
1007a7e50:     	blr	x8
1007a7e54:     	adrp	x23, 0x102602000 <__MergedGlobals.79>
1007a7e58:     	add	x23, x23, #0x840
1007a7e5c:     	ldr	x1, [x23]
1007a7e60:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007a7e64:     	ldr	x2, [x8, #0xa80]
1007a7e68:     	mov	x0, x21
1007a7e6c:     	mov	w3, #0x30               ; =48
1007a7e70:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007a7e74:     	mov	x22, x0
1007a7e78:     	str	x0, [x23, #0x38]
1007a7e7c:     	ldr	x9, [x21, #0x38]
1007a7e80:     	add	x10, x22, #0x58
1007a7e84:     	ldr	x8, [x9, #0x8]
1007a7e88:     	str	x8, [x22, #0x88]
1007a7e8c:     	str	x10, [x9, #0x8]
1007a7e90:     	cbz	x8, 0x1007a7edc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x140>
1007a7e94:     	ldrb	w9, [x8, #0x45]
1007a7e98:     	cmp	w9, #0x1
1007a7e9c:     	b.eq	0x1007a7ebc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x120>
1007a7ea0:     	ldr	x9, [x8, #0x38]
1007a7ea4:     	ldr	x10, [x8, #0x20]
1007a7ea8:     	ldrsw	x11, [x10, #0xa8]
1007a7eac:     	add	x10, x10, x11, lsl #1
1007a7eb0:     	add	x10, x10, #0xb8
1007a7eb4:     	cmp	x9, x10
1007a7eb8:     	b.lo	0x1007a7edc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x140>
1007a7ebc:     	ldr	x9, [x22, #0x80]
1007a7ec0:     	cbz	x9, 0x1007a7edc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x140>
1007a7ec4:     	ldr	x8, [x8, #0x28]
1007a7ec8:     	str	x8, [x9, #0x10]
1007a7ecc:     	cbz	x8, 0x1007a7edc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x140>
1007a7ed0:     	ldr	x9, [x8]
1007a7ed4:     	add	x9, x9, #0x1
1007a7ed8:     	str	x9, [x8]
1007a7edc:     	str	wzr, [x22, #0x40]
1007a7ee0:     	ldr	x8, [x22]
1007a7ee4:     	add	x8, x8, #0x1
1007a7ee8:     	str	x8, [x22]
1007a7eec:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a7ef0:     	ldr	x2, [x8, #0x8e8]
1007a7ef4:     	mov	x0, x21
1007a7ef8:     	mov	x1, x20
1007a7efc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a7f00:     	mov	x24, x0
1007a7f04:     	cbz	x0, 0x1007a7f3c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1a0>
1007a7f08:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007a7f0c:     	add	x25, x25, #0xf78
1007a7f10:     	ldr	x2, [x25, #0x48]
1007a7f14:     	mov	x0, x21
1007a7f18:     	mov	x1, x24
1007a7f1c:     	bl	0x10241882c <_BUILTIN_FORMAT>
1007a7f20:     	mov	x23, x0
1007a7f24:     	ldr	x8, [x24]
1007a7f28:     	subs	x8, x8, #0x1
1007a7f2c:     	str	x8, [x24]
1007a7f30:     	b.eq	0x1007a7f44 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1a8>
1007a7f34:     	cbnz	x23, 0x1007a7f58 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1bc>
1007a7f38:     	b	0x1007a7fe8 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x24c>
1007a7f3c:     	mov	x23, #0x0               ; =0
1007a7f40:     	b	0x1007a7fec <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x250>
1007a7f44:     	ldr	x8, [x24, #0x8]
1007a7f48:     	ldr	x8, [x8, #0x30]
1007a7f4c:     	mov	x0, x24
1007a7f50:     	blr	x8
1007a7f54:     	cbz	x23, 0x1007a7fe8 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x24c>
1007a7f58:     	mov	x0, x21
1007a7f5c:     	mov	w1, #0x2                ; =2
1007a7f60:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007a7f64:     	mov	x24, x0
1007a7f68:     	str	x23, [x0, #0x18]
1007a7f6c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a7f70:     	ldr	x8, [x8, #0x910]
1007a7f74:     	ldr	x9, [x8]
1007a7f78:     	add	x9, x9, #0x1
1007a7f7c:     	str	x9, [x8]
1007a7f80:     	str	x8, [x0, #0x20]
1007a7f84:     	ldr	x0, [x25, #0x48]
1007a7f88:     	mov	x1, x24
1007a7f8c:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
1007a7f90:     	mov	x23, x0
1007a7f94:     	ldr	x8, [x24]
1007a7f98:     	subs	x8, x8, #0x1
1007a7f9c:     	str	x8, [x24]
1007a7fa0:     	b.ne	0x1007a7fb4 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x218>
1007a7fa4:     	ldr	x8, [x24, #0x8]
1007a7fa8:     	ldr	x8, [x8, #0x30]
1007a7fac:     	mov	x0, x24
1007a7fb0:     	blr	x8
1007a7fb4:     	mov	x0, x19
1007a7fb8:     	mov	x1, x23
1007a7fbc:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
1007a7fc0:     	mov	x24, x0
1007a7fc4:     	ldr	x8, [x23]
1007a7fc8:     	subs	x8, x8, #0x1
1007a7fcc:     	str	x8, [x23]
1007a7fd0:     	b.eq	0x1007a82c4 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x528>
1007a7fd4:     	cmp	w24, #0x1
1007a7fd8:     	b.eq	0x1007a82dc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x540>
1007a7fdc:     	cmn	w24, #0x1
1007a7fe0:     	b.ne	0x1007a8398 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x5fc>
1007a7fe4:     	mov	x23, #0x0               ; =0
1007a7fe8:     	mov	x24, #0x0               ; =0
1007a7fec:     	ldr	q0, [x21, #0x60]
1007a7ff0:     	str	q0, [sp, #0xa0]
1007a7ff4:     	ldr	x8, [x21, #0x70]
1007a7ff8:     	str	x8, [sp, #0xb0]
1007a7ffc:     	stp	xzr, xzr, [x21, #0x68]
1007a8000:     	str	xzr, [x21, #0x60]
1007a8004:     	mov	w1, #0x2c               ; =44
1007a8008:     	ldr	x25, [sp, #0xb0]
1007a800c:     	cbz	x25, 0x1007a8040 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x2a4>
1007a8010:     	ldr	x8, [x25, #0x18]
1007a8014:     	cmp	x8, x22
1007a8018:     	b.eq	0x1007a807c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x2e0>
1007a801c:     	mov	x0, x22
1007a8020:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a8024:     	str	x25, [x0, #0x10]
1007a8028:     	ldr	x8, [x25]
1007a802c:     	add	x8, x8, #0x1
1007a8030:     	str	x8, [x25]
1007a8034:     	ldr	x8, [sp, #0xb0]
1007a8038:     	cbnz	x8, 0x1007a8050 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x2b4>
1007a803c:     	b	0x1007a8078 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x2dc>
1007a8040:     	mov	x0, x22
1007a8044:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a8048:     	ldr	x8, [sp, #0xb0]
1007a804c:     	cbz	x8, 0x1007a8078 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x2dc>
1007a8050:     	ldr	x9, [x8]
1007a8054:     	subs	x9, x9, #0x1
1007a8058:     	str	x9, [x8]
1007a805c:     	b.ne	0x1007a8078 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x2dc>
1007a8060:     	ldr	x9, [x8, #0x8]
1007a8064:     	ldr	x9, [x9, #0x30]
1007a8068:     	mov	x25, x0
1007a806c:     	mov	x0, x8
1007a8070:     	blr	x9
1007a8074:     	mov	x0, x25
1007a8078:     	str	x0, [sp, #0xb0]
1007a807c:     	stp	x24, x23, [sp, #0x20]
1007a8080:     	stp	x19, xzr, [sp, #0x10]
1007a8084:     	stp	x20, xzr, [sp]
1007a8088:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007a808c:     	add	x1, x1, #0xd69
1007a8090:     	mov	x0, x22
1007a8094:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007a8098:     	ldr	x0, [x28, #0x878]
1007a809c:     	cmp	x22, x0
1007a80a0:     	b.ne	0x1007a80c4 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x328>
1007a80a4:     	ldr	x8, [x0]
1007a80a8:     	subs	x8, x8, #0x1
1007a80ac:     	str	x8, [x0]
1007a80b0:     	b.ne	0x1007a80c0 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x324>
1007a80b4:     	ldr	x8, [x0, #0x8]
1007a80b8:     	ldr	x8, [x8, #0x30]
1007a80bc:     	blr	x8
1007a80c0:     	str	xzr, [x28, #0x878]
1007a80c4:     	ldr	x8, [x21, #0x38]
1007a80c8:     	ldr	x9, [x8, #0x8]
1007a80cc:     	ldp	x22, x9, [x9, #0x28]
1007a80d0:     	str	x9, [x8, #0x8]
1007a80d4:     	mov	w8, #-0x1               ; =-1
1007a80d8:     	str	w8, [x22, #0x40]
1007a80dc:     	ldr	x0, [x22, #0x10]
1007a80e0:     	cbz	x0, 0x1007a80f8 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x35c>
1007a80e4:     	str	xzr, [x22, #0x10]
1007a80e8:     	ldr	x8, [x0]
1007a80ec:     	subs	x8, x8, #0x1
1007a80f0:     	str	x8, [x0]
1007a80f4:     	b.eq	0x1007a82a4 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x508>
1007a80f8:     	ldr	x8, [x22]
1007a80fc:     	subs	x8, x8, #0x1
1007a8100:     	str	x8, [x22]
1007a8104:     	b.ne	0x1007a8118 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x37c>
1007a8108:     	ldr	x8, [x22, #0x8]
1007a810c:     	ldr	x8, [x8, #0x30]
1007a8110:     	mov	x0, x22
1007a8114:     	blr	x8
1007a8118:     	str	xzr, [x22, #0x88]
1007a811c:     	ldr	q0, [sp, #0xa0]
1007a8120:     	str	q0, [sp, #0x40]
1007a8124:     	ldr	x8, [sp, #0xb0]
1007a8128:     	str	x8, [sp, #0x50]
1007a812c:     	stp	xzr, xzr, [sp, #0xa0]
1007a8130:     	str	xzr, [sp, #0xb0]
1007a8134:     	cbz	x24, 0x1007a8158 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x3bc>
1007a8138:     	ldr	x8, [x24]
1007a813c:     	subs	x8, x8, #0x1
1007a8140:     	str	x8, [x24]
1007a8144:     	b.ne	0x1007a8158 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x3bc>
1007a8148:     	ldr	x8, [x24, #0x8]
1007a814c:     	ldr	x8, [x8, #0x30]
1007a8150:     	mov	x0, x24
1007a8154:     	blr	x8
1007a8158:     	cbz	x23, 0x1007a817c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x3e0>
1007a815c:     	ldr	x8, [x23]
1007a8160:     	subs	x8, x8, #0x1
1007a8164:     	str	x8, [x23]
1007a8168:     	b.ne	0x1007a817c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x3e0>
1007a816c:     	ldr	x8, [x23, #0x8]
1007a8170:     	ldr	x8, [x8, #0x30]
1007a8174:     	mov	x0, x23
1007a8178:     	blr	x8
1007a817c:     	ldr	q0, [sp, #0x40]
1007a8180:     	str	q0, [sp, #0xa0]
1007a8184:     	ldr	x8, [sp, #0x50]
1007a8188:     	str	x8, [sp, #0xb0]
1007a818c:     	ldr	x8, [x20]
1007a8190:     	subs	x8, x8, #0x1
1007a8194:     	str	x8, [x20]
1007a8198:     	b.eq	0x1007a8270 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x4d4>
1007a819c:     	ldr	x8, [x19]
1007a81a0:     	subs	x8, x8, #0x1
1007a81a4:     	str	x8, [x19]
1007a81a8:     	b.eq	0x1007a8290 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x4f4>
1007a81ac:     	ldr	x8, [sp, #0xb0]
1007a81b0:     	ldp	x0, x20, [x21, #0x60]
1007a81b4:     	ldr	x19, [x21, #0x70]
1007a81b8:     	ldr	q0, [sp, #0xa0]
1007a81bc:     	str	q0, [x21, #0x60]
1007a81c0:     	str	x8, [x21, #0x70]
1007a81c4:     	cbz	x0, 0x1007a81e4 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x448>
1007a81c8:     	ldr	x8, [x0]
1007a81cc:     	subs	x8, x8, #0x1
1007a81d0:     	str	x8, [x0]
1007a81d4:     	b.ne	0x1007a81e4 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x448>
1007a81d8:     	ldr	x8, [x0, #0x8]
1007a81dc:     	ldr	x8, [x8, #0x30]
1007a81e0:     	blr	x8
1007a81e4:     	cbz	x20, 0x1007a8208 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x46c>
1007a81e8:     	ldr	x8, [x20]
1007a81ec:     	subs	x8, x8, #0x1
1007a81f0:     	str	x8, [x20]
1007a81f4:     	b.ne	0x1007a8208 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x46c>
1007a81f8:     	ldr	x8, [x20, #0x8]
1007a81fc:     	ldr	x8, [x8, #0x30]
1007a8200:     	mov	x0, x20
1007a8204:     	blr	x8
1007a8208:     	mov	x0, #0x0                ; =0
1007a820c:     	cbz	x19, 0x1007a8238 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x49c>
1007a8210:     	ldr	x8, [x19]
1007a8214:     	subs	x8, x8, #0x1
1007a8218:     	str	x8, [x19]
1007a821c:     	b.ne	0x1007a8238 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x49c>
1007a8220:     	ldr	x8, [x19, #0x8]
1007a8224:     	ldr	x8, [x8, #0x30]
1007a8228:     	mov	x20, x0
1007a822c:     	mov	x0, x19
1007a8230:     	blr	x8
1007a8234:     	mov	x0, x20
1007a8238:     	ldur	x8, [x29, #-0x60]
1007a823c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a8240:     	ldr	x9, [x9, #0x10]
1007a8244:     	ldr	x9, [x9]
1007a8248:     	cmp	x9, x8
1007a824c:     	b.ne	0x1007a91f0 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1454>
1007a8250:     	ldp	x29, x30, [sp, #0x140]
1007a8254:     	ldp	x20, x19, [sp, #0x130]
1007a8258:     	ldp	x22, x21, [sp, #0x120]
1007a825c:     	ldp	x24, x23, [sp, #0x110]
1007a8260:     	ldp	x26, x25, [sp, #0x100]
1007a8264:     	ldp	x28, x27, [sp, #0xf0]
1007a8268:     	add	sp, sp, #0x150
1007a826c:     	ret
1007a8270:     	ldr	x8, [x20, #0x8]
1007a8274:     	ldr	x8, [x8, #0x30]
1007a8278:     	mov	x0, x20
1007a827c:     	blr	x8
1007a8280:     	ldr	x8, [x19]
1007a8284:     	subs	x8, x8, #0x1
1007a8288:     	str	x8, [x19]
1007a828c:     	b.ne	0x1007a81ac <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x410>
1007a8290:     	ldr	x8, [x19, #0x8]
1007a8294:     	ldr	x8, [x8, #0x30]
1007a8298:     	mov	x0, x19
1007a829c:     	blr	x8
1007a82a0:     	b	0x1007a81ac <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x410>
1007a82a4:     	ldr	x8, [x0, #0x8]
1007a82a8:     	ldr	x8, [x8, #0x30]
1007a82ac:     	blr	x8
1007a82b0:     	ldr	x8, [x22]
1007a82b4:     	subs	x8, x8, #0x1
1007a82b8:     	str	x8, [x22]
1007a82bc:     	b.ne	0x1007a8118 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x37c>
1007a82c0:     	b	0x1007a8108 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x36c>
1007a82c4:     	ldr	x8, [x23, #0x8]
1007a82c8:     	ldr	x8, [x8, #0x30]
1007a82cc:     	mov	x0, x23
1007a82d0:     	blr	x8
1007a82d4:     	cmp	w24, #0x1
1007a82d8:     	b.ne	0x1007a7fdc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x240>
1007a82dc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a82e0:     	ldr	x2, [x8, #0x918]
1007a82e4:     	mov	x0, x21
1007a82e8:     	mov	x1, x20
1007a82ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a82f0:     	cbz	x0, 0x1007a8480 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x6e4>
1007a82f4:     	mov	x23, x0
1007a82f8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a82fc:     	ldr	x2, [x8, #0x888]
1007a8300:     	mov	x0, x21
1007a8304:     	mov	x1, x20
1007a8308:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a830c:     	cbz	x0, 0x1007a8400 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x664>
1007a8310:     	mov	x25, x0
1007a8314:     	mov	w8, #0x2e               ; =46
1007a8318:     	str	w8, [x22, #0x28]
1007a831c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a8320:     	ldr	x2, [x8, #0x920]
1007a8324:     	mov	x0, x21
1007a8328:     	mov	x1, x25
1007a832c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007a8330:     	mov	x24, x0
1007a8334:     	ldr	x8, [x25]
1007a8338:     	subs	x8, x8, #0x1
1007a833c:     	str	x8, [x25]
1007a8340:     	b.ne	0x1007a8354 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x5b8>
1007a8344:     	ldr	x8, [x25, #0x8]
1007a8348:     	ldr	x8, [x8, #0x30]
1007a834c:     	mov	x0, x25
1007a8350:     	blr	x8
1007a8354:     	cbz	x24, 0x1007a8400 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x664>
1007a8358:     	mov	w8, #0x2e               ; =46
1007a835c:     	str	w8, [x22, #0x28]
1007a8360:     	mov	x0, x21
1007a8364:     	mov	x1, x23
1007a8368:     	mov	x2, x24
1007a836c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007a8370:     	ldr	x8, [x23]
1007a8374:     	subs	x8, x8, #0x1
1007a8378:     	str	x8, [x23]
1007a837c:     	b.eq	0x1007a843c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x6a0>
1007a8380:     	ldr	x8, [x24]
1007a8384:     	subs	x8, x8, #0x1
1007a8388:     	str	x8, [x24]
1007a838c:     	b.eq	0x1007a8464 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x6c8>
1007a8390:     	cbnz	x0, 0x1007a860c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x870>
1007a8394:     	b	0x1007a8480 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x6e4>
1007a8398:     	mov	w8, #0x32               ; =50
1007a839c:     	str	w8, [x22, #0x28]
1007a83a0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a83a4:     	ldr	x2, [x8, #0x930]
1007a83a8:     	mov	x0, x21
1007a83ac:     	mov	x1, x20
1007a83b0:     	mov	x3, x19
1007a83b4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007a83b8:     	cbnz	x0, 0x1007a887c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xae0>
1007a83bc:     	ldr	q0, [x21, #0x60]
1007a83c0:     	str	q0, [sp, #0xa0]
1007a83c4:     	ldr	x8, [x21, #0x70]
1007a83c8:     	str	x8, [sp, #0xb0]
1007a83cc:     	stp	xzr, xzr, [x21, #0x68]
1007a83d0:     	str	xzr, [x21, #0x60]
1007a83d4:     	stur	x8, [x29, #-0x70]
1007a83d8:     	ldr	q0, [sp, #0xa0]
1007a83dc:     	stur	q0, [x29, #-0x80]
1007a83e0:     	mov	x23, #0x0               ; =0
1007a83e4:     	mov	x24, #0x0               ; =0
1007a83e8:     	ldur	q0, [x29, #-0x80]
1007a83ec:     	str	q0, [sp, #0xa0]
1007a83f0:     	ldur	x8, [x29, #-0x70]
1007a83f4:     	str	x8, [sp, #0xb0]
1007a83f8:     	mov	w1, #0x32               ; =50
1007a83fc:     	b	0x1007a8008 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x26c>
1007a8400:     	ldr	q0, [x21, #0x60]
1007a8404:     	str	q0, [sp, #0xa0]
1007a8408:     	ldr	x8, [x21, #0x70]
1007a840c:     	str	x8, [sp, #0xb0]
1007a8410:     	stp	xzr, xzr, [x21, #0x68]
1007a8414:     	str	xzr, [x21, #0x60]
1007a8418:     	ldr	x8, [x23]
1007a841c:     	subs	x8, x8, #0x1
1007a8420:     	str	x8, [x23]
1007a8424:     	b.ne	0x1007a8498 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x6fc>
1007a8428:     	ldr	x8, [x23, #0x8]
1007a842c:     	ldr	x8, [x8, #0x30]
1007a8430:     	mov	x0, x23
1007a8434:     	blr	x8
1007a8438:     	b	0x1007a8498 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x6fc>
1007a843c:     	ldr	x8, [x23, #0x8]
1007a8440:     	ldr	x8, [x8, #0x30]
1007a8444:     	mov	x25, x0
1007a8448:     	mov	x0, x23
1007a844c:     	blr	x8
1007a8450:     	mov	x0, x25
1007a8454:     	ldr	x8, [x24]
1007a8458:     	subs	x8, x8, #0x1
1007a845c:     	str	x8, [x24]
1007a8460:     	b.ne	0x1007a8390 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x5f4>
1007a8464:     	ldr	x8, [x24, #0x8]
1007a8468:     	ldr	x8, [x8, #0x30]
1007a846c:     	mov	x23, x0
1007a8470:     	mov	x0, x24
1007a8474:     	blr	x8
1007a8478:     	mov	x0, x23
1007a847c:     	cbnz	x23, 0x1007a860c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x870>
1007a8480:     	ldr	q0, [x21, #0x60]
1007a8484:     	str	q0, [sp, #0xa0]
1007a8488:     	ldr	x8, [x21, #0x70]
1007a848c:     	str	x8, [sp, #0xb0]
1007a8490:     	stp	xzr, xzr, [x21, #0x68]
1007a8494:     	str	xzr, [x21, #0x60]
1007a8498:     	ldr	q0, [sp, #0xa0]
1007a849c:     	str	q0, [sp, #0x80]
1007a84a0:     	ldr	x8, [sp, #0xb0]
1007a84a4:     	str	x8, [sp, #0x90]
1007a84a8:     	stp	xzr, xzr, [sp, #0xa8]
1007a84ac:     	str	xzr, [sp, #0xa0]
1007a84b0:     	ldr	x26, [x21, #0x140]
1007a84b4:     	cbz	x26, 0x1007a84c4 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x728>
1007a84b8:     	ldr	x8, [x26]
1007a84bc:     	add	x8, x8, #0x1
1007a84c0:     	str	x8, [x26]
1007a84c4:     	ldr	x23, [sp, #0x90]
1007a84c8:     	mov	x0, x22
1007a84cc:     	mov	w1, #0x2e               ; =46
1007a84d0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a84d4:     	cbz	x23, 0x1007a84fc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x760>
1007a84d8:     	str	x23, [x0, #0x10]
1007a84dc:     	ldr	x8, [x23]
1007a84e0:     	cbnz	x8, 0x1007a84fc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x760>
1007a84e4:     	ldr	x8, [x23, #0x8]
1007a84e8:     	ldr	x8, [x8, #0x30]
1007a84ec:     	mov	x24, x0
1007a84f0:     	mov	x0, x23
1007a84f4:     	blr	x8
1007a84f8:     	mov	x0, x24
1007a84fc:     	str	x0, [sp, #0x90]
1007a8500:     	add	x1, sp, #0x80
1007a8504:     	mov	x0, x21
1007a8508:     	bl	0x1007a68bc <_PUBLISH_CURRENT_EXCEPTION>
1007a850c:     	ldr	x8, [x21, #0x140]
1007a8510:     	ldr	x1, [x8, #0x8]
1007a8514:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a8518:     	ldr	x8, [x8, #0xe0]
1007a851c:     	ldr	x2, [x8]
1007a8520:     	mov	x0, x21
1007a8524:     	bl	0x1007a69fc <_EXCEPTION_MATCH_BOOL>
1007a8528:     	cbz	w0, 0x1007a8700 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x964>
1007a852c:     	ldr	x23, [x21, #0x140]
1007a8530:     	ldr	x8, [x23]
1007a8534:     	add	x8, x8, #0x1
1007a8538:     	str	x8, [x23]
1007a853c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a8540:     	ldr	x2, [x8, #0x8d8]
1007a8544:     	mov	x0, x21
1007a8548:     	mov	x1, x20
1007a854c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a8550:     	cbz	x0, 0x1007a87b4 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xa18>
1007a8554:     	mov	x24, x0
1007a8558:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a855c:     	ldr	x27, [x8, #0x928]
1007a8560:     	mov	x0, x23
1007a8564:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007a8568:     	cbz	x0, 0x1007a8734 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x998>
1007a856c:     	mov	x25, x0
1007a8570:     	mov	w8, #0x30               ; =48
1007a8574:     	str	w8, [x22, #0x28]
1007a8578:     	stp	x27, x0, [x29, #-0x80]
1007a857c:     	sub	x2, x29, #0x80
1007a8580:     	mov	x0, x21
1007a8584:     	mov	x1, x24
1007a8588:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007a858c:     	ldr	x8, [x24]
1007a8590:     	subs	x8, x8, #0x1
1007a8594:     	str	x8, [x24]
1007a8598:     	b.eq	0x1007a8770 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x9d4>
1007a859c:     	ldr	x8, [x25]
1007a85a0:     	subs	x8, x8, #0x1
1007a85a4:     	str	x8, [x25]
1007a85a8:     	b.eq	0x1007a8798 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x9fc>
1007a85ac:     	cbz	x0, 0x1007a87b4 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xa18>
1007a85b0:     	ldr	x8, [x23]
1007a85b4:     	subs	x8, x8, #0x1
1007a85b8:     	str	x8, [x23]
1007a85bc:     	b.ne	0x1007a85d8 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x83c>
1007a85c0:     	ldr	x8, [x23, #0x8]
1007a85c4:     	ldr	x8, [x8, #0x30]
1007a85c8:     	mov	x22, x0
1007a85cc:     	mov	x0, x23
1007a85d0:     	blr	x8
1007a85d4:     	mov	x0, x22
1007a85d8:     	ldr	x8, [x21, #0x140]
1007a85dc:     	str	x26, [x21, #0x140]
1007a85e0:     	cbz	x8, 0x1007a860c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x870>
1007a85e4:     	ldr	x9, [x8]
1007a85e8:     	subs	x9, x9, #0x1
1007a85ec:     	str	x9, [x8]
1007a85f0:     	b.ne	0x1007a860c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x870>
1007a85f4:     	ldr	x9, [x8, #0x8]
1007a85f8:     	ldr	x9, [x9, #0x30]
1007a85fc:     	mov	x22, x0
1007a8600:     	mov	x0, x8
1007a8604:     	blr	x9
1007a8608:     	mov	x0, x22
1007a860c:     	mov	x23, #0x0               ; =0
1007a8610:     	mov	x24, #0x0               ; =0
1007a8614:     	ldr	x8, [x21, #0x38]
1007a8618:     	ldr	x9, [x8, #0x8]
1007a861c:     	ldp	x21, x9, [x9, #0x28]
1007a8620:     	str	x9, [x8, #0x8]
1007a8624:     	mov	w8, #-0x1               ; =-1
1007a8628:     	str	w8, [x21, #0x40]
1007a862c:     	ldr	x8, [x21, #0x10]
1007a8630:     	mov	x22, x0
1007a8634:     	cbz	x8, 0x1007a8660 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x8c4>
1007a8638:     	str	xzr, [x21, #0x10]
1007a863c:     	ldr	x9, [x8]
1007a8640:     	subs	x9, x9, #0x1
1007a8644:     	str	x9, [x8]
1007a8648:     	b.ne	0x1007a8660 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x8c4>
1007a864c:     	ldr	x9, [x8, #0x8]
1007a8650:     	ldr	x9, [x9, #0x30]
1007a8654:     	mov	x0, x8
1007a8658:     	blr	x9
1007a865c:     	mov	x0, x22
1007a8660:     	ldr	x8, [x21]
1007a8664:     	subs	x8, x8, #0x1
1007a8668:     	str	x8, [x21]
1007a866c:     	b.ne	0x1007a8684 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x8e8>
1007a8670:     	ldr	x8, [x21, #0x8]
1007a8674:     	ldr	x8, [x8, #0x30]
1007a8678:     	mov	x0, x21
1007a867c:     	blr	x8
1007a8680:     	mov	x0, x22
1007a8684:     	str	xzr, [x21, #0x88]
1007a8688:     	cbz	x24, 0x1007a86b0 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x914>
1007a868c:     	ldr	x8, [x24]
1007a8690:     	subs	x8, x8, #0x1
1007a8694:     	str	x8, [x24]
1007a8698:     	b.ne	0x1007a86b0 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x914>
1007a869c:     	ldr	x8, [x24, #0x8]
1007a86a0:     	ldr	x8, [x8, #0x30]
1007a86a4:     	mov	x0, x24
1007a86a8:     	blr	x8
1007a86ac:     	mov	x0, x22
1007a86b0:     	cbz	x23, 0x1007a86d8 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x93c>
1007a86b4:     	ldr	x8, [x23]
1007a86b8:     	subs	x8, x8, #0x1
1007a86bc:     	str	x8, [x23]
1007a86c0:     	b.ne	0x1007a86d8 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x93c>
1007a86c4:     	ldr	x8, [x23, #0x8]
1007a86c8:     	ldr	x8, [x8, #0x30]
1007a86cc:     	mov	x0, x23
1007a86d0:     	blr	x8
1007a86d4:     	mov	x0, x22
1007a86d8:     	ldr	x8, [x20]
1007a86dc:     	subs	x8, x8, #0x1
1007a86e0:     	str	x8, [x20]
1007a86e4:     	b.ne	0x1007a8210 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x474>
1007a86e8:     	ldr	x8, [x20, #0x8]
1007a86ec:     	ldr	x8, [x8, #0x30]
1007a86f0:     	mov	x0, x20
1007a86f4:     	blr	x8
1007a86f8:     	mov	x0, x22
1007a86fc:     	b	0x1007a8210 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x474>
1007a8700:     	add	x1, sp, #0xa0
1007a8704:     	mov	x0, x21
1007a8708:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007a870c:     	tbz	w0, #0x0, 0x1007a8de8 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x104c>
1007a8710:     	mov	w1, #0x0                ; =0
1007a8714:     	ldr	x8, [sp, #0xb0]
1007a8718:     	cbz	x8, 0x1007a8818 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xa7c>
1007a871c:     	ldr	x9, [x8, #0x18]
1007a8720:     	cmp	x9, x22
1007a8724:     	b.ne	0x1007a8818 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xa7c>
1007a8728:     	ldr	w8, [x8, #0x24]
1007a872c:     	str	w8, [x22, #0x28]
1007a8730:     	b	0x1007a8818 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xa7c>
1007a8734:     	ldr	q0, [x21, #0x60]
1007a8738:     	str	q0, [sp, #0xa0]
1007a873c:     	ldr	x8, [x21, #0x70]
1007a8740:     	str	x8, [sp, #0xb0]
1007a8744:     	stp	xzr, xzr, [x21, #0x68]
1007a8748:     	str	xzr, [x21, #0x60]
1007a874c:     	ldr	x8, [x24]
1007a8750:     	subs	x8, x8, #0x1
1007a8754:     	str	x8, [x24]
1007a8758:     	b.ne	0x1007a87cc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xa30>
1007a875c:     	ldr	x8, [x24, #0x8]
1007a8760:     	ldr	x8, [x8, #0x30]
1007a8764:     	mov	x0, x24
1007a8768:     	blr	x8
1007a876c:     	b	0x1007a87cc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xa30>
1007a8770:     	ldr	x8, [x24, #0x8]
1007a8774:     	ldr	x8, [x8, #0x30]
1007a8778:     	mov	x27, x0
1007a877c:     	mov	x0, x24
1007a8780:     	blr	x8
1007a8784:     	mov	x0, x27
1007a8788:     	ldr	x8, [x25]
1007a878c:     	subs	x8, x8, #0x1
1007a8790:     	str	x8, [x25]
1007a8794:     	b.ne	0x1007a85ac <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x810>
1007a8798:     	ldr	x8, [x25, #0x8]
1007a879c:     	ldr	x8, [x8, #0x30]
1007a87a0:     	mov	x24, x0
1007a87a4:     	mov	x0, x25
1007a87a8:     	blr	x8
1007a87ac:     	mov	x0, x24
1007a87b0:     	cbnz	x24, 0x1007a85b0 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x814>
1007a87b4:     	ldr	q0, [x21, #0x60]
1007a87b8:     	str	q0, [sp, #0xa0]
1007a87bc:     	ldr	x8, [x21, #0x70]
1007a87c0:     	str	x8, [sp, #0xb0]
1007a87c4:     	stp	xzr, xzr, [x21, #0x68]
1007a87c8:     	str	xzr, [x21, #0x60]
1007a87cc:     	ldr	q0, [sp, #0xa0]
1007a87d0:     	stur	q0, [x29, #-0x80]
1007a87d4:     	ldr	x8, [sp, #0xb0]
1007a87d8:     	stur	x8, [x29, #-0x70]
1007a87dc:     	stp	xzr, xzr, [sp, #0xa8]
1007a87e0:     	str	xzr, [sp, #0xa0]
1007a87e4:     	ldr	x8, [x23]
1007a87e8:     	subs	x8, x8, #0x1
1007a87ec:     	str	x8, [x23]
1007a87f0:     	b.ne	0x1007a8804 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xa68>
1007a87f4:     	ldr	x8, [x23, #0x8]
1007a87f8:     	ldr	x8, [x8, #0x30]
1007a87fc:     	mov	x0, x23
1007a8800:     	blr	x8
1007a8804:     	ldur	q0, [x29, #-0x80]
1007a8808:     	str	q0, [sp, #0xa0]
1007a880c:     	ldur	x8, [x29, #-0x70]
1007a8810:     	str	x8, [sp, #0xb0]
1007a8814:     	mov	w1, #0x30               ; =48
1007a8818:     	ldr	q0, [sp, #0xa0]
1007a881c:     	str	q0, [sp, #0x60]
1007a8820:     	ldr	x8, [sp, #0xb0]
1007a8824:     	str	x8, [sp, #0x70]
1007a8828:     	stp	xzr, xzr, [sp, #0xa8]
1007a882c:     	str	xzr, [sp, #0xa0]
1007a8830:     	ldr	x0, [x21, #0x140]
1007a8834:     	str	x26, [x21, #0x140]
1007a8838:     	cbz	x0, 0x1007a8860 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xac4>
1007a883c:     	ldr	x8, [x0]
1007a8840:     	subs	x8, x8, #0x1
1007a8844:     	str	x8, [x0]
1007a8848:     	b.ne	0x1007a8860 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xac4>
1007a884c:     	ldr	x8, [x0, #0x8]
1007a8850:     	ldr	x8, [x8, #0x30]
1007a8854:     	mov	x23, x1
1007a8858:     	blr	x8
1007a885c:     	mov	x1, x23
1007a8860:     	mov	x23, #0x0               ; =0
1007a8864:     	mov	x24, #0x0               ; =0
1007a8868:     	ldr	q0, [sp, #0x60]
1007a886c:     	str	q0, [sp, #0xa0]
1007a8870:     	ldr	x8, [sp, #0x70]
1007a8874:     	str	x8, [sp, #0xb0]
1007a8878:     	b	0x1007a8008 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x26c>
1007a887c:     	mov	x23, x0
1007a8880:     	bl	0x10249cff8 <_MAKE_UNPACK_ITERATOR>
1007a8884:     	mov	x25, x0
1007a8888:     	ldr	x8, [x23]
1007a888c:     	subs	x8, x8, #0x1
1007a8890:     	str	x8, [x23]
1007a8894:     	b.ne	0x1007a88a8 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xb0c>
1007a8898:     	ldr	x8, [x23, #0x8]
1007a889c:     	ldr	x8, [x8, #0x30]
1007a88a0:     	mov	x0, x23
1007a88a4:     	blr	x8
1007a88a8:     	cbz	x25, 0x1007a83bc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x620>
1007a88ac:     	ldr	x8, [x25, #0x8]
1007a88b0:     	ldr	x8, [x8, #0xe0]
1007a88b4:     	mov	x0, x25
1007a88b8:     	blr	x8
1007a88bc:     	mov	x24, x0
1007a88c0:     	cbz	x0, 0x1007a912c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1390>
1007a88c4:     	ldr	x8, [x25, #0x8]
1007a88c8:     	ldr	x8, [x8, #0xe0]
1007a88cc:     	mov	x0, x25
1007a88d0:     	blr	x8
1007a88d4:     	cbz	x0, 0x1007a9140 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x13a4>
1007a88d8:     	mov	x23, x0
1007a88dc:     	add	x1, sp, #0xa0
1007a88e0:     	mov	x0, x21
1007a88e4:     	mov	x2, x25
1007a88e8:     	bl	0x1007a926c <_UNPACK_ITERATOR_CHECK>
1007a88ec:     	tbz	w0, #0x0, 0x1007a9154 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x13b8>
1007a88f0:     	ldr	x8, [x25]
1007a88f4:     	subs	x8, x8, #0x1
1007a88f8:     	str	x8, [x25]
1007a88fc:     	b.eq	0x1007a8920 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xb84>
1007a8900:     	ldr	x8, [x24]
1007a8904:     	cbz	x8, 0x1007a8938 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xb9c>
1007a8908:     	ldr	x8, [x23]
1007a890c:     	cbz	x8, 0x1007a8950 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xbb4>
1007a8910:     	mov	x0, x24
1007a8914:     	bl	0x1007a5d4c <_CHECK_IF_TRUE>
1007a8918:     	cbnz	w0, 0x1007a896c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xbd0>
1007a891c:     	b	0x1007a89b4 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xc18>
1007a8920:     	ldr	x8, [x25, #0x8]
1007a8924:     	ldr	x8, [x8, #0x30]
1007a8928:     	mov	x0, x25
1007a892c:     	blr	x8
1007a8930:     	ldr	x8, [x24]
1007a8934:     	cbnz	x8, 0x1007a8908 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xb6c>
1007a8938:     	ldr	x8, [x24, #0x8]
1007a893c:     	ldr	x8, [x8, #0x30]
1007a8940:     	mov	x0, x24
1007a8944:     	blr	x8
1007a8948:     	ldr	x8, [x23]
1007a894c:     	cbnz	x8, 0x1007a8910 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xb74>
1007a8950:     	ldr	x8, [x23, #0x8]
1007a8954:     	ldr	x8, [x8, #0x30]
1007a8958:     	mov	x0, x23
1007a895c:     	blr	x8
1007a8960:     	mov	x0, x24
1007a8964:     	bl	0x1007a5d4c <_CHECK_IF_TRUE>
1007a8968:     	cbz	w0, 0x1007a89b4 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xc18>
1007a896c:     	cmn	w0, #0x1
1007a8970:     	b.eq	0x1007a8994 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xbf8>
1007a8974:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a8978:     	ldr	x1, [x8, #0x938]
1007a897c:     	mov	x0, x23
1007a8980:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
1007a8984:     	cmp	w0, #0x1
1007a8988:     	b.eq	0x1007a89b4 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xc18>
1007a898c:     	cmn	w0, #0x1
1007a8990:     	b.ne	0x1007a89cc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xc30>
1007a8994:     	ldr	q0, [x21, #0x60]
1007a8998:     	str	q0, [sp, #0xa0]
1007a899c:     	ldr	x8, [x21, #0x70]
1007a89a0:     	str	x8, [sp, #0xb0]
1007a89a4:     	stp	xzr, xzr, [x21, #0x68]
1007a89a8:     	str	xzr, [x21, #0x60]
1007a89ac:     	mov	w1, #0x33               ; =51
1007a89b0:     	b	0x1007a8008 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x26c>
1007a89b4:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a89b8:     	ldr	x0, [x0, #0x388]
1007a89bc:     	ldr	x8, [x0]
1007a89c0:     	add	x8, x8, #0x1
1007a89c4:     	str	x8, [x0]
1007a89c8:     	b	0x1007a8614 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x878>
1007a89cc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a89d0:     	ldr	x2, [x8, #0x918]
1007a89d4:     	mov	x0, x21
1007a89d8:     	mov	x1, x20
1007a89dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a89e0:     	cbz	x0, 0x1007a8b04 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xd68>
1007a89e4:     	mov	x25, x0
1007a89e8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a89ec:     	ldr	x2, [x8, #0x888]
1007a89f0:     	mov	x0, x21
1007a89f4:     	mov	x1, x20
1007a89f8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a89fc:     	cbz	x0, 0x1007a8a94 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xcf8>
1007a8a00:     	mov	x27, x0
1007a8a04:     	mov	w8, #0x36               ; =54
1007a8a08:     	str	w8, [x22, #0x28]
1007a8a0c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a8a10:     	ldr	x2, [x8, #0x940]
1007a8a14:     	mov	x0, x21
1007a8a18:     	mov	x1, x27
1007a8a1c:     	mov	x3, x24
1007a8a20:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007a8a24:     	mov	x26, x0
1007a8a28:     	ldr	x8, [x27]
1007a8a2c:     	subs	x8, x8, #0x1
1007a8a30:     	str	x8, [x27]
1007a8a34:     	b.ne	0x1007a8a48 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xcac>
1007a8a38:     	ldr	x8, [x27, #0x8]
1007a8a3c:     	ldr	x8, [x8, #0x30]
1007a8a40:     	mov	x0, x27
1007a8a44:     	blr	x8
1007a8a48:     	cbz	x26, 0x1007a8a94 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xcf8>
1007a8a4c:     	mov	w8, #0x36               ; =54
1007a8a50:     	str	w8, [x22, #0x28]
1007a8a54:     	mov	x0, x21
1007a8a58:     	mov	x1, x25
1007a8a5c:     	mov	x2, x26
1007a8a60:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007a8a64:     	mov	x27, x0
1007a8a68:     	ldr	x8, [x25]
1007a8a6c:     	subs	x8, x8, #0x1
1007a8a70:     	str	x8, [x25]
1007a8a74:     	b.eq	0x1007a8ad0 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xd34>
1007a8a78:     	ldr	x8, [x26]
1007a8a7c:     	subs	x8, x8, #0x1
1007a8a80:     	str	x8, [x26]
1007a8a84:     	b.eq	0x1007a8af0 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xd54>
1007a8a88:     	cbz	x27, 0x1007a8b04 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xd68>
1007a8a8c:     	mov	x0, x27
1007a8a90:     	b	0x1007a8614 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x878>
1007a8a94:     	ldr	q0, [x21, #0x60]
1007a8a98:     	str	q0, [sp, #0xa0]
1007a8a9c:     	ldr	x8, [x21, #0x70]
1007a8aa0:     	str	x8, [sp, #0xb0]
1007a8aa4:     	stp	xzr, xzr, [x21, #0x68]
1007a8aa8:     	str	xzr, [x21, #0x60]
1007a8aac:     	ldr	x8, [x25]
1007a8ab0:     	subs	x8, x8, #0x1
1007a8ab4:     	str	x8, [x25]
1007a8ab8:     	b.ne	0x1007a8b1c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xd80>
1007a8abc:     	ldr	x8, [x25, #0x8]
1007a8ac0:     	ldr	x8, [x8, #0x30]
1007a8ac4:     	mov	x0, x25
1007a8ac8:     	blr	x8
1007a8acc:     	b	0x1007a8b1c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xd80>
1007a8ad0:     	ldr	x8, [x25, #0x8]
1007a8ad4:     	ldr	x8, [x8, #0x30]
1007a8ad8:     	mov	x0, x25
1007a8adc:     	blr	x8
1007a8ae0:     	ldr	x8, [x26]
1007a8ae4:     	subs	x8, x8, #0x1
1007a8ae8:     	str	x8, [x26]
1007a8aec:     	b.ne	0x1007a8a88 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xcec>
1007a8af0:     	ldr	x8, [x26, #0x8]
1007a8af4:     	ldr	x8, [x8, #0x30]
1007a8af8:     	mov	x0, x26
1007a8afc:     	blr	x8
1007a8b00:     	cbnz	x27, 0x1007a8a8c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xcf0>
1007a8b04:     	ldr	q0, [x21, #0x60]
1007a8b08:     	str	q0, [sp, #0xa0]
1007a8b0c:     	ldr	x8, [x21, #0x70]
1007a8b10:     	str	x8, [sp, #0xb0]
1007a8b14:     	stp	xzr, xzr, [x21, #0x68]
1007a8b18:     	str	xzr, [x21, #0x60]
1007a8b1c:     	ldr	q0, [sp, #0xa0]
1007a8b20:     	str	q0, [sp, #0x80]
1007a8b24:     	ldr	x8, [sp, #0xb0]
1007a8b28:     	str	x8, [sp, #0x90]
1007a8b2c:     	stp	xzr, xzr, [sp, #0xa8]
1007a8b30:     	str	xzr, [sp, #0xa0]
1007a8b34:     	ldr	x9, [x21, #0x140]
1007a8b38:     	cbz	x9, 0x1007a8b48 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xdac>
1007a8b3c:     	ldr	x8, [x9]
1007a8b40:     	add	x8, x8, #0x1
1007a8b44:     	str	x8, [x9]
1007a8b48:     	str	x9, [sp, #0x38]
1007a8b4c:     	ldr	x25, [sp, #0x90]
1007a8b50:     	mov	x0, x22
1007a8b54:     	mov	w1, #0x36               ; =54
1007a8b58:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a8b5c:     	cbz	x25, 0x1007a8b84 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xde8>
1007a8b60:     	str	x25, [x0, #0x10]
1007a8b64:     	ldr	x8, [x25]
1007a8b68:     	cbnz	x8, 0x1007a8b84 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xde8>
1007a8b6c:     	ldr	x8, [x25, #0x8]
1007a8b70:     	ldr	x8, [x8, #0x30]
1007a8b74:     	mov	x26, x0
1007a8b78:     	mov	x0, x25
1007a8b7c:     	blr	x8
1007a8b80:     	mov	x0, x26
1007a8b84:     	str	x0, [sp, #0x90]
1007a8b88:     	add	x1, sp, #0x80
1007a8b8c:     	mov	x0, x21
1007a8b90:     	bl	0x1007a68bc <_PUBLISH_CURRENT_EXCEPTION>
1007a8b94:     	ldr	x8, [x21, #0x140]
1007a8b98:     	ldr	x1, [x8, #0x8]
1007a8b9c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a8ba0:     	ldr	x8, [x8, #0x1e8]
1007a8ba4:     	ldr	x2, [x8]
1007a8ba8:     	mov	x0, x21
1007a8bac:     	bl	0x1007a69fc <_EXCEPTION_MATCH_BOOL>
1007a8bb0:     	ldr	x25, [x21, #0x140]
1007a8bb4:     	cbz	w0, 0x1007a8c44 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xea8>
1007a8bb8:     	ldr	x8, [x25]
1007a8bbc:     	add	x8, x8, #0x1
1007a8bc0:     	str	x8, [x25]
1007a8bc4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a8bc8:     	ldr	x2, [x8, #0x8d8]
1007a8bcc:     	mov	x0, x21
1007a8bd0:     	mov	x1, x20
1007a8bd4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a8bd8:     	cbz	x0, 0x1007a8e30 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1094>
1007a8bdc:     	mov	x26, x0
1007a8be0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a8be4:     	ldr	x27, [x8, #0x948]
1007a8be8:     	mov	x0, x25
1007a8bec:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007a8bf0:     	cbz	x0, 0x1007a8cf8 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xf5c>
1007a8bf4:     	mov	w8, #0x38               ; =56
1007a8bf8:     	str	w8, [x22, #0x28]
1007a8bfc:     	stp	x27, x0, [x29, #-0x80]
1007a8c00:     	mov	x27, x0
1007a8c04:     	sub	x2, x29, #0x80
1007a8c08:     	mov	x0, x21
1007a8c0c:     	mov	x1, x26
1007a8c10:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007a8c14:     	str	x0, [sp, #0x30]
1007a8c18:     	ldr	x8, [x26]
1007a8c1c:     	subs	x8, x8, #0x1
1007a8c20:     	str	x8, [x26]
1007a8c24:     	b.eq	0x1007a8df8 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x105c>
1007a8c28:     	ldr	x9, [x27]
1007a8c2c:     	subs	x9, x9, #0x1
1007a8c30:     	str	x9, [x27]
1007a8c34:     	b.eq	0x1007a8e18 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x107c>
1007a8c38:     	ldr	x8, [sp, #0x30]
1007a8c3c:     	cbnz	x8, 0x1007a901c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1280>
1007a8c40:     	b	0x1007a8e30 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1094>
1007a8c44:     	ldr	x1, [x25, #0x8]
1007a8c48:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a8c4c:     	ldr	x8, [x8, #0x1b8]
1007a8c50:     	ldr	x2, [x8]
1007a8c54:     	mov	x0, x21
1007a8c58:     	bl	0x1007a69fc <_EXCEPTION_MATCH_BOOL>
1007a8c5c:     	ldr	x25, [x21, #0x140]
1007a8c60:     	cbz	w0, 0x1007a8d34 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xf98>
1007a8c64:     	ldr	x8, [x25]
1007a8c68:     	add	x8, x8, #0x1
1007a8c6c:     	str	x8, [x25]
1007a8c70:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a8c74:     	ldr	x2, [x8, #0x8d8]
1007a8c78:     	mov	x0, x21
1007a8c7c:     	mov	x1, x20
1007a8c80:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a8c84:     	cbz	x0, 0x1007a8f40 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x11a4>
1007a8c88:     	mov	x26, x0
1007a8c8c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a8c90:     	ldr	x8, [x8, #0x950]
1007a8c94:     	str	x8, [sp, #0x30]
1007a8c98:     	mov	x0, x25
1007a8c9c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007a8ca0:     	cbz	x0, 0x1007a8e98 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x10fc>
1007a8ca4:     	mov	x27, x0
1007a8ca8:     	mov	w8, #0x3a               ; =58
1007a8cac:     	str	w8, [x22, #0x28]
1007a8cb0:     	ldr	x8, [sp, #0x30]
1007a8cb4:     	stp	x8, x0, [x29, #-0x80]
1007a8cb8:     	sub	x2, x29, #0x80
1007a8cbc:     	mov	x0, x21
1007a8cc0:     	mov	x1, x26
1007a8cc4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007a8cc8:     	str	x0, [sp, #0x30]
1007a8ccc:     	ldr	x8, [x26]
1007a8cd0:     	subs	x8, x8, #0x1
1007a8cd4:     	str	x8, [x26]
1007a8cd8:     	b.eq	0x1007a8f08 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x116c>
1007a8cdc:     	ldr	x8, [x27]
1007a8ce0:     	subs	x8, x8, #0x1
1007a8ce4:     	str	x8, [x27]
1007a8ce8:     	b.eq	0x1007a8f28 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x118c>
1007a8cec:     	ldr	x8, [sp, #0x30]
1007a8cf0:     	cbnz	x8, 0x1007a901c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1280>
1007a8cf4:     	b	0x1007a8f40 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x11a4>
1007a8cf8:     	ldr	q0, [x21, #0x60]
1007a8cfc:     	str	q0, [sp, #0xa0]
1007a8d00:     	ldr	x8, [x21, #0x70]
1007a8d04:     	str	x8, [sp, #0xb0]
1007a8d08:     	stp	xzr, xzr, [x21, #0x68]
1007a8d0c:     	str	xzr, [x21, #0x60]
1007a8d10:     	ldr	x8, [x26]
1007a8d14:     	subs	x8, x8, #0x1
1007a8d18:     	str	x8, [x26]
1007a8d1c:     	b.ne	0x1007a8e48 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x10ac>
1007a8d20:     	ldr	x8, [x26, #0x8]
1007a8d24:     	ldr	x8, [x8, #0x30]
1007a8d28:     	mov	x0, x26
1007a8d2c:     	blr	x8
1007a8d30:     	b	0x1007a8e48 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x10ac>
1007a8d34:     	ldr	x1, [x25, #0x8]
1007a8d38:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a8d3c:     	ldr	x8, [x8, #0xe0]
1007a8d40:     	ldr	x2, [x8]
1007a8d44:     	mov	x0, x21
1007a8d48:     	bl	0x1007a69fc <_EXCEPTION_MATCH_BOOL>
1007a8d4c:     	cbz	w0, 0x1007a8ed4 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1138>
1007a8d50:     	ldr	x25, [x21, #0x140]
1007a8d54:     	ldr	x8, [x25]
1007a8d58:     	add	x8, x8, #0x1
1007a8d5c:     	str	x8, [x25]
1007a8d60:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a8d64:     	ldr	x2, [x8, #0x8d8]
1007a8d68:     	mov	x0, x21
1007a8d6c:     	mov	x1, x20
1007a8d70:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a8d74:     	cbz	x0, 0x1007a9078 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x12dc>
1007a8d78:     	mov	x26, x0
1007a8d7c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a8d80:     	ldr	x8, [x8, #0x928]
1007a8d84:     	str	x8, [sp, #0x30]
1007a8d88:     	mov	x0, x25
1007a8d8c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007a8d90:     	cbz	x0, 0x1007a8fa8 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x120c>
1007a8d94:     	mov	x27, x0
1007a8d98:     	mov	w8, #0x3c               ; =60
1007a8d9c:     	str	w8, [x22, #0x28]
1007a8da0:     	ldr	x8, [sp, #0x30]
1007a8da4:     	stp	x8, x0, [x29, #-0x80]
1007a8da8:     	sub	x2, x29, #0x80
1007a8dac:     	mov	x0, x21
1007a8db0:     	mov	x1, x26
1007a8db4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007a8db8:     	str	x0, [sp, #0x30]
1007a8dbc:     	ldr	x8, [x26]
1007a8dc0:     	subs	x8, x8, #0x1
1007a8dc4:     	str	x8, [x26]
1007a8dc8:     	b.eq	0x1007a8fe4 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1248>
1007a8dcc:     	ldr	x8, [x27]
1007a8dd0:     	subs	x8, x8, #0x1
1007a8dd4:     	str	x8, [x27]
1007a8dd8:     	b.eq	0x1007a9004 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1268>
1007a8ddc:     	ldr	x8, [sp, #0x30]
1007a8de0:     	cbnz	x8, 0x1007a901c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1280>
1007a8de4:     	b	0x1007a9078 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x12dc>
1007a8de8:     	mov	w1, #0x2d               ; =45
1007a8dec:     	ldr	x8, [sp, #0xb0]
1007a8df0:     	cbnz	x8, 0x1007a871c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x980>
1007a8df4:     	b	0x1007a8818 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xa7c>
1007a8df8:     	ldr	x8, [x26, #0x8]
1007a8dfc:     	ldr	x8, [x8, #0x30]
1007a8e00:     	mov	x0, x26
1007a8e04:     	blr	x8
1007a8e08:     	ldr	x9, [x27]
1007a8e0c:     	subs	x9, x9, #0x1
1007a8e10:     	str	x9, [x27]
1007a8e14:     	b.ne	0x1007a8c38 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xe9c>
1007a8e18:     	mov	x0, x27
1007a8e1c:     	ldr	x8, [x27, #0x8]
1007a8e20:     	ldr	x8, [x8, #0x30]
1007a8e24:     	blr	x8
1007a8e28:     	ldr	x8, [sp, #0x30]
1007a8e2c:     	cbnz	x8, 0x1007a901c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1280>
1007a8e30:     	ldr	q0, [x21, #0x60]
1007a8e34:     	str	q0, [sp, #0xa0]
1007a8e38:     	ldr	x8, [x21, #0x70]
1007a8e3c:     	str	x8, [sp, #0xb0]
1007a8e40:     	stp	xzr, xzr, [x21, #0x68]
1007a8e44:     	str	xzr, [x21, #0x60]
1007a8e48:     	ldr	q0, [sp, #0xa0]
1007a8e4c:     	stur	q0, [x29, #-0x80]
1007a8e50:     	ldr	x8, [sp, #0xb0]
1007a8e54:     	stur	x8, [x29, #-0x70]
1007a8e58:     	stp	xzr, xzr, [sp, #0xa8]
1007a8e5c:     	str	xzr, [sp, #0xa0]
1007a8e60:     	ldr	x8, [x25]
1007a8e64:     	subs	x8, x8, #0x1
1007a8e68:     	str	x8, [x25]
1007a8e6c:     	b.ne	0x1007a8e80 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x10e4>
1007a8e70:     	ldr	x8, [x25, #0x8]
1007a8e74:     	ldr	x8, [x8, #0x30]
1007a8e78:     	mov	x0, x25
1007a8e7c:     	blr	x8
1007a8e80:     	ldur	q0, [x29, #-0x80]
1007a8e84:     	str	q0, [sp, #0xa0]
1007a8e88:     	ldur	x8, [x29, #-0x70]
1007a8e8c:     	str	x8, [sp, #0xb0]
1007a8e90:     	mov	w1, #0x38               ; =56
1007a8e94:     	b	0x1007a90dc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1340>
1007a8e98:     	ldr	q0, [x21, #0x60]
1007a8e9c:     	str	q0, [sp, #0xa0]
1007a8ea0:     	ldr	x8, [x21, #0x70]
1007a8ea4:     	str	x8, [sp, #0xb0]
1007a8ea8:     	stp	xzr, xzr, [x21, #0x68]
1007a8eac:     	str	xzr, [x21, #0x60]
1007a8eb0:     	ldr	x8, [x26]
1007a8eb4:     	subs	x8, x8, #0x1
1007a8eb8:     	str	x8, [x26]
1007a8ebc:     	b.ne	0x1007a8f58 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x11bc>
1007a8ec0:     	ldr	x8, [x26, #0x8]
1007a8ec4:     	ldr	x8, [x8, #0x30]
1007a8ec8:     	mov	x0, x26
1007a8ecc:     	blr	x8
1007a8ed0:     	b	0x1007a8f58 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x11bc>
1007a8ed4:     	add	x1, sp, #0xa0
1007a8ed8:     	mov	x0, x21
1007a8edc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007a8ee0:     	tbz	w0, #0x0, 0x1007a91f4 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1458>
1007a8ee4:     	mov	w1, #0x0                ; =0
1007a8ee8:     	ldr	x8, [sp, #0xb0]
1007a8eec:     	cbz	x8, 0x1007a90dc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1340>
1007a8ef0:     	ldr	x9, [x8, #0x18]
1007a8ef4:     	cmp	x9, x22
1007a8ef8:     	b.ne	0x1007a90dc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1340>
1007a8efc:     	ldr	w8, [x8, #0x24]
1007a8f00:     	str	w8, [x22, #0x28]
1007a8f04:     	b	0x1007a90dc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1340>
1007a8f08:     	ldr	x8, [x26, #0x8]
1007a8f0c:     	ldr	x8, [x8, #0x30]
1007a8f10:     	mov	x0, x26
1007a8f14:     	blr	x8
1007a8f18:     	ldr	x8, [x27]
1007a8f1c:     	subs	x8, x8, #0x1
1007a8f20:     	str	x8, [x27]
1007a8f24:     	b.ne	0x1007a8cec <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xf50>
1007a8f28:     	ldr	x8, [x27, #0x8]
1007a8f2c:     	ldr	x8, [x8, #0x30]
1007a8f30:     	mov	x0, x27
1007a8f34:     	blr	x8
1007a8f38:     	ldr	x8, [sp, #0x30]
1007a8f3c:     	cbnz	x8, 0x1007a901c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1280>
1007a8f40:     	ldr	q0, [x21, #0x60]
1007a8f44:     	str	q0, [sp, #0xa0]
1007a8f48:     	ldr	x8, [x21, #0x70]
1007a8f4c:     	str	x8, [sp, #0xb0]
1007a8f50:     	stp	xzr, xzr, [x21, #0x68]
1007a8f54:     	str	xzr, [x21, #0x60]
1007a8f58:     	ldr	q0, [sp, #0xa0]
1007a8f5c:     	stur	q0, [x29, #-0x80]
1007a8f60:     	ldr	x8, [sp, #0xb0]
1007a8f64:     	stur	x8, [x29, #-0x70]
1007a8f68:     	stp	xzr, xzr, [sp, #0xa8]
1007a8f6c:     	str	xzr, [sp, #0xa0]
1007a8f70:     	ldr	x8, [x25]
1007a8f74:     	subs	x8, x8, #0x1
1007a8f78:     	str	x8, [x25]
1007a8f7c:     	b.ne	0x1007a8f90 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x11f4>
1007a8f80:     	ldr	x8, [x25, #0x8]
1007a8f84:     	ldr	x8, [x8, #0x30]
1007a8f88:     	mov	x0, x25
1007a8f8c:     	blr	x8
1007a8f90:     	ldur	q0, [x29, #-0x80]
1007a8f94:     	str	q0, [sp, #0xa0]
1007a8f98:     	ldur	x8, [x29, #-0x70]
1007a8f9c:     	str	x8, [sp, #0xb0]
1007a8fa0:     	mov	w1, #0x3a               ; =58
1007a8fa4:     	b	0x1007a90dc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1340>
1007a8fa8:     	ldr	q0, [x21, #0x60]
1007a8fac:     	str	q0, [sp, #0xa0]
1007a8fb0:     	ldr	x8, [x21, #0x70]
1007a8fb4:     	str	x8, [sp, #0xb0]
1007a8fb8:     	stp	xzr, xzr, [x21, #0x68]
1007a8fbc:     	str	xzr, [x21, #0x60]
1007a8fc0:     	ldr	x8, [x26]
1007a8fc4:     	subs	x8, x8, #0x1
1007a8fc8:     	str	x8, [x26]
1007a8fcc:     	b.ne	0x1007a9090 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x12f4>
1007a8fd0:     	ldr	x8, [x26, #0x8]
1007a8fd4:     	ldr	x8, [x8, #0x30]
1007a8fd8:     	mov	x0, x26
1007a8fdc:     	blr	x8
1007a8fe0:     	b	0x1007a9090 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x12f4>
1007a8fe4:     	ldr	x8, [x26, #0x8]
1007a8fe8:     	ldr	x8, [x8, #0x30]
1007a8fec:     	mov	x0, x26
1007a8ff0:     	blr	x8
1007a8ff4:     	ldr	x8, [x27]
1007a8ff8:     	subs	x8, x8, #0x1
1007a8ffc:     	str	x8, [x27]
1007a9000:     	b.ne	0x1007a8ddc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1040>
1007a9004:     	ldr	x8, [x27, #0x8]
1007a9008:     	ldr	x8, [x8, #0x30]
1007a900c:     	mov	x0, x27
1007a9010:     	blr	x8
1007a9014:     	ldr	x8, [sp, #0x30]
1007a9018:     	cbz	x8, 0x1007a9078 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x12dc>
1007a901c:     	ldr	x8, [x25]
1007a9020:     	subs	x8, x8, #0x1
1007a9024:     	str	x8, [x25]
1007a9028:     	b.ne	0x1007a903c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x12a0>
1007a902c:     	ldr	x8, [x25, #0x8]
1007a9030:     	ldr	x8, [x8, #0x30]
1007a9034:     	mov	x0, x25
1007a9038:     	blr	x8
1007a903c:     	ldr	x0, [x21, #0x140]
1007a9040:     	ldr	x8, [sp, #0x38]
1007a9044:     	str	x8, [x21, #0x140]
1007a9048:     	cbz	x0, 0x1007a905c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x12c0>
1007a904c:     	ldr	x8, [x0]
1007a9050:     	subs	x8, x8, #0x1
1007a9054:     	str	x8, [x0]
1007a9058:     	b.eq	0x1007a9064 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x12c8>
1007a905c:     	ldr	x0, [sp, #0x30]
1007a9060:     	b	0x1007a8614 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x878>
1007a9064:     	ldr	x8, [x0, #0x8]
1007a9068:     	ldr	x8, [x8, #0x30]
1007a906c:     	blr	x8
1007a9070:     	ldr	x0, [sp, #0x30]
1007a9074:     	b	0x1007a8614 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x878>
1007a9078:     	ldr	q0, [x21, #0x60]
1007a907c:     	str	q0, [sp, #0xa0]
1007a9080:     	ldr	x8, [x21, #0x70]
1007a9084:     	str	x8, [sp, #0xb0]
1007a9088:     	stp	xzr, xzr, [x21, #0x68]
1007a908c:     	str	xzr, [x21, #0x60]
1007a9090:     	ldr	q0, [sp, #0xa0]
1007a9094:     	stur	q0, [x29, #-0x80]
1007a9098:     	ldr	x8, [sp, #0xb0]
1007a909c:     	stur	x8, [x29, #-0x70]
1007a90a0:     	stp	xzr, xzr, [sp, #0xa8]
1007a90a4:     	str	xzr, [sp, #0xa0]
1007a90a8:     	ldr	x8, [x25]
1007a90ac:     	subs	x8, x8, #0x1
1007a90b0:     	str	x8, [x25]
1007a90b4:     	b.ne	0x1007a90c8 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x132c>
1007a90b8:     	ldr	x8, [x25, #0x8]
1007a90bc:     	ldr	x8, [x8, #0x30]
1007a90c0:     	mov	x0, x25
1007a90c4:     	blr	x8
1007a90c8:     	ldur	q0, [x29, #-0x80]
1007a90cc:     	str	q0, [sp, #0xa0]
1007a90d0:     	ldur	x8, [x29, #-0x70]
1007a90d4:     	str	x8, [sp, #0xb0]
1007a90d8:     	mov	w1, #0x3c               ; =60
1007a90dc:     	ldr	x9, [sp, #0x38]
1007a90e0:     	ldr	q0, [sp, #0xa0]
1007a90e4:     	str	q0, [sp, #0x60]
1007a90e8:     	ldr	x8, [sp, #0xb0]
1007a90ec:     	str	x8, [sp, #0x70]
1007a90f0:     	stp	xzr, xzr, [sp, #0xa8]
1007a90f4:     	str	xzr, [sp, #0xa0]
1007a90f8:     	ldr	x0, [x21, #0x140]
1007a90fc:     	str	x9, [x21, #0x140]
1007a9100:     	cbz	x0, 0x1007a8868 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xacc>
1007a9104:     	ldr	x8, [x0]
1007a9108:     	subs	x8, x8, #0x1
1007a910c:     	str	x8, [x0]
1007a9110:     	b.ne	0x1007a8868 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xacc>
1007a9114:     	ldr	x8, [x0, #0x8]
1007a9118:     	ldr	x8, [x8, #0x30]
1007a911c:     	mov	x25, x1
1007a9120:     	blr	x8
1007a9124:     	mov	x1, x25
1007a9128:     	b	0x1007a8868 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0xacc>
1007a912c:     	add	x1, sp, #0xa0
1007a9130:     	add	x2, sp, #0x80
1007a9134:     	mov	x0, x21
1007a9138:     	bl	0x10249d484 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get.cold.2>
1007a913c:     	b	0x1007a9150 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x13b4>
1007a9140:     	add	x1, sp, #0xa0
1007a9144:     	add	x2, sp, #0x80
1007a9148:     	mov	x0, x21
1007a914c:     	bl	0x10249d414 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get.cold.1>
1007a9150:     	ldr	x23, [sp, #0x80]
1007a9154:     	ldr	q0, [sp, #0xa0]
1007a9158:     	str	q0, [sp, #0x80]
1007a915c:     	ldr	x8, [sp, #0xb0]
1007a9160:     	str	x8, [sp, #0x90]
1007a9164:     	stp	xzr, xzr, [sp, #0xa8]
1007a9168:     	str	xzr, [sp, #0xa0]
1007a916c:     	ldr	x8, [x25]
1007a9170:     	subs	x8, x8, #0x1
1007a9174:     	str	x8, [x25]
1007a9178:     	b.ne	0x1007a918c <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x13f0>
1007a917c:     	ldr	x8, [x25, #0x8]
1007a9180:     	ldr	x8, [x8, #0x30]
1007a9184:     	mov	x0, x25
1007a9188:     	blr	x8
1007a918c:     	ldr	q0, [sp, #0x80]
1007a9190:     	stur	q0, [x29, #-0x80]
1007a9194:     	ldr	x8, [sp, #0x90]
1007a9198:     	stur	x8, [x29, #-0x70]
1007a919c:     	stp	xzr, xzr, [sp, #0xa8]
1007a91a0:     	str	xzr, [sp, #0xa0]
1007a91a4:     	cbz	x24, 0x1007a91c8 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x142c>
1007a91a8:     	ldr	x8, [x24]
1007a91ac:     	subs	x8, x8, #0x1
1007a91b0:     	str	x8, [x24]
1007a91b4:     	b.ne	0x1007a91c8 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x142c>
1007a91b8:     	ldr	x8, [x24, #0x8]
1007a91bc:     	ldr	x8, [x8, #0x30]
1007a91c0:     	mov	x0, x24
1007a91c4:     	blr	x8
1007a91c8:     	cbz	x23, 0x1007a83e0 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x644>
1007a91cc:     	ldr	x8, [x23]
1007a91d0:     	subs	x8, x8, #0x1
1007a91d4:     	str	x8, [x23]
1007a91d8:     	b.ne	0x1007a83e0 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x644>
1007a91dc:     	ldr	x8, [x23, #0x8]
1007a91e0:     	ldr	x8, [x8, #0x30]
1007a91e4:     	mov	x0, x23
1007a91e8:     	blr	x8
1007a91ec:     	b	0x1007a83e0 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x644>
1007a91f0:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1007a91f4:     	mov	w1, #0x35               ; =53
1007a91f8:     	ldr	x8, [sp, #0xb0]
1007a91fc:     	cbnz	x8, 0x1007a8ef0 <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1154>
1007a9200:     	b	0x1007a90dc <_impl_backend$services$cli_provider_route_service$$$function__6_handle_get+0x1340>

00000001007a94dc <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post>:
1007a94dc:     	sub	sp, sp, #0x180
1007a94e0:     	stp	x28, x27, [sp, #0x120]
1007a94e4:     	stp	x26, x25, [sp, #0x130]
1007a94e8:     	stp	x24, x23, [sp, #0x140]
1007a94ec:     	stp	x22, x21, [sp, #0x150]
1007a94f0:     	stp	x20, x19, [sp, #0x160]
1007a94f4:     	stp	x29, x30, [sp, #0x170]
1007a94f8:     	add	x29, sp, #0x170
1007a94fc:     	mov	x22, x0
1007a9500:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a9504:     	ldr	x8, [x8, #0x10]
1007a9508:     	ldr	x8, [x8]
1007a950c:     	stur	x8, [x29, #-0x60]
1007a9510:     	ldp	x28, x0, [x2]
1007a9514:     	ldp	x21, x19, [x2, #0x10]
1007a9518:     	stp	xzr, xzr, [x29, #-0xa0]
1007a951c:     	stur	xzr, [x29, #-0x90]
1007a9520:     	ldr	x8, [x0]
1007a9524:     	subs	x8, x8, #0x1
1007a9528:     	str	x8, [x0]
1007a952c:     	b.eq	0x1007a9540 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x64>
1007a9530:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a9534:     	ldr	x23, [x8, #0x880]
1007a9538:     	cbnz	x23, 0x1007a9558 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x7c>
1007a953c:     	b	0x1007a9594 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xb8>
1007a9540:     	ldr	x8, [x0, #0x8]
1007a9544:     	ldr	x8, [x8, #0x30]
1007a9548:     	blr	x8
1007a954c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a9550:     	ldr	x23, [x8, #0x880]
1007a9554:     	cbz	x23, 0x1007a9594 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xb8>
1007a9558:     	ldr	x8, [x23]
1007a955c:     	cmp	x8, #0x2
1007a9560:     	b.lt	0x1007a9570 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x94>
1007a9564:     	sub	x8, x8, #0x1
1007a9568:     	str	x8, [x23]
1007a956c:     	b	0x1007a9594 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xb8>
1007a9570:     	ldr	x9, [x23, #0x10]
1007a9574:     	cbz	x9, 0x1007a95bc <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xe0>
1007a9578:     	subs	x8, x8, #0x1
1007a957c:     	str	x8, [x23]
1007a9580:     	b.ne	0x1007a9594 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xb8>
1007a9584:     	ldr	x8, [x23, #0x8]
1007a9588:     	ldr	x8, [x8, #0x30]
1007a958c:     	mov	x0, x23
1007a9590:     	blr	x8
1007a9594:     	adrp	x20, 0x102602000 <__MergedGlobals.79>
1007a9598:     	add	x20, x20, #0x848
1007a959c:     	ldr	x1, [x20]
1007a95a0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007a95a4:     	ldr	x2, [x8, #0xa80]
1007a95a8:     	mov	x0, x22
1007a95ac:     	mov	w3, #0x50               ; =80
1007a95b0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007a95b4:     	mov	x23, x0
1007a95b8:     	str	x0, [x20, #0x38]
1007a95bc:     	str	x21, [sp, #0x58]
1007a95c0:     	ldr	x9, [x22, #0x38]
1007a95c4:     	add	x10, x23, #0x58
1007a95c8:     	ldr	x8, [x9, #0x8]
1007a95cc:     	str	x8, [x23, #0x88]
1007a95d0:     	str	x10, [x9, #0x8]
1007a95d4:     	cbz	x8, 0x1007a9620 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x144>
1007a95d8:     	ldrb	w9, [x8, #0x45]
1007a95dc:     	cmp	w9, #0x1
1007a95e0:     	b.eq	0x1007a9600 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x124>
1007a95e4:     	ldr	x9, [x8, #0x38]
1007a95e8:     	ldr	x10, [x8, #0x20]
1007a95ec:     	ldrsw	x11, [x10, #0xa8]
1007a95f0:     	add	x10, x10, x11, lsl #1
1007a95f4:     	add	x10, x10, #0xb8
1007a95f8:     	cmp	x9, x10
1007a95fc:     	b.lo	0x1007a9620 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x144>
1007a9600:     	ldr	x9, [x23, #0x80]
1007a9604:     	cbz	x9, 0x1007a9620 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x144>
1007a9608:     	ldr	x8, [x8, #0x28]
1007a960c:     	str	x8, [x9, #0x10]
1007a9610:     	cbz	x8, 0x1007a9620 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x144>
1007a9614:     	ldr	x9, [x8]
1007a9618:     	add	x9, x9, #0x1
1007a961c:     	str	x9, [x8]
1007a9620:     	str	wzr, [x23, #0x40]
1007a9624:     	ldr	x8, [x23]
1007a9628:     	add	x8, x8, #0x1
1007a962c:     	str	x8, [x23]
1007a9630:     	adrp	x25, 0x102602000 <__MergedGlobals.79>
1007a9634:     	ldr	x2, [x25, #0x8e8]
1007a9638:     	mov	x0, x22
1007a963c:     	mov	x1, x28
1007a9640:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a9644:     	stp	x19, x28, [sp, #0x60]
1007a9648:     	cbz	x0, 0x1007a9724 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x248>
1007a964c:     	mov	x24, x0
1007a9650:     	adrp	x21, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007a9654:     	add	x21, x21, #0xf78
1007a9658:     	ldr	x2, [x21, #0x48]
1007a965c:     	mov	x0, x22
1007a9660:     	mov	x1, x24
1007a9664:     	bl	0x10241882c <_BUILTIN_FORMAT>
1007a9668:     	mov	x20, x0
1007a966c:     	ldr	x8, [x24]
1007a9670:     	subs	x8, x8, #0x1
1007a9674:     	str	x8, [x24]
1007a9678:     	b.eq	0x1007a9684 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1a8>
1007a967c:     	cbnz	x20, 0x1007a9698 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1bc>
1007a9680:     	b	0x1007a9724 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x248>
1007a9684:     	ldr	x8, [x24, #0x8]
1007a9688:     	ldr	x8, [x8, #0x30]
1007a968c:     	mov	x0, x24
1007a9690:     	blr	x8
1007a9694:     	cbz	x20, 0x1007a9724 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x248>
1007a9698:     	mov	x0, x22
1007a969c:     	mov	w1, #0x2                ; =2
1007a96a0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007a96a4:     	mov	x24, x0
1007a96a8:     	str	x20, [x0, #0x18]
1007a96ac:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a96b0:     	ldr	x8, [x8, #0x958]
1007a96b4:     	ldr	x9, [x8]
1007a96b8:     	add	x9, x9, #0x1
1007a96bc:     	str	x9, [x8]
1007a96c0:     	str	x8, [x0, #0x20]
1007a96c4:     	ldr	x0, [x21, #0x48]
1007a96c8:     	mov	x1, x24
1007a96cc:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
1007a96d0:     	mov	x20, x0
1007a96d4:     	ldr	x8, [x24]
1007a96d8:     	subs	x8, x8, #0x1
1007a96dc:     	str	x8, [x24]
1007a96e0:     	b.ne	0x1007a96f4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x218>
1007a96e4:     	ldr	x8, [x24, #0x8]
1007a96e8:     	ldr	x8, [x8, #0x30]
1007a96ec:     	mov	x0, x24
1007a96f0:     	blr	x8
1007a96f4:     	ldr	x0, [sp, #0x58]
1007a96f8:     	mov	x1, x20
1007a96fc:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
1007a9700:     	mov	x24, x0
1007a9704:     	ldr	x8, [x20]
1007a9708:     	subs	x8, x8, #0x1
1007a970c:     	str	x8, [x20]
1007a9710:     	b.eq	0x1007a9aec <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x610>
1007a9714:     	cmp	w24, #0x1
1007a9718:     	b.eq	0x1007a9b04 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x628>
1007a971c:     	cmn	w24, #0x1
1007a9720:     	b.ne	0x1007a9b7c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x6a0>
1007a9724:     	mov	x25, #0x0               ; =0
1007a9728:     	mov	x26, #0x0               ; =0
1007a972c:     	mov	x27, #0x0               ; =0
1007a9730:     	mov	x28, #0x0               ; =0
1007a9734:     	mov	x9, #0x0                ; =0
1007a9738:     	ldr	q0, [x22, #0x60]
1007a973c:     	stur	q0, [x29, #-0xa0]
1007a9740:     	ldr	x8, [x22, #0x70]
1007a9744:     	stur	x8, [x29, #-0x90]
1007a9748:     	stp	xzr, xzr, [x22, #0x68]
1007a974c:     	str	xzr, [x22, #0x60]
1007a9750:     	mov	w21, #0x1               ; =1
1007a9754:     	mov	w20, #0x40              ; =64
1007a9758:     	ldur	x24, [x29, #-0x90]
1007a975c:     	cbz	x24, 0x1007a9798 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2bc>
1007a9760:     	ldr	x8, [x24, #0x18]
1007a9764:     	cmp	x8, x23
1007a9768:     	b.eq	0x1007a97e0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x304>
1007a976c:     	mov	x19, x9
1007a9770:     	mov	x0, x23
1007a9774:     	mov	x1, x20
1007a9778:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a977c:     	str	x24, [x0, #0x10]
1007a9780:     	ldr	x8, [x24]
1007a9784:     	add	x8, x8, #0x1
1007a9788:     	str	x8, [x24]
1007a978c:     	ldur	x8, [x29, #-0x90]
1007a9790:     	cbnz	x8, 0x1007a97b0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2d4>
1007a9794:     	b	0x1007a97d8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2fc>
1007a9798:     	mov	x19, x9
1007a979c:     	mov	x0, x23
1007a97a0:     	mov	x1, x20
1007a97a4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007a97a8:     	ldur	x8, [x29, #-0x90]
1007a97ac:     	cbz	x8, 0x1007a97d8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2fc>
1007a97b0:     	ldr	x9, [x8]
1007a97b4:     	subs	x9, x9, #0x1
1007a97b8:     	str	x9, [x8]
1007a97bc:     	b.ne	0x1007a97d8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2fc>
1007a97c0:     	ldr	x9, [x8, #0x8]
1007a97c4:     	ldr	x9, [x9, #0x30]
1007a97c8:     	mov	x20, x0
1007a97cc:     	mov	x0, x8
1007a97d0:     	blr	x9
1007a97d4:     	mov	x0, x20
1007a97d8:     	stur	x0, [x29, #-0x90]
1007a97dc:     	mov	x9, x19
1007a97e0:     	stp	x26, x25, [sp, #0x40]
1007a97e4:     	stp	x27, xzr, [sp, #0x30]
1007a97e8:     	stp	x9, x28, [sp, #0x20]
1007a97ec:     	mov	x19, x9
1007a97f0:     	ldp	x24, x8, [sp, #0x58]
1007a97f4:     	stp	x24, x8, [sp, #0x10]
1007a97f8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007a97fc:     	add	x1, x1, #0xcc9
1007a9800:     	ldr	x8, [sp, #0x68]
1007a9804:     	stp	x8, xzr, [sp]
1007a9808:     	mov	x0, x23
1007a980c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007a9810:     	adrp	x20, 0x102602000 <__MergedGlobals.79>
1007a9814:     	ldr	x0, [x20, #0x880]
1007a9818:     	cmp	x23, x0
1007a981c:     	b.ne	0x1007a9840 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x364>
1007a9820:     	ldr	x8, [x0]
1007a9824:     	subs	x8, x8, #0x1
1007a9828:     	str	x8, [x0]
1007a982c:     	b.ne	0x1007a983c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x360>
1007a9830:     	ldr	x8, [x0, #0x8]
1007a9834:     	ldr	x8, [x8, #0x30]
1007a9838:     	blr	x8
1007a983c:     	str	xzr, [x20, #0x880]
1007a9840:     	ldr	x8, [x22, #0x38]
1007a9844:     	ldr	x9, [x8, #0x8]
1007a9848:     	ldp	x20, x9, [x9, #0x28]
1007a984c:     	str	x9, [x8, #0x8]
1007a9850:     	mov	w8, #-0x1               ; =-1
1007a9854:     	str	w8, [x20, #0x40]
1007a9858:     	ldr	x0, [x20, #0x10]
1007a985c:     	cbz	x0, 0x1007a9874 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x398>
1007a9860:     	str	xzr, [x20, #0x10]
1007a9864:     	ldr	x8, [x0]
1007a9868:     	subs	x8, x8, #0x1
1007a986c:     	str	x8, [x0]
1007a9870:     	b.eq	0x1007a98ec <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x410>
1007a9874:     	ldr	x8, [x20]
1007a9878:     	subs	x8, x8, #0x1
1007a987c:     	str	x8, [x20]
1007a9880:     	b.ne	0x1007a9894 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x3b8>
1007a9884:     	ldr	x8, [x20, #0x8]
1007a9888:     	ldr	x8, [x8, #0x30]
1007a988c:     	mov	x0, x20
1007a9890:     	blr	x8
1007a9894:     	str	xzr, [x20, #0x88]
1007a9898:     	ldur	q0, [x29, #-0xa0]
1007a989c:     	str	q0, [sp, #0x70]
1007a98a0:     	ldur	x8, [x29, #-0x90]
1007a98a4:     	str	x8, [sp, #0x80]
1007a98a8:     	stp	xzr, xzr, [x29, #-0xa0]
1007a98ac:     	stur	xzr, [x29, #-0x90]
1007a98b0:     	cbz	x19, 0x1007a98c4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x3e8>
1007a98b4:     	ldr	x8, [x19]
1007a98b8:     	subs	x8, x8, #0x1
1007a98bc:     	str	x8, [x19]
1007a98c0:     	b.eq	0x1007a990c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x430>
1007a98c4:     	tbnz	w21, #0x0, 0x1007a9920 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x444>
1007a98c8:     	ldr	x8, [x28]
1007a98cc:     	subs	x8, x8, #0x1
1007a98d0:     	str	x8, [x28]
1007a98d4:     	b.ne	0x1007a9920 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x444>
1007a98d8:     	ldr	x8, [x28, #0x8]
1007a98dc:     	ldr	x8, [x8, #0x30]
1007a98e0:     	mov	x0, x28
1007a98e4:     	blr	x8
1007a98e8:     	b	0x1007a9920 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x444>
1007a98ec:     	ldr	x8, [x0, #0x8]
1007a98f0:     	ldr	x8, [x8, #0x30]
1007a98f4:     	blr	x8
1007a98f8:     	ldr	x8, [x20]
1007a98fc:     	subs	x8, x8, #0x1
1007a9900:     	str	x8, [x20]
1007a9904:     	b.ne	0x1007a9894 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x3b8>
1007a9908:     	b	0x1007a9884 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x3a8>
1007a990c:     	ldr	x8, [x19, #0x8]
1007a9910:     	ldr	x8, [x8, #0x30]
1007a9914:     	mov	x0, x19
1007a9918:     	blr	x8
1007a991c:     	tbz	w21, #0x0, 0x1007a98c8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x3ec>
1007a9920:     	cbz	x27, 0x1007a9944 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x468>
1007a9924:     	ldr	x8, [x27]
1007a9928:     	subs	x8, x8, #0x1
1007a992c:     	str	x8, [x27]
1007a9930:     	b.ne	0x1007a9944 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x468>
1007a9934:     	ldr	x8, [x27, #0x8]
1007a9938:     	ldr	x8, [x8, #0x30]
1007a993c:     	mov	x0, x27
1007a9940:     	blr	x8
1007a9944:     	ldr	x20, [sp, #0x68]
1007a9948:     	cbz	x26, 0x1007a996c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x490>
1007a994c:     	ldr	x8, [x26]
1007a9950:     	subs	x8, x8, #0x1
1007a9954:     	str	x8, [x26]
1007a9958:     	b.ne	0x1007a996c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x490>
1007a995c:     	ldr	x8, [x26, #0x8]
1007a9960:     	ldr	x8, [x8, #0x30]
1007a9964:     	mov	x0, x26
1007a9968:     	blr	x8
1007a996c:     	ldr	x19, [sp, #0x60]
1007a9970:     	cbz	x25, 0x1007a9994 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x4b8>
1007a9974:     	ldr	x8, [x25]
1007a9978:     	subs	x8, x8, #0x1
1007a997c:     	str	x8, [x25]
1007a9980:     	b.ne	0x1007a9994 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x4b8>
1007a9984:     	ldr	x8, [x25, #0x8]
1007a9988:     	ldr	x8, [x8, #0x30]
1007a998c:     	mov	x0, x25
1007a9990:     	blr	x8
1007a9994:     	ldr	q0, [sp, #0x70]
1007a9998:     	stur	q0, [x29, #-0xa0]
1007a999c:     	ldr	x8, [sp, #0x80]
1007a99a0:     	stur	x8, [x29, #-0x90]
1007a99a4:     	ldr	x8, [x20]
1007a99a8:     	subs	x8, x8, #0x1
1007a99ac:     	str	x8, [x20]
1007a99b0:     	b.eq	0x1007a9a98 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x5bc>
1007a99b4:     	ldr	x8, [x24]
1007a99b8:     	subs	x8, x8, #0x1
1007a99bc:     	str	x8, [x24]
1007a99c0:     	b.eq	0x1007a9ab8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x5dc>
1007a99c4:     	ldr	x8, [x19]
1007a99c8:     	subs	x8, x8, #0x1
1007a99cc:     	str	x8, [x19]
1007a99d0:     	b.eq	0x1007a9ad8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x5fc>
1007a99d4:     	ldur	x8, [x29, #-0x90]
1007a99d8:     	ldp	x0, x20, [x22, #0x60]
1007a99dc:     	ldr	x19, [x22, #0x70]
1007a99e0:     	ldur	q0, [x29, #-0xa0]
1007a99e4:     	str	q0, [x22, #0x60]
1007a99e8:     	str	x8, [x22, #0x70]
1007a99ec:     	cbz	x0, 0x1007a9a0c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x530>
1007a99f0:     	ldr	x8, [x0]
1007a99f4:     	subs	x8, x8, #0x1
1007a99f8:     	str	x8, [x0]
1007a99fc:     	b.ne	0x1007a9a0c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x530>
1007a9a00:     	ldr	x8, [x0, #0x8]
1007a9a04:     	ldr	x8, [x8, #0x30]
1007a9a08:     	blr	x8
1007a9a0c:     	cbz	x20, 0x1007a9a30 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x554>
1007a9a10:     	ldr	x8, [x20]
1007a9a14:     	subs	x8, x8, #0x1
1007a9a18:     	str	x8, [x20]
1007a9a1c:     	b.ne	0x1007a9a30 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x554>
1007a9a20:     	ldr	x8, [x20, #0x8]
1007a9a24:     	ldr	x8, [x8, #0x30]
1007a9a28:     	mov	x0, x20
1007a9a2c:     	blr	x8
1007a9a30:     	mov	x0, #0x0                ; =0
1007a9a34:     	cbz	x19, 0x1007a9a60 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x584>
1007a9a38:     	ldr	x8, [x19]
1007a9a3c:     	subs	x8, x8, #0x1
1007a9a40:     	str	x8, [x19]
1007a9a44:     	b.ne	0x1007a9a60 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x584>
1007a9a48:     	ldr	x8, [x19, #0x8]
1007a9a4c:     	ldr	x8, [x8, #0x30]
1007a9a50:     	mov	x20, x0
1007a9a54:     	mov	x0, x19
1007a9a58:     	blr	x8
1007a9a5c:     	mov	x0, x20
1007a9a60:     	ldur	x8, [x29, #-0x60]
1007a9a64:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a9a68:     	ldr	x9, [x9, #0x10]
1007a9a6c:     	ldr	x9, [x9]
1007a9a70:     	cmp	x9, x8
1007a9a74:     	b.ne	0x1007ab37c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1ea0>
1007a9a78:     	ldp	x29, x30, [sp, #0x170]
1007a9a7c:     	ldp	x20, x19, [sp, #0x160]
1007a9a80:     	ldp	x22, x21, [sp, #0x150]
1007a9a84:     	ldp	x24, x23, [sp, #0x140]
1007a9a88:     	ldp	x26, x25, [sp, #0x130]
1007a9a8c:     	ldp	x28, x27, [sp, #0x120]
1007a9a90:     	add	sp, sp, #0x180
1007a9a94:     	ret
1007a9a98:     	ldr	x8, [x20, #0x8]
1007a9a9c:     	ldr	x8, [x8, #0x30]
1007a9aa0:     	mov	x0, x20
1007a9aa4:     	blr	x8
1007a9aa8:     	ldr	x8, [x24]
1007a9aac:     	subs	x8, x8, #0x1
1007a9ab0:     	str	x8, [x24]
1007a9ab4:     	b.ne	0x1007a99c4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x4e8>
1007a9ab8:     	ldr	x8, [x24, #0x8]
1007a9abc:     	ldr	x8, [x8, #0x30]
1007a9ac0:     	mov	x0, x24
1007a9ac4:     	blr	x8
1007a9ac8:     	ldr	x8, [x19]
1007a9acc:     	subs	x8, x8, #0x1
1007a9ad0:     	str	x8, [x19]
1007a9ad4:     	b.ne	0x1007a99d4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x4f8>
1007a9ad8:     	ldr	x8, [x19, #0x8]
1007a9adc:     	ldr	x8, [x8, #0x30]
1007a9ae0:     	mov	x0, x19
1007a9ae4:     	blr	x8
1007a9ae8:     	b	0x1007a99d4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x4f8>
1007a9aec:     	ldr	x8, [x20, #0x8]
1007a9af0:     	ldr	x8, [x8, #0x30]
1007a9af4:     	mov	x0, x20
1007a9af8:     	blr	x8
1007a9afc:     	cmp	w24, #0x1
1007a9b00:     	b.ne	0x1007a971c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x240>
1007a9b04:     	mov	w8, #0x41               ; =65
1007a9b08:     	str	w8, [x23, #0x28]
1007a9b0c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a9b10:     	ldr	x2, [x8, #0x960]
1007a9b14:     	mov	x0, x22
1007a9b18:     	mov	x1, x28
1007a9b1c:     	mov	x3, x19
1007a9b20:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007a9b24:     	cbnz	x0, 0x1007a9d90 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x8b4>
1007a9b28:     	ldr	q0, [x22, #0x60]
1007a9b2c:     	stur	q0, [x29, #-0xa0]
1007a9b30:     	ldr	x8, [x22, #0x70]
1007a9b34:     	stur	x8, [x29, #-0x90]
1007a9b38:     	stp	xzr, xzr, [x22, #0x68]
1007a9b3c:     	str	xzr, [x22, #0x60]
1007a9b40:     	stur	x8, [x29, #-0x70]
1007a9b44:     	ldur	q0, [x29, #-0xa0]
1007a9b48:     	stur	q0, [x29, #-0x80]
1007a9b4c:     	mov	x25, #0x0               ; =0
1007a9b50:     	mov	x26, #0x0               ; =0
1007a9b54:     	mov	x27, #0x0               ; =0
1007a9b58:     	mov	x28, #0x0               ; =0
1007a9b5c:     	mov	x9, #0x0                ; =0
1007a9b60:     	ldur	q0, [x29, #-0x80]
1007a9b64:     	stur	q0, [x29, #-0xa0]
1007a9b68:     	ldur	x8, [x29, #-0x70]
1007a9b6c:     	stur	x8, [x29, #-0x90]
1007a9b70:     	mov	w21, #0x1               ; =1
1007a9b74:     	mov	w20, #0x41              ; =65
1007a9b78:     	b	0x1007a9758 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x27c>
1007a9b7c:     	ldr	x2, [x25, #0x8e8]
1007a9b80:     	mov	x0, x22
1007a9b84:     	mov	x1, x28
1007a9b88:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007a9b8c:     	cbz	x0, 0x1007a9c68 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x78c>
1007a9b90:     	mov	x24, x0
1007a9b94:     	ldr	x2, [x21, #0x48]
1007a9b98:     	mov	x0, x22
1007a9b9c:     	mov	x1, x24
1007a9ba0:     	bl	0x10241882c <_BUILTIN_FORMAT>
1007a9ba4:     	mov	x20, x0
1007a9ba8:     	ldr	x8, [x24]
1007a9bac:     	subs	x8, x8, #0x1
1007a9bb0:     	str	x8, [x24]
1007a9bb4:     	b.ne	0x1007a9bc8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x6ec>
1007a9bb8:     	ldr	x8, [x24, #0x8]
1007a9bbc:     	ldr	x8, [x8, #0x30]
1007a9bc0:     	mov	x0, x24
1007a9bc4:     	blr	x8
1007a9bc8:     	cbz	x20, 0x1007a9c68 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x78c>
1007a9bcc:     	mov	x0, x22
1007a9bd0:     	mov	w1, #0x2                ; =2
1007a9bd4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007a9bd8:     	mov	x24, x0
1007a9bdc:     	str	x20, [x0, #0x18]
1007a9be0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a9be4:     	ldr	x8, [x8, #0x978]
1007a9be8:     	ldr	x9, [x8]
1007a9bec:     	add	x9, x9, #0x1
1007a9bf0:     	str	x9, [x8]
1007a9bf4:     	str	x8, [x0, #0x20]
1007a9bf8:     	ldr	x0, [x21, #0x48]
1007a9bfc:     	mov	x1, x24
1007a9c00:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
1007a9c04:     	mov	x20, x0
1007a9c08:     	ldr	x8, [x24]
1007a9c0c:     	subs	x8, x8, #0x1
1007a9c10:     	str	x8, [x24]
1007a9c14:     	b.ne	0x1007a9c28 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x74c>
1007a9c18:     	ldr	x8, [x24, #0x8]
1007a9c1c:     	ldr	x8, [x8, #0x30]
1007a9c20:     	mov	x0, x24
1007a9c24:     	blr	x8
1007a9c28:     	ldr	x0, [sp, #0x58]
1007a9c2c:     	mov	x1, x20
1007a9c30:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
1007a9c34:     	mov	x24, x0
1007a9c38:     	ldr	x8, [x20]
1007a9c3c:     	subs	x8, x8, #0x1
1007a9c40:     	str	x8, [x20]
1007a9c44:     	b.ne	0x1007a9c58 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x77c>
1007a9c48:     	ldr	x8, [x20, #0x8]
1007a9c4c:     	ldr	x8, [x8, #0x30]
1007a9c50:     	mov	x0, x20
1007a9c54:     	blr	x8
1007a9c58:     	cmp	w24, #0x1
1007a9c5c:     	b.eq	0x1007a9ca0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x7c4>
1007a9c60:     	cmn	w24, #0x1
1007a9c64:     	b.ne	0x1007a9d18 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x83c>
1007a9c68:     	mov	x25, #0x0               ; =0
1007a9c6c:     	mov	x26, #0x0               ; =0
1007a9c70:     	mov	x27, #0x0               ; =0
1007a9c74:     	mov	x28, #0x0               ; =0
1007a9c78:     	mov	x9, #0x0                ; =0
1007a9c7c:     	ldr	q0, [x22, #0x60]
1007a9c80:     	stur	q0, [x29, #-0xa0]
1007a9c84:     	ldr	x8, [x22, #0x70]
1007a9c88:     	stur	x8, [x29, #-0x90]
1007a9c8c:     	stp	xzr, xzr, [x22, #0x68]
1007a9c90:     	str	xzr, [x22, #0x60]
1007a9c94:     	mov	w21, #0x1               ; =1
1007a9c98:     	mov	w20, #0x4e              ; =78
1007a9c9c:     	b	0x1007a9758 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x27c>
1007a9ca0:     	mov	w8, #0x4f               ; =79
1007a9ca4:     	str	w8, [x23, #0x28]
1007a9ca8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a9cac:     	ldr	x2, [x8, #0x960]
1007a9cb0:     	mov	x0, x22
1007a9cb4:     	mov	x1, x28
1007a9cb8:     	mov	x3, x19
1007a9cbc:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007a9cc0:     	cbnz	x0, 0x1007a9e88 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x9ac>
1007a9cc4:     	ldr	q0, [x22, #0x60]
1007a9cc8:     	stur	q0, [x29, #-0xa0]
1007a9ccc:     	ldr	x8, [x22, #0x70]
1007a9cd0:     	stur	x8, [x29, #-0x90]
1007a9cd4:     	stp	xzr, xzr, [x22, #0x68]
1007a9cd8:     	str	xzr, [x22, #0x60]
1007a9cdc:     	stur	x8, [x29, #-0x70]
1007a9ce0:     	ldur	q0, [x29, #-0xa0]
1007a9ce4:     	stur	q0, [x29, #-0x80]
1007a9ce8:     	mov	x25, #0x0               ; =0
1007a9cec:     	mov	x26, #0x0               ; =0
1007a9cf0:     	mov	x27, #0x0               ; =0
1007a9cf4:     	mov	x28, #0x0               ; =0
1007a9cf8:     	mov	x9, #0x0                ; =0
1007a9cfc:     	ldur	q0, [x29, #-0x80]
1007a9d00:     	stur	q0, [x29, #-0xa0]
1007a9d04:     	ldur	x8, [x29, #-0x70]
1007a9d08:     	stur	x8, [x29, #-0x90]
1007a9d0c:     	mov	w21, #0x1               ; =1
1007a9d10:     	mov	w20, #0x4f              ; =79
1007a9d14:     	b	0x1007a9758 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x27c>
1007a9d18:     	mov	w8, #0x5b               ; =91
1007a9d1c:     	str	w8, [x23, #0x28]
1007a9d20:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007a9d24:     	ldr	x2, [x8, #0x930]
1007a9d28:     	mov	x0, x22
1007a9d2c:     	mov	x1, x28
1007a9d30:     	ldr	x3, [sp, #0x58]
1007a9d34:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007a9d38:     	cbnz	x0, 0x1007a9f50 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xa74>
1007a9d3c:     	ldr	q0, [x22, #0x60]
1007a9d40:     	stur	q0, [x29, #-0xa0]
1007a9d44:     	ldr	x8, [x22, #0x70]
1007a9d48:     	stur	x8, [x29, #-0x90]
1007a9d4c:     	stp	xzr, xzr, [x22, #0x68]
1007a9d50:     	str	xzr, [x22, #0x60]
1007a9d54:     	stur	x8, [x29, #-0x70]
1007a9d58:     	ldur	q0, [x29, #-0xa0]
1007a9d5c:     	stur	q0, [x29, #-0x80]
1007a9d60:     	mov	x25, #0x0               ; =0
1007a9d64:     	mov	x26, #0x0               ; =0
1007a9d68:     	mov	x27, #0x0               ; =0
1007a9d6c:     	mov	x28, #0x0               ; =0
1007a9d70:     	mov	x9, #0x0                ; =0
1007a9d74:     	ldur	q0, [x29, #-0x80]
1007a9d78:     	stur	q0, [x29, #-0xa0]
1007a9d7c:     	ldur	x8, [x29, #-0x70]
1007a9d80:     	stur	x8, [x29, #-0x90]
1007a9d84:     	mov	w21, #0x1               ; =1
1007a9d88:     	mov	w20, #0x5b              ; =91
1007a9d8c:     	b	0x1007a9758 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x27c>
1007a9d90:     	mov	x24, x0
1007a9d94:     	bl	0x10249cff8 <_MAKE_UNPACK_ITERATOR>
1007a9d98:     	mov	x20, x0
1007a9d9c:     	ldr	x8, [x24]
1007a9da0:     	subs	x8, x8, #0x1
1007a9da4:     	str	x8, [x24]
1007a9da8:     	b.ne	0x1007a9dbc <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x8e0>
1007a9dac:     	ldr	x8, [x24, #0x8]
1007a9db0:     	ldr	x8, [x8, #0x30]
1007a9db4:     	mov	x0, x24
1007a9db8:     	blr	x8
1007a9dbc:     	cbz	x20, 0x1007a9b28 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x64c>
1007a9dc0:     	ldr	x8, [x20, #0x8]
1007a9dc4:     	ldr	x8, [x8, #0xe0]
1007a9dc8:     	mov	x0, x20
1007a9dcc:     	blr	x8
1007a9dd0:     	str	x0, [sp, #0x50]
1007a9dd4:     	cbz	x0, 0x1007ab1b8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1cdc>
1007a9dd8:     	ldr	x8, [x20, #0x8]
1007a9ddc:     	ldr	x8, [x8, #0xe0]
1007a9de0:     	mov	x0, x20
1007a9de4:     	blr	x8
1007a9de8:     	ldr	x24, [sp, #0x58]
1007a9dec:     	cbz	x0, 0x1007ab1cc <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1cf0>
1007a9df0:     	mov	x26, x0
1007a9df4:     	sub	x1, x29, #0xa0
1007a9df8:     	mov	x0, x22
1007a9dfc:     	mov	x2, x20
1007a9e00:     	bl	0x1007a926c <_UNPACK_ITERATOR_CHECK>
1007a9e04:     	tbz	w0, #0x0, 0x1007ab1e0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1d04>
1007a9e08:     	ldr	x8, [x20]
1007a9e0c:     	subs	x8, x8, #0x1
1007a9e10:     	str	x8, [x20]
1007a9e14:     	ldr	x0, [sp, #0x50]
1007a9e18:     	b.eq	0x1007a9ff8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xb1c>
1007a9e1c:     	ldr	x8, [x0]
1007a9e20:     	cbz	x8, 0x1007aa014 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xb38>
1007a9e24:     	mov	x20, x26
1007a9e28:     	ldr	x8, [x26]
1007a9e2c:     	cbz	x8, 0x1007aa02c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xb50>
1007a9e30:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a9e34:     	ldr	x8, [x8, #0x388]
1007a9e38:     	cmp	x20, x8
1007a9e3c:     	b.eq	0x1007aa050 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xb74>
1007a9e40:     	mov	x25, #0x0               ; =0
1007a9e44:     	ldr	x8, [x20]
1007a9e48:     	add	x8, x8, #0x1
1007a9e4c:     	str	x8, [x20]
1007a9e50:     	ldr	x0, [x22, #0x38]
1007a9e54:     	bl	0x1007a5228 <_popFrameStack>
1007a9e58:     	ldr	x0, [sp, #0x50]
1007a9e5c:     	ldr	x8, [x0]
1007a9e60:     	subs	x8, x8, #0x1
1007a9e64:     	str	x8, [x0]
1007a9e68:     	b.eq	0x1007aa174 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xc98>
1007a9e6c:     	ldr	x8, [x20]
1007a9e70:     	subs	x8, x8, #0x1
1007a9e74:     	str	x8, [x20]
1007a9e78:     	mov	x0, x26
1007a9e7c:     	b.eq	0x1007aa194 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xcb8>
1007a9e80:     	cbnz	x25, 0x1007aa1ac <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xcd0>
1007a9e84:     	b	0x1007aa1d4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xcf8>
1007a9e88:     	mov	x24, x0
1007a9e8c:     	bl	0x10249cff8 <_MAKE_UNPACK_ITERATOR>
1007a9e90:     	mov	x20, x0
1007a9e94:     	ldr	x8, [x24]
1007a9e98:     	subs	x8, x8, #0x1
1007a9e9c:     	str	x8, [x24]
1007a9ea0:     	b.ne	0x1007a9eb4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x9d8>
1007a9ea4:     	ldr	x8, [x24, #0x8]
1007a9ea8:     	ldr	x8, [x8, #0x30]
1007a9eac:     	mov	x0, x24
1007a9eb0:     	blr	x8
1007a9eb4:     	cbz	x20, 0x1007a9cc4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x7e8>
1007a9eb8:     	ldr	x8, [x20, #0x8]
1007a9ebc:     	ldr	x8, [x8, #0xe0]
1007a9ec0:     	mov	x0, x20
1007a9ec4:     	blr	x8
1007a9ec8:     	str	x0, [sp, #0x50]
1007a9ecc:     	sub	x1, x29, #0xa0
1007a9ed0:     	cbz	x0, 0x1007ab9d4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x24f8>
1007a9ed4:     	mov	x0, x22
1007a9ed8:     	mov	x2, x20
1007a9edc:     	mov	w3, #0x1                ; =1
1007a9ee0:     	bl	0x1007a9204 <_UNPACK_NEXT>
1007a9ee4:     	cbz	x0, 0x1007aa41c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xf40>
1007a9ee8:     	mov	x26, x0
1007a9eec:     	sub	x1, x29, #0xa0
1007a9ef0:     	mov	x0, x22
1007a9ef4:     	mov	x2, x20
1007a9ef8:     	bl	0x1007a926c <_UNPACK_ITERATOR_CHECK>
1007a9efc:     	tbz	w0, #0x0, 0x1007aa420 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xf44>
1007a9f00:     	ldr	x8, [x20]
1007a9f04:     	subs	x8, x8, #0x1
1007a9f08:     	str	x8, [x20]
1007a9f0c:     	b.eq	0x1007aa5a8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x10cc>
1007a9f10:     	ldr	x0, [sp, #0x50]
1007a9f14:     	ldr	x8, [x0]
1007a9f18:     	cbz	x8, 0x1007aa5c4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x10e8>
1007a9f1c:     	mov	x20, x26
1007a9f20:     	ldr	x8, [x26]
1007a9f24:     	cbz	x8, 0x1007aa5dc <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1100>
1007a9f28:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007a9f2c:     	ldr	x8, [x8, #0x388]
1007a9f30:     	cmp	x20, x8
1007a9f34:     	b.eq	0x1007aa600 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1124>
1007a9f38:     	mov	x25, #0x0               ; =0
1007a9f3c:     	ldr	x8, [x20]
1007a9f40:     	add	x8, x8, #0x1
1007a9f44:     	str	x8, [x20]
1007a9f48:     	ldr	x24, [sp, #0x58]
1007a9f4c:     	b	0x1007a9e50 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x974>
1007a9f50:     	mov	x24, x0
1007a9f54:     	bl	0x10249cff8 <_MAKE_UNPACK_ITERATOR>
1007a9f58:     	mov	x20, x0
1007a9f5c:     	ldr	x8, [x24]
1007a9f60:     	subs	x8, x8, #0x1
1007a9f64:     	str	x8, [x24]
1007a9f68:     	b.ne	0x1007a9f7c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xaa0>
1007a9f6c:     	ldr	x8, [x24, #0x8]
1007a9f70:     	ldr	x8, [x8, #0x30]
1007a9f74:     	mov	x0, x24
1007a9f78:     	blr	x8
1007a9f7c:     	cbz	x20, 0x1007a9d3c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x860>
1007a9f80:     	ldr	x8, [x20, #0x8]
1007a9f84:     	ldr	x8, [x8, #0xe0]
1007a9f88:     	mov	x0, x20
1007a9f8c:     	blr	x8
1007a9f90:     	mov	x26, x0
1007a9f94:     	sub	x1, x29, #0xa0
1007a9f98:     	cbz	x0, 0x1007ab9e8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x250c>
1007a9f9c:     	mov	x0, x22
1007a9fa0:     	mov	x2, x20
1007a9fa4:     	mov	w3, #0x1                ; =1
1007a9fa8:     	bl	0x1007a9204 <_UNPACK_NEXT>
1007a9fac:     	mov	x25, x0
1007a9fb0:     	cbz	x0, 0x1007ab9f8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x251c>
1007a9fb4:     	sub	x1, x29, #0xa0
1007a9fb8:     	mov	x0, x22
1007a9fbc:     	mov	x2, x20
1007a9fc0:     	bl	0x1007a926c <_UNPACK_ITERATOR_CHECK>
1007a9fc4:     	tbz	w0, #0x0, 0x1007ab9f8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x251c>
1007a9fc8:     	ldr	x8, [x20]
1007a9fcc:     	subs	x8, x8, #0x1
1007a9fd0:     	str	x8, [x20]
1007a9fd4:     	b.eq	0x1007aa6c4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x11e8>
1007a9fd8:     	ldr	x8, [x26]
1007a9fdc:     	cbz	x8, 0x1007aa6dc <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1200>
1007a9fe0:     	ldr	x8, [x25]
1007a9fe4:     	cbz	x8, 0x1007aa6f4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1218>
1007a9fe8:     	mov	x0, x26
1007a9fec:     	bl	0x1007a5d4c <_CHECK_IF_TRUE>
1007a9ff0:     	cbnz	w0, 0x1007aa710 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1234>
1007a9ff4:     	b	0x1007aa764 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1288>
1007a9ff8:     	ldr	x8, [x20, #0x8]
1007a9ffc:     	ldr	x8, [x8, #0x30]
1007aa000:     	mov	x0, x20
1007aa004:     	blr	x8
1007aa008:     	ldr	x0, [sp, #0x50]
1007aa00c:     	ldr	x8, [x0]
1007aa010:     	cbnz	x8, 0x1007a9e24 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x948>
1007aa014:     	ldr	x8, [x0, #0x8]
1007aa018:     	ldr	x8, [x8, #0x30]
1007aa01c:     	blr	x8
1007aa020:     	mov	x20, x26
1007aa024:     	ldr	x8, [x26]
1007aa028:     	cbnz	x8, 0x1007a9e30 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x954>
1007aa02c:     	ldr	x8, [x20, #0x8]
1007aa030:     	ldr	x8, [x8, #0x30]
1007aa034:     	mov	x0, x26
1007aa038:     	blr	x8
1007aa03c:     	mov	x20, x26
1007aa040:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007aa044:     	ldr	x8, [x8, #0x388]
1007aa048:     	cmp	x26, x8
1007aa04c:     	b.ne	0x1007a9e40 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x964>
1007aa050:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aa054:     	ldr	x2, [x8, #0x888]
1007aa058:     	mov	x0, x22
1007aa05c:     	mov	x1, x28
1007aa060:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007aa064:     	cbz	x0, 0x1007aa228 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xd4c>
1007aa068:     	mov	x20, x0
1007aa06c:     	mov	w8, #0x45               ; =69
1007aa070:     	str	w8, [x23, #0x28]
1007aa074:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aa078:     	ldr	x2, [x8, #0x968]
1007aa07c:     	mov	x0, x22
1007aa080:     	mov	x1, x20
1007aa084:     	ldr	x3, [sp, #0x50]
1007aa088:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007aa08c:     	mov	x27, x0
1007aa090:     	ldr	x8, [x20]
1007aa094:     	subs	x8, x8, #0x1
1007aa098:     	str	x8, [x20]
1007aa09c:     	b.ne	0x1007aa0b0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xbd4>
1007aa0a0:     	ldr	x8, [x20, #0x8]
1007aa0a4:     	ldr	x8, [x8, #0x30]
1007aa0a8:     	mov	x0, x20
1007aa0ac:     	blr	x8
1007aa0b0:     	cbz	x27, 0x1007aa22c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xd50>
1007aa0b4:     	ldr	x2, [x21, #0x160]
1007aa0b8:     	mov	x0, x22
1007aa0bc:     	ldr	x1, [sp, #0x50]
1007aa0c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007aa0c4:     	cbz	x0, 0x1007aa240 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xd64>
1007aa0c8:     	mov	x25, x0
1007aa0cc:     	mov	w8, #0x46               ; =70
1007aa0d0:     	str	w8, [x23, #0x28]
1007aa0d4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aa0d8:     	ldr	x2, [x8, #0x970]
1007aa0dc:     	mov	x0, x22
1007aa0e0:     	mov	x1, x25
1007aa0e4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007aa0e8:     	mov	x20, x0
1007aa0ec:     	ldr	x8, [x25]
1007aa0f0:     	subs	x8, x8, #0x1
1007aa0f4:     	str	x8, [x25]
1007aa0f8:     	b.ne	0x1007aa10c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xc30>
1007aa0fc:     	ldr	x8, [x25, #0x8]
1007aa100:     	ldr	x8, [x8, #0x30]
1007aa104:     	mov	x0, x25
1007aa108:     	blr	x8
1007aa10c:     	cbz	x20, 0x1007aa240 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xd64>
1007aa110:     	ldr	x8, [x20]
1007aa114:     	subs	x8, x8, #0x1
1007aa118:     	str	x8, [x20]
1007aa11c:     	b.ne	0x1007aa130 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xc54>
1007aa120:     	ldr	x8, [x20, #0x8]
1007aa124:     	ldr	x8, [x8, #0x30]
1007aa128:     	mov	x0, x20
1007aa12c:     	blr	x8
1007aa130:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007aa134:     	ldr	x8, [x8, #0x3a0]
1007aa138:     	cmp	x20, x8
1007aa13c:     	b.eq	0x1007aa870 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1394>
1007aa140:     	mov	w8, #0x46               ; =70
1007aa144:     	str	w8, [x23, #0x28]
1007aa148:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aa14c:     	ldr	x2, [x8, #0x918]
1007aa150:     	mov	x0, x22
1007aa154:     	mov	x1, x28
1007aa158:     	mov	x3, x27
1007aa15c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007aa160:     	cbz	x0, 0x1007aa240 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xd64>
1007aa164:     	mov	x26, x0
1007aa168:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007aa16c:     	ldr	x20, [x20, #0x388]
1007aa170:     	b	0x1007aa888 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x13ac>
1007aa174:     	ldr	x8, [x0, #0x8]
1007aa178:     	ldr	x8, [x8, #0x30]
1007aa17c:     	blr	x8
1007aa180:     	ldr	x8, [x20]
1007aa184:     	subs	x8, x8, #0x1
1007aa188:     	str	x8, [x20]
1007aa18c:     	mov	x0, x26
1007aa190:     	b.ne	0x1007a9e80 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x9a4>
1007aa194:     	ldr	x8, [x20, #0x8]
1007aa198:     	ldr	x8, [x8, #0x30]
1007aa19c:     	mov	x0, x20
1007aa1a0:     	blr	x8
1007aa1a4:     	mov	x0, x26
1007aa1a8:     	cbz	x25, 0x1007aa1d4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xcf8>
1007aa1ac:     	ldr	x8, [x25]
1007aa1b0:     	subs	x8, x8, #0x1
1007aa1b4:     	str	x8, [x25]
1007aa1b8:     	b.ne	0x1007aa1d4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xcf8>
1007aa1bc:     	ldr	x8, [x25, #0x8]
1007aa1c0:     	ldr	x8, [x8, #0x30]
1007aa1c4:     	mov	x20, x0
1007aa1c8:     	mov	x0, x25
1007aa1cc:     	blr	x8
1007aa1d0:     	mov	x0, x20
1007aa1d4:     	ldr	x8, [x28]
1007aa1d8:     	subs	x8, x8, #0x1
1007aa1dc:     	str	x8, [x28]
1007aa1e0:     	b.ne	0x1007aa1fc <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xd20>
1007aa1e4:     	ldr	x8, [x28, #0x8]
1007aa1e8:     	ldr	x8, [x8, #0x30]
1007aa1ec:     	mov	x20, x0
1007aa1f0:     	mov	x0, x28
1007aa1f4:     	blr	x8
1007aa1f8:     	mov	x0, x20
1007aa1fc:     	ldr	x8, [x24]
1007aa200:     	subs	x8, x8, #0x1
1007aa204:     	str	x8, [x24]
1007aa208:     	b.ne	0x1007a9a38 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x55c>
1007aa20c:     	ldr	x8, [x24, #0x8]
1007aa210:     	ldr	x8, [x8, #0x30]
1007aa214:     	mov	x20, x0
1007aa218:     	mov	x0, x24
1007aa21c:     	blr	x8
1007aa220:     	mov	x0, x20
1007aa224:     	b	0x1007a9a38 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x55c>
1007aa228:     	mov	x27, #0x0               ; =0
1007aa22c:     	mov	x8, x22
1007aa230:     	ldr	x9, [x8, #0x60]!
1007aa234:     	stur	x9, [x29, #-0xa0]
1007aa238:     	mov	w1, #0x45               ; =69
1007aa23c:     	b	0x1007aa250 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xd74>
1007aa240:     	mov	x8, x22
1007aa244:     	ldr	x9, [x8, #0x60]!
1007aa248:     	stur	x9, [x29, #-0xa0]
1007aa24c:     	mov	w1, #0x46               ; =70
1007aa250:     	ldp	x9, x10, [x22, #0x68]
1007aa254:     	stp	xzr, xzr, [x8, #0x8]
1007aa258:     	str	xzr, [x8]
1007aa25c:     	str	x10, [sp, #0xc0]
1007aa260:     	stp	x9, xzr, [x29, #-0x98]
1007aa264:     	ldur	q0, [x29, #-0xa0]
1007aa268:     	str	q0, [sp, #0xb0]
1007aa26c:     	stp	xzr, xzr, [x29, #-0xa0]
1007aa270:     	ldr	x19, [x22, #0x140]
1007aa274:     	cbz	x19, 0x1007aa284 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xda8>
1007aa278:     	ldr	x8, [x19]
1007aa27c:     	add	x8, x8, #0x1
1007aa280:     	str	x8, [x19]
1007aa284:     	ldr	x20, [sp, #0xc0]
1007aa288:     	mov	x0, x23
1007aa28c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007aa290:     	cbz	x20, 0x1007aa2b8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xddc>
1007aa294:     	str	x20, [x0, #0x10]
1007aa298:     	ldr	x8, [x20]
1007aa29c:     	cbnz	x8, 0x1007aa2b8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xddc>
1007aa2a0:     	ldr	x8, [x20, #0x8]
1007aa2a4:     	ldr	x8, [x8, #0x30]
1007aa2a8:     	mov	x21, x0
1007aa2ac:     	mov	x0, x20
1007aa2b0:     	blr	x8
1007aa2b4:     	mov	x0, x21
1007aa2b8:     	str	x0, [sp, #0xc0]
1007aa2bc:     	add	x1, sp, #0xb0
1007aa2c0:     	mov	x0, x22
1007aa2c4:     	bl	0x1007a68bc <_PUBLISH_CURRENT_EXCEPTION>
1007aa2c8:     	ldr	x8, [x22, #0x140]
1007aa2cc:     	ldr	x1, [x8, #0x8]
1007aa2d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007aa2d4:     	ldr	x8, [x8, #0x1e8]
1007aa2d8:     	ldr	x2, [x8]
1007aa2dc:     	mov	x0, x22
1007aa2e0:     	bl	0x1007a69fc <_EXCEPTION_MATCH_BOOL>
1007aa2e4:     	ldr	x25, [x22, #0x140]
1007aa2e8:     	cbz	w0, 0x1007aa374 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xe98>
1007aa2ec:     	ldr	x8, [x25]
1007aa2f0:     	add	x8, x8, #0x1
1007aa2f4:     	str	x8, [x25]
1007aa2f8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aa2fc:     	ldr	x2, [x8, #0x8d8]
1007aa300:     	mov	x0, x22
1007aa304:     	mov	x1, x28
1007aa308:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007aa30c:     	cbz	x0, 0x1007aa808 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x132c>
1007aa310:     	mov	x20, x0
1007aa314:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aa318:     	ldr	x21, [x8, #0x948]
1007aa31c:     	mov	x0, x25
1007aa320:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007aa324:     	cbz	x0, 0x1007aa4c4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xfe8>
1007aa328:     	mov	x26, x0
1007aa32c:     	mov	w8, #0x48               ; =72
1007aa330:     	str	w8, [x23, #0x28]
1007aa334:     	stp	x21, x0, [x29, #-0x80]
1007aa338:     	sub	x2, x29, #0x80
1007aa33c:     	mov	x0, x22
1007aa340:     	mov	x1, x20
1007aa344:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007aa348:     	ldr	x8, [x20]
1007aa34c:     	subs	x8, x8, #0x1
1007aa350:     	str	x8, [x20]
1007aa354:     	b.eq	0x1007aa7c4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x12e8>
1007aa358:     	ldr	x8, [x26]
1007aa35c:     	subs	x8, x8, #0x1
1007aa360:     	str	x8, [x26]
1007aa364:     	b.eq	0x1007aa7ec <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1310>
1007aa368:     	cbz	x0, 0x1007aa808 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x132c>
1007aa36c:     	mov	x26, x0
1007aa370:     	b	0x1007aaa8c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x15b0>
1007aa374:     	ldr	x1, [x25, #0x8]
1007aa378:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007aa37c:     	ldr	x8, [x8, #0x1b8]
1007aa380:     	ldr	x2, [x8]
1007aa384:     	mov	x0, x22
1007aa388:     	bl	0x1007a69fc <_EXCEPTION_MATCH_BOOL>
1007aa38c:     	ldr	x25, [x22, #0x140]
1007aa390:     	cbz	w0, 0x1007aa500 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1024>
1007aa394:     	ldr	x8, [x25]
1007aa398:     	add	x8, x8, #0x1
1007aa39c:     	str	x8, [x25]
1007aa3a0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aa3a4:     	ldr	x2, [x8, #0x8d8]
1007aa3a8:     	mov	x0, x22
1007aa3ac:     	mov	x1, x28
1007aa3b0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007aa3b4:     	cbz	x0, 0x1007aa974 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1498>
1007aa3b8:     	mov	x20, x0
1007aa3bc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aa3c0:     	ldr	x21, [x8, #0x950]
1007aa3c4:     	mov	x0, x25
1007aa3c8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007aa3cc:     	cbz	x0, 0x1007aa894 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x13b8>
1007aa3d0:     	mov	x28, x0
1007aa3d4:     	mov	w8, #0x4a               ; =74
1007aa3d8:     	str	w8, [x23, #0x28]
1007aa3dc:     	stp	x21, x0, [x29, #-0x80]
1007aa3e0:     	sub	x2, x29, #0x80
1007aa3e4:     	mov	x0, x22
1007aa3e8:     	mov	x1, x20
1007aa3ec:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007aa3f0:     	mov	x26, x0
1007aa3f4:     	ldr	x8, [x20]
1007aa3f8:     	subs	x8, x8, #0x1
1007aa3fc:     	str	x8, [x20]
1007aa400:     	b.eq	0x1007aa940 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1464>
1007aa404:     	ldr	x8, [x28]
1007aa408:     	subs	x8, x8, #0x1
1007aa40c:     	str	x8, [x28]
1007aa410:     	b.eq	0x1007aa960 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1484>
1007aa414:     	cbnz	x26, 0x1007aaa8c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x15b0>
1007aa418:     	b	0x1007aa974 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1498>
1007aa41c:     	mov	x26, #0x0               ; =0
1007aa420:     	ldr	x9, [sp, #0x50]
1007aa424:     	ldur	q0, [x29, #-0xa0]
1007aa428:     	str	q0, [sp, #0xb0]
1007aa42c:     	ldur	x8, [x29, #-0x90]
1007aa430:     	str	x8, [sp, #0xc0]
1007aa434:     	stp	xzr, xzr, [x29, #-0x98]
1007aa438:     	stur	xzr, [x29, #-0xa0]
1007aa43c:     	ldr	x8, [x20]
1007aa440:     	subs	x8, x8, #0x1
1007aa444:     	str	x8, [x20]
1007aa448:     	b.ne	0x1007aa460 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xf84>
1007aa44c:     	ldr	x8, [x20, #0x8]
1007aa450:     	ldr	x8, [x8, #0x30]
1007aa454:     	mov	x0, x20
1007aa458:     	blr	x8
1007aa45c:     	ldr	x9, [sp, #0x50]
1007aa460:     	ldr	q0, [sp, #0xb0]
1007aa464:     	stur	q0, [x29, #-0x80]
1007aa468:     	ldr	x8, [sp, #0xc0]
1007aa46c:     	stur	x8, [x29, #-0x70]
1007aa470:     	stp	xzr, xzr, [x29, #-0x98]
1007aa474:     	stur	xzr, [x29, #-0xa0]
1007aa478:     	cbz	x9, 0x1007aa49c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xfc0>
1007aa47c:     	ldr	x8, [x9]
1007aa480:     	subs	x8, x8, #0x1
1007aa484:     	str	x8, [x9]
1007aa488:     	b.ne	0x1007aa49c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xfc0>
1007aa48c:     	ldr	x8, [x9, #0x8]
1007aa490:     	ldr	x8, [x8, #0x30]
1007aa494:     	mov	x0, x9
1007aa498:     	blr	x8
1007aa49c:     	cbz	x26, 0x1007a9ce8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x80c>
1007aa4a0:     	ldr	x8, [x26]
1007aa4a4:     	subs	x8, x8, #0x1
1007aa4a8:     	str	x8, [x26]
1007aa4ac:     	b.ne	0x1007a9ce8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x80c>
1007aa4b0:     	ldr	x8, [x26, #0x8]
1007aa4b4:     	ldr	x8, [x8, #0x30]
1007aa4b8:     	mov	x0, x26
1007aa4bc:     	blr	x8
1007aa4c0:     	b	0x1007a9ce8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x80c>
1007aa4c4:     	ldr	q0, [x22, #0x60]
1007aa4c8:     	stur	q0, [x29, #-0xa0]
1007aa4cc:     	ldr	x8, [x22, #0x70]
1007aa4d0:     	stur	x8, [x29, #-0x90]
1007aa4d4:     	stp	xzr, xzr, [x22, #0x68]
1007aa4d8:     	str	xzr, [x22, #0x60]
1007aa4dc:     	ldr	x8, [x20]
1007aa4e0:     	subs	x8, x8, #0x1
1007aa4e4:     	str	x8, [x20]
1007aa4e8:     	b.ne	0x1007aa820 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1344>
1007aa4ec:     	ldr	x8, [x20, #0x8]
1007aa4f0:     	ldr	x8, [x8, #0x30]
1007aa4f4:     	mov	x0, x20
1007aa4f8:     	blr	x8
1007aa4fc:     	b	0x1007aa820 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1344>
1007aa500:     	ldr	x1, [x25, #0x8]
1007aa504:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007aa508:     	ldr	x8, [x8, #0xe0]
1007aa50c:     	ldr	x2, [x8]
1007aa510:     	mov	x0, x22
1007aa514:     	bl	0x1007a69fc <_EXCEPTION_MATCH_BOOL>
1007aa518:     	cbz	w0, 0x1007aa8d0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x13f4>
1007aa51c:     	ldr	x25, [x22, #0x140]
1007aa520:     	ldr	x8, [x25]
1007aa524:     	add	x8, x8, #0x1
1007aa528:     	str	x8, [x25]
1007aa52c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aa530:     	ldr	x2, [x8, #0x8d8]
1007aa534:     	mov	x0, x22
1007aa538:     	mov	x1, x28
1007aa53c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007aa540:     	cbz	x0, 0x1007aaaec <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1610>
1007aa544:     	mov	x20, x0
1007aa548:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aa54c:     	ldr	x21, [x8, #0x928]
1007aa550:     	mov	x0, x25
1007aa554:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007aa558:     	cbz	x0, 0x1007aaa1c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1540>
1007aa55c:     	mov	x28, x0
1007aa560:     	mov	w8, #0x4c               ; =76
1007aa564:     	str	w8, [x23, #0x28]
1007aa568:     	stp	x21, x0, [x29, #-0x80]
1007aa56c:     	sub	x2, x29, #0x80
1007aa570:     	mov	x0, x22
1007aa574:     	mov	x1, x20
1007aa578:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007aa57c:     	mov	x26, x0
1007aa580:     	ldr	x8, [x20]
1007aa584:     	subs	x8, x8, #0x1
1007aa588:     	str	x8, [x20]
1007aa58c:     	b.eq	0x1007aaa58 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x157c>
1007aa590:     	ldr	x8, [x28]
1007aa594:     	subs	x8, x8, #0x1
1007aa598:     	str	x8, [x28]
1007aa59c:     	b.eq	0x1007aaa78 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x159c>
1007aa5a0:     	cbnz	x26, 0x1007aaa8c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x15b0>
1007aa5a4:     	b	0x1007aaaec <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1610>
1007aa5a8:     	ldr	x8, [x20, #0x8]
1007aa5ac:     	ldr	x8, [x8, #0x30]
1007aa5b0:     	mov	x0, x20
1007aa5b4:     	blr	x8
1007aa5b8:     	ldr	x0, [sp, #0x50]
1007aa5bc:     	ldr	x8, [x0]
1007aa5c0:     	cbnz	x8, 0x1007a9f1c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xa40>
1007aa5c4:     	ldr	x8, [x0, #0x8]
1007aa5c8:     	ldr	x8, [x8, #0x30]
1007aa5cc:     	blr	x8
1007aa5d0:     	mov	x20, x26
1007aa5d4:     	ldr	x8, [x26]
1007aa5d8:     	cbnz	x8, 0x1007a9f28 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xa4c>
1007aa5dc:     	ldr	x8, [x20, #0x8]
1007aa5e0:     	ldr	x8, [x8, #0x30]
1007aa5e4:     	mov	x0, x26
1007aa5e8:     	blr	x8
1007aa5ec:     	mov	x20, x26
1007aa5f0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007aa5f4:     	ldr	x8, [x8, #0x388]
1007aa5f8:     	cmp	x26, x8
1007aa5fc:     	b.ne	0x1007a9f38 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xa5c>
1007aa600:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aa604:     	ldr	x2, [x8, #0x918]
1007aa608:     	mov	x0, x22
1007aa60c:     	mov	x1, x28
1007aa610:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007aa614:     	cbz	x0, 0x1007aad7c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x18a0>
1007aa618:     	mov	x20, x0
1007aa61c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aa620:     	ldr	x2, [x8, #0x888]
1007aa624:     	mov	x0, x22
1007aa628:     	ldr	x1, [sp, #0x68]
1007aa62c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007aa630:     	cbz	x0, 0x1007aa904 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1428>
1007aa634:     	mov	x26, x0
1007aa638:     	mov	w8, #0x53               ; =83
1007aa63c:     	str	w8, [x23, #0x28]
1007aa640:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aa644:     	ldr	x2, [x8, #0x980]
1007aa648:     	mov	x0, x22
1007aa64c:     	mov	x1, x26
1007aa650:     	ldr	x3, [sp, #0x50]
1007aa654:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007aa658:     	mov	x25, x0
1007aa65c:     	ldr	x8, [x26]
1007aa660:     	subs	x8, x8, #0x1
1007aa664:     	str	x8, [x26]
1007aa668:     	b.ne	0x1007aa67c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x11a0>
1007aa66c:     	ldr	x8, [x26, #0x8]
1007aa670:     	ldr	x8, [x8, #0x30]
1007aa674:     	mov	x0, x26
1007aa678:     	blr	x8
1007aa67c:     	cbz	x25, 0x1007aa904 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1428>
1007aa680:     	mov	w8, #0x53               ; =83
1007aa684:     	str	w8, [x23, #0x28]
1007aa688:     	mov	x0, x22
1007aa68c:     	mov	x1, x20
1007aa690:     	mov	x2, x25
1007aa694:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007aa698:     	mov	x26, x0
1007aa69c:     	ldr	x8, [x20]
1007aa6a0:     	subs	x8, x8, #0x1
1007aa6a4:     	str	x8, [x20]
1007aa6a8:     	b.eq	0x1007aad48 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x186c>
1007aa6ac:     	ldr	x8, [x25]
1007aa6b0:     	subs	x8, x8, #0x1
1007aa6b4:     	str	x8, [x25]
1007aa6b8:     	b.eq	0x1007aad68 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x188c>
1007aa6bc:     	cbnz	x26, 0x1007ab3fc <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1f20>
1007aa6c0:     	b	0x1007aad7c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x18a0>
1007aa6c4:     	ldr	x8, [x20, #0x8]
1007aa6c8:     	ldr	x8, [x8, #0x30]
1007aa6cc:     	mov	x0, x20
1007aa6d0:     	blr	x8
1007aa6d4:     	ldr	x8, [x26]
1007aa6d8:     	cbnz	x8, 0x1007a9fe0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xb04>
1007aa6dc:     	ldr	x8, [x26, #0x8]
1007aa6e0:     	ldr	x8, [x8, #0x30]
1007aa6e4:     	mov	x0, x26
1007aa6e8:     	blr	x8
1007aa6ec:     	ldr	x8, [x25]
1007aa6f0:     	cbnz	x8, 0x1007a9fe8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xb0c>
1007aa6f4:     	ldr	x8, [x25, #0x8]
1007aa6f8:     	ldr	x8, [x8, #0x30]
1007aa6fc:     	mov	x0, x25
1007aa700:     	blr	x8
1007aa704:     	mov	x0, x26
1007aa708:     	bl	0x1007a5d4c <_CHECK_IF_TRUE>
1007aa70c:     	cbz	w0, 0x1007aa764 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1288>
1007aa710:     	cmn	w0, #0x1
1007aa714:     	b.eq	0x1007aa734 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1258>
1007aa718:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aa71c:     	ldr	x0, [x8, #0x988]
1007aa720:     	mov	x1, x25
1007aa724:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1007aa728:     	cbz	w0, 0x1007aa764 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1288>
1007aa72c:     	cmn	w0, #0x1
1007aa730:     	b.ne	0x1007aa9dc <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1500>
1007aa734:     	mov	x27, #0x0               ; =0
1007aa738:     	mov	x28, #0x0               ; =0
1007aa73c:     	mov	x9, #0x0                ; =0
1007aa740:     	ldr	q0, [x22, #0x60]
1007aa744:     	stur	q0, [x29, #-0xa0]
1007aa748:     	ldr	x8, [x22, #0x70]
1007aa74c:     	stur	x8, [x29, #-0x90]
1007aa750:     	stp	xzr, xzr, [x22, #0x68]
1007aa754:     	str	xzr, [x22, #0x60]
1007aa758:     	mov	w21, #0x1               ; =1
1007aa75c:     	mov	w20, #0x5c              ; =92
1007aa760:     	b	0x1007a9758 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x27c>
1007aa764:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007aa768:     	ldr	x8, [x8, #0x388]
1007aa76c:     	ldr	x9, [x8]
1007aa770:     	add	x9, x9, #0x1
1007aa774:     	mov	x24, x8
1007aa778:     	str	x9, [x8]
1007aa77c:     	ldr	x0, [x22, #0x38]
1007aa780:     	bl	0x1007a5228 <_popFrameStack>
1007aa784:     	ldr	x8, [x26]
1007aa788:     	subs	x8, x8, #0x1
1007aa78c:     	str	x8, [x26]
1007aa790:     	b.ne	0x1007aa7a4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x12c8>
1007aa794:     	ldr	x8, [x26, #0x8]
1007aa798:     	ldr	x8, [x8, #0x30]
1007aa79c:     	mov	x0, x26
1007aa7a0:     	blr	x8
1007aa7a4:     	ldr	x8, [x25]
1007aa7a8:     	subs	x8, x8, #0x1
1007aa7ac:     	str	x8, [x25]
1007aa7b0:     	mov	x0, x24
1007aa7b4:     	ldp	x24, x19, [sp, #0x58]
1007aa7b8:     	ldr	x28, [sp, #0x68]
1007aa7bc:     	b.ne	0x1007aa1d4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xcf8>
1007aa7c0:     	b	0x1007aa1bc <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xce0>
1007aa7c4:     	ldr	x8, [x20, #0x8]
1007aa7c8:     	ldr	x8, [x8, #0x30]
1007aa7cc:     	mov	x21, x0
1007aa7d0:     	mov	x0, x20
1007aa7d4:     	blr	x8
1007aa7d8:     	mov	x0, x21
1007aa7dc:     	ldr	x8, [x26]
1007aa7e0:     	subs	x8, x8, #0x1
1007aa7e4:     	str	x8, [x26]
1007aa7e8:     	b.ne	0x1007aa368 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xe8c>
1007aa7ec:     	ldr	x8, [x26, #0x8]
1007aa7f0:     	ldr	x8, [x8, #0x30]
1007aa7f4:     	mov	x20, x0
1007aa7f8:     	mov	x0, x26
1007aa7fc:     	blr	x8
1007aa800:     	mov	x0, x20
1007aa804:     	cbnz	x20, 0x1007aa36c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xe90>
1007aa808:     	ldr	q0, [x22, #0x60]
1007aa80c:     	stur	q0, [x29, #-0xa0]
1007aa810:     	ldr	x8, [x22, #0x70]
1007aa814:     	stur	x8, [x29, #-0x90]
1007aa818:     	stp	xzr, xzr, [x22, #0x68]
1007aa81c:     	str	xzr, [x22, #0x60]
1007aa820:     	ldur	q0, [x29, #-0xa0]
1007aa824:     	stur	q0, [x29, #-0x80]
1007aa828:     	ldur	x8, [x29, #-0x90]
1007aa82c:     	stur	x8, [x29, #-0x70]
1007aa830:     	stp	xzr, xzr, [x29, #-0x98]
1007aa834:     	stur	xzr, [x29, #-0xa0]
1007aa838:     	ldr	x8, [x25]
1007aa83c:     	subs	x8, x8, #0x1
1007aa840:     	str	x8, [x25]
1007aa844:     	b.ne	0x1007aa858 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x137c>
1007aa848:     	ldr	x8, [x25, #0x8]
1007aa84c:     	ldr	x8, [x8, #0x30]
1007aa850:     	mov	x0, x25
1007aa854:     	blr	x8
1007aa858:     	ldur	q0, [x29, #-0x80]
1007aa85c:     	stur	q0, [x29, #-0xa0]
1007aa860:     	ldur	x8, [x29, #-0x70]
1007aa864:     	stur	x8, [x29, #-0x90]
1007aa868:     	mov	w20, #0x48              ; =72
1007aa86c:     	b	0x1007aab50 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1674>
1007aa870:     	ldr	x8, [x27]
1007aa874:     	add	x8, x8, #0x1
1007aa878:     	str	x8, [x27]
1007aa87c:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007aa880:     	ldr	x20, [x20, #0x388]
1007aa884:     	mov	x26, x27
1007aa888:     	mov	x25, x27
1007aa88c:     	ldr	x19, [sp, #0x60]
1007aa890:     	b	0x1007a9e50 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x974>
1007aa894:     	ldr	q0, [x22, #0x60]
1007aa898:     	stur	q0, [x29, #-0xa0]
1007aa89c:     	ldr	x8, [x22, #0x70]
1007aa8a0:     	stur	x8, [x29, #-0x90]
1007aa8a4:     	stp	xzr, xzr, [x22, #0x68]
1007aa8a8:     	str	xzr, [x22, #0x60]
1007aa8ac:     	ldr	x8, [x20]
1007aa8b0:     	subs	x8, x8, #0x1
1007aa8b4:     	str	x8, [x20]
1007aa8b8:     	b.ne	0x1007aa98c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x14b0>
1007aa8bc:     	ldr	x8, [x20, #0x8]
1007aa8c0:     	ldr	x8, [x8, #0x30]
1007aa8c4:     	mov	x0, x20
1007aa8c8:     	blr	x8
1007aa8cc:     	b	0x1007aa98c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x14b0>
1007aa8d0:     	sub	x1, x29, #0xa0
1007aa8d4:     	mov	x0, x22
1007aa8d8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007aa8dc:     	tbz	w0, #0x0, 0x1007aba94 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x25b8>
1007aa8e0:     	mov	w20, #0x0               ; =0
1007aa8e4:     	ldur	x8, [x29, #-0x90]
1007aa8e8:     	cbz	x8, 0x1007aab50 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1674>
1007aa8ec:     	ldr	x9, [x8, #0x18]
1007aa8f0:     	cmp	x9, x23
1007aa8f4:     	b.ne	0x1007aab50 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1674>
1007aa8f8:     	ldr	w8, [x8, #0x24]
1007aa8fc:     	str	w8, [x23, #0x28]
1007aa900:     	b	0x1007aab50 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1674>
1007aa904:     	ldr	q0, [x22, #0x60]
1007aa908:     	stur	q0, [x29, #-0xa0]
1007aa90c:     	ldr	x8, [x22, #0x70]
1007aa910:     	stur	x8, [x29, #-0x90]
1007aa914:     	stp	xzr, xzr, [x22, #0x68]
1007aa918:     	str	xzr, [x22, #0x60]
1007aa91c:     	ldr	x8, [x20]
1007aa920:     	subs	x8, x8, #0x1
1007aa924:     	str	x8, [x20]
1007aa928:     	b.ne	0x1007aad94 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x18b8>
1007aa92c:     	ldr	x8, [x20, #0x8]
1007aa930:     	ldr	x8, [x8, #0x30]
1007aa934:     	mov	x0, x20
1007aa938:     	blr	x8
1007aa93c:     	b	0x1007aad94 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x18b8>
1007aa940:     	ldr	x8, [x20, #0x8]
1007aa944:     	ldr	x8, [x8, #0x30]
1007aa948:     	mov	x0, x20
1007aa94c:     	blr	x8
1007aa950:     	ldr	x8, [x28]
1007aa954:     	subs	x8, x8, #0x1
1007aa958:     	str	x8, [x28]
1007aa95c:     	b.ne	0x1007aa414 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xf38>
1007aa960:     	ldr	x8, [x28, #0x8]
1007aa964:     	ldr	x8, [x8, #0x30]
1007aa968:     	mov	x0, x28
1007aa96c:     	blr	x8
1007aa970:     	cbnz	x26, 0x1007aaa8c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x15b0>
1007aa974:     	ldr	q0, [x22, #0x60]
1007aa978:     	stur	q0, [x29, #-0xa0]
1007aa97c:     	ldr	x8, [x22, #0x70]
1007aa980:     	stur	x8, [x29, #-0x90]
1007aa984:     	stp	xzr, xzr, [x22, #0x68]
1007aa988:     	str	xzr, [x22, #0x60]
1007aa98c:     	ldur	q0, [x29, #-0xa0]
1007aa990:     	stur	q0, [x29, #-0x80]
1007aa994:     	ldur	x8, [x29, #-0x90]
1007aa998:     	stur	x8, [x29, #-0x70]
1007aa99c:     	stp	xzr, xzr, [x29, #-0x98]
1007aa9a0:     	stur	xzr, [x29, #-0xa0]
1007aa9a4:     	ldr	x8, [x25]
1007aa9a8:     	subs	x8, x8, #0x1
1007aa9ac:     	str	x8, [x25]
1007aa9b0:     	b.ne	0x1007aa9c4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x14e8>
1007aa9b4:     	ldr	x8, [x25, #0x8]
1007aa9b8:     	ldr	x8, [x8, #0x30]
1007aa9bc:     	mov	x0, x25
1007aa9c0:     	blr	x8
1007aa9c4:     	ldur	q0, [x29, #-0x80]
1007aa9c8:     	stur	q0, [x29, #-0xa0]
1007aa9cc:     	ldur	x8, [x29, #-0x70]
1007aa9d0:     	stur	x8, [x29, #-0x90]
1007aa9d4:     	mov	w20, #0x4a              ; =74
1007aa9d8:     	b	0x1007aab50 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1674>
1007aa9dc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aa9e0:     	ldr	x1, [x8, #0x990]
1007aa9e4:     	mov	x0, x25
1007aa9e8:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
1007aa9ec:     	cmp	w0, #0x1
1007aa9f0:     	b.eq	0x1007aabc0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x16e4>
1007aa9f4:     	cmn	w0, #0x1
1007aa9f8:     	b.ne	0x1007aac84 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x17a8>
1007aa9fc:     	ldr	q0, [x22, #0x60]
1007aaa00:     	stur	q0, [x29, #-0xa0]
1007aaa04:     	ldr	x8, [x22, #0x70]
1007aaa08:     	stur	x8, [x29, #-0x90]
1007aaa0c:     	stp	xzr, xzr, [x22, #0x68]
1007aaa10:     	str	xzr, [x22, #0x60]
1007aaa14:     	mov	w1, #0x5f               ; =95
1007aaa18:     	b	0x1007ab584 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x20a8>
1007aaa1c:     	ldr	q0, [x22, #0x60]
1007aaa20:     	stur	q0, [x29, #-0xa0]
1007aaa24:     	ldr	x8, [x22, #0x70]
1007aaa28:     	stur	x8, [x29, #-0x90]
1007aaa2c:     	stp	xzr, xzr, [x22, #0x68]
1007aaa30:     	str	xzr, [x22, #0x60]
1007aaa34:     	ldr	x8, [x20]
1007aaa38:     	subs	x8, x8, #0x1
1007aaa3c:     	str	x8, [x20]
1007aaa40:     	b.ne	0x1007aab04 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1628>
1007aaa44:     	ldr	x8, [x20, #0x8]
1007aaa48:     	ldr	x8, [x8, #0x30]
1007aaa4c:     	mov	x0, x20
1007aaa50:     	blr	x8
1007aaa54:     	b	0x1007aab04 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1628>
1007aaa58:     	ldr	x8, [x20, #0x8]
1007aaa5c:     	ldr	x8, [x8, #0x30]
1007aaa60:     	mov	x0, x20
1007aaa64:     	blr	x8
1007aaa68:     	ldr	x8, [x28]
1007aaa6c:     	subs	x8, x8, #0x1
1007aaa70:     	str	x8, [x28]
1007aaa74:     	b.ne	0x1007aa5a0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x10c4>
1007aaa78:     	ldr	x8, [x28, #0x8]
1007aaa7c:     	ldr	x8, [x8, #0x30]
1007aaa80:     	mov	x0, x28
1007aaa84:     	blr	x8
1007aaa88:     	cbz	x26, 0x1007aaaec <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1610>
1007aaa8c:     	ldr	x8, [x25]
1007aaa90:     	subs	x8, x8, #0x1
1007aaa94:     	str	x8, [x25]
1007aaa98:     	b.ne	0x1007aaaac <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x15d0>
1007aaa9c:     	ldr	x8, [x25, #0x8]
1007aaaa0:     	ldr	x8, [x8, #0x30]
1007aaaa4:     	mov	x0, x25
1007aaaa8:     	blr	x8
1007aaaac:     	ldr	x0, [x22, #0x140]
1007aaab0:     	str	x19, [x22, #0x140]
1007aaab4:     	cbz	x0, 0x1007aaad4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x15f8>
1007aaab8:     	ldr	x8, [x0]
1007aaabc:     	subs	x8, x8, #0x1
1007aaac0:     	str	x8, [x0]
1007aaac4:     	b.ne	0x1007aaad4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x15f8>
1007aaac8:     	ldr	x8, [x0, #0x8]
1007aaacc:     	ldr	x8, [x8, #0x30]
1007aaad0:     	blr	x8
1007aaad4:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007aaad8:     	ldr	x20, [x20, #0x388]
1007aaadc:     	mov	x25, x27
1007aaae0:     	ldp	x24, x19, [sp, #0x58]
1007aaae4:     	ldr	x28, [sp, #0x68]
1007aaae8:     	b	0x1007a9e50 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x974>
1007aaaec:     	ldr	q0, [x22, #0x60]
1007aaaf0:     	stur	q0, [x29, #-0xa0]
1007aaaf4:     	ldr	x8, [x22, #0x70]
1007aaaf8:     	stur	x8, [x29, #-0x90]
1007aaafc:     	stp	xzr, xzr, [x22, #0x68]
1007aab00:     	str	xzr, [x22, #0x60]
1007aab04:     	ldur	q0, [x29, #-0xa0]
1007aab08:     	stur	q0, [x29, #-0x80]
1007aab0c:     	ldur	x8, [x29, #-0x90]
1007aab10:     	stur	x8, [x29, #-0x70]
1007aab14:     	stp	xzr, xzr, [x29, #-0x98]
1007aab18:     	stur	xzr, [x29, #-0xa0]
1007aab1c:     	ldr	x8, [x25]
1007aab20:     	subs	x8, x8, #0x1
1007aab24:     	str	x8, [x25]
1007aab28:     	b.ne	0x1007aab3c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1660>
1007aab2c:     	ldr	x8, [x25, #0x8]
1007aab30:     	ldr	x8, [x8, #0x30]
1007aab34:     	mov	x0, x25
1007aab38:     	blr	x8
1007aab3c:     	ldur	q0, [x29, #-0x80]
1007aab40:     	stur	q0, [x29, #-0xa0]
1007aab44:     	ldur	x8, [x29, #-0x70]
1007aab48:     	stur	x8, [x29, #-0x90]
1007aab4c:     	mov	w20, #0x4c              ; =76
1007aab50:     	ldr	x9, [sp, #0x50]
1007aab54:     	ldur	q0, [x29, #-0xa0]
1007aab58:     	str	q0, [sp, #0x90]
1007aab5c:     	ldur	x8, [x29, #-0x90]
1007aab60:     	str	x8, [sp, #0xa0]
1007aab64:     	stp	xzr, xzr, [x29, #-0x98]
1007aab68:     	stur	xzr, [x29, #-0xa0]
1007aab6c:     	ldr	x0, [x22, #0x140]
1007aab70:     	str	x19, [x22, #0x140]
1007aab74:     	cbz	x0, 0x1007aab98 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x16bc>
1007aab78:     	ldr	x8, [x0]
1007aab7c:     	subs	x8, x8, #0x1
1007aab80:     	str	x8, [x0]
1007aab84:     	b.ne	0x1007aab98 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x16bc>
1007aab88:     	ldr	x8, [x0, #0x8]
1007aab8c:     	ldr	x8, [x8, #0x30]
1007aab90:     	blr	x8
1007aab94:     	ldr	x9, [sp, #0x50]
1007aab98:     	mov	x25, #0x0               ; =0
1007aab9c:     	mov	x26, #0x0               ; =0
1007aaba0:     	mov	w21, #0x0               ; =0
1007aaba4:     	ldr	q0, [sp, #0x90]
1007aaba8:     	stur	q0, [x29, #-0xa0]
1007aabac:     	ldr	x8, [sp, #0xa0]
1007aabb0:     	stur	x8, [x29, #-0x90]
1007aabb4:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007aabb8:     	ldr	x28, [x28, #0x388]
1007aabbc:     	b	0x1007a9758 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x27c>
1007aabc0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aabc4:     	ldr	x2, [x8, #0x918]
1007aabc8:     	mov	x0, x22
1007aabcc:     	ldr	x1, [sp, #0x68]
1007aabd0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007aabd4:     	cbz	x0, 0x1007ab514 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2038>
1007aabd8:     	mov	x20, x0
1007aabdc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aabe0:     	ldr	x2, [x8, #0x888]
1007aabe4:     	mov	x0, x22
1007aabe8:     	ldr	x1, [sp, #0x68]
1007aabec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007aabf0:     	cbz	x0, 0x1007ab14c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1c70>
1007aabf4:     	mov	x24, x0
1007aabf8:     	mov	w8, #0x60               ; =96
1007aabfc:     	str	w8, [x23, #0x28]
1007aac00:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aac04:     	ldr	x2, [x8, #0x998]
1007aac08:     	mov	x0, x22
1007aac0c:     	mov	x1, x24
1007aac10:     	mov	x3, x26
1007aac14:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007aac18:     	mov	x27, x0
1007aac1c:     	ldr	x8, [x24]
1007aac20:     	subs	x8, x8, #0x1
1007aac24:     	str	x8, [x24]
1007aac28:     	b.ne	0x1007aac3c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1760>
1007aac2c:     	ldr	x8, [x24, #0x8]
1007aac30:     	ldr	x8, [x8, #0x30]
1007aac34:     	mov	x0, x24
1007aac38:     	blr	x8
1007aac3c:     	cbz	x27, 0x1007ab14c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1c70>
1007aac40:     	mov	w8, #0x60               ; =96
1007aac44:     	str	w8, [x23, #0x28]
1007aac48:     	mov	x0, x22
1007aac4c:     	mov	x1, x20
1007aac50:     	mov	x2, x27
1007aac54:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007aac58:     	mov	x24, x0
1007aac5c:     	ldr	x8, [x20]
1007aac60:     	subs	x8, x8, #0x1
1007aac64:     	str	x8, [x20]
1007aac68:     	b.eq	0x1007ab4e0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2004>
1007aac6c:     	ldr	x8, [x27]
1007aac70:     	subs	x8, x8, #0x1
1007aac74:     	str	x8, [x27]
1007aac78:     	b.eq	0x1007ab500 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2024>
1007aac7c:     	cbnz	x24, 0x1007aa77c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x12a0>
1007aac80:     	b	0x1007ab514 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2038>
1007aac84:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aac88:     	ldr	x2, [x8, #0x918]
1007aac8c:     	mov	x0, x22
1007aac90:     	ldr	x1, [sp, #0x68]
1007aac94:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007aac98:     	cbz	x0, 0x1007ab568 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x208c>
1007aac9c:     	mov	x20, x0
1007aaca0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aaca4:     	ldr	x2, [x8, #0x888]
1007aaca8:     	mov	x0, x22
1007aacac:     	ldr	x1, [sp, #0x68]
1007aacb0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007aacb4:     	cbz	x0, 0x1007ab17c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1ca0>
1007aacb8:     	mov	x24, x0
1007aacbc:     	mov	w8, #0x61               ; =97
1007aacc0:     	str	w8, [x23, #0x28]
1007aacc4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aacc8:     	ldr	x2, [x8, #0x9a0]
1007aaccc:     	mov	x0, x22
1007aacd0:     	mov	x1, x24
1007aacd4:     	mov	x3, x26
1007aacd8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007aacdc:     	mov	x27, x0
1007aace0:     	ldr	x8, [x24]
1007aace4:     	subs	x8, x8, #0x1
1007aace8:     	str	x8, [x24]
1007aacec:     	b.ne	0x1007aad00 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1824>
1007aacf0:     	ldr	x8, [x24, #0x8]
1007aacf4:     	ldr	x8, [x8, #0x30]
1007aacf8:     	mov	x0, x24
1007aacfc:     	blr	x8
1007aad00:     	cbz	x27, 0x1007ab17c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1ca0>
1007aad04:     	mov	w8, #0x61               ; =97
1007aad08:     	str	w8, [x23, #0x28]
1007aad0c:     	mov	x0, x22
1007aad10:     	mov	x1, x20
1007aad14:     	mov	x2, x27
1007aad18:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007aad1c:     	mov	x24, x0
1007aad20:     	ldr	x8, [x20]
1007aad24:     	subs	x8, x8, #0x1
1007aad28:     	str	x8, [x20]
1007aad2c:     	b.eq	0x1007ab534 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2058>
1007aad30:     	ldr	x8, [x27]
1007aad34:     	subs	x8, x8, #0x1
1007aad38:     	str	x8, [x27]
1007aad3c:     	b.eq	0x1007ab554 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2078>
1007aad40:     	cbnz	x24, 0x1007aa77c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x12a0>
1007aad44:     	b	0x1007ab568 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x208c>
1007aad48:     	ldr	x8, [x20, #0x8]
1007aad4c:     	ldr	x8, [x8, #0x30]
1007aad50:     	mov	x0, x20
1007aad54:     	blr	x8
1007aad58:     	ldr	x8, [x25]
1007aad5c:     	subs	x8, x8, #0x1
1007aad60:     	str	x8, [x25]
1007aad64:     	b.ne	0x1007aa6bc <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x11e0>
1007aad68:     	ldr	x8, [x25, #0x8]
1007aad6c:     	ldr	x8, [x8, #0x30]
1007aad70:     	mov	x0, x25
1007aad74:     	blr	x8
1007aad78:     	cbnz	x26, 0x1007ab3fc <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1f20>
1007aad7c:     	ldr	q0, [x22, #0x60]
1007aad80:     	stur	q0, [x29, #-0xa0]
1007aad84:     	ldr	x8, [x22, #0x70]
1007aad88:     	stur	x8, [x29, #-0x90]
1007aad8c:     	stp	xzr, xzr, [x22, #0x68]
1007aad90:     	str	xzr, [x22, #0x60]
1007aad94:     	ldur	q0, [x29, #-0xa0]
1007aad98:     	str	q0, [sp, #0xb0]
1007aad9c:     	ldur	x8, [x29, #-0x90]
1007aada0:     	str	x8, [sp, #0xc0]
1007aada4:     	stp	xzr, xzr, [x29, #-0x98]
1007aada8:     	stur	xzr, [x29, #-0xa0]
1007aadac:     	ldr	x28, [x22, #0x140]
1007aadb0:     	cbz	x28, 0x1007aadc0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x18e4>
1007aadb4:     	ldr	x8, [x28]
1007aadb8:     	add	x8, x8, #0x1
1007aadbc:     	str	x8, [x28]
1007aadc0:     	ldr	x20, [sp, #0xc0]
1007aadc4:     	mov	x0, x23
1007aadc8:     	mov	w1, #0x53               ; =83
1007aadcc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007aadd0:     	cbz	x20, 0x1007aadf8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x191c>
1007aadd4:     	str	x20, [x0, #0x10]
1007aadd8:     	ldr	x8, [x20]
1007aaddc:     	cbnz	x8, 0x1007aadf8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x191c>
1007aade0:     	ldr	x8, [x20, #0x8]
1007aade4:     	ldr	x8, [x8, #0x30]
1007aade8:     	mov	x21, x0
1007aadec:     	mov	x0, x20
1007aadf0:     	blr	x8
1007aadf4:     	mov	x0, x21
1007aadf8:     	str	x0, [sp, #0xc0]
1007aadfc:     	add	x1, sp, #0xb0
1007aae00:     	mov	x0, x22
1007aae04:     	bl	0x1007a68bc <_PUBLISH_CURRENT_EXCEPTION>
1007aae08:     	ldr	x8, [x22, #0x140]
1007aae0c:     	ldr	x1, [x8, #0x8]
1007aae10:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007aae14:     	ldr	x8, [x8, #0x1e8]
1007aae18:     	ldr	x2, [x8]
1007aae1c:     	mov	x0, x22
1007aae20:     	bl	0x1007a69fc <_EXCEPTION_MATCH_BOOL>
1007aae24:     	ldr	x25, [x22, #0x140]
1007aae28:     	cbz	w0, 0x1007aaeb4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x19d8>
1007aae2c:     	ldr	x8, [x25]
1007aae30:     	add	x8, x8, #0x1
1007aae34:     	str	x8, [x25]
1007aae38:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aae3c:     	ldr	x2, [x8, #0x8d8]
1007aae40:     	mov	x0, x22
1007aae44:     	ldr	x1, [sp, #0x68]
1007aae48:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007aae4c:     	cbz	x0, 0x1007ab074 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1b98>
1007aae50:     	mov	x20, x0
1007aae54:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aae58:     	ldr	x21, [x8, #0x948]
1007aae5c:     	mov	x0, x25
1007aae60:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007aae64:     	cbz	x0, 0x1007aaf5c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1a80>
1007aae68:     	mov	x27, x0
1007aae6c:     	mov	w8, #0x55               ; =85
1007aae70:     	str	w8, [x23, #0x28]
1007aae74:     	stp	x21, x0, [x29, #-0x80]
1007aae78:     	sub	x2, x29, #0x80
1007aae7c:     	mov	x0, x22
1007aae80:     	mov	x1, x20
1007aae84:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007aae88:     	mov	x26, x0
1007aae8c:     	ldr	x8, [x20]
1007aae90:     	subs	x8, x8, #0x1
1007aae94:     	str	x8, [x20]
1007aae98:     	b.eq	0x1007ab040 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1b64>
1007aae9c:     	ldr	x8, [x27]
1007aaea0:     	subs	x8, x8, #0x1
1007aaea4:     	str	x8, [x27]
1007aaea8:     	b.eq	0x1007ab060 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1b84>
1007aaeac:     	cbnz	x26, 0x1007ab3b4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1ed8>
1007aaeb0:     	b	0x1007ab074 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1b98>
1007aaeb4:     	ldr	x1, [x25, #0x8]
1007aaeb8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007aaebc:     	ldr	x8, [x8, #0x1b8]
1007aaec0:     	ldr	x2, [x8]
1007aaec4:     	mov	x0, x22
1007aaec8:     	bl	0x1007a69fc <_EXCEPTION_MATCH_BOOL>
1007aaecc:     	ldr	x25, [x22, #0x140]
1007aaed0:     	cbz	w0, 0x1007aaf98 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1abc>
1007aaed4:     	ldr	x8, [x25]
1007aaed8:     	add	x8, x8, #0x1
1007aaedc:     	str	x8, [x25]
1007aaee0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aaee4:     	ldr	x2, [x8, #0x8d8]
1007aaee8:     	mov	x0, x22
1007aaeec:     	ldr	x1, [sp, #0x68]
1007aaef0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007aaef4:     	cbz	x0, 0x1007ab2c0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1de4>
1007aaef8:     	mov	x20, x0
1007aaefc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aaf00:     	ldr	x21, [x8, #0x950]
1007aaf04:     	mov	x0, x25
1007aaf08:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007aaf0c:     	cbz	x0, 0x1007ab0dc <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1c00>
1007aaf10:     	mov	x27, x0
1007aaf14:     	mov	w8, #0x57               ; =87
1007aaf18:     	str	w8, [x23, #0x28]
1007aaf1c:     	stp	x21, x0, [x29, #-0x80]
1007aaf20:     	sub	x2, x29, #0x80
1007aaf24:     	mov	x0, x22
1007aaf28:     	mov	x1, x20
1007aaf2c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007aaf30:     	mov	x26, x0
1007aaf34:     	ldr	x8, [x20]
1007aaf38:     	subs	x8, x8, #0x1
1007aaf3c:     	str	x8, [x20]
1007aaf40:     	b.eq	0x1007ab28c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1db0>
1007aaf44:     	ldr	x8, [x27]
1007aaf48:     	subs	x8, x8, #0x1
1007aaf4c:     	str	x8, [x27]
1007aaf50:     	b.eq	0x1007ab2ac <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1dd0>
1007aaf54:     	cbnz	x26, 0x1007ab3b4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1ed8>
1007aaf58:     	b	0x1007ab2c0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1de4>
1007aaf5c:     	ldr	q0, [x22, #0x60]
1007aaf60:     	stur	q0, [x29, #-0xa0]
1007aaf64:     	ldr	x8, [x22, #0x70]
1007aaf68:     	stur	x8, [x29, #-0x90]
1007aaf6c:     	stp	xzr, xzr, [x22, #0x68]
1007aaf70:     	str	xzr, [x22, #0x60]
1007aaf74:     	ldr	x8, [x20]
1007aaf78:     	subs	x8, x8, #0x1
1007aaf7c:     	str	x8, [x20]
1007aaf80:     	b.ne	0x1007ab08c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1bb0>
1007aaf84:     	ldr	x8, [x20, #0x8]
1007aaf88:     	ldr	x8, [x8, #0x30]
1007aaf8c:     	mov	x0, x20
1007aaf90:     	blr	x8
1007aaf94:     	b	0x1007ab08c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1bb0>
1007aaf98:     	ldr	x1, [x25, #0x8]
1007aaf9c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007aafa0:     	ldr	x8, [x8, #0xe0]
1007aafa4:     	ldr	x2, [x8]
1007aafa8:     	mov	x0, x22
1007aafac:     	bl	0x1007a69fc <_EXCEPTION_MATCH_BOOL>
1007aafb0:     	cbz	w0, 0x1007ab118 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1c3c>
1007aafb4:     	ldr	x25, [x22, #0x140]
1007aafb8:     	ldr	x8, [x25]
1007aafbc:     	add	x8, x8, #0x1
1007aafc0:     	str	x8, [x25]
1007aafc4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aafc8:     	ldr	x2, [x8, #0x8d8]
1007aafcc:     	mov	x0, x22
1007aafd0:     	ldr	x1, [sp, #0x68]
1007aafd4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007aafd8:     	cbz	x0, 0x1007ab40c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1f30>
1007aafdc:     	mov	x20, x0
1007aafe0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007aafe4:     	ldr	x21, [x8, #0x928]
1007aafe8:     	mov	x0, x25
1007aafec:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007aaff0:     	cbz	x0, 0x1007ab328 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1e4c>
1007aaff4:     	mov	x27, x0
1007aaff8:     	mov	w8, #0x59               ; =89
1007aaffc:     	str	w8, [x23, #0x28]
1007ab000:     	stp	x21, x0, [x29, #-0x80]
1007ab004:     	sub	x2, x29, #0x80
1007ab008:     	mov	x0, x22
1007ab00c:     	mov	x1, x20
1007ab010:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007ab014:     	mov	x26, x0
1007ab018:     	ldr	x8, [x20]
1007ab01c:     	subs	x8, x8, #0x1
1007ab020:     	str	x8, [x20]
1007ab024:     	b.eq	0x1007ab380 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1ea4>
1007ab028:     	ldr	x8, [x27]
1007ab02c:     	subs	x8, x8, #0x1
1007ab030:     	str	x8, [x27]
1007ab034:     	b.eq	0x1007ab3a0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1ec4>
1007ab038:     	cbnz	x26, 0x1007ab3b4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1ed8>
1007ab03c:     	b	0x1007ab40c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1f30>
1007ab040:     	ldr	x8, [x20, #0x8]
1007ab044:     	ldr	x8, [x8, #0x30]
1007ab048:     	mov	x0, x20
1007ab04c:     	blr	x8
1007ab050:     	ldr	x8, [x27]
1007ab054:     	subs	x8, x8, #0x1
1007ab058:     	str	x8, [x27]
1007ab05c:     	b.ne	0x1007aaeac <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x19d0>
1007ab060:     	ldr	x8, [x27, #0x8]
1007ab064:     	ldr	x8, [x8, #0x30]
1007ab068:     	mov	x0, x27
1007ab06c:     	blr	x8
1007ab070:     	cbnz	x26, 0x1007ab3b4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1ed8>
1007ab074:     	ldr	q0, [x22, #0x60]
1007ab078:     	stur	q0, [x29, #-0xa0]
1007ab07c:     	ldr	x8, [x22, #0x70]
1007ab080:     	stur	x8, [x29, #-0x90]
1007ab084:     	stp	xzr, xzr, [x22, #0x68]
1007ab088:     	str	xzr, [x22, #0x60]
1007ab08c:     	ldur	q0, [x29, #-0xa0]
1007ab090:     	stur	q0, [x29, #-0x80]
1007ab094:     	ldur	x8, [x29, #-0x90]
1007ab098:     	stur	x8, [x29, #-0x70]
1007ab09c:     	stp	xzr, xzr, [x29, #-0x98]
1007ab0a0:     	stur	xzr, [x29, #-0xa0]
1007ab0a4:     	ldr	x8, [x25]
1007ab0a8:     	subs	x8, x8, #0x1
1007ab0ac:     	str	x8, [x25]
1007ab0b0:     	b.ne	0x1007ab0c4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1be8>
1007ab0b4:     	ldr	x8, [x25, #0x8]
1007ab0b8:     	ldr	x8, [x8, #0x30]
1007ab0bc:     	mov	x0, x25
1007ab0c0:     	blr	x8
1007ab0c4:     	ldur	q0, [x29, #-0x80]
1007ab0c8:     	stur	q0, [x29, #-0xa0]
1007ab0cc:     	ldur	x8, [x29, #-0x70]
1007ab0d0:     	stur	x8, [x29, #-0x90]
1007ab0d4:     	mov	w20, #0x55              ; =85
1007ab0d8:     	b	0x1007ab470 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1f94>
1007ab0dc:     	ldr	q0, [x22, #0x60]
1007ab0e0:     	stur	q0, [x29, #-0xa0]
1007ab0e4:     	ldr	x8, [x22, #0x70]
1007ab0e8:     	stur	x8, [x29, #-0x90]
1007ab0ec:     	stp	xzr, xzr, [x22, #0x68]
1007ab0f0:     	str	xzr, [x22, #0x60]
1007ab0f4:     	ldr	x8, [x20]
1007ab0f8:     	subs	x8, x8, #0x1
1007ab0fc:     	str	x8, [x20]
1007ab100:     	b.ne	0x1007ab2d8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1dfc>
1007ab104:     	ldr	x8, [x20, #0x8]
1007ab108:     	ldr	x8, [x8, #0x30]
1007ab10c:     	mov	x0, x20
1007ab110:     	blr	x8
1007ab114:     	b	0x1007ab2d8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1dfc>
1007ab118:     	sub	x1, x29, #0xa0
1007ab11c:     	mov	x0, x22
1007ab120:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007ab124:     	tbz	w0, #0x0, 0x1007abaa4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x25c8>
1007ab128:     	mov	w20, #0x0               ; =0
1007ab12c:     	ldur	x8, [x29, #-0x90]
1007ab130:     	cbz	x8, 0x1007ab470 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1f94>
1007ab134:     	ldr	x9, [x8, #0x18]
1007ab138:     	cmp	x9, x23
1007ab13c:     	b.ne	0x1007ab470 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1f94>
1007ab140:     	ldr	w8, [x8, #0x24]
1007ab144:     	str	w8, [x23, #0x28]
1007ab148:     	b	0x1007ab470 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1f94>
1007ab14c:     	ldr	q0, [x22, #0x60]
1007ab150:     	stur	q0, [x29, #-0xa0]
1007ab154:     	ldr	x8, [x22, #0x70]
1007ab158:     	stur	x8, [x29, #-0x90]
1007ab15c:     	stp	xzr, xzr, [x22, #0x68]
1007ab160:     	str	xzr, [x22, #0x60]
1007ab164:     	ldr	x8, [x20]
1007ab168:     	subs	x8, x8, #0x1
1007ab16c:     	str	x8, [x20]
1007ab170:     	b.eq	0x1007ab364 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1e88>
1007ab174:     	mov	w1, #0x60               ; =96
1007ab178:     	b	0x1007ab584 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x20a8>
1007ab17c:     	ldr	q0, [x22, #0x60]
1007ab180:     	stur	q0, [x29, #-0xa0]
1007ab184:     	ldr	x8, [x22, #0x70]
1007ab188:     	stur	x8, [x29, #-0x90]
1007ab18c:     	stp	xzr, xzr, [x22, #0x68]
1007ab190:     	str	xzr, [x22, #0x60]
1007ab194:     	ldr	x8, [x20]
1007ab198:     	subs	x8, x8, #0x1
1007ab19c:     	str	x8, [x20]
1007ab1a0:     	b.ne	0x1007ab580 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x20a4>
1007ab1a4:     	ldr	x8, [x20, #0x8]
1007ab1a8:     	ldr	x8, [x8, #0x30]
1007ab1ac:     	mov	x0, x20
1007ab1b0:     	blr	x8
1007ab1b4:     	b	0x1007ab580 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x20a4>
1007ab1b8:     	sub	x1, x29, #0xa0
1007ab1bc:     	add	x2, sp, #0xb0
1007ab1c0:     	mov	x0, x22
1007ab1c4:     	bl	0x10249d654 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post.cold.2>
1007ab1c8:     	b	0x1007ab1dc <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1d00>
1007ab1cc:     	sub	x1, x29, #0xa0
1007ab1d0:     	add	x2, sp, #0xb0
1007ab1d4:     	mov	x0, x22
1007ab1d8:     	bl	0x10249d5e4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post.cold.1>
1007ab1dc:     	ldr	x26, [sp, #0xb0]
1007ab1e0:     	ldr	x9, [sp, #0x50]
1007ab1e4:     	ldur	q0, [x29, #-0xa0]
1007ab1e8:     	str	q0, [sp, #0xb0]
1007ab1ec:     	ldur	x8, [x29, #-0x90]
1007ab1f0:     	str	x8, [sp, #0xc0]
1007ab1f4:     	stp	xzr, xzr, [x29, #-0x98]
1007ab1f8:     	stur	xzr, [x29, #-0xa0]
1007ab1fc:     	ldr	x8, [x20]
1007ab200:     	subs	x8, x8, #0x1
1007ab204:     	str	x8, [x20]
1007ab208:     	mov	x0, x26
1007ab20c:     	b.ne	0x1007ab228 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1d4c>
1007ab210:     	ldr	x8, [x20, #0x8]
1007ab214:     	ldr	x8, [x8, #0x30]
1007ab218:     	mov	x0, x20
1007ab21c:     	blr	x8
1007ab220:     	ldr	x9, [sp, #0x50]
1007ab224:     	mov	x0, x26
1007ab228:     	ldr	q0, [sp, #0xb0]
1007ab22c:     	stur	q0, [x29, #-0x80]
1007ab230:     	ldr	x8, [sp, #0xc0]
1007ab234:     	stur	x8, [x29, #-0x70]
1007ab238:     	stp	xzr, xzr, [x29, #-0x98]
1007ab23c:     	stur	xzr, [x29, #-0xa0]
1007ab240:     	cbz	x9, 0x1007ab268 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1d8c>
1007ab244:     	ldr	x8, [x9]
1007ab248:     	subs	x8, x8, #0x1
1007ab24c:     	str	x8, [x9]
1007ab250:     	b.ne	0x1007ab268 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1d8c>
1007ab254:     	ldr	x8, [x9, #0x8]
1007ab258:     	ldr	x8, [x8, #0x30]
1007ab25c:     	mov	x0, x9
1007ab260:     	blr	x8
1007ab264:     	mov	x0, x26
1007ab268:     	cbz	x0, 0x1007a9b4c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x670>
1007ab26c:     	ldr	x8, [x0]
1007ab270:     	subs	x8, x8, #0x1
1007ab274:     	str	x8, [x0]
1007ab278:     	b.ne	0x1007a9b4c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x670>
1007ab27c:     	ldr	x8, [x0, #0x8]
1007ab280:     	ldr	x8, [x8, #0x30]
1007ab284:     	blr	x8
1007ab288:     	b	0x1007a9b4c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x670>
1007ab28c:     	ldr	x8, [x20, #0x8]
1007ab290:     	ldr	x8, [x8, #0x30]
1007ab294:     	mov	x0, x20
1007ab298:     	blr	x8
1007ab29c:     	ldr	x8, [x27]
1007ab2a0:     	subs	x8, x8, #0x1
1007ab2a4:     	str	x8, [x27]
1007ab2a8:     	b.ne	0x1007aaf54 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1a78>
1007ab2ac:     	ldr	x8, [x27, #0x8]
1007ab2b0:     	ldr	x8, [x8, #0x30]
1007ab2b4:     	mov	x0, x27
1007ab2b8:     	blr	x8
1007ab2bc:     	cbnz	x26, 0x1007ab3b4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1ed8>
1007ab2c0:     	ldr	q0, [x22, #0x60]
1007ab2c4:     	stur	q0, [x29, #-0xa0]
1007ab2c8:     	ldr	x8, [x22, #0x70]
1007ab2cc:     	stur	x8, [x29, #-0x90]
1007ab2d0:     	stp	xzr, xzr, [x22, #0x68]
1007ab2d4:     	str	xzr, [x22, #0x60]
1007ab2d8:     	ldur	q0, [x29, #-0xa0]
1007ab2dc:     	stur	q0, [x29, #-0x80]
1007ab2e0:     	ldur	x8, [x29, #-0x90]
1007ab2e4:     	stur	x8, [x29, #-0x70]
1007ab2e8:     	stp	xzr, xzr, [x29, #-0x98]
1007ab2ec:     	stur	xzr, [x29, #-0xa0]
1007ab2f0:     	ldr	x8, [x25]
1007ab2f4:     	subs	x8, x8, #0x1
1007ab2f8:     	str	x8, [x25]
1007ab2fc:     	b.ne	0x1007ab310 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1e34>
1007ab300:     	ldr	x8, [x25, #0x8]
1007ab304:     	ldr	x8, [x8, #0x30]
1007ab308:     	mov	x0, x25
1007ab30c:     	blr	x8
1007ab310:     	ldur	q0, [x29, #-0x80]
1007ab314:     	stur	q0, [x29, #-0xa0]
1007ab318:     	ldur	x8, [x29, #-0x70]
1007ab31c:     	stur	x8, [x29, #-0x90]
1007ab320:     	mov	w20, #0x57              ; =87
1007ab324:     	b	0x1007ab470 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1f94>
1007ab328:     	ldr	q0, [x22, #0x60]
1007ab32c:     	stur	q0, [x29, #-0xa0]
1007ab330:     	ldr	x8, [x22, #0x70]
1007ab334:     	stur	x8, [x29, #-0x90]
1007ab338:     	stp	xzr, xzr, [x22, #0x68]
1007ab33c:     	str	xzr, [x22, #0x60]
1007ab340:     	ldr	x8, [x20]
1007ab344:     	subs	x8, x8, #0x1
1007ab348:     	str	x8, [x20]
1007ab34c:     	b.ne	0x1007ab424 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1f48>
1007ab350:     	ldr	x8, [x20, #0x8]
1007ab354:     	ldr	x8, [x8, #0x30]
1007ab358:     	mov	x0, x20
1007ab35c:     	blr	x8
1007ab360:     	b	0x1007ab424 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1f48>
1007ab364:     	ldr	x8, [x20, #0x8]
1007ab368:     	ldr	x8, [x8, #0x30]
1007ab36c:     	mov	x0, x20
1007ab370:     	blr	x8
1007ab374:     	mov	w1, #0x60               ; =96
1007ab378:     	b	0x1007ab584 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x20a8>
1007ab37c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1007ab380:     	ldr	x8, [x20, #0x8]
1007ab384:     	ldr	x8, [x8, #0x30]
1007ab388:     	mov	x0, x20
1007ab38c:     	blr	x8
1007ab390:     	ldr	x8, [x27]
1007ab394:     	subs	x8, x8, #0x1
1007ab398:     	str	x8, [x27]
1007ab39c:     	b.ne	0x1007ab038 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1b5c>
1007ab3a0:     	ldr	x8, [x27, #0x8]
1007ab3a4:     	ldr	x8, [x8, #0x30]
1007ab3a8:     	mov	x0, x27
1007ab3ac:     	blr	x8
1007ab3b0:     	cbz	x26, 0x1007ab40c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1f30>
1007ab3b4:     	ldr	x8, [x25]
1007ab3b8:     	subs	x8, x8, #0x1
1007ab3bc:     	str	x8, [x25]
1007ab3c0:     	b.ne	0x1007ab3d4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1ef8>
1007ab3c4:     	ldr	x8, [x25, #0x8]
1007ab3c8:     	ldr	x8, [x8, #0x30]
1007ab3cc:     	mov	x0, x25
1007ab3d0:     	blr	x8
1007ab3d4:     	ldr	x0, [x22, #0x140]
1007ab3d8:     	str	x28, [x22, #0x140]
1007ab3dc:     	cbz	x0, 0x1007ab3fc <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1f20>
1007ab3e0:     	ldr	x8, [x0]
1007ab3e4:     	subs	x8, x8, #0x1
1007ab3e8:     	str	x8, [x0]
1007ab3ec:     	b.ne	0x1007ab3fc <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1f20>
1007ab3f0:     	ldr	x8, [x0, #0x8]
1007ab3f4:     	ldr	x8, [x8, #0x30]
1007ab3f8:     	blr	x8
1007ab3fc:     	mov	x25, #0x0               ; =0
1007ab400:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ab404:     	ldr	x20, [x20, #0x388]
1007ab408:     	b	0x1007aaae0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1604>
1007ab40c:     	ldr	q0, [x22, #0x60]
1007ab410:     	stur	q0, [x29, #-0xa0]
1007ab414:     	ldr	x8, [x22, #0x70]
1007ab418:     	stur	x8, [x29, #-0x90]
1007ab41c:     	stp	xzr, xzr, [x22, #0x68]
1007ab420:     	str	xzr, [x22, #0x60]
1007ab424:     	ldur	q0, [x29, #-0xa0]
1007ab428:     	stur	q0, [x29, #-0x80]
1007ab42c:     	ldur	x8, [x29, #-0x90]
1007ab430:     	stur	x8, [x29, #-0x70]
1007ab434:     	stp	xzr, xzr, [x29, #-0x98]
1007ab438:     	stur	xzr, [x29, #-0xa0]
1007ab43c:     	ldr	x8, [x25]
1007ab440:     	subs	x8, x8, #0x1
1007ab444:     	str	x8, [x25]
1007ab448:     	b.ne	0x1007ab45c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1f80>
1007ab44c:     	ldr	x8, [x25, #0x8]
1007ab450:     	ldr	x8, [x8, #0x30]
1007ab454:     	mov	x0, x25
1007ab458:     	blr	x8
1007ab45c:     	ldur	q0, [x29, #-0x80]
1007ab460:     	stur	q0, [x29, #-0xa0]
1007ab464:     	ldur	x8, [x29, #-0x70]
1007ab468:     	stur	x8, [x29, #-0x90]
1007ab46c:     	mov	w20, #0x59              ; =89
1007ab470:     	ldur	q0, [x29, #-0xa0]
1007ab474:     	str	q0, [sp, #0x90]
1007ab478:     	ldur	x8, [x29, #-0x90]
1007ab47c:     	str	x8, [sp, #0xa0]
1007ab480:     	stp	xzr, xzr, [x29, #-0x98]
1007ab484:     	stur	xzr, [x29, #-0xa0]
1007ab488:     	ldr	x0, [x22, #0x140]
1007ab48c:     	str	x28, [x22, #0x140]
1007ab490:     	cbz	x0, 0x1007ab4b0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1fd4>
1007ab494:     	ldr	x8, [x0]
1007ab498:     	subs	x8, x8, #0x1
1007ab49c:     	str	x8, [x0]
1007ab4a0:     	b.ne	0x1007ab4b0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1fd4>
1007ab4a4:     	ldr	x8, [x0, #0x8]
1007ab4a8:     	ldr	x8, [x8, #0x30]
1007ab4ac:     	blr	x8
1007ab4b0:     	mov	x25, #0x0               ; =0
1007ab4b4:     	mov	x26, #0x0               ; =0
1007ab4b8:     	mov	x27, #0x0               ; =0
1007ab4bc:     	mov	w21, #0x0               ; =0
1007ab4c0:     	ldr	q0, [sp, #0x90]
1007ab4c4:     	stur	q0, [x29, #-0xa0]
1007ab4c8:     	ldr	x8, [sp, #0xa0]
1007ab4cc:     	stur	x8, [x29, #-0x90]
1007ab4d0:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ab4d4:     	ldr	x28, [x28, #0x388]
1007ab4d8:     	ldr	x9, [sp, #0x50]
1007ab4dc:     	b	0x1007a9758 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x27c>
1007ab4e0:     	ldr	x8, [x20, #0x8]
1007ab4e4:     	ldr	x8, [x8, #0x30]
1007ab4e8:     	mov	x0, x20
1007ab4ec:     	blr	x8
1007ab4f0:     	ldr	x8, [x27]
1007ab4f4:     	subs	x8, x8, #0x1
1007ab4f8:     	str	x8, [x27]
1007ab4fc:     	b.ne	0x1007aac7c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x17a0>
1007ab500:     	ldr	x8, [x27, #0x8]
1007ab504:     	ldr	x8, [x8, #0x30]
1007ab508:     	mov	x0, x27
1007ab50c:     	blr	x8
1007ab510:     	cbnz	x24, 0x1007aa77c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x12a0>
1007ab514:     	ldr	q0, [x22, #0x60]
1007ab518:     	stur	q0, [x29, #-0xa0]
1007ab51c:     	ldr	x8, [x22, #0x70]
1007ab520:     	stur	x8, [x29, #-0x90]
1007ab524:     	stp	xzr, xzr, [x22, #0x68]
1007ab528:     	str	xzr, [x22, #0x60]
1007ab52c:     	mov	w1, #0x60               ; =96
1007ab530:     	b	0x1007ab584 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x20a8>
1007ab534:     	ldr	x8, [x20, #0x8]
1007ab538:     	ldr	x8, [x8, #0x30]
1007ab53c:     	mov	x0, x20
1007ab540:     	blr	x8
1007ab544:     	ldr	x8, [x27]
1007ab548:     	subs	x8, x8, #0x1
1007ab54c:     	str	x8, [x27]
1007ab550:     	b.ne	0x1007aad40 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1864>
1007ab554:     	ldr	x8, [x27, #0x8]
1007ab558:     	ldr	x8, [x8, #0x30]
1007ab55c:     	mov	x0, x27
1007ab560:     	blr	x8
1007ab564:     	cbnz	x24, 0x1007aa77c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x12a0>
1007ab568:     	ldr	q0, [x22, #0x60]
1007ab56c:     	stur	q0, [x29, #-0xa0]
1007ab570:     	ldr	x8, [x22, #0x70]
1007ab574:     	stur	x8, [x29, #-0x90]
1007ab578:     	stp	xzr, xzr, [x22, #0x68]
1007ab57c:     	str	xzr, [x22, #0x60]
1007ab580:     	mov	w1, #0x61               ; =97
1007ab584:     	ldur	q0, [x29, #-0xa0]
1007ab588:     	str	q0, [sp, #0xb0]
1007ab58c:     	ldur	x8, [x29, #-0x90]
1007ab590:     	str	x8, [sp, #0xc0]
1007ab594:     	stp	xzr, xzr, [x29, #-0x98]
1007ab598:     	stur	xzr, [x29, #-0xa0]
1007ab59c:     	ldr	x19, [x22, #0x140]
1007ab5a0:     	cbz	x19, 0x1007ab5b0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x20d4>
1007ab5a4:     	ldr	x8, [x19]
1007ab5a8:     	add	x8, x8, #0x1
1007ab5ac:     	str	x8, [x19]
1007ab5b0:     	ldr	x20, [sp, #0xc0]
1007ab5b4:     	mov	x0, x23
1007ab5b8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007ab5bc:     	mov	x24, x0
1007ab5c0:     	cbz	x20, 0x1007ab5e0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2104>
1007ab5c4:     	str	x20, [x24, #0x10]
1007ab5c8:     	ldr	x8, [x20]
1007ab5cc:     	cbnz	x8, 0x1007ab5e0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2104>
1007ab5d0:     	ldr	x8, [x20, #0x8]
1007ab5d4:     	ldr	x8, [x8, #0x30]
1007ab5d8:     	mov	x0, x20
1007ab5dc:     	blr	x8
1007ab5e0:     	str	x24, [sp, #0xc0]
1007ab5e4:     	add	x1, sp, #0xb0
1007ab5e8:     	mov	x0, x22
1007ab5ec:     	bl	0x1007a68bc <_PUBLISH_CURRENT_EXCEPTION>
1007ab5f0:     	ldr	x8, [x22, #0x140]
1007ab5f4:     	ldr	x1, [x8, #0x8]
1007ab5f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ab5fc:     	ldr	x8, [x8, #0x1e8]
1007ab600:     	ldr	x2, [x8]
1007ab604:     	mov	x0, x22
1007ab608:     	bl	0x1007a69fc <_EXCEPTION_MATCH_BOOL>
1007ab60c:     	ldr	x20, [x22, #0x140]
1007ab610:     	cbz	w0, 0x1007ab69c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x21c0>
1007ab614:     	ldr	x8, [x20]
1007ab618:     	add	x8, x8, #0x1
1007ab61c:     	str	x8, [x20]
1007ab620:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007ab624:     	ldr	x2, [x8, #0x8d8]
1007ab628:     	mov	x0, x22
1007ab62c:     	ldr	x1, [sp, #0x68]
1007ab630:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007ab634:     	cbz	x0, 0x1007ab7e8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x230c>
1007ab638:     	mov	x27, x0
1007ab63c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007ab640:     	ldr	x21, [x8, #0x948]
1007ab644:     	mov	x0, x20
1007ab648:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007ab64c:     	cbz	x0, 0x1007ab744 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2268>
1007ab650:     	mov	x28, x0
1007ab654:     	mov	w8, #0x63               ; =99
1007ab658:     	str	w8, [x23, #0x28]
1007ab65c:     	stp	x21, x0, [x29, #-0x80]
1007ab660:     	sub	x2, x29, #0x80
1007ab664:     	mov	x0, x22
1007ab668:     	mov	x1, x27
1007ab66c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007ab670:     	mov	x24, x0
1007ab674:     	ldr	x8, [x27]
1007ab678:     	subs	x8, x8, #0x1
1007ab67c:     	str	x8, [x27]
1007ab680:     	b.eq	0x1007ab7b4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x22d8>
1007ab684:     	ldr	x8, [x28]
1007ab688:     	subs	x8, x8, #0x1
1007ab68c:     	str	x8, [x28]
1007ab690:     	b.eq	0x1007ab7d4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x22f8>
1007ab694:     	cbnz	x24, 0x1007ab8c0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x23e4>
1007ab698:     	b	0x1007ab7e8 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x230c>
1007ab69c:     	ldr	x1, [x20, #0x8]
1007ab6a0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ab6a4:     	ldr	x8, [x8, #0xe0]
1007ab6a8:     	ldr	x2, [x8]
1007ab6ac:     	mov	x0, x22
1007ab6b0:     	bl	0x1007a69fc <_EXCEPTION_MATCH_BOOL>
1007ab6b4:     	cbz	w0, 0x1007ab780 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x22a4>
1007ab6b8:     	ldr	x20, [x22, #0x140]
1007ab6bc:     	ldr	x8, [x20]
1007ab6c0:     	add	x8, x8, #0x1
1007ab6c4:     	str	x8, [x20]
1007ab6c8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007ab6cc:     	ldr	x2, [x8, #0x8d8]
1007ab6d0:     	mov	x0, x22
1007ab6d4:     	ldr	x1, [sp, #0x68]
1007ab6d8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007ab6dc:     	cbz	x0, 0x1007ab90c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2430>
1007ab6e0:     	mov	x27, x0
1007ab6e4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007ab6e8:     	ldr	x21, [x8, #0x928]
1007ab6ec:     	mov	x0, x20
1007ab6f0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007ab6f4:     	cbz	x0, 0x1007ab850 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2374>
1007ab6f8:     	mov	x28, x0
1007ab6fc:     	mov	w8, #0x65               ; =101
1007ab700:     	str	w8, [x23, #0x28]
1007ab704:     	stp	x21, x0, [x29, #-0x80]
1007ab708:     	sub	x2, x29, #0x80
1007ab70c:     	mov	x0, x22
1007ab710:     	mov	x1, x27
1007ab714:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007ab718:     	mov	x24, x0
1007ab71c:     	ldr	x8, [x27]
1007ab720:     	subs	x8, x8, #0x1
1007ab724:     	str	x8, [x27]
1007ab728:     	b.eq	0x1007ab88c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x23b0>
1007ab72c:     	ldr	x8, [x28]
1007ab730:     	subs	x8, x8, #0x1
1007ab734:     	str	x8, [x28]
1007ab738:     	b.eq	0x1007ab8ac <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x23d0>
1007ab73c:     	cbnz	x24, 0x1007ab8c0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x23e4>
1007ab740:     	b	0x1007ab90c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2430>
1007ab744:     	ldr	q0, [x22, #0x60]
1007ab748:     	stur	q0, [x29, #-0xa0]
1007ab74c:     	ldr	x8, [x22, #0x70]
1007ab750:     	stur	x8, [x29, #-0x90]
1007ab754:     	stp	xzr, xzr, [x22, #0x68]
1007ab758:     	str	xzr, [x22, #0x60]
1007ab75c:     	ldr	x8, [x27]
1007ab760:     	subs	x8, x8, #0x1
1007ab764:     	str	x8, [x27]
1007ab768:     	b.ne	0x1007ab800 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2324>
1007ab76c:     	ldr	x8, [x27, #0x8]
1007ab770:     	ldr	x8, [x8, #0x30]
1007ab774:     	mov	x0, x27
1007ab778:     	blr	x8
1007ab77c:     	b	0x1007ab800 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2324>
1007ab780:     	sub	x1, x29, #0xa0
1007ab784:     	mov	x0, x22
1007ab788:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007ab78c:     	tbz	w0, #0x0, 0x1007abab4 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x25d8>
1007ab790:     	mov	w20, #0x0               ; =0
1007ab794:     	ldur	x8, [x29, #-0x90]
1007ab798:     	cbz	x8, 0x1007ab970 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2494>
1007ab79c:     	ldr	x9, [x8, #0x18]
1007ab7a0:     	cmp	x9, x23
1007ab7a4:     	b.ne	0x1007ab970 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2494>
1007ab7a8:     	ldr	w8, [x8, #0x24]
1007ab7ac:     	str	w8, [x23, #0x28]
1007ab7b0:     	b	0x1007ab970 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2494>
1007ab7b4:     	ldr	x8, [x27, #0x8]
1007ab7b8:     	ldr	x8, [x8, #0x30]
1007ab7bc:     	mov	x0, x27
1007ab7c0:     	blr	x8
1007ab7c4:     	ldr	x8, [x28]
1007ab7c8:     	subs	x8, x8, #0x1
1007ab7cc:     	str	x8, [x28]
1007ab7d0:     	b.ne	0x1007ab694 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x21b8>
1007ab7d4:     	ldr	x8, [x28, #0x8]
1007ab7d8:     	ldr	x8, [x8, #0x30]
1007ab7dc:     	mov	x0, x28
1007ab7e0:     	blr	x8
1007ab7e4:     	cbnz	x24, 0x1007ab8c0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x23e4>
1007ab7e8:     	ldr	q0, [x22, #0x60]
1007ab7ec:     	stur	q0, [x29, #-0xa0]
1007ab7f0:     	ldr	x8, [x22, #0x70]
1007ab7f4:     	stur	x8, [x29, #-0x90]
1007ab7f8:     	stp	xzr, xzr, [x22, #0x68]
1007ab7fc:     	str	xzr, [x22, #0x60]
1007ab800:     	ldur	q0, [x29, #-0xa0]
1007ab804:     	stur	q0, [x29, #-0x80]
1007ab808:     	ldur	x8, [x29, #-0x90]
1007ab80c:     	stur	x8, [x29, #-0x70]
1007ab810:     	stp	xzr, xzr, [x29, #-0x98]
1007ab814:     	stur	xzr, [x29, #-0xa0]
1007ab818:     	ldr	x8, [x20]
1007ab81c:     	subs	x8, x8, #0x1
1007ab820:     	str	x8, [x20]
1007ab824:     	b.ne	0x1007ab838 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x235c>
1007ab828:     	ldr	x8, [x20, #0x8]
1007ab82c:     	ldr	x8, [x8, #0x30]
1007ab830:     	mov	x0, x20
1007ab834:     	blr	x8
1007ab838:     	ldur	q0, [x29, #-0x80]
1007ab83c:     	stur	q0, [x29, #-0xa0]
1007ab840:     	ldur	x8, [x29, #-0x70]
1007ab844:     	stur	x8, [x29, #-0x90]
1007ab848:     	mov	w20, #0x63              ; =99
1007ab84c:     	b	0x1007ab970 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2494>
1007ab850:     	ldr	q0, [x22, #0x60]
1007ab854:     	stur	q0, [x29, #-0xa0]
1007ab858:     	ldr	x8, [x22, #0x70]
1007ab85c:     	stur	x8, [x29, #-0x90]
1007ab860:     	stp	xzr, xzr, [x22, #0x68]
1007ab864:     	str	xzr, [x22, #0x60]
1007ab868:     	ldr	x8, [x27]
1007ab86c:     	subs	x8, x8, #0x1
1007ab870:     	str	x8, [x27]
1007ab874:     	b.ne	0x1007ab924 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2448>
1007ab878:     	ldr	x8, [x27, #0x8]
1007ab87c:     	ldr	x8, [x8, #0x30]
1007ab880:     	mov	x0, x27
1007ab884:     	blr	x8
1007ab888:     	b	0x1007ab924 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2448>
1007ab88c:     	ldr	x8, [x27, #0x8]
1007ab890:     	ldr	x8, [x8, #0x30]
1007ab894:     	mov	x0, x27
1007ab898:     	blr	x8
1007ab89c:     	ldr	x8, [x28]
1007ab8a0:     	subs	x8, x8, #0x1
1007ab8a4:     	str	x8, [x28]
1007ab8a8:     	b.ne	0x1007ab73c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2260>
1007ab8ac:     	ldr	x8, [x28, #0x8]
1007ab8b0:     	ldr	x8, [x8, #0x30]
1007ab8b4:     	mov	x0, x28
1007ab8b8:     	blr	x8
1007ab8bc:     	cbz	x24, 0x1007ab90c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2430>
1007ab8c0:     	ldr	x8, [x20]
1007ab8c4:     	subs	x8, x8, #0x1
1007ab8c8:     	str	x8, [x20]
1007ab8cc:     	b.ne	0x1007ab8e0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2404>
1007ab8d0:     	ldr	x8, [x20, #0x8]
1007ab8d4:     	ldr	x8, [x8, #0x30]
1007ab8d8:     	mov	x0, x20
1007ab8dc:     	blr	x8
1007ab8e0:     	ldr	x0, [x22, #0x140]
1007ab8e4:     	str	x19, [x22, #0x140]
1007ab8e8:     	cbz	x0, 0x1007aa77c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x12a0>
1007ab8ec:     	ldr	x8, [x0]
1007ab8f0:     	subs	x8, x8, #0x1
1007ab8f4:     	str	x8, [x0]
1007ab8f8:     	b.ne	0x1007aa77c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x12a0>
1007ab8fc:     	ldr	x8, [x0, #0x8]
1007ab900:     	ldr	x8, [x8, #0x30]
1007ab904:     	blr	x8
1007ab908:     	b	0x1007aa77c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x12a0>
1007ab90c:     	ldr	q0, [x22, #0x60]
1007ab910:     	stur	q0, [x29, #-0xa0]
1007ab914:     	ldr	x8, [x22, #0x70]
1007ab918:     	stur	x8, [x29, #-0x90]
1007ab91c:     	stp	xzr, xzr, [x22, #0x68]
1007ab920:     	str	xzr, [x22, #0x60]
1007ab924:     	ldur	q0, [x29, #-0xa0]
1007ab928:     	stur	q0, [x29, #-0x80]
1007ab92c:     	ldur	x8, [x29, #-0x90]
1007ab930:     	stur	x8, [x29, #-0x70]
1007ab934:     	stp	xzr, xzr, [x29, #-0x98]
1007ab938:     	stur	xzr, [x29, #-0xa0]
1007ab93c:     	ldr	x8, [x20]
1007ab940:     	subs	x8, x8, #0x1
1007ab944:     	str	x8, [x20]
1007ab948:     	b.ne	0x1007ab95c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2480>
1007ab94c:     	ldr	x8, [x20, #0x8]
1007ab950:     	ldr	x8, [x8, #0x30]
1007ab954:     	mov	x0, x20
1007ab958:     	blr	x8
1007ab95c:     	ldur	q0, [x29, #-0x80]
1007ab960:     	stur	q0, [x29, #-0xa0]
1007ab964:     	ldur	x8, [x29, #-0x70]
1007ab968:     	stur	x8, [x29, #-0x90]
1007ab96c:     	mov	w20, #0x65              ; =101
1007ab970:     	ldur	q0, [x29, #-0xa0]
1007ab974:     	str	q0, [sp, #0x90]
1007ab978:     	ldur	x8, [x29, #-0x90]
1007ab97c:     	str	x8, [sp, #0xa0]
1007ab980:     	stp	xzr, xzr, [x29, #-0x98]
1007ab984:     	stur	xzr, [x29, #-0xa0]
1007ab988:     	ldr	x0, [x22, #0x140]
1007ab98c:     	str	x19, [x22, #0x140]
1007ab990:     	cbz	x0, 0x1007ab9b0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x24d4>
1007ab994:     	ldr	x8, [x0]
1007ab998:     	subs	x8, x8, #0x1
1007ab99c:     	str	x8, [x0]
1007ab9a0:     	b.ne	0x1007ab9b0 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x24d4>
1007ab9a4:     	ldr	x8, [x0, #0x8]
1007ab9a8:     	ldr	x8, [x8, #0x30]
1007ab9ac:     	blr	x8
1007ab9b0:     	mov	x27, #0x0               ; =0
1007ab9b4:     	mov	x28, #0x0               ; =0
1007ab9b8:     	mov	x9, #0x0                ; =0
1007ab9bc:     	ldr	q0, [sp, #0x90]
1007ab9c0:     	stur	q0, [x29, #-0xa0]
1007ab9c4:     	ldr	x8, [sp, #0xa0]
1007ab9c8:     	stur	x8, [x29, #-0x90]
1007ab9cc:     	mov	w21, #0x1               ; =1
1007ab9d0:     	b	0x1007a9758 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x27c>
1007ab9d4:     	add	x2, sp, #0xb0
1007ab9d8:     	mov	x0, x22
1007ab9dc:     	bl	0x10249d6bc <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post.cold.3>
1007ab9e0:     	ldr	x26, [sp, #0xb0]
1007ab9e4:     	b	0x1007aa420 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0xf44>
1007ab9e8:     	add	x2, sp, #0xb0
1007ab9ec:     	mov	x0, x22
1007ab9f0:     	bl	0x10249d724 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post.cold.4>
1007ab9f4:     	ldr	x25, [sp, #0xb0]
1007ab9f8:     	ldur	q0, [x29, #-0xa0]
1007ab9fc:     	str	q0, [sp, #0xb0]
1007aba00:     	ldur	x8, [x29, #-0x90]
1007aba04:     	str	x8, [sp, #0xc0]
1007aba08:     	stp	xzr, xzr, [x29, #-0x98]
1007aba0c:     	stur	xzr, [x29, #-0xa0]
1007aba10:     	ldr	x8, [x20]
1007aba14:     	subs	x8, x8, #0x1
1007aba18:     	str	x8, [x20]
1007aba1c:     	b.ne	0x1007aba30 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2554>
1007aba20:     	ldr	x8, [x20, #0x8]
1007aba24:     	ldr	x8, [x8, #0x30]
1007aba28:     	mov	x0, x20
1007aba2c:     	blr	x8
1007aba30:     	ldr	q0, [sp, #0xb0]
1007aba34:     	stur	q0, [x29, #-0x80]
1007aba38:     	ldr	x8, [sp, #0xc0]
1007aba3c:     	stur	x8, [x29, #-0x70]
1007aba40:     	stp	xzr, xzr, [x29, #-0x98]
1007aba44:     	stur	xzr, [x29, #-0xa0]
1007aba48:     	cbz	x26, 0x1007aba6c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2590>
1007aba4c:     	ldr	x8, [x26]
1007aba50:     	subs	x8, x8, #0x1
1007aba54:     	str	x8, [x26]
1007aba58:     	b.ne	0x1007aba6c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2590>
1007aba5c:     	ldr	x8, [x26, #0x8]
1007aba60:     	ldr	x8, [x8, #0x30]
1007aba64:     	mov	x0, x26
1007aba68:     	blr	x8
1007aba6c:     	cbz	x25, 0x1007a9d60 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x884>
1007aba70:     	ldr	x8, [x25]
1007aba74:     	subs	x8, x8, #0x1
1007aba78:     	str	x8, [x25]
1007aba7c:     	b.ne	0x1007a9d60 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x884>
1007aba80:     	ldr	x8, [x25, #0x8]
1007aba84:     	ldr	x8, [x8, #0x30]
1007aba88:     	mov	x0, x25
1007aba8c:     	blr	x8
1007aba90:     	b	0x1007a9d60 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x884>
1007aba94:     	mov	w20, #0x44              ; =68
1007aba98:     	ldur	x8, [x29, #-0x90]
1007aba9c:     	cbnz	x8, 0x1007aa8ec <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1410>
1007abaa0:     	b	0x1007aab50 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1674>
1007abaa4:     	mov	w20, #0x52              ; =82
1007abaa8:     	ldur	x8, [x29, #-0x90]
1007abaac:     	cbnz	x8, 0x1007ab134 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1c58>
1007abab0:     	b	0x1007ab470 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x1f94>
1007abab4:     	mov	w20, #0x5e              ; =94
1007abab8:     	ldur	x8, [x29, #-0x90]
1007ababc:     	cbnz	x8, 0x1007ab79c <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x22c0>
1007abac0:     	b	0x1007ab970 <_impl_backend$services$cli_provider_route_service$$$function__7_handle_post+0x2494>

