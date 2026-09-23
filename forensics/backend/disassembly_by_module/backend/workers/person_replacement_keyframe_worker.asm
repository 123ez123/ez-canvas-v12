; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.workers.person_replacement_keyframe_worker
; NOT original source code.

0000000100ed14a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number>:
100ed14a0:     	sub	sp, sp, #0x100
100ed14a4:     	stp	x28, x27, [sp, #0xa0]
100ed14a8:     	stp	x26, x25, [sp, #0xb0]
100ed14ac:     	stp	x24, x23, [sp, #0xc0]
100ed14b0:     	stp	x22, x21, [sp, #0xd0]
100ed14b4:     	stp	x20, x19, [sp, #0xe0]
100ed14b8:     	stp	x29, x30, [sp, #0xf0]
100ed14bc:     	add	x29, sp, #0xf0
100ed14c0:     	mov	x21, x0
100ed14c4:     	ldp	x20, x19, [x2]
100ed14c8:     	stp	xzr, xzr, [x29, #-0x70]
100ed14cc:     	stur	xzr, [x29, #-0x60]
100ed14d0:     	adrp	x25, 0x102626000 <__MergedGlobals.72+0x140>
100ed14d4:     	ldr	x23, [x25, #0xe10]
100ed14d8:     	cbz	x23, 0x100ed1518 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x78>
100ed14dc:     	ldr	x8, [x23]
100ed14e0:     	cmp	x8, #0x2
100ed14e4:     	b.lt	0x100ed14f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x54>
100ed14e8:     	sub	x8, x8, #0x1
100ed14ec:     	str	x8, [x23]
100ed14f0:     	b	0x100ed1518 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x78>
100ed14f4:     	ldr	x9, [x23, #0x10]
100ed14f8:     	cbz	x9, 0x100ed1540 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0xa0>
100ed14fc:     	subs	x8, x8, #0x1
100ed1500:     	str	x8, [x23]
100ed1504:     	b.ne	0x100ed1518 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x78>
100ed1508:     	ldr	x8, [x23, #0x8]
100ed150c:     	ldr	x8, [x8, #0x30]
100ed1510:     	mov	x0, x23
100ed1514:     	blr	x8
100ed1518:     	adrp	x22, 0x102626000 <__MergedGlobals.72+0x140>
100ed151c:     	add	x22, x22, #0xdd8
100ed1520:     	ldr	x1, [x22]
100ed1524:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ed1528:     	ldr	x2, [x8, #0xe70]
100ed152c:     	mov	x0, x21
100ed1530:     	mov	w3, #0x18               ; =24
100ed1534:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ed1538:     	mov	x23, x0
100ed153c:     	str	x0, [x22, #0x38]
100ed1540:     	ldr	x9, [x21, #0x38]
100ed1544:     	add	x10, x23, #0x58
100ed1548:     	ldr	x8, [x9, #0x8]
100ed154c:     	str	x8, [x23, #0x88]
100ed1550:     	str	x10, [x9, #0x8]
100ed1554:     	cbz	x8, 0x100ed15a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x100>
100ed1558:     	ldrb	w9, [x8, #0x45]
100ed155c:     	cmp	w9, #0x1
100ed1560:     	b.eq	0x100ed1580 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0xe0>
100ed1564:     	ldr	x9, [x8, #0x38]
100ed1568:     	ldr	x10, [x8, #0x20]
100ed156c:     	ldrsw	x11, [x10, #0xa8]
100ed1570:     	add	x10, x10, x11, lsl #1
100ed1574:     	add	x10, x10, #0xb8
100ed1578:     	cmp	x9, x10
100ed157c:     	b.lo	0x100ed15a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x100>
100ed1580:     	ldr	x9, [x23, #0x80]
100ed1584:     	cbz	x9, 0x100ed15a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x100>
100ed1588:     	ldr	x8, [x8, #0x28]
100ed158c:     	str	x8, [x9, #0x10]
100ed1590:     	cbz	x8, 0x100ed15a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x100>
100ed1594:     	ldr	x9, [x8]
100ed1598:     	add	x9, x9, #0x1
100ed159c:     	str	x9, [x8]
100ed15a0:     	str	wzr, [x23, #0x40]
100ed15a4:     	ldr	x8, [x23]
100ed15a8:     	add	x8, x8, #0x1
100ed15ac:     	str	x8, [x23]
100ed15b0:     	mov	x0, x20
100ed15b4:     	bl	0x1024104d0 <_TO_FLOAT>
100ed15b8:     	mov	x22, x0
100ed15bc:     	cbz	x0, 0x100ed1654 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x1b4>
100ed15c0:     	bl	0x100ed1efc <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$math>
100ed15c4:     	cbz	x0, 0x100ed1a18 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x578>
100ed15c8:     	mov	x1, x0
100ed15cc:     	mov	w8, #0xf                ; =15
100ed15d0:     	str	w8, [x23, #0x28]
100ed15d4:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed15d8:     	ldr	x2, [x8, #0xeb0]
100ed15dc:     	mov	x0, x21
100ed15e0:     	mov	x3, x22
100ed15e4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100ed15e8:     	cbz	x0, 0x100ed18d0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x430>
100ed15ec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed15f0:     	ldr	x8, [x8, #0x3a0]
100ed15f4:     	cmp	x0, x8
100ed15f8:     	b.eq	0x100ed18a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x408>
100ed15fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed1600:     	ldr	x8, [x8, #0x380]
100ed1604:     	mov	w24, #0x1               ; =1
100ed1608:     	cmp	x0, x8
100ed160c:     	b.eq	0x100ed18ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x40c>
100ed1610:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed1614:     	ldr	x8, [x8, #0x388]
100ed1618:     	cmp	x0, x8
100ed161c:     	b.eq	0x100ed18ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x40c>
100ed1620:     	ldr	x8, [x0, #0x8]
100ed1624:     	ldr	x9, [x8, #0x60]
100ed1628:     	cbz	x9, 0x100ed1790 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x2f0>
100ed162c:     	ldr	x9, [x9, #0x48]
100ed1630:     	cbz	x9, 0x100ed1790 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x2f0>
100ed1634:     	mov	x26, x0
100ed1638:     	blr	x9
100ed163c:     	sxtw	x8, w0
100ed1640:     	cmp	x8, #0x0
100ed1644:     	b.le	0x100ed185c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x3bc>
100ed1648:     	mov	w24, #0x0               ; =0
100ed164c:     	mov	x0, x26
100ed1650:     	b	0x100ed18ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x40c>
100ed1654:     	mov	x27, x21
100ed1658:     	ldr	q0, [x27, #0x60]!
100ed165c:     	stur	q0, [x29, #-0x70]
100ed1660:     	ldr	x8, [x27, #0x10]
100ed1664:     	stp	xzr, xzr, [x27]
100ed1668:     	str	xzr, [x27, #0x10]
100ed166c:     	str	x8, [sp, #0x70]
100ed1670:     	ldur	q0, [x29, #-0x70]
100ed1674:     	str	q0, [sp, #0x60]
100ed1678:     	stp	xzr, xzr, [x29, #-0x68]
100ed167c:     	stur	xzr, [x29, #-0x70]
100ed1680:     	ldr	x26, [x27, #0xe0]
100ed1684:     	cbz	x26, 0x100ed1694 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x1f4>
100ed1688:     	ldr	x8, [x26]
100ed168c:     	add	x8, x8, #0x1
100ed1690:     	str	x8, [x26]
100ed1694:     	ldr	x24, [sp, #0x70]
100ed1698:     	mov	x0, x23
100ed169c:     	mov	w1, #0xc                ; =12
100ed16a0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ed16a4:     	cbz	x24, 0x100ed16cc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x22c>
100ed16a8:     	str	x24, [x0, #0x10]
100ed16ac:     	ldr	x8, [x24]
100ed16b0:     	cbnz	x8, 0x100ed16cc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x22c>
100ed16b4:     	ldr	x8, [x24, #0x8]
100ed16b8:     	ldr	x8, [x8, #0x30]
100ed16bc:     	mov	x28, x0
100ed16c0:     	mov	x0, x24
100ed16c4:     	blr	x8
100ed16c8:     	mov	x0, x28
100ed16cc:     	str	x0, [sp, #0x70]
100ed16d0:     	add	x1, sp, #0x60
100ed16d4:     	mov	x0, x21
100ed16d8:     	bl	0x100ed1c88 <_PUBLISH_CURRENT_EXCEPTION>
100ed16dc:     	ldr	x8, [x21, #0x140]
100ed16e0:     	ldr	x1, [x8, #0x8]
100ed16e4:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed16e8:     	ldr	x2, [x8, #0xea0]
100ed16ec:     	mov	x0, x21
100ed16f0:     	bl	0x100ed1dc8 <_EXCEPTION_MATCH_BOOL>
100ed16f4:     	cbz	w0, 0x100ed1720 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x280>
100ed16f8:     	cmn	w0, #0x1
100ed16fc:     	b.ne	0x100ed1754 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x2b4>
100ed1700:     	ldr	q0, [x21, #0x60]
100ed1704:     	stur	q0, [x29, #-0x70]
100ed1708:     	ldr	x8, [x21, #0x70]
100ed170c:     	stur	x8, [x29, #-0x60]
100ed1710:     	stp	xzr, xzr, [x27, #0x8]
100ed1714:     	str	xzr, [x27]
100ed1718:     	mov	w1, #0xd                ; =13
100ed171c:     	b	0x100ed17d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x334>
100ed1720:     	sub	x1, x29, #0x70
100ed1724:     	mov	x0, x21
100ed1728:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100ed172c:     	tbz	w0, #0x0, 0x100ed1c78 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x7d8>
100ed1730:     	mov	w1, #0x0                ; =0
100ed1734:     	ldur	x8, [x29, #-0x60]
100ed1738:     	cbz	x8, 0x100ed17d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x334>
100ed173c:     	ldr	x9, [x8, #0x18]
100ed1740:     	cmp	x9, x23
100ed1744:     	b.ne	0x100ed17d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x334>
100ed1748:     	ldr	w8, [x8, #0x24]
100ed174c:     	str	w8, [x23, #0x28]
100ed1750:     	b	0x100ed17d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x334>
100ed1754:     	mov	x0, x19
100ed1758:     	bl	0x1024104d0 <_TO_FLOAT>
100ed175c:     	cbz	x0, 0x100ed17b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x318>
100ed1760:     	mov	x24, x0
100ed1764:     	ldr	x0, [x21, #0x140]
100ed1768:     	str	x26, [x21, #0x140]
100ed176c:     	cbz	x0, 0x100ed1944 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x4a4>
100ed1770:     	ldr	x8, [x0]
100ed1774:     	subs	x8, x8, #0x1
100ed1778:     	str	x8, [x0]
100ed177c:     	b.ne	0x100ed1944 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x4a4>
100ed1780:     	ldr	x8, [x0, #0x8]
100ed1784:     	ldr	x8, [x8, #0x30]
100ed1788:     	blr	x8
100ed178c:     	b	0x100ed1944 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x4a4>
100ed1790:     	ldr	x9, [x8, #0x70]
100ed1794:     	cbz	x9, 0x100ed1838 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x398>
100ed1798:     	ldr	x9, [x9]
100ed179c:     	cbz	x9, 0x100ed1838 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x398>
100ed17a0:     	mov	x26, x0
100ed17a4:     	blr	x9
100ed17a8:     	mov	x8, x0
100ed17ac:     	cmp	x0, #0x0
100ed17b0:     	b.gt	0x100ed1648 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x1a8>
100ed17b4:     	b	0x100ed185c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x3bc>
100ed17b8:     	ldr	q0, [x21, #0x60]
100ed17bc:     	stur	q0, [x29, #-0x70]
100ed17c0:     	ldr	x8, [x21, #0x70]
100ed17c4:     	stur	x8, [x29, #-0x60]
100ed17c8:     	stp	xzr, xzr, [x27, #0x8]
100ed17cc:     	str	xzr, [x27]
100ed17d0:     	mov	w1, #0xe                ; =14
100ed17d4:     	ldur	q0, [x29, #-0x70]
100ed17d8:     	str	q0, [sp, #0x40]
100ed17dc:     	ldur	x8, [x29, #-0x60]
100ed17e0:     	str	x8, [sp, #0x50]
100ed17e4:     	stp	xzr, xzr, [x29, #-0x68]
100ed17e8:     	stur	xzr, [x29, #-0x70]
100ed17ec:     	ldr	x0, [x21, #0x140]
100ed17f0:     	str	x26, [x21, #0x140]
100ed17f4:     	cbz	x0, 0x100ed181c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x37c>
100ed17f8:     	ldr	x8, [x0]
100ed17fc:     	subs	x8, x8, #0x1
100ed1800:     	str	x8, [x0]
100ed1804:     	b.ne	0x100ed181c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x37c>
100ed1808:     	ldr	x8, [x0, #0x8]
100ed180c:     	ldr	x8, [x8, #0x30]
100ed1810:     	mov	x24, x1
100ed1814:     	blr	x8
100ed1818:     	mov	x1, x24
100ed181c:     	ldr	q0, [sp, #0x40]
100ed1820:     	stur	q0, [x29, #-0x70]
100ed1824:     	ldr	x8, [sp, #0x50]
100ed1828:     	stur	x8, [x29, #-0x60]
100ed182c:     	mov	x24, x8
100ed1830:     	cbnz	x8, 0x100ed18f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x454>
100ed1834:     	b	0x100ed1a38 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x598>
100ed1838:     	ldr	x8, [x8, #0x68]
100ed183c:     	cbz	x8, 0x100ed18a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x408>
100ed1840:     	ldr	x8, [x8]
100ed1844:     	cbz	x8, 0x100ed18a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x408>
100ed1848:     	mov	x26, x0
100ed184c:     	blr	x8
100ed1850:     	mov	x8, x0
100ed1854:     	cmp	x0, #0x0
100ed1858:     	b.gt	0x100ed1648 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x1a8>
100ed185c:     	mov	x0, x26
100ed1860:     	cbz	x8, 0x100ed18ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x40c>
100ed1864:     	ldr	q0, [x21, #0x60]
100ed1868:     	stur	q0, [x29, #-0x70]
100ed186c:     	ldr	x8, [x21, #0x70]
100ed1870:     	stur	x8, [x29, #-0x60]
100ed1874:     	stp	xzr, xzr, [x21, #0x68]
100ed1878:     	str	xzr, [x21, #0x60]
100ed187c:     	ldr	x8, [x0]
100ed1880:     	subs	x8, x8, #0x1
100ed1884:     	str	x8, [x0]
100ed1888:     	b.ne	0x100ed1898 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x3f8>
100ed188c:     	ldr	x8, [x0, #0x8]
100ed1890:     	ldr	x8, [x8, #0x30]
100ed1894:     	blr	x8
100ed1898:     	mov	w1, #0xf                ; =15
100ed189c:     	ldur	x24, [x29, #-0x60]
100ed18a0:     	cbnz	x24, 0x100ed18f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x454>
100ed18a4:     	b	0x100ed1a38 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x598>
100ed18a8:     	mov	w24, #0x0               ; =0
100ed18ac:     	ldr	x8, [x0]
100ed18b0:     	subs	x8, x8, #0x1
100ed18b4:     	str	x8, [x0]
100ed18b8:     	b.eq	0x100ed1924 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x484>
100ed18bc:     	tbz	w24, #0x0, 0x100ed1934 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x494>
100ed18c0:     	mov	x0, x19
100ed18c4:     	bl	0x1024104d0 <_TO_FLOAT>
100ed18c8:     	mov	x24, x0
100ed18cc:     	cbnz	x0, 0x100ed1944 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x4a4>
100ed18d0:     	ldr	q0, [x21, #0x60]
100ed18d4:     	stur	q0, [x29, #-0x70]
100ed18d8:     	ldr	x8, [x21, #0x70]
100ed18dc:     	stur	x8, [x29, #-0x60]
100ed18e0:     	stp	xzr, xzr, [x21, #0x68]
100ed18e4:     	str	xzr, [x21, #0x60]
100ed18e8:     	mov	w1, #0xf                ; =15
100ed18ec:     	mov	x24, x8
100ed18f0:     	cbz	x8, 0x100ed1a38 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x598>
100ed18f4:     	ldr	x8, [x24, #0x18]
100ed18f8:     	cmp	x8, x23
100ed18fc:     	b.eq	0x100ed1a74 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x5d4>
100ed1900:     	mov	x0, x23
100ed1904:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ed1908:     	str	x24, [x0, #0x10]
100ed190c:     	ldr	x8, [x24]
100ed1910:     	add	x8, x8, #0x1
100ed1914:     	str	x8, [x24]
100ed1918:     	ldur	x8, [x29, #-0x60]
100ed191c:     	cbnz	x8, 0x100ed1a48 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x5a8>
100ed1920:     	b	0x100ed1a70 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x5d0>
100ed1924:     	ldr	x8, [x0, #0x8]
100ed1928:     	ldr	x8, [x8, #0x30]
100ed192c:     	blr	x8
100ed1930:     	tbnz	w24, #0x0, 0x100ed18c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x420>
100ed1934:     	ldr	x8, [x22]
100ed1938:     	add	x8, x8, #0x1
100ed193c:     	str	x8, [x22]
100ed1940:     	mov	x24, x22
100ed1944:     	ldr	x8, [x21, #0x38]
100ed1948:     	ldr	x9, [x8, #0x8]
100ed194c:     	ldp	x21, x9, [x9, #0x28]
100ed1950:     	str	x9, [x8, #0x8]
100ed1954:     	mov	w8, #-0x1               ; =-1
100ed1958:     	str	w8, [x21, #0x40]
100ed195c:     	ldr	x0, [x21, #0x10]
100ed1960:     	cbz	x0, 0x100ed1978 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x4d8>
100ed1964:     	str	xzr, [x21, #0x10]
100ed1968:     	ldr	x8, [x0]
100ed196c:     	subs	x8, x8, #0x1
100ed1970:     	str	x8, [x0]
100ed1974:     	b.eq	0x100ed19d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x534>
100ed1978:     	ldr	x8, [x21]
100ed197c:     	subs	x8, x8, #0x1
100ed1980:     	str	x8, [x21]
100ed1984:     	b.ne	0x100ed1998 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x4f8>
100ed1988:     	ldr	x8, [x21, #0x8]
100ed198c:     	ldr	x8, [x8, #0x30]
100ed1990:     	mov	x0, x21
100ed1994:     	blr	x8
100ed1998:     	str	xzr, [x21, #0x88]
100ed199c:     	cbz	x22, 0x100ed19b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x510>
100ed19a0:     	ldr	x8, [x22]
100ed19a4:     	subs	x8, x8, #0x1
100ed19a8:     	str	x8, [x22]
100ed19ac:     	b.eq	0x100ed19f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x554>
100ed19b0:     	ldr	x8, [x20]
100ed19b4:     	subs	x8, x8, #0x1
100ed19b8:     	str	x8, [x20]
100ed19bc:     	b.ne	0x100ed1be0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x740>
100ed19c0:     	ldr	x8, [x20, #0x8]
100ed19c4:     	ldr	x8, [x8, #0x30]
100ed19c8:     	mov	x0, x20
100ed19cc:     	blr	x8
100ed19d0:     	b	0x100ed1be0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x740>
100ed19d4:     	ldr	x8, [x0, #0x8]
100ed19d8:     	ldr	x8, [x8, #0x30]
100ed19dc:     	blr	x8
100ed19e0:     	ldr	x8, [x21]
100ed19e4:     	subs	x8, x8, #0x1
100ed19e8:     	str	x8, [x21]
100ed19ec:     	b.ne	0x100ed1998 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x4f8>
100ed19f0:     	b	0x100ed1988 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x4e8>
100ed19f4:     	ldr	x8, [x22, #0x8]
100ed19f8:     	ldr	x8, [x8, #0x30]
100ed19fc:     	mov	x0, x22
100ed1a00:     	blr	x8
100ed1a04:     	ldr	x8, [x20]
100ed1a08:     	subs	x8, x8, #0x1
100ed1a0c:     	str	x8, [x20]
100ed1a10:     	b.ne	0x100ed1be0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x740>
100ed1a14:     	b	0x100ed19c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x520>
100ed1a18:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed1a1c:     	ldr	x2, [x8, #0xea8]
100ed1a20:     	sub	x1, x29, #0x70
100ed1a24:     	mov	x0, x21
100ed1a28:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ed1a2c:     	mov	w1, #0xf                ; =15
100ed1a30:     	ldur	x24, [x29, #-0x60]
100ed1a34:     	cbnz	x24, 0x100ed18f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x454>
100ed1a38:     	mov	x0, x23
100ed1a3c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ed1a40:     	ldur	x8, [x29, #-0x60]
100ed1a44:     	cbz	x8, 0x100ed1a70 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x5d0>
100ed1a48:     	ldr	x9, [x8]
100ed1a4c:     	subs	x9, x9, #0x1
100ed1a50:     	str	x9, [x8]
100ed1a54:     	b.ne	0x100ed1a70 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x5d0>
100ed1a58:     	ldr	x9, [x8, #0x8]
100ed1a5c:     	ldr	x9, [x9, #0x30]
100ed1a60:     	mov	x24, x0
100ed1a64:     	mov	x0, x8
100ed1a68:     	blr	x9
100ed1a6c:     	mov	x0, x24
100ed1a70:     	stur	x0, [x29, #-0x60]
100ed1a74:     	stp	x19, x22, [sp, #0x8]
100ed1a78:     	str	x20, [sp]
100ed1a7c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100ed1a80:     	add	x1, x1, #0x97d
100ed1a84:     	mov	x0, x23
100ed1a88:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100ed1a8c:     	ldr	x0, [x25, #0xe10]
100ed1a90:     	cmp	x23, x0
100ed1a94:     	b.ne	0x100ed1ab8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x618>
100ed1a98:     	ldr	x8, [x0]
100ed1a9c:     	subs	x8, x8, #0x1
100ed1aa0:     	str	x8, [x0]
100ed1aa4:     	b.ne	0x100ed1ab4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x614>
100ed1aa8:     	ldr	x8, [x0, #0x8]
100ed1aac:     	ldr	x8, [x8, #0x30]
100ed1ab0:     	blr	x8
100ed1ab4:     	str	xzr, [x25, #0xe10]
100ed1ab8:     	ldr	x8, [x21, #0x38]
100ed1abc:     	ldr	x9, [x8, #0x8]
100ed1ac0:     	ldp	x23, x9, [x9, #0x28]
100ed1ac4:     	str	x9, [x8, #0x8]
100ed1ac8:     	mov	w8, #-0x1               ; =-1
100ed1acc:     	str	w8, [x23, #0x40]
100ed1ad0:     	ldr	x0, [x23, #0x10]
100ed1ad4:     	cbz	x0, 0x100ed1aec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x64c>
100ed1ad8:     	str	xzr, [x23, #0x10]
100ed1adc:     	ldr	x8, [x0]
100ed1ae0:     	subs	x8, x8, #0x1
100ed1ae4:     	str	x8, [x0]
100ed1ae8:     	b.eq	0x100ed1c58 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x7b8>
100ed1aec:     	ldr	x8, [x23]
100ed1af0:     	subs	x8, x8, #0x1
100ed1af4:     	str	x8, [x23]
100ed1af8:     	b.ne	0x100ed1b0c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x66c>
100ed1afc:     	ldr	x8, [x23, #0x8]
100ed1b00:     	ldr	x8, [x8, #0x30]
100ed1b04:     	mov	x0, x23
100ed1b08:     	blr	x8
100ed1b0c:     	str	xzr, [x23, #0x88]
100ed1b10:     	ldur	q0, [x29, #-0x70]
100ed1b14:     	str	q0, [sp, #0x20]
100ed1b18:     	ldur	x8, [x29, #-0x60]
100ed1b1c:     	str	x8, [sp, #0x30]
100ed1b20:     	stp	xzr, xzr, [x29, #-0x70]
100ed1b24:     	stur	xzr, [x29, #-0x60]
100ed1b28:     	cbz	x22, 0x100ed1b4c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x6ac>
100ed1b2c:     	ldr	x8, [x22]
100ed1b30:     	subs	x8, x8, #0x1
100ed1b34:     	str	x8, [x22]
100ed1b38:     	b.ne	0x100ed1b4c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x6ac>
100ed1b3c:     	ldr	x8, [x22, #0x8]
100ed1b40:     	ldr	x8, [x8, #0x30]
100ed1b44:     	mov	x0, x22
100ed1b48:     	blr	x8
100ed1b4c:     	ldr	q0, [sp, #0x20]
100ed1b50:     	stur	q0, [x29, #-0x70]
100ed1b54:     	ldr	x8, [sp, #0x30]
100ed1b58:     	stur	x8, [x29, #-0x60]
100ed1b5c:     	ldr	x8, [x20]
100ed1b60:     	subs	x8, x8, #0x1
100ed1b64:     	str	x8, [x20]
100ed1b68:     	b.eq	0x100ed1c24 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x784>
100ed1b6c:     	ldr	x8, [x19]
100ed1b70:     	subs	x8, x8, #0x1
100ed1b74:     	str	x8, [x19]
100ed1b78:     	b.eq	0x100ed1c44 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x7a4>
100ed1b7c:     	ldur	x8, [x29, #-0x60]
100ed1b80:     	ldp	x0, x20, [x21, #0x60]
100ed1b84:     	ldr	x19, [x21, #0x70]
100ed1b88:     	ldur	q0, [x29, #-0x70]
100ed1b8c:     	str	q0, [x21, #0x60]
100ed1b90:     	str	x8, [x21, #0x70]
100ed1b94:     	cbz	x0, 0x100ed1bb4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x714>
100ed1b98:     	ldr	x8, [x0]
100ed1b9c:     	subs	x8, x8, #0x1
100ed1ba0:     	str	x8, [x0]
100ed1ba4:     	b.ne	0x100ed1bb4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x714>
100ed1ba8:     	ldr	x8, [x0, #0x8]
100ed1bac:     	ldr	x8, [x8, #0x30]
100ed1bb0:     	blr	x8
100ed1bb4:     	cbz	x20, 0x100ed1bd8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x738>
100ed1bb8:     	ldr	x8, [x20]
100ed1bbc:     	subs	x8, x8, #0x1
100ed1bc0:     	str	x8, [x20]
100ed1bc4:     	b.ne	0x100ed1bd8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x738>
100ed1bc8:     	ldr	x8, [x20, #0x8]
100ed1bcc:     	ldr	x8, [x8, #0x30]
100ed1bd0:     	mov	x0, x20
100ed1bd4:     	blr	x8
100ed1bd8:     	mov	x24, #0x0               ; =0
100ed1bdc:     	cbz	x19, 0x100ed1c00 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x760>
100ed1be0:     	ldr	x8, [x19]
100ed1be4:     	subs	x8, x8, #0x1
100ed1be8:     	str	x8, [x19]
100ed1bec:     	b.ne	0x100ed1c00 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x760>
100ed1bf0:     	ldr	x8, [x19, #0x8]
100ed1bf4:     	ldr	x8, [x8, #0x30]
100ed1bf8:     	mov	x0, x19
100ed1bfc:     	blr	x8
100ed1c00:     	mov	x0, x24
100ed1c04:     	ldp	x29, x30, [sp, #0xf0]
100ed1c08:     	ldp	x20, x19, [sp, #0xe0]
100ed1c0c:     	ldp	x22, x21, [sp, #0xd0]
100ed1c10:     	ldp	x24, x23, [sp, #0xc0]
100ed1c14:     	ldp	x26, x25, [sp, #0xb0]
100ed1c18:     	ldp	x28, x27, [sp, #0xa0]
100ed1c1c:     	add	sp, sp, #0x100
100ed1c20:     	ret
100ed1c24:     	ldr	x8, [x20, #0x8]
100ed1c28:     	ldr	x8, [x8, #0x30]
100ed1c2c:     	mov	x0, x20
100ed1c30:     	blr	x8
100ed1c34:     	ldr	x8, [x19]
100ed1c38:     	subs	x8, x8, #0x1
100ed1c3c:     	str	x8, [x19]
100ed1c40:     	b.ne	0x100ed1b7c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x6dc>
100ed1c44:     	ldr	x8, [x19, #0x8]
100ed1c48:     	ldr	x8, [x8, #0x30]
100ed1c4c:     	mov	x0, x19
100ed1c50:     	blr	x8
100ed1c54:     	b	0x100ed1b7c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x6dc>
100ed1c58:     	ldr	x8, [x0, #0x8]
100ed1c5c:     	ldr	x8, [x8, #0x30]
100ed1c60:     	blr	x8
100ed1c64:     	ldr	x8, [x23]
100ed1c68:     	subs	x8, x8, #0x1
100ed1c6c:     	str	x8, [x23]
100ed1c70:     	b.ne	0x100ed1b0c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x66c>
100ed1c74:     	b	0x100ed1afc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x65c>
100ed1c78:     	mov	w1, #0xb                ; =11
100ed1c7c:     	ldur	x8, [x29, #-0x60]
100ed1c80:     	cbnz	x8, 0x100ed173c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x29c>
100ed1c84:     	b	0x100ed17d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__1__finite_number+0x334>

0000000100ed21ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times>:
100ed21ac:     	sub	sp, sp, #0x1d0
100ed21b0:     	stp	x28, x27, [sp, #0x170]
100ed21b4:     	stp	x26, x25, [sp, #0x180]
100ed21b8:     	stp	x24, x23, [sp, #0x190]
100ed21bc:     	stp	x22, x21, [sp, #0x1a0]
100ed21c0:     	stp	x20, x19, [sp, #0x1b0]
100ed21c4:     	stp	x29, x30, [sp, #0x1c0]
100ed21c8:     	add	x29, sp, #0x1c0
100ed21cc:     	mov	x25, x0
100ed21d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed21d4:     	ldr	x8, [x8, #0x10]
100ed21d8:     	ldr	x8, [x8]
100ed21dc:     	stur	x8, [x29, #-0x60]
100ed21e0:     	ldp	x8, x26, [x2]
100ed21e4:     	stur	x8, [x29, #-0xc8]
100ed21e8:     	ldp	x24, x22, [x2, #0x10]
100ed21ec:     	ldr	x19, [x2, #0x20]
100ed21f0:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
100ed21f4:     	mov	x21, x0
100ed21f8:     	stp	xzr, xzr, [x29, #-0xa0]
100ed21fc:     	stur	xzr, [x29, #-0x90]
100ed2200:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed2204:     	ldr	x27, [x8, #0xe20]
100ed2208:     	cbz	x27, 0x100ed2248 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x9c>
100ed220c:     	ldr	x8, [x27]
100ed2210:     	cmp	x8, #0x2
100ed2214:     	b.lt	0x100ed2224 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x78>
100ed2218:     	sub	x8, x8, #0x1
100ed221c:     	str	x8, [x27]
100ed2220:     	b	0x100ed2248 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x9c>
100ed2224:     	ldr	x9, [x27, #0x10]
100ed2228:     	cbz	x9, 0x100ed2270 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xc4>
100ed222c:     	subs	x8, x8, #0x1
100ed2230:     	str	x8, [x27]
100ed2234:     	b.ne	0x100ed2248 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x9c>
100ed2238:     	ldr	x8, [x27, #0x8]
100ed223c:     	ldr	x8, [x8, #0x30]
100ed2240:     	mov	x0, x27
100ed2244:     	blr	x8
100ed2248:     	adrp	x20, 0x102626000 <__MergedGlobals.72+0x140>
100ed224c:     	add	x20, x20, #0xdf8
100ed2250:     	ldr	x1, [x20]
100ed2254:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ed2258:     	ldr	x2, [x8, #0xe70]
100ed225c:     	mov	x0, x25
100ed2260:     	mov	w3, #0x80               ; =128
100ed2264:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ed2268:     	mov	x27, x0
100ed226c:     	str	x0, [x20, #0x28]
100ed2270:     	str	x21, [sp, #0xd8]
100ed2274:     	ldr	x9, [x25, #0x38]
100ed2278:     	add	x10, x27, #0x58
100ed227c:     	ldr	x8, [x9, #0x8]
100ed2280:     	str	x8, [x27, #0x88]
100ed2284:     	str	x10, [x9, #0x8]
100ed2288:     	cbz	x8, 0x100ed22d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x128>
100ed228c:     	ldrb	w9, [x8, #0x45]
100ed2290:     	cmp	w9, #0x1
100ed2294:     	b.eq	0x100ed22b4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x108>
100ed2298:     	ldr	x9, [x8, #0x38]
100ed229c:     	ldr	x10, [x8, #0x20]
100ed22a0:     	ldrsw	x11, [x10, #0xa8]
100ed22a4:     	add	x10, x10, x11, lsl #1
100ed22a8:     	add	x10, x10, #0xb8
100ed22ac:     	cmp	x9, x10
100ed22b0:     	b.lo	0x100ed22d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x128>
100ed22b4:     	ldr	x9, [x27, #0x80]
100ed22b8:     	cbz	x9, 0x100ed22d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x128>
100ed22bc:     	ldr	x8, [x8, #0x28]
100ed22c0:     	str	x8, [x9, #0x10]
100ed22c4:     	cbz	x8, 0x100ed22d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x128>
100ed22c8:     	ldr	x9, [x8]
100ed22cc:     	add	x9, x9, #0x1
100ed22d0:     	str	x9, [x8]
100ed22d4:     	str	wzr, [x27, #0x40]
100ed22d8:     	ldr	x8, [x27]
100ed22dc:     	add	x8, x8, #0x1
100ed22e0:     	str	x8, [x27]
100ed22e4:     	adrp	x28, 0x102626000 <__MergedGlobals.72+0x140>
100ed22e8:     	ldr	x20, [x28, #0xeb8]
100ed22ec:     	adrp	x23, 0x1025d1000 <_global_constants+0x88>
100ed22f0:     	add	x23, x23, #0x390
100ed22f4:     	ldr	x21, [x23]
100ed22f8:     	ldr	x2, [x20, #0x18]
100ed22fc:     	cmn	x2, #0x1
100ed2300:     	b.ne	0x100ed231c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x170>
100ed2304:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed2308:     	ldr	x8, [x8, #0x2c0]
100ed230c:     	ldr	x8, [x8, #0x78]
100ed2310:     	mov	x0, x20
100ed2314:     	blr	x8
100ed2318:     	mov	x2, x0
100ed231c:     	ldr	x8, [x21, #0x20]
100ed2320:     	ldrb	w8, [x8, #0xa]
100ed2324:     	cbz	w8, 0x100ed3424 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1278>
100ed2328:     	sub	x3, x29, #0x80
100ed232c:     	mov	x0, x21
100ed2330:     	mov	x1, x20
100ed2334:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100ed2338:     	str	x22, [sp, #0xb8]
100ed233c:     	ldur	x8, [x29, #-0x80]
100ed2340:     	cbz	x8, 0x100ed3440 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1294>
100ed2344:     	ldr	x20, [x8]
100ed2348:     	cbz	x20, 0x100ed3440 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1294>
100ed234c:     	stur	x26, [x29, #-0xd8]
100ed2350:     	str	x24, [sp, #0xe0]
100ed2354:     	adrp	x24, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ed2358:     	add	x24, x24, #0xf78
100ed235c:     	ldr	x22, [x24, #0x28]
100ed2360:     	bl	0x100ed41c8 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_finite_number>
100ed2364:     	str	x25, [sp, #0xd0]
100ed2368:     	cbz	x0, 0x100ed3444 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1298>
100ed236c:     	mov	x1, x0
100ed2370:     	mov	w26, #0x1a              ; =26
100ed2374:     	str	w26, [x27, #0x28]
100ed2378:     	mov	x0, x25
100ed237c:     	ldur	x2, [x29, #-0xc8]
100ed2380:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ed2384:     	mov	x21, x0
100ed2388:     	cbz	x0, 0x100ed24e0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x334>
100ed238c:     	str	w26, [x27, #0x28]
100ed2390:     	stp	x22, x21, [x29, #-0x80]
100ed2394:     	sub	x2, x29, #0x80
100ed2398:     	mov	x0, x25
100ed239c:     	mov	x1, x20
100ed23a0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed23a4:     	ldr	x8, [x21]
100ed23a8:     	subs	x8, x8, #0x1
100ed23ac:     	str	x8, [x21]
100ed23b0:     	b.eq	0x100ed24e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x33c>
100ed23b4:     	cbz	x0, 0x100ed2504 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x358>
100ed23b8:     	stur	x0, [x29, #-0xd0]
100ed23bc:     	ldr	x20, [x28, #0xeb8]
100ed23c0:     	ldr	x21, [x23]
100ed23c4:     	ldr	x2, [x20, #0x18]
100ed23c8:     	cmn	x2, #0x1
100ed23cc:     	b.ne	0x100ed23e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x23c>
100ed23d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed23d4:     	ldr	x8, [x8, #0x2c0]
100ed23d8:     	ldr	x8, [x8, #0x78]
100ed23dc:     	mov	x0, x20
100ed23e0:     	blr	x8
100ed23e4:     	mov	x2, x0
100ed23e8:     	ldr	x8, [x21, #0x20]
100ed23ec:     	ldrb	w8, [x8, #0xa]
100ed23f0:     	cbz	w8, 0x100ed3494 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x12e8>
100ed23f4:     	sub	x3, x29, #0x80
100ed23f8:     	mov	x0, x21
100ed23fc:     	mov	x1, x20
100ed2400:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100ed2404:     	ldur	x8, [x29, #-0x80]
100ed2408:     	cbz	x8, 0x100ed34ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1300>
100ed240c:     	ldr	x20, [x8]
100ed2410:     	cbz	x20, 0x100ed34ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1300>
100ed2414:     	bl	0x100ed41c8 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_finite_number>
100ed2418:     	cbz	x0, 0x100ed34b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1304>
100ed241c:     	mov	x1, x0
100ed2420:     	mov	w22, #0x1b              ; =27
100ed2424:     	str	w22, [x27, #0x28]
100ed2428:     	ldp	x8, x26, [x29, #-0xd8]
100ed242c:     	stp	x8, x26, [x29, #-0x80]
100ed2430:     	sub	x2, x29, #0x80
100ed2434:     	mov	x0, x25
100ed2438:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed243c:     	mov	x21, x0
100ed2440:     	cbz	x0, 0x100ed256c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x3c0>
100ed2444:     	str	w22, [x27, #0x28]
100ed2448:     	stp	x26, x21, [x29, #-0x80]
100ed244c:     	sub	x2, x29, #0x80
100ed2450:     	mov	x0, x25
100ed2454:     	mov	x1, x20
100ed2458:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed245c:     	ldr	x8, [x21]
100ed2460:     	subs	x8, x8, #0x1
100ed2464:     	str	x8, [x21]
100ed2468:     	b.eq	0x100ed254c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x3a0>
100ed246c:     	cbz	x0, 0x100ed2568 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x3bc>
100ed2470:     	str	x0, [sp, #0xc0]
100ed2474:     	ldur	x20, [x29, #-0xd0]
100ed2478:     	mov	x1, x20
100ed247c:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
100ed2480:     	cbz	x0, 0x100ed2b20 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x974>
100ed2484:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed2488:     	ldr	x1, [x8, #0xec8]
100ed248c:     	str	x0, [sp, #0xa8]
100ed2490:     	bl	0x102581d8c <_RICH_COMPARE_LE_NBOOL_OBJECT_FLOAT>
100ed2494:     	cmp	w0, #0x1
100ed2498:     	b.eq	0x100ed2b64 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x9b8>
100ed249c:     	cmn	w0, #0x1
100ed24a0:     	b.ne	0x100ed2da4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xbf8>
100ed24a4:     	mov	x21, #0x0               ; =0
100ed24a8:     	mov	x14, #0x0               ; =0
100ed24ac:     	mov	x20, #0x0               ; =0
100ed24b0:     	mov	x13, #0x0               ; =0
100ed24b4:     	mov	x12, #0x0               ; =0
100ed24b8:     	mov	x11, #0x0               ; =0
100ed24bc:     	mov	x23, #0x0               ; =0
100ed24c0:     	ldr	q0, [x25, #0x60]
100ed24c4:     	stur	q0, [x29, #-0xa0]
100ed24c8:     	ldr	x8, [x25, #0x70]
100ed24cc:     	stur	x8, [x29, #-0x90]
100ed24d0:     	stp	xzr, xzr, [x25, #0x68]
100ed24d4:     	str	xzr, [x25, #0x60]
100ed24d8:     	mov	w1, #0x1d               ; =29
100ed24dc:     	b	0x100ed3310 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1164>
100ed24e0:     	stur	xzr, [x29, #-0xd0]
100ed24e4:     	b	0x100ed250c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x360>
100ed24e8:     	ldr	x8, [x21, #0x8]
100ed24ec:     	ldr	x8, [x8, #0x30]
100ed24f0:     	mov	x20, x0
100ed24f4:     	mov	x0, x21
100ed24f8:     	blr	x8
100ed24fc:     	mov	x0, x20
100ed2500:     	cbnz	x20, 0x100ed23b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x20c>
100ed2504:     	stur	xzr, [x29, #-0xd0]
100ed2508:     	mov	x21, #0x0               ; =0
100ed250c:     	mov	x14, #0x0               ; =0
100ed2510:     	mov	x20, #0x0               ; =0
100ed2514:     	mov	x13, #0x0               ; =0
100ed2518:     	mov	x12, #0x0               ; =0
100ed251c:     	mov	x11, #0x0               ; =0
100ed2520:     	mov	x23, #0x0               ; =0
100ed2524:     	mov	x9, #0x0                ; =0
100ed2528:     	mov	x10, #0x0               ; =0
100ed252c:     	ldr	q0, [x25, #0x60]
100ed2530:     	stur	q0, [x29, #-0xa0]
100ed2534:     	ldr	x8, [x25, #0x70]
100ed2538:     	stur	x8, [x29, #-0x90]
100ed253c:     	stp	xzr, xzr, [x25, #0x68]
100ed2540:     	str	xzr, [x25, #0x60]
100ed2544:     	mov	w1, #0x1a               ; =26
100ed2548:     	b	0x100ed25a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x3fc>
100ed254c:     	ldr	x8, [x21, #0x8]
100ed2550:     	ldr	x8, [x8, #0x30]
100ed2554:     	mov	x20, x0
100ed2558:     	mov	x0, x21
100ed255c:     	blr	x8
100ed2560:     	mov	x0, x20
100ed2564:     	cbnz	x20, 0x100ed2470 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x2c4>
100ed2568:     	mov	x21, #0x0               ; =0
100ed256c:     	mov	x14, #0x0               ; =0
100ed2570:     	mov	x20, #0x0               ; =0
100ed2574:     	mov	x13, #0x0               ; =0
100ed2578:     	mov	x12, #0x0               ; =0
100ed257c:     	mov	x11, #0x0               ; =0
100ed2580:     	mov	x23, #0x0               ; =0
100ed2584:     	mov	x9, #0x0                ; =0
100ed2588:     	mov	x10, #0x0               ; =0
100ed258c:     	ldr	q0, [x25, #0x60]
100ed2590:     	stur	q0, [x29, #-0xa0]
100ed2594:     	ldr	x8, [x25, #0x70]
100ed2598:     	stur	x8, [x29, #-0x90]
100ed259c:     	stp	xzr, xzr, [x25, #0x68]
100ed25a0:     	str	xzr, [x25, #0x60]
100ed25a4:     	mov	w1, #0x1b               ; =27
100ed25a8:     	stp	x21, x19, [sp, #0xc0]
100ed25ac:     	ldur	x22, [x29, #-0x90]
100ed25b0:     	cbz	x22, 0x100ed2600 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x454>
100ed25b4:     	ldr	x8, [x22, #0x18]
100ed25b8:     	cmp	x8, x27
100ed25bc:     	b.eq	0x100ed2678 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x4cc>
100ed25c0:     	mov	x0, x27
100ed25c4:     	mov	x24, x14
100ed25c8:     	mov	x25, x13
100ed25cc:     	mov	x19, x12
100ed25d0:     	mov	x28, x11
100ed25d4:     	mov	x21, x23
100ed25d8:     	mov	x26, x10
100ed25dc:     	mov	x23, x9
100ed25e0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ed25e4:     	str	x22, [x0, #0x10]
100ed25e8:     	ldr	x8, [x22]
100ed25ec:     	add	x8, x8, #0x1
100ed25f0:     	str	x8, [x22]
100ed25f4:     	ldur	x8, [x29, #-0x90]
100ed25f8:     	cbnz	x8, 0x100ed262c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x480>
100ed25fc:     	b	0x100ed2654 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x4a8>
100ed2600:     	mov	x0, x27
100ed2604:     	mov	x24, x14
100ed2608:     	mov	x25, x13
100ed260c:     	mov	x19, x12
100ed2610:     	mov	x28, x11
100ed2614:     	mov	x21, x23
100ed2618:     	mov	x26, x10
100ed261c:     	mov	x23, x9
100ed2620:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ed2624:     	ldur	x8, [x29, #-0x90]
100ed2628:     	cbz	x8, 0x100ed2654 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x4a8>
100ed262c:     	ldr	x9, [x8]
100ed2630:     	subs	x9, x9, #0x1
100ed2634:     	str	x9, [x8]
100ed2638:     	b.ne	0x100ed2654 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x4a8>
100ed263c:     	ldr	x9, [x8, #0x8]
100ed2640:     	ldr	x9, [x9, #0x30]
100ed2644:     	mov	x22, x0
100ed2648:     	mov	x0, x8
100ed264c:     	blr	x9
100ed2650:     	mov	x0, x22
100ed2654:     	stur	x0, [x29, #-0x90]
100ed2658:     	mov	x9, x23
100ed265c:     	mov	x10, x26
100ed2660:     	mov	x23, x21
100ed2664:     	mov	x11, x28
100ed2668:     	mov	x12, x19
100ed266c:     	mov	x13, x25
100ed2670:     	mov	x14, x24
100ed2674:     	ldr	x21, [sp, #0xc0]
100ed2678:     	ldr	x8, [sp, #0xd8]
100ed267c:     	stp	x21, x8, [sp, #0x70]
100ed2680:     	str	x14, [sp, #0xb0]
100ed2684:     	stp	x20, x14, [sp, #0x60]
100ed2688:     	mov	x24, x20
100ed268c:     	mov	x25, x13
100ed2690:     	stp	x12, x13, [sp, #0x50]
100ed2694:     	mov	x19, x12
100ed2698:     	mov	x28, x11
100ed269c:     	stp	x23, x11, [sp, #0x40]
100ed26a0:     	mov	x21, x23
100ed26a4:     	mov	x23, x9
100ed26a8:     	stp	x10, x9, [sp, #0x30]
100ed26ac:     	mov	x26, x10
100ed26b0:     	ldur	x9, [x29, #-0xd0]
100ed26b4:     	ldr	x8, [sp, #0xc8]
100ed26b8:     	stp	x8, x9, [sp, #0x20]
100ed26bc:     	ldr	x22, [sp, #0xb8]
100ed26c0:     	ldr	x8, [sp, #0xe0]
100ed26c4:     	stp	x8, x22, [sp, #0x10]
100ed26c8:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
100ed26cc:     	add	x1, x1, #0xb10
100ed26d0:     	ldur	x8, [x29, #-0xd8]
100ed26d4:     	str	x8, [sp, #0x8]
100ed26d8:     	ldur	x8, [x29, #-0xc8]
100ed26dc:     	str	x8, [sp]
100ed26e0:     	mov	x0, x27
100ed26e4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100ed26e8:     	adrp	x20, 0x102626000 <__MergedGlobals.72+0x140>
100ed26ec:     	ldr	x0, [x20, #0xe20]
100ed26f0:     	cmp	x27, x0
100ed26f4:     	b.ne	0x100ed2718 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x56c>
100ed26f8:     	ldr	x8, [x0]
100ed26fc:     	subs	x8, x8, #0x1
100ed2700:     	str	x8, [x0]
100ed2704:     	b.ne	0x100ed2714 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x568>
100ed2708:     	ldr	x8, [x0, #0x8]
100ed270c:     	ldr	x8, [x8, #0x30]
100ed2710:     	blr	x8
100ed2714:     	str	xzr, [x20, #0xe20]
100ed2718:     	ldr	x8, [sp, #0xd0]
100ed271c:     	ldr	x8, [x8, #0x38]
100ed2720:     	ldr	x9, [x8, #0x8]
100ed2724:     	ldp	x20, x9, [x9, #0x28]
100ed2728:     	str	x9, [x8, #0x8]
100ed272c:     	mov	w8, #-0x1               ; =-1
100ed2730:     	str	w8, [x20, #0x40]
100ed2734:     	ldr	x0, [x20, #0x10]
100ed2738:     	cbz	x0, 0x100ed2750 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x5a4>
100ed273c:     	str	xzr, [x20, #0x10]
100ed2740:     	ldr	x8, [x0]
100ed2744:     	subs	x8, x8, #0x1
100ed2748:     	str	x8, [x0]
100ed274c:     	b.eq	0x100ed2ac0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x914>
100ed2750:     	ldr	x8, [x20]
100ed2754:     	subs	x8, x8, #0x1
100ed2758:     	str	x8, [x20]
100ed275c:     	ldur	x27, [x29, #-0xc8]
100ed2760:     	b.ne	0x100ed2774 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x5c8>
100ed2764:     	ldr	x8, [x20, #0x8]
100ed2768:     	ldr	x8, [x8, #0x30]
100ed276c:     	mov	x0, x20
100ed2770:     	blr	x8
100ed2774:     	str	xzr, [x20, #0x88]
100ed2778:     	ldur	q0, [x29, #-0xa0]
100ed277c:     	stur	q0, [x29, #-0xc0]
100ed2780:     	ldur	x8, [x29, #-0x90]
100ed2784:     	stur	x8, [x29, #-0xb0]
100ed2788:     	stp	xzr, xzr, [x29, #-0xa0]
100ed278c:     	stur	xzr, [x29, #-0x90]
100ed2790:     	ldur	x0, [x29, #-0xd0]
100ed2794:     	cbz	x0, 0x100ed27b4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x608>
100ed2798:     	ldr	x8, [x0]
100ed279c:     	subs	x8, x8, #0x1
100ed27a0:     	str	x8, [x0]
100ed27a4:     	b.ne	0x100ed27b4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x608>
100ed27a8:     	ldr	x8, [x0, #0x8]
100ed27ac:     	ldr	x8, [x8, #0x30]
100ed27b0:     	blr	x8
100ed27b4:     	cbz	x26, 0x100ed27d8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x62c>
100ed27b8:     	ldr	x8, [x26]
100ed27bc:     	subs	x8, x8, #0x1
100ed27c0:     	str	x8, [x26]
100ed27c4:     	b.ne	0x100ed27d8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x62c>
100ed27c8:     	ldr	x8, [x26, #0x8]
100ed27cc:     	ldr	x8, [x8, #0x30]
100ed27d0:     	mov	x0, x26
100ed27d4:     	blr	x8
100ed27d8:     	ldr	x20, [sp, #0xe0]
100ed27dc:     	ldur	x26, [x29, #-0xd8]
100ed27e0:     	cbz	x23, 0x100ed2804 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x658>
100ed27e4:     	ldr	x8, [x23]
100ed27e8:     	subs	x8, x8, #0x1
100ed27ec:     	str	x8, [x23]
100ed27f0:     	b.ne	0x100ed2804 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x658>
100ed27f4:     	ldr	x8, [x23, #0x8]
100ed27f8:     	ldr	x8, [x8, #0x30]
100ed27fc:     	mov	x0, x23
100ed2800:     	blr	x8
100ed2804:     	cbz	x21, 0x100ed2828 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x67c>
100ed2808:     	ldr	x8, [x21]
100ed280c:     	subs	x8, x8, #0x1
100ed2810:     	str	x8, [x21]
100ed2814:     	b.ne	0x100ed2828 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x67c>
100ed2818:     	ldr	x8, [x21, #0x8]
100ed281c:     	ldr	x8, [x8, #0x30]
100ed2820:     	mov	x0, x21
100ed2824:     	blr	x8
100ed2828:     	cbz	x28, 0x100ed284c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x6a0>
100ed282c:     	ldr	x8, [x28]
100ed2830:     	subs	x8, x8, #0x1
100ed2834:     	str	x8, [x28]
100ed2838:     	b.ne	0x100ed284c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x6a0>
100ed283c:     	ldr	x8, [x28, #0x8]
100ed2840:     	ldr	x8, [x8, #0x30]
100ed2844:     	mov	x0, x28
100ed2848:     	blr	x8
100ed284c:     	cbz	x19, 0x100ed2870 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x6c4>
100ed2850:     	ldr	x8, [x19]
100ed2854:     	subs	x8, x8, #0x1
100ed2858:     	str	x8, [x19]
100ed285c:     	b.ne	0x100ed2870 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x6c4>
100ed2860:     	ldr	x8, [x19, #0x8]
100ed2864:     	ldr	x8, [x8, #0x30]
100ed2868:     	mov	x0, x19
100ed286c:     	blr	x8
100ed2870:     	ldp	x19, x23, [sp, #0xc8]
100ed2874:     	cbz	x25, 0x100ed2898 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x6ec>
100ed2878:     	ldr	x8, [x25]
100ed287c:     	subs	x8, x8, #0x1
100ed2880:     	str	x8, [x25]
100ed2884:     	b.ne	0x100ed2898 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x6ec>
100ed2888:     	ldr	x8, [x25, #0x8]
100ed288c:     	ldr	x8, [x8, #0x30]
100ed2890:     	mov	x0, x25
100ed2894:     	blr	x8
100ed2898:     	cbz	x24, 0x100ed28bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x710>
100ed289c:     	ldr	x8, [x24]
100ed28a0:     	subs	x8, x8, #0x1
100ed28a4:     	str	x8, [x24]
100ed28a8:     	b.ne	0x100ed28bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x710>
100ed28ac:     	ldr	x8, [x24, #0x8]
100ed28b0:     	ldr	x8, [x8, #0x30]
100ed28b4:     	mov	x0, x24
100ed28b8:     	blr	x8
100ed28bc:     	ldr	x0, [sp, #0xb0]
100ed28c0:     	cbz	x0, 0x100ed28d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x728>
100ed28c4:     	ldr	x8, [x0]
100ed28c8:     	subs	x8, x8, #0x1
100ed28cc:     	str	x8, [x0]
100ed28d0:     	b.eq	0x100ed2ae4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x938>
100ed28d4:     	ldr	x0, [sp, #0xc0]
100ed28d8:     	cbz	x0, 0x100ed28ec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x740>
100ed28dc:     	ldr	x8, [x0]
100ed28e0:     	subs	x8, x8, #0x1
100ed28e4:     	str	x8, [x0]
100ed28e8:     	b.eq	0x100ed2afc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x950>
100ed28ec:     	ldr	x0, [sp, #0xd8]
100ed28f0:     	ldr	x8, [x0]
100ed28f4:     	subs	x8, x8, #0x1
100ed28f8:     	str	x8, [x0]
100ed28fc:     	b.ne	0x100ed290c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x760>
100ed2900:     	ldr	x8, [x0, #0x8]
100ed2904:     	ldr	x8, [x8, #0x30]
100ed2908:     	blr	x8
100ed290c:     	ldur	q0, [x29, #-0xc0]
100ed2910:     	stur	q0, [x29, #-0xa0]
100ed2914:     	ldur	x8, [x29, #-0xb0]
100ed2918:     	stur	x8, [x29, #-0x90]
100ed291c:     	ldr	x8, [x27]
100ed2920:     	subs	x8, x8, #0x1
100ed2924:     	str	x8, [x27]
100ed2928:     	b.eq	0x100ed2a2c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x880>
100ed292c:     	ldr	x8, [x26]
100ed2930:     	subs	x8, x8, #0x1
100ed2934:     	str	x8, [x26]
100ed2938:     	b.eq	0x100ed2a4c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x8a0>
100ed293c:     	ldr	x8, [x20]
100ed2940:     	subs	x8, x8, #0x1
100ed2944:     	str	x8, [x20]
100ed2948:     	b.eq	0x100ed2a6c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x8c0>
100ed294c:     	ldr	x8, [x22]
100ed2950:     	subs	x8, x8, #0x1
100ed2954:     	str	x8, [x22]
100ed2958:     	b.eq	0x100ed2a8c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x8e0>
100ed295c:     	ldr	x8, [x19]
100ed2960:     	subs	x8, x8, #0x1
100ed2964:     	str	x8, [x19]
100ed2968:     	b.eq	0x100ed2aac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x900>
100ed296c:     	ldur	x8, [x29, #-0x90]
100ed2970:     	ldp	x0, x20, [x23, #0x60]
100ed2974:     	ldr	x19, [x23, #0x70]
100ed2978:     	ldur	q0, [x29, #-0xa0]
100ed297c:     	str	q0, [x23, #0x60]
100ed2980:     	str	x8, [x23, #0x70]
100ed2984:     	cbz	x0, 0x100ed29a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x7f8>
100ed2988:     	ldr	x8, [x0]
100ed298c:     	subs	x8, x8, #0x1
100ed2990:     	str	x8, [x0]
100ed2994:     	b.ne	0x100ed29a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x7f8>
100ed2998:     	ldr	x8, [x0, #0x8]
100ed299c:     	ldr	x8, [x8, #0x30]
100ed29a0:     	blr	x8
100ed29a4:     	cbz	x20, 0x100ed29c8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x81c>
100ed29a8:     	ldr	x8, [x20]
100ed29ac:     	subs	x8, x8, #0x1
100ed29b0:     	str	x8, [x20]
100ed29b4:     	b.ne	0x100ed29c8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x81c>
100ed29b8:     	ldr	x8, [x20, #0x8]
100ed29bc:     	ldr	x8, [x8, #0x30]
100ed29c0:     	mov	x0, x20
100ed29c4:     	blr	x8
100ed29c8:     	mov	x20, #0x0               ; =0
100ed29cc:     	cbz	x19, 0x100ed29f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x844>
100ed29d0:     	ldr	x8, [x19]
100ed29d4:     	subs	x8, x8, #0x1
100ed29d8:     	str	x8, [x19]
100ed29dc:     	b.ne	0x100ed29f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x844>
100ed29e0:     	ldr	x8, [x19, #0x8]
100ed29e4:     	ldr	x8, [x8, #0x30]
100ed29e8:     	mov	x0, x19
100ed29ec:     	blr	x8
100ed29f0:     	ldur	x8, [x29, #-0x60]
100ed29f4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed29f8:     	ldr	x9, [x9, #0x10]
100ed29fc:     	ldr	x9, [x9]
100ed2a00:     	cmp	x9, x8
100ed2a04:     	b.ne	0x100ed393c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1790>
100ed2a08:     	mov	x0, x20
100ed2a0c:     	ldp	x29, x30, [sp, #0x1c0]
100ed2a10:     	ldp	x20, x19, [sp, #0x1b0]
100ed2a14:     	ldp	x22, x21, [sp, #0x1a0]
100ed2a18:     	ldp	x24, x23, [sp, #0x190]
100ed2a1c:     	ldp	x26, x25, [sp, #0x180]
100ed2a20:     	ldp	x28, x27, [sp, #0x170]
100ed2a24:     	add	sp, sp, #0x1d0
100ed2a28:     	ret
100ed2a2c:     	ldr	x8, [x27, #0x8]
100ed2a30:     	ldr	x8, [x8, #0x30]
100ed2a34:     	mov	x0, x27
100ed2a38:     	blr	x8
100ed2a3c:     	ldr	x8, [x26]
100ed2a40:     	subs	x8, x8, #0x1
100ed2a44:     	str	x8, [x26]
100ed2a48:     	b.ne	0x100ed293c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x790>
100ed2a4c:     	ldr	x8, [x26, #0x8]
100ed2a50:     	ldr	x8, [x8, #0x30]
100ed2a54:     	mov	x0, x26
100ed2a58:     	blr	x8
100ed2a5c:     	ldr	x8, [x20]
100ed2a60:     	subs	x8, x8, #0x1
100ed2a64:     	str	x8, [x20]
100ed2a68:     	b.ne	0x100ed294c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x7a0>
100ed2a6c:     	ldr	x8, [x20, #0x8]
100ed2a70:     	ldr	x8, [x8, #0x30]
100ed2a74:     	mov	x0, x20
100ed2a78:     	blr	x8
100ed2a7c:     	ldr	x8, [x22]
100ed2a80:     	subs	x8, x8, #0x1
100ed2a84:     	str	x8, [x22]
100ed2a88:     	b.ne	0x100ed295c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x7b0>
100ed2a8c:     	ldr	x8, [x22, #0x8]
100ed2a90:     	ldr	x8, [x8, #0x30]
100ed2a94:     	mov	x0, x22
100ed2a98:     	blr	x8
100ed2a9c:     	ldr	x8, [x19]
100ed2aa0:     	subs	x8, x8, #0x1
100ed2aa4:     	str	x8, [x19]
100ed2aa8:     	b.ne	0x100ed296c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x7c0>
100ed2aac:     	ldr	x8, [x19, #0x8]
100ed2ab0:     	ldr	x8, [x8, #0x30]
100ed2ab4:     	mov	x0, x19
100ed2ab8:     	blr	x8
100ed2abc:     	b	0x100ed296c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x7c0>
100ed2ac0:     	ldr	x8, [x0, #0x8]
100ed2ac4:     	ldr	x8, [x8, #0x30]
100ed2ac8:     	blr	x8
100ed2acc:     	ldr	x8, [x20]
100ed2ad0:     	subs	x8, x8, #0x1
100ed2ad4:     	str	x8, [x20]
100ed2ad8:     	ldur	x27, [x29, #-0xc8]
100ed2adc:     	b.ne	0x100ed2774 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x5c8>
100ed2ae0:     	b	0x100ed2764 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x5b8>
100ed2ae4:     	ldr	x8, [x0, #0x8]
100ed2ae8:     	ldr	x8, [x8, #0x30]
100ed2aec:     	blr	x8
100ed2af0:     	ldr	x0, [sp, #0xc0]
100ed2af4:     	cbnz	x0, 0x100ed28dc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x730>
100ed2af8:     	b	0x100ed28ec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x740>
100ed2afc:     	ldr	x8, [x0, #0x8]
100ed2b00:     	ldr	x8, [x8, #0x30]
100ed2b04:     	blr	x8
100ed2b08:     	ldr	x0, [sp, #0xd8]
100ed2b0c:     	ldr	x8, [x0]
100ed2b10:     	subs	x8, x8, #0x1
100ed2b14:     	str	x8, [x0]
100ed2b18:     	b.ne	0x100ed290c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x760>
100ed2b1c:     	b	0x100ed2900 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x754>
100ed2b20:     	mov	x21, #0x0               ; =0
100ed2b24:     	mov	x14, #0x0               ; =0
100ed2b28:     	mov	x20, #0x0               ; =0
100ed2b2c:     	mov	x13, #0x0               ; =0
100ed2b30:     	mov	x12, #0x0               ; =0
100ed2b34:     	mov	x11, #0x0               ; =0
100ed2b38:     	mov	x23, #0x0               ; =0
100ed2b3c:     	mov	x9, #0x0                ; =0
100ed2b40:     	ldr	q0, [x25, #0x60]
100ed2b44:     	stur	q0, [x29, #-0xa0]
100ed2b48:     	ldr	x8, [x25, #0x70]
100ed2b4c:     	stur	x8, [x29, #-0x90]
100ed2b50:     	stp	xzr, xzr, [x25, #0x68]
100ed2b54:     	str	xzr, [x25, #0x60]
100ed2b58:     	mov	w1, #0x1c               ; =28
100ed2b5c:     	ldr	x10, [sp, #0xc0]
100ed2b60:     	b	0x100ed25a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x3fc>
100ed2b64:     	mov	x28, #0x0               ; =0
100ed2b68:     	mov	x23, #0x0               ; =0
100ed2b6c:     	mov	x21, #0x0               ; =0
100ed2b70:     	mov	x26, #0x0               ; =0
100ed2b74:     	mov	x27, x20
100ed2b78:     	ldr	x22, [sp, #0xb8]
100ed2b7c:     	mov	x0, x25
100ed2b80:     	mov	w1, #0x1                ; =1
100ed2b84:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100ed2b88:     	mov	x20, x0
100ed2b8c:     	stp	xzr, xzr, [sp, #0x98]
100ed2b90:     	str	xzr, [sp, #0xb0]
100ed2b94:     	ldr	x8, [x27]
100ed2b98:     	add	x8, x8, #0x1
100ed2b9c:     	str	x8, [x27]
100ed2ba0:     	ldr	x8, [x0, #0x18]
100ed2ba4:     	str	x27, [x8]
100ed2ba8:     	ldur	x27, [x29, #-0xc8]
100ed2bac:     	ldr	x8, [x25, #0x38]
100ed2bb0:     	ldr	x9, [x8, #0x8]
100ed2bb4:     	ldp	x24, x9, [x9, #0x28]
100ed2bb8:     	str	x9, [x8, #0x8]
100ed2bbc:     	mov	w8, #-0x1               ; =-1
100ed2bc0:     	str	w8, [x24, #0x40]
100ed2bc4:     	ldr	x0, [x24, #0x10]
100ed2bc8:     	cbz	x0, 0x100ed2bec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xa40>
100ed2bcc:     	str	xzr, [x24, #0x10]
100ed2bd0:     	ldr	x8, [x0]
100ed2bd4:     	subs	x8, x8, #0x1
100ed2bd8:     	str	x8, [x0]
100ed2bdc:     	b.ne	0x100ed2bec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xa40>
100ed2be0:     	ldr	x8, [x0, #0x8]
100ed2be4:     	ldr	x8, [x8, #0x30]
100ed2be8:     	blr	x8
100ed2bec:     	ldr	x8, [x24]
100ed2bf0:     	subs	x8, x8, #0x1
100ed2bf4:     	str	x8, [x24]
100ed2bf8:     	b.eq	0x100ed31f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1044>
100ed2bfc:     	str	xzr, [x24, #0x88]
100ed2c00:     	ldur	x0, [x29, #-0xd0]
100ed2c04:     	ldr	x8, [x0]
100ed2c08:     	subs	x8, x8, #0x1
100ed2c0c:     	str	x8, [x0]
100ed2c10:     	b.eq	0x100ed3218 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x106c>
100ed2c14:     	ldr	x0, [sp, #0xc0]
100ed2c18:     	ldr	x8, [x0]
100ed2c1c:     	subs	x8, x8, #0x1
100ed2c20:     	str	x8, [x0]
100ed2c24:     	b.eq	0x100ed3238 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x108c>
100ed2c28:     	ldr	x0, [sp, #0xa8]
100ed2c2c:     	ldr	x8, [x0]
100ed2c30:     	subs	x8, x8, #0x1
100ed2c34:     	str	x8, [x0]
100ed2c38:     	ldr	x24, [sp, #0xe0]
100ed2c3c:     	ldur	x25, [x29, #-0xd8]
100ed2c40:     	b.ne	0x100ed2c50 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xaa4>
100ed2c44:     	ldr	x8, [x0, #0x8]
100ed2c48:     	ldr	x8, [x8, #0x30]
100ed2c4c:     	blr	x8
100ed2c50:     	cbz	x26, 0x100ed2c74 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xac8>
100ed2c54:     	ldr	x8, [x26]
100ed2c58:     	subs	x8, x8, #0x1
100ed2c5c:     	str	x8, [x26]
100ed2c60:     	b.ne	0x100ed2c74 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xac8>
100ed2c64:     	ldr	x8, [x26, #0x8]
100ed2c68:     	ldr	x8, [x8, #0x30]
100ed2c6c:     	mov	x0, x26
100ed2c70:     	blr	x8
100ed2c74:     	cbz	x21, 0x100ed2c98 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xaec>
100ed2c78:     	ldr	x8, [x21]
100ed2c7c:     	subs	x8, x8, #0x1
100ed2c80:     	str	x8, [x21]
100ed2c84:     	b.ne	0x100ed2c98 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xaec>
100ed2c88:     	ldr	x8, [x21, #0x8]
100ed2c8c:     	ldr	x8, [x8, #0x30]
100ed2c90:     	mov	x0, x21
100ed2c94:     	blr	x8
100ed2c98:     	cbz	x23, 0x100ed2cbc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xb10>
100ed2c9c:     	ldr	x8, [x23]
100ed2ca0:     	subs	x8, x8, #0x1
100ed2ca4:     	str	x8, [x23]
100ed2ca8:     	b.ne	0x100ed2cbc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xb10>
100ed2cac:     	ldr	x8, [x23, #0x8]
100ed2cb0:     	ldr	x8, [x8, #0x30]
100ed2cb4:     	mov	x0, x23
100ed2cb8:     	blr	x8
100ed2cbc:     	cbz	x28, 0x100ed2ce0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xb34>
100ed2cc0:     	ldr	x8, [x28]
100ed2cc4:     	subs	x8, x8, #0x1
100ed2cc8:     	str	x8, [x28]
100ed2ccc:     	b.ne	0x100ed2ce0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xb34>
100ed2cd0:     	ldr	x8, [x28, #0x8]
100ed2cd4:     	ldr	x8, [x8, #0x30]
100ed2cd8:     	mov	x0, x28
100ed2cdc:     	blr	x8
100ed2ce0:     	ldr	x0, [sp, #0xa0]
100ed2ce4:     	cbz	x0, 0x100ed2d04 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xb58>
100ed2ce8:     	ldr	x8, [x0]
100ed2cec:     	subs	x8, x8, #0x1
100ed2cf0:     	str	x8, [x0]
100ed2cf4:     	b.ne	0x100ed2d04 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xb58>
100ed2cf8:     	ldr	x8, [x0, #0x8]
100ed2cfc:     	ldr	x8, [x8, #0x30]
100ed2d00:     	blr	x8
100ed2d04:     	ldr	x0, [sp, #0xb0]
100ed2d08:     	cbz	x0, 0x100ed2d28 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xb7c>
100ed2d0c:     	ldr	x8, [x0]
100ed2d10:     	subs	x8, x8, #0x1
100ed2d14:     	str	x8, [x0]
100ed2d18:     	b.ne	0x100ed2d28 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xb7c>
100ed2d1c:     	ldr	x8, [x0, #0x8]
100ed2d20:     	ldr	x8, [x8, #0x30]
100ed2d24:     	blr	x8
100ed2d28:     	ldr	x0, [sp, #0x98]
100ed2d2c:     	cbz	x0, 0x100ed2d4c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xba0>
100ed2d30:     	ldr	x8, [x0]
100ed2d34:     	subs	x8, x8, #0x1
100ed2d38:     	str	x8, [x0]
100ed2d3c:     	b.ne	0x100ed2d4c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xba0>
100ed2d40:     	ldr	x8, [x0, #0x8]
100ed2d44:     	ldr	x8, [x8, #0x30]
100ed2d48:     	blr	x8
100ed2d4c:     	ldr	x0, [sp, #0xd8]
100ed2d50:     	ldr	x8, [x0]
100ed2d54:     	subs	x8, x8, #0x1
100ed2d58:     	str	x8, [x0]
100ed2d5c:     	b.eq	0x100ed3248 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x109c>
100ed2d60:     	ldr	x8, [x27]
100ed2d64:     	subs	x8, x8, #0x1
100ed2d68:     	str	x8, [x27]
100ed2d6c:     	b.eq	0x100ed3264 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x10b8>
100ed2d70:     	ldr	x8, [x25]
100ed2d74:     	subs	x8, x8, #0x1
100ed2d78:     	str	x8, [x25]
100ed2d7c:     	b.eq	0x100ed3284 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x10d8>
100ed2d80:     	ldr	x8, [x24]
100ed2d84:     	subs	x8, x8, #0x1
100ed2d88:     	str	x8, [x24]
100ed2d8c:     	b.eq	0x100ed32a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x10f8>
100ed2d90:     	ldr	x8, [x22]
100ed2d94:     	subs	x8, x8, #0x1
100ed2d98:     	str	x8, [x22]
100ed2d9c:     	b.ne	0x100ed29d0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x824>
100ed2da0:     	b	0x100ed32c4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1118>
100ed2da4:     	ldr	x1, [x28, #0xeb8]
100ed2da8:     	ldr	x0, [x23]
100ed2dac:     	ldr	x2, [x1, #0x18]
100ed2db0:     	cmn	x2, #0x1
100ed2db4:     	ldr	x22, [sp, #0xb8]
100ed2db8:     	b.ne	0x100ed2de4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xc38>
100ed2dbc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed2dc0:     	ldr	x8, [x8, #0x2c0]
100ed2dc4:     	ldr	x8, [x8, #0x78]
100ed2dc8:     	mov	x20, x0
100ed2dcc:     	mov	x0, x1
100ed2dd0:     	mov	x21, x1
100ed2dd4:     	blr	x8
100ed2dd8:     	mov	x1, x21
100ed2ddc:     	mov	x2, x0
100ed2de0:     	mov	x0, x20
100ed2de4:     	ldr	x8, [x0, #0x20]
100ed2de8:     	ldrb	w8, [x8, #0xa]
100ed2dec:     	cbz	w8, 0x100ed3648 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x149c>
100ed2df0:     	sub	x3, x29, #0x80
100ed2df4:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100ed2df8:     	ldur	x8, [x29, #-0x80]
100ed2dfc:     	cbz	x8, 0x100ed3658 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x14ac>
100ed2e00:     	ldr	x20, [x8]
100ed2e04:     	cbz	x20, 0x100ed3658 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x14ac>
100ed2e08:     	ldr	x26, [x24, #0x18]
100ed2e0c:     	bl	0x100ed41c8 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_finite_number>
100ed2e10:     	cbz	x0, 0x100ed365c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x14b0>
100ed2e14:     	mov	x1, x0
100ed2e18:     	ldr	x8, [x24, #0x18]
100ed2e1c:     	mov	w9, #0x20               ; =32
100ed2e20:     	str	w9, [x27, #0x28]
100ed2e24:     	stp	x22, x8, [x29, #-0x80]
100ed2e28:     	sub	x2, x29, #0x80
100ed2e2c:     	mov	x0, x25
100ed2e30:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed2e34:     	cbz	x0, 0x100ed32d8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x112c>
100ed2e38:     	mov	x22, x0
100ed2e3c:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100ed2e40:     	mov	x21, x0
100ed2e44:     	ldr	x8, [x22]
100ed2e48:     	subs	x8, x8, #0x1
100ed2e4c:     	str	x8, [x22]
100ed2e50:     	b.ne	0x100ed2e64 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xcb8>
100ed2e54:     	ldr	x8, [x22, #0x8]
100ed2e58:     	ldr	x8, [x8, #0x30]
100ed2e5c:     	mov	x0, x22
100ed2e60:     	blr	x8
100ed2e64:     	cbz	x21, 0x100ed32dc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1130>
100ed2e68:     	mov	w8, #0x20               ; =32
100ed2e6c:     	str	w8, [x27, #0x28]
100ed2e70:     	stp	x26, x21, [x29, #-0x80]
100ed2e74:     	sub	x2, x29, #0x80
100ed2e78:     	mov	x0, x25
100ed2e7c:     	mov	x1, x20
100ed2e80:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed2e84:     	ldr	x8, [x21]
100ed2e88:     	subs	x8, x8, #0x1
100ed2e8c:     	str	x8, [x21]
100ed2e90:     	b.ne	0x100ed2eac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xd00>
100ed2e94:     	ldr	x8, [x21, #0x8]
100ed2e98:     	ldr	x8, [x8, #0x30]
100ed2e9c:     	mov	x20, x0
100ed2ea0:     	mov	x0, x21
100ed2ea4:     	blr	x8
100ed2ea8:     	mov	x0, x20
100ed2eac:     	ldr	x9, [sp, #0xa8]
100ed2eb0:     	ldr	x10, [sp, #0xc0]
100ed2eb4:     	cbz	x0, 0x100ed331c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1170>
100ed2eb8:     	mov	x26, x0
100ed2ebc:     	ldr	x20, [x28, #0xeb8]
100ed2ec0:     	ldr	x21, [x23]
100ed2ec4:     	ldr	x2, [x20, #0x18]
100ed2ec8:     	cmn	x2, #0x1
100ed2ecc:     	b.ne	0x100ed2ee8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xd3c>
100ed2ed0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed2ed4:     	ldr	x8, [x8, #0x2c0]
100ed2ed8:     	ldr	x8, [x8, #0x78]
100ed2edc:     	mov	x0, x20
100ed2ee0:     	blr	x8
100ed2ee4:     	mov	x2, x0
100ed2ee8:     	ldr	x8, [x21, #0x20]
100ed2eec:     	ldrb	w8, [x8, #0xa]
100ed2ef0:     	cbz	w8, 0x100ed36bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1510>
100ed2ef4:     	sub	x3, x29, #0x80
100ed2ef8:     	mov	x0, x21
100ed2efc:     	mov	x1, x20
100ed2f00:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100ed2f04:     	ldur	x8, [x29, #-0x80]
100ed2f08:     	cbz	x8, 0x100ed36d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1528>
100ed2f0c:     	ldr	x20, [x8]
100ed2f10:     	cbz	x20, 0x100ed36d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1528>
100ed2f14:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed2f18:     	ldr	x22, [x8, #0xed0]
100ed2f1c:     	bl	0x100ed41c8 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_finite_number>
100ed2f20:     	cbz	x0, 0x100ed36d8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x152c>
100ed2f24:     	mov	x1, x0
100ed2f28:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed2f2c:     	ldr	x8, [x8, #0xed8]
100ed2f30:     	mov	w23, #0x21              ; =33
100ed2f34:     	str	w23, [x27, #0x28]
100ed2f38:     	ldr	x9, [sp, #0xe0]
100ed2f3c:     	stp	x9, x8, [x29, #-0x80]
100ed2f40:     	sub	x2, x29, #0x80
100ed2f44:     	mov	x0, x25
100ed2f48:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed2f4c:     	mov	x21, x0
100ed2f50:     	cbz	x0, 0x100ed3358 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x11ac>
100ed2f54:     	str	w23, [x27, #0x28]
100ed2f58:     	stp	x22, x21, [x29, #-0x80]
100ed2f5c:     	sub	x2, x29, #0x80
100ed2f60:     	mov	x0, x25
100ed2f64:     	mov	x1, x20
100ed2f68:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed2f6c:     	mov	x20, x0
100ed2f70:     	ldr	x8, [x21]
100ed2f74:     	subs	x8, x8, #0x1
100ed2f78:     	str	x8, [x21]
100ed2f7c:     	b.ne	0x100ed2f90 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xde4>
100ed2f80:     	ldr	x8, [x21, #0x8]
100ed2f84:     	ldr	x8, [x8, #0x30]
100ed2f88:     	mov	x0, x21
100ed2f8c:     	blr	x8
100ed2f90:     	cbz	x20, 0x100ed3364 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x11b8>
100ed2f94:     	str	x20, [sp, #0x90]
100ed2f98:     	adrp	x21, 0x102626000 <__MergedGlobals.72+0x140>
100ed2f9c:     	add	x21, x21, #0xeb8
100ed2fa0:     	ldr	x0, [x21]
100ed2fa4:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed2fa8:     	mov	x20, x0
100ed2fac:     	ldr	x0, [x21, #0x28]
100ed2fb0:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed2fb4:     	mov	x22, x0
100ed2fb8:     	ldp	x23, x1, [x21, #0x30]
100ed2fbc:     	ldr	x0, [sp, #0xa8]
100ed2fc0:     	bl	0x102426e0c <_BINARY_OPERATION_MULT_OBJECT_OBJECT_FLOAT>
100ed2fc4:     	mov	x21, x0
100ed2fc8:     	cbz	x0, 0x100ed33a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x11f8>
100ed2fcc:     	mov	w8, #0x22               ; =34
100ed2fd0:     	str	w8, [x27, #0x28]
100ed2fd4:     	stp	x23, x21, [x29, #-0x80]
100ed2fd8:     	sub	x2, x29, #0x80
100ed2fdc:     	mov	x0, x25
100ed2fe0:     	mov	x1, x22
100ed2fe4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed2fe8:     	mov	x22, x0
100ed2fec:     	ldr	x8, [x21]
100ed2ff0:     	subs	x8, x8, #0x1
100ed2ff4:     	str	x8, [x21]
100ed2ff8:     	b.ne	0x100ed300c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xe60>
100ed2ffc:     	ldr	x8, [x21, #0x8]
100ed3000:     	ldr	x8, [x8, #0x30]
100ed3004:     	mov	x0, x21
100ed3008:     	blr	x8
100ed300c:     	mov	x23, x26
100ed3010:     	cbz	x22, 0x100ed33e4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1238>
100ed3014:     	ldr	x0, [sp, #0xc0]
100ed3018:     	mov	x1, x22
100ed301c:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
100ed3020:     	mov	x21, x0
100ed3024:     	ldr	x8, [x22]
100ed3028:     	subs	x8, x8, #0x1
100ed302c:     	str	x8, [x22]
100ed3030:     	b.ne	0x100ed3044 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xe98>
100ed3034:     	ldr	x8, [x22, #0x8]
100ed3038:     	ldr	x8, [x8, #0x30]
100ed303c:     	mov	x0, x22
100ed3040:     	blr	x8
100ed3044:     	cbz	x21, 0x100ed33e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x123c>
100ed3048:     	mov	w8, #0x22               ; =34
100ed304c:     	str	w8, [x27, #0x28]
100ed3050:     	ldur	x8, [x29, #-0xd0]
100ed3054:     	stp	x8, x21, [x29, #-0x80]
100ed3058:     	sub	x2, x29, #0x80
100ed305c:     	mov	x0, x25
100ed3060:     	mov	x1, x20
100ed3064:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed3068:     	mov	x20, x0
100ed306c:     	ldr	x8, [x21]
100ed3070:     	subs	x8, x8, #0x1
100ed3074:     	str	x8, [x21]
100ed3078:     	b.ne	0x100ed308c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xee0>
100ed307c:     	ldr	x8, [x21, #0x8]
100ed3080:     	ldr	x8, [x8, #0x30]
100ed3084:     	mov	x0, x21
100ed3088:     	blr	x8
100ed308c:     	str	x20, [sp, #0x88]
100ed3090:     	cbz	x20, 0x100ed3488 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x12dc>
100ed3094:     	adrp	x20, 0x102626000 <__MergedGlobals.72+0x140>
100ed3098:     	add	x20, x20, #0xeb8
100ed309c:     	ldr	x0, [x20, #0x28]
100ed30a0:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed30a4:     	str	x0, [sp, #0xb0]
100ed30a8:     	ldr	x0, [x20]
100ed30ac:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed30b0:     	mov	x21, x0
100ed30b4:     	ldr	x23, [x24, #0x28]
100ed30b8:     	bl	0x100ed41c8 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_finite_number>
100ed30bc:     	cbz	x0, 0x100ed39a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x17fc>
100ed30c0:     	mov	x1, x0
100ed30c4:     	mov	w22, #0x25              ; =37
100ed30c8:     	str	w22, [x27, #0x28]
100ed30cc:     	mov	x0, x25
100ed30d0:     	mov	x2, x19
100ed30d4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ed30d8:     	mov	x20, x0
100ed30dc:     	cbz	x0, 0x100ed34ec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1340>
100ed30e0:     	str	w22, [x27, #0x28]
100ed30e4:     	stp	x23, x20, [x29, #-0x80]
100ed30e8:     	sub	x2, x29, #0x80
100ed30ec:     	mov	x0, x25
100ed30f0:     	mov	x1, x21
100ed30f4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed30f8:     	mov	x23, x0
100ed30fc:     	ldr	x8, [x20]
100ed3100:     	subs	x8, x8, #0x1
100ed3104:     	str	x8, [x20]
100ed3108:     	b.ne	0x100ed311c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xf70>
100ed310c:     	ldr	x8, [x20, #0x8]
100ed3110:     	ldr	x8, [x8, #0x30]
100ed3114:     	mov	x0, x20
100ed3118:     	blr	x8
100ed311c:     	cbz	x23, 0x100ed34f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x134c>
100ed3120:     	ldur	x0, [x29, #-0xd0]
100ed3124:     	mov	x1, x23
100ed3128:     	bl	0x1024238a0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_OBJECT>
100ed312c:     	mov	x21, x0
100ed3130:     	ldr	x8, [x23]
100ed3134:     	subs	x8, x8, #0x1
100ed3138:     	str	x8, [x23]
100ed313c:     	b.ne	0x100ed3150 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xfa4>
100ed3140:     	ldr	x8, [x23, #0x8]
100ed3144:     	ldr	x8, [x8, #0x30]
100ed3148:     	mov	x0, x23
100ed314c:     	blr	x8
100ed3150:     	cbz	x21, 0x100ed34fc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1350>
100ed3154:     	mov	w8, #0x23               ; =35
100ed3158:     	mov	x22, x27
100ed315c:     	str	w8, [x27, #0x28]
100ed3160:     	ldr	x8, [sp, #0x88]
100ed3164:     	stp	x8, x21, [x29, #-0x80]
100ed3168:     	sub	x2, x29, #0x80
100ed316c:     	mov	x0, x25
100ed3170:     	ldr	x1, [sp, #0xb0]
100ed3174:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed3178:     	str	x0, [sp, #0x80]
100ed317c:     	ldr	x8, [x21]
100ed3180:     	subs	x8, x8, #0x1
100ed3184:     	str	x8, [x21]
100ed3188:     	b.ne	0x100ed319c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xff0>
100ed318c:     	ldr	x8, [x21, #0x8]
100ed3190:     	ldr	x8, [x8, #0x30]
100ed3194:     	mov	x0, x21
100ed3198:     	blr	x8
100ed319c:     	ldr	x8, [sp, #0x80]
100ed31a0:     	cbz	x8, 0x100ed3538 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x138c>
100ed31a4:     	ldr	x1, [x24, #0x18]
100ed31a8:     	mov	x0, x26
100ed31ac:     	bl	0x10257fa44 <_RICH_COMPARE_EQ_NBOOL_OBJECT_LONG>
100ed31b0:     	cmp	w0, #0x1
100ed31b4:     	b.eq	0x100ed3580 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x13d4>
100ed31b8:     	cmn	w0, #0x1
100ed31bc:     	b.ne	0x100ed3598 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x13ec>
100ed31c0:     	mov	x21, #0x0               ; =0
100ed31c4:     	mov	x14, #0x0               ; =0
100ed31c8:     	mov	x20, #0x0               ; =0
100ed31cc:     	ldr	x25, [sp, #0xd0]
100ed31d0:     	ldr	q0, [x25, #0x60]
100ed31d4:     	stur	q0, [x29, #-0xa0]
100ed31d8:     	ldr	x8, [x25, #0x70]
100ed31dc:     	stur	x8, [x29, #-0x90]
100ed31e0:     	stp	xzr, xzr, [x25, #0x68]
100ed31e4:     	str	xzr, [x25, #0x60]
100ed31e8:     	mov	w1, #0x27               ; =39
100ed31ec:     	b	0x100ed3920 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1774>
100ed31f0:     	ldr	x8, [x24, #0x8]
100ed31f4:     	ldr	x8, [x8, #0x30]
100ed31f8:     	mov	x0, x24
100ed31fc:     	blr	x8
100ed3200:     	str	xzr, [x24, #0x88]
100ed3204:     	ldur	x0, [x29, #-0xd0]
100ed3208:     	ldr	x8, [x0]
100ed320c:     	subs	x8, x8, #0x1
100ed3210:     	str	x8, [x0]
100ed3214:     	b.ne	0x100ed2c14 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xa68>
100ed3218:     	ldr	x8, [x0, #0x8]
100ed321c:     	ldr	x8, [x8, #0x30]
100ed3220:     	blr	x8
100ed3224:     	ldr	x0, [sp, #0xc0]
100ed3228:     	ldr	x8, [x0]
100ed322c:     	subs	x8, x8, #0x1
100ed3230:     	str	x8, [x0]
100ed3234:     	b.ne	0x100ed2c28 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xa7c>
100ed3238:     	ldr	x8, [x0, #0x8]
100ed323c:     	ldr	x8, [x8, #0x30]
100ed3240:     	blr	x8
100ed3244:     	b	0x100ed2c28 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xa7c>
100ed3248:     	ldr	x8, [x0, #0x8]
100ed324c:     	ldr	x8, [x8, #0x30]
100ed3250:     	blr	x8
100ed3254:     	ldr	x8, [x27]
100ed3258:     	subs	x8, x8, #0x1
100ed325c:     	str	x8, [x27]
100ed3260:     	b.ne	0x100ed2d70 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xbc4>
100ed3264:     	ldr	x8, [x27, #0x8]
100ed3268:     	ldr	x8, [x8, #0x30]
100ed326c:     	mov	x0, x27
100ed3270:     	blr	x8
100ed3274:     	ldr	x8, [x25]
100ed3278:     	subs	x8, x8, #0x1
100ed327c:     	str	x8, [x25]
100ed3280:     	b.ne	0x100ed2d80 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xbd4>
100ed3284:     	ldr	x8, [x25, #0x8]
100ed3288:     	ldr	x8, [x8, #0x30]
100ed328c:     	mov	x0, x25
100ed3290:     	blr	x8
100ed3294:     	ldr	x8, [x24]
100ed3298:     	subs	x8, x8, #0x1
100ed329c:     	str	x8, [x24]
100ed32a0:     	b.ne	0x100ed2d90 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xbe4>
100ed32a4:     	ldr	x8, [x24, #0x8]
100ed32a8:     	ldr	x8, [x8, #0x30]
100ed32ac:     	mov	x0, x24
100ed32b0:     	blr	x8
100ed32b4:     	ldr	x8, [x22]
100ed32b8:     	subs	x8, x8, #0x1
100ed32bc:     	str	x8, [x22]
100ed32c0:     	b.ne	0x100ed29d0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x824>
100ed32c4:     	ldr	x8, [x22, #0x8]
100ed32c8:     	ldr	x8, [x8, #0x30]
100ed32cc:     	mov	x0, x22
100ed32d0:     	blr	x8
100ed32d4:     	b	0x100ed29d0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x824>
100ed32d8:     	mov	x21, #0x0               ; =0
100ed32dc:     	mov	x14, #0x0               ; =0
100ed32e0:     	mov	x20, #0x0               ; =0
100ed32e4:     	mov	x13, #0x0               ; =0
100ed32e8:     	mov	x12, #0x0               ; =0
100ed32ec:     	mov	x11, #0x0               ; =0
100ed32f0:     	mov	x23, #0x0               ; =0
100ed32f4:     	ldr	q0, [x25, #0x60]
100ed32f8:     	stur	q0, [x29, #-0xa0]
100ed32fc:     	ldr	x8, [x25, #0x70]
100ed3300:     	stur	x8, [x29, #-0x90]
100ed3304:     	stp	xzr, xzr, [x25, #0x68]
100ed3308:     	str	xzr, [x25, #0x60]
100ed330c:     	mov	w1, #0x20               ; =32
100ed3310:     	ldr	x9, [sp, #0xa8]
100ed3314:     	ldr	x10, [sp, #0xc0]
100ed3318:     	b	0x100ed25a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x3fc>
100ed331c:     	mov	x21, #0x0               ; =0
100ed3320:     	mov	x14, #0x0               ; =0
100ed3324:     	mov	x20, #0x0               ; =0
100ed3328:     	mov	x13, #0x0               ; =0
100ed332c:     	mov	x12, #0x0               ; =0
100ed3330:     	mov	x11, #0x0               ; =0
100ed3334:     	mov	x23, #0x0               ; =0
100ed3338:     	ldr	q0, [x25, #0x60]
100ed333c:     	stur	q0, [x29, #-0xa0]
100ed3340:     	ldr	x8, [x25, #0x70]
100ed3344:     	stur	x8, [x29, #-0x90]
100ed3348:     	stp	xzr, xzr, [x25, #0x68]
100ed334c:     	str	xzr, [x25, #0x60]
100ed3350:     	mov	w1, #0x20               ; =32
100ed3354:     	b	0x100ed25a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x3fc>
100ed3358:     	mov	x14, #0x0               ; =0
100ed335c:     	mov	x20, #0x0               ; =0
100ed3360:     	b	0x100ed336c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x11c0>
100ed3364:     	mov	x21, #0x0               ; =0
100ed3368:     	mov	x14, #0x0               ; =0
100ed336c:     	mov	x13, #0x0               ; =0
100ed3370:     	mov	x12, #0x0               ; =0
100ed3374:     	mov	x11, #0x0               ; =0
100ed3378:     	ldr	q0, [x25, #0x60]
100ed337c:     	stur	q0, [x29, #-0xa0]
100ed3380:     	ldr	x8, [x25, #0x70]
100ed3384:     	stur	x8, [x29, #-0x90]
100ed3388:     	stp	xzr, xzr, [x25, #0x68]
100ed338c:     	str	xzr, [x25, #0x60]
100ed3390:     	mov	w1, #0x21               ; =33
100ed3394:     	ldr	x9, [sp, #0xa8]
100ed3398:     	ldr	x10, [sp, #0xc0]
100ed339c:     	mov	x23, x26
100ed33a0:     	b	0x100ed25a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x3fc>
100ed33a4:     	mov	x14, #0x0               ; =0
100ed33a8:     	mov	x20, #0x0               ; =0
100ed33ac:     	mov	x13, #0x0               ; =0
100ed33b0:     	mov	x12, #0x0               ; =0
100ed33b4:     	ldr	q0, [x25, #0x60]
100ed33b8:     	stur	q0, [x29, #-0xa0]
100ed33bc:     	ldr	x8, [x25, #0x70]
100ed33c0:     	stur	x8, [x29, #-0x90]
100ed33c4:     	stp	xzr, xzr, [x25, #0x68]
100ed33c8:     	str	xzr, [x25, #0x60]
100ed33cc:     	mov	w1, #0x22               ; =34
100ed33d0:     	ldr	x9, [sp, #0xa8]
100ed33d4:     	ldr	x10, [sp, #0xc0]
100ed33d8:     	mov	x23, x26
100ed33dc:     	ldr	x11, [sp, #0x90]
100ed33e0:     	b	0x100ed25a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x3fc>
100ed33e4:     	mov	x21, #0x0               ; =0
100ed33e8:     	mov	x14, #0x0               ; =0
100ed33ec:     	mov	x20, #0x0               ; =0
100ed33f0:     	mov	x13, #0x0               ; =0
100ed33f4:     	mov	x12, #0x0               ; =0
100ed33f8:     	ldr	q0, [x25, #0x60]
100ed33fc:     	stur	q0, [x29, #-0xa0]
100ed3400:     	ldr	x8, [x25, #0x70]
100ed3404:     	stur	x8, [x29, #-0x90]
100ed3408:     	stp	xzr, xzr, [x25, #0x68]
100ed340c:     	str	xzr, [x25, #0x60]
100ed3410:     	mov	w1, #0x22               ; =34
100ed3414:     	ldr	x9, [sp, #0xa8]
100ed3418:     	ldr	x10, [sp, #0xc0]
100ed341c:     	ldr	x11, [sp, #0x90]
100ed3420:     	b	0x100ed25a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x3fc>
100ed3424:     	sub	x3, x29, #0x80
100ed3428:     	mov	x0, x21
100ed342c:     	mov	x1, x20
100ed3430:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100ed3434:     	str	x22, [sp, #0xb8]
100ed3438:     	ldur	x8, [x29, #-0x80]
100ed343c:     	cbnz	x8, 0x100ed2344 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x198>
100ed3440:     	bl	0x1024c60a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times.cold.4>
100ed3444:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed3448:     	ldr	x2, [x8, #0xec0]
100ed344c:     	sub	x1, x29, #0xa0
100ed3450:     	mov	x0, x25
100ed3454:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ed3458:     	stur	xzr, [x29, #-0xd0]
100ed345c:     	mov	x21, #0x0               ; =0
100ed3460:     	mov	x14, #0x0               ; =0
100ed3464:     	mov	x20, #0x0               ; =0
100ed3468:     	mov	x13, #0x0               ; =0
100ed346c:     	mov	x12, #0x0               ; =0
100ed3470:     	mov	x11, #0x0               ; =0
100ed3474:     	mov	x23, #0x0               ; =0
100ed3478:     	mov	x9, #0x0                ; =0
100ed347c:     	mov	x10, #0x0               ; =0
100ed3480:     	mov	w1, #0x1a               ; =26
100ed3484:     	b	0x100ed25a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x3fc>
100ed3488:     	mov	x21, #0x0               ; =0
100ed348c:     	mov	x14, #0x0               ; =0
100ed3490:     	b	0x100ed33ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1200>
100ed3494:     	sub	x3, x29, #0x80
100ed3498:     	mov	x0, x21
100ed349c:     	mov	x1, x20
100ed34a0:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100ed34a4:     	ldur	x8, [x29, #-0x80]
100ed34a8:     	cbnz	x8, 0x100ed240c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x260>
100ed34ac:     	bl	0x1024c6094 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times.cold.3>
100ed34b0:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed34b4:     	ldr	x2, [x8, #0xec0]
100ed34b8:     	sub	x1, x29, #0xa0
100ed34bc:     	mov	x0, x25
100ed34c0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ed34c4:     	mov	x21, #0x0               ; =0
100ed34c8:     	mov	x14, #0x0               ; =0
100ed34cc:     	mov	x20, #0x0               ; =0
100ed34d0:     	mov	x13, #0x0               ; =0
100ed34d4:     	mov	x12, #0x0               ; =0
100ed34d8:     	mov	x11, #0x0               ; =0
100ed34dc:     	mov	x23, #0x0               ; =0
100ed34e0:     	mov	x9, #0x0                ; =0
100ed34e4:     	mov	x10, #0x0               ; =0
100ed34e8:     	b	0x100ed25a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x3f8>
100ed34ec:     	mov	x21, #0x0               ; =0
100ed34f0:     	mov	x14, #0x0               ; =0
100ed34f4:     	b	0x100ed3504 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1358>
100ed34f8:     	mov	x21, #0x0               ; =0
100ed34fc:     	mov	x14, #0x0               ; =0
100ed3500:     	mov	x20, #0x0               ; =0
100ed3504:     	mov	x13, #0x0               ; =0
100ed3508:     	ldr	q0, [x25, #0x60]
100ed350c:     	stur	q0, [x29, #-0xa0]
100ed3510:     	ldr	x8, [x25, #0x70]
100ed3514:     	stur	x8, [x29, #-0x90]
100ed3518:     	stp	xzr, xzr, [x25, #0x68]
100ed351c:     	str	xzr, [x25, #0x60]
100ed3520:     	mov	w1, #0x25               ; =37
100ed3524:     	ldr	x9, [sp, #0xa8]
100ed3528:     	ldr	x10, [sp, #0xc0]
100ed352c:     	mov	x23, x26
100ed3530:     	ldp	x12, x11, [sp, #0x88]
100ed3534:     	b	0x100ed25a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x3fc>
100ed3538:     	mov	x21, #0x0               ; =0
100ed353c:     	mov	x14, #0x0               ; =0
100ed3540:     	mov	x20, #0x0               ; =0
100ed3544:     	mov	x13, #0x0               ; =0
100ed3548:     	ldr	x25, [sp, #0xd0]
100ed354c:     	ldr	q0, [x25, #0x60]
100ed3550:     	stur	q0, [x29, #-0xa0]
100ed3554:     	ldr	x8, [x25, #0x70]
100ed3558:     	stur	x8, [x29, #-0x90]
100ed355c:     	stp	xzr, xzr, [x25, #0x68]
100ed3560:     	str	xzr, [x25, #0x60]
100ed3564:     	mov	w1, #0x23               ; =35
100ed3568:     	ldr	x9, [sp, #0xa8]
100ed356c:     	ldr	x10, [sp, #0xc0]
100ed3570:     	mov	x23, x26
100ed3574:     	ldp	x12, x11, [sp, #0x88]
100ed3578:     	mov	x27, x22
100ed357c:     	b	0x100ed25a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x3fc>
100ed3580:     	ldp	x27, x23, [sp, #0x80]
100ed3584:     	mov	x28, x27
100ed3588:     	ldr	x22, [sp, #0xb8]
100ed358c:     	ldr	x21, [sp, #0x90]
100ed3590:     	ldr	x25, [sp, #0xd0]
100ed3594:     	b	0x100ed2b7c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x9d0>
100ed3598:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed359c:     	ldr	x0, [x8, #0xee0]
100ed35a0:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed35a4:     	mov	x23, x0
100ed35a8:     	ldr	x1, [x24, #0x18]
100ed35ac:     	mov	x0, x26
100ed35b0:     	bl	0x102429ff4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_LONG>
100ed35b4:     	mov	x20, x0
100ed35b8:     	cbz	x0, 0x100ed3690 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x14e4>
100ed35bc:     	ldr	x0, [x28, #0xeb8]
100ed35c0:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed35c4:     	mov	x25, x0
100ed35c8:     	ldr	x27, [x24, #0x18]
100ed35cc:     	bl	0x100ed1efc <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$math>
100ed35d0:     	cbz	x0, 0x100ed3ed4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1d28>
100ed35d4:     	mov	x1, x0
100ed35d8:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed35dc:     	ldr	x2, [x8, #0xef8]
100ed35e0:     	ldr	x0, [sp, #0xd0]
100ed35e4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ed35e8:     	cbz	x0, 0x100ed38d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1728>
100ed35ec:     	mov	x28, x0
100ed35f0:     	ldr	x0, [sp, #0xa8]
100ed35f4:     	ldr	x1, [sp, #0x90]
100ed35f8:     	bl	0x10242c198 <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_OBJECT>
100ed35fc:     	cbz	x0, 0x100ed3708 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x155c>
100ed3600:     	mov	x21, x0
100ed3604:     	mov	w8, #0x2c               ; =44
100ed3608:     	str	w8, [x22, #0x28]
100ed360c:     	ldr	x0, [sp, #0xd0]
100ed3610:     	mov	x1, x28
100ed3614:     	mov	x2, x21
100ed3618:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ed361c:     	mov	x24, x0
100ed3620:     	ldr	x8, [x28]
100ed3624:     	subs	x8, x8, #0x1
100ed3628:     	str	x8, [x28]
100ed362c:     	b.eq	0x100ed3764 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x15b8>
100ed3630:     	ldr	x8, [x21]
100ed3634:     	subs	x8, x8, #0x1
100ed3638:     	str	x8, [x21]
100ed363c:     	b.eq	0x100ed3784 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x15d8>
100ed3640:     	cbnz	x24, 0x100ed3798 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x15ec>
100ed3644:     	b	0x100ed38d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1728>
100ed3648:     	sub	x3, x29, #0x80
100ed364c:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100ed3650:     	ldur	x8, [x29, #-0x80]
100ed3654:     	cbnz	x8, 0x100ed2e00 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xc54>
100ed3658:     	bl	0x1024c6084 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times.cold.2>
100ed365c:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed3660:     	ldr	x2, [x8, #0xec0]
100ed3664:     	sub	x1, x29, #0xa0
100ed3668:     	mov	x0, x25
100ed366c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ed3670:     	mov	x21, #0x0               ; =0
100ed3674:     	mov	x14, #0x0               ; =0
100ed3678:     	mov	x20, #0x0               ; =0
100ed367c:     	mov	x13, #0x0               ; =0
100ed3680:     	mov	x12, #0x0               ; =0
100ed3684:     	mov	x11, #0x0               ; =0
100ed3688:     	mov	x23, #0x0               ; =0
100ed368c:     	b	0x100ed330c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1160>
100ed3690:     	mov	x21, #0x0               ; =0
100ed3694:     	mov	x14, #0x0               ; =0
100ed3698:     	ldr	x25, [sp, #0xd0]
100ed369c:     	ldr	q0, [x25, #0x60]
100ed36a0:     	stur	q0, [x29, #-0xa0]
100ed36a4:     	ldr	x8, [x25, #0x70]
100ed36a8:     	stur	x8, [x29, #-0x90]
100ed36ac:     	stp	xzr, xzr, [x25, #0x68]
100ed36b0:     	str	xzr, [x25, #0x60]
100ed36b4:     	mov	w1, #0x2b               ; =43
100ed36b8:     	b	0x100ed3920 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1774>
100ed36bc:     	sub	x3, x29, #0x80
100ed36c0:     	mov	x0, x21
100ed36c4:     	mov	x1, x20
100ed36c8:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100ed36cc:     	ldur	x8, [x29, #-0x80]
100ed36d0:     	cbnz	x8, 0x100ed2f0c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xd60>
100ed36d4:     	bl	0x1024c6074 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times.cold.1>
100ed36d8:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed36dc:     	ldr	x2, [x8, #0xec0]
100ed36e0:     	sub	x1, x29, #0xa0
100ed36e4:     	mov	x0, x25
100ed36e8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ed36ec:     	mov	x21, #0x0               ; =0
100ed36f0:     	mov	x14, #0x0               ; =0
100ed36f4:     	mov	x20, #0x0               ; =0
100ed36f8:     	mov	x13, #0x0               ; =0
100ed36fc:     	mov	x12, #0x0               ; =0
100ed3700:     	mov	x11, #0x0               ; =0
100ed3704:     	b	0x100ed3390 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x11e4>
100ed3708:     	ldr	x9, [sp, #0xd0]
100ed370c:     	ldr	q0, [x9, #0x60]
100ed3710:     	stur	q0, [x29, #-0xa0]
100ed3714:     	ldr	x8, [x9, #0x70]
100ed3718:     	stur	x8, [x29, #-0x90]
100ed371c:     	stp	xzr, xzr, [x9, #0x68]
100ed3720:     	str	xzr, [x9, #0x60]
100ed3724:     	ldr	x8, [x20]
100ed3728:     	subs	x8, x8, #0x1
100ed372c:     	str	x8, [x20]
100ed3730:     	b.ne	0x100ed3744 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1598>
100ed3734:     	ldr	x8, [x20, #0x8]
100ed3738:     	ldr	x8, [x8, #0x30]
100ed373c:     	mov	x0, x20
100ed3740:     	blr	x8
100ed3744:     	ldr	x8, [x28]
100ed3748:     	subs	x8, x8, #0x1
100ed374c:     	str	x8, [x28]
100ed3750:     	b.ne	0x100ed3910 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1764>
100ed3754:     	ldr	x8, [x28, #0x8]
100ed3758:     	ldr	x8, [x8, #0x30]
100ed375c:     	mov	x0, x28
100ed3760:     	b	0x100ed390c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1760>
100ed3764:     	ldr	x8, [x28, #0x8]
100ed3768:     	ldr	x8, [x8, #0x30]
100ed376c:     	mov	x0, x28
100ed3770:     	blr	x8
100ed3774:     	ldr	x8, [x21]
100ed3778:     	subs	x8, x8, #0x1
100ed377c:     	str	x8, [x21]
100ed3780:     	b.ne	0x100ed3640 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1494>
100ed3784:     	ldr	x8, [x21, #0x8]
100ed3788:     	ldr	x8, [x8, #0x30]
100ed378c:     	mov	x0, x21
100ed3790:     	blr	x8
100ed3794:     	cbz	x24, 0x100ed38d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1728>
100ed3798:     	mov	x0, x24
100ed379c:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100ed37a0:     	mov	x28, x0
100ed37a4:     	ldr	x8, [x24]
100ed37a8:     	subs	x8, x8, #0x1
100ed37ac:     	str	x8, [x24]
100ed37b0:     	b.ne	0x100ed37c4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1618>
100ed37b4:     	ldr	x8, [x24, #0x8]
100ed37b8:     	ldr	x8, [x8, #0x30]
100ed37bc:     	mov	x0, x24
100ed37c0:     	blr	x8
100ed37c4:     	cbz	x28, 0x100ed38d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1728>
100ed37c8:     	mov	w8, #0x2c               ; =44
100ed37cc:     	str	w8, [x22, #0x28]
100ed37d0:     	stp	x27, x28, [x29, #-0x80]
100ed37d4:     	sub	x2, x29, #0x80
100ed37d8:     	ldr	x0, [sp, #0xd0]
100ed37dc:     	mov	x1, x25
100ed37e0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed37e4:     	mov	x24, x0
100ed37e8:     	ldr	x8, [x28]
100ed37ec:     	subs	x8, x8, #0x1
100ed37f0:     	str	x8, [x28]
100ed37f4:     	b.ne	0x100ed3808 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x165c>
100ed37f8:     	ldr	x8, [x28, #0x8]
100ed37fc:     	ldr	x8, [x8, #0x30]
100ed3800:     	mov	x0, x28
100ed3804:     	blr	x8
100ed3808:     	cbz	x24, 0x100ed38d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1728>
100ed380c:     	mov	w8, #0x2a               ; =42
100ed3810:     	str	w8, [x22, #0x28]
100ed3814:     	stp	x20, x24, [x29, #-0x80]
100ed3818:     	sub	x2, x29, #0x80
100ed381c:     	ldr	x0, [sp, #0xd0]
100ed3820:     	mov	x1, x23
100ed3824:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed3828:     	str	x0, [sp, #0xa0]
100ed382c:     	ldr	x8, [x20]
100ed3830:     	subs	x8, x8, #0x1
100ed3834:     	str	x8, [x20]
100ed3838:     	b.eq	0x100ed3940 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1794>
100ed383c:     	ldr	x8, [x24]
100ed3840:     	subs	x8, x8, #0x1
100ed3844:     	str	x8, [x24]
100ed3848:     	b.eq	0x100ed3960 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x17b4>
100ed384c:     	ldr	x8, [sp, #0xa0]
100ed3850:     	cbz	x8, 0x100ed3978 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x17cc>
100ed3854:     	ldr	x20, [sp, #0xd0]
100ed3858:     	mov	x0, x20
100ed385c:     	mov	w1, #0x1                ; =1
100ed3860:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100ed3864:     	ldr	x9, [sp, #0x80]
100ed3868:     	ldr	x8, [x9]
100ed386c:     	add	x8, x8, #0x1
100ed3870:     	str	x8, [x9]
100ed3874:     	str	x0, [sp, #0xb0]
100ed3878:     	ldr	x8, [x0, #0x18]
100ed387c:     	str	x9, [x8]
100ed3880:     	mov	x0, x20
100ed3884:     	ldr	x1, [sp, #0xa0]
100ed3888:     	bl	0x10256f66c <_BUILTIN_XRANGE1>
100ed388c:     	cbnz	x0, 0x100ed39d0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1824>
100ed3890:     	mov	x21, #0x0               ; =0
100ed3894:     	ldr	x25, [sp, #0xd0]
100ed3898:     	ldr	q0, [x25, #0x60]
100ed389c:     	stur	q0, [x29, #-0xa0]
100ed38a0:     	ldr	x8, [x25, #0x70]
100ed38a4:     	stur	x8, [x29, #-0x90]
100ed38a8:     	stp	xzr, xzr, [x25, #0x68]
100ed38ac:     	str	xzr, [x25, #0x60]
100ed38b0:     	mov	w1, #0x2f               ; =47
100ed38b4:     	ldp	x9, x14, [sp, #0xa8]
100ed38b8:     	ldr	x10, [sp, #0xc0]
100ed38bc:     	mov	x23, x26
100ed38c0:     	ldp	x12, x11, [sp, #0x88]
100ed38c4:     	ldr	x13, [sp, #0x80]
100ed38c8:     	mov	x27, x22
100ed38cc:     	ldr	x20, [sp, #0xa0]
100ed38d0:     	b	0x100ed25a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x3fc>
100ed38d4:     	ldr	x9, [sp, #0xd0]
100ed38d8:     	ldr	q0, [x9, #0x60]
100ed38dc:     	stur	q0, [x29, #-0xa0]
100ed38e0:     	ldr	x8, [x9, #0x70]
100ed38e4:     	stur	x8, [x29, #-0x90]
100ed38e8:     	stp	xzr, xzr, [x9, #0x68]
100ed38ec:     	str	xzr, [x9, #0x60]
100ed38f0:     	ldr	x8, [x20]
100ed38f4:     	subs	x8, x8, #0x1
100ed38f8:     	str	x8, [x20]
100ed38fc:     	b.ne	0x100ed3910 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1764>
100ed3900:     	ldr	x8, [x20, #0x8]
100ed3904:     	ldr	x8, [x8, #0x30]
100ed3908:     	mov	x0, x20
100ed390c:     	blr	x8
100ed3910:     	mov	x21, #0x0               ; =0
100ed3914:     	mov	x14, #0x0               ; =0
100ed3918:     	mov	x20, #0x0               ; =0
100ed391c:     	mov	w1, #0x2c               ; =44
100ed3920:     	ldr	x9, [sp, #0xa8]
100ed3924:     	ldr	x10, [sp, #0xc0]
100ed3928:     	mov	x23, x26
100ed392c:     	ldp	x12, x11, [sp, #0x88]
100ed3930:     	ldr	x13, [sp, #0x80]
100ed3934:     	mov	x27, x22
100ed3938:     	b	0x100ed25a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x3fc>
100ed393c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100ed3940:     	ldr	x8, [x20, #0x8]
100ed3944:     	ldr	x8, [x8, #0x30]
100ed3948:     	mov	x0, x20
100ed394c:     	blr	x8
100ed3950:     	ldr	x8, [x24]
100ed3954:     	subs	x8, x8, #0x1
100ed3958:     	str	x8, [x24]
100ed395c:     	b.ne	0x100ed384c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x16a0>
100ed3960:     	ldr	x8, [x24, #0x8]
100ed3964:     	ldr	x8, [x8, #0x30]
100ed3968:     	mov	x0, x24
100ed396c:     	blr	x8
100ed3970:     	ldr	x8, [sp, #0xa0]
100ed3974:     	cbnz	x8, 0x100ed3854 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x16a8>
100ed3978:     	mov	x21, #0x0               ; =0
100ed397c:     	mov	x14, #0x0               ; =0
100ed3980:     	mov	x20, #0x0               ; =0
100ed3984:     	ldr	x25, [sp, #0xd0]
100ed3988:     	ldr	q0, [x25, #0x60]
100ed398c:     	stur	q0, [x29, #-0xa0]
100ed3990:     	ldr	x8, [x25, #0x70]
100ed3994:     	stur	x8, [x29, #-0x90]
100ed3998:     	stp	xzr, xzr, [x25, #0x68]
100ed399c:     	str	xzr, [x25, #0x60]
100ed39a0:     	mov	w1, #0x2a               ; =42
100ed39a4:     	b	0x100ed3920 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1774>
100ed39a8:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed39ac:     	ldr	x2, [x8, #0xec0]
100ed39b0:     	sub	x1, x29, #0xa0
100ed39b4:     	mov	x0, x25
100ed39b8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ed39bc:     	mov	x21, #0x0               ; =0
100ed39c0:     	mov	x14, #0x0               ; =0
100ed39c4:     	mov	x20, #0x0               ; =0
100ed39c8:     	mov	x13, #0x0               ; =0
100ed39cc:     	b	0x100ed3520 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1374>
100ed39d0:     	mov	x20, x0
100ed39d4:     	bl	0x1024c5b48 <_MAKE_ITERATOR>
100ed39d8:     	mov	x23, x0
100ed39dc:     	ldr	x8, [x20]
100ed39e0:     	subs	x8, x8, #0x1
100ed39e4:     	str	x8, [x20]
100ed39e8:     	b.ne	0x100ed39fc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1850>
100ed39ec:     	ldr	x8, [x20, #0x8]
100ed39f0:     	ldr	x8, [x8, #0x30]
100ed39f4:     	mov	x0, x20
100ed39f8:     	blr	x8
100ed39fc:     	cbz	x23, 0x100ed3890 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x16e4>
100ed3a00:     	mov	x21, #0x0               ; =0
100ed3a04:     	mov	w25, #0x33              ; =51
100ed3a08:     	str	x21, [sp, #0x98]
100ed3a0c:     	ldr	x8, [x23, #0x8]
100ed3a10:     	ldr	x8, [x8, #0xe0]
100ed3a14:     	mov	x0, x23
100ed3a18:     	blr	x8
100ed3a1c:     	cbz	x0, 0x100ed3f20 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1d74>
100ed3a20:     	mov	x21, x0
100ed3a24:     	ldr	x8, [sp, #0x98]
100ed3a28:     	cbz	x8, 0x100ed3a84 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x18d8>
100ed3a2c:     	ldr	x9, [sp, #0x98]
100ed3a30:     	ldr	x8, [x9]
100ed3a34:     	subs	x8, x8, #0x1
100ed3a38:     	str	x8, [x9]
100ed3a3c:     	b.ne	0x100ed3a50 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x18a4>
100ed3a40:     	ldr	x0, [sp, #0x98]
100ed3a44:     	ldr	x8, [x0, #0x8]
100ed3a48:     	ldr	x8, [x8, #0x30]
100ed3a4c:     	blr	x8
100ed3a50:     	ldr	x8, [x21]
100ed3a54:     	add	x8, x8, #0x1
100ed3a58:     	str	x8, [x21]
100ed3a5c:     	ldr	x9, [sp, #0x98]
100ed3a60:     	ldr	x8, [x9]
100ed3a64:     	subs	x8, x8, #0x1
100ed3a68:     	str	x8, [x9]
100ed3a6c:     	b.ne	0x100ed3a90 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x18e4>
100ed3a70:     	ldr	x0, [sp, #0x98]
100ed3a74:     	ldr	x8, [x0, #0x8]
100ed3a78:     	ldr	x8, [x8, #0x30]
100ed3a7c:     	blr	x8
100ed3a80:     	b	0x100ed3a90 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x18e4>
100ed3a84:     	ldr	x8, [x21]
100ed3a88:     	add	x8, x8, #0x1
100ed3a8c:     	str	x8, [x21]
100ed3a90:     	mov	x0, x21
100ed3a94:     	bl	0x1024104d0 <_TO_FLOAT>
100ed3a98:     	cbz	x0, 0x100ed3e28 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1c7c>
100ed3a9c:     	mov	x20, x0
100ed3aa0:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed3aa4:     	ldr	x1, [x8, #0xf08]
100ed3aa8:     	bl	0x102422cd4 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_FLOAT>
100ed3aac:     	mov	x24, x0
100ed3ab0:     	ldr	x8, [x20]
100ed3ab4:     	subs	x8, x8, #0x1
100ed3ab8:     	str	x8, [x20]
100ed3abc:     	b.ne	0x100ed3ad0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1924>
100ed3ac0:     	ldr	x8, [x20, #0x8]
100ed3ac4:     	ldr	x8, [x8, #0x30]
100ed3ac8:     	mov	x0, x20
100ed3acc:     	blr	x8
100ed3ad0:     	cbz	x24, 0x100ed3e28 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1c7c>
100ed3ad4:     	mov	x0, x24
100ed3ad8:     	ldr	x1, [sp, #0xa8]
100ed3adc:     	bl	0x102428a4c <_BINARY_OPERATION_MULT_OBJECT_OBJECT_OBJECT>
100ed3ae0:     	mov	x27, x0
100ed3ae4:     	ldr	x8, [x24]
100ed3ae8:     	subs	x8, x8, #0x1
100ed3aec:     	str	x8, [x24]
100ed3af0:     	b.ne	0x100ed3b04 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1958>
100ed3af4:     	ldr	x8, [x24, #0x8]
100ed3af8:     	ldr	x8, [x8, #0x30]
100ed3afc:     	mov	x0, x24
100ed3b00:     	blr	x8
100ed3b04:     	cbz	x27, 0x100ed3e28 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1c7c>
100ed3b08:     	ldr	x0, [sp, #0xa0]
100ed3b0c:     	bl	0x1024104d0 <_TO_FLOAT>
100ed3b10:     	cbz	x0, 0x100ed4014 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1e68>
100ed3b14:     	mov	x20, x0
100ed3b18:     	mov	x0, x27
100ed3b1c:     	mov	x1, x20
100ed3b20:     	bl	0x10242c198 <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_OBJECT>
100ed3b24:     	mov	x24, x0
100ed3b28:     	ldr	x8, [x27]
100ed3b2c:     	subs	x8, x8, #0x1
100ed3b30:     	str	x8, [x27]
100ed3b34:     	b.eq	0x100ed3b50 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x19a4>
100ed3b38:     	ldr	x8, [x20]
100ed3b3c:     	subs	x8, x8, #0x1
100ed3b40:     	str	x8, [x20]
100ed3b44:     	b.eq	0x100ed3b70 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x19c4>
100ed3b48:     	cbnz	x24, 0x100ed3b84 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x19d8>
100ed3b4c:     	b	0x100ed3e28 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1c7c>
100ed3b50:     	ldr	x8, [x27, #0x8]
100ed3b54:     	ldr	x8, [x8, #0x30]
100ed3b58:     	mov	x0, x27
100ed3b5c:     	blr	x8
100ed3b60:     	ldr	x8, [x20]
100ed3b64:     	subs	x8, x8, #0x1
100ed3b68:     	str	x8, [x20]
100ed3b6c:     	b.ne	0x100ed3b48 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x199c>
100ed3b70:     	ldr	x8, [x20, #0x8]
100ed3b74:     	ldr	x8, [x8, #0x30]
100ed3b78:     	mov	x0, x20
100ed3b7c:     	blr	x8
100ed3b80:     	cbz	x24, 0x100ed3e28 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1c7c>
100ed3b84:     	ldur	x0, [x29, #-0xd0]
100ed3b88:     	mov	x1, x24
100ed3b8c:     	bl	0x1024238a0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_OBJECT>
100ed3b90:     	mov	x20, x0
100ed3b94:     	ldr	x8, [x24]
100ed3b98:     	subs	x8, x8, #0x1
100ed3b9c:     	str	x8, [x24]
100ed3ba0:     	b.ne	0x100ed3bb4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1a08>
100ed3ba4:     	ldr	x8, [x24, #0x8]
100ed3ba8:     	ldr	x8, [x8, #0x30]
100ed3bac:     	mov	x0, x24
100ed3bb0:     	blr	x8
100ed3bb4:     	cbz	x20, 0x100ed3e28 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1c7c>
100ed3bb8:     	ldr	x8, [sp, #0xd8]
100ed3bbc:     	ldr	x0, [x8, #0x10]
100ed3bc0:     	str	x20, [x8, #0x10]
100ed3bc4:     	cbz	x0, 0x100ed3be4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1a38>
100ed3bc8:     	ldr	x8, [x0]
100ed3bcc:     	subs	x8, x8, #0x1
100ed3bd0:     	str	x8, [x0]
100ed3bd4:     	b.ne	0x100ed3be4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1a38>
100ed3bd8:     	ldr	x8, [x0, #0x8]
100ed3bdc:     	ldr	x8, [x8, #0x30]
100ed3be0:     	blr	x8
100ed3be4:     	adrp	x20, 0x102626000 <__MergedGlobals.72+0x140>
100ed3be8:     	add	x20, x20, #0xeb8
100ed3bec:     	ldr	x0, [x20, #0x28]
100ed3bf0:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed3bf4:     	mov	x24, x0
100ed3bf8:     	ldr	x0, [x20]
100ed3bfc:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed3c00:     	mov	x1, x0
100ed3c04:     	ldp	x0, x8, [sp, #0xd0]
100ed3c08:     	ldr	x8, [x8, #0x10]
100ed3c0c:     	str	w25, [x22, #0x28]
100ed3c10:     	ldur	x9, [x29, #-0xd0]
100ed3c14:     	stp	x9, x8, [x29, #-0x80]
100ed3c18:     	sub	x2, x29, #0x80
100ed3c1c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed3c20:     	cbz	x0, 0x100ed3e04 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1c58>
100ed3c24:     	mov	x20, x0
100ed3c28:     	str	w25, [x22, #0x28]
100ed3c2c:     	ldr	x8, [sp, #0x88]
100ed3c30:     	stp	x8, x0, [x29, #-0x80]
100ed3c34:     	sub	x2, x29, #0x80
100ed3c38:     	ldr	x0, [sp, #0xd0]
100ed3c3c:     	mov	x1, x24
100ed3c40:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed3c44:     	mov	x24, x0
100ed3c48:     	ldr	x8, [x20]
100ed3c4c:     	subs	x8, x8, #0x1
100ed3c50:     	str	x8, [x20]
100ed3c54:     	b.ne	0x100ed3c68 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1abc>
100ed3c58:     	ldr	x8, [x20, #0x8]
100ed3c5c:     	ldr	x8, [x8, #0x30]
100ed3c60:     	mov	x0, x20
100ed3c64:     	blr	x8
100ed3c68:     	cbz	x24, 0x100ed3e04 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1c58>
100ed3c6c:     	ldr	x8, [sp, #0xd8]
100ed3c70:     	ldr	x0, [x8, #0x10]
100ed3c74:     	str	x24, [x8, #0x10]
100ed3c78:     	cbz	x0, 0x100ed3c98 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1aec>
100ed3c7c:     	ldr	x8, [x0]
100ed3c80:     	subs	x8, x8, #0x1
100ed3c84:     	str	x8, [x0]
100ed3c88:     	b.ne	0x100ed3c98 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1aec>
100ed3c8c:     	ldr	x8, [x0, #0x8]
100ed3c90:     	ldr	x8, [x8, #0x30]
100ed3c94:     	blr	x8
100ed3c98:     	ldr	x0, [sp, #0xb0]
100ed3c9c:     	bl	0x1024c5b48 <_MAKE_ITERATOR>
100ed3ca0:     	cbz	x0, 0x100ed3efc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1d50>
100ed3ca4:     	mov	x20, x0
100ed3ca8:     	ldr	x9, [sp, #0xd8]
100ed3cac:     	stur	x9, [x29, #-0x80]
100ed3cb0:     	ldr	x8, [x9]
100ed3cb4:     	add	x8, x8, #0x1
100ed3cb8:     	str	x8, [x9]
100ed3cbc:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100ed3cc0:     	stur	x0, [x29, #-0x78]
100ed3cc4:     	sub	x0, x29, #0x80
100ed3cc8:     	bl	0x100ed44d4 <_MAKE_GENERATOR_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times$$$genexpr__1_genexpr>
100ed3ccc:     	mov	x24, x0
100ed3cd0:     	ldr	x8, [x20]
100ed3cd4:     	subs	x8, x8, #0x1
100ed3cd8:     	str	x8, [x20]
100ed3cdc:     	b.ne	0x100ed3cf0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1b44>
100ed3ce0:     	ldr	x8, [x20, #0x8]
100ed3ce4:     	ldr	x8, [x8, #0x30]
100ed3ce8:     	mov	x0, x20
100ed3cec:     	blr	x8
100ed3cf0:     	ldr	x0, [sp, #0xd0]
100ed3cf4:     	mov	x1, x24
100ed3cf8:     	bl	0x10256f960 <_BUILTIN_ALL>
100ed3cfc:     	mov	x20, x0
100ed3d00:     	ldr	x8, [x24]
100ed3d04:     	subs	x8, x8, #0x1
100ed3d08:     	str	x8, [x24]
100ed3d0c:     	b.ne	0x100ed3d20 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1b74>
100ed3d10:     	ldr	x8, [x24, #0x8]
100ed3d14:     	ldr	x8, [x8, #0x30]
100ed3d18:     	mov	x0, x24
100ed3d1c:     	blr	x8
100ed3d20:     	cbz	x20, 0x100ed3efc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1d50>
100ed3d24:     	mov	x0, x20
100ed3d28:     	bl	0x100ed2020 <_CHECK_IF_TRUE>
100ed3d2c:     	mov	x24, x0
100ed3d30:     	ldr	x8, [x20]
100ed3d34:     	subs	x8, x8, #0x1
100ed3d38:     	str	x8, [x20]
100ed3d3c:     	b.ne	0x100ed3d50 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1ba4>
100ed3d40:     	ldr	x8, [x20, #0x8]
100ed3d44:     	ldr	x8, [x8, #0x30]
100ed3d48:     	mov	x0, x20
100ed3d4c:     	blr	x8
100ed3d50:     	cmp	w24, #0x1
100ed3d54:     	b.ne	0x100ed3dd4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1c28>
100ed3d58:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed3d5c:     	ldr	x2, [x8, #0xf20]
100ed3d60:     	ldr	x0, [sp, #0xd0]
100ed3d64:     	ldr	x1, [sp, #0xb0]
100ed3d68:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ed3d6c:     	cbz	x0, 0x100ed40a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1ef8>
100ed3d70:     	mov	x20, x0
100ed3d74:     	ldp	x0, x8, [sp, #0xd0]
100ed3d78:     	ldr	x2, [x8, #0x10]
100ed3d7c:     	mov	w8, #0x35               ; =53
100ed3d80:     	str	w8, [x22, #0x28]
100ed3d84:     	mov	x1, x20
100ed3d88:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ed3d8c:     	mov	x24, x0
100ed3d90:     	ldr	x8, [x20]
100ed3d94:     	subs	x8, x8, #0x1
100ed3d98:     	str	x8, [x20]
100ed3d9c:     	b.ne	0x100ed3db0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1c04>
100ed3da0:     	ldr	x8, [x20, #0x8]
100ed3da4:     	ldr	x8, [x8, #0x30]
100ed3da8:     	mov	x0, x20
100ed3dac:     	blr	x8
100ed3db0:     	cbz	x24, 0x100ed40a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1ef8>
100ed3db4:     	ldr	x8, [x24]
100ed3db8:     	subs	x8, x8, #0x1
100ed3dbc:     	str	x8, [x24]
100ed3dc0:     	b.ne	0x100ed3dd4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1c28>
100ed3dc4:     	ldr	x8, [x24, #0x8]
100ed3dc8:     	ldr	x8, [x8, #0x30]
100ed3dcc:     	mov	x0, x24
100ed3dd0:     	blr	x8
100ed3dd4:     	ldr	x0, [sp, #0xd0]
100ed3dd8:     	bl	0x100ed4504 <_CONSIDER_THREADING>
100ed3ddc:     	tbnz	w0, #0x0, 0x100ed3a08 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x185c>
100ed3de0:     	ldr	x9, [sp, #0xd0]
100ed3de4:     	ldr	q0, [x9, #0x60]
100ed3de8:     	stur	q0, [x29, #-0xa0]
100ed3dec:     	ldr	x8, [x9, #0x70]
100ed3df0:     	stur	x8, [x29, #-0x90]
100ed3df4:     	stp	xzr, xzr, [x9, #0x68]
100ed3df8:     	str	xzr, [x9, #0x60]
100ed3dfc:     	mov	w24, #0x2f              ; =47
100ed3e00:     	b	0x100ed3e48 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1c9c>
100ed3e04:     	ldr	x9, [sp, #0xd0]
100ed3e08:     	ldr	q0, [x9, #0x60]
100ed3e0c:     	stur	q0, [x29, #-0xa0]
100ed3e10:     	ldr	x8, [x9, #0x70]
100ed3e14:     	stur	x8, [x29, #-0x90]
100ed3e18:     	stp	xzr, xzr, [x9, #0x68]
100ed3e1c:     	str	xzr, [x9, #0x60]
100ed3e20:     	mov	w24, #0x33              ; =51
100ed3e24:     	b	0x100ed3e48 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1c9c>
100ed3e28:     	ldr	x9, [sp, #0xd0]
100ed3e2c:     	ldr	q0, [x9, #0x60]
100ed3e30:     	stur	q0, [x29, #-0xa0]
100ed3e34:     	ldr	x8, [x9, #0x70]
100ed3e38:     	stur	x8, [x29, #-0x90]
100ed3e3c:     	stp	xzr, xzr, [x9, #0x68]
100ed3e40:     	str	xzr, [x9, #0x60]
100ed3e44:     	mov	w24, #0x31              ; =49
100ed3e48:     	ldur	q0, [x29, #-0xa0]
100ed3e4c:     	stur	q0, [x29, #-0x80]
100ed3e50:     	ldur	x8, [x29, #-0x90]
100ed3e54:     	stur	x8, [x29, #-0x70]
100ed3e58:     	stp	xzr, xzr, [x29, #-0x98]
100ed3e5c:     	stur	xzr, [x29, #-0xa0]
100ed3e60:     	ldr	x8, [x21]
100ed3e64:     	subs	x8, x8, #0x1
100ed3e68:     	str	x8, [x21]
100ed3e6c:     	b.ne	0x100ed3e80 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1cd4>
100ed3e70:     	mov	x0, x21
100ed3e74:     	ldr	x8, [x21, #0x8]
100ed3e78:     	ldr	x8, [x8, #0x30]
100ed3e7c:     	blr	x8
100ed3e80:     	ldr	x8, [x23]
100ed3e84:     	subs	x8, x8, #0x1
100ed3e88:     	str	x8, [x23]
100ed3e8c:     	b.ne	0x100ed3ea0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1cf4>
100ed3e90:     	ldr	x8, [x23, #0x8]
100ed3e94:     	ldr	x8, [x8, #0x30]
100ed3e98:     	mov	x0, x23
100ed3e9c:     	blr	x8
100ed3ea0:     	ldur	q0, [x29, #-0x80]
100ed3ea4:     	stur	q0, [x29, #-0xa0]
100ed3ea8:     	ldur	x8, [x29, #-0x70]
100ed3eac:     	stur	x8, [x29, #-0x90]
100ed3eb0:     	ldp	x9, x14, [sp, #0xa8]
100ed3eb4:     	ldr	x10, [sp, #0xc0]
100ed3eb8:     	mov	x23, x26
100ed3ebc:     	ldp	x12, x11, [sp, #0x88]
100ed3ec0:     	ldr	x13, [sp, #0x80]
100ed3ec4:     	mov	x27, x22
100ed3ec8:     	ldr	x20, [sp, #0xa0]
100ed3ecc:     	mov	x1, x24
100ed3ed0:     	b	0x100ed25a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x3fc>
100ed3ed4:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed3ed8:     	ldr	x2, [x8, #0xea8]
100ed3edc:     	sub	x1, x29, #0xa0
100ed3ee0:     	ldr	x0, [sp, #0xd0]
100ed3ee4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ed3ee8:     	ldr	x8, [x20]
100ed3eec:     	subs	x8, x8, #0x1
100ed3ef0:     	str	x8, [x20]
100ed3ef4:     	b.ne	0x100ed3910 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1764>
100ed3ef8:     	b	0x100ed3900 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1754>
100ed3efc:     	ldr	x9, [sp, #0xd0]
100ed3f00:     	ldr	q0, [x9, #0x60]
100ed3f04:     	stur	q0, [x29, #-0xa0]
100ed3f08:     	ldr	x8, [x9, #0x70]
100ed3f0c:     	stur	x8, [x29, #-0x90]
100ed3f10:     	stp	xzr, xzr, [x9, #0x68]
100ed3f14:     	str	xzr, [x9, #0x60]
100ed3f18:     	mov	w24, #0x34              ; =52
100ed3f1c:     	b	0x100ed3e48 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1c9c>
100ed3f20:     	ldr	x0, [sp, #0xd0]
100ed3f24:     	bl	0x100ed42ec <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100ed3f28:     	tbz	w0, #0x0, 0x100ed4054 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1ea8>
100ed3f2c:     	ldr	x8, [sp, #0x98]
100ed3f30:     	cbz	x8, 0x100ed3f58 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1dac>
100ed3f34:     	ldr	x9, [sp, #0x98]
100ed3f38:     	ldr	x8, [x9]
100ed3f3c:     	subs	x8, x8, #0x1
100ed3f40:     	str	x8, [x9]
100ed3f44:     	b.ne	0x100ed3f58 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1dac>
100ed3f48:     	ldr	x0, [sp, #0x98]
100ed3f4c:     	ldr	x8, [x0, #0x8]
100ed3f50:     	ldr	x8, [x8, #0x30]
100ed3f54:     	blr	x8
100ed3f58:     	ldr	x8, [x23]
100ed3f5c:     	subs	x8, x8, #0x1
100ed3f60:     	str	x8, [x23]
100ed3f64:     	b.ne	0x100ed3f78 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1dcc>
100ed3f68:     	ldr	x8, [x23, #0x8]
100ed3f6c:     	ldr	x8, [x8, #0x30]
100ed3f70:     	mov	x0, x23
100ed3f74:     	blr	x8
100ed3f78:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed3f7c:     	ldr	x0, [x8, #0xf28]
100ed3f80:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed3f84:     	mov	x1, x0
100ed3f88:     	mov	w8, #0x36               ; =54
100ed3f8c:     	str	w8, [x22, #0x28]
100ed3f90:     	ldr	x0, [sp, #0xd0]
100ed3f94:     	ldr	x2, [sp, #0xb0]
100ed3f98:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ed3f9c:     	cbz	x0, 0x100ed4104 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1f58>
100ed3fa0:     	mov	x24, x0
100ed3fa4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed3fa8:     	ldr	x1, [x1, #0x388]
100ed3fac:     	ldr	x20, [sp, #0xd0]
100ed3fb0:     	mov	x0, x20
100ed3fb4:     	mov	x2, x26
100ed3fb8:     	mov	x3, x1
100ed3fbc:     	bl	0x102414da4 <_Nuitka_Slice_New>
100ed3fc0:     	mov	x21, x0
100ed3fc4:     	mov	x0, x20
100ed3fc8:     	mov	x1, x24
100ed3fcc:     	mov	x2, x21
100ed3fd0:     	bl	0x100ed45a0 <_LOOKUP_SUBSCRIPT>
100ed3fd4:     	mov	x20, x0
100ed3fd8:     	ldr	x8, [x24]
100ed3fdc:     	subs	x8, x8, #0x1
100ed3fe0:     	str	x8, [x24]
100ed3fe4:     	b.eq	0x100ed40d0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1f24>
100ed3fe8:     	ldr	x8, [x21]
100ed3fec:     	subs	x8, x8, #0x1
100ed3ff0:     	str	x8, [x21]
100ed3ff4:     	b.eq	0x100ed40f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1f44>
100ed3ff8:     	cbz	x20, 0x100ed4104 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1f58>
100ed3ffc:     	ldr	x22, [sp, #0xb8]
100ed4000:     	ldur	x27, [x29, #-0xc8]
100ed4004:     	ldp	x23, x21, [sp, #0x88]
100ed4008:     	ldr	x28, [sp, #0x80]
100ed400c:     	ldr	x25, [sp, #0xd0]
100ed4010:     	b	0x100ed2bac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0xa00>
100ed4014:     	ldr	x9, [sp, #0xd0]
100ed4018:     	ldr	q0, [x9, #0x60]
100ed401c:     	stur	q0, [x29, #-0xa0]
100ed4020:     	ldr	x8, [x9, #0x70]
100ed4024:     	stur	x8, [x29, #-0x90]
100ed4028:     	stp	xzr, xzr, [x9, #0x68]
100ed402c:     	str	xzr, [x9, #0x60]
100ed4030:     	ldr	x8, [x27]
100ed4034:     	subs	x8, x8, #0x1
100ed4038:     	str	x8, [x27]
100ed403c:     	b.ne	0x100ed3e44 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1c98>
100ed4040:     	ldr	x8, [x27, #0x8]
100ed4044:     	ldr	x8, [x8, #0x30]
100ed4048:     	mov	x0, x27
100ed404c:     	blr	x8
100ed4050:     	b	0x100ed3e44 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1c98>
100ed4054:     	ldr	x9, [sp, #0xd0]
100ed4058:     	ldr	q0, [x9, #0x60]
100ed405c:     	stur	q0, [x29, #-0xa0]
100ed4060:     	ldr	x8, [x9, #0x70]
100ed4064:     	stp	xzr, xzr, [x9, #0x68]
100ed4068:     	str	xzr, [x9, #0x60]
100ed406c:     	stur	x8, [x29, #-0x70]
100ed4070:     	ldur	q0, [x29, #-0xa0]
100ed4074:     	stur	q0, [x29, #-0x80]
100ed4078:     	stp	xzr, xzr, [x29, #-0x98]
100ed407c:     	stur	xzr, [x29, #-0xa0]
100ed4080:     	mov	w24, #0x2f              ; =47
100ed4084:     	ldr	x8, [sp, #0x98]
100ed4088:     	cbz	x8, 0x100ed40c8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1f1c>
100ed408c:     	ldr	x21, [sp, #0x98]
100ed4090:     	ldr	x8, [x21]
100ed4094:     	subs	x8, x8, #0x1
100ed4098:     	str	x8, [x21]
100ed409c:     	b.ne	0x100ed3e80 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1cd4>
100ed40a0:     	b	0x100ed3e70 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1cc4>
100ed40a4:     	ldr	x9, [sp, #0xd0]
100ed40a8:     	ldr	q0, [x9, #0x60]
100ed40ac:     	stur	q0, [x29, #-0xa0]
100ed40b0:     	ldr	x8, [x9, #0x70]
100ed40b4:     	stur	x8, [x29, #-0x90]
100ed40b8:     	stp	xzr, xzr, [x9, #0x68]
100ed40bc:     	str	xzr, [x9, #0x60]
100ed40c0:     	mov	w24, #0x35              ; =53
100ed40c4:     	b	0x100ed3e48 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1c9c>
100ed40c8:     	mov	x21, #0x0               ; =0
100ed40cc:     	b	0x100ed3e80 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1cd4>
100ed40d0:     	ldr	x8, [x24, #0x8]
100ed40d4:     	ldr	x8, [x8, #0x30]
100ed40d8:     	mov	x0, x24
100ed40dc:     	blr	x8
100ed40e0:     	ldr	x8, [x21]
100ed40e4:     	subs	x8, x8, #0x1
100ed40e8:     	str	x8, [x21]
100ed40ec:     	b.ne	0x100ed3ff8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1e4c>
100ed40f0:     	ldr	x8, [x21, #0x8]
100ed40f4:     	ldr	x8, [x8, #0x30]
100ed40f8:     	mov	x0, x21
100ed40fc:     	blr	x8
100ed4100:     	cbnz	x20, 0x100ed3ffc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1e50>
100ed4104:     	ldr	x25, [sp, #0xd0]
100ed4108:     	ldr	q0, [x25, #0x60]
100ed410c:     	stur	q0, [x29, #-0xa0]
100ed4110:     	ldr	x8, [x25, #0x70]
100ed4114:     	stur	x8, [x29, #-0x90]
100ed4118:     	stp	xzr, xzr, [x25, #0x68]
100ed411c:     	str	xzr, [x25, #0x60]
100ed4120:     	mov	w1, #0x36               ; =54
100ed4124:     	ldr	x21, [sp, #0x98]
100ed4128:     	b	0x100ed38b4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times+0x1708>

0000000100ed5270 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score>:
100ed5270:     	sub	sp, sp, #0x150
100ed5274:     	stp	x28, x27, [sp, #0xf0]
100ed5278:     	stp	x26, x25, [sp, #0x100]
100ed527c:     	stp	x24, x23, [sp, #0x110]
100ed5280:     	stp	x22, x21, [sp, #0x120]
100ed5284:     	stp	x20, x19, [sp, #0x130]
100ed5288:     	stp	x29, x30, [sp, #0x140]
100ed528c:     	add	x29, sp, #0x140
100ed5290:     	mov	x20, x0
100ed5294:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed5298:     	ldr	x8, [x8, #0x10]
100ed529c:     	ldr	x8, [x8]
100ed52a0:     	stur	x8, [x29, #-0x60]
100ed52a4:     	ldr	x19, [x2]
100ed52a8:     	stp	xzr, xzr, [sp, #0xa0]
100ed52ac:     	str	xzr, [sp, #0xb0]
100ed52b0:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed52b4:     	ldr	x21, [x8, #0xe38]
100ed52b8:     	cbz	x21, 0x100ed52f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x88>
100ed52bc:     	ldr	x8, [x21]
100ed52c0:     	cmp	x8, #0x2
100ed52c4:     	b.lt	0x100ed52d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x64>
100ed52c8:     	sub	x8, x8, #0x1
100ed52cc:     	str	x8, [x21]
100ed52d0:     	b	0x100ed52f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x88>
100ed52d4:     	ldr	x9, [x21, #0x10]
100ed52d8:     	cbz	x9, 0x100ed5320 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xb0>
100ed52dc:     	subs	x8, x8, #0x1
100ed52e0:     	str	x8, [x21]
100ed52e4:     	b.ne	0x100ed52f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x88>
100ed52e8:     	ldr	x8, [x21, #0x8]
100ed52ec:     	ldr	x8, [x8, #0x30]
100ed52f0:     	mov	x0, x21
100ed52f4:     	blr	x8
100ed52f8:     	adrp	x22, 0x102626000 <__MergedGlobals.72+0x140>
100ed52fc:     	add	x22, x22, #0xde8
100ed5300:     	ldr	x1, [x22]
100ed5304:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ed5308:     	ldr	x2, [x8, #0xe70]
100ed530c:     	mov	x0, x20
100ed5310:     	mov	w3, #0x58               ; =88
100ed5314:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ed5318:     	mov	x21, x0
100ed531c:     	str	x0, [x22, #0x50]
100ed5320:     	ldr	x9, [x20, #0x38]
100ed5324:     	add	x10, x21, #0x58
100ed5328:     	ldr	x8, [x9, #0x8]
100ed532c:     	str	x8, [x21, #0x88]
100ed5330:     	str	x10, [x9, #0x8]
100ed5334:     	cbz	x8, 0x100ed5380 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x110>
100ed5338:     	ldrb	w9, [x8, #0x45]
100ed533c:     	cmp	w9, #0x1
100ed5340:     	b.eq	0x100ed5360 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xf0>
100ed5344:     	ldr	x9, [x8, #0x38]
100ed5348:     	ldr	x10, [x8, #0x20]
100ed534c:     	ldrsw	x11, [x10, #0xa8]
100ed5350:     	add	x10, x10, x11, lsl #1
100ed5354:     	add	x10, x10, #0xb8
100ed5358:     	cmp	x9, x10
100ed535c:     	b.lo	0x100ed5380 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x110>
100ed5360:     	ldr	x9, [x21, #0x80]
100ed5364:     	cbz	x9, 0x100ed5380 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x110>
100ed5368:     	ldr	x8, [x8, #0x28]
100ed536c:     	str	x8, [x9, #0x10]
100ed5370:     	cbz	x8, 0x100ed5380 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x110>
100ed5374:     	ldr	x9, [x8]
100ed5378:     	add	x9, x9, #0x1
100ed537c:     	str	x9, [x8]
100ed5380:     	str	wzr, [x21, #0x40]
100ed5384:     	ldr	x8, [x21]
100ed5388:     	add	x8, x8, #0x1
100ed538c:     	str	x8, [x21]
100ed5390:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed5394:     	ldr	x1, [x1, #0x98]
100ed5398:     	mov	x0, x19
100ed539c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100ed53a0:     	cmn	w0, #0x1
100ed53a4:     	stp	x19, x20, [sp, #0x88]
100ed53a8:     	b.eq	0x100ed53c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x150>
100ed53ac:     	cbnz	w0, 0x100ed5408 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x198>
100ed53b0:     	mov	x0, x20
100ed53b4:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100ed53b8:     	mov	x25, x0
100ed53bc:     	b	0x100ed5418 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1a8>
100ed53c0:     	str	xzr, [sp, #0x98]
100ed53c4:     	mov	x12, #0x0               ; =0
100ed53c8:     	mov	x24, #0x0               ; =0
100ed53cc:     	mov	x23, #0x0               ; =0
100ed53d0:     	mov	x28, #0x0               ; =0
100ed53d4:     	mov	x11, #0x0               ; =0
100ed53d8:     	mov	x10, #0x0               ; =0
100ed53dc:     	mov	x27, #0x0               ; =0
100ed53e0:     	mov	x26, #0x0               ; =0
100ed53e4:     	mov	x9, #0x0                ; =0
100ed53e8:     	ldr	q0, [x20, #0x60]
100ed53ec:     	str	q0, [sp, #0xa0]
100ed53f0:     	ldr	x8, [x20, #0x70]
100ed53f4:     	str	x8, [sp, #0xb0]
100ed53f8:     	stp	xzr, xzr, [x20, #0x68]
100ed53fc:     	str	xzr, [x20, #0x60]
100ed5400:     	mov	w1, #0x3a               ; =58
100ed5404:     	b	0x100ed5560 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2f0>
100ed5408:     	ldr	x8, [x19]
100ed540c:     	add	x8, x8, #0x1
100ed5410:     	str	x8, [x19]
100ed5414:     	mov	x25, x19
100ed5418:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ed541c:     	add	x26, x26, #0xf78
100ed5420:     	ldr	x2, [x26, #0x160]
100ed5424:     	mov	x0, x20
100ed5428:     	mov	x1, x25
100ed542c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ed5430:     	mov	x23, x0
100ed5434:     	str	x25, [sp, #0x98]
100ed5438:     	cbz	x0, 0x100ed5474 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x204>
100ed543c:     	mov	w8, #0x3b               ; =59
100ed5440:     	str	w8, [x21, #0x28]
100ed5444:     	adrp	x24, 0x102626000 <__MergedGlobals.72+0x140>
100ed5448:     	ldr	x2, [x24, #0xf50]
100ed544c:     	mov	x0, x20
100ed5450:     	mov	x1, x23
100ed5454:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100ed5458:     	mov	x22, x0
100ed545c:     	ldr	x8, [x23]
100ed5460:     	subs	x8, x8, #0x1
100ed5464:     	str	x8, [x23]
100ed5468:     	b.eq	0x100ed5480 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x210>
100ed546c:     	cbnz	x22, 0x100ed5494 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x224>
100ed5470:     	b	0x100ed5520 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2b0>
100ed5474:     	mov	x12, #0x0               ; =0
100ed5478:     	mov	x24, #0x0               ; =0
100ed547c:     	b	0x100ed552c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2bc>
100ed5480:     	ldr	x8, [x23, #0x8]
100ed5484:     	ldr	x8, [x8, #0x30]
100ed5488:     	mov	x0, x23
100ed548c:     	blr	x8
100ed5490:     	cbz	x22, 0x100ed5520 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2b0>
100ed5494:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed5498:     	ldr	x1, [x1, #0x98]
100ed549c:     	mov	x0, x22
100ed54a0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100ed54a4:     	mov	x23, x0
100ed54a8:     	ldr	x8, [x22]
100ed54ac:     	subs	x8, x8, #0x1
100ed54b0:     	str	x8, [x22]
100ed54b4:     	b.eq	0x100ed59b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x748>
100ed54b8:     	cbz	w23, 0x100ed59cc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x75c>
100ed54bc:     	cmn	w23, #0x1
100ed54c0:     	b.eq	0x100ed5520 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2b0>
100ed54c4:     	ldr	x2, [x26, #0x160]
100ed54c8:     	mov	x0, x20
100ed54cc:     	mov	x1, x25
100ed54d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ed54d4:     	cbz	x0, 0x100ed5520 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2b0>
100ed54d8:     	mov	x22, x0
100ed54dc:     	mov	w8, #0x3b               ; =59
100ed54e0:     	str	w8, [x21, #0x28]
100ed54e4:     	ldr	x2, [x24, #0xf50]
100ed54e8:     	mov	x0, x20
100ed54ec:     	mov	x1, x22
100ed54f0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100ed54f4:     	ldr	x8, [x22]
100ed54f8:     	subs	x8, x8, #0x1
100ed54fc:     	str	x8, [x22]
100ed5500:     	b.ne	0x100ed551c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2ac>
100ed5504:     	ldr	x8, [x22, #0x8]
100ed5508:     	ldr	x8, [x8, #0x30]
100ed550c:     	mov	x23, x0
100ed5510:     	mov	x0, x22
100ed5514:     	blr	x8
100ed5518:     	mov	x0, x23
100ed551c:     	cbnz	x0, 0x100ed59d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x764>
100ed5520:     	mov	x12, #0x0               ; =0
100ed5524:     	mov	x24, #0x0               ; =0
100ed5528:     	mov	x23, #0x0               ; =0
100ed552c:     	mov	x28, #0x0               ; =0
100ed5530:     	mov	x11, #0x0               ; =0
100ed5534:     	mov	x10, #0x0               ; =0
100ed5538:     	mov	x27, #0x0               ; =0
100ed553c:     	mov	x26, #0x0               ; =0
100ed5540:     	mov	x9, #0x0                ; =0
100ed5544:     	ldr	q0, [x20, #0x60]
100ed5548:     	str	q0, [sp, #0xa0]
100ed554c:     	ldr	x8, [x20, #0x70]
100ed5550:     	str	x8, [sp, #0xb0]
100ed5554:     	stp	xzr, xzr, [x20, #0x68]
100ed5558:     	str	xzr, [x20, #0x60]
100ed555c:     	mov	w1, #0x3b               ; =59
100ed5560:     	ldr	x25, [sp, #0xb0]
100ed5564:     	str	x12, [sp, #0x80]
100ed5568:     	cbz	x25, 0x100ed55bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x34c>
100ed556c:     	ldr	x8, [x25, #0x18]
100ed5570:     	cmp	x8, x21
100ed5574:     	b.eq	0x100ed563c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x3cc>
100ed5578:     	mov	x0, x21
100ed557c:     	mov	x20, x24
100ed5580:     	mov	x19, x23
100ed5584:     	mov	x22, x28
100ed5588:     	mov	x24, x11
100ed558c:     	mov	x23, x10
100ed5590:     	mov	x28, x27
100ed5594:     	mov	x27, x26
100ed5598:     	mov	x26, x9
100ed559c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ed55a0:     	str	x25, [x0, #0x10]
100ed55a4:     	ldr	x8, [x25]
100ed55a8:     	add	x8, x8, #0x1
100ed55ac:     	str	x8, [x25]
100ed55b0:     	ldr	x8, [sp, #0xb0]
100ed55b4:     	cbnz	x8, 0x100ed55ec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x37c>
100ed55b8:     	b	0x100ed5614 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x3a4>
100ed55bc:     	mov	x0, x21
100ed55c0:     	mov	x20, x24
100ed55c4:     	mov	x19, x23
100ed55c8:     	mov	x22, x28
100ed55cc:     	mov	x24, x11
100ed55d0:     	mov	x23, x10
100ed55d4:     	mov	x28, x27
100ed55d8:     	mov	x27, x26
100ed55dc:     	mov	x26, x9
100ed55e0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ed55e4:     	ldr	x8, [sp, #0xb0]
100ed55e8:     	cbz	x8, 0x100ed5614 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x3a4>
100ed55ec:     	ldr	x9, [x8]
100ed55f0:     	subs	x9, x9, #0x1
100ed55f4:     	str	x9, [x8]
100ed55f8:     	b.ne	0x100ed5614 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x3a4>
100ed55fc:     	ldr	x9, [x8, #0x8]
100ed5600:     	ldr	x9, [x9, #0x30]
100ed5604:     	mov	x25, x0
100ed5608:     	mov	x0, x8
100ed560c:     	blr	x9
100ed5610:     	mov	x0, x25
100ed5614:     	str	x0, [sp, #0xb0]
100ed5618:     	mov	x9, x26
100ed561c:     	mov	x26, x27
100ed5620:     	mov	x27, x28
100ed5624:     	mov	x10, x23
100ed5628:     	mov	x11, x24
100ed562c:     	mov	x28, x22
100ed5630:     	mov	x23, x19
100ed5634:     	mov	x24, x20
100ed5638:     	ldr	x12, [sp, #0x80]
100ed563c:     	stp	x24, x12, [sp, #0x48]
100ed5640:     	mov	x20, x24
100ed5644:     	mov	x19, x23
100ed5648:     	stp	x28, x23, [sp, #0x38]
100ed564c:     	mov	x22, x28
100ed5650:     	mov	x24, x11
100ed5654:     	stp	x10, x11, [sp, #0x28]
100ed5658:     	mov	x23, x10
100ed565c:     	mov	x28, x27
100ed5660:     	stp	x26, x27, [sp, #0x18]
100ed5664:     	mov	x27, x26
100ed5668:     	mov	x26, x9
100ed566c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100ed5670:     	add	x1, x1, #0xbc0
100ed5674:     	ldr	x8, [sp, #0x98]
100ed5678:     	stp	x8, x9, [sp, #0x8]
100ed567c:     	ldr	x8, [sp, #0x88]
100ed5680:     	str	x8, [sp]
100ed5684:     	mov	x0, x21
100ed5688:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100ed568c:     	adrp	x25, 0x102626000 <__MergedGlobals.72+0x140>
100ed5690:     	ldr	x0, [x25, #0xe38]
100ed5694:     	cmp	x21, x0
100ed5698:     	b.ne	0x100ed56bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x44c>
100ed569c:     	ldr	x8, [x0]
100ed56a0:     	subs	x8, x8, #0x1
100ed56a4:     	str	x8, [x0]
100ed56a8:     	b.ne	0x100ed56b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x448>
100ed56ac:     	ldr	x8, [x0, #0x8]
100ed56b0:     	ldr	x8, [x8, #0x30]
100ed56b4:     	blr	x8
100ed56b8:     	str	xzr, [x25, #0xe38]
100ed56bc:     	ldr	x8, [sp, #0x90]
100ed56c0:     	ldr	x8, [x8, #0x38]
100ed56c4:     	ldr	x9, [x8, #0x8]
100ed56c8:     	ldp	x21, x9, [x9, #0x28]
100ed56cc:     	str	x9, [x8, #0x8]
100ed56d0:     	mov	w8, #-0x1               ; =-1
100ed56d4:     	str	w8, [x21, #0x40]
100ed56d8:     	ldr	x0, [x21, #0x10]
100ed56dc:     	cbz	x0, 0x100ed56f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x484>
100ed56e0:     	str	xzr, [x21, #0x10]
100ed56e4:     	ldr	x8, [x0]
100ed56e8:     	subs	x8, x8, #0x1
100ed56ec:     	str	x8, [x0]
100ed56f0:     	b.eq	0x100ed5994 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x724>
100ed56f4:     	ldr	x8, [x21]
100ed56f8:     	subs	x8, x8, #0x1
100ed56fc:     	str	x8, [x21]
100ed5700:     	ldr	x25, [sp, #0x98]
100ed5704:     	b.ne	0x100ed5718 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x4a8>
100ed5708:     	ldr	x8, [x21, #0x8]
100ed570c:     	ldr	x8, [x8, #0x30]
100ed5710:     	mov	x0, x21
100ed5714:     	blr	x8
100ed5718:     	str	xzr, [x21, #0x88]
100ed571c:     	ldr	q0, [sp, #0xa0]
100ed5720:     	stur	q0, [x29, #-0x80]
100ed5724:     	ldr	x8, [sp, #0xb0]
100ed5728:     	stur	x8, [x29, #-0x70]
100ed572c:     	stp	xzr, xzr, [sp, #0xa0]
100ed5730:     	str	xzr, [sp, #0xb0]
100ed5734:     	cbz	x25, 0x100ed5758 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x4e8>
100ed5738:     	ldr	x8, [x25]
100ed573c:     	subs	x8, x8, #0x1
100ed5740:     	str	x8, [x25]
100ed5744:     	b.ne	0x100ed5758 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x4e8>
100ed5748:     	ldr	x8, [x25, #0x8]
100ed574c:     	ldr	x8, [x8, #0x30]
100ed5750:     	mov	x0, x25
100ed5754:     	blr	x8
100ed5758:     	cbz	x26, 0x100ed577c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x50c>
100ed575c:     	ldr	x8, [x26]
100ed5760:     	subs	x8, x8, #0x1
100ed5764:     	str	x8, [x26]
100ed5768:     	b.ne	0x100ed577c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x50c>
100ed576c:     	ldr	x8, [x26, #0x8]
100ed5770:     	ldr	x8, [x8, #0x30]
100ed5774:     	mov	x0, x26
100ed5778:     	blr	x8
100ed577c:     	ldr	x21, [sp, #0x88]
100ed5780:     	cbz	x27, 0x100ed57a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x534>
100ed5784:     	ldr	x8, [x27]
100ed5788:     	subs	x8, x8, #0x1
100ed578c:     	str	x8, [x27]
100ed5790:     	b.ne	0x100ed57a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x534>
100ed5794:     	ldr	x8, [x27, #0x8]
100ed5798:     	ldr	x8, [x8, #0x30]
100ed579c:     	mov	x0, x27
100ed57a0:     	blr	x8
100ed57a4:     	cbz	x28, 0x100ed57c8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x558>
100ed57a8:     	ldr	x8, [x28]
100ed57ac:     	subs	x8, x8, #0x1
100ed57b0:     	str	x8, [x28]
100ed57b4:     	b.ne	0x100ed57c8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x558>
100ed57b8:     	ldr	x8, [x28, #0x8]
100ed57bc:     	ldr	x8, [x8, #0x30]
100ed57c0:     	mov	x0, x28
100ed57c4:     	blr	x8
100ed57c8:     	cbz	x23, 0x100ed57ec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x57c>
100ed57cc:     	ldr	x8, [x23]
100ed57d0:     	subs	x8, x8, #0x1
100ed57d4:     	str	x8, [x23]
100ed57d8:     	b.ne	0x100ed57ec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x57c>
100ed57dc:     	ldr	x8, [x23, #0x8]
100ed57e0:     	ldr	x8, [x8, #0x30]
100ed57e4:     	mov	x0, x23
100ed57e8:     	blr	x8
100ed57ec:     	cbz	x24, 0x100ed5810 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x5a0>
100ed57f0:     	ldr	x8, [x24]
100ed57f4:     	subs	x8, x8, #0x1
100ed57f8:     	str	x8, [x24]
100ed57fc:     	b.ne	0x100ed5810 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x5a0>
100ed5800:     	ldr	x8, [x24, #0x8]
100ed5804:     	ldr	x8, [x8, #0x30]
100ed5808:     	mov	x0, x24
100ed580c:     	blr	x8
100ed5810:     	cbz	x22, 0x100ed5834 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x5c4>
100ed5814:     	ldr	x8, [x22]
100ed5818:     	subs	x8, x8, #0x1
100ed581c:     	str	x8, [x22]
100ed5820:     	b.ne	0x100ed5834 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x5c4>
100ed5824:     	ldr	x8, [x22, #0x8]
100ed5828:     	ldr	x8, [x8, #0x30]
100ed582c:     	mov	x0, x22
100ed5830:     	blr	x8
100ed5834:     	cbz	x19, 0x100ed5858 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x5e8>
100ed5838:     	ldr	x8, [x19]
100ed583c:     	subs	x8, x8, #0x1
100ed5840:     	str	x8, [x19]
100ed5844:     	b.ne	0x100ed5858 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x5e8>
100ed5848:     	ldr	x8, [x19, #0x8]
100ed584c:     	ldr	x8, [x8, #0x30]
100ed5850:     	mov	x0, x19
100ed5854:     	blr	x8
100ed5858:     	cbz	x20, 0x100ed587c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x60c>
100ed585c:     	ldr	x8, [x20]
100ed5860:     	subs	x8, x8, #0x1
100ed5864:     	str	x8, [x20]
100ed5868:     	b.ne	0x100ed587c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x60c>
100ed586c:     	ldr	x8, [x20, #0x8]
100ed5870:     	ldr	x8, [x8, #0x30]
100ed5874:     	mov	x0, x20
100ed5878:     	blr	x8
100ed587c:     	ldr	x20, [sp, #0x90]
100ed5880:     	ldr	x0, [sp, #0x80]
100ed5884:     	cbz	x0, 0x100ed58a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x634>
100ed5888:     	ldr	x8, [x0]
100ed588c:     	subs	x8, x8, #0x1
100ed5890:     	str	x8, [x0]
100ed5894:     	b.ne	0x100ed58a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x634>
100ed5898:     	ldr	x8, [x0, #0x8]
100ed589c:     	ldr	x8, [x8, #0x30]
100ed58a0:     	blr	x8
100ed58a4:     	ldur	q0, [x29, #-0x80]
100ed58a8:     	str	q0, [sp, #0xa0]
100ed58ac:     	ldur	x8, [x29, #-0x70]
100ed58b0:     	str	x8, [sp, #0xb0]
100ed58b4:     	ldr	x8, [x21]
100ed58b8:     	subs	x8, x8, #0x1
100ed58bc:     	str	x8, [x21]
100ed58c0:     	b.ne	0x100ed58d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x664>
100ed58c4:     	ldr	x8, [x21, #0x8]
100ed58c8:     	ldr	x8, [x8, #0x30]
100ed58cc:     	mov	x0, x21
100ed58d0:     	blr	x8
100ed58d4:     	ldr	x8, [sp, #0xb0]
100ed58d8:     	ldp	x0, x21, [x20, #0x60]
100ed58dc:     	ldr	x19, [x20, #0x70]
100ed58e0:     	ldr	q0, [sp, #0xa0]
100ed58e4:     	str	q0, [x20, #0x60]
100ed58e8:     	str	x8, [x20, #0x70]
100ed58ec:     	cbz	x0, 0x100ed590c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x69c>
100ed58f0:     	ldr	x8, [x0]
100ed58f4:     	subs	x8, x8, #0x1
100ed58f8:     	str	x8, [x0]
100ed58fc:     	b.ne	0x100ed590c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x69c>
100ed5900:     	ldr	x8, [x0, #0x8]
100ed5904:     	ldr	x8, [x8, #0x30]
100ed5908:     	blr	x8
100ed590c:     	cbz	x21, 0x100ed5930 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x6c0>
100ed5910:     	ldr	x8, [x21]
100ed5914:     	subs	x8, x8, #0x1
100ed5918:     	str	x8, [x21]
100ed591c:     	b.ne	0x100ed5930 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x6c0>
100ed5920:     	ldr	x8, [x21, #0x8]
100ed5924:     	ldr	x8, [x8, #0x30]
100ed5928:     	mov	x0, x21
100ed592c:     	blr	x8
100ed5930:     	mov	x25, #0x0               ; =0
100ed5934:     	cbz	x19, 0x100ed5958 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x6e8>
100ed5938:     	ldr	x8, [x19]
100ed593c:     	subs	x8, x8, #0x1
100ed5940:     	str	x8, [x19]
100ed5944:     	b.ne	0x100ed5958 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x6e8>
100ed5948:     	ldr	x8, [x19, #0x8]
100ed594c:     	ldr	x8, [x8, #0x30]
100ed5950:     	mov	x0, x19
100ed5954:     	blr	x8
100ed5958:     	ldur	x8, [x29, #-0x60]
100ed595c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed5960:     	ldr	x9, [x9, #0x10]
100ed5964:     	ldr	x9, [x9]
100ed5968:     	cmp	x9, x8
100ed596c:     	b.ne	0x100ed6c4c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x19dc>
100ed5970:     	mov	x0, x25
100ed5974:     	ldp	x29, x30, [sp, #0x140]
100ed5978:     	ldp	x20, x19, [sp, #0x130]
100ed597c:     	ldp	x22, x21, [sp, #0x120]
100ed5980:     	ldp	x24, x23, [sp, #0x110]
100ed5984:     	ldp	x26, x25, [sp, #0x100]
100ed5988:     	ldp	x28, x27, [sp, #0xf0]
100ed598c:     	add	sp, sp, #0x150
100ed5990:     	ret
100ed5994:     	ldr	x8, [x0, #0x8]
100ed5998:     	ldr	x8, [x8, #0x30]
100ed599c:     	blr	x8
100ed59a0:     	ldr	x8, [x21]
100ed59a4:     	subs	x8, x8, #0x1
100ed59a8:     	str	x8, [x21]
100ed59ac:     	ldr	x25, [sp, #0x98]
100ed59b0:     	b.ne	0x100ed5718 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x4a8>
100ed59b4:     	b	0x100ed5708 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x498>
100ed59b8:     	ldr	x8, [x22, #0x8]
100ed59bc:     	ldr	x8, [x8, #0x30]
100ed59c0:     	mov	x0, x22
100ed59c4:     	blr	x8
100ed59c8:     	cbnz	w23, 0x100ed54bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x24c>
100ed59cc:     	mov	x0, x20
100ed59d0:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100ed59d4:     	str	x0, [sp, #0x80]
100ed59d8:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed59dc:     	ldr	x22, [x8, #0xeb8]
100ed59e0:     	adrp	x24, 0x1025d1000 <_global_constants+0x88>
100ed59e4:     	add	x24, x24, #0x390
100ed59e8:     	ldr	x23, [x24]
100ed59ec:     	ldr	x2, [x22, #0x18]
100ed59f0:     	cmn	x2, #0x1
100ed59f4:     	b.ne	0x100ed5a10 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x7a0>
100ed59f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed59fc:     	ldr	x8, [x8, #0x2c0]
100ed5a00:     	ldr	x8, [x8, #0x78]
100ed5a04:     	mov	x0, x22
100ed5a08:     	blr	x8
100ed5a0c:     	mov	x2, x0
100ed5a10:     	ldr	x8, [x23, #0x20]
100ed5a14:     	ldrb	w8, [x8, #0xa]
100ed5a18:     	cbz	w8, 0x100ed69ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x173c>
100ed5a1c:     	sub	x3, x29, #0x80
100ed5a20:     	mov	x0, x23
100ed5a24:     	mov	x1, x22
100ed5a28:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100ed5a2c:     	ldr	x25, [sp, #0x98]
100ed5a30:     	ldur	x8, [x29, #-0x80]
100ed5a34:     	cbz	x8, 0x100ed69c8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1758>
100ed5a38:     	ldr	x22, [x8]
100ed5a3c:     	cbz	x22, 0x100ed69c8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1758>
100ed5a40:     	ldr	x28, [x26, #0x28]
100ed5a44:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed5a48:     	ldr	x23, [x8, #0xee0]
100ed5a4c:     	ldr	x24, [x24]
100ed5a50:     	ldr	x2, [x23, #0x18]
100ed5a54:     	cmn	x2, #0x1
100ed5a58:     	b.ne	0x100ed5a74 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x804>
100ed5a5c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed5a60:     	ldr	x8, [x8, #0x2c0]
100ed5a64:     	ldr	x8, [x8, #0x78]
100ed5a68:     	mov	x0, x23
100ed5a6c:     	blr	x8
100ed5a70:     	mov	x2, x0
100ed5a74:     	ldr	x8, [x24, #0x20]
100ed5a78:     	ldrb	w8, [x8, #0xa]
100ed5a7c:     	cbz	w8, 0x100ed69cc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x175c>
100ed5a80:     	sub	x3, x29, #0x80
100ed5a84:     	mov	x0, x24
100ed5a88:     	mov	x1, x23
100ed5a8c:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100ed5a90:     	ldur	x8, [x29, #-0x80]
100ed5a94:     	cbz	x8, 0x100ed69e4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1774>
100ed5a98:     	ldr	x23, [x8]
100ed5a9c:     	cbz	x23, 0x100ed69e4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1774>
100ed5aa0:     	ldr	x27, [x26, #0x38]
100ed5aa4:     	bl	0x100ed41c8 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_finite_number>
100ed5aa8:     	mov	x24, x0
100ed5aac:     	cbz	x0, 0x100ed69e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1778>
100ed5ab0:     	mov	x19, x26
100ed5ab4:     	ldr	x2, [x26, #0x160]
100ed5ab8:     	mov	x0, x20
100ed5abc:     	mov	x1, x25
100ed5ac0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ed5ac4:     	mov	x26, x0
100ed5ac8:     	cbz	x0, 0x100ed6790 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1520>
100ed5acc:     	mov	w8, #0x3c               ; =60
100ed5ad0:     	str	w8, [x21, #0x28]
100ed5ad4:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed5ad8:     	ldr	x2, [x8, #0xf58]
100ed5adc:     	mov	x0, x20
100ed5ae0:     	mov	x1, x26
100ed5ae4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100ed5ae8:     	mov	x25, x0
100ed5aec:     	ldr	x8, [x26]
100ed5af0:     	subs	x8, x8, #0x1
100ed5af4:     	str	x8, [x26]
100ed5af8:     	b.ne	0x100ed5b0c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x89c>
100ed5afc:     	ldr	x8, [x26, #0x8]
100ed5b00:     	ldr	x8, [x8, #0x30]
100ed5b04:     	mov	x0, x26
100ed5b08:     	blr	x8
100ed5b0c:     	cbz	x25, 0x100ed67b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1540>
100ed5b10:     	mov	w8, #0x3c               ; =60
100ed5b14:     	str	w8, [x21, #0x28]
100ed5b18:     	mov	x0, x20
100ed5b1c:     	mov	x1, x24
100ed5b20:     	mov	x2, x25
100ed5b24:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ed5b28:     	mov	x24, x0
100ed5b2c:     	ldr	x8, [x25]
100ed5b30:     	subs	x8, x8, #0x1
100ed5b34:     	str	x8, [x25]
100ed5b38:     	b.ne	0x100ed5b4c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x8dc>
100ed5b3c:     	ldr	x8, [x25, #0x8]
100ed5b40:     	ldr	x8, [x8, #0x30]
100ed5b44:     	mov	x0, x25
100ed5b48:     	blr	x8
100ed5b4c:     	cbz	x24, 0x100ed67bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x154c>
100ed5b50:     	mov	x26, x19
100ed5b54:     	mov	w8, #0x3c               ; =60
100ed5b58:     	str	w8, [x21, #0x28]
100ed5b5c:     	stp	x27, x24, [x29, #-0x80]
100ed5b60:     	sub	x2, x29, #0x80
100ed5b64:     	mov	x0, x20
100ed5b68:     	mov	x1, x23
100ed5b6c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed5b70:     	mov	x23, x0
100ed5b74:     	ldr	x8, [x24]
100ed5b78:     	subs	x8, x8, #0x1
100ed5b7c:     	str	x8, [x24]
100ed5b80:     	b.ne	0x100ed5b94 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x924>
100ed5b84:     	ldr	x8, [x24, #0x8]
100ed5b88:     	ldr	x8, [x8, #0x30]
100ed5b8c:     	mov	x0, x24
100ed5b90:     	blr	x8
100ed5b94:     	cbz	x23, 0x100ed67fc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x158c>
100ed5b98:     	mov	w8, #0x3c               ; =60
100ed5b9c:     	str	w8, [x21, #0x28]
100ed5ba0:     	stp	x28, x23, [x29, #-0x80]
100ed5ba4:     	sub	x2, x29, #0x80
100ed5ba8:     	mov	x0, x20
100ed5bac:     	mov	x1, x22
100ed5bb0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed5bb4:     	mov	x25, x0
100ed5bb8:     	ldr	x8, [x23]
100ed5bbc:     	subs	x8, x8, #0x1
100ed5bc0:     	str	x8, [x23]
100ed5bc4:     	b.ne	0x100ed5bd8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x968>
100ed5bc8:     	ldr	x8, [x23, #0x8]
100ed5bcc:     	ldr	x8, [x8, #0x30]
100ed5bd0:     	mov	x0, x23
100ed5bd4:     	blr	x8
100ed5bd8:     	ldr	x9, [sp, #0x80]
100ed5bdc:     	adrp	x24, 0x1025d1000 <_global_constants+0x88>
100ed5be0:     	add	x24, x24, #0x390
100ed5be4:     	cbz	x25, 0x100ed6808 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1598>
100ed5be8:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed5bec:     	ldr	x22, [x8, #0xeb8]
100ed5bf0:     	ldr	x23, [x24]
100ed5bf4:     	ldr	x2, [x22, #0x18]
100ed5bf8:     	cmn	x2, #0x1
100ed5bfc:     	b.ne	0x100ed5c18 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x9a8>
100ed5c00:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed5c04:     	ldr	x8, [x8, #0x2c0]
100ed5c08:     	ldr	x8, [x8, #0x78]
100ed5c0c:     	mov	x0, x22
100ed5c10:     	blr	x8
100ed5c14:     	mov	x2, x0
100ed5c18:     	ldr	x8, [x23, #0x20]
100ed5c1c:     	ldrb	w8, [x8, #0xa]
100ed5c20:     	cbz	w8, 0x100ed6b20 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x18b0>
100ed5c24:     	sub	x3, x29, #0x80
100ed5c28:     	mov	x0, x23
100ed5c2c:     	mov	x1, x22
100ed5c30:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100ed5c34:     	ldur	x8, [x29, #-0x80]
100ed5c38:     	cbz	x8, 0x100ed6b38 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x18c8>
100ed5c3c:     	ldr	x22, [x8]
100ed5c40:     	cbz	x22, 0x100ed6b38 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x18c8>
100ed5c44:     	ldr	x28, [x26, #0x28]
100ed5c48:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed5c4c:     	ldr	x23, [x8, #0xee0]
100ed5c50:     	ldr	x24, [x24]
100ed5c54:     	ldr	x2, [x23, #0x18]
100ed5c58:     	cmn	x2, #0x1
100ed5c5c:     	b.ne	0x100ed5c78 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xa08>
100ed5c60:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed5c64:     	ldr	x8, [x8, #0x2c0]
100ed5c68:     	ldr	x8, [x8, #0x78]
100ed5c6c:     	mov	x0, x23
100ed5c70:     	blr	x8
100ed5c74:     	mov	x2, x0
100ed5c78:     	ldr	x8, [x24, #0x20]
100ed5c7c:     	ldrb	w8, [x8, #0xa]
100ed5c80:     	cbz	w8, 0x100ed6b3c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x18cc>
100ed5c84:     	sub	x3, x29, #0x80
100ed5c88:     	mov	x0, x24
100ed5c8c:     	mov	x1, x23
100ed5c90:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100ed5c94:     	ldur	x8, [x29, #-0x80]
100ed5c98:     	cbz	x8, 0x100ed6b54 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x18e4>
100ed5c9c:     	ldr	x23, [x8]
100ed5ca0:     	cbz	x23, 0x100ed6b54 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x18e4>
100ed5ca4:     	str	x25, [sp, #0x78]
100ed5ca8:     	ldr	x27, [x26, #0x38]
100ed5cac:     	bl	0x100ed41c8 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_finite_number>
100ed5cb0:     	mov	x24, x0
100ed5cb4:     	cbz	x0, 0x100ed6b58 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x18e8>
100ed5cb8:     	ldr	x2, [x26, #0x160]
100ed5cbc:     	mov	x0, x20
100ed5cc0:     	ldr	x1, [sp, #0x80]
100ed5cc4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ed5cc8:     	cbz	x0, 0x100ed6848 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x15d8>
100ed5ccc:     	mov	x26, x0
100ed5cd0:     	mov	w8, #0x3d               ; =61
100ed5cd4:     	str	w8, [x21, #0x28]
100ed5cd8:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed5cdc:     	ldr	x2, [x8, #0xf60]
100ed5ce0:     	mov	x0, x20
100ed5ce4:     	mov	x1, x26
100ed5ce8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100ed5cec:     	mov	x25, x0
100ed5cf0:     	ldr	x8, [x26]
100ed5cf4:     	subs	x8, x8, #0x1
100ed5cf8:     	str	x8, [x26]
100ed5cfc:     	b.ne	0x100ed5d10 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xaa0>
100ed5d00:     	ldr	x8, [x26, #0x8]
100ed5d04:     	ldr	x8, [x8, #0x30]
100ed5d08:     	mov	x0, x26
100ed5d0c:     	blr	x8
100ed5d10:     	ldr	x26, [sp, #0x78]
100ed5d14:     	cbz	x25, 0x100ed6888 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1618>
100ed5d18:     	mov	w8, #0x3d               ; =61
100ed5d1c:     	str	w8, [x21, #0x28]
100ed5d20:     	mov	x0, x20
100ed5d24:     	mov	x1, x24
100ed5d28:     	mov	x2, x25
100ed5d2c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ed5d30:     	mov	x24, x0
100ed5d34:     	ldr	x8, [x25]
100ed5d38:     	subs	x8, x8, #0x1
100ed5d3c:     	str	x8, [x25]
100ed5d40:     	b.ne	0x100ed5d54 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xae4>
100ed5d44:     	ldr	x8, [x25, #0x8]
100ed5d48:     	ldr	x8, [x8, #0x30]
100ed5d4c:     	mov	x0, x25
100ed5d50:     	blr	x8
100ed5d54:     	cbz	x24, 0x100ed6894 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1624>
100ed5d58:     	mov	w8, #0x3d               ; =61
100ed5d5c:     	str	w8, [x21, #0x28]
100ed5d60:     	stp	x27, x24, [x29, #-0x80]
100ed5d64:     	sub	x2, x29, #0x80
100ed5d68:     	mov	x0, x20
100ed5d6c:     	mov	x1, x23
100ed5d70:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed5d74:     	mov	x23, x0
100ed5d78:     	ldr	x8, [x24]
100ed5d7c:     	subs	x8, x8, #0x1
100ed5d80:     	str	x8, [x24]
100ed5d84:     	b.ne	0x100ed5d98 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xb28>
100ed5d88:     	ldr	x8, [x24, #0x8]
100ed5d8c:     	ldr	x8, [x8, #0x30]
100ed5d90:     	mov	x0, x24
100ed5d94:     	blr	x8
100ed5d98:     	cbz	x23, 0x100ed68d0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1660>
100ed5d9c:     	mov	w8, #0x3d               ; =61
100ed5da0:     	str	w8, [x21, #0x28]
100ed5da4:     	stp	x28, x23, [x29, #-0x80]
100ed5da8:     	sub	x2, x29, #0x80
100ed5dac:     	mov	x0, x20
100ed5db0:     	mov	x1, x22
100ed5db4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed5db8:     	mov	x25, x0
100ed5dbc:     	ldr	x8, [x23]
100ed5dc0:     	subs	x8, x8, #0x1
100ed5dc4:     	str	x8, [x23]
100ed5dc8:     	b.ne	0x100ed5ddc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xb6c>
100ed5dcc:     	ldr	x8, [x23, #0x8]
100ed5dd0:     	ldr	x8, [x8, #0x30]
100ed5dd4:     	mov	x0, x23
100ed5dd8:     	blr	x8
100ed5ddc:     	ldr	x9, [sp, #0x80]
100ed5de0:     	adrp	x24, 0x1025d1000 <_global_constants+0x88>
100ed5de4:     	add	x24, x24, #0x390
100ed5de8:     	cbz	x25, 0x100ed68dc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x166c>
100ed5dec:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed5df0:     	ldr	x22, [x8, #0xeb8]
100ed5df4:     	ldr	x23, [x24]
100ed5df8:     	ldr	x2, [x22, #0x18]
100ed5dfc:     	cmn	x2, #0x1
100ed5e00:     	b.ne	0x100ed5e1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xbac>
100ed5e04:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed5e08:     	ldr	x8, [x8, #0x2c0]
100ed5e0c:     	ldr	x8, [x8, #0x78]
100ed5e10:     	mov	x0, x22
100ed5e14:     	blr	x8
100ed5e18:     	mov	x2, x0
100ed5e1c:     	ldr	x8, [x23, #0x20]
100ed5e20:     	ldrb	w8, [x8, #0xa]
100ed5e24:     	mov	x26, x19
100ed5e28:     	sub	x3, x29, #0x80
100ed5e2c:     	mov	x0, x23
100ed5e30:     	mov	x1, x22
100ed5e34:     	cbz	w8, 0x100ed6c50 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x19e0>
100ed5e38:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100ed5e3c:     	ldur	x8, [x29, #-0x80]
100ed5e40:     	cbz	x8, 0x100ed6c5c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x19ec>
100ed5e44:     	ldr	x22, [x8]
100ed5e48:     	cbz	x22, 0x100ed6c5c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x19ec>
100ed5e4c:     	ldr	x28, [x26, #0x28]
100ed5e50:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed5e54:     	ldr	x23, [x8, #0xee0]
100ed5e58:     	ldr	x24, [x24]
100ed5e5c:     	ldr	x2, [x23, #0x18]
100ed5e60:     	cmn	x2, #0x1
100ed5e64:     	b.ne	0x100ed5e80 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xc10>
100ed5e68:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed5e6c:     	ldr	x8, [x8, #0x2c0]
100ed5e70:     	ldr	x8, [x8, #0x78]
100ed5e74:     	mov	x0, x23
100ed5e78:     	blr	x8
100ed5e7c:     	mov	x2, x0
100ed5e80:     	ldr	x8, [x24, #0x20]
100ed5e84:     	ldrb	w8, [x8, #0xa]
100ed5e88:     	cbz	w8, 0x100ed6c60 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x19f0>
100ed5e8c:     	sub	x3, x29, #0x80
100ed5e90:     	mov	x0, x24
100ed5e94:     	mov	x1, x23
100ed5e98:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100ed5e9c:     	str	x25, [sp, #0x70]
100ed5ea0:     	ldur	x8, [x29, #-0x80]
100ed5ea4:     	cbz	x8, 0x100ed6c7c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1a0c>
100ed5ea8:     	ldr	x23, [x8]
100ed5eac:     	cbz	x23, 0x100ed6c7c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1a0c>
100ed5eb0:     	ldr	x27, [x26, #0x38]
100ed5eb4:     	bl	0x100ed41c8 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_finite_number>
100ed5eb8:     	mov	x24, x0
100ed5ebc:     	cbz	x0, 0x100ed6c80 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1a10>
100ed5ec0:     	ldr	x2, [x26, #0x160]
100ed5ec4:     	mov	x0, x20
100ed5ec8:     	ldr	x1, [sp, #0x80]
100ed5ecc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ed5ed0:     	cbz	x0, 0x100ed6918 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x16a8>
100ed5ed4:     	mov	x26, x0
100ed5ed8:     	mov	w8, #0x3e               ; =62
100ed5edc:     	str	w8, [x21, #0x28]
100ed5ee0:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed5ee4:     	ldr	x2, [x8, #0xf68]
100ed5ee8:     	mov	x0, x20
100ed5eec:     	mov	x1, x26
100ed5ef0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100ed5ef4:     	mov	x25, x0
100ed5ef8:     	ldr	x8, [x26]
100ed5efc:     	subs	x8, x8, #0x1
100ed5f00:     	str	x8, [x26]
100ed5f04:     	b.ne	0x100ed5f18 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xca8>
100ed5f08:     	ldr	x8, [x26, #0x8]
100ed5f0c:     	ldr	x8, [x8, #0x30]
100ed5f10:     	mov	x0, x26
100ed5f14:     	blr	x8
100ed5f18:     	ldr	x26, [sp, #0x78]
100ed5f1c:     	cbz	x25, 0x100ed6958 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x16e8>
100ed5f20:     	mov	w8, #0x3e               ; =62
100ed5f24:     	str	w8, [x21, #0x28]
100ed5f28:     	mov	x0, x20
100ed5f2c:     	mov	x1, x24
100ed5f30:     	mov	x2, x25
100ed5f34:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ed5f38:     	mov	x24, x0
100ed5f3c:     	ldr	x8, [x25]
100ed5f40:     	subs	x8, x8, #0x1
100ed5f44:     	str	x8, [x25]
100ed5f48:     	b.ne	0x100ed5f5c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xcec>
100ed5f4c:     	ldr	x8, [x25, #0x8]
100ed5f50:     	ldr	x8, [x8, #0x30]
100ed5f54:     	mov	x0, x25
100ed5f58:     	blr	x8
100ed5f5c:     	cbz	x24, 0x100ed6964 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x16f4>
100ed5f60:     	mov	w8, #0x3e               ; =62
100ed5f64:     	str	w8, [x21, #0x28]
100ed5f68:     	stp	x27, x24, [x29, #-0x80]
100ed5f6c:     	sub	x2, x29, #0x80
100ed5f70:     	mov	x0, x20
100ed5f74:     	mov	x1, x23
100ed5f78:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed5f7c:     	mov	x23, x0
100ed5f80:     	ldr	x8, [x24]
100ed5f84:     	subs	x8, x8, #0x1
100ed5f88:     	str	x8, [x24]
100ed5f8c:     	b.ne	0x100ed5fa0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xd30>
100ed5f90:     	ldr	x8, [x24, #0x8]
100ed5f94:     	ldr	x8, [x8, #0x30]
100ed5f98:     	mov	x0, x24
100ed5f9c:     	blr	x8
100ed5fa0:     	cbz	x23, 0x100ed69a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1730>
100ed5fa4:     	mov	w8, #0x3e               ; =62
100ed5fa8:     	str	w8, [x21, #0x28]
100ed5fac:     	stp	x28, x23, [x29, #-0x80]
100ed5fb0:     	sub	x2, x29, #0x80
100ed5fb4:     	mov	x0, x20
100ed5fb8:     	mov	x1, x22
100ed5fbc:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed5fc0:     	mov	x22, x0
100ed5fc4:     	ldr	x8, [x23]
100ed5fc8:     	subs	x8, x8, #0x1
100ed5fcc:     	str	x8, [x23]
100ed5fd0:     	b.ne	0x100ed5fe4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xd74>
100ed5fd4:     	ldr	x8, [x23, #0x8]
100ed5fd8:     	ldr	x8, [x8, #0x30]
100ed5fdc:     	mov	x0, x23
100ed5fe0:     	blr	x8
100ed5fe4:     	cbz	x22, 0x100ed6958 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x16e8>
100ed5fe8:     	str	x22, [sp, #0x68]
100ed5fec:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed5ff0:     	ldr	x22, [x8, #0xeb8]
100ed5ff4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ed5ff8:     	add	x8, x8, #0x390
100ed5ffc:     	ldr	x23, [x8]
100ed6000:     	ldr	x2, [x22, #0x18]
100ed6004:     	cmn	x2, #0x1
100ed6008:     	b.ne	0x100ed6024 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xdb4>
100ed600c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed6010:     	ldr	x8, [x8, #0x2c0]
100ed6014:     	ldr	x8, [x8, #0x78]
100ed6018:     	mov	x0, x22
100ed601c:     	blr	x8
100ed6020:     	mov	x2, x0
100ed6024:     	ldr	x8, [x23, #0x20]
100ed6028:     	ldrb	w8, [x8, #0xa]
100ed602c:     	cbz	w8, 0x100ed6d78 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1b08>
100ed6030:     	sub	x3, x29, #0x80
100ed6034:     	mov	x0, x23
100ed6038:     	mov	x1, x22
100ed603c:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100ed6040:     	ldur	x8, [x29, #-0x80]
100ed6044:     	cbz	x8, 0x100ed6d90 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1b20>
100ed6048:     	ldr	x22, [x8]
100ed604c:     	cbz	x22, 0x100ed6d90 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1b20>
100ed6050:     	ldr	x26, [x19, #0x28]
100ed6054:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed6058:     	ldr	x23, [x8, #0xee0]
100ed605c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ed6060:     	add	x8, x8, #0x390
100ed6064:     	ldr	x24, [x8]
100ed6068:     	ldr	x2, [x23, #0x18]
100ed606c:     	cmn	x2, #0x1
100ed6070:     	b.ne	0x100ed608c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xe1c>
100ed6074:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed6078:     	ldr	x8, [x8, #0x2c0]
100ed607c:     	ldr	x8, [x8, #0x78]
100ed6080:     	mov	x0, x23
100ed6084:     	blr	x8
100ed6088:     	mov	x2, x0
100ed608c:     	ldr	x8, [x24, #0x20]
100ed6090:     	ldrb	w8, [x8, #0xa]
100ed6094:     	cbz	w8, 0x100ed6d94 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1b24>
100ed6098:     	sub	x3, x29, #0x80
100ed609c:     	mov	x0, x24
100ed60a0:     	mov	x1, x23
100ed60a4:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100ed60a8:     	ldur	x8, [x29, #-0x80]
100ed60ac:     	cbz	x8, 0x100ed6dac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1b3c>
100ed60b0:     	ldr	x24, [x8]
100ed60b4:     	cbz	x24, 0x100ed6dac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1b3c>
100ed60b8:     	ldr	x0, [x19, #0x38]
100ed60bc:     	ldr	x27, [sp, #0x70]
100ed60c0:     	mov	x1, x27
100ed60c4:     	bl	0x10242a910 <_BINARY_OPERATION_SUB_OBJECT_FLOAT_OBJECT>
100ed60c8:     	mov	x23, x0
100ed60cc:     	cbz	x0, 0x100ed6a1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x17ac>
100ed60d0:     	bl	0x100ed41c8 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_finite_number>
100ed60d4:     	cbz	x0, 0x100ed6db0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1b40>
100ed60d8:     	mov	x25, x0
100ed60dc:     	ldr	x2, [x19, #0x160]
100ed60e0:     	ldr	x20, [sp, #0x90]
100ed60e4:     	mov	x0, x20
100ed60e8:     	ldr	x1, [sp, #0x80]
100ed60ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ed60f0:     	cbz	x0, 0x100ed6a88 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1818>
100ed60f4:     	mov	x28, x0
100ed60f8:     	mov	w8, #0x3f               ; =63
100ed60fc:     	str	w8, [x21, #0x28]
100ed6100:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed6104:     	ldr	x2, [x8, #0xf70]
100ed6108:     	mov	x0, x20
100ed610c:     	mov	x1, x28
100ed6110:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100ed6114:     	mov	x27, x0
100ed6118:     	ldr	x8, [x28]
100ed611c:     	subs	x8, x8, #0x1
100ed6120:     	str	x8, [x28]
100ed6124:     	b.ne	0x100ed6138 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xec8>
100ed6128:     	ldr	x8, [x28, #0x8]
100ed612c:     	ldr	x8, [x8, #0x30]
100ed6130:     	mov	x0, x28
100ed6134:     	blr	x8
100ed6138:     	cbz	x27, 0x100ed6a58 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x17e8>
100ed613c:     	mov	w8, #0x3f               ; =63
100ed6140:     	str	w8, [x21, #0x28]
100ed6144:     	ldr	x0, [sp, #0x90]
100ed6148:     	mov	x1, x25
100ed614c:     	mov	x2, x27
100ed6150:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ed6154:     	mov	x25, x0
100ed6158:     	ldr	x8, [x27]
100ed615c:     	subs	x8, x8, #0x1
100ed6160:     	str	x8, [x27]
100ed6164:     	b.ne	0x100ed6178 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xf08>
100ed6168:     	ldr	x8, [x27, #0x8]
100ed616c:     	ldr	x8, [x8, #0x30]
100ed6170:     	mov	x0, x27
100ed6174:     	blr	x8
100ed6178:     	cbz	x25, 0x100ed6a58 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x17e8>
100ed617c:     	mov	w8, #0x3f               ; =63
100ed6180:     	str	w8, [x21, #0x28]
100ed6184:     	stp	x23, x25, [x29, #-0x80]
100ed6188:     	sub	x2, x29, #0x80
100ed618c:     	ldr	x0, [sp, #0x90]
100ed6190:     	mov	x1, x24
100ed6194:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed6198:     	mov	x24, x0
100ed619c:     	ldr	x8, [x23]
100ed61a0:     	subs	x8, x8, #0x1
100ed61a4:     	str	x8, [x23]
100ed61a8:     	b.eq	0x100ed6ae4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1874>
100ed61ac:     	ldr	x8, [x25]
100ed61b0:     	subs	x8, x8, #0x1
100ed61b4:     	str	x8, [x25]
100ed61b8:     	b.eq	0x100ed6b04 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1894>
100ed61bc:     	cbz	x24, 0x100ed6b18 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x18a8>
100ed61c0:     	mov	w8, #0x3f               ; =63
100ed61c4:     	str	w8, [x21, #0x28]
100ed61c8:     	stp	x26, x24, [x29, #-0x80]
100ed61cc:     	sub	x2, x29, #0x80
100ed61d0:     	ldr	x0, [sp, #0x90]
100ed61d4:     	mov	x1, x22
100ed61d8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed61dc:     	str	x0, [sp, #0x60]
100ed61e0:     	ldr	x8, [x24]
100ed61e4:     	subs	x8, x8, #0x1
100ed61e8:     	str	x8, [x24]
100ed61ec:     	b.ne	0x100ed6200 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xf90>
100ed61f0:     	ldr	x8, [x24, #0x8]
100ed61f4:     	ldr	x8, [x8, #0x30]
100ed61f8:     	mov	x0, x24
100ed61fc:     	blr	x8
100ed6200:     	ldr	x8, [sp, #0x60]
100ed6204:     	cbz	x8, 0x100ed6b88 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1918>
100ed6208:     	adrp	x26, 0x102626000 <__MergedGlobals.72+0x140>
100ed620c:     	add	x26, x26, #0xeb8
100ed6210:     	ldr	x0, [x26]
100ed6214:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed6218:     	mov	x27, x0
100ed621c:     	ldr	x8, [x19, #0x28]
100ed6220:     	str	x8, [sp, #0x58]
100ed6224:     	ldr	x0, [x26, #0x28]
100ed6228:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed622c:     	mov	x24, x0
100ed6230:     	ldr	x0, [x19, #0x38]
100ed6234:     	ldr	x1, [sp, #0x68]
100ed6238:     	bl	0x10242a910 <_BINARY_OPERATION_SUB_OBJECT_FLOAT_OBJECT>
100ed623c:     	cbz	x0, 0x100ed6c0c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x199c>
100ed6240:     	mov	x22, x0
100ed6244:     	bl	0x100ed41c8 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_finite_number>
100ed6248:     	cbz	x0, 0x100ed6ea0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1c30>
100ed624c:     	mov	x25, x0
100ed6250:     	ldr	x2, [x19, #0x160]
100ed6254:     	ldr	x0, [sp, #0x90]
100ed6258:     	ldr	x1, [sp, #0x80]
100ed625c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ed6260:     	cbz	x0, 0x100ed6bbc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x194c>
100ed6264:     	mov	x23, x0
100ed6268:     	mov	w8, #0x40               ; =64
100ed626c:     	str	w8, [x21, #0x28]
100ed6270:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed6274:     	ldr	x2, [x8, #0xf78]
100ed6278:     	ldr	x0, [sp, #0x90]
100ed627c:     	mov	x1, x23
100ed6280:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100ed6284:     	mov	x28, x0
100ed6288:     	ldr	x8, [x23]
100ed628c:     	subs	x8, x8, #0x1
100ed6290:     	str	x8, [x23]
100ed6294:     	b.ne	0x100ed62a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1038>
100ed6298:     	ldr	x8, [x23, #0x8]
100ed629c:     	ldr	x8, [x8, #0x30]
100ed62a0:     	mov	x0, x23
100ed62a4:     	blr	x8
100ed62a8:     	cbz	x28, 0x100ed6bbc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x194c>
100ed62ac:     	mov	w8, #0x40               ; =64
100ed62b0:     	str	w8, [x21, #0x28]
100ed62b4:     	ldr	x0, [sp, #0x90]
100ed62b8:     	mov	x1, x25
100ed62bc:     	mov	x2, x28
100ed62c0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ed62c4:     	mov	x25, x0
100ed62c8:     	ldr	x8, [x28]
100ed62cc:     	subs	x8, x8, #0x1
100ed62d0:     	str	x8, [x28]
100ed62d4:     	b.ne	0x100ed62e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1078>
100ed62d8:     	ldr	x8, [x28, #0x8]
100ed62dc:     	ldr	x8, [x8, #0x30]
100ed62e0:     	mov	x0, x28
100ed62e4:     	blr	x8
100ed62e8:     	cbz	x25, 0x100ed6bbc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x194c>
100ed62ec:     	mov	w8, #0x40               ; =64
100ed62f0:     	str	w8, [x21, #0x28]
100ed62f4:     	stp	x22, x25, [x29, #-0x80]
100ed62f8:     	sub	x2, x29, #0x80
100ed62fc:     	ldr	x0, [sp, #0x90]
100ed6300:     	mov	x1, x24
100ed6304:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed6308:     	mov	x24, x0
100ed630c:     	ldr	x8, [x22]
100ed6310:     	subs	x8, x8, #0x1
100ed6314:     	str	x8, [x22]
100ed6318:     	b.eq	0x100ed6cac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1a3c>
100ed631c:     	ldr	x8, [x25]
100ed6320:     	subs	x8, x8, #0x1
100ed6324:     	str	x8, [x25]
100ed6328:     	b.eq	0x100ed6ccc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1a5c>
100ed632c:     	cbz	x24, 0x100ed6ce0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1a70>
100ed6330:     	mov	w8, #0x40               ; =64
100ed6334:     	str	w8, [x21, #0x28]
100ed6338:     	ldr	x8, [sp, #0x58]
100ed633c:     	stp	x8, x24, [x29, #-0x80]
100ed6340:     	sub	x2, x29, #0x80
100ed6344:     	ldr	x0, [sp, #0x90]
100ed6348:     	mov	x1, x27
100ed634c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed6350:     	mov	x28, x0
100ed6354:     	ldr	x8, [x24]
100ed6358:     	subs	x8, x8, #0x1
100ed635c:     	str	x8, [x24]
100ed6360:     	b.ne	0x100ed6374 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1104>
100ed6364:     	ldr	x8, [x24, #0x8]
100ed6368:     	ldr	x8, [x8, #0x30]
100ed636c:     	mov	x0, x24
100ed6370:     	blr	x8
100ed6374:     	cbz	x28, 0x100ed6ce8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1a78>
100ed6378:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed637c:     	ldr	x0, [x8, #0xee0]
100ed6380:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed6384:     	mov	x20, x0
100ed6388:     	ldr	x27, [x19, #0x38]
100ed638c:     	bl	0x100ed1efc <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$math>
100ed6390:     	cbz	x0, 0x100ed6f4c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1cdc>
100ed6394:     	mov	x1, x0
100ed6398:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed639c:     	ldr	x2, [x8, #0xf80]
100ed63a0:     	ldr	x0, [sp, #0x90]
100ed63a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ed63a8:     	cbz	x0, 0x100ed6d48 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1ad8>
100ed63ac:     	mov	x22, x0
100ed63b0:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed63b4:     	ldr	x0, [x8, #0xeb8]
100ed63b8:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed63bc:     	mov	x24, x0
100ed63c0:     	ldr	x23, [x19, #0x28]
100ed63c4:     	ldr	x0, [sp, #0x60]
100ed63c8:     	mov	x1, x28
100ed63cc:     	bl	0x102428a4c <_BINARY_OPERATION_MULT_OBJECT_OBJECT_OBJECT>
100ed63d0:     	cbz	x0, 0x100ed6cf8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1a88>
100ed63d4:     	mov	x25, x0
100ed63d8:     	mov	w8, #0x41               ; =65
100ed63dc:     	str	w8, [x21, #0x28]
100ed63e0:     	stp	x23, x0, [x29, #-0x80]
100ed63e4:     	sub	x2, x29, #0x80
100ed63e8:     	ldr	x0, [sp, #0x90]
100ed63ec:     	mov	x1, x24
100ed63f0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed63f4:     	mov	x24, x0
100ed63f8:     	ldr	x8, [x25]
100ed63fc:     	subs	x8, x8, #0x1
100ed6400:     	str	x8, [x25]
100ed6404:     	b.ne	0x100ed6418 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x11a8>
100ed6408:     	ldr	x8, [x25, #0x8]
100ed640c:     	ldr	x8, [x8, #0x30]
100ed6410:     	mov	x0, x25
100ed6414:     	blr	x8
100ed6418:     	cbz	x24, 0x100ed6cf8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1a88>
100ed641c:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed6420:     	ldr	x1, [x8, #0xf88]
100ed6424:     	mov	x0, x24
100ed6428:     	bl	0x10242bdf8 <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_FLOAT>
100ed642c:     	mov	x25, x0
100ed6430:     	ldr	x8, [x24]
100ed6434:     	subs	x8, x8, #0x1
100ed6438:     	str	x8, [x24]
100ed643c:     	b.ne	0x100ed6450 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x11e0>
100ed6440:     	ldr	x8, [x24, #0x8]
100ed6444:     	ldr	x8, [x8, #0x30]
100ed6448:     	mov	x0, x24
100ed644c:     	blr	x8
100ed6450:     	cbz	x25, 0x100ed6cf8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1a88>
100ed6454:     	mov	w8, #0x41               ; =65
100ed6458:     	str	w8, [x21, #0x28]
100ed645c:     	ldr	x0, [sp, #0x90]
100ed6460:     	mov	x1, x22
100ed6464:     	mov	x2, x25
100ed6468:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ed646c:     	mov	x24, x0
100ed6470:     	ldr	x8, [x22]
100ed6474:     	subs	x8, x8, #0x1
100ed6478:     	str	x8, [x22]
100ed647c:     	b.eq	0x100ed6dd8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1b68>
100ed6480:     	ldr	x8, [x25]
100ed6484:     	subs	x8, x8, #0x1
100ed6488:     	str	x8, [x25]
100ed648c:     	b.eq	0x100ed6df8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1b88>
100ed6490:     	cbz	x24, 0x100ed6e0c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1b9c>
100ed6494:     	mov	w8, #0x41               ; =65
100ed6498:     	str	w8, [x21, #0x28]
100ed649c:     	stp	x27, x24, [x29, #-0x80]
100ed64a0:     	sub	x2, x29, #0x80
100ed64a4:     	ldr	x0, [sp, #0x90]
100ed64a8:     	mov	x1, x20
100ed64ac:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed64b0:     	mov	x23, x0
100ed64b4:     	ldr	x8, [x24]
100ed64b8:     	subs	x8, x8, #0x1
100ed64bc:     	str	x8, [x24]
100ed64c0:     	b.ne	0x100ed64d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1264>
100ed64c4:     	ldr	x8, [x24, #0x8]
100ed64c8:     	ldr	x8, [x8, #0x30]
100ed64cc:     	mov	x0, x24
100ed64d0:     	blr	x8
100ed64d4:     	cbz	x23, 0x100ed6e14 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1ba4>
100ed64d8:     	ldr	x0, [x26, #0x28]
100ed64dc:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed64e0:     	mov	x20, x0
100ed64e4:     	ldr	x0, [x26]
100ed64e8:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed64ec:     	mov	x27, x0
100ed64f0:     	ldr	x22, [x19, #0x28]
100ed64f4:     	ldr	x0, [x19, #0x38]
100ed64f8:     	ldr	x1, [sp, #0x70]
100ed64fc:     	bl	0x10242a910 <_BINARY_OPERATION_SUB_OBJECT_FLOAT_OBJECT>
100ed6500:     	mov	x24, x0
100ed6504:     	cbz	x0, 0x100ed6e2c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1bbc>
100ed6508:     	mov	x0, x24
100ed650c:     	ldr	x1, [sp, #0x60]
100ed6510:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
100ed6514:     	mov	x25, x0
100ed6518:     	ldr	x8, [x24]
100ed651c:     	subs	x8, x8, #0x1
100ed6520:     	str	x8, [x24]
100ed6524:     	b.ne	0x100ed6538 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x12c8>
100ed6528:     	ldr	x8, [x24, #0x8]
100ed652c:     	ldr	x8, [x8, #0x30]
100ed6530:     	mov	x0, x24
100ed6534:     	blr	x8
100ed6538:     	cbz	x25, 0x100ed6e20 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1bb0>
100ed653c:     	mov	w8, #0x45               ; =69
100ed6540:     	str	w8, [x21, #0x28]
100ed6544:     	stp	x22, x25, [x29, #-0x80]
100ed6548:     	sub	x2, x29, #0x80
100ed654c:     	ldr	x0, [sp, #0x90]
100ed6550:     	mov	x1, x27
100ed6554:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed6558:     	mov	x22, x0
100ed655c:     	ldr	x8, [x25]
100ed6560:     	subs	x8, x8, #0x1
100ed6564:     	str	x8, [x25]
100ed6568:     	b.ne	0x100ed657c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x130c>
100ed656c:     	ldr	x8, [x25, #0x8]
100ed6570:     	ldr	x8, [x8, #0x30]
100ed6574:     	mov	x0, x25
100ed6578:     	blr	x8
100ed657c:     	cbz	x22, 0x100ed6e20 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1bb0>
100ed6580:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed6584:     	ldr	x0, [x8, #0xeb8]
100ed6588:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed658c:     	mov	x27, x0
100ed6590:     	ldr	x9, [x19, #0x28]
100ed6594:     	str	x9, [sp, #0x58]
100ed6598:     	ldr	x0, [x19, #0x38]
100ed659c:     	ldr	x1, [sp, #0x68]
100ed65a0:     	bl	0x10242a910 <_BINARY_OPERATION_SUB_OBJECT_FLOAT_OBJECT>
100ed65a4:     	cbz	x0, 0x100ed6e54 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1be4>
100ed65a8:     	mov	x24, x0
100ed65ac:     	mov	x1, x28
100ed65b0:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
100ed65b4:     	mov	x25, x0
100ed65b8:     	ldr	x8, [x24]
100ed65bc:     	subs	x8, x8, #0x1
100ed65c0:     	str	x8, [x24]
100ed65c4:     	b.ne	0x100ed65d8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1368>
100ed65c8:     	ldr	x8, [x24, #0x8]
100ed65cc:     	ldr	x8, [x8, #0x30]
100ed65d0:     	mov	x0, x24
100ed65d4:     	blr	x8
100ed65d8:     	cbz	x25, 0x100ed6e54 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1be4>
100ed65dc:     	mov	w8, #0x46               ; =70
100ed65e0:     	str	w8, [x21, #0x28]
100ed65e4:     	ldr	x8, [sp, #0x58]
100ed65e8:     	stp	x8, x25, [x29, #-0x80]
100ed65ec:     	sub	x2, x29, #0x80
100ed65f0:     	ldr	x0, [sp, #0x90]
100ed65f4:     	mov	x1, x27
100ed65f8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed65fc:     	mov	x27, x0
100ed6600:     	ldr	x8, [x25]
100ed6604:     	subs	x8, x8, #0x1
100ed6608:     	str	x8, [x25]
100ed660c:     	b.ne	0x100ed6620 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x13b0>
100ed6610:     	ldr	x8, [x25, #0x8]
100ed6614:     	ldr	x8, [x8, #0x30]
100ed6618:     	mov	x0, x25
100ed661c:     	blr	x8
100ed6620:     	cbz	x27, 0x100ed6e54 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1be4>
100ed6624:     	mov	w8, #0x42               ; =66
100ed6628:     	str	w8, [x21, #0x28]
100ed662c:     	ldp	x8, x9, [sp, #0x68]
100ed6630:     	stp	x9, x8, [x29, #-0x80]
100ed6634:     	stp	x22, x27, [x29, #-0x70]
100ed6638:     	sub	x2, x29, #0x80
100ed663c:     	ldr	x0, [sp, #0x90]
100ed6640:     	mov	x1, x20
100ed6644:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
100ed6648:     	mov	x24, x0
100ed664c:     	ldr	x8, [x22]
100ed6650:     	subs	x8, x8, #0x1
100ed6654:     	str	x8, [x22]
100ed6658:     	b.eq	0x100ed6ef0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1c80>
100ed665c:     	ldr	x8, [x27]
100ed6660:     	subs	x8, x8, #0x1
100ed6664:     	str	x8, [x27]
100ed6668:     	b.eq	0x100ed6f10 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1ca0>
100ed666c:     	cbz	x24, 0x100ed6f24 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1cb4>
100ed6670:     	ldr	x0, [x26, #0x28]
100ed6674:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed6678:     	mov	x20, x0
100ed667c:     	ldr	x27, [x19, #0x38]
100ed6680:     	ldr	x0, [x26]
100ed6684:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed6688:     	mov	x1, x0
100ed668c:     	ldr	x8, [x19, #0x28]
100ed6690:     	mov	w9, #0x48               ; =72
100ed6694:     	str	w9, [x21, #0x28]
100ed6698:     	stp	x8, x24, [x29, #-0x80]
100ed669c:     	sub	x2, x29, #0x80
100ed66a0:     	ldr	x0, [sp, #0x90]
100ed66a4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed66a8:     	cbz	x0, 0x100ed6ec8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1c58>
100ed66ac:     	mov	x22, x0
100ed66b0:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed66b4:     	ldr	x1, [x8, #0xf90]
100ed66b8:     	bl	0x10242bdf8 <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_FLOAT>
100ed66bc:     	mov	x25, x0
100ed66c0:     	ldr	x8, [x22]
100ed66c4:     	subs	x8, x8, #0x1
100ed66c8:     	str	x8, [x22]
100ed66cc:     	b.ne	0x100ed66e0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1470>
100ed66d0:     	ldr	x8, [x22, #0x8]
100ed66d4:     	ldr	x8, [x8, #0x30]
100ed66d8:     	mov	x0, x22
100ed66dc:     	blr	x8
100ed66e0:     	cbz	x25, 0x100ed6ec8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1c58>
100ed66e4:     	mov	w8, #0x48               ; =72
100ed66e8:     	str	w8, [x21, #0x28]
100ed66ec:     	stp	x27, x25, [x29, #-0x80]
100ed66f0:     	sub	x2, x29, #0x80
100ed66f4:     	ldr	x0, [sp, #0x90]
100ed66f8:     	mov	x1, x20
100ed66fc:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed6700:     	mov	x20, x0
100ed6704:     	ldr	x8, [x25]
100ed6708:     	subs	x8, x8, #0x1
100ed670c:     	str	x8, [x25]
100ed6710:     	b.ne	0x100ed6724 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x14b4>
100ed6714:     	ldr	x8, [x25, #0x8]
100ed6718:     	ldr	x8, [x8, #0x30]
100ed671c:     	mov	x0, x25
100ed6720:     	blr	x8
100ed6724:     	cbz	x20, 0x100ed6ec8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1c58>
100ed6728:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed672c:     	ldr	x1, [x8, #0xf98]
100ed6730:     	ldr	x0, [sp, #0x78]
100ed6734:     	bl	0x102426e0c <_BINARY_OPERATION_MULT_OBJECT_OBJECT_FLOAT>
100ed6738:     	cbz	x0, 0x100ed7174 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1f04>
100ed673c:     	mov	x25, x0
100ed6740:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed6744:     	ldr	x1, [x8, #0xfa0]
100ed6748:     	mov	x0, x23
100ed674c:     	bl	0x102426e0c <_BINARY_OPERATION_MULT_OBJECT_OBJECT_FLOAT>
100ed6750:     	cbz	x0, 0x100ed6f64 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1cf4>
100ed6754:     	mov	x22, x0
100ed6758:     	mov	x0, x25
100ed675c:     	mov	x1, x22
100ed6760:     	bl	0x1024238a0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_OBJECT>
100ed6764:     	mov	x19, x0
100ed6768:     	ldr	x8, [x25]
100ed676c:     	subs	x8, x8, #0x1
100ed6770:     	str	x8, [x25]
100ed6774:     	b.eq	0x100ed6fa4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1d34>
100ed6778:     	ldr	x8, [x22]
100ed677c:     	subs	x8, x8, #0x1
100ed6780:     	str	x8, [x22]
100ed6784:     	b.eq	0x100ed6fc4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1d54>
100ed6788:     	cbnz	x19, 0x100ed6fd8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1d68>
100ed678c:     	b	0x100ed7174 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1f04>
100ed6790:     	mov	x12, #0x0               ; =0
100ed6794:     	mov	x24, #0x0               ; =0
100ed6798:     	mov	x23, #0x0               ; =0
100ed679c:     	mov	x28, #0x0               ; =0
100ed67a0:     	mov	x11, #0x0               ; =0
100ed67a4:     	mov	x10, #0x0               ; =0
100ed67a8:     	mov	x27, #0x0               ; =0
100ed67ac:     	b	0x100ed67d8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1568>
100ed67b0:     	mov	x12, #0x0               ; =0
100ed67b4:     	mov	x24, #0x0               ; =0
100ed67b8:     	b	0x100ed67c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1550>
100ed67bc:     	mov	x12, #0x0               ; =0
100ed67c0:     	mov	x23, #0x0               ; =0
100ed67c4:     	mov	x28, #0x0               ; =0
100ed67c8:     	mov	x11, #0x0               ; =0
100ed67cc:     	mov	x10, #0x0               ; =0
100ed67d0:     	mov	x27, #0x0               ; =0
100ed67d4:     	mov	x26, #0x0               ; =0
100ed67d8:     	ldr	q0, [x20, #0x60]
100ed67dc:     	str	q0, [sp, #0xa0]
100ed67e0:     	ldr	x8, [x20, #0x70]
100ed67e4:     	str	x8, [sp, #0xb0]
100ed67e8:     	stp	xzr, xzr, [x20, #0x68]
100ed67ec:     	str	xzr, [x20, #0x60]
100ed67f0:     	mov	w1, #0x3c               ; =60
100ed67f4:     	ldr	x9, [sp, #0x80]
100ed67f8:     	b	0x100ed5560 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2f0>
100ed67fc:     	mov	x12, #0x0               ; =0
100ed6800:     	mov	x24, #0x0               ; =0
100ed6804:     	b	0x100ed67c4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1554>
100ed6808:     	mov	x12, #0x0               ; =0
100ed680c:     	mov	x24, #0x0               ; =0
100ed6810:     	mov	x23, #0x0               ; =0
100ed6814:     	mov	x28, #0x0               ; =0
100ed6818:     	mov	x11, #0x0               ; =0
100ed681c:     	mov	x10, #0x0               ; =0
100ed6820:     	mov	x27, #0x0               ; =0
100ed6824:     	mov	x26, #0x0               ; =0
100ed6828:     	ldr	q0, [x20, #0x60]
100ed682c:     	str	q0, [sp, #0xa0]
100ed6830:     	ldr	x8, [x20, #0x70]
100ed6834:     	str	x8, [sp, #0xb0]
100ed6838:     	stp	xzr, xzr, [x20, #0x68]
100ed683c:     	str	xzr, [x20, #0x60]
100ed6840:     	mov	w1, #0x3c               ; =60
100ed6844:     	b	0x100ed5560 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2f0>
100ed6848:     	mov	x12, #0x0               ; =0
100ed684c:     	mov	x24, #0x0               ; =0
100ed6850:     	mov	x23, #0x0               ; =0
100ed6854:     	mov	x28, #0x0               ; =0
100ed6858:     	mov	x11, #0x0               ; =0
100ed685c:     	mov	x10, #0x0               ; =0
100ed6860:     	mov	x27, #0x0               ; =0
100ed6864:     	ldr	q0, [x20, #0x60]
100ed6868:     	str	q0, [sp, #0xa0]
100ed686c:     	ldr	x8, [x20, #0x70]
100ed6870:     	str	x8, [sp, #0xb0]
100ed6874:     	stp	xzr, xzr, [x20, #0x68]
100ed6878:     	str	xzr, [x20, #0x60]
100ed687c:     	mov	w1, #0x3d               ; =61
100ed6880:     	ldp	x26, x9, [sp, #0x78]
100ed6884:     	b	0x100ed5560 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2f0>
100ed6888:     	mov	x12, #0x0               ; =0
100ed688c:     	mov	x24, #0x0               ; =0
100ed6890:     	b	0x100ed6898 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1628>
100ed6894:     	mov	x12, #0x0               ; =0
100ed6898:     	mov	x23, #0x0               ; =0
100ed689c:     	mov	x28, #0x0               ; =0
100ed68a0:     	mov	x11, #0x0               ; =0
100ed68a4:     	mov	x10, #0x0               ; =0
100ed68a8:     	mov	x27, #0x0               ; =0
100ed68ac:     	ldr	q0, [x20, #0x60]
100ed68b0:     	str	q0, [sp, #0xa0]
100ed68b4:     	ldr	x8, [x20, #0x70]
100ed68b8:     	str	x8, [sp, #0xb0]
100ed68bc:     	stp	xzr, xzr, [x20, #0x68]
100ed68c0:     	str	xzr, [x20, #0x60]
100ed68c4:     	mov	w1, #0x3d               ; =61
100ed68c8:     	ldr	x9, [sp, #0x80]
100ed68cc:     	b	0x100ed5560 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2f0>
100ed68d0:     	mov	x12, #0x0               ; =0
100ed68d4:     	mov	x24, #0x0               ; =0
100ed68d8:     	b	0x100ed689c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x162c>
100ed68dc:     	mov	x12, #0x0               ; =0
100ed68e0:     	mov	x24, #0x0               ; =0
100ed68e4:     	mov	x23, #0x0               ; =0
100ed68e8:     	mov	x28, #0x0               ; =0
100ed68ec:     	mov	x11, #0x0               ; =0
100ed68f0:     	mov	x10, #0x0               ; =0
100ed68f4:     	mov	x27, #0x0               ; =0
100ed68f8:     	ldr	q0, [x20, #0x60]
100ed68fc:     	str	q0, [sp, #0xa0]
100ed6900:     	ldr	x8, [x20, #0x70]
100ed6904:     	str	x8, [sp, #0xb0]
100ed6908:     	stp	xzr, xzr, [x20, #0x68]
100ed690c:     	str	xzr, [x20, #0x60]
100ed6910:     	mov	w1, #0x3d               ; =61
100ed6914:     	b	0x100ed5560 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2f0>
100ed6918:     	mov	x12, #0x0               ; =0
100ed691c:     	mov	x24, #0x0               ; =0
100ed6920:     	mov	x23, #0x0               ; =0
100ed6924:     	mov	x28, #0x0               ; =0
100ed6928:     	mov	x11, #0x0               ; =0
100ed692c:     	mov	x10, #0x0               ; =0
100ed6930:     	ldr	q0, [x20, #0x60]
100ed6934:     	str	q0, [sp, #0xa0]
100ed6938:     	ldr	x8, [x20, #0x70]
100ed693c:     	str	x8, [sp, #0xb0]
100ed6940:     	stp	xzr, xzr, [x20, #0x68]
100ed6944:     	str	xzr, [x20, #0x60]
100ed6948:     	mov	w1, #0x3e               ; =62
100ed694c:     	ldp	x26, x9, [sp, #0x78]
100ed6950:     	ldr	x27, [sp, #0x70]
100ed6954:     	b	0x100ed5560 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2f0>
100ed6958:     	mov	x12, #0x0               ; =0
100ed695c:     	mov	x24, #0x0               ; =0
100ed6960:     	b	0x100ed6968 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x16f8>
100ed6964:     	mov	x12, #0x0               ; =0
100ed6968:     	mov	x23, #0x0               ; =0
100ed696c:     	mov	x28, #0x0               ; =0
100ed6970:     	mov	x11, #0x0               ; =0
100ed6974:     	mov	x10, #0x0               ; =0
100ed6978:     	ldr	q0, [x20, #0x60]
100ed697c:     	str	q0, [sp, #0xa0]
100ed6980:     	ldr	x8, [x20, #0x70]
100ed6984:     	str	x8, [sp, #0xb0]
100ed6988:     	stp	xzr, xzr, [x20, #0x68]
100ed698c:     	str	xzr, [x20, #0x60]
100ed6990:     	mov	w1, #0x3e               ; =62
100ed6994:     	ldr	x9, [sp, #0x80]
100ed6998:     	ldr	x27, [sp, #0x70]
100ed699c:     	b	0x100ed5560 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2f0>
100ed69a0:     	mov	x12, #0x0               ; =0
100ed69a4:     	mov	x24, #0x0               ; =0
100ed69a8:     	b	0x100ed696c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x16fc>
100ed69ac:     	sub	x3, x29, #0x80
100ed69b0:     	mov	x0, x23
100ed69b4:     	mov	x1, x22
100ed69b8:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100ed69bc:     	ldr	x25, [sp, #0x98]
100ed69c0:     	ldur	x8, [x29, #-0x80]
100ed69c4:     	cbnz	x8, 0x100ed5a38 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x7c8>
100ed69c8:     	bl	0x1024c6134 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score.cold.8>
100ed69cc:     	sub	x3, x29, #0x80
100ed69d0:     	mov	x0, x24
100ed69d4:     	mov	x1, x23
100ed69d8:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100ed69dc:     	ldur	x8, [x29, #-0x80]
100ed69e0:     	cbnz	x8, 0x100ed5a98 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x828>
100ed69e4:     	bl	0x1024c6124 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score.cold.7>
100ed69e8:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed69ec:     	ldr	x2, [x8, #0xec0]
100ed69f0:     	add	x1, sp, #0xa0
100ed69f4:     	mov	x0, x20
100ed69f8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ed69fc:     	mov	x12, #0x0               ; =0
100ed6a00:     	mov	x23, #0x0               ; =0
100ed6a04:     	mov	x28, #0x0               ; =0
100ed6a08:     	mov	x11, #0x0               ; =0
100ed6a0c:     	mov	x10, #0x0               ; =0
100ed6a10:     	mov	x27, #0x0               ; =0
100ed6a14:     	mov	x26, #0x0               ; =0
100ed6a18:     	b	0x100ed67f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1580>
100ed6a1c:     	mov	x12, #0x0               ; =0
100ed6a20:     	mov	x24, #0x0               ; =0
100ed6a24:     	mov	x28, #0x0               ; =0
100ed6a28:     	mov	x11, #0x0               ; =0
100ed6a2c:     	ldr	x9, [sp, #0x90]
100ed6a30:     	ldr	q0, [x9, #0x60]
100ed6a34:     	str	q0, [sp, #0xa0]
100ed6a38:     	ldr	x8, [x9, #0x70]
100ed6a3c:     	str	x8, [sp, #0xb0]
100ed6a40:     	stp	xzr, xzr, [x9, #0x68]
100ed6a44:     	str	xzr, [x9, #0x60]
100ed6a48:     	mov	w1, #0x3f               ; =63
100ed6a4c:     	ldp	x26, x9, [sp, #0x78]
100ed6a50:     	ldr	x10, [sp, #0x68]
100ed6a54:     	b	0x100ed5560 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2f0>
100ed6a58:     	ldr	x9, [sp, #0x90]
100ed6a5c:     	ldr	q0, [x9, #0x60]
100ed6a60:     	str	q0, [sp, #0xa0]
100ed6a64:     	ldr	x8, [x9, #0x70]
100ed6a68:     	str	x8, [sp, #0xb0]
100ed6a6c:     	stp	xzr, xzr, [x9, #0x68]
100ed6a70:     	str	xzr, [x9, #0x60]
100ed6a74:     	ldr	x8, [x23]
100ed6a78:     	subs	x8, x8, #0x1
100ed6a7c:     	str	x8, [x23]
100ed6a80:     	b.ne	0x100ed6ac0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1850>
100ed6a84:     	b	0x100ed6ab0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1840>
100ed6a88:     	ldr	q0, [x20, #0x60]
100ed6a8c:     	str	q0, [sp, #0xa0]
100ed6a90:     	ldr	x8, [x20, #0x70]
100ed6a94:     	str	x8, [sp, #0xb0]
100ed6a98:     	stp	xzr, xzr, [x20, #0x68]
100ed6a9c:     	str	xzr, [x20, #0x60]
100ed6aa0:     	ldr	x8, [x23]
100ed6aa4:     	subs	x8, x8, #0x1
100ed6aa8:     	str	x8, [x23]
100ed6aac:     	b.ne	0x100ed6ac0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1850>
100ed6ab0:     	ldr	x8, [x23, #0x8]
100ed6ab4:     	ldr	x8, [x8, #0x30]
100ed6ab8:     	mov	x0, x23
100ed6abc:     	blr	x8
100ed6ac0:     	mov	x12, #0x0               ; =0
100ed6ac4:     	mov	x24, #0x0               ; =0
100ed6ac8:     	mov	x23, #0x0               ; =0
100ed6acc:     	mov	x28, #0x0               ; =0
100ed6ad0:     	mov	x11, #0x0               ; =0
100ed6ad4:     	mov	w1, #0x3f               ; =63
100ed6ad8:     	ldp	x26, x9, [sp, #0x78]
100ed6adc:     	ldp	x10, x27, [sp, #0x68]
100ed6ae0:     	b	0x100ed5560 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2f0>
100ed6ae4:     	ldr	x8, [x23, #0x8]
100ed6ae8:     	ldr	x8, [x8, #0x30]
100ed6aec:     	mov	x0, x23
100ed6af0:     	blr	x8
100ed6af4:     	ldr	x8, [x25]
100ed6af8:     	subs	x8, x8, #0x1
100ed6afc:     	str	x8, [x25]
100ed6b00:     	b.ne	0x100ed61bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xf4c>
100ed6b04:     	ldr	x8, [x25, #0x8]
100ed6b08:     	ldr	x8, [x8, #0x30]
100ed6b0c:     	mov	x0, x25
100ed6b10:     	blr	x8
100ed6b14:     	cbnz	x24, 0x100ed61c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xf50>
100ed6b18:     	mov	x12, #0x0               ; =0
100ed6b1c:     	b	0x100ed6b90 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1920>
100ed6b20:     	sub	x3, x29, #0x80
100ed6b24:     	mov	x0, x23
100ed6b28:     	mov	x1, x22
100ed6b2c:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100ed6b30:     	ldur	x8, [x29, #-0x80]
100ed6b34:     	cbnz	x8, 0x100ed5c3c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x9cc>
100ed6b38:     	bl	0x1024c6114 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score.cold.6>
100ed6b3c:     	sub	x3, x29, #0x80
100ed6b40:     	mov	x0, x24
100ed6b44:     	mov	x1, x23
100ed6b48:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100ed6b4c:     	ldur	x8, [x29, #-0x80]
100ed6b50:     	cbnz	x8, 0x100ed5c9c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xa2c>
100ed6b54:     	bl	0x1024c6104 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score.cold.5>
100ed6b58:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed6b5c:     	ldr	x2, [x8, #0xec0]
100ed6b60:     	add	x1, sp, #0xa0
100ed6b64:     	mov	x0, x20
100ed6b68:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ed6b6c:     	mov	x12, #0x0               ; =0
100ed6b70:     	mov	x23, #0x0               ; =0
100ed6b74:     	mov	x28, #0x0               ; =0
100ed6b78:     	mov	x11, #0x0               ; =0
100ed6b7c:     	mov	x10, #0x0               ; =0
100ed6b80:     	mov	x27, #0x0               ; =0
100ed6b84:     	b	0x100ed687c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x160c>
100ed6b88:     	mov	x12, #0x0               ; =0
100ed6b8c:     	mov	x24, #0x0               ; =0
100ed6b90:     	mov	x23, #0x0               ; =0
100ed6b94:     	mov	x28, #0x0               ; =0
100ed6b98:     	mov	x11, #0x0               ; =0
100ed6b9c:     	ldr	x9, [sp, #0x90]
100ed6ba0:     	ldr	q0, [x9, #0x60]
100ed6ba4:     	str	q0, [sp, #0xa0]
100ed6ba8:     	ldr	x8, [x9, #0x70]
100ed6bac:     	str	x8, [sp, #0xb0]
100ed6bb0:     	stp	xzr, xzr, [x9, #0x68]
100ed6bb4:     	str	xzr, [x9, #0x60]
100ed6bb8:     	b	0x100ed6ad4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1864>
100ed6bbc:     	ldr	x9, [sp, #0x90]
100ed6bc0:     	ldr	q0, [x9, #0x60]
100ed6bc4:     	str	q0, [sp, #0xa0]
100ed6bc8:     	ldr	x8, [x9, #0x70]
100ed6bcc:     	str	x8, [sp, #0xb0]
100ed6bd0:     	stp	xzr, xzr, [x9, #0x68]
100ed6bd4:     	str	xzr, [x9, #0x60]
100ed6bd8:     	ldr	x8, [x22]
100ed6bdc:     	subs	x8, x8, #0x1
100ed6be0:     	str	x8, [x22]
100ed6be4:     	b.ne	0x100ed6bf8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1988>
100ed6be8:     	ldr	x8, [x22, #0x8]
100ed6bec:     	ldr	x8, [x8, #0x30]
100ed6bf0:     	mov	x0, x22
100ed6bf4:     	blr	x8
100ed6bf8:     	mov	x12, #0x0               ; =0
100ed6bfc:     	mov	x24, #0x0               ; =0
100ed6c00:     	mov	x23, #0x0               ; =0
100ed6c04:     	mov	x28, #0x0               ; =0
100ed6c08:     	b	0x100ed6c38 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x19c8>
100ed6c0c:     	mov	x12, #0x0               ; =0
100ed6c10:     	mov	x24, #0x0               ; =0
100ed6c14:     	mov	x23, #0x0               ; =0
100ed6c18:     	mov	x28, #0x0               ; =0
100ed6c1c:     	ldr	x9, [sp, #0x90]
100ed6c20:     	ldr	q0, [x9, #0x60]
100ed6c24:     	str	q0, [sp, #0xa0]
100ed6c28:     	ldr	x8, [x9, #0x70]
100ed6c2c:     	str	x8, [sp, #0xb0]
100ed6c30:     	stp	xzr, xzr, [x9, #0x68]
100ed6c34:     	str	xzr, [x9, #0x60]
100ed6c38:     	mov	w1, #0x40               ; =64
100ed6c3c:     	ldp	x26, x9, [sp, #0x78]
100ed6c40:     	ldp	x10, x27, [sp, #0x68]
100ed6c44:     	ldr	x11, [sp, #0x60]
100ed6c48:     	b	0x100ed5560 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2f0>
100ed6c4c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100ed6c50:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100ed6c54:     	ldur	x8, [x29, #-0x80]
100ed6c58:     	cbnz	x8, 0x100ed5e44 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xbd4>
100ed6c5c:     	bl	0x1024c60f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score.cold.4>
100ed6c60:     	sub	x3, x29, #0x80
100ed6c64:     	mov	x0, x24
100ed6c68:     	mov	x1, x23
100ed6c6c:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100ed6c70:     	str	x25, [sp, #0x70]
100ed6c74:     	ldur	x8, [x29, #-0x80]
100ed6c78:     	cbnz	x8, 0x100ed5ea8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xc38>
100ed6c7c:     	bl	0x1024c60e4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score.cold.3>
100ed6c80:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed6c84:     	ldr	x2, [x8, #0xec0]
100ed6c88:     	add	x1, sp, #0xa0
100ed6c8c:     	mov	x0, x20
100ed6c90:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ed6c94:     	mov	x12, #0x0               ; =0
100ed6c98:     	mov	x23, #0x0               ; =0
100ed6c9c:     	mov	x28, #0x0               ; =0
100ed6ca0:     	mov	x11, #0x0               ; =0
100ed6ca4:     	mov	x10, #0x0               ; =0
100ed6ca8:     	b	0x100ed6948 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x16d8>
100ed6cac:     	ldr	x8, [x22, #0x8]
100ed6cb0:     	ldr	x8, [x8, #0x30]
100ed6cb4:     	mov	x0, x22
100ed6cb8:     	blr	x8
100ed6cbc:     	ldr	x8, [x25]
100ed6cc0:     	subs	x8, x8, #0x1
100ed6cc4:     	str	x8, [x25]
100ed6cc8:     	b.ne	0x100ed632c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x10bc>
100ed6ccc:     	ldr	x8, [x25, #0x8]
100ed6cd0:     	ldr	x8, [x8, #0x30]
100ed6cd4:     	mov	x0, x25
100ed6cd8:     	blr	x8
100ed6cdc:     	cbnz	x24, 0x100ed6330 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x10c0>
100ed6ce0:     	mov	x12, #0x0               ; =0
100ed6ce4:     	b	0x100ed6c14 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x19a4>
100ed6ce8:     	mov	x12, #0x0               ; =0
100ed6cec:     	mov	x24, #0x0               ; =0
100ed6cf0:     	mov	x23, #0x0               ; =0
100ed6cf4:     	b	0x100ed6c1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x19ac>
100ed6cf8:     	ldr	x9, [sp, #0x90]
100ed6cfc:     	ldr	q0, [x9, #0x60]
100ed6d00:     	str	q0, [sp, #0xa0]
100ed6d04:     	ldr	x8, [x9, #0x70]
100ed6d08:     	str	x8, [sp, #0xb0]
100ed6d0c:     	stp	xzr, xzr, [x9, #0x68]
100ed6d10:     	str	xzr, [x9, #0x60]
100ed6d14:     	ldr	x8, [x22]
100ed6d18:     	subs	x8, x8, #0x1
100ed6d1c:     	str	x8, [x22]
100ed6d20:     	b.ne	0x100ed6d34 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1ac4>
100ed6d24:     	ldr	x8, [x22, #0x8]
100ed6d28:     	ldr	x8, [x8, #0x30]
100ed6d2c:     	mov	x0, x22
100ed6d30:     	blr	x8
100ed6d34:     	mov	x12, #0x0               ; =0
100ed6d38:     	mov	x24, #0x0               ; =0
100ed6d3c:     	mov	x23, #0x0               ; =0
100ed6d40:     	mov	w1, #0x41               ; =65
100ed6d44:     	b	0x100ed6c3c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x19cc>
100ed6d48:     	mov	x12, #0x0               ; =0
100ed6d4c:     	mov	x24, #0x0               ; =0
100ed6d50:     	mov	x23, #0x0               ; =0
100ed6d54:     	ldr	x9, [sp, #0x90]
100ed6d58:     	ldr	q0, [x9, #0x60]
100ed6d5c:     	str	q0, [sp, #0xa0]
100ed6d60:     	ldr	x8, [x9, #0x70]
100ed6d64:     	str	x8, [sp, #0xb0]
100ed6d68:     	stp	xzr, xzr, [x9, #0x68]
100ed6d6c:     	str	xzr, [x9, #0x60]
100ed6d70:     	mov	w1, #0x41               ; =65
100ed6d74:     	b	0x100ed6c3c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x19cc>
100ed6d78:     	sub	x3, x29, #0x80
100ed6d7c:     	mov	x0, x23
100ed6d80:     	mov	x1, x22
100ed6d84:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100ed6d88:     	ldur	x8, [x29, #-0x80]
100ed6d8c:     	cbnz	x8, 0x100ed6048 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xdd8>
100ed6d90:     	bl	0x1024c60d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score.cold.2>
100ed6d94:     	sub	x3, x29, #0x80
100ed6d98:     	mov	x0, x24
100ed6d9c:     	mov	x1, x23
100ed6da0:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100ed6da4:     	ldur	x8, [x29, #-0x80]
100ed6da8:     	cbnz	x8, 0x100ed60b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0xe40>
100ed6dac:     	bl	0x1024c60c4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score.cold.1>
100ed6db0:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed6db4:     	ldr	x2, [x8, #0xec0]
100ed6db8:     	add	x1, sp, #0xa0
100ed6dbc:     	ldr	x0, [sp, #0x90]
100ed6dc0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ed6dc4:     	ldr	x8, [x23]
100ed6dc8:     	subs	x8, x8, #0x1
100ed6dcc:     	str	x8, [x23]
100ed6dd0:     	b.ne	0x100ed6ac0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1850>
100ed6dd4:     	b	0x100ed6ab0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1840>
100ed6dd8:     	ldr	x8, [x22, #0x8]
100ed6ddc:     	ldr	x8, [x8, #0x30]
100ed6de0:     	mov	x0, x22
100ed6de4:     	blr	x8
100ed6de8:     	ldr	x8, [x25]
100ed6dec:     	subs	x8, x8, #0x1
100ed6df0:     	str	x8, [x25]
100ed6df4:     	b.ne	0x100ed6490 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1220>
100ed6df8:     	ldr	x8, [x25, #0x8]
100ed6dfc:     	ldr	x8, [x8, #0x30]
100ed6e00:     	mov	x0, x25
100ed6e04:     	blr	x8
100ed6e08:     	cbnz	x24, 0x100ed6494 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1224>
100ed6e0c:     	mov	x12, #0x0               ; =0
100ed6e10:     	b	0x100ed6d50 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1ae0>
100ed6e14:     	mov	x12, #0x0               ; =0
100ed6e18:     	mov	x24, #0x0               ; =0
100ed6e1c:     	b	0x100ed6d54 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1ae4>
100ed6e20:     	mov	x12, #0x0               ; =0
100ed6e24:     	mov	x24, #0x0               ; =0
100ed6e28:     	b	0x100ed6e30 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1bc0>
100ed6e2c:     	mov	x12, #0x0               ; =0
100ed6e30:     	ldr	x9, [sp, #0x90]
100ed6e34:     	ldr	q0, [x9, #0x60]
100ed6e38:     	str	q0, [sp, #0xa0]
100ed6e3c:     	ldr	x8, [x9, #0x70]
100ed6e40:     	str	x8, [sp, #0xb0]
100ed6e44:     	stp	xzr, xzr, [x9, #0x68]
100ed6e48:     	str	xzr, [x9, #0x60]
100ed6e4c:     	mov	w1, #0x45               ; =69
100ed6e50:     	b	0x100ed6c3c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x19cc>
100ed6e54:     	ldr	x9, [sp, #0x90]
100ed6e58:     	ldr	q0, [x9, #0x60]
100ed6e5c:     	str	q0, [sp, #0xa0]
100ed6e60:     	ldr	x8, [x9, #0x70]
100ed6e64:     	str	x8, [sp, #0xb0]
100ed6e68:     	stp	xzr, xzr, [x9, #0x68]
100ed6e6c:     	str	xzr, [x9, #0x60]
100ed6e70:     	ldr	x8, [x22]
100ed6e74:     	subs	x8, x8, #0x1
100ed6e78:     	str	x8, [x22]
100ed6e7c:     	b.ne	0x100ed6e90 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1c20>
100ed6e80:     	ldr	x8, [x22, #0x8]
100ed6e84:     	ldr	x8, [x8, #0x30]
100ed6e88:     	mov	x0, x22
100ed6e8c:     	blr	x8
100ed6e90:     	mov	x12, #0x0               ; =0
100ed6e94:     	mov	x24, #0x0               ; =0
100ed6e98:     	mov	w1, #0x46               ; =70
100ed6e9c:     	b	0x100ed6c3c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x19cc>
100ed6ea0:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed6ea4:     	ldr	x2, [x8, #0xec0]
100ed6ea8:     	add	x1, sp, #0xa0
100ed6eac:     	ldr	x0, [sp, #0x90]
100ed6eb0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ed6eb4:     	ldr	x8, [x22]
100ed6eb8:     	subs	x8, x8, #0x1
100ed6ebc:     	str	x8, [x22]
100ed6ec0:     	b.ne	0x100ed6bf8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1988>
100ed6ec4:     	b	0x100ed6be8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1978>
100ed6ec8:     	mov	x12, #0x0               ; =0
100ed6ecc:     	ldr	x9, [sp, #0x90]
100ed6ed0:     	ldr	q0, [x9, #0x60]
100ed6ed4:     	str	q0, [sp, #0xa0]
100ed6ed8:     	ldr	x8, [x9, #0x70]
100ed6edc:     	str	x8, [sp, #0xb0]
100ed6ee0:     	stp	xzr, xzr, [x9, #0x68]
100ed6ee4:     	str	xzr, [x9, #0x60]
100ed6ee8:     	mov	w1, #0x48               ; =72
100ed6eec:     	b	0x100ed6c3c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x19cc>
100ed6ef0:     	ldr	x8, [x22, #0x8]
100ed6ef4:     	ldr	x8, [x8, #0x30]
100ed6ef8:     	mov	x0, x22
100ed6efc:     	blr	x8
100ed6f00:     	ldr	x8, [x27]
100ed6f04:     	subs	x8, x8, #0x1
100ed6f08:     	str	x8, [x27]
100ed6f0c:     	b.ne	0x100ed666c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x13fc>
100ed6f10:     	ldr	x8, [x27, #0x8]
100ed6f14:     	ldr	x8, [x8, #0x30]
100ed6f18:     	mov	x0, x27
100ed6f1c:     	blr	x8
100ed6f20:     	cbnz	x24, 0x100ed6670 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1400>
100ed6f24:     	mov	x12, #0x0               ; =0
100ed6f28:     	ldr	x9, [sp, #0x90]
100ed6f2c:     	ldr	q0, [x9, #0x60]
100ed6f30:     	str	q0, [sp, #0xa0]
100ed6f34:     	ldr	x8, [x9, #0x70]
100ed6f38:     	str	x8, [sp, #0xb0]
100ed6f3c:     	stp	xzr, xzr, [x9, #0x68]
100ed6f40:     	str	xzr, [x9, #0x60]
100ed6f44:     	mov	w1, #0x42               ; =66
100ed6f48:     	b	0x100ed6c3c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x19cc>
100ed6f4c:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed6f50:     	ldr	x2, [x8, #0xea8]
100ed6f54:     	add	x1, sp, #0xa0
100ed6f58:     	ldr	x0, [sp, #0x90]
100ed6f5c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ed6f60:     	b	0x100ed6d34 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1ac4>
100ed6f64:     	ldr	x9, [sp, #0x90]
100ed6f68:     	ldr	q0, [x9, #0x60]
100ed6f6c:     	str	q0, [sp, #0xa0]
100ed6f70:     	ldr	x8, [x9, #0x70]
100ed6f74:     	str	x8, [sp, #0xb0]
100ed6f78:     	stp	xzr, xzr, [x9, #0x68]
100ed6f7c:     	str	xzr, [x9, #0x60]
100ed6f80:     	ldr	x8, [x25]
100ed6f84:     	subs	x8, x8, #0x1
100ed6f88:     	str	x8, [x25]
100ed6f8c:     	b.ne	0x100ed7190 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1f20>
100ed6f90:     	ldr	x8, [x25, #0x8]
100ed6f94:     	ldr	x8, [x8, #0x30]
100ed6f98:     	mov	x0, x25
100ed6f9c:     	blr	x8
100ed6fa0:     	b	0x100ed7190 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1f20>
100ed6fa4:     	ldr	x8, [x25, #0x8]
100ed6fa8:     	ldr	x8, [x8, #0x30]
100ed6fac:     	mov	x0, x25
100ed6fb0:     	blr	x8
100ed6fb4:     	ldr	x8, [x22]
100ed6fb8:     	subs	x8, x8, #0x1
100ed6fbc:     	str	x8, [x22]
100ed6fc0:     	b.ne	0x100ed6788 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1518>
100ed6fc4:     	ldr	x8, [x22, #0x8]
100ed6fc8:     	ldr	x8, [x8, #0x30]
100ed6fcc:     	mov	x0, x22
100ed6fd0:     	blr	x8
100ed6fd4:     	cbz	x19, 0x100ed7174 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1f04>
100ed6fd8:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed6fdc:     	ldr	x1, [x8, #0xfa8]
100ed6fe0:     	mov	x0, x20
100ed6fe4:     	bl	0x102426e0c <_BINARY_OPERATION_MULT_OBJECT_OBJECT_FLOAT>
100ed6fe8:     	cbz	x0, 0x100ed7100 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1e90>
100ed6fec:     	mov	x22, x0
100ed6ff0:     	mov	x0, x19
100ed6ff4:     	mov	x1, x22
100ed6ff8:     	bl	0x1024238a0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_OBJECT>
100ed6ffc:     	mov	x25, x0
100ed7000:     	ldr	x8, [x19]
100ed7004:     	subs	x8, x8, #0x1
100ed7008:     	str	x8, [x19]
100ed700c:     	b.eq	0x100ed7140 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1ed0>
100ed7010:     	ldr	x8, [x22]
100ed7014:     	subs	x8, x8, #0x1
100ed7018:     	str	x8, [x22]
100ed701c:     	b.eq	0x100ed7160 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1ef0>
100ed7020:     	cbz	x25, 0x100ed7174 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1f04>
100ed7024:     	ldr	x8, [sp, #0x90]
100ed7028:     	ldr	x0, [x8, #0x38]
100ed702c:     	bl	0x100ed1408 <_popFrameStack>
100ed7030:     	ldr	x9, [sp, #0x98]
100ed7034:     	ldr	x8, [x9]
100ed7038:     	subs	x8, x8, #0x1
100ed703c:     	str	x8, [x9]
100ed7040:     	b.eq	0x100ed71a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1f38>
100ed7044:     	ldr	x9, [sp, #0x80]
100ed7048:     	ldr	x8, [x9]
100ed704c:     	subs	x8, x8, #0x1
100ed7050:     	str	x8, [x9]
100ed7054:     	b.eq	0x100ed71cc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1f5c>
100ed7058:     	ldr	x9, [sp, #0x78]
100ed705c:     	ldr	x8, [x9]
100ed7060:     	subs	x8, x8, #0x1
100ed7064:     	str	x8, [x9]
100ed7068:     	b.eq	0x100ed71f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1f80>
100ed706c:     	ldr	x9, [sp, #0x70]
100ed7070:     	ldr	x8, [x9]
100ed7074:     	subs	x8, x8, #0x1
100ed7078:     	str	x8, [x9]
100ed707c:     	b.eq	0x100ed7214 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1fa4>
100ed7080:     	ldr	x9, [sp, #0x68]
100ed7084:     	ldr	x8, [x9]
100ed7088:     	subs	x8, x8, #0x1
100ed708c:     	str	x8, [x9]
100ed7090:     	b.eq	0x100ed7238 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1fc8>
100ed7094:     	ldr	x9, [sp, #0x60]
100ed7098:     	ldr	x8, [x9]
100ed709c:     	subs	x8, x8, #0x1
100ed70a0:     	str	x8, [x9]
100ed70a4:     	b.eq	0x100ed725c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1fec>
100ed70a8:     	ldr	x8, [x28]
100ed70ac:     	subs	x8, x8, #0x1
100ed70b0:     	str	x8, [x28]
100ed70b4:     	b.eq	0x100ed727c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x200c>
100ed70b8:     	ldr	x8, [x23]
100ed70bc:     	subs	x8, x8, #0x1
100ed70c0:     	str	x8, [x23]
100ed70c4:     	b.eq	0x100ed729c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x202c>
100ed70c8:     	ldr	x8, [x24]
100ed70cc:     	subs	x8, x8, #0x1
100ed70d0:     	str	x8, [x24]
100ed70d4:     	b.eq	0x100ed72bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x204c>
100ed70d8:     	ldr	x8, [x20]
100ed70dc:     	subs	x8, x8, #0x1
100ed70e0:     	str	x8, [x20]
100ed70e4:     	b.eq	0x100ed72dc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x206c>
100ed70e8:     	ldr	x19, [sp, #0x88]
100ed70ec:     	ldr	x8, [x19]
100ed70f0:     	subs	x8, x8, #0x1
100ed70f4:     	str	x8, [x19]
100ed70f8:     	b.ne	0x100ed5958 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x6e8>
100ed70fc:     	b	0x100ed5948 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x6d8>
100ed7100:     	ldr	x9, [sp, #0x90]
100ed7104:     	ldr	q0, [x9, #0x60]
100ed7108:     	str	q0, [sp, #0xa0]
100ed710c:     	ldr	x8, [x9, #0x70]
100ed7110:     	str	x8, [sp, #0xb0]
100ed7114:     	stp	xzr, xzr, [x9, #0x68]
100ed7118:     	str	xzr, [x9, #0x60]
100ed711c:     	ldr	x8, [x19]
100ed7120:     	subs	x8, x8, #0x1
100ed7124:     	str	x8, [x19]
100ed7128:     	b.ne	0x100ed7190 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1f20>
100ed712c:     	ldr	x8, [x19, #0x8]
100ed7130:     	ldr	x8, [x8, #0x30]
100ed7134:     	mov	x0, x19
100ed7138:     	blr	x8
100ed713c:     	b	0x100ed7190 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1f20>
100ed7140:     	ldr	x8, [x19, #0x8]
100ed7144:     	ldr	x8, [x8, #0x30]
100ed7148:     	mov	x0, x19
100ed714c:     	blr	x8
100ed7150:     	ldr	x8, [x22]
100ed7154:     	subs	x8, x8, #0x1
100ed7158:     	str	x8, [x22]
100ed715c:     	b.ne	0x100ed7020 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1db0>
100ed7160:     	ldr	x8, [x22, #0x8]
100ed7164:     	ldr	x8, [x8, #0x30]
100ed7168:     	mov	x0, x22
100ed716c:     	blr	x8
100ed7170:     	cbnz	x25, 0x100ed7024 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1db4>
100ed7174:     	ldr	x9, [sp, #0x90]
100ed7178:     	ldr	q0, [x9, #0x60]
100ed717c:     	str	q0, [sp, #0xa0]
100ed7180:     	ldr	x8, [x9, #0x70]
100ed7184:     	str	x8, [sp, #0xb0]
100ed7188:     	stp	xzr, xzr, [x9, #0x68]
100ed718c:     	str	xzr, [x9, #0x60]
100ed7190:     	mov	w1, #0x49               ; =73
100ed7194:     	ldp	x26, x9, [sp, #0x78]
100ed7198:     	ldp	x10, x27, [sp, #0x68]
100ed719c:     	ldr	x11, [sp, #0x60]
100ed71a0:     	mov	x12, x20
100ed71a4:     	b	0x100ed5560 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x2f0>
100ed71a8:     	ldr	x0, [sp, #0x98]
100ed71ac:     	ldr	x8, [x0, #0x8]
100ed71b0:     	ldr	x8, [x8, #0x30]
100ed71b4:     	blr	x8
100ed71b8:     	ldr	x9, [sp, #0x80]
100ed71bc:     	ldr	x8, [x9]
100ed71c0:     	subs	x8, x8, #0x1
100ed71c4:     	str	x8, [x9]
100ed71c8:     	b.ne	0x100ed7058 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1de8>
100ed71cc:     	ldr	x0, [sp, #0x80]
100ed71d0:     	ldr	x8, [x0, #0x8]
100ed71d4:     	ldr	x8, [x8, #0x30]
100ed71d8:     	blr	x8
100ed71dc:     	ldr	x9, [sp, #0x78]
100ed71e0:     	ldr	x8, [x9]
100ed71e4:     	subs	x8, x8, #0x1
100ed71e8:     	str	x8, [x9]
100ed71ec:     	b.ne	0x100ed706c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1dfc>
100ed71f0:     	ldr	x0, [sp, #0x78]
100ed71f4:     	ldr	x8, [x0, #0x8]
100ed71f8:     	ldr	x8, [x8, #0x30]
100ed71fc:     	blr	x8
100ed7200:     	ldr	x9, [sp, #0x70]
100ed7204:     	ldr	x8, [x9]
100ed7208:     	subs	x8, x8, #0x1
100ed720c:     	str	x8, [x9]
100ed7210:     	b.ne	0x100ed7080 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1e10>
100ed7214:     	ldr	x0, [sp, #0x70]
100ed7218:     	ldr	x8, [x0, #0x8]
100ed721c:     	ldr	x8, [x8, #0x30]
100ed7220:     	blr	x8
100ed7224:     	ldr	x9, [sp, #0x68]
100ed7228:     	ldr	x8, [x9]
100ed722c:     	subs	x8, x8, #0x1
100ed7230:     	str	x8, [x9]
100ed7234:     	b.ne	0x100ed7094 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1e24>
100ed7238:     	ldr	x0, [sp, #0x68]
100ed723c:     	ldr	x8, [x0, #0x8]
100ed7240:     	ldr	x8, [x8, #0x30]
100ed7244:     	blr	x8
100ed7248:     	ldr	x9, [sp, #0x60]
100ed724c:     	ldr	x8, [x9]
100ed7250:     	subs	x8, x8, #0x1
100ed7254:     	str	x8, [x9]
100ed7258:     	b.ne	0x100ed70a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1e38>
100ed725c:     	ldr	x0, [sp, #0x60]
100ed7260:     	ldr	x8, [x0, #0x8]
100ed7264:     	ldr	x8, [x8, #0x30]
100ed7268:     	blr	x8
100ed726c:     	ldr	x8, [x28]
100ed7270:     	subs	x8, x8, #0x1
100ed7274:     	str	x8, [x28]
100ed7278:     	b.ne	0x100ed70b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1e48>
100ed727c:     	ldr	x8, [x28, #0x8]
100ed7280:     	ldr	x8, [x8, #0x30]
100ed7284:     	mov	x0, x28
100ed7288:     	blr	x8
100ed728c:     	ldr	x8, [x23]
100ed7290:     	subs	x8, x8, #0x1
100ed7294:     	str	x8, [x23]
100ed7298:     	b.ne	0x100ed70c8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1e58>
100ed729c:     	ldr	x8, [x23, #0x8]
100ed72a0:     	ldr	x8, [x8, #0x30]
100ed72a4:     	mov	x0, x23
100ed72a8:     	blr	x8
100ed72ac:     	ldr	x8, [x24]
100ed72b0:     	subs	x8, x8, #0x1
100ed72b4:     	str	x8, [x24]
100ed72b8:     	b.ne	0x100ed70d8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1e68>
100ed72bc:     	ldr	x8, [x24, #0x8]
100ed72c0:     	ldr	x8, [x8, #0x30]
100ed72c4:     	mov	x0, x24
100ed72c8:     	blr	x8
100ed72cc:     	ldr	x8, [x20]
100ed72d0:     	subs	x8, x8, #0x1
100ed72d4:     	str	x8, [x20]
100ed72d8:     	b.ne	0x100ed70e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x1e78>
100ed72dc:     	ldr	x8, [x20, #0x8]
100ed72e0:     	ldr	x8, [x8, #0x30]
100ed72e4:     	mov	x0, x20
100ed72e8:     	blr	x8
100ed72ec:     	ldr	x19, [sp, #0x88]
100ed72f0:     	ldr	x8, [x19]
100ed72f4:     	subs	x8, x8, #0x1
100ed72f8:     	str	x8, [x19]
100ed72fc:     	b.ne	0x100ed5958 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x6e8>
100ed7300:     	b	0x100ed5948 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score+0x6d8>

0000000100ed7304 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score>:
100ed7304:     	sub	sp, sp, #0x110
100ed7308:     	stp	x28, x27, [sp, #0xb0]
100ed730c:     	stp	x26, x25, [sp, #0xc0]
100ed7310:     	stp	x24, x23, [sp, #0xd0]
100ed7314:     	stp	x22, x21, [sp, #0xe0]
100ed7318:     	stp	x20, x19, [sp, #0xf0]
100ed731c:     	stp	x29, x30, [sp, #0x100]
100ed7320:     	add	x29, sp, #0x100
100ed7324:     	mov	x20, x0
100ed7328:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed732c:     	ldr	x8, [x8, #0x10]
100ed7330:     	ldr	x8, [x8]
100ed7334:     	stur	x8, [x29, #-0x60]
100ed7338:     	ldr	x19, [x2]
100ed733c:     	stp	xzr, xzr, [sp, #0x60]
100ed7340:     	str	xzr, [sp, #0x70]
100ed7344:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed7348:     	ldr	x22, [x8, #0xe40]
100ed734c:     	cbz	x22, 0x100ed738c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x88>
100ed7350:     	ldr	x8, [x22]
100ed7354:     	cmp	x8, #0x2
100ed7358:     	b.lt	0x100ed7368 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x64>
100ed735c:     	sub	x8, x8, #0x1
100ed7360:     	str	x8, [x22]
100ed7364:     	b	0x100ed738c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x88>
100ed7368:     	ldr	x9, [x22, #0x10]
100ed736c:     	cbz	x9, 0x100ed73b4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xb0>
100ed7370:     	subs	x8, x8, #0x1
100ed7374:     	str	x8, [x22]
100ed7378:     	b.ne	0x100ed738c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x88>
100ed737c:     	ldr	x8, [x22, #0x8]
100ed7380:     	ldr	x8, [x8, #0x30]
100ed7384:     	mov	x0, x22
100ed7388:     	blr	x8
100ed738c:     	adrp	x21, 0x102626000 <__MergedGlobals.72+0x140>
100ed7390:     	add	x21, x21, #0xdd0
100ed7394:     	ldr	x1, [x21]
100ed7398:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ed739c:     	ldr	x2, [x8, #0xe70]
100ed73a0:     	mov	x0, x20
100ed73a4:     	mov	w3, #0x38               ; =56
100ed73a8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ed73ac:     	mov	x22, x0
100ed73b0:     	str	x0, [x21, #0x70]
100ed73b4:     	ldr	x9, [x20, #0x38]
100ed73b8:     	add	x10, x22, #0x58
100ed73bc:     	ldr	x8, [x9, #0x8]
100ed73c0:     	str	x8, [x22, #0x88]
100ed73c4:     	str	x10, [x9, #0x8]
100ed73c8:     	cbz	x8, 0x100ed7414 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x110>
100ed73cc:     	ldrb	w9, [x8, #0x45]
100ed73d0:     	cmp	w9, #0x1
100ed73d4:     	b.eq	0x100ed73f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xf0>
100ed73d8:     	ldr	x9, [x8, #0x38]
100ed73dc:     	ldr	x10, [x8, #0x20]
100ed73e0:     	ldrsw	x11, [x10, #0xa8]
100ed73e4:     	add	x10, x10, x11, lsl #1
100ed73e8:     	add	x10, x10, #0xb8
100ed73ec:     	cmp	x9, x10
100ed73f0:     	b.lo	0x100ed7414 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x110>
100ed73f4:     	ldr	x9, [x22, #0x80]
100ed73f8:     	cbz	x9, 0x100ed7414 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x110>
100ed73fc:     	ldr	x8, [x8, #0x28]
100ed7400:     	str	x8, [x9, #0x10]
100ed7404:     	cbz	x8, 0x100ed7414 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x110>
100ed7408:     	ldr	x9, [x8]
100ed740c:     	add	x9, x9, #0x1
100ed7410:     	str	x9, [x8]
100ed7414:     	str	wzr, [x22, #0x40]
100ed7418:     	ldr	x8, [x22]
100ed741c:     	add	x8, x8, #0x1
100ed7420:     	str	x8, [x22]
100ed7424:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed7428:     	ldr	x1, [x1, #0x98]
100ed742c:     	mov	x0, x19
100ed7430:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100ed7434:     	cmn	w0, #0x1
100ed7438:     	b.eq	0x100ed7450 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x14c>
100ed743c:     	cbnz	w0, 0x100ed7488 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x184>
100ed7440:     	mov	x0, x20
100ed7444:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100ed7448:     	mov	x21, x0
100ed744c:     	b	0x100ed7498 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x194>
100ed7450:     	mov	x21, #0x0               ; =0
100ed7454:     	mov	x27, #0x0               ; =0
100ed7458:     	mov	x26, #0x0               ; =0
100ed745c:     	mov	x25, #0x0               ; =0
100ed7460:     	mov	x24, #0x0               ; =0
100ed7464:     	mov	x23, #0x0               ; =0
100ed7468:     	ldr	q0, [x20, #0x60]
100ed746c:     	str	q0, [sp, #0x60]
100ed7470:     	ldr	x8, [x20, #0x70]
100ed7474:     	str	x8, [sp, #0x70]
100ed7478:     	stp	xzr, xzr, [x20, #0x68]
100ed747c:     	str	xzr, [x20, #0x60]
100ed7480:     	mov	w1, #0x4d               ; =77
100ed7484:     	b	0x100ed7584 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x280>
100ed7488:     	ldr	x8, [x19]
100ed748c:     	add	x8, x8, #0x1
100ed7490:     	str	x8, [x19]
100ed7494:     	mov	x21, x19
100ed7498:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ed749c:     	add	x27, x27, #0xf78
100ed74a0:     	ldr	x2, [x27, #0x160]
100ed74a4:     	mov	x0, x20
100ed74a8:     	mov	x1, x21
100ed74ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ed74b0:     	mov	x24, x0
100ed74b4:     	cbz	x0, 0x100ed7530 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x22c>
100ed74b8:     	mov	w8, #0x50               ; =80
100ed74bc:     	str	w8, [x22, #0x28]
100ed74c0:     	adrp	x25, 0x102626000 <__MergedGlobals.72+0x140>
100ed74c4:     	ldr	x2, [x25, #0xfb0]
100ed74c8:     	mov	x0, x20
100ed74cc:     	mov	x1, x24
100ed74d0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100ed74d4:     	mov	x23, x0
100ed74d8:     	ldr	x8, [x24]
100ed74dc:     	subs	x8, x8, #0x1
100ed74e0:     	str	x8, [x24]
100ed74e4:     	b.eq	0x100ed7544 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x240>
100ed74e8:     	cbz	x23, 0x100ed7558 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x254>
100ed74ec:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed74f0:     	ldr	x1, [x1, #0x98]
100ed74f4:     	mov	x0, x23
100ed74f8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100ed74fc:     	mov	x24, x0
100ed7500:     	ldr	x8, [x23]
100ed7504:     	subs	x8, x8, #0x1
100ed7508:     	str	x8, [x23]
100ed750c:     	b.eq	0x100ed78a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x5a0>
100ed7510:     	cbz	w24, 0x100ed78b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x5b4>
100ed7514:     	cmn	w24, #0x1
100ed7518:     	b.ne	0x100ed78c8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x5c4>
100ed751c:     	mov	x27, #0x0               ; =0
100ed7520:     	mov	x26, #0x0               ; =0
100ed7524:     	mov	x25, #0x0               ; =0
100ed7528:     	mov	x24, #0x0               ; =0
100ed752c:     	b	0x100ed753c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x238>
100ed7530:     	mov	x27, #0x0               ; =0
100ed7534:     	mov	x26, #0x0               ; =0
100ed7538:     	mov	x25, #0x0               ; =0
100ed753c:     	mov	x23, #0x0               ; =0
100ed7540:     	b	0x100ed7568 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x264>
100ed7544:     	ldr	x8, [x24, #0x8]
100ed7548:     	ldr	x8, [x8, #0x30]
100ed754c:     	mov	x0, x24
100ed7550:     	blr	x8
100ed7554:     	cbnz	x23, 0x100ed74ec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x1e8>
100ed7558:     	mov	x27, #0x0               ; =0
100ed755c:     	mov	x26, #0x0               ; =0
100ed7560:     	mov	x25, #0x0               ; =0
100ed7564:     	mov	x24, #0x0               ; =0
100ed7568:     	ldr	q0, [x20, #0x60]
100ed756c:     	str	q0, [sp, #0x60]
100ed7570:     	ldr	x8, [x20, #0x70]
100ed7574:     	str	x8, [sp, #0x70]
100ed7578:     	stp	xzr, xzr, [x20, #0x68]
100ed757c:     	str	xzr, [x20, #0x60]
100ed7580:     	mov	w1, #0x50               ; =80
100ed7584:     	ldr	x28, [sp, #0x70]
100ed7588:     	cbz	x28, 0x100ed75bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x2b8>
100ed758c:     	ldr	x8, [x28, #0x18]
100ed7590:     	cmp	x8, x22
100ed7594:     	b.eq	0x100ed75f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x2f4>
100ed7598:     	mov	x0, x22
100ed759c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ed75a0:     	str	x28, [x0, #0x10]
100ed75a4:     	ldr	x8, [x28]
100ed75a8:     	add	x8, x8, #0x1
100ed75ac:     	str	x8, [x28]
100ed75b0:     	ldr	x8, [sp, #0x70]
100ed75b4:     	cbnz	x8, 0x100ed75cc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x2c8>
100ed75b8:     	b	0x100ed75f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x2f0>
100ed75bc:     	mov	x0, x22
100ed75c0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ed75c4:     	ldr	x8, [sp, #0x70]
100ed75c8:     	cbz	x8, 0x100ed75f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x2f0>
100ed75cc:     	ldr	x9, [x8]
100ed75d0:     	subs	x9, x9, #0x1
100ed75d4:     	str	x9, [x8]
100ed75d8:     	b.ne	0x100ed75f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x2f0>
100ed75dc:     	ldr	x9, [x8, #0x8]
100ed75e0:     	ldr	x9, [x9, #0x30]
100ed75e4:     	mov	x28, x0
100ed75e8:     	mov	x0, x8
100ed75ec:     	blr	x9
100ed75f0:     	mov	x0, x28
100ed75f4:     	str	x0, [sp, #0x70]
100ed75f8:     	stp	x26, x27, [sp, #0x28]
100ed75fc:     	stp	x24, x25, [sp, #0x18]
100ed7600:     	stp	x21, x23, [sp, #0x8]
100ed7604:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100ed7608:     	add	x1, x1, #0xbb8
100ed760c:     	str	x19, [sp]
100ed7610:     	mov	x0, x22
100ed7614:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100ed7618:     	adrp	x28, 0x102626000 <__MergedGlobals.72+0x140>
100ed761c:     	ldr	x0, [x28, #0xe40]
100ed7620:     	cmp	x22, x0
100ed7624:     	b.ne	0x100ed7648 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x344>
100ed7628:     	ldr	x8, [x0]
100ed762c:     	subs	x8, x8, #0x1
100ed7630:     	str	x8, [x0]
100ed7634:     	b.ne	0x100ed7644 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x340>
100ed7638:     	ldr	x8, [x0, #0x8]
100ed763c:     	ldr	x8, [x8, #0x30]
100ed7640:     	blr	x8
100ed7644:     	str	xzr, [x28, #0xe40]
100ed7648:     	ldr	x8, [x20, #0x38]
100ed764c:     	ldr	x9, [x8, #0x8]
100ed7650:     	ldp	x22, x9, [x9, #0x28]
100ed7654:     	str	x9, [x8, #0x8]
100ed7658:     	mov	w8, #-0x1               ; =-1
100ed765c:     	str	w8, [x22, #0x40]
100ed7660:     	ldr	x0, [x22, #0x10]
100ed7664:     	cbz	x0, 0x100ed767c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x378>
100ed7668:     	str	xzr, [x22, #0x10]
100ed766c:     	ldr	x8, [x0]
100ed7670:     	subs	x8, x8, #0x1
100ed7674:     	str	x8, [x0]
100ed7678:     	b.eq	0x100ed7884 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x580>
100ed767c:     	ldr	x8, [x22]
100ed7680:     	subs	x8, x8, #0x1
100ed7684:     	str	x8, [x22]
100ed7688:     	b.ne	0x100ed769c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x398>
100ed768c:     	ldr	x8, [x22, #0x8]
100ed7690:     	ldr	x8, [x8, #0x30]
100ed7694:     	mov	x0, x22
100ed7698:     	blr	x8
100ed769c:     	str	xzr, [x22, #0x88]
100ed76a0:     	ldr	q0, [sp, #0x60]
100ed76a4:     	str	q0, [sp, #0x80]
100ed76a8:     	ldr	x8, [sp, #0x70]
100ed76ac:     	str	x8, [sp, #0x90]
100ed76b0:     	stp	xzr, xzr, [sp, #0x60]
100ed76b4:     	str	xzr, [sp, #0x70]
100ed76b8:     	cbz	x21, 0x100ed76dc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x3d8>
100ed76bc:     	ldr	x8, [x21]
100ed76c0:     	subs	x8, x8, #0x1
100ed76c4:     	str	x8, [x21]
100ed76c8:     	b.ne	0x100ed76dc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x3d8>
100ed76cc:     	ldr	x8, [x21, #0x8]
100ed76d0:     	ldr	x8, [x8, #0x30]
100ed76d4:     	mov	x0, x21
100ed76d8:     	blr	x8
100ed76dc:     	cbz	x23, 0x100ed7700 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x3fc>
100ed76e0:     	ldr	x8, [x23]
100ed76e4:     	subs	x8, x8, #0x1
100ed76e8:     	str	x8, [x23]
100ed76ec:     	b.ne	0x100ed7700 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x3fc>
100ed76f0:     	ldr	x8, [x23, #0x8]
100ed76f4:     	ldr	x8, [x8, #0x30]
100ed76f8:     	mov	x0, x23
100ed76fc:     	blr	x8
100ed7700:     	cbz	x24, 0x100ed7724 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x420>
100ed7704:     	ldr	x8, [x24]
100ed7708:     	subs	x8, x8, #0x1
100ed770c:     	str	x8, [x24]
100ed7710:     	b.ne	0x100ed7724 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x420>
100ed7714:     	ldr	x8, [x24, #0x8]
100ed7718:     	ldr	x8, [x8, #0x30]
100ed771c:     	mov	x0, x24
100ed7720:     	blr	x8
100ed7724:     	cbz	x25, 0x100ed7748 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x444>
100ed7728:     	ldr	x8, [x25]
100ed772c:     	subs	x8, x8, #0x1
100ed7730:     	str	x8, [x25]
100ed7734:     	b.ne	0x100ed7748 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x444>
100ed7738:     	ldr	x8, [x25, #0x8]
100ed773c:     	ldr	x8, [x8, #0x30]
100ed7740:     	mov	x0, x25
100ed7744:     	blr	x8
100ed7748:     	cbz	x26, 0x100ed776c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x468>
100ed774c:     	ldr	x8, [x26]
100ed7750:     	subs	x8, x8, #0x1
100ed7754:     	str	x8, [x26]
100ed7758:     	b.ne	0x100ed776c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x468>
100ed775c:     	ldr	x8, [x26, #0x8]
100ed7760:     	ldr	x8, [x8, #0x30]
100ed7764:     	mov	x0, x26
100ed7768:     	blr	x8
100ed776c:     	cbz	x27, 0x100ed7790 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x48c>
100ed7770:     	ldr	x8, [x27]
100ed7774:     	subs	x8, x8, #0x1
100ed7778:     	str	x8, [x27]
100ed777c:     	b.ne	0x100ed7790 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x48c>
100ed7780:     	ldr	x8, [x27, #0x8]
100ed7784:     	ldr	x8, [x8, #0x30]
100ed7788:     	mov	x0, x27
100ed778c:     	blr	x8
100ed7790:     	ldr	q0, [sp, #0x80]
100ed7794:     	str	q0, [sp, #0x60]
100ed7798:     	ldr	x8, [sp, #0x90]
100ed779c:     	str	x8, [sp, #0x70]
100ed77a0:     	ldr	x8, [x19]
100ed77a4:     	subs	x8, x8, #0x1
100ed77a8:     	str	x8, [x19]
100ed77ac:     	b.ne	0x100ed77c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x4bc>
100ed77b0:     	ldr	x8, [x19, #0x8]
100ed77b4:     	ldr	x8, [x8, #0x30]
100ed77b8:     	mov	x0, x19
100ed77bc:     	blr	x8
100ed77c0:     	ldr	x8, [sp, #0x70]
100ed77c4:     	ldp	x0, x21, [x20, #0x60]
100ed77c8:     	ldr	x19, [x20, #0x70]
100ed77cc:     	ldr	q0, [sp, #0x60]
100ed77d0:     	str	q0, [x20, #0x60]
100ed77d4:     	str	x8, [x20, #0x70]
100ed77d8:     	cbz	x0, 0x100ed77f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x4f4>
100ed77dc:     	ldr	x8, [x0]
100ed77e0:     	subs	x8, x8, #0x1
100ed77e4:     	str	x8, [x0]
100ed77e8:     	b.ne	0x100ed77f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x4f4>
100ed77ec:     	ldr	x8, [x0, #0x8]
100ed77f0:     	ldr	x8, [x8, #0x30]
100ed77f4:     	blr	x8
100ed77f8:     	cbz	x21, 0x100ed781c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x518>
100ed77fc:     	ldr	x8, [x21]
100ed7800:     	subs	x8, x8, #0x1
100ed7804:     	str	x8, [x21]
100ed7808:     	b.ne	0x100ed781c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x518>
100ed780c:     	ldr	x8, [x21, #0x8]
100ed7810:     	ldr	x8, [x8, #0x30]
100ed7814:     	mov	x0, x21
100ed7818:     	blr	x8
100ed781c:     	mov	x0, #0x0                ; =0
100ed7820:     	cbz	x19, 0x100ed784c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x548>
100ed7824:     	ldr	x8, [x19]
100ed7828:     	subs	x8, x8, #0x1
100ed782c:     	str	x8, [x19]
100ed7830:     	b.ne	0x100ed784c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x548>
100ed7834:     	ldr	x8, [x19, #0x8]
100ed7838:     	ldr	x8, [x8, #0x30]
100ed783c:     	mov	x20, x0
100ed7840:     	mov	x0, x19
100ed7844:     	blr	x8
100ed7848:     	mov	x0, x20
100ed784c:     	ldur	x8, [x29, #-0x60]
100ed7850:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed7854:     	ldr	x9, [x9, #0x10]
100ed7858:     	ldr	x9, [x9]
100ed785c:     	cmp	x9, x8
100ed7860:     	b.ne	0x100ed82e4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xfe0>
100ed7864:     	ldp	x29, x30, [sp, #0x100]
100ed7868:     	ldp	x20, x19, [sp, #0xf0]
100ed786c:     	ldp	x22, x21, [sp, #0xe0]
100ed7870:     	ldp	x24, x23, [sp, #0xd0]
100ed7874:     	ldp	x26, x25, [sp, #0xc0]
100ed7878:     	ldp	x28, x27, [sp, #0xb0]
100ed787c:     	add	sp, sp, #0x110
100ed7880:     	ret
100ed7884:     	ldr	x8, [x0, #0x8]
100ed7888:     	ldr	x8, [x8, #0x30]
100ed788c:     	blr	x8
100ed7890:     	ldr	x8, [x22]
100ed7894:     	subs	x8, x8, #0x1
100ed7898:     	str	x8, [x22]
100ed789c:     	b.ne	0x100ed769c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x398>
100ed78a0:     	b	0x100ed768c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x388>
100ed78a4:     	ldr	x8, [x23, #0x8]
100ed78a8:     	ldr	x8, [x8, #0x30]
100ed78ac:     	mov	x0, x23
100ed78b0:     	blr	x8
100ed78b4:     	cbnz	w24, 0x100ed7514 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x210>
100ed78b8:     	mov	x0, x20
100ed78bc:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100ed78c0:     	mov	x23, x0
100ed78c4:     	b	0x100ed7920 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x61c>
100ed78c8:     	ldr	x2, [x27, #0x160]
100ed78cc:     	mov	x0, x20
100ed78d0:     	mov	x1, x21
100ed78d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ed78d8:     	mov	x24, x0
100ed78dc:     	cbz	x0, 0x100ed79dc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x6d8>
100ed78e0:     	mov	w8, #0x4f               ; =79
100ed78e4:     	str	w8, [x22, #0x28]
100ed78e8:     	ldr	x2, [x25, #0xfb0]
100ed78ec:     	mov	x0, x20
100ed78f0:     	mov	x1, x24
100ed78f4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100ed78f8:     	mov	x23, x0
100ed78fc:     	ldr	x8, [x24]
100ed7900:     	subs	x8, x8, #0x1
100ed7904:     	str	x8, [x24]
100ed7908:     	b.ne	0x100ed791c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x618>
100ed790c:     	ldr	x8, [x24, #0x8]
100ed7910:     	ldr	x8, [x8, #0x30]
100ed7914:     	mov	x0, x24
100ed7918:     	blr	x8
100ed791c:     	cbz	x23, 0x100ed7a1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x718>
100ed7920:     	ldr	x2, [x27, #0x160]
100ed7924:     	mov	x0, x20
100ed7928:     	mov	x1, x23
100ed792c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ed7930:     	mov	x25, x0
100ed7934:     	cbz	x0, 0x100ed79cc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x6c8>
100ed7938:     	mov	w8, #0x55               ; =85
100ed793c:     	str	w8, [x22, #0x28]
100ed7940:     	adrp	x26, 0x102626000 <__MergedGlobals.72+0x140>
100ed7944:     	ldr	x2, [x26, #0xfb8]
100ed7948:     	mov	x0, x20
100ed794c:     	mov	x1, x25
100ed7950:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100ed7954:     	mov	x24, x0
100ed7958:     	ldr	x8, [x25]
100ed795c:     	subs	x8, x8, #0x1
100ed7960:     	str	x8, [x25]
100ed7964:     	b.ne	0x100ed7978 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x674>
100ed7968:     	ldr	x8, [x25, #0x8]
100ed796c:     	ldr	x8, [x8, #0x30]
100ed7970:     	mov	x0, x25
100ed7974:     	blr	x8
100ed7978:     	cbz	x24, 0x100ed79f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x6ec>
100ed797c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed7980:     	ldr	x1, [x1, #0x230]
100ed7984:     	mov	x0, x24
100ed7988:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100ed798c:     	mov	x25, x0
100ed7990:     	ldr	x8, [x24]
100ed7994:     	subs	x8, x8, #0x1
100ed7998:     	str	x8, [x24]
100ed799c:     	b.ne	0x100ed79b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x6ac>
100ed79a0:     	ldr	x8, [x24, #0x8]
100ed79a4:     	ldr	x8, [x8, #0x30]
100ed79a8:     	mov	x0, x24
100ed79ac:     	blr	x8
100ed79b0:     	cbz	w25, 0x100ed7a4c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x748>
100ed79b4:     	cmn	w25, #0x1
100ed79b8:     	b.ne	0x100ed7a60 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x75c>
100ed79bc:     	mov	x27, #0x0               ; =0
100ed79c0:     	mov	x26, #0x0               ; =0
100ed79c4:     	mov	x25, #0x0               ; =0
100ed79c8:     	b	0x100ed79d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x6d0>
100ed79cc:     	mov	x27, #0x0               ; =0
100ed79d0:     	mov	x26, #0x0               ; =0
100ed79d4:     	mov	x24, #0x0               ; =0
100ed79d8:     	b	0x100ed79fc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x6f8>
100ed79dc:     	mov	x27, #0x0               ; =0
100ed79e0:     	mov	x26, #0x0               ; =0
100ed79e4:     	mov	x25, #0x0               ; =0
100ed79e8:     	mov	x23, #0x0               ; =0
100ed79ec:     	b	0x100ed7a2c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x728>
100ed79f0:     	mov	x27, #0x0               ; =0
100ed79f4:     	mov	x26, #0x0               ; =0
100ed79f8:     	mov	x25, #0x0               ; =0
100ed79fc:     	ldr	q0, [x20, #0x60]
100ed7a00:     	str	q0, [sp, #0x60]
100ed7a04:     	ldr	x8, [x20, #0x70]
100ed7a08:     	str	x8, [sp, #0x70]
100ed7a0c:     	stp	xzr, xzr, [x20, #0x68]
100ed7a10:     	str	xzr, [x20, #0x60]
100ed7a14:     	mov	w1, #0x55               ; =85
100ed7a18:     	b	0x100ed7584 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x280>
100ed7a1c:     	mov	x27, #0x0               ; =0
100ed7a20:     	mov	x26, #0x0               ; =0
100ed7a24:     	mov	x25, #0x0               ; =0
100ed7a28:     	mov	x24, #0x0               ; =0
100ed7a2c:     	ldr	q0, [x20, #0x60]
100ed7a30:     	str	q0, [sp, #0x60]
100ed7a34:     	ldr	x8, [x20, #0x70]
100ed7a38:     	str	x8, [sp, #0x70]
100ed7a3c:     	stp	xzr, xzr, [x20, #0x68]
100ed7a40:     	str	xzr, [x20, #0x60]
100ed7a44:     	mov	w1, #0x4f               ; =79
100ed7a48:     	b	0x100ed7584 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x280>
100ed7a4c:     	mov	x0, x20
100ed7a50:     	mov	x1, #0x0                ; =0
100ed7a54:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100ed7a58:     	mov	x24, x0
100ed7a5c:     	b	0x100ed7ab8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x7b4>
100ed7a60:     	ldr	x2, [x27, #0x160]
100ed7a64:     	mov	x0, x20
100ed7a68:     	mov	x1, x23
100ed7a6c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ed7a70:     	mov	x25, x0
100ed7a74:     	cbz	x0, 0x100ed7b30 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x82c>
100ed7a78:     	mov	w8, #0x54               ; =84
100ed7a7c:     	str	w8, [x22, #0x28]
100ed7a80:     	ldr	x2, [x26, #0xfb8]
100ed7a84:     	mov	x0, x20
100ed7a88:     	mov	x1, x25
100ed7a8c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100ed7a90:     	mov	x24, x0
100ed7a94:     	ldr	x8, [x25]
100ed7a98:     	subs	x8, x8, #0x1
100ed7a9c:     	str	x8, [x25]
100ed7aa0:     	b.ne	0x100ed7ab4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x7b0>
100ed7aa4:     	ldr	x8, [x25, #0x8]
100ed7aa8:     	ldr	x8, [x8, #0x30]
100ed7aac:     	mov	x0, x25
100ed7ab0:     	blr	x8
100ed7ab4:     	cbz	x24, 0x100ed7d4c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xa48>
100ed7ab8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed7abc:     	ldr	x8, [x8, #0x3a0]
100ed7ac0:     	cmp	x24, x8
100ed7ac4:     	b.eq	0x100ed7d78 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xa74>
100ed7ac8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed7acc:     	ldr	x8, [x8, #0x380]
100ed7ad0:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed7ad4:     	ldr	x0, [x0, #0x388]
100ed7ad8:     	cmp	x24, x8
100ed7adc:     	b.eq	0x100ed7b9c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x898>
100ed7ae0:     	cmp	x24, x0
100ed7ae4:     	b.eq	0x100ed7b9c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x898>
100ed7ae8:     	ldr	x8, [x24, #0x8]
100ed7aec:     	ldr	x9, [x8, #0x60]
100ed7af0:     	cbz	x9, 0x100ed7b10 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x80c>
100ed7af4:     	ldr	x9, [x9, #0x48]
100ed7af8:     	cbz	x9, 0x100ed7b10 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x80c>
100ed7afc:     	mov	x25, x0
100ed7b00:     	mov	x0, x24
100ed7b04:     	blr	x9
100ed7b08:     	sxtw	x8, w0
100ed7b0c:     	b	0x100ed7b60 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x85c>
100ed7b10:     	ldr	x9, [x8, #0x70]
100ed7b14:     	cbz	x9, 0x100ed7b40 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x83c>
100ed7b18:     	ldr	x9, [x9]
100ed7b1c:     	cbz	x9, 0x100ed7b40 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x83c>
100ed7b20:     	mov	x25, x0
100ed7b24:     	mov	x0, x24
100ed7b28:     	blr	x9
100ed7b2c:     	b	0x100ed7b5c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x858>
100ed7b30:     	mov	x27, #0x0               ; =0
100ed7b34:     	mov	x26, #0x0               ; =0
100ed7b38:     	mov	x24, #0x0               ; =0
100ed7b3c:     	b	0x100ed7d58 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xa54>
100ed7b40:     	ldr	x8, [x8, #0x68]
100ed7b44:     	cbz	x8, 0x100ed7d78 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xa74>
100ed7b48:     	ldr	x8, [x8]
100ed7b4c:     	cbz	x8, 0x100ed7d78 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xa74>
100ed7b50:     	mov	x25, x0
100ed7b54:     	mov	x0, x24
100ed7b58:     	blr	x8
100ed7b5c:     	mov	x8, x0
100ed7b60:     	cmp	x8, #0x0
100ed7b64:     	b.gt	0x100ed7d78 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xa74>
100ed7b68:     	mov	x0, x25
100ed7b6c:     	cbz	x8, 0x100ed7b9c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x898>
100ed7b70:     	mov	x27, #0x0               ; =0
100ed7b74:     	mov	x26, #0x0               ; =0
100ed7b78:     	mov	x25, #0x0               ; =0
100ed7b7c:     	ldr	q0, [x20, #0x60]
100ed7b80:     	str	q0, [sp, #0x60]
100ed7b84:     	ldr	x8, [x20, #0x70]
100ed7b88:     	str	x8, [sp, #0x70]
100ed7b8c:     	stp	xzr, xzr, [x20, #0x68]
100ed7b90:     	str	xzr, [x20, #0x60]
100ed7b94:     	mov	w1, #0x58               ; =88
100ed7b98:     	b	0x100ed7584 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x280>
100ed7b9c:     	mov	x27, #0x0               ; =0
100ed7ba0:     	mov	x26, #0x0               ; =0
100ed7ba4:     	mov	x25, #0x0               ; =0
100ed7ba8:     	ldr	x8, [x0]
100ed7bac:     	add	x8, x8, #0x1
100ed7bb0:     	str	x8, [x0]
100ed7bb4:     	ldr	x8, [x20, #0x38]
100ed7bb8:     	ldr	x9, [x8, #0x8]
100ed7bbc:     	ldp	x20, x9, [x9, #0x28]
100ed7bc0:     	str	x9, [x8, #0x8]
100ed7bc4:     	mov	w8, #-0x1               ; =-1
100ed7bc8:     	str	w8, [x20, #0x40]
100ed7bcc:     	ldr	x8, [x20, #0x10]
100ed7bd0:     	mov	x22, x0
100ed7bd4:     	cbz	x8, 0x100ed7c00 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x8fc>
100ed7bd8:     	str	xzr, [x20, #0x10]
100ed7bdc:     	ldr	x9, [x8]
100ed7be0:     	subs	x9, x9, #0x1
100ed7be4:     	str	x9, [x8]
100ed7be8:     	b.ne	0x100ed7c00 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x8fc>
100ed7bec:     	ldr	x9, [x8, #0x8]
100ed7bf0:     	ldr	x9, [x9, #0x30]
100ed7bf4:     	mov	x0, x8
100ed7bf8:     	blr	x9
100ed7bfc:     	mov	x0, x22
100ed7c00:     	ldr	x8, [x20]
100ed7c04:     	subs	x8, x8, #0x1
100ed7c08:     	str	x8, [x20]
100ed7c0c:     	b.eq	0x100ed7c4c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x948>
100ed7c10:     	str	xzr, [x20, #0x88]
100ed7c14:     	ldr	x8, [x21]
100ed7c18:     	subs	x8, x8, #0x1
100ed7c1c:     	str	x8, [x21]
100ed7c20:     	b.eq	0x100ed7c74 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x970>
100ed7c24:     	ldr	x8, [x23]
100ed7c28:     	subs	x8, x8, #0x1
100ed7c2c:     	str	x8, [x23]
100ed7c30:     	b.eq	0x100ed7c98 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x994>
100ed7c34:     	ldr	x8, [x24]
100ed7c38:     	subs	x8, x8, #0x1
100ed7c3c:     	str	x8, [x24]
100ed7c40:     	b.eq	0x100ed7cbc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x9b8>
100ed7c44:     	cbnz	x25, 0x100ed7cd4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x9d0>
100ed7c48:     	b	0x100ed7cf8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x9f4>
100ed7c4c:     	ldr	x8, [x20, #0x8]
100ed7c50:     	ldr	x8, [x8, #0x30]
100ed7c54:     	mov	x0, x20
100ed7c58:     	blr	x8
100ed7c5c:     	mov	x0, x22
100ed7c60:     	str	xzr, [x20, #0x88]
100ed7c64:     	ldr	x8, [x21]
100ed7c68:     	subs	x8, x8, #0x1
100ed7c6c:     	str	x8, [x21]
100ed7c70:     	b.ne	0x100ed7c24 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x920>
100ed7c74:     	ldr	x8, [x21, #0x8]
100ed7c78:     	ldr	x8, [x8, #0x30]
100ed7c7c:     	mov	x0, x21
100ed7c80:     	blr	x8
100ed7c84:     	mov	x0, x22
100ed7c88:     	ldr	x8, [x23]
100ed7c8c:     	subs	x8, x8, #0x1
100ed7c90:     	str	x8, [x23]
100ed7c94:     	b.ne	0x100ed7c34 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x930>
100ed7c98:     	ldr	x8, [x23, #0x8]
100ed7c9c:     	ldr	x8, [x8, #0x30]
100ed7ca0:     	mov	x0, x23
100ed7ca4:     	blr	x8
100ed7ca8:     	mov	x0, x22
100ed7cac:     	ldr	x8, [x24]
100ed7cb0:     	subs	x8, x8, #0x1
100ed7cb4:     	str	x8, [x24]
100ed7cb8:     	b.ne	0x100ed7c44 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x940>
100ed7cbc:     	ldr	x8, [x24, #0x8]
100ed7cc0:     	ldr	x8, [x8, #0x30]
100ed7cc4:     	mov	x0, x24
100ed7cc8:     	blr	x8
100ed7ccc:     	mov	x0, x22
100ed7cd0:     	cbz	x25, 0x100ed7cf8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x9f4>
100ed7cd4:     	ldr	x8, [x25]
100ed7cd8:     	subs	x8, x8, #0x1
100ed7cdc:     	str	x8, [x25]
100ed7ce0:     	b.ne	0x100ed7cf8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x9f4>
100ed7ce4:     	ldr	x8, [x25, #0x8]
100ed7ce8:     	ldr	x8, [x8, #0x30]
100ed7cec:     	mov	x0, x25
100ed7cf0:     	blr	x8
100ed7cf4:     	mov	x0, x22
100ed7cf8:     	cbz	x26, 0x100ed7d20 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xa1c>
100ed7cfc:     	ldr	x8, [x26]
100ed7d00:     	subs	x8, x8, #0x1
100ed7d04:     	str	x8, [x26]
100ed7d08:     	b.ne	0x100ed7d20 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xa1c>
100ed7d0c:     	ldr	x8, [x26, #0x8]
100ed7d10:     	ldr	x8, [x8, #0x30]
100ed7d14:     	mov	x0, x26
100ed7d18:     	blr	x8
100ed7d1c:     	mov	x0, x22
100ed7d20:     	cbz	x27, 0x100ed7824 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x520>
100ed7d24:     	ldr	x8, [x27]
100ed7d28:     	subs	x8, x8, #0x1
100ed7d2c:     	str	x8, [x27]
100ed7d30:     	b.ne	0x100ed7824 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x520>
100ed7d34:     	ldr	x8, [x27, #0x8]
100ed7d38:     	ldr	x8, [x8, #0x30]
100ed7d3c:     	mov	x0, x27
100ed7d40:     	blr	x8
100ed7d44:     	mov	x0, x22
100ed7d48:     	b	0x100ed7824 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x520>
100ed7d4c:     	mov	x27, #0x0               ; =0
100ed7d50:     	mov	x26, #0x0               ; =0
100ed7d54:     	mov	x25, #0x0               ; =0
100ed7d58:     	ldr	q0, [x20, #0x60]
100ed7d5c:     	str	q0, [sp, #0x60]
100ed7d60:     	ldr	x8, [x20, #0x70]
100ed7d64:     	str	x8, [sp, #0x70]
100ed7d68:     	stp	xzr, xzr, [x20, #0x68]
100ed7d6c:     	str	xzr, [x20, #0x60]
100ed7d70:     	mov	w1, #0x54               ; =84
100ed7d74:     	b	0x100ed7584 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x280>
100ed7d78:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed7d7c:     	ldr	x25, [x8, #0xeb8]
100ed7d80:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ed7d84:     	add	x8, x8, #0x390
100ed7d88:     	ldr	x26, [x8]
100ed7d8c:     	ldr	x2, [x25, #0x18]
100ed7d90:     	cmn	x2, #0x1
100ed7d94:     	b.ne	0x100ed7db0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xaac>
100ed7d98:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed7d9c:     	ldr	x8, [x8, #0x2c0]
100ed7da0:     	ldr	x8, [x8, #0x78]
100ed7da4:     	mov	x0, x25
100ed7da8:     	blr	x8
100ed7dac:     	mov	x2, x0
100ed7db0:     	ldr	x8, [x26, #0x20]
100ed7db4:     	ldrb	w8, [x8, #0xa]
100ed7db8:     	cbz	w8, 0x100ed82b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xfac>
100ed7dbc:     	add	x3, sp, #0x80
100ed7dc0:     	mov	x0, x26
100ed7dc4:     	mov	x1, x25
100ed7dc8:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100ed7dcc:     	ldr	x8, [sp, #0x80]
100ed7dd0:     	cbz	x8, 0x100ed82c8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xfc4>
100ed7dd4:     	ldr	x28, [x8]
100ed7dd8:     	cbz	x28, 0x100ed82c8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xfc4>
100ed7ddc:     	mov	x0, x24
100ed7de0:     	bl	0x1024c5b48 <_MAKE_ITERATOR>
100ed7de4:     	mov	x25, x0
100ed7de8:     	cbz	x0, 0x100ed8164 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xe60>
100ed7dec:     	mov	x0, x25
100ed7df0:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100ed7df4:     	str	x0, [sp, #0x80]
100ed7df8:     	add	x0, sp, #0x80
100ed7dfc:     	bl	0x100ed8308 <_MAKE_GENERATOR_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score$$$genexpr__1_genexpr>
100ed7e00:     	mov	x26, x0
100ed7e04:     	ldr	x8, [x25]
100ed7e08:     	subs	x8, x8, #0x1
100ed7e0c:     	str	x8, [x25]
100ed7e10:     	b.ne	0x100ed7e24 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xb20>
100ed7e14:     	ldr	x8, [x25, #0x8]
100ed7e18:     	ldr	x8, [x8, #0x30]
100ed7e1c:     	mov	x0, x25
100ed7e20:     	blr	x8
100ed7e24:     	mov	w8, #0x5a               ; =90
100ed7e28:     	str	w8, [x22, #0x28]
100ed7e2c:     	mov	x0, x20
100ed7e30:     	mov	x1, x28
100ed7e34:     	mov	x2, x26
100ed7e38:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ed7e3c:     	mov	x25, x0
100ed7e40:     	ldr	x8, [x26]
100ed7e44:     	subs	x8, x8, #0x1
100ed7e48:     	str	x8, [x26]
100ed7e4c:     	b.ne	0x100ed7e60 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xb5c>
100ed7e50:     	ldr	x8, [x26, #0x8]
100ed7e54:     	ldr	x8, [x8, #0x30]
100ed7e58:     	mov	x0, x26
100ed7e5c:     	blr	x8
100ed7e60:     	cbz	x25, 0x100ed8164 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xe60>
100ed7e64:     	adrp	x26, 0x102626000 <__MergedGlobals.72+0x140>
100ed7e68:     	add	x26, x26, #0xeb8
100ed7e6c:     	ldr	x0, [x26, #0x28]
100ed7e70:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed7e74:     	ldr	x8, [x26, #0xf0]
100ed7e78:     	stp	x8, x0, [sp, #0x40]
100ed7e7c:     	ldr	x0, [x26]
100ed7e80:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed7e84:     	str	x0, [sp, #0x58]
100ed7e88:     	ldr	x28, [x27, #0x10]
100ed7e8c:     	mov	x0, x20
100ed7e90:     	mov	x1, x24
100ed7e94:     	bl	0x10256fa2c <_BUILTIN_LEN>
100ed7e98:     	mov	x26, x0
100ed7e9c:     	cbz	x0, 0x100ed818c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xe88>
100ed7ea0:     	str	x28, [sp, #0x50]
100ed7ea4:     	mov	x0, x26
100ed7ea8:     	mov	w1, #0x1                ; =1
100ed7eac:     	bl	0x10242aab4 <_BINARY_OPERATION_SUB_OBJECT_LONG_DIGIT>
100ed7eb0:     	mov	x28, x0
100ed7eb4:     	ldr	x8, [x26]
100ed7eb8:     	subs	x8, x8, #0x1
100ed7ebc:     	str	x8, [x26]
100ed7ec0:     	b.ne	0x100ed7ed4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xbd0>
100ed7ec4:     	ldr	x8, [x26, #0x8]
100ed7ec8:     	ldr	x8, [x8, #0x30]
100ed7ecc:     	mov	x0, x26
100ed7ed0:     	blr	x8
100ed7ed4:     	mov	w8, #0x5b               ; =91
100ed7ed8:     	str	w8, [x22, #0x28]
100ed7edc:     	ldp	x8, x1, [sp, #0x50]
100ed7ee0:     	stp	x8, x28, [sp, #0x80]
100ed7ee4:     	add	x2, sp, #0x80
100ed7ee8:     	mov	x0, x20
100ed7eec:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed7ef0:     	mov	x26, x0
100ed7ef4:     	ldr	x8, [x28]
100ed7ef8:     	subs	x8, x8, #0x1
100ed7efc:     	str	x8, [x28]
100ed7f00:     	b.ne	0x100ed7f14 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xc10>
100ed7f04:     	ldr	x8, [x28, #0x8]
100ed7f08:     	ldr	x8, [x8, #0x30]
100ed7f0c:     	mov	x0, x28
100ed7f10:     	blr	x8
100ed7f14:     	cbz	x26, 0x100ed818c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xe88>
100ed7f18:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed7f1c:     	ldr	x1, [x8, #0xfc0]
100ed7f20:     	mov	x0, x26
100ed7f24:     	bl	0x102426e0c <_BINARY_OPERATION_MULT_OBJECT_OBJECT_FLOAT>
100ed7f28:     	mov	x28, x0
100ed7f2c:     	ldr	x8, [x26]
100ed7f30:     	subs	x8, x8, #0x1
100ed7f34:     	str	x8, [x26]
100ed7f38:     	b.ne	0x100ed7f4c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xc48>
100ed7f3c:     	ldr	x8, [x26, #0x8]
100ed7f40:     	ldr	x8, [x8, #0x30]
100ed7f44:     	mov	x0, x26
100ed7f48:     	blr	x8
100ed7f4c:     	cbz	x28, 0x100ed81b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xeac>
100ed7f50:     	mov	w8, #0x5b               ; =91
100ed7f54:     	str	w8, [x22, #0x28]
100ed7f58:     	ldp	x8, x1, [sp, #0x40]
100ed7f5c:     	stp	x8, x28, [sp, #0x80]
100ed7f60:     	add	x2, sp, #0x80
100ed7f64:     	mov	x0, x20
100ed7f68:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed7f6c:     	mov	x26, x0
100ed7f70:     	ldr	x8, [x28]
100ed7f74:     	subs	x8, x8, #0x1
100ed7f78:     	str	x8, [x28]
100ed7f7c:     	b.ne	0x100ed7f90 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xc8c>
100ed7f80:     	ldr	x8, [x28, #0x8]
100ed7f84:     	ldr	x8, [x8, #0x30]
100ed7f88:     	mov	x0, x28
100ed7f8c:     	blr	x8
100ed7f90:     	adrp	x28, 0x102626000 <__MergedGlobals.72+0x140>
100ed7f94:     	add	x28, x28, #0xeb8
100ed7f98:     	cbz	x26, 0x100ed818c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xe88>
100ed7f9c:     	ldr	x0, [x28]
100ed7fa0:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed7fa4:     	ldr	x8, [x27, #0x28]
100ed7fa8:     	stp	x8, x0, [sp, #0x38]
100ed7fac:     	ldr	x0, [x28, #0x28]
100ed7fb0:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed7fb4:     	ldr	x8, [x27, #0x38]
100ed7fb8:     	stp	x0, x8, [sp, #0x48]
100ed7fbc:     	bl	0x100ed41c8 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_finite_number>
100ed7fc0:     	str	x0, [sp, #0x58]
100ed7fc4:     	cbz	x0, 0x100ed82e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xfe4>
100ed7fc8:     	ldr	x2, [x27, #0x160]
100ed7fcc:     	mov	x0, x20
100ed7fd0:     	mov	x1, x21
100ed7fd4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ed7fd8:     	mov	x27, x0
100ed7fdc:     	cbz	x0, 0x100ed81c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xebc>
100ed7fe0:     	mov	w8, #0x5c               ; =92
100ed7fe4:     	str	w8, [x22, #0x28]
100ed7fe8:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed7fec:     	ldr	x2, [x8, #0xfc8]
100ed7ff0:     	mov	x0, x20
100ed7ff4:     	mov	x1, x27
100ed7ff8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100ed7ffc:     	mov	x28, x0
100ed8000:     	ldr	x8, [x27]
100ed8004:     	subs	x8, x8, #0x1
100ed8008:     	str	x8, [x27]
100ed800c:     	b.ne	0x100ed8020 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xd1c>
100ed8010:     	ldr	x8, [x27, #0x8]
100ed8014:     	ldr	x8, [x8, #0x30]
100ed8018:     	mov	x0, x27
100ed801c:     	blr	x8
100ed8020:     	mov	x27, x28
100ed8024:     	cbz	x28, 0x100ed81c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xebc>
100ed8028:     	mov	w8, #0x5c               ; =92
100ed802c:     	str	w8, [x22, #0x28]
100ed8030:     	mov	x0, x20
100ed8034:     	ldr	x1, [sp, #0x58]
100ed8038:     	mov	x2, x27
100ed803c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ed8040:     	mov	x9, x27
100ed8044:     	mov	x27, x0
100ed8048:     	ldr	x8, [x9]
100ed804c:     	subs	x8, x8, #0x1
100ed8050:     	str	x8, [x9]
100ed8054:     	b.ne	0x100ed8068 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xd64>
100ed8058:     	ldr	x8, [x28, #0x8]
100ed805c:     	ldr	x8, [x8, #0x30]
100ed8060:     	mov	x0, x28
100ed8064:     	blr	x8
100ed8068:     	cbz	x27, 0x100ed81c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xebc>
100ed806c:     	mov	w8, #0x5c               ; =92
100ed8070:     	str	w8, [x22, #0x28]
100ed8074:     	ldp	x1, x8, [sp, #0x48]
100ed8078:     	stp	x8, x27, [sp, #0x80]
100ed807c:     	add	x2, sp, #0x80
100ed8080:     	mov	x0, x20
100ed8084:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed8088:     	mov	x28, x0
100ed808c:     	ldr	x8, [x27]
100ed8090:     	subs	x8, x8, #0x1
100ed8094:     	str	x8, [x27]
100ed8098:     	b.ne	0x100ed80ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xda8>
100ed809c:     	ldr	x8, [x27, #0x8]
100ed80a0:     	ldr	x8, [x8, #0x30]
100ed80a4:     	mov	x0, x27
100ed80a8:     	blr	x8
100ed80ac:     	cbz	x28, 0x100ed81bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xeb8>
100ed80b0:     	mov	w8, #0x5c               ; =92
100ed80b4:     	str	w8, [x22, #0x28]
100ed80b8:     	ldp	x8, x1, [sp, #0x38]
100ed80bc:     	stp	x8, x28, [sp, #0x80]
100ed80c0:     	add	x2, sp, #0x80
100ed80c4:     	mov	x0, x20
100ed80c8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed80cc:     	mov	x27, x0
100ed80d0:     	ldr	x8, [x28]
100ed80d4:     	subs	x8, x8, #0x1
100ed80d8:     	str	x8, [x28]
100ed80dc:     	b.ne	0x100ed80f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xdec>
100ed80e0:     	ldr	x8, [x28, #0x8]
100ed80e4:     	ldr	x8, [x8, #0x30]
100ed80e8:     	mov	x0, x28
100ed80ec:     	blr	x8
100ed80f0:     	cbz	x27, 0x100ed81c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xebc>
100ed80f4:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed80f8:     	ldr	x1, [x8, #0xfd0]
100ed80fc:     	mov	x0, x25
100ed8100:     	bl	0x102426e0c <_BINARY_OPERATION_MULT_OBJECT_OBJECT_FLOAT>
100ed8104:     	cbz	x0, 0x100ed8290 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xf8c>
100ed8108:     	mov	x28, x0
100ed810c:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed8110:     	ldr	x1, [x8, #0xed0]
100ed8114:     	mov	x0, x27
100ed8118:     	bl	0x102426e0c <_BINARY_OPERATION_MULT_OBJECT_OBJECT_FLOAT>
100ed811c:     	str	x0, [sp, #0x58]
100ed8120:     	cbz	x0, 0x100ed81e0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xedc>
100ed8124:     	mov	x0, x28
100ed8128:     	ldr	x1, [sp, #0x58]
100ed812c:     	bl	0x1024238a0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_OBJECT>
100ed8130:     	str	x0, [sp, #0x50]
100ed8134:     	ldr	x8, [x28]
100ed8138:     	subs	x8, x8, #0x1
100ed813c:     	str	x8, [x28]
100ed8140:     	b.eq	0x100ed8210 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xf0c>
100ed8144:     	ldr	x9, [sp, #0x58]
100ed8148:     	ldr	x8, [x9]
100ed814c:     	subs	x8, x8, #0x1
100ed8150:     	str	x8, [x9]
100ed8154:     	b.eq	0x100ed8234 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xf30>
100ed8158:     	ldr	x8, [sp, #0x50]
100ed815c:     	cbnz	x8, 0x100ed824c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xf48>
100ed8160:     	b	0x100ed8290 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xf8c>
100ed8164:     	mov	x27, #0x0               ; =0
100ed8168:     	mov	x26, #0x0               ; =0
100ed816c:     	ldr	q0, [x20, #0x60]
100ed8170:     	str	q0, [sp, #0x60]
100ed8174:     	ldr	x8, [x20, #0x70]
100ed8178:     	str	x8, [sp, #0x70]
100ed817c:     	stp	xzr, xzr, [x20, #0x68]
100ed8180:     	str	xzr, [x20, #0x60]
100ed8184:     	mov	w1, #0x5a               ; =90
100ed8188:     	b	0x100ed7584 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x280>
100ed818c:     	mov	x27, #0x0               ; =0
100ed8190:     	ldr	q0, [x20, #0x60]
100ed8194:     	str	q0, [sp, #0x60]
100ed8198:     	ldr	x8, [x20, #0x70]
100ed819c:     	str	x8, [sp, #0x70]
100ed81a0:     	stp	xzr, xzr, [x20, #0x68]
100ed81a4:     	str	xzr, [x20, #0x60]
100ed81a8:     	mov	w1, #0x5b               ; =91
100ed81ac:     	b	0x100ed7584 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x280>
100ed81b0:     	mov	x27, #0x0               ; =0
100ed81b4:     	mov	x26, #0x0               ; =0
100ed81b8:     	b	0x100ed8190 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xe8c>
100ed81bc:     	mov	x27, #0x0               ; =0
100ed81c0:     	ldr	q0, [x20, #0x60]
100ed81c4:     	str	q0, [sp, #0x60]
100ed81c8:     	ldr	x8, [x20, #0x70]
100ed81cc:     	str	x8, [sp, #0x70]
100ed81d0:     	stp	xzr, xzr, [x20, #0x68]
100ed81d4:     	str	xzr, [x20, #0x60]
100ed81d8:     	mov	w1, #0x5c               ; =92
100ed81dc:     	b	0x100ed7584 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x280>
100ed81e0:     	ldr	q0, [x20, #0x60]
100ed81e4:     	str	q0, [sp, #0x60]
100ed81e8:     	ldr	x8, [x20, #0x70]
100ed81ec:     	str	x8, [sp, #0x70]
100ed81f0:     	stp	xzr, xzr, [x20, #0x68]
100ed81f4:     	str	xzr, [x20, #0x60]
100ed81f8:     	ldr	x8, [x28]
100ed81fc:     	subs	x8, x8, #0x1
100ed8200:     	str	x8, [x28]
100ed8204:     	b.eq	0x100ed82cc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xfc8>
100ed8208:     	mov	w1, #0x5d               ; =93
100ed820c:     	b	0x100ed7584 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x280>
100ed8210:     	ldr	x8, [x28, #0x8]
100ed8214:     	ldr	x8, [x8, #0x30]
100ed8218:     	mov	x0, x28
100ed821c:     	blr	x8
100ed8220:     	ldr	x9, [sp, #0x58]
100ed8224:     	ldr	x8, [x9]
100ed8228:     	subs	x8, x8, #0x1
100ed822c:     	str	x8, [x9]
100ed8230:     	b.ne	0x100ed8158 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xe54>
100ed8234:     	ldr	x0, [sp, #0x58]
100ed8238:     	ldr	x8, [x0, #0x8]
100ed823c:     	ldr	x8, [x8, #0x30]
100ed8240:     	blr	x8
100ed8244:     	ldr	x8, [sp, #0x50]
100ed8248:     	cbz	x8, 0x100ed8290 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xf8c>
100ed824c:     	ldr	x28, [sp, #0x50]
100ed8250:     	mov	x0, x28
100ed8254:     	mov	x1, x26
100ed8258:     	bl	0x1024238a0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_OBJECT>
100ed825c:     	str	x0, [sp, #0x58]
100ed8260:     	ldr	x8, [x28]
100ed8264:     	subs	x8, x8, #0x1
100ed8268:     	str	x8, [x28]
100ed826c:     	b.ne	0x100ed8280 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xf7c>
100ed8270:     	ldr	x0, [sp, #0x50]
100ed8274:     	ldr	x8, [x0, #0x8]
100ed8278:     	ldr	x8, [x8, #0x30]
100ed827c:     	blr	x8
100ed8280:     	ldr	x8, [sp, #0x58]
100ed8284:     	cbz	x8, 0x100ed8290 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xf8c>
100ed8288:     	ldr	x0, [sp, #0x58]
100ed828c:     	b	0x100ed7bb4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x8b0>
100ed8290:     	ldr	q0, [x20, #0x60]
100ed8294:     	str	q0, [sp, #0x60]
100ed8298:     	ldr	x8, [x20, #0x70]
100ed829c:     	str	x8, [sp, #0x70]
100ed82a0:     	stp	xzr, xzr, [x20, #0x68]
100ed82a4:     	str	xzr, [x20, #0x60]
100ed82a8:     	mov	w1, #0x5d               ; =93
100ed82ac:     	b	0x100ed7584 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x280>
100ed82b0:     	add	x3, sp, #0x80
100ed82b4:     	mov	x0, x26
100ed82b8:     	mov	x1, x25
100ed82bc:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100ed82c0:     	ldr	x8, [sp, #0x80]
100ed82c4:     	cbnz	x8, 0x100ed7dd4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0xad0>
100ed82c8:     	bl	0x1024c6144 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score.cold.1>
100ed82cc:     	ldr	x8, [x28, #0x8]
100ed82d0:     	ldr	x8, [x8, #0x30]
100ed82d4:     	mov	x0, x28
100ed82d8:     	blr	x8
100ed82dc:     	mov	w1, #0x5d               ; =93
100ed82e0:     	b	0x100ed7584 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x280>
100ed82e4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100ed82e8:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed82ec:     	ldr	x2, [x8, #0xec0]
100ed82f0:     	add	x1, sp, #0x60
100ed82f4:     	mov	x0, x20
100ed82f8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ed82fc:     	mov	x27, #0x0               ; =0
100ed8300:     	mov	w1, #0x5c               ; =92
100ed8304:     	b	0x100ed7584 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score+0x280>

0000000100ed8b0c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate>:
100ed8b0c:     	sub	sp, sp, #0x130
100ed8b10:     	stp	x28, x27, [sp, #0xd0]
100ed8b14:     	stp	x26, x25, [sp, #0xe0]
100ed8b18:     	stp	x24, x23, [sp, #0xf0]
100ed8b1c:     	stp	x22, x21, [sp, #0x100]
100ed8b20:     	stp	x20, x19, [sp, #0x110]
100ed8b24:     	stp	x29, x30, [sp, #0x120]
100ed8b28:     	add	x29, sp, #0x120
100ed8b2c:     	mov	x20, x0
100ed8b30:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed8b34:     	ldr	x8, [x8, #0x10]
100ed8b38:     	ldr	x8, [x8]
100ed8b3c:     	stur	x8, [x29, #-0x60]
100ed8b40:     	ldr	x19, [x2]
100ed8b44:     	stp	xzr, xzr, [sp, #0x80]
100ed8b48:     	str	xzr, [sp, #0x90]
100ed8b4c:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed8b50:     	ldr	x21, [x8, #0xe58]
100ed8b54:     	cbz	x21, 0x100ed8b94 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x88>
100ed8b58:     	ldr	x8, [x21]
100ed8b5c:     	cmp	x8, #0x2
100ed8b60:     	b.lt	0x100ed8b70 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x64>
100ed8b64:     	sub	x8, x8, #0x1
100ed8b68:     	str	x8, [x21]
100ed8b6c:     	b	0x100ed8b94 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x88>
100ed8b70:     	ldr	x9, [x21, #0x10]
100ed8b74:     	cbz	x9, 0x100ed8bbc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xb0>
100ed8b78:     	subs	x8, x8, #0x1
100ed8b7c:     	str	x8, [x21]
100ed8b80:     	b.ne	0x100ed8b94 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x88>
100ed8b84:     	ldr	x8, [x21, #0x8]
100ed8b88:     	ldr	x8, [x8, #0x30]
100ed8b8c:     	mov	x0, x21
100ed8b90:     	blr	x8
100ed8b94:     	adrp	x22, 0x102626000 <__MergedGlobals.72+0x140>
100ed8b98:     	add	x22, x22, #0xe00
100ed8b9c:     	ldr	x1, [x22]
100ed8ba0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ed8ba4:     	ldr	x2, [x8, #0xe70]
100ed8ba8:     	mov	x0, x20
100ed8bac:     	mov	w3, #0x38               ; =56
100ed8bb0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100ed8bb4:     	mov	x21, x0
100ed8bb8:     	str	x0, [x22, #0x58]
100ed8bbc:     	ldr	x9, [x20, #0x38]
100ed8bc0:     	add	x10, x21, #0x58
100ed8bc4:     	ldr	x8, [x9, #0x8]
100ed8bc8:     	str	x8, [x21, #0x88]
100ed8bcc:     	str	x10, [x9, #0x8]
100ed8bd0:     	cbz	x8, 0x100ed8c1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x110>
100ed8bd4:     	ldrb	w9, [x8, #0x45]
100ed8bd8:     	cmp	w9, #0x1
100ed8bdc:     	b.eq	0x100ed8bfc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xf0>
100ed8be0:     	ldr	x9, [x8, #0x38]
100ed8be4:     	ldr	x10, [x8, #0x20]
100ed8be8:     	ldrsw	x11, [x10, #0xa8]
100ed8bec:     	add	x10, x10, x11, lsl #1
100ed8bf0:     	add	x10, x10, #0xb8
100ed8bf4:     	cmp	x9, x10
100ed8bf8:     	b.lo	0x100ed8c1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x110>
100ed8bfc:     	ldr	x9, [x21, #0x80]
100ed8c00:     	cbz	x9, 0x100ed8c1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x110>
100ed8c04:     	ldr	x8, [x8, #0x28]
100ed8c08:     	str	x8, [x9, #0x10]
100ed8c0c:     	cbz	x8, 0x100ed8c1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x110>
100ed8c10:     	ldr	x9, [x8]
100ed8c14:     	add	x9, x9, #0x1
100ed8c18:     	str	x9, [x8]
100ed8c1c:     	str	wzr, [x21, #0x40]
100ed8c20:     	ldr	x8, [x21]
100ed8c24:     	add	x8, x8, #0x1
100ed8c28:     	str	x8, [x21]
100ed8c2c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed8c30:     	ldr	x1, [x1, #0x230]
100ed8c34:     	mov	x0, x19
100ed8c38:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100ed8c3c:     	cmn	w0, #0x1
100ed8c40:     	b.ne	0x100ed8fbc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x4b0>
100ed8c44:     	ldr	q0, [x20, #0x60]
100ed8c48:     	str	q0, [sp, #0x80]
100ed8c4c:     	ldr	x8, [x20, #0x70]
100ed8c50:     	str	x8, [sp, #0x90]
100ed8c54:     	stp	xzr, xzr, [x20, #0x68]
100ed8c58:     	str	xzr, [x20, #0x60]
100ed8c5c:     	str	x8, [sp, #0x70]
100ed8c60:     	ldr	q0, [sp, #0x80]
100ed8c64:     	str	q0, [sp, #0x60]
100ed8c68:     	str	xzr, [sp, #0x38]
100ed8c6c:     	mov	x27, #0x0               ; =0
100ed8c70:     	mov	x23, #0x0               ; =0
100ed8c74:     	mov	x26, #0x0               ; =0
100ed8c78:     	mov	x25, #0x0               ; =0
100ed8c7c:     	mov	x24, #0x0               ; =0
100ed8c80:     	ldr	q0, [sp, #0x60]
100ed8c84:     	str	q0, [sp, #0x80]
100ed8c88:     	ldr	x8, [sp, #0x70]
100ed8c8c:     	str	x8, [sp, #0x90]
100ed8c90:     	mov	w28, #0x61              ; =97
100ed8c94:     	ldr	x22, [sp, #0x90]
100ed8c98:     	cbz	x22, 0x100ed8cd0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x1c4>
100ed8c9c:     	ldr	x8, [x22, #0x18]
100ed8ca0:     	cmp	x8, x21
100ed8ca4:     	b.eq	0x100ed8d10 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x204>
100ed8ca8:     	mov	x0, x21
100ed8cac:     	mov	x1, x28
100ed8cb0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ed8cb4:     	str	x22, [x0, #0x10]
100ed8cb8:     	ldr	x8, [x22]
100ed8cbc:     	add	x8, x8, #0x1
100ed8cc0:     	str	x8, [x22]
100ed8cc4:     	ldr	x8, [sp, #0x90]
100ed8cc8:     	cbnz	x8, 0x100ed8ce4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x1d8>
100ed8ccc:     	b	0x100ed8d0c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x200>
100ed8cd0:     	mov	x0, x21
100ed8cd4:     	mov	x1, x28
100ed8cd8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100ed8cdc:     	ldr	x8, [sp, #0x90]
100ed8ce0:     	cbz	x8, 0x100ed8d0c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x200>
100ed8ce4:     	ldr	x9, [x8]
100ed8ce8:     	subs	x9, x9, #0x1
100ed8cec:     	str	x9, [x8]
100ed8cf0:     	b.ne	0x100ed8d0c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x200>
100ed8cf4:     	ldr	x9, [x8, #0x8]
100ed8cf8:     	ldr	x9, [x9, #0x30]
100ed8cfc:     	mov	x22, x0
100ed8d00:     	mov	x0, x8
100ed8d04:     	blr	x9
100ed8d08:     	mov	x0, x22
100ed8d0c:     	str	x0, [sp, #0x90]
100ed8d10:     	stp	x23, x27, [sp, #0x28]
100ed8d14:     	stp	x25, x26, [sp, #0x18]
100ed8d18:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100ed8d1c:     	add	x1, x1, #0xbb8
100ed8d20:     	ldr	x28, [sp, #0x38]
100ed8d24:     	stp	x28, x24, [sp, #0x8]
100ed8d28:     	str	x19, [sp]
100ed8d2c:     	mov	x0, x21
100ed8d30:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100ed8d34:     	adrp	x22, 0x102626000 <__MergedGlobals.72+0x140>
100ed8d38:     	ldr	x0, [x22, #0xe58]
100ed8d3c:     	cmp	x21, x0
100ed8d40:     	b.ne	0x100ed8d64 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x258>
100ed8d44:     	ldr	x8, [x0]
100ed8d48:     	subs	x8, x8, #0x1
100ed8d4c:     	str	x8, [x0]
100ed8d50:     	b.ne	0x100ed8d60 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x254>
100ed8d54:     	ldr	x8, [x0, #0x8]
100ed8d58:     	ldr	x8, [x8, #0x30]
100ed8d5c:     	blr	x8
100ed8d60:     	str	xzr, [x22, #0xe58]
100ed8d64:     	ldr	x8, [x20, #0x38]
100ed8d68:     	ldr	x9, [x8, #0x8]
100ed8d6c:     	ldp	x21, x9, [x9, #0x28]
100ed8d70:     	str	x9, [x8, #0x8]
100ed8d74:     	mov	w8, #-0x1               ; =-1
100ed8d78:     	str	w8, [x21, #0x40]
100ed8d7c:     	ldr	x0, [x21, #0x10]
100ed8d80:     	cbz	x0, 0x100ed8d98 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x28c>
100ed8d84:     	str	xzr, [x21, #0x10]
100ed8d88:     	ldr	x8, [x0]
100ed8d8c:     	subs	x8, x8, #0x1
100ed8d90:     	str	x8, [x0]
100ed8d94:     	b.eq	0x100ed8f9c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x490>
100ed8d98:     	ldr	x8, [x21]
100ed8d9c:     	subs	x8, x8, #0x1
100ed8da0:     	str	x8, [x21]
100ed8da4:     	b.ne	0x100ed8db8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x2ac>
100ed8da8:     	ldr	x8, [x21, #0x8]
100ed8dac:     	ldr	x8, [x8, #0x30]
100ed8db0:     	mov	x0, x21
100ed8db4:     	blr	x8
100ed8db8:     	str	xzr, [x21, #0x88]
100ed8dbc:     	ldr	q0, [sp, #0x80]
100ed8dc0:     	str	q0, [sp, #0x40]
100ed8dc4:     	ldr	x8, [sp, #0x90]
100ed8dc8:     	str	x8, [sp, #0x50]
100ed8dcc:     	stp	xzr, xzr, [sp, #0x80]
100ed8dd0:     	str	xzr, [sp, #0x90]
100ed8dd4:     	cbz	x28, 0x100ed8df8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x2ec>
100ed8dd8:     	ldr	x8, [x28]
100ed8ddc:     	subs	x8, x8, #0x1
100ed8de0:     	str	x8, [x28]
100ed8de4:     	b.ne	0x100ed8df8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x2ec>
100ed8de8:     	ldr	x8, [x28, #0x8]
100ed8dec:     	ldr	x8, [x8, #0x30]
100ed8df0:     	mov	x0, x28
100ed8df4:     	blr	x8
100ed8df8:     	cbz	x24, 0x100ed8e1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x310>
100ed8dfc:     	ldr	x8, [x24]
100ed8e00:     	subs	x8, x8, #0x1
100ed8e04:     	str	x8, [x24]
100ed8e08:     	b.ne	0x100ed8e1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x310>
100ed8e0c:     	ldr	x8, [x24, #0x8]
100ed8e10:     	ldr	x8, [x8, #0x30]
100ed8e14:     	mov	x0, x24
100ed8e18:     	blr	x8
100ed8e1c:     	cbz	x25, 0x100ed8e40 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x334>
100ed8e20:     	ldr	x8, [x25]
100ed8e24:     	subs	x8, x8, #0x1
100ed8e28:     	str	x8, [x25]
100ed8e2c:     	b.ne	0x100ed8e40 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x334>
100ed8e30:     	ldr	x8, [x25, #0x8]
100ed8e34:     	ldr	x8, [x8, #0x30]
100ed8e38:     	mov	x0, x25
100ed8e3c:     	blr	x8
100ed8e40:     	cbz	x26, 0x100ed8e64 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x358>
100ed8e44:     	ldr	x8, [x26]
100ed8e48:     	subs	x8, x8, #0x1
100ed8e4c:     	str	x8, [x26]
100ed8e50:     	b.ne	0x100ed8e64 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x358>
100ed8e54:     	ldr	x8, [x26, #0x8]
100ed8e58:     	ldr	x8, [x8, #0x30]
100ed8e5c:     	mov	x0, x26
100ed8e60:     	blr	x8
100ed8e64:     	cbz	x23, 0x100ed8e88 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x37c>
100ed8e68:     	ldr	x8, [x23]
100ed8e6c:     	subs	x8, x8, #0x1
100ed8e70:     	str	x8, [x23]
100ed8e74:     	b.ne	0x100ed8e88 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x37c>
100ed8e78:     	ldr	x8, [x23, #0x8]
100ed8e7c:     	ldr	x8, [x8, #0x30]
100ed8e80:     	mov	x0, x23
100ed8e84:     	blr	x8
100ed8e88:     	cbz	x27, 0x100ed8eac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x3a0>
100ed8e8c:     	ldr	x8, [x27]
100ed8e90:     	subs	x8, x8, #0x1
100ed8e94:     	str	x8, [x27]
100ed8e98:     	b.ne	0x100ed8eac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x3a0>
100ed8e9c:     	ldr	x8, [x27, #0x8]
100ed8ea0:     	ldr	x8, [x8, #0x30]
100ed8ea4:     	mov	x0, x27
100ed8ea8:     	blr	x8
100ed8eac:     	ldr	q0, [sp, #0x40]
100ed8eb0:     	str	q0, [sp, #0x80]
100ed8eb4:     	ldr	x8, [sp, #0x50]
100ed8eb8:     	str	x8, [sp, #0x90]
100ed8ebc:     	ldr	x8, [x19]
100ed8ec0:     	subs	x8, x8, #0x1
100ed8ec4:     	str	x8, [x19]
100ed8ec8:     	b.ne	0x100ed8edc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x3d0>
100ed8ecc:     	ldr	x8, [x19, #0x8]
100ed8ed0:     	ldr	x8, [x8, #0x30]
100ed8ed4:     	mov	x0, x19
100ed8ed8:     	blr	x8
100ed8edc:     	ldr	x8, [sp, #0x90]
100ed8ee0:     	ldp	x0, x21, [x20, #0x60]
100ed8ee4:     	ldr	x19, [x20, #0x70]
100ed8ee8:     	ldr	q0, [sp, #0x80]
100ed8eec:     	str	q0, [x20, #0x60]
100ed8ef0:     	str	x8, [x20, #0x70]
100ed8ef4:     	cbz	x0, 0x100ed8f14 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x408>
100ed8ef8:     	ldr	x8, [x0]
100ed8efc:     	subs	x8, x8, #0x1
100ed8f00:     	str	x8, [x0]
100ed8f04:     	b.ne	0x100ed8f14 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x408>
100ed8f08:     	ldr	x8, [x0, #0x8]
100ed8f0c:     	ldr	x8, [x8, #0x30]
100ed8f10:     	blr	x8
100ed8f14:     	cbz	x21, 0x100ed8f38 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x42c>
100ed8f18:     	ldr	x8, [x21]
100ed8f1c:     	subs	x8, x8, #0x1
100ed8f20:     	str	x8, [x21]
100ed8f24:     	b.ne	0x100ed8f38 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x42c>
100ed8f28:     	ldr	x8, [x21, #0x8]
100ed8f2c:     	ldr	x8, [x8, #0x30]
100ed8f30:     	mov	x0, x21
100ed8f34:     	blr	x8
100ed8f38:     	mov	x27, #0x0               ; =0
100ed8f3c:     	cbz	x19, 0x100ed8f60 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x454>
100ed8f40:     	ldr	x8, [x19]
100ed8f44:     	subs	x8, x8, #0x1
100ed8f48:     	str	x8, [x19]
100ed8f4c:     	b.ne	0x100ed8f60 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x454>
100ed8f50:     	ldr	x8, [x19, #0x8]
100ed8f54:     	ldr	x8, [x8, #0x30]
100ed8f58:     	mov	x0, x19
100ed8f5c:     	blr	x8
100ed8f60:     	ldur	x8, [x29, #-0x60]
100ed8f64:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed8f68:     	ldr	x9, [x9, #0x10]
100ed8f6c:     	ldr	x9, [x9]
100ed8f70:     	cmp	x9, x8
100ed8f74:     	b.ne	0x100ed9e74 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x1368>
100ed8f78:     	mov	x0, x27
100ed8f7c:     	ldp	x29, x30, [sp, #0x120]
100ed8f80:     	ldp	x20, x19, [sp, #0x110]
100ed8f84:     	ldp	x22, x21, [sp, #0x100]
100ed8f88:     	ldp	x24, x23, [sp, #0xf0]
100ed8f8c:     	ldp	x26, x25, [sp, #0xe0]
100ed8f90:     	ldp	x28, x27, [sp, #0xd0]
100ed8f94:     	add	sp, sp, #0x130
100ed8f98:     	ret
100ed8f9c:     	ldr	x8, [x0, #0x8]
100ed8fa0:     	ldr	x8, [x8, #0x30]
100ed8fa4:     	blr	x8
100ed8fa8:     	ldr	x8, [x21]
100ed8fac:     	subs	x8, x8, #0x1
100ed8fb0:     	str	x8, [x21]
100ed8fb4:     	b.ne	0x100ed8db8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x2ac>
100ed8fb8:     	b	0x100ed8da8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x29c>
100ed8fbc:     	cbnz	w0, 0x100ed8fd4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x4c8>
100ed8fc0:     	mov	x0, x20
100ed8fc4:     	mov	x1, #0x0                ; =0
100ed8fc8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100ed8fcc:     	mov	x22, x0
100ed8fd0:     	b	0x100ed8fe4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x4d8>
100ed8fd4:     	ldr	x8, [x19]
100ed8fd8:     	add	x8, x8, #0x1
100ed8fdc:     	str	x8, [x19]
100ed8fe0:     	mov	x22, x19
100ed8fe4:     	mov	x0, x22
100ed8fe8:     	bl	0x1024c5b48 <_MAKE_ITERATOR>
100ed8fec:     	mov	x23, x0
100ed8ff0:     	ldr	x8, [x22]
100ed8ff4:     	subs	x8, x8, #0x1
100ed8ff8:     	str	x8, [x22]
100ed8ffc:     	b.ne	0x100ed9010 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x504>
100ed9000:     	ldr	x8, [x22, #0x8]
100ed9004:     	ldr	x8, [x8, #0x30]
100ed9008:     	mov	x0, x22
100ed900c:     	blr	x8
100ed9010:     	cbz	x23, 0x100ed8c44 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x138>
100ed9014:     	mov	x0, x20
100ed9018:     	mov	x1, #0x0                ; =0
100ed901c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100ed9020:     	mov	x22, x0
100ed9024:     	mov	x25, #0x0               ; =0
100ed9028:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed902c:     	ldr	x26, [x26, #0x98]
100ed9030:     	b	0x100ed9040 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x534>
100ed9034:     	ldr	x1, [x20, #0x90]
100ed9038:     	mov	x25, x24
100ed903c:     	cbnz	x1, 0x100ed9954 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xe48>
100ed9040:     	ldr	x8, [x23, #0x8]
100ed9044:     	ldr	x8, [x8, #0xe0]
100ed9048:     	cbz	x8, 0x100ed9174 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x668>
100ed904c:     	mov	x0, x23
100ed9050:     	blr	x8
100ed9054:     	cbz	x0, 0x100ed9184 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x678>
100ed9058:     	mov	x24, x0
100ed905c:     	cbz	x25, 0x100ed90b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x5a4>
100ed9060:     	ldr	x8, [x25]
100ed9064:     	subs	x8, x8, #0x1
100ed9068:     	str	x8, [x25]
100ed906c:     	b.ne	0x100ed9080 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x574>
100ed9070:     	ldr	x8, [x25, #0x8]
100ed9074:     	ldr	x8, [x8, #0x30]
100ed9078:     	mov	x0, x25
100ed907c:     	blr	x8
100ed9080:     	ldr	x8, [x24]
100ed9084:     	add	x8, x8, #0x1
100ed9088:     	str	x8, [x24]
100ed908c:     	ldr	x8, [x25]
100ed9090:     	subs	x8, x8, #0x1
100ed9094:     	str	x8, [x25]
100ed9098:     	b.eq	0x100ed90d0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x5c4>
100ed909c:     	mov	x0, x24
100ed90a0:     	mov	x1, x26
100ed90a4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100ed90a8:     	cbnz	w0, 0x100ed90f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x5e4>
100ed90ac:     	b	0x100ed911c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x610>
100ed90b0:     	ldr	x8, [x24]
100ed90b4:     	add	x8, x8, #0x1
100ed90b8:     	str	x8, [x24]
100ed90bc:     	mov	x0, x24
100ed90c0:     	mov	x1, x26
100ed90c4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100ed90c8:     	cbnz	w0, 0x100ed90f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x5e4>
100ed90cc:     	b	0x100ed911c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x610>
100ed90d0:     	ldr	x8, [x25, #0x8]
100ed90d4:     	ldr	x8, [x8, #0x30]
100ed90d8:     	mov	x0, x25
100ed90dc:     	blr	x8
100ed90e0:     	mov	x0, x24
100ed90e4:     	mov	x1, x26
100ed90e8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100ed90ec:     	cbz	w0, 0x100ed911c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x610>
100ed90f0:     	cmn	w0, #0x1
100ed90f4:     	b.eq	0x100ed9168 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x65c>
100ed90f8:     	mov	x0, x20
100ed90fc:     	mov	x1, x24
100ed9100:     	mov	x2, #0x0                ; =0
100ed9104:     	bl	0x10240eedc <_TO_DICT>
100ed9108:     	cbz	x0, 0x100ed9168 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x65c>
100ed910c:     	mov	x1, x0
100ed9110:     	mov	x0, x22
100ed9114:     	bl	0x10241197c <_LIST_APPEND1>
100ed9118:     	tbz	w0, #0x0, 0x100ed9168 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x65c>
100ed911c:     	ldr	x25, [x20, #0x10]
100ed9120:     	ldr	x8, [x25, #0x28]
100ed9124:     	add	x8, x8, #0x160
100ed9128:     	ldar	w8, [x8]
100ed912c:     	cbnz	w8, 0x100ed913c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x630>
100ed9130:     	add	x8, x25, #0x78
100ed9134:     	ldar	w8, [x8]
100ed9138:     	cbz	w8, 0x100ed914c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x640>
100ed913c:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100ed9140:     	tbz	w0, #0x1f, 0x100ed914c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x640>
100ed9144:     	ldur	x8, [x20, #0x60]
100ed9148:     	cbnz	x8, 0x100ed916c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x660>
100ed914c:     	add	x8, x25, #0x68
100ed9150:     	ldar	w8, [x8]
100ed9154:     	cbz	w8, 0x100ed9034 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x528>
100ed9158:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100ed915c:     	mov	x0, x20
100ed9160:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100ed9164:     	b	0x100ed9034 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x528>
100ed9168:     	ldur	x8, [x20, #0x60]
100ed916c:     	str	x8, [sp, #0x80]
100ed9170:     	b	0x100ed91d0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x6c4>
100ed9174:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100ed9178:     	add	x0, x0, #0x9c7
100ed917c:     	mov	x1, x23
100ed9180:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100ed9184:     	mov	x0, x20
100ed9188:     	bl	0x100ed42ec <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100ed918c:     	tbz	w0, #0x0, 0x100ed91c4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x6b8>
100ed9190:     	ldr	x8, [x22]
100ed9194:     	add	x8, x8, #0x1
100ed9198:     	str	x8, [x22]
100ed919c:     	ldr	x8, [x23]
100ed91a0:     	subs	x8, x8, #0x1
100ed91a4:     	str	x8, [x23]
100ed91a8:     	b.eq	0x100ed92b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x7ac>
100ed91ac:     	ldr	x8, [x22]
100ed91b0:     	subs	x8, x8, #0x1
100ed91b4:     	str	x8, [x22]
100ed91b8:     	b.eq	0x100ed92d8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x7cc>
100ed91bc:     	cbnz	x25, 0x100ed92ec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x7e0>
100ed91c0:     	b	0x100ed932c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x820>
100ed91c4:     	ldur	x8, [x20, #0x60]
100ed91c8:     	str	x8, [sp, #0x80]
100ed91cc:     	mov	x24, x25
100ed91d0:     	ldp	x8, x9, [x20, #0x68]
100ed91d4:     	stur	x9, [x29, #-0x70]
100ed91d8:     	stp	xzr, xzr, [x20, #0x68]
100ed91dc:     	stur	xzr, [x20, #0x60]
100ed91e0:     	stp	x8, xzr, [sp, #0x88]
100ed91e4:     	ldr	q0, [sp, #0x80]
100ed91e8:     	stur	q0, [x29, #-0x80]
100ed91ec:     	stp	xzr, xzr, [sp, #0x80]
100ed91f0:     	ldr	x8, [x23]
100ed91f4:     	subs	x8, x8, #0x1
100ed91f8:     	str	x8, [x23]
100ed91fc:     	b.eq	0x100ed9270 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x764>
100ed9200:     	ldr	x8, [x22]
100ed9204:     	subs	x8, x8, #0x1
100ed9208:     	str	x8, [x22]
100ed920c:     	b.eq	0x100ed9290 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x784>
100ed9210:     	cbz	x24, 0x100ed92a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x798>
100ed9214:     	ldr	x8, [x24]
100ed9218:     	subs	x8, x8, #0x1
100ed921c:     	str	x8, [x24]
100ed9220:     	b.ne	0x100ed9234 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x728>
100ed9224:     	ldr	x8, [x24, #0x8]
100ed9228:     	ldr	x8, [x8, #0x30]
100ed922c:     	mov	x0, x24
100ed9230:     	blr	x8
100ed9234:     	ldur	q0, [x29, #-0x80]
100ed9238:     	str	q0, [sp, #0x60]
100ed923c:     	ldur	x8, [x29, #-0x70]
100ed9240:     	str	x8, [sp, #0x70]
100ed9244:     	stp	xzr, xzr, [sp, #0x88]
100ed9248:     	str	xzr, [sp, #0x80]
100ed924c:     	ldr	x8, [x24]
100ed9250:     	subs	x8, x8, #0x1
100ed9254:     	str	x8, [x24]
100ed9258:     	b.ne	0x100ed8c68 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x15c>
100ed925c:     	ldr	x8, [x24, #0x8]
100ed9260:     	ldr	x8, [x8, #0x30]
100ed9264:     	mov	x0, x24
100ed9268:     	blr	x8
100ed926c:     	b	0x100ed8c68 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x15c>
100ed9270:     	ldr	x8, [x23, #0x8]
100ed9274:     	ldr	x8, [x8, #0x30]
100ed9278:     	mov	x0, x23
100ed927c:     	blr	x8
100ed9280:     	ldr	x8, [x22]
100ed9284:     	subs	x8, x8, #0x1
100ed9288:     	str	x8, [x22]
100ed928c:     	b.ne	0x100ed9210 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x704>
100ed9290:     	ldr	x8, [x22, #0x8]
100ed9294:     	ldr	x8, [x8, #0x30]
100ed9298:     	mov	x0, x22
100ed929c:     	blr	x8
100ed92a0:     	cbnz	x24, 0x100ed9214 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x708>
100ed92a4:     	ldur	q0, [x29, #-0x80]
100ed92a8:     	str	q0, [sp, #0x60]
100ed92ac:     	ldur	x8, [x29, #-0x70]
100ed92b0:     	str	x8, [sp, #0x70]
100ed92b4:     	b	0x100ed8c68 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x15c>
100ed92b8:     	ldr	x8, [x23, #0x8]
100ed92bc:     	ldr	x8, [x8, #0x30]
100ed92c0:     	mov	x0, x23
100ed92c4:     	blr	x8
100ed92c8:     	ldr	x8, [x22]
100ed92cc:     	subs	x8, x8, #0x1
100ed92d0:     	str	x8, [x22]
100ed92d4:     	b.ne	0x100ed91bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x6b0>
100ed92d8:     	ldr	x8, [x22, #0x8]
100ed92dc:     	ldr	x8, [x8, #0x30]
100ed92e0:     	mov	x0, x22
100ed92e4:     	blr	x8
100ed92e8:     	cbz	x25, 0x100ed932c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x820>
100ed92ec:     	ldr	x8, [x25]
100ed92f0:     	subs	x8, x8, #0x1
100ed92f4:     	str	x8, [x25]
100ed92f8:     	b.ne	0x100ed9310 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x804>
100ed92fc:     	ldr	x8, [x25, #0x8]
100ed9300:     	ldr	x8, [x8, #0x30]
100ed9304:     	mov	x0, x25
100ed9308:     	blr	x8
100ed930c:     	ldr	x8, [x25]
100ed9310:     	subs	x8, x8, #0x1
100ed9314:     	str	x8, [x25]
100ed9318:     	b.ne	0x100ed932c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x820>
100ed931c:     	ldr	x8, [x25, #0x8]
100ed9320:     	ldr	x8, [x8, #0x30]
100ed9324:     	mov	x0, x25
100ed9328:     	blr	x8
100ed932c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed9330:     	ldr	x8, [x8, #0x3a0]
100ed9334:     	cmp	x22, x8
100ed9338:     	str	x22, [sp, #0x38]
100ed933c:     	b.eq	0x100ed9444 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x938>
100ed9340:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed9344:     	ldr	x8, [x8, #0x380]
100ed9348:     	cmp	x22, x8
100ed934c:     	b.eq	0x100ed93f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x8ec>
100ed9350:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed9354:     	ldr	x8, [x8, #0x388]
100ed9358:     	cmp	x22, x8
100ed935c:     	b.eq	0x100ed93f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x8ec>
100ed9360:     	ldr	x8, [x22, #0x8]
100ed9364:     	ldr	x9, [x8, #0x60]
100ed9368:     	cbz	x9, 0x100ed9384 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x878>
100ed936c:     	ldr	x9, [x9, #0x48]
100ed9370:     	cbz	x9, 0x100ed9384 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x878>
100ed9374:     	mov	x0, x22
100ed9378:     	blr	x9
100ed937c:     	sxtw	x0, w0
100ed9380:     	b	0x100ed93b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x8ac>
100ed9384:     	ldr	x9, [x8, #0x70]
100ed9388:     	cbz	x9, 0x100ed93a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x894>
100ed938c:     	ldr	x9, [x9]
100ed9390:     	cbz	x9, 0x100ed93a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x894>
100ed9394:     	mov	x0, x22
100ed9398:     	blr	x9
100ed939c:     	b	0x100ed93b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x8ac>
100ed93a0:     	ldr	x8, [x8, #0x68]
100ed93a4:     	cbz	x8, 0x100ed9444 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x938>
100ed93a8:     	ldr	x8, [x8]
100ed93ac:     	cbz	x8, 0x100ed9444 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x938>
100ed93b0:     	mov	x0, x22
100ed93b4:     	blr	x8
100ed93b8:     	cmp	x0, #0x0
100ed93bc:     	b.gt	0x100ed9444 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x938>
100ed93c0:     	cbz	x0, 0x100ed93f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x8ec>
100ed93c4:     	mov	x27, #0x0               ; =0
100ed93c8:     	mov	x23, #0x0               ; =0
100ed93cc:     	mov	x26, #0x0               ; =0
100ed93d0:     	mov	x25, #0x0               ; =0
100ed93d4:     	mov	x24, #0x0               ; =0
100ed93d8:     	ldr	q0, [x20, #0x60]
100ed93dc:     	str	q0, [sp, #0x80]
100ed93e0:     	ldr	x8, [x20, #0x70]
100ed93e4:     	str	x8, [sp, #0x90]
100ed93e8:     	stp	xzr, xzr, [x20, #0x68]
100ed93ec:     	stur	xzr, [x20, #0x60]
100ed93f0:     	mov	w28, #0x66              ; =102
100ed93f4:     	b	0x100ed8c94 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x188>
100ed93f8:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed93fc:     	ldr	x2, [x8, #0xfe8]
100ed9400:     	mov	w28, #0x67              ; =103
100ed9404:     	str	w28, [x21, #0x28]
100ed9408:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed940c:     	ldr	x8, [x8, #0x1e8]
100ed9410:     	ldr	x1, [x8]
100ed9414:     	mov	x0, x20
100ed9418:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ed941c:     	str	x0, [sp, #0x80]
100ed9420:     	add	x1, sp, #0x80
100ed9424:     	mov	x0, x20
100ed9428:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100ed942c:     	mov	x27, #0x0               ; =0
100ed9430:     	mov	x23, #0x0               ; =0
100ed9434:     	mov	x26, #0x0               ; =0
100ed9438:     	mov	x25, #0x0               ; =0
100ed943c:     	mov	x24, #0x0               ; =0
100ed9440:     	b	0x100ed8c94 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x188>
100ed9444:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed9448:     	ldr	x28, [x28, #0x388]
100ed944c:     	ldr	x8, [x28]
100ed9450:     	add	x8, x8, #0x1
100ed9454:     	str	x8, [x28]
100ed9458:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ed945c:     	add	x8, x8, #0xf78
100ed9460:     	ldr	x26, [x8, #0x40]
100ed9464:     	ldr	x8, [x26]
100ed9468:     	add	x8, x8, #0x1
100ed946c:     	str	x8, [x26]
100ed9470:     	mov	x0, x22
100ed9474:     	bl	0x1024c5b48 <_MAKE_ITERATOR>
100ed9478:     	cbz	x0, 0x100ed991c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xe10>
100ed947c:     	mov	x22, x0
100ed9480:     	mov	x23, #0x0               ; =0
100ed9484:     	mov	x27, #0x0               ; =0
100ed9488:     	mov	x24, x28
100ed948c:     	mov	x25, x26
100ed9490:     	ldr	x8, [x22, #0x8]
100ed9494:     	ldr	x8, [x8, #0xe0]
100ed9498:     	cbz	x8, 0x100ed9e48 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x133c>
100ed949c:     	mov	x0, x22
100ed94a0:     	blr	x8
100ed94a4:     	cbz	x0, 0x100ed9a08 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xefc>
100ed94a8:     	mov	x26, x0
100ed94ac:     	cbz	x27, 0x100ed9500 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x9f4>
100ed94b0:     	ldr	x8, [x27]
100ed94b4:     	subs	x8, x8, #0x1
100ed94b8:     	str	x8, [x27]
100ed94bc:     	b.ne	0x100ed94d0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x9c4>
100ed94c0:     	ldr	x8, [x27, #0x8]
100ed94c4:     	ldr	x8, [x8, #0x30]
100ed94c8:     	mov	x0, x27
100ed94cc:     	blr	x8
100ed94d0:     	ldr	x8, [x26]
100ed94d4:     	add	x8, x8, #0x1
100ed94d8:     	str	x8, [x26]
100ed94dc:     	ldr	x8, [x27]
100ed94e0:     	subs	x8, x8, #0x1
100ed94e4:     	str	x8, [x27]
100ed94e8:     	b.ne	0x100ed950c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xa00>
100ed94ec:     	ldr	x8, [x27, #0x8]
100ed94f0:     	ldr	x8, [x8, #0x30]
100ed94f4:     	mov	x0, x27
100ed94f8:     	blr	x8
100ed94fc:     	b	0x100ed950c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xa00>
100ed9500:     	ldr	x8, [x26]
100ed9504:     	add	x8, x8, #0x1
100ed9508:     	str	x8, [x26]
100ed950c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ed9510:     	ldr	x0, [x8, #0xe78]
100ed9514:     	ldr	x27, [x0, #0x20]
100ed9518:     	ldrb	w8, [x27, #0xa]
100ed951c:     	cbz	w8, 0x100ed98ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xda0>
100ed9520:     	ldr	w8, [x27, #0xc]
100ed9524:     	cbnz	w8, 0x100ed953c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xa30>
100ed9528:     	adrp	x10, 0x1025ca000 <__MergedGlobals+0x18>
100ed952c:     	ldr	w8, [x10, #0x364]
100ed9530:     	add	w9, w8, #0x1
100ed9534:     	str	w9, [x10, #0x364]
100ed9538:     	str	w8, [x27, #0xc]
100ed953c:     	adrp	x10, 0x1025ca000 <__MergedGlobals+0x18>
100ed9540:     	ldr	w9, [x10, #0x370]
100ed9544:     	cmp	w8, w9
100ed9548:     	b.ne	0x100ed9558 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xa4c>
100ed954c:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed9550:     	ldr	x0, [x8, #0xe60]
100ed9554:     	b	0x100ed9578 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xa6c>
100ed9558:     	str	w8, [x10, #0x370]
100ed955c:     	adrp	x28, 0x102626000 <__MergedGlobals.72+0x140>
100ed9560:     	add	x28, x28, #0xe60
100ed9564:     	ldr	x1, [x28, #0x190]
100ed9568:     	ldr	x2, [x1, #0x18]
100ed956c:     	mov	x0, x27
100ed9570:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100ed9574:     	str	x0, [x28]
100ed9578:     	tbnz	x0, #0x3f, 0x100ed98f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xde8>
100ed957c:     	ldrb	w8, [x27, #0x9]
100ed9580:     	mov	w9, #0x1                ; =1
100ed9584:     	lsl	x8, x9, x8
100ed9588:     	add	x8, x27, x8
100ed958c:     	add	x28, x8, #0x20
100ed9590:     	add	x8, x28, x0, lsl #4
100ed9594:     	ldr	x1, [x8, #0x8]
100ed9598:     	cbz	x1, 0x100ed98c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xdb4>
100ed959c:     	mov	w8, #0x6c               ; =108
100ed95a0:     	str	w8, [x21, #0x28]
100ed95a4:     	mov	x0, x20
100ed95a8:     	mov	x2, x26
100ed95ac:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ed95b0:     	cbz	x0, 0x100ed9a4c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xf40>
100ed95b4:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed95b8:     	ldr	x28, [x28, #0x388]
100ed95bc:     	cbz	x23, 0x100ed95f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xae4>
100ed95c0:     	ldr	x8, [x23]
100ed95c4:     	subs	x8, x8, #0x1
100ed95c8:     	str	x8, [x23]
100ed95cc:     	b.ne	0x100ed95f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xae4>
100ed95d0:     	ldr	x8, [x23, #0x8]
100ed95d4:     	ldr	x8, [x8, #0x30]
100ed95d8:     	mov	x27, x22
100ed95dc:     	mov	x22, x0
100ed95e0:     	mov	x0, x23
100ed95e4:     	blr	x8
100ed95e8:     	mov	x0, x22
100ed95ec:     	mov	x22, x27
100ed95f0:     	cmp	x0, x28
100ed95f4:     	b.eq	0x100ed9638 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xb2c>
100ed95f8:     	mov	x23, x0
100ed95fc:     	mov	x27, x26
100ed9600:     	cmp	x24, x28
100ed9604:     	b.eq	0x100ed97e4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xcd8>
100ed9608:     	mov	x0, x23
100ed960c:     	mov	x1, x25
100ed9610:     	bl	0x102587508 <_RICH_COMPARE_GT_NBOOL_OBJECT_OBJECT>
100ed9614:     	cmp	w0, #0x1
100ed9618:     	b.eq	0x100ed97e4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xcd8>
100ed961c:     	cmn	w0, #0x1
100ed9620:     	b.eq	0x100ed9c78 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x116c>
100ed9624:     	mov	x26, x25
100ed9628:     	b	0x100ed9858 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xd4c>
100ed962c:     	mov	x26, x27
100ed9630:     	cmp	x23, x28
100ed9634:     	b.ne	0x100ed9600 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xaf4>
100ed9638:     	ldr	x8, [x22, #0x8]
100ed963c:     	ldr	x8, [x8, #0xe0]
100ed9640:     	cbz	x8, 0x100ed9e40 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x1334>
100ed9644:     	mov	x0, x22
100ed9648:     	blr	x8
100ed964c:     	cbz	x0, 0x100ed9968 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xe5c>
100ed9650:     	mov	x27, x0
100ed9654:     	ldr	x8, [x26]
100ed9658:     	subs	x8, x8, #0x1
100ed965c:     	str	x8, [x26]
100ed9660:     	b.ne	0x100ed9674 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xb68>
100ed9664:     	ldr	x8, [x26, #0x8]
100ed9668:     	ldr	x8, [x8, #0x30]
100ed966c:     	mov	x0, x26
100ed9670:     	blr	x8
100ed9674:     	ldr	x8, [x27]
100ed9678:     	add	x8, x8, #0x1
100ed967c:     	str	x8, [x27]
100ed9680:     	ldr	x8, [x26]
100ed9684:     	subs	x8, x8, #0x1
100ed9688:     	str	x8, [x26]
100ed968c:     	b.ne	0x100ed96a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xb94>
100ed9690:     	ldr	x8, [x26, #0x8]
100ed9694:     	ldr	x8, [x8, #0x30]
100ed9698:     	mov	x0, x26
100ed969c:     	blr	x8
100ed96a0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100ed96a4:     	ldr	x0, [x8, #0xe78]
100ed96a8:     	ldr	x23, [x0, #0x20]
100ed96ac:     	ldrb	w8, [x23, #0xa]
100ed96b0:     	cbz	w8, 0x100ed9770 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xc64>
100ed96b4:     	ldr	w8, [x23, #0xc]
100ed96b8:     	cbnz	w8, 0x100ed96d0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xbc4>
100ed96bc:     	adrp	x10, 0x1025ca000 <__MergedGlobals+0x18>
100ed96c0:     	ldr	w8, [x10, #0x364]
100ed96c4:     	add	w9, w8, #0x1
100ed96c8:     	str	w9, [x10, #0x364]
100ed96cc:     	str	w8, [x23, #0xc]
100ed96d0:     	adrp	x10, 0x1025ca000 <__MergedGlobals+0x18>
100ed96d4:     	ldr	w9, [x10, #0x370]
100ed96d8:     	cmp	w8, w9
100ed96dc:     	b.ne	0x100ed96ec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xbe0>
100ed96e0:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed96e4:     	ldr	x0, [x8, #0xe60]
100ed96e8:     	b	0x100ed970c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xc00>
100ed96ec:     	str	w8, [x10, #0x370]
100ed96f0:     	adrp	x26, 0x102626000 <__MergedGlobals.72+0x140>
100ed96f4:     	add	x26, x26, #0xe60
100ed96f8:     	ldr	x1, [x26, #0x190]
100ed96fc:     	ldr	x2, [x1, #0x18]
100ed9700:     	mov	x0, x23
100ed9704:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100ed9708:     	str	x0, [x26]
100ed970c:     	tbnz	x0, #0x3f, 0x100ed97c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xcb4>
100ed9710:     	ldrb	w8, [x23, #0x9]
100ed9714:     	mov	w9, #0x1                ; =1
100ed9718:     	lsl	x8, x9, x8
100ed971c:     	add	x8, x23, x8
100ed9720:     	add	x26, x8, #0x20
100ed9724:     	add	x8, x26, x0, lsl #4
100ed9728:     	ldr	x1, [x8, #0x8]
100ed972c:     	cbz	x1, 0x100ed9784 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xc78>
100ed9730:     	mov	w8, #0x6c               ; =108
100ed9734:     	str	w8, [x21, #0x28]
100ed9738:     	mov	x0, x20
100ed973c:     	mov	x2, x27
100ed9740:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ed9744:     	cbz	x0, 0x100ed9a00 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xef4>
100ed9748:     	mov	x23, x0
100ed974c:     	ldr	x8, [x28]
100ed9750:     	subs	x8, x8, #0x1
100ed9754:     	str	x8, [x28]
100ed9758:     	b.ne	0x100ed962c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xb20>
100ed975c:     	ldr	x8, [x28, #0x8]
100ed9760:     	ldr	x8, [x8, #0x30]
100ed9764:     	mov	x0, x28
100ed9768:     	blr	x8
100ed976c:     	b	0x100ed962c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xb20>
100ed9770:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed9774:     	ldr	x1, [x8, #0xff0]
100ed9778:     	bl	0x100ed1254 <_GET_STRING_DICT_VALUE>
100ed977c:     	mov	x1, x0
100ed9780:     	b	0x100ed97b4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xca8>
100ed9784:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed9788:     	add	x8, x8, #0xe60
100ed978c:     	ldr	x1, [x8, #0x190]
100ed9790:     	ldr	x2, [x1, #0x18]
100ed9794:     	mov	x0, x23
100ed9798:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100ed979c:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed97a0:     	add	x8, x8, #0xe60
100ed97a4:     	str	x0, [x8]
100ed97a8:     	tbnz	x0, #0x3f, 0x100ed97c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xcb4>
100ed97ac:     	add	x8, x26, x0, lsl #4
100ed97b0:     	ldr	x1, [x8, #0x8]
100ed97b4:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed97b8:     	ldr	x28, [x28, #0x388]
100ed97bc:     	cbnz	x1, 0x100ed9730 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xc24>
100ed97c0:     	sub	x0, x29, #0x88
100ed97c4:     	add	x2, sp, #0x40
100ed97c8:     	add	x3, sp, #0x60
100ed97cc:     	sub	x4, x29, #0x80
100ed97d0:     	mov	x1, x27
100ed97d4:     	bl	0x1024c621c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate.cold.2>
100ed97d8:     	tbnz	w0, #0x0, 0x100ed9c38 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x112c>
100ed97dc:     	ldr	x1, [sp, #0x40]
100ed97e0:     	b	0x100ed9730 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xc24>
100ed97e4:     	ldr	x8, [x27]
100ed97e8:     	add	x8, x8, #0x1
100ed97ec:     	str	x8, [x27]
100ed97f0:     	ldr	x8, [x24]
100ed97f4:     	subs	x8, x8, #0x1
100ed97f8:     	str	x8, [x24]
100ed97fc:     	b.ne	0x100ed9810 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xd04>
100ed9800:     	ldr	x8, [x24, #0x8]
100ed9804:     	ldr	x8, [x8, #0x30]
100ed9808:     	mov	x0, x24
100ed980c:     	blr	x8
100ed9810:     	ldr	x8, [x23]
100ed9814:     	add	x8, x8, #0x1
100ed9818:     	str	x8, [x23]
100ed981c:     	mov	x26, x23
100ed9820:     	mov	x24, x27
100ed9824:     	cbz	x25, 0x100ed9858 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xd4c>
100ed9828:     	ldr	x8, [x25]
100ed982c:     	mov	x26, x23
100ed9830:     	mov	x24, x27
100ed9834:     	subs	x8, x8, #0x1
100ed9838:     	str	x8, [x25]
100ed983c:     	b.ne	0x100ed9858 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xd4c>
100ed9840:     	ldr	x8, [x25, #0x8]
100ed9844:     	ldr	x8, [x8, #0x30]
100ed9848:     	mov	x0, x25
100ed984c:     	blr	x8
100ed9850:     	mov	x26, x23
100ed9854:     	mov	x24, x27
100ed9858:     	ldr	x25, [x20, #0x10]
100ed985c:     	ldr	x8, [x25, #0x28]
100ed9860:     	add	x8, x8, #0x160
100ed9864:     	ldar	w8, [x8]
100ed9868:     	cbnz	w8, 0x100ed9878 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xd6c>
100ed986c:     	add	x8, x25, #0x78
100ed9870:     	ldar	w8, [x8]
100ed9874:     	cbz	w8, 0x100ed9888 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xd7c>
100ed9878:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100ed987c:     	tbz	w0, #0x1f, 0x100ed9888 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xd7c>
100ed9880:     	ldur	x8, [x20, #0x60]
100ed9884:     	cbnz	x8, 0x100ed9c58 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x114c>
100ed9888:     	add	x8, x25, #0x68
100ed988c:     	ldar	w8, [x8]
100ed9890:     	cbz	w8, 0x100ed98a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xd94>
100ed9894:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100ed9898:     	mov	x0, x20
100ed989c:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100ed98a0:     	ldr	x1, [x20, #0x90]
100ed98a4:     	cbz	x1, 0x100ed948c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x980>
100ed98a8:     	b	0x100ed9e78 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x136c>
100ed98ac:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed98b0:     	ldr	x1, [x8, #0xff0]
100ed98b4:     	bl	0x100ed1254 <_GET_STRING_DICT_VALUE>
100ed98b8:     	mov	x1, x0
100ed98bc:     	b	0x100ed98f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xde4>
100ed98c0:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed98c4:     	add	x8, x8, #0xe60
100ed98c8:     	ldr	x1, [x8, #0x190]
100ed98cc:     	ldr	x2, [x1, #0x18]
100ed98d0:     	mov	x0, x27
100ed98d4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100ed98d8:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed98dc:     	add	x8, x8, #0xe60
100ed98e0:     	str	x0, [x8]
100ed98e4:     	tbnz	x0, #0x3f, 0x100ed98f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xde8>
100ed98e8:     	add	x8, x28, x0, lsl #4
100ed98ec:     	ldr	x1, [x8, #0x8]
100ed98f0:     	cbnz	x1, 0x100ed959c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xa90>
100ed98f4:     	sub	x0, x29, #0x88
100ed98f8:     	add	x3, sp, #0x40
100ed98fc:     	add	x4, sp, #0x60
100ed9900:     	sub	x5, x29, #0x80
100ed9904:     	mov	x1, x26
100ed9908:     	mov	x2, x23
100ed990c:     	bl	0x1024c6154 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate.cold.1>
100ed9910:     	tbnz	w0, #0x0, 0x100ed9c38 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x112c>
100ed9914:     	ldr	x1, [sp, #0x40]
100ed9918:     	b	0x100ed959c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xa90>
100ed991c:     	mov	x27, #0x0               ; =0
100ed9920:     	mov	x23, #0x0               ; =0
100ed9924:     	mov	x25, x26
100ed9928:     	mov	x26, #0x0               ; =0
100ed992c:     	ldr	q0, [x20, #0x60]
100ed9930:     	str	q0, [sp, #0x80]
100ed9934:     	ldr	x8, [x20, #0x70]
100ed9938:     	str	x8, [sp, #0x90]
100ed993c:     	stp	xzr, xzr, [x20, #0x68]
100ed9940:     	stur	xzr, [x20, #0x60]
100ed9944:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed9948:     	ldr	x24, [x24, #0x388]
100ed994c:     	mov	w28, #0x6b              ; =107
100ed9950:     	b	0x100ed8c94 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x188>
100ed9954:     	str	xzr, [x20, #0x90]
100ed9958:     	mov	x0, x20
100ed995c:     	bl	0x100ed51c0 <_SET_CURRENT_EXCEPTION_TYPE0>
100ed9960:     	ldr	x8, [x20, #0x60]
100ed9964:     	b	0x100ed916c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x660>
100ed9968:     	mov	x23, x28
100ed996c:     	mov	x0, x20
100ed9970:     	bl	0x100ed42ec <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100ed9974:     	tbz	w0, #0x0, 0x100ed9a18 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xf0c>
100ed9978:     	cbz	x26, 0x100ed999c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xe90>
100ed997c:     	ldr	x8, [x26]
100ed9980:     	subs	x8, x8, #0x1
100ed9984:     	str	x8, [x26]
100ed9988:     	b.ne	0x100ed999c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xe90>
100ed998c:     	ldr	x8, [x26, #0x8]
100ed9990:     	ldr	x8, [x8, #0x30]
100ed9994:     	mov	x0, x26
100ed9998:     	blr	x8
100ed999c:     	ldr	x8, [x22]
100ed99a0:     	subs	x8, x8, #0x1
100ed99a4:     	str	x8, [x22]
100ed99a8:     	b.ne	0x100ed99bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xeb0>
100ed99ac:     	ldr	x8, [x22, #0x8]
100ed99b0:     	ldr	x8, [x8, #0x30]
100ed99b4:     	mov	x0, x22
100ed99b8:     	blr	x8
100ed99bc:     	cbz	x24, 0x100ed9ae0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xfd4>
100ed99c0:     	mov	x0, x24
100ed99c4:     	bl	0x100ed2020 <_CHECK_IF_TRUE>
100ed99c8:     	cmp	w0, #0x1
100ed99cc:     	b.eq	0x100ed9b38 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x102c>
100ed99d0:     	cmn	w0, #0x1
100ed99d4:     	b.eq	0x100ed99f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xeec>
100ed99d8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ed99dc:     	add	x8, x8, #0xf78
100ed99e0:     	ldr	x2, [x8, #0x10]
100ed99e4:     	mov	x0, x20
100ed99e8:     	ldr	x1, [sp, #0x38]
100ed99ec:     	bl	0x100ed9e90 <_LOOKUP_SUBSCRIPT_CONST>
100ed99f0:     	mov	x22, x0
100ed99f4:     	cbnz	x0, 0x100ed9b48 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x103c>
100ed99f8:     	mov	x27, #0x0               ; =0
100ed99fc:     	b	0x100ed9c18 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x110c>
100ed9a00:     	mov	x23, x28
100ed9a04:     	b	0x100ed9a50 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xf44>
100ed9a08:     	mov	x26, x27
100ed9a0c:     	mov	x0, x20
100ed9a10:     	bl	0x100ed42ec <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100ed9a14:     	tbnz	w0, #0x0, 0x100ed9978 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xe6c>
100ed9a18:     	ldr	q0, [x20, #0x60]
100ed9a1c:     	str	q0, [sp, #0x80]
100ed9a20:     	ldr	x8, [x20, #0x70]
100ed9a24:     	stp	xzr, xzr, [x20, #0x68]
100ed9a28:     	stur	xzr, [x20, #0x60]
100ed9a2c:     	stur	x8, [x29, #-0x70]
100ed9a30:     	ldr	q0, [sp, #0x80]
100ed9a34:     	stur	q0, [x29, #-0x80]
100ed9a38:     	stp	xzr, xzr, [sp, #0x88]
100ed9a3c:     	str	xzr, [sp, #0x80]
100ed9a40:     	mov	w28, #0x6b              ; =107
100ed9a44:     	cbnz	x26, 0x100ed9a88 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xf7c>
100ed9a48:     	b	0x100ed9aa8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xf9c>
100ed9a4c:     	mov	x27, x26
100ed9a50:     	ldr	q0, [x20, #0x60]
100ed9a54:     	str	q0, [sp, #0x80]
100ed9a58:     	ldr	x8, [x20, #0x70]
100ed9a5c:     	str	x8, [sp, #0x90]
100ed9a60:     	stp	xzr, xzr, [x20, #0x68]
100ed9a64:     	stur	xzr, [x20, #0x60]
100ed9a68:     	mov	w28, #0x6c              ; =108
100ed9a6c:     	ldr	q0, [sp, #0x80]
100ed9a70:     	stur	q0, [x29, #-0x80]
100ed9a74:     	ldr	x8, [sp, #0x90]
100ed9a78:     	stur	x8, [x29, #-0x70]
100ed9a7c:     	stp	xzr, xzr, [sp, #0x88]
100ed9a80:     	str	xzr, [sp, #0x80]
100ed9a84:     	mov	x26, x27
100ed9a88:     	ldr	x8, [x26]
100ed9a8c:     	subs	x8, x8, #0x1
100ed9a90:     	str	x8, [x26]
100ed9a94:     	b.ne	0x100ed9aa8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xf9c>
100ed9a98:     	ldr	x8, [x26, #0x8]
100ed9a9c:     	ldr	x8, [x8, #0x30]
100ed9aa0:     	mov	x0, x26
100ed9aa4:     	blr	x8
100ed9aa8:     	ldr	x8, [x22]
100ed9aac:     	subs	x8, x8, #0x1
100ed9ab0:     	str	x8, [x22]
100ed9ab4:     	b.ne	0x100ed9ac8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xfbc>
100ed9ab8:     	ldr	x8, [x22, #0x8]
100ed9abc:     	ldr	x8, [x8, #0x30]
100ed9ac0:     	mov	x0, x22
100ed9ac4:     	blr	x8
100ed9ac8:     	mov	x27, #0x0               ; =0
100ed9acc:     	ldur	q0, [x29, #-0x80]
100ed9ad0:     	str	q0, [sp, #0x80]
100ed9ad4:     	ldur	x8, [x29, #-0x70]
100ed9ad8:     	str	x8, [sp, #0x90]
100ed9adc:     	b	0x100ed8c94 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x188>
100ed9ae0:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed9ae4:     	ldr	x2, [x8, #0xff8]
100ed9ae8:     	add	x1, sp, #0x80
100ed9aec:     	mov	x0, x20
100ed9af0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100ed9af4:     	ldr	x8, [sp, #0x80]
100ed9af8:     	cmp	x8, x28
100ed9afc:     	b.eq	0x100ed9b1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x1010>
100ed9b00:     	cbz	x8, 0x100ed9b1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x1010>
100ed9b04:     	add	x8, sp, #0x80
100ed9b08:     	add	x1, sp, #0x80
100ed9b0c:     	orr	x2, x8, #0x8
100ed9b10:     	add	x3, x8, #0x10
100ed9b14:     	mov	x0, x20
100ed9b18:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100ed9b1c:     	ldr	x1, [sp, #0x88]
100ed9b20:     	ldr	x0, [x20, #0x140]
100ed9b24:     	bl	0x100ed4404 <_CHAIN_EXCEPTION>
100ed9b28:     	mov	x27, #0x0               ; =0
100ed9b2c:     	mov	x24, #0x0               ; =0
100ed9b30:     	mov	w28, #0x72              ; =114
100ed9b34:     	b	0x100ed8c94 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x188>
100ed9b38:     	ldr	x8, [x24]
100ed9b3c:     	add	x8, x8, #0x1
100ed9b40:     	str	x8, [x24]
100ed9b44:     	mov	x22, x24
100ed9b48:     	mov	x0, x20
100ed9b4c:     	mov	x1, x22
100ed9b50:     	mov	x2, #0x0                ; =0
100ed9b54:     	bl	0x10240eedc <_TO_DICT>
100ed9b58:     	mov	x27, x0
100ed9b5c:     	ldr	x8, [x22]
100ed9b60:     	subs	x8, x8, #0x1
100ed9b64:     	str	x8, [x22]
100ed9b68:     	b.ne	0x100ed9b7c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x1070>
100ed9b6c:     	ldr	x8, [x22, #0x8]
100ed9b70:     	ldr	x8, [x8, #0x30]
100ed9b74:     	mov	x0, x22
100ed9b78:     	blr	x8
100ed9b7c:     	cbz	x27, 0x100ed9c18 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x110c>
100ed9b80:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed9b84:     	ldr	x8, [x8, #0x380]
100ed9b88:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed9b8c:     	ldr	x22, [x22, #0x388]
100ed9b90:     	cmp	x24, x22
100ed9b94:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed9b98:     	ldr	x9, [x9, #0x3a0]
100ed9b9c:     	csel	x2, x8, x9, eq
100ed9ba0:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100ed9ba4:     	ldr	x1, [x8, #0x8]
100ed9ba8:     	mov	x0, x27
100ed9bac:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100ed9bb0:     	cmp	x24, x22
100ed9bb4:     	b.eq	0x100ed9c98 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x118c>
100ed9bb8:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed9bbc:     	ldr	x0, [x8, #0xeb8]
100ed9bc0:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ed9bc4:     	cbz	x25, 0x100ed9d24 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x1218>
100ed9bc8:     	mov	x1, x0
100ed9bcc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ed9bd0:     	add	x8, x8, #0xf78
100ed9bd4:     	ldr	x8, [x8, #0x28]
100ed9bd8:     	mov	w9, #0x74               ; =116
100ed9bdc:     	str	w9, [x21, #0x28]
100ed9be0:     	stp	x8, x25, [x29, #-0x80]
100ed9be4:     	sub	x2, x29, #0x80
100ed9be8:     	mov	x0, x20
100ed9bec:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100ed9bf0:     	mov	x28, x0
100ed9bf4:     	cbnz	x0, 0x100ed9cb0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x11a4>
100ed9bf8:     	ldr	q0, [x20, #0x60]
100ed9bfc:     	str	q0, [sp, #0x80]
100ed9c00:     	ldr	x8, [x20, #0x70]
100ed9c04:     	str	x8, [sp, #0x90]
100ed9c08:     	stp	xzr, xzr, [x20, #0x68]
100ed9c0c:     	stur	xzr, [x20, #0x60]
100ed9c10:     	mov	w28, #0x74              ; =116
100ed9c14:     	b	0x100ed8c94 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x188>
100ed9c18:     	ldr	q0, [x20, #0x60]
100ed9c1c:     	str	q0, [sp, #0x80]
100ed9c20:     	ldr	x8, [x20, #0x70]
100ed9c24:     	str	x8, [sp, #0x90]
100ed9c28:     	stp	xzr, xzr, [x20, #0x68]
100ed9c2c:     	stur	xzr, [x20, #0x60]
100ed9c30:     	mov	w28, #0x72              ; =114
100ed9c34:     	b	0x100ed8c94 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x188>
100ed9c38:     	ldr	x27, [sp, #0x60]
100ed9c3c:     	ldur	x23, [x29, #-0x80]
100ed9c40:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ed9c44:     	ldr	x2, [x8, #0xff0]
100ed9c48:     	add	x1, sp, #0x80
100ed9c4c:     	mov	x0, x20
100ed9c50:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ed9c54:     	b	0x100ed9a68 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xf5c>
100ed9c58:     	mov	x25, x26
100ed9c5c:     	str	x8, [sp, #0x80]
100ed9c60:     	ldur	q0, [x20, #0x68]
100ed9c64:     	stur	q0, [sp, #0x88]
100ed9c68:     	stp	xzr, xzr, [x20, #0x60]
100ed9c6c:     	stur	xzr, [x20, #0x70]
100ed9c70:     	mov	w28, #0x6b              ; =107
100ed9c74:     	b	0x100ed9a6c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xf60>
100ed9c78:     	ldr	q0, [x20, #0x60]
100ed9c7c:     	str	q0, [sp, #0x80]
100ed9c80:     	ldr	x8, [x20, #0x70]
100ed9c84:     	str	x8, [sp, #0x90]
100ed9c88:     	stp	xzr, xzr, [x20, #0x68]
100ed9c8c:     	stur	xzr, [x20, #0x60]
100ed9c90:     	mov	w28, #0x6f              ; =111
100ed9c94:     	b	0x100ed9a6c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xf60>
100ed9c98:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ed9c9c:     	add	x8, x8, #0xf78
100ed9ca0:     	ldr	x28, [x8, #0x28]
100ed9ca4:     	ldr	x8, [x28]
100ed9ca8:     	add	x8, x8, #0x1
100ed9cac:     	str	x8, [x28]
100ed9cb0:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100ed9cb4:     	ldr	x1, [x8, #0x10]
100ed9cb8:     	mov	x0, x27
100ed9cbc:     	mov	x2, x28
100ed9cc0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100ed9cc4:     	ldr	x8, [x28]
100ed9cc8:     	subs	x8, x8, #0x1
100ed9ccc:     	str	x8, [x28]
100ed9cd0:     	b.ne	0x100ed9ce4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x11d8>
100ed9cd4:     	ldr	x8, [x28, #0x8]
100ed9cd8:     	ldr	x8, [x8, #0x30]
100ed9cdc:     	mov	x0, x28
100ed9ce0:     	blr	x8
100ed9ce4:     	ldr	x0, [x20, #0x38]
100ed9ce8:     	bl	0x100ed1408 <_popFrameStack>
100ed9cec:     	ldr	x8, [x27]
100ed9cf0:     	add	x8, x8, #0x1
100ed9cf4:     	str	x8, [x27]
100ed9cf8:     	ldr	x9, [sp, #0x38]
100ed9cfc:     	ldr	x8, [x9]
100ed9d00:     	subs	x8, x8, #0x1
100ed9d04:     	str	x8, [x9]
100ed9d08:     	b.eq	0x100ed9d80 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x1274>
100ed9d0c:     	ldr	x8, [x24]
100ed9d10:     	subs	x8, x8, #0x1
100ed9d14:     	str	x8, [x24]
100ed9d18:     	b.eq	0x100ed9da0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x1294>
100ed9d1c:     	cbnz	x25, 0x100ed9db4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x12a8>
100ed9d20:     	b	0x100ed9dd4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x12c8>
100ed9d24:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100ed9d28:     	ldr	x2, [x8]
100ed9d2c:     	add	x1, sp, #0x80
100ed9d30:     	mov	x0, x20
100ed9d34:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100ed9d38:     	ldr	x8, [sp, #0x80]
100ed9d3c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed9d40:     	ldr	x9, [x9, #0x388]
100ed9d44:     	cmp	x8, x9
100ed9d48:     	b.eq	0x100ed9d68 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x125c>
100ed9d4c:     	cbz	x8, 0x100ed9d68 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x125c>
100ed9d50:     	add	x8, sp, #0x80
100ed9d54:     	add	x1, sp, #0x80
100ed9d58:     	orr	x2, x8, #0x8
100ed9d5c:     	add	x3, x8, #0x10
100ed9d60:     	mov	x0, x20
100ed9d64:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100ed9d68:     	ldr	x1, [sp, #0x88]
100ed9d6c:     	ldr	x0, [x20, #0x140]
100ed9d70:     	bl	0x100ed4404 <_CHAIN_EXCEPTION>
100ed9d74:     	mov	x25, #0x0               ; =0
100ed9d78:     	mov	w28, #0x74              ; =116
100ed9d7c:     	b	0x100ed8c94 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x188>
100ed9d80:     	ldr	x0, [sp, #0x38]
100ed9d84:     	ldr	x8, [x0, #0x8]
100ed9d88:     	ldr	x8, [x8, #0x30]
100ed9d8c:     	blr	x8
100ed9d90:     	ldr	x8, [x24]
100ed9d94:     	subs	x8, x8, #0x1
100ed9d98:     	str	x8, [x24]
100ed9d9c:     	b.ne	0x100ed9d1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x1210>
100ed9da0:     	ldr	x8, [x24, #0x8]
100ed9da4:     	ldr	x8, [x8, #0x30]
100ed9da8:     	mov	x0, x24
100ed9dac:     	blr	x8
100ed9db0:     	cbz	x25, 0x100ed9dd4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x12c8>
100ed9db4:     	ldr	x8, [x25]
100ed9db8:     	subs	x8, x8, #0x1
100ed9dbc:     	str	x8, [x25]
100ed9dc0:     	b.ne	0x100ed9dd4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x12c8>
100ed9dc4:     	ldr	x8, [x25, #0x8]
100ed9dc8:     	ldr	x8, [x8, #0x30]
100ed9dcc:     	mov	x0, x25
100ed9dd0:     	blr	x8
100ed9dd4:     	cbz	x26, 0x100ed9df8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x12ec>
100ed9dd8:     	ldr	x8, [x26]
100ed9ddc:     	subs	x8, x8, #0x1
100ed9de0:     	str	x8, [x26]
100ed9de4:     	b.ne	0x100ed9df8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x12ec>
100ed9de8:     	ldr	x8, [x26, #0x8]
100ed9dec:     	ldr	x8, [x8, #0x30]
100ed9df0:     	mov	x0, x26
100ed9df4:     	blr	x8
100ed9df8:     	cbz	x23, 0x100ed9e1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x1310>
100ed9dfc:     	ldr	x8, [x23]
100ed9e00:     	subs	x8, x8, #0x1
100ed9e04:     	str	x8, [x23]
100ed9e08:     	b.ne	0x100ed9e1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x1310>
100ed9e0c:     	ldr	x8, [x23, #0x8]
100ed9e10:     	ldr	x8, [x8, #0x30]
100ed9e14:     	mov	x0, x23
100ed9e18:     	blr	x8
100ed9e1c:     	ldr	x8, [x27]
100ed9e20:     	subs	x8, x8, #0x1
100ed9e24:     	str	x8, [x27]
100ed9e28:     	b.ne	0x100ed8f40 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x434>
100ed9e2c:     	ldr	x8, [x27, #0x8]
100ed9e30:     	ldr	x8, [x8, #0x30]
100ed9e34:     	mov	x0, x27
100ed9e38:     	blr	x8
100ed9e3c:     	b	0x100ed8f40 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x434>
100ed9e40:     	mov	x23, x28
100ed9e44:     	b	0x100ed9e4c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x1340>
100ed9e48:     	mov	x26, x27
100ed9e4c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100ed9e50:     	add	x0, x0, #0x9c7
100ed9e54:     	mov	x1, x22
100ed9e58:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100ed9e5c:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ed9e60:     	ldr	x28, [x28, #0x388]
100ed9e64:     	mov	x0, x20
100ed9e68:     	bl	0x100ed42ec <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100ed9e6c:     	tbnz	w0, #0x0, 0x100ed9978 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xe6c>
100ed9e70:     	b	0x100ed9a18 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0xf0c>
100ed9e74:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100ed9e78:     	mov	x25, x26
100ed9e7c:     	str	xzr, [x20, #0x90]
100ed9e80:     	mov	x0, x20
100ed9e84:     	bl	0x100ed51c0 <_SET_CURRENT_EXCEPTION_TYPE0>
100ed9e88:     	ldr	x8, [x20, #0x60]
100ed9e8c:     	b	0x100ed9c5c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate+0x1150>

0000000100eda124 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness>:
100eda124:     	sub	sp, sp, #0x1a0
100eda128:     	stp	x28, x27, [sp, #0x140]
100eda12c:     	stp	x26, x25, [sp, #0x150]
100eda130:     	stp	x24, x23, [sp, #0x160]
100eda134:     	stp	x22, x21, [sp, #0x170]
100eda138:     	stp	x20, x19, [sp, #0x180]
100eda13c:     	stp	x29, x30, [sp, #0x190]
100eda140:     	add	x29, sp, #0x190
100eda144:     	mov	x21, x0
100eda148:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100eda14c:     	ldr	x8, [x8, #0x10]
100eda150:     	ldr	x8, [x8]
100eda154:     	stur	x8, [x29, #-0x60]
100eda158:     	ldp	x25, x19, [x2]
100eda15c:     	stp	xzr, xzr, [x29, #-0xc0]
100eda160:     	stur	xzr, [x29, #-0xb0]
100eda164:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100eda168:     	ldr	x23, [x8, #0xe68]
100eda16c:     	cbz	x23, 0x100eda1ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x88>
100eda170:     	ldr	x8, [x23]
100eda174:     	cmp	x8, #0x2
100eda178:     	b.lt	0x100eda188 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x64>
100eda17c:     	sub	x8, x8, #0x1
100eda180:     	str	x8, [x23]
100eda184:     	b	0x100eda1ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x88>
100eda188:     	ldr	x9, [x23, #0x10]
100eda18c:     	cbz	x9, 0x100eda1d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xb0>
100eda190:     	subs	x8, x8, #0x1
100eda194:     	str	x8, [x23]
100eda198:     	b.ne	0x100eda1ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x88>
100eda19c:     	ldr	x8, [x23, #0x8]
100eda1a0:     	ldr	x8, [x8, #0x30]
100eda1a4:     	mov	x0, x23
100eda1a8:     	blr	x8
100eda1ac:     	adrp	x20, 0x102626000 <__MergedGlobals.72+0x140>
100eda1b0:     	add	x20, x20, #0xde0
100eda1b4:     	ldr	x1, [x20]
100eda1b8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100eda1bc:     	ldr	x2, [x8, #0xe70]
100eda1c0:     	mov	x0, x21
100eda1c4:     	mov	w3, #0x40               ; =64
100eda1c8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100eda1cc:     	mov	x23, x0
100eda1d0:     	str	x0, [x20, #0x88]
100eda1d4:     	ldr	x9, [x21, #0x38]
100eda1d8:     	add	x10, x23, #0x58
100eda1dc:     	ldr	x8, [x9, #0x8]
100eda1e0:     	str	x8, [x23, #0x88]
100eda1e4:     	str	x10, [x9, #0x8]
100eda1e8:     	cbz	x8, 0x100eda234 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x110>
100eda1ec:     	ldrb	w9, [x8, #0x45]
100eda1f0:     	cmp	w9, #0x1
100eda1f4:     	b.eq	0x100eda214 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xf0>
100eda1f8:     	ldr	x9, [x8, #0x38]
100eda1fc:     	ldr	x10, [x8, #0x20]
100eda200:     	ldrsw	x11, [x10, #0xa8]
100eda204:     	add	x10, x10, x11, lsl #1
100eda208:     	add	x10, x10, #0xb8
100eda20c:     	cmp	x9, x10
100eda210:     	b.lo	0x100eda234 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x110>
100eda214:     	ldr	x9, [x23, #0x80]
100eda218:     	cbz	x9, 0x100eda234 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x110>
100eda21c:     	ldr	x8, [x8, #0x28]
100eda220:     	str	x8, [x9, #0x10]
100eda224:     	cbz	x8, 0x100eda234 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x110>
100eda228:     	ldr	x9, [x8]
100eda22c:     	add	x9, x9, #0x1
100eda230:     	str	x9, [x8]
100eda234:     	str	wzr, [x23, #0x40]
100eda238:     	ldr	x8, [x23]
100eda23c:     	add	x8, x8, #0x1
100eda240:     	str	x8, [x23]
100eda244:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100eda248:     	ldr	x2, [x8, #0x18]
100eda24c:     	mov	x0, x21
100eda250:     	mov	x1, x19
100eda254:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100eda258:     	cbz	x0, 0x100eda364 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x240>
100eda25c:     	mov	x20, x0
100eda260:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100eda264:     	ldr	x2, [x8, #0x20]
100eda268:     	mov	x0, x21
100eda26c:     	mov	x1, x19
100eda270:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100eda274:     	cbz	x0, 0x100eda378 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x254>
100eda278:     	mov	x24, x0
100eda27c:     	mov	w8, #0x7a               ; =122
100eda280:     	str	w8, [x23, #0x28]
100eda284:     	stp	x25, x0, [x29, #-0x80]
100eda288:     	sub	x2, x29, #0x80
100eda28c:     	mov	x0, x21
100eda290:     	mov	x1, x20
100eda294:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100eda298:     	mov	x22, x0
100eda29c:     	ldr	x8, [x20]
100eda2a0:     	subs	x8, x8, #0x1
100eda2a4:     	str	x8, [x20]
100eda2a8:     	b.eq	0x100eda3c4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x2a0>
100eda2ac:     	ldr	x8, [x24]
100eda2b0:     	subs	x8, x8, #0x1
100eda2b4:     	str	x8, [x24]
100eda2b8:     	b.eq	0x100eda3e4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x2c0>
100eda2bc:     	cbz	x22, 0x100eda3f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x2d4>
100eda2c0:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100eda2c4:     	ldr	x2, [x8, #0x28]
100eda2c8:     	mov	x0, x21
100eda2cc:     	mov	x1, x22
100eda2d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100eda2d4:     	cbz	x0, 0x100eda318 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1f4>
100eda2d8:     	mov	x20, x0
100eda2dc:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100eda2e0:     	ldr	x2, [x8, #0x30]
100eda2e4:     	mov	x0, x21
100eda2e8:     	mov	x1, x20
100eda2ec:     	bl	0x100ed45a0 <_LOOKUP_SUBSCRIPT>
100eda2f0:     	mov	x24, x0
100eda2f4:     	ldr	x8, [x20]
100eda2f8:     	subs	x8, x8, #0x1
100eda2fc:     	str	x8, [x20]
100eda300:     	b.ne	0x100eda314 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1f0>
100eda304:     	ldr	x8, [x20, #0x8]
100eda308:     	ldr	x8, [x8, #0x30]
100eda30c:     	mov	x0, x20
100eda310:     	blr	x8
100eda314:     	cbnz	x24, 0x100edaa9c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x978>
100eda318:     	mov	x8, x21
100eda31c:     	ldr	x11, [x8, #0x60]!
100eda320:     	ldp	x9, x10, [x21, #0x68]
100eda324:     	stp	x11, x9, [x29, #-0xc0]
100eda328:     	stur	x10, [x29, #-0xb0]
100eda32c:     	stp	xzr, xzr, [x8, #0x8]
100eda330:     	str	xzr, [x8]
100eda334:     	stur	x10, [x29, #-0x90]
100eda338:     	ldur	q0, [x29, #-0xc0]
100eda33c:     	stur	q0, [x29, #-0xa0]
100eda340:     	mov	x27, #0x0               ; =0
100eda344:     	mov	x26, #0x0               ; =0
100eda348:     	stp	xzr, xzr, [sp, #0x60]
100eda34c:     	ldur	q0, [x29, #-0xa0]
100eda350:     	stur	q0, [x29, #-0xc0]
100eda354:     	ldur	x8, [x29, #-0x90]
100eda358:     	stur	x8, [x29, #-0xb0]
100eda35c:     	mov	w1, #0x7b               ; =123
100eda360:     	b	0x100eda420 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x2fc>
100eda364:     	mov	x27, #0x0               ; =0
100eda368:     	mov	x26, #0x0               ; =0
100eda36c:     	stp	xzr, xzr, [sp, #0x60]
100eda370:     	mov	x22, #0x0               ; =0
100eda374:     	b	0x100eda404 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x2e0>
100eda378:     	ldr	q0, [x21, #0x60]
100eda37c:     	stur	q0, [x29, #-0xc0]
100eda380:     	ldr	x8, [x21, #0x70]
100eda384:     	stur	x8, [x29, #-0xb0]
100eda388:     	stp	xzr, xzr, [x21, #0x68]
100eda38c:     	str	xzr, [x21, #0x60]
100eda390:     	ldr	x8, [x20]
100eda394:     	subs	x8, x8, #0x1
100eda398:     	str	x8, [x20]
100eda39c:     	b.ne	0x100eda3b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x28c>
100eda3a0:     	ldr	x8, [x20, #0x8]
100eda3a4:     	ldr	x8, [x8, #0x30]
100eda3a8:     	mov	x0, x20
100eda3ac:     	blr	x8
100eda3b0:     	mov	x27, #0x0               ; =0
100eda3b4:     	mov	x26, #0x0               ; =0
100eda3b8:     	stp	xzr, xzr, [sp, #0x60]
100eda3bc:     	mov	x22, #0x0               ; =0
100eda3c0:     	b	0x100eda41c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x2f8>
100eda3c4:     	ldr	x8, [x20, #0x8]
100eda3c8:     	ldr	x8, [x8, #0x30]
100eda3cc:     	mov	x0, x20
100eda3d0:     	blr	x8
100eda3d4:     	ldr	x8, [x24]
100eda3d8:     	subs	x8, x8, #0x1
100eda3dc:     	str	x8, [x24]
100eda3e0:     	b.ne	0x100eda2bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x198>
100eda3e4:     	ldr	x8, [x24, #0x8]
100eda3e8:     	ldr	x8, [x8, #0x30]
100eda3ec:     	mov	x0, x24
100eda3f0:     	blr	x8
100eda3f4:     	cbnz	x22, 0x100eda2c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x19c>
100eda3f8:     	mov	x27, #0x0               ; =0
100eda3fc:     	mov	x26, #0x0               ; =0
100eda400:     	stp	xzr, xzr, [sp, #0x60]
100eda404:     	ldr	q0, [x21, #0x60]
100eda408:     	stur	q0, [x29, #-0xc0]
100eda40c:     	ldr	x8, [x21, #0x70]
100eda410:     	stur	x8, [x29, #-0xb0]
100eda414:     	stp	xzr, xzr, [x21, #0x68]
100eda418:     	str	xzr, [x21, #0x60]
100eda41c:     	mov	w1, #0x7a               ; =122
100eda420:     	ldur	q0, [x29, #-0xc0]
100eda424:     	str	q0, [sp, #0xb0]
100eda428:     	ldur	x8, [x29, #-0xb0]
100eda42c:     	str	x8, [sp, #0xc0]
100eda430:     	stp	xzr, xzr, [x29, #-0xb8]
100eda434:     	stur	xzr, [x29, #-0xc0]
100eda438:     	ldr	x20, [x21, #0x140]
100eda43c:     	cbz	x20, 0x100eda44c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x328>
100eda440:     	ldr	x8, [x20]
100eda444:     	add	x8, x8, #0x1
100eda448:     	str	x8, [x20]
100eda44c:     	ldr	x24, [sp, #0xc0]
100eda450:     	mov	x0, x23
100eda454:     	bl	0x102443930 <_MAKE_TRACEBACK>
100eda458:     	cbz	x24, 0x100eda46c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x348>
100eda45c:     	str	x24, [x0, #0x10]
100eda460:     	ldr	x8, [x24]
100eda464:     	add	x8, x8, #0x1
100eda468:     	str	x8, [x24]
100eda46c:     	ldr	x8, [sp, #0xc0]
100eda470:     	cbz	x8, 0x100eda49c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x378>
100eda474:     	ldr	x9, [x8]
100eda478:     	subs	x9, x9, #0x1
100eda47c:     	str	x9, [x8]
100eda480:     	b.ne	0x100eda49c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x378>
100eda484:     	ldr	x9, [x8, #0x8]
100eda488:     	ldr	x9, [x9, #0x30]
100eda48c:     	mov	x24, x0
100eda490:     	mov	x0, x8
100eda494:     	blr	x9
100eda498:     	mov	x0, x24
100eda49c:     	str	x0, [sp, #0xc0]
100eda4a0:     	add	x1, sp, #0xb0
100eda4a4:     	mov	x0, x21
100eda4a8:     	bl	0x100ed1c88 <_PUBLISH_CURRENT_EXCEPTION>
100eda4ac:     	ldr	x8, [x21, #0x140]
100eda4b0:     	ldr	x1, [x8, #0x8]
100eda4b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100eda4b8:     	ldr	x8, [x8, #0xe0]
100eda4bc:     	ldr	x2, [x8]
100eda4c0:     	mov	x0, x21
100eda4c4:     	bl	0x100ed1dc8 <_EXCEPTION_MATCH_BOOL>
100eda4c8:     	cbz	w0, 0x100eda518 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x3f4>
100eda4cc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100eda4d0:     	add	x8, x8, #0xf78
100eda4d4:     	ldr	x28, [x8, #0x28]
100eda4d8:     	ldr	x8, [x28]
100eda4dc:     	add	x8, x8, #0x1
100eda4e0:     	str	x8, [x28]
100eda4e4:     	ldr	x0, [x21, #0x140]
100eda4e8:     	str	x20, [x21, #0x140]
100eda4ec:     	cbz	x0, 0x100eda5d8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x4b4>
100eda4f0:     	ldr	x8, [x0]
100eda4f4:     	subs	x8, x8, #0x1
100eda4f8:     	str	x8, [x0]
100eda4fc:     	ldr	x23, [sp, #0x68]
100eda500:     	b.ne	0x100eda510 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x3ec>
100eda504:     	ldr	x8, [x0, #0x8]
100eda508:     	ldr	x8, [x8, #0x30]
100eda50c:     	blr	x8
100eda510:     	mov	x20, #0x0               ; =0
100eda514:     	b	0x100eda5e0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x4bc>
100eda518:     	sub	x1, x29, #0xc0
100eda51c:     	mov	x0, x21
100eda520:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100eda524:     	tbz	w0, #0x0, 0x100edb040 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xf1c>
100eda528:     	mov	w24, #0x0               ; =0
100eda52c:     	ldur	x8, [x29, #-0xb0]
100eda530:     	cbz	x8, 0x100eda548 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x424>
100eda534:     	ldr	x9, [x8, #0x18]
100eda538:     	cmp	x9, x23
100eda53c:     	b.ne	0x100eda548 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x424>
100eda540:     	ldr	w8, [x8, #0x24]
100eda544:     	str	w8, [x23, #0x28]
100eda548:     	str	x25, [sp, #0x58]
100eda54c:     	ldur	q0, [x29, #-0xc0]
100eda550:     	str	q0, [sp, #0x90]
100eda554:     	ldur	x8, [x29, #-0xb0]
100eda558:     	str	x8, [sp, #0xa0]
100eda55c:     	stp	xzr, xzr, [x29, #-0xb8]
100eda560:     	stur	xzr, [x29, #-0xc0]
100eda564:     	ldr	x0, [x21, #0x140]
100eda568:     	str	x20, [x21, #0x140]
100eda56c:     	cbz	x0, 0x100eda58c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x468>
100eda570:     	ldr	x8, [x0]
100eda574:     	subs	x8, x8, #0x1
100eda578:     	str	x8, [x0]
100eda57c:     	b.ne	0x100eda58c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x468>
100eda580:     	ldr	x8, [x0, #0x8]
100eda584:     	ldr	x8, [x8, #0x30]
100eda588:     	blr	x8
100eda58c:     	mov	x28, #0x0               ; =0
100eda590:     	ldr	q0, [sp, #0x90]
100eda594:     	stur	q0, [x29, #-0xc0]
100eda598:     	ldr	x25, [sp, #0xa0]
100eda59c:     	stur	x25, [x29, #-0xb0]
100eda5a0:     	cbz	x25, 0x100eda770 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x64c>
100eda5a4:     	ldr	x8, [x25, #0x18]
100eda5a8:     	cmp	x8, x23
100eda5ac:     	b.eq	0x100eda7b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x68c>
100eda5b0:     	mov	x0, x23
100eda5b4:     	mov	x1, x24
100eda5b8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100eda5bc:     	str	x25, [x0, #0x10]
100eda5c0:     	ldr	x8, [x25]
100eda5c4:     	add	x8, x8, #0x1
100eda5c8:     	str	x8, [x25]
100eda5cc:     	ldur	x8, [x29, #-0xb0]
100eda5d0:     	cbnz	x8, 0x100eda784 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x660>
100eda5d4:     	b	0x100eda7ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x688>
100eda5d8:     	mov	x20, #0x0               ; =0
100eda5dc:     	ldr	x23, [sp, #0x68]
100eda5e0:     	ldr	x8, [x21, #0x38]
100eda5e4:     	ldr	x9, [x8, #0x8]
100eda5e8:     	ldp	x21, x9, [x9, #0x28]
100eda5ec:     	str	x9, [x8, #0x8]
100eda5f0:     	mov	w8, #-0x1               ; =-1
100eda5f4:     	str	w8, [x21, #0x40]
100eda5f8:     	ldr	x0, [x21, #0x10]
100eda5fc:     	cbz	x0, 0x100eda614 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x4f0>
100eda600:     	str	xzr, [x21, #0x10]
100eda604:     	ldr	x8, [x0]
100eda608:     	subs	x8, x8, #0x1
100eda60c:     	str	x8, [x0]
100eda610:     	b.eq	0x100eda714 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x5f0>
100eda614:     	ldr	x8, [x21]
100eda618:     	subs	x8, x8, #0x1
100eda61c:     	str	x8, [x21]
100eda620:     	b.ne	0x100eda634 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x510>
100eda624:     	ldr	x8, [x21, #0x8]
100eda628:     	ldr	x8, [x8, #0x30]
100eda62c:     	mov	x0, x21
100eda630:     	blr	x8
100eda634:     	str	xzr, [x21, #0x88]
100eda638:     	cbz	x22, 0x100eda65c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x538>
100eda63c:     	ldr	x8, [x22]
100eda640:     	subs	x8, x8, #0x1
100eda644:     	str	x8, [x22]
100eda648:     	b.ne	0x100eda65c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x538>
100eda64c:     	ldr	x8, [x22, #0x8]
100eda650:     	ldr	x8, [x8, #0x30]
100eda654:     	mov	x0, x22
100eda658:     	blr	x8
100eda65c:     	ldr	x0, [sp, #0x60]
100eda660:     	cbz	x0, 0x100eda680 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x55c>
100eda664:     	ldr	x8, [x0]
100eda668:     	subs	x8, x8, #0x1
100eda66c:     	str	x8, [x0]
100eda670:     	b.ne	0x100eda680 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x55c>
100eda674:     	ldr	x8, [x0, #0x8]
100eda678:     	ldr	x8, [x8, #0x30]
100eda67c:     	blr	x8
100eda680:     	cbz	x23, 0x100eda6a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x580>
100eda684:     	ldr	x8, [x23]
100eda688:     	subs	x8, x8, #0x1
100eda68c:     	str	x8, [x23]
100eda690:     	b.ne	0x100eda6a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x580>
100eda694:     	ldr	x8, [x23, #0x8]
100eda698:     	ldr	x8, [x8, #0x30]
100eda69c:     	mov	x0, x23
100eda6a0:     	blr	x8
100eda6a4:     	cbz	x26, 0x100eda6c8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x5a4>
100eda6a8:     	ldr	x8, [x26]
100eda6ac:     	subs	x8, x8, #0x1
100eda6b0:     	str	x8, [x26]
100eda6b4:     	b.ne	0x100eda6c8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x5a4>
100eda6b8:     	ldr	x8, [x26, #0x8]
100eda6bc:     	ldr	x8, [x8, #0x30]
100eda6c0:     	mov	x0, x26
100eda6c4:     	blr	x8
100eda6c8:     	cbz	x27, 0x100eda6dc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x5b8>
100eda6cc:     	ldr	x8, [x27]
100eda6d0:     	subs	x8, x8, #0x1
100eda6d4:     	str	x8, [x27]
100eda6d8:     	b.eq	0x100eda734 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x610>
100eda6dc:     	cbz	x20, 0x100eda6f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x5cc>
100eda6e0:     	ldr	x8, [x20]
100eda6e4:     	subs	x8, x8, #0x1
100eda6e8:     	str	x8, [x20]
100eda6ec:     	b.eq	0x100eda74c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x628>
100eda6f0:     	ldr	x8, [x25]
100eda6f4:     	subs	x8, x8, #0x1
100eda6f8:     	str	x8, [x25]
100eda6fc:     	b.ne	0x100eda9e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x8c4>
100eda700:     	ldr	x8, [x25, #0x8]
100eda704:     	ldr	x8, [x8, #0x30]
100eda708:     	mov	x0, x25
100eda70c:     	blr	x8
100eda710:     	b	0x100eda9e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x8c4>
100eda714:     	ldr	x8, [x0, #0x8]
100eda718:     	ldr	x8, [x8, #0x30]
100eda71c:     	blr	x8
100eda720:     	ldr	x8, [x21]
100eda724:     	subs	x8, x8, #0x1
100eda728:     	str	x8, [x21]
100eda72c:     	b.ne	0x100eda634 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x510>
100eda730:     	b	0x100eda624 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x500>
100eda734:     	ldr	x8, [x27, #0x8]
100eda738:     	ldr	x8, [x8, #0x30]
100eda73c:     	mov	x0, x27
100eda740:     	blr	x8
100eda744:     	cbnz	x20, 0x100eda6e0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x5bc>
100eda748:     	b	0x100eda6f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x5cc>
100eda74c:     	ldr	x8, [x20, #0x8]
100eda750:     	ldr	x8, [x8, #0x30]
100eda754:     	mov	x0, x20
100eda758:     	blr	x8
100eda75c:     	ldr	x8, [x25]
100eda760:     	subs	x8, x8, #0x1
100eda764:     	str	x8, [x25]
100eda768:     	b.ne	0x100eda9e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x8c4>
100eda76c:     	b	0x100eda700 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x5dc>
100eda770:     	mov	x0, x23
100eda774:     	mov	x1, x24
100eda778:     	bl	0x102443930 <_MAKE_TRACEBACK>
100eda77c:     	ldur	x8, [x29, #-0xb0]
100eda780:     	cbz	x8, 0x100eda7ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x688>
100eda784:     	ldr	x9, [x8]
100eda788:     	subs	x9, x9, #0x1
100eda78c:     	str	x9, [x8]
100eda790:     	b.ne	0x100eda7ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x688>
100eda794:     	ldr	x9, [x8, #0x8]
100eda798:     	ldr	x9, [x9, #0x30]
100eda79c:     	mov	x20, x0
100eda7a0:     	mov	x0, x8
100eda7a4:     	blr	x9
100eda7a8:     	mov	x0, x20
100eda7ac:     	stur	x0, [x29, #-0xb0]
100eda7b0:     	stp	x27, x28, [sp, #0x30]
100eda7b4:     	ldp	x8, x9, [sp, #0x60]
100eda7b8:     	stp	x9, x26, [sp, #0x20]
100eda7bc:     	stp	x22, x8, [sp, #0x10]
100eda7c0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100eda7c4:     	add	x1, x1, #0xbd2
100eda7c8:     	ldr	x24, [sp, #0x58]
100eda7cc:     	stp	x24, x19, [sp]
100eda7d0:     	mov	x0, x23
100eda7d4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100eda7d8:     	adrp	x20, 0x102626000 <__MergedGlobals.72+0x140>
100eda7dc:     	ldr	x0, [x20, #0xe68]
100eda7e0:     	cmp	x23, x0
100eda7e4:     	b.ne	0x100eda808 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x6e4>
100eda7e8:     	ldr	x8, [x0]
100eda7ec:     	subs	x8, x8, #0x1
100eda7f0:     	str	x8, [x0]
100eda7f4:     	b.ne	0x100eda804 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x6e0>
100eda7f8:     	ldr	x8, [x0, #0x8]
100eda7fc:     	ldr	x8, [x8, #0x30]
100eda800:     	blr	x8
100eda804:     	str	xzr, [x20, #0xe68]
100eda808:     	ldr	x8, [x21, #0x38]
100eda80c:     	ldr	x9, [x8, #0x8]
100eda810:     	ldp	x20, x9, [x9, #0x28]
100eda814:     	str	x9, [x8, #0x8]
100eda818:     	mov	w8, #-0x1               ; =-1
100eda81c:     	str	w8, [x20, #0x40]
100eda820:     	ldr	x0, [x20, #0x10]
100eda824:     	cbz	x0, 0x100eda83c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x718>
100eda828:     	str	xzr, [x20, #0x10]
100eda82c:     	ldr	x8, [x0]
100eda830:     	subs	x8, x8, #0x1
100eda834:     	str	x8, [x0]
100eda838:     	b.eq	0x100edaa78 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x954>
100eda83c:     	ldr	x8, [x20]
100eda840:     	subs	x8, x8, #0x1
100eda844:     	str	x8, [x20]
100eda848:     	ldr	x23, [sp, #0x68]
100eda84c:     	b.ne	0x100eda860 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x73c>
100eda850:     	ldr	x8, [x20, #0x8]
100eda854:     	ldr	x8, [x8, #0x30]
100eda858:     	mov	x0, x20
100eda85c:     	blr	x8
100eda860:     	str	xzr, [x20, #0x88]
100eda864:     	ldur	q0, [x29, #-0xc0]
100eda868:     	str	q0, [sp, #0x70]
100eda86c:     	ldur	x8, [x29, #-0xb0]
100eda870:     	str	x8, [sp, #0x80]
100eda874:     	stp	xzr, xzr, [x29, #-0xc0]
100eda878:     	stur	xzr, [x29, #-0xb0]
100eda87c:     	cbz	x22, 0x100eda8a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x77c>
100eda880:     	ldr	x8, [x22]
100eda884:     	subs	x8, x8, #0x1
100eda888:     	str	x8, [x22]
100eda88c:     	b.ne	0x100eda8a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x77c>
100eda890:     	ldr	x8, [x22, #0x8]
100eda894:     	ldr	x8, [x8, #0x30]
100eda898:     	mov	x0, x22
100eda89c:     	blr	x8
100eda8a0:     	ldr	x0, [sp, #0x60]
100eda8a4:     	cbz	x0, 0x100eda8c4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x7a0>
100eda8a8:     	ldr	x8, [x0]
100eda8ac:     	subs	x8, x8, #0x1
100eda8b0:     	str	x8, [x0]
100eda8b4:     	b.ne	0x100eda8c4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x7a0>
100eda8b8:     	ldr	x8, [x0, #0x8]
100eda8bc:     	ldr	x8, [x8, #0x30]
100eda8c0:     	blr	x8
100eda8c4:     	cbz	x23, 0x100eda8e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x7c4>
100eda8c8:     	ldr	x8, [x23]
100eda8cc:     	subs	x8, x8, #0x1
100eda8d0:     	str	x8, [x23]
100eda8d4:     	b.ne	0x100eda8e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x7c4>
100eda8d8:     	ldr	x8, [x23, #0x8]
100eda8dc:     	ldr	x8, [x8, #0x30]
100eda8e0:     	mov	x0, x23
100eda8e4:     	blr	x8
100eda8e8:     	cbz	x26, 0x100eda90c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x7e8>
100eda8ec:     	ldr	x8, [x26]
100eda8f0:     	subs	x8, x8, #0x1
100eda8f4:     	str	x8, [x26]
100eda8f8:     	b.ne	0x100eda90c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x7e8>
100eda8fc:     	ldr	x8, [x26, #0x8]
100eda900:     	ldr	x8, [x8, #0x30]
100eda904:     	mov	x0, x26
100eda908:     	blr	x8
100eda90c:     	cbz	x27, 0x100eda930 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x80c>
100eda910:     	ldr	x8, [x27]
100eda914:     	subs	x8, x8, #0x1
100eda918:     	str	x8, [x27]
100eda91c:     	b.ne	0x100eda930 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x80c>
100eda920:     	ldr	x8, [x27, #0x8]
100eda924:     	ldr	x8, [x8, #0x30]
100eda928:     	mov	x0, x27
100eda92c:     	blr	x8
100eda930:     	cbz	x28, 0x100eda954 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x830>
100eda934:     	ldr	x8, [x28]
100eda938:     	subs	x8, x8, #0x1
100eda93c:     	str	x8, [x28]
100eda940:     	b.ne	0x100eda954 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x830>
100eda944:     	ldr	x8, [x28, #0x8]
100eda948:     	ldr	x8, [x8, #0x30]
100eda94c:     	mov	x0, x28
100eda950:     	blr	x8
100eda954:     	ldr	q0, [sp, #0x70]
100eda958:     	stur	q0, [x29, #-0xc0]
100eda95c:     	ldr	x8, [sp, #0x80]
100eda960:     	stur	x8, [x29, #-0xb0]
100eda964:     	ldr	x8, [x24]
100eda968:     	subs	x8, x8, #0x1
100eda96c:     	str	x8, [x24]
100eda970:     	b.eq	0x100edaa44 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x920>
100eda974:     	ldr	x8, [x19]
100eda978:     	subs	x8, x8, #0x1
100eda97c:     	str	x8, [x19]
100eda980:     	b.eq	0x100edaa64 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x940>
100eda984:     	ldur	x8, [x29, #-0xb0]
100eda988:     	ldp	x0, x20, [x21, #0x60]
100eda98c:     	ldr	x19, [x21, #0x70]
100eda990:     	ldur	q0, [x29, #-0xc0]
100eda994:     	str	q0, [x21, #0x60]
100eda998:     	str	x8, [x21, #0x70]
100eda99c:     	cbz	x0, 0x100eda9bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x898>
100eda9a0:     	ldr	x8, [x0]
100eda9a4:     	subs	x8, x8, #0x1
100eda9a8:     	str	x8, [x0]
100eda9ac:     	b.ne	0x100eda9bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x898>
100eda9b0:     	ldr	x8, [x0, #0x8]
100eda9b4:     	ldr	x8, [x8, #0x30]
100eda9b8:     	blr	x8
100eda9bc:     	cbz	x20, 0x100eda9e0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x8bc>
100eda9c0:     	ldr	x8, [x20]
100eda9c4:     	subs	x8, x8, #0x1
100eda9c8:     	str	x8, [x20]
100eda9cc:     	b.ne	0x100eda9e0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x8bc>
100eda9d0:     	ldr	x8, [x20, #0x8]
100eda9d4:     	ldr	x8, [x8, #0x30]
100eda9d8:     	mov	x0, x20
100eda9dc:     	blr	x8
100eda9e0:     	mov	x28, #0x0               ; =0
100eda9e4:     	cbz	x19, 0x100edaa08 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x8e4>
100eda9e8:     	ldr	x8, [x19]
100eda9ec:     	subs	x8, x8, #0x1
100eda9f0:     	str	x8, [x19]
100eda9f4:     	b.ne	0x100edaa08 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x8e4>
100eda9f8:     	ldr	x8, [x19, #0x8]
100eda9fc:     	ldr	x8, [x8, #0x30]
100edaa00:     	mov	x0, x19
100edaa04:     	blr	x8
100edaa08:     	ldur	x8, [x29, #-0x60]
100edaa0c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edaa10:     	ldr	x9, [x9, #0x10]
100edaa14:     	ldr	x9, [x9]
100edaa18:     	cmp	x9, x8
100edaa1c:     	b.ne	0x100edb480 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x135c>
100edaa20:     	mov	x0, x28
100edaa24:     	ldp	x29, x30, [sp, #0x190]
100edaa28:     	ldp	x20, x19, [sp, #0x180]
100edaa2c:     	ldp	x22, x21, [sp, #0x170]
100edaa30:     	ldp	x24, x23, [sp, #0x160]
100edaa34:     	ldp	x26, x25, [sp, #0x150]
100edaa38:     	ldp	x28, x27, [sp, #0x140]
100edaa3c:     	add	sp, sp, #0x1a0
100edaa40:     	ret
100edaa44:     	ldr	x8, [x24, #0x8]
100edaa48:     	ldr	x8, [x8, #0x30]
100edaa4c:     	mov	x0, x24
100edaa50:     	blr	x8
100edaa54:     	ldr	x8, [x19]
100edaa58:     	subs	x8, x8, #0x1
100edaa5c:     	str	x8, [x19]
100edaa60:     	b.ne	0x100eda984 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x860>
100edaa64:     	ldr	x8, [x19, #0x8]
100edaa68:     	ldr	x8, [x8, #0x30]
100edaa6c:     	mov	x0, x19
100edaa70:     	blr	x8
100edaa74:     	b	0x100eda984 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x860>
100edaa78:     	ldr	x8, [x0, #0x8]
100edaa7c:     	ldr	x8, [x8, #0x30]
100edaa80:     	blr	x8
100edaa84:     	ldr	x8, [x20]
100edaa88:     	subs	x8, x8, #0x1
100edaa8c:     	str	x8, [x20]
100edaa90:     	ldr	x23, [sp, #0x68]
100edaa94:     	b.ne	0x100eda860 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x73c>
100edaa98:     	b	0x100eda850 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x72c>
100edaa9c:     	mov	x0, x24
100edaaa0:     	bl	0x1024c5c48 <_MAKE_UNPACK_ITERATOR>
100edaaa4:     	mov	x20, x0
100edaaa8:     	ldr	x8, [x24]
100edaaac:     	subs	x8, x8, #0x1
100edaab0:     	str	x8, [x24]
100edaab4:     	b.ne	0x100edaac8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x9a4>
100edaab8:     	ldr	x8, [x24, #0x8]
100edaabc:     	ldr	x8, [x8, #0x30]
100edaac0:     	mov	x0, x24
100edaac4:     	blr	x8
100edaac8:     	cbz	x20, 0x100eda318 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1f4>
100edaacc:     	ldr	x8, [x20, #0x8]
100edaad0:     	ldr	x8, [x8, #0xe0]
100edaad4:     	mov	x0, x20
100edaad8:     	blr	x8
100edaadc:     	str	x0, [sp, #0x60]
100edaae0:     	cbz	x0, 0x100edb34c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1228>
100edaae4:     	ldr	x8, [x20, #0x8]
100edaae8:     	ldr	x8, [x8, #0xe0]
100edaaec:     	mov	x0, x20
100edaaf0:     	blr	x8
100edaaf4:     	str	x0, [sp, #0x68]
100edaaf8:     	sub	x1, x29, #0xc0
100edaafc:     	cbz	x0, 0x100edb360 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x123c>
100edab00:     	mov	x0, x21
100edab04:     	mov	x2, x20
100edab08:     	bl	0x100edb57c <_UNPACK_ITERATOR_CHECK>
100edab0c:     	tbz	w0, #0x0, 0x100edb374 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1250>
100edab10:     	ldr	x8, [x20]
100edab14:     	subs	x8, x8, #0x1
100edab18:     	str	x8, [x20]
100edab1c:     	b.eq	0x100edac04 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xae0>
100edab20:     	ldr	x8, [sp, #0x60]
100edab24:     	ldr	x8, [x8]
100edab28:     	cbz	x8, 0x100edac20 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xafc>
100edab2c:     	ldr	x8, [sp, #0x68]
100edab30:     	ldr	x8, [x8]
100edab34:     	cbz	x8, 0x100edac3c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xb18>
100edab38:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100edab3c:     	ldr	x20, [x8, #0xeb8]
100edab40:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100edab44:     	add	x8, x8, #0x390
100edab48:     	ldr	x24, [x8]
100edab4c:     	ldr	x2, [x20, #0x18]
100edab50:     	cmn	x2, #0x1
100edab54:     	b.ne	0x100edab70 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xa4c>
100edab58:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edab5c:     	ldr	x8, [x8, #0x2c0]
100edab60:     	ldr	x8, [x8, #0x78]
100edab64:     	mov	x0, x20
100edab68:     	blr	x8
100edab6c:     	mov	x2, x0
100edab70:     	ldr	x8, [x24, #0x20]
100edab74:     	ldrb	w8, [x8, #0xa]
100edab78:     	cbz	w8, 0x100edb410 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x12ec>
100edab7c:     	sub	x3, x29, #0x80
100edab80:     	mov	x0, x24
100edab84:     	mov	x1, x20
100edab88:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100edab8c:     	ldur	x8, [x29, #-0x80]
100edab90:     	cbz	x8, 0x100edb428 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1304>
100edab94:     	ldr	x1, [x8]
100edab98:     	cbz	x1, 0x100edb428 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1304>
100edab9c:     	mov	w8, #0x7c               ; =124
100edaba0:     	str	w8, [x23, #0x28]
100edaba4:     	ldp	x9, x8, [sp, #0x60]
100edaba8:     	stp	x9, x8, [x29, #-0x80]
100edabac:     	sub	x2, x29, #0x80
100edabb0:     	mov	x0, x21
100edabb4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100edabb8:     	mov	x26, x0
100edabbc:     	cbz	x0, 0x100edac50 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xb2c>
100edabc0:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edabc4:     	ldr	x1, [x8, #0x38]
100edabc8:     	mov	x0, x26
100edabcc:     	bl	0x1025882c4 <_RICH_COMPARE_GT_NBOOL_OBJECT_LONG>
100edabd0:     	cmp	w0, #0x1
100edabd4:     	b.eq	0x100edac74 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xb50>
100edabd8:     	cmn	w0, #0x1
100edabdc:     	b.ne	0x100edaf98 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xe74>
100edabe0:     	mov	x27, #0x0               ; =0
100edabe4:     	ldr	q0, [x21, #0x60]
100edabe8:     	stur	q0, [x29, #-0xc0]
100edabec:     	ldr	x8, [x21, #0x70]
100edabf0:     	stur	x8, [x29, #-0xb0]
100edabf4:     	stp	xzr, xzr, [x21, #0x68]
100edabf8:     	str	xzr, [x21, #0x60]
100edabfc:     	mov	w1, #0x7d               ; =125
100edac00:     	b	0x100eda420 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x2fc>
100edac04:     	ldr	x8, [x20, #0x8]
100edac08:     	ldr	x8, [x8, #0x30]
100edac0c:     	mov	x0, x20
100edac10:     	blr	x8
100edac14:     	ldr	x8, [sp, #0x60]
100edac18:     	ldr	x8, [x8]
100edac1c:     	cbnz	x8, 0x100edab2c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xa08>
100edac20:     	ldr	x0, [sp, #0x60]
100edac24:     	ldr	x8, [x0, #0x8]
100edac28:     	ldr	x8, [x8, #0x30]
100edac2c:     	blr	x8
100edac30:     	ldr	x8, [sp, #0x68]
100edac34:     	ldr	x8, [x8]
100edac38:     	cbnz	x8, 0x100edab38 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xa14>
100edac3c:     	ldr	x0, [sp, #0x68]
100edac40:     	ldr	x8, [x0, #0x8]
100edac44:     	ldr	x8, [x8, #0x30]
100edac48:     	blr	x8
100edac4c:     	b	0x100edab38 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xa14>
100edac50:     	mov	x27, #0x0               ; =0
100edac54:     	ldr	q0, [x21, #0x60]
100edac58:     	stur	q0, [x29, #-0xc0]
100edac5c:     	ldr	x8, [x21, #0x70]
100edac60:     	stur	x8, [x29, #-0xb0]
100edac64:     	stp	xzr, xzr, [x21, #0x68]
100edac68:     	str	xzr, [x21, #0x60]
100edac6c:     	mov	w1, #0x7c               ; =124
100edac70:     	b	0x100eda420 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x2fc>
100edac74:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edac78:     	ldr	x24, [x8, #0x40]
100edac7c:     	mov	x0, x26
100edac80:     	bl	0x1024104d0 <_TO_FLOAT>
100edac84:     	cbz	x0, 0x100edb01c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xef8>
100edac88:     	mov	x20, x0
100edac8c:     	mov	x0, x24
100edac90:     	mov	x1, x20
100edac94:     	bl	0x10242beb4 <_BINARY_OPERATION_TRUEDIV_OBJECT_FLOAT_OBJECT>
100edac98:     	mov	x27, x0
100edac9c:     	ldr	x8, [x20]
100edaca0:     	subs	x8, x8, #0x1
100edaca4:     	str	x8, [x20]
100edaca8:     	b.ne	0x100edacbc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xb98>
100edacac:     	ldr	x8, [x20, #0x8]
100edacb0:     	ldr	x8, [x8, #0x30]
100edacb4:     	mov	x0, x20
100edacb8:     	blr	x8
100edacbc:     	cbz	x27, 0x100edb020 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xefc>
100edacc0:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edacc4:     	ldr	x2, [x8, #0x48]
100edacc8:     	mov	x0, x21
100edaccc:     	mov	x1, x19
100edacd0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100edacd4:     	cbz	x0, 0x100edb22c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1108>
100edacd8:     	mov	x28, x0
100edacdc:     	str	x25, [sp, #0x58]
100edace0:     	adrp	x20, 0x102626000 <__MergedGlobals.72+0x140>
100edace4:     	add	x20, x20, #0xeb8
100edace8:     	ldr	x0, [x20]
100edacec:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100edacf0:     	str	x0, [sp, #0x50]
100edacf4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100edacf8:     	add	x8, x8, #0xf78
100edacfc:     	ldr	x25, [x8, #0x18]
100edad00:     	ldr	x0, [x20, #0x198]
100edad04:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100edad08:     	mov	x20, x0
100edad0c:     	ldr	x0, [sp, #0x68]
100edad10:     	mov	x1, x27
100edad14:     	bl	0x102428a4c <_BINARY_OPERATION_MULT_OBJECT_OBJECT_OBJECT>
100edad18:     	cbz	x0, 0x100edb080 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xf5c>
100edad1c:     	mov	x24, x0
100edad20:     	mov	w8, #0x82               ; =130
100edad24:     	str	w8, [x23, #0x28]
100edad28:     	mov	x0, x21
100edad2c:     	mov	x1, x20
100edad30:     	mov	x2, x24
100edad34:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100edad38:     	mov	x20, x0
100edad3c:     	ldr	x8, [x24]
100edad40:     	subs	x8, x8, #0x1
100edad44:     	str	x8, [x24]
100edad48:     	b.ne	0x100edad5c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xc38>
100edad4c:     	ldr	x8, [x24, #0x8]
100edad50:     	ldr	x8, [x8, #0x30]
100edad54:     	mov	x0, x24
100edad58:     	blr	x8
100edad5c:     	cbz	x20, 0x100edb080 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xf5c>
100edad60:     	mov	x0, x20
100edad64:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100edad68:     	mov	x24, x0
100edad6c:     	ldr	x8, [x20]
100edad70:     	subs	x8, x8, #0x1
100edad74:     	str	x8, [x20]
100edad78:     	b.ne	0x100edad8c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xc68>
100edad7c:     	ldr	x8, [x20, #0x8]
100edad80:     	ldr	x8, [x8, #0x30]
100edad84:     	mov	x0, x20
100edad88:     	blr	x8
100edad8c:     	cbz	x24, 0x100edb080 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xf5c>
100edad90:     	mov	w8, #0x82               ; =130
100edad94:     	str	w8, [x23, #0x28]
100edad98:     	stp	x25, x24, [x29, #-0x80]
100edad9c:     	sub	x2, x29, #0x80
100edada0:     	mov	x0, x21
100edada4:     	ldr	x1, [sp, #0x50]
100edada8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100edadac:     	mov	x20, x0
100edadb0:     	ldr	x8, [x24]
100edadb4:     	subs	x8, x8, #0x1
100edadb8:     	str	x8, [x24]
100edadbc:     	b.ne	0x100edadd0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xcac>
100edadc0:     	ldr	x8, [x24, #0x8]
100edadc4:     	ldr	x8, [x8, #0x30]
100edadc8:     	mov	x0, x24
100edadcc:     	blr	x8
100edadd0:     	cbz	x20, 0x100edb080 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xf5c>
100edadd4:     	mov	x0, x21
100edadd8:     	mov	w1, #0x2                ; =2
100edaddc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100edade0:     	str	x0, [sp, #0x50]
100edade4:     	str	x20, [x0, #0x18]
100edade8:     	adrp	x20, 0x102626000 <__MergedGlobals.72+0x140>
100edadec:     	add	x20, x20, #0xeb8
100edadf0:     	ldr	x0, [x20]
100edadf4:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100edadf8:     	str	x0, [sp, #0x48]
100edadfc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100edae00:     	add	x8, x8, #0xf78
100edae04:     	ldr	x25, [x8, #0x18]
100edae08:     	ldr	x0, [x20, #0x198]
100edae0c:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100edae10:     	mov	x20, x0
100edae14:     	ldr	x0, [sp, #0x60]
100edae18:     	mov	x1, x27
100edae1c:     	bl	0x102428a4c <_BINARY_OPERATION_MULT_OBJECT_OBJECT_OBJECT>
100edae20:     	cbz	x0, 0x100edb2e0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x11bc>
100edae24:     	mov	x24, x0
100edae28:     	mov	w8, #0x83               ; =131
100edae2c:     	str	w8, [x23, #0x28]
100edae30:     	mov	x0, x21
100edae34:     	mov	x1, x20
100edae38:     	mov	x2, x24
100edae3c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100edae40:     	mov	x20, x0
100edae44:     	ldr	x8, [x24]
100edae48:     	subs	x8, x8, #0x1
100edae4c:     	str	x8, [x24]
100edae50:     	b.ne	0x100edae64 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xd40>
100edae54:     	ldr	x8, [x24, #0x8]
100edae58:     	ldr	x8, [x8, #0x30]
100edae5c:     	mov	x0, x24
100edae60:     	blr	x8
100edae64:     	cbz	x20, 0x100edb2e0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x11bc>
100edae68:     	mov	x0, x20
100edae6c:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100edae70:     	mov	x24, x0
100edae74:     	ldr	x8, [x20]
100edae78:     	subs	x8, x8, #0x1
100edae7c:     	str	x8, [x20]
100edae80:     	b.ne	0x100edae94 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xd70>
100edae84:     	ldr	x8, [x20, #0x8]
100edae88:     	ldr	x8, [x8, #0x30]
100edae8c:     	mov	x0, x20
100edae90:     	blr	x8
100edae94:     	cbz	x24, 0x100edb2e0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x11bc>
100edae98:     	mov	w8, #0x83               ; =131
100edae9c:     	str	w8, [x23, #0x28]
100edaea0:     	stp	x25, x24, [x29, #-0x80]
100edaea4:     	sub	x2, x29, #0x80
100edaea8:     	mov	x0, x21
100edaeac:     	ldr	x1, [sp, #0x48]
100edaeb0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100edaeb4:     	mov	x20, x0
100edaeb8:     	ldr	x8, [x24]
100edaebc:     	subs	x8, x8, #0x1
100edaec0:     	str	x8, [x24]
100edaec4:     	b.ne	0x100edaed8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xdb4>
100edaec8:     	ldr	x8, [x24, #0x8]
100edaecc:     	ldr	x8, [x8, #0x30]
100edaed0:     	mov	x0, x24
100edaed4:     	blr	x8
100edaed8:     	cbz	x20, 0x100edb2e0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x11bc>
100edaedc:     	ldr	x8, [sp, #0x50]
100edaee0:     	str	x20, [x8, #0x20]
100edaee4:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edaee8:     	ldr	x2, [x8, #0x58]
100edaeec:     	mov	x0, x21
100edaef0:     	mov	x1, x19
100edaef4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100edaef8:     	cbz	x0, 0x100edb42c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1308>
100edaefc:     	mov	x20, x0
100edaf00:     	mov	w8, #0x7f               ; =127
100edaf04:     	str	w8, [x23, #0x28]
100edaf08:     	ldr	x8, [sp, #0x50]
100edaf0c:     	stp	x22, x8, [x29, #-0x80]
100edaf10:     	stur	x0, [x29, #-0xa0]
100edaf14:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edaf18:     	ldr	x4, [x8, #0x60]
100edaf1c:     	sub	x2, x29, #0x80
100edaf20:     	sub	x3, x29, #0xa0
100edaf24:     	mov	x0, x21
100edaf28:     	mov	x1, x28
100edaf2c:     	bl	0x10241bfa0 <_CALL_FUNCTION_WITH_ARGS2_KW_SPLIT>
100edaf30:     	mov	x24, x0
100edaf34:     	ldr	x8, [x28]
100edaf38:     	subs	x8, x8, #0x1
100edaf3c:     	str	x8, [x28]
100edaf40:     	b.eq	0x100edb484 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1360>
100edaf44:     	ldr	x9, [sp, #0x50]
100edaf48:     	ldr	x8, [x9]
100edaf4c:     	subs	x8, x8, #0x1
100edaf50:     	str	x8, [x9]
100edaf54:     	b.eq	0x100edb4a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1384>
100edaf58:     	ldr	x8, [x20]
100edaf5c:     	subs	x8, x8, #0x1
100edaf60:     	str	x8, [x20]
100edaf64:     	b.eq	0x100edb4c8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x13a4>
100edaf68:     	cbz	x24, 0x100edb4dc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x13b8>
100edaf6c:     	ldr	x8, [x22]
100edaf70:     	subs	x8, x8, #0x1
100edaf74:     	str	x8, [x22]
100edaf78:     	b.ne	0x100edaf8c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xe68>
100edaf7c:     	ldr	x8, [x22, #0x8]
100edaf80:     	ldr	x8, [x8, #0x30]
100edaf84:     	mov	x0, x22
100edaf88:     	blr	x8
100edaf8c:     	mov	x22, x24
100edaf90:     	ldr	x25, [sp, #0x58]
100edaf94:     	b	0x100edaf9c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xe78>
100edaf98:     	mov	x27, #0x0               ; =0
100edaf9c:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edafa0:     	ldr	x2, [x8, #0x68]
100edafa4:     	mov	x0, x21
100edafa8:     	mov	x1, x19
100edafac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100edafb0:     	cbz	x0, 0x100edb20c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x10e8>
100edafb4:     	mov	x20, x0
100edafb8:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edafbc:     	ldr	x2, [x8, #0x78]
100edafc0:     	mov	x0, x21
100edafc4:     	mov	x1, x19
100edafc8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100edafcc:     	cbz	x0, 0x100edb050 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xf2c>
100edafd0:     	mov	x28, x0
100edafd4:     	mov	w8, #0x87               ; =135
100edafd8:     	str	w8, [x23, #0x28]
100edafdc:     	stp	x22, x0, [x29, #-0x80]
100edafe0:     	sub	x2, x29, #0x80
100edafe4:     	mov	x0, x21
100edafe8:     	mov	x1, x20
100edafec:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100edaff0:     	mov	x24, x0
100edaff4:     	ldr	x8, [x20]
100edaff8:     	subs	x8, x8, #0x1
100edaffc:     	str	x8, [x20]
100edb000:     	b.eq	0x100edb0b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xf8c>
100edb004:     	ldr	x8, [x28]
100edb008:     	subs	x8, x8, #0x1
100edb00c:     	str	x8, [x28]
100edb010:     	b.eq	0x100edb0d0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xfac>
100edb014:     	cbnz	x24, 0x100edb0e4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xfc0>
100edb018:     	b	0x100edb20c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x10e8>
100edb01c:     	mov	x27, #0x0               ; =0
100edb020:     	ldr	q0, [x21, #0x60]
100edb024:     	stur	q0, [x29, #-0xc0]
100edb028:     	ldr	x8, [x21, #0x70]
100edb02c:     	stur	x8, [x29, #-0xb0]
100edb030:     	stp	xzr, xzr, [x21, #0x68]
100edb034:     	str	xzr, [x21, #0x60]
100edb038:     	mov	w1, #0x7e               ; =126
100edb03c:     	b	0x100eda420 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x2fc>
100edb040:     	mov	w24, #0x79              ; =121
100edb044:     	ldur	x8, [x29, #-0xb0]
100edb048:     	cbnz	x8, 0x100eda534 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x410>
100edb04c:     	b	0x100eda548 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x424>
100edb050:     	ldr	q0, [x21, #0x60]
100edb054:     	stur	q0, [x29, #-0xc0]
100edb058:     	ldr	x8, [x21, #0x70]
100edb05c:     	stur	x8, [x29, #-0xb0]
100edb060:     	stp	xzr, xzr, [x21, #0x68]
100edb064:     	str	xzr, [x21, #0x60]
100edb068:     	ldr	x8, [x20]
100edb06c:     	subs	x8, x8, #0x1
100edb070:     	str	x8, [x20]
100edb074:     	b.eq	0x100edb24c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1128>
100edb078:     	mov	w1, #0x87               ; =135
100edb07c:     	b	0x100eda420 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x2fc>
100edb080:     	ldr	q0, [x21, #0x60]
100edb084:     	stur	q0, [x29, #-0xc0]
100edb088:     	ldr	x8, [x21, #0x70]
100edb08c:     	stur	x8, [x29, #-0xb0]
100edb090:     	stp	xzr, xzr, [x21, #0x68]
100edb094:     	str	xzr, [x21, #0x60]
100edb098:     	ldr	x8, [x28]
100edb09c:     	subs	x8, x8, #0x1
100edb0a0:     	str	x8, [x28]
100edb0a4:     	b.eq	0x100edb264 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1140>
100edb0a8:     	mov	w1, #0x82               ; =130
100edb0ac:     	b	0x100edb344 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1220>
100edb0b0:     	ldr	x8, [x20, #0x8]
100edb0b4:     	ldr	x8, [x8, #0x30]
100edb0b8:     	mov	x0, x20
100edb0bc:     	blr	x8
100edb0c0:     	ldr	x8, [x28]
100edb0c4:     	subs	x8, x8, #0x1
100edb0c8:     	str	x8, [x28]
100edb0cc:     	b.ne	0x100edb014 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xef0>
100edb0d0:     	ldr	x8, [x28, #0x8]
100edb0d4:     	ldr	x8, [x8, #0x30]
100edb0d8:     	mov	x0, x28
100edb0dc:     	blr	x8
100edb0e0:     	cbz	x24, 0x100edb20c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x10e8>
100edb0e4:     	mov	w8, #0x87               ; =135
100edb0e8:     	str	w8, [x23, #0x28]
100edb0ec:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edb0f0:     	ldr	x2, [x8, #0x80]
100edb0f4:     	mov	x0, x21
100edb0f8:     	mov	x1, x24
100edb0fc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100edb100:     	mov	x20, x0
100edb104:     	ldr	x8, [x24]
100edb108:     	subs	x8, x8, #0x1
100edb10c:     	str	x8, [x24]
100edb110:     	b.ne	0x100edb124 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1000>
100edb114:     	ldr	x8, [x24, #0x8]
100edb118:     	ldr	x8, [x8, #0x30]
100edb11c:     	mov	x0, x24
100edb120:     	blr	x8
100edb124:     	cbz	x20, 0x100edb20c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x10e8>
100edb128:     	str	x25, [sp, #0x58]
100edb12c:     	mov	x0, x20
100edb130:     	bl	0x1024104d0 <_TO_FLOAT>
100edb134:     	mov	x28, x0
100edb138:     	ldr	x8, [x20]
100edb13c:     	subs	x8, x8, #0x1
100edb140:     	str	x8, [x20]
100edb144:     	b.ne	0x100edb158 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1034>
100edb148:     	ldr	x8, [x20, #0x8]
100edb14c:     	ldr	x8, [x8, #0x30]
100edb150:     	mov	x0, x20
100edb154:     	blr	x8
100edb158:     	cbz	x28, 0x100edb27c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1158>
100edb15c:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100edb160:     	ldr	x0, [x8, #0xeb8]
100edb164:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100edb168:     	mov	x1, x0
100edb16c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100edb170:     	add	x8, x8, #0xf78
100edb174:     	ldr	x8, [x8, #0x28]
100edb178:     	mov	w9, #0x8a               ; =138
100edb17c:     	str	w9, [x23, #0x28]
100edb180:     	stp	x8, x28, [x29, #-0x80]
100edb184:     	sub	x2, x29, #0x80
100edb188:     	mov	x0, x21
100edb18c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100edb190:     	cbz	x0, 0x100edb2c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x119c>
100edb194:     	mov	x20, x0
100edb198:     	ldr	x8, [x28]
100edb19c:     	subs	x8, x8, #0x1
100edb1a0:     	str	x8, [x28]
100edb1a4:     	b.ne	0x100edb1b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1094>
100edb1a8:     	ldr	x8, [x28, #0x8]
100edb1ac:     	ldr	x8, [x8, #0x30]
100edb1b0:     	mov	x0, x28
100edb1b4:     	blr	x8
100edb1b8:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edb1bc:     	ldr	x1, [x8, #0x88]
100edb1c0:     	mov	x0, x20
100edb1c4:     	bl	0x102422cd4 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_FLOAT>
100edb1c8:     	cbz	x0, 0x100edb29c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1178>
100edb1cc:     	mov	x24, x0
100edb1d0:     	mov	x0, x20
100edb1d4:     	mov	x1, x24
100edb1d8:     	bl	0x10242c198 <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_OBJECT>
100edb1dc:     	mov	x28, x0
100edb1e0:     	ldr	x8, [x24]
100edb1e4:     	subs	x8, x8, #0x1
100edb1e8:     	str	x8, [x24]
100edb1ec:     	b.ne	0x100edb200 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x10dc>
100edb1f0:     	ldr	x8, [x24, #0x8]
100edb1f4:     	ldr	x8, [x8, #0x30]
100edb1f8:     	mov	x0, x24
100edb1fc:     	blr	x8
100edb200:     	cbz	x28, 0x100edb29c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1178>
100edb204:     	ldr	x25, [sp, #0x58]
100edb208:     	b	0x100eda5dc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x4b8>
100edb20c:     	ldr	q0, [x21, #0x60]
100edb210:     	stur	q0, [x29, #-0xc0]
100edb214:     	ldr	x8, [x21, #0x70]
100edb218:     	stur	x8, [x29, #-0xb0]
100edb21c:     	stp	xzr, xzr, [x21, #0x68]
100edb220:     	str	xzr, [x21, #0x60]
100edb224:     	mov	w1, #0x87               ; =135
100edb228:     	b	0x100eda420 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x2fc>
100edb22c:     	ldr	q0, [x21, #0x60]
100edb230:     	stur	q0, [x29, #-0xc0]
100edb234:     	ldr	x8, [x21, #0x70]
100edb238:     	stur	x8, [x29, #-0xb0]
100edb23c:     	stp	xzr, xzr, [x21, #0x68]
100edb240:     	str	xzr, [x21, #0x60]
100edb244:     	mov	w1, #0x7f               ; =127
100edb248:     	b	0x100eda420 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x2fc>
100edb24c:     	ldr	x8, [x20, #0x8]
100edb250:     	ldr	x8, [x8, #0x30]
100edb254:     	mov	x0, x20
100edb258:     	blr	x8
100edb25c:     	mov	w1, #0x87               ; =135
100edb260:     	b	0x100eda420 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x2fc>
100edb264:     	ldr	x8, [x28, #0x8]
100edb268:     	ldr	x8, [x8, #0x30]
100edb26c:     	mov	x0, x28
100edb270:     	blr	x8
100edb274:     	mov	w1, #0x82               ; =130
100edb278:     	b	0x100edb344 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1220>
100edb27c:     	ldr	q0, [x21, #0x60]
100edb280:     	stur	q0, [x29, #-0xc0]
100edb284:     	ldr	x8, [x21, #0x70]
100edb288:     	stur	x8, [x29, #-0xb0]
100edb28c:     	stp	xzr, xzr, [x21, #0x68]
100edb290:     	str	xzr, [x21, #0x60]
100edb294:     	mov	w1, #0x87               ; =135
100edb298:     	b	0x100edb344 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1220>
100edb29c:     	ldr	q0, [x21, #0x60]
100edb2a0:     	stur	q0, [x29, #-0xc0]
100edb2a4:     	ldr	x25, [x21, #0x70]
100edb2a8:     	stur	x25, [x29, #-0xb0]
100edb2ac:     	stp	xzr, xzr, [x21, #0x68]
100edb2b0:     	str	xzr, [x21, #0x60]
100edb2b4:     	mov	w24, #0x8b              ; =139
100edb2b8:     	mov	x28, x20
100edb2bc:     	b	0x100eda5a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x47c>
100edb2c0:     	ldr	q0, [x21, #0x60]
100edb2c4:     	stur	q0, [x29, #-0xc0]
100edb2c8:     	ldr	x25, [x21, #0x70]
100edb2cc:     	stur	x25, [x29, #-0xb0]
100edb2d0:     	stp	xzr, xzr, [x21, #0x68]
100edb2d4:     	str	xzr, [x21, #0x60]
100edb2d8:     	mov	w24, #0x8a              ; =138
100edb2dc:     	b	0x100eda5a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x47c>
100edb2e0:     	mov	x8, x21
100edb2e4:     	ldr	x11, [x8, #0x60]!
100edb2e8:     	ldp	x9, x10, [x21, #0x68]
100edb2ec:     	stp	x11, x9, [x29, #-0xc0]
100edb2f0:     	stur	x10, [x29, #-0xb0]
100edb2f4:     	stp	xzr, xzr, [x8, #0x8]
100edb2f8:     	str	xzr, [x8]
100edb2fc:     	ldr	x8, [x28]
100edb300:     	subs	x8, x8, #0x1
100edb304:     	str	x8, [x28]
100edb308:     	b.ne	0x100edb31c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x11f8>
100edb30c:     	ldr	x8, [x28, #0x8]
100edb310:     	ldr	x8, [x8, #0x30]
100edb314:     	mov	x0, x28
100edb318:     	blr	x8
100edb31c:     	ldr	x9, [sp, #0x50]
100edb320:     	ldr	x8, [x9]
100edb324:     	subs	x8, x8, #0x1
100edb328:     	str	x8, [x9]
100edb32c:     	b.ne	0x100edb340 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x121c>
100edb330:     	ldr	x0, [sp, #0x50]
100edb334:     	ldr	x8, [x0, #0x8]
100edb338:     	ldr	x8, [x8, #0x30]
100edb33c:     	blr	x8
100edb340:     	mov	w1, #0x83               ; =131
100edb344:     	ldr	x25, [sp, #0x58]
100edb348:     	b	0x100eda420 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x2fc>
100edb34c:     	sub	x1, x29, #0xc0
100edb350:     	sub	x2, x29, #0x80
100edb354:     	mov	x0, x21
100edb358:     	bl	0x1024c6370 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness.cold.3>
100edb35c:     	b	0x100edb36c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1248>
100edb360:     	sub	x2, x29, #0x80
100edb364:     	mov	x0, x21
100edb368:     	bl	0x1024c62f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness.cold.2>
100edb36c:     	ldur	x8, [x29, #-0x80]
100edb370:     	str	x8, [sp, #0x68]
100edb374:     	ldur	q0, [x29, #-0xc0]
100edb378:     	stur	q0, [x29, #-0x80]
100edb37c:     	ldur	x8, [x29, #-0xb0]
100edb380:     	stur	x8, [x29, #-0x70]
100edb384:     	stp	xzr, xzr, [x29, #-0xb8]
100edb388:     	stur	xzr, [x29, #-0xc0]
100edb38c:     	ldr	x8, [x20]
100edb390:     	subs	x8, x8, #0x1
100edb394:     	str	x8, [x20]
100edb398:     	b.ne	0x100edb3ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1288>
100edb39c:     	ldr	x8, [x20, #0x8]
100edb3a0:     	ldr	x8, [x8, #0x30]
100edb3a4:     	mov	x0, x20
100edb3a8:     	blr	x8
100edb3ac:     	ldur	q0, [x29, #-0x80]
100edb3b0:     	stur	q0, [x29, #-0xa0]
100edb3b4:     	ldur	x8, [x29, #-0x70]
100edb3b8:     	stur	x8, [x29, #-0x90]
100edb3bc:     	stp	xzr, xzr, [x29, #-0xb8]
100edb3c0:     	stur	xzr, [x29, #-0xc0]
100edb3c4:     	ldr	x0, [sp, #0x60]
100edb3c8:     	cbz	x0, 0x100edb3e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x12c4>
100edb3cc:     	ldr	x8, [x0]
100edb3d0:     	subs	x8, x8, #0x1
100edb3d4:     	str	x8, [x0]
100edb3d8:     	b.ne	0x100edb3e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x12c4>
100edb3dc:     	ldr	x8, [x0, #0x8]
100edb3e0:     	ldr	x8, [x8, #0x30]
100edb3e4:     	blr	x8
100edb3e8:     	ldr	x0, [sp, #0x68]
100edb3ec:     	cbz	x0, 0x100eda340 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x21c>
100edb3f0:     	ldr	x8, [x0]
100edb3f4:     	subs	x8, x8, #0x1
100edb3f8:     	str	x8, [x0]
100edb3fc:     	b.ne	0x100eda340 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x21c>
100edb400:     	ldr	x8, [x0, #0x8]
100edb404:     	ldr	x8, [x8, #0x30]
100edb408:     	blr	x8
100edb40c:     	b	0x100eda340 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x21c>
100edb410:     	sub	x3, x29, #0x80
100edb414:     	mov	x0, x24
100edb418:     	mov	x1, x20
100edb41c:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100edb420:     	ldur	x8, [x29, #-0x80]
100edb424:     	cbnz	x8, 0x100edab94 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xa70>
100edb428:     	bl	0x1024c62e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness.cold.1>
100edb42c:     	ldr	q0, [x21, #0x60]
100edb430:     	stur	q0, [x29, #-0xc0]
100edb434:     	ldr	x8, [x21, #0x70]
100edb438:     	stur	x8, [x29, #-0xb0]
100edb43c:     	stp	xzr, xzr, [x21, #0x68]
100edb440:     	str	xzr, [x21, #0x60]
100edb444:     	ldr	x8, [x28]
100edb448:     	subs	x8, x8, #0x1
100edb44c:     	str	x8, [x28]
100edb450:     	b.ne	0x100edb464 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1340>
100edb454:     	ldr	x8, [x28, #0x8]
100edb458:     	ldr	x8, [x8, #0x30]
100edb45c:     	mov	x0, x28
100edb460:     	blr	x8
100edb464:     	ldr	x9, [sp, #0x50]
100edb468:     	ldr	x8, [x9]
100edb46c:     	subs	x8, x8, #0x1
100edb470:     	str	x8, [x9]
100edb474:     	b.eq	0x100edb4fc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x13d8>
100edb478:     	mov	w1, #0x85               ; =133
100edb47c:     	b	0x100edb344 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1220>
100edb480:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100edb484:     	ldr	x8, [x28, #0x8]
100edb488:     	ldr	x8, [x8, #0x30]
100edb48c:     	mov	x0, x28
100edb490:     	blr	x8
100edb494:     	ldr	x9, [sp, #0x50]
100edb498:     	ldr	x8, [x9]
100edb49c:     	subs	x8, x8, #0x1
100edb4a0:     	str	x8, [x9]
100edb4a4:     	b.ne	0x100edaf58 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xe34>
100edb4a8:     	ldr	x0, [sp, #0x50]
100edb4ac:     	ldr	x8, [x0, #0x8]
100edb4b0:     	ldr	x8, [x8, #0x30]
100edb4b4:     	blr	x8
100edb4b8:     	ldr	x8, [x20]
100edb4bc:     	subs	x8, x8, #0x1
100edb4c0:     	str	x8, [x20]
100edb4c4:     	b.ne	0x100edaf68 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xe44>
100edb4c8:     	ldr	x8, [x20, #0x8]
100edb4cc:     	ldr	x8, [x8, #0x30]
100edb4d0:     	mov	x0, x20
100edb4d4:     	blr	x8
100edb4d8:     	cbnz	x24, 0x100edaf6c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0xe48>
100edb4dc:     	ldr	q0, [x21, #0x60]
100edb4e0:     	stur	q0, [x29, #-0xc0]
100edb4e4:     	ldr	x8, [x21, #0x70]
100edb4e8:     	stur	x8, [x29, #-0xb0]
100edb4ec:     	stp	xzr, xzr, [x21, #0x68]
100edb4f0:     	str	xzr, [x21, #0x60]
100edb4f4:     	mov	w1, #0x7f               ; =127
100edb4f8:     	b	0x100edb344 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1220>
100edb4fc:     	ldr	x0, [sp, #0x50]
100edb500:     	ldr	x8, [x0, #0x8]
100edb504:     	ldr	x8, [x8, #0x30]
100edb508:     	blr	x8
100edb50c:     	mov	w1, #0x85               ; =133
100edb510:     	b	0x100edb344 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness+0x1220>

0000000100edb7ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg>:
100edb7ac:     	sub	sp, sp, #0x130
100edb7b0:     	stp	x28, x27, [sp, #0xd0]
100edb7b4:     	stp	x26, x25, [sp, #0xe0]
100edb7b8:     	stp	x24, x23, [sp, #0xf0]
100edb7bc:     	stp	x22, x21, [sp, #0x100]
100edb7c0:     	stp	x20, x19, [sp, #0x110]
100edb7c4:     	stp	x29, x30, [sp, #0x120]
100edb7c8:     	add	x29, sp, #0x120
100edb7cc:     	mov	x22, x0
100edb7d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edb7d4:     	ldr	x8, [x8, #0x10]
100edb7d8:     	ldr	x8, [x8]
100edb7dc:     	stur	x8, [x29, #-0x60]
100edb7e0:     	ldp	x21, x20, [x2]
100edb7e4:     	ldr	x19, [x2, #0x10]
100edb7e8:     	stp	xzr, xzr, [sp, #0x80]
100edb7ec:     	str	xzr, [sp, #0x90]
100edb7f0:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100edb7f4:     	ldr	x24, [x8, #0xe70]
100edb7f8:     	cbz	x24, 0x100edb838 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x8c>
100edb7fc:     	ldr	x8, [x24]
100edb800:     	cmp	x8, #0x2
100edb804:     	b.lt	0x100edb814 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x68>
100edb808:     	sub	x8, x8, #0x1
100edb80c:     	str	x8, [x24]
100edb810:     	b	0x100edb838 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x8c>
100edb814:     	ldr	x9, [x24, #0x10]
100edb818:     	cbz	x9, 0x100edb860 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0xb4>
100edb81c:     	subs	x8, x8, #0x1
100edb820:     	str	x8, [x24]
100edb824:     	b.ne	0x100edb838 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x8c>
100edb828:     	ldr	x8, [x24, #0x8]
100edb82c:     	ldr	x8, [x8, #0x30]
100edb830:     	mov	x0, x24
100edb834:     	blr	x8
100edb838:     	adrp	x23, 0x102626000 <__MergedGlobals.72+0x140>
100edb83c:     	add	x23, x23, #0xdf0
100edb840:     	ldr	x1, [x23]
100edb844:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100edb848:     	ldr	x2, [x8, #0xe70]
100edb84c:     	mov	x0, x22
100edb850:     	mov	w3, #0x38               ; =56
100edb854:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100edb858:     	mov	x24, x0
100edb85c:     	str	x0, [x23, #0x80]
100edb860:     	ldr	x9, [x22, #0x38]
100edb864:     	add	x10, x24, #0x58
100edb868:     	ldr	x8, [x9, #0x8]
100edb86c:     	str	x8, [x24, #0x88]
100edb870:     	str	x10, [x9, #0x8]
100edb874:     	cbz	x8, 0x100edb8c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x114>
100edb878:     	ldrb	w9, [x8, #0x45]
100edb87c:     	cmp	w9, #0x1
100edb880:     	b.eq	0x100edb8a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0xf4>
100edb884:     	ldr	x9, [x8, #0x38]
100edb888:     	ldr	x10, [x8, #0x20]
100edb88c:     	ldrsw	x11, [x10, #0xa8]
100edb890:     	add	x10, x10, x11, lsl #1
100edb894:     	add	x10, x10, #0xb8
100edb898:     	cmp	x9, x10
100edb89c:     	b.lo	0x100edb8c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x114>
100edb8a0:     	ldr	x9, [x24, #0x80]
100edb8a4:     	cbz	x9, 0x100edb8c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x114>
100edb8a8:     	ldr	x8, [x8, #0x28]
100edb8ac:     	str	x8, [x9, #0x10]
100edb8b0:     	cbz	x8, 0x100edb8c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x114>
100edb8b4:     	ldr	x9, [x8]
100edb8b8:     	add	x9, x9, #0x1
100edb8bc:     	str	x9, [x8]
100edb8c0:     	str	wzr, [x24, #0x40]
100edb8c4:     	ldr	x8, [x24]
100edb8c8:     	add	x8, x8, #0x1
100edb8cc:     	str	x8, [x24]
100edb8d0:     	mov	x0, x22
100edb8d4:     	mov	x1, x20
100edb8d8:     	bl	0x10256cb54 <_OS_PATH_ABSPATH>
100edb8dc:     	mov	x25, x0
100edb8e0:     	cbz	x0, 0x100edb964 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x1b8>
100edb8e4:     	mov	x0, x22
100edb8e8:     	mov	x1, x25
100edb8ec:     	bl	0x10256caac <_OS_PATH_DIRNAME>
100edb8f0:     	mov	x23, x0
100edb8f4:     	ldr	x8, [x25]
100edb8f8:     	subs	x8, x8, #0x1
100edb8fc:     	str	x8, [x25]
100edb900:     	b.eq	0x100edb974 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x1c8>
100edb904:     	cbz	x23, 0x100edb988 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x1dc>
100edb908:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edb90c:     	ldr	x8, [x8, #0x3a0]
100edb910:     	cmp	x23, x8
100edb914:     	b.eq	0x100edbd30 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x584>
100edb918:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edb91c:     	ldr	x8, [x8, #0x380]
100edb920:     	cmp	x23, x8
100edb924:     	b.eq	0x100edbe34 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x688>
100edb928:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edb92c:     	ldr	x8, [x8, #0x388]
100edb930:     	cmp	x23, x8
100edb934:     	b.eq	0x100edbe34 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x688>
100edb938:     	ldr	x8, [x23, #0x8]
100edb93c:     	ldr	x9, [x8, #0x60]
100edb940:     	cbz	x9, 0x100edbcec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x540>
100edb944:     	ldr	x9, [x9, #0x48]
100edb948:     	cbz	x9, 0x100edbcec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x540>
100edb94c:     	mov	x0, x23
100edb950:     	blr	x9
100edb954:     	sxtw	x0, w0
100edb958:     	cmp	x0, #0x0
100edb95c:     	b.gt	0x100edbd30 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x584>
100edb960:     	b	0x100edbe04 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x658>
100edb964:     	mov	x23, #0x0               ; =0
100edb968:     	mov	x26, #0x0               ; =0
100edb96c:     	mov	x27, #0x0               ; =0
100edb970:     	b	0x100edb994 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x1e8>
100edb974:     	ldr	x8, [x25, #0x8]
100edb978:     	ldr	x8, [x8, #0x30]
100edb97c:     	mov	x0, x25
100edb980:     	blr	x8
100edb984:     	cbnz	x23, 0x100edb908 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x15c>
100edb988:     	mov	x26, #0x0               ; =0
100edb98c:     	mov	x27, #0x0               ; =0
100edb990:     	mov	x25, #0x0               ; =0
100edb994:     	ldr	q0, [x22, #0x60]
100edb998:     	str	q0, [sp, #0x80]
100edb99c:     	ldr	x8, [x22, #0x70]
100edb9a0:     	str	x8, [sp, #0x90]
100edb9a4:     	stp	xzr, xzr, [x22, #0x68]
100edb9a8:     	str	xzr, [x22, #0x60]
100edb9ac:     	mov	w1, #0x8f               ; =143
100edb9b0:     	ldr	x28, [sp, #0x90]
100edb9b4:     	cbz	x28, 0x100edb9e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x23c>
100edb9b8:     	ldr	x8, [x28, #0x18]
100edb9bc:     	cmp	x8, x24
100edb9c0:     	b.eq	0x100edba24 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x278>
100edb9c4:     	mov	x0, x24
100edb9c8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100edb9cc:     	str	x28, [x0, #0x10]
100edb9d0:     	ldr	x8, [x28]
100edb9d4:     	add	x8, x8, #0x1
100edb9d8:     	str	x8, [x28]
100edb9dc:     	ldr	x8, [sp, #0x90]
100edb9e0:     	cbnz	x8, 0x100edb9f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x24c>
100edb9e4:     	b	0x100edba20 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x274>
100edb9e8:     	mov	x0, x24
100edb9ec:     	bl	0x102443930 <_MAKE_TRACEBACK>
100edb9f0:     	ldr	x8, [sp, #0x90]
100edb9f4:     	cbz	x8, 0x100edba20 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x274>
100edb9f8:     	ldr	x9, [x8]
100edb9fc:     	subs	x9, x9, #0x1
100edba00:     	str	x9, [x8]
100edba04:     	b.ne	0x100edba20 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x274>
100edba08:     	ldr	x9, [x8, #0x8]
100edba0c:     	ldr	x9, [x9, #0x30]
100edba10:     	mov	x28, x0
100edba14:     	mov	x0, x8
100edba18:     	blr	x9
100edba1c:     	mov	x0, x28
100edba20:     	str	x0, [sp, #0x90]
100edba24:     	stp	x27, x26, [sp, #0x28]
100edba28:     	stp	x23, x25, [sp, #0x18]
100edba2c:     	stp	x20, x19, [sp, #0x8]
100edba30:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100edba34:     	add	x1, x1, #0xbb8
100edba38:     	str	x21, [sp]
100edba3c:     	mov	x0, x24
100edba40:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100edba44:     	adrp	x28, 0x102626000 <__MergedGlobals.72+0x140>
100edba48:     	ldr	x0, [x28, #0xe70]
100edba4c:     	cmp	x24, x0
100edba50:     	b.ne	0x100edba74 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x2c8>
100edba54:     	ldr	x8, [x0]
100edba58:     	subs	x8, x8, #0x1
100edba5c:     	str	x8, [x0]
100edba60:     	b.ne	0x100edba70 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x2c4>
100edba64:     	ldr	x8, [x0, #0x8]
100edba68:     	ldr	x8, [x8, #0x30]
100edba6c:     	blr	x8
100edba70:     	str	xzr, [x28, #0xe70]
100edba74:     	ldr	x8, [x22, #0x38]
100edba78:     	ldr	x9, [x8, #0x8]
100edba7c:     	ldp	x24, x9, [x9, #0x28]
100edba80:     	str	x9, [x8, #0x8]
100edba84:     	mov	w8, #-0x1               ; =-1
100edba88:     	str	w8, [x24, #0x40]
100edba8c:     	ldr	x0, [x24, #0x10]
100edba90:     	cbz	x0, 0x100edbaa8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x2fc>
100edba94:     	str	xzr, [x24, #0x10]
100edba98:     	ldr	x8, [x0]
100edba9c:     	subs	x8, x8, #0x1
100edbaa0:     	str	x8, [x0]
100edbaa4:     	b.eq	0x100edbccc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x520>
100edbaa8:     	ldr	x8, [x24]
100edbaac:     	subs	x8, x8, #0x1
100edbab0:     	str	x8, [x24]
100edbab4:     	b.ne	0x100edbac8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x31c>
100edbab8:     	ldr	x8, [x24, #0x8]
100edbabc:     	ldr	x8, [x8, #0x30]
100edbac0:     	mov	x0, x24
100edbac4:     	blr	x8
100edbac8:     	str	xzr, [x24, #0x88]
100edbacc:     	ldr	q0, [sp, #0x80]
100edbad0:     	str	q0, [sp, #0x40]
100edbad4:     	ldr	x8, [sp, #0x90]
100edbad8:     	str	x8, [sp, #0x50]
100edbadc:     	stp	xzr, xzr, [sp, #0x80]
100edbae0:     	str	xzr, [sp, #0x90]
100edbae4:     	cbz	x23, 0x100edbb08 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x35c>
100edbae8:     	ldr	x8, [x23]
100edbaec:     	subs	x8, x8, #0x1
100edbaf0:     	str	x8, [x23]
100edbaf4:     	b.ne	0x100edbb08 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x35c>
100edbaf8:     	ldr	x8, [x23, #0x8]
100edbafc:     	ldr	x8, [x8, #0x30]
100edbb00:     	mov	x0, x23
100edbb04:     	blr	x8
100edbb08:     	cbz	x25, 0x100edbb2c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x380>
100edbb0c:     	ldr	x8, [x25]
100edbb10:     	subs	x8, x8, #0x1
100edbb14:     	str	x8, [x25]
100edbb18:     	b.ne	0x100edbb2c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x380>
100edbb1c:     	ldr	x8, [x25, #0x8]
100edbb20:     	ldr	x8, [x8, #0x30]
100edbb24:     	mov	x0, x25
100edbb28:     	blr	x8
100edbb2c:     	cbz	x27, 0x100edbb50 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x3a4>
100edbb30:     	ldr	x8, [x27]
100edbb34:     	subs	x8, x8, #0x1
100edbb38:     	str	x8, [x27]
100edbb3c:     	b.ne	0x100edbb50 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x3a4>
100edbb40:     	ldr	x8, [x27, #0x8]
100edbb44:     	ldr	x8, [x8, #0x30]
100edbb48:     	mov	x0, x27
100edbb4c:     	blr	x8
100edbb50:     	cbz	x26, 0x100edbb74 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x3c8>
100edbb54:     	ldr	x8, [x26]
100edbb58:     	subs	x8, x8, #0x1
100edbb5c:     	str	x8, [x26]
100edbb60:     	b.ne	0x100edbb74 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x3c8>
100edbb64:     	ldr	x8, [x26, #0x8]
100edbb68:     	ldr	x8, [x8, #0x30]
100edbb6c:     	mov	x0, x26
100edbb70:     	blr	x8
100edbb74:     	ldr	q0, [sp, #0x40]
100edbb78:     	str	q0, [sp, #0x80]
100edbb7c:     	ldr	x8, [sp, #0x50]
100edbb80:     	str	x8, [sp, #0x90]
100edbb84:     	ldr	x8, [x21]
100edbb88:     	subs	x8, x8, #0x1
100edbb8c:     	str	x8, [x21]
100edbb90:     	b.eq	0x100edbc78 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x4cc>
100edbb94:     	ldr	x8, [x20]
100edbb98:     	subs	x8, x8, #0x1
100edbb9c:     	str	x8, [x20]
100edbba0:     	b.eq	0x100edbc98 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x4ec>
100edbba4:     	ldr	x8, [x19]
100edbba8:     	subs	x8, x8, #0x1
100edbbac:     	str	x8, [x19]
100edbbb0:     	b.eq	0x100edbcb8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x50c>
100edbbb4:     	ldr	x8, [sp, #0x90]
100edbbb8:     	ldp	x0, x20, [x22, #0x60]
100edbbbc:     	ldr	x19, [x22, #0x70]
100edbbc0:     	ldr	q0, [sp, #0x80]
100edbbc4:     	str	q0, [x22, #0x60]
100edbbc8:     	str	x8, [x22, #0x70]
100edbbcc:     	cbz	x0, 0x100edbbec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x440>
100edbbd0:     	ldr	x8, [x0]
100edbbd4:     	subs	x8, x8, #0x1
100edbbd8:     	str	x8, [x0]
100edbbdc:     	b.ne	0x100edbbec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x440>
100edbbe0:     	ldr	x8, [x0, #0x8]
100edbbe4:     	ldr	x8, [x8, #0x30]
100edbbe8:     	blr	x8
100edbbec:     	cbz	x20, 0x100edbc10 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x464>
100edbbf0:     	ldr	x8, [x20]
100edbbf4:     	subs	x8, x8, #0x1
100edbbf8:     	str	x8, [x20]
100edbbfc:     	b.ne	0x100edbc10 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x464>
100edbc00:     	ldr	x8, [x20, #0x8]
100edbc04:     	ldr	x8, [x8, #0x30]
100edbc08:     	mov	x0, x20
100edbc0c:     	blr	x8
100edbc10:     	mov	x0, #0x0                ; =0
100edbc14:     	cbz	x19, 0x100edbc40 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x494>
100edbc18:     	ldr	x8, [x19]
100edbc1c:     	subs	x8, x8, #0x1
100edbc20:     	str	x8, [x19]
100edbc24:     	b.ne	0x100edbc40 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x494>
100edbc28:     	ldr	x8, [x19, #0x8]
100edbc2c:     	ldr	x8, [x8, #0x30]
100edbc30:     	mov	x20, x0
100edbc34:     	mov	x0, x19
100edbc38:     	blr	x8
100edbc3c:     	mov	x0, x20
100edbc40:     	ldur	x8, [x29, #-0x60]
100edbc44:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edbc48:     	ldr	x9, [x9, #0x10]
100edbc4c:     	ldr	x9, [x9]
100edbc50:     	cmp	x9, x8
100edbc54:     	b.ne	0x100edc344 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0xb98>
100edbc58:     	ldp	x29, x30, [sp, #0x120]
100edbc5c:     	ldp	x20, x19, [sp, #0x110]
100edbc60:     	ldp	x22, x21, [sp, #0x100]
100edbc64:     	ldp	x24, x23, [sp, #0xf0]
100edbc68:     	ldp	x26, x25, [sp, #0xe0]
100edbc6c:     	ldp	x28, x27, [sp, #0xd0]
100edbc70:     	add	sp, sp, #0x130
100edbc74:     	ret
100edbc78:     	ldr	x8, [x21, #0x8]
100edbc7c:     	ldr	x8, [x8, #0x30]
100edbc80:     	mov	x0, x21
100edbc84:     	blr	x8
100edbc88:     	ldr	x8, [x20]
100edbc8c:     	subs	x8, x8, #0x1
100edbc90:     	str	x8, [x20]
100edbc94:     	b.ne	0x100edbba4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x3f8>
100edbc98:     	ldr	x8, [x20, #0x8]
100edbc9c:     	ldr	x8, [x8, #0x30]
100edbca0:     	mov	x0, x20
100edbca4:     	blr	x8
100edbca8:     	ldr	x8, [x19]
100edbcac:     	subs	x8, x8, #0x1
100edbcb0:     	str	x8, [x19]
100edbcb4:     	b.ne	0x100edbbb4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x408>
100edbcb8:     	ldr	x8, [x19, #0x8]
100edbcbc:     	ldr	x8, [x8, #0x30]
100edbcc0:     	mov	x0, x19
100edbcc4:     	blr	x8
100edbcc8:     	b	0x100edbbb4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x408>
100edbccc:     	ldr	x8, [x0, #0x8]
100edbcd0:     	ldr	x8, [x8, #0x30]
100edbcd4:     	blr	x8
100edbcd8:     	ldr	x8, [x24]
100edbcdc:     	subs	x8, x8, #0x1
100edbce0:     	str	x8, [x24]
100edbce4:     	b.ne	0x100edbac8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x31c>
100edbce8:     	b	0x100edbab8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x30c>
100edbcec:     	ldr	x9, [x8, #0x70]
100edbcf0:     	cbz	x9, 0x100edbd10 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x564>
100edbcf4:     	ldr	x9, [x9]
100edbcf8:     	cbz	x9, 0x100edbd10 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x564>
100edbcfc:     	mov	x0, x23
100edbd00:     	blr	x9
100edbd04:     	cmp	x0, #0x0
100edbd08:     	b.gt	0x100edbd30 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x584>
100edbd0c:     	b	0x100edbe04 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x658>
100edbd10:     	ldr	x8, [x8, #0x68]
100edbd14:     	cbz	x8, 0x100edbd30 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x584>
100edbd18:     	ldr	x8, [x8]
100edbd1c:     	cbz	x8, 0x100edbd30 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x584>
100edbd20:     	mov	x0, x23
100edbd24:     	blr	x8
100edbd28:     	cmp	x0, #0x0
100edbd2c:     	b.le	0x100edbe04 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x658>
100edbd30:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100edbd34:     	mov	x1, x0
100edbd38:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edbd3c:     	ldr	x2, [x8, #0x90]
100edbd40:     	mov	x0, x22
100edbd44:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100edbd48:     	mov	x25, x0
100edbd4c:     	cbz	x0, 0x100edbdb0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x604>
100edbd50:     	mov	w8, #0x91               ; =145
100edbd54:     	str	w8, [x24, #0x28]
100edbd58:     	stur	x23, [x29, #-0x80]
100edbd5c:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edbd60:     	add	x8, x8, #0x98
100edbd64:     	ldp	x9, x4, [x8]
100edbd68:     	sub	x2, x29, #0x80
100edbd6c:     	add	x3, x9, #0x18
100edbd70:     	mov	x0, x22
100edbd74:     	mov	x1, x25
100edbd78:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100edbd7c:     	ldr	x8, [x25]
100edbd80:     	subs	x8, x8, #0x1
100edbd84:     	str	x8, [x25]
100edbd88:     	b.eq	0x100edbdbc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x610>
100edbd8c:     	cbz	x0, 0x100edbdd8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x62c>
100edbd90:     	ldr	x8, [x0]
100edbd94:     	subs	x8, x8, #0x1
100edbd98:     	str	x8, [x0]
100edbd9c:     	b.ne	0x100edbe34 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x688>
100edbda0:     	ldr	x8, [x0, #0x8]
100edbda4:     	ldr	x8, [x8, #0x30]
100edbda8:     	blr	x8
100edbdac:     	b	0x100edbe34 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x688>
100edbdb0:     	mov	x26, #0x0               ; =0
100edbdb4:     	mov	x27, #0x0               ; =0
100edbdb8:     	b	0x100edbde4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x638>
100edbdbc:     	ldr	x8, [x25, #0x8]
100edbdc0:     	ldr	x8, [x8, #0x30]
100edbdc4:     	mov	x26, x0
100edbdc8:     	mov	x0, x25
100edbdcc:     	blr	x8
100edbdd0:     	mov	x0, x26
100edbdd4:     	cbnz	x26, 0x100edbd90 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x5e4>
100edbdd8:     	mov	x26, #0x0               ; =0
100edbddc:     	mov	x27, #0x0               ; =0
100edbde0:     	mov	x25, #0x0               ; =0
100edbde4:     	ldr	q0, [x22, #0x60]
100edbde8:     	str	q0, [sp, #0x80]
100edbdec:     	ldr	x8, [x22, #0x70]
100edbdf0:     	str	x8, [sp, #0x90]
100edbdf4:     	stp	xzr, xzr, [x22, #0x68]
100edbdf8:     	str	xzr, [x22, #0x60]
100edbdfc:     	mov	w1, #0x91               ; =145
100edbe00:     	b	0x100edb9b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x204>
100edbe04:     	cbz	x0, 0x100edbe34 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x688>
100edbe08:     	mov	x26, #0x0               ; =0
100edbe0c:     	mov	x27, #0x0               ; =0
100edbe10:     	mov	x25, #0x0               ; =0
100edbe14:     	ldr	q0, [x22, #0x60]
100edbe18:     	str	q0, [sp, #0x80]
100edbe1c:     	ldr	x8, [x22, #0x70]
100edbe20:     	str	x8, [sp, #0x90]
100edbe24:     	stp	xzr, xzr, [x22, #0x68]
100edbe28:     	str	xzr, [x22, #0x60]
100edbe2c:     	mov	w1, #0x90               ; =144
100edbe30:     	b	0x100edb9b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x204>
100edbe34:     	mov	x0, x22
100edbe38:     	mov	x1, #0x0                ; =0
100edbe3c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100edbe40:     	mov	x25, x0
100edbe44:     	adrp	x26, 0x102627000 <__MergedGlobals.92+0x258>
100edbe48:     	ldr	x2, [x26, #0xa8]
100edbe4c:     	mov	x0, x22
100edbe50:     	mov	x1, x19
100edbe54:     	bl	0x10240f0f8 <_HAS_ATTR_BOOL2>
100edbe58:     	cbz	w0, 0x100edbefc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x750>
100edbe5c:     	cmn	w0, #0x1
100edbe60:     	b.ne	0x100edbe8c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x6e0>
100edbe64:     	mov	x26, #0x0               ; =0
100edbe68:     	mov	x27, #0x0               ; =0
100edbe6c:     	ldr	q0, [x22, #0x60]
100edbe70:     	str	q0, [sp, #0x80]
100edbe74:     	ldr	x8, [x22, #0x70]
100edbe78:     	str	x8, [sp, #0x90]
100edbe7c:     	stp	xzr, xzr, [x22, #0x68]
100edbe80:     	str	xzr, [x22, #0x60]
100edbe84:     	mov	w1, #0x93               ; =147
100edbe88:     	b	0x100edb9b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x204>
100edbe8c:     	ldr	x2, [x26, #0xa8]
100edbe90:     	mov	x0, x22
100edbe94:     	mov	x1, x19
100edbe98:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100edbe9c:     	mov	x27, x0
100edbea0:     	cbz	x0, 0x100edbf74 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x7c8>
100edbea4:     	mov	x0, x22
100edbea8:     	mov	w1, #0x2                ; =2
100edbeac:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100edbeb0:     	mov	x26, x0
100edbeb4:     	ldr	x8, [x0, #0x18]
100edbeb8:     	str	x27, [x8]
100edbebc:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edbec0:     	ldr	x8, [x8, #0xb0]
100edbec4:     	ldr	x9, [x8]
100edbec8:     	add	x9, x9, #0x1
100edbecc:     	str	x9, [x8]
100edbed0:     	ldr	x9, [x0, #0x18]
100edbed4:     	str	x8, [x9, #0x8]
100edbed8:     	ldr	x8, [x25]
100edbedc:     	subs	x8, x8, #0x1
100edbee0:     	str	x8, [x25]
100edbee4:     	b.ne	0x100edbef8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x74c>
100edbee8:     	ldr	x8, [x25, #0x8]
100edbeec:     	ldr	x8, [x8, #0x30]
100edbef0:     	mov	x0, x25
100edbef4:     	blr	x8
100edbef8:     	mov	x25, x26
100edbefc:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edbf00:     	add	x8, x8, #0xb8
100edbf04:     	ldr	x9, [x8, #0x8]
100edbf08:     	mov	w10, #0x95              ; =149
100edbf0c:     	str	w10, [x24, #0x28]
100edbf10:     	stp	x9, x21, [x29, #-0x80]
100edbf14:     	stur	x25, [x29, #-0x70]
100edbf18:     	ldr	x2, [x8]
100edbf1c:     	sub	x3, x29, #0x80
100edbf20:     	mov	x0, x22
100edbf24:     	mov	x1, x19
100edbf28:     	bl	0x1025756f8 <_CALL_METHOD_WITH_ARGS3>
100edbf2c:     	cbnz	x0, 0x100edbf98 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x7ec>
100edbf30:     	ldr	q0, [x22, #0x60]
100edbf34:     	str	q0, [sp, #0x80]
100edbf38:     	ldr	x8, [x22, #0x70]
100edbf3c:     	str	x8, [sp, #0x90]
100edbf40:     	stp	xzr, xzr, [x22, #0x68]
100edbf44:     	str	xzr, [x22, #0x60]
100edbf48:     	str	x8, [sp, #0x70]
100edbf4c:     	ldr	q0, [sp, #0x80]
100edbf50:     	str	q0, [sp, #0x60]
100edbf54:     	mov	x26, #0x0               ; =0
100edbf58:     	mov	x27, #0x0               ; =0
100edbf5c:     	ldr	q0, [sp, #0x60]
100edbf60:     	str	q0, [sp, #0x80]
100edbf64:     	ldr	x8, [sp, #0x70]
100edbf68:     	str	x8, [sp, #0x90]
100edbf6c:     	mov	w1, #0x95               ; =149
100edbf70:     	b	0x100edb9b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x204>
100edbf74:     	mov	x26, #0x0               ; =0
100edbf78:     	ldr	q0, [x22, #0x60]
100edbf7c:     	str	q0, [sp, #0x80]
100edbf80:     	ldr	x8, [x22, #0x70]
100edbf84:     	str	x8, [sp, #0x90]
100edbf88:     	stp	xzr, xzr, [x22, #0x68]
100edbf8c:     	str	xzr, [x22, #0x60]
100edbf90:     	mov	w1, #0x94               ; =148
100edbf94:     	b	0x100edb9b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x204>
100edbf98:     	mov	x26, x0
100edbf9c:     	bl	0x1024c5c48 <_MAKE_UNPACK_ITERATOR>
100edbfa0:     	mov	x28, x0
100edbfa4:     	ldr	x8, [x26]
100edbfa8:     	subs	x8, x8, #0x1
100edbfac:     	str	x8, [x26]
100edbfb0:     	b.ne	0x100edbfc4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x818>
100edbfb4:     	ldr	x8, [x26, #0x8]
100edbfb8:     	ldr	x8, [x8, #0x30]
100edbfbc:     	mov	x0, x26
100edbfc0:     	blr	x8
100edbfc4:     	cbz	x28, 0x100edbf30 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x784>
100edbfc8:     	ldr	x8, [x28, #0x8]
100edbfcc:     	ldr	x8, [x8, #0xe0]
100edbfd0:     	mov	x0, x28
100edbfd4:     	blr	x8
100edbfd8:     	mov	x27, x0
100edbfdc:     	add	x1, sp, #0x80
100edbfe0:     	cbz	x0, 0x100edc298 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0xaec>
100edbfe4:     	mov	x0, x22
100edbfe8:     	mov	x2, x28
100edbfec:     	mov	w3, #0x1                ; =1
100edbff0:     	bl	0x100edb514 <_UNPACK_NEXT>
100edbff4:     	mov	x26, x0
100edbff8:     	cbz	x0, 0x100edc2a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0xafc>
100edbffc:     	add	x1, sp, #0x80
100edc000:     	mov	x0, x22
100edc004:     	mov	x2, x28
100edc008:     	bl	0x100edb57c <_UNPACK_ITERATOR_CHECK>
100edc00c:     	tbz	w0, #0x0, 0x100edc2a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0xafc>
100edc010:     	ldr	x8, [x28]
100edc014:     	subs	x8, x8, #0x1
100edc018:     	str	x8, [x28]
100edc01c:     	b.eq	0x100edc064 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x8b8>
100edc020:     	ldr	x8, [x27]
100edc024:     	cbz	x8, 0x100edc07c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x8d0>
100edc028:     	ldr	x8, [x26]
100edc02c:     	cbz	x8, 0x100edc094 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x8e8>
100edc030:     	mov	x0, x27
100edc034:     	bl	0x100ed2020 <_CHECK_IF_TRUE>
100edc038:     	cbz	w0, 0x100edc0b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x904>
100edc03c:     	cmn	w0, #0x1
100edc040:     	b.ne	0x100edc0ec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x940>
100edc044:     	ldr	q0, [x22, #0x60]
100edc048:     	str	q0, [sp, #0x80]
100edc04c:     	ldr	x8, [x22, #0x70]
100edc050:     	str	x8, [sp, #0x90]
100edc054:     	stp	xzr, xzr, [x22, #0x68]
100edc058:     	str	xzr, [x22, #0x60]
100edc05c:     	mov	w1, #0x96               ; =150
100edc060:     	b	0x100edb9b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x204>
100edc064:     	ldr	x8, [x28, #0x8]
100edc068:     	ldr	x8, [x8, #0x30]
100edc06c:     	mov	x0, x28
100edc070:     	blr	x8
100edc074:     	ldr	x8, [x27]
100edc078:     	cbnz	x8, 0x100edc028 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x87c>
100edc07c:     	ldr	x8, [x27, #0x8]
100edc080:     	ldr	x8, [x8, #0x30]
100edc084:     	mov	x0, x27
100edc088:     	blr	x8
100edc08c:     	ldr	x8, [x26]
100edc090:     	cbnz	x8, 0x100edc030 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x884>
100edc094:     	ldr	x8, [x26, #0x8]
100edc098:     	ldr	x8, [x8, #0x30]
100edc09c:     	mov	x0, x26
100edc0a0:     	blr	x8
100edc0a4:     	mov	x0, x27
100edc0a8:     	bl	0x100ed2020 <_CHECK_IF_TRUE>
100edc0ac:     	cbnz	w0, 0x100edc03c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x890>
100edc0b0:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edc0b4:     	ldr	x2, [x8, #0xc8]
100edc0b8:     	mov	w8, #0x97               ; =151
100edc0bc:     	str	w8, [x24, #0x28]
100edc0c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edc0c4:     	ldr	x8, [x8, #0x188]
100edc0c8:     	ldr	x1, [x8]
100edc0cc:     	mov	x0, x22
100edc0d0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100edc0d4:     	str	x0, [sp, #0x80]
100edc0d8:     	add	x1, sp, #0x80
100edc0dc:     	mov	x0, x22
100edc0e0:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100edc0e4:     	mov	w1, #0x97               ; =151
100edc0e8:     	b	0x100edb9b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x204>
100edc0ec:     	mov	w8, #0x98               ; =152
100edc0f0:     	str	w8, [x24, #0x28]
100edc0f4:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edc0f8:     	ldr	x2, [x8, #0xd0]
100edc0fc:     	mov	x0, x22
100edc100:     	mov	x1, x26
100edc104:     	mov	x3, x20
100edc108:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100edc10c:     	cbz	x0, 0x100edc1c4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0xa18>
100edc110:     	ldr	x8, [x0]
100edc114:     	subs	x8, x8, #0x1
100edc118:     	str	x8, [x0]
100edc11c:     	b.ne	0x100edc12c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x980>
100edc120:     	ldr	x8, [x0, #0x8]
100edc124:     	ldr	x8, [x8, #0x30]
100edc128:     	blr	x8
100edc12c:     	ldr	x0, [x22, #0x38]
100edc130:     	bl	0x100ed1408 <_popFrameStack>
100edc134:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edc138:     	ldr	x8, [x8, #0x388]
100edc13c:     	ldr	x9, [x8]
100edc140:     	add	x9, x9, #0x1
100edc144:     	str	x9, [x8]
100edc148:     	ldr	x8, [x23]
100edc14c:     	subs	x8, x8, #0x1
100edc150:     	str	x8, [x23]
100edc154:     	b.eq	0x100edc1e4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0xa38>
100edc158:     	ldr	x8, [x25]
100edc15c:     	subs	x8, x8, #0x1
100edc160:     	str	x8, [x25]
100edc164:     	b.eq	0x100edc204 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0xa58>
100edc168:     	ldr	x8, [x27]
100edc16c:     	subs	x8, x8, #0x1
100edc170:     	str	x8, [x27]
100edc174:     	b.eq	0x100edc224 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0xa78>
100edc178:     	ldr	x8, [x26]
100edc17c:     	subs	x8, x8, #0x1
100edc180:     	str	x8, [x26]
100edc184:     	b.eq	0x100edc244 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0xa98>
100edc188:     	ldr	x8, [x21]
100edc18c:     	subs	x8, x8, #0x1
100edc190:     	str	x8, [x21]
100edc194:     	b.eq	0x100edc264 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0xab8>
100edc198:     	ldr	x8, [x20]
100edc19c:     	subs	x8, x8, #0x1
100edc1a0:     	str	x8, [x20]
100edc1a4:     	b.eq	0x100edc284 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0xad8>
100edc1a8:     	ldr	x8, [x19]
100edc1ac:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edc1b0:     	ldr	x0, [x0, #0x388]
100edc1b4:     	subs	x8, x8, #0x1
100edc1b8:     	str	x8, [x19]
100edc1bc:     	b.ne	0x100edbc40 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x494>
100edc1c0:     	b	0x100edbc28 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x47c>
100edc1c4:     	ldr	q0, [x22, #0x60]
100edc1c8:     	str	q0, [sp, #0x80]
100edc1cc:     	ldr	x8, [x22, #0x70]
100edc1d0:     	str	x8, [sp, #0x90]
100edc1d4:     	stp	xzr, xzr, [x22, #0x68]
100edc1d8:     	str	xzr, [x22, #0x60]
100edc1dc:     	mov	w1, #0x98               ; =152
100edc1e0:     	b	0x100edb9b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x204>
100edc1e4:     	ldr	x8, [x23, #0x8]
100edc1e8:     	ldr	x8, [x8, #0x30]
100edc1ec:     	mov	x0, x23
100edc1f0:     	blr	x8
100edc1f4:     	ldr	x8, [x25]
100edc1f8:     	subs	x8, x8, #0x1
100edc1fc:     	str	x8, [x25]
100edc200:     	b.ne	0x100edc168 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x9bc>
100edc204:     	ldr	x8, [x25, #0x8]
100edc208:     	ldr	x8, [x8, #0x30]
100edc20c:     	mov	x0, x25
100edc210:     	blr	x8
100edc214:     	ldr	x8, [x27]
100edc218:     	subs	x8, x8, #0x1
100edc21c:     	str	x8, [x27]
100edc220:     	b.ne	0x100edc178 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x9cc>
100edc224:     	ldr	x8, [x27, #0x8]
100edc228:     	ldr	x8, [x8, #0x30]
100edc22c:     	mov	x0, x27
100edc230:     	blr	x8
100edc234:     	ldr	x8, [x26]
100edc238:     	subs	x8, x8, #0x1
100edc23c:     	str	x8, [x26]
100edc240:     	b.ne	0x100edc188 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x9dc>
100edc244:     	ldr	x8, [x26, #0x8]
100edc248:     	ldr	x8, [x8, #0x30]
100edc24c:     	mov	x0, x26
100edc250:     	blr	x8
100edc254:     	ldr	x8, [x21]
100edc258:     	subs	x8, x8, #0x1
100edc25c:     	str	x8, [x21]
100edc260:     	b.ne	0x100edc198 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x9ec>
100edc264:     	ldr	x8, [x21, #0x8]
100edc268:     	ldr	x8, [x8, #0x30]
100edc26c:     	mov	x0, x21
100edc270:     	blr	x8
100edc274:     	ldr	x8, [x20]
100edc278:     	subs	x8, x8, #0x1
100edc27c:     	str	x8, [x20]
100edc280:     	b.ne	0x100edc1a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x9fc>
100edc284:     	ldr	x8, [x20, #0x8]
100edc288:     	ldr	x8, [x8, #0x30]
100edc28c:     	mov	x0, x20
100edc290:     	blr	x8
100edc294:     	b	0x100edc1a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x9fc>
100edc298:     	sub	x2, x29, #0x80
100edc29c:     	mov	x0, x22
100edc2a0:     	bl	0x1024c64ec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg.cold.1>
100edc2a4:     	ldur	x26, [x29, #-0x80]
100edc2a8:     	ldr	q0, [sp, #0x80]
100edc2ac:     	stur	q0, [x29, #-0x80]
100edc2b0:     	ldr	x8, [sp, #0x90]
100edc2b4:     	stur	x8, [x29, #-0x70]
100edc2b8:     	stp	xzr, xzr, [sp, #0x88]
100edc2bc:     	str	xzr, [sp, #0x80]
100edc2c0:     	ldr	x8, [x28]
100edc2c4:     	subs	x8, x8, #0x1
100edc2c8:     	str	x8, [x28]
100edc2cc:     	b.ne	0x100edc2e0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0xb34>
100edc2d0:     	ldr	x8, [x28, #0x8]
100edc2d4:     	ldr	x8, [x8, #0x30]
100edc2d8:     	mov	x0, x28
100edc2dc:     	blr	x8
100edc2e0:     	ldur	q0, [x29, #-0x80]
100edc2e4:     	str	q0, [sp, #0x60]
100edc2e8:     	ldur	x8, [x29, #-0x70]
100edc2ec:     	str	x8, [sp, #0x70]
100edc2f0:     	stp	xzr, xzr, [sp, #0x88]
100edc2f4:     	str	xzr, [sp, #0x80]
100edc2f8:     	cbz	x27, 0x100edc31c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0xb70>
100edc2fc:     	ldr	x8, [x27]
100edc300:     	subs	x8, x8, #0x1
100edc304:     	str	x8, [x27]
100edc308:     	b.ne	0x100edc31c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0xb70>
100edc30c:     	ldr	x8, [x27, #0x8]
100edc310:     	ldr	x8, [x8, #0x30]
100edc314:     	mov	x0, x27
100edc318:     	blr	x8
100edc31c:     	cbz	x26, 0x100edbf54 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x7a8>
100edc320:     	ldr	x8, [x26]
100edc324:     	subs	x8, x8, #0x1
100edc328:     	str	x8, [x26]
100edc32c:     	b.ne	0x100edbf54 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x7a8>
100edc330:     	ldr	x8, [x26, #0x8]
100edc334:     	ldr	x8, [x8, #0x30]
100edc338:     	mov	x0, x26
100edc33c:     	blr	x8
100edc340:     	b	0x100edbf54 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg+0x7a8>
100edc344:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100edc348 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe>:
100edc348:     	stp	x28, x27, [sp, #-0x60]!
100edc34c:     	stp	x26, x25, [sp, #0x10]
100edc350:     	stp	x24, x23, [sp, #0x20]
100edc354:     	stp	x22, x21, [sp, #0x30]
100edc358:     	stp	x20, x19, [sp, #0x40]
100edc35c:     	stp	x29, x30, [sp, #0x50]
100edc360:     	add	x29, sp, #0x50
100edc364:     	sub	sp, sp, #0x240
100edc368:     	mov	x20, x0
100edc36c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edc370:     	ldr	x8, [x8, #0x10]
100edc374:     	ldr	x8, [x8]
100edc378:     	stur	x8, [x29, #-0x60]
100edc37c:     	ldp	x24, x8, [x2]
100edc380:     	str	x8, [sp, #0x140]
100edc384:     	ldp	x23, x8, [x2, #0x10]
100edc388:     	str	x8, [sp, #0x108]
100edc38c:     	ldp	x8, x27, [x2, #0x20]
100edc390:     	str	x8, [sp, #0x130]
100edc394:     	ldp	x25, x8, [x2, #0x30]
100edc398:     	str	x8, [sp, #0xe8]
100edc39c:     	ldp	x28, x19, [x2, #0x40]
100edc3a0:     	stp	xzr, xzr, [x29, #-0xc0]
100edc3a4:     	stur	xzr, [x29, #-0xb0]
100edc3a8:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100edc3ac:     	ldr	x21, [x8, #0xe78]
100edc3b0:     	str	x19, [sp, #0x118]
100edc3b4:     	cbz	x21, 0x100edc3f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xac>
100edc3b8:     	ldr	x8, [x21]
100edc3bc:     	cmp	x8, #0x2
100edc3c0:     	b.lt	0x100edc3d0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x88>
100edc3c4:     	sub	x8, x8, #0x1
100edc3c8:     	str	x8, [x21]
100edc3cc:     	b	0x100edc3f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xac>
100edc3d0:     	ldr	x9, [x21, #0x10]
100edc3d4:     	cbz	x9, 0x100edc41c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xd4>
100edc3d8:     	subs	x8, x8, #0x1
100edc3dc:     	str	x8, [x21]
100edc3e0:     	b.ne	0x100edc3f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xac>
100edc3e4:     	ldr	x8, [x21, #0x8]
100edc3e8:     	ldr	x8, [x8, #0x30]
100edc3ec:     	mov	x0, x21
100edc3f0:     	blr	x8
100edc3f4:     	adrp	x22, 0x102626000 <__MergedGlobals.72+0x140>
100edc3f8:     	add	x22, x22, #0xe08
100edc3fc:     	ldr	x1, [x22]
100edc400:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100edc404:     	ldr	x2, [x8, #0xe70]
100edc408:     	mov	x0, x20
100edc40c:     	mov	w3, #0xa8               ; =168
100edc410:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100edc414:     	mov	x21, x0
100edc418:     	str	x0, [x22, #0x70]
100edc41c:     	str	x24, [sp, #0x148]
100edc420:     	str	x23, [sp, #0x138]
100edc424:     	ldr	x9, [x20, #0x38]
100edc428:     	add	x10, x21, #0x58
100edc42c:     	ldr	x8, [x9, #0x8]
100edc430:     	str	x8, [x21, #0x88]
100edc434:     	str	x10, [x9, #0x8]
100edc438:     	cbz	x8, 0x100edc484 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x13c>
100edc43c:     	ldrb	w9, [x8, #0x45]
100edc440:     	cmp	w9, #0x1
100edc444:     	b.eq	0x100edc464 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x11c>
100edc448:     	ldr	x9, [x8, #0x38]
100edc44c:     	ldr	x10, [x8, #0x20]
100edc450:     	ldrsw	x11, [x10, #0xa8]
100edc454:     	add	x10, x10, x11, lsl #1
100edc458:     	add	x10, x10, #0xb8
100edc45c:     	cmp	x9, x10
100edc460:     	b.lo	0x100edc484 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x13c>
100edc464:     	ldr	x9, [x21, #0x80]
100edc468:     	cbz	x9, 0x100edc484 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x13c>
100edc46c:     	ldr	x8, [x8, #0x28]
100edc470:     	str	x8, [x9, #0x10]
100edc474:     	cbz	x8, 0x100edc484 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x13c>
100edc478:     	ldr	x9, [x8]
100edc47c:     	add	x9, x9, #0x1
100edc480:     	str	x9, [x8]
100edc484:     	str	wzr, [x21, #0x40]
100edc488:     	ldr	x8, [x21]
100edc48c:     	add	x8, x8, #0x1
100edc490:     	str	x8, [x21]
100edc494:     	adrp	x26, 0x102627000 <__MergedGlobals.92+0x258>
100edc498:     	ldr	x22, [x26, #0xd8]
100edc49c:     	adrp	x24, 0x1025d1000 <_global_constants+0x88>
100edc4a0:     	add	x24, x24, #0x390
100edc4a4:     	ldr	x23, [x24]
100edc4a8:     	ldr	x2, [x22, #0x18]
100edc4ac:     	cmn	x2, #0x1
100edc4b0:     	b.ne	0x100edc4cc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x184>
100edc4b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edc4b8:     	ldr	x8, [x8, #0x2c0]
100edc4bc:     	ldr	x8, [x8, #0x78]
100edc4c0:     	mov	x0, x22
100edc4c4:     	blr	x8
100edc4c8:     	mov	x2, x0
100edc4cc:     	ldr	x8, [x23, #0x20]
100edc4d0:     	ldrb	w8, [x8, #0xa]
100edc4d4:     	cbz	w8, 0x100edd76c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1424>
100edc4d8:     	sub	x3, x29, #0x80
100edc4dc:     	mov	x0, x23
100edc4e0:     	mov	x1, x22
100edc4e4:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100edc4e8:     	ldur	x8, [x29, #-0x80]
100edc4ec:     	cbz	x8, 0x100edd784 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x143c>
100edc4f0:     	ldr	x1, [x8]
100edc4f4:     	cbz	x1, 0x100edd784 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x143c>
100edc4f8:     	mov	w8, #0xa8               ; =168
100edc4fc:     	str	w8, [x21, #0x28]
100edc500:     	mov	x0, x20
100edc504:     	mov	x2, x25
100edc508:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100edc50c:     	str	x28, [sp, #0xd8]
100edc510:     	stp	x27, x20, [sp, #0x120]
100edc514:     	str	x25, [sp, #0x110]
100edc518:     	cbz	x0, 0x100edc5c4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x27c>
100edc51c:     	adrp	x19, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edc520:     	ldr	x19, [x19, #0x3a0]
100edc524:     	cmp	x0, x19
100edc528:     	b.eq	0x100edc6d0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x388>
100edc52c:     	mov	w22, #0x0               ; =0
100edc530:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edc534:     	ldr	x8, [x8, #0x380]
100edc538:     	cmp	x0, x8
100edc53c:     	b.eq	0x100edc5a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x260>
100edc540:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edc544:     	ldr	x8, [x8, #0x388]
100edc548:     	cmp	x0, x8
100edc54c:     	b.eq	0x100edc5a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x260>
100edc550:     	ldr	x8, [x0, #0x8]
100edc554:     	ldr	x9, [x8, #0x60]
100edc558:     	cbz	x9, 0x100edc580 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x238>
100edc55c:     	ldr	x9, [x9, #0x48]
100edc560:     	cbz	x9, 0x100edc580 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x238>
100edc564:     	mov	x23, x0
100edc568:     	blr	x9
100edc56c:     	sxtw	x0, w0
100edc570:     	cmp	x0, #0x0
100edc574:     	b.le	0x100edc5a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x258>
100edc578:     	mov	w22, #0x1               ; =1
100edc57c:     	b	0x100edc5a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x25c>
100edc580:     	ldr	x9, [x8, #0x70]
100edc584:     	cbz	x9, 0x100edc6ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x364>
100edc588:     	ldr	x9, [x9]
100edc58c:     	cbz	x9, 0x100edc6ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x364>
100edc590:     	mov	x23, x0
100edc594:     	blr	x9
100edc598:     	cmp	x0, #0x0
100edc59c:     	b.gt	0x100edc578 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x230>
100edc5a0:     	csetm	w22, ne
100edc5a4:     	mov	x0, x23
100edc5a8:     	ldr	x8, [x0]
100edc5ac:     	subs	x8, x8, #0x1
100edc5b0:     	str	x8, [x0]
100edc5b4:     	b.eq	0x100edc6e4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x39c>
100edc5b8:     	cbz	w22, 0x100edc6f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x3ac>
100edc5bc:     	cmn	w22, #0x1
100edc5c0:     	b.ne	0x100edc610 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2c8>
100edc5c4:     	mov	x13, #0x0               ; =0
100edc5c8:     	mov	x11, #0x0               ; =0
100edc5cc:     	mov	x27, #0x0               ; =0
100edc5d0:     	mov	x14, #0x0               ; =0
100edc5d4:     	mov	x12, #0x0               ; =0
100edc5d8:     	mov	x10, #0x0               ; =0
100edc5dc:     	mov	x25, #0x0               ; =0
100edc5e0:     	mov	x19, #0x0               ; =0
100edc5e4:     	mov	x9, #0x0                ; =0
100edc5e8:     	mov	x22, #0x0               ; =0
100edc5ec:     	mov	x15, #0x0               ; =0
100edc5f0:     	ldr	q0, [x20, #0x60]
100edc5f4:     	stur	q0, [x29, #-0xc0]
100edc5f8:     	ldr	x8, [x20, #0x70]
100edc5fc:     	stur	x8, [x29, #-0xb0]
100edc600:     	stp	xzr, xzr, [x20, #0x68]
100edc604:     	str	xzr, [x20, #0x60]
100edc608:     	mov	w1, #0xa8               ; =168
100edc60c:     	b	0x100edc938 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5f0>
100edc610:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edc614:     	ldr	x2, [x8, #0xe8]
100edc618:     	mov	x0, x20
100edc61c:     	mov	x1, x27
100edc620:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100edc624:     	mov	x22, x0
100edc628:     	cbz	x0, 0x100edc680 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x338>
100edc62c:     	ldr	x9, [sp, #0x148]
100edc630:     	cmp	x9, x19
100edc634:     	b.eq	0x100edc75c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x414>
100edc638:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edc63c:     	ldr	x8, [x8, #0x380]
100edc640:     	cmp	x9, x8
100edc644:     	b.eq	0x100edc7a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x45c>
100edc648:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edc64c:     	ldr	x8, [x8, #0x388]
100edc650:     	cmp	x9, x8
100edc654:     	b.eq	0x100edc7a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x45c>
100edc658:     	ldr	x8, [x9, #0x8]
100edc65c:     	ldr	x9, [x8, #0x60]
100edc660:     	cbz	x9, 0x100edc764 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x41c>
100edc664:     	ldr	x9, [x9, #0x48]
100edc668:     	cbz	x9, 0x100edc764 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x41c>
100edc66c:     	ldr	x23, [sp, #0x148]
100edc670:     	mov	x0, x23
100edc674:     	blr	x9
100edc678:     	sxtw	x0, w0
100edc67c:     	b	0x100edc798 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x450>
100edc680:     	mov	x13, #0x0               ; =0
100edc684:     	mov	x11, #0x0               ; =0
100edc688:     	mov	x27, #0x0               ; =0
100edc68c:     	mov	x14, #0x0               ; =0
100edc690:     	mov	x12, #0x0               ; =0
100edc694:     	mov	x10, #0x0               ; =0
100edc698:     	mov	x25, #0x0               ; =0
100edc69c:     	mov	x19, #0x0               ; =0
100edc6a0:     	mov	x9, #0x0                ; =0
100edc6a4:     	mov	x15, #0x0               ; =0
100edc6a8:     	b	0x100edc91c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5d4>
100edc6ac:     	ldr	x8, [x8, #0x68]
100edc6b0:     	cbz	x8, 0x100edc6d0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x388>
100edc6b4:     	ldr	x8, [x8]
100edc6b8:     	cbz	x8, 0x100edc6d0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x388>
100edc6bc:     	mov	x23, x0
100edc6c0:     	blr	x8
100edc6c4:     	cmp	x0, #0x0
100edc6c8:     	b.gt	0x100edc578 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x230>
100edc6cc:     	b	0x100edc5a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x258>
100edc6d0:     	mov	w22, #0x1               ; =1
100edc6d4:     	ldr	x8, [x0]
100edc6d8:     	subs	x8, x8, #0x1
100edc6dc:     	str	x8, [x0]
100edc6e0:     	b.ne	0x100edc5b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x270>
100edc6e4:     	ldr	x8, [x0, #0x8]
100edc6e8:     	ldr	x8, [x8, #0x30]
100edc6ec:     	blr	x8
100edc6f0:     	cbnz	w22, 0x100edc5bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x274>
100edc6f4:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edc6f8:     	ldr	x2, [x8, #0xe0]
100edc6fc:     	mov	w8, #0xa9               ; =169
100edc700:     	str	w8, [x21, #0x28]
100edc704:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edc708:     	ldr	x8, [x8, #0x1c0]
100edc70c:     	ldr	x1, [x8]
100edc710:     	mov	x0, x20
100edc714:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100edc718:     	stur	x0, [x29, #-0xc0]
100edc71c:     	sub	x1, x29, #0xc0
100edc720:     	mov	x0, x20
100edc724:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100edc728:     	mov	w1, #0xa9               ; =169
100edc72c:     	mov	x13, #0x0               ; =0
100edc730:     	mov	x11, #0x0               ; =0
100edc734:     	mov	x27, #0x0               ; =0
100edc738:     	mov	x14, #0x0               ; =0
100edc73c:     	mov	x12, #0x0               ; =0
100edc740:     	mov	x10, #0x0               ; =0
100edc744:     	mov	x25, #0x0               ; =0
100edc748:     	mov	x19, #0x0               ; =0
100edc74c:     	mov	x9, #0x0                ; =0
100edc750:     	mov	x22, #0x0               ; =0
100edc754:     	mov	x15, #0x0               ; =0
100edc758:     	b	0x100edc938 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5f0>
100edc75c:     	mov	x23, x19
100edc760:     	b	0x100edc7b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x468>
100edc764:     	ldr	x9, [x8, #0x70]
100edc768:     	cbz	x9, 0x100edc774 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x42c>
100edc76c:     	ldr	x9, [x9]
100edc770:     	cbnz	x9, 0x100edc78c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x444>
100edc774:     	ldr	x9, [x8, #0x68]
100edc778:     	ldr	x23, [sp, #0x148]
100edc77c:     	cbz	x9, 0x100edc7b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x468>
100edc780:     	ldr	x9, [x9]
100edc784:     	ldr	x23, [sp, #0x148]
100edc788:     	cbz	x9, 0x100edc7b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x468>
100edc78c:     	ldr	x23, [sp, #0x148]
100edc790:     	mov	x0, x23
100edc794:     	blr	x9
100edc798:     	cmp	x0, #0x0
100edc79c:     	b.gt	0x100edc7b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x468>
100edc7a0:     	cbnz	x0, 0x100edc850 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x508>
100edc7a4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100edc7a8:     	add	x8, x8, #0xf78
100edc7ac:     	ldr	x23, [x8, #0x48]
100edc7b0:     	mov	x0, x23
100edc7b4:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100edc7b8:     	cbz	x0, 0x100edc850 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x508>
100edc7bc:     	mov	x23, x0
100edc7c0:     	mov	w8, #0xaa               ; =170
100edc7c4:     	str	w8, [x21, #0x28]
100edc7c8:     	mov	x0, x20
100edc7cc:     	mov	x1, x22
100edc7d0:     	mov	x2, x23
100edc7d4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100edc7d8:     	mov	x15, x0
100edc7dc:     	ldr	x8, [x22]
100edc7e0:     	subs	x8, x8, #0x1
100edc7e4:     	str	x8, [x22]
100edc7e8:     	str	x0, [sp, #0x100]
100edc7ec:     	b.eq	0x100edc8b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x570>
100edc7f0:     	ldr	x8, [x23]
100edc7f4:     	subs	x8, x8, #0x1
100edc7f8:     	str	x8, [x23]
100edc7fc:     	b.eq	0x100edc8dc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x594>
100edc800:     	cbz	x15, 0x100edc8f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5ac>
100edc804:     	cmp	x15, x19
100edc808:     	b.eq	0x100edd018 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xcd0>
100edc80c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edc810:     	ldr	x8, [x8, #0x380]
100edc814:     	cmp	x15, x8
100edc818:     	b.eq	0x100edd1b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xe70>
100edc81c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edc820:     	ldr	x8, [x8, #0x388]
100edc824:     	cmp	x15, x8
100edc828:     	b.eq	0x100edd1b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xe70>
100edc82c:     	ldr	x8, [x15, #0x8]
100edc830:     	ldr	x9, [x8, #0x60]
100edc834:     	cbz	x9, 0x100edcfd4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xc8c>
100edc838:     	ldr	x9, [x9, #0x48]
100edc83c:     	cbz	x9, 0x100edcfd4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xc8c>
100edc840:     	ldr	x0, [sp, #0x100]
100edc844:     	blr	x9
100edc848:     	sxtw	x0, w0
100edc84c:     	b	0x100edd00c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xcc4>
100edc850:     	ldr	q0, [x20, #0x60]
100edc854:     	stur	q0, [x29, #-0xc0]
100edc858:     	ldr	x8, [x20, #0x70]
100edc85c:     	stur	x8, [x29, #-0xb0]
100edc860:     	stp	xzr, xzr, [x20, #0x68]
100edc864:     	str	xzr, [x20, #0x60]
100edc868:     	ldr	x8, [x22]
100edc86c:     	subs	x8, x8, #0x1
100edc870:     	str	x8, [x22]
100edc874:     	b.ne	0x100edc888 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x540>
100edc878:     	ldr	x8, [x22, #0x8]
100edc87c:     	ldr	x8, [x8, #0x30]
100edc880:     	mov	x0, x22
100edc884:     	blr	x8
100edc888:     	mov	x13, #0x0               ; =0
100edc88c:     	mov	x11, #0x0               ; =0
100edc890:     	mov	x27, #0x0               ; =0
100edc894:     	mov	x14, #0x0               ; =0
100edc898:     	mov	x12, #0x0               ; =0
100edc89c:     	mov	x10, #0x0               ; =0
100edc8a0:     	mov	x25, #0x0               ; =0
100edc8a4:     	mov	x19, #0x0               ; =0
100edc8a8:     	mov	x9, #0x0                ; =0
100edc8ac:     	mov	x22, #0x0               ; =0
100edc8b0:     	mov	x15, #0x0               ; =0
100edc8b4:     	b	0x100edc934 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5ec>
100edc8b8:     	ldr	x8, [x22, #0x8]
100edc8bc:     	ldr	x8, [x8, #0x30]
100edc8c0:     	mov	x0, x22
100edc8c4:     	blr	x8
100edc8c8:     	ldr	x15, [sp, #0x100]
100edc8cc:     	ldr	x8, [x23]
100edc8d0:     	subs	x8, x8, #0x1
100edc8d4:     	str	x8, [x23]
100edc8d8:     	b.ne	0x100edc800 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x4b8>
100edc8dc:     	ldr	x8, [x23, #0x8]
100edc8e0:     	ldr	x8, [x8, #0x30]
100edc8e4:     	mov	x0, x23
100edc8e8:     	blr	x8
100edc8ec:     	ldr	x15, [sp, #0x100]
100edc8f0:     	cbnz	x15, 0x100edc804 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x4bc>
100edc8f4:     	mov	x13, #0x0               ; =0
100edc8f8:     	mov	x11, #0x0               ; =0
100edc8fc:     	mov	x27, #0x0               ; =0
100edc900:     	mov	x14, #0x0               ; =0
100edc904:     	mov	x12, #0x0               ; =0
100edc908:     	mov	x10, #0x0               ; =0
100edc90c:     	mov	x25, #0x0               ; =0
100edc910:     	mov	x19, #0x0               ; =0
100edc914:     	mov	x9, #0x0                ; =0
100edc918:     	mov	x22, #0x0               ; =0
100edc91c:     	ldr	q0, [x20, #0x60]
100edc920:     	stur	q0, [x29, #-0xc0]
100edc924:     	ldr	x8, [x20, #0x70]
100edc928:     	stur	x8, [x29, #-0xb0]
100edc92c:     	stp	xzr, xzr, [x20, #0x68]
100edc930:     	str	xzr, [x20, #0x60]
100edc934:     	mov	w1, #0xaa               ; =170
100edc938:     	ldur	x28, [x29, #-0xb0]
100edc93c:     	stp	x13, x12, [sp, #0xf8]
100edc940:     	cbz	x28, 0x100edc998 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x650>
100edc944:     	ldr	x8, [x28, #0x18]
100edc948:     	cmp	x8, x21
100edc94c:     	b.eq	0x100edca20 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x6d8>
100edc950:     	str	x14, [sp, #0xf0]
100edc954:     	mov	x0, x21
100edc958:     	mov	x23, x27
100edc95c:     	mov	x20, x11
100edc960:     	mov	x27, x10
100edc964:     	mov	x26, x25
100edc968:     	mov	x25, x19
100edc96c:     	mov	x19, x9
100edc970:     	mov	x24, x22
100edc974:     	mov	x22, x15
100edc978:     	bl	0x102443930 <_MAKE_TRACEBACK>
100edc97c:     	str	x28, [x0, #0x10]
100edc980:     	ldr	x8, [x28]
100edc984:     	add	x8, x8, #0x1
100edc988:     	str	x8, [x28]
100edc98c:     	ldur	x8, [x29, #-0xb0]
100edc990:     	cbnz	x8, 0x100edc9cc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x684>
100edc994:     	b	0x100edc9f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x6ac>
100edc998:     	str	x14, [sp, #0xf0]
100edc99c:     	mov	x0, x21
100edc9a0:     	mov	x23, x27
100edc9a4:     	mov	x20, x11
100edc9a8:     	mov	x27, x10
100edc9ac:     	mov	x26, x25
100edc9b0:     	mov	x25, x19
100edc9b4:     	mov	x19, x9
100edc9b8:     	mov	x24, x22
100edc9bc:     	mov	x22, x15
100edc9c0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100edc9c4:     	ldur	x8, [x29, #-0xb0]
100edc9c8:     	cbz	x8, 0x100edc9f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x6ac>
100edc9cc:     	ldr	x9, [x8]
100edc9d0:     	subs	x9, x9, #0x1
100edc9d4:     	str	x9, [x8]
100edc9d8:     	b.ne	0x100edc9f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x6ac>
100edc9dc:     	ldr	x9, [x8, #0x8]
100edc9e0:     	ldr	x9, [x9, #0x30]
100edc9e4:     	mov	x28, x0
100edc9e8:     	mov	x0, x8
100edc9ec:     	blr	x9
100edc9f0:     	mov	x0, x28
100edc9f4:     	stur	x0, [x29, #-0xb0]
100edc9f8:     	mov	x15, x22
100edc9fc:     	mov	x22, x24
100edca00:     	mov	x9, x19
100edca04:     	mov	x19, x25
100edca08:     	mov	x25, x26
100edca0c:     	mov	x10, x27
100edca10:     	mov	x11, x20
100edca14:     	mov	x27, x23
100edca18:     	ldp	x13, x12, [sp, #0xf8]
100edca1c:     	ldr	x14, [sp, #0xf0]
100edca20:     	stp	x11, x13, [sp, #0x98]
100edca24:     	str	x11, [sp, #0xf0]
100edca28:     	str	x27, [sp, #0xe0]
100edca2c:     	stp	x14, x27, [sp, #0x88]
100edca30:     	mov	x20, x14
100edca34:     	stp	x10, x12, [sp, #0x78]
100edca38:     	mov	x27, x10
100edca3c:     	mov	x26, x25
100edca40:     	stp	x19, x25, [sp, #0x68]
100edca44:     	mov	x25, x19
100edca48:     	mov	x19, x9
100edca4c:     	stp	x22, x9, [sp, #0x58]
100edca50:     	mov	x24, x22
100edca54:     	mov	x22, x15
100edca58:     	ldp	x8, x9, [sp, #0x110]
100edca5c:     	stp	x9, x15, [sp, #0x48]
100edca60:     	ldr	x23, [sp, #0xd8]
100edca64:     	ldr	x28, [sp, #0xe8]
100edca68:     	stp	x28, x23, [sp, #0x38]
100edca6c:     	str	x8, [sp, #0x30]
100edca70:     	ldr	x9, [sp, #0x120]
100edca74:     	ldr	x8, [sp, #0x130]
100edca78:     	stp	x8, x9, [sp, #0x20]
100edca7c:     	ldr	x9, [sp, #0x108]
100edca80:     	ldr	x8, [sp, #0x138]
100edca84:     	stp	x8, x9, [sp, #0x10]
100edca88:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
100edca8c:     	add	x1, x1, #0x314
100edca90:     	ldp	x9, x8, [sp, #0x140]
100edca94:     	stp	x8, x9, [sp]
100edca98:     	mov	x0, x21
100edca9c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100edcaa0:     	adrp	x9, 0x102626000 <__MergedGlobals.72+0x140>
100edcaa4:     	ldr	x0, [x9, #0xe78]
100edcaa8:     	cmp	x21, x0
100edcaac:     	b.ne	0x100edcad4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x78c>
100edcab0:     	ldr	x8, [x0]
100edcab4:     	subs	x8, x8, #0x1
100edcab8:     	str	x8, [x0]
100edcabc:     	b.ne	0x100edcad0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x788>
100edcac0:     	ldr	x8, [x0, #0x8]
100edcac4:     	ldr	x8, [x8, #0x30]
100edcac8:     	blr	x8
100edcacc:     	adrp	x9, 0x102626000 <__MergedGlobals.72+0x140>
100edcad0:     	str	xzr, [x9, #0xe78]
100edcad4:     	ldr	x8, [sp, #0x128]
100edcad8:     	ldr	x8, [x8, #0x38]
100edcadc:     	ldr	x9, [x8, #0x8]
100edcae0:     	ldp	x21, x9, [x9, #0x28]
100edcae4:     	str	x9, [x8, #0x8]
100edcae8:     	mov	w8, #-0x1               ; =-1
100edcaec:     	str	w8, [x21, #0x40]
100edcaf0:     	ldr	x0, [x21, #0x10]
100edcaf4:     	cbz	x0, 0x100edcb0c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x7c4>
100edcaf8:     	str	xzr, [x21, #0x10]
100edcafc:     	ldr	x8, [x0]
100edcb00:     	subs	x8, x8, #0x1
100edcb04:     	str	x8, [x0]
100edcb08:     	b.eq	0x100edcfb4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xc6c>
100edcb0c:     	ldr	x8, [x21]
100edcb10:     	subs	x8, x8, #0x1
100edcb14:     	str	x8, [x21]
100edcb18:     	b.ne	0x100edcb2c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x7e4>
100edcb1c:     	ldr	x8, [x21, #0x8]
100edcb20:     	ldr	x8, [x8, #0x30]
100edcb24:     	mov	x0, x21
100edcb28:     	blr	x8
100edcb2c:     	str	xzr, [x21, #0x88]
100edcb30:     	ldur	q0, [x29, #-0xc0]
100edcb34:     	str	q0, [sp, #0x150]
100edcb38:     	ldur	x8, [x29, #-0xb0]
100edcb3c:     	str	x8, [sp, #0x160]
100edcb40:     	stp	xzr, xzr, [x29, #-0xc0]
100edcb44:     	stur	xzr, [x29, #-0xb0]
100edcb48:     	cbz	x22, 0x100edcb6c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x824>
100edcb4c:     	ldr	x8, [x22]
100edcb50:     	subs	x8, x8, #0x1
100edcb54:     	str	x8, [x22]
100edcb58:     	b.ne	0x100edcb6c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x824>
100edcb5c:     	ldr	x8, [x22, #0x8]
100edcb60:     	ldr	x8, [x8, #0x30]
100edcb64:     	mov	x0, x22
100edcb68:     	blr	x8
100edcb6c:     	cbz	x24, 0x100edcb90 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x848>
100edcb70:     	ldr	x8, [x24]
100edcb74:     	subs	x8, x8, #0x1
100edcb78:     	str	x8, [x24]
100edcb7c:     	b.ne	0x100edcb90 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x848>
100edcb80:     	ldr	x8, [x24, #0x8]
100edcb84:     	ldr	x8, [x8, #0x30]
100edcb88:     	mov	x0, x24
100edcb8c:     	blr	x8
100edcb90:     	cbz	x19, 0x100edcbb4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x86c>
100edcb94:     	ldr	x8, [x19]
100edcb98:     	subs	x8, x8, #0x1
100edcb9c:     	str	x8, [x19]
100edcba0:     	b.ne	0x100edcbb4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x86c>
100edcba4:     	ldr	x8, [x19, #0x8]
100edcba8:     	ldr	x8, [x8, #0x30]
100edcbac:     	mov	x0, x19
100edcbb0:     	blr	x8
100edcbb4:     	cbz	x25, 0x100edcbd8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x890>
100edcbb8:     	ldr	x8, [x25]
100edcbbc:     	subs	x8, x8, #0x1
100edcbc0:     	str	x8, [x25]
100edcbc4:     	b.ne	0x100edcbd8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x890>
100edcbc8:     	ldr	x8, [x25, #0x8]
100edcbcc:     	ldr	x8, [x8, #0x30]
100edcbd0:     	mov	x0, x25
100edcbd4:     	blr	x8
100edcbd8:     	cbz	x26, 0x100edcbfc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x8b4>
100edcbdc:     	ldr	x8, [x26]
100edcbe0:     	subs	x8, x8, #0x1
100edcbe4:     	str	x8, [x26]
100edcbe8:     	b.ne	0x100edcbfc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x8b4>
100edcbec:     	ldr	x8, [x26, #0x8]
100edcbf0:     	ldr	x8, [x8, #0x30]
100edcbf4:     	mov	x0, x26
100edcbf8:     	blr	x8
100edcbfc:     	ldr	x19, [sp, #0xf0]
100edcc00:     	ldr	x22, [sp, #0x100]
100edcc04:     	mov	x24, x20
100edcc08:     	cbz	x27, 0x100edcc2c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x8e4>
100edcc0c:     	ldr	x8, [x27]
100edcc10:     	subs	x8, x8, #0x1
100edcc14:     	str	x8, [x27]
100edcc18:     	b.ne	0x100edcc2c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x8e4>
100edcc1c:     	ldr	x8, [x27, #0x8]
100edcc20:     	ldr	x8, [x8, #0x30]
100edcc24:     	mov	x0, x27
100edcc28:     	blr	x8
100edcc2c:     	ldr	x20, [sp, #0x128]
100edcc30:     	ldr	x21, [sp, #0xe0]
100edcc34:     	cbz	x22, 0x100edcc58 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x910>
100edcc38:     	ldr	x8, [x22]
100edcc3c:     	subs	x8, x8, #0x1
100edcc40:     	str	x8, [x22]
100edcc44:     	b.ne	0x100edcc58 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x910>
100edcc48:     	ldr	x8, [x22, #0x8]
100edcc4c:     	ldr	x8, [x8, #0x30]
100edcc50:     	mov	x0, x22
100edcc54:     	blr	x8
100edcc58:     	cbz	x24, 0x100edcc7c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x934>
100edcc5c:     	ldr	x8, [x24]
100edcc60:     	subs	x8, x8, #0x1
100edcc64:     	str	x8, [x24]
100edcc68:     	b.ne	0x100edcc7c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x934>
100edcc6c:     	ldr	x8, [x24, #0x8]
100edcc70:     	ldr	x8, [x8, #0x30]
100edcc74:     	mov	x0, x24
100edcc78:     	blr	x8
100edcc7c:     	ldr	x25, [sp, #0x108]
100edcc80:     	cbz	x21, 0x100edcca4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x95c>
100edcc84:     	ldr	x8, [x21]
100edcc88:     	subs	x8, x8, #0x1
100edcc8c:     	str	x8, [x21]
100edcc90:     	b.ne	0x100edcca4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x95c>
100edcc94:     	ldr	x8, [x21, #0x8]
100edcc98:     	ldr	x8, [x8, #0x30]
100edcc9c:     	mov	x0, x21
100edcca0:     	blr	x8
100edcca4:     	ldr	x21, [sp, #0x110]
100edcca8:     	ldr	x24, [sp, #0x120]
100edccac:     	ldr	x27, [sp, #0x140]
100edccb0:     	cbz	x19, 0x100edccd4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x98c>
100edccb4:     	ldr	x8, [x19]
100edccb8:     	subs	x8, x8, #0x1
100edccbc:     	str	x8, [x19]
100edccc0:     	b.ne	0x100edccd4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x98c>
100edccc4:     	ldr	x8, [x19, #0x8]
100edccc8:     	ldr	x8, [x8, #0x30]
100edcccc:     	mov	x0, x19
100edccd0:     	blr	x8
100edccd4:     	ldr	x0, [sp, #0xf8]
100edccd8:     	cbz	x0, 0x100edccf8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x9b0>
100edccdc:     	ldr	x8, [x0]
100edcce0:     	subs	x8, x8, #0x1
100edcce4:     	str	x8, [x0]
100edcce8:     	b.ne	0x100edccf8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x9b0>
100edccec:     	ldr	x8, [x0, #0x8]
100edccf0:     	ldr	x8, [x8, #0x30]
100edccf4:     	blr	x8
100edccf8:     	ldr	q0, [sp, #0x150]
100edccfc:     	stur	q0, [x29, #-0xc0]
100edcd00:     	ldr	x8, [sp, #0x160]
100edcd04:     	stur	x8, [x29, #-0xb0]
100edcd08:     	ldr	x0, [sp, #0x148]
100edcd0c:     	ldr	x8, [x0]
100edcd10:     	subs	x8, x8, #0x1
100edcd14:     	str	x8, [x0]
100edcd18:     	ldr	x22, [sp, #0x130]
100edcd1c:     	b.eq	0x100edce7c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xb34>
100edcd20:     	ldr	x8, [x27]
100edcd24:     	subs	x8, x8, #0x1
100edcd28:     	str	x8, [x27]
100edcd2c:     	ldr	x26, [sp, #0x138]
100edcd30:     	b.eq	0x100edce9c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xb54>
100edcd34:     	ldr	x8, [x26]
100edcd38:     	subs	x8, x8, #0x1
100edcd3c:     	str	x8, [x26]
100edcd40:     	b.eq	0x100edcebc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xb74>
100edcd44:     	ldr	x8, [x25]
100edcd48:     	subs	x8, x8, #0x1
100edcd4c:     	str	x8, [x25]
100edcd50:     	b.eq	0x100edcedc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xb94>
100edcd54:     	ldr	x8, [x22]
100edcd58:     	subs	x8, x8, #0x1
100edcd5c:     	str	x8, [x22]
100edcd60:     	b.eq	0x100edcefc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xbb4>
100edcd64:     	ldr	x8, [x24]
100edcd68:     	subs	x8, x8, #0x1
100edcd6c:     	str	x8, [x24]
100edcd70:     	b.eq	0x100edcf1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xbd4>
100edcd74:     	ldr	x8, [x21]
100edcd78:     	subs	x8, x8, #0x1
100edcd7c:     	str	x8, [x21]
100edcd80:     	ldr	x19, [sp, #0x118]
100edcd84:     	b.eq	0x100edcf40 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xbf8>
100edcd88:     	ldr	x8, [x28]
100edcd8c:     	subs	x8, x8, #0x1
100edcd90:     	str	x8, [x28]
100edcd94:     	b.eq	0x100edcf60 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xc18>
100edcd98:     	ldr	x8, [x23]
100edcd9c:     	subs	x8, x8, #0x1
100edcda0:     	str	x8, [x23]
100edcda4:     	b.eq	0x100edcf80 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xc38>
100edcda8:     	ldr	x8, [x19]
100edcdac:     	subs	x8, x8, #0x1
100edcdb0:     	str	x8, [x19]
100edcdb4:     	b.eq	0x100edcfa0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xc58>
100edcdb8:     	ldur	x8, [x29, #-0xb0]
100edcdbc:     	ldp	x0, x21, [x20, #0x60]
100edcdc0:     	ldr	x19, [x20, #0x70]
100edcdc4:     	ldur	q0, [x29, #-0xc0]
100edcdc8:     	str	q0, [x20, #0x60]
100edcdcc:     	str	x8, [x20, #0x70]
100edcdd0:     	cbz	x0, 0x100edcdf0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xaa8>
100edcdd4:     	ldr	x8, [x0]
100edcdd8:     	subs	x8, x8, #0x1
100edcddc:     	str	x8, [x0]
100edcde0:     	b.ne	0x100edcdf0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xaa8>
100edcde4:     	ldr	x8, [x0, #0x8]
100edcde8:     	ldr	x8, [x8, #0x30]
100edcdec:     	blr	x8
100edcdf0:     	cbz	x21, 0x100edce14 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xacc>
100edcdf4:     	ldr	x8, [x21]
100edcdf8:     	subs	x8, x8, #0x1
100edcdfc:     	str	x8, [x21]
100edce00:     	b.ne	0x100edce14 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xacc>
100edce04:     	ldr	x8, [x21, #0x8]
100edce08:     	ldr	x8, [x8, #0x30]
100edce0c:     	mov	x0, x21
100edce10:     	blr	x8
100edce14:     	mov	x0, #0x0                ; =0
100edce18:     	cbz	x19, 0x100edce44 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xafc>
100edce1c:     	ldr	x8, [x19]
100edce20:     	subs	x8, x8, #0x1
100edce24:     	str	x8, [x19]
100edce28:     	b.ne	0x100edce44 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xafc>
100edce2c:     	ldr	x8, [x19, #0x8]
100edce30:     	ldr	x8, [x8, #0x30]
100edce34:     	mov	x20, x0
100edce38:     	mov	x0, x19
100edce3c:     	blr	x8
100edce40:     	mov	x0, x20
100edce44:     	ldur	x8, [x29, #-0x60]
100edce48:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edce4c:     	ldr	x9, [x9, #0x10]
100edce50:     	ldr	x9, [x9]
100edce54:     	cmp	x9, x8
100edce58:     	b.ne	0x100ede1c4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1e7c>
100edce5c:     	add	sp, sp, #0x240
100edce60:     	ldp	x29, x30, [sp, #0x50]
100edce64:     	ldp	x20, x19, [sp, #0x40]
100edce68:     	ldp	x22, x21, [sp, #0x30]
100edce6c:     	ldp	x24, x23, [sp, #0x20]
100edce70:     	ldp	x26, x25, [sp, #0x10]
100edce74:     	ldp	x28, x27, [sp], #0x60
100edce78:     	ret
100edce7c:     	ldr	x8, [x0, #0x8]
100edce80:     	ldr	x8, [x8, #0x30]
100edce84:     	blr	x8
100edce88:     	ldr	x8, [x27]
100edce8c:     	subs	x8, x8, #0x1
100edce90:     	str	x8, [x27]
100edce94:     	ldr	x26, [sp, #0x138]
100edce98:     	b.ne	0x100edcd34 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x9ec>
100edce9c:     	ldr	x8, [x27, #0x8]
100edcea0:     	ldr	x8, [x8, #0x30]
100edcea4:     	mov	x0, x27
100edcea8:     	blr	x8
100edceac:     	ldr	x8, [x26]
100edceb0:     	subs	x8, x8, #0x1
100edceb4:     	str	x8, [x26]
100edceb8:     	b.ne	0x100edcd44 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x9fc>
100edcebc:     	ldr	x8, [x26, #0x8]
100edcec0:     	ldr	x8, [x8, #0x30]
100edcec4:     	mov	x0, x26
100edcec8:     	blr	x8
100edcecc:     	ldr	x8, [x25]
100edced0:     	subs	x8, x8, #0x1
100edced4:     	str	x8, [x25]
100edced8:     	b.ne	0x100edcd54 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xa0c>
100edcedc:     	ldr	x8, [x25, #0x8]
100edcee0:     	ldr	x8, [x8, #0x30]
100edcee4:     	mov	x0, x25
100edcee8:     	blr	x8
100edceec:     	ldr	x8, [x22]
100edcef0:     	subs	x8, x8, #0x1
100edcef4:     	str	x8, [x22]
100edcef8:     	b.ne	0x100edcd64 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xa1c>
100edcefc:     	ldr	x8, [x22, #0x8]
100edcf00:     	ldr	x8, [x8, #0x30]
100edcf04:     	mov	x0, x22
100edcf08:     	blr	x8
100edcf0c:     	ldr	x8, [x24]
100edcf10:     	subs	x8, x8, #0x1
100edcf14:     	str	x8, [x24]
100edcf18:     	b.ne	0x100edcd74 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xa2c>
100edcf1c:     	ldr	x8, [x24, #0x8]
100edcf20:     	ldr	x8, [x8, #0x30]
100edcf24:     	mov	x0, x24
100edcf28:     	blr	x8
100edcf2c:     	ldr	x8, [x21]
100edcf30:     	subs	x8, x8, #0x1
100edcf34:     	str	x8, [x21]
100edcf38:     	ldr	x19, [sp, #0x118]
100edcf3c:     	b.ne	0x100edcd88 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xa40>
100edcf40:     	ldr	x8, [x21, #0x8]
100edcf44:     	ldr	x8, [x8, #0x30]
100edcf48:     	mov	x0, x21
100edcf4c:     	blr	x8
100edcf50:     	ldr	x8, [x28]
100edcf54:     	subs	x8, x8, #0x1
100edcf58:     	str	x8, [x28]
100edcf5c:     	b.ne	0x100edcd98 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xa50>
100edcf60:     	ldr	x8, [x28, #0x8]
100edcf64:     	ldr	x8, [x8, #0x30]
100edcf68:     	mov	x0, x28
100edcf6c:     	blr	x8
100edcf70:     	ldr	x8, [x23]
100edcf74:     	subs	x8, x8, #0x1
100edcf78:     	str	x8, [x23]
100edcf7c:     	b.ne	0x100edcda8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xa60>
100edcf80:     	ldr	x8, [x23, #0x8]
100edcf84:     	ldr	x8, [x8, #0x30]
100edcf88:     	mov	x0, x23
100edcf8c:     	blr	x8
100edcf90:     	ldr	x8, [x19]
100edcf94:     	subs	x8, x8, #0x1
100edcf98:     	str	x8, [x19]
100edcf9c:     	b.ne	0x100edcdb8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xa70>
100edcfa0:     	ldr	x8, [x19, #0x8]
100edcfa4:     	ldr	x8, [x8, #0x30]
100edcfa8:     	mov	x0, x19
100edcfac:     	blr	x8
100edcfb0:     	b	0x100edcdb8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xa70>
100edcfb4:     	ldr	x8, [x0, #0x8]
100edcfb8:     	ldr	x8, [x8, #0x30]
100edcfbc:     	blr	x8
100edcfc0:     	ldr	x8, [x21]
100edcfc4:     	subs	x8, x8, #0x1
100edcfc8:     	str	x8, [x21]
100edcfcc:     	b.ne	0x100edcb2c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x7e4>
100edcfd0:     	b	0x100edcb1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x7d4>
100edcfd4:     	ldr	x9, [x8, #0x70]
100edcfd8:     	cbz	x9, 0x100edcff0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xca8>
100edcfdc:     	ldr	x9, [x9]
100edcfe0:     	cbz	x9, 0x100edcff0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xca8>
100edcfe4:     	ldr	x0, [sp, #0x100]
100edcfe8:     	blr	x9
100edcfec:     	b	0x100edd00c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xcc4>
100edcff0:     	ldr	x8, [x8, #0x68]
100edcff4:     	ldr	x15, [sp, #0x100]
100edcff8:     	cbz	x8, 0x100edd018 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xcd0>
100edcffc:     	ldr	x8, [x8]
100edd000:     	cbz	x8, 0x100edd018 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xcd0>
100edd004:     	mov	x0, x15
100edd008:     	blr	x8
100edd00c:     	cmp	x0, #0x0
100edd010:     	ldr	x15, [sp, #0x100]
100edd014:     	b.le	0x100edd0e0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xd98>
100edd018:     	mov	w8, #0xab               ; =171
100edd01c:     	str	w8, [x21, #0x28]
100edd020:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edd024:     	ldr	x2, [x8, #0xf0]
100edd028:     	mov	x0, x20
100edd02c:     	mov	x1, x15
100edd030:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100edd034:     	cbz	x0, 0x100edd08c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xd44>
100edd038:     	cmp	x0, x19
100edd03c:     	ldr	x15, [sp, #0x100]
100edd040:     	b.eq	0x100edd0d8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xd90>
100edd044:     	mov	w22, #0x0               ; =0
100edd048:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edd04c:     	ldr	x8, [x8, #0x380]
100edd050:     	cmp	x0, x8
100edd054:     	b.eq	0x100edd144 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xdfc>
100edd058:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edd05c:     	ldr	x8, [x8, #0x388]
100edd060:     	cmp	x0, x8
100edd064:     	b.eq	0x100edd144 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xdfc>
100edd068:     	ldr	x8, [x0, #0x8]
100edd06c:     	ldr	x9, [x8, #0x60]
100edd070:     	cbz	x9, 0x100edd0e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xda0>
100edd074:     	ldr	x9, [x9, #0x48]
100edd078:     	cbz	x9, 0x100edd0e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xda0>
100edd07c:     	mov	x23, x0
100edd080:     	blr	x9
100edd084:     	sxtw	x0, w0
100edd088:     	b	0x100edd11c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xdd4>
100edd08c:     	mov	x13, #0x0               ; =0
100edd090:     	mov	x11, #0x0               ; =0
100edd094:     	mov	x27, #0x0               ; =0
100edd098:     	mov	x14, #0x0               ; =0
100edd09c:     	mov	x12, #0x0               ; =0
100edd0a0:     	mov	x10, #0x0               ; =0
100edd0a4:     	mov	x25, #0x0               ; =0
100edd0a8:     	mov	x19, #0x0               ; =0
100edd0ac:     	mov	x9, #0x0                ; =0
100edd0b0:     	mov	x22, #0x0               ; =0
100edd0b4:     	ldr	q0, [x20, #0x60]
100edd0b8:     	stur	q0, [x29, #-0xc0]
100edd0bc:     	ldr	x8, [x20, #0x70]
100edd0c0:     	stur	x8, [x29, #-0xb0]
100edd0c4:     	stp	xzr, xzr, [x20, #0x68]
100edd0c8:     	str	xzr, [x20, #0x60]
100edd0cc:     	mov	w1, #0xab               ; =171
100edd0d0:     	ldr	x15, [sp, #0x100]
100edd0d4:     	b	0x100edc938 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5f0>
100edd0d8:     	mov	w22, #0x1               ; =1
100edd0dc:     	b	0x100edd144 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xdfc>
100edd0e0:     	cbnz	x0, 0x100edd170 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xe28>
100edd0e4:     	b	0x100edd1b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xe70>
100edd0e8:     	ldr	x9, [x8, #0x70]
100edd0ec:     	cbz	x9, 0x100edd104 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xdbc>
100edd0f0:     	ldr	x9, [x9]
100edd0f4:     	cbz	x9, 0x100edd104 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xdbc>
100edd0f8:     	mov	x23, x0
100edd0fc:     	blr	x9
100edd100:     	b	0x100edd11c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xdd4>
100edd104:     	ldr	x8, [x8, #0x68]
100edd108:     	cbz	x8, 0x100edd13c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xdf4>
100edd10c:     	ldr	x8, [x8]
100edd110:     	cbz	x8, 0x100edd13c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xdf4>
100edd114:     	mov	x23, x0
100edd118:     	blr	x8
100edd11c:     	cmp	x0, #0x0
100edd120:     	ldr	x15, [sp, #0x100]
100edd124:     	b.le	0x100edd130 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xde8>
100edd128:     	mov	w22, #0x1               ; =1
100edd12c:     	b	0x100edd134 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xdec>
100edd130:     	csetm	w22, ne
100edd134:     	mov	x0, x23
100edd138:     	b	0x100edd144 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xdfc>
100edd13c:     	mov	w22, #0x1               ; =1
100edd140:     	ldr	x15, [sp, #0x100]
100edd144:     	ldr	x8, [x0]
100edd148:     	subs	x8, x8, #0x1
100edd14c:     	str	x8, [x0]
100edd150:     	b.ne	0x100edd164 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xe1c>
100edd154:     	ldr	x8, [x0, #0x8]
100edd158:     	ldr	x8, [x8, #0x30]
100edd15c:     	blr	x8
100edd160:     	ldr	x15, [sp, #0x100]
100edd164:     	cbz	w22, 0x100edd1b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xe70>
100edd168:     	cmn	w22, #0x1
100edd16c:     	b.ne	0x100edd220 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xed8>
100edd170:     	mov	x13, #0x0               ; =0
100edd174:     	mov	x11, #0x0               ; =0
100edd178:     	mov	x27, #0x0               ; =0
100edd17c:     	mov	x14, #0x0               ; =0
100edd180:     	mov	x12, #0x0               ; =0
100edd184:     	mov	x10, #0x0               ; =0
100edd188:     	mov	x25, #0x0               ; =0
100edd18c:     	mov	x19, #0x0               ; =0
100edd190:     	mov	x9, #0x0                ; =0
100edd194:     	mov	x22, #0x0               ; =0
100edd198:     	ldr	q0, [x20, #0x60]
100edd19c:     	stur	q0, [x29, #-0xc0]
100edd1a0:     	ldr	x8, [x20, #0x70]
100edd1a4:     	stur	x8, [x29, #-0xb0]
100edd1a8:     	stp	xzr, xzr, [x20, #0x68]
100edd1ac:     	str	xzr, [x20, #0x60]
100edd1b0:     	mov	w1, #0xab               ; =171
100edd1b4:     	b	0x100edc938 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5f0>
100edd1b8:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edd1bc:     	ldr	x2, [x8, #0xf8]
100edd1c0:     	mov	w8, #0xac               ; =172
100edd1c4:     	str	w8, [x21, #0x28]
100edd1c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edd1cc:     	ldr	x8, [x8, #0x1e8]
100edd1d0:     	ldr	x1, [x8]
100edd1d4:     	mov	x0, x20
100edd1d8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100edd1dc:     	stur	x0, [x29, #-0xc0]
100edd1e0:     	sub	x1, x29, #0xc0
100edd1e4:     	mov	x0, x20
100edd1e8:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100edd1ec:     	mov	w1, #0xac               ; =172
100edd1f0:     	ldr	x15, [sp, #0x100]
100edd1f4:     	mov	x13, #0x0               ; =0
100edd1f8:     	mov	x11, #0x0               ; =0
100edd1fc:     	mov	x27, #0x0               ; =0
100edd200:     	mov	x14, #0x0               ; =0
100edd204:     	mov	x12, #0x0               ; =0
100edd208:     	mov	x10, #0x0               ; =0
100edd20c:     	mov	x25, #0x0               ; =0
100edd210:     	mov	x19, #0x0               ; =0
100edd214:     	mov	x9, #0x0                ; =0
100edd218:     	mov	x22, #0x0               ; =0
100edd21c:     	b	0x100edc938 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5f0>
100edd220:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100edd224:     	ldr	x22, [x8, #0xeb8]
100edd228:     	ldr	x23, [x24]
100edd22c:     	ldr	x2, [x22, #0x18]
100edd230:     	cmn	x2, #0x1
100edd234:     	b.ne	0x100edd250 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xf08>
100edd238:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edd23c:     	ldr	x8, [x8, #0x2c0]
100edd240:     	ldr	x8, [x8, #0x78]
100edd244:     	mov	x0, x22
100edd248:     	blr	x8
100edd24c:     	mov	x2, x0
100edd250:     	ldr	x8, [x23, #0x20]
100edd254:     	ldrb	w8, [x8, #0xa]
100edd258:     	cbz	w8, 0x100ede0d0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1d88>
100edd25c:     	sub	x3, x29, #0x80
100edd260:     	mov	x0, x23
100edd264:     	mov	x1, x22
100edd268:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100edd26c:     	ldur	x8, [x29, #-0x80]
100edd270:     	cbz	x8, 0x100ede0e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1da0>
100edd274:     	ldr	x22, [x8]
100edd278:     	cbz	x22, 0x100ede0e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1da0>
100edd27c:     	adrp	x19, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100edd280:     	add	x19, x19, #0xf78
100edd284:     	ldr	x25, [x19, #0x28]
100edd288:     	bl	0x100ed41c8 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_finite_number>
100edd28c:     	cbz	x0, 0x100ede0ec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1da4>
100edd290:     	mov	x1, x0
100edd294:     	mov	w27, #0xae              ; =174
100edd298:     	str	w27, [x21, #0x28]
100edd29c:     	mov	x0, x20
100edd2a0:     	ldr	x2, [sp, #0x140]
100edd2a4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100edd2a8:     	cbz	x0, 0x100edd648 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1300>
100edd2ac:     	mov	x23, x0
100edd2b0:     	str	w27, [x21, #0x28]
100edd2b4:     	stp	x25, x0, [x29, #-0x80]
100edd2b8:     	sub	x2, x29, #0x80
100edd2bc:     	mov	x0, x20
100edd2c0:     	mov	x1, x22
100edd2c4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100edd2c8:     	mov	x22, x0
100edd2cc:     	ldr	x8, [x23]
100edd2d0:     	subs	x8, x8, #0x1
100edd2d4:     	str	x8, [x23]
100edd2d8:     	b.ne	0x100edd2ec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xfa4>
100edd2dc:     	ldr	x8, [x23, #0x8]
100edd2e0:     	ldr	x8, [x8, #0x30]
100edd2e4:     	mov	x0, x23
100edd2e8:     	blr	x8
100edd2ec:     	ldr	x15, [sp, #0x100]
100edd2f0:     	cbz	x22, 0x100edd694 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x134c>
100edd2f4:     	str	x22, [sp, #0xf8]
100edd2f8:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100edd2fc:     	ldr	x22, [x8, #0xeb8]
100edd300:     	ldr	x23, [x24]
100edd304:     	ldr	x2, [x22, #0x18]
100edd308:     	cmn	x2, #0x1
100edd30c:     	b.ne	0x100edd328 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xfe0>
100edd310:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edd314:     	ldr	x8, [x8, #0x2c0]
100edd318:     	ldr	x8, [x8, #0x78]
100edd31c:     	mov	x0, x22
100edd320:     	blr	x8
100edd324:     	mov	x2, x0
100edd328:     	ldr	x8, [x23, #0x20]
100edd32c:     	ldrb	w8, [x8, #0xa]
100edd330:     	cbz	w8, 0x100ede12c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1de4>
100edd334:     	sub	x3, x29, #0x80
100edd338:     	mov	x0, x23
100edd33c:     	mov	x1, x22
100edd340:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100edd344:     	ldur	x8, [x29, #-0x80]
100edd348:     	cbz	x8, 0x100ede144 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1dfc>
100edd34c:     	ldr	x22, [x8]
100edd350:     	cbz	x22, 0x100ede144 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1dfc>
100edd354:     	bl	0x100ed41c8 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_finite_number>
100edd358:     	cbz	x0, 0x100ede148 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1e00>
100edd35c:     	mov	x1, x0
100edd360:     	mov	w25, #0xaf              ; =175
100edd364:     	str	w25, [x21, #0x28]
100edd368:     	ldr	x8, [sp, #0x138]
100edd36c:     	ldr	x24, [sp, #0xf8]
100edd370:     	stp	x8, x24, [x29, #-0x80]
100edd374:     	sub	x2, x29, #0x80
100edd378:     	mov	x0, x20
100edd37c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100edd380:     	cbz	x0, 0x100edd6d8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1390>
100edd384:     	mov	x23, x0
100edd388:     	str	w25, [x21, #0x28]
100edd38c:     	stp	x24, x0, [x29, #-0x80]
100edd390:     	sub	x2, x29, #0x80
100edd394:     	mov	x0, x20
100edd398:     	mov	x1, x22
100edd39c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100edd3a0:     	ldr	x8, [x23]
100edd3a4:     	subs	x8, x8, #0x1
100edd3a8:     	str	x8, [x23]
100edd3ac:     	str	x0, [sp, #0xd0]
100edd3b0:     	b.ne	0x100edd3c8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1080>
100edd3b4:     	ldr	x8, [x23, #0x8]
100edd3b8:     	ldr	x8, [x8, #0x30]
100edd3bc:     	mov	x0, x23
100edd3c0:     	blr	x8
100edd3c4:     	ldr	x0, [sp, #0xd0]
100edd3c8:     	cbz	x0, 0x100edd724 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x13dc>
100edd3cc:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100edd3d0:     	ldr	x0, [x8, #0xeb8]
100edd3d4:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100edd3d8:     	mov	x22, x0
100edd3dc:     	ldr	x24, [x19, #0x38]
100edd3e0:     	bl	0x100ed41c8 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_finite_number>
100edd3e4:     	cbz	x0, 0x100ede1c8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1e80>
100edd3e8:     	mov	x1, x0
100edd3ec:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edd3f0:     	ldr	x8, [x8, #0x100]
100edd3f4:     	mov	w25, #0xb0              ; =176
100edd3f8:     	str	w25, [x21, #0x28]
100edd3fc:     	ldr	x9, [sp, #0x130]
100edd400:     	stp	x9, x8, [x29, #-0x80]
100edd404:     	sub	x2, x29, #0x80
100edd408:     	mov	x0, x20
100edd40c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100edd410:     	cbz	x0, 0x100edd788 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1440>
100edd414:     	mov	x23, x0
100edd418:     	str	w25, [x21, #0x28]
100edd41c:     	stp	x24, x0, [x29, #-0x80]
100edd420:     	sub	x2, x29, #0x80
100edd424:     	mov	x0, x20
100edd428:     	mov	x1, x22
100edd42c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100edd430:     	mov	x19, x0
100edd434:     	ldr	x8, [x23]
100edd438:     	subs	x8, x8, #0x1
100edd43c:     	str	x8, [x23]
100edd440:     	b.ne	0x100edd454 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x110c>
100edd444:     	ldr	x8, [x23, #0x8]
100edd448:     	ldr	x8, [x8, #0x30]
100edd44c:     	mov	x0, x23
100edd450:     	blr	x8
100edd454:     	ldr	x22, [sp, #0xf8]
100edd458:     	cbz	x19, 0x100edd7c8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1480>
100edd45c:     	bl	0x100edf700 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$build_person_keyframe_sample_times>
100edd460:     	cbz	x0, 0x100ede224 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1edc>
100edd464:     	mov	x23, x0
100edd468:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100edd46c:     	add	x8, x8, #0xf78
100edd470:     	ldr	x0, [x8, #0x38]
100edd474:     	mov	x1, x19
100edd478:     	bl	0x10242beb4 <_BINARY_OPERATION_TRUEDIV_OBJECT_FLOAT_OBJECT>
100edd47c:     	cbz	x0, 0x100edd80c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x14c4>
100edd480:     	mov	x22, x0
100edd484:     	mov	w8, #0xb1               ; =177
100edd488:     	str	w8, [x21, #0x28]
100edd48c:     	ldr	x9, [sp, #0xf8]
100edd490:     	ldr	x8, [sp, #0xd0]
100edd494:     	stp	x9, x8, [x29, #-0xa0]
100edd498:     	ldr	x8, [sp, #0xe8]
100edd49c:     	stp	x28, x8, [x29, #-0x80]
100edd4a0:     	stur	x0, [x29, #-0x70]
100edd4a4:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edd4a8:     	ldr	x4, [x8, #0x110]
100edd4ac:     	sub	x2, x29, #0xa0
100edd4b0:     	sub	x3, x29, #0x80
100edd4b4:     	mov	x0, x20
100edd4b8:     	mov	x1, x23
100edd4bc:     	bl	0x10241bfa0 <_CALL_FUNCTION_WITH_ARGS2_KW_SPLIT>
100edd4c0:     	mov	x25, x0
100edd4c4:     	ldr	x8, [x22]
100edd4c8:     	subs	x8, x8, #0x1
100edd4cc:     	str	x8, [x22]
100edd4d0:     	b.ne	0x100edd4e4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x119c>
100edd4d4:     	ldr	x8, [x22, #0x8]
100edd4d8:     	ldr	x8, [x8, #0x30]
100edd4dc:     	mov	x0, x22
100edd4e0:     	blr	x8
100edd4e4:     	cbz	x25, 0x100edd848 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1500>
100edd4e8:     	mov	x0, x20
100edd4ec:     	mov	x1, #0x0                ; =0
100edd4f0:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100edd4f4:     	str	x0, [sp, #0xc8]
100edd4f8:     	mov	w8, #0xba               ; =186
100edd4fc:     	str	w8, [x21, #0x28]
100edd500:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edd504:     	ldr	x1, [x1, #0xa8]
100edd508:     	mov	x0, x20
100edd50c:     	mov	x2, x25
100edd510:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100edd514:     	cbnz	x0, 0x100edd91c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x15d4>
100edd518:     	str	xzr, [sp, #0xf0]
100edd51c:     	mov	x27, #0x0               ; =0
100edd520:     	mov	x24, #0x0               ; =0
100edd524:     	mov	x28, #0x0               ; =0
100edd528:     	ldr	q0, [x20, #0x60]
100edd52c:     	stur	q0, [x29, #-0xc0]
100edd530:     	ldr	x8, [x20, #0x70]
100edd534:     	stur	x8, [x29, #-0xb0]
100edd538:     	stp	xzr, xzr, [x20, #0x68]
100edd53c:     	str	xzr, [x20, #0x60]
100edd540:     	mov	w1, #0xba               ; =186
100edd544:     	ldur	q0, [x29, #-0xc0]
100edd548:     	stur	q0, [x29, #-0x100]
100edd54c:     	ldur	x8, [x29, #-0xb0]
100edd550:     	stur	x8, [x29, #-0xf0]
100edd554:     	stp	xzr, xzr, [x29, #-0xb8]
100edd558:     	stur	xzr, [x29, #-0xc0]
100edd55c:     	ldr	x26, [x20, #0x140]
100edd560:     	cbz	x26, 0x100edd570 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1228>
100edd564:     	ldr	x8, [x26]
100edd568:     	add	x8, x8, #0x1
100edd56c:     	str	x8, [x26]
100edd570:     	ldur	x23, [x29, #-0xf0]
100edd574:     	mov	x0, x21
100edd578:     	bl	0x102443930 <_MAKE_TRACEBACK>
100edd57c:     	cbz	x23, 0x100edd590 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1248>
100edd580:     	str	x23, [x0, #0x10]
100edd584:     	ldr	x8, [x23]
100edd588:     	add	x8, x8, #0x1
100edd58c:     	str	x8, [x23]
100edd590:     	ldur	x8, [x29, #-0xf0]
100edd594:     	cbz	x8, 0x100edd5c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1278>
100edd598:     	ldr	x9, [x8]
100edd59c:     	subs	x9, x9, #0x1
100edd5a0:     	str	x9, [x8]
100edd5a4:     	b.ne	0x100edd5c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1278>
100edd5a8:     	ldr	x9, [x8, #0x8]
100edd5ac:     	ldr	x9, [x9, #0x30]
100edd5b0:     	mov	x23, x0
100edd5b4:     	mov	x0, x8
100edd5b8:     	blr	x9
100edd5bc:     	mov	x0, x23
100edd5c0:     	stur	x0, [x29, #-0xf0]
100edd5c4:     	sub	x1, x29, #0x100
100edd5c8:     	mov	x0, x20
100edd5cc:     	bl	0x100ed1c88 <_PUBLISH_CURRENT_EXCEPTION>
100edd5d0:     	mov	w8, #0xc7               ; =199
100edd5d4:     	str	w8, [x21, #0x28]
100edd5d8:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edd5dc:     	ldr	x2, [x8, #0x180]
100edd5e0:     	mov	x0, x20
100edd5e4:     	ldr	x1, [sp, #0x100]
100edd5e8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100edd5ec:     	cbz	x0, 0x100edd888 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1540>
100edd5f0:     	ldr	x8, [x0]
100edd5f4:     	subs	x8, x8, #0x1
100edd5f8:     	str	x8, [x0]
100edd5fc:     	b.ne	0x100edd60c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x12c4>
100edd600:     	ldr	x8, [x0, #0x8]
100edd604:     	ldr	x8, [x8, #0x30]
100edd608:     	blr	x8
100edd60c:     	sub	x1, x29, #0xc0
100edd610:     	mov	x0, x20
100edd614:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100edd618:     	tbz	w0, #0x0, 0x100ede5f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22a8>
100edd61c:     	mov	w1, #0x0                ; =0
100edd620:     	ldur	x8, [x29, #-0xb0]
100edd624:     	cbz	x8, 0x100edd63c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x12f4>
100edd628:     	ldr	x9, [x8, #0x18]
100edd62c:     	cmp	x9, x21
100edd630:     	b.ne	0x100edd63c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x12f4>
100edd634:     	ldr	w8, [x8, #0x24]
100edd638:     	str	w8, [x21, #0x28]
100edd63c:     	ldr	x22, [sp, #0xf8]
100edd640:     	ldr	x20, [sp, #0x128]
100edd644:     	b	0x100edd8a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1560>
100edd648:     	mov	x13, #0x0               ; =0
100edd64c:     	mov	x11, #0x0               ; =0
100edd650:     	mov	x27, #0x0               ; =0
100edd654:     	mov	x14, #0x0               ; =0
100edd658:     	mov	x12, #0x0               ; =0
100edd65c:     	mov	x10, #0x0               ; =0
100edd660:     	mov	x25, #0x0               ; =0
100edd664:     	mov	x19, #0x0               ; =0
100edd668:     	mov	x9, #0x0                ; =0
100edd66c:     	mov	x22, #0x0               ; =0
100edd670:     	ldr	q0, [x20, #0x60]
100edd674:     	stur	q0, [x29, #-0xc0]
100edd678:     	ldr	x8, [x20, #0x70]
100edd67c:     	stur	x8, [x29, #-0xb0]
100edd680:     	stp	xzr, xzr, [x20, #0x68]
100edd684:     	str	xzr, [x20, #0x60]
100edd688:     	mov	w1, #0xae               ; =174
100edd68c:     	ldr	x15, [sp, #0x100]
100edd690:     	b	0x100edc938 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5f0>
100edd694:     	mov	x13, #0x0               ; =0
100edd698:     	mov	x11, #0x0               ; =0
100edd69c:     	mov	x27, #0x0               ; =0
100edd6a0:     	mov	x14, #0x0               ; =0
100edd6a4:     	mov	x12, #0x0               ; =0
100edd6a8:     	mov	x10, #0x0               ; =0
100edd6ac:     	mov	x25, #0x0               ; =0
100edd6b0:     	mov	x19, #0x0               ; =0
100edd6b4:     	mov	x9, #0x0                ; =0
100edd6b8:     	ldr	q0, [x20, #0x60]
100edd6bc:     	stur	q0, [x29, #-0xc0]
100edd6c0:     	ldr	x8, [x20, #0x70]
100edd6c4:     	stur	x8, [x29, #-0xb0]
100edd6c8:     	stp	xzr, xzr, [x20, #0x68]
100edd6cc:     	str	xzr, [x20, #0x60]
100edd6d0:     	mov	w1, #0xae               ; =174
100edd6d4:     	b	0x100edc938 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5f0>
100edd6d8:     	mov	x13, #0x0               ; =0
100edd6dc:     	mov	x11, #0x0               ; =0
100edd6e0:     	mov	x27, #0x0               ; =0
100edd6e4:     	mov	x14, #0x0               ; =0
100edd6e8:     	mov	x12, #0x0               ; =0
100edd6ec:     	mov	x10, #0x0               ; =0
100edd6f0:     	mov	x25, #0x0               ; =0
100edd6f4:     	mov	x19, #0x0               ; =0
100edd6f8:     	mov	x9, #0x0                ; =0
100edd6fc:     	ldr	q0, [x20, #0x60]
100edd700:     	stur	q0, [x29, #-0xc0]
100edd704:     	ldr	x8, [x20, #0x70]
100edd708:     	stur	x8, [x29, #-0xb0]
100edd70c:     	stp	xzr, xzr, [x20, #0x68]
100edd710:     	str	xzr, [x20, #0x60]
100edd714:     	mov	w1, #0xaf               ; =175
100edd718:     	ldr	x15, [sp, #0x100]
100edd71c:     	mov	x22, x24
100edd720:     	b	0x100edc938 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5f0>
100edd724:     	mov	x13, #0x0               ; =0
100edd728:     	mov	x11, #0x0               ; =0
100edd72c:     	mov	x27, #0x0               ; =0
100edd730:     	mov	x14, #0x0               ; =0
100edd734:     	mov	x12, #0x0               ; =0
100edd738:     	mov	x10, #0x0               ; =0
100edd73c:     	mov	x25, #0x0               ; =0
100edd740:     	mov	x19, #0x0               ; =0
100edd744:     	mov	x9, #0x0                ; =0
100edd748:     	ldr	q0, [x20, #0x60]
100edd74c:     	stur	q0, [x29, #-0xc0]
100edd750:     	ldr	x8, [x20, #0x70]
100edd754:     	stur	x8, [x29, #-0xb0]
100edd758:     	stp	xzr, xzr, [x20, #0x68]
100edd75c:     	str	xzr, [x20, #0x60]
100edd760:     	mov	w1, #0xaf               ; =175
100edd764:     	ldp	x22, x15, [sp, #0xf8]
100edd768:     	b	0x100edc938 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5f0>
100edd76c:     	sub	x3, x29, #0x80
100edd770:     	mov	x0, x23
100edd774:     	mov	x1, x22
100edd778:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100edd77c:     	ldur	x8, [x29, #-0x80]
100edd780:     	cbnz	x8, 0x100edc4f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1a8>
100edd784:     	bl	0x1024c6580 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe.cold.3>
100edd788:     	mov	x13, #0x0               ; =0
100edd78c:     	mov	x11, #0x0               ; =0
100edd790:     	mov	x27, #0x0               ; =0
100edd794:     	mov	x14, #0x0               ; =0
100edd798:     	mov	x12, #0x0               ; =0
100edd79c:     	mov	x10, #0x0               ; =0
100edd7a0:     	mov	x25, #0x0               ; =0
100edd7a4:     	mov	x19, #0x0               ; =0
100edd7a8:     	ldr	q0, [x20, #0x60]
100edd7ac:     	stur	q0, [x29, #-0xc0]
100edd7b0:     	ldr	x8, [x20, #0x70]
100edd7b4:     	stur	x8, [x29, #-0xb0]
100edd7b8:     	stp	xzr, xzr, [x20, #0x68]
100edd7bc:     	str	xzr, [x20, #0x60]
100edd7c0:     	mov	w1, #0xb0               ; =176
100edd7c4:     	b	0x100edd87c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1534>
100edd7c8:     	mov	x13, #0x0               ; =0
100edd7cc:     	mov	x11, #0x0               ; =0
100edd7d0:     	mov	x27, #0x0               ; =0
100edd7d4:     	mov	x14, #0x0               ; =0
100edd7d8:     	mov	x12, #0x0               ; =0
100edd7dc:     	mov	x10, #0x0               ; =0
100edd7e0:     	mov	x25, #0x0               ; =0
100edd7e4:     	ldr	q0, [x20, #0x60]
100edd7e8:     	stur	q0, [x29, #-0xc0]
100edd7ec:     	ldr	x8, [x20, #0x70]
100edd7f0:     	stur	x8, [x29, #-0xb0]
100edd7f4:     	stp	xzr, xzr, [x20, #0x68]
100edd7f8:     	str	xzr, [x20, #0x60]
100edd7fc:     	mov	w1, #0xb0               ; =176
100edd800:     	ldr	x15, [sp, #0x100]
100edd804:     	ldr	x9, [sp, #0xd0]
100edd808:     	b	0x100edc938 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5f0>
100edd80c:     	mov	x13, #0x0               ; =0
100edd810:     	mov	x11, #0x0               ; =0
100edd814:     	mov	x27, #0x0               ; =0
100edd818:     	mov	x14, #0x0               ; =0
100edd81c:     	mov	x12, #0x0               ; =0
100edd820:     	mov	x10, #0x0               ; =0
100edd824:     	mov	x25, #0x0               ; =0
100edd828:     	ldr	q0, [x20, #0x60]
100edd82c:     	stur	q0, [x29, #-0xc0]
100edd830:     	ldr	x8, [x20, #0x70]
100edd834:     	stur	x8, [x29, #-0xb0]
100edd838:     	stp	xzr, xzr, [x20, #0x68]
100edd83c:     	str	xzr, [x20, #0x60]
100edd840:     	mov	w1, #0xb6               ; =182
100edd844:     	b	0x100edd87c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1534>
100edd848:     	mov	x13, #0x0               ; =0
100edd84c:     	mov	x11, #0x0               ; =0
100edd850:     	mov	x27, #0x0               ; =0
100edd854:     	mov	x14, #0x0               ; =0
100edd858:     	mov	x12, #0x0               ; =0
100edd85c:     	mov	x10, #0x0               ; =0
100edd860:     	ldr	q0, [x20, #0x60]
100edd864:     	stur	q0, [x29, #-0xc0]
100edd868:     	ldr	x8, [x20, #0x70]
100edd86c:     	stur	x8, [x29, #-0xb0]
100edd870:     	stp	xzr, xzr, [x20, #0x68]
100edd874:     	str	xzr, [x20, #0x60]
100edd878:     	mov	w1, #0xb1               ; =177
100edd87c:     	ldp	x22, x15, [sp, #0xf8]
100edd880:     	ldr	x9, [sp, #0xd0]
100edd884:     	b	0x100edc938 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5f0>
100edd888:     	ldr	q0, [x20, #0x60]
100edd88c:     	stur	q0, [x29, #-0xc0]
100edd890:     	ldr	x8, [x20, #0x70]
100edd894:     	stur	x8, [x29, #-0xb0]
100edd898:     	stp	xzr, xzr, [x20, #0x68]
100edd89c:     	str	xzr, [x20, #0x60]
100edd8a0:     	mov	w1, #0xc7               ; =199
100edd8a4:     	ldr	x22, [sp, #0xf8]
100edd8a8:     	ldur	q0, [x29, #-0xc0]
100edd8ac:     	str	q0, [sp, #0x170]
100edd8b0:     	ldur	x8, [x29, #-0xb0]
100edd8b4:     	str	x8, [sp, #0x180]
100edd8b8:     	stp	xzr, xzr, [x29, #-0xb8]
100edd8bc:     	stur	xzr, [x29, #-0xc0]
100edd8c0:     	ldr	x0, [x20, #0x140]
100edd8c4:     	str	x26, [x20, #0x140]
100edd8c8:     	cbz	x0, 0x100edd8f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x15a8>
100edd8cc:     	ldr	x8, [x0]
100edd8d0:     	subs	x8, x8, #0x1
100edd8d4:     	str	x8, [x0]
100edd8d8:     	b.ne	0x100edd8f0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x15a8>
100edd8dc:     	ldr	x8, [x0, #0x8]
100edd8e0:     	ldr	x8, [x8, #0x30]
100edd8e4:     	mov	x20, x1
100edd8e8:     	blr	x8
100edd8ec:     	mov	x1, x20
100edd8f0:     	mov	x13, #0x0               ; =0
100edd8f4:     	ldr	q0, [sp, #0x170]
100edd8f8:     	stur	q0, [x29, #-0xc0]
100edd8fc:     	ldr	x8, [sp, #0x180]
100edd900:     	stur	x8, [x29, #-0xb0]
100edd904:     	ldr	x15, [sp, #0x100]
100edd908:     	ldp	x10, x9, [sp, #0xc8]
100edd90c:     	ldr	x11, [sp, #0xf0]
100edd910:     	mov	x12, x28
100edd914:     	mov	x14, x24
100edd918:     	b	0x100edc938 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5f0>
100edd91c:     	stp	x25, x21, [sp, #0xb0]
100edd920:     	str	x19, [sp, #0xa8]
100edd924:     	mov	x22, x0
100edd928:     	bl	0x1024c5b48 <_MAKE_ITERATOR>
100edd92c:     	str	x0, [sp, #0xc0]
100edd930:     	ldr	x8, [x22]
100edd934:     	subs	x8, x8, #0x1
100edd938:     	str	x8, [x22]
100edd93c:     	b.ne	0x100edd950 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1608>
100edd940:     	mov	x0, x22
100edd944:     	ldr	x8, [x22, #0x8]
100edd948:     	ldr	x8, [x8, #0x30]
100edd94c:     	blr	x8
100edd950:     	ldr	x8, [sp, #0xc0]
100edd954:     	cbz	x8, 0x100ede098 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1d50>
100edd958:     	mov	x19, #0x0               ; =0
100edd95c:     	mov	x27, #0x0               ; =0
100edd960:     	mov	x25, #0x0               ; =0
100edd964:     	mov	x21, #0x0               ; =0
100edd968:     	mov	x20, #0x0               ; =0
100edd96c:     	mov	x28, x20
100edd970:     	mov	x24, x21
100edd974:     	str	x25, [sp, #0xe0]
100edd978:     	str	x27, [sp, #0xf0]
100edd97c:     	mov	x23, x19
100edd980:     	ldr	x8, [sp, #0xc0]
100edd984:     	ldr	x8, [x8, #0x8]
100edd988:     	ldr	x8, [x8, #0xe0]
100edd98c:     	cbz	x8, 0x100ede7f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x24ac>
100edd990:     	ldr	x0, [sp, #0xc0]
100edd994:     	blr	x8
100edd998:     	cbz	x0, 0x100ede804 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x24bc>
100edd99c:     	mov	x19, x0
100edd9a0:     	cbz	x23, 0x100edd9c4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x167c>
100edd9a4:     	ldr	x8, [x23]
100edd9a8:     	subs	x8, x8, #0x1
100edd9ac:     	str	x8, [x23]
100edd9b0:     	b.ne	0x100edd9c4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x167c>
100edd9b4:     	ldr	x8, [x23, #0x8]
100edd9b8:     	ldr	x8, [x8, #0x30]
100edd9bc:     	mov	x0, x23
100edd9c0:     	blr	x8
100edd9c4:     	mov	x0, x19
100edd9c8:     	bl	0x1024c5c48 <_MAKE_UNPACK_ITERATOR>
100edd9cc:     	cbz	x0, 0x100ede258 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1f10>
100edd9d0:     	mov	x23, x0
100edd9d4:     	sub	x1, x29, #0xc0
100edd9d8:     	ldr	x0, [sp, #0x128]
100edd9dc:     	mov	x2, x23
100edd9e0:     	mov	w3, #0x0                ; =0
100edd9e4:     	bl	0x100edb514 <_UNPACK_NEXT>
100edd9e8:     	mov	x20, x0
100edd9ec:     	cbz	x0, 0x100ede284 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1f3c>
100edd9f0:     	sub	x1, x29, #0xc0
100edd9f4:     	ldr	x0, [sp, #0x128]
100edd9f8:     	mov	x2, x23
100edd9fc:     	mov	w3, #0x1                ; =1
100edda00:     	bl	0x100edb514 <_UNPACK_NEXT>
100edda04:     	mov	x21, x0
100edda08:     	cbz	x0, 0x100ede288 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1f40>
100edda0c:     	sub	x1, x29, #0xc0
100edda10:     	ldr	x0, [sp, #0x128]
100edda14:     	mov	x2, x23
100edda18:     	bl	0x100edb57c <_UNPACK_ITERATOR_CHECK>
100edda1c:     	tbz	w0, #0x0, 0x100ede288 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1f40>
100edda20:     	ldr	x8, [x23]
100edda24:     	subs	x8, x8, #0x1
100edda28:     	str	x8, [x23]
100edda2c:     	b.ne	0x100edda40 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x16f8>
100edda30:     	ldr	x8, [x23, #0x8]
100edda34:     	ldr	x8, [x8, #0x30]
100edda38:     	mov	x0, x23
100edda3c:     	blr	x8
100edda40:     	ldr	x8, [x20]
100edda44:     	add	x8, x8, #0x1
100edda48:     	str	x8, [x20]
100edda4c:     	cbz	x28, 0x100edda70 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1728>
100edda50:     	ldr	x8, [x28]
100edda54:     	subs	x8, x8, #0x1
100edda58:     	str	x8, [x28]
100edda5c:     	b.ne	0x100edda70 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1728>
100edda60:     	ldr	x8, [x28, #0x8]
100edda64:     	ldr	x8, [x8, #0x30]
100edda68:     	mov	x0, x28
100edda6c:     	blr	x8
100edda70:     	ldr	x8, [x20]
100edda74:     	subs	x8, x8, #0x1
100edda78:     	str	x8, [x20]
100edda7c:     	b.ne	0x100edda90 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1748>
100edda80:     	mov	x0, x20
100edda84:     	ldr	x8, [x20, #0x8]
100edda88:     	ldr	x8, [x8, #0x30]
100edda8c:     	blr	x8
100edda90:     	ldr	x8, [x21]
100edda94:     	add	x8, x8, #0x1
100edda98:     	str	x8, [x21]
100edda9c:     	cbz	x24, 0x100eddac0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1778>
100eddaa0:     	ldr	x8, [x24]
100eddaa4:     	subs	x8, x8, #0x1
100eddaa8:     	str	x8, [x24]
100eddaac:     	b.ne	0x100eddac0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1778>
100eddab0:     	ldr	x8, [x24, #0x8]
100eddab4:     	ldr	x8, [x8, #0x30]
100eddab8:     	mov	x0, x24
100eddabc:     	blr	x8
100eddac0:     	ldr	x8, [x21]
100eddac4:     	subs	x8, x8, #0x1
100eddac8:     	str	x8, [x21]
100eddacc:     	b.ne	0x100eddae0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1798>
100eddad0:     	mov	x0, x21
100eddad4:     	ldr	x8, [x21, #0x8]
100eddad8:     	ldr	x8, [x8, #0x30]
100eddadc:     	blr	x8
100eddae0:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100eddae4:     	ldr	x2, [x8, #0x120]
100eddae8:     	ldr	x0, [sp, #0x128]
100eddaec:     	ldr	x1, [sp, #0x100]
100eddaf0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100eddaf4:     	cbz	x0, 0x100ede200 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1eb8>
100eddaf8:     	mov	x23, x0
100eddafc:     	ldr	x8, [sp, #0x120]
100eddb00:     	cbz	x8, 0x100ede358 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2010>
100eddb04:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100eddb08:     	ldr	x2, [x8, #0x130]
100eddb0c:     	ldp	x1, x0, [sp, #0x120]
100eddb10:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100eddb14:     	cbz	x0, 0x100ede3dc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2094>
100eddb18:     	mov	x25, x0
100eddb1c:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100eddb20:     	ldr	x1, [x8, #0x138]
100eddb24:     	mov	x0, x21
100eddb28:     	bl	0x102426e0c <_BINARY_OPERATION_MULT_OBJECT_OBJECT_FLOAT>
100eddb2c:     	cbz	x0, 0x100ede418 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x20d0>
100eddb30:     	mov	x27, x0
100eddb34:     	ldr	x8, [sp, #0xb8]
100eddb38:     	mov	w9, #0xbb               ; =187
100eddb3c:     	str	w9, [x8, #0x28]
100eddb40:     	stp	x25, x0, [x29, #-0x80]
100eddb44:     	sub	x2, x29, #0x80
100eddb48:     	ldr	x0, [sp, #0x128]
100eddb4c:     	mov	x1, x23
100eddb50:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100eddb54:     	mov	x22, x0
100eddb58:     	ldr	x8, [x23]
100eddb5c:     	subs	x8, x8, #0x1
100eddb60:     	str	x8, [x23]
100eddb64:     	b.eq	0x100eddb90 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1848>
100eddb68:     	ldr	x8, [x25]
100eddb6c:     	subs	x8, x8, #0x1
100eddb70:     	str	x8, [x25]
100eddb74:     	b.eq	0x100eddbb0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1868>
100eddb78:     	ldr	x8, [x27]
100eddb7c:     	subs	x8, x8, #0x1
100eddb80:     	str	x8, [x27]
100eddb84:     	b.eq	0x100eddbd0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1888>
100eddb88:     	cbnz	x22, 0x100eddbe4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x189c>
100eddb8c:     	b	0x100ede200 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1eb8>
100eddb90:     	ldr	x8, [x23, #0x8]
100eddb94:     	ldr	x8, [x8, #0x30]
100eddb98:     	mov	x0, x23
100eddb9c:     	blr	x8
100eddba0:     	ldr	x8, [x25]
100eddba4:     	subs	x8, x8, #0x1
100eddba8:     	str	x8, [x25]
100eddbac:     	b.ne	0x100eddb78 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1830>
100eddbb0:     	ldr	x8, [x25, #0x8]
100eddbb4:     	ldr	x8, [x8, #0x30]
100eddbb8:     	mov	x0, x25
100eddbbc:     	blr	x8
100eddbc0:     	ldr	x8, [x27]
100eddbc4:     	subs	x8, x8, #0x1
100eddbc8:     	str	x8, [x27]
100eddbcc:     	b.ne	0x100eddb88 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1840>
100eddbd0:     	ldr	x8, [x27, #0x8]
100eddbd4:     	ldr	x8, [x8, #0x30]
100eddbd8:     	mov	x0, x27
100eddbdc:     	blr	x8
100eddbe0:     	cbz	x22, 0x100ede200 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1eb8>
100eddbe4:     	ldr	x8, [x22]
100eddbe8:     	subs	x8, x8, #0x1
100eddbec:     	str	x8, [x22]
100eddbf0:     	b.ne	0x100eddc04 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x18bc>
100eddbf4:     	ldr	x8, [x22, #0x8]
100eddbf8:     	ldr	x8, [x8, #0x30]
100eddbfc:     	mov	x0, x22
100eddc00:     	blr	x8
100eddc04:     	ldr	x8, [sp, #0xb8]
100eddc08:     	mov	w9, #0xbc               ; =188
100eddc0c:     	str	w9, [x8, #0x28]
100eddc10:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100eddc14:     	add	x8, x8, #0xf78
100eddc18:     	ldr	x2, [x8, #0x190]
100eddc1c:     	ldr	x0, [sp, #0x128]
100eddc20:     	ldr	x1, [sp, #0x100]
100eddc24:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100eddc28:     	cbz	x0, 0x100ede184 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1e3c>
100eddc2c:     	mov	x25, x0
100eddc30:     	bl	0x1024c5c48 <_MAKE_UNPACK_ITERATOR>
100eddc34:     	mov	x23, x0
100eddc38:     	ldr	x8, [x25]
100eddc3c:     	subs	x8, x8, #0x1
100eddc40:     	str	x8, [x25]
100eddc44:     	b.ne	0x100eddc58 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1910>
100eddc48:     	ldr	x8, [x25, #0x8]
100eddc4c:     	ldr	x8, [x8, #0x30]
100eddc50:     	mov	x0, x25
100eddc54:     	blr	x8
100eddc58:     	cbz	x23, 0x100ede184 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1e3c>
100eddc5c:     	sub	x1, x29, #0xc0
100eddc60:     	ldr	x0, [sp, #0x128]
100eddc64:     	mov	x2, x23
100eddc68:     	mov	w3, #0x0                ; =0
100eddc6c:     	bl	0x100edb514 <_UNPACK_NEXT>
100eddc70:     	mov	x25, x0
100eddc74:     	cbz	x0, 0x100ede46c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2124>
100eddc78:     	sub	x1, x29, #0xc0
100eddc7c:     	ldr	x0, [sp, #0x128]
100eddc80:     	mov	x2, x23
100eddc84:     	mov	w3, #0x1                ; =1
100eddc88:     	bl	0x100edb514 <_UNPACK_NEXT>
100eddc8c:     	mov	x27, x0
100eddc90:     	cbz	x0, 0x100ede470 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2128>
100eddc94:     	sub	x1, x29, #0xc0
100eddc98:     	ldr	x0, [sp, #0x128]
100eddc9c:     	mov	x2, x23
100eddca0:     	bl	0x100edb57c <_UNPACK_ITERATOR_CHECK>
100eddca4:     	tbz	w0, #0x0, 0x100ede470 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2128>
100eddca8:     	ldr	x8, [x23]
100eddcac:     	subs	x8, x8, #0x1
100eddcb0:     	str	x8, [x23]
100eddcb4:     	b.ne	0x100eddcc8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1980>
100eddcb8:     	ldr	x8, [x23, #0x8]
100eddcbc:     	ldr	x8, [x8, #0x30]
100eddcc0:     	mov	x0, x23
100eddcc4:     	blr	x8
100eddcc8:     	ldr	x8, [x25]
100eddccc:     	add	x8, x8, #0x1
100eddcd0:     	str	x8, [x25]
100eddcd4:     	ldr	x8, [sp, #0xe0]
100eddcd8:     	cbz	x8, 0x100eddd00 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x19b8>
100eddcdc:     	ldr	x9, [sp, #0xe0]
100eddce0:     	ldr	x8, [x9]
100eddce4:     	subs	x8, x8, #0x1
100eddce8:     	str	x8, [x9]
100eddcec:     	b.ne	0x100eddd00 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x19b8>
100eddcf0:     	ldr	x0, [sp, #0xe0]
100eddcf4:     	ldr	x8, [x0, #0x8]
100eddcf8:     	ldr	x8, [x8, #0x30]
100eddcfc:     	blr	x8
100eddd00:     	ldr	x8, [x25]
100eddd04:     	subs	x8, x8, #0x1
100eddd08:     	str	x8, [x25]
100eddd0c:     	b.ne	0x100eddd20 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x19d8>
100eddd10:     	ldr	x8, [x25, #0x8]
100eddd14:     	ldr	x8, [x8, #0x30]
100eddd18:     	mov	x0, x25
100eddd1c:     	blr	x8
100eddd20:     	ldr	x8, [x27]
100eddd24:     	add	x8, x8, #0x1
100eddd28:     	str	x8, [x27]
100eddd2c:     	ldr	x8, [sp, #0xf0]
100eddd30:     	cbz	x8, 0x100eddd58 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1a10>
100eddd34:     	ldr	x9, [sp, #0xf0]
100eddd38:     	ldr	x8, [x9]
100eddd3c:     	subs	x8, x8, #0x1
100eddd40:     	str	x8, [x9]
100eddd44:     	b.ne	0x100eddd58 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1a10>
100eddd48:     	ldr	x0, [sp, #0xf0]
100eddd4c:     	ldr	x8, [x0, #0x8]
100eddd50:     	ldr	x8, [x8, #0x30]
100eddd54:     	blr	x8
100eddd58:     	ldr	x8, [x27]
100eddd5c:     	subs	x8, x8, #0x1
100eddd60:     	str	x8, [x27]
100eddd64:     	b.ne	0x100eddd78 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1a30>
100eddd68:     	ldr	x8, [x27, #0x8]
100eddd6c:     	ldr	x8, [x8, #0x30]
100eddd70:     	mov	x0, x27
100eddd74:     	blr	x8
100eddd78:     	mov	x0, x25
100eddd7c:     	bl	0x100ed2020 <_CHECK_IF_TRUE>
100eddd80:     	cbz	w0, 0x100eddeac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1b64>
100eddd84:     	cmn	w0, #0x1
100eddd88:     	b.eq	0x100ede618 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22d0>
100eddd8c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100eddd90:     	ldr	x8, [x8, #0x388]
100eddd94:     	cmp	x27, x8
100eddd98:     	b.eq	0x100eddeac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1b64>
100eddd9c:     	ldr	x8, [sp, #0xc8]
100eddda0:     	cbz	x8, 0x100ede6b4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x236c>
100eddda4:     	adrp	x24, 0x102627000 <__MergedGlobals.92+0x258>
100eddda8:     	add	x24, x24, #0x148
100edddac:     	ldr	x23, [x24]
100edddb0:     	mov	w0, #0x4                ; =4
100edddb4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100edddb8:     	mov	x22, x0
100edddbc:     	mov	x1, x23
100edddc0:     	mov	x2, x21
100edddc4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100edddc8:     	ldr	x1, [x24, #0x8]
100edddcc:     	mov	x0, x22
100edddd0:     	mov	x2, x27
100edddd4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100edddd8:     	ldr	x23, [x24, #0x10]
100eddddc:     	bl	0x100edf824 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_frame_sharpness>
100eddde0:     	cbz	x0, 0x100edf1bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2e74>
100eddde4:     	mov	x1, x0
100eddde8:     	ldr	x8, [sp, #0xb8]
100edddec:     	mov	w9, #0xc1               ; =193
100edddf0:     	str	w9, [x8, #0x28]
100edddf4:     	ldp	x8, x0, [sp, #0x120]
100edddf8:     	stp	x27, x8, [x29, #-0x80]
100edddfc:     	sub	x2, x29, #0x80
100edde00:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100edde04:     	cbz	x0, 0x100ede710 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x23c8>
100edde08:     	mov	x24, x0
100edde0c:     	mov	x0, x22
100edde10:     	mov	x1, x23
100edde14:     	mov	x2, x24
100edde18:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100edde1c:     	ldr	x8, [x24]
100edde20:     	subs	x8, x8, #0x1
100edde24:     	str	x8, [x24]
100edde28:     	b.ne	0x100edde3c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1af4>
100edde2c:     	ldr	x8, [x24, #0x8]
100edde30:     	ldr	x8, [x8, #0x30]
100edde34:     	mov	x0, x24
100edde38:     	blr	x8
100edde3c:     	ldr	x8, [sp, #0x110]
100edde40:     	cbz	x8, 0x100ede744 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x23fc>
100edde44:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edde48:     	ldr	x24, [x8, #0x168]
100edde4c:     	ldr	x8, [sp, #0xb8]
100edde50:     	mov	w9, #0xc2               ; =194
100edde54:     	str	w9, [x8, #0x28]
100edde58:     	ldr	x0, [sp, #0x128]
100edde5c:     	ldr	x1, [sp, #0x110]
100edde60:     	mov	x2, x27
100edde64:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100edde68:     	cbz	x0, 0x100ede7b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2468>
100edde6c:     	mov	x23, x0
100edde70:     	mov	x0, x22
100edde74:     	mov	x1, x24
100edde78:     	mov	x2, x23
100edde7c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100edde80:     	ldr	x8, [x23]
100edde84:     	subs	x8, x8, #0x1
100edde88:     	str	x8, [x23]
100edde8c:     	b.ne	0x100eddea0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1b58>
100edde90:     	ldr	x8, [x23, #0x8]
100edde94:     	ldr	x8, [x8, #0x30]
100edde98:     	mov	x0, x23
100edde9c:     	blr	x8
100eddea0:     	ldr	x0, [sp, #0xc8]
100eddea4:     	mov	x1, x22
100eddea8:     	bl	0x10241197c <_LIST_APPEND1>
100eddeac:     	ldr	x0, [x26, #0xd8]
100eddeb0:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100eddeb4:     	ldr	x8, [sp, #0x118]
100eddeb8:     	cbz	x8, 0x100ede540 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x21f8>
100eddebc:     	mov	x1, x0
100eddec0:     	ldr	x8, [sp, #0xb8]
100eddec4:     	mov	w9, #0xc4               ; =196
100eddec8:     	str	w9, [x8, #0x28]
100eddecc:     	ldr	x0, [sp, #0x128]
100edded0:     	ldr	x2, [sp, #0x118]
100edded4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100edded8:     	cbz	x0, 0x100ede59c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2254>
100eddedc:     	mov	x22, x0
100eddee0:     	bl	0x100ed2020 <_CHECK_IF_TRUE>
100eddee4:     	cmn	w0, #0x1
100eddee8:     	b.eq	0x100ede5bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2274>
100eddeec:     	mov	x23, x0
100eddef0:     	ldr	x8, [x22]
100eddef4:     	subs	x8, x8, #0x1
100eddef8:     	str	x8, [x22]
100eddefc:     	b.ne	0x100eddf10 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1bc8>
100eddf00:     	ldr	x8, [x22, #0x8]
100eddf04:     	ldr	x8, [x8, #0x30]
100eddf08:     	mov	x0, x22
100eddf0c:     	blr	x8
100eddf10:     	cbz	w23, 0x100ede06c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1d24>
100eddf14:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100eddf18:     	add	x8, x8, #0xf78
100eddf1c:     	ldr	x1, [x8, #0x18]
100eddf20:     	mov	x0, x20
100eddf24:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
100eddf28:     	cbz	x0, 0x100ede338 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1ff0>
100eddf2c:     	mov	x23, x0
100eddf30:     	bl	0x1024104d0 <_TO_FLOAT>
100eddf34:     	mov	x22, x0
100eddf38:     	ldr	x8, [x23]
100eddf3c:     	subs	x8, x8, #0x1
100eddf40:     	str	x8, [x23]
100eddf44:     	b.ne	0x100eddf58 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1c10>
100eddf48:     	ldr	x8, [x23, #0x8]
100eddf4c:     	ldr	x8, [x8, #0x30]
100eddf50:     	mov	x0, x23
100eddf54:     	blr	x8
100eddf58:     	cbz	x22, 0x100ede338 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1ff0>
100eddf5c:     	ldr	x0, [sp, #0x128]
100eddf60:     	ldr	x1, [sp, #0xb0]
100eddf64:     	bl	0x10256fa2c <_BUILTIN_LEN>
100eddf68:     	cbz	x0, 0x100ede50c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x21c4>
100eddf6c:     	mov	x23, x0
100eddf70:     	bl	0x1024104d0 <_TO_FLOAT>
100eddf74:     	mov	x24, x0
100eddf78:     	ldr	x8, [x23]
100eddf7c:     	subs	x8, x8, #0x1
100eddf80:     	str	x8, [x23]
100eddf84:     	b.ne	0x100eddf98 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1c50>
100eddf88:     	ldr	x8, [x23, #0x8]
100eddf8c:     	ldr	x8, [x8, #0x30]
100eddf90:     	mov	x0, x23
100eddf94:     	blr	x8
100eddf98:     	cbz	x24, 0x100ede50c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x21c4>
100eddf9c:     	mov	x0, x22
100eddfa0:     	mov	x1, x24
100eddfa4:     	bl	0x10242c198 <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_OBJECT>
100eddfa8:     	mov	x23, x0
100eddfac:     	ldr	x8, [x22]
100eddfb0:     	subs	x8, x8, #0x1
100eddfb4:     	str	x8, [x22]
100eddfb8:     	b.eq	0x100eddfd4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1c8c>
100eddfbc:     	ldr	x8, [x24]
100eddfc0:     	subs	x8, x8, #0x1
100eddfc4:     	str	x8, [x24]
100eddfc8:     	b.eq	0x100eddff4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1cac>
100eddfcc:     	cbnz	x23, 0x100ede008 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1cc0>
100eddfd0:     	b	0x100ede338 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1ff0>
100eddfd4:     	ldr	x8, [x22, #0x8]
100eddfd8:     	ldr	x8, [x8, #0x30]
100eddfdc:     	mov	x0, x22
100eddfe0:     	blr	x8
100eddfe4:     	ldr	x8, [x24]
100eddfe8:     	subs	x8, x8, #0x1
100eddfec:     	str	x8, [x24]
100eddff0:     	b.ne	0x100eddfcc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1c84>
100eddff4:     	ldr	x8, [x24, #0x8]
100eddff8:     	ldr	x8, [x8, #0x30]
100eddffc:     	mov	x0, x24
100ede000:     	blr	x8
100ede004:     	cbz	x23, 0x100ede338 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1ff0>
100ede008:     	ldr	x8, [sp, #0xb8]
100ede00c:     	mov	w9, #0xc5               ; =197
100ede010:     	str	w9, [x8, #0x28]
100ede014:     	ldr	x0, [sp, #0x128]
100ede018:     	ldr	x1, [sp, #0x118]
100ede01c:     	mov	x2, x23
100ede020:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ede024:     	mov	x22, x0
100ede028:     	ldr	x8, [x23]
100ede02c:     	subs	x8, x8, #0x1
100ede030:     	str	x8, [x23]
100ede034:     	b.ne	0x100ede048 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1d00>
100ede038:     	ldr	x8, [x23, #0x8]
100ede03c:     	ldr	x8, [x8, #0x30]
100ede040:     	mov	x0, x23
100ede044:     	blr	x8
100ede048:     	cbz	x22, 0x100ede338 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1ff0>
100ede04c:     	ldr	x8, [x22]
100ede050:     	subs	x8, x8, #0x1
100ede054:     	str	x8, [x22]
100ede058:     	b.ne	0x100ede06c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1d24>
100ede05c:     	ldr	x8, [x22, #0x8]
100ede060:     	ldr	x8, [x8, #0x30]
100ede064:     	mov	x0, x22
100ede068:     	blr	x8
100ede06c:     	ldr	x0, [sp, #0x128]
100ede070:     	bl	0x100ed4504 <_CONSIDER_THREADING>
100ede074:     	tbnz	w0, #0x0, 0x100edd96c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1624>
100ede078:     	ldr	x9, [sp, #0x128]
100ede07c:     	ldr	q0, [x9, #0x60]
100ede080:     	stur	q0, [x29, #-0xc0]
100ede084:     	ldr	x8, [x9, #0x70]
100ede088:     	stur	x8, [x29, #-0xb0]
100ede08c:     	str	xzr, [x9, #0x70]
100ede090:     	mov	w26, #0xba              ; =186
100ede094:     	b	0x100ede634 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22ec>
100ede098:     	str	xzr, [sp, #0xf0]
100ede09c:     	mov	x27, #0x0               ; =0
100ede0a0:     	mov	x24, #0x0               ; =0
100ede0a4:     	mov	x28, #0x0               ; =0
100ede0a8:     	ldr	x20, [sp, #0x128]
100ede0ac:     	ldr	q0, [x20, #0x60]
100ede0b0:     	stur	q0, [x29, #-0xc0]
100ede0b4:     	ldr	x8, [x20, #0x70]
100ede0b8:     	stur	x8, [x29, #-0xb0]
100ede0bc:     	stp	xzr, xzr, [x20, #0x68]
100ede0c0:     	str	xzr, [x20, #0x60]
100ede0c4:     	mov	w1, #0xba               ; =186
100ede0c8:     	ldp	x19, x25, [sp, #0xa8]
100ede0cc:     	b	0x100edef28 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2be0>
100ede0d0:     	sub	x3, x29, #0x80
100ede0d4:     	mov	x0, x23
100ede0d8:     	mov	x1, x22
100ede0dc:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100ede0e0:     	ldur	x8, [x29, #-0x80]
100ede0e4:     	cbnz	x8, 0x100edd274 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xf2c>
100ede0e8:     	bl	0x1024c6570 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe.cold.2>
100ede0ec:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ede0f0:     	ldr	x2, [x8, #0xec0]
100ede0f4:     	sub	x1, x29, #0xc0
100ede0f8:     	mov	x0, x20
100ede0fc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ede100:     	mov	x13, #0x0               ; =0
100ede104:     	mov	x11, #0x0               ; =0
100ede108:     	mov	x27, #0x0               ; =0
100ede10c:     	mov	x14, #0x0               ; =0
100ede110:     	mov	x12, #0x0               ; =0
100ede114:     	mov	x10, #0x0               ; =0
100ede118:     	mov	x25, #0x0               ; =0
100ede11c:     	mov	x19, #0x0               ; =0
100ede120:     	mov	x9, #0x0                ; =0
100ede124:     	mov	x22, #0x0               ; =0
100ede128:     	b	0x100edd688 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1340>
100ede12c:     	sub	x3, x29, #0x80
100ede130:     	mov	x0, x23
100ede134:     	mov	x1, x22
100ede138:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100ede13c:     	ldur	x8, [x29, #-0x80]
100ede140:     	cbnz	x8, 0x100edd34c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1004>
100ede144:     	bl	0x1024c6560 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe.cold.1>
100ede148:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ede14c:     	ldr	x2, [x8, #0xec0]
100ede150:     	sub	x1, x29, #0xc0
100ede154:     	mov	x0, x20
100ede158:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ede15c:     	mov	x13, #0x0               ; =0
100ede160:     	mov	x11, #0x0               ; =0
100ede164:     	mov	x27, #0x0               ; =0
100ede168:     	mov	x14, #0x0               ; =0
100ede16c:     	mov	x12, #0x0               ; =0
100ede170:     	mov	x10, #0x0               ; =0
100ede174:     	mov	x25, #0x0               ; =0
100ede178:     	mov	x19, #0x0               ; =0
100ede17c:     	mov	x9, #0x0                ; =0
100ede180:     	b	0x100edd760 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1418>
100ede184:     	ldr	x9, [sp, #0x128]
100ede188:     	ldr	q0, [x9, #0x60]
100ede18c:     	stur	q0, [x29, #-0xc0]
100ede190:     	ldr	x8, [x9, #0x70]
100ede194:     	stur	x8, [x29, #-0xb0]
100ede198:     	stp	xzr, xzr, [x9, #0x68]
100ede19c:     	str	xzr, [x9, #0x60]
100ede1a0:     	stur	x8, [x29, #-0x90]
100ede1a4:     	ldur	q0, [x29, #-0xc0]
100ede1a8:     	stur	q0, [x29, #-0xa0]
100ede1ac:     	ldur	q0, [x29, #-0xa0]
100ede1b0:     	stur	q0, [x29, #-0xc0]
100ede1b4:     	ldur	x8, [x29, #-0x90]
100ede1b8:     	stur	x8, [x29, #-0xb0]
100ede1bc:     	mov	w26, #0xbc              ; =188
100ede1c0:     	b	0x100ede640 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22f8>
100ede1c4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100ede1c8:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ede1cc:     	ldr	x2, [x8, #0xec0]
100ede1d0:     	sub	x1, x29, #0xc0
100ede1d4:     	mov	x0, x20
100ede1d8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ede1dc:     	mov	x13, #0x0               ; =0
100ede1e0:     	mov	x11, #0x0               ; =0
100ede1e4:     	mov	x27, #0x0               ; =0
100ede1e8:     	mov	x14, #0x0               ; =0
100ede1ec:     	mov	x12, #0x0               ; =0
100ede1f0:     	mov	x10, #0x0               ; =0
100ede1f4:     	mov	x25, #0x0               ; =0
100ede1f8:     	mov	x19, #0x0               ; =0
100ede1fc:     	b	0x100edd7c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1478>
100ede200:     	ldr	x9, [sp, #0x128]
100ede204:     	ldr	q0, [x9, #0x60]
100ede208:     	stur	q0, [x29, #-0xc0]
100ede20c:     	ldr	x8, [x9, #0x70]
100ede210:     	stur	x8, [x29, #-0xb0]
100ede214:     	stp	xzr, xzr, [x9, #0x68]
100ede218:     	str	xzr, [x9, #0x60]
100ede21c:     	mov	w26, #0xbb              ; =187
100ede220:     	b	0x100ede640 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22f8>
100ede224:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100ede228:     	ldr	x2, [x8, #0x108]
100ede22c:     	sub	x1, x29, #0xc0
100ede230:     	mov	x0, x20
100ede234:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100ede238:     	mov	x13, #0x0               ; =0
100ede23c:     	mov	x11, #0x0               ; =0
100ede240:     	mov	x27, #0x0               ; =0
100ede244:     	mov	x14, #0x0               ; =0
100ede248:     	mov	x12, #0x0               ; =0
100ede24c:     	mov	x10, #0x0               ; =0
100ede250:     	mov	x25, #0x0               ; =0
100ede254:     	b	0x100edd878 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1530>
100ede258:     	ldr	x9, [sp, #0x128]
100ede25c:     	ldr	q0, [x9, #0x60]
100ede260:     	stur	q0, [x29, #-0xc0]
100ede264:     	ldr	x8, [x9, #0x70]
100ede268:     	stur	x8, [x29, #-0xb0]
100ede26c:     	stp	xzr, xzr, [x9, #0x68]
100ede270:     	str	xzr, [x9, #0x60]
100ede274:     	stur	x8, [x29, #-0x90]
100ede278:     	ldur	q0, [x29, #-0xc0]
100ede27c:     	stur	q0, [x29, #-0xa0]
100ede280:     	b	0x100ede320 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1fd8>
100ede284:     	mov	x21, #0x0               ; =0
100ede288:     	ldur	q0, [x29, #-0xc0]
100ede28c:     	stur	q0, [x29, #-0x80]
100ede290:     	ldur	x8, [x29, #-0xb0]
100ede294:     	stur	x8, [x29, #-0x70]
100ede298:     	stp	xzr, xzr, [x29, #-0xb8]
100ede29c:     	stur	xzr, [x29, #-0xc0]
100ede2a0:     	ldr	x8, [x23]
100ede2a4:     	subs	x8, x8, #0x1
100ede2a8:     	str	x8, [x23]
100ede2ac:     	b.ne	0x100ede2c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1f78>
100ede2b0:     	ldr	x8, [x23, #0x8]
100ede2b4:     	ldr	x8, [x8, #0x30]
100ede2b8:     	mov	x0, x23
100ede2bc:     	blr	x8
100ede2c0:     	ldur	q0, [x29, #-0x80]
100ede2c4:     	stur	q0, [x29, #-0xa0]
100ede2c8:     	ldur	x8, [x29, #-0x70]
100ede2cc:     	stur	x8, [x29, #-0x90]
100ede2d0:     	stp	xzr, xzr, [x29, #-0xb8]
100ede2d4:     	stur	xzr, [x29, #-0xc0]
100ede2d8:     	cbz	x20, 0x100ede2fc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1fb4>
100ede2dc:     	ldr	x8, [x20]
100ede2e0:     	subs	x8, x8, #0x1
100ede2e4:     	str	x8, [x20]
100ede2e8:     	b.ne	0x100ede2fc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1fb4>
100ede2ec:     	ldr	x8, [x20, #0x8]
100ede2f0:     	ldr	x8, [x8, #0x30]
100ede2f4:     	mov	x0, x20
100ede2f8:     	blr	x8
100ede2fc:     	cbz	x21, 0x100ede320 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1fd8>
100ede300:     	ldr	x8, [x21]
100ede304:     	subs	x8, x8, #0x1
100ede308:     	str	x8, [x21]
100ede30c:     	b.ne	0x100ede320 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1fd8>
100ede310:     	ldr	x8, [x21, #0x8]
100ede314:     	ldr	x8, [x8, #0x30]
100ede318:     	mov	x0, x21
100ede31c:     	blr	x8
100ede320:     	ldur	q0, [x29, #-0xa0]
100ede324:     	stur	q0, [x29, #-0xc0]
100ede328:     	ldur	x8, [x29, #-0x90]
100ede32c:     	stur	x8, [x29, #-0xb0]
100ede330:     	mov	w26, #0xba              ; =186
100ede334:     	b	0x100ede648 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2300>
100ede338:     	ldr	x9, [sp, #0x128]
100ede33c:     	ldr	q0, [x9, #0x60]
100ede340:     	stur	q0, [x29, #-0xc0]
100ede344:     	ldr	x8, [x9, #0x70]
100ede348:     	stur	x8, [x29, #-0xb0]
100ede34c:     	str	xzr, [x9, #0x70]
100ede350:     	mov	w26, #0xc5              ; =197
100ede354:     	b	0x100ede634 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22ec>
100ede358:     	ldr	x8, [x23]
100ede35c:     	subs	x8, x8, #0x1
100ede360:     	str	x8, [x23]
100ede364:     	b.ne	0x100ede378 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2030>
100ede368:     	ldr	x8, [x23, #0x8]
100ede36c:     	ldr	x8, [x8, #0x30]
100ede370:     	mov	x0, x23
100ede374:     	blr	x8
100ede378:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100ede37c:     	ldr	x2, [x8, #0x128]
100ede380:     	sub	x1, x29, #0xc0
100ede384:     	ldr	x0, [sp, #0x128]
100ede388:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100ede38c:     	ldur	x8, [x29, #-0xc0]
100ede390:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ede394:     	ldr	x9, [x9, #0x388]
100ede398:     	cmp	x8, x9
100ede39c:     	b.eq	0x100ede3bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2074>
100ede3a0:     	cbz	x8, 0x100ede3bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2074>
100ede3a4:     	sub	x8, x29, #0xc0
100ede3a8:     	sub	x1, x29, #0xc0
100ede3ac:     	orr	x2, x8, #0x8
100ede3b0:     	add	x3, x8, #0x10
100ede3b4:     	ldr	x0, [sp, #0x128]
100ede3b8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100ede3bc:     	ldur	x1, [x29, #-0xb8]
100ede3c0:     	ldr	x8, [sp, #0x128]
100ede3c4:     	ldr	x0, [x8, #0x140]
100ede3c8:     	bl	0x100ed4404 <_CHAIN_EXCEPTION>
100ede3cc:     	str	xzr, [sp, #0xf0]
100ede3d0:     	str	xzr, [sp, #0xe0]
100ede3d4:     	mov	w26, #0xbb              ; =187
100ede3d8:     	b	0x100ede640 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22f8>
100ede3dc:     	ldr	x9, [sp, #0x128]
100ede3e0:     	ldr	q0, [x9, #0x60]
100ede3e4:     	stur	q0, [x29, #-0xc0]
100ede3e8:     	ldr	x8, [x9, #0x70]
100ede3ec:     	stur	x8, [x29, #-0xb0]
100ede3f0:     	stp	xzr, xzr, [x9, #0x68]
100ede3f4:     	str	xzr, [x9, #0x60]
100ede3f8:     	ldr	x8, [x23]
100ede3fc:     	subs	x8, x8, #0x1
100ede400:     	str	x8, [x23]
100ede404:     	b.ne	0x100ede464 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x211c>
100ede408:     	ldr	x8, [x23, #0x8]
100ede40c:     	ldr	x8, [x8, #0x30]
100ede410:     	mov	x0, x23
100ede414:     	b	0x100ede60c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22c4>
100ede418:     	ldr	x9, [sp, #0x128]
100ede41c:     	ldr	q0, [x9, #0x60]
100ede420:     	stur	q0, [x29, #-0xc0]
100ede424:     	ldr	x8, [x9, #0x70]
100ede428:     	stur	x8, [x29, #-0xb0]
100ede42c:     	stp	xzr, xzr, [x9, #0x68]
100ede430:     	str	xzr, [x9, #0x60]
100ede434:     	ldr	x8, [x23]
100ede438:     	subs	x8, x8, #0x1
100ede43c:     	str	x8, [x23]
100ede440:     	b.ne	0x100ede454 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x210c>
100ede444:     	ldr	x8, [x23, #0x8]
100ede448:     	ldr	x8, [x8, #0x30]
100ede44c:     	mov	x0, x23
100ede450:     	blr	x8
100ede454:     	ldr	x8, [x25]
100ede458:     	subs	x8, x8, #0x1
100ede45c:     	str	x8, [x25]
100ede460:     	b.eq	0x100ede600 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22b8>
100ede464:     	mov	w26, #0xbb              ; =187
100ede468:     	b	0x100ede640 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22f8>
100ede46c:     	mov	x27, #0x0               ; =0
100ede470:     	ldur	q0, [x29, #-0xc0]
100ede474:     	stur	q0, [x29, #-0x80]
100ede478:     	ldur	x8, [x29, #-0xb0]
100ede47c:     	stur	x8, [x29, #-0x70]
100ede480:     	stp	xzr, xzr, [x29, #-0xb8]
100ede484:     	stur	xzr, [x29, #-0xc0]
100ede488:     	ldr	x8, [x23]
100ede48c:     	subs	x8, x8, #0x1
100ede490:     	str	x8, [x23]
100ede494:     	b.ne	0x100ede4a8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2160>
100ede498:     	ldr	x8, [x23, #0x8]
100ede49c:     	ldr	x8, [x8, #0x30]
100ede4a0:     	mov	x0, x23
100ede4a4:     	blr	x8
100ede4a8:     	ldur	q0, [x29, #-0x80]
100ede4ac:     	stur	q0, [x29, #-0xa0]
100ede4b0:     	ldur	x8, [x29, #-0x70]
100ede4b4:     	stur	x8, [x29, #-0x90]
100ede4b8:     	stp	xzr, xzr, [x29, #-0xb8]
100ede4bc:     	stur	xzr, [x29, #-0xc0]
100ede4c0:     	cbz	x25, 0x100ede4e4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x219c>
100ede4c4:     	ldr	x8, [x25]
100ede4c8:     	subs	x8, x8, #0x1
100ede4cc:     	str	x8, [x25]
100ede4d0:     	b.ne	0x100ede4e4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x219c>
100ede4d4:     	ldr	x8, [x25, #0x8]
100ede4d8:     	ldr	x8, [x8, #0x30]
100ede4dc:     	mov	x0, x25
100ede4e0:     	blr	x8
100ede4e4:     	cbz	x27, 0x100ede1ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1e64>
100ede4e8:     	ldr	x8, [x27]
100ede4ec:     	subs	x8, x8, #0x1
100ede4f0:     	str	x8, [x27]
100ede4f4:     	b.ne	0x100ede1ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1e64>
100ede4f8:     	ldr	x8, [x27, #0x8]
100ede4fc:     	ldr	x8, [x8, #0x30]
100ede500:     	mov	x0, x27
100ede504:     	blr	x8
100ede508:     	b	0x100ede1ac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x1e64>
100ede50c:     	ldr	x9, [sp, #0x128]
100ede510:     	ldr	q0, [x9, #0x60]
100ede514:     	stur	q0, [x29, #-0xc0]
100ede518:     	ldr	x8, [x9, #0x70]
100ede51c:     	stur	x8, [x29, #-0xb0]
100ede520:     	stp	xzr, xzr, [x9, #0x68]
100ede524:     	str	xzr, [x9, #0x60]
100ede528:     	ldr	x8, [x22]
100ede52c:     	subs	x8, x8, #0x1
100ede530:     	str	x8, [x22]
100ede534:     	b.eq	0x100ede684 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x233c>
100ede538:     	mov	w26, #0xc5              ; =197
100ede53c:     	b	0x100ede638 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22f0>
100ede540:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100ede544:     	ldr	x2, [x8, #0x178]
100ede548:     	sub	x1, x29, #0xc0
100ede54c:     	ldr	x0, [sp, #0x128]
100ede550:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100ede554:     	ldur	x8, [x29, #-0xc0]
100ede558:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ede55c:     	ldr	x9, [x9, #0x388]
100ede560:     	cmp	x8, x9
100ede564:     	b.eq	0x100ede584 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x223c>
100ede568:     	cbz	x8, 0x100ede584 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x223c>
100ede56c:     	sub	x8, x29, #0xc0
100ede570:     	sub	x1, x29, #0xc0
100ede574:     	orr	x2, x8, #0x8
100ede578:     	add	x3, x8, #0x10
100ede57c:     	ldr	x0, [sp, #0x128]
100ede580:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100ede584:     	ldur	x1, [x29, #-0xb8]
100ede588:     	ldr	x8, [sp, #0x128]
100ede58c:     	ldr	x0, [x8, #0x140]
100ede590:     	bl	0x100ed4404 <_CHAIN_EXCEPTION>
100ede594:     	mov	w26, #0xc4              ; =196
100ede598:     	b	0x100ede638 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22f0>
100ede59c:     	ldr	x9, [sp, #0x128]
100ede5a0:     	ldr	q0, [x9, #0x60]
100ede5a4:     	stur	q0, [x29, #-0xc0]
100ede5a8:     	ldr	x8, [x9, #0x70]
100ede5ac:     	stur	x8, [x29, #-0xb0]
100ede5b0:     	str	xzr, [x9, #0x70]
100ede5b4:     	mov	w26, #0xc4              ; =196
100ede5b8:     	b	0x100ede634 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22ec>
100ede5bc:     	ldr	x9, [sp, #0x128]
100ede5c0:     	ldr	q0, [x9, #0x60]
100ede5c4:     	stur	q0, [x29, #-0xc0]
100ede5c8:     	ldr	x8, [x9, #0x70]
100ede5cc:     	stur	x8, [x29, #-0xb0]
100ede5d0:     	stp	xzr, xzr, [x9, #0x68]
100ede5d4:     	str	xzr, [x9, #0x60]
100ede5d8:     	ldr	x8, [x22]
100ede5dc:     	subs	x8, x8, #0x1
100ede5e0:     	str	x8, [x22]
100ede5e4:     	b.eq	0x100ede69c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2354>
100ede5e8:     	mov	w26, #0xc4              ; =196
100ede5ec:     	b	0x100ede638 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22f0>
100ede5f0:     	mov	w1, #0xb9               ; =185
100ede5f4:     	ldur	x8, [x29, #-0xb0]
100ede5f8:     	cbnz	x8, 0x100edd628 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x12e0>
100ede5fc:     	b	0x100edd63c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x12f4>
100ede600:     	ldr	x8, [x25, #0x8]
100ede604:     	ldr	x8, [x8, #0x30]
100ede608:     	mov	x0, x25
100ede60c:     	blr	x8
100ede610:     	mov	w26, #0xbb              ; =187
100ede614:     	b	0x100ede640 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22f8>
100ede618:     	ldr	x9, [sp, #0x128]
100ede61c:     	ldr	q0, [x9, #0x60]
100ede620:     	stur	q0, [x29, #-0xc0]
100ede624:     	ldr	x8, [x9, #0x70]
100ede628:     	stur	x8, [x29, #-0xb0]
100ede62c:     	str	xzr, [x9, #0x70]
100ede630:     	mov	w26, #0xbd              ; =189
100ede634:     	stp	xzr, xzr, [x9, #0x60]
100ede638:     	str	x27, [sp, #0xf0]
100ede63c:     	str	x25, [sp, #0xe0]
100ede640:     	mov	x24, x21
100ede644:     	mov	x28, x20
100ede648:     	ldur	q0, [x29, #-0xc0]
100ede64c:     	stur	q0, [x29, #-0xe0]
100ede650:     	ldur	x8, [x29, #-0xb0]
100ede654:     	stur	x8, [x29, #-0xd0]
100ede658:     	stp	xzr, xzr, [x29, #-0xb8]
100ede65c:     	stur	xzr, [x29, #-0xc0]
100ede660:     	ldr	x8, [x19]
100ede664:     	subs	x8, x8, #0x1
100ede668:     	str	x8, [x19]
100ede66c:     	b.ne	0x100edeee4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2b9c>
100ede670:     	ldr	x8, [x19, #0x8]
100ede674:     	ldr	x8, [x8, #0x30]
100ede678:     	mov	x0, x19
100ede67c:     	blr	x8
100ede680:     	b	0x100edeee4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2b9c>
100ede684:     	ldr	x8, [x22, #0x8]
100ede688:     	ldr	x8, [x8, #0x30]
100ede68c:     	mov	x0, x22
100ede690:     	blr	x8
100ede694:     	mov	w26, #0xc5              ; =197
100ede698:     	b	0x100ede638 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22f0>
100ede69c:     	ldr	x8, [x22, #0x8]
100ede6a0:     	ldr	x8, [x8, #0x30]
100ede6a4:     	mov	x0, x22
100ede6a8:     	blr	x8
100ede6ac:     	mov	w26, #0xc4              ; =196
100ede6b0:     	b	0x100ede638 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22f0>
100ede6b4:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100ede6b8:     	ldr	x2, [x8, #0x140]
100ede6bc:     	sub	x1, x29, #0xc0
100ede6c0:     	ldr	x0, [sp, #0x128]
100ede6c4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100ede6c8:     	ldur	x8, [x29, #-0xc0]
100ede6cc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ede6d0:     	ldr	x9, [x9, #0x388]
100ede6d4:     	cmp	x8, x9
100ede6d8:     	b.eq	0x100ede6f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x23b0>
100ede6dc:     	cbz	x8, 0x100ede6f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x23b0>
100ede6e0:     	sub	x8, x29, #0xc0
100ede6e4:     	sub	x1, x29, #0xc0
100ede6e8:     	orr	x2, x8, #0x8
100ede6ec:     	add	x3, x8, #0x10
100ede6f0:     	ldr	x0, [sp, #0x128]
100ede6f4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100ede6f8:     	ldur	x1, [x29, #-0xb8]
100ede6fc:     	ldr	x8, [sp, #0x128]
100ede700:     	ldr	x0, [x8, #0x140]
100ede704:     	bl	0x100ed4404 <_CHAIN_EXCEPTION>
100ede708:     	mov	w26, #0xbe              ; =190
100ede70c:     	b	0x100ede638 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22f0>
100ede710:     	ldr	x9, [sp, #0x128]
100ede714:     	ldr	q0, [x9, #0x60]
100ede718:     	stur	q0, [x29, #-0xc0]
100ede71c:     	ldr	x8, [x9, #0x70]
100ede720:     	stur	x8, [x29, #-0xb0]
100ede724:     	stp	xzr, xzr, [x9, #0x68]
100ede728:     	str	xzr, [x9, #0x60]
100ede72c:     	mov	w26, #0xc1              ; =193
100ede730:     	ldr	x8, [x22]
100ede734:     	subs	x8, x8, #0x1
100ede738:     	str	x8, [x22]
100ede73c:     	b.ne	0x100ede638 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22f0>
100ede740:     	b	0x100ede7e0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2498>
100ede744:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100ede748:     	ldr	x2, [x8, #0x170]
100ede74c:     	sub	x1, x29, #0xc0
100ede750:     	ldr	x0, [sp, #0x128]
100ede754:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100ede758:     	ldur	x8, [x29, #-0xc0]
100ede75c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100ede760:     	ldr	x9, [x9, #0x388]
100ede764:     	cmp	x8, x9
100ede768:     	b.eq	0x100ede788 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2440>
100ede76c:     	cbz	x8, 0x100ede788 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2440>
100ede770:     	sub	x8, x29, #0xc0
100ede774:     	sub	x1, x29, #0xc0
100ede778:     	orr	x2, x8, #0x8
100ede77c:     	add	x3, x8, #0x10
100ede780:     	ldr	x0, [sp, #0x128]
100ede784:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100ede788:     	ldur	x1, [x29, #-0xb8]
100ede78c:     	ldr	x8, [sp, #0x128]
100ede790:     	ldr	x0, [x8, #0x140]
100ede794:     	bl	0x100ed4404 <_CHAIN_EXCEPTION>
100ede798:     	mov	w26, #0xc2              ; =194
100ede79c:     	ldr	x8, [x22]
100ede7a0:     	subs	x8, x8, #0x1
100ede7a4:     	str	x8, [x22]
100ede7a8:     	b.ne	0x100ede638 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22f0>
100ede7ac:     	b	0x100ede7e0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2498>
100ede7b0:     	ldr	x9, [sp, #0x128]
100ede7b4:     	ldr	q0, [x9, #0x60]
100ede7b8:     	stur	q0, [x29, #-0xc0]
100ede7bc:     	ldr	x8, [x9, #0x70]
100ede7c0:     	stur	x8, [x29, #-0xb0]
100ede7c4:     	stp	xzr, xzr, [x9, #0x68]
100ede7c8:     	str	xzr, [x9, #0x60]
100ede7cc:     	mov	w26, #0xc2              ; =194
100ede7d0:     	ldr	x8, [x22]
100ede7d4:     	subs	x8, x8, #0x1
100ede7d8:     	str	x8, [x22]
100ede7dc:     	b.ne	0x100ede638 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22f0>
100ede7e0:     	ldr	x8, [x22, #0x8]
100ede7e4:     	ldr	x8, [x8, #0x30]
100ede7e8:     	mov	x0, x22
100ede7ec:     	blr	x8
100ede7f0:     	b	0x100ede638 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22f0>
100ede7f4:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100ede7f8:     	add	x0, x0, #0x9c7
100ede7fc:     	ldr	x1, [sp, #0xc0]
100ede800:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100ede804:     	ldr	x0, [sp, #0x128]
100ede808:     	bl	0x100ed42ec <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100ede80c:     	tbz	w0, #0x0, 0x100edeeac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2b64>
100ede810:     	cbz	x23, 0x100ede834 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x24ec>
100ede814:     	ldr	x8, [x23]
100ede818:     	subs	x8, x8, #0x1
100ede81c:     	str	x8, [x23]
100ede820:     	b.ne	0x100ede834 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x24ec>
100ede824:     	ldr	x8, [x23, #0x8]
100ede828:     	ldr	x8, [x8, #0x30]
100ede82c:     	mov	x0, x23
100ede830:     	blr	x8
100ede834:     	ldr	x9, [sp, #0xc0]
100ede838:     	ldr	x8, [x9]
100ede83c:     	subs	x8, x8, #0x1
100ede840:     	str	x8, [x9]
100ede844:     	b.ne	0x100ede858 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2510>
100ede848:     	ldr	x0, [sp, #0xc0]
100ede84c:     	ldr	x8, [x0, #0x8]
100ede850:     	ldr	x8, [x8, #0x30]
100ede854:     	blr	x8
100ede858:     	mov	w8, #0xc7               ; =199
100ede85c:     	ldr	x9, [sp, #0xb8]
100ede860:     	str	w8, [x9, #0x28]
100ede864:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100ede868:     	ldr	x2, [x8, #0x180]
100ede86c:     	ldr	x0, [sp, #0x128]
100ede870:     	ldr	x1, [sp, #0x100]
100ede874:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100ede878:     	cbz	x0, 0x100edef30 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2be8>
100ede87c:     	ldr	x8, [x0]
100ede880:     	subs	x8, x8, #0x1
100ede884:     	str	x8, [x0]
100ede888:     	b.ne	0x100ede898 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2550>
100ede88c:     	ldr	x8, [x0, #0x8]
100ede890:     	ldr	x8, [x8, #0x30]
100ede894:     	blr	x8
100ede898:     	bl	0x100edf948 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$select_best_person_keyframe_candidate>
100ede89c:     	cbz	x0, 0x100edf1a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2e58>
100ede8a0:     	ldr	x8, [sp, #0xc8]
100ede8a4:     	cbz	x8, 0x100edef58 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2c10>
100ede8a8:     	mov	x1, x0
100ede8ac:     	mov	w8, #0xc9               ; =201
100ede8b0:     	ldr	x9, [sp, #0xb8]
100ede8b4:     	str	w8, [x9, #0x28]
100ede8b8:     	ldr	x0, [sp, #0x128]
100ede8bc:     	ldr	x2, [sp, #0xc8]
100ede8c0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100ede8c4:     	cbz	x0, 0x100edefc4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2c7c>
100ede8c8:     	mov	x20, x0
100ede8cc:     	bl	0x100edfa6c <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_write_jpeg>
100ede8d0:     	cbz	x0, 0x100edf20c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2ec4>
100ede8d4:     	mov	x19, x0
100ede8d8:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100ede8dc:     	ldr	x2, [x8, #0x150]
100ede8e0:     	ldr	x0, [sp, #0x128]
100ede8e4:     	mov	x1, x20
100ede8e8:     	bl	0x100ed45a0 <_LOOKUP_SUBSCRIPT>
100ede8ec:     	cbz	x0, 0x100edf004 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2cbc>
100ede8f0:     	mov	x23, x0
100ede8f4:     	ldr	x8, [sp, #0x120]
100ede8f8:     	cbz	x8, 0x100edf024 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2cdc>
100ede8fc:     	mov	w8, #0xca               ; =202
100ede900:     	ldr	x9, [sp, #0xb8]
100ede904:     	str	w8, [x9, #0x28]
100ede908:     	ldr	x8, [sp, #0x108]
100ede90c:     	stp	x23, x8, [x29, #-0x80]
100ede910:     	ldp	x8, x0, [sp, #0x120]
100ede914:     	stur	x8, [x29, #-0x70]
100ede918:     	sub	x2, x29, #0x80
100ede91c:     	mov	x1, x19
100ede920:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100ede924:     	mov	x19, x0
100ede928:     	ldr	x8, [x23]
100ede92c:     	subs	x8, x8, #0x1
100ede930:     	str	x8, [x23]
100ede934:     	b.ne	0x100ede948 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2600>
100ede938:     	ldr	x8, [x23, #0x8]
100ede93c:     	ldr	x8, [x8, #0x30]
100ede940:     	mov	x0, x23
100ede944:     	blr	x8
100ede948:     	cbz	x19, 0x100edf004 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2cbc>
100ede94c:     	ldr	x8, [x19]
100ede950:     	subs	x8, x8, #0x1
100ede954:     	str	x8, [x19]
100ede958:     	b.ne	0x100ede96c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2624>
100ede95c:     	ldr	x8, [x19, #0x8]
100ede960:     	ldr	x8, [x8, #0x30]
100ede964:     	mov	x0, x19
100ede968:     	blr	x8
100ede96c:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100ede970:     	ldr	x0, [x8, #0xeb8]
100ede974:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100ede978:     	mov	x19, x0
100ede97c:     	bl	0x100ed41c8 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_finite_number>
100ede980:     	cbz	x0, 0x100edf248 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2f00>
100ede984:     	mov	x21, x0
100ede988:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ede98c:     	add	x8, x8, #0xf78
100ede990:     	ldr	x2, [x8, #0x160]
100ede994:     	ldr	x0, [sp, #0x128]
100ede998:     	mov	x1, x20
100ede99c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100ede9a0:     	cbz	x0, 0x100edf0a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2d58>
100ede9a4:     	mov	x23, x0
100ede9a8:     	mov	w8, #0xcb               ; =203
100ede9ac:     	ldr	x9, [sp, #0xb8]
100ede9b0:     	str	w8, [x9, #0x28]
100ede9b4:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100ede9b8:     	ldr	x2, [x8, #0x198]
100ede9bc:     	ldr	x0, [sp, #0x128]
100ede9c0:     	mov	x1, x23
100ede9c4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100ede9c8:     	mov	x22, x0
100ede9cc:     	ldr	x8, [x23]
100ede9d0:     	subs	x8, x8, #0x1
100ede9d4:     	str	x8, [x23]
100ede9d8:     	b.ne	0x100ede9ec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x26a4>
100ede9dc:     	ldr	x8, [x23, #0x8]
100ede9e0:     	ldr	x8, [x8, #0x30]
100ede9e4:     	mov	x0, x23
100ede9e8:     	blr	x8
100ede9ec:     	cbz	x22, 0x100edf0a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2d58>
100ede9f0:     	mov	w8, #0xcb               ; =203
100ede9f4:     	ldr	x9, [sp, #0xb8]
100ede9f8:     	str	w8, [x9, #0x28]
100ede9fc:     	ldr	x8, [sp, #0xf8]
100edea00:     	stp	x22, x8, [x29, #-0x80]
100edea04:     	sub	x2, x29, #0x80
100edea08:     	ldr	x0, [sp, #0x128]
100edea0c:     	mov	x1, x21
100edea10:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100edea14:     	mov	x21, x0
100edea18:     	ldr	x8, [x22]
100edea1c:     	subs	x8, x8, #0x1
100edea20:     	str	x8, [x22]
100edea24:     	b.ne	0x100edea38 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x26f0>
100edea28:     	ldr	x8, [x22, #0x8]
100edea2c:     	ldr	x8, [x8, #0x30]
100edea30:     	mov	x0, x22
100edea34:     	blr	x8
100edea38:     	cbz	x21, 0x100edf0a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2d58>
100edea3c:     	mov	w8, #0xcb               ; =203
100edea40:     	ldr	x9, [sp, #0xb8]
100edea44:     	str	w8, [x9, #0x28]
100edea48:     	ldr	x8, [sp, #0xf8]
100edea4c:     	stp	x8, x21, [x29, #-0x80]
100edea50:     	sub	x2, x29, #0x80
100edea54:     	ldr	x0, [sp, #0x128]
100edea58:     	mov	x1, x19
100edea5c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100edea60:     	mov	x19, x0
100edea64:     	ldr	x8, [x21]
100edea68:     	subs	x8, x8, #0x1
100edea6c:     	str	x8, [x21]
100edea70:     	b.ne	0x100edea84 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x273c>
100edea74:     	ldr	x8, [x21, #0x8]
100edea78:     	ldr	x8, [x8, #0x30]
100edea7c:     	mov	x0, x21
100edea80:     	blr	x8
100edea84:     	cbz	x19, 0x100edf0a0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2d58>
100edea88:     	cbz	x24, 0x100edeaac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2764>
100edea8c:     	ldr	x8, [x24]
100edea90:     	subs	x8, x8, #0x1
100edea94:     	str	x8, [x24]
100edea98:     	b.ne	0x100edeaac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2764>
100edea9c:     	ldr	x8, [x24, #0x8]
100edeaa0:     	ldr	x8, [x8, #0x30]
100edeaa4:     	mov	x0, x24
100edeaa8:     	blr	x8
100edeaac:     	adrp	x23, 0x102626000 <__MergedGlobals.72+0x140>
100edeab0:     	add	x23, x23, #0xeb8
100edeab4:     	ldr	x21, [x23, #0x2e8]
100edeab8:     	ldr	x0, [x23]
100edeabc:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100edeac0:     	mov	x22, x0
100edeac4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100edeac8:     	add	x8, x8, #0xf78
100edeacc:     	ldr	x24, [x8, #0x10]
100edead0:     	ldr	x0, [x23, #0x198]
100edead4:     	bl	0x100ed412c <_LOOKUP_BUILTIN>
100edead8:     	mov	x25, x0
100edeadc:     	mov	x0, x19
100edeae0:     	ldr	x1, [sp, #0xf8]
100edeae4:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
100edeae8:     	cbz	x0, 0x100edf0e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2da0>
100edeaec:     	mov	x23, x0
100edeaf0:     	ldr	x1, [sp, #0xa8]
100edeaf4:     	bl	0x102428a4c <_BINARY_OPERATION_MULT_OBJECT_OBJECT_OBJECT>
100edeaf8:     	mov	x27, x0
100edeafc:     	ldr	x8, [x23]
100edeb00:     	subs	x8, x8, #0x1
100edeb04:     	str	x8, [x23]
100edeb08:     	b.ne	0x100edeb1c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x27d4>
100edeb0c:     	ldr	x8, [x23, #0x8]
100edeb10:     	ldr	x8, [x8, #0x30]
100edeb14:     	mov	x0, x23
100edeb18:     	blr	x8
100edeb1c:     	cbz	x27, 0x100edf0e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2da0>
100edeb20:     	mov	w8, #0xcd               ; =205
100edeb24:     	ldr	x9, [sp, #0xb8]
100edeb28:     	str	w8, [x9, #0x28]
100edeb2c:     	ldr	x0, [sp, #0x128]
100edeb30:     	mov	x1, x25
100edeb34:     	mov	x2, x27
100edeb38:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100edeb3c:     	mov	x23, x0
100edeb40:     	ldr	x8, [x27]
100edeb44:     	subs	x8, x8, #0x1
100edeb48:     	str	x8, [x27]
100edeb4c:     	b.ne	0x100edeb60 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2818>
100edeb50:     	ldr	x8, [x27, #0x8]
100edeb54:     	ldr	x8, [x8, #0x30]
100edeb58:     	mov	x0, x27
100edeb5c:     	blr	x8
100edeb60:     	cbz	x23, 0x100edf0e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2da0>
100edeb64:     	mov	x0, x23
100edeb68:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100edeb6c:     	mov	x27, x0
100edeb70:     	ldr	x8, [x23]
100edeb74:     	subs	x8, x8, #0x1
100edeb78:     	str	x8, [x23]
100edeb7c:     	b.ne	0x100edeb90 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2848>
100edeb80:     	ldr	x8, [x23, #0x8]
100edeb84:     	ldr	x8, [x8, #0x30]
100edeb88:     	mov	x0, x23
100edeb8c:     	blr	x8
100edeb90:     	cbz	x27, 0x100edf0e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2da0>
100edeb94:     	mov	w8, #0xcd               ; =205
100edeb98:     	ldr	x9, [sp, #0xb8]
100edeb9c:     	str	w8, [x9, #0x28]
100edeba0:     	stp	x24, x27, [x29, #-0x80]
100edeba4:     	sub	x2, x29, #0x80
100edeba8:     	ldr	x0, [sp, #0x128]
100edebac:     	mov	x1, x22
100edebb0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100edebb4:     	mov	x23, x0
100edebb8:     	ldr	x8, [x27]
100edebbc:     	subs	x8, x8, #0x1
100edebc0:     	str	x8, [x27]
100edebc4:     	b.ne	0x100edebd8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2890>
100edebc8:     	ldr	x8, [x27, #0x8]
100edebcc:     	ldr	x8, [x8, #0x30]
100edebd0:     	mov	x0, x27
100edebd4:     	blr	x8
100edebd8:     	cbz	x23, 0x100edf0e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2da0>
100edebdc:     	mov	w0, #0x5                ; =5
100edebe0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100edebe4:     	str	x0, [sp, #0xc0]
100edebe8:     	mov	x1, x21
100edebec:     	mov	x2, x23
100edebf0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100edebf4:     	ldr	x8, [x23]
100edebf8:     	subs	x8, x8, #0x1
100edebfc:     	str	x8, [x23]
100edec00:     	b.ne	0x100edec14 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x28cc>
100edec04:     	ldr	x8, [x23, #0x8]
100edec08:     	ldr	x8, [x8, #0x30]
100edec0c:     	mov	x0, x23
100edec10:     	blr	x8
100edec14:     	adrp	x23, 0x102627000 <__MergedGlobals.92+0x258>
100edec18:     	add	x23, x23, #0x8
100edec1c:     	ldr	x1, [x23, #0x1a0]
100edec20:     	ldr	x0, [sp, #0xc0]
100edec24:     	mov	x2, x19
100edec28:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100edec2c:     	ldr	x21, [x23]
100edec30:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100edec34:     	add	x8, x8, #0xf78
100edec38:     	ldr	x2, [x8, #0x160]
100edec3c:     	ldr	x0, [sp, #0x128]
100edec40:     	mov	x1, x20
100edec44:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100edec48:     	cbz	x0, 0x100edf130 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2de8>
100edec4c:     	mov	x23, x0
100edec50:     	mov	w8, #0xcf               ; =207
100edec54:     	ldr	x9, [sp, #0xb8]
100edec58:     	str	w8, [x9, #0x28]
100edec5c:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edec60:     	ldr	x2, [x8, #0x1b0]
100edec64:     	ldr	x0, [sp, #0x128]
100edec68:     	mov	x1, x23
100edec6c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100edec70:     	mov	x27, x0
100edec74:     	ldr	x8, [x23]
100edec78:     	subs	x8, x8, #0x1
100edec7c:     	str	x8, [x23]
100edec80:     	b.ne	0x100edec94 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x294c>
100edec84:     	ldr	x8, [x23, #0x8]
100edec88:     	ldr	x8, [x8, #0x30]
100edec8c:     	mov	x0, x23
100edec90:     	blr	x8
100edec94:     	cbz	x27, 0x100edf130 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2de8>
100edec98:     	mov	x0, x27
100edec9c:     	bl	0x100ed2020 <_CHECK_IF_TRUE>
100edeca0:     	mov	x23, x0
100edeca4:     	ldr	x8, [x27]
100edeca8:     	subs	x8, x8, #0x1
100edecac:     	str	x8, [x27]
100edecb0:     	b.ne	0x100edecc4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x297c>
100edecb4:     	ldr	x8, [x27, #0x8]
100edecb8:     	ldr	x8, [x8, #0x30]
100edecbc:     	mov	x0, x27
100edecc0:     	blr	x8
100edecc4:     	cmn	w23, #0x1
100edecc8:     	b.eq	0x100edf130 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2de8>
100edeccc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edecd0:     	ldr	x8, [x8, #0x380]
100edecd4:     	cmp	w23, #0x0
100edecd8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edecdc:     	ldr	x9, [x9, #0x3a0]
100edece0:     	csel	x2, x8, x9, eq
100edece4:     	ldr	x0, [sp, #0xc0]
100edece8:     	mov	x1, x21
100edecec:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100edecf0:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edecf4:     	ldr	x21, [x8, #0x10]
100edecf8:     	bl	0x100ed41c8 <_module_var_accessor_backend$workers$person_replacement_keyframe_worker$_finite_number>
100edecfc:     	cbz	x0, 0x100edf6e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x33a0>
100eded00:     	mov	x22, x0
100eded04:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100eded08:     	add	x8, x8, #0xf78
100eded0c:     	ldr	x2, [x8, #0x160]
100eded10:     	ldr	x0, [sp, #0x128]
100eded14:     	mov	x1, x20
100eded18:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100eded1c:     	cbz	x0, 0x100edf1e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2ea0>
100eded20:     	mov	x23, x0
100eded24:     	mov	w8, #0xd0               ; =208
100eded28:     	ldr	x9, [sp, #0xb8]
100eded2c:     	str	w8, [x9, #0x28]
100eded30:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100eded34:     	ldr	x2, [x8, #0x1b8]
100eded38:     	ldr	x0, [sp, #0x128]
100eded3c:     	mov	x1, x23
100eded40:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100eded44:     	mov	x27, x0
100eded48:     	ldr	x8, [x23]
100eded4c:     	subs	x8, x8, #0x1
100eded50:     	str	x8, [x23]
100eded54:     	b.ne	0x100eded68 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2a20>
100eded58:     	ldr	x8, [x23, #0x8]
100eded5c:     	ldr	x8, [x8, #0x30]
100eded60:     	mov	x0, x23
100eded64:     	blr	x8
100eded68:     	cbz	x27, 0x100edf1e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2ea0>
100eded6c:     	mov	w8, #0xd0               ; =208
100eded70:     	ldr	x9, [sp, #0xb8]
100eded74:     	str	w8, [x9, #0x28]
100eded78:     	ldr	x0, [sp, #0x128]
100eded7c:     	mov	x1, x22
100eded80:     	mov	x2, x27
100eded84:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100eded88:     	mov	x23, x0
100eded8c:     	ldr	x8, [x27]
100eded90:     	subs	x8, x8, #0x1
100eded94:     	str	x8, [x27]
100eded98:     	b.ne	0x100ededac <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2a64>
100eded9c:     	ldr	x8, [x27, #0x8]
100ededa0:     	ldr	x8, [x8, #0x30]
100ededa4:     	mov	x0, x27
100ededa8:     	blr	x8
100ededac:     	cbz	x23, 0x100edf1e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2ea0>
100ededb0:     	ldr	x0, [sp, #0xc0]
100ededb4:     	mov	x1, x21
100ededb8:     	mov	x2, x23
100ededbc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100ededc0:     	ldr	x8, [x23]
100ededc4:     	subs	x8, x8, #0x1
100ededc8:     	str	x8, [x23]
100ededcc:     	b.ne	0x100edede0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2a98>
100ededd0:     	ldr	x8, [x23, #0x8]
100ededd4:     	ldr	x8, [x8, #0x30]
100ededd8:     	mov	x0, x23
100ededdc:     	blr	x8
100edede0:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edede4:     	ldr	x21, [x8, #0x1c0]
100edede8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100ededec:     	add	x8, x8, #0xf78
100ededf0:     	ldr	x2, [x8, #0x160]
100ededf4:     	ldr	x0, [sp, #0x128]
100ededf8:     	mov	x1, x20
100ededfc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100edee00:     	cbz	x0, 0x100edf224 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2edc>
100edee04:     	mov	x27, x0
100edee08:     	mov	w8, #0xd1               ; =209
100edee0c:     	ldr	x9, [sp, #0xb8]
100edee10:     	str	w8, [x9, #0x28]
100edee14:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100edee18:     	ldr	x2, [x8, #0xfb0]
100edee1c:     	ldr	x0, [sp, #0x128]
100edee20:     	mov	x1, x27
100edee24:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100edee28:     	mov	x23, x0
100edee2c:     	ldr	x8, [x27]
100edee30:     	subs	x8, x8, #0x1
100edee34:     	str	x8, [x27]
100edee38:     	b.ne	0x100edee4c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2b04>
100edee3c:     	ldr	x8, [x27, #0x8]
100edee40:     	ldr	x8, [x8, #0x30]
100edee44:     	mov	x0, x27
100edee48:     	blr	x8
100edee4c:     	cbz	x23, 0x100edf224 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2edc>
100edee50:     	mov	x0, x23
100edee54:     	bl	0x100ed2020 <_CHECK_IF_TRUE>
100edee58:     	cmp	w0, #0x1
100edee5c:     	b.eq	0x100edf294 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2f4c>
100edee60:     	cmn	w0, #0x1
100edee64:     	b.ne	0x100edf260 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2f18>
100edee68:     	ldr	x9, [sp, #0x128]
100edee6c:     	ldr	q0, [x9, #0x60]
100edee70:     	stur	q0, [x29, #-0xc0]
100edee74:     	ldr	x8, [x9, #0x70]
100edee78:     	stur	x8, [x29, #-0xb0]
100edee7c:     	stp	xzr, xzr, [x9, #0x68]
100edee80:     	str	xzr, [x9, #0x60]
100edee84:     	ldr	x8, [x23]
100edee88:     	subs	x8, x8, #0x1
100edee8c:     	str	x8, [x23]
100edee90:     	b.ne	0x100edeea4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2b5c>
100edee94:     	ldr	x8, [x23, #0x8]
100edee98:     	ldr	x8, [x8, #0x30]
100edee9c:     	mov	x0, x23
100edeea0:     	blr	x8
100edeea4:     	mov	w23, #0xd1              ; =209
100edeea8:     	b	0x100edf150 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2e08>
100edeeac:     	ldr	x9, [sp, #0x128]
100edeeb0:     	ldr	q0, [x9, #0x60]
100edeeb4:     	stur	q0, [x29, #-0xc0]
100edeeb8:     	ldr	x8, [x9, #0x70]
100edeebc:     	stp	xzr, xzr, [x9, #0x68]
100edeec0:     	str	xzr, [x9, #0x60]
100edeec4:     	stur	x8, [x29, #-0xd0]
100edeec8:     	ldur	q0, [x29, #-0xc0]
100edeecc:     	stur	q0, [x29, #-0xe0]
100edeed0:     	stp	xzr, xzr, [x29, #-0xb8]
100edeed4:     	stur	xzr, [x29, #-0xc0]
100edeed8:     	mov	w26, #0xba              ; =186
100edeedc:     	mov	x19, x23
100edeee0:     	cbnz	x23, 0x100ede660 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2318>
100edeee4:     	ldr	x9, [sp, #0xc0]
100edeee8:     	ldr	x8, [x9]
100edeeec:     	subs	x8, x8, #0x1
100edeef0:     	str	x8, [x9]
100edeef4:     	b.ne	0x100edef08 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2bc0>
100edeef8:     	ldr	x0, [sp, #0xc0]
100edeefc:     	ldr	x8, [x0, #0x8]
100edef00:     	ldr	x8, [x8, #0x30]
100edef04:     	blr	x8
100edef08:     	ldur	q0, [x29, #-0xe0]
100edef0c:     	stur	q0, [x29, #-0xc0]
100edef10:     	ldur	x8, [x29, #-0xd0]
100edef14:     	stur	x8, [x29, #-0xb0]
100edef18:     	mov	x1, x26
100edef1c:     	ldp	x19, x25, [sp, #0xa8]
100edef20:     	ldr	x20, [sp, #0x128]
100edef24:     	ldr	x27, [sp, #0xe0]
100edef28:     	ldr	x21, [sp, #0xb8]
100edef2c:     	b	0x100edd544 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x11fc>
100edef30:     	mov	x13, #0x0               ; =0
100edef34:     	ldr	x9, [sp, #0x128]
100edef38:     	ldr	q0, [x9, #0x60]
100edef3c:     	stur	q0, [x29, #-0xc0]
100edef40:     	ldr	x8, [x9, #0x70]
100edef44:     	stur	x8, [x29, #-0xb0]
100edef48:     	stp	xzr, xzr, [x9, #0x68]
100edef4c:     	str	xzr, [x9, #0x60]
100edef50:     	mov	w1, #0xc7               ; =199
100edef54:     	b	0x100edefe8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2ca0>
100edef58:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edef5c:     	ldr	x2, [x8, #0x140]
100edef60:     	sub	x1, x29, #0xc0
100edef64:     	ldr	x0, [sp, #0x128]
100edef68:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100edef6c:     	ldur	x8, [x29, #-0xc0]
100edef70:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edef74:     	ldr	x9, [x9, #0x388]
100edef78:     	cmp	x8, x9
100edef7c:     	b.eq	0x100edef9c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2c54>
100edef80:     	cbz	x8, 0x100edef9c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2c54>
100edef84:     	sub	x8, x29, #0xc0
100edef88:     	sub	x1, x29, #0xc0
100edef8c:     	orr	x2, x8, #0x8
100edef90:     	add	x3, x8, #0x10
100edef94:     	ldr	x0, [sp, #0x128]
100edef98:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100edef9c:     	ldur	x1, [x29, #-0xb8]
100edefa0:     	ldr	x8, [sp, #0x128]
100edefa4:     	ldr	x0, [x8, #0x140]
100edefa8:     	bl	0x100ed4404 <_CHAIN_EXCEPTION>
100edefac:     	mov	x13, #0x0               ; =0
100edefb0:     	mov	x10, #0x0               ; =0
100edefb4:     	mov	w1, #0xc9               ; =201
100edefb8:     	ldp	x22, x15, [sp, #0xf8]
100edefbc:     	ldr	x9, [sp, #0xd0]
100edefc0:     	b	0x100edeff0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2ca8>
100edefc4:     	mov	x13, #0x0               ; =0
100edefc8:     	ldr	x9, [sp, #0x128]
100edefcc:     	ldr	q0, [x9, #0x60]
100edefd0:     	stur	q0, [x29, #-0xc0]
100edefd4:     	ldr	x8, [x9, #0x70]
100edefd8:     	stur	x8, [x29, #-0xb0]
100edefdc:     	stp	xzr, xzr, [x9, #0x68]
100edefe0:     	str	xzr, [x9, #0x60]
100edefe4:     	mov	w1, #0xc9               ; =201
100edefe8:     	ldp	x22, x15, [sp, #0xf8]
100edefec:     	ldp	x10, x9, [sp, #0xc8]
100edeff0:     	ldp	x19, x25, [sp, #0xa8]
100edeff4:     	ldr	x11, [sp, #0xf0]
100edeff8:     	ldr	x27, [sp, #0xe0]
100edeffc:     	ldr	x21, [sp, #0xb8]
100edf000:     	b	0x100edd910 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x15c8>
100edf004:     	ldr	x9, [sp, #0x128]
100edf008:     	ldr	q0, [x9, #0x60]
100edf00c:     	stur	q0, [x29, #-0xc0]
100edf010:     	ldr	x8, [x9, #0x70]
100edf014:     	stur	x8, [x29, #-0xb0]
100edf018:     	stp	xzr, xzr, [x9, #0x68]
100edf01c:     	str	xzr, [x9, #0x60]
100edf020:     	b	0x100edf098 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2d50>
100edf024:     	ldr	x8, [x23]
100edf028:     	subs	x8, x8, #0x1
100edf02c:     	str	x8, [x23]
100edf030:     	b.ne	0x100edf044 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2cfc>
100edf034:     	ldr	x8, [x23, #0x8]
100edf038:     	ldr	x8, [x8, #0x30]
100edf03c:     	mov	x0, x23
100edf040:     	blr	x8
100edf044:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edf048:     	ldr	x2, [x8, #0x128]
100edf04c:     	sub	x1, x29, #0xc0
100edf050:     	ldr	x0, [sp, #0x128]
100edf054:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100edf058:     	ldur	x8, [x29, #-0xc0]
100edf05c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100edf060:     	ldr	x9, [x9, #0x388]
100edf064:     	cmp	x8, x9
100edf068:     	b.eq	0x100edf088 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2d40>
100edf06c:     	cbz	x8, 0x100edf088 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2d40>
100edf070:     	sub	x8, x29, #0xc0
100edf074:     	sub	x1, x29, #0xc0
100edf078:     	orr	x2, x8, #0x8
100edf07c:     	add	x3, x8, #0x10
100edf080:     	ldr	x0, [sp, #0x128]
100edf084:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100edf088:     	ldur	x1, [x29, #-0xb8]
100edf08c:     	ldr	x8, [sp, #0x128]
100edf090:     	ldr	x0, [x8, #0x140]
100edf094:     	bl	0x100ed4404 <_CHAIN_EXCEPTION>
100edf098:     	mov	w1, #0xca               ; =202
100edf09c:     	b	0x100edf0c0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2d78>
100edf0a0:     	ldr	x9, [sp, #0x128]
100edf0a4:     	ldr	q0, [x9, #0x60]
100edf0a8:     	stur	q0, [x29, #-0xc0]
100edf0ac:     	ldr	x8, [x9, #0x70]
100edf0b0:     	stur	x8, [x29, #-0xb0]
100edf0b4:     	stp	xzr, xzr, [x9, #0x68]
100edf0b8:     	str	xzr, [x9, #0x60]
100edf0bc:     	mov	w1, #0xcb               ; =203
100edf0c0:     	ldp	x22, x15, [sp, #0xf8]
100edf0c4:     	ldp	x10, x9, [sp, #0xc8]
100edf0c8:     	ldp	x19, x25, [sp, #0xa8]
100edf0cc:     	ldr	x11, [sp, #0xf0]
100edf0d0:     	ldr	x27, [sp, #0xe0]
100edf0d4:     	ldr	x21, [sp, #0xb8]
100edf0d8:     	mov	x12, x28
100edf0dc:     	mov	x13, x20
100edf0e0:     	mov	x14, x24
100edf0e4:     	b	0x100edc938 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5f0>
100edf0e8:     	ldr	x9, [sp, #0x128]
100edf0ec:     	ldr	q0, [x9, #0x60]
100edf0f0:     	stur	q0, [x29, #-0xc0]
100edf0f4:     	ldr	x8, [x9, #0x70]
100edf0f8:     	stur	x8, [x29, #-0xb0]
100edf0fc:     	stp	xzr, xzr, [x9, #0x68]
100edf100:     	str	xzr, [x9, #0x60]
100edf104:     	mov	w1, #0xcd               ; =205
100edf108:     	mov	x14, x19
100edf10c:     	ldp	x22, x15, [sp, #0xf8]
100edf110:     	ldp	x10, x9, [sp, #0xc8]
100edf114:     	ldp	x19, x25, [sp, #0xa8]
100edf118:     	ldr	x11, [sp, #0xf0]
100edf11c:     	ldr	x27, [sp, #0xe0]
100edf120:     	ldr	x21, [sp, #0xb8]
100edf124:     	mov	x12, x28
100edf128:     	mov	x13, x20
100edf12c:     	b	0x100edc938 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5f0>
100edf130:     	ldr	x9, [sp, #0x128]
100edf134:     	ldr	q0, [x9, #0x60]
100edf138:     	stur	q0, [x29, #-0xc0]
100edf13c:     	ldr	x8, [x9, #0x70]
100edf140:     	stur	x8, [x29, #-0xb0]
100edf144:     	stp	xzr, xzr, [x9, #0x68]
100edf148:     	str	xzr, [x9, #0x60]
100edf14c:     	mov	w23, #0xcf              ; =207
100edf150:     	ldr	x8, [sp, #0xc0]
100edf154:     	ldr	x9, [x8]
100edf158:     	subs	x9, x9, #0x1
100edf15c:     	str	x9, [x8]
100edf160:     	b.ne	0x100edf174 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2e2c>
100edf164:     	ldr	x0, [sp, #0xc0]
100edf168:     	ldr	x8, [x0, #0x8]
100edf16c:     	ldr	x8, [x8, #0x30]
100edf170:     	blr	x8
100edf174:     	mov	x14, x19
100edf178:     	ldp	x22, x15, [sp, #0xf8]
100edf17c:     	ldp	x10, x9, [sp, #0xc8]
100edf180:     	ldp	x19, x25, [sp, #0xa8]
100edf184:     	ldr	x11, [sp, #0xf0]
100edf188:     	ldr	x27, [sp, #0xe0]
100edf18c:     	ldr	x21, [sp, #0xb8]
100edf190:     	mov	x12, x28
100edf194:     	mov	x13, x20
100edf198:     	mov	x1, x23
100edf19c:     	b	0x100edc938 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x5f0>
100edf1a0:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edf1a4:     	ldr	x2, [x8, #0x188]
100edf1a8:     	sub	x1, x29, #0xc0
100edf1ac:     	ldr	x0, [sp, #0x128]
100edf1b0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100edf1b4:     	mov	x13, #0x0               ; =0
100edf1b8:     	b	0x100edefe4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2c9c>
100edf1bc:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edf1c0:     	ldr	x2, [x8, #0x160]
100edf1c4:     	sub	x1, x29, #0xc0
100edf1c8:     	ldr	x0, [sp, #0x128]
100edf1cc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100edf1d0:     	mov	w26, #0xc1              ; =193
100edf1d4:     	ldr	x8, [x22]
100edf1d8:     	subs	x8, x8, #0x1
100edf1dc:     	str	x8, [x22]
100edf1e0:     	b.ne	0x100ede638 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x22f0>
100edf1e4:     	b	0x100ede7e0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2498>
100edf1e8:     	ldr	x9, [sp, #0x128]
100edf1ec:     	ldr	q0, [x9, #0x60]
100edf1f0:     	stur	q0, [x29, #-0xc0]
100edf1f4:     	ldr	x8, [x9, #0x70]
100edf1f8:     	stur	x8, [x29, #-0xb0]
100edf1fc:     	stp	xzr, xzr, [x9, #0x68]
100edf200:     	str	xzr, [x9, #0x60]
100edf204:     	mov	w23, #0xd0              ; =208
100edf208:     	b	0x100edf150 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2e08>
100edf20c:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edf210:     	ldr	x2, [x8, #0x190]
100edf214:     	sub	x1, x29, #0xc0
100edf218:     	ldr	x0, [sp, #0x128]
100edf21c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100edf220:     	b	0x100edf098 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2d50>
100edf224:     	ldr	x9, [sp, #0x128]
100edf228:     	ldr	q0, [x9, #0x60]
100edf22c:     	stur	q0, [x29, #-0xc0]
100edf230:     	ldr	x8, [x9, #0x70]
100edf234:     	stur	x8, [x29, #-0xb0]
100edf238:     	stp	xzr, xzr, [x9, #0x68]
100edf23c:     	str	xzr, [x9, #0x60]
100edf240:     	mov	w23, #0xd1              ; =209
100edf244:     	b	0x100edf150 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2e08>
100edf248:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100edf24c:     	ldr	x2, [x8, #0xec0]
100edf250:     	sub	x1, x29, #0xc0
100edf254:     	ldr	x0, [sp, #0x128]
100edf258:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100edf25c:     	b	0x100edf0bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2d74>
100edf260:     	ldr	x8, [x23]
100edf264:     	subs	x8, x8, #0x1
100edf268:     	str	x8, [x23]
100edf26c:     	b.ne	0x100edf280 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2f38>
100edf270:     	ldr	x8, [x23, #0x8]
100edf274:     	ldr	x8, [x8, #0x30]
100edf278:     	mov	x0, x23
100edf27c:     	blr	x8
100edf280:     	adrp	x8, 0x102627000 <__MergedGlobals.92+0x258>
100edf284:     	ldr	x1, [x8, #0x1c8]
100edf288:     	ldr	x0, [sp, #0x128]
100edf28c:     	bl	0x10240e5d4 <_DEEP_COPY_DICT>
100edf290:     	mov	x23, x0
100edf294:     	ldr	x0, [sp, #0xc0]
100edf298:     	mov	x1, x21
100edf29c:     	mov	x2, x23
100edf2a0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100edf2a4:     	ldr	x8, [x23]
100edf2a8:     	subs	x8, x8, #0x1
100edf2ac:     	str	x8, [x23]
100edf2b0:     	b.ne	0x100edf2c4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2f7c>
100edf2b4:     	ldr	x8, [x23, #0x8]
100edf2b8:     	ldr	x8, [x8, #0x30]
100edf2bc:     	mov	x0, x23
100edf2c0:     	blr	x8
100edf2c4:     	ldr	x8, [sp, #0x128]
100edf2c8:     	ldr	x0, [x8, #0x38]
100edf2cc:     	bl	0x100ed1408 <_popFrameStack>
100edf2d0:     	ldr	x9, [sp, #0x100]
100edf2d4:     	ldr	x8, [x9]
100edf2d8:     	subs	x8, x8, #0x1
100edf2dc:     	str	x8, [x9]
100edf2e0:     	b.eq	0x100edf350 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x3008>
100edf2e4:     	ldr	x9, [sp, #0xf8]
100edf2e8:     	ldr	x8, [x9]
100edf2ec:     	subs	x8, x8, #0x1
100edf2f0:     	str	x8, [x9]
100edf2f4:     	b.eq	0x100edf374 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x302c>
100edf2f8:     	ldr	x9, [sp, #0xd0]
100edf2fc:     	ldr	x8, [x9]
100edf300:     	subs	x8, x8, #0x1
100edf304:     	str	x8, [x9]
100edf308:     	b.eq	0x100edf398 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x3050>
100edf30c:     	ldr	x9, [sp, #0xa8]
100edf310:     	ldr	x8, [x9]
100edf314:     	subs	x8, x8, #0x1
100edf318:     	str	x8, [x9]
100edf31c:     	b.eq	0x100edf3bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x3074>
100edf320:     	ldr	x9, [sp, #0xb0]
100edf324:     	ldr	x8, [x9]
100edf328:     	subs	x8, x8, #0x1
100edf32c:     	str	x8, [x9]
100edf330:     	b.eq	0x100edf3e0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x3098>
100edf334:     	ldr	x9, [sp, #0xc8]
100edf338:     	ldr	x8, [x9]
100edf33c:     	subs	x8, x8, #0x1
100edf340:     	str	x8, [x9]
100edf344:     	b.eq	0x100edf404 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x30bc>
100edf348:     	cbnz	x28, 0x100edf418 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x30d0>
100edf34c:     	b	0x100edf438 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x30f0>
100edf350:     	ldr	x0, [sp, #0x100]
100edf354:     	ldr	x8, [x0, #0x8]
100edf358:     	ldr	x8, [x8, #0x30]
100edf35c:     	blr	x8
100edf360:     	ldr	x9, [sp, #0xf8]
100edf364:     	ldr	x8, [x9]
100edf368:     	subs	x8, x8, #0x1
100edf36c:     	str	x8, [x9]
100edf370:     	b.ne	0x100edf2f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2fb0>
100edf374:     	ldr	x0, [sp, #0xf8]
100edf378:     	ldr	x8, [x0, #0x8]
100edf37c:     	ldr	x8, [x8, #0x30]
100edf380:     	blr	x8
100edf384:     	ldr	x9, [sp, #0xd0]
100edf388:     	ldr	x8, [x9]
100edf38c:     	subs	x8, x8, #0x1
100edf390:     	str	x8, [x9]
100edf394:     	b.ne	0x100edf30c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2fc4>
100edf398:     	ldr	x0, [sp, #0xd0]
100edf39c:     	ldr	x8, [x0, #0x8]
100edf3a0:     	ldr	x8, [x8, #0x30]
100edf3a4:     	blr	x8
100edf3a8:     	ldr	x9, [sp, #0xa8]
100edf3ac:     	ldr	x8, [x9]
100edf3b0:     	subs	x8, x8, #0x1
100edf3b4:     	str	x8, [x9]
100edf3b8:     	b.ne	0x100edf320 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2fd8>
100edf3bc:     	ldr	x0, [sp, #0xa8]
100edf3c0:     	ldr	x8, [x0, #0x8]
100edf3c4:     	ldr	x8, [x8, #0x30]
100edf3c8:     	blr	x8
100edf3cc:     	ldr	x9, [sp, #0xb0]
100edf3d0:     	ldr	x8, [x9]
100edf3d4:     	subs	x8, x8, #0x1
100edf3d8:     	str	x8, [x9]
100edf3dc:     	b.ne	0x100edf334 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2fec>
100edf3e0:     	ldr	x0, [sp, #0xb0]
100edf3e4:     	ldr	x8, [x0, #0x8]
100edf3e8:     	ldr	x8, [x8, #0x30]
100edf3ec:     	blr	x8
100edf3f0:     	ldr	x9, [sp, #0xc8]
100edf3f4:     	ldr	x8, [x9]
100edf3f8:     	subs	x8, x8, #0x1
100edf3fc:     	str	x8, [x9]
100edf400:     	b.ne	0x100edf348 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x3000>
100edf404:     	ldr	x0, [sp, #0xc8]
100edf408:     	ldr	x8, [x0, #0x8]
100edf40c:     	ldr	x8, [x8, #0x30]
100edf410:     	blr	x8
100edf414:     	cbz	x28, 0x100edf438 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x30f0>
100edf418:     	ldr	x8, [x28]
100edf41c:     	subs	x8, x8, #0x1
100edf420:     	str	x8, [x28]
100edf424:     	b.ne	0x100edf438 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x30f0>
100edf428:     	ldr	x8, [x28, #0x8]
100edf42c:     	ldr	x8, [x8, #0x30]
100edf430:     	mov	x0, x28
100edf434:     	blr	x8
100edf438:     	ldr	x8, [x19]
100edf43c:     	subs	x8, x8, #0x1
100edf440:     	str	x8, [x19]
100edf444:     	b.ne	0x100edf458 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x3110>
100edf448:     	ldr	x8, [x19, #0x8]
100edf44c:     	ldr	x8, [x8, #0x30]
100edf450:     	mov	x0, x19
100edf454:     	blr	x8
100edf458:     	ldr	x8, [sp, #0xe0]
100edf45c:     	cbz	x8, 0x100edf484 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x313c>
100edf460:     	ldr	x9, [sp, #0xe0]
100edf464:     	ldr	x8, [x9]
100edf468:     	subs	x8, x8, #0x1
100edf46c:     	str	x8, [x9]
100edf470:     	b.ne	0x100edf484 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x313c>
100edf474:     	ldr	x0, [sp, #0xe0]
100edf478:     	ldr	x8, [x0, #0x8]
100edf47c:     	ldr	x8, [x8, #0x30]
100edf480:     	blr	x8
100edf484:     	ldr	x8, [sp, #0xf0]
100edf488:     	cbz	x8, 0x100edf4b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x3168>
100edf48c:     	ldr	x9, [sp, #0xf0]
100edf490:     	ldr	x8, [x9]
100edf494:     	subs	x8, x8, #0x1
100edf498:     	str	x8, [x9]
100edf49c:     	b.ne	0x100edf4b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x3168>
100edf4a0:     	ldr	x0, [sp, #0xf0]
100edf4a4:     	ldr	x8, [x0, #0x8]
100edf4a8:     	ldr	x8, [x8, #0x30]
100edf4ac:     	blr	x8
100edf4b0:     	ldr	x8, [x20]
100edf4b4:     	subs	x8, x8, #0x1
100edf4b8:     	str	x8, [x20]
100edf4bc:     	b.eq	0x100edf590 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x3248>
100edf4c0:     	ldr	x9, [sp, #0x148]
100edf4c4:     	ldr	x8, [x9]
100edf4c8:     	subs	x8, x8, #0x1
100edf4cc:     	str	x8, [x9]
100edf4d0:     	b.eq	0x100edf5b4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x326c>
100edf4d4:     	ldr	x9, [sp, #0x140]
100edf4d8:     	ldr	x8, [x9]
100edf4dc:     	subs	x8, x8, #0x1
100edf4e0:     	str	x8, [x9]
100edf4e4:     	b.eq	0x100edf5d8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x3290>
100edf4e8:     	ldr	x9, [sp, #0x138]
100edf4ec:     	ldr	x8, [x9]
100edf4f0:     	subs	x8, x8, #0x1
100edf4f4:     	str	x8, [x9]
100edf4f8:     	b.eq	0x100edf5fc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x32b4>
100edf4fc:     	ldr	x9, [sp, #0x108]
100edf500:     	ldr	x8, [x9]
100edf504:     	subs	x8, x8, #0x1
100edf508:     	str	x8, [x9]
100edf50c:     	b.eq	0x100edf620 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x32d8>
100edf510:     	ldr	x9, [sp, #0x130]
100edf514:     	ldr	x8, [x9]
100edf518:     	subs	x8, x8, #0x1
100edf51c:     	str	x8, [x9]
100edf520:     	b.eq	0x100edf644 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x32fc>
100edf524:     	ldr	x9, [sp, #0x120]
100edf528:     	ldr	x8, [x9]
100edf52c:     	subs	x8, x8, #0x1
100edf530:     	str	x8, [x9]
100edf534:     	b.eq	0x100edf668 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x3320>
100edf538:     	ldr	x9, [sp, #0x110]
100edf53c:     	ldr	x8, [x9]
100edf540:     	subs	x8, x8, #0x1
100edf544:     	str	x8, [x9]
100edf548:     	b.eq	0x100edf68c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x3344>
100edf54c:     	ldr	x9, [sp, #0xe8]
100edf550:     	ldr	x8, [x9]
100edf554:     	subs	x8, x8, #0x1
100edf558:     	str	x8, [x9]
100edf55c:     	b.eq	0x100edf6b0 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x3368>
100edf560:     	ldr	x9, [sp, #0xd8]
100edf564:     	ldr	x8, [x9]
100edf568:     	subs	x8, x8, #0x1
100edf56c:     	str	x8, [x9]
100edf570:     	b.eq	0x100edf6d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x338c>
100edf574:     	ldr	x19, [sp, #0x118]
100edf578:     	ldr	x8, [x19]
100edf57c:     	subs	x8, x8, #0x1
100edf580:     	str	x8, [x19]
100edf584:     	ldr	x0, [sp, #0xc0]
100edf588:     	b.ne	0x100edce44 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xafc>
100edf58c:     	b	0x100edce2c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0xae4>
100edf590:     	ldr	x8, [x20, #0x8]
100edf594:     	ldr	x8, [x8, #0x30]
100edf598:     	mov	x0, x20
100edf59c:     	blr	x8
100edf5a0:     	ldr	x9, [sp, #0x148]
100edf5a4:     	ldr	x8, [x9]
100edf5a8:     	subs	x8, x8, #0x1
100edf5ac:     	str	x8, [x9]
100edf5b0:     	b.ne	0x100edf4d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x318c>
100edf5b4:     	ldr	x0, [sp, #0x148]
100edf5b8:     	ldr	x8, [x0, #0x8]
100edf5bc:     	ldr	x8, [x8, #0x30]
100edf5c0:     	blr	x8
100edf5c4:     	ldr	x9, [sp, #0x140]
100edf5c8:     	ldr	x8, [x9]
100edf5cc:     	subs	x8, x8, #0x1
100edf5d0:     	str	x8, [x9]
100edf5d4:     	b.ne	0x100edf4e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x31a0>
100edf5d8:     	ldr	x0, [sp, #0x140]
100edf5dc:     	ldr	x8, [x0, #0x8]
100edf5e0:     	ldr	x8, [x8, #0x30]
100edf5e4:     	blr	x8
100edf5e8:     	ldr	x9, [sp, #0x138]
100edf5ec:     	ldr	x8, [x9]
100edf5f0:     	subs	x8, x8, #0x1
100edf5f4:     	str	x8, [x9]
100edf5f8:     	b.ne	0x100edf4fc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x31b4>
100edf5fc:     	ldr	x0, [sp, #0x138]
100edf600:     	ldr	x8, [x0, #0x8]
100edf604:     	ldr	x8, [x8, #0x30]
100edf608:     	blr	x8
100edf60c:     	ldr	x9, [sp, #0x108]
100edf610:     	ldr	x8, [x9]
100edf614:     	subs	x8, x8, #0x1
100edf618:     	str	x8, [x9]
100edf61c:     	b.ne	0x100edf510 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x31c8>
100edf620:     	ldr	x0, [sp, #0x108]
100edf624:     	ldr	x8, [x0, #0x8]
100edf628:     	ldr	x8, [x8, #0x30]
100edf62c:     	blr	x8
100edf630:     	ldr	x9, [sp, #0x130]
100edf634:     	ldr	x8, [x9]
100edf638:     	subs	x8, x8, #0x1
100edf63c:     	str	x8, [x9]
100edf640:     	b.ne	0x100edf524 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x31dc>
100edf644:     	ldr	x0, [sp, #0x130]
100edf648:     	ldr	x8, [x0, #0x8]
100edf64c:     	ldr	x8, [x8, #0x30]
100edf650:     	blr	x8
100edf654:     	ldr	x9, [sp, #0x120]
100edf658:     	ldr	x8, [x9]
100edf65c:     	subs	x8, x8, #0x1
100edf660:     	str	x8, [x9]
100edf664:     	b.ne	0x100edf538 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x31f0>
100edf668:     	ldr	x0, [sp, #0x120]
100edf66c:     	ldr	x8, [x0, #0x8]
100edf670:     	ldr	x8, [x8, #0x30]
100edf674:     	blr	x8
100edf678:     	ldr	x9, [sp, #0x110]
100edf67c:     	ldr	x8, [x9]
100edf680:     	subs	x8, x8, #0x1
100edf684:     	str	x8, [x9]
100edf688:     	b.ne	0x100edf54c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x3204>
100edf68c:     	ldr	x0, [sp, #0x110]
100edf690:     	ldr	x8, [x0, #0x8]
100edf694:     	ldr	x8, [x8, #0x30]
100edf698:     	blr	x8
100edf69c:     	ldr	x9, [sp, #0xe8]
100edf6a0:     	ldr	x8, [x9]
100edf6a4:     	subs	x8, x8, #0x1
100edf6a8:     	str	x8, [x9]
100edf6ac:     	b.ne	0x100edf560 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x3218>
100edf6b0:     	ldr	x0, [sp, #0xe8]
100edf6b4:     	ldr	x8, [x0, #0x8]
100edf6b8:     	ldr	x8, [x8, #0x30]
100edf6bc:     	blr	x8
100edf6c0:     	ldr	x9, [sp, #0xd8]
100edf6c4:     	ldr	x8, [x9]
100edf6c8:     	subs	x8, x8, #0x1
100edf6cc:     	str	x8, [x9]
100edf6d0:     	b.ne	0x100edf574 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x322c>
100edf6d4:     	ldr	x0, [sp, #0xd8]
100edf6d8:     	ldr	x8, [x0, #0x8]
100edf6dc:     	ldr	x8, [x8, #0x30]
100edf6e0:     	blr	x8
100edf6e4:     	b	0x100edf574 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x322c>
100edf6e8:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
100edf6ec:     	ldr	x2, [x8, #0xec0]
100edf6f0:     	sub	x1, x29, #0xc0
100edf6f4:     	ldr	x0, [sp, #0x128]
100edf6f8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100edf6fc:     	b	0x100edf204 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe+0x2ebc>

00000001024c6074 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times.cold.1>:
1024c6074:     	stp	x29, x30, [sp, #-0x10]!
1024c6078:     	mov	x29, sp
1024c607c:     	bl	0x100edfbc0 <_OUTLINED_FUNCTION_3>
1024c6080:     	bl	0x100edfbe4 <_OUTLINED_FUNCTION_5>

00000001024c6084 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times.cold.2>:
1024c6084:     	stp	x29, x30, [sp, #-0x10]!
1024c6088:     	mov	x29, sp
1024c608c:     	bl	0x100edfbc0 <_OUTLINED_FUNCTION_3>
1024c6090:     	bl	0x100edfbe4 <_OUTLINED_FUNCTION_5>

00000001024c6094 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times.cold.3>:
1024c6094:     	stp	x29, x30, [sp, #-0x10]!
1024c6098:     	mov	x29, sp
1024c609c:     	bl	0x100edfbc0 <_OUTLINED_FUNCTION_3>
1024c60a0:     	bl	0x100edfbe4 <_OUTLINED_FUNCTION_5>

00000001024c60a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__2_build_person_keyframe_sample_times.cold.4>:
1024c60a4:     	stp	x29, x30, [sp, #-0x10]!
1024c60a8:     	mov	x29, sp
1024c60ac:     	bl	0x100edfbc0 <_OUTLINED_FUNCTION_3>
1024c60b0:     	bl	0x100edfbe4 <_OUTLINED_FUNCTION_5>

00000001024c60c4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score.cold.1>:
1024c60c4:     	stp	x29, x30, [sp, #-0x10]!
1024c60c8:     	mov	x29, sp
1024c60cc:     	bl	0x100edfbc0 <_OUTLINED_FUNCTION_3>
1024c60d0:     	bl	0x100edfbe4 <_OUTLINED_FUNCTION_5>

00000001024c60d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score.cold.2>:
1024c60d4:     	stp	x29, x30, [sp, #-0x10]!
1024c60d8:     	mov	x29, sp
1024c60dc:     	bl	0x100edfbc0 <_OUTLINED_FUNCTION_3>
1024c60e0:     	bl	0x100edfbe4 <_OUTLINED_FUNCTION_5>

00000001024c60e4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score.cold.3>:
1024c60e4:     	stp	x29, x30, [sp, #-0x10]!
1024c60e8:     	mov	x29, sp
1024c60ec:     	bl	0x100edfbc0 <_OUTLINED_FUNCTION_3>
1024c60f0:     	bl	0x100edfbe4 <_OUTLINED_FUNCTION_5>

00000001024c60f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score.cold.4>:
1024c60f4:     	stp	x29, x30, [sp, #-0x10]!
1024c60f8:     	mov	x29, sp
1024c60fc:     	bl	0x100edfbc0 <_OUTLINED_FUNCTION_3>
1024c6100:     	bl	0x100edfbe4 <_OUTLINED_FUNCTION_5>

00000001024c6104 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score.cold.5>:
1024c6104:     	stp	x29, x30, [sp, #-0x10]!
1024c6108:     	mov	x29, sp
1024c610c:     	bl	0x100edfbc0 <_OUTLINED_FUNCTION_3>
1024c6110:     	bl	0x100edfbe4 <_OUTLINED_FUNCTION_5>

00000001024c6114 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score.cold.6>:
1024c6114:     	stp	x29, x30, [sp, #-0x10]!
1024c6118:     	mov	x29, sp
1024c611c:     	bl	0x100edfbc0 <_OUTLINED_FUNCTION_3>
1024c6120:     	bl	0x100edfbe4 <_OUTLINED_FUNCTION_5>

00000001024c6124 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score.cold.7>:
1024c6124:     	stp	x29, x30, [sp, #-0x10]!
1024c6128:     	mov	x29, sp
1024c612c:     	bl	0x100edfbc0 <_OUTLINED_FUNCTION_3>
1024c6130:     	bl	0x100edfbe4 <_OUTLINED_FUNCTION_5>

00000001024c6134 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__3__person_visibility_score.cold.8>:
1024c6134:     	stp	x29, x30, [sp, #-0x10]!
1024c6138:     	mov	x29, sp
1024c613c:     	bl	0x100edfbc0 <_OUTLINED_FUNCTION_3>
1024c6140:     	bl	0x100edfbe4 <_OUTLINED_FUNCTION_5>

00000001024c6144 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__4__candidate_score.cold.1>:
1024c6144:     	stp	x29, x30, [sp, #-0x10]!
1024c6148:     	mov	x29, sp
1024c614c:     	bl	0x100edfbc0 <_OUTLINED_FUNCTION_3>
1024c6150:     	bl	0x100edfbe4 <_OUTLINED_FUNCTION_5>

00000001024c6154 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate.cold.1>:
1024c6154:     	stp	x26, x25, [sp, #-0x50]!
1024c6158:     	stp	x24, x23, [sp, #0x10]
1024c615c:     	stp	x22, x21, [sp, #0x20]
1024c6160:     	stp	x20, x19, [sp, #0x30]
1024c6164:     	stp	x29, x30, [sp, #0x40]
1024c6168:     	add	x29, sp, #0x40
1024c616c:     	mov	x20, x5
1024c6170:     	mov	x19, x4
1024c6174:     	mov	x23, x3
1024c6178:     	mov	x22, x2
1024c617c:     	mov	x21, x1
1024c6180:     	mov	x24, x0
1024c6184:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024c6188:     	add	x8, x8, #0x390
1024c618c:     	ldr	x25, [x8]
1024c6190:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
1024c6194:     	ldr	x26, [x8, #0xff0]
1024c6198:     	ldr	x2, [x26, #0x18]
1024c619c:     	cmn	x2, #0x1
1024c61a0:     	b.ne	0x1024c61bc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate.cold.1+0x68>
1024c61a4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c61a8:     	ldr	x8, [x8, #0x2c0]
1024c61ac:     	ldr	x8, [x8, #0x78]
1024c61b0:     	mov	x0, x26
1024c61b4:     	blr	x8
1024c61b8:     	mov	x2, x0
1024c61bc:     	ldr	x8, [x25, #0x20]
1024c61c0:     	ldrb	w8, [x8, #0xa]
1024c61c4:     	cbz	w8, 0x1024c6208 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate.cold.1+0xb4>
1024c61c8:     	mov	x0, x25
1024c61cc:     	mov	x1, x26
1024c61d0:     	mov	x3, x24
1024c61d4:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024c61d8:     	ldr	x8, [x24]
1024c61dc:     	cbz	x8, 0x1024c61f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate.cold.1+0xa0>
1024c61e0:     	ldr	x8, [x8]
1024c61e4:     	str	x8, [x23]
1024c61e8:     	cbz	x8, 0x1024c61f4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate.cold.1+0xa0>
1024c61ec:     	mov	w0, #0x0                ; =0
1024c61f0:     	b	0x1024c6200 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate.cold.1+0xac>
1024c61f4:     	str	x22, [x20]
1024c61f8:     	str	x21, [x19]
1024c61fc:     	mov	w0, #0x1                ; =1
1024c6200:     	ldp	x29, x30, [sp, #0x40]
1024c6204:     	b	0x100edfc44 <_OUTLINED_FUNCTION_10>
1024c6208:     	mov	x0, x25
1024c620c:     	mov	x1, x26
1024c6210:     	mov	x3, x24
1024c6214:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024c6218:     	b	0x1024c61d8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate.cold.1+0x84>

00000001024c621c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate.cold.2>:
1024c621c:     	stp	x26, x25, [sp, #-0x50]!
1024c6220:     	stp	x24, x23, [sp, #0x10]
1024c6224:     	stp	x22, x21, [sp, #0x20]
1024c6228:     	stp	x20, x19, [sp, #0x30]
1024c622c:     	stp	x29, x30, [sp, #0x40]
1024c6230:     	add	x29, sp, #0x40
1024c6234:     	mov	x20, x4
1024c6238:     	mov	x19, x3
1024c623c:     	mov	x22, x2
1024c6240:     	mov	x21, x1
1024c6244:     	mov	x23, x0
1024c6248:     	adrp	x8, 0x102626000 <__MergedGlobals.72+0x140>
1024c624c:     	ldr	x24, [x8, #0xff0]
1024c6250:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024c6254:     	add	x8, x8, #0x390
1024c6258:     	ldr	x25, [x8]
1024c625c:     	ldr	x2, [x24, #0x18]
1024c6260:     	cmn	x2, #0x1
1024c6264:     	b.ne	0x1024c6280 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate.cold.2+0x64>
1024c6268:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c626c:     	ldr	x8, [x8, #0x2c0]
1024c6270:     	ldr	x8, [x8, #0x78]
1024c6274:     	mov	x0, x24
1024c6278:     	blr	x8
1024c627c:     	mov	x2, x0
1024c6280:     	ldr	x8, [x25, #0x20]
1024c6284:     	ldrb	w8, [x8, #0xa]
1024c6288:     	cbz	w8, 0x1024c62d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate.cold.2+0xb8>
1024c628c:     	mov	x0, x25
1024c6290:     	mov	x1, x24
1024c6294:     	mov	x3, x23
1024c6298:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024c629c:     	ldr	x8, [x23]
1024c62a0:     	cbz	x8, 0x1024c62b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate.cold.2+0x9c>
1024c62a4:     	ldr	x8, [x8]
1024c62a8:     	str	x8, [x22]
1024c62ac:     	cbz	x8, 0x1024c62b8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate.cold.2+0x9c>
1024c62b0:     	mov	w0, #0x0                ; =0
1024c62b4:     	b	0x1024c62cc <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate.cold.2+0xb0>
1024c62b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c62bc:     	ldr	x8, [x8, #0x388]
1024c62c0:     	str	x8, [x20]
1024c62c4:     	str	x21, [x19]
1024c62c8:     	mov	w0, #0x1                ; =1
1024c62cc:     	ldp	x29, x30, [sp, #0x40]
1024c62d0:     	b	0x100edfc44 <_OUTLINED_FUNCTION_10>
1024c62d4:     	mov	x0, x25
1024c62d8:     	mov	x1, x24
1024c62dc:     	mov	x3, x23
1024c62e0:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024c62e4:     	b	0x1024c629c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__5_select_best_person_keyframe_candidate.cold.2+0x80>

00000001024c62e8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness.cold.1>:
1024c62e8:     	stp	x29, x30, [sp, #-0x10]!
1024c62ec:     	mov	x29, sp
1024c62f0:     	bl	0x100edfbc0 <_OUTLINED_FUNCTION_3>
1024c62f4:     	bl	0x100edfbe4 <_OUTLINED_FUNCTION_5>

00000001024c62f8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness.cold.2>:
1024c62f8:     	sub	sp, sp, #0x40
1024c62fc:     	stp	x22, x21, [sp, #0x10]
1024c6300:     	stp	x20, x19, [sp, #0x20]
1024c6304:     	stp	x29, x30, [sp, #0x30]
1024c6308:     	add	x29, sp, #0x30
1024c630c:     	bl	0x100edfbec <_OUTLINED_FUNCTION_6>
1024c6310:     	cbz	x0, 0x1024c632c <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness.cold.2+0x34>
1024c6314:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c6318:     	ldr	x8, [x8, #0x198]
1024c631c:     	ldr	x1, [x8]
1024c6320:     	bl	0x100ed4808 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024c6324:     	cbz	w0, 0x1024c6360 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness.cold.2+0x68>
1024c6328:     	bl	0x100edfc80 <_OUTLINED_FUNCTION_13>
1024c632c:     	mov	w8, #0x1                ; =1
1024c6330:     	mov	w9, #0x2                ; =2
1024c6334:     	stp	x9, x8, [sp]
1024c6338:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024c633c:     	add	x0, x0, #0xa98
1024c6340:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024c6344:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c6348:     	ldr	x8, [x8, #0x1e8]
1024c634c:     	ldr	x8, [x8]
1024c6350:     	bl	0x100edfc04 <_OUTLINED_FUNCTION_7>
1024c6354:     	stp	x8, x0, [x20]
1024c6358:     	str	xzr, [x20, #0x10]
1024c635c:     	b	0x1024c6364 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness.cold.2+0x6c>
1024c6360:     	bl	0x100edfbc8 <_OUTLINED_FUNCTION_4>
1024c6364:     	str	xzr, [x19]
1024c6368:     	ldp	x29, x30, [sp, #0x30]
1024c636c:     	b	0x100edfb90 <_OUTLINED_FUNCTION_0>

00000001024c6370 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness.cold.3>:
1024c6370:     	sub	sp, sp, #0x40
1024c6374:     	stp	x22, x21, [sp, #0x10]
1024c6378:     	stp	x20, x19, [sp, #0x20]
1024c637c:     	stp	x29, x30, [sp, #0x30]
1024c6380:     	add	x29, sp, #0x30
1024c6384:     	bl	0x100edfbec <_OUTLINED_FUNCTION_6>
1024c6388:     	cbz	x0, 0x1024c63a4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness.cold.3+0x34>
1024c638c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c6390:     	ldr	x8, [x8, #0x198]
1024c6394:     	ldr	x1, [x8]
1024c6398:     	bl	0x100ed4808 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024c639c:     	cbz	w0, 0x1024c63d4 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness.cold.3+0x64>
1024c63a0:     	bl	0x100edfc80 <_OUTLINED_FUNCTION_13>
1024c63a4:     	mov	w8, #0x2                ; =2
1024c63a8:     	stp	x8, xzr, [sp]
1024c63ac:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024c63b0:     	add	x0, x0, #0xa98
1024c63b4:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024c63b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c63bc:     	ldr	x8, [x8, #0x1e8]
1024c63c0:     	ldr	x8, [x8]
1024c63c4:     	bl	0x100edfc04 <_OUTLINED_FUNCTION_7>
1024c63c8:     	stp	x8, x0, [x20]
1024c63cc:     	str	xzr, [x20, #0x10]
1024c63d0:     	b	0x1024c63d8 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__6__frame_sharpness.cold.3+0x68>
1024c63d4:     	bl	0x100edfbc8 <_OUTLINED_FUNCTION_4>
1024c63d8:     	str	xzr, [x19]
1024c63dc:     	ldp	x29, x30, [sp, #0x30]
1024c63e0:     	b	0x100edfb90 <_OUTLINED_FUNCTION_0>

00000001024c64ec <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg.cold.1>:
1024c64ec:     	sub	sp, sp, #0x40
1024c64f0:     	stp	x22, x21, [sp, #0x10]
1024c64f4:     	stp	x20, x19, [sp, #0x20]
1024c64f8:     	stp	x29, x30, [sp, #0x30]
1024c64fc:     	add	x29, sp, #0x30
1024c6500:     	bl	0x100edfbec <_OUTLINED_FUNCTION_6>
1024c6504:     	cbz	x0, 0x1024c6520 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg.cold.1+0x34>
1024c6508:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c650c:     	ldr	x8, [x8, #0x198]
1024c6510:     	ldr	x1, [x8]
1024c6514:     	bl	0x100ed4808 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024c6518:     	cbz	w0, 0x1024c6550 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg.cold.1+0x64>
1024c651c:     	bl	0x100edfc80 <_OUTLINED_FUNCTION_13>
1024c6520:     	mov	w8, #0x2                ; =2
1024c6524:     	stp	x8, xzr, [sp]
1024c6528:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024c652c:     	add	x0, x0, #0xa98
1024c6530:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024c6534:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c6538:     	ldr	x8, [x8, #0x1e8]
1024c653c:     	ldr	x8, [x8]
1024c6540:     	bl	0x100edfc04 <_OUTLINED_FUNCTION_7>
1024c6544:     	stp	x8, x0, [x20]
1024c6548:     	str	xzr, [x20, #0x10]
1024c654c:     	b	0x1024c6554 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__7__write_jpeg.cold.1+0x68>
1024c6550:     	bl	0x100edfbc8 <_OUTLINED_FUNCTION_4>
1024c6554:     	str	xzr, [x19]
1024c6558:     	ldp	x29, x30, [sp, #0x30]
1024c655c:     	b	0x100edfb90 <_OUTLINED_FUNCTION_0>

00000001024c6560 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe.cold.1>:
1024c6560:     	stp	x29, x30, [sp, #-0x10]!
1024c6564:     	mov	x29, sp
1024c6568:     	bl	0x100edfbc0 <_OUTLINED_FUNCTION_3>
1024c656c:     	bl	0x100edfbe4 <_OUTLINED_FUNCTION_5>

00000001024c6570 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe.cold.2>:
1024c6570:     	stp	x29, x30, [sp, #-0x10]!
1024c6574:     	mov	x29, sp
1024c6578:     	bl	0x100edfbc0 <_OUTLINED_FUNCTION_3>
1024c657c:     	bl	0x100edfbe4 <_OUTLINED_FUNCTION_5>

00000001024c6580 <_impl_backend$workers$person_replacement_keyframe_worker$$$function__8_select_person_keyframe.cold.3>:
1024c6580:     	stp	x29, x30, [sp, #-0x10]!
1024c6584:     	mov	x29, sp
1024c6588:     	bl	0x100edfbc0 <_OUTLINED_FUNCTION_3>
1024c658c:     	bl	0x100edfbe4 <_OUTLINED_FUNCTION_5>

