; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_mcp_route_service
; NOT original source code.

0000000100791584 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__>:
100791584:     	sub	sp, sp, #0xa0
100791588:     	stp	x28, x27, [sp, #0x40]
10079158c:     	stp	x26, x25, [sp, #0x50]
100791590:     	stp	x24, x23, [sp, #0x60]
100791594:     	stp	x22, x21, [sp, #0x70]
100791598:     	stp	x20, x19, [sp, #0x80]
10079159c:     	stp	x29, x30, [sp, #0x90]
1007915a0:     	add	x29, sp, #0x90
1007915a4:     	mov	x22, x0
1007915a8:     	ldp	x21, x20, [x2]
1007915ac:     	ldr	x19, [x2, #0x10]
1007915b0:     	stp	xzr, xzr, [sp, #0x20]
1007915b4:     	str	xzr, [sp, #0x30]
1007915b8:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
1007915bc:     	ldr	x23, [x27, #0x38]
1007915c0:     	cbz	x23, 0x100791600 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x7c>
1007915c4:     	ldr	x8, [x23]
1007915c8:     	cmp	x8, #0x2
1007915cc:     	b.lt	0x1007915dc <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x58>
1007915d0:     	sub	x8, x8, #0x1
1007915d4:     	str	x8, [x23]
1007915d8:     	b	0x100791600 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x7c>
1007915dc:     	ldr	x9, [x23, #0x10]
1007915e0:     	cbz	x9, 0x100791628 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0xa4>
1007915e4:     	subs	x8, x8, #0x1
1007915e8:     	str	x8, [x23]
1007915ec:     	b.ne	0x100791600 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x7c>
1007915f0:     	ldr	x8, [x23, #0x8]
1007915f4:     	ldr	x8, [x8, #0x30]
1007915f8:     	mov	x0, x23
1007915fc:     	blr	x8
100791600:     	adrp	x24, 0x102602000 <__MergedGlobals.79>
100791604:     	add	x24, x24, #0x18
100791608:     	ldr	x1, [x24]
10079160c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100791610:     	ldr	x2, [x8, #0xa60]
100791614:     	mov	x0, x22
100791618:     	mov	w3, #0x18               ; =24
10079161c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100791620:     	mov	x23, x0
100791624:     	str	x0, [x24, #0x20]
100791628:     	ldr	x9, [x22, #0x38]
10079162c:     	add	x10, x23, #0x58
100791630:     	ldr	x8, [x9, #0x8]
100791634:     	str	x8, [x23, #0x88]
100791638:     	str	x10, [x9, #0x8]
10079163c:     	cbz	x8, 0x100791688 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x104>
100791640:     	ldrb	w9, [x8, #0x45]
100791644:     	cmp	w9, #0x1
100791648:     	b.eq	0x100791668 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0xe4>
10079164c:     	ldr	x9, [x8, #0x38]
100791650:     	ldr	x10, [x8, #0x20]
100791654:     	ldrsw	x11, [x10, #0xa8]
100791658:     	add	x10, x10, x11, lsl #1
10079165c:     	add	x10, x10, #0xb8
100791660:     	cmp	x9, x10
100791664:     	b.lo	0x100791688 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x104>
100791668:     	ldr	x9, [x23, #0x80]
10079166c:     	cbz	x9, 0x100791688 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x104>
100791670:     	ldr	x8, [x8, #0x28]
100791674:     	str	x8, [x9, #0x10]
100791678:     	cbz	x8, 0x100791688 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x104>
10079167c:     	ldr	x9, [x8]
100791680:     	add	x9, x9, #0x1
100791684:     	str	x9, [x8]
100791688:     	str	wzr, [x23, #0x40]
10079168c:     	ldr	x8, [x23]
100791690:     	add	x8, x8, #0x1
100791694:     	str	x8, [x23]
100791698:     	adrp	x25, 0x1025d1000 <_global_constants+0x88>
10079169c:     	ldr	x0, [x25, #0xa68]
1007916a0:     	ldr	x24, [x0, #0x20]
1007916a4:     	ldrb	w8, [x24, #0xa]
1007916a8:     	cbz	w8, 0x100791ca4 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x720>
1007916ac:     	ldr	w8, [x24, #0xc]
1007916b0:     	cbz	w8, 0x1007916d4 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x150>
1007916b4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007916b8:     	ldr	w10, [x9, #0x9f8]
1007916bc:     	cmp	w8, w10
1007916c0:     	b.ne	0x1007916f8 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x174>
1007916c4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007916c8:     	ldr	x0, [x8, #0x40]
1007916cc:     	tbz	x0, #0x3f, 0x10079171c <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x198>
1007916d0:     	b	0x100791ce4 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x760>
1007916d4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007916d8:     	ldr	w8, [x9, #0x9fc]
1007916dc:     	add	w10, w8, #0x1
1007916e0:     	str	w10, [x9, #0x9fc]
1007916e4:     	str	w8, [x24, #0xc]
1007916e8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007916ec:     	ldr	w10, [x9, #0x9f8]
1007916f0:     	cmp	w8, w10
1007916f4:     	b.eq	0x1007916c4 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x140>
1007916f8:     	str	w8, [x9, #0x9f8]
1007916fc:     	adrp	x26, 0x102602000 <__MergedGlobals.79>
100791700:     	add	x26, x26, #0x40
100791704:     	ldr	x1, [x26, #0x50]
100791708:     	ldr	x2, [x1, #0x18]
10079170c:     	mov	x0, x24
100791710:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100791714:     	str	x0, [x26]
100791718:     	tbnz	x0, #0x3f, 0x100791ce4 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x760>
10079171c:     	ldrb	w8, [x24, #0x9]
100791720:     	mov	w9, #0x1                ; =1
100791724:     	lsl	x8, x9, x8
100791728:     	add	x8, x24, x8
10079172c:     	add	x26, x8, #0x20
100791730:     	add	x8, x26, x0, lsl #4
100791734:     	ldr	x1, [x8, #0x8]
100791738:     	cbz	x1, 0x100791cb8 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x734>
10079173c:     	mov	w8, #0xe                ; =14
100791740:     	str	w8, [x23, #0x28]
100791744:     	mov	x0, x22
100791748:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10079174c:     	cbz	x0, 0x1007917f4 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x270>
100791750:     	mov	x24, x0
100791754:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100791758:     	ldr	x2, [x8, #0x98]
10079175c:     	mov	x0, x22
100791760:     	mov	x1, x21
100791764:     	mov	x3, x24
100791768:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10079176c:     	ldr	x8, [x24]
100791770:     	subs	x8, x8, #0x1
100791774:     	str	x8, [x24]
100791778:     	b.eq	0x1007917d8 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x254>
10079177c:     	tbz	w0, #0x0, 0x1007917f4 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x270>
100791780:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100791784:     	ldr	x2, [x8, #0xa0]
100791788:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079178c:     	ldr	x24, [x24, #0x388]
100791790:     	mov	x0, x22
100791794:     	mov	x1, x21
100791798:     	mov	x3, x24
10079179c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1007917a0:     	tbz	w0, #0x0, 0x100791a84 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x500>
1007917a4:     	ldr	x0, [x25, #0xa68]
1007917a8:     	ldr	x25, [x0, #0x20]
1007917ac:     	ldrb	w8, [x25, #0xa]
1007917b0:     	cbz	w8, 0x100791d08 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x784>
1007917b4:     	ldr	w8, [x25, #0xc]
1007917b8:     	cbz	w8, 0x100791a98 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x514>
1007917bc:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007917c0:     	ldr	w10, [x9, #0xa00]
1007917c4:     	cmp	w8, w10
1007917c8:     	b.ne	0x100791abc <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x538>
1007917cc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007917d0:     	ldr	x0, [x8, #0x48]
1007917d4:     	b	0x100791adc <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x558>
1007917d8:     	ldr	x8, [x24, #0x8]
1007917dc:     	ldr	x8, [x8, #0x30]
1007917e0:     	mov	x26, x0
1007917e4:     	mov	x0, x24
1007917e8:     	blr	x8
1007917ec:     	mov	x0, x26
1007917f0:     	tbnz	w0, #0x0, 0x100791780 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x1fc>
1007917f4:     	mov	x8, x22
1007917f8:     	ldr	q0, [x8, #0x60]!
1007917fc:     	str	q0, [sp, #0x20]
100791800:     	mov	w1, #0xe                ; =14
100791804:     	ldr	x9, [x22, #0x70]
100791808:     	str	x9, [sp, #0x30]
10079180c:     	stp	xzr, xzr, [x8]
100791810:     	str	xzr, [x8, #0x10]
100791814:     	ldr	x24, [sp, #0x30]
100791818:     	cbz	x24, 0x10079184c <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x2c8>
10079181c:     	ldr	x8, [x24, #0x18]
100791820:     	cmp	x8, x23
100791824:     	b.eq	0x100791888 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x304>
100791828:     	mov	x0, x23
10079182c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100791830:     	str	x24, [x0, #0x10]
100791834:     	ldr	x8, [x24]
100791838:     	add	x8, x8, #0x1
10079183c:     	str	x8, [x24]
100791840:     	ldr	x8, [sp, #0x30]
100791844:     	cbnz	x8, 0x10079185c <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x2d8>
100791848:     	b	0x100791884 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x300>
10079184c:     	mov	x0, x23
100791850:     	bl	0x102443930 <_MAKE_TRACEBACK>
100791854:     	ldr	x8, [sp, #0x30]
100791858:     	cbz	x8, 0x100791884 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x300>
10079185c:     	ldr	x9, [x8]
100791860:     	subs	x9, x9, #0x1
100791864:     	str	x9, [x8]
100791868:     	b.ne	0x100791884 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x300>
10079186c:     	ldr	x9, [x8, #0x8]
100791870:     	ldr	x9, [x9, #0x30]
100791874:     	mov	x24, x0
100791878:     	mov	x0, x8
10079187c:     	blr	x9
100791880:     	mov	x0, x24
100791884:     	str	x0, [sp, #0x30]
100791888:     	stp	x20, x19, [sp, #0x8]
10079188c:     	str	x21, [sp]
100791890:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100791894:     	add	x1, x1, #0x97d
100791898:     	mov	x0, x23
10079189c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007918a0:     	ldr	x0, [x27, #0x38]
1007918a4:     	cmp	x23, x0
1007918a8:     	b.ne	0x1007918cc <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x348>
1007918ac:     	ldr	x8, [x0]
1007918b0:     	subs	x8, x8, #0x1
1007918b4:     	str	x8, [x0]
1007918b8:     	b.ne	0x1007918c8 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x344>
1007918bc:     	ldr	x8, [x0, #0x8]
1007918c0:     	ldr	x8, [x8, #0x30]
1007918c4:     	blr	x8
1007918c8:     	str	xzr, [x27, #0x38]
1007918cc:     	ldr	x8, [x22, #0x38]
1007918d0:     	ldr	x9, [x8, #0x8]
1007918d4:     	ldp	x23, x9, [x9, #0x28]
1007918d8:     	str	x9, [x8, #0x8]
1007918dc:     	mov	w8, #-0x1               ; =-1
1007918e0:     	str	w8, [x23, #0x40]
1007918e4:     	ldr	x0, [x23, #0x10]
1007918e8:     	cbz	x0, 0x100791900 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x37c>
1007918ec:     	str	xzr, [x23, #0x10]
1007918f0:     	ldr	x8, [x0]
1007918f4:     	subs	x8, x8, #0x1
1007918f8:     	str	x8, [x0]
1007918fc:     	b.eq	0x1007919f0 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x46c>
100791900:     	ldr	x8, [x23]
100791904:     	subs	x8, x8, #0x1
100791908:     	str	x8, [x23]
10079190c:     	b.eq	0x100791a0c <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x488>
100791910:     	str	xzr, [x23, #0x88]
100791914:     	ldr	x8, [x21]
100791918:     	subs	x8, x8, #0x1
10079191c:     	str	x8, [x21]
100791920:     	b.eq	0x100791a30 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x4ac>
100791924:     	ldr	x8, [x20]
100791928:     	subs	x8, x8, #0x1
10079192c:     	str	x8, [x20]
100791930:     	b.eq	0x100791a50 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x4cc>
100791934:     	ldr	x8, [x19]
100791938:     	subs	x8, x8, #0x1
10079193c:     	str	x8, [x19]
100791940:     	b.eq	0x100791a70 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x4ec>
100791944:     	ldr	x8, [sp, #0x30]
100791948:     	ldp	x0, x20, [x22, #0x60]
10079194c:     	ldr	x19, [x22, #0x70]
100791950:     	ldr	q0, [sp, #0x20]
100791954:     	str	q0, [x22, #0x60]
100791958:     	str	x8, [x22, #0x70]
10079195c:     	cbz	x0, 0x10079197c <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x3f8>
100791960:     	ldr	x8, [x0]
100791964:     	subs	x8, x8, #0x1
100791968:     	str	x8, [x0]
10079196c:     	b.ne	0x10079197c <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x3f8>
100791970:     	ldr	x8, [x0, #0x8]
100791974:     	ldr	x8, [x8, #0x30]
100791978:     	blr	x8
10079197c:     	cbz	x20, 0x1007919a0 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x41c>
100791980:     	ldr	x8, [x20]
100791984:     	subs	x8, x8, #0x1
100791988:     	str	x8, [x20]
10079198c:     	b.ne	0x1007919a0 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x41c>
100791990:     	ldr	x8, [x20, #0x8]
100791994:     	ldr	x8, [x8, #0x30]
100791998:     	mov	x0, x20
10079199c:     	blr	x8
1007919a0:     	mov	x0, #0x0                ; =0
1007919a4:     	cbz	x19, 0x1007919d0 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x44c>
1007919a8:     	ldr	x8, [x19]
1007919ac:     	subs	x8, x8, #0x1
1007919b0:     	str	x8, [x19]
1007919b4:     	b.ne	0x1007919d0 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x44c>
1007919b8:     	ldr	x8, [x19, #0x8]
1007919bc:     	ldr	x8, [x8, #0x30]
1007919c0:     	mov	x20, x0
1007919c4:     	mov	x0, x19
1007919c8:     	blr	x8
1007919cc:     	mov	x0, x20
1007919d0:     	ldp	x29, x30, [sp, #0x90]
1007919d4:     	ldp	x20, x19, [sp, #0x80]
1007919d8:     	ldp	x22, x21, [sp, #0x70]
1007919dc:     	ldp	x24, x23, [sp, #0x60]
1007919e0:     	ldp	x26, x25, [sp, #0x50]
1007919e4:     	ldp	x28, x27, [sp, #0x40]
1007919e8:     	add	sp, sp, #0xa0
1007919ec:     	ret
1007919f0:     	ldr	x8, [x0, #0x8]
1007919f4:     	ldr	x8, [x8, #0x30]
1007919f8:     	blr	x8
1007919fc:     	ldr	x8, [x23]
100791a00:     	subs	x8, x8, #0x1
100791a04:     	str	x8, [x23]
100791a08:     	b.ne	0x100791910 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x38c>
100791a0c:     	ldr	x8, [x23, #0x8]
100791a10:     	ldr	x8, [x8, #0x30]
100791a14:     	mov	x0, x23
100791a18:     	blr	x8
100791a1c:     	str	xzr, [x23, #0x88]
100791a20:     	ldr	x8, [x21]
100791a24:     	subs	x8, x8, #0x1
100791a28:     	str	x8, [x21]
100791a2c:     	b.ne	0x100791924 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x3a0>
100791a30:     	ldr	x8, [x21, #0x8]
100791a34:     	ldr	x8, [x8, #0x30]
100791a38:     	mov	x0, x21
100791a3c:     	blr	x8
100791a40:     	ldr	x8, [x20]
100791a44:     	subs	x8, x8, #0x1
100791a48:     	str	x8, [x20]
100791a4c:     	b.ne	0x100791934 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x3b0>
100791a50:     	ldr	x8, [x20, #0x8]
100791a54:     	ldr	x8, [x8, #0x30]
100791a58:     	mov	x0, x20
100791a5c:     	blr	x8
100791a60:     	ldr	x8, [x19]
100791a64:     	subs	x8, x8, #0x1
100791a68:     	str	x8, [x19]
100791a6c:     	b.ne	0x100791944 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x3c0>
100791a70:     	ldr	x8, [x19, #0x8]
100791a74:     	ldr	x8, [x8, #0x30]
100791a78:     	mov	x0, x19
100791a7c:     	blr	x8
100791a80:     	b	0x100791944 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x3c0>
100791a84:     	mov	x8, x22
100791a88:     	ldr	q0, [x8, #0x60]!
100791a8c:     	str	q0, [sp, #0x20]
100791a90:     	mov	w1, #0xf                ; =15
100791a94:     	b	0x100791804 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x280>
100791a98:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100791a9c:     	ldr	w8, [x9, #0x9fc]
100791aa0:     	add	w10, w8, #0x1
100791aa4:     	str	w10, [x9, #0x9fc]
100791aa8:     	str	w8, [x25, #0xc]
100791aac:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100791ab0:     	ldr	w10, [x9, #0xa00]
100791ab4:     	cmp	w8, w10
100791ab8:     	b.eq	0x1007917cc <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x248>
100791abc:     	str	w8, [x9, #0xa00]
100791ac0:     	adrp	x26, 0x102602000 <__MergedGlobals.79>
100791ac4:     	add	x26, x26, #0x48
100791ac8:     	ldr	x1, [x26, #0x60]
100791acc:     	ldr	x2, [x1, #0x18]
100791ad0:     	mov	x0, x25
100791ad4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100791ad8:     	str	x0, [x26]
100791adc:     	tbnz	x0, #0x3f, 0x100791d48 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x7c4>
100791ae0:     	ldrb	w8, [x25, #0x9]
100791ae4:     	mov	w9, #0x1                ; =1
100791ae8:     	lsl	x8, x9, x8
100791aec:     	add	x8, x25, x8
100791af0:     	add	x26, x8, #0x20
100791af4:     	add	x8, x26, x0, lsl #4
100791af8:     	ldr	x1, [x8, #0x8]
100791afc:     	cbz	x1, 0x100791d1c <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x798>
100791b00:     	mov	w8, #0x10               ; =16
100791b04:     	str	w8, [x23, #0x28]
100791b08:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100791b0c:     	ldr	x2, [x8, #0xb0]
100791b10:     	mov	x0, x22
100791b14:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100791b18:     	cbz	x0, 0x100791c68 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x6e4>
100791b1c:     	mov	x25, x0
100791b20:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100791b24:     	ldr	x2, [x8, #0xb8]
100791b28:     	mov	x0, x22
100791b2c:     	mov	x1, x21
100791b30:     	mov	x3, x25
100791b34:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100791b38:     	mov	x26, x0
100791b3c:     	ldr	x8, [x25]
100791b40:     	subs	x8, x8, #0x1
100791b44:     	str	x8, [x25]
100791b48:     	b.eq	0x100791c54 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x6d0>
100791b4c:     	tbz	w26, #0x0, 0x100791c68 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x6e4>
100791b50:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100791b54:     	ldr	x2, [x8, #0xc0]
100791b58:     	mov	x0, x22
100791b5c:     	mov	x1, x21
100791b60:     	mov	x3, x20
100791b64:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100791b68:     	tbz	w0, #0x0, 0x100791c7c <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x6f8>
100791b6c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100791b70:     	ldr	x2, [x8, #0xc8]
100791b74:     	mov	x0, x22
100791b78:     	mov	x1, x21
100791b7c:     	mov	x3, x19
100791b80:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100791b84:     	tbz	w0, #0x0, 0x100791c90 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x70c>
100791b88:     	ldr	x8, [x22, #0x38]
100791b8c:     	ldr	x9, [x8, #0x8]
100791b90:     	ldp	x22, x9, [x9, #0x28]
100791b94:     	str	x9, [x8, #0x8]
100791b98:     	mov	w8, #-0x1               ; =-1
100791b9c:     	str	w8, [x22, #0x40]
100791ba0:     	ldr	x0, [x22, #0x10]
100791ba4:     	cbz	x0, 0x100791bc8 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x644>
100791ba8:     	str	xzr, [x22, #0x10]
100791bac:     	ldr	x8, [x0]
100791bb0:     	subs	x8, x8, #0x1
100791bb4:     	str	x8, [x0]
100791bb8:     	b.ne	0x100791bc8 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x644>
100791bbc:     	ldr	x8, [x0, #0x8]
100791bc0:     	ldr	x8, [x8, #0x30]
100791bc4:     	blr	x8
100791bc8:     	ldr	x8, [x22]
100791bcc:     	subs	x8, x8, #0x1
100791bd0:     	str	x8, [x22]
100791bd4:     	b.ne	0x100791be8 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x664>
100791bd8:     	ldr	x8, [x22, #0x8]
100791bdc:     	ldr	x8, [x8, #0x30]
100791be0:     	mov	x0, x22
100791be4:     	blr	x8
100791be8:     	str	xzr, [x22, #0x88]
100791bec:     	ldr	x8, [x24]
100791bf0:     	add	x8, x8, #0x1
100791bf4:     	str	x8, [x24]
100791bf8:     	ldr	x8, [x21]
100791bfc:     	subs	x8, x8, #0x1
100791c00:     	str	x8, [x21]
100791c04:     	b.ne	0x100791c18 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x694>
100791c08:     	ldr	x8, [x21, #0x8]
100791c0c:     	ldr	x8, [x8, #0x30]
100791c10:     	mov	x0, x21
100791c14:     	blr	x8
100791c18:     	ldr	x8, [x20]
100791c1c:     	subs	x8, x8, #0x1
100791c20:     	str	x8, [x20]
100791c24:     	b.ne	0x100791c38 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x6b4>
100791c28:     	ldr	x8, [x20, #0x8]
100791c2c:     	ldr	x8, [x8, #0x30]
100791c30:     	mov	x0, x20
100791c34:     	blr	x8
100791c38:     	ldr	x8, [x19]
100791c3c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100791c40:     	ldr	x0, [x0, #0x388]
100791c44:     	subs	x8, x8, #0x1
100791c48:     	str	x8, [x19]
100791c4c:     	b.ne	0x1007919d0 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x44c>
100791c50:     	b	0x1007919b8 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x434>
100791c54:     	ldr	x8, [x25, #0x8]
100791c58:     	ldr	x8, [x8, #0x30]
100791c5c:     	mov	x0, x25
100791c60:     	blr	x8
100791c64:     	tbnz	w26, #0x0, 0x100791b50 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x5cc>
100791c68:     	mov	x8, x22
100791c6c:     	ldr	q0, [x8, #0x60]!
100791c70:     	str	q0, [sp, #0x20]
100791c74:     	mov	w1, #0x10               ; =16
100791c78:     	b	0x100791804 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x280>
100791c7c:     	mov	x8, x22
100791c80:     	ldr	q0, [x8, #0x60]!
100791c84:     	str	q0, [sp, #0x20]
100791c88:     	mov	w1, #0x11               ; =17
100791c8c:     	b	0x100791804 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x280>
100791c90:     	mov	x8, x22
100791c94:     	ldr	q0, [x8, #0x60]!
100791c98:     	str	q0, [sp, #0x20]
100791c9c:     	mov	w1, #0x12               ; =18
100791ca0:     	b	0x100791804 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x280>
100791ca4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100791ca8:     	ldr	x1, [x8, #0x90]
100791cac:     	bl	0x1007910c0 <_GET_STRING_DICT_VALUE>
100791cb0:     	mov	x1, x0
100791cb4:     	b	0x100791ce0 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x75c>
100791cb8:     	adrp	x28, 0x102602000 <__MergedGlobals.79>
100791cbc:     	add	x28, x28, #0x40
100791cc0:     	ldr	x1, [x28, #0x50]
100791cc4:     	ldr	x2, [x1, #0x18]
100791cc8:     	mov	x0, x24
100791ccc:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100791cd0:     	str	x0, [x28]
100791cd4:     	tbnz	x0, #0x3f, 0x100791ce4 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x760>
100791cd8:     	add	x8, x26, x0, lsl #4
100791cdc:     	ldr	x1, [x8, #0x8]
100791ce0:     	cbnz	x1, 0x10079173c <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x1b8>
100791ce4:     	add	x1, sp, #0x20
100791ce8:     	add	x2, sp, #0x38
100791cec:     	mov	x0, x22
100791cf0:     	bl	0x10249c4c8 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__.cold.1>
100791cf4:     	tbz	w0, #0x0, 0x100791d00 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x77c>
100791cf8:     	mov	w1, #0xe                ; =14
100791cfc:     	b	0x100791814 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x290>
100791d00:     	ldr	x1, [sp, #0x38]
100791d04:     	b	0x10079173c <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x1b8>
100791d08:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100791d0c:     	ldr	x1, [x8, #0xa8]
100791d10:     	bl	0x1007910c0 <_GET_STRING_DICT_VALUE>
100791d14:     	mov	x1, x0
100791d18:     	b	0x100791d44 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x7c0>
100791d1c:     	adrp	x28, 0x102602000 <__MergedGlobals.79>
100791d20:     	add	x28, x28, #0x48
100791d24:     	ldr	x1, [x28, #0x60]
100791d28:     	ldr	x2, [x1, #0x18]
100791d2c:     	mov	x0, x25
100791d30:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100791d34:     	str	x0, [x28]
100791d38:     	tbnz	x0, #0x3f, 0x100791d48 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x7c4>
100791d3c:     	add	x8, x26, x0, lsl #4
100791d40:     	ldr	x1, [x8, #0x8]
100791d44:     	cbnz	x1, 0x100791b00 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x57c>
100791d48:     	add	x1, sp, #0x20
100791d4c:     	add	x2, sp, #0x38
100791d50:     	mov	x0, x22
100791d54:     	bl	0x10249c554 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__.cold.2>
100791d58:     	tbz	w0, #0x0, 0x100791d64 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x7e0>
100791d5c:     	mov	w1, #0x10               ; =16
100791d60:     	b	0x100791814 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x290>
100791d64:     	ldr	x1, [sp, #0x38]
100791d68:     	b	0x100791b00 <_impl_backend$services$canvas_mcp_route_service$$$function__1___init__+0x57c>

0000000100791d6c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start>:
100791d6c:     	sub	sp, sp, #0x180
100791d70:     	stp	x28, x27, [sp, #0x120]
100791d74:     	stp	x26, x25, [sp, #0x130]
100791d78:     	stp	x24, x23, [sp, #0x140]
100791d7c:     	stp	x22, x21, [sp, #0x150]
100791d80:     	stp	x20, x19, [sp, #0x160]
100791d84:     	stp	x29, x30, [sp, #0x170]
100791d88:     	add	x29, sp, #0x170
100791d8c:     	mov	x20, x0
100791d90:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100791d94:     	ldr	x8, [x8, #0x10]
100791d98:     	ldr	x8, [x8]
100791d9c:     	stur	x8, [x29, #-0x60]
100791da0:     	ldr	x19, [x2]
100791da4:     	stp	xzr, xzr, [sp, #0xb0]
100791da8:     	str	xzr, [sp, #0xc0]
100791dac:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
100791db0:     	ldr	x21, [x27, #0x50]
100791db4:     	cbz	x21, 0x100791df4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x88>
100791db8:     	ldr	x8, [x21]
100791dbc:     	cmp	x8, #0x2
100791dc0:     	b.lt	0x100791dd0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x64>
100791dc4:     	sub	x8, x8, #0x1
100791dc8:     	str	x8, [x21]
100791dcc:     	b	0x100791df4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x88>
100791dd0:     	ldr	x9, [x21, #0x10]
100791dd4:     	cbz	x9, 0x100791e1c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xb0>
100791dd8:     	subs	x8, x8, #0x1
100791ddc:     	str	x8, [x21]
100791de0:     	b.ne	0x100791df4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x88>
100791de4:     	ldr	x8, [x21, #0x8]
100791de8:     	ldr	x8, [x8, #0x30]
100791dec:     	mov	x0, x21
100791df0:     	blr	x8
100791df4:     	adrp	x22, 0x102602000 <__MergedGlobals.79>
100791df8:     	add	x22, x22, #0x20
100791dfc:     	ldr	x1, [x22]
100791e00:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100791e04:     	ldr	x2, [x8, #0xa60]
100791e08:     	mov	x0, x20
100791e0c:     	mov	w3, #0x20               ; =32
100791e10:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100791e14:     	mov	x21, x0
100791e18:     	str	x0, [x22, #0x30]
100791e1c:     	ldr	x9, [x20, #0x38]
100791e20:     	add	x10, x21, #0x58
100791e24:     	ldr	x8, [x9, #0x8]
100791e28:     	str	x8, [x21, #0x88]
100791e2c:     	str	x10, [x9, #0x8]
100791e30:     	cbz	x8, 0x100791e7c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x110>
100791e34:     	ldrb	w9, [x8, #0x45]
100791e38:     	cmp	w9, #0x1
100791e3c:     	b.eq	0x100791e5c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xf0>
100791e40:     	ldr	x9, [x8, #0x38]
100791e44:     	ldr	x10, [x8, #0x20]
100791e48:     	ldrsw	x11, [x10, #0xa8]
100791e4c:     	add	x10, x10, x11, lsl #1
100791e50:     	add	x10, x10, #0xb8
100791e54:     	cmp	x9, x10
100791e58:     	b.lo	0x100791e7c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x110>
100791e5c:     	ldr	x9, [x21, #0x80]
100791e60:     	cbz	x9, 0x100791e7c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x110>
100791e64:     	ldr	x8, [x8, #0x28]
100791e68:     	str	x8, [x9, #0x10]
100791e6c:     	cbz	x8, 0x100791e7c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x110>
100791e70:     	ldr	x9, [x8]
100791e74:     	add	x9, x9, #0x1
100791e78:     	str	x9, [x8]
100791e7c:     	str	wzr, [x21, #0x40]
100791e80:     	ldr	x8, [x21]
100791e84:     	add	x8, x8, #0x1
100791e88:     	str	x8, [x21]
100791e8c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100791e90:     	ldr	x2, [x8, #0xa0]
100791e94:     	mov	x0, x20
100791e98:     	mov	x1, x19
100791e9c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100791ea0:     	cbz	x0, 0x100791f44 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1d8>
100791ea4:     	ldr	x8, [x0]
100791ea8:     	subs	x8, x8, #0x1
100791eac:     	str	x8, [x0]
100791eb0:     	b.eq	0x100791fa4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x238>
100791eb4:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100791eb8:     	ldr	x28, [x28, #0x388]
100791ebc:     	cmp	x0, x28
100791ec0:     	b.eq	0x100791fc4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x258>
100791ec4:     	ldr	x8, [x28]
100791ec8:     	add	x8, x8, #0x1
100791ecc:     	str	x8, [x28]
100791ed0:     	ldr	x8, [x20, #0x38]
100791ed4:     	ldr	x9, [x8, #0x8]
100791ed8:     	ldp	x20, x9, [x9, #0x28]
100791edc:     	str	x9, [x8, #0x8]
100791ee0:     	mov	w8, #-0x1               ; =-1
100791ee4:     	str	w8, [x20, #0x40]
100791ee8:     	ldr	x0, [x20, #0x10]
100791eec:     	cbz	x0, 0x100791f04 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x198>
100791ef0:     	str	xzr, [x20, #0x10]
100791ef4:     	ldr	x8, [x0]
100791ef8:     	subs	x8, x8, #0x1
100791efc:     	str	x8, [x0]
100791f00:     	b.eq	0x10079229c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x530>
100791f04:     	ldr	x8, [x20]
100791f08:     	subs	x8, x8, #0x1
100791f0c:     	str	x8, [x20]
100791f10:     	b.ne	0x100791f24 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1b8>
100791f14:     	ldr	x8, [x20, #0x8]
100791f18:     	ldr	x8, [x8, #0x30]
100791f1c:     	mov	x0, x20
100791f20:     	blr	x8
100791f24:     	str	xzr, [x20, #0x88]
100791f28:     	ldr	x8, [x19]
100791f2c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100791f30:     	ldr	x0, [x0, #0x388]
100791f34:     	subs	x8, x8, #0x1
100791f38:     	str	x8, [x19]
100791f3c:     	b.ne	0x100792244 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x4d8>
100791f40:     	b	0x10079222c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x4c0>
100791f44:     	mov	x24, #0x0               ; =0
100791f48:     	mov	x23, #0x0               ; =0
100791f4c:     	mov	x22, #0x0               ; =0
100791f50:     	ldr	q0, [x20, #0x60]
100791f54:     	str	q0, [sp, #0xb0]
100791f58:     	ldr	x8, [x20, #0x70]
100791f5c:     	str	x8, [sp, #0xc0]
100791f60:     	stp	xzr, xzr, [x20, #0x68]
100791f64:     	str	xzr, [x20, #0x60]
100791f68:     	mov	w1, #0x15               ; =21
100791f6c:     	ldr	x25, [sp, #0xc0]
100791f70:     	cbz	x25, 0x10079202c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x2c0>
100791f74:     	ldr	x8, [x25, #0x18]
100791f78:     	cmp	x8, x21
100791f7c:     	b.eq	0x100792068 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x2fc>
100791f80:     	mov	x0, x21
100791f84:     	bl	0x102443930 <_MAKE_TRACEBACK>
100791f88:     	str	x25, [x0, #0x10]
100791f8c:     	ldr	x8, [x25]
100791f90:     	add	x8, x8, #0x1
100791f94:     	str	x8, [x25]
100791f98:     	ldr	x8, [sp, #0xc0]
100791f9c:     	cbnz	x8, 0x10079203c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x2d0>
100791fa0:     	b	0x100792064 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x2f8>
100791fa4:     	ldr	x8, [x0, #0x8]
100791fa8:     	ldr	x8, [x8, #0x30]
100791fac:     	mov	x22, x0
100791fb0:     	blr	x8
100791fb4:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100791fb8:     	ldr	x28, [x28, #0x388]
100791fbc:     	cmp	x22, x28
100791fc0:     	b.ne	0x100791ec4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x158>
100791fc4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100791fc8:     	ldr	x2, [x8, #0xc0]
100791fcc:     	mov	x0, x20
100791fd0:     	mov	x1, x19
100791fd4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100791fd8:     	cbz	x0, 0x1007922bc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x550>
100791fdc:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100791fe0:     	ldr	x26, [x26, #0x3a0]
100791fe4:     	cmp	x0, x26
100791fe8:     	b.eq	0x100792334 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x5c8>
100791fec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100791ff0:     	ldr	x8, [x8, #0x380]
100791ff4:     	mov	w22, #0x1               ; =1
100791ff8:     	cmp	x0, x8
100791ffc:     	b.eq	0x100792338 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x5cc>
100792000:     	cmp	x0, x28
100792004:     	b.eq	0x100792338 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x5cc>
100792008:     	ldr	x8, [x0, #0x8]
10079200c:     	ldr	x9, [x8, #0x60]
100792010:     	cbz	x9, 0x1007922e8 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x57c>
100792014:     	ldr	x9, [x9, #0x48]
100792018:     	cbz	x9, 0x1007922e8 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x57c>
10079201c:     	mov	x23, x0
100792020:     	blr	x9
100792024:     	sxtw	x8, w0
100792028:     	b	0x100792320 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x5b4>
10079202c:     	mov	x0, x21
100792030:     	bl	0x102443930 <_MAKE_TRACEBACK>
100792034:     	ldr	x8, [sp, #0xc0]
100792038:     	cbz	x8, 0x100792064 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x2f8>
10079203c:     	ldr	x9, [x8]
100792040:     	subs	x9, x9, #0x1
100792044:     	str	x9, [x8]
100792048:     	b.ne	0x100792064 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x2f8>
10079204c:     	ldr	x9, [x8, #0x8]
100792050:     	ldr	x9, [x9, #0x30]
100792054:     	mov	x25, x0
100792058:     	mov	x0, x8
10079205c:     	blr	x9
100792060:     	mov	x0, x25
100792064:     	str	x0, [sp, #0xc0]
100792068:     	stp	x23, x24, [sp, #0x10]
10079206c:     	stp	x19, x22, [sp]
100792070:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100792074:     	add	x1, x1, #0xc2b
100792078:     	mov	x0, x21
10079207c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100792080:     	ldr	x0, [x27, #0x50]
100792084:     	cmp	x21, x0
100792088:     	b.ne	0x1007920ac <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x340>
10079208c:     	ldr	x8, [x0]
100792090:     	subs	x8, x8, #0x1
100792094:     	str	x8, [x0]
100792098:     	b.ne	0x1007920a8 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x33c>
10079209c:     	ldr	x8, [x0, #0x8]
1007920a0:     	ldr	x8, [x8, #0x30]
1007920a4:     	blr	x8
1007920a8:     	str	xzr, [x27, #0x50]
1007920ac:     	ldr	x8, [x20, #0x38]
1007920b0:     	ldr	x9, [x8, #0x8]
1007920b4:     	ldp	x21, x9, [x9, #0x28]
1007920b8:     	str	x9, [x8, #0x8]
1007920bc:     	mov	w8, #-0x1               ; =-1
1007920c0:     	str	w8, [x21, #0x40]
1007920c4:     	ldr	x0, [x21, #0x10]
1007920c8:     	cbz	x0, 0x1007920e0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x374>
1007920cc:     	str	xzr, [x21, #0x10]
1007920d0:     	ldr	x8, [x0]
1007920d4:     	subs	x8, x8, #0x1
1007920d8:     	str	x8, [x0]
1007920dc:     	b.eq	0x10079227c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x510>
1007920e0:     	ldr	x8, [x21]
1007920e4:     	subs	x8, x8, #0x1
1007920e8:     	str	x8, [x21]
1007920ec:     	b.ne	0x100792100 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x394>
1007920f0:     	ldr	x8, [x21, #0x8]
1007920f4:     	ldr	x8, [x8, #0x30]
1007920f8:     	mov	x0, x21
1007920fc:     	blr	x8
100792100:     	str	xzr, [x21, #0x88]
100792104:     	ldr	q0, [sp, #0xb0]
100792108:     	str	q0, [sp, #0x50]
10079210c:     	ldr	x8, [sp, #0xc0]
100792110:     	str	x8, [sp, #0x60]
100792114:     	stp	xzr, xzr, [sp, #0xb0]
100792118:     	str	xzr, [sp, #0xc0]
10079211c:     	cbz	x22, 0x100792140 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x3d4>
100792120:     	ldr	x8, [x22]
100792124:     	subs	x8, x8, #0x1
100792128:     	str	x8, [x22]
10079212c:     	b.ne	0x100792140 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x3d4>
100792130:     	ldr	x8, [x22, #0x8]
100792134:     	ldr	x8, [x8, #0x30]
100792138:     	mov	x0, x22
10079213c:     	blr	x8
100792140:     	cbz	x23, 0x100792164 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x3f8>
100792144:     	ldr	x8, [x23]
100792148:     	subs	x8, x8, #0x1
10079214c:     	str	x8, [x23]
100792150:     	b.ne	0x100792164 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x3f8>
100792154:     	ldr	x8, [x23, #0x8]
100792158:     	ldr	x8, [x8, #0x30]
10079215c:     	mov	x0, x23
100792160:     	blr	x8
100792164:     	cbz	x24, 0x100792188 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x41c>
100792168:     	ldr	x8, [x24]
10079216c:     	subs	x8, x8, #0x1
100792170:     	str	x8, [x24]
100792174:     	b.ne	0x100792188 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x41c>
100792178:     	ldr	x8, [x24, #0x8]
10079217c:     	ldr	x8, [x8, #0x30]
100792180:     	mov	x0, x24
100792184:     	blr	x8
100792188:     	ldr	q0, [sp, #0x50]
10079218c:     	str	q0, [sp, #0xb0]
100792190:     	ldr	x8, [sp, #0x60]
100792194:     	str	x8, [sp, #0xc0]
100792198:     	ldr	x8, [x19]
10079219c:     	subs	x8, x8, #0x1
1007921a0:     	str	x8, [x19]
1007921a4:     	b.ne	0x1007921b8 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x44c>
1007921a8:     	ldr	x8, [x19, #0x8]
1007921ac:     	ldr	x8, [x8, #0x30]
1007921b0:     	mov	x0, x19
1007921b4:     	blr	x8
1007921b8:     	ldr	x8, [sp, #0xc0]
1007921bc:     	ldp	x0, x21, [x20, #0x60]
1007921c0:     	ldr	x19, [x20, #0x70]
1007921c4:     	ldr	q0, [sp, #0xb0]
1007921c8:     	str	q0, [x20, #0x60]
1007921cc:     	str	x8, [x20, #0x70]
1007921d0:     	cbz	x0, 0x1007921f0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x484>
1007921d4:     	ldr	x8, [x0]
1007921d8:     	subs	x8, x8, #0x1
1007921dc:     	str	x8, [x0]
1007921e0:     	b.ne	0x1007921f0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x484>
1007921e4:     	ldr	x8, [x0, #0x8]
1007921e8:     	ldr	x8, [x8, #0x30]
1007921ec:     	blr	x8
1007921f0:     	cbz	x21, 0x100792214 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x4a8>
1007921f4:     	ldr	x8, [x21]
1007921f8:     	subs	x8, x8, #0x1
1007921fc:     	str	x8, [x21]
100792200:     	b.ne	0x100792214 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x4a8>
100792204:     	ldr	x8, [x21, #0x8]
100792208:     	ldr	x8, [x8, #0x30]
10079220c:     	mov	x0, x21
100792210:     	blr	x8
100792214:     	mov	x0, #0x0                ; =0
100792218:     	cbz	x19, 0x100792244 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x4d8>
10079221c:     	ldr	x8, [x19]
100792220:     	subs	x8, x8, #0x1
100792224:     	str	x8, [x19]
100792228:     	b.ne	0x100792244 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x4d8>
10079222c:     	ldr	x8, [x19, #0x8]
100792230:     	ldr	x8, [x8, #0x30]
100792234:     	mov	x20, x0
100792238:     	mov	x0, x19
10079223c:     	blr	x8
100792240:     	mov	x0, x20
100792244:     	ldur	x8, [x29, #-0x60]
100792248:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079224c:     	ldr	x9, [x9, #0x10]
100792250:     	ldr	x9, [x9]
100792254:     	cmp	x9, x8
100792258:     	b.ne	0x100793930 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1bc4>
10079225c:     	ldp	x29, x30, [sp, #0x170]
100792260:     	ldp	x20, x19, [sp, #0x160]
100792264:     	ldp	x22, x21, [sp, #0x150]
100792268:     	ldp	x24, x23, [sp, #0x140]
10079226c:     	ldp	x26, x25, [sp, #0x130]
100792270:     	ldp	x28, x27, [sp, #0x120]
100792274:     	add	sp, sp, #0x180
100792278:     	ret
10079227c:     	ldr	x8, [x0, #0x8]
100792280:     	ldr	x8, [x8, #0x30]
100792284:     	blr	x8
100792288:     	ldr	x8, [x21]
10079228c:     	subs	x8, x8, #0x1
100792290:     	str	x8, [x21]
100792294:     	b.ne	0x100792100 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x394>
100792298:     	b	0x1007920f0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x384>
10079229c:     	ldr	x8, [x0, #0x8]
1007922a0:     	ldr	x8, [x8, #0x30]
1007922a4:     	blr	x8
1007922a8:     	ldr	x8, [x20]
1007922ac:     	subs	x8, x8, #0x1
1007922b0:     	str	x8, [x20]
1007922b4:     	b.ne	0x100791f24 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1b8>
1007922b8:     	b	0x100791f14 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1a8>
1007922bc:     	mov	x24, #0x0               ; =0
1007922c0:     	mov	x23, #0x0               ; =0
1007922c4:     	mov	x22, #0x0               ; =0
1007922c8:     	ldr	q0, [x20, #0x60]
1007922cc:     	str	q0, [sp, #0xb0]
1007922d0:     	ldr	x8, [x20, #0x70]
1007922d4:     	str	x8, [sp, #0xc0]
1007922d8:     	stp	xzr, xzr, [x20, #0x68]
1007922dc:     	str	xzr, [x20, #0x60]
1007922e0:     	mov	w1, #0x17               ; =23
1007922e4:     	b	0x100791f6c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x200>
1007922e8:     	ldr	x9, [x8, #0x70]
1007922ec:     	cbz	x9, 0x100792304 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x598>
1007922f0:     	ldr	x9, [x9]
1007922f4:     	cbz	x9, 0x100792304 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x598>
1007922f8:     	mov	x23, x0
1007922fc:     	blr	x9
100792300:     	b	0x10079231c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x5b0>
100792304:     	ldr	x8, [x8, #0x68]
100792308:     	cbz	x8, 0x100792334 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x5c8>
10079230c:     	ldr	x8, [x8]
100792310:     	cbz	x8, 0x100792334 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x5c8>
100792314:     	mov	x23, x0
100792318:     	blr	x8
10079231c:     	mov	x8, x0
100792320:     	cmp	x8, #0x0
100792324:     	b.le	0x1007925d0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x864>
100792328:     	mov	w22, #0x0               ; =0
10079232c:     	mov	x0, x23
100792330:     	b	0x100792338 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x5cc>
100792334:     	mov	w22, #0x0               ; =0
100792338:     	ldr	x8, [x0]
10079233c:     	subs	x8, x8, #0x1
100792340:     	str	x8, [x0]
100792344:     	b.eq	0x1007923cc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x660>
100792348:     	adrp	x27, 0x1025d1000 <_global_constants+0x88>
10079234c:     	tbz	w22, #0x0, 0x1007923e0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x674>
100792350:     	str	wzr, [sp, #0x48]
100792354:     	ldr	x8, [x28]
100792358:     	add	x8, x8, #0x1
10079235c:     	adrp	x9, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100792360:     	add	x9, x9, #0xf78
100792364:     	str	x8, [x28]
100792368:     	ldr	x23, [x9, #0x10]
10079236c:     	ldr	x8, [x23]
100792370:     	add	x8, x8, #0x1
100792374:     	str	x8, [x23]
100792378:     	mov	x22, x28
10079237c:     	ldr	x0, [x27, #0xa68]
100792380:     	ldr	x24, [x0, #0x20]
100792384:     	ldrb	w8, [x24, #0xa]
100792388:     	cbz	w8, 0x100792d88 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x101c>
10079238c:     	ldr	w8, [x24, #0xc]
100792390:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
100792394:     	cbnz	w8, 0x1007923ac <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x640>
100792398:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10079239c:     	ldr	w8, [x9, #0x9fc]
1007923a0:     	add	w10, w8, #0x1
1007923a4:     	str	w10, [x9, #0x9fc]
1007923a8:     	str	w8, [x24, #0xc]
1007923ac:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007923b0:     	ldr	w10, [x9, #0xa08]
1007923b4:     	cmp	w8, w10
1007923b8:     	b.ne	0x100792428 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x6bc>
1007923bc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007923c0:     	ldr	x0, [x8, #0x60]
1007923c4:     	tbz	x0, #0x3f, 0x10079244c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x6e0>
1007923c8:     	b	0x100792da0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1034>
1007923cc:     	ldr	x8, [x0, #0x8]
1007923d0:     	ldr	x8, [x8, #0x30]
1007923d4:     	blr	x8
1007923d8:     	adrp	x27, 0x1025d1000 <_global_constants+0x88>
1007923dc:     	tbnz	w22, #0x0, 0x100792350 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x5e4>
1007923e0:     	ldr	x0, [x27, #0xa68]
1007923e4:     	ldr	x22, [x0, #0x20]
1007923e8:     	ldrb	w8, [x22, #0xa]
1007923ec:     	cbz	w8, 0x100793528 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x17bc>
1007923f0:     	ldr	w8, [x22, #0xc]
1007923f4:     	cbnz	w8, 0x10079240c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x6a0>
1007923f8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007923fc:     	ldr	w8, [x9, #0x9fc]
100792400:     	add	w10, w8, #0x1
100792404:     	str	w10, [x9, #0x9fc]
100792408:     	str	w8, [x22, #0xc]
10079240c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100792410:     	ldr	w10, [x9, #0xa04]
100792414:     	cmp	w8, w10
100792418:     	b.ne	0x100792498 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x72c>
10079241c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792420:     	ldr	x0, [x8, #0x58]
100792424:     	b	0x1007924b8 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x74c>
100792428:     	str	w8, [x9, #0xa08]
10079242c:     	adrp	x25, 0x102602000 <__MergedGlobals.79>
100792430:     	add	x25, x25, #0x60
100792434:     	ldr	x1, [x25, #0xa8]
100792438:     	ldr	x2, [x1, #0x18]
10079243c:     	mov	x0, x24
100792440:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100792444:     	str	x0, [x25]
100792448:     	tbnz	x0, #0x3f, 0x100792da0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1034>
10079244c:     	ldrb	w8, [x24, #0x9]
100792450:     	mov	w9, #0x1                ; =1
100792454:     	lsl	x8, x9, x8
100792458:     	add	x8, x24, x8
10079245c:     	add	x26, x8, #0x20
100792460:     	add	x8, x26, x0, lsl #4
100792464:     	ldr	x25, [x8, #0x8]
100792468:     	cbnz	x25, 0x100792dc0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1054>
10079246c:     	adrp	x25, 0x102602000 <__MergedGlobals.79>
100792470:     	add	x25, x25, #0x60
100792474:     	ldr	x1, [x25, #0xa8]
100792478:     	ldr	x2, [x1, #0x18]
10079247c:     	mov	x0, x24
100792480:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100792484:     	str	x0, [x25]
100792488:     	tbnz	x0, #0x3f, 0x100792da0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1034>
10079248c:     	add	x8, x26, x0, lsl #4
100792490:     	ldr	x25, [x8, #0x8]
100792494:     	b	0x100792d98 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x102c>
100792498:     	str	w8, [x9, #0xa04]
10079249c:     	adrp	x23, 0x102602000 <__MergedGlobals.79>
1007924a0:     	add	x23, x23, #0x58
1007924a4:     	ldr	x1, [x23, #0x78]
1007924a8:     	ldr	x2, [x1, #0x18]
1007924ac:     	mov	x0, x22
1007924b0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007924b4:     	str	x0, [x23]
1007924b8:     	tbnz	x0, #0x3f, 0x100793568 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x17fc>
1007924bc:     	ldrb	w8, [x22, #0x9]
1007924c0:     	mov	w9, #0x1                ; =1
1007924c4:     	lsl	x8, x9, x8
1007924c8:     	add	x8, x22, x8
1007924cc:     	add	x24, x8, #0x20
1007924d0:     	add	x8, x24, x0, lsl #4
1007924d4:     	ldr	x23, [x8, #0x8]
1007924d8:     	cbz	x23, 0x10079353c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x17d0>
1007924dc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007924e0:     	ldr	x2, [x8, #0xc8]
1007924e4:     	mov	x0, x20
1007924e8:     	mov	x1, x19
1007924ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007924f0:     	mov	x24, x0
1007924f4:     	cbz	x0, 0x100792598 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x82c>
1007924f8:     	mov	w8, #0x17               ; =23
1007924fc:     	str	w8, [x21, #0x28]
100792500:     	mov	x0, x20
100792504:     	mov	x1, x23
100792508:     	mov	x2, x24
10079250c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100792510:     	mov	x22, x0
100792514:     	ldr	x8, [x24]
100792518:     	subs	x8, x8, #0x1
10079251c:     	str	x8, [x24]
100792520:     	b.ne	0x100792534 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x7c8>
100792524:     	ldr	x8, [x24, #0x8]
100792528:     	ldr	x8, [x8, #0x30]
10079252c:     	mov	x0, x24
100792530:     	blr	x8
100792534:     	cbz	x22, 0x1007925a4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x838>
100792538:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10079253c:     	add	x8, x8, #0xf78
100792540:     	ldr	x25, [x8, #0x10]
100792544:     	ldr	x8, [x25]
100792548:     	add	x8, x8, #0x1
10079254c:     	str	x8, [x25]
100792550:     	cmp	x22, x26
100792554:     	cset	w24, eq
100792558:     	b.eq	0x10079265c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x8f0>
10079255c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100792560:     	ldr	x8, [x8, #0x380]
100792564:     	cmp	x22, x8
100792568:     	b.eq	0x100792804 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xa98>
10079256c:     	cmp	x22, x28
100792570:     	b.eq	0x100792804 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xa98>
100792574:     	ldr	x8, [x22, #0x8]
100792578:     	ldr	x9, [x8, #0x60]
10079257c:     	cbz	x9, 0x100792620 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x8b4>
100792580:     	ldr	x9, [x9, #0x48]
100792584:     	cbz	x9, 0x100792620 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x8b4>
100792588:     	mov	x0, x22
10079258c:     	blr	x9
100792590:     	sxtw	x0, w0
100792594:     	b	0x100792654 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x8e8>
100792598:     	mov	x23, #0x0               ; =0
10079259c:     	mov	x22, #0x0               ; =0
1007925a0:     	b	0x1007925ac <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x840>
1007925a4:     	mov	x24, #0x0               ; =0
1007925a8:     	mov	x23, #0x0               ; =0
1007925ac:     	ldr	q0, [x20, #0x60]
1007925b0:     	str	q0, [sp, #0xb0]
1007925b4:     	ldr	x8, [x20, #0x70]
1007925b8:     	str	x8, [sp, #0xc0]
1007925bc:     	stp	xzr, xzr, [x20, #0x68]
1007925c0:     	str	xzr, [x20, #0x60]
1007925c4:     	mov	w1, #0x17               ; =23
1007925c8:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
1007925cc:     	b	0x100791f6c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x200>
1007925d0:     	mov	x0, x23
1007925d4:     	cbz	x8, 0x100792338 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x5cc>
1007925d8:     	ldr	q0, [x20, #0x60]
1007925dc:     	str	q0, [sp, #0xb0]
1007925e0:     	ldr	x8, [x20, #0x70]
1007925e4:     	str	x8, [sp, #0xc0]
1007925e8:     	stp	xzr, xzr, [x20, #0x68]
1007925ec:     	str	xzr, [x20, #0x60]
1007925f0:     	ldr	x8, [x0]
1007925f4:     	subs	x8, x8, #0x1
1007925f8:     	str	x8, [x0]
1007925fc:     	b.ne	0x10079260c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x8a0>
100792600:     	ldr	x8, [x0, #0x8]
100792604:     	ldr	x8, [x8, #0x30]
100792608:     	blr	x8
10079260c:     	mov	x24, #0x0               ; =0
100792610:     	mov	x23, #0x0               ; =0
100792614:     	mov	x22, #0x0               ; =0
100792618:     	mov	w1, #0x17               ; =23
10079261c:     	b	0x100791f6c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x200>
100792620:     	ldr	x9, [x8, #0x70]
100792624:     	cbz	x9, 0x10079263c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x8d0>
100792628:     	ldr	x9, [x9]
10079262c:     	cbz	x9, 0x10079263c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x8d0>
100792630:     	mov	x0, x22
100792634:     	blr	x9
100792638:     	b	0x100792654 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x8e8>
10079263c:     	ldr	x8, [x8, #0x68]
100792640:     	cbz	x8, 0x10079265c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x8f0>
100792644:     	ldr	x8, [x8]
100792648:     	cbz	x8, 0x10079265c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x8f0>
10079264c:     	mov	x0, x22
100792650:     	blr	x8
100792654:     	cmp	x0, #0x0
100792658:     	b.le	0x1007927d4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xa68>
10079265c:     	mov	w8, #0x1a               ; =26
100792660:     	str	w8, [x21, #0x28]
100792664:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792668:     	ldr	x2, [x8, #0xd8]
10079266c:     	mov	x0, x20
100792670:     	mov	x1, x22
100792674:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100792678:     	cbz	x0, 0x100792798 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xa2c>
10079267c:     	mov	x23, x0
100792680:     	ldr	x8, [x0, #0x8]
100792684:     	ldr	x8, [x8, #0xd8]
100792688:     	cbz	x8, 0x1007928d0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xb64>
10079268c:     	mov	x0, x23
100792690:     	blr	x8
100792694:     	mov	x26, x0
100792698:     	cbz	x0, 0x1007926bc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x950>
10079269c:     	ldr	x8, [x26, #0x8]
1007926a0:     	ldr	x9, [x8, #0xe0]
1007926a4:     	adrp	x10, 0x1025d3000 <_module_requests$packages>
1007926a8:     	add	x10, x10, #0x498
1007926ac:     	ldr	x10, [x10]
1007926b0:     	cmp	x9, #0x0
1007926b4:     	ccmp	x10, x9, #0x4, ne
1007926b8:     	b.eq	0x100793648 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x18dc>
1007926bc:     	ldr	x8, [x23]
1007926c0:     	subs	x8, x8, #0x1
1007926c4:     	str	x8, [x23]
1007926c8:     	b.ne	0x1007926dc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x970>
1007926cc:     	ldr	x8, [x23, #0x8]
1007926d0:     	ldr	x8, [x8, #0x30]
1007926d4:     	mov	x0, x23
1007926d8:     	blr	x8
1007926dc:     	cbz	x26, 0x100792798 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xa2c>
1007926e0:     	add	x1, sp, #0xb0
1007926e4:     	mov	x0, x20
1007926e8:     	mov	x2, x26
1007926ec:     	mov	w3, #0x0                ; =0
1007926f0:     	bl	0x100793b80 <_UNPACK_NEXT>
1007926f4:     	mov	x23, x0
1007926f8:     	cbz	x0, 0x100792810 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xaa4>
1007926fc:     	str	w24, [sp, #0x48]
100792700:     	add	x1, sp, #0xb0
100792704:     	mov	x0, x20
100792708:     	mov	x2, x26
10079270c:     	mov	w3, #0x1                ; =1
100792710:     	bl	0x100793b80 <_UNPACK_NEXT>
100792714:     	mov	x24, x0
100792718:     	cbz	x0, 0x100792814 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xaa8>
10079271c:     	add	x1, sp, #0xb0
100792720:     	mov	x0, x20
100792724:     	mov	x2, x26
100792728:     	bl	0x100793be8 <_UNPACK_ITERATOR_CHECK>
10079272c:     	tbz	w0, #0x0, 0x100792814 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xaa8>
100792730:     	ldr	x8, [x26]
100792734:     	subs	x8, x8, #0x1
100792738:     	str	x8, [x26]
10079273c:     	b.ne	0x100792750 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x9e4>
100792740:     	ldr	x8, [x26, #0x8]
100792744:     	ldr	x8, [x8, #0x30]
100792748:     	mov	x0, x26
10079274c:     	blr	x8
100792750:     	ldr	x8, [x23]
100792754:     	add	x8, x8, #0x1
100792758:     	str	x8, [x23]
10079275c:     	ldr	x8, [x25]
100792760:     	subs	x8, x8, #0x1
100792764:     	str	x8, [x25]
100792768:     	b.eq	0x1007928e8 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xb7c>
10079276c:     	ldr	x8, [x23]
100792770:     	subs	x8, x8, #0x1
100792774:     	str	x8, [x23]
100792778:     	b.eq	0x100792908 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xb9c>
10079277c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792780:     	ldr	x2, [x8, #0x98]
100792784:     	mov	x0, x20
100792788:     	mov	x1, x19
10079278c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100792790:     	cbnz	x0, 0x100792930 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xbc4>
100792794:     	b	0x100792c90 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xf24>
100792798:     	mov	x24, #0x0               ; =0
10079279c:     	mov	x8, x20
1007927a0:     	ldr	x9, [x8, #0x60]!
1007927a4:     	str	x9, [sp, #0xb0]
1007927a8:     	ldp	x9, x10, [x20, #0x68]
1007927ac:     	stp	xzr, xzr, [x8, #0x8]
1007927b0:     	str	xzr, [x8]
1007927b4:     	stur	x10, [x29, #-0x70]
1007927b8:     	stp	x9, xzr, [sp, #0xb8]
1007927bc:     	ldr	q0, [sp, #0xb0]
1007927c0:     	stur	q0, [x29, #-0x80]
1007927c4:     	stp	xzr, xzr, [sp, #0xb0]
1007927c8:     	mov	x23, x25
1007927cc:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
1007927d0:     	b	0x100792890 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xb24>
1007927d4:     	cbz	x0, 0x100792804 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xa98>
1007927d8:     	mov	x24, #0x0               ; =0
1007927dc:     	ldr	q0, [x20, #0x60]
1007927e0:     	str	q0, [sp, #0xb0]
1007927e4:     	ldr	x8, [x20, #0x70]
1007927e8:     	str	x8, [sp, #0xc0]
1007927ec:     	stp	xzr, xzr, [x20, #0x68]
1007927f0:     	str	xzr, [x20, #0x60]
1007927f4:     	mov	w1, #0x19               ; =25
1007927f8:     	mov	x23, x25
1007927fc:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
100792800:     	b	0x100791f6c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x200>
100792804:     	str	wzr, [sp, #0x48]
100792808:     	mov	x23, x25
10079280c:     	b	0x10079237c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x610>
100792810:     	mov	x24, #0x0               ; =0
100792814:     	ldr	q0, [sp, #0xb0]
100792818:     	str	q0, [sp, #0x90]
10079281c:     	ldr	x8, [sp, #0xc0]
100792820:     	str	x8, [sp, #0xa0]
100792824:     	stp	xzr, xzr, [sp, #0xb8]
100792828:     	str	xzr, [sp, #0xb0]
10079282c:     	ldr	x8, [x26]
100792830:     	subs	x8, x8, #0x1
100792834:     	str	x8, [x26]
100792838:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
10079283c:     	b.ne	0x100792850 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xae4>
100792840:     	ldr	x8, [x26, #0x8]
100792844:     	ldr	x8, [x8, #0x30]
100792848:     	mov	x0, x26
10079284c:     	blr	x8
100792850:     	ldr	q0, [sp, #0x90]
100792854:     	stur	q0, [x29, #-0x80]
100792858:     	ldr	x8, [sp, #0xa0]
10079285c:     	stur	x8, [x29, #-0x70]
100792860:     	stp	xzr, xzr, [sp, #0xb8]
100792864:     	str	xzr, [sp, #0xb0]
100792868:     	cbz	x23, 0x10079288c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xb20>
10079286c:     	ldr	x8, [x23]
100792870:     	subs	x8, x8, #0x1
100792874:     	str	x8, [x23]
100792878:     	b.ne	0x10079288c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xb20>
10079287c:     	ldr	x8, [x23, #0x8]
100792880:     	ldr	x8, [x8, #0x30]
100792884:     	mov	x0, x23
100792888:     	blr	x8
10079288c:     	mov	x23, x25
100792890:     	cbz	x24, 0x1007928b4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xb48>
100792894:     	ldr	x8, [x24]
100792898:     	subs	x8, x8, #0x1
10079289c:     	str	x8, [x24]
1007928a0:     	b.ne	0x1007928b4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xb48>
1007928a4:     	ldr	x8, [x24, #0x8]
1007928a8:     	ldr	x8, [x8, #0x30]
1007928ac:     	mov	x0, x24
1007928b0:     	blr	x8
1007928b4:     	mov	x24, #0x0               ; =0
1007928b8:     	ldur	q0, [x29, #-0x80]
1007928bc:     	str	q0, [sp, #0xb0]
1007928c0:     	ldur	x8, [x29, #-0x70]
1007928c4:     	str	x8, [sp, #0xc0]
1007928c8:     	mov	w1, #0x1a               ; =26
1007928cc:     	b	0x100791f6c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x200>
1007928d0:     	add	x1, x23, #0x8
1007928d4:     	add	x2, sp, #0x90
1007928d8:     	mov	x0, x23
1007928dc:     	bl	0x10249c66c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start.cold.2>
1007928e0:     	ldr	x26, [sp, #0x90]
1007928e4:     	b	0x1007926bc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x950>
1007928e8:     	ldr	x8, [x25, #0x8]
1007928ec:     	ldr	x8, [x8, #0x30]
1007928f0:     	mov	x0, x25
1007928f4:     	blr	x8
1007928f8:     	ldr	x8, [x23]
1007928fc:     	subs	x8, x8, #0x1
100792900:     	str	x8, [x23]
100792904:     	b.ne	0x10079277c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xa10>
100792908:     	ldr	x8, [x23, #0x8]
10079290c:     	ldr	x8, [x8, #0x30]
100792910:     	mov	x0, x23
100792914:     	blr	x8
100792918:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079291c:     	ldr	x2, [x8, #0x98]
100792920:     	mov	x0, x20
100792924:     	mov	x1, x19
100792928:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079292c:     	cbz	x0, 0x100792c90 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xf24>
100792930:     	mov	x25, x0
100792934:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792938:     	ldr	x2, [x8, #0xe0]
10079293c:     	mov	x0, x20
100792940:     	mov	x1, x25
100792944:     	mov	x3, x24
100792948:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10079294c:     	mov	x26, x0
100792950:     	ldr	x8, [x25]
100792954:     	subs	x8, x8, #0x1
100792958:     	str	x8, [x25]
10079295c:     	b.ne	0x100792970 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xc04>
100792960:     	ldr	x8, [x25, #0x8]
100792964:     	ldr	x8, [x8, #0x30]
100792968:     	mov	x0, x25
10079296c:     	blr	x8
100792970:     	tbz	w26, #0x0, 0x100792c90 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xf24>
100792974:     	ldr	x8, [x24]
100792978:     	subs	x8, x8, #0x1
10079297c:     	str	x8, [x24]
100792980:     	b.ne	0x100792994 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xc28>
100792984:     	ldr	x8, [x24, #0x8]
100792988:     	ldr	x8, [x8, #0x30]
10079298c:     	mov	x0, x24
100792990:     	blr	x8
100792994:     	adrp	x26, 0x102602000 <__MergedGlobals.79>
100792998:     	ldr	x2, [x26, #0xe8]
10079299c:     	mov	x0, x20
1007929a0:     	mov	x1, x22
1007929a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007929a8:     	mov	x24, x0
1007929ac:     	cbz	x0, 0x100792d1c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xfb0>
1007929b0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007929b4:     	ldr	x2, [x8, #0x98]
1007929b8:     	mov	x0, x20
1007929bc:     	mov	x1, x19
1007929c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007929c4:     	cbz	x0, 0x100792ca4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xf38>
1007929c8:     	mov	x25, x0
1007929cc:     	ldr	x2, [x26, #0xe8]
1007929d0:     	mov	x0, x20
1007929d4:     	mov	x1, x25
1007929d8:     	mov	x3, x24
1007929dc:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1007929e0:     	mov	x26, x0
1007929e4:     	ldr	x8, [x24]
1007929e8:     	subs	x8, x8, #0x1
1007929ec:     	str	x8, [x24]
1007929f0:     	b.eq	0x100792ce4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xf78>
1007929f4:     	ldr	x8, [x25]
1007929f8:     	subs	x8, x8, #0x1
1007929fc:     	str	x8, [x25]
100792a00:     	b.eq	0x100792d04 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xf98>
100792a04:     	tbz	w26, #0x0, 0x100792d18 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xfac>
100792a08:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792a0c:     	ldr	x2, [x8, #0x98]
100792a10:     	mov	x0, x20
100792a14:     	mov	x1, x19
100792a18:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100792a1c:     	cbz	x0, 0x100792d40 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xfd4>
100792a20:     	mov	x25, x0
100792a24:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792a28:     	ldr	x2, [x8, #0xf0]
100792a2c:     	mov	x0, x20
100792a30:     	mov	x1, x25
100792a34:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100792a38:     	mov	x24, x0
100792a3c:     	ldr	x8, [x25]
100792a40:     	subs	x8, x8, #0x1
100792a44:     	str	x8, [x25]
100792a48:     	b.ne	0x100792a5c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xcf0>
100792a4c:     	ldr	x8, [x25, #0x8]
100792a50:     	ldr	x8, [x8, #0x30]
100792a54:     	mov	x0, x25
100792a58:     	blr	x8
100792a5c:     	cbz	x24, 0x100792d40 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xfd4>
100792a60:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100792a64:     	add	x8, x8, #0xf78
100792a68:     	ldr	x2, [x8, #0xb0]
100792a6c:     	mov	x0, x20
100792a70:     	mov	x1, x24
100792a74:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100792a78:     	cbz	x0, 0x100793594 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1828>
100792a7c:     	mov	x25, x0
100792a80:     	mov	w8, #0x1c               ; =28
100792a84:     	str	w8, [x21, #0x28]
100792a88:     	mov	x0, x20
100792a8c:     	mov	x1, x25
100792a90:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100792a94:     	str	x0, [sp, #0x40]
100792a98:     	ldr	x8, [x25]
100792a9c:     	subs	x8, x8, #0x1
100792aa0:     	str	x8, [x25]
100792aa4:     	b.ne	0x100792ab8 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xd4c>
100792aa8:     	ldr	x8, [x25, #0x8]
100792aac:     	ldr	x8, [x8, #0x30]
100792ab0:     	mov	x0, x25
100792ab4:     	blr	x8
100792ab8:     	ldr	x8, [sp, #0x40]
100792abc:     	cbz	x8, 0x100793594 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1828>
100792ac0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100792ac4:     	add	x8, x8, #0xf78
100792ac8:     	ldr	x2, [x8, #0xb8]
100792acc:     	mov	x0, x20
100792ad0:     	mov	x1, x24
100792ad4:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100792ad8:     	str	x0, [sp, #0x38]
100792adc:     	cbz	x0, 0x1007937dc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1a70>
100792ae0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792ae4:     	ldr	x2, [x8, #0x98]
100792ae8:     	mov	x0, x20
100792aec:     	mov	x1, x19
100792af0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100792af4:     	cbz	x0, 0x100793680 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1914>
100792af8:     	mov	x25, x0
100792afc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792b00:     	ldr	x2, [x8, #0xf8]
100792b04:     	mov	x0, x20
100792b08:     	mov	x1, x25
100792b0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100792b10:     	mov	x26, x0
100792b14:     	ldr	x8, [x25]
100792b18:     	subs	x8, x8, #0x1
100792b1c:     	str	x8, [x25]
100792b20:     	b.ne	0x100792b34 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xdc8>
100792b24:     	ldr	x8, [x25, #0x8]
100792b28:     	ldr	x8, [x8, #0x30]
100792b2c:     	mov	x0, x25
100792b30:     	blr	x8
100792b34:     	cbz	x26, 0x100793680 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1914>
100792b38:     	mov	x0, x26
100792b3c:     	bl	0x100793ac0 <_CHECK_IF_TRUE>
100792b40:     	cmn	w0, #0x1
100792b44:     	b.eq	0x1007938f4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1b88>
100792b48:     	mov	x25, x0
100792b4c:     	ldr	x8, [x26]
100792b50:     	subs	x8, x8, #0x1
100792b54:     	str	x8, [x26]
100792b58:     	b.ne	0x100792b6c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xe00>
100792b5c:     	ldr	x8, [x26, #0x8]
100792b60:     	ldr	x8, [x8, #0x30]
100792b64:     	mov	x0, x26
100792b68:     	blr	x8
100792b6c:     	cbz	w25, 0x100792c6c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xf00>
100792b70:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792b74:     	ldr	x2, [x8, #0x98]
100792b78:     	mov	x0, x20
100792b7c:     	mov	x1, x19
100792b80:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100792b84:     	cbz	x0, 0x100793a90 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1d24>
100792b88:     	mov	x25, x0
100792b8c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792b90:     	ldr	x2, [x8, #0xe0]
100792b94:     	mov	x0, x20
100792b98:     	mov	x1, x25
100792b9c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100792ba0:     	mov	x26, x0
100792ba4:     	ldr	x8, [x25]
100792ba8:     	subs	x8, x8, #0x1
100792bac:     	str	x8, [x25]
100792bb0:     	b.ne	0x100792bc4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xe58>
100792bb4:     	ldr	x8, [x25, #0x8]
100792bb8:     	ldr	x8, [x8, #0x30]
100792bbc:     	mov	x0, x25
100792bc0:     	blr	x8
100792bc4:     	cbz	x26, 0x100793a90 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1d24>
100792bc8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792bcc:     	ldr	x2, [x8, #0x98]
100792bd0:     	mov	x0, x20
100792bd4:     	mov	x1, x19
100792bd8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100792bdc:     	cbz	x0, 0x100793a1c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1cb0>
100792be0:     	mov	x25, x0
100792be4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792be8:     	ldr	x2, [x8, #0xf8]
100792bec:     	mov	x0, x20
100792bf0:     	mov	x1, x25
100792bf4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100792bf8:     	str	x0, [sp, #0x30]
100792bfc:     	ldr	x8, [x25]
100792c00:     	subs	x8, x8, #0x1
100792c04:     	str	x8, [x25]
100792c08:     	b.ne	0x100792c1c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xeb0>
100792c0c:     	ldr	x8, [x25, #0x8]
100792c10:     	ldr	x8, [x8, #0x30]
100792c14:     	mov	x0, x25
100792c18:     	blr	x8
100792c1c:     	ldr	x8, [sp, #0x30]
100792c20:     	cbz	x8, 0x100793a1c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1cb0>
100792c24:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792c28:     	ldr	x2, [x8, #0xe0]
100792c2c:     	mov	x0, x20
100792c30:     	ldr	x25, [sp, #0x30]
100792c34:     	mov	x1, x25
100792c38:     	mov	x3, x26
100792c3c:     	bl	0x100793d74 <_SET_SUBSCRIPT>
100792c40:     	str	w0, [sp, #0x2c]
100792c44:     	ldr	x8, [x25]
100792c48:     	subs	x8, x8, #0x1
100792c4c:     	str	x8, [x25]
100792c50:     	b.eq	0x100793a58 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1cec>
100792c54:     	ldr	x8, [x26]
100792c58:     	subs	x8, x8, #0x1
100792c5c:     	str	x8, [x26]
100792c60:     	b.eq	0x100793a78 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1d0c>
100792c64:     	ldr	w8, [sp, #0x2c]
100792c68:     	tbz	w8, #0x0, 0x100793a90 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1d24>
100792c6c:     	mov	w8, #0x1c               ; =28
100792c70:     	str	w8, [x21, #0x28]
100792c74:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792c78:     	ldr	x2, [x8, #0x100]
100792c7c:     	mov	x0, x20
100792c80:     	ldr	x1, [sp, #0x38]
100792c84:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100792c88:     	cbnz	x0, 0x100793944 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1bd8>
100792c8c:     	b	0x100793598 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x182c>
100792c90:     	mov	x8, x20
100792c94:     	ldr	x9, [x8, #0x60]!
100792c98:     	str	x9, [sp, #0xb0]
100792c9c:     	mov	x25, x23
100792ca0:     	b	0x1007927a8 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xa3c>
100792ca4:     	ldr	q0, [x20, #0x60]
100792ca8:     	str	q0, [sp, #0xb0]
100792cac:     	ldr	x8, [x20, #0x70]
100792cb0:     	str	x8, [sp, #0xc0]
100792cb4:     	stp	xzr, xzr, [x20, #0x68]
100792cb8:     	str	xzr, [x20, #0x60]
100792cbc:     	ldr	x8, [x24]
100792cc0:     	subs	x8, x8, #0x1
100792cc4:     	str	x8, [x24]
100792cc8:     	b.ne	0x100792cdc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xf70>
100792ccc:     	ldr	x8, [x24, #0x8]
100792cd0:     	ldr	x8, [x8, #0x30]
100792cd4:     	mov	x0, x24
100792cd8:     	blr	x8
100792cdc:     	mov	x24, #0x0               ; =0
100792ce0:     	b	0x100792d34 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xfc8>
100792ce4:     	ldr	x8, [x24, #0x8]
100792ce8:     	ldr	x8, [x8, #0x30]
100792cec:     	mov	x0, x24
100792cf0:     	blr	x8
100792cf4:     	ldr	x8, [x25]
100792cf8:     	subs	x8, x8, #0x1
100792cfc:     	str	x8, [x25]
100792d00:     	b.ne	0x100792a04 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xc98>
100792d04:     	ldr	x8, [x25, #0x8]
100792d08:     	ldr	x8, [x8, #0x30]
100792d0c:     	mov	x0, x25
100792d10:     	blr	x8
100792d14:     	tbnz	w26, #0x0, 0x100792a08 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xc9c>
100792d18:     	mov	x24, #0x0               ; =0
100792d1c:     	ldr	q0, [x20, #0x60]
100792d20:     	str	q0, [sp, #0xb0]
100792d24:     	ldr	x8, [x20, #0x70]
100792d28:     	str	x8, [sp, #0xc0]
100792d2c:     	stp	xzr, xzr, [x20, #0x68]
100792d30:     	str	xzr, [x20, #0x60]
100792d34:     	mov	w1, #0x1b               ; =27
100792d38:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
100792d3c:     	b	0x100791f6c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x200>
100792d40:     	ldr	q0, [x20, #0x60]
100792d44:     	str	q0, [sp, #0xb0]
100792d48:     	ldr	x8, [x20, #0x70]
100792d4c:     	str	x8, [sp, #0xc0]
100792d50:     	stp	xzr, xzr, [x20, #0x68]
100792d54:     	str	xzr, [x20, #0x60]
100792d58:     	str	x8, [sp, #0x80]
100792d5c:     	ldr	q0, [sp, #0xb0]
100792d60:     	str	q0, [sp, #0x70]
100792d64:     	mov	w25, #0x1c              ; =28
100792d68:     	mov	x24, #0x0               ; =0
100792d6c:     	ldr	q0, [sp, #0x70]
100792d70:     	str	q0, [sp, #0xb0]
100792d74:     	ldr	x8, [sp, #0x80]
100792d78:     	str	x8, [sp, #0xc0]
100792d7c:     	mov	x1, x25
100792d80:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
100792d84:     	b	0x100791f6c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x200>
100792d88:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792d8c:     	ldr	x1, [x8, #0x108]
100792d90:     	bl	0x1007910c0 <_GET_STRING_DICT_VALUE>
100792d94:     	mov	x25, x0
100792d98:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
100792d9c:     	cbnz	x25, 0x100792dc0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1054>
100792da0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100792da4:     	add	x8, x8, #0x390
100792da8:     	ldr	x0, [x8]
100792dac:     	adrp	x24, 0x102602000 <__MergedGlobals.79>
100792db0:     	ldr	x1, [x24, #0x108]
100792db4:     	bl	0x1007910c0 <_GET_STRING_DICT_VALUE>
100792db8:     	mov	x25, x0
100792dbc:     	cbz	x0, 0x10079350c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x17a0>
100792dc0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792dc4:     	ldr	x2, [x8, #0x98]
100792dc8:     	mov	x0, x20
100792dcc:     	mov	x1, x19
100792dd0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100792dd4:     	cbz	x0, 0x10079300c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x12a0>
100792dd8:     	mov	x26, x0
100792ddc:     	mov	w8, #0x1f               ; =31
100792de0:     	str	w8, [x21, #0x28]
100792de4:     	stur	x0, [x29, #-0x80]
100792de8:     	stur	x23, [x29, #-0xa0]
100792dec:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792df0:     	ldr	x4, [x8, #0x110]
100792df4:     	sub	x2, x29, #0x80
100792df8:     	sub	x3, x29, #0xa0
100792dfc:     	mov	x0, x20
100792e00:     	mov	x1, x25
100792e04:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100792e08:     	mov	x24, x0
100792e0c:     	ldr	x8, [x26]
100792e10:     	subs	x8, x8, #0x1
100792e14:     	str	x8, [x26]
100792e18:     	b.ne	0x100792e2c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x10c0>
100792e1c:     	ldr	x8, [x26, #0x8]
100792e20:     	ldr	x8, [x8, #0x30]
100792e24:     	mov	x0, x26
100792e28:     	blr	x8
100792e2c:     	cbz	x24, 0x100793010 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x12a4>
100792e30:     	ldr	w8, [sp, #0x48]
100792e34:     	tbz	w8, #0x0, 0x100793030 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x12c4>
100792e38:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100792e3c:     	add	x8, x8, #0xf78
100792e40:     	ldr	x2, [x8, #0x308]
100792e44:     	mov	x0, x20
100792e48:     	mov	x1, x22
100792e4c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100792e50:     	cbz	x0, 0x1007930c8 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x135c>
100792e54:     	str	x0, [sp, #0x48]
100792e58:     	adrp	x25, 0x102602000 <__MergedGlobals.79>
100792e5c:     	add	x25, x25, #0x118
100792e60:     	ldr	x26, [x25]
100792e64:     	mov	x0, x20
100792e68:     	mov	w1, #0x3                ; =3
100792e6c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100792e70:     	mov	x27, x0
100792e74:     	ldr	x8, [x26]
100792e78:     	add	x8, x8, #0x1
100792e7c:     	str	x8, [x26]
100792e80:     	str	x26, [x0, #0x18]
100792e84:     	ldr	x2, [x25, #0x8]
100792e88:     	mov	x0, x20
100792e8c:     	mov	x1, x24
100792e90:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100792e94:     	cbz	x0, 0x10079306c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1300>
100792e98:     	mov	x26, x0
100792e9c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100792ea0:     	add	x8, x8, #0xf78
100792ea4:     	ldr	x2, [x8, #0x48]
100792ea8:     	mov	x0, x20
100792eac:     	mov	x1, x26
100792eb0:     	bl	0x10241882c <_BUILTIN_FORMAT>
100792eb4:     	mov	x25, x0
100792eb8:     	ldr	x8, [x26]
100792ebc:     	subs	x8, x8, #0x1
100792ec0:     	str	x8, [x26]
100792ec4:     	b.ne	0x100792ed8 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x116c>
100792ec8:     	ldr	x8, [x26, #0x8]
100792ecc:     	ldr	x8, [x8, #0x30]
100792ed0:     	mov	x0, x26
100792ed4:     	blr	x8
100792ed8:     	cbz	x25, 0x10079306c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1300>
100792edc:     	str	x25, [x27, #0x20]
100792ee0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792ee4:     	ldr	x8, [x8, #0x128]
100792ee8:     	ldr	x9, [x8]
100792eec:     	add	x9, x9, #0x1
100792ef0:     	str	x9, [x8]
100792ef4:     	str	x8, [x27, #0x28]
100792ef8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100792efc:     	add	x8, x8, #0xf78
100792f00:     	ldr	x0, [x8, #0x48]
100792f04:     	mov	x1, x27
100792f08:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100792f0c:     	mov	x25, x0
100792f10:     	ldr	x8, [x27]
100792f14:     	subs	x8, x8, #0x1
100792f18:     	str	x8, [x27]
100792f1c:     	b.ne	0x100792f30 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x11c4>
100792f20:     	ldr	x8, [x27, #0x8]
100792f24:     	ldr	x8, [x8, #0x30]
100792f28:     	mov	x0, x27
100792f2c:     	blr	x8
100792f30:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792f34:     	ldr	x2, [x8, #0x98]
100792f38:     	mov	x0, x20
100792f3c:     	mov	x1, x19
100792f40:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100792f44:     	cbz	x0, 0x100793104 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1398>
100792f48:     	mov	x26, x0
100792f4c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100792f50:     	ldr	x2, [x8, #0xe0]
100792f54:     	mov	x0, x20
100792f58:     	mov	x1, x26
100792f5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100792f60:     	mov	x27, x0
100792f64:     	ldr	x8, [x26]
100792f68:     	subs	x8, x8, #0x1
100792f6c:     	str	x8, [x26]
100792f70:     	b.ne	0x100792f84 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1218>
100792f74:     	ldr	x8, [x26, #0x8]
100792f78:     	ldr	x8, [x8, #0x30]
100792f7c:     	mov	x0, x26
100792f80:     	blr	x8
100792f84:     	cbz	x27, 0x100793104 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1398>
100792f88:     	mov	w8, #0x22               ; =34
100792f8c:     	str	w8, [x21, #0x28]
100792f90:     	stp	x25, x27, [x29, #-0x80]
100792f94:     	sub	x2, x29, #0x80
100792f98:     	mov	x0, x20
100792f9c:     	mov	x26, x25
100792fa0:     	ldr	x25, [sp, #0x48]
100792fa4:     	mov	x1, x25
100792fa8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100792fac:     	str	x0, [sp, #0x40]
100792fb0:     	ldr	x8, [x25]
100792fb4:     	subs	x8, x8, #0x1
100792fb8:     	str	x8, [x25]
100792fbc:     	b.eq	0x100793284 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1518>
100792fc0:     	ldr	x8, [x26]
100792fc4:     	subs	x8, x8, #0x1
100792fc8:     	str	x8, [x26]
100792fcc:     	b.eq	0x1007932a4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1538>
100792fd0:     	ldr	x8, [x27]
100792fd4:     	subs	x8, x8, #0x1
100792fd8:     	str	x8, [x27]
100792fdc:     	b.eq	0x1007932c4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1558>
100792fe0:     	ldr	x0, [sp, #0x40]
100792fe4:     	cbz	x0, 0x1007932dc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1570>
100792fe8:     	ldr	x8, [x0]
100792fec:     	subs	x8, x8, #0x1
100792ff0:     	str	x8, [x0]
100792ff4:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
100792ff8:     	b.ne	0x1007931ac <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1440>
100792ffc:     	ldr	x8, [x0, #0x8]
100793000:     	ldr	x8, [x8, #0x30]
100793004:     	blr	x8
100793008:     	b	0x1007931ac <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1440>
10079300c:     	mov	x24, #0x0               ; =0
100793010:     	ldr	q0, [x20, #0x60]
100793014:     	str	q0, [sp, #0xb0]
100793018:     	ldr	x8, [x20, #0x70]
10079301c:     	str	x8, [sp, #0xc0]
100793020:     	stp	xzr, xzr, [x20, #0x68]
100793024:     	str	xzr, [x20, #0x60]
100793028:     	mov	w1, #0x1f               ; =31
10079302c:     	b	0x100791f6c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x200>
100793030:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100793034:     	ldr	x8, [x8, #0x380]
100793038:     	cmp	x22, x8
10079303c:     	b.eq	0x1007931ac <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1440>
100793040:     	cmp	x22, x28
100793044:     	b.eq	0x1007931ac <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1440>
100793048:     	ldr	x8, [x22, #0x8]
10079304c:     	ldr	x9, [x8, #0x60]
100793050:     	cbz	x9, 0x1007930e8 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x137c>
100793054:     	ldr	x9, [x9, #0x48]
100793058:     	cbz	x9, 0x1007930e8 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x137c>
10079305c:     	mov	x0, x22
100793060:     	blr	x9
100793064:     	sxtw	x0, w0
100793068:     	b	0x100793180 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1414>
10079306c:     	ldr	q0, [x20, #0x60]
100793070:     	str	q0, [sp, #0xb0]
100793074:     	ldr	x8, [x20, #0x70]
100793078:     	str	x8, [sp, #0xc0]
10079307c:     	stp	xzr, xzr, [x20, #0x68]
100793080:     	str	xzr, [x20, #0x60]
100793084:     	ldr	x0, [sp, #0x48]
100793088:     	ldr	x8, [x0]
10079308c:     	subs	x8, x8, #0x1
100793090:     	str	x8, [x0]
100793094:     	b.ne	0x1007930a4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1338>
100793098:     	ldr	x8, [x0, #0x8]
10079309c:     	ldr	x8, [x8, #0x30]
1007930a0:     	blr	x8
1007930a4:     	ldr	x8, [x27]
1007930a8:     	subs	x8, x8, #0x1
1007930ac:     	str	x8, [x27]
1007930b0:     	b.ne	0x1007932f4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1588>
1007930b4:     	ldr	x8, [x27, #0x8]
1007930b8:     	ldr	x8, [x8, #0x30]
1007930bc:     	mov	x0, x27
1007930c0:     	blr	x8
1007930c4:     	b	0x1007932f4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1588>
1007930c8:     	ldr	q0, [x20, #0x60]
1007930cc:     	str	q0, [sp, #0xb0]
1007930d0:     	ldr	x8, [x20, #0x70]
1007930d4:     	str	x8, [sp, #0xc0]
1007930d8:     	stp	xzr, xzr, [x20, #0x68]
1007930dc:     	str	xzr, [x20, #0x60]
1007930e0:     	mov	w1, #0x22               ; =34
1007930e4:     	b	0x1007932fc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1590>
1007930e8:     	ldr	x9, [x8, #0x70]
1007930ec:     	cbz	x9, 0x100793168 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x13fc>
1007930f0:     	ldr	x9, [x9]
1007930f4:     	cbz	x9, 0x100793168 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x13fc>
1007930f8:     	mov	x0, x22
1007930fc:     	blr	x9
100793100:     	b	0x100793180 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1414>
100793104:     	ldr	q0, [x20, #0x60]
100793108:     	str	q0, [sp, #0xb0]
10079310c:     	ldr	x8, [x20, #0x70]
100793110:     	str	x8, [sp, #0xc0]
100793114:     	stp	xzr, xzr, [x20, #0x68]
100793118:     	str	xzr, [x20, #0x60]
10079311c:     	ldr	x0, [sp, #0x48]
100793120:     	ldr	x8, [x0]
100793124:     	subs	x8, x8, #0x1
100793128:     	str	x8, [x0]
10079312c:     	b.ne	0x10079313c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x13d0>
100793130:     	ldr	x8, [x0, #0x8]
100793134:     	ldr	x8, [x8, #0x30]
100793138:     	blr	x8
10079313c:     	ldr	x8, [x25]
100793140:     	subs	x8, x8, #0x1
100793144:     	str	x8, [x25]
100793148:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
10079314c:     	b.ne	0x100793160 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x13f4>
100793150:     	ldr	x8, [x25, #0x8]
100793154:     	ldr	x8, [x8, #0x30]
100793158:     	mov	x0, x25
10079315c:     	blr	x8
100793160:     	mov	w1, #0x22               ; =34
100793164:     	b	0x1007932fc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1590>
100793168:     	ldr	x8, [x8, #0x68]
10079316c:     	cbz	x8, 0x100792e38 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x10cc>
100793170:     	ldr	x8, [x8]
100793174:     	cbz	x8, 0x100792e38 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x10cc>
100793178:     	mov	x0, x22
10079317c:     	blr	x8
100793180:     	cmp	x0, #0x0
100793184:     	b.gt	0x100792e38 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x10cc>
100793188:     	cbz	x0, 0x1007931ac <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1440>
10079318c:     	ldr	q0, [x20, #0x60]
100793190:     	str	q0, [sp, #0xb0]
100793194:     	ldr	x8, [x20, #0x70]
100793198:     	str	x8, [sp, #0xc0]
10079319c:     	stp	xzr, xzr, [x20, #0x68]
1007931a0:     	str	xzr, [x20, #0x60]
1007931a4:     	mov	w1, #0x21               ; =33
1007931a8:     	b	0x1007932fc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1590>
1007931ac:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007931b0:     	ldr	x2, [x8, #0xa0]
1007931b4:     	mov	x0, x20
1007931b8:     	mov	x1, x19
1007931bc:     	mov	x3, x24
1007931c0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1007931c4:     	tbz	w0, #0x0, 0x100793210 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x14a4>
1007931c8:     	ldr	x0, [x20, #0x38]
1007931cc:     	bl	0x1007914ec <_popFrameStack>
1007931d0:     	ldr	x8, [x28]
1007931d4:     	add	x8, x8, #0x1
1007931d8:     	str	x8, [x28]
1007931dc:     	ldr	x8, [x22]
1007931e0:     	subs	x8, x8, #0x1
1007931e4:     	str	x8, [x22]
1007931e8:     	b.eq	0x100793230 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x14c4>
1007931ec:     	ldr	x8, [x23]
1007931f0:     	subs	x8, x8, #0x1
1007931f4:     	str	x8, [x23]
1007931f8:     	b.eq	0x100793250 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x14e4>
1007931fc:     	ldr	x8, [x24]
100793200:     	subs	x8, x8, #0x1
100793204:     	str	x8, [x24]
100793208:     	b.ne	0x100791f28 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1bc>
10079320c:     	b	0x100793270 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1504>
100793210:     	ldr	q0, [x20, #0x60]
100793214:     	str	q0, [sp, #0xb0]
100793218:     	ldr	x8, [x20, #0x70]
10079321c:     	str	x8, [sp, #0xc0]
100793220:     	stp	xzr, xzr, [x20, #0x68]
100793224:     	str	xzr, [x20, #0x60]
100793228:     	mov	w1, #0x27               ; =39
10079322c:     	b	0x100791f6c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x200>
100793230:     	ldr	x8, [x22, #0x8]
100793234:     	ldr	x8, [x8, #0x30]
100793238:     	mov	x0, x22
10079323c:     	blr	x8
100793240:     	ldr	x8, [x23]
100793244:     	subs	x8, x8, #0x1
100793248:     	str	x8, [x23]
10079324c:     	b.ne	0x1007931fc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1490>
100793250:     	ldr	x8, [x23, #0x8]
100793254:     	ldr	x8, [x8, #0x30]
100793258:     	mov	x0, x23
10079325c:     	blr	x8
100793260:     	ldr	x8, [x24]
100793264:     	subs	x8, x8, #0x1
100793268:     	str	x8, [x24]
10079326c:     	b.ne	0x100791f28 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1bc>
100793270:     	ldr	x8, [x24, #0x8]
100793274:     	ldr	x8, [x8, #0x30]
100793278:     	mov	x0, x24
10079327c:     	blr	x8
100793280:     	b	0x100791f28 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1bc>
100793284:     	ldr	x8, [x25, #0x8]
100793288:     	ldr	x8, [x8, #0x30]
10079328c:     	mov	x0, x25
100793290:     	blr	x8
100793294:     	ldr	x8, [x26]
100793298:     	subs	x8, x8, #0x1
10079329c:     	str	x8, [x26]
1007932a0:     	b.ne	0x100792fd0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1264>
1007932a4:     	mov	x0, x26
1007932a8:     	ldr	x8, [x26, #0x8]
1007932ac:     	ldr	x8, [x8, #0x30]
1007932b0:     	blr	x8
1007932b4:     	ldr	x8, [x27]
1007932b8:     	subs	x8, x8, #0x1
1007932bc:     	str	x8, [x27]
1007932c0:     	b.ne	0x100792fe0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1274>
1007932c4:     	ldr	x8, [x27, #0x8]
1007932c8:     	ldr	x8, [x8, #0x30]
1007932cc:     	mov	x0, x27
1007932d0:     	blr	x8
1007932d4:     	ldr	x0, [sp, #0x40]
1007932d8:     	cbnz	x0, 0x100792fe8 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x127c>
1007932dc:     	ldr	q0, [x20, #0x60]
1007932e0:     	str	q0, [sp, #0xb0]
1007932e4:     	ldr	x8, [x20, #0x70]
1007932e8:     	str	x8, [sp, #0xc0]
1007932ec:     	stp	xzr, xzr, [x20, #0x68]
1007932f0:     	str	xzr, [x20, #0x60]
1007932f4:     	mov	w1, #0x22               ; =34
1007932f8:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
1007932fc:     	ldr	q0, [sp, #0xb0]
100793300:     	stur	q0, [x29, #-0x80]
100793304:     	ldr	x8, [sp, #0xc0]
100793308:     	stur	x8, [x29, #-0x70]
10079330c:     	stp	xzr, xzr, [sp, #0xb8]
100793310:     	str	xzr, [sp, #0xb0]
100793314:     	ldr	x25, [x20, #0x140]
100793318:     	cbz	x25, 0x100793328 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x15bc>
10079331c:     	ldr	x8, [x25]
100793320:     	add	x8, x8, #0x1
100793324:     	str	x8, [x25]
100793328:     	ldur	x26, [x29, #-0x70]
10079332c:     	mov	x0, x21
100793330:     	bl	0x102443930 <_MAKE_TRACEBACK>
100793334:     	cbz	x26, 0x100793348 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x15dc>
100793338:     	str	x26, [x0, #0x10]
10079333c:     	ldr	x8, [x26]
100793340:     	add	x8, x8, #0x1
100793344:     	str	x8, [x26]
100793348:     	ldur	x8, [x29, #-0x70]
10079334c:     	cbz	x8, 0x100793378 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x160c>
100793350:     	ldr	x9, [x8]
100793354:     	subs	x9, x9, #0x1
100793358:     	str	x9, [x8]
10079335c:     	b.ne	0x100793378 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x160c>
100793360:     	ldr	x9, [x8, #0x8]
100793364:     	ldr	x9, [x9, #0x30]
100793368:     	mov	x26, x0
10079336c:     	mov	x0, x8
100793370:     	blr	x9
100793374:     	mov	x0, x26
100793378:     	stur	x0, [x29, #-0x70]
10079337c:     	sub	x1, x29, #0x80
100793380:     	mov	x0, x20
100793384:     	bl	0x100793e98 <_PUBLISH_CURRENT_EXCEPTION>
100793388:     	ldr	x8, [x20, #0x140]
10079338c:     	ldr	x1, [x8, #0x8]
100793390:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100793394:     	ldr	x8, [x8, #0xe0]
100793398:     	ldr	x2, [x8]
10079339c:     	mov	x0, x20
1007933a0:     	bl	0x100793fd8 <_EXCEPTION_MATCH_BOOL>
1007933a4:     	cbz	w0, 0x100793440 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x16d4>
1007933a8:     	mov	w8, #0x24               ; =36
1007933ac:     	str	w8, [x21, #0x28]
1007933b0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007933b4:     	ldr	x2, [x8, #0x130]
1007933b8:     	mov	x0, x20
1007933bc:     	mov	x1, x24
1007933c0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007933c4:     	cbz	x0, 0x100793474 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1708>
1007933c8:     	ldr	x8, [x0]
1007933cc:     	subs	x8, x8, #0x1
1007933d0:     	str	x8, [x0]
1007933d4:     	b.ne	0x1007933e4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1678>
1007933d8:     	ldr	x8, [x0, #0x8]
1007933dc:     	ldr	x8, [x8, #0x30]
1007933e0:     	blr	x8
1007933e4:     	mov	w8, #0x25               ; =37
1007933e8:     	str	w8, [x21, #0x28]
1007933ec:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007933f0:     	ldr	x2, [x8, #0x138]
1007933f4:     	mov	x0, x20
1007933f8:     	mov	x1, x24
1007933fc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100793400:     	cbz	x0, 0x100793494 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1728>
100793404:     	ldr	x8, [x0]
100793408:     	subs	x8, x8, #0x1
10079340c:     	str	x8, [x0]
100793410:     	b.ne	0x100793420 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x16b4>
100793414:     	ldr	x8, [x0, #0x8]
100793418:     	ldr	x8, [x8, #0x30]
10079341c:     	blr	x8
100793420:     	add	x1, sp, #0xb0
100793424:     	mov	x0, x20
100793428:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10079342c:     	tbnz	w0, #0x0, 0x100793450 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x16e4>
100793430:     	mov	w1, #0x26               ; =38
100793434:     	ldr	x8, [sp, #0xc0]
100793438:     	cbnz	x8, 0x10079345c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x16f0>
10079343c:     	b	0x1007934b0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1744>
100793440:     	add	x1, sp, #0xb0
100793444:     	mov	x0, x20
100793448:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10079344c:     	tbz	w0, #0x0, 0x1007937e4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1a78>
100793450:     	mov	w1, #0x0                ; =0
100793454:     	ldr	x8, [sp, #0xc0]
100793458:     	cbz	x8, 0x1007934b0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1744>
10079345c:     	ldr	x9, [x8, #0x18]
100793460:     	cmp	x9, x21
100793464:     	b.ne	0x1007934b0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1744>
100793468:     	ldr	w8, [x8, #0x24]
10079346c:     	str	w8, [x21, #0x28]
100793470:     	b	0x1007934b0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1744>
100793474:     	ldr	q0, [x20, #0x60]
100793478:     	str	q0, [sp, #0xb0]
10079347c:     	ldr	x8, [x20, #0x70]
100793480:     	str	x8, [sp, #0xc0]
100793484:     	stp	xzr, xzr, [x20, #0x68]
100793488:     	str	xzr, [x20, #0x60]
10079348c:     	mov	w1, #0x24               ; =36
100793490:     	b	0x1007934b0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1744>
100793494:     	ldr	q0, [x20, #0x60]
100793498:     	str	q0, [sp, #0xb0]
10079349c:     	ldr	x8, [x20, #0x70]
1007934a0:     	str	x8, [sp, #0xc0]
1007934a4:     	stp	xzr, xzr, [x20, #0x68]
1007934a8:     	str	xzr, [x20, #0x60]
1007934ac:     	mov	w1, #0x25               ; =37
1007934b0:     	ldr	q0, [sp, #0xb0]
1007934b4:     	stur	q0, [x29, #-0xa0]
1007934b8:     	ldr	x8, [sp, #0xc0]
1007934bc:     	stur	x8, [x29, #-0x90]
1007934c0:     	stp	xzr, xzr, [sp, #0xb8]
1007934c4:     	str	xzr, [sp, #0xb0]
1007934c8:     	ldr	x0, [x20, #0x140]
1007934cc:     	str	x25, [x20, #0x140]
1007934d0:     	cbz	x0, 0x1007934f8 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x178c>
1007934d4:     	ldr	x8, [x0]
1007934d8:     	subs	x8, x8, #0x1
1007934dc:     	str	x8, [x0]
1007934e0:     	b.ne	0x1007934f8 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x178c>
1007934e4:     	ldr	x8, [x0, #0x8]
1007934e8:     	ldr	x8, [x8, #0x30]
1007934ec:     	mov	x25, x1
1007934f0:     	blr	x8
1007934f4:     	mov	x1, x25
1007934f8:     	ldur	q0, [x29, #-0xa0]
1007934fc:     	str	q0, [sp, #0xb0]
100793500:     	ldur	x8, [x29, #-0x90]
100793504:     	str	x8, [sp, #0xc0]
100793508:     	b	0x100791f6c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x200>
10079350c:     	ldr	x2, [x24, #0x108]
100793510:     	add	x1, sp, #0xb0
100793514:     	mov	x0, x20
100793518:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10079351c:     	mov	x24, #0x0               ; =0
100793520:     	mov	w1, #0x1f               ; =31
100793524:     	b	0x100791f6c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x200>
100793528:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079352c:     	ldr	x1, [x8, #0xd0]
100793530:     	bl	0x1007910c0 <_GET_STRING_DICT_VALUE>
100793534:     	mov	x23, x0
100793538:     	b	0x100793564 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x17f8>
10079353c:     	adrp	x23, 0x102602000 <__MergedGlobals.79>
100793540:     	add	x23, x23, #0x58
100793544:     	ldr	x1, [x23, #0x78]
100793548:     	ldr	x2, [x1, #0x18]
10079354c:     	mov	x0, x22
100793550:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100793554:     	str	x0, [x23]
100793558:     	tbnz	x0, #0x3f, 0x100793568 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x17fc>
10079355c:     	add	x8, x24, x0, lsl #4
100793560:     	ldr	x23, [x8, #0x8]
100793564:     	cbnz	x23, 0x1007924dc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x770>
100793568:     	add	x1, sp, #0xb0
10079356c:     	add	x2, sp, #0x90
100793570:     	mov	x0, x20
100793574:     	bl	0x10249c5e0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start.cold.1>
100793578:     	tbz	w0, #0x0, 0x10079358c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1820>
10079357c:     	mov	x24, #0x0               ; =0
100793580:     	mov	x23, #0x0               ; =0
100793584:     	mov	x22, #0x0               ; =0
100793588:     	b	0x1007925c4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x858>
10079358c:     	ldr	x23, [sp, #0x90]
100793590:     	b	0x1007924dc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x770>
100793594:     	stp	xzr, xzr, [sp, #0x38]
100793598:     	ldr	q0, [x20, #0x60]
10079359c:     	str	q0, [sp, #0xb0]
1007935a0:     	ldr	x8, [x20, #0x70]
1007935a4:     	str	x8, [sp, #0xc0]
1007935a8:     	stp	xzr, xzr, [x20, #0x68]
1007935ac:     	str	xzr, [x20, #0x60]
1007935b0:     	mov	w25, #0x1c              ; =28
1007935b4:     	ldr	q0, [sp, #0xb0]
1007935b8:     	str	q0, [sp, #0x70]
1007935bc:     	ldr	x8, [sp, #0xc0]
1007935c0:     	str	x8, [sp, #0x80]
1007935c4:     	stp	xzr, xzr, [sp, #0xb8]
1007935c8:     	str	xzr, [sp, #0xb0]
1007935cc:     	ldr	x8, [x24]
1007935d0:     	subs	x8, x8, #0x1
1007935d4:     	str	x8, [x24]
1007935d8:     	b.ne	0x1007935ec <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1880>
1007935dc:     	ldr	x8, [x24, #0x8]
1007935e0:     	ldr	x8, [x8, #0x30]
1007935e4:     	mov	x0, x24
1007935e8:     	blr	x8
1007935ec:     	ldr	x8, [sp, #0x40]
1007935f0:     	cbz	x8, 0x100793618 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x18ac>
1007935f4:     	ldr	x9, [sp, #0x40]
1007935f8:     	ldr	x8, [x9]
1007935fc:     	subs	x8, x8, #0x1
100793600:     	str	x8, [x9]
100793604:     	b.ne	0x100793618 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x18ac>
100793608:     	ldr	x0, [sp, #0x40]
10079360c:     	ldr	x8, [x0, #0x8]
100793610:     	ldr	x8, [x8, #0x30]
100793614:     	blr	x8
100793618:     	ldr	x8, [sp, #0x38]
10079361c:     	cbz	x8, 0x100792d68 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xffc>
100793620:     	ldr	x9, [sp, #0x38]
100793624:     	ldr	x8, [x9]
100793628:     	subs	x8, x8, #0x1
10079362c:     	str	x8, [x9]
100793630:     	b.ne	0x100792d68 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xffc>
100793634:     	ldr	x0, [sp, #0x38]
100793638:     	ldr	x8, [x0, #0x8]
10079363c:     	ldr	x8, [x8, #0x30]
100793640:     	blr	x8
100793644:     	b	0x100792d68 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xffc>
100793648:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079364c:     	ldr	x9, [x9, #0x1c0]
100793650:     	ldr	x0, [x9]
100793654:     	ldr	x8, [x8, #0x18]
100793658:     	str	x8, [sp]
10079365c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100793660:     	add	x1, x1, #0x981
100793664:     	bl	0x102592940 <dyld_stub_binder+0x102592940>
100793668:     	ldr	x8, [x26]
10079366c:     	subs	x8, x8, #0x1
100793670:     	str	x8, [x26]
100793674:     	b.eq	0x1007938dc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1b70>
100793678:     	mov	x26, #0x0               ; =0
10079367c:     	b	0x1007926bc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x950>
100793680:     	ldr	q0, [x20, #0x60]
100793684:     	str	q0, [sp, #0xb0]
100793688:     	ldr	x8, [x20, #0x70]
10079368c:     	str	x8, [sp, #0xc0]
100793690:     	stp	xzr, xzr, [x20, #0x68]
100793694:     	str	xzr, [x20, #0x60]
100793698:     	mov	w1, #0x1d               ; =29
10079369c:     	ldr	q0, [sp, #0xb0]
1007936a0:     	str	q0, [sp, #0x90]
1007936a4:     	ldr	x8, [sp, #0xc0]
1007936a8:     	str	x8, [sp, #0xa0]
1007936ac:     	stp	xzr, xzr, [sp, #0xb8]
1007936b0:     	str	xzr, [sp, #0xb0]
1007936b4:     	ldr	x8, [x20, #0x140]
1007936b8:     	str	x8, [sp, #0x30]
1007936bc:     	cbz	x8, 0x1007936d0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1964>
1007936c0:     	ldr	x9, [sp, #0x30]
1007936c4:     	ldr	x8, [x9]
1007936c8:     	add	x8, x8, #0x1
1007936cc:     	str	x8, [x9]
1007936d0:     	ldr	x26, [sp, #0xa0]
1007936d4:     	mov	x0, x21
1007936d8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007936dc:     	mov	x25, x0
1007936e0:     	cbz	x26, 0x1007936f4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1988>
1007936e4:     	str	x26, [x25, #0x10]
1007936e8:     	ldr	x8, [x26]
1007936ec:     	add	x8, x8, #0x1
1007936f0:     	str	x8, [x26]
1007936f4:     	ldr	x0, [sp, #0xa0]
1007936f8:     	cbz	x0, 0x100793718 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x19ac>
1007936fc:     	ldr	x8, [x0]
100793700:     	subs	x8, x8, #0x1
100793704:     	str	x8, [x0]
100793708:     	b.ne	0x100793718 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x19ac>
10079370c:     	ldr	x8, [x0, #0x8]
100793710:     	ldr	x8, [x8, #0x30]
100793714:     	blr	x8
100793718:     	str	x25, [sp, #0xa0]
10079371c:     	add	x1, sp, #0x90
100793720:     	mov	x0, x20
100793724:     	bl	0x100793e98 <_PUBLISH_CURRENT_EXCEPTION>
100793728:     	ldr	x8, [x20, #0x140]
10079372c:     	ldr	x1, [x8, #0x8]
100793730:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100793734:     	ldr	x8, [x8, #0xc0]
100793738:     	ldr	x2, [x8]
10079373c:     	mov	x0, x20
100793740:     	bl	0x100793fd8 <_EXCEPTION_MATCH_BOOL>
100793744:     	str	w0, [sp, #0x2c]
100793748:     	cbz	w0, 0x1007937f4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1a88>
10079374c:     	ldr	x8, [x20, #0x140]
100793750:     	ldr	x9, [x8, #0x8]
100793754:     	ldr	x10, [x8, #0x28]
100793758:     	cmp	x10, #0x0
10079375c:     	csel	x10, x28, x10, eq
100793760:     	mov	w11, #0x1c              ; =28
100793764:     	str	w11, [x21, #0x28]
100793768:     	stp	x9, x8, [x29, #-0x80]
10079376c:     	stur	x10, [x29, #-0x70]
100793770:     	sub	x2, x29, #0x80
100793774:     	mov	x0, x20
100793778:     	ldr	x1, [sp, #0x38]
10079377c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100793780:     	cbz	x0, 0x1007937bc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1a50>
100793784:     	mov	x25, x0
100793788:     	bl	0x100793ac0 <_CHECK_IF_TRUE>
10079378c:     	mov	x26, x0
100793790:     	ldr	x8, [x25]
100793794:     	subs	x8, x8, #0x1
100793798:     	str	x8, [x25]
10079379c:     	b.ne	0x1007937b0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1a44>
1007937a0:     	ldr	x8, [x25, #0x8]
1007937a4:     	ldr	x8, [x8, #0x30]
1007937a8:     	mov	x0, x25
1007937ac:     	blr	x8
1007937b0:     	cbz	w26, 0x1007937f4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1a88>
1007937b4:     	cmn	w26, #0x1
1007937b8:     	b.ne	0x100793934 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1bc8>
1007937bc:     	ldr	q0, [x20, #0x60]
1007937c0:     	str	q0, [sp, #0xb0]
1007937c4:     	ldr	x8, [x20, #0x70]
1007937c8:     	str	x8, [sp, #0xc0]
1007937cc:     	stp	xzr, xzr, [x20, #0x68]
1007937d0:     	str	xzr, [x20, #0x60]
1007937d4:     	mov	w25, #0x1c              ; =28
1007937d8:     	b	0x100793824 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1ab8>
1007937dc:     	str	xzr, [sp, #0x38]
1007937e0:     	b	0x100793598 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x182c>
1007937e4:     	mov	w1, #0x20               ; =32
1007937e8:     	ldr	x8, [sp, #0xc0]
1007937ec:     	cbnz	x8, 0x10079345c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x16f0>
1007937f0:     	b	0x1007934b0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1744>
1007937f4:     	add	x1, sp, #0xb0
1007937f8:     	mov	x0, x20
1007937fc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100793800:     	tbz	w0, #0x0, 0x100793ab0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1d44>
100793804:     	mov	w25, #0x0               ; =0
100793808:     	ldr	x8, [sp, #0xc0]
10079380c:     	cbz	x8, 0x100793824 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1ab8>
100793810:     	ldr	x9, [x8, #0x18]
100793814:     	cmp	x9, x21
100793818:     	b.ne	0x100793824 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1ab8>
10079381c:     	ldr	w8, [x8, #0x24]
100793820:     	str	w8, [x21, #0x28]
100793824:     	ldr	q0, [sp, #0xb0]
100793828:     	stur	q0, [x29, #-0x80]
10079382c:     	ldr	x8, [sp, #0xc0]
100793830:     	stur	x8, [x29, #-0x70]
100793834:     	stp	xzr, xzr, [sp, #0xb8]
100793838:     	str	xzr, [sp, #0xb0]
10079383c:     	ldr	x0, [x20, #0x140]
100793840:     	ldr	x8, [sp, #0x30]
100793844:     	str	x8, [x20, #0x140]
100793848:     	cbz	x0, 0x100793868 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1afc>
10079384c:     	ldr	x8, [x0]
100793850:     	subs	x8, x8, #0x1
100793854:     	str	x8, [x0]
100793858:     	b.ne	0x100793868 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1afc>
10079385c:     	ldr	x8, [x0, #0x8]
100793860:     	ldr	x8, [x8, #0x30]
100793864:     	blr	x8
100793868:     	ldur	q0, [x29, #-0x80]
10079386c:     	stur	q0, [x29, #-0xa0]
100793870:     	ldur	x8, [x29, #-0x70]
100793874:     	stur	x8, [x29, #-0x90]
100793878:     	stp	xzr, xzr, [sp, #0xb8]
10079387c:     	str	xzr, [sp, #0xb0]
100793880:     	ldr	w8, [sp, #0x2c]
100793884:     	cbz	w8, 0x10079389c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1b30>
100793888:     	ldur	q0, [x29, #-0x80]
10079388c:     	str	q0, [sp, #0xb0]
100793890:     	ldur	x8, [x29, #-0x70]
100793894:     	str	x8, [sp, #0xc0]
100793898:     	b	0x1007935b4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1848>
10079389c:     	mov	w8, #0x1c               ; =28
1007938a0:     	str	w8, [x21, #0x28]
1007938a4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007938a8:     	ldr	x2, [x8, #0x100]
1007938ac:     	mov	x0, x20
1007938b0:     	ldr	x1, [sp, #0x38]
1007938b4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1007938b8:     	cbz	x0, 0x10079399c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1c30>
1007938bc:     	ldr	x8, [x0]
1007938c0:     	subs	x8, x8, #0x1
1007938c4:     	str	x8, [x0]
1007938c8:     	b.ne	0x100793888 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1b1c>
1007938cc:     	ldr	x8, [x0, #0x8]
1007938d0:     	ldr	x8, [x8, #0x30]
1007938d4:     	blr	x8
1007938d8:     	b	0x100793888 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1b1c>
1007938dc:     	ldr	x8, [x26, #0x8]
1007938e0:     	ldr	x8, [x8, #0x30]
1007938e4:     	mov	x0, x26
1007938e8:     	blr	x8
1007938ec:     	mov	x26, #0x0               ; =0
1007938f0:     	b	0x1007926bc <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x950>
1007938f4:     	ldr	q0, [x20, #0x60]
1007938f8:     	str	q0, [sp, #0xb0]
1007938fc:     	ldr	x8, [x20, #0x70]
100793900:     	str	x8, [sp, #0xc0]
100793904:     	stp	xzr, xzr, [x20, #0x68]
100793908:     	str	xzr, [x20, #0x60]
10079390c:     	ldr	x8, [x26]
100793910:     	subs	x8, x8, #0x1
100793914:     	str	x8, [x26]
100793918:     	b.ne	0x100793698 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x192c>
10079391c:     	ldr	x8, [x26, #0x8]
100793920:     	ldr	x8, [x8, #0x30]
100793924:     	mov	x0, x26
100793928:     	blr	x8
10079392c:     	b	0x100793698 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x192c>
100793930:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100793934:     	ldr	x0, [x20, #0x140]
100793938:     	ldr	x8, [sp, #0x30]
10079393c:     	str	x8, [x20, #0x140]
100793940:     	cbz	x0, 0x100793960 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1bf4>
100793944:     	ldr	x8, [x0]
100793948:     	subs	x8, x8, #0x1
10079394c:     	str	x8, [x0]
100793950:     	b.ne	0x100793960 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1bf4>
100793954:     	ldr	x8, [x0, #0x8]
100793958:     	ldr	x8, [x8, #0x30]
10079395c:     	blr	x8
100793960:     	ldr	x8, [x24]
100793964:     	subs	x8, x8, #0x1
100793968:     	str	x8, [x24]
10079396c:     	b.eq	0x1007939c0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1c54>
100793970:     	ldr	x9, [sp, #0x40]
100793974:     	ldr	x8, [x9]
100793978:     	subs	x8, x8, #0x1
10079397c:     	str	x8, [x9]
100793980:     	b.eq	0x1007939e4 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1c78>
100793984:     	ldr	x9, [sp, #0x38]
100793988:     	ldr	x8, [x9]
10079398c:     	subs	x8, x8, #0x1
100793990:     	str	x8, [x9]
100793994:     	b.ne	0x10079237c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x610>
100793998:     	b	0x100793a08 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1c9c>
10079399c:     	ldr	q0, [x20, #0x60]
1007939a0:     	str	q0, [sp, #0xb0]
1007939a4:     	ldr	x8, [x20, #0x70]
1007939a8:     	str	x8, [sp, #0xc0]
1007939ac:     	stp	xzr, xzr, [x20, #0x68]
1007939b0:     	str	xzr, [x20, #0x60]
1007939b4:     	sub	x0, x29, #0xa0
1007939b8:     	bl	0x10079410c <_RELEASE_ERROR_OCCURRED_STATE>
1007939bc:     	b	0x1007935b0 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1844>
1007939c0:     	ldr	x8, [x24, #0x8]
1007939c4:     	ldr	x8, [x8, #0x30]
1007939c8:     	mov	x0, x24
1007939cc:     	blr	x8
1007939d0:     	ldr	x9, [sp, #0x40]
1007939d4:     	ldr	x8, [x9]
1007939d8:     	subs	x8, x8, #0x1
1007939dc:     	str	x8, [x9]
1007939e0:     	b.ne	0x100793984 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1c18>
1007939e4:     	ldr	x0, [sp, #0x40]
1007939e8:     	ldr	x8, [x0, #0x8]
1007939ec:     	ldr	x8, [x8, #0x30]
1007939f0:     	blr	x8
1007939f4:     	ldr	x9, [sp, #0x38]
1007939f8:     	ldr	x8, [x9]
1007939fc:     	subs	x8, x8, #0x1
100793a00:     	str	x8, [x9]
100793a04:     	b.ne	0x10079237c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x610>
100793a08:     	ldr	x0, [sp, #0x38]
100793a0c:     	ldr	x8, [x0, #0x8]
100793a10:     	ldr	x8, [x8, #0x30]
100793a14:     	blr	x8
100793a18:     	b	0x10079237c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x610>
100793a1c:     	ldr	q0, [x20, #0x60]
100793a20:     	str	q0, [sp, #0xb0]
100793a24:     	ldr	x8, [x20, #0x70]
100793a28:     	str	x8, [sp, #0xc0]
100793a2c:     	stp	xzr, xzr, [x20, #0x68]
100793a30:     	str	xzr, [x20, #0x60]
100793a34:     	ldr	x8, [x26]
100793a38:     	subs	x8, x8, #0x1
100793a3c:     	str	x8, [x26]
100793a40:     	b.ne	0x100793aa8 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1d3c>
100793a44:     	ldr	x8, [x26, #0x8]
100793a48:     	ldr	x8, [x8, #0x30]
100793a4c:     	mov	x0, x26
100793a50:     	blr	x8
100793a54:     	b	0x100793aa8 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1d3c>
100793a58:     	ldr	x0, [sp, #0x30]
100793a5c:     	ldr	x8, [x0, #0x8]
100793a60:     	ldr	x8, [x8, #0x30]
100793a64:     	blr	x8
100793a68:     	ldr	x8, [x26]
100793a6c:     	subs	x8, x8, #0x1
100793a70:     	str	x8, [x26]
100793a74:     	b.ne	0x100792c64 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xef8>
100793a78:     	ldr	x8, [x26, #0x8]
100793a7c:     	ldr	x8, [x8, #0x30]
100793a80:     	mov	x0, x26
100793a84:     	blr	x8
100793a88:     	ldr	w8, [sp, #0x2c]
100793a8c:     	tbnz	w8, #0x0, 0x100792c6c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0xf00>
100793a90:     	ldr	q0, [x20, #0x60]
100793a94:     	str	q0, [sp, #0xb0]
100793a98:     	ldr	x8, [x20, #0x70]
100793a9c:     	str	x8, [sp, #0xc0]
100793aa0:     	stp	xzr, xzr, [x20, #0x68]
100793aa4:     	str	xzr, [x20, #0x60]
100793aa8:     	mov	w1, #0x1e               ; =30
100793aac:     	b	0x10079369c <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1930>
100793ab0:     	mov	w25, #0x1c              ; =28
100793ab4:     	ldr	x8, [sp, #0xc0]
100793ab8:     	cbnz	x8, 0x100793810 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1aa4>
100793abc:     	b	0x100793824 <_impl_backend$services$canvas_mcp_route_service$$$function__2__start+0x1ab8>

0000000100794354 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post>:
100794354:     	stp	x28, x27, [sp, #-0x60]!
100794358:     	stp	x26, x25, [sp, #0x10]
10079435c:     	stp	x24, x23, [sp, #0x20]
100794360:     	stp	x22, x21, [sp, #0x30]
100794364:     	stp	x20, x19, [sp, #0x40]
100794368:     	stp	x29, x30, [sp, #0x50]
10079436c:     	add	x29, sp, #0x50
100794370:     	sub	sp, sp, #0x210
100794374:     	mov	x22, x0
100794378:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079437c:     	ldr	x8, [x8, #0x10]
100794380:     	ldr	x8, [x8]
100794384:     	stur	x8, [x29, #-0x60]
100794388:     	ldp	x21, x26, [x2]
10079438c:     	ldr	x8, [x2, #0x10]
100794390:     	str	x8, [sp, #0x98]
100794394:     	stp	xzr, xzr, [x29, #-0xe0]
100794398:     	stur	xzr, [x29, #-0xd0]
10079439c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007943a0:     	ldr	x28, [x8, #0x68]
1007943a4:     	cbz	x28, 0x1007943e4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x90>
1007943a8:     	ldr	x8, [x28]
1007943ac:     	cmp	x8, #0x2
1007943b0:     	b.lt	0x1007943c0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x6c>
1007943b4:     	sub	x8, x8, #0x1
1007943b8:     	str	x8, [x28]
1007943bc:     	b	0x1007943e4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x90>
1007943c0:     	ldr	x9, [x28, #0x10]
1007943c4:     	cbz	x9, 0x10079440c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xb8>
1007943c8:     	subs	x8, x8, #0x1
1007943cc:     	str	x8, [x28]
1007943d0:     	b.ne	0x1007943e4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x90>
1007943d4:     	ldr	x8, [x28, #0x8]
1007943d8:     	ldr	x8, [x8, #0x30]
1007943dc:     	mov	x0, x28
1007943e0:     	blr	x8
1007943e4:     	adrp	x20, 0x102602000 <__MergedGlobals.79>
1007943e8:     	add	x20, x20, #0x30
1007943ec:     	ldr	x1, [x20]
1007943f0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007943f4:     	ldr	x2, [x8, #0xa60]
1007943f8:     	mov	x0, x22
1007943fc:     	mov	w3, #0x48               ; =72
100794400:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100794404:     	mov	x28, x0
100794408:     	str	x0, [x20, #0x38]
10079440c:     	str	x21, [sp, #0x88]
100794410:     	ldr	x9, [x22, #0x38]
100794414:     	add	x10, x28, #0x58
100794418:     	ldr	x8, [x9, #0x8]
10079441c:     	str	x8, [x28, #0x88]
100794420:     	str	x10, [x9, #0x8]
100794424:     	cbz	x8, 0x100794470 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x11c>
100794428:     	ldrb	w9, [x8, #0x45]
10079442c:     	cmp	w9, #0x1
100794430:     	b.eq	0x100794450 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xfc>
100794434:     	ldr	x9, [x8, #0x38]
100794438:     	ldr	x10, [x8, #0x20]
10079443c:     	ldrsw	x11, [x10, #0xa8]
100794440:     	add	x10, x10, x11, lsl #1
100794444:     	add	x10, x10, #0xb8
100794448:     	cmp	x9, x10
10079444c:     	b.lo	0x100794470 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x11c>
100794450:     	ldr	x9, [x28, #0x80]
100794454:     	cbz	x9, 0x100794470 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x11c>
100794458:     	ldr	x8, [x8, #0x28]
10079445c:     	str	x8, [x9, #0x10]
100794460:     	cbz	x8, 0x100794470 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x11c>
100794464:     	ldr	x9, [x8]
100794468:     	add	x9, x9, #0x1
10079446c:     	str	x9, [x8]
100794470:     	str	wzr, [x28, #0x40]
100794474:     	ldr	x8, [x28]
100794478:     	add	x8, x8, #0x1
10079447c:     	str	x8, [x28]
100794480:     	adrp	x27, 0x1025d1000 <_global_constants+0x88>
100794484:     	ldr	x0, [x27, #0xa68]
100794488:     	ldr	x20, [x0, #0x20]
10079448c:     	ldrb	w8, [x20, #0xa]
100794490:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100794494:     	ldr	x25, [x25, #0x170]
100794498:     	str	x26, [sp, #0x78]
10079449c:     	cbz	w8, 0x100794bbc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x868>
1007944a0:     	ldr	w8, [x20, #0xc]
1007944a4:     	cbz	w8, 0x1007944c8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x174>
1007944a8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007944ac:     	ldr	w10, [x9, #0xa0c]
1007944b0:     	cmp	w8, w10
1007944b4:     	b.ne	0x1007944ec <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x198>
1007944b8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007944bc:     	ldr	x0, [x8, #0x70]
1007944c0:     	tbz	x0, #0x3f, 0x100794510 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1bc>
1007944c4:     	b	0x100794bfc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8a8>
1007944c8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007944cc:     	ldr	w8, [x9, #0x9fc]
1007944d0:     	add	w10, w8, #0x1
1007944d4:     	str	w10, [x9, #0x9fc]
1007944d8:     	str	w8, [x20, #0xc]
1007944dc:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007944e0:     	ldr	w10, [x9, #0xa0c]
1007944e4:     	cmp	w8, w10
1007944e8:     	b.eq	0x1007944b8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x164>
1007944ec:     	str	w8, [x9, #0xa0c]
1007944f0:     	adrp	x21, 0x102602000 <__MergedGlobals.79>
1007944f4:     	add	x21, x21, #0x70
1007944f8:     	ldr	x1, [x21, #0xd0]
1007944fc:     	ldr	x2, [x1, #0x18]
100794500:     	mov	x0, x20
100794504:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100794508:     	str	x0, [x21]
10079450c:     	tbnz	x0, #0x3f, 0x100794bfc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8a8>
100794510:     	ldrb	w8, [x20, #0x9]
100794514:     	mov	w9, #0x1                ; =1
100794518:     	lsl	x8, x9, x8
10079451c:     	add	x8, x20, x8
100794520:     	add	x21, x8, #0x20
100794524:     	add	x8, x21, x0, lsl #4
100794528:     	ldr	x1, [x8, #0x8]
10079452c:     	cbz	x1, 0x100794bd0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x87c>
100794530:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100794534:     	ldr	x2, [x8, #0x148]
100794538:     	mov	x0, x22
10079453c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100794540:     	cbz	x0, 0x100794a64 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x710>
100794544:     	mov	x21, x0
100794548:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079454c:     	ldr	x2, [x8, #0x150]
100794550:     	mov	x0, x22
100794554:     	mov	x1, x26
100794558:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079455c:     	cbz	x0, 0x100794640 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2ec>
100794560:     	mov	x24, x0
100794564:     	adrp	x23, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100794568:     	add	x23, x23, #0xf78
10079456c:     	ldr	x8, [x0, #0x8]
100794570:     	ldr	x9, [x8, #0x70]
100794574:     	cbz	x9, 0x1007945ac <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x258>
100794578:     	ldr	x9, [x9, #0x8]
10079457c:     	cbz	x9, 0x1007945ac <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x258>
100794580:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100794584:     	ldr	x10, [x10, #0x230]
100794588:     	cmp	x8, x10
10079458c:     	b.eq	0x100794718 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x3c4>
100794590:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100794594:     	ldr	x10, [x10, #0x2c0]
100794598:     	cmp	x8, x10
10079459c:     	b.eq	0x10079474c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x3f8>
1007945a0:     	ldr	x1, [x23, #0x10]
1007945a4:     	mov	x0, x24
1007945a8:     	b	0x1007945c4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x270>
1007945ac:     	ldr	x9, [x8, #0x68]
1007945b0:     	cbz	x9, 0x10079467c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x328>
1007945b4:     	ldr	x9, [x9, #0x18]
1007945b8:     	cbz	x9, 0x10079467c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x328>
1007945bc:     	mov	x0, x24
1007945c0:     	mov	x1, #0x0                ; =0
1007945c4:     	blr	x9
1007945c8:     	mov	x25, x0
1007945cc:     	ldr	x8, [x24]
1007945d0:     	subs	x8, x8, #0x1
1007945d4:     	str	x8, [x24]
1007945d8:     	b.ne	0x1007947b8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x464>
1007945dc:     	ldr	x8, [x24, #0x8]
1007945e0:     	ldr	x8, [x8, #0x30]
1007945e4:     	mov	x0, x24
1007945e8:     	blr	x8
1007945ec:     	cbnz	x25, 0x1007947bc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x468>
1007945f0:     	ldr	q0, [x22, #0x60]
1007945f4:     	stur	q0, [x29, #-0xe0]
1007945f8:     	ldr	x8, [x22, #0x70]
1007945fc:     	stur	x8, [x29, #-0xd0]
100794600:     	stp	xzr, xzr, [x22, #0x68]
100794604:     	str	xzr, [x22, #0x60]
100794608:     	ldr	x8, [x21]
10079460c:     	subs	x8, x8, #0x1
100794610:     	str	x8, [x21]
100794614:     	b.ne	0x100794628 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2d4>
100794618:     	ldr	x8, [x21, #0x8]
10079461c:     	ldr	x8, [x8, #0x30]
100794620:     	mov	x0, x21
100794624:     	blr	x8
100794628:     	str	xzr, [sp, #0x80]
10079462c:     	mov	x24, #0x0               ; =0
100794630:     	str	xzr, [sp, #0x90]
100794634:     	mov	x19, #0x0               ; =0
100794638:     	mov	x27, #0x0               ; =0
10079463c:     	b	0x100794894 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x540>
100794640:     	ldr	q0, [x22, #0x60]
100794644:     	stur	q0, [x29, #-0xe0]
100794648:     	ldr	x8, [x22, #0x70]
10079464c:     	stur	x8, [x29, #-0xd0]
100794650:     	stp	xzr, xzr, [x22, #0x68]
100794654:     	str	xzr, [x22, #0x60]
100794658:     	ldr	x8, [x21]
10079465c:     	subs	x8, x8, #0x1
100794660:     	str	x8, [x21]
100794664:     	b.ne	0x100794c10 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8bc>
100794668:     	ldr	x8, [x21, #0x8]
10079466c:     	ldr	x8, [x8, #0x30]
100794670:     	mov	x0, x21
100794674:     	blr	x8
100794678:     	b	0x100794c10 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8bc>
10079467c:     	ldrb	w8, [x8, #0xab]
100794680:     	tbnz	w8, #0x7, 0x1007946ac <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x358>
100794684:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100794688:     	add	x0, x0, #0xa31
10079468c:     	mov	x1, x24
100794690:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100794694:     	mov	x25, #0x0               ; =0
100794698:     	ldr	x8, [x24]
10079469c:     	subs	x8, x8, #0x1
1007946a0:     	str	x8, [x24]
1007946a4:     	b.ne	0x1007947b8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x464>
1007946a8:     	b	0x1007945dc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x288>
1007946ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007946b0:     	ldr	x8, [x8, #0x2b8]
1007946b4:     	cmp	x24, x8
1007946b8:     	b.eq	0x100794778 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x424>
1007946bc:     	ldr	x2, [x23, #0x310]
1007946c0:     	mov	x0, x22
1007946c4:     	mov	x1, x24
1007946c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007946cc:     	cbz	x0, 0x1007949f4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x6a0>
1007946d0:     	mov	x26, x0
1007946d4:     	mov	x0, #0x0                ; =0
1007946d8:     	bl	0x102592a90 <dyld_stub_binder+0x102592a90>
1007946dc:     	mov	x20, x0
1007946e0:     	mov	x0, x22
1007946e4:     	mov	x1, x26
1007946e8:     	mov	x2, x20
1007946ec:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007946f0:     	mov	x25, x0
1007946f4:     	ldr	x8, [x26]
1007946f8:     	subs	x8, x8, #0x1
1007946fc:     	str	x8, [x26]
100794700:     	b.ne	0x100794798 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x444>
100794704:     	ldr	x8, [x26, #0x8]
100794708:     	ldr	x8, [x8, #0x30]
10079470c:     	mov	x0, x26
100794710:     	blr	x8
100794714:     	b	0x100794798 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x444>
100794718:     	ldr	x8, [x24, #0x10]
10079471c:     	cmp	x8, #0x0
100794720:     	b.le	0x100794910 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x5bc>
100794724:     	ldr	x8, [x24, #0x18]
100794728:     	ldr	x25, [x8]
10079472c:     	ldr	x8, [x25]
100794730:     	add	x8, x8, #0x1
100794734:     	str	x8, [x25]
100794738:     	ldr	x8, [x24]
10079473c:     	subs	x8, x8, #0x1
100794740:     	str	x8, [x24]
100794744:     	b.ne	0x1007947b8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x464>
100794748:     	b	0x1007945dc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x288>
10079474c:     	ldr	x8, [x10, #0x68]
100794750:     	ldr	x8, [x8, #0x18]
100794754:     	mov	x0, x24
100794758:     	mov	x1, #0x0                ; =0
10079475c:     	blr	x8
100794760:     	mov	x25, x0
100794764:     	ldr	x8, [x24]
100794768:     	subs	x8, x8, #0x1
10079476c:     	str	x8, [x24]
100794770:     	b.ne	0x1007947b8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x464>
100794774:     	b	0x1007945dc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x288>
100794778:     	mov	x0, #0x0                ; =0
10079477c:     	bl	0x102592a90 <dyld_stub_binder+0x102592a90>
100794780:     	mov	x20, x0
100794784:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100794788:     	ldr	x0, [x0, #0x2b8]
10079478c:     	mov	x1, x20
100794790:     	bl	0x102592f64 <dyld_stub_binder+0x102592f64>
100794794:     	mov	x25, x0
100794798:     	ldr	x8, [x20]
10079479c:     	subs	x8, x8, #0x1
1007947a0:     	str	x8, [x20]
1007947a4:     	b.eq	0x1007949b4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x660>
1007947a8:     	ldr	x8, [x24]
1007947ac:     	subs	x8, x8, #0x1
1007947b0:     	str	x8, [x24]
1007947b4:     	b.eq	0x1007945dc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x288>
1007947b8:     	cbz	x25, 0x1007945f0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x29c>
1007947bc:     	mov	w8, #0x2b               ; =43
1007947c0:     	str	w8, [x28, #0x28]
1007947c4:     	mov	x0, x22
1007947c8:     	mov	x1, x21
1007947cc:     	mov	x2, x25
1007947d0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007947d4:     	mov	x20, x0
1007947d8:     	ldr	x8, [x21]
1007947dc:     	subs	x8, x8, #0x1
1007947e0:     	str	x8, [x21]
1007947e4:     	b.eq	0x100794834 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x4e0>
1007947e8:     	ldr	x8, [x25]
1007947ec:     	subs	x8, x8, #0x1
1007947f0:     	str	x8, [x25]
1007947f4:     	b.eq	0x100794854 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x500>
1007947f8:     	cbz	x20, 0x100794868 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x514>
1007947fc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100794800:     	ldr	x2, [x8, #0x158]
100794804:     	mov	x0, x22
100794808:     	mov	x1, x20
10079480c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100794810:     	mov	x21, x0
100794814:     	ldr	x8, [x20]
100794818:     	subs	x8, x8, #0x1
10079481c:     	str	x8, [x20]
100794820:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100794824:     	ldr	x25, [x25, #0x170]
100794828:     	b.eq	0x1007948a4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x550>
10079482c:     	cbnz	x21, 0x1007948b8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x564>
100794830:     	b	0x100794a64 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x710>
100794834:     	ldr	x8, [x21, #0x8]
100794838:     	ldr	x8, [x8, #0x30]
10079483c:     	mov	x0, x21
100794840:     	blr	x8
100794844:     	ldr	x8, [x25]
100794848:     	subs	x8, x8, #0x1
10079484c:     	str	x8, [x25]
100794850:     	b.ne	0x1007947f8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x4a4>
100794854:     	ldr	x8, [x25, #0x8]
100794858:     	ldr	x8, [x8, #0x30]
10079485c:     	mov	x0, x25
100794860:     	blr	x8
100794864:     	cbnz	x20, 0x1007947fc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x4a8>
100794868:     	str	xzr, [sp, #0x80]
10079486c:     	mov	x24, #0x0               ; =0
100794870:     	str	xzr, [sp, #0x90]
100794874:     	mov	x19, #0x0               ; =0
100794878:     	mov	x27, #0x0               ; =0
10079487c:     	ldr	q0, [x22, #0x60]
100794880:     	stur	q0, [x29, #-0xe0]
100794884:     	ldr	x8, [x22, #0x70]
100794888:     	stur	x8, [x29, #-0xd0]
10079488c:     	stp	xzr, xzr, [x22, #0x68]
100794890:     	str	xzr, [x22, #0x60]
100794894:     	mov	w21, #0x2b              ; =43
100794898:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079489c:     	ldr	x25, [x25, #0x170]
1007948a0:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
1007948a4:     	ldr	x8, [x20, #0x8]
1007948a8:     	ldr	x8, [x8, #0x30]
1007948ac:     	mov	x0, x20
1007948b0:     	blr	x8
1007948b4:     	cbz	x21, 0x100794a64 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x710>
1007948b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007948bc:     	ldr	x8, [x8, #0x3a0]
1007948c0:     	cmp	x21, x8
1007948c4:     	b.eq	0x100794a34 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x6e0>
1007948c8:     	mov	w20, #0x0               ; =0
1007948cc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007948d0:     	ldr	x8, [x8, #0x380]
1007948d4:     	cmp	x21, x8
1007948d8:     	b.eq	0x100794a38 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x6e4>
1007948dc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007948e0:     	ldr	x8, [x8, #0x388]
1007948e4:     	cmp	x21, x8
1007948e8:     	b.eq	0x100794a38 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x6e4>
1007948ec:     	ldr	x8, [x21, #0x8]
1007948f0:     	ldr	x9, [x8, #0x60]
1007948f4:     	cbz	x9, 0x1007949d8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x684>
1007948f8:     	ldr	x9, [x9, #0x48]
1007948fc:     	cbz	x9, 0x1007949d8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x684>
100794900:     	mov	x0, x21
100794904:     	blr	x9
100794908:     	sxtw	x0, w0
10079490c:     	b	0x100794a2c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x6d8>
100794910:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100794914:     	ldr	x8, [x8, #0x120]
100794918:     	ldr	x26, [x8]
10079491c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100794920:     	add	x0, x0, #0xa52
100794924:     	bl	0x102592ea4 <dyld_stub_binder+0x102592ea4>
100794928:     	mov	x8, x0
10079492c:     	ldp	x0, x25, [x22, #0x60]
100794930:     	ldr	x20, [x22, #0x70]
100794934:     	str	x26, [x22, #0x60]
100794938:     	ldr	x9, [x26]
10079493c:     	add	x9, x9, #0x1
100794940:     	str	x9, [x26]
100794944:     	stp	x8, xzr, [x22, #0x68]
100794948:     	cbz	x0, 0x100794968 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x614>
10079494c:     	ldr	x8, [x0]
100794950:     	subs	x8, x8, #0x1
100794954:     	str	x8, [x0]
100794958:     	b.ne	0x100794968 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x614>
10079495c:     	ldr	x8, [x0, #0x8]
100794960:     	ldr	x8, [x8, #0x30]
100794964:     	blr	x8
100794968:     	cbz	x25, 0x10079498c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x638>
10079496c:     	ldr	x8, [x25]
100794970:     	subs	x8, x8, #0x1
100794974:     	str	x8, [x25]
100794978:     	b.ne	0x10079498c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x638>
10079497c:     	ldr	x8, [x25, #0x8]
100794980:     	ldr	x8, [x8, #0x30]
100794984:     	mov	x0, x25
100794988:     	blr	x8
10079498c:     	cbz	x20, 0x100794694 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x340>
100794990:     	ldr	x8, [x20]
100794994:     	subs	x8, x8, #0x1
100794998:     	str	x8, [x20]
10079499c:     	b.ne	0x100794694 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x340>
1007949a0:     	ldr	x8, [x20, #0x8]
1007949a4:     	ldr	x8, [x8, #0x30]
1007949a8:     	mov	x0, x20
1007949ac:     	blr	x8
1007949b0:     	b	0x100794694 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x340>
1007949b4:     	ldr	x8, [x20, #0x8]
1007949b8:     	ldr	x8, [x8, #0x30]
1007949bc:     	mov	x0, x20
1007949c0:     	blr	x8
1007949c4:     	ldr	x8, [x24]
1007949c8:     	subs	x8, x8, #0x1
1007949cc:     	str	x8, [x24]
1007949d0:     	b.ne	0x1007947b8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x464>
1007949d4:     	b	0x1007945dc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x288>
1007949d8:     	ldr	x9, [x8, #0x70]
1007949dc:     	cbz	x9, 0x100794a14 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x6c0>
1007949e0:     	ldr	x9, [x9]
1007949e4:     	cbz	x9, 0x100794a14 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x6c0>
1007949e8:     	mov	x0, x21
1007949ec:     	blr	x9
1007949f0:     	b	0x100794a2c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x6d8>
1007949f4:     	ldr	x2, [x24, #0x18]
1007949f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007949fc:     	ldr	x8, [x8, #0x1c0]
100794a00:     	ldr	x0, [x8]
100794a04:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100794a08:     	add	x1, x1, #0xa12
100794a0c:     	bl	0x10240f270 <_SET_CURRENT_EXCEPTION_TYPE0_FORMAT1>
100794a10:     	b	0x100794694 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x340>
100794a14:     	ldr	x8, [x8, #0x68]
100794a18:     	cbz	x8, 0x100794a34 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x6e0>
100794a1c:     	ldr	x8, [x8]
100794a20:     	cbz	x8, 0x100794a34 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x6e0>
100794a24:     	mov	x0, x21
100794a28:     	blr	x8
100794a2c:     	cmp	x0, #0x0
100794a30:     	b.le	0x100794ba4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x850>
100794a34:     	mov	w20, #0x1               ; =1
100794a38:     	ldr	x8, [x21]
100794a3c:     	subs	x8, x8, #0x1
100794a40:     	str	x8, [x21]
100794a44:     	b.ne	0x100794a58 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x704>
100794a48:     	ldr	x8, [x21, #0x8]
100794a4c:     	ldr	x8, [x8, #0x30]
100794a50:     	mov	x0, x21
100794a54:     	blr	x8
100794a58:     	cbz	w20, 0x100794a94 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x740>
100794a5c:     	cmn	w20, #0x1
100794a60:     	b.ne	0x100794ad8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x784>
100794a64:     	str	xzr, [sp, #0x80]
100794a68:     	mov	x24, #0x0               ; =0
100794a6c:     	str	xzr, [sp, #0x90]
100794a70:     	mov	x19, #0x0               ; =0
100794a74:     	mov	x27, #0x0               ; =0
100794a78:     	ldr	q0, [x22, #0x60]
100794a7c:     	stur	q0, [x29, #-0xe0]
100794a80:     	ldr	x8, [x22, #0x70]
100794a84:     	stur	x8, [x29, #-0xd0]
100794a88:     	stp	xzr, xzr, [x22, #0x68]
100794a8c:     	str	xzr, [x22, #0x60]
100794a90:     	b	0x100794c24 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d0>
100794a94:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100794a98:     	ldr	x2, [x8, #0x160]
100794a9c:     	mov	w21, #0x2c              ; =44
100794aa0:     	str	w21, [x28, #0x28]
100794aa4:     	ldr	x1, [x25]
100794aa8:     	mov	x0, x22
100794aac:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100794ab0:     	stur	x0, [x29, #-0xe0]
100794ab4:     	sub	x1, x29, #0xe0
100794ab8:     	mov	x0, x22
100794abc:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100794ac0:     	str	xzr, [sp, #0x80]
100794ac4:     	mov	x24, #0x0               ; =0
100794ac8:     	str	xzr, [sp, #0x90]
100794acc:     	mov	x19, #0x0               ; =0
100794ad0:     	mov	x27, #0x0               ; =0
100794ad4:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
100794ad8:     	mov	x0, x22
100794adc:     	ldr	x1, [sp, #0x98]
100794ae0:     	bl	0x10256fa2c <_BUILTIN_LEN>
100794ae4:     	cbz	x0, 0x1007956f4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x13a0>
100794ae8:     	mov	x21, x0
100794aec:     	ldr	x0, [x27, #0xa68]
100794af0:     	ldr	x20, [x0, #0x20]
100794af4:     	ldrb	w8, [x20, #0xa]
100794af8:     	cbz	w8, 0x100795638 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x12e4>
100794afc:     	ldr	w8, [x20, #0xc]
100794b00:     	cbnz	w8, 0x100794b18 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x7c4>
100794b04:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100794b08:     	ldr	w8, [x9, #0x9fc]
100794b0c:     	add	w10, w8, #0x1
100794b10:     	str	w10, [x9, #0x9fc]
100794b14:     	str	w8, [x20, #0xc]
100794b18:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100794b1c:     	ldr	w10, [x9, #0xa10]
100794b20:     	cmp	w8, w10
100794b24:     	b.ne	0x100794b34 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x7e0>
100794b28:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100794b2c:     	ldr	x0, [x8, #0x78]
100794b30:     	b	0x100794b54 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x800>
100794b34:     	str	w8, [x9, #0xa10]
100794b38:     	adrp	x24, 0x102602000 <__MergedGlobals.79>
100794b3c:     	add	x24, x24, #0x78
100794b40:     	ldr	x1, [x24, #0xf0]
100794b44:     	ldr	x2, [x1, #0x18]
100794b48:     	mov	x0, x20
100794b4c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100794b50:     	str	x0, [x24]
100794b54:     	tbnz	x0, #0x3f, 0x10079564c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x12f8>
100794b58:     	ldrb	w8, [x20, #0x9]
100794b5c:     	mov	w9, #0x1                ; =1
100794b60:     	lsl	x8, x9, x8
100794b64:     	add	x8, x20, x8
100794b68:     	add	x24, x8, #0x20
100794b6c:     	add	x8, x24, x0, lsl #4
100794b70:     	ldr	x1, [x8, #0x8]
100794b74:     	cbnz	x1, 0x1007956b0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x135c>
100794b78:     	adrp	x25, 0x102602000 <__MergedGlobals.79>
100794b7c:     	add	x25, x25, #0x78
100794b80:     	ldr	x1, [x25, #0xf0]
100794b84:     	ldr	x2, [x1, #0x18]
100794b88:     	mov	x0, x20
100794b8c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100794b90:     	str	x0, [x25]
100794b94:     	tbnz	x0, #0x3f, 0x10079564c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x12f8>
100794b98:     	add	x8, x24, x0, lsl #4
100794b9c:     	ldr	x1, [x8, #0x8]
100794ba0:     	b	0x100795648 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x12f4>
100794ba4:     	csetm	w20, ne
100794ba8:     	ldr	x8, [x21]
100794bac:     	subs	x8, x8, #0x1
100794bb0:     	str	x8, [x21]
100794bb4:     	b.ne	0x100794a58 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x704>
100794bb8:     	b	0x100794a48 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x6f4>
100794bbc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100794bc0:     	ldr	x1, [x8, #0x140]
100794bc4:     	bl	0x1007910c0 <_GET_STRING_DICT_VALUE>
100794bc8:     	mov	x1, x0
100794bcc:     	b	0x100794bf8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8a4>
100794bd0:     	adrp	x24, 0x102602000 <__MergedGlobals.79>
100794bd4:     	add	x24, x24, #0x70
100794bd8:     	ldr	x1, [x24, #0xd0]
100794bdc:     	ldr	x2, [x1, #0x18]
100794be0:     	mov	x0, x20
100794be4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100794be8:     	str	x0, [x24]
100794bec:     	tbnz	x0, #0x3f, 0x100794bfc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8a8>
100794bf0:     	add	x8, x21, x0, lsl #4
100794bf4:     	ldr	x1, [x8, #0x8]
100794bf8:     	cbnz	x1, 0x100794530 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1dc>
100794bfc:     	sub	x1, x29, #0xe0
100794c00:     	sub	x2, x29, #0xc0
100794c04:     	mov	x0, x22
100794c08:     	bl	0x10249c8a4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post.cold.1>
100794c0c:     	tbz	w0, #0x0, 0x100795620 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x12cc>
100794c10:     	str	xzr, [sp, #0x80]
100794c14:     	mov	x24, #0x0               ; =0
100794c18:     	str	xzr, [sp, #0x90]
100794c1c:     	mov	x19, #0x0               ; =0
100794c20:     	mov	x27, #0x0               ; =0
100794c24:     	mov	w21, #0x2b              ; =43
100794c28:     	ldur	q0, [x29, #-0xe0]
100794c2c:     	str	q0, [sp, #0x100]
100794c30:     	ldur	x8, [x29, #-0xd0]
100794c34:     	str	x8, [sp, #0x110]
100794c38:     	stp	xzr, xzr, [x29, #-0xd8]
100794c3c:     	stur	xzr, [x29, #-0xe0]
100794c40:     	ldr	x26, [x22, #0x140]
100794c44:     	cbz	x26, 0x100794c54 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x900>
100794c48:     	ldr	x8, [x26]
100794c4c:     	add	x8, x8, #0x1
100794c50:     	str	x8, [x26]
100794c54:     	ldr	x20, [sp, #0x110]
100794c58:     	cbz	x20, 0x100794c88 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x934>
100794c5c:     	cbz	w21, 0x100794cc8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x974>
100794c60:     	mov	x0, x28
100794c64:     	mov	x1, x21
100794c68:     	bl	0x102443930 <_MAKE_TRACEBACK>
100794c6c:     	str	x20, [x0, #0x10]
100794c70:     	ldr	x8, [x20]
100794c74:     	add	x8, x8, #0x1
100794c78:     	str	x8, [x20]
100794c7c:     	ldr	x8, [sp, #0x110]
100794c80:     	cbnz	x8, 0x100794c9c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x948>
100794c84:     	b	0x100794cc4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x970>
100794c88:     	mov	x0, x28
100794c8c:     	mov	x1, x21
100794c90:     	bl	0x102443930 <_MAKE_TRACEBACK>
100794c94:     	ldr	x8, [sp, #0x110]
100794c98:     	cbz	x8, 0x100794cc4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x970>
100794c9c:     	ldr	x9, [x8]
100794ca0:     	subs	x9, x9, #0x1
100794ca4:     	str	x9, [x8]
100794ca8:     	b.ne	0x100794cc4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x970>
100794cac:     	ldr	x9, [x8, #0x8]
100794cb0:     	ldr	x9, [x9, #0x30]
100794cb4:     	mov	x20, x0
100794cb8:     	mov	x0, x8
100794cbc:     	blr	x9
100794cc0:     	mov	x0, x20
100794cc4:     	str	x0, [sp, #0x110]
100794cc8:     	add	x1, sp, #0x100
100794ccc:     	mov	x0, x22
100794cd0:     	bl	0x100793e98 <_PUBLISH_CURRENT_EXCEPTION>
100794cd4:     	ldr	x8, [x22, #0x140]
100794cd8:     	ldr	x1, [x8, #0x8]
100794cdc:     	ldr	x2, [x25]
100794ce0:     	mov	x0, x22
100794ce4:     	bl	0x100793fd8 <_EXCEPTION_MATCH_BOOL>
100794ce8:     	ldr	x20, [x22, #0x140]
100794cec:     	cbz	w0, 0x100794dc8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xa74>
100794cf0:     	mov	x23, x24
100794cf4:     	stp	x28, x19, [sp, #0x68]
100794cf8:     	ldr	x28, [sp, #0x98]
100794cfc:     	mov	x19, x27
100794d00:     	ldr	x8, [x20]
100794d04:     	add	x8, x8, #0x1
100794d08:     	str	x8, [x20]
100794d0c:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
100794d10:     	add	x27, x27, #0x210
100794d14:     	ldr	x24, [x27]
100794d18:     	ldr	x25, [x27, #0x20]
100794d1c:     	mov	w0, #0x3                ; =3
100794d20:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100794d24:     	mov	x21, x0
100794d28:     	mov	x1, x24
100794d2c:     	mov	x2, x25
100794d30:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100794d34:     	ldp	x1, x2, [x27, #0x28]
100794d38:     	mov	x0, x21
100794d3c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100794d40:     	ldr	x25, [x27, #0x38]
100794d44:     	mov	x0, x20
100794d48:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100794d4c:     	cbz	x0, 0x100794e0c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xab8>
100794d50:     	mov	x24, x0
100794d54:     	mov	x0, x21
100794d58:     	mov	x1, x25
100794d5c:     	mov	x2, x24
100794d60:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100794d64:     	ldr	x8, [x24]
100794d68:     	subs	x8, x8, #0x1
100794d6c:     	str	x8, [x24]
100794d70:     	ldr	x25, [sp, #0x88]
100794d74:     	b.eq	0x100795308 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xfb4>
100794d78:     	ldr	x8, [x20]
100794d7c:     	subs	x8, x8, #0x1
100794d80:     	str	x8, [x20]
100794d84:     	mov	x27, x19
100794d88:     	b.eq	0x10079532c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xfd8>
100794d8c:     	ldr	x19, [sp, #0x70]
100794d90:     	mov	x24, x23
100794d94:     	ldr	x0, [x22, #0x140]
100794d98:     	str	x26, [x22, #0x140]
100794d9c:     	cbz	x0, 0x100794f34 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xbe0>
100794da0:     	ldr	x8, [x0]
100794da4:     	subs	x8, x8, #0x1
100794da8:     	str	x8, [x0]
100794dac:     	ldr	x23, [sp, #0x78]
100794db0:     	ldr	x26, [sp, #0x90]
100794db4:     	b.ne	0x100794f3c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xbe8>
100794db8:     	ldr	x8, [x0, #0x8]
100794dbc:     	ldr	x8, [x8, #0x30]
100794dc0:     	blr	x8
100794dc4:     	b	0x100794f3c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xbe8>
100794dc8:     	ldr	x1, [x20, #0x8]
100794dcc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100794dd0:     	ldr	x2, [x8, #0x250]
100794dd4:     	mov	x0, x22
100794dd8:     	bl	0x100793fd8 <_EXCEPTION_MATCH_BOOL>
100794ddc:     	cbz	w0, 0x100795424 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x10d0>
100794de0:     	cmn	w0, #0x1
100794de4:     	b.ne	0x100795464 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1110>
100794de8:     	ldr	q0, [x22, #0x60]
100794dec:     	stur	q0, [x29, #-0xe0]
100794df0:     	ldr	x8, [x22, #0x70]
100794df4:     	stur	x8, [x29, #-0xd0]
100794df8:     	stp	xzr, xzr, [x22, #0x68]
100794dfc:     	str	xzr, [x22, #0x60]
100794e00:     	mov	w1, #0x49               ; =73
100794e04:     	ldr	x25, [sp, #0x88]
100794e08:     	b	0x100794ea0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xb4c>
100794e0c:     	ldr	q0, [x22, #0x60]
100794e10:     	stur	q0, [x29, #-0xe0]
100794e14:     	ldr	x8, [x22, #0x70]
100794e18:     	stur	x8, [x29, #-0xd0]
100794e1c:     	stp	xzr, xzr, [x22, #0x68]
100794e20:     	str	xzr, [x22, #0x60]
100794e24:     	ldr	x8, [x21]
100794e28:     	subs	x8, x8, #0x1
100794e2c:     	str	x8, [x21]
100794e30:     	ldr	x25, [sp, #0x88]
100794e34:     	b.ne	0x100794e48 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xaf4>
100794e38:     	ldr	x8, [x21, #0x8]
100794e3c:     	ldr	x8, [x8, #0x30]
100794e40:     	mov	x0, x21
100794e44:     	blr	x8
100794e48:     	ldur	q0, [x29, #-0xe0]
100794e4c:     	str	q0, [sp, #0xe0]
100794e50:     	ldur	x8, [x29, #-0xd0]
100794e54:     	str	x8, [sp, #0xf0]
100794e58:     	stp	xzr, xzr, [x29, #-0xd8]
100794e5c:     	stur	xzr, [x29, #-0xe0]
100794e60:     	ldr	x8, [x20]
100794e64:     	subs	x8, x8, #0x1
100794e68:     	str	x8, [x20]
100794e6c:     	mov	x27, x19
100794e70:     	mov	x24, x23
100794e74:     	b.ne	0x100794e88 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xb34>
100794e78:     	ldr	x8, [x20, #0x8]
100794e7c:     	ldr	x8, [x8, #0x30]
100794e80:     	mov	x0, x20
100794e84:     	blr	x8
100794e88:     	ldr	q0, [sp, #0xe0]
100794e8c:     	stur	q0, [x29, #-0xe0]
100794e90:     	ldr	x8, [sp, #0xf0]
100794e94:     	stur	x8, [x29, #-0xd0]
100794e98:     	mov	w1, #0x48               ; =72
100794e9c:     	ldp	x28, x19, [sp, #0x68]
100794ea0:     	ldur	q0, [x29, #-0xe0]
100794ea4:     	str	q0, [sp, #0xc0]
100794ea8:     	ldur	x8, [x29, #-0xd0]
100794eac:     	str	x8, [sp, #0xd0]
100794eb0:     	stp	xzr, xzr, [x29, #-0xd8]
100794eb4:     	stur	xzr, [x29, #-0xe0]
100794eb8:     	ldr	x0, [x22, #0x140]
100794ebc:     	str	x26, [x22, #0x140]
100794ec0:     	cbz	x0, 0x100794ee8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xb94>
100794ec4:     	ldr	x8, [x0]
100794ec8:     	subs	x8, x8, #0x1
100794ecc:     	str	x8, [x0]
100794ed0:     	b.ne	0x100794ee8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xb94>
100794ed4:     	ldr	x8, [x0, #0x8]
100794ed8:     	ldr	x8, [x8, #0x30]
100794edc:     	mov	x20, x1
100794ee0:     	blr	x8
100794ee4:     	mov	x1, x20
100794ee8:     	ldr	q0, [sp, #0xc0]
100794eec:     	stur	q0, [x29, #-0xe0]
100794ef0:     	ldr	x20, [sp, #0xd0]
100794ef4:     	stur	x20, [x29, #-0xd0]
100794ef8:     	ldp	x21, x26, [sp, #0x78]
100794efc:     	ldr	x23, [sp, #0x90]
100794f00:     	cbz	x20, 0x100795050 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xcfc>
100794f04:     	ldr	x8, [x20, #0x18]
100794f08:     	cmp	x8, x28
100794f0c:     	b.eq	0x10079508c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xd38>
100794f10:     	mov	x0, x28
100794f14:     	bl	0x102443930 <_MAKE_TRACEBACK>
100794f18:     	str	x20, [x0, #0x10]
100794f1c:     	ldr	x8, [x20]
100794f20:     	add	x8, x8, #0x1
100794f24:     	str	x8, [x20]
100794f28:     	ldur	x8, [x29, #-0xd0]
100794f2c:     	cbnz	x8, 0x100795060 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xd0c>
100794f30:     	b	0x100795088 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xd34>
100794f34:     	ldr	x23, [sp, #0x78]
100794f38:     	ldr	x26, [sp, #0x90]
100794f3c:     	ldr	x8, [x22, #0x38]
100794f40:     	ldr	x9, [x8, #0x8]
100794f44:     	ldp	x20, x9, [x9, #0x28]
100794f48:     	str	x9, [x8, #0x8]
100794f4c:     	mov	w8, #-0x1               ; =-1
100794f50:     	str	w8, [x20, #0x40]
100794f54:     	ldr	x0, [x20, #0x10]
100794f58:     	cbz	x0, 0x100794f70 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xc1c>
100794f5c:     	str	xzr, [x20, #0x10]
100794f60:     	ldr	x8, [x0]
100794f64:     	subs	x8, x8, #0x1
100794f68:     	str	x8, [x0]
100794f6c:     	b.eq	0x100795340 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xfec>
100794f70:     	ldr	x8, [x20]
100794f74:     	subs	x8, x8, #0x1
100794f78:     	str	x8, [x20]
100794f7c:     	b.ne	0x100794f90 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xc3c>
100794f80:     	ldr	x8, [x20, #0x8]
100794f84:     	ldr	x8, [x8, #0x30]
100794f88:     	mov	x0, x20
100794f8c:     	blr	x8
100794f90:     	str	xzr, [x20, #0x88]
100794f94:     	cbz	x27, 0x100794fb8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xc64>
100794f98:     	ldr	x8, [x27]
100794f9c:     	subs	x8, x8, #0x1
100794fa0:     	str	x8, [x27]
100794fa4:     	b.ne	0x100794fb8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xc64>
100794fa8:     	ldr	x8, [x27, #0x8]
100794fac:     	ldr	x8, [x8, #0x30]
100794fb0:     	mov	x0, x27
100794fb4:     	blr	x8
100794fb8:     	cbz	x19, 0x100794fdc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xc88>
100794fbc:     	ldr	x8, [x19]
100794fc0:     	subs	x8, x8, #0x1
100794fc4:     	str	x8, [x19]
100794fc8:     	b.ne	0x100794fdc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xc88>
100794fcc:     	ldr	x8, [x19, #0x8]
100794fd0:     	ldr	x8, [x8, #0x30]
100794fd4:     	mov	x0, x19
100794fd8:     	blr	x8
100794fdc:     	cbz	x26, 0x100795000 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xcac>
100794fe0:     	ldr	x8, [x26]
100794fe4:     	subs	x8, x8, #0x1
100794fe8:     	str	x8, [x26]
100794fec:     	b.ne	0x100795000 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xcac>
100794ff0:     	ldr	x8, [x26, #0x8]
100794ff4:     	ldr	x8, [x8, #0x30]
100794ff8:     	mov	x0, x26
100794ffc:     	blr	x8
100795000:     	cbz	x24, 0x100795014 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xcc0>
100795004:     	ldr	x8, [x24]
100795008:     	subs	x8, x8, #0x1
10079500c:     	str	x8, [x24]
100795010:     	b.eq	0x100795360 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x100c>
100795014:     	ldr	x0, [sp, #0x80]
100795018:     	cbz	x0, 0x10079502c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xcd8>
10079501c:     	ldr	x8, [x0]
100795020:     	subs	x8, x8, #0x1
100795024:     	str	x8, [x0]
100795028:     	b.eq	0x10079537c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1028>
10079502c:     	ldr	x8, [x25]
100795030:     	subs	x8, x8, #0x1
100795034:     	str	x8, [x25]
100795038:     	b.eq	0x100795398 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1044>
10079503c:     	ldr	x8, [x23]
100795040:     	subs	x8, x8, #0x1
100795044:     	str	x8, [x23]
100795048:     	b.ne	0x1007953c8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1074>
10079504c:     	b	0x1007953b8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1064>
100795050:     	mov	x0, x28
100795054:     	bl	0x102443930 <_MAKE_TRACEBACK>
100795058:     	ldur	x8, [x29, #-0xd0]
10079505c:     	cbz	x8, 0x100795088 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xd34>
100795060:     	ldr	x9, [x8]
100795064:     	subs	x9, x9, #0x1
100795068:     	str	x9, [x8]
10079506c:     	b.ne	0x100795088 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xd34>
100795070:     	ldr	x9, [x8, #0x8]
100795074:     	ldr	x9, [x9, #0x30]
100795078:     	mov	x20, x0
10079507c:     	mov	x0, x8
100795080:     	blr	x9
100795084:     	mov	x0, x20
100795088:     	stur	x0, [x29, #-0xd0]
10079508c:     	stp	x26, xzr, [sp, #0x38]
100795090:     	stp	x23, x24, [sp, #0x28]
100795094:     	stp	x27, x19, [sp, #0x18]
100795098:     	ldr	x8, [sp, #0x98]
10079509c:     	stp	x21, x8, [sp, #0x8]
1007950a0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007950a4:     	add	x1, x1, #0xba9
1007950a8:     	str	x25, [sp]
1007950ac:     	mov	x0, x28
1007950b0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007950b4:     	adrp	x20, 0x102602000 <__MergedGlobals.79>
1007950b8:     	ldr	x0, [x20, #0x68]
1007950bc:     	cmp	x28, x0
1007950c0:     	b.ne	0x1007950e4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xd90>
1007950c4:     	ldr	x8, [x0]
1007950c8:     	subs	x8, x8, #0x1
1007950cc:     	str	x8, [x0]
1007950d0:     	b.ne	0x1007950e0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xd8c>
1007950d4:     	ldr	x8, [x0, #0x8]
1007950d8:     	ldr	x8, [x8, #0x30]
1007950dc:     	blr	x8
1007950e0:     	str	xzr, [x20, #0x68]
1007950e4:     	ldr	x8, [x22, #0x38]
1007950e8:     	ldr	x9, [x8, #0x8]
1007950ec:     	ldp	x20, x9, [x9, #0x28]
1007950f0:     	str	x9, [x8, #0x8]
1007950f4:     	mov	w8, #-0x1               ; =-1
1007950f8:     	str	w8, [x20, #0x40]
1007950fc:     	ldr	x0, [x20, #0x10]
100795100:     	cbz	x0, 0x100795118 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xdc4>
100795104:     	str	xzr, [x20, #0x10]
100795108:     	ldr	x8, [x0]
10079510c:     	subs	x8, x8, #0x1
100795110:     	str	x8, [x0]
100795114:     	b.eq	0x100795530 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x11dc>
100795118:     	ldr	x8, [x20]
10079511c:     	subs	x8, x8, #0x1
100795120:     	str	x8, [x20]
100795124:     	ldr	x28, [sp, #0x98]
100795128:     	b.ne	0x10079513c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xde8>
10079512c:     	ldr	x8, [x20, #0x8]
100795130:     	ldr	x8, [x8, #0x30]
100795134:     	mov	x0, x20
100795138:     	blr	x8
10079513c:     	str	xzr, [x20, #0x88]
100795140:     	ldur	q0, [x29, #-0xe0]
100795144:     	str	q0, [sp, #0xa0]
100795148:     	ldur	x8, [x29, #-0xd0]
10079514c:     	str	x8, [sp, #0xb0]
100795150:     	stp	xzr, xzr, [x29, #-0xe0]
100795154:     	stur	xzr, [x29, #-0xd0]
100795158:     	cbz	x27, 0x10079517c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xe28>
10079515c:     	ldr	x8, [x27]
100795160:     	subs	x8, x8, #0x1
100795164:     	str	x8, [x27]
100795168:     	b.ne	0x10079517c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xe28>
10079516c:     	ldr	x8, [x27, #0x8]
100795170:     	ldr	x8, [x8, #0x30]
100795174:     	mov	x0, x27
100795178:     	blr	x8
10079517c:     	cbz	x19, 0x1007951a0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xe4c>
100795180:     	ldr	x8, [x19]
100795184:     	subs	x8, x8, #0x1
100795188:     	str	x8, [x19]
10079518c:     	b.ne	0x1007951a0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xe4c>
100795190:     	ldr	x8, [x19, #0x8]
100795194:     	ldr	x8, [x8, #0x30]
100795198:     	mov	x0, x19
10079519c:     	blr	x8
1007951a0:     	cbz	x23, 0x1007951c4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xe70>
1007951a4:     	ldr	x8, [x23]
1007951a8:     	subs	x8, x8, #0x1
1007951ac:     	str	x8, [x23]
1007951b0:     	b.ne	0x1007951c4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xe70>
1007951b4:     	ldr	x8, [x23, #0x8]
1007951b8:     	ldr	x8, [x8, #0x30]
1007951bc:     	mov	x0, x23
1007951c0:     	blr	x8
1007951c4:     	cbz	x24, 0x1007951e8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xe94>
1007951c8:     	ldr	x8, [x24]
1007951cc:     	subs	x8, x8, #0x1
1007951d0:     	str	x8, [x24]
1007951d4:     	b.ne	0x1007951e8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xe94>
1007951d8:     	ldr	x8, [x24, #0x8]
1007951dc:     	ldr	x8, [x8, #0x30]
1007951e0:     	mov	x0, x24
1007951e4:     	blr	x8
1007951e8:     	cbz	x26, 0x10079520c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xeb8>
1007951ec:     	ldr	x8, [x26]
1007951f0:     	subs	x8, x8, #0x1
1007951f4:     	str	x8, [x26]
1007951f8:     	b.ne	0x10079520c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xeb8>
1007951fc:     	ldr	x8, [x26, #0x8]
100795200:     	ldr	x8, [x8, #0x30]
100795204:     	mov	x0, x26
100795208:     	blr	x8
10079520c:     	ldr	q0, [sp, #0xa0]
100795210:     	stur	q0, [x29, #-0xe0]
100795214:     	ldr	x8, [sp, #0xb0]
100795218:     	stur	x8, [x29, #-0xd0]
10079521c:     	ldr	x8, [x25]
100795220:     	subs	x8, x8, #0x1
100795224:     	str	x8, [x25]
100795228:     	b.eq	0x1007952b4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xf60>
10079522c:     	ldr	x8, [x21]
100795230:     	subs	x8, x8, #0x1
100795234:     	str	x8, [x21]
100795238:     	b.eq	0x1007952d4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xf80>
10079523c:     	ldr	x8, [x28]
100795240:     	subs	x8, x8, #0x1
100795244:     	str	x8, [x28]
100795248:     	b.eq	0x1007952f4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xfa0>
10079524c:     	ldur	x8, [x29, #-0xd0]
100795250:     	ldp	x0, x20, [x22, #0x60]
100795254:     	ldr	x28, [x22, #0x70]
100795258:     	ldur	q0, [x29, #-0xe0]
10079525c:     	str	q0, [x22, #0x60]
100795260:     	str	x8, [x22, #0x70]
100795264:     	cbz	x0, 0x100795284 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xf30>
100795268:     	ldr	x8, [x0]
10079526c:     	subs	x8, x8, #0x1
100795270:     	str	x8, [x0]
100795274:     	b.ne	0x100795284 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xf30>
100795278:     	ldr	x8, [x0, #0x8]
10079527c:     	ldr	x8, [x8, #0x30]
100795280:     	blr	x8
100795284:     	cbz	x20, 0x1007952a8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xf54>
100795288:     	ldr	x8, [x20]
10079528c:     	subs	x8, x8, #0x1
100795290:     	str	x8, [x20]
100795294:     	b.ne	0x1007952a8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xf54>
100795298:     	ldr	x8, [x20, #0x8]
10079529c:     	ldr	x8, [x8, #0x30]
1007952a0:     	mov	x0, x20
1007952a4:     	blr	x8
1007952a8:     	mov	x21, #0x0               ; =0
1007952ac:     	cbnz	x28, 0x1007953c8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1074>
1007952b0:     	b	0x1007953e8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1094>
1007952b4:     	ldr	x8, [x25, #0x8]
1007952b8:     	ldr	x8, [x8, #0x30]
1007952bc:     	mov	x0, x25
1007952c0:     	blr	x8
1007952c4:     	ldr	x8, [x21]
1007952c8:     	subs	x8, x8, #0x1
1007952cc:     	str	x8, [x21]
1007952d0:     	b.ne	0x10079523c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xee8>
1007952d4:     	ldr	x8, [x21, #0x8]
1007952d8:     	ldr	x8, [x8, #0x30]
1007952dc:     	mov	x0, x21
1007952e0:     	blr	x8
1007952e4:     	ldr	x8, [x28]
1007952e8:     	subs	x8, x8, #0x1
1007952ec:     	str	x8, [x28]
1007952f0:     	b.ne	0x10079524c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xef8>
1007952f4:     	ldr	x8, [x28, #0x8]
1007952f8:     	ldr	x8, [x8, #0x30]
1007952fc:     	mov	x0, x28
100795300:     	blr	x8
100795304:     	b	0x10079524c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xef8>
100795308:     	ldr	x8, [x24, #0x8]
10079530c:     	ldr	x8, [x8, #0x30]
100795310:     	mov	x0, x24
100795314:     	blr	x8
100795318:     	ldr	x8, [x20]
10079531c:     	subs	x8, x8, #0x1
100795320:     	str	x8, [x20]
100795324:     	mov	x27, x19
100795328:     	b.ne	0x100794d8c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xa38>
10079532c:     	ldr	x8, [x20, #0x8]
100795330:     	ldr	x8, [x8, #0x30]
100795334:     	mov	x0, x20
100795338:     	blr	x8
10079533c:     	b	0x100794d8c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xa38>
100795340:     	ldr	x8, [x0, #0x8]
100795344:     	ldr	x8, [x8, #0x30]
100795348:     	blr	x8
10079534c:     	ldr	x8, [x20]
100795350:     	subs	x8, x8, #0x1
100795354:     	str	x8, [x20]
100795358:     	b.ne	0x100794f90 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xc3c>
10079535c:     	b	0x100794f80 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xc2c>
100795360:     	ldr	x8, [x24, #0x8]
100795364:     	ldr	x8, [x8, #0x30]
100795368:     	mov	x0, x24
10079536c:     	blr	x8
100795370:     	ldr	x0, [sp, #0x80]
100795374:     	cbnz	x0, 0x10079501c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xcc8>
100795378:     	b	0x10079502c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xcd8>
10079537c:     	ldr	x8, [x0, #0x8]
100795380:     	ldr	x8, [x8, #0x30]
100795384:     	blr	x8
100795388:     	ldr	x8, [x25]
10079538c:     	subs	x8, x8, #0x1
100795390:     	str	x8, [x25]
100795394:     	b.ne	0x10079503c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xce8>
100795398:     	ldr	x8, [x25, #0x8]
10079539c:     	ldr	x8, [x8, #0x30]
1007953a0:     	mov	x0, x25
1007953a4:     	blr	x8
1007953a8:     	ldr	x8, [x23]
1007953ac:     	subs	x8, x8, #0x1
1007953b0:     	str	x8, [x23]
1007953b4:     	b.ne	0x1007953c8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1074>
1007953b8:     	ldr	x8, [x23, #0x8]
1007953bc:     	ldr	x8, [x8, #0x30]
1007953c0:     	mov	x0, x23
1007953c4:     	blr	x8
1007953c8:     	ldr	x8, [x28]
1007953cc:     	subs	x8, x8, #0x1
1007953d0:     	str	x8, [x28]
1007953d4:     	b.ne	0x1007953e8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1094>
1007953d8:     	ldr	x8, [x28, #0x8]
1007953dc:     	ldr	x8, [x8, #0x30]
1007953e0:     	mov	x0, x28
1007953e4:     	blr	x8
1007953e8:     	ldur	x8, [x29, #-0x60]
1007953ec:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007953f0:     	ldr	x9, [x9, #0x10]
1007953f4:     	ldr	x9, [x9]
1007953f8:     	cmp	x9, x8
1007953fc:     	b.ne	0x100796494 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2140>
100795400:     	mov	x0, x21
100795404:     	add	sp, sp, #0x210
100795408:     	ldp	x29, x30, [sp, #0x50]
10079540c:     	ldp	x20, x19, [sp, #0x40]
100795410:     	ldp	x22, x21, [sp, #0x30]
100795414:     	ldp	x24, x23, [sp, #0x20]
100795418:     	ldp	x26, x25, [sp, #0x10]
10079541c:     	ldp	x28, x27, [sp], #0x60
100795420:     	ret
100795424:     	ldr	x8, [x22, #0x140]
100795428:     	ldr	x1, [x8, #0x8]
10079542c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100795430:     	ldr	x8, [x8, #0x160]
100795434:     	ldr	x2, [x8]
100795438:     	mov	x0, x22
10079543c:     	bl	0x100793fd8 <_EXCEPTION_MATCH_BOOL>
100795440:     	ldr	x25, [sp, #0x88]
100795444:     	cbz	w0, 0x100795554 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1200>
100795448:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079544c:     	ldr	x1, [x8, #0x260]
100795450:     	mov	x0, x22
100795454:     	bl	0x10240e0dc <_DICT_COPY>
100795458:     	mov	x21, x0
10079545c:     	ldr	x28, [sp, #0x98]
100795460:     	b	0x100794d94 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xa40>
100795464:     	stp	x24, x19, [sp, #0x68]
100795468:     	ldr	x23, [sp, #0x98]
10079546c:     	mov	x19, x27
100795470:     	ldr	x20, [x22, #0x140]
100795474:     	ldr	x8, [x20]
100795478:     	add	x8, x8, #0x1
10079547c:     	str	x8, [x20]
100795480:     	adrp	x27, 0x102602000 <__MergedGlobals.79>
100795484:     	add	x27, x27, #0x210
100795488:     	ldr	x24, [x27]
10079548c:     	ldr	x25, [x27, #0x20]
100795490:     	mov	w0, #0x3                ; =3
100795494:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100795498:     	mov	x21, x0
10079549c:     	mov	x1, x24
1007954a0:     	mov	x2, x25
1007954a4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007954a8:     	ldr	x1, [x27, #0x28]
1007954ac:     	ldr	x2, [x27, #0x48]
1007954b0:     	mov	x0, x21
1007954b4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007954b8:     	ldr	x25, [x27, #0x38]
1007954bc:     	mov	x0, x20
1007954c0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007954c4:     	cbz	x0, 0x100795588 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1234>
1007954c8:     	mov	x24, x0
1007954cc:     	mov	x0, x21
1007954d0:     	mov	x1, x25
1007954d4:     	mov	x2, x24
1007954d8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007954dc:     	ldr	x8, [x24]
1007954e0:     	subs	x8, x8, #0x1
1007954e4:     	str	x8, [x24]
1007954e8:     	b.ne	0x1007954fc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x11a8>
1007954ec:     	ldr	x8, [x24, #0x8]
1007954f0:     	ldr	x8, [x8, #0x30]
1007954f4:     	mov	x0, x24
1007954f8:     	blr	x8
1007954fc:     	ldr	x8, [x20]
100795500:     	subs	x8, x8, #0x1
100795504:     	str	x8, [x20]
100795508:     	ldr	x25, [sp, #0x88]
10079550c:     	mov	x27, x19
100795510:     	b.ne	0x100795524 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x11d0>
100795514:     	ldr	x8, [x20, #0x8]
100795518:     	ldr	x8, [x8, #0x30]
10079551c:     	mov	x0, x20
100795520:     	blr	x8
100795524:     	mov	x28, x23
100795528:     	ldp	x24, x19, [sp, #0x68]
10079552c:     	b	0x100794d94 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xa40>
100795530:     	ldr	x8, [x0, #0x8]
100795534:     	ldr	x8, [x8, #0x30]
100795538:     	blr	x8
10079553c:     	ldr	x8, [x20]
100795540:     	subs	x8, x8, #0x1
100795544:     	str	x8, [x20]
100795548:     	ldr	x28, [sp, #0x98]
10079554c:     	b.ne	0x10079513c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xde8>
100795550:     	b	0x10079512c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xdd8>
100795554:     	sub	x1, x29, #0xe0
100795558:     	mov	x0, x22
10079555c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100795560:     	tbz	w0, #0x0, 0x100795628 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x12d4>
100795564:     	mov	w1, #0x0                ; =0
100795568:     	ldur	x8, [x29, #-0xd0]
10079556c:     	cbz	x8, 0x100794ea0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xb4c>
100795570:     	ldr	x9, [x8, #0x18]
100795574:     	cmp	x9, x28
100795578:     	b.ne	0x100794ea0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xb4c>
10079557c:     	ldr	w8, [x8, #0x24]
100795580:     	str	w8, [x28, #0x28]
100795584:     	b	0x100794ea0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xb4c>
100795588:     	ldr	q0, [x22, #0x60]
10079558c:     	stur	q0, [x29, #-0xe0]
100795590:     	ldr	x8, [x22, #0x70]
100795594:     	stur	x8, [x29, #-0xd0]
100795598:     	stp	xzr, xzr, [x22, #0x68]
10079559c:     	str	xzr, [x22, #0x60]
1007955a0:     	ldr	x8, [x21]
1007955a4:     	subs	x8, x8, #0x1
1007955a8:     	str	x8, [x21]
1007955ac:     	b.ne	0x1007955c0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x126c>
1007955b0:     	ldr	x8, [x21, #0x8]
1007955b4:     	ldr	x8, [x8, #0x30]
1007955b8:     	mov	x0, x21
1007955bc:     	blr	x8
1007955c0:     	ldur	q0, [x29, #-0xe0]
1007955c4:     	str	q0, [sp, #0xe0]
1007955c8:     	ldur	x8, [x29, #-0xd0]
1007955cc:     	str	x8, [sp, #0xf0]
1007955d0:     	stp	xzr, xzr, [x29, #-0xd8]
1007955d4:     	stur	xzr, [x29, #-0xe0]
1007955d8:     	ldr	x8, [x20]
1007955dc:     	subs	x8, x8, #0x1
1007955e0:     	str	x8, [x20]
1007955e4:     	ldr	x25, [sp, #0x88]
1007955e8:     	mov	x27, x19
1007955ec:     	ldr	x24, [sp, #0x68]
1007955f0:     	b.ne	0x100795604 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x12b0>
1007955f4:     	ldr	x8, [x20, #0x8]
1007955f8:     	ldr	x8, [x8, #0x30]
1007955fc:     	mov	x0, x20
100795600:     	blr	x8
100795604:     	ldr	q0, [sp, #0xe0]
100795608:     	stur	q0, [x29, #-0xe0]
10079560c:     	ldr	x8, [sp, #0xf0]
100795610:     	stur	x8, [x29, #-0xd0]
100795614:     	mov	w1, #0x4a               ; =74
100795618:     	ldr	x19, [sp, #0x70]
10079561c:     	b	0x100794ea0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xb4c>
100795620:     	ldur	x1, [x29, #-0xc0]
100795624:     	b	0x100794530 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1dc>
100795628:     	mov	w1, #0x2a               ; =42
10079562c:     	ldur	x8, [x29, #-0xd0]
100795630:     	cbnz	x8, 0x100795570 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x121c>
100795634:     	b	0x100794ea0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xb4c>
100795638:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079563c:     	ldr	x1, [x8, #0x168]
100795640:     	bl	0x1007910c0 <_GET_STRING_DICT_VALUE>
100795644:     	mov	x1, x0
100795648:     	cbnz	x1, 0x1007956b0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x135c>
10079564c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100795650:     	add	x8, x8, #0x390
100795654:     	ldr	x20, [x8]
100795658:     	adrp	x25, 0x102602000 <__MergedGlobals.79>
10079565c:     	ldr	x24, [x25, #0x168]
100795660:     	ldr	x2, [x24, #0x18]
100795664:     	cmn	x2, #0x1
100795668:     	b.ne	0x100795684 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1330>
10079566c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100795670:     	ldr	x8, [x8, #0x2c0]
100795674:     	ldr	x8, [x8, #0x78]
100795678:     	mov	x0, x24
10079567c:     	blr	x8
100795680:     	mov	x2, x0
100795684:     	ldr	x8, [x20, #0x20]
100795688:     	ldrb	w8, [x8, #0xa]
10079568c:     	cbz	w8, 0x10079619c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1e48>
100795690:     	sub	x3, x29, #0xc0
100795694:     	mov	x0, x20
100795698:     	mov	x1, x24
10079569c:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1007956a0:     	ldur	x8, [x29, #-0xc0]
1007956a4:     	cbz	x8, 0x1007961b4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1e60>
1007956a8:     	ldr	x1, [x8]
1007956ac:     	cbz	x1, 0x1007961b4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1e60>
1007956b0:     	mov	x0, x21
1007956b4:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
1007956b8:     	mov	x20, x0
1007956bc:     	ldr	x8, [x21]
1007956c0:     	subs	x8, x8, #0x1
1007956c4:     	str	x8, [x21]
1007956c8:     	b.ne	0x1007956dc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1388>
1007956cc:     	ldr	x8, [x21, #0x8]
1007956d0:     	ldr	x8, [x8, #0x30]
1007956d4:     	mov	x0, x21
1007956d8:     	blr	x8
1007956dc:     	cmp	w20, #0x1
1007956e0:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007956e4:     	ldr	x25, [x25, #0x170]
1007956e8:     	b.eq	0x100795728 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x13d4>
1007956ec:     	cmn	w20, #0x1
1007956f0:     	b.ne	0x100795748 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x13f4>
1007956f4:     	str	xzr, [sp, #0x80]
1007956f8:     	mov	x24, #0x0               ; =0
1007956fc:     	str	xzr, [sp, #0x90]
100795700:     	mov	x19, #0x0               ; =0
100795704:     	mov	x27, #0x0               ; =0
100795708:     	ldr	q0, [x22, #0x60]
10079570c:     	stur	q0, [x29, #-0xe0]
100795710:     	ldr	x8, [x22, #0x70]
100795714:     	stur	x8, [x29, #-0xd0]
100795718:     	stp	xzr, xzr, [x22, #0x68]
10079571c:     	str	xzr, [x22, #0x60]
100795720:     	mov	w21, #0x2d              ; =45
100795724:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
100795728:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079572c:     	ldr	x2, [x8, #0x170]
100795730:     	mov	w21, #0x2e              ; =46
100795734:     	str	w21, [x28, #0x28]
100795738:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079573c:     	ldr	x8, [x8, #0x1e8]
100795740:     	ldr	x1, [x8]
100795744:     	b	0x100794aa8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x754>
100795748:     	ldr	x0, [x27, #0xa68]
10079574c:     	ldr	x20, [x0, #0x20]
100795750:     	ldrb	w8, [x20, #0xa]
100795754:     	cbz	w8, 0x100796208 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1eb4>
100795758:     	ldr	w8, [x20, #0xc]
10079575c:     	cbnz	w8, 0x100795774 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1420>
100795760:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100795764:     	ldr	w8, [x9, #0x9fc]
100795768:     	add	w10, w8, #0x1
10079576c:     	str	w10, [x9, #0x9fc]
100795770:     	str	w8, [x20, #0xc]
100795774:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100795778:     	ldr	w10, [x9, #0xa14]
10079577c:     	cmp	w8, w10
100795780:     	b.ne	0x100795790 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x143c>
100795784:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100795788:     	ldr	x0, [x8, #0x80]
10079578c:     	b	0x1007957b0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x145c>
100795790:     	str	w8, [x9, #0xa14]
100795794:     	adrp	x21, 0x102602000 <__MergedGlobals.79>
100795798:     	add	x21, x21, #0x80
10079579c:     	ldr	x1, [x21, #0xf8]
1007957a0:     	ldr	x2, [x1, #0x18]
1007957a4:     	mov	x0, x20
1007957a8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007957ac:     	str	x0, [x21]
1007957b0:     	tbnz	x0, #0x3f, 0x100796248 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1ef4>
1007957b4:     	ldrb	w8, [x20, #0x9]
1007957b8:     	mov	w9, #0x1                ; =1
1007957bc:     	lsl	x8, x9, x8
1007957c0:     	add	x8, x20, x8
1007957c4:     	add	x21, x8, #0x20
1007957c8:     	add	x8, x21, x0, lsl #4
1007957cc:     	ldr	x1, [x8, #0x8]
1007957d0:     	cbz	x1, 0x10079621c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1ec8>
1007957d4:     	mov	w8, #0x2f               ; =47
1007957d8:     	str	w8, [x28, #0x28]
1007957dc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007957e0:     	ldr	x2, [x8, #0x180]
1007957e4:     	mov	x0, x22
1007957e8:     	ldr	x3, [sp, #0x98]
1007957ec:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007957f0:     	mov	x27, x0
1007957f4:     	cbz	x0, 0x100795844 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x14f0>
1007957f8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007957fc:     	ldr	x1, [x1, #0x98]
100795800:     	mov	x0, x27
100795804:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100795808:     	cbz	w0, 0x100795874 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1520>
10079580c:     	cmn	w0, #0x1
100795810:     	b.ne	0x1007958bc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1568>
100795814:     	str	xzr, [sp, #0x80]
100795818:     	mov	x24, #0x0               ; =0
10079581c:     	str	xzr, [sp, #0x90]
100795820:     	mov	x19, #0x0               ; =0
100795824:     	ldr	q0, [x22, #0x60]
100795828:     	stur	q0, [x29, #-0xe0]
10079582c:     	ldr	x8, [x22, #0x70]
100795830:     	stur	x8, [x29, #-0xd0]
100795834:     	stp	xzr, xzr, [x22, #0x68]
100795838:     	str	xzr, [x22, #0x60]
10079583c:     	mov	w21, #0x30              ; =48
100795840:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
100795844:     	str	xzr, [sp, #0x80]
100795848:     	mov	x24, #0x0               ; =0
10079584c:     	str	xzr, [sp, #0x90]
100795850:     	mov	x19, #0x0               ; =0
100795854:     	ldr	q0, [x22, #0x60]
100795858:     	stur	q0, [x29, #-0xe0]
10079585c:     	ldr	x8, [x22, #0x70]
100795860:     	stur	x8, [x29, #-0xd0]
100795864:     	stp	xzr, xzr, [x22, #0x68]
100795868:     	str	xzr, [x22, #0x60]
10079586c:     	mov	w21, #0x2f              ; =47
100795870:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
100795874:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100795878:     	ldr	x2, [x8, #0x188]
10079587c:     	mov	w21, #0x31              ; =49
100795880:     	str	w21, [x28, #0x28]
100795884:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100795888:     	ldr	x8, [x8, #0x1e8]
10079588c:     	ldr	x1, [x8]
100795890:     	mov	x0, x22
100795894:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100795898:     	stur	x0, [x29, #-0xe0]
10079589c:     	sub	x1, x29, #0xe0
1007958a0:     	mov	x0, x22
1007958a4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007958a8:     	str	xzr, [sp, #0x80]
1007958ac:     	mov	x24, #0x0               ; =0
1007958b0:     	str	xzr, [sp, #0x90]
1007958b4:     	mov	x19, #0x0               ; =0
1007958b8:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
1007958bc:     	ldr	x2, [x23, #0x160]
1007958c0:     	mov	x0, x22
1007958c4:     	mov	x1, x27
1007958c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007958cc:     	cbz	x0, 0x100795adc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1788>
1007958d0:     	mov	x20, x0
1007958d4:     	mov	w8, #0x32               ; =50
1007958d8:     	str	w8, [x28, #0x28]
1007958dc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007958e0:     	ldr	x2, [x8, #0x190]
1007958e4:     	mov	x0, x22
1007958e8:     	mov	x1, x20
1007958ec:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007958f0:     	mov	x19, x0
1007958f4:     	ldr	x8, [x20]
1007958f8:     	subs	x8, x8, #0x1
1007958fc:     	str	x8, [x20]
100795900:     	b.ne	0x100795914 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x15c0>
100795904:     	ldr	x8, [x20, #0x8]
100795908:     	ldr	x8, [x8, #0x30]
10079590c:     	mov	x0, x20
100795910:     	blr	x8
100795914:     	cbz	x19, 0x100795b3c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x17e8>
100795918:     	ldr	x2, [x23, #0x160]
10079591c:     	mov	x0, x22
100795920:     	mov	x1, x27
100795924:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100795928:     	cbz	x0, 0x100795af0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x179c>
10079592c:     	mov	x21, x0
100795930:     	mov	w8, #0x33               ; =51
100795934:     	str	w8, [x28, #0x28]
100795938:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079593c:     	ldr	x2, [x8, #0x198]
100795940:     	mov	x0, x22
100795944:     	mov	x1, x21
100795948:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079594c:     	mov	x20, x0
100795950:     	ldr	x8, [x21]
100795954:     	subs	x8, x8, #0x1
100795958:     	str	x8, [x21]
10079595c:     	b.ne	0x100795970 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x161c>
100795960:     	ldr	x8, [x21, #0x8]
100795964:     	ldr	x8, [x8, #0x30]
100795968:     	mov	x0, x21
10079596c:     	blr	x8
100795970:     	cbz	x20, 0x100795af0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x179c>
100795974:     	mov	x0, x22
100795978:     	mov	w1, #0x2                ; =2
10079597c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100795980:     	mov	x21, x0
100795984:     	str	x20, [x0, #0x18]
100795988:     	ldr	x2, [x23, #0x160]
10079598c:     	mov	x0, x22
100795990:     	mov	x1, x27
100795994:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100795998:     	cbz	x0, 0x100795b68 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1814>
10079599c:     	mov	x20, x0
1007959a0:     	mov	w8, #0x33               ; =51
1007959a4:     	str	w8, [x28, #0x28]
1007959a8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007959ac:     	ldr	x2, [x8, #0x1a0]
1007959b0:     	mov	x0, x22
1007959b4:     	mov	x1, x20
1007959b8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007959bc:     	mov	x24, x0
1007959c0:     	ldr	x8, [x20]
1007959c4:     	subs	x8, x8, #0x1
1007959c8:     	str	x8, [x20]
1007959cc:     	b.ne	0x1007959e0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x168c>
1007959d0:     	ldr	x8, [x20, #0x8]
1007959d4:     	ldr	x8, [x8, #0x30]
1007959d8:     	mov	x0, x20
1007959dc:     	blr	x8
1007959e0:     	cbz	x24, 0x100795b68 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1814>
1007959e4:     	str	x19, [sp, #0x70]
1007959e8:     	ldr	x19, [sp, #0x98]
1007959ec:     	str	x24, [x21, #0x20]
1007959f0:     	mov	x0, x21
1007959f4:     	bl	0x1007972fc <_MAKE_ITERATOR_INFALLIBLE>
1007959f8:     	mov	x20, x0
1007959fc:     	ldr	x8, [x21]
100795a00:     	subs	x8, x8, #0x1
100795a04:     	str	x8, [x21]
100795a08:     	b.ne	0x100795a1c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x16c8>
100795a0c:     	ldr	x8, [x21, #0x8]
100795a10:     	ldr	x8, [x8, #0x30]
100795a14:     	mov	x0, x21
100795a18:     	blr	x8
100795a1c:     	sub	x1, x29, #0xe0
100795a20:     	mov	x26, x22
100795a24:     	mov	x0, x22
100795a28:     	mov	x2, x20
100795a2c:     	mov	w3, #0x0                ; =0
100795a30:     	bl	0x100793b80 <_UNPACK_NEXT>
100795a34:     	str	x0, [sp, #0x90]
100795a38:     	cbz	x0, 0x100795ba4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1850>
100795a3c:     	sub	x1, x29, #0xe0
100795a40:     	mov	x0, x26
100795a44:     	mov	x2, x20
100795a48:     	mov	w3, #0x1                ; =1
100795a4c:     	bl	0x100793b80 <_UNPACK_NEXT>
100795a50:     	mov	x24, x0
100795a54:     	cbz	x0, 0x100795ba8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1854>
100795a58:     	sub	x1, x29, #0xe0
100795a5c:     	mov	x0, x26
100795a60:     	mov	x2, x20
100795a64:     	bl	0x100793be8 <_UNPACK_ITERATOR_CHECK>
100795a68:     	tbz	w0, #0x0, 0x100795ba8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1854>
100795a6c:     	ldr	x8, [x20]
100795a70:     	subs	x8, x8, #0x1
100795a74:     	str	x8, [x20]
100795a78:     	b.eq	0x100795c4c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x18f8>
100795a7c:     	ldr	x8, [sp, #0x90]
100795a80:     	ldr	x8, [x8]
100795a84:     	cbz	x8, 0x100795c68 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1914>
100795a88:     	ldr	x8, [x24]
100795a8c:     	cbz	x8, 0x100795c80 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x192c>
100795a90:     	adrp	x21, 0x102602000 <__MergedGlobals.79>
100795a94:     	ldr	x1, [x21, #0x1a8]
100795a98:     	ldr	x0, [sp, #0x70]
100795a9c:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100795aa0:     	cmp	w0, #0x1
100795aa4:     	b.eq	0x100795ca8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1954>
100795aa8:     	cmn	w0, #0x1
100795aac:     	b.ne	0x100796150 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1dfc>
100795ab0:     	str	xzr, [sp, #0x80]
100795ab4:     	mov	x22, x26
100795ab8:     	ldr	q0, [x26, #0x60]
100795abc:     	stur	q0, [x29, #-0xe0]
100795ac0:     	ldr	x8, [x26, #0x70]
100795ac4:     	stur	x8, [x29, #-0xd0]
100795ac8:     	stp	xzr, xzr, [x26, #0x68]
100795acc:     	str	xzr, [x26, #0x60]
100795ad0:     	mov	w21, #0x34              ; =52
100795ad4:     	ldr	x19, [sp, #0x70]
100795ad8:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
100795adc:     	str	xzr, [sp, #0x80]
100795ae0:     	mov	x24, #0x0               ; =0
100795ae4:     	str	xzr, [sp, #0x90]
100795ae8:     	mov	x19, #0x0               ; =0
100795aec:     	b	0x100795b48 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x17f4>
100795af0:     	ldr	q0, [x22, #0x60]
100795af4:     	stur	q0, [x29, #-0xe0]
100795af8:     	ldr	x8, [x22, #0x70]
100795afc:     	stur	x8, [x29, #-0xd0]
100795b00:     	stp	xzr, xzr, [x22, #0x68]
100795b04:     	str	xzr, [x22, #0x60]
100795b08:     	ldur	q0, [x29, #-0xe0]
100795b0c:     	stur	q0, [x29, #-0x80]
100795b10:     	ldur	x8, [x29, #-0xd0]
100795b14:     	stur	x8, [x29, #-0x70]
100795b18:     	str	xzr, [sp, #0x80]
100795b1c:     	mov	x24, #0x0               ; =0
100795b20:     	str	xzr, [sp, #0x90]
100795b24:     	ldur	q0, [x29, #-0x80]
100795b28:     	stur	q0, [x29, #-0xe0]
100795b2c:     	ldur	x8, [x29, #-0x70]
100795b30:     	stur	x8, [x29, #-0xd0]
100795b34:     	mov	w21, #0x33              ; =51
100795b38:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
100795b3c:     	str	xzr, [sp, #0x80]
100795b40:     	mov	x24, #0x0               ; =0
100795b44:     	str	xzr, [sp, #0x90]
100795b48:     	ldr	q0, [x22, #0x60]
100795b4c:     	stur	q0, [x29, #-0xe0]
100795b50:     	ldr	x8, [x22, #0x70]
100795b54:     	stur	x8, [x29, #-0xd0]
100795b58:     	stp	xzr, xzr, [x22, #0x68]
100795b5c:     	str	xzr, [x22, #0x60]
100795b60:     	mov	w21, #0x32              ; =50
100795b64:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
100795b68:     	ldr	q0, [x22, #0x60]
100795b6c:     	stur	q0, [x29, #-0xe0]
100795b70:     	ldr	x8, [x22, #0x70]
100795b74:     	stur	x8, [x29, #-0xd0]
100795b78:     	stp	xzr, xzr, [x22, #0x68]
100795b7c:     	str	xzr, [x22, #0x60]
100795b80:     	ldr	x8, [x21]
100795b84:     	subs	x8, x8, #0x1
100795b88:     	str	x8, [x21]
100795b8c:     	b.ne	0x100795b08 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x17b4>
100795b90:     	ldr	x8, [x21, #0x8]
100795b94:     	ldr	x8, [x8, #0x30]
100795b98:     	mov	x0, x21
100795b9c:     	blr	x8
100795ba0:     	b	0x100795b08 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x17b4>
100795ba4:     	mov	x24, #0x0               ; =0
100795ba8:     	ldur	q0, [x29, #-0xe0]
100795bac:     	stur	q0, [x29, #-0xc0]
100795bb0:     	ldur	x8, [x29, #-0xd0]
100795bb4:     	stur	x8, [x29, #-0xb0]
100795bb8:     	stp	xzr, xzr, [x29, #-0xd8]
100795bbc:     	stur	xzr, [x29, #-0xe0]
100795bc0:     	ldr	x8, [x20]
100795bc4:     	subs	x8, x8, #0x1
100795bc8:     	str	x8, [x20]
100795bcc:     	b.ne	0x100795be0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x188c>
100795bd0:     	ldr	x8, [x20, #0x8]
100795bd4:     	ldr	x8, [x8, #0x30]
100795bd8:     	mov	x0, x20
100795bdc:     	blr	x8
100795be0:     	ldur	q0, [x29, #-0xc0]
100795be4:     	stur	q0, [x29, #-0x80]
100795be8:     	ldur	x8, [x29, #-0xb0]
100795bec:     	stur	x8, [x29, #-0x70]
100795bf0:     	stp	xzr, xzr, [x29, #-0xd8]
100795bf4:     	stur	xzr, [x29, #-0xe0]
100795bf8:     	ldr	x0, [sp, #0x90]
100795bfc:     	cbz	x0, 0x100795c1c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x18c8>
100795c00:     	ldr	x8, [x0]
100795c04:     	subs	x8, x8, #0x1
100795c08:     	str	x8, [x0]
100795c0c:     	b.ne	0x100795c1c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x18c8>
100795c10:     	ldr	x8, [x0, #0x8]
100795c14:     	ldr	x8, [x8, #0x30]
100795c18:     	blr	x8
100795c1c:     	ldr	x19, [sp, #0x70]
100795c20:     	mov	x22, x26
100795c24:     	cbz	x24, 0x100795b18 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x17c4>
100795c28:     	ldr	x8, [x24]
100795c2c:     	subs	x8, x8, #0x1
100795c30:     	str	x8, [x24]
100795c34:     	b.ne	0x100795b18 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x17c4>
100795c38:     	ldr	x8, [x24, #0x8]
100795c3c:     	ldr	x8, [x8, #0x30]
100795c40:     	mov	x0, x24
100795c44:     	blr	x8
100795c48:     	b	0x100795b18 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x17c4>
100795c4c:     	ldr	x8, [x20, #0x8]
100795c50:     	ldr	x8, [x8, #0x30]
100795c54:     	mov	x0, x20
100795c58:     	blr	x8
100795c5c:     	ldr	x8, [sp, #0x90]
100795c60:     	ldr	x8, [x8]
100795c64:     	cbnz	x8, 0x100795a88 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1734>
100795c68:     	ldr	x0, [sp, #0x90]
100795c6c:     	ldr	x8, [x0, #0x8]
100795c70:     	ldr	x8, [x8, #0x30]
100795c74:     	blr	x8
100795c78:     	ldr	x8, [x24]
100795c7c:     	cbnz	x8, 0x100795a90 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x173c>
100795c80:     	mov	x0, x24
100795c84:     	ldr	x8, [x24, #0x8]
100795c88:     	ldr	x8, [x8, #0x30]
100795c8c:     	blr	x8
100795c90:     	adrp	x21, 0x102602000 <__MergedGlobals.79>
100795c94:     	ldr	x1, [x21, #0x1a8]
100795c98:     	ldr	x0, [sp, #0x70]
100795c9c:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100795ca0:     	cmp	w0, #0x1
100795ca4:     	b.ne	0x100795aa8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1754>
100795ca8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100795cac:     	ldr	x2, [x8, #0xb8]
100795cb0:     	mov	x0, x26
100795cb4:     	ldr	x1, [sp, #0x88]
100795cb8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100795cbc:     	str	x0, [sp, #0x68]
100795cc0:     	cbz	x0, 0x100796338 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1fe4>
100795cc4:     	ldr	x2, [x23, #0xb0]
100795cc8:     	mov	x0, x26
100795ccc:     	ldr	x1, [sp, #0x68]
100795cd0:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100795cd4:     	cbz	x0, 0x10079627c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1f28>
100795cd8:     	mov	x20, x0
100795cdc:     	mov	w8, #0x35               ; =53
100795ce0:     	str	w8, [x28, #0x28]
100795ce4:     	mov	x0, x26
100795ce8:     	mov	x1, x20
100795cec:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100795cf0:     	str	x0, [sp, #0x60]
100795cf4:     	ldr	x8, [x20]
100795cf8:     	subs	x8, x8, #0x1
100795cfc:     	str	x8, [x20]
100795d00:     	b.ne	0x100795d14 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x19c0>
100795d04:     	ldr	x8, [x20, #0x8]
100795d08:     	ldr	x8, [x8, #0x30]
100795d0c:     	mov	x0, x20
100795d10:     	blr	x8
100795d14:     	ldr	x8, [sp, #0x60]
100795d18:     	cbz	x8, 0x10079627c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1f28>
100795d1c:     	ldr	x2, [x23, #0xb8]
100795d20:     	mov	x0, x26
100795d24:     	ldr	x1, [sp, #0x68]
100795d28:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100795d2c:     	str	x0, [sp, #0x58]
100795d30:     	cbz	x0, 0x100796614 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x22c0>
100795d34:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100795d38:     	ldr	x2, [x8, #0x98]
100795d3c:     	mov	x0, x26
100795d40:     	ldr	x1, [sp, #0x88]
100795d44:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100795d48:     	cbz	x0, 0x100796bc0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x286c>
100795d4c:     	mov	x20, x0
100795d50:     	ldr	x2, [x21, #0x1a8]
100795d54:     	mov	x0, x26
100795d58:     	mov	x1, x20
100795d5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100795d60:     	mov	x21, x0
100795d64:     	ldr	x8, [x20]
100795d68:     	subs	x8, x8, #0x1
100795d6c:     	str	x8, [x20]
100795d70:     	b.ne	0x100795d84 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1a30>
100795d74:     	ldr	x8, [x20, #0x8]
100795d78:     	ldr	x8, [x8, #0x30]
100795d7c:     	mov	x0, x20
100795d80:     	blr	x8
100795d84:     	cbz	x21, 0x100796bc0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x286c>
100795d88:     	ldr	x2, [x23, #0x160]
100795d8c:     	mov	x0, x26
100795d90:     	mov	x1, x27
100795d94:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100795d98:     	cbz	x0, 0x10079684c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x24f8>
100795d9c:     	mov	x20, x0
100795da0:     	mov	w8, #0x36               ; =54
100795da4:     	str	w8, [x28, #0x28]
100795da8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100795dac:     	ldr	x2, [x8, #0x1b0]
100795db0:     	mov	x0, x26
100795db4:     	mov	x1, x20
100795db8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100795dbc:     	mov	x22, x0
100795dc0:     	ldr	x8, [x20]
100795dc4:     	subs	x8, x8, #0x1
100795dc8:     	str	x8, [x20]
100795dcc:     	b.ne	0x100795de0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1a8c>
100795dd0:     	ldr	x8, [x20, #0x8]
100795dd4:     	ldr	x8, [x8, #0x30]
100795dd8:     	mov	x0, x20
100795ddc:     	blr	x8
100795de0:     	cbz	x22, 0x10079684c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x24f8>
100795de4:     	ldr	x2, [x23, #0x160]
100795de8:     	mov	x0, x26
100795dec:     	mov	x1, x27
100795df0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100795df4:     	cbz	x0, 0x1007968f8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x25a4>
100795df8:     	mov	x20, x0
100795dfc:     	mov	w8, #0x36               ; =54
100795e00:     	str	w8, [x28, #0x28]
100795e04:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100795e08:     	ldr	x2, [x8, #0x1b8]
100795e0c:     	mov	x0, x26
100795e10:     	mov	x1, x20
100795e14:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100795e18:     	str	x0, [sp, #0x50]
100795e1c:     	ldr	x8, [x20]
100795e20:     	subs	x8, x8, #0x1
100795e24:     	str	x8, [x20]
100795e28:     	b.ne	0x100795e3c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1ae8>
100795e2c:     	ldr	x8, [x20, #0x8]
100795e30:     	ldr	x8, [x8, #0x30]
100795e34:     	mov	x0, x20
100795e38:     	blr	x8
100795e3c:     	ldr	x8, [sp, #0x50]
100795e40:     	cbz	x8, 0x1007968f8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x25a4>
100795e44:     	ldr	x2, [x23, #0x160]
100795e48:     	mov	x0, x26
100795e4c:     	mov	x1, x27
100795e50:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100795e54:     	cbz	x0, 0x1007969b8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2664>
100795e58:     	mov	x25, x0
100795e5c:     	mov	w8, #0x36               ; =54
100795e60:     	str	w8, [x28, #0x28]
100795e64:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100795e68:     	ldr	x2, [x8, #0x1c0]
100795e6c:     	mov	x0, x26
100795e70:     	mov	x1, x25
100795e74:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100795e78:     	mov	x20, x0
100795e7c:     	ldr	x8, [x25]
100795e80:     	subs	x8, x8, #0x1
100795e84:     	str	x8, [x25]
100795e88:     	b.ne	0x100795e9c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1b48>
100795e8c:     	ldr	x8, [x25, #0x8]
100795e90:     	ldr	x8, [x8, #0x30]
100795e94:     	mov	x0, x25
100795e98:     	blr	x8
100795e9c:     	cbz	x20, 0x1007969b8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2664>
100795ea0:     	mov	w8, #0x36               ; =54
100795ea4:     	str	w8, [x28, #0x28]
100795ea8:     	ldr	x8, [sp, #0x90]
100795eac:     	stp	x8, x22, [x29, #-0xc0]
100795eb0:     	ldr	x8, [sp, #0x50]
100795eb4:     	stp	x8, x20, [x29, #-0xb0]
100795eb8:     	sub	x2, x29, #0xc0
100795ebc:     	mov	x0, x26
100795ec0:     	mov	x1, x21
100795ec4:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
100795ec8:     	str	x0, [sp, #0x80]
100795ecc:     	ldr	x8, [x21]
100795ed0:     	subs	x8, x8, #0x1
100795ed4:     	str	x8, [x21]
100795ed8:     	b.eq	0x100796b44 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x27f0>
100795edc:     	ldr	x8, [x22]
100795ee0:     	subs	x8, x8, #0x1
100795ee4:     	str	x8, [x22]
100795ee8:     	b.eq	0x100796b64 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2810>
100795eec:     	ldr	x9, [sp, #0x50]
100795ef0:     	ldr	x8, [x9]
100795ef4:     	subs	x8, x8, #0x1
100795ef8:     	str	x8, [x9]
100795efc:     	b.eq	0x100796b88 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2834>
100795f00:     	ldr	x8, [x20]
100795f04:     	subs	x8, x8, #0x1
100795f08:     	str	x8, [x20]
100795f0c:     	b.eq	0x100796ba8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2854>
100795f10:     	ldr	x8, [sp, #0x80]
100795f14:     	cbz	x8, 0x100796bc0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x286c>
100795f18:     	mov	w8, #0x38               ; =56
100795f1c:     	str	w8, [x28, #0x28]
100795f20:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100795f24:     	ldr	x2, [x8, #0x1c8]
100795f28:     	mov	x0, x26
100795f2c:     	ldr	x1, [sp, #0x88]
100795f30:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100795f34:     	cbz	x0, 0x100796f24 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2bd0>
100795f38:     	ldr	x8, [x0]
100795f3c:     	subs	x8, x8, #0x1
100795f40:     	str	x8, [x0]
100795f44:     	b.ne	0x100795f54 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1c00>
100795f48:     	ldr	x8, [x0, #0x8]
100795f4c:     	ldr	x8, [x8, #0x30]
100795f50:     	blr	x8
100795f54:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100795f58:     	ldr	x2, [x8, #0x98]
100795f5c:     	mov	x0, x26
100795f60:     	ldr	x1, [sp, #0x88]
100795f64:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100795f68:     	cbz	x0, 0x100796f04 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2bb0>
100795f6c:     	mov	x21, x0
100795f70:     	adrp	x22, 0x102602000 <__MergedGlobals.79>
100795f74:     	ldr	x2, [x22, #0xe0]
100795f78:     	mov	x0, x26
100795f7c:     	mov	x1, x21
100795f80:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100795f84:     	mov	x20, x0
100795f88:     	ldr	x8, [x21]
100795f8c:     	subs	x8, x8, #0x1
100795f90:     	str	x8, [x21]
100795f94:     	b.ne	0x100795fa8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1c54>
100795f98:     	ldr	x8, [x21, #0x8]
100795f9c:     	ldr	x8, [x8, #0x30]
100795fa0:     	mov	x0, x21
100795fa4:     	blr	x8
100795fa8:     	cbz	x20, 0x100796f04 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2bb0>
100795fac:     	ldr	x2, [x22, #0xe0]
100795fb0:     	mov	x0, x26
100795fb4:     	ldr	x1, [sp, #0x80]
100795fb8:     	mov	x3, x20
100795fbc:     	bl	0x100793d74 <_SET_SUBSCRIPT>
100795fc0:     	mov	x21, x0
100795fc4:     	ldr	x8, [x20]
100795fc8:     	subs	x8, x8, #0x1
100795fcc:     	str	x8, [x20]
100795fd0:     	b.ne	0x100795fe4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1c90>
100795fd4:     	ldr	x8, [x20, #0x8]
100795fd8:     	ldr	x8, [x8, #0x30]
100795fdc:     	mov	x0, x20
100795fe0:     	blr	x8
100795fe4:     	tbz	w21, #0x0, 0x100796f04 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2bb0>
100795fe8:     	adrp	x20, 0x102602000 <__MergedGlobals.79>
100795fec:     	add	x20, x20, #0xa0
100795ff0:     	ldr	x21, [x20, #0x78]
100795ff4:     	mov	x0, x26
100795ff8:     	mov	w1, #0x3                ; =3
100795ffc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100796000:     	mov	x25, x0
100796004:     	ldr	x8, [x21]
100796008:     	add	x8, x8, #0x1
10079600c:     	str	x8, [x21]
100796010:     	str	x21, [x0, #0x18]
100796014:     	ldr	x2, [x20]
100796018:     	mov	x0, x26
10079601c:     	ldr	x1, [sp, #0x88]
100796020:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100796024:     	cbz	x0, 0x10079719c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2e48>
100796028:     	mov	x21, x0
10079602c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100796030:     	ldr	x2, [x8, #0x120]
100796034:     	mov	x0, x26
100796038:     	mov	x1, x21
10079603c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100796040:     	mov	x20, x0
100796044:     	ldr	x8, [x21]
100796048:     	subs	x8, x8, #0x1
10079604c:     	str	x8, [x21]
100796050:     	b.ne	0x100796064 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1d10>
100796054:     	ldr	x8, [x21, #0x8]
100796058:     	ldr	x8, [x8, #0x30]
10079605c:     	mov	x0, x21
100796060:     	blr	x8
100796064:     	cbz	x20, 0x10079719c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2e48>
100796068:     	ldr	x2, [x23, #0x48]
10079606c:     	mov	x0, x26
100796070:     	mov	x1, x20
100796074:     	bl	0x10241882c <_BUILTIN_FORMAT>
100796078:     	mov	x21, x0
10079607c:     	ldr	x8, [x20]
100796080:     	subs	x8, x8, #0x1
100796084:     	str	x8, [x20]
100796088:     	b.ne	0x10079609c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1d48>
10079608c:     	ldr	x8, [x20, #0x8]
100796090:     	ldr	x8, [x8, #0x30]
100796094:     	mov	x0, x20
100796098:     	blr	x8
10079609c:     	cbz	x21, 0x10079719c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2e48>
1007960a0:     	str	x21, [x25, #0x20]
1007960a4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007960a8:     	ldr	x8, [x8, #0x128]
1007960ac:     	ldr	x9, [x8]
1007960b0:     	add	x9, x9, #0x1
1007960b4:     	str	x9, [x8]
1007960b8:     	str	x8, [x25, #0x28]
1007960bc:     	ldr	x0, [x23, #0x48]
1007960c0:     	mov	x1, x25
1007960c4:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
1007960c8:     	mov	x20, x0
1007960cc:     	ldr	x8, [x25]
1007960d0:     	subs	x8, x8, #0x1
1007960d4:     	str	x8, [x25]
1007960d8:     	b.ne	0x1007960ec <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1d98>
1007960dc:     	ldr	x8, [x25, #0x8]
1007960e0:     	ldr	x8, [x8, #0x30]
1007960e4:     	mov	x0, x25
1007960e8:     	blr	x8
1007960ec:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007960f0:     	ldr	x2, [x8, #0x1e0]
1007960f4:     	mov	x0, x26
1007960f8:     	ldr	x1, [sp, #0x80]
1007960fc:     	mov	x3, x20
100796100:     	bl	0x100793d74 <_SET_SUBSCRIPT>
100796104:     	mov	x21, x0
100796108:     	ldr	x8, [x20]
10079610c:     	subs	x8, x8, #0x1
100796110:     	str	x8, [x20]
100796114:     	b.ne	0x100796128 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1dd4>
100796118:     	ldr	x8, [x20, #0x8]
10079611c:     	ldr	x8, [x8, #0x30]
100796120:     	mov	x0, x20
100796124:     	blr	x8
100796128:     	tbz	w21, #0x0, 0x1007972cc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2f78>
10079612c:     	mov	w8, #0x35               ; =53
100796130:     	str	w8, [x28, #0x28]
100796134:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100796138:     	ldr	x2, [x8, #0x100]
10079613c:     	mov	x0, x26
100796140:     	ldr	x1, [sp, #0x58]
100796144:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100796148:     	cbnz	x0, 0x100796e28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2ad4>
10079614c:     	b	0x100796284 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1f30>
100796150:     	adrp	x21, 0x102602000 <__MergedGlobals.79>
100796154:     	ldr	x1, [x21, #0x1d0]
100796158:     	ldr	x0, [sp, #0x70]
10079615c:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100796160:     	cmp	w0, #0x1
100796164:     	b.eq	0x100796388 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2034>
100796168:     	cmn	w0, #0x1
10079616c:     	b.ne	0x100796448 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x20f4>
100796170:     	str	xzr, [sp, #0x80]
100796174:     	mov	x22, x26
100796178:     	ldr	q0, [x26, #0x60]
10079617c:     	stur	q0, [x29, #-0xe0]
100796180:     	ldr	x8, [x26, #0x70]
100796184:     	stur	x8, [x29, #-0xd0]
100796188:     	stp	xzr, xzr, [x26, #0x68]
10079618c:     	str	xzr, [x26, #0x60]
100796190:     	mov	w21, #0x3e              ; =62
100796194:     	ldr	x19, [sp, #0x70]
100796198:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
10079619c:     	sub	x3, x29, #0xc0
1007961a0:     	mov	x0, x20
1007961a4:     	mov	x1, x24
1007961a8:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1007961ac:     	ldur	x8, [x29, #-0xc0]
1007961b0:     	cbnz	x8, 0x1007956a8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1354>
1007961b4:     	ldr	x2, [x25, #0x168]
1007961b8:     	sub	x1, x29, #0xe0
1007961bc:     	mov	x0, x22
1007961c0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007961c4:     	ldr	x8, [x21]
1007961c8:     	subs	x8, x8, #0x1
1007961cc:     	str	x8, [x21]
1007961d0:     	b.ne	0x1007961e4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1e90>
1007961d4:     	ldr	x8, [x21, #0x8]
1007961d8:     	ldr	x8, [x8, #0x30]
1007961dc:     	mov	x0, x21
1007961e0:     	blr	x8
1007961e4:     	str	xzr, [sp, #0x80]
1007961e8:     	mov	x24, #0x0               ; =0
1007961ec:     	str	xzr, [sp, #0x90]
1007961f0:     	mov	x19, #0x0               ; =0
1007961f4:     	mov	x27, #0x0               ; =0
1007961f8:     	mov	w21, #0x2d              ; =45
1007961fc:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100796200:     	ldr	x25, [x25, #0x170]
100796204:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
100796208:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079620c:     	ldr	x1, [x8, #0x178]
100796210:     	bl	0x1007910c0 <_GET_STRING_DICT_VALUE>
100796214:     	mov	x1, x0
100796218:     	b	0x100796244 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1ef0>
10079621c:     	adrp	x24, 0x102602000 <__MergedGlobals.79>
100796220:     	add	x24, x24, #0x80
100796224:     	ldr	x1, [x24, #0xf8]
100796228:     	ldr	x2, [x1, #0x18]
10079622c:     	mov	x0, x20
100796230:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100796234:     	str	x0, [x24]
100796238:     	tbnz	x0, #0x3f, 0x100796248 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1ef4>
10079623c:     	add	x8, x21, x0, lsl #4
100796240:     	ldr	x1, [x8, #0x8]
100796244:     	cbnz	x1, 0x1007957d4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1480>
100796248:     	sub	x1, x29, #0xe0
10079624c:     	sub	x2, x29, #0xc0
100796250:     	mov	x0, x22
100796254:     	bl	0x10249c930 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post.cold.2>
100796258:     	tbz	w0, #0x0, 0x100796274 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1f20>
10079625c:     	str	xzr, [sp, #0x80]
100796260:     	mov	x24, #0x0               ; =0
100796264:     	str	xzr, [sp, #0x90]
100796268:     	mov	x19, #0x0               ; =0
10079626c:     	mov	x27, #0x0               ; =0
100796270:     	b	0x10079586c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1518>
100796274:     	ldur	x1, [x29, #-0xc0]
100796278:     	b	0x1007957d4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1480>
10079627c:     	stp	xzr, xzr, [sp, #0x58]
100796280:     	str	xzr, [sp, #0x80]
100796284:     	ldr	q0, [x26, #0x60]
100796288:     	stur	q0, [x29, #-0xe0]
10079628c:     	ldr	x8, [x26, #0x70]
100796290:     	stur	x8, [x29, #-0xd0]
100796294:     	stp	xzr, xzr, [x26, #0x68]
100796298:     	str	xzr, [x26, #0x60]
10079629c:     	mov	w21, #0x35              ; =53
1007962a0:     	ldur	q0, [x29, #-0xe0]
1007962a4:     	str	q0, [sp, #0x120]
1007962a8:     	ldur	x8, [x29, #-0xd0]
1007962ac:     	str	x8, [sp, #0x130]
1007962b0:     	stp	xzr, xzr, [x29, #-0xd8]
1007962b4:     	stur	xzr, [x29, #-0xe0]
1007962b8:     	ldr	x9, [sp, #0x68]
1007962bc:     	ldr	x8, [x9]
1007962c0:     	subs	x8, x8, #0x1
1007962c4:     	str	x8, [x9]
1007962c8:     	b.ne	0x1007962dc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1f88>
1007962cc:     	ldr	x0, [sp, #0x68]
1007962d0:     	ldr	x8, [x0, #0x8]
1007962d4:     	ldr	x8, [x8, #0x30]
1007962d8:     	blr	x8
1007962dc:     	ldr	x8, [sp, #0x60]
1007962e0:     	cbz	x8, 0x100796308 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1fb4>
1007962e4:     	ldr	x9, [sp, #0x60]
1007962e8:     	ldr	x8, [x9]
1007962ec:     	subs	x8, x8, #0x1
1007962f0:     	str	x8, [x9]
1007962f4:     	b.ne	0x100796308 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1fb4>
1007962f8:     	ldr	x0, [sp, #0x60]
1007962fc:     	ldr	x8, [x0, #0x8]
100796300:     	ldr	x8, [x8, #0x30]
100796304:     	blr	x8
100796308:     	ldr	x8, [sp, #0x58]
10079630c:     	cbz	x8, 0x100796364 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2010>
100796310:     	ldr	x9, [sp, #0x58]
100796314:     	ldr	x8, [x9]
100796318:     	subs	x8, x8, #0x1
10079631c:     	str	x8, [x9]
100796320:     	b.ne	0x100796364 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2010>
100796324:     	ldr	x0, [sp, #0x58]
100796328:     	ldr	x8, [x0, #0x8]
10079632c:     	ldr	x8, [x8, #0x30]
100796330:     	blr	x8
100796334:     	b	0x100796364 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2010>
100796338:     	str	xzr, [sp, #0x80]
10079633c:     	ldr	q0, [x26, #0x60]
100796340:     	stur	q0, [x29, #-0xe0]
100796344:     	ldr	x8, [x26, #0x70]
100796348:     	stur	x8, [x29, #-0xd0]
10079634c:     	stp	xzr, xzr, [x26, #0x68]
100796350:     	str	xzr, [x26, #0x60]
100796354:     	str	x8, [sp, #0x130]
100796358:     	ldur	q0, [x29, #-0xe0]
10079635c:     	str	q0, [sp, #0x120]
100796360:     	mov	w21, #0x35              ; =53
100796364:     	ldr	q0, [sp, #0x120]
100796368:     	stur	q0, [x29, #-0xe0]
10079636c:     	ldr	x8, [sp, #0x130]
100796370:     	stur	x8, [x29, #-0xd0]
100796374:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100796378:     	ldr	x25, [x25, #0x170]
10079637c:     	ldr	x19, [sp, #0x70]
100796380:     	mov	x22, x26
100796384:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
100796388:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079638c:     	ldr	x2, [x8, #0x98]
100796390:     	mov	x0, x26
100796394:     	ldr	x1, [sp, #0x88]
100796398:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079639c:     	cbz	x0, 0x100796498 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2144>
1007963a0:     	mov	x20, x0
1007963a4:     	mov	w8, #0x3f               ; =63
1007963a8:     	str	w8, [x28, #0x28]
1007963ac:     	ldr	x8, [sp, #0x90]
1007963b0:     	stp	x8, x24, [x29, #-0xc0]
1007963b4:     	ldr	x2, [x21, #0x1d0]
1007963b8:     	sub	x3, x29, #0xc0
1007963bc:     	mov	x0, x26
1007963c0:     	mov	x1, x20
1007963c4:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1007963c8:     	str	x0, [sp, #0x80]
1007963cc:     	ldr	x8, [x20]
1007963d0:     	subs	x8, x8, #0x1
1007963d4:     	str	x8, [x20]
1007963d8:     	b.ne	0x1007963ec <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2098>
1007963dc:     	ldr	x8, [x20, #0x8]
1007963e0:     	ldr	x8, [x8, #0x30]
1007963e4:     	mov	x0, x20
1007963e8:     	blr	x8
1007963ec:     	ldr	x8, [sp, #0x80]
1007963f0:     	cbz	x8, 0x100796498 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2144>
1007963f4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007963f8:     	add	x8, x8, #0x210
1007963fc:     	ldp	x20, x22, [x8]
100796400:     	mov	w0, #0x2                ; =2
100796404:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100796408:     	mov	x21, x0
10079640c:     	mov	x1, x20
100796410:     	mov	x2, x22
100796414:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100796418:     	ldr	x8, [sp, #0x80]
10079641c:     	cbz	x8, 0x10079661c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x22c8>
100796420:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100796424:     	ldr	x1, [x8, #0x220]
100796428:     	mov	x0, x21
10079642c:     	ldr	x2, [sp, #0x80]
100796430:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100796434:     	ldr	x25, [sp, #0x88]
100796438:     	mov	x28, x19
10079643c:     	ldp	x19, x23, [sp, #0x70]
100796440:     	mov	x22, x26
100796444:     	b	0x100794f38 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0xbe4>
100796448:     	adrp	x21, 0x102602000 <__MergedGlobals.79>
10079644c:     	ldr	x1, [x21, #0x1e8]
100796450:     	ldr	x0, [sp, #0x70]
100796454:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100796458:     	cmp	w0, #0x1
10079645c:     	b.eq	0x1007964c4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2170>
100796460:     	cmn	w0, #0x1
100796464:     	b.ne	0x1007965c8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2274>
100796468:     	str	xzr, [sp, #0x80]
10079646c:     	mov	x22, x26
100796470:     	ldr	q0, [x26, #0x60]
100796474:     	stur	q0, [x29, #-0xe0]
100796478:     	ldr	x8, [x26, #0x70]
10079647c:     	stur	x8, [x29, #-0xd0]
100796480:     	stp	xzr, xzr, [x26, #0x68]
100796484:     	str	xzr, [x26, #0x60]
100796488:     	mov	w21, #0x40              ; =64
10079648c:     	ldr	x19, [sp, #0x70]
100796490:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
100796494:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100796498:     	str	xzr, [sp, #0x80]
10079649c:     	mov	x22, x26
1007964a0:     	ldr	q0, [x26, #0x60]
1007964a4:     	stur	q0, [x29, #-0xe0]
1007964a8:     	ldr	x8, [x26, #0x70]
1007964ac:     	stur	x8, [x29, #-0xd0]
1007964b0:     	stp	xzr, xzr, [x26, #0x68]
1007964b4:     	str	xzr, [x26, #0x60]
1007964b8:     	mov	w21, #0x3f              ; =63
1007964bc:     	ldr	x19, [sp, #0x70]
1007964c0:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
1007964c4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007964c8:     	ldr	x2, [x8, #0x98]
1007964cc:     	mov	x0, x26
1007964d0:     	ldr	x1, [sp, #0x88]
1007964d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007964d8:     	cbz	x0, 0x10079698c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2638>
1007964dc:     	mov	x20, x0
1007964e0:     	ldr	x2, [x21, #0x1e8]
1007964e4:     	mov	x0, x26
1007964e8:     	mov	x1, x20
1007964ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007964f0:     	mov	x21, x0
1007964f4:     	ldr	x8, [x20]
1007964f8:     	subs	x8, x8, #0x1
1007964fc:     	str	x8, [x20]
100796500:     	b.ne	0x100796514 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x21c0>
100796504:     	ldr	x8, [x20, #0x8]
100796508:     	ldr	x8, [x8, #0x30]
10079650c:     	mov	x0, x20
100796510:     	blr	x8
100796514:     	cbz	x21, 0x10079698c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2638>
100796518:     	ldr	x2, [x23, #0x160]
10079651c:     	mov	x0, x26
100796520:     	mov	x1, x27
100796524:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100796528:     	cbz	x0, 0x100796888 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2534>
10079652c:     	mov	x22, x0
100796530:     	mov	w8, #0x41               ; =65
100796534:     	str	w8, [x28, #0x28]
100796538:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079653c:     	ldr	x2, [x8, #0x1b0]
100796540:     	mov	x0, x26
100796544:     	mov	x1, x22
100796548:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079654c:     	mov	x20, x0
100796550:     	ldr	x8, [x22]
100796554:     	subs	x8, x8, #0x1
100796558:     	str	x8, [x22]
10079655c:     	b.ne	0x100796570 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x221c>
100796560:     	ldr	x8, [x22, #0x8]
100796564:     	ldr	x8, [x8, #0x30]
100796568:     	mov	x0, x22
10079656c:     	blr	x8
100796570:     	cbz	x20, 0x100796888 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2534>
100796574:     	mov	w8, #0x41               ; =65
100796578:     	str	w8, [x28, #0x28]
10079657c:     	ldr	x8, [sp, #0x90]
100796580:     	stp	x8, x24, [x29, #-0xc0]
100796584:     	stur	x20, [x29, #-0xb0]
100796588:     	sub	x2, x29, #0xc0
10079658c:     	mov	x0, x26
100796590:     	mov	x1, x21
100796594:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100796598:     	str	x0, [sp, #0x80]
10079659c:     	ldr	x8, [x21]
1007965a0:     	subs	x8, x8, #0x1
1007965a4:     	str	x8, [x21]
1007965a8:     	b.eq	0x100796954 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2600>
1007965ac:     	ldr	x8, [x20]
1007965b0:     	subs	x8, x8, #0x1
1007965b4:     	str	x8, [x20]
1007965b8:     	b.eq	0x100796974 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2620>
1007965bc:     	ldr	x8, [sp, #0x80]
1007965c0:     	cbnz	x8, 0x1007963f4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x20a0>
1007965c4:     	b	0x10079698c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2638>
1007965c8:     	adrp	x21, 0x102602000 <__MergedGlobals.79>
1007965cc:     	ldr	x1, [x21, #0x1f0]
1007965d0:     	ldr	x0, [sp, #0x70]
1007965d4:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
1007965d8:     	cmp	w0, #0x1
1007965dc:     	b.eq	0x100796698 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2344>
1007965e0:     	cmn	w0, #0x1
1007965e4:     	b.ne	0x100796808 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x24b4>
1007965e8:     	str	xzr, [sp, #0x80]
1007965ec:     	mov	x22, x26
1007965f0:     	ldr	q0, [x26, #0x60]
1007965f4:     	stur	q0, [x29, #-0xe0]
1007965f8:     	ldr	x8, [x26, #0x70]
1007965fc:     	stur	x8, [x29, #-0xd0]
100796600:     	stp	xzr, xzr, [x26, #0x68]
100796604:     	str	xzr, [x26, #0x60]
100796608:     	mov	w21, #0x42              ; =66
10079660c:     	ldr	x19, [sp, #0x70]
100796610:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
100796614:     	str	xzr, [sp, #0x58]
100796618:     	b	0x100796280 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1f2c>
10079661c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100796620:     	ldr	x2, [x8, #0x228]
100796624:     	sub	x1, x29, #0xe0
100796628:     	mov	x0, x26
10079662c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100796630:     	ldur	x8, [x29, #-0xe0]
100796634:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100796638:     	ldr	x9, [x9, #0x388]
10079663c:     	cmp	x8, x9
100796640:     	b.eq	0x100796660 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x230c>
100796644:     	cbz	x8, 0x100796660 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x230c>
100796648:     	sub	x8, x29, #0xe0
10079664c:     	sub	x1, x29, #0xe0
100796650:     	orr	x2, x8, #0x8
100796654:     	add	x3, x8, #0x10
100796658:     	mov	x0, x26
10079665c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100796660:     	ldur	x1, [x29, #-0xd8]
100796664:     	ldr	x0, [x26, #0x140]
100796668:     	bl	0x100797648 <_CHAIN_EXCEPTION>
10079666c:     	ldr	x8, [x21]
100796670:     	subs	x8, x8, #0x1
100796674:     	str	x8, [x21]
100796678:     	b.ne	0x10079668c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2338>
10079667c:     	ldr	x8, [x21, #0x8]
100796680:     	ldr	x8, [x8, #0x30]
100796684:     	mov	x0, x21
100796688:     	blr	x8
10079668c:     	str	xzr, [sp, #0x80]
100796690:     	mov	w21, #0x46              ; =70
100796694:     	b	0x100796374 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2020>
100796698:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079669c:     	ldr	x2, [x8, #0x98]
1007966a0:     	mov	x0, x26
1007966a4:     	ldr	x1, [sp, #0x88]
1007966a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007966ac:     	cbz	x0, 0x1007968cc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2578>
1007966b0:     	mov	x20, x0
1007966b4:     	ldr	x2, [x21, #0x1f0]
1007966b8:     	mov	x0, x26
1007966bc:     	mov	x1, x20
1007966c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007966c4:     	mov	x21, x0
1007966c8:     	ldr	x8, [x20]
1007966cc:     	subs	x8, x8, #0x1
1007966d0:     	str	x8, [x20]
1007966d4:     	b.ne	0x1007966e8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2394>
1007966d8:     	ldr	x8, [x20, #0x8]
1007966dc:     	ldr	x8, [x8, #0x30]
1007966e0:     	mov	x0, x20
1007966e4:     	blr	x8
1007966e8:     	cbz	x21, 0x1007968cc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2578>
1007966ec:     	ldr	x2, [x23, #0x160]
1007966f0:     	mov	x0, x26
1007966f4:     	mov	x1, x27
1007966f8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007966fc:     	cbz	x0, 0x100796a0c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x26b8>
100796700:     	mov	x20, x0
100796704:     	mov	w8, #0x43               ; =67
100796708:     	str	w8, [x28, #0x28]
10079670c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100796710:     	ldr	x2, [x8, #0x1f8]
100796714:     	mov	x0, x26
100796718:     	mov	x1, x20
10079671c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100796720:     	mov	x25, x0
100796724:     	ldr	x8, [x20]
100796728:     	subs	x8, x8, #0x1
10079672c:     	str	x8, [x20]
100796730:     	b.ne	0x100796744 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x23f0>
100796734:     	ldr	x8, [x20, #0x8]
100796738:     	ldr	x8, [x8, #0x30]
10079673c:     	mov	x0, x20
100796740:     	blr	x8
100796744:     	cbz	x25, 0x100796aa8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2754>
100796748:     	ldr	x2, [x23, #0x160]
10079674c:     	mov	x0, x26
100796750:     	mov	x1, x27
100796754:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100796758:     	cbz	x0, 0x100796a50 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x26fc>
10079675c:     	mov	x22, x0
100796760:     	mov	w8, #0x43               ; =67
100796764:     	str	w8, [x28, #0x28]
100796768:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079676c:     	ldr	x2, [x8, #0x200]
100796770:     	mov	x0, x26
100796774:     	mov	x1, x22
100796778:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10079677c:     	mov	x20, x0
100796780:     	ldr	x8, [x22]
100796784:     	subs	x8, x8, #0x1
100796788:     	str	x8, [x22]
10079678c:     	b.ne	0x1007967a0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x244c>
100796790:     	ldr	x8, [x22, #0x8]
100796794:     	ldr	x8, [x8, #0x30]
100796798:     	mov	x0, x22
10079679c:     	blr	x8
1007967a0:     	cbz	x20, 0x100796a50 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x26fc>
1007967a4:     	mov	w8, #0x43               ; =67
1007967a8:     	str	w8, [x28, #0x28]
1007967ac:     	ldr	x8, [sp, #0x90]
1007967b0:     	stp	x8, x24, [x29, #-0xc0]
1007967b4:     	stp	x25, x20, [x29, #-0xb0]
1007967b8:     	sub	x2, x29, #0xc0
1007967bc:     	mov	x0, x26
1007967c0:     	mov	x1, x21
1007967c4:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
1007967c8:     	str	x0, [sp, #0x80]
1007967cc:     	ldr	x8, [x21]
1007967d0:     	subs	x8, x8, #0x1
1007967d4:     	str	x8, [x21]
1007967d8:     	b.eq	0x1007970dc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2d88>
1007967dc:     	ldr	x8, [x25]
1007967e0:     	subs	x8, x8, #0x1
1007967e4:     	str	x8, [x25]
1007967e8:     	b.eq	0x1007970fc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2da8>
1007967ec:     	ldr	x8, [x20]
1007967f0:     	subs	x8, x8, #0x1
1007967f4:     	str	x8, [x20]
1007967f8:     	b.eq	0x10079711c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2dc8>
1007967fc:     	ldr	x8, [sp, #0x80]
100796800:     	cbnz	x8, 0x1007963f4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x20a0>
100796804:     	b	0x100797134 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2de0>
100796808:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079680c:     	ldr	x2, [x8, #0x208]
100796810:     	mov	w21, #0x45              ; =69
100796814:     	str	w21, [x28, #0x28]
100796818:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079681c:     	ldr	x8, [x8, #0x1e8]
100796820:     	ldr	x1, [x8]
100796824:     	mov	x22, x26
100796828:     	mov	x0, x26
10079682c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100796830:     	stur	x0, [x29, #-0xe0]
100796834:     	sub	x1, x29, #0xe0
100796838:     	mov	x0, x26
10079683c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100796840:     	str	xzr, [sp, #0x80]
100796844:     	ldr	x19, [sp, #0x70]
100796848:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
10079684c:     	ldr	q0, [x26, #0x60]
100796850:     	stur	q0, [x29, #-0xe0]
100796854:     	ldr	x8, [x26, #0x70]
100796858:     	stur	x8, [x29, #-0xd0]
10079685c:     	stp	xzr, xzr, [x26, #0x68]
100796860:     	str	xzr, [x26, #0x60]
100796864:     	ldr	x8, [x21]
100796868:     	subs	x8, x8, #0x1
10079686c:     	str	x8, [x21]
100796870:     	b.ne	0x100796a04 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x26b0>
100796874:     	ldr	x8, [x21, #0x8]
100796878:     	ldr	x8, [x8, #0x30]
10079687c:     	mov	x0, x21
100796880:     	blr	x8
100796884:     	b	0x100796a04 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x26b0>
100796888:     	ldr	q0, [x26, #0x60]
10079688c:     	stur	q0, [x29, #-0xe0]
100796890:     	ldr	x8, [x26, #0x70]
100796894:     	stur	x8, [x29, #-0xd0]
100796898:     	stp	xzr, xzr, [x26, #0x68]
10079689c:     	str	xzr, [x26, #0x60]
1007968a0:     	ldr	x8, [x21]
1007968a4:     	subs	x8, x8, #0x1
1007968a8:     	str	x8, [x21]
1007968ac:     	b.ne	0x1007968c0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x256c>
1007968b0:     	ldr	x8, [x21, #0x8]
1007968b4:     	ldr	x8, [x8, #0x30]
1007968b8:     	mov	x0, x21
1007968bc:     	blr	x8
1007968c0:     	str	xzr, [sp, #0x80]
1007968c4:     	mov	w21, #0x41              ; =65
1007968c8:     	b	0x10079637c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2028>
1007968cc:     	str	xzr, [sp, #0x80]
1007968d0:     	mov	x22, x26
1007968d4:     	ldr	q0, [x26, #0x60]
1007968d8:     	stur	q0, [x29, #-0xe0]
1007968dc:     	ldr	x8, [x26, #0x70]
1007968e0:     	stur	x8, [x29, #-0xd0]
1007968e4:     	stp	xzr, xzr, [x26, #0x68]
1007968e8:     	str	xzr, [x26, #0x60]
1007968ec:     	mov	w21, #0x43              ; =67
1007968f0:     	ldr	x19, [sp, #0x70]
1007968f4:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
1007968f8:     	ldr	q0, [x26, #0x60]
1007968fc:     	stur	q0, [x29, #-0xe0]
100796900:     	ldr	x8, [x26, #0x70]
100796904:     	stur	x8, [x29, #-0xd0]
100796908:     	stp	xzr, xzr, [x26, #0x68]
10079690c:     	str	xzr, [x26, #0x60]
100796910:     	ldr	x8, [x21]
100796914:     	subs	x8, x8, #0x1
100796918:     	str	x8, [x21]
10079691c:     	b.ne	0x100796930 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x25dc>
100796920:     	ldr	x8, [x21, #0x8]
100796924:     	ldr	x8, [x8, #0x30]
100796928:     	mov	x0, x21
10079692c:     	blr	x8
100796930:     	ldr	x8, [x22]
100796934:     	subs	x8, x8, #0x1
100796938:     	str	x8, [x22]
10079693c:     	b.ne	0x100796a04 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x26b0>
100796940:     	ldr	x8, [x22, #0x8]
100796944:     	ldr	x8, [x8, #0x30]
100796948:     	mov	x0, x22
10079694c:     	blr	x8
100796950:     	b	0x100796a04 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x26b0>
100796954:     	ldr	x8, [x21, #0x8]
100796958:     	ldr	x8, [x8, #0x30]
10079695c:     	mov	x0, x21
100796960:     	blr	x8
100796964:     	ldr	x8, [x20]
100796968:     	subs	x8, x8, #0x1
10079696c:     	str	x8, [x20]
100796970:     	b.ne	0x1007965bc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2268>
100796974:     	ldr	x8, [x20, #0x8]
100796978:     	ldr	x8, [x8, #0x30]
10079697c:     	mov	x0, x20
100796980:     	blr	x8
100796984:     	ldr	x8, [sp, #0x80]
100796988:     	cbnz	x8, 0x1007963f4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x20a0>
10079698c:     	str	xzr, [sp, #0x80]
100796990:     	mov	x22, x26
100796994:     	ldr	q0, [x26, #0x60]
100796998:     	stur	q0, [x29, #-0xe0]
10079699c:     	ldr	x8, [x26, #0x70]
1007969a0:     	stur	x8, [x29, #-0xd0]
1007969a4:     	stp	xzr, xzr, [x26, #0x68]
1007969a8:     	str	xzr, [x26, #0x60]
1007969ac:     	mov	w21, #0x41              ; =65
1007969b0:     	ldr	x19, [sp, #0x70]
1007969b4:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
1007969b8:     	ldr	q0, [x26, #0x60]
1007969bc:     	stur	q0, [x29, #-0xe0]
1007969c0:     	ldr	x8, [x26, #0x70]
1007969c4:     	stur	x8, [x29, #-0xd0]
1007969c8:     	stp	xzr, xzr, [x26, #0x68]
1007969cc:     	str	xzr, [x26, #0x60]
1007969d0:     	ldr	x8, [x21]
1007969d4:     	subs	x8, x8, #0x1
1007969d8:     	str	x8, [x21]
1007969dc:     	b.eq	0x100796aec <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2798>
1007969e0:     	ldr	x8, [x22]
1007969e4:     	subs	x8, x8, #0x1
1007969e8:     	str	x8, [x22]
1007969ec:     	b.eq	0x100796b0c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x27b8>
1007969f0:     	ldr	x9, [sp, #0x50]
1007969f4:     	ldr	x8, [x9]
1007969f8:     	subs	x8, x8, #0x1
1007969fc:     	str	x8, [x9]
100796a00:     	b.eq	0x100796b30 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x27dc>
100796a04:     	str	xzr, [sp, #0x80]
100796a08:     	b	0x100796bdc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2888>
100796a0c:     	ldr	q0, [x26, #0x60]
100796a10:     	stur	q0, [x29, #-0xe0]
100796a14:     	ldr	x8, [x26, #0x70]
100796a18:     	stur	x8, [x29, #-0xd0]
100796a1c:     	stp	xzr, xzr, [x26, #0x68]
100796a20:     	str	xzr, [x26, #0x60]
100796a24:     	ldr	x8, [x21]
100796a28:     	subs	x8, x8, #0x1
100796a2c:     	str	x8, [x21]
100796a30:     	b.ne	0x100796a44 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x26f0>
100796a34:     	ldr	x8, [x21, #0x8]
100796a38:     	ldr	x8, [x8, #0x30]
100796a3c:     	mov	x0, x21
100796a40:     	blr	x8
100796a44:     	str	xzr, [sp, #0x80]
100796a48:     	mov	w21, #0x43              ; =67
100796a4c:     	b	0x10079637c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2028>
100796a50:     	ldr	q0, [x26, #0x60]
100796a54:     	stur	q0, [x29, #-0xe0]
100796a58:     	ldr	x8, [x26, #0x70]
100796a5c:     	stur	x8, [x29, #-0xd0]
100796a60:     	stp	xzr, xzr, [x26, #0x68]
100796a64:     	str	xzr, [x26, #0x60]
100796a68:     	ldr	x8, [x21]
100796a6c:     	subs	x8, x8, #0x1
100796a70:     	str	x8, [x21]
100796a74:     	b.ne	0x100796a88 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2734>
100796a78:     	ldr	x8, [x21, #0x8]
100796a7c:     	ldr	x8, [x8, #0x30]
100796a80:     	mov	x0, x21
100796a84:     	blr	x8
100796a88:     	ldr	x8, [x25]
100796a8c:     	subs	x8, x8, #0x1
100796a90:     	str	x8, [x25]
100796a94:     	b.ne	0x100796ae0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x278c>
100796a98:     	ldr	x8, [x25, #0x8]
100796a9c:     	ldr	x8, [x8, #0x30]
100796aa0:     	mov	x0, x25
100796aa4:     	b	0x100796adc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2788>
100796aa8:     	ldr	q0, [x26, #0x60]
100796aac:     	stur	q0, [x29, #-0xe0]
100796ab0:     	ldr	x8, [x26, #0x70]
100796ab4:     	stur	x8, [x29, #-0xd0]
100796ab8:     	stp	xzr, xzr, [x26, #0x68]
100796abc:     	str	xzr, [x26, #0x60]
100796ac0:     	ldr	x8, [x21]
100796ac4:     	subs	x8, x8, #0x1
100796ac8:     	str	x8, [x21]
100796acc:     	b.ne	0x100796ae0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x278c>
100796ad0:     	ldr	x8, [x21, #0x8]
100796ad4:     	ldr	x8, [x8, #0x30]
100796ad8:     	mov	x0, x21
100796adc:     	blr	x8
100796ae0:     	str	xzr, [sp, #0x80]
100796ae4:     	mov	w21, #0x43              ; =67
100796ae8:     	b	0x100796374 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2020>
100796aec:     	ldr	x8, [x21, #0x8]
100796af0:     	ldr	x8, [x8, #0x30]
100796af4:     	mov	x0, x21
100796af8:     	blr	x8
100796afc:     	ldr	x8, [x22]
100796b00:     	subs	x8, x8, #0x1
100796b04:     	str	x8, [x22]
100796b08:     	b.ne	0x1007969f0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x269c>
100796b0c:     	ldr	x8, [x22, #0x8]
100796b10:     	ldr	x8, [x8, #0x30]
100796b14:     	mov	x0, x22
100796b18:     	blr	x8
100796b1c:     	ldr	x9, [sp, #0x50]
100796b20:     	ldr	x8, [x9]
100796b24:     	subs	x8, x8, #0x1
100796b28:     	str	x8, [x9]
100796b2c:     	b.ne	0x100796a04 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x26b0>
100796b30:     	ldr	x0, [sp, #0x50]
100796b34:     	ldr	x8, [x0, #0x8]
100796b38:     	ldr	x8, [x8, #0x30]
100796b3c:     	blr	x8
100796b40:     	b	0x100796a04 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x26b0>
100796b44:     	ldr	x8, [x21, #0x8]
100796b48:     	ldr	x8, [x8, #0x30]
100796b4c:     	mov	x0, x21
100796b50:     	blr	x8
100796b54:     	ldr	x8, [x22]
100796b58:     	subs	x8, x8, #0x1
100796b5c:     	str	x8, [x22]
100796b60:     	b.ne	0x100795eec <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1b98>
100796b64:     	ldr	x8, [x22, #0x8]
100796b68:     	ldr	x8, [x8, #0x30]
100796b6c:     	mov	x0, x22
100796b70:     	blr	x8
100796b74:     	ldr	x9, [sp, #0x50]
100796b78:     	ldr	x8, [x9]
100796b7c:     	subs	x8, x8, #0x1
100796b80:     	str	x8, [x9]
100796b84:     	b.ne	0x100795f00 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1bac>
100796b88:     	ldr	x0, [sp, #0x50]
100796b8c:     	ldr	x8, [x0, #0x8]
100796b90:     	ldr	x8, [x8, #0x30]
100796b94:     	blr	x8
100796b98:     	ldr	x8, [x20]
100796b9c:     	subs	x8, x8, #0x1
100796ba0:     	str	x8, [x20]
100796ba4:     	b.ne	0x100795f10 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1bbc>
100796ba8:     	ldr	x8, [x20, #0x8]
100796bac:     	ldr	x8, [x8, #0x30]
100796bb0:     	mov	x0, x20
100796bb4:     	blr	x8
100796bb8:     	ldr	x8, [sp, #0x80]
100796bbc:     	cbnz	x8, 0x100795f18 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1bc4>
100796bc0:     	str	xzr, [sp, #0x80]
100796bc4:     	ldr	q0, [x26, #0x60]
100796bc8:     	stur	q0, [x29, #-0xe0]
100796bcc:     	ldr	x8, [x26, #0x70]
100796bd0:     	stur	x8, [x29, #-0xd0]
100796bd4:     	stp	xzr, xzr, [x26, #0x68]
100796bd8:     	str	xzr, [x26, #0x60]
100796bdc:     	mov	w21, #0x36              ; =54
100796be0:     	ldur	q0, [x29, #-0xe0]
100796be4:     	stur	q0, [x29, #-0x100]
100796be8:     	ldur	x8, [x29, #-0xd0]
100796bec:     	stur	x8, [x29, #-0xf0]
100796bf0:     	stp	xzr, xzr, [x29, #-0xd8]
100796bf4:     	stur	xzr, [x29, #-0xe0]
100796bf8:     	ldr	x22, [x26, #0x140]
100796bfc:     	cbz	x22, 0x100796c0c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x28b8>
100796c00:     	ldr	x8, [x22]
100796c04:     	add	x8, x8, #0x1
100796c08:     	str	x8, [x22]
100796c0c:     	ldur	x25, [x29, #-0xf0]
100796c10:     	cbz	x25, 0x100796c3c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x28e8>
100796c14:     	cbz	w21, 0x100796c74 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2920>
100796c18:     	mov	x0, x28
100796c1c:     	mov	x1, x21
100796c20:     	bl	0x102443930 <_MAKE_TRACEBACK>
100796c24:     	mov	x20, x0
100796c28:     	str	x25, [x0, #0x10]
100796c2c:     	ldr	x8, [x25]
100796c30:     	add	x8, x8, #0x1
100796c34:     	str	x8, [x25]
100796c38:     	b	0x100796c4c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x28f8>
100796c3c:     	mov	x0, x28
100796c40:     	mov	x1, x21
100796c44:     	bl	0x102443930 <_MAKE_TRACEBACK>
100796c48:     	mov	x20, x0
100796c4c:     	ldur	x0, [x29, #-0xf0]
100796c50:     	cbz	x0, 0x100796c70 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x291c>
100796c54:     	ldr	x8, [x0]
100796c58:     	subs	x8, x8, #0x1
100796c5c:     	str	x8, [x0]
100796c60:     	b.ne	0x100796c70 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x291c>
100796c64:     	ldr	x8, [x0, #0x8]
100796c68:     	ldr	x8, [x8, #0x30]
100796c6c:     	blr	x8
100796c70:     	stur	x20, [x29, #-0xf0]
100796c74:     	sub	x1, x29, #0x100
100796c78:     	mov	x0, x26
100796c7c:     	bl	0x100793e98 <_PUBLISH_CURRENT_EXCEPTION>
100796c80:     	ldr	x8, [x26, #0x140]
100796c84:     	ldr	x1, [x8, #0x8]
100796c88:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100796c8c:     	ldr	x8, [x8, #0xc0]
100796c90:     	ldr	x2, [x8]
100796c94:     	mov	x0, x26
100796c98:     	bl	0x100793fd8 <_EXCEPTION_MATCH_BOOL>
100796c9c:     	mov	x23, x0
100796ca0:     	cbz	w0, 0x100796d3c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x29e8>
100796ca4:     	mov	x0, x26
100796ca8:     	ldr	x8, [x26, #0x140]
100796cac:     	ldr	x9, [x8, #0x8]
100796cb0:     	ldr	x10, [x8, #0x28]
100796cb4:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100796cb8:     	ldr	x11, [x11, #0x388]
100796cbc:     	cmp	x10, #0x0
100796cc0:     	csel	x10, x11, x10, eq
100796cc4:     	mov	w11, #0x35              ; =53
100796cc8:     	str	w11, [x28, #0x28]
100796ccc:     	stp	x9, x8, [x29, #-0xa0]
100796cd0:     	stur	x10, [x29, #-0x90]
100796cd4:     	sub	x2, x29, #0xa0
100796cd8:     	ldr	x1, [sp, #0x58]
100796cdc:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100796ce0:     	cbz	x0, 0x100796d1c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x29c8>
100796ce4:     	mov	x20, x0
100796ce8:     	bl	0x100793ac0 <_CHECK_IF_TRUE>
100796cec:     	mov	x21, x0
100796cf0:     	ldr	x8, [x20]
100796cf4:     	subs	x8, x8, #0x1
100796cf8:     	str	x8, [x20]
100796cfc:     	b.ne	0x100796d10 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x29bc>
100796d00:     	ldr	x8, [x20, #0x8]
100796d04:     	ldr	x8, [x8, #0x30]
100796d08:     	mov	x0, x20
100796d0c:     	blr	x8
100796d10:     	cbz	w21, 0x100796d3c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x29e8>
100796d14:     	cmn	w21, #0x1
100796d18:     	b.ne	0x100796e1c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2ac8>
100796d1c:     	ldr	q0, [x26, #0x60]
100796d20:     	stur	q0, [x29, #-0xe0]
100796d24:     	ldr	x8, [x26, #0x70]
100796d28:     	stur	x8, [x29, #-0xd0]
100796d2c:     	stp	xzr, xzr, [x26, #0x68]
100796d30:     	str	xzr, [x26, #0x60]
100796d34:     	mov	w21, #0x35              ; =53
100796d38:     	b	0x100796d6c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2a18>
100796d3c:     	sub	x1, x29, #0xe0
100796d40:     	mov	x0, x26
100796d44:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100796d48:     	tbz	w0, #0x0, 0x1007972bc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2f68>
100796d4c:     	mov	w21, #0x0               ; =0
100796d50:     	ldur	x8, [x29, #-0xd0]
100796d54:     	cbz	x8, 0x100796d6c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2a18>
100796d58:     	ldr	x9, [x8, #0x18]
100796d5c:     	cmp	x9, x28
100796d60:     	b.ne	0x100796d6c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2a18>
100796d64:     	ldr	w8, [x8, #0x24]
100796d68:     	str	w8, [x28, #0x28]
100796d6c:     	ldur	q0, [x29, #-0xe0]
100796d70:     	stur	q0, [x29, #-0xa0]
100796d74:     	ldur	x8, [x29, #-0xd0]
100796d78:     	stur	x8, [x29, #-0x90]
100796d7c:     	stp	xzr, xzr, [x29, #-0xd8]
100796d80:     	stur	xzr, [x29, #-0xe0]
100796d84:     	ldr	x0, [x26, #0x140]
100796d88:     	str	x22, [x26, #0x140]
100796d8c:     	cbz	x0, 0x100796dac <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2a58>
100796d90:     	ldr	x8, [x0]
100796d94:     	subs	x8, x8, #0x1
100796d98:     	str	x8, [x0]
100796d9c:     	b.ne	0x100796dac <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2a58>
100796da0:     	ldr	x8, [x0, #0x8]
100796da4:     	ldr	x8, [x8, #0x30]
100796da8:     	blr	x8
100796dac:     	ldur	q0, [x29, #-0xa0]
100796db0:     	str	q0, [sp, #0x140]
100796db4:     	ldur	x8, [x29, #-0x90]
100796db8:     	str	x8, [sp, #0x150]
100796dbc:     	stp	xzr, xzr, [x29, #-0xd8]
100796dc0:     	stur	xzr, [x29, #-0xe0]
100796dc4:     	cbz	w23, 0x100796ddc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2a88>
100796dc8:     	ldur	q0, [x29, #-0xa0]
100796dcc:     	stur	q0, [x29, #-0xe0]
100796dd0:     	ldur	x8, [x29, #-0x90]
100796dd4:     	stur	x8, [x29, #-0xd0]
100796dd8:     	b	0x1007962a0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1f4c>
100796ddc:     	mov	w8, #0x35               ; =53
100796de0:     	str	w8, [x28, #0x28]
100796de4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100796de8:     	ldr	x2, [x8, #0x100]
100796dec:     	mov	x0, x26
100796df0:     	ldr	x1, [sp, #0x58]
100796df4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100796df8:     	cbz	x0, 0x100796e84 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2b30>
100796dfc:     	ldr	x8, [x0]
100796e00:     	subs	x8, x8, #0x1
100796e04:     	str	x8, [x0]
100796e08:     	b.ne	0x100796dc8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2a74>
100796e0c:     	ldr	x8, [x0, #0x8]
100796e10:     	ldr	x8, [x8, #0x30]
100796e14:     	blr	x8
100796e18:     	b	0x100796dc8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2a74>
100796e1c:     	ldr	x0, [x26, #0x140]
100796e20:     	str	x22, [x26, #0x140]
100796e24:     	cbz	x0, 0x100796e44 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2af0>
100796e28:     	ldr	x8, [x0]
100796e2c:     	subs	x8, x8, #0x1
100796e30:     	str	x8, [x0]
100796e34:     	b.ne	0x100796e44 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2af0>
100796e38:     	ldr	x8, [x0, #0x8]
100796e3c:     	ldr	x8, [x8, #0x30]
100796e40:     	blr	x8
100796e44:     	ldr	x9, [sp, #0x68]
100796e48:     	ldr	x8, [x9]
100796e4c:     	subs	x8, x8, #0x1
100796e50:     	str	x8, [x9]
100796e54:     	b.eq	0x100796ea8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2b54>
100796e58:     	ldr	x9, [sp, #0x60]
100796e5c:     	ldr	x8, [x9]
100796e60:     	subs	x8, x8, #0x1
100796e64:     	str	x8, [x9]
100796e68:     	b.eq	0x100796ecc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2b78>
100796e6c:     	ldr	x9, [sp, #0x58]
100796e70:     	ldr	x8, [x9]
100796e74:     	subs	x8, x8, #0x1
100796e78:     	str	x8, [x9]
100796e7c:     	b.ne	0x1007963f4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x20a0>
100796e80:     	b	0x100796ef0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2b9c>
100796e84:     	ldr	q0, [x26, #0x60]
100796e88:     	stur	q0, [x29, #-0xe0]
100796e8c:     	ldr	x8, [x26, #0x70]
100796e90:     	stur	x8, [x29, #-0xd0]
100796e94:     	stp	xzr, xzr, [x26, #0x68]
100796e98:     	str	xzr, [x26, #0x60]
100796e9c:     	add	x0, sp, #0x140
100796ea0:     	bl	0x10079410c <_RELEASE_ERROR_OCCURRED_STATE>
100796ea4:     	b	0x10079629c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x1f48>
100796ea8:     	ldr	x0, [sp, #0x68]
100796eac:     	ldr	x8, [x0, #0x8]
100796eb0:     	ldr	x8, [x8, #0x30]
100796eb4:     	blr	x8
100796eb8:     	ldr	x9, [sp, #0x60]
100796ebc:     	ldr	x8, [x9]
100796ec0:     	subs	x8, x8, #0x1
100796ec4:     	str	x8, [x9]
100796ec8:     	b.ne	0x100796e6c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2b18>
100796ecc:     	ldr	x0, [sp, #0x60]
100796ed0:     	ldr	x8, [x0, #0x8]
100796ed4:     	ldr	x8, [x8, #0x30]
100796ed8:     	blr	x8
100796edc:     	ldr	x9, [sp, #0x58]
100796ee0:     	ldr	x8, [x9]
100796ee4:     	subs	x8, x8, #0x1
100796ee8:     	str	x8, [x9]
100796eec:     	b.ne	0x1007963f4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x20a0>
100796ef0:     	ldr	x0, [sp, #0x58]
100796ef4:     	ldr	x8, [x0, #0x8]
100796ef8:     	ldr	x8, [x8, #0x30]
100796efc:     	blr	x8
100796f00:     	b	0x1007963f4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x20a0>
100796f04:     	ldr	q0, [x26, #0x60]
100796f08:     	stur	q0, [x29, #-0xe0]
100796f0c:     	ldr	x8, [x26, #0x70]
100796f10:     	stur	x8, [x29, #-0xd0]
100796f14:     	stp	xzr, xzr, [x26, #0x68]
100796f18:     	str	xzr, [x26, #0x60]
100796f1c:     	mov	w21, #0x3c              ; =60
100796f20:     	b	0x100796be0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x288c>
100796f24:     	mov	x25, x26
100796f28:     	ldr	q0, [x25, #0x60]!
100796f2c:     	stur	q0, [x29, #-0xe0]
100796f30:     	ldr	x8, [x25, #0x10]
100796f34:     	stp	xzr, xzr, [x25]
100796f38:     	str	xzr, [x25, #0x10]
100796f3c:     	stur	x8, [x29, #-0xb0]
100796f40:     	ldur	q0, [x29, #-0xe0]
100796f44:     	stur	q0, [x29, #-0xc0]
100796f48:     	stp	xzr, xzr, [x29, #-0xd8]
100796f4c:     	stur	xzr, [x29, #-0xe0]
100796f50:     	ldr	x23, [x25, #0xe0]
100796f54:     	cbz	x23, 0x100796f64 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2c10>
100796f58:     	ldr	x8, [x23]
100796f5c:     	add	x8, x8, #0x1
100796f60:     	str	x8, [x23]
100796f64:     	ldur	x21, [x29, #-0xb0]
100796f68:     	mov	x0, x28
100796f6c:     	mov	w1, #0x38               ; =56
100796f70:     	bl	0x102443930 <_MAKE_TRACEBACK>
100796f74:     	mov	x20, x0
100796f78:     	cbz	x21, 0x100796f8c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2c38>
100796f7c:     	str	x21, [x20, #0x10]
100796f80:     	ldr	x8, [x21]
100796f84:     	add	x8, x8, #0x1
100796f88:     	str	x8, [x21]
100796f8c:     	ldur	x0, [x29, #-0xb0]
100796f90:     	cbz	x0, 0x100796fb0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2c5c>
100796f94:     	ldr	x8, [x0]
100796f98:     	subs	x8, x8, #0x1
100796f9c:     	str	x8, [x0]
100796fa0:     	b.ne	0x100796fb0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2c5c>
100796fa4:     	ldr	x8, [x0, #0x8]
100796fa8:     	ldr	x8, [x8, #0x30]
100796fac:     	blr	x8
100796fb0:     	stur	x20, [x29, #-0xb0]
100796fb4:     	sub	x1, x29, #0xc0
100796fb8:     	mov	x0, x26
100796fbc:     	bl	0x100793e98 <_PUBLISH_CURRENT_EXCEPTION>
100796fc0:     	ldr	x8, [x26, #0x140]
100796fc4:     	ldr	x1, [x8, #0x8]
100796fc8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100796fcc:     	ldr	x8, [x8, #0xe0]
100796fd0:     	ldr	x2, [x8]
100796fd4:     	mov	x0, x26
100796fd8:     	bl	0x100793fd8 <_EXCEPTION_MATCH_BOOL>
100796fdc:     	cbz	w0, 0x100797168 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2e14>
100796fe0:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100796fe4:     	ldr	x2, [x8, #0x98]
100796fe8:     	mov	x0, x26
100796fec:     	ldr	x1, [sp, #0x88]
100796ff0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100796ff4:     	cbz	x0, 0x10079724c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2ef8>
100796ff8:     	mov	x21, x0
100796ffc:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100797000:     	ldr	x2, [x8, #0x1d0]
100797004:     	mov	x0, x26
100797008:     	mov	x1, x21
10079700c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100797010:     	mov	x20, x0
100797014:     	ldr	x8, [x21]
100797018:     	subs	x8, x8, #0x1
10079701c:     	str	x8, [x21]
100797020:     	b.ne	0x100797034 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2ce0>
100797024:     	ldr	x8, [x21, #0x8]
100797028:     	ldr	x8, [x8, #0x30]
10079702c:     	mov	x0, x21
100797030:     	blr	x8
100797034:     	cbz	x20, 0x10079724c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2ef8>
100797038:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079703c:     	ldr	x2, [x8, #0x1d8]
100797040:     	mov	x0, x26
100797044:     	ldr	x1, [sp, #0x80]
100797048:     	bl	0x1007973e0 <_LOOKUP_SUBSCRIPT>
10079704c:     	cbz	x0, 0x1007971dc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2e88>
100797050:     	mov	x21, x0
100797054:     	mov	w8, #0x3a               ; =58
100797058:     	str	w8, [x28, #0x28]
10079705c:     	ldr	x8, [sp, #0x90]
100797060:     	stp	x8, x0, [x29, #-0x80]
100797064:     	sub	x2, x29, #0x80
100797068:     	mov	x0, x26
10079706c:     	mov	x1, x20
100797070:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100797074:     	mov	x22, x0
100797078:     	ldr	x8, [x20]
10079707c:     	subs	x8, x8, #0x1
100797080:     	str	x8, [x20]
100797084:     	b.eq	0x100797218 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2ec4>
100797088:     	ldr	x8, [x21]
10079708c:     	subs	x8, x8, #0x1
100797090:     	str	x8, [x21]
100797094:     	b.eq	0x100797238 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2ee4>
100797098:     	cbz	x22, 0x10079724c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2ef8>
10079709c:     	ldr	x8, [x22]
1007970a0:     	subs	x8, x8, #0x1
1007970a4:     	str	x8, [x22]
1007970a8:     	b.ne	0x1007970bc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2d68>
1007970ac:     	ldr	x8, [x22, #0x8]
1007970b0:     	ldr	x8, [x8, #0x30]
1007970b4:     	mov	x0, x22
1007970b8:     	blr	x8
1007970bc:     	sub	x1, x29, #0xe0
1007970c0:     	mov	x0, x26
1007970c4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007970c8:     	tbnz	w0, #0x0, 0x100797178 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2e24>
1007970cc:     	mov	w21, #0x3b              ; =59
1007970d0:     	ldur	x8, [x29, #-0xd0]
1007970d4:     	cbnz	x8, 0x100797184 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2e30>
1007970d8:     	b	0x100797268 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2f14>
1007970dc:     	ldr	x8, [x21, #0x8]
1007970e0:     	ldr	x8, [x8, #0x30]
1007970e4:     	mov	x0, x21
1007970e8:     	blr	x8
1007970ec:     	ldr	x8, [x25]
1007970f0:     	subs	x8, x8, #0x1
1007970f4:     	str	x8, [x25]
1007970f8:     	b.ne	0x1007967ec <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2498>
1007970fc:     	ldr	x8, [x25, #0x8]
100797100:     	ldr	x8, [x8, #0x30]
100797104:     	mov	x0, x25
100797108:     	blr	x8
10079710c:     	ldr	x8, [x20]
100797110:     	subs	x8, x8, #0x1
100797114:     	str	x8, [x20]
100797118:     	b.ne	0x1007967fc <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x24a8>
10079711c:     	ldr	x8, [x20, #0x8]
100797120:     	ldr	x8, [x8, #0x30]
100797124:     	mov	x0, x20
100797128:     	blr	x8
10079712c:     	ldr	x8, [sp, #0x80]
100797130:     	cbnz	x8, 0x1007963f4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x20a0>
100797134:     	str	xzr, [sp, #0x80]
100797138:     	mov	x22, x26
10079713c:     	ldr	q0, [x26, #0x60]
100797140:     	stur	q0, [x29, #-0xe0]
100797144:     	ldr	x8, [x26, #0x70]
100797148:     	stur	x8, [x29, #-0xd0]
10079714c:     	stp	xzr, xzr, [x26, #0x68]
100797150:     	str	xzr, [x26, #0x60]
100797154:     	mov	w21, #0x43              ; =67
100797158:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10079715c:     	ldr	x25, [x25, #0x170]
100797160:     	ldr	x19, [sp, #0x70]
100797164:     	b	0x100794c28 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x8d4>
100797168:     	sub	x1, x29, #0xe0
10079716c:     	mov	x0, x26
100797170:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100797174:     	tbz	w0, #0x0, 0x1007972ec <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2f98>
100797178:     	mov	w21, #0x0               ; =0
10079717c:     	ldur	x8, [x29, #-0xd0]
100797180:     	cbz	x8, 0x100797268 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2f14>
100797184:     	ldr	x9, [x8, #0x18]
100797188:     	cmp	x9, x28
10079718c:     	b.ne	0x100797268 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2f14>
100797190:     	ldr	w8, [x8, #0x24]
100797194:     	str	w8, [x28, #0x28]
100797198:     	b	0x100797268 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2f14>
10079719c:     	mov	x8, x26
1007971a0:     	ldr	x11, [x8, #0x60]!
1007971a4:     	ldp	x9, x10, [x26, #0x68]
1007971a8:     	stp	x11, x9, [x29, #-0xe0]
1007971ac:     	stur	x10, [x29, #-0xd0]
1007971b0:     	stp	xzr, xzr, [x8, #0x8]
1007971b4:     	str	xzr, [x8]
1007971b8:     	ldr	x8, [x25]
1007971bc:     	subs	x8, x8, #0x1
1007971c0:     	str	x8, [x25]
1007971c4:     	b.ne	0x1007972e4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2f90>
1007971c8:     	ldr	x8, [x25, #0x8]
1007971cc:     	ldr	x8, [x8, #0x30]
1007971d0:     	mov	x0, x25
1007971d4:     	blr	x8
1007971d8:     	b	0x1007972e4 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2f90>
1007971dc:     	ldr	q0, [x26, #0x60]
1007971e0:     	stur	q0, [x29, #-0xe0]
1007971e4:     	ldr	x8, [x26, #0x70]
1007971e8:     	stur	x8, [x29, #-0xd0]
1007971ec:     	stp	xzr, xzr, [x25, #0x8]
1007971f0:     	str	xzr, [x25]
1007971f4:     	ldr	x8, [x20]
1007971f8:     	subs	x8, x8, #0x1
1007971fc:     	str	x8, [x20]
100797200:     	b.ne	0x100797264 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2f10>
100797204:     	ldr	x8, [x20, #0x8]
100797208:     	ldr	x8, [x8, #0x30]
10079720c:     	mov	x0, x20
100797210:     	blr	x8
100797214:     	b	0x100797264 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2f10>
100797218:     	ldr	x8, [x20, #0x8]
10079721c:     	ldr	x8, [x8, #0x30]
100797220:     	mov	x0, x20
100797224:     	blr	x8
100797228:     	ldr	x8, [x21]
10079722c:     	subs	x8, x8, #0x1
100797230:     	str	x8, [x21]
100797234:     	b.ne	0x100797098 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2d44>
100797238:     	ldr	x8, [x21, #0x8]
10079723c:     	ldr	x8, [x8, #0x30]
100797240:     	mov	x0, x21
100797244:     	blr	x8
100797248:     	cbnz	x22, 0x10079709c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2d48>
10079724c:     	ldr	q0, [x26, #0x60]
100797250:     	stur	q0, [x29, #-0xe0]
100797254:     	ldr	x8, [x26, #0x70]
100797258:     	stur	x8, [x29, #-0xd0]
10079725c:     	stp	xzr, xzr, [x25, #0x8]
100797260:     	str	xzr, [x25]
100797264:     	mov	w21, #0x3a              ; =58
100797268:     	ldur	q0, [x29, #-0xe0]
10079726c:     	stur	q0, [x29, #-0x80]
100797270:     	ldur	x8, [x29, #-0xd0]
100797274:     	stur	x8, [x29, #-0x70]
100797278:     	stp	xzr, xzr, [x29, #-0xd8]
10079727c:     	stur	xzr, [x29, #-0xe0]
100797280:     	ldr	x0, [x26, #0x140]
100797284:     	str	x23, [x26, #0x140]
100797288:     	cbz	x0, 0x1007972a8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2f54>
10079728c:     	ldr	x8, [x0]
100797290:     	subs	x8, x8, #0x1
100797294:     	str	x8, [x0]
100797298:     	b.ne	0x1007972a8 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2f54>
10079729c:     	ldr	x8, [x0, #0x8]
1007972a0:     	ldr	x8, [x8, #0x30]
1007972a4:     	blr	x8
1007972a8:     	ldur	q0, [x29, #-0x80]
1007972ac:     	stur	q0, [x29, #-0xe0]
1007972b0:     	ldur	x8, [x29, #-0x70]
1007972b4:     	stur	x8, [x29, #-0xd0]
1007972b8:     	b	0x100796be0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x288c>
1007972bc:     	mov	w21, #0x35              ; =53
1007972c0:     	ldur	x8, [x29, #-0xd0]
1007972c4:     	cbnz	x8, 0x100796d58 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2a04>
1007972c8:     	b	0x100796d6c <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2a18>
1007972cc:     	ldr	q0, [x26, #0x60]
1007972d0:     	stur	q0, [x29, #-0xe0]
1007972d4:     	ldr	x8, [x26, #0x70]
1007972d8:     	stur	x8, [x29, #-0xd0]
1007972dc:     	stp	xzr, xzr, [x26, #0x68]
1007972e0:     	str	xzr, [x26, #0x60]
1007972e4:     	mov	w21, #0x3d              ; =61
1007972e8:     	b	0x100796be0 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x288c>
1007972ec:     	mov	w21, #0x37              ; =55
1007972f0:     	ldur	x8, [x29, #-0xd0]
1007972f4:     	cbnz	x8, 0x100797184 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2e30>
1007972f8:     	b	0x100797268 <_impl_backend$services$canvas_mcp_route_service$$$function__3_handle_post+0x2f14>

0000000100797718 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close>:
100797718:     	sub	sp, sp, #0x120
10079771c:     	stp	x28, x27, [sp, #0xc0]
100797720:     	stp	x26, x25, [sp, #0xd0]
100797724:     	stp	x24, x23, [sp, #0xe0]
100797728:     	stp	x22, x21, [sp, #0xf0]
10079772c:     	stp	x20, x19, [sp, #0x100]
100797730:     	stp	x29, x30, [sp, #0x110]
100797734:     	add	x29, sp, #0x110
100797738:     	mov	x20, x0
10079773c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100797740:     	ldr	x8, [x8, #0x10]
100797744:     	ldr	x8, [x8]
100797748:     	stur	x8, [x29, #-0x60]
10079774c:     	ldr	x19, [x2]
100797750:     	stp	xzr, xzr, [sp, #0x70]
100797754:     	str	xzr, [sp, #0x80]
100797758:     	adrp	x26, 0x102602000 <__MergedGlobals.79>
10079775c:     	ldr	x21, [x26, #0x88]
100797760:     	cbz	x21, 0x1007977a0 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x88>
100797764:     	ldr	x8, [x21]
100797768:     	cmp	x8, #0x2
10079776c:     	b.lt	0x10079777c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x64>
100797770:     	sub	x8, x8, #0x1
100797774:     	str	x8, [x21]
100797778:     	b	0x1007977a0 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x88>
10079777c:     	ldr	x9, [x21, #0x10]
100797780:     	cbz	x9, 0x1007977c8 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xb0>
100797784:     	subs	x8, x8, #0x1
100797788:     	str	x8, [x21]
10079778c:     	b.ne	0x1007977a0 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x88>
100797790:     	ldr	x8, [x21, #0x8]
100797794:     	ldr	x8, [x8, #0x30]
100797798:     	mov	x0, x21
10079779c:     	blr	x8
1007977a0:     	adrp	x22, 0x102602000 <__MergedGlobals.79>
1007977a4:     	add	x22, x22, #0x28
1007977a8:     	ldr	x1, [x22]
1007977ac:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007977b0:     	ldr	x2, [x8, #0xa60]
1007977b4:     	mov	x0, x20
1007977b8:     	mov	w3, #0x8                ; =8
1007977bc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007977c0:     	mov	x21, x0
1007977c4:     	str	x0, [x22, #0x60]
1007977c8:     	ldr	x9, [x20, #0x38]
1007977cc:     	add	x10, x21, #0x58
1007977d0:     	ldr	x8, [x9, #0x8]
1007977d4:     	str	x8, [x21, #0x88]
1007977d8:     	str	x10, [x9, #0x8]
1007977dc:     	cbz	x8, 0x100797828 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x110>
1007977e0:     	ldrb	w9, [x8, #0x45]
1007977e4:     	cmp	w9, #0x1
1007977e8:     	b.eq	0x100797808 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xf0>
1007977ec:     	ldr	x9, [x8, #0x38]
1007977f0:     	ldr	x10, [x8, #0x20]
1007977f4:     	ldrsw	x11, [x10, #0xa8]
1007977f8:     	add	x10, x10, x11, lsl #1
1007977fc:     	add	x10, x10, #0xb8
100797800:     	cmp	x9, x10
100797804:     	b.lo	0x100797828 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x110>
100797808:     	ldr	x9, [x21, #0x80]
10079780c:     	cbz	x9, 0x100797828 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x110>
100797810:     	ldr	x8, [x8, #0x28]
100797814:     	str	x8, [x9, #0x10]
100797818:     	cbz	x8, 0x100797828 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x110>
10079781c:     	ldr	x9, [x8]
100797820:     	add	x9, x9, #0x1
100797824:     	str	x9, [x8]
100797828:     	str	wzr, [x21, #0x40]
10079782c:     	ldr	x8, [x21]
100797830:     	add	x8, x8, #0x1
100797834:     	str	x8, [x21]
100797838:     	adrp	x28, 0x102602000 <__MergedGlobals.79>
10079783c:     	ldr	x2, [x28, #0x98]
100797840:     	mov	x0, x20
100797844:     	mov	x1, x19
100797848:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079784c:     	cbz	x0, 0x100797a40 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x328>
100797850:     	mov	x23, x0
100797854:     	adrp	x24, 0x102602000 <__MergedGlobals.79>
100797858:     	ldr	x2, [x24, #0xf0]
10079785c:     	mov	x0, x20
100797860:     	mov	x1, x23
100797864:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100797868:     	mov	x22, x0
10079786c:     	ldr	x8, [x23]
100797870:     	subs	x8, x8, #0x1
100797874:     	str	x8, [x23]
100797878:     	b.eq	0x100797a2c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x314>
10079787c:     	cbz	x22, 0x100797a40 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x328>
100797880:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100797884:     	add	x25, x25, #0xf78
100797888:     	ldr	x2, [x25, #0xb0]
10079788c:     	mov	x0, x20
100797890:     	mov	x1, x22
100797894:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100797898:     	mov	x23, x0
10079789c:     	cbz	x0, 0x100797ca0 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x588>
1007978a0:     	mov	w8, #0x4f               ; =79
1007978a4:     	str	w8, [x21, #0x28]
1007978a8:     	mov	x0, x20
1007978ac:     	mov	x1, x23
1007978b0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007978b4:     	mov	x27, x0
1007978b8:     	ldr	x8, [x23]
1007978bc:     	subs	x8, x8, #0x1
1007978c0:     	str	x8, [x23]
1007978c4:     	b.eq	0x100797ca8 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x590>
1007978c8:     	cbz	x27, 0x100797cbc <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x5a4>
1007978cc:     	ldr	x2, [x25, #0xb8]
1007978d0:     	mov	x0, x20
1007978d4:     	mov	x1, x22
1007978d8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1007978dc:     	mov	x23, x0
1007978e0:     	cbz	x0, 0x100797cc0 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x5a8>
1007978e4:     	ldr	x2, [x28, #0x98]
1007978e8:     	mov	x0, x20
1007978ec:     	mov	x1, x19
1007978f0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007978f4:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007978f8:     	ldr	x25, [x25, #0x388]
1007978fc:     	str	x27, [sp, #0x8]
100797900:     	cbz	x0, 0x100797ce0 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x5c8>
100797904:     	mov	x26, x0
100797908:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
10079790c:     	ldr	x2, [x8, #0xf8]
100797910:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100797914:     	ldr	x3, [x3, #0x388]
100797918:     	mov	x0, x20
10079791c:     	mov	x1, x26
100797920:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100797924:     	mov	x27, x0
100797928:     	ldr	x8, [x26]
10079792c:     	subs	x8, x8, #0x1
100797930:     	str	x8, [x26]
100797934:     	b.ne	0x100797948 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x230>
100797938:     	ldr	x8, [x26, #0x8]
10079793c:     	ldr	x8, [x8, #0x30]
100797940:     	mov	x0, x26
100797944:     	blr	x8
100797948:     	tbz	w27, #0x0, 0x100797ce0 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x5c8>
10079794c:     	ldr	x2, [x28, #0x98]
100797950:     	mov	x0, x20
100797954:     	mov	x1, x19
100797958:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079795c:     	cbz	x0, 0x100797cf4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x5dc>
100797960:     	mov	x27, x0
100797964:     	ldr	x2, [x24, #0xf0]
100797968:     	mov	x0, x20
10079796c:     	mov	x1, x27
100797970:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100797974:     	mov	x26, x0
100797978:     	ldr	x8, [x27]
10079797c:     	subs	x8, x8, #0x1
100797980:     	str	x8, [x27]
100797984:     	b.ne	0x100797998 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x280>
100797988:     	ldr	x8, [x27, #0x8]
10079798c:     	ldr	x8, [x8, #0x30]
100797990:     	mov	x0, x27
100797994:     	blr	x8
100797998:     	ldr	x27, [sp, #0x8]
10079799c:     	cbz	x26, 0x100797cf4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x5dc>
1007979a0:     	mov	w8, #0x51               ; =81
1007979a4:     	str	w8, [x21, #0x28]
1007979a8:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
1007979ac:     	ldr	x2, [x8, #0x268]
1007979b0:     	mov	x0, x20
1007979b4:     	mov	x1, x26
1007979b8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007979bc:     	ldr	x8, [x26]
1007979c0:     	subs	x8, x8, #0x1
1007979c4:     	str	x8, [x26]
1007979c8:     	b.ne	0x1007979e4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x2cc>
1007979cc:     	ldr	x8, [x26, #0x8]
1007979d0:     	ldr	x8, [x8, #0x30]
1007979d4:     	mov	x24, x0
1007979d8:     	mov	x0, x26
1007979dc:     	blr	x8
1007979e0:     	mov	x0, x24
1007979e4:     	cbz	x0, 0x100797cf4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x5dc>
1007979e8:     	ldr	x8, [x0]
1007979ec:     	subs	x8, x8, #0x1
1007979f0:     	str	x8, [x0]
1007979f4:     	adrp	x26, 0x102602000 <__MergedGlobals.79>
1007979f8:     	b.ne	0x100797a08 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x2f0>
1007979fc:     	ldr	x8, [x0, #0x8]
100797a00:     	ldr	x8, [x8, #0x30]
100797a04:     	blr	x8
100797a08:     	mov	w8, #0x4f               ; =79
100797a0c:     	str	w8, [x21, #0x28]
100797a10:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100797a14:     	ldr	x2, [x8, #0x100]
100797a18:     	mov	x0, x20
100797a1c:     	mov	x1, x23
100797a20:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100797a24:     	cbnz	x0, 0x100798040 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x928>
100797a28:     	b	0x100797cc0 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x5a8>
100797a2c:     	ldr	x8, [x23, #0x8]
100797a30:     	ldr	x8, [x8, #0x30]
100797a34:     	mov	x0, x23
100797a38:     	blr	x8
100797a3c:     	cbnz	x22, 0x100797880 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x168>
100797a40:     	ldr	q0, [x20, #0x60]
100797a44:     	str	q0, [sp, #0x70]
100797a48:     	ldr	x8, [x20, #0x70]
100797a4c:     	str	x8, [sp, #0x80]
100797a50:     	stp	xzr, xzr, [x20, #0x68]
100797a54:     	str	xzr, [x20, #0x60]
100797a58:     	str	x8, [sp, #0x20]
100797a5c:     	ldr	q0, [sp, #0x70]
100797a60:     	str	q0, [sp, #0x10]
100797a64:     	mov	w25, #0x4f              ; =79
100797a68:     	ldr	q0, [sp, #0x10]
100797a6c:     	str	q0, [sp, #0x70]
100797a70:     	ldr	x8, [sp, #0x20]
100797a74:     	str	x8, [sp, #0x80]
100797a78:     	ldr	x22, [sp, #0x80]
100797a7c:     	cbz	x22, 0x100797ab4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x39c>
100797a80:     	ldr	x8, [x22, #0x18]
100797a84:     	cmp	x8, x21
100797a88:     	b.eq	0x100797af4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x3dc>
100797a8c:     	mov	x0, x21
100797a90:     	mov	x1, x25
100797a94:     	bl	0x102443930 <_MAKE_TRACEBACK>
100797a98:     	str	x22, [x0, #0x10]
100797a9c:     	ldr	x8, [x22]
100797aa0:     	add	x8, x8, #0x1
100797aa4:     	str	x8, [x22]
100797aa8:     	ldr	x8, [sp, #0x80]
100797aac:     	cbnz	x8, 0x100797ac8 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x3b0>
100797ab0:     	b	0x100797af0 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x3d8>
100797ab4:     	mov	x0, x21
100797ab8:     	mov	x1, x25
100797abc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100797ac0:     	ldr	x8, [sp, #0x80]
100797ac4:     	cbz	x8, 0x100797af0 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x3d8>
100797ac8:     	ldr	x9, [x8]
100797acc:     	subs	x9, x9, #0x1
100797ad0:     	str	x9, [x8]
100797ad4:     	b.ne	0x100797af0 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x3d8>
100797ad8:     	ldr	x9, [x8, #0x8]
100797adc:     	ldr	x9, [x9, #0x30]
100797ae0:     	mov	x22, x0
100797ae4:     	mov	x0, x8
100797ae8:     	blr	x9
100797aec:     	mov	x0, x22
100797af0:     	str	x0, [sp, #0x80]
100797af4:     	str	x19, [sp]
100797af8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100797afc:     	add	x1, x1, #0xb26
100797b00:     	mov	x0, x21
100797b04:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100797b08:     	ldr	x0, [x26, #0x88]
100797b0c:     	cmp	x21, x0
100797b10:     	b.ne	0x100797b34 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x41c>
100797b14:     	ldr	x8, [x0]
100797b18:     	subs	x8, x8, #0x1
100797b1c:     	str	x8, [x0]
100797b20:     	b.ne	0x100797b30 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x418>
100797b24:     	ldr	x8, [x0, #0x8]
100797b28:     	ldr	x8, [x8, #0x30]
100797b2c:     	blr	x8
100797b30:     	str	xzr, [x26, #0x88]
100797b34:     	ldr	x8, [x20, #0x38]
100797b38:     	ldr	x9, [x8, #0x8]
100797b3c:     	ldp	x21, x9, [x9, #0x28]
100797b40:     	str	x9, [x8, #0x8]
100797b44:     	mov	w8, #-0x1               ; =-1
100797b48:     	str	w8, [x21, #0x40]
100797b4c:     	ldr	x0, [x21, #0x10]
100797b50:     	cbz	x0, 0x100797b68 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x450>
100797b54:     	str	xzr, [x21, #0x10]
100797b58:     	ldr	x8, [x0]
100797b5c:     	subs	x8, x8, #0x1
100797b60:     	str	x8, [x0]
100797b64:     	b.eq	0x100797c4c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x534>
100797b68:     	ldr	x8, [x21]
100797b6c:     	subs	x8, x8, #0x1
100797b70:     	str	x8, [x21]
100797b74:     	b.eq	0x100797c68 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x550>
100797b78:     	str	xzr, [x21, #0x88]
100797b7c:     	ldr	x8, [x19]
100797b80:     	subs	x8, x8, #0x1
100797b84:     	str	x8, [x19]
100797b88:     	b.eq	0x100797c8c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x574>
100797b8c:     	ldr	x8, [sp, #0x80]
100797b90:     	ldp	x0, x21, [x20, #0x60]
100797b94:     	ldr	x19, [x20, #0x70]
100797b98:     	ldr	q0, [sp, #0x70]
100797b9c:     	str	q0, [x20, #0x60]
100797ba0:     	str	x8, [x20, #0x70]
100797ba4:     	cbz	x0, 0x100797bc4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x4ac>
100797ba8:     	ldr	x8, [x0]
100797bac:     	subs	x8, x8, #0x1
100797bb0:     	str	x8, [x0]
100797bb4:     	b.ne	0x100797bc4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x4ac>
100797bb8:     	ldr	x8, [x0, #0x8]
100797bbc:     	ldr	x8, [x8, #0x30]
100797bc0:     	blr	x8
100797bc4:     	cbz	x21, 0x100797be8 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x4d0>
100797bc8:     	ldr	x8, [x21]
100797bcc:     	subs	x8, x8, #0x1
100797bd0:     	str	x8, [x21]
100797bd4:     	b.ne	0x100797be8 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x4d0>
100797bd8:     	ldr	x8, [x21, #0x8]
100797bdc:     	ldr	x8, [x8, #0x30]
100797be0:     	mov	x0, x21
100797be4:     	blr	x8
100797be8:     	mov	x25, #0x0               ; =0
100797bec:     	cbz	x19, 0x100797c10 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x4f8>
100797bf0:     	ldr	x8, [x19]
100797bf4:     	subs	x8, x8, #0x1
100797bf8:     	str	x8, [x19]
100797bfc:     	b.ne	0x100797c10 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x4f8>
100797c00:     	ldr	x8, [x19, #0x8]
100797c04:     	ldr	x8, [x8, #0x30]
100797c08:     	mov	x0, x19
100797c0c:     	blr	x8
100797c10:     	ldur	x8, [x29, #-0x60]
100797c14:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100797c18:     	ldr	x9, [x9, #0x10]
100797c1c:     	ldr	x9, [x9]
100797c20:     	cmp	x9, x8
100797c24:     	b.ne	0x10079837c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xc64>
100797c28:     	mov	x0, x25
100797c2c:     	ldp	x29, x30, [sp, #0x110]
100797c30:     	ldp	x20, x19, [sp, #0x100]
100797c34:     	ldp	x22, x21, [sp, #0xf0]
100797c38:     	ldp	x24, x23, [sp, #0xe0]
100797c3c:     	ldp	x26, x25, [sp, #0xd0]
100797c40:     	ldp	x28, x27, [sp, #0xc0]
100797c44:     	add	sp, sp, #0x120
100797c48:     	ret
100797c4c:     	ldr	x8, [x0, #0x8]
100797c50:     	ldr	x8, [x8, #0x30]
100797c54:     	blr	x8
100797c58:     	ldr	x8, [x21]
100797c5c:     	subs	x8, x8, #0x1
100797c60:     	str	x8, [x21]
100797c64:     	b.ne	0x100797b78 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x460>
100797c68:     	ldr	x8, [x21, #0x8]
100797c6c:     	ldr	x8, [x8, #0x30]
100797c70:     	mov	x0, x21
100797c74:     	blr	x8
100797c78:     	str	xzr, [x21, #0x88]
100797c7c:     	ldr	x8, [x19]
100797c80:     	subs	x8, x8, #0x1
100797c84:     	str	x8, [x19]
100797c88:     	b.ne	0x100797b8c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x474>
100797c8c:     	ldr	x8, [x19, #0x8]
100797c90:     	ldr	x8, [x8, #0x30]
100797c94:     	mov	x0, x19
100797c98:     	blr	x8
100797c9c:     	b	0x100797b8c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x474>
100797ca0:     	mov	x27, #0x0               ; =0
100797ca4:     	b	0x100797cc0 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x5a8>
100797ca8:     	ldr	x8, [x23, #0x8]
100797cac:     	ldr	x8, [x8, #0x30]
100797cb0:     	mov	x0, x23
100797cb4:     	blr	x8
100797cb8:     	cbnz	x27, 0x1007978cc <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x1b4>
100797cbc:     	mov	x23, #0x0               ; =0
100797cc0:     	ldr	q0, [x20, #0x60]
100797cc4:     	str	q0, [sp, #0x70]
100797cc8:     	ldr	x8, [x20, #0x70]
100797ccc:     	str	x8, [sp, #0x80]
100797cd0:     	stp	xzr, xzr, [x20, #0x68]
100797cd4:     	str	xzr, [x20, #0x60]
100797cd8:     	mov	w25, #0x4f              ; =79
100797cdc:     	b	0x100797f68 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x850>
100797ce0:     	mov	x8, x20
100797ce4:     	ldr	x9, [x8, #0x60]!
100797ce8:     	str	x9, [sp, #0x70]
100797cec:     	mov	w1, #0x50               ; =80
100797cf0:     	b	0x100797d04 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x5ec>
100797cf4:     	mov	x8, x20
100797cf8:     	ldr	x9, [x8, #0x60]!
100797cfc:     	str	x9, [sp, #0x70]
100797d00:     	mov	w1, #0x51               ; =81
100797d04:     	ldp	x9, x10, [x20, #0x68]
100797d08:     	stp	xzr, xzr, [x8, #0x8]
100797d0c:     	str	xzr, [x8]
100797d10:     	str	x10, [sp, #0x60]
100797d14:     	stp	x9, xzr, [sp, #0x78]
100797d18:     	ldr	q0, [sp, #0x70]
100797d1c:     	str	q0, [sp, #0x50]
100797d20:     	stp	xzr, xzr, [sp, #0x70]
100797d24:     	ldr	x27, [x20, #0x140]
100797d28:     	cbz	x27, 0x100797d38 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x620>
100797d2c:     	ldr	x8, [x27]
100797d30:     	add	x8, x8, #0x1
100797d34:     	str	x8, [x27]
100797d38:     	ldr	x26, [sp, #0x60]
100797d3c:     	mov	x0, x21
100797d40:     	bl	0x102443930 <_MAKE_TRACEBACK>
100797d44:     	cbz	x26, 0x100797d6c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x654>
100797d48:     	str	x26, [x0, #0x10]
100797d4c:     	ldr	x8, [x26]
100797d50:     	cbnz	x8, 0x100797d6c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x654>
100797d54:     	ldr	x8, [x26, #0x8]
100797d58:     	ldr	x8, [x8, #0x30]
100797d5c:     	mov	x24, x0
100797d60:     	mov	x0, x26
100797d64:     	blr	x8
100797d68:     	mov	x0, x24
100797d6c:     	str	x0, [sp, #0x60]
100797d70:     	add	x1, sp, #0x50
100797d74:     	mov	x0, x20
100797d78:     	bl	0x100793e98 <_PUBLISH_CURRENT_EXCEPTION>
100797d7c:     	ldr	x8, [x20, #0x140]
100797d80:     	ldr	x1, [x8, #0x8]
100797d84:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100797d88:     	ldr	x8, [x8, #0xc0]
100797d8c:     	ldr	x2, [x8]
100797d90:     	mov	x0, x20
100797d94:     	bl	0x100793fd8 <_EXCEPTION_MATCH_BOOL>
100797d98:     	mov	x26, x0
100797d9c:     	cbz	w0, 0x100797ec4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x7ac>
100797da0:     	ldr	x8, [x20, #0x140]
100797da4:     	ldr	x9, [x8, #0x8]
100797da8:     	ldr	x10, [x8, #0x28]
100797dac:     	cmp	x10, #0x0
100797db0:     	csel	x10, x25, x10, eq
100797db4:     	mov	w11, #0x4f              ; =79
100797db8:     	str	w11, [x21, #0x28]
100797dbc:     	stp	x9, x8, [x29, #-0x80]
100797dc0:     	stur	x10, [x29, #-0x70]
100797dc4:     	sub	x2, x29, #0x80
100797dc8:     	mov	x0, x20
100797dcc:     	mov	x1, x23
100797dd0:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100797dd4:     	cbz	x0, 0x100797ea4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x78c>
100797dd8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100797ddc:     	ldr	x8, [x8, #0x3a0]
100797de0:     	cmp	x0, x8
100797de4:     	b.eq	0x100797e6c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x754>
100797de8:     	mov	w24, #0x0               ; =0
100797dec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100797df0:     	ldr	x8, [x8, #0x380]
100797df4:     	cmp	x0, x8
100797df8:     	b.eq	0x100797e7c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x764>
100797dfc:     	cmp	x0, x25
100797e00:     	b.eq	0x100797e7c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x764>
100797e04:     	ldr	x8, [x0, #0x8]
100797e08:     	ldr	x9, [x8, #0x60]
100797e0c:     	cbz	x9, 0x100797e28 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x710>
100797e10:     	ldr	x9, [x9, #0x48]
100797e14:     	cbz	x9, 0x100797e28 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x710>
100797e18:     	mov	x28, x0
100797e1c:     	blr	x9
100797e20:     	sxtw	x0, w0
100797e24:     	b	0x100797e5c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x744>
100797e28:     	ldr	x9, [x8, #0x70]
100797e2c:     	cbz	x9, 0x100797e44 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x72c>
100797e30:     	ldr	x9, [x9]
100797e34:     	cbz	x9, 0x100797e44 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x72c>
100797e38:     	mov	x28, x0
100797e3c:     	blr	x9
100797e40:     	b	0x100797e5c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x744>
100797e44:     	ldr	x8, [x8, #0x68]
100797e48:     	cbz	x8, 0x100797e6c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x754>
100797e4c:     	ldr	x8, [x8]
100797e50:     	cbz	x8, 0x100797e6c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x754>
100797e54:     	mov	x28, x0
100797e58:     	blr	x8
100797e5c:     	cmp	x0, #0x0
100797e60:     	b.le	0x100797e74 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x75c>
100797e64:     	mov	w24, #0x1               ; =1
100797e68:     	b	0x100797e78 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x760>
100797e6c:     	mov	w24, #0x1               ; =1
100797e70:     	b	0x100797e7c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x764>
100797e74:     	csetm	w24, ne
100797e78:     	mov	x0, x28
100797e7c:     	ldr	x8, [x0]
100797e80:     	subs	x8, x8, #0x1
100797e84:     	str	x8, [x0]
100797e88:     	b.ne	0x100797e98 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x780>
100797e8c:     	ldr	x8, [x0, #0x8]
100797e90:     	ldr	x8, [x8, #0x30]
100797e94:     	blr	x8
100797e98:     	cbz	w24, 0x100797ec4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x7ac>
100797e9c:     	cmn	w24, #0x1
100797ea0:     	b.ne	0x10079802c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x914>
100797ea4:     	ldr	q0, [x20, #0x60]
100797ea8:     	str	q0, [sp, #0x70]
100797eac:     	ldr	x8, [x20, #0x70]
100797eb0:     	str	x8, [sp, #0x80]
100797eb4:     	stp	xzr, xzr, [x20, #0x68]
100797eb8:     	str	xzr, [x20, #0x60]
100797ebc:     	mov	w25, #0x4f              ; =79
100797ec0:     	b	0x100797ef4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x7dc>
100797ec4:     	add	x1, sp, #0x70
100797ec8:     	mov	x0, x20
100797ecc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100797ed0:     	tbz	w0, #0x0, 0x10079836c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xc54>
100797ed4:     	mov	w25, #0x0               ; =0
100797ed8:     	ldr	x8, [sp, #0x80]
100797edc:     	cbz	x8, 0x100797ef4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x7dc>
100797ee0:     	ldr	x9, [x8, #0x18]
100797ee4:     	cmp	x9, x21
100797ee8:     	b.ne	0x100797ef4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x7dc>
100797eec:     	ldr	w8, [x8, #0x24]
100797ef0:     	str	w8, [x21, #0x28]
100797ef4:     	ldr	q0, [sp, #0x70]
100797ef8:     	stur	q0, [x29, #-0x80]
100797efc:     	ldr	x8, [sp, #0x80]
100797f00:     	stur	x8, [x29, #-0x70]
100797f04:     	stp	xzr, xzr, [sp, #0x78]
100797f08:     	str	xzr, [sp, #0x70]
100797f0c:     	ldr	x0, [x20, #0x140]
100797f10:     	str	x27, [x20, #0x140]
100797f14:     	cbz	x0, 0x100797f34 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x81c>
100797f18:     	ldr	x8, [x0]
100797f1c:     	subs	x8, x8, #0x1
100797f20:     	str	x8, [x0]
100797f24:     	b.ne	0x100797f34 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x81c>
100797f28:     	ldr	x8, [x0, #0x8]
100797f2c:     	ldr	x8, [x8, #0x30]
100797f30:     	blr	x8
100797f34:     	ldur	q0, [x29, #-0x80]
100797f38:     	str	q0, [sp, #0x30]
100797f3c:     	ldur	x8, [x29, #-0x70]
100797f40:     	str	x8, [sp, #0x40]
100797f44:     	stp	xzr, xzr, [sp, #0x78]
100797f48:     	str	xzr, [sp, #0x70]
100797f4c:     	ldr	x27, [sp, #0x8]
100797f50:     	cbz	w26, 0x100797fec <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x8d4>
100797f54:     	ldur	q0, [x29, #-0x80]
100797f58:     	str	q0, [sp, #0x70]
100797f5c:     	ldur	x8, [x29, #-0x70]
100797f60:     	str	x8, [sp, #0x80]
100797f64:     	adrp	x26, 0x102602000 <__MergedGlobals.79>
100797f68:     	ldr	q0, [sp, #0x70]
100797f6c:     	str	q0, [sp, #0x10]
100797f70:     	ldr	x8, [sp, #0x80]
100797f74:     	str	x8, [sp, #0x20]
100797f78:     	stp	xzr, xzr, [sp, #0x78]
100797f7c:     	str	xzr, [sp, #0x70]
100797f80:     	ldr	x8, [x22]
100797f84:     	subs	x8, x8, #0x1
100797f88:     	str	x8, [x22]
100797f8c:     	b.ne	0x100797fa0 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x888>
100797f90:     	ldr	x8, [x22, #0x8]
100797f94:     	ldr	x8, [x8, #0x30]
100797f98:     	mov	x0, x22
100797f9c:     	blr	x8
100797fa0:     	cbz	x27, 0x100797fc4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x8ac>
100797fa4:     	ldr	x8, [x27]
100797fa8:     	subs	x8, x8, #0x1
100797fac:     	str	x8, [x27]
100797fb0:     	b.ne	0x100797fc4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x8ac>
100797fb4:     	ldr	x8, [x27, #0x8]
100797fb8:     	ldr	x8, [x8, #0x30]
100797fbc:     	mov	x0, x27
100797fc0:     	blr	x8
100797fc4:     	cbz	x23, 0x100797a68 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x350>
100797fc8:     	ldr	x8, [x23]
100797fcc:     	subs	x8, x8, #0x1
100797fd0:     	str	x8, [x23]
100797fd4:     	b.ne	0x100797a68 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x350>
100797fd8:     	ldr	x8, [x23, #0x8]
100797fdc:     	ldr	x8, [x8, #0x30]
100797fe0:     	mov	x0, x23
100797fe4:     	blr	x8
100797fe8:     	b	0x100797a68 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x350>
100797fec:     	mov	w8, #0x4f               ; =79
100797ff0:     	str	w8, [x21, #0x28]
100797ff4:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100797ff8:     	ldr	x2, [x8, #0x100]
100797ffc:     	mov	x0, x20
100798000:     	mov	x1, x23
100798004:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100798008:     	cbz	x0, 0x10079821c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xb04>
10079800c:     	ldr	x8, [x0]
100798010:     	subs	x8, x8, #0x1
100798014:     	str	x8, [x0]
100798018:     	b.ne	0x100797f54 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x83c>
10079801c:     	ldr	x8, [x0, #0x8]
100798020:     	ldr	x8, [x8, #0x30]
100798024:     	blr	x8
100798028:     	b	0x100797f54 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x83c>
10079802c:     	ldr	x0, [x20, #0x140]
100798030:     	str	x27, [x20, #0x140]
100798034:     	adrp	x26, 0x102602000 <__MergedGlobals.79>
100798038:     	ldr	x27, [sp, #0x8]
10079803c:     	cbz	x0, 0x10079805c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x944>
100798040:     	ldr	x8, [x0]
100798044:     	subs	x8, x8, #0x1
100798048:     	str	x8, [x0]
10079804c:     	b.ne	0x10079805c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x944>
100798050:     	ldr	x8, [x0, #0x8]
100798054:     	ldr	x8, [x8, #0x30]
100798058:     	blr	x8
10079805c:     	ldr	x8, [x22]
100798060:     	subs	x8, x8, #0x1
100798064:     	str	x8, [x22]
100798068:     	b.eq	0x100798244 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xb2c>
10079806c:     	ldr	x8, [x27]
100798070:     	subs	x8, x8, #0x1
100798074:     	str	x8, [x27]
100798078:     	b.eq	0x100798264 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xb4c>
10079807c:     	ldr	x8, [x23]
100798080:     	subs	x8, x8, #0x1
100798084:     	str	x8, [x23]
100798088:     	b.eq	0x100798284 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xb6c>
10079808c:     	adrp	x23, 0x102602000 <__MergedGlobals.79>
100798090:     	ldr	x2, [x23, #0xa0]
100798094:     	mov	x0, x20
100798098:     	mov	x1, x19
10079809c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007980a0:     	cbz	x0, 0x1007982ac <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xb94>
1007980a4:     	mov	x22, x0
1007980a8:     	bl	0x100793ac0 <_CHECK_IF_TRUE>
1007980ac:     	cmn	w0, #0x1
1007980b0:     	b.eq	0x1007982cc <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xbb4>
1007980b4:     	ldr	x8, [x22]
1007980b8:     	subs	x8, x8, #0x1
1007980bc:     	str	x8, [x22]
1007980c0:     	b.ne	0x1007980dc <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x9c4>
1007980c4:     	ldr	x8, [x22, #0x8]
1007980c8:     	ldr	x8, [x8, #0x30]
1007980cc:     	mov	x24, x0
1007980d0:     	mov	x0, x22
1007980d4:     	blr	x8
1007980d8:     	mov	x0, x24
1007980dc:     	cbz	w0, 0x1007981f4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xadc>
1007980e0:     	ldr	x2, [x23, #0xa0]
1007980e4:     	mov	x0, x20
1007980e8:     	mov	x1, x19
1007980ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007980f0:     	cbz	x0, 0x10079830c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xbf4>
1007980f4:     	mov	x22, x0
1007980f8:     	mov	w8, #0x53               ; =83
1007980fc:     	str	w8, [x21, #0x28]
100798100:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100798104:     	ldr	x2, [x8, #0x130]
100798108:     	mov	x0, x20
10079810c:     	mov	x1, x22
100798110:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100798114:     	ldr	x8, [x22]
100798118:     	subs	x8, x8, #0x1
10079811c:     	str	x8, [x22]
100798120:     	b.ne	0x10079813c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xa24>
100798124:     	ldr	x8, [x22, #0x8]
100798128:     	ldr	x8, [x8, #0x30]
10079812c:     	mov	x24, x0
100798130:     	mov	x0, x22
100798134:     	blr	x8
100798138:     	mov	x0, x24
10079813c:     	cbz	x0, 0x10079830c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xbf4>
100798140:     	ldr	x8, [x0]
100798144:     	subs	x8, x8, #0x1
100798148:     	str	x8, [x0]
10079814c:     	b.ne	0x10079815c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xa44>
100798150:     	ldr	x8, [x0, #0x8]
100798154:     	ldr	x8, [x8, #0x30]
100798158:     	blr	x8
10079815c:     	ldr	x2, [x23, #0xa0]
100798160:     	mov	x0, x20
100798164:     	mov	x1, x19
100798168:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10079816c:     	cbz	x0, 0x10079832c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xc14>
100798170:     	mov	x22, x0
100798174:     	mov	w8, #0x54               ; =84
100798178:     	str	w8, [x21, #0x28]
10079817c:     	adrp	x8, 0x102602000 <__MergedGlobals.79>
100798180:     	ldr	x2, [x8, #0x138]
100798184:     	mov	x0, x20
100798188:     	mov	x1, x22
10079818c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100798190:     	ldr	x8, [x22]
100798194:     	subs	x8, x8, #0x1
100798198:     	str	x8, [x22]
10079819c:     	b.ne	0x1007981b8 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xaa0>
1007981a0:     	ldr	x8, [x22, #0x8]
1007981a4:     	ldr	x8, [x8, #0x30]
1007981a8:     	mov	x24, x0
1007981ac:     	mov	x0, x22
1007981b0:     	blr	x8
1007981b4:     	mov	x0, x24
1007981b8:     	cbz	x0, 0x10079832c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xc14>
1007981bc:     	ldr	x8, [x0]
1007981c0:     	subs	x8, x8, #0x1
1007981c4:     	str	x8, [x0]
1007981c8:     	b.ne	0x1007981d8 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xac0>
1007981cc:     	ldr	x8, [x0, #0x8]
1007981d0:     	ldr	x8, [x8, #0x30]
1007981d4:     	blr	x8
1007981d8:     	ldr	x2, [x23, #0xa0]
1007981dc:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007981e0:     	ldr	x3, [x3, #0x388]
1007981e4:     	mov	x0, x20
1007981e8:     	mov	x1, x19
1007981ec:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1007981f0:     	tbz	w0, #0x0, 0x10079834c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xc34>
1007981f4:     	ldr	x0, [x20, #0x38]
1007981f8:     	bl	0x1007914ec <_popFrameStack>
1007981fc:     	ldr	x8, [x25]
100798200:     	add	x8, x8, #0x1
100798204:     	str	x8, [x25]
100798208:     	ldr	x8, [x19]
10079820c:     	subs	x8, x8, #0x1
100798210:     	str	x8, [x19]
100798214:     	b.ne	0x100797c10 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x4f8>
100798218:     	b	0x100797c00 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x4e8>
10079821c:     	ldr	q0, [x20, #0x60]
100798220:     	str	q0, [sp, #0x70]
100798224:     	ldr	x8, [x20, #0x70]
100798228:     	str	x8, [sp, #0x80]
10079822c:     	stp	xzr, xzr, [x20, #0x68]
100798230:     	str	xzr, [x20, #0x60]
100798234:     	add	x0, sp, #0x30
100798238:     	bl	0x10079410c <_RELEASE_ERROR_OCCURRED_STATE>
10079823c:     	mov	w25, #0x4f              ; =79
100798240:     	b	0x100797f64 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x84c>
100798244:     	ldr	x8, [x22, #0x8]
100798248:     	ldr	x8, [x8, #0x30]
10079824c:     	mov	x0, x22
100798250:     	blr	x8
100798254:     	ldr	x8, [x27]
100798258:     	subs	x8, x8, #0x1
10079825c:     	str	x8, [x27]
100798260:     	b.ne	0x10079807c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x964>
100798264:     	ldr	x8, [x27, #0x8]
100798268:     	ldr	x8, [x8, #0x30]
10079826c:     	mov	x0, x27
100798270:     	blr	x8
100798274:     	ldr	x8, [x23]
100798278:     	subs	x8, x8, #0x1
10079827c:     	str	x8, [x23]
100798280:     	b.ne	0x10079808c <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x974>
100798284:     	ldr	x8, [x23, #0x8]
100798288:     	ldr	x8, [x8, #0x30]
10079828c:     	mov	x0, x23
100798290:     	blr	x8
100798294:     	adrp	x23, 0x102602000 <__MergedGlobals.79>
100798298:     	ldr	x2, [x23, #0xa0]
10079829c:     	mov	x0, x20
1007982a0:     	mov	x1, x19
1007982a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007982a8:     	cbnz	x0, 0x1007980a4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x98c>
1007982ac:     	ldr	q0, [x20, #0x60]
1007982b0:     	str	q0, [sp, #0x70]
1007982b4:     	ldr	x8, [x20, #0x70]
1007982b8:     	str	x8, [sp, #0x80]
1007982bc:     	stp	xzr, xzr, [x20, #0x68]
1007982c0:     	str	xzr, [x20, #0x60]
1007982c4:     	mov	w25, #0x52              ; =82
1007982c8:     	b	0x100797a78 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x360>
1007982cc:     	ldr	q0, [x20, #0x60]
1007982d0:     	str	q0, [sp, #0x70]
1007982d4:     	ldr	x8, [x20, #0x70]
1007982d8:     	str	x8, [sp, #0x80]
1007982dc:     	stp	xzr, xzr, [x20, #0x68]
1007982e0:     	str	xzr, [x20, #0x60]
1007982e4:     	ldr	x8, [x22]
1007982e8:     	subs	x8, x8, #0x1
1007982ec:     	str	x8, [x22]
1007982f0:     	b.ne	0x100798304 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0xbec>
1007982f4:     	ldr	x8, [x22, #0x8]
1007982f8:     	ldr	x8, [x8, #0x30]
1007982fc:     	mov	x0, x22
100798300:     	blr	x8
100798304:     	mov	w25, #0x52              ; =82
100798308:     	b	0x100797a78 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x360>
10079830c:     	ldr	q0, [x20, #0x60]
100798310:     	str	q0, [sp, #0x70]
100798314:     	ldr	x8, [x20, #0x70]
100798318:     	str	x8, [sp, #0x80]
10079831c:     	stp	xzr, xzr, [x20, #0x68]
100798320:     	str	xzr, [x20, #0x60]
100798324:     	mov	w25, #0x53              ; =83
100798328:     	b	0x100797a78 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x360>
10079832c:     	ldr	q0, [x20, #0x60]
100798330:     	str	q0, [sp, #0x70]
100798334:     	ldr	x8, [x20, #0x70]
100798338:     	str	x8, [sp, #0x80]
10079833c:     	stp	xzr, xzr, [x20, #0x68]
100798340:     	str	xzr, [x20, #0x60]
100798344:     	mov	w25, #0x54              ; =84
100798348:     	b	0x100797a78 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x360>
10079834c:     	ldr	q0, [x20, #0x60]
100798350:     	str	q0, [sp, #0x70]
100798354:     	ldr	x8, [x20, #0x70]
100798358:     	str	x8, [sp, #0x80]
10079835c:     	stp	xzr, xzr, [x20, #0x68]
100798360:     	str	xzr, [x20, #0x60]
100798364:     	mov	w25, #0x55              ; =85
100798368:     	b	0x100797a78 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x360>
10079836c:     	mov	w25, #0x4f              ; =79
100798370:     	ldr	x8, [sp, #0x80]
100798374:     	cbnz	x8, 0x100797ee0 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x7c8>
100798378:     	b	0x100797ef4 <_impl_backend$services$canvas_mcp_route_service$$$function__4_close+0x7dc>
10079837c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

