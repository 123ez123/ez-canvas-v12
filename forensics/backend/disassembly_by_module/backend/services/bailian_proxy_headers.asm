; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.bailian_proxy_headers
; NOT original source code.

00000001006585a4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers>:
1006585a4:     	sub	sp, sp, #0xc0
1006585a8:     	stp	x28, x27, [sp, #0x60]
1006585ac:     	stp	x26, x25, [sp, #0x70]
1006585b0:     	stp	x24, x23, [sp, #0x80]
1006585b4:     	stp	x22, x21, [sp, #0x90]
1006585b8:     	stp	x20, x19, [sp, #0xa0]
1006585bc:     	stp	x29, x30, [sp, #0xb0]
1006585c0:     	add	x29, sp, #0xb0
1006585c4:     	mov	x20, x0
1006585c8:     	ldr	x19, [x2]
1006585cc:     	stp	xzr, xzr, [sp, #0x40]
1006585d0:     	str	xzr, [sp, #0x50]
1006585d4:     	adrp	x27, 0x1025fa000 <__MergedGlobals.502+0xc0>
1006585d8:     	ldr	x21, [x27, #0xec8]
1006585dc:     	cbz	x21, 0x10065861c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x78>
1006585e0:     	ldr	x8, [x21]
1006585e4:     	cmp	x8, #0x2
1006585e8:     	b.lt	0x1006585f8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x54>
1006585ec:     	sub	x8, x8, #0x1
1006585f0:     	str	x8, [x21]
1006585f4:     	b	0x10065861c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x78>
1006585f8:     	ldr	x9, [x21, #0x10]
1006585fc:     	cbz	x9, 0x100658644 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xa0>
100658600:     	subs	x8, x8, #0x1
100658604:     	str	x8, [x21]
100658608:     	b.ne	0x10065861c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x78>
10065860c:     	ldr	x8, [x21, #0x8]
100658610:     	ldr	x8, [x8, #0x30]
100658614:     	mov	x0, x21
100658618:     	blr	x8
10065861c:     	adrp	x22, 0x1025fa000 <__MergedGlobals.502+0xc0>
100658620:     	add	x22, x22, #0xec0
100658624:     	ldr	x1, [x22]
100658628:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10065862c:     	ldr	x2, [x8, #0x8b0]
100658630:     	mov	x0, x20
100658634:     	mov	w3, #0x20               ; =32
100658638:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10065863c:     	mov	x21, x0
100658640:     	str	x0, [x22, #0x8]
100658644:     	ldr	x9, [x20, #0x38]
100658648:     	add	x10, x21, #0x58
10065864c:     	ldr	x8, [x9, #0x8]
100658650:     	str	x8, [x21, #0x88]
100658654:     	str	x10, [x9, #0x8]
100658658:     	cbz	x8, 0x1006586a4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x100>
10065865c:     	ldrb	w9, [x8, #0x45]
100658660:     	cmp	w9, #0x1
100658664:     	b.eq	0x100658684 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xe0>
100658668:     	ldr	x9, [x8, #0x38]
10065866c:     	ldr	x10, [x8, #0x20]
100658670:     	ldrsw	x11, [x10, #0xa8]
100658674:     	add	x10, x10, x11, lsl #1
100658678:     	add	x10, x10, #0xb8
10065867c:     	cmp	x9, x10
100658680:     	b.lo	0x1006586a4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x100>
100658684:     	ldr	x9, [x21, #0x80]
100658688:     	cbz	x9, 0x1006586a4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x100>
10065868c:     	ldr	x8, [x8, #0x28]
100658690:     	str	x8, [x9, #0x10]
100658694:     	cbz	x8, 0x1006586a4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x100>
100658698:     	ldr	x9, [x8]
10065869c:     	add	x9, x9, #0x1
1006586a0:     	str	x9, [x8]
1006586a4:     	str	wzr, [x21, #0x40]
1006586a8:     	ldr	x8, [x21]
1006586ac:     	add	x8, x8, #0x1
1006586b0:     	str	x8, [x21]
1006586b4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006586b8:     	ldr	x0, [x8, #0x8b8]
1006586bc:     	ldr	x23, [x0, #0x20]
1006586c0:     	ldrb	w8, [x23, #0xa]
1006586c4:     	cbz	w8, 0x100659174 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xbd0>
1006586c8:     	ldr	w8, [x23, #0xc]
1006586cc:     	cbz	w8, 0x1006586f0 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x14c>
1006586d0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006586d4:     	ldr	w10, [x9, #0x638]
1006586d8:     	cmp	w8, w10
1006586dc:     	b.ne	0x100658714 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x170>
1006586e0:     	adrp	x8, 0x1025fa000 <__MergedGlobals.502+0xc0>
1006586e4:     	ldr	x0, [x8, #0xed0]
1006586e8:     	tbz	x0, #0x3f, 0x100658738 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x194>
1006586ec:     	b	0x1006591b4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xc10>
1006586f0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006586f4:     	ldr	w8, [x9, #0x63c]
1006586f8:     	add	w10, w8, #0x1
1006586fc:     	str	w10, [x9, #0x63c]
100658700:     	str	w8, [x23, #0xc]
100658704:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100658708:     	ldr	w10, [x9, #0x638]
10065870c:     	cmp	w8, w10
100658710:     	b.eq	0x1006586e0 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x13c>
100658714:     	str	w8, [x9, #0x638]
100658718:     	adrp	x22, 0x1025fa000 <__MergedGlobals.502+0xc0>
10065871c:     	add	x22, x22, #0xed0
100658720:     	ldr	x1, [x22, #0x8]
100658724:     	ldr	x2, [x1, #0x18]
100658728:     	mov	x0, x23
10065872c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100658730:     	str	x0, [x22]
100658734:     	tbnz	x0, #0x3f, 0x1006591b4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xc10>
100658738:     	ldrb	w8, [x23, #0x9]
10065873c:     	mov	w9, #0x1                ; =1
100658740:     	lsl	x8, x9, x8
100658744:     	add	x8, x23, x8
100658748:     	add	x24, x8, #0x20
10065874c:     	add	x8, x24, x0, lsl #4
100658750:     	ldr	x22, [x8, #0x8]
100658754:     	cbz	x22, 0x100659188 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xbe4>
100658758:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065875c:     	ldr	x28, [x28, #0x3a0]
100658760:     	cmp	x19, x28
100658764:     	b.eq	0x1006587b8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x214>
100658768:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065876c:     	ldr	x8, [x8, #0x380]
100658770:     	cmp	x19, x8
100658774:     	b.eq	0x100658808 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x264>
100658778:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065877c:     	ldr	x8, [x8, #0x388]
100658780:     	cmp	x19, x8
100658784:     	b.eq	0x100658808 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x264>
100658788:     	ldr	x8, [x19, #0x8]
10065878c:     	ldr	x9, [x8, #0x60]
100658790:     	cbz	x9, 0x1006587c0 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x21c>
100658794:     	ldr	x9, [x9, #0x48]
100658798:     	cbz	x9, 0x1006587c0 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x21c>
10065879c:     	mov	x0, x19
1006587a0:     	blr	x9
1006587a4:     	sxtw	x0, w0
1006587a8:     	mov	x8, x19
1006587ac:     	cmp	x0, #0x0
1006587b0:     	b.gt	0x100658814 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x270>
1006587b4:     	b	0x1006587fc <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x258>
1006587b8:     	mov	x8, x28
1006587bc:     	b	0x100658814 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x270>
1006587c0:     	ldr	x9, [x8, #0x70]
1006587c4:     	cbz	x9, 0x1006587d0 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x22c>
1006587c8:     	ldr	x9, [x9]
1006587cc:     	cbnz	x9, 0x1006587e8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x244>
1006587d0:     	ldr	x9, [x8, #0x68]
1006587d4:     	mov	x8, x19
1006587d8:     	cbz	x9, 0x100658814 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x270>
1006587dc:     	ldr	x9, [x9]
1006587e0:     	mov	x8, x19
1006587e4:     	cbz	x9, 0x100658814 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x270>
1006587e8:     	mov	x0, x19
1006587ec:     	blr	x9
1006587f0:     	mov	x8, x19
1006587f4:     	cmp	x0, #0x0
1006587f8:     	b.gt	0x100658814 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x270>
1006587fc:     	cbz	x0, 0x100658808 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x264>
100658800:     	mov	x22, #0x0               ; =0
100658804:     	b	0x1006588dc <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x338>
100658808:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10065880c:     	add	x8, x8, #0xf78
100658810:     	ldr	x8, [x8, #0x48]
100658814:     	mov	x0, x8
100658818:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10065881c:     	mov	x23, x0
100658820:     	cbz	x0, 0x1006588bc <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x318>
100658824:     	mov	w8, #0x6                ; =6
100658828:     	str	w8, [x21, #0x28]
10065882c:     	mov	x0, x20
100658830:     	mov	x1, x22
100658834:     	mov	x2, x23
100658838:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10065883c:     	mov	x22, x0
100658840:     	ldr	x8, [x23]
100658844:     	subs	x8, x8, #0x1
100658848:     	str	x8, [x23]
10065884c:     	b.eq	0x1006588c8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x324>
100658850:     	cbz	x22, 0x1006588dc <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x338>
100658854:     	adrp	x8, 0x1025fa000 <__MergedGlobals.502+0xc0>
100658858:     	ldr	x2, [x8, #0xee0]
10065885c:     	mov	x0, x20
100658860:     	mov	x1, x22
100658864:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100658868:     	mov	x23, x0
10065886c:     	cbz	x0, 0x100658ab8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x514>
100658870:     	cmp	x23, x28
100658874:     	b.eq	0x100658904 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x360>
100658878:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065887c:     	ldr	x8, [x8, #0x380]
100658880:     	cmp	x23, x8
100658884:     	b.eq	0x100658990 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x3ec>
100658888:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065888c:     	ldr	x8, [x8, #0x388]
100658890:     	cmp	x23, x8
100658894:     	b.eq	0x100658990 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x3ec>
100658898:     	ldr	x8, [x23, #0x8]
10065889c:     	ldr	x9, [x8, #0x60]
1006588a0:     	cbz	x9, 0x10065890c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x368>
1006588a4:     	ldr	x9, [x9, #0x48]
1006588a8:     	cbz	x9, 0x10065890c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x368>
1006588ac:     	mov	x0, x23
1006588b0:     	blr	x9
1006588b4:     	sxtw	x0, w0
1006588b8:     	b	0x100658940 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x39c>
1006588bc:     	mov	x22, #0x0               ; =0
1006588c0:     	mov	x24, #0x0               ; =0
1006588c4:     	b	0x1006588e4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x340>
1006588c8:     	ldr	x8, [x23, #0x8]
1006588cc:     	ldr	x8, [x8, #0x30]
1006588d0:     	mov	x0, x23
1006588d4:     	blr	x8
1006588d8:     	cbnz	x22, 0x100658854 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x2b0>
1006588dc:     	mov	x24, #0x0               ; =0
1006588e0:     	mov	x23, #0x0               ; =0
1006588e4:     	ldr	q0, [x20, #0x60]
1006588e8:     	str	q0, [sp, #0x40]
1006588ec:     	ldr	x8, [x20, #0x70]
1006588f0:     	str	x8, [sp, #0x50]
1006588f4:     	stp	xzr, xzr, [x20, #0x68]
1006588f8:     	str	xzr, [x20, #0x60]
1006588fc:     	mov	w1, #0x6                ; =6
100658900:     	b	0x100658ad8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x534>
100658904:     	mov	x23, x28
100658908:     	b	0x1006589c8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x424>
10065890c:     	ldr	x9, [x8, #0x70]
100658910:     	cbz	x9, 0x100658928 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x384>
100658914:     	ldr	x9, [x9]
100658918:     	cbz	x9, 0x100658928 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x384>
10065891c:     	mov	x0, x23
100658920:     	blr	x9
100658924:     	b	0x100658940 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x39c>
100658928:     	ldr	x8, [x8, #0x68]
10065892c:     	cbz	x8, 0x1006589c8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x424>
100658930:     	ldr	x8, [x8]
100658934:     	cbz	x8, 0x1006589c8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x424>
100658938:     	mov	x0, x23
10065893c:     	blr	x8
100658940:     	cmp	x0, #0x0
100658944:     	b.gt	0x1006589c8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x424>
100658948:     	cbz	x0, 0x100658990 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x3ec>
10065894c:     	ldr	q0, [x20, #0x60]
100658950:     	str	q0, [sp, #0x40]
100658954:     	ldr	x8, [x20, #0x70]
100658958:     	str	x8, [sp, #0x50]
10065895c:     	stp	xzr, xzr, [x20, #0x68]
100658960:     	str	xzr, [x20, #0x60]
100658964:     	ldr	x8, [x23]
100658968:     	subs	x8, x8, #0x1
10065896c:     	str	x8, [x23]
100658970:     	b.ne	0x100658984 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x3e0>
100658974:     	ldr	x8, [x23, #0x8]
100658978:     	ldr	x8, [x8, #0x30]
10065897c:     	mov	x0, x23
100658980:     	blr	x8
100658984:     	mov	x24, #0x0               ; =0
100658988:     	mov	x23, #0x0               ; =0
10065898c:     	b	0x100658ad4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x530>
100658990:     	ldr	x8, [x23]
100658994:     	subs	x8, x8, #0x1
100658998:     	str	x8, [x23]
10065899c:     	b.ne	0x1006589b0 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x40c>
1006589a0:     	ldr	x8, [x23, #0x8]
1006589a4:     	ldr	x8, [x8, #0x30]
1006589a8:     	mov	x0, x23
1006589ac:     	blr	x8
1006589b0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006589b4:     	add	x8, x8, #0xf78
1006589b8:     	ldr	x23, [x8, #0x48]
1006589bc:     	ldr	x8, [x23]
1006589c0:     	add	x8, x8, #0x1
1006589c4:     	str	x8, [x23]
1006589c8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006589cc:     	add	x8, x8, #0xf78
1006589d0:     	ldr	x2, [x8, #0x1b8]
1006589d4:     	mov	x0, x20
1006589d8:     	mov	x1, x23
1006589dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006589e0:     	mov	x24, x0
1006589e4:     	ldr	x8, [x23]
1006589e8:     	subs	x8, x8, #0x1
1006589ec:     	str	x8, [x23]
1006589f0:     	b.eq	0x100658a88 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x4e4>
1006589f4:     	cbz	x24, 0x100658a9c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x4f8>
1006589f8:     	mov	w8, #0x7                ; =7
1006589fc:     	str	w8, [x21, #0x28]
100658a00:     	mov	x0, x20
100658a04:     	mov	x1, x24
100658a08:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100658a0c:     	mov	x23, x0
100658a10:     	ldr	x8, [x24]
100658a14:     	subs	x8, x8, #0x1
100658a18:     	str	x8, [x24]
100658a1c:     	b.eq	0x100658aa4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x500>
100658a20:     	cbz	x23, 0x100658ab8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x514>
100658a24:     	adrp	x8, 0x1025fa000 <__MergedGlobals.502+0xc0>
100658a28:     	ldr	x1, [x8, #0xee8]
100658a2c:     	mov	x0, x23
100658a30:     	bl	0x102430d3c <_RICH_COMPARE_EQ_OBJECT_OBJECT_UNICODE>
100658a34:     	mov	x24, x0
100658a38:     	cbz	x0, 0x100658f40 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x99c>
100658a3c:     	cmp	x24, x28
100658a40:     	b.eq	0x100658d68 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x7c4>
100658a44:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100658a48:     	ldr	x8, [x8, #0x380]
100658a4c:     	cmp	x24, x8
100658a50:     	b.eq	0x100658df4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x850>
100658a54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100658a58:     	ldr	x8, [x8, #0x388]
100658a5c:     	cmp	x24, x8
100658a60:     	b.eq	0x100658df4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x850>
100658a64:     	ldr	x8, [x24, #0x8]
100658a68:     	ldr	x9, [x8, #0x60]
100658a6c:     	cbz	x9, 0x100658d70 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x7cc>
100658a70:     	ldr	x9, [x9, #0x48]
100658a74:     	cbz	x9, 0x100658d70 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x7cc>
100658a78:     	mov	x0, x24
100658a7c:     	blr	x9
100658a80:     	sxtw	x0, w0
100658a84:     	b	0x100658da4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x800>
100658a88:     	ldr	x8, [x23, #0x8]
100658a8c:     	ldr	x8, [x8, #0x30]
100658a90:     	mov	x0, x23
100658a94:     	blr	x8
100658a98:     	cbnz	x24, 0x1006589f8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x454>
100658a9c:     	mov	x23, #0x0               ; =0
100658aa0:     	b	0x100658abc <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x518>
100658aa4:     	ldr	x8, [x24, #0x8]
100658aa8:     	ldr	x8, [x8, #0x30]
100658aac:     	mov	x0, x24
100658ab0:     	blr	x8
100658ab4:     	cbnz	x23, 0x100658a24 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x480>
100658ab8:     	mov	x24, #0x0               ; =0
100658abc:     	ldr	q0, [x20, #0x60]
100658ac0:     	str	q0, [sp, #0x40]
100658ac4:     	ldr	x8, [x20, #0x70]
100658ac8:     	str	x8, [sp, #0x50]
100658acc:     	stp	xzr, xzr, [x20, #0x68]
100658ad0:     	str	xzr, [x20, #0x60]
100658ad4:     	mov	w1, #0x7                ; =7
100658ad8:     	ldr	x25, [sp, #0x50]
100658adc:     	cbz	x25, 0x100658b10 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x56c>
100658ae0:     	ldr	x8, [x25, #0x18]
100658ae4:     	cmp	x8, x21
100658ae8:     	b.eq	0x100658b4c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x5a8>
100658aec:     	mov	x0, x21
100658af0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100658af4:     	str	x25, [x0, #0x10]
100658af8:     	ldr	x8, [x25]
100658afc:     	add	x8, x8, #0x1
100658b00:     	str	x8, [x25]
100658b04:     	ldr	x8, [sp, #0x50]
100658b08:     	cbnz	x8, 0x100658b20 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x57c>
100658b0c:     	b	0x100658b48 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x5a4>
100658b10:     	mov	x0, x21
100658b14:     	bl	0x102443930 <_MAKE_TRACEBACK>
100658b18:     	ldr	x8, [sp, #0x50]
100658b1c:     	cbz	x8, 0x100658b48 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x5a4>
100658b20:     	ldr	x9, [x8]
100658b24:     	subs	x9, x9, #0x1
100658b28:     	str	x9, [x8]
100658b2c:     	b.ne	0x100658b48 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x5a4>
100658b30:     	ldr	x9, [x8, #0x8]
100658b34:     	ldr	x9, [x9, #0x30]
100658b38:     	mov	x25, x0
100658b3c:     	mov	x0, x8
100658b40:     	blr	x9
100658b44:     	mov	x0, x25
100658b48:     	str	x0, [sp, #0x50]
100658b4c:     	stp	x23, x24, [sp, #0x10]
100658b50:     	stp	x19, x22, [sp]
100658b54:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100658b58:     	add	x1, x1, #0xc2b
100658b5c:     	mov	x0, x21
100658b60:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100658b64:     	ldr	x0, [x27, #0xec8]
100658b68:     	cmp	x21, x0
100658b6c:     	b.ne	0x100658b90 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x5ec>
100658b70:     	ldr	x8, [x0]
100658b74:     	subs	x8, x8, #0x1
100658b78:     	str	x8, [x0]
100658b7c:     	b.ne	0x100658b8c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x5e8>
100658b80:     	ldr	x8, [x0, #0x8]
100658b84:     	ldr	x8, [x8, #0x30]
100658b88:     	blr	x8
100658b8c:     	str	xzr, [x27, #0xec8]
100658b90:     	ldr	x8, [x20, #0x38]
100658b94:     	ldr	x9, [x8, #0x8]
100658b98:     	ldp	x21, x9, [x9, #0x28]
100658b9c:     	str	x9, [x8, #0x8]
100658ba0:     	mov	w8, #-0x1               ; =-1
100658ba4:     	str	w8, [x21, #0x40]
100658ba8:     	ldr	x0, [x21, #0x10]
100658bac:     	cbz	x0, 0x100658bc4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x620>
100658bb0:     	str	xzr, [x21, #0x10]
100658bb4:     	ldr	x8, [x0]
100658bb8:     	subs	x8, x8, #0x1
100658bbc:     	str	x8, [x0]
100658bc0:     	b.eq	0x100658d48 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x7a4>
100658bc4:     	ldr	x8, [x21]
100658bc8:     	subs	x8, x8, #0x1
100658bcc:     	str	x8, [x21]
100658bd0:     	b.ne	0x100658be4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x640>
100658bd4:     	ldr	x8, [x21, #0x8]
100658bd8:     	ldr	x8, [x8, #0x30]
100658bdc:     	mov	x0, x21
100658be0:     	blr	x8
100658be4:     	str	xzr, [x21, #0x88]
100658be8:     	ldr	q0, [sp, #0x40]
100658bec:     	str	q0, [sp, #0x20]
100658bf0:     	ldr	x8, [sp, #0x50]
100658bf4:     	str	x8, [sp, #0x30]
100658bf8:     	stp	xzr, xzr, [sp, #0x40]
100658bfc:     	str	xzr, [sp, #0x50]
100658c00:     	cbz	x22, 0x100658c24 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x680>
100658c04:     	ldr	x8, [x22]
100658c08:     	subs	x8, x8, #0x1
100658c0c:     	str	x8, [x22]
100658c10:     	b.ne	0x100658c24 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x680>
100658c14:     	ldr	x8, [x22, #0x8]
100658c18:     	ldr	x8, [x8, #0x30]
100658c1c:     	mov	x0, x22
100658c20:     	blr	x8
100658c24:     	cbz	x23, 0x100658c48 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x6a4>
100658c28:     	ldr	x8, [x23]
100658c2c:     	subs	x8, x8, #0x1
100658c30:     	str	x8, [x23]
100658c34:     	b.ne	0x100658c48 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x6a4>
100658c38:     	ldr	x8, [x23, #0x8]
100658c3c:     	ldr	x8, [x8, #0x30]
100658c40:     	mov	x0, x23
100658c44:     	blr	x8
100658c48:     	cbz	x24, 0x100658c6c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x6c8>
100658c4c:     	ldr	x8, [x24]
100658c50:     	subs	x8, x8, #0x1
100658c54:     	str	x8, [x24]
100658c58:     	b.ne	0x100658c6c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x6c8>
100658c5c:     	ldr	x8, [x24, #0x8]
100658c60:     	ldr	x8, [x8, #0x30]
100658c64:     	mov	x0, x24
100658c68:     	blr	x8
100658c6c:     	ldr	q0, [sp, #0x20]
100658c70:     	str	q0, [sp, #0x40]
100658c74:     	ldr	x8, [sp, #0x30]
100658c78:     	str	x8, [sp, #0x50]
100658c7c:     	ldr	x8, [x19]
100658c80:     	subs	x8, x8, #0x1
100658c84:     	str	x8, [x19]
100658c88:     	b.ne	0x100658c9c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x6f8>
100658c8c:     	ldr	x8, [x19, #0x8]
100658c90:     	ldr	x8, [x8, #0x30]
100658c94:     	mov	x0, x19
100658c98:     	blr	x8
100658c9c:     	ldr	x8, [sp, #0x50]
100658ca0:     	ldp	x0, x21, [x20, #0x60]
100658ca4:     	ldr	x19, [x20, #0x70]
100658ca8:     	ldr	q0, [sp, #0x40]
100658cac:     	str	q0, [x20, #0x60]
100658cb0:     	str	x8, [x20, #0x70]
100658cb4:     	cbz	x0, 0x100658cd4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x730>
100658cb8:     	ldr	x8, [x0]
100658cbc:     	subs	x8, x8, #0x1
100658cc0:     	str	x8, [x0]
100658cc4:     	b.ne	0x100658cd4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x730>
100658cc8:     	ldr	x8, [x0, #0x8]
100658ccc:     	ldr	x8, [x8, #0x30]
100658cd0:     	blr	x8
100658cd4:     	cbz	x21, 0x100658cf8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x754>
100658cd8:     	ldr	x8, [x21]
100658cdc:     	subs	x8, x8, #0x1
100658ce0:     	str	x8, [x21]
100658ce4:     	b.ne	0x100658cf8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x754>
100658ce8:     	ldr	x8, [x21, #0x8]
100658cec:     	ldr	x8, [x8, #0x30]
100658cf0:     	mov	x0, x21
100658cf4:     	blr	x8
100658cf8:     	mov	x0, #0x0                ; =0
100658cfc:     	cbz	x19, 0x100658d28 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x784>
100658d00:     	ldr	x8, [x19]
100658d04:     	subs	x8, x8, #0x1
100658d08:     	str	x8, [x19]
100658d0c:     	b.ne	0x100658d28 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x784>
100658d10:     	ldr	x8, [x19, #0x8]
100658d14:     	ldr	x8, [x8, #0x30]
100658d18:     	mov	x20, x0
100658d1c:     	mov	x0, x19
100658d20:     	blr	x8
100658d24:     	mov	x0, x20
100658d28:     	ldp	x29, x30, [sp, #0xb0]
100658d2c:     	ldp	x20, x19, [sp, #0xa0]
100658d30:     	ldp	x22, x21, [sp, #0x90]
100658d34:     	ldp	x24, x23, [sp, #0x80]
100658d38:     	ldp	x26, x25, [sp, #0x70]
100658d3c:     	ldp	x28, x27, [sp, #0x60]
100658d40:     	add	sp, sp, #0xc0
100658d44:     	ret
100658d48:     	ldr	x8, [x0, #0x8]
100658d4c:     	ldr	x8, [x8, #0x30]
100658d50:     	blr	x8
100658d54:     	ldr	x8, [x21]
100658d58:     	subs	x8, x8, #0x1
100658d5c:     	str	x8, [x21]
100658d60:     	b.ne	0x100658be4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x640>
100658d64:     	b	0x100658bd4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x630>
100658d68:     	mov	x24, x28
100658d6c:     	b	0x100658e74 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x8d0>
100658d70:     	ldr	x9, [x8, #0x70]
100658d74:     	cbz	x9, 0x100658d8c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x7e8>
100658d78:     	ldr	x9, [x9]
100658d7c:     	cbz	x9, 0x100658d8c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x7e8>
100658d80:     	mov	x0, x24
100658d84:     	blr	x9
100658d88:     	b	0x100658da4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x800>
100658d8c:     	ldr	x8, [x8, #0x68]
100658d90:     	cbz	x8, 0x100658e74 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x8d0>
100658d94:     	ldr	x8, [x8]
100658d98:     	cbz	x8, 0x100658e74 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x8d0>
100658d9c:     	mov	x0, x24
100658da0:     	blr	x8
100658da4:     	cmp	x0, #0x0
100658da8:     	b.gt	0x100658e74 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x8d0>
100658dac:     	cbz	x0, 0x100658df4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x850>
100658db0:     	ldr	q0, [x20, #0x60]
100658db4:     	str	q0, [sp, #0x40]
100658db8:     	ldr	x8, [x20, #0x70]
100658dbc:     	str	x8, [sp, #0x50]
100658dc0:     	stp	xzr, xzr, [x20, #0x68]
100658dc4:     	str	xzr, [x20, #0x60]
100658dc8:     	ldr	x8, [x24]
100658dcc:     	subs	x8, x8, #0x1
100658dd0:     	str	x8, [x24]
100658dd4:     	b.ne	0x100658de8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x844>
100658dd8:     	ldr	x8, [x24, #0x8]
100658ddc:     	ldr	x8, [x8, #0x30]
100658de0:     	mov	x0, x24
100658de4:     	blr	x8
100658de8:     	mov	x24, #0x0               ; =0
100658dec:     	mov	w1, #0x8                ; =8
100658df0:     	b	0x100658ad8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x534>
100658df4:     	ldr	x8, [x24]
100658df8:     	subs	x8, x8, #0x1
100658dfc:     	str	x8, [x24]
100658e00:     	b.ne	0x100658e14 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x870>
100658e04:     	ldr	x8, [x24, #0x8]
100658e08:     	ldr	x8, [x8, #0x30]
100658e0c:     	mov	x0, x24
100658e10:     	blr	x8
100658e14:     	adrp	x8, 0x1025fa000 <__MergedGlobals.502+0xc0>
100658e18:     	ldr	x2, [x8, #0xef0]
100658e1c:     	mov	x0, x20
100658e20:     	mov	x1, x23
100658e24:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100658e28:     	cbz	x0, 0x100658f3c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x998>
100658e2c:     	mov	x25, x0
100658e30:     	mov	w8, #0x8                ; =8
100658e34:     	str	w8, [x21, #0x28]
100658e38:     	adrp	x8, 0x1025fa000 <__MergedGlobals.502+0xc0>
100658e3c:     	ldr	x2, [x8, #0xef8]
100658e40:     	mov	x0, x20
100658e44:     	mov	x1, x25
100658e48:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100658e4c:     	mov	x24, x0
100658e50:     	ldr	x8, [x25]
100658e54:     	subs	x8, x8, #0x1
100658e58:     	str	x8, [x25]
100658e5c:     	b.ne	0x100658e70 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x8cc>
100658e60:     	ldr	x8, [x25, #0x8]
100658e64:     	ldr	x8, [x8, #0x30]
100658e68:     	mov	x0, x25
100658e6c:     	blr	x8
100658e70:     	cbz	x24, 0x100658f40 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x99c>
100658e74:     	adrp	x8, 0x1025fa000 <__MergedGlobals.502+0xc0>
100658e78:     	ldr	x2, [x8, #0xf00]
100658e7c:     	mov	x0, x20
100658e80:     	mov	x1, x22
100658e84:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100658e88:     	cbz	x0, 0x100658ed0 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x92c>
100658e8c:     	mov	x25, x0
100658e90:     	adrp	x8, 0x1025fa000 <__MergedGlobals.502+0xc0>
100658e94:     	ldr	x1, [x8, #0xf08]
100658e98:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100658e9c:     	mov	x26, x0
100658ea0:     	ldr	x8, [x25]
100658ea4:     	subs	x8, x8, #0x1
100658ea8:     	str	x8, [x25]
100658eac:     	b.ne	0x100658ec0 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x91c>
100658eb0:     	ldr	x8, [x25, #0x8]
100658eb4:     	ldr	x8, [x8, #0x30]
100658eb8:     	mov	x0, x25
100658ebc:     	blr	x8
100658ec0:     	cmp	w26, #0x1
100658ec4:     	b.eq	0x100658ef0 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x94c>
100658ec8:     	cmn	w26, #0x1
100658ecc:     	b.ne	0x100659078 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xad4>
100658ed0:     	ldr	q0, [x20, #0x60]
100658ed4:     	str	q0, [sp, #0x40]
100658ed8:     	ldr	x8, [x20, #0x70]
100658edc:     	str	x8, [sp, #0x50]
100658ee0:     	stp	xzr, xzr, [x20, #0x68]
100658ee4:     	str	xzr, [x20, #0x60]
100658ee8:     	mov	w1, #0x9                ; =9
100658eec:     	b	0x100658ad8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x534>
100658ef0:     	cmp	x24, x28
100658ef4:     	b.eq	0x100658f9c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x9f8>
100658ef8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100658efc:     	ldr	x8, [x8, #0x380]
100658f00:     	cmp	x24, x8
100658f04:     	b.eq	0x100659078 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xad4>
100658f08:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100658f0c:     	ldr	x8, [x8, #0x388]
100658f10:     	cmp	x24, x8
100658f14:     	b.eq	0x100659078 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xad4>
100658f18:     	ldr	x8, [x24, #0x8]
100658f1c:     	ldr	x9, [x8, #0x60]
100658f20:     	cbz	x9, 0x100658f60 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x9bc>
100658f24:     	ldr	x9, [x9, #0x48]
100658f28:     	cbz	x9, 0x100658f60 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x9bc>
100658f2c:     	mov	x0, x24
100658f30:     	blr	x9
100658f34:     	sxtw	x0, w0
100658f38:     	b	0x100658f94 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x9f0>
100658f3c:     	mov	x24, #0x0               ; =0
100658f40:     	ldr	q0, [x20, #0x60]
100658f44:     	str	q0, [sp, #0x40]
100658f48:     	ldr	x8, [x20, #0x70]
100658f4c:     	str	x8, [sp, #0x50]
100658f50:     	stp	xzr, xzr, [x20, #0x68]
100658f54:     	str	xzr, [x20, #0x60]
100658f58:     	mov	w1, #0x8                ; =8
100658f5c:     	b	0x100658ad8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x534>
100658f60:     	ldr	x9, [x8, #0x70]
100658f64:     	cbz	x9, 0x100658f7c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x9d8>
100658f68:     	ldr	x9, [x9]
100658f6c:     	cbz	x9, 0x100658f7c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x9d8>
100658f70:     	mov	x0, x24
100658f74:     	blr	x9
100658f78:     	b	0x100658f94 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x9f0>
100658f7c:     	ldr	x8, [x8, #0x68]
100658f80:     	cbz	x8, 0x100658f9c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x9f8>
100658f84:     	ldr	x8, [x8]
100658f88:     	cbz	x8, 0x100658f9c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x9f8>
100658f8c:     	mov	x0, x24
100658f90:     	blr	x8
100658f94:     	cmp	x0, #0x0
100658f98:     	b.le	0x100659074 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xad0>
100658f9c:     	adrp	x8, 0x1025fa000 <__MergedGlobals.502+0xc0>
100658fa0:     	ldr	x2, [x8, #0xf10]
100658fa4:     	mov	x0, x20
100658fa8:     	mov	x1, x22
100658fac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100658fb0:     	cbz	x0, 0x100658ed0 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x92c>
100658fb4:     	mov	x25, x0
100658fb8:     	adrp	x8, 0x1025fa000 <__MergedGlobals.502+0xc0>
100658fbc:     	ldr	x0, [x8, #0xf18]
100658fc0:     	mov	x1, x25
100658fc4:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100658fc8:     	mov	x26, x0
100658fcc:     	ldr	x8, [x25]
100658fd0:     	subs	x8, x8, #0x1
100658fd4:     	str	x8, [x25]
100658fd8:     	b.ne	0x100658fec <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xa48>
100658fdc:     	ldr	x8, [x25, #0x8]
100658fe0:     	ldr	x8, [x8, #0x30]
100658fe4:     	mov	x0, x25
100658fe8:     	blr	x8
100658fec:     	cmp	w26, #0x1
100658ff0:     	b.ne	0x100658ec8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x924>
100658ff4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100658ff8:     	add	x8, x8, #0xf78
100658ffc:     	ldr	x2, [x8, #0x1d0]
100659000:     	mov	x0, x20
100659004:     	mov	x1, x22
100659008:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10065900c:     	cbz	x0, 0x100659054 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xab0>
100659010:     	mov	x25, x0
100659014:     	adrp	x8, 0x1025fa000 <__MergedGlobals.502+0xc0>
100659018:     	ldr	x1, [x8, #0xf20]
10065901c:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100659020:     	mov	x26, x0
100659024:     	ldr	x8, [x25]
100659028:     	subs	x8, x8, #0x1
10065902c:     	str	x8, [x25]
100659030:     	b.ne	0x100659044 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xaa0>
100659034:     	ldr	x8, [x25, #0x8]
100659038:     	ldr	x8, [x8, #0x30]
10065903c:     	mov	x0, x25
100659040:     	blr	x8
100659044:     	cmp	w26, #0x1
100659048:     	b.eq	0x1006591e0 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xc3c>
10065904c:     	cmn	w26, #0x1
100659050:     	b.ne	0x100659078 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xad4>
100659054:     	ldr	q0, [x20, #0x60]
100659058:     	str	q0, [sp, #0x40]
10065905c:     	ldr	x8, [x20, #0x70]
100659060:     	str	x8, [sp, #0x50]
100659064:     	stp	xzr, xzr, [x20, #0x68]
100659068:     	str	xzr, [x20, #0x60]
10065906c:     	mov	w1, #0xa                ; =10
100659070:     	b	0x100658ad8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x534>
100659074:     	cbnz	x0, 0x100658ed0 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x92c>
100659078:     	ldr	x8, [x20, #0x38]
10065907c:     	ldr	x9, [x8, #0x8]
100659080:     	ldp	x21, x9, [x9, #0x28]
100659084:     	str	x9, [x8, #0x8]
100659088:     	mov	w8, #-0x1               ; =-1
10065908c:     	str	w8, [x21, #0x40]
100659090:     	ldr	x0, [x21, #0x10]
100659094:     	cbz	x0, 0x1006590b8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xb14>
100659098:     	str	xzr, [x21, #0x10]
10065909c:     	ldr	x8, [x0]
1006590a0:     	subs	x8, x8, #0x1
1006590a4:     	str	x8, [x0]
1006590a8:     	b.ne	0x1006590b8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xb14>
1006590ac:     	ldr	x8, [x0, #0x8]
1006590b0:     	ldr	x8, [x8, #0x30]
1006590b4:     	blr	x8
1006590b8:     	ldr	x8, [x21]
1006590bc:     	subs	x8, x8, #0x1
1006590c0:     	str	x8, [x21]
1006590c4:     	b.ne	0x1006590d8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xb34>
1006590c8:     	ldr	x8, [x21, #0x8]
1006590cc:     	ldr	x8, [x8, #0x30]
1006590d0:     	mov	x0, x21
1006590d4:     	blr	x8
1006590d8:     	str	xzr, [x21, #0x88]
1006590dc:     	mov	x0, x20
1006590e0:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1006590e4:     	ldr	x8, [x22]
1006590e8:     	subs	x8, x8, #0x1
1006590ec:     	str	x8, [x22]
1006590f0:     	b.ne	0x10065910c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xb68>
1006590f4:     	ldr	x8, [x22, #0x8]
1006590f8:     	ldr	x8, [x8, #0x30]
1006590fc:     	mov	x20, x0
100659100:     	mov	x0, x22
100659104:     	blr	x8
100659108:     	mov	x0, x20
10065910c:     	ldr	x8, [x23]
100659110:     	subs	x8, x8, #0x1
100659114:     	str	x8, [x23]
100659118:     	b.eq	0x100659130 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xb8c>
10065911c:     	ldr	x8, [x24]
100659120:     	subs	x8, x8, #0x1
100659124:     	str	x8, [x24]
100659128:     	b.ne	0x100658d00 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x75c>
10065912c:     	b	0x100659158 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xbb4>
100659130:     	ldr	x8, [x23, #0x8]
100659134:     	ldr	x8, [x8, #0x30]
100659138:     	mov	x20, x0
10065913c:     	mov	x0, x23
100659140:     	blr	x8
100659144:     	mov	x0, x20
100659148:     	ldr	x8, [x24]
10065914c:     	subs	x8, x8, #0x1
100659150:     	str	x8, [x24]
100659154:     	b.ne	0x100658d00 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x75c>
100659158:     	ldr	x8, [x24, #0x8]
10065915c:     	ldr	x8, [x8, #0x30]
100659160:     	mov	x20, x0
100659164:     	mov	x0, x24
100659168:     	blr	x8
10065916c:     	mov	x0, x20
100659170:     	b	0x100658d00 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x75c>
100659174:     	adrp	x8, 0x1025fa000 <__MergedGlobals.502+0xc0>
100659178:     	ldr	x1, [x8, #0xed8]
10065917c:     	bl	0x1006583f0 <_GET_STRING_DICT_VALUE>
100659180:     	mov	x22, x0
100659184:     	b	0x1006591b0 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xc0c>
100659188:     	adrp	x22, 0x1025fa000 <__MergedGlobals.502+0xc0>
10065918c:     	add	x22, x22, #0xed0
100659190:     	ldr	x1, [x22, #0x8]
100659194:     	ldr	x2, [x1, #0x18]
100659198:     	mov	x0, x23
10065919c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006591a0:     	str	x0, [x22]
1006591a4:     	tbnz	x0, #0x3f, 0x1006591b4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xc10>
1006591a8:     	add	x8, x24, x0, lsl #4
1006591ac:     	ldr	x22, [x8, #0x8]
1006591b0:     	cbnz	x22, 0x100658758 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x1b4>
1006591b4:     	add	x1, sp, #0x40
1006591b8:     	add	x2, sp, #0x20
1006591bc:     	mov	x0, x20
1006591c0:     	bl	0x102491eb0 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers.cold.1>
1006591c4:     	tbz	w0, #0x0, 0x1006591d8 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xc34>
1006591c8:     	mov	x22, #0x0               ; =0
1006591cc:     	mov	x24, #0x0               ; =0
1006591d0:     	mov	x23, #0x0               ; =0
1006591d4:     	b	0x1006588fc <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x358>
1006591d8:     	ldr	x22, [sp, #0x20]
1006591dc:     	b	0x100658758 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0x1b4>
1006591e0:     	adrp	x8, 0x1025fa000 <__MergedGlobals.502+0xc0>
1006591e4:     	ldr	x1, [x8, #0xf28]
1006591e8:     	mov	x0, x20
1006591ec:     	bl	0x10240e0dc <_DICT_COPY>
1006591f0:     	ldr	x8, [x20, #0x38]
1006591f4:     	ldr	x9, [x8, #0x8]
1006591f8:     	ldp	x20, x9, [x9, #0x28]
1006591fc:     	str	x9, [x8, #0x8]
100659200:     	mov	w8, #-0x1               ; =-1
100659204:     	str	w8, [x20, #0x40]
100659208:     	ldr	x8, [x20, #0x10]
10065920c:     	cbz	x8, 0x10065923c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xc98>
100659210:     	str	xzr, [x20, #0x10]
100659214:     	ldr	x9, [x8]
100659218:     	subs	x9, x9, #0x1
10065921c:     	str	x9, [x8]
100659220:     	b.ne	0x10065923c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xc98>
100659224:     	ldr	x9, [x8, #0x8]
100659228:     	ldr	x9, [x9, #0x30]
10065922c:     	mov	x21, x0
100659230:     	mov	x0, x8
100659234:     	blr	x9
100659238:     	mov	x0, x21
10065923c:     	ldr	x8, [x20]
100659240:     	subs	x8, x8, #0x1
100659244:     	str	x8, [x20]
100659248:     	b.ne	0x100659264 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xcc0>
10065924c:     	ldr	x8, [x20, #0x8]
100659250:     	ldr	x8, [x8, #0x30]
100659254:     	mov	x21, x0
100659258:     	mov	x0, x20
10065925c:     	blr	x8
100659260:     	mov	x0, x21
100659264:     	str	xzr, [x20, #0x88]
100659268:     	ldr	x8, [x22]
10065926c:     	subs	x8, x8, #0x1
100659270:     	str	x8, [x22]
100659274:     	b.ne	0x10065910c <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xb68>
100659278:     	b	0x1006590f4 <_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers+0xb50>

