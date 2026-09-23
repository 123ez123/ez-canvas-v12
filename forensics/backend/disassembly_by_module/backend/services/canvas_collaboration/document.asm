; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_collaboration.document
; NOT original source code.

00000001006a1400 <_impl_backend$services$canvas_collaboration$document$$$function__1_require>:
1006a1400:     	sub	sp, sp, #0xc0
1006a1404:     	stp	x28, x27, [sp, #0x60]
1006a1408:     	stp	x26, x25, [sp, #0x70]
1006a140c:     	stp	x24, x23, [sp, #0x80]
1006a1410:     	stp	x22, x21, [sp, #0x90]
1006a1414:     	stp	x20, x19, [sp, #0xa0]
1006a1418:     	stp	x29, x30, [sp, #0xb0]
1006a141c:     	add	x29, sp, #0xb0
1006a1420:     	mov	x23, x0
1006a1424:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a1428:     	ldr	x8, [x8, #0x10]
1006a142c:     	ldr	x8, [x8]
1006a1430:     	str	x8, [sp, #0x58]
1006a1434:     	ldp	x22, x21, [x2]
1006a1438:     	ldp	x20, x19, [x2, #0x10]
1006a143c:     	stp	xzr, xzr, [sp, #0x20]
1006a1440:     	str	xzr, [sp, #0x30]
1006a1444:     	adrp	x26, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a1448:     	ldr	x24, [x26, #0xa40]
1006a144c:     	cbz	x24, 0x1006a148c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x8c>
1006a1450:     	ldr	x8, [x24]
1006a1454:     	cmp	x8, #0x2
1006a1458:     	b.lt	0x1006a1468 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x68>
1006a145c:     	sub	x8, x8, #0x1
1006a1460:     	str	x8, [x24]
1006a1464:     	b	0x1006a148c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x8c>
1006a1468:     	ldr	x9, [x24, #0x10]
1006a146c:     	cbz	x9, 0x1006a14b4 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0xb4>
1006a1470:     	subs	x8, x8, #0x1
1006a1474:     	str	x8, [x24]
1006a1478:     	b.ne	0x1006a148c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x8c>
1006a147c:     	ldr	x8, [x24, #0x8]
1006a1480:     	ldr	x8, [x8, #0x30]
1006a1484:     	mov	x0, x24
1006a1488:     	blr	x8
1006a148c:     	adrp	x25, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a1490:     	add	x25, x25, #0xa18
1006a1494:     	ldr	x1, [x25]
1006a1498:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006a149c:     	ldr	x2, [x8, #0x930]
1006a14a0:     	mov	x0, x23
1006a14a4:     	mov	w3, #0x20               ; =32
1006a14a8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006a14ac:     	mov	x24, x0
1006a14b0:     	str	x0, [x25, #0x28]
1006a14b4:     	ldr	x8, [x23, #0x38]
1006a14b8:     	add	x9, x24, #0x58
1006a14bc:     	ldr	x10, [x8, #0x8]
1006a14c0:     	str	x10, [x24, #0x88]
1006a14c4:     	str	x9, [x8, #0x8]
1006a14c8:     	cbz	x10, 0x1006a1514 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x114>
1006a14cc:     	ldrb	w11, [x10, #0x45]
1006a14d0:     	cmp	w11, #0x1
1006a14d4:     	b.eq	0x1006a14f4 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0xf4>
1006a14d8:     	ldr	x11, [x10, #0x38]
1006a14dc:     	ldr	x12, [x10, #0x20]
1006a14e0:     	ldrsw	x13, [x12, #0xa8]
1006a14e4:     	add	x12, x12, x13, lsl #1
1006a14e8:     	add	x12, x12, #0xb8
1006a14ec:     	cmp	x11, x12
1006a14f0:     	b.lo	0x1006a1514 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x114>
1006a14f4:     	ldr	x11, [x24, #0x80]
1006a14f8:     	cbz	x11, 0x1006a1514 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x114>
1006a14fc:     	ldr	x10, [x10, #0x28]
1006a1500:     	str	x10, [x11, #0x10]
1006a1504:     	cbz	x10, 0x1006a1514 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x114>
1006a1508:     	ldr	x11, [x10]
1006a150c:     	add	x11, x11, #0x1
1006a1510:     	str	x11, [x10]
1006a1514:     	str	wzr, [x24, #0x40]
1006a1518:     	ldr	x10, [x24]
1006a151c:     	add	x10, x10, #0x1
1006a1520:     	str	x10, [x24]
1006a1524:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a1528:     	ldr	x10, [x10, #0x3a0]
1006a152c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a1530:     	ldr	x25, [x25, #0x388]
1006a1534:     	cmp	x22, x10
1006a1538:     	b.eq	0x1006a1608 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x208>
1006a153c:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a1540:     	ldr	x10, [x10, #0x380]
1006a1544:     	cmp	x22, x10
1006a1548:     	b.eq	0x1006a16b0 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x2b0>
1006a154c:     	cmp	x22, x25
1006a1550:     	b.eq	0x1006a16b0 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x2b0>
1006a1554:     	ldr	x10, [x22, #0x8]
1006a1558:     	ldr	x11, [x10, #0x60]
1006a155c:     	cbz	x11, 0x1006a1580 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x180>
1006a1560:     	ldr	x11, [x11, #0x48]
1006a1564:     	cbz	x11, 0x1006a1580 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x180>
1006a1568:     	mov	x0, x22
1006a156c:     	blr	x11
1006a1570:     	sxtw	x0, w0
1006a1574:     	cmp	x0, #0x1
1006a1578:     	b.ge	0x1006a15a0 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x1a0>
1006a157c:     	b	0x1006a15cc <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x1cc>
1006a1580:     	ldr	x11, [x10, #0x70]
1006a1584:     	cbz	x11, 0x1006a15ac <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x1ac>
1006a1588:     	ldr	x11, [x11]
1006a158c:     	cbz	x11, 0x1006a15ac <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x1ac>
1006a1590:     	mov	x0, x22
1006a1594:     	blr	x11
1006a1598:     	cmp	x0, #0x1
1006a159c:     	b.lt	0x1006a15cc <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x1cc>
1006a15a0:     	ldr	x8, [x23, #0x38]
1006a15a4:     	ldr	x9, [x8, #0x8]
1006a15a8:     	b	0x1006a1608 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x208>
1006a15ac:     	ldr	x10, [x10, #0x68]
1006a15b0:     	cbz	x10, 0x1006a1608 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x208>
1006a15b4:     	ldr	x10, [x10]
1006a15b8:     	cbz	x10, 0x1006a1608 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x208>
1006a15bc:     	mov	x0, x22
1006a15c0:     	blr	x10
1006a15c4:     	cmp	x0, #0x1
1006a15c8:     	b.ge	0x1006a15a0 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x1a0>
1006a15cc:     	cbz	x0, 0x1006a16b0 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x2b0>
1006a15d0:     	ldr	q0, [x23, #0x60]
1006a15d4:     	str	q0, [sp, #0x20]
1006a15d8:     	ldr	x8, [x23, #0x70]
1006a15dc:     	str	x8, [sp, #0x30]
1006a15e0:     	stp	xzr, xzr, [x23, #0x68]
1006a15e4:     	str	xzr, [x23, #0x60]
1006a15e8:     	mov	w1, #0x11               ; =17
1006a15ec:     	mov	x25, x8
1006a15f0:     	cbnz	x8, 0x1006a1848 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x448>
1006a15f4:     	mov	x0, x24
1006a15f8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006a15fc:     	ldr	x8, [sp, #0x30]
1006a1600:     	cbnz	x8, 0x1006a1874 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x474>
1006a1604:     	b	0x1006a189c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x49c>
1006a1608:     	ldp	x23, x9, [x9, #0x28]
1006a160c:     	str	x9, [x8, #0x8]
1006a1610:     	mov	w8, #-0x1               ; =-1
1006a1614:     	str	w8, [x23, #0x40]
1006a1618:     	ldr	x0, [x23, #0x10]
1006a161c:     	cbz	x0, 0x1006a1634 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x234>
1006a1620:     	str	xzr, [x23, #0x10]
1006a1624:     	ldr	x8, [x0]
1006a1628:     	subs	x8, x8, #0x1
1006a162c:     	str	x8, [x0]
1006a1630:     	b.eq	0x1006a1768 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x368>
1006a1634:     	ldr	x8, [x23]
1006a1638:     	subs	x8, x8, #0x1
1006a163c:     	str	x8, [x23]
1006a1640:     	b.ne	0x1006a1654 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x254>
1006a1644:     	ldr	x8, [x23, #0x8]
1006a1648:     	ldr	x8, [x8, #0x30]
1006a164c:     	mov	x0, x23
1006a1650:     	blr	x8
1006a1654:     	str	xzr, [x23, #0x88]
1006a1658:     	ldr	x8, [x25]
1006a165c:     	add	x8, x8, #0x1
1006a1660:     	str	x8, [x25]
1006a1664:     	ldr	x8, [x22]
1006a1668:     	subs	x8, x8, #0x1
1006a166c:     	str	x8, [x22]
1006a1670:     	b.eq	0x1006a16ec <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x2ec>
1006a1674:     	ldr	x8, [x21]
1006a1678:     	subs	x8, x8, #0x1
1006a167c:     	str	x8, [x21]
1006a1680:     	b.eq	0x1006a170c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x30c>
1006a1684:     	ldr	x8, [x20]
1006a1688:     	subs	x8, x8, #0x1
1006a168c:     	str	x8, [x20]
1006a1690:     	b.eq	0x1006a172c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x32c>
1006a1694:     	ldr	x8, [x19]
1006a1698:     	subs	x8, x8, #0x1
1006a169c:     	str	x8, [x19]
1006a16a0:     	b.eq	0x1006a174c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x34c>
1006a16a4:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a16a8:     	ldr	x0, [x0, #0x388]
1006a16ac:     	b	0x1006a19f0 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x5f0>
1006a16b0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006a16b4:     	ldr	x0, [x8, #0x938]
1006a16b8:     	ldr	x25, [x0, #0x20]
1006a16bc:     	ldrb	w8, [x25, #0xa]
1006a16c0:     	cbz	w8, 0x1006a1adc <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x6dc>
1006a16c4:     	ldr	w8, [x25, #0xc]
1006a16c8:     	cbz	w8, 0x1006a1788 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x388>
1006a16cc:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006a16d0:     	ldr	w10, [x9, #0x724]
1006a16d4:     	cmp	w8, w10
1006a16d8:     	b.ne	0x1006a17ac <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x3ac>
1006a16dc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a16e0:     	ldr	x0, [x8, #0xa48]
1006a16e4:     	tbz	x0, #0x3f, 0x1006a17d0 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x3d0>
1006a16e8:     	b	0x1006a1b1c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x71c>
1006a16ec:     	ldr	x8, [x22, #0x8]
1006a16f0:     	ldr	x8, [x8, #0x30]
1006a16f4:     	mov	x0, x22
1006a16f8:     	blr	x8
1006a16fc:     	ldr	x8, [x21]
1006a1700:     	subs	x8, x8, #0x1
1006a1704:     	str	x8, [x21]
1006a1708:     	b.ne	0x1006a1684 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x284>
1006a170c:     	ldr	x8, [x21, #0x8]
1006a1710:     	ldr	x8, [x8, #0x30]
1006a1714:     	mov	x0, x21
1006a1718:     	blr	x8
1006a171c:     	ldr	x8, [x20]
1006a1720:     	subs	x8, x8, #0x1
1006a1724:     	str	x8, [x20]
1006a1728:     	b.ne	0x1006a1694 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x294>
1006a172c:     	ldr	x8, [x20, #0x8]
1006a1730:     	ldr	x8, [x8, #0x30]
1006a1734:     	mov	x0, x20
1006a1738:     	blr	x8
1006a173c:     	ldr	x8, [x19]
1006a1740:     	subs	x8, x8, #0x1
1006a1744:     	str	x8, [x19]
1006a1748:     	b.ne	0x1006a16a4 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x2a4>
1006a174c:     	ldr	x8, [x19, #0x8]
1006a1750:     	ldr	x8, [x8, #0x30]
1006a1754:     	mov	x0, x19
1006a1758:     	blr	x8
1006a175c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a1760:     	ldr	x0, [x0, #0x388]
1006a1764:     	b	0x1006a19f0 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x5f0>
1006a1768:     	ldr	x8, [x0, #0x8]
1006a176c:     	ldr	x8, [x8, #0x30]
1006a1770:     	blr	x8
1006a1774:     	ldr	x8, [x23]
1006a1778:     	subs	x8, x8, #0x1
1006a177c:     	str	x8, [x23]
1006a1780:     	b.ne	0x1006a1654 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x254>
1006a1784:     	b	0x1006a1644 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x244>
1006a1788:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006a178c:     	ldr	w8, [x9, #0x720]
1006a1790:     	add	w10, w8, #0x1
1006a1794:     	str	w10, [x9, #0x720]
1006a1798:     	str	w8, [x25, #0xc]
1006a179c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006a17a0:     	ldr	w10, [x9, #0x724]
1006a17a4:     	cmp	w8, w10
1006a17a8:     	b.eq	0x1006a16dc <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x2dc>
1006a17ac:     	str	w8, [x9, #0x724]
1006a17b0:     	adrp	x27, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a17b4:     	add	x27, x27, #0xa48
1006a17b8:     	ldr	x1, [x27, #0xa0]
1006a17bc:     	ldr	x2, [x1, #0x18]
1006a17c0:     	mov	x0, x25
1006a17c4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006a17c8:     	str	x0, [x27]
1006a17cc:     	tbnz	x0, #0x3f, 0x1006a1b1c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x71c>
1006a17d0:     	ldrb	w8, [x25, #0x9]
1006a17d4:     	mov	w9, #0x1                ; =1
1006a17d8:     	lsl	x8, x9, x8
1006a17dc:     	add	x8, x25, x8
1006a17e0:     	add	x27, x8, #0x20
1006a17e4:     	add	x8, x27, x0, lsl #4
1006a17e8:     	ldr	x1, [x8, #0x8]
1006a17ec:     	cbz	x1, 0x1006a1af0 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x6f0>
1006a17f0:     	mov	w8, #0x12               ; =18
1006a17f4:     	str	w8, [x24, #0x28]
1006a17f8:     	stp	x21, x20, [sp, #0x40]
1006a17fc:     	str	x19, [sp, #0x50]
1006a1800:     	add	x2, sp, #0x40
1006a1804:     	mov	x0, x23
1006a1808:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a180c:     	cbz	x0, 0x1006a1824 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x424>
1006a1810:     	str	x0, [sp, #0x20]
1006a1814:     	add	x1, sp, #0x20
1006a1818:     	mov	x0, x23
1006a181c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1006a1820:     	b	0x1006a183c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x43c>
1006a1824:     	ldr	q0, [x23, #0x60]
1006a1828:     	str	q0, [sp, #0x20]
1006a182c:     	ldr	x8, [x23, #0x70]
1006a1830:     	str	x8, [sp, #0x30]
1006a1834:     	stp	xzr, xzr, [x23, #0x68]
1006a1838:     	str	xzr, [x23, #0x60]
1006a183c:     	mov	w1, #0x12               ; =18
1006a1840:     	ldr	x25, [sp, #0x30]
1006a1844:     	cbz	x25, 0x1006a15f4 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x1f4>
1006a1848:     	ldr	x8, [x25, #0x18]
1006a184c:     	cmp	x8, x24
1006a1850:     	b.eq	0x1006a18a0 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x4a0>
1006a1854:     	mov	x0, x24
1006a1858:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006a185c:     	str	x25, [x0, #0x10]
1006a1860:     	ldr	x8, [x25]
1006a1864:     	add	x8, x8, #0x1
1006a1868:     	str	x8, [x25]
1006a186c:     	ldr	x8, [sp, #0x30]
1006a1870:     	cbz	x8, 0x1006a189c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x49c>
1006a1874:     	ldr	x9, [x8]
1006a1878:     	subs	x9, x9, #0x1
1006a187c:     	str	x9, [x8]
1006a1880:     	b.ne	0x1006a189c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x49c>
1006a1884:     	ldr	x9, [x8, #0x8]
1006a1888:     	ldr	x9, [x9, #0x30]
1006a188c:     	mov	x25, x0
1006a1890:     	mov	x0, x8
1006a1894:     	blr	x9
1006a1898:     	mov	x0, x25
1006a189c:     	str	x0, [sp, #0x30]
1006a18a0:     	stp	x20, x19, [sp, #0x10]
1006a18a4:     	stp	x22, x21, [sp]
1006a18a8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006a18ac:     	add	x1, x1, #0xc2b
1006a18b0:     	mov	x0, x24
1006a18b4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006a18b8:     	ldr	x0, [x26, #0xa40]
1006a18bc:     	cmp	x24, x0
1006a18c0:     	b.ne	0x1006a18e4 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x4e4>
1006a18c4:     	ldr	x8, [x0]
1006a18c8:     	subs	x8, x8, #0x1
1006a18cc:     	str	x8, [x0]
1006a18d0:     	b.ne	0x1006a18e0 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x4e0>
1006a18d4:     	ldr	x8, [x0, #0x8]
1006a18d8:     	ldr	x8, [x8, #0x30]
1006a18dc:     	blr	x8
1006a18e0:     	str	xzr, [x26, #0xa40]
1006a18e4:     	ldr	x8, [x23, #0x38]
1006a18e8:     	ldr	x9, [x8, #0x8]
1006a18ec:     	ldp	x24, x9, [x9, #0x28]
1006a18f0:     	str	x9, [x8, #0x8]
1006a18f4:     	mov	w8, #-0x1               ; =-1
1006a18f8:     	str	w8, [x24, #0x40]
1006a18fc:     	ldr	x0, [x24, #0x10]
1006a1900:     	cbz	x0, 0x1006a1918 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x518>
1006a1904:     	str	xzr, [x24, #0x10]
1006a1908:     	ldr	x8, [x0]
1006a190c:     	subs	x8, x8, #0x1
1006a1910:     	str	x8, [x0]
1006a1914:     	b.eq	0x1006a1a28 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x628>
1006a1918:     	ldr	x8, [x24]
1006a191c:     	subs	x8, x8, #0x1
1006a1920:     	str	x8, [x24]
1006a1924:     	b.eq	0x1006a1a44 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x644>
1006a1928:     	str	xzr, [x24, #0x88]
1006a192c:     	ldr	x8, [x22]
1006a1930:     	subs	x8, x8, #0x1
1006a1934:     	str	x8, [x22]
1006a1938:     	b.eq	0x1006a1a68 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x668>
1006a193c:     	ldr	x8, [x21]
1006a1940:     	subs	x8, x8, #0x1
1006a1944:     	str	x8, [x21]
1006a1948:     	b.eq	0x1006a1a88 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x688>
1006a194c:     	ldr	x8, [x20]
1006a1950:     	subs	x8, x8, #0x1
1006a1954:     	str	x8, [x20]
1006a1958:     	b.eq	0x1006a1aa8 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x6a8>
1006a195c:     	ldr	x8, [x19]
1006a1960:     	subs	x8, x8, #0x1
1006a1964:     	str	x8, [x19]
1006a1968:     	b.eq	0x1006a1ac8 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x6c8>
1006a196c:     	ldr	x8, [sp, #0x30]
1006a1970:     	ldp	x0, x20, [x23, #0x60]
1006a1974:     	ldr	x19, [x23, #0x70]
1006a1978:     	ldr	q0, [sp, #0x20]
1006a197c:     	str	q0, [x23, #0x60]
1006a1980:     	str	x8, [x23, #0x70]
1006a1984:     	cbz	x0, 0x1006a19a4 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x5a4>
1006a1988:     	ldr	x8, [x0]
1006a198c:     	subs	x8, x8, #0x1
1006a1990:     	str	x8, [x0]
1006a1994:     	b.ne	0x1006a19a4 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x5a4>
1006a1998:     	ldr	x8, [x0, #0x8]
1006a199c:     	ldr	x8, [x8, #0x30]
1006a19a0:     	blr	x8
1006a19a4:     	cbz	x20, 0x1006a19c8 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x5c8>
1006a19a8:     	ldr	x8, [x20]
1006a19ac:     	subs	x8, x8, #0x1
1006a19b0:     	str	x8, [x20]
1006a19b4:     	b.ne	0x1006a19c8 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x5c8>
1006a19b8:     	ldr	x8, [x20, #0x8]
1006a19bc:     	ldr	x8, [x8, #0x30]
1006a19c0:     	mov	x0, x20
1006a19c4:     	blr	x8
1006a19c8:     	cbz	x19, 0x1006a19ec <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x5ec>
1006a19cc:     	ldr	x8, [x19]
1006a19d0:     	subs	x8, x8, #0x1
1006a19d4:     	str	x8, [x19]
1006a19d8:     	b.ne	0x1006a19ec <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x5ec>
1006a19dc:     	ldr	x8, [x19, #0x8]
1006a19e0:     	ldr	x8, [x8, #0x30]
1006a19e4:     	mov	x0, x19
1006a19e8:     	blr	x8
1006a19ec:     	mov	x0, #0x0                ; =0
1006a19f0:     	ldr	x8, [sp, #0x58]
1006a19f4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a19f8:     	ldr	x9, [x9, #0x10]
1006a19fc:     	ldr	x9, [x9]
1006a1a00:     	cmp	x9, x8
1006a1a04:     	b.ne	0x1006a1b38 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x738>
1006a1a08:     	ldp	x29, x30, [sp, #0xb0]
1006a1a0c:     	ldp	x20, x19, [sp, #0xa0]
1006a1a10:     	ldp	x22, x21, [sp, #0x90]
1006a1a14:     	ldp	x24, x23, [sp, #0x80]
1006a1a18:     	ldp	x26, x25, [sp, #0x70]
1006a1a1c:     	ldp	x28, x27, [sp, #0x60]
1006a1a20:     	add	sp, sp, #0xc0
1006a1a24:     	ret
1006a1a28:     	ldr	x8, [x0, #0x8]
1006a1a2c:     	ldr	x8, [x8, #0x30]
1006a1a30:     	blr	x8
1006a1a34:     	ldr	x8, [x24]
1006a1a38:     	subs	x8, x8, #0x1
1006a1a3c:     	str	x8, [x24]
1006a1a40:     	b.ne	0x1006a1928 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x528>
1006a1a44:     	ldr	x8, [x24, #0x8]
1006a1a48:     	ldr	x8, [x8, #0x30]
1006a1a4c:     	mov	x0, x24
1006a1a50:     	blr	x8
1006a1a54:     	str	xzr, [x24, #0x88]
1006a1a58:     	ldr	x8, [x22]
1006a1a5c:     	subs	x8, x8, #0x1
1006a1a60:     	str	x8, [x22]
1006a1a64:     	b.ne	0x1006a193c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x53c>
1006a1a68:     	ldr	x8, [x22, #0x8]
1006a1a6c:     	ldr	x8, [x8, #0x30]
1006a1a70:     	mov	x0, x22
1006a1a74:     	blr	x8
1006a1a78:     	ldr	x8, [x21]
1006a1a7c:     	subs	x8, x8, #0x1
1006a1a80:     	str	x8, [x21]
1006a1a84:     	b.ne	0x1006a194c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x54c>
1006a1a88:     	ldr	x8, [x21, #0x8]
1006a1a8c:     	ldr	x8, [x8, #0x30]
1006a1a90:     	mov	x0, x21
1006a1a94:     	blr	x8
1006a1a98:     	ldr	x8, [x20]
1006a1a9c:     	subs	x8, x8, #0x1
1006a1aa0:     	str	x8, [x20]
1006a1aa4:     	b.ne	0x1006a195c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x55c>
1006a1aa8:     	ldr	x8, [x20, #0x8]
1006a1aac:     	ldr	x8, [x8, #0x30]
1006a1ab0:     	mov	x0, x20
1006a1ab4:     	blr	x8
1006a1ab8:     	ldr	x8, [x19]
1006a1abc:     	subs	x8, x8, #0x1
1006a1ac0:     	str	x8, [x19]
1006a1ac4:     	b.ne	0x1006a196c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x56c>
1006a1ac8:     	ldr	x8, [x19, #0x8]
1006a1acc:     	ldr	x8, [x8, #0x30]
1006a1ad0:     	mov	x0, x19
1006a1ad4:     	blr	x8
1006a1ad8:     	b	0x1006a196c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x56c>
1006a1adc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a1ae0:     	ldr	x1, [x8, #0xae8]
1006a1ae4:     	bl	0x1006a0e98 <_GET_STRING_DICT_VALUE>
1006a1ae8:     	mov	x1, x0
1006a1aec:     	b	0x1006a1b18 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x718>
1006a1af0:     	adrp	x28, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a1af4:     	add	x28, x28, #0xa48
1006a1af8:     	ldr	x1, [x28, #0xa0]
1006a1afc:     	ldr	x2, [x1, #0x18]
1006a1b00:     	mov	x0, x25
1006a1b04:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006a1b08:     	str	x0, [x28]
1006a1b0c:     	tbnz	x0, #0x3f, 0x1006a1b1c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x71c>
1006a1b10:     	add	x8, x27, x0, lsl #4
1006a1b14:     	ldr	x1, [x8, #0x8]
1006a1b18:     	cbnz	x1, 0x1006a17f0 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x3f0>
1006a1b1c:     	add	x1, sp, #0x20
1006a1b20:     	add	x2, sp, #0x40
1006a1b24:     	mov	x0, x23
1006a1b28:     	bl	0x102494c14 <_impl_backend$services$canvas_collaboration$document$$$function__1_require.cold.1>
1006a1b2c:     	tbnz	w0, #0x0, 0x1006a183c <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x43c>
1006a1b30:     	ldr	x1, [sp, #0x40]
1006a1b34:     	b	0x1006a17f0 <_impl_backend$services$canvas_collaboration$document$$$function__1_require+0x3f0>
1006a1b38:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001006a1bfc <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id>:
1006a1bfc:     	sub	sp, sp, #0x90
1006a1c00:     	stp	x28, x27, [sp, #0x30]
1006a1c04:     	stp	x26, x25, [sp, #0x40]
1006a1c08:     	stp	x24, x23, [sp, #0x50]
1006a1c0c:     	stp	x22, x21, [sp, #0x60]
1006a1c10:     	stp	x20, x19, [sp, #0x70]
1006a1c14:     	stp	x29, x30, [sp, #0x80]
1006a1c18:     	add	x29, sp, #0x80
1006a1c1c:     	mov	x20, x0
1006a1c20:     	ldr	x19, [x2]
1006a1c24:     	stp	xzr, xzr, [sp, #0x10]
1006a1c28:     	str	xzr, [sp, #0x20]
1006a1c2c:     	adrp	x26, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a1c30:     	ldr	x21, [x26, #0xa50]
1006a1c34:     	cbz	x21, 0x1006a1c74 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x78>
1006a1c38:     	ldr	x8, [x21]
1006a1c3c:     	cmp	x8, #0x2
1006a1c40:     	b.lt	0x1006a1c50 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x54>
1006a1c44:     	sub	x8, x8, #0x1
1006a1c48:     	str	x8, [x21]
1006a1c4c:     	b	0x1006a1c74 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x78>
1006a1c50:     	ldr	x9, [x21, #0x10]
1006a1c54:     	cbz	x9, 0x1006a1c9c <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0xa0>
1006a1c58:     	subs	x8, x8, #0x1
1006a1c5c:     	str	x8, [x21]
1006a1c60:     	b.ne	0x1006a1c74 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x78>
1006a1c64:     	ldr	x8, [x21, #0x8]
1006a1c68:     	ldr	x8, [x8, #0x30]
1006a1c6c:     	mov	x0, x21
1006a1c70:     	blr	x8
1006a1c74:     	adrp	x22, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a1c78:     	add	x22, x22, #0xa20
1006a1c7c:     	ldr	x1, [x22]
1006a1c80:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006a1c84:     	ldr	x2, [x8, #0x930]
1006a1c88:     	mov	x0, x20
1006a1c8c:     	mov	w3, #0x8                ; =8
1006a1c90:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006a1c94:     	mov	x21, x0
1006a1c98:     	str	x0, [x22, #0x30]
1006a1c9c:     	ldr	x9, [x20, #0x38]
1006a1ca0:     	add	x10, x21, #0x58
1006a1ca4:     	ldr	x8, [x9, #0x8]
1006a1ca8:     	str	x8, [x21, #0x88]
1006a1cac:     	str	x10, [x9, #0x8]
1006a1cb0:     	cbz	x8, 0x1006a1cfc <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x100>
1006a1cb4:     	ldrb	w9, [x8, #0x45]
1006a1cb8:     	cmp	w9, #0x1
1006a1cbc:     	b.eq	0x1006a1cdc <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0xe0>
1006a1cc0:     	ldr	x9, [x8, #0x38]
1006a1cc4:     	ldr	x10, [x8, #0x20]
1006a1cc8:     	ldrsw	x11, [x10, #0xa8]
1006a1ccc:     	add	x10, x10, x11, lsl #1
1006a1cd0:     	add	x10, x10, #0xb8
1006a1cd4:     	cmp	x9, x10
1006a1cd8:     	b.lo	0x1006a1cfc <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x100>
1006a1cdc:     	ldr	x9, [x21, #0x80]
1006a1ce0:     	cbz	x9, 0x1006a1cfc <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x100>
1006a1ce4:     	ldr	x8, [x8, #0x28]
1006a1ce8:     	str	x8, [x9, #0x10]
1006a1cec:     	cbz	x8, 0x1006a1cfc <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x100>
1006a1cf0:     	ldr	x9, [x8]
1006a1cf4:     	add	x9, x9, #0x1
1006a1cf8:     	str	x9, [x8]
1006a1cfc:     	str	wzr, [x21, #0x40]
1006a1d00:     	ldr	x8, [x21]
1006a1d04:     	add	x8, x8, #0x1
1006a1d08:     	str	x8, [x21]
1006a1d0c:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a1d10:     	ldr	x23, [x23, #0x2c0]
1006a1d14:     	mov	x0, x19
1006a1d18:     	mov	x1, x23
1006a1d1c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006a1d20:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a1d24:     	ldr	x22, [x22, #0x380]
1006a1d28:     	cbz	w0, 0x1006a1fa0 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x3a4>
1006a1d2c:     	cmn	w0, #0x1
1006a1d30:     	b.eq	0x1006a2008 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x40c>
1006a1d34:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006a1d38:     	ldr	x0, [x8, #0x938]
1006a1d3c:     	ldr	x24, [x0, #0x20]
1006a1d40:     	ldrb	w8, [x24, #0xa]
1006a1d44:     	cbz	w8, 0x1006a1e04 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x208>
1006a1d48:     	ldr	w8, [x24, #0xc]
1006a1d4c:     	cbz	w8, 0x1006a1d70 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x174>
1006a1d50:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006a1d54:     	ldr	w10, [x9, #0x728]
1006a1d58:     	cmp	w8, w10
1006a1d5c:     	b.ne	0x1006a1d94 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x198>
1006a1d60:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a1d64:     	ldr	x0, [x8, #0xa58]
1006a1d68:     	tbz	x0, #0x3f, 0x1006a1db8 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x1bc>
1006a1d6c:     	b	0x1006a1e18 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x21c>
1006a1d70:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006a1d74:     	ldr	w8, [x9, #0x720]
1006a1d78:     	add	w10, w8, #0x1
1006a1d7c:     	str	w10, [x9, #0x720]
1006a1d80:     	str	w8, [x24, #0xc]
1006a1d84:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006a1d88:     	ldr	w10, [x9, #0x728]
1006a1d8c:     	cmp	w8, w10
1006a1d90:     	b.eq	0x1006a1d60 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x164>
1006a1d94:     	str	w8, [x9, #0x728]
1006a1d98:     	adrp	x25, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a1d9c:     	add	x25, x25, #0xa58
1006a1da0:     	ldr	x1, [x25, #0x98]
1006a1da4:     	ldr	x2, [x1, #0x18]
1006a1da8:     	mov	x0, x24
1006a1dac:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006a1db0:     	str	x0, [x25]
1006a1db4:     	tbnz	x0, #0x3f, 0x1006a1e18 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x21c>
1006a1db8:     	ldrb	w8, [x24, #0x9]
1006a1dbc:     	mov	w9, #0x1                ; =1
1006a1dc0:     	lsl	x8, x9, x8
1006a1dc4:     	add	x8, x24, x8
1006a1dc8:     	add	x25, x8, #0x20
1006a1dcc:     	add	x8, x25, x0, lsl #4
1006a1dd0:     	ldr	x1, [x8, #0x8]
1006a1dd4:     	cbnz	x1, 0x1006a1e74 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x278>
1006a1dd8:     	adrp	x27, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a1ddc:     	add	x27, x27, #0xa58
1006a1de0:     	ldr	x1, [x27, #0x98]
1006a1de4:     	ldr	x2, [x1, #0x18]
1006a1de8:     	mov	x0, x24
1006a1dec:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006a1df0:     	str	x0, [x27]
1006a1df4:     	tbnz	x0, #0x3f, 0x1006a1e18 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x21c>
1006a1df8:     	add	x8, x25, x0, lsl #4
1006a1dfc:     	ldr	x1, [x8, #0x8]
1006a1e00:     	b	0x1006a1e14 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x218>
1006a1e04:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a1e08:     	ldr	x1, [x8, #0xaf0]
1006a1e0c:     	bl	0x1006a0e98 <_GET_STRING_DICT_VALUE>
1006a1e10:     	mov	x1, x0
1006a1e14:     	cbnz	x1, 0x1006a1e74 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x278>
1006a1e18:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006a1e1c:     	add	x8, x8, #0x390
1006a1e20:     	ldr	x24, [x8]
1006a1e24:     	adrp	x27, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a1e28:     	ldr	x25, [x27, #0xaf0]
1006a1e2c:     	ldr	x2, [x25, #0x18]
1006a1e30:     	cmn	x2, #0x1
1006a1e34:     	b.ne	0x1006a1e48 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x24c>
1006a1e38:     	ldr	x8, [x23, #0x78]
1006a1e3c:     	mov	x0, x25
1006a1e40:     	blr	x8
1006a1e44:     	mov	x2, x0
1006a1e48:     	ldr	x8, [x24, #0x20]
1006a1e4c:     	ldrb	w8, [x8, #0xa]
1006a1e50:     	cbz	w8, 0x1006a2078 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x47c>
1006a1e54:     	add	x3, sp, #0x28
1006a1e58:     	mov	x0, x24
1006a1e5c:     	mov	x1, x25
1006a1e60:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1006a1e64:     	ldr	x8, [sp, #0x28]
1006a1e68:     	cbz	x8, 0x1006a2090 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x494>
1006a1e6c:     	ldr	x1, [x8]
1006a1e70:     	cbz	x1, 0x1006a2090 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x494>
1006a1e74:     	mov	w8, #0x16               ; =22
1006a1e78:     	str	w8, [x21, #0x28]
1006a1e7c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a1e80:     	ldr	x2, [x8, #0xaf8]
1006a1e84:     	mov	x0, x20
1006a1e88:     	mov	x3, x19
1006a1e8c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006a1e90:     	cbz	x0, 0x1006a2008 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x40c>
1006a1e94:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a1e98:     	ldr	x23, [x23, #0x3a0]
1006a1e9c:     	cmp	x0, x23
1006a1ea0:     	b.eq	0x1006a1f4c <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x350>
1006a1ea4:     	mov	w24, #0x0               ; =0
1006a1ea8:     	cmp	x0, x22
1006a1eac:     	b.eq	0x1006a1f2c <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x330>
1006a1eb0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a1eb4:     	ldr	x8, [x8, #0x388]
1006a1eb8:     	cmp	x0, x8
1006a1ebc:     	b.eq	0x1006a1f2c <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x330>
1006a1ec0:     	ldr	x8, [x0, #0x8]
1006a1ec4:     	ldr	x9, [x8, #0x60]
1006a1ec8:     	cbz	x9, 0x1006a1ee4 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x2e8>
1006a1ecc:     	ldr	x9, [x9, #0x48]
1006a1ed0:     	cbz	x9, 0x1006a1ee4 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x2e8>
1006a1ed4:     	mov	x22, x0
1006a1ed8:     	blr	x9
1006a1edc:     	sxtw	x0, w0
1006a1ee0:     	b	0x1006a1f18 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x31c>
1006a1ee4:     	ldr	x9, [x8, #0x70]
1006a1ee8:     	cbz	x9, 0x1006a1f00 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x304>
1006a1eec:     	ldr	x9, [x9]
1006a1ef0:     	cbz	x9, 0x1006a1f00 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x304>
1006a1ef4:     	mov	x22, x0
1006a1ef8:     	blr	x9
1006a1efc:     	b	0x1006a1f18 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x31c>
1006a1f00:     	ldr	x8, [x8, #0x68]
1006a1f04:     	cbz	x8, 0x1006a1f4c <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x350>
1006a1f08:     	ldr	x8, [x8]
1006a1f0c:     	cbz	x8, 0x1006a1f4c <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x350>
1006a1f10:     	mov	x22, x0
1006a1f14:     	blr	x8
1006a1f18:     	mov	w8, #0x1                ; =1
1006a1f1c:     	cmp	x0, #0x0
1006a1f20:     	csetm	w9, ne
1006a1f24:     	csel	w24, w8, w9, gt
1006a1f28:     	mov	x0, x22
1006a1f2c:     	ldr	x8, [x0]
1006a1f30:     	subs	x8, x8, #0x1
1006a1f34:     	str	x8, [x0]
1006a1f38:     	b.eq	0x1006a1f60 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x364>
1006a1f3c:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a1f40:     	ldr	x22, [x22, #0x380]
1006a1f44:     	cbnz	w24, 0x1006a1f78 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x37c>
1006a1f48:     	b	0x1006a1fa0 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x3a4>
1006a1f4c:     	mov	w24, #0x1               ; =1
1006a1f50:     	ldr	x8, [x0]
1006a1f54:     	subs	x8, x8, #0x1
1006a1f58:     	str	x8, [x0]
1006a1f5c:     	b.ne	0x1006a1f3c <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x340>
1006a1f60:     	ldr	x8, [x0, #0x8]
1006a1f64:     	ldr	x8, [x8, #0x30]
1006a1f68:     	blr	x8
1006a1f6c:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a1f70:     	ldr	x22, [x22, #0x380]
1006a1f74:     	cbz	w24, 0x1006a1fa0 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x3a4>
1006a1f78:     	cmn	w24, #0x1
1006a1f7c:     	b.eq	0x1006a2008 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x40c>
1006a1f80:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a1f84:     	ldr	x0, [x8, #0xb00]
1006a1f88:     	mov	x1, x19
1006a1f8c:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
1006a1f90:     	cmn	w0, #0x1
1006a1f94:     	b.eq	0x1006a2008 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x40c>
1006a1f98:     	cmp	w0, #0x0
1006a1f9c:     	csel	x22, x23, x22, eq
1006a1fa0:     	ldr	x8, [x22]
1006a1fa4:     	add	x8, x8, #0x1
1006a1fa8:     	str	x8, [x22]
1006a1fac:     	ldr	x8, [x20, #0x38]
1006a1fb0:     	ldr	x9, [x8, #0x8]
1006a1fb4:     	ldp	x20, x9, [x9, #0x28]
1006a1fb8:     	str	x9, [x8, #0x8]
1006a1fbc:     	mov	w8, #-0x1               ; =-1
1006a1fc0:     	str	w8, [x20, #0x40]
1006a1fc4:     	ldr	x0, [x20, #0x10]
1006a1fc8:     	cbz	x0, 0x1006a1fe0 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x3e4>
1006a1fcc:     	str	xzr, [x20, #0x10]
1006a1fd0:     	ldr	x8, [x0]
1006a1fd4:     	subs	x8, x8, #0x1
1006a1fd8:     	str	x8, [x0]
1006a1fdc:     	b.eq	0x1006a2058 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x45c>
1006a1fe0:     	ldr	x8, [x20]
1006a1fe4:     	subs	x8, x8, #0x1
1006a1fe8:     	str	x8, [x20]
1006a1fec:     	b.ne	0x1006a2000 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x404>
1006a1ff0:     	ldr	x8, [x20, #0x8]
1006a1ff4:     	ldr	x8, [x8, #0x30]
1006a1ff8:     	mov	x0, x20
1006a1ffc:     	blr	x8
1006a2000:     	str	xzr, [x20, #0x88]
1006a2004:     	b	0x1006a21e4 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x5e8>
1006a2008:     	ldr	q0, [x20, #0x60]
1006a200c:     	str	q0, [sp, #0x10]
1006a2010:     	ldr	x22, [x20, #0x70]
1006a2014:     	str	x22, [sp, #0x20]
1006a2018:     	stp	xzr, xzr, [x20, #0x68]
1006a201c:     	str	xzr, [x20, #0x60]
1006a2020:     	cbz	x22, 0x1006a20a8 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x4ac>
1006a2024:     	ldr	x8, [x22, #0x18]
1006a2028:     	cmp	x8, x21
1006a202c:     	b.eq	0x1006a20e8 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x4ec>
1006a2030:     	mov	x0, x21
1006a2034:     	mov	w1, #0x16               ; =22
1006a2038:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006a203c:     	str	x22, [x0, #0x10]
1006a2040:     	ldr	x8, [x22]
1006a2044:     	add	x8, x8, #0x1
1006a2048:     	str	x8, [x22]
1006a204c:     	ldr	x8, [sp, #0x20]
1006a2050:     	cbnz	x8, 0x1006a20bc <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x4c0>
1006a2054:     	b	0x1006a20e4 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x4e8>
1006a2058:     	ldr	x8, [x0, #0x8]
1006a205c:     	ldr	x8, [x8, #0x30]
1006a2060:     	blr	x8
1006a2064:     	ldr	x8, [x20]
1006a2068:     	subs	x8, x8, #0x1
1006a206c:     	str	x8, [x20]
1006a2070:     	b.ne	0x1006a2000 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x404>
1006a2074:     	b	0x1006a1ff0 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x3f4>
1006a2078:     	add	x3, sp, #0x28
1006a207c:     	mov	x0, x24
1006a2080:     	mov	x1, x25
1006a2084:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1006a2088:     	ldr	x8, [sp, #0x28]
1006a208c:     	cbnz	x8, 0x1006a1e6c <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x270>
1006a2090:     	ldr	x2, [x27, #0xaf0]
1006a2094:     	add	x1, sp, #0x10
1006a2098:     	mov	x0, x20
1006a209c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a20a0:     	ldr	x22, [sp, #0x20]
1006a20a4:     	cbnz	x22, 0x1006a2024 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x428>
1006a20a8:     	mov	x0, x21
1006a20ac:     	mov	w1, #0x16               ; =22
1006a20b0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006a20b4:     	ldr	x8, [sp, #0x20]
1006a20b8:     	cbz	x8, 0x1006a20e4 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x4e8>
1006a20bc:     	ldr	x9, [x8]
1006a20c0:     	subs	x9, x9, #0x1
1006a20c4:     	str	x9, [x8]
1006a20c8:     	b.ne	0x1006a20e4 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x4e8>
1006a20cc:     	ldr	x9, [x8, #0x8]
1006a20d0:     	ldr	x9, [x9, #0x30]
1006a20d4:     	mov	x22, x0
1006a20d8:     	mov	x0, x8
1006a20dc:     	blr	x9
1006a20e0:     	mov	x0, x22
1006a20e4:     	str	x0, [sp, #0x20]
1006a20e8:     	str	x19, [sp]
1006a20ec:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006a20f0:     	add	x1, x1, #0xb26
1006a20f4:     	mov	x0, x21
1006a20f8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006a20fc:     	ldr	x0, [x26, #0xa50]
1006a2100:     	cmp	x21, x0
1006a2104:     	b.ne	0x1006a2128 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x52c>
1006a2108:     	ldr	x8, [x0]
1006a210c:     	subs	x8, x8, #0x1
1006a2110:     	str	x8, [x0]
1006a2114:     	b.ne	0x1006a2124 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x528>
1006a2118:     	ldr	x8, [x0, #0x8]
1006a211c:     	ldr	x8, [x8, #0x30]
1006a2120:     	blr	x8
1006a2124:     	str	xzr, [x26, #0xa50]
1006a2128:     	ldr	x8, [x20, #0x38]
1006a212c:     	ldr	x9, [x8, #0x8]
1006a2130:     	ldp	x21, x9, [x9, #0x28]
1006a2134:     	str	x9, [x8, #0x8]
1006a2138:     	mov	w8, #-0x1               ; =-1
1006a213c:     	str	w8, [x21, #0x40]
1006a2140:     	ldr	x0, [x21, #0x10]
1006a2144:     	cbz	x0, 0x1006a215c <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x560>
1006a2148:     	str	xzr, [x21, #0x10]
1006a214c:     	ldr	x8, [x0]
1006a2150:     	subs	x8, x8, #0x1
1006a2154:     	str	x8, [x0]
1006a2158:     	b.eq	0x1006a2228 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x62c>
1006a215c:     	ldr	x8, [x21]
1006a2160:     	subs	x8, x8, #0x1
1006a2164:     	str	x8, [x21]
1006a2168:     	b.eq	0x1006a2244 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x648>
1006a216c:     	str	xzr, [x21, #0x88]
1006a2170:     	ldr	x8, [x19]
1006a2174:     	subs	x8, x8, #0x1
1006a2178:     	str	x8, [x19]
1006a217c:     	b.eq	0x1006a2268 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x66c>
1006a2180:     	ldr	x8, [sp, #0x20]
1006a2184:     	ldp	x0, x21, [x20, #0x60]
1006a2188:     	ldr	x19, [x20, #0x70]
1006a218c:     	ldr	q0, [sp, #0x10]
1006a2190:     	str	q0, [x20, #0x60]
1006a2194:     	str	x8, [x20, #0x70]
1006a2198:     	cbz	x0, 0x1006a21b8 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x5bc>
1006a219c:     	ldr	x8, [x0]
1006a21a0:     	subs	x8, x8, #0x1
1006a21a4:     	str	x8, [x0]
1006a21a8:     	b.ne	0x1006a21b8 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x5bc>
1006a21ac:     	ldr	x8, [x0, #0x8]
1006a21b0:     	ldr	x8, [x8, #0x30]
1006a21b4:     	blr	x8
1006a21b8:     	cbz	x21, 0x1006a21dc <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x5e0>
1006a21bc:     	ldr	x8, [x21]
1006a21c0:     	subs	x8, x8, #0x1
1006a21c4:     	str	x8, [x21]
1006a21c8:     	b.ne	0x1006a21dc <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x5e0>
1006a21cc:     	ldr	x8, [x21, #0x8]
1006a21d0:     	ldr	x8, [x8, #0x30]
1006a21d4:     	mov	x0, x21
1006a21d8:     	blr	x8
1006a21dc:     	mov	x22, #0x0               ; =0
1006a21e0:     	cbz	x19, 0x1006a2204 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x608>
1006a21e4:     	ldr	x8, [x19]
1006a21e8:     	subs	x8, x8, #0x1
1006a21ec:     	str	x8, [x19]
1006a21f0:     	b.ne	0x1006a2204 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x608>
1006a21f4:     	ldr	x8, [x19, #0x8]
1006a21f8:     	ldr	x8, [x8, #0x30]
1006a21fc:     	mov	x0, x19
1006a2200:     	blr	x8
1006a2204:     	mov	x0, x22
1006a2208:     	ldp	x29, x30, [sp, #0x80]
1006a220c:     	ldp	x20, x19, [sp, #0x70]
1006a2210:     	ldp	x22, x21, [sp, #0x60]
1006a2214:     	ldp	x24, x23, [sp, #0x50]
1006a2218:     	ldp	x26, x25, [sp, #0x40]
1006a221c:     	ldp	x28, x27, [sp, #0x30]
1006a2220:     	add	sp, sp, #0x90
1006a2224:     	ret
1006a2228:     	ldr	x8, [x0, #0x8]
1006a222c:     	ldr	x8, [x8, #0x30]
1006a2230:     	blr	x8
1006a2234:     	ldr	x8, [x21]
1006a2238:     	subs	x8, x8, #0x1
1006a223c:     	str	x8, [x21]
1006a2240:     	b.ne	0x1006a216c <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x570>
1006a2244:     	ldr	x8, [x21, #0x8]
1006a2248:     	ldr	x8, [x8, #0x30]
1006a224c:     	mov	x0, x21
1006a2250:     	blr	x8
1006a2254:     	str	xzr, [x21, #0x88]
1006a2258:     	ldr	x8, [x19]
1006a225c:     	subs	x8, x8, #0x1
1006a2260:     	str	x8, [x19]
1006a2264:     	b.ne	0x1006a2180 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x584>
1006a2268:     	ldr	x8, [x19, #0x8]
1006a226c:     	ldr	x8, [x8, #0x30]
1006a2270:     	mov	x0, x19
1006a2274:     	blr	x8
1006a2278:     	b	0x1006a2180 <_impl_backend$services$canvas_collaboration$document$$$function__2_valid_id+0x584>

00000001006a227c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value>:
1006a227c:     	sub	sp, sp, #0x160
1006a2280:     	stp	x28, x27, [sp, #0x100]
1006a2284:     	stp	x26, x25, [sp, #0x110]
1006a2288:     	stp	x24, x23, [sp, #0x120]
1006a228c:     	stp	x22, x21, [sp, #0x130]
1006a2290:     	stp	x20, x19, [sp, #0x140]
1006a2294:     	stp	x29, x30, [sp, #0x150]
1006a2298:     	add	x29, sp, #0x150
1006a229c:     	mov	x21, x0
1006a22a0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a22a4:     	ldr	x8, [x8, #0x10]
1006a22a8:     	ldr	x8, [x8]
1006a22ac:     	stur	x8, [x29, #-0x68]
1006a22b0:     	ldp	x20, x19, [x2]
1006a22b4:     	stp	xzr, xzr, [x29, #-0xa0]
1006a22b8:     	stur	xzr, [x29, #-0x90]
1006a22bc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a22c0:     	ldr	x22, [x8, #0xa60]
1006a22c4:     	cbz	x22, 0x1006a2304 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x88>
1006a22c8:     	ldr	x8, [x22]
1006a22cc:     	cmp	x8, #0x2
1006a22d0:     	b.lt	0x1006a22e0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x64>
1006a22d4:     	sub	x8, x8, #0x1
1006a22d8:     	str	x8, [x22]
1006a22dc:     	b	0x1006a2304 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x88>
1006a22e0:     	ldr	x9, [x22, #0x10]
1006a22e4:     	cbz	x9, 0x1006a232c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xb0>
1006a22e8:     	subs	x8, x8, #0x1
1006a22ec:     	str	x8, [x22]
1006a22f0:     	b.ne	0x1006a2304 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x88>
1006a22f4:     	ldr	x8, [x22, #0x8]
1006a22f8:     	ldr	x8, [x8, #0x30]
1006a22fc:     	mov	x0, x22
1006a2300:     	blr	x8
1006a2304:     	adrp	x23, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a2308:     	add	x23, x23, #0xa30
1006a230c:     	ldr	x1, [x23]
1006a2310:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006a2314:     	ldr	x2, [x8, #0x930]
1006a2318:     	mov	x0, x21
1006a231c:     	mov	w3, #0x28               ; =40
1006a2320:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006a2324:     	mov	x22, x0
1006a2328:     	str	x0, [x23, #0x30]
1006a232c:     	ldr	x9, [x21, #0x38]
1006a2330:     	add	x10, x22, #0x58
1006a2334:     	ldr	x8, [x9, #0x8]
1006a2338:     	str	x8, [x22, #0x88]
1006a233c:     	str	x10, [x9, #0x8]
1006a2340:     	cbz	x8, 0x1006a238c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x110>
1006a2344:     	ldrb	w9, [x8, #0x45]
1006a2348:     	cmp	w9, #0x1
1006a234c:     	b.eq	0x1006a236c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xf0>
1006a2350:     	ldr	x9, [x8, #0x38]
1006a2354:     	ldr	x10, [x8, #0x20]
1006a2358:     	ldrsw	x11, [x10, #0xa8]
1006a235c:     	add	x10, x10, x11, lsl #1
1006a2360:     	add	x10, x10, #0xb8
1006a2364:     	cmp	x9, x10
1006a2368:     	b.lo	0x1006a238c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x110>
1006a236c:     	ldr	x9, [x22, #0x80]
1006a2370:     	cbz	x9, 0x1006a238c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x110>
1006a2374:     	ldr	x8, [x8, #0x28]
1006a2378:     	str	x8, [x9, #0x10]
1006a237c:     	cbz	x8, 0x1006a238c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x110>
1006a2380:     	ldr	x9, [x8]
1006a2384:     	add	x9, x9, #0x1
1006a2388:     	str	x9, [x8]
1006a238c:     	str	wzr, [x22, #0x40]
1006a2390:     	ldr	x8, [x22]
1006a2394:     	add	x8, x8, #0x1
1006a2398:     	str	x8, [x22]
1006a239c:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a23a0:     	cbz	x0, 0x1006a3974 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x16f8>
1006a23a4:     	mov	x24, x0
1006a23a8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a23ac:     	ldr	x1, [x8, #0xb10]
1006a23b0:     	mov	x0, x19
1006a23b4:     	bl	0x102433eb0 <_RICH_COMPARE_LE_OBJECT_OBJECT_LONG>
1006a23b8:     	cbz	x0, 0x1006a2478 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1fc>
1006a23bc:     	mov	x23, x0
1006a23c0:     	sub	x28, x29, #0x80
1006a23c4:     	mov	w8, #0x1a               ; =26
1006a23c8:     	str	w8, [x22, #0x28]
1006a23cc:     	stur	x0, [x29, #-0x80]
1006a23d0:     	adrp	x27, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a23d4:     	add	x27, x27, #0xb18
1006a23d8:     	ldr	q0, [x27]
1006a23dc:     	stur	q0, [x28, #0x8]
1006a23e0:     	sub	x2, x29, #0x80
1006a23e4:     	mov	x0, x21
1006a23e8:     	mov	x1, x24
1006a23ec:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a23f0:     	ldr	x8, [x23]
1006a23f4:     	subs	x8, x8, #0x1
1006a23f8:     	str	x8, [x23]
1006a23fc:     	b.eq	0x1006a245c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1e0>
1006a2400:     	cbz	x0, 0x1006a2478 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1fc>
1006a2404:     	ldr	x8, [x0]
1006a2408:     	subs	x8, x8, #0x1
1006a240c:     	str	x8, [x0]
1006a2410:     	b.eq	0x1006a278c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x510>
1006a2414:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a2418:     	ldr	x1, [x1, #0x98]
1006a241c:     	mov	x0, x20
1006a2420:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006a2424:     	cbz	w0, 0x1006a27ac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x530>
1006a2428:     	cmn	w0, #0x1
1006a242c:     	b.ne	0x1006a27f4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x578>
1006a2430:     	mov	x26, #0x0               ; =0
1006a2434:     	mov	x25, #0x0               ; =0
1006a2438:     	mov	x28, #0x0               ; =0
1006a243c:     	ldr	q0, [x21, #0x60]
1006a2440:     	stur	q0, [x29, #-0xa0]
1006a2444:     	ldr	x8, [x21, #0x70]
1006a2448:     	stur	x8, [x29, #-0x90]
1006a244c:     	stp	xzr, xzr, [x21, #0x68]
1006a2450:     	str	xzr, [x21, #0x60]
1006a2454:     	mov	w27, #0x1b              ; =27
1006a2458:     	b	0x1006a24a0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x224>
1006a245c:     	ldr	x8, [x23, #0x8]
1006a2460:     	ldr	x8, [x8, #0x30]
1006a2464:     	mov	x24, x0
1006a2468:     	mov	x0, x23
1006a246c:     	blr	x8
1006a2470:     	mov	x0, x24
1006a2474:     	cbnz	x24, 0x1006a2404 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x188>
1006a2478:     	mov	x26, #0x0               ; =0
1006a247c:     	mov	x25, #0x0               ; =0
1006a2480:     	mov	x28, #0x0               ; =0
1006a2484:     	ldr	q0, [x21, #0x60]
1006a2488:     	stur	q0, [x29, #-0xa0]
1006a248c:     	ldr	x8, [x21, #0x70]
1006a2490:     	stur	x8, [x29, #-0x90]
1006a2494:     	stp	xzr, xzr, [x21, #0x68]
1006a2498:     	str	xzr, [x21, #0x60]
1006a249c:     	mov	w27, #0x1a              ; =26
1006a24a0:     	ldur	x23, [x29, #-0x90]
1006a24a4:     	cbz	x23, 0x1006a24dc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x260>
1006a24a8:     	ldr	x8, [x23, #0x18]
1006a24ac:     	cmp	x8, x22
1006a24b0:     	b.eq	0x1006a251c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x2a0>
1006a24b4:     	mov	x0, x22
1006a24b8:     	mov	x1, x27
1006a24bc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006a24c0:     	str	x23, [x0, #0x10]
1006a24c4:     	ldr	x8, [x23]
1006a24c8:     	add	x8, x8, #0x1
1006a24cc:     	str	x8, [x23]
1006a24d0:     	ldur	x8, [x29, #-0x90]
1006a24d4:     	cbnz	x8, 0x1006a24f0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x274>
1006a24d8:     	b	0x1006a2518 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x29c>
1006a24dc:     	mov	x0, x22
1006a24e0:     	mov	x1, x27
1006a24e4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006a24e8:     	ldur	x8, [x29, #-0x90]
1006a24ec:     	cbz	x8, 0x1006a2518 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x29c>
1006a24f0:     	ldr	x9, [x8]
1006a24f4:     	subs	x9, x9, #0x1
1006a24f8:     	str	x9, [x8]
1006a24fc:     	b.ne	0x1006a2518 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x29c>
1006a2500:     	ldr	x9, [x8, #0x8]
1006a2504:     	ldr	x9, [x9, #0x30]
1006a2508:     	mov	x23, x0
1006a250c:     	mov	x0, x8
1006a2510:     	blr	x9
1006a2514:     	mov	x0, x23
1006a2518:     	stur	x0, [x29, #-0x90]
1006a251c:     	stp	x25, x26, [sp, #0x18]
1006a2520:     	stp	x19, x28, [sp, #0x8]
1006a2524:     	str	x20, [sp]
1006a2528:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006a252c:     	add	x1, x1, #0xbcc
1006a2530:     	mov	x0, x22
1006a2534:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006a2538:     	adrp	x23, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a253c:     	ldr	x0, [x23, #0xa60]
1006a2540:     	cmp	x22, x0
1006a2544:     	b.ne	0x1006a2568 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x2ec>
1006a2548:     	ldr	x8, [x0]
1006a254c:     	subs	x8, x8, #0x1
1006a2550:     	str	x8, [x0]
1006a2554:     	b.ne	0x1006a2564 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x2e8>
1006a2558:     	ldr	x8, [x0, #0x8]
1006a255c:     	ldr	x8, [x8, #0x30]
1006a2560:     	blr	x8
1006a2564:     	str	xzr, [x23, #0xa60]
1006a2568:     	ldr	x8, [x21, #0x38]
1006a256c:     	ldr	x9, [x8, #0x8]
1006a2570:     	ldp	x22, x9, [x9, #0x28]
1006a2574:     	str	x9, [x8, #0x8]
1006a2578:     	mov	w8, #-0x1               ; =-1
1006a257c:     	str	w8, [x22, #0x40]
1006a2580:     	ldr	x0, [x22, #0x10]
1006a2584:     	cbz	x0, 0x1006a259c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x320>
1006a2588:     	str	xzr, [x22, #0x10]
1006a258c:     	ldr	x8, [x0]
1006a2590:     	subs	x8, x8, #0x1
1006a2594:     	str	x8, [x0]
1006a2598:     	b.eq	0x1006a276c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x4f0>
1006a259c:     	ldr	x8, [x22]
1006a25a0:     	subs	x8, x8, #0x1
1006a25a4:     	str	x8, [x22]
1006a25a8:     	b.ne	0x1006a25bc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x340>
1006a25ac:     	ldr	x8, [x22, #0x8]
1006a25b0:     	ldr	x8, [x8, #0x30]
1006a25b4:     	mov	x0, x22
1006a25b8:     	blr	x8
1006a25bc:     	str	xzr, [x22, #0x88]
1006a25c0:     	ldur	q0, [x29, #-0xa0]
1006a25c4:     	str	q0, [sp, #0x50]
1006a25c8:     	ldur	x8, [x29, #-0x90]
1006a25cc:     	str	x8, [sp, #0x60]
1006a25d0:     	stp	xzr, xzr, [x29, #-0xa0]
1006a25d4:     	stur	xzr, [x29, #-0x90]
1006a25d8:     	cbz	x28, 0x1006a25fc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x380>
1006a25dc:     	ldr	x8, [x28]
1006a25e0:     	subs	x8, x8, #0x1
1006a25e4:     	str	x8, [x28]
1006a25e8:     	b.ne	0x1006a25fc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x380>
1006a25ec:     	ldr	x8, [x28, #0x8]
1006a25f0:     	ldr	x8, [x8, #0x30]
1006a25f4:     	mov	x0, x28
1006a25f8:     	blr	x8
1006a25fc:     	cbz	x25, 0x1006a2620 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x3a4>
1006a2600:     	ldr	x8, [x25]
1006a2604:     	subs	x8, x8, #0x1
1006a2608:     	str	x8, [x25]
1006a260c:     	b.ne	0x1006a2620 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x3a4>
1006a2610:     	ldr	x8, [x25, #0x8]
1006a2614:     	ldr	x8, [x8, #0x30]
1006a2618:     	mov	x0, x25
1006a261c:     	blr	x8
1006a2620:     	cbz	x26, 0x1006a2644 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x3c8>
1006a2624:     	ldr	x8, [x26]
1006a2628:     	subs	x8, x8, #0x1
1006a262c:     	str	x8, [x26]
1006a2630:     	b.ne	0x1006a2644 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x3c8>
1006a2634:     	ldr	x8, [x26, #0x8]
1006a2638:     	ldr	x8, [x8, #0x30]
1006a263c:     	mov	x0, x26
1006a2640:     	blr	x8
1006a2644:     	ldr	q0, [sp, #0x50]
1006a2648:     	stur	q0, [x29, #-0xa0]
1006a264c:     	ldr	x8, [sp, #0x60]
1006a2650:     	stur	x8, [x29, #-0x90]
1006a2654:     	ldr	x8, [x20]
1006a2658:     	subs	x8, x8, #0x1
1006a265c:     	str	x8, [x20]
1006a2660:     	b.eq	0x1006a2738 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x4bc>
1006a2664:     	ldr	x8, [x19]
1006a2668:     	subs	x8, x8, #0x1
1006a266c:     	str	x8, [x19]
1006a2670:     	b.eq	0x1006a2758 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x4dc>
1006a2674:     	ldur	x8, [x29, #-0x90]
1006a2678:     	ldp	x0, x20, [x21, #0x60]
1006a267c:     	ldr	x19, [x21, #0x70]
1006a2680:     	ldur	q0, [x29, #-0xa0]
1006a2684:     	str	q0, [x21, #0x60]
1006a2688:     	str	x8, [x21, #0x70]
1006a268c:     	cbz	x0, 0x1006a26ac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x430>
1006a2690:     	ldr	x8, [x0]
1006a2694:     	subs	x8, x8, #0x1
1006a2698:     	str	x8, [x0]
1006a269c:     	b.ne	0x1006a26ac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x430>
1006a26a0:     	ldr	x8, [x0, #0x8]
1006a26a4:     	ldr	x8, [x8, #0x30]
1006a26a8:     	blr	x8
1006a26ac:     	cbz	x20, 0x1006a26d0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x454>
1006a26b0:     	ldr	x8, [x20]
1006a26b4:     	subs	x8, x8, #0x1
1006a26b8:     	str	x8, [x20]
1006a26bc:     	b.ne	0x1006a26d0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x454>
1006a26c0:     	ldr	x8, [x20, #0x8]
1006a26c4:     	ldr	x8, [x8, #0x30]
1006a26c8:     	mov	x0, x20
1006a26cc:     	blr	x8
1006a26d0:     	mov	x0, #0x0                ; =0
1006a26d4:     	cbz	x19, 0x1006a2700 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x484>
1006a26d8:     	ldr	x8, [x19]
1006a26dc:     	subs	x8, x8, #0x1
1006a26e0:     	str	x8, [x19]
1006a26e4:     	b.ne	0x1006a2700 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x484>
1006a26e8:     	ldr	x8, [x19, #0x8]
1006a26ec:     	ldr	x8, [x8, #0x30]
1006a26f0:     	mov	x20, x0
1006a26f4:     	mov	x0, x19
1006a26f8:     	blr	x8
1006a26fc:     	mov	x0, x20
1006a2700:     	ldur	x8, [x29, #-0x68]
1006a2704:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a2708:     	ldr	x9, [x9, #0x10]
1006a270c:     	ldr	x9, [x9]
1006a2710:     	cmp	x9, x8
1006a2714:     	b.ne	0x1006a3f98 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1d1c>
1006a2718:     	ldp	x29, x30, [sp, #0x150]
1006a271c:     	ldp	x20, x19, [sp, #0x140]
1006a2720:     	ldp	x22, x21, [sp, #0x130]
1006a2724:     	ldp	x24, x23, [sp, #0x120]
1006a2728:     	ldp	x26, x25, [sp, #0x110]
1006a272c:     	ldp	x28, x27, [sp, #0x100]
1006a2730:     	add	sp, sp, #0x160
1006a2734:     	ret
1006a2738:     	ldr	x8, [x20, #0x8]
1006a273c:     	ldr	x8, [x8, #0x30]
1006a2740:     	mov	x0, x20
1006a2744:     	blr	x8
1006a2748:     	ldr	x8, [x19]
1006a274c:     	subs	x8, x8, #0x1
1006a2750:     	str	x8, [x19]
1006a2754:     	b.ne	0x1006a2674 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x3f8>
1006a2758:     	ldr	x8, [x19, #0x8]
1006a275c:     	ldr	x8, [x8, #0x30]
1006a2760:     	mov	x0, x19
1006a2764:     	blr	x8
1006a2768:     	b	0x1006a2674 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x3f8>
1006a276c:     	ldr	x8, [x0, #0x8]
1006a2770:     	ldr	x8, [x8, #0x30]
1006a2774:     	blr	x8
1006a2778:     	ldr	x8, [x22]
1006a277c:     	subs	x8, x8, #0x1
1006a2780:     	str	x8, [x22]
1006a2784:     	b.ne	0x1006a25bc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x340>
1006a2788:     	b	0x1006a25ac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x330>
1006a278c:     	ldr	x8, [x0, #0x8]
1006a2790:     	ldr	x8, [x8, #0x30]
1006a2794:     	blr	x8
1006a2798:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a279c:     	ldr	x1, [x1, #0x98]
1006a27a0:     	mov	x0, x20
1006a27a4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006a27a8:     	cbnz	w0, 0x1006a2428 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1ac>
1006a27ac:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a27b0:     	ldr	x1, [x1, #0x230]
1006a27b4:     	mov	x0, x20
1006a27b8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006a27bc:     	cbz	w0, 0x1006a2878 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x5fc>
1006a27c0:     	cmn	w0, #0x1
1006a27c4:     	b.ne	0x1006a35c0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1344>
1006a27c8:     	mov	x26, #0x0               ; =0
1006a27cc:     	mov	x25, #0x0               ; =0
1006a27d0:     	mov	x28, #0x0               ; =0
1006a27d4:     	ldr	q0, [x21, #0x60]
1006a27d8:     	stur	q0, [x29, #-0xa0]
1006a27dc:     	ldr	x8, [x21, #0x70]
1006a27e0:     	stur	x8, [x29, #-0x90]
1006a27e4:     	stp	xzr, xzr, [x21, #0x68]
1006a27e8:     	str	xzr, [x21, #0x60]
1006a27ec:     	mov	w27, #0x22              ; =34
1006a27f0:     	b	0x1006a24a0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x224>
1006a27f4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a27f8:     	ldr	x2, [x8, #0xb28]
1006a27fc:     	mov	x0, x21
1006a2800:     	mov	x1, x20
1006a2804:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a2808:     	cbz	x0, 0x1006a284c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x5d0>
1006a280c:     	mov	x23, x0
1006a2810:     	mov	w8, #0x1c               ; =28
1006a2814:     	str	w8, [x22, #0x28]
1006a2818:     	mov	x0, x21
1006a281c:     	mov	x1, x23
1006a2820:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006a2824:     	mov	x24, x0
1006a2828:     	ldr	x8, [x23]
1006a282c:     	subs	x8, x8, #0x1
1006a2830:     	str	x8, [x23]
1006a2834:     	b.ne	0x1006a2848 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x5cc>
1006a2838:     	ldr	x8, [x23, #0x8]
1006a283c:     	ldr	x8, [x8, #0x30]
1006a2840:     	mov	x0, x23
1006a2844:     	blr	x8
1006a2848:     	cbnz	x24, 0x1006a2c64 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x9e8>
1006a284c:     	mov	x26, #0x0               ; =0
1006a2850:     	mov	x25, #0x0               ; =0
1006a2854:     	mov	x28, #0x0               ; =0
1006a2858:     	ldr	q0, [x21, #0x60]
1006a285c:     	stur	q0, [x29, #-0xa0]
1006a2860:     	ldr	x8, [x21, #0x70]
1006a2864:     	stur	x8, [x29, #-0x90]
1006a2868:     	stp	xzr, xzr, [x21, #0x68]
1006a286c:     	str	xzr, [x21, #0x60]
1006a2870:     	mov	w27, #0x1c              ; =28
1006a2874:     	b	0x1006a24a0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x224>
1006a2878:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a287c:     	ldr	x1, [x1, #0x200]
1006a2880:     	mov	x0, x20
1006a2884:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006a2888:     	cbz	w0, 0x1006a28c0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x644>
1006a288c:     	cmn	w0, #0x1
1006a2890:     	b.ne	0x1006a2908 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x68c>
1006a2894:     	mov	x26, #0x0               ; =0
1006a2898:     	mov	x25, #0x0               ; =0
1006a289c:     	mov	x28, #0x0               ; =0
1006a28a0:     	ldr	q0, [x21, #0x60]
1006a28a4:     	stur	q0, [x29, #-0xa0]
1006a28a8:     	ldr	x8, [x21, #0x70]
1006a28ac:     	stur	x8, [x29, #-0x90]
1006a28b0:     	stp	xzr, xzr, [x21, #0x68]
1006a28b4:     	str	xzr, [x21, #0x60]
1006a28b8:     	mov	w27, #0x25              ; =37
1006a28bc:     	b	0x1006a24a0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x224>
1006a28c0:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a28c4:     	ldr	x1, [x1, #0x2c0]
1006a28c8:     	mov	x0, x20
1006a28cc:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006a28d0:     	cbz	w0, 0x1006a29bc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x740>
1006a28d4:     	cmn	w0, #0x1
1006a28d8:     	b.ne	0x1006a2b38 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x8bc>
1006a28dc:     	mov	x26, #0x0               ; =0
1006a28e0:     	mov	x25, #0x0               ; =0
1006a28e4:     	mov	x28, #0x0               ; =0
1006a28e8:     	ldr	q0, [x21, #0x60]
1006a28ec:     	stur	q0, [x29, #-0xa0]
1006a28f0:     	ldr	x8, [x21, #0x70]
1006a28f4:     	stur	x8, [x29, #-0x90]
1006a28f8:     	stp	xzr, xzr, [x21, #0x68]
1006a28fc:     	str	xzr, [x21, #0x60]
1006a2900:     	mov	w27, #0x27              ; =39
1006a2904:     	b	0x1006a24a0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x224>
1006a2908:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a290c:     	cbz	x0, 0x1006a3c5c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x19e0>
1006a2910:     	mov	x23, x0
1006a2914:     	bl	0x1006a4890 <_module_var_accessor_backend$services$canvas_collaboration$document$math>
1006a2918:     	cbz	x0, 0x1006a3c68 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x19ec>
1006a291c:     	mov	x1, x0
1006a2920:     	mov	w25, #0x26              ; =38
1006a2924:     	str	w25, [x22, #0x28]
1006a2928:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a292c:     	ldr	x2, [x8, #0xba8]
1006a2930:     	mov	x0, x21
1006a2934:     	mov	x3, x20
1006a2938:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006a293c:     	cbz	x0, 0x1006a2990 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x714>
1006a2940:     	mov	x24, x0
1006a2944:     	ldr	x8, [x27]
1006a2948:     	ldr	x9, [x27, #0x98]
1006a294c:     	str	w25, [x22, #0x28]
1006a2950:     	stp	x0, x8, [x29, #-0x80]
1006a2954:     	stur	x9, [x29, #-0x70]
1006a2958:     	sub	x2, x29, #0x80
1006a295c:     	mov	x0, x21
1006a2960:     	mov	x1, x23
1006a2964:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a2968:     	mov	x23, x0
1006a296c:     	ldr	x8, [x24]
1006a2970:     	subs	x8, x8, #0x1
1006a2974:     	str	x8, [x24]
1006a2978:     	b.ne	0x1006a298c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x710>
1006a297c:     	ldr	x8, [x24, #0x8]
1006a2980:     	ldr	x8, [x8, #0x30]
1006a2984:     	mov	x0, x24
1006a2988:     	blr	x8
1006a298c:     	cbnz	x23, 0x1006a2a48 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x7cc>
1006a2990:     	mov	x26, #0x0               ; =0
1006a2994:     	mov	x25, #0x0               ; =0
1006a2998:     	mov	x28, #0x0               ; =0
1006a299c:     	ldr	q0, [x21, #0x60]
1006a29a0:     	stur	q0, [x29, #-0xa0]
1006a29a4:     	ldr	x8, [x21, #0x70]
1006a29a8:     	stur	x8, [x29, #-0x90]
1006a29ac:     	stp	xzr, xzr, [x21, #0x68]
1006a29b0:     	str	xzr, [x21, #0x60]
1006a29b4:     	mov	w27, #0x26              ; =38
1006a29b8:     	b	0x1006a24a0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x224>
1006a29bc:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a29c0:     	cbz	x0, 0x1006a3cfc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1a80>
1006a29c4:     	mov	x23, x0
1006a29c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a29cc:     	ldr	x8, [x8, #0x388]
1006a29d0:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a29d4:     	ldr	x25, [x25, #0x380]
1006a29d8:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a29dc:     	ldr	x26, [x26, #0x3a0]
1006a29e0:     	cmp	x20, x8
1006a29e4:     	csel	x24, x26, x25, eq
1006a29e8:     	mov	x0, x24
1006a29ec:     	bl	0x1006a1b3c <_CHECK_IF_TRUE>
1006a29f0:     	cmp	w0, #0x1
1006a29f4:     	b.eq	0x1006a2a18 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x79c>
1006a29f8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a29fc:     	ldr	x1, [x8, #0xbe0]
1006a2a00:     	mov	x0, x20
1006a2a04:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006a2a08:     	cmn	w0, #0x1
1006a2a0c:     	b.eq	0x1006a3748 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x14cc>
1006a2a10:     	cmp	w0, #0x0
1006a2a14:     	csel	x24, x25, x26, eq
1006a2a18:     	ldr	x8, [x27]
1006a2a1c:     	ldr	x9, [x27, #0xd0]
1006a2a20:     	mov	w10, #0x2a              ; =42
1006a2a24:     	str	w10, [x22, #0x28]
1006a2a28:     	stp	x24, x8, [x29, #-0x80]
1006a2a2c:     	stur	x9, [x29, #-0x70]
1006a2a30:     	sub	x2, x29, #0x80
1006a2a34:     	mov	x0, x21
1006a2a38:     	mov	x1, x23
1006a2a3c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a2a40:     	cbz	x0, 0x1006a3748 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x14cc>
1006a2a44:     	mov	x23, x0
1006a2a48:     	ldr	x8, [x23]
1006a2a4c:     	subs	x8, x8, #0x1
1006a2a50:     	str	x8, [x23]
1006a2a54:     	mov	x26, #0x0               ; =0
1006a2a58:     	mov	x25, #0x0               ; =0
1006a2a5c:     	mov	x28, #0x0               ; =0
1006a2a60:     	b.ne	0x1006a2a74 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x7f8>
1006a2a64:     	ldr	x8, [x23, #0x8]
1006a2a68:     	ldr	x8, [x8, #0x30]
1006a2a6c:     	mov	x0, x23
1006a2a70:     	blr	x8
1006a2a74:     	ldr	x0, [x21, #0x38]
1006a2a78:     	bl	0x1006a1170 <_popFrameStack>
1006a2a7c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a2a80:     	ldr	x8, [x8, #0x388]
1006a2a84:     	ldr	x9, [x8]
1006a2a88:     	add	x9, x9, #0x1
1006a2a8c:     	str	x9, [x8]
1006a2a90:     	cbz	x28, 0x1006a2ab4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x838>
1006a2a94:     	ldr	x8, [x28]
1006a2a98:     	subs	x8, x8, #0x1
1006a2a9c:     	str	x8, [x28]
1006a2aa0:     	b.ne	0x1006a2ab4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x838>
1006a2aa4:     	ldr	x8, [x28, #0x8]
1006a2aa8:     	ldr	x8, [x8, #0x30]
1006a2aac:     	mov	x0, x28
1006a2ab0:     	blr	x8
1006a2ab4:     	cbz	x25, 0x1006a2ad8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x85c>
1006a2ab8:     	ldr	x8, [x25]
1006a2abc:     	subs	x8, x8, #0x1
1006a2ac0:     	str	x8, [x25]
1006a2ac4:     	b.ne	0x1006a2ad8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x85c>
1006a2ac8:     	ldr	x8, [x25, #0x8]
1006a2acc:     	ldr	x8, [x8, #0x30]
1006a2ad0:     	mov	x0, x25
1006a2ad4:     	blr	x8
1006a2ad8:     	cbz	x26, 0x1006a2afc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x880>
1006a2adc:     	ldr	x8, [x26]
1006a2ae0:     	subs	x8, x8, #0x1
1006a2ae4:     	str	x8, [x26]
1006a2ae8:     	b.ne	0x1006a2afc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x880>
1006a2aec:     	ldr	x8, [x26, #0x8]
1006a2af0:     	ldr	x8, [x8, #0x30]
1006a2af4:     	mov	x0, x26
1006a2af8:     	blr	x8
1006a2afc:     	ldr	x8, [x20]
1006a2b00:     	subs	x8, x8, #0x1
1006a2b04:     	str	x8, [x20]
1006a2b08:     	b.ne	0x1006a2b1c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x8a0>
1006a2b0c:     	ldr	x8, [x20, #0x8]
1006a2b10:     	ldr	x8, [x8, #0x30]
1006a2b14:     	mov	x0, x20
1006a2b18:     	blr	x8
1006a2b1c:     	ldr	x8, [x19]
1006a2b20:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a2b24:     	ldr	x0, [x0, #0x388]
1006a2b28:     	subs	x8, x8, #0x1
1006a2b2c:     	str	x8, [x19]
1006a2b30:     	b.ne	0x1006a2700 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x484>
1006a2b34:     	b	0x1006a26e8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x46c>
1006a2b38:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a2b3c:     	cbz	x0, 0x1006a3d24 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1aa8>
1006a2b40:     	mov	x23, x0
1006a2b44:     	bl	0x1006a104c <_module_var_accessor_backend$services$canvas_collaboration$document$re>
1006a2b48:     	cbz	x0, 0x1006a3d30 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1ab4>
1006a2b4c:     	mov	x1, x0
1006a2b50:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a2b54:     	ldr	x2, [x8, #0xbb8]
1006a2b58:     	mov	x0, x21
1006a2b5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a2b60:     	cbz	x0, 0x1006a2c58 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x9dc>
1006a2b64:     	mov	x24, x0
1006a2b68:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a2b6c:     	ldr	x25, [x8, #0xbc0]
1006a2b70:     	bl	0x1006a104c <_module_var_accessor_backend$services$canvas_collaboration$document$re>
1006a2b74:     	cbz	x0, 0x1006a3e1c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1ba0>
1006a2b78:     	mov	x1, x0
1006a2b7c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a2b80:     	ldr	x2, [x8, #0xbc8]
1006a2b84:     	mov	x0, x21
1006a2b88:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a2b8c:     	cbz	x0, 0x1006a3774 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x14f8>
1006a2b90:     	mov	x26, x0
1006a2b94:     	mov	w8, #0x28               ; =40
1006a2b98:     	str	w8, [x22, #0x28]
1006a2b9c:     	stp	x25, x20, [x29, #-0x80]
1006a2ba0:     	stur	x0, [x29, #-0x70]
1006a2ba4:     	sub	x2, x29, #0x80
1006a2ba8:     	mov	x0, x21
1006a2bac:     	mov	x1, x24
1006a2bb0:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a2bb4:     	mov	x25, x0
1006a2bb8:     	ldr	x8, [x24]
1006a2bbc:     	subs	x8, x8, #0x1
1006a2bc0:     	str	x8, [x24]
1006a2bc4:     	b.eq	0x1006a37ec <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1570>
1006a2bc8:     	ldr	x8, [x26]
1006a2bcc:     	subs	x8, x8, #0x1
1006a2bd0:     	str	x8, [x26]
1006a2bd4:     	b.eq	0x1006a380c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1590>
1006a2bd8:     	cbz	x25, 0x1006a3820 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x15a4>
1006a2bdc:     	mov	x0, x25
1006a2be0:     	bl	0x1006a1b3c <_CHECK_IF_TRUE>
1006a2be4:     	mov	x24, x0
1006a2be8:     	ldr	x8, [x25]
1006a2bec:     	subs	x8, x8, #0x1
1006a2bf0:     	str	x8, [x25]
1006a2bf4:     	b.ne	0x1006a2c08 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x98c>
1006a2bf8:     	ldr	x8, [x25, #0x8]
1006a2bfc:     	ldr	x8, [x8, #0x30]
1006a2c00:     	mov	x0, x25
1006a2c04:     	blr	x8
1006a2c08:     	cmn	w24, #0x1
1006a2c0c:     	b.eq	0x1006a2c58 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x9dc>
1006a2c10:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a2c14:     	ldr	x8, [x8, #0x380]
1006a2c18:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a2c1c:     	ldr	x9, [x9, #0x3a0]
1006a2c20:     	cmp	w24, #0x0
1006a2c24:     	csel	x8, x9, x8, eq
1006a2c28:     	mov	w9, #0x28               ; =40
1006a2c2c:     	str	w9, [x22, #0x28]
1006a2c30:     	stur	x8, [x29, #-0x80]
1006a2c34:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a2c38:     	add	x8, x8, #0xbd0
1006a2c3c:     	ldr	q0, [x8]
1006a2c40:     	stur	q0, [x28, #0x8]
1006a2c44:     	sub	x2, x29, #0x80
1006a2c48:     	mov	x0, x21
1006a2c4c:     	mov	x1, x23
1006a2c50:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a2c54:     	cbnz	x0, 0x1006a2a44 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x7c8>
1006a2c58:     	mov	x26, #0x0               ; =0
1006a2c5c:     	mov	x25, #0x0               ; =0
1006a2c60:     	b	0x1006a3824 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x15a8>
1006a2c64:     	mov	x0, x24
1006a2c68:     	bl	0x1024948bc <_MAKE_ITERATOR>
1006a2c6c:     	mov	x23, x0
1006a2c70:     	ldr	x8, [x24]
1006a2c74:     	subs	x8, x8, #0x1
1006a2c78:     	str	x8, [x24]
1006a2c7c:     	b.ne	0x1006a2c90 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xa14>
1006a2c80:     	ldr	x8, [x24, #0x8]
1006a2c84:     	ldr	x8, [x8, #0x30]
1006a2c88:     	mov	x0, x24
1006a2c8c:     	blr	x8
1006a2c90:     	cbz	x23, 0x1006a284c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x5d0>
1006a2c94:     	mov	x24, #0x0               ; =0
1006a2c98:     	mov	x26, #0x0               ; =0
1006a2c9c:     	mov	x25, #0x0               ; =0
1006a2ca0:     	mov	x28, #0x0               ; =0
1006a2ca4:     	ldr	x8, [x23, #0x8]
1006a2ca8:     	ldr	x8, [x8, #0xe0]
1006a2cac:     	cbz	x8, 0x1006a3d48 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1acc>
1006a2cb0:     	mov	x0, x23
1006a2cb4:     	blr	x8
1006a2cb8:     	cbz	x0, 0x1006a3d58 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1adc>
1006a2cbc:     	str	x0, [sp, #0x30]
1006a2cc0:     	cbz	x24, 0x1006a2ce8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xa6c>
1006a2cc4:     	ldr	x8, [x24]
1006a2cc8:     	subs	x8, x8, #0x1
1006a2ccc:     	str	x8, [x24]
1006a2cd0:     	b.ne	0x1006a2ce8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xa6c>
1006a2cd4:     	ldr	x8, [x24, #0x8]
1006a2cd8:     	ldr	x8, [x8, #0x30]
1006a2cdc:     	mov	x0, x24
1006a2ce0:     	blr	x8
1006a2ce4:     	ldr	x0, [sp, #0x30]
1006a2ce8:     	bl	0x1024949bc <_MAKE_UNPACK_ITERATOR>
1006a2cec:     	cbz	x0, 0x1006a3a74 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x17f8>
1006a2cf0:     	mov	x24, x0
1006a2cf4:     	ldr	x8, [x0, #0x8]
1006a2cf8:     	ldr	x8, [x8, #0xe0]
1006a2cfc:     	blr	x8
1006a2d00:     	str	x0, [sp, #0x48]
1006a2d04:     	cbz	x0, 0x1006a3e50 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1bd4>
1006a2d08:     	ldr	x8, [x24, #0x8]
1006a2d0c:     	ldr	x8, [x8, #0xe0]
1006a2d10:     	mov	x0, x24
1006a2d14:     	blr	x8
1006a2d18:     	str	x0, [sp, #0x40]
1006a2d1c:     	cbz	x0, 0x1006a3e68 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1bec>
1006a2d20:     	sub	x1, x29, #0xa0
1006a2d24:     	mov	x0, x21
1006a2d28:     	mov	x2, x24
1006a2d2c:     	bl	0x1006a4350 <_UNPACK_ITERATOR_CHECK>
1006a2d30:     	tbz	w0, #0x0, 0x1006a3e84 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1c08>
1006a2d34:     	ldr	x8, [x24]
1006a2d38:     	subs	x8, x8, #0x1
1006a2d3c:     	str	x8, [x24]
1006a2d40:     	b.ne	0x1006a2d54 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xad8>
1006a2d44:     	ldr	x8, [x24, #0x8]
1006a2d48:     	ldr	x8, [x8, #0x30]
1006a2d4c:     	mov	x0, x24
1006a2d50:     	blr	x8
1006a2d54:     	ldr	x9, [sp, #0x48]
1006a2d58:     	ldr	x8, [x9]
1006a2d5c:     	add	x8, x8, #0x1
1006a2d60:     	str	x8, [x9]
1006a2d64:     	cbz	x28, 0x1006a2d88 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xb0c>
1006a2d68:     	ldr	x8, [x28]
1006a2d6c:     	subs	x8, x8, #0x1
1006a2d70:     	str	x8, [x28]
1006a2d74:     	b.ne	0x1006a2d88 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xb0c>
1006a2d78:     	ldr	x8, [x28, #0x8]
1006a2d7c:     	ldr	x8, [x8, #0x30]
1006a2d80:     	mov	x0, x28
1006a2d84:     	blr	x8
1006a2d88:     	ldp	x24, x28, [sp, #0x40]
1006a2d8c:     	ldr	x8, [x28]
1006a2d90:     	subs	x8, x8, #0x1
1006a2d94:     	str	x8, [x28]
1006a2d98:     	b.ne	0x1006a2dac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xb30>
1006a2d9c:     	ldr	x8, [x28, #0x8]
1006a2da0:     	ldr	x8, [x8, #0x30]
1006a2da4:     	mov	x0, x28
1006a2da8:     	blr	x8
1006a2dac:     	ldr	x8, [x24]
1006a2db0:     	add	x8, x8, #0x1
1006a2db4:     	str	x8, [x24]
1006a2db8:     	cbz	x25, 0x1006a2ddc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xb60>
1006a2dbc:     	ldr	x8, [x25]
1006a2dc0:     	subs	x8, x8, #0x1
1006a2dc4:     	str	x8, [x25]
1006a2dc8:     	b.ne	0x1006a2ddc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xb60>
1006a2dcc:     	ldr	x8, [x25, #0x8]
1006a2dd0:     	ldr	x8, [x8, #0x30]
1006a2dd4:     	mov	x0, x25
1006a2dd8:     	blr	x8
1006a2ddc:     	ldr	x8, [x24]
1006a2de0:     	subs	x8, x8, #0x1
1006a2de4:     	str	x8, [x24]
1006a2de8:     	b.ne	0x1006a2dfc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xb80>
1006a2dec:     	ldr	x8, [x24, #0x8]
1006a2df0:     	ldr	x8, [x8, #0x30]
1006a2df4:     	mov	x0, x24
1006a2df8:     	blr	x8
1006a2dfc:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a2e00:     	cbz	x0, 0x1006a3f34 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1cb8>
1006a2e04:     	mov	x24, x0
1006a2e08:     	mov	x0, x28
1006a2e0c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a2e10:     	ldr	x1, [x1, #0x2c0]
1006a2e14:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006a2e18:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a2e1c:     	ldr	x8, [x8, #0x380]
1006a2e20:     	cbz	w0, 0x1006a2e5c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xbe0>
1006a2e24:     	cmn	w0, #0x1
1006a2e28:     	b.eq	0x1006a39ec <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1770>
1006a2e2c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a2e30:     	ldr	x0, [x8, #0xb00]
1006a2e34:     	mov	x1, x28
1006a2e38:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
1006a2e3c:     	cmn	w0, #0x1
1006a2e40:     	b.eq	0x1006a39ec <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1770>
1006a2e44:     	cmp	w0, #0x0
1006a2e48:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a2e4c:     	ldr	x8, [x8, #0x380]
1006a2e50:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a2e54:     	ldr	x9, [x9, #0x3a0]
1006a2e58:     	csel	x8, x9, x8, eq
1006a2e5c:     	ldr	x9, [x27]
1006a2e60:     	ldr	x10, [x27, #0x18]
1006a2e64:     	mov	w11, #0x1d              ; =29
1006a2e68:     	str	w11, [x22, #0x28]
1006a2e6c:     	stp	x8, x9, [x29, #-0x80]
1006a2e70:     	stur	x10, [x29, #-0x70]
1006a2e74:     	sub	x2, x29, #0x80
1006a2e78:     	mov	x0, x21
1006a2e7c:     	mov	x1, x24
1006a2e80:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a2e84:     	cbz	x0, 0x1006a39ec <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1770>
1006a2e88:     	ldr	x8, [x0]
1006a2e8c:     	subs	x8, x8, #0x1
1006a2e90:     	str	x8, [x0]
1006a2e94:     	b.ne	0x1006a2ea4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xc28>
1006a2e98:     	ldr	x8, [x0, #0x8]
1006a2e9c:     	ldr	x8, [x8, #0x30]
1006a2ea0:     	blr	x8
1006a2ea4:     	bl	0x1006a104c <_module_var_accessor_backend$services$canvas_collaboration$document$re>
1006a2ea8:     	cbz	x0, 0x1006a3f4c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1cd0>
1006a2eac:     	mov	x1, x0
1006a2eb0:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a2eb4:     	ldr	x2, [x8, #0xb40]
1006a2eb8:     	mov	x0, x21
1006a2ebc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a2ec0:     	cbz	x0, 0x1006a3a9c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1820>
1006a2ec4:     	mov	x24, x0
1006a2ec8:     	str	x23, [sp, #0x28]
1006a2ecc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a2ed0:     	ldr	x23, [x8, #0xb48]
1006a2ed4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006a2ed8:     	add	x8, x8, #0xf78
1006a2edc:     	ldr	x9, [x8, #0x48]
1006a2ee0:     	str	x9, [sp, #0x38]
1006a2ee4:     	ldr	x2, [x8, #0x1b8]
1006a2ee8:     	mov	x0, x21
1006a2eec:     	mov	x1, x28
1006a2ef0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a2ef4:     	cbz	x0, 0x1006a3a10 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1794>
1006a2ef8:     	mov	x28, x0
1006a2efc:     	mov	w8, #0x1e               ; =30
1006a2f00:     	str	w8, [x22, #0x28]
1006a2f04:     	mov	x0, x21
1006a2f08:     	mov	x1, x28
1006a2f0c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006a2f10:     	mov	x25, x0
1006a2f14:     	ldr	x8, [x28]
1006a2f18:     	subs	x8, x8, #0x1
1006a2f1c:     	str	x8, [x28]
1006a2f20:     	b.ne	0x1006a2f34 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xcb8>
1006a2f24:     	ldr	x8, [x28, #0x8]
1006a2f28:     	ldr	x8, [x8, #0x30]
1006a2f2c:     	mov	x0, x28
1006a2f30:     	blr	x8
1006a2f34:     	cbz	x25, 0x1006a3a10 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1794>
1006a2f38:     	mov	w8, #0x1e               ; =30
1006a2f3c:     	str	w8, [x22, #0x28]
1006a2f40:     	ldr	x8, [sp, #0x38]
1006a2f44:     	stp	x23, x8, [x29, #-0x80]
1006a2f48:     	stur	x25, [x29, #-0x70]
1006a2f4c:     	sub	x2, x29, #0x80
1006a2f50:     	mov	x0, x21
1006a2f54:     	mov	x1, x24
1006a2f58:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a2f5c:     	mov	x23, x0
1006a2f60:     	ldr	x8, [x24]
1006a2f64:     	subs	x8, x8, #0x1
1006a2f68:     	str	x8, [x24]
1006a2f6c:     	ldr	x28, [sp, #0x48]
1006a2f70:     	b.eq	0x1006a2f8c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xd10>
1006a2f74:     	ldr	x8, [x25]
1006a2f78:     	subs	x8, x8, #0x1
1006a2f7c:     	str	x8, [x25]
1006a2f80:     	b.eq	0x1006a2fac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xd30>
1006a2f84:     	cbnz	x23, 0x1006a2fc0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xd44>
1006a2f88:     	b	0x1006a3ac0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1844>
1006a2f8c:     	ldr	x8, [x24, #0x8]
1006a2f90:     	ldr	x8, [x8, #0x30]
1006a2f94:     	mov	x0, x24
1006a2f98:     	blr	x8
1006a2f9c:     	ldr	x8, [x25]
1006a2fa0:     	subs	x8, x8, #0x1
1006a2fa4:     	str	x8, [x25]
1006a2fa8:     	b.ne	0x1006a2f84 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xd08>
1006a2fac:     	ldr	x8, [x25, #0x8]
1006a2fb0:     	ldr	x8, [x8, #0x30]
1006a2fb4:     	mov	x0, x25
1006a2fb8:     	blr	x8
1006a2fbc:     	cbz	x23, 0x1006a3ac0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1844>
1006a2fc0:     	cbz	x26, 0x1006a2fe4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xd68>
1006a2fc4:     	ldr	x8, [x26]
1006a2fc8:     	subs	x8, x8, #0x1
1006a2fcc:     	str	x8, [x26]
1006a2fd0:     	b.ne	0x1006a2fe4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xd68>
1006a2fd4:     	ldr	x8, [x26, #0x8]
1006a2fd8:     	ldr	x8, [x8, #0x30]
1006a2fdc:     	mov	x0, x26
1006a2fe0:     	blr	x8
1006a2fe4:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a2fe8:     	cbz	x0, 0x1006a3f64 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1ce8>
1006a2fec:     	mov	x25, x0
1006a2ff0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006a2ff4:     	ldr	x0, [x8, #0x938]
1006a2ff8:     	ldr	x24, [x0, #0x20]
1006a2ffc:     	ldrb	w8, [x24, #0xa]
1006a3000:     	str	x23, [sp, #0x38]
1006a3004:     	mov	w26, #0x20              ; =32
1006a3008:     	cbz	w8, 0x1006a355c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x12e0>
1006a300c:     	ldr	w8, [x24, #0xc]
1006a3010:     	adrp	x11, 0x1025c9000 <__MergedGlobals+0x9c>
1006a3014:     	cbnz	w8, 0x1006a302c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xdb0>
1006a3018:     	adrp	x10, 0x1025c9000 <__MergedGlobals+0x9c>
1006a301c:     	ldr	w8, [x10, #0x720]
1006a3020:     	add	w9, w8, #0x1
1006a3024:     	str	w9, [x10, #0x720]
1006a3028:     	str	w8, [x24, #0xc]
1006a302c:     	ldr	w9, [x11, #0x730]
1006a3030:     	cmp	w8, w9
1006a3034:     	b.ne	0x1006a3044 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xdc8>
1006a3038:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a303c:     	ldr	x0, [x8, #0xa70]
1006a3040:     	b	0x1006a3064 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xde8>
1006a3044:     	str	w8, [x11, #0x730]
1006a3048:     	adrp	x23, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a304c:     	add	x23, x23, #0xa70
1006a3050:     	ldr	x1, [x23, #0xe0]
1006a3054:     	ldr	x2, [x1, #0x18]
1006a3058:     	mov	x0, x24
1006a305c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006a3060:     	str	x0, [x23]
1006a3064:     	tbnz	x0, #0x3f, 0x1006a35a4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1328>
1006a3068:     	ldrb	w8, [x24, #0x9]
1006a306c:     	mov	w9, #0x1                ; =1
1006a3070:     	lsl	x8, x9, x8
1006a3074:     	add	x8, x24, x8
1006a3078:     	add	x23, x8, #0x20
1006a307c:     	add	x8, x23, x0, lsl #4
1006a3080:     	ldr	x0, [x8, #0x8]
1006a3084:     	cbz	x0, 0x1006a356c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x12f0>
1006a3088:     	ldr	x23, [sp, #0x38]
1006a308c:     	mov	x1, x23
1006a3090:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1006a3094:     	cbz	w0, 0x1006a30ac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xe30>
1006a3098:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a309c:     	ldr	x8, [x8, #0x380]
1006a30a0:     	cmn	w0, #0x1
1006a30a4:     	b.ne	0x1006a315c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xee0>
1006a30a8:     	b	0x1006a39cc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1750>
1006a30ac:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a30b0:     	ldr	x2, [x8, #0xb58]
1006a30b4:     	mov	x0, x21
1006a30b8:     	mov	x1, x23
1006a30bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a30c0:     	cbz	x0, 0x1006a39cc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1750>
1006a30c4:     	mov	x26, x0
1006a30c8:     	mov	w8, #0x1f               ; =31
1006a30cc:     	str	w8, [x22, #0x28]
1006a30d0:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a30d4:     	ldr	x2, [x8, #0xb60]
1006a30d8:     	mov	x0, x21
1006a30dc:     	mov	x1, x26
1006a30e0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006a30e4:     	mov	x24, x0
1006a30e8:     	ldr	x8, [x26]
1006a30ec:     	subs	x8, x8, #0x1
1006a30f0:     	str	x8, [x26]
1006a30f4:     	b.ne	0x1006a3108 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xe8c>
1006a30f8:     	ldr	x8, [x26, #0x8]
1006a30fc:     	ldr	x8, [x8, #0x30]
1006a3100:     	mov	x0, x26
1006a3104:     	blr	x8
1006a3108:     	cbz	x24, 0x1006a39cc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1750>
1006a310c:     	mov	x0, x24
1006a3110:     	bl	0x1006a1b3c <_CHECK_IF_TRUE>
1006a3114:     	mov	x26, x0
1006a3118:     	ldr	x8, [x24]
1006a311c:     	subs	x8, x8, #0x1
1006a3120:     	str	x8, [x24]
1006a3124:     	b.ne	0x1006a3138 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xebc>
1006a3128:     	ldr	x8, [x24, #0x8]
1006a312c:     	ldr	x8, [x8, #0x30]
1006a3130:     	mov	x0, x24
1006a3134:     	blr	x8
1006a3138:     	cmn	w26, #0x1
1006a313c:     	b.eq	0x1006a39cc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1750>
1006a3140:     	cmp	w26, #0x0
1006a3144:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a3148:     	ldr	x8, [x8, #0x380]
1006a314c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a3150:     	ldr	x9, [x9, #0x3a0]
1006a3154:     	csel	x8, x9, x8, eq
1006a3158:     	mov	w26, #0x20              ; =32
1006a315c:     	mov	w9, #0x1f               ; =31
1006a3160:     	str	w9, [x22, #0x28]
1006a3164:     	stur	x8, [x29, #-0x80]
1006a3168:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a316c:     	add	x8, x8, #0xb68
1006a3170:     	ldr	q0, [x8]
1006a3174:     	sub	x8, x29, #0x80
1006a3178:     	stur	q0, [x8, #0x8]
1006a317c:     	sub	x2, x29, #0x80
1006a3180:     	mov	x0, x21
1006a3184:     	mov	x1, x25
1006a3188:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a318c:     	cbz	x0, 0x1006a39cc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1750>
1006a3190:     	ldr	x8, [x0]
1006a3194:     	subs	x8, x8, #0x1
1006a3198:     	str	x8, [x0]
1006a319c:     	b.ne	0x1006a31ac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xf30>
1006a31a0:     	ldr	x8, [x0, #0x8]
1006a31a4:     	ldr	x8, [x8, #0x30]
1006a31a8:     	blr	x8
1006a31ac:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a31b0:     	cbz	x0, 0x1006a3f7c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1d00>
1006a31b4:     	mov	x25, x0
1006a31b8:     	bl	0x1006a44dc <_module_var_accessor_backend$services$canvas_collaboration$document$PRIVATE_FIELDS>
1006a31bc:     	cbz	x0, 0x1006a3e44 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1bc8>
1006a31c0:     	mov	x1, x0
1006a31c4:     	str	w26, [x22, #0x28]
1006a31c8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a31cc:     	ldr	x2, [x8, #0xaf8]
1006a31d0:     	mov	x0, x21
1006a31d4:     	mov	x3, x28
1006a31d8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006a31dc:     	cbz	x0, 0x1006a39ac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1730>
1006a31e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a31e4:     	ldr	x8, [x8, #0x3a0]
1006a31e8:     	cmp	x0, x8
1006a31ec:     	b.eq	0x1006a327c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1000>
1006a31f0:     	mov	w24, #0x0               ; =0
1006a31f4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a31f8:     	ldr	x8, [x8, #0x380]
1006a31fc:     	cmp	x0, x8
1006a3200:     	b.eq	0x1006a32ac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1030>
1006a3204:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a3208:     	ldr	x8, [x8, #0x388]
1006a320c:     	cmp	x0, x8
1006a3210:     	b.eq	0x1006a32ac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1030>
1006a3214:     	ldr	x8, [x0, #0x8]
1006a3218:     	ldr	x9, [x8, #0x60]
1006a321c:     	cbz	x9, 0x1006a3238 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xfbc>
1006a3220:     	ldr	x9, [x9, #0x48]
1006a3224:     	cbz	x9, 0x1006a3238 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xfbc>
1006a3228:     	mov	x23, x0
1006a322c:     	blr	x9
1006a3230:     	sxtw	x0, w0
1006a3234:     	b	0x1006a326c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xff0>
1006a3238:     	ldr	x9, [x8, #0x70]
1006a323c:     	cbz	x9, 0x1006a3254 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xfd8>
1006a3240:     	ldr	x9, [x9]
1006a3244:     	cbz	x9, 0x1006a3254 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xfd8>
1006a3248:     	mov	x23, x0
1006a324c:     	blr	x9
1006a3250:     	b	0x1006a326c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xff0>
1006a3254:     	ldr	x8, [x8, #0x68]
1006a3258:     	cbz	x8, 0x1006a327c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1000>
1006a325c:     	ldr	x8, [x8]
1006a3260:     	cbz	x8, 0x1006a3554 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x12d8>
1006a3264:     	mov	x23, x0
1006a3268:     	blr	x8
1006a326c:     	cmp	x0, #0x0
1006a3270:     	b.le	0x1006a32a0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1024>
1006a3274:     	mov	w24, #0x1               ; =1
1006a3278:     	b	0x1006a32a4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1028>
1006a327c:     	mov	w24, #0x1               ; =1
1006a3280:     	ldr	x8, [x0]
1006a3284:     	subs	x8, x8, #0x1
1006a3288:     	str	x8, [x0]
1006a328c:     	b.ne	0x1006a32bc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1040>
1006a3290:     	ldr	x8, [x0, #0x8]
1006a3294:     	ldr	x8, [x8, #0x30]
1006a3298:     	blr	x8
1006a329c:     	b	0x1006a32bc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1040>
1006a32a0:     	csetm	w24, ne
1006a32a4:     	mov	x0, x23
1006a32a8:     	ldr	x23, [sp, #0x38]
1006a32ac:     	ldr	x8, [x0]
1006a32b0:     	subs	x8, x8, #0x1
1006a32b4:     	str	x8, [x0]
1006a32b8:     	b.eq	0x1006a3290 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1014>
1006a32bc:     	cbz	w24, 0x1006a32d4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1058>
1006a32c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a32c4:     	ldr	x8, [x8, #0x380]
1006a32c8:     	cmn	w24, #0x1
1006a32cc:     	b.ne	0x1006a3410 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1194>
1006a32d0:     	b	0x1006a39ac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1730>
1006a32d4:     	bl	0x1006a44dc <_module_var_accessor_backend$services$canvas_collaboration$document$PRIVATE_FIELDS>
1006a32d8:     	cbz	x0, 0x1006a3e44 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1bc8>
1006a32dc:     	mov	x1, x0
1006a32e0:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a32e4:     	ldr	x2, [x8, #0xaf8]
1006a32e8:     	mov	x0, x21
1006a32ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a32f0:     	cbz	x0, 0x1006a39ac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1730>
1006a32f4:     	mov	x24, x0
1006a32f8:     	bl	0x1006a104c <_module_var_accessor_backend$services$canvas_collaboration$document$re>
1006a32fc:     	cbz	x0, 0x1006a3fec <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1d70>
1006a3300:     	mov	x1, x0
1006a3304:     	adrp	x10, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3308:     	add	x10, x10, #0xb40
1006a330c:     	ldr	x8, [x10, #0x40]
1006a3310:     	adrp	x9, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006a3314:     	add	x9, x9, #0xf78
1006a3318:     	ldr	x9, [x9, #0x48]
1006a331c:     	str	w26, [x22, #0x28]
1006a3320:     	stp	x8, x9, [x29, #-0x80]
1006a3324:     	stur	x28, [x29, #-0x70]
1006a3328:     	ldr	x2, [x10]
1006a332c:     	sub	x3, x29, #0x80
1006a3330:     	mov	x0, x21
1006a3334:     	bl	0x1025756f8 <_CALL_METHOD_WITH_ARGS3>
1006a3338:     	cbz	x0, 0x1006a3bd0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1954>
1006a333c:     	mov	x28, x0
1006a3340:     	str	w26, [x22, #0x28]
1006a3344:     	mov	x0, x21
1006a3348:     	mov	x1, x24
1006a334c:     	mov	x2, x28
1006a3350:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006a3354:     	mov	x26, x0
1006a3358:     	ldr	x8, [x24]
1006a335c:     	subs	x8, x8, #0x1
1006a3360:     	str	x8, [x24]
1006a3364:     	b.eq	0x1006a3380 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1104>
1006a3368:     	ldr	x8, [x28]
1006a336c:     	subs	x8, x8, #0x1
1006a3370:     	str	x8, [x28]
1006a3374:     	b.eq	0x1006a33a0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1124>
1006a3378:     	cbnz	x26, 0x1006a33b4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1138>
1006a337c:     	b	0x1006a3c10 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1994>
1006a3380:     	ldr	x8, [x24, #0x8]
1006a3384:     	ldr	x8, [x8, #0x30]
1006a3388:     	mov	x0, x24
1006a338c:     	blr	x8
1006a3390:     	ldr	x8, [x28]
1006a3394:     	subs	x8, x8, #0x1
1006a3398:     	str	x8, [x28]
1006a339c:     	b.ne	0x1006a3378 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x10fc>
1006a33a0:     	ldr	x8, [x28, #0x8]
1006a33a4:     	ldr	x8, [x8, #0x30]
1006a33a8:     	mov	x0, x28
1006a33ac:     	blr	x8
1006a33b0:     	cbz	x26, 0x1006a3c10 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1994>
1006a33b4:     	mov	x0, x26
1006a33b8:     	bl	0x1006a1b3c <_CHECK_IF_TRUE>
1006a33bc:     	ldr	x8, [x26]
1006a33c0:     	subs	x8, x8, #0x1
1006a33c4:     	str	x8, [x26]
1006a33c8:     	ldr	x28, [sp, #0x48]
1006a33cc:     	b.ne	0x1006a33ec <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1170>
1006a33d0:     	ldr	x8, [x26, #0x8]
1006a33d4:     	ldr	x8, [x8, #0x30]
1006a33d8:     	mov	x23, x0
1006a33dc:     	mov	x0, x26
1006a33e0:     	blr	x8
1006a33e4:     	mov	x0, x23
1006a33e8:     	ldr	x23, [sp, #0x38]
1006a33ec:     	cmn	w0, #0x1
1006a33f0:     	b.eq	0x1006a39ac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1730>
1006a33f4:     	cmp	w0, #0x0
1006a33f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a33fc:     	ldr	x8, [x8, #0x380]
1006a3400:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a3404:     	ldr	x9, [x9, #0x3a0]
1006a3408:     	csel	x8, x9, x8, eq
1006a340c:     	mov	w26, #0x20              ; =32
1006a3410:     	adrp	x10, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3414:     	add	x10, x10, #0xb68
1006a3418:     	ldr	x9, [x10]
1006a341c:     	ldr	x10, [x10, #0x20]
1006a3420:     	str	w26, [x22, #0x28]
1006a3424:     	stp	x8, x9, [x29, #-0x80]
1006a3428:     	stur	x10, [x29, #-0x70]
1006a342c:     	sub	x2, x29, #0x80
1006a3430:     	mov	x0, x21
1006a3434:     	mov	x1, x25
1006a3438:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a343c:     	cbz	x0, 0x1006a39ac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1730>
1006a3440:     	ldr	x8, [x0]
1006a3444:     	subs	x8, x8, #0x1
1006a3448:     	str	x8, [x0]
1006a344c:     	b.ne	0x1006a345c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x11e0>
1006a3450:     	ldr	x8, [x0, #0x8]
1006a3454:     	ldr	x8, [x8, #0x30]
1006a3458:     	blr	x8
1006a345c:     	bl	0x1006a4600 <_module_var_accessor_backend$services$canvas_collaboration$document$validate_value>
1006a3460:     	cbz	x0, 0x1006a3f9c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1d20>
1006a3464:     	cbz	x19, 0x1006a3ae4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1868>
1006a3468:     	mov	x24, x0
1006a346c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006a3470:     	add	x8, x8, #0xf78
1006a3474:     	ldr	x1, [x8, #0x18]
1006a3478:     	mov	x0, x19
1006a347c:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
1006a3480:     	cbz	x0, 0x1006a3a54 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x17d8>
1006a3484:     	mov	x25, x0
1006a3488:     	mov	w8, #0x21               ; =33
1006a348c:     	str	w8, [x22, #0x28]
1006a3490:     	ldr	x8, [sp, #0x40]
1006a3494:     	stp	x8, x0, [x29, #-0x80]
1006a3498:     	sub	x2, x29, #0x80
1006a349c:     	mov	x0, x21
1006a34a0:     	mov	x1, x24
1006a34a4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006a34a8:     	ldr	x8, [x25]
1006a34ac:     	subs	x8, x8, #0x1
1006a34b0:     	str	x8, [x25]
1006a34b4:     	b.ne	0x1006a34d4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1258>
1006a34b8:     	ldr	x8, [x25, #0x8]
1006a34bc:     	ldr	x8, [x8, #0x30]
1006a34c0:     	mov	x23, x0
1006a34c4:     	mov	x0, x25
1006a34c8:     	blr	x8
1006a34cc:     	mov	x0, x23
1006a34d0:     	ldr	x23, [sp, #0x38]
1006a34d4:     	cbz	x0, 0x1006a3a54 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x17d8>
1006a34d8:     	ldr	x8, [x0]
1006a34dc:     	subs	x8, x8, #0x1
1006a34e0:     	str	x8, [x0]
1006a34e4:     	b.ne	0x1006a34f4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1278>
1006a34e8:     	ldr	x8, [x0, #0x8]
1006a34ec:     	ldr	x8, [x8, #0x30]
1006a34f0:     	blr	x8
1006a34f4:     	ldr	x23, [x21, #0x10]
1006a34f8:     	ldr	x8, [x23, #0x28]
1006a34fc:     	add	x8, x8, #0x160
1006a3500:     	ldar	w8, [x8]
1006a3504:     	cbnz	w8, 0x1006a3514 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1298>
1006a3508:     	add	x8, x23, #0x78
1006a350c:     	ldar	w8, [x8]
1006a3510:     	cbz	w8, 0x1006a3524 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x12a8>
1006a3514:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1006a3518:     	tbz	w0, #0x1f, 0x1006a3524 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x12a8>
1006a351c:     	ldur	x8, [x21, #0x60]
1006a3520:     	cbnz	x8, 0x1006a3fc8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1d4c>
1006a3524:     	add	x8, x23, #0x68
1006a3528:     	ldar	w8, [x8]
1006a352c:     	cbz	w8, 0x1006a353c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x12c0>
1006a3530:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1006a3534:     	mov	x0, x21
1006a3538:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1006a353c:     	ldr	x1, [x21, #0x90]
1006a3540:     	ldp	x24, x26, [sp, #0x30]
1006a3544:     	ldr	x25, [sp, #0x40]
1006a3548:     	ldr	x23, [sp, #0x28]
1006a354c:     	cbz	x1, 0x1006a2ca4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xa28>
1006a3550:     	b	0x1006a3fb8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1d3c>
1006a3554:     	mov	w24, #0x1               ; =1
1006a3558:     	b	0x1006a32a8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x102c>
1006a355c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3560:     	ldr	x1, [x8, #0xb50]
1006a3564:     	bl	0x1006a0e98 <_GET_STRING_DICT_VALUE>
1006a3568:     	b	0x1006a359c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1320>
1006a356c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3570:     	add	x8, x8, #0xa70
1006a3574:     	ldr	x1, [x8, #0xe0]
1006a3578:     	ldr	x2, [x1, #0x18]
1006a357c:     	mov	x0, x24
1006a3580:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006a3584:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3588:     	add	x8, x8, #0xa70
1006a358c:     	str	x0, [x8]
1006a3590:     	tbnz	x0, #0x3f, 0x1006a35a4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1328>
1006a3594:     	add	x8, x23, x0, lsl #4
1006a3598:     	ldr	x0, [x8, #0x8]
1006a359c:     	ldr	x28, [sp, #0x48]
1006a35a0:     	cbnz	x0, 0x1006a3088 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xe0c>
1006a35a4:     	sub	x1, x29, #0xa0
1006a35a8:     	sub	x2, x29, #0x80
1006a35ac:     	mov	x0, x21
1006a35b0:     	bl	0x102494cc0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value.cold.1>
1006a35b4:     	tbnz	w0, #0x0, 0x1006a3cf4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1a78>
1006a35b8:     	ldur	x0, [x29, #-0x80]
1006a35bc:     	b	0x1006a3088 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0xe0c>
1006a35c0:     	mov	x0, x20
1006a35c4:     	bl	0x1024948bc <_MAKE_ITERATOR>
1006a35c8:     	cbz	x0, 0x1006a37c0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1544>
1006a35cc:     	mov	x23, x0
1006a35d0:     	mov	x28, x0
1006a35d4:     	cbz	x19, 0x1006a3848 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x15cc>
1006a35d8:     	mov	x24, #0x0               ; =0
1006a35dc:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006a35e0:     	add	x27, x27, #0xf78
1006a35e4:     	b	0x1006a35f8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x137c>
1006a35e8:     	ldr	x1, [x21, #0x90]
1006a35ec:     	mov	x24, x25
1006a35f0:     	mov	x23, x28
1006a35f4:     	cbnz	x1, 0x1006a3cac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1a30>
1006a35f8:     	ldr	x8, [x23, #0x8]
1006a35fc:     	ldr	x8, [x8, #0xe0]
1006a3600:     	cbz	x8, 0x1006a4018 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1d9c>
1006a3604:     	mov	x0, x23
1006a3608:     	blr	x8
1006a360c:     	cbz	x0, 0x1006a402c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1db0>
1006a3610:     	mov	x25, x0
1006a3614:     	cbz	x24, 0x1006a3668 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x13ec>
1006a3618:     	ldr	x8, [x24]
1006a361c:     	subs	x8, x8, #0x1
1006a3620:     	str	x8, [x24]
1006a3624:     	b.ne	0x1006a3638 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x13bc>
1006a3628:     	ldr	x8, [x24, #0x8]
1006a362c:     	ldr	x8, [x8, #0x30]
1006a3630:     	mov	x0, x24
1006a3634:     	blr	x8
1006a3638:     	ldr	x8, [x25]
1006a363c:     	add	x8, x8, #0x1
1006a3640:     	str	x8, [x25]
1006a3644:     	ldr	x8, [x24]
1006a3648:     	subs	x8, x8, #0x1
1006a364c:     	str	x8, [x24]
1006a3650:     	b.ne	0x1006a3674 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x13f8>
1006a3654:     	ldr	x8, [x24, #0x8]
1006a3658:     	ldr	x8, [x8, #0x30]
1006a365c:     	mov	x0, x24
1006a3660:     	blr	x8
1006a3664:     	b	0x1006a3674 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x13f8>
1006a3668:     	ldr	x8, [x25]
1006a366c:     	add	x8, x8, #0x1
1006a3670:     	str	x8, [x25]
1006a3674:     	bl	0x1006a4600 <_module_var_accessor_backend$services$canvas_collaboration$document$validate_value>
1006a3678:     	cbz	x0, 0x1006a3c90 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1a14>
1006a367c:     	mov	x26, x0
1006a3680:     	ldr	x1, [x27, #0x18]
1006a3684:     	mov	x0, x19
1006a3688:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
1006a368c:     	cbz	x0, 0x1006a3954 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x16d8>
1006a3690:     	mov	x24, x0
1006a3694:     	mov	w8, #0x24               ; =36
1006a3698:     	str	w8, [x22, #0x28]
1006a369c:     	stp	x25, x0, [x29, #-0x80]
1006a36a0:     	sub	x2, x29, #0x80
1006a36a4:     	mov	x0, x21
1006a36a8:     	mov	x1, x26
1006a36ac:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006a36b0:     	ldr	x8, [x24]
1006a36b4:     	subs	x8, x8, #0x1
1006a36b8:     	str	x8, [x24]
1006a36bc:     	b.ne	0x1006a36dc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1460>
1006a36c0:     	ldr	x8, [x24, #0x8]
1006a36c4:     	ldr	x8, [x8, #0x30]
1006a36c8:     	mov	x23, x0
1006a36cc:     	mov	x0, x24
1006a36d0:     	blr	x8
1006a36d4:     	mov	x0, x23
1006a36d8:     	mov	x23, x28
1006a36dc:     	cbz	x0, 0x1006a3954 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x16d8>
1006a36e0:     	ldr	x8, [x0]
1006a36e4:     	subs	x8, x8, #0x1
1006a36e8:     	str	x8, [x0]
1006a36ec:     	b.ne	0x1006a36fc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1480>
1006a36f0:     	ldr	x8, [x0, #0x8]
1006a36f4:     	ldr	x8, [x8, #0x30]
1006a36f8:     	blr	x8
1006a36fc:     	ldr	x23, [x21, #0x10]
1006a3700:     	ldr	x8, [x23, #0x28]
1006a3704:     	add	x8, x8, #0x160
1006a3708:     	ldar	w8, [x8]
1006a370c:     	cbnz	w8, 0x1006a371c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x14a0>
1006a3710:     	add	x8, x23, #0x78
1006a3714:     	ldar	w8, [x8]
1006a3718:     	cbz	w8, 0x1006a372c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x14b0>
1006a371c:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1006a3720:     	tbz	w0, #0x1f, 0x1006a372c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x14b0>
1006a3724:     	ldur	x8, [x21, #0x60]
1006a3728:     	cbnz	x8, 0x1006a3cbc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1a40>
1006a372c:     	add	x8, x23, #0x68
1006a3730:     	ldar	w8, [x8]
1006a3734:     	cbz	w8, 0x1006a35e8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x136c>
1006a3738:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1006a373c:     	mov	x0, x21
1006a3740:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1006a3744:     	b	0x1006a35e8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x136c>
1006a3748:     	mov	x26, #0x0               ; =0
1006a374c:     	mov	x25, #0x0               ; =0
1006a3750:     	mov	x28, #0x0               ; =0
1006a3754:     	ldr	q0, [x21, #0x60]
1006a3758:     	stur	q0, [x29, #-0xa0]
1006a375c:     	ldr	x8, [x21, #0x70]
1006a3760:     	stur	x8, [x29, #-0x90]
1006a3764:     	stp	xzr, xzr, [x21, #0x68]
1006a3768:     	str	xzr, [x21, #0x60]
1006a376c:     	mov	w27, #0x2a              ; =42
1006a3770:     	b	0x1006a24a0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x224>
1006a3774:     	ldr	q0, [x21, #0x60]
1006a3778:     	stur	q0, [x29, #-0xa0]
1006a377c:     	ldr	x8, [x21, #0x70]
1006a3780:     	stur	x8, [x29, #-0x90]
1006a3784:     	stp	xzr, xzr, [x21, #0x68]
1006a3788:     	str	xzr, [x21, #0x60]
1006a378c:     	ldr	x8, [x24]
1006a3790:     	subs	x8, x8, #0x1
1006a3794:     	str	x8, [x24]
1006a3798:     	b.ne	0x1006a37ac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1530>
1006a379c:     	ldr	x8, [x24, #0x8]
1006a37a0:     	ldr	x8, [x8, #0x30]
1006a37a4:     	mov	x0, x24
1006a37a8:     	blr	x8
1006a37ac:     	mov	x26, #0x0               ; =0
1006a37b0:     	mov	x25, #0x0               ; =0
1006a37b4:     	mov	x28, #0x0               ; =0
1006a37b8:     	mov	w27, #0x28              ; =40
1006a37bc:     	b	0x1006a24a0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x224>
1006a37c0:     	mov	x26, #0x0               ; =0
1006a37c4:     	mov	x25, #0x0               ; =0
1006a37c8:     	mov	x28, #0x0               ; =0
1006a37cc:     	ldr	q0, [x21, #0x60]
1006a37d0:     	stur	q0, [x29, #-0xa0]
1006a37d4:     	ldr	x8, [x21, #0x70]
1006a37d8:     	stur	x8, [x29, #-0x90]
1006a37dc:     	stp	xzr, xzr, [x21, #0x68]
1006a37e0:     	str	xzr, [x21, #0x60]
1006a37e4:     	mov	w27, #0x23              ; =35
1006a37e8:     	b	0x1006a24a0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x224>
1006a37ec:     	ldr	x8, [x24, #0x8]
1006a37f0:     	ldr	x8, [x8, #0x30]
1006a37f4:     	mov	x0, x24
1006a37f8:     	blr	x8
1006a37fc:     	ldr	x8, [x26]
1006a3800:     	subs	x8, x8, #0x1
1006a3804:     	str	x8, [x26]
1006a3808:     	b.ne	0x1006a2bd8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x95c>
1006a380c:     	ldr	x8, [x26, #0x8]
1006a3810:     	ldr	x8, [x8, #0x30]
1006a3814:     	mov	x0, x26
1006a3818:     	blr	x8
1006a381c:     	cbnz	x25, 0x1006a2bdc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x960>
1006a3820:     	mov	x26, #0x0               ; =0
1006a3824:     	mov	x28, #0x0               ; =0
1006a3828:     	ldr	q0, [x21, #0x60]
1006a382c:     	stur	q0, [x29, #-0xa0]
1006a3830:     	ldr	x8, [x21, #0x70]
1006a3834:     	stur	x8, [x29, #-0x90]
1006a3838:     	stp	xzr, xzr, [x21, #0x68]
1006a383c:     	str	xzr, [x21, #0x60]
1006a3840:     	mov	w27, #0x28              ; =40
1006a3844:     	b	0x1006a24a0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x224>
1006a3848:     	ldr	x8, [x23, #0x8]
1006a384c:     	ldr	x8, [x8, #0xe0]
1006a3850:     	cbz	x8, 0x1006a4014 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1d98>
1006a3854:     	mov	x0, x23
1006a3858:     	blr	x8
1006a385c:     	cbz	x0, 0x1006a3998 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x171c>
1006a3860:     	mov	x25, x0
1006a3864:     	ldr	x8, [x0]
1006a3868:     	add	x8, x8, #0x1
1006a386c:     	str	x8, [x0]
1006a3870:     	bl	0x1006a4600 <_module_var_accessor_backend$services$canvas_collaboration$document$validate_value>
1006a3874:     	cbz	x0, 0x1006a3c90 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1a14>
1006a3878:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a387c:     	ldr	x2, [x8, #0xb98]
1006a3880:     	sub	x1, x29, #0xa0
1006a3884:     	mov	x0, x21
1006a3888:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006a388c:     	ldur	x8, [x29, #-0xa0]
1006a3890:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a3894:     	ldr	x23, [x23, #0x388]
1006a3898:     	cmp	x8, x23
1006a389c:     	b.eq	0x1006a38bc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1640>
1006a38a0:     	cbz	x8, 0x1006a38bc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1640>
1006a38a4:     	sub	x8, x29, #0xa0
1006a38a8:     	sub	x1, x29, #0xa0
1006a38ac:     	orr	x2, x8, #0x8
1006a38b0:     	add	x3, x8, #0x10
1006a38b4:     	mov	x0, x21
1006a38b8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006a38bc:     	ldur	x24, [x29, #-0x98]
1006a38c0:     	ldr	x26, [x21, #0x140]
1006a38c4:     	mov	w27, #0x24              ; =36
1006a38c8:     	cmp	x26, x24
1006a38cc:     	b.eq	0x1006a3cd4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1a58>
1006a38d0:     	cbz	x26, 0x1006a3cd4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1a58>
1006a38d4:     	cmp	x26, x23
1006a38d8:     	b.eq	0x1006a3cd4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1a58>
1006a38dc:     	mov	x0, x26
1006a38e0:     	mov	x23, x28
1006a38e4:     	mov	x8, x0
1006a38e8:     	ldr	x0, [x0, #0x30]
1006a38ec:     	cbz	x0, 0x1006a3918 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x169c>
1006a38f0:     	cmp	x0, x24
1006a38f4:     	b.ne	0x1006a38e4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1668>
1006a38f8:     	str	xzr, [x8, #0x30]
1006a38fc:     	ldr	x8, [x0]
1006a3900:     	subs	x8, x8, #0x1
1006a3904:     	str	x8, [x0]
1006a3908:     	b.ne	0x1006a3918 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x169c>
1006a390c:     	ldr	x8, [x0, #0x8]
1006a3910:     	ldr	x8, [x8, #0x30]
1006a3914:     	blr	x8
1006a3918:     	ldr	x8, [x26]
1006a391c:     	add	x8, x8, #0x1
1006a3920:     	str	x8, [x26]
1006a3924:     	ldr	x0, [x24, #0x30]
1006a3928:     	str	x26, [x24, #0x30]
1006a392c:     	cbz	x0, 0x1006a394c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x16d0>
1006a3930:     	ldr	x8, [x0]
1006a3934:     	subs	x8, x8, #0x1
1006a3938:     	str	x8, [x0]
1006a393c:     	b.ne	0x1006a394c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x16d0>
1006a3940:     	ldr	x8, [x0, #0x8]
1006a3944:     	ldr	x8, [x8, #0x30]
1006a3948:     	blr	x8
1006a394c:     	mov	w27, #0x24              ; =36
1006a3950:     	b	0x1006a409c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1e20>
1006a3954:     	ldr	q0, [x21, #0x60]
1006a3958:     	stur	q0, [x29, #-0xa0]
1006a395c:     	ldr	x8, [x21, #0x70]
1006a3960:     	stur	x8, [x29, #-0x90]
1006a3964:     	stp	xzr, xzr, [x21, #0x68]
1006a3968:     	stur	xzr, [x21, #0x60]
1006a396c:     	mov	w27, #0x24              ; =36
1006a3970:     	b	0x1006a3cd8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1a5c>
1006a3974:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3978:     	ldr	x2, [x8, #0xb08]
1006a397c:     	sub	x1, x29, #0xa0
1006a3980:     	mov	x0, x21
1006a3984:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a3988:     	mov	x26, #0x0               ; =0
1006a398c:     	mov	x25, #0x0               ; =0
1006a3990:     	mov	x28, #0x0               ; =0
1006a3994:     	b	0x1006a249c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x220>
1006a3998:     	mov	x0, x21
1006a399c:     	bl	0x1006a4238 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006a39a0:     	mov	x24, #0x0               ; =0
1006a39a4:     	tbnz	w0, #0x0, 0x1006a405c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1de0>
1006a39a8:     	b	0x1006a407c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1e00>
1006a39ac:     	ldr	q0, [x21, #0x60]
1006a39b0:     	stur	q0, [x29, #-0xa0]
1006a39b4:     	ldr	x8, [x21, #0x70]
1006a39b8:     	stur	x8, [x29, #-0x90]
1006a39bc:     	stp	xzr, xzr, [x21, #0x68]
1006a39c0:     	stur	xzr, [x21, #0x60]
1006a39c4:     	mov	w27, #0x20              ; =32
1006a39c8:     	b	0x1006a3c30 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x19b4>
1006a39cc:     	ldr	q0, [x21, #0x60]
1006a39d0:     	stur	q0, [x29, #-0xa0]
1006a39d4:     	ldr	x8, [x21, #0x70]
1006a39d8:     	stur	x8, [x29, #-0x90]
1006a39dc:     	stp	xzr, xzr, [x21, #0x68]
1006a39e0:     	stur	xzr, [x21, #0x60]
1006a39e4:     	mov	w27, #0x1f              ; =31
1006a39e8:     	b	0x1006a3c30 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x19b4>
1006a39ec:     	ldr	q0, [x21, #0x60]
1006a39f0:     	stur	q0, [x29, #-0xa0]
1006a39f4:     	ldr	x8, [x21, #0x70]
1006a39f8:     	stur	x8, [x29, #-0x90]
1006a39fc:     	stp	xzr, xzr, [x21, #0x68]
1006a3a00:     	stur	xzr, [x21, #0x60]
1006a3a04:     	mov	w27, #0x1d              ; =29
1006a3a08:     	ldr	x25, [sp, #0x40]
1006a3a0c:     	b	0x1006a3c3c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x19c0>
1006a3a10:     	ldr	q0, [x21, #0x60]
1006a3a14:     	stur	q0, [x29, #-0xa0]
1006a3a18:     	ldr	x8, [x21, #0x70]
1006a3a1c:     	stur	x8, [x29, #-0x90]
1006a3a20:     	stp	xzr, xzr, [x21, #0x68]
1006a3a24:     	stur	xzr, [x21, #0x60]
1006a3a28:     	ldr	x8, [x24]
1006a3a2c:     	subs	x8, x8, #0x1
1006a3a30:     	str	x8, [x24]
1006a3a34:     	b.ne	0x1006a3a48 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x17cc>
1006a3a38:     	ldr	x8, [x24, #0x8]
1006a3a3c:     	ldr	x8, [x8, #0x30]
1006a3a40:     	mov	x0, x24
1006a3a44:     	blr	x8
1006a3a48:     	mov	w27, #0x1e              ; =30
1006a3a4c:     	ldr	x28, [sp, #0x48]
1006a3a50:     	b	0x1006a3adc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1860>
1006a3a54:     	ldr	q0, [x21, #0x60]
1006a3a58:     	stur	q0, [x29, #-0xa0]
1006a3a5c:     	ldr	x8, [x21, #0x70]
1006a3a60:     	stur	x8, [x29, #-0x90]
1006a3a64:     	stp	xzr, xzr, [x21, #0x68]
1006a3a68:     	stur	xzr, [x21, #0x60]
1006a3a6c:     	mov	w27, #0x21              ; =33
1006a3a70:     	b	0x1006a3c30 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x19b4>
1006a3a74:     	ldr	q0, [x21, #0x60]
1006a3a78:     	stur	q0, [x29, #-0xa0]
1006a3a7c:     	ldr	x8, [x21, #0x70]
1006a3a80:     	stur	x8, [x29, #-0x90]
1006a3a84:     	stp	xzr, xzr, [x21, #0x68]
1006a3a88:     	stur	xzr, [x21, #0x60]
1006a3a8c:     	str	x8, [sp, #0xa0]
1006a3a90:     	ldur	q0, [x29, #-0xa0]
1006a3a94:     	str	q0, [sp, #0x90]
1006a3a98:     	b	0x1006a3f1c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1ca0>
1006a3a9c:     	ldr	q0, [x21, #0x60]
1006a3aa0:     	stur	q0, [x29, #-0xa0]
1006a3aa4:     	ldr	x8, [x21, #0x70]
1006a3aa8:     	stur	x8, [x29, #-0x90]
1006a3aac:     	stp	xzr, xzr, [x21, #0x68]
1006a3ab0:     	stur	xzr, [x21, #0x60]
1006a3ab4:     	mov	w27, #0x1e              ; =30
1006a3ab8:     	ldr	x25, [sp, #0x40]
1006a3abc:     	b	0x1006a3c3c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x19c0>
1006a3ac0:     	ldr	q0, [x21, #0x60]
1006a3ac4:     	stur	q0, [x29, #-0xa0]
1006a3ac8:     	ldr	x8, [x21, #0x70]
1006a3acc:     	stur	x8, [x29, #-0x90]
1006a3ad0:     	stp	xzr, xzr, [x21, #0x68]
1006a3ad4:     	stur	xzr, [x21, #0x60]
1006a3ad8:     	mov	w27, #0x1e              ; =30
1006a3adc:     	ldr	x25, [sp, #0x40]
1006a3ae0:     	b	0x1006a3c38 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x19bc>
1006a3ae4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3ae8:     	ldr	x2, [x8, #0xb98]
1006a3aec:     	sub	x1, x29, #0xa0
1006a3af0:     	mov	x0, x21
1006a3af4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006a3af8:     	ldur	x8, [x29, #-0xa0]
1006a3afc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a3b00:     	ldr	x9, [x9, #0x388]
1006a3b04:     	cmp	x8, x9
1006a3b08:     	b.eq	0x1006a3b28 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x18ac>
1006a3b0c:     	cbz	x8, 0x1006a3b28 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x18ac>
1006a3b10:     	sub	x8, x29, #0xa0
1006a3b14:     	sub	x1, x29, #0xa0
1006a3b18:     	orr	x2, x8, #0x8
1006a3b1c:     	add	x3, x8, #0x10
1006a3b20:     	mov	x0, x21
1006a3b24:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006a3b28:     	ldur	x24, [x29, #-0x98]
1006a3b2c:     	ldr	x25, [x21, #0x140]
1006a3b30:     	mov	w27, #0x21              ; =33
1006a3b34:     	cmp	x25, x24
1006a3b38:     	b.eq	0x1006a3fe0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1d64>
1006a3b3c:     	cbz	x25, 0x1006a3fe0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1d64>
1006a3b40:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a3b44:     	ldr	x8, [x8, #0x388]
1006a3b48:     	cmp	x25, x8
1006a3b4c:     	b.eq	0x1006a3fe0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1d64>
1006a3b50:     	mov	x0, x25
1006a3b54:     	mov	x8, x0
1006a3b58:     	ldr	x0, [x0, #0x30]
1006a3b5c:     	cbz	x0, 0x1006a3b88 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x190c>
1006a3b60:     	cmp	x0, x24
1006a3b64:     	b.ne	0x1006a3b54 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x18d8>
1006a3b68:     	str	xzr, [x8, #0x30]
1006a3b6c:     	ldr	x8, [x0]
1006a3b70:     	subs	x8, x8, #0x1
1006a3b74:     	str	x8, [x0]
1006a3b78:     	b.ne	0x1006a3b88 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x190c>
1006a3b7c:     	ldr	x8, [x0, #0x8]
1006a3b80:     	ldr	x8, [x8, #0x30]
1006a3b84:     	blr	x8
1006a3b88:     	ldr	x8, [x25]
1006a3b8c:     	add	x8, x8, #0x1
1006a3b90:     	str	x8, [x25]
1006a3b94:     	ldr	x0, [x24, #0x30]
1006a3b98:     	str	x25, [x24, #0x30]
1006a3b9c:     	cbz	x0, 0x1006a3bbc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1940>
1006a3ba0:     	ldr	x8, [x0]
1006a3ba4:     	subs	x8, x8, #0x1
1006a3ba8:     	str	x8, [x0]
1006a3bac:     	b.ne	0x1006a3bbc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1940>
1006a3bb0:     	ldr	x8, [x0, #0x8]
1006a3bb4:     	ldr	x8, [x8, #0x30]
1006a3bb8:     	blr	x8
1006a3bbc:     	mov	w27, #0x21              ; =33
1006a3bc0:     	ldp	x24, x26, [sp, #0x30]
1006a3bc4:     	ldp	x25, x28, [sp, #0x40]
1006a3bc8:     	ldr	x23, [sp, #0x28]
1006a3bcc:     	b	0x1006a3dac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1b30>
1006a3bd0:     	ldr	q0, [x21, #0x60]
1006a3bd4:     	stur	q0, [x29, #-0xa0]
1006a3bd8:     	ldr	x8, [x21, #0x70]
1006a3bdc:     	stur	x8, [x29, #-0x90]
1006a3be0:     	stp	xzr, xzr, [x21, #0x68]
1006a3be4:     	stur	xzr, [x21, #0x60]
1006a3be8:     	ldr	x8, [x24]
1006a3bec:     	subs	x8, x8, #0x1
1006a3bf0:     	str	x8, [x24]
1006a3bf4:     	b.ne	0x1006a3c08 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x198c>
1006a3bf8:     	ldr	x8, [x24, #0x8]
1006a3bfc:     	ldr	x8, [x8, #0x30]
1006a3c00:     	mov	x0, x24
1006a3c04:     	blr	x8
1006a3c08:     	mov	w27, #0x20              ; =32
1006a3c0c:     	b	0x1006a3fe0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1d64>
1006a3c10:     	ldr	q0, [x21, #0x60]
1006a3c14:     	stur	q0, [x29, #-0xa0]
1006a3c18:     	ldr	x8, [x21, #0x70]
1006a3c1c:     	stur	x8, [x29, #-0x90]
1006a3c20:     	stp	xzr, xzr, [x21, #0x68]
1006a3c24:     	stur	xzr, [x21, #0x60]
1006a3c28:     	mov	w27, #0x20              ; =32
1006a3c2c:     	ldr	x28, [sp, #0x48]
1006a3c30:     	ldr	x25, [sp, #0x40]
1006a3c34:     	mov	x26, x23
1006a3c38:     	ldr	x23, [sp, #0x28]
1006a3c3c:     	ldr	x0, [sp, #0x30]
1006a3c40:     	ldur	q0, [x29, #-0xa0]
1006a3c44:     	str	q0, [sp, #0x70]
1006a3c48:     	ldur	x8, [x29, #-0x90]
1006a3c4c:     	str	x8, [sp, #0x80]
1006a3c50:     	stp	xzr, xzr, [x29, #-0x98]
1006a3c54:     	stur	xzr, [x29, #-0xa0]
1006a3c58:     	b	0x1006a3dcc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1b50>
1006a3c5c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3c60:     	ldr	x2, [x8, #0xb08]
1006a3c64:     	b	0x1006a3c70 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x19f4>
1006a3c68:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3c6c:     	ldr	x2, [x8, #0xba0]
1006a3c70:     	sub	x1, x29, #0xa0
1006a3c74:     	mov	x0, x21
1006a3c78:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a3c7c:     	mov	x26, #0x0               ; =0
1006a3c80:     	mov	x25, #0x0               ; =0
1006a3c84:     	mov	x28, #0x0               ; =0
1006a3c88:     	mov	w27, #0x26              ; =38
1006a3c8c:     	b	0x1006a24a0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x224>
1006a3c90:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3c94:     	ldr	x2, [x8, #0xb90]
1006a3c98:     	sub	x1, x29, #0xa0
1006a3c9c:     	mov	x0, x21
1006a3ca0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a3ca4:     	mov	w27, #0x24              ; =36
1006a3ca8:     	b	0x1006a3cd4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1a58>
1006a3cac:     	str	xzr, [x21, #0x90]
1006a3cb0:     	mov	x0, x21
1006a3cb4:     	bl	0x1006a4a98 <_SET_CURRENT_EXCEPTION_TYPE0>
1006a3cb8:     	ldr	x8, [x21, #0x60]
1006a3cbc:     	stur	x8, [x29, #-0xa0]
1006a3cc0:     	ldur	q0, [x21, #0x68]
1006a3cc4:     	stur	q0, [x29, #-0x98]
1006a3cc8:     	stp	xzr, xzr, [x21, #0x60]
1006a3ccc:     	stur	xzr, [x21, #0x70]
1006a3cd0:     	mov	w27, #0x23              ; =35
1006a3cd4:     	mov	x23, x28
1006a3cd8:     	ldur	q0, [x29, #-0xa0]
1006a3cdc:     	stur	q0, [x29, #-0x80]
1006a3ce0:     	ldur	x8, [x29, #-0x90]
1006a3ce4:     	stur	x8, [x29, #-0x70]
1006a3ce8:     	stp	xzr, xzr, [x29, #-0x98]
1006a3cec:     	stur	xzr, [x29, #-0xa0]
1006a3cf0:     	b	0x1006a40b8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1e3c>
1006a3cf4:     	mov	w27, #0x1f              ; =31
1006a3cf8:     	b	0x1006a3fe4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1d68>
1006a3cfc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3d00:     	ldr	x2, [x8, #0xb08]
1006a3d04:     	sub	x1, x29, #0xa0
1006a3d08:     	mov	x0, x21
1006a3d0c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a3d10:     	mov	x26, #0x0               ; =0
1006a3d14:     	mov	x25, #0x0               ; =0
1006a3d18:     	mov	x28, #0x0               ; =0
1006a3d1c:     	mov	w27, #0x2a              ; =42
1006a3d20:     	b	0x1006a24a0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x224>
1006a3d24:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3d28:     	ldr	x2, [x8, #0xb08]
1006a3d2c:     	b	0x1006a3d38 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1abc>
1006a3d30:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3d34:     	ldr	x2, [x8, #0xb38]
1006a3d38:     	sub	x1, x29, #0xa0
1006a3d3c:     	mov	x0, x21
1006a3d40:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a3d44:     	b	0x1006a37ac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1530>
1006a3d48:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1006a3d4c:     	add	x0, x0, #0x9c7
1006a3d50:     	mov	x1, x23
1006a3d54:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1006a3d58:     	mov	x0, x21
1006a3d5c:     	bl	0x1006a4238 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006a3d60:     	tbz	w0, #0x0, 0x1006a3d90 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1b14>
1006a3d64:     	cbz	x24, 0x1006a3d88 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1b0c>
1006a3d68:     	ldr	x8, [x24]
1006a3d6c:     	subs	x8, x8, #0x1
1006a3d70:     	str	x8, [x24]
1006a3d74:     	b.ne	0x1006a3d88 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1b0c>
1006a3d78:     	ldr	x8, [x24, #0x8]
1006a3d7c:     	ldr	x8, [x8, #0x30]
1006a3d80:     	mov	x0, x24
1006a3d84:     	blr	x8
1006a3d88:     	ldr	x8, [x23]
1006a3d8c:     	b	0x1006a406c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1df0>
1006a3d90:     	ldr	q0, [x21, #0x60]
1006a3d94:     	stur	q0, [x29, #-0xa0]
1006a3d98:     	ldr	x8, [x21, #0x70]
1006a3d9c:     	stur	x8, [x29, #-0x90]
1006a3da0:     	stp	xzr, xzr, [x21, #0x68]
1006a3da4:     	stur	xzr, [x21, #0x60]
1006a3da8:     	mov	w27, #0x1c              ; =28
1006a3dac:     	ldur	q0, [x29, #-0xa0]
1006a3db0:     	str	q0, [sp, #0x70]
1006a3db4:     	ldur	x8, [x29, #-0x90]
1006a3db8:     	str	x8, [sp, #0x80]
1006a3dbc:     	stp	xzr, xzr, [x29, #-0x98]
1006a3dc0:     	stur	xzr, [x29, #-0xa0]
1006a3dc4:     	mov	x0, x24
1006a3dc8:     	cbz	x24, 0x1006a3de8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1b6c>
1006a3dcc:     	ldr	x8, [x0]
1006a3dd0:     	subs	x8, x8, #0x1
1006a3dd4:     	str	x8, [x0]
1006a3dd8:     	b.ne	0x1006a3de8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1b6c>
1006a3ddc:     	ldr	x8, [x0, #0x8]
1006a3de0:     	ldr	x8, [x8, #0x30]
1006a3de4:     	blr	x8
1006a3de8:     	ldr	x8, [x23]
1006a3dec:     	subs	x8, x8, #0x1
1006a3df0:     	str	x8, [x23]
1006a3df4:     	b.ne	0x1006a3e08 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1b8c>
1006a3df8:     	ldr	x8, [x23, #0x8]
1006a3dfc:     	ldr	x8, [x8, #0x30]
1006a3e00:     	mov	x0, x23
1006a3e04:     	blr	x8
1006a3e08:     	ldr	q0, [sp, #0x70]
1006a3e0c:     	stur	q0, [x29, #-0xa0]
1006a3e10:     	ldr	x8, [sp, #0x80]
1006a3e14:     	stur	x8, [x29, #-0x90]
1006a3e18:     	b	0x1006a24a0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x224>
1006a3e1c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3e20:     	ldr	x2, [x8, #0xb38]
1006a3e24:     	sub	x1, x29, #0xa0
1006a3e28:     	mov	x0, x21
1006a3e2c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a3e30:     	ldr	x8, [x24]
1006a3e34:     	subs	x8, x8, #0x1
1006a3e38:     	str	x8, [x24]
1006a3e3c:     	b.ne	0x1006a37ac <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1530>
1006a3e40:     	b	0x1006a379c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1520>
1006a3e44:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3e48:     	ldr	x2, [x8, #0xb78]
1006a3e4c:     	b	0x1006a3f84 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1d08>
1006a3e50:     	add	x0, x21, #0x60
1006a3e54:     	sub	x1, x29, #0xa0
1006a3e58:     	sub	x3, x29, #0x80
1006a3e5c:     	mov	x2, x21
1006a3e60:     	bl	0x102494dd8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value.cold.3>
1006a3e64:     	b	0x1006a3e7c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1c00>
1006a3e68:     	add	x0, x21, #0x60
1006a3e6c:     	sub	x1, x29, #0xa0
1006a3e70:     	sub	x3, x29, #0x80
1006a3e74:     	mov	x2, x21
1006a3e78:     	bl	0x102494d6c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value.cold.2>
1006a3e7c:     	ldur	x8, [x29, #-0x80]
1006a3e80:     	str	x8, [sp, #0x40]
1006a3e84:     	ldur	q0, [x29, #-0xa0]
1006a3e88:     	stur	q0, [x29, #-0x80]
1006a3e8c:     	ldur	x8, [x29, #-0x90]
1006a3e90:     	stur	x8, [x29, #-0x70]
1006a3e94:     	stp	xzr, xzr, [x29, #-0x98]
1006a3e98:     	stur	xzr, [x29, #-0xa0]
1006a3e9c:     	ldr	x8, [x24]
1006a3ea0:     	subs	x8, x8, #0x1
1006a3ea4:     	str	x8, [x24]
1006a3ea8:     	b.ne	0x1006a3ebc <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1c40>
1006a3eac:     	ldr	x8, [x24, #0x8]
1006a3eb0:     	ldr	x8, [x8, #0x30]
1006a3eb4:     	mov	x0, x24
1006a3eb8:     	blr	x8
1006a3ebc:     	ldur	q0, [x29, #-0x80]
1006a3ec0:     	str	q0, [sp, #0x90]
1006a3ec4:     	ldur	x8, [x29, #-0x70]
1006a3ec8:     	str	x8, [sp, #0xa0]
1006a3ecc:     	stp	xzr, xzr, [x29, #-0x98]
1006a3ed0:     	stur	xzr, [x29, #-0xa0]
1006a3ed4:     	ldr	x0, [sp, #0x48]
1006a3ed8:     	cbz	x0, 0x1006a3ef8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1c7c>
1006a3edc:     	ldr	x8, [x0]
1006a3ee0:     	subs	x8, x8, #0x1
1006a3ee4:     	str	x8, [x0]
1006a3ee8:     	b.ne	0x1006a3ef8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1c7c>
1006a3eec:     	ldr	x8, [x0, #0x8]
1006a3ef0:     	ldr	x8, [x8, #0x30]
1006a3ef4:     	blr	x8
1006a3ef8:     	ldr	x0, [sp, #0x40]
1006a3efc:     	cbz	x0, 0x1006a3f1c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1ca0>
1006a3f00:     	ldr	x8, [x0]
1006a3f04:     	subs	x8, x8, #0x1
1006a3f08:     	str	x8, [x0]
1006a3f0c:     	b.ne	0x1006a3f1c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1ca0>
1006a3f10:     	ldr	x8, [x0, #0x8]
1006a3f14:     	ldr	x8, [x8, #0x30]
1006a3f18:     	blr	x8
1006a3f1c:     	ldr	q0, [sp, #0x90]
1006a3f20:     	stur	q0, [x29, #-0xa0]
1006a3f24:     	ldr	x8, [sp, #0xa0]
1006a3f28:     	stur	x8, [x29, #-0x90]
1006a3f2c:     	mov	w27, #0x1c              ; =28
1006a3f30:     	b	0x1006a3c3c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x19c0>
1006a3f34:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3f38:     	ldr	x2, [x8, #0xb08]
1006a3f3c:     	sub	x1, x29, #0xa0
1006a3f40:     	mov	x0, x21
1006a3f44:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a3f48:     	b	0x1006a3a04 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1788>
1006a3f4c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3f50:     	ldr	x2, [x8, #0xb38]
1006a3f54:     	sub	x1, x29, #0xa0
1006a3f58:     	mov	x0, x21
1006a3f5c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a3f60:     	b	0x1006a3ab4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1838>
1006a3f64:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3f68:     	ldr	x2, [x8, #0xb08]
1006a3f6c:     	sub	x1, x29, #0xa0
1006a3f70:     	mov	x0, x21
1006a3f74:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a3f78:     	b	0x1006a39e4 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1768>
1006a3f7c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3f80:     	ldr	x2, [x8, #0xb08]
1006a3f84:     	sub	x1, x29, #0xa0
1006a3f88:     	mov	x0, x21
1006a3f8c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a3f90:     	mov	w27, #0x20              ; =32
1006a3f94:     	b	0x1006a3c30 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x19b4>
1006a3f98:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1006a3f9c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3fa0:     	ldr	x2, [x8, #0xb90]
1006a3fa4:     	sub	x1, x29, #0xa0
1006a3fa8:     	mov	x0, x21
1006a3fac:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a3fb0:     	mov	w27, #0x21              ; =33
1006a3fb4:     	b	0x1006a3c30 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x19b4>
1006a3fb8:     	str	xzr, [x21, #0x90]
1006a3fbc:     	mov	x0, x21
1006a3fc0:     	bl	0x1006a4a98 <_SET_CURRENT_EXCEPTION_TYPE0>
1006a3fc4:     	ldr	x8, [x21, #0x60]
1006a3fc8:     	stur	x8, [x29, #-0xa0]
1006a3fcc:     	ldur	q0, [x21, #0x68]
1006a3fd0:     	stur	q0, [x29, #-0x98]
1006a3fd4:     	stp	xzr, xzr, [x21, #0x60]
1006a3fd8:     	stur	xzr, [x21, #0x70]
1006a3fdc:     	mov	w27, #0x1c              ; =28
1006a3fe0:     	ldr	x28, [sp, #0x48]
1006a3fe4:     	ldp	x26, x25, [sp, #0x38]
1006a3fe8:     	b	0x1006a3c38 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x19bc>
1006a3fec:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a3ff0:     	ldr	x2, [x8, #0xb38]
1006a3ff4:     	sub	x1, x29, #0xa0
1006a3ff8:     	mov	x0, x21
1006a3ffc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a4000:     	ldr	x8, [x24]
1006a4004:     	subs	x8, x8, #0x1
1006a4008:     	str	x8, [x24]
1006a400c:     	b.ne	0x1006a3c08 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x198c>
1006a4010:     	b	0x1006a3bf8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x197c>
1006a4014:     	mov	x24, #0x0               ; =0
1006a4018:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1006a401c:     	add	x0, x0, #0x9c7
1006a4020:     	mov	x23, x28
1006a4024:     	mov	x1, x28
1006a4028:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1006a402c:     	mov	x0, x21
1006a4030:     	bl	0x1006a4238 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006a4034:     	tbz	w0, #0x0, 0x1006a407c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1e00>
1006a4038:     	cbz	x24, 0x1006a405c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1de0>
1006a403c:     	ldr	x8, [x24]
1006a4040:     	subs	x8, x8, #0x1
1006a4044:     	str	x8, [x24]
1006a4048:     	b.ne	0x1006a405c <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1de0>
1006a404c:     	ldr	x8, [x24, #0x8]
1006a4050:     	ldr	x8, [x8, #0x30]
1006a4054:     	mov	x0, x24
1006a4058:     	blr	x8
1006a405c:     	mov	x26, #0x0               ; =0
1006a4060:     	mov	x28, #0x0               ; =0
1006a4064:     	ldr	x8, [x23]
1006a4068:     	mov	x25, x24
1006a406c:     	subs	x8, x8, #0x1
1006a4070:     	str	x8, [x23]
1006a4074:     	b.ne	0x1006a2a74 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x7f8>
1006a4078:     	b	0x1006a2a64 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x7e8>
1006a407c:     	ldr	q0, [x21, #0x60]
1006a4080:     	stur	q0, [x29, #-0xa0]
1006a4084:     	ldr	x8, [x21, #0x70]
1006a4088:     	stur	x8, [x29, #-0x90]
1006a408c:     	stp	xzr, xzr, [x21, #0x68]
1006a4090:     	stur	xzr, [x21, #0x60]
1006a4094:     	mov	w27, #0x23              ; =35
1006a4098:     	mov	x25, x24
1006a409c:     	ldur	q0, [x29, #-0xa0]
1006a40a0:     	stur	q0, [x29, #-0x80]
1006a40a4:     	ldur	x8, [x29, #-0x90]
1006a40a8:     	stur	x8, [x29, #-0x70]
1006a40ac:     	stp	xzr, xzr, [x29, #-0x98]
1006a40b0:     	stur	xzr, [x29, #-0xa0]
1006a40b4:     	cbz	x25, 0x1006a40d8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1e5c>
1006a40b8:     	ldr	x8, [x25]
1006a40bc:     	subs	x8, x8, #0x1
1006a40c0:     	str	x8, [x25]
1006a40c4:     	b.ne	0x1006a40d8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1e5c>
1006a40c8:     	ldr	x8, [x25, #0x8]
1006a40cc:     	ldr	x8, [x8, #0x30]
1006a40d0:     	mov	x0, x25
1006a40d4:     	blr	x8
1006a40d8:     	ldr	x8, [x23]
1006a40dc:     	subs	x8, x8, #0x1
1006a40e0:     	str	x8, [x23]
1006a40e4:     	b.ne	0x1006a40f8 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x1e7c>
1006a40e8:     	ldr	x8, [x23, #0x8]
1006a40ec:     	ldr	x8, [x8, #0x30]
1006a40f0:     	mov	x0, x23
1006a40f4:     	blr	x8
1006a40f8:     	mov	x26, #0x0               ; =0
1006a40fc:     	mov	x28, #0x0               ; =0
1006a4100:     	ldur	q0, [x29, #-0x80]
1006a4104:     	stur	q0, [x29, #-0xa0]
1006a4108:     	ldur	x8, [x29, #-0x70]
1006a410c:     	stur	x8, [x29, #-0x90]
1006a4110:     	b	0x1006a24a0 <_impl_backend$services$canvas_collaboration$document$$$function__3_validate_value+0x224>

00000001006a4b48 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph>:
1006a4b48:     	sub	sp, sp, #0x1a0
1006a4b4c:     	stp	x28, x27, [sp, #0x140]
1006a4b50:     	stp	x26, x25, [sp, #0x150]
1006a4b54:     	stp	x24, x23, [sp, #0x160]
1006a4b58:     	stp	x22, x21, [sp, #0x170]
1006a4b5c:     	stp	x20, x19, [sp, #0x180]
1006a4b60:     	stp	x29, x30, [sp, #0x190]
1006a4b64:     	add	x29, sp, #0x190
1006a4b68:     	mov	x19, x0
1006a4b6c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a4b70:     	ldr	x8, [x8, #0x10]
1006a4b74:     	ldr	x8, [x8]
1006a4b78:     	stur	x8, [x29, #-0x68]
1006a4b7c:     	ldr	x0, [x2]
1006a4b80:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1006a4b84:     	mov	x20, x0
1006a4b88:     	stp	xzr, xzr, [x29, #-0xa0]
1006a4b8c:     	stur	xzr, [x29, #-0x90]
1006a4b90:     	adrp	x26, 0x1025d1000 <_global_constants+0x88>
1006a4b94:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a4b98:     	ldr	x21, [x8, #0xa90]
1006a4b9c:     	cbz	x21, 0x1006a4bdc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x94>
1006a4ba0:     	ldr	x8, [x21]
1006a4ba4:     	cmp	x8, #0x2
1006a4ba8:     	b.lt	0x1006a4bb8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x70>
1006a4bac:     	sub	x8, x8, #0x1
1006a4bb0:     	str	x8, [x21]
1006a4bb4:     	b	0x1006a4bdc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x94>
1006a4bb8:     	ldr	x9, [x21, #0x10]
1006a4bbc:     	cbz	x9, 0x1006a4c00 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xb8>
1006a4bc0:     	subs	x8, x8, #0x1
1006a4bc4:     	str	x8, [x21]
1006a4bc8:     	b.ne	0x1006a4bdc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x94>
1006a4bcc:     	ldr	x8, [x21, #0x8]
1006a4bd0:     	ldr	x8, [x8, #0x30]
1006a4bd4:     	mov	x0, x21
1006a4bd8:     	blr	x8
1006a4bdc:     	adrp	x22, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a4be0:     	add	x22, x22, #0xa28
1006a4be4:     	ldr	x1, [x22]
1006a4be8:     	ldr	x2, [x26, #0x930]
1006a4bec:     	mov	x0, x19
1006a4bf0:     	mov	w3, #0x38               ; =56
1006a4bf4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006a4bf8:     	mov	x21, x0
1006a4bfc:     	str	x0, [x22, #0x68]
1006a4c00:     	ldr	x9, [x19, #0x38]
1006a4c04:     	add	x10, x21, #0x58
1006a4c08:     	ldr	x8, [x9, #0x8]
1006a4c0c:     	str	x8, [x21, #0x88]
1006a4c10:     	str	x10, [x9, #0x8]
1006a4c14:     	cbz	x8, 0x1006a4c60 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x118>
1006a4c18:     	ldrb	w9, [x8, #0x45]
1006a4c1c:     	cmp	w9, #0x1
1006a4c20:     	b.eq	0x1006a4c40 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xf8>
1006a4c24:     	ldr	x9, [x8, #0x38]
1006a4c28:     	ldr	x10, [x8, #0x20]
1006a4c2c:     	ldrsw	x11, [x10, #0xa8]
1006a4c30:     	add	x10, x10, x11, lsl #1
1006a4c34:     	add	x10, x10, #0xb8
1006a4c38:     	cmp	x9, x10
1006a4c3c:     	b.lo	0x1006a4c60 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x118>
1006a4c40:     	ldr	x9, [x21, #0x80]
1006a4c44:     	cbz	x9, 0x1006a4c60 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x118>
1006a4c48:     	ldr	x8, [x8, #0x28]
1006a4c4c:     	str	x8, [x9, #0x10]
1006a4c50:     	cbz	x8, 0x1006a4c60 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x118>
1006a4c54:     	ldr	x9, [x8]
1006a4c58:     	add	x9, x9, #0x1
1006a4c5c:     	str	x9, [x8]
1006a4c60:     	str	wzr, [x21, #0x40]
1006a4c64:     	ldr	x8, [x21]
1006a4c68:     	add	x8, x8, #0x1
1006a4c6c:     	str	x8, [x21]
1006a4c70:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a4c74:     	cbz	x0, 0x1006a55a8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xa60>
1006a4c78:     	mov	x22, x0
1006a4c7c:     	ldr	x0, [x20, #0x10]
1006a4c80:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a4c84:     	ldr	x1, [x1, #0x98]
1006a4c88:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006a4c8c:     	cbz	w0, 0x1006a4cf0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1a8>
1006a4c90:     	cmn	w0, #0x1
1006a4c94:     	b.eq	0x1006a50b0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x568>
1006a4c98:     	ldr	x0, [x20, #0x10]
1006a4c9c:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
1006a4ca0:     	mov	x25, x0
1006a4ca4:     	cbz	x0, 0x1006a50e8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x5a0>
1006a4ca8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a4cac:     	ldr	x0, [x8, #0xbf0]
1006a4cb0:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
1006a4cb4:     	mov	x24, x0
1006a4cb8:     	mov	x0, x25
1006a4cbc:     	mov	x1, x24
1006a4cc0:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
1006a4cc4:     	mov	x23, x0
1006a4cc8:     	ldr	x8, [x25]
1006a4ccc:     	subs	x8, x8, #0x1
1006a4cd0:     	str	x8, [x25]
1006a4cd4:     	b.eq	0x1006a5100 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x5b8>
1006a4cd8:     	ldr	x8, [x24]
1006a4cdc:     	subs	x8, x8, #0x1
1006a4ce0:     	str	x8, [x24]
1006a4ce4:     	b.eq	0x1006a5120 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x5d8>
1006a4ce8:     	cbnz	x23, 0x1006a4d04 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1bc>
1006a4cec:     	b	0x1006a5134 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x5ec>
1006a4cf0:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a4cf4:     	ldr	x23, [x23, #0x380]
1006a4cf8:     	ldr	x8, [x23]
1006a4cfc:     	add	x8, x8, #0x1
1006a4d00:     	str	x8, [x23]
1006a4d04:     	adrp	x25, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a4d08:     	add	x25, x25, #0xb18
1006a4d0c:     	ldr	x8, [x25]
1006a4d10:     	ldr	x9, [x25, #0xe0]
1006a4d14:     	mov	w10, #0x2e              ; =46
1006a4d18:     	str	w10, [x21, #0x28]
1006a4d1c:     	stp	x23, x8, [x29, #-0x80]
1006a4d20:     	stur	x9, [x29, #-0x70]
1006a4d24:     	sub	x2, x29, #0x80
1006a4d28:     	mov	x0, x19
1006a4d2c:     	mov	x1, x22
1006a4d30:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a4d34:     	ldr	x8, [x23]
1006a4d38:     	subs	x8, x8, #0x1
1006a4d3c:     	str	x8, [x23]
1006a4d40:     	b.eq	0x1006a5094 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x54c>
1006a4d44:     	cbz	x0, 0x1006a50b0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x568>
1006a4d48:     	ldr	x8, [x0]
1006a4d4c:     	subs	x8, x8, #0x1
1006a4d50:     	str	x8, [x0]
1006a4d54:     	b.ne	0x1006a4d64 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x21c>
1006a4d58:     	ldr	x8, [x0, #0x8]
1006a4d5c:     	ldr	x8, [x8, #0x30]
1006a4d60:     	blr	x8
1006a4d64:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a4d68:     	cbz	x0, 0x1006a55dc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xa94>
1006a4d6c:     	mov	x22, x0
1006a4d70:     	ldr	x0, [x20, #0x10]
1006a4d74:     	bl	0x1024948bc <_MAKE_ITERATOR>
1006a4d78:     	mov	x23, x0
1006a4d7c:     	cbz	x0, 0x1006a5154 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x60c>
1006a4d80:     	mov	x0, x23
1006a4d84:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
1006a4d88:     	stp	x0, x20, [x29, #-0x80]
1006a4d8c:     	ldr	x8, [x20]
1006a4d90:     	add	x8, x8, #0x1
1006a4d94:     	str	x8, [x20]
1006a4d98:     	ldr	x1, [x26, #0x930]
1006a4d9c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a4da0:     	add	x8, x8, #0xa00
1006a4da4:     	ldr	x2, [x8, #0x2f0]
1006a4da8:     	ldr	x3, [x8, #0x2f8]
1006a4dac:     	ldr	x4, [x8]
1006a4db0:     	adrp	x0, 0x1006a7000 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x24b8>
1006a4db4:     	add	x0, x0, #0xa68
1006a4db8:     	sub	x5, x29, #0x80
1006a4dbc:     	mov	w6, #0x2                ; =2
1006a4dc0:     	mov	w7, #0x478              ; =1144
1006a4dc4:     	bl	0x102405f44 <_Nuitka_Generator_New>
1006a4dc8:     	mov	x24, x0
1006a4dcc:     	ldr	x8, [x23]
1006a4dd0:     	subs	x8, x8, #0x1
1006a4dd4:     	str	x8, [x23]
1006a4dd8:     	b.ne	0x1006a4dec <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2a4>
1006a4ddc:     	ldr	x8, [x23, #0x8]
1006a4de0:     	ldr	x8, [x8, #0x30]
1006a4de4:     	mov	x0, x23
1006a4de8:     	blr	x8
1006a4dec:     	mov	x0, x19
1006a4df0:     	mov	x1, x24
1006a4df4:     	bl	0x10256f960 <_BUILTIN_ALL>
1006a4df8:     	mov	x23, x0
1006a4dfc:     	ldr	x8, [x24]
1006a4e00:     	subs	x8, x8, #0x1
1006a4e04:     	str	x8, [x24]
1006a4e08:     	b.eq	0x1006a5140 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x5f8>
1006a4e0c:     	cbz	x23, 0x1006a5154 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x60c>
1006a4e10:     	ldr	x8, [x25]
1006a4e14:     	ldr	x9, [x25, #0xe0]
1006a4e18:     	mov	w10, #0x2f              ; =47
1006a4e1c:     	str	w10, [x21, #0x28]
1006a4e20:     	stp	x23, x8, [x29, #-0x80]
1006a4e24:     	stur	x9, [x29, #-0x70]
1006a4e28:     	sub	x2, x29, #0x80
1006a4e2c:     	mov	x0, x19
1006a4e30:     	mov	x1, x22
1006a4e34:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a4e38:     	ldr	x8, [x23]
1006a4e3c:     	subs	x8, x8, #0x1
1006a4e40:     	str	x8, [x23]
1006a4e44:     	b.ne	0x1006a4e60 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x318>
1006a4e48:     	ldr	x8, [x23, #0x8]
1006a4e4c:     	ldr	x8, [x8, #0x30]
1006a4e50:     	mov	x22, x0
1006a4e54:     	mov	x0, x23
1006a4e58:     	blr	x8
1006a4e5c:     	mov	x0, x22
1006a4e60:     	cbz	x0, 0x1006a5188 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x640>
1006a4e64:     	ldr	x8, [x0]
1006a4e68:     	subs	x8, x8, #0x1
1006a4e6c:     	str	x8, [x0]
1006a4e70:     	b.ne	0x1006a4e80 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x338>
1006a4e74:     	ldr	x8, [x0, #0x8]
1006a4e78:     	ldr	x8, [x8, #0x30]
1006a4e7c:     	blr	x8
1006a4e80:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a4e84:     	cbz	x0, 0x1006a5610 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xac8>
1006a4e88:     	mov	x22, x0
1006a4e8c:     	ldr	x1, [x20, #0x10]
1006a4e90:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a4e94:     	ldr	x2, [x8, #0xc00]
1006a4e98:     	mov	x0, x19
1006a4e9c:     	bl	0x1006a74d4 <_LOOKUP_SUBSCRIPT>
1006a4ea0:     	mov	x24, x0
1006a4ea4:     	cbz	x0, 0x1006a51a8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x660>
1006a4ea8:     	mov	x0, x19
1006a4eac:     	mov	x1, x24
1006a4eb0:     	bl	0x10256fa2c <_BUILTIN_LEN>
1006a4eb4:     	mov	x23, x0
1006a4eb8:     	ldr	x8, [x24]
1006a4ebc:     	subs	x8, x8, #0x1
1006a4ec0:     	str	x8, [x24]
1006a4ec4:     	b.ne	0x1006a4ed8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x390>
1006a4ec8:     	ldr	x8, [x24, #0x8]
1006a4ecc:     	ldr	x8, [x8, #0x30]
1006a4ed0:     	mov	x0, x24
1006a4ed4:     	blr	x8
1006a4ed8:     	cbz	x23, 0x1006a5198 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x650>
1006a4edc:     	mov	x0, x23
1006a4ee0:     	mov	w1, #0x1388             ; =5000
1006a4ee4:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
1006a4ee8:     	mov	x24, x0
1006a4eec:     	ldr	x8, [x23]
1006a4ef0:     	subs	x8, x8, #0x1
1006a4ef4:     	str	x8, [x23]
1006a4ef8:     	b.ne	0x1006a4f0c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x3c4>
1006a4efc:     	ldr	x8, [x23, #0x8]
1006a4f00:     	ldr	x8, [x8, #0x30]
1006a4f04:     	mov	x0, x23
1006a4f08:     	blr	x8
1006a4f0c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a4f10:     	ldr	x25, [x25, #0x380]
1006a4f14:     	mov	x8, x25
1006a4f18:     	cbz	w24, 0x1006a4fac <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x464>
1006a4f1c:     	ldr	x1, [x20, #0x10]
1006a4f20:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a4f24:     	ldr	x2, [x8, #0xc08]
1006a4f28:     	mov	x0, x19
1006a4f2c:     	bl	0x1006a74d4 <_LOOKUP_SUBSCRIPT>
1006a4f30:     	mov	x24, x0
1006a4f34:     	cbz	x0, 0x1006a51a8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x660>
1006a4f38:     	mov	x0, x19
1006a4f3c:     	mov	x1, x24
1006a4f40:     	bl	0x10256fa2c <_BUILTIN_LEN>
1006a4f44:     	mov	x23, x0
1006a4f48:     	ldr	x8, [x24]
1006a4f4c:     	subs	x8, x8, #0x1
1006a4f50:     	str	x8, [x24]
1006a4f54:     	b.ne	0x1006a4f68 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x420>
1006a4f58:     	ldr	x8, [x24, #0x8]
1006a4f5c:     	ldr	x8, [x8, #0x30]
1006a4f60:     	mov	x0, x24
1006a4f64:     	blr	x8
1006a4f68:     	cbz	x23, 0x1006a5198 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x650>
1006a4f6c:     	mov	x0, x23
1006a4f70:     	mov	w1, #0x2710             ; =10000
1006a4f74:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
1006a4f78:     	mov	x24, x0
1006a4f7c:     	ldr	x8, [x23]
1006a4f80:     	subs	x8, x8, #0x1
1006a4f84:     	str	x8, [x23]
1006a4f88:     	b.ne	0x1006a4f9c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x454>
1006a4f8c:     	ldr	x8, [x23, #0x8]
1006a4f90:     	ldr	x8, [x8, #0x30]
1006a4f94:     	mov	x0, x23
1006a4f98:     	blr	x8
1006a4f9c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a4fa0:     	ldr	x8, [x8, #0x3a0]
1006a4fa4:     	cmp	w24, #0x0
1006a4fa8:     	csel	x8, x8, x25, ne
1006a4fac:     	sub	x10, x29, #0xa0
1006a4fb0:     	mov	w9, #0x30               ; =48
1006a4fb4:     	str	w9, [x21, #0x28]
1006a4fb8:     	stur	x8, [x29, #-0x80]
1006a4fbc:     	adrp	x25, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a4fc0:     	add	x25, x25, #0xc10
1006a4fc4:     	ldr	q0, [x25]
1006a4fc8:     	stur	q0, [x10, #0x28]
1006a4fcc:     	sub	x2, x29, #0x80
1006a4fd0:     	mov	x0, x19
1006a4fd4:     	mov	x1, x22
1006a4fd8:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a4fdc:     	cbz	x0, 0x1006a51a4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x65c>
1006a4fe0:     	ldr	x8, [x0]
1006a4fe4:     	subs	x8, x8, #0x1
1006a4fe8:     	str	x8, [x0]
1006a4fec:     	b.ne	0x1006a4ffc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x4b4>
1006a4ff0:     	ldr	x8, [x0, #0x8]
1006a4ff4:     	ldr	x8, [x8, #0x30]
1006a4ff8:     	blr	x8
1006a4ffc:     	bl	0x1006a4600 <_module_var_accessor_backend$services$canvas_collaboration$document$validate_value>
1006a5000:     	cbz	x0, 0x1006a5640 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xaf8>
1006a5004:     	mov	x1, x0
1006a5008:     	ldr	x2, [x20, #0x10]
1006a500c:     	mov	w8, #0x31               ; =49
1006a5010:     	str	w8, [x21, #0x28]
1006a5014:     	mov	x0, x19
1006a5018:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006a501c:     	cbz	x0, 0x1006a5500 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x9b8>
1006a5020:     	ldr	x8, [x0]
1006a5024:     	subs	x8, x8, #0x1
1006a5028:     	str	x8, [x0]
1006a502c:     	b.ne	0x1006a503c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x4f4>
1006a5030:     	ldr	x8, [x0, #0x8]
1006a5034:     	ldr	x8, [x8, #0x30]
1006a5038:     	blr	x8
1006a503c:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a5040:     	cbz	x0, 0x1006a5674 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xb2c>
1006a5044:     	mov	x22, x0
1006a5048:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006a504c:     	ldr	x0, [x8, #0x938]
1006a5050:     	ldr	x23, [x0, #0x20]
1006a5054:     	ldrb	w8, [x23, #0xa]
1006a5058:     	cbz	w8, 0x1006a5680 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xb38>
1006a505c:     	ldr	w8, [x23, #0xc]
1006a5060:     	cbnz	w8, 0x1006a5078 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x530>
1006a5064:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006a5068:     	ldr	w8, [x9, #0x720]
1006a506c:     	add	w10, w8, #0x1
1006a5070:     	str	w10, [x9, #0x720]
1006a5074:     	str	w8, [x23, #0xc]
1006a5078:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006a507c:     	ldr	w10, [x9, #0x740]
1006a5080:     	cmp	w8, w10
1006a5084:     	b.ne	0x1006a5538 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x9f0>
1006a5088:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a508c:     	ldr	x0, [x8, #0xaa0]
1006a5090:     	b	0x1006a5558 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xa10>
1006a5094:     	ldr	x8, [x23, #0x8]
1006a5098:     	ldr	x8, [x8, #0x30]
1006a509c:     	mov	x22, x0
1006a50a0:     	mov	x0, x23
1006a50a4:     	blr	x8
1006a50a8:     	mov	x0, x22
1006a50ac:     	cbnz	x22, 0x1006a4d48 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x200>
1006a50b0:     	mov	x24, #0x0               ; =0
1006a50b4:     	str	xzr, [sp, #0x68]
1006a50b8:     	mov	x23, #0x0               ; =0
1006a50bc:     	mov	x28, #0x0               ; =0
1006a50c0:     	mov	x27, #0x0               ; =0
1006a50c4:     	mov	x25, #0x0               ; =0
1006a50c8:     	ldr	q0, [x19, #0x60]
1006a50cc:     	stur	q0, [x29, #-0xa0]
1006a50d0:     	ldr	x8, [x19, #0x70]
1006a50d4:     	stur	x8, [x29, #-0x90]
1006a50d8:     	stp	xzr, xzr, [x19, #0x68]
1006a50dc:     	str	xzr, [x19, #0x60]
1006a50e0:     	mov	w26, #0x2e              ; =46
1006a50e4:     	b	0x1006a51d8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x690>
1006a50e8:     	mov	x24, #0x0               ; =0
1006a50ec:     	str	xzr, [sp, #0x68]
1006a50f0:     	mov	x23, #0x0               ; =0
1006a50f4:     	mov	x28, #0x0               ; =0
1006a50f8:     	mov	x27, #0x0               ; =0
1006a50fc:     	b	0x1006a50c8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x580>
1006a5100:     	ldr	x8, [x25, #0x8]
1006a5104:     	ldr	x8, [x8, #0x30]
1006a5108:     	mov	x0, x25
1006a510c:     	blr	x8
1006a5110:     	ldr	x8, [x24]
1006a5114:     	subs	x8, x8, #0x1
1006a5118:     	str	x8, [x24]
1006a511c:     	b.ne	0x1006a4ce8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1a0>
1006a5120:     	ldr	x8, [x24, #0x8]
1006a5124:     	ldr	x8, [x8, #0x30]
1006a5128:     	mov	x0, x24
1006a512c:     	blr	x8
1006a5130:     	cbnz	x23, 0x1006a4d04 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1bc>
1006a5134:     	mov	x24, #0x0               ; =0
1006a5138:     	str	xzr, [sp, #0x68]
1006a513c:     	b	0x1006a50bc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x574>
1006a5140:     	ldr	x8, [x24, #0x8]
1006a5144:     	ldr	x8, [x8, #0x30]
1006a5148:     	mov	x0, x24
1006a514c:     	blr	x8
1006a5150:     	cbnz	x23, 0x1006a4e10 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2c8>
1006a5154:     	mov	x24, #0x0               ; =0
1006a5158:     	str	xzr, [sp, #0x68]
1006a515c:     	mov	x28, #0x0               ; =0
1006a5160:     	mov	x27, #0x0               ; =0
1006a5164:     	mov	x25, #0x0               ; =0
1006a5168:     	ldr	q0, [x19, #0x60]
1006a516c:     	stur	q0, [x29, #-0xa0]
1006a5170:     	ldr	x8, [x19, #0x70]
1006a5174:     	stur	x8, [x29, #-0x90]
1006a5178:     	stp	xzr, xzr, [x19, #0x68]
1006a517c:     	str	xzr, [x19, #0x60]
1006a5180:     	mov	w26, #0x2f              ; =47
1006a5184:     	b	0x1006a51d8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x690>
1006a5188:     	mov	x24, #0x0               ; =0
1006a518c:     	str	xzr, [sp, #0x68]
1006a5190:     	mov	x23, #0x0               ; =0
1006a5194:     	b	0x1006a515c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x614>
1006a5198:     	mov	x24, #0x0               ; =0
1006a519c:     	str	xzr, [sp, #0x68]
1006a51a0:     	b	0x1006a51b0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x668>
1006a51a4:     	mov	x24, #0x0               ; =0
1006a51a8:     	str	xzr, [sp, #0x68]
1006a51ac:     	mov	x23, #0x0               ; =0
1006a51b0:     	mov	x28, #0x0               ; =0
1006a51b4:     	mov	x27, #0x0               ; =0
1006a51b8:     	mov	x25, #0x0               ; =0
1006a51bc:     	ldr	q0, [x19, #0x60]
1006a51c0:     	stur	q0, [x29, #-0xa0]
1006a51c4:     	ldr	x8, [x19, #0x70]
1006a51c8:     	stur	x8, [x29, #-0x90]
1006a51cc:     	stp	xzr, xzr, [x19, #0x68]
1006a51d0:     	str	xzr, [x19, #0x60]
1006a51d4:     	mov	w26, #0x30              ; =48
1006a51d8:     	ldur	x22, [x29, #-0x90]
1006a51dc:     	cbz	x22, 0x1006a5214 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x6cc>
1006a51e0:     	ldr	x8, [x22, #0x18]
1006a51e4:     	cmp	x8, x21
1006a51e8:     	b.eq	0x1006a5254 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x70c>
1006a51ec:     	mov	x0, x21
1006a51f0:     	mov	x1, x26
1006a51f4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006a51f8:     	str	x22, [x0, #0x10]
1006a51fc:     	ldr	x8, [x22]
1006a5200:     	add	x8, x8, #0x1
1006a5204:     	str	x8, [x22]
1006a5208:     	ldur	x8, [x29, #-0x90]
1006a520c:     	cbnz	x8, 0x1006a5228 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x6e0>
1006a5210:     	b	0x1006a5250 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x708>
1006a5214:     	mov	x0, x21
1006a5218:     	mov	x1, x26
1006a521c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006a5220:     	ldur	x8, [x29, #-0x90]
1006a5224:     	cbz	x8, 0x1006a5250 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x708>
1006a5228:     	ldr	x9, [x8]
1006a522c:     	subs	x9, x9, #0x1
1006a5230:     	str	x9, [x8]
1006a5234:     	b.ne	0x1006a5250 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x708>
1006a5238:     	ldr	x9, [x8, #0x8]
1006a523c:     	ldr	x9, [x9, #0x30]
1006a5240:     	mov	x22, x0
1006a5244:     	mov	x0, x8
1006a5248:     	blr	x9
1006a524c:     	mov	x0, x22
1006a5250:     	stur	x0, [x29, #-0x90]
1006a5254:     	ldr	x26, [sp, #0x68]
1006a5258:     	stp	x26, x24, [sp, #0x28]
1006a525c:     	stp	x28, x23, [sp, #0x18]
1006a5260:     	stp	x25, x27, [sp, #0x8]
1006a5264:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
1006a5268:     	add	x1, x1, #0x27d
1006a526c:     	str	x20, [sp]
1006a5270:     	mov	x0, x21
1006a5274:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006a5278:     	adrp	x22, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a527c:     	ldr	x0, [x22, #0xa90]
1006a5280:     	cmp	x21, x0
1006a5284:     	b.ne	0x1006a52a8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x760>
1006a5288:     	ldr	x8, [x0]
1006a528c:     	subs	x8, x8, #0x1
1006a5290:     	str	x8, [x0]
1006a5294:     	b.ne	0x1006a52a4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x75c>
1006a5298:     	ldr	x8, [x0, #0x8]
1006a529c:     	ldr	x8, [x8, #0x30]
1006a52a0:     	blr	x8
1006a52a4:     	str	xzr, [x22, #0xa90]
1006a52a8:     	ldr	x8, [x19, #0x38]
1006a52ac:     	ldr	x9, [x8, #0x8]
1006a52b0:     	ldp	x21, x9, [x9, #0x28]
1006a52b4:     	str	x9, [x8, #0x8]
1006a52b8:     	mov	w8, #-0x1               ; =-1
1006a52bc:     	str	w8, [x21, #0x40]
1006a52c0:     	ldr	x0, [x21, #0x10]
1006a52c4:     	cbz	x0, 0x1006a52dc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x794>
1006a52c8:     	str	xzr, [x21, #0x10]
1006a52cc:     	ldr	x8, [x0]
1006a52d0:     	subs	x8, x8, #0x1
1006a52d4:     	str	x8, [x0]
1006a52d8:     	b.eq	0x1006a54e0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x998>
1006a52dc:     	ldr	x8, [x21]
1006a52e0:     	subs	x8, x8, #0x1
1006a52e4:     	str	x8, [x21]
1006a52e8:     	b.ne	0x1006a52fc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x7b4>
1006a52ec:     	ldr	x8, [x21, #0x8]
1006a52f0:     	ldr	x8, [x8, #0x30]
1006a52f4:     	mov	x0, x21
1006a52f8:     	blr	x8
1006a52fc:     	str	xzr, [x21, #0x88]
1006a5300:     	ldur	q0, [x29, #-0xa0]
1006a5304:     	str	q0, [sp, #0x70]
1006a5308:     	ldur	x8, [x29, #-0x90]
1006a530c:     	str	x8, [sp, #0x80]
1006a5310:     	stp	xzr, xzr, [x29, #-0xa0]
1006a5314:     	stur	xzr, [x29, #-0x90]
1006a5318:     	ldr	x8, [x20]
1006a531c:     	subs	x8, x8, #0x1
1006a5320:     	str	x8, [x20]
1006a5324:     	b.ne	0x1006a5338 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x7f0>
1006a5328:     	ldr	x8, [x20, #0x8]
1006a532c:     	ldr	x8, [x8, #0x30]
1006a5330:     	mov	x0, x20
1006a5334:     	blr	x8
1006a5338:     	cbz	x25, 0x1006a535c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x814>
1006a533c:     	ldr	x8, [x25]
1006a5340:     	subs	x8, x8, #0x1
1006a5344:     	str	x8, [x25]
1006a5348:     	b.ne	0x1006a535c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x814>
1006a534c:     	ldr	x8, [x25, #0x8]
1006a5350:     	ldr	x8, [x8, #0x30]
1006a5354:     	mov	x0, x25
1006a5358:     	blr	x8
1006a535c:     	cbz	x27, 0x1006a5380 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x838>
1006a5360:     	ldr	x8, [x27]
1006a5364:     	subs	x8, x8, #0x1
1006a5368:     	str	x8, [x27]
1006a536c:     	b.ne	0x1006a5380 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x838>
1006a5370:     	ldr	x8, [x27, #0x8]
1006a5374:     	ldr	x8, [x8, #0x30]
1006a5378:     	mov	x0, x27
1006a537c:     	blr	x8
1006a5380:     	cbz	x28, 0x1006a53a4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x85c>
1006a5384:     	ldr	x8, [x28]
1006a5388:     	subs	x8, x8, #0x1
1006a538c:     	str	x8, [x28]
1006a5390:     	b.ne	0x1006a53a4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x85c>
1006a5394:     	ldr	x8, [x28, #0x8]
1006a5398:     	ldr	x8, [x8, #0x30]
1006a539c:     	mov	x0, x28
1006a53a0:     	blr	x8
1006a53a4:     	cbz	x23, 0x1006a53c8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x880>
1006a53a8:     	ldr	x8, [x23]
1006a53ac:     	subs	x8, x8, #0x1
1006a53b0:     	str	x8, [x23]
1006a53b4:     	b.ne	0x1006a53c8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x880>
1006a53b8:     	ldr	x8, [x23, #0x8]
1006a53bc:     	ldr	x8, [x8, #0x30]
1006a53c0:     	mov	x0, x23
1006a53c4:     	blr	x8
1006a53c8:     	cbz	x26, 0x1006a53ec <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x8a4>
1006a53cc:     	ldr	x8, [x26]
1006a53d0:     	subs	x8, x8, #0x1
1006a53d4:     	str	x8, [x26]
1006a53d8:     	b.ne	0x1006a53ec <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x8a4>
1006a53dc:     	ldr	x8, [x26, #0x8]
1006a53e0:     	ldr	x8, [x8, #0x30]
1006a53e4:     	mov	x0, x26
1006a53e8:     	blr	x8
1006a53ec:     	cbz	x24, 0x1006a5410 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x8c8>
1006a53f0:     	ldr	x8, [x24]
1006a53f4:     	subs	x8, x8, #0x1
1006a53f8:     	str	x8, [x24]
1006a53fc:     	b.ne	0x1006a5410 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x8c8>
1006a5400:     	ldr	x8, [x24, #0x8]
1006a5404:     	ldr	x8, [x8, #0x30]
1006a5408:     	mov	x0, x24
1006a540c:     	blr	x8
1006a5410:     	ldr	q0, [sp, #0x70]
1006a5414:     	stur	q0, [x29, #-0xa0]
1006a5418:     	ldr	x8, [sp, #0x80]
1006a541c:     	stur	x8, [x29, #-0x90]
1006a5420:     	ldp	x0, x20, [x19, #0x60]
1006a5424:     	ldr	x24, [x19, #0x70]
1006a5428:     	ldur	q0, [x29, #-0xa0]
1006a542c:     	str	q0, [x19, #0x60]
1006a5430:     	str	x8, [x19, #0x70]
1006a5434:     	cbz	x0, 0x1006a5454 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x90c>
1006a5438:     	ldr	x8, [x0]
1006a543c:     	subs	x8, x8, #0x1
1006a5440:     	str	x8, [x0]
1006a5444:     	b.ne	0x1006a5454 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x90c>
1006a5448:     	ldr	x8, [x0, #0x8]
1006a544c:     	ldr	x8, [x8, #0x30]
1006a5450:     	blr	x8
1006a5454:     	cbz	x20, 0x1006a5478 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x930>
1006a5458:     	ldr	x8, [x20]
1006a545c:     	subs	x8, x8, #0x1
1006a5460:     	str	x8, [x20]
1006a5464:     	b.ne	0x1006a5478 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x930>
1006a5468:     	ldr	x8, [x20, #0x8]
1006a546c:     	ldr	x8, [x8, #0x30]
1006a5470:     	mov	x0, x20
1006a5474:     	blr	x8
1006a5478:     	mov	x0, #0x0                ; =0
1006a547c:     	cbz	x24, 0x1006a54a8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x960>
1006a5480:     	ldr	x8, [x24]
1006a5484:     	subs	x8, x8, #0x1
1006a5488:     	str	x8, [x24]
1006a548c:     	b.ne	0x1006a54a8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x960>
1006a5490:     	ldr	x8, [x24, #0x8]
1006a5494:     	ldr	x8, [x8, #0x30]
1006a5498:     	mov	x19, x0
1006a549c:     	mov	x0, x24
1006a54a0:     	blr	x8
1006a54a4:     	mov	x0, x19
1006a54a8:     	ldur	x8, [x29, #-0x68]
1006a54ac:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a54b0:     	ldr	x9, [x9, #0x10]
1006a54b4:     	ldr	x9, [x9]
1006a54b8:     	cmp	x9, x8
1006a54bc:     	b.ne	0x1006a6fc8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2480>
1006a54c0:     	ldp	x29, x30, [sp, #0x190]
1006a54c4:     	ldp	x20, x19, [sp, #0x180]
1006a54c8:     	ldp	x22, x21, [sp, #0x170]
1006a54cc:     	ldp	x24, x23, [sp, #0x160]
1006a54d0:     	ldp	x26, x25, [sp, #0x150]
1006a54d4:     	ldp	x28, x27, [sp, #0x140]
1006a54d8:     	add	sp, sp, #0x1a0
1006a54dc:     	ret
1006a54e0:     	ldr	x8, [x0, #0x8]
1006a54e4:     	ldr	x8, [x8, #0x30]
1006a54e8:     	blr	x8
1006a54ec:     	ldr	x8, [x21]
1006a54f0:     	subs	x8, x8, #0x1
1006a54f4:     	str	x8, [x21]
1006a54f8:     	b.ne	0x1006a52fc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x7b4>
1006a54fc:     	b	0x1006a52ec <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x7a4>
1006a5500:     	mov	x24, #0x0               ; =0
1006a5504:     	str	xzr, [sp, #0x68]
1006a5508:     	mov	x23, #0x0               ; =0
1006a550c:     	mov	x28, #0x0               ; =0
1006a5510:     	mov	x27, #0x0               ; =0
1006a5514:     	mov	x25, #0x0               ; =0
1006a5518:     	ldr	q0, [x19, #0x60]
1006a551c:     	stur	q0, [x29, #-0xa0]
1006a5520:     	ldr	x8, [x19, #0x70]
1006a5524:     	stur	x8, [x29, #-0x90]
1006a5528:     	stp	xzr, xzr, [x19, #0x68]
1006a552c:     	str	xzr, [x19, #0x60]
1006a5530:     	mov	w26, #0x31              ; =49
1006a5534:     	b	0x1006a51d8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x690>
1006a5538:     	str	w8, [x9, #0x740]
1006a553c:     	adrp	x24, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a5540:     	add	x24, x24, #0xaa0
1006a5544:     	ldr	x1, [x24, #0x180]
1006a5548:     	ldr	x2, [x1, #0x18]
1006a554c:     	mov	x0, x23
1006a5550:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006a5554:     	str	x0, [x24]
1006a5558:     	tbnz	x0, #0x3f, 0x1006a5694 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xb4c>
1006a555c:     	ldrb	w8, [x23, #0x9]
1006a5560:     	mov	w9, #0x1                ; =1
1006a5564:     	lsl	x8, x9, x8
1006a5568:     	add	x8, x23, x8
1006a556c:     	add	x24, x8, #0x20
1006a5570:     	add	x8, x24, x0, lsl #4
1006a5574:     	ldr	x1, [x8, #0x8]
1006a5578:     	cbnz	x1, 0x1006a56b4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xb6c>
1006a557c:     	adrp	x26, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a5580:     	add	x26, x26, #0xaa0
1006a5584:     	ldr	x1, [x26, #0x180]
1006a5588:     	ldr	x2, [x1, #0x18]
1006a558c:     	mov	x0, x23
1006a5590:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006a5594:     	str	x0, [x26]
1006a5598:     	tbnz	x0, #0x3f, 0x1006a5694 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xb4c>
1006a559c:     	add	x8, x24, x0, lsl #4
1006a55a0:     	ldr	x1, [x8, #0x8]
1006a55a4:     	b	0x1006a5690 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xb48>
1006a55a8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a55ac:     	ldr	x2, [x8, #0xb08]
1006a55b0:     	sub	x1, x29, #0xa0
1006a55b4:     	mov	x0, x19
1006a55b8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a55bc:     	mov	x24, #0x0               ; =0
1006a55c0:     	str	xzr, [sp, #0x68]
1006a55c4:     	mov	x23, #0x0               ; =0
1006a55c8:     	mov	x28, #0x0               ; =0
1006a55cc:     	mov	x27, #0x0               ; =0
1006a55d0:     	mov	x25, #0x0               ; =0
1006a55d4:     	mov	w26, #0x2e              ; =46
1006a55d8:     	b	0x1006a51d8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x690>
1006a55dc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a55e0:     	ldr	x2, [x8, #0xb08]
1006a55e4:     	sub	x1, x29, #0xa0
1006a55e8:     	mov	x0, x19
1006a55ec:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a55f0:     	mov	x24, #0x0               ; =0
1006a55f4:     	str	xzr, [sp, #0x68]
1006a55f8:     	mov	x23, #0x0               ; =0
1006a55fc:     	mov	x28, #0x0               ; =0
1006a5600:     	mov	x27, #0x0               ; =0
1006a5604:     	mov	x25, #0x0               ; =0
1006a5608:     	mov	w26, #0x2f              ; =47
1006a560c:     	b	0x1006a51d8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x690>
1006a5610:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a5614:     	ldr	x2, [x8, #0xb08]
1006a5618:     	sub	x1, x29, #0xa0
1006a561c:     	mov	x0, x19
1006a5620:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a5624:     	mov	x24, #0x0               ; =0
1006a5628:     	str	xzr, [sp, #0x68]
1006a562c:     	mov	x23, #0x0               ; =0
1006a5630:     	mov	x28, #0x0               ; =0
1006a5634:     	mov	x27, #0x0               ; =0
1006a5638:     	mov	x25, #0x0               ; =0
1006a563c:     	b	0x1006a51d4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x68c>
1006a5640:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a5644:     	ldr	x2, [x8, #0xb90]
1006a5648:     	sub	x1, x29, #0xa0
1006a564c:     	mov	x0, x19
1006a5650:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a5654:     	mov	x24, #0x0               ; =0
1006a5658:     	str	xzr, [sp, #0x68]
1006a565c:     	mov	x23, #0x0               ; =0
1006a5660:     	mov	x28, #0x0               ; =0
1006a5664:     	mov	x27, #0x0               ; =0
1006a5668:     	mov	x25, #0x0               ; =0
1006a566c:     	mov	w26, #0x31              ; =49
1006a5670:     	b	0x1006a51d8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x690>
1006a5674:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a5678:     	ldr	x2, [x8, #0xb08]
1006a567c:     	b	0x1006a6d78 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2230>
1006a5680:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a5684:     	ldr	x1, [x8, #0xc20]
1006a5688:     	bl	0x1006a0e98 <_GET_STRING_DICT_VALUE>
1006a568c:     	mov	x1, x0
1006a5690:     	cbnz	x1, 0x1006a56b4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xb6c>
1006a5694:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006a5698:     	add	x8, x8, #0x390
1006a569c:     	ldr	x0, [x8]
1006a56a0:     	adrp	x23, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a56a4:     	ldr	x1, [x23, #0xc20]
1006a56a8:     	bl	0x1006a0e98 <_GET_STRING_DICT_VALUE>
1006a56ac:     	mov	x1, x0
1006a56b0:     	cbz	x0, 0x1006a6d74 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x222c>
1006a56b4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a56b8:     	ldr	x2, [x8, #0xc28]
1006a56bc:     	mov	x0, x19
1006a56c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a56c4:     	mov	x23, x0
1006a56c8:     	cbz	x0, 0x1006a58a8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xd60>
1006a56cc:     	ldr	x8, [x20, #0x10]
1006a56d0:     	mov	w9, #0x32               ; =50
1006a56d4:     	str	w9, [x21, #0x28]
1006a56d8:     	stur	x8, [x29, #-0x80]
1006a56dc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a56e0:     	add	x8, x8, #0xc30
1006a56e4:     	ldp	x9, x4, [x8]
1006a56e8:     	sub	x2, x29, #0x80
1006a56ec:     	add	x3, x9, #0x18
1006a56f0:     	mov	x0, x19
1006a56f4:     	mov	x1, x23
1006a56f8:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
1006a56fc:     	mov	x24, x0
1006a5700:     	ldr	x8, [x23]
1006a5704:     	subs	x8, x8, #0x1
1006a5708:     	str	x8, [x23]
1006a570c:     	b.ne	0x1006a5720 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xbd8>
1006a5710:     	ldr	x8, [x23, #0x8]
1006a5714:     	ldr	x8, [x8, #0x30]
1006a5718:     	mov	x0, x23
1006a571c:     	blr	x8
1006a5720:     	cbz	x24, 0x1006a58b8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xd70>
1006a5724:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a5728:     	ldr	x2, [x8, #0xc40]
1006a572c:     	mov	x0, x19
1006a5730:     	mov	x1, x24
1006a5734:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a5738:     	mov	x23, x0
1006a573c:     	ldr	x8, [x24]
1006a5740:     	subs	x8, x8, #0x1
1006a5744:     	str	x8, [x24]
1006a5748:     	b.ne	0x1006a575c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xc14>
1006a574c:     	ldr	x8, [x24, #0x8]
1006a5750:     	ldr	x8, [x8, #0x30]
1006a5754:     	mov	x0, x24
1006a5758:     	blr	x8
1006a575c:     	cbz	x23, 0x1006a58a8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xd60>
1006a5760:     	mov	w8, #0x32               ; =50
1006a5764:     	str	w8, [x21, #0x28]
1006a5768:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a576c:     	ldr	x2, [x8, #0xc48]
1006a5770:     	mov	x0, x19
1006a5774:     	mov	x1, x23
1006a5778:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006a577c:     	mov	x24, x0
1006a5780:     	ldr	x8, [x23]
1006a5784:     	subs	x8, x8, #0x1
1006a5788:     	str	x8, [x23]
1006a578c:     	b.ne	0x1006a57a0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xc58>
1006a5790:     	ldr	x8, [x23, #0x8]
1006a5794:     	ldr	x8, [x8, #0x30]
1006a5798:     	mov	x0, x23
1006a579c:     	blr	x8
1006a57a0:     	cbz	x24, 0x1006a58b8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xd70>
1006a57a4:     	mov	x0, x19
1006a57a8:     	mov	x1, x24
1006a57ac:     	bl	0x10256fa2c <_BUILTIN_LEN>
1006a57b0:     	mov	x23, x0
1006a57b4:     	ldr	x8, [x24]
1006a57b8:     	subs	x8, x8, #0x1
1006a57bc:     	str	x8, [x24]
1006a57c0:     	b.ne	0x1006a57d4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xc8c>
1006a57c4:     	ldr	x8, [x24, #0x8]
1006a57c8:     	ldr	x8, [x8, #0x30]
1006a57cc:     	mov	x0, x24
1006a57d0:     	blr	x8
1006a57d4:     	cbz	x23, 0x1006a58a8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xd60>
1006a57d8:     	bl	0x1006a773c <_module_var_accessor_backend$services$canvas_collaboration$document$MAX_DOCUMENT_BYTES>
1006a57dc:     	cbz	x0, 0x1006a721c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x26d4>
1006a57e0:     	mov	x1, x0
1006a57e4:     	mov	x0, x23
1006a57e8:     	bl	0x10243412c <_RICH_COMPARE_LE_OBJECT_LONG_OBJECT>
1006a57ec:     	mov	x24, x0
1006a57f0:     	ldr	x8, [x23]
1006a57f4:     	subs	x8, x8, #0x1
1006a57f8:     	str	x8, [x23]
1006a57fc:     	b.ne	0x1006a5810 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xcc8>
1006a5800:     	ldr	x8, [x23, #0x8]
1006a5804:     	ldr	x8, [x8, #0x30]
1006a5808:     	mov	x0, x23
1006a580c:     	blr	x8
1006a5810:     	cbz	x24, 0x1006a58b8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xd70>
1006a5814:     	ldr	x8, [x25]
1006a5818:     	ldr	x9, [x25, #0x48]
1006a581c:     	mov	w10, #0x32              ; =50
1006a5820:     	str	w10, [x21, #0x28]
1006a5824:     	stp	x24, x8, [x29, #-0x80]
1006a5828:     	stur	x9, [x29, #-0x70]
1006a582c:     	sub	x2, x29, #0x80
1006a5830:     	mov	x0, x19
1006a5834:     	mov	x1, x22
1006a5838:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a583c:     	ldr	x8, [x24]
1006a5840:     	subs	x8, x8, #0x1
1006a5844:     	str	x8, [x24]
1006a5848:     	b.ne	0x1006a5864 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xd1c>
1006a584c:     	ldr	x8, [x24, #0x8]
1006a5850:     	ldr	x8, [x8, #0x30]
1006a5854:     	mov	x22, x0
1006a5858:     	mov	x0, x24
1006a585c:     	blr	x8
1006a5860:     	mov	x0, x22
1006a5864:     	cbz	x0, 0x1006a58b4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xd6c>
1006a5868:     	ldr	x8, [x0]
1006a586c:     	subs	x8, x8, #0x1
1006a5870:     	str	x8, [x0]
1006a5874:     	b.ne	0x1006a5884 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xd3c>
1006a5878:     	ldr	x8, [x0, #0x8]
1006a587c:     	ldr	x8, [x8, #0x30]
1006a5880:     	blr	x8
1006a5884:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a5888:     	ldr	x22, [x8, #0xc60]
1006a588c:     	ldr	x8, [x22, #0x8]
1006a5890:     	ldr	x8, [x8, #0xd8]
1006a5894:     	cbz	x8, 0x1006a58ec <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xda4>
1006a5898:     	mov	x0, x22
1006a589c:     	blr	x8
1006a58a0:     	mov	x12, x0
1006a58a4:     	b	0x1006a59a0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xe58>
1006a58a8:     	mov	x24, #0x0               ; =0
1006a58ac:     	str	xzr, [sp, #0x68]
1006a58b0:     	b	0x1006a58c0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xd78>
1006a58b4:     	mov	x24, #0x0               ; =0
1006a58b8:     	str	xzr, [sp, #0x68]
1006a58bc:     	mov	x23, #0x0               ; =0
1006a58c0:     	mov	x28, #0x0               ; =0
1006a58c4:     	mov	x27, #0x0               ; =0
1006a58c8:     	mov	x25, #0x0               ; =0
1006a58cc:     	ldr	q0, [x19, #0x60]
1006a58d0:     	stur	q0, [x29, #-0xa0]
1006a58d4:     	ldr	x8, [x19, #0x70]
1006a58d8:     	stur	x8, [x29, #-0x90]
1006a58dc:     	stp	xzr, xzr, [x19, #0x68]
1006a58e0:     	str	xzr, [x19, #0x60]
1006a58e4:     	mov	w26, #0x32              ; =50
1006a58e8:     	b	0x1006a51d8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x690>
1006a58ec:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a58f0:     	ldr	x23, [x23, #0x288]
1006a58f4:     	ldr	x8, [x23, #0xa8]
1006a58f8:     	lsr	x9, x8, #10
1006a58fc:     	and	x9, x9, #0x10
1006a5900:     	and	x8, x8, #0x10
1006a5904:     	add	x24, x9, x8
1006a5908:     	ldr	x8, [x23, #0x20]
1006a590c:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
1006a5910:     	add	x9, x9, #0x308
1006a5914:     	ldr	x9, [x9]
1006a5918:     	add	x1, x24, x8
1006a591c:     	mov	x0, #0x0                ; =0
1006a5920:     	blr	x9
1006a5924:     	add	x24, x0, x24
1006a5928:     	stp	xzr, xzr, [x0]
1006a592c:     	mov	x0, x24
1006a5930:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
1006a5934:     	mov	x12, x24
1006a5938:     	str	x23, [x24, #0x8]
1006a593c:     	ldrb	w8, [x23, #0xa9]
1006a5940:     	tbz	w8, #0x1, 0x1006a5950 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xe08>
1006a5944:     	ldr	x8, [x23]
1006a5948:     	add	x8, x8, #0x1
1006a594c:     	str	x8, [x23]
1006a5950:     	mov	w8, #0x1                ; =1
1006a5954:     	str	x8, [x12]
1006a5958:     	str	xzr, [x12, #0x10]
1006a595c:     	ldr	x8, [x22]
1006a5960:     	add	x8, x8, #0x1
1006a5964:     	str	x8, [x22]
1006a5968:     	str	x22, [x12, #0x18]
1006a596c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a5970:     	ldr	x8, [x8, #0x358]
1006a5974:     	sub	x9, x12, #0x10
1006a5978:     	ldr	x8, [x8, #0x270]
1006a597c:     	ldr	x8, [x8, #0x10]
1006a5980:     	ldr	x8, [x8, #0x2e8]
1006a5984:     	ldr	x10, [x8, #0x8]
1006a5988:     	str	x9, [x10]
1006a598c:     	ldur	x11, [x12, #-0x8]
1006a5990:     	and	x11, x11, #0x3
1006a5994:     	orr	x10, x11, x10
1006a5998:     	stp	x8, x10, [x12, #-0x10]
1006a599c:     	str	x9, [x8, #0x8]
1006a59a0:     	mov	x24, #0x0               ; =0
1006a59a4:     	mov	x22, #0x0               ; =0
1006a59a8:     	mov	x23, #0x0               ; =0
1006a59ac:     	mov	x28, #0x0               ; =0
1006a59b0:     	mov	x27, #0x0               ; =0
1006a59b4:     	mov	x25, #0x0               ; =0
1006a59b8:     	str	x12, [sp, #0x50]
1006a59bc:     	ldr	x8, [x12, #0x8]
1006a59c0:     	ldr	x8, [x8, #0xe0]
1006a59c4:     	mov	x0, x12
1006a59c8:     	blr	x8
1006a59cc:     	str	x22, [sp, #0x68]
1006a59d0:     	cbz	x0, 0x1006a6ac8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f80>
1006a59d4:     	mov	x9, x0
1006a59d8:     	str	x0, [sp, #0x58]
1006a59dc:     	cbz	x25, 0x1006a5a38 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xef0>
1006a59e0:     	ldr	x8, [x25]
1006a59e4:     	subs	x8, x8, #0x1
1006a59e8:     	str	x8, [x25]
1006a59ec:     	b.ne	0x1006a5a04 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xebc>
1006a59f0:     	ldr	x8, [x25, #0x8]
1006a59f4:     	ldr	x8, [x8, #0x30]
1006a59f8:     	mov	x0, x25
1006a59fc:     	blr	x8
1006a5a00:     	ldr	x9, [sp, #0x58]
1006a5a04:     	ldr	x8, [x9]
1006a5a08:     	add	x8, x8, #0x1
1006a5a0c:     	str	x8, [x9]
1006a5a10:     	ldr	x8, [x25]
1006a5a14:     	subs	x8, x8, #0x1
1006a5a18:     	str	x8, [x25]
1006a5a1c:     	b.ne	0x1006a5a44 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xefc>
1006a5a20:     	ldr	x8, [x25, #0x8]
1006a5a24:     	ldr	x8, [x8, #0x30]
1006a5a28:     	mov	x0, x25
1006a5a2c:     	blr	x8
1006a5a30:     	ldr	x9, [sp, #0x58]
1006a5a34:     	b	0x1006a5a44 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xefc>
1006a5a38:     	ldr	x8, [x9]
1006a5a3c:     	add	x8, x8, #0x1
1006a5a40:     	str	x8, [x9]
1006a5a44:     	ldr	x1, [x20, #0x10]
1006a5a48:     	cbz	x1, 0x1006a6c54 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x210c>
1006a5a4c:     	mov	x0, x19
1006a5a50:     	mov	x2, x9
1006a5a54:     	bl	0x1006a74d4 <_LOOKUP_SUBSCRIPT>
1006a5a58:     	cbz	x0, 0x1006a69d0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1e88>
1006a5a5c:     	mov	x26, x0
1006a5a60:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a5a64:     	ldr	x2, [x8, #0xb28]
1006a5a68:     	mov	x0, x19
1006a5a6c:     	mov	x1, x26
1006a5a70:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a5a74:     	mov	x25, x0
1006a5a78:     	ldr	x8, [x26]
1006a5a7c:     	subs	x8, x8, #0x1
1006a5a80:     	str	x8, [x26]
1006a5a84:     	b.ne	0x1006a5a98 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xf50>
1006a5a88:     	ldr	x8, [x26, #0x8]
1006a5a8c:     	ldr	x8, [x8, #0x30]
1006a5a90:     	mov	x0, x26
1006a5a94:     	blr	x8
1006a5a98:     	cbz	x25, 0x1006a69d0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1e88>
1006a5a9c:     	mov	w8, #0x34               ; =52
1006a5aa0:     	str	w8, [x21, #0x28]
1006a5aa4:     	mov	x0, x19
1006a5aa8:     	mov	x1, x25
1006a5aac:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006a5ab0:     	mov	x26, x0
1006a5ab4:     	ldr	x8, [x25]
1006a5ab8:     	subs	x8, x8, #0x1
1006a5abc:     	str	x8, [x25]
1006a5ac0:     	b.ne	0x1006a5ad4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xf8c>
1006a5ac4:     	ldr	x8, [x25, #0x8]
1006a5ac8:     	ldr	x8, [x8, #0x30]
1006a5acc:     	mov	x0, x25
1006a5ad0:     	blr	x8
1006a5ad4:     	cbz	x26, 0x1006a69d0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1e88>
1006a5ad8:     	mov	x0, x26
1006a5adc:     	bl	0x1024948bc <_MAKE_ITERATOR>
1006a5ae0:     	mov	x22, x0
1006a5ae4:     	ldr	x8, [x26]
1006a5ae8:     	subs	x8, x8, #0x1
1006a5aec:     	str	x8, [x26]
1006a5af0:     	b.ne	0x1006a5b04 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xfbc>
1006a5af4:     	ldr	x8, [x26, #0x8]
1006a5af8:     	ldr	x8, [x8, #0x30]
1006a5afc:     	mov	x0, x26
1006a5b00:     	blr	x8
1006a5b04:     	cbz	x22, 0x1006a69d0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1e88>
1006a5b08:     	mov	x25, #0x0               ; =0
1006a5b0c:     	str	x22, [sp, #0x48]
1006a5b10:     	ldr	x8, [x22, #0x8]
1006a5b14:     	ldr	x8, [x8, #0xe0]
1006a5b18:     	cbz	x8, 0x1006a6938 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1df0>
1006a5b1c:     	mov	x0, x22
1006a5b20:     	blr	x8
1006a5b24:     	cbz	x0, 0x1006a6948 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1e00>
1006a5b28:     	cbz	x25, 0x1006a5b54 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x100c>
1006a5b2c:     	ldr	x8, [x25]
1006a5b30:     	subs	x8, x8, #0x1
1006a5b34:     	str	x8, [x25]
1006a5b38:     	b.ne	0x1006a5b54 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x100c>
1006a5b3c:     	ldr	x8, [x25, #0x8]
1006a5b40:     	ldr	x8, [x8, #0x30]
1006a5b44:     	mov	x22, x0
1006a5b48:     	mov	x0, x25
1006a5b4c:     	blr	x8
1006a5b50:     	mov	x0, x22
1006a5b54:     	str	x0, [sp, #0x38]
1006a5b58:     	bl	0x1024949bc <_MAKE_UNPACK_ITERATOR>
1006a5b5c:     	cbz	x0, 0x1006a6d24 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x21dc>
1006a5b60:     	mov	x26, x0
1006a5b64:     	ldr	x8, [x0, #0x8]
1006a5b68:     	ldr	x8, [x8, #0xe0]
1006a5b6c:     	blr	x8
1006a5b70:     	mov	x22, x0
1006a5b74:     	cbz	x0, 0x1006a729c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2754>
1006a5b78:     	ldr	x8, [x26, #0x8]
1006a5b7c:     	ldr	x8, [x8, #0xe0]
1006a5b80:     	mov	x0, x26
1006a5b84:     	blr	x8
1006a5b88:     	str	x0, [sp, #0x60]
1006a5b8c:     	cbz	x0, 0x1006a72b4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x276c>
1006a5b90:     	sub	x1, x29, #0xa0
1006a5b94:     	mov	x0, x19
1006a5b98:     	mov	x2, x26
1006a5b9c:     	bl	0x1006a4350 <_UNPACK_ITERATOR_CHECK>
1006a5ba0:     	tbz	w0, #0x0, 0x1006a72d0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2788>
1006a5ba4:     	ldr	x8, [x26]
1006a5ba8:     	subs	x8, x8, #0x1
1006a5bac:     	str	x8, [x26]
1006a5bb0:     	b.ne	0x1006a5bc4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x107c>
1006a5bb4:     	ldr	x8, [x26, #0x8]
1006a5bb8:     	ldr	x8, [x8, #0x30]
1006a5bbc:     	mov	x0, x26
1006a5bc0:     	blr	x8
1006a5bc4:     	ldr	x8, [x22]
1006a5bc8:     	add	x8, x8, #0x1
1006a5bcc:     	str	x8, [x22]
1006a5bd0:     	cbz	x27, 0x1006a5bf4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x10ac>
1006a5bd4:     	ldr	x8, [x27]
1006a5bd8:     	subs	x8, x8, #0x1
1006a5bdc:     	str	x8, [x27]
1006a5be0:     	b.ne	0x1006a5bf4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x10ac>
1006a5be4:     	ldr	x8, [x27, #0x8]
1006a5be8:     	ldr	x8, [x8, #0x30]
1006a5bec:     	mov	x0, x27
1006a5bf0:     	blr	x8
1006a5bf4:     	ldr	x8, [x22]
1006a5bf8:     	subs	x8, x8, #0x1
1006a5bfc:     	str	x8, [x22]
1006a5c00:     	ldr	x25, [sp, #0x60]
1006a5c04:     	b.ne	0x1006a5c18 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x10d0>
1006a5c08:     	ldr	x8, [x22, #0x8]
1006a5c0c:     	ldr	x8, [x8, #0x30]
1006a5c10:     	mov	x0, x22
1006a5c14:     	blr	x8
1006a5c18:     	ldr	x8, [x25]
1006a5c1c:     	add	x8, x8, #0x1
1006a5c20:     	str	x8, [x25]
1006a5c24:     	cbz	x28, 0x1006a5c48 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1100>
1006a5c28:     	ldr	x8, [x28]
1006a5c2c:     	subs	x8, x8, #0x1
1006a5c30:     	str	x8, [x28]
1006a5c34:     	b.ne	0x1006a5c48 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1100>
1006a5c38:     	ldr	x8, [x28, #0x8]
1006a5c3c:     	ldr	x8, [x8, #0x30]
1006a5c40:     	mov	x0, x28
1006a5c44:     	blr	x8
1006a5c48:     	ldr	x8, [x25]
1006a5c4c:     	subs	x8, x8, #0x1
1006a5c50:     	str	x8, [x25]
1006a5c54:     	b.ne	0x1006a5c68 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1120>
1006a5c58:     	ldr	x0, [sp, #0x60]
1006a5c5c:     	ldr	x8, [x0, #0x8]
1006a5c60:     	ldr	x8, [x8, #0x30]
1006a5c64:     	blr	x8
1006a5c68:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a5c6c:     	cbz	x0, 0x1006a7460 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2918>
1006a5c70:     	mov	x26, x0
1006a5c74:     	bl	0x1006a7944 <_module_var_accessor_backend$services$canvas_collaboration$document$valid_id>
1006a5c78:     	cbz	x0, 0x1006a746c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2924>
1006a5c7c:     	mov	x1, x0
1006a5c80:     	mov	w8, #0x35               ; =53
1006a5c84:     	str	w8, [x21, #0x28]
1006a5c88:     	mov	x0, x19
1006a5c8c:     	mov	x2, x22
1006a5c90:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006a5c94:     	cbz	x0, 0x1006a6d4c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2204>
1006a5c98:     	mov	x27, x0
1006a5c9c:     	bl	0x1006a1b3c <_CHECK_IF_TRUE>
1006a5ca0:     	cmp	w0, #0x1
1006a5ca4:     	str	x22, [sp, #0x40]
1006a5ca8:     	b.eq	0x1006a5cb8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1170>
1006a5cac:     	cmn	w0, #0x1
1006a5cb0:     	b.ne	0x1006a5dc8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1280>
1006a5cb4:     	b	0x1006a6ecc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2384>
1006a5cb8:     	ldr	x8, [x27]
1006a5cbc:     	subs	x8, x8, #0x1
1006a5cc0:     	str	x8, [x27]
1006a5cc4:     	b.ne	0x1006a5cd8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1190>
1006a5cc8:     	ldr	x8, [x27, #0x8]
1006a5ccc:     	ldr	x8, [x8, #0x30]
1006a5cd0:     	mov	x0, x27
1006a5cd4:     	blr	x8
1006a5cd8:     	ldr	x0, [sp, #0x60]
1006a5cdc:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a5ce0:     	ldr	x1, [x1, #0x98]
1006a5ce4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006a5ce8:     	cmn	w0, #0x1
1006a5cec:     	b.eq	0x1006a6c34 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x20ec>
1006a5cf0:     	cmp	w0, #0x0
1006a5cf4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a5cf8:     	ldr	x8, [x8, #0x380]
1006a5cfc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a5d00:     	ldr	x9, [x9, #0x3a0]
1006a5d04:     	csel	x27, x8, x9, eq
1006a5d08:     	mov	x0, x27
1006a5d0c:     	bl	0x1006a1b3c <_CHECK_IF_TRUE>
1006a5d10:     	cmp	w0, #0x1
1006a5d14:     	b.eq	0x1006a5d30 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x11e8>
1006a5d18:     	cmn	w0, #0x1
1006a5d1c:     	b.eq	0x1006a6c34 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x20ec>
1006a5d20:     	ldr	x8, [x27]
1006a5d24:     	add	x8, x8, #0x1
1006a5d28:     	str	x8, [x27]
1006a5d2c:     	b	0x1006a5dc8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1280>
1006a5d30:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006a5d34:     	add	x8, x8, #0xf78
1006a5d38:     	ldr	x2, [x8, #0x160]
1006a5d3c:     	mov	x0, x19
1006a5d40:     	ldr	x1, [sp, #0x60]
1006a5d44:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a5d48:     	cbz	x0, 0x1006a6c34 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x20ec>
1006a5d4c:     	mov	x27, x0
1006a5d50:     	mov	w8, #0x35               ; =53
1006a5d54:     	str	w8, [x21, #0x28]
1006a5d58:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a5d5c:     	ldr	x2, [x8, #0xc78]
1006a5d60:     	mov	x0, x19
1006a5d64:     	mov	x1, x27
1006a5d68:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006a5d6c:     	mov	x25, x0
1006a5d70:     	ldr	x8, [x27]
1006a5d74:     	subs	x8, x8, #0x1
1006a5d78:     	str	x8, [x27]
1006a5d7c:     	b.ne	0x1006a5d90 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1248>
1006a5d80:     	ldr	x8, [x27, #0x8]
1006a5d84:     	ldr	x8, [x8, #0x30]
1006a5d88:     	mov	x0, x27
1006a5d8c:     	blr	x8
1006a5d90:     	cbz	x25, 0x1006a6c34 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x20ec>
1006a5d94:     	mov	x0, x25
1006a5d98:     	ldr	x1, [sp, #0x40]
1006a5d9c:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
1006a5da0:     	mov	x27, x0
1006a5da4:     	ldr	x8, [x25]
1006a5da8:     	subs	x8, x8, #0x1
1006a5dac:     	str	x8, [x25]
1006a5db0:     	b.ne	0x1006a5dc4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x127c>
1006a5db4:     	ldr	x8, [x25, #0x8]
1006a5db8:     	ldr	x8, [x8, #0x30]
1006a5dbc:     	mov	x0, x25
1006a5dc0:     	blr	x8
1006a5dc4:     	cbz	x27, 0x1006a6c34 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x20ec>
1006a5dc8:     	adrp	x9, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a5dcc:     	add	x9, x9, #0xb18
1006a5dd0:     	ldr	x8, [x9]
1006a5dd4:     	ldr	x9, [x9, #0x168]
1006a5dd8:     	mov	w10, #0x35              ; =53
1006a5ddc:     	str	w10, [x21, #0x28]
1006a5de0:     	stp	x27, x8, [x29, #-0x80]
1006a5de4:     	stur	x9, [x29, #-0x70]
1006a5de8:     	sub	x2, x29, #0x80
1006a5dec:     	mov	x0, x19
1006a5df0:     	mov	x1, x26
1006a5df4:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a5df8:     	ldr	x8, [x27]
1006a5dfc:     	subs	x8, x8, #0x1
1006a5e00:     	str	x8, [x27]
1006a5e04:     	b.ne	0x1006a5e20 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x12d8>
1006a5e08:     	ldr	x8, [x27, #0x8]
1006a5e0c:     	ldr	x8, [x8, #0x30]
1006a5e10:     	mov	x22, x0
1006a5e14:     	mov	x0, x27
1006a5e18:     	blr	x8
1006a5e1c:     	mov	x0, x22
1006a5e20:     	ldr	x9, [sp, #0x58]
1006a5e24:     	cbz	x0, 0x1006a6c34 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x20ec>
1006a5e28:     	ldr	x8, [x0]
1006a5e2c:     	subs	x8, x8, #0x1
1006a5e30:     	str	x8, [x0]
1006a5e34:     	adrp	x22, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a5e38:     	b.ne	0x1006a5e4c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1304>
1006a5e3c:     	ldr	x8, [x0, #0x8]
1006a5e40:     	ldr	x8, [x8, #0x30]
1006a5e44:     	blr	x8
1006a5e48:     	ldr	x9, [sp, #0x58]
1006a5e4c:     	ldr	x1, [x22, #0xc00]
1006a5e50:     	mov	x0, x9
1006a5e54:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
1006a5e58:     	cmp	w0, #0x1
1006a5e5c:     	b.eq	0x1006a5f30 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x13e8>
1006a5e60:     	cmn	w0, #0x1
1006a5e64:     	b.eq	0x1006a6f08 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x23c0>
1006a5e68:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a5e6c:     	cbz	x0, 0x1006a7484 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x293c>
1006a5e70:     	mov	x26, x0
1006a5e74:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006a5e78:     	add	x8, x8, #0xf78
1006a5e7c:     	ldr	x2, [x8, #0x160]
1006a5e80:     	mov	x0, x19
1006a5e84:     	ldr	x1, [sp, #0x60]
1006a5e88:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a5e8c:     	cbz	x0, 0x1006a6ca8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2160>
1006a5e90:     	mov	x27, x0
1006a5e94:     	mov	w8, #0x42               ; =66
1006a5e98:     	str	w8, [x21, #0x28]
1006a5e9c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a5ea0:     	ldr	x2, [x8, #0xcd8]
1006a5ea4:     	mov	x0, x19
1006a5ea8:     	mov	x1, x27
1006a5eac:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006a5eb0:     	mov	x25, x0
1006a5eb4:     	ldr	x8, [x27]
1006a5eb8:     	subs	x8, x8, #0x1
1006a5ebc:     	str	x8, [x27]
1006a5ec0:     	b.ne	0x1006a5ed4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x138c>
1006a5ec4:     	ldr	x8, [x27, #0x8]
1006a5ec8:     	ldr	x8, [x8, #0x30]
1006a5ecc:     	mov	x0, x27
1006a5ed0:     	blr	x8
1006a5ed4:     	cbz	x25, 0x1006a6ca8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2160>
1006a5ed8:     	ldr	x1, [x20, #0x10]
1006a5edc:     	cbz	x1, 0x1006a6dc4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x227c>
1006a5ee0:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a5ee4:     	ldr	x2, [x8, #0xc00]
1006a5ee8:     	mov	x0, x19
1006a5eec:     	bl	0x1006a74d4 <_LOOKUP_SUBSCRIPT>
1006a5ef0:     	cbz	x0, 0x1006a6e38 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x22f0>
1006a5ef4:     	mov	x27, x0
1006a5ef8:     	mov	x1, x25
1006a5efc:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1006a5f00:     	mov	x28, x0
1006a5f04:     	ldr	x8, [x25]
1006a5f08:     	subs	x8, x8, #0x1
1006a5f0c:     	str	x8, [x25]
1006a5f10:     	b.eq	0x1006a636c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1824>
1006a5f14:     	ldr	x8, [x27]
1006a5f18:     	subs	x8, x8, #0x1
1006a5f1c:     	str	x8, [x27]
1006a5f20:     	b.eq	0x1006a638c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1844>
1006a5f24:     	cmn	w28, #0x1
1006a5f28:     	b.ne	0x1006a63a4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x185c>
1006a5f2c:     	b	0x1006a6ca8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2160>
1006a5f30:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a5f34:     	cbz	x0, 0x1006a749c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2954>
1006a5f38:     	mov	x25, x0
1006a5f3c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006a5f40:     	add	x8, x8, #0xf78
1006a5f44:     	ldr	x2, [x8, #0x160]
1006a5f48:     	mov	x0, x19
1006a5f4c:     	ldr	x1, [sp, #0x60]
1006a5f50:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a5f54:     	cbz	x0, 0x1006a6cc4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x217c>
1006a5f58:     	mov	x27, x0
1006a5f5c:     	mov	w8, #0x37               ; =55
1006a5f60:     	str	w8, [x21, #0x28]
1006a5f64:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a5f68:     	ldr	x2, [x8, #0xc88]
1006a5f6c:     	mov	x0, x19
1006a5f70:     	mov	x1, x27
1006a5f74:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006a5f78:     	mov	x26, x0
1006a5f7c:     	ldr	x8, [x27]
1006a5f80:     	subs	x8, x8, #0x1
1006a5f84:     	str	x8, [x27]
1006a5f88:     	b.ne	0x1006a5f9c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1454>
1006a5f8c:     	ldr	x8, [x27, #0x8]
1006a5f90:     	ldr	x8, [x8, #0x30]
1006a5f94:     	mov	x0, x27
1006a5f98:     	blr	x8
1006a5f9c:     	cbz	x26, 0x1006a6cc4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x217c>
1006a5fa0:     	mov	x0, x26
1006a5fa4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a5fa8:     	ldr	x1, [x1, #0x2c0]
1006a5fac:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006a5fb0:     	mov	x27, x0
1006a5fb4:     	ldr	x8, [x26]
1006a5fb8:     	subs	x8, x8, #0x1
1006a5fbc:     	str	x8, [x26]
1006a5fc0:     	b.ne	0x1006a5fd4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x148c>
1006a5fc4:     	ldr	x8, [x26, #0x8]
1006a5fc8:     	ldr	x8, [x8, #0x30]
1006a5fcc:     	mov	x0, x26
1006a5fd0:     	blr	x8
1006a5fd4:     	cmn	w27, #0x1
1006a5fd8:     	b.eq	0x1006a6cc4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x217c>
1006a5fdc:     	cmp	w27, #0x0
1006a5fe0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a5fe4:     	ldr	x8, [x8, #0x380]
1006a5fe8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a5fec:     	ldr	x9, [x9, #0x3a0]
1006a5ff0:     	csel	x8, x8, x9, eq
1006a5ff4:     	adrp	x10, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a5ff8:     	add	x10, x10, #0xb18
1006a5ffc:     	ldr	x9, [x10]
1006a6000:     	ldr	x10, [x10, #0x178]
1006a6004:     	mov	w11, #0x37              ; =55
1006a6008:     	str	w11, [x21, #0x28]
1006a600c:     	stp	x8, x9, [x29, #-0x80]
1006a6010:     	stur	x10, [x29, #-0x70]
1006a6014:     	sub	x2, x29, #0x80
1006a6018:     	mov	x0, x19
1006a601c:     	mov	x1, x25
1006a6020:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a6024:     	cbz	x0, 0x1006a6cc4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x217c>
1006a6028:     	ldr	x8, [x0]
1006a602c:     	subs	x8, x8, #0x1
1006a6030:     	str	x8, [x0]
1006a6034:     	b.ne	0x1006a6044 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x14fc>
1006a6038:     	ldr	x8, [x0, #0x8]
1006a603c:     	ldr	x8, [x8, #0x30]
1006a6040:     	blr	x8
1006a6044:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a6048:     	ldr	x0, [x8, #0xc98]
1006a604c:     	bl	0x1006a7860 <_MAKE_ITERATOR_INFALLIBLE>
1006a6050:     	mov	x27, x0
1006a6054:     	mov	x28, #0x0               ; =0
1006a6058:     	ldr	x22, [sp, #0x60]
1006a605c:     	b	0x1006a6070 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1528>
1006a6060:     	ldr	x1, [x19, #0x90]
1006a6064:     	mov	x28, x25
1006a6068:     	mov	x23, x25
1006a606c:     	cbnz	x1, 0x1006a7254 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x270c>
1006a6070:     	ldr	x8, [x27, #0x8]
1006a6074:     	ldr	x8, [x8, #0xe0]
1006a6078:     	mov	x0, x27
1006a607c:     	blr	x8
1006a6080:     	cbz	x0, 0x1006a6488 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1940>
1006a6084:     	mov	x25, x0
1006a6088:     	cbz	x28, 0x1006a60ac <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1564>
1006a608c:     	ldr	x8, [x28]
1006a6090:     	subs	x8, x8, #0x1
1006a6094:     	str	x8, [x28]
1006a6098:     	b.ne	0x1006a60ac <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1564>
1006a609c:     	ldr	x8, [x28, #0x8]
1006a60a0:     	ldr	x8, [x8, #0x30]
1006a60a4:     	mov	x0, x28
1006a60a8:     	blr	x8
1006a60ac:     	ldr	x8, [x25]
1006a60b0:     	add	x8, x8, #0x1
1006a60b4:     	str	x8, [x25]
1006a60b8:     	cbz	x23, 0x1006a60dc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1594>
1006a60bc:     	ldr	x8, [x23]
1006a60c0:     	subs	x8, x8, #0x1
1006a60c4:     	str	x8, [x23]
1006a60c8:     	b.ne	0x1006a60dc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1594>
1006a60cc:     	ldr	x8, [x23, #0x8]
1006a60d0:     	ldr	x8, [x8, #0x30]
1006a60d4:     	mov	x0, x23
1006a60d8:     	blr	x8
1006a60dc:     	mov	x0, x22
1006a60e0:     	mov	x1, x25
1006a60e4:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1006a60e8:     	cmp	w0, #0x1
1006a60ec:     	b.eq	0x1006a60fc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x15b4>
1006a60f0:     	cmn	w0, #0x1
1006a60f4:     	b.ne	0x1006a6320 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x17d8>
1006a60f8:     	b	0x1006a6ce4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x219c>
1006a60fc:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a6100:     	cbz	x0, 0x1006a7284 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x273c>
1006a6104:     	mov	x23, x0
1006a6108:     	mov	x0, x19
1006a610c:     	mov	x1, x22
1006a6110:     	mov	x2, x25
1006a6114:     	bl	0x1006a74d4 <_LOOKUP_SUBSCRIPT>
1006a6118:     	cbz	x0, 0x1006a6a0c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1ec4>
1006a611c:     	mov	x26, x0
1006a6120:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a6124:     	ldr	x1, [x8, #0xca0]
1006a6128:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006a612c:     	mov	x28, x0
1006a6130:     	ldr	x8, [x26]
1006a6134:     	subs	x8, x8, #0x1
1006a6138:     	str	x8, [x26]
1006a613c:     	b.ne	0x1006a6150 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1608>
1006a6140:     	ldr	x8, [x26, #0x8]
1006a6144:     	ldr	x8, [x8, #0x30]
1006a6148:     	mov	x0, x26
1006a614c:     	blr	x8
1006a6150:     	cmn	w28, #0x1
1006a6154:     	b.eq	0x1006a6a0c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1ec4>
1006a6158:     	cmp	w28, #0x0
1006a615c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a6160:     	ldr	x8, [x8, #0x380]
1006a6164:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a6168:     	ldr	x9, [x9, #0x3a0]
1006a616c:     	csel	x26, x8, x9, eq
1006a6170:     	mov	x0, x26
1006a6174:     	bl	0x1006a1b3c <_CHECK_IF_TRUE>
1006a6178:     	cmp	w0, #0x1
1006a617c:     	b.eq	0x1006a618c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1644>
1006a6180:     	cmn	w0, #0x1
1006a6184:     	b.ne	0x1006a6298 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1750>
1006a6188:     	b	0x1006a6a0c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1ec4>
1006a618c:     	mov	x0, x19
1006a6190:     	ldr	x1, [sp, #0x60]
1006a6194:     	mov	x2, x25
1006a6198:     	bl	0x1006a74d4 <_LOOKUP_SUBSCRIPT>
1006a619c:     	cbz	x0, 0x1006a6a0c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1ec4>
1006a61a0:     	mov	x26, x0
1006a61a4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a61a8:     	ldr	x1, [x1, #0x38]
1006a61ac:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006a61b0:     	mov	x28, x0
1006a61b4:     	ldr	x8, [x26]
1006a61b8:     	subs	x8, x8, #0x1
1006a61bc:     	str	x8, [x26]
1006a61c0:     	b.ne	0x1006a61d4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x168c>
1006a61c4:     	ldr	x8, [x26, #0x8]
1006a61c8:     	ldr	x8, [x8, #0x30]
1006a61cc:     	mov	x0, x26
1006a61d0:     	blr	x8
1006a61d4:     	cmn	w28, #0x1
1006a61d8:     	b.eq	0x1006a6a0c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1ec4>
1006a61dc:     	cmp	w28, #0x0
1006a61e0:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a61e4:     	ldr	x22, [x22, #0x380]
1006a61e8:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a61ec:     	ldr	x26, [x26, #0x3a0]
1006a61f0:     	csel	x0, x22, x26, eq
1006a61f4:     	bl	0x1006a1b3c <_CHECK_IF_TRUE>
1006a61f8:     	cmn	w0, #0x1
1006a61fc:     	b.eq	0x1006a6a0c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1ec4>
1006a6200:     	cmp	w0, #0x0
1006a6204:     	csel	x26, x26, x22, eq
1006a6208:     	mov	x0, x26
1006a620c:     	bl	0x1006a1b3c <_CHECK_IF_TRUE>
1006a6210:     	cmp	w0, #0x1
1006a6214:     	b.ne	0x1006a6298 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1750>
1006a6218:     	mov	x0, x19
1006a621c:     	ldr	x1, [sp, #0x60]
1006a6220:     	mov	x2, x25
1006a6224:     	bl	0x1006a74d4 <_LOOKUP_SUBSCRIPT>
1006a6228:     	cbz	x0, 0x1006a6a0c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1ec4>
1006a622c:     	mov	x26, x0
1006a6230:     	bl	0x1024187dc <_BUILTIN_ABS>
1006a6234:     	mov	x28, x0
1006a6238:     	ldr	x8, [x26]
1006a623c:     	subs	x8, x8, #0x1
1006a6240:     	str	x8, [x26]
1006a6244:     	b.ne	0x1006a6258 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1710>
1006a6248:     	ldr	x8, [x26, #0x8]
1006a624c:     	ldr	x8, [x8, #0x30]
1006a6250:     	mov	x0, x26
1006a6254:     	blr	x8
1006a6258:     	cbz	x28, 0x1006a6a0c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1ec4>
1006a625c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a6260:     	ldr	x1, [x8, #0xca8]
1006a6264:     	mov	x0, x28
1006a6268:     	bl	0x1024344a8 <_RICH_COMPARE_LE_OBJECT_OBJECT_FLOAT>
1006a626c:     	mov	x26, x0
1006a6270:     	ldr	x8, [x28]
1006a6274:     	subs	x8, x8, #0x1
1006a6278:     	str	x8, [x28]
1006a627c:     	b.ne	0x1006a6290 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1748>
1006a6280:     	ldr	x8, [x28, #0x8]
1006a6284:     	ldr	x8, [x8, #0x30]
1006a6288:     	mov	x0, x28
1006a628c:     	blr	x8
1006a6290:     	cbnz	x26, 0x1006a62a4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x175c>
1006a6294:     	b	0x1006a6a0c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1ec4>
1006a6298:     	ldr	x8, [x26]
1006a629c:     	add	x8, x8, #0x1
1006a62a0:     	str	x8, [x26]
1006a62a4:     	adrp	x9, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a62a8:     	add	x9, x9, #0xb18
1006a62ac:     	ldr	x8, [x9]
1006a62b0:     	ldr	x9, [x9, #0x198]
1006a62b4:     	mov	w10, #0x3a              ; =58
1006a62b8:     	str	w10, [x21, #0x28]
1006a62bc:     	stp	x26, x8, [x29, #-0x80]
1006a62c0:     	stur	x9, [x29, #-0x70]
1006a62c4:     	sub	x2, x29, #0x80
1006a62c8:     	mov	x0, x19
1006a62cc:     	mov	x1, x23
1006a62d0:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a62d4:     	ldr	x8, [x26]
1006a62d8:     	subs	x8, x8, #0x1
1006a62dc:     	str	x8, [x26]
1006a62e0:     	b.ne	0x1006a62fc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x17b4>
1006a62e4:     	ldr	x8, [x26, #0x8]
1006a62e8:     	ldr	x8, [x8, #0x30]
1006a62ec:     	mov	x22, x0
1006a62f0:     	mov	x0, x26
1006a62f4:     	blr	x8
1006a62f8:     	mov	x0, x22
1006a62fc:     	cbz	x0, 0x1006a6a0c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1ec4>
1006a6300:     	ldr	x8, [x0]
1006a6304:     	subs	x8, x8, #0x1
1006a6308:     	str	x8, [x0]
1006a630c:     	ldr	x22, [sp, #0x60]
1006a6310:     	b.ne	0x1006a6320 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x17d8>
1006a6314:     	ldr	x8, [x0, #0x8]
1006a6318:     	ldr	x8, [x8, #0x30]
1006a631c:     	blr	x8
1006a6320:     	ldr	x23, [x19, #0x10]
1006a6324:     	ldr	x8, [x23, #0x28]
1006a6328:     	add	x8, x8, #0x160
1006a632c:     	ldar	w8, [x8]
1006a6330:     	cbnz	w8, 0x1006a6340 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x17f8>
1006a6334:     	add	x8, x23, #0x78
1006a6338:     	ldar	w8, [x8]
1006a633c:     	cbz	w8, 0x1006a6350 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1808>
1006a6340:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1006a6344:     	tbz	w0, #0x1f, 0x1006a6350 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1808>
1006a6348:     	ldur	x8, [x19, #0x60]
1006a634c:     	cbnz	x8, 0x1006a7264 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x271c>
1006a6350:     	add	x8, x23, #0x68
1006a6354:     	ldar	w8, [x8]
1006a6358:     	cbz	w8, 0x1006a6060 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1518>
1006a635c:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1006a6360:     	mov	x0, x19
1006a6364:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1006a6368:     	b	0x1006a6060 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1518>
1006a636c:     	ldr	x8, [x25, #0x8]
1006a6370:     	ldr	x8, [x8, #0x30]
1006a6374:     	mov	x0, x25
1006a6378:     	blr	x8
1006a637c:     	ldr	x8, [x27]
1006a6380:     	subs	x8, x8, #0x1
1006a6384:     	str	x8, [x27]
1006a6388:     	b.ne	0x1006a5f24 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x13dc>
1006a638c:     	ldr	x8, [x27, #0x8]
1006a6390:     	ldr	x8, [x8, #0x30]
1006a6394:     	mov	x0, x27
1006a6398:     	blr	x8
1006a639c:     	cmn	w28, #0x1
1006a63a0:     	b.eq	0x1006a6ca8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2160>
1006a63a4:     	cmp	w28, #0x1
1006a63a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a63ac:     	ldr	x8, [x8, #0x380]
1006a63b0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a63b4:     	ldr	x9, [x9, #0x3a0]
1006a63b8:     	csel	x25, x9, x8, eq
1006a63bc:     	mov	x0, x25
1006a63c0:     	bl	0x1006a1b3c <_CHECK_IF_TRUE>
1006a63c4:     	cmp	w0, #0x1
1006a63c8:     	b.ne	0x1006a68ac <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1d64>
1006a63cc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006a63d0:     	add	x8, x8, #0xf78
1006a63d4:     	ldr	x2, [x8, #0x160]
1006a63d8:     	mov	x0, x19
1006a63dc:     	ldr	x1, [sp, #0x60]
1006a63e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a63e4:     	cbz	x0, 0x1006a6ca8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2160>
1006a63e8:     	mov	x27, x0
1006a63ec:     	mov	w8, #0x42               ; =66
1006a63f0:     	str	w8, [x21, #0x28]
1006a63f4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a63f8:     	ldr	x2, [x8, #0xce0]
1006a63fc:     	mov	x0, x19
1006a6400:     	mov	x1, x27
1006a6404:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006a6408:     	mov	x25, x0
1006a640c:     	ldr	x8, [x27]
1006a6410:     	subs	x8, x8, #0x1
1006a6414:     	str	x8, [x27]
1006a6418:     	b.ne	0x1006a642c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x18e4>
1006a641c:     	ldr	x8, [x27, #0x8]
1006a6420:     	ldr	x8, [x8, #0x30]
1006a6424:     	mov	x0, x27
1006a6428:     	blr	x8
1006a642c:     	cbz	x25, 0x1006a6ca8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2160>
1006a6430:     	ldr	x1, [x20, #0x10]
1006a6434:     	cbz	x1, 0x1006a6dc4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x227c>
1006a6438:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a643c:     	ldr	x2, [x8, #0xc00]
1006a6440:     	mov	x0, x19
1006a6444:     	bl	0x1006a74d4 <_LOOKUP_SUBSCRIPT>
1006a6448:     	cbz	x0, 0x1006a6e38 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x22f0>
1006a644c:     	mov	x27, x0
1006a6450:     	mov	x1, x25
1006a6454:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1006a6458:     	mov	x28, x0
1006a645c:     	ldr	x8, [x25]
1006a6460:     	subs	x8, x8, #0x1
1006a6464:     	str	x8, [x25]
1006a6468:     	b.eq	0x1006a685c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1d14>
1006a646c:     	ldr	x8, [x27]
1006a6470:     	subs	x8, x8, #0x1
1006a6474:     	str	x8, [x27]
1006a6478:     	b.eq	0x1006a687c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1d34>
1006a647c:     	cmn	w28, #0x1
1006a6480:     	b.ne	0x1006a6894 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1d4c>
1006a6484:     	b	0x1006a6ca8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2160>
1006a6488:     	mov	x0, x19
1006a648c:     	bl	0x1006a4238 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006a6490:     	tbz	w0, #0x0, 0x1006a7140 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x25f8>
1006a6494:     	cbz	x28, 0x1006a64b8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1970>
1006a6498:     	ldr	x8, [x28]
1006a649c:     	subs	x8, x8, #0x1
1006a64a0:     	str	x8, [x28]
1006a64a4:     	b.ne	0x1006a64b8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1970>
1006a64a8:     	ldr	x8, [x28, #0x8]
1006a64ac:     	ldr	x8, [x8, #0x30]
1006a64b0:     	mov	x0, x28
1006a64b4:     	blr	x8
1006a64b8:     	ldr	x8, [x27]
1006a64bc:     	subs	x8, x8, #0x1
1006a64c0:     	str	x8, [x27]
1006a64c4:     	b.ne	0x1006a64d8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1990>
1006a64c8:     	ldr	x8, [x27, #0x8]
1006a64cc:     	ldr	x8, [x8, #0x30]
1006a64d0:     	mov	x0, x27
1006a64d4:     	blr	x8
1006a64d8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006a64dc:     	add	x8, x8, #0xf78
1006a64e0:     	ldr	x2, [x8, #0x160]
1006a64e4:     	mov	x0, x19
1006a64e8:     	ldr	x1, [sp, #0x60]
1006a64ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a64f0:     	cbz	x0, 0x1006a7044 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x24fc>
1006a64f4:     	mov	x25, x0
1006a64f8:     	mov	w8, #0x3b               ; =59
1006a64fc:     	str	w8, [x21, #0x28]
1006a6500:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a6504:     	ldr	x2, [x8, #0xcb8]
1006a6508:     	mov	x0, x19
1006a650c:     	mov	x1, x25
1006a6510:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006a6514:     	mov	x27, x0
1006a6518:     	ldr	x8, [x25]
1006a651c:     	subs	x8, x8, #0x1
1006a6520:     	str	x8, [x25]
1006a6524:     	b.ne	0x1006a6538 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x19f0>
1006a6528:     	ldr	x8, [x25, #0x8]
1006a652c:     	ldr	x8, [x8, #0x30]
1006a6530:     	mov	x0, x25
1006a6534:     	blr	x8
1006a6538:     	cbz	x27, 0x1006a7044 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x24fc>
1006a653c:     	ldr	x8, [sp, #0x68]
1006a6540:     	cbz	x8, 0x1006a6568 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1a20>
1006a6544:     	ldr	x9, [sp, #0x68]
1006a6548:     	ldr	x8, [x9]
1006a654c:     	subs	x8, x8, #0x1
1006a6550:     	str	x8, [x9]
1006a6554:     	b.ne	0x1006a6568 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1a20>
1006a6558:     	ldr	x0, [sp, #0x68]
1006a655c:     	ldr	x8, [x0, #0x8]
1006a6560:     	ldr	x8, [x8, #0x30]
1006a6564:     	blr	x8
1006a6568:     	mov	x0, #0x0                ; =0
1006a656c:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
1006a6570:     	mov	x22, x0
1006a6574:     	ldr	x1, [sp, #0x40]
1006a6578:     	bl	0x102592d90 <dyld_stub_binder+0x102592d90>
1006a657c:     	cbnz	w0, 0x1006a71d4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x268c>
1006a6580:     	cbz	x24, 0x1006a65a4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1a5c>
1006a6584:     	ldr	x8, [x24]
1006a6588:     	subs	x8, x8, #0x1
1006a658c:     	str	x8, [x24]
1006a6590:     	b.ne	0x1006a65a4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1a5c>
1006a6594:     	ldr	x8, [x24, #0x8]
1006a6598:     	ldr	x8, [x8, #0x30]
1006a659c:     	mov	x0, x24
1006a65a0:     	blr	x8
1006a65a4:     	str	x27, [sp, #0x68]
1006a65a8:     	b	0x1006a65bc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1a74>
1006a65ac:     	mov	x0, x19
1006a65b0:     	bl	0x1006a47f4 <_CONSIDER_THREADING>
1006a65b4:     	str	x24, [sp, #0x68]
1006a65b8:     	tbz	w0, #0x0, 0x1006a711c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x25d4>
1006a65bc:     	ldr	x0, [sp, #0x68]
1006a65c0:     	bl	0x1006a1b3c <_CHECK_IF_TRUE>
1006a65c4:     	cbz	w0, 0x1006a6918 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1dd0>
1006a65c8:     	cmn	w0, #0x1
1006a65cc:     	b.eq	0x1006a6fcc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2484>
1006a65d0:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a65d4:     	cbz	x0, 0x1006a74b8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2970>
1006a65d8:     	ldr	x1, [x20, #0x10]
1006a65dc:     	cbz	x1, 0x1006a6fec <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x24a4>
1006a65e0:     	mov	x24, x0
1006a65e4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a65e8:     	ldr	x2, [x8, #0xc00]
1006a65ec:     	mov	x0, x19
1006a65f0:     	bl	0x1006a74d4 <_LOOKUP_SUBSCRIPT>
1006a65f4:     	cbz	x0, 0x1006a6da4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x225c>
1006a65f8:     	mov	x25, x0
1006a65fc:     	ldr	x1, [sp, #0x68]
1006a6600:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1006a6604:     	mov	x26, x0
1006a6608:     	ldr	x8, [x25]
1006a660c:     	subs	x8, x8, #0x1
1006a6610:     	str	x8, [x25]
1006a6614:     	b.ne	0x1006a6628 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1ae0>
1006a6618:     	ldr	x8, [x25, #0x8]
1006a661c:     	ldr	x8, [x8, #0x30]
1006a6620:     	mov	x0, x25
1006a6624:     	blr	x8
1006a6628:     	cmn	w26, #0x1
1006a662c:     	b.eq	0x1006a6da4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x225c>
1006a6630:     	cmp	w26, #0x1
1006a6634:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a6638:     	ldr	x8, [x8, #0x380]
1006a663c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a6640:     	ldr	x9, [x9, #0x3a0]
1006a6644:     	csel	x25, x9, x8, eq
1006a6648:     	mov	x0, x25
1006a664c:     	bl	0x1006a1b3c <_CHECK_IF_TRUE>
1006a6650:     	cmp	w0, #0x1
1006a6654:     	b.ne	0x1006a6688 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1b40>
1006a6658:     	cbz	x22, 0x1006a7178 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2630>
1006a665c:     	mov	x0, x22
1006a6660:     	ldr	x1, [sp, #0x68]
1006a6664:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
1006a6668:     	cmn	w0, #0x1
1006a666c:     	b.eq	0x1006a6da4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x225c>
1006a6670:     	cmp	w0, #0x0
1006a6674:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a6678:     	ldr	x8, [x8, #0x380]
1006a667c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a6680:     	ldr	x9, [x9, #0x3a0]
1006a6684:     	csel	x25, x9, x8, eq
1006a6688:     	adrp	x9, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a668c:     	add	x9, x9, #0xb18
1006a6690:     	ldr	x8, [x9]
1006a6694:     	ldr	x9, [x9, #0x1b0]
1006a6698:     	mov	w10, #0x3e              ; =62
1006a669c:     	str	w10, [x21, #0x28]
1006a66a0:     	stp	x25, x8, [x29, #-0x80]
1006a66a4:     	stur	x9, [x29, #-0x70]
1006a66a8:     	sub	x2, x29, #0x80
1006a66ac:     	mov	x0, x19
1006a66b0:     	mov	x1, x24
1006a66b4:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a66b8:     	cbz	x0, 0x1006a6da4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x225c>
1006a66bc:     	ldr	x8, [x0]
1006a66c0:     	subs	x8, x8, #0x1
1006a66c4:     	str	x8, [x0]
1006a66c8:     	b.ne	0x1006a66d8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1b90>
1006a66cc:     	ldr	x8, [x0, #0x8]
1006a66d0:     	ldr	x8, [x8, #0x30]
1006a66d4:     	blr	x8
1006a66d8:     	cbz	x22, 0x1006a7064 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x251c>
1006a66dc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a66e0:     	ldr	x2, [x8, #0xcd0]
1006a66e4:     	mov	x0, x19
1006a66e8:     	mov	x1, x22
1006a66ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a66f0:     	cbz	x0, 0x1006a6fa0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2458>
1006a66f4:     	mov	x25, x0
1006a66f8:     	mov	w8, #0x3f               ; =63
1006a66fc:     	str	w8, [x21, #0x28]
1006a6700:     	mov	x0, x19
1006a6704:     	mov	x1, x25
1006a6708:     	ldr	x2, [sp, #0x68]
1006a670c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006a6710:     	mov	x24, x0
1006a6714:     	ldr	x8, [x25]
1006a6718:     	subs	x8, x8, #0x1
1006a671c:     	str	x8, [x25]
1006a6720:     	b.ne	0x1006a6734 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1bec>
1006a6724:     	ldr	x8, [x25, #0x8]
1006a6728:     	ldr	x8, [x8, #0x30]
1006a672c:     	mov	x0, x25
1006a6730:     	blr	x8
1006a6734:     	cbz	x24, 0x1006a6fa0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2458>
1006a6738:     	ldr	x8, [x24]
1006a673c:     	subs	x8, x8, #0x1
1006a6740:     	str	x8, [x24]
1006a6744:     	b.ne	0x1006a6758 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1c10>
1006a6748:     	ldr	x8, [x24, #0x8]
1006a674c:     	ldr	x8, [x8, #0x30]
1006a6750:     	mov	x0, x24
1006a6754:     	blr	x8
1006a6758:     	ldr	x1, [x20, #0x10]
1006a675c:     	cbz	x1, 0x1006a70c4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x257c>
1006a6760:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a6764:     	ldr	x2, [x8, #0xc00]
1006a6768:     	mov	x0, x19
1006a676c:     	bl	0x1006a74d4 <_LOOKUP_SUBSCRIPT>
1006a6770:     	cbz	x0, 0x1006a6eac <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2364>
1006a6774:     	mov	x25, x0
1006a6778:     	mov	x0, x19
1006a677c:     	mov	x1, x25
1006a6780:     	ldr	x2, [sp, #0x68]
1006a6784:     	bl	0x1006a74d4 <_LOOKUP_SUBSCRIPT>
1006a6788:     	mov	x24, x0
1006a678c:     	ldr	x8, [x25]
1006a6790:     	subs	x8, x8, #0x1
1006a6794:     	str	x8, [x25]
1006a6798:     	b.ne	0x1006a67ac <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1c64>
1006a679c:     	ldr	x8, [x25, #0x8]
1006a67a0:     	ldr	x8, [x8, #0x30]
1006a67a4:     	mov	x0, x25
1006a67a8:     	blr	x8
1006a67ac:     	cbz	x24, 0x1006a6eac <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2364>
1006a67b0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006a67b4:     	add	x8, x8, #0xf78
1006a67b8:     	ldr	x2, [x8, #0x160]
1006a67bc:     	mov	x0, x19
1006a67c0:     	mov	x1, x24
1006a67c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a67c8:     	mov	x25, x0
1006a67cc:     	ldr	x8, [x24]
1006a67d0:     	subs	x8, x8, #0x1
1006a67d4:     	str	x8, [x24]
1006a67d8:     	b.ne	0x1006a67ec <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1ca4>
1006a67dc:     	ldr	x8, [x24, #0x8]
1006a67e0:     	ldr	x8, [x8, #0x30]
1006a67e4:     	mov	x0, x24
1006a67e8:     	blr	x8
1006a67ec:     	cbz	x25, 0x1006a6eac <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2364>
1006a67f0:     	mov	w8, #0x40               ; =64
1006a67f4:     	str	w8, [x21, #0x28]
1006a67f8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a67fc:     	ldr	x2, [x8, #0xcb8]
1006a6800:     	mov	x0, x19
1006a6804:     	mov	x1, x25
1006a6808:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006a680c:     	mov	x24, x0
1006a6810:     	ldr	x8, [x25]
1006a6814:     	subs	x8, x8, #0x1
1006a6818:     	str	x8, [x25]
1006a681c:     	b.ne	0x1006a6830 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1ce8>
1006a6820:     	ldr	x8, [x25, #0x8]
1006a6824:     	ldr	x8, [x8, #0x30]
1006a6828:     	mov	x0, x25
1006a682c:     	blr	x8
1006a6830:     	cbz	x24, 0x1006a6eac <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2364>
1006a6834:     	ldr	x9, [sp, #0x68]
1006a6838:     	ldr	x8, [x9]
1006a683c:     	subs	x8, x8, #0x1
1006a6840:     	str	x8, [x9]
1006a6844:     	b.ne	0x1006a65ac <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1a64>
1006a6848:     	ldr	x0, [sp, #0x68]
1006a684c:     	ldr	x8, [x0, #0x8]
1006a6850:     	ldr	x8, [x8, #0x30]
1006a6854:     	blr	x8
1006a6858:     	b	0x1006a65ac <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1a64>
1006a685c:     	ldr	x8, [x25, #0x8]
1006a6860:     	ldr	x8, [x8, #0x30]
1006a6864:     	mov	x0, x25
1006a6868:     	blr	x8
1006a686c:     	ldr	x8, [x27]
1006a6870:     	subs	x8, x8, #0x1
1006a6874:     	str	x8, [x27]
1006a6878:     	b.ne	0x1006a647c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1934>
1006a687c:     	ldr	x8, [x27, #0x8]
1006a6880:     	ldr	x8, [x8, #0x30]
1006a6884:     	mov	x0, x27
1006a6888:     	blr	x8
1006a688c:     	cmn	w28, #0x1
1006a6890:     	b.eq	0x1006a6ca8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2160>
1006a6894:     	cmp	w28, #0x1
1006a6898:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a689c:     	ldr	x8, [x8, #0x380]
1006a68a0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a68a4:     	ldr	x9, [x9, #0x3a0]
1006a68a8:     	csel	x25, x9, x8, eq
1006a68ac:     	adrp	x9, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a68b0:     	add	x9, x9, #0xb18
1006a68b4:     	ldr	x8, [x9]
1006a68b8:     	ldr	x9, [x9, #0x1d0]
1006a68bc:     	mov	w10, #0x42              ; =66
1006a68c0:     	str	w10, [x21, #0x28]
1006a68c4:     	stp	x25, x8, [x29, #-0x80]
1006a68c8:     	stur	x9, [x29, #-0x70]
1006a68cc:     	sub	x2, x29, #0x80
1006a68d0:     	mov	x0, x19
1006a68d4:     	mov	x1, x26
1006a68d8:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a68dc:     	cbz	x0, 0x1006a6ca8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2160>
1006a68e0:     	ldr	x8, [x0]
1006a68e4:     	subs	x8, x8, #0x1
1006a68e8:     	str	x8, [x0]
1006a68ec:     	b.ne	0x1006a68fc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1db4>
1006a68f0:     	ldr	x8, [x0, #0x8]
1006a68f4:     	ldr	x8, [x8, #0x30]
1006a68f8:     	blr	x8
1006a68fc:     	mov	x0, x19
1006a6900:     	bl	0x1006a47f4 <_CONSIDER_THREADING>
1006a6904:     	ldp	x27, x22, [sp, #0x40]
1006a6908:     	ldr	x25, [sp, #0x38]
1006a690c:     	ldr	x28, [sp, #0x60]
1006a6910:     	tbnz	w0, #0x0, 0x1006a5b10 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xfc8>
1006a6914:     	b	0x1006a6f80 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2438>
1006a6918:     	mov	x24, x22
1006a691c:     	mov	x0, x19
1006a6920:     	bl	0x1006a47f4 <_CONSIDER_THREADING>
1006a6924:     	ldp	x27, x22, [sp, #0x40]
1006a6928:     	ldr	x25, [sp, #0x38]
1006a692c:     	ldr	x28, [sp, #0x60]
1006a6930:     	tbnz	w0, #0x0, 0x1006a5b10 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xfc8>
1006a6934:     	b	0x1006a6f80 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2438>
1006a6938:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1006a693c:     	add	x0, x0, #0x9c7
1006a6940:     	mov	x1, x22
1006a6944:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1006a6948:     	mov	x0, x19
1006a694c:     	bl	0x1006a4238 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006a6950:     	tbz	w0, #0x0, 0x1006a6e80 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2338>
1006a6954:     	cbz	x25, 0x1006a6978 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1e30>
1006a6958:     	ldr	x8, [x25]
1006a695c:     	subs	x8, x8, #0x1
1006a6960:     	str	x8, [x25]
1006a6964:     	b.ne	0x1006a6978 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1e30>
1006a6968:     	ldr	x8, [x25, #0x8]
1006a696c:     	ldr	x8, [x8, #0x30]
1006a6970:     	mov	x0, x25
1006a6974:     	blr	x8
1006a6978:     	ldr	x9, [sp, #0x48]
1006a697c:     	ldr	x8, [x9]
1006a6980:     	subs	x8, x8, #0x1
1006a6984:     	str	x8, [x9]
1006a6988:     	b.ne	0x1006a699c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1e54>
1006a698c:     	ldr	x0, [sp, #0x48]
1006a6990:     	ldr	x8, [x0, #0x8]
1006a6994:     	ldr	x8, [x8, #0x30]
1006a6998:     	blr	x8
1006a699c:     	mov	x0, x19
1006a69a0:     	bl	0x1006a47f4 <_CONSIDER_THREADING>
1006a69a4:     	ldp	x12, x25, [sp, #0x50]
1006a69a8:     	ldr	x22, [sp, #0x68]
1006a69ac:     	tbnz	w0, #0x0, 0x1006a59bc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0xe74>
1006a69b0:     	ldr	q0, [x19, #0x60]
1006a69b4:     	stur	q0, [x29, #-0xa0]
1006a69b8:     	ldr	x8, [x19, #0x70]
1006a69bc:     	stur	x8, [x29, #-0x90]
1006a69c0:     	stp	xzr, xzr, [x19, #0x68]
1006a69c4:     	stur	xzr, [x19, #0x60]
1006a69c8:     	mov	w26, #0x33              ; =51
1006a69cc:     	b	0x1006a73ec <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x28a4>
1006a69d0:     	ldr	q0, [x19, #0x60]
1006a69d4:     	stur	q0, [x29, #-0xa0]
1006a69d8:     	ldr	x8, [x19, #0x70]
1006a69dc:     	stur	x8, [x29, #-0x90]
1006a69e0:     	stp	xzr, xzr, [x19, #0x68]
1006a69e4:     	stur	xzr, [x19, #0x60]
1006a69e8:     	ldr	x25, [sp, #0x58]
1006a69ec:     	ldur	q0, [x29, #-0xa0]
1006a69f0:     	str	q0, [sp, #0x90]
1006a69f4:     	ldur	x8, [x29, #-0x90]
1006a69f8:     	str	x8, [sp, #0xa0]
1006a69fc:     	stp	xzr, xzr, [x29, #-0x98]
1006a6a00:     	stur	xzr, [x29, #-0xa0]
1006a6a04:     	mov	w26, #0x34              ; =52
1006a6a08:     	b	0x1006a740c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x28c4>
1006a6a0c:     	ldr	q0, [x19, #0x60]
1006a6a10:     	stur	q0, [x29, #-0xa0]
1006a6a14:     	ldr	x8, [x19, #0x70]
1006a6a18:     	stur	x8, [x29, #-0x90]
1006a6a1c:     	stp	xzr, xzr, [x19, #0x68]
1006a6a20:     	stur	xzr, [x19, #0x60]
1006a6a24:     	mov	w26, #0x3a              ; =58
1006a6a28:     	ldur	q0, [x29, #-0xa0]
1006a6a2c:     	stur	q0, [x29, #-0x80]
1006a6a30:     	ldur	x8, [x29, #-0x90]
1006a6a34:     	stur	x8, [x29, #-0x70]
1006a6a38:     	stp	xzr, xzr, [x29, #-0x98]
1006a6a3c:     	stur	xzr, [x29, #-0xa0]
1006a6a40:     	mov	x28, x25
1006a6a44:     	ldr	x8, [x28]
1006a6a48:     	subs	x8, x8, #0x1
1006a6a4c:     	str	x8, [x28]
1006a6a50:     	b.ne	0x1006a6a64 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f1c>
1006a6a54:     	ldr	x8, [x28, #0x8]
1006a6a58:     	ldr	x8, [x8, #0x30]
1006a6a5c:     	mov	x0, x28
1006a6a60:     	blr	x8
1006a6a64:     	mov	x23, x25
1006a6a68:     	ldr	x8, [x27]
1006a6a6c:     	subs	x8, x8, #0x1
1006a6a70:     	str	x8, [x27]
1006a6a74:     	b.ne	0x1006a6a88 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f40>
1006a6a78:     	ldr	x8, [x27, #0x8]
1006a6a7c:     	ldr	x8, [x8, #0x30]
1006a6a80:     	mov	x0, x27
1006a6a84:     	blr	x8
1006a6a88:     	ldur	q0, [x29, #-0x80]
1006a6a8c:     	stur	q0, [x29, #-0xa0]
1006a6a90:     	ldur	x8, [x29, #-0x70]
1006a6a94:     	stur	x8, [x29, #-0x90]
1006a6a98:     	mov	x22, x24
1006a6a9c:     	ldur	q0, [x29, #-0xa0]
1006a6aa0:     	str	q0, [sp, #0xb0]
1006a6aa4:     	ldur	x8, [x29, #-0x90]
1006a6aa8:     	str	x8, [sp, #0xc0]
1006a6aac:     	stp	xzr, xzr, [x29, #-0x98]
1006a6ab0:     	stur	xzr, [x29, #-0xa0]
1006a6ab4:     	ldp	x0, x27, [sp, #0x38]
1006a6ab8:     	ldr	x28, [sp, #0x60]
1006a6abc:     	mov	x24, x22
1006a6ac0:     	cbnz	x0, 0x1006a73a0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2858>
1006a6ac4:     	b	0x1006a73bc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2874>
1006a6ac8:     	mov	x0, x19
1006a6acc:     	bl	0x1006a4238 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006a6ad0:     	tbz	w0, #0x0, 0x1006a6d04 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x21bc>
1006a6ad4:     	cbz	x25, 0x1006a6af8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1fb0>
1006a6ad8:     	ldr	x8, [x25]
1006a6adc:     	subs	x8, x8, #0x1
1006a6ae0:     	str	x8, [x25]
1006a6ae4:     	b.ne	0x1006a6af8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1fb0>
1006a6ae8:     	ldr	x8, [x25, #0x8]
1006a6aec:     	ldr	x8, [x8, #0x30]
1006a6af0:     	mov	x0, x25
1006a6af4:     	blr	x8
1006a6af8:     	ldr	x9, [sp, #0x50]
1006a6afc:     	ldr	x8, [x9]
1006a6b00:     	subs	x8, x8, #0x1
1006a6b04:     	str	x8, [x9]
1006a6b08:     	b.ne	0x1006a6b1c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1fd4>
1006a6b0c:     	ldr	x0, [sp, #0x50]
1006a6b10:     	ldr	x8, [x0, #0x8]
1006a6b14:     	ldr	x8, [x8, #0x30]
1006a6b18:     	blr	x8
1006a6b1c:     	ldr	x8, [x20, #0x10]
1006a6b20:     	cbz	x8, 0x1006a6f28 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x23e0>
1006a6b24:     	mov	x26, x8
1006a6b28:     	ldr	x9, [x26]
1006a6b2c:     	add	x9, x9, #0x1
1006a6b30:     	str	x9, [x26]
1006a6b34:     	ldr	x0, [x19, #0x38]
1006a6b38:     	bl	0x1006a1170 <_popFrameStack>
1006a6b3c:     	ldr	x8, [x20]
1006a6b40:     	subs	x8, x8, #0x1
1006a6b44:     	str	x8, [x20]
1006a6b48:     	b.ne	0x1006a6b5c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2014>
1006a6b4c:     	ldr	x8, [x20, #0x8]
1006a6b50:     	ldr	x8, [x8, #0x30]
1006a6b54:     	mov	x0, x20
1006a6b58:     	blr	x8
1006a6b5c:     	cbz	x25, 0x1006a6b80 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2038>
1006a6b60:     	ldr	x8, [x25]
1006a6b64:     	subs	x8, x8, #0x1
1006a6b68:     	str	x8, [x25]
1006a6b6c:     	b.ne	0x1006a6b80 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2038>
1006a6b70:     	ldr	x8, [x25, #0x8]
1006a6b74:     	ldr	x8, [x8, #0x30]
1006a6b78:     	mov	x0, x25
1006a6b7c:     	blr	x8
1006a6b80:     	cbz	x27, 0x1006a6ba4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x205c>
1006a6b84:     	ldr	x8, [x27]
1006a6b88:     	subs	x8, x8, #0x1
1006a6b8c:     	str	x8, [x27]
1006a6b90:     	b.ne	0x1006a6ba4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x205c>
1006a6b94:     	ldr	x8, [x27, #0x8]
1006a6b98:     	ldr	x8, [x8, #0x30]
1006a6b9c:     	mov	x0, x27
1006a6ba0:     	blr	x8
1006a6ba4:     	cbz	x28, 0x1006a6bc8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2080>
1006a6ba8:     	ldr	x8, [x28]
1006a6bac:     	subs	x8, x8, #0x1
1006a6bb0:     	str	x8, [x28]
1006a6bb4:     	b.ne	0x1006a6bc8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2080>
1006a6bb8:     	ldr	x8, [x28, #0x8]
1006a6bbc:     	ldr	x8, [x8, #0x30]
1006a6bc0:     	mov	x0, x28
1006a6bc4:     	blr	x8
1006a6bc8:     	cbz	x23, 0x1006a6bec <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x20a4>
1006a6bcc:     	ldr	x8, [x23]
1006a6bd0:     	subs	x8, x8, #0x1
1006a6bd4:     	str	x8, [x23]
1006a6bd8:     	b.ne	0x1006a6bec <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x20a4>
1006a6bdc:     	ldr	x8, [x23, #0x8]
1006a6be0:     	ldr	x8, [x8, #0x30]
1006a6be4:     	mov	x0, x23
1006a6be8:     	blr	x8
1006a6bec:     	ldr	x8, [sp, #0x68]
1006a6bf0:     	cbz	x8, 0x1006a6c18 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x20d0>
1006a6bf4:     	ldr	x9, [sp, #0x68]
1006a6bf8:     	ldr	x8, [x9]
1006a6bfc:     	subs	x8, x8, #0x1
1006a6c00:     	str	x8, [x9]
1006a6c04:     	b.ne	0x1006a6c18 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x20d0>
1006a6c08:     	ldr	x0, [sp, #0x68]
1006a6c0c:     	ldr	x8, [x0, #0x8]
1006a6c10:     	ldr	x8, [x8, #0x30]
1006a6c14:     	blr	x8
1006a6c18:     	cbz	x24, 0x1006a6fc0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2478>
1006a6c1c:     	ldr	x8, [x24]
1006a6c20:     	subs	x8, x8, #0x1
1006a6c24:     	str	x8, [x24]
1006a6c28:     	mov	x0, x26
1006a6c2c:     	b.ne	0x1006a54a8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x960>
1006a6c30:     	b	0x1006a5490 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x948>
1006a6c34:     	ldr	q0, [x19, #0x60]
1006a6c38:     	stur	q0, [x29, #-0xa0]
1006a6c3c:     	ldr	x8, [x19, #0x70]
1006a6c40:     	stur	x8, [x29, #-0x90]
1006a6c44:     	stp	xzr, xzr, [x19, #0x68]
1006a6c48:     	stur	xzr, [x19, #0x60]
1006a6c4c:     	mov	w26, #0x35              ; =53
1006a6c50:     	b	0x1006a6e74 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x232c>
1006a6c54:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a6c58:     	ldr	x2, [x8, #0xc68]
1006a6c5c:     	sub	x1, x29, #0xa0
1006a6c60:     	mov	x0, x19
1006a6c64:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006a6c68:     	ldur	x8, [x29, #-0xa0]
1006a6c6c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a6c70:     	ldr	x9, [x9, #0x388]
1006a6c74:     	cmp	x8, x9
1006a6c78:     	b.eq	0x1006a6c98 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2150>
1006a6c7c:     	cbz	x8, 0x1006a6c98 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2150>
1006a6c80:     	sub	x8, x29, #0xa0
1006a6c84:     	sub	x1, x29, #0xa0
1006a6c88:     	orr	x2, x8, #0x8
1006a6c8c:     	add	x3, x8, #0x10
1006a6c90:     	mov	x0, x19
1006a6c94:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006a6c98:     	ldur	x1, [x29, #-0x98]
1006a6c9c:     	ldr	x0, [x19, #0x140]
1006a6ca0:     	bl	0x1006a4724 <_CHAIN_EXCEPTION>
1006a6ca4:     	b	0x1006a69e8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1ea0>
1006a6ca8:     	ldr	q0, [x19, #0x60]
1006a6cac:     	stur	q0, [x29, #-0xa0]
1006a6cb0:     	ldr	x8, [x19, #0x70]
1006a6cb4:     	stur	x8, [x29, #-0x90]
1006a6cb8:     	stp	xzr, xzr, [x19, #0x68]
1006a6cbc:     	stur	xzr, [x19, #0x60]
1006a6cc0:     	b	0x1006a6e70 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2328>
1006a6cc4:     	ldr	q0, [x19, #0x60]
1006a6cc8:     	stur	q0, [x29, #-0xa0]
1006a6ccc:     	ldr	x8, [x19, #0x70]
1006a6cd0:     	stur	x8, [x29, #-0x90]
1006a6cd4:     	stp	xzr, xzr, [x19, #0x68]
1006a6cd8:     	stur	xzr, [x19, #0x60]
1006a6cdc:     	mov	w26, #0x37              ; =55
1006a6ce0:     	b	0x1006a6e74 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x232c>
1006a6ce4:     	ldr	q0, [x19, #0x60]
1006a6ce8:     	stur	q0, [x29, #-0xa0]
1006a6cec:     	ldr	x8, [x19, #0x70]
1006a6cf0:     	stur	x8, [x29, #-0x90]
1006a6cf4:     	stp	xzr, xzr, [x19, #0x68]
1006a6cf8:     	stur	xzr, [x19, #0x60]
1006a6cfc:     	mov	w26, #0x39              ; =57
1006a6d00:     	b	0x1006a6a28 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1ee0>
1006a6d04:     	ldr	q0, [x19, #0x60]
1006a6d08:     	stur	q0, [x29, #-0xa0]
1006a6d0c:     	ldr	x8, [x19, #0x70]
1006a6d10:     	stur	x8, [x29, #-0x90]
1006a6d14:     	stp	xzr, xzr, [x19, #0x68]
1006a6d18:     	stur	xzr, [x19, #0x60]
1006a6d1c:     	mov	w26, #0x33              ; =51
1006a6d20:     	b	0x1006a73f0 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x28a8>
1006a6d24:     	ldr	q0, [x19, #0x60]
1006a6d28:     	stur	q0, [x29, #-0xa0]
1006a6d2c:     	ldr	x8, [x19, #0x70]
1006a6d30:     	stur	x8, [x29, #-0x90]
1006a6d34:     	stp	xzr, xzr, [x19, #0x68]
1006a6d38:     	stur	xzr, [x19, #0x60]
1006a6d3c:     	stur	x8, [x29, #-0xb0]
1006a6d40:     	ldur	q0, [x29, #-0xa0]
1006a6d44:     	stur	q0, [x29, #-0xc0]
1006a6d48:     	b	0x1006a7370 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2828>
1006a6d4c:     	ldr	q0, [x19, #0x60]
1006a6d50:     	stur	q0, [x29, #-0xa0]
1006a6d54:     	ldr	x8, [x19, #0x70]
1006a6d58:     	stur	x8, [x29, #-0x90]
1006a6d5c:     	stp	xzr, xzr, [x19, #0x68]
1006a6d60:     	stur	xzr, [x19, #0x60]
1006a6d64:     	mov	w26, #0x35              ; =53
1006a6d68:     	ldr	x28, [sp, #0x60]
1006a6d6c:     	mov	x27, x22
1006a6d70:     	b	0x1006a7384 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x283c>
1006a6d74:     	ldr	x2, [x23, #0xc20]
1006a6d78:     	sub	x1, x29, #0xa0
1006a6d7c:     	mov	x0, x19
1006a6d80:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a6d84:     	mov	x24, #0x0               ; =0
1006a6d88:     	str	xzr, [sp, #0x68]
1006a6d8c:     	mov	x23, #0x0               ; =0
1006a6d90:     	mov	x28, #0x0               ; =0
1006a6d94:     	mov	x27, #0x0               ; =0
1006a6d98:     	mov	x25, #0x0               ; =0
1006a6d9c:     	mov	w26, #0x32              ; =50
1006a6da0:     	b	0x1006a51d8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x690>
1006a6da4:     	ldr	q0, [x19, #0x60]
1006a6da8:     	stur	q0, [x29, #-0xa0]
1006a6dac:     	ldr	x8, [x19, #0x70]
1006a6db0:     	stur	x8, [x29, #-0x90]
1006a6db4:     	stp	xzr, xzr, [x19, #0x68]
1006a6db8:     	stur	xzr, [x19, #0x60]
1006a6dbc:     	mov	w26, #0x3e              ; =62
1006a6dc0:     	b	0x1006a6a9c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f54>
1006a6dc4:     	ldr	x8, [x25]
1006a6dc8:     	subs	x8, x8, #0x1
1006a6dcc:     	str	x8, [x25]
1006a6dd0:     	b.ne	0x1006a6de4 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x229c>
1006a6dd4:     	ldr	x8, [x25, #0x8]
1006a6dd8:     	ldr	x8, [x8, #0x30]
1006a6ddc:     	mov	x0, x25
1006a6de0:     	blr	x8
1006a6de4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a6de8:     	ldr	x2, [x8, #0xc68]
1006a6dec:     	sub	x1, x29, #0xa0
1006a6df0:     	mov	x0, x19
1006a6df4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006a6df8:     	ldur	x8, [x29, #-0xa0]
1006a6dfc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a6e00:     	ldr	x9, [x9, #0x388]
1006a6e04:     	cmp	x8, x9
1006a6e08:     	b.eq	0x1006a6e28 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x22e0>
1006a6e0c:     	cbz	x8, 0x1006a6e28 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x22e0>
1006a6e10:     	sub	x8, x29, #0xa0
1006a6e14:     	sub	x1, x29, #0xa0
1006a6e18:     	orr	x2, x8, #0x8
1006a6e1c:     	add	x3, x8, #0x10
1006a6e20:     	mov	x0, x19
1006a6e24:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006a6e28:     	ldur	x1, [x29, #-0x98]
1006a6e2c:     	ldr	x0, [x19, #0x140]
1006a6e30:     	bl	0x1006a4724 <_CHAIN_EXCEPTION>
1006a6e34:     	b	0x1006a6e70 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2328>
1006a6e38:     	ldr	q0, [x19, #0x60]
1006a6e3c:     	stur	q0, [x29, #-0xa0]
1006a6e40:     	ldr	x8, [x19, #0x70]
1006a6e44:     	stur	x8, [x29, #-0x90]
1006a6e48:     	stp	xzr, xzr, [x19, #0x68]
1006a6e4c:     	stur	xzr, [x19, #0x60]
1006a6e50:     	ldr	x8, [x25]
1006a6e54:     	subs	x8, x8, #0x1
1006a6e58:     	str	x8, [x25]
1006a6e5c:     	b.ne	0x1006a6e70 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2328>
1006a6e60:     	ldr	x8, [x25, #0x8]
1006a6e64:     	ldr	x8, [x8, #0x30]
1006a6e68:     	mov	x0, x25
1006a6e6c:     	blr	x8
1006a6e70:     	mov	w26, #0x42              ; =66
1006a6e74:     	ldr	x28, [sp, #0x60]
1006a6e78:     	ldr	x27, [sp, #0x40]
1006a6e7c:     	b	0x1006a7384 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x283c>
1006a6e80:     	ldr	q0, [x19, #0x60]
1006a6e84:     	stur	q0, [x29, #-0xa0]
1006a6e88:     	ldr	x8, [x19, #0x70]
1006a6e8c:     	stur	x8, [x29, #-0x90]
1006a6e90:     	stp	xzr, xzr, [x19, #0x68]
1006a6e94:     	mov	w26, #0x34              ; =52
1006a6e98:     	stur	xzr, [x19, #0x60]
1006a6e9c:     	stp	x25, x27, [sp, #0x38]
1006a6ea0:     	mov	x22, x24
1006a6ea4:     	str	x28, [sp, #0x60]
1006a6ea8:     	b	0x1006a6a9c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f54>
1006a6eac:     	ldr	q0, [x19, #0x60]
1006a6eb0:     	stur	q0, [x29, #-0xa0]
1006a6eb4:     	ldr	x8, [x19, #0x70]
1006a6eb8:     	stur	x8, [x29, #-0x90]
1006a6ebc:     	stp	xzr, xzr, [x19, #0x68]
1006a6ec0:     	stur	xzr, [x19, #0x60]
1006a6ec4:     	mov	w26, #0x40              ; =64
1006a6ec8:     	b	0x1006a6a9c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f54>
1006a6ecc:     	ldr	q0, [x19, #0x60]
1006a6ed0:     	stur	q0, [x29, #-0xa0]
1006a6ed4:     	ldr	x8, [x19, #0x70]
1006a6ed8:     	stur	x8, [x29, #-0x90]
1006a6edc:     	stp	xzr, xzr, [x19, #0x68]
1006a6ee0:     	stur	xzr, [x19, #0x60]
1006a6ee4:     	ldr	x8, [x27]
1006a6ee8:     	subs	x8, x8, #0x1
1006a6eec:     	str	x8, [x27]
1006a6ef0:     	b.ne	0x1006a6c4c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2104>
1006a6ef4:     	ldr	x8, [x27, #0x8]
1006a6ef8:     	ldr	x8, [x8, #0x30]
1006a6efc:     	mov	x0, x27
1006a6f00:     	blr	x8
1006a6f04:     	b	0x1006a6c4c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2104>
1006a6f08:     	ldr	q0, [x19, #0x60]
1006a6f0c:     	stur	q0, [x29, #-0xa0]
1006a6f10:     	ldr	x8, [x19, #0x70]
1006a6f14:     	stur	x8, [x29, #-0x90]
1006a6f18:     	stp	xzr, xzr, [x19, #0x68]
1006a6f1c:     	stur	xzr, [x19, #0x60]
1006a6f20:     	mov	w26, #0x36              ; =54
1006a6f24:     	b	0x1006a6e74 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x232c>
1006a6f28:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a6f2c:     	ldr	x2, [x8, #0xc68]
1006a6f30:     	sub	x1, x29, #0xa0
1006a6f34:     	mov	x0, x19
1006a6f38:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006a6f3c:     	ldur	x8, [x29, #-0xa0]
1006a6f40:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a6f44:     	ldr	x9, [x9, #0x388]
1006a6f48:     	cmp	x8, x9
1006a6f4c:     	b.eq	0x1006a6f6c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2424>
1006a6f50:     	cbz	x8, 0x1006a6f6c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2424>
1006a6f54:     	sub	x8, x29, #0xa0
1006a6f58:     	sub	x1, x29, #0xa0
1006a6f5c:     	orr	x2, x8, #0x8
1006a6f60:     	add	x3, x8, #0x10
1006a6f64:     	mov	x0, x19
1006a6f68:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006a6f6c:     	ldur	x1, [x29, #-0x98]
1006a6f70:     	ldr	x0, [x19, #0x140]
1006a6f74:     	bl	0x1006a4724 <_CHAIN_EXCEPTION>
1006a6f78:     	mov	w26, #0x43              ; =67
1006a6f7c:     	b	0x1006a51d8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x690>
1006a6f80:     	ldr	q0, [x19, #0x60]
1006a6f84:     	stur	q0, [x29, #-0xa0]
1006a6f88:     	ldr	x8, [x19, #0x70]
1006a6f8c:     	stur	x8, [x29, #-0x90]
1006a6f90:     	stp	xzr, xzr, [x19, #0x68]
1006a6f94:     	stur	xzr, [x19, #0x60]
1006a6f98:     	mov	w26, #0x34              ; =52
1006a6f9c:     	b	0x1006a6a98 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f50>
1006a6fa0:     	ldr	q0, [x19, #0x60]
1006a6fa4:     	stur	q0, [x29, #-0xa0]
1006a6fa8:     	ldr	x8, [x19, #0x70]
1006a6fac:     	stur	x8, [x29, #-0x90]
1006a6fb0:     	stp	xzr, xzr, [x19, #0x68]
1006a6fb4:     	stur	xzr, [x19, #0x60]
1006a6fb8:     	mov	w26, #0x3f              ; =63
1006a6fbc:     	b	0x1006a6a9c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f54>
1006a6fc0:     	mov	x0, x26
1006a6fc4:     	b	0x1006a54a8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x960>
1006a6fc8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1006a6fcc:     	ldr	q0, [x19, #0x60]
1006a6fd0:     	stur	q0, [x29, #-0xa0]
1006a6fd4:     	ldr	x8, [x19, #0x70]
1006a6fd8:     	stur	x8, [x29, #-0x90]
1006a6fdc:     	stp	xzr, xzr, [x19, #0x68]
1006a6fe0:     	stur	xzr, [x19, #0x60]
1006a6fe4:     	mov	w26, #0x3d              ; =61
1006a6fe8:     	b	0x1006a6a9c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f54>
1006a6fec:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a6ff0:     	ldr	x2, [x8, #0xc68]
1006a6ff4:     	sub	x1, x29, #0xa0
1006a6ff8:     	mov	x0, x19
1006a6ffc:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006a7000:     	ldur	x8, [x29, #-0xa0]
1006a7004:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a7008:     	ldr	x9, [x9, #0x388]
1006a700c:     	cmp	x8, x9
1006a7010:     	b.eq	0x1006a7030 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x24e8>
1006a7014:     	cbz	x8, 0x1006a7030 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x24e8>
1006a7018:     	sub	x8, x29, #0xa0
1006a701c:     	sub	x1, x29, #0xa0
1006a7020:     	orr	x2, x8, #0x8
1006a7024:     	add	x3, x8, #0x10
1006a7028:     	mov	x0, x19
1006a702c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006a7030:     	ldur	x1, [x29, #-0x98]
1006a7034:     	ldr	x0, [x19, #0x140]
1006a7038:     	bl	0x1006a4724 <_CHAIN_EXCEPTION>
1006a703c:     	mov	w26, #0x3e              ; =62
1006a7040:     	b	0x1006a6a9c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f54>
1006a7044:     	ldr	q0, [x19, #0x60]
1006a7048:     	stur	q0, [x29, #-0xa0]
1006a704c:     	ldr	x8, [x19, #0x70]
1006a7050:     	stur	x8, [x29, #-0x90]
1006a7054:     	stp	xzr, xzr, [x19, #0x68]
1006a7058:     	stur	xzr, [x19, #0x60]
1006a705c:     	mov	w26, #0x3b              ; =59
1006a7060:     	b	0x1006a6a98 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f50>
1006a7064:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a7068:     	ldr	x2, [x8, #0xcc0]
1006a706c:     	sub	x1, x29, #0xa0
1006a7070:     	mov	x0, x19
1006a7074:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006a7078:     	ldur	x8, [x29, #-0xa0]
1006a707c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a7080:     	ldr	x9, [x9, #0x388]
1006a7084:     	cmp	x8, x9
1006a7088:     	b.eq	0x1006a70a8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2560>
1006a708c:     	cbz	x8, 0x1006a70a8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2560>
1006a7090:     	sub	x8, x29, #0xa0
1006a7094:     	sub	x1, x29, #0xa0
1006a7098:     	orr	x2, x8, #0x8
1006a709c:     	add	x3, x8, #0x10
1006a70a0:     	mov	x0, x19
1006a70a4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006a70a8:     	ldur	x1, [x29, #-0x98]
1006a70ac:     	ldr	x0, [x19, #0x140]
1006a70b0:     	bl	0x1006a4724 <_CHAIN_EXCEPTION>
1006a70b4:     	mov	x22, #0x0               ; =0
1006a70b8:     	mov	w26, #0x3f              ; =63
1006a70bc:     	str	x27, [sp, #0x68]
1006a70c0:     	b	0x1006a6a9c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f54>
1006a70c4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a70c8:     	ldr	x2, [x8, #0xc68]
1006a70cc:     	sub	x1, x29, #0xa0
1006a70d0:     	mov	x0, x19
1006a70d4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006a70d8:     	ldur	x8, [x29, #-0xa0]
1006a70dc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a70e0:     	ldr	x9, [x9, #0x388]
1006a70e4:     	cmp	x8, x9
1006a70e8:     	b.eq	0x1006a7108 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x25c0>
1006a70ec:     	cbz	x8, 0x1006a7108 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x25c0>
1006a70f0:     	sub	x8, x29, #0xa0
1006a70f4:     	sub	x1, x29, #0xa0
1006a70f8:     	orr	x2, x8, #0x8
1006a70fc:     	add	x3, x8, #0x10
1006a7100:     	mov	x0, x19
1006a7104:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006a7108:     	ldur	x1, [x29, #-0x98]
1006a710c:     	ldr	x0, [x19, #0x140]
1006a7110:     	bl	0x1006a4724 <_CHAIN_EXCEPTION>
1006a7114:     	mov	w26, #0x40              ; =64
1006a7118:     	b	0x1006a6a9c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f54>
1006a711c:     	ldr	q0, [x19, #0x60]
1006a7120:     	stur	q0, [x29, #-0xa0]
1006a7124:     	ldr	x8, [x19, #0x70]
1006a7128:     	stur	x8, [x29, #-0x90]
1006a712c:     	stp	xzr, xzr, [x19, #0x68]
1006a7130:     	stur	xzr, [x19, #0x60]
1006a7134:     	mov	w26, #0x3d              ; =61
1006a7138:     	str	x24, [sp, #0x68]
1006a713c:     	b	0x1006a6a9c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f54>
1006a7140:     	ldr	q0, [x19, #0x60]
1006a7144:     	stur	q0, [x29, #-0xa0]
1006a7148:     	ldr	x8, [x19, #0x70]
1006a714c:     	stp	xzr, xzr, [x19, #0x68]
1006a7150:     	stur	xzr, [x19, #0x60]
1006a7154:     	stur	x8, [x29, #-0x70]
1006a7158:     	ldur	q0, [x29, #-0xa0]
1006a715c:     	stur	q0, [x29, #-0x80]
1006a7160:     	stp	xzr, xzr, [x29, #-0x98]
1006a7164:     	stur	xzr, [x29, #-0xa0]
1006a7168:     	mov	w26, #0x38              ; =56
1006a716c:     	mov	x25, x23
1006a7170:     	cbnz	x28, 0x1006a6a44 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1efc>
1006a7174:     	b	0x1006a6a68 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f20>
1006a7178:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a717c:     	ldr	x2, [x8, #0xcc0]
1006a7180:     	sub	x1, x29, #0xa0
1006a7184:     	mov	x0, x19
1006a7188:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006a718c:     	ldur	x8, [x29, #-0xa0]
1006a7190:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a7194:     	ldr	x9, [x9, #0x388]
1006a7198:     	cmp	x8, x9
1006a719c:     	b.eq	0x1006a71bc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2674>
1006a71a0:     	cbz	x8, 0x1006a71bc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2674>
1006a71a4:     	sub	x8, x29, #0xa0
1006a71a8:     	sub	x1, x29, #0xa0
1006a71ac:     	orr	x2, x8, #0x8
1006a71b0:     	add	x3, x8, #0x10
1006a71b4:     	mov	x0, x19
1006a71b8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006a71bc:     	ldur	x1, [x29, #-0x98]
1006a71c0:     	ldr	x0, [x19, #0x140]
1006a71c4:     	bl	0x1006a4724 <_CHAIN_EXCEPTION>
1006a71c8:     	mov	x22, #0x0               ; =0
1006a71cc:     	mov	w26, #0x3e              ; =62
1006a71d0:     	b	0x1006a6a9c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f54>
1006a71d4:     	ldr	q0, [x19, #0x60]
1006a71d8:     	stur	q0, [x29, #-0xa0]
1006a71dc:     	ldr	x8, [x19, #0x70]
1006a71e0:     	stur	x8, [x29, #-0x90]
1006a71e4:     	stp	xzr, xzr, [x19, #0x68]
1006a71e8:     	stur	xzr, [x19, #0x60]
1006a71ec:     	ldr	x8, [x22]
1006a71f0:     	subs	x8, x8, #0x1
1006a71f4:     	str	x8, [x22]
1006a71f8:     	b.ne	0x1006a720c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x26c4>
1006a71fc:     	ldr	x8, [x22, #0x8]
1006a7200:     	ldr	x8, [x8, #0x30]
1006a7204:     	mov	x0, x22
1006a7208:     	blr	x8
1006a720c:     	mov	w26, #0x3c              ; =60
1006a7210:     	mov	x22, x24
1006a7214:     	str	x27, [sp, #0x68]
1006a7218:     	b	0x1006a6a9c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f54>
1006a721c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a7220:     	ldr	x2, [x8, #0xc50]
1006a7224:     	sub	x1, x29, #0xa0
1006a7228:     	mov	x0, x19
1006a722c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a7230:     	ldr	x8, [x23]
1006a7234:     	subs	x8, x8, #0x1
1006a7238:     	str	x8, [x23]
1006a723c:     	b.ne	0x1006a6d84 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x223c>
1006a7240:     	ldr	x8, [x23, #0x8]
1006a7244:     	ldr	x8, [x8, #0x30]
1006a7248:     	mov	x0, x23
1006a724c:     	blr	x8
1006a7250:     	b	0x1006a6d84 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x223c>
1006a7254:     	str	xzr, [x19, #0x90]
1006a7258:     	mov	x0, x19
1006a725c:     	bl	0x1006a4a98 <_SET_CURRENT_EXCEPTION_TYPE0>
1006a7260:     	ldr	x8, [x19, #0x60]
1006a7264:     	stur	x8, [x29, #-0xa0]
1006a7268:     	ldur	q0, [x19, #0x68]
1006a726c:     	sub	x8, x29, #0xa0
1006a7270:     	stur	q0, [x8, #0x8]
1006a7274:     	stp	xzr, xzr, [x19, #0x60]
1006a7278:     	stur	xzr, [x19, #0x70]
1006a727c:     	mov	w26, #0x38              ; =56
1006a7280:     	b	0x1006a6a28 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1ee0>
1006a7284:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a7288:     	ldr	x2, [x8, #0xb08]
1006a728c:     	sub	x1, x29, #0xa0
1006a7290:     	mov	x0, x19
1006a7294:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a7298:     	b	0x1006a6a24 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1edc>
1006a729c:     	add	x0, x19, #0x60
1006a72a0:     	sub	x1, x29, #0xa0
1006a72a4:     	sub	x3, x29, #0x80
1006a72a8:     	mov	x2, x19
1006a72ac:     	bl	0x102494f24 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph.cold.2>
1006a72b0:     	b	0x1006a72c8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2780>
1006a72b4:     	add	x0, x19, #0x60
1006a72b8:     	sub	x1, x29, #0xa0
1006a72bc:     	sub	x3, x29, #0x80
1006a72c0:     	mov	x2, x19
1006a72c4:     	bl	0x102494eb8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph.cold.1>
1006a72c8:     	ldur	x8, [x29, #-0x80]
1006a72cc:     	str	x8, [sp, #0x60]
1006a72d0:     	ldur	q0, [x29, #-0xa0]
1006a72d4:     	stur	q0, [x29, #-0x80]
1006a72d8:     	ldur	x8, [x29, #-0x90]
1006a72dc:     	stur	x8, [x29, #-0x70]
1006a72e0:     	stp	xzr, xzr, [x29, #-0x98]
1006a72e4:     	stur	xzr, [x29, #-0xa0]
1006a72e8:     	ldr	x8, [x26]
1006a72ec:     	subs	x8, x8, #0x1
1006a72f0:     	str	x8, [x26]
1006a72f4:     	b.ne	0x1006a7308 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x27c0>
1006a72f8:     	ldr	x8, [x26, #0x8]
1006a72fc:     	ldr	x8, [x8, #0x30]
1006a7300:     	mov	x0, x26
1006a7304:     	blr	x8
1006a7308:     	ldur	q0, [x29, #-0x80]
1006a730c:     	stur	q0, [x29, #-0xc0]
1006a7310:     	ldur	x8, [x29, #-0x70]
1006a7314:     	stur	x8, [x29, #-0xb0]
1006a7318:     	stp	xzr, xzr, [x29, #-0x98]
1006a731c:     	stur	xzr, [x29, #-0xa0]
1006a7320:     	cbz	x22, 0x1006a7344 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x27fc>
1006a7324:     	ldr	x8, [x22]
1006a7328:     	subs	x8, x8, #0x1
1006a732c:     	str	x8, [x22]
1006a7330:     	b.ne	0x1006a7344 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x27fc>
1006a7334:     	mov	x0, x22
1006a7338:     	ldr	x8, [x22, #0x8]
1006a733c:     	ldr	x8, [x8, #0x30]
1006a7340:     	blr	x8
1006a7344:     	ldr	x8, [sp, #0x60]
1006a7348:     	cbz	x8, 0x1006a7370 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2828>
1006a734c:     	ldr	x9, [sp, #0x60]
1006a7350:     	ldr	x8, [x9]
1006a7354:     	subs	x8, x8, #0x1
1006a7358:     	str	x8, [x9]
1006a735c:     	b.ne	0x1006a7370 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2828>
1006a7360:     	ldr	x0, [sp, #0x60]
1006a7364:     	ldr	x8, [x0, #0x8]
1006a7368:     	ldr	x8, [x8, #0x30]
1006a736c:     	blr	x8
1006a7370:     	ldur	q0, [x29, #-0xc0]
1006a7374:     	stur	q0, [x29, #-0xa0]
1006a7378:     	ldur	x8, [x29, #-0xb0]
1006a737c:     	stur	x8, [x29, #-0x90]
1006a7380:     	mov	w26, #0x34              ; =52
1006a7384:     	ldur	q0, [x29, #-0xa0]
1006a7388:     	str	q0, [sp, #0xb0]
1006a738c:     	ldur	x8, [x29, #-0x90]
1006a7390:     	str	x8, [sp, #0xc0]
1006a7394:     	stp	xzr, xzr, [x29, #-0x98]
1006a7398:     	stur	xzr, [x29, #-0xa0]
1006a739c:     	ldr	x0, [sp, #0x38]
1006a73a0:     	ldr	x8, [x0]
1006a73a4:     	subs	x8, x8, #0x1
1006a73a8:     	str	x8, [x0]
1006a73ac:     	b.ne	0x1006a73bc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2874>
1006a73b0:     	ldr	x8, [x0, #0x8]
1006a73b4:     	ldr	x8, [x8, #0x30]
1006a73b8:     	blr	x8
1006a73bc:     	ldr	x0, [sp, #0x48]
1006a73c0:     	ldr	x8, [x0]
1006a73c4:     	subs	x8, x8, #0x1
1006a73c8:     	str	x8, [x0]
1006a73cc:     	b.ne	0x1006a73dc <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2894>
1006a73d0:     	ldr	x8, [x0, #0x8]
1006a73d4:     	ldr	x8, [x8, #0x30]
1006a73d8:     	blr	x8
1006a73dc:     	ldr	q0, [sp, #0xb0]
1006a73e0:     	stur	q0, [x29, #-0xa0]
1006a73e4:     	ldr	x8, [sp, #0xc0]
1006a73e8:     	stur	x8, [x29, #-0x90]
1006a73ec:     	ldr	x25, [sp, #0x58]
1006a73f0:     	ldur	q0, [x29, #-0xa0]
1006a73f4:     	str	q0, [sp, #0x90]
1006a73f8:     	ldur	x8, [x29, #-0x90]
1006a73fc:     	str	x8, [sp, #0xa0]
1006a7400:     	stp	xzr, xzr, [x29, #-0x98]
1006a7404:     	stur	xzr, [x29, #-0xa0]
1006a7408:     	cbz	x25, 0x1006a742c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x28e4>
1006a740c:     	ldr	x8, [x25]
1006a7410:     	subs	x8, x8, #0x1
1006a7414:     	str	x8, [x25]
1006a7418:     	b.ne	0x1006a742c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x28e4>
1006a741c:     	ldr	x8, [x25, #0x8]
1006a7420:     	ldr	x8, [x8, #0x30]
1006a7424:     	mov	x0, x25
1006a7428:     	blr	x8
1006a742c:     	ldr	x0, [sp, #0x50]
1006a7430:     	ldr	x8, [x0]
1006a7434:     	subs	x8, x8, #0x1
1006a7438:     	str	x8, [x0]
1006a743c:     	b.ne	0x1006a744c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2904>
1006a7440:     	ldr	x8, [x0, #0x8]
1006a7444:     	ldr	x8, [x8, #0x30]
1006a7448:     	blr	x8
1006a744c:     	ldr	q0, [sp, #0x90]
1006a7450:     	stur	q0, [x29, #-0xa0]
1006a7454:     	ldr	x8, [sp, #0xa0]
1006a7458:     	stur	x8, [x29, #-0x90]
1006a745c:     	b	0x1006a51d8 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x690>
1006a7460:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a7464:     	ldr	x2, [x8, #0xb08]
1006a7468:     	b	0x1006a7474 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x292c>
1006a746c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a7470:     	ldr	x2, [x8, #0xc70]
1006a7474:     	sub	x1, x29, #0xa0
1006a7478:     	mov	x0, x19
1006a747c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a7480:     	b	0x1006a6d64 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x221c>
1006a7484:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a7488:     	ldr	x2, [x8, #0xb08]
1006a748c:     	sub	x1, x29, #0xa0
1006a7490:     	mov	x0, x19
1006a7494:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a7498:     	b	0x1006a6e70 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x2328>
1006a749c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a74a0:     	ldr	x2, [x8, #0xb08]
1006a74a4:     	sub	x1, x29, #0xa0
1006a74a8:     	mov	x0, x19
1006a74ac:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a74b0:     	mov	w26, #0x37              ; =55
1006a74b4:     	b	0x1006a6e74 <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x232c>
1006a74b8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a74bc:     	ldr	x2, [x8, #0xb08]
1006a74c0:     	sub	x1, x29, #0xa0
1006a74c4:     	mov	x0, x19
1006a74c8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a74cc:     	mov	w26, #0x3e              ; =62
1006a74d0:     	b	0x1006a6a9c <_impl_backend$services$canvas_collaboration$document$$$function__4_validate_graph+0x1f54>

00000001006a83c8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes>:
1006a83c8:     	sub	sp, sp, #0x1b0
1006a83cc:     	stp	x28, x27, [sp, #0x150]
1006a83d0:     	stp	x26, x25, [sp, #0x160]
1006a83d4:     	stp	x24, x23, [sp, #0x170]
1006a83d8:     	stp	x22, x21, [sp, #0x180]
1006a83dc:     	stp	x20, x19, [sp, #0x190]
1006a83e0:     	stp	x29, x30, [sp, #0x1a0]
1006a83e4:     	add	x29, sp, #0x1a0
1006a83e8:     	mov	x21, x0
1006a83ec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a83f0:     	ldr	x8, [x8, #0x10]
1006a83f4:     	ldr	x8, [x8]
1006a83f8:     	stur	x8, [x29, #-0x60]
1006a83fc:     	ldp	x25, x19, [x2]
1006a8400:     	stp	xzr, xzr, [x29, #-0xa0]
1006a8404:     	stur	xzr, [x29, #-0x90]
1006a8408:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a840c:     	ldr	x22, [x8, #0xab8]
1006a8410:     	cbz	x22, 0x1006a8450 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x88>
1006a8414:     	ldr	x8, [x22]
1006a8418:     	cmp	x8, #0x2
1006a841c:     	b.lt	0x1006a842c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x64>
1006a8420:     	sub	x8, x8, #0x1
1006a8424:     	str	x8, [x22]
1006a8428:     	b	0x1006a8450 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x88>
1006a842c:     	ldr	x9, [x22, #0x10]
1006a8430:     	cbz	x9, 0x1006a8478 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xb0>
1006a8434:     	subs	x8, x8, #0x1
1006a8438:     	str	x8, [x22]
1006a843c:     	b.ne	0x1006a8450 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x88>
1006a8440:     	ldr	x8, [x22, #0x8]
1006a8444:     	ldr	x8, [x8, #0x30]
1006a8448:     	mov	x0, x22
1006a844c:     	blr	x8
1006a8450:     	adrp	x20, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a8454:     	add	x20, x20, #0xa08
1006a8458:     	ldr	x1, [x20]
1006a845c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006a8460:     	ldr	x2, [x8, #0x930]
1006a8464:     	mov	x0, x21
1006a8468:     	mov	w3, #0x50               ; =80
1006a846c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006a8470:     	mov	x22, x0
1006a8474:     	str	x0, [x20, #0xb0]
1006a8478:     	ldr	x9, [x21, #0x38]
1006a847c:     	add	x10, x22, #0x58
1006a8480:     	ldr	x8, [x9, #0x8]
1006a8484:     	str	x8, [x22, #0x88]
1006a8488:     	str	x10, [x9, #0x8]
1006a848c:     	cbz	x8, 0x1006a84d8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x110>
1006a8490:     	ldrb	w9, [x8, #0x45]
1006a8494:     	cmp	w9, #0x1
1006a8498:     	b.eq	0x1006a84b8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xf0>
1006a849c:     	ldr	x9, [x8, #0x38]
1006a84a0:     	ldr	x10, [x8, #0x20]
1006a84a4:     	ldrsw	x11, [x10, #0xa8]
1006a84a8:     	add	x10, x10, x11, lsl #1
1006a84ac:     	add	x10, x10, #0xb8
1006a84b0:     	cmp	x9, x10
1006a84b4:     	b.lo	0x1006a84d8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x110>
1006a84b8:     	ldr	x9, [x22, #0x80]
1006a84bc:     	cbz	x9, 0x1006a84d8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x110>
1006a84c0:     	ldr	x8, [x8, #0x28]
1006a84c4:     	str	x8, [x9, #0x10]
1006a84c8:     	cbz	x8, 0x1006a84d8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x110>
1006a84cc:     	ldr	x9, [x8]
1006a84d0:     	add	x9, x9, #0x1
1006a84d4:     	str	x9, [x8]
1006a84d8:     	str	wzr, [x22, #0x40]
1006a84dc:     	ldr	x8, [x22]
1006a84e0:     	add	x8, x8, #0x1
1006a84e4:     	str	x8, [x22]
1006a84e8:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a84ec:     	str	x19, [sp, #0x98]
1006a84f0:     	cbz	x0, 0x1006a98a0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x14d8>
1006a84f4:     	mov	x20, x0
1006a84f8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a84fc:     	ldr	x1, [x1, #0x230]
1006a8500:     	mov	x0, x19
1006a8504:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006a8508:     	cbz	w0, 0x1006a8588 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1c0>
1006a850c:     	cmn	w0, #0x1
1006a8510:     	b.eq	0x1006a8684 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x2bc>
1006a8514:     	mov	x0, x21
1006a8518:     	mov	x1, x19
1006a851c:     	bl	0x10256fa2c <_BUILTIN_LEN>
1006a8520:     	cbz	x0, 0x1006a8684 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x2bc>
1006a8524:     	mov	x24, x0
1006a8528:     	mov	x1, #0x0                ; =0
1006a852c:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
1006a8530:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a8534:     	ldr	x23, [x23, #0x380]
1006a8538:     	cbz	w0, 0x1006a8558 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x190>
1006a853c:     	mov	x0, x24
1006a8540:     	mov	w1, #0x3a98             ; =15000
1006a8544:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
1006a8548:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a854c:     	ldr	x8, [x8, #0x3a0]
1006a8550:     	cmp	w0, #0x0
1006a8554:     	csel	x23, x8, x23, ne
1006a8558:     	ldr	x8, [x23]
1006a855c:     	add	x8, x8, #0x1
1006a8560:     	str	x8, [x23]
1006a8564:     	ldr	x8, [x24]
1006a8568:     	subs	x8, x8, #0x1
1006a856c:     	str	x8, [x24]
1006a8570:     	b.ne	0x1006a859c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1d4>
1006a8574:     	ldr	x8, [x24, #0x8]
1006a8578:     	ldr	x8, [x8, #0x30]
1006a857c:     	mov	x0, x24
1006a8580:     	blr	x8
1006a8584:     	b	0x1006a859c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1d4>
1006a8588:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a858c:     	ldr	x23, [x23, #0x380]
1006a8590:     	ldr	x8, [x23]
1006a8594:     	add	x8, x8, #0x1
1006a8598:     	str	x8, [x23]
1006a859c:     	mov	w8, #0x47               ; =71
1006a85a0:     	str	w8, [x22, #0x28]
1006a85a4:     	stur	x23, [x29, #-0x80]
1006a85a8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a85ac:     	add	x8, x8, #0xd00
1006a85b0:     	ldr	q0, [x8]
1006a85b4:     	stur	q0, [x29, #-0x78]
1006a85b8:     	sub	x2, x29, #0x80
1006a85bc:     	mov	x0, x21
1006a85c0:     	mov	x1, x20
1006a85c4:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a85c8:     	ldr	x8, [x23]
1006a85cc:     	subs	x8, x8, #0x1
1006a85d0:     	str	x8, [x23]
1006a85d4:     	b.eq	0x1006a8668 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x2a0>
1006a85d8:     	cbz	x0, 0x1006a8684 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x2bc>
1006a85dc:     	ldr	x8, [x0]
1006a85e0:     	subs	x8, x8, #0x1
1006a85e4:     	str	x8, [x0]
1006a85e8:     	b.ne	0x1006a85f8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x230>
1006a85ec:     	ldr	x8, [x0, #0x8]
1006a85f0:     	ldr	x8, [x8, #0x30]
1006a85f4:     	blr	x8
1006a85f8:     	bl	0x1006aa368 <_module_var_accessor_backend$services$canvas_collaboration$document$copy>
1006a85fc:     	cbz	x0, 0x1006a9d28 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1960>
1006a8600:     	mov	x1, x0
1006a8604:     	mov	w8, #0x48               ; =72
1006a8608:     	str	w8, [x22, #0x28]
1006a860c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a8610:     	ldr	x2, [x8, #0xd18]
1006a8614:     	mov	x0, x21
1006a8618:     	mov	x3, x25
1006a861c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006a8620:     	cbnz	x0, 0x1006a8ae8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x720>
1006a8624:     	mov	x24, x25
1006a8628:     	mov	x10, #0x0               ; =0
1006a862c:     	mov	x26, #0x0               ; =0
1006a8630:     	mov	x11, #0x0               ; =0
1006a8634:     	mov	x12, #0x0               ; =0
1006a8638:     	mov	x28, #0x0               ; =0
1006a863c:     	mov	x27, #0x0               ; =0
1006a8640:     	str	xzr, [sp, #0x80]
1006a8644:     	mov	x9, #0x0                ; =0
1006a8648:     	ldr	q0, [x21, #0x60]
1006a864c:     	stur	q0, [x29, #-0xa0]
1006a8650:     	ldr	x8, [x21, #0x70]
1006a8654:     	stur	x8, [x29, #-0x90]
1006a8658:     	stp	xzr, xzr, [x21, #0x68]
1006a865c:     	str	xzr, [x21, #0x60]
1006a8660:     	mov	w1, #0x48               ; =72
1006a8664:     	b	0x1006a86c4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x2fc>
1006a8668:     	ldr	x8, [x23, #0x8]
1006a866c:     	ldr	x8, [x8, #0x30]
1006a8670:     	mov	x20, x0
1006a8674:     	mov	x0, x23
1006a8678:     	blr	x8
1006a867c:     	mov	x0, x20
1006a8680:     	cbnz	x20, 0x1006a85dc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x214>
1006a8684:     	mov	x24, x25
1006a8688:     	mov	x10, #0x0               ; =0
1006a868c:     	mov	x26, #0x0               ; =0
1006a8690:     	mov	x11, #0x0               ; =0
1006a8694:     	mov	x12, #0x0               ; =0
1006a8698:     	mov	x28, #0x0               ; =0
1006a869c:     	mov	x27, #0x0               ; =0
1006a86a0:     	str	xzr, [sp, #0x80]
1006a86a4:     	mov	x9, #0x0                ; =0
1006a86a8:     	ldr	q0, [x21, #0x60]
1006a86ac:     	stur	q0, [x29, #-0xa0]
1006a86b0:     	ldr	x8, [x21, #0x70]
1006a86b4:     	stur	x8, [x29, #-0x90]
1006a86b8:     	stp	xzr, xzr, [x21, #0x68]
1006a86bc:     	str	xzr, [x21, #0x60]
1006a86c0:     	mov	w1, #0x47               ; =71
1006a86c4:     	str	x21, [sp, #0x90]
1006a86c8:     	ldur	x25, [x29, #-0x90]
1006a86cc:     	cbz	x25, 0x1006a8718 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x350>
1006a86d0:     	ldr	x8, [x25, #0x18]
1006a86d4:     	cmp	x8, x22
1006a86d8:     	b.eq	0x1006a8784 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x3bc>
1006a86dc:     	mov	x21, x12
1006a86e0:     	mov	x23, x11
1006a86e4:     	mov	x20, x10
1006a86e8:     	mov	x19, x26
1006a86ec:     	mov	x26, x27
1006a86f0:     	mov	x27, x9
1006a86f4:     	mov	x0, x22
1006a86f8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006a86fc:     	str	x25, [x0, #0x10]
1006a8700:     	ldr	x8, [x25]
1006a8704:     	add	x8, x8, #0x1
1006a8708:     	str	x8, [x25]
1006a870c:     	ldur	x8, [x29, #-0x90]
1006a8710:     	cbnz	x8, 0x1006a8740 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x378>
1006a8714:     	b	0x1006a8768 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x3a0>
1006a8718:     	mov	x21, x12
1006a871c:     	mov	x23, x11
1006a8720:     	mov	x20, x10
1006a8724:     	mov	x19, x26
1006a8728:     	mov	x26, x27
1006a872c:     	mov	x27, x9
1006a8730:     	mov	x0, x22
1006a8734:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006a8738:     	ldur	x8, [x29, #-0x90]
1006a873c:     	cbz	x8, 0x1006a8768 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x3a0>
1006a8740:     	ldr	x9, [x8]
1006a8744:     	subs	x9, x9, #0x1
1006a8748:     	str	x9, [x8]
1006a874c:     	b.ne	0x1006a8768 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x3a0>
1006a8750:     	ldr	x9, [x8, #0x8]
1006a8754:     	ldr	x9, [x9, #0x30]
1006a8758:     	mov	x25, x0
1006a875c:     	mov	x0, x8
1006a8760:     	blr	x9
1006a8764:     	mov	x0, x25
1006a8768:     	stur	x0, [x29, #-0x90]
1006a876c:     	mov	x9, x27
1006a8770:     	mov	x27, x26
1006a8774:     	mov	x26, x19
1006a8778:     	mov	x10, x20
1006a877c:     	mov	x11, x23
1006a8780:     	mov	x12, x21
1006a8784:     	str	x10, [sp, #0x88]
1006a8788:     	stp	x26, x10, [sp, #0x40]
1006a878c:     	mov	x19, x26
1006a8790:     	mov	x23, x11
1006a8794:     	stp	x12, x11, [sp, #0x30]
1006a8798:     	mov	x21, x12
1006a879c:     	mov	x20, x28
1006a87a0:     	stp	x27, x28, [sp, #0x20]
1006a87a4:     	mov	x26, x27
1006a87a8:     	ldr	x28, [sp, #0x80]
1006a87ac:     	stp	x9, x28, [sp, #0x10]
1006a87b0:     	mov	x27, x9
1006a87b4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006a87b8:     	add	x1, x1, #0xcc9
1006a87bc:     	ldr	x8, [sp, #0x98]
1006a87c0:     	stp	x24, x8, [sp]
1006a87c4:     	mov	x25, x24
1006a87c8:     	mov	x0, x22
1006a87cc:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006a87d0:     	adrp	x24, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a87d4:     	ldr	x0, [x24, #0xab8]
1006a87d8:     	cmp	x22, x0
1006a87dc:     	b.ne	0x1006a8800 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x438>
1006a87e0:     	ldr	x8, [x0]
1006a87e4:     	subs	x8, x8, #0x1
1006a87e8:     	str	x8, [x0]
1006a87ec:     	b.ne	0x1006a87fc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x434>
1006a87f0:     	ldr	x8, [x0, #0x8]
1006a87f4:     	ldr	x8, [x8, #0x30]
1006a87f8:     	blr	x8
1006a87fc:     	str	xzr, [x24, #0xab8]
1006a8800:     	ldr	x8, [sp, #0x90]
1006a8804:     	ldr	x8, [x8, #0x38]
1006a8808:     	ldr	x9, [x8, #0x8]
1006a880c:     	ldp	x22, x9, [x9, #0x28]
1006a8810:     	str	x9, [x8, #0x8]
1006a8814:     	mov	w8, #-0x1               ; =-1
1006a8818:     	str	w8, [x22, #0x40]
1006a881c:     	ldr	x0, [x22, #0x10]
1006a8820:     	cbz	x0, 0x1006a8838 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x470>
1006a8824:     	str	xzr, [x22, #0x10]
1006a8828:     	ldr	x8, [x0]
1006a882c:     	subs	x8, x8, #0x1
1006a8830:     	str	x8, [x0]
1006a8834:     	b.eq	0x1006a8ac8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x700>
1006a8838:     	ldr	x8, [x22]
1006a883c:     	subs	x8, x8, #0x1
1006a8840:     	str	x8, [x22]
1006a8844:     	b.ne	0x1006a8858 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x490>
1006a8848:     	ldr	x8, [x22, #0x8]
1006a884c:     	ldr	x8, [x8, #0x30]
1006a8850:     	mov	x0, x22
1006a8854:     	blr	x8
1006a8858:     	str	xzr, [x22, #0x88]
1006a885c:     	ldur	q0, [x29, #-0xa0]
1006a8860:     	str	q0, [sp, #0xa0]
1006a8864:     	ldur	x8, [x29, #-0x90]
1006a8868:     	str	x8, [sp, #0xb0]
1006a886c:     	stp	xzr, xzr, [x29, #-0xa0]
1006a8870:     	stur	xzr, [x29, #-0x90]
1006a8874:     	cbz	x27, 0x1006a8898 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x4d0>
1006a8878:     	ldr	x8, [x27]
1006a887c:     	subs	x8, x8, #0x1
1006a8880:     	str	x8, [x27]
1006a8884:     	b.ne	0x1006a8898 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x4d0>
1006a8888:     	ldr	x8, [x27, #0x8]
1006a888c:     	ldr	x8, [x8, #0x30]
1006a8890:     	mov	x0, x27
1006a8894:     	blr	x8
1006a8898:     	cbz	x28, 0x1006a88bc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x4f4>
1006a889c:     	ldr	x8, [x28]
1006a88a0:     	subs	x8, x8, #0x1
1006a88a4:     	str	x8, [x28]
1006a88a8:     	b.ne	0x1006a88bc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x4f4>
1006a88ac:     	ldr	x8, [x28, #0x8]
1006a88b0:     	ldr	x8, [x8, #0x30]
1006a88b4:     	mov	x0, x28
1006a88b8:     	blr	x8
1006a88bc:     	mov	x24, x19
1006a88c0:     	ldr	x19, [sp, #0x98]
1006a88c4:     	cbz	x26, 0x1006a88e8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x520>
1006a88c8:     	ldr	x8, [x26]
1006a88cc:     	subs	x8, x8, #0x1
1006a88d0:     	str	x8, [x26]
1006a88d4:     	b.ne	0x1006a88e8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x520>
1006a88d8:     	ldr	x8, [x26, #0x8]
1006a88dc:     	ldr	x8, [x8, #0x30]
1006a88e0:     	mov	x0, x26
1006a88e4:     	blr	x8
1006a88e8:     	cbz	x20, 0x1006a890c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x544>
1006a88ec:     	ldr	x8, [x20]
1006a88f0:     	subs	x8, x8, #0x1
1006a88f4:     	str	x8, [x20]
1006a88f8:     	b.ne	0x1006a890c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x544>
1006a88fc:     	ldr	x8, [x20, #0x8]
1006a8900:     	ldr	x8, [x8, #0x30]
1006a8904:     	mov	x0, x20
1006a8908:     	blr	x8
1006a890c:     	cbz	x21, 0x1006a8930 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x568>
1006a8910:     	ldr	x8, [x21]
1006a8914:     	subs	x8, x8, #0x1
1006a8918:     	str	x8, [x21]
1006a891c:     	b.ne	0x1006a8930 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x568>
1006a8920:     	ldr	x8, [x21, #0x8]
1006a8924:     	ldr	x8, [x8, #0x30]
1006a8928:     	mov	x0, x21
1006a892c:     	blr	x8
1006a8930:     	ldr	x21, [sp, #0x90]
1006a8934:     	cbz	x23, 0x1006a8958 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x590>
1006a8938:     	ldr	x8, [x23]
1006a893c:     	subs	x8, x8, #0x1
1006a8940:     	str	x8, [x23]
1006a8944:     	b.ne	0x1006a8958 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x590>
1006a8948:     	ldr	x8, [x23, #0x8]
1006a894c:     	ldr	x8, [x8, #0x30]
1006a8950:     	mov	x0, x23
1006a8954:     	blr	x8
1006a8958:     	cbz	x24, 0x1006a897c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x5b4>
1006a895c:     	ldr	x8, [x24]
1006a8960:     	subs	x8, x8, #0x1
1006a8964:     	str	x8, [x24]
1006a8968:     	b.ne	0x1006a897c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x5b4>
1006a896c:     	ldr	x8, [x24, #0x8]
1006a8970:     	ldr	x8, [x8, #0x30]
1006a8974:     	mov	x0, x24
1006a8978:     	blr	x8
1006a897c:     	ldr	x0, [sp, #0x88]
1006a8980:     	cbz	x0, 0x1006a89a0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x5d8>
1006a8984:     	ldr	x8, [x0]
1006a8988:     	subs	x8, x8, #0x1
1006a898c:     	str	x8, [x0]
1006a8990:     	b.ne	0x1006a89a0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x5d8>
1006a8994:     	ldr	x8, [x0, #0x8]
1006a8998:     	ldr	x8, [x8, #0x30]
1006a899c:     	blr	x8
1006a89a0:     	ldr	q0, [sp, #0xa0]
1006a89a4:     	stur	q0, [x29, #-0xa0]
1006a89a8:     	ldr	x8, [sp, #0xb0]
1006a89ac:     	stur	x8, [x29, #-0x90]
1006a89b0:     	ldr	x8, [x25]
1006a89b4:     	subs	x8, x8, #0x1
1006a89b8:     	str	x8, [x25]
1006a89bc:     	b.eq	0x1006a8a94 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x6cc>
1006a89c0:     	ldr	x8, [x19]
1006a89c4:     	subs	x8, x8, #0x1
1006a89c8:     	str	x8, [x19]
1006a89cc:     	b.eq	0x1006a8ab4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x6ec>
1006a89d0:     	ldur	x8, [x29, #-0x90]
1006a89d4:     	ldp	x0, x20, [x21, #0x60]
1006a89d8:     	ldr	x19, [x21, #0x70]
1006a89dc:     	ldur	q0, [x29, #-0xa0]
1006a89e0:     	str	q0, [x21, #0x60]
1006a89e4:     	str	x8, [x21, #0x70]
1006a89e8:     	cbz	x0, 0x1006a8a08 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x640>
1006a89ec:     	ldr	x8, [x0]
1006a89f0:     	subs	x8, x8, #0x1
1006a89f4:     	str	x8, [x0]
1006a89f8:     	b.ne	0x1006a8a08 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x640>
1006a89fc:     	ldr	x8, [x0, #0x8]
1006a8a00:     	ldr	x8, [x8, #0x30]
1006a8a04:     	blr	x8
1006a8a08:     	cbz	x20, 0x1006a8a2c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x664>
1006a8a0c:     	ldr	x8, [x20]
1006a8a10:     	subs	x8, x8, #0x1
1006a8a14:     	str	x8, [x20]
1006a8a18:     	b.ne	0x1006a8a2c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x664>
1006a8a1c:     	ldr	x8, [x20, #0x8]
1006a8a20:     	ldr	x8, [x8, #0x30]
1006a8a24:     	mov	x0, x20
1006a8a28:     	blr	x8
1006a8a2c:     	mov	x0, #0x0                ; =0
1006a8a30:     	cbz	x19, 0x1006a8a5c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x694>
1006a8a34:     	ldr	x8, [x19]
1006a8a38:     	subs	x8, x8, #0x1
1006a8a3c:     	str	x8, [x19]
1006a8a40:     	b.ne	0x1006a8a5c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x694>
1006a8a44:     	ldr	x8, [x19, #0x8]
1006a8a48:     	ldr	x8, [x8, #0x30]
1006a8a4c:     	mov	x20, x0
1006a8a50:     	mov	x0, x19
1006a8a54:     	blr	x8
1006a8a58:     	mov	x0, x20
1006a8a5c:     	ldur	x8, [x29, #-0x60]
1006a8a60:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a8a64:     	ldr	x9, [x9, #0x10]
1006a8a68:     	ldr	x9, [x9]
1006a8a6c:     	cmp	x9, x8
1006a8a70:     	b.ne	0x1006aa33c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1f74>
1006a8a74:     	ldp	x29, x30, [sp, #0x1a0]
1006a8a78:     	ldp	x20, x19, [sp, #0x190]
1006a8a7c:     	ldp	x22, x21, [sp, #0x180]
1006a8a80:     	ldp	x24, x23, [sp, #0x170]
1006a8a84:     	ldp	x26, x25, [sp, #0x160]
1006a8a88:     	ldp	x28, x27, [sp, #0x150]
1006a8a8c:     	add	sp, sp, #0x1b0
1006a8a90:     	ret
1006a8a94:     	ldr	x8, [x25, #0x8]
1006a8a98:     	ldr	x8, [x8, #0x30]
1006a8a9c:     	mov	x0, x25
1006a8aa0:     	blr	x8
1006a8aa4:     	ldr	x8, [x19]
1006a8aa8:     	subs	x8, x8, #0x1
1006a8aac:     	str	x8, [x19]
1006a8ab0:     	b.ne	0x1006a89d0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x608>
1006a8ab4:     	ldr	x8, [x19, #0x8]
1006a8ab8:     	ldr	x8, [x8, #0x30]
1006a8abc:     	mov	x0, x19
1006a8ac0:     	blr	x8
1006a8ac4:     	b	0x1006a89d0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x608>
1006a8ac8:     	ldr	x8, [x0, #0x8]
1006a8acc:     	ldr	x8, [x8, #0x30]
1006a8ad0:     	blr	x8
1006a8ad4:     	ldr	x8, [x22]
1006a8ad8:     	subs	x8, x8, #0x1
1006a8adc:     	str	x8, [x22]
1006a8ae0:     	b.ne	0x1006a8858 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x490>
1006a8ae4:     	b	0x1006a8848 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x480>
1006a8ae8:     	str	x0, [sp, #0x70]
1006a8aec:     	mov	x0, #0x0                ; =0
1006a8af0:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
1006a8af4:     	mov	x20, x0
1006a8af8:     	mov	x0, x19
1006a8afc:     	bl	0x1024948bc <_MAKE_ITERATOR>
1006a8b00:     	str	x20, [sp, #0x80]
1006a8b04:     	cbz	x0, 0x1006a9754 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x138c>
1006a8b08:     	mov	x8, #0x0                ; =0
1006a8b0c:     	mov	x26, #0x0               ; =0
1006a8b10:     	stp	xzr, xzr, [sp, #0x58]
1006a8b14:     	mov	x20, #0x0               ; =0
1006a8b18:     	mov	x28, #0x0               ; =0
1006a8b1c:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a8b20:     	ldr	x23, [x23, #0x98]
1006a8b24:     	str	x0, [sp, #0x50]
1006a8b28:     	str	x8, [sp, #0x88]
1006a8b2c:     	ldr	x8, [x0, #0x8]
1006a8b30:     	ldr	x8, [x8, #0xe0]
1006a8b34:     	cbz	x8, 0x1006a9df4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1a2c>
1006a8b38:     	blr	x8
1006a8b3c:     	cbz	x0, 0x1006a9e04 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1a3c>
1006a8b40:     	mov	x27, x0
1006a8b44:     	cbz	x28, 0x1006a8b98 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x7d0>
1006a8b48:     	ldr	x8, [x28]
1006a8b4c:     	subs	x8, x8, #0x1
1006a8b50:     	str	x8, [x28]
1006a8b54:     	b.ne	0x1006a8b68 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x7a0>
1006a8b58:     	ldr	x8, [x28, #0x8]
1006a8b5c:     	ldr	x8, [x8, #0x30]
1006a8b60:     	mov	x0, x28
1006a8b64:     	blr	x8
1006a8b68:     	ldr	x8, [x27]
1006a8b6c:     	add	x8, x8, #0x1
1006a8b70:     	str	x8, [x27]
1006a8b74:     	ldr	x8, [x28]
1006a8b78:     	subs	x8, x8, #0x1
1006a8b7c:     	str	x8, [x28]
1006a8b80:     	b.ne	0x1006a8ba4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x7dc>
1006a8b84:     	ldr	x8, [x28, #0x8]
1006a8b88:     	ldr	x8, [x8, #0x30]
1006a8b8c:     	mov	x0, x28
1006a8b90:     	blr	x8
1006a8b94:     	b	0x1006a8ba4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x7dc>
1006a8b98:     	ldr	x8, [x27]
1006a8b9c:     	add	x8, x8, #0x1
1006a8ba0:     	str	x8, [x27]
1006a8ba4:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a8ba8:     	cbz	x0, 0x1006aa078 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1cb0>
1006a8bac:     	mov	x28, x0
1006a8bb0:     	mov	x0, x27
1006a8bb4:     	mov	x1, x23
1006a8bb8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006a8bbc:     	cmn	w0, #0x1
1006a8bc0:     	b.eq	0x1006a9794 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x13cc>
1006a8bc4:     	cmp	w0, #0x0
1006a8bc8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a8bcc:     	ldr	x8, [x8, #0x3a0]
1006a8bd0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a8bd4:     	ldr	x9, [x9, #0x380]
1006a8bd8:     	csel	x8, x9, x8, eq
1006a8bdc:     	adrp	x10, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a8be0:     	add	x10, x10, #0xd00
1006a8be4:     	ldr	x9, [x10]
1006a8be8:     	ldr	x10, [x10, #0x20]
1006a8bec:     	mov	w11, #0x4b              ; =75
1006a8bf0:     	str	w11, [x22, #0x28]
1006a8bf4:     	stp	x8, x9, [x29, #-0x80]
1006a8bf8:     	stur	x10, [x29, #-0x70]
1006a8bfc:     	sub	x2, x29, #0x80
1006a8c00:     	mov	x0, x21
1006a8c04:     	mov	x1, x28
1006a8c08:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a8c0c:     	cbz	x0, 0x1006a9794 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x13cc>
1006a8c10:     	ldr	x8, [x0]
1006a8c14:     	subs	x8, x8, #0x1
1006a8c18:     	str	x8, [x0]
1006a8c1c:     	b.ne	0x1006a8c2c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x864>
1006a8c20:     	ldr	x8, [x0, #0x8]
1006a8c24:     	ldr	x8, [x8, #0x30]
1006a8c28:     	blr	x8
1006a8c2c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006a8c30:     	add	x8, x8, #0xf78
1006a8c34:     	ldr	x2, [x8, #0x160]
1006a8c38:     	mov	x0, x21
1006a8c3c:     	mov	x1, x27
1006a8c40:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a8c44:     	cbz	x0, 0x1006a97b4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x13ec>
1006a8c48:     	mov	x28, x0
1006a8c4c:     	mov	w8, #0x4c               ; =76
1006a8c50:     	str	w8, [x22, #0x28]
1006a8c54:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a8c58:     	ldr	x2, [x8, #0xd28]
1006a8c5c:     	mov	x0, x21
1006a8c60:     	mov	x1, x28
1006a8c64:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006a8c68:     	mov	x23, x0
1006a8c6c:     	ldr	x8, [x28]
1006a8c70:     	subs	x8, x8, #0x1
1006a8c74:     	str	x8, [x28]
1006a8c78:     	b.ne	0x1006a8c8c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x8c4>
1006a8c7c:     	ldr	x8, [x28, #0x8]
1006a8c80:     	ldr	x8, [x8, #0x30]
1006a8c84:     	mov	x0, x28
1006a8c88:     	blr	x8
1006a8c8c:     	cbz	x23, 0x1006a97b4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x13ec>
1006a8c90:     	mov	x0, x21
1006a8c94:     	mov	w1, #0x2                ; =2
1006a8c98:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006a8c9c:     	mov	x19, x0
1006a8ca0:     	str	x23, [x0, #0x18]
1006a8ca4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006a8ca8:     	add	x8, x8, #0xf78
1006a8cac:     	ldr	x2, [x8, #0x160]
1006a8cb0:     	mov	x0, x21
1006a8cb4:     	mov	x1, x27
1006a8cb8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a8cbc:     	cbz	x0, 0x1006a97d0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1408>
1006a8cc0:     	mov	x28, x0
1006a8cc4:     	mov	w8, #0x4c               ; =76
1006a8cc8:     	str	w8, [x22, #0x28]
1006a8ccc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a8cd0:     	ldr	x2, [x8, #0xc78]
1006a8cd4:     	mov	x0, x21
1006a8cd8:     	mov	x1, x28
1006a8cdc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006a8ce0:     	ldr	x8, [x28]
1006a8ce4:     	subs	x8, x8, #0x1
1006a8ce8:     	str	x8, [x28]
1006a8cec:     	b.ne	0x1006a8d08 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x940>
1006a8cf0:     	ldr	x8, [x28, #0x8]
1006a8cf4:     	ldr	x8, [x8, #0x30]
1006a8cf8:     	mov	x23, x0
1006a8cfc:     	mov	x0, x28
1006a8d00:     	blr	x8
1006a8d04:     	mov	x0, x23
1006a8d08:     	cbz	x0, 0x1006a97d0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1408>
1006a8d0c:     	str	x0, [x19, #0x20]
1006a8d10:     	mov	x0, x19
1006a8d14:     	bl	0x1006a7860 <_MAKE_ITERATOR_INFALLIBLE>
1006a8d18:     	mov	x24, x0
1006a8d1c:     	ldr	x8, [x19]
1006a8d20:     	subs	x8, x8, #0x1
1006a8d24:     	str	x8, [x19]
1006a8d28:     	b.ne	0x1006a8d3c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x974>
1006a8d2c:     	ldr	x8, [x19, #0x8]
1006a8d30:     	ldr	x8, [x8, #0x30]
1006a8d34:     	mov	x0, x19
1006a8d38:     	blr	x8
1006a8d3c:     	ldr	x8, [x24, #0x8]
1006a8d40:     	ldr	x8, [x8, #0xe0]
1006a8d44:     	mov	x0, x24
1006a8d48:     	blr	x8
1006a8d4c:     	mov	x23, x0
1006a8d50:     	ldr	x19, [sp, #0x80]
1006a8d54:     	cbz	x0, 0x1006aa090 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1cc8>
1006a8d58:     	ldr	x8, [x24, #0x8]
1006a8d5c:     	ldr	x8, [x8, #0xe0]
1006a8d60:     	mov	x0, x24
1006a8d64:     	blr	x8
1006a8d68:     	cbz	x0, 0x1006aa0a8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1ce0>
1006a8d6c:     	mov	x28, x0
1006a8d70:     	sub	x1, x29, #0xa0
1006a8d74:     	mov	x0, x21
1006a8d78:     	mov	x2, x24
1006a8d7c:     	bl	0x1006a4350 <_UNPACK_ITERATOR_CHECK>
1006a8d80:     	tbz	w0, #0x0, 0x1006aa0c0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1cf8>
1006a8d84:     	ldr	x8, [x24]
1006a8d88:     	subs	x8, x8, #0x1
1006a8d8c:     	str	x8, [x24]
1006a8d90:     	b.ne	0x1006a8da4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x9dc>
1006a8d94:     	ldr	x8, [x24, #0x8]
1006a8d98:     	ldr	x8, [x8, #0x30]
1006a8d9c:     	mov	x0, x24
1006a8da0:     	blr	x8
1006a8da4:     	ldr	x8, [x23]
1006a8da8:     	add	x8, x8, #0x1
1006a8dac:     	str	x8, [x23]
1006a8db0:     	cbz	x20, 0x1006a8dd4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xa0c>
1006a8db4:     	ldr	x8, [x20]
1006a8db8:     	subs	x8, x8, #0x1
1006a8dbc:     	str	x8, [x20]
1006a8dc0:     	b.ne	0x1006a8dd4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xa0c>
1006a8dc4:     	ldr	x8, [x20, #0x8]
1006a8dc8:     	ldr	x8, [x8, #0x30]
1006a8dcc:     	mov	x0, x20
1006a8dd0:     	blr	x8
1006a8dd4:     	ldr	x8, [x23]
1006a8dd8:     	subs	x8, x8, #0x1
1006a8ddc:     	str	x8, [x23]
1006a8de0:     	b.ne	0x1006a8df4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xa2c>
1006a8de4:     	ldr	x8, [x23, #0x8]
1006a8de8:     	ldr	x8, [x8, #0x30]
1006a8dec:     	mov	x0, x23
1006a8df0:     	blr	x8
1006a8df4:     	ldr	x8, [x28]
1006a8df8:     	add	x8, x8, #0x1
1006a8dfc:     	str	x8, [x28]
1006a8e00:     	ldr	x0, [sp, #0x60]
1006a8e04:     	cbz	x0, 0x1006a8e24 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xa5c>
1006a8e08:     	ldr	x8, [x0]
1006a8e0c:     	subs	x8, x8, #0x1
1006a8e10:     	str	x8, [x0]
1006a8e14:     	b.ne	0x1006a8e24 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xa5c>
1006a8e18:     	ldr	x8, [x0, #0x8]
1006a8e1c:     	ldr	x8, [x8, #0x30]
1006a8e20:     	blr	x8
1006a8e24:     	ldr	x8, [x28]
1006a8e28:     	subs	x8, x8, #0x1
1006a8e2c:     	str	x8, [x28]
1006a8e30:     	b.ne	0x1006a8e44 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xa7c>
1006a8e34:     	ldr	x8, [x28, #0x8]
1006a8e38:     	ldr	x8, [x8, #0x30]
1006a8e3c:     	mov	x0, x28
1006a8e40:     	blr	x8
1006a8e44:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a8e48:     	cbz	x0, 0x1006aa18c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1dc4>
1006a8e4c:     	mov	x20, x0
1006a8e50:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a8e54:     	ldr	x0, [x8, #0xd30]
1006a8e58:     	mov	x1, x23
1006a8e5c:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
1006a8e60:     	cmp	w0, #0x1
1006a8e64:     	str	x23, [sp, #0x78]
1006a8e68:     	b.eq	0x1006a8e90 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xac8>
1006a8e6c:     	cmn	w0, #0x1
1006a8e70:     	b.eq	0x1006a9b5c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1794>
1006a8e74:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a8e78:     	ldr	x23, [x23, #0x380]
1006a8e7c:     	ldr	x8, [x23]
1006a8e80:     	add	x8, x8, #0x1
1006a8e84:     	str	x8, [x23]
1006a8e88:     	mov	w24, #0x4d              ; =77
1006a8e8c:     	b	0x1006a8eb8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xaf0>
1006a8e90:     	bl	0x1006a7944 <_module_var_accessor_backend$services$canvas_collaboration$document$valid_id>
1006a8e94:     	cbz	x0, 0x1006aa300 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1f38>
1006a8e98:     	mov	x1, x0
1006a8e9c:     	mov	w24, #0x4d              ; =77
1006a8ea0:     	str	w24, [x22, #0x28]
1006a8ea4:     	mov	x0, x21
1006a8ea8:     	mov	x2, x28
1006a8eac:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006a8eb0:     	mov	x23, x0
1006a8eb4:     	cbz	x0, 0x1006a9c2c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1864>
1006a8eb8:     	str	x28, [sp, #0x68]
1006a8ebc:     	adrp	x9, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a8ec0:     	add	x9, x9, #0xd00
1006a8ec4:     	ldr	x8, [x9]
1006a8ec8:     	ldr	x9, [x9, #0x38]
1006a8ecc:     	str	w24, [x22, #0x28]
1006a8ed0:     	stp	x23, x8, [x29, #-0x80]
1006a8ed4:     	stur	x9, [x29, #-0x70]
1006a8ed8:     	sub	x2, x29, #0x80
1006a8edc:     	mov	x0, x21
1006a8ee0:     	mov	x1, x20
1006a8ee4:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a8ee8:     	ldr	x8, [x23]
1006a8eec:     	subs	x8, x8, #0x1
1006a8ef0:     	str	x8, [x23]
1006a8ef4:     	b.ne	0x1006a8f10 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xb48>
1006a8ef8:     	ldr	x8, [x23, #0x8]
1006a8efc:     	ldr	x8, [x8, #0x30]
1006a8f00:     	mov	x20, x0
1006a8f04:     	mov	x0, x23
1006a8f08:     	blr	x8
1006a8f0c:     	mov	x0, x20
1006a8f10:     	cbz	x0, 0x1006a9880 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x14b8>
1006a8f14:     	ldr	x8, [x0]
1006a8f18:     	subs	x8, x8, #0x1
1006a8f1c:     	str	x8, [x0]
1006a8f20:     	b.ne	0x1006a8f30 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xb68>
1006a8f24:     	ldr	x8, [x0, #0x8]
1006a8f28:     	ldr	x8, [x8, #0x30]
1006a8f2c:     	blr	x8
1006a8f30:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a8f34:     	ldr	x28, [sp, #0x68]
1006a8f38:     	cbz	x0, 0x1006aa1a4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1ddc>
1006a8f3c:     	mov	x20, x0
1006a8f40:     	mov	x0, x21
1006a8f44:     	mov	w1, #0x2                ; =2
1006a8f48:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006a8f4c:     	mov	x23, x0
1006a8f50:     	ldr	x9, [sp, #0x78]
1006a8f54:     	ldr	x8, [x9]
1006a8f58:     	add	x8, x8, #0x1
1006a8f5c:     	str	x8, [x9]
1006a8f60:     	str	x9, [x0, #0x18]
1006a8f64:     	ldr	x8, [x28]
1006a8f68:     	add	x8, x8, #0x1
1006a8f6c:     	str	x8, [x28]
1006a8f70:     	str	x28, [x0, #0x20]
1006a8f74:     	cbz	x19, 0x1006a98dc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1514>
1006a8f78:     	mov	x0, x19
1006a8f7c:     	mov	x1, x23
1006a8f80:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
1006a8f84:     	mov	x28, x0
1006a8f88:     	ldr	x8, [x23]
1006a8f8c:     	subs	x8, x8, #0x1
1006a8f90:     	str	x8, [x23]
1006a8f94:     	b.ne	0x1006a8fa8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xbe0>
1006a8f98:     	ldr	x8, [x23, #0x8]
1006a8f9c:     	ldr	x8, [x8, #0x30]
1006a8fa0:     	mov	x0, x23
1006a8fa4:     	blr	x8
1006a8fa8:     	cmn	w28, #0x1
1006a8fac:     	b.eq	0x1006a9a04 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x163c>
1006a8fb0:     	cmp	w28, #0x0
1006a8fb4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a8fb8:     	ldr	x8, [x8, #0x3a0]
1006a8fbc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a8fc0:     	ldr	x9, [x9, #0x380]
1006a8fc4:     	csel	x8, x8, x9, eq
1006a8fc8:     	adrp	x10, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a8fcc:     	add	x10, x10, #0xd00
1006a8fd0:     	ldr	x9, [x10]
1006a8fd4:     	ldr	x10, [x10, #0x48]
1006a8fd8:     	mov	w11, #0x4e              ; =78
1006a8fdc:     	str	w11, [x22, #0x28]
1006a8fe0:     	stp	x8, x9, [x29, #-0x80]
1006a8fe4:     	stur	x10, [x29, #-0x70]
1006a8fe8:     	sub	x2, x29, #0x80
1006a8fec:     	mov	x0, x21
1006a8ff0:     	mov	x1, x20
1006a8ff4:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a8ff8:     	ldr	x23, [sp, #0x78]
1006a8ffc:     	cbz	x0, 0x1006a9a28 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1660>
1006a9000:     	ldr	x8, [x0]
1006a9004:     	subs	x8, x8, #0x1
1006a9008:     	str	x8, [x0]
1006a900c:     	b.ne	0x1006a901c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xc54>
1006a9010:     	ldr	x8, [x0, #0x8]
1006a9014:     	ldr	x8, [x8, #0x30]
1006a9018:     	blr	x8
1006a901c:     	mov	x0, x21
1006a9020:     	mov	w1, #0x2                ; =2
1006a9024:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006a9028:     	mov	x20, x0
1006a902c:     	ldr	x8, [x23]
1006a9030:     	add	x8, x8, #0x1
1006a9034:     	str	x8, [x23]
1006a9038:     	str	x23, [x0, #0x18]
1006a903c:     	ldr	x28, [sp, #0x68]
1006a9040:     	ldr	x8, [x28]
1006a9044:     	add	x8, x8, #0x1
1006a9048:     	str	x8, [x28]
1006a904c:     	str	x28, [x0, #0x20]
1006a9050:     	mov	w8, #0x4f               ; =79
1006a9054:     	str	w8, [x22, #0x28]
1006a9058:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a905c:     	ldr	x2, [x8, #0xcd0]
1006a9060:     	mov	x0, x21
1006a9064:     	ldr	x1, [sp, #0x80]
1006a9068:     	mov	x3, x20
1006a906c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006a9070:     	ldr	x9, [x20]
1006a9074:     	subs	x9, x9, #0x1
1006a9078:     	str	x9, [x20]
1006a907c:     	b.ne	0x1006a909c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xcd4>
1006a9080:     	mov	x8, x20
1006a9084:     	ldr	x9, [x20, #0x8]
1006a9088:     	ldr	x9, [x9, #0x30]
1006a908c:     	mov	x20, x0
1006a9090:     	mov	x0, x8
1006a9094:     	blr	x9
1006a9098:     	mov	x0, x20
1006a909c:     	cbz	x0, 0x1006a9a54 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x168c>
1006a90a0:     	ldr	x8, [x0]
1006a90a4:     	subs	x8, x8, #0x1
1006a90a8:     	str	x8, [x0]
1006a90ac:     	b.ne	0x1006a90bc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xcf4>
1006a90b0:     	ldr	x8, [x0, #0x8]
1006a90b4:     	ldr	x8, [x8, #0x30]
1006a90b8:     	blr	x8
1006a90bc:     	bl	0x1006a4114 <_module_var_accessor_backend$services$canvas_collaboration$document$require>
1006a90c0:     	cbz	x0, 0x1006aa1c0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1df8>
1006a90c4:     	mov	x20, x0
1006a90c8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a90cc:     	ldr	x1, [x8, #0xd50]
1006a90d0:     	mov	x0, x27
1006a90d4:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1006a90d8:     	cmp	w0, #0x1
1006a90dc:     	b.eq	0x1006a90f4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xd2c>
1006a90e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a90e4:     	ldr	x8, [x8, #0x380]
1006a90e8:     	cmn	w0, #0x1
1006a90ec:     	b.ne	0x1006a9124 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xd5c>
1006a90f0:     	b	0x1006a983c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1474>
1006a90f4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a90f8:     	ldr	x1, [x8, #0xd58]
1006a90fc:     	mov	x0, x27
1006a9100:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1006a9104:     	cmn	w0, #0x1
1006a9108:     	b.eq	0x1006a983c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1474>
1006a910c:     	cmp	w0, #0x1
1006a9110:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a9114:     	ldr	x8, [x8, #0x3a0]
1006a9118:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a911c:     	ldr	x9, [x9, #0x380]
1006a9120:     	csel	x8, x8, x9, eq
1006a9124:     	adrp	x10, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a9128:     	add	x10, x10, #0xd00
1006a912c:     	ldr	x9, [x10]
1006a9130:     	ldr	x10, [x10, #0x60]
1006a9134:     	mov	w11, #0x50              ; =80
1006a9138:     	str	w11, [x22, #0x28]
1006a913c:     	stp	x8, x9, [x29, #-0x80]
1006a9140:     	stur	x10, [x29, #-0x70]
1006a9144:     	sub	x2, x29, #0x80
1006a9148:     	mov	x0, x21
1006a914c:     	mov	x1, x20
1006a9150:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a9154:     	cbz	x0, 0x1006a983c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1474>
1006a9158:     	ldr	x8, [x0]
1006a915c:     	subs	x8, x8, #0x1
1006a9160:     	str	x8, [x0]
1006a9164:     	b.ne	0x1006a9174 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xdac>
1006a9168:     	ldr	x8, [x0, #0x8]
1006a916c:     	ldr	x8, [x8, #0x30]
1006a9170:     	blr	x8
1006a9174:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a9178:     	ldr	x2, [x8, #0xd50]
1006a917c:     	mov	x0, x21
1006a9180:     	mov	x1, x27
1006a9184:     	bl	0x1006a74d4 <_LOOKUP_SUBSCRIPT>
1006a9188:     	cbz	x0, 0x1006a9a74 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x16ac>
1006a918c:     	mov	x20, x0
1006a9190:     	mov	x0, x21
1006a9194:     	mov	w1, #0x2                ; =2
1006a9198:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006a919c:     	mov	x23, x0
1006a91a0:     	str	x20, [x0, #0x18]
1006a91a4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a91a8:     	ldr	x2, [x8, #0xd58]
1006a91ac:     	mov	x0, x21
1006a91b0:     	mov	x1, x27
1006a91b4:     	bl	0x1006a74d4 <_LOOKUP_SUBSCRIPT>
1006a91b8:     	cbz	x0, 0x1006a9a90 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x16c8>
1006a91bc:     	str	x0, [x23, #0x20]
1006a91c0:     	mov	x0, x23
1006a91c4:     	bl	0x1006a7860 <_MAKE_ITERATOR_INFALLIBLE>
1006a91c8:     	mov	x20, x0
1006a91cc:     	ldr	x8, [x23]
1006a91d0:     	subs	x8, x8, #0x1
1006a91d4:     	str	x8, [x23]
1006a91d8:     	b.ne	0x1006a91ec <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xe24>
1006a91dc:     	ldr	x8, [x23, #0x8]
1006a91e0:     	ldr	x8, [x8, #0x30]
1006a91e4:     	mov	x0, x23
1006a91e8:     	blr	x8
1006a91ec:     	ldr	x8, [x20, #0x8]
1006a91f0:     	ldr	x8, [x8, #0xe0]
1006a91f4:     	mov	x0, x20
1006a91f8:     	blr	x8
1006a91fc:     	mov	x19, x0
1006a9200:     	cbz	x0, 0x1006aa1dc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1e14>
1006a9204:     	ldr	x8, [x20, #0x8]
1006a9208:     	ldr	x8, [x8, #0xe0]
1006a920c:     	mov	x0, x20
1006a9210:     	blr	x8
1006a9214:     	ldr	x23, [sp, #0x78]
1006a9218:     	cbz	x0, 0x1006aa1fc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1e34>
1006a921c:     	mov	x24, x0
1006a9220:     	sub	x1, x29, #0xa0
1006a9224:     	mov	x0, x21
1006a9228:     	mov	x2, x20
1006a922c:     	bl	0x1006a4350 <_UNPACK_ITERATOR_CHECK>
1006a9230:     	tbz	w0, #0x0, 0x1006aa214 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1e4c>
1006a9234:     	ldr	x8, [x20]
1006a9238:     	subs	x8, x8, #0x1
1006a923c:     	str	x8, [x20]
1006a9240:     	b.ne	0x1006a9254 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xe8c>
1006a9244:     	ldr	x8, [x20, #0x8]
1006a9248:     	ldr	x8, [x8, #0x30]
1006a924c:     	mov	x0, x20
1006a9250:     	blr	x8
1006a9254:     	ldr	x8, [x19]
1006a9258:     	add	x8, x8, #0x1
1006a925c:     	str	x8, [x19]
1006a9260:     	ldr	x0, [sp, #0x58]
1006a9264:     	cbz	x0, 0x1006a9284 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xebc>
1006a9268:     	ldr	x8, [x0]
1006a926c:     	subs	x8, x8, #0x1
1006a9270:     	str	x8, [x0]
1006a9274:     	b.ne	0x1006a9284 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xebc>
1006a9278:     	ldr	x8, [x0, #0x8]
1006a927c:     	ldr	x8, [x8, #0x30]
1006a9280:     	blr	x8
1006a9284:     	ldr	x8, [x19]
1006a9288:     	subs	x8, x8, #0x1
1006a928c:     	str	x8, [x19]
1006a9290:     	mov	x20, x24
1006a9294:     	b.ne	0x1006a92a8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xee0>
1006a9298:     	ldr	x8, [x19, #0x8]
1006a929c:     	ldr	x8, [x8, #0x30]
1006a92a0:     	mov	x0, x19
1006a92a4:     	blr	x8
1006a92a8:     	ldr	x8, [x20]
1006a92ac:     	add	x8, x8, #0x1
1006a92b0:     	str	x8, [x20]
1006a92b4:     	cbz	x26, 0x1006a92d8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xf10>
1006a92b8:     	ldr	x8, [x26]
1006a92bc:     	subs	x8, x8, #0x1
1006a92c0:     	str	x8, [x26]
1006a92c4:     	b.ne	0x1006a92d8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xf10>
1006a92c8:     	ldr	x8, [x26, #0x8]
1006a92cc:     	ldr	x8, [x8, #0x30]
1006a92d0:     	mov	x0, x26
1006a92d4:     	blr	x8
1006a92d8:     	ldr	x8, [x20]
1006a92dc:     	subs	x8, x8, #0x1
1006a92e0:     	str	x8, [x20]
1006a92e4:     	b.ne	0x1006a92f8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xf30>
1006a92e8:     	ldr	x8, [x20, #0x8]
1006a92ec:     	ldr	x8, [x8, #0x30]
1006a92f0:     	mov	x0, x20
1006a92f4:     	blr	x8
1006a92f8:     	mov	x0, x21
1006a92fc:     	ldr	x1, [sp, #0x70]
1006a9300:     	mov	x2, x23
1006a9304:     	bl	0x1006a74d4 <_LOOKUP_SUBSCRIPT>
1006a9308:     	cbz	x0, 0x1006a985c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1494>
1006a930c:     	mov	x23, x0
1006a9310:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006a9314:     	add	x8, x8, #0xf78
1006a9318:     	ldr	x2, [x8, #0x160]
1006a931c:     	mov	x0, x21
1006a9320:     	mov	x1, x23
1006a9324:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a9328:     	mov	x20, x0
1006a932c:     	ldr	x8, [x23]
1006a9330:     	subs	x8, x8, #0x1
1006a9334:     	str	x8, [x23]
1006a9338:     	b.ne	0x1006a934c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xf84>
1006a933c:     	ldr	x8, [x23, #0x8]
1006a9340:     	ldr	x8, [x8, #0x30]
1006a9344:     	mov	x0, x23
1006a9348:     	blr	x8
1006a934c:     	cbz	x20, 0x1006a985c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1494>
1006a9350:     	mov	w8, #0x52               ; =82
1006a9354:     	str	w8, [x22, #0x28]
1006a9358:     	mov	x0, x21
1006a935c:     	mov	x1, x20
1006a9360:     	mov	x2, x28
1006a9364:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006a9368:     	mov	x26, x0
1006a936c:     	ldr	x8, [x20]
1006a9370:     	subs	x8, x8, #0x1
1006a9374:     	str	x8, [x20]
1006a9378:     	ldr	x23, [sp, #0x78]
1006a937c:     	b.ne	0x1006a9390 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xfc8>
1006a9380:     	ldr	x8, [x20, #0x8]
1006a9384:     	ldr	x8, [x8, #0x30]
1006a9388:     	mov	x0, x20
1006a938c:     	blr	x8
1006a9390:     	cbz	x26, 0x1006a9b08 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1740>
1006a9394:     	ldr	x0, [sp, #0x88]
1006a9398:     	cbz	x0, 0x1006a93b8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xff0>
1006a939c:     	ldr	x8, [x0]
1006a93a0:     	subs	x8, x8, #0x1
1006a93a4:     	str	x8, [x0]
1006a93a8:     	b.ne	0x1006a93b8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0xff0>
1006a93ac:     	ldr	x8, [x0, #0x8]
1006a93b0:     	ldr	x8, [x8, #0x30]
1006a93b4:     	blr	x8
1006a93b8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006a93bc:     	ldr	x0, [x8, #0x938]
1006a93c0:     	ldr	x20, [x0, #0x20]
1006a93c4:     	ldrb	w8, [x20, #0xa]
1006a93c8:     	str	x19, [sp, #0x88]
1006a93cc:     	cbz	w8, 0x1006a9480 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x10b8>
1006a93d0:     	ldr	w8, [x20, #0xc]
1006a93d4:     	cbnz	w8, 0x1006a93ec <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1024>
1006a93d8:     	adrp	x10, 0x1025c9000 <__MergedGlobals+0x9c>
1006a93dc:     	ldr	w8, [x10, #0x720]
1006a93e0:     	add	w9, w8, #0x1
1006a93e4:     	str	w9, [x10, #0x720]
1006a93e8:     	str	w8, [x20, #0xc]
1006a93ec:     	adrp	x10, 0x1025c9000 <__MergedGlobals+0x9c>
1006a93f0:     	ldr	w9, [x10, #0x750]
1006a93f4:     	cmp	w8, w9
1006a93f8:     	b.ne	0x1006a9408 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1040>
1006a93fc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a9400:     	ldr	x0, [x8, #0xac8]
1006a9404:     	b	0x1006a942c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1064>
1006a9408:     	str	w8, [x10, #0x750]
1006a940c:     	adrp	x19, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a9410:     	add	x19, x19, #0xac8
1006a9414:     	ldr	x1, [x19, #0x2a0]
1006a9418:     	ldr	x2, [x1, #0x18]
1006a941c:     	mov	x0, x20
1006a9420:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006a9424:     	str	x0, [x19]
1006a9428:     	ldr	x19, [sp, #0x88]
1006a942c:     	tbnz	x0, #0x3f, 0x1006a949c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x10d4>
1006a9430:     	ldrb	w8, [x20, #0x9]
1006a9434:     	mov	w9, #0x1                ; =1
1006a9438:     	lsl	x8, x9, x8
1006a943c:     	add	x8, x20, x8
1006a9440:     	add	x23, x8, #0x20
1006a9444:     	add	x8, x23, x0, lsl #4
1006a9448:     	ldr	x1, [x8, #0x8]
1006a944c:     	cbnz	x1, 0x1006a94bc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x10f4>
1006a9450:     	adrp	x19, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a9454:     	add	x19, x19, #0xac8
1006a9458:     	ldr	x1, [x19, #0x2a0]
1006a945c:     	ldr	x2, [x1, #0x18]
1006a9460:     	mov	x0, x20
1006a9464:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006a9468:     	str	x0, [x19]
1006a946c:     	ldr	x19, [sp, #0x88]
1006a9470:     	tbnz	x0, #0x3f, 0x1006a949c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x10d4>
1006a9474:     	add	x8, x23, x0, lsl #4
1006a9478:     	ldr	x1, [x8, #0x8]
1006a947c:     	b	0x1006a9490 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x10c8>
1006a9480:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a9484:     	ldr	x1, [x8, #0xd68]
1006a9488:     	bl	0x1006a0e98 <_GET_STRING_DICT_VALUE>
1006a948c:     	mov	x1, x0
1006a9490:     	ldr	x28, [sp, #0x68]
1006a9494:     	ldr	x19, [sp, #0x88]
1006a9498:     	cbnz	x1, 0x1006a94bc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x10f4>
1006a949c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006a94a0:     	add	x8, x8, #0x390
1006a94a4:     	ldr	x0, [x8]
1006a94a8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a94ac:     	ldr	x1, [x8, #0xd68]
1006a94b0:     	bl	0x1006a0e98 <_GET_STRING_DICT_VALUE>
1006a94b4:     	mov	x1, x0
1006a94b8:     	cbz	x0, 0x1006aa2d4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1f0c>
1006a94bc:     	mov	w8, #0x53               ; =83
1006a94c0:     	str	w8, [x22, #0x28]
1006a94c4:     	stp	x19, x24, [x29, #-0x80]
1006a94c8:     	mov	x20, x24
1006a94cc:     	mov	x24, x26
1006a94d0:     	stur	x26, [x29, #-0x70]
1006a94d4:     	sub	x2, x29, #0x80
1006a94d8:     	mov	x0, x21
1006a94dc:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006a94e0:     	cbz	x0, 0x1006a9b34 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x176c>
1006a94e4:     	mov	x26, x0
1006a94e8:     	ldr	x8, [x20]
1006a94ec:     	subs	x8, x8, #0x1
1006a94f0:     	str	x8, [x20]
1006a94f4:     	ldr	x23, [sp, #0x78]
1006a94f8:     	b.ne	0x1006a950c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1144>
1006a94fc:     	ldr	x8, [x20, #0x8]
1006a9500:     	ldr	x8, [x8, #0x30]
1006a9504:     	mov	x0, x20
1006a9508:     	blr	x8
1006a950c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a9510:     	ldr	x8, [x8, #0x388]
1006a9514:     	cmp	x26, x8
1006a9518:     	b.eq	0x1006a95b0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x11e8>
1006a951c:     	bl	0x1006aa368 <_module_var_accessor_backend$services$canvas_collaboration$document$copy>
1006a9520:     	cbz	x0, 0x1006aa318 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1f50>
1006a9524:     	mov	x1, x0
1006a9528:     	mov	w8, #0x57               ; =87
1006a952c:     	str	w8, [x22, #0x28]
1006a9530:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a9534:     	ldr	x2, [x8, #0xd18]
1006a9538:     	mov	x0, x21
1006a953c:     	mov	x3, x26
1006a9540:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006a9544:     	cbz	x0, 0x1006a9c80 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x18b8>
1006a9548:     	mov	x20, x0
1006a954c:     	mov	x19, x26
1006a9550:     	mov	x0, x21
1006a9554:     	ldr	x1, [sp, #0x70]
1006a9558:     	mov	x2, x23
1006a955c:     	bl	0x1006a74d4 <_LOOKUP_SUBSCRIPT>
1006a9560:     	cbz	x0, 0x1006a9cb4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x18ec>
1006a9564:     	mov	x26, x0
1006a9568:     	mov	x0, x21
1006a956c:     	mov	x1, x26
1006a9570:     	ldr	x2, [sp, #0x68]
1006a9574:     	mov	x3, x20
1006a9578:     	bl	0x1006aa48c <_SET_SUBSCRIPT>
1006a957c:     	mov	x23, x0
1006a9580:     	ldr	x8, [x26]
1006a9584:     	subs	x8, x8, #0x1
1006a9588:     	str	x8, [x26]
1006a958c:     	b.eq	0x1006a9678 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x12b0>
1006a9590:     	ldr	x8, [x20]
1006a9594:     	subs	x8, x8, #0x1
1006a9598:     	str	x8, [x20]
1006a959c:     	b.eq	0x1006a9698 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x12d0>
1006a95a0:     	mov	x26, x19
1006a95a4:     	ldr	x19, [sp, #0x88]
1006a95a8:     	tbnz	w23, #0x0, 0x1006a96b4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x12ec>
1006a95ac:     	b	0x1006a9d0c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1944>
1006a95b0:     	mov	x0, x21
1006a95b4:     	ldr	x1, [sp, #0x70]
1006a95b8:     	mov	x2, x23
1006a95bc:     	bl	0x1006a74d4 <_LOOKUP_SUBSCRIPT>
1006a95c0:     	cbz	x0, 0x1006a9c50 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1888>
1006a95c4:     	mov	x23, x0
1006a95c8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a95cc:     	ldr	x2, [x8, #0xd70]
1006a95d0:     	mov	x0, x21
1006a95d4:     	mov	x1, x23
1006a95d8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006a95dc:     	mov	x20, x0
1006a95e0:     	ldr	x8, [x23]
1006a95e4:     	subs	x8, x8, #0x1
1006a95e8:     	str	x8, [x23]
1006a95ec:     	b.ne	0x1006a9600 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1238>
1006a95f0:     	ldr	x8, [x23, #0x8]
1006a95f4:     	ldr	x8, [x8, #0x30]
1006a95f8:     	mov	x0, x23
1006a95fc:     	blr	x8
1006a9600:     	cbz	x20, 0x1006a9c50 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1888>
1006a9604:     	mov	w8, #0x55               ; =85
1006a9608:     	str	w8, [x22, #0x28]
1006a960c:     	stur	x28, [x29, #-0x80]
1006a9610:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a9614:     	ldr	x8, [x8, #0x388]
1006a9618:     	stur	x8, [x29, #-0x78]
1006a961c:     	sub	x2, x29, #0x80
1006a9620:     	mov	x0, x21
1006a9624:     	mov	x1, x20
1006a9628:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006a962c:     	ldr	x8, [x20]
1006a9630:     	subs	x8, x8, #0x1
1006a9634:     	str	x8, [x20]
1006a9638:     	b.ne	0x1006a9654 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x128c>
1006a963c:     	ldr	x8, [x20, #0x8]
1006a9640:     	ldr	x8, [x8, #0x30]
1006a9644:     	mov	x23, x0
1006a9648:     	mov	x0, x20
1006a964c:     	blr	x8
1006a9650:     	mov	x0, x23
1006a9654:     	cbz	x0, 0x1006a9d94 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x19cc>
1006a9658:     	ldr	x8, [x0]
1006a965c:     	subs	x8, x8, #0x1
1006a9660:     	str	x8, [x0]
1006a9664:     	b.ne	0x1006a96b4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x12ec>
1006a9668:     	ldr	x8, [x0, #0x8]
1006a966c:     	ldr	x8, [x8, #0x30]
1006a9670:     	blr	x8
1006a9674:     	b	0x1006a96b4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x12ec>
1006a9678:     	ldr	x8, [x26, #0x8]
1006a967c:     	ldr	x8, [x8, #0x30]
1006a9680:     	mov	x0, x26
1006a9684:     	blr	x8
1006a9688:     	ldr	x8, [x20]
1006a968c:     	subs	x8, x8, #0x1
1006a9690:     	str	x8, [x20]
1006a9694:     	b.ne	0x1006a95a0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x11d8>
1006a9698:     	ldr	x8, [x20, #0x8]
1006a969c:     	ldr	x8, [x8, #0x30]
1006a96a0:     	mov	x0, x20
1006a96a4:     	blr	x8
1006a96a8:     	mov	x26, x19
1006a96ac:     	ldr	x19, [sp, #0x88]
1006a96b0:     	tbz	w23, #0x0, 0x1006a9d0c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1944>
1006a96b4:     	ldr	x20, [x21, #0x10]
1006a96b8:     	ldr	x8, [x20, #0x28]
1006a96bc:     	add	x8, x8, #0x160
1006a96c0:     	ldar	w8, [x8]
1006a96c4:     	cbnz	w8, 0x1006a96d4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x130c>
1006a96c8:     	add	x8, x20, #0x78
1006a96cc:     	ldar	w8, [x8]
1006a96d0:     	cbz	w8, 0x1006a96e4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x131c>
1006a96d4:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1006a96d8:     	tbz	w0, #0x1f, 0x1006a96e4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x131c>
1006a96dc:     	ldur	x8, [x21, #0x60]
1006a96e0:     	cbnz	x8, 0x1006a9738 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1370>
1006a96e4:     	add	x8, x20, #0x68
1006a96e8:     	ldar	w8, [x8]
1006a96ec:     	ldr	x20, [sp, #0x68]
1006a96f0:     	ldr	x23, [sp, #0x78]
1006a96f4:     	cbz	w8, 0x1006a9704 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x133c>
1006a96f8:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1006a96fc:     	mov	x0, x21
1006a9700:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1006a9704:     	mov	x8, x24
1006a9708:     	ldr	x1, [x21, #0x90]
1006a970c:     	stp	x19, x20, [sp, #0x58]
1006a9710:     	mov	x20, x23
1006a9714:     	mov	x28, x27
1006a9718:     	ldr	x0, [sp, #0x50]
1006a971c:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a9720:     	ldr	x23, [x23, #0x98]
1006a9724:     	cbz	x1, 0x1006a8b28 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x760>
1006a9728:     	str	xzr, [x21, #0x90]
1006a972c:     	mov	x0, x21
1006a9730:     	bl	0x1006a4a98 <_SET_CURRENT_EXCEPTION_TYPE0>
1006a9734:     	ldr	x8, [x21, #0x60]
1006a9738:     	stur	x8, [x29, #-0xa0]
1006a973c:     	ldur	q0, [x21, #0x68]
1006a9740:     	stur	q0, [x29, #-0x98]
1006a9744:     	mov	w1, #0x4a               ; =74
1006a9748:     	stp	xzr, xzr, [x21, #0x60]
1006a974c:     	stur	xzr, [x21, #0x70]
1006a9750:     	b	0x1006a9db8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x19f0>
1006a9754:     	mov	x24, x25
1006a9758:     	mov	x10, #0x0               ; =0
1006a975c:     	mov	x26, #0x0               ; =0
1006a9760:     	mov	x11, #0x0               ; =0
1006a9764:     	mov	x12, #0x0               ; =0
1006a9768:     	mov	x28, #0x0               ; =0
1006a976c:     	mov	x27, #0x0               ; =0
1006a9770:     	ldr	q0, [x21, #0x60]
1006a9774:     	stur	q0, [x29, #-0xa0]
1006a9778:     	ldr	x8, [x21, #0x70]
1006a977c:     	stur	x8, [x29, #-0x90]
1006a9780:     	stp	xzr, xzr, [x21, #0x68]
1006a9784:     	str	xzr, [x21, #0x60]
1006a9788:     	mov	w1, #0x4a               ; =74
1006a978c:     	ldr	x9, [sp, #0x70]
1006a9790:     	b	0x1006a86c4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x2fc>
1006a9794:     	ldr	q0, [x21, #0x60]
1006a9798:     	stur	q0, [x29, #-0xa0]
1006a979c:     	ldr	x8, [x21, #0x70]
1006a97a0:     	stur	x8, [x29, #-0x90]
1006a97a4:     	stp	xzr, xzr, [x21, #0x68]
1006a97a8:     	stur	xzr, [x21, #0x60]
1006a97ac:     	mov	w1, #0x4b               ; =75
1006a97b0:     	b	0x1006a9b80 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x17b8>
1006a97b4:     	ldr	q0, [x21, #0x60]
1006a97b8:     	stur	q0, [x29, #-0xa0]
1006a97bc:     	ldr	x8, [x21, #0x70]
1006a97c0:     	stur	x8, [x29, #-0x90]
1006a97c4:     	stp	xzr, xzr, [x21, #0x68]
1006a97c8:     	stur	xzr, [x21, #0x60]
1006a97cc:     	b	0x1006a9808 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1440>
1006a97d0:     	ldr	q0, [x21, #0x60]
1006a97d4:     	stur	q0, [x29, #-0xa0]
1006a97d8:     	ldr	x8, [x21, #0x70]
1006a97dc:     	stur	x8, [x29, #-0x90]
1006a97e0:     	stp	xzr, xzr, [x21, #0x68]
1006a97e4:     	stur	xzr, [x21, #0x60]
1006a97e8:     	ldr	x8, [x19]
1006a97ec:     	subs	x8, x8, #0x1
1006a97f0:     	str	x8, [x19]
1006a97f4:     	b.ne	0x1006a9808 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1440>
1006a97f8:     	ldr	x8, [x19, #0x8]
1006a97fc:     	ldr	x8, [x8, #0x30]
1006a9800:     	mov	x0, x19
1006a9804:     	blr	x8
1006a9808:     	ldur	q0, [x29, #-0xa0]
1006a980c:     	stur	q0, [x29, #-0xc0]
1006a9810:     	ldur	x8, [x29, #-0x90]
1006a9814:     	stur	x8, [x29, #-0xb0]
1006a9818:     	ldr	x9, [sp, #0x70]
1006a981c:     	ldr	x10, [sp, #0x88]
1006a9820:     	ldr	x0, [sp, #0x50]
1006a9824:     	ldur	q0, [x29, #-0xc0]
1006a9828:     	stur	q0, [x29, #-0xa0]
1006a982c:     	ldur	x8, [x29, #-0xb0]
1006a9830:     	stur	x8, [x29, #-0x90]
1006a9834:     	mov	w1, #0x4c               ; =76
1006a9838:     	b	0x1006a9b8c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x17c4>
1006a983c:     	ldr	q0, [x21, #0x60]
1006a9840:     	stur	q0, [x29, #-0xa0]
1006a9844:     	ldr	x8, [x21, #0x70]
1006a9848:     	stur	x8, [x29, #-0x90]
1006a984c:     	stp	xzr, xzr, [x21, #0x68]
1006a9850:     	stur	xzr, [x21, #0x60]
1006a9854:     	mov	w1, #0x50               ; =80
1006a9858:     	b	0x1006a9b78 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x17b0>
1006a985c:     	ldr	q0, [x21, #0x60]
1006a9860:     	stur	q0, [x29, #-0xa0]
1006a9864:     	ldr	x8, [x21, #0x70]
1006a9868:     	stur	x8, [x29, #-0x90]
1006a986c:     	stp	xzr, xzr, [x21, #0x68]
1006a9870:     	mov	w1, #0x52               ; =82
1006a9874:     	stur	xzr, [x21, #0x60]
1006a9878:     	ldr	x20, [sp, #0x78]
1006a987c:     	b	0x1006a9b28 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1760>
1006a9880:     	ldr	q0, [x21, #0x60]
1006a9884:     	stur	q0, [x29, #-0xa0]
1006a9888:     	ldr	x8, [x21, #0x70]
1006a988c:     	stur	x8, [x29, #-0x90]
1006a9890:     	stp	xzr, xzr, [x21, #0x68]
1006a9894:     	stur	xzr, [x21, #0x60]
1006a9898:     	mov	w1, #0x4d               ; =77
1006a989c:     	b	0x1006a9a20 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1658>
1006a98a0:     	mov	x24, x25
1006a98a4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a98a8:     	ldr	x2, [x8, #0xb08]
1006a98ac:     	sub	x1, x29, #0xa0
1006a98b0:     	mov	x0, x21
1006a98b4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a98b8:     	mov	x10, #0x0               ; =0
1006a98bc:     	mov	x26, #0x0               ; =0
1006a98c0:     	mov	x11, #0x0               ; =0
1006a98c4:     	mov	x12, #0x0               ; =0
1006a98c8:     	mov	x28, #0x0               ; =0
1006a98cc:     	mov	x27, #0x0               ; =0
1006a98d0:     	str	xzr, [sp, #0x80]
1006a98d4:     	mov	x9, #0x0                ; =0
1006a98d8:     	b	0x1006a86c0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x2f8>
1006a98dc:     	ldr	x8, [x23]
1006a98e0:     	subs	x8, x8, #0x1
1006a98e4:     	str	x8, [x23]
1006a98e8:     	b.ne	0x1006a98fc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1534>
1006a98ec:     	ldr	x8, [x23, #0x8]
1006a98f0:     	ldr	x8, [x8, #0x30]
1006a98f4:     	mov	x0, x23
1006a98f8:     	blr	x8
1006a98fc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a9900:     	ldr	x2, [x8, #0xd40]
1006a9904:     	sub	x1, x29, #0xa0
1006a9908:     	mov	x0, x21
1006a990c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006a9910:     	ldur	x8, [x29, #-0xa0]
1006a9914:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a9918:     	ldr	x9, [x9, #0x388]
1006a991c:     	cmp	x8, x9
1006a9920:     	b.eq	0x1006a9940 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1578>
1006a9924:     	cbz	x8, 0x1006a9940 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1578>
1006a9928:     	sub	x8, x29, #0xa0
1006a992c:     	sub	x1, x29, #0xa0
1006a9930:     	orr	x2, x8, #0x8
1006a9934:     	add	x3, x8, #0x10
1006a9938:     	mov	x0, x21
1006a993c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006a9940:     	mov	x10, #0x0               ; =0
1006a9944:     	ldur	x20, [x29, #-0x98]
1006a9948:     	ldr	x23, [x21, #0x140]
1006a994c:     	mov	w1, #0x4e               ; =78
1006a9950:     	cmp	x23, x20
1006a9954:     	str	x10, [sp, #0x58]
1006a9958:     	b.eq	0x1006a9d68 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x19a0>
1006a995c:     	ldr	x9, [sp, #0x70]
1006a9960:     	ldr	x0, [sp, #0x50]
1006a9964:     	cbz	x23, 0x1006a9d7c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x19b4>
1006a9968:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a996c:     	ldr	x8, [x8, #0x388]
1006a9970:     	cmp	x23, x8
1006a9974:     	b.eq	0x1006a9d7c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x19b4>
1006a9978:     	mov	x0, x23
1006a997c:     	mov	x8, x0
1006a9980:     	ldr	x0, [x0, #0x30]
1006a9984:     	cbz	x0, 0x1006a99b0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x15e8>
1006a9988:     	cmp	x0, x20
1006a998c:     	b.ne	0x1006a997c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x15b4>
1006a9990:     	str	xzr, [x8, #0x30]
1006a9994:     	ldr	x8, [x0]
1006a9998:     	subs	x8, x8, #0x1
1006a999c:     	str	x8, [x0]
1006a99a0:     	b.ne	0x1006a99b0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x15e8>
1006a99a4:     	ldr	x8, [x0, #0x8]
1006a99a8:     	ldr	x8, [x8, #0x30]
1006a99ac:     	blr	x8
1006a99b0:     	ldr	x8, [x23]
1006a99b4:     	add	x8, x8, #0x1
1006a99b8:     	str	x8, [x23]
1006a99bc:     	ldr	x0, [x20, #0x30]
1006a99c0:     	str	x23, [x20, #0x30]
1006a99c4:     	cbz	x0, 0x1006a9dd4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1a0c>
1006a99c8:     	ldr	x8, [x0]
1006a99cc:     	subs	x8, x8, #0x1
1006a99d0:     	str	x8, [x0]
1006a99d4:     	ldr	x20, [sp, #0x78]
1006a99d8:     	b.ne	0x1006a99e8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1620>
1006a99dc:     	ldr	x8, [x0, #0x8]
1006a99e0:     	ldr	x8, [x8, #0x30]
1006a99e4:     	blr	x8
1006a99e8:     	mov	x10, #0x0               ; =0
1006a99ec:     	mov	x26, #0x0               ; =0
1006a99f0:     	mov	w1, #0x4e               ; =78
1006a99f4:     	mov	x28, x27
1006a99f8:     	ldr	x8, [sp, #0x68]
1006a99fc:     	stp	xzr, x8, [sp, #0x58]
1006a9a00:     	b	0x1006aa004 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1c3c>
1006a9a04:     	ldr	q0, [x21, #0x60]
1006a9a08:     	stur	q0, [x29, #-0xa0]
1006a9a0c:     	ldr	x8, [x21, #0x70]
1006a9a10:     	stur	x8, [x29, #-0x90]
1006a9a14:     	stp	xzr, xzr, [x21, #0x68]
1006a9a18:     	stur	xzr, [x21, #0x60]
1006a9a1c:     	mov	w1, #0x4e               ; =78
1006a9a20:     	ldr	x20, [sp, #0x78]
1006a9a24:     	b	0x1006a9a48 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1680>
1006a9a28:     	ldr	q0, [x21, #0x60]
1006a9a2c:     	stur	q0, [x29, #-0xa0]
1006a9a30:     	ldr	x8, [x21, #0x70]
1006a9a34:     	stur	x8, [x29, #-0x90]
1006a9a38:     	stp	xzr, xzr, [x21, #0x68]
1006a9a3c:     	stur	xzr, [x21, #0x60]
1006a9a40:     	mov	w1, #0x4e               ; =78
1006a9a44:     	mov	x20, x23
1006a9a48:     	ldr	x8, [sp, #0x68]
1006a9a4c:     	str	x8, [sp, #0x60]
1006a9a50:     	b	0x1006a9b80 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x17b8>
1006a9a54:     	ldr	q0, [x21, #0x60]
1006a9a58:     	stur	q0, [x29, #-0xa0]
1006a9a5c:     	ldr	x8, [x21, #0x70]
1006a9a60:     	stur	x8, [x29, #-0x90]
1006a9a64:     	stp	xzr, xzr, [x21, #0x68]
1006a9a68:     	stur	xzr, [x21, #0x60]
1006a9a6c:     	mov	w1, #0x4f               ; =79
1006a9a70:     	b	0x1006a9b78 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x17b0>
1006a9a74:     	ldr	q0, [x21, #0x60]
1006a9a78:     	stur	q0, [x29, #-0xa0]
1006a9a7c:     	ldr	x8, [x21, #0x70]
1006a9a80:     	stur	x8, [x29, #-0x90]
1006a9a84:     	stp	xzr, xzr, [x21, #0x68]
1006a9a88:     	stur	xzr, [x21, #0x60]
1006a9a8c:     	b	0x1006a9ac8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1700>
1006a9a90:     	ldr	q0, [x21, #0x60]
1006a9a94:     	stur	q0, [x29, #-0xa0]
1006a9a98:     	ldr	x8, [x21, #0x70]
1006a9a9c:     	stur	x8, [x29, #-0x90]
1006a9aa0:     	stp	xzr, xzr, [x21, #0x68]
1006a9aa4:     	stur	xzr, [x21, #0x60]
1006a9aa8:     	ldr	x8, [x23]
1006a9aac:     	subs	x8, x8, #0x1
1006a9ab0:     	str	x8, [x23]
1006a9ab4:     	b.ne	0x1006a9ac8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1700>
1006a9ab8:     	ldr	x8, [x23, #0x8]
1006a9abc:     	ldr	x8, [x8, #0x30]
1006a9ac0:     	mov	x0, x23
1006a9ac4:     	blr	x8
1006a9ac8:     	ldur	q0, [x29, #-0xa0]
1006a9acc:     	stur	q0, [x29, #-0xc0]
1006a9ad0:     	ldur	x8, [x29, #-0x90]
1006a9ad4:     	stur	x8, [x29, #-0xb0]
1006a9ad8:     	ldp	x9, x23, [sp, #0x70]
1006a9adc:     	ldr	x10, [sp, #0x88]
1006a9ae0:     	ldr	x0, [sp, #0x50]
1006a9ae4:     	ldur	q0, [x29, #-0xc0]
1006a9ae8:     	stur	q0, [x29, #-0xa0]
1006a9aec:     	ldur	x8, [x29, #-0xb0]
1006a9af0:     	stur	x8, [x29, #-0x90]
1006a9af4:     	mov	w1, #0x51               ; =81
1006a9af8:     	mov	x20, x23
1006a9afc:     	ldr	x8, [sp, #0x68]
1006a9b00:     	str	x8, [sp, #0x60]
1006a9b04:     	b	0x1006a9b8c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x17c4>
1006a9b08:     	ldr	q0, [x21, #0x60]
1006a9b0c:     	stur	q0, [x29, #-0xa0]
1006a9b10:     	ldr	x8, [x21, #0x70]
1006a9b14:     	stur	x8, [x29, #-0x90]
1006a9b18:     	stp	xzr, xzr, [x21, #0x68]
1006a9b1c:     	mov	w1, #0x52               ; =82
1006a9b20:     	stur	xzr, [x21, #0x60]
1006a9b24:     	mov	x20, x23
1006a9b28:     	stp	x19, x28, [sp, #0x58]
1006a9b2c:     	mov	x26, x24
1006a9b30:     	b	0x1006a9b80 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x17b8>
1006a9b34:     	ldr	q0, [x21, #0x60]
1006a9b38:     	stur	q0, [x29, #-0xa0]
1006a9b3c:     	ldr	x8, [x21, #0x70]
1006a9b40:     	stur	x8, [x29, #-0x90]
1006a9b44:     	stp	xzr, xzr, [x21, #0x68]
1006a9b48:     	mov	w1, #0x53               ; =83
1006a9b4c:     	mov	x26, x20
1006a9b50:     	ldr	x20, [sp, #0x78]
1006a9b54:     	stur	xzr, [x21, #0x60]
1006a9b58:     	b	0x1006a9c78 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x18b0>
1006a9b5c:     	ldr	q0, [x21, #0x60]
1006a9b60:     	stur	q0, [x29, #-0xa0]
1006a9b64:     	ldr	x8, [x21, #0x70]
1006a9b68:     	stur	x8, [x29, #-0x90]
1006a9b6c:     	stp	xzr, xzr, [x21, #0x68]
1006a9b70:     	stur	xzr, [x21, #0x60]
1006a9b74:     	mov	w1, #0x4d               ; =77
1006a9b78:     	mov	x20, x23
1006a9b7c:     	str	x28, [sp, #0x60]
1006a9b80:     	ldr	x9, [sp, #0x70]
1006a9b84:     	ldr	x10, [sp, #0x88]
1006a9b88:     	ldr	x0, [sp, #0x50]
1006a9b8c:     	ldur	q0, [x29, #-0xa0]
1006a9b90:     	str	q0, [sp, #0xc0]
1006a9b94:     	ldur	x8, [x29, #-0x90]
1006a9b98:     	str	x8, [sp, #0xd0]
1006a9b9c:     	stp	xzr, xzr, [x29, #-0x98]
1006a9ba0:     	stur	xzr, [x29, #-0xa0]
1006a9ba4:     	ldr	x8, [x27]
1006a9ba8:     	subs	x8, x8, #0x1
1006a9bac:     	str	x8, [x27]
1006a9bb0:     	b.ne	0x1006a9bdc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1814>
1006a9bb4:     	ldr	x8, [x27, #0x8]
1006a9bb8:     	ldr	x8, [x8, #0x30]
1006a9bbc:     	mov	x19, x10
1006a9bc0:     	mov	x0, x27
1006a9bc4:     	mov	x23, x1
1006a9bc8:     	blr	x8
1006a9bcc:     	mov	x1, x23
1006a9bd0:     	ldr	x0, [sp, #0x50]
1006a9bd4:     	mov	x10, x19
1006a9bd8:     	ldr	x9, [sp, #0x70]
1006a9bdc:     	mov	x24, x25
1006a9be0:     	ldr	x8, [x0]
1006a9be4:     	subs	x8, x8, #0x1
1006a9be8:     	str	x8, [x0]
1006a9bec:     	b.ne	0x1006a9c10 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1848>
1006a9bf0:     	ldr	x8, [x0, #0x8]
1006a9bf4:     	ldr	x8, [x8, #0x30]
1006a9bf8:     	mov	x19, x10
1006a9bfc:     	mov	x23, x1
1006a9c00:     	blr	x8
1006a9c04:     	mov	x1, x23
1006a9c08:     	mov	x10, x19
1006a9c0c:     	ldr	x9, [sp, #0x70]
1006a9c10:     	ldr	q0, [sp, #0xc0]
1006a9c14:     	stur	q0, [x29, #-0xa0]
1006a9c18:     	ldr	x8, [sp, #0xd0]
1006a9c1c:     	stur	x8, [x29, #-0x90]
1006a9c20:     	ldp	x11, x12, [sp, #0x58]
1006a9c24:     	mov	x28, x20
1006a9c28:     	b	0x1006a86c4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x2fc>
1006a9c2c:     	ldr	q0, [x21, #0x60]
1006a9c30:     	stur	q0, [x29, #-0xa0]
1006a9c34:     	ldr	x8, [x21, #0x70]
1006a9c38:     	stur	x8, [x29, #-0x90]
1006a9c3c:     	stp	xzr, xzr, [x21, #0x68]
1006a9c40:     	stur	xzr, [x21, #0x60]
1006a9c44:     	mov	w1, #0x4d               ; =77
1006a9c48:     	ldr	x20, [sp, #0x78]
1006a9c4c:     	b	0x1006a9b7c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x17b4>
1006a9c50:     	ldr	q0, [x21, #0x60]
1006a9c54:     	stur	q0, [x29, #-0xa0]
1006a9c58:     	ldr	x8, [x21, #0x70]
1006a9c5c:     	stur	x8, [x29, #-0x90]
1006a9c60:     	stur	xzr, [x21, #0x70]
1006a9c64:     	mov	w1, #0x55               ; =85
1006a9c68:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a9c6c:     	ldr	x26, [x26, #0x388]
1006a9c70:     	stp	xzr, xzr, [x21, #0x60]
1006a9c74:     	ldr	x20, [sp, #0x78]
1006a9c78:     	str	x28, [sp, #0x60]
1006a9c7c:     	b	0x1006a9dc4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x19fc>
1006a9c80:     	ldr	q0, [x21, #0x60]
1006a9c84:     	stur	q0, [x29, #-0xa0]
1006a9c88:     	ldr	x8, [x21, #0x70]
1006a9c8c:     	stur	x8, [x29, #-0x90]
1006a9c90:     	stp	xzr, xzr, [x21, #0x68]
1006a9c94:     	mov	w1, #0x57               ; =87
1006a9c98:     	stur	xzr, [x21, #0x60]
1006a9c9c:     	mov	x20, x23
1006a9ca0:     	ldr	x8, [sp, #0x68]
1006a9ca4:     	str	x8, [sp, #0x60]
1006a9ca8:     	ldr	x8, [sp, #0x88]
1006a9cac:     	str	x8, [sp, #0x58]
1006a9cb0:     	b	0x1006a9dc8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1a00>
1006a9cb4:     	ldr	q0, [x21, #0x60]
1006a9cb8:     	stur	q0, [x29, #-0xa0]
1006a9cbc:     	ldr	x8, [x21, #0x70]
1006a9cc0:     	stur	x8, [x29, #-0x90]
1006a9cc4:     	stp	xzr, xzr, [x21, #0x68]
1006a9cc8:     	stur	xzr, [x21, #0x60]
1006a9ccc:     	ldr	x8, [x20]
1006a9cd0:     	subs	x8, x8, #0x1
1006a9cd4:     	str	x8, [x20]
1006a9cd8:     	b.ne	0x1006a9cec <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1924>
1006a9cdc:     	ldr	x8, [x20, #0x8]
1006a9ce0:     	ldr	x8, [x8, #0x30]
1006a9ce4:     	mov	x0, x20
1006a9ce8:     	blr	x8
1006a9cec:     	mov	w1, #0x57               ; =87
1006a9cf0:     	mov	x20, x23
1006a9cf4:     	ldp	x10, x9, [sp, #0x68]
1006a9cf8:     	ldr	x8, [sp, #0x88]
1006a9cfc:     	stp	x8, x10, [sp, #0x58]
1006a9d00:     	mov	x10, x24
1006a9d04:     	mov	x26, x19
1006a9d08:     	b	0x1006a9b88 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x17c0>
1006a9d0c:     	ldr	q0, [x21, #0x60]
1006a9d10:     	stur	q0, [x29, #-0xa0]
1006a9d14:     	ldr	x8, [x21, #0x70]
1006a9d18:     	stur	x8, [x29, #-0x90]
1006a9d1c:     	stur	xzr, [x21, #0x70]
1006a9d20:     	mov	w1, #0x57               ; =87
1006a9d24:     	b	0x1006a9db4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x19ec>
1006a9d28:     	mov	x24, x25
1006a9d2c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006a9d30:     	ldr	x2, [x8, #0xd10]
1006a9d34:     	sub	x1, x29, #0xa0
1006a9d38:     	mov	x0, x21
1006a9d3c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006a9d40:     	mov	x10, #0x0               ; =0
1006a9d44:     	mov	x26, #0x0               ; =0
1006a9d48:     	mov	x11, #0x0               ; =0
1006a9d4c:     	mov	x12, #0x0               ; =0
1006a9d50:     	mov	x28, #0x0               ; =0
1006a9d54:     	mov	x27, #0x0               ; =0
1006a9d58:     	str	xzr, [sp, #0x80]
1006a9d5c:     	mov	x9, #0x0                ; =0
1006a9d60:     	mov	w1, #0x48               ; =72
1006a9d64:     	b	0x1006a86c4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x2fc>
1006a9d68:     	ldr	x20, [sp, #0x78]
1006a9d6c:     	ldr	x8, [sp, #0x68]
1006a9d70:     	str	x8, [sp, #0x60]
1006a9d74:     	mov	x26, x10
1006a9d78:     	b	0x1006a9dcc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1a04>
1006a9d7c:     	ldr	x20, [sp, #0x78]
1006a9d80:     	ldr	x8, [sp, #0x68]
1006a9d84:     	str	x8, [sp, #0x60]
1006a9d88:     	ldr	x10, [sp, #0x58]
1006a9d8c:     	mov	x26, x10
1006a9d90:     	b	0x1006a9b8c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x17c4>
1006a9d94:     	ldr	q0, [x21, #0x60]
1006a9d98:     	stur	q0, [x29, #-0xa0]
1006a9d9c:     	ldr	x8, [x21, #0x70]
1006a9da0:     	stur	x8, [x29, #-0x90]
1006a9da4:     	stur	xzr, [x21, #0x70]
1006a9da8:     	mov	w1, #0x55               ; =85
1006a9dac:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006a9db0:     	ldr	x26, [x26, #0x388]
1006a9db4:     	stp	xzr, xzr, [x21, #0x60]
1006a9db8:     	ldr	x20, [sp, #0x78]
1006a9dbc:     	ldr	x8, [sp, #0x68]
1006a9dc0:     	str	x8, [sp, #0x60]
1006a9dc4:     	str	x19, [sp, #0x58]
1006a9dc8:     	mov	x10, x24
1006a9dcc:     	ldr	x9, [sp, #0x70]
1006a9dd0:     	b	0x1006a9b88 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x17c0>
1006a9dd4:     	mov	x10, #0x0               ; =0
1006a9dd8:     	mov	x26, #0x0               ; =0
1006a9ddc:     	mov	w1, #0x4e               ; =78
1006a9de0:     	mov	x28, x27
1006a9de4:     	ldr	x8, [sp, #0x68]
1006a9de8:     	stp	xzr, x8, [sp, #0x58]
1006a9dec:     	ldr	x20, [sp, #0x78]
1006a9df0:     	b	0x1006aa004 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1c3c>
1006a9df4:     	mov	x1, x0
1006a9df8:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1006a9dfc:     	add	x0, x0, #0x9c7
1006a9e00:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1006a9e04:     	mov	x0, x21
1006a9e08:     	bl	0x1006a4238 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006a9e0c:     	tbz	w0, #0x0, 0x1006a9fe4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1c1c>
1006a9e10:     	cbz	x28, 0x1006a9e34 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1a6c>
1006a9e14:     	ldr	x8, [x28]
1006a9e18:     	subs	x8, x8, #0x1
1006a9e1c:     	str	x8, [x28]
1006a9e20:     	b.ne	0x1006a9e34 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1a6c>
1006a9e24:     	ldr	x8, [x28, #0x8]
1006a9e28:     	ldr	x8, [x8, #0x30]
1006a9e2c:     	mov	x0, x28
1006a9e30:     	blr	x8
1006a9e34:     	ldr	x0, [sp, #0x50]
1006a9e38:     	ldr	x8, [x0]
1006a9e3c:     	subs	x8, x8, #0x1
1006a9e40:     	str	x8, [x0]
1006a9e44:     	ldr	x19, [sp, #0x80]
1006a9e48:     	b.ne	0x1006a9e58 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1a90>
1006a9e4c:     	ldr	x8, [x0, #0x8]
1006a9e50:     	ldr	x8, [x8, #0x30]
1006a9e54:     	blr	x8
1006a9e58:     	bl	0x1006aa5b0 <_module_var_accessor_backend$services$canvas_collaboration$document$validate_graph>
1006a9e5c:     	cbz	x0, 0x1006aa340 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1f78>
1006a9e60:     	mov	x1, x0
1006a9e64:     	mov	w8, #0x58               ; =88
1006a9e68:     	str	w8, [x22, #0x28]
1006a9e6c:     	mov	x0, x21
1006a9e70:     	ldr	x23, [sp, #0x70]
1006a9e74:     	mov	x2, x23
1006a9e78:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006a9e7c:     	cbz	x0, 0x1006aa048 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1c80>
1006a9e80:     	mov	x22, x0
1006a9e84:     	ldr	x0, [x21, #0x38]
1006a9e88:     	bl	0x1006a1170 <_popFrameStack>
1006a9e8c:     	ldr	x8, [x23]
1006a9e90:     	subs	x8, x8, #0x1
1006a9e94:     	str	x8, [x23]
1006a9e98:     	b.ne	0x1006a9eac <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1ae4>
1006a9e9c:     	ldr	x8, [x23, #0x8]
1006a9ea0:     	ldr	x8, [x8, #0x30]
1006a9ea4:     	mov	x0, x23
1006a9ea8:     	blr	x8
1006a9eac:     	cbz	x19, 0x1006a9ed0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1b08>
1006a9eb0:     	ldr	x8, [x19]
1006a9eb4:     	subs	x8, x8, #0x1
1006a9eb8:     	str	x8, [x19]
1006a9ebc:     	b.ne	0x1006a9ed0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1b08>
1006a9ec0:     	ldr	x8, [x19, #0x8]
1006a9ec4:     	ldr	x8, [x8, #0x30]
1006a9ec8:     	mov	x0, x19
1006a9ecc:     	blr	x8
1006a9ed0:     	cbz	x28, 0x1006a9ef4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1b2c>
1006a9ed4:     	ldr	x8, [x28]
1006a9ed8:     	subs	x8, x8, #0x1
1006a9edc:     	str	x8, [x28]
1006a9ee0:     	b.ne	0x1006a9ef4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1b2c>
1006a9ee4:     	ldr	x8, [x28, #0x8]
1006a9ee8:     	ldr	x8, [x8, #0x30]
1006a9eec:     	mov	x0, x28
1006a9ef0:     	blr	x8
1006a9ef4:     	cbz	x20, 0x1006a9f18 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1b50>
1006a9ef8:     	ldr	x8, [x20]
1006a9efc:     	subs	x8, x8, #0x1
1006a9f00:     	str	x8, [x20]
1006a9f04:     	b.ne	0x1006a9f18 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1b50>
1006a9f08:     	ldr	x8, [x20, #0x8]
1006a9f0c:     	ldr	x8, [x8, #0x30]
1006a9f10:     	mov	x0, x20
1006a9f14:     	blr	x8
1006a9f18:     	ldr	x0, [sp, #0x60]
1006a9f1c:     	cbz	x0, 0x1006a9f3c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1b74>
1006a9f20:     	ldr	x8, [x0]
1006a9f24:     	subs	x8, x8, #0x1
1006a9f28:     	str	x8, [x0]
1006a9f2c:     	b.ne	0x1006a9f3c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1b74>
1006a9f30:     	ldr	x8, [x0, #0x8]
1006a9f34:     	ldr	x8, [x8, #0x30]
1006a9f38:     	blr	x8
1006a9f3c:     	ldr	x0, [sp, #0x58]
1006a9f40:     	cbz	x0, 0x1006a9f60 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1b98>
1006a9f44:     	ldr	x8, [x0]
1006a9f48:     	subs	x8, x8, #0x1
1006a9f4c:     	str	x8, [x0]
1006a9f50:     	b.ne	0x1006a9f60 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1b98>
1006a9f54:     	ldr	x8, [x0, #0x8]
1006a9f58:     	ldr	x8, [x8, #0x30]
1006a9f5c:     	blr	x8
1006a9f60:     	cbz	x26, 0x1006a9f84 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1bbc>
1006a9f64:     	ldr	x8, [x26]
1006a9f68:     	subs	x8, x8, #0x1
1006a9f6c:     	str	x8, [x26]
1006a9f70:     	b.ne	0x1006a9f84 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1bbc>
1006a9f74:     	ldr	x8, [x26, #0x8]
1006a9f78:     	ldr	x8, [x8, #0x30]
1006a9f7c:     	mov	x0, x26
1006a9f80:     	blr	x8
1006a9f84:     	ldr	x0, [sp, #0x88]
1006a9f88:     	cbz	x0, 0x1006a9fa8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1be0>
1006a9f8c:     	ldr	x8, [x0]
1006a9f90:     	subs	x8, x8, #0x1
1006a9f94:     	str	x8, [x0]
1006a9f98:     	b.ne	0x1006a9fa8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1be0>
1006a9f9c:     	ldr	x8, [x0, #0x8]
1006a9fa0:     	ldr	x8, [x8, #0x30]
1006a9fa4:     	blr	x8
1006a9fa8:     	ldr	x8, [x25]
1006a9fac:     	subs	x8, x8, #0x1
1006a9fb0:     	str	x8, [x25]
1006a9fb4:     	ldr	x19, [sp, #0x98]
1006a9fb8:     	b.ne	0x1006a9fcc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1c04>
1006a9fbc:     	ldr	x8, [x25, #0x8]
1006a9fc0:     	ldr	x8, [x8, #0x30]
1006a9fc4:     	mov	x0, x25
1006a9fc8:     	blr	x8
1006a9fcc:     	ldr	x8, [x19]
1006a9fd0:     	subs	x8, x8, #0x1
1006a9fd4:     	str	x8, [x19]
1006a9fd8:     	mov	x0, x22
1006a9fdc:     	b.ne	0x1006a8a5c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x694>
1006a9fe0:     	b	0x1006a8a44 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x67c>
1006a9fe4:     	ldr	q0, [x21, #0x60]
1006a9fe8:     	stur	q0, [x29, #-0xa0]
1006a9fec:     	ldr	x8, [x21, #0x70]
1006a9ff0:     	stur	x8, [x29, #-0x90]
1006a9ff4:     	stp	xzr, xzr, [x21, #0x68]
1006a9ff8:     	stur	xzr, [x21, #0x60]
1006a9ffc:     	mov	w1, #0x4a               ; =74
1006aa000:     	ldr	x10, [sp, #0x88]
1006aa004:     	ldr	x0, [sp, #0x50]
1006aa008:     	ldur	q0, [x29, #-0xa0]
1006aa00c:     	str	q0, [sp, #0xc0]
1006aa010:     	ldur	x8, [x29, #-0x90]
1006aa014:     	str	x8, [sp, #0xd0]
1006aa018:     	stp	xzr, xzr, [x29, #-0x98]
1006aa01c:     	stur	xzr, [x29, #-0xa0]
1006aa020:     	ldr	x9, [sp, #0x70]
1006aa024:     	cbz	x28, 0x1006aa040 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1c78>
1006aa028:     	mov	x27, x28
1006aa02c:     	ldr	x8, [x28]
1006aa030:     	subs	x8, x8, #0x1
1006aa034:     	str	x8, [x28]
1006aa038:     	b.ne	0x1006a9bdc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1814>
1006aa03c:     	b	0x1006a9bb4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x17ec>
1006aa040:     	mov	x27, #0x0               ; =0
1006aa044:     	b	0x1006a9bdc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1814>
1006aa048:     	mov	x24, x25
1006aa04c:     	ldr	q0, [x21, #0x60]
1006aa050:     	stur	q0, [x29, #-0xa0]
1006aa054:     	ldr	x8, [x21, #0x70]
1006aa058:     	stur	x8, [x29, #-0x90]
1006aa05c:     	stp	xzr, xzr, [x21, #0x68]
1006aa060:     	stur	xzr, [x21, #0x60]
1006aa064:     	mov	w1, #0x58               ; =88
1006aa068:     	mov	x27, x28
1006aa06c:     	mov	x9, x23
1006aa070:     	ldr	x10, [sp, #0x88]
1006aa074:     	b	0x1006a9c20 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1858>
1006aa078:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006aa07c:     	ldr	x2, [x8, #0xb08]
1006aa080:     	sub	x1, x29, #0xa0
1006aa084:     	mov	x0, x21
1006aa088:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006aa08c:     	b	0x1006a97ac <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x13e4>
1006aa090:     	add	x0, x21, #0x60
1006aa094:     	sub	x1, x29, #0xa0
1006aa098:     	sub	x3, x29, #0x80
1006aa09c:     	mov	x2, x21
1006aa0a0:     	bl	0x1024950d4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes.cold.4>
1006aa0a4:     	b	0x1006aa0bc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1cf4>
1006aa0a8:     	add	x0, x21, #0x60
1006aa0ac:     	sub	x1, x29, #0xa0
1006aa0b0:     	sub	x3, x29, #0x80
1006aa0b4:     	mov	x2, x21
1006aa0b8:     	bl	0x102495068 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes.cold.3>
1006aa0bc:     	ldur	x28, [x29, #-0x80]
1006aa0c0:     	ldur	q0, [x29, #-0xa0]
1006aa0c4:     	stur	q0, [x29, #-0x80]
1006aa0c8:     	ldur	x8, [x29, #-0x90]
1006aa0cc:     	stur	x8, [x29, #-0x70]
1006aa0d0:     	stp	xzr, xzr, [x29, #-0x98]
1006aa0d4:     	stur	xzr, [x29, #-0xa0]
1006aa0d8:     	ldr	x8, [x24]
1006aa0dc:     	subs	x8, x8, #0x1
1006aa0e0:     	str	x8, [x24]
1006aa0e4:     	ldr	x9, [sp, #0x70]
1006aa0e8:     	ldr	x10, [sp, #0x88]
1006aa0ec:     	ldr	x0, [sp, #0x50]
1006aa0f0:     	b.ne	0x1006aa110 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1d48>
1006aa0f4:     	ldr	x8, [x24, #0x8]
1006aa0f8:     	ldr	x8, [x8, #0x30]
1006aa0fc:     	mov	x0, x24
1006aa100:     	blr	x8
1006aa104:     	ldr	x0, [sp, #0x50]
1006aa108:     	ldr	x10, [sp, #0x88]
1006aa10c:     	ldr	x9, [sp, #0x70]
1006aa110:     	ldur	q0, [x29, #-0x80]
1006aa114:     	stur	q0, [x29, #-0xc0]
1006aa118:     	ldur	x8, [x29, #-0x70]
1006aa11c:     	stur	x8, [x29, #-0xb0]
1006aa120:     	stp	xzr, xzr, [x29, #-0x98]
1006aa124:     	stur	xzr, [x29, #-0xa0]
1006aa128:     	cbz	x23, 0x1006aa158 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1d90>
1006aa12c:     	ldr	x8, [x23]
1006aa130:     	subs	x8, x8, #0x1
1006aa134:     	str	x8, [x23]
1006aa138:     	b.ne	0x1006aa158 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1d90>
1006aa13c:     	ldr	x8, [x23, #0x8]
1006aa140:     	ldr	x8, [x8, #0x30]
1006aa144:     	mov	x0, x23
1006aa148:     	blr	x8
1006aa14c:     	ldr	x0, [sp, #0x50]
1006aa150:     	ldr	x10, [sp, #0x88]
1006aa154:     	ldr	x9, [sp, #0x70]
1006aa158:     	cbz	x28, 0x1006a9824 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x145c>
1006aa15c:     	ldr	x8, [x28]
1006aa160:     	subs	x8, x8, #0x1
1006aa164:     	str	x8, [x28]
1006aa168:     	b.ne	0x1006a9824 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x145c>
1006aa16c:     	ldr	x8, [x28, #0x8]
1006aa170:     	ldr	x8, [x8, #0x30]
1006aa174:     	mov	x0, x28
1006aa178:     	blr	x8
1006aa17c:     	ldr	x0, [sp, #0x50]
1006aa180:     	ldr	x10, [sp, #0x88]
1006aa184:     	ldr	x9, [sp, #0x70]
1006aa188:     	b	0x1006a9824 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x145c>
1006aa18c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006aa190:     	ldr	x2, [x8, #0xb08]
1006aa194:     	sub	x1, x29, #0xa0
1006aa198:     	mov	x0, x21
1006aa19c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006aa1a0:     	b	0x1006a9b74 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x17ac>
1006aa1a4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006aa1a8:     	ldr	x2, [x8, #0xb08]
1006aa1ac:     	sub	x1, x29, #0xa0
1006aa1b0:     	mov	x0, x21
1006aa1b4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006aa1b8:     	mov	w1, #0x4e               ; =78
1006aa1bc:     	b	0x1006a9c48 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1880>
1006aa1c0:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006aa1c4:     	ldr	x2, [x8, #0xb08]
1006aa1c8:     	sub	x1, x29, #0xa0
1006aa1cc:     	mov	x0, x21
1006aa1d0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006aa1d4:     	mov	w1, #0x50               ; =80
1006aa1d8:     	b	0x1006a9b78 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x17b0>
1006aa1dc:     	add	x0, x21, #0x60
1006aa1e0:     	sub	x1, x29, #0xa0
1006aa1e4:     	sub	x3, x29, #0x80
1006aa1e8:     	mov	x2, x21
1006aa1ec:     	bl	0x102494ffc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes.cold.2>
1006aa1f0:     	ldur	x24, [x29, #-0x80]
1006aa1f4:     	ldr	x23, [sp, #0x78]
1006aa1f8:     	b	0x1006aa214 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1e4c>
1006aa1fc:     	add	x0, x21, #0x60
1006aa200:     	sub	x1, x29, #0xa0
1006aa204:     	sub	x3, x29, #0x80
1006aa208:     	mov	x2, x21
1006aa20c:     	bl	0x102494f90 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes.cold.1>
1006aa210:     	ldur	x24, [x29, #-0x80]
1006aa214:     	ldur	q0, [x29, #-0xa0]
1006aa218:     	stur	q0, [x29, #-0x80]
1006aa21c:     	ldur	x8, [x29, #-0x90]
1006aa220:     	stur	x8, [x29, #-0x70]
1006aa224:     	stp	xzr, xzr, [x29, #-0x98]
1006aa228:     	stur	xzr, [x29, #-0xa0]
1006aa22c:     	ldr	x8, [x20]
1006aa230:     	subs	x8, x8, #0x1
1006aa234:     	str	x8, [x20]
1006aa238:     	b.ne	0x1006aa24c <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1e84>
1006aa23c:     	ldr	x8, [x20, #0x8]
1006aa240:     	ldr	x8, [x8, #0x30]
1006aa244:     	mov	x0, x20
1006aa248:     	blr	x8
1006aa24c:     	ldur	q0, [x29, #-0x80]
1006aa250:     	stur	q0, [x29, #-0xc0]
1006aa254:     	ldur	x8, [x29, #-0x70]
1006aa258:     	stur	x8, [x29, #-0xb0]
1006aa25c:     	stp	xzr, xzr, [x29, #-0x98]
1006aa260:     	stur	xzr, [x29, #-0xa0]
1006aa264:     	ldr	x9, [sp, #0x70]
1006aa268:     	ldr	x10, [sp, #0x88]
1006aa26c:     	ldr	x0, [sp, #0x50]
1006aa270:     	cbz	x19, 0x1006aa2a0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1ed8>
1006aa274:     	ldr	x8, [x19]
1006aa278:     	subs	x8, x8, #0x1
1006aa27c:     	str	x8, [x19]
1006aa280:     	b.ne	0x1006aa2a0 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1ed8>
1006aa284:     	ldr	x8, [x19, #0x8]
1006aa288:     	ldr	x8, [x8, #0x30]
1006aa28c:     	mov	x0, x19
1006aa290:     	blr	x8
1006aa294:     	ldr	x0, [sp, #0x50]
1006aa298:     	ldr	x10, [sp, #0x88]
1006aa29c:     	ldr	x9, [sp, #0x70]
1006aa2a0:     	cbz	x24, 0x1006a9ae4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x171c>
1006aa2a4:     	ldr	x8, [x24]
1006aa2a8:     	subs	x8, x8, #0x1
1006aa2ac:     	str	x8, [x24]
1006aa2b0:     	b.ne	0x1006a9ae4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x171c>
1006aa2b4:     	ldr	x8, [x24, #0x8]
1006aa2b8:     	ldr	x8, [x8, #0x30]
1006aa2bc:     	mov	x0, x24
1006aa2c0:     	blr	x8
1006aa2c4:     	ldr	x0, [sp, #0x50]
1006aa2c8:     	ldr	x10, [sp, #0x88]
1006aa2cc:     	ldr	x9, [sp, #0x70]
1006aa2d0:     	b	0x1006a9ae4 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x171c>
1006aa2d4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006aa2d8:     	ldr	x2, [x8, #0xd68]
1006aa2dc:     	sub	x1, x29, #0xa0
1006aa2e0:     	mov	x0, x21
1006aa2e4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006aa2e8:     	mov	w1, #0x53               ; =83
1006aa2ec:     	ldr	x20, [sp, #0x78]
1006aa2f0:     	stp	x19, x28, [sp, #0x58]
1006aa2f4:     	mov	x10, x26
1006aa2f8:     	mov	x26, x24
1006aa2fc:     	b	0x1006a9dcc <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1a04>
1006aa300:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006aa304:     	ldr	x2, [x8, #0xc70]
1006aa308:     	sub	x1, x29, #0xa0
1006aa30c:     	mov	x0, x21
1006aa310:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006aa314:     	b	0x1006a9c44 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x187c>
1006aa318:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006aa31c:     	ldr	x2, [x8, #0xd10]
1006aa320:     	sub	x1, x29, #0xa0
1006aa324:     	mov	x0, x21
1006aa328:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006aa32c:     	mov	w1, #0x57               ; =87
1006aa330:     	mov	x20, x23
1006aa334:     	str	x28, [sp, #0x60]
1006aa338:     	b	0x1006a9ca8 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x18e0>
1006aa33c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1006aa340:     	mov	x24, x25
1006aa344:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006aa348:     	ldr	x2, [x8, #0xd78]
1006aa34c:     	sub	x1, x29, #0xa0
1006aa350:     	mov	x0, x21
1006aa354:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006aa358:     	mov	w1, #0x58               ; =88
1006aa35c:     	mov	x27, x28
1006aa360:     	ldr	x9, [sp, #0x70]
1006aa364:     	b	0x1006aa070 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1ca8>

00000001006aa6d4 <_impl_backend$services$canvas_collaboration$document$$$function__6_asset_ids>:
1006aa6d4:     	sub	sp, sp, #0x30
1006aa6d8:     	stp	x20, x19, [sp, #0x10]
1006aa6dc:     	stp	x29, x30, [sp, #0x20]
1006aa6e0:     	add	x29, sp, #0x20
1006aa6e4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006aa6e8:     	ldr	x8, [x8, #0x10]
1006aa6ec:     	ldr	x8, [x8]
1006aa6f0:     	str	x8, [sp, #0x8]
1006aa6f4:     	ldr	x0, [x2]
1006aa6f8:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1006aa6fc:     	mov	x19, x0
1006aa700:     	str	x0, [sp]
1006aa704:     	ldr	x8, [x0]
1006aa708:     	add	x8, x8, #0x1
1006aa70c:     	str	x8, [x0]
1006aa710:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006aa714:     	ldr	x1, [x8, #0x930]
1006aa718:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006aa71c:     	add	x8, x8, #0xa10
1006aa720:     	ldr	x2, [x8, #0x390]
1006aa724:     	ldr	x4, [x8]
1006aa728:     	adrp	x0, 0x1006aa000 <_impl_backend$services$canvas_collaboration$document$$$function__5_apply_changes+0x1c38>
1006aa72c:     	add	x0, x0, #0x79c
1006aa730:     	mov	x5, sp
1006aa734:     	mov	x3, #0x0                ; =0
1006aa738:     	mov	w6, #0x1                ; =1
1006aa73c:     	mov	w7, #0x4b0              ; =1200
1006aa740:     	bl	0x102405f44 <_Nuitka_Generator_New>
1006aa744:     	ldr	x9, [x19]
1006aa748:     	subs	x9, x9, #0x1
1006aa74c:     	str	x9, [x19]
1006aa750:     	b.ne	0x1006aa770 <_impl_backend$services$canvas_collaboration$document$$$function__6_asset_ids+0x9c>
1006aa754:     	mov	x8, x19
1006aa758:     	ldr	x9, [x19, #0x8]
1006aa75c:     	ldr	x9, [x9, #0x30]
1006aa760:     	mov	x19, x0
1006aa764:     	mov	x0, x8
1006aa768:     	blr	x9
1006aa76c:     	mov	x0, x19
1006aa770:     	ldr	x8, [sp, #0x8]
1006aa774:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006aa778:     	ldr	x9, [x9, #0x10]
1006aa77c:     	ldr	x9, [x9]
1006aa780:     	cmp	x9, x8
1006aa784:     	b.ne	0x1006aa798 <_impl_backend$services$canvas_collaboration$document$$$function__6_asset_ids+0xc4>
1006aa788:     	ldp	x29, x30, [sp, #0x20]
1006aa78c:     	ldp	x20, x19, [sp, #0x10]
1006aa790:     	add	sp, sp, #0x30
1006aa794:     	ret
1006aa798:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

